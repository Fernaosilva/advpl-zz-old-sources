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

#define BASE_DIR "_DBMEMORY"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} TDBMemory
Definição básica da classe de conexão a banco de dados.
Esta classe é uma classe "dummy", que não faz nada (abstração).

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class TDBMemory from TDBxBase
  
	method TDBMemory() constructor
	method _endTDBMemory()
  method _new() constructor

  method open()
  method close() 
  
  method getInfo()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} TDBMemory
Inicializa uma nova instância.

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@return    Instância do objeto
@sample
/*/
//-------------------------------------------------------------------------------------
method TDBMemory() class TDBMemory
  local cID := iif(wiIsWeb(), HttpSession->SessionID, int2hex(ThreadID(), 6))
   
  ::TDBxBase(BASE_DIR + "\DB" + cID + ".DB")
  aAdd(::FClassesName, "TDBMEMORY") 

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} free
Finaliza o objeto.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method _endTDBMemory() class TDBMemory

  ::_endTDBMEMORY()

return

method close() class TDBMemory
  local cPath := ::getRootPath() + "\*.*"
	local aFiles := directory(cPath, "D")

	aEval(aFiles, { |x| iif(x[5]=="D", , ferase(::getRootPath() + "\" + x[1])) } )
  
return _Super:close()

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} open
Efetua a conexão com a base de dados.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		logico, indica se a conexão foi bem suscedida
@sample
/*/
//-------------------------------------------------------------------------------------
method open() class TDBMemory
	
	if !::isOpen()            
	  wfForceDir(::getRootPath())
	  _Super:open()
  endif
  
return ::isOpen()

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
method _new() class TDBMemory

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getInfo
Retorna informações sobre a conexão.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method getInfo() class TDBMemory
    
return _Super:getInfo() + "Armazenamento temporário"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} biClearDBMem()
Limpa "DB de memória"

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
function biClearDBMem()
  local aDir, aFiles, nInd
  local nBytes := 0
  
	aDir := directory(BASE_DIR + "\*.*", "D")
	nLen := len(aDir)
	
	for nInd := 1 to nLen
	  if (aDir[nInd, 1] == "." .or. aDir[nInd, 1] == "..")
	  else
      aFiles := directory(BASE_DIR + "\" + aDir[nInd, 1]+"\*.*", "F")
      aEval(aFiles, { |x| nBytes := nBytes + x[2], ferase(BASE_DIR + "\" + aDir[nInd, 1] + "\" + x[1])})
      dirRemove(BASE_DIR + "\" + aDir[nInd, 1])
    endif
  next

return transform(nBytes / 1024, "@E 99,999.9 KBytes")

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _TDBMemory()

  if .f.
    _TDBMemory()
  endif  

return