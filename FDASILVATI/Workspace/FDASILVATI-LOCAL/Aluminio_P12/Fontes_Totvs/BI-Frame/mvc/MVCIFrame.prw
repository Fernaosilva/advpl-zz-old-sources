// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : MVCIFrame - I-FRAME
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | BI Team		
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCIFrame
Componente I-Frame

@author		BI Team
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCIFrame from MVCWidget
	data Url as property
   
	//Construtor
	method MVCIFrame() constructor
	method _new() constructor
	method _endMVCIFrame()

	method doRender()
  method initRender()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCIFrame
Cria uma nova instância de MVCIFrame

@param     oOwner objeto pai
@param     oContainer container
@author    BI Team
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCIFrame( cName ) class MVCIFrame
	paramtype 0 var cName		as character
	
	::MVCWidget( cName )
	
	aAdd( ::FClassesName, "MVCIFRAME" )     
	
	::FUrl := ""

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCIFrame
Finaliza a instância de MVCIFrame

@author    BI Team
@version   P11 
@since	   07/12/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCIFrame() class MVCIFrame

	::_endMVCWidget()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} render
Método para renderização do objeto

@author    BI Team
@version   P11 
@since	   07/12/2009
/*/
//-------------------------------------------------------------------------------------
method initRender() class MVCIFrame
  
  if isNull(::FRender)
    ::FRender := ::getFactory():newIFrame(self)
  endif

return

method doRender() class MVCIFrame
  
  ::getRender():render()  

return

// --------------------------------------------------------------------------------------
method getUrl() class MVCIFrame

return ::FUrl

// --------------------------------------------------------------------------------------
method setUrl(acValue) class MVCIFrame
   ::FUrl := acValue
return self

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _new
Inicializa uma nova instância do objeto para efetuar a deserealização.
NÃO UTILIZA-LA PARA INSTANCIAR UM OBJETO.

@author		BI Team
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method _new() class MVCIFrame

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCIFrame()
	if .F.
    	_MVCIFrame()
	endif
return