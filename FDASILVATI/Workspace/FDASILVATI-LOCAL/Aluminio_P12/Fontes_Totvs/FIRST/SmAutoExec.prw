#include 'totvs.ch'
#include "shell.ch"
#Include 'Protheus.ch'

Static lFirst
Static lClose
Static lHasPDV

Function SmAutoExec()
Local lActive := .T.
Local oPanel := SmPanelUtil():New("Integração automática PDV",,, {0,0, 200, 400})
Local nWait := 0
Local cDescricao  := "Bem-vindo a Integração Automática do PDV :)" + CRLF + CRLF
Local cToken := ""

lFirst := .T.
lClose := .F.
lHasPDV := SmPDV()

cDescricao += "Essa rotina integra automaticamente as vendas do PDV no seu sistema Fly Manufatura."+;
				" Configure o parâmetro MV_EXEAUT para definir (em minutos) de quanto em quanto tempo as vendas "+;
				" devem ser integradas"

oPanel:lPixel := .T.
oTimer := tTimer():New(1000, {|| Refresh(@lActive, oPanel, oWait, @oTimer, @oSay, @cToken, @nWait)}, oPanel:oDlgPrinc )
oPanel:AddLayerC("MENU"    , 20)
oPanel:AddLayerC("BODY"    , 80)
oWait := oPanel:AddLayerL("WAITER", 100, "BODY")
oPanel:AddButton("BTNSAIR", "MENU",,, "Sair",, {|| oPanel:Close(), lClose := .T. },, 15)
oSay := oPanel:AddSay("WAITING", "WAITER",,, "85%",, Space(60))
oPanel:AddMultiGet("DESCSAY", "WAITER", cDescricao,,, "87%", 57, ,,,,,,,,,,, .T.)
Inicializar(@lActive, oPanel, oTimer, oSay, @nWait, .T.)
oPanel:Activate()

Return


Static Function Refresh(lActive, oPanel, oWait, oTimer, oSay, cToken, nWait)

If lActive
	WaitToken(@cToken, oSay, @nWait)		
	If !Empty(cToken)
		oTimer:deactivate()
	EndIf
EndIf

Return

Static Function WaitToken(cToken, oSay, nWait)

oSay:SetText(cValToChar(GetMV("MV_EXEAUT",,5) - NOROUND(nWait / 60, 0)) + " minuto(s) para a próxima integração")
If !lFirst
	If !lClose
		Sleep(1000)
	EndIf
	nWait++
EndIf

If (nWait / 60) == GetMV("MV_EXEAUT",,5) .Or. lFirst
	nWait := 0
	//---- Colocar o que será executado a cada N minutos aqui ----//
	If lHasPDV
		SMPergunte("IMP_NF")
		SmMsgRun(, {|| SmIPDV530(,,.F.) }, "Integrando com serviço do PDV. Por favor aguarde...")
	EndIf
	//------------------------------------------------------------//
	If lFirst
		lFirst := .F.
	EndIf
EndIF

Return

Static Function Inicializar(lActive, oPanel, oTimer, oSay, nWait, lPrimeira)
Local lContinue := .T.
DEFAULT lPrimeira := .F.
If lContinue
	nWait := 0
	lActive := .T.
	oTimer:Activate()
EndIf
Return