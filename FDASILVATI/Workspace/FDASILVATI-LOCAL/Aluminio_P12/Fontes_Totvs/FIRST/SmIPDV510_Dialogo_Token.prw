#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

/*/{Protheus.doc} SmIPDV510
Objeto para configuração do Token para que o sistema possa realizar o processo de integração PDV.

@author Antonio C Ferreira (acferreira)
@since 09/09/2014
@version 1.0
/*/

MAIN Function SmIPDV510()

Local oLicense   := SmGetLicense()
Local oPanel     := SmPanelUtil():New("FIRST - Configuração da Integração Genérica.",,, {0, 0, 370, 480})
Local cText      := "Obrigado por escolher nosso Sistema! " + CRLF + "Por favor, informe a Entidade para obtenção do token para integração."
Local oHM        := Array(#)
Local lRet
Local xPanel     := nil                   //Objeto do painel de informacao.
Local oIcon01    := nil                   //Icone informando se esta configurado ou nao. 
Local oStatus    := nil                   //Objeto do campo Status             
Local cStatus    := "Não Configurado!"    //Valor do campo Status
Local aCadFil    := FwFilManut(cFilAnt)
Local cEntidade  := ""
Local lConf      := .T.

oHM[#"CNPJ"]     := Alltrim(DelChar( AllTrim(aCadFil[3][1][4]) ,{'.','/','-'})) //CNPJ da filial logada
oHM[#"Nome"]     := aCadFil[3][1][1] //Nome da filial logada
oHM[#"Entidade"] := Space(7)

If ( Sm520IToken(@cEntidade) ) //Verifica se a filial já está integrada.
	oHM[#"Entidade"] := cEntidade
	lConf:= .F.
EndIf

oPanel:lPixel := .T.
oPanel:AddLayerC("LOGO", 20)
oPanel:AddLayerC("INFO", 80)
oPanel:AddLayerL("DADOS", 80, "INFO")
oPanel:AddLayerL("BOTOES", 20, "INFO")

oPaint := oPanel:AddPaintPanel("LOGOjpg","LOGO",,{"id=1;type=1;left=0;top=0;width=300;height=400;pen-width=0;"+;
		                "gradient=1,0,0,0,0,0.0,#CEDFEB;is-container=1;can-move=0;can-mark=0",;
		                "id=2;type=8;top=0;pen-width=0;"+;
		                "image-file=rpo:LOGO_TOTVS.PNG;can-move=0;can-mark=0"})

oPanel:addSay("EXPL", "DADOS",,, "100%", "30%", cText)
oPanel:addSay("LBLLOGIN"   , "DADOS",,,,, "CNPJ/CPF:")
oPanel:addGet("GETLOGIN"   , "DADOS",,, 100, 10, SmHMGetSet(oHM, "CNPJ"),,,,,,,{|| .F.}/*When*/)
oPanel:BreakLine("DADOS")
oPanel:addSay("LBLSENHA"   , "DADOS",,,,, "Nome....:")
oPanel:addGet("GETSENHA"   , "DADOS",,, 100, 10, SmHMGetSet(oHM, "Nome"),,,,,,,{|| .F.}/*When*/)
oPanel:BreakLine("DADOS")
oPanel:addSay("LBLAMBIENTE", "DADOS",,,,, "Entidade:")
oPanel:addGet("GETAMBIENTE", "DADOS",,, 040, 10, SmHMGetSet(oHM, "Entidade"))
If lConf
	oPanel:AddButton("BTNCONFIRMA", "BOTOES",,, "Confirmar",, {|| If(VldConfirma(oHM), (lRet := .T., oPanel:Close()),) }, "50%", "100%")
EndIf
oPanel:AddButton("BTNTRIAL", "BOTOES",,, "Sair",, {|| (lRet := .F., oPanel:Close()) }, "30%", "100%")

oPanel:Activate()
oPanel:Destroy()

If lRet
	oHM[#"Entidade"]  := Alltrim(oHM[#"Entidade"])
Else
	oHM := nil
EndIf

If lRet
	//Perguntar ao usuário se ele quer integrar produtos.
	If MsgYesNo("Deseja definir agora quais produtos irão ser utilizados no PDV? Isso sempre pode ser depois feito a partir das ações relacionadas do cadastro de produtos")
		M2A010UMOV("1", 3)
	EndIf
	
	If MsgYesNo("Deseja definir agora quais clientes irão ser utilizados no PDV? Isso sempre pode ser depois feito a partir das ações relacionadas do cadastro de clientes")
		M2A230UMOV("1", 3)
	EndIf
EndIf

Return oHM


/*/{Protheus.doc} VldConfirma
Verifica os dados e chama o processamento do ambiente e gerecao do Token do uMov-me.

@author Antonio C Ferreira (acferreira)
@since 03/06/2014
@version 1.0

@param oHM, objeto, contem os valores de entrada do dialogo de configuracao.

@return boolean, Verdadeiro ou Falso.
/*/

Static Function VldConfirma(oHM)

Local lRet        := .T.

Begin Sequence

    If  Empty(oHM[#"CNPJ"])
	    HELP(2,"CNPJ", "O CNPJ nao configurado!", "Favor verificar a configuracao do CNPJ no First!")
	    lRet := .F.
	    Break
    ElseIf  Empty(oHM[#"Nome"])
	    HELP(2,"Nome", "O Nome nao configurado!", "Favor verificar a configuracao do Nome da empresa no First!")
	    lRet := .F.
	    Break
    ElseIf  Empty(oHM[#"Entidade"])
	    HELP(2,"Entidade", "A Entidade nao foi informada!", "Informe a Entidade para obter o token de integracao!")
	    lRet := .F.
	    Break
    EndIf
    
    Processa( {|lEnd| lRet := fProcessa(@lEnd, oHM)}, "Processando...", "Aguarde...", .T.)
    
End Sequence

Return lRet
    
Function SmGrvToken(cCNPJ, cNome, cEntidade)
Local oHM := Array(#)

oHM[#"CNPJ"] := cCNPJ
oHM[#"Nome"] := cNome
oHM[#"Entidade"] := cEntidade

Return fProcessa(.F., oHM)

    
/*/{Protheus.doc} fProcessa
Processa a geracao do ambiente e a obtencao do Token do uMov-me.

@author Antonio C Ferreira (acferreira)
@since 03/06/2014
@version 1.0

@param oHM, objeto, contem os valores de entrada do dialogo de configuracao.

@return boolean, Verdadeiro ou Falso.
/*/

STATIC Function fProcessa(lEnd, oHM)

Local oWS            := WSINTEGRACAOPDV():New()
Local nTentativa     := 1
Local cToken         := ""
Local cMensagem      := ""
Local cDir           := "\system\libControl\"
Local cCryp          := ""
Local cDATAHORA      := DtoS(Date())+StrTran(Time(),":","")
Local cArqConf       := cDir + "tokenkey.dat"
Local cJSON          := ""
Local oJSON          := Array(#)
Local cError         := ""
Local oLicense       := SmGetLicense()
Local cAux           := ""
Local cUrl           := Alltrim(GetMV("MV_URLSAAS"))

Begin Sequence

    IncProc("Processando token... Arquivo de configuracao. ")
    ProcessMessages()

	cAux := SmSysGet(cArqConf, .T.)
    If  cAux != nil
		TRY 
	       	oJson := SmGetJsonObj(cAux) 
		CATCH TO oErr 
        	cMensagem := "Problema no arquivo de configuracao do token! " + CRLF + If(Empty(oErr:Description), "", oErr:Description)
        	Break 
		ENDTRY
    EndIf

    oHM[#"CNPJ"]     := Alltrim(oHM[#"CNPJ"])
    oHM[#"Nome"]     := Alltrim(oHM[#"Nome"])
    oHM[#"Entidade"] := Alltrim(oHM[#"Entidade"])
    
    If !Empty(cUrl)
		If Right(cUrl, 1) != "/"
			cUrl += "/"
		EndIf
		oWS:_URL := cURL + "wspdv/INTEGRACAOPDV.apw"
	EndIf
	
    oWS:cCODIGO     := Alltrim(oHM[#"Entidade"])
    oWS:cCNPJ       := Alltrim(oHM[#"CNPJ"])
    oWS:cNOME       := Alltrim(oHM[#"Nome"])
    oWS:cDATAHORA   := cDATAHORA
    oWS:cASSINATURA := fClypton(oWS:cCODIGO, oWS:cCNPJ, oWS:cNOME, oWS:cDATAHORA)
    
    Do  While (nTentativa <= 7)
        
        IncProc("Processando token... Tentativa No. " + Alltrim(Str(nTentativa))+"/7")
        ProcessMessages()
    
        If  !( oWS:ObterToken() )
            IncProc("Problema para obter o token da integracao! ")
            ProcessMessages()

            cMensagem := "Problema para obter o token!" + CRLF
            cMensagem += SmWSCError()   
			  Break
        EndIf
        
        cToken := Alltrim(oWS:cOBTERTOKENRESULT)
        
        ++nTentativa
        
        If  !( Empty(cToken) )

            IncProc("Processando token... Token ok! ")
            ProcessMessages()

            Exit  //Token ok.    
        EndIf        
    
    EndDo
    
    If  Empty(cToken)
        IncProc("Problema na obtenção do Token! ")
        ProcessMessages()

        cMensagem := "Problema na obtenção do Token da integracao! "
        
        Break
    EndIf
    
//--------------------------------- Salvando os dados obtidos do uMov-me -----------------------------------    
    
    IncProc("Salvando o Token e demais informações... ")
    ProcessMessages()

	If Empty(oJSON[#"ipdv"])
    	oJSON[#"ipdv"]   := Array(#)
    Endif
    If !Empty(oJSON[#"ipdv"][#"entidade"])
	    oJSON[#"ipdv"][#"entidade"] := nil
	    oJSON[#"ipdv"][#"token"]    := nil
	EndIf
	If Empty(oJSON[#"ipdv"][#"entities"])
		oJSON[#"ipdv"][#"entities"] := Array(#)
	EndIf
	oJSON[#"ipdv"][#"entities"][#cFilAnt] := Array(#)
	oJSON[#"ipdv"][#"entities"][#cFilAnt][#"entidade"] := oHM[#"Entidade"]
	oJSON[#"ipdv"][#"entities"][#cFilAnt][#"token"]    := cToken

	cCryp := SmObj2JSON(oJSON)

	SmSysSet(cDir + "tokenkey.dat", cCryp, .T.)
   
    IncProc("Processo finalizado! ")
    ProcessMessages()
    
    MsgInfo("Processo de obtenção de Token finalizado!")
       
End Sequence

If  !( Empty(cMensagem) )    
    ConOut("SmIPDV510: " + cMensagem)
    Alert(cMensagem)
EndIf

Return Empty(cMensagem)


//------------------------------------------------------------------------------------------------
//------------------- fClypton -------------------------------------------------------------------

STATIC Function fClypton(cEntidade, cCNPJ, cNome, cDataHora)

Local cPrivateKey := "1234567890ABCDEFGHijklmeno"
Local cCryp       := ""

cCryp := SmRC4Crypt(cDataHora + cEntidade + cCNPJ + cNome, cPrivateKey, .T.)
SmSafeExec("EVPDigest", { cCryp, 7}, @cCryp)

//cCryp := EVPDigest(cCryp, 7) //SHA-512
cCryp := SmStr2Hexa(cCryp)

ConOut("...")
ConOut("SmIPDV510: fClypton: " + cCryp)
ConOut("...")

Return cCryp


Function SmStr2Hexa(cStr)

Local cRes := ""
Local nI

For nI := 1 To Len(cStr)
	cRes += DigHexa(SubStr(cStr, nI, 1))
Next
Return cRes


Static Function DigHexa(cChar)
Static cHexa := "0123456789ABCDEF"
Local cRet

cRet := SubStr(cHexa, INT(ASC(cChar)/16) + 1, 1)
cRet += SubStr(cHexa, INT(ASC(cChar) % 16) + 1, 1)

Return cRet

function ISHTML()

return SmIsHtml()