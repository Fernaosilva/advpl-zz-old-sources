// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Fields
// Fonte   : MVCFldsMap - Definição do mapa de campos de um modelo
// ---------+-------------------+--------------------------------------------------------
// Data       | Autor                   | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCFldsMap
Definição da classe para mapeamento de campos utilizados no MVC.

@author    0548 - Alan Cândido
@version   P11
@since     15/07/2009

/*/
//-------------------------------------------------------------------------------------
class MVCFldsMap from BIFWFldsDef
   data FErrors

   method MVCFldsMap() constructor
   method _endMVCFldsMap()
	method _new() constructor

   method isValid()
   method getErrors()
   method updFrom()
   method newRecord()
   method asArray() 

   method setValue()
   method getValue()  
   
   method addFieldFromDAO()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCFldsMap
Inicializa uma nova instancia.

@author      0548 - Alan Cândido
@version    P11
@since       15/07/2009
@return      Instância do objeto
@paramater aoOwner, "dono" do objeto
@see          IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method MVCFldsMap() class MVCFldsMap

   ::BIFWFldsDef()

   aAdd(::FClassesName, "MVCFLDSMAP")

   ::FErrors := {}
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCFldsMap
Finaliza a instancia.

@author      0548 - Alan Cândido
@version    P11
@since       15/07/2009
@return
@paramater aoOwner, "dono" do objeto
@see          IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method _endMVCFldsMap() class MVCFldsMap

   ::FErrors := nil
   ::_endBIFWFldsDef()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} isValid
Verifica se os campos são válidos.

@author      0548 - Alan Cândido
@version   P11
@since      15/07/2009
@return      String
/*/
//-------------------------------------------------------------------------------------
method isValid() class MVCFldsMap
   local lRet := .T.
   local nInd, oField, nLen := ::childCount()

   ::FErrors := {}

   for nInd := 1 to nLen
      oField := ::childByPos(nInd)

      if !oField:isValid()
         lRet := .F.

         aAdd( ::FErrors, { oField:getName(), oField:getErrors() } )

         if oField:getAbortValidator()
            exit
         endif
      endif
   next

return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getErrors
Obtem a lista de erros gerados pelos validadores.

@author      0548 - Alan Cândido
@version   P11
@since      15/07/2009
@return      String
/*/
//-------------------------------------------------------------------------------------
method getErrors() class MVCFldsMap

return ::FErrors

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} updFrom
Atualiza os dados em mémoria a partir de um objeto que possua o método getFieldsDef().

@author      0548 - Alan Cândido
@version   P11
@since      15/07/2009
@return
/*/
//-------------------------------------------------------------------------------------
method updFrom() class MVCFldsMap
   local nPos, nInd, nLen
   local oDAO := ::getDAO()

   nLen := ::childCount()

   for nInd := 1 to nLen
      oField := ::getField(nInd)
      nPos := oDAO:fieldPos(oField:getName())    //TODO: Associar o campo a posição fisica dele no DAO
      if !(nPos == 0)
         oField:setTransfValue(oDAO:fieldGet(nPos))
         oField:setChanged( .F. )
      endif
   next

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newRecord
Inicializa os dados em mémoria para novo registro

@author      0548 - Alan Cândido
@version   P11
@since      15/07/2009
@return
/*/
//-------------------------------------------------------------------------------------
method newRecord(aaInitValues) class MVCFldsMap
	local nInd, nLen, nPos
	
	paramtype 0 var aaInitValues as array optional default {}
	
	nLen := ::childCount()
	
	for nInd := 1 to nLen
		oField := ::getField(nInd)
		if isNull(oField:getCalcExp())
			if oField:getAutoInc()
				oField:setValue(::newAutoInc(oField))
			elseif (nPos := ascan(aaInitValues, { |x| upper(x[1]) == oField:getName() })) > 0
				oField:setValue(aaInitValues[nPos, 2])
			elseif valType(oField:getInitialize()) == "B"
				oField:setValue(eval(oField:getInitialize(), oField:getLen()))
			endif
			oField:setChanged( .T. )
		endif
	next

return .T.

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} asArray
Devolve os valores dos campos em um array

@author      0548 - Alan Cândido
@version   P11
@since      15/07/2009
@return
/*/
//-------------------------------------------------------------------------------------
method asArray() class MVCFldsMap
   local nInd, nLen := ::childCount()
   local aRet := {}

   for nInd := 1 to nLen
      aAdd(aRet, ::getField(nInd):getValue())
   next

return aRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setValue
Ajusta o valor de um campo.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		String
/*/
//-------------------------------------------------------------------------------------
method setValue(acName, axValue) class MVCFldsMap

  local oRet := ::getField(acName)

  oRet:setValue(axValue)

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getValue
Recupera o valor de um campo.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		String
/*/
//-------------------------------------------------------------------------------------
method getValue(acName) class MVCFldsMap
  local oRet := ::getField(acName)

return oRet:getValue()


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addFieldFromDAO
Adiciona uma definição de campo obtendo os dados a partir do DAO.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method addFieldFromDAO(acName, aoDao, acLabel) class MVCFldsMap
  local oField := aoDao:getField(acName)
  local oNewField

  if !isNull(oField)
    oNewField := ::addField( acName, oField:getType(), oField:getLen(), oField:getNDec(), iif( valtype(acLabel)=="C", acLabel, oField:getLabel() ) )
    oNewField:setInitialize( oField:getInitialize() )
  else
    oNewField := ::addField( acName, "M", 10, 0, iif( valtype(acLabel)=="C", acLabel, oField:getLabel() ) )
  endif  

return oNewField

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
method _new() class MVCFldsMap

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCFldsMap()

   if .f.
      _MVCFldsMap()
   endif

return