// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Widgets
// Fonte	: WPanelButton - Definição do widget com botões padrão
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido     | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"
#include "bifWPnlBtn.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} WPanelButton
Monta uma "toolbar" de navegação

@author		0548 - Alan Cândido
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------

register widget WPanelButton

presentation widget
	align bottom
	dimension 1, 33
	add style "bi-buttonpane"

	before activate prepare()

	add panel 
		top 5
		bottom 5
		left 5
		right 5
		
		add button name _BT_CLOSE
			caption STR0001 //"Fechar"
			dimension 80, 1
			align right
			hide

		add panel name _BT_CLOSE_SPACE
			width 5
			align right
			hide
		end panel
	
		add button name _BT_NO
			caption STR0002 //"Não"
			dimension 80, 1
			align right
			hide

		add panel name _BT_NO_SPACE
			width 5
			align right
			hide
		end panel
	
		add button name _BT_YES
			caption STR0003 //"Sim"
			dimension 80, 1
			align right
			hide

		add panel name _BT_YES_SPACE
			width 5
			align right
			hide
		end panel
	
		add button name _BT_CANCEL
			caption STR0004 //"Cancelar"
			dimension 80, 1
			align right
			hide

		add panel name _BT_CANCEL_SPACE
			width 5
			align right
			hide
		end panel
	
		add button name _BT_OK
			caption STR0005 //"Ok"
			dimension 80, 1
			align right
			hide

		add panel name _BT_OK_SPACE
			width 5
			align right
			hide
		end panel
	
		add button name _BT_SAVE_ADD
			caption STR0006 //"Salvar e Novo"
			dimension 80, 1
			align right
			hide

		add panel name _BT_SAVE_ADD_SPACE
			width 5
			align right
			hide
		end panel
	
		add button name _BT_SAVE
			caption STR0007 //"Salvar"
			dimension 80, 1
			align right
			hide

		add panel name _BT_SAVE_SPACE
			width 5
			align right
			hide
		end panel
	
		add button name _BT_EDIT
			caption STR0008 //"Editar"
			dimension 80, 1
			align right
			hide

		add panel name _BT_EDIT_SPACE
			width 5
			align right
			hide
		end panel
	
		add button name _BT_DELETE
			caption STR0009 //"Exluir"
			dimension 80, 1
			align right
			hide
	
		add panel name _BT_DELETE_SPACE
			width 15
			align right
			hide
		end panel
	
		add button name _CMB_USR_OPER
			caption STR0010 //"Extras"
			dimension 80, 1
			align right
			hide

	end panel
	
end presentation

command eventButtons(aaEvents)
	local nInd, nLen, oButton, oView := ::getView(), oSpace
	local oWidMap := ::getWidMap()

	paramtype 0 var aaEvents as array

	nLen := len(aaEvents)
	for nInd := 1 to nLen
		oButton := oWidMap:getWidget("_BT_" + aaEvents[nInd,1])
		oSpace := oWidMap:getWidget("_BT_" + aaEvents[nInd,1] + "_SPACE")

		if !isNull(aaEvents[nInd,2])
			oButton:setVisible(.T.)
			oSpace:setVisible(.T.)
			
		  oButton:addEvent(EV_MOUSE_CLICK, aaEvents[nInd,2], oView)
      
			if len(aaEvents[nInd]) > 2
				if !isNull( aaEvents[nInd][3] )
					if aaEvents[nInd][3]
						oButton:addStyle("bi-button-default")
					endif
				endif
			endif
		else
			oButton:setVisible(.F.)
			oSpace:setVisible(.F.)
			oButton:removeStyle("bi-button-default")
		endif
	next

end command

command addOperation(acCode, acCaption, abEvent)
	local oWidget := ::getWidMap():getWidget("_CMB_USR_OPER")

	oWidget:addOperation(acCode, acCaption, abEvent)
	oWidget:setVisible(.t.)

end command

command doClose(event, anReturnCode)

	::dispatch(EV_CLOSE_VIEW, anReturnCode)

end command

command prepare(oEvent)
//	local oWidMap := ::getWidMap()

/*
	oWidMap:getWidget("_BT_NO"):setVisible(.f.)
	oWidMap:getWidget("_BT_YES"):setVisible(.f.)
	oWidMap:getWidget("_BT_CANCEL"):setVisible(.f.)
	oWidMap:getWidget("_BT_OK"):setVisible(.f.)
	oWidMap:getWidget("_BT_SAVE_ADD"):setVisible(.f.)
	oWidMap:getWidget("_BT_SAVE"):setVisible(.f.)
	oWidMap:getWidget("_BT_EDIT"):setVisible(.f.)
	oWidMap:getWidget("_BT_DELETE"):setVisible(.f.)
*/

end command

end widget