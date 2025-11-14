// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : JQUERY
// Fonte  : JQDialog - Definição classe de JQDialog
// ---------+-----------------------+----------------------------------------------------
// Data	 | Autor					 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido	 | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"
#include "bifjqdialo.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQDialog
Definição classe de JQDialog

@author		0548-Alan Cândido
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class JQDialog from JQObject
	data lPopUp 
	//Construtor
	method JQDialog() constructor
	method _new() constructor

	//Destrutor
	method _endJQDialog()
	method activate()
	method build() 
	method close() 
	method doRefresh()
	method getSelector()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQDialog
Cria uma nova instância de JQDialog

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method JQDialog(aoHtmOwner) class JQDialog
	::JQObject(aoHtmOwner)
	aAdd(::FClassesName, "JQDIALOG")
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endJQDialog
Finaliza a instância de JQDialog

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endJQDialog class JQDialog

	::_endJQObject()

return
		 
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} activate
Ativa a janela

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------

method activate() class JQDialog

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} build
Envia o código de construção

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method build() class JQDialog
	local cHtml := ""
	  
	if ::lPopUp
		wiHttpSend("var aOptions = Array()")														 
		
		if !isNull( ::nLeft )
			wiHttpSend("aOptions.left = " + cValToChar(::nLeft))
		endif
		
		if !isNull( ::nRight )
			wiHttpSend("aOptions.right = " + cValToChar(::nRight))
		endif
		
		if !isNull( ::nTop )
			wiHttpSend("aOptions.top = " + cValToChar(::nTop))
		endif
		
		if !isNull( ::nBottom )
			wiHttpSend("aOptions.bottom = " + cValToChar(::nBottom+36))
		endif
		
		if !isNull( ::nWidth )
			wiHttpSend("aOptions.width = " + cValToChar(::nWidth))
		endif
		
		if !isNull( ::nHeight )
			wiHttpSend("aOptions.height = " + cValToChar(::nHeight+36))
		endif
                                          
	 	wiHttpSend("aOptions.modal = true")
	 	wiHttpSend("aOptions.closeOnEscape = false")
		wiHttpSend("aOptions.resizable = false")
		wiHttpSend("aOptions.draggable = false")
	endif	
    
	cHtml += "$("+ASPAS_D+"<div id='" + ::FObjID + "_DLG'>"  
	cHtml += "  <form style='position:absolute;width:100%;height:100%;margin:0px;padding:0px;' id='" + ::FObjID + "_FORM'>"   
	cHtml += "    <input type='hidden' id='_form' name='_form' value='" + ::FName + "'>"   
	cHtml += "    <input type='hidden' id='_controller' name='_controller' value='"+::FIDController+"'>"   

	if ::lPopUp	
		cHtml += "    <div id='" + ::FObjID + "_title' class='bi-dialog-title' style='position:absolute;width:100%;top:0px;height:31px'>"
		cHtml += "    <div class='left' style='position:absolute;top:0px;bottom:0px;left:0px;width:11px;'></div>"
		cHtml += "    <div class='center' style='position:absolute;top:0px;bottom:0px;left:11px;right:11px;'><span></span><div class='close' title='" + STR0001 +"' style='position:absolute;right:0px;top:9px;width:16px;height:16px;'></div></div>"	//###Fechar
		cHtml += "    <div class='right' style='position:absolute;top:0px;bottom:0px;right:0px;width:11px;'></div>"
		cHtml += "    </div>"
		
		cHtml += "    <div id='" + ::FObjID + "' class='bi-dialog-popup bi-dialog-content' style='position:absolute;width:100%;top:31px;bottom:0px'></div>"
	else
		cHtml += "    <div id='" + ::FObjID + "' class='bi-dialog-nopopup bi-dialog-content' style='position:absolute;left:0px;right:0px;top:0px;bottom:0px'></div>"
	endif	                        
	
	cHtml += "  </form>"   
	cHtml += "</div>"+ASPAS_D+")"
	
	wiHttpSend(cHtml)
	wiHttpSend(" .appendTo(document.body)")
	wiHttpSend(" .css('padding-left', '0px')")
	wiHttpSend(" .css('padding-right', '0px')")
    
	if ::lPopUp
		wiHttpSend(" .dialog( aOptions )")
		::lAlignJQ := .F.                 

		wiHttpSend(" .parents('.ui-dialog').find('.ui-dialog-titlebar').remove()")  

		wiHttpSend(::getSelector())

		wiHttpSend( " .parents('.ui-dialog').draggable({ handle: '.bi-dialog-title'})" )
	
		wiHttpSend("$('#" + ::FObjID + "_title > .center > .close').bind('click', function(){")
		wiHttpSend( wiAjaxPost("postForm", {{ "_event", ::FObjID + ":" + int2Hex( abs( EV_CLOSE_VIEW ), 4) }}) )
		wiHttpSend(" })")
		
		wiHttpSend(::getSelector())  
	else
		::lAlignJQ := .T.	
	endif

	_Super:build()
  
return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Atualização do objeto

@version	P11
@since		01/12/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class JQDialog

	if ::lPopUp
		wiHttpSend( "$('#" + ::FObjID + "_title > .center > span').html('" + wiStr2Js( ::cCaption ) + "')" )
	endif	

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} close
Fecha a janela

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method close() class JQDialog

  wiHttpSend( ::getSelector() + ".parents('.ui-dialog').remove()" ) 
  wiHttpSend( ::getSelector() + ".remove()" )

return	 


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Retorna objeto DOM
		
@return		String
@version		P11
@since		02/12/2009
/*/
//-------------------------------------------------------------------------------------
method getSelector() class JQDialog
return "$('#" + ::FObjID + "_DLG')"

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
method _new() class JQDialog

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _JQDialog()
	if .F.
		_JQDialog()
	endif
return	