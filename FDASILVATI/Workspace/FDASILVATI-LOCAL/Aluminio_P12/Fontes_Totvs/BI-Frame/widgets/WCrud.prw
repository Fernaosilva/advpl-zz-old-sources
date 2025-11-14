// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Widgets
// Fonte  : WCrud - Definição de 'widget' para operações de edição de dados (CRUD)
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido     | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} WCrud
Definição de 'widget' para operações de edição de dados (CRUD)

@author		0548 - Alan Cândido
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
extended widget WCrud
  
  method afterInit()

end extended widget WCrud

method afterInit() widget WCrud
  local oFieldsMap, oField
  local oView := ::getView()
	local nLen := 0
  local nInd := 0
	
  if oView:getAutoMap()
//    if isNull(::FWidMap)
//	    ::FWidMap := MVCWidgetsMap():MVCWidgetsMap( ::getController():getFieldsMap(), oView )
//	  endif  
		if ::getAutoShow()
			nLen := oWidMap:childCount()
			for nInd := 1 to nLen
				::FWidMap:childByPos(nInd):setParent( self )
			next
		endif
	endif

return

register extend widget WCrud
  
presentation widget

  begin layer

    begin layer bottom size 35
      add widget WPanelButton
    end layer

  end layer

end presentation

command doButton(event, alConf)

  if alConf
    ::dispatch(EV_SEND_DATA)
  else  
    ::dispatch(EV_CLOSE_VIEW, RC_CANCEL)
  endif

end command
  
command ncDataError(aoNotify)

  bifwMsgStop( aoNotify:getParam() )
  
end command

command ncDataOK(aoNotify)
  
  ::dispatch(EV_CLOSE_VIEW, RC_OK)
  
end command

end widget
