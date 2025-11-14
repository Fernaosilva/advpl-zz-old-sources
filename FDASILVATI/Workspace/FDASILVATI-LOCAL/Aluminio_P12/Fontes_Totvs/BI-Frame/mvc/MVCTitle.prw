// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : MVCTitle - Widget Label
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCTitle
Componente visual Title

@author		0000 - BI TEAM            
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCTitle from MVCLabel
   
	//Construtor
	method MVCTitle() constructor
	method _new() constructor
	method _endMVCTitle()

	method doRender()
  method initRender()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCTitle
Cria uma nova instância de MVCTitle

@param     oOwner objeto pai
@param     oContainer container
@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCTitle( cName ) class MVCTitle

	paramtype 0 var cName		as character

	::MVCLabel( cName )
	aAdd( ::FClassesName, "MVCTITLE" )

	::setHeight( VW_WIDGET_LBL_HEIGHT * 2)
	::addStyle("bi-title")

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCTitle()
Finaliza a instância de MVCTitle

@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCTitle() class MVCTitle

	::_endMVCLabel()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} render
Método para renderização do objeto

@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initRender() class MVCTitle
 
  if isNull(::FRender)
    ::FRender := ::getFactory():newTitle(self)
  endif

return

method doRender() class MVCTitle
 
  ::getRender():render()  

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
method _new() class MVCTitle

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCTitle()
	if .F.
    	_MVCTitle()
	endif
return