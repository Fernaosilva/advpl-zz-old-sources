// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Core
// Fonte  : BIFWProps - Definição da lista de propriedades 
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "bifwIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIFWProps
Definição da classe para definição de propriedades

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class BIFWProps from BIFWList
  data FOwner

	method BIFWProps() constructor
	method _new() constructor
	method _endBIFWProps()
                            
  method addProp()
  method getProp()
  method getValue()
  method setValue()
  method hasProp()
    
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIFWProps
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
method BIFWProps(aoOwner) class BIFWProps

  ::bifwList(, { |x,y| x:getName() == y:getName()})
  aAdd(::FClassesName, "BIFWPROPS")
                   
  ::FOwner := aoOwner

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endBIFWProps
Finaliza a instancia.

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@return    
@paramater 
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method _endBIFWProps() class BIFWProps

  ::FOwner := nil
  ::_endbifwList()
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addProp
Adiciona uma nova definição de propriedade

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method addProp(acName, acType, axDefault, abChange) class BIFWProps
  local oRet
  
  paramtype 0 var acName    as character
  paramtype 1 var acType    as character
  paramtype 3 var abChange  as block optional 

  oRet := ::addChild(BIFWProp():BIFWProp(acName, acType, abChange))
  
  if !isNull(axDefault)
    ::setValue(acName, axDefault)
  endif  
  
return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setValue
Ajusta o valor de uma propriedade

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method setValue(acName, axValue) class BIFWProps
  local oProp
  
  paramtype 0 var acName    as character

  oProp := ::getProp(acName)
  xOldValue := oProp:getValue()
  oProp:setValue(axValue)
  
  if !isNull(oProp:getOnChange())
    if xOldValue <> axValue
      eval(oProp:getOnChange(), ::FOwner, xOldValue, axValue)
    endif
  endif
    
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getValue
Recupera o valor de uma propriedade

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method getValue(acName) class BIFWProps
  local oProp
  
  paramtype 0 var acName    as character

  oProp := ::getProp(acName)
    
return oProp:getValue()
                    
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getProp
Restorna a definição de uma propriedade.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		String
/*/
//-------------------------------------------------------------------------------------
method getProp(acName) class BIFWProps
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
/*/{Protheus.doc} hasProp
Verifica se a definição de uma propriedade existe.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		String
/*/
//-------------------------------------------------------------------------------------
method hasProp(acName) class BIFWProps
  local oRet := nil, nPos

  paramtype 0 var acName as character

  acName := upper(acName)
  nPos := ascan(::getChildren(), { |x| x:getName() == acName } )
 
return !(nPos == 0)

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
method _new() class BIFWProps

return
      
// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _BIFWProps()

  if .f.
    _BIFWProps()
  endif  

return