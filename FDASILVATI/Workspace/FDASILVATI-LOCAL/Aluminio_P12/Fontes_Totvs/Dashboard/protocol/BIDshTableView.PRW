#include "bifwIncs.ch"
#include "BIDshProtocol.ch"
#include "DshProtoc.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshTableView
Visão do tipo Tabela utilizada no Dashboard.

@author		2481 - Paulo R Vieira
@version	P11 
@since		03/11/2009

/*/
//-------------------------------------------------------------------------------------
Class BIDshTableView from BIDshView
	
	method BIDshTableView() constructor
	method _new() constructor
	
	method bindDefinition(oXml)
	method bindData(oXml)
	
EndClass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshTableView
Inicializa uma nova instancia.

@author		2481 - Paulo R Vieira
@version	P11
@since		09/11/2009
@return    	Instância do objeto
/*/
//-------------------------------------------------------------------------------------
method BIDshTableView() class BIDshTableView
	
	::BIDshView(VIEW_TABLE)
	aAdd(::FClassesName, "BIDSHTABLEVIEW")
	
	::viewType	:= VIEW_TABLE
	::definition := BIDshTablePropsView():BIDshTablePropsView()
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _new
Construtor para única utilização interna pelo framework MVC.
NÃO DEVE FAZER NADA e NEM SER UTILIZADO fora da serialização.

@author		2481 - Paulo R Vieira
@version	P11
@since		24/11/2009
@return    	Instância do objeto
/*/
//-------------------------------------------------------------------------------------
method _new() class BIDshTableView
	//este método NÃO DEVE FAZER NADA e NEM SER UTILIZADO fora da serialização
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} bindDefinition
Esté método será responsável por recuperar a definição do arquivo XML e setar no objeto da
propriedade definition para esta visão

@author		2481 - Paulo R Vieira
@version	P11
@since		11/11/2009
@parameter	Objeto XML cotendo a definição para esta visão
/*/
//-------------------------------------------------------------------------------------
method bindDefinition(oXml) class BIDshTableView
	
	Local alerts, nInd, oAlert, cols, oCol, nInd2, aExpr, nCount
	
	_Super:bindDefinition(oXml)
	
	// validação pelo nó de alertas
	BIDshRetrieveNode(oXml, "_ALERTS")
	
	alerts := XmlChildEx(oXml:_ALERTS, "_ALERT")
	If valType(alerts) == "U"
		alerts := {}
	ElseIf valType(alerts) == "O"
		alerts := { alerts }
	EndIf
	
	::definition:Alerts := {}
	For nInd := 1 to len(alerts)
		oAlert := BIDshAttrPropsView():BIDshAttrPropsView()
		
		oAlert:id := BIDshRetrieveNode(alerts[nInd], "_ID")
		oAlert:desc := BIDshRetrieveNode(alerts[nInd], "_DESC")
		oAlert:applied := BIDshRetrieveNode(alerts[nInd], "_APPLIED")
		oAlert:lReadOnly := BIDshRetrieveNode(alerts[nInd], "_READONLY")
		
		oAlert:expression := {}
		nCount := XmlChildCount(alerts[nInd]:_EXPRESSION)
		
		If nCount == 0
			ClassException BIDshTableView Message STR0011 //"Não é permitido EXPRESSÃO DE Alertas sem NENHUM COMANDO"
		EndIf
		
		For nInd2 := 1 to nCount
			aExpr := XmlGetChild(alerts[nInd]:_EXPRESSION, nInd2)
			aAdd( oAlert:expression, {aExpr:RealName, aExpr:Text} )
		Next
		
		aAdd( ::definition:Alerts, oAlert )
	Next
	
	// validação pelo nó de colunas
	BIDshRetrieveNode(oXml, "_COLS")
	
	cols := XmlChildEx(oXml:_COLS, "_COL")
	If valType(cols) == "U"
		cols := {}
	ElseIf valType(cols) == "O"
		cols := { cols }
	EndIf
	
	::definition:Cols := {}
	For nInd := 1 to len(cols)
		oCol := BIDshColumnView():BIDshColumnView()
		
		oCol:id := BIDshRetrieveNode(cols[nInd], "_ID")
		oCol:Title := BIDshRetrieveNode(cols[nInd], "_TITLE")
		oCol:Size := BIDshRetrieveNode(cols[nInd], "_SIZE")
		oCol:Sorteable := BIDshRetrieveNode(cols[nInd], "_SORTEABLE")
		oCol:Searchable := BIDshRetrieveNode(cols[nInd], "_SEARCHABLE")
		oCol:Align := BIDshRetrieveNode(cols[nInd], "_ALIGN")
		
		aAdd( ::definition:Cols, oCol )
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
method bindData(oXml) class BIDshTableView
	
	Local nInd, nInd2, nRows := 0, aRows, oRow, nCols, aCols, cRowStyle, cColStyle
	
	// validação pelo nó de linhas
	BIDshRetrieveNode(oXml, "_ROWS")
	aRows := XmlChildEx(oXml:_ROWS, "_ROW")
	
	if valType(aRows) == "O"
		aRows := { aRows }
	EndIf
	
	nRows := len(aRows)
	::data := Array(nRows)
	For nInd := 1 to nRows
		oRow := aRows[nInd]
		
		cRowStyle 	:= BIDshRetrieveNode(oRow, "_STYLE", .T.)
		aCols 		:= XmlChildEx(oRow:_COLS, "_COL")
		
		If valType(aCols) == "O"
			aCols := { aCols }
		EndIf
		
		nCols := len(aCols)
		::data[nInd] := Array(nCols)
		For nInd2 := 1 to nCols
			cColStyle := BIDshRetrieveNode(aCols[nInd2], "_STYLE", .T.)
			//::data[nInd, nInd2] := "<font style='"+iif(!empty(cColStyle), cColStyle, cRowStyle)+"'>"+XmlChildEx( aCols[nInd2], "_COLDATA"):TEXT+'</font>'
			::data[nInd, nInd2] := XmlChildEx( aCols[nInd2], "_COLDATA"):TEXT
		Next
	Next
	
return