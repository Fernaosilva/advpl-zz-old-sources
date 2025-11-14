#INCLUDE "BIXDEFS.CH" 
#INCLUDE "BIXSITATENDENTE.CH" 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSitAtendente
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   27/03/2014
/*/
//-------------------------------------------------------------------
Function BIXSitAtendente( aParam )
	BIXSitAtendente():BIXSitAtendente( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSitAtendente
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   27/03/2014
/*/
//-------------------------------------------------------------------
Class BIXSitAtendente from BIXProcess 
	Method New() CONSTRUCTOR
	Method BIXSitAtendente() CONSTRUCTOR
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
Method New() class BIXSitAtendente
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSitAtendente
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   27/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXSitAtendente
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSitAtendente
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   27/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXSitAtendente 
    Local aFields   := {}  
    Local aIndexes 	:= {}  

	aAdd( aFields, {"HOM_SITATE"   	, "C", 32, 0, UK} )
	aAdd( aFields, {"HOM_CODIGO"    , "C", 10, 0} )
	aAdd( aFields, {"HOM_DESC"    	, "C", 15, 0} ) 
	
	aAdd( aIndexes, {"HOM_SITATE"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSitAtendente
Visualiza as informações pelo código e descrição da situação do atendente.
Situação do atendente é a classificação do atendente quanto a sua agenda.
Exemplo: Alocado, Ocioso, etc.

@param aParam	Parâmetros para execução do extrator, onde: 
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final 
				
@author  Valdiney V GOMES
@version P12 
@since   27/03/2014  
/*/
//-------------------------------------------------------------------
method BIXSitAtendente(aParam) class BIXSitAtendente
	Self:BIXProcess( aParam, Nil, "HOM" )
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
@since   27/03/2014  
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXSitAtendente
	Local aSituacao 	:= {} 
	Local nSituacao		:= 1 
	
	aAdd( aSituacao, {"01", STR0001 } ) //"Alocado"  
	aAdd( aSituacao, {"02", STR0002 } ) //"Ocioso"
	aAdd( aSituacao, {"03", STR0003 } ) //"Folga"

	For nSituacao := 1 To Len( aSituacao )
 		(cAlias)->( dbAppend() )

		(cAlias)->HOM_SITATE 	:= aSituacao[nSituacao][1]
		(cAlias)->HOM_CODIGO 	:= aSituacao[nSituacao][1]
		(cAlias)->HOM_DESC 		:= aSituacao[nSituacao][2]	
	Next nTipo 	
return
