// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : DAO
// Fonte  : iDAOXml - Definição do DAO XML
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"
#include "xmlxfun.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} IDAOXml
Definição da classe IDAOXml

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class IDAOXml from IDAO
  
	method IDAOXml() constructor
	method _new() constructor

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} IDAOXml
Inicializa uma nova instância.

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@parameter acFilename
  Nome fisico do arquivo XML. 
@return    Instância do objeto
@sample
/*/
//-------------------------------------------------------------------------------------
method IDAOXml(aoDatabase, acAlias) class IDAOXml
  local oApp := biGetApp()
                                    
  paramtype 0 var aoDatabase as object optional default oApp:getDBDefault("XML")
  
  ::IDAO(aoDatabase, acAlias)
  aAdd(::FClassesName, "IDAOXML")
 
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
method _new() class IDAOXml

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _IDAOXml()

  if .f.
    _IDAOXml()
  endif  

return