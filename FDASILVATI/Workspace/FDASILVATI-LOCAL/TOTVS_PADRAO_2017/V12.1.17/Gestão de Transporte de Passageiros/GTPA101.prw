#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'GTPA101.CH'
#INCLUDE "TBICONN.CH"


//-------------------------------------------------------------------
/*/{Protheus.doc} GTPA101()
Prestação de Contas Manual

@sample GTPA101()

@return oBrowse  Retorna o Cadastro de Prestação de Contas Manual

@author Thiago Henrique dos Santos - Consultir
@since 31/03/2014
@version P12		
/*/
//-------------------------------------------------------------------
Function GTPA101()

Local oBrowse
 
Private aRotina 	:= MenuDef()
	
oBrowse := FWMBrowse():New()

oBrowse:SetAlias('GIB')
oBrowse:SetDescription(STR0001)	// "Prestação de Contas Manual"

// -------------------+
// Adição de Lengenda |
// -------------------+
oBrowse:AddLegend( "GIB_BIlOK == 0  ", "RED"	, STR0017)//#"Lote não Digitado"
oBrowse:AddLegend( "GIB_BIlOK > 0  .AND. GIB_BILOK < GIB_BILTOT", "YELLOW"	,STR0018)//#"Lote em Digitação" 
oBrowse:AddLegend( "GIB_BIlOK > 0  .AND. GIB_BILOK == GIB_BILTOT .AND. GIB_OK <> '1' "  , "BLUE", STR0019 )//#"Lote Digitado"
oBrowse:AddLegend( "GIB_OK == '1' ", "GREEN", STR0020 ) //#"Lote Fechado"
oBrowse:Activate()

Return oBrowse


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()
Definição do modelo de Dados

@sample ModelDef()

@return oModel  Retorna o Modelo de dados	

@author Thiago Henrique dos Santos - Consultir
@since 31/03/2014
@version P12
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oModel   
Local oStruGIB := FWFormStruct(1,'GIB')
Local oStruGIC := FWFormStruct(1,'GIC')

Local bPost	:= { |oModel| PosValid(oModel)}
	
oModel := MPFormModel():New('GTPA101',/*BPRE */,bPost,/*bCommit*/)

//gatilho localidade de origem
oStruGIC:AddTrigger('GIC_LOCORI'  , ;             		    	// [01] Id do campo de origem
			  		 'GIC_NLOCOR'  , ;              		   	// [02] Id do campo de destino
					 { || .T.} , ; 	   				  		// [03] Bloco de codigo de validação da execução do gatilho
					 { |x| Posicione("GI1",1,xFilial("GI1")+oModel:GetValue('GICDETAIL','GIC_LOCORI'),"GI1_DESCRI") } )	// [04] Bloco de codigo de execução do gatilho

oStruGIC:AddTrigger('GIC_LOCORI'  , ;             		    	// [01] Id do campo de origem
			  		 'GIC_HORA'  , ;              		   	// [02] Id do campo de destino
					 { || .T.} , ; 	   				  		// [03] Bloco de codigo de validação da execução do gatilho
					 { |x| "" } )	// [04] Bloco de codigo de execução do gatilho

oStruGIC:AddTrigger('GIC_LOCDES'  , ;             		    	// [01] Id do campo de origem
			  		 'GIC_NLOCDE'  , ;              		   	// [02] Id do campo de destino
					 { || .T.} , ; 	   				  		// [03] Bloco de codigo de validação da execução do gatilho
					 { |x| Posicione("GI1",1,xFilial("GI1")+oModel:GetValue('GICDETAIL','GIC_LOCDES'),"GI1_DESCRI") } )	// [04] Bloco de codigo de execução do gatilho

oStruGIC:AddTrigger('GIC_LOCDES'  , ;             		    	// [01] Id do campo de origem
			  		 'GIC_HORA'  , ;              		   	// [02] Id do campo de destino
					 { || .T.} , ; 	   				  		// [03] Bloco de codigo de validação da execução do gatilho
					 { |x| "" } )	// [04] Bloco de codigo de execução do gatilho

					 
oModel:AddFields('GIBMASTER',/*cOwner*/,oStruGIB)
oModel:AddGrid( 'GICDETAIL', 'GIBMASTER', oStruGIC,,{ |oModelGrid| PosValLin(oModelGrid)})
oModel:SetDescription(STR0001)//#"Prestação de Contas Manual"
oModel:GetModel( 'GICDETAIL' ):SetNoDeleteLine( .T. )
oModel:SetRelation( 'GICDETAIL', {{ 'GIC_FILIAL', 'xFilial( "GIC" )'},{ 'GIC_LOTE', 'GIB_LOTE' }},GIC->( IndexKey(1) ))
oModel:SetPrimaryKey({"GIB_FILIAL","GIB_LOTE"})

Return oModel


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()
Definição da interface

@sample ViewDef()

@return oView  Retorna o objeto da View

@author Thiago Henrique dos Santos - Consultir
@since 31/03/2014
@version P12
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FWLoadModel( 'GTPA101' )  
Local oView    := FWFormView():New()
Local oStruGIB := FWFormStruct(2, 'GIB')
Local oStruGIC := FWFormStruct(2, 'GIC')

oStruGIB:RemoveField('GIB_OK') 

oStruGIB:SetProperty('*', MVC_VIEW_CANCHANGE, .F. )

oView:SetModel(oModel)
oView:AddField('VIEW_GIB' ,oStruGIB,'GIBMASTER')
oView:AddGrid('VIEW_GIC' ,oStruGIC,'GICDETAIL')
oView:CreateHorizontalBox('SUPERIOR', 30)
oView:CreateHorizontalBox('INFERIOR', 70)
oView:SetOwnerView('VIEW_GIB','SUPERIOR')
oView:SetOwnerView('VIEW_GIC','INFERIOR')

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
Definição do Menu

@sample MenuDef()

@return aRotina  Retorna uma Array com as opções do menu

@author Thiago Henrique dos Santos - Consultir
@since 31/03/2014
@version P12
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aRotina := {}

ADD OPTION aRotina TITLE "Legenda"  ACTION "GTPA101Leg()" 		OPERATION 1 ACCESS 0 //# Legenda
ADD OPTION aRotina TITLE STR0003    ACTION 'VIEWDEF.GTPA101' 	OPERATION 2 ACCESS 0 //# Visualizar
ADD OPTION aRotina TITLE STR0004    ACTION 'VIEWDEF.GTPA101A'	OPERATION 3 ACCESS 0 //# Abertura de Lote 
ADD OPTION aRotina TITLE STR0005    ACTION 'VIEWDEF.GTPA101' 	OPERATION 4 ACCESS 0 //# Manutenção de Lote
ADD OPTION aRotina TITLE STR0006    ACTION 'GA101FECHA()' 		OPERATION 4 ACCESS 0 //# Fechamento de Lote

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} PosValid(oModel)
Valida linha de Grid do modelo na manutenção de lote

@sample PosValid(oModel)

@return 	lRet 	Retorna o resultado da Validação da Linha de Grid
@param 		oModel  Recebe o Modelo de Dados

@author Thiago Henrique dos Santos - Consultir
@since 15/04/2014
@version P12		
/*/
//-------------------------------------------------------------------
Static Function PosValid(oModel)

Local lRet 			:= .T.
Local oModelGrid 	:= oModel:GetModel("GICDETAIL")
Local nI 			:= 0
Local nBilOK 		:= 0

For nI := 1 To oModelGrid:Length()
	
	oModelGrid:GoLine(nI)
	
	If !Empty(oModelGrid:GetValue("GIC_HORA")) .OR. oModelGrid:GetValue("GIC_ABERTO") == "1" ;
		.OR. oModelGrid:GetValue("GIC_CANCEL") == "1"
		nBilOk += 1
	Endif
Next nI

oModel:SetValue('GIBMASTER', 'GIB_BILOK', nBilOk)

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} PosValLin(oModelGrid)
Valida linha de gride do modelo na manutenção de lote

@sample PosValLin(oModelGrid)

@return 	lRet  		Retorna o resultado da Validação

@param 		oModelGrid  Recebe o Modelo de Dados da Grid

@author Thiago Henrique dos Santos - Consultir
@since 15/04/2014
@version P12		
/*/
//-------------------------------------------------------------------
Static Function PosValLin(oModelGrid)

Local lRet := .T.

If oModelGrid:GetValue("GIC_CANCEL") <> "1" .AND. oModelGrid:GetValue("GIC_ABERTO") <> "1"

	If Empty(oModelGrid:GetValue("GIC_HORA"))
		Help(,,"Help", "GTPA101", STR0021 , 1,0  )//#"O horário da linha deve ser informado"
		lRet := .F.
	Endif
	
ElseIf oModelGrid:GetValue("GIC_CANCEL") <> "1" .AND. oModelGrid:GetValue("GIC_ABERTO") == "1"

	If Empty(oModelGrid:GetValue("GIC_LOCORI")) .OR. Empty(oModelGrid:GetValue("GIC_LOCDES"))
		Help(,,"Help", "GTPA101", STR0022 , 1,0  )//#"As localidades de origem e destino devem ser informadas."
		lRet := .F.
	Endif
	
Endif

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} GA101Fecha()
Fechamento de Lote

@sample GA101Fecha( )

@return nil

@author Thiago Henrique dos Santos - Consultir
@since 15/04/2014
@version P12		
/*/
//-------------------------------------------------------------------
Function GA101FECHA()

IF GIB->GIB_BILOK < GIB->GIB_BILTOT
	Help(,,"Help", "GTPA101", STR0023 , 1,0  )	//#"É necessário confirmar todos os bilhetes do lote para fechá-lo."
ElseIF GIB->GIB_OK == "1"
	Help(,,"Help", "GTPA101", STR0024 , 1,0  )	//#"Lote já fechado anteriormente."
Else
	RecLock("GIB",.F.)
		GIB->GIB_OK := "1"
	GIB->(MsUnlock())
Endif

Return nil



//+--------------------------------------------------------------------------
/*/{Protheus.doc} 
GTPA101Leg
Description
Exibe tela de Legenda
@owner lucas.brustolin
@author lucas.brustolin
@since 24/09/2014
@param Params
@return Returns
@sample Samples
@project Projects
@menu Menu
@version Version
@obs Obs
@history History
/*/
//+--------------------------------------------------------------------------
Function GTPA101Leg()

oLegenda := FwLegend():New()

oLegenda:Add( "", "BR_VERMELHO"	, STR0017 ) //#"Lote não Digitado"
oLegenda:Add( "", "BR_AMARELO"	, STR0018 ) //#"Lote em Digitação"
oLegenda:Add( "", "BR_AZUL"		, STR0019 ) //#"Lote Digitado"
oLegenda:Add( "", "BR_VERDE"	, STR0020 ) //#"Lote Fechado"

oLegenda:Activate()
oLegenda:View()
oLegenda:DeActivate()

Return(Nil)
 