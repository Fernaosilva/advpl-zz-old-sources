#include "rwmake.ch"

User Function Crwsd102()

SetPrvt("CCRWALIAS,NCRWORDER,NCRWRECNO,NCRWORDERD1,NCRWRECNOD1,NCRWCONT")
SetPrvt("NCRWPRODUTO,NCRWCC,NCRWTES,NCRWRCC,nRatCC,CPRODUTO,CCC,CTES")
SetPrvt("CCRWRET,CCRWMV,CCRWMV2,CTMP")

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ CRWSD102 ³AUTOR: ³ A.Marion (Paiom)      ³DATA: ³ 04/01/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³Disparado pelo gatilho, campo D1_TES Valida C.C. X produto. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³  Compras                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³CHAMADO³        ALTERACAO OCORRIDA 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cristiane      ³11/03/13³265216 ³Tratar rateio de centro de custo      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

cCRWAlias := Alias()
nCRWOrder := IndexOrd()
nCRWRecno := Recno()

DbSelectArea("SD1")
nCRWOrderD1 := IndexOrd()
nCRWRecnoD1 := Recno()

For nCRWCont := 1 to Len(aHeader)

    If AllTrim(aHeader[nCRWCont][2]) == "D1_COD"
       nCRWProduto := nCRWCont
    Endif
    If AllTrim(aHeader[nCRWCont][2]) == "D1_CC"
       nCRWCC := nCRWCont
    Endif
    If AllTrim(aHeader[nCRWCont][2]) == "D1_TES"
       nCRWTES := nCRWCont
    Endif  
 *------------------------------*
 * Incluido por Cristiane 11/03/13 *
 *------------------------------*     
 
    nPosRateio	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D1_RATEIO"} ) 
  
Next

cProduto := aCols[n,nCRWProduto]
cCC      := aCols[n,nCRWCC]
cTES     := aCols[n,nCRWTES]
cCRWRet  := cTES       
nRatCC   :=  aCols[n][nPosRateio]

If SubStr(cProduto,1,2) $ "51/52/91"

   cCRWMv  := "MV_CRWCC" + SubStr(cProduto,1,2)
   cCRWMv2 := GetMv(cCRWMv)

   If SubStr(cCC,1,1) <> ALLTRIM(SX6->X6_CONTEUD) .AND.  nRatCC <> '1'
 *------------------------------*        
      Alert("Centro de Custo invalido. Favor verificar.")
      cCRWRet := ""
   Endif

Endif

If SubStr(cProduto,1,2) $ "05/06/07"

   cCRWMv  := "MV_CRWCC" + SubStr(cProduto,1,2)
   cCRWMv2 := GetMv(cCRWMv)

   If cTES $ ALLTRIM(SX6->X6_CONTEUD)
      Alert("TES Invalido. Favor verificar.")
      cCRWRet := ""
   Endif

Endif

If SubStr(cProduto,1,1) = "9"

   cCRWMv  := "MV_CRWCC" + SubStr(cProduto,1,1)
   cCRWMv2 := GetMv(cCRWMv)

   If cTES $ ALLTRIM(SX6->X6_CONTEUD)
      Alert("TES Invalido. Favor verificar.")
      cCRWRet := ""
   Endif

Endif

If !Empty(cCRWRet)
	cTmp := "X"
Else
	cTmp := ""
Endif

DbSelectArea("SD1")
DbSetOrder(nCRWOrderD1)
DbGoTo(nCRWRecnoD1)

DbSelectArea(cCRWAlias)
DbSetOrder(nCRWOrder)
DbGoTo(nCRWRecno)

Return(cTmp)