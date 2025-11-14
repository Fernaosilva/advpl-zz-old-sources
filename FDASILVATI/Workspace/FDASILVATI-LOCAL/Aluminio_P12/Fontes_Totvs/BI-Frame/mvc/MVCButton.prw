// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : MVCButton - Widget Button
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCButton
Componente visual Button

@author		0000 - BI TEAM            
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCButton from MVCWidget
  
  data Operations as property
	data Caption    as property

	//Construtor
	method MVCButton() constructor 
	method _new() constructor
	
	method doClick()
		
	method doRender()
  method addOperation()
  
  method resetOperations()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCButton
Cria uma nova instância de MVCButton

@param     cName nome do objeto
@param     oOwner objeto pai
@param     oContainer container
@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCButton(cName) class MVCButton

	paramtype 0 var cName		as character

	::MVCWidget(cName)
	aAdd( ::FClassesName, "MVCBUTTON" )

  ::FEnabled := .T.
  ::FOperations := {}

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} render
Método para renderização do objeto

@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRender() class MVCButton
  
  if isNull(::FRender)
    ::FRender := ::getFactory():newButton(self)
  endif
 
  ::FRender:render()  

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doClick
Evento de tratamento do click do mouse

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doClick() class MVCButton
   local xRet := .T.
   
   ::event(EV_MOUSE_CLICK)
   
return xRet

// --------------------------------------------------------------------------------------
method getCaption() class MVCButton

return ::FCaption

// --------------------------------------------------------------------------------------
method setCaption(acValue) class MVCButton

   ::FCaption := acValue

return

// --------------------------------------------------------------------------------------
method getOperations() class MVCButton

return ::FOperations

// --------------------------------------------------------------------------------------
method resetOperations() class MVCButton
  
  ::FOperations := {}
  ::refresh()
  
return 

method addOperation(acCode, acCaption, abEvent) class MVCButton
  
  aAdd(::FOperations, { acCode, acCaption, abEvent} )

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _new
Inicializa uma nova instância do objeto para efetuar a deserealização.
NÃO UTILIZA-LA PARA INSTANCIAR UM OBJETO.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method _new() class MVCButton

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCButton()
	if .F.
    	_MVCButton()
	endif
return