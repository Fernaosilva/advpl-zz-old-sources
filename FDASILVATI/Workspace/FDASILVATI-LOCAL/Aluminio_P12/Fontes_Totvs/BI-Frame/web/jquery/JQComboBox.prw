// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : JQUERY
// Fonte  : JQComboBox - Definição classe de JQComboBox
// ---------+-----------------------+----------------------------------------------------
// Data	 | Autor					 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido	 | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQComboBox
Definição classe de JQComboBox

@author		0548-Alan Cândido
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class JQComboBox from JQObject
  data Items as property
  data value as property

	//Construtor
	method JQComboBox() constructor
	method _new() constructor

	//Destrutor
	method _endJQComboBox()
	method build() 

	method doRefresh()
	method getSelector()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQComboBox
Cria uma nova instância de JQComboBox

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method JQComboBox(aoHtmOwner) class JQComboBox

	::JQObject(aoHtmOwner)
	aAdd(::FClassesName, "JQCOMBOBOX")

	::FItems := {}

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endJQComboBox
Finaliza a instância de JQComboBox

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endJQComboBox class JQComboBox

	::FItems := nil
	::_endJQObject()
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} build
Envia o código de construção

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method build() class JQComboBox
  local cHtml := ""

  cHtml += "<div id='" + wiStr2Js( ::FObjID ) + "_ext'></div>" 
  cHtml := "$(" + ASPAS_D + cHtml + ASPAS_D + ")"
  
  wiHttpSend( cHtml )
  
  wiHttpSend(" .appendTo('#" + wiStr2Js( ::getParentControl():FObjID ) +"')")
  wiHttpSend(" .addClass('wi-" + lower( wiStr2Js( ::className() ) ) +"')")

  _Super:build()
  
return

//-------------------------------------------------------------------------------------
method setItems( aaValue ) class JQComboBox

	::FItems := aaValue

return


//-------------------------------------------------------------------------------------
method getItems() class JQComboBox

return ::FItems

//-------------------------------------------------------------------------------------
method setValue( axValue ) class JQComboBox

	::FValue := axValue

return

//-------------------------------------------------------------------------------------
method getValue() class JQComboBox

return ::FValue

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Atualização do objeto

@version	P11
@since		01/12/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class JQComboBox  

	local cDom := "$('#" + ::FObjID + "')"
	local cHtml, nInd, aItems, nLen, cValue, cDisp

	cHtml := "<select id='" + wiStr2Js(::FObjID) + "' name='" + wiStr2Js(::FName) + "' style='position:absolute;width:100%;height:100%;'>"
 	
  	aItems := ::getItems()
  	nLen := len( aItems )
  	for nInd := 1 to nLen
		aAux := aItems[nInd]
		
		if valtype( aAux ) == "A"
			cValue := aAux[1]
			cDisp := aAux[2]
		else
			cValue := aAux
			cDisp := aAux
		endif

		cSelected := iif( cValue == ::FValue, "selected", "" )
		cHtml += "<option " + cSelected + " value='" + wiStr2Js( cValue ) + "'>" + wiStr2Js( cDisp ) + "</option>"
	next

	cHtml += "</select>"

	wiHttpSend( ::getSelector() + ".html(" + ASPAS_D + cHtml + ASPAS_D + ")" )

	if !::lEnabled
		wiHttpSend( cDom + ".attr('disabled','disabled')" )
		wiHttpSend( cDom + ".addClass('disabled')" )
	endif
	
	if ::lReadOnly
		wiHttpSend( cDom + ".attr('readonly','readonly')" )
		wiHttpSend( cDom + ".addClass('readonly')" )
	endif

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getSelector
Retorna seletor do objeto DOM
		
@return		String
@version		P11
@since		02/12/2009
/*/
//-------------------------------------------------------------------------------------
method getSelector() class JQComboBox
return "$('#" + ::FObjID + "_ext')"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _new
Inicializa uma nova instância do objeto para efetuar a deserealização.
NÃO UTILIZA-LA PARA INSTANCIAR UM OBJETO.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method _new() class JQComboBox

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _JQComboBox()
	if .F.
		_JQComboBox()
	endif
return