#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAtividade
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Function BIXAtividade( aParam )
	BIXAtividade():BIXAtividade( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAtividade
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Class BIXAtividade from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXAtividade() CONSTRUCTOR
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
Method New() class BIXAtividade
Return Self 
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAtividade
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXAtividade
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAtividade
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXAtividade 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HO5_ATIVID"   	, "C", 32, 0, FK, "SX5"} )
	aAdd( aFields, {"HO5_CODIGO"    , "C", 10, 0} )
	aAdd( aFields, {"HO5_DESC"    	, "C", 55, 0} )
	
	aAdd( aIndexes, {"HO5_ATIVID"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAtividade
Visualiza as Informações por atividade. Atividade é a ação executada 
por um recurso humano ou físico dentro do armazém ou da transportadora, 
como Refeição, Descanso, etc.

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
method BIXAtividade(aParam) class BIXAtividade
	Self:BIXProcess( aParam, Nil, "HO5" )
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXAtividade
	Local cTable := "L3"
	
	SX5->( DBSetOrder(1) )
	
	If ( SX5->( DBSeek( xFilial( "SX5" ) + cTable ) ) )
		While ( SX5->( !EoF() ) .And. SX5->X5_FILIAL == xFilial( "SX5" ) .And. SX5->X5_TABELA == cTable )
			(cAlias)->( dbAppend() )
			
			(cAlias)->X5_CHAVE		:= SX5->X5_CHAVE
			(cAlias)->HO5_CODIGO	:= SX5->X5_CHAVE
			(cAlias)->HO5_DESC 		:= X5Descri()

			SX5->( dbSkip() )
		EndDo
	EndIf
return
