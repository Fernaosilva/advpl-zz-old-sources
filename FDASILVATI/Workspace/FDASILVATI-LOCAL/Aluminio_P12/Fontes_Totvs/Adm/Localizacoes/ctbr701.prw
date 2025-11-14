#Include "ctbr701.ch"
#Include "protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ CTBR701	³ Autor ³ Marcelo Akama			³ Data ³ 17-09-2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Estado de Cambios en el Patrimonio Neto						³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico														³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Ctbr701()

Private cProg     := "CTBR701"
Private cPerg     := "CTR701"
Private aItems    := {}
Private aSetOfBook:= {}
Private oReport
Private oSection1
Private oSection2

//Crea preguntas si no existen
Ctr701Sx1()

//Verifica si los informes personalizables están disponibles
If TRepInUse()
	If Pergunte(cPerg,.T.)
		oReport:=ReportDef()
		oReport:PrintDialog()
	EndIf
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³ ReportDef³ Autor ³ Marcelo Akama			 ³ Data ³ 17/09/10 ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³															   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ Nenhum													   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Parametros³ Nenhum													   ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ReportDef()

Local cTitulo := STR0001 //"ESTADO DE CAMBIOS EN EL PATRIMONIO NETO"
Local cDescri := STR0002+Chr(10)+Chr(13)+STR0003 //"Este programa imprimira el Estado de Cambios en el Patrimonio Neto"##"Se imprimira de acuerdo con los Param. solicitados por el usuario."
Local bReport := { |oReport|	ReportPrint( oReport ) }

aSetOfBook:= CTBSetOf(mv_par04)

If ValType(mv_par08)=="N" .And. (mv_par08 == 1)
	cTitulo := CTBNomeVis( aSetOfBook[5] )
EndIf

oReport  := TReport():New(cProg, cTitulo, cPerg , bReport, cDescri,.T.,,.F.)
oReport:SetCustomText( {|| CustHeader(oReport, cTitulo, mv_par02, mv_par05) } )
oReport:ParamReadOnly()
oSection1:= TRSection():New(oReport  ,OemToAnsi(""),{"",""})
oSection2:= TRSection():New(oReport  ,OemToAnsi(""),{"",""})
//                         (oParent  ,cTitle,uTable,aOrder,lLoadCells,lLoadOrder,uTotalText,lTotalInLine,lHeaderPage,lHeaderBreak,lPageBreak,lLineBreak,nLeftMargin,lLineStyle,nColSpace,lAutoSize,cCharSeparator,nLinesBefore,nCols,nClrBack,nClrFore,nPercentage)

oSection1:SetPageBreak(.F.)
oSection1:SetLineBreak(.F.)
oSection1:SetHeaderPage(.F.)
oSection1:SetTotalInLine(.F.)
oSection1:SetHeaderSection(.F.)
oSection2:SetHeaderSection(.F.)

Return oReport

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³ ReportPrint³ Autor ³ Marcelo Akama		 ³ Data ³ 17/09/10 ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³															   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ Nenhum													   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Parametros³ Nenhum													   ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ReportPrint(oReport)

Local x			:= 1
Local y			:= 1
Local cAlign
Local oFntReg
Local oFntBld

//mv_par01	"¿Fecha Inicial ?              "
//mv_par02	"¿Fecha Final ?                "
//mv_par03	"¿Orientacion de las cuentas ? "
//mv_par04	"¿Codigo Config Libros ?       "
//mv_par05	"¿Moneda ?                     "

//mv_par06	"¿Saldos igual a cero ?        "

//mv_par07	"¿Tipo de Saldo?               "
//mv_par08	"¿Tit como nombre de la vision?"

If (mv_par08 == 1)
	oReport:SetTitle( CTBNomeVis( aSetOfBook[5] ) )
EndIf  

If Empty(aSetOfBook[5])
	ApMsgAlert(STR0013) 
	Return .F.
Endif


aItems := CriaArray()

oFntReg := TFont():New(oReport:cFontBody,0,(oReport:nFontBody+2)*(-1),,.F.,,,,.F. /*Italic*/,.F. /*Underline*/)
oFntBld := TFont():New(oReport:cFontBody,0,(oReport:nFontBody+2)*(-1),,.T.,,,,.F. /*Italic*/,.F. /*Underline*/)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Crea la sección, el encabezado y el totalizador              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aItems) > 0
	For x:=1 To Len(aItems[1])
		nTam := 0
		cAlign := "LEFT"
		For y := 1 to Len(aItems)
			If ValType(aItems[y][x])=='N'
				cAlign := "RIGHT"
				If nTam < 35
					nTam := 35
				EndIf
			Else
				If nTam < Len(alltrim(aItems[y][x]))
					nTam := Len(alltrim(aItems[y][x]))
				EndIf
			EndIf
		Next y
		TRCell():New(oSection1,aItems[1][x],"",aItems[1][x],,nTam,.F.,,cAlign,.T.,cAlign,,,x>1/*AutoSize*/,CLR_WHITE,CLR_BLACK)
		oSection1:Cell(oSection1:aCell[x]:cName):SetValue(alltrim(aItems[1][x]))
		oSection1:Cell(oSection1:aCell[x]:cName):oFontBody := oFntBld
	Next x
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Elimina la primera línea para no imprimir de nuevo como item ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aDel(aItems,1)
	aSize(aItems,Len(aItems)-1)
EndIf

//          (oParent,cName,cAlias,cTitle,cPicture,nSize,lPixel,bBlock,cAlign,lLineBreak,cHeaderAlign,lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore) CLASS TRCell
TRCell():New(oSection2,"LEFT"    ,"","",,50,.F.,,"CENTER",,"CENTER",,,.T.)
TRCell():New(oSection2,"GERENTE" ,"","",,50,.F.,,"CENTER",,"CENTER")
TRCell():New(oSection2,"MID"     ,"","",,20,.F.,,"CENTER",,"CENTER")
TRCell():New(oSection2,"CONTADOR","","",,50,.F.,,"CENTER",,"CENTER")
TRCell():New(oSection2,"RIGHT"   ,"","",,50,.F.,,"CENTER",,"CENTER",,,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa la impresión                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:SetMeter(Len(aItems))
oSection1:Init()

oSection1:PrintLine()

oReport:ThinLine()

For x:=1 To Len(aItems)
	If oReport:Cancel()
		x:=Len(aItems)
	EndIf

	For y:=1 To Len(aItems[x])
		If ValType(aItems[x][y])='N'
			oSection1:Cell(oSection1:aCell[y]:cName):SetValue( ValorCTB(aItems[x][y],,,14,02,.T.,"@E 999,999,999.99","1",,,,,,mv_par06==1,.F.) )
		Else
			oSection1:Cell(oSection1:aCell[y]:cName):SetValue(alltrim(aItems[x][y]))
		EndIf
		If x = Len(aItems) .Or. (mv_par03==2 .And. x = 1 .And. y = 1)
			oSection1:Cell(oSection1:aCell[y]:cName):oFontBody := oFntBld
		Else
			oSection1:Cell(oSection1:aCell[y]:cName):oFontBody := oFntReg
		EndIf
	Next y
	oSection1:PrintLine()
	If x=Len(aItems)-1
		oReport:ThinLine()
	EndIf
	oReport:IncMeter()
Next x     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprimir mensaje si no hay registros para imprimir           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aItems) == 0
	oReport:PrintText(STR0004)//"No hay datos por mostrarse"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza la sección de impresión                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1:Finish()

oSection2:Cell("GERENTE"):SetValue(STR0011) // "GERENTE"
oSection2:Cell("GERENTE"):SetBorder("TOP")
oSection2:Cell("CONTADOR"):SetValue(STR0012) // "CONTADOR"
oSection2:Cell("CONTADOR"):SetBorder("TOP")
oReport:SkipLine(5)
oSection2:Init()
oSection2:PrintLine()
oSection2:Finish()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³DataExtens³ Autor ³ Marcelo Akama         ³ Data ³ 21/09/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Devuelve la fecha larga									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function DataExtens(dData)
#ifdef SPANISH
			Local aMeses := {"Enero"  , "Febrero"  , "Marzo", "Abril", "May", "Junio" , "Julio", "Agosto", "Septiembre", "Octubre", "Noviembre", "Diciembre"}
#else
        #ifdef ENGLISH
			Local aMeses := {"January", "February" , "March", "April", "May" , "June" , "July" , "August", "September" , "October", "November" , "December" }
        #else
			Local aMeses := {"Janeiro", "Fevereiro", "Marco", "Abril", "Maio", "Junho", "Julho", "Agosto", "Setembro"  , "Outubro", "Novembro" , "Dezembro" }
        #endif
#endif
Local cDia	:= Strzero(Day(dData),2)
Local nMes	:= Month(dData)
Local cAno	:= Alltrim(Str(Year(dData)))
#ifdef SPANISH
			Local cRet := "Saldo al "+cDia+" de "+aMeses[nMes]+" del "+cAno
#else
        #ifdef ENGLISH
			Local cRet := "Balance at "+aMeses[nMes]+" "+cDia+", "+cAno
        #else
			Local cRet := "Saldo em "+cDia+" de "+aMeses[nMes]+" de "+cAno
        #endif
#endif

Return cRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³ CriaArray³ Autor ³ Marcelo Akama			 ³ Data ³ 20/09/10 ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³															   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ Nenhum                                                      ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Parametros³ Nenhum                                                      ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function CriaArray()        
Local aArea		:= GetArea()
Local aAreaCTS	:= CTS->(GetArea())
Local cQry		:= ''
Local cAlias
Local nX
Local nY
Local nI
Local aCab
Local aRet
Local cTrim := 'LTRIM'
Local cIsNull := 'COALESCE'

If Alltrim(Upper(TcGetDB()))=='INFORMIX'
	cTrim := 'TRIM"
EndIf

If Alltrim(Upper(TcGetDB()))=='ORACLE'
	cTrim := 'NVL'
EndIf

aCab := {}
dbSelectArea("CTS")
CTS->(DbSetOrder(1))
If CTS->(DbSeek(xFilial("CTS")+aSetOfBook[5]))
	Do While !CTS->(Eof())
		If CTS->CTS_CLASSE=='2' .And. AScan(aCab, {|x| x[1] == CTS->CTS_CONTAG}) == 0
			AADD(aCab, {CTS->CTS_CONTAG, CTS->CTS_DESCCG})
		EndIf
		CTS->(DbSkip())
	Enddo
EndIf

cQry += "select CTS_CONTAG, CT2_LP, sum(VALOR) VALOR "+CRLF
cQry += "from ( "+CRLF
cQry += "	select CTS.CTS_CONTAG, CT2.CT2_LP, CT2.CT2_VALOR*-1 VALOR "+CRLF
cQry += "	from "+RetSqlName('CTS')+" CTS "+CRLF
cQry += "	inner join "+RetSqlName('CT2')+" CT2 "+CRLF
cQry += "	on CT2.D_E_L_E_T_ = '' "+CRLF
cQry += "	and CT2.CT2_FILIAL = '"+xFilial('CT2')+"' "+CRLF
cQry += "	and CT2.CT2_DATA between '"+DTOS(mv_par01)+"' and '"+DTOS(mv_par02)+"' "+CRLF
cQry += "	and CT2.CT2_MOEDLC = '"+mv_par05+"' "+CRLF
cQry += "	and CT2.CT2_TPSALD = '"+mv_par07+"' "+CRLF
cQry += "	and ltrim(CT2.CT2_LP)<>'' "+CRLF
cQry += "	and CT2.CT2_DC in ('1','3') "+CRLF
cQry += "	and ( CT2.CT2_DEBITO between CTS.CTS_CT1INI and CTS.CTS_CT1FIM or "+cTrim+"(CTS.CTS_CT1FIM) = '' ) "+CRLF
cQry += "	and ( CT2.CT2_CCD    between CTS.CTS_CTTINI and CTS.CTS_CTTFIM or "+cTrim+"(CTS.CTS_CTTFIM) = '' ) "+CRLF
cQry += "	and ( CT2.CT2_ITEMD  between CTS.CTS_CTDINI and CTS.CTS_CTDFIM or "+cTrim+"(CTS.CTS_CTDFIM) = '' ) "+CRLF
cQry += "	and ( CT2.CT2_CLVLDB between CTS.CTS_CTHINI and CTS.CTS_CTHFIM or "+cTrim+"(CTS.CTS_CTHFIM) = '' ) "+CRLF
cQry += "	where CTS.D_E_L_E_T_ = '' "+CRLF
cQry += "	and CTS.CTS_FILIAL = '"+xFilial('CTS')+"' "+CRLF
cQry += "	and CTS.CTS_CODPLA = '"+aSetOfBook[5]+"' "+CRLF
cQry += "	and CTS.CTS_CLASSE='2' "+CRLF
cQry += "	"+CRLF
cQry += "	union all "+CRLF
cQry += "	"+CRLF
cQry += "	select CTS.CTS_CONTAG, CT2.CT2_LP, CT2.CT2_VALOR VALOR "+CRLF
cQry += "	from "+RetSqlName('CTS')+" CTS "+CRLF
cQry += "	inner join "+RetSqlName('CT2')+" CT2 "+CRLF
cQry += "	on CT2.D_E_L_E_T_ = '' "+CRLF
cQry += "	and CT2.CT2_FILIAL = '"+xFilial('CT2')+"' "+CRLF
cQry += "	and CT2.CT2_DATA between '"+DTOS(mv_par01)+"' and '"+DTOS(mv_par02)+"' "+CRLF
cQry += "	and CT2.CT2_MOEDLC = '"+mv_par05+"' "+CRLF
cQry += "	and CT2.CT2_TPSALD = '"+mv_par07+"' "+CRLF
cQry += "	and ltrim(CT2.CT2_LP)<>'' "+CRLF
cQry += "	and CT2.CT2_DC in ('2','3') "+CRLF
cQry += "	and ( CT2.CT2_CREDIT between CTS.CTS_CT1INI and CTS.CTS_CT1FIM or "+cTrim+"(CTS.CTS_CT1FIM) = '' ) "+CRLF
cQry += "	and ( CT2.CT2_CCC    between CTS.CTS_CTTINI and CTS.CTS_CTTFIM or "+cTrim+"(CTS.CTS_CTTFIM) = '' ) "+CRLF
cQry += "	and ( CT2.CT2_ITEMC  between CTS.CTS_CTDINI and CTS.CTS_CTDFIM or "+cTrim+"(CTS.CTS_CTDFIM) = '' ) "+CRLF
cQry += "	and ( CT2.CT2_CLVLCR between CTS.CTS_CTHINI and CTS.CTS_CTHFIM or "+cTrim+"(CTS.CTS_CTHFIM) = '' ) "+CRLF
cQry += "	where CTS.D_E_L_E_T_ = '' "+CRLF
cQry += "	and CTS.CTS_FILIAL = '"+xFilial('CTS')+"' "+CRLF
cQry += "	and CTS.CTS_CODPLA = '"+aSetOfBook[5]+"' "+CRLF
cQry += "	and CTS.CTS_CLASSE='2' "+CRLF
cQry += "	"+CRLF
cQry += "	union all "+CRLF
cQry += "	"+CRLF
cQry += "	select CTS.CTS_CONTAG, '' CT2_LP, "+cIsNull+"(CT2.CT2_VALOR,0)*-1 VALOR "+CRLF
cQry += "	from "+RetSqlName('CTS')+" CTS "+CRLF
cQry += "	left outer join "+RetSqlName('CT2')+" CT2 "+CRLF
cQry += "	on CT2.D_E_L_E_T_ = '' "+CRLF
cQry += "	and CT2.CT2_FILIAL = '"+xFilial('CT2')+"' "+CRLF
cQry += "	and CT2.CT2_DATA < '"+DTOS(mv_par01)+"' "+CRLF
cQry += "	and CT2.CT2_MOEDLC = '"+mv_par05+"' "+CRLF
cQry += "	and CT2.CT2_TPSALD = '"+mv_par07+"' "+CRLF
cQry += "	and ltrim(CT2.CT2_LP)<>'' "+CRLF
cQry += "	and CT2.CT2_DC in ('1','3') "+CRLF
cQry += "	and ( CT2.CT2_DEBITO between CTS.CTS_CT1INI and CTS.CTS_CT1FIM or "+cTrim+"(CTS.CTS_CT1FIM) = '' ) "+CRLF
cQry += "	and ( CT2.CT2_CCD    between CTS.CTS_CTTINI and CTS.CTS_CTTFIM or "+cTrim+"(CTS.CTS_CTTFIM) = '' ) "+CRLF
cQry += "	and ( CT2.CT2_ITEMD  between CTS.CTS_CTDINI and CTS.CTS_CTDFIM or "+cTrim+"(CTS.CTS_CTDFIM) = '' ) "+CRLF
cQry += "	and ( CT2.CT2_CLVLDB between CTS.CTS_CTHINI and CTS.CTS_CTHFIM or "+cTrim+"(CTS.CTS_CTHFIM) = '' ) "+CRLF
cQry += "	where CTS.D_E_L_E_T_ = '' "+CRLF
cQry += "	and CTS.CTS_FILIAL = '"+xFilial('CTS')+"' "+CRLF
cQry += "	and CTS.CTS_CODPLA = '"+aSetOfBook[5]+"' "+CRLF
cQry += "	and CTS.CTS_CLASSE='2' "+CRLF
cQry += "	"+CRLF
cQry += "	union all "+CRLF
cQry += "	"+CRLF
cQry += "	select CTS.CTS_CONTAG, '' CT2_LP, "+cIsNull+"(CT2.CT2_VALOR,0) VALOR "+CRLF
cQry += "	from "+RetSqlName('CTS')+" CTS "+CRLF
cQry += "	left outer join "+RetSqlName('CT2')+" CT2 "+CRLF
cQry += "	on CT2.D_E_L_E_T_ = '' "+CRLF
cQry += "	and CT2.CT2_FILIAL = '"+xFilial('CT2')+"' "+CRLF
cQry += "	and CT2.CT2_DATA < '"+DTOS(mv_par01)+"' "+CRLF
cQry += "	and CT2.CT2_MOEDLC = '"+mv_par05+"' "+CRLF
cQry += "	and CT2.CT2_TPSALD = '"+mv_par07+"' "+CRLF
cQry += "	and ltrim(CT2.CT2_LP)<>'' "+CRLF
cQry += "	and CT2.CT2_DC in ('2','3') "+CRLF
cQry += "	and ( CT2.CT2_CREDIT between CTS.CTS_CT1INI and CTS.CTS_CT1FIM or "+cTrim+"(CTS.CTS_CT1FIM) = '' ) "+CRLF
cQry += "	and ( CT2.CT2_CCC    between CTS.CTS_CTTINI and CTS.CTS_CTTFIM or "+cTrim+"(CTS.CTS_CTTFIM) = '' ) "+CRLF
cQry += "	and ( CT2.CT2_ITEMC  between CTS.CTS_CTDINI and CTS.CTS_CTDFIM or "+cTrim+"(CTS.CTS_CTDFIM) = '' ) "+CRLF
cQry += "	and ( CT2.CT2_CLVLCR between CTS.CTS_CTHINI and CTS.CTS_CTHFIM or "+cTrim+"(CTS.CTS_CTHFIM) = '' ) "+CRLF
cQry += "	where CTS.D_E_L_E_T_ = '' "+CRLF
cQry += "	and CTS.CTS_FILIAL = '"+xFilial('CTS')+"' "+CRLF
cQry += "	and CTS.CTS_CODPLA = '"+aSetOfBook[5]+"' "+CRLF
cQry += "	and CTS.CTS_CLASSE='2' "+CRLF
cQry += ") a "+CRLF
cQry += "group by CT2_LP, CTS_CONTAG "+CRLF
cQry += "order by CT2_LP, CTS_CONTAG "+CRLF

cQry := ChangeQuery(cQry)
cAlias := GetNextAlias()
MsAguarde({|| dbUseArea(.T., "TOPCONN", TCGenQry(,,cQry), cAlias, .F., .T.)},STR0005,STR0006) // "Ejecutando consulta"###"Seleccionando asientos..."
DbSelectArea(cAlias)
aRet := {}
If !(cAlias)->(Eof())
	Do While !(cAlias)->(Eof())
		nY := AScan(aRet, {|x| x[1] == (cAlias)->CT2_LP})
		If nY == 0
			AADD(aRet, Array( len(aCab) + 2 ))
			nY := Len(aRet)
			aRet[nY][1] := (cAlias)->CT2_LP
			For nX := 2 to Len(aRet[nY])
				aRet[nY][nX] := 0
			Next
		EndIf
		nX := AScan(aCab, {|x| x[1] == (cAlias)->CTS_CONTAG})
		If nX > 0
			aRet[nY][nX+1] += (cAlias)->VALOR
			aRet[nY][len(aRet[nY])] += (cAlias)->VALOR
		EndIf
		(cAlias)->(DbSkip())
	Enddo
	(cAlias)->(dbCloseArea())
	
	dbSelectArea("CT5")
	CT5->(DbSetOrder(1))
	aRet[1][1] := DataExtens(mv_par01-1)
	For nY:=2 to Len(aRet)
		If CT5->(DbSeek(xFilial("CT5")+aRet[nY][1]))
			aRet[nY][1] := CT5->CT5_DESC
		EndIf
	Next
	
	// Adiciona línea de Total
	AADD(aRet, Array( len(aCab) + 2 ))
	nY := Len(aRet)
	aRet[nY][1] := DataExtens(mv_par02)
	For nX := 2 to Len(aRet[nY])
		aRet[nY][nX] := 0
		For nI := 1 to nY-1
			aRet[nY][nX] += aRet[nI][nX]
		Next
	Next
	
	// Adiciona encabezado
	AADD(aRet, nil)
	AINS(aRet, 1)
	aRet[1] := Array( len(aCab) + 2 )
	For nX := 1 to Len(aCab)
		aRet[1][nX+1] := aCab[nX][2]
	Next
	aRet[1][1] := STR0007 // "Cuenta"
	aRet[1][len(aRet[1])] := STR0008 // "Total"
	
	If mv_par03==1
		aRet := PivotTable(aRet)
	EndIf
Else
	If Len(aCab) == 0
	ApMsgAlert(STR0014) 
	EndIf
EndIf

RestArea(aAreaCTS)
RestArea(aArea)

Return(aRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³ CustHeader³ Autor ³ Marcelo Akama		 ³ Data ³ 22/09/10 ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³															   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ Nenhum                                                      ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Parametros³ Nenhum                                                      ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CustHeader(oReport, cTitulo, dData, cMoeda)
Local cNmEmp   
Local cChar		:= chr(160)  // carácter falso para la alineación del encabezado
Local cTitMoeda := Alltrim(GETMV("MV_MOEDAP"+Alltrim(Str(val(cMoeda)))))

DEFAULT dData    := cTod('  /  /  ')

If SM0->(Eof())                                
	SM0->( MsSeek( cEmpAnt + cFilAnt , .T. ))
Endif

cNmEmp	:= AllTrim( SM0->M0_NOMECOM )

RptFolha := GetNewPar( "MV_CTBPAG" , RptFolha )

aCabec := {	"__LOGOEMP__" + "         " + cChar + "         " + cNmEmp + "         " + cChar + "         " + RptFolha+ TRANSFORM(oReport:Page(),'999999'),; 
			"SIGA /" + cProg + "/v." + cVersao + "         " + cChar + AllTrim(cTitulo) + "         " + cChar + RptDtRef + " " + DTOC(dDataBase),;
			RptHora + " " + time() + cChar + "         " + STR0009 + " " + DTOC(dData) + "         " + cChar + RptEmiss + " " + Dtoc(date()),;
			cChar + "         " + "(" + STR0010 + " " + cTitMoeda + ")" + "         " + cChar }

Return aCabec


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³ Ctr701Sx1³ Autor ³ Marcelo Akama			 ³ Data ³ 17/09/10 ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³                                                             ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ Nenhum                                                      ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Parametros³ Nenhum                                                      ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Ctr701Sx1()

Local aPergs 		:= {}    

//           "X1_PERGUNT"                    ,"X1_PERSPA"                     ,"X1_PERENG"                     ,VARIAVL ,TPO,TM,DC,PS,GSC,"X1_VALID"                         ,"X1_VAR01","X1_DEF01"       ,"X1_DEFSPA1"     ,"X1_DEFENG1"     ,CN,VR,"X1_DEF02"       ,"X1_DEFSPA2"     ,"X1_DEFENG2"     ,"X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3", "X1_GRPSXG", "X1_PYME","X1_HELP", "X1_PICTURE"
Aadd(aPergs,{"Data Inicial ?                ","¿Fecha Inicial ?              ","Initial Date ?                ","mv_ch1","D",08,00,00,"G","NaoVazio()"                       ,"mv_par01","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","",""               ,"","S","","",{},{},{}})
Aadd(aPergs,{"Data Final ?                  ","¿Fecha Final ?                ","Final Date ?                  ","mv_ch2","D",08,00,00,"G","NaoVazio()"                       ,"mv_par02","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","",""               ,"","S","","",{},{},{}})
Aadd(aPergs,{"Orientação das contas ?       ","¿Orientacion de las cuentas ? ","Accounts orientation ?        ","mv_ch3","N",01,00,00,"C","NaoVazio()"                       ,"mv_par03","Em Linha       ","En Fila        ","Em Linha       ","","","Em Coluna      ","Em Columna     ","Columns        ","","","","","","","","","","","","","","","","",""               ,"","S","","",{},{},{}})
Aadd(aPergs,{"Cod. Config. Livros ?         ","¿Codigo Config Libros ?       ","T.Recs.Conf.Code ?            ","mv_ch4","C",03,00,00,"G",'NaoVazio() .And. ExistCpo("CTN")' ,"mv_par04","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","","CTN"            ,"","S","","",{},{},{}})
Aadd(aPergs,{"Moeda ?                       ","¿Moneda ?                     ","Currency ?                    ","mv_ch5","C",02,00,00,"G",'NaoVazio() .And. ExistCpo("CTO")' ,"mv_par05","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","","CTO"            ,"","S","","",{},{},{}})
Aadd(aPergs,{"Saldos Zerados ?              ","¿Saldos igual a cero ?        ","Zeroed balances ?             ","mv_ch6","N",01,00,00,"C",""                                 ,"mv_par06","Sim            ","Si             ","Yes            ","","","Nao            ","No             ","No             ","","","","","","","","","","","","","","","","",""               ,"","S","","",{},{},{}})
Aadd(aPergs,{"Tipo de Saldo ?               ","¿Tipo de Saldo ?              ","Balance type ?                ","mv_ch7","C",01,00,00,"G","NaoVazio()"                       ,"mv_par07","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","","SLD"            ,"","S","","",{},{},{}})
Aadd(aPergs,{"Titulo como nome da visao ?   ","¿Tit como nombre de la vision?","Title as vision name ?        ","mv_ch8","N",01,00,02,"C",""                                 ,"mv_par08","Sim            ","Si             ","Yes            ","","","Nao            ","No             ","No             ","","","","","","","","","","","","","","","","",""               ,"","N","","",{},{},{}})

AjustaSx1(cPerg,aPergs)

aHelpPor := {"Informe a data inicial."}
aHelpSpa := {"Informe la fecha inicial."}
aHelpEng := {"Enter initial date."}
PutHelp("P."+cPerg+"01.", aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Informe a data final."}
aHelpSpa := {"Informe la fecha final."}
aHelpEng := {"Enter final date."}
PutHelp("P."+cPerg+"02.", aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Informe se as contas serão impressas", "em linhas ou em colunas."}
aHelpSpa := {"Indique si las cuentas se imprimirá", "en filas o columnas."}
aHelpEng := {"Indicate whether the accounts will", "be printed in rows or columns."}
PutHelp("P."+cPerg+"03.", aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Informar a configuração do livro que", "define a forma como o relatório será", "emitido."}
aHelpSpa := {"Informe la configuracion del libro", "que define la forma como se emitira", "el informe."}
aHelpEng := {"Indicate book configuration that", "defines the way the report", "will be issued."}
PutHelp("P."+cPerg+"04.", aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Informar a moeda em que será emitido", "o relatório."}
aHelpSpa := {"Informe la moneda en que se emitira", "el informe."}
aHelpEng := {"Indicate currency in which the report", "will be issued."}
PutHelp("P."+cPerg+"05.", aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Informar se considera saldos zerados."}
aHelpSpa := {"Informe si se considerara saldos", "con valor cero."}
aHelpEng := {"Indicate whether it considers", "zeroed balances."}
PutHelp("P."+cPerg+"06.", aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Informar o tipo de saldo que deve ser", "considerado na impressão do relatório."}
aHelpSpa := {"Informe el tipo de saldo que debe", "considerarse en la impresion del informe."}
aHelpEng := {"Indicate balance type that must be", "considered in report print."}
PutHelp("P."+cPerg+"07.", aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Informe se deseja utilizar no titulo do", "relatorio o nome da visao."}
aHelpSpa := {"Informe si desea utilizar el nombre de", "la visión en el titulo del informe."}
aHelpEng := {"Inform if you wish to use the view", "name in the report title."}
PutHelp("P."+cPerg+"08.", aHelpPor,aHelpEng,aHelpSpa,.T.)

Return
