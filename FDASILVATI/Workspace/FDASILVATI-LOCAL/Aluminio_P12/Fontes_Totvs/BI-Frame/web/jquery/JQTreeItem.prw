// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : JQUERY
// Fonte	: JQTreeItem - Definição classe de JQTreeItem
// ---------+-----------------------+----------------------------------------------------
// Data		| Autor						| Descricao
// ---------+-----------------------+----------------------------------------------------
// 09.11.09 | 0000 - BI Team			| FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQTreeItem
Definição classe de JQTreeItem

@author		0000 - BI Team
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class JQTreeItem from JQObject
	data nPosition 
	
	//Construtor
	method JQTreeItem() constructor
	method _new() constructor

	//Destrutor
	method _endJQTreeItem()
	method build() 

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQTreeItem
Cria uma nova instância de JQTreeItem

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method JQTreeItem(aoHtmOwner) class JQTreeItem

	::JQObject(aoHtmOwner)
	aAdd(::FClassesName, "JQTREEITEM") 
	::lAlignJQ := .F.
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endJQTreeItem
Finaliza a instância de JQTreeItem

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endJQTreeItem class JQTreeItem

	::_JQObject()
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} build
Envia o código de construção

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method build() class JQTreeItem

	wiHttpSend("$("+ASPAS_D+"<li id='" + wiStr2Js( ::FObjID ) + "'></li>"+ASPAS_D+")")
	wiHttpSend(" .appendTo('#" + wiStr2Js( ::getParentControl():FObjID ) +"')")
	wiHttpSend(" .addClass('wi-" + lower( wiStr2Js( ::className() ) ) +"')")

	_Super:build()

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
method _new() class JQTreeItem

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _JQTreeItem()
	if .F.
		_JQTreeItem()
	endif
return