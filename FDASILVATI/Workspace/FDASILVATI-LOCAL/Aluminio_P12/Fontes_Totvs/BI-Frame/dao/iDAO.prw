// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : DAO
// Fonte  : iDAO - Definição básica da classe de interface DAO
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"
#include "bifidao.ch"

// ******************************* ATENÇÃO *******************************
// NÃO UTILIZAR O MÉTODO GETVALUE() DOS ELEMENTOS de "FIELDSDEF"
// UTILIZAR FIELDPUT E FIELDGET DO DAO
// ***********************************************************************

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} IDAO
Definição da classe abtrata da interface "DAO"

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009

/*/
//-------------------------------------------------------------------------------------
class IDAO from BIFWObject
   data FStack
   data FFullname
   data FEventsOn
   data FAutoEdit

   data Name        as property
   data FieldsDef   as property
   data Indexes     as property

   data Database    as property
   data LastError   as property
   data Recno       as property                                     
   data Operation   as property
   data Msg         as property
   data Alias       as property
   data Tablename   as property
   data Struct      as property
   data Filter      as property
   data FilterBlock as property
   data IndexOn     as property
   data Descricao   as property
   data Events      as property
         
   method IDAO() constructor
   method _new() constructor
   method _endIDAO() 
   method serialize()

   method _next()
   method writeData()
   method Append()
   method AppSDF(acFilename)
   method bof()
   method canOpen()
   method chkStruct()
   method ClearFilter()
   method close()
   method completeList(aaValues)
   method CopyTo(acTargetFile, abFilter, alLocal)
   method CopyToSDF(acFilename)
   method createIndex(anIndex)
   method CreateTable(acTablename, alStruct)
   method delete()
   method dropIndexes()
   method DropTable()
   method eof()
   method Events(abValue)
   method Exists()
   method FieldGet(anPos)
   method FieldPos(acFieldName)
   method FieldPut(anPos, axValue)
   method Filter(acValue)
   method FireEvent()
   method first()
   method Found()
   method getField(acField)
   method getFieldsMap()
   method goFirst()
   method goLast()
   method goSkip()
   method indexKey(anOrder)
   method IndexOff()
   method IndexOn()
   method EventsOff()
   method EventsOn()
   method indexOrd()
   method isExclusive()
   method isOpen()
   method last()
   method Lock()
   method moveTo()
   method Msg(alCRLF)
   method Open(alExclusive, alReadOnly)
   method openIndex()
   method openIndexes()
   method Pack()
   method previous()
   method RecCount()
   method RecNo()
   method Record(anFormat, aaExcFields)
   method Record2(aaFields)
   method Refresh(alRecord)
   method refreshData()
   method reindex()
   method ResetFields()
   method save()
   method SavePos()
   method seek()
   method skip()
   method struct()
   method syncronize()
   method testOpen()
   method testOperation()
   method Unlock()
   method update()
   method updStruct()
   method ValByPos(anField)
   method Validate(abValue)
   method Zap()
   method getFullname()

   method addIndex()

   method capEvents()
   method addEvent(acMoment, acEvent, abAction)
   method RestPos()
   method doMaxValue(acFieldName)
   method isAutoEdit()
   method getDescription()
   method setDescription()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} IDAO
Inicializa uma nova instância.

@author      0548 - Alan Cândido
@version    P11 
@since       15/07/2009
@parameter 
   Objeto de conexão ao banco de dados, se não informado será criado um "dummy"
@return      Instância do objeto
@sample
/*/
//-------------------------------------------------------------------------------------
method IDAO(aoDatabase, acAlias) class IDAO

   paramtype 0 var aoDatabase as object optional default TDBDummy():tdbdummy()
   paramtype 1 var acAlias as character optional default ""

   ::BIFWObject()          
   aAdd(::FClassesName, "IDAO")

   ::FName := substr(::className(), 3)
 
   ::FEvents := {}
   ::FDatabase := aoDatabase
   ::FFieldsDef := BIFWFldsDef():BIFWFldsDef()
   ::FFieldsDef:setDAO(self)
   ::FIndexes := BIFWIdxsDef():BIFWIdxsDef()
   ::FRecno := 0
   ::FOperation := DAO_OPER_QUERY
   ::FStack := { NIL }      
   ::FTablename := substr(::className(), 3)
   ::FDescricao := ::FTablename
   ::FAlias := iif(empty(acAlias), ::FTablename, acAlias)
   ::FFilter := ""
   ::FIndexOn := .T.
   ::FEventsOn := .T.
   ::FMsg := ""
   ::FStruct := {}
   ::FIndexes:setDAO(self)
   ::FAutoEdit := .F.
   ::capEvents()
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endDAO
Finaliza o object

@author      0548 - Alan Cândido
@version    P11 
@since       15/07/2009
@parameter 
@return      
@sample
/*/
//-------------------------------------------------------------------------------------
method _endIDAO() class IDAO
  ::FEvents := NIL
  ::FStack := NIL
  ::FTablename := NIL
  ::FDescricao := NIL
  ::FAlias := NIL
  ::FFilter := NIL
  ::FIndexOn := NIL
  ::FEventsOn := NIL
  ::FMsg := NIL
  ::FStruct := NIL

  release object ::FFieldsDef
  release object ::FIndexes

  ::_endBIFWObject()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _next
Implementa a interface de navegação para o próximo registro do DAO.

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009   
@return      
@sample
/*/
//-------------------------------------------------------------------------------------
method _next() class IDAO

return ::skip(1)


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} delete
Implementa a interface de exclusão de registro do DAO.

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009
@return      
@sample
/*/
//-------------------------------------------------------------------------------------
method delete() class IDAO
   local lRet := .F.
   
   ::testOpen()

   if ::lock()
      lRet := ::getDatabase():dbDelete(::getAlias())
      ::unlock()
   endif
      
return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} recno
Retorna o numero do registro corrente

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009
@return      
@sample
/*/
//-------------------------------------------------------------------------------------
method recno() class IDAO

   ::testOpen()

return ::getDatabase():recno(::getAlias())

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} recCount
Retorna a quantidade de registros

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009
@return      
@sample
/*/
//-------------------------------------------------------------------------------------
method recCount() class IDAO

   ::testOpen()

return ::getDatabase():recCount(::getAlias())
         
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} first
Implementa a interface de navegação para o 1o registro do DAO.

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009   
@return      
@sample
/*/
//-------------------------------------------------------------------------------------
method first() class IDAO

return ::moveTo(DAO_FIRST)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} first
Retorna as definições dos campos.

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009   
@return      
@sample
/*/
//-------------------------------------------------------------------------------------
method getFieldsDef() class IDAO   

return ::FFieldsDef

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getField
Retorna a definição de um campo.

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009   
@return      
@sample
/*/
//-------------------------------------------------------------------------------------
method getField(acName) class IDAO   

return ::getFieldsDef():getField(acName)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} DAO
Ajusta/recupera o DAO associado ao modelo.

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009
@return      
@sample
/*/
//-------------------------------------------------------------------------------------
method getFieldsMap() class IDAO

return ::getFieldsDef()

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} isOpen
Indica se o DAO encontra-se aberto

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009   
@return      
@sample
/*/
//-------------------------------------------------------------------------------------
method IsOpen(alAutoOpen) class IDAO
  local lRet := ::getDatabase():isOpenTable(::getAlias())
  
  paramtype 0 var alAutoOpen as logical optional default .f.
  
  if !lRet
    if alAutoOpen
      lRet := ::open()
    endif  
  endif
                                                      
return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} goFirst
Posiciona no primeiro registro

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009
@return      
@sample
/*/
//-------------------------------------------------------------------------------------
method goFirst() class IDAO

   ::testOpen()

return ::getDatabase():goTop(::getAlias())

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} goLast
Posiciona no ultimo registro

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009
@return      
@sample
/*/
//-------------------------------------------------------------------------------------
method goLast() class IDAO

   ::testOpen()

return ::getDatabase():goBottom(::getAlias())

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} goSkip
Posiciona no ultimo registro

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009
@return      
@sample
/*/
//-------------------------------------------------------------------------------------
method goSkip(anSkips) class IDAO

   ::testOpen()

return ::getDatabase():goSkip(::getAlias(), anSkips)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} moveTo
Implementa a navegação de registro do DAO.

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009   
@parameter anDirection
   Indica qual o tipo de navegação que será executada. Os valores válidos são:
      DAO_SKIP   - movimentação de 'n' registros
      DAO_FIRST - vai para o 1o registro
      DAO_LAST   - vai para o último
@parameter anSkips
   Quantidade de registros que serão movimentados. Caso este seja negativo, a movimentação
   será para traz.
@return      
@sample
/*/
//-------------------------------------------------------------------------------------
method moveTo(anDirection, anSkips) class IDAO

   paramtype 0 var anDirection as numeric
   paramtype 1 var anSkips as numeric optional default 0
   
   ::testOpen()

   if !(::FOperation == DAO_OPER_QUERY)
      RAISE ERROR "INVALID_OPER" MESSAGE STR0003		//###"Operação de manutenção ativa"
   elseif (anDirection == DAO_FIRST)
      ::goFirst()
   elseif (anDirection == DAO_LAST)
      ::goLast()
   elseif (anDirection == DAO_SKIP)
      ::goSkip(anSkips)
   else
      RAISE ERROR "INVALID_ARG" MESSAGE STR0004		//###"Argumento inválido. Use DAO_FIRST(-1), DAO_SKIP(0) ou DAO_LAST(1)"
   endif
   
   ::refreshData()
return .T.

/*
--------------------------------------------------------------------------------------
Abra a tabela para uso
Args: alExclusive -> logico, indica se a abertura é exclusive
Rets: lRet -> lógico, indica se a abertura foi bem suscedida
--------------------------------------------------------------------------------------
*/                                     
method Open(alExclusive, alReadOnly) class IDAO
   local lRet			:= .T.
   local lIndex		:= .T.
   local lEventsOn	:= ::FEventsOn

   paramtype 0 var alExclusive as logical optional default .F.
   paramtype 1 var alReadOnly as logical optional default .F.
   
   ::FMsg := ""
   ::fireEvent("BEFORE", "OPEN")

   if !::isOpen()
      lRet := ::getDatabase():openTable(::getTablename(), ::getAlias(), alExclusive, alReadOnly)
   else
      ::getDatabase():refreshTable(::getAlias())
      lIndex := .F.
   endif

   if !lRet
      ::FMsg := STR0005			//###"Falha 'netErr()' ao tentar abrir o arquivo."
   elseif lIndex
   	//Tentativa de eliminar erro na atualização de índices
   	::eventsOff()
      lRet := ::openIndexes()
      
      if lEventsOn
	   	::eventsOn()
	   endif

      if !lRet
         ::FMsg := STR0006		//###"Falha na abertura de indices."
      endif   
   endif
               
   ::FStruct := {}
   ::fireEvent("AFTER", "OPEN")

return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} previous
Implementa a interface de navegação para o registro anterior do DAO.

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009   
@return      
@sample
/*/
//-------------------------------------------------------------------------------------
method previous() class IDAO

return ::skip(-1)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} refreshData
Atualiza os valores dos campos a partir do 'buffer'

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009   
@return      
@sample
/*/
//-------------------------------------------------------------------------------------
method refreshData() class IDAO
 
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} refresh
Atualiza os valores dos campos

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009   
@return      
@sample
/*/
//-------------------------------------------------------------------------------------
method refresh() class IDAO
 
return
         
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} save
Salva uma imagem da posição atual.

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009   
@return      
@sample
/*/
//-------------------------------------------------------------------------------------
method save() class IDAO
   RAISE ABSTRACT METHOD
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} seek
Implementa a interface de posicionamento de registro do DAO.

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009
@return      
@sample
/*/
//-------------------------------------------------------------------------------------
method seek(anIndex, aaValues, alSoftSeek) class IDAO

   ::testOpen()
   
return ::getDatabase():seek(::getAlias(), anIndex, aaValues, ::getIndexes():childByPos(anIndex), alSoftSeek)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} found
Indica se o último seek localizou um registro

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009
@return      
@sample
/*/
//-------------------------------------------------------------------------------------
method found() class IDAO

return ::getDatabase():found(::getAlias())

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} skip
Implementa a interface de navegação de registro do DAO.

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009   
@parameter anDirection
   Indica qual o tipo de navegação que será executada. Os valores válidos são:
      DAO_SKIP   - movimentação de 'n' registros
      DAO_FIRST - vai para o 1o registro
      DAO_LAST   - vai para o último
@parameter anSkips
   Quantidade de registros que serão movimentados. Caso este seja negativo, a movimentação
   será para traz.
@return      
@sample
/*/
//-------------------------------------------------------------------------------------
method skip(anSkips) class IDAO

   paramtype 0 var anSkips as numeric optional default 1

return ::moveTo(DAO_SKIP, anSkips)
         
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} testOpen
Verifica se DAO esta aberto, senão estiver gera um erro.

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009   
@return      
@sample
/*/
//-------------------------------------------------------------------------------------
method testOpen() class IDAO

   if !::isOpen(.t.)
      RAISE ERROR "NOTOPEN" MESSAGE STR0007 		//###"Objeto DAO não aberto"
   endif
      
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} testOperation
Verifica se DAO esta em operações de edição

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009   
@return      
@sample
/*/
//-------------------------------------------------------------------------------------
method testOperation() class IDAO

   if !(::FOperation $ DAO_OPER_TEST_UPD)
      RAISE ERROR "INVALID_OPER" MESSAGE STR0008			//###"Operação de manutenção NÃO ativa"
   endif
      
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} update
Implementa a interface de atualização do registro do DAO.

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009
@return      
@sample
/*/
//-------------------------------------------------------------------------------------
method update(aaValues) class IDAO
   local lRet := .F.
   
   paramtype 0 var aaValues as array, object
 
   if valType(aaValues) == "O"
      aAux := {}            
      
      aEval(aaValues:getChildren(), { |x| iif(::fieldPos(upper(x:getName()))<>0, aAdd(aAux, { x:getName(), x:getTransfValue() }), nil)})
      nPos := ascan(aAux, { |x| x[1] == "ID" })
      if nPos <> 0
         aAux[nPos] := nil
         aAux := packArray(aAux)
      endif
      lRet := ::update(aAux)
   else
     ::testOpen()
     if ::FireEvent("BEFORE", "UPDATE")
        lRet := ::writeData(aaValues, .F.)
        ::FireEvent("AFTER", "UPDATE")
     endif
   endif

return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getIndexes
Retorna as definições de indices.

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009
@return      
@sample
/*/
//-------------------------------------------------------------------------------------
method getIndexes() class IDAO

return ::FIndexes

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getAlias
Recupera o alias.

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009
@return      
@sample
/*/
//-------------------------------------------------------------------------------------
method getAlias() class IDAO

return ::FAlias

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getDescricao
Recupera a descrição.

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009
@return      
@sample
/*/
//-------------------------------------------------------------------------------------
method getDescription() class IDAO 

return ::FDescricao

method getDescricao() class IDAO 

return ::getDescription()

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setDescricao
Ajusta a descrição.

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009
@return      
@sample
/*/
//-------------------------------------------------------------------------------------
method setDescription(acValue)   class IDAO 

   paramtype 0 var acValue as character optional default ::FDescricao
   
   ::FDescricao := acValue
   
return

method setDescricao(acValue)   class IDAO 

  ::setDescription(acValue)
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setTablename
Ajusta o nome da tabela

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009
@return      
@sample
/*/
//-------------------------------------------------------------------------------------
method setTablename(acTablename) class IDAO
                                           
   paramtype 0 var acTablename as character optional default ::FTablename
   
   if !(::FTablename == acTablename)
      if ::isOpen()
//         RAISE ALREADY OPEN
			CONOUT( STR0009 + " - " + acTablename)		//###"AVISO: JÁ ABERTO"
      endif

      ::FTablename := acTablename
      if empty(::getAlias())
         ::setAlias(acTablename)
      endif   
      ::FFullname := nil
   endif
   
return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getTablename
Recupera o nome da tabela.

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009
@return      
@sample
/*/
//-------------------------------------------------------------------------------------
method getTablename() class IDAO

return ::FTablename
   

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setAlias
Ajusta o alias.

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009
@return      
@sample
/*/
//-------------------------------------------------------------------------------------
method setAlias(acAlias) class IDAO

   paramtype 0 var acAlias as character
   
   if ::isOpen()
      RAISE ALREADY OPEN
   endif

   if !(::FAlias == upper(acAlias))
      ::FAlias := upper(acAlias)
   endif

return

/*
--------------------------------------------------------------------------------------
Proprieade o 'database'
Args: 
Rets: lRet -> lógico, indica se o processo foi bem suscedido
--------------------------------------------------------------------------------------
*/                                     
method getDatabase() class IDAO

return ::FDatabase

/*
--------------------------------------------------------------------------------------
Verifica se a estrutura fisica "bate" com a lógica e re-cria a tabela se necessário
Args: alVerOnly -> logico, somente verificar a estrutura
      abNotify -> codeblock, rotina de notificação
Rets: lDif -> logico, indica se há ou não diferença
--------------------------------------------------------------------------------------
*/
method chkStruct() class IDAO
   local lIndexOn := ::FIndexOn
   local aFields, oFldDefs, aFldDefs, nLen, oFldDef
   local nInd, lOpen := .F., lDif := .F., lEventsOn := ::FEventsOn

   if !::canOpen()
      return .T.
   endif   

   ::FEventsOn := .F.
                              
   if !::isOpen()
      ::FIndexOn := .F. 
      ::open()
      lOpen := .T.
   endif
               
   aFields := ::getStruct()
   oFldDefs := ::getFieldsDefs()
   aFldDefs := {}
   nLen := oFldDefs:childCount() 

   for nInd := 1 to nLen
      oFldDef := oFldDefs:childByPos(nInd)
      aAdd(aFldDefs, { oFldDef:getName(), oFldDef:getType(), oFldDef:getLen(), oFldDef:getNDec() })
   next

   aSort(aFldDefs,,,{|x,y| x[1] < y[1]})
   aSort(aFields,,,{|x,y| x[1] < y[1]})

   nLen := len(aFields)
   for nInd := 1 to len(aFields)
      nPos := ascan(aFldDefs, { |x| x[1] == aFields[nInd, 1] })
      if nPos == 0
         lDif := .T.
         exit
      endif
      if aFldDefs[nPos, 2] != aFields[nInd, 2] .or. ;
         (aFldDefs[nPos, 2] != "M" .and. ;
             (aFldDefs[nPos, 3] != aFields[nInd, 3] .or. ;
                aFldDefs[nPos, 4] != aFields[nInd, 4]))
         lDif := .T.
         exit
      endif
   next

   if !lDif
      nLen := len(aFldDefs)
      for nInd := 1 to nLen
         nPos := ascan(aFields, { |x| x[1] == aFldDefs[nInd, 1] })
         if nPos == 0
            lDif := .T.
            exit
         endif
         if aFldDefs[nInd, 2] != aFields[nPos, 2] .or. ;
            (aFldDefs[nInd, 2] != "M" .and. ;
                (aFldDefs[nInd, 3] != aFields[nPos, 3] .or. ;
                   aFldDefs[nInd, 4] != aFields[nPos, 4]))
            lDif := .T.
            exit
         endif
      next
   endif

   ::FMsg := iif(lDif, STR0010, "") //###"Há diferenças entre estrutura física e lógica"

   if lOpen
      ::FIndexOn := lIndexOn
      ::close()
   endif

	if lEventsOn
	   ::FEventsOn := .T.
	endif

return lDif

/*
--------------------------------------------------------------------------------------
Verifica se a tabela existe
Args: 
Rets: lRet -> lógico, indica a existencia ou não da tabela
--------------------------------------------------------------------------------------
*/                                     
method Exists() class IDAO

return ::canOpen()

method canOpen() class IDAO

return ::getDatabase():canOpen(::getTablename())
         
/*
--------------------------------------------------------------------------------------
Retorna o nome completo do arquivo
Args: 
Rets: lRet -> lógico, indica a existencia ou não da tabela
--------------------------------------------------------------------------------------
*/
method getFullname() class IDAO
         
return ::getDatabase():FullTableName( ::getTablename() )

/*
--------------------------------------------------------------------------------------
Efeuta a atualização da estrutura ou cria o arquivo
Args: 
Rets: lRet -> lógico, indica a existencia ou não da tabela
--------------------------------------------------------------------------------------
*/
method updStruct() class IDAO
   local lOk, aFieldsDif := {}
   local lIndexOn := ::FIndexOn
   local aFields, oFldDefs, aFldDefs, nLen, oFldDef
   local i, nInd, aNew, aOld, aOldStruc, aNewStruc, lEventsOn := ::FEventsOn
                        
   ::FEventsOn := .F.

   if !::canOpen()
      aAdd(aFieldsDif, "" )
      aAdd(aFieldsDif, "/=============================================================\" )
      aAdd(aFieldsDif, "| " + pad( padr(STR0011, 11, ".") + ": " + ::getTablename(),60) +"|" )				//###Tabela
      aAdd(aFieldsDif, "| " + pad( padr(STR0012, 11, ".") + ": " + ::getDescricao(),60) +"|" )				//###Descricao
      aAdd(aFieldsDif, "| " + pad( padr("DAO", 11, ".")   + ": " + ::className(),60) +"|" )
      aAdd(aFieldsDif, "| " + pad( padr("DB", 11, ".")    + ": " + ::getDatabase():getInfo(),60) +"|" )
      aAdd(aFieldsDif, "|-------------------------------------------------------------|" )
      aAdd(aFieldsDif, "| " + pad( STR0013, 60 ) + "|") 				//###Criando a estrutura fisica
      lOk := ::createTable()
      if lOk
        aAdd(aFieldsDif, "| " + pad( STR0014, 60 ) + "|" )			//###Processo efetuado com sucesso
      else
        aAdd(aFieldsDif, "| " + pad( STR0015, 60 ) + "|" )			//###Falha na criação da tabela. Consulte logs.
      endif
      aAdd(aFieldsDif, "|-------------------------------------------------------------|" )

      DWLogArray(::FMsg, aFieldsDif)
      
   else   
      aFields := ::getStruct()
      oFldDefs := ::getFieldsDefs()
      aFldDefs := {}
      nLen := oFldDefs:childCount() 

      for nInd := 1 to nLen
         oFldDef := oFldDefs:childByPos(nInd)
         aAdd(aFldDefs, { oFldDef:getName(), oFldDef:getType(), oFldDef:getLen(), oFldDef:getNDec() })
      next
      aOldStruc := aclone(aFields)
      aNewStruc := aclone(aFldDefs)

      nInd := 1
      while nInd < max(len(aFldDefs), len(aFields))
         aNew := nil
         aOld := nil

         if nInd < len(aFldDefs) // nova
            aNew := aFldDefs[nInd]
         endif

         if nInd < len(aFields) // antiga
            aOld := aFields[nInd]
         endif

         if valType(aNew) == "A" .and. valType(aOld) == "A"
            if aNew[1] == aOld[1]
            elseif aNew[1] < aOld[1]
               aSize(aFields, len(aFields)+1)
               aIns(aFields, nInd)
            else
               aSize(aFldDefs, len(aFldDefs)+1)
               aIns(aFldDefs, nInd)
            endif
         else
            if !(valType(aNew) == "A")
               aSize(aFldDefs, len(aFldDefs)+1)
            endif
            if !(valType(aOld) == "A")
               aSize(aFields, len(aFields)+1)
            endif
         endif
         nInd++
      enddo

      aEval(aFldDefs, { |x,i| iif(valType(x)=="A",,aFldDefs[i]:={"(1)","",0,0})})
      aEval(aFields, { |x,i| iif(valType(x)=="A",,aFields[i]:={"(2)","",0,0})})
      aAdd(aFieldsDif, "" )
      aAdd(aFieldsDif, "/=============================================================\" )
      aAdd(aFieldsDif, "| " + padc(alltrim( STR0011 + ":" + upper(::getTablename())+" "+::getDescricao()),60) +"|" )	//###Tabela
      aAdd(aFieldsDif, "|-----------------------------\ /-----------------------------|" )
      aAdd(aFieldsDif, "| " + padc(STR0016,29)+"|"+padc(STR0017,29)+" |")		//###Nova ###Atual
      aAdd(aFieldsDif, "|------------------------------+------------------------------|" )
      aAdd(aFieldsDif, dwFormat("| [XXXXXXXXXXXXXX] [XXXX] [XXXXXXXX] | [XXXXXXXXXXXXXX] [XXXX] [XXXXXXXX] |", {"Field", "Type", "Dec", "Field", "Type", "Dec" }))
      aAdd(aFieldsDif, "|------------------------------+------------------------------|" )
      for i := 1 to len(aFldDefs)                                                      
         x := {aFldDefs[i,1], aFldDefs[i,2], aFldDefs[i,3], aFldDefs[i,4]}
         if x[1] == "(1)" .and. aFields[i, 1] == "(2)"
         elseif !(dwStr(x) == dwStr(aFields[i]))
            aAdd(aFieldsDif,   dwFormat("| [XXXXXXXXXXXXXXX]   [X]   [9999].[99]   | [XXXXXXXXXXXXXXX]   [X]   [9999].[99]   |", { x[1], x[2], x[3], x[4], aFields[i, 1], aFields[i, 2], aFields[i, 3], aFields[i, 4]}))
         endif
         if x[1] == "(1)" 
            aFldDefs[i] := nil
         endif
         if aFields[i, 1] == "(2)" 
            aFields[i] := nil
         endif
      next

      aAdd(aFieldsDif, "|------------------------------+------------------------------|" )
      aAdd(aFieldsDif, "| " + pad(STR0018, 60) + " |" )		//###Somente campos com alguma modificão são apresentados
      aAdd(aFieldsDif, "| (1) " + pad(STR0019, 24) + "    (2) " + pad(STR0020, 24) + " |" )	//###removido  ###novo
      aAdd(aFieldsDif, "\-----------------------------/ \----------------------------/" )

      DWLogArray(::FMsg, aFieldsDif)
      
      ::dropIndexes()
      ::close()

      lOk := ::getDatabase():updStruct(::getTablename(), aOldStruc, aNewStruc)
      if !lOk
         RAISE FATAL PARAM ::getTablename() MESSAGE STR0021			//###"Não foi possivel atualizar estrutura fisica da tabela. Consulte log para detalhes."
      endif
   endif

	if lEventsOn
	   ::FEventsOn := .T.
	endif
      
return lOk

/*
--------------------------------------------------------------------------------------
Cria fisicamente a tabela
Args: 
Rets: lRet -> lógico, indica se a criação foi bem suscedida
--------------------------------------------------------------------------------------
*/                                     
method createTable() class IDAO
                   
   ::fireEvent("BEFORE", "CREATE")
   ::getDatabase():createTable(::getTablename(), ::getFieldsDef())

   ::FStruct := {}
   ::open()

   ::fireEvent("AFTER", "CREATE")
   
return ::isOpen()

/*
--------------------------------------------------------------------------------------
Remove fisicamente a tabela
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                                     
method DropTable() class IDAO
                   
   ::fireEvent("BEFORE", "DELETE_TABLE")
   ::close()
   ::getDatabase():deleteTable(::getTablename())
   ::fireEvent("AFTER", "DELETE_TABLE")
   
return 
       
/*
--------------------------------------------------------------------------------------
Fecha a tabela 
Args: 
Rets: lRet -> lógico, indica se o fechamento foi bem suscedido
--------------------------------------------------------------------------------------
*/                                     
method Close() class IDAO

   if ::isOpen()
      ::getDatabase():closeTable(::getAlias())
   endif

return !::isOpen()
/*
--------------------------------------------------------------------------------------
Indica se esta ou não no fim de arquivos
Args: 
Rets: lRet -> lógico, fim de arquivo (EOF)
--------------------------------------------------------------------------------------
*/                                     
method eof() class IDAO

  ::testOpen()
                                                    
return ::getDatabase():eof(::getAlias())

/*
--------------------------------------------------------------------------------------
Indica se esta ou não no inicio de arquivos
Args: 
Rets: lRet -> lógico, fim de arquivo (BOF)
--------------------------------------------------------------------------------------
*/                                     
method bof() class IDAO

return ::getDatabase():bof(::getAlias())

/*
--------------------------------------------------------------------------------------
Abre os arquivos de indices e se necessários os cria
Args: 
Rets: lRet -> lógico, indica se o processo foi bem suscedido
--------------------------------------------------------------------------------------
*/                                     
method openIndexes() class IDAO
   local lRet := .T.
   
   if ::FIndexOn
      lRet := ::getIndexes():openIndexes()
   endif   
   
return lRet

method openIndex(acIndice) class IDAO
   
   paramtype 0 var acIndice as character, numeric

return ::getIndexes():openIndex(acIndice)

/*
--------------------------------------------------------------------------------------
Efetua a reindexaão
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                                     
method reindex() class IDAO

   ::testOpen()
   ::getIndexes():reindex()
      
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getStruct
Posiciona no ultimo registro

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009
@return      
@sample
/*/
//-------------------------------------------------------------------------------------
method getStruct() class IDAO
   local aRet := ::FStruct

   if len(aRet) == 0
      ::getDatabase():getStruct(::getAlias(), aRet)
   endif

return aRet

/*
--------------------------------------------------------------------------------------
Adiciona indices
Ret: 
--------------------------------------------------------------------------------------
*/                                                 
method addIndex(aaFieldList, alUnique, alPrimary, alEmptyKey) class IDAO
   local oFldsDef := ::getFieldsDef(), oIdxDef
   local nInd, aKeyDefs := {}, oFieldDef
   
   paramtype 0 var aaFieldList as array
   
   if ::isOpen()
      RAISE ALREADY OPEN
   endif

   nLen := len(aaFieldList)
   for nInd := 1 to nLen                        
      oFieldDef := oFldsDef:getField(alltrim(aaFieldList[nInd]))
      if isNull(oFieldDef)
         RAISE NOT FOUND FILE (::getTablename() + "/" + ::getAlias()) FIELD aaFieldList[nInd]
      endif
      aAdd(aKeyDefs, oFieldDef)
   next

   oIdxDef := ::getIndexesDef()
            
return !isNull(oIdxDef:addIndex(::getTablename() + "I" + int2hex(oIdxDef:childCount(),2), aKeyDefs, alUnique, alPrimary, alEmptyKey ))

/*
--------------------------------------------------------------------------------------
Elimina todos os indices
Ret: 
--------------------------------------------------------------------------------------
*/                                                 
method dropIndexes() class IDAO

return ::getDatabase():dropIndexes(::getTablename())

/*
--------------------------------------------------------------------------------------
Recurera o valor de um campos especifico.
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                                     
method fieldGet(axField) class IDAO

return ::getDatabase():fieldGet(::getAlias(), axField)

/*
--------------------------------------------------------------------------------------
Altera o valor de um campos especifico.
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                                     
method fieldPut(axField, axValue) class IDAO

return ::getDatabase():fieldPut(::getAlias(), axField, axValue)

/*
--------------------------------------------------------------------------------------
Retorna a posição fisica do campo
Args: 
Rets: 
--------------------------------------------------------------------------------------
*/                                     
method fieldPos(acField) class IDAO

return ::getDatabase():fieldPos(::getAlias(), acField)

//--------------------------------------------------------------------------------------
method getName() class IDAO

return ::FName
         
/*
--------------------------------------------------------------------------------------
Verifica se a tabela foi aberta como exclusiva
Ret: 
--------------------------------------------------------------------------------------
*/                                                 
method isExclusive() class IDAO
                
return ::getDatabase():isExclusive(::getAlias())

/*
--------------------------------------------------------------------------------------
Liga/Desliga o uso de indices
--------------------------------------------------------------------------------------
*/                                     
method indexOff() class IDAO
          
   if ::isOpen()
      ::getDatabase():clearIndex(::getAlias())
   endif
   ::FIndexOn := .F.

return

method indexOn() class IDAO
          
   ::FIndexOn := .T.
   if ::isOpen()
      ::close() 
      ::open()
   endif

return

/*
--------------------------------------------------------------------------------------
Liga/Desliga o uso de evenetos
--------------------------------------------------------------------------------------
*/                                     
method eventsOff() class IDAO
          
   ::FEventsOn := .F.

return

method eventsOn() class IDAO
          
   ::FEventsOn := .T.

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addEvent
Adiciona eventos a serem capturados.

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009

/*/
//-------------------------------------------------------------------------------------
method addEvent(acMoment, acEvent, abAction) class IDAO
   
   paramtype 0 var acMoment as character
   paramtype 1 var acEvent   as character
   paramtype 2 var abAction as block
   
   aAdd(::FEvents, { acEvent + "_" + acMoment, abAction } )

return

/*
--------------------------------------------------------------------------------------
Propriedade FireEvent
--------------------------------------------------------------------------------------
*/                                                 
method FireEvent(acMoment, acEvent) class IDAO
   local lRet := .T., cAlvo := acEvent + "_" + acMoment

   if ::FeventsOn   
      nPos := ascan(::FEvents, { |x| x[1] == cAlvo })
      if nPos > 0
         lRet := eval(::FEvents[nPos, 2], self)
      endif
   endif
   
return lRet

/*
--------------------------------------------------------------------------------------

--------------------------------------------------------------------------------------
*/                                                 
method capEvents() class IDAO

return

/*
--------------------------------------------------------------------------------------
Grava os dados na base de dados
Args: aaValues -> array, lista de campos a anexar
Rets: lRet -> lógico, gravação bem suscedida ou não
--------------------------------------------------------------------------------------
*/                                     
method writeData(aaValues, alAppend) class IDAO 
   local lRet        := .T.
   local cFieldname  := ""
   local nInd        := 0
   local nPos        := 0
   local aAux        := {}
   local aPesq       := {}
   local aRetPesq    := {}
   local aKeys       := {}
   local aFields     := ::getFieldsDef()
   local oPKey       := nil
   local lDuplicated := .F.
   local lSame       := .F.

   
   paramtype 0 var aaValues as array
   paramtype 1 var alAppend as logical optional default .F.
   
   ::FMsg := ""
   
   oIdxDef := ::getIndexes()
   nIdxLen := oIdxDef:childCount()
  
   //Grava chave primária
   if !alAppend
     if nIdxLen > 0
      oPKey := oIdxDef:childByPos( 1 )

      if oPKey:getPrimary()
         aEval( oPKey:getFieldList(), { |x| aAdd( aKeys, { x:getName(), ::fieldGet( ::fieldPos( x:getName() ) ) } ) } )
      endif
     endif
   endif
   
   ::savePos() 

   for nInd := 1 to nIdxLen
      oIdx := oIdxDef:childByPos( nInd )
      
      if oIdx:getUnique()                               
         aPesq := {}             
         aEval( oIdx:getFieldList(), { |x| aAdd( aPesq, x:getName() ) } )
         aRetPesq := retPesq( aPesq, aaValues, oIdx:getEmptyKey() ) 
         
         if len( aRetPesq ) > 0

            if ::seek( nInd, aRetPesq, .F. )
               lDuplicated := .T.

               if !alAppend
                  lSame := .T.
                  aEval( aKeys, { |x| iif( !( x[2] == ::fieldGet( ::fieldPos( x[1] ) ) ) , lSame := .F., nil )  } )
                  
                  lDuplicated := !lSame
               endif

               if lDuplicated
                  lRet := .F.
                  ::FMsg := STR0001 + CRLF + STR0002 + " (" + oIdx:getKeyText() + ")"	//###"Registro já existente na base de dados."  ###"Favor verificar as informações."
               endif

            endif
         endif
      endif
   next

   ::restPos()

   if lRet
      lRet := ::lock( alAppend )

      if lRet
         for nInd := 1 to len(aaValues)
            nPos := ::fieldPos(aaValues[nInd, 1]) //TODO: Armazenar o fieldPos na definição do campo
            if nPos <> 0
               ::fieldPut(nPos, aaValues[nInd, 2])
            endif
         next
         
         if ::fieldPos("P_C_T_A_T_") > 0
            if alAppend
               ::fieldPut(::fieldPos("P_C_T_A_T_"), bifwTimeStamp())
               ::fieldPut(::fieldPos("P_C_T_B_Y_"), "identUser")
            else   
               ::fieldPut(::fieldPos("P_U_P_A_T_"), bifwTimeStamp())
               ::fieldPut(::fieldPos("P_U_P_B_Y_"), "identUser")
            endif       
         endif       
        
         ::Unlock()
      endif 
   endif

return lRet

/*
--------------------------------------------------------------------------------------
Adiciona um novo registro
Args: aaValues -> array, lista de campos a anexar
         alIgnoreID -> logico, quando aaValues for do tipo "O", este param indica se é pa-
         ra ignorar ou não o ID da tabela origem
Rets: lRet -> lógico, insersão bem suscedida ou não
--------------------------------------------------------------------------------------
*/                                     
method append(aaValues, alIgnoreID) class IDAO 
   local lRet := .F., nInd, nPos
   local cFieldname, aFields := ::getFieldsDef(), aAux
   local aPesq := {}
   local x
   local cSQL := ""
   
   paramtype 0 var aaValues as array, object
   paramtype 1 var alIgnoreID as logical optional default .F.

   ::testOpen()
   
   if valType(aaValues) == "O"
      aAux := {}            
      
      aEval(aaValues:getChildren(), { |x| iif(::fieldPos(upper(x:getName()))<>0, aAdd(aAux, { x:getName(), x:getTransfValue() }), nil)})
      if alIgnoreID
         nPos := ascan(aAux, { |x| x[1] == "ID" })
         if nPos <> 0
            aAux[nPos] := nil
            aAux := packArray(aAux)
         endif
      endif
      lRet := ::append(aAux)
   elseif ::FireEvent("BEFORE", "INSERT")
      lRet := ::writeData(aaValues, .T.)
      ::FireEvent("AFTER", "INSERT")
   else
      lRet := .F.
   endif

return lRet

/*
--------------------------------------------------------------------------------------
Armazena na pilha a posição atual (indice e registro)
--------------------------------------------------------------------------------------
*/
method savePos() class IDAO
   local nPos, cOldAlias

   nPos := len(::FStack)

   if nPos == 0 .or. valType(::FStack[nPos]) == "A"
      aAdd(::FStack, NIL)
      nPos++
   endif                      
   cOldAlias := ::getDatabase():select()

   ::FStack[nPos] := { cOldAlias, ::recno(), ::indexOrd() }
         
return

/*
--------------------------------------------------------------------------------------
Restaura da pilha a posição do arquivos (indice e registro)
--------------------------------------------------------------------------------------
*/
method restPos() class IDAO
   local nPos, cOldAlias

   nPos := len(::FStack)
   if nPos > 0
      cOldAlias := ::FStack[nPos, 1]
      dbSetOrder(::FStack[nPos, 3])
      if ::Recno() != ::FStack[nPos, 2] 
         dbGoto(::FStack[nPos, 2]) 
      endif
      ::FStack[nPos] := NIL
      ::FStack := packArray(::FStack)
      dbSelectArea(cOldAlias)
   endif

return

/*
--------------------------------------------------------------------------------------
Trava um registro
Args: alAppend -> lógico, indica que é lock com append
Rets: lRet -> lógico, travado 
--------------------------------------------------------------------------------------
*/                                     
method lock(alAppend) class IDAO
   local lRet

   default alAppend := .F.                                     

   if alAppend         
      lRet := ::getDatabase():dbAppend(::getAlias(), .T.)
   else               
      lRet := ::getDatabase():dbRlock(::getAlias())
   endif

return lRet

/*
--------------------------------------------------------------------------------------
Libera um registro travado
Args: 
Rets: lRet -> lógico, liberado    
--------------------------------------------------------------------------------------
*/                                     
method unlock() class IDAO

return ::getDatabase():dbrUnlock(::getAlias())      

/*
--------------------------------------------------------------------------------------
Monta a chave para pesquisa 
Arg: adValue -> data, valor a ser convertido em string
Ret: cRet -> string, valor convertido
--------------------------------------------------------------------------------------
*/                                                 
static function retPesq(aPesq, aaValues, alEmptyKey)
   local aRet := {}
   local x, y

   for x:=1 to len(aPesq)
      for y:=1 to len(aaValues)
         if ValType(aaValues[y]) <> "U"
            if ( Upper(aPesq[x]) == Upper(aaValues[y][1]) )
               aAdd(aRet, aaValues[y][2])
            endif
         endif
      next
   next

   if alEmptyKey
      y := 0
      aEval(aRet, { |x| iif(empty(x), y := y + 1, nil)})
      if y == len(aRet)
         aRet := {}
      endif
   endif      
   
return aRet

/*
--------------------------------------------------------------------------------------
Retorna a expressão do indice corrente ou do solicitado
Arg: anOrder -> numérico, numero do indice desejado ou nil para corrente
Ret: cRet -> string, expressão do indice
--------------------------------------------------------------------------------------
*/                                                 
method indexkey(anOrder) class IDAO

   ::testOpen()

return ::getDatabase():indexKey(::getAlias(), anOrder)

/*
--------------------------------------------------------------------------------------
Retorna o numero do indice corrente
Ret: nRet -> numerico, indice corrente
--------------------------------------------------------------------------------------
*/                                                 
method indexOrd() class IDAO

   ::testOpen()

return ::getDatabase():indexOrd(::getAlias())

/*
--------------------------------------------------------------------------------------
Obtemo o maior valor de um campo
Ret: xRet -> 
--------------------------------------------------------------------------------------
*/                                                 
method doMaxValue(acFieldName) class IDAO

   ::testOpen()

return ::getDatabase():doMaxValue(::getTablename(), acFieldName)

/*
--------------------------------------------------------------------------------------
Limpa filtro
Args: 
Rets: lRet -> lógico
--------------------------------------------------------------------------------------
*/                                     
method clearFilter() class IDAO

return ::getDatabase():dbClearFilter(::getAlias())

/*
--------------------------------------------------------------------------------------
Aplica um filtro
Args: 
Rets: lRet -> lógico
--------------------------------------------------------------------------------------
*/                                     
method setFilter(acbExp) class IDAO

	::testOpen()

return ::getDatabase():dbSetFilter(::getAlias(), acbExp)

//--------------------------------------------------------------------------------------
method getMsg() class IDAO

return ::FMsg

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
method _new() class IDAO

return

method serialize(aaObjList) class IDAO

  ::close()
 
return _Super:serialize(aaObjList)
      
method isAutoEdit() class IDAO
 
return ::FAutoEdit

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _IDAO()

   if .F.
      _IDAO()
   endif   

return