// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : HTMLayer - Definição básica da classe de componentes HTML
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 09.11.09 | 0000 - BI Team        | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMLayer
Classe base que representa um componente visual HTML

@author    0000 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
class HTMLayer from HTMWidget

  //Construtor
  method HTMLayer() constructor
	method _new() constructor
  //Destrutor
  method _endHTMLayer()
  method initControl()

   method doRender()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMLayer
Cria uma nova instância de HTMLayer

@param     aoRendered objeto que será renderizado
@author    0000 - BI Team
@version   P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method HTMLayer(aoRendered) class HTMLayer

   paramtype 0 var aoRendered as object
   
   ::HTMWidget(aoRendered)
   aAdd(::FClassesName, "HTMLAYER")
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endHTMLayer
Finaliza a instância de HTMLayer

@param     aoRendered objeto que será renderizado
@author    0000 - BI Team
@version   P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endHTMLayer() class HTMLayer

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
method initControl() class HTMLayer
  ::FControl := JQLayer():JQLayer(self)
return   

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRender
Define atributos para renderização

@author    0000 - BI Team
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRender() class HTMLayer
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
method _new() class HTMLayer

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _HTMLayer()
   if .F.
      _HTMLayer()
   endif
return