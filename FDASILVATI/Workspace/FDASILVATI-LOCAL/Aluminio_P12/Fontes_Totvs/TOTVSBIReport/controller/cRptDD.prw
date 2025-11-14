// ######################################################################################
// Projeto: TOTVS Report
// Modulo : Controller
// Fonte  : cRPTDD - Controle para Dicionário de dados para Totvs Report
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "rptIncs.ch"

// ======================================================================================
register controller RPTDD
   model RPTDD
   view RPTDD
   wizard impTables
   config view

   property DB as object  //TODO: implementar getter e setter
  
config view

   lookup lkConnector using controller CONNECTOR:lookup()
   collection tableSrc using presentation tableSrc
   collection tableTarget using presentation tableTarget
   collection tables using controller TABLE:getGrid()

end config view

command impTables()
  local oView := ::getPresentation("impTables")
  
  oView:activate()

end command 

command loadCatalog(anIDConnector)
  local oView := ::getView()
  local oModel := ::getModel()
  local oConnDef := oModel:getModelByAlias("lkConnector")
  local aCatalog := {}
  local oDB := ::getPropValue("DB")

  if oConnDef:getByPk( { anIDConnector } )
    if !isNull(oDB) //TODO: Verificar se mudou
      oDB:close()
      release object oDB
    endif
    oDB := call getConnector() of oConnDef
    //TODO: Colocar tratamento de erro de conexão (tipo try..catch)
    oDB:getCatalog(aCatalog, ":"+alltrim(oView:getWidMap():getWidget("MASCARA"):getValue()))
    ::setPropValue("DB", oDB)
  else
    //TODO:Notificar erro  
  endif

end command return (aCatalog)

command loadFields(acTable, acType)
  local aFields := {}, oTable
  local oDB := ::getPropValue("DB")

  //TODO: Colocar tratamento de erro de conexão (tipo try..catch)
  oTable := IDAO():IDAO(oDB, "_" + acTable)
  oTable:setTablename(iif(!empty(acType), acType + ":", "") + acTable)
  
  if oTable:canOpen()
    if oTable:open()
      aFields := oTable:getStruct()
      oTable:close()
    endif  
  endif

end command return (aFields)

end controller
