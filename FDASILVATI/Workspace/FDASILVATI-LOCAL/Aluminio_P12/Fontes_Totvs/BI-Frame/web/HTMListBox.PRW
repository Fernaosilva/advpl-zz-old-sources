// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Web
// Fonte  : HTMListBox - Definição básica da classe de componentes HTML
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido     | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMListBox
Classe base que representa um componente visual HTML

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class HTMListBox from HTMWidget
   //Construtor
   method HTMListBox() constructor

	method _new() constructor
   //Destrutor
   method _endHTMListBox()

   method doRender()
   method doRefresh()
   method doChangeValue()
   
   method initControl()	
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMListBox
Cria uma nova instância de HTMComboBox

@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method HTMListBox(aoRendered) class HTMListBox
   
   paramtype 0 var aoRendered as object
   
   ::HTMWidget(aoRendered)
   aAdd(::FClassesName, "HTMLISTBOX")

return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endHTMListBox
Finaliza a instância de HTMComboBox

@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endHTMListBox() class HTMListBox
   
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
method initControl() class HTMListBox
	::FControl := JQListBox():JQListBox(self)
return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRender
Método que força a atualização do objeto

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRender() class HTMListBox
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
method doRefresh() class HTMListBox
   local oControl := ::getControl()

   oControl:setItems( ::FRendered:getItems() )  
   oControl:setValue( ::FRendered:getValue() )

return

	
//-------------------------------------------------------------------------------------
method doChangeValue(xNewValue) class HTMListBox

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
method _new() class HTMListBox

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _HTMListBox()
   if .F.
         _HTMListBox()
   endif
return