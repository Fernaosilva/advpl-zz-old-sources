#INCLUDE "RWMAKE.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSEDI004  ºAutor  ³ Otacilio A. JUnior º Data ³ 18/10/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Busca o tipo de Nascimento.                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico EDI Convenios.                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function HSEDI004

_cAlias := GetArea()
_cCodTxc:= PADL(ALLTRIM(GR0->GR0_CODSER),8,"0")
_cEspec := " "

If GR0->GR0_TIPSER == "3"
	DbSelectArea("GAA")
	DbSetOrder(1)
	If DbSeek(xFilial("GAA")+GR0->GR0_CODSER)
		DbSelectArea("GAB")
		DbSetOrder(1)
		If DbSeek(xFilial("GAB")+GAA->GAA_CODTXD)
			While !eof() .And. GAA->GAA_CODTXD == GAB->GAB_CODTXD
				If GAD->GAD_CODCON+GAD->GAD_CODPLA == GAB->GAB_CODCON+GAB->GAB_CODPLA
					_cCodTxc:= PADL(ALLTRIM(GAB->GAB_CODTXC),8,"0")
				EndIf
				DbSkip()
			End
		EndIf
	EndIf
EndIf

If GAD->GAD_CODCON == "042" .AND. AllTrim(GR0->GR0_CODSER) == "00010014"
	DbSelectArea("GBO")
	DbSetOrder(8)
	If DbSeek(xFilial("GBO")+GAD->GAD_REGATE+AllTrim(GR0->GR0_CODSER))
		If !Empty(GBO->GBO_ESPEC)
			DbSelectArea("GCR")
			DbSetOrder(2)
			If DbSeek(xFilial("GCR")+GAD->GAD_CODCON+AllTrim(GR0->GR0_CODSER))
				While !eof() .And. AllTrim(GAD->GAD_CODCON+GR0->GR0_CODSER) == AllTrim(GCR->GCR_CODCON+GCR->GCR_CODPRO)
					If  GCR->GCR_CODESP == GBO->GBO_ESPEC
						_cCodTxc:= PADL(ALLTRIM(GCR->GCR_CPROUT),8,"0")
						EXIT
					EndIf
					DbSkip()
				End
			EndIf
		Else
			DbSelectArea("GBJ")
			DbSetOrder(1)
			DbSeek(xFilial("GBJ")+GBO->GBO_CODCRM)
			_cEspec:= GBJ->GBJ_ESPEC1
			
			DbSelectArea("GCR")
			DbSetOrder(2)
			If DbSeek(xFilial("GCR")+GAD->GAD_CODCON+GR0->GR0_CODSER)
				While !eof() .And. AllTrim(GAD->GAD_CODCON+GR0->GR0_CODSER) == AllTrim(GCR->GCR_CODCON+GCR->GCR_CODPRO)
					If GCR->GCR_CODESP == _cEspec
						_cCodTxc:= PADL(ALLTRIM(GCR->GCR_CPROUT),8,"0")
						EXIT
					EndIf
					DbSkip()
				End
			EndIf
		EndIf
	EndIf
EndIf

RestArea(_cAlias)

Return(_cCodTxc)
