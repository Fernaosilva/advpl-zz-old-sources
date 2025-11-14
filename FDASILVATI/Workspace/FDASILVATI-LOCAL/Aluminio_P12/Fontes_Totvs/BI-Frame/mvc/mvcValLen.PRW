// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : MVC
// Fonte  : mvcValLen - Validação do tamanho do valor
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"
#include "bifMvcVLen.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} mvcValLen
Definição da classe para validação do tamanho do valor informado.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class mvcValLen from MVCValidator
  data MinLen as property
  data MaxLen as property
  
	method mvcValLen(aoField, anMinLen, anMaxLen) constructor
	method _new() constructor

	method doExecute()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} mvcValLen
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
method mvcValLen(aoField, anMinLen, anMaxLen) class mvcValLen

 paramtype 0 var aoField  as object 
 paramtype 1 var anMinLen as numeric optional
 paramtype 2 var anMaxLen as numeric optional
     
 if valType(anMinLen) == "U" .and. valType(anMaxLen) == "U"
   RAISE ERROR "INVALID_ARG" MESSAGE STR0001 //"Tamanhos mínimo ou máximo devem ser informado."
 elseif valType(anMinLen) == "N" .and. valType(anMaxLen) == "N"
   if anMaxLen < anMinLen                            
     RAISE ERROR "INVALID_ARG" MESSAGE STR0002 //"Tamanho mínimo deve ser igual ou menor que máximo."
   endif
 endif

 ::MVCValidator(aoField)
 aAdd(::FClassesName, "MVCVALLEN")
   
 ::FMinLen := anMinLen
 ::FMaxLen := anMaxLen
 ::FErrorMsg := STR0003 //"Tamanho fora dos limites."

 if !isNull(::FMinLen)
   ::FErrorMsg += STR0004 + bifwStr(::FMinLen) //" Mínimo: "
 endif  

 if !isNull(::FMaxLen)
   ::FErrorMsg += STR0005 + bifwStr(::FMaxLen) //" Máximo: "
 endif  
  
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
method doExecute() class mvcValLen
  local xValue := ::getValue()
  local nLen := iif(isNull(xValue), 0, len(xValue))
  local lRet := .T.

  if !isNull(::FMinLen)
    lRet := lRet .and. (::FMinLen <= nLen)
  endif  

  if !isNull(::FMaxLen)
    lRet := lRet .and. (nLen <= ::FMaxLen)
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
method _new() class mvcValLen

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _mvcValLen()

  if .f.
    _mvcValLen()
  endif  

return