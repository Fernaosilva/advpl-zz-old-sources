// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte   : MVCTreeNode - Widget Panel
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                         | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | BI Team                       | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCTreeNode
Componente visual Panel

@author    3510 - BI Team
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCTreeNode from MVCContainer

	method MVCTreeNode() constructor
	method _endMVCTreeNode()
	method _new()

	method doRender()
	method addWidget()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCTreeNode
Cria uma nova instância de MVCTreeNode

@param       oOwner objeto pai
@param       oContainer container
@author      3510 - BI Team
@version     P11
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCTreeNode( cName ) class MVCTreeNode

	paramtype 0 var cName as character

	::MVCContainer( cName )
	aAdd( ::FClassesName, "MVCTREENODE" )

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCTreeNode
Finaliza a instância de MVCTreeNode

@author      3510 - BI Team
@version    P11
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCTreeNode() class MVCTreeNode

	::_endMVCContainer()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} render
Método para renderização do objeto

@author      3510 - BI Team
@version    P11
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRender() class MVCTreeNode

	::getWidShow():applyAlign()

	if isNull(::FRender)
		::FRender := ::getFactory():newTreeNode(self)
	endif
	::FRender:render()

	::getWidShow():render()

return

method addWidget(aoWidget) class MVCTreeNode

	aoWidget:setParent(self)

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _new
Inicializa uma nova instância do objeto para efetuar a deserealização.
NÃO UTILIZA-LA PARA INSTANCIAR UM OBJETO.

@author		0000 - BI Team
@version	P11 
@since		26/11/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method _new() class MVCTreeNode

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCTreeNode()

	if .F.
		_MVCTreeNode()
	endif

return