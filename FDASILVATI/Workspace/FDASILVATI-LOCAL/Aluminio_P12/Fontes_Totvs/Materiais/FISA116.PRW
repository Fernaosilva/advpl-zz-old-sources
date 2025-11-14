#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FISA116.CH"
//-------------------------------------------------------------------
/*/{Protheus.doc} FISA116
Rotina que irá fazer importação do invetario para compor bloco H
@author Rafael S Oliveira
@since 26/02/2016
@version 11.90

/*/
//-------------------------------------------------------------------
Function FISA116()
Local	oBrw	:= FWmBrowse():New()
Local cDescric	:= STR0016

IF aliasindic("F0M")
	PRIVATE cAlias	:= "F0M"

	oBrw:SetDescription(cDescric)
	oBrw:SetAlias( cAlias)
	oBrw:SetMenuDef( 'FISA116' )	
	oBrw:Activate()  
Else
	Alert('Dicionário desatualizado, favor verificar atualizações do compatibilizador u_updsigafis')
EndIF

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@return aRotina - Array com as opcoes de menu

@author Rafael S Oliveira
@since 26/02/2016
@version 11.90
/*/
//-------------------------------------------------------------------
Static Function MenuDef()   

Local aRotina	:= {}

	ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.FISA116' OPERATION 2 ACCESS 0 //'Visualizar'
	ADD OPTION aRotina TITLE STR0006 ACTION 'VIEWDEF.FISA116' OPERATION 3 ACCESS 0 //'Incluir'
	ADD OPTION aRotina TITLE STR0007 ACTION 'VIEWDEF.FISA116' OPERATION 4 ACCESS 0 //'Alterar'
	ADD OPTION aRotina TITLE STR0008 ACTION 'VIEWDEF.FISA116' OPERATION 5 ACCESS 0 //'Excluir'
	ADD OPTION aRotina TITLE STR0009 ACTION 'PERG116'	   OPERATION 3 ACCESS 0 // Importar DBF
	ADD OPTION aRotina TITLE STR0010 ACTION 'FISR116'	   OPERATION 3 ACCESS 0 // Listagem


Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Rafael S Oliveira
@since 26/02/2016
@version 11.90
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruGener 	:= 	FWFormStruct( 1,cAlias)
Local oModel
Local aAux 		:= {}

//F0M_FILIAL+DTOS(F0M_DTFECH)+F0M_CODIGO+F0M_CST+F0M_SITUA+F0M_CLIFOR+F0M_LOJA+F0M_REGRA
oModel	:=	MPFormModel():New('FISA116MOD',,{ |oModel| ValidForm(oModel) })

oModel:AddFields( 'FISA116MOD' ,, oStruGener )

//Irá verificar qual alias está sendo processado, para não permitir campos do X2_UNICO sejam alterados no modo de edição
IF cAlias == 'F0M'
	oStruGener:SetProperty( 'F0M_FILIAL' 	, MODEL_FIELD_WHEN, {|| (oModel:GetOperation()==3) })
	oStruGener:SetProperty( 'F0M_DTFECH' 	, MODEL_FIELD_WHEN, {|| (oModel:GetOperation()==3) })
	oStruGener:SetProperty( 'F0M_CODIGO' 	, MODEL_FIELD_WHEN, {|| (oModel:GetOperation()==3) })
	oStruGener:SetProperty( 'F0M_CST' 		, MODEL_FIELD_WHEN, {|| (oModel:GetOperation()==3) })
	
	oStruGener:SetProperty( 'F0M_SITUA' 	, MODEL_FIELD_WHEN, {|| (oModel:GetOperation()==3) })
	oStruGener:SetProperty( 'F0M_CLIFOR'	, MODEL_FIELD_WHEN, {|| (oModel:GetOperation()==3) })
	oStruGener:SetProperty( 'F0M_LOJA' 		, MODEL_FIELD_WHEN, {|| (oModel:GetOperation()==3) })
	oStruGener:SetProperty( 'F0M_REGRA'		, MODEL_FIELD_WHEN, {|| (oModel:GetOperation()==3) })
EndIF

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Rafael S Oliveira
@since 26/02/2016
@version 11.90
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local	oModel 		:= 	FWLoadModel( 'FISA116' )
Local	oStruGener 	:= 	Nil
Local	oView 		:= 	FWFormView():New()

oView:SetModel( oModel )
oStruGener	:= 	FWFormStruct( 2, cAlias)
oView:AddField( 'VIEW_GEN', oStruGener, 'FISA116MOD' )

//Consulta F3
oStruGener:SetProperty( 'F0M_CLIFOR' , MVC_VIEW_LOOKUP  , { || A116ChgF3("F0M_CLIFOR",'FISA116MOD') } )

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} PERG116
Função que pergunta para usuário qual a pasta onde os arquivos a serem 
importados estão. 

@author Rafael S Oliveira
@since 26/02/2016
@version 11.90
/*/
//-------------------------------------------------------------------
Function PERG116()

Local cDescric	:= ""
Local oProcess

AjustaSX1()

If Pergunte("FISA116",.T.)	
	IF MV_PAR02 == 1
		cDescric:=STR0001//'Média Ponderada da Base de ICMS ST'
	ElseIF MV_PAR02 == 2		
		cDescric:=STR0002//'Custo Médio com MVA'
	ElseIF MV_PAR02 == 3		
		cDescric:=STR0003//'Preço + seguro + frete – IPI'
	ElseIF MV_PAR02 == 4	
		cDescric:=STR0004//'Valor definido através de legislação específica'
	EndIF
Else
	lEnd := .T.
EndIF

oProcess := FISProgress():New({|lEnd| PrImpSPEDB(@oProcess,@lEnd,cDescric)},STR0011,.T.)//'Realizando Importação'
oProcess:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} PrImpSPEDB
Função responsável pela verificação da existência de dados retornada pelo estoque, bem como 
percorrer os dados e preparar as linhas para gravação.

@author Rafael S Oliveira
@since 26/02/2016
@version 11.90
/*/
//-------------------------------------------------------------------
Static Function PrImpSPEDB(oProcess,lEnd,cDescric)

Local cAliBLH	:= {}
Local dTFech	:= MV_PAR01
Local dDataDe    := FirstDay(dTFech) 
Local dDataAte   := dTFech
Local lSPDBlocH		:= FindFunction("SPDBlocH")

Default lEnd := .F.

dbSelectArea("F0M")
('F0M')->( dbSetOrder(1) )

//Verifico se existe a tabela F0Q para utiliza-la posteriormente
IF aliasindic('F0Q')
	
	PRIVATE lAchouF0Q	:= .t.

	dbSelectArea('F0Q')
	('F0Q')->( dbSetOrder(1) )

EndIF



Begin Transaction


oProcess:Inc1Progress(STR0018)//'Processando inventário : '
//Chamada da função do estoque
//FSModeloP7("SPEDA",1,@aAlias)
//CalcEst(,dDataAte,@aAlias,)
IF Empty(dDataAte)
	lEnd := .T.	
	Alert('Data de fechamento do inventário não preenchida')

//Ponto de entrada
ElseIf ExistBlock("SPEDALTH") 			

	cAliBLH := ExecBlock("SPEDALTH",.F.,.F.,{dDataAte,''})

	//Verifica se arquivo existe
	IF MSFile(cAliBLH+GetDBExtension(),,__LocalDriver)		
		
		dbSelectArea(cAliBLH) 
		(cAliBLH)->(dbGoTop())				
	Else
		lEnd := .T.
		Alert("Não foi encontrado arquivo do ponto de entrada SPEDALTH para compor Bloco H")		
	Endif
Elseif !lSPDBlocH
	lEnd := .T.	
	Alert('Não foi encontrada Função SPDBlocH, Verifique atualização do fonte MATXSPED')
Else
	SPDBlocH(@cAliBLH,dDataDe,dDataAte)

	oProcess:Inc1Progress(STR0012)//'Concluído'
	
	If Empty(cAliBLH)
		Conout("Nao foi encontrado dados no retorno da funçao SPDBlocH")
		lEnd := .T.					
	Else
		dbSelectArea(cAliBLH)
		(cAliBLH)->(dbGoTop())
	Endif	
Endif

IF !lEnd	
	oProcess:Inc2Progress('Processando: '+cDescric)	
		
	//Limpa Tabela
	FISAPG116(cAliBLH)
	//Grava dados
	PrInvF0M(cAliBLH)
	
	oProcess:Inc2Progress(STR0012)//'Concluído'
Else
	DisarmTransaction()	
	Alert(STR0014)//'Operação Cancelada'
Endif

End Transaction

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} PrInvF0M
Função que irá verificar se informação já está gravada no banco de dados
e também definir para qual tabela a informação deverá ser gravada.

@author Rafael S Oliveira
@since 26/02/2016
@version 11.90
/*/
//-------------------------------------------------------------------
Static function PrInvF0M(cAliBLH)

Local aArea  		:= GetArea()
Local lCmpAltTri	:=	SB5->(FieldPos('B5_ALTTRIB'))>0
Local nAliqProd		:= 0
Local nSB1Aliq		:= 0
Local cProd			:= ""
Local cClasFis		:= ""
Local nBasIcm		:= 0
Local dTFech		:= MV_PAR01
Local nValICM		:= 0
Local nMVA			:= 0
Local nI			:= 0
Local cRegra		:= cValToChar(MV_PAR02)
Local nCustmedio	:= 0
Local nQuant		:= 0
Local nTotal		:= 0
Local nValUnit  	:= 0
Local cLoja			:= ""
Local cClifor		:= ""
Local cSitualcao	:= ""
Local cDescricao	:= ""
Local cUnidade		:= ""
Local cTPCF     	:= ""
Local cConta		:= ""
Local nTamProd		:= TamSX3("B1_COD")[1]
local ntamCli		:= TamSX3("F0M_CLIFOR")[1]
Local nTamLoj		:= TamSX3("F0M_LOJA")[1]
Local lAchou		:= .F.
Local lNvcampos 	:= F0M->(FieldPos('F0M_UM'))>0 .And. F0M->(FieldPos('F0M_VUNIT'))>0 .And. F0M->(FieldPos('F0M_TPCF'))>0 .And. F0M->(FieldPos('F0M_CONTA'))>0
Local lF0QMva		:= F0Q->(fieldpos("F0Q_MVA")) > 0
Local lExistF0Q		:= .F.
Local nAliqMV		:= SuperGetMv("MV_ICMPAD",.F.,0)


Do While !(cAliBLH)->(Eof()) 
	
	cProd		:= PadR(Alltrim((cAliBLH)->COD_ITEM),nTamProd)
	
	//Se houver alteração na F0Q, posiciono para pegar o MVA e atualizar F0M_MVA		
	 lExistF0Q	:= lAchouF0Q .and. F0Q->(MsSeek(xFilial('F0Q')+ dtos(dTFech)+cProd))
	 nAliqProd	:= nAliqMV
	
	If lExistF0Q .or. SpedMotInv('',cProd,lCmpAltTri,@nAliqProd)
		
		nSB1Aliq := (cAliBLH)->ALQ_PICM // Aliquota SB1
		
		//Utiliza aliquota do produto se existir
		If nSB1Aliq > 0
			nAliqProd	:=	nSB1Aliq
		EndIf

		cClasFis	:= (cAliBLH)->COD_ORIG+(cAliBLH)->CL_CLASS
		cConta		:= (cAliBLH)->COD_CTA
		cClifor	:= ''
		cLoja		:= ''
		cTPCF		:= ''
		
		nMVA		:= iif (lExistF0Q .and. lF0QMva .and. cRegra == '2', F0Q->F0Q_MVA, 0)
		cUnidade	:= (cAliBLH)->UNID
		nQuant		:= (cAliBLH)->QTD
		nValUnit	:= (cAliBLH)->VL_UNIT
		nCustmedio	:= (cAliBLH)->VL_ITEM
		cClifor		:= SubsTring((cAliBLH)->COD_PART,4,ntamCli)
		cLoja		:= SubsTring((cAliBLH)->COD_PART,4+ntamCli,nTamLoj)
		
		IF (cAliBLH)->IND_PROP <> '0'			
			If SubsTring((cAliBLH)->COD_PART,1,3) == 'SA1'
				cTPCF		:= 'C'
			Else
				cTPCF		:= 'F'
			Endif
		Endif
		
		//0 - Item de propriedade do informante e em seu poder;
		//1 - Item de propriedade do informante em posse de terceiros
		//2 - Item de propriedade de terceiros em posse do informante
		cSitualcao  := (cAliBLH)->IND_PROP

		
		IF cRegra == '1'//Base de cálculo unitária = Somatório da Base de Cálculo ICMS ST / Quantidade em estoque	
			nBasIcm:= MediaP(xFilial("F0M"),cProd,nQuant)						
		ElseIF cRegra == '2'//Base de cálculo unitária = (Valor do Custo Médio * (1 + MVA do produto)) / Quantidade em estoque
			nBasIcm := iif(nMVA > 0, nCustmedio*(1+nMVA)/ nQuant, 0)		
		ElseIF cRegra == '3'//Base de Cálculo unitária = (Somatório do preço de aquisição + seguro + frete – IPI) / Quantidade em estoque	
			nBasIcm := PSFIPI(xFilial("F0M"),cProd,nQuant)
		ElseIF cRegra == '4'//'Valor definido através de legislação específica'		
			nBasIcm := 0
		EndIF

		nValICM		:= nBasIcm * (nAliqProd/100)
		nTotal		:= nQuant * nValICM
		

		//F0M_FILIAL+F0M_DTFECH+F0M_CODIGO+F0M_CST+F0M_SITUA+F0M_CLIFOR+F0M_LOJA+F0M_REGRA
		If !F0M->(dbSeek(xFilial("F0M")+DTOS(dTFech)+cProd+cClasFis+cSitualcao+cClifor+cLoja+cRegra ))
			RecLock("F0M",.T.)
			F0M->F0M_FILIAL	:= xFilial("F0M")
			F0M->F0M_CODIGO	:= cProd
			F0M->F0M_CST	:= cClasFis
			F0M->F0M_BASICM	:= nBasIcm
			F0M->F0M_DTFECH	:= dTFech
			F0M->F0M_VALICM	:= nValICM
			F0M->F0M_ALIQ	:= nAliqProd
			F0M->F0M_MVA	:= nMVA
			F0M->F0M_QUANT	:= nQuant
			F0M->F0M_VALCMD := nCustmedio
			F0M->F0M_SITUA	:= cSitualcao
			F0M->F0M_REGRA	:= cRegra
			F0M->F0M_CLIFOR	:= cClifor
			F0M->F0M_LOJA	:= cLoja
			F0M->F0M_TOTICM	:= nTotal
			
			//novos campos para compor SPED
			IF lNvcampos
				F0M->F0M_UM		:= cUnidade     //02 - Unidade.
				F0M->F0M_VUNIT	:= nValUnit 	//04 - Valor Unidade.
				F0M->F0M_TPCF	:= cTPCF	    //Cliente/Fornecedor.
				F0M->F0M_CONTA	:= cConta
			Endif
			
			MsUnLock()
		Else
			RecLock("F0M",.F.)
			F0M->F0M_VALICM	+= nValICM
			F0M->F0M_QUANT	+= nQuant
			F0M->F0M_VALCMD += nCustmedio
			F0M->F0M_TOTICM	+= nTotal
			F0M->F0M_BASICM	+= nBasIcm
			If lNvcampos
				F0M->F0M_VUNIT	+= nValUnit 	//04 - Valor Unidade.
			Endif
			MsUnLock()
		Endif
		lAchou := .T.
	Endif
	
	(cAliBLH)->(dbSkip())
Enddo

IF lAchou
	MsgInfo(STR0013)//'Importação Concluída'
else	
	Alert('Não foram encontrados produtos para data de fechamento de estoque informada')
Endif

(cAliBLH)->(dbCloseArea())
Ferase(cAliBLH+GetDBExtension())

Return



//-------------------------------------------------------------------
/*/{Protheus.doc} MediaP
Função para calculo da media ponderada
cRegra == '1' - Base de cálculo unitária = Somatório da Base de Cálculo ICMS ST / Quantidade em estoque	

@author Rafael S Oliveira
@since 26/02/2016
@version 11.90
/*/
//-------------------------------------------------------------------
Function MediaP(cFil,cProduto,nQuant)
Local aArea  	:= GetArea()
Local cAlias 	:= GetNextAlias()
Local nRet		:= 0
Local dTFech	:= MV_PAR01
Local dDataDe    := FirstDay(dTFech) 
Local dDataAte   := dTFech
Local nTotal	:= 0
Local nTtQuant	:= 0
Local cAliasSFT := ""
Local lAchouFT	:= .F.
cProduto := alltrim(cProduto)

//Verifica se exsiste nota de entrada para este produto
BeginSql Alias cAlias

SELECT SUM(SFT.FT_QUANT) QUANT
FROM 	%TABLE:SFT% SFT
	WHERE  SFT.FT_FILIAL=%XFILIAL:SFT%
	AND SFT.FT_PRODUTO = %EXP:cProduto%
	AND SFT.FT_TIPO NOT IN ('D','B')
	AND SFT.FT_TIPOMOV = 'E'
	AND SFT.FT_DTCANC = ''
	AND SFT.FT_ENTRADA <=  %EXP:dDataAte%
	AND SFT.%NOTDEL%	
EndSql
DbSelectArea (cAlias)
IF (cAlias)->QUANT >= nQuant
	lAchouFT:= .T.	
	
	(cAlias)->(dbCloseArea()) 
Else
	(cAlias)->(dbCloseArea()) 
	Return 0
Endif


IF lAchouFT
	while nTtQuant < nQuant
	cAliasSFT	:=	GetNextAlias()
	   
	BeginSql Alias cAliasSFT	
		SELECT SUM(SFT.FT_QUANT) QUANT, SUM(SFT.FT_BASERET+SFT.FT_BASNDES) AS SOMA
		FROM 	%TABLE:SFT% SFT
		WHERE  SFT.FT_FILIAL=%XFILIAL:SFT%
		AND SFT.FT_PRODUTO = %EXP:cProduto%
		AND SFT.FT_TIPO NOT IN ('D','B')
		AND SFT.FT_TIPOMOV = 'E'
		AND SFT.FT_DTCANC = ''		
		AND SFT.FT_ENTRADA >=  %EXP:dDataDe%
		AND SFT.FT_ENTRADA <=  %EXP:dDataAte%
		AND SFT.%NOTDEL%	
	EndSql
	DbSelectArea (cAliasSFT)

	nTotal   += (cAliasSFT)->SOMA
	nTtQuant += (cAliasSFT)->QUANT

	
	//Primeiro dia
	dDataDe	:= FirstDay(dDataDe)
	dDataDe := dDataDe - 1
	dDataDe	:= FirstDay(dDataDe)

	//Ultimo Dia
	dDataAte := FirstDay(dDataAte)
	dDataAte :=  dDataAte - 1
	
	(cAliasSFT)->(dbCloseArea()) 
	Enddo

	nRet := nTotal / nTtQuant

	    
Endif

RestArea(aArea)

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} PSFIPI
Função que realiza calculo da media ponderada
cRegra == '3'- Base de Cálculo unitária = (Somatório do preço de aquisição + seguro + frete – IPI) / Quantidade em estoque	

@author Rafael S Oliveira
@since 26/02/2016
@version 11.90
/*/
//-------------------------------------------------------------------
Function PSFIPI(cFil,cProduto,nQuant)

Local aArea  	:= GetArea()
Local cAlias 	:= GetNextAlias()
Local nRet		:= 0
Local dTFech	:= MV_PAR01
Local dDataDe    := FirstDay(dTFech) 
Local dDataAte   := dTFech
Local nTotal	:= 0
Local nTtQuant	:= 0
Local cAliasSFT := ""
Local lAchouFT	:= .F.
cProduto := alltrim(cProduto)

//Verifica se exsiste nota de entrada para este produto
BeginSql Alias cAlias

SELECT SUM(SFT.FT_QUANT) QUANT
FROM 	%TABLE:SFT% SFT
	WHERE  SFT.FT_FILIAL=%XFILIAL:SFT%
	AND SFT.FT_PRODUTO = %EXP:cProduto%
	AND SFT.FT_TIPO NOT IN ('D','B')
	AND SFT.FT_TIPOMOV = 'E'
	AND SFT.FT_DTCANC = ''
	AND SFT.FT_ENTRADA <=  %EXP:dDataAte%
	AND SFT.%NOTDEL%	
EndSql

DbSelectArea (cAlias)
IF (cAlias)->QUANT >= nQuant
	lAchouFT:= .T.	
	
	(cAlias)->(dbCloseArea()) 
Else
	(cAlias)->(dbCloseArea()) 
	Return 0
Endif

IF lAchouFT
	while nTtQuant < nQuant
	cAliasSFT	:=	GetNextAlias()
	   
	BeginSql Alias cAliasSFT	
		SELECT SUM(SFT.FT_QUANT) QUANT, SUM(SFT.FT_VALCONT-SFT.FT_VALIPI) AS SOMA
		FROM 	%TABLE:SFT% SFT
		WHERE  SFT.FT_FILIAL=%XFILIAL:SFT%
		AND SFT.FT_PRODUTO = %EXP:cProduto%
		AND SFT.FT_TIPO NOT IN ('D','B')
		AND SFT.FT_TIPOMOV = 'E'
		AND SFT.FT_DTCANC = ''		
		AND SFT.FT_ENTRADA >=  %EXP:dDataDe%
		AND SFT.FT_ENTRADA <=  %EXP:dDataAte%
		AND SFT.%NOTDEL%	
	EndSql
	DbSelectArea (cAliasSFT)

	nTotal   += (cAliasSFT)->SOMA
	nTtQuant += (cAliasSFT)->QUANT

	
	//Primeiro dia
	dDataDe	:= FirstDay(dDataDe)
	dDataDe := dDataDe - 1
	dDataDe	:= FirstDay(dDataDe)

	//Ultimo Dia
	dDataAte := FirstDay(dDataAte)
	dDataAte :=  dDataAte - 1
	
	(cAliasSFT)->(dbCloseArea())     
	Enddo

	nRet := nTotal / nTtQuant

	
Endif

RestArea(aArea)

Return nRet  
//-------------------------------------------------------------------
/*/{Protheus.doc} AjustaSX1
Função que realiza o ajuste SX1 para a pergunta inicial da rotina.

@author Rafael S Oliveira
@since 26/02/2016
@version 11.90
/*/
//-------------------------------------------------------------------
Static Function AjustaSX1()
Local aHelpPor :={}

aHelpPor	:=	{}
Aadd( aHelpPor	, "Informe a Data de Fechamento")
Aadd( aHelpPor	, "de  inventário")
PutSx1("FISA116","01","Data de Fech. inventário","Data de Fech. inventário","Data de Fech. inventário",;
"mv_ch1","D",8,0,0,"G","NaoVazio()","","","","mv_par01","","","","",;
"","","","","","","","","","","","",aHelpPor,aHelpPor,aHelpPor)

aHelpPor	:=	{}
Aadd( aHelpPor	, "Regra a ser Aplicada")
Aadd( aHelpPor	, "para Calculo importação.")
PutSx1("FISA116","02","Regra a ser Aplicada","Regra a ser Aplicada","Regra a ser Aplicada",;
"mv_ch2","C",1,0,1,"C","","","","","mv_par02","1-Md.Pd.ICMS/ST","1-Md.Pd.ICMS/ST","1-Md.Pd.ICMS/ST","",;
"2-Cust.Méd. MVA","2-Cust.Méd. MVA","2-Cust.Méd. MVA","3-Pr+frt+Sg-IPI","3-Pr+frt+Sg-IPI","3-Pr+frt+Sg-IPI","4-Legis. Esp.","4-Legis. Esp.","4-Legis. Esp.","","","",aHelpPor,aHelpPor,aHelpPor)

//FISR116
Aadd( aHelpPor	, "Informe a Data de Fechamento")
Aadd( aHelpPor	, "de  inventário")
PutSx1("FSR116","01","Data de Fechamento inventário","Data de Fechamento inventário","Data de Fechamento inventário",;
"mv_ch1","D",8,0,0,"G","","","","","mv_par01","","","","",;
"","","","","","","","","","","","",aHelpPor,aHelpPor,aHelpPor)


Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ValidForm     ºAutor  ³ Rafael dos Santos   º Data ³ 17/11/2016 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validação das informações digitadas no form.            	        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAFIS                                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³																  					  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Objeto                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ValidForm(oModel)

Local lRet		:=	.T.
Local dFech		:=	oModel:GetValue ('FISA116MOD','F0M_DTFECH')
Local cCod		:=	oModel:GetValue ('FISA116MOD','F0M_CODIGO')
Local cCST		:=	oModel:GetValue ('FISA116MOD','F0M_CST')
Local cSit		:=	oModel:GetValue ('FISA116MOD','F0M_SITUA')
Local cCliFor	:=	oModel:GetValue ('FISA116MOD','F0M_CLIFOR')
Local cLoja		:=	oModel:GetValue ('FISA116MOD','F0M_LOJA')
Local cRegra	:=	oModel:GetValue ('FISA116MOD','F0M_REGRA')
Local nOp		:=	oModel:GetOperation()
Local cRegisto	:= ""

//F0M_FILIAL+DTOS(F0M_DTFECH)+F0M_CODIGO+F0M_CST+F0M_SITUA+F0M_CLIFOR+F0M_LOJA+F0M_REGRA
If nOp == 3   //Inclusão
	DbSelectArea ("F0M")  //Valores de exclusão de PIS e Cofins para sociedade cooperativa.
	F0M->(DbSetOrder (1))
	If F0M->(DbSeek(xFilial("F0M")+DTOS(dFech)+cCod+cCST+cSit+cCliFor+cLoja+cRegra))
		Help(" ",1,"Help","Help","Registro já cadastrado",1,0)//Registro já cadastrado
		Return .F.
	EndIF		
EndIF

If nOp == 4 // Alterando registro
	dbSelectArea("F0M")
	cRegisto    := F0M->(RECNO())
	F0M->(DbSetOrder (1))
	If F0M->(DbSeek(xFilial("F0M")+DTOS(dFech)+cCod+cCST+cSit+cCliFor+cLoja+cRegra))
		 IF F0M->(RECNO()) <> cRegisto
			Help(" ",1,"Help","Help","Registro já cadastrado",1,0)//Registro já cadastrado
			Return .F.
		 EndIf   
	EndIF
EndIF

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} FISAPG116
Função apaga registros antigos em caso de reprocessar mesmo periodo

@author Rafael S Oliveira
@since 26/02/2016
@version 11.90
/*/
//-------------------------------------------------------------------
Function FISAPG116(cAliBLH)
Local dTFech	:= MV_PAR01
Local cRegra	:= cValToChar(MV_PAR02)
Local cClifor	:= ""
Local cLoja		:= ""
Local cProd		:= ""
Local cClasFis	:= ""
Local cSitualcao:= ""
Local nTamProd	:= TamSX3("B1_COD")[1]
local ntamCli	:= TamSX3("F0M_CLIFOR")[1]
Local nTamLoj	:= TamSX3("F0M_LOJA")[1]
Local lCmpAltTri:=	SB5->(FieldPos('B5_ALTTRIB'))>0
Local nAliqProd := 0
Local lF0Q		:= .F.

Do While !(cAliBLH)->(Eof()) 
	cProd		:= PadR(Alltrim((cAliBLH)->COD_ITEM),nTamProd)
	cClasFis	:= (cAliBLH)->COD_ORIG+(cAliBLH)->CL_CLASS
	cSitualcao  := (cAliBLH)->IND_PROP
	cClifor		:= SubsTring((cAliBLH)->COD_PART,4,ntamCli)
	cLoja		:= SubsTring((cAliBLH)->COD_PART,4+ntamCli,nTamLoj)
	
	//Verifico se há alteração referente ao produto na tabela F0Q
	lF0Q:= lAchouF0Q .and. F0Q->(MsSeek(xFilial('F0Q')+ dtos(dTFech)+cProd))

	If lF0Q .or. SpedMotInv('',cProd,lCmpAltTri,nAliqProd)
		If F0M->(dbSeek(xFilial("F0M")+DTOS(dTFech)+cProd+cClasFis+cSitualcao+cClifor+cLoja+cRegra ))
				RecLock("F0M")
				F0M->(dbDelete())
				MsUnLock()
		Endif
	Endif
	
	(cAliBLH)->(dbSkip())
	
Enddo

//retorna Arquivo temporario para primeira posição
(cAliBLH)->(dbGoTop())

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} A116ChgF3
Funcao utilizada para trocar a consulta F3 em momento de execucao dependendo
da opcao informada

@param 	cCmpF3 - Nomde do campo para fazer a validacao, o conteudo eh retornado pela classe GetValue( cModel , cCmpF3 )
		cModel - Id do modelo para passar na funcao GetValue( cModel , cCmpF3 )
		
@return cF3 - Retorna o nome da consulta F3 a ser utilizada
			
@author Rafael
@since 24/09/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function A116ChgF3 (cCmpF3,cModel)
Local	oModel	:= 	FWModelActive()
Local	cF3		:=	""
Local	cGet	:=	oModel:GetValue( cModel , cCmpF3 )
Local lPart	:= F0M->(FieldPos("F0M_TPCF")) > 0
Local cPart	:= ""

If lPart
	cPart:=oModel:GetValue(cModel,'F0M_TPCF')
EndiF 

If lPart .AND. !Empty(cPart)
	IF cPart == "C"
		cF3			:=	"SA1"	
	ElseIF cpart == "F"
		cF3			:=	"SA2A"	
	EndIF	
Else
	If cGet == "0"
		cF3			:=	"SA1"
	Else
		cF3			:=	"SA2A"
	Endif	
EndIF 

Return cF3
