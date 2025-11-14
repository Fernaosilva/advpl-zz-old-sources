#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTransportadora
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P11 
@since   26/06/2010
/*/
//-------------------------------------------------------------------
function BIXTransportadora(aParameter)
	BIXTransportadora():BIXTransportadora(aParameter)
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTransportadora
As informações são visualizadas por código ou nome da transportadora 
que é a empresa encarregada do transporte de mercadorias comercializadas 
ou recebidas pela empresa. 

@author  BI TEAM
@version P11 
@since   26/07/2010
/*/
//-------------------------------------------------------------------
Class BIXTransportadora from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXTransportadora() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Tamara Clemente
@version P12 
@since   04/11/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXTransportadora
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTransportadora
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Tamara Clemente
@version P12 
@since   04/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXTransportadora
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Tamara Clemente
@version P12 
@since   04/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXTransportadora 
    Local aFields   := {}  
    Local aIndexes := {}  
	
	aAdd( aFields, {"HJ2_TRANSP" , "C", 32, 0, FK, "SA4"} )
	aAdd( aFields, {"HJ2_CODIGO" , "C", 15, 0} )
	aAdd( aFields, {"HJ2_NOME"   , "C", 40, 0} )
 	aAdd( aFields, {"HJ2_NOMEAB" , "C", 12, 0} )
	
	aAdd( aIndexes, {"HJ2_TRANSP"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTransportadora
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P11 
@since   26/07/2010
/*/
//-------------------------------------------------------------------
method BIXTransportadora(aParameter) class BIXTransportadora
	::BIXProcess(aParameter,, "HJ2")
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados.

@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator

@author  BI TEAM
@version P11 
@since   26/07/2010
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXTransportadora
	SA4->( dbSetOrder(1) )

	If SA4->( dbSeek(xFilial("SA4")) )
		While SA4->(! EoF() ) .And. SA4->A4_FILIAL == xFilial("SA4")
			(cAlias)->( dbAppend() )

			(cAlias)->A4_COD		:= SA4->A4_COD
			(cAlias)->HJ2_CODIGO	:= SA4->A4_COD
			(cAlias)->HJ2_NOME		:= SA4->A4_NOME
			(cAlias)->HJ2_NOMEAB	:= SA4->A4_NREDUZ
			
			SA4->( dbSkip() )
		EndDo
	EndIf
return