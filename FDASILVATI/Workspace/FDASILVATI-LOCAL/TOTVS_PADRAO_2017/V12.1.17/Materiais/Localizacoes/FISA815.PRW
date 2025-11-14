#include "Protheus.ch"
#include "topconn.ch"
#include "FISA815.ch"
#include "XMLXFUN.CH"
#INCLUDE "rwmake.ch"
#INCLUDE "TBICONN.CH"
#INCLUDE "FONT.CH"
#Include "RPTDEF.CH"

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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออออปฑฑ
ฑฑบPrograma  ณFISA815   บAutor  ณRaul Ortiz Medina   บ Data ณ  18/05/17     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออออนฑฑ
ฑฑบDesc.     ณ Complemento de Recepci๓n de Pagos, generaci๓n del xml        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAFIN                                                      บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.               ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ Data   ณ BOPS     ณ  Motivo da Alteracao                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRoberto Glezณ30/08/17ณDMICNS-60 ณSe aniade funcionalidad para timbrado e ณฑฑ
ฑฑณ            ณ        ณ          ณimpresion de comprobante.               ณฑฑ
ฑฑณRoberto Glezณ17/10/17ณDMICNS-483ณSe aniade addTimbre para cuando el pac  ณฑฑ
ฑฑณ            ณ        ณ          ณregresa solamente el timbre.            ณฑฑ
ฑฑณLuisEnriquezณ27/10/17ณDMINA-890 ณSe modifica funci๓n GetInfo para conca- ณฑฑ
ฑฑณ            ณ        ณ          ณtenar la serie para sea tomada en cuentaณฑฑ
ฑฑณ            ณ        ณ          ณen obtenci๓n de UUID. (MEX)             ณฑฑ
ฑฑณ  Marco A.  ณ14/11/17ณDMINA-908 ณReplica de DMINA-602/V11.8 y DMINA-814/ ณฑฑ
ฑฑณ            ณ        ณ          ณV12.1.07, que aseguran el correcto fun- ณฑฑ
ฑฑณ            ณ        ณ          ณcionamiento de la generacion de Cobros  ณฑฑ
ฑฑณ            ณ        ณ          ณDiversos. (MEX)                         ณฑฑ
ฑฑณAlf. Medranoณ15/11/17ณDMINA-390 ณSe valida cuando la fuc. FISA815 se lla-ณฑฑ
ฑฑณ            ณ        ณ          ณdesde la rutina FINA088 para asignar losณฑฑ
ฑฑณ            ณ        ณ          ณdocts Timbrados y no Timbrados a aRegTimณฑฑ
ฑฑณ  Marco A.  ณ19/02/18ณDMINA-556 ณSe replican para V12.1.17, los issues:  ณฑฑ
ฑฑณ            ณ        ณ          ณ DMINA-385, DMINA-602,  DMINA-723,      ณฑฑ
ฑฑณ            ณ        ณ          ณ DMINA-814, DMINA-1171, DMINA-1223,     ณฑฑ
ฑฑณ            ณ        ณ          ณ DMINA-1255, DMINA-1166 y DMINA-1093;   ณฑฑ
ฑฑณ            ณ        ณ          ณ para Complemento de Pago - CFDI 3.3    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FISA815(cNumero, cSerie)
	Local cXMLRet	:= ""
	Local cExtXML	:= ".xml"
	Local cNomXML	:= OemToAnsi(STR0009) + Alltrim(cSerie) + Alltrim(cNumero)  + ".xml"
	Local cNomTmp	:= OemToAnsi(STR0009) + Alltrim(cSerie) + Alltrim(cNumero)
	Local aPagos	:= {}
	Local aImp		:= {0,0}
	Local aAreaSEL	:= SEL->(GetArea())
	Local aRecibos	:= {}
	Local nPdf		:= 0
	Local nArchXML	:= 0
	Local lImpCDFi	:= ExistBlock("FISA815I")
	Local cNomFile	:= ""
	Local cPath		:= GETMV("MV_CFDRECP")
	Local cDirLocal	:= GetTempPath()
	Local cPathFile	:= ""
	
	Private cXml		:= '<?xml version="1.0" encoding="UTF-8"?>' + CRLF
	Private cDir		:= &(SuperGetmv( "MV_CFDRECP" , .F. , "GetSrvProfString('startpath','')+'\cfd\recPagos\'" ))
	Private nVersion	:= 3.3
	Private cNodoSup	:= '<#cNomNodo# #cValNodo#>' + CRLF
	Private cNodoInf	:= '<#cNomNodo# #cValNodo#/>' + CRLF
	Private cIniNodo	:= '<#cNomNodo#>' + CRLF
	Private cFinNodo	:= '</#cNomNodo#>' + CRLF
	Private lReq		:= .T. // Atributo requerido
	Private lOpc		:= .F. // Atributo opcional
	Private lCadOrig	:= .T. // Cadena Original
	Private cNoCert		:= SuperGetMv("MV_CFDI_CS",,"")
	Private cTimeZone	:= Alltrim(SuperGetMv("MV_RETZONE",,"-06:00"))
	Private cPictVer	:= "@E 99.9"
	Private cPictNum	:= "@E 99999999999999.99"
	Private cCadOrig	:= ""
	Private cCertif		:= LeeCert()
    Private cLugarEmi	:= Alltrim(SuperGetmv( "MV_CFDI_ES" , .F. , "" ))//Lugar de Emisi๓n
    Private lQrCode		:= GetMV("MV_CFDIQR",,.T.)
	Private cCuota		:= Alltrim(SuperGetmv( "MV_1DUP" , .F. , "" )) //Definici๓n de cuota del titulo A=Alfanumerica 1=Numerica
	Private aPos		:= {}
    
    fArrParce()
	DistSal(cNumero, cSerie, @aPagos, @aImp)
	cXMLRet  := CreaXML(cNumero, cSerie, aPagos, aImp)
	nArchXML := CreaArch(cNomXML, cExtXML)
	GrabaTexto(cXMLRet, nArchXML, .T.)
	Aadd(aRecibos, {cNomXML, "", "", aPagos})
	
	If Upper(FunName()) == "FINA088"
		//Timbrado
		If CFDiRecPag(aRecibos)
			AADD(aRegTim, {cNumero,cSerie, .T.})
			If lImpCDFi
				//PE para impresi๓n personalizada de recibos.
				Execblock("FISA815I",.f.,.f.,aRecibos)
			Else
				For nPdf := 1 to Len(aRecibos)
				ImpPDF(aRecibos[nPdf, 1], Replace(aRecibos[nPdf, 1], ".xml", ".pdf"), cNomTmp)
				Next nPdf
			EndIf
		Else
			AADD(aRegTim, {cNumero,cSerie, .F.})
		EndIf
	Else	
		//Timbrado
		If CFDiRecPag(aRecibos)
			MSGALERT(OemToAnsi(STR0010) + cNomXML + OemToAnsi(STR0011))
		Else
			MSGALERT(OemToAnsi(STR0012))
		EndIF
		
		//Pregunta de impresion en pdf
		If MsgYesNo(OemToAnsi(STR0013), OemToAnsi(STR0014)) //Desea imprimir el recibo de pago?   //Impresi๓n
			If lImpCDFi
				//PE para impresi๓n personalizada de recibos.
				Execblock("FISA815I",.f.,.f.,aRecibos)
			Else  
				For nPdf := 1 to Len(aRecibos)
					ImpPDF(aRecibos[nPdf, 1], Replace(aRecibos[nPdf, 1], ".xml", ".pdf"), cNomTmp)
					MSGALERT(OemToAnsi(STR0010) + Replace(aRecibos[nPdf, 1], ".xml", ".pdf") + OemToAnsi(STR0011)) //Archivo  // generado
					
					cNomFile := cNomTmp + ".pdf"
					cPathFile	:= &(cPath) + cNomFile
					// Copiar archivo al cliente a carpeta temporales.
					If CpyS2T( cPathFile , cDirLocal)
						// Se abre la aplicaci๓n para visualizar archivo PDF
						nRet:= ShellExecute("Open",cNomFile,"",cDirLocal,1)
						If nRet <= 32
							MsgInfo(STR0006,STR0078) // "Error al abrir el archivo especificado"
						EndIf
					Else
						MsgInfo(STR0006,STR0078) // "Error al abrir el archivo especificado"
					EndIf
				Next nPdf
			Endif
		End
	Endif
RestArea(aAreaSEL)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma    ณCreaXML     ณ Autor ณ Raul Ortiz Medina   ณ Fecha ณ18/05/2017ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescripcion ณForma archivo XML de retenciones                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso         ณ SIGAFIN                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CreaXML(cNumero, cSerie, aPagos)
	Local aAuxNodo		:= {}
	Local aAuxPago		:= {}
	Local cAuxXml		:= cXml
	Local cXmlnsCfd		:= " http://www.sat.gob.mx/cfd/3"
	Local cXmlnsXsi		:= " http://www.w3.org/2001/XMLSchema-instance" 
	Local cXsiSLocR		:= " http://www.sat.gob.mx/cfd/3"
	Local cXsiSLocP		:= " http://www.sat.gob.mx/sitio_internet/cfd/3/cfdv33.xsd"
	Local cXmlPagos		:= " http://www.sat.gob.mx/Pagos"
	Local cXsiSLoPa		:= " http://www.sat.gob.mx/sitio_internet/cfd/Pagos/Pagos10.xsd"
	Local nVersionP		:= 1.0
	Local cMoneda		:= "XXX"
	Local cTipCom		:= "P"
	Local cUsoCFDi		:= "P01"
	Local cClvPrdS		:= "84111506"
	Local cUnidad		:= "ACT"
	Local cDesc			:= "Pago"
	Local cSeek			:= ""
	Local cUUID			:= ""
	Local cMoedaSatE	:= ""
	Local cMoedaSat		:= ""
	Local nI			:= 0
	Local nSaldo		:= 0
	Local nTpCambioE	:= 0
	Local nTpCambio		:= 0
	Local nSalAnt		:= 0
	Local nImpPag		:= 0
	Local cRFC			:= ""
	Local cCuenta		:= ""
	Local cRFCO			:= ""
	Local cCuentaO		:= ""
	Local cNomBanO		:= ""
	Local nX			:= 0
	Local nY			:= 0
	Local cMetPag		:= ""
	Local cFormPag		:= ""
	Local cSello		:= ""
	Local aTitulos		:= {}
	Local nPos			:= 0

	DbSelectArea("SEL")
	SEL->(DbSetOrder(8))//EL_FILIAL+EL_SERIE+EL_RECIBO+EL_TIPODOC+EL_PREFIXO+EL_NUMERO+EL_PARCELA+EL_TIPO 
	If SEL->(DbSeek(xFilial("SEL") + cSerie + cNumero))
		
		cCadOrig   := "||"
		
		//Nodo Cfdi Comprobante
		aAuxNodo := {{'xmlns:cfdi="#cVal#"', cXmlnsCfd, lReq, .F., .F. },;
				{'xmlns:xsi="#cVal#"', cXmlnsXsi, lReq, .F., .F.},;
				{'xsi:schemaLocation="#cVal#"', cXsiSLocR + cXsiSLocP, lReq, .F., .F.},;
				{'Version="#cVal#"', nVersion, lReq, lCadOrig, .F.},;
				{'Folio="#cVal#"', cSerie + cNumero, lReq, lCadOrig, .F.},;
				{'Fecha="#cVal#"', FWTimeStamp(3, SEL->EL_DTDIGIT, GetRmtTime()), lReq, lCadOrig, .F.},;
				{'NoCertificado="#cVal#"', cNoCert, lReq, lCadOrig, .F.},;
				{'SubTotal="#cVal#"', "0", lReq, lCadOrig, .F.},;
				{'Moneda="#cVal#"', cMoneda, lReq, lCadOrig, .F.},;
				{'Total="#cVal#"', "0", lReq, lCadOrig, .F.},;
				{'TipoDeComprobante="#cVal#"', cTipCom, lReq, lCadOrig, .F.},;
				{'LugarExpedicion="#cVal#"', AllTrim(SM0->M0_CEPCOB), lReq, lCadOrig, .F.},;
				{'Confirmacion="#cVal#"', "", lReq, .F., .F.},;
				{'Certificado="#cVal#"', cCertif, lReq, .F., .F.},;
				{'Sello="#cVal#"', "#cSello#", lReq, .F., .F.}}
				
		cAuxXml += ObtNodo(aAuxNodo, cNodoSup, 'cfdi:Comprobante')
		
		// Elemento: Emisor 
		aAuxNodo := {{'Rfc="#cVal#"', SM0->M0_CGC, lReq, lCadOrig, .F.},;
						{'Nombre="#cVal#"', SM0->M0_NOMECOM, lOpc, lCadOrig, .F.},;
						{'RegimenFiscal="#cVal#"', AllTrim(SM0->M0_DSCCNA), lReq, lCadOrig, .F.}}
				
		cAuxXml += ObtNodo(aAuxNodo, cNodoInf, 'cfdi:Emisor')
		
		DbSelectArea("SA1")
		SA1->(DbSetOrder(1)) //A1_FILIAL+A1_COD+A1_LOJA
		SA1->(DbSeek(xFilial("SA1") + SEL->EL_CLIORIG + SEL->EL_LOJORIG))
		
		// Elemento: Receptor
		aAuxNodo := {{'Rfc="#cVal#"', SA1->A1_CGC, lReq, lCadOrig, .F.},;
						{'Nombre="#cVal#"', SA1->A1_NOME, lOpc, lCadOrig, .T.},;
						{'UsoCFDI="#cVal#"', cUsoCFDi, lReq, lCadOrig, .F.}}
				
		cAuxXml += ObtNodo(aAuxNodo, cNodoInf, 'cfdi:Receptor')
		
		cAuxXml += Strtran(cIniNodo, '#cNomNodo#', 'cfdi:Conceptos') //Inicio del nodo de conceptos
		
		//Elemento: Conceptos
		aAuxNodo := {{'ClaveProdServ="#cVal#"',cClvPrdS,lReq, lCadOrig,.F.},;
					{'Cantidad="#cVal#"',"1",lReq, lCadOrig,.F.},;
					{'ClaveUnidad="#cVal#"',cUnidad,lReq, lCadOrig,.F.},;
					{'Descripcion="#cVal#"',cDesc,lReq, lCadOrig,.F.},;
					{'ValorUnitario="#cVal#"',"0",lReq, lCadOrig,.F.},;
					{'Importe="#cVal#"',"0",lReq, lCadOrig,.F.}}
					
		cAuxXml += ObtNodo(aAuxNodo, cNodoInf, 'cfdi:Concepto')
		
		cAuxXml += Strtran(cFinNodo, '#cNomNodo#', 'cfdi:Conceptos')	 //Fin del nodo de Conceptos
		
		cAuxXml += Strtran(cIniNodo, '#cNomNodo#', 'cfdi:Complemento') //Inicio del nodo de conceptos
		
		//Nodo Pagos
		aAuxNodo := {{'xmlns:xsi="#cVal#"', cXmlnsXsi, lReq, .F., .F.},;
					{'xmlns:pago10="#cVal#"', cXmlPagos, lReq, .F., .F.},;
					{'Version="#cVal#"', nVersionP, lReq, lCadOrig, .F.},;
					{'xsi:schemaLocation="#cVal#"', cXmlPagos + cXsiSLoPa, lReq, .F., .F.}}
		
		cAuxXml += ObtNodo(aAuxNodo, cNodoSup, 'pago10:Pagos') //Fin del Nodo Pagos
		
		aTitulos := fGetDocs(aPagos)//Obtiene titulos pagados e importe.
		
		For nX := 1 To Len(aPagos)
			cRFCO := ""
			cCuentaO := ""
			cNomBanO := ""
			cMoedaSatE := POSICIONE("CTO",1,xFilial("CTO")+Strzero(Iif(ValType(aPagos[nX][_MOEDA]) == "C", Val(aPagos[nX][_MOEDA]),aPagos[nX][_MOEDA]),2),"CTO_MOESAT")
			
			If AllTrim(cMoedaSatE) != "MXN"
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
				cRFC := ""
				cCuenta := ""
			ElseIf aPagos[nX][_TIPODOC] == "TF" // Deposito
				cFormPag := "03"
			ElseIf aPagos[nX][_TIPODOC] == "DC" // Documento
				cFormPag := "17"
				cRFC := ""
				cCuenta := ""
			ElseIf aPagos[nX][_TIPODOC] == "CC" // Tarjeta Cr้dito
				cFormPag := "04"
			ElseIf aPagos[nX][_TIPODOC] == "CD" // Tarjeta D้bito
				cFormPag := "28"
			Endif
			
			//Nodo Pago
			aAuxNodo := {{'FechaPago="#cVal#"',FWTimeStamp(3, aPagos[nX][_EMISSAO], GetRmtTime()),lReq,lCadOrig,.F.},;
						{'FormaDePagoP="#cVal#"',cFormPag,lReq,lCadOrig,.F.},;
						{'MonedaP="#cVal#"',cMoedaSatE,lReq,lCadOrig,.F.},;
						{'TipoCambioP="#cVal#"',nTpCambioE,lOpc,Iif(nTpCambioE == 0, .F., lCadOrig),.F.},;
						{'Monto="#cVal#"',aPagos[nX][_VALOR],lReq,lCadOrig,.F.},;
						{'NumOperacion="#cVal#"',AllTrim(aPagos[nX][_FREFIXO]) + AllTrim(aPagos[nX][_NUMERO]),lReq,lCadOrig,.F.},;
						{'RfcEmisorCtaOrd="#cVal#"',cRFCO,lOpc,lCadOrig,.F.},;//*
						{'NomBancoOrdExt="#cVal#"',cNomBanO,lOpc,lCadOrig,.F.},; //*
						{'CtaOrdenante="#cVal#"',cCuentaO,lOpc,lCadOrig,.F.},; //*
						{'RfcEmisorCtaBen="#cVal#"',cRFC,lReq,lCadOrig,.F.},; //*
						{'CtaBeneficiario="#cVal#"',cCuenta,lReq,lCadOrig,.F.},; //*
						{'TipoCadPago="#cVal#"',"",lOpc,lCadOrig,.F.},; //*
						{'CertPago="#cVal#"',"",lOpc,lCadOrig,.F.},; //*
						{'CadPago="#cVal#"',"",lOpc,lCadOrig,.F.},; //*
						{'SelloPago="#cVal#"',"",lOpc,lCadOrig,.F.}} //*
			
			aAuxPago := {}
			For nY := 1 To Len(aPagos[nX][14])
				cSeek := aPagos[nX][14][nY][_CLIENTE] + aPagos[nX][14][nY][_LOJA] + aPagos[nX][14][nY][_NUMERO] //SEL->EL_PREFIXO
				GetInfo(cSeek,AllTrim(aPagos[nX][14][nY][_TIPO]),@cUUID,aPagos[nX][14][nY][_FREFIXO])
				
				//Obtiene Saldos		
				nPos := aScan(aTitulos, {|x| x[1] == aPagos[nX][14][nY][3]})
				If !(aTitulos[nPos][4])
					nSaldo := GetSaldo(aPagos[nX][14][nY][4], aPagos[nX][14][nY][3], aPagos[nX][14][nY][5], aPagos[nX][14][nY][6], aPagos[nX][14][nY][9])
				EndIf
				
				If nSaldo == 0
					nSalAnt := aPagos[nX][14][nY][15]
				Else
					If aTitulos[nPos][4]
						nSaldo := nSaldo - aPagos[nX][14][nY][15]
						nSalAnt := aTitulos[nPos][3]
						aTitulos[nPos][3] -= aPagos[nX][14][nY][15]
					Else
						nSalAnt := nSaldo + aTitulos[nPos][2]
						nSaldo := nSalAnt - aPagos[nX][14][nY][15]
						aTitulos[nPos][3] := nSalAnt - aPagos[nX][14][nY][15]
						aTitulos[nPos][4] := .T.
					EndIf
				EndIf
				nImpPag := aPagos[nX][14][nY][15]
				cMoedaSat := POSICIONE("CTO",1,xFilial("CTO")+Strzero(Iif(ValType(aPagos[nX][14][nY][_MOEDA]) == "C", Val(aPagos[nX][14][nY][_MOEDA]),aPagos[nX][14][nY][_MOEDA]),2),"CTO_MOESAT")
				If cMoedaSatE != cMoedaSat
					nTpCambio := Iif(aPagos[nX][14][nY][_MOEDAS][Val(aPagos[nX][14][nY][_MOEDA])] == 0, 1, aPagos[nX][14][nY][_MOEDAS][Val(aPagos[nX][14][nY][_MOEDA])])
				EndIf
				
				cMetPag := aPagos[nX][14][nY][16]
				
				//Nodo Documento Relacionado
				AADD(aAuxPago,{{'IdDocumento="#cVal#"',cUUID,lReq,lCadOrig,.F.},;
					{'Serie="#cVal#"',aPagos[nX][14][nY][_FREFIXO],lReq,lCadOrig,.F.},;
					{'Folio="#cVal#"',aPagos[nX][14][nY][_NUMERO],lReq,lCadOrig,.F.},;
					{'MonedaDR="#cVal#"',cMoedaSat,lReq,lCadOrig,.F.},;			
					{Iif(cMoedaSat != cMoedaSatE, 'TipoCambioDR="#cVal#"', ""),Iif(cMoedaSat != cMoedaSatE, nTpCambio, ""),lOpc, Iif(cMoedaSat != cMoedaSatE, lCadOrig, .F.), .F.},; //Si la moneda del pago es la misma que el doc relacionado, el atributo TipoCambioDR no debe de ir.
					{'MetodoDePagoDR="#cVal#"',cMetPag,lReq,lCadOrig,.F.},;
					{'NumParcialidad="#cVal#"',Iif(cMetPag != "PUE",GetParcela(AllTrim(aPagos[nX][14][nY][_PARCELA])),""),lOpc, Iif(cMetPag != "PUE", lCadOrig, .F.), .F.},; //Si cMetPag es diferente de PUE, debe de mostrar las parcialidades.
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
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma    ณObtNodo   ณ Autor ณ Luis Samaniego      ณ Fecha ณ21/05/2015ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescripcion ณForma estructura del nodo                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso         ณ SIGAFIN                                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ObtNodo(aAuxNodo, cTipoNodo, cNomNodo)
	Local cAuxNodo   := "" 

	cAuxNodo := AddXML(aAuxNodo)
	cAuxNodo := Strtran(cTipoNodo, '#cValNodo#', cAuxNodo)
	cAuxNodo := Strtran(cAuxNodo, '#cNomNodo#', cNomNodo)
Return cAuxNodo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma    ณAddXML      ณ Autor ณ Luis Samaniego      ณ Fecha ณ21/05/2015ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescripcion ณProcesa atributos para formar nodo                           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso         ณ SIGAFIN                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma    ณAddNodo     ณ Autor ณ Luis Samaniego      ณ Fecha ณ21/05/2015ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescripcion ณFormatea atributos                                           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso         ณ SIGAFIN                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AddNodo(cNomAtrib, xValAtrib, lUso, lCadOr, lCodHTML, cValRep)
	Local cAtributo := ""
	Local cAuxAtrib := Replace(cNomAtrib, '="#cVal#"', '')
	
	// Procesa valores tipo numerico
	If Valtype(xValAtrib) == "N"
		If cAuxAtrib $ 'Version'
			cAtributo := Transform(xValAtrib, cPictVer)
		ElseIf cAuxAtrib $ 'Monto|ImpSaldoAnt|ImpPagado|ImpSaldoInsoluto|montoTotRet'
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
		ElseIf cAuxAtrib == "TipoCambioDR" .Or. cAuxAtrib == "TipoCambioP"
			If xValAtrib != 0
				If cAuxAtrib == "TipoCambioDR" .And. xValAtrib == 1
					cAtributo := "1"
				Else
					cAtributo := Transform(xValAtrib, cPictNum)
				EndIf
			EndIf
		EndIf
		
		IIf(lCadOr, cCadOrig += (CodHTML(cAtributo) + "|"), "") // Forma Cadena Original
		
		If cAuxAtrib == "TipoCambioDR" .Or. cAuxAtrib == "TipoCambioP"
			If xValAtrib != 0
				cAtributo := Strtran(cNomAtrib, cValRep, AllTrim(cAtributo)) + Space(1)
			EndIf
		Else
			cAtributo := Strtran(cNomAtrib, cValRep, AllTrim(cAtributo)) + Space(1)
		EndIf
	
	// Procesa valores tipo caracter	
	ElseIf Valtype(xValAtrib) == "C"
		If !Empty(xValAtrib)
			If cAuxAtrib == "NumParcialidad"
				If AllTrim(xValAtrib) != "0"
					cAtributo := Strtran(cNomAtrib, cValRep, CodHTML(xValAtrib, lCodHTML)) + Space(1)
				EndIf
			ElseIf cAuxAtrib == "RfcEmisorCtaBen" .Or. cAuxAtrib == "CtaBeneficiario"
				If !Empty(xValAtrib)
					cAtributo := Strtran(cNomAtrib, cValRep, CodHTML(xValAtrib, lCodHTML)) + Space(1)
				EndIf
			ElseIf cAuxAtrib == "Nombre"
				cAtributo := StrTran(cNomAtrib, cValRep, CodHTML(xValAtrib, lCodHTML)) + Space(1)
			Else
				cAtributo := Strtran(cNomAtrib, cValRep, CodHTML(xValAtrib, lCodHTML)) + Space(1)
			EndIf
			IIf(lCadOr, cCadOrig += (CodHTML(xValAtrib) + "|"), "") // Forma Cadena Original
		EndIf
	EndIf
	
Return cAtributo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma    ณLeeCert     ณ Autor ณ Luis Samaniego      ณ Fecha ณ21/05/2015ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescripcion ณLee archivo de certificado                                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso         ณ SIGAFIN                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
	// Se posiciona en la primera lํnea
	FT_FGoTop()
	
	While !FT_FEOF()
		cLinea := FT_FReadLn() // lee cada lํnea del archivo
		If Alltrim(cLinea) <> "-----BEGIN CERTIFICATE-----" .And. Alltrim(cLinea) <> "-----END CERTIFICATE-----"
			cBuffer += Alltrim(cLinea)
		EndIf
		FT_FSKIP() // Salta a siguiente lํnea
	End
	
	// Fecha o Arquivo
	FT_FUSE()
		
Return cBuffer

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma    ณCreaArch    ณ Autor ณ Luis Samaniego      ณ Fecha ณ21/05/2015ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescripcion ณCrea archivo                                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso         ณ SIGAFIN                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma    ณGrabaTexto  ณ Autor ณ Luis Samaniego      ณ Fecha ณ21/05/2015ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescripcion |Graba datos en archivo                                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso         ณ SIGAFIN                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma    ณCodHTML     ณ Autor ณ Luis Samaniego      ณ Fecha ณ21/05/2015ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescripcion ณCaracteres HTML                                              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametros  ณcTexto : Texto del atributo a remplazar caracteres especialesณฑฑ
ฑฑณ            ณlCodHtml : Bandera para saber si debe realizar el remplazo.  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso         ณ SIGAFIN                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static function CodHTML(cTexto, lCodHtml)
	Local cRet := ""                    
	Local nChar := 0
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
	
	cRet := EncodeUtf8(cRet)
	
Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma    ณGetInfo     ณ Autor ณ Raul Ortiz  Medina  ณ Fecha ณ25/05/2017ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescripcion ณObtiene el Timbre Fiscal                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso         ณ SIGAFIN                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GetInfo(cSeek, cTipo, cUUID, cPrefixo)
	
	Default cSeek		:= ""
	Default cTipo		:= ""
	Default cUUID		:= ""
	Default cPrefixo	:= ""
	
	If cTipo $ "NF|NDC"
		DbSelectArea("SF2")
		SF2->(DbSetOrder(2))//F2_FILIAL+F2_CLIENTE+F2_LOJA+F2_DOC+F2_SERIE
		If SF2->(DbSeek(xFilial("SF2") + cSeek + cPrefixo)) 
			cUUID := SF2->F2_UUID
		EndIf 
	Else
		DbSelectArea("SF1")
		SF1->(DbSetOrder(2))//F1_FILIAL+F1_FORNECE+F1_LOJA+F1_DOC
		If SF1->(DbSeek(xFilial("SF1") + cSeek + cPrefixo)) 
			cUUID := SF1->F1_UUID
		EndIf 
	EndIf
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma    ณGetSaldo    ณ Autor ณ Raul Ortiz  Medina  ณ Fecha ณ25/05/2017ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescripcion ณ                                                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso         ณ SIGAFIN                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GetSaldo(cPrefixo, cNum, cParcela, cTipo, cCliOrig)
	
	Local nSaldo := 0
	
	Default cPrefixo	:= ""
	Default cNum		:= ""
	Default cParcela	:= ""
	Default cTipo		:= ""
	Default cCliOrig	:= ""

	DbSelectArea("SE1")
	SE1->(DbSetOrder(1))//E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
	If SE1->(DbSeek(xFilial("SE1") + cPrefixo + cNum + cParcela + cTipo))
		While !(SE1->(EOF())) .And. SE1->(E1_FILIAL + E1_PREFIXO + E1_NUM + E1_TIPO + E1_CLIENTE) == xFilial("SE1") + cPrefixo + cNum + cTipo + cCliOrig
			nSaldo += SE1->E1_SALDO 
			SE1->(DbSkip())
		EndDo
	EndIf
	
Return nSaldo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma    ณGetBanco    ณ Autor ณ Raul Ortiz  Medina  ณ Fecha ณ25/05/2017ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescripcion ณObtiene los datos del banco y los regresa por referencia     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso         ณ SIGAFIN                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GetBanco(cBanco, cAgencia, cRFC, cCuenta, cNome, lOrd)
	
	Local cRFCExt := "XEXX010101000"
	
	Default cBanco		:= ""
	Default cAgencia	:= ""
	Default cRFC		:= ""
	Default cCuenta		:= ""	
	Default cNome		:= ""
	Default lOrd		:= .F. // Banco Ordenante
	
	cRFC    := 0
	cCuenta := 0
	
	DbSelectArea("SA6")
	SA6->(DbSetOrder(1))//A6_FILIAL+A6_COD+A6_AGENCIA+A6_NUMCON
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
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma    ณDistSal     ณ Autor ณ Raul Ortiz  Medina  ณ Fecha ณ25/05/2017ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescripcion ณRealiza la separaci๓n de pagos y documentos pagados          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso         ณ SIGAFIN                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function DistSal(cNumero, cSerie, aPagos, aImp)
	
	Local aDocs		:= {}
	Local cPagos	:= "EF|TF|CH"
	Local cDocs		:= "NF|NDC|NCC"
	Local cPagSat	:= ""
	
	Default cNumero	:= ""
	Default cSerie	:= ""
	Default aPagos	:= {}
	Default aImp	:= {}

	DbSelectArea("SEL")
	SEL->(DbSetOrder(8))//EL_FILIAL+EL_SERIE+EL_RECIBO+EL_TIPODOC+EL_PREFIXO+EL_NUMERO+EL_PARCELA+EL_TIPO                                                                                                                                                                      
	If SEL->(DbSeek(xFilial("SEL") + cSerie + cNumero))
		While !(SEL->(EOF())) .And. SEL->(EL_FILIAL + EL_RECIBO) == xFilial("SEL") + cNumero
			If AllTrim(SEL->EL_TIPODOC) $ cPagos
				AADD(aPagos,{SEL->EL_FILIAL,SEL->EL_RECIBO,SEL->EL_NUMERO,SEL->EL_PREFIXO,SEL->EL_PARCELA,SEL->EL_TIPO,SEL->EL_TIPODOC,SEL->EL_EMISSAO,SEL->EL_CLIORIG,SEL->EL_LOJORIG,SEL->EL_MOEDA,SEL->EL_VALOR,{Iif(SEL->EL_TXMOEDA == 0, 1, SEL->EL_TXMOEDA),SEL->EL_TXMOE02,SEL->EL_TXMOE03,SEL->EL_TXMOE04,SEL->EL_TXMOE05},{},SEL->EL_VALOR,0,SEL->EL_BANCO,SEL->EL_AGENCIA,SEL->EL_CONTA,SEL->EL_BCOCHQ,SEL->EL_AGECHQ,SEL->EL_CTACHQ,SEL->(RECNO()),SEL->EL_SERIE})
			ElseIf AllTrim(SEL->EL_TIPO) $ cDocs
				DbSelectArea("SF2")
				SF2->(DbSetOrder(2)) //F2_FILIAL+F2_CLIENTE+F2_LOJA+F2_DOC+F2_SERIE
				If SF2->(DbSeek((xFilial("SF2") + SEL->EL_CLIORIG + SEL->EL_LOJORIG + SEL->EL_NUMERO + SEL->EL_PREFIXO)))
					DbSelectArea("SE4")
					SE4->(DbSetOrder(1)) //E4_FILIAL+E4_CODIGO
					If SE4->(DbSeek((xFilial("SE4") + SF2->F2_COND)))
						cPagSat := SE4->E4_MPAGSAT
					EndIf
				EndIf
				AADD(aDocs,{SEL->EL_FILIAL,SEL->EL_RECIBO,SEL->EL_NUMERO,SEL->EL_PREFIXO,SEL->EL_PARCELA,SEL->EL_TIPO,SEL->EL_TIPODOC,SEL->EL_EMISSAO,SEL->EL_CLIORIG,SEL->EL_LOJORIG,SEL->EL_MOEDA,SEL->EL_VALOR,{Iif(SEL->EL_TXMOEDA == 0, 1, SEL->EL_TXMOEDA),SEL->EL_TXMOE02,SEL->EL_TXMOE03,SEL->EL_TXMOE04,SEL->EL_TXMOE05},SEL->EL_VALOR,0,cPagSat})
			EndIf
			SEL->(DbSkip())
		Enddo
	EndIf

	AjustSal(@aPagos,aDocs)
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma    ณAjustSal    ณ Autor ณ Raul Ortiz  Medina  ณ Fecha ณ25/05/2017ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescripcion ณRealiza la distribuci๓n de saldo entre los pagos             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso         ณ SIGAFIN                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustSal(aPagos,aDocs)
	Local nI := 0
	Local nJ := 0
	Local nMoedaP := 0
	Local nMoedaD := 0
	Local nValMoeP := 0
	Local nValMoeD := 0

	For nI := 1 To Len(aPagos)
		For nJ := 1 To Len(aDocs)
			nMoedaP :=  Val(SubStr(Alltrim(aPagos[nI][11]),-1,1))
			nMoedaD :=  Val(SubStr(Alltrim(aDocs[nJ][11]),-1,1))
			
			If nMoedaP == nMoedaD
				If aDocs[nJ][14] > 0
					If aDocs[nJ][14] >= aPagos[nI][15]
						aDocs[nJ][14] -= aPagos[nI][15]
						aDocs[nJ][15] := aPagos[nI][15]
						aPagos[nI][15] -= aPagos[nI][15]
						Aadd(aPagos[nI][14],AClone(aDocs[nJ]))
						Exit
					ElseIf aPagos[nI][15] > aDocs[nJ][14]
						aPagos[nI][15] -= aDocs[nJ][14]
						aDocs[nJ][15] := aDocs[nJ][14]
						aDocs[nJ][14] -= aDocs[nJ][14]
						Aadd(aPagos[nI][14],AClone(aDocs[nJ]))
					EndIf
				EndIf
			Else
				If aDocs[nJ][14] > 0
					nValMoeP := aPagos[nI][15]
					nValMoeD := (aDocs[nJ][13][nMoedaD] / aPagos[nI][13][nMoedaP]) * aDocs[nJ][14]
					
					If nValMoeD >= nValMoeP
						aDocs[nJ][14] := nValMoeD
						aDocs[nJ][14] -= nValMoeP
						aDocs[nJ][15] := xMoeda(nValMoeP,nMoedaP,nMoedaD,,,aPagos[nI][13][nMoedaP])
						aPagos[nI][15] -= nValMoeP
						Aadd(aPagos[nI][14],AClone(aDocs[nJ]))
						Exit
					ElseIf nValMoeP > nValMoeD
						aPagos[nI][15] -= nValMoeD
						aDocs[nJ][15] := xMoeda(nValMoeD,nMoedaP,nMoedaD,,,aPagos[nI][13][nMoedaP])
						aDocs[nJ][14] := nValMoeD
						aDocs[nJ][14] -= aDocs[nJ][14]
						Aadd(aPagos[nI][14],AClone(aDocs[nJ]))
						aDocs[nJ][14] := (aDocs[nJ][14] * aPagos[nI][13][nMoedaP]) / aDocs[nJ][13][nMoedaD]
					EndIf
				EndIf
			EndIf
		Next nJ
	Next nI
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma    ณGetParcela  ณ Autor ณ Raul Ortiz  Medina  ณ Fecha ณ25/05/2017ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescripcion ณConversi๓n de parcela a numero                               ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso         ณ SIGAFIN                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GetParcela(cPacerla)
	Local cOutParc := ""
	Default cPacerla := ""

	If cCuota == "A"
		nParcela := aScan( aPos, { |x| x == cPacerla } )	
		cOutParc := Alltrim(Str(nParcela))	
	Else 
		cOutParc := Alltrim(Str(Val(cPacerla)))
	EndIf

Return cOutParc

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma    ณSellaCadena ณ Autor ณ Luis Samaniego      ณ Fecha ณ21/05/2015ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescripcion ณCrea sello con la cadena original                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso         ณ SIGAFIN                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function SellaCadena(cCadena)
	Local cSello := ""
	
	cSello := EVPDigest(cCadena, 5)
	cSello := PrivSignRSA(&(SuperGetMv("MV_CFDDIRS", , "")) + SuperGetMv("MV_CFDARQS", , ""), cSello, 6, "assinatura")
	cSello := ENCODE64(cSello)	
Return cSello

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunci๓n    ณCFDiRecPagณ Autor ณRoberto Gonzalez Rivasณ Fechaณ 28/07/17 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescripci๓nณ Timbrado de CFDi con complemento de recepcion de pagos.   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxis   ณ CfdiRecPag( aRecibos , lTimbrar )                         ณฑฑ
ฑฑณ           ณ aRecibos : Matriz de recibos a timbrar/cancelar           ณฑฑ
ฑฑณ           ณ lTimbrar : .T. = Timbrar, .F. = Cancelar CFDI             ณฑฑ
ฑฑณRetorno    ณ lRet : .T. = ok, .F. = Error                              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso        ณ FISA815                                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function CFDiRecPag(aRecibos, lTimbrar)
	Local aArea    := GetArea()
	Local cRutaSmr := &(SuperGetmv( "MV_CFDSMAR" , .F. , "GetClientDir()" ))	// Ruta local en donde se procesarแn los archivos
	Local cCFDiUsr := SuperGetmv( "MV_CFDI_US" , .F. , "" )						// Usuario del servicio web
	Local cCFDiCon := SuperGetmv( "MV_CFDI_CO" , .F. , "" )						// Contrase๑a del servicio web
	Local cCFDiPAC := SuperGetmv( "MV_CFDI_PA" , .F. , "" )						// Rutina a ejecutar (PAC)
	Local cCFDiAmb := SuperGetmv( "MV_CFDI_AM" , .F. , "T" )					// Ambiente (Teste o Produccion)
	Local cCFDiPub := SuperGetmv( "MV_CFDI_CE" , .F. , "" )						// Archivo de llave p๚blica (.cer)
	Local cCFDiPri := SuperGetmv( "MV_CFDI_PX" , .F. , "" )						// Archivo de llave privada (.key)
	Local cCFDiCve := SuperGetmv( "MV_CFDI_CL" , .F. , "" )						// Clave de llave privada para autenticar WS
	Local nCFDiCmd := SuperGetmv( "MV_CFDICMD" , .F. , 0 )						// Mostrar ventana de comando del Shell: 0=no, 1=si
	Local lProxySr := SuperGetmv( "MV_PROXYSR" , .F. , .F. )					// Emplear Proxy Server?
	Local cProxyIP := SuperGetmv( "MV_PROXYIP" , .F. , "" )						// IP del Proxy Server
	Local nProxyPt := SuperGetmv( "MV_PROXYPT" , .F. , 0 )						// Puerto del Proxy Server
	Local lProxyAW := SuperGetmv( "MV_PROXYAW" , .F. , .F. )					// Autenticaci๓n en Proxy Server con credenciales de Windows?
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
	Local cRutaCFDI := cRutaSmr + "Recibos\"
	Local nCanc		:= 0
	
	Private cError	:= ""  //Contiene el numero de error
	Private cDetalle	:= ""  //Contiene el detalle del error, cuando el timbre no es generado
	Private cUUID		:= ""
	Private cFechaTim	:= ""

	Default lTimbrar	:= .T.

	If Empty(cRutaSmr) .Or. Empty(cCFDiUsr) .Or. Empty(cCFDiCon) .Or. Empty(cCFDiPAC)
		Aviso(OemToAnsi(STR0015), OemToAnsi(STR0016), {OemToAnsi(STR0008)})  // Faltan parแmetros por definir para este proceso
		Return lRet
	Endif

	// Valida ruta de alojamiento del ejecutable de timbrado
	If !(cRutaSmr == Strtran(cRutaSmr, " " ))
		Aviso(OemToAnsi(STR0015), OemToAnsi(STR0017), {OemToAnsi(STR0008)})  // La ruta del ejecutable de timbrado no es vแlida
		Return lRet
	Endif

	// Verifica la existencia del EXE de WS para timbrado
	If !File(cRutaSmr + Trim(cRutina))
		Aviso(OemToAnsi(STR0015), OemToAnsi(STR0018) + cRutaSmr + cRutina , {OemToAnsi(STR0008)})  // No existe el cliente de servicio web: ...exe
		Return lRet
	Endif

	// Parแmetros para el Proxy Server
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
	cParametros += cCFDiPub + " " + cCFDiPri + " " + cCFDiCve + " . " + IIf(lTimbrar, "T", "C") + " " + cProxy

	// Visualizaci๓n de ventana de comando
	If nCFDiCmd < 0 .Or. nCFDiCmd > 10
		nCFDiCmd := 1
	Endif

	// Archivo .ini con la lista de CFDi a timbrar
	nHandle := FCreate(cRutaSmr + cIniFile)

	If nHandle == -1
		Aviso(OemToAnsi(STR0015), OemToAnsi(STR0019) + cRutaSmr, {OemToAnsi(STR0008)})  // No es posible crear archivo temporal en la ruta ...
		Return lRet
	Endif

	FWrite( nHandle, "[RECIBOS]" + CRLF )

	//Copiar archivos .xml del servidor a la ruta del smartclient o la establecida (StartPath...\CFD\RECIBOS\xxx...xxx.XML a x:\totvs\protheusroot\bin\smartclient)
	MakeDir( cRutaCFDI )

	For nLoop := 1 to Len( aRecibos )
		cNameCFDI := aRecibos[nLoop, 1]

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
			Aviso(OemToAnsi(STR0015), OemToAnsi(STR0020) + cRutaSmr, {OemToAnsi(STR0008)} )  // No es posible crear archivo de comandos en la ruta ...
			Return lRet
		Endif

		FWrite(nHandle, cRutaSmr + cRutina + Trim(cParametros) + CRLF)
		FWrite(nHandle, "Pause" + CRLF)
		fClose(nHandle)

		nOpc := WAITRUN(cRutaSmr + cBatch, nCFDiCmd)
	Else
		// Ejecuta cliente de servicio web
		nOpc := WAITRUN(cRutaSmr + cRutina + Trim(cParametros), nCFDiCmd)	// SW_HIDE
	Endif

	ProcRegua(Len(aRecibos))
	For nLoop := 1 To Len( aRecibos )
		IncProc(OemToAnsi(STR0021) + Alltrim(Str(nLoop)) + "/" + Alltrim(Str(Len(aRecibos)))) //"Actualizando recibos con el timbre fiscal "
		cNameCFDI := aRecibos[nLoop , 1 ]

		If nOpc > 0 .Or. !File(cRutaCFDI + cNameCFDI + ".out")
			Conout(ProcName(0) + ": " + OemToAnsi(STR0022) + cNameCFDI ) //No se obtuvo respuesta para el comprobante
			aRecibos[ nLoop , 2] := "*" + OemToAnsi(STR0022) //No se obtuvo respuesta para el comprobante
		Else
			If lTimbrar	// Timbrado de CFDI
				//Copia respuesta del WS a la carpeta original
				__CopyFile( cRutaCFDI + cNameCFDI + ".out" , cDir + cNameCFDI + ".out" )
	
				//Validar si se genero el timbre y si es asi se debe actualizar el campo F2_TIMBRE
				If  LeeXMLOut( cDir, cRutaCFDI, cNameCFDI, @cError, @cDetalle )
					fUpdSEL(aRecibos[nLoop][4])
					// Nuevo CFDi en el Remote
					Ferase( cRutaCFDI + cNameCFDI )
					Frename( cRutaCFDI + cNameCFDI + ".timbre" , cRutaCFDI + cNameCFDI )
					
					__CopyFile( cRutaCFDI + cNameCFDI , cDir + cNameCFDI )
					Ferase( cDir + cNameCFDI + ".out" )
					// Flag de proceso correcto
					aRecibos[nLoop , 2] := "Timbrado"
					lRet := .T.
				Else
					Conout(ProcName(0) + ": " + OemToAnsi(STR0023) + cNameCFDI + CRLF + cError + If( Empty(cDetalle), "", " - " ) + cDetalle) //"No fue posible recuperar la firma del comprobante."
					aRecibos[nLoop , 2] := "*" + If(!Empty(cError), cError + If(Empty(cDetalle), "", " - ") + cDetalle, OemToAnsi(STR0023))
				Endif
			Else	// Cancelaci๓n de CFDI
				//Copiar respuesta del WS al servidor
				__CopyFile( cRutaCFDI + cNameCFDI + ".out" , cDir + cNameCFDI + ".canc" )
				If ValidaCanc( cDir + cNameCFDI + ".canc" , @cError )
					++nCanc
				Else
					Conout(ProcName(0) + ": " + OemToAnsi(STR0079) + cNameCFDI + CRLF + cError) //"No fue posible cancelar el comprobante."
					aRecibos[nLoop , 2] := "*" + If(!Empty(cError), cError, OemToAnsi(STR0079))
				Endif
			Endif
		Endif

		// Eliminar temporales
		Ferase( cRutaCFDI + cNameCFDI )
		Ferase( cRutaCFDI + cNameCFDI + ".out" )
	Next nLoop

	GrabaLog(cRutaSmr + "Errores\", aRecibos)
	If File(cRutaSmr + cIniFile)
		FErase( cRutaSmr + cIniFile )
	EndIf

	If !lTimbrar
		lRet := (nCanc == Len( aRecibos ))
	Endif

Return lRet

//Actualiza campos de timbrado en el recibo de pago
Static Function fUpdSEL(aSEL)
	Local aSelArea := SEL->(GetArea())
	DbSelectArea("SEL")
	SEL->(DbSetOrder(7))//EL_FILIAL+EL_CLIORIG+EL_LOJORIG+EL_RECIBO+EL_SERIE
	SEL->(DbSeek(xFilial("SEL") + aSEL[1][9] + aSEL[1][10] + aSEL[1][2] + aSEL[1][24]))
	While !(SEL->(EOF())) .And. SEL->(EL_FILIAL + EL_RECIBO + EL_SERIE) == xFilial("SEL") + aSEL[1][2] + aSEL[1][24]
		RecLock("SEL",.F.)
		Replace SEL->EL_UUID With cUUID	
		Replace SEL->EL_FECTIMB With STOD(cFechaTim)	
		MsUnLock()
		SEL->(DbSkip())
	Enddo
	RestArea(aSelArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunci๓n    ณ LeeXMLOutณ Autor ณ Raul Ortiz Medina    ณ Data ณ 18/12/13 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescripci๓nณ Valida si el archivo .OUT obtenido del WS contiene TFD    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxis   ณ LeeXMLOut( ruta , archivo , @error , @detalle )           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso        ณ CFDiRecNom                                                ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function LeeXMLOut(cRutaSrv, cRuta, cNombre, cError, cDetalle)
	Local oXML
	Local cXML     := ""
	Local cArchiOUT := cRutaSrv + cNombre + ".out"   //Archivo recibido del servicio web
	Local cTimbre  := ""
	Local lRet     := .F.
	
	cUUID 		:= ""
	cFechaTim 	:= ""

	If Substr(cArchiOUT, 1, 1) == IIf(IsSrvUnix(), "/", "\")
		cArchiOUT := Substr(cArchiOUT, 2)
	Endif
	
	oXml := XmlParserFile(cArchiOUT, "", @cError, @cDetalle )
	
	//Es un objeto
	If valType(oXml) == "O"
		SAVE oXml XMLSTRING cXML
	
		// El archivo tiene errores
		If At("ERROR", Upper(cXML) ) > 0
			If At("CFDI:ERROR", Upper(cXML) ) > 0
				If 	ValType(oXml:_CFDI_COMPROBANTE_ERROR) == "O"
					cError := oXml:_CFDI_COMPROBANTE_ERROR:_CODIGO:TEXT
					cDetalle := oXml:_CFDI_COMPROBANTE_ERROR:oXml:_CFDI_COMPROBANTE_DESCRIPCIONERROR:TEXT
				Endif
			ElseIf ValType(oXml:_ERROR) == "O"
				cError := oXml:_ERROR:_CODIGO:TEXT
				cDetalle := oXml:_ERROR:_DESCRIPCIONERROR:TEXT
		    Endif
		// Obtener timbre
		Else
			If At("CFDI:COMPLEMENTO", Upper(cXml)) > 0
				// Se recibe todo el CFDi con el certificado del SAT (TFD)
				If At("TFD:TIMBREFISCALDIGITAL ", Upper(cXml)) > 0
					cTimbre 	:= oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_TFD_TIMBREFISCALDIGITAL:_NOCERTIFICADOSAT:TEXT
					cUUID 		:= oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_TFD_TIMBREFISCALDIGITAL:_UUID:TEXT
			 		cFechaTim 	:= REPLACE(SUBSTR(oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_TFD_TIMBREFISCALDIGITAL:_FECHATIMBRADO:TEXT, 1, 10), "-", "")
				ElseIf At("TIMBREFISCALDIGITAL:TIMBREFISCALDIGITAL ", Upper(cXml) ) > 0
					cTimbre 	:= oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_TIMBREFISCALDIGITAL_TIMBREFISCALDIGITAL:_NOCERTIFICADOSAT:TEXT
					cUUID 		:= oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_TIMBREFISCALDIGITAL_TIMBREFISCALDIGITAL:_UUID:TEXT
			 		cFechaTim 	:= REPLACE(SUBSTR(oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_TIMBREFISCALDIGITAL_TIMBREFISCALDIGITAL:_FECHATIMBRADO:TEXT, 1, 10), "-", "")
				Endif
				
				If !Empty( cTimbre )
					lRet := AddTimbre2(cRuta, cNombre, cXml)
				Endif
			// Se recibe solo el certificado
			ElseIf At("TFD:TIMBREFISCALDIGITAL ", Upper(cXml)) > 0
				lRet := AddTimbre(cRuta, cNombre, cXml)
				cUUID := oXml:_TFD_TIMBREFISCALDIGITAL:_UUID:TEXT
			 	cFechaTim := REPLACE(SUBSTR(oXml:_TFD_TIMBREFISCALDIGITAL:_FECHATIMBRADO:TEXT,1,10),"-","")
			Endif
		Endif
	// Regresar contenido del archivo como texto del error (sefactura no regresa formato xml)
	Else
		cError := If(Empty(cError), "", cError + CRLF) + MemoRead( cRuta + cNombre + ".out")
	Endif
	
	oXml := Nil
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunci๓n    ณAddTimbre2ณ Autor ณ Alberto Rodriguez    ณ Data ณ 18/12/13 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescripci๓nณ Integra timbre fiscal en CFDi (temporales)                ณฑฑ
ฑฑณ           ณ El WS devuelve TFD integrado en CFDi                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxis   ณ AddTimbre2( ruta , archivo , oXML )                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso        ณ LeeXMLOut                                                 ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function AddTimbre2(cRutaXML, cArchivo, cXML)
	Local cFile := cRutaXML + cArchivo + ".out"
	Local nIni := 0
	Local lRet := .F.

	// Leer xml recibido como string
	Begin Sequence
		nIni := At(":TimbreFiscalDigital ", cXML)

		If nIni == 0
			Conout( ProcName(0) + ": " + OemToAnsi(STR0024) + " " + cArchivo + ".out" )
			Break
		EndIf

		// Graba copia del xml recibido
		lRet := __CopyFile( cFile , cRutaXML + cArchivo + ".timbre" )
	End Sequence
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunci๓n    ณ AddTimbreณ Autor ณ Alberto Rodriguez    ณ Data ณ 18/12/13 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescripci๓nณ Integra timbre fiscal en CFDi (temporales)                ณฑฑ
ฑฑณ           ณ El WS devuelve solo TFD                                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxis   ณ AddTimbre( ruta , archivo , oXML )                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso        ณ LeeXMLOut                                                 ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function AddTimbre(cRutaXML, cArchivo, cTimbre)
	Local cFile := cRutaXML + cArchivo
	Local nHandle	:= 0
	Local aInfoFile := {}
	Local nSize := 0
	Local cXML := ""
	Local nIni := 0 
	Local cUTF8 := Chr(239) + Chr(187) + Chr(191)
	Local lRet := .F.
	
	// Leer xml's como string
	Begin Sequence
		// xml enviado a timbrar
		If !(File(cFile))
			Break
		EndIf
		
		nHandle := fOpen(cFile)
		
		If nHandle <= 0
			Break
		EndIf
		
		aInfoFile := Directory(cFile)
		nSize := aInfoFile[1, 2]
		cXML := fReadStr(nHandle, nSize)
		fClose(nHandle)
		
		nIni := At("</cfdi:Complemento>", cXML)
		
		If nIni == 0
			Conout( ProcName(0) + ": " + STR0024 + " " + cArchivo + ".out" ) //"Archivo XML no vแlido."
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
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunci๓n    ณValidaCancณ Autor ณ A. Rodriguez         ณ Data ณ 20/02/18 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescripci๓nณ Lee archivo .out para validar cancelaci๓n de CFDI.        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe    ณ ValidaCanc( cFile , cResultado )                          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso        ณ CFDiRecPag                                                ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ValidaCanc( cFile , cResultado )
Local nHandle	:= 0
Local aInfoFile	:= {}
Local nSize		:= 0
Local nRegs		:= 0
Local nFor		:= 0
Local cBuffer	:= ""
Local cLine		:= ""
Local cString	:= ""
Local lRet		:= .F.

Begin Sequence
   	nHandle := fOpen(cFile)

	If  nHandle <= 0
		cResultado := STR0014  //"No fue posible abrir el archivo .out"
		Break
	EndIf

	aInfoFile := Directory(cFile)
	nSize := aInfoFile[ 1 , 2 ]
	nRegs := Int(nSize/2048)

	For nFor := 1 to nRegs
		fRead( nHandle , @cBuffer , 2048 )
		cLine += cBuffer
	Next

	If nSize > nRegs * 2048
		fRead( nHandle , @cBuffer , (nSize - nRegs * 2048) )
		cLine += cBuffer
	Endif

	fClose(nHandle)
End Sequence

If Substr(cLine,1,1) == "("
	cLine := Substr(cLine,2)
	cLine := Strtran( cLine , ")" , " " , 1 , 1 )
EndIF

cBuffer := Upper(cLine)

If ( "UUID CANCELADO" $ cBuffer ) .Or. ( "STATUSUUID>201" $ cBuffer ) .Or. ( "SE REPORTARA" $ cBuffer .And. "CANCELADO" $ cBuffer) .Or. ;
	( "PREVIAMENTE" $ cBuffer .And. "CANCELADO" $ cBuffer)
	lRet := .T.
Else
	cString	:= Substr( cLine , 1 , 4 )
	If Empty(cLine) .Or. ( "ERROR" $ cBuffer ) .Or. ( "FAILED" $ cBuffer ) .Or. ( "FAIL " $ cBuffer ) .Or. ( "EXCEPTION" $ cBuffer ) .Or. ;
	( "EXCEPCION" $ cBuffer ) .Or. ( "EXCEPCI๓N" $ cBuffer ) .Or. ( "EXCEPCIำN" $ cBuffer )  .Or. ( Val(cString) > 0 ) .Or. ;
	( "CANCELED" $ cBuffer .And. "FALSE" $ cBuffer )
		// Error
	Else
		lRet := .T.
	Endif
Endif

cResultado := Alltrim(cLine)

Return 	lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunci๓n    ณ GrabaLog ณ Autor ณ Alberto Rodriguez    ณ Fechaณ 19/12/13 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescripci๓nณ Graba log de recibos no timbrados                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxis   ณ GrabaLog( cRuta , aRecibos )                              ณฑฑ
ฑฑณ           ณ [x,1] - Nombre del archivo xml                            ณฑฑ
ฑฑณ           ณ [x,2] - *mensaje de error                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso        ณ CFDiRecNom       		                                  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function GrabaLog(cRuta , aRecibos)
	Local cArchivo  := DtoS(dDataBase) + Strtran(GetRmtTime(), ":") + ".log"
	Local nHandle	:= FCreate(cRuta + cArchivo)
	Local nLoop	:= 0
	Local lRet		:= .F.

	If !(nHandle == -1)
		For nLoop := 1 to Len(aRecibos)
			FWrite(nHandle, aRecibos[nLoop,1] + " " + aRecibos[nLoop,2] + CRLF)
		Next
		FClose(nHandle)
		lRet := .T.
	EndIf
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณImpPDF      บAutor  ณLuis Samaniego   บ Data ณ  17/10/17   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImpresion pdf.                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณImpPDF(cXmlNom, cPdfNom, cNomTmp)                          บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณcXmlNom .- Archivo.xml                                     บฑฑ
ฑฑบ          ณcPdfNom .- Archivo.pdf                                     บฑฑ
ฑฑบ          ณcNomTmp .- Nombre del Archivo temporal                     บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAFIN/FISA815                                            บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ImpPDF(cXmlNom, cPdfNom, cNomTmp)
	Local cCaminhoXML	:= ""
	Local cPath 		:= Replace( cDir, "\\", "\" )
	Local oXML			:= NIL
	Local cAviso		:= ""
	Local cErro		:= ""
	Local oPrinter
	Local nX 			:= 0
	Local lRet 		:= .F.
	Local aItens		:= {}
	Local cArq			:= ""
	Local cFileAux	:= ""
	Local cError		:= ""
	Local cDetalle	:= ""
	Local cRutaSmr 	:= &(SuperGetmv( "MV_CFDSMAR" , .F. , "GetClientDir()" ))

	PRIVATE cBuffer	:= ""
	PRIVATE oFont		:= NIL
	PRIVATE oFont1	:= NIL
	PRIVATE oFont2	:= NIL
	PRIVATE oFont3	:= NIL
	PRIVATE oFont4	:= NIL
	PRIVATE oFont5	:= NIL
	PRIVATE oFont6	:= NIL
	PRIVATE oFont7	:= NIL
	PRIVATE cCadenaOr	:= "||"

	cCaminhoXML := Replace(cDir + cXmlNom, "\\", "\")

	IF ISSRVUNIX()
		cCaminhoXML := Replace( cCaminhoXML, "\", "/" )
		cCaminho := Replace( cDir, "\", "/" )
		cPath := Replace( cPath, "\", "/" )
	EndIf

	oPrinter := FWMSPrinter():New(cPdfNom, 6, .F., cRutaSmr, .T., , , , , .F.)

	oFont1 := TFont():New('Courier new', ,40,.T., .T.)
	oFont := TFont():New( "ARIAL", , 07, .T., .F.)
	oFont2 := TFont():New( "ARIAL", , 05, .T., .F.)
	oFont3 := TFont():New( "ARIAL", , 12, .T., .T.)
	oFont4 := TFont():New( "ARIAL", , 07, .T., .T.)
	oFont5 := TFont():New( "ARIAL", , 05, .T., .T.)
	oFont6 := TFont():New( "ARIAL", , 07, .T., .F.)
	oFont7 := TFont():New( "ARIAL", , 05, .T., .F.)
	oFont8 := TFont():New("Arial",,15,.T., .T.)
	If FILE(cCaminhoXML) //+ cfile/*/ + cFile + ".XML"/*/
		oXML := XmlParserFile(cCaminhoXML, "", @cError, @cDetalle )
	EndIf

	If oXML == NIL
		Return ""
	EndIf
	
	oXml:_CFDI_COMPROBANTE:_CFDI_RECEPTOR:_NOMBRE:TEXT := Replace(oXml:_CFDI_COMPROBANTE:_CFDI_RECEPTOR:_NOMBRE:TEXT, '&#38;','&')
	oXml:_CFDI_COMPROBANTE:_CFDI_RECEPTOR:_NOMBRE:TEXT := Replace(oXml:_CFDI_COMPROBANTE:_CFDI_RECEPTOR:_NOMBRE:TEXT, '&#39;', "'")
	oXml:_CFDI_COMPROBANTE:_CFDI_RECEPTOR:_NOMBRE:TEXT := Replace(oXml:_CFDI_COMPROBANTE:_CFDI_RECEPTOR:_NOMBRE:TEXT, '&#34;', '"')
	oXml:_CFDI_COMPROBANTE:_CFDI_RECEPTOR:_NOMBRE:TEXT := Replace(oXml:_CFDI_COMPROBANTE:_CFDI_RECEPTOR:_NOMBRE:TEXT, '&#60;', '<')
	oXml:_CFDI_COMPROBANTE:_CFDI_RECEPTOR:_NOMBRE:TEXT := Replace(oXml:_CFDI_COMPROBANTE:_CFDI_RECEPTOR:_NOMBRE:TEXT, '&#62;', '>')

	oPrinter:setDevice(IMP_PDF)
	oPrinter:cPathPDF := cPath

	oPrinter:StartPage()
	ImprRecNom(oPrinter, oXml, cNomTmp)
	oPrinter:EndPage()

	oPrinter:SetViewPDF(.F.) 
	oPrinter:Print()
	FreeObj(oPrinter)
	oPrinter := Nil
	If File(cRutaSmr + replace(cXmlNom, ".xml", ".rel"))
		Ferase(cRutaSmr + replace(cXmlNom, ".xml", ".rel"))
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณImprRecNom  บAutor  ณLuis Samaniego   บ Data ณ  17/10/17   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImpresion de encabezados.                                  บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณImprRecNom(oPrinter,oXml,cNomTmp)                          บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณoPrinter .- Objeto del informe.                            บฑฑ
ฑฑบ          ณoXML     .- Archivo XML.                                   บฑฑ
ฑฑบ          ณcNomTmp  .- Nombre del Archivo XML.                        บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAFIN/FISA815                                            บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ImprRecNom(oPrinter,oXml,cNomTmp)
	Private li := 0
	Private cPict1 :=	"@E 999,999,999.99"
	Private cPict2 :=	"@E 99,999,999.99"
	Private cPict3 :=	"@E 999,999.99"
	Private nEsp1 := 10
	Private nEsp2 := 10
	Private nEsp3 := 15
	Private nEsp4 := 25
	Private nEspLi1 := 5
	Private nEspLi3 := 15
	Private nEspLi2 := 10

	ImpEnc(oPrinter,oXml)
	fLanca(oPrinter,oXML)
	fRodape(oPrinter,oXML,cNomTmp)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณImpEnc      บAutor  ณLuis Samaniego   บ Data ณ  17/10/17   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImpresion de encabezados.                                  บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณImpEnc(oPrinter,oXML)                                      บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณoPrinter .- Objeto del informe.                            บฑฑ
ฑฑบ          ณoXML     .- Archivo XML.                                   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณNil                                                        บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAFIN/FISA815                                            บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ImpEnc(oPrinter,oXml)
	Local cFileLogo := ""   
	
	oPrinter:Line(5, 5, 790, 5, , "-2") //Linea lateral izquierda
	oPrinter:Line(5, 585, 790, 585, , "-4") //Linea lateral derecha
	oPrinter:Line(5, 5, 5, 585, , "-4")//Linea horizontal de marco

	LI += 40
	oPrinter:Say(LI, 195, OemToAnsi(STR0025), oFont8) //Recibo Electr๓nico de Pago
	
	LI -= 20 
	fCarLogo(@cFileLogo)
	If File(cFileLogo)
		oPrinter:SayBitmap(LI, 15, cFileLogo, 50, 50)
	Endif	
	
	LI += 30
	oPrinter:Say(LI, 410, OemToAnsi(STR0026), oFont3) //Recibo no.:
	oPrinter:Say(LI, 520, oXml:_CFDI_COMPROBANTE:_FOLIO:TEXT, oFont3)
	
	LI += 12
	oPrinter:Say(LI, 410, OemToAnsi(STR0076), oFont3) //Tipo de Comprobante
	oPrinter:Say(LI, 520, OemToAnsi(STR0051), oFont3) //"Pago "
	LI += 20
	oPrinter:Say(LI, 255, OemToAnsi(STR0077), oFont3) //Lugar, Fecha y hora de emisi๓n
	oPrinter:Say(LI, 410, cLugarEmi + " " + oXml:_CFDI_COMPROBANTE:_FECHA:TEXT, oFont3)
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfLanca      บAutor  ณLuis Samaniego   บ Data ณ  17/10/17   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImpresion de los lanzamientos.                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณfLanca(oPrinter,oXML)                                      บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณoPrinter .- Objeto del informe.                            บฑฑ
ฑฑบ          ณoXML     .- Archivo XML.                                   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณNil                                                        บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAFIN/FISA815                                            บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fLanca(oPrinter,oXML)
	Local nI := 0
	Local nJ := 0
	Local cFormPag		:= ""
	Local lParcialidad	:= .F.
	Local lTipoCambio	:= .F.
	Local cCondPago		:= ""

	LI += nEspLi1
	oPrinter:Line(LI, 5, LI, 585, , "-4")

	LI += nEspli3
	oPrinter:Line(LI, 5, LI, 585, , "-4")
	oPrinter:Say(LI -= 5, 10, OemToAnsi(STR0028), oFont3)//Datos de identificaci๓n del emisor

	LI += 15
	oPrinter:Say(LI, 10, OemToAnsi(STR0029), oFont4) //Nombre o razon social
	oPrinter:Say(LI, 120, oXml:_CFDI_COMPROBANTE:_CFDI_EMISOR:_NOMBRE:TEXT, oFont)
	
	oPrinter:Say(LI, 350, OemToAnsi(STR0030), oFont4)//RFC emisor
	oPrinter:Say(LI, 450, oXml:_CFDI_COMPROBANTE:_CFDI_EMISOR:_RFC:TEXT, oFont)
			
	LI += 15
	oPrinter:Say(LI, 10, OemToAnsi(STR0031), oFont4) //Regimen fiscal
	oPrinter:Say(LI, 120, oXml:_CFDI_COMPROBANTE:_CFDI_EMISOR:_REGIMENFISCAL:TEXT, oFont)

	LI += nEspLi1
	oPrinter:Line(LI, 5, LI, 585, , "-4")
	
	LI += nEspli3
	oPrinter:Line(LI, 5, LI, 585, , "-4")
	oPrinter:Say(LI -= 5, 10, OemToAnsi(STR0032) ,oFont3)//Datos de identificacion del receptor
	
	LI += 15
	oPrinter:Say(LI, 10, OemToAnsi(STR0029), oFont4)//Nombre o razon social
	oPrinter:SAY(LI, 120, oXml:_CFDI_COMPROBANTE:_CFDI_RECEPTOR:_NOMBRE:TEXT, oFont)
	
	oPrinter:Say(LI, 350, OemToAnsi(STR0033), oFont4)//RFC receptor
	oPrinter:SAY(LI, 450, oXml:_CFDI_COMPROBANTE:_CFDI_RECEPTOR:_RFC:TEXT, oFont)
		
	LI += 15
	oPrinter:Say(LI, 10, OemToAnsi(STR0034), oFont4)//Uso CFDI
	oPrinter:SAY(LI, 120, oXml:_CFDI_COMPROBANTE:_CFDI_RECEPTOR:_USOCFDI:TEXT, oFont)
	
	If ObtUidXML(oXml, "ResidenciaFiscal")	
		oPrinter:Say(LI, 350, OemToAnsi(STR0035), oFont4) //Residencia fiscal
		oPrinter:Say(LI, 450, oXml:_CFDI_COMPROBANTE:_CFDI_RECEPTOR:_RESIDENCIAFISCAL:TEXT, oFont)
		
		LI += 15
		oPrinter:Say(LI, 10, OemToAnsi(STR0036), oFont4) //CURP
		oPrinter:Say(LI, 120, oXml:_CFDI_COMPROBANTE:_CFDI_RECEPTOR:_NUMREGIDTRIB:TEXT, oFont)
	EndIf
	
	LI += nEspLi1
	oPrinter:Line(LI, 5, LI, 585, , "-4")

	LI += nEspli3
	oPrinter:Line(LI, 5, LI, 585, , "-4")
	oPrinter:Say(LI -= 5, 10, OemToAnsi(STR0037), oFont3)//Conceptos

	LI += 15
	oPrinter:Say(LI, 10, OemToAnsi(STR0038), oFont4)//Clave prod. servicio
	oPrinter:Say(LI, 110, oXml:_CFDI_COMPROBANTE:_CFDI_CONCEPTOS:_CFDI_CONCEPTO:_CLAVEPRODSERV:TEXT, oFont)

	oPrinter:Say(LI, 201, OemToAnsi(STR0039), oFont4)//Cant.
	oPrinter:Say(Li, 301, oXml:_CFDI_COMPROBANTE:_CFDI_CONCEPTOS:_CFDI_CONCEPTO:_CANTIDAD:TEXT, oFont)
	
	oPrinter:Say(LI, 392, OemToAnsi(STR0040), oFont4)//Clave unidad
	oPrinter:Say(Li, 492, oXml:_CFDI_COMPROBANTE:_CFDI_CONCEPTOS:_CFDI_CONCEPTO:_CLAVEUNIDAD:TEXT, oFont)
	
	LI += 15
	oPrinter:Say(LI, 10, OemToAnsi(STR0041), oFont4)//Descripcion
	oPrinter:Say(Li, 110, oXml:_CFDI_COMPROBANTE:_CFDI_CONCEPTOS:_CFDI_CONCEPTO:_DESCRIPCION:TEXT, oFont)
	
	oPrinter:Say(LI, 201, OemToAnsi(STR0042),oFont4)//Valor unitario
	oPrinter:Say(Li, 301, oXml:_CFDI_COMPROBANTE:_CFDI_CONCEPTOS:_CFDI_CONCEPTO:_VALORUNITARIO:TEXT, oFont)
	
	oPrinter:Say(LI, 392, OemToAnsi(STR0043), oFont4)//Importe
	oPrinter:Say(Li, 492, oXml:_CFDI_COMPROBANTE:_CFDI_CONCEPTOS:_CFDI_CONCEPTO:_IMPORTE:TEXT, oFont)

	//Valida que exista el nodo de complemento de recepcion de pagos
	LI += nEspLi1
	oPrinter:Line(LI, 5, LI, 585, , "-4")
	If ObtUidXML(oXml, "pago10:Pagos")
		LI += nEspli3
		oPrinter:Line(LI, 5, LI, 585, , "-4")
		oPrinter:Say(LI -= 5, 10, OemToAnsi(STR0044), oFont3)//Pagos
		
		//Si son multiples pagos, lo toma como un arreglo.
		If ValType(oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO) == "A"		
			For nI := 1 To Len(oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO)
				cCondPago := oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI]:_FORMADEPAGOP:TEXT
				cFormPag := DecodeUTF8(RTrim(ObtColSAT("S005", cCondPago, 1, 2, 3, 40)))
				
				LI += 15
				newPage(oPrinter)
				oPrinter:Say(LI, 10, OemToAnsi(STR0051) + AllTrim(Str(nI)), oFont4) //Pago 1
				
				LI += 15
				newPage(oPrinter)
				oPrinter:Say(LI, 15, OemToAnsi(STR0052), oFont4) //Numero operacion
				oPrinter:SAY(Li, 110, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI]:_NUMOPERACION:TEXT, oFont)
	
				oPrinter:Say(LI, 201, OemToAnsi(STR0053), oFont4) //Fecha
				oPrinter:Say(Li, 301, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI]:_FECHAPAGO:TEXT, oFont)
	
				oPrinter:Say(LI, 392, OemToAnsi(STR0054), oFont4) //Forma de pago
				oPrinter:Say(Li, 482, cFormPag,oFont)
				
				LI += 15
				newPage(oPrinter)
				oPrinter:Say(LI, 15, OemToAnsi(STR0055), oFont4) //Moneda
				oPrinter:Say(Li, 110, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI]:_MONEDAP:TEXT, oFont)
				
				If ObtUidXML(oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI],"TipoCambioP")
					oPrinter:Say(LI, 201, OemToAnsi(STR0056), oFont4) //Tipo de cambio
					oPrinter:Say(Li, 301, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI]:_TIPOCAMBIOP:TEXT, oFont)
					lTipoCambio := .T.
				EndIf
				
				oPrinter:Say(LI, Iif(lTipoCambio, 392, 201), OemToAnsi(STR0057), oFont4) //Monto
				oPrinter:Say(Li, Iif(lTipoCambio, 492, 301), oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI]:_MONTO:TEXT, oFont)
				lTipoCambio := .F.
				
				//Si son multiples documentos relacionados, lo toma como un arreglo.
				If ValType(oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI]:_PAGO10_DOCTORELACIONADO) == "A"
					//Impresion documentos relacionados por pago
					For nJ := 1 To Len(oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI]:_PAGO10_DOCTORELACIONADO)
						LI += 10
						newPage(oPrinter)
						oPrinter:Line(LI, 5, LI, 585, , "-4")
					
						LI += 10
						newPage(oPrinter)
						oPrinter:Say(LI ,10, OemToAnsi(STR0058) + AllTrim(Str(nJ)), oFont4) //Documento relacionado
						
						LI += 15
						newPage(oPrinter)
						oPrinter:Say(LI, 15, OemToAnsi(STR0059), oFont4) //Id Documento
						oPrinter:SAY(Li, 70, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI]:_PAGO10_DOCTORELACIONADO[nJ]:_IDDOCUMENTO:TEXT, oFont)
		
						oPrinter:Say(LI, 250, OemToAnsi(STR0060), oFont4) //Folio
						oPrinter:SAY(Li, 301, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI]:_PAGO10_DOCTORELACIONADO[nJ]:_FOLIO:TEXT, oFont)
						
						oPrinter:Say(LI, 392, OemToAnsi(STR0061), oFont4) //Serie
						oPrinter:SAY(Li, 492, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI]:_PAGO10_DOCTORELACIONADO[nJ]:_SERIE:TEXT, oFont)
						
						LI += 15
						newPage(oPrinter)
						oPrinter:Say(LI, 15, OemToAnsi(STR0062), oFont4) //Metodo pago
						oPrinter:SAY(Li, 70, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI]:_PAGO10_DOCTORELACIONADO[nJ]:_METODODEPAGODR:TEXT, oFont)
						
						If ObtUidXML(oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI]:_PAGO10_DOCTORELACIONADO[nJ], "NumParcialidad")
							oPrinter:Say(LI, 120, OemToAnsi(STR0063), oFont4) //Parcialidad
							oPrinter:SAY(Li, 200, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI]:_PAGO10_DOCTORELACIONADO[nJ]:_NUMPARCIALIDAD:TEXT, oFont)
							lParcialidad := .T.
						EndIf
						
						oPrinter:Say(LI, Iif(lParcialidad, 300, 120), OemToAnsi(STR0055), oFont4) //Serie
						oPrinter:SAY(Li, Iif(lParcialidad, 350, 200), oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI]:_PAGO10_DOCTORELACIONADO[nJ]:_MONEDADR:TEXT, oFont)
						
						If ObtUidXML(oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI]:_PAGO10_DOCTORELACIONADO[nJ], "TipoCambioDR")
							oPrinter:Say(LI, Iif(lParcialidad, 400, 300), OemToAnsi(STR0056), oFont4) //Tipo de Cambio
							oPrinter:SAY(Li, Iif(lParcialidad, 450, 350), oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI]:_PAGO10_DOCTORELACIONADO[nJ]:_TIPOCAMBIODR:TEXT, oFont)
						EndIf
						lParcialidad := .F.
						
						LI += 15
						newPage(oPrinter)
						oPrinter:Say(LI, 15, OemToAnsi(STR0064), oFont4) //Saldo
						oPrinter:SAY(Li, 110, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI]:_PAGO10_DOCTORELACIONADO[nJ]:_IMPSALDOANT:TEXT, oFont)
						
						oPrinter:Say(LI, 201, OemToAnsi(STR0065), oFont4) //Importe pagado
						oPrinter:SAY(Li, 301, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI]:_PAGO10_DOCTORELACIONADO[nJ]:_IMPPAGADO:TEXT, oFont)
						
						oPrinter:Say(LI, 392, OemToAnsi(STR0066), oFont4) //Saldo insoluto
						oPrinter:SAY(Li, 492, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI]:_PAGO10_DOCTORELACIONADO[nJ]:_IMPSALDOINSOLUTO:TEXT, oFont)
					Next nJ
				Else
					LI += 10
					newPage(oPrinter)
					oPrinter:Line(LI, 5, LI, 585, , "-4")
				
					LI += 10
					newPage(oPrinter)
					oPrinter:Say(LI ,10, OemToAnsi(STR0058) + "1", oFont4) //Documento relacionado
					
					LI += 15
					newPage(oPrinter)
					oPrinter:Say(LI, 15, OemToAnsi(STR0059), oFont4) //Id Documento
					oPrinter:SAY(Li, 70, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI]:_PAGO10_DOCTORELACIONADO:_IDDOCUMENTO:TEXT, oFont)
	
					oPrinter:Say(LI, 250, OemToAnsi(STR0060), oFont4) //Folio
					oPrinter:SAY(Li, 301, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI]:_PAGO10_DOCTORELACIONADO:_FOLIO:TEXT, oFont)
					
					oPrinter:Say(LI, 392, OemToAnsi(STR0061), oFont4) //Serie
					oPrinter:SAY(Li, 492, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI]:_PAGO10_DOCTORELACIONADO:_SERIE:TEXT, oFont)
					
					LI += 15
					newPage(oPrinter)
					oPrinter:Say(LI, 15, OemToAnsi(STR0062), oFont4) //Metodo pago
					oPrinter:SAY(Li, 70, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI]:_PAGO10_DOCTORELACIONADO:_METODODEPAGODR:TEXT, oFont)
					
					If ObtUidXML(oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI]:_PAGO10_DOCTORELACIONADO, "NumParcialidad")
						oPrinter:Say(LI, 120, OemToAnsi(STR0063), oFont4) //Parcialidad
						oPrinter:SAY(Li, 200, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI]:_PAGO10_DOCTORELACIONADO:_NUMPARCIALIDAD:TEXT, oFont)
						lParcialidad := .T.
					EndIf
					
					oPrinter:Say(LI, Iif(lParcialidad, 300, 120), OemToAnsi(STR0055), oFont4) //Serie
					oPrinter:SAY(Li, Iif(lParcialidad, 350, 200), oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI]:_PAGO10_DOCTORELACIONADO:_MONEDADR:TEXT, oFont)
					
					If ObtUidXML(oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI]:_PAGO10_DOCTORELACIONADO, "TipoCambioDR")
						oPrinter:Say(LI, Iif(lParcialidad, 400, 300), OemToAnsi(STR0056), oFont4) //Tipo de Cambio
						oPrinter:SAY(Li, Iif(lParcialidad, 450, 350), oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI]:_PAGO10_DOCTORELACIONADO:_TIPOCAMBIODR:TEXT, oFont)
					EndIf
					
					LI += 15
					newPage(oPrinter)
					oPrinter:Say(LI, 15, OemToAnsi(STR0064), oFont4) //Saldo
					oPrinter:SAY(Li, 110, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI]:_PAGO10_DOCTORELACIONADO:_IMPSALDOANT:TEXT, oFont)
					
					oPrinter:Say(LI, 201, OemToAnsi(STR0065), oFont4) //Importe pagado
					oPrinter:SAY(Li, 301, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI]:_PAGO10_DOCTORELACIONADO:_IMPPAGADO:TEXT, oFont)
					
					oPrinter:Say(LI, 392, OemToAnsi(STR0066), oFont4) //Saldo insoluto
					oPrinter:SAY(Li, 492, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO[nI]:_PAGO10_DOCTORELACIONADO:_IMPSALDOINSOLUTO:TEXT, oFont)
				EndIf
				
				If nI < Len(oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO)
					LI += 5
					newPage(oPrinter)
					oPrinter:Line(LI,5,LI,585,,"-4")
					LI += 1
					newPage(oPrinter)
					oPrinter:Line(LI,5,LI,585,,"-4")
				EndIf
			Next nI
		Else
			cCondPago := oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO:_FORMADEPAGOP:TEXT
			cFormPag := DecodeUTF8(RTrim(ObtColSAT("S005", cCondPago, 1, 2, 3, 40)))
			
			LI += 15
			newPage(oPrinter)
			oPrinter:Say(LI, 10, OemToAnsi(STR0051) + "1", oFont4) //Pago "n"
			
			LI += 15
			newPage(oPrinter)
			oPrinter:Say(LI, 15, OemToAnsi(STR0052), oFont4) //Numero operacion
			oPrinter:SAY(Li, 110, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO:_NUMOPERACION:TEXT, oFont)

			oPrinter:Say(LI, 201, OemToAnsi(STR0053), oFont4) //Fecha
			oPrinter:Say(Li, 301, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO:_FECHAPAGO:TEXT, oFont)

			oPrinter:Say(LI, 392, OemToAnsi(STR0054), oFont4) //Forma de pago
			oPrinter:Say(Li, 482, cFormPag,oFont)
			
			LI += 15
			newPage(oPrinter)
			oPrinter:Say(LI, 15, OemToAnsi(STR0055), oFont4) //Moneda
			oPrinter:Say(Li, 110, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO:_MONEDAP:TEXT, oFont)
			
			If ObtUidXML(oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO,"TipoCambioP")
				oPrinter:Say(LI, 201, OemToAnsi(STR0056), oFont4) //Tipo de cambio
				oPrinter:Say(Li, 301, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO:_TIPOCAMBIOP:TEXT, oFont)
				lTipoCambio := .T.
			EndIf
			
			oPrinter:Say(LI, Iif(lTipoCambio, 392, 201), OemToAnsi(STR0057), oFont4) //Monto
			oPrinter:Say(Li, Iif(lTipoCambio, 492, 301), oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO:_MONTO:TEXT, oFont)
			lTipoCambio := .F.
			
			If ValType(oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO:_PAGO10_DOCTORELACIONADO) == "A"
				//Impresion documentos relacionados por pago
				For nJ := 1 To Len(oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO:_PAGO10_DOCTORELACIONADO)
					LI += 10
					newPage(oPrinter)
					oPrinter:Line(LI, 5, LI, 585, , "-4")
				
					LI += 10
					newPage(oPrinter)
					oPrinter:Say(LI ,10, OemToAnsi(STR0058) + AllTrim(Str(nJ)), oFont4) //Documento relacionado
					
					LI += 15
					newPage(oPrinter)
					oPrinter:Say(LI, 15, OemToAnsi(STR0059), oFont4) //Id Documento
					oPrinter:SAY(Li, 70, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO:_PAGO10_DOCTORELACIONADO[nJ]:_IDDOCUMENTO:TEXT, oFont)
	
					oPrinter:Say(LI, 250, OemToAnsi(STR0060), oFont4) //Folio
					oPrinter:SAY(Li, 301, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO:_PAGO10_DOCTORELACIONADO[nJ]:_FOLIO:TEXT, oFont)
					
					oPrinter:Say(LI, 392, OemToAnsi(STR0061), oFont4) //Serie
					oPrinter:SAY(Li, 492, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO:_PAGO10_DOCTORELACIONADO[nJ]:_SERIE:TEXT, oFont)
					
					LI += 15
					newPage(oPrinter)
					oPrinter:Say(LI, 15, OemToAnsi(STR0062), oFont4) //Metodo pago
					oPrinter:SAY(Li, 70, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO:_PAGO10_DOCTORELACIONADO[nJ]:_METODODEPAGODR:TEXT, oFont)
					
					If ObtUidXML(oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO:_PAGO10_DOCTORELACIONADO[nJ], "NumParcialidad")
						oPrinter:Say(LI, 120, OemToAnsi(STR0063), oFont4) //Parcialidad
						oPrinter:SAY(Li, 200, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO:_PAGO10_DOCTORELACIONADO[nJ]:_NUMPARCIALIDAD:TEXT, oFont)
						lParcialidad := .T.
					EndIf
					
					oPrinter:Say(LI, Iif(lParcialidad, 300, 120), OemToAnsi(STR0055), oFont4) //Serie
					oPrinter:SAY(Li, Iif(lParcialidad, 350, 200), oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO:_PAGO10_DOCTORELACIONADO[nJ]:_MONEDADR:TEXT, oFont)
					
					If ObtUidXML(oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO:_PAGO10_DOCTORELACIONADO[nJ], "TipoCambioDR")
						oPrinter:Say(LI, Iif(lParcialidad, 400, 300), OemToAnsi(STR0056), oFont4) //Tipo de Cambio
						oPrinter:SAY(Li, Iif(lParcialidad, 450, 350), oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO:_PAGO10_DOCTORELACIONADO[nJ]:_TIPOCAMBIODR:TEXT, oFont)
					EndIf
					lParcialidad := .F.
					
					LI += 15
					newPage(oPrinter)
					oPrinter:Say(LI, 15, OemToAnsi(STR0064), oFont4) //Saldo
					oPrinter:SAY(Li, 110, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO:_PAGO10_DOCTORELACIONADO[nJ]:_IMPSALDOANT:TEXT, oFont)
					
					oPrinter:Say(LI, 201, OemToAnsi(STR0065), oFont4) //Importe pagado
					oPrinter:SAY(Li, 301, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO:_PAGO10_DOCTORELACIONADO[nJ]:_IMPPAGADO:TEXT, oFont)
					
					oPrinter:Say(LI, 392, OemToAnsi(STR0066), oFont4) //Saldo insoluto
					oPrinter:SAY(Li, 492, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO:_PAGO10_DOCTORELACIONADO[nJ]:_IMPSALDOINSOLUTO:TEXT, oFont)
				Next nJ
			Else
				LI += 10
				newPage(oPrinter)
				oPrinter:Line(LI, 5, LI, 585, , "-4")
			
				LI += 10
				newPage(oPrinter)
				oPrinter:Say(LI ,10, OemToAnsi(STR0058) + "1", oFont4) //Documento relacionado
				
				LI += 15
				newPage(oPrinter)
				oPrinter:Say(LI, 15, OemToAnsi(STR0059), oFont4) //Id Documento
				oPrinter:SAY(Li, 70, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO:_PAGO10_DOCTORELACIONADO:_IDDOCUMENTO:TEXT, oFont)

				oPrinter:Say(LI, 250, OemToAnsi(STR0060), oFont4) //Folio
				oPrinter:SAY(Li, 301, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO:_PAGO10_DOCTORELACIONADO:_FOLIO:TEXT, oFont)
				
				oPrinter:Say(LI, 392, OemToAnsi(STR0061), oFont4) //Serie
				oPrinter:SAY(Li, 492, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO:_PAGO10_DOCTORELACIONADO:_SERIE:TEXT, oFont)
				
				LI += 15
				newPage(oPrinter)
				oPrinter:Say(LI, 15, OemToAnsi(STR0062), oFont4) //Metodo pago
				oPrinter:SAY(Li, 70, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO:_PAGO10_DOCTORELACIONADO:_METODODEPAGODR:TEXT, oFont)
				
				If ObtUidXML(oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO:_PAGO10_DOCTORELACIONADO, "NumParcialidad")
					oPrinter:Say(LI, 120, OemToAnsi(STR0063), oFont4) //Parcialidad
					oPrinter:SAY(Li, 200, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO:_PAGO10_DOCTORELACIONADO:_NUMPARCIALIDAD:TEXT, oFont)
					lParcialidad := .T.
				EndIf
				
				oPrinter:Say(LI, Iif(lParcialidad, 300, 120), OemToAnsi(STR0055), oFont4) //Serie
				oPrinter:SAY(Li, Iif(lParcialidad, 350, 200), oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO:_PAGO10_DOCTORELACIONADO:_MONEDADR:TEXT, oFont)
				
				If ObtUidXML(oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO:_PAGO10_DOCTORELACIONADO, "TipoCambioDR")
					oPrinter:Say(LI, Iif(lParcialidad, 400, 300), OemToAnsi(STR0056), oFont4) //Tipo de Cambio
					oPrinter:SAY(Li, Iif(lParcialidad, 450, 350), oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO:_PAGO10_DOCTORELACIONADO:_TIPOCAMBIODR:TEXT, oFont)
				EndIf
				
				LI += 15
				newPage(oPrinter)
				oPrinter:Say(LI, 15, OemToAnsi(STR0064), oFont4) //Saldo
				oPrinter:SAY(Li, 110, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO:_PAGO10_DOCTORELACIONADO:_IMPSALDOANT:TEXT, oFont)
				
				oPrinter:Say(LI, 201, OemToAnsi(STR0065), oFont4) //Importe pagado
				oPrinter:SAY(Li, 301, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO:_PAGO10_DOCTORELACIONADO:_IMPPAGADO:TEXT, oFont)
				
				oPrinter:Say(LI, 392, OemToAnsi(STR0066), oFont4) //Saldo insoluto
				oPrinter:SAY(Li, 492, oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_PAGO10_PAGOS:_PAGO10_PAGO:_PAGO10_DOCTORELACIONADO:_IMPSALDOINSOLUTO:TEXT, oFont)
			EndIf
		EndIf
	EndIf
	
	LI += nEspLi1
	newPage(oPrinter)
	oPrinter:Line(LI, 5, LI, 585, , "-4")
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfRodape     บAutor  ณLuis Samaniego   บ Data ณ  17/10/17   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPie de pagina del recibo.                                  บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณfRodape(oPrinter,oXML,cNomTmp)                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณoPrinter .- Objeto del informe.                            บฑฑ
ฑฑบ          ณoXML     .- Archivo XML.                                   บฑฑ
ฑฑบ          ณcNomTmp  .- Nombre del archivo temporal.                   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณNil                                                        บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAFIN/FISA815                                            บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fRodape(oPrinter,oXML,cNomTmp)

	Local nI			 	:= 0
	Local nX				:= 0
	Local cCadAux		  	:= ""
	Local nLiaux			:= 0
	Local nLiAuxIzq 		:= 0
	
	Private cCadOriSAT := fCadComSAT(oXML)//Cadena original del complemento del certificado digital del SAT

	LI += nEspLi1
	newPage(oPrinter)
	oPrinter:Line(LI,5,LI,585,,"-4")

	newPage(oPrinter)

	oPrinter:Line(LI,5,LI,585,,"-4")
	LI += nEspLi2
	newPage(oPrinter)

	aBlock := LoadBlock(oXML)
	aBlock[1][1] := cCadOriSAT
	If aBlock[4][2] > 815 - LI
		newPage(oPrinter, .T.)
	EndIf
	nLiaux	:= LI

	oPrinter:SAY(LI, 130, OemToAnsi(STR0067), oFont5) //Sello digital del emisor
	oPrinter:SAY(LI, 470, OemToAnsi(STR0068), oFont5) //Fecha de certificaci๓n
	nLiaux	:= LI
	LI += nEsp2

	If ObtUidXML(oXML,"SELLOCFD")
		nX := 1
		nLiAuxIzq := Li
		For nI := 1 To aBlock[2][2]
			cCadAux := SubStr(aBlock[2][1],nX,100)
			nX += 100
			oPrinter:SAY(LI, 130, cCadAux, oFont7)
			Li += nEsp1
		Next nI
		
		If !Empty(aBlock[5][1])
			nX := 1
			For nI := 1 To aBlock[5][2]//2
				cCadAux:= SubStr(aBlock[5][1],nX,100)
				nX += 100
				oPrinter:SAY(nLiAuxIzq,470 ,cCadAux,oFont7)
				nLiAuxIzq += nEsp1
			Next nI
		EndIf
	Else
		Li += nEsp2
	EndIf

	oPrinter:SAY(LI, 130, OemToAnsi(STR0069), oFont5) //Sello digital del SAT
	oPrinter:SAY(LI, 470, OemToAnsi(STR0070), oFont5) //N๚mero fiscal
	LI += nEsp2

	If	ObtUidXML(oXML,"SELLOSAT")
		nX := 1
		nLiAuxIzq := Li
		For nI := 1 To aBlock[3][2]
			cCadAux:= SubStr(aBlock[3][1],nX,100)
			nX += 100
			oPrinter:SAY(LI, 130, cCadAux, oFont7)
			Li += nEsp1
		Next nI
		
		If lQrCode
			oPrinter:QRCode(nLiaux + 110,10,aBlock[4][1], 50)
		Else
			oPrinter:QRCode(10, nLiaux + 110,aBlock[4][1], 50)
		EndIf
		
		If !Empty(aBlock[6][1])
			nX := 1
			For nI := 1 To aBlock[6][2]//2
				cCadAux:= SubStr(aBlock[6][1],nX,100)
				nX += 100
				oPrinter:SAY(nLiAuxIzq, 470, cCadAux, oFont7)
				nLiAuxIzq += nEsp1
			Next nI
		EndIf
	Else
		Li += nEsp1
	EndIF

	oPrinter:SAY(LI, 130, OemToAnsi(STR0075), oFont5) //Cadena Original del complemento de certificaci๓n digital del SAT
	oPrinter:SAY(LI, 470, OemToAnsi(STR0072), oFont5) //N๚m. Certificado SAT
	LI += nEsp2

	If ObtUidXML(oXML,"tfd:TimbreFiscalDigital")
		nX := 1
		nLiAuxIzq := Li
		For nI := 1 To aBlock[1][2]
			cCadAux := Substr(aBlock[1][1],nX,100)
			nX += 100
			oPrinter:SAY(LI, 130,cCadAux, oFont7)
			Li += nEsp1
		Next nI
		
		If !Empty(aBlock[7][1])
			nX := 1
			For nI := 1 To aBlock[7][2]//2
				cCadAux := SubStr(aBlock[7][1], nX, 100)
				nX += 100
				oPrinter:SAY(nLiAuxIzq, 470, cCadAux, oFont7)
				nLiAuxIzq += nEsp1
			Next nI
		EndIf
	Else
		Li += nEsp2
	EndIf

	lI += 10
	oPrinter:SAY(lI, 130, OemToAnsi(STR0073), oFont5) //Este documento es una representaci๓n impresa de un CFDI
	oPrinter:Line(790, 5, 790, 585, , "-4")
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLoadBlock   บAutor  ณLuis Samaniego   บ Data ณ  17/10/17   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime sello en informe.                                  บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณLoadBlock(oXML)                                            บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณoXML  .- Archivo XML.                                      บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณaBlock                                                     บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAFIN/FISA815                                            บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function LoadBlock(oXML)
	Local aBlock	:= {{{}, {}}, {{}, {}}, {{}, {}}, {{}, {}}, {{}, {}}, {{}, {}},{{}, {}}}
	Local nLineas	:= 0
	Local cCadena	:= ""
	Local nX		:= 0
	Local nI		:= 0
	Local nTmp		:= 0
	Local nLiAux	:= 0
	Local nTtlAux	:= 0
	Local cCertSAT	:= ""

	nLineas += oFont5:NHEIGHT
	nLineas += nEsp2
	If !Empty(cCadOriSAT)
		nX := 1
		nTmp := (len(cCadOriSAT)/100)	+ 2

		For nI := 1 to nTmp
			cCadAux:= Substr(cCadOriSAT,nX,100)
			nX += 100
			nLineas += oFont7:NHEIGHT
			nLineas += nEsp2
		Next nI
		
		aBlock[1][1] := cCadOriSAT
		aBlock[1][2] := nTmp
	Else
		nLineas += nEsp2
	EndIf

	nLiAux += oFont5:NHEIGHT
	nLiAux += nEsp2
	If ObtUidXML(oXML,"SELLOCFD")
		cCadena := oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_TFD_TIMBREFISCALDIGITAL:_SELLOCFD:TEXT
		nX := 1
		nTmp := (len(cCadena)/100) + 1
		For nI := 1 to nTmp
			cCadAux := Substr(cCadena,nX,100)
			nX+=100
			nLiAux	+= oFont7:NHEIGHT
			nLiAux += nEsp1
		Next nI
		
		aBlock[2][1] := cCadena
		aBlock[2][2] := nTmp
	Else
		nLiAux += nEsp2
	EndIf

	nLiAux += oFont5:NHEIGHT
	nLiAux += nEsp2

	If ObtUidXML(oXML,"SELLOSAT")
		cCertSAT := "?re=" + oXml:_CFDI_COMPROBANTE:_CFDI_EMISOR:_RFC:TEXT
		cCertSAT += "&rr=" + oXml:_CFDI_COMPROBANTE:_CFDI_RECEPTOR:_RFC:TEXT
				
		cCertSAT += "&tt=" + AllTrim(Str(nTtlAux))
		cCertSAT += "&id=" + oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_TFD_TIMBREFISCALDIGITAL:_UUID:TEXT

		aBlock[4][1] := cCertSAT
		cCadena := oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_TFD_TIMBREFISCALDIGITAL:_SELLOSAT:TEXT
		nX := 1
		nTmp := (len(cCadena) / 100) + 1

		For nI := 1 to  nTmp
			cCadAux := Substr(cCadena, nX, 100)
			nX += 100
			nLiAux += 	oFont7:NHEIGHT
			nLiAux += nEsp1
		Next nI
		
		aBlock[3][1] := cCadena
		aBlock[3][2] := nTmp
	Else
		nLiAux += nEsp1
	EndIf

	nLiAux += nEsp3
	nLiAux += oFont7:NHEIGHT

	If nLiAux <= 115
		nLineas += 120
	Else
		nLineas += nLiAux
	EndIf
	
	aBlock[4][2] := nLineas
	
	If ObtUidXML(oXML, "tfd:TimbreFiscalDigital")
		cCadena := oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_TFD_TIMBREFISCALDIGITAL:_FECHATIMBRADO:TEXT
		nX := 1
		nTmp := (Len(cCadena) / 100)
	
		For nI := 1 to nTmp
			cCadAux := Substr(cCadena, nX, 100)
			nX += 100
			nLineas += oFont7:NHEIGHT
			nLineas += nEsp2
		Next nI
		
		aBlock[5][1] := cCadena
		aBlock[5][2] := Iif (nTmp>1,nTmp,1)
			
		cCadena := oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_TFD_TIMBREFISCALDIGITAL:_UUID:TEXT
		nX := 1
		nTmp := (Len(cCadena) / 100)

		For nI := 1 to nTmp
			cCadAux:= Substr(cCadena,nX,100)
			nX += 100
			nLineas += oFont7:NHEIGHT
			nLineas += nEsp2
		Next nI
		
		aBlock[6][1] := cCadena
		aBlock[6][2] := Iif (nTmp > 1, nTmp, 1)
			
		cCadena := oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_TFD_TIMBREFISCALDIGITAL:_NOCERTIFICADOSAT:TEXT
		nX := 1
		nTmp := (Len(cCadena) / 100)
	
		For nI := 1 To nTmp
			cCadAux := Substr(cCadena, nX, 100)
			nX += 100
			nLineas += oFont7:NHEIGHT
			nLineas += nEsp2
		End If
		
		aBlock[7][1] := cCadena
		aBlock[7][2] := Iif (nTmp>1,nTmp,1)
	EndIf
Return aBlock

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณObtUidXML   บAutor  ณLuis Samaniego   บ Data ณ  17/10/17   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBusca nodo o elemento en el XML                            บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณObtUidXML(oXML,cNodo)                                      บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณoXML  .- Archivo XML.                                      บฑฑ
ฑฑบ          ณcNodo .- Nodo a buscar en XML.                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณlRet                                                       บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAFIN/FISA815                                            บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ObtUidXML(oXML,cNodo)
	Local cXML     := ""
	Local cError   := ""
	Local cDetalle := ""
	Local lRet     := .F.

	//Es un objeto
	If valType(oXml) == "O"
		SAVE oXML XMLSTRING cXML

		// El archivo tiene errores
		If At("ERROR", Upper(cXML)) > 0
			If 	ValType(oXml:_ERROR) == "O"
				cError := oXml:_ERROR:_CODIGO:TEXT
				cDetalle := oXml:_ERROR:_DESCRIPCIONERROR:TEXT
			Endif
		//Obtener identificador del certificado
		Else
			If At(UPPER(cNodo), Upper(cXml)) > 0
				lRet := .T.
			Endif
		Endif
	Endif
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณnewPage     บAutor  ณLuis Samaniego   บ Data ณ  17/10/17   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณComprueba el espacio restante en la pagina y crea el fin   บฑฑ
ฑฑบ          ณde pagina y el inicio de la siguiente.                     บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณnewPage(oPrinter,lCheck)                                   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณoPrinter .- Objeto del informe.                            บฑฑ
ฑฑบ          ณlCheck   .- Determina si se crea nueva pagina.             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAFIN/FISA815                                            บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
static Function newPage(oPrinter,lCheck)
	Local lNewPage := .F.
	Default lCheck := .F.

	If lCheck
		lNewPage := .T.
	Else
		If li >= 790
			lNewPage := .T.
		EndIf
	EndIf

	If lNewPage
		oPrinter:Line(790,5,790,585,,"-4")
		oPrinter:EndPage()
		LI := 50
		oPrinter:StartPage()
		oPrinter:Line(5,5,790,5,,"-4") //Linea lateral izquierda
		oPrinter:Line(5,585,790,585,,"-4") //Linea lateral derecha
		oPrinter:Line(5,5,5,585,,"-4")//Linea horizontal de marco
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfCarLogo    บAutor  ณLuis Samaniego   บ Data ณ  17/10/17   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณObtiene ruta de la imagen del logo                         บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณfCarLogo(cLogo)                                            บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณcLogo .- Nombre de la imagen del logo                      บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณcLogo                                                      บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAFIN/FISA815                                            บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fCarLogo(cLogo)
	Local cStartPath := GetSrvProfString("Startpath", "")
	
	cLogo	:= cStartPath + "\LGRL"+ SM0->M0_CODIGO + SM0->M0_CODFIL + ".BMP" // Empresa+Filial
	//-- Logotipo da Empresa
	If !File( cLogo )
		cLogo := cStartPath + "\LGRL" + SM0->M0_CODIGO + ".BMP" // Empresa
	Endif
Return cLogo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfCadComSAT  บAutor  ณLuis Samaniego   บ Data ณ  17/10/17   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCadena original del complemento del certificado digital SATบฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณfCadComSAT()                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณoXML .- Archivo XML                                        บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณcCompSAT                                                   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAFIN/FISA815                                            บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fCadComSAT(oXML)
Local cCompSAT := ""

	If ObtUidXML(oXML, "tfd:TimbreFiscalDigital")
		cCompSAT 	:= "||"
		cCompSAT 	+= oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_TFD_TIMBREFISCALDIGITAL:_VERSION:TEXT + "|"
		cCompSAT 	+= oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_TFD_TIMBREFISCALDIGITAL:_UUID:TEXT + "|"
	 	cCompSAT 	+= oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_TFD_TIMBREFISCALDIGITAL:_FECHATIMBRADO:TEXT + "|"
		cCompSAT 	+= oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_TFD_TIMBREFISCALDIGITAL:_RFCPROVCERTIF:TEXT + "|"
		cCompSAT 	+= oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_TFD_TIMBREFISCALDIGITAL:_SELLOCFD:TEXT + "|"
	 	cCompSAT 	+= oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_TFD_TIMBREFISCALDIGITAL:_NOCERTIFICADOSAT:TEXT
	 	cCompSAT 	+= "||"
	Endif
Return cCompSAT

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfGetDocs    บAutor  ณLuis Samaniego   บ Data ณ  17/10/17   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณObtiene los titulos a saldar y valor del pago              บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณfGetDocs()                                                 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณaPagos .- Documentos de Pago                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณaTitulos                                                   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAFIN/FISA815                                            บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fGetDocs(aPagos)
	Local nI := 0
	Local nJ := 0
	Local nPos := 0
	Local aTitulos := {}

	For nI := 1 To Len(aPagos)
		For nJ := 1 To Len(aPagos[nI][14])
			nPos := aScan(aTitulos, {|x| x[1] == aPagos[nI][14][nJ][3]})
			If nPos == 0
				aAdd(aTitulos, {aPagos[nI][14][nJ][3], aPagos[nI][14][nJ][15], 0, .F.})//Documento, Total Pagado, Saldo Pendiente
			Else
				aTitulos[nPos][2] += aPagos[nI][14][nJ][15]
			EndIf
		Next nJ
	Next nI
Return aTitulos

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfArrParce   บAutor  ณLuis Enriquez    บ Data ณ  09/11/17   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCarga arreglo en el cual serแn buscadas las cuotas cuando  บฑฑ
ฑฑบ          ณse utiliza configuracion alfanumerica.                     บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณfArrParce()                                                บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFISA815                                                    บฑฑ 
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fArrParce()
	Local cAlfa := "A,B,C,D,E,F,G,H,I,J,K,L,M,N,O,P,Q,R,S,T,U,V,W,X,Y,Z"
	Local nTamPar := TamSX3("EL_PARCELA")[1]
	Local nTotVal := Val(Replicate('9',nTamPar))
	Local nCont := 0
	
	aPos := StrTokArr(cAlfa, ",")
	For nCont := 0 To nTotVal
		aAdd(aPos, Padl( Alltrim(str(nCont)), nTamPar, "0" ) )
	EndFor
Return Nil