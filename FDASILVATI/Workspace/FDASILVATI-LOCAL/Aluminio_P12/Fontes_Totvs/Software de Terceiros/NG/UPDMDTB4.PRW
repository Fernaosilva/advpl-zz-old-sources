#Include "Protheus.ch"
  
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTB4
UpData para alteração nas tabelas TJ5 - Respostas do Questionário
                                      TJ2 - Questionário

@author Guilherme Freudenburg  
@since 31/03/2015
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------

User Function UPDMDTB4()  
  
	Local cModulo := "MDT"
	Local bPrepar := {|| fInicio() }
	Local nVersao := 01  
    
	NGCriaUpd(cModulo,bPrepar,nVersao)   

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fInicio
Define as mudancas a serem feitas nos dicionarios
 
@author Guilhermem Freudenburg
@since 31/03/2015
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fInicio()
  
	//--------------------      
	//- PREPARANDO SX2   -
	//--------------------
	aSX2 := {} //Tabela utilizada.
	aAdd( aSX2 , { "TJ2" } ) // Questionário
	aAdd( aSX2 , { "TJ5" } ) // Respostas do Questionário

	//--------------------------  
	//- PREPARANDO aSX3Alter   -
	//--------------------------
	aSX3Alter := {}
	
	//TJ5 - Respostas do Questionário
	aAdd( aSx3Alter , { "TJ5" , "TJ5_NUMERI" , "X3_TAMANHO" , 15 } )
	aAdd( aSx3Alter , { "TJ5" , "TJ5_NUMERI" , "X3_DECIMAL" , 6  } )
	aAdd( aSx3Alter , { "TJ5" , "TJ5_NUMERI" , "X3_PICTURE" , "@E 999,999.999999" } )
	
	//TJ2 - Questionário
	aAdd( aSx3Alter , { "TJ2" , "TJ2_INDPAG" , "X3_USADO" , X3_NAOUSADO_RESERV } )
		
Return .T.

