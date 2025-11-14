// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : ADVTreeItem - Definição básica da classe de componentes ADVPL (container)
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVTreeItem
Classe base que representa um componente visual container ADVPL

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class ADVTreeItem from ADVWidget
   //Construtor
   method ADVTreeItem() constructor

   //Destrutor
   method _endADVTreeItem()
   method initControl()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVTreeItem
Cria uma nova instância de ADVTreeItem

@param       oOwner objeto pai
@param       cCaption título da janela
@param       nTop coordenada vertical superior
@param       nLeft coordenada horizontal esquerda
@param       nWidth largura da janela
@param       nHeight altura da janela
@param       oContainer objeto container
@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method ADVTreeItem(aoRendered) class ADVTreeItem
  
  paramtype 0 var aoRendered as object
   
  ::ADVWidget(aoRendered)
  aAdd(::FClassesName, "ADVTREEITEM")

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endADVTreeItem
Finaliza a instância de ADVTreeItem

@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endADVTreeItem() class ADVTreeItem
  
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
method initControl() class ADVTreeItem
//  local oRendered := ::getRendered()
		
  ::FControl := nil

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _ADVTreeItem()
   if .F.
     _ADVTreeItem()
   endif
return