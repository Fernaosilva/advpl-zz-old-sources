// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : HTMLayPanel - Definição da classe HTMLayPanel
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 09.11.09 | 0000-BI Team          | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMLayPanel
Definição da classe HTMLayPanel

@author    0000 - BI Team
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class HTMLayPanel from HTMWidget
   //Construtor
   method HTMLayPanel() constructor

	method _new() constructor
   
   method doRender()   
   method initControl()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMLayPanel
Cria uma nova instância de HTMLayPanel

@param      oOwner objeto pai
@author     0000 - BI Team
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method HTMLayPanel(aoRendered) class HTMLayPanel
   paramtype 0 var aoRendered as object
   
   ::HTMWidget(aoRendered)
   aAdd(::FClassesName, "HTMLAYPANEL")

return       


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} initControl
Inicializa o controle 

@author    0000 - BI Team
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initControl() class HTMLayPanel
  ::FControl := JQLayPanel():JQLayPanel(self)
  
return     


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRender
Define atributos para renderização

@author    0000 - BI Team
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRender() class HTMLayPanel
  local oControl := ::getControl()
    
  oControl:nPosition  := ::getRendered():getLayerPos()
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
method _new() class HTMLayPanel

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _HTMLayPanel()
   if .F.
     _HTMLayPanel()
   endif
return