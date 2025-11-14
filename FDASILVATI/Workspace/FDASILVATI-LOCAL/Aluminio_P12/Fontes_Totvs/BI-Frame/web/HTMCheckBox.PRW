// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Web
// Fonte  : HTMCheckBox - Definição básica da classe de componentes HTML (container)
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido     | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMCheckBox
Classe base que representa um componente visual container HTML

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class HTMCheckBox from HTMWidget
  
   //Construtor
  method HTMCheckBox() constructor
	method _new() constructor
   //Destrutor
   method _endHTMCheckBox()

   method doRender()
   method doRefresh()
   method initControl()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMCheckBox
Cria uma nova instância de HTMCheckBox

@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method HTMCheckBox(aoRendered) class HTMCheckBox

   paramtype 0 var aoRendered as object

   ::HTMWidget(aoRendered)
   aAdd(::FClassesName, "HTMCHECKBOX")

return   

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endHTMCheckBox
Finaliza a instância de HTMCheckBox

@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endHTMCheckBox class HTMCheckBox

  ::_endHTMWidget()

return   

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} initControl
Inicializa o controle 

@author    0000 - BI Team
@version   P11 
@since     18/11/2009
/*/
//-------------------------------------------------------------------------------------
method initControl() class HTMCheckBox
	::FControl := JQCheckBox():JQCheckBox(self)
return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRender
Método que força a atualização do objeto

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRender() class HTMCheckBox
   
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Atualiza as propriedades do objeto atual

@author    0000 - BI Team
@version   P11 
@since	   18/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class HTMCheckBox
   local oControl := ::getControl()

   oControl:lValue := ::FRendered:getValue()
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
method _new() class HTMCheckBox

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _HTMCheckBox()
   if .F.
         _HTMCheckBox()
   endif
return