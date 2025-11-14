// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Widgets
// Fonte  : WBrowser - Definição de 'widget' para navegação de dados em "grid"
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido     | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} WBrowser
Definição de 'widget' para navegação de dados em "grid"

@author		0548 - Alan Cândido
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------

extended widget WBrowser
  data FDataGrid
  
  method afterInit()

end extended widget WBrowser

method afterInit() widget WBrowser
  local oFieldsMap, oField
  local oView := ::getView()
  local nLen, nInd, nColAlign
  local cCb
  
  ::FDataGrid := ::getWidget("_DATAGRID")

  ::addCapture( NC_NAVIGATION , {|notify, ctx| ctx:FDataGrid:setData(notify:getParam()) })

  if .t. //oView:getAutoMap() //TODO: Verificar como fazer o autoMap
    oFieldsMap := oView:getController():getFieldsMap()
    nLen := oFieldsMap:childCount()
    for nInd := 1 to nLen 
      oField := oFieldsMap:childByPos(nInd)
      if oField:getType() $ "DL"
        nColAlign := VW_GRDALIGN_CENTER
      elseif oField:getType() == "N"
        nColAlign := VW_GRDALIGN_RIGHT
      else
        nColAlign := VW_GRDALIGN_LEFT
      endif                        
      cCB := "{|nRow,aData| aData[nRow, " + bifwStr(nInd) + "] }"
      ::FDataGrid:addColumn( &(cCB), oField:getLabel(), iif( oField:getLen() > len(oField:getLabel()), oField:getLen(), len(oField:getLabel()) ), "", nColAlign, .f., oField:getType() ) 
    next
//    oWidgetsMap:getWidget("_TOPBAR"):setRowsPage(15) //TODO: definir constante e/ou configuração
  endif  

return

register extend widget WBrowser
  
presentation widget

  message NC_DATA_OK process ncDataOk
  message NC_DATA_ERROR process ncDataError
  message NC_CHANGE_DATA process ncDataChange
  
  begin layer
    begin layer top size 35
      add widget WNavigator
        align top

    end layer
    
    begin layer bottom size 35
      add widget WPanelButton
        align bottom
        on activate panButton(event)
    end layer

    begin layer center
      add grid name _DATAGRID
        align client
        on activate doActivate()
        add action EV_EDIT_RECORD icone "editable.png"
        add action EV_DELETE_RECORD icone "excluir.png"
    end layer
    
  end layer

end presentation

command doButton(event, alConf)

  if alConf
    presentation:dispatch(EV_SEND_DATA)
  else  
    presentation:dispatch(EV_CLOSE_VIEW, RC_CANCEL)
  endif

end command
  
command ncDataError(aoNotify)

  bifwMsgStop( aoNotify:getParam() )
  
end command

command ncDataChange(aoNotify)

  presentation:dispatch(EV_NAVIGATION, { DAO_FIRST, 0, 10 } ) //TODO: Posicionar no registro
  
end command

command ncDataOK(aoNotify)
  
  presentation:dispatch(EV_NAVIGATION, { DAO_FIRST, 0, 10 } ) //TODO: Posicionar no registro
//  presentation:dispatch(EV_CLOSE_VIEW, RC_OK)
  
end command

command doActivate()

  presentation:dispatch(EV_NAVIGATION, { DAO_FIRST, 0, 10 } )

end command

command panButton( oEvent )
  local oWidget := oEvent:getSourceObject()

  call eventButtons( { { "CLOSE", { |event, ctx| ctx:getPresentation():dispatch(EV_CLOSE_VIEW, RC_NO_PROCESS) } } } ) of oWidget
                      
end command

end widget