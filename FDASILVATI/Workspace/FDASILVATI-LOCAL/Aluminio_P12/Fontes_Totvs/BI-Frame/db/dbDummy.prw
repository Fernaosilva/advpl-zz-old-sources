// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : DB
// Fonte  : dbDummy - Definição da classe de abstrada para conexões
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} TDBDummy
Definição da classe de abstrada para conexões
Esta classe é uma classe "dummy", que não faz nada (abstração).

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class TDBDummy  from bifwObject
  data AutoOpen as property
  data rddName  as property
  
	method TDBDummy() constructor
	method _endTDBDummy()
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
  method getInfo()
  method clearIndex()
  method reIndex()
  method getCatalog()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} TDBDummy
Inicializa uma nova instância.

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@return    Instância do objeto
@sample
/*/
//-------------------------------------------------------------------------------------
method TDBDummy() class TDBDummy

  ::BIFWObject()
  aAdd(::FClassesName, "TDBDUMMY")

  ::FAutoOpen := .t.
  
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
method _endTDBDummy() class TDBDummy

  ::_endbifwObject()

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
method open() class TDBDummy
	RAISE ABSTRACT METHOD
return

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
method close() class TDBDummy
	RAISE ABSTRACT METHOD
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
method isOpen() class TDBDummy
	RAISE ABSTRACT METHOD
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
method beginTransaction() class TDBDummy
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
method commit() class TDBDummy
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
method rollback() class TDBDummy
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
method createTable(acTableName, aoFieldsDef) class TDBDummy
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
method openTable(acTableName, acAlias, alExclusive, alReadOnly) class TDBDummy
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
method closeTable(acAlias) class TDBDummy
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
method isOpenTable(acAlias) class TDBDummy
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
method refreshTable(acAlias) class TDBDummy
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
method deleteTable(acTablename) class TDBDummy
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
method canOpen(acTablename) class TDBDummy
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
method canOpenIndex(acTablename, acIndexname) class TDBDummy
	RAISE ABSTRACT METHOD
return 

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
method testOpen() class TDBDummy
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
method netErr() class TDBDummy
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
method dropIndexes(acTablename) class TDBDummy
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
method clearIndex(acAlias) class TDBDummy
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Abre os arquivos de indices
Args: 
Rets: lRet -> lógico, indica se o processo foi bem suscedido
--------------------------------------------------------------------------------------
*/                         
method openIndex(acAlias, acIndexName) class TDBDummy
	RAISE ABSTRACT METHOD
return .t.

/*
--------------------------------------------------------------------------------------
Verifica se o arquivo esta aberto como exclusivo
Args: 
Rets: lRet -> lógico, indica se o processo foi bem suscedido
--------------------------------------------------------------------------------------
*/                         
method isExclusive(acAlias) class TDBDummy
	RAISE ABSTRACT METHOD
return .F. //!(dbInfo(DBI_SHARED)) //TODO: verificar como faze pois o TC não suporta

/*
--------------------------------------------------------------------------------------
Vai para o 1o registro da tabela
Args: 
Rets: lRet -> lógico, indica se o processo foi bem suscedido
--------------------------------------------------------------------------------------
*/                         
method goTop(acAlias) class TDBDummy
	RAISE ABSTRACT METHOD
return 

/*
--------------------------------------------------------------------------------------
Vai para o ultimo registro da tabela
Args: 
Rets: lRet -> lógico, indica se o processo foi bem suscedido
--------------------------------------------------------------------------------------
*/                         
method goBottom(acAlias) class TDBDummy
	RAISE ABSTRACT METHOD
return 

/*
--------------------------------------------------------------------------------------
Move 'n' registros
Args: 
Rets: lRet -> lógico, indica se o processo foi bem suscedido
--------------------------------------------------------------------------------------
*/                         
method goSkip(acAlias, anSkips) class TDBDummy
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Efetua a reindexação
Args: 
Rets: lRet -> lógico, indica se o processo foi bem suscedido
--------------------------------------------------------------------------------------
*/                         
method reindex(acAlias) class TDBDummy
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Retorna a expressão do indice corrente ou do solicitado
Arg: anOrder -> numérico, numero do indice desejado ou nil para corrente
Ret: cRet -> string, expressão do indice
--------------------------------------------------------------------------------------
*/                                 
method indexkey(acAlias, anOrder) class TDBDummy
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Retorna o numero do indice corrente
Ret: nRet -> numerico, indice corrente
--------------------------------------------------------------------------------------
*/                                 
method indexOrd(acAlias) class TDBDummy
	RAISE ABSTRACT METHOD
return


/*
--------------------------------------------------------------------------------------
Retorna o numero do indice corrente
Ret: nRet -> numerico, indice corrente
--------------------------------------------------------------------------------------
*/                                 
method createIndex(acAlias, acIndexName, acKeyExpr, abKeyExpr, alUnique) class TDBDummy
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Retorna se esta ou não no inicio do arquivo
Args: 
Rets: nRet -> boolean, indica se esta ou não no inicio
--------------------------------------------------------------------------------------
*/                         
method bof(acAlias) class TDBDummy
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Retorna se esta ou não no final do arquivo
Args: 
Rets: nRet -> boolean, indica se esta ou não no final
--------------------------------------------------------------------------------------
*/                         
method eof(acAlias) class TDBDummy
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Retorna a quantidade de registros
Args: 
Rets: nRet -> numerico, numero de registros da tabela
--------------------------------------------------------------------------------------
*/                         
method recCount(acAlias) class TDBDummy
	RAISE ABSTRACT METHOD
return 

/*
--------------------------------------------------------------------------------------
Retorna numero do registro corrente
Args: 
Rets: nRet -> numerico, numero de registros da tabela
--------------------------------------------------------------------------------------
*/                         
method recNo(acAlias) class TDBDummy
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Retorna o nome da RDD
Args: 
Rets: nRet -> numerico, numero de registros da tabela
--------------------------------------------------------------------------------------
*/                         
method getRDDName() class TDBDummy 
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Retorna a estrutura fisica de uma tabela
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method getStruct(acAlias, aaStruc) class TDBDummy
	RAISE ABSTRACT METHOD
return len(aaStruc) > 0
                
/*
--------------------------------------------------------------------------------------
Altera a estrutura fisica de uma tabela
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method updStruct(acTablename, aaOldStruc, aaNewStruc) class TDBDummy
	RAISE ABSTRACT METHOD
return lRet

/*
--------------------------------------------------------------------------------------
Altera a estrutura fisica de uma tabela
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method seek(acAlias, anIndexNumber, aaKeyValue, aoIndex, alSoftseek) class TDBDummy
	RAISE ABSTRACT METHOD
return ::found(acAlias)

method found(acAlias) class TDBDummy
	RAISE ABSTRACT METHOD
return (acAlias)->(found())

/*
--------------------------------------------------------------------------------------
Recurera o valor de um campos especifico.
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method fieldGet(acAlias, anField) class TDBDummy
	RAISE ABSTRACT METHOD
return
    
/*
--------------------------------------------------------------------------------------
Modifica o valor de um campos especifico.
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method fieldPut(acAlias, anField, axValue) class TDBDummy
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Recupera a posição fisica de um campo
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method fieldPos(acAlias, acField) class TDBDummy
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Adiciona um registro em branco
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method dbAppend(acAlias, alLock) class TDBDummy
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Elimina o registro corrente
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method dbDelete(acAlias) class TDBDummy
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Trava registro para edição
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method dbrlock(acAlias) class TDBDummy
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Libera registro travado 
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method dbrUnlock(acAlias) class TDBDummy
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Retorna o alias corrente
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                         
method select() class TDBDummy
	RAISE ABSTRACT METHOD
return select()


/*
--------------------------------------------------------------------------------------
Obtemo o maior valor de um campo
Ret: xRet -> 
--------------------------------------------------------------------------------------
*/                                 
method doMaxValue(acTablename, acFieldName, acWhere) class TDBDummy
	RAISE ABSTRACT METHOD
return 

/*
--------------------------------------------------------------------------------------
Efetua uma contagem na base de dados
Ret: xRet -> 
--------------------------------------------------------------------------------------
*/                                 
method doCountValue(acTablename, acFieldName, acWhere) class TDBDummy
	RAISE ABSTRACT METHOD
return


/*
--------------------------------------------------------------------------------------
Aplica filtro
Ret: xRet -> 
--------------------------------------------------------------------------------------
*/                                 
method dbSetFilter(acAlias, acbExp) class TDBDummy
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Limpa filtro
Ret: xRet -> 
--------------------------------------------------------------------------------------
*/                                 
method dbClearFilter(acAlias) class TDBDummy
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Recupera o catalogo do SGDB
Ret: xRet -> 
--------------------------------------------------------------------------------------
*/                                   
//TODO: retorno de catalogo em formato XML
method getCatalog(aaTableList, acMask) class TDBDummy
	RAISE ABSTRACT METHOD
return

/*
--------------------------------------------------------------------------------------
Propriedade AutoOpen
Ret: xRet -> 
--------------------------------------------------------------------------------------
*/                                 
method getAutoOpen() class TDBDummy

return ::FAutoOpen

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
method _new() class TDBDummy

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
method getInfo() class TDBDummy
  
return "[" + ::className() + "] " + ::getRDDName() + " -> " 

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _TDBDummy()

  if .f.
    _TDBDummy()
  endif  

return