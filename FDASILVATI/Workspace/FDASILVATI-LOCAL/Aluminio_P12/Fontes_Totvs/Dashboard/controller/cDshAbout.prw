// ######################################################################################
// Projeto: DASHBOARD
// Modulo : Controller
// Fonte  : cDshAbout - Controle para apresentação de "Sobre..."
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "dshIncs.ch"

// ======================================================================================
// Definicao do controle About - About
// ======================================================================================
register controller dshAbout
	view DSHABOUT
	model DSHABOUT

command show()

	local oView := ::getPresentation()

	oView:activate()

end command
