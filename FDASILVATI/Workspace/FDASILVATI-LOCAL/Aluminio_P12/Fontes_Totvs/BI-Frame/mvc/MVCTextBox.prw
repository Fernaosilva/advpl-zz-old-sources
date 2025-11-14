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
class MVCTextBox from MVCWidget
	data LookupDef as property

	data VO        as property
	data password  as property
	data picture   as property
	data multiLine as property

	data valueLen  as property
	data valueType as property
	data valueDec  as property

	//Construtor
	method MVCTextBox() constructor 
	method _new() constructor

	method doRender()
	
  method getValue()
  method setValue()
  
  method doLookup()
  method isLookup()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCTextBox
Cria uma nova instância de MVCTextBox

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
method MVCTextBox( cName, cFldType, nFldLen, nFldDec ) class MVCTextBox
 
	paramtype 0 var cName     as character
	paramtype 1 var cFldType  as character
	paramtype 2 var nFldLen   as numeric optional default 0
	paramtype 3 var nFldDec   as numeric optional default 0

	::MVCWidget( cName )
	aAdd( ::FClassesName, "MVCTEXTBOX" )

	::FPicture := biFwDefPict( cFldType, nFldLen, nFldDec )

	::FPassword := .F.
	::FMultiLine := .F.

	::fValueLen := nFldLen
	::fValueType := cFldType
	::fValueDec := nFldDec
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} render
Método para renderização do objeto

@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRender() class MVCTextBox
  
  if isNull(::FRender)
    ::FRender := ::getFactory():newTextBox( self )
  endif

  ::FRender:render()  

return

// --------------------------------------------------------------------------------------      
method getValueLen() class MVCTextBox

return ::FvalueLen

// --------------------------------------------------------------------------------------
method getValueType() class MVCTextBox

return ::FvalueType

// --------------------------------------------------------------------------------------
method getValueDec() class MVCTextBox

return ::FvalueDec

// --------------------------------------------------------------------------------------
method getPicture() class MVCTextBox

return ::FPicture

// --------------------------------------------------------------------------------------
method setPicture( acValue ) class MVCTextBox

	::FPicture := acValue

return

// --------------------------------------------------------------------------------------
method getMultiLine() class MVCTextBox

return ::FMultiLine

// --------------------------------------------------------------------------------------
method setMultiLine( alValue ) class MVCTextBox

	::FMultiLine := alValue

return

//-------------------------------------------------------------------------------------
method getValue() class MVCTextBox

return ::FVO:getValue()

//-------------------------------------------------------------------------------------
method setValue(axValue) class MVCTextBox

  ::FVO:setValue( axValue )
  ::refresh()
  
return

//-------------------------------------------------------------------------------------
method getPassword() class MVCTextBox
   
return ::FPassword

//-------------------------------------------------------------------------------------
method setPassword(alValue) class MVCTextBox

   paramtype 0 var alValue as logical
   
   ::FPassword := alValue

return

// --------------------------------------------------------------------------------------
method setVO(aoVO) class MVCTextBox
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

method getVO() class MVCTextBox

return ::FVO

method setLookupDef(aoValue) class MVCTextBox

  ::FLookupDef := aoValue
  ::addEvent(EV_LOOKUP, { |e,ctx| ctx:doLookup() }, self)
  
return 

method getLookupDef() class MVCTextBox

return ::FLookupDef

method isLookup() class MVCTextBox

return !isNull(::FLookupDef)

method doLookup(aoEvent) class MVCTextBox
        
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
method _new() class MVCTextBox

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCTextBox()
	if .F.
    	_MVCTextBox()
	endif
return