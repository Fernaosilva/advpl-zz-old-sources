#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCFOP
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   23/06/2010
/*/
//-------------------------------------------------------------------
Function BIXCFOP( aParameter )
	BIXCFOP():BIXCFOP( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCFOP
As informações são visualizadas por código e descrição do Código Fiscal 
de Operações e Prestações. Esta informação compreende uma classificação
de todas as operações da empresa, regularizada pelo Fisco (Governo).

@author  BI TEAM
@version P12 
@since   23/06/2010
/*/
//-------------------------------------------------------------------
Class BIXCFOP from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXCFOP() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
	Method BIXGroupBy() 
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   04/11/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXCFOP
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
Method BIXNoSX() class BIXCFOP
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
Method BIXNoSXTable() class BIXCFOP 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HG0_CFOP"   , "C", 32, 0, FK, "SX5"} )
	aAdd( aFields, {"HG0_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HG0_DESC"   , "C", 80, 0} ) 
	
	aAdd( aIndexes, {"HG0_CFOP"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGroupBy
Método responsável por identificar os campos que serão utilizados para 
consolidação de dados.  
           
@Return aGroup, array, Array no formato: {[ENTITY], {[CAMPO CHAVE], [CAMPO ORIGEM], [DESCRICAO]}}

@author  Valdiney V GOMES
@version P12 
@since   16/03/2016
/*/
//------------------------------------------------------------------- 
method BIXGroupBy() class BIXCFOP
	Local aFields := {}
	
	aAdd( aFields, {} )	
	aAdd( aFields, { "HG0_CFOP", "HG0_CODIGO", "CFOP" } )
Return { "HG0", aFields }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCFOP
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   26/07/2010
/*/
//-------------------------------------------------------------------
Method BIXCFOP( aParameter ) class BIXCFOP
	::BIXProcess( aParameter,, "HG0" )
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
@since   22/07/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL( cAlias, cDataDe, cDataAte, aStruct ) class BIXCFOP
	SX5->( DBSetOrder(1) )
	
	If ( SX5->( DBSeek(xFilial("SX5") + "13") ) )
		While ( ! SX5->( EoF() ) .And. SX5->X5_FILIAL == xFilial("SX5") .And. SX5->X5_TABELA == "13" )
			(cAlias)->( DBAppend() )
			
			(cAlias)->X5_CHAVE		:= SX5->X5_CHAVE
			(cAlias)->HG0_CODIGO 	:= SX5->X5_CHAVE
			(cAlias)->HG0_DESC		:= X5Descri()

			SX5->( DBSkip() )
		EndDo
	EndIf
Return 