// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : MVC
// Fonte  : MVCRule - Definição da classe dummy de validação
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"
#include "bifMVCRule.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCRule
Definição da classe para mapeamento de campo utilizado em Model.

@author		0548 - Alan Cândido
@version  	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class MVCRule from MVCObject
  data Model    as property
  data ErrorMsg as property
  data Abort    as property

  method MVCRule() constructor
	method _new() constructor
  method _endMVCRule()

  method execute()
  method doExecute()

  method addError() 
  method prepCode()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCRule
Inicializa uma nova instancia.

@author     0548 - Alan Cândido
@version    P11 
@since	   15/07/2009
@return     Instância do objeto
@paramater  aoOwner, "dono" do objeto
@see        IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method MVCRule( aoModel ) class MVCRule

  paramtype 0 var aoModel as object
     
  ::MVCObject()
  aAdd( ::FClassesName, "MVCRULE" )
                        
  ::FModel := aoModel
  ::FModel:FRules:addChild( self )
  ::FAbort := .F.
  ::FErrorMsg := STR0001 //"Falha durante a validação"
 
return
  
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCRule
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
method _endMVCRule() class MVCRule

  ::FModel:FRules:removeChild(self)
  ::FModel := nil
  ::endMVCObject()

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
method execute() class MVCRule
	local lRet := ::doExecute()

	if !lRet
		::addError( ::getErrorMsg() )
	endif

return lRet


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doExecute
Executa a validação.

@author	0548 - Alan Cândido
@version	P11 
@since	15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method doExecute() class MVCRule
  
return .T.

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
method addError( acMessage ) class MVCRule

   ::getModel():addError( ::className(), acMessage )
  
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
method getErrorMsg() class MVCRule

return ::FErrorMsg

//-------------------------------------------------------------------------------------
method setErrorMsg(acValue) class MVCRule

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
method getAbort() class MVCRule

return ::FAbort

//-------------------------------------------------------------------------------------
method setAbort(alValue) class MVCRule

   ::FAbort := alValue
  
return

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
method getModel() class MVCRule
  
return ::FModel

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
method _new() class MVCRule

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} prepCode
Prepara o código para execução

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method prepCode(acCode) class MVCRule
  local cRet, nPos, cAux, nLen, nInd
                  
  cRet := acCode
  while ( nPos := at( "->", cRet ) ) > 0
    cAux  := substr( cCode, 1, nPos - 1 )
    cCode := substr( cCode, nPos + 2 )

    nLen  := len( cAux )
    for nInd := nLen to 1 step -1
      if substr( cAux, nInd, 1 ) $ " |()"
        cAux := substr( cAux, 1, nInd ) + "o:getModelByAlias('" + substr( cAux, nInd + 1 ) + "'):"
        cCode := cAux + cCode 
        exit
       endif  
    next
  enddo    

return cRet


    
// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCRule()

   if .F.
      _MVCRule()
   endif  

return