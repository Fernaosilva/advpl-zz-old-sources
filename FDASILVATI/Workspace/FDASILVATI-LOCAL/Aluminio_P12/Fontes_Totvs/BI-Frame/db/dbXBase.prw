// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : DB
// Fonte  : dbXBase - Definição da classe de conexão a banco de dados xBase
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} TDBxBase
Definição da classe de conexão a banco de dados xBase

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class TDBxBase from TDBDummy
  data Handler   as property
  data RootPath  as property
  
	method TDBxBase() constructor
	method _endTDBxBase()
  method _new() constructor
  
  method open()
  method close()

  method isOpen()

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
  
  method fullTableName()
  method getRDDName()

  method clearIndex()
  method reIndex()
  method getContype()
  method getserver()
  method getPort()
  method getDB()
  method getAlias()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} TDBxBase
Inicializa uma nova instância.

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@return    Instância do objeto
@sample
/*/
//-------------------------------------------------------------------------------------
method TDBxBase(acRootPath) class TDBxBase

  paramtype 0 var acRootPath as character 
  
  ::TDBDummy()
  aAdd(::FClassesName, "TDBXBASE")

  ::FRootPath  := trim(acRootPath)
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endTDBxBase
Finaliza o objeto.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method _endTDBxBase() class TDBxBase

  ::FRootPath := nil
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
method open() class TDBxBase
	
	if !::isOpen()
	  ::FHandler := len(directory(::getRootPath() + "\*.*", "D"))
	  if ::FHandler < 2
	    ::FMsg := "Falha na abertura do banco de dados. " + ::getRootPath()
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
method close() class TDBxBase
                      
  //TODO: dbSelectArea
  if ::isOpen()
    ::FHandler := nil
  endif 	
        
return .t.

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
method isOpen() class TDBxBase
    
return !isNull(::FHandler)
      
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
method createTable(acTableName, aoFieldsDef) class TDBxBase
  local oFieldDef, nInd, nLen
  local aFields := {}
  
  paramtype 0 var acTableName as character
  paramtype 1 var aoFieldsDef as object
              
  ::testOpen()
  
  nLen := aoFieldsDef:childCount()
  for nInd := 1 to nLen
    oFieldDef := aoFieldsDef:childByPos(nInd)
    aAdd(aFields, { oFieldDef:getName(), oFieldDef:getType(), oFieldDef:getLen(), oFieldDef:getNDec() })
  next

	dbCreate(::fullTableName(acTableName), aFields, ::getRddName())
      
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
method openTable(acTableName, acAlias, alExclusive, alReadOnly) class TDBxBase
  local cTablename := ::fullTableName(acTableName)

  paramtype 0 var acTableName as character
  paramtype 1 var acAlias as character optional default acTablename
  paramtype 2 var alExclusive as logical optional default .f. 
  paramtype 3 var alReadOnly as logical optional default .f. 

  ::testOpen()
                 
  if ::canOpen(cTablename)
    dbUseArea( .t., ::getRddName(), cTablename, acAlias, !alExclusive, alReadOnly)
  else
    RAISE NOT FOUND FILE (cTablename)
  end
  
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
method closeTable(acAlias) class TDBxBase

  paramtype 0 var acAlias as character

  ::testOpen()
               
  dbSelectArea(acAlias)
  dbCloseArea()
  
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
method isOpenTable(acAlias) class TDBxBase

  ::testOpen()
                                     
return !empty(acAlias) .and. (select(acAlias) != 0)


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
method refreshTable(acAlias) class TDBxBase

  paramtype 0 var acAlias as character 

  ::testOpen()

  dbSelectArea(acAlias)  
	dbgoto(recno())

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
method deleteTable(acTablename) class TDBxBase
  local cTablename := ::fullTableName(acTableName)

  ::testOpen()

  ferase(cTablename)

return !::canOpen(cTablename)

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
method canOpen(acTablename) class TDBxBase
  local cTablename := ::fullTableName(acTableName)

  ::testOpen()

return file(cTablename)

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
method canOpenIndex(acTablename, acIndexname) class TDBxBase
  local cIndexname := ::fullTableName(acIndexname)

  ::testOpen()
  //TODO: trocar extensão do arquivo de indice
return ::canOpen(acTablename) .and. file(cIndexname)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} testOpen
Verifica se o DB esta aberto e coloca-o como corrente.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009  
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method testOpen() class TDBxBase
  local lOk := ::isOpen()
  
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
/*/{Protheus.doc} netErr
Retorna código de erro.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009  
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method netErr() class TDBxBase

  ::testOpen()

return netErr()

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
method dropIndexes(acTablename) class TDBxBase

_Super:dropIndexes()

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
method clearIndex(acAlias) class TDBxBase
	     
  paramtype 0 var acTablename as character
  
  ::testOpen()

  dbSelectArea(acAlias)  
  dbClearIndex()

return

/*
--------------------------------------------------------------------------------------
Abre os arquivos de indices
Args: 
Rets: lRet -> lógico, indica se o processo foi bem suscedido
--------------------------------------------------------------------------------------
*/                         
method openIndex(acAlias, acIndexName) class TDBxBase
  
  paramtype 0 var acAlias as character
  paramtype 1 var acIndexName as character
  
  ::testOpen()
  
  dbSelectArea(acAlias)
  dbSetIndex(acIndexName)

return .t.

/*
--------------------------------------------------------------------------------------
Verifica se o arquivo esta aberto como exclusivo
Args: 
Rets: lRet -> lógico, indica se o processo foi bem suscedido
--------------------------------------------------------------------------------------
*/                         
method isExclusive(acAlias) class TDBxBase

  paramtype 0 var acAlias as character
  
  ::testOpen()
  dbSelectArea(acAlias)
 
return dbInfo(DBI_SHARED) //TODO: verificar como faze pois o TC não suporta

/*
--------------------------------------------------------------------------------------
Vai para o 1o registro da tabela
Args: 
Rets: lRet -> lógico, indica se o processo foi bem suscedido
--------------------------------------------------------------------------------------
*/                         
method goTop(acAlias) class TDBxBase

  paramtype 0 var acAlias as character
  
  ::testOpen()

  (acAlias)->(dbGoTop())
  
return 

/*
--------------------------------------------------------------------------------------
Vai para o ultimo registro da tabela
Args: 
Rets: lRet -> lógico, indica se o processo foi bem suscedido
--------------------------------------------------------------------------------------
*/                         
method goBottom(acAlias) class TDBxBase

  paramtype 0 var acAlias as character
  
  ::testOpen()
 
return ((acAlias)->(dbGoBottom()))

/*
--------------------------------------------------------------------------------------
Move 'n' registros
Args: 
Rets: lRet -> lógico, indica se o processo foi bem suscedido
--------------------------------------------------------------------------------------
*/                         
method goSkip(acAlias, anSkips) class TDBxBase

  paramtype 0 var acAlias as character
  paramtype 1 var anSkips as numeric
  
  ::testOpen()
 
return ((acAlias)->(dbSkip(anSkips)))

/*
--------------------------------------------------------------------------------------
Efetua a reindexação
Args: 
Rets: lRet -> lógico, indica se o processo foi bem suscedido
--------------------------------------------------------------------------------------
*/                         
method reindex(acAlias) class TDBxBase
  
  paramtype 0 var acAlias as character
  
  ::testOpen()

  dbSelectArea(acAlias)  
  dbReindex()

return


/*
--------------------------------------------------------------------------------------
Retorna o numero do indice corrente
Ret: nRet -> numerico, indice corrente
--------------------------------------------------------------------------------------
*/                                 
method createIndex(acAlias, acIndexName, acKeyExpr, abKeyExpr, alUnique) class TDBxBase

  ::testOpen()

  dbSelectArea(acAlias)
  dbCreateIndex(acIndexName, acKeyExpr, abKeyExpr, alUnique)

return

/*
--------------------------------------------------------------------------------------
Retorna se esta ou não no inicio do arquivo
Args: 
Rets: nRet -> boolean, indica se esta ou não no inicio
--------------------------------------------------------------------------------------
*/                         
method bof(acAlias) class TDBxBase

  ::testOpen()
	
return ((acAlias)->(bof()))

/*
--------------------------------------------------------------------------------------
Retorna se esta ou não no final do arquivo
Args: 
Rets: nRet -> boolean, indica se esta ou não no final
--------------------------------------------------------------------------------------
*/                         
method eof(acAlias) class TDBxBase

  ::testOpen()
	
return ((acAlias)->(eof()))

/*
--------------------------------------------------------------------------------------
Retorna a quantidade de registros
Args: 
Rets: nRet -> numerico, numero de registros da tabela
--------------------------------------------------------------------------------------
*/                         
method recCount(acAlias) class TDBxBase

  ::testOpen()
	
return ((acAlias)->(recCount()))

/*
--------------------------------------------------------------------------------------
Retorna numero do registro corrente
Args: 
Rets: nRet -> numerico, numero de registros da tabela
--------------------------------------------------------------------------------------
*/                         
method recNo(acAlias) class TDBxBase

  ::testOpen()
	
return ((acAlias)->(recNo()))

method getHandler()  class TDBxBase 

return ::FHandler

method getConType()  class TDBxBase 

return ::FConType

method getServer()   class TDBxBase 

return ::FServer

method getPort()     class TDBxBase 

return ::FPort
 
method getDB()       class TDBxBase 

return ::FDB
  
method getAlias()    class TDBxBase 

return ::FAlias

method getRDDName() class TDBxBase 

return "DBFCDX" //TODO: pegar RDD default

/*
--------------------------------------------------------------------------------------
Retorna a estrutura fisica de uma tabela
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method getStruct(acAlias, aaStruc) class TDBxBase

  ::testOpen()
  
	aEval((acAlias)->(dbStruct()), { |x| aAdd(aaStruc, { x[1], x[2], x[3], x[4] })})

return len(aaStruc) > 0
                
/*
--------------------------------------------------------------------------------------
Altera a estrutura fisica de uma tabela
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method updStruct(acTablename, aaOldStruc, aaNewStruc) class TDBxBase

_Super:updStruct(acTablename, aaOldStruc, aaNewStruc)

return lRet

/*
--------------------------------------------------------------------------------------
Altera a estrutura fisica de uma tabela
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method seek(acAlias, anIndexNumber, aaKeyValue, aoIndex, alSoftseek) class TDBxBase
	local cKey, nLen, lOk := .f., xAux
	local aKeyValue := {}

	default alSoftseek := .t. //set(_SET_SOFTSEEK)

  ::testOpen()
	
	dbSelectArea(acAlias)  
	dbSetOrder(anIndexNumber)
	if valType(aaKeyValue) != "U"
    aKeyValue := aClone(aaKeyValue)
		aSize(aKeyValue, 16)
		cKey := eval(aoIndex:getKeyBlock(), aKeyValue[1], aKeyValue[2], aKeyValue[3], ;
                aKeyValue[4], aKeyValue[5], aKeyValue[6], aKeyValue[7], aKeyValue[8], ;
                aKeyValue[9], aKeyValue[10], aKeyValue[11], aKeyValue[12], aKeyValue[13], ;
                aKeyValue[14], aKeyValue[15], aKeyValue[16])
		xAux := &(indexkey())
		if valType(xAux) == "C"
			if alSoftSeek
				cKey := trim(cKey)
			else                
				nLen := len(xAux)
				cKey := padr(cKey, nLen, " ")
			endif
		endif
		dbSeek(cKey, alSoftseek)
	endif		

return ::found(acAlias)

method found(acAlias) class TDBxBase

  ::testOpen()

return (acAlias)->(found())

/*
--------------------------------------------------------------------------------------
Recurera o valor de um campos especifico.
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method fieldGet(acAlias, anField) class TDBxBase

  ::testOpen()

return (acAlias)->(fieldGet(anField))
    
/*
--------------------------------------------------------------------------------------
Modifica o valor de um campos especifico.
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method fieldPut(acAlias, anField, axValue) class TDBxBase

  ::testOpen()

return (acAlias)->(fieldPut(anField, axValue))

/*
--------------------------------------------------------------------------------------
Recupera a posição fisica de um campo
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method fieldPos(acAlias, acField) class TDBxBase

  ::testOpen()

return (acAlias)->(fieldPos(acField))

/*
--------------------------------------------------------------------------------------
Adiciona um registro em branco
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method dbAppend(acAlias, alLock) class TDBxBase

  ::testOpen()

  (acAlias)->(dbAppend(alLock))
  
return !::neterr() 

/*
--------------------------------------------------------------------------------------
Elimina o registro corrente
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method dbDelete(acAlias) class TDBxBase

  ::testOpen()

  (acAlias)->(dbDelete())
  
return !::neterr() 

/*
--------------------------------------------------------------------------------------
Trava registro para edição
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method dbrlock(acAlias) class TDBxBase

  ::testOpen()
  
  (acAlias)->(dbrlock())
  
return !::neterr() 

/*
--------------------------------------------------------------------------------------
Libera registro travado 
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method dbrUnlock(acAlias) class TDBxBase

  ::testOpen()

  (acAlias)->(dbrUnlock())
  
return !::neterr() 

/*
--------------------------------------------------------------------------------------
Retorna o alias corrente
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method select() class TDBxBase

  ::testOpen()

return select()

/*
--------------------------------------------------------------------------------------
Retorna a expressão do indice corrente ou do solicitado
Arg: anOrder -> numérico, numero do indice desejado ou nil para corrente
Ret: cRet -> string, expressão do indice
--------------------------------------------------------------------------------------
*/                                 
method indexkey(acAlias, anOrder) class TDBxBase

  ::testOpen()

return (acAlias)->(indexKey(anOrder))

/*
--------------------------------------------------------------------------------------
Retorna o numero do indice corrente
Ret: nRet -> numerico, indice corrente
--------------------------------------------------------------------------------------
*/                                 
method indexOrd(acAlias) class TDBxBase

  ::testOpen()

return (acAlias)->(indexOrd())

/*
--------------------------------------------------------------------------------------
Obtemo o maior valor de um campo
Ret: xRet -> 
--------------------------------------------------------------------------------------
*/                                 
method doMaxValue(acTablename, acFieldName, acWhere) class TDBxBase
  RAISE NOT SUPPORTED METHOD
return xRet

/*
--------------------------------------------------------------------------------------
Efetua uma contagem na base de dados
Ret: xRet -> 
--------------------------------------------------------------------------------------
*/                                 
method doCountValue(acTablename, acFieldName, acWhere) class TDBxBase
  RAISE NOT SUPPORTED METHOD
return xRet

/*
--------------------------------------------------------------------------------------
Aplica filtro
Ret: xRet -> 
--------------------------------------------------------------------------------------
*/                                 
method dbSetFilter(acAlias, acbExp) class TDBxBase
  local bExp := iif(valType(acbExp) == "C", &("{||" + acbExp + "}"), acbExp)
  local cExp := iif(valType(acbExp) == "C", acbExp, "<codeBlock>")
  
  ::testOpen()
  
  (acAlias)->(dbSetFilter(bExp, cExp))
  (acAlias)->(dbGoTop())
  
return

/*
--------------------------------------------------------------------------------------
Limpa filtro
Ret: xRet -> 
--------------------------------------------------------------------------------------
*/                                 
method dbClearFilter(acAlias) class TDBxBase
  
  ::testOpen()

  (acAlias)->(dbClearFilter())

return

/*
--------------------------------------------------------------------------------------
Recupera o catalogo do SGDB
Ret: xRet -> 
--------------------------------------------------------------------------------------
*/                                 
method getCatalog(aaTableList, acMask, alTables, alViews) class TDBxBase
  local bExp
  
	paramtype 0 var aaTableList as array
	paramtype 1 var acMask as character optional default ""
	paramtype 2 var alTables as logical optional default .t.
	paramtype 3 var alViews as logical optional default .t.
	
	::testOpen()
	       
	if empty(acMask)
	  bExp := {|a,b| .t. }
	else 
	  if left(acMask, 1) == "*" .and. right(acMask, 1) == "*"
	    bExp := {|a,b| a $ b }
	  elseif left(acMask, 1) == "*"
	    bExp := {|a,b| a == right(b, len(a)) }
	  elseif right(acMask, 1) == "*"
	    bExp := {|a,b| a == left(b, len(a)) }
	  else  
	    bExp := {|a,b| a == b }
    endif
  endif
  acMask := strtran(acMask, "*", "")
//usar directory
  RAISE NOT SUPPORTED METHOD

return
      
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} fullTableName
Retorna o nome completo da tabela

@author		0548 - Alan Cândido
@version	   P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
method fullTableName( acTableName ) class TDBxBase
   local cRet := ::getRootPath()
   
   if !empty(cRet)
      if !(cRet == left(acTableName, len(cRet)))
        cRet += "\" + acTableName
      else
        cRet := acTableName
      endif  
   else
      cRet := acTableName
   endif
   
   if !(upper(right(cRet,4)) == ".DBF") //TODO: Extensão default conforme RDD
     cRet += ".dbf"
   endif
   
return cRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getRootPath
Retorna a propriedae "RootPath"

@author		0548 - Alan Cândido
@version	   P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
method getRootPath() class TDBxBase

return ::FRootPath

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
method _new() class TDBxBase

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _TDBxBase()

  if .f.
    _TDBxBase()
  endif  

return