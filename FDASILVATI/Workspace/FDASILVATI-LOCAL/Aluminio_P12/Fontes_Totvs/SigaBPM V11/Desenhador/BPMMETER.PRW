#INCLUDE "protheus.ch"
#INCLUDE "BPMMETER.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMMETER  บAutor  ณMarcello            บFecha ณ             บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Class BPMMeter 
	Data oPnlPrin
	Data oPnlMtr
	Data oPnlTit
	Data nMaxMtrs
	Data nBaseMtr
	Data aMeters
	
	Method New(oWnd,nMeters,cTexto,aTexto)
	Method Free()
	Method Inc(nMeter)
	Method ReSet(nMeter)
	Method Set(nValor,nMeter)
	Method DefTTL(nValor,nMeter)
	Method RetTTL(nMeter)
	Method AltTit(cTitulo)
	Method DefTitMtr(cTitulo,nMeter)
EndClass
/**/
Method New(oWnd,nMeters,cTexto,aTexto) Class BPMMeter
	Local oFtArial8B
	Local nEsq    := 0
	Local nTop    := 0
	Local nLar    := 248
	Local nAlt    := 100
	Local nG      := 0
	
	Default nMeters := 1
	Default cTexto  := STR0001
	Default aTexto  := {}
	
	If Empty(aTexto)
		aTexto := Array(nMeters)
		Afill(aTexto,"")
	Endif
	::nMaxMtrs := 10
	::nBaseMtr := Round(nLar / 8,0)
	::aMeters  := {}
	nMeters := Min(::nMaxMtrs,nMeters)
	nG := Len(aTexto)
	If nG < nMeters
		Asize(aTexto,nMeters)
		Afill(aTexto,"",nG+1)
	Endif
	nAlt := 10 + (25 * nMeters)
	nEsq := NoRound((oWnd:nClientWidth - nLar)/8,0)
	nTop := NoRound((oWnd:nClientHeight - nAlt)/8,0)
	oFtArial8B := TFont():New("Arial",,,,.T.,,,8,.F.,,,,,,,)
	::oPnlPrin := TPanel():New(nTop,nEsq,,oWnd,oFtArial8B,,,,RGB(95,95,95),nLar,nAlt,.F.,.F.)
		::oPnlTit  := TPanel():New(02,02,AllTrim(Substr(cTexto,1,50)),::oPnlPrin,oFtArial8B,.T.,,RGB(222,222,222),RGB(95,95,95),nLar-4,10,.F.,.F.)
		::oPnlMtr  := TPanel():New(11,01,,::oPnlPrin,oFtArial8B,,,,,nLar-2,(nAlt - 11 - 1),.F.,.F.)
	nLin := 02
	For nG := 1 To nMeters
		Aadd(::aMeters,Array(4))
		::aMeters[nG,2] := 0
		::aMeters[nG,3] := ::nBaseMtr
		::aMeters[nG,4] := TPanel():New(nLin,02,AllTrim(aTexto[nG]),::oPnlMtr,,,,,,nLar-8,20,.F.,.F.)
		::aMeters[nG,1] := TMeter():New(08,00,,::nBaseMtr,::aMeters[nG,4],nLar - 8,8,,.T.,,,.F.,,,,,)
		nLin += 25
	Next
Return(Self)
/**/
Method DefTitMtr(cTitulo,nMeter) Class BPMMeter
	Local lRet := .T.
	
	Default nMeter  := 1
	Default cTitulo := ""
	
	lRet := (nMeter <= Len(::aMeters))
	If lRet
		::aMeters[nMeter,4]:cCaption := AllTrim(cTitulo)
		ProcessMessages()
	Endif
Return(lRet)
/**/      
Method Free() Class BPMMeter
	Local nG := 0
	::oPnlPrin:Hide()
	::oPnlMtr:Hide()
	For nG := 1 To Len(::aMeters)
		::aMeters[nG,1] := Nil
		::aMeters[nG,4]:Free()
		::aMeters[nG,4] := Nil
	Next
	::aMeters := {}
	::oPnlMtr:Free()
	::oPnlMtr := Nil
	::oPnlPrin:Free()
	::oPnlPrin:=Nil
Return()
/**/
Method Set(nMeter,nValor) Class BPMMeter
	Local lRet := .T.
	
	Default nMeter := 1
	
	lRet := (nMeter <= Len(::aMeters) .And. nValor <= ::aMeters[nMeter,3])
	If lRet
		::aMeters[nMeter,1]:Set((nValor * ::nBaseMtr) / ::aMeters[nMeter,3])
		::aMeters[nMeter,2] := nValor
	Endif
Return(lRet)
/**/
Method Inc(nMeter) Class BPMMeter
	Local lRet := .T.
	Local nValor := 0
	
	Default nMeter := 1
	
	lRet := (nMeter <= Len(::aMeters))
	If lRet
		nValor := ::aMeters[nMeter,2]
		nValor++
		nValor := Min((::aMeters[nMeter,3]),nValor)
		::aMeters[nMeter,2] := nValor
		::aMeters[nMeter,1]:Set((nValor * ::nBaseMtr) / ::aMeters[nMeter,3])
		::aMeters[nMeter,1]:Refresh()
		ProcessMessages()
		If nValor == ::aMeters[nMeter,3]
			::aMeters[nMeter,1]:nTotal := ::aMeters[nMeter,3] + 1
			::aMeters[nMeter,1]:Set(::aMeters[nMeter,3] + 1)
		Endif
		ProcessMessages()
	Endif
Return(lRet)
/**/
Method ReSet(nMeter) Class BPMMeter
	Local lRet := .T.
	
	Default nMeter := 1
	
	lRet := (nMeter <= Len(::aMeters))
	If lRet
		::aMeters[nMeter,1]:Set(0)
		::aMeters[nMeter,2] := 0
	Endif
Return(lRet)
/**/
Method DefTTL(nValor,nMeter) Class BPMMeter
	Local lRet   := .T.
	Local nVlr := 0
	
	Default nMeter := 1
	
	lRet := (nMeter <= Len(::aMeters) .And. nValor > 0)
	If lRet
		nVlr := ::aMeters[nMeter,2]
		::ReSet(nMeter)
		::aMeters[nMeter,3] := nValor
		::Set(nMeter,nVlr)
		::aMeters[nMeter,1]:Refresh()
		ProcessMessages()
	Endif
Return(lRet)
/**/
Method RetTTL(nMeter) Class BPMMeter
	Local nRet := 0
	
	Default nMeter := 1
	
	If nMeter <= Len(::aMeters)
		nRet := ::aMeters[nMeter,3]
	Endif
Return(nRet)
/**/
Method AltTit(cTitulo) Class BPMMeter
	Default cTitulo := ""
	
	If !Empty(cTitulo)
		::oPnlTit:cCaption := AllTrim(cTitulo)
	Endif
Return()
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMPNLMSG บAutor  ณMarcello            บFecha ณ 11/06/2007  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณClasse para exibicao de um painel com uma mensagem e uma    บฑฑ
ฑฑบ          ณbarra de progresso.                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Class BPMPnlMsg
	Data oPnlMsg
	Data oMtrMsg
	Data oFtArial10B
	Data nValMtr
	Data nTotal
	Data nBaseMtr
	
	Method New(oWnd,cMsg)
	Method Free()
	Method Inc()
	Method TtlMtr(nValor)
	Method AltMsg(cMsg)
EndClass
/**/
Method New(oWnd,cMsg) Class BPMPnlMsg
	Default cMsg := STR0001 //"Aguarde..."
	
	::nBaseMtr := 0
	::oFtArial10B := TFont():New("Arial",,20,,.T.,,,10,.T.,,,,,,,)
	::oPnlMsg := TPanel():New(0,0,cMsg,oWnd,::oFtArial10B,.T.,,,,10,10,.F.,.F.)
	::oPnlMsg:Align := CONTROL_ALIGN_ALLCLIENT
	::oMtrMsg := TMeter():New(00,00,,100,::oPnlMsg,10,10,,.T.,,,.F.,,,,,)
	::oMtrMsg:Align := CONTROL_ALIGN_BOTTOM
	::oMtrMsg:nHeight := 20
	::oMtrMsg:Set(0)
	::nValMtr := 0
	ProcessMessages()
	::nBaseMtr := ::oMtrMsg:nWidth / 8
	::oMtrMsg:nTotal := ::nBaseMtr
	::nTotal  := ::nBaseMtr
Return()
/**/
Method Free() Class BPMPnlMsg
	::oMtrMsg:Free()
	::oPnlMsg:Free()
	::oFtArial10B := Nil
Return()
/**/
Method Inc() Class BPMPnlMsg
	::nValMtr++
	::nValMtr := Min(::nValMtr,::nTotal)
	::oMtrMsg:Set((::nValMtr * ::nBaseMtr) / ::nTotal)
	ProcessMessages()
Return()
/**/
Method TtlMtr(nValor) Class BPMPnlMsg
	If nValor > 0
		::nValMtr := 0
		::nTotal  := nValor
		::oMtrMsg:Set(0)
		ProcessMessages()
	Endif
Return()
/**/
Method AltMsg(cMsg) Class BPMPnlMsg
	Default cMsg := ::oPnlMsg:cCaption
	
	::oPnlMsg:cCaption := cMsg
Return()