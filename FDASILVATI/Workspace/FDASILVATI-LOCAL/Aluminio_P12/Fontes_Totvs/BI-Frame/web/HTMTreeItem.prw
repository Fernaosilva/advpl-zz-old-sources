// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : HTMTreeItem - Definição básica da classe de componentes HTML
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 19/11/09 | 0000 - BI Team        | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMTreeItem
Classe base que representa um componente visual HTML

@author    0000 - BI Team
@version   P11
@since     19/11/2009
/*/
//-------------------------------------------------------------------------------------
class HTMTreeItem from HTMWidget

  //Construtor
  method HTMTreeItem() constructor

	method _new() constructor

   //Destrutor
   method _endHTMTreeItem()
   method initControl()

   method doRender()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMTreeItem
Cria uma nova instância de HTMTreeItem

@param     aoRendered objeto que será renderizado
@author    0000 - BI Team
@version   P11 
@since     19/11/2009
/*/
//-------------------------------------------------------------------------------------
method HTMTreeItem(aoRendered) class HTMTreeItem

   paramtype 0 var aoRendered as object
   
   ::HTMWidget(aoRendered)
   aAdd(::FClassesName, "HTMTREEITEM")
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endHTMTreeItem
Finaliza a instância de HTMTreeItem

@param     aoRendered objeto que será renderizado
@author    0000 - BI Team
@version   P11 
@since     19/11/2009
/*/
//-------------------------------------------------------------------------------------
method _endHTMTreeItem() class HTMTreeItem

   ::_endHTMWidget(aoRendered)
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} initControl
Inicializa o controle 

@author    0000 - BI Team
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initControl() class HTMTreeItem

  ::FControl := JQTreeItem():JQTreeItem( self)
  
return   

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRender
Define atributos para renderização

@author    0000 - BI Team
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRender() class HTMTreeItem
//  local oControl := ::getControl()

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
method _new() class HTMTreeItem

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _HTMTreeItem()
   if .F.
      _HTMTreeItem()
   endif
return