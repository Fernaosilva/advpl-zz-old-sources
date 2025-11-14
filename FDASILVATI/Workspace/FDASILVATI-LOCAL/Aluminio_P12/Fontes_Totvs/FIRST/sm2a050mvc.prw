#Include 'Protheus.ch'
#Include 'sm2a050.ch'
#INCLUDE 'FWMVCDEF.CH'

static lCopying

//------------------------------------------------------------------------------
/*/{Protheus.doc} SM2A050MVC()
	Tipos de Entrada e Saida

@sample 	SM2A050MVC() 
@since		30/11/2015       
@version	P12   
/*/
//------------------------------------------------------------------------------
Function sm2a050mvc()
Local oBrowse

oBrowse=FWMBrowse():New()
oBrowse:setAlias('SF4')
oBrowse:setDescription(STR0001) //"Tipos de Entrada e Saida"
oBrowse:Activate()

Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
	Criacao do MenuDef.

@sample 	Menudef() 
@param		Nenhum
@return	 	aMenu, Array, Opção para seleção no Menu
@since		30/11/2015       
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function ModelDef()
Local oStruSF4 := FWFormStruct( 1, 'SF4')
Local oModel

oModel := MPFormModel():New('SM2A050MVC',/*bPreValid*/, { |oMdl| posvalid( oMdl ) }, /*bCommit*/, /*bCancel*/ )
oModel:AddFields( 'SF4MASTER', /*cOwner*/, oStruSF4)
oModel:SetVldActivate({ |oMdl| preactivate( oMdl ) })
oModel:SetDescription(STR0001) //"Tipos de Entrada e Saida"

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
	Definição da interface

@since   	30/11/2015
@version 	P12
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel   := modeldef()
Local oStruSF4 := FWFormStruct( 2, 'SF4' )
Local oView

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( 'VIEW_SF4', oStruSF4, 'SF4MASTER' )
oView:CreateHorizontalBox( 'TELA' , 100 )
oView:SetOwnerView( 'VIEW_SF4', 'TELA' )
oView:SetCloseOnOk({|| .T.})

Return oView

/*
MenuDef
*/
Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina TITLE STR0004 ACTION 'AxPesqui' 			 OPERATION 1 ACCESS 0
ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.SM2A050MVC' OPERATION 2 ACCESS 0
ADD OPTION aRotina TITLE STR0006 ACTION 'VIEWDEF.SM2A050MVC' OPERATION 3 ACCESS 0
ADD OPTION aRotina TITLE STR0007 ACTION 'VIEWDEF.SM2A050MVC' OPERATION 4 ACCESS 0
ADD OPTION aRotina TITLE STR0008 ACTION 'VIEWDEF.SM2A050MVC' OPERATION 5 ACCESS 0
ADD OPTION aRotina TITLE STR0009 ACTION 'VIEWDEF.SM2A050MVC' OPERATION 8 ACCESS 0
ADD OPTION aRotina TITLE STR0014 ACTION 'M2A050Video(.T.)'	 OPERATION 3 ACCESS 0
ADD OPTION aRotina TITLE STR0019 ACTION 'SM2A050COPY' OPERATION 9 ACCESS 0

Return aRotina

Function SM2A050COPY()
Local lRet := .F.
Local oModel := FWLoadModel("SM2A050MVC")

oModel:SetOperation(MODEL_OPERATION_INSERT)

If oModel:Activate(.T.)
	oSF4 := oModel:GetModel("SF4MASTER")
	oSF4:SetValue("F4_TIPO", oSF4:GetValue("F4_TIPO"), .T.) //Forçar gatilhos e validações
	lRet := FWExecView(SmOpcDesc(MODEL_OPERATION_INSERT), "SM2A050MVC", MODEL_OPERATION_INSERT, , , , , , , , , oModel)
	oModel:Deactivate()
EndIf

Return lRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} preactivate
	Validação do cadastro

@sample 	preactivate(oMdl) 
@param		oMdl : Modelo
@return	 	Logico
@since		30/11/2015       
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function preactivate(oMdl)
Local nOpcx    := oMdl:GetOperation()
Local lRet     := .T.

If nOpcx == MODEL_OPERATION_DELETE

	lRet = SmCanDel(.T.,{	{"SD1",16, .T.} ;
						,	{"SD2",15, .T.} ;
						,	{"SC6", 7, .T.} ;
						,	{"SC8", 7, .T.} ;
						,	{"SFM", 2, .T.} ;
						,	{"SFM", 3, .T.} ;
						,	{"SB1", 1, .F., {|| SB1->B1_TE == SF4->F4_COD  }} ;
						,	{"SX1", 1, .F., {|| SX1->X1_GRUPO == "M4M010" .AND. Alltrim(SX1->X1_CNT01) == SF4->F4_COD }} ;
						,	{"SB1", 1, .F., {|| SB1->B1_TS == SF4->F4_COD  }} ;
				},SF4->F4_COD,"SF4")
EndIf

Return lRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} PosValid
	Pós Validação do cadastro

@sample 	posvalid(oMdl) 
@param		oMdl : Modelo
@return	 	Logico
@since		01/12/2015       
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function posvalid(oMdl)
Local nOpcx		:= oMdl:GetOperation()
Local lRet		:= .T.
Local oCab      := oMdl:GetModel("SF4MASTER")
Local lIntegra	:= oCab:GetValue("F4_IPDV") == "1" .And. oCab:GetValue("F4_IPDVATV") == "1"
Local nRecno	:= SF4->(Recno())

IF (nOpcx == MODEL_OPERATION_INSERT .OR. nOpcx == MODEL_OPERATION_UPDATE)
	If oCab:GetValue("F4_PISCOF") $ "1/3" .And. Empty(oCab:GetValue("F4_CSTPIS")) 
		Help(2,"CSTPIS","O campo de situação tributaria PIS está vazio. Esta TES está configurada para reter PIS." ,;
						"Preencha o campo Sit.Trib.Pis ou altere o campo Retem PIS para não.")	
		lRet := .F.
	EndIf  
	
	If lRet .And. oCab:GetValue("F4_PISCOF") $ "2/3" .And. Empty(oCab:GetValue("F4_CSTCOF")) 
		Help(2,"CSTPIS","O campo de situação tributaria COFINS está vazio. Esta TES está configurada para reter COFINS." ,;
						"Preencha o campo Sit.Trib.Pis ou altere o campo Retem COFINS para não.")	
		lRet := .F.
	EndIf
	
	If lRet .And. oCab:GetValue("F4_ICM") == "1" .And. oCab:GetValue("F4_SITTRIB") $ "30/40/41/50" .And. Empty(oCab:GetValue("F4_MOTICMS"))
		Help(2,"CSTICM", STR0015, STR0016) //"Este TES está configurado para calcular ICMS."##"Informe o motivo da denoneração do ICMS ou altere o campo Sit.Trib.ICM com o CST correto para o imposto."
		lRet := .F.
	EndIf 
	
	If lRet .And. oCab:GetValue("F4_ICM") == "2" .And. !oCab:GetValue("F4_SITTRIB") $ "00/30/40/41/10/60/50/90/51"
		Help(2,"CSTICM", STR0017, STR0018) //"Este TES está configurado para não calcular ICMS."##"Altere o campo Sit.Trib.ICM com o CST correto para o imposto." 
		lRet := .F.
	EndIf
	
	If lRet
		lRet := ValTesIss("M")
	EndIf
	
	If lRet .And. !Empty(oCab:GetValue("F4_CFDEVOL")) .And. oCab:GetValue("F4_PODER3") != "N"
		SmHelp(2,"CFDEV", STR0020, STR0021) //"Não é possível reaproveitar TES para devolução de beneficiamento."##"Deixe o campo 'CFOP De Devolução' em branco ou altere o campo 'Poder Terc.' para 'Não Controla'."
		lRet := .F.
	EndIf
	
	If lRet .And. !Empty(oCab:GetValue("F4_CFDEVOL")) .And. !Empty(oCab:GetValue("F4_TESDV"))
		SmHelp(2,"CFDEV", STR0022, STR0023) //"Tes de Devolução ja definido."##"Não informar CFOP de devolução quando um TES de devolução ja está definido."
		lRet := .F.
	EndIf
ENDIF

If lRet .AND. nOpcx <> MODEL_OPERATION_VIEW
	IF lIntegra
		Sm010Integra("SF4", {nRecno}, GetMV("MV_UMOVMAN"))
	ENDIF
EndIf

Return lRet