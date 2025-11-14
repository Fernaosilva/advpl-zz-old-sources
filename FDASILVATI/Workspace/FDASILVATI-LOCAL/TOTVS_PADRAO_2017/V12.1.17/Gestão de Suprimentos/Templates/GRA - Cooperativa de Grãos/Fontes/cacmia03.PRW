#include "Protheus.ch"
#include "TopConn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ CACMIA03 ³ Autor ³MARCO AURELIO (TRT005) ³ Data ³ 25/09/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Selecao da Entrada de Graos para a Nota Fiscal             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Cooperativa de Graos                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CACMIA03()

LOCAL aArea    := GetArea()
LOCAL cQuery
LOCAL i
LOCAL nY       := 0
LOCAL nCntFor  := 0

PRIVATE oTik   := LoadBitmap( GetResources(), "LBTIK" )
PRIVATE oNo    := LoadBitmap( GetResources(), "LBNO" )
PRIVATE aVetVen:= {}
PRIVATE nTotIt := nTotItTemp := 0

ChkTemplate("COL")

if alltrim(CA100FOR)='' .OR. alltrim(cloja)=''
	MsgAlert("Preencher o Fornecedor e a Loja","Fornecedor/Loja em branco")
	return
endif

DbSelectArea("LBT")
DbSetOrder(1)
dbgotop()

cQuery := "SELECT "
cQuery += " LBT_DATA, LBT_QTDTOT, LBT_UMIDAD, LBT_DESCUM, LBT_SECAGE, LBT_IMPURE, LBT_OUTROS, LBT_AVARIA, LBT_QTDREA, R_E_C_N_O_ NumReg,LBT_PRODUT"
cQuery += " FROM "
cQuery += RETSQLNAME("LBT")
cQuery += " WHERE "
cQuery += " D_E_L_E_T_ <> '*' AND"
cQuery += " LBT_FILIAL = '" + XFILIAL("LBT") + "' AND"
cQuery += " LBT_FORNEC = '" + CA100FOR +"' AND"    //FORNECEDOR ESCOLHIDO NA ENTRADA DE NOTA DE ENTRADA
cQuery += " LBT_LOJA = '" + CLOJA +"' AND"    //LOJA PARA SEPARAR A PROPRIEDADE
cQuery += " LBT_STATUS = 'RM'"  //STATUS RM - ROMANEIO
cQuery += " ORDER BY LBT_DATA"
TCQUERY cQuery ALIAS RQRY NEW
DbGoTop()

IF EOF()
	ALERT("Nenhuma entrada necessitando de nota para esta propriedade!")
	RQRY->(dbCloseArea())
	RETURN
ENDIF

while !eof()
	nTotIt += LBT_QTDREA  //TOTAL A SER GRAVADO NA NOTA
	
	aadd(aVetVen,{.t.,;
	STOD(LBT_DATA),;
	LBT_QTDTOT,;
	LBT_UMIDADE,;
	LBT_DESCUM,;
	LBT_SECAGEM,;
	LBT_IMPURE,;
	LBT_OUTROS,;
	LBT_AVARIA,;
	LBT_QTDREA,;
	NumReg,;
	LBT_PRODUT})
	
	dbSkip()
Enddo

nOpca   := 0
lMarc   := .t. // Controla Tela de Fornecedores (Marca ou Desmarca Todos)
nPerFin := 0
cTabPre := Space(3)

DEFINE MSDIALOG oDlg TITLE OemToAnsi("") From 9,1 to 27,84 of oMainWnd

//LBT_DATA,LBT_QTDTOT,LBT_UMIDADE,LBT_DESCUM,LBT_SECAGEM,LBT_IMPURE,LBT_OUTROS,LBT_QTDREA
@ 13,002 LISTBOX oLbox FIELDS HEADER ;
OemToAnsi("M"),;
OemToAnsi("Produto"),;
OemToAnsi("Data"),;
OemToAnsi("Peso Total"),;
OemToAnsi("Umidade"),;
OemToAnsi("Desc.Um"),;
OemToAnsi("Secagem"),;
OemToAnsi("Impureza"),;
OemToAnsi("Outros"),;
OemToAnsi("Avaria"),;
OemToAnsi("Qtd Real");
COLSIZES 5,30,30,30,30,30,30,30,30,30,50;
SIZE 326,100 OF oDlg PIXEL ON DBLCLICK (nPos:=oLbox:nAt,FS_Marc(),oLbox:Refresh(),oLbox:nAt:=nPos) Centered
oLbox:SetArray(aVetVen)
oLbox:bLine := { || { if(aVetVen[oLbox:nAt,01] == .f.,oNo,oTik),;
aVetVen[oLbox:nAt,12],;
aVetVen[oLbox:nAt,02],;
transform(aVetVen[oLbox:nAt,03],"@E 999,999,999"),;
transform(aVetVen[oLbox:nAt,04],"@E 99.999"),;
transform(aVetVen[oLbox:nAt,05],"@E 99.999"),;
transform(aVetVen[oLbox:nAt,06],"@E 999.9999"),;
transform(aVetVen[oLbox:nAt,07],"@E 99.999"),;
transform(aVetVen[oLbox:nAt,08],"@E 99.999"),;
transform(aVetVen[oLbox:nAt,08],"@E 99.999"),;
Transform(aVetVen[oLbox:nAt,10],"@E 999,999") } }

@ 120,005 BUTTON oBtn PROMPT "Marca/Desmarca Todos" SIZE 65,13 OF oDlg PIXEL ACTION FS_InvFlag()
@ 120,200 Say OemToAnsi("Qtd Real Total") of Odlg Pixel
@ 120,250 MSGET oTotIt VAR nTotIt  PICTURE "@E 999,999,999"  SIZE 43,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||nOpca := 1,oDlg:End()},{||nOpca := 0,oDlg:End() })

if nOpca==1
	nTotIt	:= 0
	for i:=1 to len(aVetVen)  //atualizando a soma das quantidades
		if aVetVen[i,1] == .t.
			cCod   := aVetVen[i,12]
			nTotIt += aVetVen[i,10]
		Endif
	next
	
	
	aCols := {}
	cItem := "01"
	n 	  := 1
	//cItem := SomaIt(cItem)
	MaFisClear()
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz a montagem de uma linha em branco no aCols.              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aadd(aCols,Array(Len(aHeader)+1))
	For nY := 1 to Len(aHeader)
		If Trim(aHeader[ny][2]) == "D1_ITEM"
			aCols[Len(aCols)][ny] 	:= cItem
		Else
			aCols[Len(aCols)][ny] := CriaVar(aHeader[ny][2])
		EndIf
		aCols[Len(aCols)][Len(aHeader)+1] := .F.
	Next ny
	nItem := Len(aCols)
	
	SB1->(DbSetOrder(1))
	SB1->(DbSeek(xFilial("SB1")+cCod))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os demais campos do Pedido                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nCntFor := 1 To Len(aHeader)
		cCampo := aHeader[nCntFor,2]
		
		Do Case
			Case Trim(aHeader[nCntFor,2]) == "D1_COD"
				aCols[nItem,nCntFor] := cCod
			Case Trim(aHeader[nCntFor,2]) == "D1_TES"
				aCols[nItem,nCntFor] := SB1->B1_TE
			Case Trim(aHeader[nCntFor,2]) == "D1_QUANT"
				aCols[nItem,nCntFor] := nTotIt
			Case Trim(aHeader[nCntFor,2]) == "D1_VUNIT"
				aCols[nItem,nCntFor] := 1 // OLHAR NO CONTRATO
			Case Trim(aHeader[nCntFor,2]) == "D1_LOCAL"
				aCols[nItem,nCntFor] := SB1->B1_LOCPAD
			Case Trim(aHeader[nCntFor,2]) == "D1_CC"
				aCols[nItem,nCntFor] := SB1->B1_CC
			Case Trim(aHeader[nCntFor,2]) == "D1_ITEMCTA"			// Item Contabil
				aCols[nItem,nCntFor] := SB1->B1_ITEMCC
			Case Trim(aHeader[nCntFor,2]) == "D1_CONTA"				// Conta Contabil
				aCols[nItem,nCntFor] := SB1->B1_CONTA
			Case Trim(aHeader[nCntFor,2]) == "D1_UM"
				aCols[nItem,nCntFor] := SB1->B1_UM
			Case Trim(aHeader[nCntFor,2]) == "D1_CODGRP"
				aCols[nItem,nCntFor] := SB1->B1_GRUPO
			Case Trim(aHeader[nCntFor,2]) == "D1_CODITE"
				aCols[nItem,nCntFor] := SB1->B1_CODITE
		EndCase
		
		&("M->"+cCampo):= acols[nItem,nCntFor]
		
	Next nCntFor
	MaFisRef("IT_PRODUTO","MT100",M->D1_COD)
	MaFisRef("IT_QUANT","MT100",M->D1_QUANT)
	MaFisRef("IT_PRCUNI","MT100",M->D1_VUNIT)
	MaFisRef("IT_VALMERC","MT100",M->D1_TOTAL)
	MaFisRef("IT_TES","MT100",M->D1_TES)
	MaFisRef("IT_CF","MT100",M->D1_CF)
	MaFisRef("IT_ALIQIPI","MT100",M->D1_IPI)
	MaFisRef("IT_ALIQICM","MT100",M->D1_PICM)
	MaFisRef("IT_PESO","MT100",M->D1_PESO)
	MaFisRef("IT_NFORI","MT100",M->D1_NFORI)
	MaFisRef("IT_SERORI","MT100",M->D1_SERIORI)
	MaFisRef("IT_VALSOL","MT100",M->D1_ICMSRET)
	MaFisRef("IT_BASESOL","MT100",M->D1_BRICMS)
	MaFisRef("IT_BASEICM","MT100",M->D1_BASEICM)
	MaFisRef("IT_DESCONTO","MT100",M->D1_VALDESC)
	MaFisRef("IT_BASEIPI","MT100",M->D1_BASEIPI)
	
	// anfcab
	// anfitem
	
	
	
	
	/*
	nPosQuant := aScan(aHeader,{|x| UPPER(AllTrim(x[2]))=="D1_QUANT" })
	aCols[n][nPosQuant] := nTotIt   //quantidade real do item
	M->D1_QUANT := nTotIt   //quantidade real do item
	MaFisRef("IT_QUANT","MT100",M->D1_QUANT)
	*/
	
	
	oGetDados:obrowse:refresh()
Endif

RQRY->(dbCloseArea())
RestArea(aArea)
return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FS_Marc        ³ Autor ³  Manoel          ³ Data   26/06/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Marca no ListBox do Filtro                                 ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FS_Marc()
LOCAL i
If aVetVen[oLbox:nAt,1] == .f.
	aVetVen[oLbox:nAt,1] := .t.
Else
	aVetVen[oLbox:nAt,1] := .f.
Endif

nTotIt	:=	0
for i:=1 to len(aVetVen)  //atualizando a soma das quantidades
	if aVetVen[i,1] == .t.
		nTotIt += aVetVen[i,10]
	Endif
next

oTotIt:Refresh()
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FS_InvFlag     ³ Autor ³  Manoel          ³ Data   20/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Marca / Desmarca Vendedores Selecionados                   ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FS_InvFlag()
LOCAL i
if lMarc
	for i:=1 to Len(aVetVen)
		aVetVen[i,1] := .f.
	Next
	lMarc := .f.
Else
	
	for i:= 1 to Len(aVetVen)
		aVetVen[i,1] := .t.
	Next
	lMarc := .t.
Endif

nTotIt	:= 0
for i:=1 to len(aVetVen)  //atualizando a soma das quantidades
	if aVetVen[i,1] == .t.
		nTotIt += aVetVen[i,10]
	Endif
next

oTotIt:Refresh()
oLbox:Refresh()

Return
