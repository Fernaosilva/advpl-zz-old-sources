#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "RPTDEF.CH"
#Include "fileio.ch"

WSRESTFUL GetNFeApi DESCRIPTION "API para retornar url do DANFE em PDF" PATH "/first/api/v1/getnfe" MODULE "004"

WSMETHOD GET DESCRIPTION "Recebe DANFE no formato PDF" ;
				WSSYNTAX "/GetNFe/*"

END WSRESTFUL

/*/{Protheus.doc} GetNFe
API que retorna DANFE ou NFe(XML) convertido em Base64.

@param request, character, Informar "Danfe" ou "Nfe". Define qual vai ser o retorno do serviço.
@param serie, character, Série da nota a ser retornada
@param doc, character, Número da nota a ser retornada

@author paulo.barbosa
@since 07/04/2015
@version 1.0

@Description É obrigatório que todos os parâmetros sejam informados.
O número da nota será preenchido com zeros a esquerda, caso necessário,
e a série será preenchida com espaços a direita, caso necessário.

@Example localhost:8085/GetNFE/nfe/1/77749 (A série será convertida para "1  " e o documento para "000077749")


@return aRetorno  Array com dados da(s) nota(s).
/*/
WSMETHOD GET WSSERVICE GetNFeApi
Local cRequest  := ""
Local nLen      := Len(::AURLPARMS)
Local oLic      := SmGetLicense()
Local lRet      := .T.
Local cIdEnt
Local cCnpj
Local aCadFil
Private aUf     := {}

cFilAnt := oLic:GetIntFil("FLY01")
aCadFil := FWFilManut( cFilAnt )
If nLen != 3
	SetRestFault(400, "Bad Request", .T.)
	lRet := .F.
Else
	cRequest := ::AURLPARMS[1]
	cSerie := Padr(::AURLPARMS[2], 3)
	cDoc   := Padl(::AURLPARMS[3], 9, "0")
	cCnpj := SmJustDig(aCadFil[3][1][4])
	cIdEnt := GetIdEnt()
	
	If empty(cIdEnt)
		SetRestFault(404, "Not found", .T.)
		lRet := .F.
	ElseIf Lower(cRequest) == "danfe"
		lRet := GetDanfe(self, cSerie, cDoc, cCnpj, cIdEnt)
	ElseIf Lower(cRequest) == "nfe"
		lRet := GetNFe(self, cSerie, cDoc, cCnpj, cIdEnt)
	Else
		lRet := .F.
		SetRestFault(400, "Bad Request: tipo de retorno inválido. Informe danfe ou nfe", .T.)
	EndIf
EndIf
Return lRet

Static Function GetDanfe(self, cSerie, cDoc, cCnpj, cIdEnt)
Local lRet := .T.
Local oDanfe
Local aTransm   := {}
Local nTipDoc   := 2
Local cReport   := ""
Local cPosCBar  := "2;6"
Local cPosCBarOf:= ""
Local cLocal    := "\spool\"
Local lAdjustToLegacy:= .T.
Local nSize     := 0

cReport := "Danfe_" + cCnpj + "_" + cSerie + "_" + cDoc
cDanfeDir := "\cache\danfe\" + cReport + ".pdf"
If !File("\cache\danfe\" + cReport + ".pdf")
	If !ExistDir("\cache\danfe\")
		If !ExistDir("\cache\")
			MakeDir("\cache\")
		EndIf
		MakeDir("\cache\danfe")
	EndIf
	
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
	aadd(aUF,{"SE","28"})
	aadd(aUF,{"BA","29"})
	aadd(aUF,{"EX","99"})

	oDanfe 	:= FWMSPrinter():New(cReport, IMP_PDF, lAdjustToLegacy, cLocal, .T., , , , , , .F., )
	oDanfe:cPathPDF := cLocal

	SmDanfeProc(@oDanfe, .T., cIdEnt, .F., @cSerie, @cDoc, @cDoc, @nTipDoc, cPosCBar, cPosCBarOf, @aTransm, .T.)
	nSize := FSeek(oDanfe:nHandle, 0, 2)
	FClose(oDanfe:nHandle)
	//Caso o arquivo seja muito pequeno, não é um DANFE valido.
	If nSize > 10
		SmProtExec("File2Printer", {cLocal+cReport+".rel", "PDF"})
		WaitFGen(cLocal+cReport+".PDF", 60, 2)
		FRename(cLocal+cReport+".pdf", cDanfeDir)
		FErase(oDanfe:cFileName)
		FErase(oDanfe:cFilePrint)
	EndIf
EndIf

If !File(cDanfeDir)
	SetRestFault(404, "Not found", .T.)
	lRet := .F.
Else
	::setresponse('"' + Encode64(SmMemoRead(cDanfeDir)) + '"')
	HTTPSetStatus(200, "OK")
EndIf

Return lRet

Static Function GetNFe(self, cSerie, cDoc, cCnpj, cIdEnt)
Local cURL      := PadR(GetMv("MV_SPEDURL"),250)
Local oWS       := SmWSNFeTramite():New(cURL, cIdEnt)
Local cIdNFe    := cSerie + cDoc
Local cXML      := ""
Local lRet      := .F.
Local cReport   := ""
Local nHandle   := -1
Local cNfeDir   := ""

cReport := "Danfe_" + cCnpj + "_" + cSerie + "_" + cDoc
cNfeDir := "\cache\nfe\" + cReport + ".xml"
If !File(cNfeDir)
	cXML := oWS:RetXML(cIdNFe)
	If cXML != ""
		If !ExistDir("\cache\nfe\")
			If !ExistDir("\cache\")
				MakeDir("\cache\")
			EndIf
			MakeDir("\cache\nfe")
		EndIf
		nHandle := FCreate(cNfeDir)
		FWrite(nHandle, cXML)
		FClose(nHandle)
	EndIf
EndIf

If !File(cNfeDir)
	SetRestFault(404, "Not found", .T.)
	lRet := .F.
Else
	::setresponse('"' + Encode64(SmMemoRead(cNfeDir)) + '"')
	HTTPSetStatus(200, "OK")
	lRet := .T.
EndIf

Return lRet