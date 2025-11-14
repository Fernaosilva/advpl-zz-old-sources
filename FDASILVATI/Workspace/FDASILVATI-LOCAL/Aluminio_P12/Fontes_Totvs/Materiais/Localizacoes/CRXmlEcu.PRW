#include "Protheus.ch"
#include "rwmake.ch"
#INCLUDE "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CRXmlEcu    ³ Autor ³ Mayra Camargo         ³ Data ³ 12.01.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Esta rutina permite generar una cadena de caracteres que     ³±±
±±³          ³ define un XML el cual contiene los datos correspondientes    ³±±
±±³          ³ al comprobante de retención que sera trasmitido              ³±±
±±³          ³ a TSS para su envio a traves de Signature.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CRXmlEcu(ExpN1,ExpC2,ExpC3,ExpC4,ExpC5,Expn6)                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = No. de Certificado                                   ³±±
±±³          ³ ExpC2 = Serie del documento.                                 ³±±
±±³          ³ ExpC3 = Cod. Cliente / Proveedor.                            ³±±
±±³          ³ ExpC4 = Codigo de la tiente (Cliente/Proveedor).             ³±±
±±³          ³ ExpC5 = Numero documento.                                    ³±±
±±³          ³ ExpN6 = Ambte confg. en TSS 1 = Homologacion 2 = Produccion  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA485                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nombre    ³ Data   ³ BOPS/FNC  ³  Motivo da Alteracao                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³M.Camargo ³16/05/15³PCDEF-51487³Se toma codigo de FE_CONCEPT             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³M.Camargo ³04/08/15³PCDEF-53925³Se cambia A2_TPIDENT por A2_TIPDOC       ³±±
±±³M.Camargo ³24/08/15³TTDVWI     ³Condicion para tomar valor correcto IVA  ³±±
±±³          ³        ³           ³función ExtImp()  					      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CRXmlEcu(cNroCert, cNfiscal, cSerie, cFornece, cLoja, nAmbient)
	Local aArea		:= GetArea()
	Local cCRLF		:= (chr(13)+chr(10) )
	Local cXML		:= ''
	Local aDataSFP	:= {}

	//emisor
	local cRFC		:= RTRIM(SM0->M0_CGC)
	local cNome		:= RTRIM(SM0->M0_NOME)
	local cNomeCom	:= RTRIM(SM0->M0_NOMECOM)
	local cEndent		:= RTRIM(SM0->M0_ENDENT)
	Local cEstabl   := ""
	Local cPtoEmi   := ""
	Local cTpDocRec		:= ""

	//Variables Query
	Local cCposQuery	:= ""
	Local cCposFrom	:= ""
	Local cWhere		:= ""
	Local cAliasXML	:= getNextAlias()//"QRYXML"
	Local cPerFisc	:= ""
	Local cFchaEmis	:= ""
	Local cFechaRes	:= ""
	Local cMoneda		:= ""
	Local nI			:= 0
	Local cTpCont		:= GetMV("MV_SIGNTCO")
	Local cPicPrc		:= "@E 99999.99"
	Local aRet		:= {}
	Local nTam		:= iif(Tamsx3("F1_DOC")[1] > 9,Tamsx3("F1_DOC")[1] ,1) 
	Private cfilSF1	:= xfilial("SF1")
	Private cfilSFB	:= xfilial("SFB")
	Private cFilSA2	:= xfilial("SA2")
	Private cFilSFE	:= xfilial("SFE")
	Private cPict	:= "@E 99999999999999999999.99"


		BeginSql alias cAliasXML
			SELECT SF1.*,SA2.A2_NOME,SA2.A2_CGC,SA2.A2_TIPDOC//%exp:cCposQuery% 
			FROM  %Table:SF1% SF1 	INNER JOIN 
					%Table:SA2% SA2  				
					ON SF1.F1_FORNECE=SA2.A2_COD AND SF1.F1_LOJA=SA2.A2_LOJA
			WHERE 	SF1.F1_FILIAL=%exp:xFilial("SF1")%//%exp:cWhere%
				AND SA2.A2_FILIAL=%exp:xFilial("SA2")%
				AND SF1.%notDel%
				AND SA2.%notDel%	
				AND SF1.F1_DOC=%exp:cNFiscal%
				AND SF1.F1_SERIE=%exp:cSerie%
				AND SF1.F1_FORNECE=%exp:cFornece%
				AND SF1.F1_LOJA=%exp:cLoja% 
		EndSql

		//Los campos tipo fecha se quedan como tipo fecha, pues por query son recuperados como string
		TCSetField(cAliasXML,"F1_EMISSAO","D")

		dbSelectArea(cAliasXML)

		(cAliasXML)->(DbGoTop())


		While (cAliasXML )->(!Eof())
		
			cPerFisc 	:= STRZERO(MONTH((cAliasXML )->F1_EMISSAO),2) + "/" + STRZERO(YEAR((cAliasXML )->F1_EMISSAO),4)
			cFchaEmis	:= STRZERO(YEAR((cAliasXML )->F1_EMISSAO),4)  + "-" + STRZERO(MONTH((cAliasXML )->F1_EMISSAO),2) + "-" + STRZERO(DAY((cAliasXML )->F1_EMISSAO),2)  + "T" +(cAliasXML)->F1_HORA+"Z"
			cMoneda  	:= "USD"//ALLTRIM(POSICIONE("CTO",1,xFilial("CTO") + STRZERO((cAliasXML )->F1_MOEDA,2), "CTO_SIMB"))
			cFechaRes	:= STRZERO(YEAR((cAliasXML )->F1_EMISSAO),4)  + "-" + STRZERO(MONTH((cAliasXML )->F1_EMISSAO),2) + "-" + STRZERO(DAY((cAliasXML )->F1_EMISSAO),2)
			aDataSFP := GetSFP((cAliasXML)->F1_FILIAL)
		
			If len(aDataSFP) > 0
				cEstabl := aDataSFP[1,1]
				cPtoEmi := aDataSFP[1,2]
			EndIf
			
			
			cXML := '<?xml version="1.0" encoding="iso-8859-1"?>' + cCRLF
			cXML += '<DTE version="1.1.0" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="DTE_v1.0.xsd">' + cCRLF
			cXML += '	<Documento ID="comprobante">' + cCRLF
			cXML += '		<Encabezado>' + cCRLF
			//id del documento
			cXML += '			<IdDoc>' + cCRLF
			cXML += '				<Ambiente>'+ if(nAmbient == 1,"2","1") +'</Ambiente>' + cCRLF
			cXML += '				<TipoEmision>'+ "1" +'</TipoEmision>' + cCRLF
			cXML += '				<ContenidoTC>'+ "" +'</ContenidoTC>' + cCRLF
			cXML += '				<Tipo>'+ "07" +'</Tipo>' + cCRLF
			cXML += '				<Numero>'+ ALLTRIM(cNroCert)+'</Numero>' + cCRLF
			cXML += '				<Estado>'+ "ORIGINAL" +'</Estado>' + cCRLF
			cXML += '				<FechaEmis>'+ cFchaEmis + '</FechaEmis>' + cCRLF
			cXML += '				<Establecimiento>'+ cPtoEmi +'</Establecimiento>' + cCRLF
			cXML += '				<PtoEmis>'+ cEstabl +'</PtoEmis>' + cCRLF
			cXML += '			</IdDoc>' + cCRLF
			//datos del emisor
			cXML += '			<Emisor>' + cCRLF
			cXML += '				<TipoContribuyente>'+ cTpCont +'</TipoContribuyente>' + cCRLF
			cXML += '				<RegimenContable>'+ "SI" +'</RegimenContable>' + cCRLF
			cXML += '				<IDEmisor>'+ cRFC +'</IDEmisor>' + cCRLF
			cXML += '				<NmbEmisor>'+ cNome +'</NmbEmisor>' + cCRLF
			cXML += '				<NombreEmisor>' + cCRLF
			cXML += '					<PrimerNombre>'+ cNomeCom +'</PrimerNombre>' + cCRLF
			cXML += '				</NombreEmisor>' + cCRLF
			cXML += '				<DomFiscal>' + cCRLF
			cXML += '					<Calle>'+ cEndent +'</Calle>' + cCRLF
			cXML += '				</DomFiscal>' + cCRLF
			cXML += '				<LugarExped>' + cCRLF
			cXML += '					<Calle>'+ cEndent +'</Calle>' + cCRLF
			cXML += '				</LugarExped>' + cCRLF
			cXML += '			</Emisor>' + cCRLF
			
			If ! Empty((cAliasXML)->A2_TIPDOC)
				cTpDocRec := POSICIONE("SX5",1,XFILIAL("SX5")+"XD"+(cAliasXML)->A2_TIPDOC,"X5_DESCSPA")
			EndIF
				
			//datos receptor
			cXML += '			<Receptor>' + cCRLF
			cXML += '				<DocRecep>' + cCRLF
			cXML += '					<TipoDocRecep>' + ALLTRIM(cTpDocRec)+ '</TipoDocRecep>' + cCRLF
			cXML += '					<NroDocRecep>'+ ALLTRIM((cAliasXML)->A2_CGC) + '</NroDocRecep>' + cCRLF
			cXML += '				</DocRecep>' + cCRLF
			cXML += '				<NmbRecep>' + (cAliasXML)->A2_NOME + '</NmbRecep>' + cCRLF
			cXML += '			</Receptor>' + cCRLF
			//datos de trasporte
			cXML += '			<Transporte>' + cCRLF
			cXML += '				<MedioTransporte>' + cCRLF
			cXML += '					<MetodoTransp>'+ "MetodoTransp" +'</MetodoTransp>' + cCRLF
			cXML += '				</MedioTransporte>' + cCRLF
			cXML += '			</Transporte>' + cCRLF
			//Totales
			cXML += '			<Totales>' + cCRLF
			cXML += '				<Moneda>' + cMoneda + '</Moneda>' + cCRLF
			cXML += '				<SubTotal>' 	+  ALLTRIM(TRANSFORM((cAliasXML)->F1_VALMERC,cPict))+ '</SubTotal>' + cCRLF
			cXML += '				<MntDcto>'		+  ALLTRIM(TRANSFORM((cAliasXML)-> F1_DESCONT,cPicPrc)) + '</MntDcto>' + cCRLF
			cXML += '				<VlrPagar>' 	+  ALLTRIM(TRANSFORM((cAliasXML)->F1_VALBRUT,cPict)) + '</VlrPagar>' + cCRLF
			cXML += '				<MontoPropina>0</MontoPropina>' + cCRLF
			cXML += '			</Totales>' + cCRLF
			cXML += '		</Encabezado>' + cCRLF
			//detalle de la retencion
			
			
			// Obtener Detalle de Retenciones
			aRet := fGetRet(cNroCert,(cAliasXML)->F1_DOC, (cAliasXML)->F1_SERIE , (cAliasXML)->F1_FORNECE , (cAliasXML)->F1_LOJA)
			
			
			For nI:= 1 to len(aRet)	
				cXML += '		<Detalle>' + cCRLF
				cXML += '			<NroLinDet>'+ ALLTRIM(STR(NI)) +'</NroLinDet>' + cCRLF
				cXML += '			<DscLang>'+ "ES" +'</DscLang>' + cCRLF
				cXML += '			<DscItem>'+ "Desc" +'</DscItem>' + cCRLF
				cXML += '			<QtyItem>'+ "1" +'</QtyItem>' + cCRLF
				cXML += '			<PrcBrutoItem>'+ "0.0" +'</PrcBrutoItem>' + cCRLF
				cXML += '			<PrcNetoItem>'+ "0.0" +'</PrcNetoItem>' + cCRLF
			
			
				// Por cada comprobante de retención (SFE) encontrado relacionado a la factura, generar:
			
					
				cXML += '			<RetencionesDet>' + cCRLF
				cXML += '				<TipoRet>' 	+ Alltrim(aRet[nI,1])+ '</TipoRet>' + cCRLF
				cXML += '				<CodTasaRet>' + alltrim(aRet[nI,2])+ '</CodTasaRet>' + cCRLF
				cXML += '				<TasaRet>'		+ ALLTRIM(TRANSFORM(aRet[nI,3],cPicPrc))+ '</TasaRet>' + cCRLF
				cXML += '				<MontoBaseRet>' + ALLTRIM(TRANSFORM(aRet[nI,4],cPict))+ '</MontoBaseRet>' + cCRLF
				cXML += '				<MontoRet>'	+ ALLTRIM(TRANSFORM(aRet[nI,5],cPict))+ '</MontoRet>' + cCRLF
				cXML += '			</RetencionesDet>' + cCRLF
			
			
			
				cXML += '			<MontoNetoItem>'+ "0.0" +'</MontoNetoItem>' + cCRLF
				cXML += '		</Detalle>' + cCRLF
			Next nI
			nTam := len(alltrim((cAliasXML)->F1_DOC))						
			// Datos Documento de Referencia que originó la retención
			cXML += '		<Referencia>' 	+ cCRLF
			cXML += '			<NroLinRef>'	+ "1" +'</NroLinRef>' + cCRLF
			cXML += '			<TpoDocRef>'	+ "01" +'</TpoDocRef>' + cCRLF
			cXML += '			<NumeroRef>'	+ Alltrim((cAliasXML)->F1_ESTABL +(cAliasXML)->F1_PTOEMIS + Substr(alltrim((cAliasXML)->F1_DOC),nTam-9,9) )+'</NumeroRef>' + cCRLF
			cXML += '			<FechaRef>'	+ cFchaEmis + '</FechaRef>' + cCRLF
			cXML += '		</Referencia>'	+ cCRLF
						
			// Elemento CAE
			cXML += '		<CAE>' + cCRLF
			cXML += '			<Tipo>String</Tipo>' + cCRLF
			cXML += '			<NumeroInicial>' + ALLTRIM((cAliasXML)->F1_DOC)  + '</NumeroInicial>' + cCRLF
			cXML += '			<NumeroFinal>' + ALLTRIM((cAliasXML)->F1_DOC)  + '</NumeroFinal>' + cCRLF
			cXML += '			<NroResolucion>' + ALLTRIM((cAliasXML)->F1_DOC)  + '</NroResolucion>' + cCRLF
			cXML += '			<FechaResolucion>' + cFechaRes + '</FechaResolucion>' + cCRLF
			cXML += '		</CAE>' + cCRLF
			
			//Fecha y hora en que se generó el documento con formato dd-MM-yyyyTHH:MI:SSZ.
			cXML += '		<TimeStamp>' + cFchaEmis + '</TimeStamp>' + cCRLF
			cXML += '	</Documento>' + cCRLF
			cXML += '	<Personalizados>' + cCRLF
			cXML += '		<campoString name="periodoFiscal">'+ cPerFisc +'</campoString>' + cCRLF
			cXML += '	</Personalizados>' + cCRLF
			cXML += '</DTE>' + cCRLF
			
			(cAliasXML)->(dbSkip())
		EndDo

		(cAliasXML)->(dbCloseArea())

	RestArea(aArea)

return cXMl
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Monitor  ³ Autor ³Jesus Peñaloza         ³ Data ³12/01.2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Función para visualizar los documentos que han sido         ³±±
±±³          ³transmitidos al TSS                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³oBTIENE CERTIFICADOS                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = No. de Certificado                                 ³±±
±±³          ³ ExpC2 = fACTURA		                                       ³±±
±±³          ³ ExpC3 = Serie                                              ³±±
±±³          ³ ExpC4 = Proveedor                                          ³±±
±±³          ³ ExpC5 = tienda                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fGetRet(cNoCert,cFac,cSerie,cProv,cLoja)
	
	Local aArea 		:= getArea()
	Local cAliasRet 	:= getNextAlias()
	Local aRet		:= {} 
	Local cTipo		:= ""
	Local aImp		:= {}
	Local cCodTar		:= ""
	Local aSFB		:= {}	
	Local nValor		:= 0
	
	BeginSQL alias cAliasRet
	
		SELECT SFE.*
		FROM %Table:SFE% SFE
		WHERE SFE.FE_FILIAL = %exp:xFilial("SFE")%
		AND SFE.FE_NROCERT=%exp:cNoCert%
		AND SFE.FE_NFISCAL=%exp:cFac%
		AND SFE.FE_SERIE=%exp:cSerie%
		AND SFE.FE_FORNECE=%exp:cProv%
		AND SFE.FE_LOJA=%exp:cLoja%
		AND SFE.%notDel%
		
	EndSQL
		
	(cAliasRet)->(DbGoTop())

	//+-------------------------+
	//| 1.- Tipo					|
	//| 2.- Cod SRI				|
	//| 3.- Aliq					|
	//| 4.- Valor Base			|
	//| 5.- Valor de la Ret		|
	//+-------------------------+
	
	While (cAliasRet )->(!Eof())
		cTipo	:= IIF((cAliasRet)->FE_TIPO=='I',"2",IIF((cAliasRet)->FE_TIPO=='R',"1","6"))	 
		
		If cTipo $ "2"
			aSFB := ExtImp((cAliasRet)->FE_TES)			
			If len(aSFB)> 0
				cCodTar := aSFB[1,2]
			EndIF
			nValor := (cAliasRet)->FE_VALIMP
		Else
			cCodTar := (cAliasRet)->FE_CONCEPT//(cAliasRet)->FE_CODRET
			nValor := (cAliasRet)->FE_VALBASE
		EndIf		
		aAdd(aRet,{cTipo,cCodTar,(cAliasRet)->FE_ALIQ,nValor,(cAliasRet)->FE_RETENC})
		(cAliasRet)->(dbSkip())
	EndDo	
	(cAliasRet)->(dbCloseArea())
	
	RestArea(aArea)
	
Return aRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ExtImp     ³ Autor ³ Guadalupe Santacruz ³ Data ³ 06.03.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Obtiene el Codigo de la tasa y el codigo del impuesto segun³±±
±±³          ³ SRI de acuerdo a la TES de los items de la Factura,  Nta   ³±±
±±³          ³ Deb. y Nta Cred.   Aplica solo para IVA                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExtImp(nNumImp, cTES)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aImpuestos                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ NFAEXmlEcu                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp1:= Numero base del impuesto                           ³±±
±±³          ³ cExp2:= TES del impuesto.                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
static function ExtImp(cTES)
	Local aImpuestos:={}      
	
		SFC->(DBSETORDER(1))
		SFB->(DBSETORDER(1))
		
		IF SFC->(DbSeek(xFilial("SFC") + cTES))
			While !(SFC->(Eof())) .And. SFC->FC_TES == cTes
			
				If ALLTRIM(SFC->FC_INCIMP) $ "IVA" .and. ALLTRIM(SFC->FC_IMPOSTO) <> "IVA"
					IF SFB->(DbSeek(xFilial("SFB") + SFC->FC_IMPOSTO))
							aadd(aImpuestos,{ SFB->FB_CODIGO , SFB->FB_CODTAR,ALLTRIM(SFB->FB_CODIMP)})
						exit					
					ENDIF
				ENDIF
				SFC->(DBSKIP())
			ENDDO
		ENDIF
return aImpuestos
