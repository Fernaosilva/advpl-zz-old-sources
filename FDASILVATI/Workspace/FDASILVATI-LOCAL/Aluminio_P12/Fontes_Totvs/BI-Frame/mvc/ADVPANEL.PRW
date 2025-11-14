// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : ADVPanel - Definição básica da classe de componentes ADVPL (container)
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVPanel
Classe base que representa um componente visual container ADVPL

@author		0000 - BI TEAM            
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class ADVPanel from ADVWidget

	//Construtor
	method ADVPanel() constructor
	method _new() constructor

	//Destrutor
	method _endADVPanel()
  method initControl()
  
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVPanel
Cria uma nova instância de ADVPanel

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
method ADVPanel(aoRendered) class ADVPanel

	paramtype 0 var aoRendered as object
	
	::ADVWidget(aoRendered)
	aAdd(::FClassesName, "ADVPANEL")
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endADVPanel
Finaliza a instância de ADVPanel

@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endADVPanel() class ADVPanel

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
method initControl() class ADVPanel
  local oRendered := ::getRendered()

  if oRendered:getScroll() <> SCROLL_NONE
    ::FControl := TScrollBox():Create(oRendered:getParent():getRender():getControl(),,,,, .T., .T., oRendered:getBorder())
  else
    ::FControl := TPanel():Create(oRendered:getParent():getRender():getControl(), /*[nRow]*/, /*[nCol],*/, ;
                  /* [cText]*/, /*[oFont]*/, /*[lCentered]*/, /*[uParam7]*/, /*[nClrText]*/, /*[nClrBack]*/ , ;
                  /* [nWidth]*/, /*[nHeight]*/, /*[lLowered]*/, /*[lRaised]*/)
  endif              
  
return


// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _ADVPanel()
	if .F.
    	_ADVPanel()
	endif
return