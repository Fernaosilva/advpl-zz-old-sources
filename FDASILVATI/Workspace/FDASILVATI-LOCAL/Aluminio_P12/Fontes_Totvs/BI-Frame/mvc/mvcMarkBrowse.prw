// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : MVCMarkBrowse - Widget ListBox
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCMarkBrowse
Componente visual MarkBrowse

@author		0000 - BI TEAM            
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCMarkBrowse from MVCPanel
//  data FCaption
  data FFilter
  data FBrowse
  data FUpdate
  data FOldList

  data ShowFilter as property

	//Construtor
	method MVCMarkBrowse() constructor 
	method _new() constructor

	//Destrutor
	method _endMVCMarkBrowse()
	
	//Métodos
  method add()
  method remove()
  method count()
  method setItems()
  method getItems()
  method getValue()
  method setValue()
  method getHeaders()
  method setHeaders()
  method doChangeValue()
  method setVO()
  method getVO()
  method clearItems()
  method beginUpdate()
  method endUpdate()
//  method setCaption()
//  method getCaption()

  method applyFilter()
  method getSelecteds()

  method getImgOk()
  method getImgNo()
  method doRefresh()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCMarkBrowse
Cria uma nova instância de MVCMarkBrowse

@param     cName Nome do widget

@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCMarkBrowse(cName) class MVCMarkBrowse

	paramtype 0 var cName    as character

	::MVCPanel(cName)
	aAdd( ::FClassesName, "MVCMARKBROWSE" )

  ::FWidShow := MVCWidgetsShow():MVCWidgetsShow()
  ::FAutoMap := .F.

  ::FShowFilter := .t.

//  ::FCaption := MVCGroup():MVCGroup( "_LBL_" + cName)
//  ::FCaption:setParent( self )
//  ::FCaption:setAlign(VW_ALIGN_ALLCLIENT)
  
  ::FFilter := MVCLblTextBox():MVCLblTextBox( "_TXT_" + cName, { "C", 30, 0 } )
  ::FFilter:setParent(self)
  ::FFilter:setAlign(VW_ALIGN_TOP)
  ::FFilter:setLblAlign( VW_ALIGN_LEFT )
  ::FFilter:setCaption("Seleção")
  ::FFilter:setVO(BIFWValueObj():BIFWValueObj("filter"))
  ::FFilter:setValue(space(30))
  ::FFilter:addEvent(EV_LOST_FOCUS, {|e,ctx| ctx:applyFilter(e)}, self)

  ::FBrowse := MVCListBox():MVCListBox( "_LST_" + cName, .t. )
  ::FBrowse:setParent(self)
  ::FBrowse:setAlign(VW_ALIGN_ALLCLIENT)
  ::FBrowse:setCanMark(.t.)
  ::FBrowse:addEvent(EV_CUSTOM_ROW_DATA, {|e, ctx| ctx:event(EV_CUSTOM_ROW_DATA, e:getParam()) }, self)
  ::FBrowse:addEvent(EV_CUSTOM_DBL_CLICK, {|e, ctx| ctx:event(EV_CUSTOM_DBL_CLICK, e:getParam()) }, self)
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCMarkBrowse
Destrói o objeto

@author		0000 - BI TEAM            
@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCMarkBrowse() class MVCMarkBrowse

   release object ::FBrowse
	::_endMVCPanel()
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} add
Adiciona um novo item na lista

@param     xItem valor a ser adicionado
@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method add( xItem ) class MVCMarkBrowse

  ::FBrowse:add(xItem)
    
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} remove
Remove um item da lista

@param     xId Chave
@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method remove( xId ) class MVCMarkBrowse

  ::FBrowse:remove(xId)
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} count
Retorna a quantidade de itens na lista

@return    quantidade de itens na lista
@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method count() class MVCMarkBrowse

return ::FBrowse:count()

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setItems
Define a lista de dados

@param     aaItems array com os dados
@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method setItems( aaItems ) class MVCMarkBrowse

  ::FBrowse:setItems( aaItems )
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getItems
Retorna a lista de itens

@return    array com os dados da lista
@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method getItems() class MVCMarkBrowse

return ::FBrowse:getItems()

//-------------------------------------------------------------------------------------
method getValue() class MVCMarkBrowse

return ::FBrowse:getValue()

//-------------------------------------------------------------------------------------
method setValue(axValue) class MVCMarkBrowse

   ::FBrowse:setValue( axValue )
  
return

//-------------------------------------------------------------------------------------
method getHeaders() class MVCMarkBrowse

return ::FBrowse:getHeaders()

//-------------------------------------------------------------------------------------
method setHeaders(aaValue) class MVCMarkBrowse

  ::FBrowse:setHeaders(aaValue)
  
return
    
//-------------------------------------------------------------------------------------
method doChangeValue(xOldValue, xNewValue) class MVCMarkBrowse

  if !(xOldValue == xNewValue)
    ::event(EV_CHANGE_VALUE, { xOldValue, xNewValue })
  endif  
   
return 

// --------------------------------------------------------------------------------------
method setVO(aoVO) class MVCMarkBrowse

  ::FBrowse:setVO(aoVO)

return

// --------------------------------------------------------------------------------------
method getVO() class MVCMarkBrowse

return ::FBrowse:getVO()
      
// --------------------------------------------------------------------------------------
method clearItems() class MVCMarkBrowse

  ::FBrowse:clearItems()
  ::FBrowse:getVO():setArray({})
  ::refresh()
  
return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Atualiza as propriedades do objeto atual

@author    0000 - BI Team
@version   P11 
@since	   18/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class MVCMarkBrowse

  _Super:doRefresh()
    
  ::FBrowse:getVO():setArray( aClone(::FBrowse:getVO():getArray()))
  ::FBrowse:refresh()

return

// --------------------------------------------------------------------------------------
method beginUpdate() class MVCMarkBrowse

  ::FBrowse:beginUpdate()
  
return

// --------------------------------------------------------------------------------------
method endUpdate() class MVCMarkBrowse

  ::FBrowse:endUpdate()
  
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
method _new() class MVCMarkBrowse

return

/*
method setCaption(acValue) class MVCMarkBrowse

//  ::FCaption:setCaption(acValue)

return

method getCaption() class MVCMarkBrowse

return ::FCaption:getCaption()
*/

method applyFilter(aoEvent) class MVCMarkBrowse 
  local oSrcObj := aoEvent:getSourceObject()
  local cTarget := alltrim(oSrcObj:getValue())
  local oBrowse := ::FBrowse
  local nInd, nLen
  local aAux, nInd2, nLen2

  if empty(cTarget)
    if !isNull(::FOldList)
      oBrowse:setItems(::FOldList)
      ::FOldList := nil
    endif
  else
    if isNull(::FOldList)
      ::FOldList := aClone(oBrowse:getItems())
    endif
    oBrowse:beginUpdate()
    oBrowse:clearItems()
    nLen := len(::FOldList)
    for nInd := 1 to nLen    
      aAux := aClone(::FOldList[nInd])
      nLen2 := len(aAux) 
      for nInd2 := 1 to nLen2
        if valType(aAux[nInd2]) == "C"
          if cTarget $ aAux[nInd2]
            oBrowse:add(aAux)
          endif
        endif    
      next
    next
    oBrowse:endUpdate()
  endif
  
return 
      
method getSelecteds() class MVCMarkBrowse
  
return ::FBrowse:getVO():getArray()

method getImgOk() class MVCMarkBrowse

return ::FBrowse:getImgOk()

method getImgNo() class MVCMarkBrowse

return ::FBrowse:getImgNo()

method getShowFilter() class MVCMarkBrowse

return ::FShowFilter

method setShowFilter(alValue) class MVCMarkBrowse
                          
  if !(::FShowFilter == alValue)
    ::FShowFilter := alValue
    ::FFilter:setVisible(alValue)
    ::refresh()
  endif
    
return 

  
// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCMarkBrowse()
	if .F.
    	_MVCMarkBrowse()
	endif
return