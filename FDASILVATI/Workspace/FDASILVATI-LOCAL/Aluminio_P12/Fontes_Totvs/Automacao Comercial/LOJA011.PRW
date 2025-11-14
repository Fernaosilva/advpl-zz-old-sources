#INCLUDE "LOJA011.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TCBROWSE.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³LJFimVend ³ Autor ³ Cesar Eduardo Valadao ³ Data ³13/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Finaliza a Venda                                           ³±±
±±³          ³ Interface desenvolvida inicialmente para atender a         ³±±
±±³          ³ legislacao do SEFAZ-AM.                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJFimVend
Local oDlg, oGrpTotVen, oFntTot
Local oOk, oSair
Local i, x, y
Local aCondicoes := LJxDCbPag()
Local aFormas

Private oListForma
Private aFormCtrl   := {}						// Controle das Formas de Pagamento Solicitadas
Private aPgtos      := {}
Private aDadosCH
Private nVlrBruto   := SL1->L1_VLRTOT
Private nVlrTotal   := SL1->L1_VLRTOT-SL1->L1_DESCONT
Private nTroco      := 0
Private nAcresTot   := 0
Private nVlrDescTot := SL1->L1_DESCONT
Private nTmpJuros   := 0 //Temporario???
Private nTmpDesc    := 0 //Temporario???
Private cCondPg     := ""
Private cItemCond   := "CN"
Private nMoedaCor   := 1
Private nDecimais   := MsDecimais(nMoedaCor)
Private aFormPag
Private cSimbCheq   := AllTrim(MVCHEQUE)
Private cDoc        := Space(TamSX3("L1_DOC")[1])
Private cPDV        := "    "
Private lIgnoreVal  := .F.						// Ignorar a validacao da MSDIALOG

Private cCliente := SL1->L1_CLIENTE
Private cLojaCli := SL1->L1_LOJA

// Verifica se o usuario pode Finalizar Venda
If !LJ11Acesso()
	Return(NIL)
EndIf

// Verifica se escolheu um orcamento ja finalizado, se selecionou Finaliza Venda
If ! Empty( SL1->L1_DOC )
	Help(" ",1,"VENDIDO")
	Return(NIL)
EndIf

// Verifica a validade do orcamento
If dDataBase > SL1->L1_DTLIM
	Help(" ",1,"DTVALIDADE")
	Return(NIL)
EndIf

// Pega o Numero do PDV
IFPegPDV(nHdlECF, @cPDV)

// Adiciona uma condicao de pagamento em branco
ASize(aCondicoes, Len(aCondicoes)+1)
AIns(aCondicoes, 1)
aCondicoes[1] := ""

// 1 - Data
// 2 - Valor
// 3 - Forma
// 4 - Adm
//AAdd(aPgtos, {CToD(""), 0, "", "", "", "", "", "", "", .F., 1})

// Formas de Pagamento Disponiveis (R$, CH e SAE's cadastrados)
MonFormPag(@aFormPag)
aFormas := Array(Len(aFormPag))

// Montagem dos botoes que serao exibidos
//aFormas := LJBtnForm()

DEFINE MSDIALOG oDlg FROM 0,0 TO 300,550 TITLE STR0001 PIXEL OF GetWndDefault() //"Finalização da Venda"

	DEFINE FONT oFntTot  NAME "TIMES NEW ROMAN" SIZE 12.5,20 BOLD
	DEFINE FONT oFont NAME "MS Sans Serif" SIZE 0, -9 BOLD

	DEFINE SBUTTON oOk   FROM 135,215 TYPE 1 ENABLE OF oDlg ACTION ( If(LJ11Grava(), oDlg:End(),) ) WHEN (FRT010VlPar(nVlrTotal))
	DEFINE SBUTTON oSair FROM 135,245 TYPE 2 ENABLE OF oDlg ACTION ( If(LJ11Exit(), oDlg:End(),) )

	@ 4,102 BROWSE oListForma SIZE 171,60 PIXEL //ON DBLCLICK If(lAltParc,(FRT010Par(@aFormas,nVlrTotal),oListForma:Refresh()),)
	oListForma:SetArray(aPgtos)
	ADD COLUMN TO oListForma HEADER STR0002					OEM DATA {|| aPgtos[oListForma:nAt,1]} ALIGN LEFT  SIZE 35 PIXELS //"Data"
	ADD COLUMN TO oListForma HEADER STR0003					OEM DATA {|| Transform(aPgtos[oListForma:nAt,2],PesqPict("SL1","L1_VLRTOT",15))} ALIGN RIGHT SIZE 60 PIXELS //"Valor"
	ADD COLUMN TO oListForma HEADER STR0004	OEM DATA {|| aPgtos[oListForma:nAt,3]+Substr(aPgtos[oListForma:nAt,4],4)} ALIGN LEFT  SIZE 60 PIXELS //"Forma de Pagamento"

	@ 2,2 GROUP oGrpFormas TO 148,100 LABEL STR0004 PIXEL //"Formas de Pagamento"
	// Montagem dos botoes de Forma de Pagamento
	x := 10
	For i := 1 To Min(Len(aFormPag),14)
		y := If(i%2==0, 52, 5)
		@ x,y BUTTON aFormas[i] PROMPT Capital(aFormPag[i][1]) PIXEL SIZE 45,15 MESSAGE Capital(aFormPag[i][1]) OF oDlg
		aFormas[i]:bAction := &("{|| LJ11FormPG('"+aFormPag[i][1]+"','"+aFormPag[i][2]+"')}")
		x += If(i%2==0, 15, 0)
	Next

// Padrao com as formas do SX5
//	// Montagem dos botoes de Forma de Pagamento
//	x := 10
//	For i := 1 To Min(Len(aFormas),14)
//		y := If(i%2==0, 52, 5)
//		@ x,y BUTTON aFormas[i][1] PROMPT aFormas[i][3] PIXEL SIZE 45,15 MESSAGE aFormas[i][3] OF oDlg
//		aFormas[i][1]:bAction := &("{|| LJ11FormPG('"+aFormas[i][2]+"')}")
//		x += If(i%2==0, 15, 0)
//	Next
    
	// Condicao de Pagamento
//	@ 121,6 TO 122,96 PIXEL OF oDlg
//	@ 125,6  SAY "Condição de Pagamento" PIXEL OF oDlg
//	@ 134,6 MSCOMBOBOX oCondPg VAR cCondPg ITEMS aCondicoes SIZE 91,15 PIXEL OF oDlg
//	oCondPg:bChange := {||  cItemCond := Left(cCondPg,4),;
//							aPgtos := LJ11CondPG(cItemCond),;
//							oListForma:SetArray(aPgtos),;
//							oListForma:Refresh()}

	// Total da Venda
	@ 067,102 GROUP oGrpTotVen TO 132,274 LABEL STR0005 PIXEL 	//"Total da Venda"
	@ 075,115 SAY STR0005 PIXEL OF oDlg 						//"Total da Venda"
	@ 085,110 SAY "+" PIXEL OF oDlg
	@ 085,115 SAY STR0006 PIXEL OF oDlg 						//"Acrescimos"
	@ 095,110 SAY "-" PIXEL OF oDlg
	@ 095,115 SAY STR0007 PIXEL OF oDlg 						//"Descontos"
	@ 101,110 TO 104,261 PIXEL OF oDlg
	@ 105,110 SAY "=" PIXEL OF oDlg
	@ 105,115 SAY STR0008 PIXEL OF oDlg 						//"Total"
	@ 117,115 SAY STR0009 PIXEL OF oDlg 						//"Troco ao Consumidor"

	@ 075,200 SAY oBruto PROMPT Transform(nVlrBruto,PesqPict("SL1","L1_VLRTOT",15)) SIZE 60,10 OF oDlg PIXEL RIGHT COLOR CLR_BLUE FONT oFont
	@ 085,200 SAY oAcres PROMPT Transform(nAcresTot,PesqPict("SL1","L1_VLRTOT",15)) SIZE 60,10 OF oDlg PIXEL RIGHT COLOR CLR_BLUE FONT oFont
	@ 095,200 SAY oDesc  PROMPT Transform(nVlrDescTot,PesqPict("SL1","L1_VLRTOT",15)) SIZE 60,10 OF oDlg PIXEL RIGHT COLOR CLR_BLUE FONT oFont
	@ 105,200 SAY oTotal PROMPT Transform(nVlrTotal,PesqPict("SL1","L1_VLRTOT",15)) SIZE 60,10 OF oDlg PIXEL RIGHT COLOR CLR_BLUE FONT oFont
	@ 117,200 SAY oTroco PROMPT Transform(nTroco,PesqPict("SL1","L1_VLRTOT",15)) SIZE 60,10 OF oDlg PIXEL RIGHT COLOR CLR_HRED FONT oFont

ACTIVATE MSDIALOG oDlg CENTERED VALID LJ11Exit() ON INIT LJMsgRun(STR0010,, {|| LJ11Start(oDlg)}) //"Aguarde a impressão do orçamento..."
								
Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³LJ11Start ³ Autor ³ Cesar Eduardo Valadao ³ Data ³26/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Abre o cupom no ECF e imprime os itens                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LJ11Start(oDlg)
Local nOpc, cOrc
Local nRet, cRet:=""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Alteracoes especificas para o estado do Amazonas, por imposicao do SEFAZ-AM. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If LjAnalisaLeg(11)[1]
	cOrc := Transf(SL1->L1_NSO, PesqPict("SL1","L1_NSO",8))
Else
	cOrc := SL1->L1_NUM
EndIf
nOpc := Aviso(STR0011, STR0012+cOrc+"?", {STR0013, STR0014}) //"Impressão do Cupom Fiscal"###"Confirma a impressão do Orçamento "###"Imprimir"###"Cancelar"
If nOpc == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se exitir cupom aberto, faz o cancelamento e abre um novo.         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nRet := IFStatus(nHdlECF, "5", @cRet)
	If nRet == 7
		If Aviso(STR0011 , STR0015, {STR0016, STR0017}) == 1 //"Impressão do Cupom Fiscal"-"Existe um Cupom em aberto no ECF e o mesmo será cancelado"###"Prosseguir"###"Abandonar"
			If IFCancCup(nHdlECF) != 0
				MsgStop(STR0018,STR0019) //"Não foi possível cancelar o Cupom em aberto no ECF. A finalização da venda será abortada."###"Atenção"
				lIgnoreVal := .T.		// Ignorar a validacao da MSDIALOG
				oDlg:End()
				Return(NIL)
			EndIf
		Else
			lIgnoreVal := .T.		// Ignorar a validacao da MSDIALOG
			oDlg:End()
			Return(NIL)
		EndIf
	EndIf
	nRet := IFAbreCup(nHdlECF)
	If nRet != 0
		MsgStop(STR0020, STR0019) //"Não foi possível realizar a abertura do cupom fiscal. A finalização da venda será abortada." "Atenção"
		lIgnoreVal := .T.		// Ignorar a validacao da MSDIALOG
		oDlg:End()
		Return(NIL)
	EndIf
	// Pega o numero do cupom
	nRet := IFPegCupom(nHdlECF, @cDoc)
	If nRet != 0
		MsgStop(STR0021) //"erro ao pegar o numero do cupom..."
	EndIf

	SB1->(dbSetOrder(1))
	SA1->(dbSetOrder(1))
	SA1->(dbSeek(xFilial("SA1")+SL1->L1_CLIENTE+SL1->L1_LOJA))
	// Prepara o calculo da Aliquota a ser utilizada
	MaFisIni(SA1->A1_COD, SA1->A1_LOJA, "C", "S", SA1->A1_TIPO,,, .F., "SBI")

	dbSelectArea("SL2")
	dbSetOrder(1)
	dbSeek(xFilial()+SL1->L1_NUM)
	While L2_FILIAL+L2_NUM == xFilial()+SL1->L1_NUM
        SB1->(dbSeek(xFilial("SB1")+SL2->L2_PRODUTO))
		// Calcula a Aliquota a ser utilizada
		MaFisAdd(L2_PRODUTO, L2_TES, L2_QUANT, L2_VRUNIT, L2_VALDESC, "", "",, 0, 0, 0, 0, L2_VLRITEM, 0)
		SF4->(dbSeek(xFilial("SF4")+MaFisRet(1,"IT_TES")))
		If SF4->F4_ISS == "S"
			cAliquota := "S" + Str(MaFisRet(1,"IT_ALIQISS"),5,2)
		Else
			If SBI->BI_PICMRET > 0 .And. SA1->A1_TIPO $ GetMV("MV_TPSOLCF")
				cAliquota := "F"
			ElseIf SF4->F4_BASEICM > 0 .And. SF4->F4_BASEICM < 100
				cAliquota := "T" + Str(SBI->BI_ALIQRED,5,2)
			ElseIf SF4->F4_LFICM == "I"
				cAliquota := "I"					// Isento
			ElseIf SF4->F4_LFICM == "N"
				cAliquota := "N"					// N„o sujeito a ICMS
			Else
				cAliquota := "T" + Str(MaFisRet(1,"IT_ALIQICM"),5,2)
			EndIf
		EndIf
		// Realiza a impressao do item
		nRet := IFRegItem(nHdlECF, If(LjAnalisaLeg(9)[1], Right(Repl("0",13)+AllTrim(L2_PRODUTO),13), L2_PRODUTO),;
					SB1->B1_DESC,;
					AllTrim(Str(L2_QUANT, 7, TamSX3("L2_QUANT")[2])),;
					AllTrim(Str(L2_PRCTAB, 14, 2)),;
					AllTrim(Str(L2_VALDESC, 14 ,2)),;
					cAliquota,;
					AllTrim(Str(L2_PRCTAB*L2_QUANT, 14 ,2)), SB1->B1_UM)
		dbSkip()
	End
	MaFisEnd()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Alteracoes especificas para o estado do Amazonas, por imposicao do SEFAZ-AM. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If LjAnalisaLeg(4)[1]
		If nVlrDescTot > 0
			nRet := IFDescTot(nHdlECF, AllTrim(Str(nVlrDescTot,14,2)))
			If nRet != 0
				MsgStop(STR0022) //"erro ao registrar o desconto no total..."
			EndIf
		EndIf
	EndIf
Else
	lIgnoreVal := .T.		// Ignorar a validacao da MSDIALOG
	oDlg:End()
EndIf
Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³LJ11Exit  ³ Autor ³ Cesar Eduardo Valadao ³ Data ³26/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Realiza a validacao do cancelamento da venda               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ11Exit
Local nRet
If lIgnoreVal		// Ignorar a validacao da MSDIALOG
	Return(.T.)
EndIf
nRet := IFStatus(nHdlECF, "5", "")
If nRet == 7
	If Aviso(STR0011 , STR0015, {STR0016, STR0014}) == 1 //"Impressão do Cupom Fiscal" "Existe um Cupom em aberto no ECF e o mesmo será cancelado"###"Prosseguir"###"Cancelar"
		LJMsgRun(STR0023,, {|| IFCancCup(nHdlECF)}) //"Aguarde o cancelamento do Cupom Fiscal..."
		Return(.T.)
	Else
		Return(.F.)
	EndIf
Else
	MsgStop(STR0024) //"deveria existir um cupom aberto..."
EndIf
Return(.F.)






/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³LJBtnForm ³ Autor ³ Cesar Eduardo Valadao ³ Data ³13/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna um array com os botoes que deverao ser exibidos    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
/*
Static Function LJBtnForm
Local cMV_SIMB1 := GetMV("MV_SIMB1")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta os botoes com base nas administradoras financeiras     ³
//³ Mantem sempre Dinheiro e cheque como os primeiros e          ³
//³ Condicao Negociada por ultimo                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aFormPgtos	:= {}
dbSelectArea("SX5")
If dbSeek(xFilial("SX5")+"24"+cMV_SIMB1)	// Dinheiro
	AAdd( aFormPgtos, {, AllTrim(SX5->X5_CHAVE), Capital(AllTrim(X5Descri())) })
Endif
If dbSeek(xFilial("SX5")+"24"+MVCHEQUE)	// Cheque
	AAdd( aFormPgtos, {, AllTrim(MVCHEQUE), Capital(AllTrim(X5Descri())) })
Endif

dbSelectArea("SAE")
dbSetOrder(1)	// AE_FILIAL + AE_COD
dbSeek( xFilial("SAE") )
While SAE->AE_FILIAL == xFilial("SAE") .And. !Eof()
	If !(SAE->AE_TIPO $ MVCHEQUE+cMV_SIMB1)
	    If SX5->(dbSeek(xFilial("SX5")+"24"+SAE->AE_TIPO))
	    	If AScan( aFormPgtos, { |x| AllTrim(x[2]) == SAE->AE_TIPO } ) == 0
	    		AAdd( aFormPgtos, {, AllTrim(SAE->AE_TIPO), Capital(AllTrim(X5Descri())) } )
	    	Endif
//	    	aAdd( aAdmFinanc, { SAE->AE_TIPO, SAE->AE_DESC, SAE->AE_COD } )
	    Endif
	Endif
	dbSkip()
End
Return(aFormPgtos)
*/


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³LJ11FormPG³ Autor ³ Cesar Eduardo Valadao ³ Data ³13/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Aplica a Forma de Pagamento selecionada                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
/*
Function _LJ11FormPG(cTipo, cForma, cDesc)
Local oFormPag
Local oFont
Local oData, oNumParc, oTXJuros, oIntervalo, oValor
Local cDescParcelas

Local dData      := dDataBase
Local nNumParc   := 1
Local nTXJuros   := 0
Local nIntervalo := 0
Local nValor     := 0


cForma := "R$"
cDesc  := "Dinheiro"
cDescParcelas := If(cForma="VA","Quantidade de Vales","Numero de Parcelas"+IIf(cPaisLoc!="BRA",If(cForma$"CC|CD","/Cartoes",""),""))

nValMax		:= nVlrTotal
AEval(aFormCtrl, {|x| nValMax -= x[7]})

DEFINE MSDIALOG oFormPag FROM 1,1 TO 260,260 TITLE "Forma de Pagamento" PIXEL OF GetWndDefault()

	DEFINE FONT oFont NAME "MS Sans Serif" SIZE 0, -9 BOLD
	@ 10, 10 SAY cForma + " - " + cDesc SIZE 110,10 FONT oFont COLOR CLR_BLUE,CLR_WHITE OF oFormPag PIXEL

	@ 20, 10 SAY "Data"	SIZE 50,10 OF oFormPag PIXEL
	@ 20, 70 MSGET oData		VAR dData		SIZE 50,10 OF oFormPag PIXEL WHEN  !(IsMoney(cForma) .Or. AllTrim(cForma) == "VA")

	@ 35, 10 SAY cDescParcelas	SIZE 55,15 OF oFormPag PIXEL	
	@ 35, 70 MSGET oNumParc		VAR nNumParc	PICTURE "@E 999" SIZE 50,10 OF oFormPag PIXEL WHEN !(IsMoney(cForma)) VALID nNumParc > 0

	@ 50, 10 SAY "Taxa de Juros"	SIZE 50,10 OF oFormPag PIXEL
	@ 50, 70 MSGET oTXJuros		VAR nTXJuros	PICTURE "@R 99.99%" SIZE 50,10 OF oFormPag PIXEL WHEN (!lUsaTef .and. nNumParc>1 .And. !(IsMoney(cForma) .Or. AllTrim(cForma) == "VA"))

	@ 65, 10 SAY "Intervalo"	SIZE 50,10 OF oFormPag PIXEL
	@ 65, 70 MSGET oIntervalo	VAR nIntervalo	PICTURE "@E 999" SIZE 50,10 OF oFormPag PIXEL WHEN (!lUsaTef .and. nNumParc>1 .And. !(IsMoney(cForma) .Or. AllTrim(cForma) == "VA"))

	@ 80, 10 SAY "Valor"	SIZE 50,10 OF oFormPag PIXEL
	@ 80, 70 MSGET oValor		VAR nValor	   	PICTURE PesqPict("SL1","L1_VLRTOT",15) SIZE 50,10 OF oFormPag PIXEL VALID (nValor >=0 .And. ;
		If(cPaisLoc == "BRA", If(IsMoney(cForma),.T.,nValor <= nValMax), .T.))
	// Se For Brasil e a forma For "R$" permite colocar um valor a maior,
	// e este valor excedente sera considerado como troco, pulando a funcao GetTroco().
	// Qualquer outra forma, segue a regra "nValor <= nValMax"

	If cPaisLoc != "BRA"
		@ 95, 10 SAY "Moeda"	SIZE 50,10 OF oFormPag PIXEL
		@ 95, 70 COMBOBOX oMoeda VAR cMoedaVen ITEMS aMoeda ON CHANGE (nPosMoeda:=oMoeda:nAt) SIZE 50,10 PIXEL OF oFormPag
	EndIf
	
	DEFINE SBUTTON FROM 100+nTamMoed2,63 TYPE 1 ENABLE ACTION (nOpc:=1, oFormPag:End()) OF oFormPag
	DEFINE SBUTTON FROM 100+nTamMoed2,93 TYPE 2 ENABLE ACTION oFormPag:End() OF oFormPag

ACTIVATE MSDIALOG oFormPag CENTER
Return(NIL)
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³LJ11CondPG³ Autor ³ Cesar Eduardo Valadao ³ Data ³13/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Aplica a Condicao de Pagamento selecionada                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ11CondPG
Local i, aParc:={}, aRet:={}

Private aRetNeg    := {}
Private nTxJuros   := 0
Private nValorBase := 10

If Left(cItemCond,2) == "CN"
	FRTCondNeg()
	If Len(aRetNeg)>0
		cItemCond := "CN"
		nTXJuros  := aRetNeg[6][1]
		aParc := LJ7CalcPgt(nVlrTotal, cItemCond, {aRetNeg[1][1], aRetNeg[4][1], aRetNeg[5][1], aRetNeg[6][1], aRetNeg[7][1], aRetNeg[8][1], .F.},, @nTmpJuros, @nTmpDesc)
	EndIf
Else
	aParc := LJ7CalcPgt(nVlrTotal, cItemCond,,, @nTmpJuros, @nTmpDesc)
EndIf
If Len(aParc) > 0
	aRet := {}
	nVlrTotal := 0
	For i := 1 To Len(aParc)
		nVlrTotal += aParc[i][2]
		AAdd( aRet, { aParc[i][1], NoRound(aParc[i][2],nDecimais), AllTrim(aParc[i][3]), "", "", "", "", "", "", .F., nMoedaCor})
	Next
/* Temp
	If SE4->E4_ACRSFIN > 0
		nVlrAcreTot	:= nVlrTotal - nVlrBruto
	EndIf
	If SE4->E4_DESCFIN > 0
		nVlrDescCPg := nVlrBruto - nVlrTotal
	Endif
*/
EndIf
Return(aRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³FRTCondNeg³ Autor ³ Cesar Eduardo Valadao ³ Data ³22/08/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Calculo da Condicao Negociada "CN"                         ³±±
±±³          ³ Esta funcao eh a mesma existente no FRTA010A.              ³±±
±±³          ³ Mantida aqui para nao ter vinculo com o Front Loja.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SIGAFRT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Analista  ³ Data	³ BOPS ³  Motivo da Alteracao 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Danilo Calil³27/03/07³105168³Substituidas as funcoes:                  ³±±
±±³            ³        |      ³ - Lj010First por LjxDFirst				  ³±±
±±³            ³        |      ³ - CalcFator por LjxDCalcFator   		  ³±±
±±³            ³        |      ³ - Lj010CbPag por LjxDCbPag 	   		  ³±±
±±³            ³        |      ³ - Lj220GetCh por LjxDGetCh 	   		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FRTCondNeg
Local i
Local oDlgCN, lOk
Local oUsaAdmFin, lUsaAdmFin
Local oComboAdm, cComboAdm
Local oTipoJur, nTipoJur
Local oVlrBase
Local oDataNeg
Local oEntNeg, nEntNeg
Local oTxJNeg, nTxJNeg
Local oParNeg, nParNeg
Local oIntNeg, nIntNeg 
Local aComboAdm  := Lj010LerCart("FI",.T.)
Local aLbxFator  := {}

nValorBase := nVlrBruto

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Administradora padr„o ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cComboAdm := aComboAdm[1]
Aadd(aLbxFator, { "  /  /  " , "" } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula o Valor da Entrada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nEntrada := 0
For i := 1 To Len(aPgtos)
	If aPgtos[i][1] == dDatabase .And. !(aPgtos[i][3] $ GetMV("MV_ENTEXCE"))
		nEntrada += xMoeda(aPgtos[i][2],aPgtos[i][11],nMoedaCor,dDatabase)
	EndIf
Next

aRetNeg := {{1, "1100"},;
			{.F., "1"},;
			{cComboAdm, "1"},;
			{If(Len(aPgtos)>0,aPgtos[1][1],dDataBase), "1"},;
			{nEntrada, "1"},;
			{nTxJuros, "1"},;
			{Len(aPgtos), "1"},;
			{If(Len(aPgtos)>1,aPgtos[2][1]-aPgtos[1][1],1), "1"}}

If ExistBlock("L10RETNG")
	aRetNeg := ExecBlock("L10RETNG",.F.,.F.,{aRetNeg})
EndIf

nTipoJur   := aRetNeg[1][1]
lUsaAdmFin := aRetNeg[2][1]
cComboAdm  := aRetNeg[3][1]
dDataCN    := aRetNeg[4][1]
nEntNeg    := aRetNeg[5][1]
nTxJNeg    := aRetNeg[6][1]
nParNeg    := aRetNeg[7][1]
nIntNeg    := aRetNeg[8][1]

If (ExistBlock("L10NEGOC"))
	ExecBlock("L10NEGOC",.F.,.F.)
EndIf

DEFINE MSDIALOG oDlgCN FROM 33,33 TO 295,540 TITLE STR0025 PIXEL OF GetWndDefault() //"Condição Negociada"

	@ 01, 03 TO  55,120 LABEL STR0026 OF oDlgCN PIXEL //"Cálculo de Juros"
	@ 60, 03 TO 110,120 LABEL STR0027 OF oDlgCN PIXEL //"Administradora"
	@ 01,124 TO 110,250 LABEL STR0028 OF oDlgCN PIXEL //"Dados do Pagamento"

	// Utilizar Financiadora
	@ 70, 20 CHECKBOX oUsaAdmFin VAR lUsaAdmFin PROMPT STR0029 SIZE 60,07 OF oDlgCN PIXEL; //"Utilizar Financiadora"
		ON CHANGE LjxDCalcFator(oDlgCN,@aLbxFator,oLbxFator,lUsaAdmFin,cComboAdm,cCondicao) When .F.
	// Nome da administradora
	@ 80, 20 MSCOMBOBOX oComboAdm VAR cComboAdm ITEMS aComboAdm SIZE 75,07;
		OF oDlgCN PIXEL When lUsaAdmFin

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Radio para a escolha do tipo de juros ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc == "BRA"
		@ 09, 07 RADIO oTipoJur VAR nTipoJur 3D SIZE 40,10 PROMPT;
			     STR0030, STR0031, STR0032, "SAC" OF oDlgCN PIXEL //"Simples"###"Série Pgtos."###"Price"
		oTipoJur:Enable(1)	// Simples
		oTipoJur:Enable(2)	// Serie Pgtos
		oTipoJur:Enable(3)	// Price
		oTipoJur:Disable(4)	// SAC
	Else
		@ 09, 07 RADIO oTipoJur VAR nTipoJur 3D SIZE 40,10 PROMPT;
			     STR0030, STR0031 OF oDlgCN PIXEL //"Simples" "Série Pgtos."
		oTipoJur:Enable(1)	// Simples
		oTipoJur:Enable(2)	// Serie Pgtos
	EndIf

	@ 07,128 TO  27,246 OF oDlgCN PIXEL
	@ 15,131 SAY STR0033 SIZE 30,07 OF oDlgCN PIXEL //"Valor Base"
	@ 15,176 SAY oVlrBase VAR nValorBase SIZE 68,07 OF oDlgCN PIXEL PICTURE "@E 9,999,999.99" RIGHT COLOR CLR_HBLUE

	//Primeira Parcela
	If aRetNeg[4][2]<>'2'
		@ 35,131 SAY STR0034 SIZE 50,07 OF oDlgCN PIXEL //"Primeira parcela"
		@ 35,176 MSGET oDataNeg VAR dDataCN SIZE 40,07 OF oDlgCN PIXEL ;
			     PICTURE "99/99/99" Valid !Empty(dDataCN) .And. dDataCN >= dDataBase ;
			     WHEN aRetNeg[4][2]<>'0'
			     oDataNeg:cSx1Hlp:="DDATACN"    	
	EndIf

	//Entrada
	If aRetNeg[5][2]<>'2'
		@ 50,131 SAY STR0035 SIZE 30,07 OF oDlgCN PIXEL //"Entrada"
		@ 50,176 MSGET oEntNeg VAR nEntNeg SIZE 60,07 OF oDlgCN PIXEL PICTURE "@E 9,999,999.99" RIGHT;
			VALID ljxDFirst(nValorBase,nEntNeg,nEntNeg-nValorBase,nParNeg,@nParNeg,oParNeg,oEntNeg) ;
			WHEN aRetNeg[5][2]<>'0'
			oEntNeg:cSx1Hlp:="L1_ENTRADA"    	
	EndIf  

	// Taxa Juros
	If aRetNeg[6][2]<>'2'
		@ 65,131 SAY STR0036 SIZE 30,07 OF oDlgCN PIXEL //"Taxa Juros"
		@ 65,176 MSGET oTxJNeg VAR nTxJNeg SIZE 20,07 OF oDlgCN PIXEL PICTURE "@E 999.99" RIGHT ;
			WHEN !lUsaAdmFin .and. aRetNeg[6][2]<>'0'
			oTxJNeg:cSx1Hlp:="L1_JUROS"    	
	EndIf

	// Parcelas
	If aRetNeg[7][2]<>'2'
		@ 80,131 SAY STR0037 SIZE 30,07 OF oDlgCN PIXEL //"Parcelas"
		@ 80,176 MSGET oParNeg VAR nParNeg SIZE 13,07 OF oDlgCN PIXEL PICTURE "@E 99" RIGHT ;
			WHEN (nEntNeg < nValorBase).and.aRetNeg[7][2]<>'0'
		// VALID If(nEntNeg > 0 .And. nEntNeg < nValorBase,nParNeg > 1,.T.) ;
		// Usando o VALID acima neste caso, causa erro de execucao
		oParNeg:bValid := {|| If(nEntNeg > 0 .And. nEntNeg < nValorBase,nParNeg > 1,.T.)}
		oParNeg:cSx1Hlp:="L1_PARCELA"    	
	EndIf   

	// Intervalo
	If aRetNeg[8][2]<>'2'
		@ 95,131 SAY STR0038 SIZE 30,07 OF oDlgCN PIXEL //"Intervalo"
		@ 95,176 MSGET oIntNeg VAR nIntNeg SIZE 13,07 OF oDlgCN PIXEL PICTURE "999" ;
			VALID (nIntNeg > 0) WHEN aRetNeg[8][2]<>'0'
			oIntNeg:cSx1Hlp:="L1_INTERV"    	
	EndIf   

	DEFINE SBUTTON FROM 115,194 TYPE 1 ENABLE OF oDlgCN;
		ACTION (lOk:=.T., oDlgCN:End())

	DEFINE SBUTTON FROM 115,223 TYPE 2 ENABLE OF oDlgCN;
		ACTION (lOk:=.F., oDlgCN:End())

ACTIVATE MSDIALOG oDlgCN CENTERED

If lOk
	aRetNeg[1][1] := nTipoJur
	aRetNeg[2][1] := lUsaAdmFin
	aRetNeg[3][1] := cComboAdm
	aRetNeg[4][1] := dDataCN
	aRetNeg[5][1] := nEntNeg
	aRetNeg[6][1] := nTxJNeg
	aRetNeg[7][1] := nParNeg
	aRetNeg[8][1] := nIntNeg
Else
	aRetNeg := {}
EndIf

Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³LJ11FormPG³ Autor ³ Cesar Eduardo Valadao ³ Data ³13/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Aplica a Forma de Pagamento selecionada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ DATA     ³ BOPS ³Prograd.³ALTERACAO                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 05/04/07 ³122711³Conrado ³Alterada a utilização da chamada            ³±±
±±³          ³      ³        ³SubStr(cUsuario,7,15) por cUserName         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ11FormPG(cDesc, cForma, cGrupo)
Local oFormPag, nOpc:=2, nCtrl, i, nI, nValParc, nDif, nDel
Local cAdm, nValMax
Local oData, oNumParc, oTXJuros, oIntervalo, oValor, oFont
Local dData, nNumParc, nTXJuros, nIntervalo, nValor
Local nPosMoeda:=nMoedaCor
Local nTamMoed1 := 0
Local nTamMoed2 := 0
Local nPosDesc  := 0
Local cDescParcelas := If(cForma="VA",STR0039,STR0040+IIf(cPaisLoc!="BRA",If(cForma$"CC|CD",STR0041,""),"")) //"Quantidade de Vales"###"Numero de Parcelas"###"/Cartoes"
Local aCheques

Default cGrupo := ""

//If ! (cItemCond=="CN" .And. !lCondNegF5 .And. Len(aParcOrc)==0)
//	Return(.T.)
//EndIf

nValMax		:= nVlrTotal
AEval(aFormCtrl, {|x| nValMax -= x[7]})

If (nCtrl:=AScan(aFormCtrl, {|x|  ((IsMoney(cForma) .or. cForma == cSimbCheq) .And. (x[1] == cForma)) .Or.;
   ((x[1] == cForma) .And. (x[2] == cDesc))})) > 0 .And. !LjAnalisaLeg(4)[1]
	dData 		:= aFormCtrl[nCtrl][3]
	nNumParc	:= aFormCtrl[nCtrl][4]
	nTXJuros	:= aFormCtrl[nCtrl][5]
	nIntervalo	:= aFormCtrl[nCtrl][6]
	nValor		:= aFormCtrl[nCtrl][7]
	nValMax		:= nValor + nValMax
//	If cPaisLoc != "BRA"
//		nPosMoeda := aFormCtrl[nCtrl][8]
//		cMoedaVen := aMoeda[nPosMoeda]
//	EndIf
Else
	nCtrl 		:= 0
	dData 		:= dDataBase
	nNumParc	:= 1
	nTXJuros	:= 0
	nIntervalo	:= GetMV("MV_LJINTER",,30)  //Define o intervalo(em dias) default entre as parcelas
	nValor		:= nValMax
//	If cPaisLoc != "BRA"
//		nPosMoeda := Int(nMoedaCor)
//		cMoedaVen := aMoeda[nPosMoeda]
//	EndIf
EndIf
If nValor = 0
	MsgStop(STR0042, STR0019) //"Não é possível incluir mais Formas de Pagamento."###"Atenção"
	Return(.T.)
EndIf

//If Len(aMoeda) > 0
//   nTamMoed1 := 20
//   nTamMoed2 := 10   
//EndIf             
If cPaisLoc $ "POR|EUA" .and. cForma == cSimbCheq
	DEFINE MSDIALOG oFormPag FROM 1,1 TO 160,260 TITLE STR0004 PIXEL OF GetWndDefault() //"Forma de Pagamento"

	DEFINE FONT oFont NAME "MS Sans Serif" SIZE 0, -9 BOLD

	@ 10, 10 SAY cForma + " - " + cDesc SIZE 110,10 FONT oFont COLOR CLR_BLUE,CLR_WHITE OF oFormPag PIXEL

	@ 25, 10 SAY STR0002	SIZE 50,10 OF oFormPag PIXEL //"Data"
	@ 25, 70 MSGET oData		VAR dData		SIZE 50,10 OF oFormPag PIXEL WHEN !(IsMoney(cForma) .Or. AllTrim(cForma) == "VA")
	oData:cSx1Hlp:="L4_DATA"
    
    @ 40, 10 SAY STR0003	SIZE 50,10 OF oFormPag PIXEL //"Valor"
    @ 40, 70 MSGET oValor		VAR nValor	   	PICTURE PesqPict("SL1","L1_VLRTOT",15) SIZE 50,10 OF oFormPag PIXEL VALID (nValor >=0)
    oValor:cSx1Hlp:="L4_VALOR"
    
	DEFINE SBUTTON FROM 60,63 TYPE 1 ENABLE ACTION (nOpc:=1, oFormPag:End()) OF oFormPag
	DEFINE SBUTTON FROM 60,93 TYPE 2 ENABLE ACTION oFormPag:End() OF oFormPag
Else
    DEFINE MSDIALOG oFormPag FROM 1,1 TO 240+nTamMoed1,260 TITLE STR0004 PIXEL OF GetWndDefault() //"Forma de Pagamento"

	DEFINE FONT oFont NAME "MS Sans Serif" SIZE 0, -9 BOLD
	@ 10, 10 SAY cForma + " - " + cDesc SIZE 110,10 FONT oFont COLOR CLR_BLUE,CLR_WHITE OF oFormPag PIXEL

	@ 20, 10 SAY STR0002	SIZE 50,10 OF oFormPag PIXEL //"Data"
	@ 20, 70 MSGET oData		VAR dData		SIZE 50,10 OF oFormPag PIXEL WHEN  !(IsMoney(cForma) .Or. AllTrim(cForma) == "VA")
    oData:cSx1Hlp:="L4_DATA"

	@ 35, 10 SAY cDescParcelas	SIZE 55,15 OF oFormPag PIXEL	
	@ 35, 70 MSGET oNumParc		VAR nNumParc	PICTURE "@E 999" SIZE 50,10 OF oFormPag PIXEL WHEN !(IsMoney(cForma)) VALID nNumParc > 0
    oNumParc:cSx1Hlp:="L1_PARCELA"

	@ 50, 10 SAY STR0043	SIZE 50,10 OF oFormPag PIXEL //"Taxa de Juros"
	@ 50, 70 MSGET oTXJuros		VAR nTXJuros	PICTURE "@R 99.99%" SIZE 50,10 OF oFormPag PIXEL WHEN (!lUsaTef .and. nNumParc>1 .And. !(IsMoney(cForma) .Or. AllTrim(cForma) == "VA"))
    oTXJuros:cSx1Hlp:="L1_JUROS"

	@ 65, 10 SAY STR0038	SIZE 50,10 OF oFormPag PIXEL //"Intervalo"
	@ 65, 70 MSGET oIntervalo	VAR nIntervalo	PICTURE "@E 999" SIZE 50,10 OF oFormPag PIXEL WHEN (!lUsaTef .and. nNumParc>1 .And. !(IsMoney(cForma) .Or. AllTrim(cForma) == "VA"))
	oIntervalo:cSx1Hlp:="L1_INTERV"	

	@ 80, 10 SAY STR0003	SIZE 50,10 OF oFormPag PIXEL //"Valor"
	@ 80, 70 MSGET oValor		VAR nValor	   	PICTURE PesqPict("SL1","L1_VLRTOT",15) SIZE 50,10 OF oFormPag PIXEL VALID (nValor >=0 .And. ;
		If(cPaisLoc == "BRA", If(IsMoney(cForma),.T.,nValor <= nValMax), .T.))
		oValor:cSx1Hlp:="L4_VALOR"
	// Se For Brasil e a forma For "R$" permite colocar um valor a maior,
	// e este valor excedente sera considerado como troco, pulando a funcao GetTroco().
	// Qualquer outra forma, segue a regra "nValor <= nValMax"

//	If cPaisLoc != "BRA"
//		@ 95, 10 SAY "Moeda"	SIZE 50,10 OF oFormPag PIXEL
//		@ 95, 70 COMBOBOX oMoeda VAR cMoedaVen ITEMS aMoeda ON CHANGE (nPosMoeda:=oMoeda:nAt) SIZE 50,10 PIXEL OF oFormPag
//	EndIf
	
	DEFINE SBUTTON FROM 100+nTamMoed2,63 TYPE 1 ENABLE ACTION (nOpc:=1, oFormPag:End()) OF oFormPag
	DEFINE SBUTTON FROM 100+nTamMoed2,93 TYPE 2 ENABLE ACTION oFormPag:End() OF oFormPag
EndIf

ACTIVATE MSDIALOG oFormPag CENTER

If nOpc == 1
	If cPaisLoc == "BRA" .And. IsMoney(cForma) .And. nValor > nValMax
		nTroco := nValor - nValMax
		nValor := nValMax
	EndIf

	If cForma="VA"
		nValor   := Min(nValor * nNumParc, nValMax)
		nNumParc := 1
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Alteracoes especificas para o estado do Amazonas, por imposicao do SEFAZ-AM. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If LjAnalisaLeg(4)[1]
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³O parametro MV_LJPAGTO retorna um valor inteiro. Pode ser      ³
		//³1 que irá indicar que a descrição da forma de pagto será a da  ³
		//³tabela 24 do SX5 ou 2, que será do cadastro de administradoras ³
		//³(SAE).                                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (IsMoney(cForma) .or. cForma == cSimbCheq) .or. GetMV("MV_LJPAGTO")==1
			i := AScan(aFormPag, {|x| x[2]==cForma})
		Else
			i := AScan(aFormPag, {|x| PadR(x[1],30)==PadR(cDesc,30)})
		EndIf
		If cPaisLoc == "BRA" .And. IsMoney(cForma)
			cFormaPagto := aFormPag[i][If(GetMV("MV_LJPAGTO")==1,3,1)] + '|' + AllTrim(Str(nValor+nTroco,14,2))
		Else
			cFormaPagto := aFormPag[i][If(GetMV("MV_LJPAGTO")==1,3,1)] + '|' + AllTrim(Str(nValor,14,2))
		EndIf		
		nRet := IFPagto(nHdlECF, cFormaPagto, ,nValor)
		If nRet != 0
			MsgStop(STR0044+cDesc+STR0045,STR0019) //"Não foi possível registrar a forma de pagamento "###". Operação não efetuada."
			Return(.T.)
		EndIf	
	EndIf

	// Inicializando o aPgtos...
	If Len(aPgtos)=0
		aPgtos := {}
	// ou Deletando as Formas de Pagamento
	Else
		nDel := 0
		For i := 1 To Len(aPgtos)
			If ValType(aPgtos[i]) == "A"
				If (((IsMoney(cForma) .or. cForma == cSimbCheq) .And. (aPgtos[i][3] == cForma)) .Or. ;
					(aPgtos[i][3] == cForma) .And. (AllTrim(Right(aPgtos[i][4],30)) == cDesc)) .And. !LjAnalisaLeg(4)[1]
					ADel(aPgtos, i)
					nDel++
					i--
				EndIf
			EndIf
		Next
		If nDel > 0
			ASize(aPgtos, Len(aPgtos)-nDel)
		EndIf
	EndIf
	If nValor = 0
		If nCtrl > 0
			ADel(aFormCtrl, nCtrl)
			ASize(aFormCtrl, Len(aFormCtrl)-1)
		EndIf
	Else
		If nCtrl > 0
			aFormCtrl[nCtrl][3] := dData
			aFormCtrl[nCtrl][4] := nNumParc
			aFormCtrl[nCtrl][5] := nTXJuros
			aFormCtrl[nCtrl][6] := nIntervalo
			aFormCtrl[nCtrl][7] := nValor
			If cPaisLoc != "BRA"
				aFormCtrl[nCtrl][8] := nPosMoeda
				If IsMoney(cForma)
					aFormCtrl[nCtrl][1] := aSimbs[nPosMoeda]
					nPosDesc := Ascan( aFormPag,{|x| Trim(x[2]) == aSimbs[nPosMoeda]})	
					If nPosDesc > 0
			           aFormCtrl[nCtrl][2] := aFormPag[nPosDesc][1]
			        EndIf   
				EndIf
			EndIf
		Else
			If cPaisLoc == "BRA"
				AAdd(aFormCtrl, {cForma, cDesc, dData, nNumParc, nTXJuros, nIntervalo, nValor})
			Else                                                                    
				If IsMoney(cForma)                                                              
				    nPosDesc := Ascan( aFormPag,{|x| Trim(x[2]) == aSimbs[nPosMoeda]})	
				ElseIf Trim(cForma) == "CH"
					nPosDesc := Ascan( aFormPag,{|x| Trim(x[2]) == cForma })
				Else
					//Qdo a forma de pgto eh diferente de cheque ou dinheiro eh necessario
					//pesquisar tambem o nome da administradora...
					nPosDesc := Ascan( aFormPag,{|x| Trim(x[1])==cDesc .And. Trim(x[2])==cForma })					
				EndIf              
				If nPosDesc > 0
			       cDesc := aFormPag[nPosDesc][1]
			    EndIf   			
				If !(IsMoney(cForma))
					AAdd(aFormCtrl, {cForma, cDesc, dData, nNumParc, nTXJuros, nIntervalo, nValor, nPosMoeda})
    			Else
					AAdd(aFormCtrl, {AllTrim(aSimbs[nPosMoeda]), cDesc, dData, nNumParc, nTXJuros, nIntervalo, nValor, nPosMoeda})
    			EndIf
			EndIf
		EndIf
		If cPaisLoc == "BRA"
			nValParc:= NoRound(nValor/nNumParc, 2)
		Else
			If nNumParc > 1
				nValParc:= Round(nValor/nNumParc,MsDecimais(nPosMoeda))
			Else
				nValParc:= Round(nValor,MsDecimais(nPosMoeda))
			EndIf
		EndIf		
		nDif	:= Round(nValor - (nValParc * nNumParc),nDecimais)
		cAdm	:= ""
		If !(IsMoney(cForma) .or. cForma == cSimbCheq)
			SAE->(dbGoTop())
			While ! SAE->(EOF()) .And. xFilial("SAE") == SAE->AE_FILIAL
				If AllTrim(SAE->AE_DESC) == cDesc
					cAdm := SAE->AE_COD + " - " + SAE->AE_DESC
					Exit
				EndIf
				SAE->(dbSkip())
			End
		EndIf
		For i := 1 To nNumParc
			If cPaisLoc == "BRA"
				AAdd(aPgtos, {dData+If(i=1,0,nIntervalo*(i-1)), nValParc, cForma, cAdm, "", "", "", "", "", .F., nPosMoeda})
			Else
				If !(IsMoney(cForma))
					AAdd(aPgtos, {dData+If(i=1,0,nIntervalo*(i-1)), nValParc, cForma, cAdm, "", "", "", "", "", .F., nPosMoeda})
				Else
					AAdd(aPgtos, {dData+If(i=1,0,nIntervalo*(i-1)), nValParc, AllTrim(aSimbs[nPosMoeda]), cAdm, "", "", "", "", "", .F., nPosMoeda})
				EndIf				
			EndIf				
		Next
		If cPaisLoc == "BRA" .or. (cPaisLoc != "BRA" .and. Len(aPgtos) == 1)
			aPgtos[Len(aPgtos)][2] += nDif
		Else
			aPgtos[Len(aPgtos)][2] := Round(aPgtos[Len(aPgtos)][2]+nDif,nDecimais)
		EndIf		
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ A Forma $ sempre sera a primeira!!!  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (nCtrl:=AScan(aPgtos, {|x| x[3] == AllTrim(GetMv("MV_SIMB"+Str(nMoedaCor,1)))})) > 1
		AAdd(aPgtos, {})
		AIns(aPgtos, 1)
		nCtrl++
		aPgtos[1] := aPgtos[nCtrl]
		ADel(aPgtos, nCtrl)
		ASize(aPgtos, Len(aPgtos)-1)
	EndIf
	oListForma:SetArray(aPgtos)
	oListForma:Refresh()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Alteracoes especificas para o estado do Amazonas, por imposicao do SEFAZ-AM. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If LjAnalisaLeg(4)[1]
		If cForma == cSimbCheq
			aCheques := {}
			aParcelas := AClone(aPgtos)
			For nI := 1 to Len(aParcelas)
				If AllTrim(aParcelas[nI][3]) == cSimbCheq
					AAdd(aCheques,{aParcelas[nI][1], aParcelas[nI][2], aParcelas[nI][3],;
								   aParcelas[nI][4], aParcelas[nI][5], aParcelas[nI][6],;
								   aParcelas[nI][7], aParcelas[nI][8], aParcelas[nI][9]})
				EndIf
			Next
			If GetMV("MV_INFCHEQ")
				aDadosCh := LjxDGetCh(GetWndDefault(), cDoc, aCheques, cCliente, ; 
										cLojaCli	, @aParcelas	)
			EndIf
		EndIf
	EndIf
EndIf
Return(.T.)



Static Function LJ11Acesso
Local lAchouSX5 := .F.
Local lAchouSA6 := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for administrador nao deixa Finalizar a Venda ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If __cUserID == "000000"
	// "O Administrador não pode Finalizar Venda."
	Aviso(STR0019, STR0046, {"Ok"}) //"O Administrador não pode Finalizar Venda."
	Return(.F.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ A ocorrencia 26 (ACS), verifica se o usu rio poder  ou n„o  ³
//³ efetuar um Atendimento.										³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !ChkPsw( 25 )
	Return(.F.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verfica se usuario esta cadastrado como caixa. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "SX5" )
dbSeek( xFilial()+"23" )
While !Eof() .and. xFilial()==X5_FILIAL .and. X5_TABELA = "23"
	If Upper(Trim(X5Descri())) == Upper( Trim( cUserName ) )
		lAchouSx5 := .T.
		Exit
	EndIf
	dbSkip( )
End

If lAchouSx5
	dbSelectArea( "SA6" )
	If !( dbSeek( xFilial()+SubStr(SX5->X5_CHAVE,1,3)))
		lAchouSA6 := .F.
	EndIf
EndIf

If !lAchouSx5
	Help( " ", 1, "NOCAIXASX5" )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se nao esta cadastrado como caixa, sai do programa ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Return(.F.)
End

If !lAchouSA6
	Help( " ", 1, "NOCAIXASA6" )
	Return(.F.)
End
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FRT010VlParºAutor ³Andre Alves Veiga   º Data ³  26/09/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Faz a validacao dos valores (formas de pagamento) antes    º±±
±±º          ³ de fechar a venda.                                         º±±
±±º          ³ Esta funcao eh a mesma existente no FRTA010A.              º±±
±±º          ³ Mantida aqui para nao ter vinculo com o Front Loja.        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FRT010VlPar(nVlrTotal)
Local i, nValAux := 0
Local lRet := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o valor total no aPgtos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For i:=1 to Len(aPgtos)
	If cPaisLoc == "BRA"
		nValAux += aPgtos[i][2]
	Else                 
		nValAux += Round(xMoeda(aPgtos[i][2],Int(aPgtos[i][11]),nMoedaCor,dDatabase,nDecimais+1),nDecimais)
	EndIf
Next
if cPaisLoc == "BRA"
	If nValAux < Round(nVlrTotal,nDecimais)
		lRet := .F.
	Endif
Else 
	If (nValAux < Round(nVlrTotal,nDecimais)) .and.;
	   (Round(nVlrTotal-nValAux,nDecimais) >= (1/(10**nDecimais)))
	
		lRet := .F.	
	EndIf
EndIf
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³LJ11Grava ³ Autor ³ Cesar Eduardo Valadao ³ Data ³26/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Grava a venda e fecha o cupom fiscal                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LJ11Grava
Local i, j, nI, aTotForm

Private nDinheiro	:= 0
Private lDinheiro	:= .F.
Private nCheques	:= 0
Private nCartao		:= 0
Private nFinanciado	:= 0
Private nConvenio	:= 0
Private nVales		:= 0
Private nValorDebi	:= 0
Private nOutros		:= 0
//Private lCheck		:= .T.										// Usada na Lj220GetCH

// Temp - teoricamente este trecho nunca deve aparecer pois o WHEN do oOk impede isso... aguardar!!!
If !FRT010VlPar(nVlrTotal)
	MsgStop(STR0047,STR0019) //"A soma do valor das parcelas está menor que o valor total da venda."
	Return(.F.)
EndIf

aTotForm := Array(Len(aFormPag))
AFill(aTotForm, 0)
For i := 1 To Len(aPgtos)
	cForma := aPgtos[i][3]
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³O parametro MV_LJPAGTO retorna um valor inteiro. Pode ser      ³
	//³1 que irá indicar que a descrição da forma de pagto será a da  ³
	//³tabela 24 do SX5 ou 2, que será do cadastro de administradoras ³
	//³(SAE).                                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (IsMoney(cForma) .or. cForma == cSimbCheq) .or. GetMV("MV_LJPAGTO")==1
		aTotForm[AScan(aFormPag, {|x| x[2]==cForma})] += Round(xMoeda(aPgtos[i][2],aPgtos[i][11],;
		                                                         nMoedaCor,dDataBase,nDecimais+1),nDecimais)
	Else
		aTotForm[AScan(aFormPag, {|x| PadR(x[1],30)==PadR(Substr(aPgtos[i][4],7),30)})] += Round(xMoeda(aPgtos[i][2],aPgtos[i][11],;
		                                                                                             nMoedaCor,dDataBase,nDecimais+1),nDecimais)
	EndIf
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ aParcelas (ARRAY com as formas e parcelas de pagto)³
//³ 01 - Data de Pagamento 							   ³
//³ 02 - Valor 										   ³
//³ 03 - Forma de Pgto (R$,CC)						   ³
//³ 04 - Administradora 							   ³
//³ 05 - Numero do Cartao / Cheque		 			   ³
//³ 06 - Agencia	- Cheque 						   ³
//³ 07 - Conta 	- Cheque 							   ³
//³ 08 - Rg 		- Cheque 						   ³
//³ 09 - Telefone - Cheque 							   ³
//³ 10 - Valor lógico   					  	       ³
//³ 11 - Moeda da parcela (Localizações)   	           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega o Array PRIVATE aParcelas com as parcelas a pagar aForma ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aParcelas  := AClone(aPgtos)
nParcelas  := Len(aPgtos)
aCheques   := {}
aTEFCH     := {}
aTEFCC     := {}
aTEFCD     := {}
lGetCheque := .F.
nEntrada   := 0
lVoltar    := .F.
For j := 1 to Len(aParcelas)
	If aParcelas[j][3] == cSimbCheq
		If !lGetCheque																				// Processa somente uma vez,
			lGetCheque := .T.																		// Pegando todos os Cheques
			For nI := 1 to Len(aParcelas)
				If AllTrim(aParcelas[nI][3]) == cSimbCheq
					AAdd(aCheques,{aParcelas[nI][1], aParcelas[nI][2], aParcelas[nI][3],;
								   aParcelas[nI][4], aParcelas[nI][5], aParcelas[nI][6],;
								   aParcelas[nI][7], aParcelas[nI][8], aParcelas[nI][9]})
				EndIf
			Next
			If GetMV("MV_INFCHEQ")
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Alteracoes especificas para o estado do Amazonas, por imposicao do SEFAZ-AM. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !LjAnalisaLeg(4)[1]
					aDadosCh := LjxDGetCh(GetWndDefault(), cDoc, aCheques, cCliente, ; 
											cLojaCli	, @aParcelas	)
				EndIf
				If !aDadosCh[1][1]  // Caso esta posicao estiver falsa da um loop
					lVoltar := .T.	// Controla a volta para atela anterior
					Exit
				EndIf
				nCh := 1
				For nI := 1 to Len(aParcelas)
					If aParcelas[nI][3] == cSimbCheq
						aParcelas[nI][4] := aDadosCh[nCh][2]	// Repassa o aParcelas
						aParcelas[nI][5] := aDadosCh[nCh][3]	// com os dados do cheque.
						aParcelas[nI][6] := aDadosCh[nCh][4]
						aParcelas[nI][7] := aDadosCh[nCh][5]
						aParcelas[nI][8] := aDadosCh[nCh][6]
						aParcelas[nI][9] := aDadosCh[nCh][7]
						nCh ++
					EndIf
				Next nI
			EndIf
		EndIf
		nCheques += xMoeda(aParcelas[j][2],aParcelas[j][11],nMoedaCor,dDatabase)
		AAdd(aTefCH,aParcelas[j])													// TEF Cheque
	ElseIf aParcelas[j][3] == "CC"
		nCartao += xMoeda(aParcelas[j][2],aParcelas[j][11],nMoedaCor,dDatabase)
		AAdd(aTefCC,aParcelas[j])													// TEF Cartao de Credito
	ElseIf aParcelas[j][3] == "CO"
		nConvenio += xMoeda(aParcelas[j][2],aParcelas[j][11],nMoedaCor,dDatabase)
	ElseIf aParcelas[j][3] == "VA"
		nVales += xMoeda(aParcelas[j][2],aParcelas[j][11],nMoedaCor,dDatabase)
	ElseIf IsMoney(aParcelas[j][3])
		nDinheiro += xMoeda(aParcelas[j][2],aParcelas[j][11],nMoedaCor,dDatabase)
		lDinheiro := .T.
		If (cPaisLoc <> "BRA") .And. (aParcelas[j][11] == nMoedaCor)
			lTrocoPad   := .T.
			nDinMoedaCor += aParcelas[j][2]
		EndIf
	ElseIf aParcelas[j][3] == "FI"
		nFinanciado += xMoeda(aParcelas[j][2],aParcelas[j][11],nMoedaCor,dDatabase)
	ElseIf aParcelas[j][3] == "CD"
		nValorDebi += xMoeda(aParcelas[j][2],aParcelas[j][11],nMoedaCor,dDatabase)
		aAdd(aTefCD,aParcelas[j])													// TEF Cartao de Debito
	Else
		nOutros += xMoeda(aParcelas[j][2],aParcelas[j][11],nMoedaCor,dDatabase)
	EndIf
	If aParcelas[j][1] == dDatabase .And. !(aParcelas[j][3] $ GetMV("MV_ENTEXCE"))
		nEntrada += xMoeda(aParcelas[j][2],aParcelas[j][11],nMoedaCor,dDatabase)
	EndIf
Next j
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se escolheu voltar na getcheques ³
//³ retornar a tela anterior                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lVoltar
	Return(.F.)
EndIf

/* Temp - Liberar este trecho ao homologar o TEF
If lUsaTef .And. ctipTEF $ TEF_SEMCLIENT_DEDICADO+";"+TEF_COMCLIENT_DEDICADO+";"+TEF_DISCADO
   lTefOk := .F.
   lRet   := (nRet = 0)  
   For j := 1 To len(aParcelas)
		If AllTrim(aParcelas[j][3]) $ "CC;CD" .or. (((cTipTef == TEF_DISCADO) .or. GetMV( "MV_TEFVERS" ) == "03.00") .and. AllTrim(aParcelas[j][3]) == cSimbCheq .and. GetMv("MV_TEFGRT") == "S")
			lCartao := .T.
		EndIf
   Next j
   
   If lUsaTef .and. lCartao   
      aParcTef := aClone(aParcelas)      
      lTefOk := LOJA010T( "V" , ,aParcTef)
      If ! Valtype(lTefOK) == "L"
         lTefOK := .F.
      ElseIf ! lTefOK
         LOJA010T("F","N")
      EndIf
      If ! lTefOk
         lRet    := LojaOk("Continua Manualmente?")
         lVoltar := !lRet
      EndIf
   EndIf
EndIf
*/

/* Nao havera a GetTroco na Finaliza Venda
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso tenha escolhido Dinheiro Solicita a digitacao do Troco ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (lDinheiro .Or. nVales > 0) .And. nTroco == 0 .And. Iif(cPaisLoc <> "BRA",lTrocoPad,.T.)
	uRet := GetTroco(GetWndDefault(), lDinheiro)
	If ValType(uRet) == "L"
		If !uRet
			If lDinheiro
				nDinheiro := 0
			Else
				nVales:= 0
			EndIf
	
			cRetorno := ' '
			If IFStatus(nHdlECF, '5', @cRetorno ) == 7	// Verifica se tem cupom aberto.
				lVoltar := .T.
			EndIf
		EndIf
	Else
		nTroco := uRet
	EndIf
EndIf

If lVoltar
	Return(.F.)
EndIf
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso possua Troco, eh adicionado ao valor da respectiva moeda. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (cPaisLoc == "BRA") .or. !(GetMV("MV_LJTRLOC",,.F.))
	For i := 1 To Len(aFormPag)
		If aTotForm[i] > 0
			If aFormPag[i][2] == AllTrim(GetMV("MV_SIMB1"))		// Dinheiro
				aTotForm[i] += nTroco
			ElseIf aFormPag[i][2] == "VA"						// Vales
				If !lDinheiro
					aTotForm[i] += nTroco
				EndIf
			EndIf
		EndIf
	Next
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe um sinal de & (macro substituicao), dessa forma³
//³possibilita ao usuario montar um parametro o qual seja executada  ³
//³uma condicional.                                                  ³
//³Foi necessario fazer dessa forma, pois caso contrario acarretaria ³
//³erro na base de clientes ja implantada.                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMensagem := AllTrim(GetMV("MV_LJFISMS"))
If Empty(cMensagem)
	cMensagem := Rtrim(SLG->LG_MSGCUP)
EndIf   
cMensagem := If( Substr(cMensagem,1,1)=="&", &(Substr(cMensagem,2,Len(cMensagem))), cMensagem )
//aMensagem:=FrtMsgTela(cMensagem)

cFormaPagto := ""
For i := 1 To Len(aFormPag)
	If aTotForm[i] > 0
		cFormaPagto += aFormPag[i][IIF(GetMV("MV_LJPAGTO")==1,3,1)] + '|' + AllTrim(Str(aTotForm[i],14,2)) + '|'
	Endif
Next i

nRet := IFStatus(nHdlECF, "9", "")		// Verifico o Status do ECF
If nRet != 0
	MsgStop(STR0048,STR0019) //"Erro com a Impressora Fiscal. Operação não efetuada."
	Return(.F.)
EndIf

/* Campos a gravar
L1_TIPO
L1_COND
L1_FORMA
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Encerramento do Cupom - Finaliza o SL1 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSL1 := {{"L1_EMISNF",	dDataBase},;
		 {"L1_DOC",		cDoc},;
		 {"L1_NUMCFIS",	cDoc},;
		 {"L1_SERIE",	LJGetStation("SERIE")},;
		 {"L1_PDV",		cPDV},;
		 {"L1_OPERADO",	xNumCaixa()},;
		 {"L1_HORA",	Left(Time(),5)},;
		 {"L1_VLRTOT",	nVlrBruto},;
		 {"L1_VLRLIQ",	nVlrTotal},;
		 {"L1_VALBRUT",	nVlrTotal},;
		 {"L1_VALMERC",	nVlrBruto},;
		 {"L1_DINHEIR",	nDinheiro},;
		 {"L1_CHEQUES",	nCheques},;
		 {"L1_CARTAO",	nCartao},;
		 {"L1_CONVENI",	nConvenio},;
		 {"L1_VALES",	nVales},;
		 {"L1_FINANC",	nFinanciado},;
		 {"L1_VLRDEBI",	nValorDebi},;
		 {"L1_OUTROS",	nOutros},;
		 {"L1_ENTRADA",	nEntrada},;
		 {"L1_JUROS",	nTmpJuros},;
		 {"L1_PARCELA",	nParcelas},;
		 {"L1_TXDESC",	0},;
		 {"L1_CONDPG",	cItemCond},;
		 {"L1_INTERV",	If(cItemCond=="CN",If(Len(aFormCtrl)>1,aFormCtrl[2][6],0),0)},;
         {"L1_FORMPG",  If( lUsaTef .And. lTefOk .and. !empty(aTefDados[1][15]), aTefDados[1][15], If(cItemCond=="CN",If(Len(aFormCtrl)>1,aFormCtrl[2][1],aFormCtrl[1][1]),aPgtos[1][3]))},;
         {"L1_CREDITO", 0},;
         {"L1_CONFVEN",	"SSSSSSSSNSSS"},;
		 {"L1_IMPRIME",	"1S"},;
         {"L1_VENDTEF", If( lUsaTef .And. lTefOk,"S","N")},;
         {"L1_DATATEF", If( lUsaTef .And. lTefOk, aTefDados[1][2],"")},;
         {"L1_HORATEF", If( lUsaTef .And. lTefOk, aTefDados[1][3],"")},;
         {"L1_DOCTEF",  If( lUsaTef .And. lTefOk, aTefDados[1][4],"")},;
         {"L1_AUTORIZ", If( lUsaTef .And. lTefOk, aTefDados[1][5],"")},;
         {"L1_INSTITU", If( lUsaTef .And. lTefOk, aTefDados[1][8],"")},;
         {"L1_DOCCANC", If( lUsaTef .And. lTefOk, aTefDados[1][6],"")},;
         {"L1_DATCANC", If( lUsaTef .And. lTefOk, aTefDados[1][12],"")},;
         {"L1_HORCANC", If( lUsaTef .And. lTefOk, aTefDados[1][7],"")},;
         {"L1_NSUTEF",  If( lUsaTef .And. lTefOk, aTefDados[1][9],"")},;
         {"L1_TIPCART", If( lUsaTef .And. lTefOk, aTefDados[1][10],"")}}
FRTGeraSL("SL1", aSL1, .F.)

aSL2 := {{"L2_VENDIDO", "S"},;
		 {"L2_DOC",		cDoc},;
		 {"L2_SERIE",	LJGetStation("SERIE")},;
		 {"L2_PDV",		cPDV}}
dbSelectArea("SL2")
dbSetOrder(1)
dbSeek(xFilial()+SL1->L1_NUM)
While L2_FILIAL+L2_NUM == xFilial()+SL1->L1_NUM
	FRTGeraSL("SL2", aSL2, .F.)
	dbSkip()
End

For i := 1 To Len(aParcelas)
	aSL4 := {{"L4_FILIAL",	xFilial("SL4")},;
			 {"L4_NUM",		SL1->L1_NUM},;
			 {"L4_DATA",	aParcelas[i][ 1]},;
			 {"L4_VALOR",	aParcelas[i][ 2]},;
			 {"L4_FORMA",	aParcelas[i][ 3]},;
			 {"L4_ADMINIS",	aParcelas[i][ 4]},;
			 {"L4_NUMCART",	aParcelas[i][ 5]},;
			 {"L4_AGENCIA",	aParcelas[i][ 6]},;
			 {"L4_CONTA",	aParcelas[i][ 7]},;
			 {"L4_RG",		aParcelas[i][ 8]},;
			 {"L4_TELEFON",	aParcelas[i][ 9]},;
			 {"L4_TERCEIR",	aParcelas[i][10]},;
			 {"L4_OBS",		""}}
	If cPaisLoc != "BRA"
	   Aadd(aSL4,{"L4_MOEDA",aParcelas[i][11]})
	EndIf
	If ExistBlock("FRTGRSL4")
		aSL4 := ExecBlock("FRTGRSL4",.F.,.F.,{aSL4,i})
	EndIf
	FRTGeraSL("SL4", aSL4, .T.)
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Alteracoes especificas para o estado do Amazonas, por imposicao do SEFAZ-AM. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !LjAnalisaLeg(4)[1]
	If lGaveta
		If (!Empty(LJGetStation("PORTGAV"))) .And. (LJGetStation("PORTIF") <> LJGetStation("PORTGAV"))
			GavetaAci(nHdlGaveta, LJGetStation("PORTGAV"))
		Else
			IFGaveta(nHdlECF)
		EndIf
	EndIf
EndIf

lEncerra := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Alteracoes especificas para o estado do Amazonas, por imposicao do SEFAZ-AM. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If LjAnalisaLeg(4)[1]
	nRet := 0
Else
	nRet := IFPagto(nHdlECF, cFormaPagto, ,nVlrTotal)
EndIf
If nRet == 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe um sinal de & (macro substituicao), dessa forma³
	//³possibilita ao usuario montar um parametro o qual seja executada  ³
	//³uma condicional.                                                  ³
	//³Foi necessario fazer dessa forma, pois caso contrario acarretaria ³
	//³erro na base de clientes ja implantada.                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nRet := IFFechaCup(nHdlECF, cMensagem )
	If nRet == 0
		lEncerra := .T.
	Else
		MsgStop(STR0049,STR0019) //"Não foi possível realizar o fechamento do cupom fiscal. Operação não efetuada."
	EndIf
Else
	MsgStop(STR0050,STR0019) //"Não foi possível registrar as formas de pagamento. Operação não efetuada."
EndIf

/*
lRet := (nRet == 0)
If lUsaTef .And. lTefOk .And. ctipTEF $ TEF_SEMCLIENT_DEDICADO+";"+TEF_COMCLIENT_DEDICADO+";"+TEF_DISCADO
	If lRet
		lTefOk := LOJA010T( "I", "V" )
	Else
		lTefOk := LOJA010T( "F", "N" )
	EndIf
EndIf                  
*/

If lEncerra
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Realiza a Impressao do Cheque. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(LjGetStation("IMPCHQ")) .And. !Empty(LjGetStation("PORTCHQ"))
		FRTImpCH()
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Alteracoes especificas para o estado do Amazonas, por imposicao do SEFAZ-AM. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If LjAnalisaLeg(4)[1]
		If lGaveta
			If (!Empty(LJGetStation("PORTGAV"))) .And. (LJGetStation("PORTIF") <> LJGetStation("PORTGAV"))
				GavetaAci(nHdlGaveta, LJGetStation("PORTGAV"))
			Else
				IFGaveta(nHdlECF)
			EndIf
		EndIf
	EndIf
EndIf

If !LJGrvTudo(.T., .T., 0, {}, 0)
	MsgStop(STR0051) //"Falha na gravação da função LJGrvTudo(), contate a Microsiga"
EndIf

lIgnoreVal := .T.		// Ignorar a validacao da MSDIALOG

Return(.T.)
