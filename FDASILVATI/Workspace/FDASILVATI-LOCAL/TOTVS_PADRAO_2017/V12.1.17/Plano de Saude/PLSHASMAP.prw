#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

#define HASH_BYPRAU  1 

STATIC __nTimeGLDAT	:= getNewPar("MV_PLTIGDA",10)
STATIC __lCtrGD		:= getNewPar("MV_PLGLDAT",.t.)
STATIC lHabThasMap 	:= !IsSrvUnix()
STATIC nTB5M_FUNNAM	:= 10

//Objetos THashMap para melhora de performance 
STATIC __oBHMPRE_AUT := nil

/*/{Protheus.doc} PLRetHash
//Carrega/inicializa o objeto HashMap solicitado
@author PLSTEAM
@since 19/10/2016
@version 1.0
@param nHashId, numerico, ID do Hash a ser retornado
@return tHashMap, objeto solicitado conforme ID.
/*/
function PLRetHash(nTp)

do case

	case nTp == HASH_BYPRAU
	
		if valType(__oBHMPRE_AUT) == "U"
			PLHashIni(@__oBHMPRE_AUT)
		endIf
		
		return __oBHMPRE_AUT
		
endCase
		
return() 

/*/{Protheus.doc} PLClearHM
@description Limpa obj's da memoria 
@author PLSTEAM
@since 10/08/2017
@version P12
@return nil
/*/
function PLClearHM(nTp)

do case
	
	case nTp == HASH_BYPRAU .and. valType(__oBHMPRE_AUT) <> "U"
	
		HMClean( __oBHMPRE_AUT )
		
		FreeObj( __oBHMPRE_AUT )
		
		__oBHMPRE_AUT := nil
			
endCase

return 

/*/{Protheus.doc} PLHashIni
Inicializa a variavel de controle de itens que ja foram auditados
@type function
@author PLSTEAM
@since 18/10/2016
/*/
function PLHashIni(xObj)

if lHabThasMap
	xObj := THashMap():New()
else
	xObj := {}
endIf

return

/*/{Protheus.doc} PLSetHash
//Alimenta o objeto HashMap (ou array caso o servidor for LINUX )
@author PLSTEAM
@since 20/10/2016
@version 1.0
@param xKey, caracter, Chave para guardar o conteudo a ser acessado posteriormente
@param xVarRet, caracter, Variavel onde sera armazenado o retorno
@param xObj, caracter, Objeto/Array pai
@return boolean, localizou o objeto no Hash solicitado?
/*/
function PLSetHash(xKey,xVarPut,xObj)
local nPos	:= 0
local lRet	:= .f.

if lHabThasMap
	lRet := xObj:set(xKey,xVarPut)
else
	lRet := .t.
	aadd(xObj,{xKey,xVarPut})
endIf

return lRet

/*/{Protheus.doc} PLGetHash
Retorna objeto Contido dentro de um HashMap (ou array caso o servidor for LINUX) e o transfere parauma variavel de referencia
@author PLSTEAM
@since 20/10/2016
@version 1.0
@param xKey, caracter, Chave para guardar o conteudo a ser acessado posteriormente
@param xVarRet, caracter, Variavel onde sera armazenado o retorno
@param xObj, caracter, Objeto/Array pai
@return boolean, localizou o objeto no Hash solicitado?
/*/
function PLGetHash(xKey,xVarRet,xObj)
local nPos	:= 0
local lRet	:= .f.
local cType	:= ''

if lHabThasMap .and. valType(xObj) == "O"

	lRet := xObj:get(xKey,xVarRet)

elseIf len(xObj) > 0 .and. ( lRet := ( nPos := aScan(xObj,{|x| x[1] == xKey} ) ) > 0 )
	
	if valType(xObj[nPos,2]) == "A"
		xVarRet := aClone(xObj[nPos,2])
	else
		xVarRet := xObj[nPos,2]
	endIf
	
endIf

cType := valType(xVarRet)

if cType == 'U' .or. ( cType == 'A' .and. len(xVarRet) == 0 )
	lRet := .f.
endIf

return lRet


/*/{Protheus.doc} PLSetGD
Seta matriz global data
@author PLSTEAM
@since 20/04/2018
@version 1.0
/*/
function PLSetGD(cUID, cHashCHV, aRet)
local cArrStr	:= ''
local nLenComp 	:= 0

if .F. //__lCtrGD Estava derrubando o server no ambiente do cliente(Rômulo identificou na CEMIG). Verificar a necessidade com o Alex.

	cUID := allTrim(cUID) + space( nTB5M_FUNNAM - len( allTrim(cUID) ) )
	
	B5M->(dbSetOrder(1))//B5M_FILIAL + B5M_FUNNAM + B5M_CHAVE
	if ! B5M->( msSeek( xFilial('B5M') + cUID + cHashCHV ))
		
		gzStrComp( array2Str(aRet, .f.), @cArrStr, @nLenComp )
		cArrStr	:= encode64(cArrStr)
		
		if nLenComp <= 1274
		
			B5M->( recLock('B5M', .t.) )
		
				B5M->B5M_FILIAL := xFilial('B5M')
				
				if B5M->(fieldpos("B5M_FUNNAM")) > 0
					B5M->B5M_FUNNAM := cUID
				endif
				
				if B5M->(fieldpos("B5M_DATA")) > 0
					B5M->B5M_DATA 	:= date()
				endif				
				
				if B5M->(fieldpos("B5M_HORA")) > 0
					B5M->B5M_HORA 	:= time()
				endif
				
				if B5M->(fieldpos("B5M_DAOBJ1")) > 0
					B5M->B5M_DAOBJ1 := subStr(cArrStr,0,254)
				endif
				
				if B5M->(fieldpos("B5M_DAOBJ2")) > 0
					B5M->B5M_DAOBJ2 := subStr(cArrStr,255,509)
				endif
				
				if B5M->(fieldpos("B5M_DAOBJ3")) > 0
					B5M->B5M_DAOBJ3 := subStr(cArrStr,510,764)
				endif
				
				if B5M->(fieldpos("B5M_DAOBJ4")) > 0
					B5M->B5M_DAOBJ4 := subStr(cArrStr,765,1019)
				endif
				
				if B5M->(fieldpos("B5M_DAOBJ5")) > 0
					B5M->B5M_DAOBJ5 := subStr(cArrStr,1020,1274)
				endif
		
				B5M->B5M_CHAVE 	:= cHashCHV
			B5M->(msUnLock())
			
		else
			FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01','Impossível compactar array' , 0, 0, {})
		endIf	
		
	endIf
		
endIf

return	

/*/{Protheus.doc} PLGetGD
Retorna matriz global data
@author PLSTEAM
@since 20/04/2018
@version 1.0
/*/
function PLGetGD(cUID, cHashCHV, aRet)
local aBkp 		:= aClone(aRet)
local cArrStr	:= ''
local cUnArrStr	:= ''
local lRet		:= .f.

if __lCtrGD

	cUID := allTrim(cUID) + space( nTB5M_FUNNAM - len( allTrim(cUID) ) )
	
	B5M->(dbSetOrder(1))//B5M_FILIAL + B5M_FUNNAM + B5M_CHAVE
	if B5M->( msSeek( xFilial('B5M') + cUID + cHashCHV ) )
		
		if ! PLClearGD()
			
			cArrStr	 := decode64( allTrim(B5M->B5M_DAOBJ1) + allTrim(B5M->B5M_DAOBJ2) + allTrim(B5M->B5M_DAOBJ3) + allTrim(B5M->B5M_DAOBJ4) + allTrim(B5M->B5M_DAOBJ5) )
			nLenComp := len( cArrStr )
		
			gzStrDecomp( cArrStr, nLenComp, @cUnArrStr )
			
			aRet := str2Array( cUnArrStr, .f. )
			
			if valType(aRet) != 'A'
				aRet := aClone(aBkp)
			else
				lRet := .t.	
			endIf
			
		endIf
		
	endIf
	
endIf		

return(lRet)

/*/{Protheus.doc} PLClearGD
Limpa Global Data
@author PLSTEAM
@since 20/04/2018
@version 1.0
/*/
function PLClearGD()
local nTDel := __nTimeGLDAT //Minutos
local cSQL	:= ''
local lRet	:= .f.

if __lCtrGD

	if B5M->(found()) .and. date() > B5M->B5M_DATA .or. ( date() == B5M->B5M_DATA .and. val(subStr(elapTime( B5M->B5M_HORA, time() ),4,2)) >= nTDel )    
		
		cSQL := " DELETE FROM " + retSQLName("B5M") + ' WHERE R_E_C_N_O_ = ' + allTrim(cValToChar(B5M->(recno()))) 
		
		lRet := .f.
		
		if TCSQLExec(cSql) < 0
    		FWLogMsg('ERROR',, 'SIGAPLS', funName(), '', '01', "TCSQLError() " + TCSQLError() , 0, 0, {})
    	else
    		lRet := .t.	
  		endIf
		
		if TCSQLExec(cSql) < 0

    		FWLogMsg('ERROR',, 'SIGAPLS', funName(), '', '01', "TCSQLError() " + TCSQLError() , 0, 0, {})

		else
			
			if allTrim( TCGetDB() ) == "ORACLE"
				TCSQLExec("COMMIT")
			endIf
			
			lRet := .t.
			
		endIf
			
	endIf
	
endIf	

return(lRet)