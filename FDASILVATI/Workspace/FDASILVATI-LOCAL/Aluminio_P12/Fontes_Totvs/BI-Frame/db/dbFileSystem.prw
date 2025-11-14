// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : DB
// Fonte  : dbFileSystem - Definição da classe de conexão a um sistema de arquivos (FileSystem)
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} TDBFileSystem
Definição básica da classe de conexão a banco de dados.
Esta classe é uma classe "dummy", não faz absolutamente nada.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class TDBFileSystem from TDBDummy
  data DAOList as property

  data FOpen
      
	method TDBFileSystem() constructor
	method _endTDBFileSystem()
  method _new() constructor

  method open()
  method close()

  method isOpen()

  method createTable()
  method openTable()
  method closeTable()
  method deleteTable()
  
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} TDBFileSystem
Inicializa uma nova instância.

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@return    Instância do objeto
@sample
/*/
//-------------------------------------------------------------------------------------
method TDBFileSystem(acRootPath, alCreateDir) class TDBFileSystem

  paramtype 0 var acRootPath as character
  paramtype 1 var alCreateDir as logical optional default .f.
  
  ::BIFWObject()       
  aAdd(::FClassesName, "TDBFILESYSTEM")

  ::FRootPath := acRootPath
  ::FDAOList := ::FChildren

  if alCreateDir
    bifwForceDir(acRootPath)
  endif
    
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endTDBFileSystem
Finaliza o objeto.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method _endTDBFileSystem() class TDBFileSystem

  ::close()
  ::FDAOList := nil

  ::_endTDBDummy()
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} open
Efetua a conexão com a base de dados (diretorio).

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		logico, retorna .T. se o diretorio estiver acessivel
@sample
/*/
//-------------------------------------------------------------------------------------
method open() class TDBFileSystem
  local cPath := ::getRootPath() + "\*.*"
	local aFiles := directory(cPath, "D")

	::FOpen := len(aFiles) > 0

return ::FOpen

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} close
Encerra a conexão com a base de dados.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method close() class TDBFileSystem

  ::FOpen := .F.
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} isOpen
Indica se a conexão encontra-se aberto.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009  
@return		logico, como trata-se de "dummy" retorna sempre .T.
@sample
/*/
//-------------------------------------------------------------------------------------
method isOpen() class TDBFileSystem

return ::FOpen
      
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} createTable
Cria uma tabela.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009  
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method createTable(acTableName, aoFldsDef) class TDBFileSystem
  local oDAO, oFieldDef, oTarget, nInd, nLen
  
  paramtype 0 var acTableName as character
  paramtype 1 var aoFldsDef as object
              
  oDAO := IDAOSPF():IDAOSPF(self, acTableName)
  oTarget := oDAO:getFldsDef()
  
  nLen := aoFldsDef:childCount()
   
  for nInd := 1 to nLen
    oFieldDef := aoFldsDef:childByPos(nInd)
    oTarget:addField(oFieldDef:getName(), oFieldDef:getType(), oFieldDef:getLen(), oFieldDef:getNDec())
  next
  
  oDAO:createTable()
      
return oDAO

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} openTable
Abre uma tabela.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009  
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method openTable(acTableName, alExclusive) class TDBFileSystem
  local oDAO
  
  paramtype 0 var acTablename as character
  paramtype 1 var alExclusive as logical optional default .F.

  oDAO := IDAOSPF():IDAOSPF(self, acTableName)
  oDAO:open()
  
return oDAO

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} closeTable
Fecha uma tabela.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009  
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method closeTable(aoDAO) class TDBFileSystem

  paramtype 0 var aoDAO as object
        
  if aoDAO:isOpen()               
    aoDAO:close()
  endif
    
  release object aoDAO
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} deleteTable
Deleta uma tabela.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009  
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method deleteTable(acTablename) class TDBFileSystem
  local cFile := ::getRootPath() + "\" + acTablename
  local cFileDef := bifwChgFileExt(cFile, ".DEF")
  
  paramtype 0 var acTablename as character

  if file(cFile)
    ferase(cFile)
  endif

  if file(cFileDef)
    ferase(cFileDef)
  endif
  
return

method getDAOList() class TDBFileSystem

return ::FDAOList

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
method _new() class TDBFileSystem

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _TDBFileSystem()

  if .f.
    _TDBFileSystem()
  endif  

return