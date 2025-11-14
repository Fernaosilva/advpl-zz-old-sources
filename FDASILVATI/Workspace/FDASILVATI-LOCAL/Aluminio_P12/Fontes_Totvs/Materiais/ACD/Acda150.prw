#INCLUDE "Acda150.ch" 
#INCLUDE "Protheus.ch"
#INCLUDE "Folder.ch"
#INCLUDE "COLORS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ACDA150  ³ Autor ³ Henrique Gomes Oikawa  					      ³ Data ³ 30/03/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monitor de Embarque Simples              						 			        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Rotina de monitoramento de embarque simples sobre os itens da Nota Fiscal de Saida   ³±±
±±³       	 ³ OBS.: Nao utiliza controle de enderecamento/palletizacao 		                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACDA150
PRIVATE cCadastro := OemtoAnsi( STR0004 ) //"Monitor de Embarque Simples"
PRIVATE cConfEmb  := GetNewPar("MV_CFEMBS","1") 
PRIVATE aRotina   := {}
PRIVATE lSLoteCBL := CBL->(FieldPos("CBL_SLOTE")) > 0

aadd(aRotina,{STR0001,"AxPesqui",0,1})  //"Pesquisar"
aadd(aRotina,{STR0002,"ACDA150Cs",0,2}) //"Consultar"
If cConfEmb == "2"
	aadd(aRotina,{"Conferencia","ACDA150Cs",0,4})
	aadd(aRotina,{"Elim.Residuo","ACDA150Rs",0,2})
Endif
aadd(aRotina,{STR0003,"ACDA150Lg",0,3}) //"Legenda"

aCores := {	{ "ACDA150Anl(1)", "ENABLE"      },;
			{ "ACDA150Anl(2)", "BR_AMARELO"  },;
			{ "ACDA150Anl(3)", "DISABLE"     }}
CBK->(DbSetOrder(1))
mBrowse( 6, 1, 22, 75, "SF2", , , , , , aCores, , , ,{|x|TimerBrw(x)})

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ACDA150Cs ³ Autor ³ Henrique Gomes Oikawa ³ Data ³ 30/03/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consulta dos itens embarcados             			      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ Void ACDA150Cs()                          				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACDA150Cs(cAlias, nReg, nOpcx)
Local oFolder, aTitulos:={}, aPaginas:={}
Local aButtons := {}
Local oPanel1, oPanel2
Local lUsaCB0  := UsaCB0("01")
Local oTimer

Local aListBoxSD2 := {}
Local oListBoxSD2
Local cVarSD2

Local aListBoxDet := {}
Local oListDet
Local cVarDet

Local cStatus  := ACDA150Sts()
Local cTitulo  := STR0005+SF2->F2_DOC+STR0006+SF2->F2_SERIE+" - ("+cStatus+")" //"Embarque - Nota Fiscal: "###" - Serie: "
Local lConfEmb := nOpcx == 3
Local oQtde
Local nQtde    := 1
Local oGetEtiq
Local cEtiq    := Space(48)

Private oDlgEmb

//Adiciona botoes na enchoicebar:
aadd(aButtons,{"PMSCOLOR",{||Legenda()},"Legenda" })
If lConfEmb
	aadd(aButtons,{"RELOAD",{||Reconta()},"Recontagem" })
Endif

If lConfEmb .AND. CBK->CBK_STATUS == "2"  //Conferida
	If !MsgYesNo("Conferência finalizada! Confirma reabertura da conferência?","ATENÇÃO")
		Return
	Endif
	CBV250Del(SF2->(F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA))
	CBV250Grv(SF2->(F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA))
Endif

// Incrementa titulos do Folder:
aadd(aTitulos,OemtoAnsi(STR0007)) //"Itens"
aadd(aPaginas,OemtoAnsi(STR0007)) //"Itens"
If lUsaCB0
	aadd(aTitulos,OemtoAnsi(STR0008)) //"Etiquetas"
	aadd(aPaginas,OemtoAnsi(STR0008)) //"Etiquetas"
Endif

DEFINE MSDIALOG oDlgEmb TITLE OemToAnsi(cTitulo) FROM 0,0 TO 500,800 PIXEL

	oPanel1 :=TPanel():New( 028, 072, ,oDlgEmb, , , , , , 120, 25, .F.,.T. )
	oPanel1 :Align:= CONTROL_ALIGN_TOP
	@ 08,010 SAY "Leia a etiqueta: " SIZE 110,8 OF oPanel1 PIXEL 
	@ 07,055 MSGET oGetEtiq VAR cEtiq VALID CBV250VEt(@cEtiq,.f.,nQtde,oGetEtiq) SIZE 145,07 OF oPanel1 PIXEL
	@ 08,220 SAY "Quantidade: " SIZE 110,8 OF oPanel1 PIXEL
	@ 07,270 MSGET oQtde VAR nQtde VALID (nQtde>0) SIZE 40,07 OF oPanel1 PIXEL
	If !lConfEmb
		oPanel1:Hide()
	Endif

	oPanel2 :=TPanel():New( 028, 072, ,oDlgEmb, , , , , , 120, 15, .F.,.T. )
	oPanel2 :Align:= CONTROL_ALIGN_ALLCLIENT

	// Monta Folder:
	oFolder:=TFolder():New(10,0,aTitulos,aPaginas,oPanel2,,,,.T.,.F.,302,152,)
	oFolder:bSetOption := {|nAtu| AtuDetEti(aListBoxDet,oListDet,aListBoxSD2[oListBoxSD2:nAt,2],oTimer)}
	oFolder:Align:= CONTROL_ALIGN_ALLCLIENT

	If lSLoteCBL
		@ 0,0 LISTBOX oListBoxSD2 VAR cVarSD2 FIELDS HEADER " ",STR0009,STR0010,"Lote","Sub-Lote","Num.Serie",STR0011,STR0012 SIZE 300,138 PIXEL OF oFolder:aDialogs[1] //"Produto"###"Descricao"###"Qtde Nota"###"Qtde Embarcada"
	Else
		@ 0,0 LISTBOX oListBoxSD2 VAR cVarSD2 FIELDS HEADER " ",STR0009,STR0010,"Lote","Num.Serie",STR0011,STR0012 SIZE 300,138 PIXEL OF oFolder:aDialogs[1] //"Produto"###"Descricao"###"Qtde Nota"###"Qtde Embarcada"
	EndIf	
	AtuSD2(aListBoxSD2,oListBoxSD2)

	If lUsaCB0
		If lSLoteCBL
			@  0,0  LISTBOX oListDet VAR cVarDet FIELDS HEADER STR0013,STR0014,"Lote","Sub-Lote","Num.Serie",STR0015,"" SIZE 300,138 PIXEL OF oFolder:aDialogs[2] //"Etiqueta            "###"Produto        "###"Quantidade"
		Else
			@  0,0  LISTBOX oListDet VAR cVarDet FIELDS HEADER STR0013,STR0014,"Lote","Num.Serie",STR0015,"" SIZE 300,138 PIXEL OF oFolder:aDialogs[2] //"Etiqueta            "###"Produto        "###"Quantidade"
		EndIf		
		AtuDetEti(aListBoxDet,oListDet,aListBoxSD2[oListBoxSD2:nAt,2])
	Endif

DEFINE TIMER oTimer INTERVAL 1000 ACTION If(oFolder:nOption == 1,AtuSD2(aListBoxSD2,oListBoxSD2,oTimer),AtuDetEti(aListBoxDet,oListDet,aListBoxSD2[oListBoxSD2:nAt,2],oTimer)) OF oDlgEmb
oTimer:Activate()

ACTIVATE MSDIALOG oDlgEmb CENTERED ON INIT EnchoiceBar(oDlgEmb,{||oDlgEmb:End()},{||oDlgEmb:End()},,aButtons)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACDA150Sts ³ Autor ³ Henrique Gomes Oikawa ³ Data ³ 30/03/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna a descricao do status do embarque                	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Caracter                                                   	 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACDA150Sts(lAtuCaption)
Local cStatus := ""
Default lAtuCaption := .f.
CBK->(DbSetOrder(1))
If CBK->(DbSeek(xFilial('CBK')+SF2->(F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA))) .AND. (CBK->(CBK_CLIENT+CBK_LOJA+DTOS(CBK_EMISSA))<>SF2->(F2_CLIENTE+F2_LOJA+DTOS(F2_EMISSAO)))
	//Se a nota gravada na tabela de Conferencia Embarque 'CBK' diferente da Nota fiscal, exclui CBK/CBL
	CBV250Del(SF2->(F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA))
Endif
If !CBK->(DbSeek(xFilial('CBK')+SF2->(F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA)))
	CBV250Grv(SF2->(F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA))
Endif

If CBK->CBK_STATUS $ " 0"
	cStatus := STR0016   //"Nao iniciado embarque"
ElseIf CBK->CBK_STATUS == "1"
	cStatus := STR0017  //"Embarque em andamento"
ElseIf CBK->CBK_STATUS == "2"
	cStatus := STR0018+DTOC(CBK->CBK_DTEMBQ) //"Embarque Finalizado em "
EndIf

If lAtuCaption
	oDlgEmb:cCaption := STR0005+SF2->F2_DOC+STR0006+SF2->F2_SERIE+" - ("+cStatus+")" //"Embarque - Nota Fiscal: "###" - Serie: "
Endif

Return cStatus


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AtuSD2   ³ Autor ³ Henrique Gomes Oikawa ³ Data ³ 31/03/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao que atualiza informacoes do listbox principal (SD2) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aListBoxSD2 -> array do listbox principal                  ³±±
±±³          ³ oListBoxSD2 -> objeto do listbox principal                 ³±±
±±³          ³ oTimer      -> objeto timer do listbox principal           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NULO                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuSD2(aListBoxSD2,oListBoxSD2,oTimer)
Local oFlagVerde    := LoadBitMap(GetResources(),"BR_VERDE")
Local oFlagVermelho := LoadBitMap(GetResources(),"BR_VERMELHO")
Local nPos
Local nX

If oTimer # NIL
	oTimer:DeActivate()
EndIf

aListBoxSD2 := {}
SD2->(DbSetOrder(3))
SD2->(DbSeek(xFilial('SD2')+SF2->(F2_DOC+F2_SERIE)))
While SD2->(!Eof() .and. D2_FILIAL+D2_DOC+D2_SERIE == xFilial('SF2')+SF2->(F2_DOC+F2_SERIE))
	If lSLoteCBL
		nPos := Ascan(aListBoxSD2,{|x| x[2]+x[04]+x[05]+x[6] == SD2->(D2_COD+D2_LOTECTL+D2_NUMLOTE+D2_NUMSERI)})
		If nPos == 0
			aadd(aListBoxSD2,{"",SD2->D2_COD,Posicione("SB1",1,xFilial("SB1")+SD2->D2_COD,"B1_DESC"),SD2->D2_LOTECTL,SD2->D2_NUMLOTE,SD2->D2_NUMSERI,SD2->D2_QUANT,0})
		Else
			aListBoxSD2[nPos,07] += SD2->D2_QUANT
		EndIf
	Else
		nPos := Ascan(aListBoxSD2,{|x| x[2]+x[04]+x[05] == SD2->(D2_COD+D2_LOTECTL+D2_NUMSERI)})
		If nPos == 0
			aadd(aListBoxSD2,{"",SD2->D2_COD,Posicione("SB1",1,xFilial("SB1")+SD2->D2_COD,"B1_DESC"),SD2->D2_LOTECTL,SD2->D2_NUMSERI,SD2->D2_QUANT,0})
		Else
			aListBoxSD2[nPos,06] += SD2->D2_QUANT
		EndIf
	EndIf	
	SD2->(DbSkip())
EndDo

CBL->(dbSetOrder(2))
CBL->(DbSeek(xFilial('CBL')+SF2->(F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA)))
While CBL->(!Eof() .and. CBL_FILIAL+CBL_DOC+CBL_SERIE+CBL_CLIENT+CBL_LOJA == xFilial('SF2')+SF2->(F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA))
	If lSLoteCBL
		nPos := Ascan(aListBoxSD2,{|x| x[2]+x[4]+x[5]+x[6] == CBL->(CBL_PROD+CBL_LOTECT+CBL_SLOTE+CBL_NUMSER)})
		If nPos > 0
			aListBoxSD2[nPos,08] += CBL->CBL_QTDEMB
		Endif
	Else
		nPos := Ascan(aListBoxSD2,{|x| x[2]+x[4]+x[5] == CBL->(CBL_PROD+CBL_LOTECT+CBL_NUMSER)})
		If nPos > 0
			aListBoxSD2[nPos,07] += CBL->CBL_QTDEMB
		Endif
	EndIf
	CBL->(DbSkip())
EndDo

If Empty( aListBoxSD2 )
	If lSLoteCBL
		AAdd( aListBoxSD2, { oFlagVermelho, CriaVar("CBL_PROD"),CriaVar("B1_DESC"),CriaVar("CBL_LOTECT"),CriaVar("CBL_SLOTE"),CriaVar("CBL_NUMSER"),CriaVar("CBL_QTDEMB"),CriaVar("CBL_QTDEMB") } )
	Else
		AAdd( aListBoxSD2, { oFlagVermelho, CriaVar("CBL_PROD"),CriaVar("B1_DESC"),CriaVar("CBL_LOTECT"),CriaVar("CBL_NUMSER"),CriaVar("CBL_QTDEMB"),CriaVar("CBL_QTDEMB") } )
	EndIf	
EndIf

If lSLoteCBL
	aSort( aListBoxSD2, , , { |x,y| x[2]+x[4]+x[5]+x[6] < y[2]+y[4]+y[5]+y[6] } )
Else
	aSort( aListBoxSD2, , , { |x,y| x[2]+x[4]+x[5] < y[2]+y[4]+y[5] } )
EndIf	
For nX:=1 to Len(aListBoxSD2)
	If lSLoteCBL
		If aListBoxSD2[nX,07] <> aListBoxSD2[nX,08]
			aListBoxSD2[nX,01] := oFlagVerde
		Else
			aListBoxSD2[nX,01] := oFlagVermelho
		Endif
	Else
		If aListBoxSD2[nX,06] <> aListBoxSD2[nX,07]
			aListBoxSD2[nX,01] := oFlagVerde
		Else
			aListBoxSD2[nX,01] := oFlagVermelho
		Endif
	EndIf	
Next

oListBoxSD2:SetArray(aListBoxSD2)
If lSLoteCBL
	oListBoxSD2:bLine := { || { aListBoxSD2[oListBoxSD2:nAT,1], aListBoxSD2[oListBoxSD2:nAT,2], aListBoxSD2[oListBoxSD2:nAT,3], aListBoxSD2[oListBoxSD2:nAT,4], aListBoxSD2[oListBoxSD2:nAT,5],aListBoxSD2[oListBoxSD2:nAT,6], Transform(aListBoxSD2[oListBoxSD2:nAT,7],"@E 999,999,999.99"), Transform(aListBoxSD2[oListBoxSD2:nAT,8],"@E 999,999,999.99") } }
Else
	oListBoxSD2:bLine := { || { aListBoxSD2[oListBoxSD2:nAT,1], aListBoxSD2[oListBoxSD2:nAT,2], aListBoxSD2[oListBoxSD2:nAT,3], aListBoxSD2[oListBoxSD2:nAT,4], aListBoxSD2[oListBoxSD2:nAT,5], Transform(aListBoxSD2[oListBoxSD2:nAT,6],"@E 999,999,999.99"), Transform(aListBoxSD2[oListBoxSD2:nAT,7],"@E 999,999,999.99") } }	
EndIf
oListBoxSD2:Align:= CONTROL_ALIGN_ALLCLIENT
oListBoxSD2:Refresh()

If oTimer # NIL
	oTimer:Activate()
EndIf         

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AtuDetEti³ Autor ³ Henrique Gomes Oikawa ³ Data ³ 31/03/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza informacoes do listbox das etiquetas lidas (CBL)  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aListBoxDet -> array do listbox das etiquetas              ³±±
±±³          ³ oListDet -> objeto do listbox das etiquetas                ³±±
±±³          ³ cProduto -> codigo do produto selecionado                  ³±±
±±³          ³ oTimer   -> objeto timer do listbox das etiquetas       	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NULO                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuDetEti(aListBoxDet,oListDet,cProduto,oTimer)

If oTimer # NIL
	oTimer:DeActivate()
EndIf

aListBoxDet := {}
CBL->(dbSetOrder(2))
CBL->(DbSeek(xFilial('CBL')+CBK->(CBK_DOC+CBK_SERIE+CBK_CLIENT+CBK_LOJA)))
While CBL->(!Eof() .and. CBL_FILIAL+CBL_DOC+CBL_SERIE+CBL_CLIENT+CBL_LOJA == xFilial('CBK')+CBK->(CBK_DOC+CBK_SERIE+CBK_CLIENT+CBK_LOJA))
	If CBL->CBL_PROD == cProduto
		If lSLoteCBL
			aadd(aListBoxDet,{CBL->CBL_CODETI,CBL->CBL_PROD,CBL->CBL_LOTECT,CBL->CBL_SLOTE,CBL->CBL_NUMSER,CBL->CBL_QTDEMB,""})
		Else
			aadd(aListBoxDet,{CBL->CBL_CODETI,CBL->CBL_PROD,CBL->CBL_LOTECT,CBL->CBL_NUMSER,CBL->CBL_QTDEMB,""})
		EndIf	
	Endif
	CBL->(DbSkip())
EndDo

If Empty( aListBoxDet )
	If lSLoteCBL
		aadd(aListBoxDet,{CriaVar("CBL_CODETI"),CriaVar("CBL_PROD"),CriaVar("CBL_LOTECT"),CriaVar("CBL_SLOTE"),CriaVar("CBL_NUMSER"),0,""})
	Else
		aadd(aListBoxDet,{CriaVar("CBL_CODETI"),CriaVar("CBL_PROD"),CriaVar("CBL_LOTECT"),CriaVar("CBL_NUMSER"),0,""})
	EndIf	
EndIf

aSort( aListBoxDet, , , { |x,y| y[1] > x[1] } )

oListDet:SetArray( aListBoxDet )
If lSLoteCBL
	oListDet:bLine := { || { aListBoxDet[oListDet:nAT,1], aListBoxDet[oListDet:nAT,2], aListBoxDet[oListDet:nAT,3], aListBoxDet[oListDet:nAT,4],aListBoxDet[oListDet:nAT,5], Transform(aListBoxDet[oListDet:nAT,6],"@E 999,999,999.99"), aListBoxDet[oListDet:nAT,7] } }
Else
	oListDet:bLine := { || { aListBoxDet[oListDet:nAT,1], aListBoxDet[oListDet:nAT,2], aListBoxDet[oListDet:nAT,3], aListBoxDet[oListDet:nAT,4], Transform(aListBoxDet[oListDet:nAT,5],"@E 999,999,999.99"), aListBoxDet[oListDet:nAT,6] } }
EndIf	
oListDet:Align:= CONTROL_ALIGN_ALLCLIENT
oListDet:Refresh()

If oTimer # NIL
	oTimer:Activate()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACDA150Anl³ Autor ³ Henrique Gomes Oikawa ³ Data ³ 30/03/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Analisa a cor a ser retornada para o browse                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 1 - Nao iniciado embarque                                  ³±±
±±³			 | 2 - Embarque em andamento                                  ³±±
±±³			 | 3 - Embarque Finalizado                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Logico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACDA150Anl(nTipo)
Local lRet := .f. 
CBK->(DbSeek(xFilial('CBK')+SF2->(F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA)))
If nTipo == 1 .and. (CBK->CBK_STATUS == "0" .or. CBK->(Eof())) 	// ENABLE = "- Nao iniciado embarque"
	lRet := .t.
ElseIf nTipo == 2	 .and. CBK->CBK_STATUS == "1"	// BR_AMARELO = "- Embarque em andamento"
	lRet := .t.
ElseIf nTipo == 3 .and. CBK->CBK_STATUS == "2"	// DISABLE = "- Embarque Finalizado"
	lRet := .t.
Endif
Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Legenda  ³ Autor ³ Henrique Gomes Oikawa ³ Data ³ 30/03/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Legenda listbox itens                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Legenda()
Local cTitulo := "Legenda conferência"
Local aCores  := {{"BR_VERDE" ,"Pendência conferência"  },;
					{"BR_VERMELHO"	,"Itens conferidos"   }}

BrwLegenda(cTitulo,"Conferência Embarque",aCores)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Reconta  ³ Autor ³ Henrique Gomes Oikawa ³ Data ³ 30/03/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Recontagem dos itens                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Reconta()
If !MsgYesNo("Confirma recontagem da conferência?","ATENÇÃO")
	Return
Endif
CBV250Del(SF2->(F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA))
CBV250Grv(SF2->(F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA))
ACDA150Sts(.t.)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ACDA150Rs ³ Autor ³ Henrique Gomes Oikawa ³ Data ³ 30/03/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Elimina residuos de conferencia de embarque			      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ Void ACDA150Rs()                          				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACDA150Rs(cAlias, nReg, nOpcx)
Local aParBox := {}
Local aRetPar := {}
Local cNFSIni := Space(TamSX3("F2_DOC")[01])
Local cSerIni := Space(TamSX3("F2_SERIE")[01])
Local cNFSFim := Space(TamSX3("F2_DOC")[01])
Local cSerFim := Space(TamSX3("F2_SERIE")[01])

aadd(aParBox,{1,"Nota inicial",cNFSIni, "@!", "", "", "", 0, .T.})
aadd(aParBox,{1,"Serie inicial",cSerIni, "@!", "", "", "", 0, .T.})
aadd(aParBox,{1,"Nota final",cNFSFim, "@!", "", "", "", 0, .T.})
aadd(aParBox,{1,"Serie final",cSerFim, "@!", "", "", "", 0, .T.})
If !ParamBox(aParBox, "Eliminação Resíduos", @aRetPar)
	Return
EndIf	  
cNFSIni := aRetPar[01]
cSerIni := aRetPar[02]
cNFSFim := aRetPar[03]
cSerFim := aRetPar[04]

If !MsgYesNo("Confirma eliminação de resíduos?","ATENÇÃO")
	Return
Endif

CBK->(DbSetOrder(1))
SF2->(DbSeek(xFilial("SF2")+cNFSIni+cSerIni,.t.))
While SF2->(!Eof() .AND. F2_FILIAL+F2_DOC+F2_SERIE <= xFilial("SF2")+cNFSFim+cSerFim)
	If !CBK->(DbSeek(xFilial('CBK')+SF2->(F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA)))
		CBV250Grv(SF2->(F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA))
	Endif
	RecLock("CBK",.F.)
	CBK->CBK_DTEMBQ := dDataBase
	CBK->CBK_STATUS := "2" //Embarque finalizado
	CBK->(MsUnlock())
	SF2->(DbSkip())
Enddo

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACDA150Lg ³ Autor ³ Henrique Gomes Oikawa ³ Data ³ 30/03/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Legenda para as cores da mbrowse                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACDA150Lg()
Local aCorDesc
aCorDesc := {	{ "ENABLE",			STR0019 	},; //"- Nao iniciado embarque"
					{ "BR_AMARELO",	STR0020 	},; //"- Embarque em andamento"
					{ "DISABLE",		STR0021  	}} //"- Embarque Finalizado"
BrwLegenda( STR0022, STR0023, aCorDesc ) //"Legenda - Embarque" //"Status"

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TimerBrw  ³ Autor ³ Henrique Gomes Oikawa ³ Data ³ 30/03/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao que cria timer no mbrowse                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cMBrowse -> form em que sera criado o timer                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TimerBrw(oMBrowse)
Local oTimer
DEFINE TIMER oTimer INTERVAL 1000 ACTION TmBrowse(GetObjBrow(),oTimer) OF oMBrowse
oTimer:Activate()
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TmBrowse ³ Autor ³ Henrique Gomes Oikawa ³ Data ³ 30/03/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao de timer do mbrowse                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cMBrowse -> objeto mbrowse a dar refresh                   ³±±
±±³          ³ oTimer   -> objeto timer                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TmBrowse(oObjBrow,oTimer)
oTimer:Deactivate()
oObjBrow:Refresh()
oTimer:Activate()
Return .T.
