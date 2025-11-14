#include "protheus.ch"
#include "ogx220.ch"


//Programa Original: ARMXPE11
/** {Protheus.doc} OGX220
Rotina chamada através do Pedido de Venda
( MATA410 - nao passa ao incluir  apenas alterar/copia/visualiza)
@author: 	Vanilda Moggio
@since: 	24/03/2015
@Uso: 		SIGAAGR - Gestão Agrícola
**/
Function OGX220(cOpcao)
	Local lRetorno 	:= .T.

	if SuperGetMv("MV_AGRORI",,.F.) .AND. !ISINCALLSTACK("OGA300")
		if  cOpcao == 'C'
			SC5->C5_TRCNUM := "0"
		elseif  cOpcao == 'A'
			if 	!(empty(SC5->C5_TRCNUM)) .or. SC5->C5_TRCNUM != "0"
				dbselectarea('NKT')
				NKT->( dbSetOrder( 1 ) )
				If dbSeek(fwxfilial("NKT")+SC5->C5_TRCNUM) .and. !(Empty(NKT_NUMPED))
					Alert(STR0002) //#Pedido de Venda para troca deve ser alterado no Acordo de Troca
					lRetorno 	:= .F.
				endif
			Endif
		elseif  cOpcao == 'E'
			if 	!(empty(SC5->C5_TRCNUM)) .or. SC5->C5_TRCNUM != "0"
				dbselectarea('NKT')
				NKT->( dbSetOrder( 1 ) )
				If dbSeek(fwxfilial("NKT")+SC5->C5_TRCNUM) .and. !empty(NKT_NUMPED)
					Alert(STR0003) //#Pedido de Venda para troca deve ser eliminado no Acordo de Troca
					lRetorno 	:= .F.
				endif
			Endif
		elseif cOpcao == 'L'
			dbselectarea('NKT')
			NKT->( dbSetOrder( 1 ) )
			If dbSeek(fwxfilial("NKT")+SC5->C5_TRCNUM) .and. (NKT_STATUS == '01')
				Alert(STR0004) //#Acordo de troca deve estar liberado
				lRetorno 	:= .F.
			endif
		Endif
	Endif

Return( lRetorno )
