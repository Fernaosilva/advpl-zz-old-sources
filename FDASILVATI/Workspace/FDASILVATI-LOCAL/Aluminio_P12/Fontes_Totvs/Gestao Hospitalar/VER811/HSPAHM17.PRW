#INCLUDE "HSPAHM17.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "MSOLE.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHM17  º Autor ³ José Orfeu         º Data ³  20/08/2002 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Solicitacao de Exames                                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAHM17
Local aCposGBY	:= {}
Local bKeyF12		:=	SetKey(VK_F12, {|| HS_M17F12()})
Local aCores			:= {	{ "GBY->GBY_STATUS == '0'",	"BR_VERDE" 			},;
																				{ "GBY->GBY_STATUS == '1'",	"BR_AMARELO" 	},;
																				{ "GBY->GBY_STATUS == '2'",	"BR_VERMELHO"	}}

Private aRotina, cCadastro
Private cTitulo
Private	lMark			:= .F.
Private cMark			:= GetMark()
Private cFiltro	:= ""
Private cPerg 		:= "HSPM17"

aRotina := {	{OemtoAnsi(STR0001),	"AxPesqui",			0, 1},;	//"Pesquisar"
													{OemToAnsi(STR0002),	"HS_M17Roti",	0, 2},;	//"Visualizar"
  											{OemtoAnsi(STR0003),	"HS_M17RESU",	0, 5},;	//"Resultado"
  											{OemtoAnsi(STR0004),	"HS_M17ENTR",	0, 6},;	//"Entrega"
  											{OemtoAnsi(STR0005), "HS_M17PREC",	0, 7},;	//"Precaucoes"
													{OemtoAnsi(STR0006),	"HS_M17IMPR",	0, 8},;	//"Impressao"
													{OemtoAnsi(STR0007),	"HS_M17LEG", 	0, 9}}		//"Legenda"

cCadastro := STR0008 //"Solicitacao de Exames"

aAdd(aCposGBY, { "GBY_IDMARC",, "", "" })

DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("GBY")
Do While !Eof() .and. SX3->X3_ARQUIVO == "GBY"
 If X3Uso(SX3->X3_USADO) .and. cNivel >= SX3->X3_NIVEL .and. SX3->X3_BROWSE == "S" ;
 			.and. SX3->X3_CONTEXT <> "V" .and. !SX3->X3_CAMPO$"GBY_IDMARC/GBY_STATUS"
  aAdd(aCposGBY, {SX3->X3_CAMPO,, SX3->X3_TITULO, SX3->X3_PICTURE })
 Endif
 
 DbSkip()
Enddo

If !Pergunte(cPerg, .T.)
	Return Nil
Endif

FS_M17FILT()

DbSelectArea("GBY")
DbSetOrder(1)

MarkBrowse("GBY", "GBY_IDMARC",, aCposGBY, .F., cMark, "HS_M17MALL()",,,, "HS_M17MARK()",, cFiltro, .T., aCores)

SetKey(VK_F12, {|| Nil })

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	   ³HS_M17Roti³ Autor ³ Robson Ramiro Oliveira³ Data ³ 18.07.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Visualiza                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	  ³ HS_M17Roti      					                              					   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Void                                						                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		    ³ HSP                                         													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function HS_M17Roti(cAlias, nReg, nOpc)
Local oDlg 		:= Nil

Private aTela	:= {}
Private aGets	:= {}

DbSelectArea("GBY")
RegToMemory("GBY", .F.)

cTitulo := OemToAnsi(STR0008) // //"Solicitacao de Exames"

DEFINE MSDIALOG oDlg TITLE cTitulo From 009, 000 to 040, 080 of oMainWnd

oEnc := MsMGet():New(cAlias, nReg, nOpc,,,,, {015, 001, 100, 315},, 3,,,,,, .F.)
oEnc:oBox:Align := CONTROL_ALIGN_ALLCLIENT

ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg, {|| oDlg:End()}, {|| oDlg:End()})

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	   ³HS_M17Leg ³ Autor ³ Robson Ramiro Oliveira³ Data ³ 18.07.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Legenda                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	  ³ HS_M17Leg       					                              					   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Void                                						                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		    ³ HSP                                         													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function HS_M17Leg()
BrwLegenda(cCadastro,STR0007, {	{"BR_VERDE"   ,	STR0009},;	 //"Legenda"###"Nao Gerados"
																																{"BR_AMARELO" ,	STR0010},;	 //"Gerados"
																																{"BR_VERMELHO",	STR0011}}) //"Entregue"
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	   ³HS_PRECAU ³ Autor ³ Robson Ramiro Oliveira³ Data ³ 23.09.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Precaucoes                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	  ³ HS_PRECAU        					                              					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Numero da Solicitacao       						                 ³±±
±±³          ³ ExpC2 = Codigo do Procedimento      						                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		    ³ HSP                                         													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function HS_PRECAU(aDados)

Local aArea 		:= GetArea()
Local cCodTmp := ""
Local x, nI

Private aHeader2	:= {}
Private aCols2			:= {}
Private nUsado			:=	0
Private oGet					:= NIL

cCodTmp := aDados[1]

FS_M17aHead("GCK")

For x := 1 To Len(aDados)
	
	cCodPro := aDados[x]
	
	DbSelectArea("GA7")
	DbSetOrder(1)
	DbSeek(xFilial("GA7") + cCodPro)
	
	DbSelectArea("GCJ")
	DbSetOrder(1)
	DbSeek(xFilial("GCJ") + GA7->GA7_GRPPRE)
	If GCJ->GCJ_STATUS <> "1"
		cCodTmp := cCodPro
		Loop
	Endif
	
	DbSelectArea("GCI")
	DbSetOrder(1)
	DbSeek(xFilial("GCI") + GA7->GA7_GRPPRE)
	
	If cCodPro <> cCodTMP .and. Len(aCols2) > 1
		aAdd(aCols2, Array(nUsado+1))
		aCols2[Len(aCols2),nUsado+1] := .T.
	Endif
	
	Do While !Eof() .and. xFilial("GCI") == GCI->GCI_FILIAL .and. GCI->GCI_GRPPRE == GA7->GA7_GRPPRE
		
		If GCI->GCI_STATUS <> "1"
			DbSkip()
		Endif
		
		DbSelectArea("GCK")
		DbSetOrder(1)
		DbSeek(xFilial("GCK") + GCI->GCI_CODPRE)
		
		aAdd(aCols2, Array(nUsado+1))
		
		aCols2[Len(aCols2),1]	 := cCodPro
		
		For nI := 2 to nUsado
			
			If Upper(AllTrim(aHeader2[nI,10])) != "V" 	// Campo Real
				aCols2[Len(aCols2),nI] := FieldGet(FieldPos(aHeader2[nI,2]))
			Else										// Campo Virtual
				cCpo := AllTrim(Upper(aHeader2[nI,2]))
				aCols2[Len(aCols2),nI] := CriaVar(aHeader2[nI,2])
			Endif
			
			aCols2[Len(aCols2),nUsado+1] := .F.
			
		Next nI
		
		DbSelectArea("GCI")
		DbSkip()
		
	Enddo
	
	cCodTmp := cCodPro
	
Next x

DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0005) FROM 120,000 TO 450,780 OF oMainWnd PIXEL // //"Precaucoes"

oGet := MsNewGetDados():New(02,02,140,390,0,"AllWaysTrue","AllWaysTrue",,,1,999,,,,oDlg,aHeader2,aCols2)

oGet:bDelOk := {|| oGet:Refresh(), .F.} // block que impede a delecao

DEFINE SBUTTON FROM 150,350 TYPE 1 ACTION (oDlg:End()) ENABLE OF oDlg

ACTIVATE MSDIALOG oDlg CENTERED


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FS_M17Ahead³ Autor ³ Robson Ramiro A. Olive³ Data ³ 23.09.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Monta Ahead para aCols                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FS_A91Ahead()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Alias                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ HSP                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FS_M17Ahead(cAlias)

Local aArea  := GetArea()

aHeader2 := {}
nUsado 	:= 0

DbSelectArea("SX3")
DbSetOrder(2)
DbSeek("GBY_PROSOL")

nUsado++

Aadd(aHeader2,{ AllTrim(X3Titulo()),;
SX3->X3_CAMPO	,;
SX3->X3_PICTURE,;
SX3->X3_TAMANHO,;
SX3->X3_DECIMAL,;
SX3->X3_VALID	,;
SX3->X3_USADO	,;
SX3->X3_TIPO	,;
SX3->X3_F3	,;
SX3->X3_CONTEXT } )

DbSetOrder(1)
DbSeek(cAlias)

Do While !Eof() .and. (X3_ARQUIVO == cAlias)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ignora campos que nao devem aparecer na getdados³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If X3USO(X3_USADO) .and. cNivel >= X3_NIVEL
		
		If X3_CAMPO$"GCK_TIPPRE/GCK_STATUS"
			DbSkip()
			Loop
		Endif
		
		nUsado++
		
		aAdd(aHeader2,{ AllTrim(X3Titulo()),;
		SX3->X3_CAMPO	,;
		SX3->X3_PICTURE,;
		SX3->X3_TAMANHO,;
		SX3->X3_DECIMAL,;
		SX3->X3_VALID	,;
		SX3->X3_USADO	,;
		SX3->X3_TIPO	,;
		SX3->X3_F3	,;
		SX3->X3_CONTEXT } )
		
	Endif
	
	DbSkip()
	
Enddo

RestArea(aArea)

Return


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ HS_M17MALL ³ Autor ³ Robson Ramiro A. Olive³ Data ³ 18.07.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Marca todos                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HS_M17MALL                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Void                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSP                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function HS_M17MALL

Local nRec := Recno()

DbSeek(xFilial("GBY"))
Do While !Eof() .and. GBY_FILIAL == xFilial("GBY")
	RecLock("GBY", .F.)
	GBY->GBY_IDMARC	:= Iif(lMark, cMark, " ")
	MsUnlock()
	DbSkip()
Enddo

lMark := !lMark

DbGoTo(nRec)

Return Nil

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ HS_M17MARK ³ Autor ³ Robson Ramiro A. Olive³ Data ³ 18.07.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Marca 1                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HS_M17MARK                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Void                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSP                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function HS_M17MARK

RecLock("GBY", .F.)
GBY->GBY_IDMARC := Iif(GBY->GBY_IDMARC == cMark, " ", cMark)
MsUnLock()
	
Return Nil

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ HS_M17RESU ³ Autor ³ Robson Ramiro A. Olive³ Data ³ 19.07.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Digitacao dos resultados                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HS_M17RESU                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Void                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSP                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function HS_M17RESU(cAlias, nReg, nOpc)
Local lTPLAUDO
Local lRet						:= .T.
Local aArea					:= GetArea()
Local cCodLau			:= ""
Local cTmpCod			:= GBY->GBY_CODLAU
Local lOk							:= .F.
Local lReadOnly	:= .F.

Private aVetVar := {}

If GBY->GBY_IDMARC <> cMark
	HS_MsgInf(STR0012, STR0028, STR0003) //"Marque e posicione o laudo principal !"###"Atenção" ###"Resultados"
	Return Nil
Endif

DbSelectArea("GBY")
DbSeek(xFilial("GBY"))
Do While !Eof() .and. xFilial("GBY") == GBY->GBY_FILIAL
	If GBY->GBY_IDMARC == cMark

		If cTmpCod	<> GBY->GBY_CODLAU
			HS_MsgInf(STR0013 + GBY->GBY_SOLICI + STR0014, STR0028, STR0003) //"A Solicitacao "###" nao pode ser laudada em conjunto!"###"Solicitacao de Exames" ##"Resultados"
			Return Nil
		Elseif GBY->GBY_STATUS == "2"
			HS_MsgInf(STR0013 + GBY->GBY_SOLICI + STR0015, STR0028, STR0003) //"A Solicitacao "###" ja teve o laudo entregue e sera aberta como somente leitura!""###"Solicitacao de Exames" ##"Resultados"
			lReadOnly := .T.
		Endif

	Endif

 DbSkip()
Enddo

DbSelectArea("GBY")
DbGoTo(nReg)
      
DbSelectArea("GCY")
DbSetOrder(1)
DbSeek(xFilial("GCY") + GBY->GBY_REGATE)
   
DbSelectArea("SA1")   
DbSetOrder(1)
DbSeek(xFilial("SA1") + GCY->GCY_REGGER)

DbSelectArea("GBH")
DbSetOrder(1)
DbSeek(xFilial("GBH") + GCY->GCY_REGGER)

DbSelectArea("GD4")
dbSetOrder(2)
dbSeek(xFilial("GD4") + GCY->GCY_REGGER)

DbSelectArea("GCM")
DbSetOrder(2)
DbSeek(xFilial("GCM") + GD4->GD4_CODPLA)
                                        
DbSelectArea("GA9")
DbSetOrder(1)
DbSeek(xFilial("GA9") + GCM->GCM_CODCON)    

DbSelectArea("GCS")
DbSetOrder(1)
DbSeek(xFilial("GCS") + GCY->GCY_CODLOC)    
     
aVetVar := HS_PrivVar(GBY->GBY_REGATE, .F.)
aAdd(aVetVar, {"cExame"    , GBY->GBY_SOLICI})
aAdd(aVetVar, {"cData"     , DtoC(GBY->GBY_DATSOL)})
aAdd(aVetVar, {"cHora"     , GBY->GBY_HORSOL})
aAdd(aVetVar, {"cPaciente" , GCY->GCY_REGATE + '-' + Substr(GCY->GCY_NOME, 01, 28)})
aAdd(aVetVar, {"cIdade"    , FS_Idade(GBH->GBH_DTNASC, GCY->GCY_DATATE)})
aAdd(aVetVar, {"cSexo"     , Iif(GBH->GBH_SEXO == '1', 'FEMININO ', 'MASCULINO')})
aAdd(aVetVar, {"cConvenio" , GCM->GCM_CODCON + '-' + AllTrim(GA9->GA9_NREDUZ) + '-' + PadR(AllTrim(HS_DesPla(GCM->GCM_CODCON, GD4->GD4_CODPLA)), 09)})
aAdd(aVetVar, {"cMedico"   , AllTrim(GBY->GBY_CODCRM) + '-' + Posicione("SRA", 11, xFilial("SRA") + GBY->GBY_CODCRM, "RA_NOME")})
aAdd(aVetVar, {"cMedSol"   , AllTrim(GBY->GBY_CRMLAU) + '-' + Posicione("SRA", 11, xFilial("SRA") + GBY->GBY_CRMLAU, "RA_NOME")})
aAdd(aVetVar, {"cCodLoc"   , GCY->GCY_CODLOC + "-" + AllTrim(GCS->GCS_NOMLOC)})
aAdd(aVetVar, {"cQuarto"   , GCY->GCY_QUAINT})
aAdd(aVetVar, {"cLeito"    , GCY->GCY_LEIINT})
aAdd(aVetVar, {"cDescricao", Space(01)})

lTPLAUDO := (GetMV("MV_TPLAUDO") == "1")

If Empty(GBY->GBY_CODLAU)
	M->GBX_CODLAU	:= GetSXENum("GBX", "GBX_CODLAU")
	M->GBX_CODLAU	:= HS_VSxeNum("GBX", "M->GBX_CODLAU", 1)
	cCodLau := M->GBX_CODLAU
	ConfirmSX8()
Else
	cCodLau := GBY->GBY_CODLAU
Endif

If lTPLAUDO
	lOk := HS_LAUDO(cCodLau, GBY->GBY_PROLAU, lReadOnly)
Else
	lOk := FS_Result(Nil, cCodLau)
Endif

If lOk .and. !lReadOnly
	If ExistBlock("HSCFGP31")
		lRet := Execblock("HSCFGP31", .F., .F.,Nil)
	Endif

	Begin Transaction

	DbSelectArea("GBX")
	If !Empty(GBY->GBY_CODLAU)
		DbSeek(xFilial("GBX") + cCodLau)
	Endif

	Reclock("GBX", Empty(GBY->GBY_CODLAU))
	GBX->GBX_FILIAL	:= xFilial("GBX")
	GBX->GBX_CODLAU	:=	cCodLau
	GBX->GBX_PROLAU	:=	GBY->GBY_PROSOL
	GBX->GBX_DATGER	:= dDataBase
	GBX->GBX_HORGER	:= Time()
	GBX->GBX_USUGER	:= SubStr(cUsuario, 7, 15)
	GBX->GBX_LOGARQ	:= Hs_LogArq()
	MsUnlock()

	DbSelectArea("GBY")
	DbSeek(xFilial("GBY"))
	Do While !Eof() .and. xFilial("GBY") == GBY->GBY_FILIAL
		If GBY->GBY_IDMARC == cMark
			Reclock("GBY", .F.)
			GBY->GBY_STATUS	:=	"1"
			GBY->GBY_CODLAU	:=	GBX->GBX_CODLAU
			GBY->GBY_PROLAU	:=	GBX->GBX_PROLAU
			GBY->GBY_LOGARQ	:= Hs_LogArq()
			MsUnlock()
		Endif
 	DbSkip()
	Enddo

	End Transaction

	If ExistBlock("HSGCFP31")
		Execblock("HSGCFP31", .F., .F.,Nil)
	Endif

Endif

RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_Idade      ³ Autor ³                  ³ Data   /  /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Calcula a idade do Paciente                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FS_Idade(dDataI, dDataF)
Local aIdade := HS_DifData(dDataI, dDataF)

Return(StrZero(aIdade[1], 2) + STR0016 + StrZero(aIdade[2], 2) + STR0017 + StrZero(aIdade[3], 2) + STR0018) //" ano(s) "###" mes(es) "###" dia(s) "

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FS_Result      ³ Autor ³  José Orfeu      ³ Data 29/08/2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Digitação do Resultado do Exame                            ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FS_Result(nLaudAP, cCodLau)
Local cDirLaud := AllTrim(GetMV("MV_DIRLAUD"))
Local cDirMode := AllTrim(GetMV("MV_DIRMODE"))
Local cVarPerg	:= "" 
Local aVetTMP		:= {}
Local nCont				:= 0

Private oWord
Private oleWdVisible   := .T.
Private oleWdPrintBack := .F.
Private cArqLaud := ""
Private cArqMode := ""
Private cArqPadr := ""

Default nLaudAP := 0
Default cCodLau := GBY->GBY_CODLAU
	 
If SubStr(cDirLaud, Len(cDirLaud), 1) == "\"
 cDirLaud := SubStr(cDirLaud, 1, Len(cDirLaud) - 1)
Endif
 
If SubStr(cDirMode, Len(cDirMode), 1) == "\"
 cDirMode := SubStr(cDirMode, 1, Len(cDirMode) - 1)
EndIf
 
Define FONT oFont NAME "Arial" BOLD
 
cType  := "LAUDOS	     | *.DOT"
cTexto := ""
cArqLaud := cDirLaud + "\" + cCodLau +	 ".DOC"
cArqMode := cDirMode + "\" + AllTrim(GBY->GBY_PROLAU) +	 ".DOC"
cArqPadr := cDirMode + "\ExamPadr.Doc"

If nLaudAP == 1

	aVetTMP := HS_MontLau(cCodLau, GBY->GBY_PROLAU, .T.)

	For nCont := 1 To Len(aVetTMP)
		
		cVarPerg := "__" + aVetTMP[nCont,1] + "GCP_" + AllTrim(aVetTMP[nCont,4])
		aAdd(aVetVar, {cVarPerg, aVetTMP[nCont,3]})

	Next nCont
	 
Endif

CloseWord(@oWord)

HS_OPEWORD()

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³HS_OPEWORDº Autor ³ José Orfeu           Data     29/08/2002º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Rotina para a abertura do arquivo texto na FunMEMO         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso	    	 ³ Espec¡fico para clientes Microsiga					                 	  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HS_OPEWORD

If !File(cArqLaud)
 If !File(cArqMode)
  _CopyFile(cArqPadr, cArqLaud)
 Else
  _CopyFile(cArqMode, cArqLaud)
 Endif
Endif

OpenWord(@oWord, cArqLaud)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OpenWord    ³ Autor ³ Cristina Ogura      ³ Data ³ 19.04.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Trata as variaveis de abertura quando utiliza o Word     	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Especifico                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OpenWord(oWord,cFile)
Local nVarWord := 0, cAliasOld := Alias()
 
// Inicializa o Ole com o MS-Word 97 ( 8.0 )
oWord := OLE_CreateLink('TMsOleWord97')
 
OLE_OpenFile(oWord, cFile)
	
For nVarWord := 1 To Len(aVetVar)
 If aVetVar[nVarWord, 1] == "cMedico"
  DbSelectArea("GD7")
  DbSetOrder(5)
  DbSeek(xFilial("GD7") + GBY->GBY_SEQDES)
                           
  DbSelectArea("SRA")
  DbSetOrder(11)
  DbSeek(xFilial("SRA") + GD7->GD7_CODCRM)
   
  DbSelectArea(cAliasOld)
                                                                        
  OLE_SetDocumentVar(oWord, "cMedico", GD7->GD7_CODCRM + "-" + SRA->RA_NOME)
 Else
  OLE_SetDocumentVar(oWord, aVetVar[nVarWord, 1], aVetVar[nVarWord, 2])
 Endif
Next
  
//--Atualiza Variaveis
OLE_UpDateFields(oWord)

Return .T.

               
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CloseWord   ³ Autor ³ Cristina Ogura      ³ Data ³ 19.04.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Trata as variaveis de fechamento quando se utiliza o Word	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Especifico                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CloseWord(oWord)
 OLE_CloseLink(oWord)
Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	   ³HS_M17PREC³ Autor ³ Robson Ramiro Oliveira³ Data ³ 20.07.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Precaucoes                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	  ³ HS_M17PREC       					                              					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Void                                						                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		    ³ HSP                                         													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function HS_M17PREC

HS_PRECAU({GBY->GBY_PROSOL})

Return Nil

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ HS_M17ENTR ³ Autor ³ Robson Ramiro A. Olive³ Data ³ 20.07.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Entrega dos resultados                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HS_M17ENTR                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Void                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSP                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function HS_M17ENTR(cAlias, nReg, nOpc)
Local oDlg, oBt01, oBt02, oMotiv
Local cMotivo := CriaVar("GBX_MOTIVO")
Local nOpcA			:= 0
Local cTmpCod	:= GBY->GBY_CODLAU
Local aArea			:= GetArea()
Local	oComboBox
Local aItens		:= {STR0019, STR0020, STR0021} //"Paciente"###"Medico"###"Familiar"
Local cChoice	:= ""

If Empty(GBY->GBY_CODLAU)
	HS_MsgInf(STR0022, STR0028, STR0003) //"Essa solicitacao ainda nao possue laudo!""###"Atenção"###"Resultados"
	Return Nil
Endif

If GBY->GBY_IDMARC <> cMark
	HS_MsgInf(STR0012, STR0028 , STR0008) //"Marque e posicione o laudo principal !"###"Atenção"###"Resultados"
	Return Nil
Endif

DbSelectArea("GBY")
DbSeek(xFilial("GBY"))
Do While !Eof() .and. xFilial("GBY") == GBY->GBY_FILIAL
	If GBY->GBY_IDMARC == cMark

		If cTmpCod	<> GBY->GBY_CODLAU
			HS_MsgInf(STR0013 + GBY->GBY_SOLICI + STR0023, STR0028, STR0003) //"A Solicitacao "###" nao pode ser entregue em conjunto!"//"Atenção"##"Resultados"
			RestArea(aArea)
			Return Nil
		Elseif GBY->GBY_STATUS == "2"
			HS_MsgInf(STR0013 + GBY->GBY_SOLICI + STR0024, STR0028, STR0003) //"A Solicitacao "###" ja teve o laudo entregue !""###"Atenção"##"Resultados"
			RestArea(aArea)
			Return Nil
		Endif

 Endif

 DbSkip()
Enddo

DbSelectArea("GBY")
DbGoTo(nReg)

If !Empty(GBY->GBY_RECLAU)
	cChoice := aItens[Val(GBY->GBY_RECLAU)]
Else
	cChoice := aItens[1]
Endif

DEFINE MSDIALOG oDlg TITLE cTitulo From 09, 00 To 18, 65 Of oMainWnd

@ 015, 008 Say OemToAnsi(STR0025) Size 60, 00 PIXEL COLOR CLR_BLUE OF oDlg //"Motivo"
@ 015, 060 MSGet oMotiv Var cMotivo Picture "@!" Valid !Empty(cMotivo) Size 180, 10 PIXEL OF oDlg

@ 030, 008 SAY OemToAnsi(STR0026) SIZE 040,010 PIXEL COLOR CLR_BLUE OF oDlg //"Recebido por:"
@ 030, 060 COMBOBOX oComboBox VAR cChoice ITEMS aItens SIZE 070,015 OF oDlg PIXEL

DEFINE SBUTTON oBt01 From 050, 008 Type 1 Action {|| nOpcA := 1, cChoice := Str(oComboBox:nAt, 1, 0), oDlg:End()} Enable Of oDlg
DEFINE SBUTTON oBt02 From 050, 060 Type 2 Action {|| oDlg:End()} Enable Of oDlg

ACTIVATE MSDIALOG oDlg CENTERED

If nOpcA == 1

	Begin Transaction
	DbSelectArea("GBX")
	DbSeek(xFilial("GBX") + GBY->GBY_CODLAU)

	Reclock("GBX", .F.)
	GBX->GBX_DATENT	:= dDataBase
	GBX->GBX_HORENT	:= Time()
	GBX->GBX_USUENT	:= SubStr(cUsuario, 7, 15)
	GBX->GBX_MOTIVO := cMotivo
	GBX->GBX_LOGARQ	:= Hs_LogArq()
	MsUnlock()

	DbSelectArea("GBY")
	DbSeek(xFilial("GBY"))
	Do While !Eof() .and. xFilial("GBY") == GBY->GBY_FILIAL
		If GBY->GBY_IDMARC == cMark
			Reclock("GBY", .F.)
			GBY->GBY_STATUS	:=	"2"
			GBY->GBY_RECLAU	:= cChoice
			GBY->GBY_LOGARQ	:= Hs_LogArq()
			MsUnlock()
		Endif

 	DbSkip()

	Enddo

	End Transaction

Endif

RestArea(aArea)

Return Nil

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ HS_M17F12  ³ Autor ³ Robson Ramiro A. Olive³ Data ³ 21.07.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Filtro da rotina pelo F12                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HS_M17F12                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Void                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSP                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function HS_M17F12
Local oMBrw := GetMarkBrow()

If !Pergunte(cPerg, .T.)
	Return Nil
Endif

FS_M17FILT()

SetMBTopFilter("GBY", cFiltro)
DbSeek(xFilial("GBY"))

oMBrw:oBrowse:GoTop()
oMBrw:oBrowse:Refresh()

Return Nil

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_M17FILT ³ Autor ³ Robson Ramiro A. Olive³ Data ³ 21.07.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Filtro da rotina                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FS_M17FILT                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Void                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSP                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function FS_M17FILT

cFiltro := "GBY_FILIAL = '" + xFilial("GBY") + "' "
cFiltro += "AND D_E_L_E_T_ <> '*' "
cFiltro += "AND GBY_CODLOC BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
cFiltro += "AND GBY_PROSOL BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' "

If (mv_par05 - 1) <> 3
	cFiltro += "AND GBY_STATUS = '" + Str((mv_par05 - 1), 1, 0) + "' "
Endif

Return Nil

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ HS_M17IMPR ³ Autor ³ Robson Ramiro A. Olive³ Data ³ 21.07.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Chama Rotina de Impressao                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HS_M17IMPR                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Void                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSP                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function HS_M17IMPR
Local lTPIMPLA := (GetMV("MV_TPIMPLA") == "1")
Local cDirLaud := AllTrim(GetMV("MV_DIRLAUD"))

Private oWord										:= Nil
Private oleWdVisible  	:= .T.
Private oleWdPrintBack	:= .F.
Private cArqLaud 						:= ""

If SubStr(cDirLaud, Len(cDirLaud), 1) == "\"
 cDirLaud := SubStr(cDirLaud, 1, Len(cDirLaud) - 1)
Endif
 
cArqLaud := cDirLaud + "\" + GBY->GBY_CODLAU +	 ".DOC"

If GBY->GBY_STATUS == "0"
	HS_MsgInf(STR0013 + GBY->GBY_SOLICI + STR0027, STR0028, STR0006) //"A Solicitacao "###" ainda nao teve laudo!" //"Atenção" //"Impressao"
Else
	If lTPIMPLA
		HSPAHRB1(GBY->GBY_SOLICI)
	Else
		CloseWord(@oWord)

 	oWord := OLE_CreateLink('TMsOleWord97')		
	 OLE_OpenFile(oWord, cArqLaud)
	Endif
Endif

Return Nil