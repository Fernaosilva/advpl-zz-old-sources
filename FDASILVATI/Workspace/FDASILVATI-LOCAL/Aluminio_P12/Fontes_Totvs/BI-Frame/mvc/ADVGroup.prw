// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : ADVGroup - Definição da classe de componentes ADVPL 
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVGroup
Definição da classe de componentes ADVPL 

@author		0000 - BI TEAM            
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class ADVGroup from ADVWidget
  data FGroup
  
	//Construtor
	method ADVGroup() constructor

	//Destrutor
	method _endADVGroup()
  method initControl()
  method doRefresh()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVGroup
Cria uma nova instância de ADVGroup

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
method ADVGroup(aoRendered) class ADVGroup

	paramtype 0 var aoRendered as object
	
	::ADVWidget(aoRendered)
	aAdd(::FClassesName, "ADVGROUP")
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endADVGroup
Finaliza a instância de ADVGroup

@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endADVGroup() class ADVGroup

	::_endADVWidget()
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} initControl
Inicializa o controle 

@author    0000 - BI TEAM            
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initControl() class ADVGroup
  local oRendered := ::getRendered()
  
  ::FControl := TScrollBox():Create(oRendered:getParent():getRender():getControl(),,,,, .T., .T., .F.)
  ::FGroup := TGroup():Create(::FControl)
  ::FGroup:Align := CONTROL_ALIGN_ALLCLIENT
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRender
Método que força a atualização do objeto

@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class ADVGroup

  ::FGroup:cCaption  := ::getRendered():getCaption()

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _ADVGroup()
	if .F.
    	_ADVGroup()
	endif
return