// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : JQUERY
// Fonte  : JQPanel - Definição classe de JQPanel
// ---------+-----------------------+----------------------------------------------------
// Data	 | Autor					 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido	 | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQPanel
Definição classe de JQPanel

@author		0548-Alan Cândido
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class JQPanel from JQObject
	data nScroll
	data lWithTagForm
	
	//Construtor
	method JQPanel() constructor
	method _new() constructor

	//Destrutor
	method _endJQPanel()
  method build()  
  method doRefresh()
  method getSelector()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQPanel
Cria uma nova instância de JQPanel

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method JQPanel(aoHtmOwner) class JQPanel
	
	::JQObject(aoHtmOwner)
	aAdd(::FClassesName, "JQPANEL")
  ::lWithTagForm := .F.
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endJQPanel
Finaliza a instância de JQPanel

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endJQPanel() class JQPanel
	
	::_endJQObject()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} build
Envia o código de construção

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method build() class JQPanel
  local cHtml := ""

	if ::lWithTagForm
    cHtml += "$("+ASPAS_D+"<div id='" + wiStr2Js( ::FObjID ) + "_EXT'>"
    cHtml += "  <form style='position:absolute;width:100%;height:100%;margin:0px;padding:0px;' id='" + ::FObjID + "_FORM'>"   
    cHtml += "    <input type='hidden' id='_form' name='_form' value='" + ::FName + "'>"   
    cHtml += "    <input type='hidden' id='_controller' name='_controller' value='"+::FIDController+"'>"   
		cHtml += "    <div id='" + ::FObjID + "' style='position:absolute;width:100%;height:100%'></div>"  
    cHtml += "  </form>"
    cHtml += "</div>"+ASPAS_D+")"
    cHtml += " .appendTo('#" + wiStr2Js( ::getParentControl():FObjID ) +"')"
    cHtml += " .addClass('wi-" + lower( wiStr2Js( ::className() ) ) +"')"
  else
    cHtml += "$("+ASPAS_D+"<div id='" + wiStr2Js( ::FObjID ) + "'></div>"+ASPAS_D+")"
    cHtml += " .appendTo('#" + wiStr2Js( ::getParentControl():FObjID ) +"')"
    cHtml += " .addClass('wi-" + lower( wiStr2Js( ::className() ) ) +"')"
  endif

  wiHttpSend(cHtml)

  _Super:build()

return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Atualização do objeto

@version	P11
@since		01/12/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class JQPanel
  
	wiHttpSend("$('#" + ::FObjID +"')")

  	do case 
		case ::nScroll == SCROLL_AUTO
			wiHttpSend(" .css('overflow','auto')")
		case ::nScroll == SCROLL_SHOW			 
			wiHttpSend(" .css('overflow','scroll')")
		case ::nScroll == SCROLL_HIDDEN
			wiHttpSend(" .css('overflow','hidden')")
		case ::nScroll == SCROLL_NONE
			wiHttpSend(" .css('overflow','')")
	end	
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
method _new() class JQPanel

return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Retorna objeto DOM
		
@return		String
@version		P11
@since		02/12/2009
/*/
//-------------------------------------------------------------------------------------
method getSelector() class JQPanel 
	
return iif(::lWithTagForm, "$('#" + ::FObjID + "_EXT')", "$('#" + ::FObjID + "')")

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _JQPanel()
	if .F.
		_JQPanel()
	endif
return