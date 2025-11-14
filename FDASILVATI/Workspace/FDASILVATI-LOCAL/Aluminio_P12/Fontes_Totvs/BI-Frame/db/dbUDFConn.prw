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
/*/{Protheus.doc} TDBUDFConn
Definição da classe de conexão a UDF

@author		1431 - BI Team
@version	P11
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class TDBUDFConn from TDBDummy
  data Server   as property
  data Port     as property
  data Environ  as property
  data Emp  	as property
  data Fil 		as property
  data Username as property
  data Password as property
  data Catalog  as property
  data Struct   as property
  data UdfData  as property
  
  method TDBUDFConn(acServer, acEnviron, acEmp, acFil, acUsername, acPassword, acCatalog, acStruct, acData) constructor
  method _endTDBUDFConn()
  method _new() constructor
  
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} TDBUDFConn
Inicializa uma nova instância.

@author    1431 - BI Team
@version   P11 
@since	   15/07/2009
@return    Instância do objeto
@sample
/*/
//-------------------------------------------------------------------------------------
method TDBUDFConn(acServer, acEnviron, acEmp, acFil, acUsername, acPassword, acCatalog, acStruct, acData) class TDBUDFConn
  local cServer, nPort := 0

  paramtype 0 var acServer		as character
  paramtype 1 var acEnviron  	as character
  paramtype 2 var acEmp    	as character
  paramtype 3 var acFil    	as character
  paramtype 4 var acUsername  as character
  paramtype 5 var acPassword  as character
  paramtype 6 var acCatalog   as character
  paramtype 7 var acStruct   	as character
  paramtype 8 var acData   	as character
  
  ::TDBDummy()
  aAdd(::FClassesName, "TDBUDFConn")
  
  biExtPort(trim(acServer), @cServer, @nPort)
  ::FServer   	:= cServer
  ::FPort     	:= iif(nPort == 0, 1234, nPort)
  
  ::FEnviron  	:= trim(acEnviron)
  ::FEmp			:= trim(acEmp)
  ::FFil 		:= trim(acFil)
  ::FUsername 	:= trim(acUsername)
  ::FPassword 	:= trim(acPassword)
  ::FCatalog 	:= trim(acCatalog)
  ::FStruct 	:= trim(acStruct)
  ::FUdfData 	:= trim(acData)
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endTDBUDFConn()
Finaliza o objeto.

@author		1431 - BI Team
@version	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method _endTDBUDFConn() class TDBUDFConn
  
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
method _new() class TDBUDFConn

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _TDBUDFConn()

  if .f.
    _TDBUDFConn()
  endif  

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getServer
Método gettter da propriedade Server

@author		1431 - BI Team
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method getServer() class TDBUDFConn

return ::FServer

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getPort
Método gettter da propriedade Port

@author		1431 - BI Team
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method getPort() class TDBUDFConn

return ::FPort

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getEnviron
Método gettter da propriedade Environ

@author		1431 - BI Team
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method getEnviron() class TDBUDFConn

return ::FEnviron

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getEmp
Método gettter da propriedade Emp

@author		1431 - BI Team
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method getEmp() class TDBUDFConn

return ::FEmp

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getFil
Método gettter da propriedade Fil

@author		1431 - BI Team
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method getFil() class TDBUDFConn

return ::FFil

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getUsername
Método gettter da propriedade Username

@author		1431 - BI Team
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method getUsername() class TDBUDFConn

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
method getPassword() class TDBUDFConn

return ::FPassword

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getCatalog
Método gettter da propriedade Catalog

@author		1431 - BI Team
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method getCatalog() class TDBUDFConn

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
method getStruct() class TDBUDFConn

return ::FStruct

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getUdfData
Método gettter da propriedade UdfData

@author		1431 - BI Team
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method getUdfData() class TDBUDFConn

return ::FUdfData