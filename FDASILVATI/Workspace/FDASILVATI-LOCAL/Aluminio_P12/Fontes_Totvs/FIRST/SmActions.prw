#include 'totvs.ch'
#include 'ISAMQry.ch'

CLASS SmActions
	DATA cTitulo
	DATA aActDesc
	DATA aActions
	DATA lDoNothing
	METHOD New() CONSTRUCTOR
	METHOD AddAction(cDescription, bAction)
	METHOD Execute()
ENDCLASS

//-----------------------------------------------------------------
METHOD New(cTitulo, lDoNothing) CLASS SmActions
Default lDoNothing := .T.
Default cTitulo := "Ações sugeridas"
self:cTitulo := cTitulo
self:aActions := {}
self:aActDesc := {}
self:lDoNothing := lDoNothing
If lDoNothing
	self:AddAction("Não fazer nada", {|| .F. })
EndIf

Return

METHOD AddAction(cDescription, bAction) CLASS SmActions

aAdd(self:aActDesc, cDescription)
aAdd(self:aActions, bAction)

Return

METHOD Execute(cDescricao, cImage, lClose) CLASS SmActions
Local nLen       := Len(self:aActDesc)
Local nDimension := 30+Min(nLen*40, 600)+IIF(Empty(cDescricao), 0, 130)
Local nWidth     := 300 + IIF(Empty(cImage), 0, 190)
Local oPanel     := SmPanelUtil():New(self:cTitulo,,, {0,0, nDimension, nWidth})
Local lRet       := .F.
Local nI
Default lClose := .T.

oPanel:lPixel := .T.
oPanel:nEspacoH := 0
oPanel:AddLayerC("ACTIONS", 100*300/nWidth)
If !Empty(cImage)
	oPanel:AddLayerC("IMAGE", 100*(1 - 300/nWidth))
EndIf

If !Empty(cDescricao)
	oPanel:AddMultiGet("DESCSAY", "ACTIONS", cDescricao,,, 140, 55, ,,,,,,,,,,, .T.)
	nDimension -= 130
	oPanel:AddSay("HELPSAY", "ACTIONS",,,140, 10, "")
	oPanel:BreakLine()
EndIf

If !Empty(cImage)
	oPanel:AddPaintPanel("IMG","IMAGE",,{"id=1;type=1;left=0;top=0;width=300;height=400;pen-width=0;"+;
		                "gradient=1,0,0,0,0,0.0,#CEDFEB;is-container=1;can-move=0;can-mark=0",;
		                "id=2;type=8;top=0;pen-width=0;"+;
		                "image-file="+cImage+";can-move=0;can-mark=0"})
EndIf

nDimension -=40
If nLen > 1
	oPanel:AddSay("HELPSAY", "ACTIONS",,,, 12, "O que deseja fazer?")
	For nI := 1 To nLen
		oPanel:AddButton("ACTION"+cValtoChar(nI), "ACTIONS",,, self:aActDesc[nI],, JoinCB(self:aActions[nI], oPanel, @lRet, lClose, nI, self:lDoNothing), 140, nDimension/(2*nLen))
	Next
Else
	oPanel:AddSay("HELPSAY", "ACTIONS",,,, 12, "                   ")
	oPanel:AddButton("ACTION"+cValtoChar(1), "ACTIONS",,, ;
			IIF(self:lDoNothing, "Ok", self:aActDesc[1]),, ;
			JoinCB(self:aActions[1], oPanel, @lRet, lClose, nI, self:lDoNothing), 140, nDimension/(2*nLen))

EndIf

oPanel:activate()

Return lRet

Static Function JoinCB(bBlock1, oPanel, lRet, lClose, nI, lNothing)
Local lDoClose := lClose .Or. (lnothing .and. ni == 1)

Return IIF(lDoClose, {|| lRet := Eval(bBlock1), oPanel:Close()}, bBlock1)