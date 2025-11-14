// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Fields
// Fonte  : BIFWFldMemo - Definição de campo
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIFWFldMemo
Definição da classe básica para definição de campo do tipo memo.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class BIFWFldMemo from BIFWFld
	
	method BIFWFldMemo(acName) constructor
	method _new() constructor

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIFWFldMemo
Inicializa uma nova instância de definição de campo do tipo memo.

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@return    Instância do objeto
@paramater aoOwner, "dono" do objeto
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method BIFWFldMemo(acName, acLabel) class BIFWFldMemo

 paramtype 0 var acName    as character
 paramtype 1 var acLabel   as character
      
 ::BIFWFld(acName, "M", 10, 0, 10, 10, acLabel)
 aAdd(::FClassesName, "BIFWFLDMEMO")
 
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
method _new() class BIFWFldMemo

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _BIFWFldMemo()

  if .f.
    _BIFWFldMemo()
  endif  

return