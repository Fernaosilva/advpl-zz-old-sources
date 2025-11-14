#INCLUDE "PROTHEUS.CH"
#INCLUDE "TAFA428.CH"
                    
//-------------------------------------------------------------------
/*/{Protheus.doc} TratError
Monta a interface para execução dos processos do TAF de forma manual

@Author Rodrigo Aguilar 
@Since 02/03/2016
/*/
//-------------------------------------------------------------------
Function TAFA428()

Local aSizeWindow := MsAdvSize()

Local nLinIni   := aSizeWindow[7] //Definindo a Linha Inicial da tela inicial que será criada
Local nLinFin   := aSizeWindow[6] //Definindo a Linha  Final da tela inicial que será criada
Local nColIni   := aSizeWindow[2] //Definindo a Coluna Inicial da tela inicial que será criada
Local nColFin   := aSizeWindow[5] //Definindo a Coluna Final da tela inicial que será criada  



Local cMvTAFTDB	:= Padr( GetNewPar( 'MV_TAFTDB', '' ), 100 )	//Parametro MV_TAFTDB - TAF TOP DATABASE DO ERP
Local cMvTAFTALI	:= Padr( Getmv( 'MV_TAFTALI' ), 100 ) 			//Parametro MV_TAFTALI- TAF TOP ALIAS DO ERP
Local nMvTAFPort	:= GetNewPar( 'MV_TAFPORT' , 0 )				//Parametro MV_TAFPORT- PORTA DO DBACCESS - DEFAULT PORTA CORRENTE

Local lMvTafTop	:= GetNewPar( 'MV_TAFCTOP', .F. ) 
Local aTopInfo	:= FWGetTopInfo()

Local cMvTafPort := Padr( iif( nMvTAFPort == 0, Alltrim( Str( aTopInfo[03] ) ), Alltrim( Str( nMvTAFPort ) ) ), 100 )

Local oDlg, oLayer, oTitulo, oIntegra, oValida, oDefinicao  := Nil
Local oCheckJob0, oCheckJob1, oCheckJob2, oCheckJob3 := Nil

Local aParOri := { , cMvTAFTALI, cMvTAFTDB, , , cMvTAFPort } //Valores originais conforme os parâmetros do dicionário
Local aPar    := { , cMvTAFTALI, cMvTAFTDB, , , cMvTAFPort } //Valores informados pelo usuário em tela

Local aProcSel := { .T., .F., .T., .F. }

//Criando a Dialog Principal da rotina
oDlg := MsDialog():New( nLinIni, nColIni, nLinFin, nColFin,STR0001,,,,,,,,,.T.,,,,.F. ) //'Rotina de Integração e validação de dados'

//Criação de Layers para divisão da tela
oLayer := FWLayer():New()
oLayer:Init( oDlg, .T. )

//Quando o parâmetro estiver como .T. devo montar o Layer referente aos parâmetros para que o usuário informe
//os dados necessários manualmente
if lMvTafTop
	oLayer:AddLine( 'TITULO' , 15   ) 
	oLayer:AddLine( 'DEFINICOES', 15 )
	oLayer:AddLine( 'PARAMETRO' , 25 )
	oLayer:AddLine( 'INTEGRA', 25 )
	oLayer:AddLine( 'VALIDA', 20 )
else
	oLayer:AddLine( 'TITULO' , 20    ) 
	oLayer:AddLine( 'DEFINICOES', 25 )
	oLayer:AddLine( 'INTEGRA', 25 )
	oLayer:AddLine( 'VALIDA', 30  )
endif

if lMvTafTop
	oLayer:AddCollumn( 'BOX_PARAMETRO'	, 100	,, 'PARAMETRO' )
	oLayer:AddWindow ( 'BOX_PARAMETRO', 'PANEL00', STR0002, 100, .F.,,, 'PARAMETRO' ) //'Parâmetros de Integração( Caso não sejam informados serão assumidos os valores informados no dicionário de dados )'
endif

oLayer:AddCollumn( 'BOX_INTEG'	, 100	,, 'INTEGRA' )
oLayer:AddWindow ( 'BOX_INTEG', 'PANEL00', STR0003, 100, .F.,,, 'INTEGRA' ) //'Processos referentes a Integração do ERP com o TAF'

oLayer:AddCollumn( 'BOX_VALIDA'	, 100	,, 'VALIDA' )
oLayer:AddWindow ( 'BOX_VALIDA', 'PANEL00', STR0004, 100, .F.,,, 'VALIDA' ) //'Processos internos do TAF'

oLayer:AddCollumn( 'BOX_DEFINICOES', 100	,, 'DEFINICOES' )
oLayer:AddWindow ( 'BOX_DEFINICOES', 'PANEL00', STR0005, 100, .F.,,, 'DEFINICOES' ) //'Definições/Termos Técnicos'

oLayer:AddCollumn( 'BOX_TITULO', 100	,, 'TITULO' )
oLayer:AddWindow ( 'BOX_TITULO', 'PANEL00', STR0006, 100, .F.,,, 'TITULO' ) //'Qual o objetivo dessa rotina ?'

if lMvTafTop
	oParametro := oLayer:GetWinPanel ( 'BOX_PARAMETRO' , 'PANEL00', 'PARAMETRO' )
	oPParametro := TPanel():New(00,00,"",oParametro,,.F.,.F.,,,0,0,.T.,.F.) 
	oPParametro:Align := CONTROL_ALIGN_ALLCLIENT
endif

oTitulo  := oLayer:GetWinPanel ( 'BOX_TITULO' , 'PANEL00', 'TITULO' )
oPTitulo := TPanel():New(00,00,"",oTitulo,,.F.,.F.,,,0,0,.T.,.F.) 
oPTitulo:Align := CONTROL_ALIGN_ALLCLIENT
	
oIntegra  := oLayer:GetWinPanel ( 'BOX_INTEG' , 'PANEL00', 'INTEGRA' )
oPIntegra := TPanel():New(00,00,"",oIntegra,,.F.,.F.,,,0,0,.T.,.F.) 
oPIntegra:Align := CONTROL_ALIGN_ALLCLIENT

oValida    := oLayer:GetWinPanel ( 'BOX_VALIDA', 'PANEL00', 'VALIDA' )
oPValida   := TPanel():New(00,00,"",oValida,,.F.,.F.,,,0,0,.T.,.F.) 
oPValida:Align := CONTROL_ALIGN_ALLCLIENT

oDefinicao  := oLayer:GetWinPanel ( 'BOX_DEFINICOES' , 'PANEL00', 'DEFINICOES' )
oPDefinicao := TPanel():New(00,00,"",oDefinicao,,.F.,.F.,,,0,0,.T.,.F.) 
oPDefinicao:Align := CONTROL_ALIGN_ALLCLIENT

//Seção Titulo
FNewTSay( oPTitulo, 10, 15, 560, 030, 6 )

//Seção Parametros
if lMvTafTop
	FNewTSay( oPParametro, 10, 010, 100, 030, 7 )
	FNewTGet( oPParametro, @aPar[2], 20, 010, 50, 5, "@!" )
	FNewTSay( oPParametro, 35, 10, 125, 030, 10 )
	
	FNewTSay( oPParametro, 10, 150, 100, 030, 8 )
	FNewTGet( oPParametro, @aPar[3], 20, 150, 50, 5, "@!" )
	FNewTSay( oPParametro, 35, 150, 125, 030, 11 )
	
	FNewTSay( oPParametro, 10, 290, 100, 030, 9 )
	FNewTGet( oPParametro, @aPar[6], 20, 290, 50, 5, "@!" )
	FNewTSay( oPParametro, 35, 290, 125, 030, 12 )
endif

//Seção Integrações
FNewChkBox( oPIntegra, {|| @aProcSel[2] }, {||  aProcSel[2] := !aProcSel[2]}, 10, 010, STR0007, 100, 250 ) //'Limpar tabela TAFST1'
FNewTSay( oPIntegra, 25, 010, 125, 030, 2 )

FNewChkBox( oPIntegra, {|| @aProcSel[1] }, {|| aProcSel[1] := !aProcSel[1]}, 10, 160, STR0008, 200, 250 )  //'Transferir registros da TAFST1 para TAFST2'
FNewTSay( oPIntegra, 25, 160, 125, 030, 3 )

FNewChkBox( oPIntegra, {|| @aProcSel[3] }, {|| aProcSel[3] := !aProcSel[3]}, 10, 310, STR0009, 200, 250 ) //'Transferir registros da TAFST2 para o TAF'
FNewTSay( oPIntegra, 25, 310, 125, 030, 4 )

//Seção Validação
FNewChkBox( oPValida, {|| @aProcSel[4] }, {|| aProcSel[4] := !aProcSel[4]}, 10, 010, STR0010, 100, 250 ) //'Validar Base do TAF'
FNewTSay( oPValida, 25, 010, 560, 030, 5 )

//Seção Definição
FNewTSay( oPDefinicao, 10, 010, 560, 030, 13 )
FNewTSay( oPDefinicao, 20, 010, 560, 030, 14 )
     
Activate MsDialog oDlg ON INIT ENCHOICEBAR(oDlg, {|| oDlg:End(), FConfirma( aProcSel, aPar, aParOri, aTopInfo ) },{|| oDlg:End() },,) Centered
  
Return (nil)

//-------------------------------------------------------------------
/*/{Protheus.doc} FNewChkBox
Função padrão para montagem dos CheckBox da interface

@Param oObjeto   - Objeto onde será vinculado o CheckBox
		bBlockVar - Indica o bloco de código que será executado na mudança do item selecionado. O bloco de código é responsável pela mudança do valor, da variável lógica, que indica o item selecionado.
		bSetBloc  - Indica o bloco de código que será executado quando clicar, com o botão esquerdo do mouse, sobre o objeto.
		nRow      - Número da linha onde será criado o objeto
		nCol      - Número da coluna onde será criado o objeto 
		cMsg      - Mensagem a ser exibida 
		nLarg     - Largura do Objeto
		nAlt      - Altura do Objeto
		
		
@Author Rodrigo Aguilar 
@Since 02/03/2016
/*/
//-------------------------------------------------------------------
Static Function FNewChkBox( oObjeto, bBlockVar, bSetBloc, nRow, nCol, cMsg, nLarg, nAlt )

TCheckBox():New( nRow, nCol, cMsg , bBlockVar, oObjeto, nLarg, nAlt,,bSetBloc,,,,,,.T.,,, ) 

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} FNewTGet
Função padrão para montagem dos TGets da interface

@Param oObjeto   - Objeto onde será vinculado o CheckBox
		cVar      - Variável que receberá o valor informado em tela pelo usuário
		nRow      - Número da linha onde será criado o objeto
		nCol      - Número da coluna onde será criado o objeto  
		nLarg     - Largura do Objeto
		nAlt      - Altura do Objeto
		cPict     - Mascara a ser utilizada
		
		
@Author Rodrigo Aguilar 
@Since 02/03/2016
/*/
//-------------------------------------------------------------------
Static Function FNewTGet( oObjeto, cVar, nRow, nCol, nLarg, nAlt, cPict )

TGet():New( nRow,nCol,{|u| if(PCount()>0,cVar:=u,cVar)},oObjeto,nLarg,nAlt,cPict,,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cVar,,,, )

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} FNewTSay
Função padrão para montagem dos TSays da interface

@Param oObjeto   - Objeto onde será vinculado o CheckBox
		nRow      - Número da linha onde será criado o objeto
		nCol      - Número da coluna onde será criado o objeto  
		nLarg     - Largura do Objeto
		nAlt      - Altura do Objeto
		nOpc      - Número da mensagem a ser exibida
		
		
@Author Rodrigo Aguilar 
@Since 02/03/2016
/*/
//-------------------------------------------------------------------
Static Function FNewTSay( oObjeto, nRow, nCol, nLarg, nAlt, nOpc )

Local cMsg := ''

if nopc == 1

	cMsg := '<font size="5" color="#191970">'
	cMsg += STR0011								 //'Selecione os processos que devem ser executados'

elseif nOpc == 2

	cMsg := '<font size="3" color="#778899">'
	cMsg += STR0012 //'Este processamento exclui da tabela TAFST1 todos os registro que já '
	cMsg += STR0013 //'foram integrados com o TAF'

elseif nOpc == 3 

	cMsg := '<font size="3" color="#778899">'
	cMsg += STR0014 //'Este processamento realiza a transferência dos registros não integrados '
	cMsg += STR0015 //'da tabela TAFST1 ( ERP ) para a tabela TAFST2( TAF )'

elseif nOpc == 4

	cMsg := '<font size="3" color="#778899">'
	cMsg += STR0016 //'Este processamento realiza a transferência dos registros não integrados '
	cMsg += STR0017 //'da tabela TAFST2 para as tabelas de negócio do TAF'

elseif nOpc == 5

	cMsg := '<font size="3" color="#778899">'
	cMsg += STR0018 //'Este processamento realiza a validação de todos os registros que existem '
	cMsg += STR0019//'na base do TAF, após o processamento o usuário deve analisar o gerenciador '
	cMsg += STR0020//'de integração para corrigir as possíveis inconsistências encontradas'

elseif nOpc == 6

	cMsg := '<font size="3" color="#778899">'
	cMsg += STR0021 //'Esta rotina tem como objetivo permitir a execução manual dos processos internos(Jobs) do TAF, quando selecionado mais de um processamento o sistema realizará o '
	cMsg += STR0022//'controle garantindo a correta ordem de execução. '
	cMsg += STR0023 //'A Totvs recomenda aos clientes a configuração dos processos abaixo para execução automática através da rotina de Schedule disponível '
	cMsg += STR0024 //'no configurador.'

elseif nOpc == 7

	cMsg := '<font size="3" color="#778899">'
	cMsg += '<b>Parâmetro MV_TAFTALI:</b>'
	
elseif nOpc == 8

	cMsg := '<font size="3" color="#778899">'
	cMsg += '<b>Parâmetro MV_TAFTDB:</b>'
	
elseif nOpc == 9
	
	cMsg := '<font size="3" color="#778899">'
	cMsg += '<b>Parâmetro MV_TAFPORT:</b>'

elseif nOpc == 10
	
	cMsg := '<font size="3" color="#778899">'
	cMsg += STR0025 //'Informe qual o nome definido para a conexão com a tabela TAFST1 no TopConnect '
	
elseif nOpc == 11

	cMsg := '<font size="3" color="#778899">'
	cMsg += STR0026 //'Informe qual o banco onde foi criada a tabela TAFST1 '
	
elseif nOpc == 12	

	cMsg := '<font size="3" color="#778899">'
	cMsg += STR0027 //'Informe o número da porta utiliza pelo TopConnect para conexão com a tabela TAFST1 '

elseif nOpc == 13	

	cMsg := '<font size="3" color="#778899">'
	cMsg += STR0028 //'** TAFST1 trata-se de uma tabela de integração criada pelo TAF na base de dados do sistema '
	cMsg += STR0029 //'origem, sendo populada por ele conforme layout de integração; todas as informações contidas '
	cMsg += STR0030 //'nesta tabela serão integradas para o TAF '

elseif nOpc == 14	

	cMsg := '<font size="3" color="#778899">'
	cMsg += STR0031 //'** TAFST2 trata-se de uma tabela de integração criada na base de dados do TAF, sua função '
	cMsg += STR0032 //'é garantir que todas as mensagens geradas na tabela TAFST1 sejam processadas e integradas '
	cMsg += STR0033 //'com o TAF '
					
endif

TSay():New( nRow, nCol, {|| cMsg },oObjeto ,,,,,,.T.,,,nLarg,nAlt,,,,,,.T.)

Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} FConfirma
Função que realizada a validação da operação solicitada pelo usuário

@Param aProcSel - Processos selecionados pelo usuário para processamento 
		aPar  - Parametros informados pelo usuário
		aParOri - Parametros recuperados do dicionário de dados
		aTopInfo - Array com os dados do Top
				
@Author Rodrigo Aguilar 
@Since 02/03/2016
/*/
//-------------------------------------------------------------------
Static Function FConfirma( aProcSel, aPar, aParOri, aTopInfo )

Local lOk := .T.
Local lChgTop := .T.

Local lChkBox0 := aProcSel[1]
Local lChkBox1 := aProcSel[2]
Local lChkBox2 := aProcSel[3]
Local lChkBox3 := aProcSel[4]

Local oProcess := Nil

//Verifico se o ambiente do cliente está passível de executar os processos selecionados
If TafVldAmb( '1' ) .and. TafVldAmb( '3' )

	//Verifico se algum processo foi escolhido para processamento
	if  aProcSel[1] .Or. aProcSel[2] .Or. aProcSel[3] .Or. aProcSel[4]
		
		//Ajusto valores 
		apar[2] := Alltrim( aPar[2] )  
		apar[3] := Alltrim( aPar[3] ) 
		apar[6] := val( aPar[6] )

		aparOri[2] := Alltrim( aparOri[2] )  
		aparOri[3] := Alltrim( aparOri[3] ) 
		aparOri[6] := val( aparOri[6] )
		
		//Se o usuário não mudou os parametros em tela não valido
		if apar[2] == aparOri[2] .And. apar[3] == aparOri[3] .And. apar[6] == aparOri[6]
			lChgTop := .F.
		endif
		
		if lChgTop
			//Faço a conexão com a tabela TAFST1 através dos valores informados em tela pelo usuário, se os valores apontam para o TopConnect/Banco local não preciso validar as informações
			MsgRun( STR0034, STR0035, { || lOk := FConectTAF( apar[2], apar[3], apar[6], .T., 0 , .T., aparOri ) } ) //'Validando parâmetros informados' ## 'Aguarde...'
		endif
				
		//Verifico se a conexçao acima foi bem realizada, caso contrário volto o TcLink para a conexão anterior
		if !lOk
			MsgAlert( STR0036	 ) //'Os parâmetros informados estão incorretos, favor revisá-los !'
			Return Nil
		endif

		oProcess := TAFProgress():New( { || FProcInt( @oProcess, lChkBox0, lChkBox1, lChkBox2, lChkBox3, aPar, aParOri ) }, STR0037 ) //'Processando Integração' 
		oProcess:Activate()
	else
		MsgAlert( STR0038 ) //'Nenhum processo foi selecionado para processamento'
	endif
Else
	Aviso( STR0039, TafAmbInvMsg(), { STR0040 }, 3 ) //'Dicionário incompatível para o escopo utilizado' ## 'Fechar'
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} FProcInt
Função que realizada a validação da operação solicitada pelo usuário

@Param oProcess - Barra de processamento
		aProcSel - Processos selecionados pelo usuário para processamento 
		aPar  - Parametros informados pelo usuário
		aParOri - Parametros recuperados do dicionário de dados
				
@Author Rodrigo Aguilar 
@Since 02/03/2016
/*/
//-------------------------------------------------------------------
Static Function FProcInt( oProcess, lChkBox0, lChkBox1, lChkBox2, lChkBox3, aPar, aParOri )

Local nI			:=	0
Local nRemain		:=	0
Local nProgress1	:=	5
Local nProgress2	:=	7
Local lOk			:=	.T.

If lChkBox1
	nProgress2 += 1
EndIf

If lChkBox3
	nProgress2 += 1
EndIf

//Executa o Processo 0
If lChkBox0
	//Seta a primeira posição do array com o Job que será realizado
	aPar[1] := 0

	oProcess:Set1Progress( nProgress1 )
	oProcess:Inc1Progress( STR0041 ) //"Preparando transferência de dados..."

	TAFAInteg( aPar,,, @lOk, .T., @oProcess )

	If !lOk
		nRemain := nProgress1 - oProcess:Ret1Progress() + 1

		For nI := 1 to nRemain
			oProcess:Inc1Progress( STR0042 ) //"Falha na transferência de dados da tabela TAFST1 para a tabela TAFST2..."
		Next nI
	Else
		oProcess:Inc1Progress( STR0043 ) //"Transferência de dados da tabela TAFST1 para a tabela TAFST2 finalizada..."
	EndIf
Else
	oProcess:Set1Progress( nProgress1 )

	nRemain := nProgress1 - oProcess:Ret1Progress() + 1

	For nI := 1 to nRemain
		oProcess:Inc1Progress( STR0052 ) //"Etapa de transferência de dados da tabela TAFST1 para TAFST2 não necessária..."
	Next nI
EndIf

//Executo o Processo 2
If lChkBox2
	If lOk
		//Seta a primeira posição do array com o Job que será realizado
		aPar[1] := 2

		oProcess:Set2Progress( nProgress2 )
		oProcess:Inc2Progress( STR0044 ) //"Preparando integração de dados..."

		TAFAInteg( aPar,,, @lOk, .T., @oProcess )

		If !lOk
			nRemain := nProgress2 - oProcess:Ret2Progress() + 1

			For nI := 1 to nRemain
				oProcess:Inc2Progress( STR0045 ) //"Falha na integração dos dados..."
			Next nI
		Else
			oProcess:Inc2Progress( STR0046 ) //"Integração de dados aos cadastros do TAF finalizada com sucesso..."
		EndIf
	Else
		oProcess:Set2Progress( nProgress2 )

		nRemain := nProgress2 - oProcess:Ret2Progress() + 1

		For nI := 1 to nRemain
			oProcess:Inc2Progress( STR0053 ) //"Falha em etapa anterior..."
		Next nI
	EndIf
Else
	oProcess:Set2Progress( nProgress2 )

	nRemain := nProgress2 - oProcess:Ret2Progress() + 1

	For nI := 1 to nRemain
		oProcess:Inc2Progress( STR0054 ) //"Etapa de integração dos dados aos cadastros do TAF não necessária..."
	Next nI
EndIf

//Executo o Processo 1
If lChkBox1
	If lOk
		//Seta a primeira posição do array com o Job que será realizado
		aPar[1] := 1

		TAFAInteg( aPar,,, @lOk, .T., @oProcess )

		If !lOk
			oProcess:Inc2Progress( STR0047 ) //"Falha no processo de limpar a tabela TAFST1..."
		Else
			oProcess:Inc2Progress( STR0048 ) //"Processo de limpeza da tabela TAFST1 finalizado com sucesso..."
		EndIf
	Else
		nRemain := nProgress2 - oProcess:Ret2Progress() + 1

		For nI := 1 to nRemain
			oProcess:Inc2Progress( STR0053 ) //"Falha em etapa anterior..."
		Next nI
	EndIf
EndIf

//Executo o Processo 3
If lChkBox3
	If lOk 
		aPar[1] := 3

		TAFAInteg( aPar,,, @lOk, .T., @oProcess )

		If !lOk
			oProcess:Inc2Progress( STR0049 ) //"Falha no processo de validação do TAF..."
		Else
			oProcess:Inc2Progress( STR0050 ) //"Processo de validação do TAF finalizado com sucesso..."
		EndIf
	Else
		nRemain := nProgress2 - oProcess:Ret2Progress() + 1

		For nI := 1 to nRemain + 1
			oProcess:Inc2Progress( STR0053 ) //"Falha em etapa anterior..."
		Next nI
	EndIf
EndIf

If lOk
	MsgInfo( STR0051 ) //"Todos os processamentos realizados foram finalizados com sucesso!"

	If ( lChkBox0 .or. lChkBox1 .or. lChkBox2 ) .and. lChkBox3
		If Aviso( STR0055, STR0056, { STR0061, STR0062 }, 2 ) == 1 //##"Gerenciador de Integração e Validação" ##"Processos finalizados, deseja visualizar o Gerenciador de Integração e Validação?" ##"Sim" ##"Não"
			TAFTicket()
		EndIf
	ElseIf ( lChkBox0 .or. lChkBox1 .or. lChkBox2 ) .and. !lChkBox3
		If Aviso( STR0057, STR0058, { STR0061, STR0062 }, 2 ) == 1 //##"Gerenciador de Integração" ##"Processo finalizado, deseja visualizar o Gerenciador de Integração?" ##"Sim" ##"Não"
			TAFTicket( .T. )
		EndIf
	ElseIf ( !lChkBox0 .and. !lChkBox1 .and. !lChkBox2 ) .and. lChkBox3
		If Aviso( STR0059, STR0060, { STR0061, STR0062 }, 2 ) == 1 //##"Gerenciador de Validação" ##"Processo finalizado, deseja visualizar o Gerenciador de Validação?" ##"Sim" ##"Não"
			TAFTicket( ,.T. )
		EndIf
	EndIf
Else
	MsgInfo( STR0063 ) //"Falha no processamento!"
EndIf

Return()