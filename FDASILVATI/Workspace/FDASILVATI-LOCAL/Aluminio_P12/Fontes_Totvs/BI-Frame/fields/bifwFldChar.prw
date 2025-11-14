// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Fields
// Fonte  : BIFWFldChar - Definição de campo
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIFWFldChar
Definição da classe básica para definição de campo do tipo caracter.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class BIFWFldChar from BIFWFld
	
	method BIFWFldChar(acName, anLen) constructor
	method _new() constructor
  method setValue(axValue)
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIFWFldChar
Inicializa uma nova instância de definição de campo do tipo caracter.

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@return    Instância do objeto
@paramater aoOwner, "dono" do objeto
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method BIFWFldChar(acName, anLen, acLabel) class BIFWFldChar

 paramtype 0 var acName    as character
 paramtype 1 var anLen     as numeric 
 paramtype 2 var acLabel   as character
 
 ::BIFWFld(acName, "C", anLen, 0, 1, 254, acLabel)
 aAdd(::FClassesName, "BIFWFLDCHAR")
 
return
      
method setValue(axValue) class BIFWFldChar

  _Super:setValue(axValue)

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
method _new() class BIFWFldChar

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _BIFWFldChar()

  if .f.
    _BIFWFldChar()
  endif  

return