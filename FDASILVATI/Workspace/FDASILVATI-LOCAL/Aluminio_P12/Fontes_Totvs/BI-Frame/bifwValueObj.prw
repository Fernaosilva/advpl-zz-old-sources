// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : BIFWValueObj - Objeto para armazenamento de valores
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIFWValueObj

Objeto para armazenamento de valores

@author    0000 - BI TEAM            
@version   P11 
@since	   10/08/2009
/*/
//-------------------------------------------------------------------------------------
class BIFWValueObj from BIFWObject
  data Name  as property
  data Value as property
  data Text  as property
  data Array as property
  
	method BIFWValueObj() constructor
	method _endBIFWValueObj()
	method _new() constructor

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIFWValueObj
Método construtor

@param     oOwner Objeto pai                    
@param     oWidgetPai Widget container
@param     oFldsMap Mapa de campos do modelo
@author    0000 - BI TEAM            
@version   P11 
@since	   10/08/2009
/*/
//-------------------------------------------------------------------------------------      
method BIFWValueObj(acName) class BIFWValueObj

  paramtype 0 var acName as character
  
	::BIFWObject()

	aAdd(::FClassesName, "BIFWVALUEOBJ")
  
  ::FName := upper(acName)
  ::FArray := {}
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endBIFWValueObj
Método destrutor

@author    0000 - BI TEAM            
@version   P11 
@since	   10/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endBIFWValueObj() class BIFWValueObj

  ::FArray := nil
	::_endBIFWObject()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setValue
Ajusta valor da propriedade Value

@param     cWidgetPai Nome do widget container
@author    0000 - BI TEAM            
@version   P11 
@since	   10/08/2009
/*/
//-------------------------------------------------------------------------------------
method setValue(axValue) class BIFWValueObj

  ::FValue := axValue

return

//-------------------------------------------------------------------------------------
method getName() class BIFWValueObj

return ::FName

//-------------------------------------------------------------------------------------
method getText() class BIFWValueObj

return ::FText

method setText(abValue) class BIFWValueObj

  paramtype 0 var abValue as block
  
  ::FText := abValue

return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getValue
Recupera valor da propriedade Value

@param     cWidgetPai Nome do widget container
@author    0000 - BI TEAM            
@version   P11 
@since	   10/08/2009
/*/
//-------------------------------------------------------------------------------------
method getValue() class BIFWValueObj

return iif(valType(::FText) == "B", eval(::FText), ::FValue)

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
method _new() class BIFWValueObj

return
      
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setArray
Ajusta valor da propriedade Array

@param     
@author    0000 - BI TEAM            
@version   P11 
@since	   10/08/2009
/*/
//-------------------------------------------------------------------------------------
method setArray(aaValue) class BIFWValueObj

  ::FArray := aaValue

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getArray
Ajusta valor da propriedade Array

@param     
@author    0000 - BI TEAM            
@version   P11 
@since	   10/08/2009
/*/
//-------------------------------------------------------------------------------------
method getArray() class BIFWValueObj

return ::FArray

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _BIFWValueObj()
	if .F.
		_BIFWValueObj()
	endif  
return