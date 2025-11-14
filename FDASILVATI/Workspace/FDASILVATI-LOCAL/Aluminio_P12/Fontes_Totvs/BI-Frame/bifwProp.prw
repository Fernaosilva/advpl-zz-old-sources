// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Core
// Fonte  : BIFWProp - Definição de propriedade
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIFWProp
Definição da classe básica para definição de propriedades.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class BIFWProp from BIFWObject
  data Name      as property 
  data Type      as property 
  data OnChange  as property
  data Value     as property
  
	method BIFWProp() constructor
	method _new() constructor

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIFWProp
Inicializa uma nova instância.

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@return    Instância do objeto
@paramater aoOwner, "dono" do objeto
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method BIFWProp(acName, acType, abChange) class BIFWProp

  paramtype 0 var acName    as character
  paramtype 1 var acType    as character
  paramtype 2 var abChange  as block optional 

  ::FName     := upper(acName)
  ::FType     := acType
  ::FOnChange := abChange
  ::FValue    := nil
 
  ::BIFWObject()
  aAdd(::FClassesName, "BIFWPROP")
 
return
      
method setValue(axValue) class BIFWProp
               
  if !isNull(axValue)
    if !(valType(axValue) == ::getType())
      RAISE FATAL MESSAGE "Invalid type property -> Expected " + ::getType()
    endif
  endif

  ::FValue := axValue
  
return

method getValue() class BIFWProp
  
return ::FValue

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
method _new() class BIFWProp

return

method getName() class BIFWProp

return ::FName

method getType() class BIFWProp

return ::FType

method getOnChange() class BIFWProp

return ::FOnChange
      
// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _BIFWProp()

  if .f.
    _BIFWProp()
  endif  

return