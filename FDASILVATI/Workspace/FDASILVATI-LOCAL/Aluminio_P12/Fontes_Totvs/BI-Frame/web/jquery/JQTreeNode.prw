// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : JQUERY
// Fonte	: JQTreeNode - Definição classe de JQTreeNode
// ---------+-----------------------+----------------------------------------------------
// Data		| Autor						| Descricao
// ---------+-----------------------+----------------------------------------------------
// 09.11.09 | 0000 - BI Team			| FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQTreeNode
Definição classe de JQTreeNode

@author		0000 - BI Team
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class JQTreeNode from JQObject
	data nPosition 
	
	//Construtor
	method JQTreeNode() constructor
	method _new() constructor

	//Destrutor
	method _endJQTreeNode()
	method build() 

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQTreeNode
Cria uma nova instância de JQTreeNode

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method JQTreeNode(aoHtmOwner) class JQTreeNode

	::JQObject(aoHtmOwner)
	aAdd(::FClassesName, "JQTREENODE")
	::lAlignJQ := .F.
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endJQTreeNode
Finaliza a instância de JQTreeNode

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endJQTreeNode() class JQTreeNode

	::_endJQObject()

return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} build
Envia o código de construção

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method build() class JQTreeNode
	
	wiHttpSend("$("+ASPAS_D+"<ul id='" + wiStr2Js( ::FObjID ) + "'></ul>"+ASPAS_D+")")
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
method _new() class JQTreeNode

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _JQTreeNode()
	if .F.
		_JQTreeNode()
	endif
return