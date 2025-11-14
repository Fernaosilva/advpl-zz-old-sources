#Include 'Protheus.ch'

//--------------------------------------------------------------------- 
/*/{Protheus.doc} MDTA334()
Confirmação do recibo de devolução do Epi ao funcionário. 

@author Bruno Lobo de Souza
@since 06/01/2015
@return Nil
/*/
//---------------------------------------------------------------------
Function MDTA334()

SETKEY( VK_F9, {|| NGVersao( "MDTA334", 1 ) } )

MDTA333( .T. ) //Indica que é devolução biométrica. 

Return Nil