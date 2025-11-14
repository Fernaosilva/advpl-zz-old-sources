// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : MVCLabeled - Widget para agregação de um "caption" com outro widget
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCLabeled
Widget para agregação de um "caption" com outro widget

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCLabeled from MVCPanel
   data FWidget
   data FLabel

   data lblAlign as property

   method MVCLabeled() constructor
	method _new() constructor
   method _endMVCLabeled()
   method initWidget()

   method getCaption()
   method setCaption()

   method getLblWidth()
   method setLblWidth()

   method getLblHeight()
   method setLblHeight()

   method addEvent()
   method setVO()
   method getVO()
 
   method adjIntPos()
   
   method getValue()
   method setValue()
   
   method setEnabled()
   method setReadOnly()

   method doRefresh()

	method addStyle()
	method removeStyle()

	method doAdjWidth()
	method doAdjHeight()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCLabeled
Cria uma nova instância de MVCLabeled

@param       oOwner objeto pai
@param       oContainer container
@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCLabeled( cName, aaParams ) class MVCLabeled

   ::MVCPanel(cName)

   aAdd(::FClassesName, "MVCLABELED" )

   ::FAutoMap := .F.

   ::FWidget := ::initWidget(aaParams)
   ::FLabel := MVCLabel():MVCLabel( "_LBL_" + cName )

   ::FLabel:setHeight( VW_WIDGET_LBL_HEIGHT )
   ::FLabel:setParent( self )

   ::FWidget:setHeight( VW_WIDGET_HEIGHT )
   ::FWidget:setParent( self )

   ::setCaption( cName )

   ::setLblWidth( VW_WIDGET_LBL_WIDTH )

   ::setHeight( (VW_WIDGET_LBL_HEIGHT) + (VW_WIDGET_HEIGHT) + (VW_WIDGET_LBL_ADJ_HEIGHT) )

   ::setLblAlign( VW_LBL_ALIGN )

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCLabeled
Finaliza a instância de MVCLabeled

@author      0000 - BI TEAM            
@version    P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCLabeled() class MVCLabeled

   release object ::FWidget
   release object ::FLabel

   ::_endMVCPanel()

return
      
//-------------------------------------------------------------------------------------
method getLblWidth() class MVCLabeled
   
return ::FLabel:getWidth()

//-------------------------------------------------------------------------------------
method setLblWidth(anValue) class MVCLabeled

   ::FLabel:setWidth(anValue)
   ::adjIntPos()

return

//-------------------------------------------------------------------------------------
method getLblHeight() class MVCLabeled
   
return ::FLabel:getHeight()


//-------------------------------------------------------------------------------------
method setLblHeight(anValue) class MVCLabeled

   ::FLabel:setHeight(anValue)
   ::adjIntPos()

return


//-------------------------------------------------------------------------------------
method doAdjWidth() class MVCLabeled 

	::getWidShow():eval( { |x| x:adjWidth() } )

	::adjIntPos()

return


//-------------------------------------------------------------------------------------
method doAdjHeight() class MVCLabeled 

	::getWidShow():eval( { |x| x:adjHeight() } )

	::adjIntPos()

return


// --------------------------------------------------------------------------------------
method getCaption() class MVCLabeled

return ::FLabel:getCaption()

// --------------------------------------------------------------------------------------
method setCaption(acValue) class MVCLabeled

   ::FLabel:setCaption(acValue)

return

//-------------------------------------------------------------------------------------
method getLblAlign() class MVCLabeled
   
return ::FLblAlign

//-------------------------------------------------------------------------------------
method setLblAlign(anValue) class MVCLabeled
	local nNewType := 0
	local nOldType := 0
	local nLblWidth := 0
	local nWidWidth := 0
	local nWidth := 0
	
	if ( ::FLblAlign == VW_ALIGN_RIGHT ) .or. ( ::FLblAlign == VW_ALIGN_LEFT )
		nOldType := 1
	elseif ( ::FLblAlign == VW_ALIGN_TOP ) .or. ( ::FLblAlign == VW_ALIGN_BOTTOM )
		nOldType := 2
	endif
	
	if ( anValue == VW_ALIGN_RIGHT ) .or. ( anValue == VW_ALIGN_LEFT )
		nNewType := 1
	elseif ( anValue == VW_ALIGN_TOP ) .or. ( anValue == VW_ALIGN_BOTTOM )
		nNewType := 2
	endif
	
	do case
		case anValue == VW_ALIGN_TOP
			::FLabel:setAlign( VW_ALIGN_TOP )
			::FWidget:setAlign( VW_ALIGN_BOTTOM )
			::FLabel:setOrder(1)
			::FWidget:setOrder(2)
			
		case anValue == VW_ALIGN_BOTTOM
			::FLabel:setAlign( VW_ALIGN_BOTTOM )
			::FWidget:setAlign( VW_ALIGN_TOP )
			::FLabel:setOrder(2)
			::FWidget:setOrder(1)
			
		case anValue == VW_ALIGN_LEFT
			::FLabel:setAlign( VW_ALIGN_LEFT )
			::FWidget:setAlign( VW_ALIGN_LEFT )
			::FLabel:setOrder(1)
			::FWidget:setOrder(2)
			
		case anValue == VW_ALIGN_RIGHT
			::FLabel:setAlign( VW_ALIGN_LEFT )
			::FWidget:setAlign( VW_ALIGN_LEFT )
			::FLabel:setOrder(2)
			::FWidget:setOrder(1)
			
	endcase
	
	//verifica se houve alteração de direção de alinhamento
	if !( nNewType == nOldType )
		//se houve alteração, ajusta tamanhos
		
		nWidth := ::getPxWidth()
		nLblWidth := ::FLabel:getPxWidth()
		
		if (anValue == VW_ALIGN_LEFT) .or. (anValue == VW_ALIGN_RIGHT)
			if nWidth > nLblWidth
				nWidWidth := nWidth - nLblWidth
			else
				nWidWidth := 0
			endif
			
			::setHeight( ::FWidget:getPxHeight() )
		else
			nWidWidth := nWidth
			::setHeight( ::FWidget:getPxHeight() + ::FLabel:getPxHeight() + VW_WIDGET_LBL_ADJ_HEIGHT )
		endif
		
		::FWidget:setWidth( nWidWidth - 5 )
	endif
	
	::FLblAlign := anValue
   
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addEvent
Adiciona códigos de eventos a serem tratados.

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009

/*/
//-------------------------------------------------------------------------------------
method addEvent(anCode, acbAction, aoContext ) class MVCLabeled
  
  ::FWidget:addEvent(anCode, acbAction, aoContext )

return

// --------------------------------------------------------------------------------------
method setVO(aoVO) class MVCLabeled

  ::FWidget:setVO(aoVO)

return

method getVO() class MVCLabeled

return ::FWidget:getVO()

//-------------------------------------------------------------------------------------
method getValue() class MVCLabeled
   
return ::FWidget:getValue()

//-------------------------------------------------------------------------------------
method setValue(axValue) class MVCLabeled

   ::FWidget:setValue(axValue)
   
return


// --------------------------------------------------------------------------------------
method initWidget(aaParams) class MVCLabeled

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
method _new() class MVCLabeled

return

method doRefresh() class MVCLabeled

  ::FWidget:refresh()
  ::FLabel:refresh()

return


method setEnabled(alValue) class MVCLabeled

  ::FWidget:setEnabled( alValue )
  ::FLabel:setEnabled( alValue )

return


method setReadOnly(alValue) class MVCLabeled

  ::FWidget:setReadOnly( alValue )
  ::FLabel:setReadOnly( alValue )

return

      
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} adjIntPos
Ajusta as dimensões e o posionamento dos componentes internos

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method adjIntPos() class MVCLabeled
	
   if (::FLblAlign == VW_ALIGN_TOP) .or. (::FLblAlign == VW_ALIGN_BOTTOM)
      ::FWidget:setHeight( ::getPxHeight() - ::FLabel:getPxHeight() - VW_WIDGET_LBL_ADJ_HEIGHT )
   elseif (::FLblAlign == VW_ALIGN_LEFT) .or. (::FLblAlign == VW_ALIGN_RIGHT)
      ::FWidget:setWidth( ::getPxWidth() - ::FLabel:getPxWidth() - 5)
   endif
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addStyle
Adiciona estilo

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method addStyle( cStyle ) class MVCLabeled
	_Super:addStyle( cStyle )

	::FWidget:addStyle( cStyle )
	::FLabel:addStyle( cStyle )	
return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} removeStyle
Remove estilo

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method removeStyle( cStyle ) class MVCLabeled
	local bRet := .F.

	bRet := _Super:removeStyle( cStyle )

	::FWidget:removeStyle( cStyle )
	::FLabel:removeStyle( cStyle )

return bRet


// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCLabeled()
   if .F.
      _MVCLabeled()
   endif
return