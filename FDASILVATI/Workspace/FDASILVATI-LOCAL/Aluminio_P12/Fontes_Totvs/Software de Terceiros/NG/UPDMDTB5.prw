#Include "Protheus.ch"
#Include "updmdtch2.ch" 
#define UPDVERSAO 1 
       
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTB5
Criação do campo  TNF_LOCDV - Armazem Devolução

@author Guilherme Freudenburg
@since 29/05/2015
@return 
/*/
//---------------------------------------------------------------------
User Function UPDMDTB5()

	Local cModulo := "MDT"
	Local bPrepar := {|| fUpdIniB5() }
	Local nVersao := UPDVERSAO
	Local bFinish := {|| B5Finish()}

	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)

Return 

//---------------------------------------------------------------------
/*/{Protheus.doc} fUpdIniB5
Funcao que carrega variaveis para alteracao do dicionario.

@author Guilherme Freudenburg
@since 06/05/2015
@return
/*/
//---------------------------------------------------------------------
Static Function fUpdIniB5()
	
	//Variáveis utilizadas
	aSX2	:=	{}
	aSX3	:=	{}
  
	//-------------------------       
	// PREPARANDO SX2 - TABELA      
	//-------------------------
  	aAdd(aSX2,{"TNF",Nil,Nil,Nil,Nil,Nil,Nil})//"EPI Entregues Funcionários"

	//---------------------           
	// CRIAÇÃO SX3 - CAMPOS
	//---------------------
	aAdd(aSX3, {'TNF',nil,'TNF_LOCDV','C',2,0,; 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0187,STR0187,STR0187,; 		//Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0188,STR0188,STR0188,;		//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;								//Picture
					'If(!Empty(M->TNF_LOCDV),ExistCpo("NNR"),.T.)',;	//Valid
					X3_EMUSO_USADO,;					//Usado
					'',;								//Relacao  
					'',0,X3_USADO_RESERV,'','',;	//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R','',;				//Propri,Browse,Visual,Context,Obrigat
					'',;								//VldUser
					'','','',;							//Box Port.,Box Esp.,Box Ing.
					'','MDTTNFWHEN()','','024','',; 	//PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' '}) 				//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//-----------------------------
	// CRIAÇÃO DOS HELPS DOS CAMPOS     
	//-----------------------------				
	aAdd( aHelp,{ "TNF_LOCDV"	, STR0189 } ) //"Determina a qual armazem o EPI será devolvido."

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} B5Finish
Função que altera a ordem dos campos.

@author Guilherme Freudenburg
@since 06/05/2015
@return
/*/
//---------------------------------------------------------------------
Static Function B5Finish()

NGSX3ORDER("TNF_LOCDV","TNF","TNF_DTDEVO")    

Return .T.