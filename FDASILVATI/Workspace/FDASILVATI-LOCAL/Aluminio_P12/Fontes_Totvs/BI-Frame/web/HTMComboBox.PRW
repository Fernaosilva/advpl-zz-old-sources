// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Web
// Fonte  : HTMComboBox - Definição básica da classe de componentes HTML
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido     | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMComboBox
Classe base que representa um componente visual HTML

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class HTMComboBox from HTMWidget
  //Construtor
  method HTMComboBox() constructor
	method _new() constructor
   //Destrutor
  method _endHTMComboBox()
   
   method doRender()
   method doRefresh()
   method doChangeValue()

   method initControl()	
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMComboBox
Cria uma nova instância de HTMComboBox

@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method HTMComboBox(aoRendered) class HTMComboBox
   
   paramtype 0 var aoRendered as object
   
   ::HTMWidget(aoRendered)
   aAdd(::FClassesName, "HTMCOMBOBOX")

return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endHTMComboBox
Finaliza a instância de HTMComboBox

@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endHTMComboBox class HTMComboBox
   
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
method initControl() class HTMComboBox
	::FControl := JQComboBox():JQComboBox(self)
return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRender
Método que força a atualização do objeto

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRender() class HTMComboBox
   local oControl := ::getControl()
return
            


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Atualiza as propriedades do objeto atual

@author    0000 - BI Team
@version   P11 
@since	   18/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class HTMComboBox
   local oControl := ::getControl()

   oControl:setItems( ::FRendered:getItems() )  
   oControl:setValue( ::FRendered:getValue() )

return


//-------------------------------------------------------------------------------------
method doChangeValue(xNewValue) class HTMComboBox

  //TODO: DISPARAR EVENTO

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
method _new() class HTMComboBox

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _HTMComboBox()
   if .F.
         _HTMComboBox()
   endif
return