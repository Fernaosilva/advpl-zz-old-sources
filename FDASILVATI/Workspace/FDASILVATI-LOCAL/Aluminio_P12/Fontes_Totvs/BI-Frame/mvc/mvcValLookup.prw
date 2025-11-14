// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : MVC
// Fonte  : MVCValLookup - Validação de existencia de registro em outro modelo. 
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCValLookup
Validação de existencia de registro em outro modelo com retorno de valores.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class MVCValLookup from MVCValExists
  data FResultList
    
	method MVCValLookup() constructor
	method _new() constructor
	method _endMVCValLookup()

	method getResultText()
  method getTargetModel()
  method getCommand()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCValLookup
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
method MVCValLookup(aoField, anAliasID, acKeyList) class MVCValLookup

 paramtype 0 var aoField as object
 paramtype 1 var anAliasID as numeric

 ::MVCValExists(aoField, anAliasID, { "ID" } ) //TODO: Pegar a primaryKey
 
 aAdd(::FClassesName, "MVCVALLOOKUP")
              
 ::FResultList := {}     
 aEval(acKeyList, { |x| aAdd(::FResultList, alltrim(upper(x))) })
   
return

method _endMVCValLookup() class MVCValLookup

 ::FResultList :=  nil
 ::_endMVCValExists()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getResultText
Retorna um texto com os valores dos campos de resultado

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@return    Instância do objeto
@paramater aoField, "dono" do objeto
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method getResultText() class MVCValLookup
  local aRet := {}, oModel := ::getModel():getModelByAlias(::FAliasID) //

  aEval(::FResultList, { |x| aAdd(aRet, oModel:getField(x):getValue()) })
  
return bifwConcatWSep("-", aRet)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getTargetModel
Retorna o modelo alvo do lookup

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@return    Instância do objeto
@paramater aoField, "dono" do objeto
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method getTargetModel() class MVCValLookup

return ::getModel():FModels[::FAliasID, 1 ] //TODO: Encapsular

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getCommand
Retorna o comando a ser executado para o lookup

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@return    Instância do objeto
@paramater aoField, "dono" do objeto
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method getCommand() class MVCValLookup

return ::getModel():FModels[::FAliasID, 3] //TODO: Encapsular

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
method _new() class MVCValLookup

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCValLookup()

  if .f.
    _MVCValLookup()
  endif  

return