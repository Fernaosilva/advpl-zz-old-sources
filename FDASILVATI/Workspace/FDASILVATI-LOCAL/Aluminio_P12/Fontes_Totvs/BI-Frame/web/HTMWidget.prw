// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : HTMWidget - Definição básica da classe de componentes HTML
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido     | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMWidget
Classe base que representa um componente visual container HTML
      
@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class HTMWidget from bifwObject
   data FRendered
   data FControl 
   data aStyle	
   
   //Construtor
   method HTMWidget() constructor

	method _new() constructor

   //Destrutor
   method _endHTMWidget()

   method getControl()

   method render()
   method doRender()
   
   method initControl()
   method getRendered()

   method refresh()
   method doRefresh()
    
   method remove()  

   method afterRender()   
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMWidget
Cria uma nova instância de HTMWidget

@author      0000 - BI TEAM            
@version    P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method HTMWidget(aoRendered) class HTMWidget
  paramtype 0 var aoRendered as object
   
  ::bifwObject()

  aAdd(::FClassesName, "HTMWIDGET" )
   
  ::FRendered := aoRendered
  ::aStyle := {}
//::FSerializable := .f.
   
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endHTMWidget
Finaliza a instância de HTMWidget

@author      0000 - BI TEAM            
@version    P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endHTMWidget() class HTMWidget
   
  ::FRendered := nil
  ::aStyle := nil
  ::_endbifwObject()
   
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getControl
Recupera o controle HTML

@author      0000 - BI TEAM            
@version    P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method getControl() class HTMWidget

	if isnull(::FControl)
		::initControl()

		::FControl:FEvents   := ::FRendered:getEvents()
		::FControl:FName     := ::FRendered:getName()  
		::FControl:FObjID    := ::FRendered:getUID()  
		  
		::FControl:FDroppable	:= ::FRendered:getDroppable()
		::FControl:FDropScope	:= ::FRendered:getDropScope()
		::FControl:FDraggable	:= ::FRendered:getDraggable()
		::FControl:FDragScope	:= ::FRendered:getDragScope()
		//  ::FControl:FDragConstraint
		//  ::FControl:FDragGrid
	
		::FControl:FDragHandleUID 	:= iif(isnull(::FRendered:getDragHandle()) , "", ::FRendered:getDragHandle():getUID())

		::FControl:FDragHelper  	:= ::FRendered:getDragHelper()
		::FControl:FDragOnContainer := ::FRendered:getDragOnContainer()

		::FControl:FResizable := ::FRendered:getResizable()
		
		::FControl:align := CONTROL_ALIGN_NONE
		
	endif

return ::FControl

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} render
Controla a renderização do objeto HTML

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method render() class HTMWidget
  local oControl := nil
    
  oControl := ::getControl()
             
  ::doRender()

  oControl:build()
  
  ::refresh()
return     


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRender
Controla a renderização do objeto HTML

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRender() class HTMWidget

return



//-------------------------------------------------------------------------------------
/*/{Protheus.doc} afterRender
Processamento após o render

@author    0000 - BI Team
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method afterRender() class HTMWidget
	::getControl():afterBuild(self)
return




//-------------------------------------------------------------------------------------
/*/{Protheus.doc} refresh
Atualiza as propriedades gerais do objeto

@author    0000 - BI Team
@version   P11 
@since	   18/08/2009
/*/
//-------------------------------------------------------------------------------------
method refresh() class HTMWidget
	local oControl := ::getControl()
	local oParent := ::FRendered:getParent()
	local aIntPad := {0,0,0,0} //1top, 2left, 3right, 4bottom
	local nAux := 0
  
	if !isNull( oParent )
		aIntPad := oParent:getIntPad()
	endif

	oControl:nTop      := ::FRendered:getTop()
	oControl:nBottom   := ::FRendered:getBottom()
	oControl:nLeft     := ::FRendered:getLeft()
	oControl:nRight    := ::FRendered:getRight()
	oControl:nWidth    := ::FRendered:getWidth()
	oControl:nHeight   := ::FRendered:getHeight()

	if !isNull( ::FRendered:getTop() ) .and. !isNull( ::FRendered:getBottom() )
		oControl:nTop		:= ::FRendered:getTop() + aIntPad[1]
		oControl:nBottom	:= ::FRendered:getbottom() + aIntPad[4]
		oControl:nHeight	:= nil

	elseif !isNull( ::FRendered:getTop() ) .and. !isNull( ::FRendered:getHeight() )
		oControl:nTop := ::FRendered:getTop() + aIntPad[1]

		nAux := ::FRendered:getHeight()

		if nAux > 0
			oControl:nHeight := nAux 
			oControl:nBottom := nil

		elseif nAux == 1
			oControl:nBottom := aIntPad[4]  
			oControl:nHeight := nil
			
		else
			//TODO: calcular
			oControl:nHeight := nAux 
			oControl:nBottom := nil
		endif

	elseif !isNull( ::FRendered:getBottom() ) .and. !isNull( ::FRendered:getHeight() )
		oControl:nBottom := ::FRendered:getBottom() + aIntPad[4]

		nAux := ::FRendered:getHeight()

		if nAux > 0
			oControl:nHeight	:= nAux 
			oControl:nTop 		:= nil

		elseif nAux == 1
			oControl:nTop		:= aIntPad[1]  
			oControl:nHeight	:= nil
			
		else
			//TODO: calcular
			oControl:nHeight := nAux 
			oControl:nTop 		:= nil
		endif

	elseif !isNull( ::FRendered:getHeight() )
		nAux := ::FRendered:getHeight()

		if nAux > 0
			oControl:nHeight	:= nAux
			oControl:nTop		:= nil
			oControl:nBottom	:= nil
			
		elseif nAux == 1
			oControl:nTop		:= aIntPad[1]
			oControl:nBottom	:= aIntPad[4]  
			oControl:nHeight	:= nil

		else
			//TODO: calcular
			oControl:nHeight := nAux
			oControl:nTop		:= nil
			oControl:nBottom	:= nil
		endif
	endif

	if !isNull( ::FRendered:getLeft() ) .and. !isNull( ::FRendered:getRight() )
		oControl:nLeft		:= ::FRendered:getLeft() + aIntPad[2]
		oControl:nRight	:= ::FRendered:getRight() + aIntPad[3]
		oControl:nWidth	:= nil

	elseif !isNull( ::FRendered:getLeft() ) .and. !isNull( ::FRendered:getWidth() )
		oControl:nLeft := ::FRendered:getLeft() + aIntPad[2]

		nAux := ::FRendered:getWidth()

		if nAux > 0
			oControl:nWidth := nAux
			oControl:nRight := nil
			
		elseif nAux == 1
			oControl:nRight := aIntPad[3] 
			oControl:nWidth := nil
						
		else
			//TODO: calcular
			oControl:nWidth := nAux
			oControl:nRight := nil
		endif

	elseif !isNull( ::FRendered:getRight() ) .and. !isNull( ::FRendered:getWidth() )
		oControl:nRight := ::FRendered:getRight() + aIntPad[3]

		nAux := ::FRendered:getWidth()

		if nAux > 0
			oControl:nWidth	:= nAux
			oControl:nLeft		:= nil
			
		elseif nAux == 1
			oControl:nLeft		:= aIntPad[2]  
			oControl:nWidth	:= nil
			
		else
			//TODO: calcular
			oControl:nWidth	:= nAux 
			oControl:nLeft		:= nil
		endif

	elseif !isNull( ::FRendered:getWidth() )
		nAux := ::FRendered:getWidth()

		if nAux > 0
			oControl:nWidth	:= nAux
			oControl:nLeft		:= nil
			oControl:nRight	:= nil

		elseif nAux == 1
			oControl:nLeft		:= aIntPad[2]
			oControl:nRight	:= aIntPad[3]
			oControl:nWidth	:= nil

		else
			//TODO: calcular
			oControl:nWidth := nAux
			oControl:nLeft		:= nil
			oControl:nRight	:= nil

		endif

	endif
  
	oControl:lVisible  := ::FRendered:getVisible()
	oControl:aStyle    := ::FRendered:FStyleAux
	
	oControl:aAllStyle := ::FRendered:FStyle
  
	oControl:lEnabled	 := ::FRendered:getEnabled()
	oControl:FToolTip  := ::FRendered:getToolTip()

	oControl:lReadOnly := ::FRendered:getReadOnly()

	::doRefresh()

	oControl:refresh()

return

//-------------------------------------------------------------------------------------
method getRendered() class HTMWidget

return ::FRendered

//-------------------------------------------------------------------------------------
method initControl() class HTMWidget
	RAISE ABSTRACT METHOD 
return



//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Atualiza as propriedades do objeto atual

@author    0000 - BI Team
@version   P11 
@since	   18/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class HTMWidget
return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} remove
Remove o Objeto

@author    0000 - BI Team
@version   P11 
@since	   18/08/2009
/*/
//-------------------------------------------------------------------------------------
method remove() class HTMWidget   
	local oControl := ::getControl()

	oControl:remove()
  ::FControl := nil
  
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
method _new() class HTMWidget

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _HTMWidget()
   if .F.
      _HTMWidget()
   endif
return