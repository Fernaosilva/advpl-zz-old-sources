// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : JQUERY
// Fonte  : JQGet - Definição classe de JQGet
// ---------+-----------------------+----------------------------------------------------
// Data	 | Autor					 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido	 | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQGet
Definição classe de JQGet

@author		0548-Alan Cândido
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class JQGet from JQObject
  data picture
  data lpassword
  data nMaxLen
  data cValue
  data lMultiline
  data cValueType

	//Construtor
	method JQGet() constructor
	method _new() constructor

 	method build() 
	method doRefresh()
	
	method getSelector()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQGet
Cria uma nova instância de JQGet

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method JQGet(aoHtmOwner) class JQGet

	::JQObject(aoHtmOwner)
	aAdd(::FClassesName, "JQGET")

	::picture := ""
	::lpassword := .F.
	::nMaxLen := 0 
	::lMultiline := .f.
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} build
Envia o código de construção

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method build() class JQGet
  local cType := iif(::lPassword, " type='password' ", " type='text' ")
  local cMaxLen	:= iif(::nMaxLen>0, " maxlength='" + cValToChar( ::nMaxLen ) + "' " , "")
  LOCAL cAux := "", cDatePicker := ""

  cAux := ("$("+ASPAS_D+"<div id='" + wiStr2Js( ::FObjID ) + "_ext'>")
  if ::lMultiline
     cAux += ("<textarea id='" + wiStr2Js( ::FObjID ) + "' name='" + wiStr2Js( ::FName ) + "'" + cMaxLen + " style='position:absolute;width:100%;height:100%;'></textarea>")
  else
     cAux += ("<input " + cType + " id='" + wiStr2Js( ::FObjID ) + "' name='" + wiStr2Js( ::FName ) + "'" + cMaxLen + " value='' style='position:absolute;width:100%;height:100%;'/>")
     if ::cValueType == "D"
			cDatePicker += '$("#' + wiStr2Js( ::FObjID ) + '").datepicker() '
     endif
  endif    
  cAux += "</div>"+ASPAS_D+")"
  wiHttpSend(cAux)
  wiHttpSend(" .appendTo('#" + wiStr2Js( ::getParentControl():FObjID ) +"')")
  wiHttpSend(" .addClass('wi-" + lower( wiStr2Js( ::className() ) ) +"')")
  
  cDatePicker := "$(function() { " + cDatePicker + " } )"
  
  wiHttpSend(cDatePicker)
  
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
method doRefresh() class JQGet
	local cDom := "$('#" + ::FObjID + "')"
//	wiHttpSend( cDom + ".attr('value','" + wiStr2Html(::cValue) +"')" )
	wiHttpSend( cDom + ".val('" + wiStr2JS(::cValue) +"')" )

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
/*/{Protheus.doc} doRefresh
Retorna seletor do objeto DOM
		
@return		String
@version		P11
@since		02/12/2009
/*/
//-------------------------------------------------------------------------------------
method getSelector() class JQGet
return "$('#" + ::FObjID + "_ext')"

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
method _new() class JQGet

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _JQGet()
	if .F.
		_JQGet()
	endif
return