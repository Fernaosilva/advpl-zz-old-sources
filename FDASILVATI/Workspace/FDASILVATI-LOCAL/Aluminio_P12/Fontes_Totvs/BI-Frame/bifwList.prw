// ######################################################################################
// Projeto: BI-FW - Framework para BI
// Modulo : Main
// Fonte  : bifwList - Definição classe para gerenciamento de listas
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "bifwIncs.ch"
  
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} bifwList
Definição classe para gerenciamento de listas

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class bifwList from bifwObject

  data CompareBlock as property
	data DplAllowed   as property
	data FreeChildren as property
	data Children     as property
  
	method bifwList() constructor
	method _new() constructor
	method _endbifwList()

	method addChild(oObject)
	method removeChild(oObject)
	method childCount()
	method childByPos(anPos)
	method childByUID(acUID)
  method isUnique()
  method scan()
  method eval()
  method removeAll()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} bifwList
Definição classe para gerenciamento de listas

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		Instância do bifwList
/*/
//-------------------------------------------------------------------------------------
method bifwList(alDplAllowed, abCompareBlock) class bifwList
                                          
  paramtype 0 var alDplAllowed as logical optional default .f.
  paramtype 1 var abCompareBlock as block optional 
  
  ::bifwObject()  
  aAdd(::FClassesName, "BIFWLIST")
 
  ::FChildren := {}
  ::FDplAllowed := alDplAllowed
  ::FCompareBlock := abCompareBlock
  ::FFreeChildren := .t.

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endbifwList
Finaliza a instancia.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		Instância do bifwList
/*/
//-------------------------------------------------------------------------------------
method _endbifwList() class bifwList
                                          
  ::removeAll()	  

  ::FChildren := {}
  ::FCompareBlock := nil
  
  ::_endbifwObject()  

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} removeAll
Remove todos os objetos

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method removeAll() class bifwList
  local nLen

  if ::FFreeChildren
    while (nLen := len(::FChildren)) > 0
    	//TODO: chamar end de ::FChildren[nLen]
      ::FChildren[1] := nil
      aDel(::FChildren,1)
      aSize(::FChildren, len(::FChildren)-1)
    enddo
  else
  	::FChildren := {}  
  endif
    
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addChild
Adiciona um novo elemento na lista de filhos

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		String
/*/              
//-------------------------------------------------------------------------------------
method addChild(oObject) class bifwList

  paramtype 0 var oObject as object 

  if !::FDplAllowed
    if ::isUnique(oObject)
      aAdd(::FChildren, oObject)
    else
  //    RAISE DUPLICATE OBJECT ID oObject:getName()
    endif
  else  
    aAdd(::FChildren, oObject)
  endif
      
return oObject

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} removeChild
Remove um elemento da lista de filhos

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		String
/*/
//-------------------------------------------------------------------------------------
method removeChild(oObject) class bifwList
	local nInd, nPos

	paramtype 0 var oObject as object 

	nPos := ascan(::FChildren, { |x| x == oObject })
	if nPos > 0
		aDel(::FChildren, nPos)
		aSize(::FChildren, len(::FChildren) - 1)
	endif

return nPos > 0

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} isUnique
Evita a inserção de objetos em duplicidade.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		String
/*/
//-------------------------------------------------------------------------------------
method isUnique(oObject) class bifwList
  local nPos, nInd, nLen, bCompare

  paramtype 0 var oObject as object 

  nPos := ascan(::FChildren, { |x| x == oObject })

  if nPos == 0    
    bCompare := ::getCompareBlock() 
    if !isNull(bCompare)
      nLen := ::childCount()
      for nInd := 1 to nLen
        if eval(bCompare, oObject, ::FChildren[nInd])
          nPos := nInd
          exit
        endif
      next    
    endif
  endif
    
return ( nPos == 0 )

/*-------------------------------------------------------------------------------------
Devolve o numero de objetos "filhos"
@return - numerico
--------------------------------------------------------------------------------------*/
method childCount() class bifwList

return len(::FChildren)


/*-------------------------------------------------------------------------------------

--------------------------------------------------------------------------------------*/
method childByPos(anPos) class bifwList

  paramtype 0 var anPos as numeric
  
return ::FChildren[anPos]

/*-------------------------------------------------------------------------------------
??????
--------------------------------------------------------------------------------------*/
method childByUID(acUID) class bifwList
  local oRet
   
  paramtype 0 var acUID as character

  acUID := upper(acUID)
  nPos := ascan(::getChildren(), { |x| x:getUID() == acUID } )
  if !(nPos == 0)
    oRet := ::childByPos(nPos)
  endif

return oRet  

/*-------------------------------------------------------------------------------------
??????
--------------------------------------------------------------------------------------*/
method getChildren() class bifwList  

return ::FChildren
      
method getCompareBlock() class bifwList  

return ::FCompareBlock

method getDplAllowed() class bifwList

return ::FDplAllowed

/*-------------------------------------------------------------------------------------
??????
--------------------------------------------------------------------------------------*/
method scan(abCondicional, anInicio, anCount) class bifwList
  local nPos := 0, nInd, nLen
  local aChildren := ::getChildren()

  paramtype 0 var abCondicional as block
  paramtype 1 var anInicio as numeric optional default 1
  paramtype 2 var anCount as numeric optional default 0

  nLen := len(aChildren)
  for nInd := anInicio to nLen            
    if !isNull(aChildren[nInd])
      if eval(abCondicional, aChildren[nInd])
        nPos := nInd
        exit
      endif
    endif  
  next
                                          
return nPos //ascan(::getChildren(), abCondicional, anInicio, anCount)

/*-------------------------------------------------------------------------------------
??????
--------------------------------------------------------------------------------------*/
method eval(abProc) class bifwList
	local aAux := ::getChildren()
	local nInd, nLenOld
	local xRet

	paramtype 0 var abProc as block

  if wiIsWeb()
    for nInd := 1 to len(aAux)
      if nInd > len(aAux)
        exit
      endif  
      if !isNull(aAux[nInd])
  	    xRet := eval(abProc, aAux[nInd])
  	  endif
  	next    
  else
  	nInd := 1
  	while nInd <= len(aAux)
	    nLenOld := len(aAux)
      if !isNull(aAux[nInd])
  	    xRet := eval(abProc, aAux[nInd])
	    endif
 	    if nLenOld == len(aAux)
         nInd++
      endif   
    enddo
  endif
  
return xRet

/*-------------------------------------------------------------------------------------
??????
--------------------------------------------------------------------------------------*/
method setFreeChildren(alValue) class bifwList

  ::FFreeChildren := alValue
                                          
return 

method getFreeChildren() class bifwList
                                          
return ::FFreeChildren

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
method _new() class bifwList

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _bifwList()

  if .f.
    _bifwList()
  endif  

return