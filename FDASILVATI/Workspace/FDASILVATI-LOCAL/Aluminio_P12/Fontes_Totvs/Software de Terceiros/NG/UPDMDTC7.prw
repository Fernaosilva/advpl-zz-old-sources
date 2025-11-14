#Include "Protheus.ch"
#INCLUDE "updmdtch2.ch"
#define UPDVERSAO 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTC7
Cria campo de Filial do Componente da brigada.

@author Guilherme Freudenburg
@since 05/02/2016
@version 1.0
@return 
/*/
//---------------------------------------------------------------------
User Function UPDMDTC7() 
  
	Local cModulo := "MDT"  
	Local bPrepar := {|| fUpdIni() } 
	Local nVersao := UPDVERSAO
	Local bFinish := {|| fMDTFIMC7() }

	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)
 
Return 

//---------------------------------------------------------------------
/*/{Protheus.doc} fUpdIni
Funcao que carrega variaveis para alteracao do dicionario.   

@author Guilherme Freudenburg 
@since 05/02/2016
@version 1.0
@return 
/*/
//---------------------------------------------------------------------
Static Function fUpdIni() 

	Local nFILIAL	:= If((TAMSX3("TMY_FILIAL")[1]) > 0,TAMSX3("TMY_FILIAL")[1], 8)

	aSix := {}
	aSX2 := {} 
	aSX3 := {} 
	aSXB := {}
	aHelp := {}
	aSx3Alter := {}
	aSX9 := {}

//------------------------------------------------- 
// -- Preparando o SX2
//------------------------------------------------- 
	aAdd( aSX2 , { "TKM" } ) // Brigada x Componentes
			
//-------------------------------------------------   
// -- Inclusão de SIX
//------------------------------------------------- 
	aAdd( aSix, { "TKM", "8", "TKM_FILIAL+TKM_BRIGAD+TKM_FILMAT+TKM_MATFUN", STR0309, STR0309, STR0309, "S", "N" } ) // "Brigada+Filial Mart.+Mat. Func."	
			
//------------------------------------------------- 			 	  
// -- Inclusão do SX9
//------------------------------------------------- 
	aADD(aSX9, {"SRA",NIL,"TKM","RA_FILIAL+RA_MAT"	 ,"TKM_FILMAT+TKM_MATFUN" 	,"S","1","N"," ","N","S"})
			
//-------------------------------------------------   
// -- Inclusão de SX3  
//------------------------------------------------- 
	aAdd(aSX3, {'TKM',Nil,'TKM_FILMAT','C',nFILIAL,Nil,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				 STR0303, STR0303, STR0303,; //Tit. Port.,Tit.Esp.,Tit.Ing. // "Filial Matr."
				 STR0304,STR0304,STR0304,; //Desc. Port.,Desc.Esp.,Desc.Ing. // "Filial Matricula"
				 '',; //Picture
				 'MDT560FILF()',; //Valid
				 X3_EMUSO_USADO,; //Usado
				 '',;//Relacao
				 'XM0',1,X3_USADO_RESERV,'','',; //F3,Nivel,Reserv,Check,Trigger
				 'S','S','A','R',X3_X3OBRIG,; //Propri,Browse,Visual,Context,Obrigat
				 '',; //VldUser  
				 '','','',; //Box Port.,Box Esp.,Box Ing.
				 '','lTravFilMAt','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				 'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
//------------------------------------------------- 
// -- Inclusão de Helps  
//-------------------------------------------------  
	aAdd( aHelp , { "TKM_FILMAT" , STR0305	} ) //"Indica qual a filial do componente."
	   
//------------------------------------------------- 			 	
// -- Inclusão do SXB   
//------------------------------------------------- 
	aAdd(aSxb,{"SRAF", "1", "01", "DB", STR0306	, STR0306	, STR0306 	, "SRA"            																												}) //"Funcionários"
	aAdd(aSxb,{"SRAF", "2", "01", "01", STR0307	, STR0307 	, STR0307 	, "  "             																												}) //"Matrícula"
	aAdd(aSxb,{"SRAF", "2", "02", "02", STR0308	, STR0308	, STR0308	, "  "             																												}) //"Nome"
	aAdd(aSxb,{"SRAF", "4", "01", "01", STR0307	, STR0307	, STR0307 	, "RA_MAT"     																													}) //"Matrícula" 
	aAdd(aSxb,{"SRAF", "4", "01", "02", STR0308	, STR0308	, STR0308	, "RA_NOME"																														}) //"Nome"
	aAdd(aSxb,{"SRAF", "4", "02", "01", STR0308	, STR0308	, STR0308 	, "RA_NOME"     																													}) //"Matrícula" 
	aAdd(aSxb,{"SRAF", "4", "02", "02", STR0307	, STR0307	, STR0307 	, "RA_MAT"																															}) //"Nome"
	aAdd(aSxb,{"SRAF", "5", "01", " " , " "	    , " "	  	," "      	, "SRA->RA_MAT"																													})
	aAdd(aSXB,{"SRAF", "6", "01", " " , " "       , " "   	," "		, "If(!Empty(M->TKM_FILMAT),SRA->RA_FILIAL==cFilAnt .And. !(SRA->RA_SITFOLH == 'D' .Or. !Empty(RA_DEMISSA) ),.T.)"	})		
		 
//-------------------------------------------------  
// -- Alteração do SX3 
//-------------------------------------------------      
	aAdd( aSx3Alter, { "TKM", "TKM_MATFUN", "X3_F3", "SRAF" } ) //Altera a consulta padrão
	aAdd( aSx3Alter, { "TKM", "TKM_MATFUN", "X3_VALID", "MDTVERFUN(M->TKM_MATFUN , M->TKM_FILMAT)" } )//Altera a validação 
	aAdd( aSx3Alter, { "TKM", "TKM_FUNCAO", "X3_WHEN", "MDT560OLD()" } )//Altera a validação 
      
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fMDTFIMC7
Função para ordenar os campos

@author Guilherme Freudenburg
@since 05/02/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fMDTFIMC7()  

	NGSX3ORDER( "TKM_ORDEM"	,"TKM"	,"TKM_FILMAT"	,,.F.)
	NGSX3ORDER( "TKM_FILMAT"	,"TKM"	,"TKM_MATFUN"	,,.F.)
	NGSX3ORDER( "TKM_MATFUN"	,"TKM"	,"TKM_NOMFUN"	,,.F.)
	NGSX3ORDER( "TKM_NOMFUN"	,"TKM"	,"TKM_DTINCL"	,,.F.)
	NGSX3ORDER( "TKM_DTINCL"	,"TKM"	,"TKM_DTSAID"	,,.F.)
	NGSX3ORDER( "TKM_DTSAID"	,"TKM"	,"TKM_FUNCAO"	,,.F.)  
	NGSX3ORDER( "TKM_FUNCAO"	,"TKM"	,"TKM_DESFUN"	,,.F.)
	NGSX3ORDER( "TKM_DESFUN"	,"TKM"	,"TKM_TIPO"	,,.F.)
	NGSX3ORDER( "TKM_TIPO"	,"TKM"	,"TKM_ATRIB"	,,.F.)
	
	//----------------------------------------------------------------------
	//Verifica todos os registros e adiciona a mesma filial da brigada. 
	//----------------------------------------------------------------------
	dbSelectarea("TKM")
	dbGoTop()
	While !Eof()
		RecLock( "TKM" , .F. )
		TKM->TKM_FILMAT := TKM->TKM_FILIAL
		MsUnlock( "TKM" ) 
		TKM->(dbSkip())
	End

Return