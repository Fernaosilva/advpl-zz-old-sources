#INCLUDE "protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMBARBTN  บAutor  ณMarcello            บFecha ณ 26/12/2007  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณClasse para criacao de um barra de botoes no topo de janaleasบฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM                                                         บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Class BPMBarBtn
	Data cPos
	Data aBtns
	Data oBarBtn
	Data oBordaTopo
	Data oBordaEsq
	Data oBordaBase
	
	Method New(oWnd,cPos) Constructor
	Method Free()
	Method AddBtn()
End Class
/**/
Method New(oWnd,cPos) Class BPMBarBtn
	Default cPos := "T"

	::cPos  := cPos	
	::aBtns := {}
	::oBarBtn := TPanel():New(01,01,,oWnd,,,,,RGB(221,221,221),5,15,.F.,.F.)
	Do Case
		Case ::cPos == "T"		//topo
			::oBarBtn:Align := CONTROL_ALIGN_TOP
			::oBarBtn:nHeight := 25
		Case ::cPos == "B"		//base
			::oBarBtn:Align := CONTROL_ALIGN_BOTTOM
			::oBarBtn:nHeight := 25
		Case ::cPos == "E"		//esquerda
			::oBarBtn:Align := CONTROL_ALIGN_LEFT
			::oBarBtn:nWidth := 100
		Case ::cPos == "D"		//direita
			::oBarBtn:Align := CONTROL_ALIGN_RIGHT
			::oBarBtn:nWidth := 100
	EndCase
	::oBordaTopo:= TPanel():New(01,01,,::oBarBtn,,,,,RGB(221,221,221),2,2,.F.,.F.)
		::oBordaTopo:Align   := CONTROL_ALIGN_TOP
		::oBordaTopo:nHeight := 5
	::oBordaBase := TPanel():New(01,01,,::oBarBtn,,,,,RGB(221,221,221),2,2,.F.,.F.)
		::oBordaBase:Align   := CONTROL_ALIGN_BOTTOM
		::oBordaBase:nHeight := 5
	If ::cPos $ "T,B"
		::oBordaEsq:= TPanel():New(01,01,,::oBarBtn,,,,,RGB(221,221,221),2,2,.F.,.F.)
			::oBordaEsq:Align := CONTROL_ALIGN_LEFT
			::oBordaEsq:nWidth := 3
	Endif
Return()
/**/
Method Free() Class BPMBarBtn
	Local nBtns := 0
	
	For nBtns := 1 To Len(::aBtns)
		::aBtns[nBtns,1]:Free()
		::aBtns[nBtns,2]:Free()
	Next
	::aBtns := {}
	::aBtns := Nil
	::oBarBtn:Free()
	::oBordaTopo:Free()
	::BordaEsq:Free()
	::oBordaBase:Free()
Return()
/**/
Method AddBtn(cTitulo,cComent,bAcao) Class BPMBarBtn
	Local nBtn    := 0
	Local nTam    := 0
	Local aTamFts := {}
	Local oFtArial8
	
	Default bAcao   := {|| }
	Default cComent := ""
	Default cTitulo := ""
	
	oFtArial8 := TFont():New("Arial",,,,.F.,,,8,.F.,,,,,,,)
	aTamFts   := GetFontPixWidths("Arial",8,.F.,.F.,.F.)
	nTam := 0
	nTam := Len(cTitulo) * aTamFts[Asc("W")]
	nTam := nTam/2.5 + 5
	Aadd(::aBtns,{})
	nBtn := Len(::aBtns)
	Aadd(::aBtns[nBtn],TButton():New(00,00,cTitulo,::oBarBtn,bAcao,nTam,08,,,,.T.,,cComent,,,,))
		If ::cPos $ "T,B"
			::aBtns[nBtn,1]:Align := CONTROL_ALIGN_LEFT
		Else
			::aBtns[nBtn,1]:Align := CONTROL_ALIGN_TOP
		Endif
	Aadd(::aBtns[nBtn],TPanel():New(00,00,,::oBarBtn,,,,,RGB(221,221,221),2,2,.F.,.F.))
		If ::cPos $ "T,B"
			::aBtns[nBtn,2]:Align := CONTROL_ALIGN_LEFT
			::aBtns[nBtn,2]:nWidth := 3
		Else
			::aBtns[nBtn,2]:Align := CONTROL_ALIGN_TOP
			::aBtns[nBtn,2]:nHeight := 3
		Endif
Return(::aBtns[nBtn,1])