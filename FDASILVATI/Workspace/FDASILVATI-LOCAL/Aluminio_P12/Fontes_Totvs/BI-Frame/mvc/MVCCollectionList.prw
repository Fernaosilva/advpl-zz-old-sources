// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Model
// Fonte  : MVCCollectionList - Definição da lista de coleções
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCCollectionList
Definição da classe para lista de coleções.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class MVCCollectionList from BIFWList
  data FMasterModel
  
	method MVCCollectionList() constructor
	method _new() constructor
	method _endMVCCollectionList()

  method addCollection()
  method getCollection()
  
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCCollectionList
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
method MVCCollectionList(aoMasterModel) class MVCCollectionList
     
  ::bifwList(, { |x,y| x:getName() == y:getName()})

  aAdd(::FClassesName, "MVCCOLLECTIONLIST")
  ::FMasterModel  := aoMasterModel
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCCollectionList
Finaliza a instancia.

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@return    
@paramater aoOwner, "dono" do objeto
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method _endMVCCollectionList() class MVCCollectionList

  ::_endbifwList()
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addCollection
Adiciona uma definição de coleção 

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		String
/*/
//-------------------------------------------------------------------------------------
method addCollection(acName, aaFieldsKey, acModel) class MVCCollectionList
  local oCollection
    
  paramtype 0 var acName      as character
  paramtype 1 var aaFieldsKey as array
  paramtype 2 var acModel     as character

  oCollection := MVCCollection():MVCCollection(acName, aaFieldsKey, acModel, ::FMasterModel)
  
return ::addChild(oCollection)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getCollection
Recupera e prepara uma coleção especifica

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		String
/*/
//-------------------------------------------------------------------------------------
method getCollection(acName) class MVCCollectionList
  local oRet := nil, nPos

  paramtype 0 var acName as character, numeric

  if valType(acName) == "N"
    nPos := acName
  else
    acName := upper(acName)
    nPos := ascan(::getChildren(), { |x| x:getName() == acName } )
  endif  

  if !(nPos == 0)
    oRet := ::childByPos(nPos)
  endif
  
return oRet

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
method _new() class MVCCollectionList

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCCollList()

  if .f.
    _MVCCollList()
  endif  

return