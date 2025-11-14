// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : JQUERY
// Fonte	: JQLayPanel - Definição classe de JQLayPanel
// ---------+-----------------------+----------------------------------------------------
// Data		| Autor						| Descricao
// ---------+-----------------------+----------------------------------------------------
// 09.11.09 | 0000 - BI Team			| FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQLayPanel
Definição classe de JQLayPanel

@author		0000 - BI Team
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class JQLayPanel from JQObject
	data nPosition 
	
	//Construtor
	method JQLayPanel() constructor
	method _new() constructor

	//Destrutor
	method _endJQLayPanel()
	method build() 
	method doRefresh()
endclass
                   
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQLayPanel
Cria uma nova instância de JQLayPanel

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method JQLayPanel(aoHtmOwner) class JQLayPanel

	::JQObject(aoHtmOwner)
	aAdd(::FClassesName, "JQLAYPANEL")
	::lAlignJQ := .F.

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endJQLayPanel
Finaliza a instância de JQLayPanel

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endJQLayPanel() class JQLayPanel

	::_endJQObject()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} build
Envia o código de construção

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method build() class JQLayPanel
	local cPos := ""

	do case
		case  LAYER_LAYOUT_CENTER == ::nPosition 	//1
			cPos := "ui-layout-center"
		case  LAYER_LAYOUT_NORTH == ::nPosition 	//2
			cPos := "ui-layout-north"		
		case  LAYER_LAYOUT_SOUTH == ::nPosition 	//3
			cPos := "ui-layout-south"		
		case  LAYER_LAYOUT_EAST == ::nPosition 		//4
			cPos := "ui-layout-east"		
		case  LAYER_LAYOUT_WEST == ::nPosition 		//5
			cPos := "ui-layout-west"		
	end case	
	
	
	wiHttpSend("$("+ASPAS_D+"<div id='" + wiStr2Js( ::FObjID ) + "'></div>"+ASPAS_D+")")
	wiHttpSend(" .appendTo('#" + wiStr2Js( ::getParentControl():FObjID ) +"')")
	wiHttpSend(" .addClass('wi-" + lower( wiStr2Js( ::className() ) ) +"')")
	wiHttpSend(" .addClass('" + cPos + "')")

	::FResizable := .F.

	_Super:build()

return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Atualização do objeto

@version	P11
@since		01/12/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class JQLayPanel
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
method _new() class JQLayPanel

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _JQLayPanel()
	if .F.
		_JQLayPanel()
	endif
return