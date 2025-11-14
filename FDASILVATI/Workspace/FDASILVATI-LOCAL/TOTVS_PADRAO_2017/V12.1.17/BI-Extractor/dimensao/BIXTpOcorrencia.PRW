#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpOcorrencia
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Function BIXTpOcorrencia( aParam )
	BIXTpOcorrencia():BIXTpOcorrencia( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpOcorrencia
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Class BIXTpOcorrencia from BIXProcess     
	Method New() CONSTRUCTOR
	Method BIXTpOcorrencia() CONSTRUCTOR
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
Method New() class BIXTpOcorrencia
Return Self  
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpOcorrencia
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXTpOcorrencia
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpOcorrencia
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXTpOcorrencia 
    Local aFields   := {}  
    Local aIndexes := {}  
	
	aAdd( aFields, {"HO8_TIPOCO"   	, "C", 32, 0, UK} )
	aAdd( aFields, {"HO8_CODIGO"   	, "C", 10, 0} )
	aAdd( aFields, {"HO8_DESC"   	, "C", 30, 0} ) 
	
	aAdd( aIndexes, {"HO8_TIPOCO"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpOcorrencia
Visualiza as informações pela ocorrência. Ocorrências são os fatos 
ocorridos durante uma viagem. As ocorrências representadas por esta 
dimensão serão apenas ocorrências que geraram pendências ou indenização 
durante a viagem.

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
method BIXTpOcorrencia(aParam) class BIXTpOcorrencia
	Self:BIXProcess( aParam, Nil, "HO8" )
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXTpOcorrencia
	Local aTipo := TMSValField( "TIPOCO", .F., .F., .F., .T., .F., .T. )
	Local nTipo	:= 1				    
	
	For nTipo := 1 To Len( aTipo )
 		(cAlias)->( dbAppend() )

		(cAlias)->HO8_TIPOCO 	:= aTipo[nTipo][1]
		(cAlias)->HO8_CODIGO 	:= aTipo[nTipo][1]
		(cAlias)->HO8_DESC	 	:= aTipo[nTipo][2]	
	Next nTipo 		
return