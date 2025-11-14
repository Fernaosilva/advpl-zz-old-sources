#Include 'Protheus.ch'
#Include 'UPDMDTCH.ch'

//---------------------------------------------------------------------
/*/{Protheus.doc} UpdMDT64
Criação de parâmetros e tabela para LOG de deleção de exames programados.
Uso na rotina MDTA995.

@author André Felipe Joriatti
@since 08/02/13
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
User Function UpdMDT64()
	Local cModulo := "MDT"
	Local bPrepar := {|| fUpdIni64() }
	Local nVersao := 1
	Local bFinish := { || }

	NGCriaUpd( cModulo,bPrepar,nVersao,bFinish )
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fUpdIni64
Inicializa variáveis para alteração do dicionário.

@author André Felipe Joriatti
@since 08/02/2013
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fUpdIni64()

	Local nTamFil := If( FindFunction( "FWSizeFilial" ),FWSizeFilial(),2 )

	aSX2  := {}
	aSX3  := {}
	aSX6  := {}
	aSix  := {}
	aHelp := {}

	//---------------------------
	// Preparando SX2
	//---------------------------
		aAdd( aSX2,{ "TKZ",NIL,STR0870,STR0870,STR0870,"E","TKZ_FILIAL+TKZ_NUM" } ) // #"LOG Proc. Exec. - MDTA995"
	
	//---------------------------
	// Preparando SIX
	//---------------------------
		aAdd( aSIX,{ "TKZ","1","TKZ_FILIAL+TKZ_NUM",STR0871,STR0871,STR0871,"S","S" } ) // #"ID Processo"
		aAdd( aSIX,{ "TKZ","2","TKZ_FILIAL+DTOS(TKZ_DTPRC)+TKZ_HRPRC+TKZ_TIPPER",STR0873,STR0873,STR0873,"S","S" } ) // #"Data Processo Exec. + Hora Processo Exec. + Tipo Periodicidade"

	//---------------------------
	// Preparando SX3
	//---------------------------
		//-------------------
		// TKZ - "LOG Proc. Exec. - MDTA995"
		//-------------------
		aAdd( aSX3,{ "TKZ",Nil,"TKZ_FILIAL","C",nTamFil,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0874,STR0874,STR0874,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Filial"
			STR0874,STR0874,STR0874,; // Decimal // Titulo // Titulo SPA // Titulo
			"@!","",X3_NAOUSADO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"",1,X3_NAOUSADO_RESERV,"","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","V","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","033",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
		
		aAdd( aSX3,{ "TKZ",Nil,"TKZ_NUM","C",06,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0875,STR0875,STR0875,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"ID Proc." 
			STR0875,STR0875,STR0875,; // Decimal // Titulo // Titulo SPA // Titulo //#"ID Proc."
			"@!","",X3_EMUSO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","V","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",".F."," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra

		aAdd( aSX3,{ "TKZ",Nil,"TKZ_DTPRC","D",08,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0876,STR0876,STR0876,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Data Proc."
			STR0877,STR0877,STR0877,; // Decimal // Titulo // Titulo SPA // Titulo //#"Data Processamento"
			"","",X3_EMUSO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","V","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",".F."," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra

		aAdd( aSX3,{"TKZ",Nil,"TKZ_HRPRC","C",05,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0878,STR0878,STR0878,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Hora Proc."
			STR0879,STR0879,STR0879,; // Decimal // Titulo // Titulo SPA // Titulo //#"Hora Processamento"
			"99:99","",X3_EMUSO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","V","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",".F."," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra

		aAdd( aSX3,{"TKZ",Nil,"TKZ_TIPPER","C",01,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0880,STR0880,STR0880,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Tipo Per."
			STR0881,STR0881,STR0881,; // Decimal // Titulo // Titulo SPA // Titulo //#"Tipo Periodicidade"
			"@!","",X3_EMUSO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","V","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",".F."," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra
			
		aAdd( aSX3,{"TKZ",Nil,"TKZ_QTREG","N",07,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0890,STR0890,STR0890,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Qtd. Exa.Del"
			STR0891,STR0891,STR0891,; // Decimal // Titulo // Titulo SPA // Titulo //#"Qtd. Exames Deletados"
			"@E 9,999,999","",X3_EMUSO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;            	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"S","V","R","","",;	                // Browse // Visual // Context // Obrigat // VldUser
			"","","",; // Cbox // Cbox SPA // Cbox ENG
			"",".F."," ","","",""," ",; 			// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  						// ChkSQL // IdxSrv // Idx // Ortogra

	//------------------------
	// Preparando o HELP
	//------------------------
		aAdd( aHelp,{ "TKZ_FILIAL",STR0882 } ) // #"Indica Filial em que foi executado o processamento da rotina."
		aAdd( aHelp,{ "TKZ_NUM"   ,STR0883 } ) // #"Indica o número sequencial do processamento."
		aAdd( aHelp,{ "TKZ_DTPRC" ,STR0884 } ) // #"Indica a Data de Processamento da deleção de exames."
		aAdd( aHelp,{ "TKZ_HRPRC" ,STR0885 } ) // #"Indica a Hora do Processamento de deleção de exames."
		aAdd( aHelp,{ "TKZ_TIPPER",STR0886 } ) // #"Indica o tipo de periodicidade configurado, no momento da execução do processamento de acordo com o parametro MV_NG2DEL."
		aAdd( aHelp,{ "TKZ_QTREG" ,STR0892 } ) // #"Indica quantidade de exames que foram deletados no processamento."

	//------------------------
	// Preparando o SX6
	//------------------------
		// parametro que indica a periodicidade com que a rotina MDTA995 deve ser executada
		aAdd( aSX6,{ "MV_NG2DEL","C",STR0887,STR0887,STR0887,STR0888,STR0888,STR0888,; // #"Periodicidade de del. de exa. progr. de Func. " # "Transf. ou Dem.-D=Del. Diária;S=Del. Semanal; Q=Del"
			STR0889,STR0889,STR0889,"","","","S" } ) //# " Quinz.;M=Del. Mens.;T=Del. Trim.;' '=ñ roda proc."

Return