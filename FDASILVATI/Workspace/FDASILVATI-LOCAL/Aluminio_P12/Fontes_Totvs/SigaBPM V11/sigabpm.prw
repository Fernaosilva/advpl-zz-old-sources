#INCLUDE "protheus.ch"

/* Menu ----------------------------------------------- */
Class BarraMenu
	data brmnu_cor
	data brmnu_col
	data brmnu_altbt
	data oBar
	/**/
	method new(oWnd,nLar,nAlt,nCor) CONSTRUCTOR
	method additem(cTxt,nLar,bAcao)
	method free()
EndClass

Method new(oWnd,nLar,nAlt,nCor) Class BarraMenu
	Default nLar := oWnd:nWidth - 4
	Default nAlt := 10
	Default nCor := CLR_WHITE
	
	::oBar        := TPanel():New(1,1,"",oWnd,,,,,nCor,nLar,nAlt,.F.,.T.)
	::brmnu_col   := 1
	::brmnu_altbt := nAlt - 2
	::brmnu_cor   := nCor
Return ::oBar

Method additem(cTxt,nLar,bAcao) Class BarraMenu
	Local oBtnProc
	
	Default cTxt := "Botao"
	Default nLar := 20
	Default bAcao:= {||}
	
	oBtnProc := ThButton():New(1,::brmnu_col,cTxt,::oBar,bAcao,nLar,::brmnu_altbt)
	oBtnProc:nClrPane := ::brmnu_cor
	::brmnu_col += (nLar + 2)
Return

Method free() Class BarraMenu
	::oBar:End()
Return
/* Menu ----------------------------------------------- */