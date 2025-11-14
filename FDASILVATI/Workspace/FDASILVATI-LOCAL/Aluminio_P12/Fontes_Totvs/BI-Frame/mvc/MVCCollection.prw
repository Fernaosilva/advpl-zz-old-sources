// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Model
// Fonte  : MVCCollection - Definição de coleção
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCCollection
Definição de coleção

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class MVCCollection from BIFWObject
  data FMasterModel
  data FFilter

  data Name        as property
  data FieldsKey   as property
  data ModelName   as property
  data Model       as property
  data ViewName    as property

	method MVCCollection() constructor
	method _new() constructor
	method _endMVCCollection()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCCollection
Inicializa uma nova instância de definição de filtro.

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@return    Instância do objeto
@paramater aoOwner, "dono" do objeto
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method MVCCollection(acName, aaFieldsKey, acModel, aoMasterModel) class MVCCollection

 paramtype 0 var acName      as character
 paramtype 1 var aaFieldsKey as array
 paramtype 2 var acModel     as character
     
 ::FName      := upper(acName)
 ::FFieldsKey := aClone(aaFieldsKey)
 ::FModelName := acModel
 ::FModel     := nil
 ::FViewName  := ""
 ::FMasterModel := aoMasterModel

 ::BIFWObject()
 aAdd(::FClassesName, "MVCCOLLECTION")

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCCollection
Finaliza a instancia.

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@sample
/*/
//-------------------------------------------------------------------------------------
method _endMVCCollection() class MVCCollection 
  
 ::FName      := nil
 ::FFieldsKey := nil
 ::FModelName := nil
 ::FModel     := nil
 ::FViewName  := nil
 ::FMasterModel := nil
 ::_endBIFWObject()
 
return
      
method getName() class MVCCollection 

return ::FName
  
method getFieldsKey() class MVCCollection 

return ::FFieldsKey
 
method getModelName() class MVCCollection 

return ::FModelName

method getModel() class MVCCollection 
  local aKey, aKeyMaster, aAux, cAux
  
  aKeyMaster := ::FMasterModel:getPkFields()
  if isNull(::FModel)
     ::FModel := biGetModel(::getModelName(), ::getName())
     aKey := ::getFieldsKey()
     aAux := {}
     aEval(aKey, { |x, i| aAdd(aAux, x + " = _master_model_" + aKeyMaster[i] )}) 
     ::FFilter := bifwConcatWSep(" .and. ", aAux)
  endif   

  cAux := ::FFilter
  aEval(aKeyMaster, { |x| cAux := strTran(cAux, "_master_model_" + x, ::FMasterModel:getField(x):getStrValue(.t.))})
  ::FModel:setFilter(cAux)
     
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
method _new() class MVCCollection

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCCollection()

  if .f.
    _MVCCollection()
  endif  

return