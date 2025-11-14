#Include 'Protheus.ch'
#Include 'UPDMDTCH1.ch'
#define UPDVERSAO 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT72
@author Rodrigo Soledade
@since 25/05/13
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDMDT72()
	Local cModulo := "MDT"
	Local bPrepar := {|| fUpdIni72() }
	Local nVersao := 1
	Local bFinish := { || }

	NGCriaUpd( cModulo,bPrepar,nVersao,bFinish )
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fUpdIni72
Inicializa variáveis para alteração do dicionário.

@author Rodrigo Soledade
@since 11/07/13
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fUpdIni72()

	aSX2	:= {}
	aSX3	:= {}
	aSX6	:= {}
	aHelp	:= {}                                                            
              
	//---------------------------
	// Preparando SX2
	//---------------------------
		aAdd( aSX2, {"TNF",Nil,Nil,Nil,Nil,Nil})

	//---------------------------
	// Preparando SX3
	//---------------------------
			
	aAdd( aSX3,{ "TNF",Nil,"TNF_DEVBIO","C",1,;	// Arquivo // Ordem // Campo // Tipo // Tamanho
			0,STR0888,STR0888,STR0888,;  	// Decimal // Titulo // Titulo SPA // Titulo //#"Dev. Biomet"
			STR0889,STR0889,STR0889,; // Decimal // Titulo // Titulo SPA // Titulo //#"Devolução Biometria"
			"@!","PERTENCE('12')",X3_EMUSO_USADO," ",;  	// Picture // Valid // Usado // Relação
			"",1,"þÀ","","","",;          	// F3 // Nivel // Reserv // Check // Trigger // Propri
			"N","V","R","","",;	        // Browse // Visual // Context // Obrigat // VldUser
			"1=Sim;2=Não","1=Sim;2=Não","1=Sim;2=Não",; // Cbox // Cbox SPA // Cbox ENG
			"",""," ","","",""," ",; 		// PictVar // When // IniBrw // SXG // Folder // Pyme
			"","","","" } )  				// ChkSQL // IdxSrv // Idx // Ortogra
			
	//------------------------
	// Preparando o HELP
	//------------------------
		aAdd( aHelp,{ "TNF_DEVBIO"	,STR0890 } )//"Indica se foi utilizado a biometria na devolução do EPI."
				
	//---------------------------
	// Preparando SX6
	//---------------------------
		aAdd(aSX6, {"MV_DEVBIOM","C",	STR0891	,; //"Indica se utiliza Biometria na Devolução do EPI."
							 			STR0891 ,;
										STR0891 ,;
									 	STR0892	,; //"1=Sim ou 2=Não."
									 	STR0892	,;
									 	STR0892	,;
							 			" ",;
							 			" ",;
									 	" ",;
									 	"2","2","2","S"})   
									 			
Return
