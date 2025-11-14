// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte   : MVCLblTextBox - Widget Panel
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCLblTextBox
Componente visual Panel

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCLblTextBox from MVCLabeled

   method MVCLblTextBox() constructor
	method _new() constructor

   method setPassword()
   method getPassword()
   method setPicture()
   method getPicture()
   method setMultiline()
   method getMultiline()

   method getValueLen()
   method getValueType()
   method getValueDec()
   
   method initWidget()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCLblTextBox
Cria uma nova instância de MVCLblTextBox

@param       oOwner objeto pai
@param       oContainer container
@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCLblTextBox( cName, aaParams ) class MVCLblTextBox

   ::MVCLabeled( cName, aaParams )

   aAdd( ::FClassesName, "MVCLBLTEXTBOX" )

return

// --------------------------------------------------------------------------------------      
method getValueLen() class MVCLblTextBox

return ::FWidget:getValueLen()

// --------------------------------------------------------------------------------------
method getValueType() class MVCLblTextBox

return ::FWidget:getValueType()

// --------------------------------------------------------------------------------------
method getValueDec() class MVCLblTextBox

return ::FWidget:getValueDec()

// --------------------------------------------------------------------------------------
method getPicture() class MVCLblTextBox

return ::FWidget:getPicture()

// --------------------------------------------------------------------------------------
method setPicture( acValue ) class MVCLblTextBox

   ::FWidget:setPicture( acValue )

return

//-------------------------------------------------------------------------------------
method getPassword() class MVCLblTextBox
   
return ::FWidget:getPassword()

//-------------------------------------------------------------------------------------
method setPassword(alValue) class MVCLblTextBox
   
   ::FWidget:setPassword(alValue)

return

//-------------------------------------------------------------------------------------
method setMultiline(alValue) class MVCLblTextBox
   
   ::FWidget:setMultiline(alValue)

return

//-------------------------------------------------------------------------------------
method getMultiline() class MVCLblTextBox

return ::FWidget:getMultiline()

// --------------------------------------------------------------------------------------
method initWidget(aaParams) class MVCLblTextBox

return MVCTextBox():MVCTextBox( "_TXT_" + ::FName, aaParams[1], aaParams[2], aaParams[3])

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
method _new() class MVCLblTextBox

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCLblTextBox()
   if .F.
      _MVCLblTextBox()
   endif
return