// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : MVCCheckBox - Widget CheckBox
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCCheckBox
Componente visual CheckBox

@author		0000 - BI TEAM            
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCCheckBox from MVCWidget
  data VO    as property

	//Construtor
	method MVCCheckBox() constructor 
	method _new() constructor

	method doRender()
 
  method getValue()
  method setValue()
  
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCCheckBox
Cria uma nova instância de MVCCheckBox

@param     oOwner objeto pai
@param     oContainer container
@param     cFldType tipo do campo
@param     nFldLen tamanho do campo
@param     nFldDec número de casas decimais
@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCCheckBox(cName) class MVCCheckBox

	::MVCWidget( cName )
	aAdd( ::FClassesName, "MVCCHECKBOX" )
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} render
Método para renderização do objeto

@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRender() class MVCCheckBox
  
  if isNull(::FRender)
    ::FRender := ::getFactory():newCheckBox( self )
  endif
  ::FRender:render()  

return     

//-------------------------------------------------------------------------------------
method getValue() class MVCCheckBox

return ::FVO:getValue()

//-------------------------------------------------------------------------------------
method setValue(axValue) class MVCCheckBox
	local lValue := .F.
	
	if valtype( axValue ) == "C"
		lValue := ( lower(axValue)=="true" .or. lower(axValue)=="on" )
	elseif valtype( axValue ) == "L"
		lValue := axValue
	elseif valtype( axValue ) == "N"
		lValue := (axValue==1)
	endif
	   
   ::FVO:setValue( lValue )
   
return
      
// --------------------------------------------------------------------------------------
method setVO(aoVO) class MVCCheckBox

  ::FVO := aoVO

return

method getVO() class MVCCheckBox

return ::FVO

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
method _new() class MVCCheckBox

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCCheckBox()
	if .F.
    	_MVCCheckBox()
	endif
return