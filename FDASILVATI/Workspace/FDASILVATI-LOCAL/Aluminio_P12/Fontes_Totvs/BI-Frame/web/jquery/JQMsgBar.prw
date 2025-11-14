// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : JQUERY
// Fonte  : JQMsgBar - Definição classe de JQMsgBar
// ---------+-----------------------+----------------------------------------------------
// Data	 | Autor					 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido	 | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQMsgBar
Definição classe de JQMsgBar

@author		0548-Alan Cândido
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class JQMsgBar from JQObject
  data FMsg

	//Construtor
	method JQMsgBar() constructor
	method _new() constructor

	//Destrutor
	method _endJQMsgBar()

  method setMsg(acValue)
  method getMsg()
  method build()
  method doRefresh()
  
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQMsgBar
Cria uma nova instância de JQMsgBar

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method JQMsgBar(aoHtmOwner) class JQMsgBar

	::JQObject(aoHtmOwner)
	aAdd(::FClassesName, "JQMSGBAR")
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endJQMsgBar
Finaliza a instância de JQMsgBar

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endJQMsgBar() class JQMsgBar

	::_endJQObject()
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setMsg
Ajusta a propriedade Msg

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method setMsg(acValue) class JQMsgBar

	::FMsg := acValue
 
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getMsg
Recupera a propriedade Msg

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method getMsg() class JQMsgBar

return iif(empty(::FMsg),"&nbsp;", wiStr2Js(::FMsg) )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} build
Envia o código de construção

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method build() class JQMsgBar
  
  wiHttpSend("$("+ASPAS_D+"<div id='" + ::FObjID + "'></div>"+ASPAS_D+")")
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
method doRefresh() class JQMsgBar
	wiHttpSend("$('#" + ::FObjID + "').html('" + ::getMsg() + "')")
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
method _new() class JQMsgBar

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _JQMsgBar()
	if .F.
	_JQMsgBar()
	endif
return