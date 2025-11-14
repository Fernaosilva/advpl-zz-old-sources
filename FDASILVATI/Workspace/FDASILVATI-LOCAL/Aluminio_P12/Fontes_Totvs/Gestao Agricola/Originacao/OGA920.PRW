#INCLUDE "OGA920.ch"
#include "protheus.ch"
#include "fwmvcdef.ch"


/** {Protheus.doc} OGA920
Rotina para cadastro de espécies de variedades de grãos

@param: 	Nil
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos
*/
Function OGA920()

Alert("Aviso. Essa rotina está descontinuada.")

Return( Nil )


/** {Protheus.doc} MenuDef
Função que retorna os itens para construção do menu da rotina

@param: 	Nil
@return:	aRotina - Array com os itens do menu
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		OGA920 - Espécies
*/
Static Function MenuDef()
Local aRotina := {}

Alert("Aviso. Essa rotina está descontinuada.")

Return( aRotina )


/** {Protheus.doc} ModelDef
Função que retorna o modelo padrao para a rotina

@param: 	Nil
@return:	oModel - Modelo de dados
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		OGA920 - Espécies
*/
Static Function ModelDef()

Local oModel := MPFormModel():New( "OGA920", , {| oModel | PosModelo( oModel ) } )

Alert("Aviso. Essa rotina está descontinuada.")

Return( oModel )


/** {Protheus.doc} ViewDef
Função que retorna a view para o modelo padrao da rotina

@param: 	Nil
@return:	oView - View do modelo de dados
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		OGA920 - Espécies
*/
Static Function ViewDef()

Local oView    := FWFormView():New()

Alert("Aviso. Essa rotina está descontinuada.")

Return( oView )