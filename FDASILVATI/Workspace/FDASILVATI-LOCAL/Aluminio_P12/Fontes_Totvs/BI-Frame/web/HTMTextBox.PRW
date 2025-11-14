// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Web
// Fonte  : HTMTextBox - Definição básica da classe de componentes HTML 
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido     | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMTextBox
Classe base que representa um componente visual container ADVPL

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class HTMTextBox from HTMWidget
   data FValue
   
   //Construtor
   method HTMTextBox() constructor

	method _new() constructor


   //Method
   method doRefresh() 
   method doRender()
   method initControl()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMTextBox
Cria uma nova instância de HTMTextBox

@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method HTMTextBox(aoRendered) class HTMTextBox
   local cType
   
   paramtype 0 var aoRendered as object
   
   ::HTMWidget(aoRendered)
   aAdd(::FClassesName, "HTMTEXTBOX")

   

   cType := aoRendered:getValueType()
   if cType == "C"
      ::FValue := space(aoRendered:getValueLen())
   elseif cType == "N"
      ::FValue := 0
   elseif cType == "D"
      ::FValue := ctod("dd/mm/yyyy")
   endif

return    

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} initControl
Inicializa o controle 

@author    0000 - BI Team
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initControl() class HTMTextBox
	::FControl := JQGet():JQGet(self)
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRender
Método que força a atualização do objeto

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRender() class HTMTextBox
   local oControl := ::getControl()

   oControl:nMaxlen := ::getRendered():getValueLen()    
   oControl:picture := ::getRendered():getPicture()
   oControl:lPassword := ::getRendered():getPassword()
   oControl:lMultiline := ::getRendered():getMultiline()
   oControl:cValueType := ::getRendered():getValueType()
return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Atualiza as propriedades do objeto atual

@author    0000 - BI Team
@version   P11 
@since	   18/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class HTMTextBox
   local oControl := ::getControl()

   oControl:cValue := rTrim(cBIStr(::FRendered:getValue()))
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
method _new() class HTMTextBox

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _HTMTextBox()
   if .F.
         _HTMTextBox()
   endif
return