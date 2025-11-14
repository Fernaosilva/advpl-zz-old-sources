#INCLUDE "PROTHEUS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} FISa113
 
@author Erick G. Dias
@since 02/12/2015
@version 11.80
@description  Rotina que irá gerar arquivo texto conforme a Resolução resolução SEFAZ/RJ 821/2014,
inciso I e II do artigo 3 desta resolução. Serão gerados dois registros, o primeiro é sobre a identificação
dos pontos de venda (filial) do contribuinte, e o segundo arquivo tem objetivo de identificar as bebidas que são
comercializadas por este pontos de venda.

Estes arquivos não possuem periodicidade, deverão ser gerados e atualizados conforme solicitação do Fisco.

Não possui também programa validador importador, deverá ser apresentado sempre a versão mais atualizada
quando solicitado pelo fisco.

/*/
//-------------------------------------------------------------------
Function FISA113

Local lProcessou	:= .F.
local aSelFil		:= {}
Local aFil			:= {}
Local cMsgX1		:= ''
Local lContinua	:= .T.
Local cArqFil		:= ''
Local cArqPrd		:= ''
Local nHandleFil	:= 0
Local nHandlePrd	:= 0

DbSelectArea("SB5")

If SB5->(FieldPos('B5_TBEBIDA')) > 0 .AND. SB5->(FieldPos('B5_EMBLG')) > 0 .AND. SB5->(FieldPos('B5_VOL')) > 0
	If Pergunte("FSA113",.T.)	
		
		//Valida as informações inseridas pelo usuário
		cMsgX1		:= VldSx1()		
		If lContinua .AND. len(Alltrim(cMsgX1)) > 0				
			MsgAlert(cMsgX1)
			lContinua	:= .F.		
		EndIF
		
		//Define nome dos arquivos
		NomeArq(@cArqFil,@cArqPrd)
			
		//Verifica se consegue criar arquivo das informações da filial
		nHandleFil	:= CriaTxt(cArqFil)
		If lContinua .AND. nHandleFil == -1	
			MsgAlert('Erro ao criar arquivo texto :' + cArqFil)
			lContinua	:= .F.			
		EndIF
		
		//Verifica se consegue criar arquivo das informações dos produtos
		nHandlePrd	:= CriaTxt(cArqPrd)
		If lContinua .AND. nHandlePrd == -1	
			MsgAlert('Erro ao criar arquivo texto :' + cArqPrd)
			lContinua	:= .F.			
		EndIF
		
		If lContinua
			//chama função para usuário escolher filial
			aSelFil	:= MatFilCalc( .T. )		
			aFil		:= GetFil(aSelFil)
			If len(aFil) ==0
				MsgAlert('Nenhuma filial foi selecionada, o processamento não será realizado.')
				If (nHandleFil>=0)
					FClose (nHandleFil)
				Endif	

				If (nHandlePrd>=0)
					FClose (nHandlePrd)
				Endif				
				
			Else
				oProcess := FISProgress():New({|lEnd| lEnd :=ProcArq(oProcess,aFil,@lProcessou,nHandleFil,nHandlePrd)},'processando arquivos')
				oProcess:Activate()
					
			EndiF	
		EndIf	
				

	EndIF
Else
	MsgAlert('Dicionário não está atualizado, por favor verifique atualização do compatibilizador UPDSIGAFIS')
EndIF 

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ProcArq()
@description Função que irá realizar o processamento da geração dos arquivos,
buscando as informações contidas nas tabelas SB1 e SB5.

@author Erick G. Dias  
@since 02/12/2015
@version 11.80

/*/
//-------------------------------------------------------------------
Static Function ProcArq(oProcess,aFil,lProcessou,nHandleFil,nHandlePrd)

Local TimeInicio := Time()
Local TimeFim := Time()
Local nContFil	:= 0
Local aAreaSM0 := SM0->(GetArea())

oProcess:Set1Progress(len(aFil)+1)
oProcess:Set2Progress(1)

oProcess:SetDetProgress('Inicio do processamento',TimeInicio,;
	'Fim do Processamento',"" ,;
	'Tempo de processamento',"" ,;
	"","")
oProcess:Inc1Progress('Iniciando processamento')//"Processando Filial"

For nContFil := 1 to Len(aFil)
	
	SM0->(DbGoTop ())
	SM0->(MsSeek (aFil[nContFil][1]+aFil[nContFil][2], .T.))	//Pego a filial mais proxima
	cFilAnt := FWGETCODFILIAL
	ProcSB5SB1(nHandleFil,nHandlePrd,oProcess)

Next nContFil

RestArea (aAreaSM0)
cFilAnt := FWGETCODFILIAL

lProcessou	:= .T.
TimeFim := Time()

oProcess:Set1Progress(1)
oProcess:Set2Progress(1)
oProcess:Inc1Progress('Concluído')//"Processando Filial"
oProcess:Inc2Progress('Concluído')//"Processando Filial"

oProcess:SetDetProgress('Inicio do processamento',TimeInicio,;
	'Fim do Processamento',TimeFim ,;
	'Tempo de processamento',ELAPTIME(TimeInicio,TimeFim) ,;
	"","")
	
IF lProcessou
	MsgInfo("Arquivos processados com sucesso")
EndIF
			
//Fecha os arquivos abertos
If (nHandleFil>=0)
	FClose (nHandleFil)
Endif

If (nHandlePrd>=0)
	FClose (nHandlePrd)
Endif

Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} GetFil()
@description Função que irá montar array com as filiais selecionadas pelo
usuário

@author Erick G. Dias  
@since 02/12/2015
@version 11.80

/*/
//-------------------------------------------------------------------
Static Function GetFil(aSelFil)

Local aAreaSM0	:= {}
Local aSM0			:= {}
local nFil			:= 0

aAreaSM0 := SM0->(GetArea())
DbSelectArea("SM0")

//--------------------------------------------------------
//Irá preencher aSM0 somente com as filiais selecionadas
//pelo cliente  
//--------------------------------------------------------
If Len(aSelFil)> 0

	SM0->(DbGoTop())
	If SM0->(MsSeek(cEmpAnt))
		Do While !SM0->(Eof()) 
			nFil := Ascan(aSelFil,{|x|AllTrim(x[2])==Alltrim(SM0->M0_CODFIL) .And. x[4] == SM0->M0_CGC})
			If nFil > 0 .And. aSelFil[nFil][1] .AND. cEmpAnt == SM0->M0_CODIGO
				Aadd(aSM0,{SM0->M0_CODIGO,SM0->M0_CODFIL,SM0->M0_FILIAL,SM0->M0_NOME,SM0->M0_CGC})
			EndIf
			SM0->(dbSkip())
		Enddo
	EndIf
	
	SM0->(RestArea(aAreaSM0))
EndIF

Return aSM0

//-------------------------------------------------------------------
/*/{Protheus.doc} VldSx1()
@description Função que irá fazer validação das informações preenchidas pelo
usuário no SX1

@author Erick G. Dias  
@since 02/12/2015
@version 11.80

/*/
//-------------------------------------------------------------------
Static Function VldSx1()
Local cMensagem	:= ''

If Empty(mv_par01) 
	cMensagem	:= 'É necessário informar o diretório para processar os arquivos'
ElseIF Len(Directory(Alltrim(mv_par01)+"*.*","D")) == 0
	cMensagem	:= 'É necessário informar um diretório válido/existente'
ElseIF Empty(mv_par02) 
	cMensagem	:= 'É necessário informar o nome do arquivo para geração dos dados cadastrais do ponto de venda'
ElseIF Empty(mv_par03)
	cMensagem	:= 'É necessário informar o nome do arquivo para geração das informações dos produtos comercializados'
ElseIF Alltrim(mv_par02) == Alltrim(mv_par03)
	cMensagem	:= 'O nome do arquivo de informações cadastrais do ponto de venda não poderá ser igual ao nome do arquivo de informações dos produtos comercializados'
EndIF

Return cMensagem


//-------------------------------------------------------------------
/*/{Protheus.doc} ProcSB5SB1()
@description Função que irá realizar query nas tabelas de complemento de
produto (SB5) e de produto (SB1) para processar registro das informações
dos produtos comercializados.

@author Erick G. Dias  
@since 02/12/2015
@version 11.80

/*/
//-------------------------------------------------------------------
Static Function ProcSB5SB1(nHandleFil,nHandlePrd,oProcess)

Local cAliasQry	:= ''
Local cLinha		:= ''
Local cCnpjNome	:= Padr(SM0->M0_CGC,8) + Padr(SM0->M0_NOMECOM,30)
Local cMVSGBEBRJ :=GetNewPar("MV_SGBEBRJ",'')

oProcess:Inc1Progress('Processando Filial: ' +FWGETCODFILIAL)//"Processando Filial"
oProcess:Set2Progress(QtdeSB5())

//PROCESSA REGISTRO DE INFORMAÇÕES DA FILIAL.
If !Empty(Alltrim(cMVSGBEBRJ))
	//Somente irá gerar registro se o parâmetro MV_SGBEBRJ estiver preenchido
	cLinha		:= 	Iif(Len(Alltrim(SM0->M0_CGC))== 14 ,'01' ,'02')//Indicador de CNPJ-CPF 			Posições 1 até 2
	cLinha		+= 	PADR(SM0->M0_CGC,14)								//CNPJ-CPF								Posições de 3 até 16
	cLinha		+= 	PADR(SM0->M0_NOMECOM,30)							//Razão Social do Ponto de Venda	Posições 17 até 46
	cLinha		+= 	PADR(SM0->M0_CEPENT,8) 							//CEP do Ponto de Venda 				Posições 47 até 54
	cLinha		+= 	PADR(SM0->M0_ENDENT,70) 							//Endereço do ponto de venda 		Posições55 até 124
	cLinha		+= 	PADR(SM0->M0_BAIRENT,20)							//Bairro do ponto de venda 			Posições 125 até 144
	cLinha		+= 	PADR(SM0->M0_CODMUN,20)							//Município do ponto de venda 		Posições 145 até 164
	cLinha		+= 	Padr(SubStr(cMVSGBEBRJ,1,2),2)					//Segmento de comercialização 		Posições 156 até 166
	cLinha		+= 	Padr(SubStr(cMVSGBEBRJ,3,2),2)					//Cana de comercialização 			Posições 167 até 168
	cLinha		+= Chr (13)+Chr (10)
	FWrite (nHandleFil, cLinha, Len (cLinha))	
	/*IMPORTANTE: Considerei o código de município nas posições 145 até 164, pois no layout o campo é numérico de tamanho 20, 
	//não teria como levar a descrição do município.*/
EndIF

cAliasQry	:= ProcQry(.F.)

DbSelectArea (cAliasQry)
(cAliasQry)->(DbGoTop ())
Do While !(cAliasQry)->(Eof ())
	oProcess:Inc2Progress('Processando Produtos')//'Processando Notas Fiscais de Saída'
	cLinha	:= cCnpjNome											//Raiz CNPJ + Razão Social 				Posição 01 até 38
	cLinha	+= Padr((cAliasQry)->B5_MARCA,20)					//Marca Comercial 						Posição 39 até 58
	cLinha	+= Padr(SubStr((cAliasQry)->B5_TBEBIDA,1,2),2) 	//Código do produto conforme layout 	Posição 59 até 60
	cLinha	+= Padr(SubStr((cAliasQry)->B5_TBEBIDA,3,2),2)   //Tipo do produto conforme layout 		Posição 61 até 62
	cLinha	+= Padr(SubStr((cAliasQry)->B5_EMBLG,1,2),2)		//Embalagem conforme layout 			Posição 63 até 64
	cLinha	+= Padr(SubStr((cAliasQry)->B5_EMBLG,3,2),2)	   //Descartável/Não Descartável 			Posição 65 até 66
	cLinha	+= StrZero((cAliasQry)->B5_VOL,5) 					//Volume em Mililitros 					Posição 67 até 71
	cLinha	+= PADR((cAliasQry)->B1_CODBAR,13)					//Código de barra 						Posição 72 até 85
	cLinha	+= Chr (13)+Chr (10)
	
	FWrite (nHandlePrd, cLinha, Len (cLinha))
	
	(cAliasQry)->(DbSkip ())
EndDo

DbSelectArea (cAliasQry)
(cAliasQry)->(DbCloseArea ())

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Criatxt()
@description Função que irá realizar criação do arquivo texto, e irá retornar o Handle

@author Erick G. Dias  
@since 02/12/2015
@version 11.80

/*/
//-------------------------------------------------------------------
Static Function CriaTxt(cNomeArq)

Local nHandle         := FCREATE(cNomeArq, 0)

Return nHandle

//-------------------------------------------------------------------
/*/{Protheus.doc} NomeArq()
@description Função que irá montar nome dos arquivos

@author Erick G. Dias  
@since 02/12/2015
@version 11.80

/*/
//-------------------------------------------------------------------

Static Function NomeArq(cArqFil,cArqPrd)

Local cDir := Alltrim(mv_par01)

//Tratamento para Linux onde a barra e invertida
If GetRemoteType() == 2 // REMOTE_LINUX
	If (SubStr (cDir, Len (cDir), 1)<>"/")
		cDir	+=	"/"
	EndIf
Else
	If (SubStr (cDir, Len (cDir), 1)<>"\")
		cDir	+=	"\"
	EndIf
EndIf

cArqFil	:= cDir + Extencao(mv_par02,'.TXT') 
cArqPrd	:= cDir + Extencao(mv_par03,'.TXT')

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Extencao()
@description Função que verifica se o usuário não preencheu nome do arquivo sem a extenção.
Retorna nome do arquivo com extenção.

@author Erick G. Dias  
@since 02/12/2015
@version 11.80

/*/
//-------------------------------------------------------------------
Static Function Extencao(cNome,cExtencao)

Local nNomeTmp	:= Alltrim(cNome)
Local nLenTmp		:= Len(nNomeTmp)

nNomeTmp += Iif( Upper(Substr(nNomeTmp ,nLenTmp - 3 , nLenTmp )) <> Upper(cExtencao)   , cExtencao  ,  ''   )

Return nNomeTmp


//-------------------------------------------------------------------
/*/{Protheus.doc} ProcQry()
@description Função que irá realizar a query na SB5 e SB1 para processar
as informações dos produtos

@author Erick G. Dias  
@since 02/12/2015
@version 11.80

/*/
//-------------------------------------------------------------------
Static Function ProcQry(lCount)

Local cCampos 	:= ''
Local cFrom 		:= ''
Local cFiltro 	:= ''
Local cAliasQry	:= ''


//PROCESSA REGISTRO DE INFORMAÇÕES DO PRODUTO.

IF lCount
	cCampos := ' COUNT(*) SB5COUNT '
Else
	cCampos 	+=	"SB5.B5_TBEBIDA, 	SB5.B5_EMBLG, SB5.B5_VOL, SB5.B5_MARCA, SB1.B1_CODBAR"
EndIF

cFrom	   	+= RetSqlName('SB5')+' SB5 '
cFiltro	+= "SB5.B5_FILIAL = '" + xFilial("SB5") + "' AND "
cFiltro	+= "SB5.B5_TBEBIDA <> ' ' AND SB5.B5_EMBLG <> ' ' AND SB5.B5_VOL > 0 AND SB5.B5_MARCA <> ' ' AND SB1.B1_CODBAR <> ' ' AND"

cFrom		:= '%' + cFrom   + '%'
cFiltro	:= '%' + cFiltro + '%'
cCampos	:= '%' + cCampos + '%'

cAliasQry	:=	GetNextAlias()

BeginSql Alias cAliasQry

	SELECT
	%Exp:cCampos%
	FROM
	%Exp:cFrom%
	JOIN %Table:SB1% SB1 ON(SB1.B1_FILIAL=%xFilial:SB1%  AND SB1.B1_COD=SB5.B5_COD AND SB1.%NotDel%)
	WHERE
	%Exp:cFiltro%
	SB5.%NotDel%
EndSql

Return  cAliasQry

//-------------------------------------------------------------------
/*/{Protheus.doc} QtdeSB5()
@description Função que irá retornar a quantidade de produtos que serão processadps

@author Erick G. Dias  
@since 02/12/2015
@version 11.80

/*/
//-------------------------------------------------------------------
Static Function QtdeSB5()

Local cAliasSB5	:= ProcQry(.T.)
Local nQtde		:= 0

Do While !(cAliasSB5)->(Eof ())
    
    nQtde	:= (cAliasSB5)->SB5COUNT
    
    (cAliasSB5)->(DbSkip ())
EndDo

DbSelectArea (cAliasSB5)
(cAliasSB5)->(DbCloseArea ())

Return nQtde

