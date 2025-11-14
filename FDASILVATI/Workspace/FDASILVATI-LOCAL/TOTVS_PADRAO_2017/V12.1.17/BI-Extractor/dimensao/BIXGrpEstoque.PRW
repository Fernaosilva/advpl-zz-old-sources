#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGrpEstoque
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   30/07/2010
/*/
//-------------------------------------------------------------------
Function BIXGrpEstoque( aParameter )
	BIXGrpEstoque():BIXGrpEstoque( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGrpEstoque
As informações são visualizadas por código ou descrição do Grupo de 
Estoque que é um agrupamento de itens com características homogêneas, 
definidos segundo critérios contábeis.

@author  BI TEAM
@version P12 
@since   30/07/2010
/*/
//-------------------------------------------------------------------
Class BIXGrpEstoque from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXGrpEstoque() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   04/11/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXGrpEstoque
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   04/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXGrpEstoque
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   04/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXGrpEstoque 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HG3_GRPEST" , "C", 32, 0, FK, "SBM"} )
	aAdd( aFields, {"HG3_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HG3_DESC"   , "C", 30, 0} ) 
	
	aAdd( aIndexes, {"HG3_GRPEST"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGrpEstoque
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   30/07/2010
/*/
//-------------------------------------------------------------------
Method BIXGrpEstoque( aParameter ) class BIXGrpEstoque
	::BIXProcess( aParameter,, "HG3" )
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
@since   30/07/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL( cAlias, cDataDe, cDataAte, aStruct ) class BIXGrpEstoque
	SBM->( DBSetOrder(1) )
	
	If ( SBM->( DBSeek( xFilial("SBM") ) ) )
		While ( ! SBM->( EoF() ) .And. SBM->BM_FILIAL == xFilial("SBM") )
			(cAlias)->( DBAppend() )
	
			(cAlias)->BM_GRUPO		:= SBM->BM_GRUPO
			(cAlias)->HG3_CODIGO	:= SBM->BM_GRUPO
			(cAlias)->HG3_DESC		:= SBM->BM_DESC
			
			SBM->( DBSkip() )
		EndDo
	EndIf	
Return 