// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Fields
// Fonte  : BIFWFldNumeric - Definição de campo
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIFWFldNumeric
Definição da classe básica para definição de campo do tipo numerico.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class BIFWFldNumeric from BIFWFld
	
	method BIFWFldNumeric(acName, anLen, anNDec) constructor
	method _new() constructor

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIFWFldNumeric
Inicializa uma nova instância de definição de campo do tipo numerico.

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@return    Instância do objeto
@paramater aoOwner, "dono" do objeto
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method BIFWFldNumeric(acName, anLen, anNDec, acLabel) class BIFWFldNumeric

 paramtype 0 var acName    as character
 paramtype 1 var anLen     as numeric 
 paramtype 2 var anNDec    as numeric 
 paramtype 3 var acLabel   as character
     
 ::BIFWFld(acName, "N", anLen, anNDec, 1, 18, acLabel)
 aAdd(::FClassesName, "BIFWFLDNUMERIC")
 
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
method _new() class BIFWFldNumeric

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _BIFWFldNumeric()

  if .f.
    _BIFWFldNumeric()
  endif  

return