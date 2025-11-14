#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTarefa
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Function BIXTarefa( aParam )
	BIXTarefa():BIXTarefa( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTarefa
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Class BIXTarefa from BIXProcess     
	Method New() CONSTRUCTOR
	Method BIXTarefa() CONSTRUCTOR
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
Method New() class BIXTarefa
Return Self 
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTarefa
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXTarefa
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTarefa
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXTarefa 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HO4_TAREFA"   	, "C", 32, 0, FK, "SX5"} )
	aAdd( aFields, {"HO4_CODIGO"    , "C", 10, 0} )
	aAdd( aFields, {"HO4_DESC"    	, "C", 55, 0} )
	
	aAdd( aIndexes, {"HO4_TAREFA"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTarefa
Visualiza as informações por tarefa. Tarefa é o conjunto de atividades 
realizadas durante uma operação, como Chegada, Saída, etc.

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
method BIXTarefa(aParam) class BIXTarefa
	Self:BIXProcess( aParam, Nil, "HO4" )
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXTarefa
	Local cTable := "L2"
	
	SX5->( DBSetOrder(1) )
	
	If ( SX5->( DBSeek( xFilial( "SX5" ) + cTable ) ) )
		While ( SX5->( !EoF() ) .And. SX5->X5_FILIAL == xFilial( "SX5" ) .And. SX5->X5_TABELA == cTable )
			(cAlias)->( dbAppend() )
			
			(cAlias)->X5_CHAVE		:= SX5->X5_CHAVE
			(cAlias)->HO4_CODIGO	:= SX5->X5_CHAVE
			(cAlias)->HO4_DESC		:= X5Descri()

			SX5->( dbSkip() )
		EndDo
	EndIf
return