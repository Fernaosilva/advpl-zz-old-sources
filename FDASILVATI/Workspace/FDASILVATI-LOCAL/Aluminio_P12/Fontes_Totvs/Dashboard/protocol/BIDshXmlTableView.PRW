#include "bifwIncs.ch"
#include "BIDshProtocol.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshXmlTableView
Gera um XML contendo a definição para um gráfico do Dashboard

@author		2481 - Paulo R Vieira
@version	P11 
@since		28/12/2009

/*/
//-------------------------------------------------------------------------------------
Class BIDshXmlTableView from BIDshXmlView
	
	data aCols
	data aAlerts
	
	method BIDshXmlTableView() constructor
	method defineTitles(cTitle)
	method addCol(cTitle, nSize,  cId, cAlign, lSorteable, lSearchable)
	method addAlert(cDesc, cExpression, lApplied, lReadOnly, cId)
	method getXml()
	
EndClass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshXmlTableView
Inicializa uma nova instancia.

@author		2481 - Paulo R Vieira
@version	P11
@since		28/12/2009
@return    	Instância do objeto
/*/
//-------------------------------------------------------------------------------------
method BIDshXmlTableView() class BIDshXmlTableView
	
	::BIDshXmlView()
	::aAxises := {}
	::aAlerts := {}
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} defineTitles
Inicializa os títulos do gráfico.

@author		2481 - Paulo R Vieira
@version	P11
@since		28/12/2009
@parameter	Título principal do gráfico
/*/
//-------------------------------------------------------------------------------------
method defineTitles(cTitle) class BIDshXmlTableView
	
	paramtype 0 var cTitle as character
	
	::aTitles := {}
	aAdd(::aTitles, TBIXMLNode():New("title", cTitle))
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addCol
Adição de um Eixo (Axis) ao gráfico do tipo estabelecido pelo parâmetro cType. Foi criado
métodos utilitários para cada tipo de gráfico disponível atualmente. Ver os métodos
addXxxAxis(), onde o Xxx estabelece os tipos de gráfico.

@author		2481 - Paulo R Vieira
@version	P11
@since		28/12/2009
@parameter	Título da Coluna
@parameter	Tamanho da coluna
@parameter	Identificador do eixo. Parâmetro opcional com valor padrão vazio.
@parameter	Alinhamento da coluna. Pode ser LEFT, CENTER ou RIGHT. Parâmetro opcional com
valor padrão LEFT.
@parameter	Sinaliza que é uma coluna que pode ser ordenada e re-ordenada. Parâmetro opcional
com valor padrão .F.
@parameter	Sinaliza que é uma coluna que pode ser pesquisada. Parâmetro opcional com
valor padrão .F.
/*/
//-------------------------------------------------------------------------------------
method addCol(cTitle, nSize, cId, cAlign, lSorteable, lSearchable) class BIDshXmlTableView
	
	Local oAxis
	
	paramtype 0 var cTitle as character
	paramtype 1 var nSize as numeric
	paramtype 3 var cId as character optional default ""
	paramtype 4 var cAlign as character optional default "LEFT"
	paramtype 5 var lSorteable as logical optional default .F.
	paramtype 6 var lSearchable as logical optional default .F.
	
	oAxis := TBIXMLNode():New("axis")
	oAxis:AddChild(TBIXMLNode():New("id", cId))
	oAxis:AddChild(TBIXMLNode():New("title", cTitle))
	oAxis:AddChild(TBIXMLNode():New("size", cBIStr(nSize)))
	oAxis:AddChild(TBIXMLNode():New("sorteable", iif(lSorteable, "true", "false")))
	oAxis:AddChild(TBIXMLNode():New("searchable", iif(lSearchable, "true", "false")))
	oAxis:AddChild(TBIXMLNode():New("align", cAlign))
	
	aAdd(::aCols, oAxis)
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addAlert
Adiciona um atributo do tipo alerta para uma tabela. Para auxiliar na construção do parâmetro
aExpression, foi criado o método buildExpression() e buildXxxExpression(), sendo respectivamente
o método de construção genérico e os métodos específicos para cada tipo de expressão

@author		2481 - Paulo R Vieira
@version	P11
@since		28/12/2009
@parameter	Descrição para o Alerta
@parameter	Expressões a serem utilizadas pelo alerta. Ver métodos buildXxxExpression()
@parameter	Sinaliza se o alerta já se encontra aplicado nos dados para o gráfico
@parameter	Sinaliza se o alerta não pode ser modificado (aplicado ou deselecionado). Parâmetro
opcional com valor padrão .F.
@parameter	Identificador. Parâmetro opcional com valor padrão vazio.
/*/
//-------------------------------------------------------------------------------------
method addAlert(cDesc, cExpression, lApplied, lReadOnly, cId) class BIDshXmlTableView
	Local oAlert := addAttribute("alert", cDesc, aExpression, lApplied, lReadOnly, cId)
	aAdd(::aAlerts, oAlert)
return