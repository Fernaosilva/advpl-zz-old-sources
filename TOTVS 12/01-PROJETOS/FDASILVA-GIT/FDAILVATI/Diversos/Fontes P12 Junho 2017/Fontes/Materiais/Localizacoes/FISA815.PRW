#include "Protheus.ch"
#include "topconn.ch"
#include "FISA815.ch"

#DEFINE _FILIAL  01
#DEFINE _RECIBO  02
#DEFINE _NUMERO  03
#DEFINE _FREFIXO 04
#DEFINE _PARCELA 05
#DEFINE _TIPO    06
#DEFINE _TIPODOC 07
#DEFINE _EMISSAO 08
#DEFINE _CLIENTE 09
#DEFINE _LOJA    10
#DEFINE _MOEDA   11
#DEFINE _VALOR   12
#DEFINE _MOEDAS  13
#DEFINE _BANCO   17
#DEFINE _AGENCIA 18
#DEFINE _CONTA   19
#DEFINE _BCOCHQ  20
#DEFINE _AGECHQ  21
#DEFINE _CTACHQ  22


 /*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FISA815   ºAutor  ³Raul Ortiz Medina   º Data ³  18/05/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Complemento de Recepción de Pagos, generación del xml      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAFIN                                                    º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador³ Data   ³ BOPS   ³  Motivo da Alteracao                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³           ³        ³        ³                                         ³±±
±±³           ³        ³        ³                                         ³±±
±±³           ³        ³        ³                                         ³±±
±±³           ³        ³        ³                                         ³±±
±±³           ³        ³        ³                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FISA815(cNumero)
Local cXMLRet    		:= ""
Local cExtXML    		:= ".xml"
Local cNomXML    		:= OemToAnsi(STR0009) + cNumero + ".xml"
//Local cNumero	   	:= "255171"
Local aPagos     		:= {}
Local aImp 	   		:= {0,0}
Local aAreaSEL 		:= SEL->(GetArea())

Private cXml         := '<?xml version="1.0" encoding="UTF-8"?>' + CRLF
Private cNoCert 		:= SuperGetMv("MV_CFDI_CS",,"")
Private cDir         := &(SuperGetmv( "MV_CFDRECP" , .F. , "GetSrvProfString('startpath','')+'\cfd\recPagos\'" ))
Private nVersion   	:= 3.3
Private cNodoSup     := '<#cNomNodo# #cValNodo#>' + CRLF
Private cNodoInf     := '<#cNomNodo# #cValNodo#/>' + CRLF
Private cIniNodo     := '<#cNomNodo#>' + CRLF
Private cFinNodo     := '</#cNomNodo#>' + CRLF
Private lReq       	:= .T. // Atributo requerido
Private lOpc       	:= .F. // Atributo opcional
Private lCadOrig		:= .T. // Cadena Original
Private cNoCert 		:= SuperGetMv("MV_CFDI_CS",,"")
Private cTimeZone    := Alltrim(SuperGetMv("MV_RETZONE",,"-06:00"))
Private cPictVer     := "@E 99.9"
Private cPictNum     := "@E 99999999999999.99"
Private cCadOrig		:= ""
Private cCertif 		:= LeeCert()

	DistSal(cNumero,@aPagos,@aImp)
	cXMLRet  := CreaXML(cNumero,aPagos,aImp)
	nArchXML := CreaArch(cNomXML, cExtXML)
	GrabaTexto(cXMLRet, nArchXML, .T.)
	MSGALERT(OemToAnsi(STR0010) + cNomXML + OemToAnsi(STR0011))

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³CreaXML     ³ Autor ³ Raul Ortiz Medina   ³ Fecha ³18/05/2017³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion ³Forma archivo XML de retenciones                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CreaXML(cNumero,aPagos)
Local aAuxNodo   := {}
Local aAuxPago   := {}
Local aAuxImp    := {}
Local cAuxXml    := cXml
Local cXmlnsCfd  := " http://www.sat.gob.mx/cfd/3"
Local cXmlnsXsi  := " http://www.w3.org/2001/XMLSchema-instance" 
Local cXsiSLocR  := " http://www.sat.gob.mx/cfd/3"
Local cXsiSLocP  := " http://www.sat.gob.mx/sitio_internet/cfd/3/cfdv33.xsd"
Local cXmlPagos  := " http://www.sat.gob.mx/Pagos"
Local cXsiSLoPa  := " http://www.sat.gob.mx/sitio_internet/cfd/Pagos/Pagos10.xsd"
Local nVersionP  := 1.0
Local cMoneda	   := "XXX"
Local cTipCom	   := "P"
Local cRegFis	   := "601"
Local cUsoCFDi   := "P01"
Local cClvPrdS   := "84111506"
Local cUnidad    := "ACT"
Local cClvUni    := "ZZ"
Local cDesc	   := "Pago"
Local cSeek	   := ""
Local cUUID	   := ""
Local cMoedaSatE := ""
Local cMoedaSat  := ""
Local nMonto	   := 0
Local nI		   := 0
Local nSaldo     := 0
Local nTpCambioE  := 0
Local nTpCambio  := 0
Local nSalAnt	   := 0
Local nImpPag    := 0
Local nSaldIns   := 0
Local cRFC       := ""
Local cCuenta    := ""
Local cRFCO	   := ""
Local cCuentaO   := ""
Local cNomBanO   := ""
Local nX		   := 0
Local nY		   := 0
Local cMetPag	   := ""
Local cFormPag   := ""
Local cSello     := ""

	DBSELECTAREA("SEL")
	SEL->(DbSetOrder(RETORDEM("SEL","EL_FILIAL+EL_RECIBO+EL_TIPODOC+EL_PREFIXO+EL_NUMERO+EL_PARCELA+EL_TIPO")))
	If SEL->(DbSeek(xFilial("SEL")+cNumero))
		
		cCadOrig   := "||"
		
		//Nodo Cfdi Comprobante
		aAuxNodo := {{'xmlns:cfdi="#cVal#"', cXmlnsCfd, lReq, .F., .F. },;
				{'xmlns:xsi="#cVal#"', cXmlnsXsi, lReq, .F., .F.},;
				{'xsi:schemaLocation="#cVal#"', cXsiSLocR + cXsiSLocP, lReq, .F., .F.},;
				{'Version="#cVal#"', nVersion, lReq, lCadOrig, .F.},;
				{'Folio="#cVal#"', cNumero, lReq, .F., .F.},;
				{'Fecha="#cVal#"', FWTimeStamp(3, SEL->EL_EMISSAO, Time()) + cTimeZone, lReq, .F., .F.},;
				{'SubTotal="#cVal#"', "0", lReq, .F., .F.},;
				{'Total="#cVal#"', "0", lReq, .F., .F.},;
				{'Moneda="#cVal#"', cMoneda, lReq, .F., .F.},;
				{'TipoDeComprobante="#cVal#"', cTipCom, lReq, .F., .F.},;
				{'LugarExpedicion="#cVal#"', AllTrim(SM0->M0_CEPCOB), lReq, .F., .F.},;
				{'Confirmacion="#cVal#"', "", lReq, .F., .F.},;
				{'NoCertificado="#cVal#"', cNoCert, lReq, .F., .F.},;
				{'Certificado="#cVal#"', cCertif, lReq, .F., .F.},;
				{'Sello="#cVal#"', "#cSello#", lReq, .F., .F.}}
							//{'Serie="#cVal#"', "", lReq, lCadOrig, .F.},;
				
		cAuxXml += ObtNodo(aAuxNodo, cNodoSup, 'cfdi:Comprobante')	
		
		// Elemento: Emisor 
		aAuxNodo := {{'Rfc="#cVal#"',      SM0->M0_CGC, lReq, .F., .F.},;
						{'Nombre="#cVal#"', SM0->M0_NOMECOM, lOpc, .F., .F.},;
						{'RegimenFiscal="#cVal#"', cRegFis, lReq, .F., .F.}}
				
		cAuxXml += ObtNodo(aAuxNodo, cNodoInf, 'cfdi:Emisor')
		
		DBSELECTAREA("SA1")
		SA1->(DbSetOrder(RETORDEM("SA1","A1_FILIAL+A1_COD+A1_LOJA")))
		SA1->(DbSeek(xFilial("SA1") + SEL->EL_CLIORIG + SEL->EL_LOJORIG))
		
		// Elemento: Receptor
		aAuxNodo := {{'Rfc="#cVal#"',      SA1->A1_CGC, lReq, .F., .F.},;
						{'Nombre="#cVal#"', SA1->A1_NOME, lOpc, .F., .F.},;
						{'UsoCFDI="#cVal#"', cUsoCFDi, lReq, .F., .F.}}
				
		cAuxXml += ObtNodo(aAuxNodo, cNodoInf, 'cfdi:Receptor')
		
		cAuxXml += Strtran(cIniNodo, '#cNomNodo#', 'cfdi:Conceptos') //Inicio del nodo de conceptos
		
		//Elemento: Conceptos
		aAuxNodo := {{'ClaveProdServ="#cVal#"',cClvPrdS,lReq,.F.,.F.},;
					{'Cantidad="#cVal#"',"1",lReq,.F.,.F.},;
					{'Unidad="#cVal#"',cUnidad,lReq,.F.,.F.},;
					{'ClaveUnidad="#cVal#"',cClvUni,lReq,.F.,.F.},;
					{'Descripcion="#cVal#"',cDesc,lReq,.F.,.F.},;
					{'ValorUnitario="#cVal#"',"0",lReq,.F.,.F.},;
					{'Importe="#cVal#"',"0",lReq,.F.,.F.}}
					
		cAuxXml += ObtNodo(aAuxNodo, cNodoInf, 'cfdi:Concepto')
		
		cAuxXml += Strtran(cFinNodo, '#cNomNodo#', 'cfdi:Conceptos')	 //Fin del nodo de Conceptos
		
		cAuxXml += Strtran(cIniNodo, '#cNomNodo#', 'cfdi:Complemento') //Inicio del nodo de conceptos
		
		//Nodo Pagos
		aAuxNodo := {{'xmlns:pago10="#cVal#"',cXmlPagos,lReq,.F.,.F.},;
					{'Version="#cVal#"',nVersionP,lReq,.F.,.F.},;
					{'xsi:schemaLocation="#cVal#"',cXmlPagos + cXsiSLoPa,lReq,.F.,.F.}}
		
		cAuxXml += ObtNodo(aAuxNodo, cNodoSup, 'pago10:Pagos') //Fin del Nodo Pagos
	
		
		For nX := 1 To Len(aPagos)
			cRFCO := ""
			cCuentaO := ""
			cNomBanO := ""
			cMoedaSatE := POSICIONE("CTO",1,xFilial("CTO")+Strzero(Iif(ValType(aPagos[nX][_MOEDA]) == "C", Val(aPagos[nX][_MOEDA]),aPagos[nX][_MOEDA]),2),"CTO_MOESAT")
			
			If AllTrim(cMoedaSatE) <> "MXN"
				nTpCambioE := aPagos[nX][_MOEDAS][Val(aPagos[nX][_MOEDA])]				
			EndIf
			
			//Datos Para banco Beneficiario
			GetBanco(aPagos[nX][_BANCO], aPagos[nX][_AGENCIA], @cRFC, @cCuenta)
						
			If aPagos[nX][_TIPODOC] == "CH"   //Cheque
				//Datos para banco Ordenante
				GetBanco(aPagos[nX][_BCOCHQ], aPagos[nX][_AGECHQ], @cRFCO, @cCuentaO, @cNomBanO,.T.)
				cFormPag := "02"
			ElseIf aPagos[nX][_TIPODOC] == "EF" // En Efectivo
				cFormPag := "01"
			ElseIf aPagos[nX][_TIPODOC] == "TF" // Deposito
				cFormPag := "03"
			ElseIf aPagos[nX][_TIPODOC] == "DC" // Documento
				cFormPag := "17"
			ElseIf aPagos[nX][_TIPODOC] == "CC" // Tarjeta Crédito
				cFormPag := "04"
			ElseIf aPagos[nX][_TIPODOC] == "CD" // Tarjeta Débito
				cFormPag := "28"
			Endif
			
			//Nodo Pago
			aAuxNodo := {{'FechaPago="#cVal#"',FWTimeStamp(3, aPagos[nX][_EMISSAO], Time()) + cTimeZone,lReq,lCadOrig,.F.},;
						{'FormaDePagoP="#cVal#"',cFormPag,lReq,lCadOrig,.F.},;
						{'MonedaP="#cVal#"',cMoedaSatE,lReq,lCadOrig,.F.},;
						{'TipoCambioP="#cVal#"',nTpCambioE,lOpc,lCadOrig,.F.},;
						{'Monto="#cVal#"',aPagos[nX][_VALOR],lReq,lCadOrig,.F.},;
						{'NumOperacion="#cVal#"',AllTrim(aPagos[nX][_FREFIXO]) + AllTrim(aPagos[nX][_NUMERO]),lReq,lCadOrig,.F.},;
						{'RfcEmisorCtaOrd="#cVal#"',cRFCO,lOpc,lCadOrig,.F.},;//*
						{'NomBancoOrdExt="#cVal#"',cNomBanO,lOpc,lCadOrig,.F.},; //*
						{'CtaOrdenante="#cVal#"',cCuentaO,lOpc,lCadOrig,.F.},; //*
						{'RfcEmisorCtaBen="#cVal#"',cRFC,lReq,lCadOrig,.F.},; //*
						{'CtaBenficiario="#cVal#"',cCuenta,lReq,lCadOrig,.F.},; //*
						{'TipoCadPago="#cVal#"',"",lOpc,lCadOrig,.F.},; //*
						{'CertPago="#cVal#"',"",lOpc,lCadOrig,.F.},; //*
						{'CadPago="#cVal#"',"",lOpc,lCadOrig,.F.},; //*
						{'SelloPago="#cVal#"',"",lOpc,lCadOrig,.F.}} //*
			
			aAuxPago := {}
			For nY := 1 To Len(aPagos[nX][14])
				cSeek := aPagos[nX][14][nY][_CLIENTE] + aPagos[nX][14][nY][_LOJA] + aPagos[nX][14][nY][_NUMERO] //SEL->EL_PREFIXO
				GetInfo(cSeek,AllTrim(aPagos[nX][14][nY][_TIPO]),@cUUID,aPagos[nX][14][nY][_FREFIXO])
				
				nSaldo     := aPagos[nX][14][nY][14]
				nSalAnt    := nSaldo + aPagos[nX][14][nY][15]
				nImpPag    := aPagos[nX][14][nY][15]
				cMoedaSat := POSICIONE("CTO",1,xFilial("CTO")+Strzero(Iif(ValType(aPagos[nX][14][nY][_MOEDA]) == "C", Val(aPagos[nX][14][nY][_MOEDA]),aPagos[nX][14][nY][_MOEDA]),2),"CTO_MOESAT")
				If AllTrim(cMoedaSat) <> "MXN"
					nTpCambio := aPagos[nX][14][nY][_MOEDAS][Val(aPagos[nX][14][nY][_MOEDA])]
				EndIf
				
				If cMoedaSatE <> cMoedaSat
					nSaldo	:= nSaldo * nTpCambioE
					nImpPag := nImpPag * nTpCambioE
					nSalAnt := nSalAnt * nTpCambioE
				EndIf
				
				cMetPag := Iif (Empty(aPagos[nX][14][nY][_PARCELA]),"","PPD")
				//Nodo Documento Relacionado
				AADD(aAuxPago,{{'IdDocumento="#cVal#"',cUUID,lReq,lCadOrig,.F.},;
							{'Serie="#cVal#"',aPagos[nX][14][nY][_FREFIXO],lReq,lCadOrig,.F.},;
							{'Folio="#cVal#"',aPagos[nX][14][nY][_NUMERO],lReq,lCadOrig,.F.},;
							{'MonedaDR="#cVal#"',cMoedaSat,lReq,lCadOrig,.F.},;
							{'TipoCambioDR="#cVal#"',nTpCambio,lOpc,lCadOrig,.F.},;
							{'MetodoDePagoDR="#cVal#"',cMetPag,lReq,lCadOrig,.F.},; //*
							{'NumParcialidad="#cVal#"',GetParcela(AllTrim(aPagos[nX][14][nY][_PARCELA])),lOpc,lCadOrig,.F.},; //*
							{'ImpSaldoAnt="#cVal#"',nSalAnt,lReq,lCadOrig,.F.},;
							{'ImpPagado="#cVal#"',nImpPag,lReq,lCadOrig,.F.},;
							{'ImpSaldoInsoluto="#cVal#"',nSaldo,lReq,lCadOrig,.F.}})	
								
			Next nY
			
			cAuxXml += ObtNodo(aAuxNodo, cNodoSup, 'pago10:Pago')
		
			For nI := 1 To Len(aAuxPago)			
				cAuxXml += ObtNodo(aAuxPago[nI], cNodoInf, 'pago10:DoctoRelacionado')
			Next nI					
			
			cAuxXml += Strtran(cFinNodo, '#cNomNodo#', 'pago10:Pago')	 //Fin del nodo de Pago	
		Next nX						
					
		cAuxXml += Strtran(cFinNodo, '#cNomNodo#', 'pago10:Pagos')	 //Fin del nodo de Pagos
		
		cAuxXml += Strtran(cFinNodo, '#cNomNodo#', 'cfdi:Complemento')	 //Fin del nodo de Complemento
		
		cAuxXml += Strtran(cFinNodo, '#cNomNodo#', 'cfdi:Comprobante')	 //Fin del nodo de CFDI
		
		cCadOrig += "|"
		
		cSello := SellaCadena(cCadOrig) 
	
		cAuxXml := Replace(cAuxXml, '#cSello#', cSello)
	EndIf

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
		ElseIf cAuxAtrib $ 'Monto|ImpSaldoAnt|ImpPagado|ImpSaldoInsoluto|montoTotRet|TipoCambioP|TipoCambioDR'
			If !Empty(xValAtrib)
				cAtributo := Transform(xValAtrib, cPictNum)
			Else
				cAtributo := Transform(0, cPictNum)
			EndIf
		ElseIf cAuxAtrib $ 'MesIni|MesFin|Ejerc|ConceptoPago'
			If !Empty(xValAtrib)
				cAtributo := Transform(xValAtrib, cPictInt)
			ElseIf Empty(xValAtrib) .And. lUso
				//aAdd(aLogErr, {/*ORD Pago; Proveedor; Tienda; Atributo; Valor*/})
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
			//aAdd(aLogErr, {/*ORD Pago; Proveedor; Tienda; Atributo; Valor*/})
		EndIf
	EndIf
	
Return cAtributo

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
		MsgAlert(STR0005 + cFile)  //"El archivo" padron "no puede abrirse."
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
		Aviso( OemToAnsi(STR0006), OemToAnsi(STR0007 + cNomArc), {STR0008} )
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
		// SUPRIMO DOBLES ESPACIOS EN BLANCO CONTENIDOS EN LA CADENA DE TEXTO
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
±±³Programa    ³GetInfo     ³ Autor ³ Raul Ortiz  Medina  ³ Fecha ³25/05/2017³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion ³Obtiene el Timbre Fiscal                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GetInfo(cSeek, cTipo ,cUUID, cPrefixo)
	
	cUUID := ""
	If cTipo $ "NF|NDC"
		DBSELECTAREA("SF2")
		SF2->(DbSetOrder(RETORDEM("SF2","F2_FILIAL+F2_CLIENTE+F2_LOJA+F2_DOC+F2_SERIE")))
		If SF2->(DbSeek(xFilial("SF2") + cSeek)) .and. SF2->F2_SERIE == cPrefixo
			cUUID := SF2->F2_UUID
		EndIf 
	Else
		DBSELECTAREA("SF1")
		SF1->(DbSetOrder(RETORDEM("SF1","F1_FILIAL+F1_FORNECE+F1_LOJA+F1_DOC")))
		If SF1->(DbSeek(xFilial("SF1") + cSeek)) .and. SF1->F1_SERIE == cPrefixo
			cUUID := SF1->F1_UUID
		EndIf 
	EndIf
	
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³GetSaldo    ³ Autor ³ Raul Ortiz  Medina  ³ Fecha ³25/05/2017³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GetSaldo(cPrefixo, cNum, cParcela, cTipo)
Local nSaldo := 0
Local nValor := 0

	//If AllTrim(cTipo) == "NF"
		DBSELECTAREA("SE1")
		SE1->(DbSetOrder(RETORDEM("SE1","E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO")))
		If SE1->(DbSeek(xFilial("SE1") + cPrefixo + cNum + cParcela + cTipo))
			nSaldo := SE1->E1_SALDO 
		EndIf
	//EndIf
	
Return nSaldo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³GetBanco    ³ Autor ³ Raul Ortiz  Medina  ³ Fecha ³25/05/2017³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion ³Obtiene los datos del banco y los regresa por referencia     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GetBanco(cBanco, cAgencia, cRFC, cCuenta,cNome,lOrd)
Local cRFCExt := "XEXX010101000"
DEFAULT cNome := ""
DEFAULT lOrd  := .F. // Banco Ordenante
	
	cRFC    := 0
	cCuenta := 0
	
	DBSELECTAREA("SA6")
	SA6->(DbSetOrder(RETORDEM("SA6","A6_FILIAL+A6_COD+A6_AGENCIA+A6_NUMCON")))
	If SA6->(DbSeek(xFilial("SA6") + cBanco + cAgencia))
		cRFC := SA6->A6_CGC
		cCuenta := SA6->A6_NUMCON
		If lOrd
			If AllTrim(SA6->A6_EST) == "EX"
				cNome := SA6->A6_NOME
				cRFC  := cRFCExt
			EndIf		
		EndIf
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³DistSal     ³ Autor ³ Raul Ortiz  Medina  ³ Fecha ³25/05/2017³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion ³Realiza la separación de pagos y documentos pagados          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function DistSal(cNumero,aPagos,aImp)
Local aDocs  := {}
Local cPagos := "EF|TF|CH"
Local cDocs  := "NF|NDC|NCC"

	DBSELECTAREA("SEL")
	SEL->(DbSetOrder(RETORDEM("SEL","EL_FILIAL+EL_RECIBO+EL_TIPODOC+EL_PREFIXO+EL_NUMERO+EL_PARCELA+EL_TIPO")))
	If SEL->(DbSeek(xFilial("SEL")+cNumero))
		While SEL->(EL_FILIAL + EL_RECIBO) == xFilial("SEL") + cNumero
			If AllTrim(SEL->EL_TIPODOC) $ cPagos
				AADD(aPagos,{SEL->EL_FILIAL,SEL->EL_RECIBO,SEL->EL_NUMERO,SEL->EL_PREFIXO,SEL->EL_PARCELA,SEL->EL_TIPO,SEL->EL_TIPODOC,SEL->EL_EMISSAO,SEL->EL_CLIORIG,SEL->EL_LOJORIG,SEL->EL_MOEDA,SEL->EL_VALOR,{SEL->EL_TXMOEDA,SEL->EL_TXMOE02,SEL->EL_TXMOE03,SEL->EL_TXMOE04,SEL->EL_TXMOE05},{},SEL->EL_VALOR,0,SEL->EL_BANCO,SEL->EL_AGENCIA,SEL->EL_CONTA,SEL->EL_BCOCHQ,SEL->EL_AGECHQ,SEL->EL_CTACHQ})
			ElseIf AllTrim(SEL->EL_TIPO) $ cDocs
				AADD(aDocs,{SEL->EL_FILIAL,SEL->EL_RECIBO,SEL->EL_NUMERO,SEL->EL_PREFIXO,SEL->EL_PARCELA,SEL->EL_TIPO,SEL->EL_TIPODOC,SEL->EL_EMISSAO,SEL->EL_CLIORIG,SEL->EL_LOJORIG,SEL->EL_MOEDA,SEL->EL_VALOR,{SEL->EL_TXMOEDA,SEL->EL_TXMOE02,SEL->EL_TXMOE03,SEL->EL_TXMOE04,SEL->EL_TXMOE05},SEL->EL_VALOR,0})
			EndIf
			SEL->(DbSkip())
		Enddo
	EndIf

	AjustSal(@aPagos,aDocs)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³AjustSal    ³ Autor ³ Raul Ortiz  Medina  ³ Fecha ³25/05/2017³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion ³Realiza la distribución de saldo entre los pagos             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustSal(aPagos,aDocs)
Local nI := 0
Local nJ := 0

	For nI := 1 To Len(aPagos)
	
		For nJ := 1 To Len(aDocs)
			
			If aDocs[nJ][14] > 0
				If aDocs[nJ][14] >= aPagos[nI][15]
					aDocs[nJ][14] -= aPagos[nI][15]
					aDocs[nJ][15] := aPagos[nI][15]
					aPagos[nI][15] -= aPagos[nI][15]
					AADD(aPagos[nI][14],AClone(aDocs[nJ]))
					exit
				ElseIf aPagos[nI][15] > aDocs[nJ][14]
					aPagos[nI][15] -= aDocs[nJ][14]
					aDocs[nJ][15] := aDocs[nJ][14]
					aDocs[nJ][14] -= aDocs[nJ][14]
					AADD(aPagos[nI][14],AClone(aDocs[nJ]))
				EndIf
			EndIf
		
		Next nJ
	
	Next nI

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³GetParcela  ³ Autor ³ Raul Ortiz  Medina  ³ Fecha ³25/05/2017³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion ³Conversión de parcela a numero                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SIGAFIN                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GetParcela(cPacerla)
Local cPos 		:= "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
Local nParcela 	:= 0

	nParcela 	:= AT(cPacerla,cPos)
	cParcela 	:= AllTrim(STR(nParcela))

Return cParcela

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

	cSello := LjHex2Asc(EVPDigest(cCadena,5))
	cSello := PrivSignRSA(&(SuperGetMv("MV_CFDDIRS",,""))+SuperGetMv("MV_CFDI_KP",,""),cSello,2,"assinatura")
	cSello := ENCODE64(cSello)	
Return cSello
