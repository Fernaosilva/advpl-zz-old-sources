#INCLUDE "UPDMDTCH2.ch"
#Include "Protheus.ch"

#define UPDVERSAO 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTA5
Criação dos campos de Pressão Sistólica e Pressão Diastólica

@return Nil

@sample
U_UPDMDTA5()

@author Jackson Machado
@since 18/07/2014
@version 1.0
/*/
//---------------------------------------------------------------------
 
User Function UPDMDTA5()

	Local cModulo := "MDT"
	Local bPrepar := { | | fInicio() }
	Local nVersao := UPDVERSAO
	Local bFinish := { | | fFinal() } 
	
	NGCriaUpd( cModulo , bPrepar , nVersao , bFinish )

Return 
//---------------------------------------------------------------------
/*/{Protheus.doc} fInicio
Funcao que carrega variaveis para alteracao do dicionario.
Uso UPDMDTA5

@return Nil

@sample
fInicio()

@author Jackson Machado
@since 18/07/2014
/*/
//---------------------------------------------------------------------
Static Function fInicio()
    	
	aSX2      		:= {}
	aSX3      		:= {}
	aSX3Alter		:= {}
	aSX6      		:= {}
	aSX7      		:= {}
	aSX7Alter 		:= {}
	aSIX      		:= {}
	aHelp     		:= {}

	
	//-----------------
	// Criacao de SX2
	//-----------------
	aAdd( aSX2 , { "TMT" } )
	
	//Cria o campo de Pressão Sistólica
	aAdd( aSX3 , { "TMT" , Nil , "TMT_PRESIS" , "N" , 3 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0145 , ;//X3_TITULO#"Sistólica"
						STR0145 , ;//X3_TITSPA#"Sistólica"
						STR0145 , ;//X3_TITENG#"Sistólica"
						STR0146 , ;//X3_DESCRIC#"Pressão Sistólica"
						STR0146 , ;//X3_DESCSPA#"Pressão Sistólica"
						STR0146 , ;//X3_DESCENG#"Pressão Sistólica"
						"@E 999" , "Positivo()" , X3_EMUSO_USADO , "" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
						
    //Cria o campo de Pressão Diastólica
	aAdd( aSX3 , { "TMT" , Nil , "TMT_PREDIS" , "N" , 3 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0147 , ;//X3_TITULO#"Diastólica"
						STR0147 , ;//X3_TITSPA#"Diastólica"
						STR0147 , ;//X3_TITENG#"Diastólica"
						STR0148 , ;//X3_DESCRIC#"Pressão Diastólica"
						STR0148 , ;//X3_DESCSPA#"Pressão Diastólica"
						STR0148 , ;//X3_DESCENG#"Pressão Diastólica"
						"@E 999" , "Positivo()" , X3_EMUSO_USADO , "" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL

	//Altera o campo atual para apenas visualização
	aAdd( aSx3Alter, { "TMT" , "TMT_PREART" , "X3_VISUAL" , "V" } )

	//HELP
	aAdd( aHelp , { "TMT_PRESIS" , STR0149 } )//CAMPO//DESCRICAO //"Informe o valor em mmHg da pressão arterial sistólica."
	aAdd( aHelp , { "TMT_PREDIS" , STR0150 } )//CAMPO//DESCRICAO //"Informe o valor em mmHg da pressão arterial diastólica."
			
Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fFinal
Define as mudancas a serem realizadas apos o termino do update.
Uso UPDMDTA5

@return Nil

@sample
fFinal()

@author Jackson Machado
@since 18/07/2014
/*/
//---------------------------------------------------------------------
Static Function fFinal()

	If FindFunction( "NGSX3ORDER" )
		NGSX3ORDER( "TMT_PRESIS" , "TMT" , "TMT_PREART" )
		NGSX3ORDER( "TMT_PREDIS" , "TMT" , "TMT_PRESIS" )
	EndIf
		
Return