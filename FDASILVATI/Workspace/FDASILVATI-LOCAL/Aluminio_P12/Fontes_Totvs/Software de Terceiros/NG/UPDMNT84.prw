#Include "Protheus.ch"
#Include "UPDMNTCH.ch"

#define UPDVERSAO 2
//---------------------------------------------------------------------
/*{Protheus.doc} UPDMNT84

Programa(s)	: UPDMNT84 – Criação de % de desconto em multas.
Tabela(s)	: TRX - Multas.
Definição	: Criação do campo TRX_PCTDSC.

@author Elynton Fellipe Bazzo
@since	23/10/2013
@uso	SIGAMNT
//---------------------------------------------------------------------
*/ 
User Function UPDMNT84()

	Local cModulo	:= "MNT"
	Local nVersao	:= UPDVERSAO
	Local bPrepar 	:= {|| UPDMNT84INI()}
	Local bFinish	:= {|| UPDMNT84FIM()}
	
	NGCRIAUPD( cModulo, bPrepar, nVersao, bFinish )	

Return
//---------------------------------------------------------------------
/*{Protheus.doc} UPDMNT84INI
Funçaõ que carrega as variáveis para alteração do dicionario.

@author Elynton Fellipe Bazzo
@since  23/10/2013
@uso	SIGAMNT
//---------------------------------------------------------------------
*/
Static Function UPDMNT84INI() 

	aSX2	  := {}
	aSX3  	  := {}
	aSX7  	  := {}	
	aHelp 	  := {}
	aSX3Alter := {}
	
	//------------------------
	// PREPARANDO SX2 - Tabela
	//------------------------
	aAdd( aSX2, { "TRX" } )
	
	//-------------------------------
	// Preparando SX3 - Campos
	//-------------------------------
	aAdd( aSX3, {"TRX", Nil, "TRX_PCTDSC", "N", 6, 2,; 	// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0419, STR0419, STR0419,;			// "% Desconto", "% Desconto", "% Desconto".
					STR0419, STR0419, STR0419,;			// "% Desconto", "% Desconto", "% Desconto".
					"@E 999.99",;						// Picture
					"MNT765VLD()",;						// Valid
					X3_EMUSO_USADO,;			   		// Usado
					"",;								// Relacao
					"", 1, X3_USADO_RESERV, "", "S",;	// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", "",;			// Propri, Browse, Visual, Context, Obrigat
					"",;								// VldUser
					"", "", "",;						// Box Port., Box Esp., Box Ing.
					"", "", "", "", "2",; 				// PictVar, When,Ini BRW, GRP SXG, Folder
					"S", "", "", "", "", ""}) 			// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
	
	//-----------------------------------------
	// Preparando aSX3Alter -  Habilita Gatilho
	//------------------------------------------
	aAdd( aSX3Alter, { "TRX" , "TRX_DESCON", "X3_TRIGGER" , 'S' } )
	aAdd( aSX3Alter, { "TRX" , "TRX_VALOR" , "X3_TRIGGER" , 'S' } )
	// Altera título do campo TRX_DESCON.
	aAdd( aSX3Alter, { "TRX" , "TRX_DESCON" , "X3_TITULO" , STR0421 } ) //"Valor Desc."
	aAdd( aSX3Alter, { "TRX" , "TRX_DESCON" , "X3_TITSPA" , STR0421 } ) //"Valor Desc."
	aAdd( aSX3Alter, { "TRX" , "TRX_DESCON" , "X3_TITENG" , STR0421 } ) //"Valor Desc."
					
	//---------------------------
	// Preparando SX7 - Gatilhos
	//---------------------------					
	aAdd( aSX7, { "TRX_PCTDSC", "001", "M->TRX_VALOR * (TRX_PCTDSC/100)" , "TRX_DESCON", "P", "N", "TRX", 1, "", "", "S" } )
	aAdd( aSX7, { "TRX_DESCON", "001", "100 * TRX_DESCON / TRX_VALOR"	 , "TRX_PCTDSC", "P", "N", "TRX", 1, "", "", "S" } )
	aAdd( aSX7, { "TRX_VALOR" , "001", "M->TRX_VALOR * (TRX_PCTDSC/100)" , "TRX_DESCON", "P", "N", "TRX", 1, "", "", "S" } )        

	//---------------------------
	// Preparando Help
	//---------------------------					
	aAdd( aHelp, { "TRX_PCTDSC", STR0420 } ) // "Percentual de desconto em relação ao valor total da multa."
	
Return
//---------------------------------------------------------------------
/*{Protheus.doc} UPDMNT84FIM
Realiza os ajustes finais na base de dados.

@author Elynton Fellipe Bazzo
@since  23/10/2013
@uso	SIGAMNT
//---------------------------------------------------------------------
*/ 
Static Function UPDMNT84FIM() 

	// Coloca o campo TRX_PCTDSC antes do campo TRX_DESCON.
	NGSX3ORDER( "TRX_PCTDSC", "TRX", "TRX_VALOR", , )

Return