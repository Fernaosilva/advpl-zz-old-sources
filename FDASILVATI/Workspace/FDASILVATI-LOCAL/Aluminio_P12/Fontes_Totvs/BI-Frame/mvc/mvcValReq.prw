// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : MVC
// Fonte  : mvcValReq - Validação de campo obrigatório
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"
#include "bifMvcVReq.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} mvcValRequired
Definição da classe para validação do tamanho do valor informado.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class mvcValRequired from MVCValidator
  
	method mvcValRequired(aoField, anMinLen, anMaxLen) constructor
	method _new() constructor

	method execute()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} mvcValRequired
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
method mvcValRequired(aoField) class mvcValRequired


 ::MVCValidator(aoField)
 aAdd(::FClassesName, "MVCVALREQUIRED")

 ::FErrorMsg := STR0001 + aoField:getLabel() //"Campo obrigatório: "
  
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
method execute() class mvcValRequired
  local xValue, lRet

  xValue := ::getValue()      
  lRet := !empty(xValue)
 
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
method _new() class mvcValRequired

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _mvcValRequired()

  if .f.
    _mvcValRequired()
  endif  

return