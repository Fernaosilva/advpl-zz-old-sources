// ######################################################################################
// Projeto: BI-FW - Framework para BI
// Modulo : Main
// Fonte  : bifwApp - Definição da classe de gerenciamento da aplicação
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "bifwIncs.ch"

#define AJUSTE_ALT   30
#define AJUSTE_LARG  30
#define AJUSTE_ESQ   45
#define AJUSTE_TOP   45

static _bifwAppMan
static _bifwGlobalObj

function biSetApp(aoApp)

  _bifwAppMan := aoApp

return

function biReset()
                     
  if !isNull(_bifwAppMan)  
//    _bifwGlobalObj := nil
    _bifwAppMan:reset()
  endif  

return

function biGetApp()

	if isNull(_bifwAppMan )
		if wiIsWeb() // ambiente Web
			_bifwAppMan := BIFWAppWeb():BIFWAppWeb()
		else
			_bifwAppMan := BIFWAppManager():BIFWAppManager()
		endif
//    _bifwAppMan:setTheme(WI_DEFAULT_THEME)
	endif

return _bifwAppMan

function biGetGlobalObj()  
	if isNull(_bifwGlobalObj)
		_bifwGlobalObj :={}
	endif
return _bifwGlobalObj

function biSetGlobalObj(axValue)
	_bifwGlobalObj := axValue
return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} biUID2Obj
Retorna referencia para objeto atraves do id unico

@author    1431 - BI Team
@version   P11
@since     08/01/2010
/*/
//-------------------------------------------------------------------------------------
function biUID2Obj(cUID) 
	local aList := biGetGlobalObj()
	local nPos  := 0
	local oRet  := nil             

	cUID := alltrim(cUID)
		
	nPos := aScan(aList, {|x| x[1] == cUID} )
	if nPos > 0
		oRet := aList[nPos][2]
	endif   
	
return oRet

function biGetModel(acModelName, acDAOAlias)
	local oAppMan := biGetApp()

return oAppMan:getModel(acModelName, acDAOAlias)

function biGetView(acViewName, aoOwner)
	local oAppMan := biGetApp()

return oAppMan:getView(acViewName, aoOwner)

function biDelView(aoView)
	local oAppMan := biGetApp()

return oAppMan:delView(aoView)

function biDelModel(aoModel)
	local oAppMan := biGetApp()

return oAppMan:delModel(aoModel)

function biGetPresentation(acPresentation, aoOwner)
	local oAppMan := biGetApp()

return oAppMan:getPresentation(acPresentation, aoOwner)

function biGetController(acControlName)
	local oAppMan := biGetApp()

return oAppMan:getController(acControlName)

function biNewPresentation(acName, acType, alAutoMap, alAutoShow, aoView)
	local oRet, cViewName := aoView:getName() + "_" + acName

	if isNull(acType) .or. empty(acType)
  		oRet := MVCPanel():MVCPanel(cViewName)
			oRet:setWithTagForm(.t.)
	elseif acType == "LOOKUP"
		oRet := MVCDlgLookup():MVCDlgLookup(cViewName)
	elseif left(acType, 6) == "DIALOG"
    if wiIsWeb()
		  oRet := MVCDialog():MVCDialog(cViewName)
		else
		  oRet := MVCDialogRmt():MVCDialogRmt(cViewName)
		endif
	  _oClient := oRet:getClient()
		oRet:setPopUp(!(right(acType, 8) == "NO POPUP"))
	elseif acType == "CRUD"
		oRet := MVCDlgCrud():MVCDlgCrud(cViewName)
  else

	endif

	oRet:setAutoShow(alAutoShow)
	oRet:setAutoMap(alAutoMap)
	oRet:setView(aoView)
	oRet:init()
  
return oRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIFWAppManager
Definição da classe de gerenciamento da aplicação.

@author		0548 - Alan Cândido
@version	P11
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class BIFWAppManager from BIFWObject
	data FDAOList
	data FViewList
	data FModelList
	data FControllerList
	data FTheme
	data FFreeList

	data FDBDefault
	data FDBMemory

  data Error       as property //object

	method BIFWAppManager() constructor
	method _endBIFWAppManager()
	method _new() constructor

	method getModel(acName, acDAOAlias)
	method delModel(aoModel)
	method getDAO(acName, acAlias)
	method delDAO(aoDAO)
	method getDBDefault()
	method getView(acName, aOwner)
	method delView(aoView)
	method getPresentation(acName, aOwner)
	method getController(acName)

	method loadCfg()                                       // Carga da configuração
	method saveCfg()                                       // Salva da configuração
	
	method getTop()
	method getHeight()
	method getWidth()
	method getLeft()
	method setTheme()                                      // Ajusta o tema visual da aplicação
	method getTheme()                                      // Recupera o tema visual da aplicação  
	method reload()	                   									   // Reload do formulário	
  method getErrorBlock()                                 // Propriedade ErrorBlock (code block)
  method mountError(alAviso)                             // Constroi mensagem de erro
  method getMsgError()                                   // Obtem a mensagem de erro
  method clearError()
  method reset()
  method addFree()
  method doFree()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIFWAppManager
Inicializa uma nova instancia.

@author    0548 - Alan Cândido
@version   P11
@since		 15/07/2009
@return    Instância do objeto
@sample

/*/
//-------------------------------------------------------------------------------------
method BIFWAppManager() class BIFWAppManager
       
//TODO: Devido ao processo de serialização, temos a necessidade de instanciar o objeto
//      mais de uma vez.
//	if valType(_bifwAppMan) == "O"
//		CLASSEXCEPTION BIFWAppManager MESSAGE "Classe já inicializada. Permitido somente uma instância. Utilize biGetAppManager() para recuperar a instância corrente."
//	endif

	::BIFWObject()
	aAdd(::FClassesName, "BIFWAPPMANAGER")

	::FDAOList := BIFWList():BIFWList()
	::FViewList := BIFWList():BIFWList()
	::FModelList := BIFWList():BIFWList()
	::FControllerList := BIFWList():BIFWList()

	::loadCfg()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endBIFWAppManager()
Finaliza a instancia.

@author    0548 - Alan Cândido
@version   P11
@since		 15/07/2009
@return
@paramater aoOwner, "dono" do objeto
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method _endBIFWAppManager()class BIFWAppManager

	release object ::FDAOList
	release object ::FModelList
	release object ::FControllerList

	release object ::FDBDefault
	release object ::FDBMemory

  ::_endBIFWObject()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getModel
Recupera a instancia de um modelo.

@author    0548 - Alan Cândido
@version   P11
@since		 15/07/2009
@return
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method getModel(acModelname, acDAOAlias) class BIFWAppManager
	local cModelname, oModel, cAlias, nPos, cCB, oDef

	paramtype 0 var acModelname as character
	paramtype 1 var acDAOAlias as character optional

	cModelname := upper(acModelname)
	cAlias := upper(iif(isNull(acDAOAlias), cModelname, acDAOAlias))

	nPos := ::FModelList:scan({ |x| x:getName() == cModelname .and. x:getAlias() == cAlias })
	
	if nPos == 0
		//TODO: Implementar o tratamento de derivação ou extensão
/*
		if findFunction("UM_" + cModelname)
			oModel := &("UM_" + cModelname+cAlias)
		elseif findFunction("XM_" + cModelname)
			oModel := &("XM_" + cModelname+cAlias)
		else
			oModel := &("_m"+cModelname+cAlias)
		endif
*/
		if empty(cAlias)
			cCB := "{|| _m"+cModelname+"():_m"+cModelname+"()}"
		else
			cCB := "{|| _m"+cModelname+"():_m"+cModelname+"('"+cAlias+"')}"
		endif
		oModel := eval(&(cCB))
		if !empty(cAlias)
			oModel:setAlias(cAlias)
		endif

		if oModel:isSingleton()
			::FModelList:addChild(oModel)
		endif
	else
		oModel := ::FModelList:childByPos(nPos)
	endif

  oModel:refresh()

return oModel

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} delModel
Remove a instancia de um modelo.

@author    0548 - Alan Cândido
@version   P11
@since		 15/07/2009
@return
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method delModel(aoModel) class BIFWAppManager

	paramtype 0 var aoModel as object

	nPos := ::FModelList:scan({ |x| x:getUID() == aoModel:getUID() })
	
	if nPos > 0               
    ::FModelList:removeChild(aoModel)
    aoModel:_end()
    aoModel := nil
	endif

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getDAO
Recupera a instancia de um DAO.

@author    0548 - Alan Cândido
@version   P11
@since		 15/07/2009
@return
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method getDAO(acDAOname, acAlias) class BIFWAppManager
	local cDAOname, oDAO, cAlias, nPos, cCB, oDef

	paramtype 0 var acDAOname as character
	paramtype 1 var acAlias as character optional default acDAOname

	cAlias := upper(acAlias)
	cDAOname := upper(acDAOname)
	nPos := ::FDAOList:scan({ |x| x:getAlias() == cAlias })

	if nPos == 0
		//TODO: Implementar o tratamento de derivação ou extensão
/*
		if findFunction("UM_" + cModelname)
			oModel := &("UM_" + cModelname+cAlias)
		elseif findFunction("XM_" + cModelname)
			oModel := &("XM_" + cModelname+cAlias)
		else
			oModel := &("_m"+cModelname+cAlias)
		endif
*/
		cCB := "{|| _d"+cDAOname+"():_d"+cDAOname+"('" + cAlias + "')}"
		oDAO := eval(&(cCB))

		::FDAOList:addChild(oDAO)
	else
		oDAO := ::FDAOList:childByPos(nPos)
	endif

	if !oDAO:isOpen()
		if oDAO:chkStruct()
			 oDAO:updStruct()
		endif
		oDAO:open()
	endif

return oDAO

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} delDAO
Remove a instancia de um DAO.

@author    0548 - Alan Cândido
@version   P11
@since		 15/07/2009
@return
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method delDAO(aoDAO) class BIFWAppManager

	paramtype 0 var aoDAO as object

	nPos := ::FDAOList:scan({ |x| x:getUID() == aoDAO:getUID() })

	if nPos > 0
		::FDAOList:removeChild(aoDAO)
		aoDAO:_end()
		aoDAO := nil
	endif

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getDBDefault
Recupera o banco de dados padrão

@author    0548 - Alan Cândido
@version   P11
@since		 15/07/2009
@return
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method getDBDefault(acType) class BIFWAppManager
	local oDB := nil
	local cConType, cServer, nPort, cDB, cAlias

	paramtype 0 var acType as character optional default ""

  acType := upper(acType)
  
	if acType == "MEMORY"
		if valType(::FDBMemory) == "U"
			::FDBMemory := TDBMemory():TDBMemory()
		endif
		oDB := ::FDBMemory
	elseif acType == "TABLE"
		if valType(::FDBDefault) == "U"
			cConType := loadTOPProp("CONTYPE", "TCPIP")
			cServer  := loadTOPProp("SERVER")
			nPort    := loadTOPProp("PORT", -1)
			cDB      := loadTOPProp("DATABASE")
			cAlias   := loadTOPProp("ALIAS")

			::FDBDefault := TDBTopConn():TDBTopConn(cConType, cServer, nPort, cDB, cAlias)
		endif
		oDB := ::FDBDefault
	else
	  nao_suportado()	
	endif

return oDB

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getView
Recupera a instancia de uma view.

@author    0548 - Alan Cândido
@version   P11
@since		 15/07/2009
@return
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method getView(acViewname, aoOwner) class BIFWAppManager
	local cViewname, oModel, cPresentation, oDef, bRun, cCB

	paramtype 0 var acViewname as character

	cViewname := upper(acViewname)
	nPos := at(":", cViewname)
	if nPos > 0
		cViewname := substr(cViewname, 1, nPos -1)
	endif

	cViewname := upper(cViewname)

	nPos := ::FViewList:scan({ |x| upper(x:getName()) == cViewname })
	if nPos == 0
 		cCB := "{|oController| _v"+cViewname+"():_v"+cViewname+"(oController)}"
		oView := eval(&(cCB), aoOwner)
		::FViewList:addChild(oView)
	else
		oView := ::FViewList:childByPos(nPos)
	endif

return oView

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} delView
Remove instancia de uma view.

@author    0548 - Alan Cândido
@version   P11
@since		 15/07/2009
@return
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method delView(aoView) class BIFWAppManager

	paramtype 0 var aoView as object

	nPos := ::FViewList:scan({ |x| upper(x:getUID()) == aoView:getUID() })
	if nPos > 0
		::FViewList:removeChild(aoView)
		aoView:_end()
		aoView := nil
	endif

return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getPresentation
Recupera a instancia de uma "Presentation".

@author    0548 - Alan Cândido
@version   P11
@since		 15/07/2009
@return
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method getPresentation(acViewname, aoOwner) class BIFWAppManager
	local cViewname, cPresentation, oView

	paramtype 0 var acViewname as character

	cViewname := upper(acViewname)
	nPos := at(":", cViewname)
	if nPos > 0
		cPresentation := substr(cViewname, nPos + 1)
		cViewname := substr(cViewname, 1, nPos -1)
	else
		cPresentation := "default"
	endif
           
  oView := ::getView(cViewName, aoOwner)

return oView:getPresentation(cPresentation)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getController
Recupera a instancia de um controle.

@author    0548 - Alan Cândido
@version   P11
@since		 15/07/2009
@return
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method getController(acControlName) class BIFWAppManager
	local cControlName, oControl, cCB

	paramtype 0 var acControlName as character

	cControlName := upper(acControlName)
	nPos := ::FControllerList:scan({ |x| upper(x:getName()) == cControlName })
	if nPos == 0
		if findFunction("UC" + cControlName)
			oControl := &("UC_" + cControlName+"()")
		elseif findFunction("XC_" + cControlName)
			oControl := &("Xc_" + cControlName+"()")
		else
			cCB := "{|| _c"+acControlName+"():_c"+acControlName+"()}"
			oControl := eval(&(cCB))
		endif

		::FControllerList:addChild(oControl)
	else
		oControl := ::FControllerList:childByPos(nPos)
	endif

return oControl

/*
--------------------------------------------------------------------------------------
Efetua a carga de configurações especificas
Arg:
Ret:
--------------------------------------------------------------------------------------
*/
method loadCfg() class BIFWAppManager

return

/*
--------------------------------------------------------------------------------------
Efetua a salva de configurações especificas
Arg:
Ret:
--------------------------------------------------------------------------------------
*/
method saveCfg() class BIFWAppManager

return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getTop
Retorna propriedade Top da janela principal

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method getTop() class BIFWAppManager     
	oApp:MainWnd:ReadClientCoors()
return oApp:MainWnd:nTop + AJUSTE_TOP


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getHeight
Retorna propriedade Height da janela principal

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method getHeight() class BIFWAppManager
	oMainWnd:ReadClientCoors()
return oMainWnd:nHeight - AJUSTE_ALT
                    

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getWidth
Retorna propriedade Width da janela principal

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method getWidth() class BIFWAppManager
	oMainWnd:ReadClientCoors()
return oMainWnd:nWidth - AJUSTE_LARG


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getLeft
Retorna propriedade Left da janela principal

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method getLeft() class BIFWAppManager
	oApp:MainWnd:ReadClientCoors()
return oApp:MainWnd:nLeft + AJUSTE_ESQ

/*
--------------------------------------------------------------------------------------
Leitura de propriedades para acesso a base TOP Connect padrão
Arg:
Ret:
--------------------------------------------------------------------------------------
*/
static function loadTopProp( acPropName, axDefault )
	local cProp 	:= upper( acPropName )
	local xRet		:= nil
	local aTopInfo	:= {}

	aTopInfo := FWGetTopInfo()

	do case
		case cProp == "CONTYPE"
			xRet := aTopInfo[2]
		case cProp == "SERVER"
			xRet := aTopInfo[1]
		case cProp == "PORT"
			xRet := aTopInfo[3]
		case cProp == "DATABASE"
			xRet := aTopInfo[4]
		case cProp == "ALIAS"
			xRet := aTopInfo[5]
		case cProp == "HASMAPPER"		
			xRet := aTopInfo[6]
		otherwise
			xRet := nil
	endcase
	
	if Empty( xRet ) .OR. isNull( xRet )
		xRet := axDefault
	endif 

return xRet

/*
--------------------------------------------------------------------------------------
Leitura de propriedades direto do INI
Arg:
Ret:
--------------------------------------------------------------------------------------
*/
static function loadIniProp(acSession, acPropName, acDefault)
	local cRet

	paramtype 0 var acSession as character
	paramtype 1 var acPropName as character
	paramtype 2 var acDefault as character optional

	cRet := GetPvProfString(acSession, acPropName, "*ERROR*", GetADV97() )
	if cRet == "*ERROR*"
		if !isNull(acDefault)
			cRet := acDefault
		endif
	endif

return cRet    


/*/{Protheus.doc} reload
Recarrega o formulario

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
method reload() class BIFWAppManager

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
method _new() class BIFWAppManager

return

/*
--------------------------------------------------------------------------------------
Propriedade Theme
--------------------------------------------------------------------------------------
*/
method setTheme(acValue) class BIFWAppManager
  
  if !(::FTheme == acValue)
    ::FTheme := acValue
    if findFunction(::FTheme + "Theme")
      &(::FTheme + "Theme()")
    endif
  endif
      
return 

method getTheme() class BIFWAppManager
    
return iif(isNull(HttpSession->WI_THEME), WI_DEFAULT_THEME, HttpSession->WI_THEME)

/*
--------------------------------------------------------------------------------------
Propriedade ErrorBlock
--------------------------------------------------------------------------------------
*/                                 
method getErrorBlock() class BIFWAppManager

return { |oE| _rmtError(oE) }

/*
--------------------------------------------------------------------------------------
Rotina de tratamento de erros
Arg: oE -> objeto, descrição do erro gerado 
Ret: 
--------------------------------------------------------------------------------------
*/
static __lastError
static __bError

function hookError(abError)

  if valType(abError) == "B"
    __bError := errorBlock(abError)
  else
    errorBlock(__bError)
    __bError := nil
  endif  

return
  
static function _rmtError(oE)
	local lAviso := .f., cTipoErro := "Error ", cMsg := ""
	local oWebApp := biGetApp()
	local lAviso2 := .f.

  __lastError	:= oE
  
  if valType(oWebApp) == "O"
	  oWebApp:clearError()
  	oWebApp:setError(oE)
	endif
		
	if oE:gencode > 0
		if oE:gencode == 34 // Data width error
			lAviso := .t.
			cTipoErro := "Warning "
			cMsg := str(oE:gencode,4,0) + " - " + oE:Description
		elseif oE:gencode == 60 // Erro levantado pelo aplicativo
			lAviso := .t.
			lAviso2:= .t.
		  if valType(oWebApp) == "O"
				cMsg := oWebApp:mountError(@lAviso2, .f.)
			else
				cMsg := str(oE:gencode,4,0) + " - " + oE:Description
			endif
			if left(cMsg, 1) == "#" //erro fatal
				cMsg := substr(cMsg, 2)
				oE:subCode := 0
			else
				oE:subCode := 100
			endif
			oE:Description := cMsg
		else
			cMsg := str(oE:gencode,4,0) + " - " + oE:Description
		endif
		
		if !lAviso
			CloseDB(.t.)
		endif
		
/*
		if !lAviso2
			conout(">> " + cTipoErro + " " + replicate("*",50), cMsg, "Called from ")
			while ProcName( nPilha ) <> ""
				conout("    " + ProcName(nPilha) + " line " + strZero(procLine(nPilha), 5))
				nPilha++
			end
			conout(replicate("*",61))
		endif
*/
	  if (oE:genCode <> 33) // .and. oE:gencode <> 60)
      erro_padrao() //eval(__bError, oE)
		endif
	else
		oE:Description := cMsg
    eval(__bError, oE)
	endif

return

/*
--------------------------------------------------------------------------------------
Limpa Error
--------------------------------------------------------------------------------------
*/
method clearError() class BIFWAppManager

  ::setError(nil)
  
return

/*
--------------------------------------------------------------------------------------
Propriedade Error
--------------------------------------------------------------------------------------
*/
method setError(aoError) class BIFWAppManager

  ::FError := aoError
  
return

method getError() class BIFWAppManager

return ::FError

/*
--------------------------------------------------------------------------------------
Monta a mensagem de erro conforme a estrutura passada
Arg: ??????
Ret: cRet -> string, mensagem montada
--------------------------------------------------------------------------------------
*/                                 
method mountError(alAviso) class BIFWAppManager
	local cRet := "", aErro := {}, aSol  := {}, nErro, nSol, cComp
	local lFatal := .f., oError := ::getError()
	local cError := allTrim(substr(oError:Description, 2, 4))
	default alHtml := .f. 
  	
	initListError(aErro, aSol)
	if !empty(cError)
		nErro := dwHex2Int(left(cError, 2))  
		nSol := dwHex2Int(right(cError, 2))

		if left(aErro[nErro],1) == "#"
			lFatal := .t.
			aErro[nErro] := substr(aErro[nErro],2)
		endif
		if nErro != 0
			alAviso := left(aErro[nErro],6) == "Warning:"
			cRet += "Error (" + left(cError, 2) + "-" + right(cError, 2) + ") "
			cRet += aErro[nErro] + CRLF
			if substr(cError, 6) != ""
				cRet += " " + substr(cError, 6) + CRLF
			endif
			if nSol != 0
				cRet += "Solution: " + aSol[nSol] + CRLF
			endif
			cComp := alltrim(substr(oError:Description, 6))
			if !empty(cComp)
			  cRet += "Others: " + cComp
			endif
		endif		                       
	endif		                       

return iif (lFatal, "#", "") + cRet 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} reset
Efetua os procedimentos de inicialização

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
method reset() class BIFWAppManager
    
	::FViewList:removeAll()
	::FModelList:removeAll()

  ::FDAOList:eval({ |x| x:close() })
  ::FDAOList:removeAll()

	::FControllerList:removeAll()

  if !isNull(::FDBDefault)
	  ::FDBDefault:close()
	endif  

  if !isNull(::FDBMemory)
	  ::FDBMemory:close()
	endif  

	::FDBDefault := nil
	::FDBMemory  := nil
	::FTheme     := ""

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addFree
Registra um objeto para posterior liberação

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
method addFree(aoObject) class BIFWAppManager
    
	if ascan(::FFreeList, { |x| x:getUID() == aoObject:getUID() }) == 0
	  aAdd(::FFreeList, aoObject)
	endif  

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doFree
Liberar os objetos registrados liberação

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
method doFree() class BIFWAppManager
  local nInd, nLen := iif(isArray(::FFreeList), len(::FFreeList), 0)
  
  for nInd := 1 to nLen
    ::FFreeList[nInd]:_end()
    ::FFreeList[nInd] := nil
  next
    
  ::FFreeList := {}
return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _BIFWAppManager()

	if .f.
		_BIFWAppManager()
	endif

return