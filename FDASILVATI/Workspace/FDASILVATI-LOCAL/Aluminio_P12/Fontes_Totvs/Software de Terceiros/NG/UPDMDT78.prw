#Include 'Protheus.ch'
#Include 'UPDMDTCH1.ch'


//---------------------------------------------------------------------
/*/{Protheus.doc} UpdMDT78
Criado as tabelas de Questionario Quimico
Uso na rotina MDTA995.

@author Taina Alberto Cardoso
@since 19/04/13
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDMDT78()
	Local cModulo := "MDT"
	Local bPrepar := {|| fUpdIni78() }
	Local nVersao := 1

	NGCriaUpd( cModulo,bPrepar,nVersao )
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fUpdIni78
Inicializa variáveis para alteração do dicionário.

@author Taina Alberto Cardoso
@since 08/02/2013                                   \
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fUpdIni78()

	Local nTamFil := If( FindFunction( "FWSizeFilial" ),FWSizeFilial(),2 )
	Local nTamSB1	:= If((TAMSX3("B1_COD")[1]) > 0,TAMSX3("B1_COD")[1], 15)

	aSX2  := {}
	aSX3  := {}
	aSX6  := {}
	aSix  := {}
	aHelp := {}

	//---------------------------
	// Preparando SX2
	//---------------------------
		aAdd( aSX2,{ "TIB",NIL,STR0302,STR0302,STR0302,"E","TIB_FILIAL+TIB_CODIGO+TIB_CODPRO" } ) // "Questionário Químico" ## "Questionário Quimico" ## "Questionário Quimico"
		aAdd( aSX2,{ "TIC",NIL,STR0303,STR0303,STR0303,"E","TIC_FILIAL+TIC_CODIGO+TIC_CODGRU+TIC_ORDEM+TIC_PERG" } ) // "Questionário Químico X Pergunta" ## "Questionário Químico X Pergunta"  # "Questionário Químico X Pergunta"
		aAdd( aSX2,{ "TID",NIL,STR0304,STR0304,STR0304,"E","TID_FILIAL+TID_CODIGO+DtoS(TID_DTINI)+TID_CODGRU+TID_ORDEM" } ) // "Respostas Questionário Quimico" ## "Respostas Questionário Quimico" ## "Respostas Questionário Quimico"
		aAdd( aSX2,{ "TIF",NIL,STR0305,STR0305,STR0305,"E","TIF_FILIAL+TIF_LAUDO+TIF_QUEST" } ) // "Laudo X Questionário Produto Químico" ## "Laudo X Questionário Produto Químico" ## "Laudo X Questionário Produto Químico"
	
	//---------------------------
	// Preparando SIX
	//---------------------------
		aAdd( aSIX,{ "TIB","1","TIB_FILIAL+TIB_CODIGO+TIB_CODPRO",STR0306,STR0306,STR0306,"S","S" } ) // "Codigo + Produto"  ## "Codigo + Produto" ## "Codigo + Produto"
		aAdd( aSIX,{ "TIB","2","TIB_FILIAL+TIB_DESCRI",STR0307,STR0307,STR0307,"S","S" } ) // "Codigo + Descição"  ## "Codigo + Descição" ## "Codigo + Descição"
		aAdd( aSIX,{ "TIB","3","TIB_FILIAL+TIB_CODPRO",STR0308,STR0308,STR0308,"S","S" } ) // "Produto"  ## "Produto" ## "Produto"
		aAdd( aSIX,{ "TIC","1","TIC_FILIAL+TIC_CODIGO+TIC_CODGRU+TIC_ORDEM+TIC_PERG",STR0309,STR0309,STR0309,"S","S" } ) // "Codigo + Grupo + Ordem + Pergunta" ## "Codigo + Grupo + Ordem + Pergunta" ## "Codigo + Grupo + Ordem + Pergunta"
		aAdd( aSIX,{ "TID","1","TID_FILIAL+TID_CODIGO+DtoS(TID_DTINI)+TID_CODGRU+TID_ORDEM",STR0310,STR0310,STR0310,"S","S" } ) // "Codigo + Data da Resposta + Grupo + Ordem" ## "Codigo + Data da Resposta + Grupo + Ordem" ## "Codigo + Data da Resposta + Grupo + Ordem"
		aAdd( aSIX,{ "TIF","1","TIF_FILIAL+TIF_LAUDO+TIF_QUEST",STR0311,STR0311,STR0311,"S","S" } ) // "Laudo  + Questinário" ## "Laudo  + Questinário" ## "Laudo  + Questinário"

	//---------------------------
	// Preparando SX3
	//---------------------------
		
		//-------------------
		// TIB - "Questionário Quimico"
		//-------------------
		aAdd( aSX3,{ "TIB",Nil,"TIB_FILIAL","C",nTamFil,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0025,STR0025,STR0025,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Filial"
			STR0025,STR0025,STR0025,; // Decimal // Titulo // Titulo SPA // Titulo
			"@!","",X3_NAOUSADO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"",1,X3_NAOUSADO_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","V","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","033",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TIB",Nil,"TIB_CODIGO","C",06,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0194,STR0194,STR0194,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Codigo"
			STR0312,STR0312,STR0312,; // Decimal // Titulo // Titulo SPA // Titulo //#"Codigo do Questionario"
			"@!","",X3_EMUSO_USADO,"GETSXENUM('TIB','TIB_CODIGO') ",;  	// Picture // Valid // Usado // Relação
			"",1,X3_USADO_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","V","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",".F."," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TIB",Nil,"TIB_DESCRI","C",30,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0033,STR0033,STR0033,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Descrição"
			STR0313,STR0313,STR0313,; // Decimal // Titulo // Titulo SPA // Titulo //#"Descrição do Questionário"
			"@!","",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,X3_USADO_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			""," "," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
		
		aAdd( aSX3,{ "TIB",Nil,"TIB_CODPRO","C",nTamSB1,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0308,STR0308,STR0308,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Produto"
			STR0314,STR0314,STR0314,; // Decimal // Titulo // Titulo SPA // Titulo //#"Codigo do Produto"
			"@!","ExistCpo('SB1',M->TIB_CODPRO)",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"TJB",1,X3_USADO_RESERV,"","S","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R",X3_OBRIGAT,"",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
		
		aAdd( aSX3,{ "TIB",Nil,"TIB_DESPRO","C",30,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0033,STR0033,STR0033,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Descrição"
			STR0315,STR0315,STR0315,; // Decimal // Titulo // Titulo SPA // Titulo //#"Descrição do Produto"
			"@!","",X3_EMUSO_USADO,"SB1->(VDISP(TIB->TIB_CODPRO,'B1_DESC'))",;  	// Picture // Valid // Usado // Relação
			"",1,X3_USADO_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","V","V","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			""," ","IF(SB1->(DBSEEK(XFILIAL('SB1')+TIB->TIB_CODPRO)),SB1->B1_DESC,'') ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
		
		aAdd( aSX3,{ "TIB",Nil,"TIB_GRUPRO","C",4,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0316,STR0316,STR0316,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Grupo"
			STR0340,STR0340,STR0340,; // Decimal // Titulo // Titulo SPA // Titulo //"Grupo de Pergunta"
			"@!","",X3_EMUSO_USADO,"SB1->(VDISP(TIB->TIB_CODPRO,'B1_GRUPO'))",;  	// Picture // Valid // Usado // Relação
			"",1,X3_USADO_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","V","V","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			""," ","IF(SB1->(DBSEEK(XFILIAL('SB1')+TIB->TIB_CODPRO)),SB1->B1_GRUPO,'') ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		
		//-------------------
		// TIC - "Questionário Quimico X Pergunta"
		//-------------------
		aAdd( aSX3,{ "TIC",Nil,"TIC_FILIAL","C",nTamFil,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0025,STR0025,STR0025,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Filial"
			STR0025,STR0025,STR0025,; // Decimal // Titulo // Titulo SPA // Titulo
			"@!","",X3_NAOUSADO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"",1,X3_NAOUSADO_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","V","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","033",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
		
		aAdd( aSX3,{ "TIC",Nil,"TIC_CODIGO","C",06,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0194,STR0194,STR0194,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Codigo"
			STR0312,STR0312,STR0312,; // Decimal // Titulo // Titulo SPA // Titulo //#"Codigo do Questionario"
			"@!","",X3_NAOUSADO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,X3_NAOUSADO_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","V","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
		
		aAdd( aSX3,{ "TIC",Nil,"TIC_CODGRU","C",03,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0318,STR0318,STR0318,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Codigo Grupo"
			STR0319,STR0319,STR0319,; // Decimal // Titulo // Titulo SPA // Titulo //#"Codigo do Grupo"
			"@!","ExistCpo('TK0',M->TIC_CODGRU)",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"TK0",1,X3_USADO_RESERV,"","S","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R",X3_OBRIGAT,"",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TIC",Nil,"TIC_NOMGRU","C",40,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0320,STR0320,STR0320,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Nome Grupo" 
			STR0321,STR0321,STR0321,; // Decimal // Titulo // Titulo SPA // Titulo //#"Nome do Questionário"
			"@!","",X3_EMUSO_USADO,"TK0->(VDISP(TIC->TIC_CODGRU,'TK0_DESCRI'))",;  	// Picture // Valid // Usado // Relação
			"",1,X3_USADO_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","V","V","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TIC",Nil,"TIC_ORDEM","C",03,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0090,STR0090,STR0090,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Ordem"
			STR0322,STR0322,STR0322,; // Decimal // Titulo // Titulo SPA // Titulo //#"Ordem da Pergunta"
			"@!","",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,X3_USADO_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R",X3_OBRIGAT,"",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
		
		aAdd( aSX3,{ "TIC",Nil,"TIC_PERG","C",40,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0323,STR0323,STR0323,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Pergunta"
			STR0323,STR0323,STR0323,; // Decimal // Titulo // Titulo SPA // Titulo //#"Pergunta"
			"@!","",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,X3_USADO_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R",X3_OBRIGAT,"",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TIC",Nil,"TIC_TIPO","C",1,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0187,STR0187,STR0187,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Tipo"
			STR0324,STR0324,STR0324,; // Decimal // Titulo // Titulo SPA // Titulo //#"Tipo do conteudo"
			"@!","Pertence('12')",X3_EMUSO_USADO,"'1'",;  	// Picture // Valid // Usado // Relação
			"",1,X3_USADO_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R",X3_OBRIGAT,"",;	                // Browse // Visual // Context // Obrigat // VldUser
			"1=Texto;2=Memo","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TIC",Nil,"TIC_OBRIG","C",1,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0325,STR0325,STR0325,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Obrigatório"
			STR0326,STR0326,STR0326,; // Decimal // Titulo // Titulo SPA // Titulo //#"Resposta Obrigatória"
			"@!","Pertence('12')",X3_EMUSO_USADO,"'1'",;  	// Picture // Valid // Usado // Relação
			"",1,X3_USADO_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R",X3_OBRIGAT,"",;	                // Browse // Visual // Context // Obrigat // VldUser
			"1=Não;2=Sim","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
		
		//-------------------
		// TID - "Respostas Questionário Quimico"
		//-------------------
		aAdd( aSX3,{ "TID",Nil,"TID_FILIAL","C",nTamFil,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0025,STR0025,STR0025,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Filial"
			STR0025,STR0025,STR0025,; // Decimal // Titulo // Titulo SPA // Titulo
			"@!","",X3_NAOUSADO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"",1,X3_NAOUSADO_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","V","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","033",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TID",Nil,"TID_CODIGO","C",06,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0194,STR0194,STR0194,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Codigo" 
			STR0327,STR0327,STR0327,; // Decimal // Titulo // Titulo SPA // Titulo //#"Codigo do Questionario"
			"@!","",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,X3_USADO_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R",X3_OBRIGAT,"",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TID",Nil,"TID_DESC","C",30,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0033,STR0033,STR0033,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Descrição" 
			STR0313,STR0313,STR0313,; // Decimal // Titulo // Titulo SPA // Titulo //#"Descrição do Questionario"
			"@!","",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,X3_USADO_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","V","V",X3_OBRIGAT,"",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"","","IF(TIB->(DBSEEK(XFILIAL('TIB')+TID->TID_CODIGO)),TIB->TIB_DESCRI,'') ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TID",Nil,"TID_DTINI","D",08,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0328,STR0328,STR0328,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Data Inicio" 
			STR0329,STR0329,STR0329,; // Decimal // Titulo // Titulo SPA // Titulo //#"Data Início do Questionário"
			"@!","",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,X3_USADO_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R",X3_OBRIGAT,"",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TID",Nil,"TID_CODGRU","C",03,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0318,STR0318,STR0318,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Codigo Grupo"
			STR0319,STR0319,STR0319,; // Decimal // Titulo // Titulo SPA // Titulo //#"Codigo do Grupo"
			"@!","",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,X3_USADO_RESERV,"","S","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R",X3_OBRIGAT,"",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",".F."," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TID",Nil,"TID_ORDEM","C",03,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0090,STR0090,STR0090,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Ordem"
			STR0322,STR0322,STR0322,; // Decimal // Titulo // Titulo SPA // Titulo //#"Ordem da Pergunta"
			"@!","",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,X3_USADO_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R",X3_OBRIGAT,"",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",".F."," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
		
		aAdd( aSX3,{ "TID",Nil,"TID_PERG","C",40,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0323,STR0323,STR0323,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Pergunta"
			STR0323,STR0323,STR0323,; // Decimal // Titulo // Titulo SPA // Titulo //#"Pergunta"
			"@!","",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,X3_USADO_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R",X3_OBRIGAT,"",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",".F."," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TID",Nil,"TID_RESP","C",06,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0330,STR0330,STR0330,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Resposta"
			STR0331,STR0331,STR0331,; // Decimal // Titulo // Titulo SPA // Titulo //#"Resposta do Questionário"
			"@!","",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,X3_USADO_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","V","R",X3_OBRIGAT,"",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TID",Nil,"TID_RESMV","M",80,; // Arquivo // Ordem // Campo // Tipo // Tamanho
		   0,STR0332,STR0332,STR0332,;   // Decimal // Titulo // Titulo SPA // Titulo //#"Observação"
		   STR0332,STR0332,STR0332,; // Decimal // Titulo // Titulo SPA // Titulo //#"Observação."
		   "@!","",X3_EMUSO_USADO,"If( !INCLUI,MSMM( TID->TID_RESMV ),'' )",;   // Picture // Valid // Usado // Relação
		   "",1,X3_USADO_RESERV,"","","",;             // F3 // Nivel // Reserv // Check // Trigger // Propri
		   "N","A","V","","",;                 // Browse // Visual // Context // Obrigat // VldUser
		   "","","",; // Cbox // Cbox SPA // Cbox ENG //
		   "",""," ","","",""," ",;    // PictVar // When // IniBrw // SXG // Folder // Pyme
		   "","","","" } )        // ChkSQL // IdxSrv // Idx // Ortogra
		   
		aAdd( aSX3,{ "TID",Nil,"TID_CODPRO","C",nTamSB1,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0308,STR0308,STR0308,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Produto"
			STR0314,STR0314,STR0314,; // Decimal // Titulo // Titulo SPA // Titulo //#"Codigo do Produto"
			"@!","ExistCpo('SB1',M->TIB_CODPRO)",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,X3_USADO_RESERV,"","S","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R",X3_OBRIGAT,"",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		//-------------------
		// TIF - "Laudo X Questionário Quimico"
		//-------------------
		aAdd( aSX3,{ "TIF",Nil,"TIF_FILIAL","C",nTamFil,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0025,STR0025,STR0025,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Filial"
			STR0025,STR0025,STR0025,; // Decimal // Titulo // Titulo SPA // Titulo
			"@!","",X3_NAOUSADO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"",1,X3_NAOUSADO_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","V","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","033",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TIF",Nil,"TIF_LAUDO","C",12,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0333,STR0333,STR0333,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Laudo"
			STR0333,STR0333,STR0333,; // Decimal // Titulo // Titulo SPA // Titulo //#"Laudo"
			"@!","",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,X3_USADO_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R",X3_OBRIGAT,"",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",".F."," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TIF",Nil,"TIF_QUEST","C",06,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0334,STR0334,STR0334,;  	// Decimal // Titulo // Titulo SPA // Titulo //#""Questionario" 
			STR0334,STR0334,STR0334,; // Decimal // Titulo // Titulo SPA // Titulo //#"Questionario"
			"@!","ExistCpo('TIB',M->TIF_QUEST)",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"TIB",1,X3_USADO_RESERV,"","S","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R",X3_OBRIGAT,"",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TIF",Nil,"TIF_DESQUE","C",30,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0033,STR0033,STR0033,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Descrição"
			STR0033,STR0033,STR0033,; // Decimal // Titulo // Titulo SPA // Titulo //#"Descrição"
			"@!","",X3_EMUSO_USADO,"TIB->(VDISP(TIF->TIF_QUEST,'TIB_DESCRI'))",;  	// Picture // Valid // Usado // Relação
			"",1,X3_USADO_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","V","V",X3_OBRIGAT,"",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",".F."," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra


		//-------------------------------
		// Preparando SX7 - Gatilhos
		//-------------------------------
	
			// TJB - Produto Quimico
	
			aAdd( aSx7, { "TIB_CODPRO", "001", "SB1->B1_DESC"   , "TIB_DESPRO", "P", "S", "SB1", 1, "xFilial('SB1')+M->TIB_CODPRO", "", "S" } )
			aAdd( aSx7, { "TIB_CODPRO", "002", "SB1->B1_GRUPO"  , "TIB_GRUPRO", "P", "S", "SB1", 1, "xFilial('SB1')+M->TIB_CODPRO", "", "S" } )
			aAdd( aSx7, { "TIC_CODGRU", "001", "TK0->TK0_DESCRI", "TIC_NOMGRU", "P", "S", "TK0", 1, "xFilial('TK0')+M->TIC_CODGRU", "", "S" } )
			aAdd( aSx7, { "TIF_QUEST" , "001", "TIB->TIB_DESCRI"  , "TIF_DESQUE", "P", "S", "TIB", 1, "xFIlial('TIB')+M->TIF_QUEST"  , "", "S" } )
		
		//---------------------------------
		// Preparando SXB - Consulta Padrao
		//---------------------------------
		
			// TJB - Produto Quimico

			aAdd(aSxb,{"TIB   ", "1", "01", "DB", STR0335,STR0335,STR0335,"TIB"}) // "Questionário Quimico"
			aAdd(aSxb,{"TIB   ", "2", "01", "01", STR0334,STR0334,STR0334,"  " })  //"Questionário"
			aAdd(aSxb,{"TIB   ", "2", "02", "02", STR0033,STR0033,STR0033, "  "}) //"Descrição"
			aAdd(aSxb,{"TIB   ", "2", "03", "03", STR0308,STR0308,STR0308, "  "}) //"Produto"
			
			aAdd(aSxb,{"TIB   ", "4", "01", "01", STR0334,STR0334,STR0334,"TIB_CODIGO"}) //"Questionário"
			aAdd(aSxb,{"TIB   ", "4", "01", "02", STR0033,STR0033,STR0033,"TIB_DESCRI"}) //"Descrição"
			aAdd(aSxb,{"TIB   ", "4", "01", "03", STR0308,STR0308,STR0308,"TIB_CODPRO"}) //"Produto"
			aAdd(aSxb,{"TIB   ", "4", "01", "04", STR0336,STR0336,STR0336,"NGSEEK('SB1', TIB->TIB_CODPRO, 1,'B1_DESC')"}) //"Nome"
			
			aAdd(aSxb,{"TIB   ", "4", "02", "01", STR0033,STR0033,STR0033,"TIB_DESCRI"}) //"Descrição"
			aAdd(aSxb,{"TIB   ", "4", "02", "02", STR0334,STR0334,STR0334,"TIB_CODIGO"}) //"Questionário"
			aAdd(aSxb,{"TIB   ", "4", "02", "03", STR0308,STR0308,STR0308,"TIB_CODPRO"}) //"Produto"
			aAdd(aSxb,{"TIB   ", "4", "02", "04", STR0336,STR0336,STR0336,"NGSEEK('SB1', TIB->TIB_CODPRO, 1,'B1_DESC')"}) //"Nome"
			
			aAdd(aSxb,{"TIB   ", "4", "03", "01", STR0308,STR0308,STR0308,"TIB_CODPRO"}) //"Produto"
			aAdd(aSxb,{"TIB   ", "4", "03", "02", STR0336,STR0336,STR0336,"NGSEEK('SB1', TIB->TIB_CODPRO, 1,'B1_DESC')"}) //"Nome"
			aAdd(aSxb,{"TIB   ", "4", "03", "03", STR0033,STR0033,STR0033,"TIB_DESCRI"}) //"Descrição"
			aAdd(aSxb,{"TIB   ", "4", "03", "04", STR0334,STR0334,STR0334,"TIB_CODIGO"}) //"Questionário"
			
			aAdd(aSxb,{"TIB   ", "5", "01", " " , " "	     , " "	   ," "      , "TIB->TIB_CODIGO"})
			
	//-----
	// Help
	//-----
	
		//-------------------
		// TIB - "Questionário Quimico"
		//-------------------
			aAdd(aHelp,{"TIB_FILIAL",STR0026 + ".",Nil,Nil}) // "Filial do Sistema"
			aAdd(aHelp,{"TIB_CODIGO",STR0337 + ".",Nil,Nil}) //"Código do questonário"
			aAdd(aHelp,{"TIB_DESCRI",STR0338 + ".",Nil,Nil}) //"Descrição do questionário quimico"
			aAdd(aHelp,{"TIB_CODPRO",STR0339 + ".",Nil,Nil}) //"Código do produto"
			aAdd(aHelp,{"TIB_DESPRO",STR0315 + ".",Nil,Nil}) //"Descrição do produto"
			aAdd(aHelp,{"TIB_GRUPRO",STR0340 + ".",Nil,Nil}) //"Grupo do produto"
        
		//-------------------
		// TIC - "Questionário Quimico X Pergunta"
		//-------------------
			aAdd(aHelp,{"TIC_FILIAL",STR0006 + ".",Nil,Nil}) // "Filial do Sistema"
			aAdd(aHelp,{"TIC_CODGRU",STR0341 + ".",Nil,Nil}) //"Código do grupo de perguntas"
			aAdd(aHelp,{"TIC_NOMGRU",STR0342 + ".",Nil,Nil}) //"Nome do grupo de perguntas"
			aAdd(aHelp,{"TIC_ORDEM" ,STR0343 + ".",Nil,Nil}) //"Ordem da pergunta"
			aAdd(aHelp,{"TIC_PERG"  ,STR0344 + ".",Nil,Nil}) //"Pergunta do questionário"
			aAdd(aHelp,{"TIC_TIPO"  ,STR0345 + ".",Nil,Nil}) //"Tipo do conteudo da pergunta se sera texto ou memo"
			aAdd(aHelp,{"TIC_OBRIG" ,STR0346 + ".",Nil,Nil}) //"Define se a respostas sera obritória"
			
		//-------------------
		// TID - "Respostas Questionário Quimico"
		//-------------------	
			aAdd(aHelp,{"TID_FILIAL",STR0026 + ".",Nil,Nil}) // "Filial do Sistema"
			aAdd(aHelp,{"TID_CODIGO",STR0337 + ".",Nil,Nil}) //"Código do Questonário"
			aAdd(aHelp,{"TID_DESC"  ,STR0337 + ".",Nil,Nil}) //"Código do Questonário"
			aAdd(aHelp,{"TID_DTINI" ,STR0347 + ".",Nil,Nil}) //"Data da resposta do questionário"
			aAdd(aHelp,{"TID_CODGRU",STR0341 + ".",Nil,Nil}) //"Código do grupo de perguntas"
			aAdd(aHelp,{"TID_ORDEM" ,STR0322 + ".",Nil,Nil}) //"Ordem da pergunta"
			aAdd(aHelp,{"TID_PERG"  ,STR0344 + ".",Nil,Nil}) //"Pergunta do questionário"
			aAdd(aHelp,{"TID_RESP"  ,STR0348 + ".",Nil,Nil}) //"Indica código para identificação do comentário no SYP."
			aAdd(aHelp,{"TID_RESMV" ,STR0331 + ".",Nil,Nil}) //"Resposta do questionário"
			aAdd(aHelp,{"TID_CODPRO",STR0349 + ".",Nil,Nil}) //"Código do produto do questionário"
			
		//-------------------
		// TIF - "Laudo X Questionário Quimico"
		//-------------------
			aAdd(aHelp,{"TIF_FILIAL",STR0026 + ".",Nil,Nil}) // "Filial do Sistema"
			aAdd(aHelp,{"TIF_LAUDO" ,STR0350 + ".",Nil,Nil}) //"Código que identifica o Laudo para do sistema"
			aAdd(aHelp,{"TIF_QUEST" ,STR0351 + ".",Nil,Nil}) //"Código do questionário quimico"
			aAdd(aHelp,{"TIF_DESQUE",STR0352 + ".",Nil,Nil}) //"Descrição do questionário químico"
			
			
			

Return