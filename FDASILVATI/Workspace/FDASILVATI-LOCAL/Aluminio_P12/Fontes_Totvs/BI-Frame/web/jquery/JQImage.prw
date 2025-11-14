// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : JQUERY
// Fonte  : JQImage - Definição classe de JQImage
// ---------+-----------------------+----------------------------------------------------
// Data	 | Autor					 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido	 | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQImage
Definição classe de JQImage

@author		0548-Alan Cândido
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class JQImage from JQObject

  data cBmpFile
  data lAutoSize
  data lStretch

	//Construtor
	method JQImage() constructor
	method _new() constructor

	//Destrutor
	method _endJQImage()
  method build() 
  method doRefresh() 

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQImage
Cria uma nova instância de JQImage

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method JQImage(aoHtmOwner) class JQImage

	::JQObject(aoHtmOwner)
	aAdd(::FClassesName, "JQIMAGE")
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endJQImage
Finaliza a instância de JQImage

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endJQImage() class JQImage

	::_endJQObject()
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} build
Envia o código de construção

@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method build() class JQImage

  wiHttpSend("$("+ASPAS_D+"<img id='" + wiStr2Js( ::FObjID ) + "' tabindex='0'>"+ASPAS_D+")")
  wiHttpSend(" .appendTo('#" + wiStr2Js( ::getParentControl():FObjID ) +"')")
  
  _Super:build()
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Atualização do objeto

@version	P11
@since		01/12/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class JQImage

  wiHttpSend("$('#" + ::FObjID +").attr('src', '" + wiUrlImage(::cBmpFile) + "')")
  //::lAutoSize 
  //::lStretch
  //TODO: implementar tratamentos para as propriedades acima
  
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
method _new() class JQImage

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _JQImage()
	if .F.
		_JQImage()
	endif
return