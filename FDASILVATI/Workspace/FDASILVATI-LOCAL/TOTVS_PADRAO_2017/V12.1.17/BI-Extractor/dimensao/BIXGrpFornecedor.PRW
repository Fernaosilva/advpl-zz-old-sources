#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGrpFornecedor
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   11/08/2010
/*/
//-------------------------------------------------------------------
Function BIXGrpFornecedor( aParameter )
	BIXGrpFornecedor():BIXGrpFornecedor( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGrpFornecedor
As informações são visualizadas por Grupo de Fornecedores que é um 
agrupamento dos mesmos com características comuns.

@author  BI TEAM
@version P12 
@since   11/08/2010
/*/
//-------------------------------------------------------------------
Class BIXGrpFornecedor from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXGrpFornecedor() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   21/11/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXGrpFornecedor
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   21/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXGrpFornecedor
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   21/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXGrpFornecedor 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HGE_GRPFOR" , "C", 32, 0, FK, "SX5"} )
	aAdd( aFields, {"HGE_CODIGO" , "C", 11, 0} )
	aAdd( aFields, {"HGE_DESC"   , "C", 40, 0} ) 
	
	aAdd( aIndexes, {"HGE_GRPFOR"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGrpFornecedor
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   21/11/2016
/*/
//-------------------------------------------------------------------
Method BIXGrpFornecedor( aParameter ) class BIXGrpFornecedor
	::BIXProcess( aParameter,, "HGE" )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias, caracter, Alias temporário. 
@param cDataDe, caracter,Data inicial de extração. 
@param cDataAte, caracter,Data final de extração. 
@param aStruct, array, Estrutura da tabela origem.  

@author  BI TEAM
@version P12 
@since   11/08/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL( cAlias, cDataDe, cDataAte, aStruct ) class BIXGrpFornecedor
	SX5->( DBSetOrder(1) )
	
	If ( SX5->( DBSeek(xFilial("SX5") + "Y7" ) ) )	
		While ( ! SX5->( EoF() ) .AND. SX5->X5_TABELA == "Y7" )
			(cAlias)->( DBAppend() )
			
			(cAlias)->X5_CHAVE	 	:= SX5->X5_CHAVE
			(cAlias)->HGE_CODIGO	:= SX5->X5_CHAVE
			(cAlias)->HGE_DESC		:= X5Descri()
			
			SX5->( DBSkip() )
		EndDo
	EndIf	
Return