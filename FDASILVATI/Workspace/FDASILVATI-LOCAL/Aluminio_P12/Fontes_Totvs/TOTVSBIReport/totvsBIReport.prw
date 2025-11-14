// ######################################################################################
// Projeto: TOTVS Report
// Modulo : Main
// Fonte  : TOTVSBIReport - Programa principal
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "protheus.ch"
#include "rptIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} TOTVSBIReport
Gerencia a inicializa da aplicação TOTVSBIReport

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
main function TOTVSBIReport()
	local oRmtApp

  setFlatControls(.F.)

  MsApp():New(RPT_APP_NAME)
  //oApp:cInternet := Parameter01
  oApp:CreateEnv()
  oApp:bMainInit := {|| oApp:lFlat := .T.,;
                        ptSetTheme("MDI"),;
                        finalMessage(RPT_FULL_NAME),; 
                        oMainWnd:bValid := { || appBIStop() },;
                        iif(appBIOverture(), buildBIMenu(), final("Cancelado por solicitação do operador")) }
  oApp:bAppStart := {|| appBIStart() }
  oApp:lMenu := .F.
  oApp:lMenuBmp := .F.
  oApp:lShortCut := .F.
  oApp:lMessageBar := .T.
  oApp:lMainToolBar := .F.
  oApp:lIBrowser := .F.
  oApp:cModDesc	:= RPT_FULL_NAME
  oApp:cModulo	:= RPT_MODULE_NAME

	oRmtApp := biGetApp()
  hookError(oRmtApp:getErrorBlock())

  oApp:RunApp()

  hookError(nil)

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} appBIStart
Inicializa a aplicação

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
static function appBIStart()

  if oApp:oMDIMenu == NIL
	  oApp:oMDIMenu := TMenuBar():New(oMainWnd)
  else
	  oApp:oMDIMenu:Reset()
  endIf           

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} buildBIMenu
Inicializa a aplicação

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
static function buildBIMenu()
//  local oSecurity := biGetModel("SECURITY")
  local aModuleList
  local oMenu
  local nModules, nInd

  oApp:oMDIMenu:Reset()

// Define CSS da barra superior
/*
If cBuild >= "7.00.081216P-20090316"
  cStyleMenu := "QMenuBar{background-color:#ECE9D8;}"
	oApp:oMDIMenu:SetCSS( cStyleMenu )
endif
*/

  aModuleList := rptModuleList() //oSecurity:ModuleList(RPT_APP_ID)
  nModules := len(aModuleList)
  
  for nInd := 1 to nModules
    oMenu := TMenu():New(0,0,0,0,.T.,,oMainWnd)
    oApp:oMDIMenu:addItem(aModuleList[nInd, ML_CAPTION], oMenu, .T.)
    addBIMenuItem(oMenu, aModuleList[nInd, ML_ITEMS])
  next
    
Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addBIMenuItem
Inicializa a aplicação

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
static function addBIMenuItem(aoMenu, aaItem)
  local nInd, oMenu, nLen, bCode

  if valType(aaItem[ML_ITEMS]) == "A"
    nLen := len(aaItem[ML_ITEMS])
    for nInd := 1 to nLen
      aItem := aaItem[ML_ITEMS, nInd]
      if valType(aItem[ML_CONTROLLER]) == "C"
        bCode := &("{|| doBIMenuItem('" + aItem[ML_CONTROLLER] + "')}")
        oMenu := TMenuItem():New(oMainWnd, aItem[ML_CAPTION], aItem[ML_CAPTION], , , bCode,,,,,,,,,.T.)
      else
        oMenu := TMenuItem():New(oMainWnd, aItem[ML_CAPTION], aItem[ML_CAPTION], , , ,,,,,,,,,.T.)
        if valType(aItem[ML_ITEMS]) == "A"
          addBIMenuItem(oMenu, aItem[ML_ITEMS])
        endif  
      endif
      aoMenu:add(oMenu)
    next  
  endif        
  
return

*/
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} appBIStop
Finaliza a aplicação

@author   0548 - Alan Cândido
@version  P11 
@since    15/07/2009
@return   Lógico, indicando se a finalização foi normal ou não
/*/
//-------------------------------------------------------------------------------------
static function appBIStop()
  local lRet := canBIClose()

  if lRet
    final("Término normal")
  endif    
       
return lRet

*/
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} canBIClose
Solicita a confirma da finalização da aplicação

@author   0548 - Alan Cândido
@version  P11 
@since    15/07/2009
@return   Lógico, confirmando (.T.) a finalização ou não (.F.)
/*/
//-------------------------------------------------------------------------------------
static function canBIClose()

return msgYesNo("Deseja finalizar a aplicação?", "Confirma?")

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} appBIOverture()
Executa procedimentos de abertura da aplicação

@author   0548 - Alan Cândido
@version  P11 
@since    15/07/2009
@return   Lógico, indicando se pode (.T.) ou não (.F.) prossegguir com a execução
/*/
// --------------------------------------------------------------------------------
static function appBIOverture()
  local nRet, lEndApp := .F.

  nRet := call login() of biGetController("SECLOGIN")
  if nRet == RC_OK
    //TODO: efetivar login do usuário
  elseif nRet == RC_NO_PROCESS .or. nRet == RC_CANCEL
    lEndApp := .t.
  endif  
               
return !lEndApp

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doBIMenuItem
Executa o item de menu

@author   0548 - Alan Cândido
@version  P11 
@since    15/07/2009
@return   
/*/
// --------------------------------------------------------------------------------
function doBIMenuItem(acController)
  local cController := acController
  local cCommand := "start"
  local nPos, oController
  
  nPos := at(":", cController)
  if nPos > 0
    cCommand := substr(cController, nPos+1)
    cController := substr(cController, 1, nPos-1)
    oController := biGetController(cController)
    oController:execCommand(cCommand)
    oController := nil
  else
    &(cController)  
  endif   
return