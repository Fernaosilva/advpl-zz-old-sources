#Include "Protheus.ch"
#Include "UPDMDTCH2.ch" 
#define UPDVERSAO 1   
       
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTB9
Efetua a criação de campo na TM8 - Normalidade Exame.

@author Guilherme Freudenburg
@since 11/08/2015
@return 
/*/
//---------------------------------------------------------------------
User Function UPDMDTB9()

	Local cModulo := "MDT"
	Local bPrepar := {|| fUpdIniB9() }
	Local nVersao := UPDVERSAO
	Local bFinish := {|| B9Finish()}

	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)

Return  

//---------------------------------------------------------------------
/*/{Protheus.doc} fUpdIniB9
Funcao que carrega variaveis para alteracao do dicionario.

@author Guilherme Freudenburg
@since 11/08/2015
@return
/*/
//---------------------------------------------------------------------
Static Function fUpdIniB9()
	  
	//Variáveis utilizadas
	aSX2	:=	{}
	aSX3	:=	{}
  
	//-------------------------       
	// PREPARANDO SX2 - TABELA      
	//-------------------------
  	aAdd(aSX2,{"TM8",Nil,Nil,Nil,Nil,Nil,Nil})//"Normalidade Exame"

	//---------------------           
	// CRIAÇÃO SX3 - CAMPOS
	//--------------------- 
	aAdd(aSX3, {'TM8',nil,'TM8_SEXO','C',1,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais	-
					STR0193,STR0193,STR0193,; 	//Tit. Port.,Tit.Esp.,Tit.Ing. 				-
					STR0193,STR0193,STR0193,;	//Desc. Port.,Desc.Esp.,Desc.Ing.         - "Sexo"
					'@!',;							//Picture										-
					'Pertence("123")',;			//Valid										-
					X3_EMUSO_USADO,;				//Usado										-	
					'',;							//Relacao     								-
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger				-
					'S','N','A','R','',;			//Propri,Browse,Visual,Context,Obrigat		-
					'',;							//VldUser										-	 
					STR0194,STR0194,STR0194,;	//Box Port.,Box Esp.,Box Ing.    			- "1=Masculino;2=Feminino;3=Ambos"
					'','','','','',; 				//PictVar,When,Ini BRW,GRP SXG,Folder		-
					'N','','','',' '}) 			//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra		-
	
	//-----------------------------
	// CRIAÇÃO DOS HELPS DOS CAMPOS      
	//-----------------------------				
	aAdd( aHelp,{ "TM8_SEXO"	, STR0195 } ) //"Informe o sexo, podendo ser: 1=Masculino;2=Feminino;3=Ambos"
        
Return   
   
//---------------------------------------------------------------------
/*/{Protheus.doc} B9Finish
Função que altera a ordem dos campos.

@author Guilherme Freudenburg
@since 11/08/2015
@return
/*/
//---------------------------------------------------------------------
Static Function B9Finish()
      
    //----------------------------------------------  
	//Altera a ordem dos campos 
	//-----------------------------------------------
	NGSX3ORDER( "TM8_SEXO"	, "TM8" , "TM8_NOMITE" )   
	NGSX3ORDER( "TM8_UNIDAD"	, "TM8" , "TM8_SEXO"	  )     
	NGSX3ORDER( "TM8_LIMMIN"	, "TM8" , "TM8_UNIDAD" )   
	NGSX3ORDER( "TM8_LIMMAX"	, "TM8" , "TM8_LIMMAX" )  
	
	//----------------------------------------------------------
	// Verifica a tabela TM8, caso já exista registros, preenche
	// o campo TM8_SEXO com o valor padrão 3=Ambos.
	//----------------------------------------------------------
	dbSelectArea("TM8")
	dbGotop() 
	While TM8->( !Eof() )
		If Empty(TM8->TM8_SEXO)
			RecLock("TM8",.f.) 
			TM8->TM8_SEXO := "3"
			TM8->( MsUnlock() )
		Endif
		TM8->( dbSkip() ) 
	End

Return .T.
