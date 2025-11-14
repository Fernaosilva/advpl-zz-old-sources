#Include	"SM1M270.ch"
#Include	"PROTHEUS.Ch"   
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ SM1M270  ³ Autor ³ Bianca Massarotto     ³ Data ³ 27/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Emite boleto dos titulos de Cobranca                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SM1M270()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM1M270( nCallOpcx,cBanco,cAgencia,cConta, cContrato )


Local	cSetFilter	:= SE1->(DBFILTER())
Local nSavRec		:= SE1->(RecNo())
Local cAlias		:= "SE1"
Local cFiltro  	:= ""
Local cIndex		:= ""
Local nLimite		:= 0
Local nOpcA			:= 0
Local lInverte		:= .F.
Local aCpos			:= {}
Local bWhile
Local bOk1
Local bOk2
Local bOk3
Local oDlg, oMeter           
Local nTamCont		:= 0
Private aAreaSEN		:= SEN->(GetArea())
Private aAreaSE4		:= SE4->(GetArea())
Private aAreaSX5		:= SX5->(GetArea())
Private aAreaSA1		:= SA1->(GetArea())
Private cChave		:= ""
Private cMarca		:= GetMark(,"SE1","E1_MARCA")
Private cContUlt  := Padl(Alltrim(cContrato),7,"0")

Aadd( aCpos, { "E1_MARCA"		,, " "			, "@!"  } )
Aadd( aCpos, { "E1_NUM"  		,, STR0001		, PesqPict("SE1","E1_NUM" ) } )			//"Numero"
Aadd( aCpos, { "E1_PARCELA"	,, STR0002 		, PesqPict("SE1","E1_PARCELA" ) } )		//"Parcela"
Aadd( aCpos, { "E1_PESSOA"		,, STR0003		, PesqPict("SE1","E1_PESSOA" ) } )		//"Pessoa"
Aadd( aCpos, { "E1_NOME"		,, STR0004		, PesqPict("SE1","E1_NOME" ) } )			//"Nome"
Aadd( aCpos, { "E1_SERIE"		,, STR0005  	, PesqPict("SE1","E1_SERIE" ) } )		//"Serie"
Aadd( aCpos, { "E1_EMISSAO"	,, STR0006	  	, PesqPict("SE1","E1_EMISSAO" ) } )		//"Emissao"
Aadd( aCpos, { "E1_VENCTO"		,, STR0007		, PesqPict("SE1","E1_VENCTO" ) } )		//"Vencimento"
Aadd( aCpos, { "E1_VENCREA"	,, STR0008		, PesqPict("SE1","E1_VENCREA" ) } )		//"Vencto Real"
Aadd( aCpos, { "E1_VALOR"		,, STR0009		, PesqPict("SE1","E1_VALOR" ) } )		//"Valor"
Aadd( aCpos, { "E1_SALDO"		,, STR0010		, PesqPict("SE1","E1_SALDO" ) } )		//"Saldo"

bWhile := { || !Eof() .And. SE1->E1_FILIAL == xFilial("SE1")}


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Filtra o arquivo                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "SE1" )
cChave  := IndexKey()
//cFiltro := 'E1_LOCIMP == "1" .and. E1_SALDO > 0 .and. E1_VENCREA >= dDataBase() .and. '
/*
cFiltro := 'E1_LOCIMP == "1" .and. E1_SALDO > 0 .and. '
cFiltro += '!Empty(E1_CART) .and. !Empty(E1_ESPEC) .and. !Empty(E1_NUMBCO) '
*/
cFiltro := 'E1_LOCIMP == "1" .and. E1_SALDO > 0 .and. '
cFiltro += '!Empty(E1_CART) .and. !Empty(E1_ESPEC) .and. !Empty(E1_NUMBCO) .and.'
cFiltro += 'E1_BANCO = "' + cBanco + '" .and. '
cFiltro += 'E1_AGENCIA = "' + cAgencia + '" .and. '
cFiltro += 'E1_CONTA = "' + cConta + '" .And. E1_FILIAL == "'+xFilial("SE1")+'"'
cIndex := CriaTrab( Nil,.F. )
IndRegua( "SE1",cIndex,cChave,,cFiltro,STR0011 ) //"Selecionando Registros..."
dbSetOrder( 1 )
dbGoTop()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz o calculo automatico de dimensoes de objetos     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize := MSADVSIZE()
DEFINE MSDIALOG oDlg TITLE STR0012 From aSize[7],00 To aSize[6],aSize[5] PIXEL //"Impressao de Boletos"oDlg:lMaximized := .T.

/////////////
// MarkBrowse
oMark:= MsSelect():New( cAlias,"E1_MARCA","!E1_SALDO",aCpos,@lInverte,@cMarca,{ 15,oDlg:nLeft,oDlg:nBottom,oDlg:nRight },,,,{ || M270Inverte(cMarca) } )
oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT // Somente Interface MDI
oMark:oBrowse:lhasMark = .T.
oMark:oBrowse:lCanAllmark := .T.
//oMark:oBrowse:bAllMark := { || M270Inverte(cMarca) }
oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
oMark:oBrowse:Refresh(.T.)
// MarkBrowse
/////////////

bOk1 := { || lVldAD := .T. }
bOk2 := { || nOpca := 1,oDlg:End() }
bOk3 := { || MsgAlert( STR0013 ) }

ACTIVATE MSDIALOG oDlg ON INIT ( EnchoiceBar( oDlg,	{ || ( Eval( bOk1 ), IIf( lVldAd, Eval( bOk2 ), Eval( bOk3 ) ) ) },{|| nOpca := 2,oDlg:End()},,)) CENTER

If nOpcA == 2							// Redigita / Abandona
	dbSelectArea( "SE1" )
	dbSeek(xFilial("SE1"))
	While !EOF() .And. SE1->E1_FILIAL == xFilial("SE1")
		MsUnlock()
		dbSkip()
	Enddo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura os indices                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea( "SE1" )
	dbSetOrder( 1 )
	dbGoTop()
	RetIndex( "SE1" )
	If !Empty( cIndex )
		Ferase( cIndex+OrdBagExt() )
	Endif
	
	dbSelectArea( "SE1" )
	// Restaura o filtro
	Set Filter To &cSetFilter
	dbSetOrder( 1 )
ElseIf nOpcA == 1							// Confirma
	Processa( { ||M270ImpBol(cContUlt) } )
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura os indices                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "SE1" )
dbSetOrder( 1 )
dbGoTop()
RetIndex( "SE1" )
If !Empty( cIndex )
	Ferase( cIndex+OrdBagExt() )
Endif

dbSelectArea( "SE1" )
// Restaura o filtro
Set Filter To &cSetFilter
dbSetOrder( 1 )

If nSavRec > 0
	dbGoTo( nSavRec )
Endif

RestArea(aAreaSEN)
RestArea(aAreaSE4)
RestArea(aAreaSA1)
RestArea(aAreaSX5)
	
Return
	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M270DBEVA ³ Autor ³ Bianca Massarotto     ³ Data ³ 27/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Trata o dbeval para marcar e desmarcar item                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ M270DBEVA(ExpN1,ExpD1,ExpD2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Limite de valor para marcar titulos                ³±±
±±³          ³ ExpD1 = Data de vencimento inicial a considerar            ³±±
±±³          ³ ExpD2 = Data de vencimento final a considerar              ³±±
±±³          ³ ExpN1 = Verifica se titulo entrara marcado ou nao          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M270DbEva(nLimite)

DbSelectArea("SE1")
dbSeek(xFilial("SE1"))
While !Eof() .And. SE1->E1_FILIAL == xFilial("SE1")
	If SE1->(MsRLock())
		SE1->E1_MARCA := cMarca
	Endif
	DbSkip()
End
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M270Inver ³ Autor ³ Bianca Massarotto     ³ Data ³ 27/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inverte as marcacoes do arquivo SE1                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M270Inverte(cMarca,lTudo)
Local nReg := SE1->(Recno())
Local lBxTit := .T.
Default lTudo := .T.

dbSelectArea("SE1")
dbSeek(xFilial("SE1"))

While !Eof() .And. SE1->E1_FILIAL == xFilial("SE1")
	If SE1->(MsRLock())
		IF AllTrim(E1_MARCA) == cMarca
			SE1->E1_MARCA := "  "
			SE1->(MsUnlock())
		Else
			lBxTit := .T.
			SE1->E1_MARCA := cMarca
			If !lBxTit
				SE1->E1_MARCA := "  "
				SE1->(MsUnlock())
			Endif
		Endif
		If !lTudo
			Exit
		Endif
	Endif
	dbSkip()
Enddo

SE1->(dbGoto(nReg))
oMark:oBrowse:Refresh(.t.)
Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ImpBoleto ³ Autor ³ Bianca Massarotto     ³ Data ³ 27/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Imprime boleto Santander                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M270ImpBol(cContUlt)
Local oBrush
Local oFont1, oFont2, oFont3, oFont4, oFont5
Local nCopias	:= 1
Local nTipo    := 3
Local nSaida   := 1
Local nI			:= 0
Local nX			:= 0
Local nLin		:= 0
Local nICo		:= 0
Local nFCo		:= 0
Local cOpera   := '1'
Local nAjusHor := 0
Local nAjusVer := 0 
Local aMsgSac	:= {}
Local aMsgFCom	:= {}

Private oPrint

//TFont():New( <cName>,<nWidth>, <nHeight>, <.from.>, <.bold.>, nEscapement,,nWeight,.italic., <.underline.>,,,,,, <oDevice> )
oFont1     := TFont():New( 'Times New Roman', 15,  15 , .T., .T., 5, .T., 5, .F., .F. )
oFont2 	  := TFont():New( 'Arial'          , 12,  12 , .T., .T., 5, .T., 5, .F., .F. )
oFont3     := TFont():New( 'Arial'          ,  9,   9 , .T., .T., 5, .T., 5, .F., .F. )
oFont4     := TFont():New( 'Arial'          ,  8,   8 , .T., .F., 5, .T., 5, .F., .F. )
oFont5     := TFont():New( 'Courier New'    ,  9,   9 , .T., .F., 5, .T., 5, .F., .F. )
oFont6     := TFont():New( 'Courier New'    ,  8,   6 , .T., .F., 5, .T., 5, .F., .F. )

oPrint := TMSPrinter():New( STR0014 )
oPrint:SetPortrait()


dbSelectArea( "SE1" )
SE1->(dbSeek(xFilial("SE1")))
ProcRegua(SE1->(LastRec()))
While !SE1->( Eof() ) .And. SE1->E1_FILIAL == xFilial("SE1")
cChave := &(IndexKey())
	If AllTrim(SE1->E1_MARCA) == cMarca
		IncProc()
		oPrint:StartPage()

		cCedente := ALLTRIM(CompanyInfo("Company")) + " - CNPJ/CPF: " + ALLTRIM(CompanyInfo("M0_CNPJ"))
		cVencto	:= DtoC( SE1->E1_VENCREA )
		cSacado	:= ALLTRIM(SE1->E1_NOME)
		cNumDoc	:= ALLTRIM(SE1->E1_SEUNUM)
		cNumBco	:= M270NroBco()
		cCodBar	:= M270CdBar("A")
		cCodBr2	:= M270CdBar("B")
		cValor	:= Transform( SE1->E1_SALDO , "@E 99999999999999.99" )
		cMsgSac  := ALLTRIM(SE1->E1_MSGSAC)
		cMsgFCom := ALLTRIM(SE1->E1_MSGFCOM)
		cSacAval	:= ALLTRIM(SE1->E1_SACADO)
		cCNPJ		:= ALLTRIM(SE1->E1_CGC)
		cBanco 	:= SE1->E1_BANCO
		cAgenc	:= SE1->E1_AGENCIA
		cConta	:= SE1->E1_CONTA
	//	cCodCed	:= Posicione( "SA6" , 1 , cBanco+cAgenc+cConta , "A6_CEDENTE" )
 		cCodCed	:= cContUlt
		cDVAg		:= Posicione( "SA6" , 1 , cBanco+cAgenc+cConta , "A6_DVAGE" )
		cCplAg	:= IIf( Alltrim(cDVAg) != "" , "-"+cDVAg+" / "+cCodCed , " / "+cCodCed )
		cAgencia := Alltrim(cAgenc) + cCplAg
		cEmissao	:= DtoC(SE1->E1_EMISSAO)
		cEspec	:= Left( Posicione( "SX5" , 1 , "61" + SE1->E1_ESPEC , "X5_DESCRI" ) , 2 )
		cAceite	:= "N"
		If SE1->E1_CART == "1"
			cCart := "102 - COBRANCA SIMPLES"
		ElseIf SE1->E1_CART == "2"
			cCart := "101 - RAPIDA COM REGISTRO"
		ElseIf SE1->E1_CART == "3"
			cCart := "103 - PENHOR COM REGISTRO"
		EndIf
		cMoeda	:= "REAL"		
		cMsgFCom := ALLTRIM( SE1->E1_MSGFCOM )
		cEndSac	:= ALLTRIM( Posicione( "SA1" , 1 , SE1->E1_PESSOA , "A1_END" ) )
		cBaiSac	:= ALLTRIM( Posicione( "SA1" , 1 , SE1->E1_PESSOA , "A1_BAIRRO" ) )
		cCEPSac	:= ALLTRIM( Posicione( "SA1" , 1 , SE1->E1_PESSOA , "A1_CEP" ) )
		cCEPSac	:= Left( cCEPSac , 5 ) + "-" + Right(cCEPSac , 3 )
		cCidSac	:= ALLTRIM( Posicione( "SA1" , 1 , SE1->E1_PESSOA , "A1_MUN" ) )
		cEstSac	:= ALLTRIM( Posicione( "SA1" , 1 , SE1->E1_PESSOA , "A1_EST" ) )
		cCidEst	:= cCidSac + " / " + cEstSac

		// Logo   
		nAjusVer := 0
		oPrint:SayBitmap( 0100 + nAjusVer, 0100 + nAjusHor, 'BSB01.BMP', 0475, 0090 )
		oPrint:SayBitmap( 0625 + nAjusVer, 0100 + nAjusHor, 'BSB02.BMP', 2120, 0500 )
		nAjusVer := 340
		oPrint:SayBitmap( 1685 + nAjusVer, 0100 + nAjusHor, 'BSB01.BMP', 0475, 0090 )
		
		// Linhas Horizontais
		nAjusVer := 0
  		oPrint:Line( 0195 + nAjusVer, 0080 + nAjusHor, 0195 + nAjusVer, 2290 + nAjusHor )
  		oPrint:Line( 0340 + nAjusVer, 0080 + nAjusHor, 0340 + nAjusVer, 2290 + nAjusHor )
  		oPrint:Line( 0430 + nAjusVer, 0080 + nAjusHor, 0430 + nAjusVer, 2290 + nAjusHor )
  		oPrint:Line( 0520 + nAjusVer, 0080 + nAjusHor, 0520 + nAjusVer, 2290 + nAjusHor )
		nAjusVer := 340
  		oPrint:Line( 1260 + nAjusVer, 0080 + nAjusHor, 1260 + nAjusVer, 2290 + nAjusHor )
  		oPrint:Line( 1500 + nAjusVer, 0080 + nAjusHor, 1500 + nAjusVer, 2290 + nAjusHor )
  		oPrint:Line( 1780 + nAjusVer, 0080 + nAjusHor, 1780 + nAjusVer, 2290 + nAjusHor )
  		oPrint:Line( 1870 + nAjusVer, 0080 + nAjusHor, 1870 + nAjusVer, 2290 + nAjusHor )
  		oPrint:Line( 1960 + nAjusVer, 0080 + nAjusHor, 1960 + nAjusVer, 2290 + nAjusHor )
  		oPrint:Line( 2050 + nAjusVer, 0080 + nAjusHor, 2050 + nAjusVer, 2290 + nAjusHor )
  		oPrint:Line( 2140 + nAjusVer, 0080 + nAjusHor, 2140 + nAjusVer, 2290 + nAjusHor )
  		oPrint:Line( 2230 + nAjusVer, 1775 + nAjusHor, 2230 + nAjusVer, 2290 + nAjusHor )
  		oPrint:Line( 2320 + nAjusVer, 1775 + nAjusHor, 2320 + nAjusVer, 2290 + nAjusHor ) 
  		oPrint:Line( 2410 + nAjusVer, 1775 + nAjusHor, 2410 + nAjusVer, 2290 + nAjusHor )
  		oPrint:Line( 2500 + nAjusVer, 1775 + nAjusHor, 2500 + nAjusVer, 2290 + nAjusHor )
  		oPrint:Line( 2590 + nAjusVer, 0080 + nAjusHor, 2590 + nAjusVer, 2290 + nAjusHor )
  		oPrint:Line( 2810 + nAjusVer, 0080 + nAjusHor, 2810 + nAjusVer, 2290 + nAjusHor )

		nLin := 1630
		nICo := 0080
		For nX := 1 to 30
			nFCo := nICo + 50
 			oPrint:Line( nLin + nAjusVer, nICo + nAjusHor, nLin + nAjusVer, nFCo + nAjusHor )
 			nICo := nFCo + 25
 		Next nI

		nLin := 3065
		nICo := 0080
		For nX := 1 to 123
			nFCo := nICo + 10
 			oPrint:Line( nLin + nAjusVer, nICo + nAjusHor, nLin + nAjusVer, nFCo + nAjusHor )
 			nICo := nFCo + 8
 		Next nI

		// Linhas Verticais
		nAjusVer := 0
  		oPrint:Line( 0100 + nAjusVer, 0625 + nAjusHor, 0195 + nAjusVer, 0625 + nAjusHor )
  		oPrint:Line( 0100 + nAjusVer, 0840 + nAjusHor, 0195 + nAjusVer, 0840 + nAjusHor )
  		oPrint:Line( 0340 + nAjusVer, 1775 + nAjusHor, 0520 + nAjusVer, 1775 + nAjusHor )
  		oPrint:Line( 0430 + nAjusVer, 0775 + nAjusHor, 0520 + nAjusVer, 0775 + nAjusHor )
	   	oPrint:Line( 0430 + nAjusVer, 1276 + nAjusHor, 0520 + nAjusVer, 1276 + nAjusHor )
	   	nAjusVer := 340
  		oPrint:Line( 1675 + nAjusVer, 0625 + nAjusHor, 1780 + nAjusVer, 0625 + nAjusHor )
  		oPrint:Line( 1675 + nAjusVer, 0840 + nAjusHor, 1780 + nAjusVer, 0840 + nAjusHor )
  		oPrint:Line( 1780 + nAjusVer, 1775 + nAjusHor, 2590 + nAjusVer, 1775 + nAjusHor )
  		oPrint:Line( 1960 + nAjusVer, 0405 + nAjusHor, 2050 + nAjusVer, 0405 + nAjusHor )
  		oPrint:Line( 1960 + nAjusVer, 0785 + nAjusHor, 2140 + nAjusVer, 0785 + nAjusHor )
  		oPrint:Line( 1960 + nAjusVer, 1150 + nAjusHor, 2050 + nAjusVer, 1150 + nAjusHor )
  		oPrint:Line( 1960 + nAjusVer, 1355 + nAjusHor, 2050 + nAjusVer, 1355 + nAjusHor )
  		oPrint:Line( 2050 + nAjusVer, 0635 + nAjusHor, 2140 + nAjusVer, 0635 + nAjusHor )
  		oPrint:Line( 2050 + nAjusVer, 1276 + nAjusHor, 2140 + nAjusVer, 1276 + nAjusHor )
		
		//Texto Recibo do Sacado                 
		nAjusVer := 0
		oPrint:Say( 0120 + nAjusVer, 0695 + nAjusHor, STR0015		, oFont1,,,, 0  )//"033"
		oPrint:Say( 0120 + nAjusVer, 1795 + nAjusHor, STR0016		, oFont2,,,, 0  )//"2a. VIA"
		oPrint:Say( 0122 + nAjusVer, 1965 + nAjusHor, STR0017		, oFont3,,,, 0  )//"Recibo do Sacado"
		oPrint:Say( 0350 + nAjusVer, 0100 + nAjusHor, STR0018		, oFont4,,,, 0  )//"Cedente"
		oPrint:Say( 0350 + nAjusVer, 1790 + nAjusHor, STR0019		, oFont4,,,, 0  )//"Vencimento"
		oPrint:Say( 0430 + nAjusVer, 0100 + nAjusHor, STR0020		, oFont4,,,, 0  )//"Sacado"
		oPrint:Say( 0430 + nAjusVer, 0795 + nAjusHor, STR0021		, oFont4,,,, 0  )//"Numero do Documento"
		oPrint:Say( 0430 + nAjusVer, 1295 + nAjusHor, STR0022		, oFont4,,,, 0  )//"Nosso Numero"
		oPrint:Say( 0430 + nAjusVer, 1790 + nAjusHor, STR0023		, oFont4,,,, 0  )//"Valor do Documento"
		oPrint:Say( 0520 + nAjusVer, 0100 + nAjusHor, STR0024		, oFont3,,,, 0  )//"Instrucoes (termo de responsabilidade do cedente)"
		nAjusVer := 340
		oPrint:Say( 1260 + nAjusVer, 1700 + nAjusHor, STR0025		, oFont4,,,, 0  )//"---------- Autenticacao Mecanica ----------"
		oPrint:Say( 1310 + nAjusVer, 0100 + nAjusHor, STR0026		, oFont4,,,, 0  )//"Recebimento atraves do cheque"
		oPrint:Say( 1310 + nAjusVer, 0800 + nAjusHor, STR0027		, oFont4,,,, 0  )//"do Banco"
		oPrint:Say( 1350 + nAjusVer, 0100 + nAjusHor, STR0028		, oFont4,,,, 0  )//"Esta quitacao so tera validade apos pagamento do cheque"
		oPrint:Say( 1390 + nAjusVer, 0100 + nAjusHor, STR0029		, oFont4,,,, 0  )//"pelo banco sacado:"
		oPrint:Say( 1445 + nAjusVer, 0100 + nAjusHor, STR0030		, oFont3,,,, 0  )//"Sacador/Avalista:"
		oPrint:Say( 1445 + nAjusVer, 1650 + nAjusHor, STR0031		, oFont3,,,, 0  )//"CNPJ:"

		//Texto Ficha de Compensacao
		oPrint:Say( 1705 + nAjusVer, 0695 + nAjusHor, STR0015		, oFont1,,,, 0  )//"033"
		oPrint:Say( 1785 + nAjusVer, 0100 + nAjusHor, STR0032		, oFont4,,,, 0  )//"Local de Pagamento"
		oPrint:Say( 1785 + nAjusVer, 1790 + nAjusHor, STR0019		, oFont4,,,, 0  )//"Vencimento"
		oPrint:Say( 1830 + nAjusVer, 0100 + nAjusHor, STR0033		, oFont5,,,, 0  )//"Pagar preferencialmente no Grupo Santander - GC"
		oPrint:Say( 1875 + nAjusVer, 0100 + nAjusHor, STR0018		, oFont4,,,, 0  )//"Cedente"
		oPrint:Say( 1875 + nAjusVer, 1790 + nAjusHor, STR0034		, oFont4,,,, 0  )//"Agencia / Ident.Cedente"
		oPrint:Say( 1960 + nAjusVer, 0100 + nAjusHor, STR0035		, oFont4,,,, 0  )//"Data do Documento"
		oPrint:Say( 1960 + nAjusVer, 0422 + nAjusHor, STR0036		, oFont4,,,, 0  )//"Numero do Documento"
		oPrint:Say( 1960 + nAjusVer, 0795 + nAjusHor, STR0037		, oFont4,,,, 0  )//"Especie do Documento"
		oPrint:Say( 1960 + nAjusVer, 1160 + nAjusHor, STR0038		, oFont4,,,, 0  )//"Aceite"
		oPrint:Say( 1960 + nAjusVer, 1372 + nAjusHor, STR0039		, oFont4,,,, 0  )//"Data do Processamento"
		oPrint:Say( 1960 + nAjusVer, 1790 + nAjusHor, STR0022		, oFont4,,,, 0  )//"Nosso Numero"
		oPrint:Say( 2050 + nAjusVer, 0100 + nAjusHor, STR0040		, oFont4,,,, 0  )//"Carteira"
		oPrint:Say( 2050 + nAjusVer, 0652 + nAjusHor, STR0041		, oFont4,,,, 0  )//"Especie"
		oPrint:Say( 2095 + nAjusVer, 0652 + nAjusHor, STR0042		, oFont5,,,, 0  )//"REAL"
		oPrint:Say( 2050 + nAjusVer, 0795 + nAjusHor, STR0043		, oFont4,,,, 0  )//"Quantidade"
		oPrint:Say( 2050 + nAjusVer, 1282 + nAjusHor, STR0044		, oFont4,,,, 0  )//"Valor"
		oPrint:Say( 2050 + nAjusVer, 1790 + nAjusHor, STR0045		, oFont4,,,, 0  )//"(=) Valor do Documento"
		oPrint:Say( 2140 + nAjusVer, 0100 + nAjusHor, STR0024		, oFont3,,,, 0  )//"Instrucoes (termo de responsabilidade do cedente)"
		oPrint:Say( 2140 + nAjusVer, 1790 + nAjusHor, STR0046		, oFont4,,,, 0  )//"(-) Desconto"
		oPrint:Say( 2230 + nAjusVer, 1790 + nAjusHor, STR0047		, oFont4,,,, 0  )//"(-) Abatimento"
		oPrint:Say( 2319 + nAjusVer, 1790 + nAjusHor, STR0048		, oFont4,,,, 0  )//"(+) Mora"
		oPrint:Say( 2409 + nAjusVer, 1790 + nAjusHor, STR0049		, oFont4,,,, 0  )//"(+) Outros Acrescimos"
		oPrint:Say( 2502 + nAjusVer, 1790 + nAjusHor, STR0050		, oFont4,,,, 0  )//"(=) Valor Cobrado"
		oPrint:Say( 2590 + nAjusVer, 0100 + nAjusHor, STR0020		, oFont3,,,, 0  )//"Sacado"
		oPrint:Say( 2770 + nAjusVer, 0100 + nAjusHor, STR0030		, oFont3,,,, 0  )//"Sacador/Avalista:"
		oPrint:Say( 2770 + nAjusVer, 1650 + nAjusHor, STR0031		, oFont3,,,, 0  )//"CNPJ:"
		oPrint:Say( 2815 + nAjusVer, 1700 + nAjusHor, STR0025		, oFont4,,,, 0  )//"---------- Autenticacao Mecanica ----------"
		oPrint:Say( 3000 + nAjusVer, 1800 + nAjusHor, STR0051		, oFont3,,,, 0  )//"Ficha de Compensacao"
		
		//Dados Recibo do Sacado
		nAjusVer := 0
		oPrint:Say( 0395 + nAjusVer, 0100 + nAjusHor, cCedente	, oFont5,,,, 0  )//"Cedente"
		oPrint:Say( 0395 + nAjusVer, 1790 + nAjusHor, cVencto		, oFont5,,,, 0  )//"Vencimento"
		oPrint:Say( 0475 + nAjusVer, 0100 + nAjusHor, cSacado		, oFont5,,,, 0  )//"Sacado"
		oPrint:Say( 0475 + nAjusVer, 0795 + nAjusHor, cNumDoc		, oFont5,,,, 0  )//"Numero do Documento"
		oPrint:Say( 0475 + nAjusVer, 1295 + nAjusHor, cNumBco		, oFont5,,,, 0  )//"Nosso Numero"
		oPrint:Say( 0475 + nAjusVer, 2250 + nAjusHor, cValor		, oFont5,,,, 1  )//"Valor do Documento"
		If cMsgSac != ""
         
			aMsgSac := QuebraEnter( cMsgSac, 100)		
			nLin := 0570               		
			For nI := 1 To Min( Len( aMsgSac ), 22 )  
				nAjusVer := 0
				aMsgSac[nI] := StrTran(aMsgSac[nI],chr(10),"")                              
				oPrint:Say( nLin + nAjusVer, 0100 + nAjusHor, aMsgSac[nI] , oFont5,,,, 0  )//"Instrucoes Recibo do Sacado"
				nLin += 45
			Next nI
		EndIf
		oPrint:Say( 1445 + nAjusVer, 0400 + nAjusHor, cSacAval	, oFont5,,,, 0  )//"Sacador/Avalista:"
		oPrint:Say( 1445 + nAjusVer, 1775 + nAjusHor, cCNPJ		, oFont5,,,, 0  )//"CNPJ:"

		//Dados Ficha de Compensacao   
		nAjusVer := 340
		oPrint:Say( 1705 + nAjusVer, 0900 + nAjusHor, cCodBar		, oFont2,,,, 0  )//"Cod. Barra"
		oPrint:Say( 1830 + nAjusVer, 1790 + nAjusHor, cVencto		, oFont5,,,, 0  )//"Vencimento"
		oPrint:Say( 1920 + nAjusVer, 0100 + nAjusHor, cCedente	, oFont5,,,, 0  )//"Cedente"
		oPrint:Say( 1920 + nAjusVer, 1790 + nAjusHor, cAgencia	, oFont5,,,, 0  )//"Agencia / Ident.Cedente"
		oPrint:Say( 2005 + nAjusVer, 0100 + nAjusHor, cEmissao	, oFont5,,,, 0  )//"Data do Documento"
		oPrint:Say( 2005 + nAjusVer, 0422 + nAjusHor, cNumDoc		, oFont5,,,, 0  )//"Numero do Documento"
		oPrint:Say( 2005 + nAjusVer, 0795 + nAjusHor, cEspec		, oFont5,,,, 0  )//"Especie do Documento"
		oPrint:Say( 2005 + nAjusVer, 1160 + nAjusHor, cAceite		, oFont5,,,, 0  )//"Aceite"
		oPrint:Say( 2005 + nAjusVer, 1372 + nAjusHor, cEmissao	, oFont5,,,, 0  )//"Data do Processamento"
		oPrint:Say( 2005 + nAjusVer, 1790 + nAjusHor, cNumBco		, oFont5,,,, 0  )//"Nosso Numero"
		oPrint:Say( 2095 + nAjusVer, 0100 + nAjusHor, cCart		, oFont5,,,, 0  )//"Carteira"
		oPrint:Say( 2095 + nAjusVer, 2250 + nAjusHor, cValor		, oFont5,,,, 1  )//"(=) Valor do Documento"
		nAjusVer := 340
		If cMsgFCom != ""

			aMsgFCom := QuebraEnter( cMsgFCom, 40)
			nLin := 2225                            
			For nI := 1 To Min( Len( aMsgFCom ), 3 ) 
			aMsgFCom[nI] := StrTran(aMsgFCom[nI],chr(10),"")                              			
				oPrint:Say( nLin + nAjusVer, 0100 + nAjusHor, aMsgFCom[nI]	, oFont5,,,, 0  )//"Instrucoes Recibo do Sacado"
				nLin += 45			
			Next nI
		EndIf
		oPrint:Say( 2635 + nAjusVer, 0200 + nAjusHor, cSacado		, oFont5,,,, 0  )//"Sacado"
		oPrint:Say( 2680 + nAjusVer, 0200 + nAjusHor, cEndSac		, oFont5,,,, 0  )//"Endereco"
		oPrint:Say( 2680 + nAjusVer, 1400 + nAjusHor, cBaiSac		, oFont5,,,, 0  )//"Bairro"
		oPrint:Say( 2725 + nAjusVer, 0200 + nAjusHor, cCEPSac		, oFont5,,,, 0  )//"CEP"
		oPrint:Say( 2725 + nAjusVer, 0600 + nAjusHor, cCidEst		, oFont5,,,, 0  )//"Cidade/Estado"
		oPrint:Say( 2770 + nAjusVer, 0400 + nAjusHor, cSacAval	, oFont5,,,, 0  )//"Sacador/Avalista:"
		oPrint:Say( 2770 + nAjusVer, 1790 + nAjusHor, cCNPJ		, oFont5,,,, 0  )//"CNPJ:"	

		MSBAR("INT25",27.7,1.7,cCodBr2,oPrint,.F.,,,,1.3,,,,.F.)
			
		oPrint:EndPage()
	EndIf
	SE1->( dbSkip() )
End

oPrint:Preview()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M270CdBar ³ Autor ³ Bianca Massarotto     ³ Data ³ 27/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Gera codigo de barras para boleto                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M270CdBar(cTipo)
Local cModali	:= ""
Local cCodBar	:= ""
Local cGrup1 	:= ""
Local cGrup2 	:= ""
Local cGrup3 	:= ""
Local cGrup4 	:= ""
Local cGrup5 	:= ""
Local cCodBco	:= "033"
Local cMoeda	:= "9"
Local cFixo1	:= "9"
Local cFixo2	:= "0"
Local cFatVcto	:= ""
Local cValor	:= Alltrim(Transform( SE1->E1_SALDO , "@E 99999999.99" ))
Local	cBanco 	:= SE1->E1_BANCO
Local	cAgenc	:= SE1->E1_AGENCIA
Local	cConta	:= SE1->E1_CONTA
//Local	cCodCed	:= Posicione( "SE4" , 1 , cBanco+cAgenc+cConta , "E4_CONTRA" )
Local	cCodCed	:= cContUlt
//Local cNroBco	:= StrZero( Val( SE1->E1_NUMBCO ) , 13 )
Local cNroBco	:= StrZero( Val( SE1->E1_NUMBCO ) , 12 )
Local cCart		:= SE1->E1_CART
Local nTam		:= 0
Local nMult		:= 0
Local nRMult	:= 0
Local nResp		:= 0
Local nNro		:= 0
Local nNro1		:= 0
Local nNro2		:= 0
Local nIndex
//Local cNumBco	:= Alltrim(SE1->E1_NUMBCO)
Local cNumBco	:= StrTran(M270NroBco(),"-","")
Local nRMult9  := 0 // Variável auxiliar para calcular Código verificador grupo

cValor	:= Left( cValor , Len(cValor)-3 ) + Right(cValor,2)
cValor 	:= StrZero(Val(cValor),10)

nVcto 	:= VAL(DtoS(SE1->E1_VENCREA))
cData		:= CtoD("07/10/1997")
nData		:= Val(DtoS(cData))
//;nFatVcto := nVcto - nData
nFatVcto := SE1->E1_VENCREA - cData
cFatVcto := AllTrim(Str(nFatVcto))
ctestef  := SE1->E1_VENCREA
//cFatVcto := Left( Alltrim(cFatVcto) , 4 )

If cCart == "1"
	cModali := "102"
ElseIf cCart == "2"
	cModali := "101"
ElseIf cCart == "3"
	cModali := "201"
Else
	cModali := "000"
EndIf

//Grupo 1 do Codigo de Barras
/*																							//CODIGO ERRADO
cGrup1	:= cCodBco + cMoeda + cFixo1 + StrZero(Val(cCodCed),4)
nTam 		:= Len( cGrup1 )
nMult		:= 1
nRMult	:= 0
nResp		:= 0
While nTam >= 1
	If nMult > 2
		nMult := 1
	EndIf
	nNro	:= Val(SubStr( cGrup1, nTam , 1 ))
	nRMult:= nNro * nMult
	If nRMult > 9
		cAux  := Transform( nResp , "E@ 99" )
		nNro1 := Val( Right( cAux , 1 ) )
		nNro2 := Val( Left(  cAux , 1 ) )
		nRMult:= nNro1 + nNro2
	EndIf
	nResp += nRMult
	nMult += 1
	nTam	-= 1
End
nMod 	:= Mod( nResp , 10 )
nMod 	:= Iif( nMod == 0 , 0 , 10 - nMod )
cMod 	:= Transform( nMod , "@E 9" )
cGrup1+= cMod
*/
cGrup1	:= cCodBco + cMoeda + cFixo1 + Substr(cCodCed,1,4) 
nRMult := 0
For nIndex := 9 To 1 Step -1
	If nIndex%2 == 0
		nMult := 1
	Else         
		nMult := 2
	Endif
	//Obs.: Quando o resultado da multiplicação for > 9, efetuar a soma os dois dígitos. Ex: 9 x 2 = 18, então 1+ 8 = 9
	nRMult9 := (val(substr(cGrup1,nIndex,1))*nMult)
	If nRMult9 > 9
		nRMult += Val(Substr(AllTrim(Str(nRMult9)),2,1))+1
	Else
		nRMult += nRMult9
	EndIf
Next
 
cMod := alltrim(str(10 -(nRMult%10)))

if cMod == "10"
	cMod := "0"
end if      

cGrup1 += cMod

//Grupo 2 do Codigo de Barras
//cGrup2	:= Right(Alltrim(cCodCed),3) + Right(cNumBco,7)
cGrup2	:= Right(Alltrim(cCodCed),3) + Substr(cNumBco,1,7)
/*
nTam 		:= Len( cGrup2 )
nMult		:= 1
nRMult	:= 0
nResp		:= 0
While nTam >= 1
	If nMult > 2
		nMult := 1
	EndIf
	nNro	:= Val(SubStr( cGrup2, nTam , 1 ))
	nRMult:= nNro * nMult
	If nRMult > 9
		cAux  := Transform( nResp , "E@ 99" )
		nNro1 := Val( Right( cAux , 1 ) )
		nNro2 := Val( Left(  cAux , 1 ) )
		nRMult:= nNro1 + nNro2
	EndIf
	nResp += nRMult
	nMult += 1
	nTam	-= 1
End
nMod 	:= Mod( nResp , 10 )
nMod 	:= Iif( nMod == 0 , 0 , 10 - nMod )
cMod 	:= Transform( nMod , "@E 9" )
cGrup2+= cMod
*/       
nRMult := 0
nRMult9 := 0
For nIndex := 10 To 1 Step -1
	If nIndex%2 == 0
		nMult := 2
	Else         
		nMult := 1
	Endif           
	//Obs.: Quando o resultado da multiplicação for > 9, efetuar a soma os dois dígitos. Ex: 9 x 2 = 18, então 1+ 8 = 9
	nRMult9 := (val(substr(cGrup2,nIndex,1))*nMult)
	If nRMult9 > 9
		nRMult += Val(Substr(AllTrim(Str(nRMult9)),2,1))+1
	Else
		nRMult += nRMult9
	EndIf		
Next
cMod := alltrim(str(10 -(nRMult%10)))
if cMod == "10"
	cMod := "0"
end if
cGrup2 += cMod


//Grupo 3 do Codigo de Barras
//cGrup3	:= Left(cNumBco,6) + cFixo2 + cModali
cGrup3	:= Substr(cNumBco,8,6) + cFixo2 + cModali
/*
nTam 		:= Len( cGrup3 )
nMult		:= 1
nRMult	:= 0
nRMult9  := 0
nResp		:= 0
While nTam >= 1
	If nMult > 2
		nMult := 1
	EndIf
	nNro	:= Val(SubStr( cGrup3, nTam , 1 ))
	nRMult:= nNro * nMult
	If nRMult > 9
		cAux  := Transform( nResp , "E@ 99" )
		nNro1 := Val( Right( cAux , 1 ) )
		nNro2 := Val( Left(  cAux , 1 ) )
		nRMult:= nNro1 + nNro2
	EndIf
	nResp += nRMult
	nMult += 1
	nTam	-= 1
End
nMod 	:= Mod( nResp , 10 )
nMod 	:= Iif( nMod == 0 , 0 , 10 - nMod )
cMod 	:= Transform( nMod , "@E 9" )
cGrup3+= cMod
*/
nRMult := 0
For nIndex := 10 To 1 Step -1
	If nIndex%2 == 0
		nMult := 2
	Else         
		nMult := 1
	Endif           
	//Obs.: Quando o resultado da multiplicação for > 9, efetuar a soma os dois dígitos. Ex: 9 x 2 = 18, então 1+ 8 = 9
	nRMult9 := (val(substr(cGrup3,nIndex,1))*nMult)
	If nRMult9 > 9
		nRMult += Val(Substr(AllTrim(Str(nRMult9)),2,1))+1
	Else
		nRMult += nRMult9
	EndIf			
Next
cMod := alltrim(str(10 -(nRMult%10)))
if cMod == "10"
	cMod := "0"
end if
cGrup3 += cMod


//Grupo 4 do Codigo de Barras
cGrup4	:= cCodBco + cMoeda + cFatVcto + cValor + cFixo1 + cCodCed + cNumBco/*cNroBco*/+ cFixo2 + cModali
nTam 		:= Len( cGrup4 )
nMult		:= 2
nRMult	:= 0
nResp		:= 0
While nTam >= 1
	If nMult > 9
		nMult := 2
	EndIf
	nNro	:= Val(SubStr( cGrup4, nTam , 1 ))
	nRMult:= nNro * nMult
	nResp += nRMult
	nMult += 1
	nTam	-= 1
End
nMod	:= nResp * 10
nMod 	:= Mod( nMod , 11 )
If nMod == 0 .Or. nMod == 1 .Or. nMod == 10
	nMod := 1
//Else
//	nMod := 11 - nMod
EndIf
cMod 	:= Transform( nMod , "@E 9" )
cGrup4:= cMod


//Grupo 5 do Codigo de Barras
cGrup5	:= cFatVcto + cValor

cCodBar := Left(cGrup1,9)+"."+Right(cGrup1,1)+" "
cCodBar += Left(cGrup2,10)+"."+Right(cGrup2,1)+" "
cCodBar += Left(cGrup3,10)+"."+Right(cGrup3,1)+" "
cCodBar += cGrup4+" "+cGrup5

If cTipo == "B"
	cCodBar := StrTran(cCodBar, '.', '' )
	cCodBar := StrTran(cCodBar, ' ', '' )
	cDgA		:= Left(cCodBar,3)
	cDgB		:= SubStr(cCodBar,4,1)
	cAux		:= SubStr(cCodBar,5,27)
	cDgC		:= SubStr(cAux,5,5) + SubStr(cAux,11,10) + SubStr(cAux,22,10)
	cDgD		:= SubStr(cCodBar,33,1)
	cDgE		:= Right(cCodBar,14)
	cCodBar	:= cDgA + cDgB + cDgD + cDgE + cDgC
EndIf

Return cCodBar

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M270NroBco³ Autor ³ Bianca Massarotto     ³ Data ³ 27/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Monta Nosso Numero + Dig. Verigicador                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M270NroBco()
//Local cNroBco 	:= StrZero( Val( SE1->E1_NUMBCO ) , 13 )
Local cNroBco 	:= StrZero( Val( SE1->E1_NUMBCO ) , 12 )
Local cRet 		:= ""

nTam 		:= Len( cNroBco )
nMult		:= 1
nRMult	:= 0
nResp		:= 0
While nTam >= 1
	If nMult > 9
		nMult := 2
	EndIf
	nNro	:= Val(SubStr( cNroBco, nTam , 1 ))
	nRMult:= nNro * nMult
	nResp += nRMult
	nMult += 1
	nTam	-= 1
End
nMod	:= nResp * 10
nMod 	:= Mod( nMod , 11 )

If nMod == 0 .Or. nMod == 1 .Or. nMod == 10 
	nMod := 1
Else
	nMod := 11 - nMod
EndIf

cMod 	:= Transform( nMod , "@E 9" )
cRet:= cNroBco + "-" + cMod

Return cRet

////////////////////////////////////////////////////////////////////////////////////////////