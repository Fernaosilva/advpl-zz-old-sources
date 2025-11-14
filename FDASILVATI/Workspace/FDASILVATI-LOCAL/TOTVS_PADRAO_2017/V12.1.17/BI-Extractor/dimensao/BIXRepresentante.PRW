#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRepresentante
Função de acesso ao extrator.

@author  BI TEAM
@version P12
@since   14/06/2010
/*/
//-------------------------------------------------------------------
Function BIXRepresentante( aParameter )
	BIXRepresentante():BIXRepresentante( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRepresentante
Visualiza as informações por código ou nome do Representante da empresa. 
Representante é a identificação de pessoa física ou jurídica que representa 
comercialmente determinada empresa em uma região geográfica. 
Normalmente o representante comercializa a mercadoria ou serviço de 
determinada empresa em troca de um percentual de comissão do valor negociado.

@author  BI TEAM
@version P12 
@since   22/07/2010
/*/
//-------------------------------------------------------------------
Class BIXRepresentante from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXRepresentante() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
	Method BIXGroupBy() 
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Helio Leal
@version P12
@since   07/11/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXRepresentante
Return Self

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Helio Leal
@version P12 
@since   07/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXRepresentante
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Helio Leal
@version P12 
@since   07/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXRepresentante 
    Local aFields   := {}
    Local aIndexes 	:= {}
	
	aAdd( aFields, {"HJC_REPRES" , "C", 32, 0, FK, "SA3"} )
	aAdd( aFields, {"HJC_CODIGO" , "C", 15, 0} )
	aAdd( aFields, {"HJC_NOME"   , "C", 40, 0} ) 
	
	aAdd( aIndexes, {"HJC_REPRES"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGroupBy
Identifica os campos que serão utilizados para consolidação de dados.  
           
@Return aGroup, array, Array no formato { [ENTITY], { [CAMPO CHAVE], [CAMPO ORIGEM], [DESCRIÇÃO] } }  

@author  Valdiney V GOMES
@version P12 
@since   16/03/2016
/*/
//------------------------------------------------------------------- 
Method BIXGroupBy() class BIXRepresentante
	Local aFields := {}
	
	aAdd( aFields, {} )	
	aAdd( aFields, { "HJC_REPRES", "A3_COD" } )
	aAdd( aFields, { "HJC_REPRES", "A3_CGC" } )
Return { "HJC", aFields } 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRepresentante
Construtor do extrator para a dimensão Representante do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   22/07/2010
/*/
//-------------------------------------------------------------------
method BIXRepresentante( aParameter ) class BIXRepresentante
	::BIXProcess( aParameter,, "HJC")
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator

@author  BI TEAM
@version P12 
@since   22/07/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXRepresentante
	SA3->( dbSetOrder(1) )          
	
	If ( SA3->( dbSeek( xFilial("SA3") ) ) )
		While SA3->(! EoF() ) .And. SA3->A3_FILIAL == xFilial("SA3")
			(cAlias)->( dbAppend() )

			(cAlias)->A3_COD 		:= SA3->A3_COD
			(cAlias)->HJC_CODIGO	:= SA3->A3_COD
			(cAlias)->HJC_NOME 		:= SA3->A3_NOME
			
			SA3->( dbSkip() )
		EndDo
	EndIf
	
	SA3->( dbCloseArea() )
return

