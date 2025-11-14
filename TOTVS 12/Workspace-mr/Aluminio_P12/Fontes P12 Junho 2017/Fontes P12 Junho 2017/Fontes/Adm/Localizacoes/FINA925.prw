#include "Protheus.ch"
#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "FONT.CH"
#Include "RPTDEF.CH"
#include "FINA925.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³FINA925   ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion ³Retenciones e Informacion de Pagos                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ Financiero                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                         ACTUALIZACIONES                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Fecha    ³ Comentario                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³M.Camargo   ³13/12/2016³Mod func OBTORDPAGO uso de FWTemporaryTable     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FINA925()
Local aSays			:={} 
Local aButtons	   	:={}
Local cPerg			:= "FINA925"
Local nOpca			:=  0

Private oBrowse      := Nil
Private aTmpArea    	:= {}  
Private aVendors     := {}
Private aLogErr      := {}
Private nMesIni      := ""
Private nMesFin      := ""
Private nAnoFis      := ""
Private cDir         := &(SuperGetmv( "MV_CFDRETP" , .F. , "GetSrvProfString('startpath','')+'\cfd\retPagos\'" ))
Private lEnvMail     := .F.
Private lEnvTimb     := .F.
Private lFiltrar     := .F.
Private nDecs        := 2
Private nMoneda      := 1
Private cXml         := '<?xml version="1.0" encoding="UTF-8"?>' + CRLF
Private cNodoSup     := '<#cNomNodo# #cValNodo#>' + CRLF
Private cNodoInf     := '<#cNomNodo# #cValNodo#/>' + CRLF
Private cIniNodo     := '<#cNomNodo#>' + CRLF
Private cFinNodo     := '</#cNomNodo#>' + CRLF
Private cPictNum     := "@E 99999999999999.99"
Private cPictVer     := "@E 99.9"
Private cPictInt     := "@E 9999"
Private nTipPago     := 0
Private dFchIni      := CTOD("")
Private dFchFin      := CTOD("")
Private cNoCert 		:= SuperGetMv("MV_CFDI_CS",,"")
Private cCertif 		:= LeeCert()
Private cRetIVA      := SuperGetMv("MV_RETIVAM",,"")
Private cRetISR      := SuperGetMv("MV_RETISR",,"")  
Private cRetIEPS     := SuperGetMv("MV_RETIEPS",,"")
Private cTimeZone    := Alltrim(SuperGetMv("MV_RETZONE",,"-06:00"))
Private oTmpTable	:= Nil

	Pergunte( cPerg, .F. )
	aAdd(aSays,OemToAnsi( STR0001) ) 
	aAdd(aButtons, { 5,.T.,{ || Pergunte(cPerg,.T. ) } } )
	aAdd(aButtons, { 1,.T.,{ |o| IIf(ParamOK(),(nOpcA := 1, o:oWnd:End()),) }} )
	aAdd(aButtons, { 2,.T.,{ |o| nOpca := 2,o:oWnd:End() }} )             
	FormBatch( oemtoansi(STR0002), aSays , aButtons )

	If nOpca == 1
		aVendors  := GetVendor(MV_PAR01)
		nMesIni   := MV_PAR02
		nMesFin   := MV_PAR03
		nAnoFis   := MV_PAR04
		nTipPago  := MV_PAR05
		dFchIni   := MV_PAR06
		dFchFin   := MV_PAR07
		lEnvMail  := IIf(MV_PAR08 == 1, .T., .F.) 
		lEnvTimb  := IIf(MV_PAR09 == 1, .T., .F.)
		lFiltrar  := IIf(MV_PAR10 == 1, .T., .F.)
		Processa({ || ObtOrdPago() })
		If oTmpTable <> Nil // MC
			oTmpTable:Delete()
      EndIF			
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³ObtOrdPago³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion ³Monta pantalla con las ordenes de pago                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ObtOrdPago()
Local cOrdAnt    := ""
Local cQuery     := ""
Local aCampos    := {} // Crea estructura
Local aCpos      := {} // Crea encabezado
Local nTB        := 0
Local nTR        := 0 
Local nDe        := 0
Local nRe        := 0 
Local nI         := 0

Private cMarcaTR := ""
Private cCadastro	:= ""
Private cArqTRB   := CriaTrab(Nil, .F.)
Private cArqTmp  := ""
Private lInverte := .F.
Private aRotina  := ""
	
	// Estructura tabla temporal
	AADD(aCampos,{ "MARK",      "C", 2,  0 })
	AADD(aCampos,{ "FILIAL", "C", TamSX3("EK_FILIAL")[1], TamSX3("EK_FILIAL")[2] })
	AADD(aCampos,{ "PROVEEDOR", "C", TamSX3("EK_FORNECE")[1], TamSX3("EK_FORNECE")[2] })
	AADD(aCampos,{ "SUCURSAL",  "C", TamSX3("EK_LOJA")[1],    TamSX3("EK_LOJA")[2] })
	AADD(aCampos,{ "NUMERO",    "C", TamSX3("EK_ORDPAGO")[1], TamSX3("EK_ORDPAGO")[2] })
	AADD(aCampos,{ "TOTALBRUT", "N", 17, nDecs})
	AADD(aCampos,{ "TOTALDESC", "N", 17, nDecs})
	AADD(aCampos,{ "TOTALREDU", "N", 17, nDecs })
	AADD(aCampos,{ "TOTALNETO", "N", 17, nDecs })
	AADD(aCampos,{ "EMISION",   "D", 8,  0 })
	AADD(aCampos,{ "XML",  "C", 60,  0 })
	
	cArqTmp  := CriaTrab(aCampos, .F.) // MC
	
	// Estructura encabezado
	AADD(aCpos,{ "MARK",      "", "" })
	AADD(aCpos,{ "FILIAL", "", OemToAnsi(STR0063) })
	AADD(aCpos,{ "PROVEEDOR", "", OemToAnsi(STR0007) })
	AADD(aCpos,{ "SUCURSAL",  "", OemToAnsi(STR0008) })
	AADD(aCpos,{ "NUMERO",    "", OemToAnsi(STR0006) })
	AADD(aCpos,{ "TOTALBRUT", "", OemToAnsi(STR0009),PesqPict("SEK","EK_VALOR",17,1) })
	AADD(aCpos,{ "TOTALDESC", "", OemToAnsi(STR0010),PesqPict("SEK","EK_VALOR",17,1) })
	AADD(aCpos,{ "TOTALREDU", "", OemToAnsi(STR0011),PesqPict("SEK","EK_VALOR",17,1) })
	AADD(aCpos,{ "TOTALNETO", "", OemToAnsi(STR0012),PesqPict("SEK","EK_VALOR",17,1) })
	AADD(aCpos,{ "EMISION",   "", OemToAnsi(STR0013) })
	AADD(aCpos,{ "XML",  "", OemToAnsi(STR0058) })
		
	cQuery:= " SELECT * FROM " + RetSqlName("SEK") + " WHERE"
	cQuery+= " ("
	For nI := 1 To Len(aVendors)
		cQuery+= " (EK_FORNECE = '" + Alltrim(aVendors[nI][1]) + "'" 
		cQuery+= " AND EK_LOJA = '" + Alltrim(aVendors[nI][2]) + "')"
		If nI != Len(aVendors)
			cQuery+= " OR"
		EndIf
	Next
	cQuery+= " ) AND EK_EMISSAO BETWEEN '" + DTOS(dFchIni) + "' AND '" + DTOS(dFchFin) + "'"
	cQuery+= " AND EK_CANCEL = 'F' "
	cQuery+= " AND D_E_L_E_T_ <> '*'"
	If lFiltrar
		cQuery+= " AND EK_XMLRET = ''"
	EndIf
	cQuery+= " ORDER BY EK_FORNECE, EK_LOJA, EK_ORDPAGO DESC"
	cQuery:= ChangeQuery(cQuery)
	MsAguarde({ | | dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cArqTRB, .F., .T.)},OemToAnsi(STR0005),OemToAnsi(STR0004))
	
	oTmpTable := FWTemporaryTable():New(cArqTmp)//MC
	oTmpTable:SetFields( aCampos ) //MC	
	oTmpTable:AddIndex("IN1", {"PROVEEDOR","SUCURSAL","NUMERO"}) //MC
	oTmpTable:Create() // mc
	
	ProcRegua((cArqTRB)->(RecCount()))
	While !(cArqTRB)->(EOF())
		IncProc(STR0005)	
		
		Reclock((cArqTmp),.T.)
			(cArqTmp)->NUMERO     := (cArqTRB)->EK_ORDPAGO
			(cArqTmp)->PROVEEDOR  := (cArqTRB)->EK_FORNECE
			(cArqTmp)->SUCURSAL   := (cArqTRB)->EK_LOJA
			(cArqTmp)->EMISION    := STOD((cArqTRB)->EK_EMISSAO)
			(cArqTmp)->XML   := (cArqTRB)->EK_XMLRET
			(cArqTmp)->FILIAL   := (cArqTRB)->EK_FILIAL
			
			nTB		:= 0
			nTR		:= 0
			nDe		:= 0
			nRe		:= 0
			cOrdAnt	:= (cArqTRB)->EK_ORDPAGO
			Do While (cArqTRB)->EK_ORDPAGO == cOrdAnt .And. !(cArqTRB)->(EOF())
			
				If (cArqTRB)->EK_TIPODOC = "TB"		
					If Alltrim((cArqTRB)->EK_TIPO)$("PA"+MV_CPNEG)
						nDe	+=	IIf(nMoneda==1,(cArqTRB)->EK_VLMOED1,xMoeda((cArqTRB)->EK_VALOR,Max(Val((cArqTRB)->EK_MOEDA),1),nMoneda,(cArqTRB)->EK_DTDIGIT,nDecs+1))
					Elseif (cArqTRB)->EK_TIPO $ MVABATIM
						nRe	+=	IIf(nMoneda==1,(cArqTRB)->EK_VLMOED1,xMoeda((cArqTRB)->EK_VALOR,Max(Val((cArqTRB)->EK_MOEDA),1),nMoneda,(cArqTRB)->EK_DTDIGIT,nDecs+1))
					Else
						nTB	+=	IIf(nMoneda==1,(cArqTRB)->EK_VLMOED1,xMoeda((cArqTRB)->EK_VALOR,Max(Val((cArqTRB)->EK_MOEDA),1),nMoneda,(cArqTRB)->EK_DTDIGIT,nDecs+1))
				   		nDe += IIf(nMoneda==1,(cArqTRB)->EK_DESCONT,xMoeda((cArqTRB)->EK_DESCONT,Max(Val((cArqTRB)->EK_MOEDA),1),nMoneda,(cArqTRB)->EK_DTDIGIT,nDecs+1))
					Endif
				ElseIf (cArqTRB)->EK_TIPODOC=="RG"
					nTR	+=	IIf(nMoneda==1,(cArqTRB)->EK_VLMOED1,xMoeda((cArqTRB)->EK_VALOR,Max(Val((cArqTRB)->EK_MOEDA),1),nMoneda,(cArqTRB)->EK_DTDIGIT,nDecs+1))
				Elseif (cArqTRB)->EK_TIPODOC=="PA"
					nTB	+= IIf(nMoneda==1,(cArqTRB)->EK_VLMOED1,xMoeda((cArqTRB)->EK_VALOR,Max(Val((cArqTRB)->EK_MOEDA),1),nMoneda,(cArqTRB)->EK_DTDIGIT,nDecs+1))
				Elseif (cArqTRB)->EK_TIPODOC=="DE"
					nTB	+= IIf(nMoneda==1,(cArqTRB)->EK_VLMOED1,xMoeda((cArqTRB)->EK_VALOR,Max(Val((cArqTRB)->EK_MOEDA),1),nMoneda,(cArqTRB)->EK_DTDIGIT,nDecs+1))			
				EndIf
				
				(cArqTRB)->(dbSkip())	
			EndDo	   	
	
			(cArqTmp)->TOTALBRUT  += nTB
			(cArqTmp)->TOTALNETO  += (nTB-nTR-nDe-nRe)
			(cArqTmp)->TOTALDESC  += nDe
			(cArqTmp)->TOTALREDU  += nRe
		MsUnlock()
					
	EndDo
	
	aRotina := MenuDef()
	cMarcaTR := GetMark()
	MarkBrow(cArqTmp,"MARK","XML",aCpos,,cMarcaTR,,,,,Nil )
		
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³MenuDef   ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion ³Menu de opciones                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()
Local aRotina := {}

	aRotina := {{ OemToAnsi(STR0014),'Processa({ || GenRetXML() })',0 ,1 }}
Return(aRotina)  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³GenRetXML ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion ³Genera XML                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GenRetXML()
Local cNumOrdPag := ""
Local cProveedor := ""
Local cSucursal  := ""
Local cXMLRet    := ""
Local cExtXML    := ".xml"
Local cNomXML    := ""
Local cNomPDF    := ""
Local nArchXML   := 0
Local nI         := 0
Local nPos       := 0
Local nPdf       := 0
Local aXML       := {}

Private cFilAnt    := FWGETCODFILIAL
Private aDetPag    := {} // Informacion de pagos
Private aTRetSat   := {}
Private aTImpSat   := {}
Private nVersion   := 1.0
Private lReq       := .T. // Atributo requerido
Private lOpc       := .F. // Atributo opcional
Private lCadOrig   := .T. // Atributo se usa para formar la cadena original
Private lCodHTML   := .T. // Codifica caracteres especiales
Private cCadOrig   := ""
Private cNacional  := "MX"
Private cFil			:= ""

	dbSelectArea("SA2")
	SA2->(dbSetOrder(1))
	dbSelectArea("SE2")
	SE2->(DbSetOrder(1))
	dbSelectArea("SA6")
	SA6->(DbSetOrder(1))
	dbSelectArea("SF1")
	SF1->(DbSetOrder(1))
	dbSelectArea("SF2")
	SF2->(DbSetOrder(1))
	dbSelectArea("SD1")
	SD1->(DbSetOrder(1))
	dbSelectArea("SD2")
	SD2->(DbSetOrder(3))
	dbSelectArea("SEK")
	SEK->(DbSetOrder(1))
	dbSelectArea("SE5")
	SE5->(DbSetORder(7))
	DbSelectArea("SYA")
	SYA->(DbSetORder(1))
	DbSelectArea("SFB")
	SFB->(DbSetOrder(1))
	dbSelectArea("CTP")
	CTP->(DbSetOrder(1))
	
	dbSelectArea(cArqTmp)
	(cArqTmp)->(dbGoTop())	
	ProcRegua(Reccount())
	Do While !(cArqTmp)->(EOF())
		IncProc()
		If IsMArk("MARK",cMarcaTR,lInverte)
		
			If SEK->(DbSeek(xFilial("SEK") + (cArqTmp)->NUMERO))
				cNumOrdPag := (cArqTmp)->NUMERO
				cProveedor := (cArqTmp)->PROVEEDOR
				cSucursal  := (cArqTmp)->SUCURSAL
				cFil		:= (cArqTmp)->FILIAL
				
				RetPago(cProveedor, cSucursal, cNumOrdPag)
				
			EndIf
			
		EndIf
		
		RecLock(cArqTmp, .F.)
		Replace MARK With ""
		MsUnLock()
		(cArqTmp)->(dbSkip())
		
		If (cProveedor != (cArqTmp)->PROVEEDOR) .Or. (cSucursal  != (cArqTmp)->SUCURSAL)
			If Len(aDetPag) > 0
				For nI := 1 To Len(aTRetSat)
					cCadOrig   := "||"
					nPos := Len(aDetPag)
					IF Alltrim(aDetPag[nPos, 14]) == cNacional
						cNomXML  := cFil +"_"+ IIf(Empty(aDetPag[nPos, 3]), 'XAXX010101000', Alltrim(aDetPag[nPos, 3])) +"_"+ Alltrim(Str(nMesIni)) +"_"+ Alltrim(Str(nMesFin)) +"_"+ Alltrim(Str(nAnoFis)) +"_"+ Alltrim(cNumOrdPag) + "_" + aTRetSat[nI,1] +  ".xml"
						cNomPDF  := cFil +"_"+ IIf(Empty(aDetPag[nPos, 3]), 'XAXX010101000', Alltrim(aDetPag[nPos, 3])) +"_"+ Alltrim(Str(nMesIni)) +"_"+ Alltrim(Str(nMesFin)) +"_"+ Alltrim(Str(nAnoFis)) +"_"+ Alltrim(cNumOrdPag) + "_" + aTRetSat[nI,1] + ".pdf"
					Else
						cNomXML  := cFil +"_"+ IIf(Empty(aDetPag[nPos, 3]), 'XEXX010101000', Alltrim(aDetPag[nPos, 3])) +"_"+ Alltrim(Str(nMesIni)) +"_"+ Alltrim(Str(nMesFin)) +"_"+ Alltrim(Str(nAnoFis)) +"_"+ Alltrim(cNumOrdPag) + "_" + aTRetSat[nI,1] + ".xml"
						cNomPDF  := cFil +"_"+ IIf(Empty(aDetPag[nPos, 3]), 'XAXX010101000', Alltrim(aDetPag[nPos, 3])) +"_"+ Alltrim(Str(nMesIni)) +"_"+ Alltrim(Str(nMesFin)) +"_"+ Alltrim(Str(nAnoFis)) +"_"+ Alltrim(cNumOrdPag) + "_" + aTRetSat[nI,1] + ".pdf"
					EndIf
					
					cXMLRet  := CreaXML(nI)
					
					If Len(aTImpSat) > 0
						nArchXML := CreaArch(cNomXML, cExtXML)
						GrabaTexto(cXMLRet, nArchXML, .T.)
						aAdd(aXML, {cNomXML, aDetPag[nPos, 16],"",aDetPag[nPos,17],cProveedor+cSucursal})
					EndIf
					
					cXMLRet  := ""
					aTImpSat := {}
				Next	
				aDetPag  := {}
				aTRetSat := {}
				aOrdPag  := {}
			EndIf	
		EndIf
	EndDo
	
	If lEnvTimb .And. Len(aXML) > 0
		CFDiRecRet(aXML)
		fUpdRetTmp(aXML)
		For nPdf := 1 to Len(aXML)
			ImpPDF(aXML[nPdf,1],Replace(aXML[nPdf,1],".xml",".pdf"))
		Next
	ElseIf lEnvTimb .And. Len(aXML) == 0
		Aviso( STR0025 , STR0036, {STR0027} )
	EndIf
	
	If lEnvMail .And. Len(aXML) > 0
		fEnvMail(aXML)
	EndIf
	
	aXML     := {}
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³RetPago   ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion ³Calculo de retenciones                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RetPago(cProv, cLoja, cOrdPago)
Local cQuery		:= ""
Local cAlias		:= CriaTrab(Nil, .F.)
Local cFilSEK		:= ""
Local cFilSE5		:= ""
Local cCpoIVC		:= ""
Local cCpoIEP		:= ""
Local cCpoImp		:= ""
Local cIEPS		:= SubStr(GetNewPar("MV_IEPS ",""),1,3)
Local nValTit		:= 0
Local nI			:= 0
Local nX			:= 0
Local nTit			:= 0
Local nPos			:= 0
Local nPorc		:= 0
Local nPorcTit	:= 0
Local nTtlOrd		:= 0
Local nTtlTits	:= 0
Local nVlrBase	:= 0
Local nBaseFat	:= 0
Local nVlrPago	:= 0
Local nBaseTit	:= 0
Local nMoedaBco	:= 0
Local aTitulos	:= {}
Local aImpD		:= {}
Local aImpostos	:= {}
Local aOrdPag     := {}
Local dFechCHDeb	:= ctod("//")   
Local cTipMoeSEK	:= ""           
Local nVlrMoeSEK	:= 0           
Local lMoedaPac 	:= .F.          
Local nTaxaSEK  	:= 0           
Local lChkDebPost	:= .F.		
Local nEntBase  	:= 0            
Local nEntVal   	:= 0           
Local lLoop     	:= .F.	// No procesar movimientos
Local cFilSE2   	:= xFilial("SE2")
Local cMoeExcep 	:= ""  // Excepcion por el tipo de moneda que se graba en SE5  
Local cTabla     := ""
Local cTablaDet  := ""			
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Estrutura do array aTitulos:                ³
³1) Tipo - 1 compensacao; 0 normal           ³
³2) Ordem de pago                            ³
³3) Numero do documento (fatura)             ³
³4) Serie do documento                       ³
³5) Fornecedor                               ³
³6) Filial do fornecedor                     ³
³7) Valor                                    ³
³8) Especie (CH,EF,TF,NCP,NDI etc)           ³
³9) Documento (no caso de compensacao, possui³
³   o documento original da compensacao)     ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
	
cFilSEK := xFilial("SEK")
cFilSE5 := xFilial("SE5")

SFB->(DbSeek(xFilial("SFB")+"IVC"))
cCpoIVC	:= "SD1->D1_VALIMP" + AllTrim(SFB->FB_CPOLVRO)
SFB->(DbSeek(xFilial("SFB")+cIEPS))
cCpoIEP	:= "SD1->D1_VALIMP" + AllTrim(SFB->FB_CPOLVRO)

	cQuery := " SELECT E5_DATA,E5_TIPO,E5_TIPODOC,E5_VALOR,E5_MOEDA,E5_VLMOED2,E5_ORDREC,E5_MOTBX,E5_DTDISPO,E5_NUMERO,E5_PREFIXO,E5_PARCELA,E5_FORNECE,E5_CLIENTE,E5_LOJA,E5_CLIFOR,E5_BANCO,E5_AGENCIA,E5_CONTA,E5_TXMOEDA, E5_DOCUMEN, SE5.R_E_C_N_O_ 
	cQuery += " FROM " + RetSqlName("SE5")+ " SE5 "
	cQuery += " WHERE D_E_L_E_T_= ''"
	cQuery += " AND E5_FILIAL = '" + cFilSE5 + "'"
	cQuery += " AND ((E5_CLIFOR = '" + cProv + "'"
	cQuery += " AND E5_LOJA = '" + cLoja + "'" 
	cQuery += " AND E5_ORDREC = '" + cOrdPago + "')"
	cQuery += " AND E5_DATA >= '" + DTOS(dFchIni) + "'"
	cQuery += " AND E5_DATA <= '" + DTOS(dFchFin) + "'"
	cQuery += " AND (E5_MOTBX = 'NOR' OR E5_MOTBX = 'CMP')" // LEMP(17/11/11):Solo procesa Compensacion (PA/NCP) y bajas automaticas (OP)
	cQuery += " AND E5_SITUACA <> 'C'" 
	cQuery += " AND (((E5_TIPODOC IN ('VL','BA','CP')) AND E5_RECPAG = 'P')"
	cQuery += " OR (E5_TIPODOC='ES' and E5_RECPAG='R')))"
	cQuery += " UNION "  
	cQuery += " SELECT E5_DATA,E5_TIPO,E5_TIPODOC,E5_VALOR,E5_MOEDA,E5_VLMOED2,E5_ORDREC,E5_MOTBX,E5_DTDISPO,E5_NUMERO,E5_PREFIXO,E5_PARCELA,E5_FORNECE,E5_CLIENTE,E5_LOJA,E5_CLIFOR,E5_BANCO,E5_AGENCIA,E5_CONTA,E5_TXMOEDA, E5_DOCUMEN, SE5.R_E_C_N_O_ "
	cQuery += " FROM " + RetSqlName("SE5") +" SE5, "+ RetSqlName("SE2") +" SE2,"+ RetSqlName("SEK") + " SEK"
	cQuery += " WHERE SE5.D_E_L_E_T_=''" 
	cQuery += " AND SEK.D_E_L_E_T_=''"
	cQuery += " AND SE2.D_E_L_E_T_=''"
	cQuery += " AND E5_FILIAL = '" + cFilSE5 + "' AND EK_FILIAL = '" + cFilSEK + "' AND E2_FILIAL = '" + cFilSE2 + "'"
	cQuery += " AND ((E5_CLIFOR = '" + cProv + "'"
	cQuery += " AND E5_LOJA = '" + cLoja + "'" 
	cQuery += " AND E5_ORDREC = '" + cOrdPago + "')"
	cQuery += " AND (E5_MOTBX = 'NOR' OR E5_MOTBX = 'CMP')" // LEMP(17/11/11):Solo procesa Compensacion (PA/NCP) y bajas automaticas (OP)  
	cQuery += " AND E5_ORDREC  = EK_ORDPAGO"       	
	cQuery += " AND EK_PREFIXO = E2_PREFIXO" 
	cQuery += " AND EK_NUM     = E2_NUM" 
	cQuery += " AND EK_PARCELA = E2_PARCELA" 
	cQuery += " AND EK_TIPO    = E2_TIPO" 
	cQuery += " AND EK_FORNECE = E2_FORNECE" 
	cQuery += " AND EK_LOJA    = E2_LOJA" 	
	cQuery += " AND E2_BAIXA >= '" + DTOS(dFchIni) + "'"
	cQuery += " AND E2_BAIXA <= '" + DTOS(dFchFin) + "'"
	cQuery += " AND E5_SITUACA <> 'C'" 
	cQuery += " AND (((E5_TIPODOC IN ('VL','BA','CP')) AND E5_RECPAG = 'P')"
	cQuery += " OR (E5_TIPODOC='ES' AND E5_RECPAG='R')))"
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
	TCSetField(cAlias,"E5_DATA","D",8,0)
	
	dbSelectArea(cAlias)
	(cAlias)->(DbGotop())
	While !((cAlias)->(Eof()))
		aTitulos   := {}
		nTtlOrd    := 0
		nTtlTits   := 0         
		dFechCHDeb := ctod("//")
		lMoedaPac  := .F.
		nTaxaSEK   := 0
		lChkDebPost:= .F.
		cTipMoeSEK := ""
		nVlrMoeSEK := 0
		lLoop      := .F.
		cMoeExcep  := (cAlias)->E5_MOEDA
		
		SA6->(DbSeek(xFilial("SA6") + (cAlias)->E5_BANCO + (cAlias)->E5_AGENCIA + (cAlias)->E5_CONTA))
		nMoedaBco := If(SA6->A6_MOEDAP>0,SA6->A6_MOEDAP,SA6->A6_MOEDA)
		
		If   Alltrim((cAlias)->E5_TIPODOC)=='CP' .And. (cAlias)->E5_MOEDA == '02'  
			cMoeExcep :="  " 
		Endif
		If  nMoedaBco == 0 .And. !Empty(cMoeExcep)	
			nMoedaBco := Val(cMoeExcep)
		Endif     
		
		If  cMoeExcep != '01' .And. ((cAlias)->E5_TXMOEDA !=1 .And. (cAlias)->E5_TXMOEDA !=0) 
			nValTit := xMoeda((cAlias)->E5_VALOR,nMoedaBco,1,(cAlias)->E5_DATA,MsDecimais(1),(cAlias)->E5_TXMOEDA)
		Else
			nValTit := xMoeda((cAlias)->E5_VALOR,nMoedaBco,1,(cAlias)->E5_DATA,MsDecimais(1))
		Endif
		
		Do Case                                                                                               
			Case (cAlias)->E5_MOTBX == "NOR"
				If !Empty((cAlias)->E5_ORDREC)
					If (AllTrim((cAlias)->E5_TIPO) $ "NCP|NDI|NF|NDP|PA")
						cOrdPago := AllTrim((cAlias)->E5_ORDREC)
						SEK->(DbSeek(cFilSEK + cOrdPago))
						
						While !(SEK->(Eof())) .And. SEK->EK_FILIAL == cFilSEK .And. SEK->EK_ORDPAGO == cOrdPago
							If  Alltrim(SEK->EK_TIPO) == "CH"   
								nTaxaSEK:=0
								
								If SE2->(DbSeek(xFilial("SE2") + SEK->EK_PREFIXO + SEK->EK_NUM + SEK->EK_PARCELA + SEK->EK_TIPO + SEK->EK_FORNECE + SEK->EK_LOJA))
									If  !(dFchIni<=SE2->E2_BAIXA .And. dFchFin>=SE2->E2_BAIXA)
										SEK->(DbSkip())
										lLoop := .T.
										Loop
									Endif 
									If  SE2->E2_SALDO == 0
										If  SEK->EK_MOEDA <> '1'
											dFechCHDeb:= SE2->E2_BAIXA
										Else
											cTipMoeSEK:= SEK->EK_MOEDA
											nVlrMoeSEK:= SEK->EK_TXMOE02
										Endif 
										nTtlOrd += SEK->EK_VLMOED1 
										cMoeda:= IIf(Len(Alltrim(SEK->EK_MOEDA))==1,"0"+SEK->EK_MOEDA,SEK->EK_MOEDA) 
										If (SEK->(FieldPos("EK_TXMOE"+cMoeda)) > 0 ) 
											nTaxaSEK := MoedaPact((cAlias)->E5_DATA, SE2->E2_BAIXA, SE2->E2_VENCTO, SEK->&("EK_TXMOE"+cMoeda), cMoeda)
										EndIf 
										If  SE2->E2_BAIXA<>(cAlias)->E5_DATA  
											lMoedaPac := .T.
										Endif
										If cMoeExcep <> cMoeda .And. cMoeda == "01"
											nTaxaSEK := SEK->&("EK_TXMOE"+cMoeExcep)
										Endif
										
										nPos := Ascan(aOrdPag,{|x| x[1] == SEK->EK_ORDPAGO .And. x[2] == SEK->(RECNO())})
										If nPos == 0
											aAdd(aOrdPag, {SEK->EK_ORDPAGO, SEK->(RECNO())})
										EndIf
									Endif
								Endif
							ElseIf Alltrim(SEK->EK_TIPO) $ "EF|TF|PA"
								nTtlOrd += SEK->EK_VLMOED1     
								nTaxaSEK:=0
								If  Alltrim(SEK->EK_TIPO) $ "EF|TF"                                               
									If  SEK->EK_MOEDA == '1'             
									 	cTipMoeSEK:= SEK->EK_MOEDA    
										nVlrMoeSEK:= SEK->EK_TXMOE02
									Endif 
									
									cMoeda := IIf(Len(Alltrim(SEK->EK_MOEDA))==1,"0","") + Trim(SEK->EK_MOEDA)
									
									If (SEK->(FieldPos("EK_TXMOE"+cMoeExcep)) > 0 )
										If cMoeExcep <> cMoeda .And. cMoeda == "01"
											nTaxaSEK := SEK->&("EK_TXMOE"+cMoeExcep)
										Else
											nTaxaSEK := MoedaPact((cAlias)->E5_DATA, SE2->E2_BAIXA, SE2->E2_VENCTO, SEK->&("EK_TXMOE"+cMoeda), cMoeda)
										Endif
									Endif
								Endif    
								
								nPos := Ascan(aOrdPag,{|x| x[1] == SEK->EK_ORDPAGO .And. x[2] == SEK->(RECNO())})
								If nPos == 0
									aAdd(aOrdPag, {SEK->EK_ORDPAGO, SEK->(RECNO())})
								EndIf
							ElseIf Alltrim(SEK->EK_TIPO) $ "NCP|NDI"
								nTtlTits -= SEK->EK_VLMOED1
								
								nPos := Ascan(aImpostos,{|x| x[1] == SEK->EK_ORDPAGO})
								If nPos == 0
									aAdd(aOrdPag, {SEK->EK_ORDPAGO, SEK->R_E_C_N_O_})
								EndIf
							ElseIf  AllTrim(SEK->EK_TIPO) $ "NF|NDP"
								nTtlTits += SEK->EK_VLMOED1			
								
								nPos := Ascan(aOrdPag,{|x| x[1] == SEK->EK_ORDPAGO .And. x[2] == SEK->(RECNO())})
								If nPos == 0
									aAdd(aOrdPag, {SEK->EK_ORDPAGO, SEK->(RECNO())})
								EndIf				
							Endif
							
							SEK->(DbSkip())
						Enddo
						    
						If  lLoop    
							(cAlias)->(DbSkip())
							Loop
						Endif
						nPorcTit := nTtlOrd / nTtlTits
						If  nTtlOrd <> 0
							Aadd(aTitulos,{0,Iif((!Empty(dFechCHDeb) .And. dFechCHDeb<>(cAlias)->E5_DATA) .Or. lChkDebPost,"1",""),(cAlias)->E5_NUMERO,(cAlias)->E5_PREFIXO,(cAlias)->E5_CLIFOR,(cAlias)->E5_LOJA,nValTit,1,(cAlias)->E5_TIPO,"",Iif(!Empty(dFechCHDeb),dFechCHDeb,(cAlias)->E5_DATA)})  //LEMP(04/05/11)
						Endif
					Endif
				Endif
		EndCase
	
		For nI := 1 To Len(aTitulos)
			aTitulos[nI,7] := aTitulos[nI,7] * nPorcTit
			aTitulos[nI,8] := nPorcTit
		Next
	
		For nTit := 1 To Len(aTitulos)
			nTtlFat := 0
			cTipoPag := ""
			aImpostos := {}
			If AllTrim(aTitulos[nTit, 9])  $ "NF|NDP"
				cTabla    := "SF1"
				cTablaDet := "SD1"
			ElseIf AllTrim(aTitulos[nTit, 9]) $ "NCP|NDI"
				cTabla    := "SF2"
				cTablaDet := "SD2"
			EndIf

			If  (cTabla)->(DbSeek(xFilial(cTabla) + aTitulos[nTit,3] + aTitulos[nTit,4] + aTitulos[nTit,5] + aTitulos[nTit,6]))
				nMoeda		:= &((cTabla) + "->" + Substr(cTabla, 2, 2) + "_MOEDA")
				nDtDigit	:= &((cTabla) + "->" + Substr(cTabla, 2, 2) + "_DTDIGIT")
				nTxMoeda	:= &((cTabla) + "->" + Substr(cTabla, 2, 2) + "_TXMOEDA")
				dDtEmis	:= &((cTabla) + "->" + Substr(cTabla, 2, 2) + "_EMISSAO")
				cEspNF		:= &((cTabla) + "->" + Substr(cTabla, 2, 2) + "_ESPECIE")
				cFilSE		:= xFilial(cTablaDet)
				nVlrBase := 0
				nBaseFat := 0
				nBaseTit := 0
				nVlrTit  := 0   
				nEntBase := 0
				nEntVal  := 0
				
				If  (cTipMoeSEK =="1" .And. nMoeda !=1) .And. (lMoedaPac)                                                                          
					nTtlFat := xMoeda(&((cTabla) + "->" + Substr(cTabla, 2, 2) + "_VALBRUT"),nMoeda,1,aTitulos[nTit,11],MsDecimais(1),nVlrMoeSEK)
				Else
					nTtlFat := xMoeda(&((cTabla) + "->" + Substr(cTabla, 2, 2) + "_VALBRUT"),nMoeda,1,aTitulos[nTit,11],MsDecimais(1),nTaxaSEK)
				EndIf 
				
				(cTablaDet)->(DbSeek(cFilSE + aTitulos[nTit,3] + aTitulos[nTit,4] + aTitulos[nTit,5] + aTitulos[nTit,6]))
				
				While !((cTablaDet)->(Eof())) .And. &((cTablaDet) + "->" + Substr(cTablaDet, 2, 2) + "_FILIAL") == cFilSE .And.;
					 &((cTablaDet) + "->" + Substr(cTablaDet, 2, 2) + "_DOC") == aTitulos[nTit,3] .And.;
					 AllTrim(&((cTablaDet) + "->" + Substr(cTablaDet, 2, 2) + "_SERIE")) == AllTrim(aTitulos[nTit,4]) .And.;
					 &((cTablaDet) + "->" + Substr(cTablaDet, 2, 2) + IIf(cTablaDet == "SD1", "_FORNECE", "_CLIENTE")) == aTitulos[nTit,5] .And.;
					 Alltrim(&((cTablaDet) + "->" + Substr(cTablaDet, 2, 2) + "_LOJA")) == Alltrim(aTitulos[nTit,6])
				
					nVlrBase := &((cTablaDet) + "->" + Substr(cTablaDet, 2, 2) + "_TOTAL")
					nVlrTit  := &((cTablaDet) + "->" + Substr(cTablaDet, 2, 2) + "_TOTAL") 
					If cTablaDet == "SD1"   
						If !Empty(&((cTablaDet) + "->" + Substr(cTablaDet, 2, 2) + "_VALDESC"))   //Existe un descuente a nivel item y no se consideraba
							nVlrBase-= &((cTablaDet) + "->" + Substr(cTablaDet, 2, 2) + "_VALDESC")
							nVlrTit -= &((cTablaDet) + "->" + Substr(cTablaDet, 2, 2) + "_VALDESC")
						Endif
					EndIf

					aImpD := DefImposto(&((cTablaDet) + "->" + Substr(cTablaDet, 2, 2) + "_TES"))
					For nX := 1 To Len(aImpD)
						cCampoBase:= (cTablaDet) + "->" + Substr(cTablaDet, 2, 2) + "_" + aImpD[nX][7]
						cCampoAliq:= (cTablaDet) + "->" + Substr(cTablaDet, 2, 2) + "_" + aImpD[nX][8]
						cCampoVal := (cTablaDet) + "->" + Substr(cTablaDet, 2, 2) + "_" + aImpD[nX][2]
						nPos := Ascan(aImpostos,{|aimp| aimp[1] == aImpD[nX,1] .And. aimp[2] == &cCampoAliq})
						If nPos == 0
							Aadd(aImpostos,{aImpD[nX,1],&cCampoAliq,0,0,0,0,"",""})
							nPos := Len(aImpostos)
						Endif   
						If  dDtEmis ==  aTitulos[nTit,11]   //Considerar la moneda pactada
							lMoedaPac := .T.             
						Endif                         
						If  (cTipMoeSEK =="1" .And. nMoeda !=1) .And. (lMoedaPac)   //Significa que el pago es en $ y la NF en dolar
							aImpostos[nPos,3] += xMoeda(&cCampoBase,nMoeda,1,ctod("//"),MsDecimais(1),nVlrMoeSEK)
							aImpostos[nPos,4] += xMoeda(&cCampoVal,nMoeda,1,ctod("//"),MsDecimais(1),nVlrMoeSEK)
							nEntBase := xMoeda(&cCampoBase,nMoeda,1,ctod("//"),MsDecimais(1),nVlrMoeSEK)
							nEntVal  := xMoeda(&cCampoVal,nMoeda,1,ctod("//"),MsDecimais(1),nVlrMoeSEK)
						Else                                                                         
							aImpostos[nPos,3] += xMoeda(&cCampoBase,nMoeda,1,aTitulos[nTit,11],MsDecimais(1),nTaxaSEK)
							aImpostos[nPos,4] += xMoeda(&cCampoVal,nMoeda,1,aTitulos[nTit,11],MsDecimais(1),nTaxaSEK)		
							nEntBase := xMoeda(&cCampoBase,nMoeda,1,aTitulos[nTit,11],MsDecimais(1),nTaxaSEK)
							nEntVal  := xMoeda(&cCampoVal,nMoeda,1,aTitulos[nTit,11],MsDecimais(1),nTaxaSEK)
						Endif
					Next
					
					SFC->(DbSeek(xFilial("SFC") +  &((cTablaDet) + "->" + Substr(cTablaDet, 2, 2) + "_TES")))
					While !(SFC->(Eof())) .And. SFC->FC_TES == &((cTablaDet) + "->" + Substr(cTablaDet, 2, 2) + "_TES")
						Do Case
							Case SFC->FC_IMPOSTO == "IVC"
								nVlrBase := nVlrBase -&cCpoIVC
							Case SFC->FC_IMPOSTO == cIEPS
								nVlrBase := nVlrBase- &cCpoIEP
							OtherWise
								IF SFC->FC_INCDUPL=="2"
									SFB->(DbSeek(xFilial("SFB") + SFC->FC_IMPOSTO))
									cCpoImp := ((cTablaDet) + "->" + Substr(cTablaDet, 2, 2) + "_VALIMP") + AllTrim(SFB->FB_CPOLVRO)
									nVlrTit -= &cCpoImp
								ElseIf SFC->FC_INCDUPL=="1"
									SFB->(DbSeek(xFilial("SFB") + SFC->FC_IMPOSTO))
									cCpoImp := ((cTablaDet) + "->" + Substr(cTablaDet, 2, 2) + "_VALIMP") + AllTrim(SFB->FB_CPOLVRO)
									nVlrTit += &cCpoImp
								EndIf
						EndCase     
						SFC->(DbSkip())
					Enddo
					
					(cTablaDet)->(DbSkip())
					nBaseFat += nVlrBase
					nBaseTit += nVlrTit
					
					IF  len(aImpD)==0    //IVA EXENTO
						Aadd(aImpostos,{"EXENTO",0,0,0,0,0,"",""})         
						If  (cTipMoeSEK =="1" .And. nMoeda !=1) .And. (lMoedaPac)      
							aImpostos[len(aImpostos),4] += xMoeda(nVlrBase,nMoeda,1,ctod("//"),MsDecimais(1),nVlrMoeSEK)
						Else                                                                         
							aImpostos[len(aImpostos),4] += xMoeda(nVlrBase,nMoeda,1,aTitulos[nTit,11],MsDecimais(1),nTaxaSEK)
						Endif			
					Elseif  nBaseFat <>0 .AND. nBaseTit <>0
						If  aImpostos[nPos,2]==0 //IVA CERO
							If  (nEntBase==0 .And. nEntVal==0)
								If  (cTipMoeSEK =="1" .And. nMoeda !=1) .And. (lMoedaPac)
									aImpostos[nPos,3] += xMoeda(nVlrBase,nMoeda,1,ctod("//"),MsDecimais(1),nVlrMoeSEK)
									aImpostos[nPos,4] += xMoeda(nVlrTit,nMoeda,1,ctod("//"),MsDecimais(1),nVlrMoeSEK)
								Else                                                                         		
									aImpostos[nPos,3] += xMoeda(nVlrBase,nMoeda,1,aTitulos[nTit,11],MsDecimais(1),nTaxaSEK)
									aImpostos[nPos,4] += xMoeda(nVlrTit,nMoeda,1,aTitulos[nTit,11],MsDecimais(1),nTaxaSEK)
								Endif
							Endif
						Endif
					EndIF   
		        Enddo
				
				If  (cTipMoeSEK =="1" .And. nMoeda !=1) .And. (lMoedaPac)
					nBaseFat := xMoeda(nBaseFat,nMoeda,1,aTitulos[nTit,11],MsDecimais(1),nVlrMoeSEK)
					nBaseTit := xMoeda(nBaseTit,nMoeda,1,aTitulos[nTit,11],MsDecimais(1),nVlrMoeSEK)
				Else
					nBaseFat := xMoeda(nBaseFat,nMoeda,1,aTitulos[nTit,11],MsDecimais(1),nTaxaSEK)
					nBaseTit := xMoeda(nBaseTit,nMoeda,1,aTitulos[nTit,11],MsDecimais(1),nTaxaSEK)
		    	EndIf
		    	
				nPorc := aTitulos[nTit,7] / nBaseTit
				nPorc := Iif(AllTrim((cAlias)->E5_TIPODOC) == "ES",-1*Min(1,abs(nPorc)),Iif(AllTrim((cAlias)->E5_TIPODOC) == "CP",nPorc,Min(1,abs(nPorc))))
				If  !Empty(aTitulos[nTit,2])
				   	nPorc:=1
				Endif

				nVlrPago := nBaseTit * nPorc	//nVlrPago := nBaseFat * nPorc
				
				For nI := 1 To Len(aImpostos)
					aImpostos[nI, 5] := aImpostos[nI, 3] * nPorc
					aImpostos[nI, 6] := aImpostos[nI, 4] * nPorc
					If SFB->(DbSeek(xFilial("SFB") + aImpostos[nI, 1]))
						aImpostos[nI, 7] := Alltrim(SFB->FB_TRETSAT)
						aImpostos[nI, 8] := Alltrim(SFB->FB_DESTRET)
							
						nPos := Ascan(aTRetSat,{|x| x[1] == Alltrim(SFB->FB_TRETSAT)})
						If nPos == 0
							aAdd(aTRetSat, {Alltrim(SFB->FB_TRETSAT), Alltrim(SFB->FB_DESTRET)})	
						EndIf
					EndIf
				Next
				                       
				nPos := Ascan(aDetPag,{|fat| fat[1] == aTitulos[nTit,5] .And. fat[2] == aTitulos[nTit,6] .And. fat[6] == cFilAnt})
				
				If  nPos == 0
					SA2->(DbSeek(xFilial("SA2") + aTitulos[nTit,5] + aTitulos[nTit,6]))
					Aadd(aDetPag,{aTitulos[nTit,5],aTitulos[nTit,6],SA2->A2_CGC,SA2->A2_CURP,{},cFilAnt,SA2->A2_TIPOTER,SA2->A2_TPOPER,SA2->A2_CVESAT,SA2->A2_RLRFC,SA2->A2_RLCURP,SA2->A2_RLCVSAT,SA2->A2_ESBENEF,ObtPaisSat(SA2->A2_PAIS),SA2->A2_NOME,SA2->A2_EMAIL,{}}) 
					nPos := Len(aDetPag)
				Endif
					
			  	If  !Empty(dDtEmis)
				   	Aadd(aDetPag[nPos,5],{aTitulos[nTit,3],aTitulos[nTit,4],nTtlFat,nBaseFat,nMoeda,IIf((lMoedaPac .And. (cTipMoeSEK =="1" .And. nMoeda !=1)), nVlrMoeSEK, nTaxaSEK),dDtEmis,cEspNF,0,0,aImpostos,aTitulos[nTit,11],nPorc})
				   	nPosNF := Len(aDetPag[nPos,5])
					If aTitulos[nTit,1] == 1
						aDetPag[nPos,5,nPosNF,9] -= nVlrPago
						aDetPag[nPos,5,nPosNF,10] -= nVlrPago
					Else
						aDetPag[nPos,5,nPosNF,9] += nVlrPago
					EndIf 
					aAdd(aDetPag[nPos,17],aOrdPag) 
				Endif
			Endif
		Next
		(cAlias)->(DbSkip())
	Enddo
	aAdd ( aTmpArea , cAlias ) 
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³MoedaPact ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion ³Determina si la TC fue pactado                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MoedaPact(dFchEmi, dFchBaja, dFchVen, nTC, cMoneda)
Local nTCFchEmi := ObtTipCambio(dFchEmi, cMoneda)
Local nTCFchBaj := ObtTipCambio(dFchBaja, cMoneda)
Local nTCMoneda := nTC
Local lPactada  := .F.

	If nTC <> nTCFchEmi
		lPactada := .T.
	EndIf
	If !lPactada .And. dFchBaja != dFchVen
		nTCMoneda := nTCFchBaj
	EndIf
Return nTCMoneda

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³ObtTipCambio³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion ³Determina si la TC fue pactado                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ObtTipCambio(dFecha, cMoneda)
Local nTipCam := 1
	
	If CTP->(DbSeek( xFilial("CTP") + DTOS(dFecha) + cMoneda))
		nTipCam := CTP->CTP_TAXA 
	EndIf
	
Return nTipCam

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³CreaXML     ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion ³Forma archivo XML de retenciones                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CreaXML(nI)
Local aAuxNodo   := {}
Local nJ         := 0
Local nK         := 0
Local nL         := 0
Local nPos       := 0
Local nTotOper   := 0 // Total Operacion
Local nTotGrav   := 0 // Total Gravado
Local nTotExent  := 0 // Total Exento
Local nTotRet    := 0 // Total Retenido
Local nTipoMon   := 1

Local cAuxXml    := cXml
Local cSello     := ""  
Local cPagProv   := "Pago provisional"
Local cPagDef    := "Pago definitivo"
Local cXmlnsRet  := " http://www.sat.gob.mx/esquemas/retencionpago/1"
Local cXmlnsXsi  := " http://www.w3.org/2001/XMLSchema-instance"
Local cXmlnsPag  := " http://www.sat.gob.mx/esquemas/retencionpago/1/pagosaextranjeros"
Local cXsiSLocR  := " http://www.sat.gob.mx/esquemas/retencionpago/1 http://www.sat.gob.mx/esquemas/retencionpago/1/retencionpagov1.xsd"
Local cXsiSLocP  := " http://www.sat.gob.mx/esquemas/retencionpago/1/pagosaextranjeros http://www.sat.gob.mx/esquemas/retencionpago/1/pagosaextranjeros/pagosaextranjeros.xsd"

/*------------------------------------------
|	1.- Nombre Atributo                     |
|	2.- Valor                               |
|	3.- Requerido/Opcional (.T. / .F.)      |
|	4.- Forma Cadena original (.T. / .F.)   |
|	5.- Usa CodHTML()                       |
-------------------------------------------*/

	For nJ := 1 To Len(aDetPag)
	
			// Elemento: Retenciones 
			aAuxNodo := {{'Version="#cVal#"',		nVersion, lReq, lCadOrig, .F.},;
					{'NumCert="#cVal#"',				cNoCert, lReq, lCadOrig, .F.},;
					{'FechaExp="#cVal#"',   			FWTimeStamp(3, DATE(), Time()) + cTimeZone, lReq, lCadOrig, .F.},;
					{'CveRetenc="#cVal#"',  			aTRetSat[nI,1], lReq, lCadOrig, lCodHTML},;
					{'DescRetenc="#cVal#"', 			aTRetSat[nI,2], lOpc, lCadOrig, lCodHTML},;
					{'Sello="#cVal#"',      			"#cSello#", lReq, .F., .F.},;
					{'Cert="#cVal#"',       			cCertif, lReq, .F., .F.},;
					{'xmlns:retenciones="#cVal#"', cXmlnsRet, lReq, .F., .F.},;
					{'xmlns:xsi="#cVal#"',       	cXmlnsXsi, lReq, .F., .F.}}
					
					If aDetPag[nJ, 14] != cNacional
						aAdd(aAuxNodo, {'xmlns:pagosaextranjeros="#cVal#"', cXmlnsPag, lReq, .F., .F.})
					EndIf
					aAdd(aAuxNodo, {'xsi:schemaLocation="#cVal#"', cXsiSLocR + IIf(aDetPag[nJ, 14] != cNacional, cXsiSLocP, "") , lReq, .F., .F.})
							
					cAuxXml += ObtNodo(aAuxNodo, cNodoSup, 'retenciones:Retenciones')	
			
			// Elemento: Emisor 
			aAuxNodo := {{'RFCEmisor="#cVal#"',      SM0->M0_CGC, lReq, lCadOrig, .F.},;
					{'NomDenRazSocE="#cVal#"', SM0->M0_NOME, lOpc, lCadOrig, lCodHTML}}
			
					cAuxXml += ObtNodo(aAuxNodo, cNodoInf, 'retenciones:Emisor')	
			
			// Elemento: Receptor
			aAuxNodo := {{'Nacionalidad="#cVal#"', IIf(aDetPag[nJ, 14] == "MX", "Nacional", "Extranjero"), lReq, lCadOrig, lCodHTML}}	
			
					cAuxXml += ObtNodo(aAuxNodo, cNodoSup, 'retenciones:Receptor')
			
			If aDetPag[nJ, 14] == cNacional
				// Elemento: Nacional
				aAuxNodo := {{'RFCRecep="#cVal#"',         IIf(Empty(aDetPag[nJ, 3]), 'XAXX010101000', aDetPag[nJ, 3]), lReq, lCadOrig, lCodHTML},;
						{'NomDenRazSocR="#cVal#"',   aDetPag[nJ, 15], lOpc, lCadOrig, lCodHTML},;
						{'CURPR="#cVal#"',           aDetPag[nJ, 4], lOpc, lCadOrig, lCodHTML}}
						
						cAuxXml += ObtNodo(aAuxNodo, cNodoInf, 'retenciones:Nacional')			
			Else
				// Elemento: Extranjero
				aAuxNodo := {{'NumRegIdTrib="#cVal#"',     IIf(Empty(aDetPag[nJ, 3]), 'XEXX010101000', aDetPag[nJ, 3]), lOpc, lCadOrig, lCodHTML},;
						{'NomDenRazSocR="#cVal#"',   aDetPag[nJ, 15], lReq, lCadOrig, lCodHTML}}	
							
						cAuxXml += ObtNodo(aAuxNodo, cNodoInf, 'retenciones:Extranjero')
			EndIf
				
			cAuxXml += Strtran(cFinNodo, '#cNomNodo#', 'retenciones:Receptor')			
							
			// Elemento: Periodo				
			aAuxNodo := {{'MesIni="#cVal#"',  nMesIni, lReq, lCadOrig, .F.},;
					{'MesFin="#cVal#"', nMesFin, lReq, lCadOrig, .F.},;
					{'Ejerc="#cVal#"',  nAnoFis, lReq, lCadOrig, .F.}}
				
					cAuxXml += ObtNodo(aAuxNodo, cNodoInf, 'retenciones:Periodo')
			
			/* Totales Retenidos */
			nTotOper   := 0 
			nTotGrav   := 0 
			nTotExent  := 0
			nTotRet    := 0 
		
			For nK := 1 To Len(aDetPag[nJ, 5])
				If Alltrim(aDetPag[nJ, 5, nK, 8]) $ "NF|NDP"
					nTotOper += aDetPag[nJ, 5, nK, 9] 							// Total Operacion
				ElseIf Alltrim(aDetPag[nJ, 5, nK, 8]) $ "NCP|NDI"
					nTotOper -= aDetPag[nJ, 5, nK, 9] 							// Total Operacion
				EndIf
				
				For nL := 1 To Len(aDetPag[nJ,5,nK,11])
					If Alltrim(aDetPag[nJ,5,nK,11,nL,1]) == "EXENTO"
						nTotExent += aDetPag[nJ, 5, nK, 5]						// Total Exento
					ElseIf Alltrim(aDetPag[nJ,5,nK,11,nL,1]) $ (cRetISR)		// Retencion de ISR
						nPos := Ascan(aTImpSat,{|x| Alltrim(x[3]) $ "01"})
						If nPos == 0
							If aDetPag[nJ,5,nK,11,nL,6] != 0
								aAdd(aTImpSat, {aDetPag[nJ,5,nK,11,nL,5], aDetPag[nJ,5,nK,11,nL,6], "01"})
							EndIf
						Else
							aTImpSat[nPos,1] += aDetPag[nJ,5,nK,11,nL,5]		// Base Retencion
							aTImpSat[nPos,2] += aDetPag[nJ,5,nK,11,nL,6]		// Monto Retenido
						EndIf
						nTotRet += aDetPag[nJ,5,nK,11,nL,6]					// Total Retenido
					ElseIf Alltrim(aDetPag[nJ,5,nK,11,nL,1]) $ (cRetIVA)		// Retencion de IVA
						nPos := Ascan(aTImpSat,{|x| Alltrim(x[3]) $ "02"})
						If nPos == 0
							If aDetPag[nJ,5,nK,11,nL,6] != 0
								aAdd(aTImpSat, {aDetPag[nJ,5,nK,11,nL,5], aDetPag[nJ,5,nK,11,nL,6], "02"})
							EndIf
						Else
							aTImpSat[nPos,1] += aDetPag[nJ,5,nK,11,nL,5]		// Base Retencion
							aTImpSat[nPos,2] += aDetPag[nJ,5,nK,11,nL,6]		// Monto Retenido
						EndIf
						nTotRet += aDetPag[nJ,5,nK,11,nL,6]					// Total Retenido
					ElseIf Alltrim(aDetPag[nJ,5,nK,11,nL,1]) $ (cRetIEPS)	// Retencion de IEPS
						nPos := Ascan(aTImpSat,{|x| Alltrim(x[3]) $ "03"})
						If nPos == 0
							If aDetPag[nJ,5,nK,11,nL,6] != 0
								aAdd(aTImpSat, {aDetPag[nJ,5,nK,11,nL,5], aDetPag[nJ,5,nK,11,nL,6], "03"})
							EndIf
						Else
							aTImpSat[nPos,1] += aDetPag[nJ,5,nK,11,nL,5]		// Base Retencion
							aTImpSat[nPos,2] += aDetPag[nJ,5,nK,11,nL,6]		// Monto Retenido
						EndIf
						nTotRet += aDetPag[nJ,5,nK,11,nL,6]					// Total Retenido
					EndIf
				Next
				If Alltrim(aDetPag[nJ, 5, nK, 8]) $ "NF|NDP"
					nTotGrav += aDetPag[nJ, 5, nK, 4] * aDetPag[nJ, 5, nK, 13] // Total Gravado
				ElseIf Alltrim(aDetPag[nJ, 5, nK, 8]) $ "NCP|NDI"
					nTotGrav -= aDetPag[nJ, 5, nK, 4] * aDetPag[nJ, 5, nK, 13] // Total Gravado
				EndIf
				
			Next
			nTotGrav -= nTotExent
			
			// Elemento: Totales 
			aAuxNodo := {{'montoTotOperacion="#cVal#"', nTotOper, lReq, lCadOrig, .F.},;
				{'montoTotGrav="#cVal#"',     nTotGrav, lReq, lCadOrig, .F.},;
				{'montoTotExent="#cVal#"',    nTotExent, lReq, lCadOrig, .F.},;
				{'montoTotRet="#cVal#"',      nTotRet, lReq, lCadOrig, .F.}}
				
				cAuxXml += ObtNodo(aAuxNodo, cNodoSup, 'retenciones:Totales')
			
			For nPos := 1 To Len(aTImpSat)
				// Elemento: ImpRetenidos 
				aAuxNodo := {{'BaseRet="#cVal#"',          aTImpSat[nPos,1], lOpc, lCadOrig, .F.},;
					{'Impuesto="#cVal#"',        aTImpSat[nPos,3], lOpc, lCadOrig, .F.},;
					{'montoRet="#cVal#"',        aTImpSat[nPos,2], lReq, lCadOrig, .F.},;
					{'TipoPagoRet="#cVal#"',     IIf(nTipPago == 1, cPagProv, cPagDef), lReq, lCadOrig, lCodHTML}}
					
					cAuxXml += ObtNodo(aAuxNodo, cNodoInf, 'retenciones:ImpRetenidos')
			Next
			
			cAuxXml += Strtran(cFinNodo, '#cNomNodo#', 'retenciones:Totales')
			
			// Elemento: Complemento
			cAuxXml += Strtran(cIniNodo, '#cNomNodo#', 'retenciones:Complemento')
			
			If aDetPag[nJ, 14] != cNacional
			
				// Elemento: Pagosaextranjeros 
				aAuxNodo := {{'Version="#cVal#"',               nVersion, lReq, lCadOrig, .F.},;
					{'EsBenefEfectDelCobro="#cVal#"', IIf(Alltrim(aDetPag[nJ, 13]) == "S", "SI", "NO"), lReq, lCadOrig, lCodHTML}}
				
					cAuxXml += ObtNodo(aAuxNodo, cNodoSup, 'pagosaextranjeros:Pagosaextranjeros')
					
				If Alltrim(aDetPag[nJ, 13]) != "S"
					// Elemento: NoBeneficiario 
					aAuxNodo := {{'PaisDeResidParaEfecFisc="#cVal#"', aDetPag[nJ, 14], lReq, lCadOrig, lCodHTML},;
						{'ConceptoPago="#cVal#"',           aDetPag[nJ, 9], lReq, lCadOrig, lCodHTML},;
						{'DescripcionConcepto="#cVal#"',    POSICIONE("SEK", 1, cFil + ADETPAG[NJ][17][1][1][1], "EK_DCONCEP"), lReq, lCadOrig, lCodHTML}}
						
						cAuxXml += ObtNodo(aAuxNodo, cNodoInf, 'pagosaextranjeros:NoBeneficiario')
				Else
					// Elemento: Beneficiario 
					aAuxNodo := {{'RFC="#cVal#"',       aDetPag[nJ, 10], lReq, lCadOrig, lCodHTML},;
						{'CURP="#cVal#"',                aDetPag[nJ, 11], lReq, lCadOrig, lCodHTML},;
						{'NomDenRazSocB="#cVal#"',       aDetPag[nJ, 15], lReq, lCadOrig, lCodHTML},;
						{'ConceptoPago="#cVal#"',        aDetPag[nJ, 12], lReq, lCadOrig, lCodHTML},;
						{'DescripcionConcepto="#cVal#"', POSICIONE("SEK", 1, cFil + ADETPAG[NJ][17][1][1][1], "EK_DCONCEP"), lReq, lCadOrig, lCodHTML}}
						
						cAuxXml += ObtNodo(aAuxNodo, cNodoInf, 'pagosaextranjeros:Beneficiario')
				EndIf
				
				cAuxXml += Strtran(cFinNodo, '#cNomNodo#', 'pagosaextranjeros:Pagosaextranjeros')		
			EndIf
			
			cAuxXml += Strtran(cFinNodo, '#cNomNodo#', 'retenciones:Complemento')
			cAuxXml += Strtran(cFinNodo, '#cNomNodo#', 'retenciones:Retenciones')
	Next
	
	cCadOrig += "|"
	cSello := SellaCadena(cCadOrig) 
	
	cAuxXml := Replace(cAuxXml, '#cSello#', cSello)
Return cAuxXml

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³ObtNodo   ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion ³Forma estructura del nodo                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ObtNodo(aAuxNodo, cTipoNodo, cNomNodo)
Local cAuxNodo   := "" 

	cAuxNodo := AddXML(aAuxNodo)
	cAuxNodo := Strtran(cTipoNodo, '#cValNodo#', cAuxNodo)
	cAuxNodo := Strtran(cAuxNodo, '#cNomNodo#', cNomNodo)
Return cAuxNodo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³ObtPaisSat³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion ³Obtiene el Pais SAT                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ObtPaisSat(cPais)
Local cPaisSat   := ""
	
	If SYA->(DbSeek(xFilial("SYA")+SA2->A2_PAIS))
		cPaisSat := Alltrim(SYA->YA_CVESAT)
	EndIf
Return cPaisSat

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³fVendor   ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion ³Retenciones e Informacion de Pagos                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GetVendor(cBuffer)
Local aDatos	:= {}
Local nloop := 0
Local nTamV := TamSX3("A2_COD")[1]
Local nTamL := TamSX3("A2_LOJA")[1]
    
	cBuffer := Alltrim(cBuffer)
	
	If !Empty(cBuffer)
		If subStr(cBuffer,len(cBuffer),1) != ";"
			cBuffer += ";"
		EndIf
			
		For nloop=1 to len(cBuffer)
			cCadena := substr(cBuffer,1,at(";",cBuffer)-1)
			cBuffer := substr(cBuffer,at(";",cBuffer)+1,len(cBuffer)-at(";",cBuffer))
			
			aAdd(aDatos, { substr(cCadena, 1, nTamV), substr(cCadena, (at("-",cCadena) + 1), nTamL) })
			
			If  Len(cBuffer) == 0
				Exit
			EndIf
		Next nloop
	EndIf
	
Return aDatos

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³fVendor   ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion ³Retenciones e Informacion de Pagos                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fVendor(l1Elem, lTipoRet, aElem)
Local cTitulo	:= OemToAnsi(STR0003) //"Roteiro de Calculo"
Local nFor		:= 0
Local nElem		:= 0
Local MvPar
Local MvParDef	:=""
Local MvRetor	:= ""
Local nX3Tam	:= 0
Private aSit:={}
l1Elem := If (l1Elem = Nil , .F. , .T.)

DEFAULT lTipoRet 	:= .T. 
DEFAULT aElem		:= {}

	cAlias := Alias()		// Salva Alias Anterior
	
	IF lTipoRet
		MvPar:=&(Alltrim(ReadVar()))	// Carrega Nome da Variavel do Get em Questao
		mvRet:=Alltrim(ReadVar())		// Iguala Nome da Variavel ao Nome variavel de Retorno
	EndIF
	
	dbSelectArea("SA2")
	If dbSeek(cFilial)
		CursorWait()
		While !Eof() .And. SA2->A2_FILIAL == cFilial
			Aadd(aSit, Alltrim(SA2->A2_NOME))		//SA2->A2_COD + " - " + SA2->A2_LOJA
			MvParDef += SA2->A2_COD + "-" + SA2->A2_LOJA
			dbSkip()
		Enddo  
		CursorArrow()
	Endif
	
	IF lTipoRet         
		nX3Tam := (GetSx3Cache("A2_COD","X3_TAMANHO") + GetSx3Cache("A2_LOJA","X3_TAMANHO")) + 1
		IF f_Opcoes(@MvPar,cTitulo,aSit,MvParDef,,,l1Elem, nX3Tam)		// Chama funcao f_Opcoes
			CursorWait()
			For nFor := 1 To Len( mVpar ) Step nX3Tam
				IF ( SubStr( mVpar , nFor , nX3Tam ) # "***" )
					mvRetor += SubStr( mVpar , nFor , nX3Tam ) + ";"
				Endif
			Next nFor
		   	If( Empty(mvRetor) )
				mvRetor := Space(99)
			EndIf                       
			&MvRet 	:= mvRetor
			CursorArrow()	
		EndIF	
	EndIF
	
	dbSelectArea(cAlias)		// Retorna Alias

Return( IF( lTipoRet , .T. , MvParDef ) )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³ValidMes  ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion ³Validad mes inicial y mes final                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ValidMes(nValMes)
Local lOk := .F.

	If nValMes >= 1 .And. nValMes <= 12 
		lOk := .T.	
	EndIf
Return lOk

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³ValidAnio ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion ³Valida anio del ejercicio fiscal                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ValidAnio(nValAnio)
Local lOk        := .F.  

	If nValAnio >= 2004 .And. nValAnio <= 2024
		lOk := .T.	
	EndIf
Return lOk

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³ObtDirXML ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion ³Obtener directorio para archivos XML y PDF                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ObtDirXML()
Local lOk := .F.
Local cRuta := ""

	cRuta := cGetFile( '|(*.*)|' , 'Seleccione Diretório', 0 , "C:\", .F., GETF_LOCALHARD + GETF_LOCALFLOPPY + GETF_RETDIRECTORY  )
	
	If !Empty(cRuta)
		MV_PAR06 := cRuta
		lOk := .T.
	EndIf
Return lOk

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³ParamOK   ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion ³Valida los parametros                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ParamOK()
Local lOK := .T.

	If Empty(MV_PAR01) .Or. Empty(MV_PAR02) .Or. Empty(MV_PAR03) .Or. Empty(MV_PAR04) .Or. Empty(MV_PAR05) .Or. Empty(MV_PAR06) .Or.;
		Empty(MV_PAR07) .Or. Empty(MV_PAR08) .Or. Empty(MV_PAR09) .Or. Empty(MV_PAR10) 
			Aviso( OemToAnsi(STR0015), OemToAnsi(STR0017), {STR0016} )
			lOK := .F.
	EndIf
Return lOK

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³VldCveRet ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion ³Valida la clave de retencion                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VldCveRet()
Local cTRetSat := Alltrim(M->FB_TRETSAT)
Local cDestRet := Alltrim(M->FB_DESTRET)
Local lOK := .T.

	If cTRetSat == "25" .And. Empty(cDestRet)
		Aviso( OemToAnsi(STR0015), OemToAnsi(STR0018), {STR0016} )
		lOK := .F.	
	EndIf
Return lOK

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³AddXML      ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion ³Procesa atributos para formar nodo                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AddXML(aDatos)
Local cCadena := ""
Local nLoop   := 0

/*------------------------------------------
|	1.- Nombre Atributo                     |
|	2.- Valor                               |
|	3.- Requerido/Opcional (.T. / .F.)      |
|	4.- Forma Cadena original (.T. / .F.)   |
|	5.- Usa CodHTML()                       |
-------------------------------------------*/

  	For nLoop := 1 To Len(aDatos)
  		If Len(aDatos[nLoop]) > 0
	  		cCadena += AddNodo(aDatos[nLoop][1], aDatos[nLoop][2], aDatos[nLoop][3], aDatos[nLoop][4], aDatos[nLoop][5], '#cVal#' )
	  	EndIf	
  	Next
  	
Return cCadena

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³AddNodo     ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion ³Formatea atributos                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AddNodo(cNomAtrib, xValAtrib, lUso, lCadOr, lCodHTML, cValRep)
Local cAtributo := ""
Local cAuxAtrib := Replace(cNomAtrib, '="#cVal#"', '')
	
	// Procesa valores tipo numerico
	If Valtype(xValAtrib) == "N"
		If cAuxAtrib $ 'Version'
			cAtributo := Transform(xValAtrib, cPictVer)
		ElseIf cAuxAtrib $ 'montoTotOperacion|montoTotGrav|montoTotExent|montoTotRet|BaseRet|montoRet'
			If !Empty(xValAtrib)
				cAtributo := Transform(xValAtrib, cPictNum)
			Else
				cAtributo := Transform(0, cPictNum)
			EndIf
		ElseIf cAuxAtrib $ 'MesIni|MesFin|Ejerc|ConceptoPago'
			If !Empty(xValAtrib)
				cAtributo := Transform(xValAtrib, cPictInt)
			ElseIf Empty(xValAtrib) .And. lUso
				aAdd(aLogErr, {/*ORD Pago; Proveedor; Tienda; Atributo; Valor*/})
			EndIf
		EndIf
		
		IIf(lCadOr, cCadOrig += (CodHTML(cAtributo) + "|"), "") // Forma Cadena Original
		cAtributo := Strtran(cNomAtrib, cValRep, AllTrim(cAtributo)) + Space(1)
	
	// Procesa valores tipo caracter	
	ElseIf Valtype(xValAtrib) == "C"
		If !Empty(xValAtrib)
			IIf(lCadOr, cCadOrig += (CodHTML(xValAtrib) + "|"), "") // Forma Cadena Original
			cAtributo := Strtran(cNomAtrib, cValRep, CodHTML(xValAtrib, lCodHTML)) + Space(1)
		ElseIf Empty(xValAtrib) .And. lUso
			aAdd(aLogErr, {/*ORD Pago; Proveedor; Tienda; Atributo; Valor*/})
		EndIf
	EndIf
	
Return cAtributo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³CodHTML     ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion ³Caracteres HTML                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function CodHTML(cTexto, lCodHtml)
Local cRet   := ""                    
Local nChar	 :=	0
Default lCodHtml := .F.

	If !Empty(cTexto)
		For nChar=1 to Len(cTexto)     
			If nChar<Len(cTexto)
				If Substr(cTexto,nChar,1)==" " .and. Substr(cTexto,nChar,1)==Substr(cTexto,nChar+1,1)
					Loop
				Else
					cRet:=cRet+Substr(cTexto,nChar,1)
				Endif
			Else
				cRet:=cRet+Substr(cTexto,nChar,1)	      
			Endif
		Next
		cRet := Alltrim(cRet)
	Endif
	
	If lCodHtml
		cRet := Replace(cRet, '&', '&amp;')
		cRet := Replace(cRet, "‘", '&apos;')
		cRet := Replace(cRet, '"', '&quot;')
		cRet := Replace(cRet, '<', '&lt;')
		cRet := Replace(cRet, '>', '&gt;')
	EndIf
	
Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³LeeCert     ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion ³Lee archivo de certificado                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LeeCert()
Local cBuffer	:= ""
Local nFor		:= 0
Local nHandle
Local lRet      := .F.
Local cLinea    := ""
Local nloop     := 0
Local ctemp	:= ""
Local cTipo	:= ""
Local cFile := &(SuperGetMv("MV_CFDDIRS",,""))+SuperGetMv("MV_CFDI_CP",,"")

	nHandle := FT_FUse(cFile)
	// Se hay error al abrir el archivo
	If  nHandle = -1
		MsgAlert(STR0019 + cFile)  //"El archivo" padron "no puede abrirse."
	return ""
	Endif
	// Se posiciona en la primera línea
	FT_FGoTop()
	
	While !FT_FEOF()
		cLinea := FT_FReadLn() // lee cada línea del archivo
		If Alltrim(cLinea) <> "-----BEGIN CERTIFICATE-----" .And. Alltrim(cLinea) <> "-----END CERTIFICATE-----"
			cBuffer += Alltrim(cLinea)
		EndIf
		FT_FSKIP() // Salta a siguiente línea
	End
	
	// Fecha o Arquivo
	FT_FUSE()
		
Return cBuffer

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³SellaCadena ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion ³Crea sello con la cadena original                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SellaCadena(cCadena)
Local cSello := ""

	cSello := LjHex2Asc(SHA1(cCadena,2))
	cSello := PrivSignRSA(&(SuperGetMv("MV_CFDDIRS",,""))+SuperGetMv("MV_CFDI_KP",,""),cSello,2,"assinatura")
	cSello := ENCODE64(cSello)	
Return cSello

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³CreaArch    ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion ³Crea archivo                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CreaArch(cNomArch, cExt)
Local nHdle     := 0
Local cDrive    := ""
Local cNewFile  := cDir + cNomArch

	SplitPath(cNewFile,@cDrive,@cDir,@cNomArch,@cExt)
	cDir := cDrive + cDir
	Makedir(cDir)
	cNomArc := cDir + cNomArch + cExt   

	nHdle := FCreate (cNomArc,0)
	If nHdle == -1
		Aviso( OemToAnsi(STR0003), OemToAnsi(STR0011 + cNomArc), {STR0005} )
	EndIf
Return nHdle

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³GrabaTexto  ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion |Graba datos en archivo                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GrabaTexto(cArcXml, nHdle, lClose, lEncode)
Default lClose := .F.
Default lEncode := .F.
   
    If lEncode
		cArcXml := ENCODEUTF8(cArcXml)
	EndIf
	FWrite(nHdle, cArcXml)
	If lClose
		FClose (nHdle)
	EndIf
Return  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³fEnvMail    ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion |Envia e-mail                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fEnvMail(aXML)
Local cAccount    := GetMV("MV_RELACNT",,"" )
Local cPassword   := GetMV("MV_RELPSW",,""  )
Local cServer     := GetMV("MV_RELSERV",,"" )        
Local lUseSSL     := GetMv("MV_RELSSL")	
Local lAuth       := GetMv("MV_RELAUTH")	
Local nPort       := GetMv("MV_SRVPORT",,25)
Local oMailServer := Nil
Local oMessage    := Nil
Local cFrom       := cAccount    
Local cAttach     := ""
Local cEmailBcc   := ""
Local cError      := "" 
Local cEmailTo    := ""
Local cArchivo    := ""
Local lresult     := .F.
Local nX          := 0
Local nI          := 0
Local nPos        := 0
Local cEMailAst   := STR0024
Local cSrvDir     := Curdir()
Local _aAnexo := {}
	
	// Valida si existe Cuenta de Correo
	If 	Empty(cAccount)
		Help(" ",1,"SEMCONTA")
		Return(.F.)
	EndIf

	// Valida si existe contraseña de la cuenta de correo
	If 	Empty(cPassword)
		Help(" ",1,"SEMSENHA")
		Return(.F.)
	EndIf
	
	// Valida si existe servidor SMTP
	If 	Empty(cServer)
		Help(" ",1,"SEMSMTP")
		Return(.F.)
	EndIf
	
	// Valida que exista puerto
	If Empty(nPort)
		nPort := 25
	EndIf
	
	For nPos := 1 To Len(aXML)
		
		If aXML[nPos, 3] == "Timbrado" .Or. !lEnvTimb
		
			cEmailTo := aXML[nPos, 2] 
			
			If !Empty(cEmailTo)
				cArchivo := Replace(aXML[nPos, 1], ".xml", "")
				
				aAdd(_aAnexo, cDir + cArchivo + ".xml")
				aAdd(_aAnexo, cDir + cArchivo + ".pdf")
			
				If !lAuth 
					
					For nI:= 1 to Len(_aAnexo)
						cAttach += _aAnexo[nI] + "; "
					Next nI
					
					CONNECT SMTP SERVER cServer ACCOUNT cAccount PASSWORD cPassword RESULT lResult
					
					If lResult
						SEND MAIL FROM cFrom ;
						TO      	cEmailTo;
						BCC     	cEmailBcc;
						SUBJECT 	cEMailAst;
						BODY    	cEMailAst;
						ATTACHMENT  cAttach  ;
						RESULT lResult
						
						If !lResult
							GET MAIL ERROR cError
							Help(" ",1,STR0020,,cError,4,5)	
						EndIf
						
						DISCONNECT SMTP SERVER
						
					Else
						//Erro na conexao com o SMTP Server
						GET MAIL ERROR cError
						
						Help(" ",1,STR0020,,cError,4,5)
						
						
					EndIf
					DISCONNECT SMTP SERVER
				Else
						//Instancia o objeto do MailServer
						oMailServer:= TMailManager():New()
						oMailServer:SetUseSSL(lUseSSL)
						oMailServer:SetUseTLS(.T.) 	
						oMailServer:Init("pop.totvs.com.br",cServer,cAccount,cPassword,0,nPort)
						
							//Definição do timeout do servidor
					   	If oMailServer:SetSmtpTimeOut(120) != 0
					   		Help(" ",1,STR0020,,STR0021 ,4,5)
					        Return .F.
					    EndIf
				
					    //Conexão com servidor
					    nErr := oMailServer:smtpConnect()
						If nErr <> 0
							Help(" ",1,STR0020,,oMailServer:getErrorString(nErr),4,5)
							oMailServer:smtpDisconnect()
							Return .F.
						EndIf
						
						//Autenticação com servidor smtp
						nErr := oMailServer:smtpAuth(cAccount, cPassword)
						If nErr <> 0
							Help(" ",1,STR0020,,STR0022 + oMailServer:getErrorString(nErr),4,5)
							oMailServer:smtpDisconnect()
							return .F.
						EndIf
						
						//Cria objeto da mensagem+
						oMessage := tMailMessage():new()
						oMessage:clear()
						oMessage:cFrom := cFrom 
						oMessage:cTo := cEmailTo 
						oMessage:cCc := cEmailBcc
						oMessage:cSubject :=  cEMailAst
					
						oMessage:cBody := cEMailAst
						
						For nX := 1 to Len(_aAnexo)
							oMessage:AddAttHTag("Content-ID: <" + _aAnexo[nX] + ">")
							oMessage:AttachFile(_aAnexo[nX])
						Next nX
						
						//Dispara o email	
						nErr := oMessage:send(oMailServer)
						If nErr <> 0
							Help(" ",1,STR0020,,STR0023 + oMailServer:getErrorString(nErr),4,5)
							oMailServer:smtpDisconnect()
							Return .F.
						Else
							//ApMsgInfo("E-mail enviado com sucesso", "SUCESSO")
							lResult := .T.
						EndIf
						
						//Desconecta do servidor
						oMailServer:smtpDisconnect()
			
				EndIF
				Iif( File( cSrvDir + cArchivo + ".xml"), FErase( cSrvDir + cArchivo + ".xml"), "" )
				Iif( File( cSrvDir + cArchivo + ".pdf"), FErase( cSrvDir + cArchivo + ".pdf"), "" )
			Endif
		EndIf
	Next

Return(lResult)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³fUpdRetPag  ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion |Actualiza tabla SEK                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fUpdRetPag(aOrdPag, cXml)
Local nI := 0	
Local nJ := 0 
	
	For nI := 1 To Len(aOrdPag)
		For nJ := 1 To Len(aOrdPag[nI])
			SEK->(dbGoTo(aOrdPag[nI,nJ,2]))
			If Alltrim(aOrdPag[nI,nJ,1]) == Alltrim(SEK->EK_ORDPAGO)
				RecLock("SEK",.F.)
				Replace SEK->EK_XMLRET With cXml
				Replace SEK->EK_UUID With cUUID	
				Replace SEK->EK_FECTIMB With STOD(cFechaTim)	
				MsUnLock()
			EndIf
		Next
	Next
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función    ³CFDiRecNom³ Autor ³ Raul Ortiz Medina    ³ Fecha³ 12/06/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripción³ Timbrado de CFDi con complemento de recibo de nómina      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxis   ³ CFDiRecNom( aRecibos )                                    ³±±
±±³           ³ aRecibos - Lista de archivos a procesar                   ³±±
±±³           ³ [x,1] - Nombre del archivo xml                            ³±±
±±³           ³ [x,2] - Regresa UUID o mensaje de error (*)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso        ³ TimbreRecNom                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function CFDiRecRet( aRecibos )
Local aArea    := GetArea()
Local cRutaSmr := &(SuperGetmv( "MV_CFDSMAR" , .F. , "GetClientDir()" ))	// Ruta local en donde se procesarán los archivos
Local cCFDiUsr := SuperGetmv( "MV_CFDI_US" , .F. , "" )						// Usuario del servicio web
Local cCFDiCon := SuperGetmv( "MV_CFDI_CO" , .F. , "" )						// Contraseña del servicio web
Local cCFDiPAC := SuperGetmv( "MV_CFDI_PA" , .F. , "" )						// Rutina a ejecutar (PAC)
Local cCFDiAmb := SuperGetmv( "MV_CFDI_AM" , .F. , "T" )					// Ambiente (Teste o Produccion)
Local cCFDiPub := SuperGetmv( "MV_CFDI_CE" , .F. , "" )						// Archivo de llave pública (.cer)
Local cCFDiPri := SuperGetmv( "MV_CFDI_PR" , .F. , "" )						// Archivo de llave privada (.key)
Local cCFDiCve := SuperGetmv( "MV_CFDI_CL" , .F. , "" )						// Clave de llave privada para autenticar WS
Local nCFDiCmd := SuperGetmv( "MV_CFDICMD" , .F. , 0 )						// Mostrar ventana de comando del Shell: 0=no, 1=si
Local lProxySr := SuperGetmv( "MV_PROXYSR" , .F. , .F. )					// Emplear Proxy Server?
Local cProxyIP := SuperGetmv( "MV_PROXYIP" , .F. , "" )						// IP del Proxy Server
Local nProxyPt := SuperGetmv( "MV_PROXYPT" , .F. , 0 )						// Puerto del Proxy Server
Local lProxyAW := SuperGetmv( "MV_PROXYAW" , .F. , .F. )					// Autenticación en Proxy Server con credenciales de Windows?
Local cProxyUr := SuperGetmv( "MV_PROXYUR" , .F. , "" )						// Usuario para autenticar Proxy Server
Local cProxyPw := SuperGetmv( "MV_PROXYPW" , .F. , "" )						// Clave para autenticar Proxy Server
Local cProxyDm := SuperGetmv( "MV_PROXYDM" , .F. , "" )						// Dominio para autenticar Proxy Server
Local cNameCFDI:= ""
Local cNameOrig:= ""
Local cRutina  := "Timbrado" + Trim(cCFDiPAC) + ".exe "
Local cParametros := ""
Local cProxy   := "[PROXY]"
Local cIniFile := "TimbradoCFDi.ini" //"TimbradoCFDi.ini"
Local cBatch   := "Timbrado.bat" //"Timbrado.bat"
Local nHandle  := 0
Local nLoop    := 0
Local nOpc     := 0
Local lRet     := .F.
Local cRutaCFDI:= cRutaSmr + "Recibos\"

Private cError   := ""  //Contiene el numero de error
Private cDetalle := ""  //Contiene el detalle del error, cuando el timbre no es generado
Private cUUID 		:= ""
Private cFechaTim 	:= ""

	If Empty(cRutaSmr) .Or. Empty(cCFDiUsr) .Or. Empty(cCFDiCon) .Or. Empty(cCFDiPAC)
		Aviso( STR0025 , STR0026, {STR0027} )  // Faltan parámetros por definir para este proceso
		Return lRet
	Endif

	// Valida ruta de alojamiento del ejecutable de timbrado
	If !( cRutaSmr == Strtran( cRutaSmr , " " ) )
		Aviso( STR0025 , STR0028, {STR0027} )  // La ruta del ejecutable de timbrado no es válida
		Return lRet
	Endif

	// Verifica la existencia del EXE de WS para timbrado
	If !File( cRutaSmr + Trim(cRutina) )
		Aviso( STR0025 , STR0029 + cRutaSmr + cRutina , {STR0027} )  // No existe el cliente de servicio web: ...exe
		Return lRet
	Endif

	// Parámetros para el Proxy Server
	cProxy += "[" + If( lProxySr , "1" , "0" ) + "]"
	cProxy += "[" + cProxyIP + "]"
	cProxy += "[" + lTrim( Str( nProxyPt ) ) + "]"
	cProxy += "[" + If( lProxyAW , "1" , "0" ) + "]"
	cProxy += "[" + If( lProxyAW , "" , cProxyUr ) + "]"
	cProxy += "[" + If( lProxyAW , "" , cProxyPw ) + "]"
	cProxy += "[" + If( lProxyAW , "" , cProxyDm ) + "]"

	// Parametros obligatorios: (1)Usuario, (2)Password, (3)Factura.xml, (4)Ambiente,
	cParametros := cCFDiUsr + " " + cCFDiCon + " " + cIniFile + " " +cCFDiAmb +  " " 
	// otros parametros segun el PAC: (5)Archivo.cer, (6)Archivo.key, (7)ClaveAutenticacion, (8)., (9)Timbrar/Cancelar, (10)Parametros del Proxy
	cParametros += cCFDiPub + " " + cCFDiPri + " " + cCFDiCve + " . T " + cProxy

	// Visualización de ventana de comando
	If nCFDiCmd < 0 .Or. nCFDiCmd > 10
		nCFDiCmd := 0
	Endif

	// Archivo .ini con la lista de CFDi a timbrar
	nHandle	:= FCreate( cRutaSmr + cIniFile )

	If nHandle == -1
		Aviso( STR0025 , STR0030 + cRutaSmr, {STR0027} )  // No es posible crear archivo temporal en la ruta ...
		Return lRet
	Endif

	FWrite( nHandle, "[RECIBOS]" + CRLF )

	// Copiar archivos .xml del servidor a la ruta del smartclient o la establecida (StartPath...\CFD\RECIBOS\xxx...xxx.XML a x:\totvs\protheusroot\bin\smartclient)
	MakeDir( cRutaCFDI )

	For nLoop := 1 to Len( aRecibos )
		cNameCFDI := aRecibos[nLoop , 1 ]

		If File( cRutaCFDI + cNameCFDI )
			FErase( cRutaCFDI + cNameCFDI )
		Endif

		If File( cRutaCFDI + cNameCFDI + ".out" )
			FErase( cRutaCFDI + cNameCFDI )
		Endif

		__CopyFile( cDir + cNameCFDI , cRutaCFDI + cNameCFDI )

		FWrite( nHandle, cNameCFDI + CRLF )
	Next nLoop

	fClose( nHandle )

	If nCFDiCmd == 3 .Or. nCFDiCmd == 10
		nHandle	:= FCreate( cRutaSmr + cBatch )
		If nHandle == -1
			Aviso( STR0025 , STR0031 + cRutaSmr, {STR0027} )  // No es posible crear archivo de comandos en la ruta ...
			Return lRet
		Endif

		FWrite( nHandle, cRutaSmr + cRutina + Trim(cParametros) + CRLF )
		FWrite( nHandle, "Pause" + CRLF )
		fClose( nHandle )

		nOpc := WAITRUN( cRutaSmr + cBatch, nCFDiCmd )

	Else
		// Ejecuta cliente de servicio web
		nOpc := WAITRUN( cRutaSmr + cRutina + Trim(cParametros), nCFDiCmd )	// SW_HIDE
	Endif

	ProcRegua(Len(aRecibos))
	For nLoop := 1 to Len( aRecibos )
		IncProc("Actualizando recibos con el timbre fiscal " + Alltrim(Str(nLoop)) + "/" + Alltrim(Str(Len(aRecibos))))
		cNameCFDI := aRecibos[nLoop , 1 ]

		If nOpc > 0 .Or. !File( cRutaCFDI + cNameCFDI + ".out" )
			Conout( ProcName(0) + ": " + STR0032 + cNameCFDI )
			aRecibos[ nLoop , 3 ] := "*" + STR0032

		Else
			//  Copia respuesta del WS a la carpeta original
			__CopyFile( cRutaCFDI + cNameCFDI + ".out" , cDir + cNameCFDI + ".out" )

			//Validar si se genero el timbre y si es asi se debe actualizar el campo F2_TIMBRE
			If  LeeXMLOut( cDir, cRutaCFDI, cNameCFDI, @cError, @cDetalle )
			
				fUpdRetPag(aRecibos[nLoop][4],aRecibos[nLoop][1] )
				// Nuevo CFDi en el Remote
				Ferase( cRutaCFDI + cNameCFDI )
				Frename( cRutaCFDI + cNameCFDI + ".timbre" , cRutaCFDI + cNameCFDI )
				__CopyFile( cRutaCFDI + cNameCFDI , cDir + cNameCFDI )
				//Ferase( cDir + cNameOrig)
				Ferase( cDir + cNameCFDI + ".out" )
				// Flag de proceso correcto
				aRecibos[ nLoop , 3 ] := "Timbrado"
				lRet := .T.
			Else
				Conout( ProcName(0) + ": " + STR0033 + cNameCFDI + CRLF + cError + If( Empty(cDetalle), "", " - " ) + cDetalle )
				aRecibos[ nLoop , 3 ] := "*" + If( !Empty(cError), cError + If( Empty(cDetalle), "", " - " ) + cDetalle, STR0033)
			Endif

		Endif

		// Eliminar temporales
		Ferase( cRutaCFDI + cNameCFDI )
		Ferase( cRutaCFDI + cNameCFDI + ".out" )
	Next nLoop

	GrabaLog( cRutaSmr + "Errores\", aRecibos )

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función    ³ LeeXMLOut³ Autor ³ Raul Ortiz Medina    ³ Data ³ 18/12/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripción³ Valida si el archivo .OUT obtenido del WS contiene TFD    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxis   ³ LeeXMLOut( ruta , archivo , @error , @detalle )           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso        ³ CFDiRecNom                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function LeeXMLOut(cRutaSrv, cRuta, cNombre, cError, cDetalle)
Local oXML
Local cXML     := ""
Local cArchiOUT:= cRutaSrv + cNombre + ".out"   //Archivo recibido del servicio web
Local cTimbre  := ""
Local lRet     := .F.
	
	cUUID 		:= ""
	cFechaTim 	:= ""


	If Substr(cArchiOUT,1,1) == IIf( IsSrvUnix() , "/" , "\" )
		cArchiOUT := Substr(cArchiOUT,2)
	Endif
	
	oXml := XmlParserFile(cArchiOUT, "", @cError, @cDetalle )
	
	If valType(oXml) == "O"				//Es un objeto
		SAVE oXml XMLSTRING cXML
	
		If AT( "ERROR" , Upper(cXML) ) > 0	// El archivo tiene errores
			If AT( "CFDI:ERROR" , Upper(cXML) ) > 0
				If 	ValType(oXml:_RETENCIONES_ERROR) == "O"
					cError := oXml:_RETENCIONES_ERROR:_CODIGO:TEXT
					cDetalle := oXml:_RETENCIONES_ERROR:_RETENCIONES_DESCRIPCIONERROR:TEXT
				Endif
			ElseIf 	ValType(oXml:_ERROR) == "O"
				cError := oXml:_ERROR:_CODIGO:TEXT
				cDetalle := oXml:_ERROR:_DESCRIPCIONERROR:TEXT
		    Endif
		Else							// Obtener timbre
			// <ARL 14/11/2011> sefactura... <ARL 05/01/2011> Cambio (correccion) del PAC; v3.2 CFDi y v2.2 CFD
			If At( "RETENCIONES:RETENCIONES " , Upper(cXml) ) > 0
				// Se recibe todo el CFDi con el certificado del SAT (TFD)
				If At( "TFD:TIMBREFISCALDIGITAL " , Upper(cXml) ) > 0
					cTimbre 	:= oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_COMPLEMENTO:_TFD_TIMBREFISCALDIGITAL:_NOCERTIFICADOSAT:TEXT
					cUUID 		:= oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_COMPLEMENTO:_TFD_TIMBREFISCALDIGITAL:_UUID:TEXT
			 		cFechaTim 	:= REPLACE(SUBSTR(oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_COMPLEMENTO:_TFD_TIMBREFISCALDIGITAL:_FECHATIMBRADO:TEXT,1,10),"-","")
				ElseIf At( "TIMBREFISCALDIGITAL:TIMBREFISCALDIGITAL " , Upper(cXml) ) > 0
					// Version anterior a 2012 de sefactura
					cTimbre := oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_COMPLEMENTO:_TIMBREFISCALDIGITAL_TIMBREFISCALDIGITAL:_NOCERTIFICADOSAT:TEXT
					cUUID 		:= oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_COMPLEMENTO:_TIMBREFISCALDIGITAL_TIMBREFISCALDIGITAL:_UUID:TEXT
			 		cFechaTim 	:= REPLACE(SUBSTR(oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_COMPLEMENTO:_TIMBREFISCALDIGITAL_TIMBREFISCALDIGITAL:_FECHATIMBRADO:TEXT,1,10),"-","")
				Endif
				If !Empty( cTimbre )
					lRet := AddTimbre2(cRuta, cNombre, cXml)
				Endif
			ElseIf At( "TFD:TIMBREFISCALDIGITAL " , Upper(cXml) ) > 0
				// Se recibe solo el certificado
				lRet := AddTimbre(cRuta, cNombre, cXml)
				cUUID 		:= oXml:_TFD_TIMBREFISCALDIGITAL:_UUID:TEXT
			 	cFechaTim 	:= REPLACE(SUBSTR(oXml:_TFD_TIMBREFISCALDIGITAL:_FECHATIMBRADO:TEXT,1,10),"-","")
			Endif
			// <\ARL>
		Endif
	Else								// Regresar contenido del archivo como texto del error (sefactura no regresa formato xml)
		cError := If(Empty(cError), "", cError + CRLF) + MemoRead( cRuta + cNombre + ".out")
	Endif
	
	oXml := Nil

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función    ³ AddTimbre³ Autor ³ Alberto Rodriguez    ³ Data ³ 18/12/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripción³ Integra timbre fiscal en CFDi (temporales)                ³±±
±±³           ³ El WS devuelve solo TFD                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxis   ³ AddTimbre( ruta , archivo , oXML )                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso        ³ LeeXMLOut                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AddTimbre(cRutaXML, cArchivo, cTimbre)
Local cFile		:= cRutaXML + cArchivo
Local nHandle	:= 0
Local aInfoFile	:= {}
Local nSize		:= 0
Local cXML		:= ""
Local nIni		:= 0 
Local cUTF8		:= Chr(239) + Chr(187) + Chr(191)
Local lRet		:= .F.

	// Leer xml's como string
	Begin Sequence
	   
		// xml enviado a timbrar
		If !( File( cFile ) )
			Break
		EndIf
	
		nHandle 	:= fOpen( cFile )
	
		If nHandle <= 0
			Break
		EndIf
	
		aInfoFile	:= Directory( cFile )
		nSize		:= aInfoFile[ 1 , 2 ]
		cXML		:= fReadStr( nHandle , nSize )
		fClose( nHandle )
	
		nIni := At( "</retenciones:Complemento>" , cXML)
	
		If nIni == 0
			Conout( ProcName(0) + ": " + STR0034 + " " + cArchivo + ".out" )
			Break
		EndIf
	
		// Inserta nodo del timbre fiscal
		cXML := Substr(cXML, 1, nIni-1) + ;
				Space(8) + cTimbre + CRLF + ;
				Substr(cXML, nIni)
	
		// Codificacion UTF-8
		If Substr(cXML,1,1) == "<"
			cXML := Strtran( cXML , cUTF8 )
			cXML := cUTF8 + cXML // EncodeUTF8( cXML )
		Endif
	
		// Graba el xml actualizado
		If ( nHandle := fCreate( cFile + ".timbre" ) ) <> -1 
			If fWrite( nHandle , cXML ) == Len(cXML)
				lRet := .T.
			Endif
			fClose( nHandle )
		Endif
	
	End Sequence

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función    ³ GrabaLog ³ Autor ³ Alberto Rodriguez    ³ Fecha³ 19/12/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripción³ Graba log de recibos no timbrados                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxis   ³ GrabaLog( cRuta , aRecibos )                              ³±±
±±³           ³ [x,1] - Nombre del archivo xml                            ³±±
±±³           ³ [x,2] - *mensaje de error                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso        ³ CFDiRecNom       		                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GrabaLog(cRuta , aRecibos)
Local cArchivo  := DtoS(dDataBase) + Strtran(Time(), ":") + ".log"
Local nHandle	:= FCreate(cRuta + cArchivo)
Local nLoop		:= 0
Local lRet		:= .F.

If !(nHandle == -1)
	For nLoop := 1 to Len(aRecibos)
		FWrite(nHandle, aRecibos[nLoop,1] + " " + aRecibos[nLoop,3] + CRLF)
	Next
	FClose(nHandle)
	lRet := .T.
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función    ³AddTimbre2³ Autor ³ Alberto Rodriguez    ³ Data ³ 18/12/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripción³ Integra timbre fiscal en CFDi (temporales)                ³±±
±±³           ³ El WS devuelve TFD integrado en CFDi                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxis   ³ AddTimbre( ruta , archivo , oXML )                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso        ³ LeeXMLOut                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AddTimbre2(cRutaXML, cArchivo, cXML)
Local cFile		:= cRutaXML + cArchivo + ".out"

Local nIni		:= 0
Local lRet		:= .F.

// Leer xml recibido como string
Begin Sequence

	nIni		:= At( ":TimbreFiscalDigital " , cXML)

	If nIni == 0
			Conout( ProcName(0) + ": " + STR0034 + " " + cArchivo + ".out" )
		Break
	EndIf

	// Graba copia del xml recibido
	lRet := __CopyFile( cFile , cRutaXML + cArchivo + ".timbre" )

End Sequence

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³fUpdRetTmp  ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion |Actualiza tabla Temporal                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fUpdRetTmp(aOrdPag)
Local nI := 0	
Local nJ := 0 
Local nK := 0
	
	dbSelectArea(cArqTmp)
	(cArqTmp)->(dbGoTop())	
	For nI := 1 To Len(aOrdPag)
		IF aOrdPag[nI,3] == "Timbrado"
			For nJ := 1 To Len(aOrdPag[nI][4])
				For nK := 1 To Len(aOrdPag[nI][4][nJ])
					If (cArqTmp)->(dbseek(aOrdPag[nI,5]+aOrdPag[nI,4,nJ,nK,1]))
						If Alltrim(aOrdPag[nI,4,nJ,nK,1]) == Alltrim((cArqTmp)->NUMERO)
							RecLock(cArqTmp, .F.)
								Replace (cArqTmp)->XML With aOrdPag[nI,1]
							MsUnLock()
						EndIf
					EndIf
				Next
			Next
		EndIf
	Next
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³ImpPDF      ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion |Impresion de archivo                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ImpPDF(cXmlNom,cPdfNom)
Local cCaminhoXML 	:= ""
Local cPath 		:= Replace( cDir, "\\", "\" )
Local oXML			:= NIL
Local cAviso			:= ""
Local cErro			:= ""
Local oPrinter
Local nX := 0
Local lRet := .F.

local aItens := {}
Local cArq := ""
Local cFileAux := ""
Local cError :=""
Local cDetalle:=""
Local cRutaSmr := &(SuperGetmv( "MV_CFDSMAR" , .F. , "GetClientDir()" ))

PRIVATE  cBuffer     := ""
PRIVATE oFont  := NIL
PRIVATE oFont1  := NIL
PRIVATE oFont2  := NIL
PRIVATE oFont3  := NIL
PRIVATE oFont4  := NIL
PRIVATE oFont5  := NIL
PRIVATE oFont6  := NIL
PRIVATE oFont7  := NIL
PRIVATE cCadenaOr := "||"

	cCaminhoXML := Replace( cDir + cXmlNom, "\\", "\" )

	IF ISSRVUNIX()
		cCaminhoXML := Replace( cCaminhoXML, "\", "/" )
		cCaminho := Replace( cDir, "\", "/" )
		cPath := Replace( cPath, "\", "/" )
	End If

	oPrinter      := FWMSPrinter():New(cPdfNom,6,.F.,cRutaSmr,.T.,,,,,.F.)

	oFont1 := TFont():New('Courier new',,40,.T., .T.)
	oFont := TFont():New( "ARIAL", , 07, .T., .F.)
	oFont2 := TFont():New( "ARIAL", , 05, .T., .F.)
	oFont3 := TFont():New( "ARIAL", , 12, .T., .T.)
	oFont4 := TFont():New( "ARIAL", , 07, .T., .T.)
	oFont5 := TFont():New( "ARIAL", , 05, .T., .T.)
	oFont6 := TFont():New( "ARIAL", , 07, .T., .F.)
	oFont7 := TFont():New( "ARIAL", , 05, .T., .F.)
	oFont8 := TFont():New("Arial",,15,.T., .T.)
	If FILE(cCaminhoXML)//+ cfile/*/ + cFile + ".XML"/*/
		oXML := XmlParserFile(cCaminhoXML, "", @cError, @cDetalle )
	EndIf

	If oXML == NIL
		Return ""
	EndIf

	oPrinter:setDevice(IMP_PDF)
	oPrinter:cPathPDF := cPath

	oPrinter:StartPage()
	ImprRecNom(oPrinter,oXml)
	oPrinter:EndPage()

	oPrinter:SetViewPDF(.F.) 
	oPrinter:Print()
	FreeObj(oPrinter)
	oPrinter := Nil
	If FILE(cRutaSmr + replace(cXmlNom,".xml",".rel"))
		FERASE(cRutaSmr + replace(cXmlNom,".xml",".rel"))
	EndIf
	//
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³ImprRecNom  ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion |Impresion de archivo                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImprRecNom(oPrinter,oXml)
Private msg	:= ""
Private li	:= 0
Private cPict1		:=	"@E 999,999,999.99"
Private cPict2 		:=	"@E 99,999,999.99"
Private cPict3 		:=	"@E 999,999.99"
Private nEsp1 := 10
Private nEsp2 := 10
Private nEsp3 := 15
Private nEsp4 := 25
Private nEspLi1 := 5
Private nEspLi3 := 15
Private nEspLi2 := 10

	ImpEnc(oPrinter,oXml)
	fLanca(oPrinter,oXML)
	fRodape(oPrinter,oXML)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³ImpEnc      ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion |Impresion de archivo                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpEnc(oPrinter,oXml)

	Local cMesIni      := oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_PERIODO:_MESINI:TEXT
	Local cMesFin       := oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_PERIODO:_MESFIN:TEXT
	Local cEJERC       := oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_PERIODO:_EJERC:TEXT

	Local cFechExp := oXml:_RETENCIONES_RETENCIONES:_FECHAEXP:TEXT

	cFechExp := Substr(cFechExp, 1, 10)

	//fCarLogo(@cFileLogo)
	oPrinter:Line(5,5,820,5,,"-2") //Linea lateral izquierda
	oPrinter:Line(5,585,820,585,,"-4") //Linea lateral derecha
	oPrinter:Line(5,5,5,585,,"-4")//Linea horizontal de marco

	LI += 30
	oPrinter:Say(LI,175,STR0037,oFont8)
	LI += 15
	oPrinter:Say(LI,235,STR0098,oFont8)
	LI += 15
	oPrinter:Say(LI,300,STR0099,oFont5)
	
	
	LI += 10
	oPrinter:Say(LI,450,STR0080,oFont5)
	oPrinter:Say(LI,495,STR0081,oFont5)
	oPrinter:Say(LI,540,STR0082,oFont5)
	
	LI += 10
	cuadrosEnc(LI,450,oPrinter,retMes(cMesIni))
	cuadrosEnc(LI,495,oPrinter,retMes(cMesFin))
	cuadrosEnc(LI,540,oPrinter,cEJERC)
	
	LI += 25
	oPrinter:Say(LI,450,STR0039,oFont5)//Fecha expedicion
	oPrinter:Say(LI,504,cFechExp,oFont5)

	LI += 8
	oPrinter:Say(LI,450,STR0040,oFont5)//Numero de certificado
	oPrinter:Say(LI,504,oXml:_RETENCIONES_RETENCIONES:_NUMCERT:TEXT,oFont5)

	cCadenaOr +=  oXml:_RETENCIONES_RETENCIONES:_VERSION:TEXT
	cCadenaOr += "|" + oXml:_RETENCIONES_RETENCIONES:_NUMCERT:TEXT
	cCadenaOr += "|" + oXml:_RETENCIONES_RETENCIONES:_FECHAEXP:TEXT
	cCadenaOr += "|" + oXml:_RETENCIONES_RETENCIONES:_CVERETENC:TEXT
	If ObtUidXML(oXml,"DESCRETENC")
		cCadenaOr += "|" + oXml:_RETENCIONES_RETENCIONES:_DESCRETENC:TEXT //si trae datos
	EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³fLanca      ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion |Impresion de archivo                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fLanca(oPrinter,oXML)   // Impressao dos Lancamentos
Local cString	:= "" //Transform(aLanca[nConta,5],cPict2)
Local nI		:= 0
Local cImpGrv	:= ""
Local cImpExc	:= ""
Local cMesIni       := oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_PERIODO:_MESINI:TEXT
Local cMesFin       := oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_PERIODO:_MESFIN:TEXT
Local cEJERC        := oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_PERIODO:_EJERC:TEXT
Local cNac:= oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_RECEPTOR:_NACIONALIDAD:TEXT
Local cBenfect := ""
Local cImp := ""
Local nLiAuxDesc := 0
Local cStrAux := ""
Local nX := 1
Local nLong := 1
Local nXAux := 42
Local cCveRet := oXml:_RETENCIONES_RETENCIONES:_CVERETENC:TEXT
Local cRtSat := SuperGetMV("MV_RTCVRET", .T., '')
Local cImpSat  := SuperGetMV("MV_RTCVIMP", .T., '')
Local nI := 0

	LI += nEspLi1
	oPrinter:Line(LI,5,LI,585,,"-4")

	LI += nEspli3
	oPrinter:Line(LI,5,LI,585,,"-4")
	oPrinter:Say(LI -= 5,215,STR0041,oFont3)//DATOS IDENTIFICADOR DEL TERCERO

	LI += 15
	oPrinter:Say(LI,15,STR0042,oFont4)//RFC Emisor
	oPrinter:Say(LI,120,oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_EMISOR:_RFCEMISOR:TEXT,oFont)
	cCadenaOr += "|" + oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_EMISOR:_RFCEMISOR:TEXT

	If ObtUidXML(oXml,"CURPE")	
		LI += 15
		oPrinter:Say(LI,15,STR0043,oFont4) //CURP
		oPrinter:Say(LI,120,oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_EMISOR:_CURPE:TEXT,oFont)
	EndIf

	LI += 15
	oPrinter:Say(LI,15,STR0044,oFont4) //Razon social
	oPrinter:Say(LI,120,oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_EMISOR:_NOMDENRAZSOCE:TEXT,oFont)

	cCadenaOr += "|" + oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_EMISOR:_NOMDENRAZSOCE:TEXT

	LI += nEspLi1
	oPrinter:Line(LI,5,LI,585,,"-4")

	LI += nEspli3
	oPrinter:Line(LI,5,LI,585,,"-4")
	oPrinter:Say(LI -= 5,250,STR0045,oFont3)//PAGOS Y RETENCIONES

	cCveRet := ObtSX5 (cRtSat,cCveRet)
	LI += 15
	oPrinter:Say(LI,15,STR0046,oFont4)//clave de la recepción
	oPrinter:Say(LI,120,cCveRet,oFont)

	oPrinter:Say(LI,350,STR0047,oFont4)//Total de la operación
	oPrinter:Say(Li,450,oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_TOTALES:_MONTOTOTOPERACION:TEXT,oFont)

	LI += 20
	oPrinter:Say(LI,15,STR0048,oFont4)
	///
	cCadenaOr += "|" + oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_RECEPTOR:_NACIONALIDAD:TEXT

	if(cNac == "Nacional")
		cCadenaOr += "|" + oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_RECEPTOR:_RETENCIONES_NACIONAL:_RFCRECEP:TEXT
		cCadenaOr += "|" + oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_RECEPTOR:_RETENCIONES_NACIONAL:_NOMDENRAZSOCR:TEXT
		cCadenaOr += "|" + oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_RECEPTOR:_RETENCIONES_NACIONAL:_CURPR:TEXT
	Else

		cCadenaOr += "|" + oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_RECEPTOR:_RETENCIONES_EXTRANJERO:_NUMREGIDTRIB:TEXT
		cCadenaOr += "|" + oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_RECEPTOR:_RETENCIONES_EXTRANJERO:_NOMDENRAZSOCR:TEXT

	EndIf

	LI += 25

	cCadenaOr += "|" + oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_PERIODO:_MESINI:TEXT
	cCadenaOr += "|" + oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_PERIODO:_MESFIN:TEXT
	cCadenaOr += "|" + oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_PERIODO:_EJERC:TEXT

	cCadenaOr += "|" + oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_TOTALES:_MONTOTOTOPERACION:TEXT
	cCadenaOr += "|" + oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_TOTALES:_MONTOTOTGRAV:TEXT
	cCadenaOr += "|" + oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_TOTALES:_MONTOTOTEXENT:TEXT
	cCadenaOr += "|" + oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_TOTALES:_MONTOTOTRET:TEXT

	/*Valida que exista el nodo de impuestos retenidos*/
	IF valtype(oXML:_RETENCIONES_RETENCIONES:_RETENCIONES_TOTALES:_RETENCIONES_IMPRETENIDOS)<> "O"
		For nI := 1 to len (oXML:_RETENCIONES_RETENCIONES:_RETENCIONES_TOTALES:_RETENCIONES_IMPRETENIDOS)

			cImp := oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_TOTALES:_RETENCIONES_IMPRETENIDOS[nI]:_IMPUESTO:TEXT

			If !Empty(cImpSat)
				cImp := ObtSX5 (cImpSat,cImp)

			endif

			LI += 15
			oPrinter:Say(LI,15,STR0049,oFont4)//Base del impuesto retenido
			oPrinter:Say(LI,120,oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_TOTALES:_RETENCIONES_IMPRETENIDOS[nI]:_BASERET:TEXT,oFont)

			oPrinter:Say(LI,350,STR0050,oFont4)//Tipo de impuesto
			oPrinter:SAY(Li,450 ,cImp,oFont)

			LI += 15
			oPrinter:Say(LI,15,STR0059,oFont4)//Monto retenido
			oPrinter:Say(Li,120,oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_TOTALES:_RETENCIONES_IMPRETENIDOS[nI]:_MONTORET:TEXT,oFont)

			oPrinter:Say(LI,350,STR0051,oFont4)//Tipo de pago
			oPrinter:Say(Li,450,oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_TOTALES:_RETENCIONES_IMPRETENIDOS[nI]:_TIPOPAGORET:TEXT,oFont)

			LI += 5
			oPrinter:Line(LI,5,LI,585,,"-4")

			cCadenaOr += "|" + oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_TOTALES:_RETENCIONES_IMPRETENIDOS[nI]:_BASERET:TEXT
			cCadenaOr += "|" + oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_TOTALES:_RETENCIONES_IMPRETENIDOS[nI]:_IMPUESTO:TEXT
			cCadenaOr += "|" + oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_TOTALES:_RETENCIONES_IMPRETENIDOS[nI]:_MONTORET:TEXT
			cCadenaOr += "|" + oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_TOTALES:_RETENCIONES_IMPRETENIDOS[nI]:_TIPOPAGORET:TEXT

		Next
	ELSE
		oPrinter:SAY(Li,10 ,oXML:_RETENCIONES_RETENCIONES:_RETENCIONES_TOTALES:_RETENCIONES_IMPRETENIDOS:_IMPUESTO:TEXT,oFont)
		LI += 10
	ENDIF

	LI += 20
	oPrinter:Say(LI,15,STR0052,oFont4)//Monto total gravado
	oPrinter:SAY(Li,120 ,oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_TOTALES:_MONTOTOTGRAV:TEXT,oFont)
	LI += 15
	oPrinter:Say(LI,15,STR0053,oFont4)//Monto toal exento
	oPrinter:SAY(Li,120 , oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_TOTALES:_MONTOTOTEXENT:TEXT,oFont)

	LI += 15
	oPrinter:Say(LI,15,STR0054,oFont4)//Monto total retenido
	oPrinter:SAY(Li,120 , oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_TOTALES:_MONTOTOTRET:TEXT,oFont)

	/*Valida que exista el nodo de COMPLEMENTO*/
	LI += nEspLi1
	oPrinter:Line(LI,5,LI,585,,"-4")
	If ObtUidXML(oXml,"pagosaextranjeros:Pagosaextranjeros")	
		LI += nEspli3
		oPrinter:Line(LI,5,LI,585,,"-4")
		oPrinter:Say(LI -= 5,250,STR0060,oFont3)//PAGOS A EXTRANJEROS
		
		cBenfect := oXML:_RETENCIONES_RETENCIONES:_RETENCIONES_COMPLEMENTO:_PAGOSAEXTRANJEROS_PAGOSAEXTRANJEROS:_ESBENEFEFECTDELCOBRO:TEXT
		cCadenaOr += "|" + oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_COMPLEMENTO:_PAGOSAEXTRANJEROS_PAGOSAEXTRANJEROS:_VERSION:TEXT
		cCadenaOr += "|" + cBenfect

		/*Se valida que sea beneficiario*/
		IF( cBenfect == "SI")
			LI += 15
			oPrinter:Say(LI,15,STR0061,oFont4)//RFC
			oPrinter:SAY(Li,120 , oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_COMPLEMENTO:_PAGOSAEXTRANJEROS_PAGOSAEXTRANJEROS:_PAGOSAEXTRANJEROS_BENEFICIARIO:_RFC:TEXT,oFont)
			cCadenaOr += "|" + oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_COMPLEMENTO:_PAGOSAEXTRANJEROS_PAGOSAEXTRANJEROS:_PAGOSAEXTRANJEROS_BENEFICIARIO:_RFC:TEXT

			oPrinter:Say(LI,350,STR0064,oFont4)//CONCEPTO PAGO
			oPrinter:SAY(Li,450 , oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_COMPLEMENTO:_PAGOSAEXTRANJEROS_PAGOSAEXTRANJEROS:_PAGOSAEXTRANJEROS_BENEFICIARIO:_CONCEPTOPAGO:TEXT,oFont)

			LI += 15
			oPrinter:Say(LI,15,STR0062,oFont4)//CURP
			oPrinter:SAY(Li,120 , oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_COMPLEMENTO:_PAGOSAEXTRANJEROS_PAGOSAEXTRANJEROS:_PAGOSAEXTRANJEROS_BENEFICIARIO:_CURP:TEXT,oFont)

			oPrinter:Say(LI,350,STR0065,oFont4)//DESCRI CONCEP
			nLiAuxDesc := Li
			nLong := CalRen(Len(oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_COMPLEMENTO:_PAGOSAEXTRANJEROS_PAGOSAEXTRANJEROS:_PAGOSAEXTRANJEROS_BENEFICIARIO:_DESCRIPCIONCONCEPTO:TEXT))
			
			For nI := 1 to nLong
				cStrAux:= Substr(oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_COMPLEMENTO:_PAGOSAEXTRANJEROS_PAGOSAEXTRANJEROS:_PAGOSAEXTRANJEROS_BENEFICIARIO:_DESCRIPCIONCONCEPTO:TEXT,nX,Iif(nI>1,78,42))//170)
				nX+=Iif(nI>1,78,42)//170
				oPrinter:SAY(nLiAuxDesc,Iif(nI>1,350,450) ,cStrAux,oFont)
				nLiAuxDesc+=10
			End IF
			
			LI += 15
			oPrinter:Say(LI,15,STR0044,oFont4)//NOM RAZ SOCIAL
			oPrinter:SAY(Li,120 , oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_COMPLEMENTO:_PAGOSAEXTRANJEROS_PAGOSAEXTRANJEROS:_PAGOSAEXTRANJEROS_BENEFICIARIO:_NOMDENRAZSOCB:TEXT,oFont)
			
			LI := IIF (nLiAuxDesc > LI,nLiAuxDesc,LI)
			cCadenaOr += "|" + oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_COMPLEMENTO:_PAGOSAEXTRANJEROS_PAGOSAEXTRANJEROS:_PAGOSAEXTRANJEROS_BENEFICIARIO:_CURP:TEXT
			cCadenaOr += "|" + oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_COMPLEMENTO:_PAGOSAEXTRANJEROS_PAGOSAEXTRANJEROS:_PAGOSAEXTRANJEROS_BENEFICIARIO:_NOMDENRAZSOCB:TEXT
			cCadenaOr += "|" + oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_COMPLEMENTO:_PAGOSAEXTRANJEROS_PAGOSAEXTRANJEROS:_PAGOSAEXTRANJEROS_BENEFICIARIO:_CONCEPTOPAGO:TEXT
			cCadenaOr += "|" + oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_COMPLEMENTO:_PAGOSAEXTRANJEROS_PAGOSAEXTRANJEROS:_PAGOSAEXTRANJEROS_BENEFICIARIO:_DESCRIPCIONCONCEPTO:TEXT
			
		ElseIf (cBenfect == "NO")

			cCadenaOr += "|" + oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_COMPLEMENTO:_PAGOSAEXTRANJEROS_PAGOSAEXTRANJEROS:_PAGOSAEXTRANJEROS_NOBENEFICIARIO:_PAISDERESIDPARAEFECFISC:TEXT
			cCadenaOr += "|" + oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_COMPLEMENTO:_PAGOSAEXTRANJEROS_PAGOSAEXTRANJEROS:_PAGOSAEXTRANJEROS_NOBENEFICIARIO:_CONCEPTOPAGO:TEXT
			cCadenaOr += "|" + oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_COMPLEMENTO:_PAGOSAEXTRANJEROS_PAGOSAEXTRANJEROS:_PAGOSAEXTRANJEROS_NOBENEFICIARIO:_DESCRIPCIONCONCEPTO:TEXT
			
			LI += 15
			oPrinter:Say(LI,15,STR0066,oFont4)//RFC
			oPrinter:SAY(Li,120 , oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_COMPLEMENTO:_PAGOSAEXTRANJEROS_PAGOSAEXTRANJEROS:_PAGOSAEXTRANJEROS_NOBENEFICIARIO:_PAISDERESIDPARAEFECFISC:TEXT,oFont)

			oPrinter:Say(LI,350,STR0064,oFont4)//CONCEPTO PAGO
			oPrinter:SAY(Li,450 , oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_COMPLEMENTO:_PAGOSAEXTRANJEROS_PAGOSAEXTRANJEROS:_PAGOSAEXTRANJEROS_NOBENEFICIARIO:_CONCEPTOPAGO:TEXT,oFont)

			LI += 15

			oPrinter:Say(LI,350,STR0065,oFont4)//DESCRI CONCEP
			
			nLiAuxDesc := Li
			nLong := CalRen(Len(oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_COMPLEMENTO:_PAGOSAEXTRANJEROS_PAGOSAEXTRANJEROS:_PAGOSAEXTRANJEROS_NOBENEFICIARIO:_DESCRIPCIONCONCEPTO:TEXT))
			For nI := 1 to nLong
				cStrAux:= Substr(oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_COMPLEMENTO:_PAGOSAEXTRANJEROS_PAGOSAEXTRANJEROS:_PAGOSAEXTRANJEROS_NOBENEFICIARIO:_DESCRIPCIONCONCEPTO:TEXT,nX,Iif(nI>1,78,42))//170)
				nX+=Iif(nI>1,78,42)//170
				oPrinter:SAY(nLiAuxDesc,Iif(nI>1,350,450) ,cStrAux,oFont)
				nLiAuxDesc+=10
			End IF
			LI := IIF (nLiAuxDesc > LI,nLiAuxDesc,LI)
			
		EndIf
	EndIf
	cCadenaOr += "||"

	LI += nEspLi1
	oPrinter:Line(LI,5,LI,585,,"-4")

	LI += nEspli3
	oPrinter:Line(LI,5,LI,585,,"-4")
	oPrinter:Say(LI -= 5,250,STR0055,oFont3)//DATOS RETENEDOR

	/*Valida la nacionalidad del receptor*/
	if(cNac == "Nacional")
		LI += 15
		oPrinter:Say(LI,15,STR0056,oFont4)//Base del impuesto retenido
		oPrinter:SAY(LI,120,oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_RECEPTOR:_NACIONALIDAD:TEXT,oFont)

		oPrinter:Say(LI,350,STR0057,oFont4)//Numero del registro fiscal
		oPrinter:SAY(LI,450,oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_RECEPTOR:_RETENCIONES_NACIONAL:_RFCRECEP:TEXT,oFont)

		LI += 15
		oPrinter:Say(LI,15,STR0044,oFont4)//Nombre razon social
		oPrinter:SAY(LI,120,oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_RECEPTOR:_RETENCIONES_NACIONAL:_NOMDENRAZSOCR:TEXT,oFont)

		LI += 5
		oPrinter:Line(LI,5,LI,585,,"-4")

	else
		LI += 15
		oPrinter:Say(LI,15,STR0056,oFont4)//Base del impuesto retenido
		oPrinter:SAY(LI,120,oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_RECEPTOR:_NACIONALIDAD:TEXT,oFont)
		
		LI += 15
		oPrinter:Say(LI,15,STR0044,oFont4)//Nombre razon social
		oPrinter:SAY(LI,120,oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_RECEPTOR:_RETENCIONES_EXTRANJERO:_NUMREGIDTRIB:TEXT,oFont)
	endif
    LI += 10
	
	cuadros(LI,10,oPrinter,STR0073)
	cuadros(LI,201,oPrinter,STR0074)
	cuadros(LI,392,oPrinter,STR0075)
	
	LI += 100

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³fRodape     ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion |Impresion de archivo                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fRodape(oPrinter,oXML)    // Rodape do Recibo
Local cTotalPerGrv 	:= 0
Local cTotalPerExc 	:= 0
Local cTotalDedGrv 	:= 0
Local cTotalDedExc 	:= 0
Local cTotal		  	:= 0
Local cSubTotal	  	:= 0
Local cCadena 	  	:= ""
Local nI			 	:= 0
Local nx				:= 0
Local cCadAux		  	:= ""
Local nLiaux			:= 0
Local cCertSAT		:= ""
Local cTotalImp		:= 0
Local cDescuentos		:= 0
Local nTtlAux 		:= 0
Local nLiAuxIzq 			:= 0


	LI += nEspLi1
	newPage(oPrinter)
	oPrinter:Line(LI,5,LI,585,,"-4")

	newPage(oPrinter)

	oPrinter:Line(LI,5,LI,585,,"-4")
	LI += nEspLi2
	newPage(oPrinter)

	aBlock := LoadBlock(oXML)
	If aBlock[4][2] > 815 - LI
		newPage(oPrinter, .T.)
	End If
	nLiaux	:= LI

	oPrinter:SAY(LI,130 ,STR0067,oFont5)
	oPrinter:SAY(LI,485 ,STR0071,oFont5)
	nLiaux	:= LI
	LI += nEsp2

	If ObtUidXML(oXML,"SELLOCFD")
		nX := 1
		nLiAuxIzq := Li
		For nI := 1 to aBlock[2][2]
			cCadAux:= Substr(aBlock[2][1],nX,125)
			nX+=120
			oPrinter:SAY(LI,130 ,cCadAux,oFont7)
			Li+=nEsp1
		End IF
		
		If !Empty(aBlock[5][1])
			nX := 1
			For nI := 1 to aBlock[5][2]//2
				cCadAux:= Substr(aBlock[5][1],nX,93)
				nX += 93
				oPrinter:SAY(nLiAuxIzq,485 ,cCadAux,oFont7)
				nLiAuxIzq+=nEsp1
			next
		End IF
	Else
		Li+=nEsp2
	EndIf

	oPrinter:SAY(LI,130 , STR0068, oFont5)
	oPrinter:SAY(LI,485 , STR0070, oFont5)
	LI +=nEsp2

	If	ObtUidXML(oXML,"SELLOSAT")
		nX := 1
		nLiAuxIzq := Li
		For nI := 1 to aBlock[3][2]
			cCadAux:= Substr(aBlock[3][1],nX,130)//170)
			nX+=130//170
			oPrinter:SAY(LI,130 ,cCadAux,oFont7)
			Li+=nEsp1
		End IF
		
		oPrinter:QRCode(10,nLiaux + 110 ,aBlock[4][1], 50)
		
		If !Empty(aBlock[6][1])
			nX := 1
			For nI := 1 to aBlock[6][2]//2
				cCadAux:= Substr(aBlock[6][1],nX,93)
				nX += 93
				oPrinter:SAY(nLiAuxIzq,485 ,cCadAux,oFont7)
				nLiAuxIzq+=nEsp1
			next
		End IF
		
	Else
		Li+=nEsp1
	EndIF

	oPrinter:SAY(LI,130 , STR0069, oFont5)
	oPrinter:SAY(LI,485 , STR0072, oFont5)
	LI += nEsp2

	If ObtUidXML(oXML,"tfd:TimbreFiscalDigital")
		nX := 1
		nLiAuxIzq := Li
		For nI := 1 to aBlock[1][2]
			cCadAux:= Substr(aBlock[1][1],nX,131)
			nX += 131
			oPrinter:SAY(LI,130 ,cCadAux,oFont7)
			Li+=nEsp1
		End IF
		
		If !Empty(aBlock[7][1])
			nX := 1
			For nI := 1 to aBlock[7][2]//2
				cCadAux:= Substr(aBlock[7][1],nX,93)
				nX += 93
				oPrinter:SAY(nLiAuxIzq,485 ,cCadAux,oFont7)
				nLiAuxIzq+=nEsp1
			next
		End IF
	Else
		Li += nEsp2
	End IF
	

	lI+=nEsp3
	oPrinter:SAY(lI,130,STR0076,oFont5)
	oPrinter:Line(820,5,820,585,,"-4")
	
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³fRodape     ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion |Calcula bloque y regresa cadenas de los nodos y lineas a usar³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LoadBlock(oXML)
	Local aBlock := {{{},{}},{{},{}},{{},{}},{{},{}},{{},{}},{{},{}},{{},{}}}
	Local nLineas := 0
	Local cCadena := ""
	Local nX := 0
	Local nI := 0
	Local nTmp := 0
	Local nLiAux := 0
	Local cNac:= oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_RECEPTOR:_NACIONALIDAD:TEXT

	nLineas += oFont5:NHEIGHT
	nLineas += nEsp2
	if !Empty(cCadenaOr)
		

		nX := 1
		nTmp := (len(cCadenaOr)/225)	+ 2

		For nI := 1 to nTmp
			cCadAux:= Substr(cCadenaOr,nX,225)
			nX += 225
			nLineas += oFont7:NHEIGHT
			nLineas += nEsp2
		End IF
		aBlock[1][1] := cCadenaOr
		aBlock[1][2] := nTmp
	Else
		nLineas += nEsp2
	End IF

	nLiAux += oFont5:NHEIGHT
	nLiAux += nEsp2
	If ObtUidXML(oXML,"SELLOCFD")
		cCadena :=  oXML:_RETENCIONES_RETENCIONES:_RETENCIONES_COMPLEMENTO:_TFD_TIMBREFISCALDIGITAL:_SELLOCFD:TEXT
		nX := 1
		nTmp := (len(cCadena)/170)	+ 1
		For nI := 1 to nTmp
			cCadAux:= Substr(cCadena,nX,170)
			nX+=170
			nLiAux	+= oFont7:NHEIGHT
			nLiAux += nEsp1
		End IF
		aBlock[2][1] := cCadena
		aBlock[2][2] := nTmp
	Else
		nLiAux += nEsp2
	EndIf

	nLiAux += oFont5:NHEIGHT
	nLiAux += nEsp2

	If	ObtUidXML(oXML,"SELLOSAT")
		If Val(oXML:_RETENCIONES_RETENCIONES:_RETENCIONES_TOTALES:_MONTOTOTOPERACION:TEXT) < 0
			nTtlAux := Val(oXML:_RETENCIONES_RETENCIONES:_RETENCIONES_TOTALES:_MONTOTOTOPERACION:TEXT) * (- 1)
			nTtlAux := "-" + Replace(Transform(nTtlAux,"999999999.999999") , " ", "0")
		Else
			nTtlAux := Val(oXML:_RETENCIONES_RETENCIONES:_RETENCIONES_TOTALES:_MONTOTOTOPERACION:TEXT)
			nTtlAux := Replace(Transform(nTtlAux,"9999999999.999999") , " ", "0")

		EndIf

		cCertSAT := "?re=" + oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_EMISOR:_RFCEMISOR:TEXT
		If cNac == "Nacional"
			cCertSAT += "&rr=" + oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_RECEPTOR:_RETENCIONES_NACIONAL:_RFCRECEP:TEXT
		Else
			cCertSAT += "&nr=" + oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_RECEPTOR:_RETENCIONES_EXTRANJERO:_NUMREGIDTRIB:TEXT
		EndIf
		cCertSAT += "&tt=" + nTtlAux
		cCertSAT += "&id=" + oXML:_RETENCIONES_RETENCIONES:_RETENCIONES_COMPLEMENTO:_TFD_TIMBREFISCALDIGITAL:_UUID:TEXT

		aBlock[4][1] := cCertSAT
		cCadena :=  oXML:_RETENCIONES_RETENCIONES:_RETENCIONES_COMPLEMENTO:_TFD_TIMBREFISCALDIGITAL:_SELLOSAT:TEXT
		nX := 1
		nTmp := (len(cCadena)/170)	+ 1

		For nI := 1 to  nTmp

			cCadAux:= Substr(cCadena,nX,170)
			nX+=170
			nLiAux += 	oFont7:NHEIGHT
			nLiAux += nEsp1
		End IF
		aBlock[3][1] := cCadena
		aBlock[3][2] := nTmp
	Else
		nLiAux += nEsp1
	EndIF

	nLiAux += nEsp3
	nLiAux += oFont7:NHEIGHT

	If nLiAux <= 115
		nLineas += 120
	Else
		nLineas += nLiAux
	EndIf
	aBlock[4][2] := nLineas
	
	
	If ObtUidXML(oXML,"tfd:TimbreFiscalDigital")
			
			cCadena := oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_COMPLEMENTO:_TFD_TIMBREFISCALDIGITAL:_FECHATIMBRADO:TEXT
			nX := 1
			nTmp := (len(cCadena)/93)
	
			For nI := 1 to nTmp
				cCadAux:= Substr(cCadena,nX,93)
				nX += 93
				nLineas += oFont7:NHEIGHT
				nLineas += nEsp2
			End IF
			aBlock[5][1] := cCadena
			aBlock[5][2] := Iif (nTmp>1,nTmp,1)
			
			cCadena := oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_COMPLEMENTO:_TFD_TIMBREFISCALDIGITAL:_UUID:TEXT
			nX := 1
			nTmp := (len(cCadena)/93)
	
			For nI := 1 to nTmp
				cCadAux:= Substr(cCadena,nX,93)
				nX += 93
				nLineas += oFont7:NHEIGHT
				nLineas += nEsp2
			End IF
			aBlock[6][1] := cCadena
			aBlock[6][2] := Iif (nTmp>1,nTmp,1)
			
			cCadena := oXml:_RETENCIONES_RETENCIONES:_RETENCIONES_COMPLEMENTO:_TFD_TIMBREFISCALDIGITAL:_NOCERTIFICADOSAT:TEXT
			nX := 1
			nTmp := (len(cCadena)/93)
	
			For nI := 1 to nTmp
				cCadAux:= Substr(cCadena,nX,93)
				nX += 93
				nLineas += oFont7:NHEIGHT
				nLineas += nEsp2
			End IF
			aBlock[7][1] := cCadena
			aBlock[7][2] := Iif (nTmp>1,nTmp,1)
			
	ENDIF
	
Return aBlock

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³fRodape     ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion |Busca nodo o elemento en el XML                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ObtUidXML(oXML,cNodo)

	Local cXML     := ""
	Local cError   := ""
	Local cDetalle := ""
	Local lRet     := .F.

	If valType(oXml) == "O"				//Es un objeto
		SAVE oXML XMLSTRING cXML

		If AT( "ERROR" , Upper(cXML) ) > 0	// El archivo tiene errores
			If 	ValType(oXml:_ERROR) == "O"
				cError   := oXml:_ERROR:_CODIGO:TEXT
				cDetalle := oXml:_ERROR:_DESCRIPCIONERROR:TEXT
			Endif
		Else		//Obtener identificador del certificado
			If At( UPPER(cNodo) , Upper(cXml) ) > 0
				lRet := .T.
			Endif
		Endif
	Endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³Cuadros     ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion |Divide hoja en cuadros                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Cuadros(nAlto,nHor,oPrinter,cTexto)
	
	oPrinter:Line(nAlto,nHor,nAlto,nHor + 186,,"-4") //Linea superior
	oPrinter:Line(nAlto,nHor,nAlto + 90 ,nHor,,"-4") //Linea lateral izquierda
	oPrinter:Line(nAlto,nHor + 186,nAlto + 90,nHor + 186,,"-4") //Linea lateral derecha
	oPrinter:Say(nAlto + 85,nHor + 45,cTexto,oFont5)
	oPrinter:Line(nAlto + 90 ,nHor,nAlto + 90,nHor + 186,,"-4")//Linea horizontal inferior	
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³CuadrosEnc  ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion |Divide hoja en cuadros                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CuadrosEnc(nAlto,nHor,oPrinter,cTexto)
	
	oPrinter:Line(nAlto,nHor,nAlto,nHor + 40,,"-4") //Linea superior
	oPrinter:Line(nAlto,nHor,nAlto + 15 ,nHor,,"-4") //Linea lateral izquierda
	oPrinter:Line(nAlto,nHor + 40,nAlto + 15,nHor + 40,,"-4") //Linea lateral derecha
	oPrinter:Say(nAlto + 10,nHor + 10,cTexto,oFont5)
	oPrinter:Line(nAlto + 15 ,nHor,nAlto + 15,nHor + 40,,"-4")//Linea horizontal inferior	
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³ObtSX5      ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion |Obtiene informacion de SX5                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ObtSX5(cTabla, cClave)

	local cDesc :=""

	DbSelectArea("SX5") //Abrir la tabla
	SX5->(DbSetOrder(1)) // Ordena por indica [1]
	If dbSeek( Space(Len(SX5->X5_FILIAL)) + cTabla + cClave  )//busca en la tabal con el indice con los datos que se le pasen
		cDesc := SX5->X5_DESCSPA
	EndiF
	SX5->(dbCloseArea())

Return cDesc

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³ObtSX5      ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion |Comprueba el espacio restante en la pagina                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function newPage(oPrinter,lCheck)
	Local lNewPage := .F.
	Default lCheck := .F.

	If lCheck
		lNewPage := .T.
	Else
		If li >= 815
			lNewPage := .T.
		EndIf
	End If

	If lNewPage
		oPrinter:Line(820,5,820,585,,"-4")
		oPrinter:SAY(825,10 , msg,oFont7)
		oPrinter:EndPage()
		LI := 50
		oPrinter:StartPage()
		oPrinter:Line(5,5,820,5,,"-4") //Linea lateral izquierda
		oPrinter:Line(5,585,820,585,,"-4") //Linea lateral derecha
		oPrinter:Line(5,5,5,585,,"-4")//Linea horizontal de marco
	End If

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³RetMes      ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion |Obtiene mes en letra                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function RetMes(cMes)
Local cMesTxt := ""
	DO CASE
    	CASE Val(cMes) == 1
         	cMesTxt := "Enero"
		CASE Val(cMes) == 2
         	cMesTxt := "Febrero"
       CASE Val(cMes) == 3
         	cMesTxt := "Marzo"
       CASE Val(cMes) == 4
         	cMesTxt := "Abril"
       CASE Val(cMes) == 5
         	cMesTxt := "Mayo"
       CASE Val(cMes) == 6
         	cMesTxt := "Junio"
       CASE Val(cMes) == 7
         	cMesTxt := "Julio"
		CASE Val(cMes) == 8
         	cMesTxt := "Agosto"
       CASE Val(cMes) == 9
         	cMesTxt := "Septiembre"
       CASE Val(cMes) == 10
         	cMesTxt := "Octubre"
       CASE Val(cMes) == 11
         	cMesTxt := "Noviembre"
       CASE Val(cMes) == 12
         	cMesTxt := "Diciembre"
	ENDCASE

Return cMesTxt

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³FI925IMPCT  ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion |Importacion de catalogos                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FI925IMPCT()
	Local	oFld   := Nil
	Local   aCombo := {}
	Private oGet   := Nil
	Private oDlg   := Nil
	Private cCombo := ""
	Private lCat   := .T.
	Private lAct   := .F.

	aAdd (aCombo, STR0077) //1- Retenciones
	aAdd (aCombo, STR0086) //2- Tipo Contribuyente
	aAdd (aCombo, STR0087) //3- Paises
	aAdd (aCombo, STR0088) //4- Tipo Impuesto
	
	DEFINE MSDIALOG oDlg TITLE STR0079 FROM 0,0 TO 200,450 OF oDlg PIXEL //"Agregar catalogos"
	@ 020,020 TO 070,150 LABEL STR0089 OF oDlg PIXEL //"Info. Preliminar"
	@ 030,025 SAY STR0090 SIZE 150,008 PIXEL //OF oFld:aDialogs[1]
	@ 040,025 COMBOBOX oCombo VAR cCombo ITEMS aCombo SIZE 75,8 PIXEL OF oFld 
	
	
	@ 035,178 BUTTON STR0091 SIZE 026,016 PIXEL ACTION ImpArq(Val(Subs(cCombo,1,1))) //"Aceptar"
	@ 055,178 BUTTON STR0092 SIZE 026,016 PIXEL ACTION oDlg:End() //"&Salir"
	
	ACTIVATE MSDIALOG oDlg CENTER
	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³ValExtFile  ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion |Valida extension del archivo                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ValExtFile(cNomeFile)
	Local lCat := .T.
	Local cExt	:= Substr(cNomeFile,len(cNomeFile)-2)//Substr(cNomeFile,at(".",cNomeFile)+1)
	
	Do Case
	Case (Empty(UPPER(cNomeFile)))
		MsgAlert("Seleccione un archivo")
		lCat := .F.
	Case (!(cExt $"csv|CSV|txt|TXT"))
		MsgAlert(STR0094)
	EndCase
	
Return lCat

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³ValExtFile  ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion |Funcion para agregar archivo                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/	
Static Function FGetFile()

	Local cRet := Space(50)
	
	oDlg01 := MSDialog():New(000,000,100,500,STR0093,,,,,,,,,.T.)//"Selecionar arquivo"
	
		oGet01 := TGet():New(010,010,{|u| If(PCount()>0,cRet:=u,cRet)},oDlg01,215,10,,{||ValExtFile(cRet)},,,,,,.T.,,,,,,,,,,"cRet")
		oBtn01 := TBtnBmp2():New(017,458,025,028,"folder6","folder6",,,{|| FGetDir(oGet01)},oDlg01,STR0093,,.T.)//"Selecionar arquivo"
		
		oBtn02 := SButton():New(035,185,1,{|| oDlg01:End() }         ,oDlg01,.T.,,)
		oBtn03 := SButton():New(035,215,2,{|| cRet:="",oDlg01:End() },oDlg01,.T.,,)
	
	oDlg01:Activate(,,,.T.,,,)

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³ValExtFile  ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion |Funcion para obtener dirección                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/	
Static Function FGetDir(oTGet)

	Local cDir := ""
	
	cDir := cGetFile(,STR0093,,,.T.,GETF_LOCALFLOPPY+GETF_LOCALHARD+GETF_NETWORKDRIVE)//"Selecionar arquivo"
	If !Empty(cDir)
		oTGet:cText := cDir
		oTGet:Refresh()
	Endif
	
	oTGet:SetFocus()

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³ImpArq      ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion |Selecciona el tipo de archivo a procesar                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpArq(nOpc,cTabla)
Local nI         := 0
Local lEsArch    := .F.
Local cTabla     := ""
Local cTitulo    := "" 	  
Default cTabla   :=""   
Private cArchivo := FGetFile() 
Private aSX5     := {}

		If nOpc == 1
			cTabla := Alltrim(SuperGetMV("MV_RTCVRET",,""))
			cTitulo := "Tipo de Retenciones"
		ElseIf nOpc == 2
			cTabla := Alltrim(SuperGetMV("MV_RTCCONT",,""))
			cTitulo := "Tipo de Contribuyente"
		ElseIf nOpc == 3
			cTabla := Alltrim(SuperGetMV("MV_RTCPAIS",,""))
			cTitulo := "Paises"
		ElseIf nOpc == 4
			cTabla := Alltrim(SuperGetMV("MV_RTCVIMP",,""))
			cTitulo := "Tipo de Impuestos"
		EndIf

		DbSelectArea("SX5")
		SX5->(DbSetOrder(1))

		If !Empty(cArchivo)  //Existe la ruta y el archivo, se debe cargar
			Imp(cArchivo, cTabla, cTitulo) //Lee el archivo y lo carga
			lEsArch  := .T.
		Endif

	If  len(aSX5)>0 
		DbSelectArea("SX5")
		SX5->(DbSetOrder(1))
	
		//Elimina solo esta vez el catalogo
		
		If dbSeek(xFilial("SX5")+cTabla)    
			BorraCat("SX5"," X5_TABELA ='00' AND X5_CHAVE = '"+Padr(cTabla,TAMSX3("X5_CHAVE")[1])+"'" )
			BorraCat("SX5"," X5_TABELA ='"+Padr(cTabla,TAMSX3("X5_TABELA")[1])+"'" )
		Endif                         
	
		Begin Transaction
			For nI := 1 To Len(aSX5)
				If !dbSeek(xFilial("SX5")+aSX5[nI][02]+aSX5[nI][03])
					RecLock("SX5",.T.)
					Replace X5_FILIAL		With aSX5[nI][1]
					Replace X5_TABELA		With aSX5[nI][2]
					Replace X5_CHAVE 		With aSX5[nI][3]
					Replace X5_DESCSPA 	With aSX5[nI][4]
					Replace X5_DESCENG   With aSX5[nI][5]
					Replace X5_DESCRI		With aSX5[nI][6]
					MsUnLock()
				EndIf
			Next
		End Transaction

	EndIf 

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BorraCat  ºAutor  ³Laura Medina        ºFecha ³  10/12/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcion para borrar catalogos, solo mientras tengan constan-º±±
±±º          ³tes cambios.    b                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function BorraCat(cAliasElm,cWhere)
Local cQuery := ""

	cQuery := "DELETE FROM " +RetSqlName(cAliasElm) +"  "
	If  !Empty(cWhere)
		cQuery += " WHERE ("+cWhere+") " 
	Endif
	
	If TcSqlExec(cQuery) <> 0  
	   MsgAlert(TcSqlError()) 
	Endif

Return  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³ImpArq      ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion |Procesa archivo y coloca su contenido en tabla temporal TRD  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Imp(cFile,cTabla,cTitulo)
Local cBuffer	 	:= ""
Local nFor			:= 0
Local nHandle		
Local nX			:= 0
Local lRet 			:= .F.
Local cAux			:= ""
Local nloop     := 0
	
	DbSelectArea("SX5")
	SX5->(DbSetOrder(1))	
	
	nHandle := FT_FUse(cFile)
	
	IF nHandle = -1  
		MsgAlert(STR0095 + STR0096)	// El archivo	no puede abrirse.
		return .F.	
	Else
		
		// Se posiciona en la primera línea
		FT_FGoTop()
		
		nFor := FT_FLastRec()
		
		ProcRegua(nFor)
		
		While !FT_FEOF()   
			nX++
		
			nRecno 	:= FT_FRecno()
			IncProc(STR0006 + str(nX))  //"Procesando archivo..."
			cBuffer := FT_FReadLn() // lee cada línea del archivo
			cBuffer := Alltrim(cBuffer)
			aLinea  := {}
	
			If subStr(cBuffer,len(cBuffer),1) != ";"
				cBuffer += ";"
			EndIf
			
			If cBuffer != ";"
				For nloop=1 to len(cBuffer)
					aAdd(aLinea,allTrim(substr(cBuffer,1,at(";",cBuffer)-1)))
					cBuffer := substr(cBuffer,at(";",cBuffer)+1,len(cBuffer)-at(";",cBuffer))
					If  Len(cBuffer) == 0
						Exit
					EndIf
				Next nloop
			EndIF
			
			If Len(aLinea) > 0
				aAdd(aSX5,{Space(Len(SX5->X5_FILIAL)),cTabla,aLinea[1],aLinea[2],aLinea[2],aLinea[2]})   
		    EndIf
		     		 
			FT_FSKIP() // Salta a siguiente línea
		EndDo
		
		If len(aSX5)>0 //Se agrega la tabla (Encabezado)
			MsgInfo(STR0095 + STR0097,"Exito")
			aAdd(aSX5,{Space(Len(SX5->X5_FILIAL)),"00",cTabla,cTitulo, cTitulo, cTitulo})
		Endif
		
	EndIf
		// Fecha o Arquivo
		FT_FUSE()
			
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³CalRen      ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion |Calcula numero de renglones                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CalRen(nLen)
Local nLong := 0
Local nI := 0

	If nLen > 42
		nLong += 1
		nLen -= 42
		If (nLen) / 78 > 1
			For nI := 1 to (nLen) / 78
				nLong += 1
				nLen -= 78
			Next
			If nLen > 0
				nLong += 1
			EndIf
		Else
			nLong += 1
		EndIf
	Else
		nLong := 1
	EndIf
	
Return nLong 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³vldRet      ³ Autor ³ Luis Samaniego      ³ Fecha ³21/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion |Valida codigo de retencion                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function vldRet(cCodRet)
Local lRet := .T.
	
	If !(cCodRet $ "01|05")
		MsgAlert(STR0100 + CRLF + STR0101 + CRLF + STR0102)
		lRet := .F.
	EndIf

Return lRet 
