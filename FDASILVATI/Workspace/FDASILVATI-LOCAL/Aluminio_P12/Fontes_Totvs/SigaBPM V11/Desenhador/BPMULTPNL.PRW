#include "protheus.ch"

Class BPMMultPnl
	Data oPnlPrin
	Data oPnlScr
	Data oScrBtn
	Data oFnt
	Data oFntBld
	Data aPaineis
	Data nAtiva
	Data nCorPnl
	Data nCorBtn
	Data nCorFec
	Data nLarVis
	Data nPnlVis
	Data bTrocaPnl
	
	Method New(oWnd) CONSTRUCTOR
	Method Free()
	Method AdicPnl(cNome,cDesc,lBtnFec,nPosPnl)
	Method ApagaPnl(xPnl)
	Method ApagaTodos()
	Method AtivaPnl(xPnl)
	Method RetPnl(xPnl)
	Method RetNomePnl(xPnl)
	Method Hide(xPnl)
	Method Show(xPnl)
	Method AltDescPnl(xPnl,cDesc)
EndClass

Method New(oWnd) Class BPMMultPnl
	::oPnlPrin := TPanel():New(01,01,,oWnd,,,,,RGB(221,221,221),5,5,.T.,.T.)
	::oPnlPrin:Align := CONTROL_ALIGN_ALLCLIENT
	::oFnt    := TFont():New("Arial",,,,.F.,,,8,.F.,,,,,,,)
	::oFntBld := TFont():New("Arial",,,,.T.,,,8,.F.,,,,,,,)
	//
	::oPnlScr := TPanel():New(01,01,,::oPnlPrin,,,,,RGB(221,221,221),5,5,.T.,.T.)
	::oPnlScr:Align := CONTROL_ALIGN_TOP
	::oPnlScr:nHeight := 20
	::oScrBtn := TScrollBox():New(::oPnlScr,00,00,10,10,.F.,.T.,.T.)
	::oScrBtn:nStyle := 0
	::oScrBtn:Align := CONTROL_ALIGN_ALLCLIENT
	::oScrBtn:lVisible := .F.
	//
	::nAtiva    := 0
	::nLarVis   := 0
	::nPnlVis   := 0
	::aPaineis  := {}
	::bTrocaPnl := Nil
	::nCorBtn   := RGB(166,202,240)
	::nCorPnl   := RGB(221,221,221)
	::nCorFec   := RGB(95,95,95)
Return(Self)

Method Free() Class BPMMultPnl
	Local nG := 0
	
	For nG := Len(::aPaineis) To 1 Step -1
		::aPaineis[nG,2]:Free()
		::aPaineis[nG,2] := Nil
		::aPaineis[nG,3]:Free()
		::aPaineis[nG,3] := Nil
		If ::aPaineis[nG,4] <> Nil
			::aPaineis[nG,4]:Free()
			::aPaineis[nG,4] := Nil
		Endif
		Adel(::aPaineis,nG)
	Next
	::bTrocaPnl := Nil
	::aPaineis  := {}
	::nAtiva    := 0
	::nLarVis   := 0
	::nPnlVis   := 0
	::oFnt      := Nil
	::oFntBld   := Nil
	::oScrBtn:Free()
	::oScrBtn   := Nil
	::oPnlScr:Free()
	::oPnlScr   := Nil
	::oPnlPrin:Free()
	::oPnlPrin  := Nil
Return

Method AdicPnl(cNome,cDesc,lBtnFec,nPosPnl) Class BPMMultPnl
	Local oPnl
	Local oPnlBtn
	Local oBtn
	Local oBtnFch
	Local nG      := 0
	Local nCol    := 0
	Local nPan    := 0
	Local nLarPnl := 0
	Local nLenPnl := 0
	Local nLarg   := 0
	Local aTamFts := {}
	
	Default cDesc   := ""
	Default cNome   := ""
	Default lBtnFec := .F.
	Default nPosPnl := 0
	
	nPan:= Len(::aPaineis) + 1
	If Empty(cNome)
		cNome := "Pnl"+AllTrim(Str(nPan))
	Endif
	If Empty(cDesc)
		cDesc := cNome
	Endif
	cNome := Upper(Alltrim(cNome))
	cDesc := AllTrim(cDesc)
	::oScrBtn:lVisible := .T.
	::oScrBtn:nStyle := 0
	::oScrBtn:nHeight := 20
	nCol := Ascan(::aPaineis,{|apnl| apnl[1] == cNome})
	If nCol == 0
		nLarPnl := 0
		aTamFts := GetFontPixWidths("Arial",8,.T.,.F.,.F.)
		For nG := 1 To Len(cDesc)
			nLarPnl += aTamFts[Asc(Substr(cDesc,nG,1))]
		Next
		nLarPnl := Round(nLarPnl * .60,0)
		nCol  := 0
		nLarg := 0
		nLenPnl := Len(::aPaineis)
		If nPosPnl > nLenPnl
			nPosPnl := 0
		Endif
		If nPosPnl == 0
			For nG := 1 To nLenPnl
				nCol += ::aPaineis[nG,5]
				nLarg += ::aPaineis[nG,3]:nWidth
			Next
			Aadd(::aPaineis,{cNome,Nil,Nil,Nil,nLarPnl})
			nLenPnl++
		Else
			For nG := 1 To nPosPnl-1
				nCol += ::aPaineis[nG,5]
				nLarg += ::aPaineis[nG,3]:nWidth
			Next
			For nG := nPosPnl To nLenPnl
				nLarg += ::aPaineis[nG,3]:nWidth
			Next
			nLenPnl++
			Asize(::aPaineis,nLenPnl)                   
			Ains(::aPaineis,nPosPnl)
			::aPaineis[nPosPnl] := {cNome,Nil,Nil,Nil,nLarPnl}
			nLenPnl := nPosPnl
		Endif
		::aPaineis[nLenPnl,2] := TPanel():New(01,01,cNome,::oPnlPrin,,.T.,,,::nCorPnl,5,5,.T.,.T.)
		::aPaineis[nLenPnl,2]:Align := CONTROL_ALIGN_ALLCLIENT
		// Aba
		::aPaineis[nLenPnl,3] := ThButton():New(1,nCol,cDesc,::oScrBtn,{|o| ::AtivaPnl(o:cargo)},nLarPnl+5,16)
		::aPaineis[nLenPnl,3]:nClrPane := ::nCorBtn
		::aPaineis[nLenPnl,3]:nClrText := ::nCorFec
		::aPaineis[nLenPnl,3]:nHeight  := 16
		::aPaineis[nLenPnl,3]:Cargo    := cNome
		// Botao para fechar a aba
		If lBtnFec
			::aPaineis[nLenPnl,4] := TButton():New(2,nCol+nLarPnl+1,"x",::oScrBtn,{|o| ::ApagaPnl(o:cargo)},4,5,,,,.T.,,"",,,,)
			::aPaineis[nLenPnl,4]:nClrPane := ::nCorFec
			::aPaineis[nLenPnl,4]:nClrText := ::nCorBtn
			::aPaineis[nLenPnl,4]:Cargo    := cNome
		Endif
		::nPnlVis++
		::nLarVis += ::aPaineis[nLenPnl,3]:nWidth
		If ::nLarVis > ::oScrBtn:nWidth
			::oScrBtn:nHeight := 35
			::oScrBtn:nStyle  := 2
		Endif
		::aPaineis[nLenPnl,5] += 6
		If nPosPnl <> 0
			nPan  := nPosPnl
			nCol  := ::aPaineis[nPosPnl,3]:nLeft + ::aPaineis[nPosPnl,3]:nWidth + 2
			For nG := nPosPnl+1 To Len(::aPaineis)
				If ::aPaineis[nG,3]:lVisible
					If ::aPaineis[nG,4] <> Nil
						nLarg := ::aPaineis[nG,4]:nLeft - ::aPaineis[nG,3]:nLeft
						::aPaineis[nG,4]:nLeft := nCol + nLarg
						::aPaineis[nG,3]:nLeft := nCol
						nCol := ::aPaineis[nG,4]:nLeft + ::aPaineis[nG,4]:nWidth + 2
					Else
						::aPaineis[nG,3]:nLeft := nCol
						nCol += ::aPaineis[nG,3]:nWidth + 2
					Endif
				Endif
			Next
		Endif
		::AtivaPnl(nPan)
	Else
		nPan := 0
	Endif
Return(nPan)

Method ApagaPnl(xPnl) Class BPMMultPnl
	Local nG      := 0
	Local nColAnt := 0
	Local nDist   := 0
	Local nCol    := 0
	Local nPnl    := 0
	Local nLarg   := 0
	Local cNome   := ""
	Local lRet    := .F.
	Local aPnl    := {}
	
	Default xPnl := ::nAtiva
	
	If Valtype(xPnl) == "N"	
		If xPnl > Len(::aPaineis)
			nPnl := 0
		Else
			nPnl := xPnl
		Endif
	Else
		xPnl := Upper(AllTrim(xPnl))
		nPnl := Ascan(::aPaineis,{|apnl| apnl[1] == xPnl})
	Endif
	If nPnl > 0
		If ::nPnlVis > 0
			nG    := nPnl
			cNome := ""
			While nG > 1
				nG--
				If ::aPaineis[nG,3]:lVisible
					cNome := ::aPaineis[nG,1]
					nG := 0
				Endif
			Enddo
			If Empty(cNome)
				nG    := nPnl
				cNome := ""
				While nG < Len(::aPaineis)
					nG++
					If ::aPaineis[nG,3]:lVisible
						cNome := ::aPaineis[nG,1]
						nG := Len(::aPaineis)
					Endif
				Enddo
			Endif
		Endif
		nlarg := 0
		For nG := 1 To (nPnl - 1)
			nLarg += ::aPaineis[nG,3]:nWidth
		Next
		nColAnt := ::aPaineis[nPnl,3]:nLeft
		For nG := (nPnl + 1) To Len(::aPaineis)
			nLarg += ::aPaineis[nG,3]:nWidth
			If ::aPaineis[nG,4] <> Nil
				nDist := ::aPaineis[nG,4]:nLeft - ::aPaineis[nG,3]:nLeft
				::aPaineis[nG,4]:nLeft := nColAnt + nDist
				::aPaineis[nG,3]:nLeft := nColAnt
				nColAnt := ::aPaineis[nG,4]:nLeft + ::aPaineis[nG,4]:nWidth + 2
			Else
				::aPaineis[nG,3]:nLeft := nColAnt
				nColAnt += ::aPaineis[nG,3]:nWidth + 2
			Endif
		Next
		::nPnlVis--
		::nLarVis -= ::aPaineis[nPnl,3]:nWidth
		::aPaineis[nPnl,3]:lVisible := .F.
		::aPaineis[nPnl,3] := Nil
		::aPaineis[nPnl,2]:lVisible := .F.
		::aPaineis[nPnl,2] := Nil
		If ::aPaineis[nPnl,4] <> Nil
			::aPaineis[nPnl,4]:lVisible := .F.
			::aPaineis[nPnl,4] := Nil
		Endif
		Adel(::aPaineis,nPnl)
		Asize(::aPaineis,Len(::aPaineis)-1)
		If ::nPnlVis > 0
			If (nLarg <= ::oScrBtn:nClientWidth)
				::oScrBtn:nHeight := 20
				::oScrBtn:nStyle  := 0
				::oScrBtn:Align := CONTROL_ALIGN_BOTTOM
				::oScrBtn:Align := CONTROL_ALIGN_TOP
			Endif
			::AtivaPnl(cNome)
		Else
			::oScrBtn:nStyle  := 0
			::oScrBtn:nHeight := 20
			::oScrBtn:lVisible := .F.
		Endif
		lRet := .T.
	Endif
Return(lRet)

Method ApagaTodos() Class BPMMultPnl
	Local nG      := 0
	
	For nG := 1 To Len(::aPaineis)
		::aPaineis[nG,2]:Free()
		::aPaineis[nG,3]:Free()
		If ::aPaineis[nG,4] <> Nil
			::aPaineis[nG,4]:Free()
		Endif
		::aPaineis[nG,2] := Nil
		::aPaineis[nG,3] := Nil
		::aPaineis[nG,4] := Nil
	Next
	::aPaineis := {}
	::nAtiva   := 0
	::nPnlVis  := 0
	::nLarVis  := 0
	::oScrBtn:nStyle  := 0
	::oScrBtn:nHeight := 20
	::oScrBtn:lVisible := .F.
Return

Method AtivaPnl(xPnl) Class BPMMultPnl
	Local nPnl   := 0
	Local lRet   := .F.
	Local lTroca := .F.
	
	Default xPnl := ::nAtiva
	
	If Len(::aPaineis) > 0
		If Valtype(xPnl) == "N"
			If xPnl > Len(::aPaineis)
				nPnl := 0
			Else
				nPnl := xPnl
			Endif
		Else
			xPnl := Upper(AllTrim(xPnl))
			nPnl := Ascan(::aPaineis,{|apnl| apnl[1] == xPnl})
		Endif
		If nPnl > 0
			If ::aPaineis[nPnl,3]:lVisible 
				If nPnl <> ::nAtiva
					If ::nAtiva <> 0 .And. ::nAtiva <= Len(::aPaineis)
						::aPaineis[::nAtiva,2]:lVisible := .F.
						::aPaineis[::nAtiva,3]:nClrText := RGB(95,95,95)
						::aPaineis[::nAtiva,3]:oFont    := ::oFnt
					Endif
					lTroca := .T.
				Endif
				::nAtiva := nPnl
				::aPaineis[::nAtiva,2]:lVisible := .T.
				::aPaineis[::nAtiva,2]:SetFocus()
				::aPaineis[::nAtiva,3]:nClrText := RGB(000,000,000)
				::aPaineis[::nAtiva,3]:oFont    := ::oFntBld
				::aPaineis[::nAtiva,3]:SetFocus()
				If ::bTrocaPnl <> Nil
					Eval(::bTrocaPnl,::aPaineis[::nAtiva,1])
				Endif
				lRet := .T.
			Endif
		Endif
	Endif
Return(lRet)

Method AltDescPnl(xPnl,cDesc) Class BPMMultPnl
	Local nPnl    := 0
	Local nG      := 0
	Local nLarPnl := 0
	Local nLeft   := 0
	Local nDif    := 0
	Local cCargo  := ""
	Local lRet    := .F.
	Local aTamFts := {}
	
	Default xPnl  := ::nAtiva
	Default cDesc := ""
	
	If Len(::aPaineis) > 0
		If Valtype(xPnl) == "N"
			nPnl := Min(xPnl,Len(::aPaineis))
		Else
			xPnl := Upper(AllTrim(xPnl))
			nPnl := Ascan(::aPaineis,{|apnl| apnl[1] == xPnl})
		Endif
		If nPnl <> 0
			If !Empty(cDesc)
				::aPaineis[nPnl,2]:cCaption := cDesc
				aTamFts := GetFontPixWidths("Arial",8,.T.,.F.,.F.)
				For nG := 1 To Len(cDesc)
					nLarPnl += aTamFts[Asc(Substr(cDesc,nG,1))]
				Next
				nLarPnl := Round(nLarPnl * .60,0)
				nLarPnl := Min(nLarPnl,(::oPnlPrin:oParent:nWidth-10))
				::aPaineis[nPnl,5] := nLarPnl + 6
				nLeft  := ::aPaineis[nPnl,3]:nLeft
				cCargo := ::aPaineis[nPnl,3]:Cargo
				nDif   := ::aPaineis[nPnl,3]:nWidth
				nLeft := 0
				For nG := 1 To (nPnl-1)
					nLeft += ::aPaineis[nG,5]
				Next
				::aPaineis[nPnl,3]:Free()
				::aPaineis[nPnl,3] := Nil
				::aPaineis[nPnl,3] := ThButton():New(0,nLeft,cDesc,::oScrBtn,{|o| ::AtivaPnl(o:cargo)},nLarPnl+5,16)
				::aPaineis[nPnl,3]:nClrPane := ::nCorBtn
				::aPaineis[nPnl,3]:nClrText := ::nCorFec
				::aPaineis[nPnl,3]:nHeight  := 16
				::aPaineis[nPnl,3]:Cargo    := cCargo
				If ::aPaineis[nPnl,4] <> Nil
					::aPaineis[nPnl,4]:Free()
					::aPaineis[nPnl,4] := Nil
					::aPaineis[nPnl,4] := TButton():New(0,nLeft+nLarPnl+1,"x",::oScrBtn,{|o| ::ApagaPnl(o:cargo)},4,4,,,,.T.,,"",,,,)
					::aPaineis[nPnl,4]:nClrPane := ::nCorFec
					::aPaineis[nPnl,4]:nClrText := ::nCorBtn
					::aPaineis[nPnl,4]:Cargo    := cCargo
				Endif
				nLeft := ::aPaineis[nPnl,3]:nWidth - nDif
				For nDif := (nPnl+1) To Len(::aPaineis)
					::aPaineis[nDif,3]:nLeft += nLeft
					If ::aPaineis[nDif,4] <> Nil
						::aPaineis[nDif,4]:nLeft += nLeft
					Endif
				Next
			Endif
		Endif
	Endif
Return(lRet)

Method RetPnl(xPnl) Class BPMMultPnl
	Local oPnl := Nil
	Local nPos := 0
	
	Default xPnl := ::nAtiva
	
	If ValType(xPnl) == "N"
		If xPnl > 0 .And. xPnl <= Len(::aPaineis)
			nPos := xPnl
		Endif
	Else
		If !Empty(xPnl)
			xPnl := Upper(Alltrim(xPnl))
			nPos := Ascan(::aPaineis,{|apnl| apnl[1] == xPnl})
		Endif
	Endif
	If nPos <> 0
		oPnl := ::aPaineis[nPos,2]
	Endif
Return oPnl

Method RetNomePnl(xPnl) Class BPMMultPnl
	Local oPnl := Nil
	Local nPos := 0
	
	Default xPnl := ::nAtiva
	
	If ValType(xPnl) == "N"
		If xPnl > 0 .And. xPnl <= Len(::aPaineis)
			nPos := xPnl
		Endif
	Else
		If !Empty(xPnl)
			xPnl := Upper(Alltrim(xPnl))
			nPos := Ascan(::aPaineis,{|apnl| apnl[1] == xPnl})
		Endif
	Endif
	If nPos <> 0
		oPnl := ::aPaineis[nPos,1]
	Endif
Return oPnl

Method Hide(xPnl) Class BPMMultPnl
	Local oPnl    := Nil
	Local nPos    := 0
	Local nG      := 0
	Local nColAnt := 0
	Local nDist   := 0
	Local cNome   := ""
	
	If ValType(xPnl) == "N"
		If xPnl > 0 .And. xPnl <= Len(::aPaineis)
			nPos := xPnl
		Endif
	Else
		If !Empty(xPnl)
			xPnl := Upper(Alltrim(xPnl))
			nPos := Ascan(::aPaineis,{|apnl| apnl[1] == xPnl})
		Endif
	Endif
	If nPos <>0
		nG    := nPos
		cNome := ""
		While nG > 1
			nG--
			If ::aPaineis[nG,3]:lVisible
				cNome := ::aPaineis[nG,1]
				nG := 0
			Endif
		Enddo
		If Empty(cNome)
			nG    := nPos
			cNome := ""
			While nG < Len(::aPaineis)
				nG++
				If ::aPaineis[nG,3]:lVisible
					cNome := ::aPaineis[nG,1]
					nG := Len(::aPaineis)
				Endif
			Enddo
		Endif
		nColAnt := ::aPaineis[nPos,3]:nLeft
		For nG := (nPos + 1) To Len(::aPaineis)
			If ::aPaineis[nG,3]:lVisible
				If ::aPaineis[nG,4] <> Nil
					nDist := ::aPaineis[nG,4]:nLeft - ::aPaineis[nG,3]:nLeft
					::aPaineis[nG,4]:nLeft := nColAnt + nDist
					::aPaineis[nG,3]:nLeft := nColAnt
					nColAnt := ::aPaineis[nG,4]:nLeft + ::aPaineis[nG,4]:nWidth + 2
				Else
					::aPaineis[nG,3]:nLeft := nColAnt
					nColAnt += ::aPaineis[nG,3]:nWidth + 2
				Endif
			Endif
		Next
		::nPnlVis--
		::nLarVis -= ::aPaineis[nPos,3]:nWidth
		::aPaineis[nPos,2]:lVisible := .F.
		::aPaineis[nPos,3]:lVisible := .F.
		If ::aPaineis[nPos,4] <> Nil
			::aPaineis[nPos,4]:lVisible := .F.
		Endif
		If !Empty(cNome)
			::AtivaPnl(cNome)
		Endif
		If (::nLarVis <= ::oScrBtn:nClientWidth)
			::oScrBtn:nHeight := 20
			::oScrBtn:nStyle  := 0
			::oScrBtn:Align := CONTROL_ALIGN_BOTTOM
			::oScrBtn:Align := CONTROL_ALIGN_TOP
		Endif
	Endif
Return

Method Show(xPnl) Class BPMMultPnl
	Local oPnl    := Nil
	Local nPos    := 0
	Local nG      := 0
	Local nDist   := 0
	Local nColAnt := 0
	
	If ValType(xPnl) == "N"
		If xPnl > 0 .And. xPnl <= Len(::aPaineis)
			nPos := xPnl
		Endif
	Else
		If !Empty(xPnl)
			xPnl := Upper(Alltrim(xPnl))
			nPos := Ascan(::aPaineis,{|apnl| apnl[1] == xPnl})
		Endif
	Endif
	If nPos <>0
		::aPaineis[nPos,2]:lVisible := .T.
		::aPaineis[nPos,3]:lVisible := .T.
		If ::aPaineis[nPos,4] <> Nil
			::aPaineis[nPos,4]:lVisible := .T.
		Endif
		nColAnt  := ::aPaineis[nPos,3]:nLeft + ::aPaineis[nPos,3]:nWidth + 2
		For nG := nPos+1 To Len(::aPaineis)
			If ::aPaineis[nG,3]:lVisible
				If ::aPaineis[nG,4] <> Nil
					nDist := ::aPaineis[nG,4]:nLeft - ::aPaineis[nG,3]:nLeft
					::aPaineis[nG,4]:nLeft := nColAnt + nDist
					::aPaineis[nG,3]:nLeft := nColAnt
					nCol := ::aPaineis[nG,4]:nLeft + ::aPaineis[nG,4]:nWidth + 2
				Else
					::aPaineis[nG,3]:nLeft := nColAnt
					nColAnt += ::aPaineis[nG,3]:nWidth + 2
				Endif
			Endif
		Next
		::nPnlVis++
		::nLarVis += ::aPaineis[nPos,3]:nWidth
		If (::nLarVis <= ::oScrBtn:nClientWidth)
			::oScrBtn:nHeight := 35
			::oScrBtn:nStyle  := 2
			::oScrBtn:Align := CONTROL_ALIGN_BOTTOM
			::oScrBtn:Align := CONTROL_ALIGN_TOP
		Endif
		::AtivaPnl(nPos)
	Endif
Return oPnl