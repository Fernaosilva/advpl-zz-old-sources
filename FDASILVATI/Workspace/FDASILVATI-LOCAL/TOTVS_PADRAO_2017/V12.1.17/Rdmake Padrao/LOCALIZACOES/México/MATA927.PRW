#include "protheus.ch"
#include "rwmake.ch"
#include "Fileio.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³REPIETU  º Autor: J. Mendoza Fecha:  				04/01/2008 ±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ 	Efectúa el cierre de IETU calculando la base de egresos e  ±±
±±ingresos efectivamente pagados y cobrados respectivamente                ±±
±±y almacenando dichos datos en la tabla CDJ para reportar.				   ±±
±±El almacenamiento se hace por grupo IETU.								   ±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP10 - Totvs												   ±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


//-----------------------------------------------------------------
// Llama a la función de cierre de IETU.
//-----------------------------------------------------------------
Function MATA927()
Local aArea		:=	GetArea()
IetuPerg()
Pergunte("IETUCL",.T.)
RptStatus({|| RunProg()},"Realizando Cierre... Aguarde!")
RestArea(aArea)
Return
//-----------------------------------------------------------------
// Ejecución del cierre de impuesto IETU y almacenamiento de los
// datos.
//-----------------------------------------------------------------
Static Function RunProg()
Local cQryPag := ""  		// Consulta de pagos efectuados en el periodo
Local cQryCob := ""			// Consulta de cobros efectuados en el pediodo
Local cQryTit := ""         // Consulta de títulos SD1 y SD2 asociados al pago o cobro.

Local cCurSer := ""     	// Serie del documento que se analiza.
Local cCurDoc := ""   		// Número del documento que se analiza.
Local cCurProd := "" 		// Clave del producto que se analiza
Local cIetuGrp := ""  		// Grupo IETU en uso
Local cTipGrp := ""  		// Tipo del grupo IETU en uso
Local nCurBase := 0			// Almacena la base corriente del documento.
Local nCurTot := 0
Local nPorc	   := 0
Local nPorcImp := 0
local cEOL:= CHR(13)+CHR(10)
Local aTotales  :=	 {}  		// Array de totales, contiene la fecha del pago o cobro, el grupo Ietu y el total de cobro o pago.
Local nPos		:=	 0		// Posición del arreglo.
Local nValIvc	:=	0			// Valor del Impuesto del Iva Incluido
Local cPorIvc	:=	""		// Valor del porcentual de Iva Incluido
Local nValIEP	:=	0			// Valor del Impuesto del IEPS
Local cPorIEP	:=	0			// Porcentaje para IEPS
Local cIEPS		:= 	GetNewPar("MV_IEPS ","")
Local nValTit	:=	0
Local i			:=	0
Private aDetCob	:= 	{}  		// Array de Detalle de totales, contiene la fecha del pago o cobro, el grupo Ietu, el total de cobro o pago,Documento, Serie, Orden de Pago o Recibo.
Private aDetPag	:= 	{}   
Private cAnio 	:= 	MV_PAR02
Private dUltDia := 	CTOD("")    
Private dFecha1 := 	StoD(strzero(cAnio,4)+strzero(MV_PAR01,2)+"01")
Private dFecha2	:=	UltimoDia(MV_PAR01)
//UltimoDia(MV_PAR01)
DbSelectArea("CDK")
DbSetOrder(1)
IF !DbSeek(xFilial("CDK")+SUBSTR(DTOS(dFecha1),1,6))

cIEPS:=SubSTR(cIEPS,1,3)
DbSelectArea("SFB")
DbSetOrder(1)
SFB->(DbSeek(xFilial("SFB")+"IVC"))
nValIvc:=SFB->FB_ALIQ
cPorIvc:="1."+Alltrim(str(nValIvc))

SFB->(DbGoTop())
SFB->(DbSeek(xFilial("SFB")+cIEPS))
nValIEP:=SFB->FB_ALIQ
cPorIEP:="1."+AllTrim(str(nValIEP))

// Consulta de pagos efectuados en SE5
/*
cQryPag := "SELECT SE5.E5_DATA,E5_PREFIXO,E5_NUMERO,E5_VALOR,SE5.E5_CLIFOR,SE5.E5_LOJA,SE5.E5_RECPAG,SE5.E5_TIPO,E5_ORDREC,E5_MOEDA,E5_VLMOED2,E5_TXMOEDA"   //Query para Cheques
cQryPag += " FROM "+RetSqlName("SE5")+" SE5 "
cQryPag += " WHERE  E5_ORDREC IN "
cQryPag += " 		(SELECT EK_ORDPAGO FROM "+RetSqlName("SEK")+" SEK, "+RetSqlName("SE5")+" SE5 WHERE  SEK.EK_TIPO = 'CH' AND SEK.EK_NUM = SE5.E5_NUMERO "
cQryPag += "		AND SEK.EK_PREFIXO = SE5.E5_PREFIXO AND SE5.E5_CLIFOR = SEK.EK_FORNECE AND SE5.E5_LOJA = SEK.EK_LOJA AND E5_FILIAL = '"+xFilial("SE5")+"' AND EK_FILIAL = '"+xFilial("SEK")+"'"
cQryPag += "		AND SE5.E5_DATA BETWEEN "+Dtos(dFecha1)+" AND "+Dtos(dFecha2)+" AND SE5.D_E_L_E_T_ = ' ' AND SEK.D_E_L_E_T_ = ' ')"
cQryPag += " AND SE5.D_E_L_E_T_ = ' 'AND E5_RECPAG = 'P' AND E5_TIPODOC <> 'ES' AND E5_SITUACA <> 'C'"

cQryPag += " SELECT SE5.E5_DATA,E5_PREFIXO,E5_NUMERO,E5_VALOR,SE5.E5_CLIFOR,SE5.E5_LOJA,SE5.E5_RECPAG,SE5.E5_TIPO,E5_ORDREC,E5_MOEDA,E5_VLMOED2,E5_TXMOEDA" //Query para recibos que no sean CH
cQryPag += " FROM "+RetSqlName("SE5")+" SE5 "
cQryPag += " WHERE  E5_ORDREC IN  "
cQryPag += " 		(SELECT EK_ORDPAGO FROM "+RetSqlName("SEK")+" SEK, "+RetSqlName("SE5")+" SE5 WHERE  SEK.EK_TIPO NOT IN ('CH','NF','NDP') AND SEK.EK_NUM = SE5.E5_NUMERO "
cQryPag += "		AND SEK.EK_PREFIXO = SE5.E5_PREFIXO AND SE5.E5_CLIFOR = SEK.EK_FORNECE AND SE5.E5_LOJA = SEK.EK_LOJA AND E5_FILIAL = '"+xFilial("SE5")+"' AND EK_FILIAL = '"+xFilial("SEK")+"'"
cQryPag += "		AND SE5.E5_DATA BETWEEN "+Dtos(dFecha1)+" AND "+Dtos(dFecha2)+" AND SE5.D_E_L_E_T_ = ' ' AND SEK.D_E_L_E_T_ = ' ')"
cQryPag += " AND SE5.D_E_L_E_T_ = ' 'AND E5_RECPAG = 'P' AND E5_TIPODOC <> 'ES' AND E5_SITUACA <> 'C' AND E5_FILIAL = '"+xFilial("SE5")+"'"  

*/
/*
cQryPag := "SELECT SE52.E5_DATA,SE5.E5_PREFIXO,SE5.E5_NUMERO,SE5.E5_VALOR,SE5.E5_CLIFOR,SE5.E5_LOJA,SE5.E5_RECPAG,SE5.E5_TIPO,SE5.E5_ORDREC,"
cQryPag += "  	SE5.E5_MOEDA,SE5.E5_VLMOED2,SE5.E5_TXMOEDA" 
cQryPag += " FROM "+RetSqlName("SE5")+" SE5,"+RetSqlName("SEK")+" SEK, "+RetSqlName("SE5")+" SE52 "
cQryPag += " WHERE SE5.E5_ORDREC = SEK.EK_ORDPAGO AND SEK.EK_TIPO = 'CH' AND SEK.EK_NUM = SE52.E5_NUMERO AND SEK.EK_PREFIXO = SE52.E5_PREFIXO " 
cQryPag += " 	AND SE52.E5_CLIFOR = SEK.EK_FORNECE AND SE52.E5_LOJA = SEK.EK_LOJA AND SE52.E5_FILIAL = '"+xFilial("SE5")+"'" 
cQryPag += "	AND EK_FILIAL = '"+xFilial("SE5")+"' AND SE52.E5_DATA BETWEEN '"+Dtos(dFecha1)+"' AND '"+Dtos(dFecha2)+"' AND SE5.D_E_L_E_T_ = ' '"
cQryPag += "	AND SEK.D_E_L_E_T_ = ' 'AND SE5.D_E_L_E_T_ = ' 'AND SE5.E5_RECPAG = 'P' AND SE5.E5_TIPODOC <> 'ES' AND SE5.E5_SITUACA <> 'C' " 

cQryPag += " UNION"
cQryPag := "SELECT SE52.E5_DATA,SE5.E5_PREFIXO,SE5.E5_NUMERO,SE5.E5_VALOR,SE5.E5_CLIFOR,SE5.E5_LOJA,SE5.E5_RECPAG,SE5.E5_TIPO,SE5.E5_ORDREC,"
cQryPag += "  	SE5.E5_MOEDA,SE5.E5_VLMOED2,SE5.E5_TXMOEDA" 
cQryPag += " FROM "+RetSqlName("SE5")+" SE5,"+RetSqlName("SEK")+" SEK, "+RetSqlName("SE5")+" SE52 "
cQryPag += " WHERE SE5.E5_ORDREC = SEK.EK_ORDPAGO AND SEK.EK_TIPO NOT IN ('CH','NF','NDP') AND SEK.EK_NUM = SE52.E5_NUMERO AND SEK.EK_PREFIXO = SE52.E5_PREFIXO " 
cQryPag += " 	AND SE52.E5_CLIFOR = SEK.EK_FORNECE AND SE52.E5_LOJA = SEK.EK_LOJA AND SE52.E5_FILIAL = '"+xFilial("SE5")+"'" 
cQryPag += "	AND EK_FILIAL = '"+xFilial("SE5")+"' AND SE52.E5_DATA BETWEEN '"+Dtos(dFecha1)+"' AND '"+Dtos(dFecha2)+"' AND SE5.D_E_L_E_T_ = ' '"
cQryPag += "	AND SEK.D_E_L_E_T_ = ' 'AND SE5.D_E_L_E_T_ = ' 'AND SE5.E5_RECPAG = 'P' AND SE5.E5_TIPODOC <> 'ES' AND SE5.E5_SITUACA <> 'C' " 

cQryPag += " UNION "
cQryPag += " SELECT SE5.E5_DATA,E5_PREFIXO,E5_NUMERO,E5_VALOR,SE5.E5_CLIFOR,SE5.E5_LOJA,SE5.E5_RECPAG,SE5.E5_TIPO,E5_ORDREC,E5_MOEDA,E5_VLMOED2,E5_TXMOEDA " //Query para Compensaciones
cQryPag += " FROM "+RetSqlName("SE5")+" SE5 "
cQryPag += " WHERE E5_MOTBX='CMP' AND SE5.E5_DATA BETWEEN "+Dtos(dFecha1)+" AND "+Dtos(dFecha2)+"  AND SE5.D_E_L_E_T_ = ' ' AND E5_RECPAG = 'P'"
cQryPag += " AND E5_TIPODOC='CP' AND E5_SITUACA <> 'C' AND E5_FILIAL = '"+xFilial("SE5")+"'"    
*/
cQryPag := "SELECT SE52.E5_DATA,SE5.E5_PREFIXO,SE5.E5_NUMERO,SE5.E5_VALOR,SE5.E5_CLIFOR,SE5.E5_LOJA,SE5.E5_RECPAG,SE5.E5_TIPO,SE5.E5_ORDREC,"
cQryPag += "  	SE5.E5_MOEDA,SE5.E5_VLMOED2,SE5.E5_TXMOEDA,SE5.E5_FILIAL" 
cQryPag += " FROM "+RetSqlName("SE5")+" SE5,"+RetSqlName("SEK")+" SEK, "+RetSqlName("SE5")+" SE52 "
cQryPag += " WHERE SE5.E5_ORDREC = SEK.EK_ORDPAGO AND SEK.EK_TIPO = 'CH' AND SEK.EK_NUM = SE52.E5_NUMERO AND SEK.EK_PREFIXO = SE52.E5_PREFIXO " 
cQryPag += " 	AND SE52.E5_CLIFOR = SEK.EK_FORNECE AND SE52.E5_LOJA = SEK.EK_LOJA AND SE52.E5_FILIAL = '"+xFilial("SE5")+"'" 
cQryPag += "	AND EK_FILIAL = '"+xFilial("SE5")+"' AND SE52.E5_DATA BETWEEN '"+Dtos(dFecha1)+"' AND '"+Dtos(dFecha2)+"' AND SE5.D_E_L_E_T_ = ' ' AND SE5.E5_DATA > '20071231' AND SE52.E5_DATA > '20071231'"
cQryPag += "	AND SEK.D_E_L_E_T_ = ' 'AND SE5.D_E_L_E_T_ = ' 'AND SE5.E5_RECPAG = 'P'AND SE5.E5_SITUACA <> 'C' AND SE52.E5_SITUACA <>'C' AND SE5.E5_TIPODOC <> 'ES' AND SE5.E5_SITUACA <> 'C' " 

cQryPag += " UNION "
cQryPag += " SELECT SE52.E5_DATA,SE5.E5_PREFIXO,SE5.E5_NUMERO,SE5.E5_VALOR,SE5.E5_CLIFOR,SE5.E5_LOJA,SE5.E5_RECPAG,SE5.E5_TIPO,SE5.E5_ORDREC,"
cQryPag += "  	SE5.E5_MOEDA,SE5.E5_VLMOED2,SE5.E5_TXMOEDA,SE5.E5_FILIAL" 
cQryPag += " FROM "+RetSqlName("SE5")+" SE5,"+RetSqlName("SEK")+" SEK, "+RetSqlName("SE5")+" SE52 "
cQryPag += " WHERE SE5.E5_ORDREC = SEK.EK_ORDPAGO AND SEK.EK_TIPO NOT IN ('CH','NF','NDP') AND SEK.EK_NUM = SE52.E5_NUMERO AND SEK.EK_PREFIXO = SE52.E5_PREFIXO " 
cQryPag += " 	AND SE52.E5_CLIFOR = SEK.EK_FORNECE AND SE52.E5_LOJA = SEK.EK_LOJA AND SE52.E5_FILIAL = '"+xFilial("SE5")+"'" 
cQryPag += "	AND EK_FILIAL = '"+xFilial("SE5")+"' AND SE52.E5_DATA BETWEEN '"+Dtos(dFecha1)+"' AND '"+Dtos(dFecha2)+"' AND SE5.D_E_L_E_T_ = ' ' AND SE5.E5_DATA > '20071231' AND SE52.E5_DATA > '20071231'"
cQryPag += "	AND SEK.D_E_L_E_T_ = ' 'AND SE5.D_E_L_E_T_ = ' 'AND SE5.E5_RECPAG = 'P'AND SE5.E5_SITUACA <>'C' AND SE52.E5_SITUACA <>'C' AND SE5.E5_TIPODOC <> 'ES' AND SE5.E5_SITUACA <> 'C' " 

cQryPag += " UNION "
cQryPag += " SELECT SE5.E5_DATA,E5_PREFIXO,E5_NUMERO,E5_VALOR,SE5.E5_CLIFOR,SE5.E5_LOJA,SE5.E5_RECPAG,SE5.E5_TIPO,E5_ORDREC,E5_MOEDA,E5_VLMOED2,E5_TXMOEDA,SE5.E5_FILIAL " //Query para Compensaciones
cQryPag += " FROM "+RetSqlName("SE5")+" SE5 "
cQryPag += " WHERE E5_MOTBX='CMP' AND SE5.E5_DATA BETWEEN '"+Dtos(dFecha1)+"' AND '"+Dtos(dFecha2)+"'  AND SE5.D_E_L_E_T_ = ' ' AND E5_RECPAG = 'P'"
cQryPag += " AND E5_TIPODOC='CP' AND SE5.E5_TIPODOC <> 'ES' AND E5_SITUACA <> 'C' AND E5_FILIAL = '"+xFilial("SE5")+"' AND SE5.E5_DATA > '20071231'"


/******************************************************************************************************************************************/
cQryPag := ChangeQuery(cQryPag)
Memowrite("C:\Qry.sql",cQryPag)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryPag),"QRYPAG",.T.,.T.)
dbSelectArea("QRYPAG")
ProcRegua(QRYPAG->(LastRec()))
While ( !QRYPAG->(Eof()) )        						// Para cada pago se buscará su documento original.
	dbSelectArea("QRYPAG")
	cCurSer := 	QRYPAG->(E5_PREFIXO)
	cCurDoc := 	QRYPAG->(E5_NUMERO)
	cCurPro :=	QRYPAG->(E5_CLIFOR)
	cCurLoj :=	QRYPAG->(E5_LOJA)
	If (AllTrim(QRYPAG->(E5_TIPO)) $ "NF|NCC|NDP")      // En el caso de pagos, estos tipos de títulos se almacenan en SD1
		cQryTit := "SELECT D1_SERIE AS SERIE, D1_DOC AS DOC, D1_COD AS COD,D1_TES AS TES, D1_TOTAL AS TOTAL, D1_FORNECE AS CLIFOR, D1_LOJA AS LOJA"
		cQryTit += " FROM "+RetSqlName("SD1")+" SD1 "
		cQryTit += " WHERE D1_SERIE 		= '"+cCurSer+"' "
		cQryTit += " AND   D1_DOC   		= '"+cCurDoc+"' "
		cQryTit += " AND   D1_FORNECE   	= '"+cCurPro+"' "
		cQryTit += " AND   D1_LOJA   	= '"+cCurLoj+"' "
		cQryTit += " AND   D1_ESPECIE = '"+QRYPAG->(E5_TIPO)+"' AND D1_EMISSAO > '20071231'"
		cQryTit += " AND   D_E_L_E_T_ = '' AND D1_FILIAL = '"+xFilial("SD2")+"'"
		MemoWrite("c:\qryTit.sql",cQryTit)
	else                                                // Toma en cuenta NDC y NCP dentro de SD2
		cQryTit := "SELECT D2_SERIE AS SERIE, D2_DOC AS DOC, D2_COD AS COD,D2_TES AS TES, D2_TOTAL AS TOTAL, D2_CLIENTE AS CLIFOR, D2_LOJA AS LOJA "
		cQryTit += "FROM "+RetSqlName("SD2")+" SD2 "
		cQryTit += "WHERE D2_SERIE = '"+cCurSer+"' "
		cQryTit += "AND   D2_DOC   = '"+cCurDoc+"' "
		cQryTit += "AND   D2_ESPECIE = '"+QRYPAG->(E5_TIPO)+"' AND D2_EMISSAO > '20071231'"
		cQryTit += "AND   D_E_L_E_T_ = ' ' AND D2_FILIAL = '"+xFilial("SD2")+"'"
	endif
	cQryTit := ChangeQuery(cQryTit)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryTit),"QRYTIT",.T.,.T.)
	dbSelectArea("QRYTIT")
	SFC->(DbSetOrder(2))
	QRYTIT->(dbGoTop())
	While ( !QRYTIT->(Eof()) )	 						// Recorrer los ítems del título.
		cCurProd := QRYTIT->(COD)
		cIetuGrp := Posicione("SB1",1,xFilial("SB1")+cCurProd,"B1_GPIETU")   // Se busca grupo Ietu asociado al producto.
		If (!Empty(cIetuGrp))
			cTipGrp := Posicione("CCI",1,xFilial("CCI")+cIetuGrp,"CCI_TIPO")	 // Se busca el tipo del grupo ietu (ingreso/egreso/ambos)
			If (!Empty(cTipGrp) .and. cTipGrp <> "I") 						 // Para grupos ietu que no sean de ingreso.
				If (AllTrim(QRYPAG->(E5_TIPO)) $ "NF|NCC|NDP")
					nCurTot	 	:= Posicione("SF1",1,xFilial("SF1")+QRYTIT->(DOC)+QRYTIT->(SERIE)+QRYTIT->(CLIFOR)+QRYTIT->(LOJA),"F1_VALBRUT")
					nMoneda	 :=SF1->F1_MOEDA
					nTxMoeda :=SF1->F1_TXMOEDA
					nCurTot  :=xMoeda(nCurTot,nMoneda,1,SF1->F1_EMISSAO)
				Else
					nCurTot	 	:= Posicione("SF2",1,xFilial("SF2")+QRYTIT->(DOC)+QRYTIT->(SERIE)+QRYTIT->(CLIFOR)+QRYTIT->(LOJA),"F2_VALBRUT")
					nMoneda	 :=SF2->F2_MOEDA
					nTxMoeda :=SF2->F2_TXMOEDA
					nCurTot  := xMoeda(nCurTot,nMoneda,1,SF2->F2_EMISSAO)
				EndIf
				nPorCent 	:=xMoeda(QRYPAG->(E5_VLMOED2),nMoneda,1,STOD(QRYPAG->(E5_DATA)))/ nCurTot// QRYPAG->(E5_VALOR)/ nCurTot
				
				If SFC->(DbSeek(xFilial("SFC")+QRYTIT->(TES)+"IVC"))// JM para cosiderar la base si el impuesto es incluido
					nValTit	:=(QRYTIT->(TOTAL)/Val(cPorIvc))
				ElseIf SFC->(DbSeek(xFilial("SFC")+QRYTIT->TES+cIEPS))// JM para cosiderar la base si el impuesto es incluido por IEPS
					nValTit	:=	(QRYTIT->(TOTAL)/Val(cPorIEP))
				Else
					nValTit	:=	QRYTIT->(TOTAL)
				EndIf
				nValTit  := xMoeda(nValTit,nMoneda,1,STOD(QRYPAG->(E5_DATA)))
				aAdd(aDetPag, { QRYPAG->(E5_DATA),cIetuGrp,nValTit*nPorCent,QRYTIT->(DOC),QRYTIT->(SERIE),QRYPAG->(E5_ORDREC),QRYPAG->(E5_CLIFOR),QRYPAG->(E5_LOJA),QRYPAG->(E5_RECPAG),'2',QRYPAG->(E5_TIPO)})
			EndIf
		EndIf
		QRYTIT->(dbSkip())
	Enddo
	QRYTIT->(dbCloseArea())
	QRYPAG->(dbSkip())
	IncProc("Procesando Pagos...")
Enddo
QRYPAG->(dbCloseArea())
dbSelectArea("CDJ")
dbSetOrder(1)

// Consulta de cobros efectuados en SE5
//------------------------------------
aTotales 	:= {}
nCurTot	 	:=	0
nMoneda	 	:= 	1
nTxMoeda 	:=	1

/*
cQryCob := "SELECT SE5.E5_DATA,E5_PREFIXO,E5_NUMERO,E5_VALOR,SE5.E5_CLIFOR,SE5.E5_LOJA,SE5.E5_RECPAG,SE5.E5_TIPO,E5_ORDREC,E5_MOEDA,E5_VLMOED2,E5_TXMOEDA"
cQryCob += " FROM "+RetSqlName("SE5")+" SE5 "
cQryCob += " WHERE  E5_ORDREC IN
cQryCob += " 		(SELECT EL_RECIBO FROM "+RetSqlName("SEL")+" SEL, "+RetSqlName("SE5")+" SE5  WHERE  SEL.EL_TIPO = 'CH' AND SEL.EL_NUMERO = SE5.E5_NUMERO
cQryCob += "		AND SEL.EL_PREFIXO = SE5.E5_PREFIXO AND SE5.E5_CLIFOR = SEL.EL_CLIORIG AND SE5.E5_LOJA = SEL.EL_LOJORIG AND E5_FILIAL = '"+xFilial("SE5")+"' AND EL_FILIAL = '"+xFilial("SEL")+"'"
cQryCob += "		AND SE5.E5_DATA BETWEEN "+Dtos(dFecha1)+" AND "+Dtos(dFecha2)+" AND   SEL.D_E_L_E_T_ = '' AND   SE5.D_E_L_E_T_ = '' )""
cQryCob += " AND SE5.D_E_L_E_T_ = ' 'AND E5_RECPAG = 'R' AND E5_TIPODOC <> 'ES' AND E5_SITUACA <> 'C' AND SE5.E5_TIPO <> 'CH' AND E5_FILIAL = '"+xFilial("SE5")+"'"
cQryCob += " UNION " 
cQryCob += " SELECT SE5.E5_DATA,E5_PREFIXO,E5_NUMERO,E5_VALOR,SE5.E5_CLIFOR,SE5.E5_LOJA,SE5.E5_RECPAG,SE5.E5_TIPO,E5_ORDREC,E5_MOEDA,E5_VLMOED2,E5_TXMOEDA "
cQryCob += " FROM "+RetSqlName("SE5")+" SE5 "
cQryCob += " WHERE  E5_ORDREC IN  "
cQryCob += " 		(SELECT EL_RECIBO FROM "+RetSqlName("SEL")+" SEL, "+RetSqlName("SE5")+" SE5  WHERE  SEL.EL_TIPO NOT IN ('CH','NF','NDC') AND SEL.EL_NUMERO = SE5.E5_NUMERO "
cQryCob += "		AND SEL.EL_PREFIXO = SE5.E5_PREFIXO AND SE5.E5_CLIFOR = SEL.EL_CLIORIG AND SE5.E5_LOJA = SEL.EL_LOJORIG AND E5_FILIAL = '"+xFilial("SE5")+"' AND EL_FILIAL = '"+xFilial("SEL")+"'"
cQryCob += "		AND SE5.E5_DATA BETWEEN "+Dtos(dFecha1)+" AND "+Dtos(dFecha2)+" AND   SEL.D_E_L_E_T_ = '' AND   SE5.D_E_L_E_T_ = '' )""
cQryCob += " AND SE5.D_E_L_E_T_ = ' 'AND E5_RECPAG = 'R' AND E5_TIPODOC <> 'ES' AND E5_SITUACA <> 'C' AND SE5.E5_TIPO NOT IN  ('CH','EF','VL','TF') AND E5_FILIAL = '"+xFilial("SE5")+"'"
*/

cQryCob := "SELECT SE52.E5_DATA,SE5.E5_PREFIXO,SE5.E5_NUMERO,SE5.E5_VALOR,SE5.E5_CLIFOR,SE5.E5_LOJA,SE5.E5_RECPAG,SE5.E5_TIPO, "
cQryCob += " SE5.E5_ORDREC,SE5.E5_MOEDA,SE5.E5_VLMOED2,SE5.E5_TXMOEDA,SEL.EL_TIPO,SE5.E5_TIPODOC,SE5.E5_MOTBX,SE5.E5_FILIAL "
cQryCob += " FROM "+RetSqlName("SE5")+" SE5 ,"+RetSqlName("SEL")+" SEL, "+RetSqlName("SE5")+" SE52 " 
cQryCob += " WHERE SE5.E5_ORDREC = EL_RECIBO  AND SEL.EL_TIPO = 'CH' AND SEL.EL_NUMERO = SE52.E5_NUMERO "
cQryCob += " AND SEL.EL_PREFIXO = SE52.E5_PREFIXO AND SE52.E5_CLIFOR = SEL.EL_CLIORIG AND SE52.E5_LOJA = SEL.EL_LOJORIG AND SE52.E5_FILIAL = '"+xFilial("SE5")+"'" 
cQryCob += " AND EL_FILIAL = '"+xFilial("SEL")+"' AND SE52.E5_DATA BETWEEN '"+Dtos(dFecha1)+"' AND '"+Dtos(dFecha2)+"' AND SEL.D_E_L_E_T_ = ' ' AND SE52.D_E_L_E_T_ = ' '" 
cQryCob += " AND SE5.D_E_L_E_T_ = ' 'AND SE5.E5_RECPAG = 'R' AND SE5.E5_TIPODOC <> 'ES' AND SE52.E5_SITUACA <> 'C' AND SE5.E5_SITUACA <> 'C' AND SE5.E5_TIPO <> 'CH'  AND SE5.E5_TIPO <> 'NCC' AND SE5.E5_TIPO <> 'RA'"
cQryCob += " AND SE5.E5_FILIAL = '"+xFilial("SE5")+"' AND SE52.E5_MOTBX <> 'CMP' AND SE5.E5_MOTBX <> 'CMP' AND SE52.E5_TIPODOC <> 'ES' AND SE52.E5_RECPAG <> 'P'"
cQryCob += " UNION " 
cQryCob += " SELECT SE52.E5_DATA,SE5.E5_PREFIXO,SE5.E5_NUMERO,SE5.E5_VALOR,SE5.E5_CLIFOR,SE5.E5_LOJA,SE5.E5_RECPAG,SE5.E5_TIPO, "
cQryCob += " SE5.E5_ORDREC,SE5.E5_MOEDA,SE5.E5_VLMOED2,SE5.E5_TXMOEDA,SEL.EL_TIPO,SE5.E5_TIPODOC,SE5.E5_MOTBX,SE5.E5_FILIAL "
cQryCob += " FROM "+RetSqlName("SE5")+" SE5 ,"+RetSqlName("SEL")+" SEL, "+RetSqlName("SE5")+" SE52 " 
cQryCob += " WHERE SE5.E5_ORDREC = EL_RECIBO  AND SEL.EL_TIPO NOT IN ('CH','NF','NDC') AND SEL.EL_NUMERO = SE52.E5_NUMERO "
cQryCob += " AND SEL.EL_PREFIXO = SE52.E5_PREFIXO AND SE52.E5_CLIFOR = SEL.EL_CLIORIG AND SE52.E5_LOJA = SEL.EL_LOJORIG AND SE52.E5_FILIAL = '"+xFilial("SE5")+"'" 
cQryCob += " AND EL_FILIAL = '"+xFilial("SEL")+"' AND SE52.E5_DATA BETWEEN '"+Dtos(dFecha1)+"' AND '"+Dtos(dFecha2)+"' AND SEL.D_E_L_E_T_ = ' ' AND SE52.D_E_L_E_T_ = ' '" 
cQryCob += " AND SE5.D_E_L_E_T_ = ' 'AND SE5.E5_RECPAG = 'R' AND SE5.E5_TIPODOC <> 'ES' AND SE52.E5_SITUACA <> 'C' AND SE5.E5_SITUACA <> 'C' AND SE5.E5_TIPO NOT IN  ('CH','EF','VL','TF','NCC','RA')  "
cQryCob += " AND SE5.E5_FILIAL = '"+xFilial("SE5")+"'  AND SEL.EL_TIPODOC <> 'RA'"
cQryCob += " UNION "
cQryCob += " SELECT SE5.E5_DATA,E5_PREFIXO,E5_NUMERO,E5_VALOR,SE5.E5_CLIFOR,SE5.E5_LOJA,SE5.E5_RECPAG,SE5.E5_TIPO,E5_ORDREC,E5_MOEDA,E5_VLMOED2,E5_TXMOEDA,SE5.E5_TIPO AS EL_TIPO,SE5.E5_TIPODOC,SE5.E5_MOTBX,SE5.E5_FILIAL" //Query para Compensaciones
cQryCob += " FROM "+RetSqlName("SE5")+" SE5 "
cQryCob += " WHERE E5_MOTBX='CMP' AND SE5.E5_DATA BETWEEN '"+Dtos(dFecha1)+"' AND '"+Dtos(dFecha2)+"'  AND SE5.D_E_L_E_T_ = ' ' AND E5_RECPAG = 'R'"
cQryCob += " AND E5_TIPODOC='CP' AND E5_SITUACA <> 'C' AND E5_FILIAL = '"+xFilial("SE5")+"'"   /*
cQryCob := "SELECT SE52.E5_DATA,SE5.E5_PREFIXO,SE5.E5_NUMERO,SE5.E5_VALOR,SE5.E5_CLIFOR,SE5.E5_LOJA,SE5.E5_RECPAG,SE5.E5_TIPO, "
cQryCob += " SE5.E5_ORDREC,SE5.E5_MOEDA,SE5.E5_VLMOED2,SE5.E5_TXMOEDA,SEL.EL_TIPO "
cQryCob += " FROM "+RetSqlName("SE5")+" SE5 ,"+RetSqlName("SEL")+" SEL, "+RetSqlName("SE5")+" SE52 " 
cQryCob += " WHERE SE5.E5_ORDREC = EL_RECIBO  AND SEL.EL_TIPO = 'CH' AND SEL.EL_NUMERO = SE52.E5_NUMERO "
cQryCob += " AND SEL.EL_PREFIXO = SE52.E5_PREFIXO AND SE52.E5_CLIFOR = SEL.EL_CLIORIG AND SE52.E5_LOJA = SEL.EL_LOJORIG AND SE52.E5_FILIAL = '"+xFilial("SE5")+"'" 
cQryCob += " AND EL_FILIAL = '"+xFilial("SEL")+"' AND SE52.E5_DATA BETWEEN '"+Dtos(dFecha1)+"' AND '"+Dtos(dFecha2)+"' AND SEL.D_E_L_E_T_ = ' ' AND SE52.D_E_L_E_T_ = ' '" 
cQryCob += " AND SE5.D_E_L_E_T_ = ' 'AND SE5.E5_RECPAG = 'R' AND SE5.E5_TIPODOC <> 'ES' AND SE5.E5_SITUACA <> 'C' AND SE5.E5_TIPO <> 'CH' "
cQryCob += " AND SE5.E5_FILIAL = '"+xFilial("SE5")+"'"
cQryCob += " UNION " 
cQryCob += " SELECT SE52.E5_DATA,SE5.E5_PREFIXO,SE5.E5_NUMERO,SE5.E5_VALOR,SE5.E5_CLIFOR,SE5.E5_LOJA,SE5.E5_RECPAG,SE5.E5_TIPO, "
cQryCob += " SE5.E5_ORDREC,SE5.E5_MOEDA,SE5.E5_VLMOED2,SE5.E5_TXMOEDA,SEL.EL_TIPO "
cQryCob += " FROM "+RetSqlName("SE5")+" SE5 ,"+RetSqlName("SEL")+" SEL, "+RetSqlName("SE5")+" SE52 " 
cQryCob += " WHERE SE5.E5_ORDREC = EL_RECIBO  AND SEL.EL_TIPO NOT IN ('CH','NF','NDC') AND SEL.EL_NUMERO = SE52.E5_NUMERO "
cQryCob += " AND SEL.EL_PREFIXO = SE52.E5_PREFIXO AND SE52.E5_CLIFOR = SEL.EL_CLIORIG AND SE52.E5_LOJA = SEL.EL_LOJORIG AND SE52.E5_FILIAL = '"+xFilial("SE5")+"'" 
cQryCob += " AND EL_FILIAL = '"+xFilial("SEL")+"' AND SE52.E5_DATA BETWEEN '"+Dtos(dFecha1)+"' AND '"+Dtos(dFecha2)+"' AND SEL.D_E_L_E_T_ = ' ' AND SE52.D_E_L_E_T_ = ' '" 
cQryCob += " AND SE5.D_E_L_E_T_ = ' 'AND SE5.E5_RECPAG = 'R' AND SE5.E5_TIPODOC <> 'ES' AND SE5.E5_SITUACA <> 'C' AND SE5.E5_TIPO NOT IN  ('CH','EF','VL','TF')  "
cQryCob += " AND SE5.E5_FILIAL = '"+xFilial("SE5")+"'"
cQryCob += " UNION "
cQryCob += " SELECT SE5.E5_DATA,E5_PREFIXO,E5_NUMERO,E5_VALOR,SE5.E5_CLIFOR,SE5.E5_LOJA,SE5.E5_RECPAG,SE5.E5_TIPO,E5_ORDREC,E5_MOEDA,E5_VLMOED2,E5_TXMOEDA,SE5.E5_TIPO AS EL_TIPO " //Query para Compensaciones
cQryCob += " FROM "+RetSqlName("SE5")+" SE5 "
cQryCob += " WHERE E5_MOTBX='CMP' AND SE5.E5_DATA BETWEEN "+Dtos(dFecha1)+" AND "+Dtos(dFecha2)+"  AND SE5.D_E_L_E_T_ = ' ' AND E5_RECPAG = 'R'"
cQryCob += " AND E5_TIPODOC='CP' AND E5_SITUACA <> 'C' AND E5_FILIAL = '"+xFilial("SE5")+"'"     */
cQryCob := ChangeQuery(cQryCob)
MemoWrite("C:\QryCob.sql",cQryCob)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryCob),"QRYCOB",.T.,.T.)
dbSelectArea("QRYCOB")
ProcRegua(QRYCOB->(LastRec()))
While ( !QRYCOB->(Eof()) )        						// Para cada pago se buscará su documento original.
	dbSelectArea("QRYCOB")
	cCurSer := QRYCOB->(E5_PREFIXO)
	cCurDoc := QRYCOB->(E5_NUMERO)
	cCurPro :=	QRYCOB->(E5_CLIFOR)
	cCurLoj :=	QRYCOB->(E5_LOJA)
	If (AllTrim(QRYCOB->(E5_TIPO)) $ "NCC|NDP")      // En el caso de cobros, estos tipos de títulos (NCC,NDP) se almacenan en SD1
		cQryTit := "SELECT D1_SERIE AS SERIE, D1_DOC AS DOC, D1_COD AS COD,D1_TES AS TES, D1_TOTAL AS TOTAL, D1_FORNECE AS CLIFOR, D1_LOJA AS LOJA "
		cQryTit += "FROM "+RetSqlName("SD1")+" SD1 "
		cQryTit += "WHERE D1_SERIE = '"+cCurSer+"' "
		cQryTit += "AND   D1_DOC   = '"+cCurDoc+"' "
		cQryTit += "AND   D1_FORNECE = '"+cCurPro+"' "
		cQryTit += "AND   D1_LOJA   = '"+cCurLoj+"' "
		cQryTit += "AND   D1_ESPECIE = '"+QRYCOB->(E5_TIPO)+"' "
		cQryTit += "AND   D_E_L_E_T_ = '' AND D1_FILIAL = '"+xFilial("SD1")+"'"
	Else                                                // Toma en cuenta NDC y NCP dentro de SD2
		cQryTit := "SELECT D2_SERIE AS SERIE, D2_DOC AS DOC, D2_COD AS COD,D2_TES AS TES, D2_TOTAL AS TOTAL, D2_CLIENTE AS CLIFOR, D2_LOJA AS LOJA "
		cQryTit += "FROM "+RetSqlName("SD2")+" SD2 "
		cQryTit += "WHERE D2_SERIE = '"+cCurSer+"' "
		cQryTit += "AND   D2_DOC   = '"+cCurDoc+"' "
		cQryTit += "AND   D2_ESPECIE = '"+QRYCOB->(E5_TIPO)+"' "
		cQryTit += "AND   D_E_L_E_T_ = '' AND D2_FILIAL = '"+xFilial("SD2")+"'"
	EndIf
	
	cQryTit := ChangeQuery(cQryTit)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryTit),"QRYTIT",.T.,.T.)
	dbSelectArea("QRYTIT")
	SFC->(DbSetOrder(2))
	QRYTIT->(dbGoTop())
	While ( !QRYTIT->(Eof()) )	 						// Recorrer los ítems del título.
		cCurProd := QRYTIT->(COD)
		cIetuGrp := Posicione("SB1",1,xFilial("SB1")+cCurProd,"B1_GPIETU")   // Se busca grupo Ietu asociado al producto.
		if (!Empty(cIetuGrp))
			cTipGrp := Posicione("CCI",1,xFilial("CCI")+cIetuGrp,"CCI_TIPO")	 // Se busca el tipo del grupo ietu (ingreso/egreso/ambos)
			
			if (!Empty(cTipGrp) .and. cTipGrp <> "E") 						 // Para grupos ietu que no sean de egreso.
				If (AllTrim(QRYCOB->(E5_TIPO)) $ "NCC|NCP")
					nCurTot	 	:= Posicione("SF1",1,xFilial("SF1")+QRYTIT->(DOC)+QRYTIT->(SERIE)+QRYTIT->(CLIFOR)+QRYTIT->(LOJA),"F1_VALBRUT")
					nMoneda	 :=SF1->F1_MOEDA
					nTxMoeda :=SF1->F1_TXMOEDA
					nCurTot  := xMoeda(nCurTot,nMoneda,1,SF1->F1_EMISSAO)
				Else
					nCurTot	 	:= Posicione("SF2",1,xFilial("SF2")+QRYTIT->(DOC)+QRYTIT->(SERIE)+QRYTIT->(CLIFOR)+QRYTIT->(LOJA),"F2_VALBRUT")
					nMoneda	 :=SF2->F2_MOEDA
					nTxMoeda :=SF2->F2_TXMOEDA
					nCurTot  := xMoeda(nCurTot,nMoneda,1,SF2->F2_EMISSAO)
				EndIf
				nPorCent 	:= xMoeda(QRYCOB->(E5_VLMOED2),nMoneda,1,STOD(QRYCOB->(E5_DATA)))/ nCurTot
				If SFC->(DbSeek(xFilial("SFC")+QRYTIT->TES+"IVC"))// JM para cosiderar la base si el impuesto es incluido
					nValTit  := (QRYTIT->(TOTAL)/Val(cPorIvc))
				ElseIf SFC->(DbSeek(xFilial("SFC")+QRYTIT->TES+cIEPS))// JM para cosiderar la base si el impuesto es incluido por IEPS
					nValTit  := (QRYTIT->(TOTAL)/Val(cPorIEP))
				Else
					nValTit  := QRYTIT->(TOTAL)
				EndIf
				nValTit  := xMoeda(nValTit,nMoneda,1,STOD(QRYCOB->(E5_DATA)))
				IF (!SEL->(DbSeek(xFilial("SEL")+QRYCOB->(E5_ORDREC)+"CH")) .AND. QRYCOB->(EL_TIPO) $ "NCC|RA" ) .OR. ! QRYCOB->(EL_TIPO) $ "NCC|RA" 
					aAdd(aDetCob, { QRYCOB->(E5_DATA),cIetuGrp,nValTit*nPorCent,QRYTIT->(DOC),QRYTIT->(SERIE),QRYCOB->(E5_ORDREC),QRYCOB->(E5_CLIFOR),QRYCOB->(E5_LOJA),QRYCOB->(E5_RECPAG),'1',QRYCOB->(E5_TIPO)})
					//						1			2								3												4			5						6				7					8				9
			    EndIf
			endif
		endif
		QRYTIT->(dbSkip())
	Enddo
	QRYTIT->(dbCloseArea())
	QRYCOB->(dbSkip())
Enddo
QRYCOB->(dbCloseArea())

/***************************************                          ************************************/
/***************************************                          ************************************/
/***************************************                          ************************************/
cQryNcc := " SELECT F1_SERIE,F1_DOC,F1_DOC,F1_LOJA,F1_VALBRUT,F1_MOEDA,F1_TXMOEDA,F1_VALBRUT,F1_VALMERC,F1_FORNECE,F1_LOJA,F1_EMISSAO,F1_ESPECIE  FROM "+RetSqlName("SF1")+" SF1 "
cQryNcc += " WHERE F1_ESPECIE='NCC' AND SF1.D_E_L_E_T_ <> '*' AND F1_EMISSAO BETWEEN '"+Dtos(dFecha1)+"' AND '"+Dtos(dFecha2)+"'"
cQryNcc += " AND F1_FILIAL = '"+xFilial("SF1")+"'"
cQryNcc := ChangeQuery(cQryNcc)
MemoWrite("C:\QRYNCC.sql",cQryNcc)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryNcc),"QRYNCC",.T.,.T.)
dbSelectArea("QRYNCC")
While ( !QRYNCC->(Eof()) )       						// Para cada pago se buscará su documento original.
	cCurSer		:= 	QRYNCC->(F1_SERIE)
	cCurDoc		:= 	QRYNCC->(F1_DOC)
	cCurPro		:=	QRYNCC->(F1_FORNECE)
	cCurLoj		:=	QRYNCC->(F1_LOJA)
	nCurTot		:= 	QRYNCC->(F1_VALBRUT)
	nMoneda		:=	QRYNCC->(F1_MOEDA)
	nTxMoeda 	:=	QRYNCC->(F1_TXMOEDA)
	nCurTot  :=xMoeda(nCurTot,nMoneda,1,QRYNCC->(F1_EMISSAO))
	cQryTit := "SELECT D1_SERIE AS SERIE, D1_DOC AS DOC, D1_COD AS COD,D1_TES AS TES, D1_TOTAL AS TOTAL, D1_FORNECE AS CLIFOR, D1_LOJA AS LOJA "
	cQryTit += "FROM "+RetSqlName("SD1")+" SD1 "
	cQryTit += "WHERE D1_SERIE = '"+cCurSer+"' "
	cQryTit += "AND   D1_DOC   = '"+cCurDoc+"' "
	cQryTit += "AND D1_FORNECE = '"+cCurPro+"' "
	cQryTit += "AND   D1_LOJA   = '"+cCurLoj+"' "
	cQryTit += "AND   D1_ESPECIE = 'NCC'"
	cQryTit += "AND   D_E_L_E_T_ = '' AND D1_FILIAL = '"+xFilial("SD1")+"'"	
	cQryTit := ChangeQuery(cQryTit)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryTit),"QRYTIT",.T.,.T.)
	dbSelectArea("QRYTIT")
	SFC->(DbSetOrder(2))
	QRYTIT->(dbGoTop())
	While ( !QRYTIT->(Eof()) )	 						// Recorrer los ítems del título.
		cCurProd := QRYTIT->(COD)
		cIetuGrp := Posicione("SB1",1,xFilial("SB1")+cCurProd,"B1_GPIETU")   // Se busca grupo Ietu asociado al producto.
		If (!Empty(cIetuGrp))
			cTipGrp := Posicione("CCI",1,xFilial("CCI")+cIetuGrp,"CCI_TIPO")	 // Se busca el tipo del grupo ietu (ingreso/egreso/ambos)
			If (!Empty(cTipGrp) .and. cTipGrp <> "E") 						 // Para grupos ietu que no sean de egreso.
				If SFC->(DbSeek(xFilial("SFC")+QRYTIT->TES+"IVC"))// JM para cosiderar la base si el impuesto es incluido
					nValTit  := (QRYTIT->(TOTAL)/Val(cPorIvc))
				ElseIf SFC->(DbSeek(xFilial("SFC")+QRYTIT->TES+cIEPS))// JM para cosiderar la base si el impuesto es incluido por IEPS
					nValTit  := (QRYTIT->(TOTAL)/Val(cPorIEP))
				Else
					nValTit  := QRYTIT->(TOTAL)
				EndIf
				nValTit  := xMoeda(nValTit,nMoneda,1,STOD(QRYNCC->(F1_EMISSAO)))
				aAdd(aDetCob, { QRYNCC->(F1_EMISSAO),cIetuGrp,nValTit * -1,QRYTIT->(DOC),QRYTIT->(SERIE),"",QRYNCC->(F1_FORNECE),QRYNCC->(F1_LOJA),'R','1',QRYNCC->(F1_ESPECIE)})
				//						1				2		3			4				5			  6				7					8		9   10
			Endif
		Endif
		QRYTIT->(dbSkip())
	Enddo
	QRYTIT->(dbCloseArea())
	QRYNCC->(dbSkip())
Enddo
QRYNCC->(dbCloseArea())
/***************************************                          ************************************/
/***************************************                          ************************************/
/***************************************                          ************************************/

cQryPag := " SELECT *  FROM "+RetSqlName("SF2")+" SF2 "
cQryPag += " WHERE F2_ESPECIE='NCP' AND SF2.D_E_L_E_T_ <> '*' AND F2_EMISSAO BETWEEN '"+Dtos(dFecha1)+"' AND '"+Dtos(dFecha2)+"'"
cQryPag += " AND F2_FILIAL = '"+xFilial("SF2")+"'"
cQryPag := ChangeQuery(cQryPag)
MemoWrite("C:\QRYNCP.sql",cQryPag)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryPag),"QRYNCP",.T.,.T.)
dbSelectArea("QRYNCP")
While ( !QRYNCP->(Eof()) )       						// Para cada pago se buscará su documento original.
	dbSelectArea("QRYNCP")
	cCurSer		:= 	QRYNCP->(F2_SERIE)
	cCurDoc		:= 	QRYNCP->(F2_DOC)
	cCurPro		:=	QRYNCP->(F2_CLIENTE)
	cCurLoj		:=	QRYNCP->(F2_LOJA)
	nCurTot		:= 	QRYNCP->(F2_VALBRUT)
	nMoneda		:=	QRYNCP->(F2_MOEDA)
	nTxMoeda 	:=	QRYNCP->(F2_TXMOEDA)
	nCurTot  :=xMoeda(nCurTot,nMoneda,1,QRYNCP->(F2_EMISSAO))
	cQryTit := "SELECT D2_SERIE AS SERIE, D2_DOC AS DOC, D2_COD AS COD,D2_TES AS TES, D2_TOTAL AS TOTAL, D2_CLIENTE AS CLIFOR, D2_LOJA AS LOJA "
	cQryTit += "FROM "+RetSqlName("SD2")+" SD2 "
	cQryTit += "WHERE D2_SERIE = '"+cCurSer+"' "
	cQryTit += "AND   D2_DOC   = '"+cCurDoc+"' "
	cQryTit += "AND   D2_CLIENTE = '"+cCurPro+"' "
	cQryTit += "AND   D2_LOJA   = '"+cCurLoj+"' "
	cQryTit += "AND   D2_ESPECIE = 'NCP'"
	cQryTit += "AND   D_E_L_E_T_ = '' AND D2_FILIAL = '"+xFilial("SD2")+"'"
	cQryTit := ChangeQuery(cQryTit)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryTit),"QRYTIT",.T.,.T.)
	dbSelectArea("QRYTIT")
	SFC->(DbSetOrder(2))
	QRYTIT->(dbGoTop())
	While ( !QRYTIT->(Eof()) )// Recorrer los ítems del título.
		cCurProd := QRYTIT->(COD)
		cIetuGrp := Posicione("SB1",1,xFilial("SB1")+cCurProd,"B1_GPIETU")   // Se busca grupo Ietu asociado al producto.
		If (!Empty(cIetuGrp))
			cTipGrp := Posicione("CCI",1,xFilial("CCI")+cIetuGrp,"CCI_TIPO")	 // Se busca el tipo del grupo ietu (ingreso/egreso/ambos)
			If (!Empty(cTipGrp) .and. cTipGrp <> "I") 						 // Para grupos ietu que no sean de egreso.
				If SFC->(DbSeek(xFilial("SFC")+QRYTIT->TES+"IVC"))// JM para cosiderar la base si el impuesto es incluido
					nValTit  := (QRYTIT->(TOTAL)/Val(cPorIvc))
				ElseIf SFC->(DbSeek(xFilial("SFC")+QRYTIT->TES+cIEPS))// JM para cosiderar la base si el impuesto es incluido por IEPS
					nValTit  := (QRYTIT->(TOTAL)/Val(cPorIEP))
				Else
					nValTit  := QRYTIT->(TOTAL)
				EndIf
				nValTit  := xMoeda(nValTit,nMoneda,1,STOD(QRYNCP->(F2_EMISSAO)))
				aAdd(aDetPag, { QRYNCP->(F2_EMISSAO),cIetuGrp,nValTit * -1,QRYTIT->(DOC),QRYTIT->(SERIE),"",QRYNCP->(F2_CLIENTE),QRYNCP->(F2_LOJA),'P','1',QRYNCP->(F2_ESPECIE)})
				//						1				2		3			4				5			  6				7					8		9  10
				//x[10]+x[2]+x[1]+x[6]+x[4]+x[5]
			Endif
		Endif
		QRYTIT->(dbSkip())
	Enddo
	QRYTIT->(dbCloseArea())
	QRYNCP->(dbSkip())
Enddo
QRYNCP->(dbCloseArea())
/***************************************                          ************************************/
/***************************************                          ************************************/
/***************************************                          ************************************/


dbSelectArea("CDJ")
dbSetOrder(1)

/************************************************************************************************
**								IMPRESION DE INFORME 										   **
*************************************************************************************************
**  								JMendoza												   **
************************************************************************************************/

aDetCob:=aSort(aDetCOB,,,{|x,y| x[10]+x[2]+x[1]+x[6]+x[4]+x[5] < y[10]+y[2]+y[1]+y[6]+y[4]+y[5]})   // Ordenado de los Vectores
aDetPag:=aSort(aDetPag,,,{|x,y| x[10]+x[2]+x[1]+x[6]+x[4]+x[5] < y[10]+y[2]+y[1]+y[6]+y[4]+y[5]})


// --------------------------------------
Private	cFromDate 	:= SubStr(dtos(dFecha1),1,4)+SubStr(dtos(dFecha1),5,2)
Private cToDate		:= SubStr(dtos(dFecha2),1,4)+SubStr(dtos(dFecha2),5,2)
Private cCurGrp		:= ""
private nTotalIng		:= 0
private nTotalEgr		:= 0

// Variables de control de impresion
// ---------------------------------
Private nCS			:=	{300,900,1500,2100,2380}			// Column Spaces - Espacio desde margen de cada columna

// Variables de Encabezado
// -----------------------
Private cNomEmp 	:= 	ALLTRIM(SM0->M0_NOMECOM)
Private cNomFil 	:= 	ALLTRIM(SM0->M0_FILIAL)
Private cNomPrg		:= 	"Cálculo de impuesto IETU"
//Private nTsIETU		:=	SuperGetMV("MV_TSIETU ",,.F.)

// Variables de Impresion y fuentes
// --------------------------------

Private lCob		:=	.F.
Private ntam		:=	25

cIETU:=""
nValDoc:=0
nValGPO:=0
nTotIng:=0
nTotEgr:=0
cTipTmp:=""
If Len(aDetPag)	> 0 .OR. Len(aDetCob) >0
	
	GrpTmp:=""
	If Len(aDetCob)	> 0
		cDoctos:=aDetCob[1][5]+aDetCob[1][4]+aDetCob[1][7]+aDetCob[1][8]+aDetCob[1][2]+aDetCob[1][11]
		For i := 1 to Len(aDetCob)// Mostrar
			If aDetCob[i][2] != GrpTmp
				If i <> 1
					//nTotalIng:=nTotalIng+nValDoc
					If aDetCob[i][5]+aDetCob[i][4]+aDetCob[i][7]+aDetCob[i][8]+aDetCob[i][2]+aDetCob[i][11] != cDoctos
						RecLock("CDK",.T.)
						CDK->CDK_Filial		:= xFilial("CDK")
						CDK->CDK_FECHA 		:=  Dtos(dFecha1) // AÑO y MES en cuestion
						CDK->CDK_GPIETU 	:=  GrpTmp
						CDK->CDK_DTCOPG		:=  STOD(aDetCob[i-1][1])
						CDK->CDK_RECPAG		:=  aDetCob[i-1][6]
						//CDK->CDK_SERECP		:=	aDetCob[i-1][11]
						CDK->CDK_DOC			:=	aDetCob[i-1][4]
						CDK->CDK_SERIE		:=	aDetCob[i-1][5]
						CDK->CDK_CLIFOR		:=	aDetCob[i-1][7]
						CDK->CDK_LOJA		:=	aDetCob[i-1][8]
						CDK->CDK_BASE		:=  nValDoc
						CDK->CDK_RP			:=	'R'
						MsUnlock()
						nValDoc:=0//aDetCob[i][3]
						cDoctos:=aDetCob[i][5]+aDetCob[i][4]+aDetCob[i][7]+aDetCob[i][8]+aDetCob[i][2]+aDetCob[i][11]
					EndIf
					if CDJ->((dbSeek(xFilial("CDJ")+SubStr(aDetCob[i,1],1,6)+GrpTmp)))
						RecLock("CDJ",.F.)
//						CDJ->CDJ_CIEANT := Dtos(dFecha1)
						CDJ->CDJ_TOTING := nValGPO
					else
						RecLock("CDJ",.T.)
						CDJ->CDJ_FILIAL		:= xFilial("CDJ")
						CDJ->CDJ_FECHA 		:= DtoS(dFecha1)
						CDJ->CDJ_GPIETU 	:= GrpTmp
						//CDJ->CDJ_CIEANT		:= CTOD(' ')
						CDJ->CDJ_TOTEGR		:= 0
						CDJ->CDJ_TOTING		:= nValGPO
					endif
					CDJ->(MsUnlock())
					CDJ->(FkCommit())
					nValGPO:=0
				EndIf
			EndIf
			nValDoc+=aDetCob[i][3]
			nValGPO+=aDetCob[i][3]
			nTotalIng+=aDetCob[i][3]
			If aDetCob[i][5]+aDetCob[i][4]+aDetCob[i][7]+aDetCob[i][8]+aDetCob[i][2]+aDetCob[i][11] != cDoctos
				If i > 1
					nValDoc-=aDetCob[i][3]
					RecLock("CDK",.T.)
					CDK->CDK_FILIAL		:= xFilial("CDK")
					CDK->CDK_FECHA 		:=  Dtos(dFecha1) // AÑO y MES en cuestion
					CDK->CDK_GPIETU 	:=  GrpTmp
					CDK->CDK_DTCOPG		:=  STOD(aDetCob[i-1][1])
					CDK->CDK_RECPAG		:=  aDetCob[i-1][6]
					//CDK->CDK_SERECP		:=	aDetCob[i-1][11]
					CDK->CDK_DOC			:=	aDetCob[i-1][4]
					CDK->CDK_SERIE		:=	aDetCob[i-1][5]
					CDK->CDK_CLIFOR		:=	aDetCob[i-1][7]
					CDK->CDK_LOJA		:=	aDetCob[i-1][8]
					CDK->CDK_BASE		:=  nValDoc
					CDK->CDK_RP			:=	'R'
					MsUnlock()
					nValDoc:=aDetCob[i][3]
				EndIf
			EndIf
			cDoctos:=aDetCob[i][5]+aDetCob[i][4]+aDetCob[i][7]+aDetCob[i][8]+aDetCob[i][2]+aDetCob[i][11]
			//cIETU:=cIETU+aDetCob[i][2]+","+aDetCob[i][1]+","+aDetCob[i][6]+","+aDetCob[i][5]+","+aDetCob[i][4]+","+aDetCob[i][7]+","+aDetCob[i][8]+","+str(aDetCob[i][3])+" "+cEOL
			GrpTmp:=aDetCob[i][2]
			cTipTmp:=aDetCob[i][9]
		Next i
		If nValDoc <> 0
			RecLock("CDK",.T.)
			CDK->CDK_FILIAL		:= xFilial("CDK")
			CDK->CDK_FECHA 		:=  Dtos(dFecha1) // AÑO y MES en cuestion
			CDK->CDK_GPIETU 	:=  GrpTmp
			CDK->CDK_DTCOPG		:=  STOD(aDetCob[Len(aDetCob)][1])
			CDK->CDK_RECPAG		:=  aDetCob[Len(aDetCob)][6]
			//CDK->CDK_SERECP		:=	aDetCob[Len(aDetCob)][11]
			CDK->CDK_DOC			:=	aDetCob[Len(aDetCob)][4]
			CDK->CDK_SERIE		:=	aDetCob[Len(aDetCob)][5]
			CDK->CDK_CLIFOR		:=	aDetCob[Len(aDetCob)][7]
			CDK->CDK_LOJA		:=	aDetCob[Len(aDetCob)][8]
			CDK->CDK_BASE		:=  nValDoc
			CDK->CDK_RP			:=	'R'
			MsUnlock()
			nValDoc:=0
		EndIf
		
		if CDJ->((dbSeek(xFilial("CDJ")+SubStr(aDetCob[Len(aDetCob),1],1,6)+GrpTmp)))
			RecLock("CDJ",.F.)
			//CDJ->CDJ_CIEANT := ddatabase
			CDJ->CDJ_TOTING := nValGPO
		else
			RecLock("CDJ",.T.)
			CDJ->CDJ_FILIAL		:= xFilial("CDJ")
			CDJ->CDJ_FECHA 		:= Dtos(dFecha1)//aDetCob[Len(aDetCob),1]
			CDJ->CDJ_GPIETU 	:= GrpTmp
			CDJ->CDJ_CIEANT		:= CTOD(' ')
			CDJ->CDJ_TOTEGR		:= 0
			CDJ->CDJ_TOTING		:= nValGPO
		endif
		CDJ->(MsUnlock())
		CDJ->(FkCommit())
		
		
	EndIf
	//****************************************************************************************************************//
	// FIN DE INGRESOS                                                                                                //
	//****************************************************************************************************************//
	If Len(aDetPag) >0
		nValDoc:=0
		nValGPO:=0
		cTipTmp:=""
		lCob:=.F.
		GrpTmp:=""
		cDoctos:=aDetPag[1][5]+aDetPag[1][4]+aDetPag[1][7]+aDetPag[1][8]+aDetPag[1][2]+aDetPag[1][11]
		For i := 1 to Len(aDetPag)// Mostrar
			If aDetPag[i][2] != GrpTmp
				If i <> 1
					If aDetPag[i][5]+aDetPag[i][4]+aDetPag[i][7]+aDetPag[i][8]+aDetPag[i][2]+aDetPag[i][11] != cDoctos
						RecLock("CDK",.T.)
						CDK->CDK_FILIAL		:= xFilial("CDK")
						CDK->CDK_FECHA 		:=  Dtos(dFecha1) // AÑO y MES en cuestion
						CDK->CDK_GPIETU 	:=  GrpTmp
						CDK->CDK_DTCOPG		:=  STOD(aDetPag[i-1][1])
						CDK->CDK_RECPAG		:=  aDetPag[i-1][6]
						//CDK->CDK_SERECP		:=	aDetCob[i-1][11]
						CDK->CDK_DOC			:=	aDetPag[i-1][4]
						CDK->CDK_SERIE		:=	aDetPag[i-1][5]
						CDK->CDK_CLIFOR		:=	aDetPag[i-1][7]
						CDK->CDK_LOJA		:=	aDetPag[i-1][8]
						CDK->CDK_BASE		:=  nValDoc
						CDK->CDK_RP			:=	'P'
						MsUnlock()
						nValDoc:=0//aDetPag[i][3]
						cDoctos:=aDetPag[i][5]+aDetPag[i][4]+aDetPag[i][7]+aDetPag[i][8]+aDetPag[i][2]+aDetPag[i][11]
					EndIf
					if CDJ->((dbSeek(xFilial("CDJ")+SubStr(aDetCob[Len(aDetCob),1],1,6)+GrpTmp)))
						RecLock("CDJ",.F.)
						//CDJ->CDJ_CIEANT := ddatabase
						CDJ->CDJ_TOTEGR := nValGPO
					else
						RecLock("CDJ",.T.)
						CDJ->CDJ_FILIAL		:= xFilial("CDJ")
						CDJ->CDJ_FECHA 		:= DtoS(dFecha1)//aDetCob[Len(aDetCob),1]
						CDJ->CDJ_GPIETU 	:= GrpTmp
						//CDJ->CDJ_CIEANT		:= CTOD(' ')
						CDJ->CDJ_TOTEGR		:= nValGPO
						CDJ->CDJ_TOTING		:= 0
					endif
					CDJ->(MsUnlock())
					CDJ->(FkCommit())
					nValGPO:=0//aDetPag[i][3]
				EndIf
			EndIf
			nValDoc+=aDetPag[i][3]
			nValGPO+=aDetPag[i][3]
			nTotalEgr+=aDetPag[i][3]
			If aDetPag[i][5]+aDetPag[i][4]+aDetPag[i][7]+aDetPag[i][8]+aDetPag[i][2]+aDetPag[i][11] != cDoctos
				If i > 1
					nValDoc-=aDetPag[i][3]
					RecLock("CDK",.T.)
					CDK->CDK_FILIAL		:= xFilial("CDK")
					CDK->CDK_FECHA 		:=  Dtos(dFecha1) // AÑO y MES en cuestion
					CDK->CDK_GPIETU 	:=  GrpTmp
					CDK->CDK_DTCOPG		:=  STOD(aDetPag[i-1][1])
					CDK->CDK_RECPAG		:=  aDetPag[i-1][6]
					//CDK->CDK_SERECP		:=	aDetCob[i-1][11]
					CDK->CDK_DOC			:=	aDetPag[i-1][4]
					CDK->CDK_SERIE		:=	aDetPag[i-1][5]
					CDK->CDK_CLIFOR		:=	aDetPag[i-1][7]
					CDK->CDK_LOJA		:=	aDetPag[i-1][8]
					CDK->CDK_BASE		:=  nValDoc
					CDK->CDK_RP			:=	'P'
					MsUnlock()
					nValDoc:=aDetPag[i][3]
				EndIf
			EndIf
			cDoctos:=aDetPag[i][5]+aDetPag[i][4]+aDetPag[i][7]+aDetPag[i][8]+aDetPag[i][2]+aDetPag[i][11]
			//cIETU:=cIETU+aDetPag[i][2]+","+aDetPag[i][1]+","+aDetPag[i][6]+","+aDetPag[i][5]+","+aDetPag[i][4]+","+aDetPag[i][7]+","+aDetPag[i][8]+","+str(aDetPag[i][3])+" "+cEOL
			GrpTmp:=aDetPag[i][2]
			cTipTmp:=aDetPag[i][9]
		Next i
		If nValDoc <> 0
			RecLock("CDK",.T.)
			CDK->CDK_FILIAL		:= xFilial("CDK")
			CDK->CDK_FECHA 		:=  Dtos(dFecha1) // AÑO y MES en cuestion
			CDK->CDK_GPIETU 	:=  GrpTmp
			CDK->CDK_DTCOPG		:=  STOD(aDetPag[Len(aDetPag)][1])
			CDK->CDK_RECPAG		:=  aDetPag[Len(aDetPag)][6]
			//CDK->CDK_SERECP		:=	aDetCob[i-1][11]
			CDK->CDK_DOC			:=	aDetPag[Len(aDetPag)][4]
			CDK->CDK_SERIE		:=	aDetPag[Len(aDetPag)][5]
			CDK->CDK_CLIFOR		:=	aDetPag[Len(aDetPag)][7]
			CDK->CDK_LOJA		:=	aDetPag[Len(aDetPag)][8]
			CDK->CDK_BASE		:=  nValDoc
			CDK->CDK_RP			:=	'P'
			MsUnlock()
			nValDoc:=0
		EndIf
		if CDJ->((dbSeek(xFilial("CDJ")+SubStr(aDetCob[Len(aDetCob),1],1,6)+GrpTmp)))
			RecLock("CDJ",.F.)
			//CDJ->CDJ_CIEANT := ddatabase
			CDJ->CDJ_TOTEGR := nValGPO
		else
			RecLock("CDJ",.T.)
			CDJ->CDJ_FILIAL		:= xFilial("CDJ")
			CDJ->CDJ_FECHA 		:= Dtos(dFecha1)
			CDJ->CDJ_GPIETU 	:= GrpTmp
			CDJ->CDJ_CIEANT		:= CTOD(' ')
			CDJ->CDJ_TOTEGR		:= nValGPO
			CDJ->CDJ_TOTING		:= 0
		Endif
		CDJ->(MsUnlock())
		CDJ->(FkCommit())
	EndIf
	nValGO:=0
EndIf
Else
	MsgAlert("El Mes "+StrZero(Mv_Par01,2)+" del Año "+StrZero(Mv_Par02,4)+" ya fue cerrado")
EndIf
//oPrn:preview()
//MemoWrite("c:\wa.cvs",cIETU)
Return
//------------------------------------------------------------------------------------------------------------------------------

Static Function UltimoDia(cMes)

Local cUltDia:=space(02)

If     	cMes == 1 ; cUltDia := "31"
elseif 	cMes == 2 ; cUltDia := iif(mod(cAnio,4)==0,"29","28")
elseif 	cMes == 3 ; cUltDia := "31"
elseif 	cMes == 4 ; cUltDia := "30"
elseif 	cMes == 5 ; cUltDia := "31"
elseif 	cMes == 6 ; cUltDia := "30"
elseif 	cMes == 7 ; cUltDia := "31"
elseif 	cMes == 8 ; cUltDia := "31"
elseif 	cMes == 9 ; cUltDia := "30"                            
elseif 	cMes ==10 ; cUltDia := "31"
elseif 	cMes ==11 ; cUltDia := "30"
elseif 	cMes ==12 ; cUltDia := "31"
endif
dUltDia := STOD(strzero(cAnio,4)+strzero(cMes,2)+cUltDia)
Return(dUltDia)

//------------------------------------------------------------------------------------------------------------------------------
Static Function IetuPerg() // PutSx1 inserta las preguntas a la SX1
dbSelectArea("SX1")
dbSetOrder(1)
If (!dbSeek("IETUCL    01"))
	PutSx1("IETUCL"	,"01"	, "¿Mes ?"		,"¿Mes ?"		,"¿Mes ?"		,"mv_ch1"	, "N"	, 2			,0			,0		,"G"	," (MV_PAR01 > 0) .AND. (MV_PAR01 < 13) "	,""	,""			,""		,"MV_PAR01"	,""		,""			,""			,""     ,""		,""			,""			,""		,""			,""			,""		,""			,""			,""		,""			,"")
	PutSx1("IETUCL"	,"02"	, "¿Año ?"		,"¿Año ?"		,"¿Año ?"		,"mv_ch2"	, "N"	, 4			,0			,0		,"G"	," (MV_PAR02 > 2007) "						,""	,""			,""		,"MV_PAR02"	,""		,""			,""			,""     ,""		,""			,""			,""		,""			,""			,""		,""			,""			,""		,""			,"")
  // 	PutSx1("IETUCL"	,"03"	, "¿De Filial?"	,"¿De Filial?"	,"¿De Filial?"	,"mv_ch3"	, "C"	, 2			,0			,0		,"G"	," "										,""	,""			,""		,"MV_PAR02"	,""		,""			,""			,""     ,""		,""			,""			,""		,""			,""			,""		,""			,""			,""		,""			,"")
	//PutSx1("IETUCL"	,"04"	, "¿A Filial?"	,"¿A Filial?"	,"¿A Filial?"	,"mv_ch4"	, "C"	, 2			,0			,0		,"G"	," "										,""	,""			,""		,"MV_PAR02"	,""		,""			,""			,""     ,""		,""			,""			,""		,""			,""			,""		,""			,""			,""		,""			,"")   
   //PutSx1(cGrupo	,cOrdem	,cPergunt		,cPerSpa		,cPerEng		,cVar		,cTipo 	,nTamanho	,nDecimal	,nPresel,cGSC	,cValid								,cF3, cGrpSxg	,cPyme	,cVar01		,cDef01	,cDefSpa1	,cDefEng1	,cCnt01	,cDef02	,cDefSpa2	,cDefEng2	,cDef03	,cDefSpa3	,cDefEng3	,cDef04	,cDefSpa4	,cDefEng4	,cDef05	,cDefSpa5	,cDefEng5,aHelpPor,aHelpEng,aHelpSpa,cHelp)
Endif
Return(NIL)
//-----------------------------------------------------------------


