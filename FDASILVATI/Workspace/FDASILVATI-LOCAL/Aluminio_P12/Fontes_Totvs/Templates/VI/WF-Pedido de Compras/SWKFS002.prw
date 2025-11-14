#include "tbiconn.ch"
#include "tbicode.ch"
#include "tOPCONN.ch"

/*-----------------------------------------------------------------------------+
* Programa  * SWKFS002  º Business Inteligence         * Data ³  27/03/2002    *
*------------------------------------------------------------------------------*
*Objetivo   * Programa Schedulado para envio de E-mail do Pedido de Compra     *
+------------------------------------------------------------------------------+
| Parametros| SC7->C7_WFFLAG  Empty  - Nao enviado   // !Empty  - Enviado      |
*---------------------------------------------------------------------------- */
                                                                                   
User function tst002
	T_TPLWFPC({'99','01'})


TEMPLATE FUNCTION TPLWFPC(aParam)
Local _cQuery , _ai

Prepare Environment Empresa aParam[1] Filial aParam[2]
U_Console("Iniciando Processo de Aprovação de Compras")                      

/*
SELECT C7_NUM,C7_FILIAL,A.R_E_C_N_O_ AS REC FROM SC7010 A, SCR010 B
WHERE C7_NUM = CR_NUM AND C7_FILIAL  = '01' AND C	7_WFFLAG  = '' AND 
A.D_E_L_E_T_ <> '*' AND B.D_E_L_E_T_ <> '*'
*/

_cQuery:="SELECT C7_NUM,C7_FILIAL,A.R_E_C_N_O_ AS REC FROM " +RETSQLNAME('SC7')+" A, "+RETSQLNAME('SCR')+" B " 
_cQuery+=" WHERE C7_NUM = CR_NUM AND C7_FILIAL  = '"+aParam[2]+"' AND "
_cQuery+=" C7_WFFLAG <> 'W' AND A.D_E_L_E_T_ <> '*' AND B.D_E_L_E_T_ <> '*'"
_cQuery+=" ORDER BY C7_NUM"

If Select("TC7") > 0
	DbSelectArea("TC7")
	DbCloseArea()
Endif

TCQUERY _cQuery ALIAS "TC7" NEW

dbSelectArea("TC7")
dbGoTop()

_cPedAnt := space(6)
_cFilAnt := space(2)                                 
_aAlter := {}
While !TC7->(EOF())
    _nC7Req :=  TC7->REC
	_cpedido := TC7->C7_NUM
	_cFilial := TC7->C7_FILIAL 

	if _cFilial + _cPedido <> _cFilAnt + _cPedAnt
		u_console(" Chamando 01 pelo schedule "+_cFilial+_cPedido)
		U_SWKFS001(1,_cFilial+_cPedido,,1,NIL)
	endif
	
	_cPedAnt := TC7->C7_NUM
	_cFilAnt := TC7->C7_FILIAL
    // fora do if para pegar tudo que o indregua selecionou 
    aadd(_aAlter,_nC7Req)
	TC7->(dbskip())
EndDo

// fora do while para não desposicionar o filtro.
for _ai := 1 to len(_aAlter)
DBSelectArea("SC7")                                     	
dbsetorder(1) // soh para garantir
dbgoto(_aAlter[_ai])  
reclock("SC7",.F.)
	SC7->C7_WFFLAG := "W"
msunlock()
next

dbSelectArea('TC7')
dbCloseArea()

RETURN    

User Function WFRet()
   WFReturn({"99","01"},.T.)
Return