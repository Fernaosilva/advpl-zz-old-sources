#INCLUDE "PROTHEUS.CH"
#INCLUDE "MATR144.CH"
#INCLUDE "TOPCONN.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MATR144   ºAutor  ³ FSW Argentina      º Data ³  11/02/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Reporte Lista de embarques arribados detalle                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Arimex                                 ºModulo ³ Facturacionº±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MATR144()
Local oReport

oReport := ReportDef()
oReport:PrintDialog()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcion   ³ ReportDef³ Autor ³                       ³ Data ³ 05/11/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrip.  ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef
Local oReport
Local oSection1
Local oCell
Local cAliasTRB	:= GetNextAlias()
Local cTitSec1	:= STR0001
Local oBreak
Private cPerg     := "MTR144"
Private cTit	:= OemToAnsi(STR0001)
Private lArchExcel  := .F.
Private cClient :=''
Private cDestip :=''

AjustaSX1(cPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Creaci¢n del componente de impresion                                    ³
//³                                                                        ³
//³TReport():New                                                           ³
//³ExpC1 : Nombre del Informe                                              ³
//³ExpC2 : Titulo                                                          ³
//³ExpC3 : Pregunta                                                        ³
//³ExpB4 : Bloque de codigo que ser  ejecutado al confirmar la impresion   ³
//³ExpC5 : Descripcion                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oReport:= TReport():New('MATR144',OemToAnsi(STR0001),cPerg, ;
                        {|oReport| ReportPrint(oReport,cAliasTRB)}, cTit)

oReport:SetLandScape()
oReport:SetTotalInLine(.F.)

Pergunte(cPerg,.F.)

oSection1 := TRSection():New(oReport," ",{cAliasTRB})
oSection1:SetHeaderPage() //El titulo de la seccion se imprime al principio

TRCell():New(oSection1,'PROCESO'    ,cAliasTRB,STR0002 , /*Picture */    , TamSx3("DBB_HAWB")[1], /*lPixel */, /*{|| code-block de impressao } */ )
//TRCell():New(oSection1,'ESPACIO'    ,cAliasTRB,' '     , /*Picture */    ,  2, /*lPixel */, /*{|| code-block de impressao } */ )
TRCell():New(oSection1,'INVOICE'    ,cAliasTRB,STR0003 , /*Picture */    , 12, /*lPixel */, /*{|| code-block de impressao } */ )
//TRCell():New(oSection1,'ESPACIO'    ,cAliasTRB,' '     , /*Picture */    ,  2, /*lPixel */, /*{|| code-block de impressao } */ )
TRCell():New(oSection1,'ITEM'       ,cAliasTRB,STR0004 , /*Picture */    ,  4, /*lPixel */, /*{|| code-block de impressao } */ )
//TRCell():New(oSection1,'ESPACIO'    ,cAliasTRB,' '     , /*Picture */    ,  2, /*lPixel */, /*{|| code-block de impressao } */ )
TRCell():New(oSection1,'PRODUCTO'   ,cAliasTRB,STR0005 , /*Picture */    , 15, /*lPixel */, /*{|| code-block de impressao } */ )
//TRCell():New(oSection1,'ESPACIO'    ,cAliasTRB,' '     , /*Picture */    ,  2, /*lPixel */, /*{|| code-block de impressao } */ )
TRCell():New(oSection1,'DESCRIPCION',cAliasTRB,STR0006 , /*Picture */    , 30, /*lPixel */, /*{|| code-block de impressao } */ )
//TRCell():New(oSection1,'ESPACIO'    ,cAliasTRB,' '     , /*Picture */    ,  2, /*lPixel */, /*{|| code-block de impressao } */ )
TRCell():New(oSection1,'UNIDAD'     ,cAliasTRB,STR0007 , /*Picture */    ,  2, /*lPixel */, /*{|| code-block de impressao } */ )
//TRCell():New(oSection1,'ESPACIO'    ,cAliasTRB,' '     , /*Picture */    ,  2, /*lPixel */, /*{|| code-block de impressao } */ )
TRCell():New(oSection1,'CANTIDAD'   ,cAliasTRB,STR0008 ,"@E 999,999"     , 12, /*lPixel */, /*{|| code-block de impressao } */ )
//TRCell():New(oSection1,'ESPACIO'    ,cAliasTRB,' '     , /*Picture */    ,  2, /*lPixel */, /*{|| code-block de impressao } */ )
TRCell():New(oSection1,'PRECIO'     ,cAliasTRB,STR0009 ,"@E 999,999.99"  , 14, /*lPixel */, /*{|| code-block de impressao } */ )
//TRCell():New(oSection1,'ESPACIO'    ,cAliasTRB,' '     , /*Picture */    ,  2, /*lPixel */, /*{|| code-block de impressao } */ )
TRCell():New(oSection1,'TOTAL'      ,cAliasTRB,STR0010 ,"@E 9,999,999.99", 14, /*lPixel */, /*{|| code-block de impressao } */ )

Return( oReport )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcion   ³ ReportDef³ Autor ³                       ³ Data ³ 05/11/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrip.  ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportPrint(oReport,cAliasTRB)

#IFDEF TOP
	Local oSection1  := oReport:Section(1)
	Local oBreak
	Local oBreak1
	Local aArea
	Local cDesEst    := ""
	Local cOrden     := ""
	Local nTotReg    := 0
	Local cCorte     := ""
	Local bPrim      := .T.
	Local xImpu      :={}
	Local nAuxTotBru := 0
	Local nAuxTotal  := 0
	Local cDescri    := ""
	Local nAuxAliq   := 0
	Local nAuxImp    := 0
	Local nTxMoeda   := 0
	Local nVlrUnit   := 0
	Local nVlrTot    := 0
	Local cQuery     := ""
	Local cAntProc   := ""
	Local nTasa      := 0
	
	oReport:SetTitle(oReport:Title() + Iif(MV_PAR09 == 1,' - Pesos',' - Dolar'))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Filtragem do relatorio                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	cQuery := "SELECT A.DBB_HAWB AS PROCESO,A.DBB_DOC AS INVOICE,A.DBB_TXMOED AS TXMOEDA, " + CRLF
	cQuery +=         "A.DBB_MOEDA AS MONEDA,A.DBB_EMISSA AS EMISSA,B.DBC_ITEM AS ITEM,B.DBC_ITDOC AS ITEN,B.DBC_CODPRO AS PRODUCTO, " + CRLF
	cQuery +=         "B.DBC_DESCRI AS DESCRIPCION, B.DBC_UM AS UNIDAD,B.DBC_QUANT AS CANTIDAD, " + CRLF
	cQuery +=         "B.DBC_PRECO AS PRECIO,B.DBC_TOTAL AS TOTAL, A.DBB_TIPONF TIPO " + CRLF
	cQuery += "FROM " + CRLF
	cQuery += "    " + RetSqlName("DBB") + " A, " + RetSqlName("DBC") + " B, " + RetSqlName("DBA") + " C " + CRLF
	cQuery += "WHERE A.DBB_HAWB >= '"+MV_PAR01+"' AND " + CRLF
	cQuery +=       "A.DBB_HAWB <= '"+MV_PAR02+"' AND " + CRLF
	cQuery +=       "C.DBA_DTHAWB>='"+Dtos(MV_PAR03)+"' AND " + CRLF
	cQuery +=       "C.DBA_DTHAWB<='"+Dtos(MV_PAR04)+"' AND "	 + CRLF
	cQuery +=       "(C.DBA_DT_DTA=' ' OR (C.DBA_DT_DTA >= '"+Dtos(MV_PAR05)+"' AND C.DBA_DT_DTA <= '"+Dtos(MV_PAR06)+"' )) AND " + CRLF
	cQuery +=       "(C.DBA_DT_ENC=' ' OR (C.DBA_DT_ENC >= '"+Dtos(MV_PAR07)+"' AND C.DBA_DT_ENC <= '"+Dtos(MV_PAR08)+"' )) AND " + CRLF
	cQuery +=       "A.DBB_HAWB = C.DBA_HAWB AND " + CRLF
	cQuery +=       "A.DBB_HAWB = B.DBC_HAWB AND " + CRLF
	cQuery +=       "A.DBB_ITEM = B.DBC_ITDOC AND " + CRLF
	cQuery +=       "A.D_E_L_E_T_ <> '*' AND " + CRLF
	cQuery +=       "B.D_E_L_E_T_ <> '*' AND " + CRLF
	cQuery +=       "C.D_E_L_E_T_ <> '*' " + CRLF
	cQuery +=       "ORDER BY PROCESO, ITEN, TIPO, ITEM " + CRLF
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), cAliasTRB, .F., .T.)
	
	DbSelectArea(cAliasTRB)
	
	DbGoTop()
	oSection1:Init()
	oSection1:Cell("PROCESO"):SetBlock({|| allTrim((cAliasTRB)->PROCESO)} )
	oSection1:Cell("INVOICE"):SetBlock( {||  allTrim((cAliasTRB)->INVOICE)  }  )
	oSection1:Cell("ITEM"):SetBlock({|| allTrim((cAliasTRB)->ITEM) })
	oSection1:Cell("PRODUCTO"):SetBlock({||  allTrim((cAliasTRB)->PRODUCTO)})
	oSection1:Cell("DESCRIPCION"):SetBlock({|| allTrim((cAliasTRB)->DESCRIPCION) })
	oSection1:Cell("UNIDAD"):SetBlock({|| allTrim((cAliasTRB)->UNIDAD) })
	oSection1:Cell("CANTIDAD"):SetBlock({|| (cAliasTRB)->CANTIDAD })
	
	cAntProc:= allTrim((cAliasTRB)->PROCESO)
	
	SM2->(dbSeek(dDataBase))
	nTasa  := SM2->M2_MOEDA2
	If nTasa == 0
	   nTasa:=1
	EndIf
	
	(cAliasTRB)->(DbGoTop())
	While !oReport:Cancel() .And. !(cAliasTRB)->(Eof())
	
		oReport:IncMeter()
		If oReport:Cancel()
			Exit
		EndIf
	
		While !(cAliasTRB)->(EOF())
	
			If MV_PAR10 == 1     //Del Movimiento
				nTxMoeda := IIF((cAliasTRB)->TXMOEDA > 0,(cAliasTRB)->TXMOEDA,Nil)
			Else
				nTxMoeda := nTasa
			EndIf
	
			Do Case
				Case (MV_PAR09 == 1 .And. (cAliasTRB)->MONEDA == 1) .Or. (MV_PAR09 == 2 .And. (cAliasTRB)->MONEDA == 2)
					nVlrUnit := (cAliasTRB)->PRECIO
					nVlrTot  := (cAliasTRB)->TOTAL
				Case MV_PAR09 == 1 .And. (cAliasTRB)->MONEDA == 2
					nVlrUnit := ((cAliasTRB)->PRECIO * nTxMoeda)
					nVlrTot  := ((cAliasTRB)->TOTAL * nTxMoeda)
				Case MV_PAR09 == 2 .And. (cAliasTRB)->MONEDA == 1
					nTxMoeda := nTasa
					nVlrUnit := ((cAliasTRB)->PRECIO / nTxMoeda)
					nVlrTot  := ((cAliasTRB)->TOTAL / nTxMoeda)
			EndCase
	
			oSection1:Cell("PRECIO"):SetBlock({|| nVlrUnit})
			oSection1:Cell("TOTAL"):SetBlock({|| nVlrTot})
	
			If allTrim((cAliasTRB)->PROCESO)<> cAntProc
				cAntProc:= allTrim((cAliasTRB)->PROCESO)
				oReport:SkipLine()
			EndIf
			oSection1:PrintLine()
			(cAliasTRB)->(dbSkip())
	
		EndDo
	
	EndDo
	
	oSection1:Finish()
	//Cierra tabla temporal
	DbSelectArea(cAliasTRB)
	(cAliasTRB)->(DbCloseArea())

#ELSE
	Aviso(STR0001,STR0011,{STR0012})//"Relatório disponível apenas para ambiente TopConnect."  
#ENDIF   

Return NIL


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcion   ³AjustaSX1 ³ Autor ³                       ³ Data ³ 19/05/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX1(cPerg)
Local aArea := GetArea()
Local nTamPrc	:= TamSX3("DBB_HAWB")[1]
Local aHelpPor :={} 
Local aHelpEng :={} 
Local aHelpSpa :={}

//-------------------------------------------MV_PAR01--------------------------------------------
aHelpPor := {"Número inicial do processo a ser "  ,"considerado na filtragem do cadastro."}
aHelpEng := {"Initial number of the process to be","consider in the filtering of","file." }
aHelpSpa := {"Número inicial del proceso a ser"   ,"considerado en filtro del archivo."}
PutSX1(cPerg,"01","Processo de?","Proceso desde ?","From Process?",;
		"mv_ch1","C",nTamPrc,;
		0,0,"G",;
		"","","",;
		"","mv_par01","",;
		"","","",;
		"","","",;
		"","","",;
		"","","",;
		"","","",;
		aHelpPor,aHelpEng,aHelpSpa)

//-------------------------------------------MV_PAR02--------------------------------------------  
aHelpPor := {"Número final do processo a ser "    ,	"considerado na filtragem do cadastro."}
aHelpEng := {"Number end of the process to be"    ,"consider in the filtering of","file." }
aHelpSpa := {"Número de finales del proceso a ser",	"considerado en filtro del archivo."}
PutSX1(cPerg,"02","Processo Até?","Proceso hasta?","To Process?",;
		"mv_ch2","C",nTamPrc,;
		0,0,"G",;
		"","","",;
		"","mv_par02","",;
		"","","",;
		"","","",;
		"","","",;
		"","","",;
		"","","",;
		aHelpPor,aHelpEng,aHelpSpa)

//-------------------------------------------MV_PAR03--------------------------------------------   
aHelpPor := {"Data de emissao inicial a ser ",	"considerada na filtragem do cadastro."}
aHelpEng := {"Initial issue date to ","consider in the filtering of","file." }
aHelpSpa := {"Fecha de emision inicial a ser ",	"considerado en filtro del archivo."}
PutSX1(cPerg,"03","Data de processo de?","Fecha Proceso desde?","From Date Process?",;
		"mv_ch3","D",8,;
		0,0,"G",;
		"","","",;
		"","mv_par03","",;
		"","","",;
		"","","",;
		"","","",;
		"","","",;
		"","","",;
		aHelpPor,aHelpEng,aHelpSpa)

//-------------------------------------------MV_PAR04-------------------------------------------- 
aHelpPor := {"Data de emissao final a ser ",	"considerada na filtragem do cadastro."}
aHelpEng := {"Date of issue to be final ","consider in the filtering of","file." }
aHelpSpa := {"Fecha de emision final a ser ",	"considerado en filtro del archivo."}
PutSX1(cPerg,"04","Data de processo até?","Fecha Proceso hasta?","To Date Process?",;
		"mv_ch4","D",8,;
		0,0,"G",;
		"","","",;
		"","mv_par04","",;
		"","","",;
		"","","",;
		"","","",;
		"","","",;
		"","","",;
		aHelpPor,aHelpEng,aHelpSpa)   
		
		
//-------------------------------------------MV_PAR05--------------------------------------------   
aHelpPor := {"Data inicial da ",	"declaração aduaneira."}
aHelpEng := {"Start date of ","customs declaration."}
aHelpSpa := {"Fecha de inicio de la",	"declaración en aduana."}
PutSX1(cPerg,"05","Dt Declar. Aduaneira De:","Fecha Decl Aduana Desde","From Decl Aduana?",;
		"mv_ch5","D",8,;
		0,0,"G",;
		"","","",;
		"","mv_par05","",;
		"","","",;
		"","","",;
		"","","",;
		"","","",;
		"","","",;
		aHelpPor,aHelpEng,aHelpSpa)

//-------------------------------------------MV_PAR06-------------------------------------------- 
aHelpPor := {"Data final da ",	"declaração aduaneira."}
aHelpEng := {"End date of ","customs declaration." }
aHelpSpa := {"Fecha de finalización de la",	"declaración en aduana"}
PutSX1(cPerg,"06","Dt Declar. Aduaneira Até","Fecha Decl Aduana Hasta","To Decl Aduana",;
		"mv_ch6","D",8,;
		0,0,"G",;
		"","","",;
		"","mv_par06","",;
		"","","",;
		"","","",;
		"","","",;
		"","","",;
		"","","",;
		aHelpPor,aHelpEng,aHelpSpa)

//-------------------------------------------MV_PAR07--------------------------------------------   
aHelpPor := {"Data inicial de ",	"encerramento do desembaraço."}
aHelpEng := {"Start date of ","closure of self-assurance"}
aHelpSpa := {"Fecha de inicio de la",  "cierre de la aduana."}
PutSX1(cPerg,"07","Data de encerramento de","Fecha Cierre Desde","Closing Date From",;
		"mv_ch7","D",8,;
		0,0,"G",;
		"","","",;
		"","mv_par07","",;
		"","","",;
		"","","",;
		"","","",;
		"","","",;
		"","","",;
		aHelpPor,aHelpEng,aHelpSpa)

//-------------------------------------------MV_PAR08-------------------------------------------- 
aHelpPor := {"Data final do ",	"encerramento do desembaraço."}
aHelpEng := {"Final closure date ","self-assurance"}
aHelpSpa := {"Fecha de cierre de la",  "cierre de la aduana."}
PutSX1(cPerg,"08","Data de encerramento até","Fecha Cierre Hasta","Closing Date To",;
		"mv_ch8","D",8,;
		0,0,"G",;
		"","","",;
		"","mv_par08","",;
		"","","",;
		"","","",;
		"","","",;
		"","","",;
		"","","",;
		aHelpPor,aHelpEng,aHelpSpa)
		
//-------------------------------------------MV_PAR09--------------------------------------------        
aHelpPor := {"Moeda a ser considerada  "," na impressao do relatório."}
aHelpEng := {"Currency to consider   ","in report print." }
aHelpSpa := {"Moneda a ser considerada  ",	"en la impresiondel informe."}
PutSX1(cPerg,"09","Moedas?","Moneda?","Currency?",;
		"mv_ch9","N",1,;
		0,1,"C",;
		"","","",;
		"","mv_par09","1",;
		"1","1","",;
		"2","2","2",;
		"","","",;
		"","","",;
		"","","",;
		aHelpPor,aHelpEng,aHelpSpa)

//-------------------------------------------MV_PAR10-------------------------------------------- 
aHelpPor := {"Taxa de Cambio a ser ",	"considerada no cadastro."}
aHelpEng := {"Exchange rate to be ","consider in the file." }
aHelpSpa := {"Tasa Moneda que se ",	"considerada del archivo."}  
PutSX1(cPerg,"10","Taxa de câmbio?","Tasa Moneda?","Exchange rate?",;
		"mv_ch10","N",1,;
		0,1,"C",;
		"","","",;
		"","mv_par10","Movimento",;
		"Movimiento","Transaction","",;
		"Dia","Dia","Day",;
		"","","",;
		"","","",;
		"","","",;
		aHelpPor,aHelpEng,aHelpSpa)				

RestArea(aArea)

Return
