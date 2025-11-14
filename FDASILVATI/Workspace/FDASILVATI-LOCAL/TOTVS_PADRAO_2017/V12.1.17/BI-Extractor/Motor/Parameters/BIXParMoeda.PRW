#INCLUDE "BIXDEFS.CH"          
#INCLUDE "BIXPARAMETER.CH" 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGetMxF
MoeFato
Lista de moedas configuradas para uma fato. 

@param cFact		Fato que será analisada.  
@return aMoeda		Lista de moedas configuradas a fato. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
function BIXGetMxF( cFact )
	Local aMoeda	:= {}
	Local cMoeda 	:= ""
	Local nMoeda	:= 0
	
	Default cFact	:= ""
	
	cMoeda := BIXParInfo( PARM_MOEDA, "C", "", cFact ) 
	
	//-------------------------------------------------------------------
	// Recupera as moedas configuradas para a fato.  
	//-------------------------------------------------------------------
	aMoeda := aBIToken( cMoeda, ";", .F. )

	If ( Len( aMoeda ) == 0 )
		//-------------------------------------------------------------------
		// Define a moeda padrão.  
		//-------------------------------------------------------------------
		aAdd( aMoeda, "1" ) 
	EndIf 	

	//-------------------------------------------------------------------
	// Retorna o código da moeda no ERP e o código consolidado. 
	//------------------------------------------------------------------- 
	For nMoeda := 1 To Len( aMoeda )  
	  	aMoeda[ nMoeda ] := { aMoeda[nMoeda], BIXCMValue( aMoeda[nMoeda] ) }
  	Next nMoeda   	
Return aMoeda

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGrvCMoeda
Funcao Responsavel por Gravar o De / Para dos Codigos de Moeda
Se a Opcao de Chave Consolidada de Moeda For Habilitada

@protected
@author  Márcia Junko
@version P12 
@since   03/07/2015
@param aCMoeda, Vetor com as Informacoes de De / Para da Moeda
@param lCMoeda, Define se a Opcao de Chave Consolidada Esta Habilitada
@return Variavel Logica Informando se a Operacao foi realizada com Sucesso.
/*/
//-------------------------------------------------------------------
Function BIXGrvCMoeda( aCMoeda, lCMoeda )
	Local lRet        := .T.
	Local lFound      := .F.
	Local nInd        := 0
	Local nCount      := 0
	Local aArea       := GetArea()
	Local aMoeda      := BIXLoadMoeda()
	Local cHH1Alias   := GetNextAlias()
	
	If BIXBELinkFSD() > 0
		BIXBECheck( "HH1" )
		dbUseArea(.T., __cRdd, "HH1" , cHH1Alias , .T., .F.)
		( cHH1Alias )->( dbSetIndex( "HH11" ) )
		
		dbSelectArea( cHH1Alias )
		( cHH1Alias )->( dbSetOrder( 1 ) )
		
		If !lCMoeda
			For nInd := 1 To Len( aCMoeda )
				For nCount := 1 To Len( aMoeda )
					If ( cHH1Alias )->( dbSeek( xFilial( 'HH1' ) + cValToChar( aMoeda[ nCount ][ 01 ] ) ) )
						RecLock( ( cHH1Alias ), .F. )
						( cHH1Alias )->( dbDelete() )
						( cHH1Alias )->( MsUnLock() )
					EndIf
				Next nCount
			Next nInd
		EndIf
		
		For nInd := 1 To Len( aCMoeda )
			For nCount := 1 To Len( aMoeda )
				lFound := !( cHH1Alias )->( dbSeek( xFilial( 'HH1' ) + cValToChar( aMoeda[ nCount ][ 01 ] ) ) )
				
				If lCMoeda
					RecLock( cHH1Alias, lFound )
					( cHH1Alias )->HH1_FILIAL := xFilial( 'HH1' )
					( cHH1Alias )->HH1_CODERP := cValToChar( aMoeda[ nCount ][ 01 ] )
					( cHH1Alias )->HH1_MOEDES := aMoeda[ nCount ][ 02 ]
					( cHH1Alias )->HH1_CODCON := IIf( Empty( aCMoeda[ nInd  ][ nCount ] ), cValToChar( aMoeda[ nCount ][ 01 ] ) , aCMoeda[ nInd  ][ nCount ] )
					( cHH1Alias )->( MsUnLock() )
				EndIf
				
			Next nCount
		Next nInd
		
		IIf( Select( cHH1Alias ) > 0, ( cHH1Alias )->( dbCloseArea() ), Nil )
		BIXBEUnlinkFSD()
	EndIf
	
	RestArea( aArea )
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCMValue
Funcao Responsavel por Realizar o Mapeamento e Identificacao da Utilizacao 
da Chave Consolidada de Moeda e Retornar o Codigo do De/Para Correspondente a 
Moeda Informada.
         
@param cMoeda	Código da moeda a ser consolidada. 
@param nOpcx	Tipo de retorno esperado, sendo 1 = código e 2 = descrição. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXCMValue( cMoeda, nOpcx )
	Local aArea       		:= GetArea() 
	Local aMoeda			:= BIXLoadMoeda()
	Local cAlias   			:= GetNextAlias()  
	Local cConsolidated    	:= ''
	Local lConsolidate    	:= LoadCMoeda()
  
	Default nOpcx     := 1

 	If !( lConsolidate )  
 		If ( nOpcx == 1 )  
 			//-------------------------------------------------------------------
			// Retorna o código da moeda do ERP. 
			//------------------------------------------------------------------- 
 			cConsolidated := cMoeda
 		Else  
 			//-------------------------------------------------------------------
			// Retorna a descrição da moeda do ERP. 
			//-------------------------------------------------------------------                                                   
 		    nMoeda := Ascan( aMoeda,{ | x | cBIStr( x[ 01 ] ) == cMoeda } )
 			If ! ( nMoeda == 0 ) 
 				cConsolidated := aMoeda[ nMoeda ][ 2 ] 
 			EndIf
 		EndIf  	
 	Else 
 		If ! ( BIXBELinkFSD() == 0 )  
 			BIXBECheck( 'HH1' )
	    	DBUseArea(.T., 'TOPCONN', 'HH1' , cAlias , .T., .F.) 
	    	( cAlias )->( dbSetIndex( 'HH11' ) )
		    ( cAlias )->( dbSetOrder( 1 ) )	    
	
	    	If ( cAlias )->( dbSeek( xFilial( 'HH1' ) + cMoeda ) )  
				If ( nOpcx == 1 ) 
					//-------------------------------------------------------------------
					// Retorna o código da moeda do consolidador. 
					//-------------------------------------------------------------------  
		 			cConsolidated := ( cAlias )->HH1_CODCON
		 		Else  
		 			//-------------------------------------------------------------------
					// Retorna a descrição da moeda do consolidador. 
					//-------------------------------------------------------------------                                                    
					cConsolidated := ( cAlias )->HH1_MOEDES
		 		EndIf
	    	EndIf 

		   ( cAlias )->( dbCloseArea() )   			
		    BIXBEUnlinkFSD()  
	    EndIf	 
 	EndIf 
 	
  	RestArea( aArea )
Return cConsolidated
