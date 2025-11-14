// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 04     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼
#INCLUDE "OFIPM020.ch"
#include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ OFIPM020 ³ Autor ³  Thiago               ³ Data ³ 20/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Baixa Titulos                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function OFIPM020

Private aTit := {{"","","",CtoD(""),0,0,0,0,"",}}
Private cBanco   := space(TamSX3("A6_COD")[1])
Private nTDescto := 0
Private nTMulta  := 0
Private nTPerman := 0
Private nTReceb  := 0
Private	cAgencia := space(TamSX3("A6_AGENCIA")[1])
Private	cConta	 := space(TamSX3("A6_NUMCON")[1])
Private cPref    := space(TamSX3("E1_PREFIXO")[1])
Private cTit     := space(TamSX3("E1_NUM")[1])
Private cPar     := space(TamSX3("E1_PARCELA")[1])
Private nDescto  := 0
Private nMulta   := 0
Private nPerman  := 0
Private nReceb   := 0
Private nQtdade  := 0
Private dDtaCred := ctod("  /  /  ")

nOpca := 1

DEFINE MSDIALOG oDlg1 FROM 000,000 TO 023,093 TITLE STR0001 OF oMainWnd //"Baixas de Titulos a Receber"

@ 013, 003 TO 038,304 LABEL OemtoAnsi(STR0002) OF oDlg1 PIXEL  //valores //"MESTRE DE LOTE"

@ 018,009 SAY   STR0003  SIZE 30,08 OF oDlg1 PIXEL COLOR CLR_BLUE //"Banco"
@ 024,009 MSGET oBanco      VAR cBanco  PICTURE "!!!" VALID FS_BANCO()F3 "SA6" SIZE 16,08 OF oDlg1 PIXEL COLOR CLR_HBLUE

@ 018,040 SAY   STR0004  SIZE 40,08 OF oDlg1 PIXEL COLOR CLR_BLUE //"Data do Credito"
@ 024,040 MSGET oDtaCred      VAR dDtaCred  PICTURE "@D" VALID FS_DTACRED() SIZE 40,08 OF oDlg1 PIXEL COLOR CLR_HBLUE

@ 018,084 SAY   STR0005 SIZE 40,08 OF oDlg1 PIXEL COLOR CLR_BLUE //"Total Recebido"
@ 024,084 MSGET oTReceb    VAR nTReceb PICTURE "@E 999,999.99" SIZE 45,08 OF oDlg1 PIXEL COLOR CLR_HBLUE

@ 018,132 SAY   STR0006    SIZE 40,08 OF oDlg1 PIXEL COLOR CLR_BLUE //"Total Desconto"
@ 024,132 MSGET oTDescto     VAR nTDescto  PICTURE "@E 999,999.99" SIZE 45,08 OF oDlg1 PIXEL COLOR CLR_HBLUE

@ 018,182 SAY   STR0007 SIZE 40,08 OF oDlg1 PIXEL COLOR CLR_BLUE //"Total Multa"
@ 024,182 MSGET oTMulta  VAR nTMulta  PICTURE "@E 999,999.99" SIZE 45,08 OF oDlg1 PIXEL COLOR CLR_HBLUE

@ 018,232 SAY   STR0008 SIZE 40,08 OF oDlg1 PIXEL COLOR CLR_BLUE //"Permanencia"
@ 024,232 MSGET oTPerman     VAR nTPerman  PICTURE "@E 999,999.99" SIZE 45,08 OF oDlg1 PIXEL COLOR CLR_HBLUE

@ 018,280 SAY   STR0009 SIZE 18,08 OF oDlg1 PIXEL COLOR CLR_BLUE //"Qtdade"
@ 024,280 MSGET oQtdade  VAR nQtdade  PICTURE "@E 9999" VALID nQtdade > 0 SIZE 19,08 OF oDlg1 PIXEL COLOR CLR_HBLUE

@ 013, 306 TO 120,367 LABEL OemtoAnsi(STR0010) OF oDlg1 PIXEL   //titulo //"TITULO"

@ 018,312 SAY   STR0011  SIZE 30,08 OF oDlg1 PIXEL COLOR CLR_BLUE //"Prefixo"
@ 024,312 MSGET oPref      VAR cPref  PICTURE "@!" VALID FS_PREFIXO() SIZE 16,08 OF oDlg1 PIXEL COLOR CLR_HBLUE

@ 034,312 SAY   STR0010   SIZE 26,08 OF oDlg1 PIXEL COLOR CLR_BLUE //"Titulo"
@ 040,312 MSGET oTit       VAR cTit  PICTURE "@!" VALID FS_NUMTIT() SIZE 35,08 OF oDlg1 PIXEL COLOR CLR_HBLUE

@ 034,347 SAY   STR0012  SIZE 15,08 OF oDlg1 PIXEL COLOR CLR_BLUE //"Parc"
@ 040,347 MSGET oPar       VAR cPar  PICTURE "@!" VALID FS_NUMPARC() SIZE 12,08 OF oDlg1 PIXEL COLOR CLR_HBLUE

@ 050,312 SAY   STR0013 SIZE 40,08 OF oDlg1 PIXEL COLOR CLR_BLUE //"Recebido"
@ 056,312 MSGET oReceb    VAR nReceb PICTURE "@E 999,999.99"  SIZE 50,08 OF oDlg1 PIXEL COLOR CLR_HBLUE
oPar:bLostFocus := {|| oIncluir:SetFocus() }

@ 066,312 SAY   STR0014    SIZE 40,08 OF oDlg1 PIXEL COLOR CLR_BLUE //"Desconto"
@ 072,312 MSGET oDescto     VAR nDescto  PICTURE "@E 999,999.99" VALID FS_VLRECEB() SIZE 50,08 OF oDlg1 PIXEL COLOR CLR_HBLUE

@ 082,312 SAY   STR0015 SIZE 40,08 OF oDlg1 PIXEL COLOR CLR_BLUE //"Multa"
@ 088,312 MSGET oMulta  VAR nMulta  PICTURE "@E 999,999.99"  VALID FS_VLRECEB() SIZE 50,08 OF oDlg1 PIXEL COLOR CLR_HBLUE

@ 098,312 SAY   STR0008 SIZE 40,08 OF oDlg1 PIXEL COLOR CLR_BLUE //"Permanencia"
@ 104,312 MSGET oPerman     VAR nPerman  PICTURE "@E 999,999.99" VALID FS_VLRECEB() SIZE 50,08 OF oDlg1 PIXEL COLOR CLR_HBLUE

@ 121, 306 TO 137,367 LABEL OemtoAnsi("") OF oDlg1 PIXEL  //botoes
@ 138, 306 TO 154,367 LABEL OemtoAnsi("") OF oDlg1 PIXEL  //botoes
@ 155, 306 TO 171,367 LABEL OemtoAnsi("") OF oDlg1 PIXEL  //botoes

@ 124,309 BUTTON oIncluir  PROMPT OemToAnsi(STR0016) OF oDlg1 SIZE 55,10 PIXEL  ACTION (FS_INC1(cPref,cTit,cPar)) //" <<< INCLUIR >>> "
@ 141,309 BUTTON oLimpar   PROMPT OemToAnsi(STR0017) OF oDlg1 SIZE 55,10 PIXEL  ACTION (FS_LIMPAR(oLbx1:nAt)) //" <<< LIMPAR  <<< "
@ 158,309 BUTTON oExcluir  PROMPT OemToAnsi(STR0018) OF oDlg1 SIZE 55,10 PIXEL  ACTION (FS_EXC1(oLbx1:nAt)) //" >>> EXCLUIR >>> "

@ 040,003 LISTBOX oLbx1 FIELDS HEADER  OemToAnsi(STR0011),OemToAnsi(STR0010),OemToAnsi(STR0019),OemToAnsi(STR0020),OemToAnsi(STR0013),OemToAnsi(STR0014),OemToAnsi(STR0015),OemToAnsi(STR0008),OemToAnsi(STR0021) COLSIZES 20,40,20,30,30,30,30,30,60 SIZE 300,130 OF oDlg1 PIXEL //"Prefixo"###"Titulo"###"Parcela"###"Vencimento"###"Recebido"###"Desconto"###"Multa"###"Permanencia"###"Nome do Cliente"
oLbx1:SetArray(aTit)
oLbx1:bLine := { || {  aTit[oLbx1:nAt,1],;
aTit[oLbx1:nAt,2],;
aTit[oLbx1:nAt,3],;
aTit[oLbx1:nAt,4],;
transform(aTit[oLbx1:nAt,5],"@E 999,999.99"),;
transform(aTit[oLbx1:nAt,6],"@E 999,999.99"),;
transform(aTit[oLbx1:nAt,7],"@E 999,999.99"),;
transform(aTit[oLbx1:nAt,8],"@E 999,999.99"),;
aTit[oLbx1:nAt,9]}}
ACTIVATE MSDIALOG oDlg1 CENTER ON INIT EnchoiceBar(oDlg1, {|| if(FS_CHABAIXA(),(nOpca := 1,oDlg1:End()),.f.) } , {|| nOpca := 2,oDlg1:End() })
if nOpca == 2
	Return
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_INC1  ³ Autor ³  Thiago               ³ Data ³ 20/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inclusao de titulo.                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_INC1(cPref,cTit,cPar)
Local i := 0

if Ascan(aTit,{|x| x[1]+x[2]+x[3] == cPref+cTit+cPar}) > 0
	MsgInfo(STR0040,STR0022)  //"Atencao" //"O titulo ja foi digitado..."
Else
	dbSelectArea("SE1")
	dbSetOrder(1)
	if dbSeek(xFilial("SE1")+cPref+cTit+cPar)
		if SE1->E1_SALDO == 0
			MsgInfo(STR0041,STR0022)     //"Atencao" //"O titulo ja esta baixado..."
		Elseif nReceb + nDescto - nMulta - nPerman > SE1->E1_SALDO
			MsgInfo(STR0023,STR0022)              //"O Valor Recebido e' maior que o Principal, verifique !!!"###"Atencao"
		Elseif nReceb <> SE1->E1_SALDO - nDescto + nMulta + nPerman
			MsgInfo(STR0024,STR0022)              //"O Valor Recebido nao confere com os demais valores degitados, verifique !!!"###"Atencao"
		Else
			dbSelectArea("SA1")
			dbSetOrder(1)
			dbSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA)
			if Empty(aTit[1,1])
				aTit[1,1] := SE1->E1_PREFIXO
				aTit[1,2] := SE1->E1_NUM
				aTit[1,3] := SE1->E1_PARCELA
				aTit[1,4] := SE1->E1_VENCTO
				aTit[1,5] := nReceb
				aTit[1,6] := nDescto
				aTit[1,7] := nMulta
				aTit[1,8] := nPerman
				aTit[1,9] := SA1->A1_NOME
			Else
				nLen := len(aTit)
				aadd(aTit,{aTit[nLen,1],aTit[nLen,2],aTit[nLen,3],aTit[nLen,4],aTit[nLen,5],aTit[nLen,6],aTit[nLen,7],aTit[nLen,8],aTit[nLen,9]})
				
				for i:=nLen to 1 step -1
					if i ==1
						aTit[1,1] := SE1->E1_PREFIXO
						aTit[1,2] := SE1->E1_NUM
						aTit[1,3] := SE1->E1_PARCELA
						aTit[1,4] := SE1->E1_VENCTO
						aTit[1,5] := nReceb
						aTit[1,6] := nDescto
						aTit[1,7] := nMulta
						aTit[1,8] := nPerman
						aTit[1,9] := SA1->A1_NOME
					Else
						aTit[i,1] := aTit[i-1,1]
						aTit[i,2] := aTit[i-1,2]
						aTit[i,3] := aTit[i-1,3]
						aTit[i,4] := aTit[i-1,4]
						aTit[i,5] := aTit[i-1,5]
						aTit[i,6] := aTit[i-1,6]
						aTit[i,7] := aTit[i-1,7]
						aTit[i,8] := aTit[i-1,8]
						aTit[i,9] := aTit[i-1,9]
					Endif
					
				Next
			Endif
			nTdReceb  := 0
			nTdDescto := 0
			nTdMulta  := 0
			nTdPerman := 0
			
			for i:= 1 to len(aTit)
				nTdReceb  += aTit[i,5]
				nTdDescto += aTit[i,6]
				nTdMulta  += aTit[i,7]
				nTdPerman += aTit[i,8]
			Next
			if nTdReceb > nTReceb
				MsgInfo(STR0025+transform(nTdReceb,"@E 999,999.99")+STR0026,STR0022)             //"A Soma do RECEBIDO"###"  digitado maior que o total do lote, verifique!!!"###"Atencao"
			Endif
			if nTdDescto > nTDescto
				MsgInfo(STR0027+transform(nTdDescto,"@E 999,999.99")+STR0028,STR0022)                      //"A Soma do DESCONTO"###" digitado maior que o total do lote, verifique!!!"###"Atencao"
			Endif
			
			if nTdMulta > nTMulta
				MsgInfo(STR0029+transform(nTdMulta,"@E 999,999.99")+STR0030,STR0022)                      //"A Soma da MULTA"###"  digitada maior que o total do lote, verifique!!!"###"Atencao"
			Endif
			if nTdPerman > nTPerman
				MsgInfo(STR0031+transform(nTdPerman,"@E 999,999.99")+STR0032,STR0022)                      //"A Soma da PERMANENCIA"###" digitada maior que o total do lote, verifique!!!"###"Atencao"
			Endif
			if len(aTit) > nQtdade
				MsgInfo(STR0033) //"A Quantidade de Titulos Digitados nao confere com a quantidade prevista, verifique!!!"
			Endif
			if Empty(cTit)
				MsgInfo(STR0034) //"Campo Titulo nao foi digitado, verifique!!!"
			Endif
			if Empty(cBanco)
				MsgInfo(STR0035) //"Campo Banco nao foi digitado, verifique!!!"
			Endif
			if Empty(cPref)
				MsgInfo(STR0036) //"Campo Prefixo nao foi digitado, verifique!!!"
			Endif
			if Empty(cPar)
				MsgInfo(STR0037) //"Campo Parcela nao foi digitado, verifique!!!"
			Endif
			
			FS_MOSTRA1()
			
		Endif
	Else
		MsgInfo(STR0038,STR0022) //"O titulo digitado nao foi encontrado..."###"Atencao"
	Endif
	
Endif
nReceb  := 0
nDescto := 0
nMulta  := 0
nPerman := 0
oTit:SetFocus()
Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_EXC1  ³ Autor ³  Thiago               ³ Data ³ 20/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exclusao de titulo.                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_EXC1(nLin)
Local i,j := 0

cPref    := aTit[nLin,1]
cTit     := aTit[nLin,2]
cPar     := aTit[nLin,3]
nReceb   := aTit[nLin,5]
nDescto  := aTit[nLin,6]
nMulta   := aTit[nLin,7]
nPerman  := aTit[nLin,8]

aTmp := {}

if len(aTit) > 1
	For i:= nLin  to Len(aTit)-1
		for j := 1 to 6
			aTit[i,j] := aTit[i+1,j]
		Next
	Next
	
	for i := 1 to len(aTit)-1
		aadd(aTmp,{aTit[i,1],aTit[i,2],aTit[i,3],aTit[i,4],aTit[i,5],aTit[i,6],aTit[i,7],aTit[i,8],aTit[i,9]})
	Next
	
Endif
aTit := aclone(aTmp)
if len(aTit) == 0
	aTit := {{"","","",CtoD(""),0,0,0,0,"",}}
Endif

FS_MOSTRA1()

oPref:setfocus()

Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_MOSTRA1 ³ Autor ³  Thiago             ³ Data ³ 20/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Mostra titulo.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_MOSTRA1()
oLbx1:SetArray(aTit)
oLbx1:bLine := { || { aTit[oLbx1:nAt,1],;
aTit[oLbx1:nAt,2],;
aTit[oLbx1:nAt,3],;
aTit[oLbx1:nAt,4],;
transform(aTit[oLbx1:nAt,5],"@E 999,999.99"),;
transform(aTit[oLbx1:nAt,6],"@E 999,999.99"),;
transform(aTit[oLbx1:nAt,7],"@E 999,999.99"),;
transform(aTit[oLbx1:nAt,8],"@E 999,999.99"),;
aTit[oLbx1:nAt,9]}}

oLbx1:refresh()

Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_ABAIXA1 ³ Autor ³  Thiago             ³ Data ³ 20/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Baixa titulos.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_ABAIXA1()

Local cNota
Local i,x_ := 0

nTdReceb  := 0
nTdDescto := 0
nTdMulta  := 0
nTdPerman := 0

ProcRegua(len(aTit))

for i:= 1 to len(aTit)
	nTdReceb  += aTit[i,5]
	nTdDescto += aTit[i,6]
	nTdMulta  += aTit[i,7]
	nTdPerman += aTit[i,8]
Next

lRetorno := .t.

if str(nTdReceb,12,2) <> str(nTReceb,12,2)
	MsgInfo(STR0025+transform(nTdReceb,"@E 999,999.99")+STR0039,STR0022)             //"A Soma do RECEBIDO"###" nao confere com o TOTAL DO LOTE, verifique!!!"###"Atencao"
	lRetorno := .f.
Endif
if str(nTdDescto,12,2) <> str(nTDescto,12,2)
	MsgInfo(STR0027+transform(nTdDescto,"@E 999,999.99")+STR0039,STR0022)                      //"A Soma do DESCONTO" //" nao confere com o TOTAL DO LOTE, verifique!!!"###"Atencao"
	lRetorno := .f.
Endif
if str(nTdMulta,12,2) <> str(nTMulta,12,2)
	MsgInfo(STR0029+transform(nTdMulta,"@E 999,999.99")+STR0039,STR0022)                      //"A Soma da MULTA"###" nao confere com o TOTAL DO LOTE, verifique!!!"###"Atencao"
	lRetorno := .f.
Endif
if str(nTdPerman,12,2) <> str(nTPerman,12,2)
	MsgInfo(STR0031+transform(nTdPerman,"@E 999,999.99")+STR0039,STR0022)                      //"A Soma da PERMANENCIA"###" nao confere com o TOTAL DO LOTE, verifique!!!"###"Atencao"
	lRetorno := .f.
Endif
if len(aTit) <> nQtdade
	MsgInfo(STR0033,STR0022)                      //"A Quantidade de titulos digitados nao confere com a quantidade prevista, verifique!!!"###"Atencao"
	lRetorno := .f.
Endif
if lRetorno
	If Select("__SE1")==0
		SumAbatRec( "", "", "", 1, "")
	Endif
	
	Begin Transaction
	For x_:=1 to Len(aTit)
		dbSelectArea("SE1")
		dbSetOrder(1)
		if dbSeek(xFilial("SE1")+aTit[x_,1]+aTit[x_,2]+aTit[x_,3])
			aBaixa  := {{"E1_PREFIXO"  ,SE1->E1_PREFIXO           ,Nil},;
			{"E1_NUM"	   ,SE1->E1_NUM               ,Nil},;
			{"E1_PARCELA"  ,SE1->E1_PARCELA           ,Nil},;
			{"E1_TIPO"	   ,SE1->E1_TIPO              ,Nil},;
			{"AUTBANCO"	   ,cBanco                    ,Nil},;
			{"AUTAGENCIA"   ,cAgencia                  ,Nil},;
			{"AUTCONTA"	   ,cConta                    ,Nil},;
			{"AUTMOTBX"	   ,"NOR"                     ,Nil},;
			{"AUTDTBAIXA"  ,dDataBase                 ,Nil},;
			{"AUTDTCREDITO",dDtaCred                  ,Nil},;
			{"AUTHIST"	   ,STR0042     	   ,Nil},; //'Baixa por Lote'
			{"AUTVALREC"   ,aTit[x_,5]                ,Nil},;
			{"AUTDESCONT"  ,aTit[x_,6]                ,Nil},;
			{"AUTMULTA"    ,aTit[x_,7]                ,Nil},;
			{"AUTJUROS"    ,aTit[x_,8]                ,Nil}}
			IncProc(STR0043+SE1->E1_PREFORI+" - "+SE1->E1_PREFIXO+" "+SE1->E1_NUM+" "+SE1->E1_PARCELA)	        //"Baixando Titulo:   "
			lMSHelpAuto := .f.
			lMsErroAuto := .f.
			MSExecAuto({|x| FINA070(x)},aBaixa)
			
			If lMsErroAuto
				DisarmTransaction()
				Break
			Endif
		Endif
	Next
	End Transaction
	
Endif
if lRetorno
	aTit := {{"","","",CtoD(""),0,0,0,0,"",}}
	cBanco   := space(03)
	nTDescto := 0
	nTMulta  := 0
	nTPerman := 0
	nTReceb  := 0
	cPref    := space(03)
	cTit     := space(09)
	cPar     := space(01)
	nDescto  := 0
	nMulta   := 0
	nPerman  := 0
	nReceb   := 0
	nQtdade  := 0
	dDtaCred := ctod("  /  /  ")
	MsgInfo(STR0050)
Endif

Return(lRetorno)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_NUMPARC ³ Autor ³  Thiago             ³ Data ³ 20/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao no campo parcela.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_NUMPARC()

Local lRet := .t.

dbSelectArea("SE1")
dbSetOrder(1)
if dbSeek(xFilial("SE1")+cPref+cTit+cPar)
	if !Empty(cPar)
		if SE1->E1_SALDO == 0
			MsgInfo(STR0044,STR0022)      //"O titulo ja esta baixado, verifique!!!"###"Atencao"
		Else
			if nReceb+nDescto+nMulta+nPerman == 0
				FS_VLRECEB()
			Endif
		Endif
	Endif
Else
	MsgInfo(STR0045,STR0022) //"O titulo digitado nao foi encontrado, verifique!!!"###"Atencao"
Endif

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_PREFIXO ³ Autor ³  Thiago             ³ Data ³ 20/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao no campo prefixo.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_PREFIXO()

Local lRet := .t.

dbSelectArea("SE1")
dbSetOrder(1)
if !dbSeek(xFilial("SE1")+cPref)
	if !Empty(cTit)
		MsgInfo(STR0046,STR0022) //"Prefixo invalido, verifique!!!"###"Atencao"
		lRet := .f.
	Endif
Endif

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_NUMTIT  ³ Autor ³  Thiago             ³ Data ³ 20/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao no campo numero do titulo.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_NUMTIT()

Local lRet := .t.

dbSelectArea("SE1")
dbSetOrder(1)
if !dbSeek(xFilial("SE1")+cPref+cTit)
	if !Empty(cTit)
		MsgInfo(STR0047,STR0022) //"Titulo invalido, verifique!!!"###"Atencao"
		lRet := .f.
	Endif
Endif

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_BANCO   ³ Autor ³  Thiago             ³ Data ³ 20/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao no campo banco.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_BANCO()

Local lRet := .t.

dbSelectArea("SA6")
dbSetOrder(1)
if !dbSeek(xFilial("SA6")+cBanco)
	if !Empty(cBanco)
		MsgInfo(STR0048,STR0022) //"Banco invalido..."###"Atencao"
		lRet := .f.
	Endif
Else
	cAgencia	:= Iif(Empty( cAgencia ), SA6->A6_AGENCIA	, cAgencia )
	cConta		:= Iif(Empty( cConta   ), SA6->A6_NUMCON	, cConta   )
Endif

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_VLRECEB ³ Autor ³  Thiago             ³ Data ³ 20/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao no campo valor recebido.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_VLRECEB()
lRet := .t.

dbSelectArea("SE1")
dbSetOrder(1)
if dbSeek(xFilial("SE1")+cPref+cTit+cPar)
	
	if nDescto > SE1->E1_SALDO
		MsgInfo(STR0049,STR0022) //"DESCONTO nao permitido, valor do principal inferior, verifique!!!"###"Atencao"
		lRet := .f.
	Else
		nReceb := SE1->E1_SALDO - nDescto + nMulta + nPerman
	Endif
Endif
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_LIMPAR  ³ Autor ³  Thiago             ³ Data ³ 20/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Botao limpar.						                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_LIMPAR()

//cPref    := space(03)
cTit     := space(09)
cPar     := space(01)
nDescto  := 0
nMulta   := 0
nPerman  := 0
nReceb   := 0

oPref:setfocus()

Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_CHABAIXA ³ Autor ³  Thiago            ³ Data ³ 20/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chamada da baixa dos titulos.		                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_CHABAIXA()

lRet := .f.

if Processa( { || FS_ABAIXA1()} )
	lRet := .t.
	Return(lRet)
Endif

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_DTACRED  ³ Autor ³  Thiago            ³ Data ³ 20/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao do campo data credito.		                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_DTACRED()

lRet := .f.

if !Empty(dDtaCred) .and. (dDtaCred <= dDataBase)
	lRet := .t.
Endif

Return(lRet)
