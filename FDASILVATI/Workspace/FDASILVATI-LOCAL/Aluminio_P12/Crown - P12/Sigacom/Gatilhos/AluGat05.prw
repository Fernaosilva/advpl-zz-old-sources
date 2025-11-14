#include "rwmake.ch"
#include "PROTHEUS.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA  ³ ALUGAT05 ³ Alberto             ³ Data ³ 05/03/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Disparado pelo gatilho no campo D1_COD seq. 008  ³±±
±±³          ³ Verifica se o fornecedor pertence ao SUFRAMA e   ³±±
±±³          ³ se o TES calcula PIS/COFINS, para exigir que o   ³±±
±±³          ³ cod.produto utilize excecao fiscal.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compras                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUGAT05()

_nDISAlias := Alias()
_nDISOrder := IndexOrd()
_nDISRecno := Recno()

DbSelectArea("SF4")
_nDISOrdF4 := IndexOrd()
_nDISRecF4 := Recno()

DbSelectArea("SB1")
_nDISOrdB1 := IndexOrd()
_nDISRecB1 := Recno()

DbSelectArea("SA2")
_nDISOrdA2 := IndexOrd()
_nDISRecA2 := Recno()

_cDISRet := ""

For _nDISCont := 1 to Len(aHeader)

    If AllTrim(aHeader[_nDISCont][2]) == "D1_COD"
       _nDISCod := _nDISCont
    Endif

    If AllTrim(aHeader[_nDISCont][2]) == "D1_TES"
       _nDISTES := _nDISCont
    Endif
Next

_cTES   := aCols[n,_nDISTES]
_cCod   := aCols[n,_nDISCod]

If !Empty(_cTES) .And. cTipo == 'N'  // cTipo. Variavel publica do sistema. Define o tipo da nota

   DbSelectArea("SF4")
   DbSetOrder(1)
   DbSeek(xFilial("SF4") + _cTES)
   If F4_PISCOF <>'4' // Calcula PIS/COFINS
	   DbSelectArea("SA2")
	   DbSetOrder(1)
	   DbSeek(xFilial("SA2") + cA100FOR+cLoja)
	   If found()
    	  If !EMPTY(A2_CODMUN) // Campo codigo municipio zona franca
        	 If empty(A2_GRPTRIB) 
				ALERT("Obrigatorio preencher o grupo de tributaçãoo (Exceção Fiscal) do Fornecedor. Verificar no cadastro de fornecedor.")
    	     Else
				 DbSelectArea("SB1")
				 DbSetOrder(1)
				 DbSeek(xFilial("SB1") + _cCOD)
		         If  empty(B1_GRTRIB) 
					ALERT("Obrigatorio preencher o grupo de tributaçãoo (Exceção Fiscal) do Produto. Verificar no cadastro de produto.")
            	 Else
	    			_cDISRet := _cCod
	             Endif 
    	     Endif 
          Else
             _cDISRet := _cCod
	      Endif
	   Endif
   Else
       _cDISRet := _cCod
   Endif
Else
   _cDISRet := _cCod
Endif

DbSelectArea("SB1")
DbSetOrder(_nDISOrdB1)
DbGoTo(_nDISRecB1)

DbSelectArea("SF4")
DbSetOrder(_nDISOrdF4)
DbGoTo(_nDISRecF4)

DbSelectArea("SA2")
DbSetOrder(_nDISOrdA2)
DbGoTo(_nDISRecA2)

DbSelectArea(_nDISAlias)
DbSetOrder(_nDISOrder)
DbGoTo(_nDISRecno)

Return(_cDISRet)       