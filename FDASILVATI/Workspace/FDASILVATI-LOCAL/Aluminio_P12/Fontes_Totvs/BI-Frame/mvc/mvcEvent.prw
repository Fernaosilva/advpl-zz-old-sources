// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : MVC
// Fonte  : mvcEvent - Definição da classe de eventos
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCEvent
Definição da classe de ações.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class MVCEvent from MVCObject
  data Code             as property
  data SourceObject     as property
  data Param            as property

	method MVCEvent(anCode, aoSource) constructor
	method _new() constructor
	method _endMVCEvent()

	method getSelf()
	method getView()
                            
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCEvent
Inicializa uma nova instância de definição do evento.

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@return    Instância do objeto
@paramater 
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method MVCEvent(anCode, aoSource) class MVCEvent

  paramtype 0 var anCode       as numeric, character
  paramtype 1 var aoSource     as object

  ::MVCObject()
  aAdd(::FClassesName, "MVCEVENT")
 
  ::FCode          := anCode
  ::FSourceObject  := aoSource
  ::FParam         := nil
  ::FSerializable	 := .F.
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCEvent
Finaliza o objeto.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
  ...
/*/
//-------------------------------------------------------------------------------------
method _endMVCEvent()class MVCEvent
                            
  ::FCode             := nil
  ::FSourceObject     := nil
  ::FParam            := nil
  ::_endMVCObject()
  
return
      
method getCode()        class MVCEvent 

return ::FCode

method getSourceObject()     class MVCEvent 

return ::FSourceObject

method getSelf()     class MVCEvent 

return ::FSourceObject

method getView()     class MVCEvent 
  local oRet := ::FSourceObject:getView()

return iif(isNull(oRet), ::FSourceObject, oRet)

method getParam() class MVCEvent 

return ::FParam

method setParam(axValue) class MVCEvent 

  ::FParam := axValue
  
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
method _new() class MVCEvent

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCEvent()

  if .f.
    _MVCEvent()
  endif  

return