#Include "UPDMDTCH2.CH"
#Include "Protheus.ch"
#define UPDVERSAO 2

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTC6
Cria tabela de Permissões para o ASO

@author Guilherme Freudenburg
@since 24/01/2014   
@return .T.
/*/
//---------------------------------------------------------------------
User Function UPDMDTC6() 
  
	Local cModulo := "MDT"  
	Local bPrepar := {|| fUpdIni() } 
	Local nVersao := UPDVERSAO
	Local bFinish := {||}
 
	NGCriaUpd(cModulo,bPrepar,nVersao)

Return 

//---------------------------------------------------------------------
/*/{Protheus.doc} fUpdIni
Funcao que carrega variaveis para alteracao do dicionario.   

@author Guilherme Freudenburg
@since 22/01/2014
@return .T.
/*/
//---------------------------------------------------------------------
Static Function fUpdIni() 

	Local nFILIAL	:= If((TAMSX3("TMY_FILIAL")[1]) > 0,TAMSX3("TMY_FILIAL")[1], 8)

	aSX2 := {} 
	aSIX := {}
	aSX3 := {} 
	aSXB := {} 
	aSx3Alter := {}

//------------------------------------------------- 
// -- Preparando o SX2
//------------------------------------------------- 
	aAdd(aSX2, {"TY7",Nil,STR0282,STR0282,STR0282,"E","TY7_FILIAL+TY7_NUMASO+TY7_PERMIS"}) //"Permissão ASO"
			
//-------------------------------------------------   
// -- Inclusão de SX3  
//------------------------------------------------- 
	aAdd(aSX3, {'TY7',Nil,'TY7_FILIAL','C',nFILIAL,Nil,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0008,STR0008,STR0008,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Filial"
				STR0018,STR0018,STR0018,; //Desc. Port.,Desc.Esp.,Desc.Ing. // "Filial do Sistema"
				'',; //Picture
				'',; //Valid
				X3_NAOUSADO_USADO,; //Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',; //F3,Nivel,Reserv,Check,Trigger
				' ','N','','','',; //Propri,Browse,Visual,Context,Obrigat
				'',; //VldUser  
				'','','',; //Box Port.,Box Esp.,Box Ing.
				'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TY7",Nil,"TY7_NUMASO","C",06,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0283,STR0283,STR0283,; //Tit. Port.,Tit.Esp.,Tit.Ing.##"Número ASO"
				STR0284,STR0284,STR0284,; //Desc. Port.,Tit.Esp.,Tit.Ing.##"Número do ASO"
				"999999",; //Picture
				"EXISTCHAV('TMY',M->TMY_NUMASO)" ,; //Valid
				X3_EMUSO_USADO,; //Usado
				"",; //Relacao
				"",1,X3_USADO_RESERV,"","S",; //F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R","",; //Propri,Browse,Visual,Context,Obrigat
				"",; //VldUser
				"","","",; //Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","","","",""}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{"TY7",Nil,"TY7_PERMIS","C",06,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0285,STR0285,STR0285,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Num. Perm." 
				STR0286,STR0286,STR0286,; //Desc. Port.,Desc.Esp.,Desc.Ing. // "Nº Permissão de Trabalho"
				"@!",; //Picture
				"MDT200TY7(2)" ,; //Valid
				X3_NAOALTERA_USADO,; //Usado
				" " ,; //Relacao
				"TI0P2",1,X3_USADO_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R","",; //Propri,Browse,Visual,Context,Obrigat
				" ",; //VldUser
				" "," "," ",; //Box Port.,Box Esp.,Box Ing.
				" ",""," "," "," "})	//PictVar,When,Ini BRW,GRP SXG,Folder
				
	aAdd(aSX3,{"TY7",Nil,"TY7_SEQPER","C",03,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0287,STR0287,STR0287,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Sequência" 
				STR0288,STR0288,STR0288,; //Desc. Port.,Desc.Esp.,Desc.Ing. // "Sequência Permissão"
				"@!",; //Picture
				"" ,; //Valid
				X3_EMUSO_USADO,; //Usado
				"" ,; //Relacao 
				" ",1,X3_USADO_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R","",; //Propri,Browse,Visual,Context,Obrigat
				" ",; //VldUser
				" "," "," ",; //Box Port.,Box Esp.,Box Ing.
				" ",".F."," "," "," "}) //PictVar,When,Ini BRW,GRP SXG,Folder	
	
	
	aAdd(aSX3,{"TY7",Nil,"TY7_TIPERM","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0295,STR0295,STR0295,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Tipo Per." 
				STR0290,STR0290,STR0290,; //Desc. Port.,Desc.Esp.,Desc.Ing. // "Tipo de Permissão"
				"@!",; //Picture
				"Pertence('123456789ABX')",; //Valid
				X3_NAOALTERA_USADO,; //Usado
				"If(!Empty(aCols[n,1]),NGSEEK( 'TI0',TY7->TY7_PERMIS,01,'TI0_TIPERM'),'')",; //Relacao "NGSEEK( 'TI0',TY7->TY7_PERMIS,01,'TI0_TIPERM')"
				" ",1,X3_OBRIGAT_RESERV,"","",; //F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R","",; //Propri,Browse,Visual,Context,Obrigat
				"",; //VldUser
				STR0291,STR0291,STR0291,; //Box Port.,Box Esp.,Box Ing. // "1=Plataf.;2=Man. Civil;3=Explosivos;4=Altura.;5=Escav./Demol.;6=Elet.;7=Solda;8=Confin.;9=A Frio;A=Radiac.;B=Pressao;X=Outros"
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra		
			
//------------------------------------------------- 			 	
// -- Inclusão do SXB   
//------------------------------------------------- 
	aAdd(aSxb,{"TI0P2", "1", "01", "DB", STR0292	, STR0292	, STR0292 	, "TI0"            	}) //"Permissões" 
	aAdd(aSxb,{"TI0P2", "2", "01", "01", STR0292	, STR0292	, STR0292 	, "  "             	}) //"Permissões" 
	aAdd(aSxb,{"TI0P2", "2", "02", "02", STR0293	, STR0293	, STR0293	, "  "             	}) //"Desc. Permissões" 
	aAdd(aSxb,{"TI0P2", "4", "01", "01", STR0292	, STR0292	, STR0292 	, "TI0_PERMIS"     	}) //"Permissões" 
	aAdd(aSxb,{"TI0P2", "4", "01", "02", STR0294	, STR0294	, STR0294 	, "TI0_SEQPER"		}) //"Sequência" 
	aAdd(aSxb,{"TI0P2", "4", "01", "03", STR0295 	, STR0295	, STR0295	, "TI0_TIPERM"		}) //"Tp. Permissão"
	aAdd(aSxb,{"TI0P2", "5", "01", " " , " "	     			, " "	  	," "      			, "TI0->TI0_PERMIS"	})
	aAdd(aSXB,{"TI0P2", "6", "01", " " , " "        			, " "     	," "       		, "SXTI0PER2()"		})		
					
//------------------------------------------------- 			  	  
// -- Inclusão do SIX 
//------------------------------------------------- 
	aAdd(aSix,{"TY7","1","TY7_FILIAL+TY7_NUMASO+TY7_PERMIS",  STR0296,STR0296,STR0296,"S","S"}) //"Número do ASO + Permissão"
	
//------------------------------------------------- 			 	  
// -- Inclusão do SX9
//------------------------------------------------- 
	aADD(aSX9, {"TI0",NIL,"TY7","TI0_PERMIS+TI0_SEQPER"	 ,"TY7_PERMIS+TY7_SEQPER" 	,"S","1","N"," ","S","S"})

//------------------------------------------------- 
// -- Inclusão de Helps  
//-------------------------------------------------  
	aAdd( aHelp , { "TY7_FILIAL" , STR0297	} ) //"Indica Filial do Funcionário da Permissão."
	aAdd( aHelp , { "TY7_PERMIS" , STR0298	} ) //"Indica a Permissão relacionada ao Funcionário."
	aAdd( aHelp , { "TY7_TIPERM" , STR0302	} ) //"Indica o tipo de permissão."
	aAdd( aHelp , { "TY7_SEQPER" , STR0300	} ) //"Indica a sequência da permissão de trabalho."
	aAdd( aHelp , { "TY7_NUMASO" , STR0301	} ) //"Indica o número do ASO."
     
//------------------------------------------------- 
// -- Alteração do SX3 
//-------------------------------------------------      
	aAdd( aSx3Alter, { "TMY", "TMY_ALTURA", "X3_VISUAL", "V" } ) // Altera para Visual.
	aAdd( aSx3Alter, { "TMY", "TMY_CONFIN", "X3_VISUAL", "V" } ) // Altera para Visual.  
     
Return