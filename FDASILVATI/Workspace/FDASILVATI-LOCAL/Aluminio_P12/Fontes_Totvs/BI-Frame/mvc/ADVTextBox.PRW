// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : ADVTextBox - Definição básica da classe de componentes ADVPL (container)
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVTextBox
Classe base que representa um componente visual container ADVPL

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class ADVTextBox from ADVWidget
   data FInitValue

   //Construtor
   method ADVTextBox() constructor

   //Destrutor
   method _endADVTextBox()
   
   method doRefresh()
   method initControl()
   method setValue()
   method getValue()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVTextBox
Cria uma nova instância de ADVTextBox

@param       oOwner objeto pai
@param       cCaption título da janela
@param       nTop coordenada vertical superior
@param       nLeft coordenada horizontal esquerda
@param       nWidth largura da janela
@param       nHeight altura da janela
@param       oContainer objeto container
@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method ADVTextBox(aoRendered) class ADVTextBox
   local cType
   
   paramtype 0 var aoRendered as object
   
   ::ADVWidget(aoRendered)
   aAdd(::FClassesName, "ADVTEXTBOX")

   cType := aoRendered:getValueType()
   if cType == "C"
      ::FInitValue := space(aoRendered:getValueLen())
   elseif cType == "M"
      ::FInitValue := space(aoRendered:getValueLen())
   elseif cType == "N"
      ::FInitValue := 0
   elseif cType == "D"
      ::FInitValue := ctod("//")
   endif

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVTextBox
Finaliza a instância de ADVTextBox

@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endADVTextBox() class ADVTextBox

   ::_endADVWidget()

return

method getValue() class ADVTextBox

return ::getRendered():getValue()

method setValue(axValue) class ADVTextBox
  
  ::getRendered():setValue(axValue)
//  ::refresh()
  
return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRender
Método que força a atualização do objeto

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class ADVTextBox
  local oControl := ::getControl()

  if !::FRendered:getMultiline()
    oControl:picture := ::FRendered:getPicture()
    oControl:lPassword := ::FRendered:getPassword()
  endif
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} initControl
Inicializa o controle 

@author    0000 - BI TEAM            
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initControl() class ADVTextBox
  local oRendered := ::getRendered()
                
  if oRendered:getMultiLine()
    ::FControl := TMultiGet():Create (oRendered:getParent():getRender():getControl(),,,,,,,,,,,,,,,,,,,,,,)
  else                
    ::FControl := TGet():Create(oRendered:getParent():getRender():getControl(),,,,,,,,,,,,,,,,,,,,,,,,,,,.T. )
    ::FControl:Picture := biFwDefPict( oRendered:getValueType(), oRendered:getValueLen(), oRendered:getValueDec() )

     if oRendered:isLookup()
       ::FControl:bF3 := { |o| ::getRendered():event(EV_LOOKUP) }
     endif
  endif  
  ::FControl:bsetGet := { |x| iif(pCount() == 0, ::getValue(), ::setValue(x) ) }
  
return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _ADVTextBox()
   if .F.
     _ADVTextBox()
   endif
return