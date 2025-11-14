// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : HTMTreeNode - Definição básica da classe de componentes HTML
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 19/11/09 | 0000 - BI Team        | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMTreeNode
Classe base que representa um componente visual HTML

@author    0000 - BI Team
@version   P11
@since     19/11/2009
/*/
//-------------------------------------------------------------------------------------
class HTMTreeNode from HTMWidget

   //Construtor
   method HTMTreeNode() constructor

	method _new() constructor

   

   //Destrutor
   method _endHTMTreeNode()
   method initControl()

   method doRender()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMTreeNode
Cria uma nova instância de HTMTreeNode

@param     aoRendered objeto que será renderizado
@author    0000 - BI Team
@version   P11 
@since     19/11/2009
/*/
//-------------------------------------------------------------------------------------
method HTMTreeNode(aoRendered) class HTMTreeNode

   paramtype 0 var aoRendered as object
   
   ::HTMWidget(aoRendered)
   aAdd(::FClassesName, "HTMTREENODE")
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endHTMTreeNode
Finaliza a instância de HTMTreeNode

@param     aoRendered objeto que será renderizado
@author    0000 - BI Team
@version   P11 
@since     19/11/2009
/*/
//-------------------------------------------------------------------------------------
method _endHTMTreeNode() class HTMTreeNode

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
method initControl() class HTMTreeNode
  ::FControl := JQTreeNode():JQTreeNode(self)
return   

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRender
Define atributos para renderização

@author    0000 - BI Team
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRender() class HTMTreeNode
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
method _new() class HTMTreeNode

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _HTMTreeNode()
   if .F.
      _HTMTreeNode()
   endif
return