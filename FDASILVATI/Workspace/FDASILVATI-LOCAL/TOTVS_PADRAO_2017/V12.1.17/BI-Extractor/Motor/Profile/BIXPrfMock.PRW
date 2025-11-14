#INCLUDE "PROTHEUS.CH"
#INCLUDE "BIXPROFILE.CH" 
#INCLUDE "FWBROWSE.CH"
#INCLUDE "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrfMock
Executa a extração para o perfil selecionado.

@param dataDe, data, string no formato yyyymmdd
@param dataAte, data, string no formato yyyymmdd
@param aEmpFil, array, Lista de empresas e filiais

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXPrfMock( dDateFrom, dDateTo, aEmpFil )
	Local aParameter	:= {} 
	Local aAttribute 	:= {}
	Local cTaskID		:= ""
	Local nEmpFil		:= 0
	Local lOk			:= .F. 
	
	Default dDateFrom 	:= Date()
	Default dDateTo 	:= Date()
	Default aEmpFil		:= {}
		
	lOk := ( ! Empty( dDateFrom ) .And. ! Empty( dDateTo ) .And. ! aScan( aEmpFil, {|x| x[1] == .T. } ) == 0 )
		
	If ( lOk )
		//-------------------------------------------------------------------
		// Informa os parâmetros para extração. 
		//-------------------------------------------------------------------	
		cTaskID := "DUMMY" + DToS( Date() ) + Substr( Time(), 1, 5 )  

		//-------------------------------------------------------------------
		// Define os atributos da tarefa. 
		//-------------------------------------------------------------------	
		aAdd( aAttribute, DToS( dDateFrom ) )
		aAdd( aAttribute, DToS( dDateTo ) )
		aAdd( aAttribute, "" )
		aAdd( aAttribute, HRC->HRC_ID )

		//-------------------------------------------------------------------
		// Recupera os parâmetros para execução.
		//-------------------------------------------------------------------
		aParameter := BIXVerParam( aAttribute )

		//-------------------------------------------------------------------
		// Executa a extração em JOB.
		//-------------------------------------------------------------------
		For nEmpFil := 1 to Len( aEmpFil )
			If ( aEmpFil[nEmpFil][1] == .T. )
				StartJob( "BIXJobExtractor", GetEnvServer(), .F., aEmpFil[nEmpFil][2], aEmpFil[nEmpFil][3], aParameter, cTaskID )
			EndIf
		Next nEmpFil

		/*
		//-------------------------------------------------------------------
		// Verifica se inicia processo do Agent TSA.
		//-------------------------------------------------------------------
		If ( BIXAgntVal( 'HYM_ACTIV', 'L', 'F' ) )
			StartJob( "BIXCtlAgent", GetEnvServer(), .F., cEmpAnt, cFilAnt )
		EndIf
		*/

		//-------------------------------------------------------------------
		// Verifica se o usuário deseja ou não acompanhar a extração em tempo real.
		//-------------------------------------------------------------------
		If ( MsgYesNo( STR0058, STR0045 ) ) // "Deseja acompanhar a extração em tempo real ?"###"Atenção"
			BIXLog()
		EndIf
	Else
		MsgAlert( STR0068 ) //"É necessário informar o período, empresa e filial para extração!"
	EndIf 
Return lOk

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrfViewMock
Monta um formulário para receber a DATA DE e DATA ATÉ.

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXPrfViewMock()
	Local oDialog		:= Nil 
	Local oDateFrom		:= Nil 
	Local oDateTo		:= Nil 
	Local oTop			:= Nil
	Local oBotton		:= Nil 
	Local aEmpFil		:= {}
	Local oLayer		:= FWLayer():New()
	Local dDateFrom		:= CToD( "" )	
	Local dDateTo		:= CToD( "" )		
	Local lMark			:= .F. 
	Local bDblClick		:= { || aEmpFil[oBrowse:nAt][1] := ! aEmpFil[oBrowse:nAt][1] } 
	Local bData			:= { || If( aEmpFil[oBrowse:nAt][1],'LBOK','LBNO') }
	Local bHeaderClick	:= { || BIXMarkAll( aEmpFil, 2 ), oBrowse:Refresh() } 

 	SM0->( DBGoTop() )

	//-------------------------------------------------------------------
	// Lista todas as empresas e filiais.
	//-------------------------------------------------------------------      
    While SM0->( ! Eof() )
    	lMark := Alltrim( SM0->M0_CODIGO ) == Alltrim( cEmpAnt ) .AND. Alltrim( SM0->M0_CODFIL ) == Alltrim( cFilAnt ) 
    	aAdd( aEmpFil, { lMark, SM0->M0_CODIGO, SM0->M0_CODFIL, SM0->M0_FILIAL } )

     	SM0->(DbSkip())
    EndDo

	//-------------------------------------------------------------------
	// Monta o formulário.
	//-------------------------------------------------------------------                    
	DEFINE DIALOG oDialog TITLE STR0018 FROM 050, 150 TO 500,700 PIXEL //"Perfil de Extração"  
		//-------------------------------------------------------------------
		// Monta as sessões da tela. 
		//-------------------------------------------------------------------  
		oLayer:Init( oDialog )
		oLayer:addLine( "TOP"	, 30, .F.)
		oLayer:addLine( "BOTTOM", 70, .F.)
		oLayer:addCollumn( "TOP_ALL"	,100, .T. , "TOP")
		oLayer:addCollumn( "BOTTOM_ALL"	,100, .T. , "BOTTOM")
		oLayer:addWindow( "TOP_ALL"		, "TOP_WINDOW", STR0067, 100, .F., .T.,, "TOP") //Período
		oLayer:addWindow( "BOTTOM_ALL"	, "BOTTOM_WINDOW", STR0060, 95, .F., .T.,, "BOTTOM") //"Empresa e Filial"
		
		oTop 	:= oLayer:getWinPanel( "TOP_ALL", "TOP_WINDOW", "TOP" ) 
		oBottom := oLayer:getWinPanel( "BOTTOM_ALL", "BOTTOM_WINDOW", "BOTTOM" ) 

		//-------------------------------------------------------------------
		// Monta a lista de empresas e filiais. 
		//-------------------------------------------------------------------  	
		DEFINE FWBROWSE oBrowse DATA ARRAY ARRAY aEmpFil NO REPORT NO LOCATE NO CONFIG OF oBottom 
			//-------------------------------------------------------------------
			// Campo De.
			//-------------------------------------------------------------------
			@ 02,05 SAY STR0048 OF oTop PIXEL //"De"
			@ 10,05 MSGET oDateFrom VAR dDateFrom SIZE 125,10 OF oTop PIXEL PICTURE "@E 99/99/9999"
			
			//-------------------------------------------------------------------
			// Campo Até.
			//-------------------------------------------------------------------
			@ 02,140 SAY STR0049 OF oTop PIXEL //"Até"
			@ 10,140 MSGET oDateTo VAR dDateTo SIZE 125,10 OF oTop PIXEL PICTURE "@E 99/99/9999"
				
	    	//------------------------------------------------------------------- 
	        // Adiciona as colunas do Browse 
			//------------------------------------------------------------------- 
			ADD MARKCOLUMN oColumn DATA bData DOUBLECLICK bDblClick HEADERCLICK bHeaderClick OF oBrowse
	      	ADD COLUMN oColumn DATA {|| aEmpFil[oBrowse:nAt, 2] } TITLE STR0061 SIZE 02 OF oBrowse // "Empresa" 
	      	ADD COLUMN oColumn DATA {|| aEmpFil[oBrowse:nAt, 3] } TITLE STR0062 SIZE 12 OF oBrowse // "Filial" 
	      	ADD COLUMN oColumn DATA {|| aEmpFil[oBrowse:nAt, 4] } TITLE STR0063 SIZE 20 OF oBrowse // "Descrição" 
	      	
      	//------------------------------------------------------------------- 
      	// Ativa do Browse 
      	//------------------------------------------------------------------- 
      	ACTIVATE FWBROWSE oBrowse
	ACTIVATE DIALOG oDialog CENTERED ON INIT EnchoiceBar( oDialog, { || If( BIXPrfMock( dDateFrom, dDateTo, aEmpFil ), oDialog:End(), ) }, { || oDialog:End() }, .F., {},,,.F.,.F.,.F.,.T., .F. )	
Return Nil