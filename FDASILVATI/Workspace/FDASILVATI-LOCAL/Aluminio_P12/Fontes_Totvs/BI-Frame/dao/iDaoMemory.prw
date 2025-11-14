// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : DAO
// Fonte  : IDAOMemory - Definição da classe de acesso a tabelas em memoria
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} IDAOMemory
Definição da classe de acesso a tabelas (semelhante a codeBase)

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class IDAOMemory from IDAO
    	
	method IDAOMemory() constructor
	method _new() constructor

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} IDAOMemory
Inicializa uma nova instância.

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@parameter 
  Objeto de conexão ao banco de dados, se não informado será criado um "dummy"
@return    Instância do objeto
@sample
/*/
//-------------------------------------------------------------------------------------
method IDAOMemory(aoDatabase, acAlias) class IDAOMemory
  local oApp := biGetApp()
                                    
  paramtype 0 var aoDatabase as object optional default oApp:getDBDefault("MEMORY")

  ::IDAO(aoDatabase, acAlias)
  aAdd(::FClassesName, "IDAOMEMORY")
 
  ::FAutoEdit := .T.
	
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
method _new() class IDAOMemory

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _IDAOMemory()

  if .f.
    _IDAOMemory()
  endif  

return