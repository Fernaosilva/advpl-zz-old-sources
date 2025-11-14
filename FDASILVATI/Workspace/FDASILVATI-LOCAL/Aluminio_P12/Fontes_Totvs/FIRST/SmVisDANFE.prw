#include 'totvs.ch'
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.ch"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"
#include "shell.ch"

Function VisualizaDANFE()
Local aXML := XmlNFeSef("1",SF2->F2_SERIE,SF2->F2_DOC, SF2->F2_PESSOA, "3.10", {})
Local cXML
Local oLogger
Local cAviso := ""
Local cErro := ""
Local cAutoriza := "999999999999999"
Local oNF
Local oDanfe 
Local cDate
Local nOrient
Local cLocSaas:= ""

	If !Empty(aXml)
		cXML := XMLFirstToTSS(aXML[2])
	EndIf
	/*If MsgYesNo("Deseja visualizar a prévia do XML da nota?")
		oLogger := Logger():New("Prévia XML")
		oLogger:Put("XML",cXML)
		oLogger:Show()
		oLogger:Finalize()
	EndIf*/
	If !Empty(cXML) .And. MsgYesNo("Deseja visualizar a prévia da DANFE?")
		oNfe := XmlParser(cXML,"_",@cAviso,@cErro)
		If EMPTY(cAviso) .AND. EMPTY(cErro)
			oNF := oNFe:_NFe
			cDate := GetTagValue(cXML, "<dhEmi>")
			If GetMV("MV_TPDANFE") == 1
				oDanfe := TMSPrinter():New("DANFE - Documento Auxiliar da Nota Fiscal Eletrônica")
				oDanfe:Setup()
				ImpDet(@oDanfe,oNFe,cAutoriza,,cDate,,"",2,.T.)
			Else
				If Empty(cLocSaas)
					cLocSaas := "c:\danfe\"
				EndIf
				If !xMakeDir(cLocSaas)
					SmHelp(2, "", "Não foi possível criar o diretório " + cLocSaas, " Verifique o local informado. ")
				Else
					Private MAXITEM 	:= 18
					Private MAXITEMP2	:= 067
					Private nTipoLay 	:= 1 // Retrato (1) ou paisagem (2)
					Private aUf       := {}
					oDanfe := FWMSPrinter():New(SF2->F2_DOC,IMP_PDF , .T., "\spool\", .T., , , , , , .F., )
					oDanfe:cPathPDF := "\spool\"
					nOrient := OrientDanf()
					If nOrient == 1
						oDanfe:SetPortrait()
					ElseIf nOrient == 2
						oDanfe:SetLandscape()		
					EndIf
					SmImpDetD2(@oDanfe,oNFe,cAutoriza,,cDate,,"",2,.T.)
					FClose(oDanfe:nHandle)
					SmProtExec("File2Printer", {"\spool\" + SF2->F2_DOC + ".rel", "PDF"})
					WaitFGen("\spool\" + SF2->F2_DOC + ".PDF", 60, 2)
					CpyS2T("\spool\" + SF2->F2_DOC + ".pdf", cLocSaas)
					If !SmIsHtml()
						ShellExecute("open", cLocSaas + SF2->F2_DOC + ".pdf","","",SW_SHOWNORMAL)
					EndIf	
					FErase("\spool\" + SF2->F2_DOC + ".pdf" )
					FClose(oDanfe:nHandle)
					FErase(oDanfe:cFileName)
					FErase(oDanfe:cFilePrint)
				EndIf
			EndIf
		Else
			SmHELP(2, "ERRDANFE", "Não foi possível gerar a prévia da DANFE", cAviso + " " + cErro)
		EndIf
	EndIf
	
Return

Static Function XMLFirstToTSS(cXML)
Local cRet := ""
Local cAux := ""
Local nY := 1
Local lCSOSN900 := .F.
Local nICMSUFDest := 0
Local nICMSUFRemet := 0
Local nValFCP := 0
Local nProdICM := 0
Local nValIPI := 0
Local nValvICMS := 0
Local nValBCICM := 0
Local nFrete := 0
Local nDesc := 0
Local nOutro := 0
Local nValBICMST := 0 
Local nValICMST := 0
Local _cICMSSN	:= ""

cRet += '<NFe xmlns="http://www.portalfiscal.inf.br/nfe">'
cRet += '<infNFe Id="------ S E M   V A L O R ------" versao="3.10">'
cRet += '<ide>'
cRet += ConverterTag("<cUF>","<cUF>", cXML)
cRet += ConverterTag("<cNF>","<cNF>", cXML)
cRet += ConverterTag("<natOp>","<natOp>", cXML)
cRet += ConverterTag("<indPag>","<indPag>", cXML)
cRet += '<mod>55</mod>'
cRet += ConverterTag("<serie>","<serie>", cXML)
cRet += ConverterTag("<nNF>","<nNF>", cXML)
cRet += ConverterTag("<dhEmi>","<dHEmi>", cXML, .F.) +  '-03:00'/*Criar função para pegar o fuso horário correto*/ +'</dhEmi>'
cRet += ConverterTag("<tpNF>","<tpNF>", cXML)
cRet += ConverterTag("<idDest>","<idDest>", cXML)
cRet += ConverterTag("<cMunFG>","<cMun>", cXML)
cRet += '<tpImp>1</tpImp>'
cRet += ConverterTag("<tpEmis>","<tpNFe>", cXML)
cRet += '<cDV>0</cDV>'
cRet += '<tpAmb>2</tpAmb>'
cRet += '<finNFe>1</finNFe>'
cRet += ConverterTag("<indFinal>","<indFinal>", cXML)
cRet += ConverterTag("<indPres>","<indPres>", cXML)
cRet += '<procEmi>0</procEmi>'
cRet += '<verProc>2.59</verProc>'
cRet += '</ide>'

cRet += '<emit>'
cRet += ConverterTag("<CNPJ>","<CNPJ>", cXML)
cRet += ConverterTag("<xNome>","<Nome>", cXML)
cRet += ConverterTag("<xFant>","<Fant>", cXML)
	cRet += '<enderEmit>'
		cRet += ConverterTag("<xLgr>","<Lgr>", cXML)
		cRet += ConverterTag("<nro>","<nro>", cXML)
		cRet += ConverterTag("<xCpl>","<Cpl>", cXML)
		cRet += ConverterTag("<xBairro>","<Bairro>", cXML)
		cRet += ConverterTag("<cMun>","<cMun>", cXML)
		cRet += ConverterTag("<xMun>","<Mun>", cXML)
		cRet += ConverterTag("<UF>","<UF>", cXML)
		cRet += ConverterTag("<CEP>","<CEP>", cXML)
		cRet += ConverterTag("<cPais>","<cPais>", cXML)
		cRet += ConverterTag("<xPais>","<Pais>", cXML)
		cRet += ConverterTag("<fone>","<fone>", cXML)
	cRet += '</enderEmit>'
cRet += ConverterTag("<IE>","<IE>", cXML)
cRet += ConverterTag("<IEST>","<IEST>", cXML)
cRet += ConverterTag("<CRT>","<CRT>", cXML)
cRet += '</emit>'

cRet += '<dest>'
cRet += ConverterTag("<CPF>","<CPF>", cXML, .T., "<dest>", "</dest>")
cRet += ConverterTag("<CNPJ>","<CNPJ>", cXML, .T., "<dest>", "</dest>")
cRet += ConverterTag("<xNome>","<Nome>", cXML, .T., "<dest>", "</dest>")
	cRet += '<enderDest>'
		cRet += ConverterTag("<xLgr>","<Lgr>", cXML, .T., "<dest>", "</dest>")
		cRet += ConverterTag("<nro>","<nro>", cXML, .T., "<dest>", "</dest>")
		cRet += ConverterTag("<xCpl>","<Cpl>", cXML, .T., "<dest>", "</dest>")
		cRet += ConverterTag("<xBairro>","<Bairro>", cXML, .T., "<dest>", "</dest>")
		cRet += ConverterTag("<cMun>","<cMun>", cXML, .T., "<dest>", "</dest>")
		cRet += ConverterTag("<xMun>","<Mun>", cXML, .T., "<dest>", "</dest>")
		cRet += ConverterTag("<UF>","<UF>", cXML, .T., "<dest>", "</dest>")
		cRet += ConverterTag("<CEP>","<CEP>", cXML, .T., "<dest>", "</dest>")
		cRet += ConverterTag("<cPais>","<cPais>", cXML, .T., "<dest>", "</dest>")
		cRet += ConverterTag("<xPais>","<Pais>", cXML, .T., "<dest>", "</dest>")
		cRet += ConverterTag("<fone>","<fone>", cXML, .T., "<dest>", "</dest>")
	cRet += '</enderDest>'
cRet += ConverterTag("<indIEDest>","<indIEDest>", cXML, .T., "<dest>", "</dest>")
cRet += ConverterTag("<IE>","<IE>", cXML, .T., "<dest>", "</dest>")
cRet += ConverterTag("<IM>","<IM>", cXML, .T., "<dest>", "</dest>")
cRet += ConverterTag("<email>","<EMAIL>", cXML, .T., "<dest>", "</dest>")
cRet += '</dest>'

While AT('<det nItem="' + cValToChar(nY) + '">',cXML) > 0
	cRet += '<det nItem="' + cValToChar(nY) + '">'
	cRet += '<prod>'
		cRet += ConverterTag("<cProd>","<cProd>", cXML, .T., '<det nItem="' + cValToChar(nY) + '">')
		cRet += '<cEAN/>'
		cRet += ConverterTag("<xProd>","<Prod>", cXML, .T., '<det nItem="' + cValToChar(nY) + '">')
		cRet += ConverterTag("<NCM>","<NCM>", cXML, .T., '<det nItem="' + cValToChar(nY) + '">')
		cRet += ConverterTag("<CFOP>","<CFOP>", cXML, .T., '<det nItem="' + cValToChar(nY) + '">')
		cRet += ConverterTag("<uCom>","<uCom>", cXML, .T., '<det nItem="' + cValToChar(nY) + '">')
		cRet += ConverterTag("<qCom>","<qCom>", cXML, .T., '<det nItem="' + cValToChar(nY) + '">',,"@Z 999999999.9999")
		cRet += ConverterTag("<vUnCom>","<vUnCom>", cXML, .T., '<det nItem="' + cValToChar(nY) + '">')
		cRet += ConverterTag("<vProd>","<vProd>", cXML, .T., '<det nItem="' + cValToChar(nY) + '">')
		cRet += '<cEANTrib/>'
		cRet += ConverterTag("<uTrib>","<uTrib>", cXML, .T., '<det nItem="' + cValToChar(nY) + '">')
		cRet += ConverterTag("<qTrib>","<qTrib>", cXML, .T., '<det nItem="' + cValToChar(nY) + '">',,"@Z 999999999.9999")
		cRet += ConverterTag("<vUnTrib>","<vUnTrib>", cXML, .T., '<det nItem="' + cValToChar(nY) + '">')
		cRet += ConverterTag("<vFrete>","<vFrete>", cXML, .T., '<det nItem="' + cValToChar(nY) + '">')
		cRet += ConverterTag("<vDesc>","<vDesc>", cXML, .T., '<det nItem="' + cValToChar(nY) + '">')
		cRet += ConverterTag("<vOutro>","<vOutro>", cXML, .T., '<det nItem="' + cValToChar(nY) + '">')
		cRet += ConverterTag("<indTot>","<indTot>", cXML, .T., '<det nItem="' + cValToChar(nY) + '">')
		cAux := QuebraXML(cXML, '<det nItem="' + cValToChar(nY) + '">', '</prod>')
		If FindTag(cAux, "<med>", '<prod>', '</med>')
			cRet += '<med>'
				cRet += ConverterTag("<nLote>","<Lote>", cAux)
				cRet += ConverterTag("<qLote>","<qLote>", cAux)
				cRet += ConverterTag("<dFab>","<dtFab>", cAux)
				cRet += ConverterTag("<dVal>","<dtVal>", cAux)
				cRet += ConverterTag("<vPMC>","<vPMC>", cAux)
			cRet += '</med>'
		EndIF
		nProdICM += VAL(GetTagValue(cAux, "<vProd>"))
		nFrete += VAL(GetTagValue(cAux, "<vFrete>"))
		nDesc += VAL(GetTagValue(cAux, "<vDesc>"))
		nOutro += VAL(GetTagValue(cAux, "<vOutro>"))
	cRet += '</prod>'
	cRet += '<imposto>'
	lCSOSN900 := FindTag(cXML, "<CSOSN>900</CSOSN>", '<det nItem="' + cValToChar(nY) + '">', '</det>')
	If FindTag(cXML, "<codigo>ICMSSN</codigo>", '<det nItem="' + cValToChar(nY) + '">', '</det>') .AND. !lCSOSN900
		cRet += '<ICMS>'
			cAux := QuebraXML(cXML, '<det nItem="' + cValToChar(nY) + '">', '</det>')
			_cICMSSN := 'ICMSSN' + GetTagValue(cAux, "<CSOSN>")
			cRet += '<' + _cICMSSN + '>'
				cRet += ConverterTag("<orig>","<orig>", cXML, .T., '<det nItem="' + cValToChar(nY) + '">', '</det>')
				cRet += ConverterTag("<CSOSN>","<CSOSN>", cXML, .T., '<det nItem="' + cValToChar(nY) + '">', '</det>')
				//ICMS ST
				If FindTag(cXML, "<codigo>ICMSST</codigo>", '<det nItem="' + cValToChar(nY) + '">', '</det>')
					cRet += ConverterTag("<modBCST>","<modBCST>", cAux)
					cRet += ConverterTag("<vBCST>","<vBCST>", cAux)
					cRet += ConverterTag("<pICMSST>","<pICMSST>", cAux)
					cRet += ConverterTag("<vICMSST>","<vICMSST>", cAux)
					nValBICMST += VAL(GetTagValue(cAux, "<vBCST>"))
					nValICMST += Val(GetTagValue(cAux, "<vICMSST>"))
				EndIf
				
			cRet += '</' + _cICMSSN + '>'
		cRet += '</ICMS>'
	ELseIf FindTag(cXML, "<codigo>ICMS</codigo>", '<det nItem="' + cValToChar(nY) + '">', '</det>') .OR. lCSOSN900
		cAux := QuebraXML(cXML, '<det nItem="' + cValToChar(nY) + '">', '</det>')
		cRet += '<ICMS>'
			If !lCSOSN900
				cAux := QuebraXML(cAux, '<codigo>ICMS</codigo>', '</Tributo>')
				cRet += '<ICMS00>'
				cRet += ConverterTag("<orig>","<orig>", cAux)
				cRet += ConverterTag("<CST>","<CST>", cAux)
				cRet += ConverterTag("<modBC>","<modBC>", cAux)
				cRet += ConverterTag("<vBC>","<vBC>", cAux)
				cRet += ConverterTag("<pICMS>","<aliquota>", cAux)
				cRet += ConverterTag("<vICMS>","<valor>", cAux)
				 
				//ICMS ST
				If FindTag(cXML, "<codigo>ICMSST</codigo>", '<det nItem="' + cValToChar(nY) + '">', '</det>')
					cAux2 := QuebraXML(cXML, '<det nItem="' + cValToChar(nY) + '">', '</det>')
					cAux3 := QuebraXML(cAux2, '<codigo>ICMSST</codigo>', '</imposto>')
					cRet += ConverterTag("<modBCST>","<modBC>", cAux3)
					cRet += ConverterTag("<vBCST>","<vBC>", cAux3)
					cRet += ConverterTag("<pICMSST>","<aliquota>", cAux3)
					cRet += ConverterTag("<vICMSST>","<valor>", cAux3)
					nValBICMST += VAL(GetTagValue(cAux3, "<vBC>"))
					nValICMST += Val(GetTagValue(cAux3, "<valor>"))
				EndIf
				
				nValBCICM += VAL(GetTagValue(cAux, "<vBC>"))
				nValvICMS += VAL(GetTagValue(cAux, "<valor>"))
				cRet += '</ICMS00>'
				
			Else
				cAux := QuebraXML(cAux, '<codigo>ICMSSN</codigo>', '</Tributo>')
				cRet += '<ICMSSN900>'
					cRet += ConverterTag("<orig>","<orig>", cAux)
					cRet += ConverterTag("<CSOSN>","<CSOSN>", cAux)
					cRet += ConverterTag("<modBC>","<modBC>", cAux)
					cRet += ConverterTag("<vBC>","<vBC>", cAux)
					cRet += ConverterTag("<pICMS>","<pICMS>", cAux, .T. ,"" , "" ,"@Z 999999999.9999")
					cRet += ConverterTag("<vICMS>","<vICMS>", cAux)
					cRet += ConverterTag("<modBCST>","<modBCST>", cAux)
					cRet += ConverterTag("<vBCST>","<vBCST>", cAux)
					cRet += ConverterTag("<pICMSST>","<pICMSST>", cAux)
					cRet += ConverterTag("<vICMSST>","<vICMSST>", cAux)
					cRet += ConverterTag("<pCredSN>","<pCredSN>", cAux, .T. ,"" , "" ,"@Z 999999999.9999")
					cRet += ConverterTag("<vCredICMSSN>","<vCredICMSSN>", cAux)
					nValBCICM += VAL(GetTagValue(cAux, "<vBC>"))
					nValvICMS += VAL(GetTagValue(cAux, "<vICMS>"))
					nValBICMST += VAL(GetTagValue(cAux, "<vBCST>"))
					nValICMST += Val(GetTagValue(cAux, "<vICMSST>"))
					
				cRet += '</ICMSSN900>'
			EndIf
		cRet += '</ICMS>'
	EndIf

	If FindTag(cXML, "<codigo>IPI</codigo>", '<det nItem="' + cValToChar(nY) + '">', '</det>')
		cRet += '<IPI>'
		cRet += ConverterTag("<cEnq>","<cEnq>", cXML, .T., '<det nItem="' + cValToChar(nY) + '">', '</det>')
		cAux := QuebraXML(cXML, '<det nItem="' + cValToChar(nY) + '">', '</det>')
		cAux := QuebraXML(cAux, '<codigo>IPI</codigo>', '</imposto>')
		cRet += '<IPITrib>'
			cRet += ConverterTag("<CST>","<CST>", cAux)
			cRet += ConverterTag("<vBC>","<vBC>", cAux)
			cRet += ConverterTag("<pIPI>","<aliquota>", cAux, .T., , , "@Z 999999999.9999")
			If !EMPTY(ConverterTag("<vIPI>","<vlTrib>", cAux, .T., , , "@Z 999999999.9999"))
				cRet += ConverterTag("<vIPI>","<vlTrib>", cAux, .T., , , "@Z 999999999.9999")
			Else
				cRet += ConverterTag("<vIPI>","<valor>", cAux, .T. , , , "@Z 999999999.99")
				nValIPI += VAL(GetTagValue(cAux, "<valor>"))
			EndIf
		cRet += '</IPITrib>'
		cRet += '</IPI>'
	EndIf
	If FindTag(cXML, "<codigo>ISS</codigo>", '<det nItem="' + cValToChar(nY) + '">', '</det>')
		cRet += '<ISSQN>'
			cAux := QuebraXML(cXML, '<det nItem="' + cValToChar(nY) + '">', '</det>')
			cAux := QuebraXML(cAux, '<codigo>ISS</codigo>', '</cpl>')
			cRet += ConverterTag("<vBC>","<vBC>", cAux)
			cRet += ConverterTag("<vAliq>","<aliquota>", cAux,.T., , ,"@Z 999999999.9999")
			cRet += ConverterTag("<vISSQN>","<Valor>", cAux, .T. , , ,"@Z 999999999.99")
			cRet += ConverterTag("<cMunFG>","<cmunfg>", cAux)
			cRet += '<cListServ/>'
			cRet += ConverterTag("<indISS>","<Indiss>", cAux)
			cRet += ConverterTag("<cMun>","<cmunInc>", cAux)
			cRet += ConverterTag("<cPais>","<codpais>", cAux)
			cRet += ConverterTag("<indIncentivo>","<incentivo>", cAux)
		cRet += '</ISSQN>'
	EndIf
	
	If FindTag(cXML, "<codigo>PIS</codigo>", '<det nItem="' + cValToChar(nY) + '">', '</det>')
		
	Else
		cRet += '<PIS>'
			cRet += '<PISNT>'
				cRet += '<CST>08</CST>'
			cRet += '</PISNT>'
		cRet += '</PIS>'
	EndIf
	
	If FindTag(cXML, "<codigo>COFINS</codigo>", '<det nItem="' + cValToChar(nY) + '">', '</det>')
	
	Else
		cRet += '<COFINS>
			cRet += '<COFINSNT>
				cRet += '<CST>08</CST>
			cRet += '</COFINSNT>
		cRet += '</COFINS>
	EndIf
	
	If FindTag(cXML, "<codigo>ICMSUFDest</codigo>", '<det nItem="' + cValToChar(nY) + '">', '</det>')
		cRet += '<ICMSUFDest>'
			cAux := QuebraXML(cXML, '<det nItem="' + cValToChar(nY) + '">', '</det>')
			cAux := QuebraXML(cAux, '<codigo>ICMSUFDest</codigo>', '</Tributo>')
			cRet += ConverterTag("<vBCUFDest>","<VBC>", cAux)
			cRet += ConverterTag("<pFCPUFDest>","<pFCPUF>", cAux,.T.,,,"@Z 999999999.9999")
			cRet += ConverterTag("<pICMSUFDest>","<Aliquota>", cAux,.T.,,,"@Z 999999999.9999")
			cRet += ConverterTag("<pICMSInter>","<AliquotaInter>", cAux,.T.,,,"@Z 999999999.99")
			cRet += ConverterTag("<pICMSInterPart>","<pICMSInter>", cAux,.T.,,,"@Z 999999999.9999")
			cRet += ConverterTag("<vFCPUFDest>","<ValorFCP>", cAux)
			cRet += ConverterTag("<vICMSUFDest>","<ValorICMSDes>", cAux)
			cRet += ConverterTag("<vICMSUFRemet>","<ValorICMSRem>", cAux)
		cRet += '</ICMSUFDest>'
		nICMSUFDest += VAL(GetTagValue(cAux, "<ValorICMSDes>"))
		nICMSUFRemet += VAL(GetTagValue(cAux, "<ValorICMSRem>"))
		nValFCP += VAL(GetTagValue(cAux, "<ValorFCP>"))
	EndIf
	
	cRet += '</imposto>'
	
	If FindTag(cXML, "<infadprod>", '<det nItem="' + cValToChar(nY) + '">', '</det>')
		cAux := QuebraXML(cXML, '<det nItem="' + cValToChar(nY) + '">', '</det>')
		cRet += ConverterTag("<infadprod>","<infadprod>", cAux)
	EndIf
	
	cRet += '</det>'
	nY++
End

cRet += '<total>'
	cRet += '<ICMSTot>'
	cRet += '<vBC>' + IIF(EMPTY(nValBCICM),'0',ALLTRIM(TRANSFORM(nValBCICM, "@Z 999999999.99"))) + '</vBC>'
	cRet += '<vICMS>' + IIF(EMPTY(nValvICMS),'0',ALLTRIM(TRANSFORM(nValvICMS, "@Z 999999999.99"))) + '</vICMS>'
	cRet += '<vICMSDeson>0</vICMSDeson>'
	cRet += '<vFCPUFDest>' + IIF(EMPTY(nValFCP),'0',ALLTRIM(TRANSFORM(nValFCP, "@Z 999999999.99"))) + '</vFCPUFDest>'
	cRet += '<vICMSUFDest>' + IIF(EMPTY(nICMSUFDest),'0',ALLTRIM(TRANSFORM(nICMSUFDest, "@Z 999999999.99"))) + '</vICMSUFDest>'
	cRet += '<vICMSUFRemet>' + IIF(EMPTY(nICMSUFRemet),'0',ALLTRIM(TRANSFORM(nICMSUFRemet, "@Z 999999999.99"))) + '</vICMSUFRemet>'
	cRet += '<vBCST>' + IIF(EMPTY(nValBICMST),'0',ALLTRIM(TRANSFORM(nValBICMST, "@Z 999999999.99"))) + '</vBCST>'
	cRet += '<vST>' + IIF(EMPTY(nValICMST),'0',ALLTRIM(TRANSFORM(nValICMST, "@Z 999999999.99"))) + '</vST>'
	If EMPTY(nProdICM)
		cRet += '<vProd>' + ALLTRIM(TRANSFORM(SF2->F2_VALBRUT, "@Z 999999999.99")) + '</vProd>' //Não pode ser 0
	Else
		cRet += '<vProd>' + ALLTRIM(TRANSFORM(nProdICM, "@Z 999999999.99")) + '</vProd>'
	EndIf
	cRet += '<vFrete>' + IIF(EMPTY(nFrete),'0',ALLTRIM(TRANSFORM(nFrete, "@Z 999999999.99"))) + '</vFrete>'
	cRet += '<vSeg>0</vSeg>'
	cRet += '<vDesc>' + IIF(EMPTY(nDesc),'0',ALLTRIM(TRANSFORM(nDesc, "@Z 999999999.99"))) + '</vDesc>'
	cRet += '<vII>0</vII>'
	cRet += '<vIPI>' + IIF(EMPTY(nValIPI),'0',ALLTRIM(TRANSFORM(nValIPI, "@Z 999999999.99"))) + '</vIPI>'
	cRet += '<vPIS>0</vPIS>'
	cRet += '<vCOFINS>0</vCOFINS>'
	cRet += '<vOutro>' + IIF(EMPTY(nOutro),'0',ALLTRIM(TRANSFORM(nOutro, "@Z 999999999.99"))) + '</vOutro>'
	If ConverterTag("<vNF>","<vNF>", cXML, .T., '<total>', '</total>', "@Z 999999999.99") == "<vNF>0</vNF>"
		cRet += '<vNF>' +  ALLTRIM(TRANSFORM(SF2->F2_VALBRUT, "@Z 999999999.99")) + '</vNF>' //Não pode ser 0
	Else
		cRet += ConverterTag("<vNF>","<vNF>", cXML, .T., '<total>', '</total>', "@Z 999999999.99")
	EndIf
	cRet += '</ICMSTot>'
cRet += '</total>'
cRet += '<transp>'
cRet += ConverterTag("<modFrete>","<modFrete>", cXML, .T., '<transp>', '</transp>')
If FindTag(cXML, "<transporta>", '<transp>', '</transp>')
	cRet += '<transporta>'
		cAux := QuebraXML(cXML, '<transporta>', '</transporta>')
		cRet += ConverterTag("<CNPJ>","<CNPJ>", cAux)
		cRet += ConverterTag("<xNome>","<Nome>", cAux)
		cRet += ConverterTag("<IE>","<IE>", cAux)
		cRet += ConverterTag("<xEnder>","<Ender>", cAux)
		cRet += ConverterTag("<xMun>","<Mun>", cAux)
		cRet += ConverterTag("<UF>","<UF>", cAux)
	cRet += '</transporta>'
EndIf

If FindTag(cXML, "<vol>",'<transp>', '</transp>')
	cRet += '<vol>
		cAux := QuebraXML(cXML, '<vol>', '</vol>')
		cRet += ConverterTag("<qVol>","<qVol>", cAux)
		cRet += ConverterTag("<esp>","<esp>", cAux)
		cRet += ConverterTag("<marca>","<marca>", cAux)
		cRet += ConverterTag("<nVol>","<nVol>", cAux)
		cRet += ConverterTag("<pesoL>","<pesoL>", cAux)
		cRet += ConverterTag("<pesoB>","<pesoB>", cAux)
	cRet += '</vol>
EndIf
cRet += '</transp>'
cRet += '<cobr>'

If CountTag(cXML, '<dup>') == 0
	cRet += '<dup>'
		cRet += "<nDup>0</nDup>"
		cRet += "<dVenc>" + cValToChar(Year(Date())) + "-" + cValToChar(Month(Date())) + "-" + cValToChar(Day(Date())) +"</dVenc>"
		cRet += "<vDup>0</vDup>"
	cRet += '</dup>'
Else
	cAux := QuebraXML(cXML, '<cobr>', '</cobr>')
	cAux := STRTRAN(cAux, '<dtVenc>' , '<dVenc>')
	cAux := STRTRAN(cAux, '</dtVenc>' , '</dVenc>')
	cAux := STRTRAN(cAux, '<Dup>' , '<nDup>')
	cAux := STRTRAN(cAux, '</Dup>' , '</nDup>')
	cRet += cAux
EndIf
cRet += '</cobr>'
cRet += '<infAdic>'
cRet += ConverterTag("<infCpl>","<Cpl>", cXML, .T., '<infAdic>', '</infAdic>')
cRet += '</infAdic>'

If EMPTY(GetTagValue(cXML,"<Pedido>"))
	cRet += '<compra/>'
EndIf

cRet += '</infNFe>'
cRet += '</NFe>'

Return	EncodeUTF8(SmNoAcento(cRet))

Static Function ConverterTag(cTagTSS, cTagFIRST, cXMLFIRST, lCloseTag, cTagIni, cTagFim, cMask, nPos)
Local cRet := ""
Local cAux := LEFT(cTagFIRST,1) + "/" + SUBSTR(cTagFIRST,2)
Local cAux2 := ""
Local nAux := 0
DEFAULT lCloseTag := .T.
DEFAULT cTagIni := ""
DEFAULT cTagFim := ""
DEFAULT cMask := ""
DEFAULT nPos := 1

If lCloseTag
	cAux2 := LEFT(cTagTSS,1) + "/" + SUBSTR(cTagTSS,2)
EndIf

If !EMPTY(cTagIni)
	cXMLFIRST := SUBSTR(cXMLFIRST, SmAT(cTagIni, cXMLFIRST, nPos) + LEN(cTagIni))
EndIf

If !EMPTY(cTagFim)
	cXMLFIRST := SUBSTR(cXMLFIRST, 1, SmAT(cTagFim, cXMLFIRST, nPos) + LEN(cTagFim))
EndIf

If EMPTY(cMask)
	cRet := ALLTRIM(SUBSTR(cXMLFIRST, SmAT(cTagFIRST, cXMLFIRST, nPos) + LEN(cTagFIRST),;
				 SmAT(cAux, cXMLFIRST, nPos) - (SmAT(cTagFIRST, cXMLFIRST, nPos) + LEN(cTagFIRST))))
Else
	nAux := VAL(SUBSTR(cXMLFIRST, SmAT(cTagFIRST, cXMLFIRST) + LEN(cTagFIRST),;
				 SmAT(cAux, cXMLFIRST, nPos) - (SmAT(cTagFIRST, cXMLFIRST, nPos) + LEN(cTagFIRST))))
	If !EMPTY(nAux)
		cRet := ALLTRIM(TRANSFORM(nAux ,cMask))
	Else
		cRet := SUBSTR(cXMLFIRST, SmAT(cTagFIRST, cXMLFIRST, nPos) + LEN(cTagFIRST),;
				 SmAT(cAux, cXMLFIRST, nPos) - (SmAT(cTagFIRST, cXMLFIRST, nPos) + LEN(cTagFIRST)))
	EndIf
EndIf

cRet := SmXmlScape(cRet)
cRet := cTagTSS + cRet + cAux2

Return cRet

Static Function FindTag(cXML, cTag, cTagInicio, cTagFim)
cXML := SUBSTR(cXML, AT(cTagInicio, cXML))
cXML := SUBSTR(cXML, 1, AT(cTagFim, cXML) + LEN(cTagFim))

Return (AT(cTag, cXML) > 0)

Static Function QuebraXML(cXML, cTagIni, cTagFim, nPos)
DEFAULT nPos := 1

cXML := SUBSTR(cXML, SmAT(cTagIni, cXML, nPos) + LEN(cTagIni))
cXML := SUBSTR(cXML, 1, SmAT(cTagFim, cXML, nPos) - 1)

Return cXML

Static Function GetTagValue(cXML, cTag)
Local cRet
Local cAux := LEFT(cTag,1) + "/" + SUBSTR(cTag,2)

cRet := SUBSTR(cXML, AT(cTag, cXML) + LEN(cTag), AT(cAux, cXML) - (AT(cTag, cXML) + LEN(cTag)))

Return cRet

Static Function CountTag(cXML, cTag)
Local nRet := 0

While AT(cTag, cXML) > 0
	nRet++
	cXML := SUBSTR(cXML, AT(cTag, cXML) + LEN(cTag))
End

Return nRet