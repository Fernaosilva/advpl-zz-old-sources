// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 27     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#Include "OFIXX002.ch"
#Include "Protheus.ch"

/*/{Protheus.doc} mil_ver
Versao do fonte modelo novo
@author Andre Luis Almeida
@since 05/12/2017
@version undefined

@type function
/*/
Static Function mil_ver()
	If .F.
		mil_ver()
	EndIf
Return "007589_1"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ OFIXX002 ³ Autor ³  Andre Luis Almeida   ³ Data ³ 21/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Conferencia de Itens do Orcamento por Cod.Barra            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFIXX002(cNumOrc)
Local lRet := .t.
Local aObjects := {} , aInfo := {}
Local aSizeHalf  := MsAdvSize(.t.)
Local nCntFor
//
Private overde   := LoadBitmap( GetResources(), "BR_verde")
Private overmelho:= LoadBitmap( GetResources(), "BR_vermelho")
Private cCod := space(TamSX3("B1_CODITE")[1])
Private nQtd := 1
Private aPos := {}
//
DbSelectArea("SX6")
DbSetOrder(1)
If !DbSeek(xFilial("SX6")+"MV_DIVITE")
	RecLock("SX6",.t.)
	SX6->X6_FIL     := xFilial("SX6")
	SX6->X6_VAR     := "MV_DIVITE"
	SX6->X6_TIPO    := "C"
	SX6->X6_DESCRIC := STR0014
	SX6->X6_DSCSPA  := SX6->X6_DESCRIC
	SX6->X6_DSCENG  := SX6->X6_DESCRIC
	SX6->X6_DESC1   := ""
	SX6->X6_DSCSPA1 := SX6->X6_DESC1
	SX6->X6_DSCENG1 := SX6->X6_DESC1
	SX6->X6_DESC2   := ""
	SX6->X6_DSCSPA2 := SX6->X6_DESC2
	SX6->X6_DSCENG2 := SX6->X6_DESC2
	SX6->X6_CONTEUD := "65"
	SX6->X6_CONTSPA := SX6->X6_CONTEUD
	SX6->X6_CONTENG := SX6->X6_CONTEUD
	SX6->X6_PROPRI  := "S"
	SX6->X6_PYME    := "S"
	MsUnLock()
EndIf
//
If !DbSeek(xFilial("SX6")+"MV_DIVLOC")
	RecLock("SX6",.t.)
	SX6->X6_FIL     := xFilial("SX6")
	SX6->X6_VAR     := "MV_DIVLOC"
	SX6->X6_TIPO    := "C"
	SX6->X6_DESCRIC := STR0015
	SX6->X6_DSCSPA  := SX6->X6_DESCRIC
	SX6->X6_DSCENG  := SX6->X6_DESCRIC
	SX6->X6_DESC1   := ""
	SX6->X6_DSCSPA1 := SX6->X6_DESC1
	SX6->X6_DSCENG1 := SX6->X6_DESC1
	SX6->X6_DESC2   := ""
	SX6->X6_DSCSPA2 := SX6->X6_DESC2
	SX6->X6_DSCENG2 := SX6->X6_DESC2
	SX6->X6_CONTEUD := " "
	SX6->X6_CONTSPA := SX6->X6_CONTEUD
	SX6->X6_CONTENG := SX6->X6_CONTEUD
	SX6->X6_PROPRI  := "S"
	SX6->X6_PYME    := "S"
	MsUnLock()
EndIf
//

DBSelectArea("VS1")
DBSetOrder(1)
DBSeek(xFilial("VS1")+cNumOrc)
aIte := {}
DbSelectArea("VS3")
DbSetOrder(2)
DbSeek(xFilial("VS3")+cNumOrc)
Do While !Eof() .and. VS3->VS3_FILIAL == xFilial("VS3") .and. VS3->VS3_NUMORC == VS1->VS1_NUMORC
	DbSelectArea("SB1")
	DbSetOrder(7)
	DbSeek( xFilial("SB1")+VS3->VS3_GRUITE+VS3->VS3_CODITE)
	DbSelectArea("SB5")
	DbSetOrder(1)
	DbSeek( xFilial("SB5")+SB1->B1_COD)
	DbSelectArea("VS3")
	Aadd(aIte,{;
	VS3->VS3_QTDITE==VS3->VS3_QTDCON,;
	VS3->VS3_GRUITE,;
	VS3->VS3_CODITE,;
	SB1->B1_DESC,;
	VS3->VS3_QTDCON,;
	VS3->VS3_QTDITE,;
	SB1->B1_CODBAR,;
	SB1->B1_COD,;
	FM_PRODSBZ(SB1->B1_COD,"SB5->B5_LOCALI2"),;
	SB1->B1_PESBRU,;
	SB1->B1_QE,;
	VS3->VS3_NUMLOT,;
	VS3->VS3_LOTECT,;
	VS3->VS3_LOCAL,;
	SB1->B1_COD,;
	VS3->(RecNo()) } )
	DbSkip()
EndDo
If len(aIte) == 0
	Aadd(aIte,{.f.,"","","",0,0,"","","",0,0,"","","","",0})
Else
	aSort(aIte,1,,{|x,y| x[2]+x[3] < y[2]+y[3] })
EndIf
//
for nCntFor := 1 to Len(aSizeHalf)
	aSizeHalf[nCntFor] := INT(aSizeHalf[nCntFor] * 0.8)
next
aInfo := { aSizeHalf[ 1 ], aSizeHalf[ 2 ],aSizeHalf[ 3 ] ,aSizeHalf[ 4 ], 3, 3 } // Tamanho total da tela
AAdd( aObjects, { 0, 120, .T., .T. } )
AAdd( aObjects, { 0, 50, .T., .F. } )
aPos := MsObjSize( aInfo, aObjects )
//
if GetNewPar("MV_MIL0046","S") == "S"
	DEFINE MSDIALOG oConfBarra FROM aSizeHalf[7],0 TO aSizeHalf[6], aSizeHalf[5] TITLE (STR0001) OF oMainWnd  PIXEL
	@ aPos[1,1],aPos[1,2] LISTBOX oLbIte FIELDS HEADER (""),;  //"Status"
	RetTitle("B1_GRUPO"),;  //"Grupo"
	RetTitle("B1_CODITE"),;  //"Cod.Item"
	RetTitle("B1_COD"),;  //"Codigo"
	RetTitle("B1_DESC"),;  //"Descricao" 
	RetTitle("VS3_LOCAL"),;  //"Local" 
	RetTitle("B5_LOCALI2"),;  // "Locacao"
	RetTitle("B1_PESBRU"),;
	RetTitle("B1_QE"),;
	(STR0002),;  //"Qtd.Conferencia"
	(STR0012),;   // <<-----
	RetTitle("VS3_NUMLOT"),;
	RetTitle("VS3_LOTECT"),;
	COLSIZES 10,18,60,60,70,40,30,40,40,40,40,40,40 SIZE aPos[1,4],aPos[1,3] OF oConfBarra PIXEL ON DBLCLICK  FS_ALTQTD(oLbIte:nAt) // <<-----
	oLbIte:SetArray(aIte)
	oLbIte:bLine := { || {If(aIte[oLbIte:nAt,1],overde,overmelho),;
	aIte[oLbIte:nAt,2] ,;
	aIte[oLbIte:nAt,3] ,;
	aIte[oLbIte:nAt,15] ,;
	aIte[oLbIte:nAt,4] ,;
	aIte[oLbIte:nAt,14] ,;
	aIte[oLbIte:nAt,9] ,;
	Transform(aIte[oLbIte:nAt,10],"@E 999,999.9999" ),;
	Transform(aIte[oLbIte:nAt,11],"@E 999,999,9999" ),;
	Transform(aIte[oLbIte:nAt,5],"@E 999,999.9999"),;
	Transform(aIte[oLbIte:nAt,6],"@E 999,999.9999"),;
	aIte[oLbIte:nAt,12],;
	aIte[oLbIte:nAt,13] }}  // <<-----
else
	DEFINE MSDIALOG oConfBarra FROM aSizeHalf[7],0 TO aSizeHalf[6], aSizeHalf[5] TITLE (STR0001) OF oMainWnd  PIXEL
	@ aPos[1,1],aPos[1,2] LISTBOX oLbIte FIELDS HEADER (""),;  //"Status"
	RetTitle("B1_GRUPO"),;  //"Grupo"
	RetTitle("B1_CODITE"),;  //"Cod.Item"
	RetTitle("B1_COD"),;  //"Codigo"
	RetTitle("B1_DESC"),;  //"Descricao"
	RetTitle("VS3_LOCAL"),;  //"Local" 
	RetTitle("B5_LOCALI2"),;  // "Locacao"
	RetTitle("B1_PESBRU"),;
	RetTitle("B1_QE"),;
	(STR0002),;  //"Qtd.Conferencia"
	RetTitle("VS3_NUMLOT"),;
	RetTitle("VS3_LOTECT"),;
	COLSIZES 10,18,60,60,70,40,30,40,40,40,40,40 SIZE aPos[1,4],aPos[1,3] OF oConfBarra PIXEL ON DBLCLICK  FS_ALTQTD(oLbIte:nAt) // <<-----
	oLbIte:SetArray(aIte)
	oLbIte:bLine := { || {If(aIte[oLbIte:nAt,1],overde,overmelho),;
	aIte[oLbIte:nAt,2] ,;
	aIte[oLbIte:nAt,3] ,;
	aIte[oLbIte:nAt,15] ,;
	aIte[oLbIte:nAt,4] ,;
	aIte[oLbIte:nAt,14] ,;
	aIte[oLbIte:nAt,9] ,;
	Transform(aIte[oLbIte:nAt,10],"@E 999,999.9999" ),;
	Transform(aIte[oLbIte:nAt,11],"@E 999,999,9999" ),;
	Transform(aIte[oLbIte:nAt,5],"@E 999,999.9999"),;
	aIte[oLbIte:nAt,12],;
	aIte[oLbIte:nAt,13] }}  // <<-----
endif
if ExistBlock("OXX002BTN1")
	ExecBlock("OXX002BTN1",.f.,.f.)
Endif
@ aPos[2,1]+26,aPos[2,2] SAY STR0004 SIZE 50,08 OF oConfBarra PIXEL COLOR CLR_BLUE
@ aPos[2,1]+26,aPos[2,2]+50 MSGET oCod VAR cCod VALID If(!Empty(cCod),(FS_TIK(1),.f.),.t.) SIZE 55,08 OF oConfBarra PIXEL COLOR CLR_BLUE
@ aPos[2,1]+26,aPos[2,2]+150 SAY STR0003 SIZE 40,08 OF oConfBarra PIXEL COLOR CLR_BLUE
@ aPos[2,1]+26,aPos[2,2]+200 MSGET oQtd VAR nQtd VALID (nQtd>=0) PICTURE "@E 999,999,999.9999" SIZE 50,08 OF oConfBarra PIXEL COLOR CLR_BLUE
@ aPos[2,1]+26,aPos[2,2]+280 BUTTON oLiberar PROMPT STR0011 OF oConfBarra SIZE 42,10 PIXEL ACTION If(!FS_LIBERAR(),oCod:SetFocus(),oConfBarra:End())
@ aPos[2,1]+36,aPos[2,2]+280 BUTTON oSair PROMPT STR0010 OF oConfBarra SIZE 42,10 PIXEL ACTION If(!FS_SAIR(),oCod:SetFocus(),oConfBarra:End())
oCod:SetFocus()
ACTIVATE MSDIALOG oConfBarra CENTER
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_TIK   ³ Autor ³  Andre Luis Almeida   ³ Data ³ 21/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida campo codigo.								          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_TIK(nOri)
Local nPos := 0
Local ni   := 0
Local lAtu := .f.
Local lErroConf := .f.
Local nCntFor
Local nCntFor2

lTemRepet := .f.
for nCntFor := 1 to Len(aIte)
	for nCntFor2 := 1 to Len(aIte)
		if nCntFor != nCntFor2
			if aIte[nCntFor,2] + aIte[nCntFor,3] ==  aIte[nCntFor2,2] + aIte[nCntFor2,3]
				lTemRepet := .t.
			endif
		endif
	next
next

if lTemRepet
	if nOri == 1
		MsgStop(STR0016)
		return.f.
	endif
	nPos := oLbIte:nAt
	lAtu := aIte[nPos,1]
	aIte[nPos,1] := .f.
	If nQtd > 0
		if aIte[nPos,5] + nQtd > aIte[nPos,6]
			MsgAlert(STR0007,STR0005)
			lErroConf := .t.
		else
			aIte[nPos,5] += nQtd
		endif
		If aIte[nPos,5] == aIte[nPos,6]
			aIte[nPos,1] := .t.
		EndIf
	Else
		aIte[nPos,5] := 0
	EndIf
	If !lErroConf
		DbSelectArea("VS3")
		If aIte[nPos,16] > 0
			DbGoTo(aIte[nPos,16])
			DbSelectArea("VS3")
			RecLock("VS3",.F.)
			VS3->VS3_QTDCON := aIte[nPos,5]
			MsUnlock()
		EndIf
		cCod := space(TamSX3("B1_CODITE")[1])
		oLbIte:SetArray(aIte)
		if GetNewPar("MV_MIL0046","S") == "S"
			oLbIte:bLine := { || {If(aIte[oLbIte:nAt,1],overde,overmelho),;
			aIte[oLbIte:nAt,2] ,;
			aIte[oLbIte:nAt,3] ,;
			aIte[oLbIte:nAt,15] ,;
			aIte[oLbIte:nAt,4] ,;
			aIte[oLbIte:nAt,14] ,;
			aIte[oLbIte:nAt,9] ,;
			Transform(aIte[oLbIte:nAt,10],"@E 999,999.9999" ),;
			Transform(aIte[oLbIte:nAt,11],"@E 999,999,9999" ),;
			Transform(aIte[oLbIte:nAt,5],"@E 999,999.9999"),;
			Transform(aIte[oLbIte:nAt,6],"@E 999,999.9999"),;
			aIte[oLbIte:nAt,12],;
			aIte[oLbIte:nAt,13] }}  // <<-----
		else
			oLbIte:bLine := { || {If(aIte[oLbIte:nAt,1],overde,overmelho),;
			aIte[oLbIte:nAt,2] ,;
			aIte[oLbIte:nAt,3] ,;
			aIte[oLbIte:nAt,15] ,;
			aIte[oLbIte:nAt,4] ,;
			aIte[oLbIte:nAt,14] ,;
			aIte[oLbIte:nAt,9] ,;
			Transform(aIte[oLbIte:nAt,10],"@E 999,999.9999" ),;
			Transform(aIte[oLbIte:nAt,11],"@E 999,999,9999" ),;
			Transform(aIte[oLbIte:nAt,5],"@E 999,999.9999"),;
			aIte[oLbIte:nAt,12],;
			aIte[oLbIte:nAt,13] }}  // <<-----
		endif
		oLbIte:nAt := 1
		oLbIte:SetFocus()
		oLbIte:Refresh()
	EndIf
else
	If !Empty(cCod)
		nPos := aScan(aIte,{|x| x[7] == left(cCod,TamSX3("B1_CODBAR")[1]) })
		If nPos == 0
			nPos := aScan(aIte,{|x| x[8] == left(cCod,TamSX3("B1_COD")[1]) })
			If nPos == 0
				cGrp := ""
				For ni := 1 to len(aIte)
					If left(cCod,TamSX3("B1_CODITE")[1]) == aIte[ni,3]
						If Empty(cGrp)
							cGrp := aIte[ni,2]
							FG_POSSB1("cCod","SB1->B1_COD","cGrp")
						Else
							FG_POSSB1("cCod","SB1->B1_COD")
							Exit
						EndIf
					EndIf
				Next
				nPos := aScan(aIte,{|x| x[8] == left(cCod,TamSX3("B1_COD")[1]) })
			EndIf
		EndIf
		If nPos > 0
			oLbIte:nAt := nPos
			lAtu := aIte[nPos,1]
			aIte[nPos,1] := .f.
			If nQtd > 0
				if aIte[nPos,5] + nQtd > aIte[nPos,6]
					MsgAlert(STR0007,STR0005)
					lErroConf := .t.
				else
					aIte[nPos,5] += nQtd
				endif
				If aIte[nPos,5] == aIte[nPos,6]
					aIte[nPos,1] := .t.
				EndIf
			Else
				aIte[nPos,5] := 0
			EndIf
			If !lErroConf
				DbSelectArea("VS3")
				If aIte[nPos,16] > 0
					DbGoTo(aIte[nPos,16])
					DbSelectArea("VS3")
					RecLock("VS3",.F.)
					VS3->VS3_QTDCON := aIte[nPos,5]
					MsUnlock()
				EndIf
			EndIf
		Else
			MsgAlert(STR0006,STR0005)
			if ExistBlock("OX002NEX")
				ExecBlock("OX002NEX",.f.,.f., {aIte} )
			endif
		EndIf
		cCod := space(TamSX3("B1_CODITE")[1])
		oLbIte:SetArray(aIte)
		
		if GetNewPar("MV_MIL0046","S") == "S"
			oLbIte:bLine := { || {If(aIte[oLbIte:nAt,1],overde,overmelho),;
			aIte[oLbIte:nAt,2] ,;
			aIte[oLbIte:nAt,3] ,;
			aIte[oLbIte:nAt,15] ,;
			aIte[oLbIte:nAt,4] ,;
			aIte[oLbIte:nAt,14] ,;
			aIte[oLbIte:nAt,9] ,;
			Transform(aIte[oLbIte:nAt,10],"@E 999,999.9999" ),;
			Transform(aIte[oLbIte:nAt,11],"@E 999,999,9999" ),;
			Transform(aIte[oLbIte:nAt,5],"@E 999,999.9999"),;
			Transform(aIte[oLbIte:nAt,6],"@E 999,999.9999"),;
			aIte[oLbIte:nAt,12],;
			aIte[oLbIte:nAt,13] }}  // <<-----
		else
			oLbIte:bLine := { || {If(aIte[oLbIte:nAt,1],overde,overmelho),;
			aIte[oLbIte:nAt,2] ,;
			aIte[oLbIte:nAt,3] ,;
			aIte[oLbIte:nAt,15] ,;
			aIte[oLbIte:nAt,4] ,;
			aIte[oLbIte:nAt,14] ,;
			aIte[oLbIte:nAt,9] ,;
			Transform(aIte[oLbIte:nAt,10],"@E 999,999.9999" ),;
			Transform(aIte[oLbIte:nAt,11],"@E 999,999,9999" ),;
			Transform(aIte[oLbIte:nAt,5],"@E 999,999.9999"),;
			aIte[oLbIte:nAt,12],;
			aIte[oLbIte:nAt,13] }}  // <<-----
		endif
		oLbIte:nAt := 1
		oLbIte:SetFocus()
		oLbIte:Refresh()
	EndIf
endif
nQtd := 1
oQtd:Refresh()
oCod:Refresh()
oCod:SetFocus()
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FS_LIBERAR³ Autor ³  Andre Luis Almeida   ³ Data ³ 21/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Libera itens conferidos									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_LIBERAR()
Local ni := 0
Local nEx:= 0
Local aAuxItens := {}
Local cFaseConfer := Alltrim(GetNewPar("MV_MIL0095","4")) // Fase de Conferencia e Separacao

Local nTamAEstq := 0
Local nPosAEstq
Local nUltPos
Local oPeca := DMS_Peca():New()
Local l261IntWMS := a261IntWMS()

Local lExcluiItem	:= .f.
Local aResDel		:= {}
Local aExcItem		:= {}
Local lMostraMsg 	:= .t.
Local nContItem		:= 0

Local lESTNEG       := ( GetNewPar("MV_ESTNEG","S") == "S" )
Local cMV_MIL0037   := GetNewPar("MV_MIL0037","S") // Movimenta em divergencia de estoque? (S/N) 

//
///////////////////////////////////////////////////
// Posicoes no Vetor de Integracao com o MATA261 //
///////////////////////////////////////////////////
nTamAEstq := 21
If l261IntWMS
	nTamAEstq += 1
EndIf
nTamAEstq += 1
If SD3->(FieldPos("D3_IDDCF"))>0 .And. l261IntWMS
	nTamAEstq += 1
EndIf
If SD3->(FieldPos("D3_OBSERVA")) <> 0
	nTamAEstq += 1
EndIf
///////////////////////////////////////////////////

// Ponto de entrada chamado quando clica em Liberar.
if ExistBlock("OX002LIB")
	lRetorn := ExecBlock("OX002LIB",.f.,.f.)
	if !lRetorn
		return .f.
	Endif
Endif

For ni := 1 to len(aIte)
	If !Empty(aIte[ni,3]) .and. !aIte[ni,1]
		If !MsgYesNo(STR0008,STR0005)
			return .f.
		endif
		If !MsgYesNo(STR0009,STR0005)
			return .f.
		endif
		exit
	EndIf
Next
// reserva itens não conferidos
aItensNew := {}
cDocumento  := Criavar("D3_DOC")
cDocumento	:= IIf(Empty(cDocumento),NextNumero("SD3",2,"D3_DOC",.T.),cDocumento)
cDocumento	:= A261RetINV(cDocumento)

BEGIN TRANSACTION

DBSelectArea("VS3")
DBSetOrder(1)
DBSeek(xFilial("VS3")+VS1->VS1_NUMORC)
// Adiciona cabecalho com numero do documento e data da transferencia modelo II
aadd (aItensNew,{ cDocumento , VS1->VS1_DATORC})
//
lIntegra261 := .f.
while !eof() .and. xFilial("VS3") + VS1->VS1_NUMORC == VS3->VS3_FILIAL + VS3->VS3_NUMORC
	nQtdReserva := VS3->VS3_QTDITE - VS3->VS3_QTDCON
	if nQtdReserva > 0
		//
		lIntegra261 := .t.
		DbSelectArea("SB1")
		DbSetOrder(7)
		DBSeek(xFilial("SB1")+VS3->VS3_GRUITE+VS3->VS3_CODITE)
		//
		DbSelectArea("SB5")
		DbSetOrder(1)
		DbSeek( xFilial("SB5") + SB1->B1_COD )
		//
		DbSelectArea("SB1")
		DbSetOrder(1)
		oPeca:LoadB1()
		// sequencia
		// produto, descricao, unidade de medida, local/localizacao origem
		// produto, descricao, unidade de medida, local/localizacao destino
		// numero de serie, lote, sublote, data de validade, qunatidade
		// quantidade na 2 unidade, estorno, numero de sequencia
		cFaseOrc := OI001GETFASE(VS1->VS1_NUMORC)
		nPosR := At("R",cFaseOrc)
		nPosA := At(cFaseConfer,cFaseOrc)
		if VS1->VS1_TIPORC <> '3' // Orcamento Balcao / Orcamento Oficina
			if nPosR < nPosA .and. nPosR != 0
				cLocalDis   := GetMv( "MV_RESITE" )+Space(TamSx3("B2_LOCAL")[1]-Len(GetMv("MV_RESITE")))
				cLOCALI2Dis := IIf(Localiza(SB1->B1_COD),GetMv( "MV_RESLOC" )+Space(TamSx3("B5_LOCALI2")[1]-Len(GetMv("MV_RESLOC"))),Space(15))
			else // Nao teve Reserva
				cLocalDis   := VS3->VS3_LOCAL
				cLOCALI2Dis := FM_PRODSBZ(SB1->B1_COD,"SB5->B5_LOCALI2") //SB5->B5_LOCALI2
			endif
		Else // VS1->VS1_TIPORC == '3' // Orcamento de Transferencia
			if VS3->VS3_QTDRES > 0
				cLocalDis   := GetMv( "MV_RESITE" )+Space(TamSx3("B2_LOCAL")[1]-Len(GetMv("MV_RESITE")))
				cLOCALI2Dis := IIf(Localiza(SB1->B1_COD),GetMv( "MV_RESLOC" )+Space(TamSx3("B5_LOCALI2")[1]-Len(GetMv("MV_RESLOC"))),Space(15))
			else // Nao teve Reserva
				cLocalDis   := VS3->VS3_LOCAL
				cLOCALI2Dis := FM_PRODSBZ(SB1->B1_COD,"SB5->B5_LOCALI2") //SB5->B5_LOCALI2
			endif
		Endif
		//
		cLocalRes  := GetMv( "MV_DIVITE" )+Space(TamSx3("B2_LOCAL")[1]-Len(GetMv("MV_DIVITE")))
		cLOCALI2Res := IIf(Localiza(SB1->B1_COD),GetMv( "MV_DIVLOC" )+Space(TamSx3("B5_LOCALI2")[1]-Len(GetMv("MV_DIVLOC"))),Space(15))
		//
		nPosAEstq := aScan(aItensNew,{|x| x[1]+[12]+[13] == SB1->B1_COD+IIF(VS3->(FieldPos("VS3_LOTECT"))> 0 .and.!Empty(VS3->VS3_LOTECT),VS3->VS3_LOTECT,"")+IIF(VS3->(FieldPos("VS3_NUMLOT"))> 0 .and. !Empty(VS3->VS3_NUMLOT),VS3->VS3_NUMLOT,"") })
		If nPosAEstq == 0
		
			AADD( aItensNew , Array(nTamAEstq) )
			nPosAEstq := Len(aItensNew)
			// Produto Origem
			aItensNew[nPosAEstq,01] := SB1->B1_COD
			aItensNew[nPosAEstq,02] := SB1->B1_DESC
			aItensNew[nPosAEstq,03] := SB1->B1_UM
			aItensNew[nPosAEstq,04] := cLocalDis
			aItensNew[nPosAEstq,05] := cLOCALI2Dis
			// Produto Destino
			aItensNew[nPosAEstq,06] := SB1->B1_COD
			aItensNew[nPosAEstq,07] := SB1->B1_DESC
			aItensNew[nPosAEstq,08] := SB1->B1_UM
			aItensNew[nPosAEstq,09] := cLocalRes
			aItensNew[nPosAEstq,10] := cLOCALI2Res
			//
			aItensNew[nPosAEstq,11] := ""
			aItensNew[nPosAEstq,12] := IIF(VS3->(FieldPos("VS3_LOTECT"))> 0 .and. !Empty(VS3->VS3_LOTECT),VS3->VS3_LOTECT,"")
			aItensNew[nPosAEstq,13] := IIF(VS3->(FieldPos("VS3_NUMLOT"))> 0 .and. !Empty(VS3->VS3_NUMLOT),VS3->VS3_NUMLOT,"")
			aItensNew[nPosAEstq,14] := IIf( !Empty(aItensNew[nPosAEstq,12]) , oPeca:LoteDtValid(aItensNew[nPosAEstq,12]) , criavar('D3_DTVALID') )
			aItensNew[nPosAEstq,15] := criavar('D3_POTENCI')
			aItensNew[nPosAEstq,16] := nQtdReserva
			aItensNew[nPosAEstq,17] := criavar("D3_QTSEGUM")
			aItensNew[nPosAEstq,18] := criavar("D3_ESTORNO")
			aItensNew[nPosAEstq,19] := criavar("D3_NUMSEQ")
			aItensNew[nPosAEstq,20] := criavar("D3_LOTECTL")
			aItensNew[nPosAEstq,21] := aItensNew[nPosAEstq,14]

			nUltPos := 21
			If l261IntWMS
				aItensNew[nPosAEstq,++nUltPos] := criavar("D3_SERVIC")
			EndIf
			aItensNew[nPosAEstq,++nUltPos] := criavar("D3_ITEMGRD")
			If SD3->(FieldPos("D3_IDDCF"))>0 .And. l261IntWMS
				aItensNew[nPosAEstq,++nUltPos] := criavar("D3_IDDCF")
			EndIf
			If SD3->(FieldPos("D3_OBSERVA")) <> 0
				aItensNew[nPosAEstq,++nUltPos] := criavar("D3_OBSERVA")
			EndIf

		Else

			aItensNew[nPosAEstq,16] += nQtdReserva

		Endif

		If ( ExistBlock("OX002ARS") )
			aAuxItens := ExecBlock("OX002ARS",.F.,.F.,{aItensNew})
			If ( ValType(aAuxItens) == "A" )
				aItensNew := aClone(aAuxItens)
			EndIf
		EndIf
		
	endif
	// Gravacao do VE6
	OX001VE6(VS1->VS1_NUMORC,.T.) // RESERVA DO ITEM
	//
	DBSelectArea("VS3")
	DBSkip()
enddo
///////////////////////////////////////////////////////////////////////////////////////////////////////////
// Faz a Integracao com o MATA261 das Divergencias somente quando Estoque Negativo MV_ESTNEG igual a NAO //
///////////////////////////////////////////////////////////////////////////////////////////////////////////
if lIntegra261 .and. cMV_MIL0037 == "S" .and. !lESTNEG
	lMSErroAuto := .f.
	lExcluiItem := .t.
	MSExecAuto({|x, y| MATA261(x,y)},aItensNew,3)
	If lMsErroAuto
		MsgInfo(STR0021,STR0005) // Houve um problema na transferencia dos itens com divergencia na conferencia. Clique em Fechar para exibir a mensagem que indica o ocorrido.
		MostraErro()
		DisarmTransaction()
		return .f.
	EndIf
EndIf
//
// Ponto de entrada depois da gravação da transferencia.
if ExistBlock("OXX002DTR")
	lRetorn := ExecBlock("OXX002DTR",.f.,.f.)
	if !lRetorn
		DisarmTransaction()
		return .f.
	Endif
Endif

If VS1->VS1_TIPORC == '3' // Orcamento de Transferencia
	dbSelectArea("VS3")
	dbSetOrder(1)
	if dbSeek(xFilial("VS3")+VS1->VS1_NUMORC)
		
		cQuery := "SELECT COUNT(*) "
		cQuery += "FROM "+RetSqlName("VS3")+" VS3 "
		cQuery += "WHERE VS3.VS3_FILIAL = '" + xFilial("VS3")  + "' AND "
		cQuery +=      " VS3.VS3_NUMORC = '" + VS1->VS1_NUMORC + "' AND "
		cQuery +=      " VS3.D_E_L_E_T_ = ' '"

		nContItem := FM_SQL(cQuery) //Quantidade de Itens no orçamento

		While !Eof() .and. xFilial("VS3") == VS3->VS3_FILIAL .and. VS1->VS1_NUMORC == VS3->VS3_NUMORC

			If VS3->VS3_QTDCON == 0 // NAO CONFERIDO
				
				If lMostraMsg
					lMostraMsg := .f.
					nConfirma := Aviso(STR0005,;
					STR0017+;
					CHR(10)+CHR(13)+;
					CHR(10)+CHR(13)+;
					STR0018,;
					{STR0019,STR0020},2)
					If nConfirma == 2
						DisarmTransaction()
						return .f.
					Endif
				EndIf
				
				nContItem--

				aAdd(aExcItem,VS3->(RecNo()))

				If !lExcluiItem .and. VS3->VS3_RESERV == "1" //NAO EFETUADA A MOVIMENTACAO PARA DIVERGENTE
					reclock("VS3",.f.)
						VS3->VS3_RESERV := "0"
					MsUnlock()
					aAdd(aResDel,VS3->VS3_SEQUEN)
				EndIf
			Endif

			dbSelectArea("VS3")
			dbSkip()
		Enddo
	Endif

	If Len(aResDel) > 0
		If Empty(OX001RESITE(VS1->VS1_NUMORC,.f.,aResDel ))
			DisarmTransaction()
			return .f.
		Endif
	EndIf

	For nEx := 1 to Len(aExcItem)
		VS3->(DbGoTo(aExcItem[nEx]))
		RecLock("VS3" , .F.,.T. )
		DbDelete()
		MsUnLock()
	Next

	DBSelectArea("VS1")
	reclock("VS1",.f.)
	If nContItem > 0
		VS1->VS1_STATUS := "F" // Mudar STATUS do Orcamento Transferencia
	Else
		VS1->VS1_STATUS := "C"
	EndIf
	msunlock()
	
EndIf

END TRANSACTION
//
if VS1->VS1_TIPORC <> '3' // Orcamento Balcao / Orcamento Oficina
	OFIXI001(VS1->VS1_NUMORC) // Chamar mudanca de Fase
Endif

//
Return(.t.)

Static Function FS_SAIR()
//
Return(.t.)

Static Function FS_ALTQTD(nReg) // Altera a BASE e LISTBOX
Local nConteud := aIte[nReg,5]
DEFINE MSDIALOG oAltReg TITLE (  Alltrim(aIte[nReg,2]+" "+aIte[nReg,3])) From 5,08 to 08,30 of oMainWnd
@ 006,017 MSGET oConteud VAR nConteud PICTURE "@E 999,999.9999" VALID (oAltReg:End()) SIZE 50,08 OF oAltReg PIXEL COLOR CLR_BLUE
@ 040,007 BUTTON oX PROMPT ("") OF oAltReg SIZE 01,01 PIXEL ACTION oAltReg:End()
ACTIVATE MSDIALOG oAltReg CENTER
cCod := aIte[nReg,8]
nQtd := nConteud
FS_TIK(2)
If len(aIte) > nReg
	oLbIte:nAt := nReg + 1
Else
	oLbIte:nAt := 1
EndIf
oLbIte:SetArray(aIte)
if GetNewPar("MV_MIL0046","S") == "S"
	oLbIte:bLine := { || {If(aIte[oLbIte:nAt,1],overde,overmelho),;
	aIte[oLbIte:nAt,2] ,;
	aIte[oLbIte:nAt,3] ,;
	aIte[oLbIte:nAt,15] ,;
	aIte[oLbIte:nAt,4] ,;
	aIte[oLbIte:nAt,14] ,;
	aIte[oLbIte:nAt,9] ,;
	Transform(aIte[oLbIte:nAt,10],"@E 999,999.9999" ),;
	Transform(aIte[oLbIte:nAt,11],"@E 999,999,9999" ),;
	Transform(aIte[oLbIte:nAt,5],"@E 999,999.9999"),;
	Transform(aIte[oLbIte:nAt,6],"@E 999,999.9999"),;
	aIte[oLbIte:nAt,12],;
	aIte[oLbIte:nAt,13] }}  // <<-----
else
	oLbIte:bLine := { || {If(aIte[oLbIte:nAt,1],overde,overmelho),;
	aIte[oLbIte:nAt,2] ,;
	aIte[oLbIte:nAt,3] ,;
	aIte[oLbIte:nAt,15] ,;
	aIte[oLbIte:nAt,4] ,;
	aIte[oLbIte:nAt,14] ,;
	aIte[oLbIte:nAt,9] ,;
	Transform(aIte[oLbIte:nAt,10],"@E 999,999.9999" ),;
	Transform(aIte[oLbIte:nAt,11],"@E 999,999,9999" ),;
	Transform(aIte[oLbIte:nAt,5],"@E 999,999.9999"),;
	aIte[oLbIte:nAt,12],;
	aIte[oLbIte:nAt,13] }}  // <<-----
endif
oLbIte:Refresh()
oLbIte:SetFocus()
Return()

/*----------------------------------------------------
 Suavizar a nova verificação de integração com o WMS
------------------------------------------------------*/
Static Function a261IntWMS(cProduto)
Default cProduto := ""
	If FindFunction("IntWMS")
		Return IntWMS(cProduto)
	Else
		Return IntDL(cProduto)
	EndIf
Return