// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : MVCTree - Definição básica da classe de componentes visuais Tree
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCTree
Classe base que representa um componente visual Tree

@author		0000 - BI TEAM            
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCTree from MVCContainer
	
	data FCntUpdate
	data FSaveNode

	data items			as property
	data currentItem	as property

	//Construtor
	method MVCTree() constructor
	method _new() constructor

	//Destrutor
	method _endMVCTree()

	//Métodos
	method addItem()
	method removeItem()
	method selectItem()
	method clearItems()

	method getItemCount()

	method doRender()
  method initRender()

  method setNeedProc()
  method getNeedProc()

	method beginUpdate()
	method endUpdate()

	method doChange()
	
	method doRefresh()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCTree
Cria uma nova instância de MVCTree

@param     cName nome do widget
@param     oOwner objeto pai
@param     oWidget container
@author    0000 - BI TEAM            
@version   P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCTree( cName ) class MVCTree
	paramtype 0 var cName as character

	::MVCContainer(cName)
	aAdd(::FClassesName, "MVCTREE" )
	
	::FItems := {}
	::fCurrentItem := nil
	::FCntUpdate := 0

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCTree
Destrói o objeto

@author		0000 - BI TEAM            
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCTree() class MVCTree

	::FItems := nil
	::_endMVCContainer()
	

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addItem
Adiciona um novo item na lista da Tree

@param     anId Código único do item
@param     acDesc Descrição
@param     anIdPai Código do item pai
@param     acImgOpen Nome da imagem para o nó aberto
@param     acImgClose Nome da imagem para o nó fechado
@author    0000 - BI TEAM            
@version   P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method addItem( anId, acDesc, anIdPai, acImgOpen, acImgClose,aoItem ) class MVCTree
	local oItemParent	:= self
	local nPos := 0
	local oTreeItem := nil
	
	default aoItem 		:= nil

	paramtype 1 var acDesc 		as character
	paramtype 3 var acImgOpen	as character optional
	paramtype 4 var acImgClose	as character optional

	//Verificar se ID é único
 	nPos := aScan( ::FItems, {|x| x[1] == anId} )
	if nPos > 0
		RAISE DUPLICATE OBJECT
		return
	endif

	//Se for informado pai, verificar se existe no array
	if !valtype( anIdPai ) == "U" .and. !(anIdPai == anId)
		nPos := aScan( ::FItems, {|x| x[1] == anIdPai} )

		if nPos == 0
			RAISE NOT FOUND
		else
			oItemParent := ::FItems[nPos,6]
		endif
	else
		anIdPai := anID
	endif

	if !isNull(aoItem)

		oTreeItem := ::getWidMap():newTreeItem()

		oTreeItem:setWidget(aoItem)
		
		if oItemParent == self
			oTreeItem:setParent(self)
		else
			oItemParent:addNode(oTreeItem)
		endif

	endif

	//Se passar nas validações, adicionar item no array
	aAdd( ::FItems, {anId, anIdPai, acDesc, acImgOpen, acImgClose, oTreeItem , .t. /*needProc*/} )

	if ::FCntUpdate == 0
		//Posiciona no novo item
	  if !isNull(::FRender)
      ::render()
	  endif
	  ::selectItem( anId )
	endif

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} removeItem
Remove um item da lista do Tree

@param     anId Código do item
@author    0000 - BI TEAM            
@version   P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method removeItem( anId ) class MVCTree
	local nPos := 0

	nPos := aScan( ::fItems, {|x| x[1] == anId} )
	if nPos > 0
		aDel( ::fItems, nPos )
		aSize( ::fItems, len( ::fItems ) - 1 )

		while .T.
			nPos := aScan( ::fItems, {|x| x[2] == anId} )

			if nPos > 0
				::removeItem( ::fItems[nPos][1] )
			else
				EXIT
			endif
		enddo
	else
		// TODO: Tratamento de erro de objeto não encontrado
		RAISE NOT FOUND
	endif

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} clearItems
Remove todos os itens da lista

@param
@author    0000 - BI TEAM
@version   P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method clearItems() class MVCTree
	local nLen := ::getWidMap():widgetCount()
	local nInd := 0
	local oWidget := nil
	
	::FItems := {}
	
	for nInd := 1 to nLen
		oWidget := ::getWidMap():childByPos( nInd )
		oWidget:setParent(nil)
	next

	for nInd := nLen to 1 step -1
		oWidget := ::getWidMap():childByPos( nInd )
		::getWidMap():removeChild( oWidget )
	next


return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} selectItem
Posiciona em um item da lista do Tree

@param     anId Código do item
@author    0000 - BI TEAM            
@version   P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method selectItem( anId ) class MVCTree

	if !( anId == ::fCurrentItem)
		if aScan( ::fItems, {|x| x[1] == anId} ) > 0
			::fCurrentItem := anId
		else
			// TODO: Tratamento de erro de objeto não encontrado
			RAISE NOT FOUND
		endif
	endif
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getCurrentItem
Retorna o código do item selecionado na Tree

@return    nId Código do item
@author    0000 - BI TEAM            
@version   P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method getCurrentItem() class MVCTree

return ::fCurrentItem

method setCurrentItem(axValue) class MVCTree

	if isNull(::FCurrentItem) .or. !(::FCurrentItem == axValue)
	  ::FCurrentItem := axValue
	  if !isNull(::FRender)
		 ::FRender:treeSeek(axValue)
	  endif
	  if ::FCntUpdate == 0
		 ::doChange()
	  endif
	endif

return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getItems
Retorna um array com os itens atuais na Tree

@return    aItems Array de itens no formato {[ID],[IDPAI],[DESCRICAO]},{...}...
@author    0000 - BI TEAM            
@version   P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method getItems() class MVCTree
return ::fItems

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getItemCount
Retorna a quantidade de itens na lista da Tree

@return    nCount Quantidade de itens
@author    0000 - BI TEAM            
@version   P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method getItemCount() class MVCTree
return len( ::fItems )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} render
Método para renderização do objeto

@author    0000 - BI TEAM            
@version   P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initRender() class MVCTree

	if isNull(::FRender)
	  ::FRender := ::getFactory():newTree(self)
	endif

return
method doRender() class MVCTree
    
  if !isNull(::getWidShow())
  	::getWidShow():applyAlign()
	endif
	
	::getRender():render()


  if !isNull(::getWidShow())
	  ::getWidShow():render()    
  endif
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} beginUpdate

@author    0000 - BI TEAM            
@version   P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method beginUpdate() class MVCTree

  ::FCntUpdate++
  if ::FCntUpdate == 1
	  ::FSaveNode := ::getCurrentItem()
  endif
  
return

method endUpdate() class MVCTree

  ::FCntUpdate--
  if ::FCntUpdate < 1
    ::refresh() 
    ::FCntUpdate := 0
  	::FSaveNode := nil
  endif  

return

method doRefresh() class MVCTree
                
  if !isNull(::FSaveNode)
	  ::getRender():treeSeek(::FSaveNode)
	endif
	
return
	  

method doChange() class MVCTree

	::event(EV_CHANGE_VALUE, ::getCurrentItem())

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
method _new() class MVCTree

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setNeedProc
Ajusta a necessidade de processamento

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method setNeedProc(axNodeID, alValue) class MVCTree
  local nPos

	//Verificar se ID é único
 	nPos := aScan( ::fItems, {|x| x[1] == axNodeID} )
	if nPos > 0
    ::fItems[nPos, 7] := alValue
	endif
return

method getNeedProc(axNodeID) class MVCTree
  local lRet := .t.
  
 	nPos := aScan( ::fItems, {|x| x[1] == axNodeID} )
	if nPos > 0
    lRet := ::fItems[nPos, 7]
	endif
  
return lRet

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCTree()
	if .F.
	  	_MVCTree()
	endif
return