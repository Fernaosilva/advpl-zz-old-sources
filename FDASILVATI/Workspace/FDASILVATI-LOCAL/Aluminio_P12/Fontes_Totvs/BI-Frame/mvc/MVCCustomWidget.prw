// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte   : MVCCustomWidget - Widget Panel
// ---------+-----------------------+----------------------------------------------------
// Data       | Autor                         | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCCustomWidget
Componente visual Panel

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCCustomWidget from MVCPanel
  data FPropList
	
	method MVCCustomWidget() constructor
	method _new() constructor
	method _endMVCCustomWidget()

	method doAfterConstructor()

  method defProperty()
  method setPropValue()
  method getPropValue()
  method getPresentation()
  
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCCustomWidget
Cria uma nova instância de MVCCustomWidget

@param       oOwner objeto pai
@param       oContainer container
@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCCustomWidget( cName, aoController ) class MVCCustomWidget

  paramtype 0 var cName as character

  ::MVCPanel( cName )
  aAdd( ::FClassesName, "MVCCUSTOMWIDGET" )

  ::FPropList := BIFWProps():BIFWProps(self)
  ::setController(aoController)
  ::setView(aoController:getView())

  ::doAfterConstructor()
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCCustomWidget
Finaliza a instância de MVCCustomWidget

@author      0000 - BI TEAM            
@version    P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCCustomWidget() class MVCCustomWidget

  release object ::FPropList
  ::_endMVCPanel()
  
return

method defProperty(acName, acType, axDefault, abChange) class MVCCustomWidget

return ::FPropList:addProp(acName, acType, axDefault, abChange)
             
method setPropValue(acName, axValue) class MVCCustomWidget

  ::FPropList:setValue(acName, axValue)
    
return    
  
method getPropValue(acName) class MVCCustomWidget
  
return ::FPropList:getValue(acName)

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
method _new() class MVCCustomWidget

return

method getPresentation() class MVCCustomWidget

return ::getView():getPresentation()
      
method doAfterConstructor() class MVCCustomWidget

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCCustomWidget()

  if .F.
    _MVCCustomWidget()
  endif

return