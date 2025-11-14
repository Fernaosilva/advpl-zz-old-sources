// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : MVC
// Fonte  : MVCValidator - Definição da classe dummy de validação
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"
#include "bifMVCVld.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCValidator
Definição da classe para mapeamento de campo utilizado em Model.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class MVCValidator from MVCObject
   data Model    as property
   data Field    as property
   data ErrorMsg as property
   data Abort    as property

   method MVCValidator() constructor
   method _endMVCValidator()
	method _new() constructor

   method execute()
   method doExecute()
   method getValue()
   method getModelByAlias()
   method addError()
 
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCValidator
Inicializa uma nova instancia.

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@return    Instância do objeto
@paramater aoOwner, "dono" do objeto
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method MVCValidator(aoField) class MVCValidator

 paramtype 0 var aoField as object
     
 ::MVCObject()
 aAdd(::FClassesName, "MVCVALIDATOR")
                        
 ::FField := aoField
 ::FField:FValidators:addChild(self)
 ::FAbort := .f.
 ::FErrorMsg := STR0001 //"Falha durante a validação"
 
return
  
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCValidator
Finaliza a instancia.

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@return    Instância do objeto
@paramater aoOwner, "dono" do objeto
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method _endMVCValidator() class MVCValidator

  ::FField:FValidators:removeChild(self)
  ::FField := nil
  ::FModel := nil
  ::_endMVCObject()
 
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} execute
Gerencia a validação.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method execute() class MVCValidator
  local lRet := .t.

  if !empty(::getValue())
    lRet := ::doExecute()
    if !lRet                  
      ::addError(::getErrorMsg())
    endif

  endif
  
return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doExecute
Executa a validação.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method doExecute() class MVCValidator
  local lRet := .t.
  
return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addError
Adiciona mensagem de erro ao campo

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method addError(acMessage) class MVCValidator

  ::getField():addError( ::className(), acMessage )
  
return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ErrorMsg
Mensagem de erro.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method getErrorMsg() class MVCValidator

return ::FErrorMsg

method setErrorMsg(acValue) class MVCValidator

  ::FErrorMsg := acValue
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} abort
Indica que casa haja erro, o processo de validação de outros validadores não deve ser 
executado.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method getAbort() class MVCValidator

return ::FAbort

method setAbort(alValue) class MVCValidator

  ::FAbort := alValue
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getValue
Recupera o valor a ser validado.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method getValue() class MVCValidator
  
return ::getField():getValue()

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getModel
Recupera o modelp.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method getModel() class MVCValidator
  
return ::FModel

//-------------------------------------------------------------------------------------
method setModel( aoObject ) class MVCValidator

   ::FModel := aoObject
  
return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getModelByAlias
Recupera o modelo associado a um 'alias'.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method getModelByAlias(ancAlias) class MVCValidator
  
return ::getModel():getModelByAlias(ancAlias)
    
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getField
Recupera o campo ao qual a validação esta associada

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method getField() class MVCValidator
  
return ::FField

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
method _new() class MVCValidator

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCValidator()

  if .f.
    _MVCValidator()
  endif  

return