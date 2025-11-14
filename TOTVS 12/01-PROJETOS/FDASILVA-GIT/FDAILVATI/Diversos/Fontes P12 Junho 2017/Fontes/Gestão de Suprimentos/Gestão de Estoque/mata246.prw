#INCLUDE 'Protheus.ch'
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "MATA246.CH"


//-------------------------------------------------------------------
/*/{Protheus.doc} MATA246()
Movimentos Internos WMS

@author Bruno.Schmidt
@since  01/10/2015
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function MATA246()
Local oBrowse:= FWMBrowse():New()

private aRotina := menudef()

oBrowse:SetAlias('DH1')
oBrowse:SetDescription(STR0001)
oBrowse:SetFilterDefault( "DH1_STATUS=='1'" )
oBrowse:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
Definição do Menu

@author Bruno.Schmidt
@since  01/10/2015
@version 1.0
@return aRotina
/*/
//-------------------------------------------------------------------	
Static Function MenuDef()

Local aRotina := {}

ADD OPTION aRotina Title STR0002 Action 'VIEWDEF.MATA246'	OPERATION 2 ACCESS 0	// Visualizar
ADD OPTION aRotina Title STR0003 Action 'VIEWDEF.MATA246'	OPERATION 5 ACCESS 0    // Excluir

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()
Definicao do Modelo

@author Bruno.Schmidt
@since  01/10/2015
@version 1.0
@return oModel
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruDH1	:= FWFormStruct( 1, 'DH1')

Local oModel	:= Nil 
		
//-- Cria a estrutura basica
oModel := MPFormModel():New('MATA246', /* bPreValidacao*/,{|| MATA246VLD()}/*bPosValidacao*/, {|oModel| MATA246EST(oModel)}/*bCommit*/, /*bCancel*/ )

//--	Adiciona o componente de formulario no model 
oModel:AddFields( 'DH1MASTER', /*cOwner*/  , oStruDH1)

//-- Configura o model
oModel:SetPrimaryKey( {} )

oModel:SetDescription(STR0001) 

oModel:GetModel( 'DH1MASTER' ):SetDescription(STR0001)


Return oModel


//--------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()
Definicao da View

@author Bruno.Schmidt
@since  01/10/2015
@version 1.0
@return oView
/*/
//--------------------------------------------------------------------
Static Function ViewDef()

Local oModel	:= FWLoadModel( 'MATA246' )
Local oStruDH1	:= FWFormStruct( 2, 'DH1')


oView := FWFormView():New()

//-- Associa o View ao Model
oView:SetModel( oModel )

//-- Insere os componentes na view
oView:AddField( 'VIEW_DH1'	, oStruDH1,	'DH1MASTER' )

//-- Cria os Box's
oView:CreateHorizontalBox( 'CORPO'	,100)

//-- Associa os componentes Cabecalio
oView:SetOwnerView( 'VIEW_DH1'	, 'CORPO')

Return oView

//--------------------------------------------------------------------
/*/{Protheus.doc} MATA246VLD()
Função apra exclusão da DH1

@author Bruno.Schmidt
@since  01/10/2015
@version 1.0
@return NIL
/*/
//--------------------------------------------------------------------
Static Function MATA246VLD()
Local lRet       := .T.
Local oOrdSerDel := Nil

If !Empty(DH1->DH1_SERVIC)
	oOrdSerDel := WMSDTCOrdemServicoDelete():New()
	oOrdSerDel:SetIdDCF(DH1->DH1_IDDCF)
	If oOrdSerDel:LoadData()
		If !oOrdSerDel:CanDelete()
			WmsMessage(oOrdSerDel:GetErro())
			lRet := .F.
		EndIf
	EndIf							
EndIf

Return lRet

//--------------------------------------------------------------------
/*/{Protheus.doc} MATA246EST(oModel)
Função apra exclusão da DH1

@author Bruno.Schmidt
@since  01/10/2015
@version 1.0
@return NIL
/*/
//--------------------------------------------------------------------
Static Function MATA246EST(oModel)
Local lRet      := .T.
Local oOrdSerDel:= Nil

Begin Transaction
	If !Empty(DH1->DH1_SERVIC)
		oOrdSerDel := WMSDTCOrdemServicoDelete():New()
		oOrdSerDel:SetIdDCF(DH1->DH1_IDDCF)
		If oOrdSerDel:LoadData()
			If !oOrdSerDel:DeleteDCF()
				WmsMessage(oOrdSerDel:GetErro())
				lRet := .F.
			EndIf
		EndIf							
	EndIf
	If lRet
		lRet := FwFormCommit(oModel)
	EndIf
End Transaction
Return lRet