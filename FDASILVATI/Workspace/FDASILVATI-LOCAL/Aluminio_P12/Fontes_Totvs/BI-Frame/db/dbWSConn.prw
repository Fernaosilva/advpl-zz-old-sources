// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : DB
// Fonte  : dbTopConn - Definição da classe de conexão a banco de dados via TopConnect
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} TDBWSConn
Definição da classe de conexão a WS

@author		1431 - BI Team
@version	P11
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class TDBWSConn from TDBDummy
  data Username as property
  data Client	as property
  data Password as property
  data Catalog  as property
  data Struct   as property
  data wsData	as property
  
  method TDBWSConn(acUsername, acPassword, acClient, acCatalog, acStruct, acData) constructor
  method _endTDBWSConn()
  method _new() constructor
  
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} TDBWSConn
Inicializa uma nova instância.

@author    1431 - BI Team
@version   P11 
@since	   15/07/2009
@return    Instância do objeto
@sample
/*/
//-------------------------------------------------------------------------------------
method TDBWSConn(acUsername, acPassword, acClient, acCatalog, acStruct, acData) class TDBWSConn
  
  paramtype 1 var acUsername    as character
  paramtype 2 var acPassword   	as character
  paramtype 3 var acClient   	as character
  paramtype 4 var acCatalog   	as character
  paramtype 5 var acStruct   	as character
  paramtype 6 var acData	   	as character
  
  ::TDBDummy()
  aAdd(::FClassesName, "TDBWSCONN")
  
  ::FUsername 	:= trim(acUsername)
  ::FPassword 	:= trim(acPassword)
  ::FClient  	:= trim(acClient)
  ::FCatalog 	:= trim(acCatalog)
  ::FStruct 	:= trim(acStruct)
  ::FWsData  	:= trim(acData)
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endTDBWSConn
Finaliza o objeto.

@author		1431 - BI Team
@version	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method _endTDBWSConn() class TDBWSConn

  ::_endTDBDummy()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _new
Inicializa uma nova instância do objeto para efetuar a deserealização.
NÃO UTILIZA-LA PARA INSTANCIAR UM OBJETO.

@author		1431 - BI Team
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method _new() class TDBWSConn

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _TDBWSConn()

  if .f.
    _TDBWSConn()
  endif  

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getUsername
Método gettter da propriedade Username

@author		1431 - BI Team
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method getUsername() class TDBWSConn

return ::FUsername

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getPassword
Método gettter da propriedade Password

@author		1431 - BI Team
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method getPassword() class TDBWSConn

return ::FPassword

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getClient
Método gettter da propriedade Client

@author		1431 - BI Team
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method getClient() class TDBWSConn

return ::FClient

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getCatalog
Método gettter da propriedade Catalog

@author		1431 - BI Team
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method getCatalog() class TDBWSConn

return ::FCatalog

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getStruct
Método gettter da propriedade Struct

@author		1431 - BI Team
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method getStruct() class TDBWSConn

return ::FStruct

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getWSData
Método gettter da propriedade wsData

@author		1431 - BI Team
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method getWSData() class TDBWSConn

return ::FWSData