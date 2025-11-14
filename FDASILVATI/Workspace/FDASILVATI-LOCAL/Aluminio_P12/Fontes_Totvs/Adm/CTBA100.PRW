#INCLUDE "CTBA100.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FONT.CH"

Static _lCpoEnt05 //Entidade 05
Static _lCpoEnt06 //Entidade 06
Static _lCpoEnt07 //Entidade 07
Static _lCpoEnt08 //Entidade 08
Static _lCpoEnt09 //Entidade 09
//AMARRACAO
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CTBA100   ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao do Cadastro de Rateio                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctba100()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctba100()

Private aRotina := MenuDef()
Private cCadastro := OemToAnsi(STR0006)  //"Rateios On-Line"

If ( !AMIIn(34) )		// Acesso somente pelo SIGACTB
	Return
EndIf

CT100AjHelp()
dbSelectArea("CT9")

Ctb100IniVar()

mBrowse( 6, 1,22,75,"CT9" )

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ctb100Cad ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cadastro de Rateio On Line                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctb100cad(cAlias,nReg,nOpc)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ nOpca                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do Registro                                 ³±±
±±³          ³ ExpN2 = Numero da Opcao                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb100Cad(cAlias,nReg,nOpc)

Local aCampos	:= {}
Local aAltera	:= {}

Local cArq
Local cRateio
Local cDescRat
lOCAL cMoedaLc
Local cTpSald
Local cPictCod	:= ""

Local nOpca		:= 0
Local nPerbase	:= 0

Local oGetDb
Local oDlg
Local oFnt
Local oTpSald

Local aSize     := MsAdvSize()

Private aTela	:= {}
Private aGets	:= {}
Private aHeader	:= {}
Private nTotDeb	:= 0
Private nTotCrd	:= 0
Private oTotDeb
Private oTotCrd

Ctb100IniVar()

aCampos := Ctb100Head(@aAltera)
Ctb100Cria(aCampos,@cArq)
Ctb100Carr(nOpc)
cPictCod	:= PesqPict("CT9","CT9_RAT_ON", 04)

If nOpc == 3
	cRateio		:= CriaVar("CT9_RAT_ON")			// Numero do Rateio
	cDescRat	:= CriaVar("CT9_DESC")				// Descricao do Rateio
	nPerBase	:= CriaVar("CT9_PERBAS")			// Percentual p/ Rateio
	cMoedaLC	:= CriaVar("CT9_MOEDLC")			// Moeda do Lancamento
	cTpSald		:= CriaVar("CT9_TPSALD")			// Tipo do Saldo
Else
	nPerBase	:= CT9->CT9_PERBAS
	cRateio 	:= CT9->CT9_RAT_ON
	cDescRat	:= CT9->CT9_DESC
	cMoedaLC	:= CT9->CT9_MOEDLC
	cTpSald		:= CT9->CT9_TPSALD
EndIf

DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0006) From 0,0 To 463,895 OF oMainWnd PIXEL  //"Rateios On-Line"

	DEFINE FONT oFnt	NAME "Arial" Size 10,15
	
	@ 22, 007  SAY OemToAnsi(STR0008) PIXEL				//"Rateio: "
	
	@ 22, 027	MSGET oRateio VAR cRateio Picture cPictCod SIZE 020,08 When (nOpc == 3) ;
	Valid FreeForUse("CT9",cRateio) .And. Ctb100Rat(cRateio) OF oDlg PIXEL
	
	@ 22, 060 	Say OemToAnsi(STR0009) PIXEL  			//"Descricao: "
	@ 22, 090 	MSGET cDescRat Picture "@!"  SIZE 140,08 When (nOpc == 3 .Or. ;
	nOpc == 4) Valid !Empty(cDescRat) OF oDlg PIXEL
	
	@ 22, 241 	SAY OemToAnsi(STR0010) PIXEL 				// "Percentual:"
	@ 22, 271	MSGET nPerBase Picture PesqPict("CT9","CT9_PERBAS") SIZE 020,08 When (nOpc == 3 .Or.;
	nOpc == 4) Valid CT100VlPer(nPerBase) OF oDlg PIXEL
	
	@ 22, 317	Say OemToAnsi(STR0014) PIXEL				// "Moeda:"
	@ 22, 339	MSGET oMoedaLC VAR cMoedaLc	Picture "@!" F3 "CTO" SIZE 020,08 Valid Ct100MoedLC(cMoedaLC) Of oDlg READONLY PIXEL
	oMoedaLC:lReadOnly:= !(nOpc == 3 .or. nOpc == 4)
	
	@ 22, 371	SAY OemToAnsi(STR0015) PIXEL				// "Saldo:"
	@ 22, 391	MSGET oTpSald VAR cTpSald F3 "SLD" SIZE 20,08 OF oDlg READONLY PIXEL Valid (!Empty(cTpSald) .And. ExistCpo("SX5", "SL" + cTpSald))
	oTpSald:lReadOnly:= !(nOpc == 3 .or. nOpc == 4)
	
	oGetDB := MSGetDB():New(45,4,187,445, Iif(nOpc==3,4,nOpc),"CTB100LOK",;
	"CTB100TOk", "+CT9_SEQUEN",.t.,aAltera,,.t.,,"TMP",,,,,.T.,,"CT100DEL")
	
	@195,090	SAY OemToAnsi(STR0012) PIXEL					// "Total Debito:"
	@195,152	SAY oTotDeb VAR nTotDeb Picture PesqPict("CT9","CT9_PERBAS") OF oDlg PIXEL FONT oFnt COLOR CLR_HBLUE
	@195,290	SAY OemToAnsi(STR0013) PIXEL 					// "Total Credito:"
	@195,362	SAY oTotCrd VAR nTotCrd Picture PesqPict("CT9","CT9_PERBAS") OF oDlg PIXEL FONT oFnt COLOR CLR_HBLUE
	@190,05 TO 215,440 LABEL OemToAnsi(STR0011) OF oDlg PIXEL COLOR CLR_RED
	
	Ct100Exibe(0,.T.)											// Calcula percentual
	
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,;
	{||nOpca:=1,if(Ctb100TOK(nPerBase),oDlg:End(),nOpca := 0)},;
	{||nOpca:=2,oDlg:End()}) VALID nOpca != 0

IF nOpcA == 1
	Begin Transaction
	Ctb100Grava(cRateio,cDescRat,nPerBase,nOpc,cMoedaLC,cTpSald)
	End Transaction
ENDIF
dbSelectArea(cAlias)

DbSelectArea( "TMP" )
DbCloseArea()
If Select("cArq") = 0
	FErase(cArq+GetDBExtension())
EndIf

dbSelectArea("CT9")
dbSetOrder(1)

Return nOpca

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ctb100Rat ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica existencia do Rateio                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctb100Rat(cRateio)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T./.F.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Numero do Rateio                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb100Rat(cRateio)

Local aSaveArea:= GetArea()
Local lRet		:= .T.
Local nReg

If Empty(cRateio)
	lRet := .F.
Else
	dbSelectArea("CT9")
	dbSetOrder(1)
	nReg := Recno()
	
	If dbSeek(xFilial()+cRateio)
		Help(" ",1,"CT9_RATEIO")
		lRet := .F.
	EndIf
	
	dbGoto(nReg)
	RestArea(aSaveArea)
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ctb100Grav³ Autor ³ Pilar S. Albaladejo    ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava registros                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctb100Grava(cRateio,cDescRat,nPerBase,nOpc,cMoedaLc,cTpsald)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Numero do Rateio                                    ³±±
±±³          ³ ExpC2 = Descricao do Rateio                                 ³±±
±±³          ³ ExpN1 = Valor Base                                          ³±±
±±³          ³ ExpN1 = Numero da Opcao no Menu                             ³±±
±±³          ³ ExpC3 = Moeda do lancamento                                 ³±±
±±³          ³ ExpC4 = Tipo de saldo                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb100Grava(cRateio,cDescRat,nPerBase,nOpc,cMoedaLC,cTpSald)

Local aSaveArea 	:= GetArea()
Local lCtb100Grv	:= IIf(ExistBlock("CTB100GRV"),.T.,.F.)
Local nCont
Local lDelSEQ1 := .F.

dbSelectArea("TMP")
dbgotop()
While !Eof()
	If !TMP->CT9_FLAG
		If nOpc == 3 .Or. nOpc == 4
			dbSelectArea("CT9")
			dbSetOrder(1)
			If !(dbSeek(xFilial()+cRateio+TMP->CT9_SEQUEN))
				RecLock( "CT9", .t. )
				CT9->CT9_FILIAL	:= xFilial()
				CT9->CT9_RAT_ON	:= cRateio
				CT9->CT9_DESC		:= cDescRat
				CT9->CT9_PERBAS	:= nPerBase
				CT9->CT9_MOEDLC	:= cMoedaLC
				CT9->CT9_TPSALD	:= cTpSald
			Else
				RecLock( "CT9", .f. )
				CT9->CT9_DESC	:= cDescRat
				CT9->CT9_PERBAS	:= nPerBase
				CT9->CT9_MOEDLC	:= cMoedaLC
				CT9->CT9_TPSALD	:= cTpSald
			Endif
			For nCont := 1 To Len(aHeader)
				If (aHeader[nCont][10] != "V" )
					If lDelSEQ1 .and. alltrim(aHeader[nCont][2]) == "CT9_SEQUEN"		/// SE DELETOU A 1ª SEQUENCIA RENUMERA A PROXIMA PARA 0001
						CT9->CT9_SEQUEN := STRZERO(1,LEN(TMP->CT9_SEQUEN))
						lDelSEQ1 := .F.
					Else
						FieldPut(FieldPos(aHeader[nCont][2]),;
						TMP->(FieldGet(FieldPos(aHeader[nCont][2]))))
					EndIf
				EndIf
			Next nCont
			MsUnLock()
		ElseIf nOpc == 5
			dbSelectArea("CT9")
			dbSetOrder(1)
			If dbSeek(xFilial()+cRateio+TMP->CT9_SEQUEN)
				RecLock("CT9",.F.,.T.)
				dbDelete()
				MsUnlOCK()
			EndIf
		EndIf
	Else
		dbSelectArea("CT9")
		dbSetOrder(1)
		If dbSeek(xFilial()+cRateio+TMP->CT9_SEQUEN)
			If TMP->CT9_SEQUEN == STRZERO(1,LEN(TMP->CT9_SEQUEN))
				lDelSEQ1 := .T.
			Endif
			RecLock( "CT9", .f., .t. )
			DbDelete()
			MsUnlock()
		Endif
	EndIf
	
	If lCtb100Grv
		ExecBlock("CTB100GRV",.F.,.F.,{nOpc})
	Endif
	
	dbSelectArea("TMP")
	dbSkip()
Enddo

RestArea(aSaveArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ctb100TOK ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Getdados -> TUDO OK                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ctb100Tok()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T./.F.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb100TOk(nPerBase)

Local aSaveArea := GetArea()
Local lRet  	:= .T.
Local nDebito	:= 0
Local nCredito	:= 0
Local cTpEntida := ""		// Tipo da entidade que esta sendo validada

Default nPerBase := 0

If INCLUI .Or. ALTERA
	dbSelectArea("TMP")
	TMP->(dbGotop())
	
	While TMP->(!Eof())
		If !TMP->CT9_FLAG
			If !Ctb100LOK()
				lRet := .F.
				Exit
			EndiF
			If Ct100TpRat("1", @cTpEntida)		// TMP->CT9_DC $ "13"			// Debito
				nDebito += TMP->CT9_PERCEN
			EndIf
			If Ct100TpRat("2", @cTpEntida)		// TMP->CT9_DC $ "23"
				nCredito += TMP->CT9_PERCEN
			EndIF 
		EndIf
		TMP->(dbSkip())
	EndDo
	
	nCredito 	:= Round(nCredito,2)
	nDebito		:= Round(nDebito,2)     
	
	If lRet
		IF nCredito != 0 .and. nCredito != 100
			Help ( " ", 1, "CT9100%CR" )
			lRet := .F.
		EndIF
	EndIf
	If lRet
		IF nDebito != 0 .and. nDebito != 100
			Help ( " ", 1, "CT9100%DB" )
			lRet := .F.
		EndIF
	EndIf
	If lREt
		IF nCredito == 0 .and. nDebito == 0
			lRet := .T.
		EndIF
	EndIf  
	
	If lRet
		lRet := CT100VlPer(nPerBase) 
	EndIf
EndIf

RestArea(aSaveArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ctb100LOK ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Linha da Getdados -> Linha OK                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ctb100LOK()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T./.F.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³  Nenhum                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTB100LOK()

Local lRet := .T.
Local lCpoVazio := .F.

If INCLUI .Or. ALTERA
	If !TMP->CT9_FLAG
		lCpoVazio :=  (	Empty(TMP->CT9_DC)		.And.							  		; //Tipo Lanc
						Empty(TMP->CT9_CREDIT)	.And. Empty(TMP->CT9_DEBITO)	.And.	; //Conta Contabil
						Empty(TMP->CT9_CCC)		.And. Empty(TMP->CT9_CCD)		.And.	; //Centro Custo
						Empty(TMP->CT9_ITEMC)	.And. Empty(TMP->CT9_ITEMD)		.And.	; //Item Contabil
						Empty(TMP->CT9_CLVLCR)	.And. Empty(TMP->CT9_CLVLDB)			) //Classe Valor

		lCpoVazio := If(_lCpoEnt05 .And. lCpoVazio, (Empty(TMP->CT9_EC05CR) .And. Empty(TMP->CT9_EC05DB)), lCpoVazio) //Entidade 05
		
		lCpoVazio := If(_lCpoEnt06 .And. lCpoVazio, (Empty(TMP->CT9_EC06CR) .And. Empty(TMP->CT9_EC06DB)), lCpoVazio) //Entidade 06
		
		lCpoVazio := If(_lCpoEnt07 .And. lCpoVazio, (Empty(TMP->CT9_EC07CR) .And. Empty(TMP->CT9_EC07DB)), lCpoVazio) //Entidade 07
		
		lCpoVazio := If(_lCpoEnt08 .And. lCpoVazio, (Empty(TMP->CT9_EC08CR) .And. Empty(TMP->CT9_EC08DB)), lCpoVazio) //Entidade 08
		
		lCpoVazio := If(_lCpoEnt09 .And. lCpoVazio, (Empty(TMP->CT9_EC09CR) .And. Empty(TMP->CT9_EC09DB)), lCpoVazio) //Entidade 09
		
		//Verifica amarrações permitidas
		lRet := CtbAmarra(TMP->CT9_DEBITO,TMP->CT9_CCD,TMP->CT9_ITEMD,TMP->CT9_CLVLDB,.T.)
	
		If lRet
			lRet := CtbAmarra(TMP->CT9_CREDITO,TMP->CT9_CCC,TMP->CT9_ITEMC,TMP->CT9_CLVLCR,.T.)	
		EndIf
		
		If lCpoVazio
			Help(" ",1,"CT9DCVAZIO")
			lRet := .F.
		EndIf
		
		If ! Ctb100RtIg()
			Help(" ",1,"CT9DCRATIG")
			lRet := .F.
		Endif
		
		If lRet
			If TMP->CT9_DC $"123" .And. TMP->CT9_PERCEN == 0
				Help(" ",1,"NOPERCENT")
				lRet	:= .F.
			EndIf
		EndIf
		
		If lRet
			If TMP->CT9_PERCEN <= 0 .or. TMP->CT9_PERCEN > 100
				Help(" ",1,"NOPERCENT")
				lRet	:= .F.
		    EndIf
		EndIf
		
		If lRet
			If Empty(TMP->CT9_DEBITO) 
				ValidaConta(TMP->CT9_DEBITO,"1",,,.t.)
			ElseIf lRet
				lRet := CTB105EntC(,TMP->CT9_DEBITO,,'01')
			Endif
			
			If Empty(TMP->CT9_CREDIT) 
				ValidaConta(TMP->CT9_CREDIT,"2",,,.t.)
			ElseIf lRet
				lRet := CTB105EntC(,TMP->CT9_CREDIT,,'01')
			Endif
		EndIf

		If lRet //Verifica o tipo de lancamento e os campos preenchidos

			If TMP->CT9_DC == "1" //Debito
				If !Empty(TMP->CT9_CREDIT)						.Or.;
					!Empty(TMP->CT9_CCC)						.Or.;
					!Empty(TMP->CT9_ITEMC)						.Or.;
					!Empty(TMP->CT9_CLVLCR)						.Or.;
					(_lCpoEnt05 .And. !Empty(TMP->CT9_EC05CR))	.Or.;
					(_lCpoEnt06 .And. !Empty(TMP->CT9_EC06CR))	.Or.;
					(_lCpoEnt07 .And. !Empty(TMP->CT9_EC07CR))	.Or.;
					(_lCpoEnt08 .And. !Empty(TMP->CT9_EC08CR))	.Or.;
					(_lCpoEnt09 .And. !Empty(TMP->CT9_EC09CR))

					lRet := .F.
					Help(" ",1,"CTB100LOK",,STR0018,1,0) //"Para lançamentos do tipo débito,não preencher campos de crédito."

				EndIf

			ElseIf TMP->CT9_DC == "2" //Credito
				If !Empty(TMP->CT9_DEBITO)						.Or.;
					!Empty(TMP->CT9_CCD)						.Or.;
					!Empty(TMP->CT9_ITEMD)						.Or.;
					!Empty(TMP->CT9_CLVLDB)						.Or.;
					(_lCpoEnt05 .And. !Empty(TMP->CT9_EC05DB))	.Or.;
					(_lCpoEnt06 .And. !Empty(TMP->CT9_EC06DB))	.Or.;
					(_lCpoEnt07 .And. !Empty(TMP->CT9_EC07DB))	.Or.;
					(_lCpoEnt08 .And. !Empty(TMP->CT9_EC08DB))	.Or.;
					(_lCpoEnt09 .And. !Empty(TMP->CT9_EC09DB))

					lRet := .F.
					Help(" ",1,"CTB100LOK",,STR0019,1,0) //"Para lançamentos do tipo crédito,não preencher campos de débito."

				EndIf
			EndIf

		EndIf

	EndIf
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ctb100Moed³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida CT9_MOEDAS                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctb100Moeda(cMoedas)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T./.T.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Moedas do Rateio                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ctb100Moeda(cMoedas)

Local aSaveArea := GetArea()
Local lRet		:= .T.
Local nTam		:= Len(CriaVar("CT9_MOEDAS"))
Local nCont

If TMP->CT9_DC != "4"			// Cont Historico
	IF !Empty(cMoedas)
		For nCont := 1 To nTam
			If !SubStr(cMoedas,nCont,1) $ "12"
				Help(" ",1,"CT9MOEDA")
				lRet := .F.
				Exit
			EndIF
		Next nCont
	Else
		lRet := .f.
	EndIf
EndIf

RestArea(aSaveArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ctb100Cria³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria arquivo temporario para GetDb                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ctb100Cria(aCampos,cArq)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Matriz com campos a serem criados no TMP           ³±±
±±³          ³ ExpC1 = Arquivo de trabalho.                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb100Cria(aCampos,cArq)

Local cChave
Local aSaveArea := GetArea()

cChave 	:= "CT9_SEQUEN"
cArq		:= CriaTrab(aCampos,.t.)

dbUseArea(.t.,,cArq,"TMP",.f.,.f.)

RestArea(aSaveArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ctb100Head³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta aHeader                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctb100Head(aAltera)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aCampos                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Matriz com campos alteraveis                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb100Head(aAltera)

Local aSaveArea:= GetArea()
Local aFora		:= {"CT9_RAT_ON","CT9_DESC","CT9_PERBAS","CT9_MOEDLC","CT9_TPSALD","CT9_VLR01"}
Local aCampos	:= {}

PRIVATE nUsado := 0

// Montagem da matriz aHeader
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("CT9")
While !EOF() .And. (x3_arquivo == "CT9")
	If Alltrim(x3_campo) == "CT9_SEQUEN" .Or. ;
		x3Uso(x3_usado) .and. cNivel >= x3_nivel
		If Ascan(aFora,Trim(X3_CAMPO)) <= 0
			nUsado++
			AADD(aHeader,{ TRIM(X3Titulo()), x3_campo, x3_picture,;
			x3_tamanho, x3_decimal, x3_valid,;
			x3_usado, x3_tipo, "TMP", x3_context } )
			If Alltrim(x3_campo) <> "CT9_SEQUEN"
				Aadd(aAltera,Trim(X3_CAMPO))
			EndIf
		EndIF
	EndIF
	aAdd( aCampos, { SX3->X3_CAMPO, SX3->X3_TIPO, SX3->X3_TAMANHO,;
	SX3->X3_DECIMAL } )
	dbSkip()
EndDO

Aadd(aCampos,{"CT9_FLAG","L",1,0})

RestArea(aSaveArea)

Return aCampos

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ctb100Carr³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega dados para GetDB                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctb100Carr(nOpc)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Opcao do Menu                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTB100Carr(nOpc)

Local aSaveArea:= GetArea()
Local cAlias	:= "CT9"
Local nPos
Local nCont

If nOpc != 3						// Visualizacao / Alteracao / Exclusao
	cRateio := CT9->CT9_RAT_ON
	dbSelectArea("CT9")
	dbSetOrder(1)
	If dbSeek(xFilial()+cRateio)
		While !Eof() .And. CT9->CT9_FILIAL == xFilial() .And.;
			CT9->CT9_RAT_ON == cRateio
			dbSelectArea("TMP")
			dbAppend()
			For nCont := 1 To Len(aHeader)
				nPos := FieldPos(aHeader[nCont][2])
				If (aHeader[nCont][08] <> "M" .And. aHeader[nCont][10] <> "V" )
					FieldPut(nPos,(cAlias)->(FieldGet(FieldPos(aHeader[nCont][2]))))
				EndIf
			Next nCont
			TMP->CT9_FLAG := .F.
			dbSelectArea("CT9")
			dbSkip()
		EndDo
	EndIf
Else
	dbSelectArea("TMP")
	dbAppend()
	For nCont := 1 To Len(aHeader)
		If (aHeader[nCont][08] <> "M" .And. aHeader[nCont][10] <> "V" )
			nPos := FieldPos(aHeader[nCont][2])
			FieldPut(nPos,CriaVar(aHeader[nCont][2],.T.))
		EndIf
	Next nCont
	TMP->CT9_FLAG 	:= .F.
	TMP->CT9_SEQUEN:= "001"
EndIf

If nOpc == 3
	If Ct100TpRat("1")		// TMP->CT9_DC == "1" .Or. TMP->CT9_DC == "3"
		CarrCriter(TMP->CT9_DEBITO,"1","TMP->CT9_CRITER")
	EndIf
	If Ct100TpRat("2")		// TMP->CT9_DC == "2" .Or. TMP->CT9_DC == "3"
		CarrCriter(TMP->CT9_CREDIT,"2","TMP->CT9_CRITER")
	EndIf
EndIf

dbSelectArea("TMP")
dbGoTop()

RestArea(aSaveArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CT100Exibe ³ Autor ³ Pilar S Albaladejo   ³ Data ³ 17/07/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe Totais Rateados                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CT100Exibe(nPercentual,lEntrada,cTipo)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CTBA100                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Percentual 	                                      ³±±
±±³          ³ ExpL1 =                                                    ³±±
±±³          ³ ExpC1 = Tipo do lancamento                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Ct100Exibe(nPercentual,lEntrada,cTipo)

Local aSaveArea := GetArea()
Local nReg
Local cTpEntida	:= ""		// Tipo da entidade que esta sendo validada
Local uVlAntigo

lEntrada 	:= Iif(lEntrada==Nil,.F.,lEntrada)
nPercentual := Iif(nPercentual==Nil,TMP->CT9_PERCEN,nPercentual)
cTipo		:= Iif(cTipo==Nil,TMP->CT9_DC,cTipo)

nTotDeb := 0
nTotCrd := 0

dbSelectArea("TMP")
nReg := Recno()
dbGoTop()
While !Eof()
	If !TMP->CT9_FLAG
		If ! lEntrada .And. nReg = TMP->(Recno())
			uVlAntigo := &("TMP->" + Subs(ReadVar(), 4))
			Replace &("TMP->" + Subs(ReadVar(), 4)) With &(ReadVar())
		Endif
		If Ct100TpRat("1", @cTpEntida)	// TMP->CT9_DC == "1" .Or. TMP->CT9_DC == "3"
			nTotDeb += TMP->CT9_PERCEN
		EndIf
		If Ct100TpRat("2", @cTpEntida)	// TMP->CT9_DC == "2" .Or. TMP->CT9_DC == "3"
			nTotCrd += TMP->CT9_PERCEN
		EndIf
		
		If ! lEntrada .And. nReg = TMP->(Recno())
			Replace &("TMP->" + Subs(ReadVar(), 4)) With uVlAntigo
		Endif
	EndIf
	dbSkip()
EndDo
dbGoto(nReg)

oTotDeb:Refresh()
oTotCrd:Refresh()

RestArea(aSaveArea)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CT100Del   ³ Autor ³ Pilar S Albaladejo   ³ Data ³ 17/07/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Altera valores totais quando deleta linha                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ct100Del()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CTBA100                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Ct100Del()

Local aSaveArea := GetArea()
Local nReg
Local cTpEntida	:= ""		// Tipo da entidade que esta sendo validada
Local lRet := .T.

If INCLUI .Or. ALTERA
	nTotDeb := 0
	nTotCrd := 0
	dbSelectArea("TMP")
	nReg := Recno()
	dbGoTop()
	While !Eof()
		If !TMP->CT9_FLAG
			If Ct100TpRat("1", @cTpEntida)	// TMP->CT9_DC == "1" .Or. TMP->CT9_DC == "3"
				nTotDeb += TMP->CT9_PERCEN
			EndIf
			If Ct100TpRat("2", @cTpEntida)	// TMP->CT9_DC == "2" .Or. TMP->CT9_DC == "3"
				nTotCrd += TMP->CT9_PERCEN
			EndIf
		EndIf
		dbSkip()
	EndDo
	dbGoto(nReg)
	
	If !TMP->CT9_FLAG	// Registro deletado -> eh o contrario pois pressionou <DEL> e o arquivo ainda esta com Flag trocado
		If Ct100TpRat("1", @cTpEntida)	// TMP->CT9_DC == "1" .Or. TMP->CT9_DC == "3"
			nTotDeb -= TMP->CT9_PERCEN
		EndIf
		If Ct100TpRat("2", @cTpEntida)	// TMP->CT9_DC == "2" .Or. TMP->CT9_DC == "3"
			nTotCrd -= TMP->CT9_PERCEN
		EndIf
	Else
		If Ct100TpRat("1", @cTpEntida)	// TMP->CT9_DC == "1" .Or. TMP->CT9_DC == "3"
			nTotDeb += TMP->CT9_PERCEN
		EndIf
		If Ct100TpRat("2", @cTpEntida)	// TMP->CT9_DC == "2" .Or. TMP->CT9_DC == "3"
			nTotCrd += TMP->CT9_PERCEN
		EndIf
	EndIf
Else
	lRet := .F.
EndIf

oTotDeb:Refresh()
oTotCrd:Refresh()

RestArea(aSaveArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CT100chg   ³ Autor ³ Pilar S Albaladejo   ³ Data ³ 17/07/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida alteracao do tipo do lancamento                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ct100CHG(cTipo,nPercentual)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T./.F.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CTBA100                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cTipo = Tipo do lancamento                                 ³±±
±±³          ³ nPercentual = Valor Percentual                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CT100CHG(cTipo,nPercentual)

Local lRet := .T.

If cTipo != NIL
	If cTipo == "4"
		Help("",1,"NOTIPODC4")
		lRet	:= .F.
	EndIf
EndIf

If nPercentual != NIL
	If TMP->CT9_DC == "4" .And. nPercentual != 0
		Help("",1,"CT9NOVAL")
		lRet := .F.
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CT100Moedlc³ Autor ³ Pilar S Albaladejo   ³ Data ³ 17/07/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida moeda do lancamento                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ct100MoedLc(cMoeda)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T./.F.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CTBA100                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo da Moeda.                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Ct100MoedLC(cMoeda)

Local aCtbMoeda:= {}
Local lRet		:= .T.

aCtbMoeda  	:= CtbMoeda(cMoeda)
If Empty(aCtbMoeda[1])
	Help(" ",1,"NOMOEDA")
	lRet := .F.
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Ct100TpRat ³ Autor ³ Wagner Mobile Costa  ³ Data ³ 06/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna se eh lancamento do tipo solicitado de acordo  com ³±±
±±³          ³ o tipo ou as entidades digitadas                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ct100TpRate(cTipo,cTpEntida,cAlias)           			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T./.F.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CTBA100                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cTipo = Tipo solicitado para retorno                       ³±±
±±³          ³ cTpEntida = Variavel que identifica validacao por entidade ³±±
±±³          ³ 0 = Identifica que eh um rateio com conta e as demais ent. ³±±
±±³          ³ 1 = Identifica que todos os registro verificara CC         ³±±
±±³          ³ 2 = Identifica que todos os registro verificara Item       ³±±
±±³          ³ 3 = Identifica que todos os registro verificara Classe Val.³±±
±±³          ³ 4 = Caso haja a entidade adicinal 05 Identifica que todos  ³±±
±±³          ³     os registro verificara Entidade 05                     ³±±
±±³          ³ 5 = Caso haja a entidade adicinal 06 Identifica que todos  ³±±
±±³          ³     os registro verificara Entidade 06                     ³±±
±±³          ³ 6 = Caso haja a entidade adicinal 07 Identifica que todos  ³±±
±±³          ³     os registro verificara Entidade 07                     ³±±
±±³          ³ 7 = Caso haja a entidade adicinal 08 Identifica que todos  ³±±
±±³          ³     os registro verificara Entidade 08                     ³±±
±±³          ³ 8 = Caso haja a entidade adicinal 09 Identifica que todos  ³±±
±±³          ³     os registro verificara Entidade 09                     ³±±
±±³          ³ cAlias = Alias para verificacao do tipo de lancamento      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function Ct100TpRat(cTipo, cTpEntida, cAlias)

Local lRet := .F.

DEFAULT cAlias := "TMP"

If cTipo = "1"
	If (cAlias)->CT9_DC $ "13" .Or. ! Empty((cAlias)->CT9_DEBITO)
		cTpEntida 	:= "0"
		lRet 		:= .T.
	Endif
	If ! lRet
		If 	! Empty((cAlias)->CT9_CCD) .And.;
			(Empty(cTpEntida) .Or. cTpEntida = "1")
			lRet := .T.
			cTpEntida := "1"
		Endif
		If 	! lRet .And. ! Empty((cAlias)->CT9_ITEMD) .And.;
			(Empty(cTpEntida) .Or. cTpEntida = "2")
			lRet := .T.
			cTpEntida := "2"
		Endif
		If 	! lRet .And. ! Empty((cAlias)->CT9_CLVLDB) .And.;
			(Empty(cTpEntida) .Or. cTpEntida = "3")
			cTpEntida := "3"
			lRet := .T.
		Endif
		If _lCpoEnt05 //Entidade 05
			If 	! lRet .And. ! Empty((cAlias)->CT9_EC05DB) .And.;
				(Empty(cTpEntida) .Or. cTpEntida = "4")
				cTpEntida := "4"
				lRet := .T.
			Endif
		EndIf
		If _lCpoEnt06 //Entidade 06
			If 	! lRet .And. ! Empty((cAlias)->CT9_EC06DB) .And.;
				(Empty(cTpEntida) .Or. cTpEntida = "5")
				cTpEntida := "5"
				lRet := .T.
			Endif
		EndIf
		If _lCpoEnt07 //Entidade 07
			If 	! lRet .And. ! Empty((cAlias)->CT9_EC07DB) .And.;
				(Empty(cTpEntida) .Or. cTpEntida = "6")
				cTpEntida := "6"
				lRet := .T.
			Endif
		EndIf
		If _lCpoEnt08 //Entidade 08
			If 	! lRet .And. ! Empty((cAlias)->CT9_EC08DB) .And.;
				(Empty(cTpEntida) .Or. cTpEntida = "7")
				cTpEntida := "7"
				lRet := .T.
			Endif
		EndIf
		If _lCpoEnt09 //Entidade 09
			If 	! lRet .And. ! Empty((cAlias)->CT9_EC09DB) .And.;
				(Empty(cTpEntida) .Or. cTpEntida = "8")
				cTpEntida := "8"
				lRet := .T.
			Endif
		EndIf
	Endif
ElseIf cTipo = "2"
	If (cAlias)->CT9_DC $ "23" .Or. ! Empty((cAlias)->CT9_CREDIT)
		cTpEntida 	:= "0"
		lRet 		:= .T.
	Endif
	If ! lRet
		If 	! Empty((cAlias)->CT9_CCC) .And.;
			(Empty(cTpEntida) .Or. cTpEntida = "1")
			lRet := .T.
			cTpEntida := "1"
		Endif
		If 	! lRet .And. ! Empty((cAlias)->CT9_ITEMC) .And.;
			(Empty(cTpEntida) .Or. cTpEntida = "2")
			lRet := .T.
			cTpEntida := "2"
		Endif
		If 	! lRet .And. ! Empty((cAlias)->CT9_CLVLCR) .And.;
			(Empty(cTpEntida) .Or. cTpEntida = "3")
			lRet := .T.
			cTpEntida := "3"
		Endif
		If _lCpoEnt05 //Entidade 05
			If 	! lRet .And. ! Empty((cAlias)->CT9_EC05CR) .And.;
				(Empty(cTpEntida) .Or. cTpEntida = "4")
				lRet := .T.
				cTpEntida := "4"
			Endif
		EndIf
		If _lCpoEnt06 //Entidade 06
			If 	! lRet .And. ! Empty((cAlias)->CT9_EC06CR) .And.;
				(Empty(cTpEntida) .Or. cTpEntida = "5")
				lRet := .T.
				cTpEntida := "5"
			Endif
		EndIf
		If _lCpoEnt07 //Entidade 07
			If 	! lRet .And. ! Empty((cAlias)->CT9_EC07CR) .And.;
				(Empty(cTpEntida) .Or. cTpEntida = "6")
				lRet := .T.
				cTpEntida := "6"
			Endif
		EndIf
		If _lCpoEnt08 //Entidade 08
			If 	! lRet .And. ! Empty((cAlias)->CT9_EC08CR) .And.;
				(Empty(cTpEntida) .Or. cTpEntida = "7")
				lRet := .T.
				cTpEntida := "7"
			Endif
		EndIf
		If _lCpoEnt09 //Entidade 09
			If 	! lRet .And. ! Empty((cAlias)->CT9_EC09CR) .And.;
				(Empty(cTpEntida) .Or. cTpEntida = "8")
				lRet := .T.
				cTpEntida := "8"
			Endif
		EndIf
	Endif
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Ctb100RtIg ³ Autor ³ Wagner Mobile Costa  ³ Data ³ 06/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna se a linha atual tem o mesmo tipo de partida da 1o ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T./.F.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CTBA100                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function Ctb100RtIg

Local lRet := .T., nRecno
Local cTpEntida := ""		// Tipo da entidade que esta sendo validada
Local lDebito, lCredito

If TMP->(Recno()) > 1 .And. Empty(TMP->CT9_DC)
	
	nRecno := TMP->(Recno())
	//	TMP->(DbGoTop())
	
	lDebito  := Ct100TpRat("1", @cTpEntida)
	lCredito := Ct100TpRat("2", @cTpEntida)
	
	//	TMP->(DbGoTo(nRecno))
	
	If cTpEntida = "1"			// Centro de custo
		If Empty(TMP->CT9_CCC) .And. lCredito
			lRet := .F.
		Endif
		If Empty(TMP->CT9_CCD) .And. lDebito
			lRet := .F.
		Endif
	ElseIf cTpEntida = "2"		// Item contabil
		If Empty(TMP->CT9_ITEMC) .And. lCredito
			lRet := .F.
		Endif
		If Empty(TMP->CT9_ITEMD) .And. lDebito
			lRet := .F.
		Endif
	ElseIf cTpEntida = "3"		// Classe de Valor
		If Empty(TMP->CT9_CLVLCR) .And. lCredito
			lRet := .F.
		Endif
		If Empty(TMP->CT9_CLVLDB) .And. lDebito
			lRet := .F.
		Endif
	ElseIf cTpEntida = "4"	.And. _lCpoEnt05	// Entidade 05
		If Empty(TMP->CT9_EC05CR) .And. lCredito
			lRet := .F.
		Endif
		If Empty(TMP->CT9_EC05DB) .And. lDebito
			lRet := .F.
		Endif
	ElseIf cTpEntida = "5" .And. _lCpoEnt06		// Entidade 06
		If Empty(TMP->CT9_EC06CR) .And. lCredito
			lRet := .F.
		Endif
		If Empty(TMP->CT9_EC06DB) .And. lDebito
			lRet := .F.
		Endif
	ElseIf cTpEntida = "6" .And. _lCpoEnt07		// Entidade 07
		If Empty(TMP->CT9_EC07CR) .And. lCredito
			lRet := .F.
		Endif
		If Empty(TMP->CT9_EC07DB) .And. lDebito
			lRet := .F.
		Endif
	ElseIf cTpEntida = "7" .And. _lCpoEnt08		// Entidade 08
		If Empty(TMP->CT9_EC08CR) .And. lCredito
			lRet := .F.
		Endif
		If Empty(TMP->CT9_EC08DB) .And. lDebito
			lRet := .F.
		Endif
	ElseIf cTpEntida = "8" .And. _lCpoEnt09 	// Entidade 09
		If Empty(TMP->CT9_EC09CR) .And. lCredito
			lRet := .F.
		Endif
		If Empty(TMP->CT9_EC09DB) .And. lDebito
			lRet := .F.
		Endif
	Endif
Endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBA100   ºAutor  ³Marcos S. Lobo      º Data ³  02/25/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta rateios que tiveram a sequencia (linha) 001 excluida º±±
±±º          ³na alteracao, renumerando a sequencia 002 para 001.         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CT100AjSeq()

Local cFilCT9 := xFilial("CT9")
Local cSeq1	  := "0001"
Local nLidos  := 0
Local nAdjust := 0
Local nTotReg := 0

#IFDEF ENGLISH
	If !MsgYesNo("This program will adjust the line sequence in CT9 table. Proceed ?")
		Return
	EndIf
#ELSE
	If !MsgYesNo("Esta rotina efetua o ajuste das linhas de Rateio On-Line. Continuar ?")
		Return
	EndIf
#ENDIF
dbSelectArea("CT9")
cSeq1	:= StrZero(1,Len(CT9->CT9_SEQUEN))
nTotReg := RecCount()
dbSetOrder(1)
dbSeek(cFilCT9,.T.)
While !Eof()
	If CT9->CT9_SEQUEN <> cSeq1
		RecLock("CT9",.F.)
		Field->CT9_SEQUEN := cSeq1
		CT9->(MsUnlock())
		nAdjust++
	EndIf
	dbSeek(cFilCT9+Soma1(CT9->CT9_RAT_ON),.T.)
	nLidos++
	If nLidos > nTotReg
		Exit
	Endif
EndDo

#IFDEF ENGLISH
	MsgInfo(alltrim(str(nAdjust))+" records(s) affected.","Table: CT9")
#ELSE
	MsgInfo("Ajuste efetuado em "+alltrim(str(nAdjust))+" registro(s).","Tabela CT9")
#ENDIF

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Ana Paula N. Silva     ³ Data ³01/12/06 ³±±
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
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados         ³±±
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
Local aRotina := { { OemToAnsi(STR0001),"AxPesqui", 0 , 1,,.F.},;   //"Pesquisar"
{ OemToAnsi(STR0002),"Ctb100Cad", 0 , 2},;  //"Visualizar"
{ OemToAnsi(STR0003),"Ctb100Cad", 0 , 3},;  //"Incluir"
{ OemToAnsi(STR0004),"Ctb100Cad", 0 , 4},;  //"Alterar"
{ OemToAnsi(STR0005),"Ctb100Cad", 0 , 5} }  //"Excluir"
Return(aRotina)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ctb100IniVar  ºAutor  ³Microsiga       º Data ³  06/05/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Analise da existência dos campos das novas entidades       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ctb100IniVar()

If _lCpoEnt05 == Nil
	_lCpoEnt05 := CT9->(FieldPos("CT9_EC05CR")>0 .And. FieldPos("CT9_EC05DB")>0)
EndIf

If _lCpoEnt06 == Nil
	_lCpoEnt06 := CT9->(FieldPos("CT9_EC06CR")>0 .And. FieldPos("CT9_EC06DB")>0)
EndIf

If _lCpoEnt07 == Nil
	_lCpoEnt07 := CT9->(FieldPos("CT9_EC07CR")>0 .And. FieldPos("CT9_EC07DB")>0)
EndIf

If _lCpoEnt08 == Nil
	_lCpoEnt08 := CT9->(FieldPos("CT9_EC08CR")>0 .And. FieldPos("CT9_EC08DB")>0)
EndIf

If _lCpoEnt09 == Nil
	_lCpoEnt09 := CT9->(FieldPos("CT9_EC09CR")>0 .And. FieldPos("CT9_EC09DB")>0)
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CT100VlPerºAutor  ³Alvaro Camillo Neto º Data ³  08/10/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida o valor de percentual base do rateio                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CT100VlPer(nPerBase)
Local lRet := .T.

If nPerBase <= 0 .Or. nPerBase > 100.00
	Help(" ",1,"CT9PERCBASE",,STR0020,1,0) //"Percentual base deve ser maior que 0% ou menor ou igual a 100%"
	lRet := .F.
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBA100   ºAutor  ³Alvaro Camillo Neto º Data ³  08/10/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta o Help dos campos da rotina                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CT100AjHelp()
Local aHelpPor:= {}
Local aHelpEng:= {}
Local aHelpEsp:= {}

aHelpPor	:= { " É o Tipo do lançamento contábil"," que será gerado ao se utilizar"," este rateio. Poderá ser: ",;
					" 1 - Débito ",;
					" 2 - Crédito ",;
					" 3 - Partida Dobrada "}

aHelpEsp	:= {" Es el tipo de asiento contable"," que se generara al ","utilizarse ese prorrateo."," Podra ser: ",;
				" 1 - Debito ",;
				" 2 - Credito ",;
				" 3 - Partida Doble"}

aHelpEng	:= { " It is the type of accounting"," entry to be generated "," when using this proration: ",;
				" 1- Debt ",;
				" 2- Credit ",;
				" 3- Double Entry "}
	
PutHelp("PCT9_DC",aHelpPor,aHelpEng,aHelpEsp,.T.)

Return