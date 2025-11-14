#INCLUDE "CTBA120.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FONT.CH"

Static _lCpoEnt05 //Entidade 05
Static _lCpoEnt06 //Entidade 06
Static _lCpoEnt07 //Entidade 07
Static _lCpoEnt08 //Entidade 08
Static _lCpoEnt09 //Entidade 09

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTBA120   ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cadastro de Criterios de Rateio -> Compras / Financeiro    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ctba120()                                                   ³±±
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
Function Ctba120()

Private aRotina := MenuDef()
Private cCadastro := OemToAnsi(STR0006)  //"Criterios de Rateio
Private cPrograma := "CTBA120"

dbSelectArea("CTJ")

Ctb120IniVar()

mBrowse( 6, 1,22,75,"CTJ" )

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ctb120Cad ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cadastro de Rateio On Line                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ctb120Cad(cAlias,nReg,nOpc)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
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
Function Ctb120Cad(cAlias,nReg,nOpc)

Local aCampos	:= {}
Local aAltera	:= {}
Local aEntid	:= {}
Local aArea		:= GetArea()

Local cArq
Local cRateio
Local cDescRat
lOCAL cMoedaLc
Local cTpSald
Local cPictQtd	:= PesqPict("CTJ","CTJ_QTDTOT")
Local cValid

Local nOpca		:= 0
Local nCont

Local oGetDb
Local oDlg
Local oFnt
Local oTpSald
Local oQtdTot

Local aSize     := MsAdvSize()

Private aTela	:= {}
Private aGets	:= {}
Private aHeader	:= {}
Private nTotalD := 0
Private nTotalC	:= 0
Private n       := 0
Private oTotalD
Private oTotalC
Private oSayQtDeb
Private oSayQtCrd
Private oQtdDeb
Private oQtdCrd
Private nQtdDeb    := 0
Private nQtdCrd    := 0

Private nQtdTot    := 0

Ctb120IniVar()

//
// Acrescentando a funcao CTB120Exibe nos Valid´s dos campos abaixo
//
Aadd( aEntid,{"CTJ_CCD","1",",","02"} )
Aadd( aEntid,{"CTJ_CCC","2",",,","02"} )
Aadd( aEntid,{"CTJ_ITEMD","1",",","03"} )
Aadd( aEntid,{"CTJ_ITEMC","2",",,","03"} )
Aadd( aEntid,{"CTJ_CLVLDB","1",",","04"} )
Aadd( aEntid,{"CTJ_CLVLCR","2",",,","04"} )

If _lCpoEnt05 //Entidade 05
	Aadd( aEntid,{"CTJ_EC05DB","1",",","05"} )
	Aadd( aEntid,{"CTJ_EC05CR","2",",,","05"} )
EndIf

If _lCpoEnt06 //Entidade 06
	Aadd( aEntid,{"CTJ_EC06DB","1",",","06"} )
	Aadd( aEntid,{"CTJ_EC06CR","2",",,","06"} )
EndIf

If _lCpoEnt07 //Entidade 07
	Aadd( aEntid,{"CTJ_EC07DB","1",",","07"} )
	Aadd( aEntid,{"CTJ_EC07CR","2",",,","07"} )
EndIf

If _lCpoEnt08 //Entidade 08
	Aadd( aEntid,{"CTJ_EC08DB","1",",","08"} )
	Aadd( aEntid,{"CTJ_EC08CR","2",",,","08"} )
EndIf

If _lCpoEnt09 //Entidade 09
	Aadd( aEntid,{"CTJ_EC09DB","1",",","09"} )
	Aadd( aEntid,{"CTJ_EC09CR","2",",,","09"} )
EndIf

SX3->(dbSetOrder(2))
For nCont := 1 to Len( aEntid )
	If SX3->(MsSeek(aEntid[nCont,1]))
		cValid := "(Vazio().Or.Ctb120Form()) .And. Ct120Exibe(,,'"+aEntid[nCont,2]+"'"+aEntid[nCont][3]+"M->" + AllTrim(SX3->X3_CAMPO) + ") .AND. CTB105EntC(,M->" + AllTrim(SX3->X3_CAMPO) + ",,'" + aEntid[nCont,4]+ "') "
        If AllTrim(SX3->X3_VALID) <> cValid
			RecLock( "SX3", .F. )
			SX3->X3_VALID :=cValid
			MsUnLock()
		EndIf
	EndIf
Next nCont
SX3->(dbSetOrder(1))

dbSelectArea("CTJ")
aCampos := Ctb120Head(@aAltera)
Ctb120Cria(aCampos,@cArq)
Ctb120Carr(nOpc)

If nOpc == 3
	cRateio	 := CriaVar("CTJ_RATEIO")			// Numero do Rateio
	cDescRat := CriaVar("CTJ_DESC")				// Descricao do Rateio
	cMoedaLC := CriaVar("CTJ_MOEDLC")			// Moeda do Lancamento
	cTpSald	 := CriaVar("CTJ_TPSALD")			// Tipo do Saldo
	nQtdTot	 := CriaVar("CTJ_QTDTOT")			// Tipo do Saldo
Else
	cRateio  := CTJ->CTJ_RATEIO
	cDescRat := CTJ->CTJ_DESC
	cMoedaLC := CTJ->CTJ_MOEDLC
	cTpSald	 := CTJ->CTJ_TPSALD
	nQtdTot	 := CTJ->CTJ_QTDTOT
EndIf

DEFINE FONT oFnt	NAME "Arial" Size 10,15

DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0006) From 0,0 To 463,895 PIXEL OF oMainWnd //"Criterios de Rateio"

	@ 22, 007  	SAY OemToAnsi(STR0007) PIXEL				//"Rateio: "

	@ 22, 032	MSGET cRateio Picture "999999" SIZE 020,08 When (nOpc == 3);
				Valid FreeForUse("CTJ",cRateio) .And. Ctb120Rat(cRateio) OF oDlg PIXEL

	@ 22, 060 	Say OemToAnsi(STR0008) PIXEL  			//"Descricao: "
	@ 22, 091 	MSGET cDescRat Picture "@!"  SIZE 140,08 When (nOpc == 3 .Or. ;
				nOpc == 4) Valid !Empty(cDescRat) OF oDlg PIXEL
	@ 22, 242	Say OemToAnsi(STR0009) PIXEL				// "Moeda:"
	@ 22, 265	MSGET oMoedaLC VAR cMoedaLc	Picture "@!" F3 "CTO" SIZE 020,08 Valid Ct120MoedLC(cMoedaLC) Of oDlg PIXEL
	oMoedaLC:lReadOnly:= !(nOpc == 3 .Or. nOpc == 4)

	@ 22, 295	SAY OemToAnsi(STR0010) PIXEL				// "Saldo:"
	@ 22, 315	MSGET oTpSald VAR cTpSald F3 "SLD" SIZE 20,08 OF oDlg PIXEL Valid (!Empty(cTpSald) .And.;
				ExistCpo("SX5", "SL" + cTpSald))
	oTpSald:lReadOnly:= !(nOpc == 3 .Or. nOpc == 4)

	@ 22, 345	SAY OemToAnsi(STR0015) PIXEL				// "Quantidade Total: "
	@ 22, 390	MSGET oQtdTot VAR nQtdTot Picture cPictQtd SIZE 50,08 When (nOpc == 3 .Or. nOpc == 4);
					OF oDlg PIXEL Valid (Ctb120RefreshSay(),nQtdTot >= 0)

	oGetDB := 	MSGetDB():New(45,4,187,445, Iif(nOpc==3,4,nOpc),"CTB120LOK",;
				"CTB120TOk", "+CTJ_SEQUEN",.t.,aAltera,,.t.,,"TMP",,,,,,,If(nOpc==2,"CT120DEL(2)","CT120DEL()"))

	@195,090 	SAY OemToAnsi("% "+STR0011) PIXEL					// "Debito"
	@195,152 	SAY oTotalD VAR nTotalD Picture "999.99 %" OF oDlg PIXEL FONT oFnt COLOR CLR_HBLUE
	@195,290	SAY OemToAnsi("% "+STR0012) PIXEL					// "Credito"
	@195,362	SAY oTotalC VAR nTotalC Picture "999.99 %" OF oDlg PIXEL FONT oFnt COLOR CLR_HBLUE

	@202,090	SAY oSayQtDeb PROMPT OemToAnsi(STR0016) PIXEL					// "Qtd.Debito"
	@202,138 	SAY oQtdDeb VAR nQtdDeb Picture cPictQtd OF oDlg PIXEL FONT oFnt COLOR CLR_HBLUE
	@202,290	SAY oSayQtCrd PROMPT OemToAnsi(STR0017) PIXEL					// "Qtd.Credito"
	@202,348	SAY oQtdCrd VAR nQtdCrd Picture cPictQtd OF oDlg PIXEL FONT oFnt COLOR CLR_HBLUE
	@190,05 TO 215,440 LABEL OemToAnsi(STR0013) OF oDlg PIXEL COLOR CLR_RED		// Totais Rateados

	Ct120Exibe(0,.T.)											// Calcula percentual

	ACTIVATE MSDIALOG oDlg  CENTERED ON INIT EnchoiceBar(oDlg,;
				{||nOpca:=1,if(Ctb120TOK(nOpc),oDlg:End(),nOpca := 0)},;
				{||nOpca:=2,oDlg:End()}) VALID nOpca != 0

IF nOpcA == 1
	Begin Transaction
		Ctb120Grava(cRateio,cDescRat,nOpc,cMoedaLC,cTpSald)
	End Transaction
ENDIF
dbSelectArea(cAlias)

DbSelectArea( "TMP" )
DbCloseArea()
If Select("cArq") = 0
	FErase(cArq+GetDBExtension())
EndIf

RestArea(aArea)
Return nOpca

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ctb120Rat ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica existencia do Rateio                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctb120Rat(cRateio)                                         ³±±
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
Function Ctb120Rat(cRateio)

Local aSaveArea:= GetArea()
Local lRet		:= .T.
Local nReg

If Empty(cRateio)
	lRet := .F.
Else
	dbSelectArea("CTJ")
	dbSetOrder(1)
	nReg := Recno()

	If dbSeek(xFilial()+cRateio)
		Help(" ",1,"CTJNRATEIO")
		lRet := .F.
	EndIf

	dbGoto(nReg)
	RestArea(aSaveArea)
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ctb120Grav³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava registros                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctb120Grava(cRateio,cDescRat,nOpc,cMoedaLc,cTpSald)        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Numero do Rateio                                   ³±±
±±³          ³ ExpC2 = Descricao do Rateio                                ³±±
±±³          ³ ExpN1 = Numero da Opcao no Menu                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb120Grava(cRateio,cDescRat,nOpc,cMoedaLC,cTpSald)

Local aSaveArea := GetArea()
Local nCont
Local lDelSEQ1 := .F.

dbSelectArea("TMP")
dbgotop()	
While !Eof()
	If !TMP->CTJ_FLAG
		If nOpc == 3 .Or. nOpc == 4
			dbSelectArea("CTJ")
			dbSetOrder(1)	
			If !(dbSeek(xFilial()+cRateio+TMP->CTJ_SEQUEN))
				RecLock( "CTJ", .t. )
				CTJ->CTJ_FILIAL		:= xFilial()
				CTJ->CTJ_RATEIO		:= cRateio
				CTJ->CTJ_DESC		:= cDescRat
				CTJ->CTJ_MOEDLC		:= cMoedaLC
				CTJ->CTJ_TPSALD		:= cTpSald
				CTJ->CTJ_QTDTOT		:= nQtdTot
			Else
				RecLock( "CTJ", .f. )
				CTJ->CTJ_DESC		:= cDescRat
				CTJ->CTJ_MOEDLC		:= cMoedaLC
				CTJ->CTJ_TPSALD		:= cTpSald
				CTJ->CTJ_QTDTOT		:= nQtdTot
			Endif
			For nCont := 1 To Len(aHeader)
				If (aHeader[nCont][10] != "V" )
					If lDelSEQ1 .and. alltrim(aHeader[nCont][2]) == "CTJ_SEQUEN"		/// SE DELETOU A 1ª SEQUENCIA RENUMERA A PROXIMA PARA 0001
						CTJ->CTJ_SEQUEN := STRZERO(1,LEN(TMP->CTJ_SEQUEN))
						lDelSEQ1 := .F.
					Else
						FieldPut(FieldPos(aHeader[nCont][2]),;
						TMP->(FieldGet(FieldPos(aHeader[nCont][2]))))
					EndIf
				EndIf
			Next nCont
			MsUnLock()
		Elseif nOpc == 5 //Se for exclusao
			dbSelectArea("CTJ")
			dbSetOrder(1)
			If dbSeek(xFilial()+cRateio+TMP->CTJ_SEQUEN)
				RecLock("CTJ",.F.,.T.)
				dbDelete()
				MsUnlOCK()
			EndIf
		EndIf
	Else
		dbSelectArea("CTJ")
		dbSetOrder(1)
		If dbSeek(xFilial()+cRateio+TMP->CTJ_SEQUEN)
			If TMP->CTJ_SEQUEN == STRZERO(1,LEN(TMP->CTJ_SEQUEN))
				lDelSEQ1 := .T.
			Endif
			RecLock( "CTJ", .f., .t. )
			DbDelete()
			MsUnlock()
		Endif
	EndIf
	dbSelectArea("TMP")
	dbSkip()
Enddo

RestArea(aSaveArea)

Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ctb120TOK ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Getdados -> TUDO OK                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Nenhum                                                     ³±±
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
Function Ctb120TOk(nOpc)

Local aSaveArea := GetArea()
Local lRet  	:= .T.
Local nTotalD	:= 0
Local nTotalC	:= 0
Local nTotQtd	:= 0
Local nQtdDeb	:= 0
Local nQtdCrd	:= 0
Local aTamQtd	:= TAMSX3("CTJ_QTDTOT")
Local nDecQtd	:= aTamQtd[2]
Local cEntDeb   := ""
Local cEntCred  := ""

dbSelectArea("TMP")
dbGotop()
While !Eof()
	If !TMP->CTJ_FLAG
		If !Ctb120LOK()
			lRet := .F.
			Exit
		EndiF

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Soma dos campos Debito das entidades adicionais³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If(_lCpoEnt05,cEntDeb := TMP->(CTJ_EC05DB),Nil) //Entidade 05 Debito
		If(_lCpoEnt06,cEntDeb += TMP->(CTJ_EC06DB),Nil) //Entidade 06 Debito
		If(_lCpoEnt07,cEntDeb += TMP->(CTJ_EC07DB),Nil) //Entidade 07 Debito
		If(_lCpoEnt08,cEntDeb += TMP->(CTJ_EC08DB),Nil) //Entidade 08 Debito
		If(_lCpoEnt09,cEntDeb += TMP->(CTJ_EC09DB),Nil) //Entidade 09 Debito

		If !Empty(TMP->(CTJ_DEBITO + CTJ_CCD + CTJ_ITEMD + CTJ_CLVLDB)+ cEntDeb)
			nTotalD += TMP->CTJ_PERCEN
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Soma dos campos Credito das entidades adicionais³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If(_lCpoEnt05,cEntCred := TMP->(CTJ_EC05CR),Nil) //Entidade 05 Credito
		If(_lCpoEnt06,cEntCred += TMP->(CTJ_EC06CR),Nil) //Entidade 06 Credito
		If(_lCpoEnt07,cEntCred += TMP->(CTJ_EC07CR),Nil) //Entidade 07 Credito
		If(_lCpoEnt08,cEntCred += TMP->(CTJ_EC08CR),Nil) //Entidade 08 Credito
		If(_lCpoEnt09,cEntCred += TMP->(CTJ_EC09CR),Nil) //Entidade 09 Credito

		If !Empty(TMP->(CTJ_CREDITO + CTJ_CCC + CTJ_ITEMC + CTJ_CLVLCR) + cEntCred)
			nTotalC += TMP->CTJ_PERCEN
		EndIf

		If nQtdTot	<> 0 	//Se a quantidade total digitada for diferente de 0
			nTotQtd		+= TMP->CTJ_QTDDIS
			If !Empty(TMP->(CTJ_DEBITO + CTJ_CCD + CTJ_ITEMD + CTJ_CLVLDB) + cEntDeb)
				nQtdDeb += TMP->CTJ_QTDDIS
			EndIf
			If !Empty(TMP->(CTJ_CREDITO + CTJ_CCC + CTJ_ITEMC + CTJ_CLVLCR) + cEntCred)
				nQtdCrd += TMP->CTJ_QTDDIS
			EndIf
		EndIf
	EndIf
	dbSkip()
EndDo

nTotalD	:= Round(nTotalD,2)
nTotalC	:= Round(nTotalC,2)
nTotQtd	:= Round(nTotQtd,nDecQtd)

If nQtdTot	== 0
	If nTotalD > 0 .And. nTotalD != 100 .And. nTotalC == 0
		If Int(nTotalD) == 100 .And. Abs(100-nTotalD) > 0.001 .And. Abs(100-nTotalD) < 0.01
			nTotalD := 100
		EndIf
	EndIf
	If nTotalC > 0 .And. nTotalC != 100 .And. nTotalC == 0
		If Int(nTotalC) == 100 .And. Abs(100-nTotalC) > 0.001 .And. Abs(100-nTotalC) < 0.01
			nTotalC := 100
		EndIf
	EndIf
EndIf

If lRet
	If nQtdTot > 0 //se quantidade for informada validar somente a quantidade
		If nQtdDeb > 0 .And.Abs(nQtdDeb-nQtdTot) > 0.01
			Help(" ",1,"CTJQTD")
			lRet	:= .F.
		Else
			If	nQtdCrd > 0 .And. Abs(nQtdCrd-nQtdTot) > 0.01
				Help(" ",1,"CTJQTD")
				lRet	:= .F.
			Endif		 
		EndIf	
	Else
		IF ( nTotalD > 0 .And. nTotalD != 100 ) .Or. ( nTotalC > 0 .And. nTotalC != 100 )
			Help(" ",1,"CTJ100%")
			lRet := .F.
		EndIF
	EndIf
EndIf                      
If lRet .And. ExistBlock("CTB120OK")
	lRet := ExecBlock("CTB120OK",.F.,.F.,{nOpc})
EndIf

RestArea(aSaveArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ctb120LOK ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Linha da Getdados -> Linha OK                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctb120Lok()                                                ³±±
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
Function CTB120LOK()
Local lRet := .T. 
Local aValRat 	:= Array(3)
Local nTmp :=0
Local cCmp := ""
Local lDel := .F.

/////////////////////////////////////////
// Valida duplicidade de contas no rateio
/////////////////////////////////////////
aValRat[1] := TMP->CTJ_SEQUEN
aValRat[2] := TMP->CTJ_DEBITO + TMP->CTJ_CREDITO +  TMP->CTJ_CCD + TMP->CTJ_CCC + TMP->CTJ_ITEMD + TMP->CTJ_ITEMC + TMP->CTJ_CLVLDB + TMP->CTJ_CLVLCR
aValRat[3] := TMP->CTJ_FLAG
If _lCpoEnt05 //Entidade 05
	aValRat[2] += (TMP->CTJ_EC05DB + TMP->CTJ_EC05CR)
Endif 
If _lCpoEnt06 //Entidade 06                          
	aValRat[2] += (TMP->CTJ_EC06DB + TMP->CTJ_EC06CR)
Endif 
If _lCpoEnt07 //Entidade 07                       
	aValRat[2] += (TMP->CTJ_EC07DB + TMP->CTJ_EC07CR)
Endif                                                
If _lCpoEnt08 //Entidade 08                          
	aValRat[2] += (TMP->CTJ_EC08DB + TMP->CTJ_EC08CR)
Endif 
If _lCpoEnt09 //Entidade 09                          
	aValRat[2] += (TMP->CTJ_EC09DB + TMP->CTJ_EC09CR)
Endif 
nTmp := TMP->(Recno()) 
TMP->(dbgotop())
While !TMP->(Eof())
	cCmp := (TMP->CTJ_DEBITO + TMP->CTJ_CREDITO +  TMP->CTJ_CCD + TMP->CTJ_CCC + TMP->CTJ_ITEMD + TMP->CTJ_ITEMC + TMP->CTJ_CLVLDB + TMP->CTJ_CLVLCR )
	lDel := TMP->CTJ_FLAG 
	If lDel == .T.
		Exit
	EndIf
	If _lCpoEnt05 //Entidade 05
		cCmp += (TMP->CTJ_EC05DB + TMP->CTJ_EC05CR)
	Endif 
	If _lCpoEnt06 //Entidade 06                          
		cCmp += (TMP->CTJ_EC06DB + TMP->CTJ_EC06CR)
	Endif 
	If _lCpoEnt07 //Entidade 07                       
		cCmp += (TMP->CTJ_EC07DB + TMP->CTJ_EC07CR)
	Endif                                                
	If _lCpoEnt08 //Entidade 08                          
		cCmp += (TMP->CTJ_EC08DB + TMP->CTJ_EC08CR)
	Endif 
	If _lCpoEnt09 //Entidade 09                          
		cCmp += (TMP->CTJ_EC09DB + TMP->CTJ_EC09CR)
	Endif 	
	If (aValRat[3] == .F.) .and. (TMP->CTJ_SEQUEN != aValRat[1]) .and.( cCmp ==aValRat[2])
		Help('',1,'CT120VDENT',,STR0024,1,0)	//"Contas invalidas"		
		lRet := .F.                                                 
		Exit
	EndIf			
	TMP->(dbSkip())
EndDo
TMP->(dbGoto(nTmp))


If !TMP->CTJ_FLAG
	If Empty(TMP->CTJ_PERCEN)
		Help(" ",1,"CTJVLZERO")
		lRet := .F.
	EndIf
EndIf

//Ponto de entrada para validação na mudança de linha do getdados.
If lRet .And. ExistBlock("CTB120VL")
	lRet := ExecBlock("CTB120VL",.F.,.F.)
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ctb120Cria³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria arquivo temporario para GetDb                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ctb120Cria(aCampos,cArq)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Matriz com campos a serem criados no TMP           ³±±
±±³          ³ ExpC1 = Nome do arquivo                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb120Cria(aCampos,cArq)

Local cChave
Local aSaveArea := GetArea()

cChave 	:= "CTJ_SEQUEN"
cArq	:= CriaTrab(aCampos,.t.)

IF Select("TMP") > 0 
	TMP->(DbCloseArea()) 
ENDIF 

dbUseArea(.t.,,cArq,"TMP",.f.,.f.)

RestArea(aSaveArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ctb120Head³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta aHeader                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aCampos                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctb120Head(aAltera)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Matriz com campos alteraveis                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb120Head(aAltera)

Local aSaveArea:= GetArea()
Local aFora		:= {"CTJ_RATEIO","CTJ_DESC","CTJ_MOEDLC","CTJ_TPSALD","CTJ_VALOR","CTJ_QTDTOT"}
Local aCampos	:= {}

PRIVATE nUsado := 0

// Montagem da matriz aHeader
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("CTJ")
While !EOF() .And. (x3_arquivo == "CTJ")
	If Alltrim(x3_campo) == "CTJ_SEQUEN" .Or. ;
		x3Uso(x3_usado) .and. cNivel >= x3_nivel
		If Ascan(aFora,Trim(X3_CAMPO)) <= 0
			nUsado++
			AADD(aHeader,{ TRIM(X3Titulo()), x3_campo, x3_picture,;
								x3_tamanho, x3_decimal, x3_valid,;
								x3_usado, x3_tipo, "TMP", x3_context } )
			If Alltrim(x3_campo) <> "CTJ_SEQUEN"
				Aadd(aAltera,Trim(X3_CAMPO))
			EndIf
		EndIF
	EndIF
	aAdd( aCampos, { SX3->X3_CAMPO, SX3->X3_TIPO, SX3->X3_TAMANHO,;
						 SX3->X3_DECIMAL } )
	dbSkip()
EndDO

Aadd(aCampos,{"CTJ_FLAG","L",1,0})

RestArea(aSaveArea)

Return aCampos

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ctb120Carr³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega dados para GetDB                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ctb120Carr(nOpc)                                            ³±±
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
Function CTB120Carr(nOpc)

Local aSaveArea:= GetArea()
Local cAlias	:= "CTJ"
Local nPos
Local nCont
Local cOldFiltro:=""
If nOpc != 3						// Visualizacao / Alteracao / Exclusao
	cOldFiltro:=CTJ->(DBFILTER())
	cRateio := CTJ->CTJ_RATEIO
	dbSelectArea("CTJ")
	dbClearFilter()
	dbSetOrder(1)
 	If dbSeek(xFilial()+cRateio)
		While !Eof() .And. CTJ->CTJ_FILIAL == xFilial() .And.;
			CTJ->CTJ_RATEIO == cRateio
			dbSelectArea("TMP")
			dbAppend()
			For nCont := 1 To Len(aHeader)
				nPos := FieldPos(aHeader[nCont][2])
				If (aHeader[nCont][08] <> "M" .And. aHeader[nCont][10] <> "V" )
					FieldPut(nPos,(cAlias)->(FieldGet(FieldPos(aHeader[nCont][2]))))
				EndIf
			Next nCont
			TMP->CTJ_FLAG := .F.
			dbSelectArea("CTJ")
			dbSkip()
		EndDo
	EndIf
	dbSelectArea("CTJ")
	Set Filter to &(cOldFiltro)
Else
	dbSelectArea("TMP")
	dbAppend()
	For nCont := 1 To Len(aHeader)
		If (aHeader[nCont][08] <> "M" .And. aHeader[nCont][10] <> "V" )
			nPos := FieldPos(aHeader[nCont][2])
			FieldPut(nPos,CriaVar(aHeader[nCont][2],.T.))
		EndIf
	Next nCont
	TMP->CTJ_FLAG 	:= .F.
	TMP->CTJ_SEQUEN:= "001"
EndIf

dbSelectArea("TMP")
dbGoTop()

RestArea(aSaveArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CT120Exibe ³ Autor ³ Pilar S Albaladejo   ³ Data ³ 17/07/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe Totais Rateados                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ct120Exibe(nPercentual,lEntrada,cTipo,cContaD,cContaC)      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 = Percentual                                          ³±±
±±³          ³ExpL1 =                                                     ³±±
±±³          ³ExpC1 = Tipo do lancamento                                  ³±±
±±³          ³ExpC2 = Conta debito                                        ³±±
±±³          ³ExpC3 = Conta credito                                       ³±±
±±³          ³ExpN4 = Tipo de Rateio (Configurado/Digitado)              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Ct120Exibe(nPercentual,lEntrada,cTipo,cContaD,cContaC,nTipRate)

Local aSaveArea  	:= GetArea()
Local nReg
Local cEntidade  	:= SubStr(Alltrim(ReadVar()),8)
Local cCampoDB		:= ''
Local cCampoCR		:= ''
Local cEntDConta	:= "" //Campos debito das entidades
Local cEntCConta 	:= "" //Campos creditos das entidades
Local lRet		 	:= .T.
Local lRateio	 	:= nTipRate == 1
Local nQtdDist	 	:= 0
Local lConta        := ""		

Local lItem	 	    := CtbMovSaldo("CTD")
Local cItemD		:= ''
Local cItemC		:= ''

Local lCLVL	 	:= CtbMovSaldo("CTH")
Local cCLVLD		:= ''
Local cCLVLC		:= ''

Local lCCusto		:= CtbMovSaldo("CTT")
Local cCCustoD	:= '' 
Local cCCustoC	:= ''

Default cContaD = ""
Default cContaC = "" 

If Type("cPrograma") == "U"
	cPrograma := FunName()
EndIf

lConta := Iif(cPrograma$"FINA050/FINA100" .And. mv_par03==2,.F.,.T.)		// Nao considera contas no rateio -> mv_par03 == 2

// Nao considera contas no rateio -> MV_PAR03 == 2
If lConta
	cContaD += TMP->(CTJ_DEBITO)
	cContaC += TMP->(CTJ_CREDIT)
	cCampoDB := "TMP->(CTJ_DEBITO"
	cCampoCR := "TMP->(CTJ_CREDIT"
Else
	cCampoDB := "TMP->( '' "
	cCampoCR := "TMP->( '' "
EndIf

If lItem
	cItemD	:= TMP->(CTJ_ITEMD)
	cItemC	:= TMP->(CTJ_ITEMC)
	cCampoDB += " + CTJ_ITEMD"
	cCampoCR += " + CTJ_ITEMC"
EndIf

If lCLVL
	cCLVLD	:= TMP->(CTJ_CLVLDB)
	cCLVLC	:= TMP->(CTJ_CLVLCR)
	cCampoDB += " + CTJ_CLVLDB"
	cCampoCR += " + CTJ_CLVLCR"
EndIf

If lCCusto
	cCCustoD := TMP->(CTJ_CCD)
	cCCustoC := TMP->(CTJ_CCC)
	cCampoDB += " + CTJ_CCD"
	cCampoCR += " + CTJ_CCC"
EndIf


If lRet .And. Alltrim(ReadVar()) == "M->CTJ_PERCEN"
	If M->CTJ_PERCEN > 100.00
   		Help("  ",1,"CT120PERC",,STR0018 +CRLF+STR0019 ,1,0) //"Percentual Inválido."##"Percentual Máximo 100.00%"
   		lRet := .F.
	EndIf
	
	If M->CTJ_PERCEN < 0.00
   		Help("  ",1,"CT120PERCNEG",,STR0018 +CRLF+STR0020 ,1,0) //"Percentual Inválido."##"Percentual deve ser positivo"
   		lRet := .F.
	EndIf
	
EndIf

If lRet 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Processo para completar as variaveis cCampoDB e cCampoCR com os campos das entidades adicionais³
	//³e alimentar as variaveis cEntDConta e cEntCConta                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If _lCpoEnt05 //Entidade 05
		cCampoDB	+= " + CTJ_EC05DB"
		cCampoCR	+= " + CTJ_EC05CR"
		cEntDConta	:= TMP->(CTJ_EC05DB)
		cEntCConta	:= TMP->(CTJ_EC05CR)
	EndIf
	If _lCpoEnt06 //Entidade 06
		cCampoDB	+= " + CTJ_EC06DB"
		cCampoCR	+= " + CTJ_EC06CR"
		cEntDConta	+= TMP->(CTJ_EC06DB)
		cEntCConta	+= TMP->(CTJ_EC06CR)
	EndIf
	If _lCpoEnt07 //Entidade 07
		cCampoDB	+= " + CTJ_EC07DB"
		cCampoCR	+= " + CTJ_EC07CR"
		cEntDConta	+= TMP->(CTJ_EC07DB)
		cEntCConta	+= TMP->(CTJ_EC07CR)
	EndIf
	If _lCpoEnt08 //Entidade 08
		cCampoDB	+= " + CTJ_EC08DB"
		cCampoCR	+= " + CTJ_EC08CR"
		cEntDConta	+= TMP->(CTJ_EC08DB)
		cEntCConta	+= TMP->(CTJ_EC08CR)
	EndIf
	If _lCpoEnt09 //Entidade 09
		cCampoDB	+= " + CTJ_EC09DB"
		cCampoCR	+= " + CTJ_EC09CR"
		cEntDConta	+= TMP->(CTJ_EC09DB)
		cEntCConta	+= TMP->(CTJ_EC09CR)
	EndIf
	
	cCampoDB += ")"
	cCampoCR += ")"
	
	Do Case		
		//DEBITO
		Case cEntidade == "DEBITO"
			cContaD += cCCustoD + cItemD + cCLVLD + cEntDConta
		Case cEntidade == "CCD"
			cContaD += cItemD + cCLVLD + cEntDConta
		Case cEntidade == "ITEMD"
			cContaD += cCCustoD + cCLVLD + cEntDConta
		Case cEntidade == "CLVLDB"
			cContaD += cCCustoD + cItemD + cEntDConta
		Case cEntidade == "EC05DB" //Entidade 05
			cContaD += cCCustoD + cItemD + cCLVLD + CT120EntAdic("EC05DB")
		Case cEntidade == "EC06DB" //Entidade 06
			cContaD += cCCustoD + cItemD + cCLVLD + CT120EntAdic("EC06DB")
		Case cEntidade == "EC07DB" //Entidade 07
			cContaD += cCCustoD + cItemD + cCLVLD + CT120EntAdic("EC07DB")
		Case cEntidade == "EC08DB" //Entidade 08
			cContaD += cCCustoD + cItemD + cCLVLD + CT120EntAdic("EC08DB")
		Case cEntidade == "EC09DB" //Entidade 09
			cContaD += cCCustoD + cItemD + cCLVLD + CT120EntAdic("EC09DB")
		//CREDITO
		Case cEntidade == "CREDIT"
			cContaC += cCCustoC + cItemC + cCLVLC + cEntCConta
		Case cEntidade == "CCC"
			cContaC += cItemC + cCLVLC + cEntCConta
		Case cEntidade == "ITEMC"
			cContaC += cCCustoC + cCLVLC + cEntCConta
		Case cEntidade == "CLVLCR"
			cContaC += cCCustoC + cItemC + cEntCConta
		Case cEntidade == "EC05CR" //Entidade 05
			cContaC += cCCustoC + cItemC + cCLVLC + CT120EntAdic("EC05CR")
		Case cEntidade == "EC06CR" //Entidade 06
			cContaC += cCCustoC + cItemC  + cCLVLC + CT120EntAdic("EC06CR")
		Case cEntidade == "EC07CR" //Entidade 07
			cContaC += cCCustoC + cItemC  + cCLVLC + CT120EntAdic("EC07CR")
		Case cEntidade == "EC08CR" //Entidade 08
			cContaC += cCCustoC + cItemC  + cCLVLC + CT120EntAdic("EC08CR")
		Case cEntidade == "EC09CR" //Entidade 09
			cContaC += cCCustoC + cItemC  + cCLVLC + CT120EntAdic("EC09CR")
	Endcase
	
	lEntrada 	:= Iif(lEntrada==Nil,.F.,lEntrada)
	nPercentual := Iif(nPercentual==Nil,TMP->CTJ_PERCEN,nPercentual)
	
	nTotalD := 0
	nTotalC := 0
	nQtdDeb := 0
	nQtdCrd := 0
	
	dbSelectArea("TMP")
	nReg := Recno()
	dbGoTop()
	While !Eof()
		If !TMP->CTJ_FLAG
			If !Empty(&cCampoDB)
				nTotalD += TMP->CTJ_PERCEN
			EndIf
			If !Empty(&cCampoCR)
				nTotalC += TMP->CTJ_PERCEN
			EndIf
			
			If !lRateio
				If !Empty(&cCampoDB)
					nQtdDeb += TMP->CTJ_QTDDIS
				EndIf
				If !Empty(&cCampoCR)
					nQtdCrd += TMP->CTJ_QTDDIS
				EndIf
			EndIf
		EndIf
		dbSkip()
	EndDo
	dbGoto(nReg)
	
	If Round(nQtdDeb,2) == nQtdTot .And. Abs(100-nTotalD) <= 1 .And. nQtdTot <> 0//Somente quando o usuário informou quantidade
		nTotalD := nTotalD+(100-nTotalD)
	EndIf 
	
	If Round(nQtdCrd,2) == nQtdTot .And. Abs(100-nTotalC) <= 1 .And. nQtdTot <> 0//Somente quando o usuário informou quantidade
		nTotalC := nTotalC+(100-nTotalC)
	EndIf  
	
	If !lEntrada
		If !TMP->CTJ_FLAG
			If !lRateio
				nQtdDist := TMP->CTJ_QTDDIS
			EndIf
			
			If cTipo == "1"
				If !Empty(&cCampoDB) .And. !Empty(cContaD)			// Manteve Debito
					nTotalD := (nTotalD - TMP->CTJ_PERCEN) + nPercentual
					nQtdDeb := (nQtdDeb - nQtdDist) + ( nPercentual*nQtdTot/100 )
				Else
					If !Empty(&cCampoDB) .And. Empty(cContaD)		// Limpou debito
						nTotalD -= TMP->CTJ_PERCEN
						nQtdDeb -= nQtdDist
					EndIf
					If Empty(&cCampoDB) .And. !Empty(cContaD)		// Acrescentou debito
						nTotalD += TMP->CTJ_PERCEN
						nQtdDeb += nQtdDist
					EndIf
				EndIf
			ElseIf cTipo == "2"
				If !Empty(&cCampoCR) .And. !Empty(cContaC)			// Manteve Credito
					nTotalC := (nTotalC - TMP->CTJ_PERCEN) + nPercentual
					nQtdCrd := (nQtdCrd - nQtdDist) + ( nPercentual*nQtdTot/100 )
				Else
					If !Empty(&cCampoCR) .And. Empty(cContaC)		// Limpou Credito
						nTotalC -= TMP->CTJ_PERCEN
						nQtdCrd -= nQtdDist
					EndIf
					If Empty(&cCampoCR) .And. !Empty(cContaC)		// Acrescentou Credito
						nTotalC += TMP->CTJ_PERCEN
						nQtdCrd += nQtdDist
					EndIf
				EndIf
	
			Else
				If !Empty(&cCampoDB)
					nTotalD := (nTotalD - TMP->CTJ_PERCEN) + nPercentual
					nQtdDeb := (nQtdDeb - nQtdDist) + ( nPercentual*nQtdTot/100 )
					If Round(nQtdDeb,2) == nQtdTot .And. Abs(100-nTotalD) <= 1 .And. nQtdTot <> 0//Somente quando o usuário informou quantidade
						nTotalD := nTotalD+(100-nTotalD)
					EndIf 	 
				EndIf
				If !Empty(&cCampoCR)
					nTotalC := (nTotalC - TMP->CTJ_PERCEN) + nPercentual
					nQtdCrd := (nQtdCrd - nQtdDist) + ( nPercentual*nQtdTot/100 )
					If Round(nQtdCrd,2) == nQtdTot .And. Abs(100-nTotalC) <= 1 .And. nQtdTot <> 0//Somente quando o usuário informou quantidade
						nTotalC := nTotalC+(100-nTotalC)
					EndIf 
				EndIf
			EndIf
		EndIf
	EndIf
	
	If nTotalD > 0 .And. nTotalD != 100 .And. nTotalC == 0
		If Int(nTotalD) == 100 .And. Abs(100-nTotalD) > 0.001 .And. Abs(100-nTotalD) < 0.01
			nTotalD := 100
		EndIf
	EndIf
	If nTotalC > 0 .And. nTotalC != 100 .And. nTotalC == 0
		If Int(nTotalC) == 100 .And. Abs(100-nTotalC) > 0.001 .And. Abs(100-nTotalC) < 0.01
			nTotalC := 100
		EndIf
	EndIf
	
	Ctb120RefreshSay()
EndIf
	
RestArea(aSaveArea)

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ctb120RefreshSayºAutor  ³Microsiga           º Data ³  08/04/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Refresh dos say da tela de rateio                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ctb120RefreshSay()
If Type("oTotalD")="O" .And. Type("oTotalC")="O" .And. Type("oQtdDeb")="O" .And. Type("oQtdCrd")="O"
	oTotalD:Refresh()
	oTotalC:Refresh()
	oQtdDeb:Refresh()
	oQtdCrd:Refresh()

	If nQtdTot == 0
		oSayQtDeb:Hide()
		oSayQtCrd:Hide()
		oQtdDeb:Hide()
		oQtdCrd:Hide()
	Else
		oSayQtDeb:Show()
		oSayQtCrd:Show()
		oQtdDeb:Show()
		oQtdCrd:Show()
	EndIf

EndIf

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CT120Del   ³ Autor ³ Pilar S Albaladejo   ³ Data ³ 17/07/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Altera valores totais quando deleta linha                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ct120Del()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Ct120Del(nOpc)

Local aSaveArea := GetArea()
Local nReg
Local cCampoDB  := "TMP->(CTJ_DEBITO + CTJ_CCD + CTJ_ITEMD + CTJ_CLVLDB"
Local cCampoCR  := "TMP->(CTJ_CREDIT + CTJ_CCC + CTJ_ITEMC + CTJ_CLVLCR"
Local nX        := 0

Default nOpc := 4
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Processo para completar as variaveis cCampoDB e cCampoCR com os campos das entidades adicionais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 2 
	return .F.
EndIf
If _lCpoEnt05 //Entidade 05
	cCampoDB	+= " + CTJ_EC05DB"
	cCampoCR	+= " + CTJ_EC05CR"
EndIf
If _lCpoEnt06 //Entidade 06
	cCampoDB	+= " + CTJ_EC06DB"
	cCampoCR	+= " + CTJ_EC06CR"
EndIf
If _lCpoEnt07 //Entidade 07
	cCampoDB	+= " + CTJ_EC07DB"
	cCampoCR	+= " + CTJ_EC07CR"
EndIf
If _lCpoEnt08 //Entidade 08
	cCampoDB	+= " + CTJ_EC08DB"
	cCampoCR	+= " + CTJ_EC08CR"
EndIf
If _lCpoEnt09 //Entidade 09
	cCampoDB	+= " + CTJ_EC09DB"
	cCampoCR	+= " + CTJ_EC09CR"
EndIf

cCampoDB += ")"
cCampoCR += ")"

If INCLUI .Or. ALTERA
	nTotalD := 0
	nTotalC := 0
	nQtdDeb := 0
	nQtdCrd := 0
	dbSelectArea("TMP")
	nReg := Recno()
	dbGoTop()
	While !Eof()
		If !TMP->CTJ_FLAG
			If !Empty(&cCampoDB)
				nTotalD += TMP->CTJ_PERCEN
				nQtdDeb += TMP->CTJ_QTDDIS
			EndIf
			If !Empty(&cCampoCR)
				nTotalC += TMP->CTJ_PERCEN
				nQtdCrd += TMP->CTJ_QTDDIS
			EndIf
		EndIf
		dbSkip()
	EndDo
	dbGoto(nReg)

	If TMP->CTJ_FLAG		// Registro deletado -> eh o contrario pois pressionou <DEL> e o arquivo ainda esta com Flag trocado
		If !Empty(&cCampoDB)
			nTotalD += TMP->CTJ_PERCEN
			nQtdDeb += TMP->CTJ_QTDDIS
		EndIf
		If !Empty(&cCampoCR)
			nTotalC += TMP->CTJ_PERCEN
			nQtdCrd += TMP->CTJ_QTDDIS
		EndIf
	Else
		If !Empty(&cCampoDB)
			nTotalD -= TMP->CTJ_PERCEN
			nQtdDeb -= TMP->CTJ_QTDDIS
		EndIf
		If !Empty(&cCampoCR)
			nTotalC -= TMP->CTJ_PERCEN
			nQtdCrd -= TMP->CTJ_QTDDIS
		EndIf
	EndIf
EndIf

If nTotalD > 0 .And. nTotalD != 100 .And. nTotalC == 0
	If Int(nTotalD) == 100 .And. Abs(100-nTotalD) > 0.001 .And. Abs(100-nTotalD) < 0.01
		nTotalD := 100
	EndIf
EndIf
If nTotalC > 0 .And. nTotalC != 100 .And. nTotalC == 0
	If Int(nTotalC) == 100 .And. Abs(100-nTotalC) > 0.001 .And. Abs(100-nTotalC) < 0.01
		nTotalC := 100
	EndIf
EndIf

Ctb120RefreshSay()

RestArea(aSaveArea)

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CT120Moedlc³ Autor ³ Pilar S Albaladejo   ³ Data ³ 17/07/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida moeda do lancamento                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ct120MoedLc(cMoeda)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T./.F.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ expC1 = Moeda                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Ct120MoedLC(cMoeda)

Local aCtbMoeda:= {}
Local lRet		:= .T.

aCtbMoeda  	:= CtbMoeda(cMoeda)
If Empty(aCtbMoeda[1])
	Help(" ",1,"NOMOEDA")
   lRet := .F.
Endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ctb120Inc ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 23.11.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de via consulta SXB para inclusao de rateio externo ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ctb120Inc(cAlias,nReg)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do Registro                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb120Inc(cAlias,nReg)

SaveInter()
aCols   := Nil
aHeader := Nil

Ctb120Cad(cAlias,nReg,3)
RestInter()

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ctb120Vis ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 23.11.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de via consulta SXB para visualizacao rateio externo³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ctb120Vis(cAlias,nReg)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do Registro                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb120Vis(cAlias,nReg)

Ctb120Cad(cAlias,nReg,2)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTB120FORM³ Autor ³ Wagner Mobile Costa   ³ Data ³ 10.01.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se a formula digitada esta OK                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CTBA120Form()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T./.F.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CTBA120                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb120Form()

Local cEntidade := Alltrim(ReadVar())
Local lRet      := .T.

Do Case
	Case cEntidade == "M->CTJ_CCC" .Or. cEntidade == "M->CTJ_CCD"
		lRet := ValidaCusto(&(cEntidade))
	Case cEntidade == "M->CTJ_ITEMD" .OR. cEntidade == "M->CTJ_ITEMC"
		lRet := ValidItem(&(cEntidade))
	Case cEntidade =="M->CTJ_CLVLDB" .OR. cEntidade == "M->CTJ_CLVLCR"
		lRet := ValidaCLVL(&(cEntidade))
	Case cEntidade =="M->CTJ_EC05DB" .OR. cEntidade == "M->CTJ_EC05CR" //Entidade 05
		lRet := CTB105EntC(,&(cEntidade),,"05")
	Case cEntidade =="M->CTJ_EC06DB" .OR. cEntidade == "M->CTJ_EC06CR" //Entidade 06
		lRet := CTB105EntC(,&(cEntidade),,"06")
	Case cEntidade =="M->CTJ_EC07DB" .OR. cEntidade == "M->CTJ_EC07CR" //Entidade 07
		lRet := CTB105EntC(,&(cEntidade),,"07")
	Case cEntidade =="M->CTJ_EC08DB" .OR. cEntidade == "M->CTJ_EC08CR" //Entidade 08
		lRet := CTB105EntC(,&(cEntidade),,"08")
	Case cEntidade =="M->CTJ_EC09DB" .OR. cEntidade == "M->CTJ_EC09CR" //Entidade 09
		lRet := CTB105EntC(,&(cEntidade),,"09")
EndCase

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTB120QtPc³ Autor ³ Simone Mie Sato       ³ Data ³ 13.11.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Calcula a quantidade/percentual.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CTB120Rat()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T./.F.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CTBA120                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb120QtPc(nQuant,nPerc)

Local aSaveArea	:= GetArea()
Local aTamQtd	:= TAMSX3("CTJ_QTDTOT")
Local nDecQtd	:= aTamQtd[2]
Local nRet		:= 0

If nQuant == 0      //Se esta calculando a quantidade distribuida
	nRet	:= (nPerc*nQtdTot) / 100
	nRet	:= Round(nRet, 2)
ElseIf nPerc == 0 	//Se esta calculando o percentual distribuido
	nRet	:= (nQuant/nQtdTot) * 100
	If FunName() == "CTBA120"
		nRet := Round(nRet,nDecQtd+2)
		Ct120Exibe(nRet,.F.)
	EndIf
EndIf

RestArea(aSaveArea)

Return(nRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBA120   ºAutor  ³Marcos S. Lobo      º Data ³  02/25/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta rateios que tiveram a sequencia (linha) 001 excluida º±±
±±º          ³na alteracao, renumerando a sequencia 002 para 001.         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CT120AjSeq()

Local cFilCTJ := xFilial("CTJ")
Local cSeq1	  := "0001"
Local nLidos  := 0
Local nAdjust := 0
Local nTotReg := 0

#IFDEF ENGLISH
	If !MsgYesNo("This program will adjust the line sequence in CTJ table. Proceed ?")
		Return
	EndIf
#ELSE
	If !MsgYesNo("Esta rotina efetua o ajuste das linhas de Rateio Externo. Continuar ?")
		Return
	EndIf
#ENDIF
dbSelectArea("CTJ")
cSeq1	:= StrZero(1,Len(CTJ->CTJ_SEQUEN))
nTotReg := RecCount()
dbSetOrder(1)
dbSeek(cFilCTJ,.T.)
While !Eof()
	If CTJ->CTJ_SEQUEN <> cSeq1
		RecLock("CTJ",.F.)
		Field->CTJ_SEQUEN := cSeq1
		CTJ->(MsUnlock())
		nAdjust++
	EndIf
	dbSeek(cFilCTJ+Soma1(CTJ->CTJ_RATEIO),.T.)
	nLidos++
	If nLidos > nTotReg
		Exit
	Endif
EndDo

#IFDEF ENGLISH
	MsgInfo(alltrim(str(nAdjust))+" records(s) affected.","Table: CTJ")
#ELSE
	MsgInfo("Ajuste efetuado em "+alltrim(str(nAdjust))+" registro(s).","Tabela CTJ")
#ENDIF

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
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
Local aRotina := { { OemToAnsi(STR0001),"AxPesqui", 0 , 1,,.F.},;   //"Pesquisar"
							{ OemToAnsi(STR0002),"Ctb120Cad", 0 , 2},;  //"Visualizar"
							{ OemToAnsi(STR0003),"Ctb120Cad", 0 , 3},;  //"Incluir"
							{ OemToAnsi(STR0004),"Ctb120Cad", 0 , 4},;  //"Alterar"
							{ OemToAnsi(STR0005),"Ctb120Cad", 0 , 5} }  //"Excluir"
Return(aRotina)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CT120EntAdic ºAutor  ³Microsiga        º Data ³  11/05/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Função auxiliar para obtencao do valor contido nos campos   º±±
±±º          ³de Debito/Credito das entidades adicionais exceto o infor-  º±±
±±º			 |mado via parametro                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CT120EntAdic(cCampo)

Local cRet      := ""
Default cCampo  := ""

Do Case
	Case cCampo == "EC05DB"
		If(_lCpoEnt06,cRet := TMP->(CTJ_EC06DB),Nil)
		If(_lCpoEnt07,cRet += TMP->(CTJ_EC07DB),Nil)
		If(_lCpoEnt08,cRet += TMP->(CTJ_EC08DB),Nil)
		If(_lCpoEnt09,cRet += TMP->(CTJ_EC09DB),Nil)

	Case cCampo == "EC06DB"
		If(_lCpoEnt05,cRet := TMP->(CTJ_EC05DB),Nil)
		If(_lCpoEnt07,cRet += TMP->(CTJ_EC07DB),Nil)
		If(_lCpoEnt08,cRet += TMP->(CTJ_EC08DB),Nil)
		If(_lCpoEnt09,cRet += TMP->(CTJ_EC09DB),Nil)

	Case cCampo == "EC07DB"
		If(_lCpoEnt05,cRet := TMP->(CTJ_EC05DB),Nil)
		If(_lCpoEnt06,cRet += TMP->(CTJ_EC06DB),Nil)
		If(_lCpoEnt08,cRet += TMP->(CTJ_EC08DB),Nil)
		If(_lCpoEnt09,cRet += TMP->(CTJ_EC09DB),Nil)

	Case cCampo == "EC08DB"
		If(_lCpoEnt05,cRet := TMP->(CTJ_EC05DB),Nil)
		If(_lCpoEnt06,cRet += TMP->(CTJ_EC06DB),Nil)
		If(_lCpoEnt07,cRet += TMP->(CTJ_EC07DB),Nil)
		If(_lCpoEnt09,cRet += TMP->(CTJ_EC09DB),Nil)

	Case cCampo == "EC09DB"
		If(_lCpoEnt05,cRet := TMP->(CTJ_EC05DB),Nil)
		If(_lCpoEnt06,cRet += TMP->(CTJ_EC06DB),Nil)
		If(_lCpoEnt07,cRet += TMP->(CTJ_EC07DB),Nil)
		If(_lCpoEnt08,cRet += TMP->(CTJ_EC08DB),Nil)

	Case cCampo == "EC05CR"
		If(_lCpoEnt06,cRet := TMP->(CTJ_EC06CR),Nil)
		If(_lCpoEnt07,cRet += TMP->(CTJ_EC07CR),Nil)
		If(_lCpoEnt08,cRet += TMP->(CTJ_EC08CR),Nil)
		If(_lCpoEnt09,cRet += TMP->(CTJ_EC09CR),Nil)

	Case cCampo == "EC06CR"
		If(_lCpoEnt05,cRet := TMP->(CTJ_EC05CR),Nil)
		If(_lCpoEnt07,cRet += TMP->(CTJ_EC07CR),Nil)
		If(_lCpoEnt08,cRet += TMP->(CTJ_EC08CR),Nil)
		If(_lCpoEnt09,cRet += TMP->(CTJ_EC09CR),Nil)

	Case cCampo == "EC07CR"
		If(_lCpoEnt05,cRet := TMP->(CTJ_EC05CR),Nil)
		If(_lCpoEnt06,cRet += TMP->(CTJ_EC06CR),Nil)
		If(_lCpoEnt08,cRet += TMP->(CTJ_EC08CR),Nil)
		If(_lCpoEnt09,cRet += TMP->(CTJ_EC09CR),Nil)

	Case cCampo == "EC08CR"
		If(_lCpoEnt05,cRet := TMP->(CTJ_EC05CR),Nil)
		If(_lCpoEnt06,cRet += TMP->(CTJ_EC06CR),Nil)
		If(_lCpoEnt07,cRet += TMP->(CTJ_EC07CR),Nil)
		If(_lCpoEnt09,cRet += TMP->(CTJ_EC09CR),Nil)

	Case cCampo == "EC09CR"
		If(_lCpoEnt05,cRet := TMP->(CTJ_EC05CR),Nil)
		If(_lCpoEnt06,cRet += TMP->(CTJ_EC06CR),Nil)
		If(_lCpoEnt07,cRet += TMP->(CTJ_EC07CR),Nil)
		If(_lCpoEnt08,cRet += TMP->(CTJ_EC08CR),Nil)

EndCase

Return(cRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ctb120IniVar ºAutor  ³Microsiga        º Data ³  06/05/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Analise da existencia dos campos das novas entidades       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ctb120IniVar()

If _lCpoEnt05 == Nil
	_lCpoEnt05 := CTJ->(FieldPos("CTJ_EC05CR")>0 .And. FieldPos("CTJ_EC05DB")>0)
EndIf

If _lCpoEnt06 == Nil
	_lCpoEnt06 := CTJ->(FieldPos("CTJ_EC06CR")>0 .And. FieldPos("CTJ_EC06DB")>0)
EndIf

If _lCpoEnt07 == Nil
	_lCpoEnt07 := CTJ->(FieldPos("CTJ_EC07CR")>0 .And. FieldPos("CTJ_EC07DB")>0)
EndIf

If _lCpoEnt08 == Nil
	_lCpoEnt08 := CTJ->(FieldPos("CTJ_EC08CR")>0 .And. FieldPos("CTJ_EC08DB")>0)
EndIf

If _lCpoEnt09 == Nil
	_lCpoEnt09 := CTJ->(FieldPos("CTJ_EC09CR")>0 .And. FieldPos("CTJ_EC09DB")>0)
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CT120QTVALºAutor  ³Alvaro Camillo Neto º Data ³  08/04/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida quantidade digitada                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CT120QTVAL()
Local lRet := .T.

If M->CTJ_QTDDIS > nQtdTot
	Help("  ",1,"CT120QTDDIS",,STR0021 +CRLF+STR0022 ,1,0) //"Quantidade Inválida."##"Quantidade não deve ultrapassar o valor a distribuir"
	lRet := .F.
EndIf

If M->CTJ_QTDDIS < 0.00
	Help("  ",1,"CT120QTDNEG",,STR0021 +CRLF+STR0023 ,1,0) //"Quantidade Inválida."##"Quantidade deve ser positiva"
	lRet := .F.
EndIf

Return lRet
