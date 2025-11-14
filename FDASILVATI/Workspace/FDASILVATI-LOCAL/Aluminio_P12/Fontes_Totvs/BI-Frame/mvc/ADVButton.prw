// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : ADVButton - Definição básica da classe de componentes ADVPL (container)
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVButton
Classe base que representa um componente visual container ADVPL

@author		0000 - BI TEAM            
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class ADVButton from ADVWidget
  data FOperMenu
  
	//Construtor
	method ADVButton() constructor

	//Métodos
	method doRefresh()
  method initControl()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVButton
Cria uma nova instância de ADVButton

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
method ADVButton(aoRendered) class ADVButton

	paramtype 0 var aoRendered as object
	
	::ADVWidget(aoRendered)
	aAdd(::FClassesName, "ADVBUTTON")
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRender
Método que força a atualização do objeto

@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class ADVButton
  local oControl := ::getControl() 
  local oRendered := ::getRendered()
  local aOpers := oRendered:getOperations()
    
  oControl:cCaption  := oRendered:getCaption()
  oControl:blClicked := {||oRendered:doClick()}

  if !empty(aOpers)                        
    if isNull(::FOperMenu)
      ::FOperMenu := TMenu():New(0,0,0,0,.T.)
      oControl:setPopupMenu ( ::FOperMenu ) 
    else
      ::FOperMenu:reset()
    endif  
    aEval(aOpers, {|x| ::FOperMenu:add(TMenuItem():New(oControl, x[2],,,, x[3],,,,,,,,,.T.)) })
  endif
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} initControl
Inicializa o controle 

@author    0000 - BI TEAM            
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initControl() class ADVButton
      
  ::FControl := TButton():Create(::getRendered():getParent():getRender():getControl() )
  
return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _ADVButton()
	if .F.
    	_ADVButton()
	endif
return