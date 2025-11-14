// ######################################################################################
// Projeto: TOTVS BI Security
// Modulo : View
// Fonte  : vSecSMTP
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 28.09.09 | 0000 - BI TEAM             | FNC 00000017644/2009
// --------------------------------------------------------------------------------------
#include "biSecIncs.ch"

// ======================================================================================
// view SECSMTP
// ======================================================================================

register view SECSMTP

  presentation form type dialog
    title "SMTP"
    center screen
    dimension 600, 400

    add presentation pnlform
      align client

    add widget WPanelButton
      align bottom
        on activate panButton(event)

  end presentation

  presentation pnlform automap
   
    settings of PASSWORD
      password

     hide ID

  end presentation

  command panButton( oEvent )
    local oWidget := oEvent:getSourceObject()
    local oView   := oEvent:getView()

    oWidget:eventButtons( { { "CANCEL", { |event, ctx| ctx:dispatch( EV_CLOSE_VIEW, RC_CANCEL ) } }, ;
                            { "SAVE"  , { |event, ctx| ctx:dispatch( EV_SAVE_DATA ) } } } )

    oView:addCapture( NC_DATA_ERROR , { |notify, ctx| ncDataError( notify, oView ) } )
//    oView:addCapture( NC_CHANGE_DATA, { |notify, ctx| ncDataChange( notify, oView ) } )
    oView:addCapture( NC_DATA_OK    , { |notify, ctx| ncDataOK( notify, oView ) } )

  end command

  command ncDataError( aoNotify, aoView )

    bifwMsgStop( aoNotify:getParam() )

  end command

  command ncDataChange( aoNotify, aoView )

    aoView:getWidMap():values2Widgets()
  
  end command

  command ncDataOK( aoNotify, aoView )

    aoView:dispatch( EV_CLOSE_VIEW, RC_OK )

  end command

end view