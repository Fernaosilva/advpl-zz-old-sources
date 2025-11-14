// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Model
// Fonte  : MVCFilterList - Definição da lista de filtros
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCFilterList
Definição da classe para lista de filtros.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class MVCFilterList from BIFWList
  
	method MVCFilterList() constructor
	method _new() constructor
	method _endMVCFilterList()

  method addFilter()
  method getFilter()
  
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCFilterList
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
method MVCFilterList() class MVCFilterList
     
  ::bifwList(, { |x,y| x:getName() == y:getName()})

  aAdd(::FClassesName, "MVCFILTERLIST")
 
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCFilterList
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
method _endMVCFilterList() class MVCFilterList

  ::_endbifwList()
                      
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addFilter
Adiciona uma definição defiltro

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		String
/*/
//-------------------------------------------------------------------------------------
method addFilter(acName, acTitle, acExp) class MVCFilterList
  local oFilter
    
  paramtype 0 var acName as character
  paramtype 1 var acTitle as character
  paramtype 2 var acExp as character

  oFilter := MVCFilter():MVCFilter(acName, acTitle, acExp)
  
return ::addChild(oFilter)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getFilter
Recupera o filtro especificado

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		String
/*/
//-------------------------------------------------------------------------------------
method getFilter(acName) class MVCFilterList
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
method _new() class MVCFilterList

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCFltList()

  if .f.
    _MVCFltList()
  endif  

return