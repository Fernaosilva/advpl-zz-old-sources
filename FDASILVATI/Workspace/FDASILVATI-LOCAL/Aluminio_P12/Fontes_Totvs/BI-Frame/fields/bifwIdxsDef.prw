// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Fields
// Fonte  : BIFWIdxsDef - Definição da lista de indices
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "bifwIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIFWIdxsDef
Definição da classe para definição de indeces.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class BIFWIdxsDef from BIFWList
  data DAO      as property
	
	method BIFWIdxsDef() constructor
	method _new() constructor
  method _endBIFWIdxsDef()
                            
  method addIndex()

  method openIndexes()
  method searchIndex()

  method getIndex(axName)
  
  method openIndex()
  method reindex()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIFWIdxsDef
Inicializa uma nova instancia.

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@return    Instância do objeto
@paramater aoOwner, "dono" do objeto
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method BIFWIdxsDef() class BIFWIdxsDef

 ::BIFWList(, { |x,y| x:getName() == y:getName()})
 aAdd(::FClassesName, "BIFWIDXSDEF")

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endBIFWIdxsDef
Finaliza a instancia.

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@return    
@paramater 
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method _endBIFWIdxsDef() class BIFWIdxsDef

  ::FDAO := nil
  ::_endBIFWList()
    
return
     
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getIndex
Restorna a definição de um indice

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		String
/*/
//-------------------------------------------------------------------------------------
method getIndex(axName) class BIFWIdxsDef
  private oRet, nPos

  paramtype 0 var axName as character, numeric

  if valType(axName) == "C"
    axName := upper(axName)
    nPos := ::scan({ |x| x:getName() == axName })
  else
    nPos := axName
  endif
      
  if !(nPos == 0)
    oRet := ::childByPos(nPos)
  endif

return oRet  

/*
--------------------------------------------------------------------------------------
Adiciona um novo indice
Args: acIndexname -> string, nome do indice
		  aaFieldList -> array, nome dos campos que compoem o indice
		  alUnique -> boolean, indica se o indice é do tipo "unique key"
		  alPrimary -> boolean, indica se o indice é do tipo "primary key"
Rets: lRet -> lógico, insersão bem suscedida ou não
--------------------------------------------------------------------------------------
*/                         
method addIndex(acIndexname, aaFieldList, alUnique,  alPrimary, alEmptyKey) class BIFWIdxsDef
	local nLen, nInd, oRet

  paramtype 0 var acIndexname as character
  paramtype 1 var aaFieldList as array
  paramtype 2 var alUnique    as logical optional default .f.
  paramtype 3 var alPrimary   as logical optional default .f.
  paramtype 4 var alEmptyKey  as logical optional default .f.

  if alPrimary
    nLen := ::childCount()
    for nInd := 1 to nLen
      if ::childByPos(nInd):getPrimaryKey()
        RAISE INVALID PARAM "PRIMARY KEY" MESSAGE "Permitido somente um indice como primário"
      endif
    next  

    if nLen > 0
      RAISE INVALID PARAM "PRIMARY KEY"  MESSAGE "Chave primária (PK) deve ser a primeira definição."
    endif  

  endif

  oRet := BIFWIdxDef():BIFWIdxDef(acIndexname, aaFieldList, alPrimary, alUnique, alEmptyKey)
  oRet:setDAO(::getDAO())
  
return ::addChild(oRet)

/*
--------------------------------------------------------------------------------------
Abre os indices, criando-os se necessário
Args: 
Rets: lRet -> lógico, insersão bem suscedida ou não
--------------------------------------------------------------------------------------
*/                         
method openIndexes() class BIFWIdxsDef
   local nInd, nLen, lRet := .t., oIdxDef, lOpen
   local oDAO := ::getDAO()
   local lRecreate := .F.
               
   nLen := ::childCount()
   // verifica se é necessário a criação de um indice e o faz se necessário
   for nInd := 1 to nLen                 
      oIdxDef := ::childByPos(nInd)
      if !oIdxDef:canOpenIndex()
         lRecreate := .T.
         exit
      endif
   next

   if lRecreate   
      if !oDAO:isExclusive()
	      oDAO:close()
	      oDAO:indexOff()
	      oDAO:open(.t.)
	      lOpen := .t.
	   endif 

      oDAO:dropIndexes()

      for nInd := 1 to nLen
         oIdxDef := ::childByPos(nInd)
         oIdxDef:createIndex()   
      next
   endif

   if lOpen
      oDAO:close()
      oDAO:indexOn()
      oDAO:open()
   endif
     
   for nInd := 1 to nLen
	   lRet := ::childByPos(nInd):openIndex()
   next
	
return lRet

/*
--------------------------------------------------------------------------------------
Abre um indices especifico, criando-o se necessário
Args: 
Rets: lRet -> lógico, insersão bem suscedida ou não
--------------------------------------------------------------------------------------
*/                         
method openIndex(acIndice) class BIFWIdxsDef
  local oIdxDef
  
  paramtype 0 var acIndice as character, numeric
  
  if valType(acIndice) == "C"
    oIdxDef := ::getIndexes():childByID(acIndice)
  else  
    oIdxDef := ::getIndexes():childByPos(acIndice)
  endif
  
  oIdxDef:openIndex()

return    

/*
--------------------------------------------------------------------------------------
Efetua a reindexação
Args: 
Rets: lRet -> lógico, indica se o processo foi bem suscedido
--------------------------------------------------------------------------------------
*/                         
method reindex() class BIFWIdxsDef
  
  ::getIndexes():reindex()

return
      
method getDAO() class BIFWIdxsDef

return ::FDAO

method setDAO(aoDAO) class BIFWIdxsDef

  paramtype 0 var aoDAO as object
       
  ::FDAO := aoDAO
  
return 

/*
--------------------------------------------------------------------------------------
Localiza um indice que possa ser utilizada pelos campos informados
--------------------------------------------------------------------------------------
*/                         
method searchIndex(aaList) class BIFWIdxsDef
  local nRet := 0, nInd, nLen := ::childCount()
  local oIdx, cTarget

  cTarget := upper(bifwConcatWSep("+", aaList))
  
  for nInd := 1 to nLen
    oIdx := ::getIndex(nInd)
    if cTarget == oIdx:getKeyText()
      nRet := nInd
      exit
    endif
  next
  
return nRet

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
method _new() class BIFWIdxsDef

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _BIFWIdxsDef()

  if .f.
    _BIFWIdxsDef()
  endif  

return