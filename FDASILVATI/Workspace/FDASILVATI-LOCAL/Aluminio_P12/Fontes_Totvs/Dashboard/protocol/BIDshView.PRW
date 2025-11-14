#include "bifwIncs.ch"
#include "BIDshProtocol.ch"
#include "DshProtoc.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshView
Interface de uma Visão utilizada no Dashboard.

@author		2481 - Paulo R Vieira
@version	P11 
@since		03/11/2009

/*/
//-------------------------------------------------------------------------------------
Class BIDshView from bifwObject
	
	data definition
	data data
	data viewType
	
	method BIDshView(viewType) constructor
	method _new() constructor
	method getDefinition()
	method getData()
	
	method loadView(xmlString)
	method bindDefinition(oXml)
	method bindData(oXml)
	
EndClass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshView
Inicializa uma nova instancia.

@author		2481 - Paulo R Vieira
@version	P11
@since		04/12/2009
@return    	Instância do objeto
/*/
//-------------------------------------------------------------------------------------
method BIDshView(viewType) class BIDshView 
	
	::bifwObject()
	aAdd(::FClassesName, "BIDSHVIEW")
	
return
	
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _new
Construtor para única utilização interna pelo framework MVC.
NÃO DEVE FAZER NADA e NEM SER UTILIZADO fora da serialização.

@author		2481 - Paulo R Vieira
@version	P11
@since		04/12/2009
@return    	Instância do objeto
/*/
//-------------------------------------------------------------------------------------
method _new() class BIDshView
	//este método NÃO DEVE FAZER NADA e NEM SER UTILIZADO fora da serialização
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getDefinition
Recupera a definição/estrutura desta visão/view

@author		2481 - Paulo R Vieira
@version	P11
@since		09/11/2009
@return    	Retorna um objeto filho de BIDshPropsView
/*/
//-------------------------------------------------------------------------------------
method getDefinition() class BIDshView
	
return ::definition

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getData
Recupera os dados para esta visão/view

@author		2481 - Paulo R Vieira
@version	P11
@since		09/11/2009
@return    	Retorna um objeto filho de BIDshDataView
/*/
//-------------------------------------------------------------------------------------
method getData() class BIDshView
	
return ::data

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} loadView
Esté método será o responsável por ler e validar o Xml passado como parâmetro e montar
o objeto View/Visão correspondente

@author		2481 - Paulo R Vieira
@version	P11
@since		10/11/2009
@return    	Objeto XML contendo as definições e dados contidos no parâmetro xmlString
@parameter	xmlString, conteúdo a ser carregado
/*/
//-------------------------------------------------------------------------------------
method loadView(xmlString) class BIDshView
	
	Local oXml
	Local oDshXml
	
	// valida o Xml passado
	oXml := BIDshValidXml(xmlString)
	
	oDshXml := BIDshRetrieveNode( BIDshRetrieveNode(oXML, "_Dashboard", , .F.) , "_"+::viewType, , .F.)

	// validação pelo nó de definições
	::bindDefinition( BIDshRetrieveNode(oDshXml, "_Definition", , .F.) )
	
	// validação pelo nó de dados
	::bindData( BIDshRetrieveNode(oDshXml, "_Data", , .F.) )
 	
return oXml

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} bindDefinition
Esté método será responsável por recuperar a definição do arquivo Xml e setar no objeto da
propriedade definition para esta visão

@author		2481 - Paulo R Vieira
@version	P11
@since		11/11/2009
@parameter	Objeto XML cotendo a definição para esta visão
/*/
//-------------------------------------------------------------------------------------
method bindDefinition(oXml) class BIDshView
	
	Local filters, nInd, nInd2, nInd3, nCount, oFilter, exprs, xExpr
	
	::definition:Title 		:= BIDshRetrieveNode(oXml, "_TITLE")
	::definition:DrillDown 	:= BIDshRetrieveNode(oXml, "_DRILLDOWN")
	::definition:DrillUp 	:= BIDshRetrieveNode(oXml, "_DRILLUP")
	::definition:PageNext	:= BIDshRetrieveNode(oXml, "_PAGENEXT")
	::definition:PagePrev	:= BIDshRetrieveNode(oXml, "_PAGEPREV")
	::definition:Refresh	:= BIDshRetrieveNode(oXml, "_REFRESH")
	
	filters := XmlChildEx(oXml:_FILTERS, "_FILTER")
	If valType(filters) == "U"
		filters := {}
	ElseIf valType(filters) == "O"
		filters := { filters }
	EndIf
	
	::definition:Filters := {}
	For nInd := 1 to len(filters)
		oFilter := BIDshAttrPropsView():BIDshAttrPropsView()
		
		oFilter:id := BIDshRetrieveNode(filters[nInd], "_ID")
		oFilter:desc := BIDshRetrieveNode(filters[nInd], "_DESC")
		oFilter:applied := BIDshRetrieveNode(filters[nInd], "_APPLIED")
		oFilter:lReadOnly := BIDshRetrieveNode(filters[nInd], "_READONLY")
		
		oFilter:expression := {}
		exprs := BIDshRetrieveNode(filters[nInd], "_EXPRESSION", , .F.)
		nCount := XmlChildCount(filters[nInd]:_EXPRESSION)
		
		If nCount == 0
			ClassException BIDshView Message STR0010 //"Não é permitido EXPRESSÃO DE Filtros sem NENHUM COMANDO"
		EndIF
		
		For nInd2 := 1 to nCount
			xExpr := XmlGetChild(exprs, nInd2)
			
			If valType(xExpr) == "O"
				aAdd( oFilter:expression, BIDshExprView():BIDshExprView( iif(valType(XmlChildEx(xExpr, "_ID")) == "O", xExpr:_ID:Text, "0"), xExpr:RealName, xExpr:Text ))
			Else
				For nInd3 := 1 to len(xExpr)
					aAdd( oFilter:expression, BIDshExprView():BIDshExprView( iif(valType(XmlChildEx(xExpr[nInd3], "_ID")) == "O", xExpr[nInd3]:_ID:Text, "0"), xExpr[nInd3]:RealName, xExpr[nInd3]:Text ))
				Next
			EndIf
		Next
		
		aAdd( ::definition:Filters, oFilter )
	Next
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} bindData
Esté método será responsável por recuperar os dados do arquivo XML e setar no objeto da
propriedade cData para esta visão

@author		2481 - Paulo R Vieira
@version	P11
@since		11/11/2009
@parameter	Objeto XML cotendo a definição para esta visão
/*/
//-------------------------------------------------------------------------------------
method bindData(oXml) class BIDshView
	RAISE ABSTRACT METHOD
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getViewProtocol
Retorna uma view com base no viewType passado como parâmetro

@author		2481 - Paulo R Vieira
@version	P11 
@since		03/11/2009
@return    	Instância do tipo específico de BIDshView
@paramater 	viewType, tipo de Visão do protocolo
@see       	Connector
/*/
//-------------------------------------------------------------------------------------
function getBIViewEntity(viewType)
	
	Local view
	
	If viewType == VIEW_TABLE
		view := BIDshTableView():BIDshTableView()
	ElseIf viewType == VIEW_GRAPH
		view := BIDshGraphView():BIDshGraphView()
	Else
		ClassException BIDshView Message STR0009 + viewType //"Tipo de Visão informado erroneamente: "
	EndIf
	
return view