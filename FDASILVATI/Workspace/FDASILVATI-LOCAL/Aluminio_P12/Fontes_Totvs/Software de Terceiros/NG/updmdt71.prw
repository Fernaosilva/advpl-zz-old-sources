#Include 'Protheus.ch'
#Include 'UPDMDTCH.ch'
#define UPDVERSAO 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT71
@author Rodrigo Soledade
@since 25/05/13
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDMDT71()
	Local cModulo := "MDT"
	Local bPrepar := {|| fUpdIni71() }
	Local nVersao := 1
	Local bFinish := { || }

	NGCriaUpd( cModulo,bPrepar,nVersao,bFinish )
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fUpdIni71
Inicializa variáveis para alteração do dicionário.

@author Rodrigo Soledade
@since 25/05/13
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fUpdIni71()

	Local nTamFil := If( FindFunction( "FWSizeFilial" ),FWSizeFilial(),2 )

	aSX2  := {}
	aSX3  := {}
	aSX7  := {}
	aSix  := {}
	aHelp := {}
              
	//---------------------------
	// Preparando SX2
	//---------------------------
		aAdd( aSX2,{ "TOD",NIL,STR1335,STR1335,STR1335,"C","TOD_FILIAL+TOD_LAUDO+TOD_CODBEM" } )//"Laudo x Bem"
	
	//---------------------------
	// Preparando SIX
	//---------------------------
		aAdd( aSIX,{ "TOD","1","TOD_FILIAL+TOD_LAUDO+TOD_CODBEM",STR1337,STR1337,STR1337,"S","S" } )//"Laudo + Bem"
		aAdd( aSIX,{ "TOD","2","TOD_FILIAL+TOD_CODBEM",STR0376,STR0376,STR0376,"S","S" } )//"Bem"

	//---------------------------
	// Preparando SX3
	//---------------------------
	//-------------------
	// TOD - "Laudos x Bens"
	//-------------------
	
	aAdd( aSX3,{ "TOD","01","TOD_FILIAL","C",nTamFil,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1170,STR1170,STR1170,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Filial"
			STR1170,STR1170,STR1170,; // Decimal // Titulo // Titulo SPA // Titulo
			"@!","",X3_NAOUSADO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"",1,X3_NAOUSADO_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","V","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","033",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
		
	aAdd( aSX3,{ "TOD","02","TOD_LAUDO","C",12,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1336,STR1336,STR1336,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Laudo"
			STR1336,STR1336,STR1336,; // Decimal // Titulo // Titulo SPA // Titulo //#"Laudo"
			"@!","",X3_NAOUSADO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"",1,X3_NAOUSADO_RESERV,"","€","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","V","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","033",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
	aAdd( aSX3,{ "TOD","03","TOD_CODBEM","C",16,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0376,STR0376,STR0376,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Bem" 
			STR0376,STR0376,STR0376,; // Decimal // Titulo // Titulo SPA // Titulo //#"Bem"
			"@!","EXISTCPO('ST9',M->TOD_CODBEM) ",X3_EMUSO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"ST9",1,"þÀ","","S","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","€","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
	aAdd( aSX3,{ "TOD","04","TOD_NOME","C",40,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1334,STR1334,STR1334,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Nome do Bem"
			STR1334,STR1334,STR1334,; // Decimal // Titulo // Titulo SPA // Titulo //#"Nome do Bem"
			"@!","",X3_EMUSO_USADO,"IF(INCLUI,'',NGSEEK('ST9',TOD->TOD_CODBEM,1,'T9_NOME'))",;// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","V","V","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",".F."," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
						
	//------------------------	                     
	// Preparando SX7
	//------------------------
	
	aAdd(aSx7,{"TOD_CODBEM","001",;	
   		  "ST9->T9_NOME",;		
			  "TOD_NOME","P","S","ST9",1,'xFilial("ST9")+M->TOD_CODBEM'," ","S"}) 
			  
   aADD(aSX9,   {"ST9","   ","TOD","T9_CODBEM","TOD_CODBEM","S","1","N"," ","S","S"})			  
  
	//------------------------
	// Preparando o HELP
	//------------------------
		aAdd( aHelp,{ "TOD_FILIAL"	,"Indica Filial em que foi executado o processamento da rotina." } )
		aAdd( aHelp,{ "TOD_LAUDO" 	,"Indica o codigo do laudo." } )
		aAdd( aHelp,{ "TOD_CODBEM"	,"Indica codigo do bem." } )
		aAdd( aHelp,{ "TOD_NOME"	,"Indica o nome do bem." } )
		
	//------------------------
	// Preparando alteração SX3
	//------------------------
		aAdd(aSx3Alter,{"TO2","TO2_NOEQTO","X3_RELACAO","NGSEEK('TM7',TO2->TO2_EQPTO,1,'TM7_NOEQTO')"})

Return
