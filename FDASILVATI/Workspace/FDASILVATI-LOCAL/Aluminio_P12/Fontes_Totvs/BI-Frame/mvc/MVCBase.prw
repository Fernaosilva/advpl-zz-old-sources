// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Main
// Fonte  : mvcBase - Definição classe básica MVCBase
//          Esta classe é utilizada em definições via comandos definidos em "mvcCmds.ch".
//          Não a utilize como classe "pai". A classe básica do MVC é "MVCObject"
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCBase
Definição classe básica MVCBase

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class MVCBase from MVCObject
  data FController
    
	method MVCBase() constructor
	method _new() constructor

  method getController()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCBase
Inicializa uma nova instância do objeto.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
method MVCBase(aoController) class MVCBase
  
  ::MVCObject()
 	aAdd(::FClassesName, "MVCBASE")

  ::FController := aoController
  ::ajaxBlock()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getController
Recupera o 'controller'

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
method getController() class MVCBase
   	
return ::FController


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
method _new() class MVCBase

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCBase() 

  if .f.
    _MVCBase()
  endif  

return