// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : MVC
// Fonte  : mvcNotify - Definição da classe de notificação
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCNotify
Definição da classe de ações.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class MVCNotify from MVCObject
  data Code             as property
  data Param            as property

	method MVCNotify(anCode, axParam) constructor
	method _new() constructor
	method _endMVCNotify()
                            
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCNotify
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
method MVCNotify(anCode, axParam) class MVCNotify

  paramtype 0 var anCode   as numeric, character

  ::MVCObject()
  aAdd(::FClassesName, "MVCNOTIFY")
 
  ::FCode   := anCode
  ::FParam  := axParam
  ::FSerializable	:= .F.
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCNotify
Finaliza o objeto.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
  ...
/*/
//-------------------------------------------------------------------------------------
method _endMVCNotify() class MVCNotify
                            
  ::FCode   := nil
  ::FParam  := nil
  ::_endMVCObject()
  
return
      
method getCode()        class MVCNotify 

return ::FCode

method getParam() class MVCNotify 

return ::FParam

method setParam(axValue) class MVCNotify 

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
method _new() class MVCNotify

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCNotify()

  if .f.
    _MVCNotify()
  endif  

return