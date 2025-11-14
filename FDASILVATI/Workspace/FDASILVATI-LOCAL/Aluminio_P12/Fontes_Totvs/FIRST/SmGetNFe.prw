#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "RPTDEF.CH"
#Include "fileio.ch"

WSRESTFUL NFeDanfe DESCRIPTION "Obtem a DANFE uma Nota Fiscal" PATH "/first/api/v1/NFeDanfe" MODULE "004"

WSDATA idUrlParam as string

WSMETHOD GET DESCRIPTION "Obtem a DANFE uma Nota Fiscal" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON

END WSRESTFUL

WSMETHOD GET PATHPARAM idUrlParam WSREST NFeDanfe

Return SmActionREST(self, "", {|| GetDanfe() }, .f.)


WSRESTFUL NFeXml DESCRIPTION "Obtem o XML de uma Nota Fiscal" PATH "/first/api/v1/NFeXml" MODULE "004" 

WSDATA idUrlParam as string

WSMETHOD GET DESCRIPTION "Obtem o XML de uma Nota Fiscal" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON

END WSRESTFUL

WSMETHOD GET WSSERVICE NFeXml

Return SmActionREST(self, "", {|| GetNFe() }, .f.)

Static Function GetDanfe()
Local aPars := POS()
ChkFile("SX6")

Return _GetDanfe(aPars[1], aPars[2], aPars[3])

//--------------------------------------------------------------------------------------------------------
 /*{Protheus.doc} GetDanfe
 Função usada pelo metodo para obter a DANFE de uma NFS
 @author Claudio Donizete
 @version 11
 @since 06/11/2015
 @return Nil
 @obs 
 @sample
 ..........
 */
 //--------------------------------------------------------------------------------------------------------
Static Function _GetDanfe(cAlias, cSerie, cDoc)
Local lRet := .T.
Local oDanfe
Local aTransm   := {}
Local nTipDoc   := 2
Local cReport   := ""
Local cPosCBar  := "1.8;7.3"
Local cPosCBarOf:= ""
Local lAdjustToLegacy:= .T.
Local nSize     := 0
Local oFilial   := FilialHash():New()
Local cIdEnt := GetIdEnt()
Local cCnpj	 := JustChars(oFilial:Get("CNPJ"), "0123456789")
Local cPaperSize := GetProfString(GetPrinterSession(),"PAPERSIZE","1",.T.)
Local cDanfeDir

FreeObj(oFilial)

Private aUf     := {}
Private MAXITEM 	:= 18
Private MAXITEMP2	:= 067
Private nTipoLay 	:= 1 // Retrato (1) ou paisagem (2)
Private lDANFD2 := GetMV("MV_TPDANFE") != 1

// TODO: Receber as configuração de Retrato/Paisagem e a posição do código de Barras - cPosCBar
//

cReport := "Danfe_" + cCnpj + "_" + cSerie + "_" + cDoc
cDanfeDir := "\cache\danfe\" + cReport + ".pdf"

ConOut("cDoc="+cDoc)
ConOut("cSerie="+cSerie)
ConOut("cDanfeDir="+cDanfeDir)
ConOut("cIdEnt=" + cIdEnt)

If !File(cDanfeDir)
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

	// seta tamanho do papel para A4
	fwWriteProfString(GetPrinterSession(),"PAPERSIZE", "9", .T.)
	//fwWriteProfString(GetEnvServer(),"PrinterNameInService", "\\printserver-02\SPCloudPrinter-Color", .T.)
		
	oDanfe 	:= FWMSPrinter():New(cReport, IMP_PDF, lAdjustToLegacy, "\cache\danfe\", .T., , , , , , .F., .F. )
	
	oDanfe:cPathPDF := "\cache\danfe\"
	oDanfe:SetPortrait()
	
	oDanfe:SetResolution(76) //Tamanho estipulado para a Danfe
	oDanfe:SetPaperSize(DMPAPER_A4)
	
	SmDanfeProc(@oDanfe, .T., cIdEnt, .F., @cSerie, @cDoc, @cDoc, @nTipDoc, cPosCBar, cPosCBarOf, @aTransm, .T.)
	nSize := FSeek(oDanfe:nHandle, 0, 2)
	
	oDanfe:Print()
	WaitFGen("\cache\danfe\"+cReport+".PDF", 60, 2)
	//Sleep(2000)
	
	/*
	cFunction := "FILE2PRINTER"
	ConOut( oDanfe:cFilePrint )
	&cFunction.( oDanfe:cFilePrint, "PDF")
	Sleep(2000)
	*/
	FreeObj(oDanfe)
	// Restaura o tamanho do papel
	fwWriteProfString(GetPrinterSession(),"PAPERSIZE", cPaperSize, .T.)
	
Else
	nSize := SmFileSize(cDanfeDir)
EndIf

If !File(cDanfeDir) .Or. nSize <= 1024
	Help(2, "DANFE", "Problemas na geração da DANFE, provavelmente a NF não está autorizada", "Se a NFe estiver autorizada, tente novamente mais tarde")
	FErase(cDanfeDir)
	lRet := .F.
Else
	SmRestResponse('{"content":"' + Encode64(SmMemoRead(cDanfeDir)) + '","fileName":' + SmTrimJson("nfe_" + cSerie + cDoc + ".pdf") + '}')
EndIf

Return lRet

//--------------------------------------------------------------------------------------------------------
 /*{Protheus.doc} GetNFe
 Função usada pelo metodo para obter o XML de uma NFS
 @author Claudio Donizete
 @version 11
 @since 06/11/2015
 @return Nil
 @obs 
 @sample
 ..........
 */
 //--------------------------------------------------------------------------------------------------------
Static Function GetNFe()
Local aPars := POS()
ChkFile("SX6")

Return _GetNFe(aPars[1], aPars[2], aPars[3])

Static Function _GetNFe(cAlias, cSerie, cDoc)
Local cURL      := PadR(GetMv("MV_SPEDURL"),250)
Local oFilial   := FilialHash():New()
Local cIdEnt 	:= GetIdEnt()
Local cCnpj	 	:= JustChars(oFilial:Get("CNPJ"), "0123456789")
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
	Help(2, "XML", "Problemas na geração do XML, provavelmente a NF não está autorizada", "")
	lRet := .F.
Else
	SmRestResponse('{ "content": "' + Encode64(SmMemoRead(cNfeDir)) + '", "fileName":' + SmTrimJson("nfe_" + cSerie + cDoc + ".xml");
		+' }')
	lRet := .T.
EndIf

Return lRet

Static Function POS()
Local aKeys := SmParentKey(ENTITY_ID, "invoice")
Local cChave := arrToKStr(aKeys, "")
Local aRet

dbSelectArea("SF2")
dbSetOrder(1)
If dbSeek(xFilial("SF2") + cChave)
	aRet := {"SF2", Pad(F2_SERIE,3), F2_DOC}
Else
	dbSelectArea("SF1")
	dbSetOrder(1)
	If dbSeek(xFilial("SF1") + cChave) .And. F1_FORMUL == "1" //Se for formulário próprio
		aRet := {"SF1", Pad(F1_SERIE,3), F1_DOC}
	Else
		SMTHROW TYPE "NOTFOUND" ERROR "Registro não encontrado"
	EndIf
Endif

Return aRet