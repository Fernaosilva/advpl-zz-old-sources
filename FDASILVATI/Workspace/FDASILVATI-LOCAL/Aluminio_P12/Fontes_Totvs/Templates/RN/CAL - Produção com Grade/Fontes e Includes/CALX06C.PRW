#INCLUDE "CALX06C.ch"
#include "rwmake.ch"

Template Function Calx06c()
Local i1, ns, ccNN, i2
Local lRet := .f.
Local nOpc       := 0
Local bOk        := {|| nOpc:=1,_ccDia01:End()}
Local bCancel    := {|| nOpc:=0,_ccDia01:End()}
Local aColsAnt   := {}
Local aHeaderAnt := {}


CHKTEMPLATE("CAL")

nLAC_Cor := 0
For i1 := 1 to Len(aHeader)
	If     AllTrim(aHeader[i1, 2]) == "LAC_TQTD"
		nLAC_TQTD := i1
	ElseIf AllTrim(aHeader[i1, 2]) == "LAC_TCOD"
		nLAC_TCOD    := i1
	ElseIf AllTrim(aHeader[i1, 2]) == "LAC_COR"
		nLAC_Cor     := i1
	ElseIf AllTrim(aHeader[i1, 2]) == "LAC_QUANT"
		nLAC_QUANT   := i1
	ElseIf AllTrim(aHeader[i1, 2]) == "LAC_PRODUT"
		nLAC_Produto := i1
	ElseIf AllTrim(aHeader[i1, 2]) == "LAC_DESCONT"
		nLAC_DESC    := i1
	ElseIf AllTrim(aHeader[i1, 2]) == "LAC_TPRVEN"
		nLAC_TPRC := i1
	EndIf
Next

ccMasc   := GetMv("MV_MASCGRD")
ccn1     := AT(",", ccMasc)
ccTamP   := Val(Left(CCMasc, CCn1 - 1))             //.. Tamanho da Referencia
ccn2     := AT(",", Substr(ccMasc, ccn1 + 1))
ccTaml   := Val(Substr(ccMasc, ccn1 + 1, ccn2 - 1)) //.. Tamanho das Linhas
ccTamC   := Val(Substr(ccMasc, ccn1 + ccn2 + 1))    //.. Tamanho das Colunas
ccZLin   := Replicate("0", ccTamL)
ccZCol   := Replicate("0", ccTamC)
ccQuant  := &(ReadVar())
ccQuant2 := 0
cCodProd := Trim(aCols[n, nLAC_Produto])
lRet     :=.F.

If nLAC_Cor <> 0 .And. !Empty(aCols[n, nLAC_Cor])
	cCodProd  += aCols[n, nLAC_Cor]
ElseIf Len(cCodProd) <> ccTamp + ccTaml
	MsgBox(Substr(cUsuario, 7, 13) + STR0001) //", Caso nao utilizares a Cor o Produto devera conter a Referencia e a cor juntos "
	Return(.f.)
EndIf

DbSelectArea("SB1")
ccSb1_R := Recno()
ccSb1_O := DbSetOrder()

DbSetOrder(1)
ccRefer := Left(cCodProd, ccTamP + ccTamL)
If     !DbSeek(xFilial("SB1") + ccRefer)
	MsgBox(Substr(cUsuario, 7, 13) + STR0002,STR0003,"INFO") //", Nao existe grade para esta Referencia e Cor "###"Informando"
ElseIf Substr(Sb1->b1_Cod, ccTamp + ccTamL + 1, ccTamc) <> Space(ccTamC)
	ccHaux  := aClone(aHeader)
	ccCaux  := aClone(aCols)
	ccnAux  := n
	aHeader := {}
	aCols   := {}
	n       := 1
	
	aAdd(aCols, {STR0004, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, .F.}) //"Quantidade"
	aAdd(aCols, {STR0005, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, .F.}) //"Prc. Unit."
	
	aAdd(aHeader, {STR0006, "_aColsAtu",  "", 10, 0, ".F.", " ", "C", "xxx"}) //"Tamanhos"
	
	For ns := 1 to 30
		aAdd(aHeader, {Replicate("*", ccTamC), "_aColsAtu", cMascVet, 8, 2, ".F.", " ", "N", "xxx"})
	Next
	
	nUsado := Len(aHeader)
	nsTam  := 1
	ccDesc := Left(Sb1->b1_Desc, 30)
	
	While !Eof() .And. SB1->B1_Filial == xFilial("SB1") .And. Left(Sb1->B1_Cod,ccTamp+ccTaml) == ccRefer
		csTam := Substr(Sb1->B1_Cod, ccTamp + ccTamL + 1, ccTamc)
		If At(AllTrim(csTam), ccCaux[ccnAux, nLAC_TCOD]) <> 0
			ncVar1 := ccCaux[ccnAux, nLAC_TCod ]
			ncVar2 := ccCaux[ccnAux, nLAC_TQtd ]
			ncVar3 := ccCaux[ccnAux, nLAC_TPRC ]
			
			ncQ := nPr := 0
			
			While Len(ncVar1) > 0
				nc1 := At("/", ncVar1)
				nc2 := At("/", ncVar2)
				nc3 := At("/", ncVar3)
				
				If AllTrim(Left(ncVar1 , nc1 - 1)) == AllTrim(csTam)
					ncQ  := Val(Left(ncVar2, nc2 - 1))
					nPr  := Val(Left(ncVar3, nc3 - 1))
					
					If nPr == 0
						nPr  := &("Sb1->B1_Prv"+ Str(M->LAB_MOEDA,1) )
					EndIf
					
					Exit
				End
				
				ncVar1 := Substr(ncVar1, nc1 + 1)
				ncVar2 := Substr(ncVar2, nc2 + 1)
				ncVar3 := Substr(ncVar3, nc3 + 1)
			End
		Else
			ncQ  := 0
			nPr  := &("Sb1->B1_Prv" + Str(M->LAB_MOEDA, 1))
		End
		
		nsTam                  := nsTam + 1
		aHeader[nstam, 1] := cstam
		aCols[1, nsTam]    := ncQ
		aCols[2, nsTam]    := nPr
		aHeader[nstam, 6] := If(Sb1->B1_TpGrade <> "F", ".T.", ".F.")
		DbSkip()
	End
	
	aColsAnt   := aClone(aCols)
	aHeaderAnt := aClone(aHeader)
	
	While .T.
		DEFINE MSDIALOG _ccDia01 TITLE STR0007 + ccDesc FROM 300, 005 TO 458, 713 OF oMainWnd PIXEL //"Tamanhos: "
		oGetDb := GRADE_ML(012, 001, 080, 355, .T., .T.,, 2, "U_CampoOk")
		oGetDb:oBrowse:bAdd       := {|| .F.}
		oGetDb:oBrowse:lVScroll   := .F.
		ACTIVATE MSDIALOG _ccDia01 ON INIT EnchoiceBar(_ccDia01, bOk, bCancel)
		IF nOpc == 1
			ccTotal := 0
			
			For ccNN := 1 to 30
				ccTotal := ccTotal + aCols[1, ccNN + 1]
			Next
			
			If ccQuant == ccTotal
				lRet:=.T.
				Exit
			Else
				MsgStop(Substr(cUsuario,7,13) + STR0008+ str(cctotal,7,2)) //", Total da grade nao confere com o total Geral "
			EndIf
		Else
			lRet := .F.
			Exit
		EndIf
	End
	
	If nOpc == 1
		cTam := cQtd := cPrc := ""
		For i2 := 2 To 31
			If aCols[1, i2] > 0
				cTam  := cTam  + AllTrim(aHeader[i2, 1]) + "/"
				cQtd  := cQtd  + Str(aCols[1, i2], 4, 0) + "/"
				cPrc  := cPrc  + Str(aCols[2, i2], nCasasTam, nCasasDec) + "/"
			Else
				If aColsAnt[1, i2] > 0
					cTam  := cTam  + AllTrim(aHeaderAnt[i2, 1]) + "/"
					cQtd  := cQtd  + Str(0, 4, 0) + "/"
					cPrc  := cPrc  + Str(0, nCasasTam, nCasasDec) + "/"
				EndIf
			End
		Next
		
		ccCaux[ccnAux, nLAC_TCOD ] := cTam
		ccCaux[ccnAux, nLAC_TQTD ] := cQtd
		ccCaux[ccnAux, nLAC_TPRC ] := cPrc
		ccCaux[ccnAux, nLAC_QUANT] := ccQuant
	EndIf
	aHeader := aClone(ccHaux)
	aCols   := aClone(ccCaux)
	n       := ccnaux
	nUsado  := Len(aHeader)
Endif

DbSelectArea("SB1")
DbSetOrder(ccSb1_O)
DbGoto(ccSb1_R)
Return(lRet)


Function GRADE_ML(nTop,nLeft,nBottom,nRight,lAlter,lDeleta,cLinhaOk,nFreeze,cCampoOk)
Local nOpc := 3, aSavRot, lNeedRest := .f., oGetDados

If Type("aRotina") == "A"
	lNeedRest := .t.
	aSavRot := aClone(aRotina)
EndIf

Private aRotina := {{"RDMAKE", "SIGAIXB", 0, If(lAlter, 3, 2)}}

AADD(aRotina, aClone(aRotina[1]))
AADD(aRotina, aClone(aRotina[1]))

oGetDados := MsGetDados():New(nTop, nLeft, nBottom, nRight, nOpc, cLinhaOk,,,lDeleta,,nFreeze,,,cCampoOk)

If lNeedRest
	aRotina := aClone(aSavRot)
EndIf
Return oGetDados

User Function CampoOk()
Local cAlias := Alias(), nCol := 0,lRet:=.T.
If oGetDb:oBrowse:nRowPos == 1
	
	cItemGrd := ccCaux[ccnaux, aScan(aPosCod, "LAC_ITEM"  )]
	cProdGrd := ccCaux[ccnaux, aScan(aPosCod, "LAC_PRODUT"  )]
	cCorGrd  := ccCaux[ccnaux, aScan(aPosCod, "LAC_COR"  )]
	_cProd   :=Alltrim(CPRODGRD)+Alltrim(CCORGRD)+Alltrim(aHeader[oGetDb:oBrowse:nColPos,1])
	
	dbSelectArea("SC6")
	dbOrderNickname("SC6_LINGRD")
	dbSeek(xFilial("SC6")+M->LAB_Num+cItemGrd,.F.)
	While ! Eof() .And. SC6->C6_Filial   ==xFilial("SC6")   .And.;
		SC6->C6_Num   ==M->LAB_Num .And.;
		SC6->C6_LinGrd==cItemGrd        .And.;
		lRet
		If ! Empty(SC6->C6_NumOP)
			lRet :=.F.
		Endif
		dbskip()
	End
	If ! lRet
		MsgStop(STR0009) //"<ATENCAO> Item do Pedido ja possui OP,  a quantidade nao pode ser alterada"
	Endif
	
	dbSelectArea("SB1")
	dbSetorder(1)
	dbSeek(xFilial("SB1")+SubStr(_cProd+Space(15),1,15),.F.)
	If Found() .And. SB1->B1_Ativo=="N"
		MsgStop(STR0010) //"<ATENCAO> Produto Inativo"
		lRet :=.F.
	Endif
	
	
	For nCol := oGetDb:oBrowse:nColPos + 1 To Len(aCols[1]) - 1
		If aHeader[nCol, 1] <> Replicate("*", ccTamC)
			aCols[1, nCol] := _aColsAtu
		EndIf
	Next
EndIf  
DbSelectArea(cAlias)
Return(lRet)
