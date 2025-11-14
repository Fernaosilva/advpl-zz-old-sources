// ######################################################################################
// Projeto: BI-FW - Framework para BI
// Modulo : Main
// Fonte  : bifwObject - Definição básica da classe básica
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "bifwIncs.ch"

static __INTERNAL_ID := 0

function setInternalID(anValue)
  __INTERNAL_ID := anValue
return

function getInternalID(anValue)
  
return __INTERNAL_ID
  
#translate INTERNAL_ID_STR() => strZero(__INTERNAL_ID, 10)
#translate INTERNAL_ID_INC() => (__INTERNAL_ID++, INTERNAL_ID_STR())
  
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} bifwObject
Definição da classe básica do framwork.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class bifwObject from LongClassName
  data FInternalID
  data FClassesName
  data FSerializable

	method bifwObject() constructor
	method _new() constructor
	method _end()
	method _endbifwObject()

	method className()
  method instanceOf()
  method getUID()
  method serialize()
  method unserialize()
  method getApp()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} bifwObject
Inicializa uma nova instância do objeto.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method bifwObject(aoOwner) class bifwObject
  local cInternalID := INTERNAL_ID_INC()

  if !isNull(aoOwner)
     eliminar_owner()
  endif   
   
  ::FClassesName 	:= { "BIFWOBJECT" }
  ::FInternalID 	:= cInternalID 
  ::FSerializable	:= .T.

  aAdd(biGetGlobalObj(), {::FInternalID, self })
return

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
method _new() class bifwObject

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} end
Finaliza a instância do objeto.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method _end() class bifwObject
  local cCmd := "{ |o| o:_end" + getClassName(self) + "()}"
  local bCmd := &(cCmd)

  eval(bCmd, self)

return

method _endbifwObject() class bifwObject

  aDel(biGetGlobalObj(), ascan(biGetGlobalObj(), { |x| x[1] == ::FInternalID }))
  aSize(biGetGlobalObj(), len(biGetGlobalObj()) - 1)

  ::FClassesName := nil
  ::FInternalID := nil

return
      
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} className
Retorna o nome da classe.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		String
/*/
//-------------------------------------------------------------------------------------
method className() class bifwObject

return getClassName(self)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} instanceOf
Valida a instância do objeto

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		String
/*/
//-------------------------------------------------------------------------------------
method instanceOf(acClassName) class bifwObject
  local nPos 
  
  paramtype 0 var acClassName as character
                       
  acClassName := upper(acClassName)
  nPos := ascan(::FClassesName, { |x| x == acClassName})

return nPos > 0

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getUID
Retorna o Unique ID

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method getUID() class bifwObject

return ::FInternalID

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} serialize
Serializa o objeto.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		array, multi-dimensional com as propriedades do objeto, sendo

/*/
//-------------------------------------------------------------------------------------
method serialize(aaObjList) class bifwObject
	local aRet := {}, oObj
	local aAux, cClassName := ::className(self)
	local nLen, nInd, nInd2, nLen2
	local nLen3, nInd3

	if ::FSerializable .and. ascan(aaObjList, { |x| x[2] == ::FInternalID}) == 0
		oObj := nil
		
		aAdd(aaObjList, { cClassName, ::FInternalID,  aRet })

    aAux := bifwClassDataArr(self, .t.)

    nLen2 := len(aAux)

		for nInd2 := 1 to nLen2
			procProp(self, aaObjList, aAux[nInd2], aRet)
		next

	endif
  	
return ::FSerializable

method unserialize() class bifwObject
  
return

method getApp() class bifwObject
  
return biGetApp()

static function procProp(aoObj, aaObjList, aaProps, aaRet)
	local nLen3, nInd3, zRet  

	if valType(aaProps[2]) == "O"
		if (getClassName(aaProps[2]) == "ERRORCLASS")
			return
		endif
		if aaProps[2]:serialize(aaObjList)
			aAdd(aaRet, "o:" + aaProps[1] + ":= seekObj(l, '"+aaProps[2]:FInternalID+"')")
		else
			aAdd(aaRet, "o:" + aaProps[1] + ":= NIL")	
		endif	              
	elseif valType(aaProps[2]) == "A"
		aAdd(aaRet, "o:" + aaProps[1] + " := {}")
		nLen3 := len(aaProps[2])
		for nInd3 := 1 to nLen3
			if valType(aaProps[2, nInd3]) == "O"
				if aaProps[2, nInd3]:serialize(aaObjList)
					aAdd(aaRet, "aAdd(o:" + aaProps[1] + ", seekObj(l, '"+aaProps[2, nInd3]:FInternalID+"'))")
				else
					aAdd(aaRet, "aAdd(o:" + aaProps[1] + ", NIL)")
				endif		
			else
				zRet := bifwStr(aaProps[2, nInd3], .t., aaObjList)
				aAdd(aaRet, "aAdd(o:" + aaProps[1] + ", " + zRet +")")
			endif
		next
	else
		aAdd(aaRet, "o:" + aaProps[1] + ":= " + bifwStr(aaProps[2], .t.))
	endif

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _biwfObject()

  if .f.
    _biwfObject()
  endif  

return