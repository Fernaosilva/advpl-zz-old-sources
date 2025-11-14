#Include 'Protheus.ch'

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTB9()
Update para atualização dos campos de usuário TJ_USUARIO e TJ_USUAINI, TJ_USUAFIM.

@author  Bruno Lobo de Souza
@since	  23/07/2015
@version P11
@return  Nil
/*/
//---------------------------------------------------------------------
User Function UPDMNTB9()

	Local cModulo := "MNT"
	Local bPrepar := {|| UPDMNTB9INI()}
	Local nVersao := 2

	NGCriaUpd( cModulo, bPrepar, nVersao )

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTB9INI()
Altera tamanho dos campos TJ_USUAINI e TJ_USUAFIM, para ficar condizente
com o campo TJ_USUARIO

@author  Bruno Lobo de Souza
@since	  23/07/2015
@version P11
@return  Nil	
/*/
//---------------------------------------------------------------------
Static Function UPDMNTB9INI()
		
	aSX3Alter	:= {}
	aSX2		:= {}
	
	//Preparando SX2 
	aAdd( aSX2, { "STJ" } )

	//Preparando SX3
	aAdd( aSX3Alter, { "STJ", "TJ_USUAINI", "X3_TAMANHO", TAMSX3( "TJ_USUARIO" )[1] } )
	aAdd( aSX3Alter, { "STJ", "TJ_USUAFIM", "X3_TAMANHO", TAMSX3( "TJ_USUARIO" )[1] } )
	aAdd( aSX3Alter, { "STJ", "TJ_USUARIO", "X3_PICTURE", "" 						   } )
	aAdd( aSX3Alter, { "STJ", "TJ_USUAFIM", "X3_PICTURE", "" 						   } )
	
Return