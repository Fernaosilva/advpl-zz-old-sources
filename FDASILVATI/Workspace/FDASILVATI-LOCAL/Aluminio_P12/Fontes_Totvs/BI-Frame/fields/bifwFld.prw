// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Fields
// Fonte  : BIFWFld - Definição de campo
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIFWFld
Definição da classe básica para definição de campos.

@author    0548 - Alan Cândido
@version   P11
@since     15/07/2009

/*/
//-------------------------------------------------------------------------------------
class BIFWFld from BIFWObject
   data Name           as property
   data Type           as property
   data Len            as property
   data NDec           as property
   data Value          as property
   data oldValue       as property
   data valuesList     as property
   data Label          as property
   data AutoInc        as property
   data LookupDef      as property

   data Initialize     as property
   data Validators     as property
   data Errors         as property
   data AbortValidator as property
   
   data TransfFrom     as property
   data TransfTo       as property
   data CalcExp        as property

   data FChanged

   method BIFWFld(acName, acType, anLen, anNDec, anMin, anMax) constructor
	method _new() constructor
   method _endBIFWFld()

   method isValid()
   method addError(acCodeError, acMsg)

   method isMultiValues()
   method isRequired()
   method initDefault()

   method getStrValue()
   method isLookup()
   method getResultLookup()

   method getTransfValue()
   method setTransfValue()

   method isChanged()
   method setChanged()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIFWFld
Inicializa uma nova instância de definição de campo.

@author    0548 - Alan Cândido
@version   P11
@since      15/07/2009
@return    Instância do objeto
@paramater aoOwner, "dono" do objeto
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method BIFWFld(acName, acType, anLen, anNDec, anMin, anMax, acLabel) class BIFWFld

   paramtype 0 var acName    as character
   paramtype 1 var acType    as character
   paramtype 2 var anLen     as numeric
   paramtype 3 var anNDec    as numeric
   paramtype 4 var anMin     as numeric
   paramtype 5 var anMax     as numeric
   paramtype 6 var acLabel   as character

   ::FName := upper(acName)
   ::FType := acType
   ::FLen  := anLen
   ::FNDec := anNDec
   ::FValue := nil
   ::FOldValue := nil
   ::FErrors := nil
   ::FLabel := acLabel

   ::FTransfFrom := nil
   ::FTransfTo   := nil
   ::FCalcExp    := nil
   
   ::FChanged := .F.

   ::BIFWObject()
   aAdd(::FClassesName, "BIFWFLD")

   ::FValidators := BIFWList():BIFWList()
   ::FInitialize := ::initDefault()

   if ::FType == "N"
      if ((::FLen - 2) < ::FNDec) .or. (::FLen < anMin ) .or. (::FNDec < 0) .or. ((::FLen + ::FNDec + 1) > anMax)
         RAISE INVALID PARAM anLen MESSAGE "Tamanho inválido para o tipo [N]. Usar -> 0 < (Tamanho + Decimais + 1) < 19"
      endif
   elseif (::FLen < anMin .or. ::FLen > anMax)
      RAISE INVALID PARAM anLen MESSAGE "Tamanho inválido para o tipo [" + ::FType + +"]. Usar min/max -> " + bifwStr(anMin) + "/" + bifwStr(anMax)
   endif

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endBIFWFld()
Finaliza a instancia.

@author    0548 - Alan Cândido
@version   P11
@since      15/07/2009
@return
@paramater aoOwner, "dono" do objeto
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method _endBIFWFld() class BIFWFld

  release object ::FValidators

  ::FName := nil
  ::FType := nil
  ::FLen  := nil
  ::FNDec := nil
  ::FValue := nil
  ::FOldValue := nil
  ::FInitialize := nil
  ::FErrors     := nil 

  ::FTransfFrom := nil
  ::FTransfTo   := nil
  ::FCalcExp    := nil

  ::_endBIFWObject()
  
return

method getName() class BIFWFld

return ::FName

method setName(acValue) class BIFWFld

   ::FName := upper(acValue)

return

method getType() class BIFWFld

return ::FType

method setType(acValue) class BIFWFld

   ::FType := acValue

return

method getLen() class BIFWFld

return ::FLen

method setLen(anValue) class BIFWFld

   ::FLen := anValue

return

method getNDec() class BIFWFld

return ::FNDec

method setNDec(anValue) class BIFWFld

   ::FNDec := anValue

return

method getValue() class BIFWFld
   local xRet  := nil
   local aCalc := ::getCalcExp()

   if isNull( aCalc )
      xRet := ::FValue
   else
      xRet := eval(aCalc[1], aCalc[2], self)
   endif

return xRet

method setValue(axValue) class BIFWFld
  
  if !isNull(::getCalcExp())
    RAISE CALCULATED FIELD (::getName())
  endif

  if isNull(::FOldValue)
    ::FOldValue := ::FValue
  endif

  ::FValue := axValue
  
return

method getOldValue() class BIFWFld

return ::FOldValue

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} Initialize
Indica code-block de inicialização. O codeblock receberá como parametro o objeto que esta
sendo inicializado e deverá retornar o valor de inicialização.

@author      0548 - Alan Cândido
@version   P11
@since      15/07/2009
@return
@sample
/*/
//-------------------------------------------------------------------------------------
method getInitialize() class BIFWFld

return ::FInitialize

//-------------------------------------------------------------------------------------
method setInitialize(axValue) class BIFWFld

   ::FInitialize := axValue

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getValidators
Recupera a lista de validadores

@author      0548 - Alan Cândido
@version   P11
@since      15/07/2009
@return
@sample
/*/
//-------------------------------------------------------------------------------------
method getValidators() class BIFWFld

return ::FValidators

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} isValid
Indica se o campo é válido ou não.

@author      0548 - Alan Cândido
@version   P11
@since      15/07/2009
@return
@sample
/*/
//-------------------------------------------------------------------------------------
method isValid() class BIFWFld
   local oValList := ::getValidators()
   local nLen := oValList:childCount()
   local oVal
   local lRet := .T., nInd

   ::FErrors := {}
   ::FAbortValidator := .F.
   for nInd := 1 to nLen
     oVal := oValList:childByPos(nInd)

     if !oVal:execute()
        lRet := .F.

        if oVal:getAbort()
           ::FAbortValidator := .T.
           exit
        endif

     endif
   next

return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addError
Adiciona mensagem de erro.

@author      0548 - Alan Cândido
@version   P11
@since      15/07/2009
@return
@sample
/*/
//-------------------------------------------------------------------------------------
method addError(acCodeError, acMsgError) class BIFWFld

   paramtype 0 var acCodeError as character
   paramtype 1 var acMsgError as character

   aAdd(::FErrors, { acCodeError, acMsgError })

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getErrors
Lista de erros gerados durante a execução das validações.

@author      0548 - Alan Cândido
@version   P11
@since      15/07/2009
@return
@sample
/*/
//-------------------------------------------------------------------------------------
method getErrors() class BIFWFld

return ::FErrors


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getErrors
Indica se o processo de validação foi cancelado (abort).

@author      0548 - Alan Cândido
@version   P11
@since      15/07/2009
@return
@sample
/*/
//-------------------------------------------------------------------------------------
method getAbortValidator() class BIFWFld

return ::FAbortValidator

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} isMultiValues
Indica se o campo é multi-valorado

@author      0548 - Alan Cândido
@version   P11
@since      15/07/2009
@return
@sample
/*/
//-------------------------------------------------------------------------------------
method isMultiValues() class BIFWFld
   local oValidators, nPos

   if valType(::FValuesList) == "U"
      oValidators := ::getValidators()
      nPos := oValidators:scan({ |x| x:instanceOf("mvcValSetValues")})
      if nPos > 0
         ::FValuesList := oValidators:childByPos(nPos)
      endif
   endif

return valType(::FValuesList) == "O"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} isRequired
Indica se o campo é requerido

@author      0000 - BI TEAM            
@version    P11
@since      15/07/2009
/*/
//-------------------------------------------------------------------------------------
method isRequired() class BIFWFld
   local oValidators, nPos, lRet := .F.

//if valType(::FValuesList) == "U"   //TODO: verificar se esta correto e se é necessário
      oValidators := ::getValidators()
      nPos := oValidators:scan({ |x| x:instanceOf("MVCVALREQUIRED")})
      lRet := (nPos > 0)
//   endif

return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} isLookup
Indica se o campo possue "lookup"

@author      0000 - BI TEAM            
@version    P11
@since      15/07/2009
/*/
//-------------------------------------------------------------------------------------
method isLookup() class BIFWFld
   local oValidators, nPos

   if isNull(::FLookupDef)
      oValidators := ::getValidators()
      nPos := oValidators:scan({ |x| x:instanceOf("MVCVALLOOKUP")})
      if (nPos > 0)
        ::FLookupDef := oValidators:childByPos(nPos)
      else
        ::FLookupDef := .f.
      endif
   endif

return valType(::FLookupDef) == "O"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} lookupResult
Recupera o resultado de "lookup"

@author      0000 - BI TEAM            
@version    P11
@since      15/07/2009
/*/
//-------------------------------------------------------------------------------------
method getResultLookup() class BIFWFld
   local cRet := ::getStrValue()

   if ::isLookup()
     cRet := ::FLookupDef:getResultText()
   endif

return cRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getLookupDef
Recupera a propriedade LookupDef

@author      0000 - BI TEAM            
@version    P11
@since      15/07/2009
/*/
//-------------------------------------------------------------------------------------
method getLookupDef() class BIFWFld

return iif(valType(::FLookupDef) == "O", ::FLookupDef, nil)


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getValuesList
Recupera a lista de valores do campo

@author      0548 - Alan Cândido
@version   P11
@since      15/07/2009
@return
@sample
/*/
//-------------------------------------------------------------------------------------
method getValuesList() class BIFWFld
   local oValidators, nPos, aRet := {}

   if valType(::FValuesList) == "U"
      oValidators := ::getValidators()
      nPos := oValidators:ascan({ |x| x:instanceOf("mvcValSetValues")})

      if nPos > 0
         ::FValuesList := oValidators:childByPos(nPos)
         aRet := ::FValuesList:getDataset()
      endif
   else
      aRet := ::FValuesList:getDataset()
   endif

return aRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getLabel
Retorna o label do campo.

@author      0548 - Alan Cândido
@version     P11
@since      15/07/2009
@return
@sample
/*/
//-------------------------------------------------------------------------------------
method getLabel() class BIFWFld

return ::FLabel

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getAutoInc
Retorna a propriedade AutoInc

@author      0548 - Alan Cândido
@version     P11
@since      15/07/2009
@return
@sample
/*/
//-------------------------------------------------------------------------------------
method getAutoInc() class BIFWFld

return ::FAutoInc

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setAutoInc
Ajusta a propriedade AutoInc

@author      0548 - Alan Cândido
@version     P11
@since      15/07/2009
@return
@sample
/*/
//-------------------------------------------------------------------------------------
method setAutoInc(alValue) class BIFWFld

   paramtype 0 var alValue as logical

   if alValue
     if !(::getType() $ "CN")
//    RAISE INVALID PARAM "AutoInc" MESSAGE "Opção 'AutoInc' só pode ser utilizado em campos do tipo 'numérico' ou 'caracter'"
     endif

     ::FAutoInc := alValue
   endif

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} initDefault
Retorna o inicializador padrão do campo conforme o tipo

@author      0548 - Alan Cândido
@version     P11
@since      15/07/2009
@return
@sample
/*/
//-------------------------------------------------------------------------------------
method initDefault() class BIFWFld
   local cType := ::getType()
   local bRet := nil

   if cType == "C"
      bRet := {|n| space(n) }
   elseif ::FType == "M"
      bRet := {|| space(255) } //TODO: verificar inicialização default de campo memo
   elseif ::FType == "N"
      bRet := {|| 0 }
   elseif ::FType == "D"
      bRet := {|| ctod("dd/mm/yyyy") }
   elseif ::FType == "L"
      bRet := {|| .F. }
   endif

return bRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getStrValue
Retorna o valor do campo em formato string, podendo ser para uso em macro ou não

@author      0548 - Alan Cândido
@version     P11
@since      15/07/2009
@return
@sample
/*/
//-------------------------------------------------------------------------------------
method getStrValue(alMacro) class BIFWFld

   paramtype 0 var alMacro as logical default .f.

return bifwStr(::getValue(), alMacro)


//-------------------------------------------------------------------------------------
method getTransfFrom() class BIFWFld

return ::FTransfFrom

//-------------------------------------------------------------------------------------
method setTransfFrom( abValue ) class BIFWFld

   ::FTransfFrom := abValue

return

//-------------------------------------------------------------------------------------
method getTransfTo() class BIFWFld

return ::FTransfTo

//-------------------------------------------------------------------------------------
method setTransfTo( abValue ) class BIFWFld

   ::FTransfTo := abValue

return

//-------------------------------------------------------------------------------------
method getCalcExp() class BIFWFld

return ::FCalcExp

//-------------------------------------------------------------------------------------
method setCalcExp( abValue, aoModel) class BIFWFld

   ::FCalcExp := { abValue, aoModel }

return

//-------------------------------------------------------------------------------------
method getTransfValue() class BIFWFld

   local xRet := nil
   local bTo  := nil

   bTo := ::getTransfTo()

   if isNull( bTo )
      xRet := ::getValue()
   else
      xRet := eval( bTo, self )
   endif

return xRet

//-------------------------------------------------------------------------------------
method setTransfValue( axValue ) class BIFWFld

   local xValue := nil
   local bFrom  := nil

   bFrom := ::getTransfFrom()

   if isNull( bFrom )
      xValue := axValue
   else
      xValue := eval( bFrom, axValue, self )
   endif

   ::setValue( xValue )

return

//-------------------------------------------------------------------------------------
method isChanged() class BIFWFld

return ::FChanged

//-------------------------------------------------------------------------------------
method setChanged( alValue ) class BIFWFld

   ::FChanged := alValue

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
method _new() class BIFWFld

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _BIFWFld()

   if .f.
      _BIFWFld()
   endif

return