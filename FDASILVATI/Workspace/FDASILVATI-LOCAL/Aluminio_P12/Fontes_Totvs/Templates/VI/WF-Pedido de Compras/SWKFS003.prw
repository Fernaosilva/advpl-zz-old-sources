#include "rwmake.ch"
#include "TbiConn.ch"
#include "TbiCode.ch"

/*-----------------------------------------------------------------------------+
* Programa  * SWKFS003  º Business Inteligence         * Data ³  13/09/2001    *
*------------------------------------------------------------------------------*
*Objetivo   * Programa Schedulado para continuacao do processo em caso de      *
*           * liberação manual do Pedido de Compra                             *
+------------------------------------------------------------------------------+
| Parametros| CR_STATUS $ '03/04'/ CR_DATALIB == DDATABASE) / EMPTY(CR_WFFLAG) |
*---------------------------------------------------------------------------- */

User Function SWKFS003(aParam)
Local _i

Prepare Environment Empresa aParam[1] Filial aParam[2]
ChkFile("SCR",.F.,"PCB")              

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o indice de trabalho                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("PCB")
cNomArq := CriaTrab(NIL,.F.)

_cchave  := "CR_FILIAL+CR_NUM+CR_NIVEL"
_cFiltro := "CR_STATUS $ '03/04' .and. DTOS(CR_DATALIB) == '"+DTOS(DDATABASE)+"' .AND. EMPTY(CR_WFFLAG)" 
IndRegua("PCB",cNomArq,_cchave,,_cFiltro,,.F.)
nIndex := RetIndex("SCR")
#IFNDEF TOP
	dbSetIndex(cNomArq+OrdBagExt())
#ENDIF
dbSelectArea("SCR")
dbSetOrder(nIndex+1)     
DBGotop() 

_aProc := {}
While PCB->(!EOF())                          
	_cPedido := PCB->CR_NUM 
	_cNivel  := PCB->CR_NIVEL
	_cStatus := PCB->CR_STATUS
	WHILE PCB->CR_NUM == _cPedido
		_cPedido := PCB->CR_NUM 
		_cNivel  := PCB->CR_NIVEL
		_cStatus := PCB->CR_STATUS
        aadd(_aProc,PCB->(Recno()))
		PCB->(DBSKIP())
	ENDDO
	CONOUT("ENVIOU" + _cPedido)
	IF _cSTATUS == "03"
		U_SWKFS001(4,_cPedido,_cNIVEL,,NIL)
	ELSE
		U_SWKFS001(5,_cPedido,_cNIVEL,,NIL)
	ENDIF
Enddo

DBSelectArea("SCR")
RetIndex("SCR")
Ferase(cNomArq+OrdBagExt())

For _i := 1 to len(_aProc)           
	DBSelectArea("PCB")
	dbgoto(_aProc[_i])
	reclock("PCB")     
	//DESCOMENTAR	
	PCB->CR_WFFLAG := "W"
	msunlock()
Next

RETURN