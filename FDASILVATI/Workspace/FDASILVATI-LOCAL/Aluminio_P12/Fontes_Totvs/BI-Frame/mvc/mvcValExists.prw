// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : MVC
// Fonte  : MVCValExists - Validação de existencia de registro em outro modelo. 
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCValidator
Validação de existencia de registro em outro modelo.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class MVCValExists from MVCValidator
  data FAliasID
  data FTargetModel
  data FTargetIndex
  data FKeyList
    
	method MVCValExists(aoField, anAliasID) constructor
	method _new() constructor
	method _endMVCValExists()

	method doExecute()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCValExists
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
method MVCValExists(aoField, anAliasID, acKeyList) class MVCValExists

 paramtype 0 var aoField as object
 paramtype 1 var anAliasID as numeric
     
 ::MVCValidator(aoField)
 aAdd(::FClassesName, "MVCVALEXISTS")

 ::FAliasID := anAliasID
 ::FTargetModel := nil
 ::FTargetIndex := nil
 ::FKeyList := aClone(acKeyList)
 ::FAbort := .t.
   
return

method _endMVCValExists() class MVCValExists

 ::FAliasID := nil
 ::FTargetModel := nil
 ::FTargetIndex := nil
 ::FKeyList :=  nil

 ::_endMVCValidator()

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
method doExecute() class MVCValExists
  local lRet := .t.
  local oIdxDef

  if isNull(::FTargetModel)
    ::FTargetModel := ::getModelByAlias(::FAliasID)
    oIdxDef := ::FTargetModel:getDAO():getIndexes()
    ::FTargetIndex := oIdxDef:searchIndex(::FKeyList)
    if ::FTargetIndex == 0
      index_nao_localizado()
    endif  
  endif
 
  lRet := ::FTargetModel:seek(::FTargetIndex, { ::getValue() } ) 
  if lRet 
    ::FTargetModel:updFromDAO()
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
method _new() class MVCValExists

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCValExists()

  if .f.
    _MVCValExists()
  endif  

return