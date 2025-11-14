// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte   : MVCTreeItem - Widget Panel
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                         | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | BI Team                       | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCTreeItem
Componente visual Panel

@author    3510 - BI Team
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCTreeItem from MVCContainer
	
	data FWidget
	data FNodes

	method MVCTreeItem() constructor
	method _endMVCTreeItem()
	method _new()

	method doRender()
  method initRender()
	
	method addNode()
  method setWidGet()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCTreeItem
Cria uma nova instância de MVCTreeItem

@param       oOwner objeto pai
@param       oContainer container
@author      3510 - BI Team
@version     P11
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCTreeItem( cName ) class MVCTreeItem

	paramtype 0 var cName as character

	::MVCContainer( cName )
	aAdd( ::FClassesName, "MVCTREEITEM" )

	::FNodes   := nil

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCTreeItem
Finaliza a instância de MVCTreeItem

@author      3510 - BI Team
@version    P11
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCTreeItem() class MVCTreeItem

	release object ::FWidShow
	release object ::FNodes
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
method initRender() class MVCTreeItem

	if isNull(::FRender)
		::FRender := ::getFactory():newTreeItem(self)
	endif

return

method doRender() class MVCTreeItem

	::getWidShow():applyAlign()

	::getRender():render()

	::getWidShow():render()

return

method addNode(aoWidGet) class MVCTreeItem 

	if isNull(::FNodes)
		::FNodes := ::getWidMap():newTreeNode()	
		::FNodes:setParent(self)
	endif
	::FNodes:addWidGet(aoWidGet)	

return

method setWidGet(aoWidGet) class MVCTreeItem

	aoWidGet:setParent(self)
	aoWidGet:setOrder(1)
	::FWidget := aoWidGet 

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
method _new() class MVCTreeItem

return


// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCTreeItem()
	if .F.
		_MVCTreeItem()
	endif
return