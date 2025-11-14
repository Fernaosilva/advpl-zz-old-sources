// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : JQUERY
// Fonte	: JQTree - Definição classe de JQTree
// ---------+-----------------------+----------------------------------------------------
// Data		| Autor						| Descricao
// ---------+-----------------------+----------------------------------------------------
// 09.11.09 | 0000 - BI Team			| FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQTree
Definição classe de JQTree

@author		0000 - BI Team
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class JQTree from JQObject
	data aItens
	
	//Construtor
	method JQTree() constructor
	method _new() constructor

	//Destrutor
	method _endJQTree()
	method build()
	method buildHtml(aItens,nIdPai)
	method afterBuild() 

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQTree
Cria uma nova instância de JQTree

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method JQTree(aoHtmOwner) class JQTree

	::JQObject(aoHtmOwner)
	aAdd(::FClassesName, "JQTREE")
	::aItens := {}
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endJQTree
Finaliza a instância de JQTree

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endJQTree() class JQTree

	::aItens := nil
	::_endJQObject()
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} build
Envia o código de construção

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method build() class JQTree
	local cHtml := ""

	cHtml +="<ul id='" + wiStr2Js( ::FObjID ) +"'>"
	cHtml +="</ul>"

	wiHttpSend('$("' + cHtml +'")')
	wiHttpSend(" .appendTo('#" + wiStr2Js( ::getParentControl():FObjID ) +"')")
	wiHttpSend(" .addClass('wi-" + lower( wiStr2Js( ::className() ) ) +"')")

  	_Super:build()
  	
return




//-------------------------------------------------------------------------------------
/*/{Protheus.doc} build
Envia o código de construção após o render

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method afterBuild(oHtm) class JQTree	
	wiHttpSend("$('#" + wiStr2Js( ::FObjID ) +" li > div').removeClass('pos-abs').css('position','relative')")	
	wiHttpSend("$('#" + wiStr2Js( ::FObjID ) +"').treeview()")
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
method _new() class JQTree

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _JQTree()
	if .F.
		_JQTree()
	endif
return