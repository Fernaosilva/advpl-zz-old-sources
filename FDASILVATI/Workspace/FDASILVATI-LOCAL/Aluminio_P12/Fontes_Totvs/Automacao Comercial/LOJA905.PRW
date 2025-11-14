#INCLUDE "LOJA905.ch"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'    
#INCLUDE "FWMBROWSE.CH"
Static cDescr := NIL

Function LOJA905()
Local oBrowse               
Local aAliSX2 := SX2->(GetArea())     
Local cTabela := "MGV"


cNomeRot := FunName()

SX2->(DbSetOrder(1))
If SX2->(DbSeek(cTabela)) 
	cDescr :=  SX2->(X2Nome() )
EndIf

RestArea(aAliSX2)

oBrowse := FWMBrowse():New()
oBrowse:SetAlias(cTabela)
oBrowse:SetDescription(cDescr) 
oBrowse:Activate()

Return NIL


//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina Title STR0001  Action 'PesqBrw'             OPERATION 1 ACCESS 0 //'Pesquisar'
ADD OPTION aRotina Title STR0002 Action 'VIEWDEF.LOJA905' OPERATION 2 ACCESS 0 //'Visualizar'
ADD OPTION aRotina Title STR0003    Action 'VIEWDEF.LOJA905' OPERATION 3 ACCESS 0 //'Incluir'
ADD OPTION aRotina Title STR0004    Action 'VIEWDEF.LOJA905' OPERATION 4 ACCESS 0 //'Alterar'
ADD OPTION aRotina Title STR0005    Action 'VIEWDEF.LOJA905' OPERATION 5 ACCESS 0 //'Excluir'
ADD OPTION aRotina Title STR0006   Action 'VIEWDEF.LOJA905' OPERATION 8 ACCESS 0 //'Imprimir'

Return aRotina


//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruMGV := FWFormStruct( 1, 'MGV')
Local oModel   := Nil

oModel := MPFormModel():New('LOJA905M',,, ,)
oModel:AddFields( 'MGVMASTER',, oStruMGV,,,)
oModel:GetModel( 'MGVMASTER' ):SetDescription( cDescr )// Identificacao de Lojas


Return oModel



//-------------------------------------------------------------------
Static Function ViewDef()
// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oModel   := FWLoadModel( 'LOJA905' )
Local oStruMGV := FWFormStruct( 2, 'MGV',)
Local oView    := Nil

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( 'VIEW_MGV', oStruMGV, 'MGVMASTER' )
oView:CreateHorizontalBox( 'TELA' , 100 )
oView:SetOwnerView( 'VIEW_MGV', 'TELA' )

Return oView
 