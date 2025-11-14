#Include 'Protheus.ch'
#Include 'ISAMQry.ch'
#include "shell.ch"

/*/{Protheus.doc} SmUMov030
Objeto para configuração do Token para que o sistema possa realizar o processo de integração com o ambiente do uMov-me.

@author Antonio C Ferreira (acferreira)
@since 03/06/2014
@version 1.0
/*/
MAIN Function SmUMov030()
Local oLicence := SmGetLicense()

If oLicence:GetMaxMobi() == 0
	Alert("Não há integração com mobilidade para esta instalação, ou a filial acessada não é a correta")
ElseIf Empty(XSELECT #(1) FROM (TAB SZD) TOP 1) //Verifica se há ao menos um registro na SZD
	Alert("Há um problema com as configurações de mobilidade (exportação)! Por favor, contate o suporte")
ElseIf Empty(XSELECT #(1) FROM (TAB SZE) TOP 1) //Verifica se há ao menos um registro na SZD
	Alert("Há um problema com as configurações de mobilidade (itens de exportação)! Por favor, contate o suporte")
ElseIf Empty(XSELECT #(1) FROM (TAB SZF) TOP 1) //Verifica se há ao menos um registro na SZD
	Alert("Há um problema com as configurações de mobilidade (importação)! Por favor, contate o suporte")
ElseIf Empty(XSELECT #(1) FROM (TAB SZG) TOP 1) //Verifica se há ao menos um registro na SZD
	Alert("Há um problema com as configurações de mobilidade (itens de importação)! Por favor, contate o suporte")
Else
	umov030()
EndIf

Return 

Static Function Umov030()
	Local oLicense   := SmGetLicense()
	Local oPanel     := SmPanelUtil():New("FIRST - Configuração da Integração Mobilidade.",,, {0, 0, 370, 800})
	Local oHM        := Array(#)
	Local lRet
	Local xPanel     := nil                   //Objeto do painel de informacao.
	Local oIcon01    := nil                   //Icone informando se esta configurado ou nao.
	Local oStatus    := nil                   //Objeto do campo Status
	Local cStatus    := "Não Configurado!"    //Valor do campo Status
	Local nLimit     := oLicense:GetMaxMobi()
	Local aButtons   := {}
	Local aRegs      := XSELECT #(A1_UMOVME == "1" .And. A1_UMOVATV == "1"), #(A1_PESSOA), #(A1_NOME), #(A1_CGC) ;
								FROM (TAB SA1 ;
								WHERE A1_FILIAL = ?xFilial("SA1")? ;
									.And. A1_VEND = 'S' ;
									.And. A1_ATIVO == "1" ;
								FOR !Empty(JUSTCHARS(A1_CGC, "0123456789")) ;
								ORDER 8)
	If Len(aRegs) == 0
		MsgInfo("Obrigado por adquirir o serviço de mobilidade! Antes de começar a utilizá-lo, é preciso que você possua vendedores cadastrados com CPF ou CNPJ válidos. Eles serão os seus usuários na mobilidade! Você será direcionado diretamente para o cadastro de vendedores")
		If GetMv("MV_NUMAUTP") == "S"
			SM2A250()
		Else
			SM1A010()
		EndIf
		aRegs      := XSELECT #(A1_UMOVME == "1" .And. A1_UMOVATV == "1"), #(A1_PESSOA), #(A1_NOME), #(A1_CGC) ;
								FROM (TAB SA1 ;
								WHERE A1_FILIAL = ?xFilial("SA1")? ;
									.And. A1_VEND = 'S' ;
									.And. A1_ATIVO == "1" ;
								FOR !Empty(JUSTCHARS(A1_CGC, "0123456789")) ;
								ORDER 8)
	EndIf
	
	If Len(aRegs) == 0
		MsgAlert("Não foi encontrado nenhum vendedor com CPF/CNPJ! Por favor, cadastre um vendedor para poder ativar o serviço de mobilidade")
	Else
		oPanel:lPixel := .T.
		oPanel:AddLayerC("MENU", 20)
		oPanel:AddLayerC("INFO", 80)
		oPanel:AddLayerL("HEADER", 30, "INFO")
		oPanel:AddLayerL("DADOS", 60, "INFO")
		oPanel:AddLayerL("BOTOES", 10, "INFO")
	
		aAdd(aButtons,{"Vendedores", "Vendedores", "cliente.png"}) //"Vendedores"
	//TODO - Criar interface para preenchimento de opções
	//aAdd(aButtons,{"OPCOES", "Opções", "pedido.png"}) //"Opções"
	
		oTRACKMENU := oPanel:AddTTrackMenu("MENU", "MENU", aButtons, {|o, cID| .T. }) //TODO - Criar função para manipulação do menu
	//
		oPanel:AddMultiGet("EDTINFO", "HEADER", "Obrigado por escolher o nosso Sistema! " ;
			+	"Aqui você pode selecionar quais vendedores serão utilizados com a mobilidade! ";
			+	"Abaixo são exibidos apenas os vendedores com CPF cadastrado." + CRLF ;
			+	"Número de vendedores selecionáveis: "+cValtoChar(oLicense:GetMaxMobi()) ;
			,,,,,,,,,,,,,,,,.T.)
	// 
		oPanel:AddGrdSet("VENDEDORES", "DADOS",,,,, aRegs ;
			,	ArrSetHead(, {"", "A1_PESSOA", "A1_NOME", "A1_CGC"}) ;
			,	{{"VALID", {|nLinha, aLinha, aLinhas| VldSelect(nLinha, aLinhas, nLimit) }}} ;
			,	4 ;	//Quatro indica que não é necessário forjar uma coluna de seleção (a própria array passada por parâmetro já possui ela
		)
	
		oPanel:AddButton("BTNCONFIRMA", "BOTOES",,, "Confirmar",, {|| VldConfirma(aRegs, nLimit, oLicense) }, "50%", "100%")
		oPanel:AddButton("BTNTRIAL", "BOTOES",,, "Sair",, {|| lRet := .F., oPanel:Close() }, "30%", "100%")
	
		oPanel:Activate()
		oPanel:Destroy()
	EndIf

Return XSELECT #(pTab1[2]) FROM (ARR aRegs WHERE pTab1[1]) //Retorna apenas o código dos vendedores selecionados

Static Function VldSelect(nAt, aRegs, nLimit)
	Local lRet       := .T.
	Local cAux
	Local nCount
	Local cCod

	If !aRegs[nAt, 1]
		nCount := XSELECT #COUNT(.T.) FROM (ARR aRegs FOR pTab1[1])
		If nCount >= nLimit
			SmHelp(2, "MAXMOBILE", "Número contratado de usuários para a mobilidade já foi selecionado!", "Desmarque um dos vendedores para selecionar outro")
			lRet := .F.
		EndIf

		cAux := aRegs[nAt, 4]
		cCod := aRegs[nAt, 2]
		nCount := XSELECT #COUNT(.T.) FROM (ARR aRegs FOR pTab1[4] == cAux .And. pTab1[2] != cCod .And. pTab1[1]) 
		If nCount > 0
			SmHelp(2, "CPFCNPJ", "Não é permitido selecionar dois vendedores com mesmo CPF/CNPJ!", "Altere o CPF/CNPJ de um dos vendedores ou selecione outro")
			lRet := .F.
		EndIf
	EndIf

Return lRet

/*/{Protheus.doc} VldConfirma
Verifica os dados e chama o processamento do ambiente e gerecao do Token do uMov-me.

@author Antonio C Ferreira (acferreira)
@since 03/06/2014
@version 1.0

@param oHM, objeto, contem os valores de entrada do dialogo de configuracao.

@return boolean, Verdadeiro ou Falso.
/*/

Static Function VldConfirma(aRegs, nLimit, oLicense)
	Local nCount     := XSELECT #COUNT(.T.) FROM (ARR aRegs WHERE pTab1[1])
	Local lRet       := .T.
	Local cAux
	Local aTemp

	If nCount > nLimit
		SmHelp(2, "MAXMOBILE", "Há mais vendedores selecionados que o permitido!", "Desmarque os vendedores que não serão utilizados na mobilidade.")
		lRet := .F.
	ElseIf nCount < nLimit
		lRet := MsgYesNo("Você contratou licença para "+cValtoChar(nLimit)+" vendedores, mas selecionou apenas "+cValtoChar(nCount)+". Deseja realmente continuar?")
	EndIf

	If lRet
		aTemp := XSELECT #(pTab1[4]), #COUNT(.T.) FROM (ARR aRegs FOR pTab1[1]) GROUP BY pTab1[4]
		cAux := XSELECT #STRSUM(pTab1[1]+". ") FROM (ARR aTemp ;
			FOR pTab1[2] > 1)
		If !Empty(cAux)
			SmHelp(2, "CPFDUPL", "Há vendedores com o mesmo CPF/CNPJ selecionados!", "Desmarque os vendedores que não serão utilizados na mobilidade.")
			lRet := .F.
		EndIf
	EndIf

	If lRet
		FwMSGRun(, {|| lRet := fProcessa(oLicense, XSELECT #(pTab1) FROM (ARR aRegs WHERE pTab1[1])) }, "Processando informações, por favor aguarde...")
	EndIf

Return lRet

/*/{Protheus.doc} fProcessa
Processa a geracao do ambiente e a obtencao do Token do uMov-me.

@author Antonio C Ferreira (acferreira)
@since 03/06/2014
@version 1.0

@param oHM, objeto, contem os valores de entrada do dialogo de configuracao.

@return boolean, Verdadeiro ou Falso.
/*/

STATIC Function fProcessa(oLicense, aRegs)
	Local aAreas         := GetAreas({"SA1"})
	Local cCNPJ          := oLicense:GetCNPJ()
	Local cPrivateKey    := oLicense:GetHDSerial() + cCNPJ
	Local cXML           := ""
	Local cToken         := ""
	Local cMensagem      := ""
	Local cDir           := "\system\libControl\"
	Local cTipoAgente    := ""
	Local cCryp          := ""
	Local cSubGrupo      := ""
	Local cItemCategoria := ""
	Local cAtPedido      := ""  //Atividade PEDIDO
	Local cIDVend        := ""  //ID do vendedor no uMov-me
	Local cError         := ""
	Local aError         := {}
	Local oRet           := nil
	Local oChave
	Local oRestClient    := SmRestClient():New("http://api.umov.me/CenterWeb/api")
	Local oWS            := WSSAAS():New()
	Local oHM            := Array(#)
	Local cUrl           := Alltrim(GetMV("MV_URLSAAS"))
	Local nTentativa     := 1
	Local cAmbiente
	Local nI
	Local aVends

	Begin sequence
		While (nTentativa <= 7)
	        
			oWS:cCNPJ     := cCNPJ
			If !Empty(cUrl)
				If Right(cUrl, 1) != "/"
					cUrl += "/"
				EndIf
				oWS:_URL := cURL + "ws/SAAS.apw"
			EndIf
			If  !( oWS:CreateUMovMe() )
	
				cMensagem := "Problemas ao iniciar o serviço de mobilidade! Para mais detalhes cheque a mensagem abaixo." + CRLF
				If  !( Empty(GetWSCError(3)) )
					cMensagem += SubStr( GetWSCError(3), At(":", GetWSCError(3) ) + 1 )
				Else
					cMensagem += "Serviço indisponível no momento. Por favor, tente mais tarde."
				EndIf
				Conout("Problema na criação do ambiente umov-me:")
				Conout(cMensagem)
				Break
			EndIf
	    
			cToken    := Alltrim(oWS:oWSCREATEUMOVMERESULT:cToken)
	    	cAmbiente := Alltrim(oWS:oWSCREATEUMOVMERESULT:cAmbiente)

			++nTentativa
	    
			If  Empty(cToken) .Or. (cToken == "criado")
				Sleep(30000) //Espera por 30 segundos para dar tempo do u-Mov-me liberar o ambiente.
				Loop
			Else
				Exit  //Token ok.
			EndIf
	
		EndDo

		If  Empty(cToken) .Or. (cToken == "criado")

			cMensagem := "Problema de comunicação com o serviço de mobilidade! " + CRLF
        
			If  (cToken == "criado")
				cMensagem += "Não foi possível concluir a operação! Provavelmente isso foi causado devido a uma lentidão na Internet. Por favor, tentar novamente!"
			Else
				cMensagem += "Não foi possível concluir a operação! Isso pode ter ocorrido devido a uma falha de conexão com a Internet. Por favor, tende novamente." ;
					+	"Se sua Internet estiver funcionando corretamente e mesmo assim o processo não for concluído, entre em contato com o nosso Suporte"
			EndIf
        
			Break
		EndIf

		If  !( ExistDir(cDir) )
			MakeDir(cDir)
		EndIf

//--------------------------------- Obtendo o SubGrupo do uMov-me -----------------------------------    

		If  !( fObterUMov(oRestClient, "SubGrupo", @cSubGrupo, cToken+"/subGroup.xml", .T., @cMensagem) )
			Break
		EndIf
    
//--------------------------------- Obtendo o Item Categoria do uMov-me -----------------------------------    

		If  !( fObterUMov(oRestClient, "Item Categoria", @cItemCategoria, cToken+"/itemCategory.xml", .T., @cMensagem) )
			Break
		EndIf
    
//--------------------------------- Obtendo o Tipo Agente do uMov-me -----------------------------------    

		If  !( fObterUMov(oRestClient, "Tipo Agente", @cTipoAgente, cToken+"/agentType.xml", .T., @cMensagem) )
			Break
		EndIf
    
//--------------------------------- Obtendo a atividade PEDIDO do uMov-me -----------------------------------    

		If  !( fObterUMov(oRestClient, "Atividade PEDIDO", @cAtPedido, cToken+"/activity.xml?alternativeIdentifier=PEDIDO", .T., @cMensagem) )
			Break
		EndIf
    
//--------------------------------- Salvando os dados obtidos do uMov-me -----------------------------------    
    
    //Alert("cToken: " + cToken)    
		cCryp := SmSysGet(cDir + "tokenkey.dat", .T.)
		If !Empty(cCryp)
			If !SmJson2Obj(cCryp, @oChave, @cError)
				cMensagem := "Erro ao ler o arquivo de tokens: " + cError
				Break
			EndIf
		Else
			oChave := Array(#)
		EndIf

		oChave[#"token"]         := cToken
		oChave[#"subgrupo"]      := cSubGrupo
		oChave[#"itemcategoria"] := cItemCategoria
		oChave[#"tipoagente"]    := cTipoAgente
		oChave[#"ativpedido"]    := cAtPedido

		If  !( SmSysSet(cDir + "tokenkey.dat", SmObj2JSON(oChave), .T.) )
			cMensagem := "Não foi possível concluir a operação! Aparentemente há algum problema para salvar os dados do serviço no seu servidor. Por favor contate o suporte."
			Break
		EndIf

		//Antes de tudo, enviar os CPFs dos vendedores para o licenciamento, para manter os dados atualizados lá.
		If !oLicense:uMovMeCPF(XSELECT #(JustChars(pTab1[4], "0123456789")) FROM (ARR aRegs))
			cMensagem := "Não é possível iniciar o serviço: "+oLicense:cMsgError
			Break
		EndIf

		//Obtém os vendedores que precisam ser inativados no uMov.me
		aVends := XSELECT #(Recno()) ;
			FROM (TAB SA1 ;
			WHERE A1_FILIAL == ?xFilial('SA1')? ;
			.And. A1_VEND == ?'S'? ;
			.And. A1_UMOVID != ?Space(TamSX3("A1_UMOVID")[1])? FOR !aScan(aRegs, {|aLine| aLine[2] == A1_PESSOA }) > 0 ;
			)
		If Len(aVends) > 0
			For nI := 1 To Len(aVends)
				SA1->(dbGoto(aVends[nI]))
				RecLock("SA1", .F.)
				SA1->A1_UMOVME := "1"
				SA1->A1_UMOVATV := "2"
				MSUnLock()
			Next

			If !Empty(cMensagem := Sm010Integra("SA1", aVends,, .F.))
				Break
			EndIf
		EndIf

		aVends := XSELECT #(Recno()) ;
			FROM (TAB SA1 ;
			WHERE A1_FILIAL == ?xFilial('SA1')? ;
			.And. A1_VEND == ?'S'? FOR aScan(aRegs, {|aLine| aLine[2] == A1_PESSOA }) > 0 ;
			)
		For nI := 1 To Len(aVends)
			SA1->(dbGoto(aVends[nI]))
			RecLock("SA1", .F.)
			SA1->A1_UMOVME := "1"
			SA1->A1_UMOVATV := "1"
			MSUnLock()
		Next

		If !Empty(cMensagem := Sm010Integra("SA1", aVends,, .F.))
			Break
		EndIf

		oHM := SmActions():New("Serviço de mobilidade Iniciado!")
		oHM:addAction("Acessar aplicativo na Google Play Store" ;
			, {|| ShellExecute("open", "https://play.google.com/store/apps/details?id=com.trevisan.totvsserie1","","",SW_SHOWNORMAL) })
		oHM:addAction("Acessar aplicativo na Apple App Store" ;
			, {|| ShellExecute("open", "https://itunes.apple.com/br/app/totvs-serie-1/id663031643","","",SW_SHOWNORMAL) })
		oHM:Execute("Tudo Certo! O próximo passo é instalar o aplicativo no celular de seus vendedores e começar a utilizar. " ;
				+	"Veja quais dados deverão ser preenchidos no primeiro acesso:"+CRLF ;
				+	"Ambiente: "+cAmbiente+CRLF ;
				+	"Usuário: O CPF do vendedor"+CRLF ;
				+	"Senha: O seis últimos dígitos do CPF do vendedor" ;
				,	"rpo:umovmelg.png", .F.)
		If MsgYesNo("Deseja definir agora quais produtos irão ser utilizados na mobilidade? Isso sempre pode ser depois feito a partir das ações relacionadas do cadastro de produtos")
			M2A010UMOV("1")
		EndIf
		
		If MsgYesNo("Deseja definir agora quais clientes irão ser utilizados na mobilidade? Isso sempre pode ser depois feito a partir das ações relacionadas do cadastro de clientes")
			M2A230UMOV("1")
		EndIf
		
		If MsgYesNo("Deseja definir agora quais condições de pagamento irão ser utilizados na mobilidade? Isso sempre pode ser depois feito a partir das ações relacionadas do cadastro de condições de pagamento")
			M2A040UMOV("1")
		EndIf
	End Sequence

	If  !( Empty(cMensagem) )
		ConOut("SmUMov030: " + cMensagem)
		Alert(cMensagem)
	EndIf

	RestAreas(aAreas)
Return Empty(cMensagem)


/*/{Protheus.doc} fObterUMov
Funcao generica para obter dados do uMov-me.

@author Antonio C Ferreira (acferreira)
@since 03/06/2014
@version 1.0

@param oHM, objeto, contem os valores de entrada do dialogo de configuracao.

@return boolean, Verdadeiro ou Falso.
/*/

STATIC Function fObterUMov(oRestClient, cTitulo, cCampo, cUrl, lMensagem, cMensagem)

	Local aError := {}

	Private oRet := nil  //declarado private para poder testar com o type().

	cCampo := ""
    
	Begin Sequence

		If  Empty(oRet := oRestClient:Get(cUrl,, @aError))
			If  lMensagem
				cMensagem := "Problema para obter o "+ cTitulo +" no ambiente do cliente: " + aError[2]
			EndIf
			Break
		EndIf
   
    //Alert("oRet:_result:_entries:_entry:_id:TEXT: " + oRet:_result:_entries:_entry:_id:TEXT)

		If  (Type("oRet:_result:_entries:_entry") != "U")
			If  (ValType(oRet:_result:_entries:_entry) == "A")
				cCampo := oRet:_result:_entries:_entry[1]:_id:TEXT
			Else
				cCampo := oRet:_result:_entries:_entry:_id:TEXT
			EndIf
		EndIf

		If  Empty(cCampo)
			If  lMensagem
				cMensagem := cTitulo + " inexistente no ambiente do cliente! "
			EndIf
			Break
		EndIf
    
	End Sequence

Return Empty(cMensagem)