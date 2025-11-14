// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte   : MVCPanel - Widget Panel
// ---------+-----------------------+----------------------------------------------------
// Data       | Autor                         | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCPanel
Componente visual Panel

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCPanel from MVCContainer

	data Border      as property
	data Scroll	     as property
	data withTagForm as property
	
	method MVCPanel() constructor
	method _new() constructor
	method _endMVCPanel()
	
	method doRender()
  method initRender()

	method close()
	
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCPanel
Cria uma nova instância de MVCPanel

@param       oOwner objeto pai
@param       oContainer container
@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCPanel( cName ) class MVCPanel

  paramtype 0 var cName as character

  ::MVCContainer( cName )
  aAdd( ::FClassesName, "MVCPANEL" )

  ::FBorder   := .F.  
  ::FScroll   := SCROLL_NONE
  ::FWithTagForm := .F.
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCPanel
Finaliza a instância de MVCPanel

@author      0000 - BI TEAM            
@version    P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCPanel() class MVCPanel

  ::getView():removePresentation(self)
  ::_endMVCContainer()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} render
Método para renderização do objeto

@author      0000 - BI TEAM            
@version    P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initRender() class MVCPanel
   if isNull(::FRender)
      ::FRender := ::getFactory():newPanel(self)
   endif
return
method doRender() class MVCPanel

   ::applyLayout()
   ::getWidShow():applyAlign()

   ::getRender():render()   


   ::getWidShow():render()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getBorder
Recupera a propriedade 'Border'

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method getBorder() class MVCPanel
   
return ::FBorder
      
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setScroll
Define scroll do painel
@param      SCROLL_AUTO = 1,
			SCROLL_SHOW = 2,
			SCROLL_HIDDEN = 3,
			SCROLL_NONE = 4
					 
@author     BI Team
@version    P11 
@since      18/11/2009
/*/
//-------------------------------------------------------------------------------------
method setScroll(anValue) class MVCPanel

  ::FScroll := anValue

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getScroll
Recupera o tipo de scroll: 
SCROLL_AUTO = 1,
SCROLL_SHOW = 2,
SCROLL_HIDDEN = 3,
SCROLL_NONE = 4

@return      nValue
@author      0000 - BI Team
@version     P11 
@since       18/11/2009
/*/
//-------------------------------------------------------------------------------------
method getScroll() class MVCPanel

return ::FScroll

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getWithTagForm
Recupera a indicação se é para usar o tag form (HTML)
@return      nValue
@author      0000 - BI Team
@version     P11 
@since       18/11/2009
/*/
//-------------------------------------------------------------------------------------
method getWithTagForm() class MVCPanel

return ::FWithTagForm

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setWithTagForm
Ajusta a indicação se é para usar o tag form (HTML)
@author      0000 - BI Team
@version     P11 
@since       18/11/2009
/*/
//-------------------------------------------------------------------------------------
method setWithTagForm(alValue) class MVCPanel

  ::FWithTagForm := alValue

return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} close
Fecha o "painel" quando pela web
@author      0000 - BI Team
@version     P11 
@since       18/11/2009
/*/
//-------------------------------------------------------------------------------------
method close(anReturnCode) class MVCPanel

  ::getParent():close() //TODO: o correto é o parent (DIALOG) receber, porém via WEB 
                        //      não foi possivel determinar o pq o painel recebe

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
method _new() class MVCPanel

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCPanel()

  if .F.
    _MVCPanel()
  endif

return