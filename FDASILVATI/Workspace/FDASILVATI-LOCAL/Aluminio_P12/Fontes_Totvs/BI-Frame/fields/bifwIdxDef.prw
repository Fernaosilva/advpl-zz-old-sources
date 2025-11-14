// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Fields
// Fonte  : bifwIdxDef - Definição de indice para tabela
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} bifwIdxDef
Definição de indice para tabela.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class bifwIdxDef from BIFWObject
  data DAO       as property
  data Name      as property
  data FieldList as property
  data Primary   as property
  data Unique    as property
  data EmptyKey  as property
  data KeyExpr   as property
  data KeyBlock  as property
  data KeyText   as property
  
	method bifwIdxDef() constructor
	method _new() constructor
	method _endbifwIdxDef()
  
  method makeKeyText()
  method makeKeyExpr()
  method makeKeyBlock()
  method openIndex()
  method createIndex()
  method getDatabase()
  method canOpenIndex() 
  
  method GetID()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} bifwIdxDef
Inicializa uma nova instancia.

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@return    Instância do objeto
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method bifwIdxDef(acIndexname, aaFieldList, alPrimary, alUnique, alEmptyKey) class bifwIdxDef
 
  ::FName := acIndexname
     
  ::BIFWObject()
  
  aAdd(::FClassesName, "BIFWIDXDEF")

  ::FFieldList := {}
  aEval(aaFieldList, { |x| aAdd(::FFieldList, x)})
  ::FPrimary  := alPrimary
  ::FUnique   := alUnique
  ::FEmptyKey := alEmptyKey
  ::FKeyExpr  := ::makeKeyExpr()
  ::FKeyBlock := ::makeKeyBlock()
  ::FKeyText  := ::makeKeyText()
 
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endbifwIdxDef()
Finaliza a instancia.

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@return    
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method _endbifwIdxDef() class bifwIdxDef

  ::_endBIFWObject()

return

/*
--------------------------------------------------------------------------------------
Monta a expressão da chave (string e codeblock)
Arg: aaKeyFields -> array string, nome dos campos que compoem a chave
Ret: cRet -> expressão da chave
--------------------------------------------------------------------------------------
*/                                 
method makeKeyExpr() class bifwIdxDef
	local nInd, oField, lOneField
	local aFields := {}

	lOneField := len(::FFieldList) == 1
		
	for nInd := 1 to len(::FFieldList)
		oField := ::FFieldList[nInd]
		if lOneField
			aAdd(aFields, oField:getName())
		elseif oField:getType() == "N"
			aAdd(aFields, "str(" + bifwConcatWSep(",", oField:getName(), oField:getLen(), oField:getNDec()) + ")" )
		elseif oField:getType() == "D"
			aAdd(aFields, bifwConcat("dtos(", oField:getName(), ")") )
		elseif oField:getType() == "C"
			aAdd(aFields, oField:getName() )
		else
      RAISE INVALID PARAM (oField:getName()) MESSAGE "Data type not supported for index"
		endif
	next

return bifwConcatWSep("+", aFields)

method makeKeyBlock() class bifwIdxDef
	local cRet := "", nInd, aInfo, aBlocks := {}, cParname
	local nSeq := 0, lOneField

	lOneField := len(::FFieldList) == 1

	for nInd := 1 to len(::FFieldList)
		oField := ::FFieldList[nInd]
		nSeq++
		cParName := "p" + int2hex(nSeq,2)
		if lOneField
			aAdd(aBlocks, cParName)
		elseif oField:getType() == "N"
			aAdd(aBlocks, "strNil(" + bifwConcatWSep(",", cParName, oField:getLen(), oField:getNDec()) + ")" )
		elseif oField:getType() == "D"
			aAdd(aBlocks, bifwConcat("dtosNil(", cParName, ")") )
		elseif oField:getType() == "C"
			aAdd(aBlocks, "padr(" + bifwConcatWSep(",", cParName, oField:getLen()) + ")" )
		endif
	next

	cRet := "{|"
	aEval(aBlocks, { |x,i| cRet += "p" + int2hex(i,2) + "," })
	cRet := left(cRet, len(cRet)-1) + "|"
	cRet += bifwConcatWSep("+", aBlocks)
	cRet += "}"

return &(cRet)

method makeKeyText() class bifwIdxDef
	local nInd, oField, lOneField
	local aFields := {}

	lOneField := len(::FFieldList) == 1
		
	for nInd := 1 to len(::FFieldList)
		oField := ::FFieldList[nInd]
		aAdd(aFields, oField:getName())
	next

return bifwConcatWSep("+", aFields)

method getName()      class bifwIdxDef 

return ::FName
 
method getFieldList() class bifwIdxDef 

return ::FFieldList

method getPrimary()   class bifwIdxDef 

return ::FPrimary
  
method getUnique()    class bifwIdxDef 

return ::FUnique


method getEmptyKey()    class bifwIdxDef 

return ::FEmptyKey

method getKeyExpr()   class bifwIdxDef 

return ::FKeyExpr
  
method getKeyBlock()  class bifwIdxDef 

return ::FKeyBlock

method getID() class bifwIdxDef

return ::getName()

method getKeyText()   class bifwIdxDef 

return ::FKeyText

/*
--------------------------------------------------------------------------------------
Abre o arquivo de indice
Args: 
Rets: lRet -> lógico, indica se o processo foi bem suscedido
--------------------------------------------------------------------------------------
*/                         
method openIndex() class bifwIdxDef
                            
return ::getDatabase():openIndex(::getDAO():getAlias(), ::getName())

/*
--------------------------------------------------------------------------------------
Verifica a existencia do indice
Args: 
Rets: lRet -> lógico, indica se o processo foi bem suscedido
--------------------------------------------------------------------------------------
*/                         
method canOpenIndex() class bifwIdxDef
                            
return ::getDatabase():canOpenIndex(::getDAO():getTablename(), ::getName())

/*
--------------------------------------------------------------------------------------
Cria o indice
Args: 
Rets: lRet -> lógico, indica se o processo foi bem suscedido
--------------------------------------------------------------------------------------
*/                         
method createIndex() class bifwIdxDef
  //TC: Não suporta a definição de indice unico
  //    Parametro alUnique (ultimo) sempre .F.
return ::getDatabase():createIndex(::getDAO():getAlias(), ::getName(), ::getKeyExpr(), ::getKeyBlock(), .f.) 

/*
--------------------------------------------------------------------------------------
Proprieade o 'database'
Args: 
Rets: lRet -> lógico, indica se o processo foi bem suscedido
--------------------------------------------------------------------------------------
*/                         
method getDatabase() class bifwIdxDef

return ::getDAO():getDatabase()

/*
--------------------------------------------------------------------------------------
Proprieade 'DAO'
Args: 
Rets: lRet -> lógico, indica se o processo foi bem suscedido
--------------------------------------------------------------------------------------
*/                         
method getDAO() class bifwIdxDef

return ::FDAO

method setDAO(aoValue) class bifwIdxDef

  ::FDAO := aoValue

return 

/*
--------------------------------------------------------------------------------------
Converte valores numéricos para string, caso seja NIL, retorna ""
Arg: anValue -> numerico, valor a ser convertido em string
     anTam -> numerico, tamanho
     anDec -> numerico, numero de decimais
Ret: cRet -> string, valor convertido
--------------------------------------------------------------------------------------
*/                                 
static function strNil(anValue, anTam, anDec)
	local cRet
	
	if valType(anValue) == "U"
		cRet := ""
	else
		cRet := str(anValue, anTam, anDec)
	endif
	
return cRet

/*
--------------------------------------------------------------------------------------
Converte valores data para string (yyyymmdd), caso seja NIL, retorna ""
Arg: adValue -> data, valor a ser convertido em string
Ret: cRet -> string, valor convertido
--------------------------------------------------------------------------------------
*/                                 
static function dtosNil(adValue)
	local cRet

	if valType(adValue) == "U"
		cRet := ""
	elseif valType(adValue) == "C"
		if dwval(left(adValue, 4)) > 1900
			cRet := adValue
		else
			cRet := dtos(ctod(adValue))
		endif
	else 
		cRet := dtos(adValue)
	endif
	
return cRet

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
method _new() class bifwIdxDef

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _bifwIdxDef()

  if .f.
    _bifwIdxDef()
  endif  

return
