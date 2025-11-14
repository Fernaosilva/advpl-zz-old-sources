// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : JQUERY
// Fonte  : JQListBox - Definição classe de JQListBox
// ---------+-----------------------+----------------------------------------------------
// Data	 | Autor					 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido	 | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//TODO: Refazer da forma correta

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQListBox
Definição classe de JQListBox

@author		1431-BI Team
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class JQListBox from JQObject
  data Items as property
  data value as property

	//Construtor
	method JQListBox() constructor
	method _new() constructor

	//Destrutor
	method _endJQListBox()
	method build() 

	method doRefresh()
	method getSelector()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQListBox
Cria uma nova instância de JQListBox

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method JQListBox(aoHtmOwner) class JQListBox

	::JQObject(aoHtmOwner)
	aAdd(::FClassesName, "JQLISTBOX")

	::FItems := {}
	::lAlignJQ := .F.

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endJQListBox
Finaliza a instância de JQListBox

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endJQListBox class JQListBox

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
method build() class JQListBox
  local cHtml := ""
  
  cHtml += "<ul id='" + wiStr2Js(::FObjID) + "'></ul>" 
  cHtml := "$(" + ASPAS_D + cHtml + ASPAS_D + ")"
  
  wiHttpSend( cHtml )
  
  wiHttpSend(" .appendTo('#" + wiStr2Js( ::getParentControl():FObjID ) +"')")
  wiHttpSend(" .addClass('wi-" + lower( wiStr2Js( ::className() ) ) +"')")
  
  _Super:build()
  
return

//-------------------------------------------------------------------------------------
method setItems( aaValue ) class JQListBox

	::FItems := aaValue

return


//-------------------------------------------------------------------------------------
method getItems() class JQListBox

return ::FItems

//-------------------------------------------------------------------------------------
method setValue( axValue ) class JQListBox

	::FValue := axValue

return

//-------------------------------------------------------------------------------------
method getValue() class JQListBox

return ::FValue

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Atualização do objeto

@version	P11
@since		01/12/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class JQListBox  
  local cHtml := "", cHtmlEvents := ""
  local nInd := 0
  local nLen := 0
  local aAux
  local aItems
  local cValue
  local cDisp
  local cDom := "$('#" + ::FObjID + "')"
  
  wiHttpSend( cDom + ".removeAttr('disabled')" )
  wiHttpSend( cDom + ".removeClass('disabled')" )
  
  wiHttpSend( cDom + ".removeAttr('readonly')" )
  wiHttpSend( cDom + ".removeClass('readonly')" )
  
  
  wiHttpSend( cDom + ".html('')" )	
  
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
	
	cHtml := '<li>'+ cDisp +'</li>'
	
	wiHttpSend( "$('" + cHtml + "').appendTo('#" + ::FObjID + "')" )

  next
  
  if !::lEnabled
    wiHttpSend( cDom + ".attr('disabled','disabled')" )
    wiHttpSend( cDom + ".addClass('disabled')" )
  endif

  if ::lReadOnly
    wiHttpSend( cDom + ".attr('readonly','readonly')" )
    wiHttpSend( cDom + ".addClass('readonly')" )
  endif
  
  wiHttpSend(::getSelector())

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getSelector
Retorna seletor do objeto DOM
		
@return		String
@version		P11
@since		02/12/2009
/*/
//-------------------------------------------------------------------------------------
method getSelector() class JQListBox
return "$('#" + ::FObjID + "')"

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
method _new() class JQListBox

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _JQListBox()
	if .F.
		_JQListBox()
	endif
return