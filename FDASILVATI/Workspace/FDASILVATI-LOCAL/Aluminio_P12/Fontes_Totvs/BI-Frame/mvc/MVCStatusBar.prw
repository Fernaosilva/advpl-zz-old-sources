// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte   : MVCStatusBar - Widget StatusBar
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCStatusBar
Componente visual Panel

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCStatusBar from MVCWidget
   data message as property

   method MVCStatusBar() constructor
	method _new() constructor
   method _endMVCStatusBar()

   method doRender()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCStatusBar
Cria uma nova instância de MVCStatusBar

@param      oOwner objeto pai
@param      oContainer container
@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCStatusBar( cName ) class MVCStatusBar

   paramtype 0 var cName      as character

   ::MVCWidget( cName )
   aAdd( ::FClassesName, "MVCSTATUSBAR" )

   ::FMessage := ""

   ::setAlign( VW_ALIGN_BOTTOM )
   ::setHeight( 23 )
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCStatusBar
Finaliza a instância de MVCStatusBar

@author      0000 - BI TEAM            
@version    P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCStatusBar() class MVCStatusBar

   ::_endMVCWidget()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} render
Método para renderização do objeto

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRender() class MVCStatusBar
   
   if isNull(::FRender)
      ::FRender := ::getFactory():newStatusBar(self)
   endif
   ::FRender:render()   

return

//-------------------------------------------------------------------------------------
method setMessage( cValue ) class MVCStatusBar
   ::fMessage := cValue
   if valtype( ::FRender ) == "O"
	   ::FRender:refresh()
   endif
return

//-------------------------------------------------------------------------------------
method getMessage() class MVCStatusBar

return ::fMessage
      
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
method _new() class MVCStatusBar

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCStatusBar()
   if .F.
      _MVCStatusBar()
   endif
return