// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Fields
// Fonte  : BIFWFldsDef - Definição da lista de campos
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "bifwIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIFWFldsDef
Definição da classe para definição de campos.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class BIFWFldsDef from BIFWList
  data DAO as property
  	
	method BIFWFldsDef() constructor
	method _new() constructor
	method _endBIFWFldsDef()
                            
  method addField()
  method addChar()
  method addNumeric()
  method addLogical()
  method addDate()
  method addMemo()

  method getField()
  method newAutoInc()
    
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIFWFldsDef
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
method BIFWFldsDef() class BIFWFldsDef

 ::bifwList(, { |x,y| x:getName() == y:getName()})

 aAdd(::FClassesName, "BIFWFLDSDEF")

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endBIFWFldsDef()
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
method _endBIFWFldsDef() class BIFWFldsDef

  ::FDAO := nil   
  ::_endBIFWList()
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addField
Adiciona uma nova definição de campo.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method addField(acName, acType, anLen, anNDec, acLabel) class BIFWFldsDef
  local oRet := nil

  paramtype 0 var acName    as character
  paramtype 1 var acType    as character
  paramtype 2 var anLen     as numeric
  paramtype 3 var anNDec    as numeric
  paramtype 4 var acLabel   as character optional default acName

  if acType == "C"
    oRet := ::addChar(acName, anLen, acLabel)
  elseif acType == "N"
    oRet := ::addNumeric(acName, anLen, anNDec, acLabel)
  elseif acType == "L"
    oRet := ::addLogical(acName, acLabel)
  elseif acType == "D"
    oRet := ::addDate(acName, acLabel)
  elseif acType == "M"
    oRet := ::addMemo(acName, acLabel)
  else
    RAISE INVALID PARAM acType MESSAGE "Tipo de campo solicitado não suportado."
  endif
    
return oRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addChar
Adiciona uma nova definição de campo do tipo caracter.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method addChar(acName, anLen, acLabel) class BIFWFldsDef
  local oRet
    
  paramtype 0 var acName    as character
  paramtype 1 var anLen     as numeric
  paramtype 2 var acLabel   as character optional default acName
     
  oRet := BIFWFldChar():BIFWFldChar(acName, anLen, acLabel)
  
return ::addChild(oRet)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addNumeric
Adiciona uma nova definição de campo do tipo numérico.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method addNumeric(acName, anLen, anNDec, acLabel) class BIFWFldsDef
  local oRet
  
  paramtype 0 var acName as character
  paramtype 1 var anLen  as numeric
  paramtype 2 var anNDec as numeric
  paramtype 3 var acLabel   as character optional default acName

  oRet := BIFWFldNumeric():BIFWFldNumeric(acName, anLen, anNDec, acLabel)
  
return ::addChild(oRet)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addLogical
Adiciona uma nova definição de campo do tipo logico.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method addLogical(acName, acLabel) class BIFWFldsDef
  local oRet

  paramtype 0 var acName    as character
  paramtype 1 var acLabel   as character optional default acName

  oRet := BIFWFldLogical():BIFWFldLogical(acName, acLabel)
  
return ::addChild(oRet)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addDate
Adiciona uma nova definição de campo do tipo data.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method addDate(acName, acLabel) class BIFWFldsDef
  local oRet
  
  paramtype 0 var acName    as character
  paramtype 1 var acLabel   as character optional default acName
  
  oRet := BIFWFldDate():BIFWFldDate(acName, acLabel)
  
return ::addChild(oRet)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addMemo
Adiciona uma nova definição de campo do tipo memo.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method addMemo(acName, acLabel) class BIFWFldsDef
  local oRet
    
  paramtype 0 var acName    as character
  paramtype 1 var acLabel   as character optional default acName
  
  oRet := BIFWFldMemo():BIFWFldMemo(acName, acLabel)
  
return ::addChild(oRet)
     
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getField
Restorna a definição de um campo.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		String
/*/
//-------------------------------------------------------------------------------------
method getField(acName) class BIFWFldsDef
  local oRet := nil, nPos

  paramtype 0 var acName as character, numeric

  if valType(acName) == "N"
    nPos := acName
  else
    acName := upper(acName)
    nPos := ascan(::getChildren(), { |x| x:getName() == acName } )
  endif  

  if !(nPos == 0)
    oRet := ::childByPos(nPos)
  endif
  
return oRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setDAO
Ajusta a propriedade DAO.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		String
/*/
//-------------------------------------------------------------------------------------
method setDAO(aoDAO) class BIFWFldsDef

  if isNull(::FDAO)
    ::FDAO := aoDAO
  else
    RAISE INVALID PARAM "DAO" MESSAGE "DAO já associado a lista de definições de campos."
  endif
    
return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getDAO
Recupera a propriedade DAO.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		String
/*/
//-------------------------------------------------------------------------------------
method getDAO() class BIFWFldsDef

	if !isNull( ::FDAO )
		::FDAO:testOpen()
	endif

return ::FDAO

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newAutoInc
Recupera o último "numero" e adiciona "1" (auto-incremento) para o campo alvo

@author		0548 - Alan Cândido
@version  	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method newAutoInc(aoField) class BIFWFldsDef
	local xRet, nCont := 50
	local oDAO := ::getDAO()

  paramtype 0 var aoField as object
                
	while !GlbLock() .and. !DWKillApp()
		sleep(100)                           
		nCont--
		if nCont == 0
			nCont := 50
			conout("***** AVISO")
			conout("      Esta ocorrendo enfileiramento de 'autoInc'")
		endif
	enddo
	
  xRet := GetGlbValue(oDAO:getName() + "_" + aoField:getName())
  if aoField:getType() == "N"
    xRet := val(xRet)
	endif

	if empty(xRet)
	  xRet := oDAO:doMaxValue(aoField:getName())
	endif

  if aoField:getType() == "N"
	  xRet++
  else
    xRet := soma1(xRet)
  endif
  
  if aoField:getType() == "N"
	  PutGlbValue(oDAO:getName() + "_" + aoField:getName(), strZero(xRet, aoField:getLen(), aoField:getNDec()))
	else  
	  PutGlbValue(oDAO:getName() + "_" + aoField:getName(), xRet)
	endif
	
  GlbUnlock() //GlbUnlock(::TableName())
	
return xRet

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
method _new() class BIFWFldsDef

return
      
// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _BIFWFldsDef()

  if .f.
    _BIFWFldsDef()
  endif  

return