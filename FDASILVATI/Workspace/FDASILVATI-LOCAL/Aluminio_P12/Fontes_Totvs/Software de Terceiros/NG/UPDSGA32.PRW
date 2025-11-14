#Include "Protheus.ch"
#Include "UPDSGACH1.ch"

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA32
Update para alterações de dicionário referentes ao projeto uMov.me.

@author André Felipe Joriatti
@since 07/08/2013
@version P11
/*/
//---------------------------------------------------------------------

User Function UPDSGA32()

	Local cModulo := "SGA"
	Local bPrepar := { || fSGA32INI() }
	Local nVersao := 1
	Local bFinish := { || fSGA32FIM() }

	NGCriaUpd( cModulo,bPrepar,nVersao,bFinish )

Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} fSGA32INI
Inicializa variáveis para alteração de dicionário.

@author André Felipe Joriatti
@since 07/08/2013
@version P11
/*/
//---------------------------------------------------------------------

Static Function fSGA32INI()

	aSX2  := {}
	aSX3  := {}
	aHelp := {}

	//----------------------
	// Preparando SX2
	//----------------------

		aAdd( aSX2,{ "TB0" } )

	//----------------------
	// Atualização de SX3
	//----------------------

		//--------------------
		// TB0 - Ocorrências
		//--------------------

			aAdd( aSX3,{ "TB0",Nil,"TB0_ORIGE2","C",20,0,; // Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	                     STR0021,STR0021,STR0021,;     // Titulo // "Orig. Registro"
						 STR0022,STR0022,STR0022,; // "Origem Registro"
						 "@!",;	// Picture
						 " " ,;	// Valid
						 X3_BITMAP_USADO,; // Usado
						 "If ( Inclui,FunName(),TB0->TB0_ORIGE2 )" ,; // Relacao
						 "",1,X3_USADO_RESERV," "," ",; // F3,Nivel,Reserv,Check,Trigger
						 "S","N","V","R","",; // Propri,Browse,Visual,Context,Obrigat
						 " ",; // VldUser
						 " "," "," ",;// Box Port.,Box Esp.,Box Ing.
						 " "," "," "," "," "," " } ) // PictVar,When,Ini BRW,GRP SXG,Folder

	//-------------------
	// Preparando o Help
	//-------------------

	aAdd( aHelp,{ "TB0_ORIGE2",STR0023,Nil,Nil } ) // "Indica rotina que originou o registro de Ocorrência Ambiental."

Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} fSGA32FIM
Ajustes de base.

@author André Felipe Joriatti
@since 07/08/2013
@version P11
/*/
//---------------------------------------------------------------------

Static Function fSGA32FIM()
Return Nil