#include "protheus.CH"
#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FORXPRO  ³ Autor ³  Choite               ³ Data ³ 04/12/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Replica produtoxfornecedor considerando codigo+cor         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Grade                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function FORXPRO()
Local K
Local aRegs := {}
Local cMascGrad := AllTrim(GetMV("MV_MASCGRD"))
Local cTamPai   := Val(SubStr(cMascGrad, 1, At(",", cMascGrad) - 1))

DbSelectArea("SA5")
DbSetOrder(2)
DbGoTop()
WHILE !EOF()
	aAdd(aRegs, {A5_PRODUTO, A5_FORNECE, A5_LOJA, A5_NOMEFOR})
	DbSkip()
END

For K := 1 TO Len(aRegs)
	DbSelectArea("SB1")
	DbSetOrder(1)
	IF DbSeek(xFilial("SB1") + SubStr(aRegs[K, 1], 1, cTamPai))
		WHILE !Eof() .AND. SubStr(SB1->B1_COD, 1, cTamPai) == SubStr(aRegs[K, 1], 1, cTamPai)
			IF !SA5->(DbSeek(xFilial("SA5") + SB1->B1_COD + aRegs[k, 2] + aRegs[K, 3])) /*.And. SubStr(SB1->B1_COD, 11, 2) == "00"*/
				RecLock("SA5", .T.)
				SA5->A5_FILIAL  := xFilial("SA5")
				SA5->A5_PRODUTO := SB1->B1_COD
				SA5->A5_FORNECE := aRegs[K, 2]
				SA5->A5_LOJA	 := aRegs[K, 3]
				SA5->A5_NOMEFOR := aRegs[K, 4]
				SA5->A5_NOMPROD := SB1->B1_DESC
				MsUnlock()
			ENDIF
			DbSelectArea("SB1")
			DbSkip()
		END
	ENDIF
Next
RETURN(.T.)
