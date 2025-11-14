// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Widgets
// Fonte  : WConfirmation - Definição de 'widget' com botões OK/Cancel pré-definidos
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido     | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"
#include "bifWConfir.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} WConfirmation
Definição de 'widget' com botões OK/Cancel pré-definidos

@author		0548 - Alan Cândido
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
register widget WConfirmation
  
presentation widget

  message NC_DATA_OK process ncDataOk
  message NC_DATA_ERROR process ncDataError
  
  begin layer

    begin layer bottom size 23

      add button name btCancel
        caption STR0001 //"Cancelar"
        width 80
        align right
        on click doButton(event, .f.)

      add button name btOk
        caption STR0002 //"Ok"
        width 80
        align right
        on click doButton(event, .t.)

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

command ncDataOK(aoNotify)
  
  presentation:dispatch(EV_CLOSE_VIEW, RC_OK)
  
end command

end widget
