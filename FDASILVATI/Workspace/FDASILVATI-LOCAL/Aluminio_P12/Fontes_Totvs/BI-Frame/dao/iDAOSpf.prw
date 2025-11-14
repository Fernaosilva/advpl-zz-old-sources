// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : DAO
// Fonte  : IDAOSpf - Definição do DAO XML
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

#define CRIPTO_DEF .F.

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} IDAOSpf
Definição da classe IDAOSpf

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class IDAOSpf from IDAO

	method IDAOSpf() constructor
	method _new() constructor

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} IDAOSpf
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
method IDAOSpf(aoDatabase, acAlias) class IDAOSpf
  local oApp := biGetApp()
                                    
  paramtype 0 var aoDatabase as object optional default oApp:getDBDefault("SPF")
  
  ::IDAO(aoDatabase, acAlias)
  aAdd(::FClassesName, "IDAOSPF")
 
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
method _new() class IDAOSpf

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _IDAOSpf()

  if .f.
    _IDAOSpf()
  endif  

return