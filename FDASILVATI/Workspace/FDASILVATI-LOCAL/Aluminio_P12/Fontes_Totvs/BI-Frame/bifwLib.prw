// ######################################################################################
// Projeto: BI-FW - Framework para BI
// Modulo : Main
// Fonte  : bifwLib - Biblioteca com funções para uso genérico
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "bifwIncs.ch"

/*
--------------------------------------------------------------------------------------
Converte qualquer tipo de argumento para uma string
Arg: axValue -> qualquer tipo, valor a ser convertido em string
     alMacro -> logico, indica que o resultado poderá ser usado em macro(&)
Ret: cRet -> string, axValue convertido em string 
--------------------------------------------------------------------------------------
*/                                 
function bifwStr(axValue, alMacro, aaObjList)
	local cRet := ""
	local nInd
	local cValType := valType(axValue)
  
  //paramtype 0 var axValue
  paramtype 1 var alMacro as logical optional default .f.
	
	do case
		case cValType == "C" .or. cValType == "M"
			cRet := axValue
			if alMacro 
				if .not. (left(cRet, 1) $ "{'" +'"' .and. right(cRet, 1) $ "}'" +'"')
					if left(cRet, 4) != 'ctod'
						cRet := strTran(cRet, "'", "'+chr(39)+'")
						cRet := strTran(cRet, chr(13), "'+chr(13)+'")
						cRet := strTran(cRet, chr(10), "'+chr(10)+'")
						cRet := "'" + strTran(cRet, '"', "'+chr(34)+'") + "'"
					endif                                        
				endif
			endif
		case cValType == "N"
			cRet := allTrim(str(axValue))
		case cValType == "D"
			if alMacro 
				cRet := "stod(" + chr(34) + dtos(axValue) + chr(34) + ")"
			else
				cRet := dtos(axValue)
			endif
		case cValType == "L"
			if alMacro 
			  cRet := if(axValue, ".T.", ".F." )
			else  
			  cRet := if(axValue, "T", "F" )
			endif  
		case cValType == "A"
			if alMacro 
				cRet := "{"
				for nInd := 1 to len(axValue)
					cRet := cRet + bifwStr(axValue[nInd], alMacro, aaObjList) + iif(nInd = len(axValue), "", ",")
				next
				cRet := cRet + "}"
			else
				for nInd := 1 to len(axValue)
					cRet := cRet + bifwStr(axValue[nInd], alMacro, aaObjList) + CRLF
				next
			endif
		case cValType == "B"
		  if alMacro
			  cRet := getCbSource(axValue)
		  else
			  cRet := bifwStr(eval(axValue), alMacro, aaObjList)
			endif  
		case cValType == "O"                              
      		if axValue:serialize(aaObjList)
				cRet := "seekObj(l, '" + axValue:FInternalID + "')"
			else
			   cRet := "NIL"
			endif
		otherwise     
			if alMacro
				cRet := "NIL"
			else
				cRet := ""
			endif
	end
	
return cRet

/*-------------------------------------------------------------------------------------
@function bifwXMLEncode(cValue)
Converte blocos de texto em HTML "printável", trocando caractares especiais pelos seus
nomes html.
@param cValue - Valor a ser convertido
@return - Valor convertido.
--------------------------------------------------------------------------------------*/
function bifwXMLEncode(cValue)
	local cRet := cValue

	// XML tem somente 5 entidades predefinidas
	// Atenção:  &amp; deve ser o primeiro elemento deste vetor SEMPRE!!! 
	// No sistema só trabalha com aspas simples
	local aTable := { {"&", "&amp;"}, {"<", "&lt;"}, {">", "&gt;"}, {"'", "&apos;"}, {'"', "&quot;"} }

	aEval(aTable, { |x| cRet := strTran(cRet, x[1], x[2]) })

return cRet	

/*-------------------------------------------------------------------------------------
@function bifwChgFileExt(cValue)
Troca a extensão do nome do arquivo.
nomes html.
@param 
  acFilename, string, nome original do arquivo
  acNewExtension, string, nova extensão
@return
  string, nome do arquivo com a nova extesão.
--------------------------------------------------------------------------------------*/
function bifwChgFileExt(acFilename, acNewExtension)
  local cRet, nPos := 0

  paramtype 1 var acFilename as character
  paramtype 0 var acNewExtension as character

  cRet := allTrim(acFilename)

  if (nPos := at(".", cRet)) > 0
    cRet := left(cRet, nPos - 1 ) + acNewExtension
  else
    cRet += acNewExtension
  end

return cRet

/*-------------------------------------------------------------------------------------
@function bifwForceDir
Força a criação da estrurua de diretório.
nomes html.
@param 
  acDir, string, estrurura do diretório
@return
--------------------------------------------------------------------------------------*/
function bifwForceDir(acFilename)

return WFForceDir(acFilename)

/*
--------------------------------------------------------------------------------------
bifwConcatWSep
  Concatena uma lista de argumentos utilizando um separador
Arg: acSep -> string, valor do separador 
     axP? -> qualquer tipo, valor a ser concatenado (máximo 10)
Ret: cRet -> string, parametros concatenados com o separador entre eles
--------------------------------------------------------------------------------------
*/                                 
function bifwConcatWSep(acSep, ax1, ax2, ax3, ax4, ax5, ax6, ax7, ax8, ax9, axA, alMacro)
	local cRet := '', nInd
	default alMacro := .f.

  paramtype 0 var acSep as character
  
	if valType(ax1) == "A" .and. valType(ax2) == "U" 
		for nInd := 1 to len(ax1)
			if valType(ax1[nInd]) != "U"
				cRet += acSep + bifwStr(ax1[nInd], alMacro)
			endif
		next
		cRet := substr(cRet, len(acSep)+1)
	else
	  cRet := bifwConcatWSep(acSep, { ax1, ax2, ax3, ax4, ax5, ax6, ax7, ax8, ax9, axA }, , , , , , , , , alMacro)
	endif
	
return cRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} biFwDefPict
Devolve a máscara padrão de determinado tipo

@param     cFldType	Tipo do campo
@param     nFldLen	Tamanho do campo
@param     nFldDec	Número de casas decimais
@return    cPict	Máscara padrão
@author    0000 - BI TEAM            
@version   P11
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
function biFwDefPict( cFldType, nFldLen, nFldDec )
	local cPict := ""
	local cDecSep := "."

	paramtype 0 var cFldType	as character
	paramtype 1 var nFldLen		as numeric
	paramtype 2 var nFldDec		as numeric

	//TODO: Tratar demais tipos de campo
	do case 
		case cFldType == "N"
			if nFldLen > 0
				cPict = replicate( "9", nFldLen - nFldDec )
				
				if GetSrvProfString ( "RegionalLanguage", "" ) == "BRA"
					cPict := "@E " + cPict
					cDecSep := "."
				else
					cDecSep := ","
				endif
				
				if nFldDec > 0
					cPict += cDecSep + replicate( "9", nFldDec )
				endif
			endif
		case cFldType == "D"
			cPict := "@D"
	endcase
	
return cPict

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} biFwFldSize
Cálcula o tamanho de um campo em pixels

@param     cType	Tipo do campo
@param     nLen		Tamanho do campo
@param     nDec		Número de casas decimais
@param     cPict	Máscara
@param     lButton	Indica que existe um botão associado
@return    nSize	Tamanho calculado
@author    0000 - BI TEAM            
@version   P11
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
function biFwFldSize( cType, nLen, nDec, cPict, lButton )
	local nSize := 0 
	local nFator := 0
	local nExtra := 0

	paramtype 0 var cType	as character
	paramtype 1 var nLen	as numeric
	paramtype 2 var nDec	as numeric optional
	paramtype 3 var cPict	as character optional
	paramtype 4 var lButton	as logical optional

	default nDec := 0
	default cPict := ""
	default lButton := .F.

	if lButton  
		nExtra := VW_BUTTON_PIXEL
	endif

	do case
		case cType == "L"
			nFator := VW_FATOR_PIXEL_L

		case cType == "C"
			nFator := VW_FATOR_PIXEL_C

		case cType == "N"
			nFator := VW_FATOR_PIXEL_N

			if nDec > 0
				nExtra := VW_BUTTON_PIXEL
				
				nLen += 1
			endif
			
			cPict := ""

		case cType == "D"
			nFator := VW_FATOR_PIXEL_D
			nExtra := VW_BUTTON_PIXEL

		case cType == "M"
			cType := "C"
			nFator := VW_FATOR_PIXEL_M * VW_FATOR_PIXEL_C
			nLen := 1

		otherwise
			nFator := VW_FATOR_PIXEL_C
	endcase

	nSize := CalcFieldSize( cType, nLen * nFator, nDec, cPict, "" ) + nExtra

return nSize

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} bifwMsgStop
Apresenta um aviso ao usuário

@author    0000 - BI TEAM            
@version   P11
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
function bifwMsgStop(axText)
   local cText := ""

	cText := bifwDecodErr( axText )
	
	if wiIsWeb()
		wiAlert( cText )
	else
		msgStop( cText )
	endif

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} bifwMsgStop
Apresenta um aviso ao usuário

@author    0000 - BI TEAM            
@version   P11
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
function bifwDecodErr( axText )
	local cText := ""

	if valtype( axText ) == "A"
		aEval( axText, {|x| cText += iif( valtype(x)=="A", bifwDecodErr( x[2] ), bifwDecodErr( x ) ) } )
	else
		cText := axText + CRLF
	endif             
	
return cText


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} bifwTimeStamp()
Gera um 'timeStamp' no formato 'AADDDSSSSS', onde:
  AA - dois ultimos digitos do ano
  DDD - dia do ano (juliano)
  SSSSS - segundos decorridos deste as 00h00

@author    0548 - Alan Cândido
@version   P11
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
function bifwTimeStamp()
    
return right(strZero(year(date()),4),2) + strZero(date() - stod(str(year(date()),4)+"0101") + 1, 3) + strZero(seconds(),5)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} biExtPort
A partir de um endereço de servidor no formato 'server:port', devolve o nome do servidor e a porta.
Caso a porta não seja especifica, será devolvido 0

@author    0548 - Alan Cândido
@version   P11
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
function biExtPort(acFullServer, acServer, anPort)
   
  paramtype 0 var acFullServer as character

  anPort := at(":", acFullServer)
  if anPort > 0
    acServer := substr(acFullServer, 1, anPort - 1)
    anPort := val(substr(acFullServer, anPort+1))
  else
    acServer := acFullServer
  endif
  
return    

/*
--------------------------------------------------------------------------------------
Constroi codeblock para seleção, baseado em uma mascara com o formato
  <grupo>:<filtro>, p.e. TABLE:SA1*
Ret: bRet -> 
--------------------------------------------------------------------------------------
*/
function biCatMask(acMask, aaValid)
  local aParams, cBlock
  
	paramtype 0 var acMask as character default ""
	paramtype 1 var aaValid as array default {}
	
  aParams := dwToken(acMask, ":", .f.)
  aSize(aParams,2)
  
  if isNull(aParams[1])
    aParams[1] := ""
  elseif len(aaValid) > 0
    if ascan(aaValid, { |x| x == aParams[1] }) == 0
	    paramtype 0 var acMask as character message "Invalid group. Use one this " + biStr(aaValid, .t.)
    endif      
  endif  
  if isNull(aParams[2])
    aParams[2] := ""
  endif  
                     
  cBlock := "{|a, b| "
	if empty(aParams[1])
	  cBlock += " .t. .and. "
	else  
	  cBlock += " a == '" + aParams[1] + "' .and. "
	endif
  if left(aParams[2], 1) == "*" .and. right(acMask, 1) == "*"
	  cBlock += "'" + aParams[2] + "' $ b"
  elseif right(aParams[2], 1) == "*"
	  cBlock += "'" + aParams[2] + "' $ left(b, len(" + len(aParams[2]) + "))"
  elseif left(aParams[2], 1) == "*"
	  cBlock += "'" + aParams[2] + "' $ right(b, len(" + len(aParams[2]) + "))"
  elseif !empty(aParams[2])
	  cBlock += "'" + aParams[2] + "' == b"
  else 
	  cBlock += " .t."
  endif   
  cBlock += "}"
  
  cBlock := strtran(cBlock, "*", "")    	    

return &(cBlock)

/*
-----------------------------------------------------------------------
Cria e registra "campos" em HttpSession (somente objetos) para posterior
serialização pela função saveSession (bifwJobWeb.prw)
Args: acName -> string, nome da variavel
      axValue -> expressão, valor
Ret.: 
-----------------------------------------------------------------------
*/
function biSetSession(acName, axValue)
  private xValue
  
  if valType(axValue) == "O"
    if !(getClassName(axValue) == "ERRORCLASS")
      if isNull(HttpSession->ASession)
        HttpSession->ASession := {}
      endif
      acName := upper(acName)
  		if ascan(HttpSession->ASession, { |x| x == acName} ) == 0
	  		aAdd(HttpSession->ASession, acName)
  		endif
  	endif	
	endif	
  
  xValue := axValue
	&("HttpSession->"+acName+":=xValue")
	
return 

static _acTime := 0
function resetAcTime()
_acTime := 0
return
function getAcTime()

return _acTime

function bifwClassDataArr(aoObj, alIncValue)
  local nLen, nInd, aAux
  local nLen2, nInd2, aObjInfo := {}
  local cCode  := ""
  
	private _aObjInfo := aObjInfo
  private _aoObj := aoObj

  paramtype 0 var aoObj as object
  paramtype 1 var alIncValue as logical optional default .f.
    		
  nLen := len(aoObj:FClassesName)
	for nInd := 1 to nLen
	  if nInd == nLen
      oObj := aoObj
		else
			oObj := &(aoObj:FClassesName[nInd]+"():_new()")
		endif
		
		aAux := classDataArr(oObj)
		oObj := nil
			
		nLen2 := len(aAux)
		for nInd2 := 1 to nLen2
	    aAdd(aObjInfo, { aAux[nInd2, 1], nil, aAux[nInd2, 3] })
		  if alIncValue
				cCode += "_aObjInfo["+str(len(aObjInfo))+", 2] := _aoObj:"+aAux[nInd2, 1]+CRLF
		  endif  
		next

	next                   

  __runcb(__compstr(cCode))	
	
return aObjInfo

/*

*/

function biDump(axValue, acCaption)
  local aAux, nInd, nLen
  
  default acCaption := ""
  
  conout("<< biDump [" + acCaption +"] >> Type " + valType(axValue))
  
  aAux := bifwClassDataArr(axValue)
  nLen := len(aAux)
  for nInd := 1 to nLen
//    varInfo("", aAux[nInd])
  next
  
return