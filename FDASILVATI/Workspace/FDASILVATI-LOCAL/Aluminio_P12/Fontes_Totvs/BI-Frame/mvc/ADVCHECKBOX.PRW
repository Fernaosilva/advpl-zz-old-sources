// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : ADVCheckBox - Definição básica da classe de componentes ADVPL (container)
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVCheckBox
Classe base que representa um componente visual container ADVPL

@author		0000 - BI TEAM            
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class ADVCheckBox from ADVWidget
 
	//Construtor
	method ADVCheckBox() constructor

	//Destrutor
	method _endADVCheckBox()

  method initControl()
  method getValue()
  method setValue()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVCheckBox
Cria uma nova instância de ADVCheckBox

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
method ADVCheckBox(aoRendered) class ADVCheckBox
  
	paramtype 0 var aoRendered as object
	
	::ADVWidget(aoRendered)
	aAdd(::FClassesName, "ADVCHECKBOX")

return

method _endADVCheckBox() class ADVCheckBox

  ::_endADVWidget()

return
     
method getValue() class ADVCheckBox

return ::getRendered():getValue()

method setValue(axValue) class ADVCheckBox
  
  ::getRendered():setValue(axValue)
  ::refresh()
  
return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} initControl
Inicializa o controle 

@author    0000 - BI TEAM            
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initControl() class ADVCheckBox

 ::FControl := TCheckBox():Create( ::getRendered():getParent():getRender():getControl() )
 ::FControl:cCaption := ""
 ::FControl:bsetGet := { |x| iif(pCount() == 0, ::getValue(), ::setValue(x) ) }
  
return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _ADVCheckBox()
	if .F.
    	_ADVCheckBox()
	endif
return