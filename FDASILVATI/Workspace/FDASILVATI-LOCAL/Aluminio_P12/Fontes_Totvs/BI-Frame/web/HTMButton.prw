// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : HTMButton - Definição da classe HTMButton
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMButton
Definição da classe HTMButton

@author		0000 - BI TEAM            
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class HTMButton from HTMWidget

	//Construtor
	method HTMButton() constructor

	method _new() constructor


	//Métodos
	method initControl()
	method doRender()
	method doRefresh()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMButton
Cria uma nova instância de HTMButton

@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method HTMButton(aoRendered) class HTMButton

	paramtype 0 var aoRendered as object
	
	::HTMWidget(aoRendered)
	aAdd(::FClassesName, "HTMBUTTON")
  
return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} initControl
Inicializa o controle 

@author    0000 - BI Team
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initControl() class HTMButton
	::FControl := JQButton():JQButton(self)
return   


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRender
Método que força a atualização do objeto

@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRender() class HTMButton

return   


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Atualiza as propriedades do objeto atual

@author    0000 - BI Team
@version   P11 
@since	   18/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class HTMButton
	local oControl := ::getControl()
	oControl:cCaption  := ::FRendered:getCaption()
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
method _new() class HTMButton

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _HTMButton()
	if .F.
    	_HTMButton()
	endif
return