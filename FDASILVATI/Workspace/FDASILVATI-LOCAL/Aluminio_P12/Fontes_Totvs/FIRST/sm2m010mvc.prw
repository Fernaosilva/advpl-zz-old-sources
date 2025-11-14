#include "SM4M120.ch"
#include "SDIC.ch" 
#INCLUDE "PROTHEUS.CH"
#INCLUDE 'FWMVCDEF.CH'
/*/
Autor Bruno
Programa de manutenção de solicitação de compra
*/
Function SM2M010MVC()
Local oBrowse
Local aLegenda   := {}
Local i

oBrowse=FWMBrowse():New()
oBrowse:setAlias('SC0')
oBrowse:setDescription("Cadastro de solicitação de compra")
//aLegenda := M2010Legen()


/*For i := 1 To Len(aLegenda)
	oBrowse:AddLegend( aLegenda[i][1], aLegenda[i][2]	, aLegenda[i][3]  )
Next*/

oBrowse:Activate()
Return

Static Function ModelDef()
Local oStruSC0 := FWFormStruct(1,'SC0')
Local oStruSC1 := FWFormStruct(1,'SC1')
Local oModel
oModel := MPFormModel():New('SM2M010MVC', {|x| prevalid(x) } /*prevalid*/, {|x| posvalid(x) }, { |oMdl| commit( oMdl ) })
oModel:AddFields('SC0MASTER',/*cOwner*/,oStruSC0)
oModel:SetVldActivate({ |oMdl| preactivate( oMdl ) })
oModel:AddGrid('SC1DETAIL','SC0MASTER',oStruSC1)

// Faz relaciomaneto entre os compomentes do model
oModel:SetRelation( "SC1DETAIL", { { "C1_FILIAL", "xFilial( 'SC1' )" }, { "C1_NUMSOL", "C0_NUMSOL" } }, SC1->( IndexKey( 1 ) ) )

// Liga o controle de nao repeticao de linha
oModel:GetModel( "SC1DETAIL" ):SetUniqueLine( {"C1_ITEM"} )

oModel:SetDescription('Solicitação de compra')
Return oModel

Static Function ViewDef()
Local oModel := FWLoadModel("SM2M010MVC")
Local oStruSC0 := FWFormStruct(2,"SC0")
Local oStruSC1 := FWFormStruct(2,"SC1")
Local oView
oView := FWFormView():New()
oView:SetModel(oModel)
oView:AddField('VIEW_SC0',oStruSC0,'SC0MASTER')
oView:AddGrid('VIEW_SC1',oStruSC1,'SC1DETAIL')
oView:AddIncrementField("VIEW_SC1","C1_ITEM")

oView:CreateHorizontalBox('ESQUERDA',50)
oView:CreateHorizontalBox('DIREITA',50)
oView:SetOwnerView( 'VIEW_SC0', 'ESQUERDA' )
oView:SetOwnerView( 'VIEW_SC1', 'DIREITA' )
oView:SetCloseOnOk({|| .T.})
Return oView 

Static Function MenuDef()
Local aRotina := {}
ADD OPTION aRotina TITLE 'Visualizar' ACTION 'VIEWDEF.SM2M010MVC' OPERATION 2 ACCESS 0
ADD OPTION aRotina TITLE 'Incluir'    ACTION 'VIEWDEF.SM2M010MVC' OPERATION 3 ACCESS 0
ADD OPTION aRotina TITLE 'Alterar'    ACTION 'VIEWDEF.SM2M010MVC' OPERATION 4 ACCESS 0
ADD OPTION aRotina TITLE 'Excluir'    ACTION 'VIEWDEF.SM2M010MVC' OPERATION 5 ACCESS 0
ADD OPTION aRotina TITLE 'Imprimir'   ACTION 'VIEWDEF.SM2M010MVC' OPERATION 8 ACCESS 0
Return aRotina

Static Function prevalid(oMdl)
Local nOpcx      := oMdl:GetOperation()
Local oCab

If nOpcx == MODEL_OPERATION_INSERT
	ConOut("If do PreValid")
	oCab := oMdl:GetModel('SC0MASTER')
	//O MVC precisa que o cabeçalho de um modelo pai-filho tenha uma alteração antes de clicarmos em confirmar.
	oCab:SetValue("C0_STATUS", "1", .T.)
EndIf
ConOut("Depois If prevalid")
Return .T.


Static Function posvalid(oMdl)

Local nOpcx      := oMdl:GetOperation()
Local lRet       := .T.

Private oGetDados := oMdl:GetModel("SC1DETAIL")
Private l010Inclui
If(oMdl:GetOperation()==3)
	l010Inclui := .T.
Else
	l010Inclui := .F.
EndIf

If nOpcx == MODEL_OPERATION_DELETE
	lRet := M2M010ChkDel(oMdl:GetValue("SC0MASTER", "C0_NUMSOL"))
ElseIf nOpcx == MODEL_OPERATION_INSERT
	lRet := M2M010TudoOK()
ElseIf nOpcx == MODEL_OPERATION_UPDATE
	lRet := M2M010TudoOK()
EndIf

Return lRet


Static Function commit(oMdl)
Local nOpcx    := oMdl:GetOperation()
Local lRet := .T.
Local oCab



If nOpcx == MODEL_OPERATION_INSERT
		ConOut("IF do commit")
		oCab := oMdl:GetModel('SC0MASTER')
		oCab:SetValue("C0_STATUS", "1", .T.)
EndIf

ConOut("commit sc")

If lRet := FWFormCommit(oMdl)
	If nOpcx == MODEL_OPERATION_INSERT
		If __lSX8
			ConfirmSx8()
		Else
			RollBackSx8()
		EndIf
	EndIf
ElseIf nOpcx == MODEL_OPERATION_INSERT
	RollBackSx8()
EndIf

Return lRet

Static Function preactivate(oMdl)
Local nOpcx    := oMdl:GetOperation()
Local lRet     := .T.
If ( nOpcx == MODEL_OPERATION_UPDATE .Or. nOpcx == MODEL_OPERATION_DELETE ) .And. SC0->C0_STATUS != "1"
	HELP(2,"NAODELSC",STR0017,STR0018) //"Esta solicitacao de compras nao podera ser excluida pois ja foi parcialmente ou totalmente atendida."###"Verifique a solicitacao selecionada."
	lRet := .F.
EndIf 
Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M010ChkDel³ Autor ³ Bruno       ³ Data ³05-11-2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida a quantidade digitada na solicitacao de Compras.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM2M010                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2M010ChkDel()
Local lRet	:= .T.

If oGetDados:aCols[oGetDados:getLine()][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])=="C1_QUJE"})] > 0
	HELP(2,"NAODEL",STR0021,STR0022) //"Este item nao podera ser deletado pois ja foi parcialmente ou totalmente entregue."###"Verifique o item selecionado."
	lRet := .F.
EndIf

Return lRet

Return aRet