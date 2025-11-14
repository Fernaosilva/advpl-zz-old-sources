#include "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ TFACA09  ºAutor  ³ Jose Choite Kita Jrº Data ³  03/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Prorrogacao e devolucao de cheques                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function TFACA09()
Local aCores	:= {{ "E1_SALDO=0",'BR_VERMELHO'},;	// Baixado
{ "E1_SALDO#0",'BR_VERDE'}}    //  Em Aberto
SetPrvt("CCADASTRO,AROTINA")
ChkTemplate("FAC")


// Tabelas
DbSelectArea("SE1")
DbSetOrder(2)       // filial,cliente,loja,prefixo,numero,parcela,tipo
DbSelectArea("SA6")
DbSetOrder(1)

nOpc := 0
Private aRotina := MenuDef()

cCadastro := OemToAnsi("Prorrogacao/Devolucao de cheque")
cAlias := "SE1"

mBrowse(6, 1,22,75,cAlias,,,,,,aCores)
Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FACA09P  ³ Autor ³ Choite                ³ Data ³ 02.10.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Prorrogacao de cheque                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Exclusivo para Clientes Microsiga.                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function FACA09P
IF SE1->E1_TIPO#"CH "
	Alert("Titulo deve ser do tipo CH")
	RETURN
ENDIF
IF SE1->E1_SALDO==0
	Alert("Titulo nao pode estar baixado")
	RETURN
ENDIF

// Verifica qtde de prorrogacoes
DbSelectArea("LC1")
DbSetOrder(1) //LC1_FILIAL+LC1_CLIENT+LC1_LOJA+LC1_BANCO+LC1_CHEQUE
LC1->(DbSeek(xFilial("LC1")+SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_BCODOC+SE1->E1_NUM))
nQtdPro := 0
while LC1->(!eof()) == xFilial("LC1")==LC1->LC1_FILIAL .AND.;
	SE1->E1_CLIENTE==LC1->LC1_CLIENT .AND.;
	SE1->E1_LOJA==LC1->LC1_LOJA .AND.;
	SE1->E1_BCODOC==LC1->LC1_BANCO .AND.;
	SE1->E1_NUM==LC1->LC1_CHEQUE
	nQtdPro++
	LC1->(Dbskip())
enddo


DbSelectArea("SA1")
DbSetOrder(1)
DbSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA)
cCodSac := alltrim(SE1->E1_CLIENTE)+"/"+SE1->E1_LOJA
cNomSac := SA1->A1_NOME
cCGCSac := SA1->A1_CGC
cBcodoc := SE1->E1_BCODOC
cCheque := SE1->E1_NUM
dVencto	:= SE1->E1_VENCTO
nValor 	:= SE1->E1_VALOR
dVencPro:= CTOD(space(8))
cCliente := SE1->E1_CLIFAC+SE1->E1_LOJFAC
cTipo    := SE1->E1_TIPO
nDias    := SE1->E1_VENCTO-SE1->E1_VENCORI
DbSelectArea("SE1")


nOpca := 2
DEFINE MSDIALOG oDlg TITLE OemToAnsi("Cheque prorrogado") From 3,0 to 14,77 of oMainWnd
@ 020,010 SAY OemtoAnsi("CGC") OF oDlg PIXEL COLOR CLR_BLUE
@ 020,040 MSGET oCGCSac VAR cCGCSac PICTURE "@R 99.999.999/9999-99" SIZE 60,4 OF oDlg PIXEL COLOR CLR_BLACK When .f.
@ 020,110 SAY OemtoAnsi("Sacado") OF oDlg PIXEL COLOR CLR_BLUE
@ 020,140 MSGET oCodSac VAR cCodSac PICTURE "@!" SIZE 10,4 OF oDlg PIXEL COLOR CLR_BLACK When .f.
@ 020,185 MSGET oNomSac VAR cNomSac PICTURE "@!" SIZE 100,4 OF oDlg PIXEL COLOR CLR_BLACK When .f.
@ 035,010 SAY OemtoAnsi("Banco") OF oDlg PIXEL COLOR CLR_BLUE
@ 035,040 MSGET oBcodoc VAR cBcodoc PICTURE "@!" SIZE 10,4  OF oDlg PIXEL COLOR CLR_BLACK When .f.
@ 035,110 SAY OemtoAnsi("Cheque") OF oDlg PIXEL COLOR CLR_BLUE
@ 035,140 MSGET oCheque VAR cCheque PICTURE "@!" SIZE 40,4  OF oDlg PIXEL COLOR CLR_BLACK When .f.
@ 035,185 SAY OemtoAnsi("Valor") OF oDlg PIXEL COLOR CLR_BLUE
@ 035,205 MSGET oValor VAR nValor PICTURE "@E 99,999,999.99" SIZE 40,4 OF oDlg PIXEL COLOR CLR_BLACK When .f.
@ 050,010 SAY OemtoAnsi("Vencto") OF oDlg PIXEL COLOR CLR_BLUE
@ 050,040 MSGET oVencRea VAR dVencto PICTURE "@D" SIZE 40,4  OF oDlg PIXEL COLOR CLR_BLACK When .f.
@ 050,110 SAY OemtoAnsi("Vencto Prg") OF oDlg PIXEL COLOR CLR_BLUE
@ 050,140 MSGET oVencPro VAR dVencPro PICTURE "@D" VALID CalcDias() SIZE 40,4  OF oDlg PIXEL COLOR CLR_BLACK
@ 065,010 SAY OemtoAnsi("Qtd.Pro.") OF oDlg PIXEL COLOR CLR_BLUE
@ 065,040 MSGET oQtdPro VAR nQtdPro PICTURE "9" SIZE 40,4  OF oDlg PIXEL COLOR CLR_BLACK When .f.
@ 065,110 SAY OemtoAnsi("Dias Pro.") OF oDlg PIXEL COLOR CLR_BLUE
@ 065,140 MSGET oDias VAR nDias PICTURE "99999" SIZE 40,4  OF oDlg PIXEL COLOR CLR_BLACK
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpca := 1,oDlg:End()},{||nOpca := 2,oDlg:End()}) CENTER

If nOpca == 1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava na tabela de cheques prorrogados                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("LC1")
	RecLock("LC1",.t.)
	LC1->LC1_FILIAL   := xFilial("LC1")
	LC1->LC1_CLIENT   := SE1->E1_CLIENTE
	LC1->LC1_LOJA     := SE1->E1_LOJA
	LC1->LC1_BANCO    := SE1->E1_BCODOC
	LC1->LC1_CHEQUE   := SE1->E1_NUM
	LC1->LC1_VALOR    := SE1->E1_VALOR
	LC1->LC1_EMISSA   := SE1->E1_EMISSAO
	LC1->LC1_VENCOR   := SE1->E1_VENCTO
	LC1->LC1_VENPRO   := dVencPro
	LC1->LC1_DTDIGI   := dDataBase
	MsUnlock()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza vencimento                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SE1")
	RecLock("SE1",.f.)
	SE1->E1_VENCTO  := dVencPro
	SE1->E1_VENCREA := DataValida(dVencPro)
	MsUnlock()
	
	
Endif
return
      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FACA09EP ³ Autor ³ Choite                ³ Data ³ 02.10.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Estorno de Prorrogacao de cheque                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Exclusivo para Clientes Microsiga.                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function FACA09EP
IF SE1->E1_TIPO#"CH "
	Alert("Titulo deve ser do tipo CH")
	RETURN
ENDIF
IF SE1->E1_SALDO==0
	Alert("Titulo nao pode estar baixado")
	RETURN
ENDIF

// Pega ultima prorrogacao
DbSelectArea("LC1")
DbSetOrder(1) //LC1_FILIAL+LC1_CLIENT+LC1_LOJA+LC1_BANCO+LC1_CHEQUE            
IF !DbSeek(xFilial("LC1")+SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_BCODOC+SE1->E1_NUM)
   Alert("Nao existem prorrogacoes para este cheque")
   return
ENDIF
while LC1->(!eof()) == xFilial("LC1")==LC1->LC1_FILIAL .AND.;
	SE1->E1_CLIENTE==LC1->LC1_CLIENT .AND.;
	SE1->E1_LOJA==LC1->LC1_LOJA .AND.;
	SE1->E1_BCODOC==LC1->LC1_BANCO .AND.;
	SE1->E1_NUM==LC1->LC1_CHEQUE
	nPosLC1 := recno()
	LC1->(Dbskip())
enddo
DbGoto(nPosLC1)	
dVencto 	:= LC1->LC1_VENCOR  
dVencPro    := LC1->LC1_VENPRO     

DbSelectArea("SA1")
DbSetOrder(1)
DbSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA)
cCodSac := alltrim(SE1->E1_CLIENTE)+"/"+SE1->E1_LOJA
cNomSac := SA1->A1_NOME
cCGCSac := SA1->A1_CGC
cBcodoc := SE1->E1_BCODOC
cCheque := SE1->E1_NUM
nValor 	:= SE1->E1_VALOR
cCliente := SE1->E1_CLIFAC+SE1->E1_LOJFAC
cTipo    := SE1->E1_TIPO
nDias    := SE1->E1_VENCTO-SE1->E1_VENCORI
DbSelectArea("SE1")


nOpca := 2
DEFINE MSDIALOG oDlg TITLE OemToAnsi("Estorno de Cheque prorrogado") From 3,0 to 15,77 of oMainWnd
@ 020,010 SAY OemtoAnsi("CGC") OF oDlg PIXEL COLOR CLR_BLUE
@ 020,040 MSGET oCGCSac VAR cCGCSac PICTURE "@R 99.999.999/9999-99" SIZE 60,4 OF oDlg PIXEL COLOR CLR_BLACK When .f.
@ 020,110 SAY OemtoAnsi("Sacado") OF oDlg PIXEL COLOR CLR_BLUE
@ 020,140 MSGET oCodSac VAR cCodSac PICTURE "@!" SIZE 10,4 OF oDlg PIXEL COLOR CLR_BLACK When .f.
@ 020,185 MSGET oNomSac VAR cNomSac PICTURE "@!" SIZE 100,4 OF oDlg PIXEL COLOR CLR_BLACK When .f.
@ 035,010 SAY OemtoAnsi("Banco") OF oDlg PIXEL COLOR CLR_BLUE
@ 035,040 MSGET oBcodoc VAR cBcodoc PICTURE "@!" SIZE 10,4  OF oDlg PIXEL COLOR CLR_BLACK When .f.
@ 035,110 SAY OemtoAnsi("Cheque") OF oDlg PIXEL COLOR CLR_BLUE
@ 035,140 MSGET oCheque VAR cCheque PICTURE "@!" SIZE 40,4  OF oDlg PIXEL COLOR CLR_BLACK When .f.
@ 035,185 SAY OemtoAnsi("Valor") OF oDlg PIXEL COLOR CLR_BLUE
@ 035,205 MSGET oValor VAR nValor PICTURE "@E 99,999,999.99" SIZE 40,4 OF oDlg PIXEL COLOR CLR_BLACK When .f.
@ 050,010 SAY OemtoAnsi("Vencto") OF oDlg PIXEL COLOR CLR_BLUE
@ 050,040 MSGET oVencto VAR dVencto PICTURE "@D" SIZE 40,4  OF oDlg PIXEL COLOR CLR_BLACK When .f.
@ 050,110 SAY OemtoAnsi("Vencto Prg") OF oDlg PIXEL COLOR CLR_BLUE
@ 050,140 MSGET oVencPro VAR dVencPro PICTURE "@D" VALID CalcDias() SIZE 40,4  OF oDlg PIXEL COLOR CLR_BLACK  When .f.
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpca := 1,oDlg:End()},{||nOpca := 2,oDlg:End()}) CENTER

If nOpca == 1

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui da tabela de cheques prorrogados                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock("LC1",.f.)
	dbdelete()
	WriteSx2("LC1") //Marca no SX2 um registro deletado
	MsUnlock()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza vencimento                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SE1")
	RecLock("SE1",.f.)
	SE1->E1_VENCTO  := dVencto
	SE1->E1_VENCREA := DataValida(dVencto)
	MsUnlock()	
	
	

	
	
Endif
return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FACA09D  ³ Autor ³ Jose Choite Kita Jr   ³ Data ³ 10/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Devolucao de cheque                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function FACA09D
LOCAL nOrdemAtu := indexord()

IF SE1->E1_TIPO#"CH "
	Alert("Titulo deve ser do tipo CH")
	RETURN
ENDIF
IF SE1->E1_SALDO#0
	Alert("Titulo deve estar estar baixado")
	RETURN
ENDIF


// Verifica qtde de devolucoes
LC2->(DbSeek(xFilial("LC2")+SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_BCODOC+SE1->E1_NUM))
nQtdDev := 0
while LC2->(!eof()) == xFilial("LC2")==LC2->LC2_FILIAL .AND.;
	SE1->E1_CLIENTE==LC2->LC2_CLIENT .AND.;
	SE1->E1_LOJA==LC2->LC2_LOJA .AND.;
	SE1->E1_BCODOC==LC2->LC2_BANCO .AND.;
	SE1->E1_NUM==LC2->LC2_CHEQUE
	nQtdDev++
	LC2->(Dbskip())
enddo

IF nQtdDev>2
	alert("Cheque ja foi devolvido 3 vezes")
	return
ENDIF

// Valida para nao devolver 2 vezes o mesmo titulo
IF (SE1->E1_PREFIXO#"DEV" .and. nQtdDev#0)
	Alert("Este cheque ja foi devolvido gerando titulo DEV-"+SE1->E1_NUM+"/1")
	RETURN
ELSE
	IF nQtdDev>val(SE1->E1_PARCELA)
		Alert("Este cheque ja foi devolvido gerando titulo DEV-"+SE1->E1_NUM+"/"+ str(val(SE1->E1_PARCELA)+1,1))
		RETURN
	ENDIF
ENDIF

cCodSac := SE1->E1_CLIENTE
cLojSac := SE1->E1_LOJA
cCodInt := alltrim(cCodSac)+"/"+cLojSac
cBcodoc := SE1->E1_BCODOC
cCheque := SE1->E1_NUM
cPrefixo:= SE1->E1_PREFIXO
cBanco  := SE1->E1_PORTADO
cAgencia:= SE1->E1_AGEDEP
cConta  := SE1->E1_CONTA
dVencRea:= SE1->E1_VENCREA
dEmissao := SE1->E1_EMISSAO
dEmis1   := SE1->E1_EMIS1
dVencto  := SE1->E1_VENCTO
dVencori := SE1->E1_VENCORI
nValor  := SE1->E1_VALOR
cMotivo := space(20)
dDtbaixa := SE1->E1_BAIXA
cOpeite := E1_OPEITE
cCliFac := E1_CLIFAC
cLojFac := E1_LOJFAC
cBcoDoc := E1_BCODOC
cNomCli := POSICIONE("SA2",1,XFILIAL("SA2")+SE1->E1_CLIFAC+SE1->E1_LOJFAC,"A2_NOME")
DbSelectArea("SA1")
DbSetOrder(1)
DbSeek(xFilial("SA1")+cCodSac+cLojSac)
cNomSac := SA1->A1_NOME
cCGCSac := SA1->A1_CGC
cNatDev:= space(10)


nOpca := 2
DEFINE MSDIALOG oDlg TITLE OemToAnsi("Cheque devolvido") From 3,0 to 16,77 of oMainWnd
@ 020,010 SAY OemtoAnsi("CGC") OF oDlg PIXEL COLOR CLR_BLUE
@ 020,040 MSGET oCGCSac VAR cCGCSac PICTURE "@R 99.999.999/9999-99" SIZE 60,4 OF oDlg PIXEL COLOR CLR_BLACK When .f.
@ 020,110 SAY OemtoAnsi("Sacado") OF oDlg PIXEL COLOR CLR_BLUE
@ 020,140 MSGET oCodInt VAR cCodInt PICTURE "@!" SIZE 10,4 OF oDlg PIXEL COLOR CLR_BLACK When .f.
@ 020,185 MSGET oNomSac VAR cNomSac PICTURE "@!" SIZE 100,4 OF oDlg PIXEL COLOR CLR_BLACK When .f.
@ 035,010 SAY OemtoAnsi("Banco") OF oDlg PIXEL COLOR CLR_BLUE
@ 035,040 MSGET oBcodoc VAR cBcodoc PICTURE "@!" SIZE 10,4  OF oDlg PIXEL COLOR CLR_BLACK When .f.
@ 035,110 SAY OemtoAnsi("Cheque") OF oDlg PIXEL COLOR CLR_BLUE
@ 035,140 MSGET oCheque VAR cCheque PICTURE "@!" VALID ValiCheque() SIZE 40,4  OF oDlg PIXEL COLOR CLR_BLACK When .f.
@ 035,210 SAY OemtoAnsi("Vencto") OF oDlg PIXEL COLOR CLR_BLUE
@ 035,240 MSGET oVencRea VAR dVencRea PICTURE "@D" SIZE 40,4  OF oDlg PIXEL COLOR CLR_BLACK When .f.
@ 050,010 SAY OemtoAnsi("Banco Dev") OF oDlg PIXEL COLOR CLR_BLUE
@ 050,040 MSGET oBanco VAR cBanco PICTURE "@!" valid existcpo("SA6",cBanco,1) .or. empty(cBanco) F3 "SA6" SIZE 10,4  OF oDlg PIXEL COLOR CLR_BLACK
@ 050,110 SAY OemtoAnsi("Agencia") OF oDlg PIXEL COLOR CLR_BLUE
@ 050,140 MSGET oAgencia VAR cAgencia PICTURE "@!" valid existcpo("SA6",cBanco+cAgencia,1) .or. empty(cAgencia) SIZE 40,4  OF oDlg PIXEL COLOR CLR_BLACK
@ 050,210 SAY OemtoAnsi("Conta") OF oDlg PIXEL COLOR CLR_BLUE
@ 050,240 MSGET oConta VAR cConta PICTURE "@!" VALID existcpo("SA6",cBanco+cAgencia+cConta,1) .or. empty(cConta) SIZE 40,4  OF oDlg PIXEL COLOR CLR_BLACK
@ 065,010 SAY OemtoAnsi("Qtd.Dev.") OF oDlg PIXEL COLOR CLR_BLUE
@ 065,040 MSGET oQtdDev VAR nQtdDev PICTURE "9" SIZE 40,4  OF oDlg PIXEL COLOR CLR_BLACK When .f.
@ 065,210 SAY OemtoAnsi("Valor") OF oDlg PIXEL COLOR CLR_BLUE
@ 065,240 MSGET oValor VAR nValor PICTURE "@E 99,999,999.99" SIZE 40,4 OF oDlg PIXEL COLOR CLR_BLACK When .f.
@ 080,010 SAY OemtoAnsi("Motivo") OF oDlg PIXEL COLOR CLR_BLUE
@ 080,040 MSGET oMotivo VAR cMotivo PICTURE "@!" VALID naovazio(cMotivo) SIZE 100,4  OF oDlg PIXEL COLOR CLR_BLACK
@ 080,210 SAY OemtoAnsi("Nat.Dev.") OF oDlg PIXEL COLOR CLR_BLUE
@ 080,240 MSGET oNatDev VAR cNatDev PICTURE "@!" VALID naovazio(cNatDev) F3 "SED" SIZE 40,4  OF oDlg PIXEL COLOR CLR_BLACK

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpca := 1,oDlg:End()},{||nOpca := 2,oDlg:End()}) CENTER

If nOpca == 1
	
	BEGIN TRANSACTION
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava na tabela de cheques devolvidos                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock("LC2",.t.)
	LC2->LC2_FILIAL   := xFilial("LC2")
	LC2->LC2_CLIENT   := cCodSac
	LC2->LC2_LOJA     := cLojsac
	LC2->LC2_BANCO    := cBcoDoc
	LC2->LC2_CHEQUE   := cCheque
	LC2->LC2_DATADE   := dDtbaixa
	LC2->LC2_BCODEV   := cBanco
	LC2->LC2_AGEDEV   := cAgencia
	LC2->LC2_CONDEV   := cConta
	LC2->LC2_MOTIVO   := cMotivo
	LC2->LC2_PARCEL   := str(nQtdDev+1,1)
	LC2->LC2_DTDIGI   := dDataBase
	MsUnlock()
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava na tabela de negativacoes                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock("LC3",.t.)
	LC3->LC3_FILIAL   := xFilial("LC3")
	LC3->LC3_CGCCPF   := cCgcSac
	LC3->LC3_DATA     := dDtbaixa
	LC3->LC3_HIST     := cMotivo
	MsUnlock()
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava novo cheque                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Adverte se existir o titulo com a parcela descrita               ³
	//³ Por precaucao                                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SE1")
	nOrderE1 := indexord()
	nPosE1   := recno()
	DbSetOrder(2)    // filial,cliente,loja,prefixo,numero,parcela,tipo
	cChave := xFilial("SE1")+cCodSac+cLojSac+"DEV"+cCheque+str(nQtdDev+1,1)+"CH"
	DO WHILE .T.
		IF DbSeek(cChave)
			Alert("Parcela " + str(nQtdDev+1,1) + " ja existe, sera criada parcela " + str(nQtdDev+2,1))
			nQtdDev++
			cChave := xFilial("SE1")+cCodSac+cLojSac+"DEV"+cCheque+str(nQtdDev,1)+"CH"
			LOOP
		ELSE
			EXIT
		ENDIF
	ENDDO
	
	IF cPrefixo # "DEV"
		dEmissao  := dDtbaixa
		dVencto   := dDtbaixa
		dVencrea  := dDtbaixa
		dVencori  := dDtbaixa
	ENDIF
	
	
	aTitRec := {{"E1_PREFIXO" 	,'DEV'		 ,Nil},;
	{"E1_NUM"	    ,cCHEQUE		 ,Nil},;
	{"E1_PARCELA" 	,str(nQtdDev+1,1),Nil},;
	{"E1_TIPO"	    ,'CH'    		 ,Nil},;
	{"E1_NATUREZ"	,cNatDev		 ,Nil},;
	{"E1_CLIENTE" 	,cCodSac		 ,Nil},;
	{"E1_LOJA"	   	,cLojSac		 ,Nil},;
	{"E1_EMISSAO" 	,dEmissao	 	 ,Nil},;
	{"E1_VENCTO"	,dVencto      	 ,Nil},;
	{"E1_VENCREA" 	,dVencrea		 ,Nil},;
	{"E1_VENCORI" 	,dVencori		 ,Nil},;
	{"E1_VALOR"		,nValor			 ,Nil },;
	{"E1_BCODOC"	,cBcoDoc        ,Nil },;
	{"E1_HIST"		,cNomSac	    ,Nil },;
	{"E1_OPEITE"	,cOpeite	    ,Nil },;
	{"E1_CLIFAC"	,cCliFac		,Nil },;
	{"E1_LOJFAC"	,cLojFac		,Nil },;
	{"E1_BCODOC"	,cBcoDoc		,Nil }}
	
	lMsErroAuto := .f.
	MSExecAuto({|x,y| FINA040(x,y)},aTitRec,3)
	If lMsErroAuto
		mostraerro()
		DisarmTransaction()
		break
	EndIf
	
	DbSetOrder(nOrderE1)
	DbGoto(nPosE1)
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava tipo pagar na movimentacao bancaria                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea('SE5')
	RecLock("SE5",.t.)
	SE5->E5_FILIAL   := xFilial("SE5")
	SE5->E5_DATA     := dDataBase
	SE5->E5_MOEDA    := "M1"
	SE5->E5_VALOR    := nValor
	SE5->E5_NATUREZ  := cNatDev
	SE5->E5_BANCO    := cBanco
	SE5->E5_AGENCIA  := cAgencia
	SE5->E5_CONTA    := cConta
	SE5->E5_NUMCHEQ  := cCheque
	SE5->E5_DOCUMEN  := ""
	SE5->E5_VENCTO   := dDataBase
	SE5->E5_RECPAG   := "P"
	SE5->E5_BENEF    := "NEW STAR FOMENTO MERCANTIL"
	SE5->E5_HISTOR   := "Dev. cheque " + cCodSac+" "+cLojSac
	SE5->E5_DTDIGIT  := dDataBase
	SE5->E5_RATEIO   := "N"
	SE5->E5_DTDISPO  := dDataBase
	// Dados abaixo gravados serem utilizados no estorno de devolucao
	SE5->E5_PREFIXO := "DEV"
	SE5->E5_NUMERO  := cCHEQUE
	SE5->E5_PARCELA := str(nQtdDev+1,1)
	SE5->E5_TIPO    := "CH"
	SE5->E5_CLIFOR  := cCodSac
	SE5->E5_LOJA    := cLojSac
	MsUnlock()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Saldo bancario                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AtuSalBco(cbanco,cAgencia,cConta,dDataBase,nValor,"-")
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Cadastro de cientes sacados                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SA1")
	DbSetOrder(1)
	DbSeek(xFilial("SA1")+cCodSac+cLojSac)
	RecLock("SA1",.f.)
	SA1->A1_CHQDEVO := SA1->A1_CHQDEVO+1
	SA1->A1_DTULCHQ := DDATABASE
	MsUnlock()
	
	
	END TRANSACTION
	
Endif

DbSelectArea("SE1")
DbSetOrder(nOrdemAtu)
return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FACA09ED  ³ Autor ³ Choite                ³ Data ³ 11/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Estorno da Devolucao de cheque                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Exclusivo para Clientes Microsiga.                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function FACA09ED
IF SE1->E1_TIPO#"CH "
	Alert("Titulo deve ser do tipo CH")
	RETURN
ENDIF
IF SE1->E1_SALDO==0
	Alert("Titulo nao pode estar baixado")
	RETURN
ENDIF
cCodSac := SE1->E1_CLIENTE
cLojSac := SE1->E1_LOJA
cCodInt := alltrim(cCodSac)+"/"+cLojSac    
cBcodoc := SE1->E1_BCODOC
cCheque := SE1->E1_NUM
dVencRea:= SE1->E1_VENCREA
nValor  := SE1->E1_VALOR
DbSelectArea("SA1")
DbSetOrder(1)
DbSeek(xFilial("SA1")+cCodSac+cLojSac)
cNomSac := SA1->A1_NOME
cNomRed := SA1->A1_NREDUZ
cCGCSac := SA1->A1_CGC

nOpca := 2
DEFINE MSDIALOG oDlg TITLE OemToAnsi("Estorno de Cheque devolvido") From 3,0 to 17,77 of oMainWnd
@ 020,010 SAY OemtoAnsi("CGC") OF oDlg PIXEL COLOR CLR_BLUE
@ 020,040 MSGET oCGCSac VAR cCGCSac PICTURE "@R 99.999.999/9999-99" SIZE 60,4 OF oDlg PIXEL COLOR CLR_BLACK When .f.
@ 020,110 SAY OemtoAnsi("Sacado") OF oDlg PIXEL COLOR CLR_BLUE
@ 020,140 MSGET oCodInt VAR cCodInt PICTURE "@!" SIZE 10,4 OF oDlg PIXEL COLOR CLR_BLACK When .f.
@ 020,185 MSGET oNomSac VAR cNomSac PICTURE "@!" SIZE 100,4 OF oDlg PIXEL COLOR CLR_BLACK When .f.
@ 035,010 SAY OemtoAnsi("Banco") OF oDlg PIXEL COLOR CLR_BLUE
@ 035,040 MSGET oBcodoc VAR cBcodoc PICTURE "@!" SIZE 10,4  OF oDlg PIXEL COLOR CLR_BLACK When .f.
@ 035,110 SAY OemtoAnsi("Cheque") OF oDlg PIXEL COLOR CLR_BLUE
@ 035,140 MSGET oCheque VAR cCheque PICTURE "@!" VALID ValiCheque() SIZE 40,4  OF oDlg PIXEL COLOR CLR_BLACK When .f.
@ 035,210 SAY OemtoAnsi("Vencto") OF oDlg PIXEL COLOR CLR_BLUE
@ 035,240 MSGET oVencRea VAR dVencRea PICTURE "@D" SIZE 40,4  OF oDlg PIXEL COLOR CLR_BLACK When .f.
@ 050,010 SAY OemtoAnsi("Valor") OF oDlg PIXEL COLOR CLR_BLUE
@ 050,040 MSGET oValor VAR nValor PICTURE "@E 99,999,999.99" SIZE 40,4 OF oDlg PIXEL COLOR CLR_BLACK When .f.
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpca := 1,oDlg:End()},{||nOpca := 2,oDlg:End()}) CENTER

If nOpca == 1
	
	BEGIN TRANSACTION
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui da tabela de cheques devolvidos                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("LC2")
	DbSetOrder(1)
	dBaixa := ctod(space(8))
	IF DbSeek(xFilial("LC2")+SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_BCODOC+SE1->E1_NUM+SE1->E1_PARCELA)
		dBaixa := LC2->LC2_DATADE // armazena para localizar registro em negativados
		RecLock("LC2",.F.)
		dbdelete()
		WriteSx2("LC2") //Marca no SX2 um registro deletado
		MsUnlock()
	ENDIF
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui da tabela de negativacoes                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF !empty(dBaixa)
		DbSelectArea("LC3")
		DbSetOrder(1)
		IF DbSeek(xFilial("LC3")+cCgcSac+dtos(dBaixa))
			RecLock("LC3",.F.)
			dbdelete()
			MsUnlock()
			WriteSx2("LC3")
		ENDIF
	ENDIF
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui pagar da movimentacao bancaria                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SE5")
	dbSetOrder(7) //E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ
	If dbSeek(xFilial("SE5")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_CLIENTE+SE1->E1_LOJA)
		// Dados para atualizacao de saldo bancario
		dDataSaldo  := SE5->E5_DATA
		cBanco 		:= SE5->E5_BANCO
		cAgencia 	:= SE5->E5_AGENCIA
		cConta 		:= SE5->E5_CONTA
		While !Eof() .and. SE5->E5_FILIAL+SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO+SE5->E5_CLIFOR+SE5->E5_LOJA == ;
			xFilial("SE5")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_CLIENTE+SE1->E1_LOJA
			Reclock("SE5")
			dbDelete()
			WriteSx2("SE5") //Marca no SX2 um registro deletado
			MsUnlock()
			dbSkip()
		Enddo
	Endif
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Saldo bancario                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AtuSalBco(cbanco,cAgencia,cConta,dDataSaldo,nValor,"+")
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui titulo a receber                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SE1")
	RecLock("SE1",.F.)
	dbdelete()
	MsUnlock()
	WriteSx2("SE1") //Marca no SX2 um registro deletado
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Cadastro de cientes sacados                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SA1")
	DbSetOrder(1)
	DbSeek(xFilial("SA1")+cCodSac+cLojSac)
	RecLock("SA1",.f.)
	SA1->A1_CHQDEVO := SA1->A1_CHQDEVO-1
	SA1->A1_DTULCHQ := cTOd(SPACE(8))
	MsUnlock()
	
	
	END TRANSACTION
	DbSelectArea("SE1")
Endif

return




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CalcDias ³ Autor ³  Jose Choite Kita Jr  ³ Data ³ 10/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calculo de dias prorrogados                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Projeto Factoring                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function CalcDias()
IF dVencPro>dVencto
	nDias := dVencPro-SE1->E1_VENCORI
	oDias:refresh()
	return .T.
ELSE
	return .F.
ENDIF


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FACA09L  ³ Autor ³  Jose Choite Kita Jr  ³ Data ³ 10/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Legenda                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Projeto Factoring                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function FACA09L()
BrwLegenda("Cheques","Status",{	{"BR_VERDE",OemToAnsi("Titulo em Aberto")},;
{"BR_VERMELHO",OemToAnsi("Titulo Baixado")}} )
Return .T.



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ EnFaca09 ³ Autor ³ Jose Choite Kita Jr   ³ Data ³ 15/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Coloca a Enchoicebar na Tela                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*
Static Function EnFaca09(oDlg,bOk1,bCancel)
Local oBar, bSet6, bSet15, bSet24, lOk, oBtCan, oBtCotB, oBtImp, oBtVdaSim, oBtParc, oBtOK
Local lVolta :=.f.

DEFINE BUTTONBAR oBar SIZE 25,25 3D TOP OF oDlg
DEFINE BUTTON RESOURCE "S4WB008N" OF oBar GROUP ACTION Calculadora() TOOLTIP "Calculadora..."
DEFINE BUTTON RESOURCE "S4WB016N" OF oBar GROUP ACTION HelProg() TOOLTIP "Help de Programa..."
DEFINE BUTTON oBtImp  RESOURCE "IMPRESSAO" OF oBar ACTION (nopca:=0,ImpFACC03())  TOOLTIP "Impressão da Titulos em Aberto"
oBar:nGroups += 6


DEFINE BUTTON oBtnCan RESOURCE "CANCEL" OF oBar ACTION (lSai:=.t.,lLoop:=.F.,EVAL(bCancel)) TOOLTIP "Cancelar - <Ctrl-X>"

SETKEY(24,oBtnCan:bAction)

oDlg:bSet24:=oBtnCan:bAction
oBar:bRClicked:={||AllwaysTrue()}

RETURN
Return nil
*/

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Ana Paula N. Silva     ³ Data ³08/12/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados     ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
Local aRotina   := { { OemToAnsi("Pesquisar")  ,'AxPesqui'                       , 0, 1},;
	{ OemToAnsi("Visualiza")  ,'AxVisual'                       , 0, 2},;
	{ OemToAnsi("Prorrogacao"),'T_FACA09P'                     , 0, 4},;
	{ OemToAnsi("Est.Prorrogacao") ,'T_FACA09EP'                , 0, 4},;
	{ OemToAnsi("Devolucao")  ,'T_FACA09D'                      , 0, 4},;
	{ OemToAnsi("Est.Devolucao") ,'T_FACA09ED'                  , 0, 4},;
	{ OemToAnsi("Legenda"),'T_FACA09L', 0 , 5, 2, ,.F.} }
Return(aRotina)