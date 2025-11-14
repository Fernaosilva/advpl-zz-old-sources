// ######################################################################################
// Projeto: TOTVS Report
// Modulo : Main
// Fonte  : rptLib - Funções de uso genérica do TOTVS Report
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "rptIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} rptModuleList
Retorna a lista de módulos da aplicação

@author		0548 - Alan Cândido
@version	P11 
@since		21/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
function rptModuleList()
  local aModules := {}
  local aModule, aItem 
  
  aModule := array(ML_SIZE_ITEM)
  aModule[ML_CAPTION] := "BDV"
  aModule[ML_ITEMS]   := array(ML_SIZE_ITEM)
  aAdd(aModules, aModule)

  aItem := aModule[ML_ITEMS]
  aItem[ML_CAPTION]   := "BDV"
  aItem[ML_ITEMS]     := getBDVItens()

  aModule := array(ML_SIZE_ITEM)
  aModule[ML_CAPTION] := "Segurança"
  aModule[ML_ITEMS]   := array(ML_SIZE_ITEM)
  aAdd(aModules, aModule)

  aItem := aModule[ML_ITEMS]
  aItem[ML_CAPTION]   := "Usuario"
  aItem[ML_ITEMS]     := getSECItens()

  aModule := array(ML_SIZE_ITEM)
  aModule[ML_CAPTION] := "Dashboard"
  aModule[ML_ITEMS]   := array(ML_SIZE_ITEM)
  aAdd(aModules, aModule)

  aItem := aModule[ML_ITEMS]
  aItem[ML_CAPTION]   := "Wizard"
  aItem[ML_ITEMS]     := getDSHItens()


  aModule := array(ML_SIZE_ITEM)
  aModule[ML_CAPTION] := "Ajuda"
  aModule[ML_ITEMS]   := array(ML_SIZE_ITEM)
  aAdd(aModules, aModule)

  aItem := aModule[ML_ITEMS]
  aItem[ML_CAPTION]   := "Ajuda"
  aItem[ML_ITEMS]     := getAjudaItens()

  
return aModules

static function getBDVItens()
  local aItems := {}
  local aItem
  
  aItem := array(ML_SIZE_ITEM)
  aItem[ML_CAPTION]    := "Conector"
  aItem[ML_CONTROLLER] := "connector:showGrid"
  aAdd(aItems, aItem)

  aItem := array(ML_SIZE_ITEM)
  aItem[ML_CAPTION]    := "BDV"
  aItem[ML_CONTROLLER] := "bdv:show"
  aAdd(aItems, aItem)

return aItems

static function getSECItens()
  local aItems := {}
  local aItem
  
  aItem := array(ML_SIZE_ITEM)
  aItem[ML_CAPTION]    := "Usuario"
  aItem[ML_CONTROLLER] := "secuser:grid"
  aAdd(aItems, aItem)

  aItem := array(ML_SIZE_ITEM)
  aItem[ML_CAPTION]    := "SMTP"
  aItem[ML_CONTROLLER] := "secsmtp:form"
  aAdd(aItems, aItem)

return aItems

static function getDSHItens()
  local aItems := {}
  local aItem
  
  aItem := array(ML_SIZE_ITEM)
  aItem[ML_CAPTION]    := "Conector (Wizard)"
  aItem[ML_CONTROLLER] := "connector:showWizard"
  aAdd(aItems, aItem)

  aItem := array(ML_SIZE_ITEM)
  aItem[ML_CAPTION]    := "Dashboard"
  aItem[ML_CONTROLLER] := "dshMain:dshMain"
  aAdd(aItems, aItem)

  aItem := array(ML_SIZE_ITEM)
  aItem[ML_CAPTION]    := "URL"
  aItem[ML_CONTROLLER] := "DshWidget:showUrl"
  aAdd(aItems, aItem)

return aItems

static function getAjudaItens()
  local aItems := {}
  local aItem
  
  aItem := array(ML_SIZE_ITEM)
  aItem[ML_CAPTION]    := "Sobre..."
  aItem[ML_CONTROLLER] := "about:show"
  aAdd(aItems, aItem)

  aItem := array(ML_SIZE_ITEM)
  aItem[ML_CAPTION]    := "Sobre (advAbout)"
  aItem[ML_CONTROLLER] := "advAbout()"
  aAdd(aItems, aItem)

return aItems