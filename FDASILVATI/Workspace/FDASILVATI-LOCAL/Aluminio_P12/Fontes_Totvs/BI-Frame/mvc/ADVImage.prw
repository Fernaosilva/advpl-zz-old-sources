// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : ADVImage - Definição da classe de componentes ADVPL Image
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVImage
Definição da classe de componentes ADVPL Image

@author		0000 - BI TEAM            
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class ADVImage from ADVWidget

	//Construtor
	method ADVImage() constructor

	//Métodos
	method doRefresh()
  method initControl()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVImage
Cria uma nova instância de ADVImage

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
method ADVImage(aoRendered) class ADVImage

	paramtype 0 var aoRendered as object
	
	::ADVWidget(aoRendered)
	aAdd(::FClassesName, "ADVIMAGE")
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRender
Método que força a atualização do objeto

@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class ADVImage
  local oControl := ::getControl() 
  local oRendered := ::getRendered()
    
  oControl:cBmpFile := oRendered:getBmpFile()
  oControl:cResName := oRendered:getResName()
  oControl:lAutoSize := oRendered:getAutoSize()
  oControl:lStretch := oRendered:getStretch()
  oControl:lTransparent := oRendered:getTransparent()
  oControl:blClicked := {||oRendered:doClick()}
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} initControl
Inicializa o controle 

@author    0000 - BI TEAM            
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initControl() class ADVImage
      
  ::FControl := TBitmap():Create(::getRendered():getParent():getRender():getControl() )
  
return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _ADVImage()
	if .F.
    	_ADVImage()
	endif
return