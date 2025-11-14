#INCLUDE "CALA01D.ch"
#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CALA01D   ºAutor  ³SIGASUL/Roberto     º   Data ³    /  /   º±±
±±º                      Alterado por Avelino Santiago	Data 12/10/04     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Cadastramento da Ficha Tecnica dos produtos - Componentes º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function CALA01D()

CHKTEMPLATE("CAL")

cCodRef := Left(SB4->B4_COD, Tamp)
aCols   := {}
aRecLAL := {}

DbselectArea("SB1")
DbSetOrder(1)
DbselectArea("LAL")
DbSetOrder(1)
DbSeek( xFilial("LAL") + cCodRef )
While !Eof() .And. Left(LAL->LAL_CodRef, TamP) == cCodRef
	SB1->(Dbseek(xFilial("SB1") + LAL->LAL_COD))
	LF0->(Dbseek(xFilial("LF0") + LAL->LAL_COMPON))
	
	aAdd(aCols  , {LAL->LAL_COMPON, LF0->LF0_DESCRI, LAL->LAL_COD, SB1->B1_UM, SB1->B1_DESC, LAL->LAL_CON1, LAL->LAL_CON2, LAL->LAL_CON3, LAL->LAL_CON4, LAL->LAL_CON5, LAL->LAL_CON6, LAL->LAL_CON7,LAL_CON8,LAL_CON9,LAL_CON10,LAL_CON11,LAL_CON12, LAL->LAL_GERTAL, LAL->LAL_LOTPAD, LAL->LAL_COMPLE, .F.})
	aAdd(aRecLAL, Recno() )
	
	dbSelectArea("LAL")
	Dbskip()
End
If Len(aCols) == 0
	aAdd(aCols, {Space(Len(LAL->LAL_COMPON)), Space(Len(LF0->LF0_DESCRI)), Space(Len(LAL->LAL_COD)), Space(Len(SB1->B1_UM)), Space(Len(SB1->B1_DESC)), 0, 0, 0, 0, 0, 0, 0,0,0,0,0,0, Space(Len(LAL->LAL_GERTAL)), 0, Space(Len(LAL->LAL_COMPLE)), .F.})
EndIf

@ 100, 100 TO 600, 810 DIALOG Dcal0012 TITLE STR0001 //"FICHA - C O M P O N E N T E S"
@ 002, 002 SAY STR0002 + cCodRef + " " + SB4->B4_DESC //"Produto - "
@ 010, 002 TO 220, 355 MultiLine MOdify Delete VALID LineOK()
@ 232, 002 BUTTON STR0003 SIZE 100, 015 ACTION FConfirma() //"CONFIRMA"
@ 232, 120 BUTTON STR0004 SIZE 100, 015 ACTION Close(Dcal0012) //"ABANDONA"
ACTIVATE DIALOG Dcal0012 CENTERED
DbSelectArea("SB4")
Return

Static Function FConfirma()
Local nn, nw

nRecLAL := 0
DbSelectArea("LAL")
DbSetOrder(1)
For nn := 1 to Len(aCols)
	IF !aCols[nn, 21] .And. !Empty(aCols[nn, 1]) .and. !Empty(aCols[nn, 3])
		SB1->(Dbseek(xFilial("SB1") + LAL->LAL_COD))
		nRecLAL := nRecLAL + 1
		If nRecLAL > Len(aRecLAL)
			RecLock("LAL", .t.)
			aAdd(aRecLAL , RecNo())
		Else
			DbGoto(aRecLAL[nRecLAL])
			RecLock("LAL", .f.)
		EndIF
		LAL->LAL_FILIAL  := XFILIAL("LAL")
		LAL->LAL_CodRef  := cCodRef
		LAL->LAL_ComPon  := aCols[nn, 01]
		LAL->LAL_Cod     := aCols[nn, 03]
		LAL->LAL_Con1    := aCols[nn, 06]
		LAL->LAL_Con2    := aCols[nn, 07]
		LAL->LAL_Con3    := aCols[nn, 08]
		LAL->LAL_Con4    := aCols[nn, 09]
		LAL->LAL_Con5    := aCols[nn, 10]
		LAL->LAL_Con6    := aCols[nn, 11]
		LAL->LAL_Con7    := aCols[nn, 12]
		LAL->LAL_Con8    := aCols[nn, 13]
		LAL->LAL_Con9    := aCols[nn, 14]
		LAL->LAL_Con10  := aCols[nn, 15]
		LAL->LAL_Con11  := aCols[nn, 16]
		LAL->LAL_Con12  := aCols[nn, 17]
		LAL->LAL_GerTal  := aCols[nn, 18]
		LAL->LAL_LotPad  := aCols[nn, 19]
		LAL->LAL_Comple  := aCols[nn, 20]
		LAL->LAL_VARCOR  := IIF(SB1->B1_TPGRADE == "V", .T., .F.)
		LAL->LAL_VARTAM  := IIF(SB1->B1_TPGRADE == "V", .T., .F.)
		MsUnLock()
	Endif
Next
If nRecLAL < Len(aRecLAL)
	For nw := nRecLAL + 1 to Len(aRecLAL)
		DbGoto(aRecLAL[nW])
		RecLock("LAL", .F.)
		DbDelete()
		MsUnLock()
	Next
End
Close(Dcal0012)
Return

Static Function LineOk()
cCerto := .t.
If !aCols[n,21]
	If !aCols[ n,18] $ " N" .and. Empty(aCols[n ,19])
	ElseIf aCols[ n,18] $ " N" .and. !Empty(aCols[n ,19])
	ElseIf Empty(aCols[n ,1]) .or. Empty(aCols[n ,3]) .or.  (Empty(aCols[n ,6]) .and. Empty(aCols[n ,7]).and.Empty(aCols[n ,8]) .and. Empty(aCols[n ,9]).and.Empty(aCols[n ,10]) .and. Empty(aCols[n ,11]).and.Empty(aCols[n ,12]).and. Empty(aCols[n ,13]) .and. Empty(aCols[n ,14]).and.Empty(aCols[n ,15]) .and. Empty(aCols[n ,16]).and.Empty(aCols[n ,17]) )
		MsgBox(SubStr( cUsuario,7,13) + STR0005,STR0006,"STOP") //",Componente,material ou consumo nao informado"###"Bloqueio...."###"STOP"
		cCerto := .f.
	Else
		cCerto := .t.
	End
Else
	cCerto := .t.
Endif
DlgRefresh(DCal0012)
Return(cCerto)
