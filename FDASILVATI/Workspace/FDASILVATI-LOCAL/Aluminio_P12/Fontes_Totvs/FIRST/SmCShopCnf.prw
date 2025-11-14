#Include 'Protheus.ch'
#include "shell.ch"
#include "ISAMQry.ch"

#DEFINE DOMAINDEF ".myfly01.com.br"

Function SmCShopCnf()
Local oPanel      := SmPanelUtil():New("Integração e-commerce",,, {0,0, 400, 800})
Local oCiaShop    := SmGetCiaShop()
Local aBotoes     := {}
Local cDescricao  := "Bem vindo ao configurador da sua loja virtual! " + CRLF
Local cUrl        := Space(40)
Local lActive     := .F.
Local nWait       := 0
Local cDomain     := ""
Local cError
Local oJson
Local cToken
Local oTimer
Local oWait
Local oSVG
Local oCtrl

If !oCiaShop:HasCiashop(@cError, .T.)
	MsgInfo(cError)
	Return
EndIf

oPanel:lPixel := .T.
oTimer := tTimer():New(500, {|| Refresh(@lActive, oPanel, oWait, @oTimer, @oSay, @cToken, oCiaShop, @cUrl, @nWait, @cDomain)}, oPanel:oDlgPrinc )

oPanel:AddLayerC("MENU"    , 20)
oPanel:AddLayerC("BODY"    , 80)
oWait := oPanel:AddLayerL("WAITER", 100, "BODY")

oJson := SmTokenCShop()
If !empty(oJson)
	cUrl := ojson[#"url"]
	//o controle abaixo é se for pra precisar fixar o domain (por enquanto, o cara terá que digitar a url completa da loja)
	cDomain := SubStr(cUrl, at(".", cUrl))
	//cUrl := SubStr(cUrl, 1, at(".", cUrl) - 1)
	cToken := ojson[#"AccessToken"]
	If !Empty(cUrl)
		cUrl := Padr(cUrl, 255)
	EndIf
	Default cUrl := Space(255)
EndIf

If empty(cUrl)
	cDescricao += "Para começar a utilizar sua loja virtual"
	cDescricao += ", basta informar o endereço de sua loja virtual e clicar em 'Inicializar integração'" + CRLF
	cDescricao += "Lembre-se que apenas as urls fornecidas pela TOTVS podem ser utilizados nesta integração"
Else
	cDescricao += "Já foi detectada uma configuração com uma loja virtual."
EndIf

If Empty(cUrl)
	oPanel:AddButton("CRIALOJA", "MENU",,, "Criar loja trial",, {|| CreateTrial(oCiaShop, @cToken) },, 30)
EndIf
oPanel:AddButton("GETTOKEN", "MENU",,, "Inicializar integração",, {|| Inicializar(@lActive, oPanel, oTimer, oSay, @cUrl, oCiaShop, @nWait, @cDomain) },, 30)
oPanel:AddButton("SENDPRODUCTS", "MENU",,, "Integrar produtos",, {|| SendProducts() },, 30)
oPanel:AddButton("BTNSAIR", "MENU",,, "Sair",, {|| oPanel:Close() },, 30)
oSay := oPanel:AddSay("WAITING", "WAITER",,, "100%",, Space(60))

oPanel:AddMultiGet("DESCSAY", "WAITER", cDescricao,,, "90%", 55, ,,,,,,,,,,, .T.)

oPanel:AddSay("SAYURL", "WAITER",,,,, "Nome da loja virtual: ")
//oCtrl := oPanel:AddGet("GETURL", "WAITER",,, "50%", 12,  SmGetSet(@cUrl), "@R NNNNNNNNNNNNNNNNNNNN")
oCtrl := oPanel:AddGet("GETURL", "WAITER",,, "50%", 12,  SmGetSet(@cUrl))
oCtrl:lReadOnly := !Empty(cUrl)
oPanel:Activate()

Return

Static Function CreateTrial(oCiaShop, cToken)
Local lContinue := .T.
TRY
	If Empty(cToken)
		oCiaShop:StoreNew()
	Else
		MsgInfo("Já existe uma loja virtual associada a esta instalação de FIRST.")
	EndIf
CATCH TO oErr
	Alert(SmTrtMsgErr(oErr))
ENDTRY

Return

Static Function Inicializar(lActive, oPanel, oTimer, oSay, cUrl, oCiaShop, nWait, cDomain)
Local lContinue := .T.
TRY
	If Empty(cUrl)
		MsgInfo("O nome da loja está em branco")
		//TODO - Mostrar uma mensagem porque nome da loja está vazio
		lContinue := .F.	
	Else
		Default cDomain := DOMAINDEF
		//oCiaShop:CallAuthorization(cUrl + "." + cDomain)
		oCiaShop:CallAuthorization(cUrl + cDomain)
	EndIf
	If lContinue
		oSay:SetText("Aguarde... enviando solicitação...")
		Sleep(2000)
		nWait := 0
		lActive := .T.
		oTimer:Activate()
	EndIf
CATCH TO oErr
	Alert(SmTrtMsgErr(oErr))
ENDTRY

Return

Static Function WaitToken(cToken, oCiaShop, oSay, nWait, cUrl, cDomain)
Local aError

cToken := oCiaShop:GetToken(@aError, cUrl + cDomain)

If !Empty(cToken)
	cToken := cToken[#"AccessToken"]
	//TODO Tratar para quando o token estiver inalterado em relação ao anterior, desconsiderá-lo
	/*If cToken == StaticCall(SmCiaShop, GetAuth) //Se for igual ao token anterior, ignora
		cToken := ""
	EndIf*/
EndIf

If !Empty(cToken)
	oSay:SetText("Token obtido!")
ElseIf nWait == 0
	oSay:SetText("Verificando token... (  \  )")
ElseIf nWait == 1
	oSay:SetText("Verificando token... (  |  )")
ElseIf nWait == 2
	oSay:SetText("Verificando token... (  /  )")
ElseIf nWait == 3
	oSay:SetText("Verificando token... ( --- )")
EndIf

nWait := (nWait + 1) % 4

Return

Static Function Refresh(lActive, oPanel, oWait, oTimer, oSay, cToken, oCiaShop, cUrl0, nWait, cDomain)
Local cDepId
Local aRet
Local aError
Local cUrl

If lActive
	TRY
		cUrl := Alltrim(cUrl0)
		If Empty(cUrl)
			THROW "Url da loja virtual não foi informada"
		EndIf
		WaitToken(@cToken, @oCiaShop, oSay, @nWait, cUrl, cDomain)
		
		If !Empty(cToken)
			Default cDomain := DOMAINDEF
			oPanel:GetObject("GETURL"):lReadOnly := .T.
			SmTokenCShop(cToken,, cUrl)			
			//TODO - Garantir que o módulo ciashop foi adicionado à licença
			oCiaShop := SmGetCiaShop()
			//Chamar o GetDepartmentList (o get deverá ser por departamentos não blocked)
			aRet := oCiaShop:GetDepList(@aError)
			If !Empty(aError)
				THROW SmMsgError(aError)				
			EndIf
	
			//Se o retorno for vazio, chamar PostDepartment
			If !Empty(aRet)
				//Se o retorno do getdepartmentlist não for vazio, pegar o id do primeiro departamento e gravar em cdepid
				cDepId := aRet[1][#"id"]
			Else
				aRet := oCiaShop:PostDep(@aError)
				If !Empty(aError)
					THROW SmMsgError(aError)					
				EndIf
				cDepId := aRet[#"id"]
			EndIf
	
			//Verificar se precisa garantir que outras entidades existam (exemplo: installments)
			//Caso seja necessário, a lógica é a mesma: get list, post e passar o id para a função tokencshop
			//E, claro, alterar a função tokencshop para guardar estes dados dentro do json com as informações de integração
	
			If Empty(cDepId)
				THROW "Não foi possível determinar o department id"
			EndIf
			SmTokenCShop(cToken, cDepid)			
			MsgInfo("Loja virtual integrada com sucesso!")
	
			//Perguntar ao usuário se ele quer integrar produtos.
			If MsgYesNo("Deseja enviar os produtos agora?")
				SendProducts("1")
			EndIf
			oTimer:deactivate()
		EndIf
	CATCH TO oErr
		oSay:SetText("Erro ao obter token!")
		oTimer:deactivate()
		Alert(SmTrtMsgErr(oErr))
	ENDTRY
EndIf

Return

Static Function SendProducts(cMob)

Return M2A010UMOV(cMob, 2)