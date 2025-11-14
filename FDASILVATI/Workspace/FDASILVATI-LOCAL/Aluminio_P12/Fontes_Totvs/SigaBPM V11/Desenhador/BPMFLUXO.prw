#INCLUDE "protheus.ch"
#INCLUDE "bpmfluxo.ch"
#INCLUDE "bpmprocinc.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BPMFLUXO  ºAutor  ³Marcello            ºFecha ³ 16/01/2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Propriedades e metodos para edicao de fluxos ("desenhador") º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ BPM                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Class BPMEdit From TDGiEditor
	Data oPnlBtn
	Data oPnlErro
	Data oBtnCon
	Data oBtnSai
	Data oBtnLin
	Data oBtnZoomT
	Data oBtnZoom_
	Data oBPMDoc
	Data oTitProc
	Data oSepar
	Data oShBox
	Data nRegIP4
	Data cTitProc
	Data cClasse
	Data aFluxo
	
	Method New(oWindow,lPnlBtn) Constructor
	Method NovFluxo(cCargo)
	Method VerFluxo()
	Method GrvFluxo(lVerif)
	Method ExcFluxo(lMeter,oMtr)
	Method CarrFluxo(nRegIP4,lMeter,oMtr)
	Method AdicMsgSh(oPnl,aMsg,nLin)
	Method RefazShBox()
	Method Hide()
	Method Show()
	Method Free()
EndClass
/**/
Method New(oWindow,lPnlBtn) Class BPMEdit
:New(oWindow)

	Local oBmp
	Local nLargPnl := 0
	
	Default lPnlBtn := .T.
	
	::aFluxo    := {}
	::cTitProc  := ""
	::cClasse   := "BPMEDIT"
	::Align     := CONTROL_ALIGN_ALLCLIENT
	If lPnlBtn
		::oPnlBtn:=TPanel():New(00,00,,oWindow,,,,,RGB(166,202,240),12,12,.F.,.F.)
			::oPnlBtn:Align := CONTROL_ALIGN_LEFT
			oBmp := TBitmap():New(0,0,100,5000,"ger_bg1.png",,,::oPnlBtn,,,,,,,,,.T.,,)
				oBmp:lStretch:= .T.
			::oBtnSai := TBtnBmp2():New(003,091,25,28,"bpm_ico_sair" ,"bpm_ico_sair" ,,,{|| oWindow:End()} ,::oPnlBtn,STR0001,,.T.)		//"Encerra a operacao"
				::oBtnSai:Align := CONTROL_ALIGN_TOP
			::oSepar := TPanel():New(00,00,,::oPnlBtn,,,,,RGB(221,221,221),12,100,.F.,.F.)
				::oSepar:Align    := CONTROL_ALIGN_TOP
				::oSepar:nHeight  := 2
			::oBtnZoomT := TBtnBmp2():New(003,091,25,28,"bpm_ico_zoom_mais" ,"bpm_ico_zoom_mais" ,,,{|| ::GetDoc(1):ZoomIn()},::oPnlBtn,"+Zoom",,.T.)
				::oBtnZoomT:Align := CONTROL_ALIGN_TOP
			::oBtnZoom_ := TBtnBmp2():New(003,113,25,28,"bpm_ico_zoom_menos","bpm_ico_zoom_menos",,,{|| ::GetDoc(1):ZoomOut()},::oPnlBtn,"-Zoom",,.T.)
				::oBtnZoom_:Align := CONTROL_ALIGN_TOP
			::oBtnCon  := TBtnBmp2():New(003,047,25,28,"bpm_ico_relacionar","bpm_ico_relacionar",,,{|| ::GetDoc(1):AddConnector(0)},::oPnlBtn,STR0002,,.T.)		//"Conexao"
				::oBtnCon:Align  := CONTROL_ALIGN_TOP
	Endif
Return
/**/
Method NovFluxo(cCargo) Class BPMEdit

	::nRegIP4 := 0
	::aFluxo := {}
	::oBPMDoc := BPMDoc():New(Self,cCargo)
	::oBPMDoc:Align := CONTROL_ALIGN_ALLCLIENT
	::oBPMDoc:lVisibleRules := .T.
	::oBPMDoc:lVisibleGrid  := .T.
Return
/**/
Method CarrFluxo(nRegIP4,lMeter,oMtr) Class BPMEdit
	Local oBPMDoc
	Local aShapes   := {}
	Local aArea     := {}
	Local nPos      := 0
	Local nAtivid   := 0
	Local cBuffer   := ""
	Local cAliasIP9 := ""
	Local cQuery    := ""
	Local cCnx      := ""
	
	Default lMeter := .T.
/*
	If ::Count() > 0
		::GetDoc(1):Free()
	Endif
*/
	::nRegIP4 := nRegIP4
	IP4->(DbGoTo(nRegIP4))
	cBuffer := IP4->IP4_STREAM
	If !Empty(cBuffer)
		::LoadDoc(@cBuffer)
		oBPMDoc := ::GetDoc(1)
		oBPMDoc:lVisibleRules := .T.
		oBPMDoc:lVisibleGrid  := .T.
		aShapes := oBPMDoc:GetShapes()
		For nPos := 1 To Len(aShapes)
			aShapes[nPos]:nID := aShapes[nPos]:nIDObj
		Next
		oBPMDoc:CarDoc(::nRegIP4,lMeter,oMtr)
		oBPMDoc:Align := CONTROL_ALIGN_ALLCLIENT
		aShapes := oBPMDoc:GetShapes()
		cAliasIP9 := GetNextAlias()
		cQuery := "select IP9_ATIVID,IP9_PARA,IP9_COND,R_E_C_N_O_ from " + RetSQLName("IP9")
		cQuery += " where IP9_FILIAL = '" + xFilial("IP9") + "'"
		cQuery += " and IP9_PROC = '" + IP4->IP4_PROC + "'"
		cQuery += " and IP9_VRPROC = '" + IP4->IP4_VRPROC + "'"
		cQuery += " and D_E_L_E_T_=''"
		aArea := GetArea()
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIP9,.F.,.T.)
		::aFluxo := {}
		While (cAliasIP9)->(!Eof())
			nAtivid := Val((cAliasIP9)->IP9_ATIVID)
			nReg := Ascan(::aFluxo,{|aFlx| aFlx[1] == nAtivid})
			If nReg == 0
				Aadd(::aFluxo,{nAtivid,{}})
				nReg := Len(::aFluxo)
			Endif
			Aadd(::aFluxo[nReg,2],{Val((cAliasIP9)->IP9_PARA),(cAliasIP9)->IP9_COND,(cAliasIP9)->R_E_C_N_O_})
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
	Endif
Return
/**/
Method GrvFluxo(lVerif) Class BPMEdit
	Local oBPMDoc
	Local oShOrig
	Local oShDest
	Local oMeter
	Local aShapes := {}
	Local aFluxo  := {}
	Local cBuffer := ""
	Local nG      := 0
	Local nH      := 0
	Local nPos    := 0
	Local nPosSh  := 0
	Local nLenFlx := 0
	Local nID_prx := 0
	Local lOK     := .T.
	
	Default lVerif := .F.
	
	oBPMDoc := ::GetDoc(1)
	aShapes := oBPMDoc:GetShapes()
			
	If lVerif
		lOK := ::VerFluxo()
	Endif   
	
	If lOK
		IP4->(DbGoto(::nRegIP4))
		oBPMDoc:cProc   := IP4->IP4_PROC
		oBPMDoc:cVersao := IP4->IP4_VRPROC
		If RecLock("IP4",.F.)
			oMeter := BPMMeter():New(::oParent:oWnd,5,STR0003,{STR0004,STR0005,STR0006,STR0007,STR0008})	
												//"Gravacao do Fluxo"###"{Verificacao dos shapes","Verificacao de shapes isolados","Verificacao das alteracoes","Gravacao do documento","Gravacao do fluxo"})
			Aadd(aFluxo,{0,{},{},0})		//atividade 0 (zero) = inicio do fluxo
			oMeter:DefTtl(Len(aShapes)+1,1)
			For nG := 1 To Len(aShapes)
				If aShapes[nG]:lSequFlux
					nLenFlx := Ascan(aFluxo,{|flx| flx[1] == aShapes[nG]:nID})
					If nLenFlx == 0
						Aadd(aFluxo,{aShapes[nG]:nID,{},{},nG})		//{ID shape,{ids anteriores},{ids proximos},ordem dentro do array de shapes}
						nLenFlx := Len(aFluxo)
					Endif
					aShapes[nG]:VerConex()
					For nH := 1 To Len(aShapes[nG]:aCnxSai)
						nPosSh := Ascan(aShapes,{|sh| sh:nID == aShapes[nG]:aCnxSai[nH,1]})
						If nPosSh <> 0
							If aShapes[nPosSh]:lSequFlux
								cCnx := aShapes[nG]:aValCnx[aShapes[nG]:aCnxSai[nH,2]]
								Aadd(aFluxo[nLenFlx,3],{aShapes[nG]:aCnxSai[nH,1],cCnx,.T.})
								nPos := Ascan(aFluxo,{|flx| flx[1] == aShapes[nG]:aCnxSai[nH,1]})
								If nPos > 0
									Aadd(aFluxo[nPos,2],aShapes[nG]:nID)
								Else
									Aadd(aFluxo,{aShapes[nG]:aCnxSai[nH,1],{aShapes[nG]:nID},{},nPosSh})
								Endif
							Endif
						Endif
					Next
				Endif
				oMeter:Inc(1)
			Next
			oMeter:Inc(1)
			//Verificando os shapes "perdidos" (sem conexao)
			oMeter:DefTtl(Len(aFluxo),2)
			For nG := 2 To Len(aFluxo)
				If Empty(aFluxo[nG,3])
					cCnx := aShapes[aFluxo[nG,4]]:aValCnx[aShapes[aFluxo[nG,4]]:nCnxPad]
					Aadd(aFluxo[nG,3],{0,cCnx,.T.})
				Else
					If Len(aFluxo[nG,3]) == 1 .And. aFluxo[nG,1] == aFluxo[nG,3,1,1]
						cCnx := aShapes[aFluxo[nG,4]]:aValCnx[aShapes[aFluxo[nG,4]]:nCnxPad]
						Aadd(aFluxo[nG,3],{0,cCnx,.T.})
					Endif
				Endif
				If Empty(aFluxo[nG,2])
					Aadd(aFluxo[1,3],{aFluxo[nG,1],"T",.T.})
				Else
					If Len(aFluxo[nG,2]) == 1 .And. aFluxo[nG,1] == aFluxo[nG,2,1]
						Aadd(aFluxo[1,3],{aFluxo[nG,1],"T",.T.})
					Endif
				Endif
				oMeter:Inc(2)
			Next
			oMeter:Inc(2)
			
			//Verificando as alteracoes no fluxo original
			oMeter:DefTtl(Len(::aFluxo)+1,3)
			
			For nG := 1 To Len(::aFluxo)
				nPos := Ascan(aFluxo,{|aFlx| aFlx[1] == ::aFluxo[nG,1]})
				If nPos > 0
					For nH := 1 To Len(::aFluxo[nG,2])
						nID_prx := Ascan(aFluxo[nPos,3],{|aPara| aPara[1] == ::aFluxo[nG,2,nH,1] .And. aPara[2] == ::aFluxo[nG,2,nH,2]})
						If nID_prx == 0
							IP9->(DbGoto(::aFluxo[nG,2,nH,3]))
							RecLock("IP9",.F.)
							IP9->(DbDelete())
							IP9->(MsUnLock())
						Else
							
							aFluxo[nPos,3,nID_prx,3] := .F.
						Endif
					Next
				Else
					For nH := 1 To Len(::aFluxo[nG,2])
						IP9->(DbGoto(::aFluxo[nG,2,nH,3]))
						RecLock("IP9",.F.)
						IP9->(DbDelete())
						IP9->(MsUnLock())
					Next
				Endif
				oMeter:Inc(3)
			Next
			oMeter:Inc(3)
			/**/
			cBuffer := oBPMDoc:GrvDoc(.T.,oMeter:aMeters[4,1])
			
			Replace IP4->IP4_STREAM With cBuffer
			Replace IP4->IP4_SATUS With oBPMDoc:cStatus
			
			/**/
			oMeter:DefTtl(Len(aFluxo)+1,5)
			For nG :=  1 To Len(aFluxo)
				For nPos := 1 To Len(aFluxo[nG,3])
					If aFluxo[nG,3,nPos] <> Nil
						If (aFluxo[nG,3,nPos,3])
							RecLock("IP9",.T.)
							Replace IP9->IP9_FILIAL	With xFilial("IP9")
							Replace IP9->IP9_PROC	With IP4->IP4_PROC
							Replace IP9->IP9_VRPROC	With IP4->IP4_VRPROC
							Replace IP9->IP9_ATIVID	With StrZero(aFluxo[nG,1],TamSX3("IP9_ATIVID")[1])
							Replace IP9->IP9_ORDEM	With StrZero(nPos,TamSX3("IP9_ORDEM")[1])
							Replace IP9->IP9_PARA	With StrZero(aFluxo[nG,3,nPos,1],TamSX3("IP9_PARA")[1])
							Replace IP9->IP9_COND	With aFluxo[nG,3,nPos,2]
						Endif
					Endif
				Next
				oMeter:Inc(5)
			Next
			oMeter:Inc(5)
			IP9->(MsUnLock())
			IP9->(DbCommit())
			IP4->(MsUnLock())
			IP4->(DbCommit())
			oMeter:Free()
		Endif
	Endif
Return
/**/
Method ExcFluxo(lMeter,oMtr) Class BPMEdit
	Local nG := 0
	Local nH := 0
	
	Default lMeter := .T.
	
	If ::Count() > 0
		If lMeter
			oMeter  := BPMPnlMsg():New(Self:oParent,STR0009)	//"Apagando o fluxo. Aguarde."
			oMeter:TtlMtr(Len(::aFluxo))
		Endif
		For nG := 1 To Len(::aFluxo)
			For nH := 1 To Len(::aFluxo[nG,2])
				IP9->(DbGoto(::aFluxo[nG,2,nH,3]))
				If !Eof()
					RecLock("IP9",.F.)
					IP9->(DbDelete())
				Endif
			Next
			If lMeter
				oMeter:Inc()
			Endif
		Next
		IP9->(MsUnLock())
		IP9->(DbCommit())
		oMeter:Free()
		oBPMDoc := ::GetDoc(1)
		oBPMDoc:ExcDoc()
	Endif
Return
/**/
Method VerFluxo(lMeter) Class BPMEdit
	Local oBPMDoc
	Local oMeter
	Local oPnlTit
	Local oScr
	Local oPnl
	Local oBtnCan
	Local oFtArial8B
	Local nG      := 0
	Local nH      := 0
	Local nSh     := 0
	Local nLin    := 0
	Local nLinPnl := 0
	Local nID     := 0
	Local nErro   := 0
	Local nCor    := 1
	Local lRet    := .T.
	Local aMsgs   := {}
	Local aMsg    := {}
	Local aShapes := {}
	Local aConecs := {}
	Local cDe 	  := ""
	Local cPara   := ""     


	Default lMeter := .T.

	If ::Count() > 0
		If ::oPnlErro <> Nil
			::oPnlErro:lVisible:=.F.
			::oPnlErro:Free()
		Endif
		oBPMDoc := ::GetDoc(1)
		oBpmDoc:cStatus := BPM_PROC_STAT_DESENV
		aShapes := oBPMDoc:GetShapes()
		nSh := Len(aShapes)
		If nSh == 0
			Aadd(aMsgs,{{0,"",STR0010,3}})		//"O fluxo para este processo nao esta definido."
		Else
			aConecs := oBPMDoc:GetConnectos()
			oMeter := BPMMeter():New(::oParent:oWnd,2,STR0011,{STR0012,STR0004})		//"Verificando o fluxo",{"Verificacao das conexoes","Verificacao dos shapes"})
			oMeter:DefTtl(Len(aConecs) + 1,1)
			For nG := 1 To Len(aConecs)
				aConecs[nG]:lSelected := .F.

				             
				//Verifica se o conector esta com alguma de suas extremidades desconectadas. 
				If (aConecs[nG]:GetPeer(1) == Nil) .And. (aConecs[nG]:GetPeer(2) == Nil)
					Aadd(aMsgs,{{0,"", STR0021 ,2},aConecs[nG]}) //"Nenhuma extremidade conectada."		    		 
			    						    				   
				ElseIf (aConecs[nG]:GetPeer(1) == Nil) 
									
					if (aConecs[nG]:GetPeer(2):cTittipo == "INICIO") .OR. (aConecs[nG]:GetPeer(2):cTittipo == "FIM")
						cPara := aConecs[nG]:GetPeer(2):cTittipo + " (ID " + AllTrim(Str(aConecs[nG]:GetPeer(2):nId))  + ")"
					Else
						cPara := If (Empty(aConecs[nG]:GetPeer(2):cText),;
									aConecs[nG]:GetPeer(2):cTittipo + " (ID " + AllTrim(Str(aConecs[nG]:GetPeer(2):nId))  + ")",;
									aConecs[nG]:GetPeer(2):cText)				
					EndIf				    		
				    						    
				    Aadd(aMsgs,{{0,"", STR0022 + cPara  ,2},aConecs[nG]} ) //"Destino: "                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         				
				
				ElseIf (aConecs[nG]:GetPeer(2) == Nil) 
					If (aConecs[nG]:GetPeer(1):cTittipo == "INICIO") .OR. (aConecs[nG]:GetPeer(1):cTittipo == "FIM")
						cDe  := aConecs[nG]:GetPeer(1):cTittipo + " (ID " + AllTrim(Str(aConecs[nG]:GetPeer(1):nId))  + ")"
					Else
						cDe  := If (Empty(aConecs[nG]:GetPeer(1):cText),;
									aConecs[nG]:GetPeer(1):cTittipo + " (ID " + AllTrim(Str(aConecs[nG]:GetPeer(1):nId))  + ")",;
									aConecs[nG]:GetPeer(1):cText)
					EndIf
					
					Aadd(aMsgs,{{0,"", STR0023 + cDe ,2}, aConecs[nG]} )  //"Origem: "                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          
				EndIf
                     
                     
                                                 

				oMeter:Inc(1)
			Next
			oMeter:Inc(1)
			oMeter:DefTtl(nSh+1,2)
			nG := 0
			For nG := 1 To nSh
				aShapes[nG]:lSelected := .F.
				aMsg := aShapes[nG]:VerShape()
				If !Empty(aMsg)
					For nH := 1 To Len(aMsg)
						Aadd(aMsgs,{aMsg[nH],aShapes[nG]})
						
						//Armazena o código erro mais grave encontrado no processo (de '1' à '4')									   
						oBPMDoc:cStatus :=  Iif (aMsg[nH,4] >= 	BPM_PROC_ERRO_MODERADO,;
					    					  			     	BPM_PROC_STAT_INCONSISTENTE,; 
					    					  				 	oBPMDoc:cStatus)
					 	nErro := Max(nErro,aMsg[nH,4])
					Next
				Endif
				oMeter:Inc(2)
			Next
			oMeter:Inc(2)
			oMeter:Free()
		Endif
	Endif
	If !Empty(aMsgs)
		
		If nErro == BPM_PROC_ERRO_CRITICO
			lRet := .F.
			MsgStop(STR0014 + " " + STR0020)  //"Os erros que aparecem na lista com a marca preta não permitem que o fluxo seja gravado."
		Else
			lRet := MsgYesNo(STR0014 + " " + STR0019)		//"Encontraram-se erros durante a verificacao do fluxo. ###Deseja continuar a gravacao"
		Endif
		If !lRet
			oFtArial8B := TFont():New("Arial",,,,.T.,,,8,.F.,,,,,,,)
			nLin := 1
			nID  := -1
			::oPnlErro:=TPanel():New(00,00,,Self,,,,,,100,150,.F.,.F.) 
				::oPnlErro:Align := CONTROL_ALIGN_BOTTOM
				oPnlTit := TPanel():New(02,02,STR0015,::oPnlErro,oFtArial8B,.T.,,RGB(95,95,95),RGB(175,175,175),10,10,.F.,.F.)		//"Problemas encontrados na verificacao do fluxo"
					oPnlTit:Align := CONTROL_ALIGN_TOP
						oPnlTit:nHeight := 20
					oBtnCan := TBtnBmp2():New(01,1,20,18,"ger_btn_canc.png","",,,{||lRet := .F.,::oPnlErro:lVisible:=.F.},oPnlTit,STR0016,,.T.)		//"Fechar"
						oBtnCan:Align := CONTROL_ALIGN_RIGHT
						oBtnCan:cToolTip := STR0017		//"Fecha a janela de erros."
				oScr := TScrollBox():New(::oPnlErro,00,00,170,200,.T.,.F.,.F.)
					oScr:nClrPane := RGB(221,221,221)
					oScr:lVisible := .F.
			nLinPnl := 0
			oMeter := BPMMeter():New(::oParent:oWnd)
			oMeter:DefTtl(Len(aMsgs)+1)
			For nG := 1 To Len(aMsgs)
				If nID <> aMsgs[nG,1,1]
					If oPnl <> Nil
						oPnl:nHeight += 10
						nLinPnl += oPnl:nHeight
					Endif
					nID := aMsgs[nG,1,1]
					oPnl := TPanel():New(nLinPnl,01,,oScr,,,,,If(nCor > 0,RGB(221,221,221),RGB(255,255,255)),5,5,.F.,.F.)
						oPnl:Align := CONTROL_ALIGN_TOP
						oPnl:nHeight := 10
					nLin := 2
					nCor *= -1
				Endif
				nLin := ::AdicMsgSh(oPnl,aMsgs[nG],nLin)
				oMeter:Inc()
			Next
			oMeter:Inc()
			oScr:Align := CONTROL_ALIGN_ALLCLIENT
			oScr:lVisible := .T.
			oMeter:Free()
		Endif
	Endif
Return(lRet)

Method AdicMsgSh(oPnl,aMsg,nLin) Class BPMEdit
	Local oSay
	Local oBmp
	Local oFont
	Local oBtn
	Local oBtnMsg
	Local cDesc   := ""
	Local nG      := 0
	Local nLarBtn
	Local aImgErr := {"ger_canc_amarelo.png","ger_canc_laranja.png","ger_canc_vermelho.png","ger_canc_preto.png"}
	Local aTamFts := {}
	Local lIsConn := .F.
	
	oFont := TFont():New("Arial",,,,.T.,,,8,.T.,,,,,,,)
	aTamFts := GetFontPixWidths("Arial",8,.T.,.F.,.F.)
	aMsg[1,4] := Min(aMsg[1,4],Len(aImgErr))
	If nLin == 2

		If aMsg[1,1] <> 0
			cDesc := PadR("ID " + AllTrim(Str(aMsg[1,1])),10)
		Else
			cDesc := STR0013
            lIsConn := .T. 
        Endif
		
		nLarBtn := 0
		For nG := 1 To Len(cDesc)
			nLarBtn += aTamFts[Asc(Substr(cDesc,nG,1))]
		Next
		nLarBtn := Round(nLarBtn * .60,0)
	    
	    //Se for conexão, não ativa link para propriedades. 
	    If !(lIsConn)
	    	oBtn := ThButton():New(nLin,0,cDesc,oPnl, {|| aMsg[2]:OnProperties()} ,nLarBtn,8,oFont)
	    Else 	    
	    	TSay():New(nLin, 2,{||AllTrim(cDesc)},oPnl,,oFont,,,,.T.,,,300,10,,,,,,)
		EndIf
			
		TSay():New(nLin,nLarBtn+2,{||AllTrim(aMsg[1,2])},oPnl,,,,,,.T.,RGB(0,0,0),RGB(166,202,240),300,10,,,,,,)
		       
		
		nLin += 10
		oPnl:nHeight += 10
	Endif
	oBmp := TBitmap():New(nLin,02,100,100,,,.T.,oPnl,,,,.F.,,,,,.T.,,)
	oBmp:SetBmp(aImgErr[aMsg[1,4]])
	If Empty(oBmp:cResName)
		oBmp:SetBmp("ger_canc_vermelho.png")
	Endif
	oBmp:lAutoSize := .T.
	oBmp:lTransparent := .T.
	If Len(aMsg[1]) == 5 .And. !Empty(aMsg[1,5])
		nLarBtn := 0
		For nG := 1 To Len(aMsg[1,3])
			nLarBtn += aTamFts[Asc(Substr(aMsg[1,3],nG,1))]
		Next
		nLarBtn := Round(nLarBtn * .50,0)
		If aMsg[1,4] > 2
			oBtnMsg := ThButton():New(nLin,oBmp:nClientWidth+2,aMsg[1,3],oPnl,{|| MsgAlert(aMsg[1,5])},nLarBtn,8,oFont)
			If aMsg[1,4] > 3
				oBtnMsg:nClrText := CLR_BLACK
			Else
				oBtnMsg:nClrText := CLR_RED
			Endif
		Else
			oBtnMsg := ThButton():New(nLin,oBmp:nClientWidth+2,aMsg[1,3],oPnl,{|| MsgAlert(aMsg[1,5])},nLarBtn,8)
			oBtnMsg:nClrText := RGB(0,0,0)
		Endif
	Else
		If aMsg[1,4] > 2
			oSay := TSay():New(nLin,oBmp:nClientWidth+2,{|| AllTrim(aMsg[1,3])},oPnl,,oFont,,,,.T.,CLR_RED,RGB(166,202,240),300,10,,,,,,)
		Else
			oSay := TSay():New(nLin,oBmp:nClientWidth+2,{|| AllTrim(aMsg[1,3])},oPnl,,,,,,.T.,RGB(0,0,0),RGB(166,202,240),300,10,,,,,,)
		Endif
	Endif
	nLin += 10
	oPnl:nHeight += oBmp:nClientHeight + 5
Return(nLin)
/**/
Method RefazShBox(oDoc) Class BPMEdit
	Default oDoc := ::GetDoc(1)
	
	If oDoc <> Nil
		If ::oShBox <> Nil
			::oShBox:Free()
			::oShBox := Nil
		Endif
		::oShBox := BPMShPad():New(oDoc)
	Endif
Return()
/**/
Method Hide() Class BPMEdit
	If ::oPnlBtn <> Nil
		::oPnlBtn:lVisible := .F.
	Endif
	::lVisible := .F.
Return
/**/
Method Show() Class BPMEdit
	If ::oPnlBtn <> Nil
		::oPnlBtn:lVisible := .T.
	Endif
	::lVisible := .T.
Return
/**/
Method Free() Class BPMEdit
	If ::oPnlBtn <> Nil
		::oPnlBtn:Free()
	Endif
	If ::oPnlErro <> Nil
		::oPnlErro:Free()
	Endif
	::End()
Return
/*
Method RefazShBox() Class BPMEdit
	Local oShBox
	
	oShBox := BPMShPad():New(::GetDoc(1))
	ProcessMessages()
	oShBox:Free()
	oShBox := Nil
Return*/
