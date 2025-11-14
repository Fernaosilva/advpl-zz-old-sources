// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : MVC
// Fonte  : mvcValChar - Validação do conteudo dentro de um conjunto de caracteres
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"
#include "bifMvcVChr.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} mvcValChar
Definição da classe para validação de conteúdo dentro de um conjunto de caracteres

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class MVCVALCHAR from MVCValidator
  data Chars as property
  
	method mvcValChar(aoField, axChars) constructor
	method _new() constructor

	method doExecute()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} mvcValChar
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
method mvcValChar(aoField, axChars) class mvcValChar
  local aAux, nInd, nLen

  paramtype 0 var aoField  as object 
  paramtype 1 var axChars as character, array, numeric

  ::MVCValidator(aoField)
  aAdd(::FClassesName, "MVCVALCHAR")
   
  if valType(axChars) == "C"
    aAux := {}
    nLen := len(axChars)
    for nInd := 1 to nLen
      aAdd(aAux, substr(axChars, nInd, 1))
    next
  elseif valType(axChars) == "A"
    aAux := axChars
  else
    aAux := {}
    if axChars == VC_DIGITS 
      geraSeq(aAux, asc("0"), asc("9"))
    elseif axChars == VC_NUMBERS
      geraSeq(aAux, asc("0"), asc("9"))
      aAdd(aAux, ".")
      aAdd(aAux, "-")
    elseif axChars == VC_HEX
      geraSeq(aAux, asc("0"), asc("9"))
      geraSeq(aAux, asc("A"), asc("F"))
      geraSeq(aAux, asc("a"), asc("f"))
    elseif axChars == VC_ALPHA_UP
      geraSeq(aAux, asc("A"), asc("Z"))
    elseif axChars == VC_ALPHA_LO
      geraSeq(aAux, asc("a"), asc("z"))
    elseif axChars == VC_ALPHA
      geraSeq(aAux, asc("A"), asc("Z"))
      geraSeq(aAux, asc("a"), asc("z"))
    elseif axChars == VC_ASCII_000_031
      geraSeq(aAux, 0, 31)
    elseif axChars == VC_ASCII_032_127
      geraSeq(aAux, 32, 127)
    elseif axChars == VC_ASCII_128_255
      geraSeq(aAux, 128, 127)
    else
      RAISE ERROR "INVALID_ARG" MESSAGE STR0001 //"Parametro de sequencia de caracteres inválido."
    endif
  endif
 
 ::FChars := aClone(aAux)   

 ::FErrorMsg := STR0002 //"Valor não pertence ao conjunto de caracteres válidos."
  
return

static function geraSeq(aaAux, anI, anF)
  local nC
  
  for nC := anI to anF
    aAdd(aaAux, chr(nC))
  next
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
method doExecute() class mvcValChar
  local cValue := bifwStr(::getValue())
  local lRet := .T., nLen, nInd

  nLen := len(cValue)
  for nInd := 1 to nLen
    cChar := substr(cValue, nInd, 1)
    if ascan(::FChars, { |x| x == cChar} ) == 0
      lRet := .F.
      exit
    endif
  next    
   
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
method _new() class mvcValChar

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _mvcValChar()

  if .f.
    _mvcValChar()
  endif  

return