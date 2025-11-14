#Include "UPDMDTCH1.ch"
#Include "Protheus.ch"

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT88
Implementação de Questionário Segurança do Trabalho

@author: André Felipe Joriatti
@since 18/06/2013
@return Nil
@version MP11
/*/
//---------------------------------------------------------------------

User Function UPDMDT88()

	Local cModulo := "MDT"
	Local bPrepar := { | | fInicio() }
	Local nVersao := 1
	Local bFinish := { | | fFinal() }

	NGCriaUpd( cModulo,bPrepar,nVersao,bFinish )

Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} fInicio
Carrega variáveis para alteração do dicionário.

@return Nil
@author André Felipe Joriatti
@since 18/03/2013
/*/
//---------------------------------------------------------------------

Static Function fInicio()

	Local nTamFil	 := If( FindFunction("FwSizeFilial"),FwSizeFilial(),2 )
	Local nTamCC     := TAMSX3( "TM0_CC"     )[1] // tamanho de centro de custo utilizado na empresa
	Local nTamCodPla := TAMSX3( "TNI_CODPLA" )[1]

	aSX2      := {}
	aSX3      := {}
	aSX6      := {}
	aSX7      := {}
	aSIX      := {}
	aHelp     := {}

	//-----------------
	// Criacao de SX2
	//-----------------
		//Formula TG0 - TA3
		aAdd( aSX2 , { "TG0" , "" , ; //X2_CHAVE // X2_PATH
							STR0001 , ;//X2_NOME //"Fórmula"
							STR0001 , ;//X2_NOMESPA //"Fórmula"
							STR0001 , ;//X2_NOMEENG //"Fórmula"
							"E" , "TG0_FILIAL+TG0_CODFOR" } ) //X2_MODO // X2_UNICO
		

		aAdd( aSX2,{ "TJ2",Nil,STR0926,STR0926,STR0926,"E","TJ2_FILIAL+TJ2_QUESTI" } ) // #"Questionário"
		aAdd( aSX2,{ "TJ3",Nil,STR0927,STR0927,STR0927,"E","TJ3_FILIAL+TJ3_QUESTI+TJ3_QUESTA" } ) // #"Questões do Questionário"
		aAdd( aSX2,{ "TJ1",Nil,STR0928,STR0928,STR0928,"E","TJ1_FILIAL+TJ1_QUESTI+DTOS( TJ1_DTINC )+TJ1_FUNC+TJ1_TAR+TJ1_CC+TJ1_AMB+TJ1_LOC+TJ1_MAT+TJ1_OSSIMU" } ) // #"Respostas do Questionário - Cabeçalho"
		aAdd( aSX2,{ "TJ4",Nil,STR0929,STR0929,STR0929,"E","TJ4_FILIAL+TJ4_CODGRU" } ) // #"Grupo de Perguntas Quest."
		aAdd( aSX2,{ "TJ5",Nil,STR0930,STR0930,STR0930,"E","TJ5_FILIAL+TJ5_QUEST+DTOS( TJ5_DTRESP )+TJ5_FUNC+TJ5_TAR+TJ5_CC+TJ5_AMB+TJ5_LOC+TJ5_MAT+TJ5_OSSIMU+TJ5_PERG+TJ5_RESPCD+TJ5_SEQGTD" } ) // #"Respostas do Questionário - Respostas"
		aAdd( aSX2,{ "TJ6",Nil,STR0931,STR0931,STR0931,"E","TJ6_FILIAL+TJ6_CODFOR+TJ6_IDFXA" } ) // #"Desempenho da Fórmula"
		aAdd( aSX2,{ "TI8",Nil,STR0932,STR0932,STR0932,"E","TI8_FILIAL+TI8_PLACT+TI8_QUESTI" } ) // #"Relacionamento Quest. P. Ação"
	
	//-----------------
	// Criacao de SX3
	//-----------------

		//Formulas
		aAdd( aSX3 , { "TG0" , "01" , "TG0_FILIAL" , "C" , nTamFil , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
							STR0025 , ;//X3_TITULO //"Filial"
							STR0025 , ;//X3_TITSPA //"Filial"
							STR0025 , ;//X3_TITENG //"Filial"
							STR0026 , ;//X3_DESCRIC //"Filial do Sistema"
							STR0026 , ;//X3_DESCSPA //"Filial do Sistema"
							STR0026 , ;//X3_DESCENG //"Filial do Sistema"
							"@!" , "" , X3_NAOUSADO_USADO , "" , "" , 1 , X3_NAOUSADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO##X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
							"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
							"" , ;//X3_CBOX
							"" , ;//X3_CBOXSPA
							"" , ;//X3_CBOXENG
							"" , "" , ;//X3_PICTVAR//X3_WHEN
							"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
							
		aAdd( aSX3 , { "TG0" , "02" , "TG0_CODFOR" , "C" , 3 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
							STR0001 , ;//X3_TITULO //"Fórmula"
							STR0001 , ;//X3_TITSPA //"Fórmula"
							STR0001 , ;//X3_TITENG //"Fórmula"
							STR0027 , ;//X3_DESCRIC //"Código da Fórmula"
							STR0027 , ;//X3_DESCSPA //"Código da Fórmula"
							STR0027 , ;//X3_DESCENG //"Código da Fórmula"
							"@!" , "ExistChav( 'TG0' , M->TG0_CODFOR ) .AND. FREEFORUSE( 'TG0' )" , X3_NAOALTERA_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
							"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
							"" , ;//X3_CBOX
							"" , ;//X3_CBOXSPA
							"" , ;//X3_CBOXENG
							"" , "" , ;//X3_PICTVAR//X3_WHEN
							"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
		aAdd( aSX3 , { "TG0" , "03" , "TG0_DESCRI" , "C" , 40 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
							STR0028 , ;//X3_TITULO //"Desc Formula"
							STR0028 , ;//X3_TITSPA //"Desc Formula"
							STR0028 , ;//X3_TITENG //"Desc Formula"
							STR0029 , ;//X3_DESCRIC //"Descricao da Formula"
							STR0029 , ;//X3_DESCSPA //"Descricao da Formula"
							STR0029 , ;//X3_DESCENG //"Descricao da Formula"
							"@!" , "" , X3_EMUSO_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
							"" , "" , "" , "S" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
							"" , ;//X3_CBOX
							"" , ;//X3_CBOXSPA
							"" , ;//X3_CBOXENG
							"" , "" , ;//X3_PICTVAR//X3_WHEN
							"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
		aAdd( aSX3 , { "TG0" , "04" , "TG0_FORMUL" , "M" , 10 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
							STR0030 , ;//X3_TITULO //"Formula"
							STR0030 , ;//X3_TITSPA //"Formula"
							STR0030 , ;//X3_TITENG //"Formula"
							STR0030 , ;//X3_DESCRIC //"Formula"
							STR0030 , ;//X3_DESCSPA //"Formula"
							STR0030 , ;//X3_DESCENG //"Formula"
							"@!" , "" , X3_EMUSO_USADO , "" , "" , 1 , X3_OBRIGAT_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
							"" , "" , "" , "N" , "" , "" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
							"" , ;//X3_CBOX
							"" , ;//X3_CBOXSPA
							"" , ;//X3_CBOXENG
							"" , "" , ;//X3_PICTVAR//X3_WHEN
							"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
							
		aAdd( aSX3,{ "TG0",Nil,"TG0_QUESTI","C",06,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
				0,STR0933,STR0933,STR0933,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Questionário"
				STR0934,STR0934,STR0934,; // Decimal // Titulo // Titulo SPA // Titulo //#"Questionário"
				"@!","ExistCpo( 'TJ2',M->TG0_QUESTI )",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
				"TJ2",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
				"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
				"","","",; // Cbox // Cbox SPA // Cbox ENG //
				"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
				"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TG0",Nil,"TG0_TPFORM","C",01,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
				0,STR0935,STR0935,STR0935,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Tipo Fórmula" 
				STR0935,STR0935,STR0935,; // Decimal // Titulo // Titulo SPA // Titulo //#"Tipo Fórmula"
				"@!","Pertence( '12' ) .And. MDT851VLTPF()",X3_EMUSO_USADO,"If( Inclui,'1',TG0->TG0_TPFORM )",;  	// Picture // Valid // Usado // Relação
				"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
				"S","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
				STR0936,STR0936,STR0936,; // Cbox // Cbox SPA // Cbox ENG // #"1=Critério;2=Perguntas"
				"","Inclui"," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
				"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
		

		// TJ2 - "Questionário ( novo )", antiga TMG
		aAdd( aSX3,{ "TJ2",Nil,"TJ2_FILIAL","C",nTamFil,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0949,STR0949,STR0949,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Filial"
			STR0949,STR0949,STR0949,; // Decimal // Titulo // Titulo SPA // Titulo // "Filial"
			"@!","",X3_NAOUSADO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"",1,X3_NAOUSADO_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","V","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","033","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra

		aAdd( aSX3,{ "TJ2",Nil,"TJ2_QUESTI","C",06,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0950,STR0950,STR0950,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Questionário" 
			STR0950,STR0950,STR0950,; // Decimal // Titulo // Titulo SPA // Titulo //#"Questionário"
			"@!","ExistChav( 'TJ2',M->TJ2_QUESTI )",X3_NAOALTERA_USADO," ",;  	// Picture // Valid // Usado // Relação
			"",1,X3_OBRIGAT_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"","Inclui"," ","","1",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra

		aAdd( aSX3,{ "TJ2",Nil,"TJ2_NOMQUE","C",40,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0951,STR0951,STR0951,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Nome Quest."
			STR0951,STR0951,STR0951,; // Decimal // Titulo // Titulo SPA // Titulo //#"Nome Quest."
			"@!","",X3_EMUSO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"",1,X3_OBRIGAT_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","1",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra

		aAdd( aSX3,{ "TJ2",Nil,"TJ2_FUNC","C",05,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0952,STR0952,STR0952,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Função"
			STR0952,STR0952,STR0952,; // Decimal // Titulo // Titulo SPA // Titulo //#"Função"
			"@!","If( Vazio(),.T.,ExistCpo( 'SRJ',M->TJ2_FUNC ) )",X3_EMUSO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"SRJ",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","2",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra

		aAdd( aSX3,{ "TJ2",Nil,"TJ2_TAR","C",06,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0953,STR0953,STR0953,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Tarefa"
			STR0953,STR0953,STR0953,; // Decimal // Titulo // Titulo SPA // Titulo //#"Tarefa"
			"@!","If( Vazio(),.T.,ExistCpo( 'TN5',M->TJ2_TAR ) )",X3_EMUSO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"TN5",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","2",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra

		aAdd( aSX3,{ "TJ2",Nil,"TJ2_CC","C",nTamCC,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0954,STR0954,STR0954,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"C.C."
			STR0955,STR0955,STR0955,; // Decimal // Titulo // Titulo SPA // Titulo //#"Centro de Custo"
			"@!","If( Vazio(),.T.,ExistCpo( 'CTT',M->TJ2_CC ) )",X3_EMUSO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"CTT",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","004","2",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra

		aAdd( aSX3,{ "TJ2",Nil,"TJ2_AMB","C",06,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0956,STR0956,STR0956,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Amb. Fisico"
			STR0957,STR0957,STR0957,; // Decimal // Titulo // Titulo SPA // Titulo //#"Ambiente Físico"
			"@!","If( Vazio(),.T.,ExistCpo( 'TNE',M->TJ2_AMB ) )",X3_EMUSO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"TNE",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","2",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ2",Nil,"TJ2_LOC","C",03,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0958,STR0958,STR0958,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Localização"
			STR0958,STR0958,STR0958,; // Decimal // Titulo // Titulo SPA // Titulo //#"Localização"
			"@!","If( Vazio(),.T.,NGIFDBSEEK( 'TAF',M->TJ2_LOC,8,.T. ) )",X3_EMUSO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"MDTTAF",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","2",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ2",Nil,"TJ2_INDDAT","C",01,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0959,STR0959,STR0959,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Imp. Data?"
			STR0960,STR0960,STR0960,; // Decimal // Titulo // Titulo SPA // Titulo //#"Imprime Data?"
			"","Pertence( '123' )",X3_EMUSO_USADO,"If( INCLUI,'3',TJ2->TJ2_INDDAT )",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			STR0961,STR0961,STR0961,; // Cbox // Cbox SPA // Cbox ENG // #"1=Cabeçalho;2=Rodapé;3=Não Imprimir"
			"",""," ","","3",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ2",Nil,"TJ2_INDEMP","C",01,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0962,STR0962,STR0962,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Imp. Empresa"
			STR0963,STR0963,STR0963,; // Decimal // Titulo // Titulo SPA // Titulo //#"Imprime Empresa?"
			"","Pertence( '123' )",X3_EMUSO_USADO,"If( INCLUI,'3',TJ2->TJ2_INDEMP )",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			STR0964,STR0964,STR0964,; // Cbox // Cbox SPA // Cbox ENG //#"1=Cabeçalho;2=Rodapé;3=Não Imprimir"
			"",""," ","","3",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ2",Nil,"TJ2_INDTIT","C",01,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0965,STR0965,STR0965,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Imp. Nome"
			STR0966,STR0966,STR0966,; // Decimal // Titulo // Titulo SPA // Titulo //#"Imprime Nome Quest.?"
			"","Pertence( '123' )",X3_EMUSO_USADO,"If( INCLUI,'3',TJ2->TJ2_INDTIT )",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			STR0967,STR0967,STR0967,; // Cbox // Cbox SPA // Cbox ENG //#"1=Cabeçalho;2=Rodapé;3=Não Imprimir"
			"",""," ","","3",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
		
		aAdd( aSX3,{ "TJ2",Nil,"TJ2_INDPAG","C",01,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0968,STR0968,STR0968,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Imp. Pagina"
			STR0969,STR0969,STR0969,; // Decimal // Titulo // Titulo SPA // Titulo //#"Imp. Núm. da Página?"
			"","Pertence( '123' )",X3_EMUSO_USADO,"If( INCLUI,'3',TJ2->TJ2_INDPAG )",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			STR0970,STR0970,STR0970,; // Cbox // Cbox SPA // Cbox ENG // #"1=Cabeçalho;2=Rodapé;3=Não Imprimir"
			"",""," ","","3",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ2",Nil,"TJ2_INDTEX","C",01,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0971,STR0971,STR0971,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Imp. Texto"
			STR0972,STR0972,STR0972,; // Decimal // Titulo // Titulo SPA // Titulo //#"Imp. Campo Texto?"
			"","Pertence( '123' )",X3_EMUSO_USADO,"If( INCLUI,'3',TJ2->TJ2_INDTEX )",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			STR0973,STR0973,STR0973,; // Cbox // Cbox SPA // Cbox ENG // #"1=Cabeçalho;2=Rodapé;3=Não Imprimir"
			"",""," ","","3",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ2",Nil,"TJ2_INDRES","C",01,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0974,STR0974,STR0974,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Imp. Resp.?"
			STR0975,STR0975,STR0975,; // Decimal // Titulo // Titulo SPA // Titulo //#"Imp. Responsável?"
			"","Pertence( '123' )",X3_EMUSO_USADO,"If( INCLUI,'3',TJ2->TJ2_INDRES )",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			STR0976,STR0976,STR0976,; // Cbox // Cbox SPA // Cbox ENG // #"1=Cabeçalho;2=Rodapé;3=Não Imprimir"
			"",""," ","","3",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  					// ChkSQL // IdxSrv // Idx // Ortogra
	
		aAdd( aSX3,{ "TJ2",Nil,"TJ2_CDTEXT","C",06,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0977,STR0977,STR0977,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Texto"
			STR0978,STR0978,STR0978,; // Decimal // Titulo // Titulo SPA // Titulo //#"Código Texto"
			"@!","If( Vazio(),.T.,ExistCpo( 'TMZ',M->TJ2_CDTEXT ) )",X3_EMUSO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"TMZ",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","4",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  					// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ2",Nil,"TJ2_TPRES","C",01,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0979,STR0979,STR0979,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Tipo Resp."
			STR0980,STR0980,STR0980,; // Decimal // Titulo // Titulo SPA // Titulo //#"Tipo Responsável"
			"","Pertence( '123' ) .And. MDT999BLSMT( M->TJ2_TPRES )",X3_EMUSO_USADO,"If( INCLUI,'2',TJ2->TJ2_TPRES )",; // Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			STR0981,STR0981,STR0981,; // Cbox // Cbox SPA // Cbox ENG // #"1=SESMT;2=Funcionário;3=Outro"
			"",""," ","","4",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  					// ChkSQL // IdxSrv // Idx // Ortogra

		aAdd( aSX3,{ "TJ2",Nil,"TJ2_CODRES","C",12,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0982,STR0982,STR0982,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Cod. Respon."
			STR0982,STR0982,STR0982,; // Decimal // Titulo // Titulo SPA // Titulo //#"Cod. Respon."
			"@!","MDT999RESP( M->TJ2_TPRES,M->TJ2_CODRES )",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"SRA",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"","MDT99WHCRES()","","","4",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  					// ChkSQL // IdxSrv // Idx // Ortogra

		aAdd( aSX3,{ "TJ2",Nil,"TJ2_NOMRES","C",40,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0983,STR0983,STR0983,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Responsável"
			STR0983,STR0983,STR0983,; // Decimal // Titulo // Titulo SPA // Titulo //#"Responsável"
			"@!","",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","S","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"","M->TJ2_TPRES == '3'","","","4",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  					// ChkSQL // IdxSrv // Idx // Ortogra

		aAdd( aSX3,{ "TJ2",Nil,"TJ2_DTCAD","D",08,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0984,STR0984,STR0984,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Data Cad."
			STR0985,STR0985,STR0985,; // Decimal // Titulo // Titulo SPA // Titulo //#"Data Cadastro Questionário"
			"","",X3_EMUSO_USADO,"If( Inclui,dDataBase,TJ2->TJ2_DTCAD )",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",".F."," ","","1",""," ",; // PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  					// ChkSQL // IdxSrv // Idx // Ortogra

		aAdd( aSX3,{ "TJ2",Nil,"TJ2_USER","C",20,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0986,STR0986,STR0986,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Usuário"
			STR0986,STR0986,STR0986,; // Decimal // Titulo // Titulo SPA // Titulo //#"Usuário"
			"","",X3_EMUSO_USADO,"If( Inclui,cUserName,TJ2->TJ2_USER )",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",".F."," ","","1",""," ",; // PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  					// ChkSQL // IdxSrv // Idx // Ortogra
			
		// TJ3 - "Questões do Quest. ( novo )", antiga TMH
		aAdd( aSX3,{ "TJ3",Nil,"TJ3_FILIAL","C",nTamFil,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0987,STR0987,STR0987,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Filial"
			STR0987,STR0987,STR0987,; // Decimal // Titulo // Titulo SPA // Titulo //#"Filial"
			"@!","",X3_NAOUSADO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"",1,X3_NAOUSADO_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","V","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","033",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ3",Nil,"TJ3_QUESTI","C",06,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0988 ,STR0988 ,STR0988 ,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Questionário" 
			STR0988 ,STR0988 ,STR0988 ,; // Decimal // Titulo // Titulo SPA // Titulo //#"Questionário"
			"@!","ExistCPO( 'TJ2',M->TJ3_QUESTI )",X3_EMUSO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"TJ2",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","V","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ3",Nil,"TJ3_NOMQUE","C",20,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0989,STR0989,STR0989,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Nome Quest." 
			STR0989,STR0989,STR0989,; // Decimal // Titulo // Titulo SPA // Titulo //#"Nome Quest."
			"@!","",X3_EMUSO_USADO,"NGSEEK( 'TJ2',TJ3->TJ3_QUESTI,1,'TJ2->TJ2_NOMQUE' )",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","V","V","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ3",Nil,"TJ3_QUESTA","C",04,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0990,STR0990,STR0990,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Questão" 
			STR0990,STR0990,STR0990,; // Decimal // Titulo // Titulo SPA // Titulo //#"Questão"
			"9999","",X3_EMUSO_USADO,"MDT999ICQT()",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","V","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
		
		aAdd( aSX3,{ "TJ3",Nil,"TJ3_PERGUN","C",60,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0991,STR0991,STR0991,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Pergunta" 
			STR0992,STR0992,STR0992,; // Decimal // Titulo // Titulo SPA // Titulo //#"Pergunta do Questionário"
			"@!","NaoVazio()",X3_EMUSO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ3",Nil,"TJ3_INDSEX","C",01,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0993,STR0993,STR0993,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Sexo" 
			STR0994,STR0994,STR0994,; // Decimal // Titulo // Titulo SPA // Titulo //#"Indicador de Sexo"
			"@!","Pertence( '123' )",X3_EMUSO_USADO,"If( Inclui,'1',TJ3->TJ3_INDSEX )",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			STR0995,STR0995,STR0995,; // Cbox // Cbox SPA // Cbox ENG // #"1=Masculino;2=Feminino;3=Ambos"
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ3",Nil,"TJ3_CODGRU","C",06,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0996,STR0996,STR0996,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Grupo Perg." 
			STR0997,STR0997,STR0997,; // Decimal // Titulo // Titulo SPA // Titulo //#"Grupo Pergunta"
			"@!","If( Empty( M->TJ3_CODGRU ),.T.,ExistCpo( 'TJ4',M->TJ3_CODGRU ) ) .And. MDTTJ3GRP()",X3_EMUSO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"TJ4",1,"þÀ","","S","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ3",Nil,"TJ3_NOMGRU","C",40,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0998,STR0998,STR0998,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Nome Grupo" 
			STR0998,STR0998,STR0998,; // Decimal // Titulo // Titulo SPA // Titulo //#"Nome Grupo"
			"@!","",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","V","V","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ3",Nil,"TJ3_ORDGRP","C",3,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0999,STR0999,STR0999,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Ord. Grupo"
			STR1000,STR1000,STR1000,; // Decimal // Titulo // Titulo SPA // Titulo //#"Ordem Grupo"
			"999","MDT999OGV() .And. MDTTJ3GRP()",X3_EMUSO_USADO,"MDT999OGRP()",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra

		aAdd( aSX3,{ "TJ3",Nil,"TJ3_TIPGRP","C",1,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1001,STR1001,STR1001,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Tipo Grupo"
			STR1001,STR1001,STR1001,; // Decimal // Titulo // Titulo SPA // Titulo //#"Tipo Grupo"
			"9","Pertence( '12' ) .And. !Empty( M->TJ3_TIPGRP ) .And. MDTTJ3GRP()",X3_EMUSO_USADO,"If( Inclui,'1',TJ3->TJ3_TIPGRP )",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			STR1002,STR1002,STR1002,;// Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ3",Nil,"TJ3_COMBO","C",250,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1003,STR1003,STR1003,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Editar Opc." 
			STR1004,STR1004,STR1004,; // Decimal // Titulo // Titulo SPA // Titulo //#"Editar Opções"
			"","",X3_EMUSO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"",1,"îÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"","MDT999WBOX()"," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ3",Nil,"TJ3_TPLIST","C",01,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1005,STR1005,STR1005,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Tipo Resp." 
			STR1005,STR1005,STR1005,; // Decimal // Titulo // Titulo SPA // Titulo //#"Tipo Resp."
			"@!","Pertence( '12345' ) .And. MDT999TPL()",X3_EMUSO_USADO,"If ( Inclui,'1',TJ3->TJ3_TPLIST )",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			STR1006,STR1006,STR1006,; // Cbox // Cbox SPA // Cbox ENG // #"1=Opção Exclusiva;2=Múltiplas Opções;3=Texto Descritivo;4=Numérico;5=Result. Formul."
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ3",Nil,"TJ3_ONMEMO","C",01,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1007,STR1007,STR1007,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Campo Obs." 
			STR1007,STR1007,STR1007,; // Decimal // Titulo // Titulo SPA // Titulo //#"Campo Obs."
			"@!","Pertence( '12' )",X3_EMUSO_USADO,"If ( Inclui,'2',TJ3->TJ3_ONMEMO )",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			STR1008,STR1008,STR1008,; // Cbox // Cbox SPA // Cbox ENG #"1=Sim;2=Não"
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ3",Nil,"TJ3_DEFAUL","C",01,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1009,STR1009,STR1009,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Default" 
			STR1009,STR1009,STR1009,; // Decimal // Titulo // Titulo SPA // Titulo //#"Default"
			"@!","",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ3",Nil,"TJ3_ORDEM","C",03,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1010,STR1010,STR1010,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Ordem" 
			STR1010,STR1010,STR1010,; // Decimal // Titulo // Titulo SPA // Titulo //#"Ordem"
			"999","",X3_EMUSO_USADO,"MDT999IORD()",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
		
		aAdd( aSX3,{ "TJ3",Nil,"TJ3_TAM","N",02,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1011,STR1011,STR1011,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Tamanho" 
			STR1011,STR1011,STR1011,; // Decimal // Titulo // Titulo SPA // Titulo //#"Tamanho"
			"99","MDT999VTAM()",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ3",Nil,"TJ3_FORMAT","C",08,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1012,STR1012,STR1012,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Formato" 
			STR1012,STR1012,STR1012,; // Decimal // Titulo // Titulo SPA // Titulo //#"Formato"
			"@!","MDT999VF()",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ3",Nil,"TJ3_FORMUL","C",3,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1013,STR1013,STR1013,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Fórmula" 
			STR1013,STR1013,STR1013,; // Decimal // Titulo // Titulo SPA // Titulo //#"Fórmula"
			"@!","ExistCpo( 'TG0',M->TJ3_FORMUL ) .And.  MDT999VFML()",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"TG0",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra

		aAdd( aSX3,{ "TJ3",Nil,"TJ3_CATOT","C",1,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1014,STR1014,STR1014,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Result. Tot." 
			STR1015,STR1015,STR1015,; // Decimal // Titulo // Titulo SPA // Titulo //#"Resultado Linha Total"
			"9","MDT999VRTO( 'VAL' )",X3_EMUSO_USADO,"'1'",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			STR1016,STR1016,STR1016,; // Cbox // Cbox SPA // Cbox ENG
			"","MDT999VRTO()"," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra

		// TJ1 - "Respostas do Questionário - Cabeçalho"
		aAdd( aSX3,{ "TJ1",Nil,"TJ1_FILIAL","C",nTamFil,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1017,STR1017,STR1017,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Filial"
			STR1017,STR1017,STR1017,; // Decimal // Titulo // Titulo SPA // Titulo //#"Filial"
			"@!","",X3_NAOUSADO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"",1,X3_NAOUSADO_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","V","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","033",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra

		aAdd( aSX3,{ "TJ1",Nil,"TJ1_QUESTI","C",06,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1018,STR1018,STR1018,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Questionario" 
			STR1019,STR1019,STR1019,; // Decimal // Titulo // Titulo SPA // Titulo //#"Código do Questionario"
			"@!","ExistCpo( 'TJ2',M->TJ1_QUESTI )",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"TJ2",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra

		aAdd( aSX3,{ "TJ1",Nil,"TJ1_FUNC","C",05,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1020,STR1020,STR1020,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Função"
			STR1020,STR1020,STR1020,; // Decimal // Titulo // Titulo SPA // Titulo //#"Função"
			"@!","If( Vazio(),.T.,ExistCpo( 'SRJ',M->TJ1_FUNC ) )",X3_EMUSO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"SRJ",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ1",Nil,"TJ1_TAR","C",06,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1021,STR1021,STR1021,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Tarefa"
			STR1021,STR1021,STR1021,; // Decimal // Titulo // Titulo SPA // Titulo //#"Tarefa"
			"@!","If( Vazio(),.T.,ExistCpo( 'TN5',M->TJ1_TAR ) )",X3_EMUSO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"TN5",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ1",Nil,"TJ1_CC","C",nTamCC,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1022,STR1022,STR1022,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"C.C."
			STR1023,STR1023,STR1023,; // Decimal // Titulo // Titulo SPA // Titulo //#"Centro de Custo"
			"@!","If( Vazio(),.T.,ExistCpo( 'CTT',M->TJ1_CC ) )",X3_EMUSO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"CTT",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","004","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ1",Nil,"TJ1_AMB","C",06,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1024,STR1024,STR1024,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Amb. Fisico"
			STR1025,STR1025,STR1025,; // Decimal // Titulo // Titulo SPA // Titulo //#"Ambiente Físico"
			"@!","If( Vazio(),.T.,ExistCpo( 'TNE',M->TJ1_AMB ) )",X3_EMUSO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"TNE",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ1",Nil,"TJ1_LOC","C",03,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1026,STR1026,STR1026,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Localização"
			STR1026,STR1026,STR1026,; // Decimal // Titulo // Titulo SPA // Titulo //#"Localização"
			"@!","If( Vazio(),.T.,NGIFDBSEEK( 'TAF',M->TJ1_LOC,8,.T. ) )",X3_EMUSO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"TAF",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ1",Nil,"TJ1_TPFUN","C",01,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1027,STR1027,STR1027,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Tipo Func." 
			STR1028,STR1028,STR1028,; // Decimal // Titulo // Titulo SPA // Titulo //#"Tipo Funcionário"
			"","Pertence( '123' )",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			STR1029,STR1029,STR1029,; // Cbox // Cbox SPA // Cbox ENG // #"1=Funcionário;2=SESMT;3=Outros"
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra			

		aAdd( aSX3,{ "TJ1",Nil,"TJ1_MAT","C",12,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1030,STR1030,STR1030,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Funcionário" 
			STR1031,STR1031,STR1031,; // Decimal // Titulo // Titulo SPA // Titulo //#"Matrícula Funcionário"
			"@!","ExistCpo( 'SRA',M->TJ1_MAT )",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"SRA",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ1",Nil,"TJ1_OSSIMU","C",06,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1032,STR1032,STR1032,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"OS Simul." 
			STR1033,STR1033,STR1033,; // Decimal // Titulo // Titulo SPA // Titulo //#"Ordem de Serviço Simulação"
			"@!","",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","V","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra

		aAdd( aSX3,{ "TJ1",Nil,"TJ1_TPRES","C",01,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1034,STR1034,STR1034,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Tipo Responsável" 
			STR1034,STR1034,STR1034,; // Decimal // Titulo // Titulo SPA // Titulo //#"Tipo Responsável"
			"","Pertence( '123' )",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			STR1035,STR1035,STR1035,; // Cbox // Cbox SPA // Cbox ENG // #"1=Funcionário;2=SESMT;3=Outros"
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra

		aAdd( aSX3,{ "TJ1",Nil,"TJ1_RESPEN","C",12,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1036,STR1036,STR1036,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Responsável" 
			STR1037,STR1037,STR1037,; // Decimal // Titulo // Titulo SPA // Titulo //#"Responsável pela Entrevista"
			"","",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ1",Nil,"TJ1_DTINC","D",08,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1038,STR1038,STR1038,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Dt. Real."
			STR1039,STR1039,STR1039,; // Decimal // Titulo // Titulo SPA // Titulo //#"Data Real. do Questionário."
			"","",X3_EMUSO_USADO,"If( Inclui,dDataBase,TJ1->TJ1_DTINC )",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",".F."," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ1",Nil,"TJ1_USER","C",20,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1040,STR1040,STR1040,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Usuário" 
			STR1040,STR1040,STR1040,; // Decimal // Titulo // Titulo SPA // Titulo //#"Usuário"
			"","",X3_EMUSO_USADO,"If( Inclui,cUserName,TJ1->TJ1_USER )",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",".F."," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ1",Nil,"TJ1_TITULO","C",40,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1041,STR1041,STR1041,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Título" 
			STR1041,STR1041,STR1041,; // Decimal // Titulo // Titulo SPA // Titulo //#"Título"
			"","",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra

		// insere campo de código da SYP para memo
		aAdd( aSX3,{ "TJ1",Nil,"TJ1_COMTCM","C",06,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1042,STR1042,STR1042,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Comentários"
			STR1042,STR1042,STR1042,; // Decimal // Titulo // Titulo SPA // Titulo //#"Comentários"
			"@!","",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","V","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG //
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra

		// insere campo visual para representar memo.
		aAdd( aSX3,{ "TJ1",Nil,"TJ1_COMTVM","M",80,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1042,STR1042,STR1042,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Comentários"
			STR1042,STR1042,STR1042,; // Decimal // Titulo // Titulo SPA // Titulo //#"Comentários"
			"@!","",X3_EMUSO_USADO,"If( !INCLUI,MSMM( TJ1->TJ1_COMTCM ),'' )",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","V","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG //
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra	
			
			
		// TJ5 - "Respostas do Questionário - Respostas"
		aAdd( aSX3,{ "TJ5",Nil,"TJ5_FILIAL","C",nTamFil,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1043,STR1043,STR1043,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Filial"
			STR1043,STR1043,STR1043,; // Decimal // Titulo // Titulo SPA // Titulo //#"Filial"
			"@!","",X3_NAOUSADO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"",1,X3_NAOUSADO_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","V","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","033",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ5",Nil,"TJ5_QUEST","C",06,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1044,STR1044,STR1044,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Questionario" 
			STR1045,STR1045,STR1045,; // Decimal // Titulo // Titulo SPA // Titulo //#"Código do Questionario"
			"@!","ExistCpo( 'TJ2',M->TJ5_QUEST )",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"TJ2",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","V","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra

		aAdd( aSX3,{ "TJ5",Nil,"TJ5_DTRESP","D",08,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1046,STR1046,STR1046,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Data Resposta" 
			STR1046,STR1046,STR1046,; // Decimal // Titulo // Titulo SPA // Titulo //#"Data Resposta"
			"","",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","V","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra

		aAdd( aSX3,{ "TJ5",Nil,"TJ5_PERG","C",04,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1047,STR1047,STR1047,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Pergunta" 
			STR1047,STR1047,STR1047,; // Decimal // Titulo // Titulo SPA // Titulo //#"Pergunta"
			"999","",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ5",Nil,"TJ5_FUNC","C",05,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1048,STR1048,STR1048,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Função"
			STR1048,STR1048,STR1048,; // Decimal // Titulo // Titulo SPA // Titulo //#"Função"
			"@!","If( Vazio(),.T.,ExistCpo( 'SRJ',M->TJ5_FUNC ) )",X3_EMUSO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"SRJ",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ5",Nil,"TJ5_TAR","C",06,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1049,STR1049,STR1049,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Tarefa"
			STR1049,STR1049,STR1049,; // Decimal // Titulo // Titulo SPA // Titulo //#"Tarefa"
			"@!","If( Vazio(),.T.,ExistCpo( 'TN5',M->TJ5_TAR ) )",X3_EMUSO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"TN5",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ5",Nil,"TJ5_CC","C",nTamCC,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1050,STR1050,STR1050,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"C.C."
			STR1051,STR1051,STR1051,; // Decimal // Titulo // Titulo SPA // Titulo //#"Centro de Custo"
			"@!","If( Vazio(),.T.,ExistCpo( 'CTT',M->TJ5_CC ) )",X3_EMUSO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"CTT",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","004","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ5",Nil,"TJ5_AMB","C",06,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1052,STR1052,STR1052,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Amb. Fisico"
			STR1053,STR1053,STR1053,; // Decimal // Titulo // Titulo SPA // Titulo //#"Ambiente Físico"
			"@!","If( Vazio(),.T.,ExistCpo( 'TNE',M->TJ5_AMB ) )",X3_EMUSO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"TNE",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ5",Nil,"TJ5_LOC","C",03,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1054,STR1054,STR1054,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Localização"
			STR1054,STR1054,STR1054,; // Decimal // Titulo // Titulo SPA // Titulo //#"Localização"
			"@!","If( Vazio(),.T.,NGIFDBSEEK( 'TAF',M->TJ5_LOC,8,.T. ) )",X3_EMUSO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"TAF",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra	
			
		aAdd( aSX3,{ "TJ5",Nil,"TJ5_MAT","C",12,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1055,STR1055,STR1055,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Funcionário" 
			STR1055,STR1055,STR1055,; // Decimal // Titulo // Titulo SPA // Titulo //#"Funcionário"
			"@!","ExistCpo( 'SRA',M->TJ5_MAT )",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"SRA",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","V","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra

		aAdd( aSX3,{ "TJ5",Nil,"TJ5_RESPCD","C",1,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1056,STR1056,STR1056,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Resp. Perg. C." 
			STR1057,STR1057,STR1057,; // Decimal // Titulo // Titulo SPA // Titulo //#"Resposta Pergunta Codificada"
			"@!","",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra

		aAdd( aSX3,{ "TJ5",Nil,"TJ5_SEQGTD","C",3,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1058,STR1058,STR1058,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Seq. Registro" 
			STR1059,STR1059,STR1059,; // Decimal // Titulo // Titulo SPA // Titulo //#"Seq. Registro Get Dados"
			"@!","",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","V","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ5",Nil,"TJ5_OSSIMU","C",6,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1060,STR1060,STR1060,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"OS Simul." 
			STR1061,STR1061,STR1061,; // Decimal // Titulo // Titulo SPA // Titulo //#"Ordem de Serviço Simulação"
			"@!","",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","V","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra

		aAdd( aSX3,{ "TJ5",Nil,"TJ5_RSPSO","N",03,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1062,STR1062,STR1062,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Peso" 
			STR1063,STR1063,STR1063,; // Decimal // Titulo // Titulo SPA // Titulo //#"Peso da Resposta"
			"999","",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ5",Nil,"TJ5_TEXTD","C",80,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1064,STR1064,STR1064,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Texto Desc."
			STR1065,STR1065,STR1065,; // Decimal // Titulo // Titulo SPA // Titulo //#"Texto Descritivo"
			"@!","",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ5",Nil,"TJ5_NUMERI","N",09,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			2,STR1066,STR1066,STR1066,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Resp. Num."
			STR1067,STR1067,STR1067,; // Decimal // Titulo // Titulo SPA // Titulo //#"Resposta Numérica"
			"@E 999,999.99","",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra

		// insere campo de código da SYP para memo
		aAdd( aSX3,{ "TJ5",Nil,"TJ5_RESMCD","C",06,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1068,STR1068,STR1068,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"C. Memo Obs."
			STR1069,STR1069,STR1069,; // Decimal // Titulo // Titulo SPA // Titulo //#"Código Memo Obs."
			"@!","",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","V","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG //
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra

		// insere campo visual para representar memo.
		aAdd( aSX3,{ "TJ5",Nil,"TJ5_RESMV","M",80,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1070,STR1070,STR1070,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Observação"
			STR1070,STR1070,STR1070,; // Decimal // Titulo // Titulo SPA // Titulo //#"Observação"
			"@!","",X3_EMUSO_USADO,"If( !INCLUI,MSMM( TJ5->TJ5_RESMV ),'' )",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","V","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG //
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra	
			

	// TJ4 - " Grupo de Perguntas ( novo )", antiga TK0
		aAdd( aSX3,{ "TJ4",Nil,"TJ4_FILIAL","C",nTamFil,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1071,STR1071,STR1071,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Filial"
			STR1071,STR1071,STR1071,; // Decimal // Titulo // Titulo SPA // Titulo //#"Filial"
			"@!","",X3_NAOUSADO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"",1,X3_NAOUSADO_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","V","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","033",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ4",Nil,"TJ4_CODGRU","C",06,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1072,STR1072,STR1072,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Codigo Grupo" 
			STR1072,STR1072,STR1072,; // Decimal // Titulo // Titulo SPA // Titulo //#"Codigo Grupo"
			"@!","ExistChav( 'TJ4',M->TJ4_CODGRU )",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"","INCLUI"," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ4",Nil,"TJ4_DESCRI","C",110,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1073,STR1073,STR1073,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Descrição" 
			STR1073,STR1073,STR1073,; // Decimal // Titulo // Titulo SPA // Titulo //#"Descrição"
			"@!","",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra

		aAdd( aSX3,{ "TJ4",Nil,"TJ4_TIPREG","C",01,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1074,STR1074,STR1074,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Tipo Registro"
			STR1074,STR1074,STR1074,; // Decimal // Titulo // Titulo SPA // Titulo //#"Tipo Registro"
			"@!","Pertence( '1234' )",X3_EMUSO_USADO,"If( Inclui,'1',TJ4->TJ4_TIPREG )",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			STR1075,STR1075,STR1075,; // Cbox // Cbox SPA // Cbox ENG // #"1=Título Central;2=Título de Colunas;3=Total;4=Total por coluna da seção de perguntas"
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra

	// TJ6 - "Desempenho da Fórmula"
		aAdd( aSX3,{ "TJ6",Nil,"TJ6_FILIAL","C",nTamFil,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1076,STR1076,STR1076,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Filial"
			STR1076,STR1076,STR1076,; // Decimal // Titulo // Titulo SPA // Titulo //#"Filial"
			"@!","",X3_NAOUSADO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"",1,X3_NAOUSADO_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","V","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","033",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ6",Nil,"TJ6_CODFOR","C",3,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1077,STR1077,STR1077,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Fórmula" 
			STR1077,STR1077,STR1077,; // Decimal // Titulo // Titulo SPA // Titulo //#"Fórmula"
			"","ExistCpo( 'TG0',M->TJ6_FORMUL )",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ6",Nil,"TJ6_IDFXA","C",03,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1078,STR1078,STR1078,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Id Faixa" 
			STR1078,STR1078,STR1078,; // Decimal // Titulo // Titulo SPA // Titulo //#"Id Faixa"
			"","",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ6",Nil,"TJ6_RETOR","C",50,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1079,STR1079,STR1079,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Editar Opc." 
			STR1080,STR1080,STR1080,; // Decimal // Titulo // Titulo SPA // Titulo //#"Editar Opções"
			"","",X3_EMUSO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra

		aAdd( aSX3,{ "TJ6",Nil,"TJ6_ITDE","N",12,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1081,STR1081,STR1081,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Desempenho De"
			STR1082,STR1082,STR1082,; // Decimal // Titulo // Titulo SPA // Titulo //#"Desempenho De"
			"@E 999,999,999.99","",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{ "TJ6",Nil,"TJ6_ITATE","N",12,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1083,STR1083,STR1083,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Desempenho Até"
			STR1083,STR1083,STR1083,; // Decimal // Titulo // Titulo SPA // Titulo //#"Desempenho Até"
			"@E 999,999,999.99","",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
	//-----------------------------------------------------
	// TI8 - "Relacionamento Questionário x Plano de Ação"
	//-----------------------------------------------------
		aAdd( aSX3,{ "TI8",Nil,"TI8_FILIAL","C",nTamFil,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1084,STR1084,STR1084,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Filial"
			STR1084,STR1084,STR1084,; // Decimal // Titulo // Titulo SPA // Titulo //#"Filial"
			"@!","",X3_NAOUSADO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"",1,X3_NAOUSADO_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","V","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","033",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra

		aAdd( aSX3,{ "TI8",Nil,"TI8_PLACT","C",nTamCodPla,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1085,STR1085,STR1085,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"P. de Ação" 
			STR1086,STR1086,STR1086,; // Decimal // Titulo // Titulo SPA // Titulo //#"Plano de Ação"
			"","",X3_EMUSO_USADO,"TNI->TNI_CODPLA",;  	// Picture // Valid // Usado // Relação
			"",1,X3_OBRIGAT_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","V","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",".F."," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra

		aAdd( aSX3,{ "TI8",Nil,"TI8_QUESTI","C",06,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1087,STR1087,STR1087,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Questionário" 
			STR1087,STR1087,STR1087,; // Decimal // Titulo // Titulo SPA // Titulo //#"Questionário"
			"","If( !Empty( M->TI8_QUESTI ),ExistCpo( 'TJ2',M->TI8_QUESTI ),.t. )",X3_EMUSO_USADO,"",;  	// Picture // Valid // Usado // Relação
			"TJ2",1,X3_OBRIGAT_RESERV,"","S","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","A","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra

		aAdd( aSX3,{ "TI8",Nil,"TI8_NOMQUE","C",40,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR1088,STR1088,STR1088,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Nome Quest."
			STR1088,STR1088,STR1088,; // Decimal // Titulo // Titulo SPA // Titulo //#"Nome Questionário"
			"@!","",X3_EMUSO_USADO,"NGSEEK( 'TJ2',TI8->TI8_QUESTI,1,'TJ2->TJ2_NOMQUE' )",;  	// Picture // Valid // Usado // Relação
			"",1,,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","V","V","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra			

	//--------------------------------
	// Preparando SXA
	//--------------------------------
		aAdd( aSxa,{ "TJ2","1",STR1089,STR1089,STR1089,"S" } ) // "Questionário"
		aAdd( aSxa,{ "TJ2","2",STR1090,STR1090,STR1090,"S" } ) // "Campos Relacionados"
		aAdd( aSxa,{ "TJ2","3",STR1091,STR1091,STR1091,"S" } ) // "Imp. de Variáveis"
		aAdd( aSxa,{ "TJ2","4",STR1092,STR1092,STR1092,"S" } ) // "Inf. Adicionais"

	//-----------------
	// Criacao de SIX
	//-----------------	
		//Formula
		aAdd( aSIX , { "TG0" , "1" , ;//INDICE//ORDEM
							"TG0_FILIAL+TG0_CODFOR" , ;//CHAVE
							STR0001 , ;//DESCRICAO //"Fórmula"
							STR0001 , ;//DESCSPA //"Fórmula"
							STR0001 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Fórmula"
		aAdd( aSIX , { "TG0" , "2" , ;//INDICE//ORDEM
							"TG0_FILIAL+TG0_DESCRI" , ;
							STR0028 , ;//DESCRICAO //"Desc Formula"
							STR0028 , ;//DESCSPA //"Desc Formula"
							STR0028 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Desc Formula"
		
		
		// TJ2
		aAdd( aSIX,{ "TJ2","1","TJ2_FILIAL+TJ2_QUESTI",STR1093,STR1093,STR1093,"S","S" } ) // #"Questionário"
		aAdd( aSIX,{ "TJ2","2","TJ2_FILIAL+TJ2_LOC",STR1094,STR1094,STR1094,"S","S" } ) // #"Localização"
		
		// TJ3
		aAdd( aSIX,{ "TJ3","1","TJ3_FILIAL+TJ3_QUESTI+TJ3_QUESTA",STR1095,STR1095,STR1095,"S","S" } ) // #"Questionário + Questão"
		aAdd( aSIX,{ "TJ3","2","TJ3_FILIAL+TJ3_QUESTI+TJ3_ORDEM",STR1096,STR1096,STR1096,"S","S" } ) // #"Questionário + Ordem"
		aAdd( aSIX,{ "TJ3","3","TJ3_FILIAL+TJ3_QUESTI+TJ3_ORDGRP+TJ3_ORDEM",STR1097,STR1097,STR1097,"S","S" } ) // #"Questionário + Ordem Grupo + Ordem Pergunta"
		aAdd( aSIX,{ "TJ3","4","TJ3_FILIAL+TJ3_CODGRU",STR1098,STR1098,STR1098,"S","S" } ) // #"Grupo de Perguntas"
		
		// TJ1
		aAdd( aSIX,{ "TJ1","1","TJ1_FILIAL+TJ1_QUESTI+DTOS( TJ1_DTINC )+TJ1_FUNC+TJ1_TAR+TJ1_CC+TJ1_AMB+TJ1_LOC+TJ1_MAT+TJ1_OSSIMU",STR1099,STR1099,STR1099,"S","S" } ) // #"Questionário + Data Inclusão + Função + Tarefa + C.C. + Ambiente + Localização + Matrícula + Ordem Simul."
		aAdd( aSIX,{ "TJ1","2","TJ1_FILIAL+TJ1_QUESTI+TJ1_OSSIMU",STR1100,STR1100,STR1100,"S","S" } ) // #"Questionário + Ordem de Simulação"
		aAdd( aSIX,{ "TJ1","3","TJ1_FILIAL+TJ1_LOC",STR1101,STR1101,STR1101,"S","S" } ) // #"Localização"
		aAdd( aSIX,{ "TJ1","4","TJ1_FILIAL+TJ1_DTINC",STR1102,STR1102,STR1102,"S","S" } ) // #"Dt. Real."

		// TJ4
		aAdd( aSIX,{ "TJ4","1","TJ4_FILIAL+TJ4_CODGRU",STR1103,STR1103,STR1103,"S","S" } ) // #"Grupo"
		aAdd( aSIX,{ "TJ4","2","TJ4_FILIAL+TJ4_DESCRI",STR1104,STR1104,STR1104,"S","S" } ) // #"Descrição"

		// TJ5
		aAdd( aSIX,{ "TJ5","1","TJ5_FILIAL+TJ5_QUEST+DTOS( TJ5_DTRESP )+TJ5_FUNC+TJ5_TAR+TJ5_CC+TJ5_AMB+TJ5_LOC+TJ5_MAT+TJ5_OSSIMU+TJ5_PERG+TJ5_RESPCD+TJ5_SEQGTD",STR1105,STR1105,STR1105,"S","S" } ) // #"Questionario + Dt.Inclusão + Função + Tarefa + C.C. + Ambiente + Localização + Matrícula + Ordem Simul. + Questão + Código Resposta + Seq. Registro"
		aAdd( aSIX,{ "TJ5","2","TJ5_FILIAL+TJ5_QUEST+TJ5_PERG",STR1106,STR1106,STR1106,"S","S" } ) // #"Questionario + Pergunta"


		// TJ6
		aAdd( aSIX,{ "TJ6","1","TJ6_FILIAL+TJ6_CODFOR+TJ6_IDFXA",STR1107,STR1107,STR1107,"S","S" } ) // #"Fórmula + Id Faixa"

		// TI8
		aAdd( aSIX,{ "TI8","1","TI8_FILIAL+TI8_PLACT+TI8_QUESTI",STR1108,STR1108,STR1108,"S","S" } ) // #"Questionário + Plano de Ação"
	
	//-----------------
	// Criacao de SX7
	//-----------------
	
	aAdd( aSX7,{ "TJ3_CODGRU","001","TJ4->TJ4_DESCRI","TJ3_NOMGRU","P","S","TJ4",1,'xFilial( "TJ4" ) + M->TJ3_CODGRU',,"S" } )
	aAdd( aSX7,{ "TI8_QUESTI","001","TJ2->TJ2_NOMQUE","TI8_NOMQUE","P","S","TJ2",1,'xFilial( "TJ2" ) + M->TI8_QUESTI',,"S" } )
						
	
	//-----------------
	// Criacao de SX9
	//-----------------
	//Formula
	aAdd( aSX9 , { "TG0" , "" , "TG6" , "TG0_CODFOR"            , "TG6_CODFOR"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	aAdd( aSX9 , { "TG0" , "" , "TGD" , "TG0_CODFOR"            , "TGD_CODFOR"            , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	
	
	// TJ2
	aAdd( aSX9,{ "SRJ",Nil,"TJ2","RJ_FUNCAO","TJ2_FUNC","S","1","N"," ","S","S"   } )
	aAdd( aSX9,{ "TN5",Nil,"TJ2","TN5_CODTAR","TJ2_TAR","S","1","N"," ","S","S"   } )
	aAdd( aSX9,{ "CTT",Nil,"TJ2","CTT_CUSTO","TJ2_CC","S","1","N"," ","S","S"     } )
	aAdd( aSX9,{ "TNE",Nil,"TJ2","TNE_CODAMB","TJ2_AMB","S","1","N"," ","S","S"   } )
	aAdd( aSX9,{ "TAF",Nil,"TJ2","TAF_CODNIV","TJ2_LOC","S","1","N"," ","S","S"   } )
	aAdd( aSX9,{ "TMZ",Nil,"TJ2","TMZ_TERMO","TJ2_CDTEXT","S","1","N"," ","S","S" } )
	aAdd( aSX9,{ "SRA",Nil,"TJ2","RA_MAT","TJ2_CODRES","S","1","N"," ","S","S"    } )

	// TJ3
	aAdd( aSX9,{ "TJ2",Nil,"TJ3","TJ2_QUESTI","TJ3_QUESTI","S","1","N"," ","S","S" } )
	aAdd( aSX9,{ "TJ4",Nil,"TJ3","TJ4_CODGRU","TJ3_CODGRU","S","1","N"," ","S","S" } )
	aAdd( aSX9,{ "TG0",Nil,"TJ3","TG0_CODFOR","TJ3_FORMUL","S","1","N"," ","S","S" } )

	// TJ1
	aAdd( aSX9,{ "TJ2",Nil,"TJ1","TJ2_QUESTI","TJ1_QUESTI","S","1","N"," ","S","S" } )	
	aAdd( aSX9,{ "SRJ",Nil,"TJ1","RJ_FUNCAO","TJ1_FUNC","S","1","N"," ","S","S" } )
	aAdd( aSX9,{ "TN5",Nil,"TJ1","TN5_CODTAR","TJ1_TAR","S","1","N"," ","S","S" } )
	aAdd( aSX9,{ "CTT",Nil,"TJ1","CTT_CUSTO","TJ1_CC","S","1","N"," ","S","S" } )
	aAdd( aSX9,{ "TNE",Nil,"TJ1","TNE_CODAMB","TJ1_AMB","S","1","N"," ","S","S" } )
	aAdd( aSX9,{ "TAF",Nil,"TJ1","TAF_CODNIV","TJ1_LOC","S","1","N"," ","S","S" } )
	aAdd( aSX9,{ "SRA",Nil,"TJ1","RA_MAT","TJ1_MAT","S","1","N"," ","S","S" } )

	// TJ5
	aAdd( aSX9,{ "TJ2",Nil,"TJ5","TJ2_QUESTI","TJ5_QUESTI","S","1","N"," ","S","S" } )	
	aAdd( aSX9,{ "SRJ",Nil,"TJ5","RJ_FUNCAO","TJ5_FUNC","S","1","N"," ","S","S" } )	
	aAdd( aSX9,{ "TN5",Nil,"TJ5","TN5_CODTAR","TJ5_TAR","S","1","N"," ","S","S" } )	
	aAdd( aSX9,{ "CTT",Nil,"TJ5","CTT_CUSTO","TJ5_CC","S","1","N"," ","S","S" } )	
	aAdd( aSX9,{ "TNE",Nil,"TJ5","TNE_CODAMB","TJ5_AMB","S","1","N"," ","S","S" } )	
	aAdd( aSX9,{ "TAF",Nil,"TJ5","TAF_CODNIV","TJ5_LOC","S","1","N"," ","S","S" } )
	aAdd( aSX9,{ "SRA",Nil,"TJ5","RA_MAT","TJ5_MAT","S","1","N"," ","S","S" } )

	// TA3
	aAdd( aSX9,{ "TJ2",Nil,"TG0","TJ2_QUESTI","TG0_QUESTI","S","1","N"," ","S","S" } )

	// TJ6
	aAdd( aSX9,{ "TG0",Nil,"TJ6","TG0_CODFOR","TJ6_CODFOR","S","1","N"," ","S","S" } )

	// TI8
	aAdd( aSX9,{ "TJ2",Nil,"TI8","TJ2_QUESTI","TI8_QUESTI","S","1","N"," ","S","S" } )
	
	//-----------------
	// Criacao de SXB
	//-----------------
	//Formula TG0 - TA3
	aAdd( aSXB , { "TG0" , "1" , "01" , "DB" , STR0030       , STR0030       , STR0030       , "TG0"                     } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Formula"###"Formula"###"Formula"
	aAdd( aSXB , { "TG0" , "2" , "01" , "01" , STR0189        , STR0189        , STR0189        , ""                        } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Código"###"Código"###"Código"
	aAdd( aSXB , { "TG0" , "2" , "02" , "02" , STR0033     , STR0048     , STR0033     , ""                        } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Descrição"###"Descricao"###"Descrição"
	aAdd( aSXB , { "TG0" , "3" , "01" , "01" , STR0190 , STR0190 , STR0190 , "01#MDT851PRO( 'TG0',Nil,3 )"             } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Cadastra Novo"###"Cadastra Novo"###"Cadastra Novo"
	aAdd( aSXB , { "TG0" , "4" , "01" , "01" , STR0001       , STR0001       , STR0001       , "TG0_CODFOR"              } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Fórmula"###"Fórmula"###"Fórmula"
	aAdd( aSXB , { "TG0" , "4" , "02" , "02" , STR0033     , STR0048     , STR0033     , "SubStr(TG0_DESCRI,1,20)" } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM //"Descrição"###"Descricao"###"Descrição"
	aAdd( aSXB , { "TG0" , "5" , "01" , ""   , ""              , ""              , ""              , "TG0->TG0_CODFOR"         } )//XB_ALIAS//XB_TIPO//XB_SEQ//XB_COLUNA//XB_DESCRI//XB_DESCSPA//XB_DESCENG//XB_CONTEM
	
	// Consulta padrão para tabela TJ4
	aAdd( aSxb,{ "TJ4","1","01","DB","","","","TJ4" } )
	aAdd( aSxb,{ "TJ4","2","01","01",STR1109,STR1109,STR1109,"" } ) // #"Código"
	aAdd( aSxb,{ "TJ4","2","02","02",STR1110,STR1110,STR1110,"" } ) // #"Descrição"
	aAdd( aSxb,{ "TJ4","3","","",STR1111,STR1111,STR1111,"01" } ) // #"Incluir"
	aAdd( aSxb,{ "TJ4","4","01","01",STR1112,STR1112,STR1112,"TJ4_CODGRU" } ) // #"Código"
	aAdd( aSxb,{ "TJ4","4","01","02",STR1113,STR1113,STR1113,"TJ4_DESCRI" } ) // #"Descrição"
	aAdd( aSxb,{ "TJ4","4","02","03",STR1113,STR1113,STR1113,"TJ4_DESCRI" } ) // #"Descrição"
	aAdd( aSxb,{ "TJ4","4","02","04",STR1109,STR1109,STR1109,"TJ4_CODGRU" } ) // #"Código"
	aAdd( aSxb,{ "TJ4","5","01","","","","","TJ4->TJ4_CODGRU" } )

	// Consulta padrão para tabela TJ2
	aAdd( aSxb,{ "TJ2","1","01","DB",STR1114,STR1114,STR1114,"TJ2" } ) // #"Questionário"
	aAdd( aSxb,{ "TJ2","2","01","01",STR1115,STR1115,STR1115,"" } ) // #"Código"
	aAdd( aSxb,{ "TJ2","2","02","02",STR1116,STR1116,STR1116,"" } ) // #"Nome"
	aAdd( aSxb,{ "TJ2","4","01","01",STR1115,STR1115,STR1115,"TJ2_QUESTI" } ) // #"Código"
	aAdd( aSxb,{ "TJ2","4","01","02",STR1116,STR1116,STR1116,"TJ2_NOMQUE" } ) // #"Nome"
	aAdd( aSxb,{ "TJ2","4","02","03",STR1116,STR1116,STR1116,"TJ2_NOMQUE" } ) // #"Nome"
	aAdd( aSxb,{ "TJ2","4","02","04",STR1115,STR1115,STR1115,"TJ2_QUESTI" } ) // #"Código"
	aAdd( aSxb,{ "TJ2","5","01","","","","","TJ2->TJ2_QUESTI" } )

	// Consulta padrão para tabela TJ3
	aAdd( aSxb,{ "TJ3","1","01","DB",STR1117,STR1117,STR1117,"TJ3" } ) // #"Questões"
	aAdd( aSxb,{ "TJ3","2","01","01",STR1118,STR1118,STR1118,"" } ) // #"Questionário"
	aAdd( aSxb,{ "TJ3","4","01","01",STR1118,STR1118,STR1118,"TJ3_QUESTI" } ) // #"Questionário"
	aAdd( aSxb,{ "TJ3","4","01","02",STR1119,STR1119,STR1119,"TJ3_QUESTA" } ) // #"Questão"
	aAdd( aSxb,{ "TJ3","4","01","03",STR1120,STR1120,STR1120,"TJ3_PERGUN" } ) // #"Descrição Questão"
	aAdd( aSxb,{ "TJ3","5","01","","","","","TJ3->TJ3_QUESTA" } )
	aAdd( aSxb,{ "TJ3","6","01","","","","","FILSXBTJ3()" } )

	// Consulta padrão para tabela TAF
	aAdd( aSxb,{ "MDTTAF","1","01","DB",STR1121,STR1121,STR1121,"TAF"             } )  // "Localização"
	aAdd( aSxb,{ "MDTTAF","2","01","08",STR1122,STR1122,STR1122,""                } )  // "Nível" 
	aAdd( aSxb,{ "MDTTAF","2","02","09",STR1123,STR1123,STR1123 ,""                } ) // "Nome Nivel"
	aAdd( aSxb,{ "MDTTAF","4","01","01",STR1122,STR1122,STR1122,"TAF_CODNIV"      } )  // "Nível"
	aAdd( aSxb,{ "MDTTAF","4","01","02",STR1123,STR1123,STR1123,"TAF_NOMNIV"      } )  // "Nome Nivel"
	aAdd( aSxb,{ "MDTTAF","4","02","01",STR1123,STR1123,STR1123,"TAF_NOMNIV"      } )
	aAdd( aSxb,{ "MDTTAF","4","02","02",STR1122,STR1122,STR1122,"TAF_CODNIV"      } )
	aAdd( aSxb,{ "MDTTAF","5","01",""  ,""     ,""     ,""     ,"TAF->TAF_CODNIV" } )
	aAdd( aSxb,{ "MDTTAF","6","01",""  ,""     ,""     ,""     ,"TAF->TAF_INDCON = '2' .And. TAF->TAF_MODMDT = 'X'" } )

	
	//-----------------
	// Criacao de HELP
	//-----------------

	//Formula TG0 - TA3
	aAdd( aHelp , { "TG0_FILIAL" , STR0195 } )//CAMPO//DESCRICAO //"Filial do sistema."
	aAdd( aHelp , { "TG0_CODFOR" , STR0196 } )//CAMPO//DESCRICAO //"Código de identificação da fórmula."
	aAdd( aHelp , { "TG0_DESCRI" , STR0197 } )//CAMPO//DESCRICAO //"Descrição da fórmula."
	aAdd( aHelp , { "TG0_FORMUL" , STR0198 } )//CAMPO//DESCRICAO //"Critérios que o usuário pode escolher e adicionar para compor a fórmula."	
	aAdd( aHelp , { "TG0_QUESTI" , STR1124 } ) // "Indica Questionário relacionado a Fórmula."
	aAdd( aHelp , { "TG0_TPFORM" , STR1125 +; // "Indica tipo da Fórmula. 1 para indicar Fórmula de Critério ou 2 para indicar que se trata"
								   STR1126 } ) // "de uma fórmula a ser usada em Questão de Questionário de Segurança do Trabalho."

	
	// TJ2 - Questionário
	aAdd( aHelp,{ "TJ2_FILIAL" ,STR1128 } ) // #"Indica a Filial do Questionário."
	aAdd( aHelp,{ "TJ2_QUESTI" ,STR1129 } ) // #"Informar o Código do Questionário."
	aAdd( aHelp,{ "TJ2_NOMQUE" ,STR1130 } ) // #"Informar o Nome do Questionário."
	aAdd( aHelp,{ "TJ2_FUNC"   ,STR1131 } ) // #"Informar a Função Relacionada ao Questionário."
	aAdd( aHelp,{ "TJ2_TAR"    ,STR1132 } ) // #"Informar a Tarefa Relacionada ao Questionário."
	aAdd( aHelp,{ "TJ2_CC"     ,STR1133 } ) // #"Informar o Centro de Custo Relacionado ao Questionário."
	aAdd( aHelp,{ "TJ2_AMB"    ,STR1134 } ) // #"Informar o Ambiente Físico Relacionado ao Questionário."
	aAdd( aHelp,{ "TJ2_LOC"    ,STR1135 } ) // #"Informar a Localização Relacionada ao Questionário."
	aAdd( aHelp,{ "TJ2_INDDAT" ,STR1136 } ) // #"Informar 1 para imprimir a Data de Realização no cabeçalho, 2 para imprimir no rodapé ou 3 para não imprimir a variável."
	aAdd( aHelp,{ "TJ2_INDEMP" ,STR1137 } ) // #"Informar 1 para imprimir a Empresa no cabeçalho, 2 para imprimir no rodapé ou 3 para não imprimir a variável."
	aAdd( aHelp,{ "TJ2_INDTIT" ,STR1138 } ) // #"Informar 1 para imprimir o Nome do Questionário no cabeçalho, 2 para imprimir no rodapé ou 3 para não imprimir a variável."
	aAdd( aHelp,{ "TJ2_INDPAG" ,STR1139 } ) // #"Informar 1 para imprimir o Número da Página no cabeçalho, 2 para imprimir no rodapé ou 3 para não imprimir a variável."
	aAdd( aHelp,{ "TJ2_INDTEX" ,STR1140 } ) // #"Informar 1 para imprimir o Campo Texto no cabeçalho, 2 para imprimir no rodapé ou 3 para não imprimir a variável."
	aAdd( aHelp,{ "TJ2_INDRES" ,STR1141 } ) // #"Informar 1 para imprimir o Responsável no cabeçalho, 2 para imprimir no rodapé ou 3 para não imprimir a variável."
	aAdd( aHelp,{ "TJ2_CDTEXT" ,STR1142 } ) // #"Informar Código do Texto relacionado ao Questionário."
	aAdd( aHelp,{ "TJ2_TPRES"  ,STR1143 } ) // #"Informar o tipo de responsável pelo questionário."
	aAdd( aHelp,{ "TJ2_CODRES" ,STR1144 } ) // #"Informe neste campo a Matrícula do Funcionário, ou o Código do SESMT ou o Nome em caso de responsável tipo 'Outros'."
	aAdd( aHelp,{ "TJ2_DTCAD"  ,STR1145 } ) // #"Data de cadastro, preenchida automaticamente com a Data Atual."
	aAdd( aHelp,{ "TJ2_USER"   ,STR1146 } ) // #"Usuário que realizou o cadastro do questionário."
	aAdd( aHelp,{ "TJ2_NOMRES" ,STR1147 } ) // #"Indica Nome do Responsável"
	
	// TJ3 - Questões do Questionário.
	aAdd( aHelp,{ "TJ3_FILIAL" ,STR1148 } ) // #"Filial da Questão."
	aAdd( aHelp,{ "TJ3_QUESTI" ,STR1149 } ) // #"Questionário relacionado a Questão."
	aAdd( aHelp,{ "TJ3_NOMQUE" ,STR1150 } ) // #"Nome Questionário relacionado a Questão."
	aAdd( aHelp,{ "TJ3_QUESTA" ,STR1151 } ) // #"Informe o Número da Questão."
	aAdd( aHelp,{ "TJ3_PERGUN" ,STR1152 } ) // #"Informe a Pergunta da Questão."
	aAdd( aHelp,{ "TJ3_INDSEX" ,STR1153 } ) // #"Informe o Sexo relacionado ao Questionário."
	aAdd( aHelp,{ "TJ3_CODGRU" ,STR1154 } ) // #"Indica o Grupo da Pergunta."
	aAdd( aHelp,{ "TJ3_COMBO"  ,STR1155 } ) // #"Informe as opções da pergunta."
	aAdd( aHelp,{ "TJ3_TPLIST" ,STR1156 } ) // #"Informe o tipo de opção."
	aAdd( aHelp,{ "TJ3_ONMEMO" ,STR1157 } ) // #"Informe se pergunta possui campo memo para inclusão de texto."
	aAdd( aHelp,{ "TJ3_NOMGRU" ,STR1158 } ) // #"Nome do Grupo da pergunta."
	aAdd( aHelp,{ "TJ3_ORDGRP" ,STR1159 } ) // #"Indica a Ordem do Grupo."
	aAdd( aHelp,{ "TJ3_TIPGRP" ,STR1160 } ) // #"Indica o tipo do grupo, caso 'Normal' será apenas grupo para conter perguntas, caso 'Rótulo' não poderá ter perguntas relacionadas, sendo apenas para ser impresso no relatório como um rótulo."	
	aAdd( aHelp,{ "TJ3_DEFAUL" ,STR1161 } ) // #"Informe a opção default/padrão."
	aAdd( aHelp,{ "TJ3_ORDEM"  ,STR1162 } ) // #"Informar Ordem de apresentação da pergunta dentro do Questionário."
	aAdd( aHelp,{ "TJ3_TAM"    ,STR1163 } ) // #"Indica o tamanho máximo para campo de resposta, deve estar de 1 até 40."
	aAdd( aHelp,{ "TJ3_FORMAT" ,STR1164 } ) // #"Informar formato do campo para resposta númerica, exemplo: 999 para inteiros ou 99.99 para decimais."
	aAdd( aHelp,{ "TJ3_FORMUL" ,STR1165 } ) // #"Código da fórmula de cálculo, caso seja informado a resposta da pergunta será obtida através da fórmula."
	aAdd( aHelp,{ "TJ3_CATOT"  ,STR1166 } ) // #"Para pergunta do tipo resultado de fórmula e pertencente a grupo de Título de Colunas, indica se deve calcular a soma na linha de totais ou executar a fórmula da pergunta baseando-se nos valores da linha de totais."
	
	// TJ1 - Cabeçalho Respostas do Questionário
	aAdd( aHelp,{ "TJ1_FILIAL" ,STR1167 } ) // #"Indica a Filial da Resposta de Questionário."
	aAdd( aHelp,{ "TJ1_QUESTI" ,STR1168 } ) // #"Indica o Questionário relacionado a resposta."
	aAdd( aHelp,{ "TJ1_FUNC"   ,STR1169 } ) // #"Indica Função relacionada ao Questionário."
	aAdd( aHelp,{ "TJ1_TAR"    ,STR1170 } ) // #"Indica Tarefa relacionada ao Questionário Respondido."
	aAdd( aHelp,{ "TJ1_CC"     ,STR1171 } ) // #"Indica Centro de Custo relacionado ao Questionário Respondido."
	aAdd( aHelp,{ "TJ1_AMB"    ,STR1172 } ) // #"Indica o Ambiente relacionado ao Questionário Respondido."
	aAdd( aHelp,{ "TJ1_LOC"    ,STR1173 } ) // #"Indica Localização relacionada ao Questionário Respondido."
	aAdd( aHelp,{ "TJ1_MAT"    ,STR1174 } ) // #"Indica a Matrícula do Funcionário caso resposta esteja relacionada a um Funcionário"
	aAdd( aHelp,{ "TJ1_RESPEN" ,STR1175 } ) // #"Indica o código do responsável pela entrevista."
	aAdd( aHelp,{ "TJ1_DTINC"  ,STR1176 } ) // #"Indica a Data de Inclusão, preenchido automaticamente com a data atual."
	aAdd( aHelp,{ "TJ1_USER"   ,STR1177 } ) // #"Indica o Usuário que realizou a inclusão."
	aAdd( aHelp,{ "TJ1_TITULO" ,STR1178 } ) // #"Informar o Titulo do campo de comentários."
	aAdd( aHelp,{ "TJ1_COMTCM" ,STR1179 } ) // #"Indica código para identificação do Comentário no SYP."
	aAdd( aHelp,{ "TJ1_COMTVM" ,STR1180 } ) // #"Comentários relacionados ao Questionário Respondido."
	aAdd( aHelp,{ "TJ1_OSSIMU" ,STR1181 } ) // #"Ordem de Serviço de Simulação. Tabela TBG"
	aAdd( aHelp,{ "TJ1_TPRES"  ,STR1182 } ) // #"Indica Tipo Responsável."
	
	// TJ5 - Respostas do Questionário
	aAdd( aHelp,{ "TJ5_FILIAL" ,STR1183 } ) // #"Indica Filial das respostas do Questionário."
	aAdd( aHelp,{ "TJ5_QUEST"  ,STR1184 } ) // #"Indica Questionário relacionado a resposta."
	aAdd( aHelp,{ "TJ5_DTRESP" ,STR1185 } ) // #"Data Resposta."
	aAdd( aHelp,{ "TJ1_TPFUN"  ,STR1186 } ) // #"Indica tipo do Funcionário: 1 para Funcionário, 2 para SESMT e 3 para Outros"
	aAdd( aHelp,{ "TJ5_MAT"    ,STR1187 } ) // #"Indica Funcionário relacionado a resposta."
	aAdd( aHelp,{ "TJ5_PERG"   ,STR1188 } ) // #"Indica a pergunta relacionado a resposta."
	aAdd( aHelp,{ "TJ5_FUNC"   ,STR1189 } ) // #"Função relacionada a resposta."
	aAdd( aHelp,{ "TJ5_TAR"    ,STR1190 } ) // #"Tarefa relacionada a resposta."
	aAdd( aHelp,{ "TJ5_CC"     ,STR1191 } ) // #"Centro de Custo relacionado a resposta."
	aAdd( aHelp,{ "TJ5_AMB"    ,STR1192 } ) // #"Ambiente relacionado a resposta."
	aAdd( aHelp,{ "TJ5_LOC"    ,STR1193 } ) // #"Localização relacionada a resposta."
	aAdd( aHelp,{ "TJ5_RESPCD" ,STR1194 } ) // #"Resposta da pergunta codificada"
	aAdd( aHelp,{ "TJ5_SEQGTD" ,STR1195 } ) // #"Sequencial de registro na Get Dados para Título de Colunas."
	aAdd( aHelp,{ "TJ5_OSSIMU" ,STR1196 } ) // #"Ordem de Serviço de Simulação relacionada a resposta."
	aAdd( aHelp,{ "TJ5_RSPSO"  ,STR1197 } ) // #"Peso da Resposta."
	aAdd( aHelp,{ "TJ5_TEXTD"  ,STR1198 } ) // #"Resposta em Texto Descritivo"
	aAdd( aHelp,{ "TJ5_NUMERI" ,STR1199 } ) // #"Resposta Numérica."
	aAdd( aHelp,{ "TJ5_RESMCD" ,STR1200 } ) // #"Código de Memo Observação para identificação na SYP."
	aAdd( aHelp,{ "TJ5_RESMV"  ,STR1201 } ) // #"Observações relacionadas a resposta."
	
	// TJ4 - Grupo de Perguntas do Questionário
	aAdd( aHelp,{ "TJ4_FILIAL" ,STR1202 } ) // #"Indica Filial do Grupo de Perguntas."
	aAdd( aHelp,{ "TJ4_CODGRU" ,STR1203 } ) // #"Informar o código do grupo de perguntas."
	aAdd( aHelp,{ "TJ4_DESCRI" ,STR1204 } ) // #"Informar a descrição do grupo de perguntas."
	aAdd( aHelp,{ "TJ4_TIPREG" ,STR1205 } ) // #"Informar o tipo de registro. Este campo identifica o formato do registro de grupos de perguntas, podendo ser: 1=Titulo Central,2=Titulo de Colunas,3=Total,4=Total por coluna da seção de perguntas"

	// TJ6 - Desempenho da Fórmula
	aAdd( aHelp,{ "TJ6_FILIAL" ,STR1206 } ) // #"Indica Filial do Desempenho da Fórmula"
	aAdd( aHelp,{ "TJ6_CODFOR" ,STR1207 } ) // #"Indica Código da Fórmual que Desempenho está relacionado."
	aAdd( aHelp,{ "TJ6_IDFXA"  ,STR1208 } ) // #"Id da Faixa de Desempenho"
	aAdd( aHelp,{ "TJ6_ITDE"   ,STR1209 } ) // #"Indica a faixa inicial do item de desempenho."
	aAdd( aHelp,{ "TJ6_ITATE"  ,STR1210 } ) // #"Indica a faixa final do item de desempenho."
	aAdd( aHelp,{ "TJ6_RETOR"  ,STR1211 } ) // #"Indica o texto de retorno do item, que será exibido no relatório de Desvio de Respostas de acordo com o resultado da Fórmula."
	
	// TI8 - Relacionamento Questionário Plano de Ação
	aAdd( aHelp,{ "TI8_FILIAL" ,STR1212 } ) // #"Filial"
	aAdd( aHelp,{ "TI8_PLACT"  ,STR1213 } ) // #"Plano de Ação"
	aAdd( aHelp,{ "TI8_QUESTI" ,STR1214 } ) // #"Questionário relacioado ao Plano de Ação."
	aAdd( aHelp,{ "TI8_NOMQUE" ,STR1215 } ) // #"Indica Nome Questionário."
	
Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} fFinal
Ajustes a serem feitos apóes a atualização do dicionário.

@return Nil
@author André Felipe Joriatti
@since 20/08/2013
/*/
//---------------------------------------------------------------------

Static Function fFinal()

	Local cQuery := ""

	// Seta campo com conteúdo padrão
	cQuery := " UPDATE " + RETSQLNAME( "TJ3" ) + " SET TJ3_CATOT = '1' WHERE TJ3_CATOT = '' "
	TCSqlExec( cQuery )

Return Nil