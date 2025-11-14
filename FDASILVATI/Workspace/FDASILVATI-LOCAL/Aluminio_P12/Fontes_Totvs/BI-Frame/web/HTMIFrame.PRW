// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : HTMIFrame - Definição básica da classe de componentes HTML
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 19/11/09 | 0000 - BI Team        | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMIFrame
Classe base que representa um componente visual HTML

@author    0000 - BI Team
@version   P11
@since     19/11/2009
/*/
//-------------------------------------------------------------------------------------
class HTMIFrame from HTMWidget

  //Construtor
  method HTMIFrame() constructor
  method _new() constructor

  //Destrutor
  method _endHTMIFrame()
  method initControl()

   method doRender()
   method doRefresh()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMIFrame
Cria uma nova instância de HTMIFrame

@param     aoRendered objeto que será renderizado
@author    0000 - BI Team
@version   P11 
@since     19/11/2009
/*/
//-------------------------------------------------------------------------------------
method HTMIFrame(aoRendered) class HTMIFrame

   paramtype 0 var aoRendered as object
   
   ::HTMWidget(aoRendered)
   aAdd(::FClassesName, "HTMIFRAME")
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endHTMIFrame
Finaliza a instância de HTMIFrame

@author    0000 - BI Team
@version   P11 
@since     19/11/2009
/*/
//-------------------------------------------------------------------------------------
method _endHTMIFrame() class HTMIFrame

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
method initControl() class HTMIFrame
  ::FControl := JQIFrame():JQIFrame(self)
return   

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRender
Define atributos para renderização

@author    0000 - BI Team
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRender() class HTMIFrame
//  local oControl := ::getControl()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Atualiza as propriedades do objeto atual

@author    0000 - BI Team
@version   P11 
@since	   18/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class HTMIFrame
  ::getControl():cUrl  := ::FRendered:getUrl()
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
method _new() class HTMIFrame

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _HTMIFrame()
   if .F.
      _HTMIFrame()
   endif
return