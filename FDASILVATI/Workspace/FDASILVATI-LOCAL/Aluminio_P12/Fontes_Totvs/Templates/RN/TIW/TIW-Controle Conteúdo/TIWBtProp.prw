#INCLUDE "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTIWBtProp บ Autor ณCarlos A. Gomes Jr. บ Data ณ  10/25/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Botao de Propiedades de Conteudo.                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7 - TIW - Templates de Implantacao Wizard                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function TIWBtProp(nOpc)

Local	oFldItens2, lOk := .F.							,;
		aFldPrompt2	:= {}										,;
		aCab01		:= {}										,;
		aRet01		:= {}										,;
		aRet02		:= {}										,;
		aRet03		:= {}										,;
		aRet04		:= {}										,;		
		cSeek01		:= '"' + xFilial("LDO") + '"'				,;
		cWhile01	:= "!EOF() .And. LDO_FILIAL==" + cSeek01	,;
		cSeek02		:= '"' + xFilial("LDL") + '"'				,;
		cWhile02	:= "!EOF() .And. LDL_FILIAL==" + cSeek02	,;
		cSeek03		:= '"' + xFilial("LDZ") + '"'				,;
		cWhile03	:= "!EOF() .And. LDZ_FILIAL==" + cSeek03		,;
		cSeek04		:= '"' + xFilial("LDN") + '"'				,;
		cWhile04	:= "!EOF() .And. LDN_FILIAL==" + cSeek03

Private	oDlg2
Private	oLbx01,oLbx02,oLbx03,oLbx04
Private	aLin01,aLin02,aLin03,aLin04
Private lMark01	:= .F.	,;
		lMark02	:= .F.	,;
		lMark03	:= .F.	,;
		lMark04	:= .F.

Private oOk     := LoadBitMap(GetResources(), "LBTIK")        	// Bitmap utilizado no Lisbox  (Marcado)
Private oNo     := LoadBitMap(GetResources(), "LBNO")			// Bitmap utilizado no Lisbox  (Desmarcado)
Private oNever  := LoadBitMap(GetResources(), "BR_VERMELHO")	// Bitmap utilizado no Lisbox  (Desabilitado)

DEFINE MSDIALOG oDlg2 TITLE "Propiedades" FROM 5,30 TO 25,80

aFldPrompt2 := {}
AAdd(aFldPrompt2,'Versoes')		//01
AAdd(aFldPrompt2,'Modulos')		//02
AAdd(aFldPrompt2,'Paises') 		//03
AAdd(aFldPrompt2,'Segmentos')	//04
oFldItens2:= TFolder():New( 12,0,aFldPrompt2,{''},oDlg2,,,,.T.,,198,140,)
oFldItens2:cToolTip       := ''
oFldItens2:lShowHint      := .F.

aRet01	:= LocxGrid("LDO",cWhile01,,.T.,".F.",cSeek01,1)
aCab01	:= AClone(aRet01[3])
aLin01	:= AClone(aRet01[5])
aTam01	:= AClone(aRet01[4])
aCpo01	:= AClone(aRet01[1])

If Len(aProp) == 0 .And. !Inclui
	LDR->(DbSetOrder(2))
	If LDR->(DbSeek(xFilial("LDR")+M->LDP_CODIGO+"*"))
		aEval( aLin01 , { |x,y| aLin01[y,1] := 1 })
	Else
		aEval( aLin01 , { |x,y| aLin01[y,1] := If(LDR->(DbSeek(xFilial("LDR")+M->LDP_CODIGO+aLin01[y,2])),1,-1)})
	EndIf
ElseIf Len(aProp) > 0
	aLin01	:= aClone(aProp[1])
EndIf

oLbx01 := TwBrowse():New(000,000,000,000,,aCab01,aTam01,oFldItens2:aDialogs[1],,,,,,,,,,,,.F.,,.T.,{|| (nOpc==3 .Or. nOpc==4) },.F.,,,)
oLbx01:nHeight  := (__DlgHeight(oFldItens2:aDialogs[1])*2) - 30
oLbx01:nWidth   := __DlgWidth(oFldItens2:aDialogs[1])*2
oLbx01:lColDrag := .T.
oLbx01:nFreeze  := 1
oLbx01:SetArray(aLin01)
oLbx01:bLine:= LocxBLin('oLbx01',aCpo01,.T.)
oLbx01:bLDblClick :={ || ChgMarkLb(oLbx01,aLin01,{|| .T. },.T.) }

oChk01 := TCHECKBOX():Create(oFldItens2:aDialogs[1])
oChk01:cName := "oChk01"
oChk01:cCaption := "Marcar Todos"
oChk01:cMsg := "Clique aqui para marcar ou desmarcar todos itens."
oChk01:nLeft := 11
oChk01:nTop := 230
oChk01:nWidth := 113
oChk01:nHeight := 17
oChk01:lShowHint := .F.
oChk01:lReadOnly := .F.
oChk01:Align := 0
oChk01:cVariable := "lMark01"
oChk01:lVisibleControl := .T.
oChk01:bLClicked := {|| TIWInvMark(1) } //lMark01

aRet02	:= LocxGrid("LDL",cWhile02,,.T.,".F.",cSeek02,2)
aCab02	:= AClone(aRet02[3])
aLin02	:= AClone(aRet02[5])
aTam02	:= AClone(aRet02[4])
aCpo02	:= AClone(aRet02[1])

If Len(aProp) == 0 .And. !Inclui
	LDR->(DbSetOrder(3))
	If LDR->(DbSeek(xFilial("LDR")+M->LDP_CODIGO+"**"))
		aEval( aLin02 , { |x,y| aLin02[y,1] := 1 })
	Else
		aEval( aLin02 , { |x,y| aLin02[y,1] := If(LDR->(DbSeek(xFilial("LDR")+M->LDP_CODIGO+aLin02[y,2])),1,-1)})
	EndIf
ElseIf Len(aProp) > 0
	aLin02	:= aClone(aProp[2])
EndIf

oLbx02 := TwBrowse():New(000,000,000,000,,aCab02,aTam02,oFldItens2:aDialogs[2],,,,,,,,,,,,.F.,,.T.,{|| (nOpc==3 .Or. nOpc==4) },.F.,,,)
oLbx02:nHeight  := (__DlgHeight(oFldItens2:aDialogs[2])*2) - 30
oLbx02:nWidth   := __DlgWidth(oFldItens2:aDialogs[2])*2
oLbx02:lColDrag := .T.
oLbx02:nFreeze  := 1
oLbx02:SetArray(aLin02)
oLbx02:bLine:= LocxBLin('oLbx02',aCpo02,.T.)
oLbx02:bLDblClick :={ || ChgMarkLb(oLbx02,aLin02,{|| .T. },.T.) }

oChk02 := TCHECKBOX():Create(oFldItens2:aDialogs[2])
oChk02:cName := "oChk02"
oChk02:cCaption := "Marcar Todos"
oChk02:cMsg := "Clique aqui para marcar ou desmarcar todos itens."
oChk02:nLeft := 11
oChk02:nTop := 230
oChk02:nWidth := 113
oChk02:nHeight := 17
oChk02:lShowHint := .F.
oChk02:lReadOnly := .T.
oChk02:Align := 0
oChk02:cVariable := "lMark02"
oChk02:lVisibleControl := .T.
oChk02:bLClicked := {|| TIWInvMark(2) }

aRet03	:= LocxGrid("LDZ",cWhile03,,.T.,".F.",cSeek03,1)
aCab03	:= AClone(aRet03[3])
aLin03	:= AClone(aRet03[5])
aTam03	:= AClone(aRet03[4])
aCpo03	:= AClone(aRet03[1])

If Len(aProp) == 0 .And. !Inclui
	LDR->(DbSetOrder(6))
	If LDR->(DbSeek(xFilial("LDR")+M->LDP_CODIGO+"******"))
		aEval( aLin03 , { |x,y| aLin03[y,1] := 1 })
	Else
		aEval( aLin03 , { |x,y| aLin03[y,1] := If(LDR->(DbSeek(xFilial("LDR")+M->LDP_CODIGO+aLin03[y,2])),1,-1)})
	EndIf
ElseIf Len(aProp) > 0
	aLin03	:= aClone(aProp[3])
EndIf

oLbx03 := TwBrowse():New(000,000,000,000,,aCab03,aTam03,oFldItens2:aDialogs[3],,,,,,,,,,,,.F.,,.T.,{|| (nOpc==3 .Or. nOpc==4) },.F.,,,)
oLbx03:nHeight  := (__DlgHeight(oFldItens2:aDialogs[3])*2) - 30
oLbx03:nWidth   := __DlgWidth(oFldItens2:aDialogs[3])*2
oLbx03:lColDrag := .T.
oLbx03:nFreeze  := 1
oLbx03:SetArray(aLin03)
oLbx03:bLine:= LocxBLin('oLbx03',aCpo03,.T.)
oLbx03:bLDblClick :={ || ChgMarkLb(oLbx03,aLin03,{|| .T. },.T.) }

oChk03 := TCHECKBOX():Create(oFldItens2:aDialogs[3])
oChk03:cName := "oChk03"
oChk03:cCaption := "Marcar Todos"
oChk03:cMsg := "Clique aqui para marcar ou desmarcar todos itens."
oChk03:nLeft := 11
oChk03:nTop := 230
oChk03:nWidth := 113
oChk03:nHeight := 17
oChk03:lShowHint := .F.
oChk03:lReadOnly := .F.
oChk03:Align := 0
oChk03:cVariable := "lMark03"
oChk03:lVisibleControl := .T.
oChk03:bLClicked := {|| TIWInvMark(3) }

aRet04	:= LocxGrid("LDN",cWhile04,,.T.,".F.",cSeek04,1)
aCab04	:= AClone(aRet04[3])
aLin04	:= AClone(aRet04[5])
aTam04	:= AClone(aRet04[4])
aCpo04	:= AClone(aRet04[1])

If Len(aProp) == 0 .And. !Inclui
	LDR->(DbSetOrder(4))
	If LDR->(DbSeek(xFilial("LDR")+M->LDP_CODIGO+"**"))
		aEval( aLin04 , { |x,y| aLin04[y,1] := 1 })
	Else
		aEval( aLin04 , { |x,y| aLin04[y,1] := If(LDR->(DbSeek(xFilial("LDR")+M->LDP_CODIGO+aLin04[y,2])),1,-1)})
	EndIf
ElseIf Len(aProp) > 0
	aLin04	:= aClone(aProp[4])
EndIf

oLbx04 := TwBrowse():New(000,000,000,000,,aCab04,aTam04,oFldItens2:aDialogs[4],,,,,,,,,,,,.F.,,.T.,{|| (nOpc==3 .Or. nOpc==4) },.F.,,,)
oLbx04:nHeight  := (__DlgHeight(oFldItens2:aDialogs[4])*2) -30
oLbx04:nWidth   := __DlgWidth(oFldItens2:aDialogs[4])*2
oLbx04:lColDrag := .T.
oLbx04:nFreeze  := 1
oLbx04:SetArray(aLin04)
oLbx04:bLine:= LocxBLin('oLbx04',aCpo04,.T.)
oLbx04:bLDblClick :={ || ChgMarkLb(oLbx04,aLin04,{|| .T. },.T.) }

oChk04 := TCHECKBOX():Create(oFldItens2:aDialogs[4])
oChk04:cName := "oChk04"
oChk04:cCaption := "Marcar Todos"
oChk04:cMsg := "Clique aqui para marcar ou desmarcar todos itens."
oChk04:nLeft := 11
oChk04:nTop := 230
oChk04:nWidth := 113
oChk04:nHeight := 17
oChk04:lShowHint := .F.
oChk04:lReadOnly := .F.
oChk04:Align := 0
oChk04:cVariable := "lMark04"
oChk04:lVisibleControl := .T.
oChk04:bLClicked := {|| TIWInvMark(4) }

ACTIVATE MSDIALOG oDlg2 ON INIT EnchoiceBar(oDlg2,{|| lOkProp:=VBtOk() },{|| oDlg2:End()},,)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Carlos A. Gomes Jr.บ Data ณ  10/23/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Marcar e desmarcar todos itens                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TIWInvMark(nFold)

Do Case
	Case nFold == 1  
		lMark01 := !lMark01
		aEval( aLin01 , { |x,y| aLin01[y,1] := If(lMark01,1,-1)})
	Case nFold == 2
		lMark02 := !lMark02
		aEval( aLin02 , { |x,y| aLin02[y,1] := If(lMark02,1,-1)})
	Case nFold == 3
		lMark03 := !lMark03
		aEval( aLin03 , { |x,y| aLin03[y,1] := If(lMark03,1,-1)})
	Case nFold == 4
		lMark04 := !lMark04
		aEval( aLin04 , { |x,y| aLin04[y,1] := If(lMark04,1,-1)})
	
EndCase

Return


Static Function VBtOk

Local	lTem01 := .F.
Local	lTem02 := .F.
Local	lTem03 := .F.
Local	lTem04 := .F.

aEval( aLin01 , { |x,y| lTem01 := Iif(aLin01[y,1]==1,.T.,lTem01) } )
aEval( aLin02 , { |x,y| lTem02 := Iif(aLin02[y,1]==1,.T.,lTem02) } )
aEval( aLin03 , { |x,y| lTem03 := Iif(aLin03[y,1]==1,.T.,lTem03) } )
aEval( aLin04 , { |x,y| lTem04 := Iif(aLin04[y,1]==1,.T.,lTem04) } )

If !(lTem01 .And. lTem02 .And. lTem03 .And. lTem04)
	MsgAlert("Escolha pelo menos um item em cada pasta!")
	Return .F.
EndIf

aProp	:= {}
aAdd(aProp,aClone(aLin01))
aAdd(aProp,aClone(aLin02))
aAdd(aProp,aClone(aLin03))
aAdd(aProp,aClone(aLin04))

oDlg2:End()

Return .T.