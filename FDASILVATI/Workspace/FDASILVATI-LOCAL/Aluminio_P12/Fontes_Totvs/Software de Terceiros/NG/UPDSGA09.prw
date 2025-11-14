#INCLUDE "Protheus.ch"

#DEFINE Versao 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA09
Alteracao do tipo do campo TBA_NUMMTR, para Alfanumerico.
Em referencia ao campo TDI_NUMMTR.

@author Hugo R. Pereira
@since 03/09/2012
@version MP10
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDSGA09()

	Local cModulo := "SGA" 
	Local bPrepar := {|| UPD09INI() }
	Local nVersao := Versao
	Local bFinish := {||}

	NGCriaUpd( cModulo, bPrepar, nVersao, bFinish )

Return 

//---------------------------------------------------------------------
/*/{Protheus.doc} UPD09INI
Funcao que carrega variaveis para alteracao do dicionario.

@author Hugo R. Pereira
@since 03/09/2012
@version MP10
@return Nil
/*/
//---------------------------------------------------------------------
Static Function UPD09INI()
	
	aSX2 		 := {}
	aSx3Alter := {}
	
	// Preparando SX2
	aAdd( aSX2, { "TBA", Nil , Nil , Nil, Nil, Nil, Nil } )

	// Preparando SX3
	aAdd( aSx3Alter, { "TBA" , "TBA_NUMMTR" , "X3_TIPO"    , "C"  } )
	aAdd( aSx3Alter, { "TBA" , "TBA_NUMMTR" , "X3_PICTURE" , "@!" } )

Return