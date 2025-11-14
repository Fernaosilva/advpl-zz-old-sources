// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : HTMPanel - Definição da classe HTMPanel
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido     | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMPanel
Definição da classe HTMPanel

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class HTMPanel from HTMWidget
   //Construtor
   method HTMPanel() constructor

	method _new() constructor
    
   
   	//Métodos
	method doRefresh()
	method initControl()
  method doRender()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMPanel
Cria uma nova instância de HTMPanel

@param      oOwner objeto pai
@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method HTMPanel(aoRendered) class HTMPanel

   paramtype 0 var aoRendered as object
   
   ::HTMWidget(aoRendered)
   aAdd(::FClassesName, "HTMPANEL")
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} initControl
Inicializa o controle 

@author    0000 - BI Team
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
  
method initControl() class HTMPanel
  ::FControl := JQPanel():JQPanel( self )
  ::FControl:lWithTagForm := ::getRendered():getWithTagForm()   //TODO: fazer um wrappwe no JQPanel
  ::FControl:FIDController := ::getRendered():getController():getName()    

return   

method doRender() class HTMPanel


return   

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Controla a renderização do objeto

@author    0000 - BI Team
@version   P11 
@since	   18/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class HTMPanel
  local oControl := ::getControl()
  local oRendered := ::getRendered()

  oControl:nScroll := oRendered:getScroll()
  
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
method _new() class HTMPanel

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _HTMPanel()
   if .F.
     _HTMPanel()
   endif
return