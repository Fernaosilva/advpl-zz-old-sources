// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : HTMImage - Definição da classe HTMImage
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM        | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMImage
Definição da classe HTMImage

@author		0000 - BI TEAM            
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class HTMImage from HTMWidget

	//Construtor
	method HTMImage() constructor

	method _new() constructor

	//Métodos
	method initControl()
	method doRender()
	method doRefresh()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMImage
Cria uma nova instância de HTMImage

@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method HTMImage(aoRendered) class HTMImage

	paramtype 0 var aoRendered as object
	
	::HTMWidget(aoRendered)
	aAdd(::FClassesName, "HTMIMAGE")
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} initControl
Inicializa o controle 

@author    0000 - BI Team
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initControl() class HTMImage

	::FControl := JQImage():JQImage(self)

return   

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRender
Método que força a atualização do objeto

@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRender() class HTMImage

return   

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Atualiza as propriedades do objeto atual

@author    0000 - BI Team
@version   P11 
@since	   18/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class HTMImage
	local oControl := ::getControl()

  oControl:cBmpFile := iif(empty(::FRendered:getBmpFile()), ::FRendered:getResName(), ::FRendered:getBmpFile() )
  oControl:lAutoSize := ::FRendered:getAutoSize()
  oControl:lStretch := ::FRendered:getStretch()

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
method _new() class HTMImage

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _HTMImage()
	if .F.
    	_HTMImage()
	endif
return