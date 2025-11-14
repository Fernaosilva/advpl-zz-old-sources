// ######################################################################################
// Projeto: BI-FW - Framework para BI
// Modulo : Main
// Fonte  : wiLib - Funções de uso da "web interface"
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// ---------+-------------------+--------------------------------------------------------

#include "bifwIncs.ch"
#include "bifwilib.ch"

/*
--------------------------------------------------------------------------------------
Elimina um tag e o fechamento deste do texto recebido.
Args: acTagName, string, nome da tag a ser removida
      acText, string, texto a ser tratado
Ret: string, texto sem as tags.

Nota: Serão removidas todas as ocorrências.
--------------------------------------------------------------------------------------
*/                                 
function wiRemoveTag(acTagName, acText)
	local cRet := acText
	
	cRet := strTranIgnCase(cRet, "<"+acTagName+">", "")
	cRet := strTranIgnCase(cRet, "</"+acTagName+">", "")

return cRet

/*
--------------------------------------------------------------------------------------
Monta ações
Args:
--------------------------------------------------------------------------------------
*/
function wiAjaxGet(acRoute, aaParams)

return "jQuery.getScript('" + wiRoute(acRoute, aaParams) + "')"

function wiAjaxPost(acRoute, aaParams,cFormId)
  local cPost := "w_totvs.apw" + wiRoute(acRoute, aaParams)
  local cRet := ""
  default cFormId := ""

  //TODO: mover código para function javascript  
  if empty(cFormId)	
    cRet += "var _oForm = $(this).closest('form')" + CRLF
  else 
    cRet += "var _oForm = $('#" + cFormId + "')" + CRLF
  endif	                                 
  cRet += "doPostForm(_oForm, '" + cPost + "')";
    
return cRet

function wiRoute(acRoute, aaParams)
	local oAppMan := biGetApp()
	local cRoute := oAppMan:getRouteByName(acRoute)
	local aParams
	
	paramtype 0 var acRoute  as character
	paramtype 1 var aaParams as array optional default {}
  
  aParams := aClone(aaParams)
  aAdd(aParams, { "_route", cRoute })
    
return ajaxBaseGet(AC_ROUTE_WI, aParams)
               
static function ajaxBaseGet(acAction,  aaParams)
  local aParams := aClone(aaParams)

  aAdd(aParams, { "action", acAction})
   
return "?" + params2Get(aParams)


function wiMakeAction(acAction, aaParams, alAspas)
	local aAux := {}, cParams
	local cRet := "", aParams := iif(valType(aaParams) == "A", aClone(aaParams), {})

	default alAspas := .t.
	
  prepareParams(aParams)
	
	if acAction == AC_NONE
		cRet := "#"
	else
		aEval(aParams, { |x| aAdd(aAux, x[1]+"="+dwStr(x[2]))})
		cParams := bifwConcatWSep("&", aAux)
		if !empty(cParams)
			cParams := "&" + cParams
		endif
		
		if valType(acAction) == "C" .and. left(acAction,7) == "mailto:"
			cRet := acAction + cParams
		elseif valType(acAction) == "C" .and. left(acAction,3) == "js:"
			cRet := "javascript:" + substr(acAction,4)
		else
			cRet := "?action=" + acAction + cParams
			cRet := strTran(cRet, "&", "&amp;")
		endif
		
		if alAspas
			cRet := '"' + cRet + '"'
		endif
	endif
		
return cRet

/*
--------------------------------------------------------------------------------------
Monta tag para carga de bibliotecas JS
Args:
--------------------------------------------------------------------------------------
*/
function wiTagJSLib(acFileJS, acParams)

  paramtype 0 var acFileJS as character
  paramtype 1 var acParams as character optional default ""

return "<script language='javascript' type='text/javascript' src='" +acFileJS + "' " + acParams + "></script>"

/*
--------------------------------------------------------------------------------------
Monta tag para carga de JS
Args:
--------------------------------------------------------------------------------------
*/
function wiOpenJS()

return "<script language='javascript' type='text/javascript'>"

function wiCloseJS()

return "</script>"

/*
--------------------------------------------------------------------------------------
Monta tag para link a CSS externo
Args:
--------------------------------------------------------------------------------------
*/
function wiTagCssExt(acFileCSS, alPrint)
  local cRet := ""
  
  paramtype 0 var acFileCSS as character
  paramtype 1 var alPrint as logical optional default .F.
  
//  cRet := "<link rel='stylesheet' type='text/css' href='" + acFileCSS + "' title='default' />" + CRLF
  cRet := "<link rel='stylesheet' type='text/css' href='" + acFileCSS + "' />" + CRLF
  if alPrint
    cRet += "<link rel='stylesheet' type='text/css' href='" + acFileCSS + "_prn' media='print' title='default(prn)' />"
  endif
  
return cRet

/*
--------------------------------------------------------------------------------------
Formata medidas. Valores abaixo de 1.1 são considerados valores percentuais.
--------------------------------------------------------------------------------------
*/
function wiBuildMeasure(acnMeasure)
	local cRet := acnMeasure

  paramtype 0 var acnMeasure as character, numeric
  
	if valType(acnMeasure) == "N"
		cRet := alltrim(iif(acnMeasure <= 1 .and. !empty(acnMeasure), str(int(acnMeasure*100))+"%", str(acnMeasure)+"px"))
	endif

return cRet

/*
--------------------------------------------------------------------------------------
Prepara valores para sererem utilizados em JS
--------------------------------------------------------------------------------------
*/                                              
function wiStr2JS(axValue)
  local cRet := cValToChar(axValue)

  cRet := strTran(cRet, "<", "&lt;")
  cRet := strTran(cRet, ">", "&gt;")
  cRet := strTran(cRet, "\", "\\")
  cRet := strTran(cRet, "'", "\'")
  cRet := strTran(cRet, '"', '\"')
  cRet := strTran(cRet, CR, "\n")
  cRet := strTran(cRet, LF, "")

return cRet

function wiStr2Html(axValue)
  local cRet := cValToChar(axValue)

  cRet := strTran(cRet, "\", "\\")
  cRet := strTran(cRet, "'", "\'")
  cRet := strTran(cRet, '"', '\"')
  cRet := strTran(cRet, CR, "<br/>")
  cRet := strTran(cRet, LF, "")
  cRet := strTran(cRet, "&gt;", ">")
  cRet := strTran(cRet, "&lt;", "<")
  
return cRet

/*
--------------------------------------------------------------------------------------
Gera a estrutura para uma janela modal de alerta
--------------------------------------------------------------------------------------
*/                                              
function wiAlert(acMessage, acTitle, acDetails, aaJSActions)
	local cBuffer := "", nPos
	
	paramtype 0 var acMessage as character
	paramtype 1 var acTitle as character optional default "TOTVS"
	paramtype 2 var acDetails as character optional default ""
	paramtype 3 var aaJSActions as array optional default {}
	
	cBuffer += "var aOptions = {};" + CRLF
	cBuffer += "aOptions.modal = true;" + CRLF
	cBuffer += "aOptions.resizable = true;" + CRLF
	cBuffer += "aOptions.title = '" + acTitle + "';" + CRLF
	cBuffer += "aOptions.width = 500;" + CRLF
	cBuffer += "aOptions.minwidth = 500;" + CRLF
	cBuffer += "aOptions.height = 250;" + CRLF
	cBuffer += "aOptions.minheight = 250;" + CRLF
	cBuffer += "aOptions.draggable = false;" + CRLF
	
	cBuffer += "$('<div id=" + ASPAS_D + 'bi_wi_msg_alert' + ASPAS_D + " class="  + ASPAS_D + "bi-dialog-alert" + ASPAS_D + "></div>')"+CRLF
	cBuffer += ".dialog(aOptions)" + CRLF
	
	cBuffer += ".parents('.ui-dialog').find('.ui-dialog-titlebar').remove()" + CRLF
	
	cBuffer += "$('#bi_wi_msg_alert').parents('.ui-dialog').draggable({ handle: '.bi-dialog-alert-title'})" + CRLF
	
	cBuffer += "$(" + ASPAS_D + "<div id='bi_wi_msg_alert_title' class='bi-dialog-alert-title' style='position:absolute;width:100%;top:0px;height:31px'>"
	cBuffer += "<div class='left' style='position:absolute;top:0px;bottom:0px;left:0px;width:11px;'></div>"
	cBuffer += "<div class='center' style='position:absolute;top:0px;bottom:0px;left:11px;right:11px;'>" + wiStr2Js( acTitle ) + "<div class='close' title='" + STR0001 + "' style='position:absolute;right:0px;top:9px;width:16px;height:16px;'></div></div>"
	cBuffer += "<div class='right' style='position:absolute;top:0px;bottom:0px;right:0px;width:11px;'></div>"
	cBuffer += "</div>" + ASPAS_D + ")"
	cBuffer += ".appendTo('#bi_wi_msg_alert');" + CRLF
	
	cBuffer += "$(" + ASPAS_D + "<div id='bi_wi_msg_alert_header' class='bi-dialog-alert-header' style='position:absolute;top:31px;bottom:40px;left:0px;right:0px;overflow:hidden;'></div>" + ASPAS_D + ")"
	cBuffer += ".appendTo('#bi_wi_msg_alert');" + CRLF
	
	cBuffer += "$(" + ASPAS_D + "<div id='bi_wi_msg_alert_buttonpane' class='bi-dialog-alert-buttonpane' style='position:absolute;height:40px;bottom:0px;left:0px;right:0px;overflow:hidden;'></div>" + ASPAS_D + ")"
	cBuffer += ".appendTo('#bi_wi_msg_alert');" + CRLF
	
	cBuffer += "$('<div id=" + ASPAS_D + 'bi_wi_msg_alert_img' + ASPAS_D + " class="  + ASPAS_D + "bi-dialog-alert-img" + ASPAS_D + " style=" + ASPAS_D + "position:absolute;top:20px;bottom:5px;left:5px;width:100px;" + ASPAS_D + "></div>')"+CRLF
	cBuffer += ".appendTo('#bi_wi_msg_alert_header');" + CRLF
	
	cBuffer += "$('<div id=" + ASPAS_D + 'bi_wi_msg_alert_msg' + ASPAS_D + " class="  + ASPAS_D + "bi-dialog-alert-msg" + ASPAS_D + " style=" + ASPAS_D + "position:absolute;top:20px;bottom:5px;left:105px;right:0px;overflow:auto;" + ASPAS_D + "></div>')"+CRLF
	cBuffer += ".appendTo('#bi_wi_msg_alert_header');" + CRLF
	
	acMessage := wiStr2Html(acMessage)
	
	If !empty(acDetails)
		acMessage := acMessage + "<br/><br/><span id=" +ASPAS_D + "bi_msg_alert_btndetails" + ASPAS_D + "class=" + ASPAS_D + "bi-link" + ASPAS_D + ">" + STR0002 + "</span>"
	End If
	
	cBuffer += "$('#bi_wi_msg_alert_msg').html('" + acMessage + "');" + CRLF
	
	cBuffer += "$("+ASPAS_D+"<div tabindex='0' class='wi-jqbutton bi-button-default' style='position:absolute;right:20px;width:100px;top:5px;bottom:5px;'><div class='button-left'></div> <div class='button-center' unselectable='on'>" + STR0001 + "</div> <div class='button-right'></div></div>"+ASPAS_D+")"
	
	cBuffer += ".appendTo('#bi_wi_msg_alert_buttonpane')" + CRLF

  cBuffer += ".bind('click',function(){" + CRLF
  cBuffer += "     $('#bi_wi_msg_alert').parents('.ui-dialog').fadeOut(250, function() {$(this).remove}); $('#bi_wi_msg_alert').fadeOut(250, function() {$(this).remove()});"+CRLF
  if (nPos := ascan(aaJSActions, { |x| x[1] == "ok"})) > 0
	  cBuffer += "   " + aaJSActions[nPos,2] + ";" + CRLF
  endif
  cBuffer += "   })" + CRLF
  	
	cBuffer += "$('#bi_wi_msg_alert_title > .center > .close').bind('click',function(){" + CRLF
	cBuffer += "     $('#bi_wi_msg_alert').parents('.ui-dialog').fadeOut(250, function() {$(this).remove()}); $('#bi_wi_msg_alert').fadeOut(250, function() {$(this).remove()});" + CRLF
  if (nPos := ascan(aaJSActions, { |x| x[1] == "close"})) > 0
	  cBuffer += "   " + aaJSActions[nPos,2] + ";" + CRLF
  endif
  cBuffer += "   })" + CRLF
	
	If !empty(acDetails)
		cBuffer += "$('#bi_msg_alert_btndetails').bind('click',function() { $("+ASPAS_D+"#bi_wi_msg_alert_msg"+ASPAS_D+").html('" + wiStr2Html(acDetails) + "')})" + CRLF
	EndIf
	
	httpSend(cBuffer)

return

/*
--------------------------------------------------------------------------------------
Gera a tag <img>
Args: acImageFile - nome do arquivo de imagem
      anWidth - largura
      anHeight - altura
      acHint - "hint"
      acAltText - texto alternativo
      acStyle - estilos complementares
      acOnClick - envento JS a ser executado
      acID - id da imagem
      alMap - indica use de <map> (recomenda-se informar acID)
      alRollover - indica se a imagem criada deverá possuir rollover
      alDisabled - indica se a imagem deverá apresentar efeitos de imagem desabilitada para o usuário
--------------------------------------------------------------------------------------
*/                    
function wiUrlImage(acImageFile)
	local oAppMan := biGetApp()
  local cUrlImage := oAppMan:urlFile(oAppMan:getTheme() + "/" + acImageFile)
  
  if empty(cUrlImage)
    cUrlImage := oAppMan:urlFile(acImageFile)
  endif
  
return cUrlImage

function wiTagImage(acImageFile, anWidth, anHeight, acHint, acAltText, acStyle, acOnClick, acID, alMap, alRollover, alDisabled, acValue)
	local cRet := "", cClass := "", cStyle := ""

	default acHint := "" 
	default acAltText := acHint
	default acStyle := "" 
	default acOnClick := ""
	default acID := ""
	default anWidth := 16
	default anHeight := 16
	default alMap := .f.
	default alRollover := .T.
	default alDisabled := .F.
	default acValue	 := ""

	if !empty(acStyle)  
		if left(acStyle,1) == "#"
			cClass := ' class="'+substr(acStyle,2)+'" '
			acStyle := ""
		else
			acStyle += ";"
		endif
	endif
	
	cRet += "<img "+cClass
	if !empty(acID)
		cRet += " id='"+acID+"' "
	endif                      
	if alMap
		cRet += " usemap='#map"+acID + "' "
	endif

	cStyle := acStyle

	if !empty(anWidth) .and. anWidth <> -1
    cStyle += "width:"+wiBuildMeasure(anWidth)+";"
	endif
	if !empty(anHeight) .and. anHeight <> -1
    cStyle += "height:"+wiBuildMeasure(anHeight)+";"
	endif    

	if !empty(acOnClick)
    cStyle += cssCursorHand()+";"
	endif
	
	if !empty(cStyle)
		cRet += " style='"+cStyle +"'"
	endif
	
	if !alDisabled
		if !empty(wiUrlImage(strTran(acImageFile, ".gif", "_on.gif"), .f.))
			acImageFile := wiUrlImage(strTran(acImageFile, ".gif", "_off.gif"))
		else
			acImageFile := wiUrlImage(acImageFile)
		endif
	else
		acImageFile := wiUrlImage(strTran(acImageFile, ".gif", "_dis.gif"))
	endif
 
	if !empty(acOnClick)
	  cRet += " onClick="+ makeJSAction(acOnClick)
	endif
	
	if alRollover
		cRet += " onMouseOver='doMouseOver_img(this)'"
		cRet += " onMouseOut='doMouseOut_img(this)'"     
		//evento não suportado pelo W3C
		//cRet += " onMouseEnter='doMouseEnter_img(this)'" 
	endif

	if !empty(acValue)
		cRet += " value=" + acValue
	endif
	
	cRet += " border='0' alt='"+acAltText+"' title='"+acHint+"' src="+acImageFile+">"

return cRet

/*              		
--------------------------------------------------------------------------------------
Recupera o diretório de arquivos do servidor web
Args:
--------------------------------------------------------------------------------------
*/
function wiFileFisicalDirectory(acWebPath)
	Local cRootPath, cFilePath
  	
	default acWebPath := GetPvProfString(getEnvServer(), "RootPath", "", GetADV97())
	
	cRootPath := GetPvProfString(getEnvServer(), "RootPath", "", GetADV97())
	if upper(left(acWebPath, len(cRootPath)+1)) == upper(cRootPath) + "\"
		cFilePath := substr(acWebPath, len(cRootPath)+1)
	else
		cFilePath := acWebPath
	endif
		
return cFilePath

/*
--------------------------------------------------------------------------------------
Prepara parametros para serem enviados por AJAX
Args:
--------------------------------------------------------------------------------------
*/
static function params2Get(aaParams)
  local cRet := "", nInd, nLen
  local aAux := aClone(aaParams)
  
  prepareParams(aAux)

  nLen := len(aAux)        
  for nInd := 1 to nLen
    aAux[nInd, 2] := cValToChar(aAux[nInd, 2]) 
    aAux[nInd] := aAux[nInd, 1] + "=" + aAux[nInd, 2]
  next

  if len(aAux) > 0
    cRet += bifwConcatWSep("&", aAux)
  endif
  
return cRet

static function params2Ajax(aaParams)
  local cRet := '{', aAux, nInd, nLen
  
  if len(aaParams) == 2 .and. valType(aaParams[2]) == "A"
    cRet += "action:'" + aaParams[1] + "',"
    aAux := aClone(aaParams[2])
  else
    aAux := aClone(aaParams)
  endif
  prepareParams(aAux)  
  nLen := len(aAux)        
  for nInd := 1 to nLen
    aAux[nInd, 2] := dwStr(aAux[nInd, 2]) 
    if left(aAux[nInd, 2], 3) == "js:"
			aAux[nInd, 2] := substr(aAux[nInd, 2], 4)
		else
			aAux[nInd, 2] := "'" + aAux[nInd, 2] + "'"
		endif
    aAux[nInd] := aAux[nInd, 1] + ":" + aAux[nInd, 2]
  next

  if len(aAux) > 0
    cRet += bifwConcatWSep(",", aAux)
  endif
    
  cRet += "}"
  
return cRet

/*
--------------------------------------------------------------------------------------
Prepara a lista de parametros
--------------------------------------------------------------------------------------
*/
static function PrepareParams(aaParams)
	local nInd

	for nInd := 1 to len(aaParams)
	   if left(aaParams[nInd, 2],3) == "js:"
			aaParams[nInd, 2] := "'+" + substr(aaParams[nInd, 2], 4) + "+'"
	   elseif valtype(aaParams[nInd, 2]) == "L"
			aaParams[nInd, 2] := iif(aaParams[nInd, 2], CHKBOX_ON, CHKBOX_OFF)
		endif
	next
	  
return

/*
--------------------------------------------------------------------------------------
Limpa os bufferes WEB
Args:
--------------------------------------------------------------------------------------
*/
static _HtmlBuffer
static _JSBuffer
static _CurrentBuffer

function wiClrBuffer()

  _HtmlBuffer := ""
  _JSBuffer := ""
  _CurrentBuffer := ""

return 

/*
--------------------------------------------------------------------------------------
Bufferiza as solicitações de envio HTTP
Args:
--------------------------------------------------------------------------------------
*/
function wiHttpSend(acExp)
  local cVal := cValToChar(acExp)
  
  if cVal == wiOpenJS()
    _HtmlBuffer := _CurrentBuffer
    _CurrentBuffer := _JSBuffer
  elseif acExp == wiCloseJS()
    _JSBuffer := _CurrentBuffer
    _CurrentBuffer := _HtmlBuffer
  else  
    _CurrentBuffer := _CurrentBuffer + cVal + CRLF
  endif
 
//  conout(cVal)
return ""

/*
--------------------------------------------------------------------------------------
Descarrega buffers HTTP
Args:
--------------------------------------------------------------------------------------
*/
static _bHttpSend := &(strTran("{|x| _cHTML += @(x)}", "@", "httpSend"))
 
function wiWebSend()
  private _cHTML := ""

  if !empty(_HtmlBuffer) 
    eval(_bHttpSend, _HtmlBuffer)
  endif
  
  if !empty(_JSBuffer)
    eval(_bHttpSend, "<@@script@@>")
    eval(_bHttpSend, _JSBuffer)
  endif

  if empty(_HtmlBuffer) .and. empty(_JSBuffer)
    eval(_bHttpSend, _CurrentBuffer)
  endif

  wiClrBuffer()

return _cHTML

/*
--------------------------------------------------------------------------------------
Codifica strings para o formato URLEncode
Arg: acValue -> string, valor a ser codificado
Ret: cRet -> string, valor codificado
--------------------------------------------------------------------------------------
*/                      
function wiURLEncode(acValue)
	local cRet := acValue
	
	cRet := strtran(cRet, "%", "%25")
	cRet := strtran(cRet, "+", "%2B")
	cRet := strtran(cRet, "/", "%2F")
	cRet := strtran(cRet, "=", "%3D")
	cRet := strtran(cRet, " ", "%20")
	cRet := strtran(cRet, "&", "%26")
	cRet := strtran(cRet, "'", "%27")
	cRet := strtran(cRet, '"', "%22")
	cRet := strtran(cRet, ':', "%3A")
	cRet := strtran(cRet, '#', "%23")
		
return cRet

/*
--------------------------------------------------------------------------------------
Decodifica strings do formato URLEncode para string "normal"
Arg: acValue -> string, valor a ser decodificado
Ret: cRet -> string, valor decodificado
--------------------------------------------------------------------------------------
*/                      
function wiURLDecode(acValue)
	local cAux := acValue, cRet := "", nInd, cCode, cLetra

	for nInd := 1 to len(cAux)
		cLetra := substr(cAux, nInd, 1)
		if cLetra == "%"
			cCode := substr(cAux, nInd+1, 2)
			cRet += chr(hex2Int(cCode))
			nInd += 2
		else
			cRet += cLetra
		endif
	next

return cRet

/*
--------------------------------------------------------------------------------------
Verifica se a conexão é via 'web' ou não
Args: 
Ret: boolean, indicando que a conexão é via 'web'.
--------------------------------------------------------------------------------------
*/                                 
function wiIsWeb()

return getRemoteType() == -1
