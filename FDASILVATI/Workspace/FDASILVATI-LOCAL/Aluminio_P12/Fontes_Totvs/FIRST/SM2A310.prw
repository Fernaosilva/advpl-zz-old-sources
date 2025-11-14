#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} SM2A300
MVC de departamento

@author Helena Ayumi Amano
@since 30/07/2015

/*/
//-------------------------------------------------------------------
Function SM2A310()
Local oBrowse

oBrowse := FWmBrowse():New()
oBrowse:SetAlias( 'Z04' )
oBrowse:SetDescription( 'Cadastro de Departamento' )
oBrowse:Activate()

Return NIL

//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina Title 'Visualizar' Action 'VIEWDEF.SM2A310' OPERATION 2 ACCESS 0
ADD OPTION aRotina Title 'Incluir'    Action 'VIEWDEF.SM2A310' OPERATION 3 ACCESS 0
ADD OPTION aRotina Title 'Alterar'    Action 'VIEWDEF.SM2A310' OPERATION 4 ACCESS 0
ADD OPTION aRotina Title 'Excluir'    Action 'VIEWDEF.SM2A310' OPERATION 5 ACCESS 0
ADD OPTION aRotina Title 'Imprimir'   Action 'VIEWDEF.SM2A310' OPERATION 8 ACCESS 0
ADD OPTION aRotina Title 'Copiar'     Action 'VIEWDEF.SM2A310' OPERATION 9 ACCESS 0

Return aRotina

Static Function ModelDef()
Local oStruZ04 := FWFormStruct( 1, 'Z04')
Local oModel

oModel := MPFormModel():New('SM2A310', { | oMdl | SM2A310Pre( oMdl ) }, { | oMdl | SM2A310Pos( oMdl ) })
oModel:AddFields( 'Z04MASTER', , oStruZ04 )
oModel:SetDescription( 'Modelo de Departamentos' )
oModel:GetModel( 'Z04MASTER' ):SetDescription( 'Dados do Departamento' )

Return oModel

//-------------------------------------------------------------------
Static Function ViewDef()
Local oStruZ04 := FWFormStruct( 2, 'Z04' )
Local oModel   := FWLoadModel( 'SM2A310' )
Local oView

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( 'VIEW_Z04', oStruZ04, 'Z04MASTER' )
oView:SetCloseOnOk({|| .T.})

Return oView

Function SM2A310Pre(oModel)
Local lRet := .T.

If oModel:GetOperation() == MODEL_OPERATION_DELETE
	dbSelectArea("Z05")
	dbSetOrder(1)
	If dbSeek(xFilial("Z04") + Z04_CODIGO)
		HELP(2,"","Impossível excluir!","Há produtos associados a este departamento!")
		lRet := .F.
	EndIf
EndIf

Return lRet

Function SM2A310Pos(oModel)
Local lRet := .T.

If oModel:GetOperation() == MODEL_OPERATION_INSERT .Or.;
oModel:GetOperation() == MODEL_OPERATION_UPDATE

	If M->Z04_CODIGO == M->Z04_IDDPTO
		HELP(2,"","Sub-Departamento inválido!",;
		"O departamento superior informado deve ser diferente do código do departamento atual")
		lRet := .F.
	EndIf
	
	dbSelectArea("Z04")
	dbSetOrder(1)
	If dbSeek(xFilial("Z04") + M->Z04_CODIGO)
		HELP(2,"","ID de departamento existente!","Informe outro ID!")
		lRet := .F.
	EndIf
EndIf

Return lRet