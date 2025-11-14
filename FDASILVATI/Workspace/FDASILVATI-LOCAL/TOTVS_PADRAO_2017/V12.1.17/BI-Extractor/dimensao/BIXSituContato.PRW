#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXSITUCONTATO.CH"  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSituContato
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   27/03/2014
/*/
//-------------------------------------------------------------------
Function BIXSituContato( aParam )
	BIXSituContato():BIXSituContato( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSituContato
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   27/03/2014
/*/
//-------------------------------------------------------------------
Class BIXSituContato from BIXProcess 
	Method New() CONSTRUCTOR
	Method BIXSituContato() CONSTRUCTOR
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
Method New() class BIXSituContato
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSituContato
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   27/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXSituContato
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSituContato
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   27/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXSituContato 
    Local aFields   := {}  
    Local aIndexes 	:= {}  

	aAdd( aFields, {"HOL_SITCON"   	, "C", 32, 0, UK} )
	aAdd( aFields, {"HOL_CODIGO"    , "C", 10, 0} )
	aAdd( aFields, {"HOL_DESC"    	, "C", 24, 0} ) 
	
	aAdd( aIndexes, {"HOL_SITCON"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSituContato
Visualiza as informações pelo código e descrição da situação do contrato. 
Situação do contrato é a classificação da atividade do contrato. 
Exemplo: Vigente, Paralisado, Revisado, etc.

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
method BIXSituContato(aParam) class BIXSituContato
	Self:BIXProcess( aParam, Nil, "HOL" )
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXSituContato
	Local aSituacao 	:= {} 
	Local nSituacao		:= 1	 
	
	aAdd( aSituacao, { "01", STR0001 } ) //"Cancelado"
	aAdd( aSituacao, { "02", STR0002 } ) //"Elaboração"
	aAdd( aSituacao, { "03", STR0003 } ) //"Emitido"
	aAdd( aSituacao, { "04", STR0004 } ) //"Aprovação"
	aAdd( aSituacao, { "05", STR0005 } ) //"Vigente"
	aAdd( aSituacao, { "06", STR0006 } ) //"Paralisado"
	aAdd( aSituacao, { "07", STR0007 } ) //"Solicitada Finalização"
	aAdd( aSituacao, { "08", STR0008 } ) //"Finalizado"
	aAdd( aSituacao, { "09", STR0009 } ) //"Revisão"
	aAdd( aSituacao, { "10", STR0010 } ) //"Revisado"
	
	For nSituacao := 1 To Len( aSituacao )
 		(cAlias)->( dbAppend() )

		(cAlias)->HOL_SITCON 	:= aSituacao[nSituacao][1]
		(cAlias)->HOL_CODIGO 	:= aSituacao[nSituacao][1]
		(cAlias)->HOL_DESC 		:= aSituacao[nSituacao][2]	
	Next nTipo 	
return
