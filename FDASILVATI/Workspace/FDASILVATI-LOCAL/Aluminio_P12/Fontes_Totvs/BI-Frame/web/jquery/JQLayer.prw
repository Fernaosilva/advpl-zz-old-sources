// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : JQUERY
// Fonte	: JQLayer - Definição classe de JQLayer
// ---------+-----------------------+----------------------------------------------------
// Data		| Autor						| Descricao
// ---------+-----------------------+----------------------------------------------------
// 09.11.09 | 0000 - BI Team			| FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"
#include "bifjqlayer.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQLayer
Definição classe de JQLayer

@author		0000 - BI Team
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class JQLayer from JQObject
	//Construtor
	method JQLayer() constructor
	method _new() constructor

	//Destrutor
	method _endJQLayer()
	method build()
	method afterBuild() 
	method doRefresh()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQLayer
Cria uma nova instância de JQLayer

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method JQLayer(aoHtmOwner) class JQLayer

	::JQObject(aoHtmOwner)
	aAdd(::FClassesName, "JQLAYER")
	::lAlignJQ := .F.
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endJQLayer
Finaliza a instância de JQLayer

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endJQLayer() class JQLayer

	::_endJQObject()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} build
Envia o código de construção

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method build() class JQLayer
	wiHttpSend("$("+ASPAS_D+"<div id='" + wiStr2Js( ::FObjID ) + "'></div>"+ASPAS_D+")")
	wiHttpSend(" .appendTo('#" + wiStr2Js( ::getParentControl():FObjID ) +"')")
	wiHttpSend(" .addClass('wi-" + lower( wiStr2Js( ::className() ) ) +"')")

	wiHttpSend(" .addClass('pos-abs')")

	_Super:build()
return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Atualização do objeto

@version	P11
@since		01/12/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class JQLayer
	wiHttpSend("$('#"+ ::FObjID +"')")

	if !isNull( ::nLeft )
		wiHttpSend(" .css('left', '" +  cValToChar(::nLeft) + "px')")
	endif

	if !isNull( ::nRight )
		wiHttpSend(" .css('right', '" +  cValToChar(::nRight) + "px')")
	endif
	
	if !isNull( ::nTop )
		wiHttpSend(" .css('top', '" + cValToChar(::nTop) + "px')")
 	endif

	if !isNull( ::nBottom )
		wiHttpSend(" .css('bottom', '" + cValToChar(::nBottom) + "px')")
 	endif

	if !isNull( ::nWidth )
		wiHttpSend(" .css('width', '" + wiBuildMeasure(::nWidth) + "')")
	endif

	if !isNull( ::nHeight )
		wiHttpSend(" .css('height', '" + wiBuildMeasure(::nHeight) + "')")
	endif

return



//-------------------------------------------------------------------------------------
/*/{Protheus.doc} build
Envia o código de construção após o render

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method afterBuild(oHtm) class JQLayer	
	local oLayerNorth 	:= oHtm:getRendered():getLayer(LAYER_LAYOUT_NORTH)
	local oLayerSouth 	:= oHtm:getRendered():getLayer(LAYER_LAYOUT_SOUTH)
	local oLayerWest 	:= oHtm:getRendered():getLayer(LAYER_LAYOUT_WEST)
	local oLayerEast 	:= oHtm:getRendered():getLayer(LAYER_LAYOUT_EAST)
	local cObjLayer		:= "o" + wiStr2Js(::FObjID)
												 
	wiHttpSend("var " + cObjLayer + " = $('#" + wiStr2Js( ::FObjID ) + "').layout({")
	wiHttpSend("	name: '" + wiStr2Js( ::FObjID ) + "'")
	wiHttpSend("	, defaults: {")
	wiHttpSend("		togglerLength_closed: 35")
	wiHttpSend("		, buttonClass: 'button'")
	wiHttpSend("		, spacing_closed: 21")
	wiHttpSend("		, togglerLength_closed: 21")
	wiHttpSend("		, togglerAlign_closed: 'middle'")
	wiHttpSend("		, togglerLength_open: 0")
	wiHttpSend("		, togglerTip_open: '" + STR0001 + "'")		//###Fechar Painel
	wiHttpSend("		, togglerTip_closed: '" + STR0002 + "'")	//###Abrir Painel
	wiHttpSend("		, resizerTip_open: '" + STR0003 + "'")		//###Redimensionar
	wiHttpSend("		, slideTrigger_open: 'mouseover'")
	wiHttpSend("		, initClosed: false")
	wiHttpSend("		, fxName: 'drop'")
	wiHttpSend("		, fxSpeed_open: 100")
	wiHttpSend("		, fxSpeed_close: 1500")
	wiHttpSend("		, fxSettings_open: { easing: 'easeInQuint' }")
	wiHttpSend("		, fxSettings_close: { easing: 'easeOutQuint' }")
	wiHttpSend("	}")

			
	if !isNull( oLayerNorth )
		wiHttpSend("	, north: {")
		wiHttpSend("		closable: " 	 + iif(oLayerNorth:getClosable(),"true","false") )  
		wiHttpSend("		, resizable: " 	 + iif(oLayerNorth:getResizable(),"true","false") )  
		wiHttpSend("		, slidable: " 	 + iif(oLayerNorth:getSlidable(),"true","false") )  
		wiHttpSend("		, size: '" 		 + cValToChar( oLayerNorth:getpxHeight() ) + "'")
		wiHttpSend("		, spacing_open: " + cValToChar( oLayerNorth:getSpacing() ))
		wiHttpSend("	}")
	endif
	

	if !isNull( oLayerSouth )
		wiHttpSend("	, south: {")
		wiHttpSend("		closable: " 	 + iif(oLayerSouth:getClosable(),"true","false") )  
		wiHttpSend("		, resizable: " 	 + iif(oLayerSouth:getResizable(),"true","false") )  
		wiHttpSend("		, slidable: " 	 + iif(oLayerSouth:getSlidable(),"true","false") )  
		wiHttpSend("		, size: '" 		 + cValToChar( oLayerSouth:getpxHeight() ) + "'")
		wiHttpSend("		, spacing_open: " + cValToChar( oLayerSouth:getSpacing() ))
		wiHttpSend("	}")
	endif
		
		
	if !isNull( oLayerWest )
		wiHttpSend("	, west: {")
		wiHttpSend("		closable: " 	 + iif(oLayerWest:getClosable(),"true","false") )  
		wiHttpSend("		, resizable: " 	 + iif(oLayerWest:getResizable(),"true","false") )  
		wiHttpSend("		, slidable: "  	 + iif(oLayerWest:getSlidable(),"true","false") )  
		wiHttpSend("		, size: '" 		 + cValToChar( oLayerWest:getpxWidth() ) + "'")
		wiHttpSend("		, spacing_open: " + cValToChar( oLayerWest:getSpacing() ))
		wiHttpSend("	}")
	endif

	if !isNull( oLayerEast )
		wiHttpSend("	, east: {")
		wiHttpSend("		closable: " 	 + iif(oLayerEast:getClosable(),"true","false") )  
		wiHttpSend("		, resizable: " 	 + iif(oLayerEast:getResizable(),"true","false") )  
		wiHttpSend("		, slidable: " 	 + iif(oLayerEast:getSlidable(),"true","false") )  
		wiHttpSend("		, size: '" 		 + cValToChar( oLayerEast:getpxWidth() ) + "'")
		wiHttpSend("		, spacing_open: " + cValToChar( oLayerEast:getSpacing() ))
		wiHttpSend("	}")
	endif
	

	wiHttpSend("});")
	 

	if !isNull( oLayerNorth )
		if oLayerNorth:getClosable()
			wiHttpSend("$(" + ASPAS_D + "<span title='" + STR0004 + "' class='pin-button'></span>" + ASPAS_D +")") //###Ocultar automaticamente
			wiHttpSend(".prependTo('#" + oLayerNorth:getUID() + "');")
			wiHttpSend(cObjLayer + ".addPinBtn('#" + oLayerNorth:getUID() + " .pin-button', 'north');") 
		endif
	endif

	if !isNull( oLayerSouth )
		if oLayerSouth:getClosable()
			wiHttpSend("$(" + ASPAS_D + "<span title='" + STR0004 + "' class='pin-button'></span>" + ASPAS_D +")")
			wiHttpSend(".prependTo('#" + oLayerSouth:getUID() + "');")
			wiHttpSend(cObjLayer + ".addPinBtn('#" + oLayerSouth:getUID() + " .pin-button', 'south');") 
		endif	
	endif	

	if !isNull( oLayerWest )	
		if oLayerWest:getClosable()
			wiHttpSend("$(" + ASPAS_D + "<span title='" + STR0004 + "' class='pin-button'></span>" + ASPAS_D +")")
			wiHttpSend(".prependTo('#" + oLayerWest:getUID() + "');")
			wiHttpSend(cObjLayer + ".addPinBtn('#" + oLayerWest:getUID() + " .pin-button', 'west');") 
		endif	
	endif	

	if !isNull( oLayerEast )		
		if oLayerEast:getClosable()
			wiHttpSend("$(" + ASPAS_D + "<span title='" + STR0004 + "' class='pin-button'></span>" + ASPAS_D +")")
			wiHttpSend(".prependTo('#" + oLayerEast:getUID() + "');")
			wiHttpSend(cObjLayer + ".addPinBtn('#" + oLayerEast:getUID() + " .pin-button', 'east');") 
		endif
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
method _new() class JQLayer

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _JQLayer()
	if .F.
		_JQLayer()
	endif
return