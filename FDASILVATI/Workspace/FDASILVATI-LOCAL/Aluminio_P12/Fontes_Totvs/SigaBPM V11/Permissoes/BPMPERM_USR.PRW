#INCLUDE "protheus.ch"
#INCLUDE "bpmperm_usr.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMPERMCTRLบAutor  ณMarcello            บFecha ณ 03/07/2007  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para manutencao das permissoes dadas aos usuarios paraบฑฑ
ฑฑบ          ณuso uso dos objetos do BPM.                                  บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM                                                         บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function BPMPermUSR()
	Local oDlg
	Local oPermUsr
	Local oBarBtn
	Local oBtnVis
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
 		aScrRes := MsAdvSize(,.F.,400)
		oDlg:=TDialog():New(aScrRes[7],0,aScrRes[6],aScrRes[5],STR0001,,,,,,,,,.T.,,,,,) //"BPM - Controles"
			oPermUsr := BPMPerms():New(oDlg)
			oBarBtn := TPanel():New(01,01,,oDlg,,,,,RGB(221,221,221),5,10,.F.,.F.)
				oBarBtn:Align   := CONTROL_ALIGN_BOTTOM
				oBarBtn:nHeight := 25
				oBtnVis := TButton():New(03,nColBtn+(nPassoBtn * nG++),STR0002,oBarBtn,{|| oPermUsr:VisPerm()},30,08,,,,.T.,,"",,,,)
 				oBtnAlt := TButton():New(03,nColBtn+(nPassoBtn * nG++),STR0003,oBarBtn,{|| oPermUsr:AltPerm()},30,08,,,,.T.,,"",,,,)
				oBtnSai := TButton():New(03,nColBtn+(nPassoBtn * nG++),STR0004,oBarBtn,{|| oPermUsr:Free(),oDlg:End()},30,08,,,,.T.,,"",,,,)
		oDlg:Activate()
	Else
		MsgStop(STR0005,STR0006)	//"Usuแrio sem permissใo para acessar esta rotina.","Sem acesso"
	Endif
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMPerms  บAutor  ณMarcello            บFecha ณ 04/07/2007  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณClasse para controle sobre as permissoes dadas a usuarios.  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM - Permissoes                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Class BPMPerms
	Data oBrwUsr
	Data oBrwObj
	Data oUsrs
	Data oSpltPerm
	Data oPnlTCtrls
	Data cOpcVis
	Data aUsrs
	Data aObjs
	Data aObjsCtrl
	Data aBmps
	
	Method New(oDlg) Constructor
	Method Free()
	Method TrocaBrw()
	Method VerPerm()
	Method VerTipoUsr()
	Method AltPerm()
	Method VisPerm()
EndClass

Method New(oDlg) Class BPMPerms
	Local oPnlCtrls
	Local oPnlTCtrls
	Local oPnlPerm
	Local oPnlTPerm
	Local oFtArial8B
	Local oBrwObj
	Local oRadBtn
	Local oPnlUsr
	Local oMenu
	Local nG    := 0
	Local aUsrs := {}

	::aUsrs := {}	
	aUsrs := AllUsers()
	For nG := 1 To Len(aUsrs)
		Aadd(::aUsrs,{aUsrs[nG,1,1],aUsrs[nG,1,2],"U"})
	Next
	aUsrs := AllGroups()
	For nG := 1 To Len(aUsrs)
		Aadd(::aUsrs,{aUsrs[nG,1,1],aUsrs[nG,1,2],"G"})
	Next
	::cOpcVis   := "2"
	::aBmps     := {LoadBitmap(GetResources(),"wfchk"),LoadBitmap(GetResources(),"wfunchk"),LoadBitmap(GetResources(),"bmpuser"),LoadBitmap(GetResources(),"bmpgroup"),LoadBitmap(GetResources(),"nononono")}
	::oUsrs     := BPMCtrlUsrs():New()
	::aObjsCtrl := BPMObjetos()
	::aObjs     := {}
	For nG := 1 To Len(::aObjsCtrl)
		::aObjsCtrl[nG]:RegInicial()
		Aadd(::aObjs,{::aObjsCtrl[nG]:cID,::aObjsCtrl[nG]:cDesc})
	Next
	oFtArial8B  := TFont():New("Arial",,,,.T.,,,8,.F.,,,,,,,)
	::oSpltPerm := tSplitter():New(0,0,oDlg,100,100,0)
		::oSpltPerm:Align := CONTROL_ALIGN_ALLCLIENT
	oPnlUsr := TPanel():New(0,0,,::oSpltPerm,,,,,RGB(221,221,221),5,5,.F.,.F.)
		oPnlUsr:Align := CONTROL_ALIGN_LEFT
		oPnlUsr:nWidth := 270
	 	oCbxOpc := TComboBox():New(0,0,{|u| If(PCount()==0,::cOpcVis,::cOpcVis:=u)},{STR0007,STR0008,STR0009},100,8,oPnlUsr,,{|| ::TrocaBrw()},,CLR_BLACK,CLR_WHITE,.T.,oFtArial8B,,,,,,,,)	//"1=Controles","2=Usuแrios","3=Grupos"
			oCbxOpc:Align  := CONTROL_ALIGN_TOP
		::oBrwUsr := TWBrowse():New(0,0,100,100,{||},{STR0010,STR0011},,oPnlUsr,,,,,,,,,,,,,,.T.,,,,.T.,)	//"C๓digo","Nome"
			::oBrwUsr:Align := CONTROL_ALIGN_ALLCLIENT
			::oBrwUsr:lAutoEdit := .F.
			::oBrwUsr:lReadOnly := .F.
			::oBrwUsr:SetArray(::aUsrs)
			::oBrwUsr:bLine := {|| {::oBrwUsr:aArray[::oBrwUsr:nAt,1],::oBrwUsr:aArray[::oBrwUsr:nAt,2]}}
			::oBrwUsr:bChange := {|| ::oBrwObj:Refresh()}
	oPnlCtrls := TPanel():New(02,02,"",::oSpltPerm,,.T.,,RGB(95,95,95),RGB(175,175,175),10,10,.F.,.F.)
		oPnlCtrls:Align  := CONTROL_ALIGN_RIGHT
		::oPnlTCtrls := TPanel():New(02,02,STR0012,oPnlCtrls,oFtArial8B,.T.,,RGB(95,95,95),RGB(175,175,175),10,10,.T.,.F.)	//controles
			::oPnlTCtrls:Align := CONTROL_ALIGN_TOP
			::oPnlTCtrls:nHeight := 20
		::oBrwObj := TWBrowse():New(0,0,100,100,,{" "," ","ID         ","               "},,oPnlCtrls,"IPM_FILIAL+IPM_ID",,,,,,,,,,,,"IPM",.T.,,,,.T.,)
			::oBrwObj:Align := CONTROL_ALIGN_ALLCLIENT
			::oBrwObj:lAutoEdit := .F.
			::oBrwObj:lReadOnly := .F.
			::oBrwObj:SetArray(::aObjs)
			::oBrwObj:bLine := {|| {::VerPerm(),::VerTipoUsr(),::oBrwObj:aArray[::oBrwObj:nAt,1],::oBrwObj:aArray[::oBrwObj:nAt,2]}}
			::oBrwObj:blDblClick := {|| ::VisPerm()}
	oPnlUsr:nWidth   := (::oSpltPerm:nWidth * .50)
	oPnlCtrls:nWidth := (::oSpltPerm:nWidth * .50)
	::TrocaBrw()
Return

Method TrocaBrw() Class BPMPerms
	Local oPnl
	Local nG    := 0
	Local aUsrs := {}
	
	Do Case
		Case ::cOpcVis == "1"		//permissoes
			::oPnlTCtrls:cCaption := STR0013	//"Usuแrios/Grupos"
			::oBrwUsr:SetArray(::aObjs)
				::oBrwUsr:bLine := {|| {::oBrwUsr:aArray[::oBrwUsr:nAt,1],::oBrwUsr:aArray[::oBrwUsr:nAt,2]}}
				::oBrwUsr:Refresh()
			::oBrwObj:SetArray(::aUsrs)
				::oBrwObj:bLine := {|| {::VerPerm(),::VerTipoUsr(),::oBrwObj:aArray[::oBrwObj:nAt,1],::oBrwObj:aArray[::oBrwObj:nAt,2]}}
				::oBrwObj:Refresh()
		Case ::cOpcVis == "2"		//usuarios
			::oPnlTCtrls:cCaption := STR0012	//controles
			aUsrs := {}
			For nG := 1 To Len(::aUsrs)
				If ::aUsrs[nG,3] == "U"
					Aadd(aUsrs,{::aUsrs[nG,1],::aUsrs[nG,2]})
				Endif
			Next
			::oBrwUsr:SetArray(Aclone(aUsrs))
				::oBrwUsr:bLine := {|| {::oBrwUsr:aArray[::oBrwUsr:nAt,1],::oBrwUsr:aArray[::oBrwUsr:nAt,2]}}
				::oBrwUsr:Refresh()
			::oBrwObj:SetArray(::aObjs)
				::oBrwObj:bLine := {|| {::VerPerm(),::VerTipoUsr(),::oBrwObj:aArray[::oBrwObj:nAt,1],::oBrwObj:aArray[::oBrwObj:nAt,2]}}
				::oBrwObj:Refresh()
		Case ::cOpcVis == "3"		//grupos
			::oPnlTCtrls:cCaption := STR0012	//controles
			aUsrs := {}
			For nG := 1 To Len(::aUsrs)
				If ::aUsrs[nG,3] == "G"
					Aadd(aUsrs,{::aUsrs[nG,1],::aUsrs[nG,2]})
				Endif
			Next
			::oBrwUsr:SetArray(Aclone(aUsrs))
				::oBrwUsr:bLine := {|| {::oBrwUsr:aArray[::oBrwUsr:nAt,1],::oBrwUsr:aArray[::oBrwUsr:nAt,2]}}
				::oBrwUsr:Refresh()
			::oBrwObj:SetArray(::aObjs)
				::oBrwObj:bLine := {|| {::VerPerm(),::VerTipoUsr(),::oBrwObj:aArray[::oBrwObj:nAt,1],::oBrwObj:aArray[::oBrwObj:nAt,2]}}
				::oBrwObj:Refresh()
		OtherWise
	EndCase
Return
/**/
Method VerPerm() Class BPMPerms
	Local nRet := 0
	Local oRet
	
	Do Case
		Case ::cOpcVis == "1"		//permissoes
			If ::oBrwObj:aArray[::oBrwObj:nAt,3] == "U"
				If !Empty(::oUsrs:RetPermUsr(::oBrwObj:aArray[::oBrwObj:nAt,1],::aObjsCtrl[::oBrwUsr:nAt]))
					nRet := 1
				Else
					nRet := 2
				Endif
			Else
				If !Empty(::oUsrs:RetPermGrp(::oBrwObj:aArray[::oBrwObj:nAt,1],::aObjsCtrl[::oBrwUsr:nAt]))
					nRet := 1
				Else
					nRet := 2
				Endif
			Endif
		Case ::cOpcVis == "2"		//usuarios
			If !Empty(::oUsrs:RetPermUsr(::oBrwUsr:aArray[::oBrwUsr:nAt,1],::aObjsCtrl[::oBrwObj:nAt]))
				nRet := 1
			Else
				nRet := 2
			Endif
		Case ::cOpcVis == "3"		//grupos
			If !Empty(::oUsrs:RetPermGrp(::oBrwUsr:aArray[::oBrwUsr:nAt,1],::aObjsCtrl[::oBrwObj:nAt]))
				nRet := 1
			Else
				nRet := 2
			Endif
	OtherWise
		nRet := 2
	EndCase
	oRet := ::aBmps[nRet]
Return(oRet)

Method VerTipoUsr() Class BPMPerms
	Local nRet := 2
	Local oRet
	
	Do Case
		Case ::cOpcVis == "1"		//permissoes
			If ::oBrwObj:aArray[::oBrwObj:nAt,3] == "U"
				nRet := 3
			Else
				nRet := 4
			Endif
		OtherWise
			nRet := 5
	EndCase
	oRet := ::aBmps[nRet]
Return(oRet)

Method AltPerm() Class BPMPerms
	Local lOk   := .F.
	
	Do Case
		Case ::cOpcVis == "1"		//permissoes
			If ::oBrwObj:aArray[::oBrwObj:nAt,3] == "U"
				lOk := ::oUsrs:DefPermUsr(::oBrwObj:aArray[::oBrwObj:nAt,1],::aObjsCtrl[::oBrwUsr:nAt])
			Else
				lOk := ::oUsrs:DefPermGrp(::oBrwObj:aArray[::oBrwObj:nAt,1],::aObjsCtrl[::oBrwUsr:nAt])
			Endif
		Case ::cOpcVis == "2"		//usuarios
			lOk := ::oUsrs:DefPermUsr(::oBrwUsr:aArray[::oBrwUsr:nAt,1],::aObjsCtrl[::oBrwObj:nAt])
		Case ::cOpcVis == "3"		//grupos
			lOk := ::oUsrs:DefPermGrp(::oBrwUsr:aArray[::oBrwUsr:nAt,1],::aObjsCtrl[::oBrwObj:nAt])
	EndCase
	If lOk
		::oBrwObj:Refresh()
	Endif
Return(lOk)

Method VisPerm() Class BPMPerms
	Local lOk := .T.
	
	Do Case
		Case ::cOpcVis == "1"		//permissoes
			If ::oBrwObj:aArray[::oBrwObj:nAt,3] == "U"
				lOk := ::oUsrs:VisPermUsr(::oBrwObj:aArray[::oBrwObj:nAt,1],::aObjsCtrl[::oBrwUsr:nAt])
			Else
				lOk := ::oUsrs:VisPermGrp(::oBrwObj:aArray[::oBrwObj:nAt,1],::aObjsCtrl[::oBrwUsr:nAt])
			Endif
		Case ::cOpcVis == "2"		//usuarios
			lOK := ::oUsrs:VisPermUsr(::oBrwUsr:aArray[::oBrwUsr:nAt,1],::aObjsCtrl[::oBrwObj:nAt])
		Case ::cOpcVis == "3"		//grupos
			lOk := ::oUsrs:VisPermGrp(::oBrwUsr:aArray[::oBrwUsr:nAt,1],::aObjsCtrl[::oBrwObj:nAt])
	EndCase
Return(lOK)

Method Free() Class BPMPerms
	::oUsrs:Free()
	::oBrwUsr:Free()
	::oBrwObj:Free()
	::oPnlTCtrls:Free()
	::oSpltPerm:Free()
	::cOpcVis := Nil
	::aUsrs   := Nil
	::aObjs   := Nil
	::aBmps   := Nil
Return