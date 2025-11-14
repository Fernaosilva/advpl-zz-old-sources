#Include "updmdtch2.ch"
#Include "Protheus.ch"

#define UPDVERSAO 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT92
Criação de Danos do Risco;

@author Guilherme Benkendorf
@since 15/10/2013
/*/
//---------------------------------------------------------------------
User Function UPDMDT92()
	Local cModulo := "MDT" 
	Local bPrepar := {|| fMDT92INI() }
	Local nVersao := UPDVERSAO
	
	NGCriaUpd(cModulo,bPrepar,nVersao)
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fMDT92INI
Define as inclusões e alterações nos dicionários.

@author Guilherme Benkendorf
@since 15/10/2013
/*/
//---------------------------------------------------------------------
Static Function fMDT92INI()
	
	aSX2      := {}
	aSX3      := {}
	aHelp     := {}

	
	//----------------
	// PREPARANDO SX2
	//----------------
	
	aAdd ( aSX2 , { "TN0" , Nil , Nil , Nil , Nil , Nil } )

	//----------------
	// PREPARANDO SX3
	//----------------
	
	// Insere campo de código da SYP para memo
	aAdd( aSX3 , { "TN0" , Nil , "TN0_DANSYP" , "C" , 6 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0032 , ;//X3_TITULO //"Danos Caus."
						STR0032 , ;//X3_TITSPA //"Danos Caus."
						STR0032 , ;//X3_TITENG //"Danos Caus."
						STR0033 , ;//X3_DESCRIC //"Danos Causados"
						STR0033 , ;//X3_DESCSPA //"Danos Causados"
						STR0033 , ;//X3_DESCENG //"Danos Causados"
						"@!"	, "" , X3_NAOUSADO_USADO , "" , "" , 1 , X3_NAOUSADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						""		, "" , "" ,;//X3_CHECK//X3_TRIGGER//X3_PROPRI
						"N"	, "V" , "R" , "" , "" , ;//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						""		, ;//X3_CBOX
						""		, ;//X3_CBOXSPA
						""		, ;//X3_CBOXENG
						""		, "" , ;//X3_PICTVAR//X3_WHEN
						""		, "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
	
	// Insere campo visual para representar memo.						
	aAdd( aSX3 , { "TN0" , Nil , "TN0_DANCAU" , "M" , 10 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
				STR0032 , ;//X3_TITULO //"Formula"
				STR0032 , ;//X3_TITSPA //"Formula"
				STR0032 , ;//X3_TITENG //"Formula"
				STR0033 , ;//X3_DESCRIC //"Formula"
				STR0033 , ;//X3_DESCSPA //"Formula"
				STR0033 , ;//X3_DESCENG //"Formula"
				"@!"	, "" , X3_EMUSO_USADO , "If( !INCLUI,MSMM( TN0->TN0_DANSYP ),'' )" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
				"" 	, "" , "" ,;//X3_CHECK//X3_TRIGGER//X3_PROPRI
				"N"	, "A" , "V" , "" , "" , ;//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
				""		, ;//X3_CBOX
				""		, ;//X3_CBOXSPA
				""		, ;//X3_CBOXENG
				""		, "" , ;//X3_PICTVAR//X3_WHEN
				""		, "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL 
			
	//----------------
	// PREPARANDO HELP
	//----------------
	aAdd(aHelp,{"TN0_DANCAU",STR0034})//"Indica os Danos Causados pelo Risco."
	aAdd(aHelp,{"TN0_DANSYP",STR0034})//"Indica os Danos Causados pelo Risco."


Return