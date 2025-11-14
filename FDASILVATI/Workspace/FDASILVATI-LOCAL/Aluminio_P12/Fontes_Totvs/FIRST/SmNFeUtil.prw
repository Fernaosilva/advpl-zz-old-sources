#Include 'Protheus.ch'  
#Include 'SmNFeUtil.ch'
#Include 'ISAMQry.ch'
#INCLUDE "RPTDEF.CH"
#include "shell.ch"
#INCLUDE "APWIZARD.CH"

/*/{Protheus.doc} VlSpedExc
Verifica se a nota pode ser cancelada por esta rotina
@author Raphael Augusto
@since 22/11/2012
@version 1.0
/*/
Function VlSpedExc(cAlias,lRestCall)
Local lRet		:= .T.
Local cPref
Local oUser      := SmUserUtil():New(.T.)
Local cId        := oUser:GetIdRotina("FATURAMENTO",{"ATUALIZAÇÕES","NFE"})

Default cAlias := "SF2"
Default lRestCall := .F.

cPref := Right(cAlias, 2)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica prazo de exclusão conforme NT 006/2011 - SOMENTE NFE³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  (cAlias)->(cAlias == "SF1" .And. F1_FORMUL != "1")//Caso seja Entrada e não seja de formulário próprio, não pode cancelar
	Help(2,"VLDSPEDEXC",STR0011, "")
	lRet := .F.
ElseIf AModNot((cAlias)->(&(cPref+"_ESPECIE"))) == "55" ;
		.And. (cAlias)->((!Empty(&(cPref+"_FIMP")) .And. ;
		If ( (lRestCall .Or. oUser:IsPermiss(cId)) .And. !(AllTrim(SuperGetMV("MV_FATUNI")) ==  "0" ) ,;
			!&(cPref+"_FIMP")$ "NSCXD",;
			(&(cPref+"_FIMP") != "N" .Or. !Empty(&(cPref+"_CHVNFE")))))) //Se o Status da transmiss? estiver preenchido e n? for igual a N, n? pode cancelar
	Help(2,"VLDSPEDEXC",IIF(&(cPref+"_FIMP") == "T", STR0001, STR0002), STR0003)
	lRet := .F.
EndIf
	
Return lRet

/*/{Protheus.doc} SmWSNFeConfig
	Classe que sintetiza as chamadas de configuração do TSS
@author thiago.santos
@since 20/09/2013
@version 1.0
/*/
CLASS SmWSNFeConfig

DATA cURL
DATA oWS
DATA cIdEnt
DATA cTSSVer
DATA lNfeCancEven
DATA cModel

METHOD New(cURL, cIdEnt) CONSTRUCTOR
METHOD CfgAmbiente(cAmbiente)
METHOD CfgModalidade(cModalidade, nModalidade)
METHOD CfgVersao(cVersao, cNewVer)
METHOD CfgTSSVersao(cTSSVer)
METHOD CfgParamSPED(cDANFE)
METHOD CfgVersaoCTe(cVersaoCTe, cNewVer)
METHOD CfgVersaoDpec(cVersaoDpec, cNewVer)
METHOD CfgTempoEspera(nTempo, nNewTempo)
METHOD CfgSMTPMail(cSTMPResult)
METHOD GetDateCont(aMotCont)
METHOD IsReady()
METHOD GetCertificate()

ENDCLASS

/*/{Protheus.doc} New
	Construtor
@author thiago.santos
@since 20/09/2013
@version 1.0

@param cUrl, character, URL do TSS (padrão obtido do MV_SPEDURL)
@param cIdEnt, character, ID da entidade (padrão obtido pela função GetIdEnt())

/*/
METHOD New(cURL, cIdEnt) CLASS SmWSNFeConfig
Local lRet
Local cTSSVer
Default cURL:= PadR(SuperGetMV("MV_SPEDURL"),250)
Default cIdEnt := GetIdEnt(.F.)

If Empty(cUrl)
	cUrl := PadR("http://localhost:8080/",250)
EndIf



self:oWS := WsSpedCfgNFe():New()
self:cIdEnt := cIdEnt
self:cUrl := cURL
self:lNfeCancEven := .T.
self:cModel := "55"
 
If Empty(lRet := self:CfgTSSVersao(@cTSSVer)) //Se esta chamada não dá certo, dá erro de qualquer jeito
	If Valtype(lRet) == "U"
		SMTHROW TYPE "INVALIDREQUEST" ERROR "Serviço TSS indisponível no momento. Verifique as configurações ou tente mais tarde"
	Else
		SMTHROW TYPE "INVALIDREQUEST" ERROR IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))
	EndIf
EndIf

self:cTSSVer := cTSSVer

self:CfgParamSPED()

Return

/*/{Protheus.doc} CfgAmbiente
	Método para configuração ou obtenção do ambiente
@author thiago.santos
@since 20/09/2013
@version 1.0

@param cAmbiente, character, parâmetro de saída, para retorno do ambiente ativo
@param nAmbiente, integer, Se informado, irá mudar o ambiente para o valor passado.

/*/
METHOD CfgAmbiente(cAmbiente, nAmbiente) CLASS SmWSNFeConfig
Local lRet
Local cURL := SuperGetMV("MV_SPEDURL")
Default nAmbiente := 0

// Força configuração de ambiente automaticamente se estiver utilizando a URL de produção ou homologação compartilhada do cloud
If "sped.homologacao.totvs.com.br" $ AllTrim(cURL)
	nAmbiente := 2
ElseIf "tss5-cloud.totvs.com.br" $ AllTrim(cURL)
	nAmbiente := 1
EndIf

PrepWS(self:oWS, self:cURL, self:cIdEnt, "/SPEDCFGNFe.apw")
self:oWS:nAmbiente  := nAmbiente
lRet := self:oWS:CFGAMBIENTE()
cAmbiente := self:oWS:cCfgAmbienteResult

Return lRet

/*/{Protheus.doc} CfgModalidade
	Método para configuração ou obtenção da modalidade
@author thiago.santos
@since 20/09/2013
@version 1.0

@param cModalidade, character, parâmetro de saída, para retorno da modalidade atual
@param nModalidade, integer, Se informado, irá mudar o modalidade para o valor passado.

/*/
METHOD CfgModalidade(cModalidade, nModalidade) CLASS SmWSNFeConfig
Local lRet
Default nModalidade := 0

PrepWS(self:oWS, self:cURL, self:cIdEnt, "/SPEDCFGNFe.apw")
self:oWS:nModalidade:= nModalidade
self:oWS:cModelo   := self:cModel
lRet := self:oWS:CFGModalidade()
cModalidade    := self:oWS:cCfgModalidadeResult

If cModalidade != "1" .And. nModalidade == 0
	If MsgYesNo(STR0047)//"A modalidade atual é de contingência. Essa modalidade só deve ser utilizada caso a SEFAZ esteja indisponível. Gostaria de alterar a modalidade para normal?"
		self:oWS:nModalidade:= 1
		self:oWS:cModelo   := self:cModel
		self:oWS:CFGModalidade()
		cModalidade    := self:oWS:cCfgModalidadeResult
	EndIf
EndIf

Return lRet

/*/{Protheus.doc} CfgVersao
	Método para configuração ou obtenção da versão da NFe
@author thiago.santos
@since 20/09/2013
@version 1.0

@param cVersao, character, parâmetro de saída, para retorno da versão atual
@param cNewVer, character, Se informado, irá mudar a versão para o valor passado.

/*/
METHOD CfgVersao(cVersao, cNewVer) CLASS SmWSNFeConfig
Local lRet
Default cNewVer := "3.10" //Forçar versão 3.10

PrepWS(self:oWS, self:cURL, self:cIdEnt, "/SPEDCFGNFe.apw")
self:oWS:cVersao    := cNewVer
lRet := self:oWS:CFGVersao()
cVersao       := self:oWS:cCfgVersaoResult

Return lRet

/*/{Protheus.doc} CfgTSSVersao
	Método para configuração da versão do TSS
@author thiago.santos
@since 20/09/2013
@version 1.0

@param cVersao, character, parâmetro de saída, para retorno da versão atual

/*/
METHOD CfgTSSVersao(cTSSVer) CLASS SmWSNFeConfig
Local lOK

PrepWS(self:oWS, self:cURL, self:cIdEnt, "/SPEDCFGNFe.apw")
self:oWS:cVersao    := "0.00"
lOK := self:oWS:CFGTSSVERSAO()
cTSSVer        := self:oWS:CCFGTSSVERSAORESULT
If Valtype(cTSSVer) == "U"
	cTSSVer := ""
EndIf

Return lOK

/*/{Protheus.doc} CfgVersaoCTe
	Método para configuração ou obtenção da versão da CTe
@author thiago.santos
@since 20/09/2013
@version 1.0

@param cVersao, character, parâmetro de saída, para retorno da versão atual
@param cNewVer, character, Se informado, irá mudar a versão para o valor passado.

/*/
METHOD CfgVersaoCTe(cVersaoCTe, cNewVer) CLASS SmWSNFeConfig
Local lOK
Default cNewVer := "0.00"

PrepWS(self:oWS, self:cURL, self:cIdEnt, "/SPEDCFGNFe.apw")
self:oWS:cVersao    := cNewVer
lOk := self:oWS:CFGVersaoCTe()
cVersaoCTe     := self:oWS:cCfgVersaoCTeResult

Return lOk

/*/{Protheus.doc} CfgVersaoDpec
	Método para configuração ou obtenção da versão da Dpec
@author thiago.santos
@since 20/09/2013
@version 1.0

@param cVersao, character, parâmetro de saída, para retorno da versão atual
@param cNewVer, character, Se informado, irá mudar a versão para o valor passado.

/*/
METHOD CfgVersaoDpec(cVersaoDpec, cNewVer) CLASS SmWSNFeConfig
Local lOK
Default cNewVer := "0.00"

PrepWS(self:oWS, self:cURL, self:cIdEnt, "/SPEDCFGNFe.apw")
self:oWS:cVersao    := cNewVer
lOk := self:oWS:CFGVersaoDpec()
cVersaoDpec	   := self:oWS:cCfgVersaoDpecResult

Return lOK

/*/{Protheus.doc} CfgParamSPED
	Método para configuração para garantir que cancelamento por evento esteja ativo
@author thiago.santos
@since 20/09/2013
@version 1.0

@PARAM cDANFE, character, Se informado, determina se o TSS envia ou não a DANFE.

/*/
METHOD CfgParamSPED(cDANFE) CLASS SmWSNFeConfig
Default cDANFE := ""

// If self:cTSSVer >= "1.35"
If self:oWs:cCfgTSSVersaoResult >= "1.35"
	PrepWS(self:oWS, self:cURL, self:cIdEnt, "/SPEDCFGNFe.apw")
	self:oWS:cUSACOLAB		:= ""
	self:oWS:nNUMRETNF		:= 0
	self:oWS:nAMBIENTE		:= 0
	self:oWS:nMODALIDADE	:= 0
	self:oWS:cVERSAONFE		:= ""
	self:oWS:cVERSAONSE		:= ""
	self:oWS:cVERSAODPEC	:= ""
	self:oWS:cVERSAOCTE		:= ""
	self:oWS:cPASSWORD      := ""
	If !Empty(cDANFE)
		self:oWS:cNFEDISTRDANFE	:= cDANFE
	EndIf
	//-- Cancelamento por Evento 
	// If self:cTSSVer >= "2.15"
	If self:oWs:cCfgTSSVersaoResult >= "2.15" 
		self:oWS:lNFeCancEvento := self:lNfeCancEven
	EndIf
EndIf

Return execWSRet( self:oWS, "CFGPARAMSPED" )

/*/{Protheus.doc} CfgTempoEspera
	Método para configuração ou obtenção do tempo de espera
@author thiago.santos
@since 20/09/2013
@version 1.0

@param nTempo, integer, parâmetro de saída, para retorno do tempo de espera atual
@param nNewTempo, integer, Se informado, irá mudar o tempo de espera para o valor passado.

/*/
METHOD CfgTempoEspera(nTempo, nNewTempo) CLASS SmWSNFeConfig
Local lRet
Default nNewTempo := 0

PrepWS(self:oWS, self:cURL, self:cIdEnt, "/SPEDCFGNFe.apw")
self:oWS:nTempoEspera:= nNewTempo
lRet := self:oWS:CFGTempoEspera()
nTempo := self:oWS:nCfgTempoEsperaResult

Return lRet

/*/{Protheus.doc} CfgSMTPMail
	Método para configuração do tempo de espera
@author thiago.santos
@since 20/09/2013
@version 1.0

@param cSTMPResult, character, parâmetro de saída, para retorno da configuração SMTP
@param cServer, character, nome do servidor
@param cLogin, character, login
@param cSenha, character, senha
@param cFrom, character, conte de e-mail
@param lAuth, boolean, Se necessita de autenticação
@param cAdmin, character, E-mail administrador
@param lSSL, boolean, Se usa SSL
@param lTLS, boolean, Se usa TLS

/*/
METHOD CfgSMTPMail(cSTMPResult, cServer, cLogin, cSenha, cFrom, lAuth, cAdmin, lSSL, lTLS) CLASS SmWSNFeConfig
Local lRet

self:oWs:oWsSMTP						:= SPEDCFGNFE_SMTPSERVER():New()
self:oWs:oWsSMTP:cMailServer			:= cServer
self:oWS:oWsSMTP:cLoginAccount			:= cLogin
self:oWs:oWsSMTP:cMailPassword			:= cSenha
self:oWs:oWsSMTP:cMailAccount			:= cFrom				
self:oWs:oWsSMTP:lAuthenticationRequered:= lAuth
self:oWs:oWsSMTP:cMailAdmin				:= cAdmin

//If self:cTSSVer >= "1.14p"
If self:oWs:cCfgTSSVersaoResult >= "1.14p"
	self:oWs:oWsSMTP:lSSL := lSSL
EndIf
//If self:cTSSVer >= "1.41"
If self:oWs:cCfgTSSVersaoResult >= "1.41"
	self:oWs:OWSSMTP:lTLS 	 := lTLS    
EndIf

If lRet := self:oWs:CfgSMTPMail()
	cSTMPResult := self:oWS:cCfgSMTPMailResult
EndIf

Return lRet

/*/{Protheus.doc} GetDateCont
	Método para obtenção do motivo de contingência
@author thiago.santos
@since 20/09/2013
@version 1.0

@param aMotCont, array, Array com o motivo de contingência

/*/
METHOD GetDateCont(aMotCont) CLASS SmWSNFeConfig
Local lRet
aMotCont := {}

PrepWS(self:oWS, self:cURL, self:cIdEnt, "/SPEDCFGNFe.apw")
self:oWS:dDATEINIC  := Date()
self:oWS:dDATEFIM   := Date()

lRet := self:oWS:GetDateCont()
If Type("self:oWS:oWSGETDATECONTRESULT")=="O" .And. Type("self:oWS:oWSGETDATECONTRESULT:OWSGETCONT")=="A" .And. Len(self:oWS:oWSGETDATECONTRESULT:OWSGETCONT)>0
	aAdd(aMotCont,AllTrim(self:oWS:oWSGETDATECONTRESULT:OWSGETCONT[Len(self:oWS:oWSGETDATECONTRESULT:OWSGETCONT)]:CXMOTIVO))
	aAdd(aMotCont,self:oWS:oWSGETDATECONTRESULT:OWSGETCONT[Len(self:oWS:oWSGETDATECONTRESULT:OWSGETCONT)]:DDATEINIC)
	aAdd(aMotCont,AllTrim(self:oWS:oWSGETDATECONTRESULT:OWSGETCONT[Len(self:oWS:oWSGETDATECONTRESULT:OWSGETCONT)]:CTIMEINIC))
EndIf

Return lRet

/*/{Protheus.doc} IsReady
	Verifica se o TSS esta configurado, conectado e certificado OK.

@author Bruno Akyo Kubagawa
@since 21/02/2014
@version 1.0

@param nTipo, numeric, Fase de validação
@param lHelp, boolean, Indica se apresenta as mensagens
@param aMsg, array, Contem array informando problema encontrado e possivel solução

/*/
METHOD IsReady(nTipo, lHelp, aMsg,lRestCall) CLASS SmWSNFeConfig
Local nX         := 0
Local cHelp      := ""
Local lRet       := .F.
Local aInfo
Local oFil
DEFAULT nTipo := 1
DEFAULT lHelp := .F.
DEFAULT lRestCall := .F.

aInfo := SmCertSubject(self:cIdEnt)

If !Empty(aInfo)
	SmVldCertInfo(aInfo, aMsg)
EndIf

If Empty(aMsg) .Or. Empty(aMsg[1])
	DEFAULT aMsg  := ARRAY(2)
	PrepWS(self:oWS, self:cURL, self:cIdEnt, "/SPEDCFGNFe.apw")
	//Verifica se o servidor da Totvs esta no ar
	If Self:oWs:CFGCONNECT()
		lRet := .T.
	Else
		If lHelp
			If lRestCall
				Help(2, "SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),"")
			Else
				Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)
			Endif	
		EndIf
		lRet := .F.
		aMsg := {STR0040, STR0041}
	EndIf
	
	//Verifica se o certificado digital ja foi transferido
	If nTipo <> 1 .And. lRet
		PrepWS(self:oWS, self:cURL, self:cIdEnt, "/SPEDCFGNFe.apw")
		If Self:oWs:CFGReady()
			lRet := .T.
		Else
			If nTipo == 3
				cHelp := IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))
				If lHelp .And. !"003" $ cHelp
					If lRestCall
						Help(2, "SPED",cHelp,"")
					Else
						Aviso("SPED",cHelp,{"Ok"},3)
					Endif	
					lRet := .F.
					aMsg := {STR0042, STR0043}
				EndIf
			Else
				If lRestCall .And. MSGYESNO(STR0044)
					If SmSendCert()
						MsgInfo(STR0045)
						lRet := .T.
					Else
						lRet := .F.
						aMsg := {STR0042, STR0043}
					EndIf
				Else
					lRet := .F.
					aMsg := {STR0042, STR0043}
				EndIf
			EndIf
		EndIf
	EndIf

	//Verifica se o certificado digital ja foi transferido 
	If nTipo == 2 .And. lRet
		PrepWS(self:oWS, self:cURL, self:cIdEnt, "/SPEDCFGNFe.apw")
		If Self:oWs:CFGStatusCertificate()
			If Len(Self:oWs:oWSCFGSTATUSCERTIFICATERESULT:OWSDIGITALCERTIFICATE) > 0
				For nX := 1 To Len(Self:oWs:oWSCFGSTATUSCERTIFICATERESULT:OWSDIGITALCERTIFICATE)
					If Self:oWs:oWSCFGSTATUSCERTIFICATERESULT:OWSDIGITALCERTIFICATE[nx]:DVALIDTO-30 <= Date()
						If !lRestCall .And. MSGYESNO("O certificado digital irá vencer em: " + Dtoc(Self:oWs:oWSCFGSTATUSCERTIFICATERESULT:OWSDIGITALCERTIFICATE[nX]:DVALIDTO) + ". Deseja atualizar seu certificado agora?")
							If SmSendCert()
								MsgInfo("Certificado configurado com sucesso!")
							Else
								MsgInfo("Certificado não configurado. O Sistema continuará utilizando o certificado anterior, caso ainda esteja válido.")
							EndIf
						EndIf
				    EndIf
				Next nX
			EndIf
		EndIf
	EndIf          
	
	If nTipo <> 1 .And. lRet
		PrepWS(self:oWS, self:cURL, self:cIdEnt, "/SPEDCFGNFe.apw")	
		If Self:oWs:CFGReady()
			lRet := .T.
		Else
			If nTipo == 3
				cHelp := IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))
				If lHelp .And. !"003" $ cHelp
					If lRestCall
						Help(2, "SPED",cHelp,"")
					Else
						Aviso("SPED",cHelp,{"Ok"},3)
					Endif	
					lRet := .F.
					aMsg := {STR0042, STR0043}
				EndIf		
			Else
				lRet := .F.
				aMsg := {STR0042, STR0043}
			EndIf
		EndIf
	EndIf
EndIf

Return lRet

/*/{Protheus.doc} GetCertificate
	Retorna as informações do último certificado digital enviado
@author thiago.santos
@since 29/07/2016
@version 1.0

/*/
METHOD GetCertificate() CLASS SmWSNFeConfig
Local oCert
Local aRet := nil
Local nX

PrepWS(self:oWS, self:cURL, self:cIdEnt, "/SPEDCFGNFe.apw")
If Self:oWs:CFGStatusCertificate()
	If Len(Self:oWs:oWSCFGSTATUSCERTIFICATERESULT:OWSDIGITALCERTIFICATE) > 0
		For nX := 1 To Len(Self:oWs:oWSCFGSTATUSCERTIFICATERESULT:OWSDIGITALCERTIFICATE)
			oCert := Self:oWs:oWSCFGSTATUSCERTIFICATERESULT:OWSDIGITALCERTIFICATE[nX]
			aRet := Array(#)
			aRet[#"type"] := oCert:nCertificateType
			aRet[#"issuer"] := oCert:cIssuer
			aRet[#"subject"] := oCert:cSubject
			aRet[#"issueDate"] := oCert:dVALIDFROM
			aRet[#"expirationDate"] := oCert:dVALIDTO
			aRet[#"version"] := oCert:cVERSION
			Exit
		Next nX		
	EndIf
EndIf

Return aRet

/*/{Protheus.doc} SmWSNFeTramite
	Classe que sintetiza os trâmites com o TSS
@author thiago.santos
@since 20/09/2013
@version 1.0

/*/
CLASS SmWSNFeTramite

DATA cURL
DATA oCfg
DATA oWS
DATA cIdEnt
DATA cModalidade
DATA cVersao
DATA cFilEst	
DATA cFilCnpj

METHOD New(cURL, cIdEnt) CONSTRUCTOR
METHOD CancelaNotas(aRegs)
METHOD Remessa(aRegs, cRetorno)
METHOD Danfe(cID, cDest)
Method ChkTSS()
Method SetEnvio()
Method SetMonitor()
Method EnvioNfe()
Method GetXML()
Method Monitor()
Method SaveXMLNF()
Method RetXML()

ENDCLASS

/*/{Protheus.doc} SmWSNFeTramite
	Construtor
@author thiago.santos
@since 20/09/2013
@version 1.0

@param cURL, character, URL do TSS. Padrão definido pela SmWSNFeConfig
@param cIdEnt, character, Código da entidade. Padrão definido pela SmWSNFeConfig

/*/
METHOD New(cURL, cIdEnt) CLASS SmWSNFeTramite
Local aCadFil := FWFilManut( cFilAnt )
Local cAux

self:oCfg := SmWSNFeConfig():New(cURL, cIdEnt)

self:oWS:= WSNFeSBRA():New()
self:cIdEnt := self:oCfg:cIdEnt
self:cUrl := self:oCfg:cURL
self:oCfg:CfgModalidade(@cAux)
If ValType(cAux) == "C"
	self:cModalidade := Left(cAux, 1)
EndIf
self:oCfg:CfgVersao(@cAux)
self:cVersao := cAux
self:oCfg:CfgAmbiente("") //Configura o ambiente para produção ou homologação se estiver utilizando URL compartilhada do cloud
 
self:cFilEst  := AllTrim(aCadFil[3][1][8])	
self:cFilCnpj := JustChars(aCadFil[3][1][4], "0123456789")

Return

/*/{Protheus.doc} CancelaNotas
	Método para cancelamento de notas
@author thiago.santos
@since 20/09/2013
@version 1.0

@param aRegs, array, Array com as notas a enviar. Cada item é do formato {TABELA, RECNO DO REGISTRO}

/*/
METHOD CancelaNotas(aRegs, lRestCall) CLASS SmWSNFeTramite
Local aNotas     := {}
lOCAL aMonitor   := {}
Local aMsg       := {}
Local lRet
Local nPos
Local nI
Local cAlias
Local cTipo
Local cPref
Local oWSNFES
Local cIdEnt

Default lRestCall := .F.

If Len(aRegs) > 0
	For nI := 1 To Len(aRegs)
		cAlias := aRegs[nI, 1]
		cTipo := Iif( cAlias == "SF1", "0", "1" )
		cPref := SubStr(cAlias, 2, 2)
		(cAlias)->(dbGoto(aRegs[nI, 2]))
		If (cAlias)->( !Eof() ) .And. (cAlias == "SF2" .Or. SF1->F1_FORMUL=="1")
			dEmissao := (cAlias)->(&(cPref+"_EMISSAO"))
			cSerie := (cAlias)->(&(cPref+"_SERIE"))
			cDoc := (cAlias)->(&(cPref+"_DOC"))
			cPessoa := (cAlias)->(&(cPref+"_PESSOA"))
			cLoja := ""
			cModelo := AModNot("SPED")
			
			aAdd(aNotas,  { cSerie+cDoc ;
						,	GetUFCode(self:cFilEst)+FsDateConv(dEmissao,"YYMM")+self:cFilCnpj+cModelo+StrZero(Val(cSerie),3)+StrZero(Val(cDoc),9) ;
							+IIf(self:cVersao < "1.11", ;	
				 				Inverte(StrZero(Val(cDoc),9)) ;
				 			,	Left(self:cModalidade, 1)+Inverte(StrZero(Val(SubStr(cDoc,2,8)),8)) ;
				 			) ;
						} ;
				 )
			aAdd(aMonitor, {aRegs[nI, 2], cSerie, cDoc})
		EndIf
	Next
	
	lRet := CancInut(self, aNotas, ;
			{|aNotas| 	Reclock(cAlias,.F.);
					,	(cAlias)->(&(cPref+'_FIMP := "C"'));
					,	(cAlias)->( MsUnLock() ) ;
			},lRestCall)
	
	If lRet .And. SuperGetMv("MV_FATUNI", .F., "4") >= "1"
		aMonitor := self:EnvioNfe(aMonitor,cAlias,1,@aMsg,.F.,lRestCall,@lRet)
		Self:SetMonitor(aMonitor,cAlias,1,,,@aMsg,,.F.)
	EndIf
EndIf

Return lRet

/*/{Protheus.doc} Remessa
	Método para envio de remessas de NFe
@author thiago.santos
@since 20/09/2013
@version 1.0

@param aRegs, array, Array com as notas a enviar. Cada item é do formato {TABELA, RECNO DO REGISTRO}
@param cRetorno, character, texto de retorno da operação

/*/
METHOD Remessa(aRegs, cRetorno, aMsg, lRestCall, nJaEnviado, nLimite) CLASS SmWSNFeTramite
Local aArea     := GetArea()
Local aNotas    := {}
Local aRetNotas := {}
Local aXml      := {}
Local cErro     := ""
Local lRetorno  := .T.
Local nI        := 0
Local nY        := 0
Local nNFes     := 0
Local nXmlSize  := 0
Local dDataIni  := Date()
Local cHoraIni  := Time()
Local aMotCont  := {}
Local cMens     := ""    
Local lContinua := .T.
Local lRet
Local nNotas
Local aParams
Local cAlias
Local cPref
Local cMsgErro  := ""
Local oDados	:= Nil

Default cRetorno  := ""
Default aMsg      := {}
Default lRestCall := .F.

If lRestCall
	// Se for chamada via Rest, obtem o json de entrada
	oDados := SmRestContent()
Endif

If lContinua := (ValType(Self:cModalidade) == "C")
	
	//Obtem as informacoes de contigencia                                     ³
	If self:cModalidade$"2,3,5,7"
		self:oCfg:GetDateCont(@aMotCont)
	EndIf
	
	For nI := 1 To Len(aRegs)
		cAlias := aRegs[nI,1]
		cPref := SubStr(aRegs[nI,1], 2, 2)
		(cAlias)->(dbGoTo(aRegs[nI,2]))
		If cAlias == "SF1" .And. (cAlias)->F1_FORMUL != "1"
			//Este caso não deve tratar, sequer deve exibir na relação para o usuário, pois não é nota própria
		ElseIf (cAlias)->(&(cPref+"_EMISSAO") < (dDataBase-30))
			cMens += (cAlias)->("Nota/Série: " + &(cPref+"_DOC") + "/" + &(cPref+"_SERIE") ;
					+ " - Nota emitida com mais de trinta dias: " + DTOC(&(cPref+"_EMISSAO"))) + CRLF
		ElseIf (cAlias)->(&(cPref+"_STATUS")) == '2'
			cMens += (cAlias)->("Nota/Série: " + &(cPref+"_DOC") + "/" + &(cPref+"_SERIE") ;
					+ " - Nota cancelada.") + CRLF
		ElseIf AModNot((cAlias)->(&(cPref+"_ESPECIE"))) $ "55"
			(cAlias)->(aadd(aNotas, ;
				{	IIF(cPref == "F2", "1", "0") ;// 0 = Entradas, 1 = Saídas
				,	&(cPref+"_EMISSAO") ;
				,	&(cPref+"_SERIE") ;
				,	&(cPref+"_DOC") ;
				,	&(cPref+"_PESSOA") ;
				,	"" ;//Loja do Protheus - Não apagar Rafael Almeida 18/02/09
				,	AModNot("SPED") ;
				,	aMotCont ;
				}) ;
			)
		Else
			cMens += (cAlias)->("Nota/Série: " + &(cPref+"_DOC") + "/" + &(cPref+"_SERIE") + " - Espécie diferente de 'SPED': " + Alltrim(&(cPref+"_ESPECIE"))) + CRLF 
		EndIf
		cMsgErro := cMens 
		If !Empty(cMsgErro)
			aAdd(aMsg,(cAlias)->({&(cPref+"_DOC") + "/" + &(cPref+"_SERIE"),cMsgErro}))
		EndIf
	Next
	
	SpedCtrEmi()// Força a emissão em ambiente de homologação para a empresa teste. Rafael Almeida.
	
	ProcRegua((nNotas := Len(aNotas))+1)
	
	IncProc("Checando limite de envio")
	
	lContinua := !ChecaLimit(@nLimite, @nJaEnviado)
	aParams := { {"nLimite", nLimite}, {"nJaEnviado", nJaEnviado}, {"nNotas", nNotas} }
	
	If nLimite > 0
		If !lContinua
			If !lRestCall .And. !(lContinua := MsgYesNo(UnquotTran("Já foram enviadas ?nJaEnviado? nfes, sendo que o limite ";
											+" de envio é ?nLimite?. Deseja enviar mais ?nNotas? nota"+IIF(nNotas > 1, "s", "")+"?? ";
											+" Se sim, as notas excedentes serão cobradas de acordo com os termos do contrato" ;
											, aParams)))
				//
				cRetorno += "O envio das notas foi abortado"+CRLF
			ElseIf lRestCall .And. !(lContinua := NVL(oDados[#"reachedLimitSendMoreInvoice"], "1")=="1")
				SMTHROW TYPE "INVALIDREQUEST" ERROR "Limite mensal máximo de envio atingido"	
			EndIf
		ElseIf nJaEnviado + nNotas > nLimite
			If !lRestCall .And. !(lContinua := MsgYesNo(UnquotTran("Efetuando este envio o limite de notas (?nLimite? por mês) será excedido em";
											+" ?nJaEnviado + nNotas - nLimite? nota"+IIF(nJaEnviado + nNotas - nLimite > 1, "s", "")+". Deseja efetuar o envio mesmo assim?? ";
											+" Se sim, as notas excedentes serão cobradas de acordo com os termos do contrato" ;
											, aParams)))
				//
				cRetorno += "O envio das notas foi abortado"+CRLF
			ElseIf lRestCall .And. !(lContinua := NVL(oDados[#"reachedLimitSendMoreInvoice"], "1")=="1") 
				SMTHROW TYPE "INVALIDREQUEST" ERROR "Limite mensal máximo de envio será ultrapassado com esta requisição"		
			EndIf
		ElseIf nLimite > 0 .And. ((nJaEnviado + nNotas)/nLimite >= 0.9 .Or. nLimite - nJaEnviado - nNotas <= 10)
			If !lRestCall .And. nJaEnviado + nNotas == nLimite
				MsgInfo(UnquotTran("Atenção! Com este envio, o limite de notas é atingido (?nLimite? notas por mês)! As notas transmitidas a partir deste ponto serão cobradas a parte nos termos do contrato" ;
								, aParams))
			ElseIf !lRestCall
				MsgInfo(UnquotTran("Atenção! Com este envio, restarão ?nLimite - nJaEnviado - nNotas? nota"+IIF(nJaEnviado + nNotas - nLimite > 1, "s", "")+" cobertas pelo pacote (?nLimite? notas por mês). As notas transmitidas a partir deste ponto serão cobradas a parte nos termos do contrato" ;
								, aParams))
			EndIf
		EndIf
	EndIf


	If lContinua
		If nLimite > 0
			cRetorno += UnquotTran("Pacote mensal de notas: ?nLimite?"+CRLF+"Notas já enviadas: ?nJaEnviado + nNotas?"+CRLF ;
								, aParams)
		EndIf
		nI := 1
		While nI <= Len(aNotas)
			PrepWS(self:oWS, self:cURL, self:cIdEnt, "/NFeSBRA.apw")
			self:oWs:oWsNFe:oWSNOTAS :=  NFeSBRA_ARRAYOFNFeS():New()
			For nI := nI To Len(aNotas)
				IncProc("(2/2) Transmitindo XML da nota: "+aNotas[nI][4]) 
				aXml := XmlNFeSef( aNotas[nI][1], aNotas[nI][3],aNotas[nI][4],aNotas[nI][5],self:cVersao,aMotCont )        // Gera o Xml de Envio...
			   	nXmlSize2 := Len(aXML[2])
				If !Empty(aXML[2]).And. nXmlSize2 <= 400000
					nNFes++
					nY++
					nXmlSize += Len(aXML[2])
					aadd(self:oWs:oWsNFe:oWSNOTAS:oWSNFeS,NFeSBRA_NFeS():New())
					
					aadd(aRetNotas,aNotas[nI])
					
					self:oWs:oWsNFe:oWSNOTAS:oWsNFes[nY]:cID := aNotas[nI][3]+aNotas[nI][4]
					self:oWs:oWsNFe:oWSNOTAS:oWsNFes[nY]:cXML:= aXML[2]
				Else		
					Aviso("SPED",STR0005+CRLF+CRLF+IIF(aNotas[nI,1] == "1", STR0006, STR0007)+ aNotas[nI][4] + " / "+ aNotas[nI][3],{"OK"}, 3)
					nXmlSize2 := 0		
				EndIf
				If nXmlSize>=400000
					Exit
				EndIf
			Next
			
			If nNFes == 0
				cErro := "Não foram encontradas notas a transmitir"
			ElseIf !Empty(lRet := self:oWs:Remessa())
				If Len(self:oWs:oWsRemessaResult:oWSID:cString) <> nY
					cErro := "As notas abaixo foram recusadas, verifique a rotina monitor para saber os motivos."+CRLF+CRLF  //'Monitor'
				EndIf
				For nY := 1 To Len(aRetNotas)
					If Len(self:oWs:oWsRemessaResult:oWSID:cString) <> nY
						If aScan(self:oWs:oWsRemessaResult:oWSID:cString,aRetNotas[nY][3]+aRetNotas[nY][4])==0
							cErro += "NFe: "+aRetNotas[nY][3]+aRetNotas[nY][4]+CRLF
						EndIf
					EndIf
			    	If aRetNotas[nY][1] == "0"
			    		If SF1->(FieldPos("F1_FIMP"))>0
				    		dbSelectArea("SF1")
				    		dbSetOrder(1)
				    		If MsSeek(xFilial("SF1")+aRetNotas[nY][4]+aRetNotas[nY][3]+aRetNotas[nY][5]) .And. SF1->F1_FIMP$"N, " .And. SF1->F1_FORMUL == "1"	
			    			   RecLock("SF1")
								If aScan(self:oWs:oWsRemessaResult:oWSID:cString,AllTrim(aRetNotas[nY][3]+aRetNotas[nY][4]))==0  
									If Empty(SF1->F1_FIMP)
										 SF1->F1_FIMP := "N"
									EndIf                  
								Else
									 SF1->F1_FIMP := "T"
								EndIf
			    			   MsUnlock()
			    			EndIf
						EndIf
					Else
			    		dbSelectArea("SF2")
			    		dbSetOrder(1)
			    		If MsSeek(xFilial("SF2")+aRetNotas[nY][4]+aRetNotas[nY][3]+aRetNotas[nY][5]) .And. SF2->F2_FIMP$"N, "
							RecLock("SF2")
							If aScan(self:oWs:oWsRemessaResult:oWSID:cString,AllTrim(aRetNotas[nY][3]+aRetNotas[nY][4]))==0  
								If Empty(SF2->F2_FIMP)
									SF2->F2_FIMP := "N"
								EndIf                  
							Else
								 SF2->F2_FIMP := "T"
							EndIf
			    			   MsUnlock()
			    			EndIf
			    	EndIf					
				Next nY
			Else
				cErro := GetWscError()
				DEFAULT cErro := "Erro indeterminado"
				aAdd(aMsg, {"", cErro})
				If ValType(lret) == "U" .And. lRestCall //Se deu erro no tss, é 500. Se o retorno do TSS foi false, é 400
					SMTHROW TYPE "SERVERERROR" ERROR cErro
				EndIf 
				lRetorno := .F.
			EndIf
		EndDo
		
		If lRetorno
			cRetorno := "Você concluíu com sucesso a transmissão do First para o Totvs Services SPED."+CRLF 
			cRetorno += "Verifique se as notas foram autorizadas na SEFAZ, utilizando a rotina Monitor. Antes de imprimir a DANFe."+CRLF+CRLF  //'Monitor'
			cRetorno += "Foram transmitidas "+AllTrim(Str(nNFes,18))+" nota(s) em "+IntToHora(SubtHoras(dDataIni,cHoraIni,Date(),Time()))+CRLF+CRLF 
			cRetorno += cErro	
		Else
			cRetorno := "Houve erro durante a transmissão para o Totvs Services SPED."+CRLF+CRLF 
			cRetorno += cErro
		EndIf
		            
		If !Empty(cMens)
		     cRetorno += CRLF + "As seguintes notas não puderam ser transmitidas:" + CRLF + CRLF 
		     cRetorno += cMens
		EndIf
	Else
		cRetorno += UnquotTran("Pacote mensal de notas: ?nLimite?"+CRLF+"Notas já enviadas: ?nJaEnviado?"+CRLF ;
						, aParams)
	EndIf

EndIf
RestArea(aArea)

Return lRetorno

/*/{Protheus.doc} Danfe
	Solicita a DANFE ao TSS e a exibe caso não seja smartclient html

@param cID, character, Série e número da NFe, concatenados
@param cDest, character, path de destino

@return boolean, verdadeiro se o PDF foi criado, falso caso contrário

@author thiago.santos
@since 20/09/2013
@version 1.0

/*/
METHOD Danfe(cID, cDest) CLASS SmWSNFeTramite
Local cFile      := "/system/"+CriaTrab(,.F.)
Local lRet       := .F.
Local aTimeOut

If lRet := (!SmIsHtml() .And. File(cDest))
	ShellExecute("open", cDest,"","",SW_SHOWNORMAL)
Else
	PrepWS(self:oWS, self:cURL, self:cIdEnt, "/NFeSBRA.apw")
	self:oWS:oWSDANFEID:cID := cID
	self:oWS:oWSDANFEID:cLogo := ""
	self:oWS:oWSDANFEID:nPart := 1
	self:oWS:oWSDANFEID:nType := 1
	self:oWS:RetornaDanfe()
	If lRet := (ValType(self:oWS:oWSRETORNADANFERESULT:cDANFE) == "C" ;
		.And. !Empty(self:oWS:oWSRETORNADANFERESULT:cDANFE) ;
		.And. Len(self:oWS:oWSRETORNADANFERESULT:cDANFE) > 20)
		//
		MemoWrite(cFile+".rel", self:oWS:oWSRETORNADANFERESULT:cDANFE)
		
		ChkTimeOut(@aTimeOut)
		SmProtExec("File2Printer", {cFile+".rel", "PDF"})
		WaitFGen(cFile+".PDF", 60, 2)
		lRet := SmMoveFile(cFile+".PDF", cDest)
		If !SmIsHtml()
			ShellExecute("open", cDest,"","",SW_SHOWNORMAL)
		EndIf
	Else
		MsgAlert("Não foi possível obter a DANFe para a nota "+cID)
	EndIf
EndIf

Return lRet

/*/{Protheus.doc} ChkTSS
	Verifica se o TSS esta configurado, conectado e certificado OK.
	Caso seja administrador apresenta a tela para configurar

@author Bruno Akyo Kubagawa
@since 21/02/2014
@version 1.0
/*/
Method ChkTSS() CLASS SmWSNFeTramite
Local lRet := .F. 

	If !Self:oCfg:IsReady() .Or. !Self:oCfg:IsReady(2)
		If IsAdmin(cUsuario()) // Validar se o usuario é administrador
			SpedNFeCFG()
		Else
			HelProg(,"FISTRFNFe")
		EndIf
	Else
		lRet := .T.
	EndIf

Return lRet

/*/{Protheus.doc} SetEnvio
	Função responsavel pelo envio da nfe, monitoramento, impressão de danfe e boleto

@param aNotas, array, Vetor contendo as notas que serão processadas // {{SF2->(Recno()),SF2->F2_SERIE,SF2->F2_DOC},.....}
@param cAlias, character, Alias
@param nOrd, numeric, Ordem de busca
@param lNaoPerg, boolean, Indica se apresenta a tela de confirmação
@param cOrig, character, Origem

@author Bruno Akyo Kubagawa
@since 21/02/2014
@version 1.0
/*/
Method SetEnvio(aNotas,cAlias,nOrd,lNaoPerg,cOrig,lRestCall) CLASS SmWSNFeTramite
Local i
Local cFatUni    := AllTrim(SuperGetMV("MV_FATUNI"))
Local aMsg       := {}
Local aLista     := {}
Local aMonitor   := {}
Local nPos       := 0
Local oUser      := SmUserUtil():New(.T.)
Local cId        := oUser:GetIdRotina("FATURAMENTO",{"ATUALIZAÇÕES","NFE"})
Local aMsgTSS    := ARRAY(2)
Local lRet		 := .T.
Local nJaenviado
Local nLimite

Default aNotas     := {}
Default cAlias     := "SF2"
Default nOrd       := 6
Default lNaoPerg   := .F.
Default cOrig      := "SM4M010"
Default lRestCall  := .F.

If !(cFatUni == "0") .And. (lRestCall .Or. oUser:IsPermiss(cId)) .And. Self:oCfg:IsReady(2,,@aMsgTSS,lRestCall) .And. Len(aNotas) > 0 

	//Envio de Nfe e monitoramento
	aLista := Self:EnvioNfe(aNotas,cAlias,nOrd,@aMsg,,lRestCall,@lRet)
	If lRestCall
		FWFreeObj(aLista)
	Else
		For i := 1 To Len(aLista)
			If (nPos := aScan(aMsg, { |X| X[1] == aLista[i][2]} )) > 0
				If Empty(aMsg[nPos][2])
					aAdd(aMonitor,aLista[i])
				EndIf
			EndIf
		Next
		lRet := Self:SetMonitor(aMonitor,cAlias,nOrd,,cOrig,@aMsg) .And. lRet
	EndIf
Else
	lRet := .F.
	SmHelp(2, STR0039, aMsgTSS[1], aMsgTSS[2])
EndIf

Return lRet

/*/{Protheus.doc} SetMonitor
	Função responsavel pelo monitoramento, impressão de danfe e boleto

@param aListaMon, array, Vetor contendo as notas que serão processadas, no formado do TSS
@param cAlias, character, Alias
@param nOrd, numeric, Ordem de busca
@param lError, boolean, Indica se apresenta os erros
@param cOrig, character, Origem
@param aMsg, array, Armazena erros encontrados

@author Bruno Akyo Kubagawa
@since 21/02/2014
@version 1.0
/*/
Method SetMonitor(aListaMon,cAlias,nOrd,lError,cOrig,aMsg,lForce,lOk,lAuto) CLASS SmWSNFeTramite
Local lRestCall  := !Empty(SmRestContent())
Local i
Local nSX3SF2	 := TamSx3("F2_DOC")[1]
Local nMiliSeg   := 2000 // Disparo será de 2 em 2 segundos
Local aAprovTSS  := {}
Local aObjects   := {}
Local aPosObj    := {}
Local aInfo      := {}
Local aBoleto    := {}
Local aSize      
Local cSerie     := ""
Local cNota      := ""
Local cFatUni    := AllTrim(SuperGetMV("MV_FATUNI"))
Local oLogger    := Logger():New()
Local oTimer
Local oDlg
Local oBtn1
Local oBtn2
Local oBtn3
Local oBtn4
Local oBtn5
Local oBtn6
Local lImpErro   := .F.
Local lFecha     := .F.
Local lActive    := .T.
Local lPergunta  := .T.
Local lRet 		 := .T.
Local oListBox	 := Nil
Local cJson      := ""
Local nLen
Local cPref
Local cErro := ""
Local aErroSch

Default lOk        := .T.
Default aListaMon  := {}
Default cAlias     := "SF2"
Default cOrig      := "SM4M010"
Default nOrd       := 6
Default lError     := .T.
Default aMsg       := {}
Default lForce     := .F.
DEfault lRestCall  := .F.
Default lAuto      := .F.

cPref := AllTrim(Upper(SubStr(cAlias, 2, 2)))

aSize      := If(!lRestCall, MsAdvSize(), {})

	If cAlias == "SF2"
		SF2->(DbSetOrder(1))
		For i := 1 To Len(aListaMon)
			cSerie := SubStr(aListaMon[i][2],1,3)
			cNota := SubStr(aListaMon[i][2],4,Len(aListaMon[i][2]))
			If SF2->(MsSeek(xFilial("SF2")+PadR(SUBSTR(aListaMon[i][2],4,Len(aListaMon[i][2])),nSX3SF2)+SUBSTR(aListaMon[i][2],1,3)))
				aAdd(aAprovTSS,{SF2->(Recno()),cSerie,cNota})
				If !(SF2->F2_FIMP $ "S")
					lPergunta := .F.
				EndIf
			EndIf
		Next
	Else
		SF1->(DbSetOrder(1))
		For i := 1 To Len(aListaMon)
			cSerie := SubStr(aListaMon[i][2],1,3)
			cNota := SubStr(aListaMon[i][2],4,Len(aListaMon[i][2]))
			If SF1->(MsSeek(xFilial("SF1")+PadR(SUBSTR(aListaMon[i][2],4,Len(aListaMon[i][2])),nSX3SF2)+SUBSTR(aListaMon[i][2],1,3)))
				aAdd(aAprovTSS,{SF1->(Recno()),cSerie,cNota})
				If !(SF1->F1_FIMP $ "S")
					lPergunta := .F.
				EndIf
			EndIf
		Next
	EndIf
	If lPergunta
		lOk := .F.
	EndIf
	
	If (cFatUni == "1" .And. !lForce .And. !lPergunta) .And. !lRestCall
		Msginfo(STR0026 + CHR(13) + CHR(10) + STR0027) // "Acompanhe o status da(s) nota(s) pelo monitor para verificar a autorização da operação.
	EndIf
	
	//Validações de inconsistencias
	If lError 
		For i := 1 To Len(aMsg)
			If !Empty(aMsg[i][2])
				oLogger:Put(aMsg[i][1],aMsg[i][2])
				cErro += aMsg[i][2]
				lImpErro := .T.
			EndIf
		Next
		If lImpErro
			oLogger:Show()
			oLogger:Finalize()
		EndIf
	EndIf
	If (lForce .Or. !(cFatUni == "1")) 
		If !Empty(aListaMon)
			If !lRestCall
				AAdd( aObjects, { 100, 100, .T., .T. } )
				AAdd( aObjects, { 100, 015, .T., .F. } )
					
				aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
				aPosObj := MsObjSize( aInfo, aObjects )
													
				DEFINE MSDIALOG oDlg TITLE "SPED - NFe" From aSize[7],0 to aSize[6],aSize[5] OF oMainWnd PIXEL
						
					@ aPosObj[1,1],aPosObj[1,2] LISTBOX oListBox Fields HEADER "","NF","Ambiente","Modalidade","Protocolo","Recomendação","Tempo decorrido","Tempo SEF";  //"Ambiente"###"Modalidade"###"Protocolo"###"Recomendação"###"Tempo decorrido"###"Tempo SEF"
					SIZE aPosObj[1,4]-aPosObj[1,2],aPosObj[1,3]-aPosObj[1,1] PIXEL
					oListBox:SetArray( aListaMon )
					oListBox:bLine := { || { aListaMon[ oListBox:nAT,1 ],aListaMon[ oListBox:nAT,2 ],aListaMon[ oListBox:nAT,3 ],aListaMon[ oListBox:nAT,4 ],aListaMon[ oListBox:nAT,5 ],aListaMon[ oListBox:nAT,6 ],aListaMon[ oListBox:nAT,7 ]} }
					@ aPosObj[2,1],aPosObj[2,4]-040 BUTTON oBtn1 PROMPT "Ok"   			ACTION If(ChkRetorno(aListaMon),oDlg:End(),) OF oDlg PIXEL SIZE 035,011 
					@ aPosObj[2,1],aPosObj[2,4]-080 BUTTON oBtn2 PROMPT "Mensagens"		ACTION (If(!lPergunta,oTimer:DeActivate(),),Bt2NFeMnt(aListaMon[oListBox:nAT][09]),If(!lPergunta.And.lActive,oTimer:Activate(),)) OF oDlg PIXEL SIZE 035,011  //
					@ aPosObj[2,1],aPosObj[2,4]-120 BUTTON oBtn3 PROMPT "Rec.XML" 		ACTION (If(!lPergunta,oTimer:DeActivate(),),Self:GetXML(aListaMon[ oListBox:nAT,2 ]),If(!lPergunta.And.lActive,oTimer:Activate(),)) OF oDlg PIXEL SIZE 035,011 
					@ aPosObj[2,1],aPosObj[2,4]-160 BUTTON oBtn4 PROMPT "Refresh" 		ACTION (Refresh(.F.,@Self,@aAprovTSS,@aListaMon,cAlias,nOrd,@aMsg,@oListBox,@oTimer,@oDlg,@lActive)) OF oDlg PIXEL SIZE 035,011 
					@ aPosObj[2,1],aPosObj[2,4]-200 BUTTON oBtn5 PROMPT "Schema"  		ACTION (If(!lPergunta,oTimer:DeActivate(),),Self:GetXML(aListaMon[ oListBox:nAT,2 ],2),If(!lPergunta.And.lActive,oTimer:Activate(),)) OF oDlg PIXEL SIZE 035,011 
					@ aPosObj[2,1],aPosObj[2,4]-240 BUTTON oBtn6 PROMPT "Salvar Xml"	ACTION (Processa({|lEnd| If(!lPergunta,oTimer:DeActivate(),),Self:SaveXmlNf(aListaMon[1,2 ],aListaMon[Len(aListaMon),2]),If(!lPergunta.And.lActive,oTimer:Activate(),)})) OF oDlg PIXEL SIZE 035,011
					If !lPergunta
						oTimer := TTimer():New(nMiliSeg, {|| Refresh(.T.,@Self,@aAprovTSS,@aListaMon,cAlias,nOrd,@aMsg,@oListBox,@oTimer,@oDlg,@lActive)}, oDlg )
						oTimer:Activate()
					EndIf
				ACTIVATE MSDIALOG oDlg
			Else
				// Monta json de resposta
				Refresh(.F.,@Self,@aAprovTSS,@aListaMon,cAlias,nOrd,@aMsg,@oListBox,@oTimer,@oDlg,@lActive,lRestCall)
				If !lAuto .And. !IsInCallStack("SpedCanc")
					nLen := Len(aListaMon)	
					For i := 1 To nLen
						cSerie := SubStr(aListaMon[i][2],1,3)
						cNota := SubStr(aListaMon[i][2],4,Len(aListaMon[i][2]))
						(cAlias)->(DbSetOrder(1)) // F2_FILIAL, F2_DOC, F2_SERIE, F2_PESSOA, F2_TIPO
						(cAlias)->(MsSeek(xFilial(cAlias)+PadR(SUBSTR(aListaMon[i][2],4,Len(aListaMon[i][2])),nSX3SF2)+SUBSTR(aListaMon[i][2],1,3)))
						
						cStatus := If( Left(aListaMon[i][6], 3) $ "001|015|036|", "1",;
								   If( Left(aListaMon[i][6], 3) $ "003|004|009|025|016", "2", "3"))
						// Monta chave primaria no retorno do json		    
						cJson += '{"id":"' + Encode64(cNota+","+cSerie+","+(cAlias)->&(cPref+"_PESSOA")) +'",'
						cJson += '"type":1,'
						cJson += '"serie":'  + SmTrimJson(cSerie) + ','
						cJson += '"invoice":' + SmTrimJson(cNota) + ',' 
						cJson += '"environment":' + SmTrimJson(aListaMon[i][3]) + ',' 
						cJson += '"modality":' + SmTrimJson(aListaMon[i][4]) + ',' 
						cJson += '"protocol":'  + SmTrimJson(aListaMon[i][5]) + ',' 
						cJson += '"recomendation":' + SmTrimJson(aListaMon[i][6]) + ','
						cJson += '"messages":' + JsonMsgs(aListaMon[i][09]) + ','
						cJson += '"status":' + SmTrimJson(cStatus) + ','
						aErroSch := {}
						Self:GetXML(aListaMon[i,2],2,aErroSch,.F.)
						cJson += '"schema": ' + SmTrimJson(If(!Empty(aErroSch) .And. Len(aErroSch[1])>=2, aErroSch[1,2], "")) + '}' 
						If i < nLen
							cJson += ","
						Endif
					Next
					SmRESTResponse(cJson, .F.)
				Endif	
			Endif
		EndIf
	EndIf

	//Imprimi a DANFE
	If !lRestCall .And. lOk .And. !Empty(aListaMon) .And. (lOk := ChkRetorno(aListaMon, .F., .T.)) .And. (cFatUni == "3" .Or. cFatUni == "4") .And. (lOk := MsgYesno(STR0022)) // "Deseja emitir o DANFE?"
		NfeUtilDanfe(aListaMon,Self:cIdEnt,cAlias,nOrd,@aBoleto)
	EndIf
  
  	//Imprimi o Boleto
  	If !lRestCall .And. cAlias == "SF2" .And. lOk .And. cFatUni == "4" .And. !Empty(aBoleto)
		NfeUtilBole(.F.,aBoleto,cAlias,nOrd,cOrig) 		
  	EndIf
	FWFreeObj(aListaMon)

Return lRet

Static Function Refresh(lPerg,oSmNfe,aAprovTSS,aListaMon,cAlias,nOrd,aMsg,oListBox,oTimer,oDlg,lActive,lRestCall)
Local aRetorno

Default lRestCall := .F.

FAtuNotas(aRetorno := oSmNfe:EnvioNfe(aAprovTSS,cAlias,nOrd,@aMsg,.F.,lRestCall) )
If Len(aRetorno) > 0
	aListaMon := aRetorno
EndIf
If !lRestCall
	oListBox:nAt := 1
	oListBox:Refresh()
Endif	
If ChkRetorno(aListaMon,.F.,,lRestCall)
	If lPerg
		oTimer:DeActivate()
		If lActive
			lActive := .F.
			If MsgYesno(STR0025)
				oDlg:End()
			EndIf
		EndIf
	EndIf
EndIf
 
Return 

/*/{Protheus.doc} NfeUtilDanfe
	Função responsavel pela impressão de danfe 

@param aListaMon, array, Vetor contendo as notas que serão processadas, no formato do TSS
@param cAlias, character, Alias
@param nOrd, numeric, Ordem de busca
@param lError, boolean, Indica se apresenta os erros
@param cOrig, character, Origem
@param aMsg, array, Armazena erros encontrados

@author Bruno Akyo Kubagawa
@since 21/02/2014
@version 1.0
/*/
Function NfeUtilDanfe(aListaMon,cIdEnt,cAlias,nOrd,aBoleto)
Local cSerie     := ""
Local cNota      := ""
Local cNota1     := ""
Local aDocs      := {}
Local aDanfe     := {}
Local i
Local nTipo      := 0 
Local nSX3SF2	 := TamSx3("F2_DOC")[1]
Default aListaMon  := {}
Default cAlias     := "SF2"
Default nOrd       := 6
Default aBoleto    := {}

If cAlias == "SF2"
	nTipo := 2
Else
	nTipo := 1
EndIf

(cAlias)->(DbSetOrder(1))
For i := 1 To Len(aListaMon)
	If "001 -" $ AllTrim(aListaMon[i][6]) 
		cSerie := SubStr(aListaMon[i][2],1,3)
		cNota := SubStr(aListaMon[i][2],4,Len(aListaMon[i][2]))
		If (cAlias)->(MsSeek(xFilial(cAlias)+PadR(SUBSTR(aListaMon[i][2],4,Len(aListaMon[i][2])),nSX3SF2)+SUBSTR(aListaMon[i][2],1,3)))
			aAdd(aDocs,{(cAlias)->(Recno()),cSerie,cNota})
		EndIf
	EndIf
Next
aDanfe   := PrepNotas(aDocs,cAlias,nOrd)
For i := 1 To Len(aDanfe)
	cSerie := aDanfe[i][1]
	cNota := aDanfe[i][2]
	cNota1 := aDanfe[i][3]
	U_PrtNfeSef(cIdEnt,cSerie,cNota, cNota1,nTipo,,,@aBoleto)
Next

Return 

/*/{Protheus.doc} NfeUtilBole
	Função responsavel pela impressao do boleto

@param lPerg, boolean, Indica se apresenta a pergunta do caminho do boleto
@param aDocs, array, Vetor contendo as notas que serão processadas, no formato do TSS // {{SF2->(Recno()),SF2->F2_SERIE,SF2->F2_DOC},.....}
@param cAlias, character, Alias
@param nOrd, numeric, Ordem de busca
@param cOrig, character, Origem
@param aMsg, array, Armazena erros encontrados
@param cSerie, character, Serie
@param cNotaIni, character, Nota inicio do intervalo
@param cNotaFim, character, Nota fim do intervalo

@author Bruno Akyo Kubagawa
@since 21/02/2014
@version 1.0
/*/
Function NfeUtilBole(lPerg,aDocs,cAlias,nOrd,cOrig,cSerie,cNotaIni,cNotaFim) 	
Local aBanco     := BoletoGBco()
Local cArquivo   := ""
Local cSer       := ""
Local cNota      := ""
Local cNota1     := ""
Local cNum       := ""
Local i, j
Local aDanfe     := {}
Local aTitulos   := {}
Local aTit       := {}
Local lOk        := .T.
Local cPes       := ""
Local cFilOri    := cFilAnt
Default lPerg := .T.

SX1ImpBol()

If ValType(aDocs) == "A"
	For i := 1 To Len(aDocs)
		SF2->(DbGoTo(aDocs[i][1]))
		cSer := SF2->F2_SERIE
		cNum := SF2->F2_DOC
		cPes := SF2->F2_PESSOA
		aTit := SmTitUtGet("SE1",cNum,,,cPes,cSer)
		If !Empty(aTit)
			aAdd(aTitulos,aTit)
		EndIf
	Next
	aDanfe   := PrepNotas(aDocs,cAlias,nOrd)
Else
	aTit := SmTitUtGet("SE1",cNotaIni,,,,cSerie)
	If !Empty(aTit)
		aAdd(aTitulos,aTit)
	EndIf
	aDanfe   := {{cSerie,cNotaIni,cNotaFim}}
EndIf

If Len(aDanfe) > 0 .And. !Empty(aTitulos)
	If Len(aBanco) == 0  
		MsgInfo(STR0032  + CHR(13) + CHR(10) +; //"Defina um banco padrão para o sistema."
				STR0033  + CHR(13) + CHR(10) +; //"Acesse Cadastros \ Basico \ Banco."
				STR0034  + CHR(13) + CHR(10) +; //"Preencha os campos:"
	 			STR0035  + CHR(13) + CHR(10) +; //" - Define se o banco será padrão do sistema "
	  			STR0036) //" - Arquivo de Layout do boleto")
		lOk := .F.
	EndIf
	If lOk .And. MsgYesno(STR0021) // "Deseja emitir o(s) boleto(s)?"
		SA6->(DbGoTo(aBanco[1]))
		cArquivo := Alltrim(Upper(SA6->A6_LAYOUT)) 
		If Empty(cArquivo) .And. lPerg
			cArquivo := GetArqXML()		
		Endif
		If !Empty(cArquivo := BoletoXML(cArquivo)) 
			For i := 1 To Len(aTitulos)
				For j := 1 To Len(aTitulos[i])
					SE1->(DbGoTo(aTitulos[i][j]))
					If Empty(SE1->E1_NUMBCO) .And. SE1->(RecLock("SE1",.F.))
						SE1->E1_BANCO := SA6->A6_BANCO
						SE1->E1_AGENCIA := SA6->A6_AGENCIA
						SE1->E1_CONTA := SA6->A6_CONTA		
						SE1->E1_CNAB := '1'
						SE1->E1_SEUNUM := SE1->(E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+E1_SERIE)
						SE1->E1_NUMBCO := M010NumBco(SE1->E1_BANCO + SE1->E1_AGENCIA + SE1->E1_CONTA)
						SE1->E1_SITUACA := SA6->A6_SITUACA
						SE1->E1_INSTR1 := SA6->A6_INSTR1
						SE1->E1_INSTR2 := SA6->A6_INSTR2
						SE1->E1_LOCIMP := SA6->A6_LOCIMP
						SE1->E1_CART := SA6->A6_CART
						SE1->E1_ESPEC := SA6->A6_ESPEC
						SE1->E1_VLRABAT := SA6->A6_VLRABAT
						SE1->E1_VLRIOF := SA6->A6_VLRIOF
						SE1->E1_INSTDES := SA6->A6_INSTDES
						SE1->E1_VLRDESC := SA6->A6_VLRDESC
						SE1->E1_DTADESC := SA6->A6_DTADESC
						SE1->E1_TPJUROS := SA6->A6_TPJUROS
						SE1->E1_TXJUROS := SA6->A6_TXJUROS
						SE1->E1_DJUROS := SA6->A6_DJUROS
						SE1->E1_TXMULTA := SA6->A6_TXMULTA
						SE1->E1_DMULTA := SA6->A6_DMULTA
						SE1->E1_BAIXA := SA6->A6_BAIXA
						SE1->E1_DBAIXA := SA6->A6_DBAIXA
						SE1->E1_PROST := SA6->A6_PROST
						SE1->E1_DPROST := SA6->A6_DPROST
						SE1->(MsUnLock())
						
						NextNumBco(SE1->E1_BANCO + SE1->E1_AGENCIA + SE1->E1_CONTA)
					EndIf
				Next
			Next
			For i := 1 To Len(aDanfe)
				cSer := aDanfe[i][1]
				cNota := aDanfe[i][2]
				cNota1 := aDanfe[i][3]
				cFilOri := cFilAnt
				SmPrtBol(,,cOrig,,cArquivo,cNota,cNota1,cSer,cSer,,,,,,,,cFilOri)
			Next 
		EndIf
	EndIf
EndIf	

Return

/*/{Protheus.doc} ChkRetorno
	Função responsavel pela verificação do retorno do monitoramento

@param aMonitor, array, Vetor contendo as notas que serão processadas, no formato do TSS
@param lMsg, boolean, Determina se uma pergunta será exibida ao usuário apra saber se pode fechar a tela
@param lAllOk, boolean, Só retorna .T. se todas as notas forem aceitas

@author Bruno Akyo Kubagawa
@since 21/02/2014
@version 1.0
/*/
Static Function ChkRetorno(aMonitor, lMsg, lAllOk, lRestCall)
Local lRet       := .T.
Local lRetorno   := .F.
Local lDanfe     := .F.
Local i

Default lMsg       := .T.
Default lAllOk     := .F.
Default lRestCall  := .F.

For i := 1 To Len(aMonitor)
	If lAllOk .And. Left(aMonitor[i][6], 3) == "001"
		lDanfe := .T.
	ElseIf Left(aMonitor[i][6], 3)$"002|003|004|009|025|016"
		lRetorno := .T.
	EndIf
Next

If lRetorno 
	If lMsg
		lRet := MsgYesNo(STR0023 + CHR(13) + CHR(10) + ; //"Existem documentos que não receberam o retorno do Sefaz." + CHR(13) + CHR(10) + ;
				 STR0024)// "Deseja realmente sair?"
	Else
		lRet := lRestCall
	EndIF
EndIf

If lAllOk
	lRet := lRet .And. lDanfe
EndIf

Return lRet

/*/{Protheus.doc} EnvioNfe
	Função responsavel pelo envio na Nfe

@param aNotas, array, Vetor contendo as notas que serão processadas // {{SF2->(Recno()),SF2->F2_SERIE,SF2->F2_DOC},.....}
@param cAlias, character, Alias
@param nOrd, numeric, Ordem de busca
@param aMsg, array, Armazena erros encontrados
@param lEnvio, boolean, Indica se realiza o envio ou nao

@author Bruno Akyo Kubagawa
@since 21/02/2014
@version 1.0
/*/
Method EnvioNfe(aNotas,cAlias,nOrd,aMsg,lEnvio,lRestCall,lRet) CLASS SmWSNFeTramite
Local aRemessa   := PrepNotas(aNotas,cAlias,nOrd)
Local i,j
Local lOk        := .T.
Local cFatUni    := AllTrim(SuperGetMV("MV_FATUNI"))
Local cSerie     := ""
Local cNotaIni   := ""
Local cNotaFim   := ""
Local aRet       := {}
Local aLista     := {}
Local nJaEnviado
Local nLimite

Default lEnvio     := .T.
DEfault lRestCall  := .F.

For i := 1 To Len(aRemessa)
	If lEnvio
		Processa({|| lOk := Self:Remessa(aRemessa[i][4],,@aMsg,lRestCall, @nJaEnviado, @nLimite)})
		If lRestCall
			If !Empty(aMsg)
				SMTHROW TYPE "INVALIDREQUEST" ERROR aMsg[1, 2]
			Else
				SmRestResponse('{' ;
							+	'"message":"Nota enviada com sucesso. Cheque o monitor para verificar o status do trâmite"' ;
							+	',"monthLimit":' + cValToChar(NVL(nLimite, 0)) ;
							+	',"monthSent":' + cValToChar(NVL(nJaenviado, 0)) ;
							+	'}') 
			EndIf
		EndIf
	EndIf

	If !lEnvio .Or. !lRestCall
		cSerie := aRemessa[i][1]
		cNotaIni := aRemessa[i][2]
		cNotaFim := aRemessa[i][3]
		aLista := Self:Monitor(cSerie,cNotaIni,cNotaFim)
		For j := 1 To Len(aLista)
			Self:GetXML(aLista[j][2],2,@aMsg,.F.)
			aAdd(aRet,aLista[j])
		Next
	Endif
Next

// lRet enviada por referência, para atualizar o retorno da função chamadora, uma vez que o retorno atual já é uma matriz
lRet := lOk

Return aRet

/*/{Protheus.doc} GetArqXML
	Função responsavel pelo seleção do arquivo de boleto

@author Bruno Akyo Kubagawa
@since 21/02/2014
@version 1.0
/*/
Static Function GetArqXML()
Local cRet       := ""


	cRet := cGetFile("*.XML|*.XML",OemToAnsi("Abrir Arquivo..."),,GetSOPath("SERVIDOR\XML_BOLETO\"),.T.,GETF_NOCHANGEDIR,.T.)

Return cRet

/*/{Protheus.doc} PrepNotas
	Função responsavel pelo tratamento de intervalo de notas

@param aNotas, array, Vetor contendo as notas que serão processadas // {{SF2->(Recno()),SF2->F2_SERIE,SF2->F2_DOC},.....}
@param cAlias, character, Alias
@param nOrd, numeric, Ordem de busca

@author Bruno Akyo Kubagawa
@since 21/02/2014
@version 1.0
/*/
Static Function PrepNotas(aNotas,cAlias,nOrd)
Local aRet       := {}
Local aIntNotas  := {}
Local aAux       := {}
Local aSeries    := {}
Local cSerie     := ""
Local cNotaIni   := ""
Local cNotaFim   := ""
Local cPref      := ""
Local cNota      := ""
Local nPos       := 0
Local nRecno     := 0
Local i
Default nOrd       := 6
Default aNotas     := {}
Default cAlias     := "SF2"

If !Empty(aNotas)
	cPref := AllTrim(Upper(SubStr(cAlias, 2, 2)))
	aSort(aNotas,,, { |x, y| x[2]+x[3] < y[2]+y[3]})
	For i := 1 To Len(aNotas)
		nRecno := aNotas[i][1]
		cSerie := aNotas[i][2]
		cNota := aNotas[i][3]
		If (nPos := aScan(aSeries, { |X| X[1] == cSerie})) == 0
			aSeries := {{cSerie,cNota,cNota,{{cAlias,nRecno}}}}
		Else
			If ((Val(aSeries[nPos][2])+1) == Val(cNota)) .Or. ((Val(aSeries[nPos][3])+1) == Val(cNota))
				aSeries[nPos][3] := cNota
				aAdd(aSeries[nPos][4],{cAlias,nRecno})
			Else
				aAdd(aAux,aSeries[nPos])
				aSeries := {{cSerie,cNota,cNota,{{cAlias,nRecno}}}}
			EndIf
		EndIf
	
		If i == Len(aNotas)
			aAdd(aAux,aSeries[Len(aSeries)])
		EndIf
	Next
	aRet := aAux
EndIf

Return aRet

/*/{Protheus.doc} GetXML
	Função responsavel busca o XML da nota

@param cIdNFe, character, Id da NOTA
@param nTipo, numeric, Mostra em TXT
@param aMsg, array, Armazenar os erros
@param lExibe, boolean, Exibe mensagem

@author Bruno Akyo Kubagawa
@since 21/02/2014
@version 1.0
/*/
Method GetXML(cIdNFe,nTipo,aMsg,lExibe) Class SmWSNFeTramite
Local cXML     := ""
Local lRet     := .T.
//Local nPos
Local cErro := ""
Default nTipo  := 1
Default aMsg   := {}   
Default lExibe := .T.

PrepWS(self:oWS, self:cURL, self:cIdEnt, "/NFeSBRA.apw")
Self:oWS:oWSNFEID          := NFESBRA_NFES2():New()
Self:oWS:oWSNFEID:oWSNotas := NFESBRA_ARRAYOFNFESID2():New()
aAdd(Self:oWS:oWSNFEID:oWSNotas:oWSNFESID2,NFESBRA_NFESID2():New())
Atail(Self:oWS:oWSNFEID:oWSNotas:oWSNFESID2):cID := cIdNfe
Self:oWS:nDIASPARAEXCLUSAO := 0
			
If Self:oWS:RETORNANOTAS()
	If Len(Self:oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3) > 0
		If nTipo == 1
			Do Case
				Case Self:oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFECANCELADA <> Nil
					Aviso("SPED",Self:oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFECANCELADA:cXML,{"Ok"},3)
					FMostraTxt("SPED",Self:oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFECANCELADA:cXML)
				OtherWise
					Aviso("SPED",Self:oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFE:cXML,{"Ok"},3)	  
					FMostraTxt("SPED",Self:oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFE:cXML)
			EndCase
		Else
			cXML := AllTrim(Self:oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFE:cXML)
			If "<NFE" $ Upper(cXML)
				If lExibe
					Aviso("SPED",@cXML,{"Ok"},3,/*cCaption2*/,/*nRotAutDefault*/,/*cBitmap*/,.T.)
				EndIf	
				PrepWS(self:oWS, self:cURL, self:cIdEnt, "/NFeSBRA.apw")
				Self:oWs:oWsNFe:oWSNOTAS:=  NFeSBRA_ARRAYOFNFeS():New()
				aadd(Self:oWs:oWsNFe:oWSNOTAS:oWSNFeS,NFeSBRA_NFeS():New())
				Self:oWs:oWsNFe:oWSNOTAS:oWsNFes[1]:cID := cIdNfe
				Self:oWs:oWsNFe:oWSNOTAS:oWsNFes[1]:cXML:= EncodeUtf8(cXML)
				If lExibe
					If Self:oWS:Schema()
						If Empty(Self:oWS:oWSSCHEMARESULT:oWSNFES4[1]:cMENSAGEM)
							Aviso("SPED"," ",{"Ok"})
						Else
							Aviso("SPED",IIF(Empty(Self:oWS:oWSSCHEMARESULT:oWSNFES4[1]:cMENSAGEM)," ",Self:oWS:oWSSCHEMARESULT:oWSNFES4[1]:cMENSAGEM),{"Ok"},3)
						EndIf
					Else
						Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)
					EndIf
				Else
					If Self:oWS:Schema()
						If !Empty(Self:oWS:oWSSCHEMARESULT:oWSNFES4[1]:cMENSAGEM)
							cErro := Self:oWS:oWSSCHEMARESULT:oWSNFES4[1]:cMENSAGEM
						EndIf
					Else
						If Empty(GetWscError(3))
							cErro := GetWscError(1)
						Else
							cErro := GetWscError(3)
						EndIf					
					EndIf
					
					//If (nPos := aScan(aMsg,{ |X| X[1] == cIdNfe})) == 0
					//	aAdd(aMsg,{cIdNfe,{cErro}})
					//Else
					//	aAdd(aMsg[nPos][2],cErro)
					//EndIf
					aAdd(aMsg,{cIdNfe,cErro})
				EndIf
			EndIf
		EndIf
	EndIf
Else
	If lExibe
		Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)
	Else
		If Empty(GetWscError(3))
			cErro := GetWscError(1)
		Else
			cErro := GetWscError(3)
		EndIf					

		aAdd(aMsg,{cIdNfe,cErro})
	EndIf
EndIf

Return lRet

/*/{Protheus.doc} RetXML
	Retorna XML em formato de string.

@param cIdNFe, character, Id da NOTA

@author paulo.barbosa
@since 07/04/2014
@version 1.0
/*/
Method RetXML(cIdNFe) Class SmWSNFeTramite
Local cXML   := ""

PrepWS(self:oWS, self:cURL, self:cIdEnt, "/NFeSBRA.apw")
Self:oWS:oWSNFEID          := NFESBRA_NFES2():New()
Self:oWS:oWSNFEID:oWSNotas := NFESBRA_ARRAYOFNFESID2():New()
aAdd(Self:oWS:oWSNFEID:oWSNotas:oWSNFESID2,NFESBRA_NFESID2():New())
Atail(Self:oWS:oWSNFEID:oWSNotas:oWSNFESID2):cID := cIdNfe
Self:oWS:nDIASPARAEXCLUSAO := 0

If Self:oWS:RETORNANOTAS()
	If Len(Self:oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3) > 0
		cXML := Self:oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFE:cXML
	EndIf
EndIf

Return cXML

/*/{Protheus.doc} SaveXMLNf
	Função responsavel busca o XML da nota

@param cNotaIni, character, Nota inicio do intervalo
@param cNotaFim, character, Nota fim do intervalo
@param cSerie, character, Serie

@author Bruno Akyo Kubagawa
@since 21/02/2014
@version 1.0
/*/
Method SaveXMLNf(cNotaIni,cNotaFim,cSerie) Class SmWSNFeTramite

Local aAreaOld := GetArea()
Local cIdEnt := ""         
Local aNotas := {}
Local cURL	 := PadR(SuperGetMV("MV_SPEDURL"),250)
Local oWS  
Local nArqXml:= 0
Local nXi 	 := 1
Local cDirEnv := "\XML_NFe\Enviadas\"
Local cDirCanc:= "\XML_NFe\Canceladas\"

Default cNotaIni := "000000"
Default cNotaFim := "999999"
Default cSerie := ""
   
If Empty(cUrl)
	cUrl := PadR("http://localhost:8080/",250)
EndIf           

MakeDir2(cDirEnv)
MakeDir2(cDirCanc)

If Self:oCfg:IsReady()() 
	cIdEnt := Self:cIdEnt

	aNotas := Self:Monitor(cSerie,cNotaIni,cNotaFim) 
	ProcRegua(Len(aNotas))
	For nXi := 1 To Len(aNotas)
		IncProc("Baixando arquivos: "+aNotas[nXi][2]) 
		oWS:= WSNFeSBRA():New()
		oWS:cUSERTOKEN        := "TOTVS"
		oWS:cID_ENT           := cIdEnt
		oWS:oWSNFEID          := NFESBRA_NFES2():New()
		oWS:oWSNFEID:oWSNotas := NFESBRA_ARRAYOFNFESID2():New()
		aadd(oWS:oWSNFEID:oWSNotas:oWSNFESID2,NFESBRA_NFESID2():New())
		Atail(oWS:oWSNFEID:oWSNotas:oWSNFESID2):cID := aNotas[nXi][2]//Nota
		oWS:nDIASPARAEXCLUSAO := 0
		//oWS:NdANFE:= 1
		oWS:_URL          := AllTrim(cURL)+"/NFeSBRA.apw"			
		If oWS:RETORNANOTAS()
			If oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFECANCELADA <> Nil
				nArqXml := FCreate(cDirCanc+AllTrim(aNotas[nXi][2])+".xml")
				FWrite(nArqXml,oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFECANCELADA:cXML)
				FClose(nArqXml)       
	          
			Else               
				nArqXml := FCreate(cDirEnv+AllTrim(aNotas[nXi][2])+".xml")
				FWrite(nArqXml,oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFE:cXML)
				FClose(nArqXml)        
	          
			EndIf
		EndIf  
	Next
EndIf		
RestArea(aAreaOld)

Return Nil

/*/{Protheus.doc} Monitor
	Função responsavel busca as notas no Monitoramento

@param cSerie, character, Serie
@param cIdInicial, character, Nota inicio do intervalo
@param cIdFinal, character, Nota fim do intervalo
@param nModelo, character, Determina se busca por faixa ou por tempo

@author Bruno Akyo Kubagawa
@since 21/02/2014
@version 1.0
/*/
METHOD Monitor(cSerie,cIdInicial,cIdFinal,nModelo) CLASS SmWSNFeTramite
Local aListBox   := {}
Local aMsg       := {}
Local aXML	 	 := {}
Local nX         := 0
Local nY         := 0
Local nSX3SF2	 := TamSx3("F2_DOC")[1]
Local lOk        := .T.
Local oOk        := LoadBitMap(GetResources(), "ENABLE")
Local oNo        := LoadBitMap(GetResources(), "DISABLE")
Local oRetorno
Local cCodRetNFE := ""
Local nRecibSefs := 0
Local cMsg       := ""
Local lCancFora  := .F.
Local lDeneg
Local _cNF		:= ""
Local _cSerie	:= ""
Local cModalidade	:= ""

Private oXml

Default nModelo    := 1
Default cIdFinal   := cIdInicial

PrepWS(self:oWS, self:cURL, self:cIdEnt, "/NFeSBRA.apw")
If nModelo == 1
	Self:oWS:cIdInicial    := cSerie+cIdInicial
	Self:oWS:cIdFinal      := cSerie+cIdFinal
	lOk := Self:oWS:MONITORFAIXA()
	oRetorno := Self:oWS:oWsMonitorFaixaResult // oWS:oWsMonitorFaixaResult:owsmonitornfe:owsmonitornfe[4]:owserro:owslotenfe:owslotenfe[1]:cmsgretnfe
Else
	Self:oWS:nIntervalo := Max(cSerie,60)
	lOk := Self:oWS:MONITORTEMPO()
	oRetorno := Self:oWS:oWsMonitorTempoResult
EndIf

If lOk
	For nX := 1 To Len(oRetorno:oWSMONITORNFE)
		lCancFora  := .F.
		aMsg := {}
		oXml := oRetorno:oWSMONITORNFE[nX]
		If Type("oXml:OWSERRO:OWSLOTENFE")<>"U"
			nLastRet := Len(oXml:OWSERRO:OWSLOTENFE)
			For nY := 1 To Len(	oXml:OWSERRO:OWSLOTENFE)
				If oXml:OWSERRO:OWSLOTENFE[nY]:NLOTE<>0
					aadd(aMsg,{oXml:OWSERRO:OWSLOTENFE[nY]:NLOTE,oXml:OWSERRO:OWSLOTENFE[nY]:DDATALOTE,oXml:OWSERRO:OWSLOTENFE[nY]:CHORALOTE,;
						oXml:OWSERRO:OWSLOTENFE[nY]:NRECIBOSEFAZ,;
						oXml:OWSERRO:OWSLOTENFE[nY]:CCODENVLOTE,PadR(oXml:OWSERRO:OWSLOTENFE[nY]:CMSGENVLOTE,50),;
						oXml:OWSERRO:OWSLOTENFE[nY]:CCODRETRECIBO,PadR(oXml:OWSERRO:OWSLOTENFE[nY]:CMSGRETRECIBO,50),;
						oXml:OWSERRO:OWSLOTENFE[nY]:CCODRETNFE,PadR(oXml:OWSERRO:OWSLOTENFE[nY]:CMSGRETNFE,50)})
				EndIf
			Next nY
		EndIf
		cCodRetNFE := oXml:OWSERRO:OWSLOTENFE[1]:CCODRETNFE   // Informa o botão escolhido.
		nRecibSefs := oXml:OWSERRO:OWSLOTENFE[1]:NRECIBOSEFAZ // Recibo de nota enviada anteriormente.

		// NOTA DE SAIDA - Adequação NT 006/2011 Gravação da data e hora de autorização de uso da NFE   
		dbSelectArea("SF2")
		dbSetOrder(1)
		If SF2->(MsSeek(xFilial("SF2")+PadR(SUBSTR(oXml:Cid,4,Len(oXml:Cid)),nSX3SF2)+SUBSTR(oXml:Cid,1,3),.T.)) // .And. nLastXml > 0 .And. !Empty(aXml)
		 	//Obtem o XML da NF
		 	aXML := PegaXML("SF2",Self,@cModalidade)
		 	
			If (SF2->(FieldPos("F2_HAUTNFE")) <> 0 .And. SF2->(FieldPos("F2_DAUTNFE")) <> 0) .And. (Empty(SF2->F2_HAUTNFE) .Or. Empty(SF2->F2_DAUTNFE) .Or. (SF2->(FieldPos("F2_CHVNFE"))>0 .Or. Empty(SF2->F2_CHVNFE)))
				RecLock("SF2")
				SF2->F2_HAUTNFE := IIF(!Empty(aXML[1][6]),SUBSTR(aXML[1][6],1,5),"")      //Grava a hora de autorização da nota
				SF2->F2_DAUTNFE	:= IIF(!Empty(aXML[1][7]),aXML[1][7],SToD("  /  /    "))  //Grava a data de autorização da nota
				
				If !Empty(oXml:OWSERRO:OWSLOTENFE[nLastRet]:CCODRETNFE)
					If !oXml:OWSERRO:OWSLOTENFE[nLastRet]:CCODRETNFE $ "100,101,102,124,155," + RetCodDene() //Se o retorno for uma rejeição, grava o F2_FIMP como N e a legenda fica como Não Autorizada(preto) (124 = Autorização DPEC)
						SF2->F2_FIMP := "N"
					ElseIf oXml:OWSERRO:OWSLOTENFE[nLastRet]:CCODRETNFE $ RetCodDene() 	// Atualizar a Leganda para Nf-e denegada
						SF2->F2_FIMP := "D"
					ElseIf oXml:OWSERRO:OWSLOTENFE[nLastRet]:CCODRETNFE $ "155"
						lCancFora := .T.
						SF2->F2_FIMP := "C" 
					EndIf
				EndIf
				MsUnlock() 
			EndIf
			lDeneg := oXml:OWSERRO:OWSLOTENFE[nLastRet]:CCODRETNFE $ RetCodDene()
			If !Empty(aXML) .And. !Empty(aXML[1][2]) .And. ( !Empty(aXML[1][1]) .OR. lDeneg )// Inserida verificação do protocolo , antes de gravar a Chave. Para nota denegada deve gravar a chave
				RecLock("SF2")
				SF2->F2_CHVNFE  := SubStr(NfeIdSPED(aXML[1][2],"Id"),4)
				MsUnlock()
				If !lDeneg
					SndRestNfe(SUBSTR(oXml:Cid, 1, 3), SUBSTR(oXml:Cid, 4, 9), "SF2")
				EndIf
			EndIf
		//Tratamento para buscar Nota de Entrada apenas quando não for encontrada nota de Saída, evitando buscas desnecessárias
		Else
			// NOTA DE ENTRADA - Adequação NT 006/2011 Gravação da data e hora de autorização de uso da NFE                
			dbSelectArea("SF1")
			dbSetOrder(1)
			If SF1->(MsSeek(xFilial("SF1")+PadR(SUBSTR(oXml:Cid,4,Len(oXml:Cid)),nSX3SF2)+SUBSTR(oXml:Cid,1,3),.T.)) //.And. nLastXml > 0 .And. !Empty(aXml)
				
				_cNF := SF1->F1_DOC
				_cSerie := SF1->F1_SERIE
				
				//Pula Notas Fiscais de Fornecedor que nao sejam "Formulário Próprio"
				While !Eof() .And. SF1->F1_DOC == _cNF .And. SF1->F1_SERIE == _cSerie .And. SF1->F1_FORMUL != "1" //Série e número for o mesmo e F1_FORMUL != '1'
					SF1->(dbSkip())
				EndDo
				If !Eof() .And. SF1->F1_DOC == _cNF .And. SF1->F1_SERIE == _cSerie .And. SF1->F1_FORMUL == "1" //Série e número for o mesmo e F1_FORMUL == '1'
					//Obtem o XML da NF
					aXML := PegaXML("SF1",Self,@cModalidade)

					If (SF1->(FieldPos("F1_HAUTNFE")) <> 0 .And. SF1->(FieldPos("F1_DAUTNFE")) <> 0) .And. (Empty(SF1->F1_HAUTNFE) .Or. Empty(SF1->F1_DAUTNFE) .Or. (SF1->(FieldPos("F1_CHVNFE")) > 0 .Or. Empty(SF1->F1_CHVNFE))) .and. len(axml) > 0
						RecLock("SF1")
						SF1->F1_HAUTNFE := IIF(!Empty(aXML[1][6]),SUBSTR(aXML[1][6],1,5),"")      //Grava a hora de autorização da nota
						SF1->F1_DAUTNFE	:= IIF(!Empty(aXML[1][7]),aXML[1][7],SToD("  /  /    "))  //Grava a data de autorização da nota
						
						If !Empty(aXML) .And.!Empty(aXML[1][2]).And. !Empty(aXML[1][1]) // Inserida verificação do protocolo, antes de gravar a Chave.
							If (SF1->F1_FORMUL == "1") // So grava a a chave da nota se for formulerio prorpio igual a SIM
								SF1->F1_CHVNFE  := SubStr(NfeIdSPED(aXML[1][2],"Id"),4)
							EndIF
						EndIf
						
						If !Empty(oXml:OWSERRO:OWSLOTENFE[nLastRet]:CCODRETNFE)
							If !oXml:OWSERRO:OWSLOTENFE[nLastRet]:CCODRETNFE $ "100,101,102,124,155,"  + RetCodDene() //Se o retorno for uma rejeição, grava o F2_FIMP como N e a legenda fica como Não Autorizada(preto) (124 = Autorização DPEC)
								SF1->F1_FIMP := "N"
							ElseIf oXml:OWSERRO:OWSLOTENFE[nLastRet]:CCODRETNFE $ RetCodDene() // Atualizar a Leganda para Nf-e denegada
								SF1->F1_FIMP := "D"
							ElseIf oXml:OWSERRO:OWSLOTENFE[nLastRet]:CCODRETNFE $ "101,155"
								lCancFora := .T.
								SF1->F1_FIMP := "C"
							EndIf
						EndIf
						
						MsUnlock()
					EndIf
				Else
					Conout("Monitor NFe - Erro ao consultar nota de entrada!")
				EndIf
			EndIf	
		EndIf
		
		cMsg := PadR(Iif(cCodRetNFE=="102" .And. nRecibSefs==0, oXml:OWSERRO:OWSLOTENFE[1]:CMSGRETNFE, oXml:cRECOMENDACAO),250) //Caso a opção seja Inutilização e a nota não foi transmitida anteriormente informe a mensagem: "Inutilizacao de numero homologado"
		aadd(aListBox,{ IIf(!lCancFora .And. (Empty(oXml:cPROTOCOLO) .Or. Left(cMsg, 3) $ "025|026|016"),oNo,oOk),;
			oXml:cID,;
			IIf(oXml:nAMBIENTE==1,"Produção","Homologação"),;
			IIf(oXml:nMODALIDADE==1,"Normal","Contingência"),;
			oXml:cPROTOCOLO,;
			cMsg, ;
			oXml:cTEMPODEESPERA,;
			oXml:nTEMPOMEDIOSEF,;
			aMsg})
    	
	Next nX
	If Empty(aListBox)
		cMsg += "Não há dados."
	EndIf
Else
	cMsg += If(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))
EndIf

Return aListBox

/*/{Protheus} PrepWS
	Função para preparação de um WS para comunicação com o TSS
@author thiago.santos
@since 20/09/2013
@version 1.0

@param oWS, object, Instância do WS
@param cURL, character, URL do TSS
@param cIdEnt, character, ID da entidade
@param cWS, character, Nome do webservice

/*/
Static Function PrepWS(oWS, cURL, cIdEnt, cWS)

oWS:cUSERTOKEN := "TOTVS"
oWS:cID_ENT    := cIdEnt
oWS:_URL       := AllTrim(cURL)+cWS

Return

/*/{Protheus} CancInut
	Função para cancelamento e inutilização de NFe
@author thiago.santos
@since 20/09/2013
@version 1.0

@param self, object, instância do WS
@param aNotas, array, array com as notas a enviar. Formato {ID DA NOTA, CÓDIGO DO XML DA NOTA}
@param bProc, codeblock, Bloco de código a executar para cada cancelamento/inutilização bem sucedido

/*/
Static Function CancInut(self, aNotas, bProc,lRestCall)
Local lRet       := .T.
Local nI
Default bProc := {|aNota| }

Default lRestCall := .F.

PrepWS(self:oWS, self:cURL, self:cIdEnt, "/NFeSBRA.apw")

For nI := 1 To Len(aNotas)
	self:oWs:oWsNFe:oWSNOTAS :=  NFeSBRA_ARRAYOFNFeS():New()
	aadd(self:oWs:oWsNFe:oWsNotas:oWSNFES, oWSNFES := NFESBRA_NFES():New())
	oWSNFES:cID := aNotas[nI, 1]
	oWSNFES:cXML:= aNotas[nI, 2]
	oWSNFES:cXML:= 'Id="' +  oWSNFES:cXML + Modulo11(oWSNFES:cXML) + '"'
	If lRet := !Empty(self:oWs:CancelaNotas()) //!Empty para que nulo seja considerado também como .F.
		Eval(bProc)
	Else
		If lRestCall
			Help(2,"SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!") //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
		Else
			Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"},3) //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
		Endif	
	EndIf
Next

Return lRet

/*/{Protheus} ExecWSRet
Executa um método validando seu retorno.

@param oWS, object, Objeto do serviço.
@param cMetodo, character, Nome do método a ser invocado.
		
@author		Raphael Augustos
@since		08/11/2012
@version	11
/*/
Static Function ExecWSRet( oWS, cMetodo )

Local bBloco	:= {||}

Local lRetorno	:= .F.    

Private oWS2 

DEFAULT oWS		:= NIL
DEFAULT cMetodo	:= ""

If ( ValType(oWS) <> "U" .And. !Empty(cMetodo) )

	oWS2 := oWS

	If ( Type("oWS2") <> "U" )
		bBloco 	:= &("{|| oWS2:"+cMetodo+"() }") 
		lRetorno:= eval(bBloco)
		
		If ( lRetorno == NIL )
			lRetorno := .F.			
		EndIf
		
	EndIf
	
EndIf

Return lRetorno

/*/{Protheus} ChecaLimit
Determina se o limite para notas emitidas no mês foi ultrapassado
@author Thiago Santos
@since 19/09/2013
@version 1.00      

@param nLimite, integer, Limite de notas mensais. Parâmetro de saída

@return boolean, Verdadeiro se o limite já foi atingido, falso se não.

/*/
Function ChecaLimit(nLimite, nTotal, lForca)
Local dToday     := DATE()
Local nMonth
Local nYear
Local lRet

Default lForca := .F.
Private aInterval := MonthInter(DATE())

nTotal := 0
If (nLimite := SuperGetMV("MV_NFELIMI")) > 0 .Or. lForca
	XSELECT #COUNT(.T.) ;
		FROM (TAB SF1 ;
			WHERE F1_FILIAL == ?xFilial("SF1")? ;
				.And. DTOS(F1_EMISSAO) >= ?aInterval[1]? ;
				.And. DTOS(F1_EMISSAO) <= ?aInterval[2]? ;
				.And. F1_FORMUL == '1' ;
				.And. (F1_CHVNFE != ?Space(Len(SF1->F1_CHVNFE))? ;
					.Or. (F1_FIMP != ' ' .And. F1_FIMP != 'N')) ;
			ORDER 5 ) ;
	PROC ( nTotal += aLine[1] )
	
	XSELECT #COUNT(.T.) ;
		FROM (TAB SF2 ;
			WHERE F2_FILIAL == ?xFilial("SF2")? ;
				.And. DTOS(F2_EMISSAO) >= ?aInterval[1]? ;
				.And. DTOS(F2_EMISSAO) <= ?aInterval[2]? ;
				.And. (F2_CHVNFE != ?Space(Len(SF2->F2_CHVNFE))? ;
					.Or. (F2_FIMP != ' ' .And. F2_FIMP != 'N')) ;
			ORDER 5 ) ;
	PROC ( nTotal += aLine[1] )
	
	lRet := (nTotal >= nLimite)
Else
	lRet := .F.
EndIf

Return lRet

/*/{Protheus.doc} SpedCanc
Função para filtro de Browse

@author Thiago Santos
@since 19/09/2013
@version 1.00      

/*/
Function SpedCanc(cAlias, oDados)
Local cPref      := SubStr(cAlias, 2, 2)
Local nRec       := (cAlias)->(Recno())
Local cFatUni    := SuperGetMV("MV_FATUNI")
Local dDataIni   := (cAlias)->(&(cPref+"_DAUTNFE"))
Local cHoraIni   := (cAlias)->(&(cPref+"_HAUTNFE"))
Local dDataFim   := date()
Local cHoraFim   := time()
Local nTempCanc  := SuperGetMV("MV_SPEDEXC") 
Local nSeg       := nTempCanc * 3600
Local nSegNota   := FWSubtHora(dDataIni,cHoraIni,dDataFim,cHoraFim) //Calcula tempo de emissão da nota em segundos
Local lRestCall  := !Empty(oDados) 
Local lRet := .F.
Local cJson := ""

//Carrega variaveis com a definicao default dos tipos de titulos financeiro
PRIVATE MVRECANT,MVPAGANT,MVABATIM,MVTAXA,MVCRNEG, MVCPNEG, MVCRPOS,MVCPPOS,MVCPCOM,MVNFENT,MVNFSAI
CarTpTit()

// Só exibe a MsgBox se não for chamada via Rest
If nSegNota > nSeg .And. ((lRestCall .And. (ValType(oDados) <> "O" .Or. oDados[#"SendAfterTheDeadline"] == "1")) .Or. MessageBox (STR0050 + (cAlias)->(&(cPref+"_DOC") + " - " + &(cPref+"_SERIE")) + STR0051, STR0052, 4 + 48) == 6)
	If (cAlias)->(Eof())
		MsgInfo(STR0009)
	ElseIf IIF(cAlias == "SF2", M4M030DelF2(nRec,.T.), MaCanDelF1(nRec,,.T.)) ;//Não cancelar se não passar na validação
		.And. CanCancel(cAlias, cPref) 
		oWS := SmWSNFeTramite():New()
		If oWS:CancelaNotas({ { cAlias, (cAlias)->(Recno()) } }, lRestCall)
			If cFatUni == "0"
				If !lRestCall
					MsgInfo(STR0012)
				EndIf
			Endif
			If lRestCall
				lRet := .T.
				cJson := '{ "monitor":true,' 
  				cJson += ' "Message":' + SmTrimJson("Solicitação de cancelamento enviada ao SEFAZ. Acompanhe pelo serviço de monitoração")
  				cJson += '}'
			EndIf
		Else
			Help( "SEMPERM", 1, STR0010 )
		EndIf
	EndIf
ElseIF nSegNota < nSeg
	If (cAlias)->(Eof())
		MsgInfo(STR0009) 
	ElseIf IIF(cAlias == "SF2", M4M030DelF2(nRec,.T.), MaCanDelF1(nRec,,.T.)) ;//Não cancelar se não passar na validação
		.And. CanCancel(cAlias, cPref) ;
		.And. (lRestCall .Or. MsgYesNo(STR0028 +(cAlias)->(&(cPref+"_DOC")+"-"+&(cPref+"_SERIE"))+STR0029))
		//
		oWS := SmWSNFeTramite():New()
		If oWS:CancelaNotas({ { cAlias, (cAlias)->(Recno()) } }, lRestCall)
			If cFatUni == "0"
				If !lRestCall
					MsgInfo(STR0012)
				Endif	
			Endif
			If lRestCall
				lRet := .T.
				cJson := '{ "monitor":true,' 
  				cJson += ' "Message":' + SmTrimJson("Solicitação de cancelamento enviada ao SEFAZ. Acompanhe pelo serviço de monitoração")
  				cJson += '}'
			EndIf
		Else
			Help( "SEMPERM", 1, STR0010 )
		EndIf
	EndIf
EndIf
If lRet .And. lRestCall
	SmRESTResponse(cJson)
Endif
Return lRet


/*/{Protheus.doc} CanCancel
	Verifica se o cancelamento da nfe pode ser enviado

@author Bruno Akyo Kubagawa
@since 21/02/2014
@version 1.0
/*/
Static Function CanCancel(cAlias, cPref)
Local lRet       := .T.
If Empty((cAlias)->(&(cPref+"_CHVNFE")))
	SmHelp(2,"CANCNFE", STR0037, STR0038)
	lRet := .F.
ElseIf (cAlias)->(&(cPref+"_FIMP")) $ "D"
	SmHelp(2,"CANCNFE", STR0048, STR0049)
	lRet := .F.
EndIf

Return lRet

/*/{Protheus.doc} NfeUtilDes
	Função responsavel retorno a descrição do status do nota no SEFAZ

@author Bruno Akyo Kubagawa
@since 21/02/2014
@version 1.0
/*/
Function NfeUtilDes(cCodigo,cStatus)
Local cRet       := ""

Do Case 
	Case Empty(cCodigo)
		cRet := STR0014 // "Não transmitida"
	Case cCodigo == 'S'
		cRet := STR0015 // "Autorizada"
	Case cCodigo == 'T'
		cRet := STR0016 // "Transmitida"
	Case cCodigo == 'D'
		cRet := STR0017 // "Uso Denegado"
	Case cCodigo == 'N'
		cRet := STR0018 // "Nao autorizada"
	Case cCodigo == 'C'
		If AllTrim(cStatus) == '2'
			cRet := STR0019 // "cancelada"
		Else
			cRet := STR0030 // "cancelamento"
		EndIf
	Case cCodigo == 'X'
		cRet := STR0031 // Falha no cancelamento
EndCase

Return cRet

/*/{Protheus.doc} NfeUtilTela
	Função para apresentar o envio de um determinado intervalo de notas

@param cAlias, character, Alias

@author Bruno Akyo Kubagawa
@since 21/02/2014
@version 1.0
/*/
Function NfeUtilTela(cAlias, cIdParam, nParamTipo,oDados)
Local oTramite   := SmWSNFeTramite():New()
Local aPergs     := {}
Local oTH
Local aNotas     := {}
Local i
Local aTransmite := {}
Local aMsg       := {"", ""}
Local lRet		 := .T.
Local lRestCall := !Empty(oDados)
Local cPref    := SubStr(Alias(), 2, 2)

Default cAlias := "SF2"
Default cIdParam := ""
Default nParamTipo := 1

If oTramite:oCfg:IsReady(,,@aMsg,lRestCall) .And. oTramite:oCfg:IsReady(2,,@aMsg,lRestCall)
	
	// Chamada via REST o registro a ser transmitido já está posicionado
	If lRestCall
	    // Se o registro atual, atende aos requisitos do filtro para transmissão
		If (cAlias)->&(cPref+"_ESPECIE == 'SPED ' .And. (Empty(" + cPref + "_FIMP) .Or. " + cPref + "_FIMP != 'S'"+IIF(cAlias == "SF1", ") .And. " + cPref + "_FORMUL == '1'", ")"))
			aNotas := {{ (cAlias)->&(cPref+"_DOC") ,;
						(cAlias)->&(cPref+"_SERIE"),;
						(cAlias)->&(cPref+"_PESSOA"),;
						(cAlias)->&(cPref+"_EMISSAO"),;
						(cAlias)->(Recno()) }}	 
		Endif
	Else
		oTH        := TableHash():New(cAlias)
		aPergs  := {{ "DOC", .F., .T., cAlias }	; //De Até obrigatório com consulta padrão em cAlias
				,	"SERIE"	;
				,	"PESSOA" ;
				,   "EMISSAO" ;
				}
	
		aNotas  := oTH:DoFilter(aPergs, GetCols(), "ESPECIE == 'SPED ' .And. (Empty(FIMP) .Or. FIMP != 'S'"+IIF(cAlias == "SF1", ") .And. FORMUL == '1'", ")"), 1 ;
								, "ENVIONFE"+cAlias ;
								, "Envio da Nfe")
	Endif
		
	If Len(aNotas) > 0
		aTransmite := {}	
		For i := 1 To Len(aNotas)
			aAdd(aTransmite,{aNotas[i][5],aNotas[i][2],aNotas[i][1]})
		Next
		// {{SF2->(Recno()),SF2->F2_SERIE,SF2->F2_DOC},.....}
		lRet := oTramite:SetEnvio(aTransmite, cAlias,,.T.,,lRestCall)
	ElseIf lRestCall
		Help(2, "SPED", "Nota pode já ter sido transmitida ou não atende aos requisitos, como a espécie por exemplo","Verifique o serviço de monitoração")
		lRet := .F.	
	EndIf	
Else
	SmHelp(2, STR0039, aMsg[1], aMsg[2])
	lRet := .F.
EndIf

If !lRestCall .And. !Empty(cIdParam)
	If nParamTipo == 1
		Pergunte(cIdParam,.F.)	
	EndIf
EndIf

Return lRet

/*/{Protheus.doc} GetCols
	Função responsavel pelo retorno das colunas TableHash

@author Bruno Akyo Kubagawa
@since 21/02/2014
@version 1.0
/*/
Static Function GetCols()

Return {;
			"DOC" ;
		,	"SERIE"	;
		,	"PESSOA" ;
		,	"EMISSAO" ;
		,	{"Registro", "Recno()", "", {0,0}} ; //cField, cValue, cTitle, cPicture, aTamanho
	}

/*/{Protheus.doc} NfeUtilEnv
	Função responsavel pelo envio da nfe, monitoramento, impressão de danfe e boleto

@param aNotas, array, Vetor contendo as notas que serão processadas // {{SF2->(Recno()),SF2->F2_SERIE,SF2->F2_DOC},.....}
@param cAlias, character, Alias
@param nOrd, numeric, Ordem de busca
@param lNaoPerg, boolean, Indica se apresenta a tela de confirmação
@param cOrig, character, Origem

@author Bruno Akyo Kubagawa
@since 21/02/2014
@version 1.0
/*/
Function NfeUtilEnv(aNotas,cAlias,nOrd,lNaoPerg,cOrig)
Local lRet       := .T.
Local oErr
Local oWS
Local i          := 0
Local aNota      := {}
Default aNotas     := {}
Default cAlias     := "SF2"
Default nOrd       := 6
Default lNaoPerg   := .F.
Default cOrig      := "SM4M010"

For i := 1 To Len(aNotas)
	(cAlias)->(DbGoTo(aNotas[i][1]))
	If AllTrim(Upper((cAlias)->(&(SubStr(cAlias, 2)+"_ESPECIE")))) == "SPED"
		aAdd(aNota,aNotas[i])
	EndIf
Next

TRY
	If !(AllTrim(SuperGetMV("MV_FATUNI")) == "0") .And. Len(aNota) > 0 .And. MsgYesno(STR0020) // "Deseja transmitir a(s) nota(s) automaticamente?"
		ChkHomolog() //Verifica se a URL utilizada é de homologação
		oWS        := SmWSNFeTramite():New()
		oWS:SetEnvio(aNota,cAlias,nOrd,lNaoPerg,cOrig)	
	EndIf
CATCH TO oErr
	lRet := .F.
	If IsUserError(oErr) .And. GetRemoteType() != -1
		Alert(oErr:Description)
	ElseIf IsUserError(oErr)
		SMTHROW TYPE "INVALIDREQUEST" ERROR oErr:Description
	Else
		ConOut(oErr:ErrorStack)
		SMTHROW TYPE "SERVERERROR" ERROR oErr:ErrorStack
	Endif
ENDTRY

Return lRet

Function NFeLock()

Return SmWaitLock("SMALLNUMNF.001", "Aguarde... reservando número para a nota")

Function NFeUnlock()

Return UnLockByName("SMALLNUMNF.001",.T.)

/*/{Protheus.doc} SmSendCert
	Função responsavel pelo envio do certificado digital ao TSS.

@author paulo.barbosa
@since 15/04/2015
@version 1.0
/*/
Function SmSendCert()
Local oWizard
Local oCombo 
Local cURL      := PadR(SuperGetMV("MV_SPEDURL"),250)
Local cCert     := Space(250)
Local cKey      := Space(250)
Local cPassWord := Space(20)
Local cTexto    := ""
Local cCombo    := ""
Local lOk       := .F.

	cTexto := "Esta rotina tem como objetivo ajuda-lo na configuração da integração com o Protheus com o serviço Totvs Services SPED. " + CRLF + "O primeiro passo é configurar a conexão do Protheus com o serviço."

	DEFINE WIZARD oWizard ;
		TITLE "Assistente de configuração da Nota Fiscal Eletrônica";
		HEADER "Atenção";
		MESSAGE "Siga atentamente os passos para a configuração da nota fiscal eletrônica.";
		TEXT cTexto ;
		NEXT {|| .T.} ;
		FINISH {||.T.}
		
	CREATE PANEL oWizard  ;
		HEADER "Assistente de configuração da Nota Fiscal Eletrônica" ;  //"Assistente de configuração da Nota Fiscal Eletrônica"
		MESSAGE ""	;
		BACK {|| .T.} ;
		NEXT {|| lOk := IsCDReady(@oCombo:nAt,@cCert,@cKey,@cPassWord)} ;
		PANEL

	@ 010,010 SAY "Informe o tipo de certificado digital" SIZE 270,010 PIXEL OF oWizard:oMPanel[2]  //"Informe o tipo de certificado digital"
	@ 010,105 COMBOBOX oCombo VAR cCombo ITEMS {"Formato Apache(.pem)", "Formato PFX(.pfx ou .p12)"} SIZE 120,010 OF oWizard:oMPanel[2] PIXEL  //"Formato Apache(.pem)"###"Formato PFX(.pfx ou .p12)"
	@ 020,010 SAY "Informe o nome do arquivo do certificado digital" SIZE 270,010 PIXEL OF oWizard:oMPanel[2]  //"Informe o nome do arquivo do certificado digital"
	@ 030,010 GET cCert SIZE 240,010 PIXEL OF oWizard:oMPanel[2]
	TButton():New( 030,250,"Drive:",oWizard:oMPanel[2],{||cCert := cGetFile(IIF(oCombo:nAt == 1,".PEM |*.PEM files","Arquivos(.PFX)|*.PFX|Arquivos(.P12)|*.P12"),"Selecione o certificado",0,"",.T.,GETF_LOCALHARD,.F.),.T.},29,12,,oWizard:oMPanel[2]:oFont,,.T.,.F.,,.T., ,, .F.)  //"Drive:"###".PEM |*.PEM files"###"Arquivos(.PFX)|*.PFX|Arquivos(.P12)|*.P12"###"Selecione o certificado"
	@ 050,010 SAY "Informe o nome do arquivo da Private key" SIZE 270,010 PIXEL OF oWizard:oMPanel[2]  //"Informe o nome do arquivo da Private key"
	@ 060,010 GET cKey SIZE 240,010 PIXEL OF oWizard:oMPanel[2] WHEN oCombo:nAt == 1
	TButton():New( 060,250,"Drive:",oWizard:oMPanel[2],{||cKey := cGetFile("Arquivos .PEM |*.PEM","Selecione o certificado",0,"",.T.,GETF_LOCALHARD,.F.),.T.},29,12,,oWizard:oMPanel[2]:oFont,,.T.,.F.,,.T., ,, .F.)  //"Drive:"###"Arquivos .PEM |*.PEM"###"Selecione o certificado"
	@ 080,010 SAY "Informe senha do arquivo digital" SIZE 270,010 PIXEL OF oWizard:oMPanel[2]  //"Informe senha do arquivo digital"
	@ 090,010 GET cPassWord SIZE 060,010 PIXEL OF oWizard:oMPanel[2] PASSWORD
	
	CREATE PANEL oWizard  ;
		HEADER "Assistente de configuração da Nota Fiscal Eletrônica";  //"Assistente de configuração da Nota Fiscal Eletrônica"
		MESSAGE "";
		BACK {|| oWizard:SetPanel(2),.T.} ;
		FINISH {|| .T.} ;
		PANEL
	@ 010,010 SAYMEMO "Você concluíu com sucesso a configuração da integração do Protheus para o Totvs Services." MEMO SIZE 270, 115 READONLY PIXEL OF oWizard:oMPanel[3] //TODO Alterar "Protheus" para o nome correto do produto.
	
	ACTIVATE WIZARD oWizard CENTERED
	
Return lOk

/*/{Protheus.doc} ChkHomolog
	Função que informa se a URL utilizada é a URL padrão de homologação, perguntando se o usuário gostaria de alterar a URL para produção

@param cURL, character, URL a ser verificado.

@author paulo.barbosa
@since 21/02/2014
@version 1.0
/*/
Function ChkHomolog()
Local lRet := .F.
Local cURL := alltrim(SuperGetMV("MV_SPEDURL"))

If "sped.homologacao.totvs.com.br" $ alltrim(cURL) .And. !empty(cURL)
	If MsgYesNo(STR0046)
		cURL := PadR("http://tss5-cloud.totvs.com.br/nfe/", 250)
		PutMV("MV_SPEDURL", cURL)
	Else
		lRet := .T.
	EndIf
EndIf

Return lRet

/*/{Protheus.doc} SndRestNfe
	Função utilizada para checar e enviar URL do Danfe e NFe

@param cSérie, character, Série da nota a ser enviada.
@param cNumDoc, character, Número da nota a ser enviada.
@param cTab, character, Alias do documento

@author paulo.barbosa
@since 15/04/2015
@version 1.0
/*/
Function SndRestNfe(cSerie, cNumDoc, cTab)
Local aArea

//Garantir que o registro do documento está posicionado
If cTab == "SF2"
	aArea := SF2->(GetArea())
	dbSelectArea(cTab)
	dbSetOrder(1)
	dbSeek(xFilial(cTab) + cNumDoc + cSerie)
	RestNfe(cSerie, cNumDoc, cTab)
	RestArea(aArea)
ElseIf cTab == "SF1"
	nRecno := XSELECT #(RestNfe(cSerie, cNumDoc, cTab)) ;
		FROM (TAB SF1 ;
		WHERE F1_FILIAL == ?xFilial("SF1")? ;
			.And. F1_DOC == ?cNumDoc? ;
			.And. F1_SERIE == ?cSerie? ;
			.And. F1_FORMUL == '1' ;
		ORDER 1) ;
	TOP 1 ;
	PARAMS {{"cNumDoc", cNumDoc}, {"cSerie", cSerie}}
EndIf

Return

/*/{Protheus.doc} RestNfe
	Função utilizada para checar e enviar URL do Danfe e NFe

@param cTab, character, Alias do documento

@author paulo.barbosa
@since 15/04/2015
@version 1.0
/*/
Static Function RestNfe(cSerie, cNumDoc, cTab)
Local cRestURL   := GetPvProfString(getenvserver(),"RESTURL","",GetADV97())
Local cLnkDANFE  := ""
Local cLnkNFE    := ""

//Tratar URL caso ela seja escrita com uma "/" no final
If SubStr(cRestURL, len(cRestURL), 1) == "/"
	cRestURL := SubStr(cRestURL, 1, len(cRestURL)-1)
EndIf

cLnkDANFE := cRestURL + "/GetNFe/danfe/" + AllTrim(cSerie) + "/" + cNumDoc
cLnkNFE := cRestURL + "/GetNFe/nfe/" + AllTrim(cSerie) + "/" + cNumDoc

If !empty(cRestURL)
	If FindFunction("SmShareNFE")
		SmShareNFE(cLnkNFE, cLnkDANFE, cTab)
	EndIf
Else
	CONOUT("Parametro RESTURL nao preenchido no appserver.ini")
EndIf	

Return

Static Function JsonMsgs(aMsg)
Local cRet := ''
Local nLen := Len(aMsg)
Local nI

For nI := Max(1, nLen - 5) to nLen
	If !Empty(cRet)
		cRet += ','
	EndIf
	cRet += '{"batch":' + smTrimJson(aMsg[nI,1 ])
	cRet += ',"date":' + smTrimJson(aMsg[nI,2 ])
	cRet += ',"time":' + smTrimJson(aMsg[nI,3 ])
	cRet += ',"SEFReceipt":' + smTrimJson(aMsg[nI,4 ])
	cRet += ',"SendingCode":' + smTrimJson(aMsg[nI,5 ])
	cRet += ',"SendingMessage":' + smTrimJson(aMsg[nI,6 ])
	cRet += ',"returnCode":' + smTrimJson(aMsg[nI,7 ])
	cRet += ',"returnMessage":' + smTrimJson(aMsg[nI,8 ])
	cRet += ',"nfeReturnCode":' + smTrimJson(aMsg[nI,9 ])
	cRet += ',"nfeReturnMessage":' + smTrimJson(aMsg[nI,10 ])
	cRet += '}'
Next

Return '[' + cRet + ']'

Function SmURLTSS()
Local CURLTSS := SmRestBuff("MV_SPEDURL")

If CURLTSS == nil
	cURLTSS := Alltrim(SuperGetMV("MV_SPEDURL"))

	If Empty(cURLTSS)
		cURLTSS := "http://localhost:8080/"
	EndIf
	SmRestBuff("MV_SPEDURL", CURLTSS)
EndIf

Return cURLTSS

Function SmCacheTSS(cKey, cIdEnt, cValue)
Local cTSSKey
Local cRet

If !Empty(cIdEnt)
	cTSSKey := cKey + cIdEnt + SmURLTSS()
	If cValue == nil
		cRet := SmSysGet(cTSSKey)
	Else
		cRet := SmSysSet(cTSSKey, cValue)
	Endif
EndIf

Return cRet


/*/{Protheus.doc} GetXML
	Função utilizada para obter o XML da Nota Fiscal (Entrada ou Saida)
@author jorge.oliveira
@param cTab, character, Alias do documento
@since 23/11/2016
@version 1.0
/*/
Static Function PegaXML(cTab,oObj,cModalidade)

	Local aRet		:= {}
	Local aNotas	:= {}
	Default cTab	:= "SF2"

	aadd(aNotas,{})
	aAdd(Atail(aNotas),.F.)
	aAdd(Atail(aNotas),IIF(cTab == "SF2" , "S" , "E"))
	aAdd(Atail(aNotas),Iif(cTab == "SF2" , SF2->F2_EMISSAO , SF1->F1_EMISSAO))
	aAdd(Atail(aNotas),Iif(cTab == "SF2" , SF2->F2_SERIE   , SF1->F1_SERIE))
	aAdd(Atail(aNotas),Iif(cTab == "SF2" , SF2->F2_DOC     , SF1->F1_DOC))
	aAdd(Atail(aNotas),Iif(cTab == "SF2" , SF2->F2_PESSOA  , SF1->F1_PESSOA))
	aAdd(Atail(aNotas),"")//LOFA
	aRet := GetXMLNFE(oObj:cIdEnt,aNotas,@cModalidade,"")

Return aRet

/*/{Protheus.doc} SmAgLanNFE
Checagem assíncrona de status de NFE e NFSE no TSS

@param lFilAtu, boolean, determina se deve-se processar notas apenas da filial atual

@author thiago.santos
@since 18/11/2016
@version 1.0
/*/
Function SmAgLanNFE(lFilAtu)
Local cSQL   := "SELECT 'S' AS TIPO, F2_FILIAL, F2_ESPECIE, F2_SERIE, MIN(F2_DOC) NUMMIN, MAX(F2_DOC) NUMMAX FROM SF2"
Local aNotas := {}
Local cFilBkp := cFilAnt
Local cTemp
Local nI, nLen
Default lFilAtu := .F.

cSQL += SQLJoinFil("SF2")
cSQL += " WHERE SF2.D_E_L_E_T_ = '' and F2_FIMP IN ('T', 'E') and F2_ESPECIE in ('SPED', 'RPS')"
If lFilAtu
	cSQL += " and " + SmSubRegFil("SF2", xFilial("SF2"))
EndIf 
cSQL += " GROUP BY F2_ESPECIE, F2_FILIAL, F2_SERIE"
cSQL += " UNION SELECT 'E' AS TIPO, F1_FILIAL, F1_ESPECIE, F1_SERIE, MIN(F1_DOC) NUMMIN, MAX(F1_DOC) NUMMAX FROM SF1"
cSQL += SQLJoinFil("SF1")
cSQL += " WHERE SF1.D_E_L_E_T_ = '' and F1_FIMP IN ('T', 'E') and F1_FORMUL = '1' and F1_ESPECIE in ('SPED', 'RPS')"
If lFilAtu
	cSQL += " and " + SmSubRegFil("SF1", xFilial("SF1"))
EndIf
cSQL += " GROUP BY F1_ESPECIE, F1_FILIAL, F1_SERIE" 
cSQL += " ORDER BY F2_ESPECIE DESC, F2_FILIAL, F2_SERIE"

cTemp := SMSQLExec(cSQL)

_addNotas(aNotas, "SPED", lFilAtu)

nLen := Len(aNotas)
If nLen > 0
	For nI := 1 to nLen
		If !lFilAtu .And. cFilAnt != aNota[nI, 4]
			SmChangeFil(cFilAnt)
		EndIf
		//Executa o monitor em uma faixa que retorne todas as notas necessárias
		SpedNFe1Mnt("", aNotas[nI])
	Next
	aSize(aNotas, 0)
EndIf

dbSelectArea(cTemp)
_addNotas(aNotas, "RPS", lFilAtu)
dbCloseArea()

nLen := Len(aNotas)
If nLen > 0
	For nI := 1 to nLen
		//Executa o monitor em uma faixa que retorne todas as notas necessárias
		Fis022Mnt1(aNotas[nI])
	Next
	aSize(aNotas, 0)
Endif

If lFilAtu
	SmRestResponse('{"message": "Checagem efetuada"}')
Else
	SmChangeFil(cFilBkp)
EndIf 

Return .T.

//Monta o arra com os intervalos de notas a checar por série
Static Function _addNotas(aNotas, cEspecie, lFilAtu)

While !Eof() .And. Alltrim(F2_ESPECIE) == cEspecie
	aAdd(aNotas, {Alltrim(F2_SERIE), NUMMIN, NUMMAX, cFilAnt})
	dbSkip()
EndDo

Return

//Checa se as duas variáveis se referem à mesma filial (se só houver empresa na primeira, assume-se filial 01
Static Function IsFil(cF2_FILIAL, cFilCheck)
Local nTam := Len(Alltrim(cF2_FILIAL))
Local cFilChk1 := IIF(nTam == 4, cF2_FILIAL, Left(cF2_FILIAL, 2) + "01")

Return (cFilChk1 == cFilCheck)