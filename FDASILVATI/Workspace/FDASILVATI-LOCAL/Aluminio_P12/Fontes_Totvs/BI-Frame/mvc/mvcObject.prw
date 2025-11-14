// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Main
// Fonte  : mvcObject - Definição básica da classe básica
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCObject
Definição da classe básica do MVC.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class MVCObject from BIFWObject

	method mvcObject() constructor
	method _new() constructor
	method _endMVCObject()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCObject
Inicializa uma nova instância do objeto.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
method mvcObject() class mvcObject

  ::bifwObject()
  aAdd(::FClassesName, "MVCOBJECT")
  	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCObject
Finaliza a instância do objeto.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCObject() class mvcObject

  ::_endbifwObject()
  	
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
method _new() class mvcObject

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCObject() 

  if .f.
    _MVCObject()
  endif  

return