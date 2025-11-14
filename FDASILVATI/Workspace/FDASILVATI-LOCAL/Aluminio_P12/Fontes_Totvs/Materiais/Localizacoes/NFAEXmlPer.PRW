#include "Protheus.ch"
#include "rwmake.ch"
#INCLUDE "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NFAEXmlEPer ³ Autor ³ Mayra Camargo         ³ Data ³ 12.01.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Esta rutina permite generar una cadena de caracteres que     ³±±
±±³          ³ define un XML el cual contiene los datos correspondientes    ³±±
±±³          ³ al documento electronico solicitado (Fact. Venta, Nta debito ³±±
±±³          ³ y Nta credito) segun el esquema DTE_v1, que sera trasmitido  ³±±
±±³          ³ a TSS para su envio a traves de Signature.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ NFAEXmlPER(ExpN1,ExpC2,ExpC3,ExpC4,ExpC5,ExpC6,ExpN7,ExpC8)  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Tipo de documento 0= Nta Cred. 1= Fact Venta/Nta Deb.³±±
±±³          ³ ExpC2 = Serie del documento.                                 ³±±
±±³          ³ ExpC3 = Cod. Cliente / Proveedor.                            ³±±
±±³          ³ ExpC4 = Codigo de la tienda (Cliente/Proveedor).             ³±±
±±³          ³ ExpC5 = Numero documento.                                    ³±±
±±³          ³ ExpC6 = Especie de documento (NCC,NDC,NF).                   ³±±
±±³          ³ ExpN7 = Ambte confg. en TSS 1 = Homologacion 2 = Produccion  ³±±
±±³          ³ Expc8 = Serie del documento que será enviada asunat 4 carct. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA485                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador   ³ Data   ³ BOPS/FNC  ³  Motivo da Alteracao                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³M.Camargo     ³27.10.16³PCDEF2015  ³Se realizan ajustes defectos varios  ³±±
±±³              ³        ³_2016-7822 ³                                     ³±±
±±³M.Camargo     ³20.12.16³PCDEF2015  ³Se corrige llamado a transform en    ³±±
±±³              ³        ³_2016-7888 ³valor unitario de la NCC             ³±±
±±³M.Camargo     ³06.01.16³PCDEF2015  ³Se corrige cantidad para NF y NDC    ³±±
±±³              ³        ³_2016-7907 ³Se cambian nombres de los PE para    ³±±
±±³              ³        ³           ³detalle por item para NCC Y NDC      ³±±
±±³              ³        ³           ³denominandose M485DNCC y M485DNDC    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NFAEXmlPer(nTipDoc, cSerie, cCltProv, cTienda, cNumDoc, cEspDoc, nAmbte,cSerie2)

	Local aArea	:= GetArea()
	Local cCRLF	:= (chr(13)+chr(10) )
	Local cXML	:= ''
	Local aImp	:= {}
	Local aImpDet	:= {}
	Local aExtImp	:= {}
	Local nA		:= 0
	Local nC		:= 0
	Local cFchaEmis	:= ""
	Local cDocument 	:= ""
	Local cDocRef		:= ""
	Local cDocum    	:= ""
	Local cMotivo   	:= ""
	Local cEspecie  	:= ""
	Local nValor    	:= 0
	Local nDesc     	:= 0
	Local cImpD		:= ""
	Local cHora		:= ""
	Local cSubImp		:= ""
	
	//emisor
	Local cEmiData	:= ""
	Local cTpDoc		:= ""
	Local cMoneda		:= ""
	Local cTipRef 	:= "" 
	Local cTpDocRec 	:= ""
	// Var PE 
	
	Local cDocPe	:= ""
	Local cSerPE := ""
	Local cFilPE := ""
	Local cCliPe	:= ""
	Local cLojPe	:= ""
	Local cEspPE	:= ""
	//Variables PE Detalle x Item
	Local nPrcUnit	:= 0
	Local nQtdItem	:= 0
	Local cUmItem		:= ""	
	Local cPrdDesc	:= ""
	Local aM485DET	:= {}
	
	//Variables Query
	Local cCposQuery	:= ""
	Local cCposFrom	:= ""
	Local cWhere		:= ""
	Local cAliasXML	:= getNextAlias()
	Local nUnit		:= 0
	Local cRef		:= ""
	Local nImp		:= 0
	Local lDocEx		:= .F.
	Local lGrat		:= .F.
	Local aRImp		:= {}
	
	Private nTamDoc 	:= TamSX3("F1_DOC")[1]
	Private cfilSF1	:= xfilial("SF1")
	Private cFilSD1	:= xfilial("SD1")
	Private cFilSF2	:= xfilial("SF2")
	Private cFilSD2	:= xfilial("SD2")
	Private cFilSFB	:= xfilial("SFB")
	Private cFilSB1	:= xfilial("SB1")
	Private cFilSA1	:= xfilial("SA1")
	Private cFilSFC	:= xfilial("SFC")
	Private cFilSF4	:= xfilial("SF4")
	Private cFilCTO	:= xfilial("CTO")
	Private cFilSYA	:= xfilial("SYA")
	Private cPict	:= "99999999999999.99"
	
	cEmiData := getEmisor()
	// tipos de Documento				
	If ALLTRIM(cEspDoc)=="NF" .AND. 'F' $ Substr(cSerie2,1,1) // Factura
		cTpDoc := '01'
	ElseIF ALLTRIM(cEspDoc)=="NCC" // Nota de Crédito
		cTpDoc := '07'
	ElseIf ALLTRIM(cEspDoc)=="NDC" // Nota de Débito
		cTpDoc := '08'
	ElseIf ALLTRIM(cEspDoc)=="NF" .AND. 'B' $ Substr(cSerie2,1,1) // Boleta de Venta
		cTpDoc := '03'
	EndIF
	
	If(nTipDoc <= 0) //Documentos Nota de Credito
	
		cCposQuery := "% SF1.F1_FILIAL, SF1.F1_FORNECE, SF1.F1_LOJA, SF1.F1_ESPECIE, SF1.F1_SERIE, SF1.F1_DOC, SF1.F1_EMISSAO, SF1.F1_HORA, SF1.F1_MOEDA, " 
		cCposQuery += "  SF1.F1_VALMERC, SF1.F1_DESCONT, SF1.F1_VALBRUT, SA1.A1_NOME, SA1.A1_END, SA1.A1_MUN, SA1.A1_CEP, SA1.A1_CGC, SB1.B1_UM, "
		cCposQuery += "  SB1.B1_COD, SB1.B1_DESC, SD1.D1_ITEM, SD1.D1_QUANT, SD1.D1_TOTAL, SD1.D1_VUNIT, SD1.D1_DESC, SD1.D1_TES, SD1.D1_NFORI, "
		cCposQuery += "  SD1.D1_DOC, SD1.D1_SERIE, SD1.D1_FORNECE, SD1.D1_LOJA, SD1.D1_COD, SF1.F1_TIPO, SYA.YA_DESCR,  " 
		cCposQuery += "  SF1.F1_MOTIVO,SA1.A1_TIPDOC,SD1.D1_VALDESC,SA1.A1_EST,SA1.A1_BAIRRO, SF1.F1_SERIE2,SD1.D1_SERIORI, SF1.F1_TIPREF,SA1.A1_PFISICA, SA1.A1_EST,SA1.A1_PAIS  %"
	
		cCposFrom	:= "% " + RetSqlName("SF1") + " SF1, "
		cCposFrom	+= RetSqlName("SD1")+ " SD1, "
		cCposFrom	+= RetSqlName("SA1")+ " SA1, "
		cCposFrom	+= RetSqlName("SYA")+ " SYA, "
		cCposFrom	+= RetSqlName("SB1")+ " SB1 %"
	
		cWhere		:= "% SF1.F1_FORNECE = '"+ cCltProv +"' AND SF1.F1_LOJA = '"+ cTienda +"' AND SF1.F1_SERIE = '"+ cSerie +"'   "
		cWhere		+= "  AND SF1.F1_DOC = '"+ cNumDoc +"' AND SF1.F1_ESPECIE = '"+ cEspDoc +"' AND SF1.F1_FORNECE = SD1.D1_FORNECE   "
		cWhere 	+= "  AND SF1.F1_LOJA = SD1.D1_LOJA AND SF1.F1_SERIE = SD1.D1_SERIE AND SF1.F1_DOC = SD1.D1_DOC AND SA1.A1_COD = SF1.F1_FORNECE "
		cWhere 	+= "  AND SA1.A1_LOJA = SF1.F1_LOJA AND SF1.F1_ESPECIE = SD1.D1_ESPECIE AND SB1.B1_COD = SD1.D1_COD " 
		cWhere		+= "  AND SYA.YA_CODGI = SA1.A1_PAIS "
	
		cWhere		+= " AND SF1.F1_FILIAL = '"+cfilSF1+"'"
		cWhere		+= " AND SD1.D1_FILIAL = '"+cFilSD1+"'"
		cWhere		+= " AND SA1.A1_FILIAL = '"+cFilSA1+"'"
		cWhere		+= " AND SYA.YA_FILIAL = '"+cFilSYA+"'"
		cWhere		+= " AND SB1.B1_FILIAL = '"+cFilSB1+"'"
	
		If ( TcSrvType()=="AS/400" )
			cWhere		+="     AND SF1.@DELETED@  = ' ' "
			cWhere		+="		 AND SD1.@DELETED@  = ' ' "
			cWhere		+="		 AND SA1.@DELETED@  = ' ' "
			cWhere		+="		 AND SYA.@DELETED@  = ' ' "
			cWhere		+="     AND SB1.@DELETED@  = ' ' %"
		ELSE
			cWhere		+="     AND SF1.D_E_L_E_T_  = ' ' "
			cWhere		+="     AND SD1.D_E_L_E_T_  = ' ' "
			cWhere		+="     AND SA1.D_E_L_E_T_  = ' ' "
			cWhere		+="     AND SYA.D_E_L_E_T_  = ' ' "
			cWhere		+="     AND SB1.D_E_L_E_T_  = ' ' %"
		ENDIF
	
		BeginSql alias cAliasXML
			SELECT %exp:cCposQuery%
			FROM  %exp:cCposFrom%
			WHERE %exp:cWhere%
		EndSql
		
		TCSetField(cAliasXML,"F1_EMISSAO","D") //Los campos tipo fecha se quedan como tipo fecha, pues por query son recuperados como string
	
		dbSelectArea(cAliasXML)
		
		(cAliasXML)->(DbGoTop())
		
		While (cAliasXML )->(!Eof())
		
			If Len(alltrim((cAliasXML)->F1_HORA)) <= 5
				cHora := (cAliasXML)->F1_HORA + ":00"
			Else
				cHora := (cAliasXML)->F1_HORA
			EndIf	
			// Utilizadas Puntos de Entrada
			cDocPe	:= (cAliasXML)->F1_DOC
			cSerPE := (cAliasXML)->F1_SERIE
			cFilPE := (cAliasXML)->F1_FILIAL
			cCliPe	:= (cAliasXML)->F1_FORNECE
			cLojPe	:= (cAliasXML)->F1_LOJA
			cEspPE	:= (cAliasXML)->F1_ESPECIE
			
			cFchaEmis := 	SUBSTR(DTOS((cAliasXML)->F1_EMISSAO),0,4) + "-" +;
							SUBSTR(DTOS((cAliasXML)->F1_EMISSAO),5,2) + "-" +;
							SUBSTR(DTOS((cAliasXML)->F1_EMISSAO),7,2) + "T" +cHora+"Z"
			cDocum		:= ALLTRIM(substr((cAliasXML)->F1_DOC,/*5*/(nTamDoc-7),8))
			cDocument 	:= (cAliasXML)->F1_DOC
			lDocEx		:= (alltrim((cAliasXML)->A1_EST) == "EX")		// Si el A1_EST == EX  es un cliente Extrangero por tanto se trata de documento de Exportación		
			cXML := '<?xml version="1.0" encoding="iso-8859-1"?>' + cCRLF
			cXML += '<DTE version="1.1.0" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="DTE_v1.0.xsd">'+ cCRLF
			cXML += '<Documento ID="'+ ALLTRIM((cAliasXML)->F1_SERIE2) + cDocum +'">'+ cCRLF
			cXML += '<Encabezado>'+ cCRLF		
			cXML += '	<IdDoc>'+ cCRLF
			cXML += '		<Ambiente>'+ if(nAmbte == 1,"2","1")+'</Ambiente>'+ cCRLF
			cXML += '		<TipoEmision>NORMAL</TipoEmision>'+ cCRLF
			cXML += '		<ContenidoTC></ContenidoTC>'+ cCRLF
			cXML += '		<Tipo>'+ if(ALLTRIM((cAliasXML)->F1_ESPECIE)=="NCC","07","08") +'</Tipo>'+ cCRLF
			cXML += '		<Serie>'+ ALLTRIM((cAliasXML)->F1_SERIE2) +'</Serie>'+ cCRLF
			cXML += '		<Numero>'+ cDocum +'</Numero>'+ cCRLF
			cXML += '		<Estado>ORIGINAL</Estado>'+ cCRLF
			cXML += '		<NumeroInterno>'+ ALLTRIM((cAliasXML)->F1_DOC) +'</NumeroInterno>'+ cCRLF
			cXML += '		<FechaEmis>'+ cFchaEmis +'</FechaEmis>'+ cCRLF
			cXML += '	</IdDoc>'+ cCRLF
		
			cXML += cEmiData
			// Catálogo de Tipos de documentos 01 SUNAT Tabla XD 
			If ! Empty((cAliasXML)->A1_TIPDOC)
				cTpDocRec := ALLTRIM(fGetSX5("XD"+(cAliasXML)->A1_TIPDOC))
			EndIF		
			
			cXML += '	<Receptor>'+ cCRLF
			cXML += '		<DocRecep>'+ cCRLF
			cXML += '			<TipoDocRecep>'+ ALLTRIM(cTpDocRec) +'</TipoDocRecep>'+ cCRLF 
			cXML += '			<NroDocRecep>'+ iif(cTpDocRec $ "6",ALLTRIM((cAliasXML)->A1_CGC),IIF(lDocEx,"-",ALLTRIM((cAliasXML)->A1_PFISICA))) +'</NroDocRecep>'+ cCRLF
			cXML += '		</DocRecep>' + cCRLF
			cXML += '		<NmbRecep>' + RTRIM((cAliasXML)->A1_NOME) +'</NmbRecep>'+ cCRLF
			cXML += '		<DomFiscalRcp>'+ cCRLF
			cXML += '			<Calle>'+ (cAliasXML)->A1_END +'</Calle>'+ cCRLF
			cXML += '			<Departamento>'+fGetSX5("12"+(cAliasXML)->A1_EST) + '</Departamento>'+ cCRLF
			cXML += '			<Distrito>' + alltrim((cAliasXML)->A1_BAIRRO) + '</Distrito>'+ cCRLF
			cXML += '			<Ciudad>' + alltrim((cAliasXML)->A1_BAIRRO) + '</Ciudad>'+ cCRLF
			cXML += '			<Municipio>' + alltrim((cAliasXML)->A1_MUN) + '</Municipio>'+ cCRLF
			cXML += '			<Pais>' + fgetPais(ALLTRIM((cAliasXML)->A1_PAIS)) + '</Pais>'+ cCRLF
			cXML += '			<CodigoPostal>' + (cAliasXML)->A1_CEP+ '</CodigoPostal>'+ cCRLF
			cXML += '			</DomFiscalRcp>'+ cCRLF			
			cXML += '	</Receptor>'+ cCRLF
			cXML += fgetTrans()		
			aRImp		:= fGetMImp(,,.F.)	
			// Tabla de Monedas: Se obtiene código moneda ISO-4217 TABLA XF 
			cMoneda := alltrim(fGetSX5("XF" + STR((cAliasXML)->F1_MOEDA,2)))
			cXML += '		<Totales>'+ cCRLF
			cXML += '			<Moneda>' + cMoneda + '</Moneda>'+ cCRLF		
			cXML += '			<SubTotal>'+ ALLTRIM(TRANSFORM((cAliasXML)->F1_VALMERC - (cAliasXML)->F1_DESCONT,cPict)) +'</SubTotal>'+ cCRLF
			cXML += '			<MntDcto>' + ALLTRIM(STR((cAliasXML)->F1_DESCONT)) + '</MntDcto>'+ cCRLF
			cXml += '			<MntRcgo>0.00</MntRcgo>' + cCRLF
			cXML += '			<VlrPagar>'+ ALLTRIM(TRANSFORM((cAliasXML)->F1_VALBRUT,cPict)) +'</VlrPagar>'+ cCRLF
			cXML += '			<VlrPalabras>' + EXTENSO((cAliasXML)->F1_VALBRUT,.f.,(cAliasXML)->F1_MOEDA) + '</VlrPalabras>' + cCRLF
			cXML += '			<MontoPropina>0.00</MontoPropina>'+ cCRLF

			// Aqui van los submontos
			
			cXml += fGetSubTot((cAliasXML)->F1_FORNECE + (cAliasXML)->F1_LOJA + (cAliasXML)->F1_DOC + (cAliasXML)->F1_SERIE,(cAliasXML)->F1_DESCONT,(cAliasXML)->F1_VALMERC, lDocEx)
			//Termina área de submontos			
			cXML += '	</Totales>'+ cCRLF
		
			aImp := NFAEXmlImp(nTipDoc,(cAliasXML)->F1_DOC + (cAliasXML)->F1_SERIE + (cAliasXML)->F1_FORNECE + (cAliasXML)->F1_LOJA + (cAliasXML)->F1_TIPO,lDocEx)
			
			cDocR 	:= (cAliasXML)->F1_DOC
			cSerR 	:= (cAliasXML)->F1_SERIE
			cProvR	:= (cAliasXML)->F1_FORNECE
			cLojR 	:= (cAliasXML)->F1_LOJA
			cEspR 	:= (cAliasXML)->F1_ESPECIE
			cTipRef:= (cAliasXML)->F1_TIPREF 
			
			
			For nA:=1 To Len(aImp)
				cXML += ' <Impuestos>'+ cCRLF
				cXML += '		<TipoImp>'+ aImp[Na][2] +'</TipoImp>'+ cCRLF
				cXML += '		<TasaImp>'+ Alltrim(aImp[Na][1]) +'</TasaImp>'+ cCRLF
				cXML += '		<MontoImp>'+ Alltrim(aImp[Na][5]) +'</MontoImp>'+ cCRLF
				cXML += '	</Impuestos>'+ cCRLF
			Next
				
			cXML += '	</Encabezado>'+ cCRLF
			cMotivo := Alltrim((cAliasXML)->F1_MOTIVO)
			While (cAliasXML)->(!Eof()) .and. cSerie ==(cAliasXML)->F1_SERIE .AND. cNumDoc ==(cAliasXML)->F1_DOC .AND. cEspDoc == (cAliasXML)->F1_ESPECIE

				nUnit 	:= ((cAliasXML)->D1_TOTAL - (cAliasXML)->D1_VALDESC)
				aImpDet := NFAEDetImp(nTipDoc,(cAliasXML)->D1_DOC+(cAliasXML)->D1_SERIE+(cAliasXML)->D1_FORNECE+(cAliasXML)->D1_LOJA+(cAliasXML)->D1_COD+(cAliasXML)->D1_ITEM)
				cImpD 	:= ""
					
				iF !lDocEx // Tratamiento documentos Nacionales
					For nC:=1 To Len(aImpDet)
						aExtImp := ExtImp(aImpDet[nC][1], (cAliasXML)->D1_TES)
						If len(aExtImp) > 0
							cImpD += '		<ImpuestosDet>'+ cCRLF
							cImpD += '			<TipoImp>'+ aExtImp[1][3] +'</TipoImp>'+ cCRLF
							cImpD += '			<CodTasaImp>'+ Alltrim(Str(val(aExtImp[1][2]))) +'</CodTasaImp>'+ cCRLF
							cImpD += '			<TasaImp>'+ Alltrim(aImpDet[nC][2]) +'</TasaImp>'+ cCRLF
							cImpD += '			<MontoImp>'+ Alltrim(aImpDet[nC][4]) +'</MontoImp>'+ cCRLF
							cImpD += '		</ImpuestosDet>'+ cCRLF
							nImp += Val(aImpDet[nC][4])
						EndIF
					Next
					If len(aImpDet) == 0 // cuando la TES no tiene impuestos asociados
						aExtImp := ExtImp("0", (cAliasXML)->D1_TES,.F.)	
						If len(aExtImp) > 0
							cImpD += '		<ImpuestosDet>'+ cCRLF
							cImpD += '			<TipoImp>'+ aExtImp[1][3] +'</TipoImp>'+ cCRLF
							cImpD += '			<CodTasaImp>' + Alltrim(Str(val(aExtImp[1][2])))+ '</CodTasaImp>'+ cCRLF
							cImpD += '			<TasaImp>'+ Alltrim(STR(aExtImp[1][4])) +'</TasaImp>'+ cCRLF
							cImpD += '			<MontoBaseImp>0</MontoBaseImp>'+ cCRLF
							cImpD += '			<MontoImp>0</MontoImp>'+ cCRLF
							cImpD += '		</ImpuestosDet>'+ cCRLF
							nImp += 0
						
						EndIf
					EndIf				
				Else // Impuestos Detalle Documentos Exportación
					aExtImp := ExtImp('0', (cAliasXML)->D1_TES,lDocEx)
					If len(aExtImp) > 0
						cImpD += '		<ImpuestosDet>'+ cCRLF
						cImpD += '			<TipoImp>'+ aExtImp[1][3] +'</TipoImp>'+ cCRLF
						cImpD += '			<CodTasaImp>40</CodTasaImp>'+ cCRLF
						cImpD += '			<TasaImp>'+ Alltrim(str(aExtImp[1,4]))+'</TasaImp>'+ cCRLF
						cImpD += '			<MontoImp>0</MontoImp>'+ cCRLF
						cImpD += '		</ImpuestosDet>'+ cCRLF
						nImp += 0
					EndIF
				EndIF
				
				nPrcUnit	:= (cAliasXML)->D1_VUNIT
				nQtdItem	:= (cAliasXML)->D1_QUANT
				cUmItem	:= Posicione("SAH",1,xFilial("SAH")+(cAliasXML)->B1_UM,"AH_COD_CO")				
				cPrdDesc	:= (cAliasXML)->B1_DESC

				If ExistBlock("M485DNCC")
					aM485DET:= ExecBlock("M485DNCC",.F.,.F.,{cFilPE,cDocPE,cSerPE,cEspPE,cCliPe,cLojPE,(cAliasXML)->D1_ITEM,(cAliasXML)->B1_COD})
					
					If len(aM485DET) > 0	
						nPrcUnit	:= aM485DET[1]
						nQtdItem	:= aM485DET[2]
						cUmItem	:= aM485DET[3]
						cPrdDesc	:= aM485DET[4]
					EndIF
				EndIf

				cXML += '	<Detalle>'+ cCRLF
				cXML += '		<NroLinDet>'+ (cAliasXML)->D1_ITEM +'</NroLinDet>'+ cCRLF
				cXML += '		<CdgItem>'+ cCRLF
				cXML += '			<TpoCodigo>'+ cUmItem +'</TpoCodigo>'+ cCRLF
				cXML += '			<VlrCodigo>'+ (cAliasXML)->B1_COD +'</VlrCodigo>'+ cCRLF
				cXML += '		</CdgItem>'+ cCRLF
				cXML += '		<DscLang>'+ "ES" +'</DscLang>'+ cCRLF
				cXML += '		<DscItem>'+ ALLTRIM(cPrdDesc) +'</DscItem>'+ cCRLF
				cXML += '		<QtyItem>'+ ALLTRIM(TRANSFORM(nQtdItem,cPict)) +'</QtyItem>'+ cCRLF
				cXML += '		<UnmdItem>' + cUmItem + '</UnmdItem>'+ cCRLF
				cXML += '		<PrcBrutoItem>'+ ALLTRIM(TRANSFORM(nPrcUnit,cPict)) +'</PrcBrutoItem>'+ cCRLF
				if nImp > 0
					cXML += '		<PrcNetoItem>'+ ALLTRIM(TRANSFORM(nPrcUnit + (nImp/nQtdItem),cPict)) +'</PrcNetoItem>'+ cCRLF
				Else
					cXML += '		<PrcNetoItem>'+ ALLTRIM(TRANSFORM(nPrcUnit,cPict)) +'</PrcNetoItem>'+ cCRLF
				EndIF
				cXML += '		<DescuentoMonto>'+ ALLTRIM(TRANSFORM((cAliasXML)->D1_VALDESC,cPict)) +'</DescuentoMonto>'+ cCRLF		
				cDocRef := (cAliasXML)->D1_NFORI
				IF ! Empty(cDocRef)
					cDocR := (cAliasXML)->D1_NFORI
					cSerR := (cAliasXML)->D1_SERIORI
					cProvR:= (cAliasXML)->F1_FORNECE
					cLojR := (cAliasXML)->F1_LOJA
					cEspR := (cAliasXML)->F1_ESPECIE
				EndIF
				// Nodo Impuestos Detalle
				cXML += cImpD
				//
				cXML += '		<MontoBrutoItem>'+ ALLTRIM(TRANSFORM((cAliasXML)->D1_TOTAL,cPict)) +'</MontoBrutoItem>'+ cCRLF			
				cXML += '		<MontoNetoItem>'+ ALLTRIM(TRANSFORM(nUnit,cPict)) +'</MontoNetoItem>'+ cCRLF					
				cXML += '		<MontoTotalItem>'+ ALLTRIM(TRANSFORM((cAliasXML)->D1_TOTAL,cPict)) +'</MontoTotalItem>'+ cCRLF								
			
				cXML += '	</Detalle>'+ cCRLF
				(cAliasXML)->(dbskip())
			EndDo
			
			// Elemento Referencia
			cRef := getRef(cDocR,cSerR,cProvR,cLojR,cEspR,.F.,cMotivo,cTipRef)
			cXml += cRef
			If len(cRef) == 0
				cXml += getRef(cDocR,cSerR,cProvR,cLojR,cEspR,.T.,cMotivo,cTipRef)					
			EndIF
								
			cXML += fCAE(cDocument,cFchaEmis)		
			cXML += '<TimeStamp>'+ cFchaEmis +'</TimeStamp>'+ cCRLF
			cXML += '</Documento>'+ cCRLF
			// Punto de Entrada para agregar campos personalizados Noda de Crédito.
			If ExistBlock("M485NCC")
				cXML += ExecBlock("M485NCC",.F.,.F.,{cFilPE,cDocPE,cSerPE,cEspPE,cCliPe,cLojPE})
			EndIf
			cXML += '</DTE>'+ cCRLF
		EndDo
		
		(cAliasXML)->(dbCloseArea())
	
	else //Documentos de Factura de Venta/Nota de Debito
	
		cCposQuery := "% SF2.F2_FILIAL, SF2.F2_DOC, SF2.F2_SERIE, SF2.F2_CLIENTE, SF2.F2_LOJA, SF2.F2_ESPECIE, SF2.F2_EMISSAO, SF2.F2_HORA, SF2.F2_MOEDA,SF2.F2_NFREF,SF2.F2_SERREF, " //querry para las notas debitos y facturas de venta.
		cCposQuery += "  SF2.F2_VALMERC, SF2.F2_DESCONT, SF2.F2_VALBRUT, SF2.F2_MOTIVO, SA1.A1_NOME, SA1.A1_END, SA1.A1_MUN, SA1.A1_CEP, SA1.A1_CGC, SD2.D2_ITEM, "
		cCposQuery += "  SD2.D2_QUANT, SD2.D2_PRCVEN, SD2.D2_TOTAL, SD2.D2_DESC, SD2.D2_DOC, SD2.D2_SERIE, SD2.D2_CLIENTE, SD2.D2_NFORI, SD2.D2_LOJA, "
		cCposQuery += "  SD2.D2_COD, SD2.D2_TES, SB1.B1_UM, SB1.B1_COD, SB1.B1_DESC, SYA.YA_DESCR, " // CTO.CTO_SIMB,
		cCposQuery += "  SA1.A1_TIPDOC, SD2.D2_DESCON,SA1.A1_EST,SA1.A1_BAIRRO, SD2.D2_VALBRUT, SF2.F2_SERIE2,SA1.A1_PFISICA, SA1.A1_EST, SA1.A1_PAIS %"
		
		cCposFrom	:= "% " + RetSqlName("SF2") + " SF2, "
		cCposFrom	+= RetSqlName("SD2")+ " SD2, "
		cCposFrom	+= RetSqlName("SA1")+ " SA1, "
		cCposFrom	+= RetSqlName("SYA")+ " SYA, "
		cCposFrom	+= RetSqlName("SB1")+ " SB1 %"
	
		cWhere		:= "% SF2.F2_SERIE = '"+ cSerie +"' AND SF2.F2_DOC = '"+ cNumDoc +"' AND SF2.F2_CLIENTE = '"+ cCltProv +"' "
		cWhere		+= "  AND SF2.F2_LOJA = '"+ cTienda +"' AND SF2.F2_ESPECIE = '"+ cEspDoc +"' AND SF2.F2_CLIENTE = SD2.D2_CLIENTE "
		cWhere 	+= "  AND SF2.F2_LOJA = SD2.D2_LOJA AND SF2.F2_SERIE = SD2.D2_SERIE AND SF2.F2_DOC = SD2.D2_DOC "
		cWhere 	+= "  AND SF2.F2_ESPECIE = SD2.D2_ESPECIE AND SB1.B1_COD = SD2.D2_COD AND SA1.A1_COD = SF2.F2_CLIENTE "
		cWhere 	+= "  AND SA1.A1_LOJA = SF2.F2_LOJA AND  SYA.YA_CODGI = SA1.A1_PAIS " // CTO.CTO_MOEDA = SF2.F2_MOEDA AND
	
		cWhere		+= " AND SF2.F2_FILIAL = '"+cFilSF2+"'"
		cWhere		+= " AND SD2.D2_FILIAL = '"+cFilSD2+"'"
		cWhere		+= " AND SA1.A1_FILIAL = '"+cFilSA1+"'"
		cWhere		+= " AND SB1.B1_FILIAL = '"+cFilSB1+"'"
		cWhere		+= " AND SYA.YA_FILIAL = '"+cFilSYA+"'"

	
		If ( TcSrvType()=="AS/400" )
			cWhere		+="		 AND SD2.@DELETED@  = ' ' "
			cWhere		+="     AND SF2.@DELETED@  = ' ' "
			cWhere		+="		 AND SA1.@DELETED@  = ' ' "
			cWhere		+="		 AND SYA.@DELETED@  = ' ' "
			cWhere		+="     AND SB1.@DELETED@  = ' ' %"
		ELSE
			cWhere		+="     AND SD2.D_E_L_E_T_  = ' ' "
			cWhere		+="     AND SF2.D_E_L_E_T_  = ' ' "
			cWhere		+="     AND SA1.D_E_L_E_T_  = ' ' "
			cWhere		+="     AND SYA.D_E_L_E_T_  = ' ' "
			cWhere		+="     AND SB1.D_E_L_E_T_  = ' ' %"
		ENDIF
	
		BeginSql alias cAliasXML
			SELECT %exp:cCposQuery%
			FROM  %exp:cCposFrom%
			WHERE %exp:cWhere%
		EndSql
		TCSetField(cAliasXML,"F2_EMISSAO","D")
	
		dbSelectArea(cAliasXML)
		
		(cAliasXML)->(DbGoTop())
		
		While (cAliasXML )->(!Eof())
		
			cFchaEmis := 	SUBSTR(DTOS((cAliasXML)->F2_EMISSAO),0,4) + "-" +;
		             	SUBSTR(DTOS((cAliasXML)->F2_EMISSAO),5,2) + "-" +;
		             	SUBSTR(DTOS((cAliasXML)->F2_EMISSAO),7,2) + "T" +(cAliasXML)->F2_HORA+":00Z"
			
			cDocum		:= ALLTRIM(substr((cAliasXML)->F2_DOC,(nTamDoc-7),8))
			cDocument 	:= ALLTRIM((cAliasXML)->F2_DOC)
			cEspecie 	:= ALLTRIM((cAliasXML)->F2_ESPECIE)
			cDocR := (cAliasXML)->F2_NFREF
			cSerR := (cAliasXML)->F2_SERREF
			cProvR:= (cAliasXML)->F2_CLIENTE
			cLojR := (cAliasXML)->F2_LOJA
			cEspR := (cAliasXML)->F2_ESPECIE
			// Utilizadas Puntos de Entrada
			cDocPe	:= (cAliasXML)->F2_DOC
			cSerPE := (cAliasXML)->F2_SERIE
			cFilPE := (cAliasXML)->F2_FILIAL
			cCliPe	:= (cAliasXML)->F2_CLIENTE
			cLojPe	:= (cAliasXML)->F2_LOJA
			cEspPE	:= (cAliasXML)->F2_ESPECIE
			// Si A1_eST == ex Es Cliente extrangero, por tanto es documento de Exportación
			lDocEx		:= (alltrim((cAliasXML)->A1_EST) == "EX")
			cXML := '<?xml version="1.0" encoding="iso-8859-1"?>' + cCRLF
			cXML += '<DTE version="1.1.0" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="DTE_v1.0.xsd">'+ cCRLF
			cXML += '<Documento ID="' +  ALLTRIM((cAliasXML)->F2_SERIE2 + cDocum )+ '">'+ cCRLF
			cXML += '	<Encabezado>'+ cCRLF		
			cXML += '		<IdDoc>'+ cCRLF
			cXML += '			<Ambiente>'+ if(nAmbte == 1,"2","1")+'</Ambiente>'+ cCRLF
			cXML += '			<TipoEmision>NORMAL</TipoEmision>'+ cCRLF
			cXML += '			<ContenidoTC>'+ "" +'</ContenidoTC>'+ cCRLF
			cXML += '			<Tipo>'+ cTpDoc+'</Tipo>'+ cCRLF
			cXML += '			<Serie>'+ ALLTRIM((cAliasXML)->F2_SERIE2) +'</Serie>'+ cCRLF
			cXML += '			<Numero>'+ cDocum +'</Numero>'+ cCRLF
			cXML += '			<Estado>ORIGINAL</Estado>'+ cCRLF
			cXML += '		    <NumeroInterno>'+ (cAliasXML)->F2_DOC +'</NumeroInterno>'+ cCRLF
			cXML += '			<FechaEmis>'+ cFchaEmis +'</FechaEmis>'+ cCRLF
			cXML += '		</IdDoc>'+ cCRLF
		
			cXML += cEmiData
			// Cat 01 Tipos de Documento según el SUNAT Correspondencia TB vs XD
			If ! Empty((cAliasXML)->A1_TIPDOC)
				cTpDocRec := alltrim(fGetSX5("XD"+(cAliasXML)->A1_TIPDOC))
			EndIF		

			cXML += '		<Receptor>'+ cCRLF
			cXML += '			<DocRecep>'+ cCRLF
			cXML += '				<TipoDocRecep>'+ cTpDocRec +'</TipoDocRecep>'+ cCRLF
			cXML += '				<NroDocRecep>'+ iif(cTpDocRec $ "6",ALLTRIM((cAliasXML)->A1_CGC),IIF(lDocEx,"-",ALLTRIM((cAliasXML)->A1_PFISICA))) +'</NroDocRecep>'+ cCRLF
			cXML += '			</DocRecep>' + cCRLF
			cXML += '			<NmbRecep>' + RTRIM((cAliasXML)->A1_NOME) +'</NmbRecep>'+ cCRLF
			cXML += '			<DomFiscalRcp>'+ cCRLF
			cXML += '				<Calle>'+ (cAliasXML)->A1_END +'</Calle>'+ cCRLF
			cXML += '				<Departamento>'+fGetSX5("12"+(cAliasXML)->A1_EST) + '</Departamento>'+ cCRLF
			cXML += '				<Distrito>' + alltrim((cAliasXML)->A1_BAIRRO) + '</Distrito>'+ cCRLF
			cXML += '				<Ciudad>' + alltrim((cAliasXML)->A1_BAIRRO) + '</Ciudad>'+ cCRLF
			cXML += '				<Municipio>' + alltrim((cAliasXML)->A1_MUN) + '</Municipio>'+ cCRLF
			cXML += '				<Pais>' +  fgetPais(ALLTRIM((cAliasXML)->A1_PAIS)) + '</Pais>'+ cCRLF
			cXML += '				<CodigoPostal>' + (cAliasXML)->A1_CEP+ '</CodigoPostal>'+ cCRLF
			cXML += '				</DomFiscalRcp>'+ cCRLF			
			cXML += '		</Receptor>'+ cCRLF
			
			cXML += fGetTrans()
			aRImp		:= fGetMImp(,,.F.)	
			nValor := (cAliasXML)->F2_VALMERC
			nDesc  := (cAliasXML)->F2_DESCONT
			// Se obtiene código moneda ISO-4217 TABLA XF
			cMoneda := alltrim(fGetSX5("XF" + STR((cAliasXML)->F2_MOEDA,2)))
			
			cXML += '		<Totales>'+ cCRLF
			cXML += '			<Moneda>'+ cMoneda +'</Moneda>'+ cCRLF
			cXML += '			<SubTotal>'+ ALLTRIM(TRANSFORM((cAliasXML)->F2_VALMERC,cPict)) +'</SubTotal>'+ cCRLF
			cXML += '			<MntDcto>'+ ALLTRIM(STR((cAliasXML)->F2_DESCONT)) +'</MntDcto>'+ cCRLF
			cXml += '			<MntRcgo>0.00</MntRcgo>' + cCRLF
			cXML += '			<VlrPagar>'+ ALLTRIM(TRANSFORM((cAliasXML)->F2_VALBRUT,cPict)) +'</VlrPagar>'+ cCRLF
			cXML += '			<VlrPalabras>' + EXTENSO((cAliasXML)->F2_VALBRUT,.f.,(cAliasXML)->F2_MOEDA) + '</VlrPalabras>' + cCRLF
			cXML += '			<MontoPropina>0.00</MontoPropina>'+ cCRLF
			
			aImp := NFAEXmlImp(nTipDoc,(cAliasXML)->F2_CLIENTE + (cAliasXML)->F2_LOJA + (cAliasXML)->F2_DOC + (cAliasXML)->F2_SERIE,lDocEx,@lGrat)
			
			// Aqui van los submontos
			
			cXml += fGetSubTot((cAliasXML)->F2_CLIENTE + (cAliasXML)->F2_LOJA + (cAliasXML)->F2_DOC + (cAliasXML)->F2_SERIE,(cAliasXML)->F2_DESCONT,(cAliasXML)->F2_VALMERC,lDocEx,lGrat)
			//Termina área de submontos
				
			cXML += '		</Totales>'+ cCRLF
				
			For nA:=1 To Len(aImp)
				cXML += '		<Impuestos>'+ cCRLF
				cXML += '			<TipoImp>'+ aImp[Na][2] +'</TipoImp>'+ cCRLF
				cXML += '			<TasaImp>'+ Alltrim(aImp[Na][1]) +'</TasaImp>'+ cCRLF
				cXML += '			<MontoImp>'+ Alltrim(aImp[Na][5]) +'</MontoImp>'+ cCRLF
				cXML += '		</Impuestos>'+ cCRLF
			Next
		
			cXML += '	</Encabezado>'+ cCRLF
			cMotivo := Alltrim((cAliasXML)->F2_MOTIVO)
			While (cAliasXML)->(!Eof()) .and. cSerie ==(cAliasXML)->F2_SERIE .AND. cNumDoc ==(cAliasXML)->F2_DOC .AND. cEspDoc == (cAliasXML)->F2_ESPECIE
				
				cImpD := ""
				// Gen de imp detalle
				aImpDet := NFAEDetImp(nTipDoc,(cAliasXML)->D2_DOC+(cAliasXML)->D2_SERIE+(cAliasXML)->D2_CLIENTE+(cAliasXML)->D2_LOJA+(cAliasXML)->D2_COD+(cAliasXML)->D2_ITEM)
				If !lDocEx				
					For nC:=1 To Len(aImpDet)
						aExtImp := ExtImp(aImpDet[nC][1], (cAliasXML)->D2_TES)
						If len(aExtImp) > 0
							cImpD += '		<ImpuestosDet>'+ cCRLF
							cImpD += '			<TipoImp>'+ aExtImp[1][3] +'</TipoImp>'+ cCRLF
							cImpD += '			<CodTasaImp>'+ Alltrim(Str(val(aExtImp[1][2]))) +'</CodTasaImp>'+ cCRLF
							cImpD += '			<TasaImp>'+ Alltrim(aImpDet[nC][2]) +'</TasaImp>'+ cCRLF
							cImpD += '			<MontoBaseImp>'+ Alltrim(aImpDet[nC][3]) +'</MontoBaseImp>'+ cCRLF
							cImpD += '			<MontoImp>'+ Alltrim(aImpDet[nC][4]) +'</MontoImp>'+ cCRLF
							cImpD += '		</ImpuestosDet>'+ cCRLF
							nImp += Val(aImpDet[nC][4])
						EndIf
					Next					
					If len(aImpDet) == 0 // cuando la TES no tiene impuestos asociados
						aExtImp := ExtImp("0", (cAliasXML)->D2_TES,.F.)	
						If len(aExtImp) > 0
							cImpD += '		<ImpuestosDet>'+ cCRLF
							cImpD += '			<TipoImp>'+ aExtImp[1][3] +'</TipoImp>'+ cCRLF
							cImpD += '			<CodTasaImp>32</CodTasaImp>'+ cCRLF //--> Revisar este código con Daniel
							cImpD += '			<TasaImp>'+ Alltrim(STR(aExtImp[1][4])) +'</TasaImp>'+ cCRLF
							cImpD += '			<MontoBaseImp>0</MontoBaseImp>'+ cCRLF
							cImpD += '			<MontoImp>0</MontoImp>'+ cCRLF
							cImpD += '		</ImpuestosDet>'+ cCRLF
							nImp += 0
							
							// Solamente para operaciones gratuitas se genera este nodo							
							cSubImp := "		<SubMonto>" +  cCRLF
							cSubImp += "			<Tipo>NOO</Tipo>" +  cCRLF
							cSubImp += "			<MontoConcepto>" + ALLTRIM(TRANSFORM(nUnit,cPict)) + "</MontoConcepto>" +  cCRLF
							cSubImp += "		</SubMonto>" +  cCRLF
						EndIf
					EndIf
				Else // EXPORTACION
					aExtImp := ExtImp("0", (cAliasXML)->D2_TES,.T.)						
					If len(aExtImp) > 0
						cImpD += '		<ImpuestosDet>'+ cCRLF
						cImpD += '			<TipoImp>'+ aExtImp[1][3] +'</TipoImp>'+ cCRLF
						cImpD += '			<CodTasaImp>40</CodTasaImp>'+ cCRLF
						cImpD += '			<TasaImp>'+ Alltrim(sTR(aExtImp[1][4])) +'</TasaImp>'+ cCRLF
						cImpD += '			<MontoBaseImp>0</MontoBaseImp>'+ cCRLF
						cImpD += '			<MontoImp>0</MontoImp>'+ cCRLF
						cImpD += '		</ImpuestosDet>'+ cCRLF
						nImp += 0
					EndIf
				EndIf
				
				cPrcUnit	:= (cAliasXML)->D2_PRCVEN
				nQtdItem	:= (cAliasXML)->D2_QUANT
				cUmItem	:= Posicione("SAH",1,xFilial("SAH")+(cAliasXML)->B1_UM,"AH_COD_CO")		
				nUnit 		:= ((cAliasXML)->D2_TOTAL + (cAliasXML)->D2_DESCON)/(cAliasXML)->D2_QUANT
				cPrdDesc	:= (cAliasXML)->B1_DESC
				// pe permite personalizar, precio unitario sin impuestos, unidad de medida y cantidad 
				// 
				If ExistBlock("M485DETNF") .AND. cEspecie == "NF"
					aM485DET	:= ExecBlock("M485DETNF",.F.,.F.,{cFilPE,cDocPE,cSerPE,cEspPE,cCliPe,cLojPE,(cAliasXML)->D2_ITEM,(cAliasXML)->B1_COD})
				ElseIf cEspecie == "NDC" .and. ExistBlock("M485DNDC")
					aM485DET	:= ExecBlock("M485DNDC",.F.,.F.,{cFilPE,cDocPE,cSerPE,cEspPE,cCliPe,cLojPE,(cAliasXML)->D2_ITEM,(cAliasXML)->B1_COD})										
				EndIf
				If len(aM485DET) > 0	
					nPrcUnit	:= aM485DET[1]
					nQtdItem	:= aM485DET[2]
					cUmItem	:= aM485DET[3]
					nUnit		:= ((cAliasXML)->D2_TOTAL + (cAliasXML)->D2_DESCON)/nQtdItem
					cPrdDesc	:= aM485DET[4]
				EndIF
				
				cXML += '	<Detalle>'+ cCRLF
				cXML += '		<NroLinDet>'+ (cAliasXML)->D2_ITEM +'</NroLinDet>'+ cCRLF
				cXML += '		<CdgItem>'+ cCRLF
				cXML += '			<TpoCodigo>'+ cUmItem +'</TpoCodigo>'+ cCRLF
				cXML += '			<VlrCodigo>'+ (cAliasXML)->B1_COD +'</VlrCodigo>'+ cCRLF
				cXML += '		</CdgItem>'+ cCRLF
				cXML += '		<DscLang>ES</DscLang>'+ cCRLF
				cXML += '		<DscItem>'+ ALLTRIM(cPrdDesc) +'</DscItem>'+ cCRLF
				cXML += '		<QtyItem>'+ ALLTRIM(TRANSFORM(nQtdItem,cPict)) +'</QtyItem>'+ cCRLF
				cXML += '		<UnmdItem>' + cUmItem + '</UnmdItem>'+ cCRLF
				cXML += '		<PrcBrutoItem>'+ ALLTRIM(TRANSFORM(nPrcUnit + ((cAliasXML)->D2_DESCON/nQtdItem),cPict)) +'</PrcBrutoItem>'+ cCRLF
				IF nImp >0
					cXML += '		<PrcNetoItem>'+ ALLTRIM(TRANSFORM(nUnit + (nImp/nQtdItem) ,cPict)) +'</PrcNetoItem>'+ cCRLF
				Else
					cXML += '		<PrcNetoItem>'+ ALLTRIM(TRANSFORM(nUnit ,cPict)) +'</PrcNetoItem>'+ cCRLF
				EndIf
				cXML += '		<DescuentoMonto>'+ ALLTRIM(TRANSFORM((cAliasXML)->D2_DESCON,cPict)) +'</DescuentoMonto>'+ cCRLF
				/// Impuestos Detalle Item
				cXML += cImpD
				
				///
				cDocRef := (cAliasXML)->F2_NFREF
				cXML += '		<MontoBrutoItem>'	+ ALLTRIM(TRANSFORM((cAliasXML)->D2_TOTAL ,cPict)) +'</MontoBrutoItem>'+ cCRLF			
				cXML += '		<MontoNetoItem>'	+ ALLTRIM(TRANSFORM((cAliasXML)->D2_TOTAL ,cPict)) +'</MontoNetoItem>'+ cCRLF
				cXML += '		<MontoTotalItem>'	+ ALLTRIM(TRANSFORM((cAliasXML)->D2_TOTAL ,cPict)) +'</MontoTotalItem>'+ cCRLF
				cXML += cSubImp								
				cXML += '	</Detalle>'+ cCRLF
				(cAliasXML)->(dbskip())
			EndDo
			
			If cEspecie == "NDC"				
				cXml += getRef(cDocR,cSerR,cProvR,cLojR,cEspR,.F.,cMotivo)
			EndIf
			
			cXML += fCAE(cDocument,cFchaEmis)
			cXML += '	<TimeStamp>'+ cFchaEmis +'</TimeStamp>'+ cCRLF
			cXML += '</Documento>'+ cCRLF
			
			If cEspecie == "NDC"
				// Punto de Entrada para agregar campos personalizados Nota de Débito.
				If ExistBlock("M485NDC")
					cXML += ExecBlock("M485NDC",.F.,.F.,{cFilPE,cDocPE,cSerPE,cEspPE,cCliPe,cLojPE})
				EndIf
			Else 
				// Punto de Entrada para agregar campos personalizados Factura.
				If ExistBlock("M485NF") .AND. !lDocEx
					cXML += ExecBlock("M485NF",.F.,.F.,{cFilPE,cDocPE,cSerPE,cEspPE,cCliPe,cLojPE})
				EndIf
				If ExistBlock("M485NFE") .AND. lDocEx
					cXML += ExecBlock("M485NFE",.F.,.F.,{cFilPE,cDocPE,cSerPE,cEspPE,cCliPe,cLojPE})
				EndIf
			EndIf
			cXML += '</DTE>'+ cCRLF
		
		EndDo
		
		(cAliasXML)->(dbCloseArea())
		
	endif
	cXML := STRTRAN(cXML,"&", "&amp;") 
	RestArea(aArea)
return cXML

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ NFAEXmlImp ³ Autor ³ Jonathan Gonzalez   ³ Data ³ 12.01.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Obtiene impuestos de la Factura venta, Nta Deb. y Nta Cred.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ NFAEXmlImp(nTipDoc,cClave)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aImpsto                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ NFAEXMLPER                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp1:= Tip documento 0= Nta Cred. 1= Fact Venta/Nta Deb.  ³±±
±±³          ³ cExp2:= Clave de Factura, Nta Debito y Nta Credito.        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
static function NFAEXmlImp(nTipDoc,cClave,lExp,lGrat)
	Local nCont 	:= 0
	Local nI		:= 0
	Local nValImp	:= 0
	Local nPorImp	:= 0
	Local nBasImp	:= 0
	Local cCodImp	:= ""
	Local cCodTar	:= ""
	Local aArea 	:= getArea()
	Local aSFB		:= {'0'}
	Local aImpsto := {}
	Local cImp	:= ""
	
	
	Default lExp := .F. // Si es de exportacion
	dbSelectArea("SFB")
	dbSetOrder(1)
	Count to nCont

	SFB->(dbGotop())
	ProcRegua(nCont)

	While SFB->(!EOF())
		cImp := SFB->FB_CPOLVRO
		nPor := SFB->FB_ALIQ
		cCodImp := SFB->FB_CODIMP
		cCodTar := SFB->FB_CODTAR
		

		if(nTipDoc <= 0) //Documentos Nota de Credito
				nBasImp := POSICIONE("SF1",1,cfilSF1+cClave,"F1_BASIMP" +cImp)
				nValImp := POSICIONE("SF1",1,cfilSF1+cClave,"F1_VALIMP" +cImp)
		else
				nBasImp := POSICIONE("SF2",2,cfilSF2+cClave,"F2_BASIMP" +cImp)
				nValImp := POSICIONE("SF2",2,cfilSF2+cClave,"F2_VALIMP" +cImp)
		endif

		IF nBasImp > 0 .and. aScan(aSFB,{|x| x == cImp}) == 0 .and. SFB->FB_CLASSE == 'I'
			aAdd(aSFB,SFB->FB_CPOLVRO) 
			AADD(aImpsto,{TRANSFORM(nPor,"999.99"),ALLTRIM(cCodImp),ALLTRIM(cCodTar),TRANSFORM(nBasImp,"999999.99"),TRANSFORM(nValImp,"999999.99")})
		EndIF
		
		If lExp .and. SFB->FB_CODIGO == "IGV" .and. len(aImpsto) == 0
			AADD(aImpsto,{TRANSFORM(nPor,"999.99"),ALLTRIM(cCodImp),ALLTRIM(cCodTar),TRANSFORM(nBasImp,"999999.99"),TRANSFORM(nValImp,"999999.99")})
			Exit				
		EndIf
		SFB->(dbSkip())
		nBasImp:= 0
		nValImp:=0
	EndDo
	
	SFB->(dbCloseArea())
	
	If len(aImpsto) == 0 .and. !lExP
		IF SFB->(DbSeek(xFilial("SFB") + "IGV"))
			lGrat := .T.
			AADD(aImpsto,{TRANSFORM(SFB->FB_ALIQ,"999.99"),ALLTRIM(ALLTRIM(SFB->FB_CODIMP)),ALLTRIM(SFB->FB_CODTAR),TRANSFORM(0,"999999.99"),TRANSFORM(0,"999999.99")})
		EndIf
	EndIf 
	
	RestArea(aArea)
return aImpsto

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ NFAEDetImp ³ Autor ³ Jonathan Gonzalez   ³ Data ³ 12.01.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Obtiene el detalle de los impuestos de la Factura venta,   ³±±
±±³          ³ Nta Deb. y Nta Cred.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ NFAEDetImp(nTipDoc,cClave)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aImp2                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ NFAEXMLPER                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp1:= Tip documento 0= Nta Cred. 1= Fact Venta/Nta Deb.  ³±±
±±³          ³ cExp2:= Clave de Factura, Nta Debito y Nta Credito.        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
static function NFAEDetImp(nTipDoc,cClave)
	Local nCont 	:= 0
	Local nI		:= 0
	Local nValImp	:= 0
	Local nPorImp	:= 0
	Local nBasImp	:= 0
	Local aArea 	:= getArea()
	Local aSFB		:= {'0'}
	Local aImp2   := {}
	Local cImp		:= ""

	dbSelectArea("SFB")
	dbSetOrder(1)
	Count to nCont

	SFB->(dbGotop())
	ProcRegua(nCont)

	While SFB->(!EOF())
		cImp := SFB->FB_CPOLVRO
		nPor := SFB->FB_ALIQ
		
		if(nTipDoc <= 0)
				nBasImp := POSICIONE( "SD1" , 1 , cFilSD1+cClave , "D1_BASIMP" + cImp )
				nValImp := POSICIONE( "SD1" , 1 , cFilSD1+cClave , "D1_VALIMP" + cImp )
		else
				nBasImp := POSICIONE( "SD2" , 3 , cFilSD2+cClave , "D2_BASIMP" + cImp )
				nValImp := POSICIONE( "SD2" , 3 , cFilSD2+cClave , "D2_VALIMP" + cImp )
		endif

		IF nBasImp > 0 .and. aScan(aSFB,{|x| x == cImp}) == 0 .AND. SFB->FB_CLASSE == 'I'
			aAdd(aSFB,SFB->FB_CPOLVRO)
			AADD( aImp2 , { SFB->FB_CPOLVRO , TRANSFORM(nPor,"999.99") , TRANSFORM(nBasImp,"999999.99") , TRANSFORM(nValImp,"999999.99") } )
		EndIF

		SFB->(dbSkip())
		nBasImp := 0
		nValImp := 0
	EndDo

	SFB->(dbCloseArea())
	RestArea(aArea)
return aImp2

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ExtImp     ³ Autor ³ Guadalupe Santacruz ³ Data ³ 06.03.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Obtiene el Codigo de la tasa y el codigo del impuesto segun³±±
±±³          ³ SRI de acuerdo a la TES de los items de la Factura,  Nta   ³±±
±±³          ³ Deb. y Nta Cred.                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExtImp(nNumImp, cTES)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aImpuestos                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ NFAEXMLPER                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp1:= Numero base del impuesto                           ³±±
±±³          ³ cExp2:= TES del impuesto.                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
static function ExtImp(nNumImp, cTES, lEx)
	Local aImpuestos:={}      
	Local cNumImp := alltrim(nNumImp)
	Default lEx := .F.
	
		SFC->(DBSETORDER(1))
		SFB->(DBSETORDER(1))
		
		If !lEx
			IF SFC->(DbSeek(xFilial("SFC") + cTES))
				While !(SFC->(Eof())) .And. SFC->FC_TES == cTes
					IF SFB->(DbSeek(xFilial("SFB") + SFC->FC_IMPOSTO))
						IF alltrim(cNumImp)==alltrim(SFB->FB_CPOLVRO) .and. SFB->FB_CLASSE =='I'
							aadd(aImpuestos,{ SFB->FB_CODIGO , SFB->FB_CODTAR,ALLTRIM(SFB->FB_CODIMP)})
						exit
						EndIf
					ENDIF
					SFC->(DBSKIP())
				ENDDO
			ENDIF
		EndIf
		If len(aImpuestos) == 0 //.and. lEx 
			IF SFB->(DbSeek(xFilial("SFB") + "IGV"))
				aadd(aImpuestos,{ SFB->FB_CODIGO , SFB->FB_CODTAR,ALLTRIM(SFB->FB_CODIMP),SFB->FB_ALIQ})
			EndIf
		EndIf 
return aImpuestos

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ getRef     ³ Autor ³ Mayra.Camargo       ³ Data ³ 02.07.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Obtiene los documentos ligados a la NCC|NDC según corres-  ³±±
±±³          ³ ponda en SE5                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ getRef(ExpC01,ExpC02,ExpC03,ExpC04,ExpC05)                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aImpuestos                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ NFAEXMLPER                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC01:= Numero documento                                  ³±±
±±³          ³ ExpC02:= Serie del Documento                               ³±±
±±³          ³ ExpC03:= Proveedor                                         ³±±
±±³          ³ ExpC04:= Tienda                                            ³±±
±±³          ³ ExpC05:= Especie del documento (NCC/NDC)                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function getRef(cDoc,cDocSerie,cProv,cTienda,cEspecie,lSE5,cMotivo,cTipRef)
	Local aArea	:= getArea()
	Local cRet 	:= ""
	Local aFac  	:= {}
	Local cClave	:= ""
	Local nI		:= 0
	Local cNF		:= ""
	Local cPar	:= Space(TamSx3("E5_PARCELA")[1])
	Local cFech	:= ""
	Local nTamDoc:= Tamsx3("F2_DOC")[1]
	Local cNFac	:= ""
	Local cHora	:= "00:00:00"
	Local cTabSF2:= getNextAlias()
	Local cEspNF := "NF%"
	Local aSFp	:= {}
	Local cPto	:= ""
	Local cEst	:= ""
	Local aRet	:= {}
	Local nK		:= 0
	Local cTabPref := "SF2"
	Local cPrefijo := "F2_"
	Local cTipoDoc := "01"
	Local cEspRef := "NF"
	
	default lSE5 := .F.
	default cTipRef := "1"
	
	If Alltrim(cEspecie) = "NCC"
		cTipoDoc := "01"
		cClave := cDocSerie + cDoc + cPar+ alltrim(cEspecie) + cTienda 
		If lSE5
			dbSelectArea("SE5")
			SE5->(dbSetOrder(10))
		
			If SE5->(dbSeek( xFilial("SE5") + cClave,.T.))
			
				While SFB->(!EOF()) .and. alltrim(cClave) $ SE5->E5_DOCUMEN .and. SE5->E5_TIPODOC='CP' .and. SE5->E5_MOTBX='CMP'	.and. SE5->E5_FILIAL == xFilial("SE5")		
				
					aAdd(aFac,{SE5->E5_PREFIXO	,;	// Serie
								SE5->E5_NUMERO	,;	// Documento
								SE5->E5_TIPO		,;	// Especie
								SE5->E5_CLIFOR	,;	// Proveedor
								SE5->E5_LOJA		})	// Tienda 
					SE5->(dbSkip())				
				EndDo
			EndIf
		Else
			aAdd(aFac,{cDocSerie	,;	// Serie
							cDoc	,;	// Documento
							cEspecie	,;	// Especie
							cProv	,;	// Proveedor
							cTienda})	// Tienda 
		EndIF	
		For nI:= 1 to len(aFac)
		
			cNF := xFilial("SF2") + aFac[nI,2] + aFac[nI,1] + aFac[nI,4] + aFac[nI,5]
			dbSelectArea("SF2")
			SF2->(dbSetOrder(1))
			
			If SF2->(dbSeek(cNF))
				
				If ! Empty(SF2->F2_HORA)
					If len(alltrim(SF2->F2_HORA)) == 5
						cHora := SF2->F2_HORA + ":00"
					Else
						cHora := SF2->F2_HORA
					EndIF
				EndIF
				cTipoDoc := IIF(sUBSTR(SF2->F2_SERIE2,1,1) $ "F", '01','03')
				cFech := SUBSTR(DTOS(SF2->F2_EMISSAO),0,4) + "-" +;
						  SUBSTR(DTOS(SF2->F2_EMISSAO),5,2) + "-" +;
						  SUBSTR(DTOS(SF2->F2_EMISSAO),7,2) + "T" + cHora +"Z"
				cNFac := substr(SF2->F2_DOC,(nTamDoc-8),9)

				aADD(aRet,{cEst	,;
							SF2->F2_SERIE2 	,;
							cNFac				,;
							cFech				})
			EndIF
		Next		
	ElseIf alltrim(cEspecie) == "NDC"
		cNF := xFilial(cTabPref) + cDoc + cDocSerie + cProv + cTienda  
		cEspNF := cEspRef + "%"
		If aLLTRIM(cEspRef) == "NF"
			cTabPref := "SF2"
			cTipoDoc := "01"
			BEGINSQL ALIAS cTabSF2
				SELECT  *
				FROM %TABLE:SF2% SF2
				WHERE F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA=%EXP:CNF%
				AND F2_ESPECIE LIKE %EXP:CESPNF%
				AND SF2.%NOTDEL%			
			ENDSQL
		
			TCSetField(cTabSF2,"F2_EMISSAO","D")
		Else
			cTabPref := "SF1"
			cTipoDoc := "07"
			cPrefijo := "F1_"
			BEGINSQL ALIAS cTabSF2
				SELECT  *
				FROM %TABLE:SF1% SF1
				WHERE F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA=%EXP:CNF%
				AND F1_ESPECIE LIKE %EXP:CESPNF%
				AND SF1.%NOTDEL%
			ENDSQL
		
			TCSetField(cTabSF2,"F1_EMISSAO","D")
		EndIf

		dbSelectArea(cTabSF2)
	
		(cTabSF2)->(DbGoTop())
		
		cTipoDoc := iif(aLLTRIM(cEspRef) == "NF",'01','07')
		
		while (cTabSF2 )->(!Eof())
			If ! Empty((cTabSF2 )->&(CPrefijo + "HORA"))
				If len(alltrim((cTabSF2 )->&(CPrefijo + "HORA"))) == 5
					cHora := (cTabSF2 )->&(CPrefijo + "HORA") + ":00"
				Else
					cHora := (cTabSF2 )->&(CPrefijo + "HORA")
				EndIF
			EndIF
			cFech := SUBSTR(DTOS((cTabSF2 )-> &(cPrefijo + "EMISSAO")),0,4) + "-" +;
					  SUBSTR(DTOS((cTabSF2 )->&(cPrefijo + "EMISSAO")),5,2) + "-" +;
					  SUBSTR(DTOS((cTabSF2 )->&(cPrefijo + "EMISSAO")),7,2) + "T" + cHora +"Z"
			
			cNFac := substr((cTabSF2 )->&(cPrefijo + "DOC"),(nTamDoc-7),8)
			cTipoDoc := IIF(sUBSTR((cTabSF2 )->&(cPrefijo+"SERIE2"),1,1) $ "F", '01','03')
			aADD(aRet,{ 					,;
						(cTabSF2 )->&(CPrefijo + "SERIE2") 					,;
						cNFac				,;
						cFech				})
			(cTabSF2 )->(dbSkip())
		EndDo
		(cTabSF2 )->(dbCloseArea())
	EndIf

	For nK := 1 to len (aRet)
		cRet += '	<Referencia>'+ cCRLF
		cRet += '		<NroLinRef>'+ alltrim(STR(nK))+'</NroLinRef>'+ cCRLF
		cRet += '		<TpoDocRef>' + cTipoDoc + '</TpoDocRef>'+ cCRLF
		cRet += ' 		<SerieRef>' + aRet[nK,2] + '</SerieRef>' + cCRLF
		cRet += '		<NumeroRef>'+ ALLTRIM(STR(VAL(aRet[nK,3]))) + '</NumeroRef>'+ cCRLF
		cRet += '		<FechaRef>' + aRet[nK,4] + '</FechaRef>'+ cCRLF
		cRet += ' 		<CodRef>' + cTipRef + '</CodRef>' + cCRLF
		cRet += '		<RazonRef>' + cMotivo + '</RazonRef>'+ cCRLF
		cRet += '	</Referencia>'+ cCRLF			
	Next			

	RestArea(aArea)
	
Return cRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ getEmisor()| Autor ³ Mayra Camargo       ³ Data ³ 12.01.16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Genera elemento Emisor a partir de datos del sigamat       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ getEmisor()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ cRet                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ NFAEXMLPER                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function getEmisor()
	local cXML			:= ""
	local cRFC		:= RTRIM(SM0->M0_CGC)
	local cNome		:= RTRIM(SM0->M0_NOME)
	local cNomeCom	:= RTRIM(SM0->M0_NOMECOM)
	local cEndent		:= RTRIM(SM0->M0_ENDENT)
	Local cDepto		:= RTRIM(SM0->M0_CIDENT)
	Local cCp			:= RTRIM(SM0->M0_CEPENT)
	Local cPais		:= "PE"//"604" según ISO 3666-1 ADMITIDO POR SUNAT PARA PERÚ DEBE SER PE
	
	cXML += '		<Emisor>'+ cCRLF
	cXML += '			<TipoContribuyente></TipoContribuyente>'+ cCRLF
	cXML += '			<RegimenContable></RegimenContable>'+ cCRLF
	cXML += '			<IDEmisor>'+ cRFC +'</IDEmisor>'+ cCRLF
	cXML += '			<NmbEmisor>'+ cNome +'</NmbEmisor>'+ cCRLF
	cXML += '			<NombreEmisor>'+ cCRLF
	cXML += '				<PrimerNombre>'+ cNomeCom +'</PrimerNombre>'+ cCRLF
	cXML += '			</NombreEmisor>'+ cCRLF
	cXML += '			<FechaInicioActividades>2016-01-01</FechaInicioActividades>'+ cCRLF
	cXML += '			<DomFiscal>'+ cCRLF
	cXML += '				<Calle>'+ cEndent +'</Calle>'+ cCRLF
	cXML += '				<Departamento>'+ cDepto + '</Departamento>'+ cCRLF
	cXML += '				<Distrito>' + cDepto + '</Distrito>'+ cCRLF
	cXML += '				<Ciudad>' + cDepto + '</Ciudad>'+ cCRLF
	cXML += '				<Municipio>' + cDepto+ '</Municipio>'+ cCRLF
	cXML += '				<Pais>' + cPais + '</Pais>'+ cCRLF
	cXML += '				<CodigoPostal>' + cCP+ '</CodigoPostal>'+ cCRLF
	cXML += '			</DomFiscal>'+ cCRLF
	cXML += '			<LugarExped>'+ cCRLF
	cXML += '				<Calle>'+ cEndent+'</Calle>'+ cCRLF		
	cXML += '			</LugarExped>'+ cCRLF
	cXML += '		</Emisor>'+ cCRLF

Return cXML
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fCAE()     ³ Autor ³ Mayra Camargo       ³ Data ³ 12.01.16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Genera elemento CAE                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fCAE()                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ cRet                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ NFAEXMLPER                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function fCAE(cDocument,cFechaEmis)
	Local cXML := ""
	
	cXML += '	<CAE>'+ cCRLF
	cXML += '		<Tipo>String</Tipo>'+ cCRLF
	cXML += '		<NumeroInicial>'+ cDocument +'</NumeroInicial>'+ cCRLF
	cXML += '		<NumeroFinal>'+ cDocument +'</NumeroFinal>'+ cCRLF
	cXML += '		<NroResolucion>'+ cDocument +'</NroResolucion>'+ cCRLF
	cXML += '		<FechaResolucion>'+ substr(cFechaEmis,1,10) +'</FechaResolucion>'+ cCRLF
	cXML += '	</CAE>'+ cCRLF

Return cXML

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fGetTrans()³ Autor ³ Mayra Camargo       ³ Data ³ 12.01.16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Genera elemento Transportista                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fGetTrans()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ cRet                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ NFAEXMLPER                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fGetTrans()
	Local cXML := ""
	cXML += '		<Transporte>'+ cCRLF
	cXML += '			<MedioTransporte>'+ cCRLF
	cXML += '			<MetodoTransp>MetodoTransp</MetodoTransp>'+ cCRLF
	cXML += '			</MedioTransporte>'+ cCRLF
	cXML += '		</Transporte>'+ cCRLF
Return cXML

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fGetSX5    ³ Autor ³ Mayra Camargo       ³ Data ³ 12.01.16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Obtiene Descripción de item en SX5                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fGetSX5(cClave), donde CClave = tabla en SX5               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ cRet                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ NFAEXMLPER                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fGetSX5(cClave)
	Local cRet := ""
	cRET := POSICIONE("SX5",1,XFILIAL("SX5")+cClave,"X5_DESCSPA")
Return cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fGetSubTot ³ Autor ³ Jonathan Gonzalez   ³ Data ³ 12.01.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Obtiene impuestos de la Factura venta, Nta Deb. y Nta Cred.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fGetSubTot(nTipDoc,cClave)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ cRet                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ NFAEXMLPER                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp1:= Tip documento 0= Nta Cred. 1= Fact Venta/Nta Deb.  ³±±
±±³          ³ cExp2:= Clave de Factura, Nta Debito y Nta Credito.        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fGetSubTot(cClave,nDescont,nValMerc,lEx,lGrat)
	
	Local cRET := ""
	Local cValMEr := alltrim(Transform(nValMerc,cPict))
	Default lEx := .F.
	Default lGrat := .F.
	
	// Ventas Gravadas
	cRet += "			<TotSubMonto>"    + cCRLF
	cRet += "				<Tipo>1001</Tipo> " + cCRLF           
	cRet += "				<MontoConcepto>"+ IIF(lEx,"0.00",IIF(lGrat,"0.00",cValMer)) +"</MontoConcepto>" + cCRLF
 	cRet += "			</TotSubMonto>"+ cCRLF
 	
	// Operaciones Inafectas
	cRet += "			<TotSubMonto>"    + cCRLF
	cRet += "				<Tipo>1002</Tipo> " + cCRLF           
	cRet += "				<MontoConcepto>"+ IIF(lEx,cValMer,"0.00")+"</MontoConcepto>" + cCRLF
 	cRet += "			</TotSubMonto>"+ cCRLF
	
	// Ventas Exoneradas
	cRet += "			<TotSubMonto>"    + cCRLF
	cRet += "				<Tipo>1003</Tipo> " + cCRLF           
	cRet += "				<MontoConcepto>0.00</MontoConcepto>" + cCRLF
 	cRet += "			</TotSubMonto>"+ cCRLF
	
	// Subtotal Operaciones Gratuitas
	cRet += "			<TotSubMonto>"    + cCRLF
	cRet += "				<Tipo>1004</Tipo> " + cCRLF           
	cRet += "				<MontoConcepto>" + IIF(lGrat,cValMer,"0.00") + "</MontoConcepto>" + cCRLF
 	cRet += "			</TotSubMonto>"+ cCRLF
		
	// Subtotal de Venta	
	cRet += "			<TotSubMonto>" + cCRLF
	cRet += "				<Tipo>1005</Tipo>" + cCRLF
	cRet += "				<MontoConcepto>" + alltrim(Transform(nValMerc,"9999999.99")) + "</MontoConcepto>"+ cCRLF
	cRet += "			</TotSubMonto>" + cCRLF
		
	IF nDescont > 0
		cRet += "			<TotSubMonto>" + cCRLF
		cRet += "				<Tipo>2005</Tipo>" + cCRLF
		cRet += "				<MontoConcepto>" + Transform(nDescont,"9999999.99") + "</MontoConcepto>"+ cCRLF
		cRet += "			</TotSubMonto>" + cCRLF
	EndIF
	
Return cRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fGetMImp   ³ Autor ³ Jonathan Gonzalez   ³ Data ³ 12.01.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Obtiene impuestos de la Factura venta, Nta Deb. y Nta Cred.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fGetMImp(nTipDoc,cClave)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aImpsto                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ NFAEXMLPER                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp1:= Tip documento 0= Nta Cred. 1= Fact Venta/Nta Deb.  ³±±
±±³          ³ cExp2:= Clave de Factura, Nta Debito y Nta Credito.        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
static function fGetMImp(cClave,cTipo,lret)
	Local nCont 		:= 0
	Local nI			:= 0
	Local nValImp		:= 0
	Local nPorImp	:= 0
	Local nBasImp	:= 0
	Local cCodImp	:= ""
	Local cCodTar	:= ""
	Local aArea 	:= getArea()
	Local aSFB		:= {'0'}
	Local aImpsto := {}
	Local cImp	:= ""
	Local cTpImp	:= ""
	DEFAULT cClave := ""
	Default cTipo = ""
	Default lret :=.F.
	If !lRet //Habilita la función
		dbSelectArea("SFB")
		dbSetOrder(1)
		Count to nCont
	
		SFB->(dbGotop())
		ProcRegua(nCont)
	
		While SFB->(!EOF())
			cImp := SFB->FB_CPOLVRO
			nPor := SFB->FB_ALIQ
			cCodImp := SFB->FB_CODIMP
			cCodTar := SFB->FB_CODTAR
	
			cTpImp  := SFB->FB_CLASSE
			nBasImp := POSICIONE("SF3",4,xFilial("SF3")+cClave,"F3_BASIMP" +cImp)
			nValImp := POSICIONE("SF3",4,xFilial("SF3")+cClave,"F3_VALIMP" +cImp)
	
			IF nBasImp > 0 .and. aScan(aSFB,{|x| x == cImp}) == 0 .and. SFB->FB_CLASSE == cTipo
				aAdd(aSFB,SFB->FB_CPOLVRO)
				AADD(aImpsto,{cTpImp,TRANSFORM(nBasImp,"999999.99"),TRANSFORM(nValImp,"999999.99")})
			EndIF
	
			SFB->(dbSkip())
			nBasImp:= 0
			nValImp:=0
		EndDo
	
		SFB->(dbCloseArea())
		RestArea(aArea)
	EndIf
return aImpsto

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fgetPais   ³ Autor ³ Jonathan Gonzalez   ³ Data ³ 12.01.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Obtiene COD PAIS DE iso 3666-1 alfa 2                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fgetPais()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ cRet                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ NFAEXMLPER                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fgetPais(cCodPais)
	Local cCodISO := "PE"
	
	If cCodPais == "158"
		cCodISO := 'CL'
	ElseIf cCodPais == '493'
		cCodISO := 'MX'
	ElseIf cCodPais == '063'
		cCodISO := 'AR'
	ElseIf cCodPais == '105'
		cCodISO := 'BR'
	ElseIf cCodPais == '169'
		cCodISO := 'CO'
	ElseIf cCodPais == '097'
		cCodISO := 'BO'
	ElseIf cCodPais == '239'
		cCodISO := 'EC'
	ElseIf cCodPais == '249'
		cCodISO := 'US'
	EndIf
	
Return cCodIso