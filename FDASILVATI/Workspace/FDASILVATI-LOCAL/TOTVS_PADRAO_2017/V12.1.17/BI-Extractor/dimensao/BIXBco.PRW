#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXBCO.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBco
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   26/06/2010
/*/
//-------------------------------------------------------------------
function BIXBco(aParameter)
	BIXBco():BIXBco(aParameter)
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBco
Visualiza as informações por Banco. Banco é a instituição financeira 
e não a agência bancária.

@author  BI TEAM
@version P12 
@since   26/07/2010
/*/
//-------------------------------------------------------------------
Class BIXBco from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXBco() CONSTRUCTOR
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
@since   07/03/2014
/*/
//-------------------------------------------------------------------  
Method New() class BIXBco
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Tamara Clemente
@version P12 
@since   05/12/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXBco
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Tamara Clemente
@version P12 
@since   05/12/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXBco 
    Local aFields   := {}  
    Local aIndexes := {}  
	
	aAdd( aFields, {"HGK_BCO" 	  ,	"C", 32, 0, FK, "SA6"} )
	aAdd( aFields, {"HGK_CODIGO"  , "C", 8,  0} )
	aAdd( aFields, {"HGK_DESC"    , "C", 30, 0} )
	aAdd( aFields, {"HGK_AGECIA"   	, "C", 10, 0} ) 
	aAdd( aFields, {"HGK_NUMCON"  , "C", 10, 0} )	 
	
	aAdd( aIndexes, {"HGK_BCO"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBco
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12 
@since   26/07/2010
/*/
//-------------------------------------------------------------------
method BIXBco(aParameter) class BIXBco
	::BIXProcess( aParameter,, "HGK" )
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias, caracter, Alias temporário. 
@param cDataDe, caracter,Data inicial de extração. 
@param cDataAte, caracter,Data final de extração. 
@param aStruct, array, Estrutura da tabela origem.  
@author  BI TEAM
@version P12 
@since   26/07/2010

/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXBco
	SA6->( dbSetOrder(1) )
	
	If SA6->( dbSeek(xFilial("SA6")) )
		While SA6->(! EoF() ) .And. SA6->A6_FILIAL == xFilial("SA6")
			(cAlias)->( dbAppend() )

			(cAlias)->A6_COD      := SA6->A6_COD
			(cAlias)->A6_AGENCIA  := SA6->A6_AGENCIA
			(cAlias)->A6_NUMCON   := SA6->A6_NUMCON  
			
			(cAlias)->HGK_CODIGO  := SA6->A6_COD
			(cAlias)->HGK_DESC    := SA6->A6_NOME
			(cAlias)->HGK_AGECIA  := SA6->A6_AGENCIA
			(cAlias)->HGK_NUMCON  := SA6->A6_NUMCON  
			
			SA6->( dbSkip() )
		EndDo
	EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGroupBy
Identifica os campos que serão utilizados para consolidação de dados.  
           
@Return aGroup, array, Array no formato { [ENTITY], { [CAMPO CHAVE], [CAMPO ORIGEM] } }  

@author  Valdiney V GOMES
@version P12 
@since   16/03/2016
/*/
//------------------------------------------------------------------- 
Method BIXGroupBy() class BIXBco
	Local aFields := {}
	
	aAdd( aFields, {} )		
	aAdd( aFields, { "HGK_BCO", "A6_COD+A6_AGENCIA+A6_NUMCON", STR0001 } ) //"Banco, agência e conta"
Return { "HGK", aFields }
