// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : MVCTextBox - Widget TextBox
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCTextBox
Componente visual TextBox

@author		0000 - BI TEAM            
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCMemo from MVCWidget
	data VO        as property

	data valueLen  as property
	data valueDec  as property

	//Construtor
	method MVCMemo() constructor 
	method _new() constructor

	method doRender()
	
  method getValue()
  method setValue()
  
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCMemo
Cria uma nova instância de MVCMemo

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
method MVCMemo( cName, nFldLen) class MVCMemo
 
	paramtype 0 var cName     as character
	paramtype 1 var nFldLen   as numeric optional default 0

	::MVCWidget( cName )
	aAdd( ::FClassesName, "MVCMEMO" )

  ::fValueLen := nFldLen
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} render
Método para renderização do objeto

@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRender() class MVCMemo
  
  if isNull(::FRender)
    ::FRender := ::getFactory():newMemo( self )
  endif

  ::FRender:render()  

return

// --------------------------------------------------------------------------------------      
method getValueLen() class MVCMemo

return ::FvalueLen

// --------------------------------------------------------------------------------------
method getValueType() class MVCMemo

return ::FvalueType

// --------------------------------------------------------------------------------------
method getValueDec() class MVCMemo

return ::FvalueDec

// --------------------------------------------------------------------------------------
method getPicture() class MVCMemo

return ::FPicture

// --------------------------------------------------------------------------------------
method setPicture( acValue ) class MVCMemo

	::FPicture := acValue

return

//-------------------------------------------------------------------------------------
method getValue() class MVCMemo

return ::FVO:getValue()

//-------------------------------------------------------------------------------------
method setValue(axValue) class MVCMemo

  ::FVO:setValue( axValue )
  ::refresh()
  
return

//-------------------------------------------------------------------------------------
method getPassword() class MVCMemo
   
return ::FPassword

//-------------------------------------------------------------------------------------
method setPassword(alValue) class MVCMemo

   paramtype 0 var alValue as logical
   
   ::FPassword := alValue

return

// --------------------------------------------------------------------------------------
method setVO(aoVO) class MVCMemo
  local xAux

  ::FVO := aoVO

  if isNull( aoVO:getValue() )   //TODO: OK - valor real
    if ::fValueType == "C"
	 	  xAux := space( ::fValueLen )
	  elseif ::fValueType == "M"
		  xAux := space( ::fValueLen )
	  elseif ::fValueType == "N"
	 	  xAux := 0
	  elseif ::fValueType == "D"
		  xAux := ctod("//")
	  endif
    ::setValue(xAux)
  endif

return

method getVO() class MVCMemo

return ::FVO

method setLookupDef(aoValue) class MVCMemo

  ::FLookupDef := aoValue
  ::addEvent(EV_LOOKUP, { |e,ctx| ctx:doLookup() }, self)
  
return 

method getLookupDef() class MVCMemo

return ::FLookupDef

method isLookup() class MVCMemo

return !isNull(::FLookupDef)

method doLookup(aoEvent) class MVCMemo
        
  ::dispatch(EV_LOOKUP, , self)
  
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
method _new() class MVCMemo

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCMemo()
	if .F.
    	_MVCMemo()
	endif
return
