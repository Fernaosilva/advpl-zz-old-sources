// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : JQUERY
// Fonte  : JQButton - Definição classe de JQButton
// ---------+-----------------------+----------------------------------------------------
// Data	 | Autor					 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido	 | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQButton
Definição classe de JQButton

@author		0548-Alan Cândido
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class JQButton from JQObject

	//Construtor
	method JQButton() constructor
	method _new() constructor

	//Destrutor
	method _endJQButton()
  method build() 
  method doRefresh() 

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQButton
Cria uma nova instância de JQButton

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method JQButton(aoHtmOwner) class JQButton

	::JQObject(aoHtmOwner)
	aAdd(::FClassesName, "JQBUTTON")
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endJQButton
Finaliza a instância de JQButton

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endJQButton() class JQButton

	::_endJQObject()
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} build
Envia o código de construção

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method build() class JQButton


  wiHttpSend("$("+ASPAS_D+"<div id='" + wiStr2Js( ::FObjID ) + "' tabindex='0'><div class='button-left'></div> <div class='button-center' unselectable='on'></div> <div class='button-right'></div> </div>"+ASPAS_D+")")
  wiHttpSend(" .appendTo('#" + wiStr2Js( ::getParentControl():FObjID ) +"')")
  wiHttpSend(" .addClass('wi-" + lower( wiStr2Js( ::className() ) ) +"')")

  
  _Super:build()
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Atualização do objeto

@version	P11
@since		01/12/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class JQButton
  local cCaption := ::cCaption
  local nAt := at( "&", cCaption )

  wiHttpSend("$('#" + ::FObjID +" > .button-center')")
  
  if nAt > 0
	 cCaption := wiStr2Js( substr( cCaption, 1, nAt - 1) ) + "<u>" + wiStr2Js( substr( cCaption, nAt + 1, 1) ) + "</u>" + wiStr2Js( substr( cCaption, nAt + 2) )
  else
	 cCaption := wiStr2Js( cCaption )
  endif

  wiHttpSend(" .html('" + cCaption +"')")
  
return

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
method _new() class JQButton

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _JQButton()
	if .F.
		_JQButton()
	endif
return