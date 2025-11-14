// ######################################################################################
// Projeto: TOTVS Report
// Modulo : Main
// Fonte  : biRpcSrv - Funções de conexão RPC
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "bifwIncs.ch"
#include "bifrpcsrv.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} biRpcSrv
Gerencia a chamada de conexões RPC

@author		0548 - Alan Cândido
@version	P11 
@since		21/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
static __MSG_ERROR
static __START_DW := .t.

function biRpcSrv(acIdentifier, acCommand, aaParams)
  local xRet
  local cOldError := __MSG_ERROR
  
  //TODO: colocar tratamento de erro
  
  paramtype 0 var acIdentifier as character 
  paramtype 1 var acCommand as character 
  paramtype 3 var aaParams as array optional default {}
             
  __MSG_ERROR := nil
                                                         
  acIdentifier := upper(acIdentifier)
  acCommand := upper(acCommand)
                              
  if acIdentifier == "TDBSIGADW"
    xRet := rpcSigaDW(acCommand, aaParams)
  elseif acIdentifier == "RPCCALL"
    if acCommand == "GETLASTERROR"
      xRet := cOldError + CRLF + VARINFO ( "RPC " + STR0001 , __RPC_LAST_PARAMS ,  , .f. , .f. ) //"Lista de Parâmetros"
    else
      __MSG_ERROR := STR0002 + " - " + STR0003 //"Chamada RPC - invalid command"
    endif  
  else
    __MSG_ERROR := STR0002 + " - " + STR0004
  endif  
           
  if !isNull(__MSG_ERROR)
    __RPC_LAST_PARAMS := { acIdentifier, acCommand, aaParams }
  endif
return xRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} rpcSigaDW
Trata as solicitações de RPC para o SigaDW

@author		0548 - Alan Cândido
@version	P11 
@since		21/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
static function rpcSigaDW(acCommand, aaParams)
  local xRet := nil

  if __START_DW
    __START_DW := .F.
    SigaDWStart(,.T.)
  endif  
  
  if acCommand == "OPEN"
     xRet := dwOpen(aaParams[1])
  elseif acCommand == "ISOPEN"
     xRet := dwIsOpen()
  elseif acCommand == "CLOSE"
     xRet := dwClose()
  elseif acCommand == "GETCATALOG"
     aSize(aaParams, 1)
     xRet := dwCatalog(aaParams[1])
  elseif acCommand == "GETDSHSERVICES"
     aSize(aaParams, 2)
  	 xRet := dwDshServices(aaParams[1], aaParams[2])
  elseif acCommand == "GETDSHDEF"
     aSize(aaParams, 4)
     xRet := dwDshDef(aaParams[1], aaParams[2], aaParams[3], aaParams[4])
  else
    __MSG_ERROR := "RPCSigaDW - " + STR0003 //invalid command
  endif
  
return xRet  

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} dwOpen
Seleciona ("abre") um DW

@author		0548 - Alan Cândido
@version	P11 
@since		21/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
static function dwOpen(acDWName)
  local nDWId := nil

  if oSigaDW:SelectDW(acDWName)
    nDWId := oSigaDW:DWCurrID()
  else
    __MSG_ERROR := "DW " + STR0005 //"not find"  
  endif
    
return nDWId

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} dwIsOpen
Verifica se o DW esta slecionado ("aberto")

@author		0548 - Alan Cândido
@version	P11 
@since		21/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
static function dwIsOpen()
    
return oSigaDW:DWCurrID() > 0

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} dwClose
Fecha o DW selecionado

@author		0548 - Alan Cândido
@version	P11 
@since		21/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
static function dwClose()

  oSigaDW:FNDWIndex := -1

return .t.

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} dwCatalog
Fecha o DW selecionado

@author		0548 - Alan Cândido
@version	P11 
@since		21/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
static function dwCatalog(acMask)
  local aRet, oTab, bMask
  local lRetT, lRetG
  
  paramtype 0 var acMask as character optional default ""

  bMask := biCatMask(acMask, { "DIMENSION", "CROSSTABLE", "GRAPHIC" } )

  aRet := {}
  oTab := oSigaDW:Dimensao()
  oTab:seek(2)
  oTab:goTop()
  while !oTab:eof()
    if eval(bMask, "DIMENSION", oTab:value("nome"))
      aAdd(aRet, { "DIMENSION" , oTab:value("nome"), oTab:value("descricao"), .f. })
    endif  
    oTab:_next()
  enddo
  oTab:close()

  oTab := oSigaDW:Consultas()
  oTab:seek(5)
  oTab:goTop()
  while !oTab:eof()                           
    lRetT := .f.
    lRetG := .f.
    dwVerCons(oTab:value("id"), @lRetT, @lRetG)
    //TODO: retorno de catalogo em formato XML
    if lRetT
      if eval(bMask, "CROSSTABLE", oTab:value("nome"))
        aAdd(aRet, { "CROSSTABLE" , oTab:value("nome"), oTab:value("descricao"), oTab:value("tipo") == "P" })
      endif  
    endif  
    if lRetG
      if eval(bMask, "GRAPHIC", oTab:value("nome"))
        aAdd(aRet, { "GRAPHIC" , oTab:value("nome"), oTab:value("descricao"), oTab:value("tipo") == "P" })
      endif  
    endif  
    oTab:_next()
  enddo
  oTab:close()

return aRet

static _oConsulta

static function procExp(aoNode, acExp)
  local nInd, nLen
  local cToken := "", cID, oAux, oAtt
  
  nLen := len(acExp)
  cClose := ""
  cID := ""
  for nInd := 1 to nLen             
    if substr(acExp, nInd, 07 ) == "<label>"
      cClose := "</label>"
      cID := ""
      nInd += 7
    elseif substr(acExp, nInd, 06 ) == "<span "
      cClose := "</span>"
      cID := ""
      nInd += at(">", acExp)
    elseif substr(acExp, nInd, 06 ) == "<edit "
      cClose := "</edit>"
      cID := substr(acExp, nInd, at(">", substr(acExp, nInd))-1)
      nInd += len(cId) + 1
    elseif substr(acExp, nInd, 06 ) == "<date "
      cClose := "</date>"
      cID := substr(acExp, nInd, at(">", substr(acExp, nInd))-1)
      nInd += len(cId) + 1
    elseif substr(acExp, nInd, 10 ) == "<checkbox "
      cClose := "</checkbox>"
      cID := substr(acExp, nInd, at(">", substr(acExp, nInd))-1)
      nInd += len(cId) + 1
    endif
    if empty(cClose)
    elseif substr(acExp, nInd, len(cClose) ) == cClose
      nInd += len(cClose) - 1
      cClose := substr(cClose, 3, len(cClose)-3)
      if !empty(cID)
        oAtt := TBIXMLAttrib():new()
        cID := substr(cID, rat("=", cID)+2)
        cID := left(cID, len(cID)-1)
        oAtt:lSet("id", cID)
      endif  
      oAux := aoNode:oAddChild(TBIXMLNode():New(cClose, cToken, oAtt))
      cToken := ""
      cClose := ""
      cID := ""
      oAtt := nil
    else
      cToken += substr(acExp, nInd, 1 )
    endif  
  next
    
return aoNode

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} dwDshDef
Retorna a definição de uma consulta (tabela ou gráfico) em XML usando o protocolo "TOTVS Dashboard"

@author		0548 - Alan Cândido
@version	P11 
@since		21/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
static function dwDshDef(acView, acuUserName, acPassword, acParmValue)
  local oConsulta, cType, aAux, nInd, nLen, oMakeExp
  local oXML, oXMLObj, oXMLDef
  local oCols, oData
  local oAlerts, oAlert
  local oFilters, oFilter, oAux
  local oTab, nId := 0
  local oUser
  local anDW := 0
  local aParms
   
  paramtype 0 var acView as character
  paramtype 1 var acuUserName as character
  paramtype 2 var acPassword as character
  paramtype 3 var acParmValue as character
  
  aParms := aBIToken(acParmValue, " ", .T.)
  For nInd := 1 to len(aParms)
  	If left(aParms[nInd], 3) == "dw="
  		anDW := nBIVal( strTran(aParms[nInd], "dw=", "") )
  	ElseIf left(aParms[nInd], 4) == "qry="
  		nId := nBIVal( strTran(aParms[nInd], "qry=", "") )
  	EndIf
  Next
  
  cType := iif(acView == "CROSSTABLE", "1", "2")
  
  oUser := TDWUser():New()
  If !oUser:Login(acuUserName, acPassword)
  	__MSG_ERROR := STR0006 //"Usuário ou senha inválidos"
  	return nil
  EndIf
  
  oSigaDW:DWList(.T.)
  oSigaDW:SelectDw( , anDW)
  oTab := oSigaDW:Consultas()
  
  if !oTab:seek(1, { nId })
    __MSG_ERROR := STR0007 //"Consulta não encontrada"
  	return NIL
  endif    

  If !oUser:GetQryAcessPerm(anDW, nId)
    __MSG_ERROR := STR0009 //"Usuário sem permissão de acesso"
	return nil
  EndIf
    
  if !isNull(_oConsulta)
    if !(_oConsulta:id() == nID .and. _oConsulta:_type() == val(cType))
      oConsulta := TConsulta():New(nID, val(cType))
    else
      oConsulta := _oConsulta
    endif  
  else
    oConsulta := TConsulta():New(nID, val(cType))
  endif
  
  oAttr := TBIXMLAttrib():new()
  oAttr:lSet("xmlns", 'http://www.w3schools.com')
  oAttr:lSet("xmlns:xsi", 'http://www.w3.org/2001/XMLSchema-instance')
  oAttr:lSet("xsi:schemaLocation", 'http://www.w3schools.com')
  
  oXML := TBIXMLNode():New("dashboard", , oAttr)
  oXMLObj := oXML:oAddChild(TBIXMLNode():New(iif(acView == "CROSSTABLE", "table", "graph")))

  oXMLDef := oXMLObj:oAddChild(TBIXMLNode():New("definition"))
  
  If acView == "GRAPHIC"
  	oXMLDef:oAddChild(TBIXMLNode():New("axistop")) //TODO: O que colocar
  	oXMLDef:oAddChild(TBIXMLNode():New("axisbottom")) //TODO: O que colocar
  	oXMLDef:oAddChild(TBIXMLNode():New("axisleft")) //TODO: O que colocar
  	oXMLDef:oAddChild(TBIXMLNode():New("axisright")) //TODO: O que colocar
  EndIf
  
  oXMLDef:oAddChild(TBIXMLNode():New("title", oConsulta:desc()))
  oXMLDef:oAddChild(TBIXMLNode():New("drilldown")) //TODO: O que colocar
  oXMLDef:oAddChild(TBIXMLNode():New("drillup")) //TODO: O que colocar
  oXMLDef:oAddChild(TBIXMLNode():New("pagenext")) //TODO: O que colocar
  oXMLDef:oAddChild(TBIXMLNode():New("pageprev")) //TODO: O que colocar
  oXMLDef:oAddChild(TBIXMLNode():New("refresh")) //TODO: O que colocar

  if acView == "CROSSTABLE"
    oCols := oXMLDef:oAddChild(TBIXMLNode():New("cols"))
    
    oAlerts := oXMLDef:oAddChild(TBIXMLNode():New("alerts"))
	if oConsulta:HaveAlert()
	    aAux := oConsulta:alerts(.t.) //TODO: Achar consulta com alertas
	    nLen := len(aAux)
	    for nInd := 1 to nLen
	      oAux := aAux[nInd]
	      oAlert := oAlerts:oAddChild(TBIXMLNode():New("alert"))
	      oAlert:oAddChild(TBIXMLNode():New("id", int2Hex(oAux:id(),4)))
	      oAlert:oAddChild(TBIXMLNode():New("desc", oAux:desc()))
	      oAlert:oAddChild(procExp(TBIXMLNode():New("expression"), oAux:ExpDsh()))
	      oAlert:oAddChild(TBIXMLNode():New("applied", iif(oAux:selected(), "true", "false")))
	      oAlert:oAddChild(TBIXMLNode():New("readonly", "true"))
	    next  
	endif
  else
    oCols := oXMLDef:oAddChild(TBIXMLNode():New("axises"))
  endif  

  oFilters := oXMLDef:oAddChild(TBIXMLNode():New("filters"))
  if oConsulta:HaveFilter()
    aAux := oConsulta:where(.t.) //TODO: Achar consulta com filtro
    nLen := len(aAux)
    for nInd := 1 to nLen
      oAux := aAux[nInd]
      oFilter := oFilters:oAddChild(TBIXMLNode():New("filter"))
      oFilter:oAddChild(TBIXMLNode():New("id", oAux:id()))
      oFilter:oAddChild(TBIXMLNode():New("desc", oAux:desc()))
      oFilter:oAddChild(procExp(TBIXMLNode():New("expression"), oAux:ExpDsh()))
      oFilter:oAddChild(TBIXMLNode():New("applied", iif(oAux:selected(), "true", "false")))
      oFilter:oAddChild(TBIXMLNode():New("readonly", "true"))
    next
  endif

  oData := oXMLObj:oAddChild(TBIXMLNode():New("data"))
              
  oMakeExp := TDW2Dsh():TDW2Dsh(oConsulta, oCols, oData)
  expDW2Dsh(oConsulta, oMakeExp)
  _oConsulta := oConsulta
  
return oXML:cXMLString(.t., "ISO-8859-1")


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} dwDshServices
Retorna a definição dos serviços disponíveis no SigaDW

@author		2481 - Paulo R Vieira
@version	P11 
@since		10/12/2009
@return		
/*/
//-------------------------------------------------------------------------------------
static function dwDshServices(acuUserName, acPassword)
	Local nInd, nInd2, nInd3, aAux
	Local cXML
	Local aServices := {}
	Local oUser := TDWUser():New()
	Local aOptTable := {}, aOptGraph := {}, aOptDim := {}
	
  	If !oUser:Login(acuUserName, acPassword)
  		__MSG_ERROR := STR0006 //"Usuário ou senha inválidos"
  		return nil
  	EndIf
  	
  	aAux := oSigaDW:DWList():Items()
  	//aAux[nInd, 1] = ID do DW
  	//aAux[nInd, 1] = Nome do DW
  	//aAux[nInd, 3] = Descrição do DW
  	For nInd := 1 to len(aAux)
  		If oUser:GetDwAcessPerm(aAux[nInd, 1])
  			oSigaDW:SelectDW(aAux[nInd, 2])
 			oTab := oSigaDW:Consultas()
  			oTab:seek(1)
			While !oTab:EoF()
				If oUser:GetQryAcessPerm(aAux[nInd, 1], oTab:value("id"))
					oCons := TConsulta():New(oTab:value("id"))
					If oCons:HaveTable()
						aAdd(aOptTable, { cBIStr(oTab:value("descricao")) + " [" +cBIStr(aAux[nInd, 3]) + "]", ;
								"dw="+cBIStr(aAux[nInd, 1])+" qry="+cBIStr(oTab:value("id")) })
					EndIf
					
					If oCons:HaveGraph()
						aAdd(aOptGraph, { cBIStr(oTab:value("descricao")) + " [" +cBIStr(aAux[nInd, 3]) + "]", ;
								"dw="+cBIStr(aAux[nInd, 1])+" qry="+cBIStr(oTab:value("id")) })
					EndIf
				EndIf
				oTab:_Next()
 			EndDo
 			
 			oTab := oSigaDW:Dimensao()
  			oTab:seek(1)
			While !oTab:EoF()
				aAdd(aOptDim, { cBIStr(oTab:value("descricao")) + " [" +cBIStr(aAux[nInd, 3]) + "]", ;
						"dw="+cBIStr(aAux[nInd, 1])+" dim="+cBIStr(oTab:value("id")) })
				oTab:_Next()
			EndDo
  		EndIf
  	Next
	
	aAux := {{"dwParms", STR0010, "String", "true", aOptTable}} //"Seleção de Data warehouse e Consulta"
	aAdd(aServices, { "CROSSTABLE", STR0011, "TABLE", aAux }) // "Consultas do tipo Tabela do SigaDW"
	
	aAux := {{"dwParms", STR0010, "String", "true", aOptGraph}} //"Seleção de Data warehouse e Consulta"
	aAdd(aServices, { "GRAPHIC", STR0012, "GRAPH", aAux }) //"Consultas do tipo Gráfico para o SigaDW"
	
//	aAux := {{"dwParms", STR0010, "String", "true", aOptDim}} //"Seleção de Data warehouse e Consulta"
//	aAdd(aServices, { "DIMENSION", STR0013, "TABLE", aAux }) //"Dimensões do SigaDW"
	
	cXML := "" +;
		'<?xml version="1.0" encoding="ISO-8859-1"?>' +CRLF+;
		'<dashboard xmlns="http://www.w3schools.com" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"' +CRLF+;
		'		xsi:schemaLocation="http://www.w3schools.com">' +CRLF+;
		'	<services>'+CRLF
	
	For nInd := 1 to len(aServices)
		cXML +=	'		<service>' +CRLF+;
				'			<name>' + aServices[nInd, 1] + '</name>' +CRLF+;
				'			<description>' + aServices[nInd, 2] + '</description>' +CRLF+;
				'	   		<type>' + aServices[nInd, 3] + '</type>' +CRLF+;
				'	   		<parameters>'+CRLF
		
		aAux := aServices[nInd, 4]
		For nInd2 := 1 to len(aAux)
			aSize(aAux[nInd2], 5)
			cXML += '	 		<parameter>'+CRLF+;
					'	  			<name>'+ aAux[nInd2, 1] +'</name>'+CRLF+;
					'	 			<description>'+ aAux[nInd2, 2] +'</description>'+CRLF+;
					'	 			<type>'+ aAux[nInd2, 3] +'</type>'+CRLF+;
					'	 			<required>'+ aAux[nInd2, 4] +'</required>'+CRLF+;
					'	  			<options>'+CRLF
			
			For nInd3 := 1 to len(aAux[nInd2, 5])
				cXML += '		 			<option>'+CRLF+;
						'						<label>' + aAux[nInd2, 5][nInd3, 1] +'</label>'+CRLF+;
						'						<value>' + aAux[nInd2, 5][nInd3, 2] +'</value>'+CRLF+;
						'		 			</option>'+CRLF
			Next
			
			cXML += '		 		</options>'+CRLF+;
					'	  		</parameter>'+CRLF
		Next
		
		cXML += '	 		</parameters>' +CRLF+;
				' 		</service>'+CRLF
	Next
	cXML += ''+;
		'		<genericServiceEntry>sigaDwDshService</genericServiceEntry>' +CRLF+;
		'	</services>'+CRLF+;
		'</dashboard>'+CRLF
	
return cXML

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getDwDashboardServices
Retorna a lista de serviços disponíveis no SigaDW para o Dashboard

@author		2481 - Paulo R Vieira
@version	P11 
@since		01/12/2009
@return		XML com os serviços
@parameter	Usuário e senha 
/*/
//-------------------------------------------------------------------------------------
function getDwDashboardServices(cXML)
	Local oXml, oDsh, cRet
	
	oXml := loadXML(cXML)
	If valType(oXml) == "O"
		oDsh		:= XmlChildEx(oXml, "_DASHBOARD")
		
		cRet := biRpcSrv("TDBSIGADW", "GETDSHSERVICES", {XmlChildEx(oDsh, "_USERNAME"):Text, XmlChildEx(oDsh, "_PASSWORD"):Text})
	EndIf
	
return showAnyError(cRet)


function sigaDwDshService(cXML)
	Local aParms, aParameters, nParms, nInd, oDsh, cRet, aOperations, nOpers, command
	
	oXml := loadXML(cXML)
	If valType(oXml) == "O"
		oDsh		:= XmlChildEx(oXml, "_DASHBOARD")
		aParms 		:= { XmlChildEx(oDsh, "_SERVICE"):Text, ;
							XmlChildEx(oDsh, "_USERNAME"):Text, ;
								XmlChildEx(oDsh, "_PASSWORD"):Text }
		aParameters := XmlChildEx(oDsh:_PARAMETERS,"_PARAMETER")
		aParameters := iif(valType(aParameters) == "O", {aParameters}, aParameters)
		nParms 		:= len(aParameters)
		For nInd := 1 to nParms
			aAdd(aParms, aParameters[nInd]:_Value:Text)
		Next
		
		aOperations := XmlChildEx(oDsh:_OPERATIONS, "_OPERATION")
		aOperations := iif(valType(aOperations) == "O", {aOperations}, aOperations)
		nOpers 		:= len(aOperations)
		For nInd := 1 to nOpers
			command := aOperations[nInd]:_Command:Text
			//aOperations[nInd]:_Id:Text //aOperations[nInd]:_Command:Text
			//aOperations[nInd]:_Type:Text //aOperations[nInd]:_Value:Text
			If command == "DSHBI->LOAD" .OR. command == "DSHBI->REFRESH"
				cRet := biRpcSrv("TDBSIGADW", "GETDSHDEF", aParms)
			ElseIf command == "DSHBI->ALTER_PROPS"
				// TODO
			ElseIf command == "DSHBI->ATTR_ALERT"
				// TODO
			ElseIf command == "DSHBI->ATTR_FILTER"
				// TODO
			ElseIf command == "DSHBI->PAGE_NEXT"
				// TODO
			ElseIf command == "DSHBI->PAGE_PREV"
				// TODO
			ElseIf command == "DSHBI->DRILL_DOWN"
				// TODO
			ElseIf command == "DSHBI->DRILL_UP"
				// TODO
			EndIf
		Next
	EndIf
	
return showAnyError(cRet)

static function showAnyError(cXml)
	
	Local oXml
	
	If ! empty(__MSG_ERROR)
		oAttr := TBIXMLAttrib():new()
		oAttr:lSet("xmlns", 'http://www.w3schools.com')
		oAttr:lSet("xmlns:xsi", 'http://www.w3.org/2001/XMLSchema-instance')
		oAttr:lSet("xsi:schemaLocation", 'http://www.w3schools.com')
  		oXml := TBIXMLNode():New("dashboard", , oAttr)
  
		oXml:oAddChild(TBIXMLNode():New("error", __MSG_ERROR))
		cXml := oXml:cXMLString(.t., "ISO-8859-1")
	EndIf
	
return cXml

static function loadXML(cXml)
	Local oXml, cError := cWarning := ""
	
	oXml := XmlParser(cXml, '_', @cError, @cWarning)
	If !empty(cError)
		__MSG_ERROR := STR0002 + " - " + cError
	ElseIf !empty(cWarning)
		__MSG_ERROR := STR0002 + " - " + cWarning
	ElseIf valType(oXml) == "U"
		__MSG_ERROR := STR0002 + " - " + STR0014 + cXml //"Não foi possível criar o Objeto XML. Verifique o XML: "
	EndIf
	
return oXml