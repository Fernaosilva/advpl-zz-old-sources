// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : MVC
// Fonte  : mvcValRange - Validação do valor em determinada faixa
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"
#include "bifMvcVRan.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} mvcValRange
Definição da classe para validação de faixas de valores

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class mvcValRange from MVCValidator
  data Min as property
  data Max as property
  
	method mvcValRange(aoField, axMin, axMax) constructor
	method _new() constructor

	method doExecute()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} mvcValRange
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
method mvcValRange(aoField, axMin, axMax) class mvcValRange

 paramtype 0 var aoField  as object 
     
 if valType(axMin) == "U" .and. valType(axMax) == "U"
   RAISE ERROR "INVALID_ARG" MESSAGE STR0001 //"Valor mínimo ou máximo deve ser informado."
 elseif !(valType(axMin) == "U") .and. !(valType(axMax) == "U")
   if aoField:getType() == "D"
     if valType(axMin) == "C"
       axMin := stod(axMin)
     endif  
     if valType(axMax) == "C"
       axMax := stod(axMax)
     endif  
   endif
   
   if valType(axMin) == valType(axMax)
     if axMax < axMin
       RAISE ERROR "INVALID_ARG" MESSAGE STR0002 //"Valor mínimo deve ser igual ou menor que máximo."
     endif
   else  
     RAISE ERROR "INVALID_ARG" MESSAGE STR0003 //"Valor mínimo e máximo devem ser do mesmo tipo."
   endif
 endif

 ::MVCValidator(aoField)
 aAdd(::FClassesName, "MVCVALRANGE")
   
 ::FMin := axMin
 ::FMax := axMax
 ::FErrorMsg := STR0004 //"Valor fora dos limites."

 if !isNull(::FMin)
   ::FErrorMsg += STR0005 + bifwStr(::FMin) //" Mínimo: "
 endif  

 if !isNull(::FMax)
   ::FErrorMsg += STR0006 + bifwStr(::FMax) //" Máximo: "
 endif  
  
return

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
method doExecute() class mvcValRange
  local xValue := ::getValue()
  local lRet := .T.

  if !isNull(::FMin)
    lRet := lRet .and. (::FMin <= xValue)
  endif  

  if !isNull(::FMax)
    lRet := lRet .and. (xValue <= ::FMax)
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
method _new() class mvcValRange

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _mvcValRange()

  if .f.
    _mvcValRange()
  endif  

return