#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpAtividade
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//-------------------------------------------------------------------
Function BIXTpAtividade( aParam )
	BIXTpAtividade():BIXTpAtividade( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpAtividade
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//-------------------------------------------------------------------
Class BIXTpAtividade from BIXProcess    
	Method New() CONSTRUCTOR
	Method BIXTpAtividade() CONSTRUCTOR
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
Method New() class BIXTpAtividade
Return Self  
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpAtividade
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXTpAtividade
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpAtividade
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXTpAtividade 
    Local aFields   := {}  
    Local aIndexes 	:= {}        
	
	aAdd( aFields, {"HSL_TIPATV"   	, "C", 32, 0, UK} )
	aAdd( aFields, {"HSL_CODIGO"   	, "C", 10, 0} )
	aAdd( aFields, {"HSL_DESC"   	, "C", 12, 0} )
	
	aAdd( aIndexes, {"HSL_TIPATV"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpAtividade
Visualiza as informações pelo tipo da atividade. As atividades são tarefas, 
compromissos ou e-mails gerados pelos usuários para execução de alguma 
ação que deve ser realizada para completar um trabalho.

@param aParam	Parâmetros para execução do extrator, onde: 
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final 
				
@author  Valdiney V GOMES
@version P12 
@since   23/04/2014  
/*/
//-------------------------------------------------------------------
method BIXTpAtividade(aParam) class BIXTpAtividade
	Self:BIXProcess( aParam, Nil, "HSL" )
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
@since   23/04/2014  
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXTpAtividade
	Local aTipo  	:= {} 
	Local nTipo   := 1	       

	SX3->( DBSetOrder( 2 ) )        
	
	If ( SX3->( DBSeek( "AOF_TIPO" ) ) )  
		aTipo  := aBIToken( X3CBox(), ";" )
	EndIf

	For nTipo  := 1 To Len( aTipo  )
		(cAlias)->( dbAppend() ) 
		
		(cAlias)->HSL_TIPATV 	:= aBIToken( aTipo[nTipo], "=", .F. )[1]
		(cAlias)->HSL_CODIGO 	:= aBIToken( aTipo[nTipo], "=", .F. )[1]
		(cAlias)->HSL_DESC 		:= aBIToken( aTipo[nTipo], "=", .F. )[2]
	Next		
return