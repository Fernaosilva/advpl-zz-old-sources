// ######################################################################################
// Projeto: TOTVS Report
// Modulo : View
// Fonte  : vBDVr - Definição de views para BDV´s
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "rptIncs.ch"

// ======================================================================================
register view BDV

presentation default type dialog
  title "Banco de Dados Virtual"
  dimension 900, 550

  begin layer

    begin layer left size 0.30
      add presentation pnlTree
        align client
    end layer

    begin layer bottom size 35
      add widget WPanelButton
        on activate panButton(event)
    end layer
    
    begin layer center
      add presentation pnlForm
        align client
    end layer

  end layer

end presentation

presentation grid type dialog
   title "Banco de Dados Virtual"
   center screen
   dimension 600, 400
   
   begin layer 

     begin layer center
       add presentation pnlGrid
         align client
     end layer

   end layer

end presentation

presentation form type dialog
   title "Banco de Dados Virtual"
   center screen
   dimension 650, 600

   begin layer
              
     begin layer center
       add presentation pnlForm
         align client
     end layer

   end layer
     
end presentation

presentation lkBdvPai type lookup
   title "Busca - Banco de Dados Virtual"
   full screen 
   center screen
   dimension 650, 600

   begin layer
              
     begin layer center
       add tree 
         align client
           on activate loadBDV(event, .f.)
           on change changeNode(event, .f.)
     end layer

   end layer

end presentation

presentation pnlTree

   begin layer
              
     begin layer center
       add tree 
         align client
         on activate loadBDV(event, .T.)
         on change changeNode(event, .t.)
     end layer

   end layer
             
end presentation    

presentation pnlGrid automap

  add browser
/*
  show ID
  show TYPE
  show NAME
  show DESCR  
*/
//  ADDcOLUMN OU COISA SEMELHANTE
           
end presentation    

presentation pnlForm type crud automap
  layout default
    
end presentation

static function changeType(oEvent)
  local oView := oEvent:getView()
  local oWidMap := oView:getWidMap()
  local cValue := oEvent:getSourceObject():getValue()

  oWidMap:getWidget("MSigaSX"):setVisible(cValue == CON_MSIGA_SX)
  oWidMap:getWidget("MSigaDireto"):setVisible(cValue == CON_MSIGA_DIRETO)
  oWidMap:getWidget("DBAccess"):setVisible(cValue == CON_DBACCESS)
  oWidMap:getWidget("Arquivo"):setVisible(cValue == CON_FILE_SYSTEM)
  oWidMap:getWidget("UDF"):setVisible(cValue == CON_UDF)
  oWidMap:getWidget("WebService"):setVisible(cValue == CON_WEB_SERVICE)
  oWidMap:getWidget("TotvsReport"):setVisible(cValue == CON_TOTVS_REPORT)
 
return
                            
command panButton(oEvent)
  local oWidget := oEvent:getSourceObject()
  
  call addOperation("", "", { || }) of oWidget
  call addOperation("001", "Obter tabelas", { || ::getController():execCommand('doImpTables') }) of oWidget
  
return

command loadBDV(oEvent)
  local oController := ::getController()
  local oSrc := oEvent:getSourceObject()
  local aItems 
  
  oSrc:clearItems()
  oSrc:beginUpdate()
  aItems := call getRootBDV(oEvent) of ::getController()
  aEval(aItems, { |x| oSrc:addItem(x[1], x[2], x[3], x[4], x[5]) })
  oSrc:endUpdate()
  oSrc:setCurrentItem(aItems[1,1])

return  
  
command changeNode(oEvent, alTable)
  local aItems, xCurrentNode, oWidMap
  local oSrc := oEvent:getSourceObj()
  local oView := self
  local oWidMap := oView:getWidMap()

  if oEvent:getParam() == "_new"
    oForm := oWidMap:getWidget("BDV_pnlForm")
    if !isNull(oForm)
      oForm:setVisible(.f.)
    endif  
    oEvent:getSourceObject():dispatch(EV_NEW_RECORD)
  else            
    oView:notify(NC_STATUS_MSG, "Favor aguardar. Processando...")
    xCurrentNode := oEvent:getParam()
    if oSrc:getNeedProc(xCurrentNode)
      aItems := call getBDVList(oEvent) of ::getController()
      if len(aItems) > 0
        oSrc:beginUpdate()
        aEval(aItems, { |x| oSrc:addItem(x[1], x[2], x[3], x[4], x[5]) })
        if alTable
          aItems := call getTables(oEvent) of ::getController()
          aEval(aItems, { |x| oSrc:addItem(x[1], x[2], x[3], x[4], x[5]) })
        end
        oSrc:endUpdate()
      endif
      oSrc:setNeedProc(xCurrentNode, .F.)
    endif  
    oSrc:dispatch(EV_REFRESH, { oEvent:getParam() } )
    oForm := oWidMap:getWidget("BDV_pnlForm")
    if !isNull(oForm)
      oForm:setVisible(!(oEvent:getParam() == ID_ROOT_BDV))
      if oForm:getVisible()
        oForm:dispatch(EV_EDIT_RECORD)
      endif
    else
      oSrc:dispatch(EV_SET_LOOKUP, oEvent:getParam())  
    endif  
    oView:notify(NC_STATUS_MSG, "")
  endif
return

end view
