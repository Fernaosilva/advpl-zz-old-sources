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
/*/{Protheus.doc} TDBTopConn
Definição da classe de conexão a banco de dados via TopConnect.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class TDBTopConn from TDBDummy
  data Handler  as property
  data ConType  as property
  data Server   as property
  data Port     as property
  data DB       as property
  data Alias    as property
  
	method TDBTopConn() constructor
	method _endTDBTopConn()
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
  method getInfo()
  method getRDDName()
  method serialize()

  method clearIndex()
  method reindex()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} TDBTopConn
Inicializa uma nova instância.

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@return    Instância do objeto
@sample
/*/
//-------------------------------------------------------------------------------------
method TDBTopConn(acConType, acServer, anPort, acDB, acAlias) class TDBTopConn

  paramtype 0 var acConType as character 
  paramtype 1 var acServer  as character 
  paramtype 2 var anPort    as numeric   
  paramtype 3 var acDB      as character 
  paramtype 4 var acAlias   as character 
  
  ::TDBDummy()
  aAdd(::FClassesName, "TDBTOPCONN")

  ::FConType  := trim(acConType)
  ::FServer   := trim(acServer)
  ::FPort     := iif(anPort==-1, nil, anPort)
  ::FDB       := trim(acDB)
  ::FAlias    := trim(acAlias)
  ::FAutoOpen := .T.
  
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
method _endTDBTopConn() class TDBTopConn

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
method open() class TDBTopConn
	local nErro
	
	if !::isOpen(.f.)
		tcConType(::getContype())

		if ::getContype() == "APPC"                                   
			if empty(::getPort())
				if "AS" $ ::getAlias() .and. "400" $ ::getAlias()
					::FHandler := tcLink(::getServer(), ::getDB())
				else
					::FHandler := tcLink(::getDB(), ::getServer())
				endif
			else                         
				if ::getDB() == DB_DB2400
					::FHandler := tcLink(::getServer(), ::getDB(), ::getPort())
				else
					::FHandler := tcLink(::getDB(), ::getServer(), ::getPort())
				endif
			endif
		else
     if "AS" $ ::getAlias() .and. "400" $ ::getAlias()
				if empty(::getPort())
					::FHandler := tcLink(::getServer(), ::getDB())
				else
					::FHandler := tcLink(::getServer(), ::getDB(), ::getPort())
				endif
			else
				if empty(::getPort())
					::FHandler := tcLink(::getDB() + "/" + ::getAlias(), ::getServer())
				else
					::FHandler := tcLink(::getDB() + "/" + ::getAlias(), ::getServer(), ::getPort())
				endif
			endif
		endIf
		if ::FHandler < 0
			tcQuit()         
			nErro := ::FHandler
			::FHandler := nil
      		
      		cAux := iif(valType(::getServer()) == "C", ::getServer(), "") + iif(nBIVal(::getPort()) > 0, ":" + biStr(::getPort()), "") + "/"
      		cAux += iif(valType(::getDB()) == "C", ::getDB(), "") + "/" + iif(valType(::getAlias()) == "C", ::getAlias(), "")
			dwLog(::FHandler, cAux, "Falha na conexão TopConnect. Código de erro: " + str(nErro))
			return .f.
		endIf

		if tcSrvType() == "AS/400"
			tcSetBuff("*ON")    // habilita buffer para versao AS/400
		endIf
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
method close() class TDBTopConn
  local nHandler
                     
  if ::isOpen()
    nHandler := ::getHandler()
   	tcUnlink(nHandler)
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
method isOpen(alAutoOpen) class TDBTopConn
  local lRet := .f.

  default alAutoOpen := .t.
    
  if !isNull(::FHandler)
    tcSetConn(::FHandler)
    if tcIsConnected()
      lRet := .t.
    elseif alAutoOpen
      ::FHandler := nil
      ::open()
      lRet := tcIsConnected()
    endif  
  endif
    
return lRet
      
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
method beginTransaction() class TDBTopConn

  ::testOpen()
    
  if ::FTransaction == 0
    dbCommitAll()
    tcCommit(1)
	endif
	  
	::FTransaction++

return ::FTransaction > 0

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
method commit() class TDBTopConn

  ::testOpen()

	::FTransaction--

  if ::FTransaction == 0
		tcCommit(2,procname(1))
		tcCommit(3)
  elseif ::FTransaction < 0
    RAISE ERROR "ROLLBACK_COMMIT" MESSAGE "'Rollback' executado em aninhamento de transação"
	endif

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
method rollback() class TDBTopConn

  ::testOpen()

  if ::FTransaction > 0
		tcCommit(4)
		tcCommit(3)
		::FTransaction := 0
	endif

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
method createTable(acTableName, aoFieldsDef) class TDBTopConn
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

	dbCreate(upper(acTablename), aFields, ::getRddName())
      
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
method openTable(acTableName, acAlias, alExclusive, alReadOnly) class TDBTopConn

  paramtype 0 var acTableName as character
  paramtype 1 var acAlias as character optional default acTablename
  paramtype 2 var alExclusive as logical optional default .f. 
  paramtype 3 var alReadOnly as logical optional default .f. 

  ::testOpen()
               
  if ::canOpen(acTablename)
    dbUseArea( .t., Self:getRddName(), upper(acTablename), acAlias, !alExclusive, alReadOnly)
  else
    RAISE NOT FOUND FILE (acTablename)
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
method closeTable(acAlias) class TDBTopConn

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
method isOpenTable(acAlias) class TDBTopConn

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
method refreshTable(acAlias) class TDBTopConn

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
method deleteTable(acTablename) class TDBTopConn

  ::testOpen()

  tcDelFile(acTablename)

return !::canOpen(acTablename)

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
method canOpen(acTablename) class TDBTopConn

  ::testOpen()

return tcCanOpen(upper(acTablename))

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
method canOpenIndex(acTablename, acIndexname) class TDBTopConn

  ::testOpen()

return tcCanOpen(upper(acTablename), upper(acIndexname))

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
method testOpen() class TDBTopConn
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
method netErr() class TDBTopConn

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
method dropIndexes(acTablename) class TDBTopConn

  paramtype 0 var acTablename as character
  
  ::testOpen()
  
	tcInternal(69, acTablename)
	tcRefresh(acTablename)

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
method clearIndex(acAlias) class TDBTopConn
	     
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
method openIndex(acAlias, acIndexName) class TDBTopConn
  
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
method isExclusive(acAlias) class TDBTopConn

  paramtype 0 var acAlias as character
  
  ::testOpen()
  dbSelectArea(acAlias)
 
return .F. //!(dbInfo(DBI_SHARED)) //TODO: verificar como faze pois o TC não suporta

/*
--------------------------------------------------------------------------------------
Vai para o 1o registro da tabela
Args: 
Rets: lRet -> lógico, indica se o processo foi bem suscedido
--------------------------------------------------------------------------------------
*/                         
method goTop(acAlias) class TDBTopConn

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
method goBottom(acAlias) class TDBTopConn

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
method goSkip(acAlias, anSkips) class TDBTopConn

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
method reindex(acAlias) class TDBTopConn
  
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
method indexOrd(acAlias) class TDBTopConn

  ::testOpen()

return ((acAlias)->(indexOrd()))


/*
--------------------------------------------------------------------------------------
Retorna o numero do indice corrente
Ret: nRet -> numerico, indice corrente
--------------------------------------------------------------------------------------
*/                                 
method createIndex(acAlias, acIndexName, acKeyExpr, abKeyExpr, alUnique) class TDBTopConn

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
method bof(acAlias) class TDBTopConn

  ::testOpen()
	
return ((acAlias)->(bof()))

/*
--------------------------------------------------------------------------------------
Retorna se esta ou não no final do arquivo
Args: 
Rets: nRet -> boolean, indica se esta ou não no final
--------------------------------------------------------------------------------------
*/                         
method eof(acAlias) class TDBTopConn

  ::testOpen()
	
return ((acAlias)->(eof()))

/*
--------------------------------------------------------------------------------------
Retorna a quantidade de registros
Args: 
Rets: nRet -> numerico, numero de registros da tabela
--------------------------------------------------------------------------------------
*/                         
method recCount(acAlias) class TDBTopConn

  ::testOpen()
	
return ((acAlias)->(recCount()))

/*
--------------------------------------------------------------------------------------
Retorna numero do registro corrente
Args: 
Rets: nRet -> numerico, numero de registros da tabela
--------------------------------------------------------------------------------------
*/                         
method recNo(acAlias) class TDBTopConn

  ::testOpen()
	
return ((acAlias)->(recNo()))

method getHandler()  class TDBTopConn 

return ::FHandler

method getConType()  class TDBTopConn 

return ::FConType

method getServer()   class TDBTopConn 

return ::FServer

method getPort()     class TDBTopConn 

return ::FPort
 
method getDB()       class TDBTopConn 

return ::FDB
  
method getAlias()    class TDBTopConn 

return ::FAlias


/*
--------------------------------------------------------------------------------------
Retorna a estrutura fisica de uma tabela
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method getStruct(acAlias, aaStruc) class TDBTopConn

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
method updStruct(acTablename, aaOldStruc, aaNewStruc) class TDBTopConn
  local nTopErr := 0, lRet
                             
  ::testOpen()
  
  lRet := tcAlter(acTablename, aaOldStruc, aaNewStruc, @nTopErr)

return lRet

/*
--------------------------------------------------------------------------------------
Altera a estrutura fisica de uma tabela
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method seek(acAlias, anIndexNumber, aaKeyValue, aoIndex, alSoftseek) class TDBTopConn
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

method found(acAlias) class TDBTopConn

  ::testOpen()

return (acAlias)->(found())

/*
--------------------------------------------------------------------------------------
Recurera o valor de um campos especifico.
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method fieldGet(acAlias, anField) class TDBTopConn

  ::testOpen()

return (acAlias)->(fieldGet(anField))
    
/*
--------------------------------------------------------------------------------------
Modifica o valor de um campos especifico.
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method fieldPut(acAlias, anField, axValue) class TDBTopConn

  ::testOpen()

return (acAlias)->(fieldPut(anField, axValue))

/*
--------------------------------------------------------------------------------------
Recupera a posição fisica de um campo
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method fieldPos(acAlias, acField) class TDBTopConn

  ::testOpen()

return (acAlias)->(fieldPos(acField))

/*
--------------------------------------------------------------------------------------
Adiciona um registro em branco
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method dbAppend(acAlias, alLock) class TDBTopConn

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
method dbDelete(acAlias) class TDBTopConn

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
method dbrlock(acAlias) class TDBTopConn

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
method dbrUnlock(acAlias) class TDBTopConn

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
method select() class TDBTopConn

  ::testOpen()

return select()

/*
--------------------------------------------------------------------------------------
Retorna a expressão do indice corrente ou do solicitado
Arg: anOrder -> numérico, numero do indice desejado ou nil para corrente
Ret: cRet -> string, expressão do indice
--------------------------------------------------------------------------------------
*/                                 
method indexkey(acAlias, anOrder) class TDBTopConn

  ::testOpen()

return (acAlias)->(indexKey(anOrder))


/*
--------------------------------------------------------------------------------------
Obtemo o maior valor de um campo
Ret: xRet -> 
--------------------------------------------------------------------------------------
*/                                 
method doMaxValue(acTablename, acFieldName, acWhere) class TDBTopConn
  local cSQL, xRet
  
  ::testOpen()
  
  cSql := "select max(" + acFieldName + ") maxVal from " + acTablename
  if !empty(acWhere)
    cSql := cSQL + " where " + acWhere
  endif
    
  dbUseArea( .t., Self:getRddName(), tcGenQry(,,cSql), "__MAX", .f., .t.)
  xRet := fieldGet(1)
  dbCloseArea()

return xRet

/*
--------------------------------------------------------------------------------------
Efetua uma contagem na base de dados
Ret: xRet -> 
--------------------------------------------------------------------------------------
*/                                 
method doCountValue(acTablename, acFieldName, acWhere) class TDBTopConn
  local cSQL, xRet
  
  ::testOpen()
  
  cSql := "select count(" + acFieldName + ") countVal from " + acTablename
  if !empty(acWhere)
    cSql := cSQL + " where " + acWhere
  endif

  dbUseArea( .t., Self:getRddName(), tcGenQry(,,cSql), "__CNT", .f., .t.)
  xRet := fieldGet(1)
  dbCloseArea()

return xRet


/*
--------------------------------------------------------------------------------------
Aplica filtro
Ret: xRet -> 
--------------------------------------------------------------------------------------
*/                                 
method dbSetFilter(acAlias, acbExp) class TDBTopConn
  local bExp := iif(valType(acbExp) == "C", &("{||" + acbExp + "}"), acbExp)
  local cExp := iif(valType(acbExp) == "C", acbExp, getcbSource(bExp))
  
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
method dbClearFilter(acAlias) class TDBTopConn
  
  ::testOpen()

  (acAlias)->(dbClearFilter())

return

/*
--------------------------------------------------------------------------------------
Recupera o catalogo do SGDB
Ret: xRet -> 
--------------------------------------------------------------------------------------
*/
//TODO: retorno de catalogo em formato XML
method getCatalog(aaTableList, acMask) class TDBTopConn
  local bExp
  
	paramtype 0 var aaTableList as array
	paramtype 1 var acMask as character optional default ""

  bExp := biCatMask(acMask, { "TABLE", "VIEW", "SP" } )
	
	::testOpen()
	       
	dbUseArea(.t., "TOPCONN", "TOP_FILES", "_CATALOG")
	while !eof()
		if left(_CATALOG->FNAMF1, 4) == "TOP_" .or. trim(_CATALOG->FNAMF1) == "dtproperties"
		elseif eval(bExp, "TABLE", alltrim(_CATALOG->FNAMF1))
			if tcCanOpen("TOP_FIELD")
				nCount := ::doCountValue("TOP_FIELD", "*", "FIELD_TABLE LIKE '%"+trim(_CATALOG->FNAMF1)+"%'")
			else
				nCount := 0
			endif
			aAdd(aaTableList, { "TABLE" , trim(_CATALOG->FNAMF1), trim(_CATALOG->FNAMF1), nCount > 0, 0})
		endif
		dbSelectArea("_CATALOG")
		dbSkip()
	enddo
	dbCloseArea()

/*

  //TODO: carga de views	e SP
	// Obtem as views (VIEWS)

		if SGDB() $ DB_MSSQL_ALL
		oQuery := TQuery():New(DWMakeName("TRA"))
		oQuery:FieldList("TABLE_NAME")
		oQuery:FromList("INFORMATION_SCHEMA.VIEWS")
		oQuery:WhereClause("TABLE_NAME not in ('syssegments','sysconstraints')")
		if !empty(cAlvo)
		oQuery:WhereClause(oQuery:WhereClause() + " and TABLE_NAME LIKE '%"+cAlvo+"%'")
		endif
		oQuery:WithDeleted(.t.)
		oQuery:Open()
		while !oQuery:Eof()
		aAdd(aRet,{DBO_VIEW, oQuery:value('TABLE_NAME'), oQuery:value('TABLE_NAME'), .F.})
		oQuery:_next()
		enddo
		oQuery:Close()
		endIf
*/

return len(aaTableList)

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
method _new() class TDBTopConn

return

method serialize(aaObjList) class TDBTopConn

  ::close()
  
return _Super:serialize(aaObjList)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getInfo
Retorna informações sobre a conexão.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method getInfo() class TDBTopConn
  local cPort := iif(::getPort() <> 0, ":" + bifwStr(::getPort()), "")
    
return _Super:getInfo() + ::getServer() + cPort + "//" + ::getDB() + "/" + ::getAlias()

/*
--------------------------------------------------------------------------------------
Retorna o nome da RDD
Args: 
Rets: nRet -> numerico, numero de registros da tabela
--------------------------------------------------------------------------------------
*/                         
method getRDDName() class TDBTopConn

return "TOPCONN"

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _TDBTopConn()

  if .f.
    _TDBTopConn()
  endif  

return