// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Widgets
// Fonte	: WCustomPanel - Definição do widget para customização
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido     | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} WCustomPanel
Monta uma "toolbar" customizada

@author		0548 - Alan Cândido
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------

extended widget WCustomPanel

	method alignAll()
	method refreshAll()
	method renderAll()

end extended widget WCustomPanel


//-------------------------------------------------------------------------------------
method alignAll() widget WCustomPanel

	::getWidMap():getWidget("_PAN_BUTTONS"):getWidShow():applyAlign()

return


//-------------------------------------------------------------------------------------
method refreshAll() widget WCustomPanel

	::getWidMap():getWidget("_PAN_BUTTONS"):getWidShow():refresh()

return


//-------------------------------------------------------------------------------------
method renderAll() widget WCustomPanel

	::getWidMap():getWidget("_PAN_BUTTONS"):getWidShow():render()

return


//-------------------------------------------------------------------------------------
register extended widget WCustomPanel

	presentation widget
		align bottom
		dimension 1, 33
		add style "bi-buttonpane"
	
		add panel name _PAN_BUTTONS
			top 5
			bottom 5
			left 5
			right 5
			
		end panel
		
	end presentation

end widget