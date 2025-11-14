// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : JQUERY
// Fonte  : JQGroup - Definição classe de JQGroup
// ---------+-----------------------+----------------------------------------------------
// Data	 | Autor					 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido	 | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"               

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQGroup
Definição classe de JQGroup

@author		0548-Alan Cândido
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class JQGroup from JQObject
	data nScroll
	data cCaption
	
	//Construtor
	method JQGroup() constructor
	method _new() constructor

	//Destrutor
	method _endJQGroup()
	method build()  
	method doRefresh()
	method getSelector()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQGroup
Cria uma nova instância de JQGroup

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method JQGroup(aoHtmOwner) class JQGroup
	
	::JQObject(aoHtmOwner)
	aAdd(::FClassesName, "JQGROUP")

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endJQGroup
Finaliza a instância de JQGroup

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endJQGroup class JQGroup
	
	::_endJQObject()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} build
Envia o código de construção

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method build() class JQGroup

  wiHttpSend( "$(" + ASPAS_D + "<fieldset id='" + ::FObjID + "_EXT'><legend id='" + ::FObjID + "_title'></legend><div id='" + ::FObjID + "' style='position:absolute;top:0px;bottom:10px;left:0px;right:0px;overflow:auto;'></div></fieldset>" + ASPAS_D + ")" )
  wiHttpSend(" .appendTo('#" + ::getParentControl():FObjID +"')")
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
method doRefresh() class JQGroup
	local cDom := ""
	
	cDom := "$('#" + ::FObjID +"')"

  	do case 
		case ::nScroll == SCROLL_AUTO
			wiHttpSend( cDom + ".css('overflow','auto')" )
		case ::nScroll == SCROLL_SHOW			 
			wiHttpSend( cDom + ".css('overflow','scroll')" )
		case ::nScroll == SCROLL_HIDDEN
			wiHttpSend( cDom + ".css('overflow','hidden')" )
		case ::nScroll == SCROLL_NONE
			wiHttpSend( cDom + ".css('overflow','')" )
	end	                                          

	cDom := "$('#" + ::FObjID +"_title')"
 	wiHttpSend( cDom + ".html('" + wiStr2Js( ::cCaption ) + "')" )
	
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
method _new() class JQGroup

return



//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Retorna objeto DOM
		
@return		String
@version		P11
@since		02/12/2009
/*/
//-------------------------------------------------------------------------------------
method getSelector() class JQGroup 
	
return "$('#" + ::FObjID + "_EXT')"



// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _JQGroup()
	if .F.
		_JQGroup()
	endif
return