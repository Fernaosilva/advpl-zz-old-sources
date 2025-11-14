// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : MVC
// Fonte  : mvcValCustom - Validação de dados customizada
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} mvcValCustom
Definição da classe para validação de dados customiza.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class mvcValCustom from MVCValidator
  data Cargo as property
  
	method mvcValCustom(aoField, abCode) constructor
	method _new() constructor

	method doExecute()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} mvcValCustom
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
method mvcValCustom(aoField, acCode, acMessage) class mvcValCustom
  local bCode, cAux, cCode, nInd, oModel
  
  paramtype 0 var aoField as object 
  paramtype 1 var acCode  as character
  paramtype 2 var acMessage as character optional

  ::MVCValidator(aoField)
  aAdd(::FClassesName, "MVCVALCUSTOM")

  cCode := acCode
  while (nPos := at("->", cCode)) > 0
    cAux := substr(cCode, 1, nPos - 1)
    cCode := substr(cCode, nPos+2)
    nLen := len(cAux)
    for nInd := nLen to 1 step -1
      if substr(cAux, nInd, 1) $ " |()"
        cAux := substr(cAux, 1, nInd) + "o:getModelByAlias('" + substr(cAux, nInd+1) + "'):"
        cCode := cAux + cCode 
        exit
      endif
    next
  enddo    

  bCode := &(cCode)
 
  ::FCargo := bCode
  
  ::FErrorMsg := acMessage
  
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
method doExecute() class mvcValCustom
  local lRet := .T., cMsgErro := ""

  lRet := eval(::FCargo, self, @cMsgErro)

  if !lRet
    if !empty(cMsgErro)
      ::setErrorMsg(cMsgErro)
    endif  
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
method _new() class mvcValCustom

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _mvcValCustom()

  if .f.
    _mvcValCustom()
  endif  

return