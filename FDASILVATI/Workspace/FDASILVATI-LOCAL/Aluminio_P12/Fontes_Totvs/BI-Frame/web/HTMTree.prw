// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : HTMTree - Definição básica da classe de componentes HTML
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 17.11.09 | 0000 - BI Team        | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMTree
Classe base que representa um componente visual HTML

@author    0000 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
class HTMTree from HTMWidget

   //Construtor
   method HTMTree() constructor

	method _new() constructor

   

   //Destrutor
   method _endHTMTree()
   method initControl()

   method doRender()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMTree
Cria uma nova instância de HTMTree

@param     aoRendered objeto que será renderizado
@author    0000 - BI Team
@version   P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method HTMTree(aoRendered) class HTMTree

   paramtype 0 var aoRendered as object
   
   ::HTMWidget(aoRendered)
   aAdd(::FClassesName, "HTMTREE")
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endHTMTree
Finaliza a instância de HTMTree

@author    0000 - BI Team
@version   P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endHTMTree() class HTMTree

   ::_endHTMWidget()
  
return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} initControl
Inicializa o controle 

@author    0000 - BI Team
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initControl() class HTMTree  

  ::FControl := JQTree():JQTree( self)

return   

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRender
Define atributos para renderização

@author    0000 - BI Team
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRender() class HTMTree
  	local oControl := ::getControl()
	oControl:aItens :=  ::FRendered:getItems() 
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
method _new() class HTMTree

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _HTMTree()
   if .F.
      _HTMTree()
   endif
return