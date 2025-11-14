// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : MVC
// Fonte  : mvcValType - Validação do tipo de dado
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"
#include "bifMvcVTyp.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} mvcValType
Definição da classe para validação de faixas de valores

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class mvcValType from MVCValidator
  data Type as property
  
	method mvcValType(aoField, acType) constructor
	method _new() constructor

	method doExecute()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} mvcValType
Inicializa uma nova instancia.

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@return    Instância do objeto
@paramater aoField, "dono" do objeto
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method mvcValType(aoField, acType) class mvcValType

 paramtype 0 var aoField as object 
 paramtype 1 var acType  as character 
     
 ::MVCValidator(aoField)
 aAdd(::FClassesName, "MVCVALTYPE")

 ::FAbort := .t.   
 ::FType := upper(acType)
 ::FErrorMsg := STR0001 //"Valor não é o tipo esperado."
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} execute
Executa a validação.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method doExecute() class mvcValType
  local xValue := ::getValue()
  local lRet := .T.

  lRet := valType(xValue) == ::FType

  if !lRet
    ::addError(::getErrorMsg())
  endif  
     
return lRet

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
method _new() class mvcValType

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _mvcValType()

  if .f.
    _mvcValType()
  endif  

return