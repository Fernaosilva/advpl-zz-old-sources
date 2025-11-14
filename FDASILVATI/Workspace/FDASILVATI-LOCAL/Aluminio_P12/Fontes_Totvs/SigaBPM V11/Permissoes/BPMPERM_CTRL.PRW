#INCLUDE "protheus.ch"
#INCLUDE "bpmperm_ctrl.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BPMPERMCTRLºAutor  ³Marcello            ºFecha ³ 28/06/2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para manutencao dos controles que as rotinas do BPM   º±±
±±º          ³terao                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ BPM                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function BPMPermCtrl()
	Local oDlg
	Local oBrwCtrl
	Local oBarBtn
	Local oBtnAlt
	Local oBtnSai
	Local nColBtn   := 2
	Local nPassoBtn := 35
	Local nG        := 0
	Local aGrps     := {}
	Local lAcesso   := .F.
	Local aScrRes := {}	

	lAcesso := (__cUserID == "000000")
	If !lAcesso
		PswOrder(1)
		PswSeek(__cUserID,.T.)
		aGrps := PswRet(1)[1,10]
		lAcesso := (Ascan(aGrps,"000000") > 0)
	Endif
	If lAcesso
		BPMCriaSX5()
		IPM->(DbGoTop())
		aScrRes := MsAdvSize(,.F.,400)
		oDlg:=TDialog():New(aScrRes[7],0,aScrRes[6],aScrRes[5],STR0001,,,,,,,,,.T.,,,,,) //"BPM - Controles"
			oBrwCtrl := BPMCtrl():New(oDlg)
			oBarBtn := TPanel():New(01,01,,oDlg,,,,,RGB(221,221,221),5,10,.F.,.F.)
				oBarBtn:Align   := CONTROL_ALIGN_BOTTOM
				oBarBtn:nHeight := 25
				/*Descomentar a linha abaixo se for necessário permitir alteração nas pemissões de controles*/
				//oBtnAlt := TButton():New(03,nColBtn+(nPassoBtn * nG++),STR0002,oBarBtn,{|| oBrwCtrl:AltCtrl()},30,08,,,,.T.,,"",,,,)	//"Alterar"
				oBtnSai := TButton():New(03,nColBtn+(nPassoBtn * nG++),STR0003,oBarBtn,{|| oBrwCtrl:Free(),oDlg:End()},30,08,,,,.T.,,"",,,,)	//"Encerrar"
	 		oDlg:bInit := {|| oBrwCtrl:Refresh()}
		oDlg:Activate()
	Else
		MsgStop(STR0004,STR0005)		//"Usuário sem permissão para acessar esta rotina.","Sem acesso"
	Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BPMCTRL   ºAutor  ³Marcello            ºFecha ³ 28/06/2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Classe para manutencao dos controles sobre as acoes dos     º±±
±±º          ³objetos do BPM.                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ BPM - Controles                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Class BPMCtrl
	Data oBrw
	Data oCtrls
	Data oChk
	Data oNChk
	Data aCtrls
	Data aObjs
	
	Method New(oWnd) Constructor
	Method Free()
	Method AltCtrl()
	Method VisCtrl()
	Method Refresh()
	Method AdicCol()
EndClass

Method New(oWnd) Class BPMCtrl
	Local aCtrs := {}
	Local nG    := 0 
	
	::oChk    := LoadBitmap(GetResources(),"wfchk")
	::oNChk   := LoadBitmap(GetResources(),"wfunchk")
	::oCtrls := BPMCtrls():New()
	::aObjs  := BPMObjetos()
	aCtrl := ::oCtrls:RetCtrls("COD")
	::aCtrls := {}
	For nG := 1 To Len(aCtrl)
		Aadd(::aCtrls,{"",aCtrl[nG]})
	Next
	aCtrl    := ::oCtrls:RetCtrls()
	For nG := 1 To Len(aCtrl)
		::aCtrls[nG,1] := aCtrl[nG]
	Next
	IPM->(DbGoTop())
	::oBrw := TCBrowse():New(0,0,100,100,,,,oWnd,,,,,,,,,,,,,,.T.,,,,.T.,)
		::oBrw:AddColumn(TCColumn():New(RetTitle("IPM_ID"),{|| ::aObjs[::oBrw:nAt]:cID},,,,,50,.F.,.F.,,,,,))
		For nG := 1 To Len(aCtrl)
			::oBrw:AddColumn(::AdicCol(nG))
		Next
		::oBrw:AddColumn(TCColumn():New(RetTitle("IPM_DESC"),{|| ::aObjs[::oBrw:nAt]:cDesc},,,,,50,.F.,.F.,,,,,))
		::oBrw:SetArray(::aObjs)
		::oBrw:Align := CONTROL_ALIGN_ALLCLIENT
		::oBrw:lAutoEdit := .F.
		::oBrw:lReadOnly := .F.
		::oBrw:bLDblClick := {|| ::AltCtrl()}
		::oBrw:Refresh()
Return(Self)

Method Free() Class BPMCtrl
	::oCtrls:Free()
	::oBrw:Free()
Return

Method Refresh() Class BPMCtrl
	::oBrw:Refresh()
Return

Method AltCtrl() Class BPMCtrl
	::aObjs[::oBrw:nAt]:AltCtrlObj()
Return

Method AdicCol(nCol) Class BPMCtrl
	Local oCol

	oCol := TCColumn():New(::aCtrls[nCol,1],{|| If(::aCtrls[nCol,2]$::aObjs[::oBrw:nAt]:cValor,::oChk,::oNChk)},,,,,25,.T.,.F.,,,,,)
Return(oCol)