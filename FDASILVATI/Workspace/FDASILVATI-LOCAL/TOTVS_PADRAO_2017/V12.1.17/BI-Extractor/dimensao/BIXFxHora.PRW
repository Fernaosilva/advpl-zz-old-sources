#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXFXHORA.CH"
   
Static aFxHora := Nil    
           
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFxHora
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   10/04/2014
/*/
//-------------------------------------------------------------------
Function BIXFxHora( aParam )
	BIXFxHora():BIXFxHora( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFxHora
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   10/04/2014
/*/
//-------------------------------------------------------------------
Class BIXFxHora from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXFxHora() CONSTRUCTOR
	Method BIXAdvPL() 
	Method BIXNoSXTable()        
 	Method BIXNoSX()   
EndClass
     
//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Construtor padrão.  

@author  Valdiney V GOMES
@since   07/03/2014
/*/
//-------------------------------------------------------------------  
Method New() class BIXFxHora
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFxHora
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   10/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXFxHora
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFxHora
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   10/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXFxHora 
    Local aFields   := {}  
    Local aIndexes := {}  

	aAdd( aFields, {"HS8_FXHORA"   , "C", 32, 0, UK} )
	aAdd( aFields, {"HS8_CODIGO"   , "C", 10, 0} )
	aAdd( aFields, {"HS8_DESC"     , "C", 40, 0} )

	aAdd( aIndexes, {"HS8_FXHORA"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFxHora
Visualiza as informações classificadas por faixa de horas para identificação 
de picos de venda.

@param aParam	Parâmetros para execução do extrator, onde: 
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final 
				
@author  Valdiney V GOMES
@version P12 
@since   10/04/2014  
/*/
//-------------------------------------------------------------------
method BIXFxHora(aParam) class BIXFxHora
	Self:BIXProcess( aParam, Nil, "HS8" )
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias	 Alias temporário. 
@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 
@param aStruct	 Estrutura da tabela origem.    

@author  Valdiney V GOMES
@version P12 
@since   10/04/2014  
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXFxHora
	Local aInterval := SetBIXFxHora()
	Local nInterval	:= 1     

	For nInterval := 1 To Len( aInterval )   
		(cAlias)->( dbAppend() ) 

		(cAlias)->HS8_FXHORA	:= cBIStr( nInterval )
		(cAlias)->HS8_CODIGO	:= cBIStr( nInterval )
		(cAlias)->HS8_DESC	    := I18n( STR0001, { aInterval[nInterval][1], aInterval[nInterval][2] } )//"Entre #1 e #2"	  	 
	Next nInterval
return
       
//-------------------------------------------------------------------
/*/{Protheus.doc} SetBIXFxHora
Método responsável pela extração dos dados. 

@author  Valdiney V GOMES
@version P12 
@since   10/04/2014  
/*/
//-------------------------------------------------------------------
Static Function SetBIXFxHora()   
	Local aInterval			:= {}  
	Local nMinute	 			:= 0 
	Local nInitialHour    	:= 0
	Local nInitialMinute   	:= 0
	Local nFinalHour      	:= 0
	Local nFinalMinute    	:= 0  
	Local nInterval	   		:= BIXParInfo( PARM_FXHORA, "N", 5 )  
	Local cInitialTime   	:= ""
	Local cFinalTime      	:= "" 
	Local cMidnight			:= ""

	For nMinute := 0 To 1440 Step nInterval    
		//-------------------------------------------------------------------
		// Calcula a hora incial do intevalo. 
		//------------------------------------------------------------------- 
		nInitialHour 	:= Int( ( nMinute / 60 ) )
		nInitialMinute	:= Abs( ( ( nMinute / 60 ) - nInitialHour ) * 60 )
		cInitialTime	:= StrZero( nInitialHour, 2) + ":" + StrZero( nInitialMinute, 2 ) 

		//-------------------------------------------------------------------
		// Calcula a hora final do intervalo. 
		//------------------------------------------------------------------- 
		nFinalHour 		:= Int( ( nMinute + nInterval ) / 60 )
		nFinalMinute	:= Abs( ( ( ( nMinute / 60 ) - nFinalHour ) * 60 ) + nInterval )
		cFinalTime		:= StrZero( nFinalHour, 2) + ":" + StrZero( nFinalMinute, 2 ) 		
 		  
  		//-------------------------------------------------------------------
		// Lista os intervalos. 
		//-------------------------------------------------------------------  
		If ! ( nInitialHour == 24 )    
			cMidnight := If( cFinalTime > "23:59", "00:00", cFinalTime )
		    cMidnight := If( nInterval == 1440, "23:59", "00:00" )
	   		aAdd( aInterval, { cInitialTime, If( cFinalTime > "23:59", cMidnight, cFinalTime ) } ) 
		EndIf 	   	 
	Next nMinute
Return aInterval

//-------------------------------------------------------------------
/*/{Protheus.doc} GetBIXFxHora
Método responsável pela extração dos dados. 

@param cTime	 Hora que será classificada dentro de uma faixa. 

@author  Valdiney V GOMES
@version P12 
@since   10/04/2014  
/*/
//-------------------------------------------------------------------
Function GetBIXFxHora( cTime )   		       
    Local nInterval := 1
    Local cRange 	:= ""
    
    If ( aFxHora == Nil )
    	aFxHora := SetBIXFxHora()  
    EndIf 
     
    For nInterval := 1 To Len( aFxHora )    
    	If ( cTime >= aFxHora[nInterval][1] .And. cTime <= aFxHora[nInterval][2] )
    	  	cRange := cBIStr( nInterval )
    	  	Exit
    	EndIf    
    Next nInterval
Return cRange