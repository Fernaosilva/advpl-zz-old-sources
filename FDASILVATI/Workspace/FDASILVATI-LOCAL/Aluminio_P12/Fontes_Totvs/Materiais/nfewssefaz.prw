#INCLUDE "PROTHEUS.CH"
Static __cDriver

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³NfeInuLote³ Autor ³ Eduardo Riera         ³ Data ³26.03.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function NfeInuLote(cSerie,cNotaDe,cNotaAte)

Local aArea      := GetArea()
Local cXmlCabMsg := ""
Local cXmlDados  := ""

Local cAviso     := ""
Local cErro      := ""
Local cNfe       := ""
Local cProt      := ""
Local nX         := 0
Local aUF        := {}
Local lOk        := .T.

Local oWsNfe
Local oXmlResult

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Preenchimento do Array de UF                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aUF,{"RO","11"})
aadd(aUF,{"AC","12"})
aadd(aUF,{"AM","13"})
aadd(aUF,{"RR","14"})
aadd(aUF,{"PA","15"})
aadd(aUF,{"AP","16"})
aadd(aUF,{"TO","17"})
aadd(aUF,{"MA","21"})
aadd(aUF,{"PI","22"})
aadd(aUF,{"CE","23"})
aadd(aUF,{"RN","24"})
aadd(aUF,{"PB","25"})
aadd(aUF,{"PE","26"})
aadd(aUF,{"AL","27"})
aadd(aUF,{"SE","28"})
aadd(aUF,{"BA","29"})
aadd(aUF,{"MG","31"})
aadd(aUF,{"ES","32"})
aadd(aUF,{"RJ","33"})
aadd(aUF,{"SP","35"})
aadd(aUF,{"PR","41"})
aadd(aUF,{"SC","42"})
aadd(aUF,{"RS","43"})
aadd(aUF,{"MS","50"})
aadd(aUF,{"MT","51"})
aadd(aUF,{"GO","52"})
aadd(aUF,{"DF","53"})

cNfe := aUF[aScan(aUf,{|x| x[1]==AllTrim(GetMv("MV_ESTADO"))})][2]
cNfe += SM0->M0_CGC
cNfe += "55"
cNfe += StrZero(Val(cSerie),3)
cNfe += StrZero(Val(cNotaDe),9)
cNfe += StrZero(Val(cNotaAte),9)
                                                                  
NfeIniRepo()
NfeIniRep2()
NfeStatus(@lOk)
If lOk
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o cabecalho da mensagem                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cXmlCabMsg := '<?xml version="1.0" encoding="UTF-8" ?>'
	cXmlCabMsg += '<cabecMsg xmlns="http://www.portalfiscal.inf.br/nfe" versao="1.02">'
	cXmlCabMsg += "<versaoDados>1.05</versaoDados>"
	cXmlCabMsg += "</cabecMsg>"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o xml de dados                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cXmlDados := '<?xml version="1.0" encoding="UTF-8" ?>'
	cXmlDados += '<inutNFe xmlns="http://www.portalfiscal.inf.br/nfe" xmlns:ds="http://www.w3.org/2000/09/xmldsig#" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" versao="1.05">'	
	cXmlDados += '<infInut Id="ID'+cNFe+'">'
	cXmlDados += "<xServ>INUTILIZAR</xServ>"
	cXmlDados += "<cUF>"+aUF[aScan(aUf,{|x| x[1]==AllTrim(GetMv("MV_ESTADO"))})][2]+"</cUF>"
	cXmlDados += "<ano>"+FsDateConv(dDataBase,"YY")+"</ano>"
	cXmlDados += "<CNPJ>"+SM0->M0_CGC+"</CNPJ>"	
	cXmlDados += "<mod>"+"55"+"</mod>"
	cXmlDados += "<serie>"+AllTrim(Str(Val(cSerie),3))+"</serie>"
	cXmlDados += "<nNFIni>"+AllTrim(Str(Val(cNotaDe),9))+"</nNFIni>"
	cXmlDados += "<nNFFin>"+AllTrim(Str(Val(cNotaAte),9))+"</nNFFin>"
	cXmlDados += "</infInut>"
	cXmlDados += "</inutNFe>"
			
	oWsNfe := WSService():New()
	oWsNfe:cargXml := cXmlDados
		
	If oWsNfe:AssinaXML()
		cXmlDados := oWsNfe:cAssinaXMLResult
	Else
		UserException("Erro durante a assinatura")
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Transmite as Notas fiscais                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oWsNfe := WSService():New()
	oWsNfe:cMSNFECabecMsg := cXmlCabMsg
	oWsNfe:cMSNFEDadosMsg := cXmlDados
	If oWsNfe:MsNFeInutilLote()
		oXmlResult := XmlParser(oWsNfe:cMsNFeInutilLoteResult,"_",@cAviso,@cErro)
		If oXmlResult:_RETINUTNFE:_INFINUT:_CSTAT:TEXT == "102"
			NFeAddRepo(cXmlDados,"T",cEmpAnt,cFilAnt,{Val(oXmlResult:_RETINUTNFE:_INFINUT:_NPROT:TEXT),oXmlResult:_RETINUTNFE:_INFINUT:_DHRECBTO:TEXT,0,"INUTILIZAR",oXmlResult:_RETINUTNFE:_INFINUT:_XMOTIVO:TEXT,"2"})	
		Else
			NFeAddRepo(cXmlDados,"T",cEmpAnt,cFilAnt,{0,"",0,"INUTILIZAR",oXmlResult:_RETINUTNFE:_INFINUT:_CSTAT:TEXT+" "+oXmlResult:_RETINUTNFE:_INFINUT:_XMOTIVO:TEXT,"2"})
		EndIf
	Else
		Alert("Falha de comunicacao com a SEFAZ, consulte o status do serviço")
	EndIf
Else
	Alert("Falha de comunicacao com a SEFAZ, consulte o status do serviço")
EndIf
NfeFimRepo()
NfeFimRep2()
RestArea(aArea)
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³NfeCanLote³ Autor ³ Eduardo Riera         ³ Data ³13.03.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function NfeCanLote(aNotas)

Local aArea      := GetArea()
Local cXmlCabMsg := ""
Local cXmlDados  := ""

Local cAviso     := ""
Local cErro      := ""
Local cNfe       := ""
Local cProt      := ""
Local nX         := 0
Local aNfe       := {}
Local lOk        := .T.

Local oWsNfe
Local oXmlResult
                                                                  
NfeIniRepo()
NfeIniRep2()
NfeStatus(@lOk)
If lOk
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o cabecalho da mensagem                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cXmlCabMsg := '<?xml version="1.0" encoding="UTF-8" ?>'
	cXmlCabMsg += '<cabecMsg xmlns="http://www.portalfiscal.inf.br/nfe" versao="1.02">'
	cXmlCabMsg += "<versaoDados>1.05</versaoDados>"
	cXmlCabMsg += "</cabecMsg>"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o xml de dados                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 To Len(aNotas)
		dbSelectArea("SEFNFEOK")
		dbSetOrder(3)
		MsSeek(cEmpAnt+cFilAnt+aNotas[nX][1]+aNotas[nX][2]+aNotas[nX][3]+aNotas[nX][4]+aNotas[nX][5])	
		cNfe := SubStr(AllTrim(SEFNFEOK->NFE_CHNFE),1,Len(AllTrim(SEFNFEOK->NFE_CHNFE))-1)
		cProt := NfeConsNfe(cNfe)[2]
		If !Empty(cProt)
			cXmlDados := '<?xml version="1.0" encoding="UTF-8" ?>'
			cXmlDados += '<cancNFe xmlns="http://www.portalfiscal.inf.br/nfe" xmlns:ds="http://www.w3.org/2000/09/xmldsig#" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" versao="1.05">'	
			cXmlDados += '<infCanc Id="ID'+cNFe+Modulo11(cNfe)+'">'
			cXmlDados += "<xServ>CANCELAR</xServ>"
			cXmlDados += "<chNFe>"+cNFe+Modulo11(cNfe)+"</chNFe>"
			cXmlDados += "<nProt>"+cProt+"</nProt>"
		//	cXmlDados += "<xJust>Cancelamento de nota fiscal por emissao indevida</xJust>"	
			cXmlDados += "</infCanc>"
			cXmlDados += "</cancNFe>"
			
			oWsNfe := WSService():New()
			oWsNfe:cargXml := cXmlDados
		
			If oWsNfe:AssinaXML()
				cXmlDados := oWsNfe:cAssinaXMLResult
			Else
				UserException("Erro durante a assinatura")
			EndIf
			aadd(aNfe,cXmlDados)
		EndIf
	Next nX
	
	For nX := 1 To Len(aNfe)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Transmite as Notas fiscais                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cXmlDados := aNfe[nX]
		oWsNfe := WSService():New()
		oWsNfe:cMSNFECabecMsg := cXmlCabMsg
		oWsNfe:cMSNFEDadosMsg := cXmlDados
		If oWsNfe:MsNFeCancelLote()
			oXmlResult := XmlParser(oWsNfe:cMsNFeCancelLoteResult,"_",@cAviso,@cErro)
			If oXmlResult:_RETCANCNFE:_INFCANC:_CSTAT:TEXT == "101"
				NFeAddRepo(cXmlDados,"T",cEmpAnt,cFilAnt,{Val(oXmlResult:_RETCANCNFE:_INFCANC:_NPROT:TEXT),oXmlResult:_RETCANCNFE:_INFCANC:_DHRECBTO:TEXT,0,"CANCELAR",oXmlResult:_RETCANCNFE:_INFCANC:_XMOTIVO:TEXT,"2"})			
			Else
				NFeAddRepo(cXmlDados,"T",cEmpAnt,cFilAnt,{0,"",0,"CANCELAR",oXmlResult:_RETCANCNFE:_INFCANC:_CSTAT:TEXT+" "+oXmlResult:_RETCANCNFE:_INFCANC:_XMOTIVO:TEXT,"2"})
			EndIf
		Else
			Alert("Falha de comunicacao com a SEFAZ, consulte o status do serviço")
		EndIf
	Next nX
Else
	Alert("Falha de comunicacao com a SEFAZ, consulte o status do serviço")
EndIf
NfeFimRepo()
NfeFimRep2()
RestArea(aArea)
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³NfeConsNfe³ Autor ³ Eduardo Riera         ³ Data ³13.03.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function NfeConsNfe(cNfe)

Local aArea     := GetArea()
Local aRetorno  := {}
Local cAviso:= ""
Local cErro := "" 
Local oWsNfe
Local oXMLResult
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o cabecalho da mensagem                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNfe += Modulo11(cNfe)
cXmlCabMsg := '<?xml version="1.0" encoding="UTF-8" ?>'
cXmlCabMsg += '<cabecMsg xmlns="http://www.portalfiscal.inf.br/nfe" versao="1.02">'
cXmlCabMsg += "<versaoDados>1.05</versaoDados>"
cXmlCabMsg += "</cabecMsg>"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o XML de dados                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXmlDados  := '<consSitNFe xmlns="http://www.portalfiscal.inf.br/nfe" versao="1.05">'
cXmlDados  += "<xServ>CONSULTAR</xServ>"
cXmlDados  += "<chNFe>"+cNFe+"</chNFe>"
cXmlDados  += "</consSitNFe>"
	
oWsNfe := WSService():New()
oWsNfe:cMSNFECabecMsg := cXmlCabMsg
oWsNfe:cMSNFEDadosMsg := cXmlDados
	       
If oWsNfe:MsNFeConsulta()
	oXmlResult := XmlParser(oWsNfe:cMsNFeConsultaResult,"_",@cAviso,@cErro)
	aadd(aRetorno,oXmlResult:_RETCONSSITNFE:_INFPROT:_CSTAT:TEXT+": "+oXmlResult:_RETCONSSITNFE:_INFPROT:_XMOTIVO:TEXT)
	If oXmlResult:_RETCONSSITNFE:_INFPROT:_CSTAT:TEXT == "100"
		aadd(aRetorno,oXmlResult:_RETCONSSITNFE:_INFPROT:_NPROT:TEXT)
	Else
		aadd(aRetorno,"")
	EndIf
Else
	Alert("Falha de comunicacao com a SEFAZ, consulte o status do serviço")
EndIf
RestArea(aArea)
Return(aRetorno)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³NfeStatus ³ Autor ³ Eduardo Riera         ³ Data ³21.03.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consulta ao status do servico da nota fiscal eletronica     ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA1: Array com a mensagem retornada pelo SEFAZ            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function NfeStatus(lOK)

Local aArea     := GetArea()
Local aRetorno  := {""}
Local cAviso:= ""
Local cErro := "" 
Local oWsNfe
Local oXMLResult
lOk := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o cabecalho da mensagem                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXmlCabMsg := '<?xml version="1.0" encoding="UTF-8" ?>'
cXmlCabMsg += '<cabecMsg xmlns="http://www.portalfiscal.inf.br/nfe" versao="1.02">'
cXmlCabMsg += "<versaoDados>1.02</versaoDados>"
cXmlCabMsg += "</cabecMsg>"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o XML de dados                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXmlDados  := '<consStatServ xmlns="http://www.portalfiscal.inf.br/nfe" versao="1.02">'
cXmlDados  += "<xServ>STATUS</xServ>"
cXmlDados  += "</consStatServ>"	
	
oWsNfe := WSService():New()
oWsNfe:cMSNFECabecMsg := cXmlCabMsg
oWsNfe:cMSNFEDadosMsg := cXmlDados
	       
If oWsNfe:MsNFeStatServLote()
	oXmlResult := XmlParser(oWsNfe:cMsNFeStatServLoteResult,"_",@cAviso,@cErro)
	aadd(aRetorno,"Codigo do Status: "+oXmlResult:_RETCONSSTATSERV:_CSTAT:TEXT)
	aadd(aRetorno,"UF: "+oXmlResult:_RETCONSSTATSERV:_CUF:TEXT)
	aadd(aRetorno,"Tempo médio(seg): "+oXmlResult:_RETCONSSTATSERV:_TMED:TEXT)
	aadd(aRetorno,"Motivo: "+oXmlResult:_RETCONSSTATSERV:_XMOTIVO:TEXT)
	aadd(aRetorno,"Observacao: "+oXmlResult:_RETCONSSTATSERV:_XOBS:TEXT)
	If oXmlResult:_RETCONSSTATSERV:_CSTAT:TEXT <> "107" .Or. Val(oXmlResult:_RETCONSSTATSERV:_TMED:TEXT)>=200
		aadd(aRetorno,"Sugestão Totvs: Entrar em contingência")
		lOk := .F.	
	EndIf
Else
	aadd(aRetorno,"Servico nao disponivel, verifique as conexoes de rede.")
	lOk := .F.
EndIf
RestArea(aArea)
Return(aRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³          ³ Autor ³ Eduardo Riera         ³ Data ³13.03.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function NfeInfoLote()

Local aArea      := GetArea()
Local aInfo      := {}
Local aInfo2     := {}
Local aTitulo    := {}
Local aTitulo2   := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Titulo                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTitulo  := {"Data","Hora","Recibo SEF","Id Lote","Motivo","XML"}
aTitulo2 := {"Data SEF","Nfe","Cod.Status","Motivo","Protocolo","XML"}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o status dos lotes enviados                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NfeIniRepo()
NfeIniRep2()
dbSelectArea("SEFNFE")
MsSeek("T1"+cEmpAnt+cFilAnt+Dtos(Date()))
While !Eof() .And. SEFNFE->NFE_STATUS == "1" .And.;
	SEFNFE->NFE_CLASSE == "T" .And.;
	SEFNFE->NFE_CODEMP == cEmpAnt .And.;
	SEFNFE->NFE_CODFIL == cFilAnt	
	                  	
	aadd(aInfo,{SEFNFE->NFE_DATA,;
		SEFNFE->NFE_TIME,;
		Str(SEFNFE->NFE_RECSEF,15),;
		SEFNFE->NFE_IDLOTE,;
		SEFNFE->NFE_MOTSEF})
            
	dbSelectArea("SEFNFE")
	dbSkip()
EndDo

dbSelectArea("SEFNFE")
MsSeek("T2"+cEmpAnt+cFilAnt+Dtos(Date()))
While !Eof() .And. SEFNFE->NFE_STATUS == "2" .And.;
	SEFNFE->NFE_CLASSE == "T" .And.;
	SEFNFE->NFE_CODEMP == cEmpAnt .And.;
	SEFNFE->NFE_CODFIL == cFilAnt	
	                  	
	aadd(aInfo,{SEFNFE->NFE_DATA,;
		SEFNFE->NFE_TIME,;
		Str(SEFNFE->NFE_RECSEF,15),;
		SEFNFE->NFE_IDLOTE,;
		SEFNFE->NFE_MOTSEF,;
		SEFNFE->NFE_XML})
		               
	aadd(aInfo2,{})
	
	dbSelectArea("SEFNFEOK")
	MsSeek(cEmpAnt+cFilAnt+Dtos(SEFNFE->NFE_DATA)+SEFNFE->NFE_IDLOTE)
	While !Eof() .And. cEmpAnt == SEFNFEOK->NFE_CODEMP .And.;
		SEFNFEOK->NFE_CODFIL == cFilAnt .And.;
		SEFNFEOK->NFE_DATA == SEFNFE->NFE_DATA .And.;
		SEFNFEOK->NFE_IDLOTE == SEFNFE->NFE_IDLOTE
		
		aadd(Atail(aInfo2),{SEFNFEOK->NFE_DTSEF,SEFNFEOK->NFE_CHNFE,SEFNFEOK->NFE_STASEF,SEFNFEOK->NFE_MOTSEF,SEFNFEOK->NFE_NPROT,SEFNFEOK->NFE_XML})

		dbSelectArea("SEFNFEOK")
		dbSkip()		
		
	EndDo
            
	dbSelectArea("SEFNFE")
	dbSkip()
EndDo

NfeFimRepo()
NfeFimRep2()
RestArea(aArea)
Return({aTitulo,aTitulo2,aInfo,aInfo2})

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³          ³ Autor ³ Eduardo Riera         ³ Data ³13.03.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function NfeConsLote()

Local aArea      := GetArea()
Local aRecNo     := {}

Local nX         := 0

Local cXmlCabMsg := ""
Local cXmlDados  := ""
Local cAviso     := ""
Local cErro      := ""

Local oWsNfe
Local oXMLResult

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o cabecalho da mensagem                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXmlCabMsg := '<?xml version="1.0" encoding="UTF-8" ?>'
cXmlCabMsg += '<cabecMsg xmlns="http://www.portalfiscal.inf.br/nfe" versao="1.02">'
cXmlCabMsg += "<versaoDados>1.05</versaoDados>"
cXmlCabMsg += "</cabecMsg>"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o status dos lotes enviados                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NfeIniRepo()
NfeIniRep2()
dbSelectArea("SEFNFE")
MsSeek("T1"+cEmpAnt+cFilAnt)
While !Eof() .And. SEFNFE->NFE_STATUS == "1" .And.;
	SEFNFE->NFE_CLASSE == "T" .And.;
	SEFNFE->NFE_CODEMP == cEmpAnt .And.;
	SEFNFE->NFE_CODFIL == cFilAnt	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o xml de dados                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cXmlDados  := '<consReciNFe xmlns="http://www.portalfiscal.inf.br/nfe" versao="1.05">'
	cXmlDados  += "<nRec>"+AllTrim(Str(SEFNFE->NFE_RECSEF,15))+"</nRec>"
	cXmlDados  += "</consReciNFe>"	
	
	oWsNfe := WSService():New()
	oWsNfe:cMSNFECabecMsg := cXmlCabMsg
	oWsNfe:cMSNFEDadosMsg := cXmlDados
	       
	If oWsNfe:MsNFeRetRecepLote()
		oXmlResult := XmlParser(oWsNfe:cMsNFeRetRecepLoteResult,"_",@cAviso,@cErro)
		aadd(aRecno,SEFNFE->(RecNo()))
		RecLock("SEFNFE")
		SEFNFE->NFE_MOTSEF := oXmlResult:_RetConsReciNfe:_XMotivo:TEXT
		SEFNFE->NFE_STASIG := "Notas Ok"
		MsUnLock()
		If oXmlResult:_RETCONSRECINFE:_CSTAT:TEXT == "104"		    
			If valtype(oXmlResult:_RETCONSRECINFE:_PROTNFE)=="A"
				For nX := 1 To Len(oXmlResult:_RETCONSRECINFE:_PROTNFE)	
					NFeAddRep2(cEmpAnt,;
								cFilAnt,;
								Nil,;
								Nil,;
								SEFNFE->NFE_IDLOTE,;
								oXmlResult:_RETCONSRECINFE:_PROTNFE[nX]:_INFPROT:_DHRECBTO:TEXT,;
								oXmlResult:_RETCONSRECINFE:_PROTNFE[nX]:_INFPROT:_CHNFE:TEXT,;
								oXmlResult:_RETCONSRECINFE:_PROTNFE[nX]:_INFPROT:_CSTAT:TEXT,;
								oXmlResult:_RETCONSRECINFE:_PROTNFE[nX]:_INFPROT:_XMOTIVO:TEXT,;
								IIf(oXmlResult:_RETCONSRECINFE:_PROTNFE[nX]:_INFPROT:_CSTAT:TEXT=="100",oXmlResult:_RETCONSRECINFE:_PROTNFE[nX]:_INFPROT:_NPROT:TEXT,""))
					If !Empty(oXmlResult:_RETCONSRECINFE:_PROTNFE[nX]:_INFPROT:_NPROT:TEXT)
						RecLock("SEFNFE")
						SEFNFE->NFE_STASIG := "Ha notas com problemas"
						MsUnLock()
					EndIf
				Next nX			
			Else
					NFeAddRep2(cEmpAnt,;
								cFilAnt,;
								"",;
								Nil,;
								SEFNFE->NFE_IDLOTE,;
								oXmlResult:_RETCONSRECINFE:_PROTNFE:_INFPROT:_DHRECBTO:TEXT,;
								oXmlResult:_RETCONSRECINFE:_PROTNFE:_INFPROT:_CHNFE:TEXT,;
								oXmlResult:_RETCONSRECINFE:_PROTNFE:_INFPROT:_CSTAT:TEXT,;
								oXmlResult:_RETCONSRECINFE:_PROTNFE:_INFPROT:_XMOTIVO:TEXT,;
								IIf(oXmlResult:_RETCONSRECINFE:_PROTNFE:_INFPROT:_CSTAT:TEXT=="100",oXmlResult:_RETCONSRECINFE:_PROTNFE:_INFPROT:_NPROT:TEXT,""))
					If !Empty(oXmlResult:_RETCONSRECINFE:_PROTNFE:_INFPROT:_NPROT:TEXT)
						RecLock("SEFNFE")
						SEFNFE->NFE_STASIG := "Ha notas com problemas"
						MsUnLock()
					EndIf								
			EndIf		
		EndIf		
	Else
		Alert("Falha de comunicacao com a SEFAZ, consulte o status do serviço")
	EndIf            
	dbSelectArea("SEFNFE")
	dbSkip()
EndDo
For nX := 1 To Len(aRecNo)
	SEFNFE->(MsGoto(aRecNo[nX]))
	RecLock("SEFNFE")
	SEFNFE->NFE_STATUS := "2"
	MsUnLock()		
Next nX
NfeFimRepo()
NfeFimRep2()
RestArea(aArea)
Return()


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³          ³ Autor ³ Eduardo Riera         ³ Data ³13.03.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function NfeEnvLote(aNotas)

Local aArea      := GetArea()
Local cXmlCabMsg := ""
Local cXmlDados  := ""
Local cIdLote    := ""
Local cAviso     := ""
Local cErro      := ""
Local nX         := 0
Local nY         := 0
Local aXmlNfe    := {}

Local oWsNfe
Local oXmlResult

NfeIniRepo()
NfeIniRep2()
For nX := 1 To Len(aNotas)
	If nY == 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta o cabecalho da mensagem                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cXmlCabMsg := '<?xml version="1.0" encoding="UTF-8" ?>'
		cXmlCabMsg += '<cabecMsg xmlns="http://www.portalfiscal.inf.br/nfe" versao="1.02">'
		cXmlCabMsg += "<versaoDados>1.07</versaoDados>"
		cXmlCabMsg += "</cabecMsg>"
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta o xml de dados                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cIdLote := GetMv("MV_NFEIDLT",.F.,StrZero(1,15))
		If !PutMV("MV_NFEIDLT",Soma1(cIdLote,15,.F.,.F.))
			RecLock( "SX6",.T. )
			SX6->X6_FIL     :=  cFilAnt
			SX6->X6_VAR     := "MV_NFEIDLT"
			SX6->X6_TIPO    := "C"
			SX6->X6_DESCRIC := "Controle de Lotes da Nfe"
			MsUnLock()
			PutMV("MV_NFEIDLT",Soma1(cIdLote,15,.F.,.F.))
		EndIf
		
		cXmlDados := '<?xml version="1.0" encoding="UTF-8" ?>'
		cXmlDados += '<enviNFe xmlns="http://www.portalfiscal.inf.br/nfe" xmlns:ds="http://www.w3.org/2000/09/xmldsig#" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" versao="1.07">'
		cXmlDados += "<idLote>"+cIdLote+"</idLote>"	
	EndIf
	aXmlNfe := ExecBlock("XmlNfeSef",.F.,.F.,aNotas[nX])
	Begin Transaction
	NFeAddRep2(cEmpAnt,;
				cFilAnt,;
				aNotas[nX][1]+aNotas[nX][2]+aNotas[nX][3]+aNotas[nX][4]+aNotas[nX][5],;
				aXmlNfe[2],;
				cIdLote,;
				Nil,;
				aXmlNfe[1]+Modulo11(aXmlNfe[1]),;
				Nil,;
				"Remessa")				
	End Transaction
	cXmlDados += aXmlNfe[2]	
	nY++
	If Len(cXmlDados+aXmlNfe[2]) > 500000 .Or. nY >= 5 .Or. nX == Len(aNotas)
		cXmlDados += "</enviNFe>"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Transmite as Notas fiscais                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oWsNfe := WSService():New()
		oWsNfe:cMSNFECabecMsg := cXmlCabMsg
		oWsNfe:cMSNFEDadosMsg := cXmlDados
				
		Begin Transaction
		If oWsNfe:MsNFeRecepcaoLote()
			oXmlResult := XmlParser(oWsNfe:cMsNFeRecepcaoLoteResult,"_",@cAviso,@cErro)
			If oXmlResult:_RetEnviNfe:_CStat:TEXT == "103"
				NFeAddRepo(cXmlDados,"T",cEmpAnt,cFilAnt,{Val(oXmlResult:_RetEnvINfe:_InfRec:_nRec:TEXT),oXmlResult:_RetEnvINfe:_InfRec:_DHRecbto:TEXT,Val(oXmlResult:_RetEnvINfe:_InfRec:_tMed:TEXT),cIdLote,oXmlResult:_RetEnvINfe:_xMotivo:TEXT,"2"})
			Else
				Alert("Falha de comunicacao com a SEFAZ, consulte o status do serviço")
			EndIf	    
		Else
			Alert("Falha de comunicacao com a SEFAZ, consulte o status do serviço")
		EndIf		
		End Transaction			
		nY := 0
	EndIf
Next nX

NfeFimRepo()
NfeFimRep2()
RestArea(aArea)
Return(.T.)



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NfeIniRepo³ Autor ³ Eduardo Riera         ³ Data ³12.03.2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de inicializacao do repositorio                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SEFAZ                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function NfeIniRepo()

Local aArea     := GetArea()
Local aNew      := {}
Local aOld      := {}
Local nX        := 0
Local nY        := 0
Local cRepName  := ""
Local cIndRep   := cRepName
Local lNewStru  := .F.
Local lRetorno  := .T.

If ( Select("SEFNFE") == 0 )
	DEFAULT __cDriver := "ERR"
	__cDriver := __LocalDrive
	cRepName := RetArq(__cDriver,"SEFNFE",.T.)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa a estrutura do repositorio da SEFAZ                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aadd(aNew,{"NFE_CODEMP","C",002,00})
	aadd(aNew,{"NFE_CODFIL","C",002,00})
	aadd(aNew,{"NFE_DATA"  ,"D",008,00})
	aadd(aNew,{"NFE_TIME"  ,"C",008,00})
	aadd(aNew,{"NFE_CLASSE","C",001,00})
	aadd(aNew,{"NFE_STATUS","C",001,00})
	aadd(aNew,{"NFE_STASIG","C",020,00})
	aadd(aNew,{"NFE_XML"   ,"M",010,00})
	aadd(aNew,{"NFE_RECSEF","N",015,00})
	aadd(aNew,{"NFE_DTSEF" ,"C",020,00})
	aadd(aNew,{"NFE_MEDSEF","N",004,00})
	aadd(aNew,{"NFE_IDLOTE","C",015,00})
	aadd(aNew,{"NFE_MOTSEF","C",250,00})
	aadd(aNew,{"NFE_TPAMB" ,"C",001,00})
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o arquivo existe                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( !MsFile(cRepName,,__cDriver) )
		dbCreate(cRepName,aNew,__cDriver)
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Abre o repositorio                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbUseArea(.T.,__cDriver,cRepName,"SEFNFE",.T.,.F.)
	If ( !NetErr() )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a estrutura deve ser ajustada                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aOld := dbStruct()
		If ( Len(aNew) <> Len(aOld) )
			lNewStru := .T.
		Else
			For nX := 1 To Len(aNew)
				nY := aScan(aOld,{|x| x[1]==aNew[nX][1]})
				If ( nY <> 0 )
					If (aNew[nX][2]<>aOld[nY][2].Or.aNew[nX][3]<>aOld[nY][3].Or.aNew[nX][4]<>aOld[nY][4])
						lNewStru := .T.
						Exit
					EndIf
				Else
					lNewStru := .T.
					Exit
				EndIf
			Next nX
		EndIf
		If ( lNewStru )
			dbSelectArea("SEFNFE")
			dbCloseArea()
			dbUseArea(.T.,__cDriver,cRepName,"SEFNFE",.F.,.F.)
			If ( !NetErr() )
				dbCreate("NFE.NEW",aNew,__cDriver)
				dbUseArea(.T.,__cDriver,"NFE.NEW","NEW",.F.,.F.)
				dbSelectArea("SEFNFE")
				dbGotop()
				While ( !Eof() )
					dbSelectArea("NEW")
					RecLock("NEW",.T.)
					For nX := 1 To FCount()
						nY := SEFNFE->(FieldPos(NEW->(FieldName(nX))))
						FieldPut(nX,SEFNFE->(FieldGet(nY)))
					Next nX
					MsUnLock()
					dbSelectArea("SEFNFE")
					dbSkip()
				EndDo
				dbSelectArea("NEW")
				dbCloseArea()
				dbSelectArea("SEFNFE")
				dbCloseArea()
				FRename(cRepName,"NFE.OLD")
				If ( FError() <> 0 )
					ConOut("Erro: Falha na tentativa de ajustar o Repositorio")
					lRetorno := .F.
				Else
					FRename("NFE.NEW",cRepName)
					If ( FError() == 0 )
						FErase("NFE.OLD")
					EndIf
					dbUseArea(.T.,__cDriver,cRepName,"SEFNFE",.F.,.F.)
				EndIf
			Else
				ConOut("Erro: Falha na tentativa de ajustar o Repositorio")
				lRetorno := .F.
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica a existencia do indice.                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SEFNFE")
		cIndRep := "SEFNFE"
		cIndRep := RetArq(__cDriver,cIndRep,.F.)
		If ( !MsFile(cRepName,cIndRep,__cDriver) )
			INDEX ON NFE_CLASSE+NFE_STATUS+NFE_CODEMP+NFE_CODFIL+DTOS(NFE_DATA) TAG &(RetFileName(cIndRep)) TO &(FileNoExt(cRepName))
		Else
			dbSetIndex(cIndRep)
		EndIf
	Else
		ConOut("Erro: Falha na tentativa de criar o Repositorio")
		lRetorno := .F.
	EndIf
EndIf
If ( AllTrim(aArea[1]) <> "" )
	RestArea(aArea)
EndIf
Return(lRetorno)
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NfeAddRepo³ Autor ³ Eduardo Riera         ³ Data ³12.03.2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de atualizacao do repositorio                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: String com o texto XML                                ³±±
±±³          ³ExpC2: "R" - Recepcao                                        ³±±
±±³          ³       "T" - Transmissao                                     ³±±
±±³          ³ExpC3: Codigo da Empresa                                     ³±±
±±³          ³ExpC4: Codigo da Filial                                      ³±±
±±³          ³ExpA5: Recibo                                                ³±±
±±³          ³       [1] ExpN: Recibo                                      ³±±
±±³          ³       [2] ExpC: Data do recibo                              ³±±
±±³          ³       [3] ExpN: Tempo Medido                                ³±±
±±³          ³       [4] ExpC: IdLote                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SEFAZ                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function NFeAddRepo(cTexto,cClasse,cEmpAnt,cFilAnt,aRecibo)

Local aArea := GetArea()
RecLock("SEFNFE",.T.)
SEFNFE->NFE_CODEMP := cEmpAnt
SEFNFE->NFE_CODFIL := cFilAnt
SEFNFE->NFE_DATA   := Date()
SEFNFE->NFE_TIME   := Time()
SEFNFE->NFE_XML    := ""//cTexto
SEFNFE->NFE_STATUS := "1"
SEFNFE->NFE_CLASSE := cClasse
SEFNFE->NFE_RECSEF := aRecibo[1]
SEFNFE->NFE_DTSEF  := aRecibo[2]
SEFNFE->NFE_MEDSEF := aRecibo[3]
SEFNFE->NFE_IDLOTE := aRecibo[4]
SEFNFE->NFE_MOTSEF := aRecibo[5]
SEFNFE->NFE_TPAMB  := aRecibo[6]
SEFNFE->NFE_STASIG := ""
MsUnLock()

RestArea(aArea)
Return(.T.)
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NfeFimRepo³ Autor ³ Eduardo Riera         ³ Data ³12.03.2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de finalizacao do repositorio                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SEFAZ                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function NFeFimRepo()

If !__TTSInUse
	dbSelectArea("SEFNFE")
	dbCloseArea()
EndIf
dbSelectArea(1)

Return(.T.)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NfeIniRep2³ Autor ³ Eduardo Riera         ³ Data ³12.03.2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de inicializacao do repositorio                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SEFAZ                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function NfeIniRep2()

Local aArea     := GetArea()
Local aNew      := {}
Local aOld      := {}
Local nX        := 0
Local nY        := 0
Local cRepName  := ""
Local cIndRep   := ""
Local lNewStru  := .F.
Local lRetorno  := .T.

If ( Select("SEFNFEOK") == 0 )
	DEFAULT __cDriver := "ERR"
	__cDriver := __LocalDrive
	cRepName := RetArq(__cDriver,"SEFNFEOK",.T.)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa a estrutura do repositorio da SEFAZ                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aadd(aNew,{"NFE_CODEMP","C",002,00})
	aadd(aNew,{"NFE_CODFIL","C",002,00})
	aadd(aNew,{"NFE_DATA"  ,"D",008,00})
	aadd(aNew,{"NFE_TIME"  ,"C",008,00})
	aadd(aNew,{"NFE_CHNFE" ,"C",050,00})
	aadd(aNew,{"NFE_CHVNF" ,"C",050,00})
	aadd(aNew,{"NFE_DTSEF" ,"C",020,00})	
	aadd(aNew,{"NFE_STASEF","C",003,00})
	aadd(aNew,{"NFE_MOTSEF","C",250,00})
	aadd(aNew,{"NFE_IDLOTE","C",015,00})
	aadd(aNew,{"NFE_NPROT" ,"C",015,00})
	aadd(aNew,{"NFE_XML"   ,"M",010,00})
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o arquivo existe                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( !MsFile(cRepName,,__cDriver) )
		dbCreate(cRepName,aNew,__cDriver)
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Abre o repositorio                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbUseArea(.T.,__cDriver,cRepName,"SEFNFEOK",.T.,.F.)
	If ( !NetErr() )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a estrutura deve ser ajustada                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aOld := dbStruct()
		If ( Len(aNew) <> Len(aOld) )
			lNewStru := .T.
		Else
			For nX := 1 To Len(aNew)
				nY := aScan(aOld,{|x| x[1]==aNew[nX][1]})
				If ( nY <> 0 )
					If (aNew[nX][2]<>aOld[nY][2].Or.aNew[nX][3]<>aOld[nY][3].Or.aNew[nX][4]<>aOld[nY][4])
						lNewStru := .T.
						Exit
					EndIf
				Else
					lNewStru := .T.
					Exit
				EndIf
			Next nX
		EndIf
		If ( lNewStru )
			dbSelectArea("SEFNFEOK")
			dbCloseArea()
			dbUseArea(.T.,__cDriver,cRepName,"SEFNFEOK",.F.,.F.)
			If ( !NetErr() )
				dbCreate("NFE.NEW",aNew,__cDriver)
				dbUseArea(.T.,__cDriver,"NFE.NEW","NEW",.F.,.F.)
				dbSelectArea("SEFNFEOK")
				dbGotop()
				While ( !Eof() )
					dbSelectArea("NEW")
					RecLock("NEW",.T.)
					For nX := 1 To FCount()
						nY := SEFNFEOK->(FieldPos(NEW->(FieldName(nX))))
						FieldPut(nX,SEFNFEOK->(FieldGet(nY)))
					Next nX
					MsUnLock()
					dbSelectArea("SEFNFEOK")
					dbSkip()
				EndDo
				dbSelectArea("NEW")
				dbCloseArea()
				dbSelectArea("SEFNFEOK")
				dbCloseArea()
				FRename(cRepName,"NFE.OLD")
				If ( FError() <> 0 )
					ConOut("Erro: Falha na tentativa de ajustar o Repositorio")
					lRetorno := .F.
				Else
					FRename("NFE.NEW",cRepName)
					If ( FError() == 0 )
						FErase("NFE.OLD")
					EndIf
					dbUseArea(.T.,__cDriver,cRepName,"SEFNFEOK",.T.,.F.)
				EndIf
			Else
				ConOut("Erro: Falha na tentativa de ajustar o Repositorio")
				lRetorno := .F.
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica a existencia do indice.                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SEFNFEOK")		
		cIndRep := "SEFNFEOK"
		cIndRep := RetArq(__cDriver,cIndRep,.F.)
		If ( !File(cIndRep) )
			cIndRep := FileNoExt(cIndRep)+"1"
			INDEX ON NFE_CODEMP+NFE_CODFIL+DTOS(NFE_DATA)+NFE_IDLOTE TAG &(cIndRep) TO &(FileNoExt(cRepName))
			cIndRep := Soma1(cIndRep)
			INDEX ON NFE_CODEMP+NFE_CODFIL+NFE_CHNFE TAG &(cIndRep) TO &(FileNoExt(cRepName))
			cIndRep := Soma1(cIndRep)
			INDEX ON NFE_CODEMP+NFE_CODFIL+NFE_CHVNF TAG &(cIndRep) TO &(FileNoExt(cRepName))
			dbClearIndex()
		EndIf
		cIndRep := "SEFNFEOK"
		dbCloseArea()
		dbUseArea(.T.,__cDriver,cRepName,"SEFNFEOK",.T.,.F.)
		dbSetIndex(cIndRep)
	Else
		ConOut("Erro: Falha na tentativa de criar o Repositorio")
		lRetorno := .F.
	EndIf
EndIf
If ( AllTrim(aArea[1]) <> "" )
	RestArea(aArea)
EndIf
Return(lRetorno)
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NfeAddRep2³ Autor ³ Eduardo Riera         ³ Data ³12.03.2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de atualizacao do repositorio                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: String com o texto XML                                ³±±
±±³          ³ExpC2: "R" - Recepcao                                        ³±±
±±³          ³       "T" - Transmissao                                     ³±±
±±³          ³ExpC3: Codigo da Empresa                                     ³±±
±±³          ³ExpC4: Codigo da Filial                                      ³±±
±±³          ³ExpA5: Recibo                                                ³±±
±±³          ³       [1] ExpN: Recibo                                      ³±±
±±³          ³       [2] ExpC: Data do recibo                              ³±±
±±³          ³       [3] ExpN: Tempo Medido                                ³±±
±±³          ³       [4] ExpC: IdLote                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SEFAZ                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function NFeAddRep2(cEmpAnt,cFilAnt,cNF,cXML,cIdLote,dDataSef,cNfe,cStaSef,cMotivo,cProt)

Local aArea := GetArea()

DEFAULT dDataSef := ""
DEFAULT cStaSef  := ""
DEFAULT cMotivo  := ""
DEFAULT cProt    := ""
DEFAULT cXML     := ""

dbSelectArea("SEFNFEOK")
dbSetOrder(2)
If !MsSeek(cEmpAnt+cFilAnt+cNFe)
	RecLock("SEFNFEOK",.T.)
	SEFNFEOK->NFE_CODEMP := cEmpAnt
	SEFNFEOK->NFE_CODFIL := cFilAnt
	SEFNFEOK->NFE_DATA   := Date()
	SEFNFEOK->NFE_TIME   := Time()
	SEFNFEOK->NFE_CHNFE  := cNFe
	SEFNFEOK->NFE_CHVNF  := cNF	
	SEFNFEOK->NFE_XML    := cXML
	
Else
	RecLock("SEFNFEOK",.F.)
EndIf
SEFNFEOK->NFE_IDLOTE := cIdLote
SEFNFEOK->NFE_DTSEF  := dDataSef
SEFNFEOK->NFE_STASEF := cStaSef
SEFNFEOK->NFE_MOTSEF := cMotivo
SEFNFEOK->NFE_NPROT  := cProt
MsUnLock()

RestArea(aArea)
Return(.T.)
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NfeFimRepo³ Autor ³ Eduardo Riera         ³ Data ³12.03.2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de finalizacao do repositorio                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SEFAZ                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function NFeFimRep2()

If !__TTSInUse
	dbSelectArea("SEFNFEOK")
	dbCloseArea()
EndIf
dbSelectArea(1)

Return(.T.)
