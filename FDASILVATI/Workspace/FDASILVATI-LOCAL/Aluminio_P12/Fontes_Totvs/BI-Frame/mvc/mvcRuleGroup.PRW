// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : MVC
// Fonte  : MVCRuleGroup - Validação de dados
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"
#include "bifMvcRGrp.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCRuleGroup
Definição da classe para validação de dados.

@author    0548 - Alan Cândido
@version   P11 
@since     15/07/2009

/*/
//-------------------------------------------------------------------------------------
class MVCRuleGroup from MVCRule
  data Cargo     as property
  data FieldList as property
  
  method MVCRuleGroup() constructor
	method _new() constructor

  method doExecute()
  method addRequireField()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCRuleGroup
Inicializa uma nova instancia.

@author    0548 - Alan Cândido
@version   P11 
@since     15/07/2009
@return    Instância do objeto
@paramater aoField, "dono" do objeto
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method MVCRuleGroup( aoModel, acCode) class MVCRuleGroup

   paramtype 0 var aoModel     as object 
   paramtype 1 var acCode      as character

   ::MVCRule( aoModel )
   aAdd( ::FClassesName, "MVCRuleGroup" )
   ::FCargo := &(::prepCode(acCode))
   ::FFieldList := {}
   
return
  
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} execute
Executa a validação.

@author   0548 - Alan Cândido
@version  P11 
@since    15/07/2009
@return
@sample
/*/
//-------------------------------------------------------------------------------------
method doExecute() class MVCRuleGroup
	local lRet := .t.
	local nInd, nLen, xValue

	if eval(::FCargo, ::getModel())
	  nLen := len(::FFieldList)
    for nInd := 1 to nLen
      xValue := ::FFieldList[nInd, 2]:getValue()
      if valType(xValue) == "C"
        xValue := trim(xValue)
      endif  
      if empty(xValue)
        ::addError(STR0001 + ::FFieldList[nInd, 2]:getLabel()) //"Campo obrigatório: "
        lRet := .f.
      endif
    next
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
method _new() class MVCRuleGroup

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addRequireField
Adiciona campos a serem validos e estes tornam-se obrigatórios se a condição do grupo for satisfeita

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method addRequireField(acFieldName) class MVCRuleGroup
  local nPos
  
  paramtype 0 var acFieldname as character

  acFieldName := upper(acFieldName)  
  nPos := ascan(::FFieldList, {|x| x[1] == acFieldName})

  if nPos == 0
    aAdd(::FFieldList, { acFieldName, ::getModel():getField(acFieldName) } )
  else 
    RAISE DUPLICATE OBJECT ID acFieldName
  endif  
// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCRuleGroup()

   if .F.
      _MVCRuleGroup()
   endif  

return