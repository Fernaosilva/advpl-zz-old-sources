#Include "Protheus.ch"
#Include "UPDMNTCH.ch"

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNT79
Alteração de dicionário projeto uMov.me

@author André Felipe Joriatti
@since 07/08/2013
@version P11
/*/
//---------------------------------------------------------------------

User Function UPDMNT79()

	Local cModulo := "MNT"
	Local bPrepar := { || fMNT79INI() }
	Local nVersao := 1
	Local bFinish := { || fMNT79FIM() }

	NGCriaUpd( cModulo,bPrepar,nVersao,bFinish )

Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} fMNT79INI
Inicializa variáveis para alteração de dicionário.

@author André Felipe Joriatti
@since 07/08/2013
@version P11
/*/
//---------------------------------------------------------------------

Static Function fMNT79INI()

	aSX2  := {}
	aSX3  := {}
	aHelp := {}

	//----------------------
	// Preparando SX2
	//----------------------

		aAdd( aSX2,{ "TQB" } )
		
	//----------------------
	// Atualização de SX3
	//----------------------

		//-------------------------------
		// TQB - Solicitação de Serviço
		//-------------------------------

		aAdd( aSX3,{ "TQB",Nil,"TQB_BITMAP","C",8,0,; // Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					 STR0422,STR0422,STR0422,; // Titulo // "Imagem"
					 STR0423,STR0423,STR0423,; // Descrição // "Imagem S.S."
					 "",;	// Picture
					 " " ,;	// Valid
					 X3_BITMAP_USADO,; // Usado
					 "" ,; // Relacao
					 "",1,X3_BITMAP_RESERV," "," ",; // F3,Nivel,Reserv,Check,Trigger
					 "S","N","A","R","",; // Propri,Browse,Visual,Context,Obrigat
					 " ",; // VldUser
					 " "," "," ",; // Box Port.,Box Esp.,Box Ing.
					 " "," "," "," "," "," " } ) // PictVar,When,Ini BRW,GRP SXG,Folder

		aAdd( aSX3,{ "TQB",Nil,"TQB_ORIGEM","C",20,0,; // Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					 STR0424,STR0424,STR0424,;     // Titulo // "Orig. Registro"
					 STR0425,STR0425,STR0425,; // Descrição // "Origem Registro"
					 "@!",;	// Picture
					 " " ,;	// Valid
					 X3_NAOALTERA_USADO,; // Usado
					 "If( Inclui,FunName(),TQB->TQB_ORIGEM )" ,; // Relacao
					 "",1,X3_USADO_RESERV," "," ",; // F3,Nivel,Reserv,Check,Trigger
					 "S","N","V","R","",; // Propri,Browse,Visual,Context,Obrigat
					 " ",; // VldUser
					 " "," "," ",;// Box Port.,Box Esp.,Box Ing.
					 " "," "," "," "," "," " } ) // PictVar,When,Ini BRW,GRP SXG,Folder

	//-------------------
	// Preparando o Help
	//-------------------

	// Help dos novos campos criados
	aAdd( aHelp,{ "TQB_FOTO",STR0426,Nil,Nil } ) // "Imagem da Solicitaçao de Serviço, serve para indicar uma foto de um equipamento quebrado por exemplo."
	aAdd( aHelp,{ "TQB_ORIGEM",STR0427,Nil,Nil } ) // "Indica rotina/serviço de onde o registro foi originado."

Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} fMNT79FIM
Ajustes finais.

@author André Felipe Joriatti
@since 07/08/2013
@version P11
/*/
//---------------------------------------------------------------------

Static Function fMNT79FIM()
Return Nil