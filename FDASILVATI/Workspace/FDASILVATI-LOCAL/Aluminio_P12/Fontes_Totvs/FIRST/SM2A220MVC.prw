#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "SM2A220.CH"

//==============================================================================
/*/{Protheus.doc} SM2A220MVC
Cadastro de município

@author		Jonatas Martins
@since		04/12/2015
@version	11.8
/*/
//==============================================================================
Function SM2A220MVC()

Local oBrowse := Nil

oBrowse := FWMBrowse():New()

oBrowse:SetAlias("CC2")
oBrowse:SetDescription(STR0001) //"Cadastro de Município"
oBrowse:Activate()

Return Nil

//==============================================================================
/*/{Protheus.doc} MenuDef
Monta estrutura de funções do Browse

@return		aRotina, array, Array de Rotinas

@author		Jonatas Martins
@since		04/12/2015
@version	11.8
/*/
//==============================================================================
Static Function MenuDef()

Local aRotina := {}

ADD OPTION aRotina TITLE STR0002 ACTION "VIEWDEF.SM2A220MVC" OPERATION 1 ACCESS 0 //"Pesquisar"
ADD OPTION aRotina TITLE STR0003 ACTION "VIEWDEF.SM2A220MVC" OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE STR0004 ACTION "VIEWDEF.SM2A220MVC" OPERATION 3 ACCESS 0 //"Incluir" 
ADD OPTION aRotina TITLE STR0005 ACTION "VIEWDEF.SM2A220MVC" OPERATION 4 ACCESS 0 //"Alterar"
ADD OPTION aRotina TITLE STR0006 ACTION "VIEWDEF.SM2A220MVC" OPERATION 5 ACCESS 0 //"Excluir"
ADD OPTION aRotina TITLE STR0007 ACTION "M2A220Video(.T.)" OPERATION 3 ACCESS 0 //"Video"
ADD OPTION aRotina TITLE STR0008 ACTION "M2A220Auto()" OPERATION 3 ACCESS 0 //"Inclusão Automática"

Return ( aRotina )

//==============================================================================
/*/{Protheus.doc} ModelDef
Modelo de dados do Cadastro de município

@return		oModel, objeto, Estrutura do modelo de Dados	

@author		Jonatas Martins
@since		04/12/2015
@version	11.8
/*/
//==============================================================================
Static Function ModelDef()

Local oStructCC2:= FWFormStruct(1,"CC2",/*bAvalCampo*/,/*lViewUsado*/)
Local oModel	:= Nil

oModel := MPFormModel():New("SM2A220MVC",/*bPreValid*/,/*bPosValid*/,/*bCommitMdl*/,/*bCancel*/)
oModel:AddFields("CC2MASTER",/*cOwner*/,oStructCC2,/*bPreValid*/,/*bPosValid*/,/*bCarga*/)

oModel:SetDescription("Município")//"Município"

Return ( oModel )

//==============================================================================
/*/{Protheus.doc} ViewDef
Monta interface do Cadastro de município

@return		oView, objeto, Estrtura da interface 

@author		Jonatas Martins
@since		04/12/2015
@version	12
/*/
//==============================================================================
Static Function ViewDef()

Local oStructCC2	:= FWFormStruct(2,"CC2",/*bAvalCampo*/,/*lViewUsado*/)
Local oModel   		:= FWLoadModel("SM2A220MVC")
Local oView	 		:= Nil

oView := FWFormView():New()
oView:SetModel(oModel)

oView:AddField("VIEW_CC2",oStructCC2,"CC2MASTER")

oView:CreateHorizontalBox("PAINEL",100)
oView:SetOwnerView("VIEW_CC2","PAINEL") 

oView:SetCloseOnOk( {|| .T.} )

Return ( oView )

//==============================================================================
/*/{Protheus.doc} M2A220Auto
Executa a inclusão automática de registros
@author	Mateus Boiani
@since		09/06/2017
/*/
Function M2A220Auto()
Return FWMsgRun(, {|| _M2A220Auto()}, "Executando inclusão...")

Static Function _M2A220Auto()
Local aMuns := tempM2A220()
Local nX := 0
Local aArea := GetArea()
DbSelectArea("CC2")
DbSetOrder(1) //CC2_EST+CC2_CODMUN
DbGoTop()
For nX := 2 TO Len(aMuns)
	If MsSeek(aMuns[nX][1]+aMuns[nX][2])
		If CC2->CC2_MUN != aMuns[nX][3]
			RECLOCK("CC2",.F.)
			CC2->CC2_MUN := aMuns[nX][3]
			MSUNLOCK()
		EndIf
	Else
		RECLOCK("CC2",.T.)
		CC2->CC2_EST := aMuns[nX][1]
		CC2->CC2_CODMUN := aMuns[nX][2]
		CC2->CC2_MUN := aMuns[nX][3]
		MSUNLOCK()
	EndIf
Next
RestArea(aArea)
FWFreeObj(aMuns)
Return