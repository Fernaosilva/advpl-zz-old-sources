#include "protheus.ch"
#include "ogx220.ch"

/** {Protheus.doc} OGX220
Rotina chamada através do Pedido de Venda 
( MATA410 - nao passa ao incluir  apenas alterar/copia/visualiza) 
@author: 	Vanilda Moggio
@since: 	24/03/2015
@Uso: 		SIGAAGR - Gestão Agrícola
**/

//Programa Original: ARMXPE11
Function OGX220()
Local lRetorno 	:= .T.
	/**	if nModulo==67 .and. INCLUI 
			if Vazio(M->ADA_CODSAF )
				lRetorno:= .F.
				MsgAlert(STR0001, "")
			EndIf
		EndIf **/
Return( lRetorno )