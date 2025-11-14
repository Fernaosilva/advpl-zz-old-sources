// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : JQUERY
// Fonte  : JQCheckBox - Definição classe de JQCheckBox
// ---------+-----------------------+----------------------------------------------------
// Data	 | Autor					 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido	 | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQCheckBox
Definição classe de JQCheckBox

@author		0548-Alan Cândido
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class JQCheckBox from JQObject
	data lValue

	//Construtor
	method JQCheckBox() constructor
	method _new() constructor

	//Destrutor
	method _endJQCheckBox()
	method build() 
	method doRefresh()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQCheckBox
Cria uma nova instância de JQCheckBox

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method JQCheckBox(aoHtmOwner) class JQCheckBox

	::JQObject(aoHtmOwner)
	aAdd(::FClassesName, "JQCHECKBOX")

	::lValue := .F.
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endJQCheckBox
Finaliza a instância de JQCheckBox

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endJQCheckBox() class JQCheckBox

	::_endJQObject()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} build
Envia o código de construção

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method build() class JQCheckBox
  
  wiHttpSend("$("+ASPAS_D+"<input type='CHECKBOX' id='" + wiStr2Js( ::FObjID ) + "' name='" + wiStr2Js( ::FName ) + "'/>"+ASPAS_D+")")
  wiHttpSend(" .appendTo('#" + wiStr2Js( ::getParentControl():FObjID ) +"')")
  wiHttpSend(" .addClass('wi-" + lower( wiStr2Js( ::className() ) ) +"')")
  
  _Super:build()
  
return	

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Atualização do objeto

@version	P11
@since		01/12/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class JQCheckBox
 
	local cDom := "$('#" + ::FObjID + "')"
	wiHttpSend( cDom + ".attr('checked'," + iif(::lValue,"true","false") +")" )
	
	wiHttpSend( cDom + ".removeAttr('disabled')" )
	wiHttpSend( cDom + ".removeClass('disabled')" )

	if !::lEnabled
		wiHttpSend( cDom + ".attr('disabled','disabled')" )
		wiHttpSend( cDom + ".addClass('disabled')" )
	endif

	wiHttpSend( cDom + ".removeAttr('readonly')" )
	wiHttpSend( cDom + ".removeClass('readonly')" )

	if ::lReadOnly
		wiHttpSend( cDom + ".attr('readonly','readonly')" )
		wiHttpSend( cDom + ".addClass('readonly')" )
	endif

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
method _new() class JQCheckBox

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _JQCheckBox()
	if .F.
		_JQCheckBox()
	endif
return