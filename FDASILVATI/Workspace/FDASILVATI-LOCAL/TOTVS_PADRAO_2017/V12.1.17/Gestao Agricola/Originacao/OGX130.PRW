#Include 'OGX130.ch'
#Include 'Protheus.ch'

/**{Protheus.doc} OGX130
Validação na Inclusão de Títulos a receber
garantindo que o título a ser incluso já não exista
e também que esteja amarrado a um contrato.
@param: 	Nil
@author: 	Fernando Pereira Leite
@since: 	03/05/2013
@Uso: 		SIGAFIN - Financeiro
@Alterado Por: Marcelo R. Ferrari
Alterado em: 19/08/2014
**/
//Programa Original: ARMXPE14.PRW

Function OGX130()
Local lRetorno 	:= .T.
	If FindFunction("OGXUTOG") //Encontra a função
		If OGXUTOG()
			If FindFunction("OGX130A")
				lRetorno := OGX130A()
			Endif
		Endif 
	EndIf	
Return( lRetorno )