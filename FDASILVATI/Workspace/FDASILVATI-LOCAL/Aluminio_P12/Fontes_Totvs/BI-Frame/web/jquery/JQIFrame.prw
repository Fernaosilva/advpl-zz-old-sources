// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : JQUERY
// Fonte	: JQIFrame - Definição classe de JQIFrame
// ---------+-----------------------+----------------------------------------------------
// Data		| Autor						| Descricao
// ---------+-----------------------+----------------------------------------------------
// 09.11.09 | 0000 - BI Team			| FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQIFrame
Definição classe de JQIFrame

@author		0000 - BI Team
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class JQIFrame from JQObject
	data cUrl
	//Construtor
	method JQIFrame() constructor
	method _new() constructor

	//Destrutor
	method _endJQIFrame()
	method build() 
	method doRefresh()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQIFrame
Cria uma nova instância de JQIFrame

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method JQIFrame(aoHtmOwner) class JQIFrame

	::JQObject(aoHtmOwner)
	aAdd(::FClassesName, "JQIFRAME")
	::lAlignJQ := .T.
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endJQIFrame
Finaliza a instância de JQIFrame

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endJQIFrame() class JQIFrame

	::_endJQObject()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} build
Envia o código de construção

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method build() class JQIFrame
	wiHttpSend("$("+ASPAS_D+"<div id='" + wiStr2Js( ::FObjID ) + "'></div>"+ASPAS_D+")")
	wiHttpSend(" .appendTo('#" + wiStr2Js( ::getParentControl():FObjID ) +"')")
	wiHttpSend(" .addClass('wi-" + lower( wiStr2Js( ::className() ) ) +"')")
	
	wiHttpSend("$("+ASPAS_D+"<iframe id='" + wiStr2Js( ::FObjID ) + "_iframe' src='' frameborder='0' style='position:absolute;border:0;width:100%;height:100%;'></iframe>"+ASPAS_D+")")
	wiHttpSend(" .appendTo('#" + wiStr2Js( ::FObjID ) +"')")
	
	wiHttpSend(::getSelector())
	
	_Super:build()
return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Atualização do objeto

@version	P11
@since		01/12/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class JQIFrame
  wiHttpSend("$('#" + ::FObjID +"_iframe').attr('src','" + ::cUrl +"')")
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
method _new() class JQIFrame

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _JQIFrame()
	if .F.
		_JQIFrame()
	endif
return