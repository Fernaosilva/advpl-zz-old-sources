#INCLUDE "bpmviewer.ch"
#INCLUDE "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMVIEWER บAutor  ณMarcello            บFecha ณ 18/05/2007  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณClasse para visualizacao de fluxos e execucao de processos  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Class BPMViewer From TDGiViewer
	Data oPnlBtn
	Data oBtnZoomT
	Data oBtnZoom_
	Data oBtnSai
	Data oEngFlx
	Data oSepar
	Data oPnlLeg
	Data oPnlNome
	Data oPnlEstado
	Data oAtividades
	Data nRegIP4
	Data cClasse
	Data lVerExec
	
	Method New(oWindow,lPnlBtn,lPnlLeg,lPnlNome) Constructor
	Method CarrFluxo(nRegIP4,cProcID,lMeter,oMtr)
	Method Legenda()
	Method HideLeg()
	Method ShowLeg()
	Method Hide()
	Method Show()
	Method Encerra()
EndClass
/**/
Method New(oWindow,lPnlBtn,lPnlLeg,lPnlNome) Class BPMViewer
:New(oWindow)

	Local oBmp
	
	Default lPnlBtn  := .F.
	Default lPnlLeg  := .F.
	Default lPnlNome := .F.

	::Align     := CONTROL_ALIGN_ALLCLIENT
	::cClasse   := "BPMVIEWER"
	::lVerExec  := .F.
	If lPnlNome
		::oPnlNome := TPanel():New(00,00,,Self:oParent,,,,,RGB(221,221,221),12,100,.F.,.F.)
		::oPnlNome:Align   := CONTROL_ALIGN_TOP
		::oPnlNome:nHeight := 25
	Endif
	If lPnlBtn
		::oPnlBtn:=TPanel():New(00,00,,oWindow,,,,,RGB(166,202,240),12,12,.F.,.F.)
			::oPnlBtn:Align := CONTROL_ALIGN_LEFT
			oBmp := TBitmap():New(0,0,100,5000,"ger_bg1.png",,,::oPnlBtn,,,,,,,,,.T.,,)
				oBmp:lStretch:= .T.
			::oBtnSai := TBtnBmp2():New(003,091,25,28,"bpm_ico_sair" ,"bpm_ico_sair" ,,,{|| ::Encerra(),oWindow:End()} ,::oPnlBtn,STR0001,,.T.) //"Encerra a opera็ใo"
				::oBtnSai:Align := CONTROL_ALIGN_TOP
			::oSepar := TPanel():New(00,00,,::oPnlBtn,,,,,RGB(221,221,221),12,100,.F.,.F.)
				::oSepar:Align    := CONTROL_ALIGN_TOP
				::oSepar:nHeight  := 2
			::oBtnZoomT := TBtnBmp2():New(003,091,25,28,"bpm_ico_zoom_mais" ,"bpm_ico_zoom_mais" ,,,{|| ::GetDoc(1):ZoomIn()} ,::oPnlBtn,STR0002,,.T.) //"+Zoom"
				::oBtnZoomT:Align := CONTROL_ALIGN_TOP
			::oBtnZoom_ := TBtnBmp2():New(003,113,25,28,"bpm_ico_zoom_menos","bpm_ico_zoom_menos",,,{|| ::GetDoc(1):ZoomOut()},::oPnlBtn,STR0003,,.T.) //"-Zoom"
				::oBtnZoom_:Align := CONTROL_ALIGN_TOP
	Endif
	If lPnlLeg
		::Legenda()
	Endif
Return
/**/
Method Legenda() Class BPMViewer
//	Local oPnlPend
	Local oPnlExec
	Local oPnlEmExec
	Local oPnlBloq
	Local oPnlCancel
	Local oBmp
	
	::oPnlLeg := TPanel():New(00,00,,Self:oParent,,,,,RGB(221,221,221),12,100,.F.,.F.)
		::oPnlLeg:Align    := CONTROL_ALIGN_BOTTOM
		::oPnlLeg:nHeight  := 25
		oPnlExec := TPanel():New(00,00,STR0004,::oPnlLeg,,.T.,,,RGB(221,221,221),12,100,.F.,.F.) //"Tarefas executadas"
			oPnlExec:Align := CONTROL_ALIGN_LEFT
			oPnlExec:nWidth := 160
			oBmp := TBitmap():New(2,2,10,10,"br_verde.png",,,oPnlExec,,,,,,,,,.T.,,)
				oBmp:lAutoSize := .T.
				oBmp:lTransparent := .T.
//				oBmp:Align := CONTROL_ALIGN_LEFT
		oPnlEmExec := TPanel():New(00,00,STR0007,::oPnlLeg,,.T.,,,RGB(221,221,221),12,100,.F.,.F.)	//"Tarefas em execu็ใo"
			oPnlEmExec:Align := CONTROL_ALIGN_LEFT
			oPnlEmExec:nWidth := 160
			oBmp := TBitmap():New(2,2,10,10,"br_amarelo.png",,,oPnlEmExec,,,,,,,,,.T.,,)
				oBmp:lAutoSize := .T.
				oBmp:lTransparent := .T.
		oPnlCancel := TPanel():New(00,00,STR0008,::oPnlLeg,,.T.,,,RGB(221,221,221),12,100,.F.,.F.) //"Ponto de cancelamento"
			oPnlCancel:Align := CONTROL_ALIGN_LEFT
			oPnlCancel:nWidth := 160
			oBmp := TBitmap():New(2,2,10,10,"br_vermelho.png",,,oPnlCancel,,,,,,,,,.T.,,)
				oBmp:lAutoSize := .T.
				oBmp:lTransparent := .T.
		oPnlBloq := TPanel():New(00,00,STR0009,::oPnlLeg,,.T.,,,RGB(221,221,221),12,100,.F.,.F.) //"Ponto de bloqueio"
			oPnlBloq:Align := CONTROL_ALIGN_LEFT
			oPnlBloq:nWidth := 160
			oBmp := TBitmap():New(2,2,10,10,"br_cinza.png",,,oPnlBloq,,,,,,,,,.T.,,)
				oBmp:lAutoSize := .T.
				oBmp:lTransparent := .T.
				/*
		oPnlPend := TPanel():New(00,00,"Tarefas atrasadas",::oPnlLeg,,.T.,,,RGB(221,221,221),12,100,.F.,.F.)
			oPnlPend:Align := CONTROL_ALIGN_LEFT
			oPnlPend:nWidth := 160
			oBmp := TBitmap():New(0,0,10,10,"ger_tarefa_pend.png",,,oPnlPend,,,,,,,,,.T.,,)
				oBmp:lAutoSize := .T.
				oBmp:lTransparent := .T.
				oBmp:Align := CONTROL_ALIGN_LEFT */
Return
/**/
Method HideLeg() Class BPMViewer
	If ::oPnlLeg <> Nil
		::oPnlLeg:lVisible := .F.
	Endif
Return
/**/
Method ShowLeg() Class BPMViewer
	If ::oPnlLeg <> Nil
		::oPnlLeg:lVisible := .T.
	Endif
Return
/**/
Method CarrFluxo(nRegIP4,cProcID,lMeter,oMtr) Class BPMViewer
	Local oBPMDoc
	Local oBPM
	Local oProc
	Local oMeter
	Local aShapes   := {}
	Local nReg      := 0
	Local nAtivid   := 0
	Local cBuffer   := ""
	Local cAliasIP9 := ""
	Local cQuery    := ""
	Local aArea     := {}
	
	Default cProcID := ""
	Default lMeter  := .T.

	If ::Count() > 0
		::GetDoc(1):Free()
	Endif
	::nRegIP4 := nRegIP4
	IP4->(DbGoTo(nRegIP4))
	cBuffer := IP4->IP4_STREAM
	If ::oPnlNome <> Nil
		::oPnlNome:cCaption := "  " + IP4->IP4_PROC + "/" + IP4->IP4_VRPROC + " - " + IP4->IP4_NOME
	Endif
	If !Empty(cBuffer)
		If lMeter
			If oMtr == Nil
				oMeter := BPMPnlMsg():New(::oParent,STR0005) //"Montando o fluxo do processo. Aguarde..."
			Endif
		Endif
		::LoadDoc(@cBuffer)
		::lVerExec := (!Empty(cProcID))
	   
		If ::lVerExec
			oBPM := TBPM()
			oProc := oBPM:getProcess(IP4->IP4_PROC,IP4->IP4_VRPROC,,cProcID)
			::oAtividades := oProc:getActivities()
			If ::oPnlNome <> Nil
				::oPnlEstado := TPanel():New(00,00,,::oPnlNome,,.T.,,CLR_WHITE,RGB(252,134,095),10,10,.F.,.F.)
				::oPnlEstado:nWidth := 70
				::oPnlEstado:Align  := CONTROL_ALIGN_RIGHT
				Do Case
					Case oProc:isCanceled()
						::oPnlEstado:cCaption := STR0010 //"Cancelado"
					Case oProc:isLocked()
						::oPnlEstado:cCaption := STR0011 //"Bloqueado"
					Case oProc:isFinished()
						::oPnlEstado:cCaption := STR0012 //"Finalizado"
					OtherWise
						::oPnlEstado:cCaption := STR0013 //"Em Execu็ใo"
				EndCase
			Endif
		Endif
		
		oBPMDoc := ::GetDoc(1)
		oBPMDoc:lVisible := !::lVerExec
		aShapes := oBPMDoc:GetShapes()
		
		For nReg := 1 To Len(aShapes)
			aShapes[nReg]:nID := aShapes[nReg]:nIDObj
		Next
		
		oBPMDoc:CarDoc(::nRegIP4,lMeter,If(lMeter,If(oMtr==Nil,oMeter:oMtrMsg,oMtr),))
		oBPMDoc:Align := CONTROL_ALIGN_ALLCLIENT
		aShapes := oBPMDoc:GetShapes()
		/**/
		cAliasIP9 := GetNextAlias()
		
		cQuery := "select IP9_ATIVID,IP9_PARA,IP9_COND,R_E_C_N_O_ from " + RetSQLName("IP9")
		cQuery += " where IP9_FILIAL = '" + xFilial("IP9") + "'"
		cQuery += " and IP9_PROC = '" + IP4->IP4_PROC + "'"
		cQuery += " and IP9_VRPROC = '" + IP4->IP4_VRPROC + "'"
		cQuery += " and D_E_L_E_T_=''"
		
		aArea := GetArea()
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIP9,.F.,.T.)
				
		While (cAliasIP9)->(!Eof())
			nAtivid := Val((cAliasIP9)->IP9_ATIVID)
			nReg := Ascan(aShapes,{|sh| sh:nID == nAtivid})
			If nReg > 0
				nPos := Ascan(aShapes[nReg]:aValCnx,(cAliasIP9)->IP9_COND)
				Aadd(aShapes[nReg]:aCnxSai,{Val((cAliasIP9)->IP9_PARA),nPos})
			Endif
			(cAliasIP9)->(DbSkip())
		Enddo
		DbSelectArea(cAliasIP9)
		DbCloseArea()
		RestArea(aArea)
		/**/
		If ::lVerExec
			If lMeter
				If oMtr == Nil
					oMeter:TtlMtr(Len(aShapes)+1)
					oMeter:AltMsg(STR0006) //"Verificando as atividades. Aguarde..."
				Else
					oMtr:nTotal := Len(aShapes) + 1
					oMtr:Set(0)
				Endif
			Endif
			For nReg := 1 To Len(aShapes)
				aShapes[nReg]:Update()
				If lMeter
					If oMtr == Nil
						oMeter:Inc()
					Else
						oMtr:Set(nReg)
					Endif
				Endif
			Next
			If lMeter
				If oMtr == Nil
					oMeter:Inc()
				Else
					oMtr:Set(nReg)
				Endif
			Endif
		Endif
		If lMeter
			If oMtr == Nil
				oMeter:Free()
			Endif
		Endif
		oBPMDoc:lVisible := .T.
	Endif
Return
/**/
Method Hide() Class BPMViewer
	If ::oPnlBtn <> Nil
		::oPnlBtn:lVisible := .T.
	Endif
	::HideLeg()
	::lVisible := .F.
Return
/**/
Method Show() Class BPMViewer
	If ::oPnlBtn <> Nil
		::oPnlBtn:lVisible := .F.
	Endif
	::ShowLeg()
	::lVisible := .T.
Return
/**/     
Method Encerra() Class BPMViewer
	If ::oPnlBtn <> Nil
		::oPnlBtn:Free()
	Endif
	If ::oPnlLeg <> Nil
		::oPnlLeg:Free()
	Endif
Return