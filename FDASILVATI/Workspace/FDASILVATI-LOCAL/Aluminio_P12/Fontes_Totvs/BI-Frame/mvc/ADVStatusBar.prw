// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte   : ADVStatusBar - Definição básica da classe de componentes ADVPL (container)
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVStatusBar
Classe base que representa um componente visual container ADVPL

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class ADVStatusBar from ADVWidget
   //Construtor
   method ADVStatusBar() constructor
   
   
   method doRefresh()
   method initControl()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVStatusBar
Cria uma nova instância de ADVStatusBar

@param      oOwner objeto pai
@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method ADVStatusBar(aoRendered) class ADVStatusBar

   paramtype 0 var aoRendered as object
   
   ::ADVWidget(aoRendered)
   aAdd(::FClassesName, "ADVSTATUSBAR")

return


//-------------------------------------------------------------------------------------
method doRefresh() class ADVStatusBar

	::getControl():SetMsg( ::FRendered:getMessage() )
	
return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} initControl
Inicializa o controle 

@author    0000 - BI TEAM            
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initControl() class ADVStatusBar

  ::FControl := TMsgBar():New( ::getRendered():getParent():getRender():getControl() )
  
return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _ADVStatusBar()
   if .F.
         _ADVStatusBar()
   endif
return