// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : MVC
// Fonte  : mvcAction - Definição da classe de ações
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCAction
Definição da classe de ações.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class MVCAction from MVCObject
  data ActioName        as property
  data SourceObject     as property
  data SendNotification as property
  data Params           as property
  data Return           as property

	method MVCAction(acActionName, aoSource) constructor
	method _endMVCAction()
	method _new() constructor
	method getSelf()
	method SetSelf()
                            
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCAction
Inicializa uma nova instância de definição de ação.

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@return    Instância do objeto
@paramater 
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method MVCAction(acActionName, aoSource) class MVCAction

  paramtype 0 var acActionName as character
  paramtype 1 var aoSource     as object

  ::MVCObject()
  aAdd(::FClassesName, "MVCACTION")
 
  ::FActioName        := upper(acActionName)
  ::FSourceObject     := aoSource
  ::FSendNotification := .F.
  ::FParams           := {}
  ::FReturn           := nil
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCAction
Finaliza o objeto.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
  ...
/*/
//-------------------------------------------------------------------------------------
method _endMVCAction() class MVCAction
                            
  ::FActioName        := nil
  ::FSourceObject     := nil
  ::FSendNotification := nil
  ::FReturn           := nil
  ::_endMVCObject()
  
return
      
method getActioName()        class MVCAction 

return ::FActioName

method getSourceObject()     class MVCAction 

return ::FSourceObject

method getSendNotification() class MVCAction 

return ::FSendNotification

method setSendNotification(alValue) class MVCAction 

  ::FSendNotification := alValue
  
return
  
method getParams() class MVCAction 

return ::FParams

method setParams(axValue) class MVCAction 

  ::FParams := axValue
  
return
  
method getReturn() class MVCAction 

return ::FReturn

method setReturn(axValue) class MVCAction 

  ::FReturn := axValue
  
return

method getSelf() class MVCAction 

return ::getSourceObject()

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
method _new() class MVCAction

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCAction()

  if .f.
    _MVCAction()
  endif  

return