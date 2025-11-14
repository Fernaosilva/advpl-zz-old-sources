#include "mvcIncs.ch"
#include "BIDshProtocol.ch"
#include "bifjqflexi.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQFlexigrid
Definição classe para renderização de tabelas para o Dashboard

@author		2481 - Paulo R Vieira
@version	P11 
@since		07/12/2009
/*/
//-------------------------------------------------------------------------------------
class JQFlexigrid from JQObject
	data aCols
	data aData
	data aButtons
	
	//Construtor
	method JQFlexigrid() constructor
	method _new() constructor
	
	method build()
	method doRefresh()
	
	method setData(aaValue)
	method addColumn(aColumn)
	method addButton(acLab, cPress, cClass)
	
	//Destrutor
	method _endJQFlexigrid()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQFlexigrid
Cria uma nova instância de JQFlexigrid

@author		2481 - Paulo R Vieira
@version	P11 
@since		07/12/2009
/*/
//-------------------------------------------------------------------------------------
method JQFlexigrid(aoHtmOwner) class JQFlexigrid
	
	::JQObject(aoHtmOwner)
	
	aAdd(::FClassesName, "JQFLEXIGRID")
	
	::aData := {}
	::aCols := {}
	::aButtons := {}
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endJQFlexigrid
Finaliza a instância de JQFlexigrid

@author		2481 - Paulo R Vieira
@version	P11 
@since		07/12/2009
/*/
//-------------------------------------------------------------------------------------
method _endJQFlexigrid class JQFlexigrid
	
	::aData := nil
	::aCols := nil
	::aButtons := nil
	
	::_endJQObject()
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _new
Inicializa uma nova instância do objeto para efetuar a deserealização.
NÃO UTILIZA-LA PARA INSTANCIAR UM OBJETO.

@author		2481 - Paulo R Vieira
@version	P11 
@since		07/12/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method _new() class JQFlexigrid

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} build
Envia o código de construção

@author		2481 - Paulo R Vieira
@version	P11 
@since		07/12/2009
/*/
//-------------------------------------------------------------------------------------
method build() class JQFlexigrid
	wiHttpSend("$("+ASPAS_D+"<div id='" + wiStr2Js( ::FObjID ) + "' style='width:100%;height:100%;'>&nbsp;<div id='flexigrid" + wiStr2Js( ::FObjID ) + "' style='width:100%;height:auto;'></div></div>"+ASPAS_D+")")
	wiHttpSend(".appendTo('#" + wiStr2Js( ::getParentControl():FObjID ) +"')")
	wiHttpSend(".addClass('wi-" + lower( wiStr2Js( ::className() ) ) +"')")
	
	_Super:build()
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Atualização do objeto

@version	P11
@since		08/12/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class JQFlexigrid

	Local cJSCode		:= ""
	Local cData			:= ""
	Local cId			:= ""
	Local cRootPath	:= ""
	Local cWebPath		:= ""
	Local cFilePath	:= ""
	Local nInd			:= 0
	Local nInd2			:= 0

	wiHttpSend("$('#" + wiStr2Js( ::getParentControl():FObjID ) +"').html('')")
	wiHttpSend("$("+ASPAS_D+"<div id='flexigrid" + wiStr2Js( ::FObjID ) + "' style='width:100%;height:auto;'></div>"+ASPAS_D+")")
	wiHttpSend(".appendTo('#" + wiStr2Js( ::getParentControl():FObjID ) +"')")
	wiHttpSend(".addClass('wi-" + lower( wiStr2Js( ::className() ) ) +"')")

	cData := "<table>"
	For nInd := 1 to len(::aData)
		cData += '<tr>'

		If len(::aButtons) > 0
			cData += "<td>"

			For nInd2 := 1 to len(::aButtons)
				cData += "<img class='bi-grid-action' id='" + ::FObjID + "_act_" + allTrim( str( nInd ) ) + "_" + allTrim( str( nInd2 ) ) + "' src='themes/p11/" + ::aButtons[nInd2, 1] + "'/>&nbsp;"
			Next

			cData += "</td>"
		EndIf

		For nInd2 := 1 to len(::aData[nInd])
			cData += '<td>' + allTrim(wiStr2Html(iif(valType(::aData[nInd, nInd2]) == "L", iif(::aData[nInd, nInd2], STR0001, STR0002), ::aData[nInd, nInd2]))) + '</td>'	//###"Sim"    ###"Não"
		Next
		cData += '</tr>'
	Next
	
	cData += "</table>"
	
	wiHttpSend("$('#flexigrid" + ::FObjID +"').html(" + ASPAS_D + cData + ASPAS_D + ")")
	
	cJSCode += "$('#flexigrid" + wiStr2Js( ::FObjID ) + "')" +;
		".flexigrid( {" + CRLF +;
			"colModel : [" + CRLF
	
	If len(::aButtons) > 0
		cJSCode += "	{display: '" + STR0003 + "', name : '', width: 40, sortable : false, align: 'CENTER'}," + CRLF		//###Ação
	EndIf 
	
	aEval(::aCols, {|x| cJSCode += "	{display: '" + x:Title + "', name : '" + x:id + "', width : " + cBIStr(nBIVal(x:Size)*6) + ", sortable : " + x:Sorteable + ", align: '" + x:Align + "'}," + CRLF })

	If len(::aCols) > 0
		cJSCode := left( cJSCode, len(cJSCode) - 3 ) + CRLF
	EndIf  
	
	cJSCode += '' + CRLF +;
			"]," + CRLF +;
			"errormsg: '" + STR0004 + "'," + CRLF +;								//###Atenção, ocorreu um erro na obtenção dos dados. Entre em contato com o Administrador.
			"onError: function() { alert('" + STR0004 + "'); }," + CRLF +;	//###Atenção, ocorreu um erro na obtenção dos dados. Entre em contato com o Administrador.
			"nomsg: '" + STR0005 + "'," + CRLF +;									//###Nenhum item foi encontrado
			"width: 'auto'," + CRLF +;
			"height: 'auto'" + CRLF +;
		"} )"

	wiHttpSend( cJSCode )

	If len( ::aButtons ) > 0
		For nInd := 1 to len( ::aData )
		
			For nInd2 := 1 to len( ::aButtons )
				cId := ::FObjID + "_act_" + allTrim( str( nInd ) ) + "_" + allTrim( str( nInd2 ) )
	
				wiHttpSend( "$('#" + cId + "').bind('click', function(){" )

				wiHttpSend( "    if (!$(this).hasClass('disabled')) {" )

				wiHttpSend( ; 
								wiAjaxPost( "postForm", {;
												{ "_event", ::FObjID + ":" + int2Hex( abs( EV_GRID_ACTCLICK ), 4) },;
												{ "NROW", AllTrim( str( nInd ) ) }, ;
												{ "NACTION", AllTrim( str( nInd2 ) ) } ;
								}) ;
				)
												
				wiHttpSend( "    }" )
				wiHttpSend( " })" ) 			
			Next
		Next
	EndIf

	wiHttpSend( ::getSelector() )

return

//-------------------------------------------------------------------------------------
method setData(aaValue) class JQFlexigrid
	::aData := aaValue
return

//-------------------------------------------------------------------------------------
method addColumn(aColumn) class JQFlexigrid
	aAdd( ::aCols, aColumn )
return

//-------------------------------------------------------------------------------------
method addButton(acLab, cPress, cClass) class JQFlexigrid
	aAdd( ::aButtons, {acLab, cPress, cClass} )
return 

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _JQFlexigrid()
	if .F.
		_JQFlexigrid()
	endif
return