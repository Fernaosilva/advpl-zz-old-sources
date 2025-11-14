// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : ADVListBox - Definição básica da classe de componentes ADVPL (container)
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVListBox
Classe base que representa um componente visual container ADVPL

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class ADVListBox from ADVWidget
   data FBrowse
   data FSetItem
   data FEmptyRow
   data FLayer

   data FValueDisp

   //Construtor
   method ADVListBox() constructor

   //Destrutor
   method _endADVListBox()
   
   method doRefresh()
   method initControl() 
   method doChangeValue()
   method doChangeMark()

   method getValue()
   method setValue()
   
   method getDataRow()
   method browseItem()
   method listItem()
   
   method doRender()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVListBox
Cria uma nova instância de ADVListBox

@param     oOwner objeto pai
@param     cCaption título da janela
@param     nTop coordenada vertical superior
@param     nLeft coordenada horizontal esquerda
@param     nWidth largura da janela
@param     nHeight altura da janela
@param     oContainer objeto container
@author    0000 - BI TEAM            
@version   P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method ADVListBox(aoRendered) class ADVListBox

   paramtype 0 var aoRendered as object
   
   ::ADVWidget(aoRendered)
   aAdd(::FClassesName, "ADVLISTBOX")

   ::FValueDisp := ""

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endADVListBox
Destrói o objeto

@author		0000 - BI TEAM            
@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endADVListBox() class ADVListBox

   ::_endADVWidget()

return

// --------------------------------------------------------------------------------------     
method getValue() class ADVListBox
	local aItems := ::fRendered:getItems()
	local oControl := ::getControl()
	local cValue := ""

  if len( aItems ) > 0 .and. oControl:nAt > 0
		if valtype( aItems[1] ) == "A"
			cValue := aItems[oControl:nAt][1]
			::fValueDisp := aItems[oControl:nAt][2]
		else
			cValue := aItems[oControl:nAt]
			::fValueDisp := aItems[oControl:nAt]
		endif
	else
		cValue := ""
		::fValueDisp := ""
	endif
	
return cValue

// --------------------------------------------------------------------------------------
method setValue(axValue) class ADVListBox
	local nPos := 0
	local aItems := ::fRendered:getItems()
	
	nPos := aScan( aItems, {|x| iif( valtype(x) == "A", x[1] == axValue, x == axValue ) } )
	if nPos == 0 .and. empty(axValue)
		nPos := 1
	endif
		
	if nPos > 0
		if valtype( aItems[nPos] ) == "A"
			::FValueDisp := aItems[nPos][2]
		else
			::FValueDisp := aItems[nPos]
		endif
		
		::getControl():select( nPos )
    ::refresh()
	else
		RAISE NOT FOUND
	endif
		

return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRender
Método que força a atualização do objeto

@author    0000 - BI TEAM            
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRender() class ADVListBox
   local oRendered := ::getRendered(), aHeaders
   local oControl := ::getControl()
   local aItems := {}, xAux

   oControl:bWhen := {|| iif( len( ::getRendered:getItems() ) > 0, .T., .F.)}
   eval(::FSetItem, oRendered:getItems())
   xAux := ::FRendered:getValue()
   
   if !empty(xAux)
     ::setValue( xAux )
   endif
   
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} initControl
Inicializa o controle 

@author    0000 - BI TEAM            
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initControl() class ADVListBox
  local oRendered := ::getRendered()
  local aHeaders := oRendered:getHeaders()
  local aAuxHeaders, aWidth
  local oOk, oNo

  if valType(aHeaders) == "A"
    ::FBrowse := .t.

    if oRendered:getCanMark()
      aAuxHeaders := { " " }
      aEval(aHeaders, { |x| aAdd(aAuxHeaders, x) })
    else
      aAuxHeaders := aHeaders
    endif  
    aWidth := {}
    ::FEmptyRow := {}
    aEval(aAuxHeaders, { |x| aAdd(aWidth, len(x) * 10 ), ;
                             aAdd(::FEmptyRow, "" ) })
    ::FEmptyRow[1] := .F.  
                           
    ::FControl := TWBrowse():New( 01 , 01, 260,184,, aAuxHeaders, aWidth,;
                              oRendered:getParent():getRender():getControl(),,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )
    
    ::FSetItem := { |a| ::browseItem(a) }
    ::FControl:bLine := {|| ::getDataRow(::FControl:nAt) }

    // Troca a imagem no duplo click do mouse
    if oRendered:getCanMark()
      ::FControl:bLDblClick := {|| ::doChangeMark(::FControl:nAt) }
    endif
    
  else              
    ::FBrowse := .f.
    ::FControl := TListBox():Create( oRendered:getParent():getRender():getControl() )
    ::FSetItem := { |a| ::listItem(a) }
    ::FControl:bsetGet := { |x| iif( pCount() == 0, ::FValueDisp, ::doChangeValue(x) ) }
  endif

return

method doChangeMark(anRow) class ADVListBox
  local aTarget := ::FControl:aArray[anRow]
  local aItems := ::FRendered:getItems()
  local nIndex := ascan(aItems, { |x| x[1] == aTarget[2] })
  local aSelect := ::FRendered:getVO():getArray()
  local nPos
  
  if ::FControl:aArray[::FControl:nAt][1]
    nPos := ascan(aSelect, { |x| x == nIndex })
    aDel(aSelect, nPos)
    aSize(aSelect, len(aSelect)-1)
  endif  
  
  ::FControl:aArray[::FControl:nAt][1] := !::FControl:aArray[::FControl:nAt][1]
  ::FControl:DrawSelect()

  if ::FControl:aArray[::FControl:nAt][1]
    aAdd(aSelect, nIndex)
  endif  

  ::FRendered:doCustomDblClick(::FControl:aArray[::FControl:nAt])

return  
                                   
method doChangeValue(xNewValue) class ADVListBox
  local xOldValue

  xOldValue := ::FRendered:getValue()
  ::FValueDisp := xNewValue
  ::FRendered:setValue( ::getValue() )

  //TODO: verificar melhor local para disparo do evento change
  ::FRendered:doChangeValue(xOldValue, ::getValue())

return 

method getDataRow(anRow) class ADVListBox
	local oControl := ::getControl()
	local oRendered := ::getRendered()
	local aItems := oControl:aArray
	local aRet
	  
	if anRow > len(aItems)
	  aRet := aClone(::FEmptyRow)
  else
		aRet := aClone(aItems[anRow])
	endif

	oRendered:doCustomDataRow(aRet)

  if oRendered:getCanMark()
    if valType(aRet[1]) == "L"
	  	aRet[1] := iif(aRet[1], oRendered:getImgOk(), oRendered:getImgNo())
  	endif
  endif
    
return aRet
      
method doRefresh() class ADVListBox

  eval(::FSetItem, ::getRendered():getItems())

return 

method browseItem(aaItems) class ADVListBox
  local oControl := ::getControl()
  local oRendered := ::getRendered()
  local bLine := oControl:bLine
  local aAux := {}, nPos
  local aSelect := ::FRendered:getVO():getArray()
  
  oControl:reset()
  if oRendered:getCanMark()
    aEval(aaItems, {|x,i| y := aClone(x), ;
                          aSize(y, len(y)+1), ;
                          aIns(y, 1), ;                 
                          nPos := i,;
                          y[1] := ascan(aSelect, {|x| x == nPos}) > 0,;
                          aAdd(aAux, y) })
    oControl:setArray(aAux)                             
  else
    oControl:setArray(aaItems)
  endif  
  
  oControl:bLine := bLine

return

method listItem(aaItems) class ADVListBox
  local aItemsAux := {}
  local oControl := ::getControl()
     
  aEval( aaItems, { |x| aAdd(aItemsAux, iif( valtype(x) == "A", x[2], x ) ) } )

  oControl:reset()
  oControl:setArray(aItemsAux)
  
return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _ADVListBox()
   if .F.
      _ADVListBox()
   endif
return