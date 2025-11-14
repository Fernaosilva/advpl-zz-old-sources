// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : MVCImage - Widget Image
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCImage
Componente visual Image

@author		0000 - BI TEAM            
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCImage from MVCWidget
  
  data ResName     as property
	data BMPFile     as property
	data Autosize    as property
	data Stretch     as property
	data Transparent as property

	//Construtor
	method MVCImage() constructor 
	method _new() constructor
	
	method doClick()
		
	method doRender()
  method initRender()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCImage
Cria uma nova instância de MVCImage

@param     cName nome do objeto
@param     oOwner objeto pai
@param     oContainer container
@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCImage(cName) class MVCImage

	paramtype 0 var cName		as character

	::MVCWidget(cName)
	aAdd( ::FClassesName, "MVCIMAGE" )

  ::FEnabled  := .T.
  ::FResName  := ""
  ::FBMPFile  := ""
  ::FAutosize := .F.
  ::FStretch  := .F.
  ::FTransparent := .F.

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} render
Método para renderização do objeto

@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initRender() class MVCImage
  
  if isNull(::FRender)
    ::FRender := ::getFactory():newImage(self)
  endif
 
return

method doRender() class MVCImage
  
  ::getRender():render()  

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doClick
Evento de tratamento do click do mouse

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doClick() class MVCImage
  
   ::event(EV_MOUSE_CLICK)
   
return .T.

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
method _new() class MVCImage

return

method setResName(acValue) class MVCImage

  ::FResName := acValue

return

method getResName() class MVCImage

return ::FResName

method setBMPFile(acValue) class MVCImage

  ::FBMPFile := acValue

return

method getBMPFile() class MVCImage

return ::FBMPFile

method setAutosize(alValue) class MVCImage

  ::FAutosize := alValue

return

method getAutosize() class MVCImage

return ::FAutosize

method setStretch(alValue) class MVCImage

  ::FStretch := alValue

return

method getStretch() class MVCImage

return ::FStretch

method setTransparent(alValue) class MVCImage

  ::FTransparent := alValue

return

method getTransparent() class MVCImage

return ::FTransparent

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCImage()
	if .F.
    	_MVCImage()
	endif
return