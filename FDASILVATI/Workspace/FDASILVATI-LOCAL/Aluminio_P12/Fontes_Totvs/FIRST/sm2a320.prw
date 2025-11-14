#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} SM2A320
Produto x Cliente
@author Mateus Boiani
@since 08/11/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function SM2A320()
Local aRotina    := MenuDef()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetAlias("SA0")
oBrowse:SetaRotina(aRotina)

// Titulo da Browse
oBrowse:SetDescription("Cadastro Produto x Cliente")

// Remove os botões de navegação na edição ou visualização do model
oBrowse:SetUseCursor(.F.)

oBrowse:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDEF
MenuDef
@author Mateus Boiani
@since 08/11/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef() 
Local aRet       := {}

ADD OPTION aRet TITLE "Pesquisar"	ACTION 'AxPesqui'        OPERATION 1  ACCESS 0 //"Pesquisar"
ADD OPTION aRet TITLE "Visualizar"	ACTION 'VIEWDEF.SM2A320' OPERATION 2  ACCESS 0 //"Visualizar"
ADD OPTION aRet TITLE "Incluir"		ACTION 'VIEWDEF.SM2A320' OPERATION 3  ACCESS 0 //"Incluir" 
ADD OPTION aRet TITLE "Alterar"		ACTION 'VIEWDEF.SM2A320' OPERATION 4  ACCESS 0 //"Alterar"
ADD OPTION aRet TITLE "Excluir"		ACTION 'VIEWDEF.SM2A320' OPERATION 5  ACCESS 0 //"Excluir"
ADD OPTION aRet TITLE "Inclusão Automática"	ACTION 'popSA0' OPERATION 3  ACCESS 0 //"Incluir" 

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Model
@author Mateus Boiani
@since 08/11/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
// Cria a estrutura a ser usada no Modelo de Dados
Local oStruSA0 := FWFormStruct( 1, "SA0", /*bAvalCampo*/,/*lViewUsado*/ )
Local oModel

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New("SM2A320", /*bPreValidacao*/, /*bPosValid*/, /*bCommit*/, /*bCancel*/ )

// Adiciona ao modelo uma estrutura de formulário de edição por campo
oModel:AddFields( "SA0MASTER", /*cOwner*/, oStruSA0, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )

// Adiciona a descricao do Modelo de Dados
oModel:SetDescription("Cliente x Produto")//Produto X Fornecedor

// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( "SA0MASTER" ):SetDescription("Cliente x Produto")

Return oModel 

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
ViewDef
@author Mateus Boiani
@since 08/11/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oModel    := FWLoadModel( "SM2A320" )
// Cria a estrutura a ser usada na View
Local oStruSA0  := FWFormStruct( 2, "SA0" )
Local oView

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( "VIEW_SA0", oStruSA0, "SA0MASTER" )

// Força o fechamento da tela ao salvar o model
oView:SetCloseOnOk({|| .T.})

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} popSA0
MsgRun para a inclusão automática
@author Mateus Boiani
@since 08/11/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function popSA0()

FWMsgRun(, {|| _popSA0()}, "Buscando registros...")

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} popSA0
Inclusão automática
@author Mateus Boiani
@since 08/11/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function _popSA0()
Local aArea := GetArea()
Local aAreaSB1 := SB1->(GetArea())
Local aAreaSD2 := SD2->(GetArea())
Local aAreaSA0 := SA0->(GetArea())
Local aRegs := {}
Local nX := 0
Local nCount := 0

DbSelectArea("SB1")
DbSetOrder(1) //B1_FILIAL+B1_CODPROD
DbGoTop()
While SB1->( !(eof()) )
	DbSelectArea("SD2")
	DbSetOrder(2) //D2_FILIAL+D2_CODPROD+D2_DOC+D2_SERIE+D2_PESSOA+D2_ITEM
	DbGoTop()
	If DbSeek(xFilial("SD2") + SB1->B1_CODPROD)
		While SD2->( !(eof()) ) .AND. SD2->D2_FILIAL == xFilial("SD2") .AND. SD2->D2_CODPROD == SB1->B1_CODPROD
			If Alltrim(SD2->D2_DESCRI) != Alltrim(SB1->B1_DESCRI)
				If !EMPTY(SD2->D2_DESCRI)
					AADD(aRegs, {SB1->B1_CODPROD, SD2->D2_DESCRI, SD2->D2_PESSOA})
				EndIf
			EndIf
			SD2->(DbSkip())
		End
	EndIf
	SB1->(DbSkip())
End

DbSelectArea("SA0")
DbSetOrder(1) //A0_FILIAL+A0_CODPROD+A0_PESSOA

If LEN(aRegs) > 0
	For nX := 1 to LEN(aRegs)
		If !(DBSeek(xFilial("SA0") + aRegs[nX][1] + aRegs[nX][3]))
			reclock("SA0", .T. )
			A0_FILIAL := xFilial("SA0")
			A0_CODPROD := aRegs[nX][1]
			A0_NOMPROD := aRegs[nX][2]
			A0_PESSOA := aRegs[nX][3]
			msunlock()
			nCount++
		EndIf
	Next
	MsgInfo(cValTochar(nCount) + " registros adicionados")
Else
	MsgInfo("Nenhum registro inserido")
EndIf

RestArea(aAreaSB1)
RestArea(aAreaSD2)
RestArea(aAreaSA0)
RestArea(aArea)
return 