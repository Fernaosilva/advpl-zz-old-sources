#INCLUDE "Fina097.ch"
#Include "fivewin.ch"
#Include "COLORS.CH"


Function FINA097()
Local nA := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaración de variables utilizadas en el programa a través de la función    ³
//³ SetPrvt, va a crear sólo las variables definidas por el usuario,    ³
//³ identificando las variables públicas del sistema utilizadas en el código ³
//³ Incluido por el asistente de conversión del AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetPrvt("ACAMPOS,AGETSD,LFILCANC,LDIGITA,LAGLUTINA,LGERALANC,CARQTRAB")
SetPrvt("CINDORDPAG,CINDARQTMP,ACPOS,CCADASTRO,APOS,AROTINA")
SetPrvt("LINVERTE,CMARCATR,NTCH,NTR,CRCBOANT,CFORANT")
SetPrvt("CLOJAANT,_SALIAS,CPERG,AREGS,NA,NB,NC")

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FINA097  ³ Autor ³ BRUNO SOBIESKI        ³ Data ³ 12.05.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cancelacion de Pre-Recibo                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Private aTxMoedas	:=	{},nMVMCUSTO	:=	Val(GetMv("MV_MCUSTO"))
Private ABAIXAS,cParcCHQ,cParcTF,CNUMCHQINT,CULTCHQTER
Private ATOTRECEB,NATRASO,LVENC,cArqTrab
Private CCLIENTE,CLOJA,CNOMECLI,NTOTRECEB
Private CNATUREZA,AHEADER,ACOLS, CPERG
Private ATOTSELEC,CNUMPA,CRECIBO, aColReceb, aHeadRec,LMANUAL,lAuto,lSugeri
Private lCheka  := .T.
Private lGravou := .F.
PRIVATE cAliasSE1 := "SE1"
PRIVATE cAliasSEL := "SEL"
PRIVATE lPreRecibo := .T.

If  cPaisLoc=="CHI"
	cCondIf1 := "CH |TF |EF |LT |CHF|LTB|LTC"
	cCondIf2 := "CH |TF |LT |CHF|LTB|LTC|CHD"
	cCondIf3 := "CH |LTB|LTC|TF |CHD"
	cCondIf4 := "TB "
	cCondIf5 := "RA "
	cCondIf6 := "EFE|ODP"
	cCondIf7 := "CH |CHD|CHF"
	cCondIf8 := "TF "
	cCondIf9 := "ODP"
	cCondIf10 := ""
Else
	cCondIf1 :="CH|TF|EF|LT"
	cCondIf2 := "CH|TF|LT"
	cCondIf3 := "CH|LT|TF"
	cCondIf4 := "TB"
	cCondIf5 := "RA"
	cCondIf6 := "EF"
	cCondIf7 := "CH"
	cCondIf8 := "TF"
	cCondIf10 := "RI |RB |RG"
EndIf

MV_CRNEG :=	GetNewPar("MV_CRNEG","NCC,NDE")

nMoedaF12 := 0
lGenera := .F.
aBaixas	:= {}
cParcChq := "0"
cParcTF := "0"
cNumChqInt := ""
cUltChqTer := ""

aHeader  := {}
aCols    := {}
aGetSD   := {}
DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("SEL")
nUsado := 0
Do While !EOF() .And. X3_ARQUIVO == "SEL"
	If x3uso(x3_usado) .And. cNivel >= X3_NIVEL.And.SubStr(X3_CAMPO,4,6)#"FILIAL".And.ALLTRIM(X3_CAMPO)#"EL_RECIBO"
		nUsado := nUsado + 1
		If ( Alltrim(X3_CAMPO)=="EL_VALOR")
			AADD(aHeader,{ TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE,;
			X3_TAMANHO, X3_DECIMAL, "Fa087Cpos(1)",;
			X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT } )
		ElseIf ( Alltrim(X3_CAMPO)=="EL_NUMERO")
			AADD(aHeader,{ TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE,;
			X3_TAMANHO, X3_DECIMAL, "Fa087Cpos(2)",;
			X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT } )
		ElseIf ( Alltrim(X3_CAMPO)=="EL_MOEDA")
			AADD(aHeader,{ TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE,;
			X3_TAMANHO, X3_DECIMAL,"Fa087Moed()",;
			X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT } )
		ElseIf ( Alltrim(X3_CAMPO)=="EL_TIPODOC")
			AADD(aHeader,{ TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE,;
			X3_TAMANHO, X3_DECIMAL,X3_VALID,;
			X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT } )
		Else
			AADD(aHeader,{ TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE,;
			X3_TAMANHO, X3_DECIMAL, X3_VALID,;
			X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT } )
		EndIf
		Aadd(aGetSD,X3_CAMPO)
	EndIf
	DbSkip()
EndDo
aCOLS := Array(1,nUsado+1)
For nA:=1 to Len(aCols[1])-1
	If AllTrim(aHeader[nA][2]) == "EL_NATUREZ"
		aCols[1][nA]   := cNatureza
	Else
		aCols[1][nA]   := CRIAVAR(alltrim(aHeader[nA][2]))
	Endif
Next

aCols[1][Len(aCols[1])]:=.F.

dbSelectArea( "SEL" )

aColRECEB   := {}
aHeadRec    := aClone(aHeader)
For nA:=1 To Len(aCols)
	If !( aCols[nA][Len(aHeader)+1] )
		AAdd(aColReceb,aCols[nA])
	Endif
Next
lSugeri  := .F.
lAuto    := .F.
lManual  := .F.

aRecnoSEL := {}

cPerg := "FIN097"

If !Pergunte(cPerg,.T.)
	Return
Endif

aCampos:={}
lFilCanc := If( Mv_Par01==1,.T.,.F.)

Private  lDigita  := If( mv_par06==1,.T.,.F.)
Private  lAglutina:= If( mv_par07==1,.T.,.F.)
Private  lGeraLanc:= If( mv_par08==1,.T.,.F.)

AADD(aCampos,{ "MARK"     , "C", 2, 0 })
AADD(aCampos,{ "NUMERO"   , "C", 6, 0 })
AADD(aCampos,{ "CLIENTE"  , "C", 6, 0 })
AADD(aCampos,{ "SUCURSAL" , "C", 2, 0 })
AADD(aCampos,{ "TOTALBRUT", "N",17, 2 })
AADD(aCampos,{ "TOTALRET" , "N",17, 2 })
AADD(aCampos,{ "TOTALRAS" , "N",17, 2 })
AADD(aCampos,{ "TOTALNETO", "N",17, 2 })
AADD(aCampos,{ "EMISION"  , "D", 8, 0 })
AADD(aCampos,{ "CANCELADA", "C", 1, 0 })

cArqTrab  := CriaTrab(aCampos,.T.)
cIndOrdPag:= CriaTrab(Nil,.F.)

cIndArqTmp:=CriaTrab(Nil,.F.)

If Select("TRC") <> 0
	dbSelectArea("TRC")
	dbCloseArea()
EndIf	
dbUseArea(.T.,, cArqTrab,"TRC",.F.,.F.)

Processa({|| Fa097GeraTRA()})

Retindex("SEL")
If FClose(cIndArqTmp+OrdBagExt())
	Ferase(cIndArqTmp+OrdBagExt())
End

IndRegua("TRC",cIndOrdPag,"NUMERO",,,OemToAnsi(STR0001)) //"Selecionando Registros..."

aCpos:={}
AADD(aCpos,{ "MARK"     , "","" })
AADD(aCpos,{ "NUMERO"   , "", OemToAnsi(STR0002)      ,"@!" }) //"Recibo"
AADD(aCpos,{ "CLIENTE"  , "", OemToAnsi(STR0003)     ,"@!" }) //"Cliente"
AADD(aCpos,{ "SUCURSAL" , "", OemToAnsi(STR0004)        ,"@!" }) //"Suc."
AADD(aCpos,{ "TOTALBRUT", "", OemToAnsi(STR0005) ,"@E 99,999,999.99"}) //"Total Bruto"
AADD(aCpos,{ "TOTALRET" , "", OemToAnsi(STR0006) ,"@E 99,999,999.99"}) //"Retenciones"
AADD(aCpos,{ "TOTALNETO", "", OemToAnsi(STR0007)  ,"@E 99,999,999.99"}) //"Total Neto"
AADD(aCpos,{ "EMISION"  , "", OemToAnsi(STR0008)     ,"99/99/99"}) //"Emitida"

cCadastro := OemToAnsi(STR0009) //"Pre Recibo"
aPos:= {  8,  4, 11, 74 }

Private aRotina := MenuDef()

cCondif1:="CH|TF|EF|LT"
cCondif2:="CH|LT|TF"
cCondif3:="CH|LT|TF"
cCondif4:="TB"
cCondif5:="RA"
cCondif6:="EF"
cCondif7:="CH"
cCondif8:="TF"
NC := MoedFin()
AADD	(aTxMoedas,{"",1,PesqPict("SM2","M2_MOEDA1")})
For nA	:=	2	To nC
	cMoedaTx	:=	Str(nA,IIf(nA <= 9,1,2))
	If !Empty(GetMv("MV_MOEDA"+cMoedaTx))
		Aadd(aTxMoedas,{GetMv("MV_MOEDA"+cMoedaTx),RecMoeda(dDataBase,nA),PesqPict("SM2","M2_MOEDA"+cMoedaTx) })
	Else
		Exit
	Endif
Next

lInverte:=.F.
cMarcaTR := GetMark()
MarkBrow("TRC","MARK","CANCELADA",aCpos,,cMarcaTR)

TRC->(dbCloseArea())
FClose(cIndOrdPag+OrdBagExt())
FClose(cArqTrab+OrdBagExt())

Ferase(cIndOrdPag+OrdBagExt())
Ferase(cArqTrab+OrdBagExt())
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Fa097GeraTRA ³ Autor ³ Bruno Sobieski        ³ Data ³ 12/07/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Genera el archivo de trabajo.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ PAG0018                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Fa097GeraTRA()
#IFDEF TOP
	Local cQuery:=""
	Local cReciboDe  := mv_par04
	Local cReciboAte := mv_par05
	Local cFilDe 	:= mv_par02
	Local cFilAte 	:= mv_par03
	Local aStru := {}
	Local aStruSEL := {}
	Local nDecs:=0
	Local nI := 0
	Local nJ := 0
#ENDIF

dbSelectArea("SEL")
dbSetOrder(1)
dbGoTop()

cAliasSE1 := "SE1"
cAliasSEL := "SEL"

#IFDEF TOP
	If TcSrvType() != "AS/400"
		
		If Select("SELTMP") <> 0
			dbSelectArea("SELTMP")
			dbCloseArea()
		EndIf
		
		aStruSEL := SEL->(dbStruct())
		cQuery :="SELECT "
		For nj:=1 To Len(aStruSEL)
			If (aStruSEL[nj][1] $ "EL_RECIBO|EL_CLIENTE|EL_LOJA|EL_DTDIGIT|EL_CANCEL|EL_VLMOED1|EL_TIPODOC|EL_FILIAL|EL_STATUS|EL_PREFIXO|EL_NUMERO|EL_PARCELA|EL_TIPO|EL_MOEDA")
				Aadd(aStru, {aStruSEL[nj][1], aStruSEL[nj][2], aStruSEL[nj][3], aStruSEL[nj][4]})
			EndIf
		Next
		For nj:= 1 to Len(aStru)
			cQuery += aStru[nj,1]+", "
		Next
		cQuery += "R_E_C_N_O_ RECNO "
		cQuery += "  FROM "+	RetSqlName("SEL") + " SEL "
		cQuery += " WHERE EL_FILIAL Between '" + cFilDe + "' AND '"+ cFilAte + "'"
		cQuery += "   AND EL_RECIBO between '" + cReciboDe + "' AND '" + cReciboAte + "'"
		cQuery += "   AND EL_CANCEL = 'F'"
		cQuery += "   AND D_E_L_E_T_ <> '*' "
		cQuery += " ORDER BY "+ SqlOrder(SEL->(IndexKey()))
		
		cQuery := ChangeQuery(cQuery)
		
		dbSelectArea("SEL")
		dbCloseArea()
		
		cAliasSEL := "SELTMP"
		
		MsAguarde({|| dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),'SELTMP', .F., .T.)},OemToAnsi(STR0016)) //"Seleccionado registros"
		
		For ni := 1 to Len(aStru)
			If aStru[ni,2] != 'C'
				TCSetField('SELTMP', aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])
			Endif
		Next ni
	EndIf
#ENDIF

dbSelectArea( cAliasSEL )
dbGoTop()

ProcRegua(Reccount())

While !Eof()

	nTR := 0
	nTCH := 0
	cRcboAnt := EL_RECIBO
	
	If EL_RECIBO >= mv_par04 .and. EL_RECIBO <= mv_par05
		
	   If !EL_CANCEL			
		   cRcboAnt := EL_RECIBO
		   cForAnt  := EL_CLIENTE
		   cLojaAnt := EL_LOJA
		   cCliente := EL_CLIENTE
		   cLoja    := EL_LOJA
		   dEmissao := EL_DTDIGIT
		   cRecibo  := EL_RECIBO
		   cStatus  := If( EL_STATUS=="N","","S" )
 	
  		   While !Eof() .and. EL_RECIBO == cRcboAnt

			  If EL_RECIBO >= mv_par04 .and. EL_RECIBO <= mv_par05
				 If ! EL_CANCEL
					If EL_TIPODOC $ "CH|TF|PG|EF"
						nTCH := EL_VLMOED1+nTCH
					ElseIf AllTrim(EL_TIPODOC) $ "RI|RG|RV|RB"
						nTR := EL_VLMOED1+nTR
					EndIf
				 EndIf
			  EndIf
			  IncProc()
			  dbSkip()
		   End		

		   nDecs := MsDecimais(Val(EL_MOEDA))

		   dbSelectArea("TRC")
		   RecLock("TRC",.T.)
		   Replace CLIENTE		With cCliente
		   Replace SUCURSAL 	With cLoja
		   Replace EMISION  	With dEmissao
		   Replace NUMERO   	With cRecibo
		   Replace CANCELADA	With cStatus
		   Replace TOTALBRUT	With Round(nTCH,nDecs)
		   Replace TOTALRET 	With Round(nTR,nDecs)
		   Replace TOTALNETO	With Round(nTCH+nTR,nDecs)
		   MsUnLock()
		EndIf
	EndIf	
	dbSelectArea( cAliasSEL )
	IncProc()
End

#IFDEF TOP
	if TcSrvType() != "AS/400"
		dbSelectArea("SELTMP")
		dbCloseArea()
		dbSelectArea("SEL")
		dbSetOrder(1)
	endif
#ENDIF
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcion   ³ Fa097Pesq ³ Autor ³ Lucas			         ³Fecha ³ 29.11.00³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descrip.  ³ Fa097Pesqui para cancelacion de Recibo                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ FINA087                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ACTUALIZACIONES EFECTUADAS DESDE LA CODIFICACION INICIAL      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Fecha  ³ BOPS ³  Motivo de la Alteracion                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³CAPUTTO.E   ³06/07/00³      ³ Agregado de opciones de b£squedas        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function Fa097Pesq(cAlias,nReg,nOpcx)
LOCAL oCbx, nOpt1:=1,oDlgPesq

SetPrvt("CCAMPO,CORD,AORD,NOPT1,ORDEN,")

cCampo:=Space(8)
cOrd	:=OemToAnsi(STR0002) //"Recibo"
aOrd	:={}
Aadd(aOrd,OemToAnsi(STR0002)) //"Recibo"
Aadd(aOrd,OemToAnsi(STR0003)) //"Cliente"
Aadd(aOrd,OemToAnsi(STR0017)) //"Fecha de Recibo"
DEFINE MSDIALOG oDlgPesq FROM  5, 5 TO 140, 350 PIXEL TITLE OemToAnsi(STR0010) //"Pesquisa" //"Buscar"

@   5,   5 	COMBOBOX oCBX VAR cOrd ITEMS aOrd  SIZE 165,12 PIXEL OF oDlgPesq //ON CHANGE (nOpt1:=oCbx:nAt)  OF oDlg
@ 22,	05 	GET cCampo SIZE 165,10  PIXEL

DEFINE SBUTTON FROM   40,	100	TYPE 1 ACTION Fa097Buscar(oDlgPesq) ENABLE // Substituido por el asistente de conversión del AP5 IDE en 06/11/00 ==> @ 1.6	,	170	BMPBUTTON TYPE 1 ACTION Execute(Buscar)
DEFINE SBUTTON FROM   40,	135 	TYPE 2 ACTION (oDlgPesq:End())    ENABLE // Substituido por el asistente de conversión del AP5 IDE en 06/11/00 ==> @ 14.6,	170 	BMPBUTTON TYPE 2 ACTION Execute(Salir)
ACTIVATE MSDIALOG oDlgPesq CENTERED
Return( .T. )

Function Fa097Buscar(oDlgPesq)
orden:="NUMERO"
Do Case
	case cord==OemToAnsi(STR0002) //"Recibo"
		orden:="NUMERO"
	case cord==OemToAnsi(STR0003) //"Cliente"
		orden:="CLIENTE"
	case cord==OemToAnsi(STR0017) //"Fecha de Recibo"
		orden:="dtos(EMISION)"
		ccampo:=dtos(ctod(alltrim(ccampo)))
EndCase
IndRegua("TRC",cIndOrdPag,orden,,,OemToAnsi(STR0018)+ cord) //"Ordenando por "
DbSelectArea("TRC")
TRC->(DbSeek(Alltrim(cCampo),.T.))
oDlgPesq:End()
Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Fa097Visual ³ Autor ³ Lucas				     ³ Data ³ 29.11.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ CANCELACION DEL Recibo (Visualizacao)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ FINA097                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fa097Visual(cAlias,nReg,nOpcx)
Local nA := 0

SetPrvt("AHEADER,ACOLS,CCLIENTE,CLOJA,CRECIBO,NZ")
SetPrvt("AAUX,NA,")

aHeader	:={}
DbSelectArea("SX3")
DbSetOrder(2)
DbSeek("EK_VALOR")
Aadd(aHeader,{OemToAnsi(STR0019) ,"DETALLE"  ,"@!",15 ,0,".T.",X3_usado,"C","SEL"}) //"Tipo de Valor"
Aadd(aHeader,{OemToAnsi(STR0020) ,"EL_PREFIXO"  ,"@!",3 ,0,".T.",X3_usado,"C","SEL"}) //"Serie"
Aadd(aHeader,{OemToAnsi(STR0021) ,"EL_NUMERO"  ,"@!",12 ,0,".T.",X3_usado,"C","SEL"}) //"Numero"
Aadd(aHeader,{OemToAnsi(STR0022) ,"EL_PARCELA"  ,"@!",1 ,0,".T.",X3_usado,"C","SEL"}) //"Cuota"
Aadd(aHeader,{OemToAnsi(STR0023) ,"EL_TIPO"  ,"@!",3 ,0,".T.",X3_usado,"C","SEL"}) //"Tipo"
Aadd(aHeader,{OemToAnsi(STR0024),"EL_VLMOED1","@R 999,999,999.99",17 ,2,".t.",X3_usado,"N","SEL"}) //"Valor ($)"
Aadd(aHeader,{OemToAnsi(STR0025),"EL_DTDIGIT","", 8,0,".T.",X3_usado,"D","SEL"}) //"Emision"

aCols:={}
cCliente :=	TRC->CLIENTE
cLoja := TRC->SUCURSAL
cRecibo	:=	TRC->NUMERO

dbSelectArea("SA1")
dbSetOrder(1)
dbSeek(xFilial() + cCliente + cLoja)

DbSelectArea("SEL")
DbSetOrder(1)
DbSeek(xFilial("SEL")+TRC->NUMERO)
nZ:=0
Do While(xFilial("SEL")==EL_FILIAL.And.TRC->NUMERO==EL_RECIBO)
	If !SEL->EL_CANCEL
		
		
		nZ		:=nZ+1
		aAux	:={}
		Aadd(aAux,Space(20))
		For nA:=2  to Len(aHeader)
			Aadd(aAux,Criavar(aHeader[nA,2]))
		Next
		
		Aadd(aAux,.F.)
		Aadd(aCols,aAux)
		
		Do Case
			Case SEL->EL_TIPODOC=="TB"
				aCols[nZ][1]:=	OemToAnsi(STR0026) //"Titulo Cobrado"
			Case SEL->EL_TIPODOC=="RA"
				aCols[nZ][1]:=	OemToAnsi(STR0027) //"Rec.Anticipado"
			Case SEL->EL_TIPODOC=="RG"
				aCols[nZ][1]:=	OemToAnsi(STR0028) //"Ret. Ganancias"
			CASE SEL->EL_TIPODOC =="RI"
				aCols[nZ][1]:=	OemToAnsi(STR0029) //"Ret. I.V.A."
			Case SEL->EL_TIPODOC=="RB"
				aCols[nZ][1]:=	OemToAnsi(STR0030) //"Ret.Ing.Brut."
			OtherWise
				aCols[nZ][1]:=	OemToAnsi(STR0031) //"Valor Recib."
		EndCase
		aCols[nZ][2]:=SEL->EL_PREFIXO
		aCols[nZ][3]:=SEL->EL_NUMERO
		aCols[nZ][4]:=SEL->EL_PARCELA
		aCols[nZ][5]:=SEL->EL_TIPO
		aCols[nZ][6]:=SEL->EL_VLMOED1
		aCols[nZ][7]:=SEL->EL_DTDIGIT
	End
	SEL->(DbSkip()  )
EndDo
DbSelectArea("TRC")

DEFINE MSDIALOG oDialog FROM 9,0 To 24,80 TITLE OemToAnsi(STR0011) //"Visualizar"

@  5,  8 Say OemToAnsi(STR0032) + cRecibo OF oDialog PIXEL //"Detalles del Recibo Nro  "
@ 15,  8 Say OemToAnsi(STR0033) + cCliente + " - " + SA1->A1_NOME SIZE 120,10 OF oDialog PIXEL //"Cliente : "
@ 15,164 Say OemToAnsi(STR0034) + cLoja SIZE 60,10 OF oDialog PIXEL //"Sucursal :"

@ .2,4 To 27,297 OF oDialog PIXEL

aSavRot := aClone(aRotina)
aRotina := { { "RDMAKE" ,"SIGAIXB", 0 , 2}}
AADD(aRotina,aClone(aRotina[1]))
AADD(aRotina,aClone(aRotina[1]))
MsGetDados():New(33,4,109,297,2)
aRotina := aClone(aSavRot)

ACTIVATE MSDIALOG oDialog CENTERED

Return


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Fa097Aplic³ Autor ³ Lucas			        ³ Data ³ 28.12.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Aplicaci¢n de t¡tulos recibidos en un PRE-RECIBO.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Cobranzas                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  DATA    ³ BOPS ³                  ALTERACAO                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³      ³                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FA097Aplic(cAlias,nReg,nOpcx)
Local nA := 0

SetPrvt("ABAIXAS,NPARCCHQ,NPARCTF,CNUMCHQINT,CULTCHQTER,LLANCPAD70")
SetPrvt("LRETENCIONES,LCONFIRMADO,CARQUIVO,NHDLPRV,NTOTALLANC,CLOTECOM")
SetPrvt("NLINHA,ATOTRECEB,NATRASO,AVALORES,CTITULO,NSALDOACU")
SetPrvt("AGETSD,CPERG,CRECIBO,DFECHA,CCLIENTE,CLOJA")
SetPrvt("CNOMECLI,CNATUREZA,AHEADER,ACOLS,NUSADO")
SetPrvt("CVALID,NVALREC,NA,NLENORIG,AC,CCLIENTE2")
SetPrvt("AR,ACGD,CLINHAOK,CTUDOOK,NOPCX,LRETMOD2")
SetPrvt("NB,CVAR,NPOSITION,LAUTO,LMANUAL,AHEADVALS")
SetPrvt("LDESCRA,CMOTBX,AINTERVALO,LVENC,LBAIXAS,A1_SALDUP")
SetPrvt("A1_MATR,OBROWSE,LLANCTOK,AROTINA,CCONDICION,ATOTSELEC")
SetPrvt("CINDSE1,NORDERACT,LBAIXAAUTO,NSEQ,NATRASOTMP,LNAOAPLIC")
SetPrvt("NP,NJX,CNUMPA,NREGS,AAUX,ARAGEN")
SetPrvt("NAUX,")

Private aTxMoedas	:=	{},nMVMCUSTO	:=	Val(GetMv("MV_MCUSTO"))
Private ABAIXAS,cParcCHQ,cParcTF,CNUMCHQINT,CULTCHQTER,aROTINA
Private ATOTRECEB,NATRASO,LVENC,cArqTrab
Private CCLIENTE,CLOJA,CNOMECLI,NTOTRECEB
Private CNATUREZA,AHEADER,ACOLS
Private ATOTSELEC,CNUMPA,CRECIBO, aColReceb, aHeadRec,LMANUAL,lAuto,lSugeri
Private lCheka  := .T.
Private lGravou := .F.

aHeader  := {}
aCols    := {}
aGetSD   := {}
DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("SEL")
nUsado := 0
Do While !EOF() .And. X3_ARQUIVO == "SEL"
	If x3uso(x3_usado) .And. cNivel >= X3_NIVEL.And.SubStr(X3_CAMPO,4,6)#"FILIAL".And.ALLTRIM(X3_CAMPO)#"EL_RECIBO"
		nUsado := nUsado + 1
		If ( Alltrim(X3_CAMPO)=="EL_VALOR")
			AADD(aHeader,{ TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE,;
			X3_TAMANHO, X3_DECIMAL, "Fa087Cpos(1)",;
			X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT } )
		ElseIf ( Alltrim(X3_CAMPO)=="EL_NUMERO")
			AADD(aHeader,{ TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE,;
			X3_TAMANHO, X3_DECIMAL, "Fa087Cpos(2)",;
			X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT } )
		ElseIf ( Alltrim(X3_CAMPO)=="EL_MOEDA")
			AADD(aHeader,{ TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE,;
			X3_TAMANHO, X3_DECIMAL,"Fa087Moed()",;
			X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT } )
		ElseIf ( Alltrim(X3_CAMPO)=="EL_TIPODOC")
			AADD(aHeader,{ TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE,;
			X3_TAMANHO, X3_DECIMAL,X3_VALID,;
			X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT } )
		Else
			AADD(aHeader,{ TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE,;
			X3_TAMANHO, X3_DECIMAL, X3_VALID,;
			X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT } )
		EndIf
		Aadd(aGetSD,X3_CAMPO)
	EndIf
	DbSkip()
EndDo
aCOLS := Array(1,nUsado+1)
For nA:=1 to Len(aCols[1])-1
	If AllTrim(aHeader[nA][2]) == "EL_NATUREZ"
		aCols[1][nA]   := cNatureza
	Else
		aCols[1][nA]   := CRIAVAR(alltrim(aHeader[nA][2]))
	Endif
Next
aCols[1][Len(aCols[1])]:=.F.

dbSelectArea( "SEL" )

aColRECEB   := {}
aHeadRec    := aClone(aHeader)
For nA:=1 To Len(aCols)
	If !( aCols[nA][Len(aHeader)+1] )
		AAdd(aColReceb,aCols[nA])
	Endif
Next
lSugeri  := .F.
lAuto    := .F.
lManual  := .F.

NC := MoedFin()

aAdd	(aTxMoedas,{"",1,PesqPict("SM2","M2_MOEDA1")})
For nA	:=	2	To nC
	cMoedaTx	:=	Str(nA,IIf(nA <= 9,1,2))
	If !Empty(GetMv("MV_MOEDA"+cMoedaTx))
		Aadd(aTxMoedas,{GetMv("MV_MOEDA"+cMoedaTx),RecMoeda(dDataBase,nA),PesqPict("SM2","M2_MOEDA"+cMoedaTx) })
	Else
		Exit
	Endif
Next

If Select("TRC") <> 0       
	If TRC->(FieldPos("CANCELADA")) > 0
		If TRC->CANCELADA == "S"
			MsgStop(OemToAnsi(STR0035)) //"Recibo ya esta aplicado..."
			Return
		EndIf
	EndIf		
EndIf

aBaixas		:=	{}
nParcChq        :=      0
nParcTF		:=	0
cNumChqInt	:=	""
cUltChqTer	:=	""
lLancPad70	:=.F.
lRetenciones:=.F.
lConfirmado :=.F.
cArquivo := ""
nHdlPrv := 1
nTotalLanc := 0
cLoteCom := ""
nLinha := 2
aTotReceb :={}
nAtraso	:=0
aValores:={}
cTITULO:=SPACE(30)
nSaldoAcu:=0
aGetSD:={}
cPerg:="PREREC"
cRecibo := TRC->NUMERO
dFecha  := TRC->EMISION

DbSelectArea("SA1")
DbSetOrder(1)
Dbseek(xFilial("SA1")+TRC->CLIENTE+TRC->SUCURSAL)

If FOUND()
	cCliente        :=A1_COD
	cLoja           :=A1_LOJA
	cNomeCli        :=SUBS(A1_NOME,1,30)
	cNatureza       :=A1_NATUREZ
ELSE
	MsgStop(OemToAnsi(STR0036)) //"El Cliente no Existe"
	Return
Endif

aHeader := {}
aCols   := {}
aRecnoSEL := {}

DbSelectArea("SX3")
DbSEToRDER(1)
DbSeek("SEL")
nUsado := 0
Do While !EOF() .And. X3_ARQUIVO == "SEL"
	If x3uso(x3_usado) .And. cNivel >= X3_NIVEL.And.SubStr(X3_CAMPO,4,6)#"FILIAL".And.ALLTRIM(X3_CAMPO)#"EL_RECIBO"
		nUsado := nUsado + 1
		If ( Alltrim(X3_CAMPO)=="EL_VALOR")
			AADD(aHeader,{ TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE,;
			X3_TAMANHO, X3_DECIMAL, "Fa097dbNew().and.Fa087Cpos(1)",;
			X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT } )
			
		ElseIf ( Alltrim(X3_CAMPO)=="EL_CTACHQ")
			nUsado := nUsado - 1
			
		ElseIf ( Alltrim(X3_CAMPO)=="EL_CLIENTE")
			nUsado := nUsado - 1
			
		ElseIf ( Alltrim(X3_CAMPO)=="EL_LOJA")
			nUsado := nUsado - 1
			
		ElseIf ( Alltrim(X3_CAMPO)=="EL_NUMERO")
			AADD(aHeader,{ TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE,;
			X3_TAMANHO, X3_DECIMAL, "Fa097dbNew().and.Fa087Cpos(2)",;
			X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT } )
		ElseIf ( Alltrim(X3_CAMPO)=="EL_MOEDA")
			AADD(aHeader,{ TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE,;
			X3_TAMANHO, X3_DECIMAL,"Fa097dbNew.and.Fa087Moed()",;
			X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT } )
		Else
			cValid	:= Iif(Empty(X3_CBOX),"Fa097dbNew().And.",".T.")+;
			IIF(EMPTY(X3_VALID),".T.",ALLTRIM(X3_VALID))
			AADD(aHeader,{ TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE,;
			X3_TAMANHO, X3_DECIMAL, cValid,;
			X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT } )
		EndIf
		//                Aadd(aGetSD,Alltrim(X3_CAMPO))
	EndIf
	DbSkip()
EndDo

dbSelectArea( "SEL" )
DbSetOrder(1)
DbSeek(xFilial("SEL")+TRC->NUMERO)
nValRec := TRC->TOTALNETO

While EL_RECIBO==TRC->NUMERO.And.!TRC->(Deleted())
	If !SEL->EL_CANCEL
		AAdd(aCols,Array(nUsado+1))
		For nA:=1 to nUsado
			aCols[Len(aCols)][nA]     :=      &(alltrim(aHeader[nA][2]))
		Next
		aCols[Len(aCols)][nA]:=.F.
	End
	AADD(aRecnoSEL,cRecibo)
	DbSkip()
Enddo

nLenOrig	:=	Len(aCols)
If Len(aCols)==0
	aCOLS := Array(1,nUsado+1)
	aCols[1][nA+1]:=.F.
	
	For nA:=1 to Len(aCols[1])-1
		If AllTrim(aHeader[nA][2])      ==      "EL_NATUREZ"
			aCols[1][nA]    :=      cNatureza
		Else
			aCols[1][nA]    :=      CRIAVAR(alltrim(aHeader[nA][2]))
		Endif
	Next
Endif

//nuevo
aC:={}
// aC[n,1] = Nome da Variavel Ex.:"cCliente"
// aC[n,2] = Array com coordenadas do Get [x,y], em Windows estao em PIXEL
// aC[n,3] = Titulo do Campo
// aC[n,4] = Picture
// aC[n,5] = Validacao
// aC[n,6] = F3
// aC[n,7] = Se campo e' editavel .t. se nao .f.

cCliente2 := AllTrim(cCliente) + " - " + AllTrim(cLoja)
AADD(aC,{"cRecibo"   ,{15,010} ,OemToAnsi(STR0002)            ,""    ,,,.F.}) //"Recibo"
AADD(aC,{"dDatabase" ,{15,250} ,OemToAnsi(STR0037)             ,""    ,,,.F.}) //"Fecha"
AADD(aC,{"cCliente2" ,{30,010} ,OemToAnsi(STR0003)           ,"@!"  ,,,.F.}) //"Cliente"
aR:={}
nTotReceb := 0
// aR[n,1] = Nome da Variavel Ex.:"cCliente"
// aR[n,2] = Array com coordenadas do Get [x,y], em Windows estao em PIXEL
// aR[n,3] = Titulo do Campo
// aR[n,4] = Picture
// aR[n,5] = Validacao
// aR[n,6] = F3
// aR[n,7] = Se campo e' editavel .t. se nao .f.

AADD(aR,{"nValRec"    ,{120,10},OemToAnsi(STR0039)      ,"@E 999,999,999.99",,,.F.}) //"Total Recibido"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array com coordenadas da GetDados no modelo2                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCGD:={44,5,118,315}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacoes na GetDados da Modelo 2                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cLinhaOk :="Fa097LinOk('L')"
cTudoOk  :="Fa097LinOk('T')"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Modelo2                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// lRetMod2 = .t. se confirmou
// lRetMod2 = .f. se cancelou
cTitulo	:=	OemToAnsi(STR0040) + cNomeCli //"Emision de Recibo de Cobro para "
nOpcx		:=	3

lRetMod2	:=	Modelo2(cTitulo,aC,aR,aCGD,nOpcx,cLinhaOk,cTudoOk,aGetSD)

dbSelectArea("SEL")
If ( lRetMod2 )
	Fa087Aplica()
EndIf

oBrowse:=GetMbrowse()

If Select("TRB")<>0
	DbSelectArea("TRB")
	DbCloseArea()
	If FClose(Alltrim(cArqTrab)+GetDBExtension())
		FERASE(Alltrim(cArqTrab)+GetDBExtension())
	End
Endif
aRotina[3][4] := 3
Return



/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Fa097Inclui ³ Autor ³ Lucas			        ³ Data ³ 29.11.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inclusion de PRERECIBO.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Rutina de Pre-Recibo                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fa097Inclui(cAlias,nReg,nOpcx)
Local nA := 0
Local nB := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaración de variables utilizadas en el programa a través de la función    ³
//³ SetPrvt, va a crear sólo las variables definidas por el usuario,    ³
//³ identificando las variables públicas del sistema utilizadas en el código ³
//³ Incluido por el asistente de conversión del AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetPrvt("AHEADER,ACOLS,AGETSD,CNATUREZA,NQUANREC,NVALREC")
SetPrvt("NUSADO,NA,AC,CRECIBO,CCLIENTE,CLOJA")
SetPrvt("AR,ACGD,CLINHAOK,CTUDOOK,CTITULO,NOPCX")
SetPrvt("LRETMOD2,NPOSRECIBO,NB,AAUX,CVAR,NPOSITION")
SetPrvt("NTCH,NTR,CRCBOANT,CFORANT,CLOJAANT,LLANCPAD70")
SetPrvt("CLOTECOM,NHDLPRV,NTOTALLANC,LLANCTOK,AROTINA,")

aHeader := {}
aCols   := {}
aGetSd  := {}

CnATUREZA       := ""
nQuanRec        := 0
nValRec         := 0.00

DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("SEL")
nUsado := 0

Do While !EOF() .And. X3_ARQUIVO == "SEL"
	If x3uso(x3_usado) .And. cNivel >= X3_NIVEL.And.SubStr(X3_CAMPO,4,6)#"FILIAL".Or.(Alltrim(X3_CAMPO)=="EL_CLIENTE".Or.;
		Alltrim(X3_CAMPO)=="EL_LOJA".Or.Alltrim(X3_CAMPO)=="EL_RECIBO")
		nUsado := nUsado + 1
		
		If ( Alltrim(X3_CAMPO)=="EL_VALOR")
			AADD(aHeader,{ TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE,;
			X3_TAMANHO, X3_DECIMAL, "Fa087Cpos(1)",;
			X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT } )
			
		ElseIf ( Alltrim(X3_CAMPO)=="EL_NUMERO")
			AADD(aHeader,{ TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE,;
			X3_TAMANHO, X3_DECIMAL, "Fa087Cpos(2)",;
			X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT } )
			
		ElseIf ( Alltrim(X3_CAMPO)=="EL_MOEDA")
			AADD(aHeader,{ TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE,;
			X3_TAMANHO, X3_DECIMAL,"Fa087Moed()",;
			X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT } )
			
		ElseIf ( Alltrim(X3_CAMPO)=="EL_RECIBO")
			nUsado := nUsado - 1
			
		ElseIf ( Alltrim(X3_CAMPO)=="EL_CLIENTE")
			nUsado := nUsado - 1
			
		ElseIf ( Alltrim(X3_CAMPO)=="EL_LOJA")
			nUsado := nUsado - 1
			
		ElseIf ( Alltrim(X3_CAMPO)=="EL_CTACHQ")
			nUsado := nUsado - 1
		Else
			AADD(aHeader,{ TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE,;
			X3_TAMANHO, X3_DECIMAL,X3_VALID ,;
			X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT } )
		EndIf
		Aadd(aGetSD,X3_CAMPO)
	EndIf
	DbSkip()
EndDo

aCOLS := Array(1,nUsado+1)

For nA:=1 to Len(aCols[1])-1
	If AllTrim(aHeader[nA][2]) == "EL_NATUREZ"
		aCols[1][nA] := cNatureza
	Else
		aCols[1][nA] := CRIAVAR(alltrim(aHeader[nA][2]))
	Endif
Next

aCols[1][nA]:=.F.


dbSelectArea( "SEL" )
//nuevo
aC:={}
// aC[n,1] = Nome da Variavel Ex.:"cCliente"
// aC[n,2] = Array com coordenadas do Get [x,y], em Windows estao em PIXEL
// aC[n,3] = Titulo do Campo
// aC[n,4] = Picture
// aC[n,5] = Validacao
// aC[n,6] = F3
// aC[n,7] = Se campo e' editavel .t. se nao .f.
cRecibo  := Space(10)
cCliente := CriaVar("A1_COD")
cLoja    := CriaVar("A1_LOJA")

cPic := PesqPict("SE1","E1_VALOR")

AADD(aC,{"cRecibo"      ,{15,010},OemToAnsi(STR0002)           ,"@!"    ,'ExistChav("SEL",cRecibo,,"EXISTREC")' ,,.t.}) //"Recibo"
AADD(aC,{"nValRec"      ,{15,100},OemToAnsi(STR0041)            ,cPic  ,,,.F.}) //"Valor"
AADD(aC,{"dDatabase"    ,{15,250},OemToAnsi(STR0037)            ,""    ,,,.F.}) //"Fecha"

AADD(aC,{"cCliente"    ,{30,010},OemToAnsi(STR0003)          ,"@!"     ,'Existcpo("SA1",cCliente)',"SA1" ,.t.}) //"Cliente"
AADD(aC,{"cLoja"       ,{30,100},OemToAnsi(STR0042)             ,"!!"     ,'Existcpo("SA1",cCliente+cLoja)', ,.t.}) //"Loja"

aR:={}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array com coordenadas da GetDados no modelo2                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCGD:={45,5,128,315}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacoes na GetDados da Modelo 2                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cLinhaOk :="Fa097LinOk('L')"
cTudoOk  :="Fa097LinOk('T')"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Modelo2                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// lRetMod2 = .t. se confirmou
// lRetMod2 = .f. se cancelou
cTitulo:=OemToAnsi(STR0043) //"Pre Recibo "
nOpcx:=3
lRetMod2:=Modelo2(cTitulo,aC,aR,aCGD,nOpcx,cLinhaOk,cTudoOk,aGetSD)

DbSelectArea("SEL")
If ( lRetMod2 )
	nPosRecibo      :=      ASCAN(aHeader,{|X| Alltrim(X[2])=="EL_RECIBO"})

	For nA:=1 To Len(aCols)
		If !( aCols[nA][Len(aHeader)+1] )
			RecLock("SEL",.T.)
			For nB:=1 To Len(aHeader)
				cVar      := (Alltrim(aHeader[nB][2]))
				nPosition := FieldPos(cVar)
				
				FieldPut(nPosition,aCols[nA][nB])
				
				If (ALLTRIM(cVar))=="EL_TIPODOC"
					If &cVar=="CH"
						SEL->EL_TIPO := "CH"
					ElseIf &cVar=="TF"
						SEL->EL_TIPO := "TF"
					Endif
				Endif
				
			Next
			
			SEL->EL_RECIBO  := cRecibo
			SEL->EL_FILIAL  := xFilial("SEL")
			SEL->EL_DTDIGIT := dDAtabase
			SEL->EL_NATUREZ := cNatureza
			SEL->EL_STATUS  := "N"
			SEL->EL_CLIENTE := cCliente
			SEL->EL_LOJA    := cLoja
			MsUnlock()
			
			nTCH:=0
			nTR:=0
			
			If nA == 1
				RECLOCK("TRC",.T.)
				cRcboAnt  :=    SEL->EL_RECIBO
				cForAnt   :=    SEL->EL_CLIENTE
				cLojaAnt  :=    SEL->EL_LOJA
				TRC->CLIENTE  :=SEL->EL_CLIENTE
				TRC->SUCURSAL :=SEL->EL_LOJA
				TRC->EMISION  :=SEL->EL_DTDIGIT
				TRC->NUMERO   :=SEL->EL_RECIBO
				
				If  SEL->EL_TIPODOC$"CH|TF|PG|EF"
					TRC->TOTALBRUT:=       SEL->EL_VLMOED1
				ElseIf SEL->EL_TIPODOC$"RI|RG|RV|RB"
					TRC->TOTALRET :=       SEL->EL_VLMOED1
				Endif
				TRC->TOTALNETO:=TRC->TOTALBRUT + TRC->TOTALRET
				
				MSUNLOCK()
			Else
				RECLOCK("TRC",.f.)
				If SEL->EL_TIPODOC $"CH|TF|PG|EF"
					RECLOCK("TRC",.F.)
					TRC->TOTALBRUT :=      SEL->EL_VLMOED1+TRC->TOTALBRUT
				ElseIf      SEL->EL_TIPODOC$"RI|RG|RV|RB"
					RECLOCK("TRC",.F.)
					TRC->TOTALRET  :=      SEL->EL_VLMOED1+TRC->TOTALRET
				Endif
				TRC->TOTALNETO:=TRC->TOTALBRUT + TRC->TOTALRET
			End
			MSUNLOCK()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Gerar CH no SE1
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ( SEL->EL_TIPODOC$"CH|TF")
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gerar so moviemnatacao no SE1                                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RecLock("SE1",.T.)
				SE1->E1_FILIAL  :=      xFilial("SE1") //SEL->EL_FILIAL
				SE1->E1_RECIBO  :=      SEL->EL_RECIBO
				SE1->E1_PREFIXO:= SEL->EL_PREFIXO
				SE1->E1_NUM             := SEL->EL_NUMERO
				SE1->E1_TIPO   := SEL->EL_TIPODOC
				SE1->E1_PORTADO:= SEL->EL_BANCO
				SE1->E1_AGEDEP := SEL->EL_AGENCIA
				SE1->E1_CONTA  := SEL->EL_CONTA
				SE1->E1_BCOCHQ := SEL->EL_BCOCHQ
				SE1->E1_AGECHQ := SEL->EL_AGECHQ
				SE1->E1_CTACHQ := SEL->EL_CTACHQ
				SE1->E1_EMISSAO:= SEL->EL_EMISSAO
				SE1->E1_EMIS1  := SEL->EL_DTDIGIT
				SE1->E1_VENCREA:= DATAVALIDA(SEL->EL_DTVCTO)
				SE1->E1_VENCTO := SEL->EL_DTVCTO
				SE1->E1_VENCORI:= SEL->EL_DTVCTO
				SE1->E1_NATUREZ:= SEL->EL_NATUREZ
				SE1->E1_MOEDA   := Val(SEL->EL_MOEDA)
				SE1->E1_CLIENTE:=       SEL->EL_CLIENTE
				SE1->E1_LOJA   :=       SEL->EL_LOJA
				SE1->E1_VALOR  :=       SEL->EL_VALOR
				SE1->E1_SALDO  :=       SEL->EL_VALOR
			
				If (Empty(SEL->EL_BANCO).And.Empty(SEL->EL_CONTA).And.Empty(SEL->EL_AGENCIA).Or.;
					SEL->EL_BANCO $ GetNewPar("MV_CARTEIR",""))
					SE1->E1_SITUACA:=       "0"
				Else
					SE1->E1_SITUACA:=       "1"
				Endif
				
				SE1->E1_ORIGEM  :=      "FINA040" //"FINA097"
				SE1->E1_VLCRUZ  :=      SEL->EL_VLMOED1
				SE1->E1_STATUS  :=      "A"
				MsUnlock()
				
			Elseif (SEL->EL_TIPODOC=="EF" )
				RecLock("SE5",.T.)
				SE5->E5_FILIAL    := xFilial("SE5") //SEL->EL_FILIAL
				SE5->E5_RECPAG    := "R"
				SE5->E5_HISTOR    := OemToAnsi(STR0044)+cRecibo //"Cobrado por recibo "
				SE5->E5_DTDIGIT   := dDataBase
				SE5->E5_DATA      := dDataBase
				SE5->E5_NATUREZ   := cNatureza
				SE5->E5_TIPODOC   := "VL"
				SE5->E5_PREFIXO   := SEL->EL_PREFIXO
				SE5->E5_NUMERO    := SEL->EL_NUMero
				SE5->E5_CLIFOR    := SEL->EL_CLIENTE
				SE5->E5_LOJA      := SEL->EL_LOJA
				SE5->E5_BENEF     := SE1->E1_NOMCLI
				SE5->E5_VLMOED2   := SEL->EL_VALOR
				SE5->E5_ORDREC    := SEL->EL_RECIBO
				SE5->E5_TIPO      := SEL->EL_TIPODOC
				SE5->E5_moeda     := SEL->EL_moeda
				SE5->E5_VALOR     := SEL->EL_VLMOED1
				SE5->E5_BANCO      := SEL->EL_BANCO
				SE5->E5_AGENCIA   := SEL->EL_AGENCIA
				SE5->E5_CONTA     := SEL->EL_CONTA
				SE5->E5_VENCTO    := SEL->EL_DTVCTO
				SE5->E5_DTDISPO   := SEL->EL_DTVCTO
				SE5->E5_SEQ       := PadL("1",TamSX3("E5_SEQ")[1],"0")
				SE5->E5_LA        := "S"
				MsUnlock()
			EndIf
		Endif
	Next
EndIf
aRotina[3][4] := 0
Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Fa097Alter³ Autor ³ Lucas				     ³ Data ³ 29.11.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Modificacion de PRERECIBO.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ FINA097 - Rotina de Pre-Recibo                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Fa097Alter(cAlias,nRecno,nOpcx)
Local nA := 0
Local nB := 0
Local x  := 0

SetPrvt("AHEADER,ACOLS,AGETSD,CRECIBO,CNATUREZA,NQUANREC")
SetPrvt("NVALREC,CCODCLI,CLOJA,CNOMCLI,NUSADO,NA")
SetPrvt("_NIT,X,_CVAR,_LRET,AC,AR")
SetPrvt("ACGD,CLINHAOK,CTUDOOK,CTITULO,NOPCX,LRETMOD2")
SetPrvt("NPOSRECIBO,NB,AAUX,_NVALTOT,_NVALRET,_CNUMERO")
SetPrvt("CVAR,NPOSITION,NTCH,NTR,LLANCPAD70,CLOTECOM")
SetPrvt("NHDLPRV,NTOTALLANC,LLANCTOK,AROTINA,")

If Select("TRC") <> 0       
	If TRC->(FieldPos("CANCELADA")) > 0
		If TRC->CANCELADA == "S"
			MsgStop(OemToAnsi(STR0045)) //"El Recibo ya esta aplicado..."
			Return
		EndIf
	EndIf
EndIf		

aHeader    := {}
aCols      := {}
aGetSd     := {}
cRecibo    := Space(10)

cNatureza  := ""
nQuanRec   := 0
nValRec    := 0.00
cCodCli    := Space(6)
cLoja      := Space(2)
cNomCli    := ""

DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("SEL")
nUsado := 0

Do While !Eof() .And. X3_ARQUIVO == "SEL"
	If x3uso(x3_usado) .And. cNivel >= X3_NIVEL.And.SubStr(X3_CAMPO,4,6) #"FILIAL" .Or. (Alltrim(X3_CAMPO)=="EL_CLIENTE" .Or.;
		Alltrim(X3_CAMPO)=="EL_LOJA".Or.Alltrim(X3_CAMPO)=="EL_RECIBO")
		nUsado := nUsado + 1
		If ( Alltrim(X3_CAMPO)=="EL_VALOR")
			AADD(aHeader,{ TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE,;
			X3_TAMANHO, X3_DECIMAL, "Fa087Cpos(1)",;
			X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT } )
			Aadd(aGetSD,X3_CAMPO)
			
		ElseIf ( Alltrim(X3_CAMPO)=="EL_NUMERO")
			AADD(aHeader,{ TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE,;
			X3_TAMANHO, X3_DECIMAL, "Fa087Cpos(2)",;
			X3_USADO, X3_TIPO, X3_ARQUIVO, "V" } )
			Aadd(aGetSD,X3_CAMPO)
			
		ElseIf ( Alltrim(X3_CAMPO)=="EL_MOEDA")
			AADD(aHeader,{ TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE,;
			X3_TAMANHO, X3_DECIMAL,"Fa087Moed()",;
			X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT } )
			Aadd(aGetSD,X3_CAMPO)
			
		ElseIf ( Alltrim(X3_CAMPO)=="EL_CANCEL")
			nUsado := nUsado - 1
			
		ElseIf ( Alltrim(X3_CAMPO)=="EL_CLIENTE")
			nUsado := nUsado - 1
			
		ElseIf ( Alltrim(X3_CAMPO)=="EL_LOJA")
			nUsado := nUsado - 1
			
		ElseIf ( Alltrim(X3_CAMPO)=="EL_RECIBO")
			nUsado := nUsado - 1
			
		Else
			AADD(aHeader,{ TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE,;
			X3_TAMANHO, X3_DECIMAL,X3_VALID ,;
			X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT } )
			Aadd(aGetSD,X3_CAMPO)
		EndIf
	EndIf
	DbSkip()
EndDo

// Cria acols com 1 linha
aCOLS := Array(1,nUsado+1)

For nA:=1 to Len(aCols[1])-1
	If AllTrim(aHeader[nA][2]) == "EL_NATUREZ"
		aCols[1][nA] := cNatureza
	Else
		aCols[1][nA] := CRIAVAR(alltrim(aHeader[nA][2]))
	Endif
Next


// Carrega campos
dbSelectArea("SEL")
dbSetOrder(1)
dbSeek(xFilial() + TRC->NUMERO,.T.)
_nIt := 1

While !Eof() .And. TRC->NUMERO == SEL->EL_RECIBO
	If !SEL->EL_CANCEL
		// caso exista mais de um item p/alteracao cria linha no acols
		If _nIt >1
			AAdd(aCols,Array(nUsado+1))
		End
		
		// carrega os valores do acols
		For x:= 1 to Len(aHeader)
			_cVar := "SEL->"+aHeader[x,2]
			aCols[_nIt][x] := &_cVar
			
			_lRet := .f.
			If AllTrim(_cVar) == "SEL->EL_TIPODOC"
				If &(_cVar) $ "RI|RG|RB"
					//  _lRet := .t.
				Else
					_lRet := .f.
				End
			End
			
			If AllTrim(_cVar) == "SEL->EL_VALOR"
				If _lRet
					nValRec := nValRec - &_cVar
				Else
					nValRec := nValRec + &_cVar
				End
			End
		Next
		
		aCols[_nIt][nUsado+1]:=.F.
		
		_nIt := _nIt + 1
		cRecibo := SEL->EL_RECIBO
		cCodCli := SEL->EL_CLIENTE
		cLoja   := SEL->EL_LOJA
	End
	dbSkip()
End

// Armazena o nome do Cliente
dbSelectArea("SA1")
dbSetOrder(1)
dbSeek(xFilial() + cCodCli + cLoja)

If Found()
	cNomCli := cCodCli + "/" + cLoja + " - " + Subs(SA1->A1_NOME,1,30)
End


dbSelectArea( "SEL" )

//nuevo
aC:={}
// aC[n,1] = Nome da Variavel Ex.:"cCodCli"
// aC[n,2] = Array com coordenadas do Get [x,y], em Windows estao em PIXEL
// aC[n,3] = Titulo do Campo
// aC[n,4] = Picture
// aC[n,5] = Validacao
// aC[n,6] = F3
// aC[n,7] = Se campo e' editavel .t. se nao .f.


AADD(aC,{"cRecibo"   ,{15,010},OemToAnsi(STR0002)  ,""    ,,,.f.}) //"Recibo"
AADD(aC,{"nValRec"   ,{15,100},OemToAnsi(STR0041)   ,""    ,,,.F.}) //"Valor"
AADD(aC,{"dDatabase" ,{15,250},OemToAnsi(STR0037)   ,""    ,,,.F.}) //"Fecha"

aR:={}
AADD(aR,{"cNomCli"   ,{125,010},OemToAnsi(STR0003) ,""    ,,,.f.}) //"Cliente"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array com coordenadas da GetDados no modelo2                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCGD:={28,5,120,315}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacoes na GetDados da Modelo 2                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cLinhaOk :="Fa097LinOk('L')"
cTudoOk  :="Fa097LinOk('T')"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Modelo2                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// lRetMod2 = .t. se confirmou
// lRetMod2 = .f. se cancelou
cTitulo:=OemToAnsi(STR0043) //"Pre Recibo "
nOpcx:=3

lRetMod2:=Modelo2(cTitulo,aC,aR,aCGD,nOpcx,cLinhaOk,cTudoOk,aGetSD)

If ( lRetMod2 )
	nPosRecibo :=  ASCAN(aHeader,{|X| Alltrim(X[2])=="EL_RECIBO"})
	
	_nValTot := 0
	_nValRet := 0
	For nA:=1 To Len(aCols)
		_cNumero := aCols[nA][ASCAN(aHeader,{|X| Alltrim(X[2])=="EL_NUMERO"})]
		cTipoDoc := aCols[nA][ASCAN(aHeader,{|X| Alltrim(X[2])=="EL_TIPODOC"})]
		cPrefixo := Space(Len(SEL->EL_PREFIXO)) 
		If !( aCols[nA][Len(aHeader)+1] )
			
			dbSelectArea("SEL")
			dbSetOrder(1)
			If ! dbSeek( xFilial("SEL")+cRecibo+cTipoDoc+cPrefixo+_cNumero )
				RecLock("SEL",.T.)
			Else
				RecLock("SEL",.F.)
			EndIf
			
			For nB:=1 To Len(aHeader)
				cVar := (Alltrim(aHeader[nB][2]))
				nPosition := FieldPos(cVar)
				
				FieldPut(nPosition,aCols[nA][nB])
				
				If (ALLTRIM(cVar))=="EL_TIPODOC"
					If &cVar=="CH"
						SEL->EL_TIPO := "CH"
					ElseIf &cVar=="TF"
						SEL->EL_TIPO := "TF"
					EndIf
				EndIf
			Next nB
			
			SEL->EL_RECIBO  := cRecibo
			SEL->EL_FILIAL  := xFilial("SEL")
			SEL->EL_DTDIGIT := dDAtabase
			SEL->EL_NATUREZ := cNatureza
			SEL->EL_STATUS  := "N"
			SEL->EL_CLIENTE := cCodCli
			SEL->EL_LOJA    := cLoja
			MsUnlock()
			
			If SEL->EL_TIPODOC $ "RI|RG|RB"
				_nValRet := _nValRet + SEL->EL_VALOR
			Else
				_nValTot := _nValTot + SEL->EL_VALOR
			EndIf
			
			nTCH:=0
			nTR:=0
			
			RecLock("TRC",.f.)
			TRC->CLIENTE  := SEL->EL_CLIENTE
			TRC->SUCURSAL := SEL->EL_LOJA
			TRC->EMISION  := SEL->EL_DTDIGIT
			
			If  SEL->EL_TIPODOC$"CH|TF|PG|EF"
				TRC->TOTALBRUT:= _nValTot
			ElseIf SEL->EL_TIPODOC$"RI|RG|RV|RB"
				TRC->TOTALRET := _nValRet
			Endif
			TRC->TOTALNETO:=TRC->TOTALBRUT + TRC->TOTALRET
			MsUnLock()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza CH no SE1
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ( SEL->EL_TIPODOC$"CH|TF")
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gerar so moviemnatacao no SE1                                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("SE1")
				dbSetOrder(1)
				dbSeek(xFilial("SE1") + SEL->EL_PREFIXO + SEL->EL_NUMERO + SEL->EL_PARCELA + SEL->EL_TIPODOC)
				If Found()
					RecLock("SE1",.F.)
					SE1->E1_TIPO    := SEL->EL_TIPODOC
					SE1->E1_PORTADO := SEL->EL_BANCO
					SE1->E1_AGEDEP  := SEL->EL_AGENCIA
					SE1->E1_CONTA   := SEL->EL_CONTA
					SE1->E1_BCOCHQ  := SEL->EL_BCOCHQ
					SE1->E1_AGECHQ  := SEL->EL_AGECHQ
					SE1->E1_CTACHQ  := SEL->EL_CTACHQ
					SE1->E1_EMISSAO := SEL->EL_EMISSAO
					SE1->E1_EMIS1   := SEL->EL_DTDIGIT
					SE1->E1_VENCREA := DATAVALIDA(SEL->EL_DTVCTO)
					SE1->E1_VENCTO  := SEL->EL_DTVCTO
					SE1->E1_VENCORI := SEL->EL_DTVCTO
					SE1->E1_NATUREZ := SEL->EL_NATUREZ
					SE1->E1_MOEDA   := Val(SEL->EL_MOEDA)
					SE1->E1_CLIENTE := SEL->EL_CLIENTE
					SE1->E1_LOJA    := SEL->EL_LOJA
					SE1->E1_VALOR   := SEL->EL_VALOR
					SE1->E1_SALDO   := SEL->EL_VALOR
					
					If (Empty(SEL->EL_BANCO).And.Empty(SEL->EL_CONTA).And.Empty(SEL->EL_AGENCIA).Or.;
						SEL->EL_BANCO $ GetNewPar("MV_CARTEIR",""))
						SE1->E1_SITUACA:=       "0"
					Else
						SE1->E1_SITUACA:=       "1"
					Endif
					
					SE1->E1_ORIGEM  :=      "FINA040" //"FINA097"
					SE1->E1_VLCRUZ  :=      SEL->EL_VLMOED1
					SE1->E1_STATUS  :=      "A"
					MsUnlock()
				Else
					Fa097CriaE1()
				EndIf
			ElseIf (SEL->EL_TIPODOC=="EF" )
				
				dbSelectArea("SE5")
				dbSetOrder(7)
				dbSeek(xFilial() + SEL->EL_PREFIXO + SEL->EL_NUMERO + SEL->EL_PARCELA + SEL->EL_TIPODOC + SEL->EL_CLIENTE + SEL->EL_LOJA + "01")
				
				If Found()
					RecLock("SE5",.F.)
					SE5->E5_NATUREZ   := cNatureza
					SE5->E5_CLIFOR    := SEL->EL_CLIENTE
					SE5->E5_LOJA      := SEL->EL_LOJA
					SE5->E5_BENEF     := SE1->E1_NOMCLI
					SE5->E5_VLMOED2   := SEL->EL_VALOR
					SE5->E5_TIPO      := SEL->EL_TIPODOC
					SE5->E5_MOEDA     := SEL->EL_MOEDA
					SE5->E5_VALOR     := SEL->EL_VLMOED1
					SE5->E5_BANCO     := SEL->EL_BANCO
					SE5->E5_AGENCIA   := SEL->EL_AGENCIA
					SE5->E5_CONTA     := SEL->EL_CONTA
					SE5->E5_VENCTO    := SEL->EL_DTVCTO
					SE5->E5_DTDISPO   := SEL->EL_DTVCTO
					SE5->E5_SEQ       := PadL("1",TamSX3("E5_SEQ")[1],"0")
					SE5->E5_LA        := "S"
					MsUnlock()
				Else
					Fa097CriaE1()
				EndIf
			EndIf
		Else
			dbSelectArea("SEL")
			dbSetOrder(1)
			dbSeek( xFilial("SEL")+cRecibo+cTipoDoc+cPrefixo+_cNumero )
			If Found()
				dbSelectArea("SE1")
				dbSetOrder(1)
				If dbSeek(xFilial("SE1")+SEL->EL_PREFIXO+SEL->EL_NUMERO+SEL->EL_PARCELA+SEL->EL_TIPODOC)
					If SE1->E1_VALOR==SE1->E1_SALDO .and. SE1->E1_SITUACA $ "0 "
						dbSelectArea("SE1")
						RecLock("SEL",.F.)
						Replace EL_CANCEL With .T.
						MsUnLock()
						
						If (SEL->EL_TIPODOC #"EF" )
							dbSelectArea("SE1")
							dbSetOrder(1)
							dbSeek(xFilial() + SEL->EL_PREFIXO + SEL->EL_NUMERO + SEL->EL_PARCELA + SEL->EL_TIPODOC)
							
							If Found()
								RecLock("SE1",.F.)
								If SEL->EL_TIPODOC=="TB"
									Replace E1_RECIBO       WITH SPACE(6)
									Replace E1_SALDO                With (E1_SALDO + SEL->EL_VALOR)
									If E1_RECIBO==SEL->EL_RECIBO
										Replace E1_BAIXA With Dtoc("")
									EndIf
								Else
									dbDelete()
								EndIf
								MsUnLock()
							EndIf
						Else
							dbSelectArea("SE5")
							dbSetOrder(8)
							dbSeek(xFilial("SE5")+TRC->NUMERO)
							While (xFilial("SE5")==E5_FILIAL.And.TRC->NUMERO==E5_ORDREC)
								If E5_RECPAG=="R" .And. SE5->E5_NUMERO == SEL->EL_NUMERO
									RecLock("SE5",.F.)
									dbDelete()
									MsUnLock()
								EndIf
								dbSkip()
							End
						EndIf
					Else
						MsgStop(OemToAnsi(STR0046)+TRC->NUMERO+OemToAnsi(STR0047)) //"El Recibo "###" no puede ser cancelado pues alguno de sus cheques fue depositado."
						//Help("1","","NOCANCEL")
					EndIf
				EndIf
				dbSelectArea("SEL")
				RecLock("SEL",.F.)
				dbDelete()
				MsUnLock()			
			EndIf
		EndIf
	Next nA
Endif
aRotina[3][4] := 0
Return


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A097Cancel ³ Autor ³ Lucas				     ³ Data ³ 29.11.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cancelamento da inclusao do Pre-Recibo                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ FINA097                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  DATA    ³ BOPS ³                  ALTERACAO                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³19.05.99  ³Melhor³Modificacion para impedir que sean cancelados recibos³±±
±±³          ³      ³con algun cheque que no esta en cartera.             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fa097Cancel(cAlias,nRecno,nOpcx)

SetPrvt("CARQUIVO,NHDLPRV,NTOTALLANC,CLOTECOM,NLINHA,LDEPO")
SetPrvt("LLANCTOK,CALIASANT,NORDERANT,")

cArquivo := ""
cRecibo:= ""
nHdlPrv := 1
nTotalLanc := 0
cLoteCom := ""
nLinha := 2
Processa({ || Fa097Fue()})//,,,"Cancelando")// Substituido por el asistente de conversión del AP5 IDE en 06/11/00 ==> Processa({ || Execute(Cancela)})//,,,"Cancelando")
Return

Function Fa097Fue()
DbSelectArea("TRC")
DbGoTop()
ProcRegua(Reccount())

Do While !EOF()
	IncProc()
	If IsMArk("MARK",cMarcaTR,lInverte)
		lDepo     :=      .F.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Chequeo que no se puedan cancelar recibos cuyos cheques no estan en Cartera     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SEL")
		DbSetOrder(1)
		DbSeek(xFilial("SEL")+TRC->NUMERO+"CH")
		
		If Found()
			SE1->(DbSetOrder(2))
			While TRC->NUMERO==SEL->EL_RECIBO.And.SEL->EL_TIPODOC=="CH"
				SE1->(DbSeek(xFilial("SE1")+SEL->EL_CLIENTE+SEL->EL_LOJA+SEL->EL_PREFIXO+SEL->EL_NUMERO+SEL->EL_PARCELA+SEL->EL_TIPO))
				If SE1->(FOUND()).And.SE1->E1_SITUACA#"0"
					MsgStop(OemToAnsi(STR0046)+TRC->NUMERO+OemToAnsi(STR0047)) //"El Recibo "###" no puede ser cancelado pues alguno de sus cheques fue depositado."
					lDepo   :=      .T.
					Exit
				Endif
				SEL->(DbSkip())
			Enddo
			
			If lDepo
				TRC->(DbSkip())
				Loop
			Endif
		Endif
		
		DbSelectArea("SEL")
		DbSeek(xFilial("SEL")+TRC->NUMERO)
		
		While xFilial("SEL")==EL_FILIAL.AND.TRC->NUMERO==EL_RECIBO
			
			dbSelectArea("SE1")
			dbSetOrder(1)
			dbSeek(xFilial("SE1")+SEL->EL_PREFIXO+SEL->EL_NUMERO+SEL->EL_PARCELA;
			+SEL->EL_TIPO+SEL->EL_CLIENTE+SEL->EL_LOJA,.F.)
			If SE1->E1_VALOR == SE1->E1_SALDO .and. SE1->E1_SITUACA $ "0 "
				Fa097AtuaSE1()
				RecLock("SEL",.F.)
				Replace EL_CANCEL With .T.
				MsUnLock()
			Else
				//Help(" ",1,"NOCANCEL")
				MsgStop(OemToAnsi(STR0046)+TRC->NUMERO+OemToAnsi(STR0047)) //"El Recibo "###" no puede ser cancelado pues alguno de sus cheques fue depositado."
			EndIf
			SEL->(DbSkip())
		End
		
		Fa097DelSE5()
		
		DbSelectArea("TRC")
		RecLock("TRC",.f.)
		Replace MARK      With IIF(lInverte,cMarcaTR,"  ")
		Replace CANCELADA With "S"
		dbDelete()
		MsUnLock()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Genera asiento contable.                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !__TTSInUse
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posiciona numero do Lote para Lancamentos do Financeiro      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			dbSelectArea("SX5")
			dbSeek(xFilial()+"09FIN")
			cLoteCom:=IIF(Found(),Trim(X5_DESCRI),"FIN")
			nHdlPrv:=HeadProva(cLoteCom,"FINA097",Subs(cUsuario,7,6),@cArquivo)
			
			If nHdlPrv <= 0
				Help(" ",1,"A100NOPROV")
			EndIf
		EndIf
		
		If nHdlPrv > 0 .and. !__TTSInUse
			SEL->(DbSetOrder(1))
			SEL->(DbSeek(xFilial("SEL")+TRC->NUMERO,.F.))
			
			Do while !SEL->(EOF()).And.SEL->EL_RECIBO==TRC->NUMERO
				SA6->(DbsetOrder(1))
				SA6->(DbSeek(xFilial("SA6")+SEL->EL_BANCO+SEL->EL_AGENCIA+SEL->EL_CONTA,.F.))
				If SEL->EL_LA=="S"
					nTotalLanc := nTotalLanc + DetProva(nHdlPrv,"576","FINA097",cLoteCom,@nLinha)
					RecLock("SEL",.F.)
					Replace EL_LA With "C"
					MsUnLock()
				Endif
				SEL->(DbSkip())
			ENDDO
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Envia para Lancamento Contabil, se gerado arquivo   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RodaProva(nHdlPrv,nTotalLanc)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Envia para Lancamento Contabil, se gerado arquivo   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lLanctOk := cA100Incl(cArquivo,nHdlPrv,3,cLoteCom,lDigita,lAglutina)
			
			If !lLanctOk
				SEL->(DbSeek(xFilial("SEL")+cRecibo))
				
				Do while cRecibo==SEL->EL_RECIBO.AND.SEL->(!EOF())
					RecLock("SEL",.F.)
					Replace SEL->EL_LA With "S"
					MsUnLock()
					SEL->(DbSkip())
				Enddo
			EndIf
		EndIf
	Endif
	DbSelectArea("TRC")
	DbSkip()
EndDo
Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A97LinOk ³ Autor ³ Bruno Sobieski        ³ Data ³ 20.01.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valicacion de la linea en la entrada de valores para       ³±±
±±³          ³ cancelacion de deudas de clientes  								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Cobranzas                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  DATA    ³ BOPS ³                  ALTERACAO                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³      ³                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fa097LinOk(cChamada)
Local nA := 0
Local nI := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaración de variables utilizadas en el programa a través de la función    ³
//³ SetPrvt, va a crear sólo las variables definidas por el usuario,    ³
//³ identificando las variables públicas del sistema utilizadas en el código ³
//³ Incluido por el asistente de conversión del AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("LTIENEBANCO,CALIASANT,NORDANT,NPOSDOC,NPOSBCOCHQ,NPOSMOEDA")
SetPrvt("NPOSAGECHQ,NPOSCTACHQ,NPOSBCODEP,NPOSAGEDEP,NPOSCTADEP,NPOSVALOR")
SetPrvt("NPOSNUM,NPOSCLI,NPOSLOJA,NA,LRET,LRET1")
SetPrvt("LRET2,LRET3,LRETURN,ACOLS,ATOTRECEB,")
SetPrvt("CRECIBO,CTIPODOC,CPREFIXO,CNUMERO")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tomar las posiciones en el aCols necesarias para validaer.    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lTieneBanco	:=	.T.
cAliasAnt:=Alias()
nOrdAnt	:=IndexOrd()
nPosDoc		:=	0
nPosBcoChq	:=	0
nPosMOEDA 	:=	0
nPosAgeChq	:=	0
nPosCtaChq	:=	0
nPosBcodEP 	:=	0
nPosAgeDep	:=	0
NPosCtaDep	:=	0
nPosValor	:=	0
nPosNum		:=	0
nPosCli		:=	0
nPosLoja		:=	0
paramixb := cChamada

For nA:=1 To Len(aHeader)
	Do case
		Case Alltrim(aHeader[nA][2])=="EL_MOEDA"
			nPosMoeda	:=nA
		Case Alltrim(aHeader[nA][2])=="EL_TIPODOC"
			nPosDoc		:=nA
		Case Alltrim(aHeader[nA][2])=="EL_BCOCHQ"
			nPosBcoChq	:=nA
		Case Alltrim(aHeader[nA][2])=="EL_AGECHQ"
			nPosAgeChq	:=nA
		Case Alltrim(aHeader[nA][2])=="EL_CTACHQ"
			nPosCtaChq	:=nA
		Case Alltrim(aHeader[nA][2])=="EL_BANCO"
			nPosBcodEP 	:=nA
		Case Alltrim(aHeader[nA][2])=="EL_AGENCIA"
			nPosAgeDep	:=nA
		Case Alltrim(aHeader[nA][2])=="EL_CONTA"
			nPosCtaDep	:=nA
		Case Alltrim(aHeader[nA][2])=="EL_VALOR"
			nPosValor := nA
		Case Alltrim(aHeader[nA][2])=="EL_NUMERO"
			nPosNum	:=nA
	EndCase
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se e permitido excluir registros do Pre-Recibo, somente     ³
//³ es possivel qdo o Saldo e Valor são iguais além da Situacao for "0"	 ³
//³ Ejemplo: E1_SALDO==E1_VALOR .and. E1_SITUACA $ "0 "					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aCols[n][Len(aHeader)+1]
	cNumero  := aCols[n][ASCAN(aHeader,{|X| Alltrim(X[2])=="EL_NUMERO"})]
	cTipoDoc := aCols[n][ASCAN(aHeader,{|X| Alltrim(X[2])=="EL_TIPODOC"})]
	cPrefixo := Space(Len(SEL->EL_PREFIXO)) 
	dbSelectArea("SEL")
	dbSetOrder(1)
	If ! dbSeek( xFilial("SEL")+cRecibo+cTipoDoc+cPrefixo+cNumero )
		dbSelectArea("SE1")
		dbSetOrder(1)
		If dbSeek(xFilial("SE1")+SEL->EL_PREFIXO+SEL->EL_NUMERO+SEL->EL_PARCELA+SEL->EL_TIPODOC)
			If SE1->E1_VALOR <> SE1->E1_SALDO .and. ! SE1->E1_SITUACA $ "0 "
			   MsgStop(OemToAnsi(STR0048)) //"El registro no puede ser cancelado pues ya fue depositado."
   			   aCols[n][Len(aHeader)+1] := .F.
			EndIf
		EndIf	
    EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Compor o valor Total de Recebimentos, a variavel e considerada na   ³
//³ Fa087Aplica do FINA087.											    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTotReceb := 0
For nI := 1 To Len(aCols)
	nTotReceb += aCols[nI][nPosValor]
Next nI

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validar si es cheque que tenga sus datos de banco/agencia/cuenta    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet	:=.T.
lRet1	:=.T.
lRet2	:=.T.
lRet3	:=.T.
lReturn:=.T.
If !aCols[n][Len(aHeader)+1]
	If ( aCols[n][nPosDoc]$"CH|TF")
		Do case
			Case Empty(aCols[n][nPosBcoChq])
				lRet	:= .F.
			Case Empty(aCols[n][nPosAgeChq])
				lRet	:= .F.
		EndCase
	EndIf
	If (aCols[n][nPosValor])<=0
		lRet2	:= .F.
	Endif
	If ( Empty(aCols[n][nPosNum]))
		lRet3	:=.F.
	Endif
	
	If !( lRet.And.lRet2.and.lRet3 )
		Help("",1,"A11002")
		lReturn:=.F.
	EndIf
	If ( aCols[n][nPosDoc]$"CH|TF").And.lReturn
		If aCols[n][nPosBcoDep]=="CRT".And.Empty(aCols[n][nPosAgeDep]).And.Empty(aCols[n][nPosCtaDep])
			aCols[n][nPosBcoDep]	:=	Space(3)
		Endif
	ElseIf ( aCols[n][nPosDoc]$"EF").And.lReturn
		DbSelectArea("SA6")
		DbSetOrder(1)
		If !DbSeek(xFilial("SA6")+aCols[n][nPosBcoDep]+aCols[n][nPosAgeDep]+aCols[n][nPosCtaDep])
			lReturn:=.F.
			Help("",1,"FA100BCO")
		Endif
	Endif
Endif
aTotReceb:={}
For nA:=1  to ContaMoeda()
	Aadd(aTotReceb,0.00)
Next

//se for chamada pelo TudoOk
If ParamIxb == "T"
	If lReturn
		SA6->(DbSetOrder(1))
		For nA:=1  to Len(aCols)
			If !aCols[nA][Len(aHeader)+1]
				aTotReceb[VAL(aCols[nA][nPosMoeda])]:=	aTotReceb[VAL(aCols[nA][nPosMoeda])] + aCols[nA][nPosValor]
				
				lTieneBanco	:=	lTieneBanco.And.SA6->(DbSeek(xFilial("SA6")+aCols[n][nPosBcoDep]+aCols[n][nPosAgeDep]+aCols[n][nPosCtaDep]))
				
			Endif
		Next
	Endif
	
	DbSelectArea("SA6")
	DbSetOrder(1)
	If !lTieneBanco
		lReturn:=.F.
		DEFINE MSDIALOG oDlgBanco FROM  260,240 To 368,559 TITLE OemToAnsi(STR0049) PIXEL //"Atenci¢n !"
		@ 1,3 To 50,113  PIXEL
		@ 08,7 Say OemToAnsi(STR0050) Size 100,8      PIXEL //"Banco/s de Dep¢sito no ingresado/s, si"
		@ 19,7 Say OemToAnsi(STR0051) Size 100,8    PIXEL //"decide dejarlo/s vac¡o/s, deber  hacer una"
		@ 30,7 Say OemToAnsi(STR0052) Size 100,8     PIXEL //"transferencia al Banco para su posterior"
		@ 41,7 Say OemToAnsi(STR0053) Size 100,8 PIXEL //"Cobro."
		Define SBUTTON FROM 10,119 TYPE 1 ACTION Fa097OkJane(oDlgBanco) ENABLE OF oDlgBanco PIXEL
		Define SBUTTON FROM 30,119 TYPE 2 ACTION (oDlgBanco:End()) ENABLE OF oDlgBanco PIXEL
		ACTIVATE MSDIALOG oDlgBanco CENTERED
		
		aCols[n][nPosBcoDep]	:=	"   "
		aCols[n][nPosAgeDep]	:=	Space(5)
		aCols[n][nPosCtaDep]	:=	Space(10)
	Endif
EndIf
dbSelectArea(cAliasAnt)
dbSetOrder(nOrdAnt)
@ 15,100 SAY nValRec   Picture"@E 999,999,999.99"
Return(lReturn)

Function Fa097OkJane(oDlgBanco)
lReturn	:=	.T.
oDlgBanco:End()
Return
Function Fa097CriaE1()
If ( SEL->EL_TIPODOC$"CH|TF")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gerar so moviemnatacao no SE1                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock("SE1",.T.)
	SE1->E1_FILIAL  :=      xFilial("SE1") //SEL->EL_FILIAL
	SE1->E1_RECIBO  :=      SEL->EL_RECIBO
	SE1->E1_PREFIXO:= SEL->EL_PREFIXO
	SE1->E1_NUM             := SEL->EL_NUMERO
	SE1->E1_PARCELA:= SEL->EL_PARCELA
	SE1->E1_TIPO   := SEL->EL_TIPODOC
	SE1->E1_PORTADO:= SEL->EL_BANCO
	SE1->E1_AGEDEP := SEL->EL_AGENCIA
	SE1->E1_CONTA  := SEL->EL_CONTA
	SE1->E1_BCOCHQ := SEL->EL_BCOCHQ
	SE1->E1_AGECHQ := SEL->EL_AGECHQ
	SE1->E1_CTACHQ := SEL->EL_CTACHQ
	SE1->E1_EMISSAO:= SEL->EL_EMISSAO
	SE1->E1_EMIS1   := SEL->EL_DTDIGIT
	SE1->E1_VENCREA:= DATAVALIDA(SEL->EL_DTVCTO)
	SE1->E1_VENCTO := SEL->EL_DTVCTO
	SE1->E1_VENCORI:= SEL->EL_DTVCTO
	SE1->E1_NATUREZ:= SEL->EL_NATUREZ
	SE1->E1_MOEDA   := Val(SEL->EL_MOEDA)
	SE1->E1_CLIENTE:=       SEL->EL_CLIENTE
	SE1->E1_LOJA   :=       SEL->EL_LOJA
	SE1->E1_VALOR  :=       SEL->EL_VALOR
	SE1->E1_SALDO  :=       SEL->EL_VALOR
	//SE1->E1_NOMCLI := subs(cNomeCli,1,15)
	
	If (Empty(SEL->EL_BANCO).And.Empty(SEL->EL_CONTA).And.Empty(SEL->EL_AGENCIA).Or.;
		SEL->EL_BANCO $ GetNewPar("MV_CARTEIR",""))
		SE1->E1_SITUACA:=       "0"
	Else
		SE1->E1_SITUACA:=       "1"
	Endif
	
	SE1->E1_ORIGEM  :=      "FINA040" //"FINA097"
	SE1->E1_VLCRUZ  :=      SEL->EL_VLMOED1
	SE1->E1_STATUS  :=      "A"
	MsUnlock()
	
Elseif (SEL->EL_TIPODOC=="EF" )
	RecLock("SE5",.T.)
	SE5->E5_FILIAL    := xFilial("SE5") //SEL->EL_FILIAL
	SE5->E5_RECPAG    := "R"
	SE5->E5_HISTOR    := "Cobrado por recibo "+cRecibo
	SE5->E5_DTDIGIT   := dDataBase
	SE5->E5_DATA      := dDataBase
	SE5->E5_NATUREZ   := cNatureza
	SE5->E5_TIPODOC   := "VL"
	SE5->E5_PREFIXO   := SEL->EL_PREFIXO
	SE5->E5_NUMERO    := SEL->EL_NUMero
	SE5->E5_PARCELA   := SEL->EL_PARCELA
	SE5->E5_CLIFOR    := SEL->EL_CLIENTE
	SE5->E5_LOJA      := SEL->EL_LOJA
	SE5->E5_BENEF     := SE1->E1_NOMCLI
	SE5->E5_VLMOED2   := SEL->EL_VALOR
	SE5->E5_ORDREC    := SEL->EL_RECIBO
	SE5->E5_TIPO      := SEL->EL_TIPODOC
	SE5->E5_moeda     := SEL->EL_moeda
	SE5->E5_VALOR     := SEL->EL_VLMOED1
	SE5->E5_BANCO      := SEL->EL_BANCO
	SE5->E5_AGENCIA   := SEL->EL_AGENCIA
	SE5->E5_CONTA     := SEL->EL_CONTA
	SE5->E5_VENCTO    := SEL->EL_DTVCTO
	SE5->E5_DTDISPO   := SEL->EL_DTVCTO
	SE5->E5_SEQ       := PadL("1",TamSX3("E5_SEQ")[1],"0")
	SE5->E5_LA        := "S"
	MsUnlock()
EndIf
Return
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Fa097dbNew ³ Autor ³ Lucas               ³ Data ³ 29.11.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valicacion para solo dejar modificar los datos nuevos en la³±±
±±³          ³ aplicacion de un PRE-RECIBO.                   			  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Fa097dbNew()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ FINA097 - Pre-Recibo                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fa097dbNew()

SetPrvt("LRET,NPOSBCO,")

lRet	:=	.T.
nPosBco	:=	ASCAN(aHeader,{|x| Alltrim(X[2])=="EL_BANCO"})
If Type("nLenOrig") #"U" .And. Type("n") # "U"
	If n<=nLenOrig.And.!(Subs(ReadVar(),7,LEN(ReadVar())-6)$"OBSBCO").And.;
		!(ALLTRIM(ReadVar())=="M->EL_BANCO".And.IIF(nPosBco==0,.F.,Empty(aCols[n][nPosBco])))
		MsgStop("No podr  modificar el campo "+SUBS(readvar(),4,11)+CHR(13)+CHR(10)+;
		"si fue ingresado en un PRE-RECIBO. "+CHR(13)+CHR(10)+CHR(13)+CHR(10)+;
		"Seleccione Pre-Recibo->>Modificar")
		lRet:=.F.
	Endif
Endif
Return( lRet )
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Fa097AtuaSE1 ³ Autor ³ BRUNO SOBIESKI        ³ Data ³ 20.01.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Actualizar los titulos del cuentas a Recibir.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
Uso       ³ RCBO019                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fa097AtuaSE1()

cAliasAnt:=ALIAS()
nOrderAnt:=IndexOrd()

DbSelectArea("SE1")
DbSetOrder(1)
DbSeek(xFilial("SE1")+SEL->EL_PREFIXO+SEL->EL_NUMERO+SEL->EL_PARCELA;
+SEL->EL_TIPO+SEL->EL_CLIENTE+SEL->EL_LOJA,.F.)

If FOUND()
	RecLock("SE1",.F.)
	If SEL->EL_TIPODOC=="TB"
		Replace E1_RECIBO       WITH SPACE(6)
		Replace E1_SALDO                With (E1_SALDO + SEL->EL_VALOR)
		If E1_RECIBO==SEL->EL_RECIBO
			Replace E1_BAIXA With Dtoc("")
		Endif
	Else
		SE1->(DbDelete())
	Endif
	MsUnLock()
Endif

DbSelectArea(cAliasAnt)
DbSetOrder(nOrderant)

Return


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Fa097DelSE5  ³ Autor ³ BRUNO SOBIESKI        ³ Data ³ 20.01.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Borrar los movimientos en SE5.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ RCBO019                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fa097DelSE5()

cAliasAnt:=ALIAS()
nOrderAnt:=IndexOrd()

DbSelectArea("SE5")
dBSetOrder(8)
DbSeek(xFilial("SE5")+TRB0->NUMERO)

Do While (xFilial("SE5")==E5_FILIAL.And.TRB0->NUMERO==E5_ORDREC)
	If E5_RECPAG=="R"
		RecLock("SE5",.F.)
		DbDelete()
		MsUnLock()
	Endif
	DbSkip()
EndDo
DbSelectArea(cAliasAnt)
DbSetOrder(nOrderant)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Ana Paula N. Silva     ³ Data ³22/11/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados     ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
Local aRotina := {  { OemToAnsi(STR0010)    ,'FA097Pesq()'  ,0 ,1},; //"Buscar"
{ OemToAnsi(STR0011),'FA097Visual()',0 ,2},; //"Visualizar"
{ OemToAnsi(STR0012)   ,'FA097Aplic()' ,0 ,1},; //"Aplicar"
{ OemToAnsi(STR0013)   ,'FA097Inclui()' ,0 ,3},; //"Incluir"
{ OemToAnsi(STR0014) ,'FA097Alter()' ,0 ,1},; //"Modificar"
{ OemToAnsi(STR0015)  ,'FA097Cancel()',0 ,1} } //"Cancelar"

Return(aRotina)
