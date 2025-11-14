// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : mvcLayout - Definição básica da classe de Layout
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCLayout
Classe base para definição de Layouts

@author		0000 - BI TEAM            
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCLayout from MVCObject
	data padLeft	as property
	data padRight	as property
	data padTop		as property
	data padBottom	as property

	method MVCLayout() constructor
	method _new() constructor

	method layout()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCLayout
Cria uma nova instância de MVCLayout

@param     oOwner Owner da nova instância
@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCLayout() class MVCLayout

	::MVCObject()
	aAdd( ::FClassesName, "MVCLAYOUT" )

	::fPadLeft	 := VW_PAD_DEFAULT
	::fPadRight	 := VW_PAD_DEFAULT
	::fPadTop	 := VW_PAD_DEFAULT
	::fPadBottom := VW_PAD_DEFAULT
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} layout
Ajusta a posição dos componentes de acordo

@param      nWidth largura
@param      nHeight altura
@param      oWidgets widgets que serão ajustados pelo layout
@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method layout(aoContainer) class MVCLayout

	::fPadLeft	 := VW_PAD_DEFAULT
	::fPadRight	 := VW_PAD_DEFAULT
	::fPadTop    := VW_PAD_DEFAULT
	::fPadBottom := VW_PAD_DEFAULT

return

method getPadLeft()	class MVCLayout

return ::FPadLeft

method setPadLeft(anValue) class MVCLayout

	paramtype 0 var anValue as numeric

	::FPadLeft := anValue

return

method getpadRight() class MVCLayout 

return ::FpadRight

method setpadRight(anValue) class MVCLayout 

	::FpadRight := anValue

return

method getpadTop() class MVCLayout 

return ::FpadTop

method setpadTop(anValue) class MVCLayout 

	::FpadTop := anValue

return

method getpadBottom() class MVCLayout 

return ::FpadBottom

method setpadBottom(anValue) class MVCLayout 

	::FpadBottom := anValue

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
method _new() class MVCLayout

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCLayout()
	if .F.
		_MVCLayout()
	endif
return