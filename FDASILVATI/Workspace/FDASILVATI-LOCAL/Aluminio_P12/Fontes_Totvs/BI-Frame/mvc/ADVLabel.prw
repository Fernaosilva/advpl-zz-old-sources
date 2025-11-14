// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : ADVLabel - Definição básica da classe de componentes ADVPL (container)
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVLabel
Classe base que representa um componente visual container ADVPL

@author		0000 - BI TEAM            
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class ADVLabel from ADVWidget

	//Construtor
	method ADVLabel() constructor

	//Destrutor
	method _endADVLabel()

	//Métodos
	method doRefresh()
  method initControl()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVLabel
Cria uma nova instância de ADVLabel

@param     oOwner objeto pai
@param     cCaption título da janela
@param     nTop coordenada vertical superior
@param     nLeft coordenada horizontal esquerda
@param     nWidth largura da janela
@param     nHeight altura da janela
@param     oContainer objeto container
@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method ADVLabel(aoRendered) class ADVLabel

	paramtype 0 var aoRendered as object
	
	::ADVWidget(aoRendered)
	aAdd(::FClassesName, "ADVLABEL")

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endADVLabel
Finaliza a instância de ADVLabel

@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endADVLabel() class ADVLabel

	::_endADVWidget()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRender
Método que força a atualização do objeto

@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class ADVLabel

  ::getControl():cCaption  := ::FRendered:getCaption()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} initControl
Inicializa o controle 

@author    0000 - BI TEAM            
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initControl() class ADVLabel

  ::FControl := TSay():Create( ::getRendered():getParent():getRender():getControl())
  
return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _ADVLabel()
	if .F.
    	_ADVLabel()
	endif
return