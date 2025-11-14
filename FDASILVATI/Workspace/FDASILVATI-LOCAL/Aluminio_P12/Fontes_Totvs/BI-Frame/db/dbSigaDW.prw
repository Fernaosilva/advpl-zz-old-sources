// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : DB
// Fonte  : dbSigaDW - Classe para conexão especializada em SigaDW
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} TDBSigaDW
Classe para conexão especializada em SigaDW

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class TDBSigaDW  from TDBDummy
  data FHandler
  data FConnected
  
  data RPC         as property
  data DWServer    as property
  data Port        as property
  data Environment as property
  data Empresa     as property
  data Filial      as property
  data DWName      as property
  
	method TDBSigaDW() constructor
	method _endTDBSigaDW()
  method _new() constructor
  
  method open()
  method close()

  method isOpen()
  method beginTransaction()
  method commit()
  method rollback()

  method createTable()
  method openTable()
  method closeTable()
  method isOpenTable()
  method refreshTable()
  method deleteTable()
  method canOpen()
  method canOpenIndex()
  method testOpen()
  method neterr()
  method openIndex()
  method isExclusive()
  method goTop()
  method goBottom()
  method goSkip()
  method createIndex()
  method recCount()
  method recNo()
  method eof()
  method bof()
  method getStruct()
  method updStruct()
  method dropIndexes()
  method seek()
  method found(acAlias)
  method fieldGet()
  method fieldPut()
  method fieldPos()
  method dbAppend()
  method dbDelete()
  method dbrLock()
  method dbrUnlock()
  method select()
  method indexkey()
  method indexOrd()
  method doMaxValue()
  method doCountValue()
  method dbSetFilter()
  method dbClearFilter()
  method getCatalog()
  method getDshDef()
  method callRPC()
  method callRPCError()
  
  method getRDDName()
  method clearIndex()
  method reindex()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} TDBSigaDW
Inicializa uma nova instância.

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@return    Instância do objeto
@sample
/*/
//-------------------------------------------------------------------------------------
method TDBSigaDW(acDWServer, anPort, acEnvironment, acEmp, acFil, acDWName) class TDBSigaDW

  paramtype 0 var acDWServer as character
  paramtype 1 var anPort as numeric 
  paramtype 2 var acEnvironment as character
  paramtype 3 var acEmp as character
  paramtype 4 var acFil as character
  paramtype 5 var acDWName as character
  
  ::TDBDummy()
  aAdd(::FClassesName, "TDBSIGADW")
                
  ::FHandler := nil
  ::FAutoOpen := .t.
  ::FRPC := nil
  ::FDWServer := acDWServer
  ::FPort := anPort
  ::FEnvironment := acEnvironment
  ::FEmpresa := acEmp
  ::FFilial  := acFil
  ::FDWName := acDWName
  
return

/*
--------------------------------------------------------------------------------------
Retorna o nome da RDD
Args: 
Rets: nRet -> numerico, numero de registros da tabela
--------------------------------------------------------------------------------------
*/                         
method getRDDName() class TDBSigaDW 

return "SIGADW"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endTDBSigaDW
Finaliza o objeto.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method _endTDBSigaDW() class TDBSigaDW

  ::_endTDBDummy()

return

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
method open() class TDBSigaDW
    
  if !::isOpen()
    if ::getRPC():connect(::getDWServer(), ::getPort())
      ::FConnected := .t.
      ::FHandler := ::callRPC("open", { ::getDWName() })
      if isNull(::FHandler)
        RAISE FATAL MESSAGE (::callRPCError())
      endif  
    else  
      raise not open
    endif  
  endif
  
return ::isOpen()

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
method close() class TDBSigaDW
   
  if ::isOpen()
    lRet := ::callRPC("close", { ::FHandler })
    ::getRPC():disconnect()
    ::FConnected := .f.
    ::FHandler := nil
  endif

return !::isOpen()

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
method isOpen() class TDBSigaDW
  local lRet := !isNull(::FHandler)

  if lRet               
    lRet := ::callRPC("isOpen", { ::FHandler })
  endif
  
return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} testOpen
Verifica se a conexão RPC esta estabelecida, abrindo-a se necessário

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009  
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method testOpen() class TDBSigaDW
  local lOk := ::FConnected
  
  if !lOk
    if ::FAutoOpen
      lOk := ::open()
    endif    
  endif    

  if !lOk
    RAISE NOT OPEN
  endif

return 
      
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} beginTransaction
Inicia uma transação no banco de dados.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009  
@return		logico, como trata-se de "dummy" retorna sempre .T.
@sample
/*/
//-------------------------------------------------------------------------------------
method beginTransaction() class TDBSigaDW
	RAISE ABSTRACT METHOD
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} commit
Confirma a transação no banco de dados.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009  
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method commit() class TDBSigaDW
	RAISE ABSTRACT METHOD
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} rollback
Cancela a transação no banco de dados.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009  
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method rollback() class TDBSigaDW
	RAISE ABSTRACT METHOD
return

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
method createTable(acTableName, aoFieldsDef) class TDBSigaDW
	RAISE ABSTRACT METHOD
return ::canOpen(acTablename)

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
method openTable(acTableName, acAlias, alExclusive, alReadOnly) class TDBSigaDW
	RAISE ABSTRACT METHOD
return !::neterr()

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
method closeTable(acAlias) class TDBSigaDW
	RAISE ABSTRACT METHOD
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} isOpenTable
Verifica se a tabela esta aberta.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009  
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method isOpenTable(acAlias) class TDBSigaDW
	RAISE ABSTRACT METHOD
return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} refreshTable
Força atualização do registro de uma tabela (refresh).

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009  
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method refreshTable(acAlias) class TDBSigaDW
	RAISE ABSTRACT METHOD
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
method deleteTable(acTablename) class TDBSigaDW
	RAISE ABSTRACT METHOD
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} canOpen
Testa se uma tabela pode ser aberta.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009  
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method canOpen(acTablename) class TDBSigaDW
	RAISE ABSTRACT METHOD
return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} canOpenIndex
Testa se o indice de uma tabela pode ser aberto.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009  
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method canOpenIndex(acTablename, acIndexname) class TDBSigaDW
	RAISE ABSTRACT METHOD
return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} netErr
Retorna código de erro.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009  
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method netErr() class TDBSigaDW
	RAISE ABSTRACT METHOD
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} dropIndexes
Remove os indices (fisicos) de uma tabela.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009  
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method dropIndexes(acTablename) class TDBSigaDW
	RAISE ABSTRACT METHOD
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} indexOff
Desliga os indices de uma tabela.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009  
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method clearIndex(acAlias) class TDBSigaDW
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Abre os arquivos de indices
Args: 
Rets: lRet -> lógico, indica se o processo foi bem suscedido
--------------------------------------------------------------------------------------
*/                         
method openIndex(acAlias, acIndexName) class TDBSigaDW
	RAISE ABSTRACT METHOD
return .t.

/*
--------------------------------------------------------------------------------------
Verifica se o arquivo esta aberto como exclusivo
Args: 
Rets: lRet -> lógico, indica se o processo foi bem suscedido
--------------------------------------------------------------------------------------
*/                         
method isExclusive(acAlias) class TDBSigaDW
	RAISE ABSTRACT METHOD
return .F. //!(dbInfo(DBI_SHARED)) //TODO: verificar como faze pois o TC não suporta

/*
--------------------------------------------------------------------------------------
Vai para o 1o registro da tabela
Args: 
Rets: lRet -> lógico, indica se o processo foi bem suscedido
--------------------------------------------------------------------------------------
*/                         
method goTop(acAlias) class TDBSigaDW
	RAISE ABSTRACT METHOD
return 

/*
--------------------------------------------------------------------------------------
Vai para o ultimo registro da tabela
Args: 
Rets: lRet -> lógico, indica se o processo foi bem suscedido
--------------------------------------------------------------------------------------
*/                         
method goBottom(acAlias) class TDBSigaDW
	RAISE ABSTRACT METHOD
return 

/*
--------------------------------------------------------------------------------------
Move 'n' registros
Args: 
Rets: lRet -> lógico, indica se o processo foi bem suscedido
--------------------------------------------------------------------------------------
*/                         
method goSkip(acAlias, anSkips) class TDBSigaDW
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Efetua a reindexação
Args: 
Rets: lRet -> lógico, indica se o processo foi bem suscedido
--------------------------------------------------------------------------------------
*/                         
method reindex(acAlias) class TDBSigaDW
	RAISE ABSTRACT METHOD
return


/*
--------------------------------------------------------------------------------------
Retorna o numero do indice corrente
Ret: nRet -> numerico, indice corrente
--------------------------------------------------------------------------------------
*/                                 
method createIndex(acAlias, acIndexName, acKeyExpr, abKeyExpr, alUnique) class TDBSigaDW
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Retorna se esta ou não no inicio do arquivo
Args: 
Rets: nRet -> boolean, indica se esta ou não no inicio
--------------------------------------------------------------------------------------
*/                         
method bof(acAlias) class TDBSigaDW
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Retorna se esta ou não no final do arquivo
Args: 
Rets: nRet -> boolean, indica se esta ou não no final
--------------------------------------------------------------------------------------
*/                         
method eof(acAlias) class TDBSigaDW
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Retorna a quantidade de registros
Args: 
Rets: nRet -> numerico, numero de registros da tabela
--------------------------------------------------------------------------------------
*/                         
method recCount(acAlias) class TDBSigaDW
	RAISE ABSTRACT METHOD
return 

/*
--------------------------------------------------------------------------------------
Retorna numero do registro corrente
Args: 
Rets: nRet -> numerico, numero de registros da tabela
--------------------------------------------------------------------------------------
*/                         
method recNo(acAlias) class TDBSigaDW
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Retorna a estrutura fisica de uma tabela
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method getStruct(acAlias, aaStruc) class TDBSigaDW
	RAISE ABSTRACT METHOD
return len(aaStruc) > 0
                
/*
--------------------------------------------------------------------------------------
Altera a estrutura fisica de uma tabela
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method updStruct(acTablename, aaOldStruc, aaNewStruc) class TDBSigaDW
	RAISE ABSTRACT METHOD
return lRet

/*
--------------------------------------------------------------------------------------
Altera a estrutura fisica de uma tabela
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method seek(acAlias, anIndexNumber, aaKeyValue, aoIndex, alSoftseek) class TDBSigaDW
	RAISE ABSTRACT METHOD
return ::found(acAlias)

method found(acAlias) class TDBSigaDW
	RAISE ABSTRACT METHOD
return (acAlias)->(found())

/*
--------------------------------------------------------------------------------------
Recurera o valor de um campos especifico.
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method fieldGet(acAlias, anField) class TDBSigaDW
	RAISE ABSTRACT METHOD
return
    
/*
--------------------------------------------------------------------------------------
Modifica o valor de um campos especifico.
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method fieldPut(acAlias, anField, axValue) class TDBSigaDW
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Recupera a posição fisica de um campo
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method fieldPos(acAlias, acField) class TDBSigaDW
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Adiciona um registro em branco
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method dbAppend(acAlias, alLock) class TDBSigaDW
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Elimina o registro corrente
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method dbDelete(acAlias) class TDBSigaDW
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Trava registro para edição
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method dbrlock(acAlias) class TDBSigaDW
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Libera registro travado 
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method dbrUnlock(acAlias) class TDBSigaDW
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Retorna o alias corrente
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method select() class TDBSigaDW
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Retorna a expressão do indice corrente ou do solicitado
Arg: anOrder -> numérico, numero do indice desejado ou nil para corrente
Ret: cRet -> string, expressão do indice
--------------------------------------------------------------------------------------
*/                                 
method indexkey(acAlias, anOrder) class TDBSigaDW
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Retorna o numero do indice corrente
Ret: nRet -> numerico, indice corrente
--------------------------------------------------------------------------------------
*/                                 
method indexOrd(acAlias) class TDBSigaDW
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Obtemo o maior valor de um campo
Ret: xRet -> 
--------------------------------------------------------------------------------------
*/                                 
method doMaxValue(acTablename, acFieldName, acWhere) class TDBSigaDW
	RAISE ABSTRACT METHOD
return 

/*
--------------------------------------------------------------------------------------
Efetua uma contagem na base de dados
Ret: xRet -> 
--------------------------------------------------------------------------------------
*/                                 
method doCountValue(acTablename, acFieldName, acWhere) class TDBSigaDW
	RAISE ABSTRACT METHOD
return


/*
--------------------------------------------------------------------------------------
Aplica filtro
Ret: xRet -> 
--------------------------------------------------------------------------------------
*/                                 
method dbSetFilter(acAlias, acbExp) class TDBSigaDW
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Limpa filtro
Ret: xRet -> 
--------------------------------------------------------------------------------------
*/                                 
method dbClearFilter(acAlias) class TDBSigaDW
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Recupera o catalogo do SGDB
Ret: xRet -> 
--------------------------------------------------------------------------------------
*/                                 
method getCatalog(aaTableList, acMask) class TDBSigaDW
  local aAux

  paramtype 0 var aaTableList as array
  paramtype 1 var acMask      as character optional default ""

  aAux := ::callRpc("getCatalog", { acMask } )
  aEval(aAux, { |x| aAdd(aaTableList, aClone(x)) })

return len(aaTableList)

/*
--------------------------------------------------------------------------------------
Propriedade RPC
Ret: xRet -> 
--------------------------------------------------------------------------------------
*/                                 
method getRPC() class TDBSigaDW
  
  if isNull(::FRPC)
    ::FRPC := TRpc():New( ::getEnvironment() ) 
    ::FConnected := .f.
  endif

return ::FRPC

/*
--------------------------------------------------------------------------------------
Propriedade DWServer
Ret: xRet -> 
--------------------------------------------------------------------------------------
*/                                 
method getDWServer() class TDBSigaDW

return ::FDWServer

/*
--------------------------------------------------------------------------------------
Propriedade Port
Ret: xRet -> 
--------------------------------------------------------------------------------------
*/                                 
method getPort() class TDBSigaDW

return ::FPort

/*
--------------------------------------------------------------------------------------
Propriedade Environment
Ret: xRet -> 
--------------------------------------------------------------------------------------
*/                                 
method getEnvironment() class TDBSigaDW

return ::FEnvironment

/*
--------------------------------------------------------------------------------------
Propriedade Empresa
Ret: xRet -> 
--------------------------------------------------------------------------------------
*/                                 
method getEmpresa() class TDBSigaDW

return ::FEmpresa

/*
--------------------------------------------------------------------------------------
Propriedade Filial
Ret: xRet -> 
--------------------------------------------------------------------------------------
*/                                 
method getFilial() class TDBSigaDW

return ::FFilial

/*
--------------------------------------------------------------------------------------
Propriedade DWName
Ret: xRet -> 
--------------------------------------------------------------------------------------
*/                                 
method getDWName() class TDBSigaDW

return ::FDWName

/*
--------------------------------------------------------------------------------------
Método callRPC
Ret: xRet -> 
--------------------------------------------------------------------------------------
*/                                 
method callRPC(acCommand, aaParams) class TDBSigaDW
  
  ::testOpen()
  
return ::getRPC():callProcEX("biRpcSrv", ::className(), acCommand, aaParams)

/*
--------------------------------------------------------------------------------------
Método callRPCError
Ret: xRet -> 
--------------------------------------------------------------------------------------
*/                                 
method callRPCError() class TDBSigaDW

return ::getRPC():callProcEX("biRpcSrv", "RPCCALL", "GETLASTERROR")

/*
--------------------------------------------------------------------------------------
Método getDshDef()
Ret: xRet -> 
--------------------------------------------------------------------------------------
*/                                 
method getDshDef(acView, acName) class TDBSigaDW

  paramtype 0 var acView as character
  paramtype 1 var acName as character

return ::callRpc("GETDSHDEF", { acView, acName })
      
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
method _new() class TDBSigaDW

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _TDBSigaDW()

  if .f.
    _TDBSigaDW()
  endif  

return