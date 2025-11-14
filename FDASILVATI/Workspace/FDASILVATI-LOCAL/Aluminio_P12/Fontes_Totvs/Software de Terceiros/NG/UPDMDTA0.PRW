#Include "Protheus.ch"

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTA0
Update que cria campos 

@author Jean Pytter da Costa
@since 11/03/2014
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDMDTA0()

	Local cModulo := "MDT"
	Local bPrepar := {|| UPDMDTA0IN() } 
	Local nVersao := 1
	
	NGCriaUpd(cModulo,bPrepar,nVersao)	
Return 

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTA0IN
Funcao que carrega variáveis para alteração do dicionário.

@author Jean Pytter da Costa
@since 11/03/2014
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function UPDMDTA0IN()

	//-------------------------------------------
	//Variáveis PRIVATE utilizadas pelo NGCRIUPD
	//-------------------------------------------
	
	aSX2 := {}
	aSX3Alter := {}
	
	//--------------------------
	//Cria ou altera tabela SX2
	//--------------------------

	aAdd(aSX2,{"TM8"})
	aAdd(aSX2,{"TM6"})
	
	
	//--------------------------------------------------------
	//Inclui novo campo ou altera informações caso já exista
	//--------------------------------------------------------
	
	aAdd( aSx3Alter, { "TM8" , "TM8_LIMMIN" , "X3_TAMANHO"    , 13 } )
	aAdd( aSx3Alter, { "TM8" , "TM8_LIMMIN" , "X3_DECIMAL"    , 3 } )
	aAdd( aSx3Alter, { "TM8" , "TM8_LIMMIN" , "X3_PICTURE"    , "@E 999,999,999.999" } )
	
	aAdd( aSx3Alter, { "TM8" , "TM8_LIMMAX" , "X3_TAMANHO"    , 13 } )
	aAdd( aSx3Alter, { "TM8" , "TM8_LIMMAX" , "X3_DECIMAL"    , 3 } )
	aAdd( aSx3Alter, { "TM8" , "TM8_LIMMAX" , "X3_PICTURE"    , "@E 999,999,999.999" } )
	
	aAdd( aSx3Alter, { "TM6" , "TM6_QTDITE" , "X3_TAMANHO"    , 13 } )
	aAdd( aSx3Alter, { "TM6" , "TM6_QTDITE" , "X3_DECIMAL"    , 3 } )
	aAdd( aSx3Alter, { "TM8" , "TM6_QTDITE" , "X3_PICTURE"    , "@E 999,999,999.999" } )
	
Return .T.