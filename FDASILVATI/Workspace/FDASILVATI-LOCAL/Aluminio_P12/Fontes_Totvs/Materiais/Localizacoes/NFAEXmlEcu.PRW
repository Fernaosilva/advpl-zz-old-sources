#include "Protheus.ch"
#include "rwmake.ch"
#INCLUDE "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NFAEXmlEcu  ³ Autor ³ Jonathan Gonzalez     ³ Data ³ 12.01.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Esta rutina permite generar una cadena de caracteres que     ³±±
±±³          ³ define un XML el cual contiene los datos correspondientes    ³±±
±±³          ³ al documento electronico solicitado (Fact. Venta, Nta debito ³±±
±±³          ³ y Nta credito) segun el esquema DTE_v1, que sera trasmitido  ³±±
±±³          ³ a TSS para su envio a traves de Signature.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ NFAEXmlEcu(ExpN1,ExpC2,ExpC3,ExpC4,ExpC5,ExpC6,ExpN7)        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Tipo de documento 0= Nta Cred. 1= Fact Venta/Nta Deb.³±±
±±³          ³ ExpC2 = Serie del documento.                                 ³±±
±±³          ³ ExpC3 = Cod. Cliente / Proveedor.                            ³±±
±±³          ³ ExpC4 = Codigo de la tiente (Cliente/Proveedor).             ³±±
±±³          ³ ExpC5 = Numero documento.                                    ³±±
±±³          ³ ExpC6 = Especie de documento (NCC,NDC,NF).                   ³±±
±±³          ³ ExpN7 = Ambte confg. en TSS 1 = Homologacion 2 = Produccion  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA485                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador   ³ Data   ³ BOPS/FNC  ³  Motivo da Alteracao                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ M.Camargo    ³12/06/15³PCREQ-4087 ³Se corrige xml para que envie        ³±±
±±³              ³        ³           ³fb_codimp.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ M.Camargo    ³07/07/15³PCREQ-4087 ³Se implementa referencias para NDC/  ³±±
±±³              ³        ³           ³NCC.                                 ³±±
±±³ M.Camargo    ³07/07/15³PCREQ-4087 ³Modificacion totales y total x item  ³±±
±±³              ³        ³           ³segun pruebas con el SRI.            ³±±
±±³ M.Camargo    ³07/07/15³PCREQ-4087 ³Modificacion totales y total para NDC³±±
±±³              ³        ³           ³y NumAut/FecAut                      ³±±
±±³ M.Camargo    ³07/07/15³PCDEF-49738³mod. nodo referencias NDC/NCC. Cambio³±±
±±³              ³        ³           ³nombres PE                           ³±±
±±³ M.Camargo    ³24/08/15³TTDVWI     ³Picture para facturas de millones    ³±±
±±³              ³        ³           ³función ExtImp                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NFAEXmlEcu (nTipDoc, cSerie, cCltProv, cTienda, cNumDoc, cEspDoc, nAmbte)

Local aArea	:= GetArea()
Local cCRLF	:= (chr(13)+chr(10) )
Local cXML		:= ''
Local aImp		:= {}
Local aImpDet	:= {}
Local aExtImp := {}
Local nA		:= 0
Local nC		:= 0
Local cFchaEmis := ""
Local cDocument := ""
Local cDocRef   := ""
Local cDocum    := ""
Local cEstabl   := ""
Local cPtoEmi   := ""
Local cMotivo   := ""
Local cEspecie  := ""
Local nValor    := 0
Local nDesc     := 0
Local cTpCont		:= ALLTRIM(GETMV("MV_SIGNTCO")) 
Local aDatSFP		:= {}
//emisor
local cRFC		:= RTRIM(SM0->M0_CGC)
local cNome		:= RTRIM(SM0->M0_NOME)
local cNomeCom	:= RTRIM(SM0->M0_NOMECOM)
local cEndent		:= RTRIM(SM0->M0_ENDENT)

Local cTpDocRec := ""

//Variables Query
Local cCposQuery	:= ""
Local cCposFrom	:= ""
Local cWhere		:= ""
Local cAliasXML	:= "QRYXML"
Local aRef		:= {}
Local nK			:= 0
Local cFecRef		:= ""
Local nUnit		:= 0

Private nTamDoc := TamSX3("F1_DOC")[1]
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
Private cPict	:= "999999999999999999.99"

if(nTipDoc <= 0) //Documentos Nota de Credito

	cCposQuery := "% SF1.F1_FILIAL, SF1.F1_FORNECE, SF1.F1_LOJA, SF1.F1_ESPECIE, SF1.F1_SERIE, SF1.F1_DOC, SF1.F1_EMISSAO, SF1.F1_HORA, SF1.F1_MOEDA, " //querry para las notas credito
	cCposQuery += "  SF1.F1_VALMERC, SF1.F1_DESCONT, SF1.F1_VALBRUT, SA1.A1_NOME, SA1.A1_END, SA1.A1_MUN, SA1.A1_CEP, SA1.A1_CGC, SB1.B1_UM, "
	cCposQuery += "  SB1.B1_COD, SB1.B1_DESC, SD1.D1_ITEM, SD1.D1_QUANT, SD1.D1_TOTAL, SD1.D1_VUNIT, SD1.D1_DESC, SD1.D1_TES, SD1.D1_NFORI, "
	cCposQuery += "  SD1.D1_DOC, SD1.D1_SERIE, SD1.D1_FORNECE, SD1.D1_LOJA, SD1.D1_COD, SF1.F1_TIPO, SYA.YA_DESCR,  " //  CTO.CTO_SIMB,
	cCposQuery += "  SF1.F1_MOTIVO,SA1.A1_TIPDOC,SD1.D1_VALDESC, SD1.D1_SERIORI  %"

	cCposFrom	:= "% " + RetSqlName("SF1") + " SF1, "
	cCposFrom	+= RetSqlName("SD1")+ " SD1, "
	cCposFrom	+= RetSqlName("SA1")+ " SA1, "
	//cCposFrom	+= RetSqlName("CTO")+ " CTO, "
	cCposFrom	+= RetSqlName("SYA")+ " SYA, "
	cCposFrom	+= RetSqlName("SB1")+ " SB1 %"

	cWhere		:= "% SF1.F1_FORNECE = '"+ cCltProv +"' AND SF1.F1_LOJA = '"+ cTienda +"' AND SF1.F1_SERIE = '"+ cSerie +"'   "
	cWhere		+= "  AND SF1.F1_DOC = '"+ cNumDoc +"' AND SF1.F1_ESPECIE = '"+ cEspDoc +"' AND SF1.F1_FORNECE = SD1.D1_FORNECE   "
	cWhere 	+= "  AND SF1.F1_LOJA = SD1.D1_LOJA AND SF1.F1_SERIE = SD1.D1_SERIE AND SF1.F1_DOC = SD1.D1_DOC AND SA1.A1_COD = SF1.F1_FORNECE "
	cWhere 	+= "  AND SA1.A1_LOJA = SF1.F1_LOJA AND SF1.F1_ESPECIE = SD1.D1_ESPECIE AND SB1.B1_COD = SD1.D1_COD " //AND CTO.CTO_MOEDA = SF1.F1_MOEDA  "
	cWhere		+= "  AND SYA.YA_CODGI = SA1.A1_PAIS "

	cWhere		+= " AND SF1.F1_FILIAL = '"+cfilSF1+"'"
	cWhere		+= " AND SD1.D1_FILIAL = '"+cFilSD1+"'"
	cWhere		+= " AND SA1.A1_FILIAL = '"+cFilSA1+"'"
	//cWhere		+= " AND CTO.CTO_FILIAL = '"+cFilCTO+"'"
	cWhere		+= " AND SYA.YA_FILIAL = '"+cFilSYA+"'"
	cWhere		+= " AND SB1.B1_FILIAL = '"+cFilSB1+"'"

	If ( TcSrvType()=="AS/400" )
		cWhere		+="     AND SF1.@DELETED@  = ' ' "
		cWhere		+="		 AND SD1.@DELETED@  = ' ' "
		cWhere		+="		 AND SA1.@DELETED@  = ' ' "
		//cWhere		+="		 AND CTO.@DELETED@  = ' ' "
		cWhere		+="		 AND SYA.@DELETED@  = ' ' "
		cWhere		+="     AND SB1.@DELETED@  = ' ' %"
	ELSE
		cWhere		+="     AND SF1.D_E_L_E_T_  = ' ' "
		cWhere		+="     AND SD1.D_E_L_E_T_  = ' ' "
		cWhere		+="     AND SA1.D_E_L_E_T_  = ' ' "
		//cWhere		+="     AND CTO.D_E_L_E_T_  = ' ' "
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
	
	cFchaEmis := 	SUBSTR(DTOS((cAliasXML)->F1_EMISSAO),0,4) + "-" +;
					SUBSTR(DTOS((cAliasXML)->F1_EMISSAO),5,2) + "-" +;
					SUBSTR(DTOS((cAliasXML)->F1_EMISSAO),7,2) + "T" +(cAliasXML)->F1_HORA+"Z"
		cDocum    := ALLTRIM(substr((cAliasXML)->F1_DOC,/*5*/(nTamDoc-8),9))
		cDocument := (cAliasXML)->F1_DOC
		
		aDatSFP := GetSFP((cAliasXML)->F1_FILIAL)
		
		If len(aDatSFP) > 0
			cEstabl := aDatSFP[1,1]
			cPtoEmi := aDatSFP[1,2]
		EndIf
		
		
		cXML := '<?xml version="1.0" encoding="iso-8859-1"?>' + cCRLF
		cXML += '<DTE version="1.1.0" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="DTE_v1.0.xsd">'+ cCRLF
		cXML += '<Documento ID="comprobante">'+ cCRLF
		cXML += '<Encabezado>'+ cCRLF
	
		cXML += '<IdDoc>'+ cCRLF
		cXML += '<Ambiente>'+ if(nAmbte == 1,"2","1")+'</Ambiente>'+ cCRLF
		cXML += '<TipoEmision>'+ "1" +'</TipoEmision>'+ cCRLF
		cXML += '<ContenidoTC>'+ "" +'</ContenidoTC>'+ cCRLF
		cXML += '<Tipo>'+ if(ALLTRIM((cAliasXML)->F1_ESPECIE)=="NCC","04","") +'</Tipo>'+ cCRLF
		cXML += '<Serie>'+ ALLTRIM((cAliasXML)->F1_SERIE) +'</Serie>'+ cCRLF
		cXML += '<Numero>'+ cDocum +'</Numero>'+ cCRLF
		cXML += '<Estado>'+ "ORIGINAL" +'</Estado>'+ cCRLF
		cXML += '<FechaEmis>'+ cFchaEmis +'</FechaEmis>'+ cCRLF
		cXML += '<Establecimiento>'+ cEstabl +'</Establecimiento>'+ cCRLF
		cXML += '<PtoEmis>'+ cPtoEmi +'</PtoEmis>'+ cCRLF
		cXML += '</IdDoc>'+ cCRLF
	
		cXML += '<Emisor>'+ cCRLF
		cXML += '<TipoContribuyente>'+ cTpCont+'</TipoContribuyente>'+ cCRLF
		cXML += '<RegimenContable>'+ "SI" +'</RegimenContable>'+ cCRLF
		cXML += '<IDEmisor>'+ cRFC +'</IDEmisor>'+ cCRLF
		cXML += '<NmbEmisor>'+ cNome +'</NmbEmisor>'+ cCRLF
		cXML += '<NombreEmisor>'+ cCRLF
		cXML += '<PrimerNombre>'+ cNomeCom +'</PrimerNombre>'+ cCRLF
		cXML += '</NombreEmisor>'+ cCRLF
		cXML += '<DomFiscal>'+ cCRLF
		cXML += '<Calle>'+ cEndent +'</Calle>'+ cCRLF
		cXML += '</DomFiscal>'+ cCRLF
		cXML += '<LugarExped>'+ cCRLF
		cXML += '<Calle>'+ cEndent+'</Calle>'+ cCRLF
		cXML += '</LugarExped>'+ cCRLF
		cXML += '</Emisor>'+ cCRLF
		
		If ! Empty((cAliasXML)->A1_TIPDOC)
			cTpDocRec := POSICIONE("SX5",1,XFILIAL("SX5")+"XD"+(cAliasXML)->A1_TIPDOC,"X5_DESCSPA")
		EndIF		
		
		cXML += '<Receptor>'+ cCRLF
		cXML += '<DocRecep>'+ cCRLF
		cXML += '<TipoDocRecep>'+ ALLTRIM(cTpDocRec) +'</TipoDocRecep>'+ cCRLF
		cXML += '<NroDocRecep>'+ ALLTRIM((cAliasXML)->A1_CGC) +'</NroDocRecep>'+ cCRLF
		cXML += '</DocRecep>'+ cCRLF
		cXML += '<NmbRecep>'+ RTRIM((cAliasXML)->A1_NOME) +'</NmbRecep>'+ cCRLF
		cXML += '</Receptor>'+ cCRLF
		
		cXML += '<Transporte>'+ cCRLF
		cXML += '<MedioTransporte>'+ cCRLF
		cXML += '<MetodoTransp>MetodoTransp</MetodoTransp>'+ cCRLF
		cXML += '</MedioTransporte>'+ cCRLF
		cXML += '</Transporte>'+ cCRLF
		cXML += '<Totales>'+ cCRLF
	
		/*IF (ALLTRIM((cAliasXML)->CTO_SIMB) $ "COP|USD|EUR|COU|")
			cXML += '<Moneda>'+ ALLTRIM((cAliasXML)->CTO_SIMB)+'</Moneda>'+ cCRLF
		ELSE*/
			cXML += '<Moneda>'+ "USD" +'</Moneda>'+ cCRLF
		//ENDIF
	
		cXML += '<SubTotal>'+ ALLTRIM(TRANSFORM((cAliasXML)->F1_VALMERC - (cAliasXML)->F1_DESCONT,cPict)) +'</SubTotal>'+ cCRLF
		cXML += '<MntDcto>'+ ALLTRIM(STR((cAliasXML)->F1_DESCONT)) +'</MntDcto>'+ cCRLF
		cXML += '<VlrPagar>'+ ALLTRIM(TRANSFORM((cAliasXML)->F1_VALBRUT,cPict)) +'</VlrPagar>'+ cCRLF
		cXML += '<MontoPropina>'+ "0.00" +'</MontoPropina>'+ cCRLF
		cXML += '</Totales>'+ cCRLF
	
		aImp := NFAEXmlImp(nTipDoc,(cAliasXML)->F1_DOC + (cAliasXML)->F1_SERIE + (cAliasXML)->F1_FORNECE + (cAliasXML)->F1_LOJA + (cAliasXML)->F1_TIPO)
		
		cDocR := (cAliasXML)->F1_DOC
		cSerR := (cAliasXML)->F1_SERIE
		cProvR:= (cAliasXML)->F1_FORNECE
		cLojR := (cAliasXML)->F1_LOJA
		cEspR := (cAliasXML)->F1_ESPECIE
		 
		For nA:=1 To Len(aImp)
			cXML += '<Impuestos>'+ cCRLF
			cXML += '<TipoImp>'+ aImp[Na][2] +'</TipoImp>'+ cCRLF
			cXML += '<CodTasamp>'+ Alltrim(Str(val(aImp[Na][3]))) +'</CodTasamp>'+ cCRLF
			If  aImp[Na][2] <> '3'
				cXML += '<TasaImp>'+ Alltrim(aImp[Na][1]) +'</TasaImp>'+ cCRLF
			EndIF
			cXML += '<MontoBAseImp>'+ Alltrim(aImp[Na][4]) +'</MontoBAseImp>'+ cCRLF
			cXML += '<MontoImp>'+ Alltrim(aImp[Na][5]) +'</MontoImp>'+ cCRLF
			cXML += '</Impuestos>'+ cCRLF
		Next
			
		cXML += '</Encabezado>'+ cCRLF
		cMotivo := Alltrim((cAliasXML)->F1_MOTIVO)
		While (cAliasXML)->(!Eof()) .and. cSerie ==(cAliasXML)->F1_SERIE .AND. cNumDoc ==(cAliasXML)->F1_DOC .AND. cEspDoc == (cAliasXML)->F1_ESPECIE
			
			nUnit := ((cAliasXML)->D1_TOTAL - (cAliasXML)->D1_VALDESC)//(cAliasXML)->D1_QUANT
			cXML += '<Detalle>'+ cCRLF
			cXML += '<NroLinDet>'+ (cAliasXML)->D1_ITEM +'</NroLinDet>'+ cCRLF
			cXML += '<CdgItem>'+ cCRLF
			cXML += '<TpoCodigo>'+ (cAliasXML)->B1_UM +'</TpoCodigo>'+ cCRLF
			cXML += '<VlrCodigo>'+ (cAliasXML)->B1_COD +'</VlrCodigo>'+ cCRLF
			cXML += '</CdgItem>'+ cCRLF
			cXML += '<DscLang>'+ "ES" +'</DscLang>'+ cCRLF
			cXML += '<DscItem>'+ ALLTRIM((cAliasXML)->B1_DESC) +'</DscItem>'+ cCRLF
			cXML += '<QtyItem>'+ ALLTRIM(TRANSFORM((cAliasXML)->D1_QUANT,cPict)) +'</QtyItem>'+ cCRLF
			cXML += '<PrcNetoItem>'+ ALLTRIM(TRANSFORM((cAliasXML)->D1_VUNIT,cPict)) +'</PrcNetoItem>'+ cCRLF
			cXML += '<DescuentoMonto>'+ ALLTRIM(TRANSFORM((cAliasXML)->D1_VALDESC,cPict)) +'</DescuentoMonto>'+ cCRLF		
			cDocRef := (cAliasXML)->D1_NFORI
			IF ! Empty(cDocRef)
				cDocR := (cAliasXML)->D1_NFORI
				cSerR := (cAliasXML)->D1_SERIORI
				cProvR:= (cAliasXML)->F1_FORNECE
				cLojR := (cAliasXML)->F1_LOJA
				cEspR := (cAliasXML)->F1_ESPECIE
			EndIF
			
			aImpDet := NFAEDetImp(nTipDoc,(cAliasXML)->D1_DOC+(cAliasXML)->D1_SERIE+(cAliasXML)->D1_FORNECE+(cAliasXML)->D1_LOJA+(cAliasXML)->D1_COD+(cAliasXML)->D1_ITEM)
			For nC:=1 To Len(aImpDet)
				aExtImp := ExtImp(aImpDet[nC][1], (cAliasXML)->D1_TES)
				If len(aExtImp) > 0
					cXML += '<ImpuestosDet>'+ cCRLF
					cXML += '<TipoImp>'+ aExtImp[1][3] +'</TipoImp>'+ cCRLF
					cXML += '<CodTasaImp>'+ Alltrim(Str(val(aExtImp[1][2]))) +'</CodTasaImp>'+ cCRLF
					cXML += '<TasaImp>'+ Alltrim(aImpDet[nC][2]) +'</TasaImp>'+ cCRLF
					cXML += '<MontoBaseImp>'+ Alltrim(aImpDet[nC][3]) +'</MontoBaseImp>'+ cCRLF
					cXML += '<MontoImp>'+ Alltrim(aImpDet[nC][4]) +'</MontoImp>'+ cCRLF
					cXML += '</ImpuestosDet>'+ cCRLF
				EndIF
			Next
			
			cXML += '<MontoNetoItem>'+ ALLTRIM(TRANSFORM(nUnit,cPict)) +'</MontoNetoItem>'+ cCRLF
			
			cXML += '</Detalle>'+ cCRLF
			(cAliasXML)->(dbskip())
		EndDo
	
		aRef := getRef(cDocR,cSerR,cProvR,cLojR,cEspR,.F.)
		If len(aRef) == 0
			aRef := getRef(cDocR,cSerR,cProvR,cLojR,cEspR,.T.)
		EndIF

		For nK := 1 to len (aRef)
				cXML += '<Referencia>'+ cCRLF
				cXML += '<NroLinRef>1</NroLinRef>'+ cCRLF
				cXML += '<TpoDocRef>01</TpoDocRef>'+ cCRLF
				cXML += '<NumeroRef>'+ aRef[nK,1] +"-" + aRef[nK,2] + "-" + aRef[nK,3] + '</NumeroRef>'+ cCRLF
				cXML += '<FechaRef>' + aRef[nK,4] + '</FechaRef>'+ cCRLF
				cXML += '<RazonRef>' + cMotivo + '</RazonRef>'+ cCRLF
				cXML += '</Referencia>'+ cCRLF			
		Next				
		cXML += '<CAE>'+ cCRLF
		cXML += '<Tipo>'+"String"+'</Tipo>'+ cCRLF
		cXML += '<NumeroInicial>'+ cDocument +'</NumeroInicial>'+ cCRLF
		cXML += '<NumeroFinal>'+ cDocument +'</NumeroFinal>'+ cCRLF
		cXML += '<NroResolucion>'+ cDocument +'</NroResolucion>'+ cCRLF
		cXML += '<FechaResolucion>'+ substr(cFchaEmis,1,10) +'</FechaResolucion>'+ cCRLF
		cXML += '</CAE>'+ cCRLF
	
		cXML += '<TimeStamp>'+ cFchaEmis +'</TimeStamp>'+ cCRLF
		cXML += '</Documento>'+ cCRLF
		// Punto de Entrada para agregar campos personalizados Noda de Crédito.
		If ExistBlock("M485NCC")
			cXML += ExecBlock("M485NCC",.F.,.F.,{cAliasXML})
		EndIf
		cXML += '</DTE>'+ cCRLF
	EndDo
	
	(cAliasXML)->(dbCloseArea())

else //Documentos de Factura de Venta/Nota de Debito

	cCposQuery := "% SF2.F2_FILIAL, SF2.F2_DOC, SF2.F2_SERIE, SF2.F2_CLIENTE, SF2.F2_LOJA, SF2.F2_ESPECIE, SF2.F2_EMISSAO, SF2.F2_HORA, SF2.F2_MOEDA,SF2.F2_NFREF,SF2.F2_SERREF, " //querry para las notas debitos y facturas de venta.
	cCposQuery += "  SF2.F2_VALMERC, SF2.F2_DESCONT, SF2.F2_VALBRUT, SF2.F2_MOTIVO, SA1.A1_NOME, SA1.A1_END, SA1.A1_MUN, SA1.A1_CEP, SA1.A1_CGC, SD2.D2_ITEM, "
	cCposQuery += "  SD2.D2_QUANT, SD2.D2_PRCVEN, SD2.D2_TOTAL, SD2.D2_DESC, SD2.D2_DOC, SD2.D2_SERIE, SD2.D2_CLIENTE, SD2.D2_NFORI, SD2.D2_LOJA, "
	cCposQuery += "  SD2.D2_COD, SD2.D2_TES, SB1.B1_UM, SB1.B1_COD, SB1.B1_DESC, SYA.YA_DESCR, " // CTO.CTO_SIMB,
	cCposQuery += "  SA1.A1_TIPDOC, SD2.D2_DESCON %"
	
	cCposFrom	:= "% " + RetSqlName("SF2") + " SF2, "
	cCposFrom	+= RetSqlName("SD2")+ " SD2, "
	cCposFrom	+= RetSqlName("SA1")+ " SA1, "
	//cCposFrom	+= RetSqlName("CTO")+ " CTO, "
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
	//cWhere		+= " and CTO.CTO_FILIAL = '"+cFilCTO+"'"

	If ( TcSrvType()=="AS/400" )
		cWhere		+="		 AND SD2.@DELETED@  = ' ' "
		cWhere		+="     AND SF2.@DELETED@  = ' ' "
		cWhere		+="		 AND SA1.@DELETED@  = ' ' "
		//cWhere		+="     AND CTO.@DELETED@  = ' ' "
		cWhere		+="		 AND SYA.@DELETED@  = ' ' "
		cWhere		+="     AND SB1.@DELETED@  = ' ' %"
	ELSE
		cWhere		+="     AND SD2.D_E_L_E_T_  = ' ' "
		cWhere		+="     AND SF2.D_E_L_E_T_  = ' ' "
		cWhere		+="     AND SA1.D_E_L_E_T_  = ' ' "
		//cWhere		+="     AND CTO.D_E_L_E_T_  = ' ' "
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
	
		cFchaEmis := SUBSTR(DTOS((cAliasXML)->F2_EMISSAO),0,4) + "-" +;
	             SUBSTR(DTOS((cAliasXML)->F2_EMISSAO),5,2) + "-" +;
	             SUBSTR(DTOS((cAliasXML)->F2_EMISSAO),7,2) + "T" +(cAliasXML)->F2_HORA+":00Z"
		
		cDocum    := ALLTRIM(substr((cAliasXML)->F2_DOC,/*5*/(nTamDoc-8),9))
		cDocument := ALLTRIM((cAliasXML)->F2_DOC)
		cEspecie := ALLTRIM((cAliasXML)->F2_ESPECIE)
		
		aDatSFP := GetSFP((cAliasXML)->F2_FILIAL)
		
		If len(aDatSFP) > 0
			cEstabl := aDatSFP[1,1]
			cPtoEmi := aDatSFP[1,2]
		EndIf

		cDocR := (cAliasXML)->F2_NFREF
		cSerR := (cAliasXML)->F2_SERREF
		cProvR:= (cAliasXML)->F2_CLIENTE
		cLojR := (cAliasXML)->F2_LOJA
		cEspR := (cAliasXML)->F2_ESPECIE
		
		cXML := '<?xml version="1.0" encoding="iso-8859-1"?>' + cCRLF
		cXML += '<DTE version="1.1.0" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="DTE_v1.0.xsd">'+ cCRLF
		cXML += '<Documento ID="comprobante">'+ cCRLF
		cXML += '<Encabezado>'+ cCRLF
	
		cXML += '<IdDoc>'+ cCRLF
		cXML += '<Ambiente>'+ if(nAmbte == 1,"2","1")+'</Ambiente>'+ cCRLF
		cXML += '<TipoEmision>'+ "1" +'</TipoEmision>'+ cCRLF
		cXML += '<ContenidoTC>'+ "" +'</ContenidoTC>'+ cCRLF
		cXML += '<Tipo>'+ if(ALLTRIM((cAliasXML)->F2_ESPECIE)=="NF","01",if(ALLTRIM((cAliasXML)->F2_ESPECIE)=="NDC","05","")) +'</Tipo>'+ cCRLF
		cXML += '<Serie>'+ ALLTRIM((cAliasXML)->F2_SERIE) +'</Serie>'+ cCRLF
		cXML += '<Numero>'+ ALLTRIM(substr((cAliasXML)->F2_DOC,/*5*/(nTamDoc-8),9)) +'</Numero>'+ cCRLF
		cXML += '<Estado>'+ "ORIGINAL" +'</Estado>'+ cCRLF
		cXML += '<FechaEmis>'+ cFchaEmis +'</FechaEmis>'+ cCRLF
		cXML += '<Establecimiento>' + cEstabl + '</Establecimiento>'+ cCRLF
		cXML += '<PtoEmis>'+ cPtoEmi +'</PtoEmis>'+ cCRLF
		cXML += '</IdDoc>'+ cCRLF
	
		cXML += '<Emisor>'+ cCRLF
		cXML += '<TipoContribuyente>'+ cTpCont +'</TipoContribuyente>'+ cCRLF
		cXML += '<RegimenContable>'+ "SI" +'</RegimenContable>'+ cCRLF
		cXML += '<IDEmisor>'+ cRFC +'</IDEmisor>'+ cCRLF
		cXML += '<NmbEmisor>'+ cNome +'</NmbEmisor>'+ cCRLF
		cXML += '<NombreEmisor>'+ cCRLF
		cXML += '<PrimerNombre>'+ cNomeCom +'</PrimerNombre>'+ cCRLF
		cXML += '</NombreEmisor>'+ cCRLF
		cXML += '<DomFiscal>'+ cCRLF
		cXML += '<Calle>'+ cEndent +'</Calle>'+ cCRLF
		cXML += '</DomFiscal>'+ cCRLF
		cXML += '<LugarExped>'+ cCRLF
		cXML += '<Calle>'+ cEndent+'</Calle>'+ cCRLF
		cXML += '</LugarExped>'+ cCRLF
		cXML += '</Emisor>'+ cCRLF
		
		If ! Empty((cAliasXML)->A1_TIPDOC)
			cTpDocRec := POSICIONE("SX5",1,XFILIAL("SX5")+"XD"+(cAliasXML)->A1_TIPDOC,"X5_DESCSPA")
		EndIF		
	
		cXML += '<Receptor>'+ cCRLF
		cXML += '<DocRecep>'+ cCRLF
		cXML += '<TipoDocRecep>'+ ALLTRIM(cTpDocRec) +'</TipoDocRecep>'+ cCRLF
		cXML += '<NroDocRecep>'+ ALLTRIM((cAliasXML)->A1_CGC) +'</NroDocRecep>'+ cCRLF
		cXML += '</DocRecep>'+ cCRLF
		cXML += '<NmbRecep>'+ RTRIM((cAliasXML)->A1_NOME) +'</NmbRecep>'+ cCRLF
		cXML += '</Receptor>'+ cCRLF
		
		cXML += '<Transporte>'+ cCRLF
		cXML += '<MedioTransporte>'+ cCRLF
		cXML += '<MetodoTransp>MetodoTransp</MetodoTransp>'+ cCRLF
		cXML += '</MedioTransporte>'+ cCRLF
		cXML += '</Transporte>'+ cCRLF
	
		cXML += '<Totales>'+ cCRLF
	
		/*IF (ALLTRIM((cAliasXML)->CTO_SIMB) $ "COP|USD|EUR|COU|")
			cXML += '<Moneda>'+ ALLTRIM((cAliasXML)->CTO_SIMB)+'</Moneda>'+ cCRLF
		ELSE*/
		cXML += '<Moneda>'+ "USD" +'</Moneda>'+ cCRLF
		//ENDIF
		nValor := (cAliasXML)->F2_VALMERC
		nDesc  := (cAliasXML)->F2_DESCONT
		cXML += '<SubTotal>'+ ALLTRIM(TRANSFORM((cAliasXML)->F2_VALMERC,cPict)) +'</SubTotal>'+ cCRLF
		cXML += '<MntDcto>'+ ALLTRIM(STR((cAliasXML)->F2_DESCONT)) +'</MntDcto>'+ cCRLF
		cXML += '<VlrPagar>'+ ALLTRIM(TRANSFORM((cAliasXML)->F2_VALBRUT,cPict)) +'</VlrPagar>'+ cCRLF
		cXML += '<MontoPropina>'+ "0.00" +'</MontoPropina>'+ cCRLF
		cXML += '</Totales>'+ cCRLF
	
		aImp := NFAEXmlImp(nTipDoc,(cAliasXML)->F2_CLIENTE + (cAliasXML)->F2_LOJA + (cAliasXML)->F2_DOC + (cAliasXML)->F2_SERIE)
	
		For nA:=1 To Len(aImp)
			cXML += '<Impuestos>'+ cCRLF
			cXML += '<TipoImp>'+ aImp[Na][2] +'</TipoImp>'+ cCRLF
			cXML += '<CodTasamp>'+ Alltrim(Str(val(aImp[Na][3]))) +'</CodTasamp>'+ cCRLF
			
			iF aImp[Na][2] <> '3' // ice
				cXML += '<TasaImp>'+ Alltrim(aImp[Na][1]) +'</TasaImp>'+ cCRLF
			EndIF
			cXML += '<MontoBAseImp>'+ Alltrim(aImp[Na][4]) +'</MontoBAseImp>'+ cCRLF
			cXML += '<MontoImp>'+ Alltrim(aImp[Na][5]) +'</MontoImp>'+ cCRLF
			cXML += '</Impuestos>'+ cCRLF
		Next
	
		cXML += '</Encabezado>'+ cCRLF
		cMotivo := Alltrim((cAliasXML)->F2_MOTIVO)
		While (cAliasXML)->(!Eof()) .and. cSerie ==(cAliasXML)->F2_SERIE .AND. cNumDoc ==(cAliasXML)->F2_DOC .AND. cEspDoc == (cAliasXML)->F2_ESPECIE
			
			nUnit := ((cAliasXML)->D2_TOTAL + (cAliasXML)->D2_DESCON)/(cAliasXML)->D2_QUANT
			
			cXML += '<Detalle>'+ cCRLF
			cXML += '<NroLinDet>'+ (cAliasXML)->D2_ITEM +'</NroLinDet>'+ cCRLF
			cXML += '<CdgItem>'+ cCRLF
			cXML += '<TpoCodigo>'+ (cAliasXML)->B1_UM +'</TpoCodigo>'+ cCRLF
			cXML += '<VlrCodigo>'+ (cAliasXML)->B1_COD +'</VlrCodigo>'+ cCRLF
			cXML += '</CdgItem>'+ cCRLF
			cXML += '<DscLang>'+ "ES" +'</DscLang>'+ cCRLF
			cXML += '<DscItem>'+ ALLTRIM((cAliasXML)->B1_DESC) +'</DscItem>'+ cCRLF
			cXML += '<QtyItem>'+ ALLTRIM(TRANSFORM((cAliasXML)->D2_QUANT,cPict)) +'</QtyItem>'+ cCRLF
			cXML += '<PrcNetoItem>'+ ALLTRIM(TRANSFORM(nUnit,cPict)) +'</PrcNetoItem>'+ cCRLF
			cXML += '<DescuentoMonto>'+ ALLTRIM(TRANSFORM((cAliasXML)->D2_DESCON,cPict)) +'</DescuentoMonto>'+ cCRLF
			
			cDocRef := (cAliasXML)->F2_NFREF
			aImpDet := NFAEDetImp(nTipDoc,(cAliasXML)->D2_DOC+(cAliasXML)->D2_SERIE+(cAliasXML)->D2_CLIENTE+(cAliasXML)->D2_LOJA+(cAliasXML)->D2_COD+(cAliasXML)->D2_ITEM)
			For nC:=1 To Len(aImpDet)
				aExtImp := ExtImp(aImpDet[nC][1], (cAliasXML)->D2_TES)
				
				If len(aExtImp) > 0
					cXML += '<ImpuestosDet>'+ cCRLF
					cXML += '<TipoImp>'+ aExtImp[1][3] +'</TipoImp>'+ cCRLF
					cXML += '<CodTasaImp>'+ Alltrim(Str(val(aExtImp[1][2]))) +'</CodTasaImp>'+ cCRLF
					cXML += '<TasaImp>'+ Alltrim(aImpDet[nC][2]) +'</TasaImp>'+ cCRLF
					cXML += '<MontoBaseImp>'+ Alltrim(aImpDet[nC][3]) +'</MontoBaseImp>'+ cCRLF
					cXML += '<MontoImp>'+ Alltrim(aImpDet[nC][4]) +'</MontoImp>'+ cCRLF
					cXML += '</ImpuestosDet>'+ cCRLF
				EndIf
			Next
			
			cXML += '<MontoNetoItem>'+ ALLTRIM(TRANSFORM((cAliasXML)->D2_TOTAL,cPict)) +'</MontoNetoItem>'+ cCRLF
			
			cXML += '</Detalle>'+ cCRLF
			(cAliasXML)->(dbskip())
		EndDo
		
		If cEspecie == "NDC"
			
			If Empty(cDocRef)
				cXML += '<Referencia>'+ cCRLF
				cXML += '<NroLinRef>1</NroLinRef>'+ cCRLF
				cXML += '<TpoDocRef>01</TpoDocRef>'+ cCRLF
				cXML += '<NumeroRef>' +cEstabl+"-"+cPtoEmi+"-"+IIF(!Empty(cDocRef),substr(cDocRef,/*5*/(nTamDoc-8),9),cDocum)+ '</NumeroRef>'+ cCRLF
				cXML += '<FechaRef>' +cFchaEmis+ '</FechaRef>'+ cCRLF
				cXML += '<RazonRef>' +cMotivo+ '</RazonRef>'+ cCRLF
				cXML += '<MontosRef>'+ cCRLF
				cXML += '<Tipo>04</Tipo>'+ cCRLF
				cXML += '<Porcentaje>'+Alltrim(Transform((nDesc*100)/nValor,"9.99"))+'</Porcentaje>'+ cCRLF
				cXML += '<Monto>'+Alltrim(Str(nValor))+'</Monto>'+ cCRLF
				cXML += '</MontosRef>'+ cCRLF
				cXML += '</Referencia>'+ cCRLF
			Else
				aRef := getRef(cDocR,cSerR,cProvR,cLojR,cEspR)
				For nK := 1 to len (aRef)
					cXML += '<Referencia>'+ cCRLF
					cXML += '<NroLinRef>1</NroLinRef>'+ cCRLF
					cXML += '<TpoDocRef>01</TpoDocRef>'+ cCRLF
					cXML += '<NumeroRef>'+ cEstabl + "-" + cPtoEmi + "-" + aRef[nK,3] + '</NumeroRef>'+ cCRLF
					cXML += '<FechaRef>' + aRef[nK,4] + '</FechaRef>'+ cCRLF
					cXML += '<RazonRef>' + cMotivo + '</RazonRef>'+ cCRLF
					cXML += '<MontosRef>'+ cCRLF
					cXML += '<Tipo>04</Tipo>'+ cCRLF
					cXML += '<Porcentaje>'+ aRef[nK,5]+'</Porcentaje>'+ cCRLF
					cXML += '<Monto>'+Alltrim(Str(nValor))+'</Monto>'+ cCRLF
					cXML += '</MontosRef>'+ cCRLF
					cXML += '</Referencia>'+ cCRLF			
				Next		
			EndIF
		EndIf
		
		cXML += '<CAE>'+ cCRLF
		cXML += '<Tipo>'+ "String" +'</Tipo>'+ cCRLF
		cXML += '<NumeroInicial>'+ cDocument +'</NumeroInicial>'+ cCRLF
		cXML += '<NumeroFinal>'+ cDocument +'</NumeroFinal>'+ cCRLF
		cXML += '<NroResolucion>'+ cDocument +'</NroResolucion>'+ cCRLF
		cXML += '<FechaResolucion>'+ substr(cFchaEmis,1,10) +'</FechaResolucion>'+ cCRLF
		cXML += '</CAE>'+ cCRLF
	
		cXML += '<TimeStamp>'+ cFchaEmis +'</TimeStamp>'+ cCRLF
		cXML += '</Documento>'+ cCRLF
		
		If cEspecie == "NDC"
			// Punto de Entrada para agregar campos personalizados Nota de Débito.
			If ExistBlock("M485NCC")
				cXML += ExecBlock("M485NCC",.F.,.F.,{cAliasXML})
			EndIf
		Else 
			// Punto de Entrada para agregar campos personalizados Factura.
			If ExistBlock("M485NF")
				cXML += ExecBlock("M485NF",.F.,.F.,{cAliasXML})
			EndIf
		EndIf
		cXML += '</DTE>'+ cCRLF
	
	EndDo
	
	(cAliasXML)->(dbCloseArea())
	
endif

RestArea(aArea)
//conout(cXML)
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
±±³ Uso      ³ NFAEXmlEcu                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp1:= Tip documento 0= Nta Cred. 1= Fact Venta/Nta Deb.  ³±±
±±³          ³ cExp2:= Clave de Factura, Nta Debito y Nta Credito.        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
static function NFAEXmlImp(nTipDoc,cClave)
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

		IF nBasImp > 0 .and. aScan(aSFB,{|x| x == cImp}) == 0
			aAdd(aSFB,SFB->FB_CPOLVRO)
			AADD(aImpsto,{TRANSFORM(nPor,"999.99"),ALLTRIM(cCodImp),ALLTRIM(cCodTar),TRANSFORM(nBasImp,"999999999999999999.99"),TRANSFORM(nValImp,"999999999999999999.99")})
		EndIF

		SFB->(dbSkip())
		nBasImp:= 0
		nValImp:=0
	EndDo

	SFB->(dbCloseArea())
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
±±³ Uso      ³ NFAEXmlEcu                                                 ³±±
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

		IF nBasImp > 0 .and. aScan(aSFB,{|x| x == cImp}) == 0 
			aAdd(aSFB,SFB->FB_CPOLVRO)
			AADD( aImp2 , { SFB->FB_CPOLVRO , TRANSFORM(nPor,"999.99") , TRANSFORM(nBasImp,"999999999999999999.99") , TRANSFORM(nValImp,"999999999999999999.99") } )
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
±±³ Uso      ³ NFAEXmlEcu                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp1:= Numero base del impuesto                           ³±±
±±³          ³ cExp2:= TES del impuesto.                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
static function ExtImp(nNumImp, cTES)
	Local aImpuestos:={}      
	Local cNumImp := alltrim(nNumImp)
	
		SFC->(DBSETORDER(1))
		SFB->(DBSETORDER(1))
		
		IF SFC->(DbSeek(xFilial("SFC") + cTES))
			While !(SFC->(Eof())) .And. SFC->FC_TES == cTes
				IF SFB->(DbSeek(xFilial("SFB") + SFC->FC_IMPOSTO))
					IF alltrim(cNumImp)==alltrim(SFB->FB_CPOLVRO)
						aadd(aImpuestos,{ SFB->FB_CODIGO , SFB->FB_CODTAR,ALLTRIM(SFB->FB_CODIMP)})
					exit
					EndIf
				ENDIF
				SFC->(DBSKIP())
			ENDDO
		ENDIF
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
±±³ Uso      ³ NFAEXmlEcu                                                 ³±±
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
Static Function getRef(cDoc,cDocSerie,cProv,cTienda,cEspecie,lSE5)
	Local aArea	:= getArea()
	Local aRet 	:= {}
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
	Local cEspNF := "NF "
	Local aSFp	:= {}
	Local cPto	:= ""
	Local cEst	:= ""
	
	default lSE5 := .F.
	
	If Alltrim(cEspecie) = "NCC"
	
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
				cFech := SUBSTR(DTOS(SF2->F2_EMISSAO),0,4) + "-" +;
						  SUBSTR(DTOS(SF2->F2_EMISSAO),5,2) + "-" +;
						  SUBSTR(DTOS(SF2->F2_EMISSAO),7,2) + "T" + cHora +"Z"
				cNFac := substr(SF2->F2_DOC,(nTamDoc-8),9)
				aSFP :=  GetSFP(SF2->F2_FILIAL)
				
				If LEN(aSFP) > 0
					cPto := aSFP[1,2]
					cEst := aSFP[1,1]
				EndIf
				aADD(aRet,{cEst	,;
							cPto	,;
							cNFac				,;
							cFech				})
			EndIF
		Next		
	ElseIf alltrim(cEspecie) == "NDC"
		cNF := xFilial("SF2") + cDoc + cDocSerie + cProv + cTienda  
		
		BEGINSQL ALIAS cTabSF2
			SELECT  *
			FROM %TABLE:SF2% SF2
			WHERE F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA=%EXP:CNF%
			AND F2_ESPECIE=%EXP:CESPNF%
			AND SF2.%NOTDEL%
		ENDSQL
		
		TCSetField(cTabSF2,"F2_EMISSAO","D")

		dbSelectArea(cTabSF2)
	
		(cTabSF2)->(DbGoTop())
		
		
		while (cTabSF2 )->(!Eof())
			If ! Empty((cTabSF2 )->F2_HORA)
				If len(alltrim((cTabSF2 )->F2_HORA)) == 5
					cHora := (cTabSF2 )->F2_HORA + ":00"
				Else
					cHora := (cTabSF2 )->F2_HORA
				EndIF
			EndIF
			cFech := SUBSTR(DTOS((cTabSF2 )->F2_EMISSAO),0,4) + "-" +;
					  SUBSTR(DTOS((cTabSF2 )->F2_EMISSAO),5,2) + "-" +;
					  SUBSTR(DTOS((cTabSF2 )->F2_EMISSAO),7,2) + "T" + cHora +"Z"
			
			cNFac := substr((cTabSF2 )->F2_DOC,(nTamDoc-8),9)
			aADD(aRet,{/*(cTabSF2 )->F2_ESTABL*/ ,;
						/*(cTabSF2 )->F2_PTOEMIS	*/,;
						cNFac				,;
						cFech				,;
						Alltrim(Transform(((cTabSF2)->F2_DESCONT*100)/(cTabSF2)->F2_VALBRUT,"9.99")),;
						alltrim(STR((cTabSF2)->F2_VALBRUT))})
			(cTabSF2 )->(dbSkip())
		EndDo
		(cTabSF2 )->(dbCloseArea())
	EndIf
	
		
	RestArea(aArea)
Return aRet


Function GetSFP(cFilUso)
	Local aArea := getArea()
	Local aRet := {}
	Local cTab := geTNextAlias()
		
	DEFAULT cfilUso := xFilial("SF2")
				
	BeginSQL alias cTab
		SELECT FP_PTOEMIS,FP_ESTABL
		FROM %table:SFP% SFP 
		WHERE SFP.FP_FILIAL=%EXP:xFilial("SFP")%
		AND SFP.FP_FILUSO=%EXP:cFilUso%
		AND SFP.%notdel%		
	EndSQL

	While (cTab )->(!Eof())
		aAdd(aRet,{(cTab )->FP_ESTABL,(cTab )->FP_PTOEMIS})
		(cTab )->(DBsKIP())
	EndDo	
	(cTab )->(dbCloseArea())
	RestArea(aArea)
Return aRet
