// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : HTMStatusBar - Definição da classe HTMStatusBar
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido     | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMStatusBar
Definição da classe HTMStatusBar

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class HTMStatusBar from HTMWidget
   //Construtor
   method HTMStatusBar() constructor

	method _new() constructor


   method initControl()
   method doRefresh()
   

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMStatusBar
Cria uma nova instância de HTMStatusBar

@param      oOwner objeto pai
@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method HTMStatusBar(aoRendered) class HTMStatusBar

   paramtype 0 var aoRendered as object
   
   ::HTMWidget(aoRendered)
   aAdd(::FClassesName, "HTMSTATUSBAR")

return                 


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} initControl
Inicializa o controle 

@author    0000 - BI Team
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initControl() class HTMStatusBar
	::FControl := JQMsgBar():JQMsgBar( self )

return   


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Atualiza as propriedades do objeto atual

@author    0000 - BI Team
@version   P11 
@since	   18/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class HTMStatusBar
	::getControl():SetMsg( ::fRendered:getMessage() )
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
method _new() class HTMStatusBar

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _HTMStatusBar()
   if .F.
     _HTMStatusBar()
   endif
return