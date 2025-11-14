#INCLUDE "OGA350.ch"
#include "protheus.ch"
#include "fwmvcdef.ch"

#define COL_COUNT		9
#define COL_MARK 		1
#define COL_ITEM		2
#define COL_DOC			3
#define COL_ITEROM		4
#define COL_QTDFIS		5
#define COL_SALDO		6
#define COL_QTDFIX		7
#define COL_VAZIO		9


/** {Protheus.doc} OGA350
Rotina de amarraçoes de Contratos x Fixacoes x Documento Fiscal

@param: 	Nil
@author: 	Fernando Pereira Leite
@since: 	23/06/2013
@Uso: 		SIGAAGR - Originação de Grãos
*/
Function OGA350()

	Alert("Aviso. Essa rotina está descontinuada.")

Return( )

/** {Protheus.doc} MenuDef
Função que retorna os itens para construção do menu da rotina

@param: 	Nil
@return:	aRotina - Array com os itens do menu
@author: 	Fernando Pereira Leite
@since: 	25/07/2013
@Uso: 		OGA010 - Entidades
*/
Static Function MenuDef()    
Local aRotina := {}

	Alert("Aviso. Essa rotina está descontinuada.")

Return( aRotina )

/** {Protheus.doc} OGA350A()
Funcao para vincular ou desvincular notas a fixações

@param: 	pOpc
@return:	lRetorno - verdadeiro ou falso
@author: 	Fernando Pereira Leite
@since: 	15/10/2013
@Uso: 		OGA350 - Fixação de Preço
*/
Function OGA350A( pOpc )

	Alert("Aviso. Essa rotina está descontinuada.")
	
Return( Nil )

/** {Protheus.doc} MarcaUm
Funcao para seleção de notas a serem vinculadas
@param:	aItsMrk
@param:	nLinMrk
@author: 	Fernando Pereira Leite 
@since: 	15/10/2013
@Uso: 		OGA350
*/
Static Function MarcaUm( aItsMrk, nLinMrk, pOpc )

	Alert("Aviso. Essa rotina está descontinuada.")

Return( Nil )

/** {Protheus.doc} EditQtd
Funcao para alterar a quantidade parcial a ser fixada
@param:		Nil
@author: 	Fernando Pereira Leite 
@since: 	26/07/2013
@Uso: 		OGA350
*/

Static Function EditQtd( pOpc )

	Alert("Aviso. Essa rotina está descontinuada.")

Return( Nil )