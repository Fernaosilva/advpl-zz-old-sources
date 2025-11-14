#include "Totvs.ch"
#INCLUDE "UPDMDTCH1.ch"

#Define UPDVERSAO 1
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTD0
Realiza a criação do segundo índice da tabela TO4

@type function

@source MDTR855.prw

@author Jackson Machado
@since 02/08/2016

@sample U_UPDMDTD0() 

@return Null, Sempre nulo 
/*/
//---------------------------------------------------------------------
User Function UPDMDTD0()

	Local cModulo := "MDT" 
	Local bPrepar := { | | fInicio() }
	Local nVersao := UPDVERSAO
	NGCriaUpd( cModulo , bPrepar , nVersao )

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fInicio
Funcao que carrega variaveis para alteracao do dicionario.

@type function

@source MDTR855.prw

@author Jackson Machado
@since 02/08/2016

@sample fInicio() 

@return Null, Sempre nulo 
/*/
//---------------------------------------------------------------------
Static Function fInicio()

	aSX2 := {}
	aSX3 := {}
	aSIX := {}
	aSX7 := {}
	aSX9 := {}
	aHelp := {}

	//Tabelas utilizadas
	aAdd( aSX2 , { "TO4" } )

	//---------------------------------------------
	//Criação de Índice Medidas de Controle
	//---------------------------------------------
	aAdd( aSIX , { "TO4" , "2" , "TO4_FILIAL+TO4_NOMCTR+TO4_CONTRO" , STR0005 + " + " + STR0007 , STR0005 + " + " + STR0007 , STR0005 + " + " + STR0007 , "S" , "S" } )
	
Return