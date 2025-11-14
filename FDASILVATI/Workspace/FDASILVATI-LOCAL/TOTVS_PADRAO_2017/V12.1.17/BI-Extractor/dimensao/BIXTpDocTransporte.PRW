#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpDocTransporte
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Function BIXTpDocTransporte( aParam )
	BIXTpDocTransporte():BIXTpDocTransporte( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpDocTransporte
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Class BIXTpDocTransporte from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXTpDocTransporte() CONSTRUCTOR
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
Method New() class BIXTpDocTransporte
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpDocTransporte
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXTpDocTransporte
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpDocTransporte
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXTpDocTransporte 
    Local aFields   := {}  
    Local aIndexes := {}  

	aAdd( aFields, {"HO2_TIPDOC"   , "C", 32, 0, UK} )
	aAdd( aFields, {"HO2_CODIGO"   , "C", 10, 0} )
	aAdd( aFields, {"HO2_DESC"	   , "C", 30, 0} )
	
	aAdd( aIndexes, {"HO2_TIPDOC"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpDocTransporte
Visualiza as informações pelo tipo do documento de transporte. O tipo de 
documento de transporte caracteriza os faturamentos extras a partir do 
tipo do documento que o gerou: Reentrega e/ou devolução.

@param aParam	Parâmetros para execução do extrator, onde: 
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final 
				
@author  Valdiney V GOMES
@version P12 
@since   06/03/2014  
/*/
//-------------------------------------------------------------------
method BIXTpDocTransporte(aParam) class BIXTpDocTransporte
	Self:BIXProcess( aParam, Nil, "HO2" )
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
@since   06/03/2014  
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXTpDocTransporte
	Local aTipo := TMSValField( "DOCTMS", .F., .F., .F., .T., .F., .T. )
	Local nTipo	:= 1				    
	
	For nTipo := 1 To Len( aTipo )
 		(cAlias)->( dbAppend() )

		(cAlias)->HO2_TIPDOC := aTipo[nTipo][1]
		(cAlias)->HO2_CODIGO := aTipo[nTipo][1]
		(cAlias)->HO2_DESC	 := aTipo[nTipo][2]	
	Next nTipo 		
return