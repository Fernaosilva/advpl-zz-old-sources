#include "rwmake.ch"

User Function Crwsc102()

SetPrvt("CCRWALIAS,NCRWORDER,NCRWRECNO,NCRWORDERC1,NCRWRECNOC1,NCRWCONT")
SetPrvt("NCRWPRODUTO,NCRWCC,NCRWQUANT,CPRODUTO,CCC,NQUANT")
SetPrvt("NCRWRET,CCRWMV,CCRWMV2,")

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CRWSC102 ³ Autor ³ A.Marion (Paiom)      ³ Data ³ 02/01/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Disparado pelo gatilho no campo C1_QUANT.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Valida Centro de Custo por produto.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCOM                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Felipe     ³11/09/06³      ³ Valida CC para produtos 022092           ³±±
±±³ Cristiane  ³05/10/06³      ³ Inclui o produto 90                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

cCRWAlias := Alias()
nCRWOrder := IndexOrd()
nCRWRecno := Recno()

DbSelectArea("SC1")
nCRWOrderC1 := IndexOrd()
nCRWRecnoC1 := Recno()
_cCodTin    := GetMv("CC_CODTIN")

For nCRWCont := 1 to Len(aHeader)

    If AllTrim(aHeader[nCRWCont][2]) == "C1_PRODUTO"
       nCRWProduto := nCRWCont
    Endif
    If AllTrim(aHeader[nCRWCont][2]) == "C1_CC"     
       nCRWCC := nCRWCont
    Endif
    If AllTrim(aHeader[nCRWCont][2]) == "C1_QUANT"  
       nCRWQuant := nCRWCont
    Endif


Next

cProduto := aCols[n,nCRWProduto]
cCC      := aCols[n,nCRWCC]
nQuant   := aCols[n,nCRWQuant]
nCRWRet  := nQuant

*----------------------------------------------*
* Alterado por Cristiane - 05/10/2006                *
*----------------------------------------------*
_cProdCC := GetMv("CE_PRODCC")
If SubStr(cProduto,1,2) $ _cProdCC
*----------------------------------------------*
   cCRWMv  := "MV_CRWCC" + SubStr(cProduto,1,2)
   cCRWMv2 := GetMv(cCRWMv)

   If SubStr(cCC,1,1) <> ALLTRIM(SX6->X6_CONTEUD)
      Alert("Centro de Custo invalido. Favor verificar.")
      nCRWRet := 0
   Endif
   
/*----------------------------------------------*
 * Alterado por Felipe - 11/09/2006 - Valida CC *
 *----------------------------------------------*/
ElseIf SubStr(cProduto,1,6) $ _cCodTin
   
	If Empty(cCC)
		Alert("Centro de Custo e obrigatorio para esse produto. Favor verificar.")
        nCRWRet := 0
  	EndIf
/*----------------------------------------------*/  	
	
Endif

DbSelectArea("SC1")
DbSetOrder(nCRWOrderC1)
DbGoTo(nCRWRecnoC1)

DbSelectArea(cCRWAlias)
DbSetOrder(nCRWOrder)
DbGoTo(nCRWRecno)

Return(nCRWRet)