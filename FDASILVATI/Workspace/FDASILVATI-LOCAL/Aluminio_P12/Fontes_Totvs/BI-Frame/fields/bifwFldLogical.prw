// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Fields
// Fonte  : BIFWFldLogical - Definição de campo
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIFWFldLogical
Definição da classe básica para definição de campo do tipo lógico.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class BIFWFldLogical from BIFWFld
	
	method BIFWFldLogical(acName) constructor
	method _new() constructor

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIFWFldLogical
Inicializa uma nova instância de definição de campo do tipo lógico.

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@return    Instância do objeto
@paramater aoOwner, "dono" do objeto
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method BIFWFldLogical(acName, acLabel) class BIFWFldLogical

 paramtype 0 var acName    as character
 paramtype 1 var acLabel   as character

 ::BIFWFld(acName, "L", 1, 0, 1, 1, acLabel)
 aAdd(::FClassesName, "BIFWFLDLOGICAL")
 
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
method _new() class BIFWFldLogical

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _BIFWFldLogical()

  if .f.
    _BIFWFldLogical()
  endif  

return