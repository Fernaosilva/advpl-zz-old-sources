#INCLUDE "TPLCALPE.ch"
#INCLUDE "rwmake.ch"
#INCLUDE "SIGACUS.CH"
#INCLUDE "FiveWin.ch"
#include "protheus.CH"
#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTPLCALPE  บ Autor ณ PRICILA PREMICI    บ Data ณ  03/01/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao auxiliar para inclusao de Pontos de Entrada.        บฑฑ
ฑฑบ          ณ Pontos de Entrada descritos nessa rotina:                  บฑฑ
ฑฑบ          ณ M440FIL, MA103BUT, MA630DEL, MATA110, MATA630, MC010GRV,   บฑฑ
ฑฑบ          ณ MT060VLD, MT100GRV, MT120GRV, SD1100E, SD1100I             บฑฑ
ฑฑบ          ณ 												              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template de Ind de Calcados e Confeccoes.                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM440FIL   บAutor  ณFernando Roquete    บ Data ณ  11/11/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Filtro dos pedidos cancelados na liberacao do pedido       บฑฑ
ฑฑบ          ณ de venda.                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function M440FIL()

CHKTEMPLATE("CAL")

_cRet :='C5_CANCEL<>"S"'

RETURN(_cRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMA103BUT  บAutor  ณMicrosiga           บ Data ณ  01/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPonto de Entrada para devolucao de venda com grade, via     บฑฑ
ฑฑบ          ณtecla F11.												  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function ma103but()

Local aBotao     := {}

CHKTEMPLATE("CAL")

Set Key VK_F11 To DevVnd()
aAdd(aBotao, {STR0001, {|| DevVnd()}, STR0002}) //"PRODUTO"###"Para Devolucao Grade Tecle F11"
Return(aBotao)

Static Function DevVnd()
Local aRecSd2 := {}

If cTipo <> "D"
	MsgStop(STR0003) //"Tipo tem que ser igual a Devolucao"
	Return(.T.)
EndIf

If Empty(AllTrim(cNFiscal))
	MsgStop(STR0004) //"Preencha o numero da nota fiscal"
	Return(.T.)
EndIf

If Empty(AllTrim(cSerie))
	MsgStop(STR0005) //"Preencha a s้rie da nota fiscal"
	Return(.T.)
EndIf

If Empty(AllTrim(cA100For))
	MsgStop(STR0006) //"Preencha o c๓digo do cliente"
	Return(.T.)
EndIf

If Empty(AllTrim(cLoja))
	MsgStop(STR0007) //"Preencha a loja do cliente"
	Return(.T.)
EndIf

If Empty(AllTrim(cEspecie))
	MsgStop(STR0008) //"Preencha a esp้cie da nota fiscal"
	Return(.T.)
EndIf

GeraX1("GRDDNF")

If !Pergunte("GRDDNF")
	Return(.T.)
EndIf

If Cal_NFORI(,, "M->D1_NFORI", cA100For, cLoja, "A100", @aRecSD2)
	Processa({|| Cal_Atualiza(aRecSD2)})
EndIf
Return(.T.)

Static Function Cal_Atualiza(aRecSD2)
Local nItemAtu := 0, nPosCod := aScan(aHeader, {|aVet| AllTrim(aVet[2]) == "D1_COD"})
oGetDados:oBrowse:lDisablePaint := .T.
ProcRegua(Len(aCols))
For nItemAtu := 1 To Len(aCols)
	Cal_Sd2ToACols(aRecSd2[nItemAtu], nItemAtu)
	IncProc(STR0009 + aCols[nItemAtu][nPosCod]) //"Aguarde, atualizado Itens "
Next
oGetDados:oBrowse:lDisablePaint := .F.
oGetDados:oBrowse:Refresh()
Return(nil)


Function CAL_NfOri(cRotina,nLinha,cReadVar,cCliFor,cLoja,cPrograma,aRecSD2)
Local nColTot
Local aArea     := GetArea()
Local aAreaSF1  := SF1->(GetArea())
Local aAreaSF2  := SF2->(GetArea())
Local aAreaSD1  := SD1->(GetArea())
Local aAreaSD2  := SD2->(GetArea())
Local aStruTRB  := {}
Local aStruSD1  := {}
Local aStruSD2  := {}
Local aStruSF1  := {}
Local aStruSF2  := {}
Local aValor    := {}
Local aOrdem    := {AllTrim(RetTitle("F2_DOC"))+"+"+AllTrim(RetTitle("F2_SERIE")),AllTrim(RetTitle("F2_EMISSAO"))}
Local aChave    := {}
Local aPesq     := {}
Local aNomInd   := {}
Local aObjects  := {}
Local aInfo     := {}
Local aPosObj   := {}
Local aSize     := MsAdvSize( .F. )
Local aHeadTRB  := {}
Local aSavHead  := aClone(aHeader)
Local cAliasSD1 := "SD1"
Local cAliasSD2 := "SD2"
Local cAliasSF1 := "SF1"
Local cAliasSF2 := "SF2"
Local cAliasSF4 := "SF4"
Local cNomeTrb  := ""
Local cQuery    := ""
Local cCombo    := ""
Local cTexto1   := ""
Local cTexto2   := ""
Local lQuery    := .F.
Local lRetorno  := .F.
Local lSkip     := .F.
Local cTpCliFor := "C"
Local nX        := 0
Local nY        := 0
Local nSldQtd   := 0
Local nSldQtd2  := 0
Local nSldLiq   := 0
Local nSldBru   := 0
Local nHdl      := GetFocus()
Local nOpcA     := 0
Local nPNfOri   := 0
Local nPSerOri  := 0
Local nPItemOri := 0
Local nPLocal   := 0
Local nPPrUnit  := 0
Local nPPrcVen  := 0
Local nPQuant   := 0
Local nPQuant2UM:= 0
Local nPLoteCtl := 0
Local nPNumLote := 0
Local nPDtValid := 0
Local nPValor   := 0
Local nPValDesc := 0
Local nPDesc    := 0
Local nPosCod   := 0
Local nItemAtu  := 0
Local nPosCC    := 0
Local nPosTes   := 0
Local nPosDescr := 0
Local nPosUM    := 0
Local nPosSegUM := 0
Local xPesq     := ""
Local oDlg
Local oCombo
Local oGet
Local oGetDb
Local oPanel
Local aColsNew := {}
Local cProduto := ""
Local Masc_Grade := GetMv("MV_MASCGRD")
Local n1     	 := AT(",",Masc_Grade)
Local n2         := AT(",",Substr(Masc_Grade,n1+1) )

DEFAULT cReadVar := ReadVar()

Private TamP       := Val( Left(Masc_Grade,n1-1) )        //.. Tamanho da Referencia
Private Taml       := Val( Substr(Masc_Grade,n1+1,n2-1) ) //.. Tamanho das Linhas
Private TamC       := Val( Substr(Masc_Grade,n1+n2+1) )   //.. Tamanho das Colunas

PRIVATE cAliasTRB := "F4NFORI"
PRIVATE aRotina  := {{"","",0,0}}

If "_NFORI"$cReadVar
	cTpCliFor := "C"
	aChave    := {"D2_DOC+D2_SERIE+D2_COD","D2_EMISSAO"}
	aPesq     := {{Space(Len(SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_COD)),"@!"},{Ctod(""),"@!"}}
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Montagem do arquivo temporario dos itens do SD2                     ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("SX3")
	dbSetOrder(1)
	MsSeek("SD2")
	While !Eof() .And. SX3->X3_ARQUIVO == "SD2"
		If (X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL .And.;
			SX3->X3_CONTEXT <> "V"  .And. SX3->X3_TIPO<>"M" ) .Or. Trim(SX3->X3_CAMPO) == "D2_DOC" .Or.;
			Trim(SX3->X3_CAMPO) == "D2_SERIE"  .Or. Trim(SX3->X3_CAMPO) == "D2_EMISSAO" .Or.;
			Trim(SX3->X3_CAMPO) == "D2_TIPO" .Or. Trim(SX3->X3_CAMPO) == "D2_PRUNIT" .Or. ;
			Trim(SX3->X3_CAMPO) == "D2_DESCZFR"
			aAdd(aHeadTrb, {TRIM(X3Titulo()), SX3->X3_CAMPO, SX3->X3_PICTURE, SX3->X3_TAMANHO, SX3->X3_DECIMAL, ;
			SX3->X3_VALID, SX3->X3_USADO, SX3->X3_TIPO, SX3->X3_ARQUIVO, SX3->X3_CONTEXT, ;
			IIf(AllTrim(SX3->X3_CAMPO) $ "D2_DOC#D2_SERIE#D2_ITEM#D2_TIPO", "00", SX3->X3_ORDEM)})
			aAdd(aStruTRB, {SX3->X3_CAMPO, SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL, ;
			IIf(AllTrim(SX3->X3_CAMPO) $ "D2_DOC#D2_SERIE#D2_ITEM", "00", SX3->X3_ORDEM)})
		EndIf
		dbSelectArea("SX3")
		dbSkip()
	EndDo
	aAdd(aHeadTrb, {STR0010    , "D2_OK", "!", 1, 0, "", aHeadTrb[1][7], "C", "SD2", " ", "-1"}) //"Marca"
	aAdd(aStruTRB, {"D2_TOTAL2", "N", 18, 2, "IP"})
	aAdd(aStruTRB, {"D2_RECNO" , "N", 18, 0, "IP"})
	aAdd(aStruTRB, {"D2_OK"    , "C", 01, 0, "-1"})
	aHeadTrb := aSort(aHeadTrb,,, {|x,y| x[11] < y[11]})
	aStruTrb := aSort(aStruTrb,,, {|x,y| x[05] < y[05]})
	cNomeTrb := CriaTrab(aStruTRB,.T.)
	dbUseArea(.T., __LocalDrive, cNomeTrb, cAliasTRB, .F., .F.)
	dbSelectArea(cAliasTRB)
	For nX := 1 To Len(aChave)
		aAdd(aNomInd, SubStr(cNomeTrb,1,7) + chr(64 + nX))
		IndRegua(cAliasTRB, aNomInd[nX], aChave[nX])
	Next nX
	dbClearIndex()
	For nX := 1 To Len(aNomInd)
		dbSetIndex(aNomInd[nX])
	Next nX
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Atualizacao do arquivo temporario com base nos itens do SD2         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("SF2")
	dbSetOrder(2)
	#IFDEF TOP
		lQuery    := .T.
		cAliasSF2 := "F4NFORI_SQL"
		cAliasSD2 := "F4NFORI_SQL"
		cAliasSF4 := "F4NFORI_SQL"
		aStruSF2 := SF2->(dbStruct())
		aStruSD2 := SD2->(dbStruct())
		cQuery := "SELECT SF4.F4_PODER3,SD2.R_E_C_N_O_ SD2RECNO,"
		cQuery += "SF2.F2_FILIAL,SF2.F2_CLIENTE,SF2.F2_LOJA,"
		cQuery += "SF2.F2_TIPO,SF2.F2_DOC,SF2.F2_SERIE,SD2.D2_FILIAL,SD2.D2_COD,"
		cQuery += "SD2.D2_TIPO,SD2.D2_DOC,SD2.D2_SERIE,SD2.D2_FILIAL,SD2.D2_CLIENTE,"
		cQuery += "SD2.D2_LOJA,SD2.D2_QTDEDEV,SD2.D2_VALDEV,SD2.D2_ORIGLAN "
		For nX := 1 To Len(aStruTRB)
			If !"D2_RECNO" $ aStruTRB[nX][1] .And. !"D2_TOTAL2" $ aStruTRB[nX][1] .And. !"D2_OK" $ aStruTRB[nX][1]
				cQuery += "," + aStruTRB[nX][1]
			EndIf
		Next nX
		cQuery += "FROM "+RetSqlName("SF2")+" SF2,"
		cQuery +=  RetSqlName("SD2")+" SD2,"
		cQuery +=  RetSqlName("SF4")+" SF4 "
		cQuery += "WHERE "
		cQuery += "SF2.F2_FILIAL = '"+xFilial("SF2")+"' AND "
		cQuery += "SF2.F2_CLIENTE = '"+cCliFor+"' AND "
		cQuery += "SF2.F2_LOJA = '"+cLoja+"' AND "
		cQuery += "SF2.D_E_L_E_T_=' ' AND "
		cQuery += "SD2.D2_FILIAL='"+xFilial("SD2")+"' AND "
		cQuery += "SD2.D2_CLIENTE=SF2.F2_CLIENTE AND "
		cQuery += "SD2.D2_LOJA=SF2.F2_LOJA AND "
		cQuery += "SD2.D2_DOC=SF2.F2_DOC AND "
		cQuery += "SD2.D2_SERIE=SF2.F2_SERIE AND "
		cQuery += "SD2.D2_TIPO=SF2.F2_TIPO AND "
		cQuery += "SD2.D2_EMISSAO >= '" + DToS(MV_PAR01) + "' AND "
		cQuery += "SD2.D2_ORIGLAN<>'LF' AND "
		cQuery += "SD2.D_E_L_E_T_=' ' AND "
		cQuery += "SF4.F4_FILIAL='"+xFilial("SF4")+"' AND "
		cQuery += "SF4.F4_CODIGO=SD2.D2_TES AND "
		cQuery += "SF4.D_E_L_E_T_=' ' "
		cQuery += "ORDER BY "+SqlOrder(SF2->(IndexKey()))
		
		cQuery := ChangeQuery(cQuery)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSF2,.T.,.T.)
		
		cProduto := SD2->D2_COD
		
		For nX := 1 To Len(aStruSD2)
			If aStruSD2[nX][2] <> "C" .And. FieldPos(aStruSD2[nX][1])<>0
				TcSetField(cAliasSF2,aStruSD2[nX][1],aStruSD2[nX][2],aStruSD2[nX][3],aStruSD2[nX][4])
			EndIf
		Next nX
		
		For nX := 1 To Len(aStruSF2)
			If aStruSF2[nX][2] <> "C" .And. FieldPos(aStruSF2[nX][1])<>0
				TcSetField(cAliasSF2,aStruSF2[nX][1],aStruSF2[nX][2],aStruSF2[nX][3],aStruSF2[nX][4])
			EndIf
		Next nX
	#ELSE
		MsSeek(xFilial("SF2")+cCliFor+cLoja,.F.)
	#ENDIF
	While !Eof() .And. (cAliasSF2)->F2_FILIAL = xFilial("SF2") .And. (cAliasSF2)->F2_CLIENTE == cCliFor .And. (cAliasSF2)->F2_LOJA == cLoja
		lSkip := .F.
		If !lQuery
			dbSelectArea("SD2")
			dbSetOrder(3)
			MsSeek(xFilial("SD2")+(cAliasSF2)->F2_DOC+(cAliasSF2)->F2_SERIE+(cAliasSF2)->F2_CLIENTE+(cAliasSF2)->F2_LOJA)
		EndIf
		While !Eof() .And. xFilial("SD2") == (cAliasSD2)->D2_FILIAL .And.  ;
			(cAliasSF2)->F2_DOC == (cAliasSD2)->D2_DOC .And. (cAliasSF2)->F2_SERIE == (cAliasSD2)->D2_SERIE .And. ;
			(cAliasSF2)->F2_CLIENTE == (cAliasSD2)->D2_CLIENTE .And. (cAliasSF2)->F2_LOJA == (cAliasSD2)->D2_LOJA
			If !lQuery
				dbSelectArea("SF4")
				dbSetOrder(1)
				MsSeek(xFilial("SF4")+(cAliasSD2)->D2_TES)
			EndIf
			
			If (cAliasSF4)->F4_PODER3 == "N" .Or. !Empty((cAliasSD2)->D2_TES) .And. (cAliasSD2)->D2_ORIGLAN <> "LF" .And. (cAliasSD2)->D2_TIPO <> "D"
				nSldQtd  := (cAliasSD2)->D2_QUANT - (cAliasSD2)->D2_QTDEDEV
				nSldQtd2 := ConvUm((cAliasSD2)->D2_COD, nSldQtd, 0, 2)
				nSldBru  := (cAliasSD2)->D2_TOTAL + ((cAliasSD2)->D2_DESCON + (cAliasSD2)->D2_DESCZFR) - (cAliasSD2)->D2_VALDEV
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Verifica a quantidade ja informada no Documento de Entrada          ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				nPNfOri   := aScan(aHeader,{|x| AllTrim(x[2])=="D1_NFORI"})
				nPSerOri  := aScan(aHeader,{|x| AllTrim(x[2])=="D1_SERIORI"})
				nPItemOri := aScan(aHeader,{|x| AllTrim(x[2])=="D1_ITEMORI"})
				nPValor   := aScan(aHeader,{|x| AllTrim(x[2])=="D1_TOTAL"})
				nPQuant   := aScan(aHeader,{|x| AllTrim(x[2])=="D1_QUANT"})
				nPQuant2UM:= aScan(aHeader,{|x| AllTrim(x[2])=="D1_QTSEGUM"})
				For nX := 1 To Len(aCols)
					If nX <> N .And. !aCols[nX][Len(aHeader)+1] .And. aCols[nX][nPNfOri] == (cAliasSD2)->D2_DOC .And. ;
						aCols[nX][nPSerOri] == (cAliasSD2)->D2_SERIE .And. aCols[nX][nPItemOri] == (cAliasSD2)->D2_ITEM
						nSldQtd -= aCols[nX][nPQuant]
						nSldBru -= aCols[nX][nPValor]
					EndIf
				Next nX
				nSldQtd2 := ConvUm((cAliasSD2)->D2_COD, nSldQtd, 0, 2)
				nSldLiq  := nSldBru - A410Arred(nSldBru * ((cAliasSD2)->D2_DESCON + (cAliasSD2)->D2_DESCZFR) / ((cAliasSD2)->D2_TOTAL + ((cAliasSD2)->D2_DESCON + (cAliasSD2)->D2_DESCZFR)), "C6_VALOR")
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Atualiza o arquivo de trabalho                                      ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If nSldQtd <> 0 .Or. nSldLiq <> 0
					RecLock(cAliasTRB,.T.)
					For nX := 1 To Len(aStruTRB)
						If (cAliasSD2)->(FieldPos(aStruTRB[nX][1])) <> 0
							(cAliasTRB)->(FieldPut(nX, (cAliasSD2)->(FieldGet(FieldPos(aStruTRB[nX][1])))))
						EndIf
					Next nX
					(cAliasTRB)->D2_QUANT   := a410Arred(nSldQtd , "C6_QTDVEN")
					(cAliasTRB)->D2_QTSEGUM := a410Arred(nSldQtd2, "C6_UNSVEN")
					(cAliasTRB)->D2_TOTAL   := a410Arred(nSldLiq , "C6_VALOR")
					(cAliasTRB)->D2_TOTAL2  := a410Arred(nSldBru , "C6_VALOR")
					(cAliasTRB)->D2_PRCVEN  := a410Arred(nSldLiq / IIf(nSldQtd == 0, 1, nSldQtd), "C6_PRCVEN")
					If Abs((cAliasTRB)->D2_PRCVEN - (cAliasSD2)->D2_PRCVEN) < 0.01
						(cAliasTRB)->D2_PRCVEN := (cAliasSD2)->D2_PRCVEN
					EndIf
					If (cAliasTRB)->D2_DESCON + (cAliasTRB)->D2_DESCZFR > 0
						(cAliasTRB)->D2_PRUNIT:= a410Arred(nSldBru/IIf(nSldQtd==0,1,nSldQtd),"C6_PRCVEN")
					Else
						(cAliasTRB)->D2_PRUNIT := (cAliasTRB)->D2_PRCVEN
					EndIf
					If lQuery
						(cAliasTRB)->D2_RECNO:= (cAliasSD2)->SD2RECNO
					Else
						(cAliasTRB)->D2_RECNO:= (cAliasSD2)->(RecNo())
					EndIf
					MsUnLock()
				EndIf
			EndIf
			dbSelectArea(cAliasSD2)
			dbSkip()
			lSkip := .T.
		EndDo
		If !lQuery .Or. !lSkip
			dbSelectArea(cAliasSF2)
			dbSkip()
		EndIf
	EndDo
	
	If lQuery
		dbSelectArea(cAliasSF2)
		dbCloseArea()
		dbSelectArea("SF2")
	EndIf
	
	If (cAliasTRB)->(LastRec()) <> 0
		PRIVATE aHeader := aHeadTRB
		xPesq := aPesq[(cAliasTRB)->(IndexOrd())][1]
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Posiciona registros                                                 ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If cTpCliFor == "C"
			dbSelectArea("SA1")
			dbSetOrder(1)
			MsSeek(xFilial("SA1") + cCliFor + cLoja)
		Else
			dbSelectArea("SA2")
			dbSetOrder(1)
			MsSeek(xFilial("SA2") + cCliFor + cLoja)
		EndIf
		dbSelectArea("SB1")
		dbSetOrder(1)
		MsSeek(xFilial("SB1") + cProduto)
		
		dbSelectArea(cAliasTRB)
		dbGotop()
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Calcula as coordenadas da interface                                 ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		aSize[1] /= 1.5
		aSize[2] /= 1.5
		aSize[3] /= 1.5
		aSize[4] /= 1.3
		aSize[5] /= 1.5
		aSize[6] /= 1.3
		aSize[7] /= 1.5
		
		AAdd(aObjects, {100, 020, .T., .F., .T.})
		AAdd(aObjects, {100, 060, .T., .T.} )
		AAdd(aObjects, {100, 020, .T., .F.} )
		aInfo   := {aSize[1], aSize[2], aSize[3], aSize[4], 3, 3}
		aPosObj := MsObjSize(aInfo, aObjects, .T.)
		
		Set Key VK_F10 To Cal_MIte()
		Set Key VK_F11 To Cal_MGrd()
		Set Key VK_F12 To Cal_MTot()
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Interface com o usuario                                             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		
		DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0007) FROM aSize[7], 000 TO aSize[6], aSize[5] OF oMainWnd PIXEL //"Notas Fiscais de Origem"
		@ aPosObj[1, 1], aPosObj[1, 2] MSPANEL oPanel PROMPT "" SIZE aPosObj[1, 3], aPosObj[1, 4] OF oDlg CENTERED LOWERED
		If cTpCliFor == "C"
			cTexto1 := AllTrim(RetTitle("F2_CLIENTE")) + "/" + AllTrim(RetTitle("F2_LOJA")) + ": " + SA1->A1_COD + "/" + SA1->A1_LOJA + "  -  " + RetTitle("A1_NOME") + ": " + SA1->A1_NOME
		Else
			cTexto1 := AllTrim(RetTitle("F1_FORNECE")) + "/" + AllTrim(RetTitle("F1_LOJA")) + ": " + SA2->A2_COD + "/" + SA2->A2_LOJA + "  -  " + RetTitle("A2_NOME") + ": " + SA2->A2_NOME
		EndIf
		@ 002, 005 SAY cTexto1 SIZE aPosObj[1, 3], 008 OF oPanel PIXEL
		cTexto2 := STR0011 //AllTrim(RetTitle("B1_COD")) + ": " + SB1->B1_COD + "/" + SB1->B1_DESC //"F10 - Marca Item   F11-Marca Grade   F12-Marca Todos"
		@ 012, 005 SAY cTexto2 SIZE aPosObj[1, 3],008 OF oPanel PIXEL
		
		@ aPosObj[3, 1] + 00, aPosObj[3, 2] + 00 SAY OemToAnsi(STR0012) PIXEL //Pesquisar por: //"Pesquisar por:"
		@ aPosObj[3, 1] + 12, aPosObj[3, 2] + 00 SAY OemToAnsi(STR0013) PIXEL //Localizar //"Localizar"
		@ aPosObj[3, 1] + 00, aPosObj[3, 2] + 40 MSCOMBOBOX oCombo VAR cCombo ITEMS aOrdem SIZE 100, 044 OF oDlg PIXEL ;
		VALID ((cAliasTRB)->(dbSetOrder(oCombo:nAt)), (cAliasTRB)->(dbGotop()), xPesq := aPesq[(cAliasTRB)->(IndexOrd())][1], .T.)
		@ aPosObj[3, 1] + 12, aPosObj[3, 2] + 40 MSGET oGet VAR xPesq Of oDlg PICTURE aPesq[(cAliasTRB)->(IndexOrd())][2] PIXEL ;
		VALID ((cAliasTRB)->(MsSeek(Iif(ValType(xPesq) == "C", AllTrim(xPesq), xPesq), .T.)), .T.) .And. IIf(oGetDb:oBrowse:Refresh() == Nil, .T., .T.)
		
		oGetDb := MsGetDB():New(aPosObj[2,1], aPosObj[2,2], aPosObj[2,3], aPosObj[2,4], 1, "Allwaystrue", "allwaystrue",, .F., {"D2_OK"}, ,.F., ,cAliasTRB)
		
		DEFINE SBUTTON FROM aPosObj[3, 1] + 000, aPosObj[3, 4] - 030 TYPE 1 ACTION (nOpcA := 1, oDlg:End()) ENABLE OF oDlg
		DEFINE SBUTTON FROM aPosObj[3, 1] + 012, aPosObj[3, 4] - 030 TYPE 2 ACTION (nOpcA := 0, oDlg:End()) ENABLE OF oDlg
		ACTIVATE MSDIALOG oDlg CENTERED
		
		Set Key VK_F10 To
		Set Key VK_F11 To DevVnd()
		Set Key VK_F12 To
		
		If nOpcA == 1
			lRetorno := .T.
			aHeader   := aClone(aSavHead)
			
			nPNfOri    := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_NFORI"  })
			nPSerOri   := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_SERIORI"})
			nPItemOri  := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_ITEMORI"})
			nPLocal    := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_LOCAL"  })
			nPPrcVen   := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_VUNIT"  })
			nPQuant    := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_QUANT"  })
			nPQuant2UM := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_QTSEGUM"})
			nPLoteCtl  := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_LOTECTL"})
			nPNumLote  := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_NUMLOTE"})
			nPDtValid  := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_DTVALID"})
			nPValor    := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_TOTAL"  })
			nPValDesc  := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_VALDESC"})
			nPDesc     := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_DESC"   })
			nPosCod    := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_COD"    })
			nPosTes    := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_TES"    }) 
			nPosCC     := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_CC"     })
			nPosDescr  := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_DESCR"  })
			nPosUM     := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_UM"     })
			nPosSegUM  := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_SEGUM"  })
			
			DbSelectArea(cAliasTrb)
			DbGoTop()
			nItemAtu := 0
			While !Eof()
				If (cAliasTRB)->D2_OK <> "X"
					DbSkip()
					Loop
				EndIf
				aAdd(aRecSD2, (cAliasTRB)->D2_RECNO)
				nItemAtu++
				If nItemAtu > Len(aCols) .Or. !Empty(AllTrim(aCols[nItemAtu][nPosCod]))
					aColsNew := {}
					aAdd(aColsNew, Array(Len(aHeader) + 1))
					For nColTot := 1 To Len(aHeader)
						If Trim(aHeader[nColTot][2]) == "D1_ITEM"
							aColsNew[1][nColTot] := "00"+(cAliasTRB)->D2_ITEM
						Else
							aColsNew[1][nColTot] := CriaVar(aHeader[nColTot][2])
						EndIf
					Next
					aColsNew[1][Len(aHeader) + 1] := .F.
					
					aAdd(aCols, aColsNew[1])
					N := Len(aCols)
				EndIf
				
				DbSelectArea("SB1")
				DbSetOrder(1)
				DbSeek(xFilial("SB1") + (cAliasTRB)->D2_COD)
				DbSelectArea(cAliasTRB)
				
				If nPosCod <> 0
					aCols[N][nPosCod] := (cAliasTRB)->D2_COD
				EndIf
				
				If nPosDescr <> 0
					aCols[N][nPosDescr] := SB1->B1_DESC
				EndIf
				
				If nPosUM <> 0
					aCols[N][nPosUM] := (cAliasTRB)->D2_UM
				EndIf
				
				If nPosSegUM <> 0
					aCols[N][nPosSegUM] := (cAliasTRB)->D2_SEGUM
				EndIf
				
				If nPosDescr <> 0
					aCols[N][nPosDescr] := SB1->B1_DESC
				EndIf
				
				If nPosTes <> 0
					aCols[N][nPosTes] := MV_PAR02
				EndIf
				
				If nPosCC <> 0
					aCols[N][nPosCC] := MV_PAR03
				EndIf
				
				If nPNfOri <> 0
					aCols[N][nPNfOri] := (cAliasTRB)->D2_DOC
				EndIf
				
				If nPSerOri <> 0
					aCols[N][nPSerOri] := (cAliasTRB)->D2_SERIE
				EndIf
				
				If nPItemOri <> 0
					aCols[N][nPItemOri] := (cAliasTRB)->D2_ITEM
				EndIf
				
				If nPLocal <> 0
					aCols[N][nPLocal] := MV_PAR04 //(cAliasTRB)->D2_LOCAL
				EndIf
				
				If nPPrcVen <> 0
					aCols[N][nPPrcVen] := (cAliasTRB)->D2_PRUNIT
				EndIf
				
				If nPQuant <> 0 .And. (aCols[N][nPQuant] > (cAliasTRB)->D2_QUANT .Or. aCols[N][nPQuant] == 0)
					aCols[N][nPQuant] := (cAliasTRB)->D2_QUANT
					If nPQuant2UM <> 0
						aCols[N][nPQuant2UM] := (cAliasTRB)->D2_QTSEGUM
					EndIf
				EndIf
				
				If Rastro((cAliasTRB)->D2_COD)
					If nPLoteCtl <> 0
						aCols[N][nPLoteCtl] := (cAliasTRB)->D2_LOTECTL
					EndIf
					
					If nPNumLote <> 0
						aCols[N][nPNumLote] := (cAliasTRB)->D2_NUMLOTE
					EndIf
					
					If nPDtValid <> 0
						dbSelectArea("SB8")
						dbSetOrder(3)
						If MsSeek(xFilial("SB8")+(cAliasTRB)->D2_COD+aCols[N][nPLocal]+aCols[n][nPLoteCtl]+IIf(Rastro((cAliasTRB)->D2_COD,"S"),aCols[N][nPNumLote],""))
							aCols[n][nPDtValid] := SB8->B8_DTVALID
						EndIf
					EndIf
				EndIf
				
				If nPValDesc <> 0 .And. nPQuant <> 0 .And. nPDesc <> 0
					aCols[n][nPValDesc] := a410Arred(((cAliasTRB)->D2_PRUNIT-(cAliasTRB)->D2_PRCVEN)*IIf(aCols[n][nPQuant]==0,1,aCols[n][nPQuant]),"D1_VALDESC")
					aCols[n][nPDesc]    :=  (cAliasTRB)->D2_DESC
				EndIf
				
				If (cAliasTRB)->D2_QUANT+(cAliasTRB)->D2_QTDEDEV == aCols[n][nPQuant] // devolucao total
					aCols[n][nPValDesc] := (cAliasTRB)->D2_DESCON + (cAliasTRB)->D2_DESCZFR
					aCols[n][nPValor]	:= (cAliasTRB)->D2_TOTAL + (cAliasTRB)->D2_DESCON + (cAliasTRB)->D2_DESCZFR
				Else
					aCols[n][nPValor] := a410Arred(IIf(aCols[n][nPQuant]==0,1,aCols[n][nPQuant])*aCols[n][nPPrcVen],"D1_TOTAL")
					If aCols[n][nPValor] > (cAliasTRB)->D2_TOTAL2
						aCols[n][nPValor]   := (cAliasTRB)->D2_TOTAL2
						aCols[n][nPValDesc] := (cAliasTRB)->D2_TOTAL2-(cAliasTRB)->D2_TOTAL
					EndIf
				EndIf
				
				&(cReadVar) := (cAliasTRB)->D2_DOC
				
				DbSelectArea(cAliasTrb)
				DbSkip()
			End
		EndIf
	Else
		HELP(" ",1,"F4NAONOTA")
	EndIf
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Restaura a integridade da rotina                                    ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea(cAliasTRB)
	dbCloseArea()
EndIf
dbSelectArea("SA1")
RestArea(aArea)
SetFocus(nHdl)
n := 1
Return(lRetorno)

Static Function Cal_MIte()
RecLock(cAliasTrb, .F.)
If Empty(AllTrim((cAliasTrb)->D2_OK))
	(cAliasTrb)->D2_OK := "X"
Else
	(cAliasTrb)->D2_OK := " "
EndIf
MsUnLock()
Return(.T.)

Static Function Cal_MGrd()
Local cGrd := SubStr((cAliasTrb)->D2_COD, 1, TamP + TamC)
DbSetOrder(1)
MsSeek((cAliasTrb)->D2_DOC + (cAliasTrb)->D2_SERIE + cGrd)
While !Eof() .And. cGrd == SubStr((cAliasTrb)->D2_COD, 1, TamP + TamC)
	RecLock(cAliasTrb, .F.)
	(cAliasTrb)->D2_OK := "X"
	MsUnLock()
	DbSkip()
End
Return(.T.)

Static Function Cal_MTot()
DbGoTop()
While !Eof()
	RecLock(cAliasTrb, .F.)
	(cAliasTrb)->D2_OK := "X"
	MsUnLock()
	DbSkip()
End
Return(.T.)

Function Cal_SD2ToaCols(nRecSD2,nItem)
Local aArea	:= GetArea()
Local aAreaSD2	:= SD2->(GetArea())
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Posiciona na item da Nota Original          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SD2")
MsGoto(nRecSD2)
dbSelectArea("SF2")
dbSetOrder(1)
MsSeek(xFilial("SF2") + SD2->D2_DOC + SD2->D2_SERIE + SD2->D2_CLIENTE + SD2->D2_LOJA)
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Dispara o ponto para cada item da NF        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If ExistBlock( "MT103INF" )
	ExecBlock("MT103INF", .F., .F., {nItem})
EndIf
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Atualiza a Funcao Fiscal                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
MaColsToFis(aHeader, aCols, nItem, "MT100", .F.)
MaFisAlt("IT_RECORI", nRecSD2, nItem)
MaFisAlt("NF_UFORIGEM", SF2->F2_EST)
//Eval(bListRefresh)


RestArea(aArea)
RestArea(aAreaSD2)
Return(.T.)

Static Function GeraX1(cPerg)
Local j, i
Local _sAlias := Alias()
Local aRegs   := {}

dbSelectArea("SX1")
dbSetOrder(1)

AADD(aRegs,{cPerg,"01",STR0014,"","","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",   "",""}) //"Emissao         ?"
AADD(aRegs,{cPerg,"02",STR0015,"","","mv_ch2","C",03,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SF4",""}) //"TES             ?"
AADD(aRegs,{cPerg,"03",STR0016,"","","mv_ch3","C",09,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SI3",""}) //"Centro de Custo ?"
AADD(aRegs,{cPerg,"04",STR0017,"","","mv_ch4","C",02,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","",   "",""}) //"Armazem         ?"

For i := 1 to Len(aRegs)
	If !dbSeek(cPerg + aRegs[i, 2])
		RecLock("SX1", .T.)
		For j := 1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	EndIf
Next
dbSelectArea(_sAlias)
Return(Nil)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMATA110   บAutor  ณFernando Roquete    บ Data ณ  06/12/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณDistribui o item da solicitacao de compras sem tamanho      บฑฑ
ฑฑบ          ณdefinido, nos tamanhos definidos pela grade.                บฑฑ
ฑฑบ          ณPE na inclusao da solicitacao de Compras.                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function MATA110()

Local nItem  := 0
Local _aArea := GetArea()
Local ni, J, I

CHKTEMPLATE("CAL")

If  INCLUI
	nCpo   := SC1->(FCount())
	aSC1   := {}
	ccMasc := GetMv("MV_MASCGRD")
	ccn1   := AT(",",ccMasc)
	ccTamP := Val( Left(CCMasc,CCn1-1) )               //.. Tamanho da Referencia
	ccn2   := AT(",",Substr(ccMasc,ccn1+1) )
	ccTaml := Val( Substr(ccMasc,ccn1+1,ccn2-1) ) //.. Tamanho das Linhas
	ccTamC := Val( Substr(ccMasc,ccn1+ccn2+1) )   //.. Tamanho das Colunas
	
	dbSelectArea("SC1")
	dbSetorder(1)
	dbSeek(xFilial("SC1")+CA110NUM,.F.)
	While ! EoF() .And. SC1->C1_Filial==xFilial("SC1") .And.;
		SC1->C1_Num==CA110NUM
		
		AADD(aSC1, Array(nCpo))
		For ni:=1 to FCount()
			aSC1[Len(aSC1),ni]:=FieldGet(ni)
		Next
		dbSelectArea("SC1")
		dbskip()
	End
	
	dbSelectArea("SC1")
	dbSetorder(1)
	dbSeek(xFilial("SC1")+CA110NUM,.F.)
	While ! EoF() .And. SC1->C1_Filial==xFilial("SC1") .And.;
		SC1->C1_Num==CA110NUM
		Reclock("SC1",.F.)
		dbdelete()
		MsUnLock()
		dbskip()
	End
	
	nItem := 0
	For I:= 1 to Len(aSC1)
		dbSelectArea("SC1")
		ncVar1  := aSC1[I, FieldPos("C1_TCOD")]
		ncVar2  := aSC1[I, FieldPos("C1_TQTD")]
		ncVar3  := aSC1[I, FieldPos("C1_TQUJE")]
		ncVar4  := FieldPos("C1_PRODUTO")
		ncQ     := 0
		ncQQuje := 0
		
		If Empty(ncVar1) // Item Sem Grade
			dbSelectArea("SB1")
			dbSetorder(1)
			dbSeek(xFilial("SB1")+aSc1[I, ncVar4],.F.)
			DescProd :=SubStr(SB1->B1_Desc,1,30)
			LocPad   :=SB1->B1_LocPad
			QtdSegUm := 0
			If Found()
				If  SB1->B1_Conv > 0
					If SB1->B1_TipConv=="M"
						QtdSegUm := SC1->C1_QUANT / SB1->B1_Conv
					Else
						QtdSegUm := SC1->C1_QUANT * SB1->B1_Conv
					Endif
				Endif
			Endif
			
			nItem++
			Reclock("SC1",.T.)
			For J:=1 to nCpo
				Do Case
					Case FieldName(J)=="C1_FILIAL"
						FieldPut(J,xFilial("SC1"))
					Case FieldName(J)=="C1_ITEM"
						FieldPut(J, StrZero(nItem, Len(C1_ITEM)))
					Case FieldName(J)=="C1_QTSEGUM"
						FieldPut(J,QtdSegUm)
					Otherwise
						FieldPut(J,aSC1[I,J])
				EndCase
			Next
			MsUnlock()
			
			dbSelectArea("SB2")
			dbSetorder(1)
			dbSeek(xFilial("SB2")+ SC1->C1_PRODUTO + LocPad,.F.)
			If Found()
				Reclock("SB2",.F.)
			Else
				Reclock("SB2",.T.)
			Endif
			SB2->B2_Filial  := xFilial("SB2")
			SB2->B2_Cod     := SC1->C1_PRODUTO
			SB2->B2_Local   := LocPad
			SB2->B2_SalPedi := SB2->B2_SalPedi + SC1->C1_QUANT
			MsUnlock()
		EndIf
		
		While !Empty(ncVar1)
			nItem++
			nc1 := At("/",ncVar1 )
			nc2 := At("/",ncVar2 )
			nc3 := At("/",ncVar3 )
			
			ncQCod    := Left(ncVar1 , nc1-1)
			ncQ       := Val( Left( ncVar2, nc2-1 ) )
			ncQQuje   := Val( Left( ncVar3, nc3-1 ) )
			DescProd  := ""
			LocPad    := ""
			QtdSegUm  := 0.00
			
			If ncQ > 0
				Produto  :=SubStr(SubStr(aSC1[I,ncVar4],1,ccTamP+ccTaml)  +ncQCod+Space(15),1,15)
				ProdOri  :=aSC1[I,ncVar4]
				
				dbSelectArea("SB1")
				dbSetorder(1)
				dbSeek(xFilial("SB1")+Produto,.F.)
				If Found()
					DescProd := SubStr(SB1->B1_Desc,1,30)
					LocPad   := SB1->B1_LocPad
					If  SB1->B1_Conv > 0
						If SB1->B1_TipConv=="M"
							QtdSegUm := nCq/SB1->B1_Conv
						Else
							QtdSegUm := nCq*SB1->B1_Conv
						Endif
					Endif
				Endif
				
				Reclock("SC1",.T.)
				For J:=1 to nCpo
					Do Case
						Case FieldName(J)=="C1_FILIAL"
							FieldPut(J,xFilial("SC1"))
						Case FieldName(J)=="C1_PRODUTO"
							FieldPut(J, Produto)
						Case FieldName(J)=="C1_ITEM"
							FieldPut(J, StrZero(nItem, Len(C1_ITEM)))
						Case FieldName(J)=="C1_QUANT"
							FieldPut(J,ncQ)
						Case FieldName(J)=="C1_QTSEGUM"
							FieldPut(J,QtdSegUm)
						Case FieldName(J)=="C1_TCOD"
							FieldPut(J, "")
						Case FieldName(J)=="C1_TQTD"
							FieldPut(J,"")
						Case FieldName(J)=="C1_DESCRI"
							FieldPut(J, DescProd)
						Otherwise
							FieldPut(J,aSC1[I,J])
					EndCase
				Next
				MsUnlock()
				
				dbSelectArea("SB2")
				dbSetorder(1)
				dbSeek(xFilial("SB2")+ Produto+LocPad,.F.)
				If Found()
					Reclock("SB2",.F.)
				Else
					Reclock("SB2",.T.)
				Endif
				SB2->B2_Filial   := xFilial("SB2")
				SB2->B2_Cod      := Produto
				SB2->B2_Local    := LocPad
				SB2->B2_SalPedi  := SB2->B2_SalPedi+ncQ
				MsUnlock()
				
				dbSelectArea("SB2")
				dbSetorder(1)
				dbSeek(xFilial("SB2")+ProdOri+LocPad,.F.)
				If Found()
					Reclock("SB2",.F.)
					SB2->B2_SalPedi := SB2->B2_SalPedi-ncQ
					MsUnlock()
				Endif
			Endif
			
			ncVar1 := Substr(ncVar1,nc1+1)
			ncVar2 := Substr(ncVar2,nc2+1)
			ncVar3 := Substr(ncVar3,nc3+1)
		End
	Next
Endif

RestArea(_aArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMC010GRV  บAutor  ณMicrosiga           บ Data ณ  01/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ponto de Entrada na formacao do preco de venda.            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function MC010GRV(LXX)

Local nn
Local _aArea     := GetArea()
Local Masc_Grade := GetMv("MV_MASCGRD")
Local n1   		 := AT(",",Masc_Grade)
Local TamP       := Val( Left(Masc_Grade,n1-1) )        //.. Tamanho da Referencia
Local n2         := AT(",",Substr(Masc_Grade,n1+1) )
Local Taml       := Val( Substr(Masc_Grade,n1+1,n2-1) ) //.. Tamanho das Linhas

CHKTEMPLATE("CAL")

IF !PARAMIXB
	RETURN
ENDiF

nPrc1 := 0
For nn := 1 to Len( aArray )
	If Left(aArray[nn,3],2) == "#1"
		//... Campo como valor do Preco de venda 1
		nPrc1 := aArray[ nn, 6]
		Exit
	EndIf
Next

cCodPad := Sb1->B1_Cod

DbSelectArea("SB1"); DbSetOrder(1)
DbSeek( xFilial("SB1") + Left(B1_Cod,Tamp+TamL) )
While !Eof() .and. Left(B1_Cod,Tamp+TamL) == Left( cCodPad, Tamp+TamL)
	RecLock("SB1",.f.)
	Sb1->B1_Prv1 :=  nPrc1
	MsUnLock()
	DbSkip()
EndDo

RestArea(_aArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMT100GRV  บAutor  ณSigaSul             บ Data ณ  06/11/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ pto de entrada para atualizar a quantidade prevista nos    บฑฑ
ฑฑบ          ณ arquivo de saldos atuais (sb2) dos produtos da grade,      บฑฑ
ฑฑบ          ณ executado antes da gravacao dos dados (alteracao,inclusao eบฑฑ
ฑฑบ          ณ exclusao)												  บฑฑ
ฑฑบ          ณ Atualiza tambem a quant.ja entregue da solicitacao         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ mata103                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function mt100grv()

Local i1, nK, i
Local _aArea    := GetArea()
Local ccMasc    := GetMv("MV_MASCGRD")
Local ccn1      := AT(",",ccMasc)
Local ccTamP    := Val( Left(CCMasc,CCn1-1) )        //.. Tamanho da Referencia
Local ccn2      := AT(",",Substr(ccMasc,ccn1+1) )
Local ccTaml    := Val( Substr(ccMasc,ccn1+1,ccn2-1) ) //.. Tamanho das Linhas
Local ni     	:=1

lExclui:=.f.

CHKTEMPLATE("CAL")

If !Inclui .And. !Altera
	lExclui:=.t.
End


For i1 := 1 to Len(aHeader)
	if alltrim(aHeader[i1,2]) == "D1_TQTD"
		nD1_TQTD := i1
	elseif alltrim(aHeader[i1,2]) == "D1_TCOD"
		nD1_TCOD := i1
	elseif alltrim(aHeader[i1,2]) == "D1_PEDIDO"
		nD1_Pedido := i1
	elseif alltrim(aHeader[i1,2]) == "D1_ITEMPC"
		nD1_ItemPc := i1
	elseif alltrim(aHeader[i1,2]) == "D1_QUANT"
		nD1_QUANT := i1
	elseif alltrim(aHeader[i1,2]) == "D1_COD"
		nD1_Produto := i1
	elseif alltrim(aHeader[i1,2]) == "D1_OP"
		nD1_Op := i1
	elseif alltrim(aHeader[i1,2]) == "D1_TES"
		nD1_Tes := i1
	elseif alltrim(aHeader[i1,2]) == "D1_TQTDPED"
		nD1_TQtdPed := i1
	endif
Next


//===============================================================================
// instrucao igual ao gatilho calg07 para iniciar grade quando nao
// foi digitado nada ao puxar o PC
//===============================================================================

If Empty( aCols[n,nD1_TCOD] ) .And. !Empty( aCols[n,nD1_Pedido] )
	DbSelectArea("SC7")
	DbSetOrder(1)
	DbSeek( xFilial("SC7") + aCols[n,nD1_Pedido] + aCols[n,nD1_ItemPc] )
	aCols[n,nD1_TCOD] := SC7->C7_TCOD
	aCols[n,nD1_TQTD] := T_sld_grd_pc()  // fcao que esta no calg07
	cTQtd   :=Sc7->c7_TQTD
	cTCod   :=Sc7->c7_TCOD
	aTQtd   :={}
	aTCod   :={}
	
	T_getgrade()
	
Endif

//===============================================================================
// instrucao para baixar a quantidade do pedido original qdo necessitar
//===============================================================================

SF4->(dbSetOrder(1))

DbSelectArea("SD1")
DbSetOrder(1)
DbSeek( xFilial("SD1") + CNFISCAL,.t.)
While D1_DOC==CNFISCAL .And. !Eof()
	SF4->(dbSeek(xFilial("SF4")+SD1->D1_TES))
	
	If Sf4->f4_Estoque <> "S" .or. !Empty(Sd1->D1_Op)
		dbskip()
		loop
	End
	
	If Empty(SD1->D1_TCOD)  // nao tem grade
		dbskip()
		loop
	End
	
	If !Empty(SD1->D1_PEDIDO)  // tem PC
		
		DbSelectArea("SC7")
		DbSetOrder(1)
		DbSeek( xFilial("SC7") + SD1->D1_PEDIDO + SD1->D1_ITEMPC)
		
		cTQtd   := SC7->C7_TQUJE
		cTcOD   := SC7->C7_TCod
		aTQtd   := {}
		aTCod   := {}
		
		T_GetGrade() // fcao propria
		
		aTQtdS  := aTQtd
		
		If !Empty(SC7->C7_NUMSC) // tem solicitacao

			atu_qujec1()  // altera a quant.ja entregue da solicitacao
	
		Endif
		// variaveis para uso da funcao getgrade()
		cTQtd   := SC7->C7_TQTD
		cTcOD   := SC7->C7_TCod
		aTQtd   := {}
		aTCod   := {}
		
		T_GetGrade() // fcao propria
		
		aTQtdI:=aTQtd
		aTCodI:=aTCod
		
		For nK:=1 to Len(aTQtdI)
			aTQtdI[nK]:=aTQtdI[nK]-aTQtdS[nK]
		Next
		
	End
	
	// variaveis para uso da funcao getgrade()
	cTQtd   := SD1->D1_TQTD
	cTcOD   := SD1->D1_TCod
	aTQtd   := {}
	aTCod   := {}
	
	T_GetGrade()
	
	aTQtdF:=aTQtd
	aTCodF:=aTCod
	
	cTQtd   := SD1->D1_TQTDPED
	cTcOD   := SD1->D1_TCod
	aTQtd   := {}
	aTCod   := {}
	
	T_GetGrade()
	
	aTQtdFSol:=aTQtd
	
	If Empty(SD1->D1_PEDIDO)
		aTCodI:=aTCodF
		Declare aTQtdI[Len(aTCodF)]
		Afill(aTQtdI,0)
	End
	
	lEncerra  := If((SC7->C7_QUANT-SC7->C7_QUJE) <= 0 ,.T.,.F.)
	
	For i:=1 To Len(aTCodF)
		
		nDif:= aTQtdF[i] - aTQtdFSol[i]
		
		ccProduto := Left(SD1->D1_COD, ccTamp + ccTamL )  + aTCodF[i]
		
		DbSelectArea("SB1")
		DbSeek(xfilial("SB1") + ccProduto)
		
		DbSelectArea("SB2")
		If !DbSeek(xfilial("SB2") + Sb1->B1_Cod + Sb1->B1_LocPad)
			RecLock("SB2",.t.)
			Replace b2_Filial With xFilial("SB2") ,;
			b2_Cod    With Sb1->B1_Cod    ,;
			b2_Local  With Sb1->B1_LocPad
		Else
			RecLock("SB2",.F.)
		End
		
		Replace b2_salpedi With b2_salpedi + aTQtdFSol[i]
		MsUnlock()
		
		If lEncerra
			RecLock("SB2",.F.)
			Replace b2_salpedi With b2_salpedi + aTQtdI[i]
			MsUnlock()
		End
		//U_Sd1100e()
	Next
	DbSelectArea("SD1")
	dbSkip()
	
END

If lExclui
	Return(.t.)
end

// -----------------------------------------------------------------------------------------------
// instrucoes para atualizar o campo tqtdPED (quantidade utilizada do PC) do acols
// -----------------------------------------------------------------------------------------------
For nI:=1 To Len(aCols)
	
	If Empty(aCols[ni,nD1_TCOD])  // nao tem grade
		loop
	End
	
	If Empty(aCols[ni,nD1_PEDIDO])  // nao tem PC
		loop
	End
	
	DbSelectArea("SC7")
	DbSetOrder(1)
	DbSeek(xFilial("SC7") + aCols[ni,nD1_PEDIDO] + aCols[ni,nD1_ItemPc])
	
	// variaveis para uso da funcao getgrade()
	cTQtd   := SC7->C7_TQTD
	cTcOD   := SC7->C7_TCod
	aTQtd   := {}
	aTCod   := {}
	
	T_GetGrade() // fcao propria
	
	aTQtdC7 := aTQtd
	
	cTQtd   := SC7->C7_TQUJE
	cTcOD   := SC7->C7_TCod
	aTQtd   := {}
	aTCod   := {}
	
	T_GetGrade()
	
	For nK:=1 To len(aTQtdC7)
		aTQtdC7[nK]:=aTQtdC7[nK]-aTQtd[nK]
	Next
	
	cTQtd   := aCols[nI,nD1_TQTD]
	cTcOD   := aCols[nI,nD1_TCOD]
	aTQtd   := {}
	aTCod   := {}
	aTQtdPed:= {}
	
	T_GetGrade()
	
	For nK:=1 To len(aTQtdC7)
		nQuant:=If(aTQtd[nK]<=aTQtdC7[nK],aTQtd[nK],aTQtdC7[nK])
		Aadd(aTQtdPed,nQuant)
	Next
	
	cQtdPed:=	""
	For nk:=1 To Len(aTQtdPeD)
		cQtdped:=	cQtdped + Str(aTQtdped[nk],5) + "/"
	Next
	
	Acols[nI,nD1_TQTDPED]:=cQtdped
	
Next

//===============================================================================
// agora inicio a atualizacao do SB2 pelos novos dados digitados, sempre alterando
// somente a diferenca entre SC1 e SC7 (INCLUSAO)
//===============================================================================

For ni:=1 To len(aCols)
	SF4->(dbSeek(xFilial("SF4")+aCols[ni,nD1_TES]))
	
	If Sf4->f4_Estoque <> "S" .or. !Empty(aCols[ni,nD1_OP])
		dbskip()
		loop
	End
	If Empty(aCols[ni,nD1_TCOD])  // nao tem grade
		loop
	End
	
	If !Empty(aCols[ni,nD1_PEDIDO])  // tem pedido
		DbSelectArea("SC7")
		DbSetOrder(1)
		DbSeek( xFilial("SC7") + aCols[ni,nD1_PEDIDO] + aCols[ni,nD1_ItemPc])
		
		atu_qujeC7(nI)
		
		cTQtd   := SC7->C7_TQTD
		cTcOD   := SC7->C7_TCod
		aTQtd   := {}
		aTCod   := {}
		
		T_GetGrade() // fcao propria
		
		aTQtdI:=aTQtd
		aTCodI:=aTCod
		
		cTQtd   := SC7->C7_TQUJE
		cTcOD   := SC7->C7_TCod
		aTQtd   := {}
		aTCod   := {}
		
		T_GetGrade() // fcao propria
		
		For nK:=1 to Len(aTQtdI)
			aTQtdI[nK]:=aTQtdI[nK]-aTQtd[nK]
		Next
		
	End
	
	// variaveis para uso da funcao getgrade()
	cTQtd   := aCols[nI,nD1_TQTD]
	cTcOD   := aCols[nI,nD1_TCod]
	aTQtd   := {}
	aTCod   := {}
	
	T_GetGrade()
	
	aTQtdF:=aTQtd
	aTCodF:=aTCod
	
	cTQtd   := aCols[nI,nD1_TQTDPED]
	cTcOD   := aCols[nI,nD1_TCOD]
	aTQtd   := {}
	aTCod   := {}
	
	T_GetGrade()
	
	aTQtdFSol:=aTQtd
	
	If Empty(aCols[ni,nD1_PEDIDO])
		aTCodI:=aTCodF
		Declare aTQtdI[Len(aTCodF)]
		Afill(aTQtdI,0)
	End
	
	lEncerra  := If(SC7->C7_QUANT-(SC7->C7_QUJE + aCols[nI,nD1_QUANT]) <= 0 ,.T.,.F.)
	
	For i:=1 To Len(aTCodF)
		
		ccProduto := Left(aCols[ni,nD1_PRODUTO], ccTamp + ccTamL )  + aTCodF[i]
		
		DbSelectArea("SB1")
		DbSeek(xfilial("SB1") + ccProduto)
		
		DbSelectArea("SB2")
		If !DbSeek(xfilial("SB2") + Sb1->B1_Cod + Sb1->B1_LocPad)
			RecLock("SB2",.t.)
			Replace b2_Filial With xFilial("SB2") ,;
			b2_Cod    With Sb1->B1_Cod    ,;
			b2_Local  With Sb1->B1_LocPad
		Else
			RecLock("SB2",.F.)
		End
		
		//Replace b2_QATU    With b2_QATU  + aTQtdF[i]
		Replace b2_salpedi With b2_salpedi - aTQtdFSol[i]
		MsUnlock()
		
		If lEncerra
			RecLock("SB2",.F.)
			Replace b2_salpedi With b2_salpedi - aTQtdI[i]
			MsUnlock()
		End
		
	Next
	
Next

RestArea(_aArea)

Return(.t.)

//========================================================================================================================
Static Function atu_qujeC1()
//========================================================================================================================
Local nk

cTQtd   := SD1->D1_TQTDPED    //C7_TQTD
cTcOD   := SD1->D1_TCod
aTQtd   := {}
aTCod   := {}

T_GetGrade() // fcao propria

aTQtdC7 := aTQtd

cTQtd   := SC7->C7_TQUJE
cTcOD   := SC7->C7_TCod
aTQtd   := {}
aTCod   := {}

T_GetGrade() // fcao propria

For nk:=1 To Len(aTQtdC7)
	nDif     :=aTQtd[nk]-aTQtdC7[nk]
	aTQtd[nk]:=nDif
NExt

cQtdQuje:=	""
For nk:=1 To Len(aTQtd)
	cQtdQuje:=	cQtdQuje + Str(aTQtd[nk],5) + "/"
Next

RecLock("SC1",.f.)
SC1->C1_TQUJE := cQtdQuje
msUnlock()
Return

//========================================================================================================================
Static Function atu_qujeC7(nI)
//========================================================================================================================
Local nk

cTQtd   := aCols[nI,nD1_TQTDPEd]   //nC7_TQTD]
cTcOD   := aCols[nI,nD1_TCOD]
aTQtd   := {}
aTCod   := {}

T_GetGrade() // fcao propria

aTQtdD1 := aTQtd

cTQtd   := SC7->C7_TQUJE
cTcOD   := SC7->C7_TCod
aTQtd   := {}
aTCod   := {}

T_GetGrade() // fcao propria

aTQtdC7 := aTQtd

cTQtd   := SC7->C7_TQTD
cTcOD   := SC7->C7_TCod
aTQtd   := {}
aTCod   := {}

T_GetGrade() // fcao propria

For nk:=1 To Len(aTQtdC7)
	// acumula a qtde.ja entregue ate o valor maximo igual ao solicitado
	nDif       :=If(aTQtdD1[nk]+aTQtdC7[nk]>aTQtd[nk],aTQtd[nk],aTQtdD1[nk]+aTQtdC7[nk])
	aTQtdC7[nk]:=nDif
NExt

cQtdQuje:=	""
For nk:=1 To Len(aTQtdc7)
	cQtdQuje:=	cQtdQuje + Str(aTQtdc7[nk],5) + "/"
Next

RecLock("SC7",.f.)
SC7->C7_TQUJE := cQtdQuje
msUnlock()
Return

//========================================================================================================================
Template Function sld_grd_pc() // saldo da grade do PC
//========================================================================================================================
Local nk
cTQtd   := SC7->C7_TQUJE
cTcOD   := SC7->C7_TCod
aTQtd   := {}
aTCod   := {}

T_GetGrade() // fcao propria

aTQtdC7 := aTQtd

cTQtd   := SC7->C7_TQTD
cTcOD   := SC7->C7_TCod
aTQtd   := {}
aTCod   := {}

T_GetGrade() // fcao propria

For nk:=1 To Len(aTQtdC7)
	nDif     :=aTQtd[nk]-aTQtdC7[nk]
	aTQtd[nk]:=nDif
NExt

cQtdQuje:=	""
For nk:=1 To Len(aTQtd)
	cQtdQuje:=	cQtdQuje + Str(aTQtd[nk],5) + "/"
Next

Return(cQtdQuje)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMT120GRV  บAutor  ณSigaSul             บ Data ณ  06/11/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ pto de entrada para atualizar a quantidade prevista nos    บฑฑ
ฑฑบ          ณ arquivo de saldos atuais (sb2) dos produtos da grade,      บฑฑ
ฑฑบ          ณ executado antes da gravacao dos dados (alteracao,inclusao eบฑฑ
ฑฑบ          ณ exclusao)												  บฑฑ
ฑฑบ          ณ Atualiza tambem a quant.ja entregue da solicitacao         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ mata120                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function mt120grv()

Local i1, i, nI
Local _aArea    := GetArea()
Local ccMasc    := GetMv("MV_MASCGRD")
Local ccn1      := AT(",",ccMasc)
Local ccTamP    := Val( Left(CCMasc,CCn1-1) )        //.. Tamanho da Referencia
Local ccn2      := AT(",",Substr(ccMasc,ccn1+1) )
Local ccTaml    := Val( Substr(ccMasc,ccn1+1,ccn2-1) ) //.. Tamanho das Linhas
lExclui:=.f.

CHKTEMPLATE("CAL")

If !Inclui .And. !Altera
	lExclui:=.t.
End

For i1 := 1 to Len(aHeader)
	if alltrim(aHeader[i1,2]) == "C7_TQTD"
		nC7_TQTD := i1
	elseif alltrim(aHeader[i1,2]) == "C7_TQTDSOL"
		nC7_TQTDSOL := i1
	elseif alltrim(aHeader[i1,2]) == "C7_TCOD"
		nC7_TCOD := i1
	elseif alltrim(aHeader[i1,2]) == "C7_QUANT"
		nC7_QUANT := i1
	elseif alltrim(aHeader[i1,2]) == "C7_PRODUTO"
		nC7_Produto := i1
	elseif alltrim(aHeader[i1,2]) == "C7_NUMSC"
		nC7_NumSC := i1
	elseif alltrim(aHeader[i1,2]) == "C7_ITEMSC"
		nC7_ItemSC := i1
	elseif alltrim(aHeader[i1,2]) == "C7_NUM"
		nC7_Num := i1
	elseif alltrim(aHeader[i1,2]) == "C7_ITEM"
		nC7_Item := i1
	elseif alltrim(aHeader[i1,2]) == "C7_SEQUEN"
		nC7_Sequen := i1
	endif
Next

//===============================================================================
// instrucao para baixar a quantidade da solicitacao original qdo necessitar
//===============================================================================

DbSelectArea("SC7")
DbSetOrder(1)
DbSeek( xFilial("SC7") + CA120NUM,.t.)
While !Eof() .and. C7_NUM==CA120NUM
	
	If Empty(SC7->C7_TCOD)  // nao tem grade
		dbskip()
		loop
	End
	
	// variaveis para uso da funcao getgrade()
	cTQtd   := SC7->C7_TQTD
	cTcOD   := SC7->C7_TCod
	aTQtd   := {}
	aTCod   := {}
	
	T_GetGrade()
	
	aTQtdF:=aTQtd
	aTCodF:=aTCod
	
	cTQtd   := SC7->C7_TQTDSOL
	cTcOD   := SC7->C7_TCod
	aTQtd   := {}
	aTCod   := {}
	
	T_GetGrade()
	
	If Empty(SC7->C7_NUMSC)
		aTCodI:=aTCodF
		Declare aTQtdI[Len(aTCodF)]
		Afill(aTQtdI,0)
	End
	
	lEncerra  := If((SC1->C1_QUANT-SC1->C1_QUJE) <= 0 ,.T.,.F.)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ
	//ณsoma a quantidade genericaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	DbSelectArea("SB1")
	DbSeek(xfilial("SB1") + SC7->C7_PRODUTO)
	
	DbSelectArea("SB2")
	If !DbSeek(xfilial("SB2") + Sb1->B1_Cod + Sb1->B1_LocPad)
		RecLock("SB2",.t.)
		Replace b2_Filial With xFilial("SB2") ,;
		b2_Cod    With Sb1->B1_Cod    ,;
		b2_Local  With Sb1->B1_LocPad
	Else
		RecLock("SB2",.F.)
	End
	
	Replace b2_salpedi With b2_salpedi + SC7->C7_QUANT
	MsUnlock()
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ
	//ณfim da soma d quantidade genericaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	
	For i:=1 To Len(aTCodF)
		
		ccProduto := Left(SC7->C7_PRODUTO, ccTamp + ccTamL )  + aTCodF[i]
		
		DbSelectArea("SB1")
		DbSeek(xfilial("SB1") + ccProduto)
		
		DbSelectArea("SB2")
		If !DbSeek(xfilial("SB2") + Sb1->B1_Cod + Sb1->B1_LocPad)
			RecLock("SB2",.t.)
			Replace b2_Filial With xFilial("SB2") ,;
			b2_Cod    With Sb1->B1_Cod    ,;
			b2_Local  With Sb1->B1_LocPad
		Else
			RecLock("SB2",.F.)
		End
		
		Replace b2_salpedi With b2_salpedi - aTQtdF[i]
		MsUnlock()
		
		If lEncerra
			RecLock("SB2",.F.)
			Replace b2_salpedi With b2_salpedi + aTQtdI[i]
			MsUnlock()
		End
		
	Next
	DbSelectArea("SC7")
	dbSkip()
	
END

If lExclui
	Return(.t.)
end

// -----------------------------------------------------------------------------------------------
// instrucoes para atualizar o campo tqtdsol (quantidade utilizada da solicitacao)
// -----------------------------------------------------------------------------------------------
//===============================================================================
// agora inicio a atualizacao do SB2 pelos novos dados digitados, sempre alterando
// somente a diferenca entre SC1 e SC7 (INCLUSAO)
//===============================================================================
nTam   :=Len(aHeader)+1
For ni:=1 To len(aCols)
	
	If Empty(aCols[ni,nC7_TCOD])  // nao tem grade
		loop
	End
	
	If aCols[ni,nTam]
		LOOP
	End
	
	// variaveis para uso da funcao getgrade()
	cTQtd   := aCols[nI,nC7_TQTD]
	cTcOD   := aCols[nI,nC7_TCod]
	aTQtd   := {}
	aTCod   := {}
	
	T_GetGrade()
	
	aTQtdF:=aTQtd
	aTCodF:=aTCod
	
	cTQtd   := aCols[nI,nC7_TQTDSOL]
	cTcOD   := aCols[nI,nC7_TCOD]
	aTQtd   := {}
	aTCod   := {}
	
	T_GetGrade()
	
	
	If Empty(aCols[ni,nC7_NUMSC])
		aTCodI:=aTCodF
		Declare aTQtdI[Len(aTCodF)]
		Afill(aTQtdI,0)
	End
	
	If Altera
		SC7->(DbSetOrder(1))
		SC7->(DbSeek(xFilial("SC7")+CA120NUM + aCols[ni,nC7_ITEM],.F.))
		nDif:=sc7->C7_QTDSOL
	Else
		nDif:=0
	End
	
	lEncerra  := If(SC1->C1_QUANT-(SC1->C1_QUJE + aCols[nI,nC7_QUANT] - nDif) <= 0 ,.T.,.F.)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณbaixa a quantidade genericaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	DbSelectArea("SB1")
	DbSeek(xfilial("SB1") + aCols[ni,nC7_PRODUTO])
	
	DbSelectArea("SB2")
	If !DbSeek(xfilial("SB2") + Sb1->B1_Cod + Sb1->B1_LocPad)
		RecLock("SB2",.t.)
		Replace b2_Filial With xFilial("SB2") ,;
		b2_Cod    With Sb1->B1_Cod    ,;
		b2_Local  With Sb1->B1_LocPad
	Else
		RecLock("SB2",.F.)
	End
	
	
	Replace b2_salpedi With b2_salpedi - aCols[ni,nC7_QUANT]
	MsUnlock()
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณfim da baixa do generico   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	
	For i:=1 To Len(aTCodF)
		
		ccProduto := Left(aCols[ni,nC7_PRODUTO], ccTamp + ccTamL )  + aTCodF[i]
		
		DbSelectArea("SB1")
		DbSeek(xfilial("SB1") + ccProduto)
		
		DbSelectArea("SB2")
		If !DbSeek(xfilial("SB2") + Sb1->B1_Cod + Sb1->B1_LocPad)
			RecLock("SB2",.t.)
			Replace b2_Filial With xFilial("SB2") ,;
			b2_Cod    With Sb1->B1_Cod    ,;
			b2_Local  With Sb1->B1_LocPad
		Else
			RecLock("SB2",.F.)
		End
		
		Replace b2_salpedi With b2_salpedi  + aTQtdF[i]
		
		MsUnlock()
		
		If lEncerra
			RecLock("SB2",.F.)
			Replace b2_salpedi With b2_salpedi - aTQtdI[i]
			MsUnlock()
		End
		
	Next
	
Next

RestArea(_aArea)

Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSD1100E   บAutor  ณMicrosiga           บ Data ณ  07/03/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณUtilizado para efetuar transferencias multiplas quando      บฑฑ
ฑฑบ          ณutilizar Grade para os modulos de calcados                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TPL - Grade de Calcados                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function Sd1100e()

Local nI
Local _aArea := GetArea()

CHKTEMPLATE("CAL")

// ele esta executando este no sb2 e no sa5
SF4->(DbSetOrder(1))
SF4->(DbSeek(xFilial("SF4")+Sd1->D1_Tes))

If Sf4->f4_Estoque == "S" .and. Empty(Sd1->D1_Op) .and. !Empty(Sd1->D1_Tcod)
	ccMasc    := GetMv("MV_MASCGRD")
	ccn1      := AT(",",ccMasc)
	ccTamP    := Val( Left(CCMasc,CCn1-1) )        //.. Tamanho da Referencia
	ccn2      := AT(",",Substr(ccMasc,ccn1+1) )
	ccTaml    := Val( Substr(ccMasc,ccn1+1,ccn2-1) ) //.. Tamanho das Linhas
	ccTamC    := Val( Substr(ccMasc,ccn1+ccn2+1) )   //.. Tamanho das Colunas
	ccZLin    := Replicate("0",ccTamL)
	ccZCol    := Replicate("0",ccTamC)
	ccSeq     := Sd1->D1_NumSeq
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณinstrucao para voltar com a quantidade do pedidoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	SB1->(DbSetorder(1))
	SB1->(DbSeek(xfilial("SB1")+ SD1->D1_COD))
	
	DbSelectArea("SB2")
	DbSeek(xfilial("SB2") + SD1->D1_Cod + SB1->B1_LOCPAD)
	RecLock("SB2")
	SB2->B2_SALPEDI := SB2->B2_SALPEDI - SD1->D1_QTDPEDI 
	msUnlock()
	
	//cTQtd   := SD1->D1_TQTDPED 
	cTQtd   := SD1->D1_TQTD
	cTcOD   := SD1->D1_TCOD
	aTQtd   := {}
	aTCod   := {}
	
	T_GetGrade() // fcao propria
	
	For nI:=1 To len(aTQtd)
		
		ccProduto := Left(Sd1->D1_Cod, ccTamp + ccTamL )  + aTCod[nI]
		SB1->(DbSeek(xfilial("SB1") + ccProduto))
		
		DbSelectArea("SB2")
		If !DbSeek(xfilial("SB2") + Sb1->B1_Cod + Sb1->B1_LocPad)
			RecLock("SB2",.t.)
			Replace b2_Filial With xFilial("SB2") ,;
			b2_Cod    With Sb1->B1_Cod    ,;
			b2_Local  With Sb1->B1_LocPad
		Else
			RecLock("SB2",.F.)
		End
		Replace b2_salpedi  With b2_salpedi  + aTQtd[nI]
		msUnlock()
		
	Next
	
	DbSelectArea("SD3")
	DbSetOrder(4)
	DbSeek(xFilial("SD3")+ccSeq)
	While !Eof() .and. D3_NumSeq == ccSeq
		DbSelectArea("SB2")
		DbSeek(xfilial("SB2")+Sd3->D3_Cod+Sd3->D3_Local)
		RecLock("SB2",.F.)
		If Left( Sd3->D3_Cf ,1) == "R"
			Replace  b2_Qatu  With b2_Qatu  + Sd3->d3_Quant ,;
			b2_Vatu1 With b2_Vatu1 + Sd3->d3_Custo1,;
			b2_Vatu2 With b2_Vatu2 + Sd3->d3_Custo2,;
			b2_Vatu3 With b2_Vatu3 + Sd3->d3_Custo3,;
			b2_Vatu4 With b2_Vatu4 + Sd3->d3_Custo4,;
			b2_Vatu5 With b2_Vatu5 + Sd3->d3_Custo5
		Else
			Replace  b2_Qatu  With b2_Qatu  - Sd3->d3_Quant ,;
			b2_Vatu1 With b2_Vatu1 - Sd3->d3_Custo1,;
			b2_Vatu2 With b2_Vatu2 - Sd3->d3_Custo2,;
			b2_Vatu3 With b2_Vatu3 - Sd3->d3_Custo3,;
			b2_Vatu4 With b2_Vatu4 - Sd3->d3_Custo4,;
			b2_Vatu5 With b2_Vatu5 - Sd3->d3_Custo5
		End
		MsUnlock()
		
		DbSelectArea("SD3")
		RecLock("SD3",.f.)
		DbDelete()
		MsUnlock()
		DbSkip()
	EndDo
EndIf

RestArea(_aArea)

Return(0)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSD1100I   บAutor  ณMicrosiga           บ Data ณ  07/03/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPE utilizado para atualizar saldo em estoque dos produtos   บฑฑ
ฑฑบ          ณda grade a partir da inclusao de Nota Fiscal de Entrada com บฑฑ
ฑฑบ          ณpedido de compra amarrado.    		  					  บฑฑ
ฑฑบ          ณAtualiza SB2 e gera movimentacao no SD3.					  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TPL - Grade de Calcados                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function Sd1100i()
Local ccMasc    := GetMv("MV_MASCGRD")
Local ccn1      := AT(",",ccMasc)
Local ccTamP    := Val( Left(CCMasc,CCn1-1) )        //.. Tamanho da Referencia
Local ccn2      := AT(",",Substr(ccMasc,ccn1+1) )
Local ccTaml    := Val( Substr(ccMasc,ccn1+1,ccn2-1) ) //.. Tamanho das Linhas
Local ccTamC    := Val( Substr(ccMasc,ccn1+ccn2+1) )   //.. Tamanho das Colunas
Local ccZCol    := Replicate("0",ccTamC)


CHKTEMPLATE("CAL")

If Substr( Sd1->D1_Cod , ccTamp+ccTamL+1, ccTamc ) == ccZCol .and. Empty(Sd1->D1_TCod)
	//.. Este Produto deverแ ter Grade e o D1_Tcod e D1_TQde estao vazio, nao veio do Pedido e nao foi digitado, por seguranca buscaremos do pedido as quantidades devem estar iguais
	Sc7->(DbSetOrder(1))
	If Sc7->(DbSeek(xFilial("SC7")+ Sd1->D1_Pedido + Sd1->D1_ItemPC))
		RecLock("SD1",.f.)
		Sd1->D1_TCod := Sc7->C7_TCod
		Sd1->D1_TQtd := Sc7->C7_TQtd
		MsUnLock()
	EndIf
EndIf

If Sf4->f4_Estoque == "S" .and. Empty(Sd1->D1_Op) .and. !Empty(Sd1->D1_Tcod)
	
	atu_qtdped()
	
	_aAreaSB2 := SB2->(GetArea())
	_aAreaSB1 := SB1->(GetArea())
	
	SB1->(DbSetOrder(1))
	SB1->(DbSeek(xFilial("SB1")+Sd1->D1_Cod))
	
	DbSelectArea("SB2")
	If !DbSeek(xfilial("SB2") + Sd1->d1_Cod + Sb1->B1_LocPad)
		RecLock("SB2",.t.)
		Replace b2_Filial With xFilial("SB2"),;
		b2_Cod    With Sd1->D1_Cod,;
		b2_Local  With Sb1->B1_LocPad
	Else
		RecLock("SB2",.F.)
	End
	
	ccValo1 := Sd1->d1_Custo
	ccValo2 := Sd1->d1_Custo2
	ccValo3 := Sd1->d1_Custo3
	ccValo4 := Sd1->d1_Custo4
	ccValo5 := Sd1->d1_Custo5
	Replace b2_Qatu  With b2_Qatu  - Sd1->d1_Quant ,;
	b2_Vatu1 With b2_Vatu1 - ccValo1       ,;
	b2_Vatu2 With b2_Vatu2 - ccValo2       ,;
	b2_Vatu3 With b2_Vatu3 - ccValo3       ,;
	b2_Vatu4 With b2_Vatu4 - ccValo4       ,;
	b2_Vatu5 With b2_Vatu5 - ccValo5       ,;
	b2_salpedi With b2_salpedi + SD1->D1_QTDPEDI
	MsUnlock()
	
	nSeq := Sd1->D1_NumSeq
	
	DbSelectArea("SD3")
	RecLock("SD3",.t.)
	Replace d3_Filial  With xFilial("SD3")  ,;
	d3_NumSeq  With Nseq            ,;
	d3_LOCAL   With Sb1->B1_LocPad  ,;
	d3_COD     With Sd1->D1_Cod     ,;
	d3_EMISSAO With Sd1->D1_DtDigit ,;
	d3_QUANT   With Sd1->D1_Quant   ,;
	d3_Doc     With "SD1100"        ,;
	d3_Um      With Sb1->B1_Um      ,;
	d3_GRUPO   With SB1->B1_GRUPO   ,;
	d3_CONTA   With SB1->B1_CONTA   ,;
	d3_Tipo    With SB1->B1_Tipo    ,;
	d3_CUSTO1  With ccVALO1         ,;
	d3_CUSTO2  With ccVALO2         ,;
	d3_CUSTO3  With ccVALO3         ,;
	d3_CUSTO4  With ccVALO4         ,;
	d3_CUSTO5  With ccVALO5         ,;
	d3_TM      With "999"           ,;
	d3_OP      With Space(11)       ,;
	d3_CF      With "RE7"           ,;
	d3_chave   With "E0"            ,;
	d3_Rateio  With 100
	MsUnlock()
	
	ccValo1 := Round( ccValo1 / Sd1->d1_Quant,8)
	ccValo2 := Round( ccValo2 / Sd1->d1_Quant,8)
	ccValo3 := Round( ccValo3 / Sd1->d1_Quant,8)
	ccValo4 := Round( ccValo4 / Sd1->d1_Quant,8)
	ccValo5 := Round( ccValo5 / Sd1->d1_Quant,8)
	ccTotal := 0
	ccPerc  := 0
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณvou iniciar a baixa do pedido de compraณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cTQtd   := SD1->D1_TQTDPED
	cTcOD   := SD1->D1_TCOD
	aTQtd   := {}
	aTCod   := {}
	T_GetGrade()
	
	ccTCod  := Trim( Sd1->D1_TCOD )
	ccTQtd  := Trim( Sd1->D1_TQTD )
	nC1     := aT( "/",ccTCod)
	i       := 1
	While nC1 > 0
		
		nC2       := At( "/",ccTQTD)
		ccCodTam  := Left(ccTCod,nC1-1)
		ccQtdTam  := Val(  Left( ccTQTD,nC2-1)  )
		
		If ccQtdTam==0
			i:=i+1
			ccTCod := Substr( ccTCod , nC1 + 1 )
			nC1    := aT( "/",ccTCod)
			loop
		End
		
		ccProduto := Left(Sd1->D1_Cod, ccTamp + ccTamL )  + ccCodTam
		
		DbSelectArea("SB1")
		DbSeek(xfilial("SB1") + ccProduto)
		
		DbSelectArea("SB2")
		If !DbSeek(xfilial("SB2") + Sb1->B1_Cod + Sb1->B1_LocPad)
			RecLock("SB2",.t.)
			Replace b2_Filial With xFilial("SB2") ,;
			b2_Cod    With Sb1->B1_Cod    ,;
			b2_Local  With Sb1->B1_LocPad
		Else
			RecLock("SB2",.F.)
		End
		
		Replace b2_Qatu  With b2_Qatu  + ccQtdTam           ,;
		b2_Vatu1   With b2_Vatu1 + ccValo1 * ccQtdTam ,;
		b2_Vatu2   With b2_Vatu2 + ccValo2 * ccQtdTam ,;
		b2_Vatu3   With b2_Vatu3 + ccValo3 * ccQtdTam ,;
		b2_Vatu4   With b2_Vatu4 + ccValo4 * ccQtdTam ,;
		b2_Vatu5   With b2_Vatu5 + ccValo5 * ccQtdTam ,;
		b2_salpedi With b2_salpedi - aTqtd[i]
		MsUnlock()
		
		
		//Calculo do percentual relativo a tranferencia
		
		ccTotal := ccTotal + ccQtdTam
		If ccTotal == Sd1->d1_Quant
			ccRat := 100 - ccPerc
		Else
			ccRat := Round( ccQtdTam / Sd1->d1_Quant ,4) * 100
		End
		ccPerc := ccPerc + ccRat
		
		RecLock("SD3",.t.)
		Replace D3_Filial  With xFilial("SD3")     ,;
		D3_NumSeq  With Nseq               ,;
		D3_Local   With Sb1->B1_LocPad     ,;
		D3_Cod     With ccProduto          ,;
		D3_Emissao With Sd1->D1_DtDigit    ,;
		D3_Quant   With ccQtdTam           ,;
		D3_Doc     With "SD1100"          ,;
		D3_Um      With Sb1->B1_Um         ,;
		D3_Grupo   With SB1->B1_Grupo      ,;
		D3_Conta   With SB1->B1_Conta      ,;
		D3_Custo1  With ccValo1 * ccQtdTam ,;
		D3_Custo2  With ccValo2 * ccQtdTam ,;
		D3_Custo3  With ccValo3 * ccQtdTam ,;
		D3_Custo4  With ccValo4 * ccQtdTam ,;
		D3_Custo5  With ccValo5 * ccQtdTam ,;
		D3_TM      With "499"              ,;
		D3_OP      With Space(11)          ,;
		D3_CF      With "DE7"              ,;
		D3_chave   With "E9"               ,;
		D3_tipo    With Sb1->B1_Tipo       ,;
		D3_Rateio  With ccRat
		MsUnlock()
		
		ccTCod := Substr( ccTCod , nC1 + 1 )
		ccTQtd := Substr( ccTQtd , nC2 + 1)
		nC1    := aT( "/",ccTCod)
		i      := i + 1
		
	End
	
	RestArea(_aAreaSB2)
	RestArea(_aAreaSB1)
End

Return(.t.)

Static Function atu_qtdped
Local nK

If Empty(SD1->D1_TCOD)  // nao tem grade
	Return
End

If Empty(SD1->D1_PEDIDO)  // NAO tem PC
	Return
End

DbSelectArea("SC7")
DbSetOrder(1)
DbSeek( xFilial("SC7") + SD1->D1_PEDIDO + SD1->D1_ITEMPC)
cTQtd    := SC7->C7_TQTD
cTcOD    := SC7->C7_TCod
aTQtd    := {}
aTCod    := {}
T_GetGrade()
aTQtdOri := aTQtd
cTQtd    := SC7->C7_TQUJE
cTcOD    := SC7->C7_TCod
aTQtd    := {}
aTCod    := {}
T_GetGrade()
For nK :=1 To len(aTQtdOri)
	aTQtdOri[nK]:=aTQtdOri[nK]-aTQtd[nK]
Next
cTQtd   := SD1->D1_TQTD
cTcOD   := SD1->D1_TCOD
aTQtd   := {}
aTCod   := {}
T_GetGrade()
cqtdped :=	""
For nK:=1 To len(aTQtdOri)
	nQuant  := If(aTQtd[nK]<=aTQtdOri[nK],aTQtd[nK],aTQtdOri[nK])
	cqtdped := cqtdped + Str(nQuant,5) + "/"
Next
RecLock("SD1")
SD1->D1_TQTDPED := cqtdped
MsUnlock()

Return(.t.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMATA630   บAutor  ณFernando Roquete    บ Data ณ  06/12/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPonto de entrada na gravacao do roteiro de operacoes.       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function Mata630()

Local ni, J, I
Local _aArea      := GetArea()
Local GrdOp       := GETMV("MV_GRDOP")
Local Masc_Grade  := GetMv("MV_MASCGRD")
Local n1          := AT(",",Masc_Grade)
Local TamP        := Val( Left(Masc_Grade,n1-1) )
Local n2          := AT(",",Substr(Masc_Grade,n1+1) )
Local Taml        := Val( Substr(Masc_Grade,n1+1,n2-1) )
Local TamC        := Val( Substr(Masc_Grade,n1+n2+1) )
Local ZeroLin     := Replicate("0",TamL)
Local ZeroCol     := Replicate("0",TamC)

CHKTEMPLATE("CAL")

If  GrdOP
	If SubStr(SG2->G2_Produto,TamP+1, Taml+ TamC)== ZeroLin+ ZeroCol
		If ALTERA .Or. INCLUI
			_Produto:=SG2->G2_Produto
			
			If Altera
				dbSelectArea("SG2")
				dbSetorder(1)
				dbSeek(xFilial("SG2")+SubStr(_Produto,1,TamP),.T.)
				While ! Eof() .And. SG2->G2_Filial                ==xFilial("SG2") .And.;
					SubStr(SG2->G2_Produto,1,TamP)==SubStr(_Produto,1,TamP)
					
					If  SubStr(SG2->G2_Produto,TamP+1, Taml+ TamC)<> ZeroLin+ ZeroCol
						reclock("SG2",.F.)
						dbdelete()
						Msunlock()
					Endif
					dbSkip()
				End
			Endif
			
			nCpo     := SG2->(FCount())
			aOper    := {}
			
			dbSelectArea("SG2")
			dbSetorder(1)
			dbSeek(xFilial("SG2")+_Produto,.F.)
			While ! Eof() .And. SG2->G2_Filial==xFilial("SG2") .And.;
				SG2->G2_Produto==_Produto
				
				AADD(aOper, Array(nCpo))
				For ni:=1 to SG2->(FCount())
					aOper[Len(aOper),ni]:=FieldGet(ni)
				Next
				dbSelectArea("SG2")
				dbSkip()
			End
			
			dbSelectArea("SB1")
			dbSetorder(1)
			dbSeek(xFilial("SB1")+SubStr(_Produto,1,7),.F.)
			While ! EoF() .And. SB1->B1_Filial           ==xFilial("SB1") .And.;
				SubStr(SB1->B1_Cod,1,7) ==SubStr(_Produto,1,7)
				
				If  SubStr(SB1->B1_Cod,TamP+1,Taml+TamC) <>ZeroLin+ZeroCol
					For I:=1 to Len(aOper)
						Reclock("SG2",.T.)
						For J:=1 to nCpo
							Do Case
								Case FieldName(J)=="G2_FILIAL"
									FieldPut(J,xFilial("SG2"))
								Case FieldName(J)=="G2_PRODUTO"
									FieldPut(J,SB1->B1_Cod)
								Otherwise
									FieldPut(J,aOper[I,J])
							EndCase
						Next
						MsUnlock()
					Next
				Endif
				dbSelectArea("SB1")
				dbSkip()
			End
		Endif
	Endif
Endif

RestArea(_aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณ MT060VLD ณ Autor ณ  Pricila Premici      ณ Data ณ 24/06/04 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ PE que replica produtoxfornecedor considerando codigo+cor  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Template Function MT060VLD() 

Local _aArea     := GetArea()
Local cMascGrad  := AllTrim(GetMV("MV_MASCGRD"))
Local n1         := AT(",",cMascGrad)
Local n2         := AT(",",Substr(cMascGrad,n1+1) )
Local cTamPai    := Val( Left(cMascGrad,n1-1) )        //.. Tamanho da Referencia
Local Taml       := Val( Substr(cMascGrad,n1+1,n2-1) ) //.. Tamanho das Linhas
Local TamC       := Val( Substr(cMascGrad,n1+n2+1) )   //.. Tamanho das Colunas
Local Zer        := "0"

CHKTEMPLATE("CAL")

DbSelectArea("SB1")
DbSetOrder(1)
IF DbSeek(xFilial("SB1") + SubStr(M->A5_PRODUTO, 1, cTamPai))
	WHILE !Eof() .AND. SubStr(SB1->B1_COD, 1, cTamPai) == SubStr(M->A5_PRODUTO, 1, cTamPai)
		IF !SA5->(DbSeek(xFilial("SA5") +  M->A5_FORNECE + M->A5_LOJA + SB1->B1_COD));
			.And. SubStr(SB1->B1_COD,cTamPai,TamL+TamC) <> StrZero(Val(Zer),TamL+TamC)
			RecLock("SA5", .T.)
			SA5->A5_FILIAL  := xFilial("SA5")
			SA5->A5_PRODUTO := SB1->B1_COD
			SA5->A5_FORNECE := M->A5_FORNECE
			SA5->A5_LOJA	:= M->A5_LOJA
			SA5->A5_NOMEFOR := M->A5_NOMEFOR
			SA5->A5_NOMPROD := SB1->B1_DESC
			MsUnlock()
		ENDIF
		DbSelectArea("SB1")
		DbSkip()
	END
ENDIF

RestArea(_aArea)

RETURN(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMA630DEL  บAutor  ณFernando Roquete    บ Data ณ  06/05/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ponto de entrada na exclusao do roteiro de operacoes       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function Ma630DEL()

Local GrdOp       := GETMV("MV_GRDOP")
Local Masc_Grade  := GetMv("MV_MASCGRD")
Local n1          := AT(",",Masc_Grade)
Local TamP        := Val( Left(Masc_Grade,n1-1) )
Local n2          := AT(",",Substr(Masc_Grade,n1+1) )
Local Taml        := Val( Substr(Masc_Grade,n1+1,n2-1) )
Local TamC        := Val( Substr(Masc_Grade,n1+n2+1) )
Local ZeroLin     := Replicate("0",TamL)
Local ZeroCol     := Replicate("0",TamC)
Local _aArea      := GetArea()

CHKTEMPLATE("CAL")

If  GrdOP
	If SubStr(SB1->B1_Cod,TamP+1, Taml+ TamC)== ZeroLin+ ZeroCol
		_Produto:=SB1->B1_Cod
		dbSelectArea("SG2")
		dbSetorder(1)
		dbSeek(xFilial("SG2")+SubStr(_Produto,1,TamP),.T.)
		While ! Eof() .And. SG2->G2_Filial                 ==xFilial("SG2") .And.;
			SubStr(SG2->G2_Produto,1,TamP)==SubStr(_Produto,1,TamP)
			
			If  SubStr(SG2->G2_Produto,TamP+1, Taml+ TamC)<> ZeroLin+ ZeroCol
				Reclock("SG2",.F.)
				dbdelete()
				Msunlock()
			Endif
			dbSkip()
		End
	Endif
Endif

RestArea(_aArea)

Return(.T.)


