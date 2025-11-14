// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte   : MVCLblCheckBox - Widget Panel
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCLblCheckBox
Componente visual Panel

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCLblCheckBox from MVCLabeled

  method MVCLblCheckBox() constructor
	method _new() constructor
  method initWidget()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCLblCheckBox
Cria uma nova instância de MVCLblCheckBox

@param       oOwner objeto pai
@param       oContainer container
@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCLblCheckBox( cName ) class MVCLblCheckBox

   ::MVCLabeled( cName, {})

   aAdd( ::FClassesName, "MVCLBLCHECKBOX" )

return

// --------------------------------------------------------------------------------------
method initWidget(aaParams) class MVCLblCheckBox

return MVCCheckBox():MVCCheckBox( "_CHK_" + ::FName )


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
method _new() class MVCLblCheckBox

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCLblCheckBox()
   if .F.
      _MVCLblCheckBox()
   endif
return