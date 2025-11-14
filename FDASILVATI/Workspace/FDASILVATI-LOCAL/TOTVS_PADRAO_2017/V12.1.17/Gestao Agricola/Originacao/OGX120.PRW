#INCLUDE "OGX120.ch"
#Include 'Protheus.ch'

/**{Protheus.doc} OGX120
Validação na Baixa de Títulos a pagar
Gerar titulos de comissao para a corretora
@param: 	Nil
@author: 	José Leite de Barros Neto
@since: 	15/07/2013
@Uso: 		SIGAFIN - Financeiro
**/
//Programa Original: ARMXPE16.PRW
Function OGX120()
	If FindFunction("OGXUTOG") //Encontra a função
		If OGXUTOG()
			If FindFunction("OGX120A")
				OGX120A()
		   Endif
		Endif 
	EndIf
	
Return( Nil )	