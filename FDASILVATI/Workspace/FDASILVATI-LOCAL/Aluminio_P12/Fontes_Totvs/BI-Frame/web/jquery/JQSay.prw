// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : JQUERY
// Fonte  : JQSay - Definição classe de JQSay
// ---------+-----------------------+----------------------------------------------------
// Data	 | Autor					 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido	 | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQSay
Definição classe de JQSay

@author		0548-Alan Cândido
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class JQSay from JQObject

	//Construtor
	method JQSay() constructor
	method _new() constructor

	//Destrutor
	method _endJQSay()
  method build() 
  method doRefresh()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQSay
Cria uma nova instância de JQSay

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method JQSay(aoHtmOwner) class JQSay

	::JQObject(aoHtmOwner)
	aAdd(::FClassesName, "JQSAY")
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endJQSay
Finaliza a instância de JQSay

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endJQSay() class JQSay

	::_endJQObject()
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} build
Envia o código de construção

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method build() class JQSay
  
  wiHttpSend("$("+ASPAS_D+"<label id='" + wiStr2Js( ::FObjID ) + "' unselectable='on'></label>"+ASPAS_D+")")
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
method doRefresh() class JQSay
	local lRequired := .F.

	lRequired := ( aScan( ::aAllStyle, {|x| x=="bi-field-required"} ) > 0 )

	wiHttpSend( "$('#" + ::FObjID +"').html('" + ::cCaption + iif( lRequired, "&nbsp;<span class=" + ASPAS_D + "bi-required-mark" + ASPAS_D +">*</span>", "" ) +"')" )
 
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
method _new() class JQSay

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _JQSay()
	if .F.
		_JQSay()
	endif
return