#INCLUDE "MATA711.CH"
#INCLUDE "FIVEWIN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MATA711  ³ Autor ³ Ary Medeiros          ³ Data ³ 24/08/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ MRP                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Descri‡…o ³ PLANO DE MELHORIA CONTINUA                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ITEM PMC  ³ Responsavel              ³ Data         |BOPS:		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³      01  ³                          ³              |                  ³±±
±±³      02  ³Erike Yuri da Silva       ³10/04/2006    |00000096446       ³±±
±±³      03  ³                          ³              |                  ³±±
±±³      04  ³                          ³              |                  ³±±
±±³      05  ³                          ³              |                  ³±±
±±³      06  ³                          ³              |                  ³±±
±±³      07  ³                          ³              |                  ³±±
±±³      08  ³                          ³              |                  ³±±
±±³      09  ³                          ³              |                  ³±±
±±³      10  ³Erike Yuri da Silva       ³10/04/2006    |00000096446       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/	

Function MATA711

LOCAL oDlg,oEmp,oQual,oQual2,oUsado,nUsado,nQuantPer:="12",lPrazo,oChk1,nPrazoPag:="30",lPedido
LOCAL oOk := LoadBitmap( GetResources(), "LBOK")
LOCAL oNo := LoadBitmap( GetResources(), "LBNO")
LOCAL cVarQ := cVarQ2:="  "
Local cArqNtx:="",cArqNTX1:=""
LOCAL cSavAlias := Alias()
LOCAL nOk := 0, GetList := {}, nControle, cFile
Local i

Private lA710Fil := ExistBlock("A710FIL")
Private cA710Fil := ""
PRIVATE aSalIniOPC :={{}}
PRIVATE cSelPer :="",cSelPerSC :=""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ No. Inicial da Op a ser gerada.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cNumOpDig

Private cArqLog := "MRP.OCR"

Private aSav650 := Array(20)
Private lConsNPT
Private lConsTerc

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao utilizada para verificar a ultima versao do fonte        ³
//³ SIGACUSA.PRX aplicados no rpo do cliente, assim verificando     |
//| a necessidade de uma atualizacao nestes fontes. NAO REMOVER !!!	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF !(FindFunction("SIGACUSA_V") .and. SIGACUSA_V() >= 20060321)
	Final("Atualizar SIGACUSA.PRX !!!")
Endif

Pergunte("MTA650",.F.)
//Salvar variaveis existentes
aEval(aSav650, {|z, w| z := &("mv_par"+StrZero(w,2))})

lConsNPT  := (aSav650[14] == 1)
lConsTerc := !(aSav650[15] == 1)

fErase(cArqLog)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a permissao do programa em relacao aos modulos      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If AMIIn(04,10)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas na geracao de SCS aglutinadas por data  ³
	//³ de necessidade.                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PRIVATE aDataOPC1:={},aDataOPC7:={},aOPC1:={},aOPC7:={}
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pontos de entrada utilizados para geracao de OPs (MATA650)   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PRIVATE lMTA650I := (ExistBlock( "MTA650I" ) )
	PRIVATE lMT650C1 := (ExistBlock( "MT650C1" ) )
	PRIVATE lM650EmpT:= (ExistTemplate( "EMP650" ) )
	PRIVATE lM650Emp := (ExistBlock( "EMP650" ) )
	PRIVATE lMT710C1 := (ExistBlock( "MT710C1" ) )
	PRIVATE lMT710C7 := (ExistBlock( "MT710C7" ) )
	PRIVATE lMT710TL := (ExistBlock( "MT710TL" ) )

	PRIVATE cCadastro := OemToAnsi(STR0001)	//"MRP"
	PRIVATE nRegiao:=1,aTipo:={},cStrTipo,aGrupo:={},cStrGrupo,nIndex
	PRIVATE nTamTipo:=Len(SB1->B1_TIPO)
	PRIVATE nTamGrupo:=Len(SB1->B1_GRUPO)
	PRIVATE aPeriodos:={},aOpcoes[5][7],nNivel := 1,aEstrut:={},aDiversos:={}
	PRIVATE nOpcAnt,cArCod,cArTipo,nArQuant,dArDtNec,dArDtAcao,cArNivel
	PRIVATE nDiaSeg:= GETMV("MV_DIASEG")
	PRIVATE lGeraPI:= GETMV("MV_GERAPI")
	PRIVATE nTipo	:= 0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Variaveis utilizadas para salvar parametros                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PRIVATE nPar01,cAlmoxd,cAlmoxa,nPar02,nPar03,nPar04,nPar05,nPar06,dPar07,dPar08,nPar09,nPar10,nPar11
	PRIVATE lEmpenho,lGeraFirme,lApagaPrev,lConsSabDom,lConsSusp,lConsSacr,lCalcNivel


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a Tabela de Tipos                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Set Deleted ON
	dbSelectArea("SX5")
	dbSeek(xFilial("SX5")+"02")
	Do While (X5_filial == xFilial("SX5")) .AND. (X5_tabela == "02") .and. !Eof()
		cCapital := OemToAnsi(Capital(X5Descri()))
		AADD(aTipo,{.T.,SubStr(X5_chave,1,3)+cCapital})
		dbSkip()
	EndDo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a Tabela de Grupos                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SBM")
	dbSeek(xFilial("SBM"))
	Do While (BM_FILIAL == xFilial("SBM")) .AND. !Eof()
		cCapital := OemToAnsi(Capital(BM_DESC))
		AADD(aGrupo,{.T.,SubStr(BM_GRUPO,1,5)+" "+cCapital})
		dbSkip()
	EndDo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ MV_PAR01     ->  tipo de alocacao        1-p/ fim   2-p/inicio   ³
	//³ MV_PAR02     ->  Geracao de SC.          1-p/OPs    2-p/necess.  ³
	//³ MV_PAR03     ->  Geracao de OP PIS       1-p/OPs    2-p/necess.  ³
	//³ MV_PAR04     ->  Qtd. nossa poder 3§,    1-Subtrai  2-Ignora     ³
	//³ MV_PAR05     ->  Qtd. 3§ em nosso poder, 1-Soma     2-Ignora     ³
	//³ MV_PAR06     ->  Periodo p/Gerar OP/SC   1-Junto    2-Separado   ³
	//³ MV_PAR07     ->  PV/PMP De  Data                                 ³
	//³ MV_PAR08     ->  PV/PMP Ate Data                                 ³
	//³ MV_PAR09     ->  Inc. Num. OP            1- Item	2- Numero    ³
	//³ MV_PAR10     ->  Gera OPs Aglutinadas    1- Sim     2- Nao       ³
	//³ MV_PAR11     ->  OPs Aglutinadas Opcionais 1 - Separa PAI - Nao  ³
	//³ MV_PAR12     ->  Considera Empenhos OPs  1- Sim     2- Nao       ³
	//³ MV_PAR13     ->  De Local                1- Sim     2- Nao       ³
	//³ MV_PAR14     ->  Ate Local               1- Sim     2- Nao       ³
	//³ MV_PAR15     ->  Gera OPs / SCs          1- Firme   2- Prevista  ³
	//³ MV_PAR16     ->  Apaga OPs/SCs Previstas 1- Sim     2- Nao       ³
	//³ MV_PAR17     ->  Considera Sab.?Dom.?    1- Sim     2- Nao       ³
	//³ MV_PAR18     ->  Considera OPs Suspensas 1- Sim     2- Nao       ³
	//³ MV_PAR19     ->  Considera OPs Sacrament 1- Sim     2- Nao       ³
	//³ MV_PAR20     ->  Recalcula Niveis   ?    1- Sim     2- Nao       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	pergunte("MTA710",.F.)
	nPar01  := mv_par01
	nPar02  := mv_par02
	nPar03  := mv_par03
	nPar04  := mv_par04
	nPar05  := mv_par05
	nPar06  := mv_par06
	dPar07  := mv_par07
	dPar08  := mv_par08
	nPar09  := mv_par09
	nPar10  := mv_par10
	nPar11  := mv_par11
	lEmpenho:= mv_par12 == 1
	cAlmoxd := mv_par13
	cAlmoxa := mv_par14
	lGeraFirme:= mv_par15 == 1
	lApagaPrev:= mv_par16 == 1
	lConsSabDom:=mv_par17 == 1
	lConsSusp:=mv_par18 == 1
	lConsSacr:=mv_par19 == 1
	lCalcNivel:=mv_par20 == 1

	pergunte("MTA650",.F.)
	If Type('cAlmoxD') == 'C'
		mv_par03 := cAlmoxD
		mv_par04 := cAlmoxA
	EndIf
	
	If lMT710TL
		ExecBlock("MT710TL",.F.,.F.)
	EndIf

	DEFINE MSDIALOG oDlg TITLE cCadastro From 145,0 To 445,628 OF oMainWnd PIXEL
	@ 10,15 TO 129,115 LABEL OemToAnsi(STR0002) OF oDlg  PIXEL	//"Periodicidade do MRP"
	@ 25,20 RADIO oUsado VAR nUsado 3D SIZE 70,10 PROMPT  OemToAnsi(STR0003),;	//"Per¡odo Di rio"
		OemToAnsi(STR0004),;	//"Per¡odo Semanal"
		OemToAnsi(STR0005),;	//"Per¡odo Quinzenal"
		OemToAnsi(STR0006),;	//"Per¡odo Mensal"
		OemToAnsi(STR0007),;	//"Per¡odo Trimestral"
		OemToAnsi(STR0008),;	//"Per¡odo Semestral"
		OemToAnsi(STR0009) OF oDlg PIXEL	//"Per¡odos Diversos"
	@ 102,020 Say OemToAnsi(STR0010) SIZE 60,10 OF oDlg PIXEL	//"Quantidade de Per¡odos:"
	@ 102,085 MSGET nQuantPer Picture "99" SIZE 15,10 OF oDlg PIXEL
	@ 10,130 TO 47,300 LABEL "" OF oDlg PIXEL
	@ 18,135 CHECKBOX oChk1 VAR lPrazo PROMPT OemToAnsi(STR0011) SIZE 160, 10 OF oDlg PIXEL ;oChk1:oFont := oDlg:oFont	//"Utiliza o Prazo de Entrega para projetar o desembolso Financeiro"
	@ 32,135 Say OemToAnsi(STR0012) SIZE 70,10 OF oDlg PIXEL	//"Prazo M‚dio de Pagamento:"
	@ 32,205 MSGET nPrazoPag When IIf(LPRAZO,.T.,.F.) Picture "99" SIZE 15,10 OF oDlg PIXEL
	@ 50,130 TO 73,300 LABEL "" OF oDlg PIXEL
	@ 58,135 CHECKBOX oChk2 VAR lPedido PROMPT OemToAnsi(STR0013) SIZE 80, 10 OF oDlg PIXEL ;oChk2:oFont := oDlg:oFont	//"Considera Pedidos em Carteira"
	@ 79,130 LISTBOX oQual VAR cVarQ Fields HEADER "",OemToAnsi(STR0014)  SIZE 75,50 ON DBLCLICK (aTipo:=CA710Troca(oQual:nAt,aTipo),oQual:Refresh()) ON RIGHT CLICK ListBoxAll(nRow,nCol,@oQual,oOk,oNo,@aTipo) NOSCROLL OF oDlg PIXEL	//"Tipos de Material"
	oQual:SetArray(aTipo)
	oQual:bLine := { || {If(aTipo[oQual:nAt,1],oOk,oNo),aTipo[oQual:nAt,2]}}
	@ 79,225 LISTBOX oQual2 VAR cVarQ2 Fields HEADER "",OemToAnsi(STR0015)  SIZE 75,50 ON DBLCLICK (aGrupo:=CA710Troca(oQual2:nAt,aGrupo),oQual2:Refresh()) ON RIGHT CLICK ListBoxAll(nRow,nCol,@oQual2,oOk,oNo,@aGrupo) NOSCROLL OF oDlg  PIXEL	//"Grupos de Material"
	oQual2:SetArray(aGrupo)
	oQual2:bLine := { || {If(aGrupo[oQual2:nAt,1],oOk,oNo),aGrupo[oQual2:nAt,2]}}
	DEFINE SBUTTON FROM 137,196 TYPE 5 ACTION MTA711PERG() ENABLE OF oDlg
	DEFINE SBUTTON FROM 137,223 TYPE 1 ACTION (MTA711OK(@nOK,aTipo,aGrupo),IIf(nOk=1,oDlg:End(),)) ENABLE OF oDlg
	DEFINE SBUTTON FROM 137,250 TYPE 2 ACTION oDlg:End() ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTERED

	If nOk = 1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta condicao default da projecao                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For i:=1 to 7
			If nUsado = i
				aOpcoes[1][i] := "x"
			Else
				aOpcoes[1][i] := " "
			EndIf
		Next i
		aOpcoes[2][1] := Val(nQuantPer)  // Numero de Periodos
		IIf(lPrazo,aOpcoes[3][1] := "x",aOpcoes[3][1] := " ")   // Utiliza Prazo de Entrega para desembolso financeiro
		aOpcoes[4][1] := Val(nPrazoPag)  // Prazo Medio de pagamento
		IIf(lPedido,aOpcoes[5][1] := "x",aOpcoes[5][1] := " ")   // Considera Pedidos em Carteira

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Move aTipo para aStrTipo                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cStrTipo := Space(Len(SB1->B1_TIPO))+"|"
		FOR i:=1 TO LEN(aTipo)
			If aTipo[i,1]
				cStrTipo := cStrTipo+SubStr(aTipo[i,2],1,nTamTipo)+"|"
			EndIf
		Next i

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Move aGrupo para aStrGrupo                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cStrGrupo := Space(Len(SB1->B1_GRUPO))+"|"
		FOR i:=1 TO LEN(aGrupo)
			If aGrupo[i,1]
				cStrGrupo := cStrGrupo+SubStr(aGrupo[i,2],1,nTamGrupo)+"|"
			EndIf
		Next i

		If pergunte("MTA711",.T.)
			If mv_par01 == 1
				If nUsado = 7
					a710Diver()
				EndIf
				pergunte("MTA710",.F.)
				A710Projecao(@cArqNtx,@cArqNtx1)
				A710GravaOco()
				If !Empty(cArqNtx)
					dbSelectArea("SC2")
					RetIndex("SC2")
					dbClearFilter()
					Ferase(cArqNtx+OrdBagExt())
				EndIf
			Else
				pergunte("MTA710",.F.)
				A710Visual()
			EndIf
			If Select("SH5") != 0
				A710Browse()
				dbSelectArea("OPC")
				dbCloseArea()
				dbSelectArea("SH5")
				dbClearFilter()
				dbCloseArea()
				SHF->(dbCloseArea())
				If !Empty(cArqNtx1)
					dbSelectArea("SHC")
					RetIndex("SHC")
					dbClearFilter()
					Ferase(cArqNtx1+OrdBagExt())
				EndIf
			EndIf
			dbSelectArea(cSavAlias)
		EndIf
	Endif
	DeleteObject(oOk)
	DeleteObject(oNo)

EndIf


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³MTA711OK  ³ Autor ³Rodrigo de A. Sartorio ³ Data ³ 09/01/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Confirmacao antes de executar o MRP                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MTA711OK                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MTA711OK(nOK,aTipo,aGrupo)
LOCAL nAcho1,nAcho2
nAcho1:=Ascan(aTipo,{|x| x[1] == .T.})
nAcho2:=Ascan(aGrupo,{|x| x[1] == .T.})
If nAcho1 = 0 .Or. nAcho2 = 0
	Help(" ",1,"A710MENU")
	Return .F.
EndIf
Return IIf(MsgYesNo(OemToAnsi(STR0018),OemToAnsi(STR0019)),nOk:=1,nOk:=2)	//"Confirma o MRP ?"###"Aten‡„o"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MTA711PERG³ Autor ³ Rodrigo de A. Sartorio³ Data ³ 10/01/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada da funcao PERGUNTE                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA711                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MTA711PERG()
Pergunte("MTA710",.T.)
nPar01  := mv_par01
nPar02  := mv_par02
nPar03  := mv_par03
nPar04  := mv_par04
nPar05  := mv_par05
nPar06  := mv_par06
dPar07  := mv_par07
dPar08  := mv_par08
nPar09  := mv_par09
nPar10  := mv_par10
nPar11  := mv_par11
lEmpenho:= mv_par12 == 1
cAlmoxd := mv_par13
cAlmoxa := mv_par14
lGeraFirme:= mv_par15 == 1
lApagaPrev:= mv_par16 == 1
lConsSabDom:=mv_par17 == 1
lConsSusp:=mv_par18 == 1
lConsSacr:=mv_par19 == 1
RETURN NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ CA710Troca                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Autor     ³ Rodrigo de Almeida Sartorio              ³ Data ³ 09.01.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Troca marcador entre x e branco                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaPCP ú Advanced                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CA710Troca(nIt,aArray)
aArray[nIt,1] := !aArray[nIt,1]
Return aArray

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ A710Browse                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Autor     ³ Rodrigo de Almeida Sartorio              ³ Data ³ 12.01.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Monta Browse de Visualiza‡ao da Projecao de Estoque        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaPCP ú Advanced                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A710Browse()
LOCAL oDlg,i,nOpca,aCampos:={},oSel
LOCAL cTipo
LOCAL cCondSH5:=""
Local nTamPict:=PesqPict("SC2","C2_QUANT")
Local aColBut, nLinBut

dbSelectArea("SH5")
A710Necess()
DbGoTop()
If nTipo != 7 .And. (LastRec()-1) <= 0
	Help(" ",1,"A710NAOMOV")
	Return NIL
EndIf
cCondSH5 := "H5_PRODUTO != '"+Space(15)+"'"
Set Filter to &cCondSH5
DbGoTop()

nAt := At("9", nTamPict)
If nAt > 0
	nTamPict := SubStr(nTamPict, 1, nAt - 1) + "99999" + SubStr(nTamPict, nAt)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Redefinicao do aCampos para utilisar no MSSelect             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCampos := {{"H5_COD","",OemToAnsi(STR0095)},;  // "Produto"
	{"H5_TP","",OemtoAnsi(STR0096)},;   //   "Tipo"
	{"H5_LINE",""," "}}
For i := 1 to Len(aPeriodos)
	AADD(aCampos,{"H5_PER"+StrZero(i,2),"",DtoC(aPeriodos[i]),nTamPict})
Next i

oMainWnd:CoorsUpdate()
DEFINE MSDIALOG oDlg TITLE cCadastro From 0,0 To oMainWnd:nHeight - 160,oMainWnd:nWidth - 20 OF oMainWnd PIXEL
oSel := MsSelect():New("SH5",,,aCampos,,,{5,1,((oDlg:nBottom-6)/2) - 50,(oDlg:nRight-6) / 2})
*oSel:oBrowse:nFreeze := 3  // congelando estas colunas ocorre um "flicker" na tela
*oSel:oBrowse:nColPos := 1
aColBut := A710PosButton(oDlg, 6, 45)
nLinBut := (oDlg:nBottom/2)-35
@ nLinBut -7, aColBut[1] - 10 TO nLinBut + 15, aTail(aColBut) + 45 + 10 LABEL "" OF oDlg PIXEL
@ nLinBut, aColBut[1] BUTTON STR0020 ACTION IIf(A710Pesq(),oSel:oBrowse:Refresh(),Nil) SIZE 45,11 OF oDlg FONT oDlg:oFont PIXEL	//"&Pesquisar"
@ nLinBut, aColBut[2] BUTTON STR0021 ACTION A710BrVis(H5_PRODUTO,(oSel:oBrowse:nColPos)-3) SIZE 45, 11 OF oDlg FONT oDlg:oFont PIXEL	//"&Visualizar"
@ nLinBut, aColBut[3] BUTTON STR0022 ACTION A710Impr() SIZE 45, 11 OF oDlg FONT oDlg:oFont PIXEL	//"&Imprimir"
@ nLinBut, aColBut[4] BUTTON STR0097 ACTION A710ShowOCR() SIZE 45,11 OF oDlg FONT oDlg:oFont PIXEL	//"&Gerar OP/SC" //"Ocorrencias"
@ nLinBut, aColBut[5] BUTTON STR0023 ACTION A710Gera(@oSel) SIZE 45,11 OF oDlg FONT oDlg:oFont PIXEL	//"&Gerar OP/SC"
@ nLinBut, aColBut[6] BUTTON STR0024 ACTION oDlg:End() SIZE 45,11 OF oDlg FONT oDlg:oFont PIXEL	//"&Abandonar"
ACTIVATE MSDIALOG oDlg CENTERED
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ A710PosButton                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Autor     ³ Marcelo Antonio Iuspa                    ³ Data ³ 12.12.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Calcula coluna dos botoes                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaPCP ú Advanced                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710PosButton(oDlg, nQuant, nLarg)
Local aRet := {}
Local nTodos := (nQuant * (nLarg + 4))
Local nInicio := (oDlg:nWidth/4)-(nTodos/2)
Local x
For x := 1 to nQuant
	Aadd(aRet, nInicio + ((x - 1) * (nLarg + 4)))
Next
Return(aRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ A710Gera                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Autor     ³ Rodrigo de Almeida Sartorio              ³ Data ³ 12.01.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Gera OP/SC de acordo com o Periodo Selecionado    o        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaPCP ú Advanced                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static FUNCTION A710Gera(oSel)
LOCAL oDLg,nOpca:=1,lOpGerada:=.F.

DEFINE MSDIALOG oDlg TITLE STR0019 From 145,70 To 450,500 OF oMainWnd PIXEL	//"Aten‡„o"
@ 10,15 TO 100,200 LABEL "" OF oDlg  PIXEL
@ 25,025 Say OemToAnsi(STR0025) SIZE 170,10 OF oDlg PIXEL	//"Esta Rotina ir  gerar as Ordens de Produ‡„o e as Solicita‡”es de"
@ 35,025 Say OemToAnsi(STR0026) SIZE 170,10 OF oDlg PIXEL	//"Compra necess rias para atender o c lculo do MRP."
@ 45,025 Say OemToAnsi(STR0027) SIZE 170,10 OF oDlg PIXEL	//"Certifique-se de que realmente os c lculos das necessidades est„o"
@ 55,025 Say OemToAnsi(STR0028) SIZE 170,10 OF oDlg PIXEL	//"corretos antes de gerar estes documentos nos Arquivos."
@ 65,025 Say OemToAnsi(STR0029) SIZE 170,10 OF oDlg PIXEL	//"Os per¡odos para gera‡„o podem ser escolhidos atrav‚s do bot„o de"
@ 75,025 Say OemToAnsi(STR0030) SIZE 150,10 OF oDlg PIXEL	//"parƒmetros."
@ 85,025 Say OemToAnsi(STR0031) SIZE 150,10 OF oDlg PIXEL	//"Confirma Gera‡„o de OPS e SCS ?"
If nPar06 == 2
	DEFINE SBUTTON FROM 110,073 TYPE 5 ACTION cSelPerSC:=A710SelPer(cSelPerSC,STR0032) ENABLE OF oDlg PIXEL	//"SC's"
	DEFINE SBUTTON FROM 110,100 TYPE 5 ACTION cSelPer:=A710SelPer(cSelPer,STR0033) ENABLE OF oDlg PIXEL	//"OP's"
Else
	DEFINE SBUTTON FROM 110,100 TYPE 5 ACTION cSelPerSc:=cSelPer:=A710SelPer(cSelPer,STR0032+"/"+STR0033) ENABLE OF oDlg PIXEL	//"SC's"###"OP's"
EndIf
DEFINE SBUTTON FROM 110,127 TYPE 1 Action (nOpca:=2,oDlg:End()) ENABLE OF oDlg PIXEL
DEFINE SBUTTON FROM 110,154 TYPE 2 ACTION oDlg:End() ENABLE OF oDlg PIXEL
ACTIVATE MSDIALOG oDlg

If nOpca == 2
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Emite OP's e SC's para as Previsoes de Vendas  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Processa({|lEnd| A710OPSC(@lOPGerada)},STR0034,OemToAnsi(STR0035),.F.)	//"Emite OP's e SC's"###"Emitindo OP's e SC's para as previsoes de Venda ..."
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponto de Entrada apos criacao de OPs/SCs       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (ExistBlock("MTA710OPSC"))
		ExecBlock("MTA710OPSC",.F.,.F.)
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Recalculo da Projecao                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Processa({|lEnd| MA710ReCal(.T.)},STR0036,OemToAnsi(STR0037),.F.)	//"Proje‡„o de Necessidades"###"Calculando Necessidades ..."
EndIf
oSel:oBrowse:Refresh()
oSel:oBrowse:Gotop()
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ A710Impr                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Autor     ³ Rodrigo de Almeida Sartorio              ³ Data ³ 12.01.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Funcao que chama impressao do Relatorio da Projecao        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaPCP ú Advanced                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static FUNCTION A710Impr()
LOCAL nReg,cAlia,nOrd
nReg   := SH5->(Recno())
cAlia  := Alias()
nOrd   := SH5->(IndexOrd())
Matr881(.T.)
dbSelectArea(cAlia)
SH5->(dbGoto(nReg))
SH5->(dbSetOrder(nOrd))

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ A710SelPer                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Autor     ³ Rodrigo de Almeida Sartorio              ³ Data ³ 12.01.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Seleciona periodo para geracao de OPs/SCs                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaPCP ú Advanced                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A710SelPer(cPer,cTitulo)
Local aPer:={},oQual,nOpca:=1
Local i,cSelPer
LOCAL oOk := LoadBitmap( GetResources(), "LBOK")
LOCAL oNo := LoadBitmap( GetResources(), "LBNO")
LOCAL cVarQ := cVarQ2:="  ", oDlg,cTitle:=OemToAnsi(STR0038+cTitulo)	//"Periodos para gera‡„o de "

cNumOpDig := Space(Len("SC2->C2_NUM"))

For i:=1 to Len(aPeriodos)
	AADD(aPer,{If(Substr(cPer,i,1)=="û",.T.,.F.),DTOC(aPeriodos[i])})
Next

DEFINE MSDIALOG oDlg TITLE cTitle From 130,70 To 400,360 OF oMainWnd PIXEL
@ 10,13 TO 90,122 LABEL "" OF oDlg  PIXEL
@ 20,18 LISTBOX oQual VAR cVarQ Fields HEADER "",cTitle SIZE 100,62 ON DBLCLICK (aPer:=CA710Troca(oQual:nAt,aPer),oQual:Refresh()) NOSCROLL OF oDlg PIXEL
oQual:SetArray(aPer)
oQual:bLine := { || {If(aPer[oQual:nAt,1],oOk,oNo),aPer[oQual:nAt,2]}}

@ 098,090 MSGET cNumOpDig SIZE 50,09 OF oDlg PIXEL
@ 098,005 Say OemtoAnsi(STR0094) SIZE 100,7 OF oDlg PIXEL	//"Numero Inicial da OP a ser gerada: "

DEFINE SBUTTON FROM 115,042 TYPE 1 Action (nOpca:=2,oDlg:End()) ENABLE OF oDlg PIXEL
DEFINE SBUTTON FROM 115,069 TYPE 2 ACTION oDlg:End() ENABLE OF oDlg PIXEL

ACTIVATE MSDIALOG oDlg

If Empty(cNumOpDig)
	cNumOpDig := GetNumSc2()
EndIf
If nOpca = 2
	For i:=1 to Len(aPer)
		If aPer[i][1]
			If i == 1
				cSelPer :="û"
			Else
				cSelPer :=cSelPer+"û"
			EndIf
		Else
			If i == 1
				cSelPer :=" "
			Else
				cSelPer :=cSelPer+" "
			EndIf
		EndIf
	Next i
	Return cSelPer
Else
	Return cPer
EndIf

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³  A710BrVis ³ Autor ³Rodrigo de A.Sartorio³ Data ³ 31/01/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Visualisa dados do produto                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A710BrVis(ExpC1,ExpN1)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 := produto a ser visualisado                         ³±±
±±³          ³ ExpN1 := numero da posicao do array aPeriodos              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA711                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A710BrVis(cProduto,nCol)
Local cAlias := Alias(),nSaldo:=0, oDlg

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao utilizada para verificar a ultima versao dos fontes      ³
//³ SIGACUS.PRW, SIGACUSA.PRX e SIGACUSB.PRX, aplicados no rpo do   |
//| cliente, assim verificando a necessidade de uma atualizacao     |
//| nestes fontes. NAO REMOVER !!!							        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF !(FindFunction("SIGACUS_V") .and. SIGACUS_V() >= 20050512)
	Aviso("Atencao","Atualizar patch do programa SIGACUS.PRW !!!",{"Ok"})
	Return
EndIf
IF !(FindFunction("SIGACUSA_V") .and. SIGACUSA_V() >= 20050512)
	Aviso("Atencao","Atualizar patch do programa SIGACUSA.PRX !!!",{"Ok"})
	Return
EndIf
IF !(FindFunction("SIGACUSB_V") .and. SIGACUSB_V() >= 20050512)
	Aviso("Atencao","Atualizar patch do programa SIGACUSB.PRX !!!",{"Ok"})
	Return
EndIf

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³Garante posicionamento na primeira coluna caso nao clique em nenhuma³
// ³coluna especifica                                                   ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nCol:=Max(1,nCol)

dbSelectArea("SB1")
dbSeek(xFilial("SB1")+cProduto)
dbSelectArea("SB2")
If dbSeek(xFilial("SB2")+cProduto)
	While B2_FILIAL+B2_COD = xFilial("SB2")+cProduto .and. !Eof()
		nSaldo += B2_QATU
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Considera quantidade nossa em poder de 3§   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nPar04 == 1
			nSaldo += B2_QNPT
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Considera quantidade de 3§ em nosso poder   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nPar05 == 1
			nSaldo -= B2_QTNP
		EndIf
		DbSkip()
	End
EndIf
DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0039) From 150,50 To 365,450 OF oMainWnd PIXEL	//"Visualizar"
@ 10,15 TO 87,190 LABEL "" OF oDlg  PIXEL
@ 20,20 Say OemToAnsi(STR0040) OF oDlg PIXEL	//"Descri‡„o:"
@ 20,47 Say Substr(SB1->B1_DESC,1,30) SIZE 133,10 OF oDlg PIXEL
@ 30,20 Say OemToAnsi(STR0041) OF oDlg PIXEL	//"UM:"
@ 30,33 Say SB1->B1_UM OF oDlg PIXEL
@ 30,46 Say OemToAnsi(STR0042) OF oDlg PIXEL	//"Grupo:"
@ 30,64 Say SB1->B1_GRUPO OF oDlg PIXEL
@ 30,84 Say OemToAnsi(STR0043) OF oDlg PIXEL	//"Alternativo:"
@ 30,114 Say SB1->B1_ALTER SIZE 65,10 OF oDlg PIXEL
@ 40,20 Say OemToAnsi(STR0044) OF oDlg PIXEL	//"Saldo:"
@ 40,37 Say Str(nSaldo,11,2) SIZE 50,10 OF oDlg PIXEL
@ 40,84 Say OemToAnsi(STR0045) SIZE 80,10 OF oDlg PIXEL	//"Ponto de Pedido:"
@ 40,127 Say Str(RetFldProd(SB1->B1_COD,"B1_EMIN"),11,2) SIZE 50,10 OF oDlg PIXEL
@ 50,20 Say OemToAnsi(STR0046) OF oDlg PIXEL	//"Estoque de Seguran‡a:"
@ 50,77 Say Str( CalcEstSeg( RetFldProd(SB1->B1_COD,"B1_ESTFOR") ),11,2) SIZE 50,10 OF oDlg PIXEL
@ 50,113 Say OemToAnsi(STR0047) SIZE 60,10 OF oDlg PIXEL	//"Prazo de Entrega:"
@ 50,155 Say Str((CalcPrazo(SB1->B1_COD,RetFldProd(SB1->B1_COD,"B1_LE"))),7,0) SIZE 20,10 OF oDlg PIXEL
@ 50,175 Say "D"  OF oDlg PIXEL // Dias
@ 60,20 Say OemToAnsi(STR0048) OF oDlg PIXEL	//"Lote Econ“mico:"
@ 60,62 Say Str(RetFldProd(SB1->B1_COD,"B1_LE"),11,2) OF oDlg PIXEL
@ 60,113 Say OemToAnsi(STR0049) SIZE 40,10 OF oDlg PIXEL	//"Lote M¡nimo:"
@ 60,145 Say Str(RetFldProd(SB1->B1_COD,"B1_LM"),11,2) SIZE 40,10 OF oDlg PIXEL
@ 70,20 Say OemToAnsi(STR0050) OF oDlg PIXEL	//"Tolerƒncia:"
@ 70,46 Say Str(RetFldProd(SB1->B1_COD,"B1_TOLER"),7,0)+" %" OF oDlg PIXEL
@ 70,75 Say OemToAnsi(STR0051) SIZE 80,10 OF oDlg PIXEL	//"Dt. Limite Compra/Produ‡„o:"
@ 70,150 Say (aPeriodos[If(nCol>Len(aPeriodos),Len(aPeriodos),nCol)])-CalcPrazo(SB1->B1_COD,RetFldProd(SB1->B1_COD,"B1_LE")) SIZE 30,10 OF oDlg PIXEL
DEFINE SBUTTON FROM 95,160 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg
ACTIVATE MSDIALOG oDlg

dbSelectArea(cAlias)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A710Pesq ³ Autor ³Rodrigo de A. Sartorio ³ Data ³ 02/02/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pesquisa por um determinado produto                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A710Pesq
Local cPesq := Space(Len(H5_PRODUTO))
Local lRet , cAlias := Alias(),oDlg,lCancel:=.F.

DEFINE MSDIALOG oDlg TITLE STR0052 From 145,0 To 270,400 OF oMainWnd PIXEL	//"Pesquisar"
@ 10,15 TO 40,185 LABEL STR0053 OF oDlg PIXEL	//"Produto a Localizar "
@ 20,20 MSGET cPesq F3 "SB1" Picture "@!" OF oDlg PIXEL
DEFINE SBUTTON FROM 50,131 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg
DEFINE SBUTTON FROM 50,158 TYPE 2 ACTION (oDlg:End(),lCancel:=.T.) ENABLE OF oDlg
ACTIVATE MSDIALOG oDlg

If !lCancel
	If !Empty(cPesq)
		cPesq := AllTrim(Upper(cPesq))
		nRec := Recno()
		dbSeek(cPesq)
		If !Found()
			go nRec
			lRet := .F.
		Else
			lRet := .T.
		EndIf
	Else
		lRet := .F.
	EndIf
Else
	lRet:=.F.
EndIf
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ A710PerDiv                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Autor     ³ Rodrigo de Almeida Sartorio              ³ Data ³ 26.07.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Seleciona periodos qdo. projecao por periodos variaveis.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaPCP ú Advanced                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A710PerDiv()
Local oQual,nOpca:=1
Local cVarQ :="  ", oDlg,cTitle:=OemToAnsi(STR0054)	//"Sele‡„o de Per¡odos Vari veis"
Local oGet
Local aBack:=AClone(aDiversos)

DEFINE MSDIALOG oDlg TITLE cTitle From 145,70 To 350,340 OF oMainWnd PIXEL
@ 10,13 TO 80,122 LABEL "" OF oDlg  PIXEL
@ 20,18 LISTBOX oQual VAR cVarQ Fields HEADER OemToAnsi(STR0055) SIZE 45,55 NOSCROLL ON DBLCLICK oGet:SetFocus() OF oDlg PIXEL	//"Per¡odos"
@ 30,70 Say OemToAnsi(STR0056) SIZE 25,10 OF oDlg PIXEL	//"Data:"
oQual:SetArray(aDiversos)
oQual:bLine := { || {aDiversos[oQual:nAt]} }
@ 40,70 MSGET oGet VAR aDiversos[oQual:nAt] Picture "99/99/99" + If(__SetCentury(),"99","") Valid a710VDiver(oQual:nAT,aDiversos[oQual:nAt],@oQual,@oGet) SIZE 40,10 OF oDlg PIXEL
DEFINE SBUTTON FROM 86,042 TYPE 1 ACTION (nOpca:=2,oDlg:End()) ENABLE OF oDlg PIXEL
DEFINE SBUTTON FROM 86,069 TYPE 2 ACTION oDlg:End() ENABLE OF oDlg PIXEL
ACTIVATE MSDIALOG oDlg

If nOpca = 1
	aDiversos:={}
	aDiversos:=ACLONE(aBack)
EndIf
Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A710Diver  ³ Autor ³ Rosane Luciane Chene³ Data ³ 03/07/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Seleciona Periodos para opcao de apresentacao diversos     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA711                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A710Diver()
LOCAL nTamArray := Len(aDiversos)
LOCAL dInicio   := dDataBase
Local nI

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se ainda nao foi criado o Array   ³
//³ com as datas, ou se o numero de dias foi   ³
//³ alterado. Se nao foi criado sugere as datas³
//³ com a opcao de diario                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aDiversos) == 0 .Or. aOpcoes[2][1] != Len(aDiversos)
	If aOpcoes[2][1] > Len(aDiversos)
		If Len(aDiversos) == 0
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ O inicio do array e'a database             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dInicio := CTOD(DTOC(dDataBase),"ddmmyy")
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Caso tenha sido aumentado o numero de dias ³
			//³ ele mantem os dados que ja existiam e cria ³
			//³ os novos dias a partir da ultima data do   ³
			//³ array                                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dInicio := cTod(aDiversos[Len(aDiversos)],"ddmmyy")
		EndIf
		For nI := 1 to (aOpcoes[2][1] - nTamArray)
			AADD(aDiversos,dToc(dInicio))
			dInicio ++
			While !lConsSabDom .And. ( DOW(dInicio) == 1 .or. DOW(dInicio) == 7 )
				dInicio++
			End
		Next
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso tenha sido diminuido o numero de dias ³
		//³ apaga os dias a mais (do fim para o comeco)³
		//³ e mantem os dados digitados                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nI:=Len(aDiversos) to (aOpcoes[2][1]+1) Step -1
			aDel(aDiversos,nI)
			Asize(aDiversos,nTamArray-1)
			nTamArray:=Len(aDiversos)
		Next
	EndIf
EndIf
A710PerDiv()
Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A710VDiver ³ Autor ³ Rosane Luciane Chene³ Data ³ 03/07/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao da digitacao do periodo                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ nOpt      = numero da linha que esta sendo editada         ³±±
±±³          ³ cDiversos = conteudo do array antes do get                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA711                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A710VDiver(nOpt,cDiversos,oQual,oGet)
Local lRet:=.T.
Local ni

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao permite que o usuario digite uma data  ³
//³ que seja sabado ou domingo                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lConsSabDom .And. DOW(cTod(aDiversos[nOpt],"ddmmyy")) == 1 .Or. DOW(cTod(aDiversos[nOpt],"ddmmyy")) == 7
	aDiversos[nOpt]:=cDiversos
	lRet := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao permite que o usuario digite uma data  ³
//³ menor  ou igual a anterior,enviando um help³
//³ e retornando ao valor anterior.            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpt != 1
	If cTod(aDiversos[nOpt],"ddmmyy") <= cTod(aDiversos[nOpt - 1],"ddmmyy")
		aDiversos[nOpt]:=cDiversos
		lRet := .F.
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a data alterada e' maior ou    ³
//³ igual a proxima e refaz as datas a partir  ³
//³ da data digitada ate o fim. So nao entra   ³
//³ nesta opcao quando a data alterada for a   ³
//³ ultima                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpt < Len(aDiversos)
	If cTod(aDiversos[nOpt + 1],"ddmmyy") <= cTod(aDiversos[nOpt],"ddmmyy")
		dInicio:= cTod(aDiversos[nOpt],"ddmmyy")
		For nI:=nOpt+1 to Len(aDiversos)
			dInicio ++
			While !lConsSabDom .And. ( DOW(dInicio) == 1 .or. DOW(dInicio) == 7 )
				dInicio++
			End
			aDiversos[ni] := dToc(dInicio)
		Next
	EndIf
EndIf

If lRet
	oQual:SetArray(aDiversos)
	oQual:Refresh()
	oQual:SetFocus()
Else
	oGet:SetFocus()
	oGet:Refresh()
EndIf

Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A710Projecao³ Autor ³ Ary Medeiros        ³ Data ³ 25/08/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina principal do MRP                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA711                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710Projecao(cArqNtx,cArqNtx1)
Local aStru:={}, i, dInicio, cArquivo,cArquivo3,cFileOpc
Local cDrvSH5
Local aTam:=TamSX3("C2_OPC")
Local aTamOP:=TamSX3("C2_QUANT")
Local nY2T := If(__SetCentury(),2,0)
Local nPosAno, nTamAno, cForAno

If __SetCentury()
	nPosAno := 1
	nTamAno := 4
	cForAno := "ddmmyyyy"
Else
	nPosAno := 3
	nTamAno := 2
	cForAno := "ddmmyy"
Endif

#IFDEF WNTX
	cDrvSh5 := "DBFNTX"
#ENDIF
#IFDEF WCDX
	cDrvSh5 := "DBFCDX"
#ENDIF
#IFDEF WAXS
	cDrvSh5 := "DBFCDXAX"
#ENDIF
#IFDEF WCODEBASE
	cDrvSh5 := "DBFCDXTTS"
#ENDIF


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta arquivo de Opcionais                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX2")
dbSeek("SH")
cFileOpc := RetArq(cDrvSH5,AllTrim(X2_PATH)+"OPC"+Substr(cNumEmp,1,2)+"0",.t.)
If MSFile(cFileOpc,,cDrvSh5)
	dbUseArea( .T.,cDrvSh5, cFileOpc,"OPC",If(.F. .OR. .T., !.T., NIL),.F.)
	If !Used()
		Help(" ",1,"OPCEmUso")
		Return nil
	EndIf
	DbCloseArea()
	FErase(cFileOpc)
	FErase(FileNoExt(cFileOpc)+"1"+OrdBagExt())
	FErase(FileNoExt(cFileOpc)+"2"+OrdBagExt())
	FErase(FileNoExt(cFileOpc)+"3"+OrdBagExt())
EndIf

AADD(aStru,{"PERIODO","C",2,0})			// Periodo da Projecao
AADD(aStru,{"PRODUTO","C",15,0})			// Produto
AADD(aStru,{"PRODPAI","C",15,0})			// Produto Pai
AADD(aStru,{"OPCIONAL","C",aTam[1],0})	// Opcional
AADD(aStru,{"QUANTIDADE","N",aTamOP[1]+2,aTamOP[2]})		// Quantidade

DbCreate(cFileOpc,aStru,__LocalDriver)
dbUseArea( .T.,cDrvSH5, cFileOpc, "OPC", If(.F. .OR. .T., !.T., NIL), .F. )
IndRegua("OPC",FileNoExt(cFileOpc)+"1","PERIODO+PRODUTO+OPCIONAL+PRODPAI",,,STR0057)	//"Selecionando Registros..."
IndRegua("OPC",FileNoExt(cFileOpc)+"2","PERIODO+PRODPAI+PRODUTO+OPCIONAL",,,STR0057)	//"Selecionando Registros..."
IndRegua("OPC",FileNoExt(cFileOpc)+"3","PERIODO+PRODUTO",,,STR0057)					//"Selecionando Registros..."
dbClearIndex()
dbSetIndex( FileNoExt(cFileOpc)+"1"+OrdBagExt() )
dbSetIndex( FileNoExt(cFileOpc)+"2"+OrdBagExt() )
dbSetIndex( FileNoExt(cFileOpc)+"3"+OrdBagExt() )
dbSetOrder(1)

aPeriodos := {}
dbSelectArea("SX2")
dbSeek("SH")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta arquivo principal da projecao                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArquivo := REtArq(cDrvSH5,AllTrim(X2_PATH)+"SH5"+Substr(cNumEmp,1,2)+"0",.t.)
If MSFile(cArquivo,,cDrvSh5)
	dbUseArea( .T.,cDrvSh5, cArquivo, "SH5", If(.F. .OR. .T., !.T., NIL), .F. )
	If !Used()
		Help(" ",1,"SH5EmUso")
		Return nil
	EndIf
	DbCloseArea()
	FErase(cArquivo)
	FErase(FileNoExt(cArquivo)+"1"+OrdBagExt())
	FErase(FileNoExt(cArquivo)+"2"+OrdBagExt())
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta estrutura do arquivo e define limites para os periodos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For i:= 1 to 7
	If aOpcoes[1][i] = "x"
		nTipo := i
	EndIf
Next i
AADD(aStru ,{"H5_PRODUTO","C",15,0})
AADD(aStru ,{"H5_ORDEM"  ,"C", 1,0})
AADD(aStru ,{"H5_TIPO"   ,"C", 2,0})
AADD(aStru ,{"H5_LINE"   ,"C",11,0}) // Campo criado para browse no FiveWin e refere-se a coluna do tipo de quantidade(entrada,saida...)
AADD(aStru ,{"H5_COD"    ,"C",15,0}) // Campo criado para browse no FiveWin e refere-se ao codigo do produto
AADD(aStru ,{"H5_TP"     ,"C",2,0})  // Campo criado para browse no FiveWin e refere-se ao tipo do produto

dInicio := dDataBase
If (nTipo == 2)                         // Semanal
	While Dow(dInicio)!=2
		dInicio--
	end
ElseIf (nTipo == 3) .or. (nTipo=4)      // Quinzenal ou Mensal
	dInicio:= CtoD("01"+Substr(Dtoc(dInicio),3,6+nY2T),cForAno)
ElseIf (nTipo == 5)                     // Trimestral
	If Month(dInicio) < 4
		dInicio := CtoD("01/01/"+Substr(DtoC(dInicio),7+nY2T,2),cForAno)
	ElseIf (Month(dInicio) >= 4) .and. (Month(dInicio) < 7)
		dInicio := CtoD("01/04/"+Substr(DtoC(dInicio),7+nY2T,2),cForAno)
	ElseIf (Month(dInicio) >= 7) .and. (Month(dInicio) < 10)
		dInicio := CtoD("01/07/"+Substr(DtoC(dInicio),7+nY2T,2),cForAno)
	ElseIf (Month(dInicio) >=10)
		dInicio := CtoD("01/10/"+Substr(DtoC(dInicio),7+nY2T,2),cForAno)
	EndIf
ElseIf (nTipo == 6)                     // Semestral
	If Month(dInicio) <= 6
		dInicio := CtoD("01/01/"+Substr(DtoC(dInicio),7+nY2T,2),cForAno)
	Else
		dInicio := CtoD("01/07/"+Substr(DtoC(dInicio),7+nY2T,2),cForAno)
	EndIf
EndIf
If nTipo != 7
	For i := 1 to aOpcoes[2][1]
		AADD(aStru,{"H5_PER"+StrZero(i,2),"N",aTamOP[1]+2,aTamOP[2]})
		AADD(aPeriodos,dInicio)
		If nTipo == 1
			dInicio ++
			While !lConsSabDom .And. ( DOW(dInicio) == 1 .or. DOW(dInicio) == 7 )
				dInicio++
			end
		ElseIf nTipo == 2
			dInicio+=7
		ElseIf nTipo == 3
			dInicio := CtoD(If(Substr(DtoC(dInicio),1,2)="01","15"+Substr(DtoC(dInicio),3),;
				"01/"+If(Month(dInicio)+1<=12,StrZero(Month(dInicio)+1,2)+"/"+;
				SubStr(DtoC(dInicio),7),"01/"+Substr(Str(Year(dInicio)+1,4),nPosAno,nTamAno))),cForAno)
		ElseIf nTipo == 4
			dInicio := CtoD("01/"+If(Month(dInicio)+1<=12,StrZero(Month(dInicio)+1,2)+;
				"/"+Substr(Str(Year(dInicio),4),nPosAno,nTamAno),"01/"+Substr(Str(Year(dInicio)+1,4),nPosAno,nTamAno)),cForAno)
		ElseIf nTipo == 5
			dInicio := CtoD("01/"+If(Month(dInicio)+3<=12,StrZero(Month(dInicio)+3,2)+;
				"/"+Substr(Str(Year(dInicio),4),nPosAno,nTamAno),"01/"+Substr(Str(Year(dInicio)+1,4),nPosAno,nTamAno)),cForAno)
		ElseIf nTipo == 6
			dInicio := CtoD("01/"+If(Month(dInicio)+6<=12,StrZero(Month(dInicio)+6,2)+;
				"/"+Substr(Str(Year(dInicio),4),nPosAno,nTamAno),"01/"+Substr(Str(Year(dInicio)+1,4),nPosAno,nTamAno)),cForAno)
		EndIf
	Next i
Else
	For i:=1 to Len(aDiversos)
		AADD(aPeriodos,CTOD(aDiversos[i],cForAno) )
		AADD(aStru,{"H5_PER"+StrZero(i,2),"N",aTamOP[1]+2,aTamOP[2]})
	Next
EndIf

AADD(aStru ,{"H5_NIVEL","C", 2,0})
AADD(aStru ,{"H5_DTINI","D", 8,0})
AADD(aStru ,{"H5_TIPOPER","N", 1,0})
DbCreate(cArquivo,aStru,__LocalDriver)
dbUseArea( .T.,cDrvSH5, cArquivo, "SH5", If(.F. .OR. .T., !.T., NIL), .F. )
IndRegua("SH5",FileNoExt(cArquivo)+"1","H5_PRODUTO+H5_ORDEM",,,STR0057)	//"Selecionando Registros..."
IndRegua("SH5",FileNoExt(cArquivo)+"2","H5_NIVEL+H5_PRODUTO+H5_ORDEM",,,STR0057)	//"Selecionando Registros..."
dbClearIndex()
dbSetIndex( FileNoExt(cArquivo)+"1"+OrdBagExt())
dbSetIndex( FileNoExt(cArquivo)+"2"+OrdBagExt())

cSelPer:=cSelPerSC:=Replicate("û",Len(aPeriodos))

A710OpenNec(.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga OPs/SCs/AEs previstas                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lApagaPrev
	Processa({|lEnd| MTApagaPre()})
EndIf

If nPar01 == 2
	HELP(" ",1,"A710CONSID")
	CriaTr2()
	aStru:={}
	AADD(aStru ,{"T3_PRODUTO","C",15,0})
	AADD(aStru ,{"T3_PERIODO","C",2,0})
	AADD(aStru ,{"T3_QTDE","N",18,5})
	cArquivo3 := CriaTrab(aStru,.T.)
	Use &cArquivo3 Alias TR3 Exclusive New Via __LocalDriver
	IndRegua("TR3",cArquivo3,"T3_PRODUTO+T3_PERIODO",,,STR0057)	//"Selecionando Registros..."
	Processa({|lEnd| A710SalIni()},STR0062,OemToAnsi(STR0063),.F.)	//"Proje‡„o de Saldos Iniciais"###"Analisando Saldos Iniciais ..."
	Processa({|lEnd| A710ProjSC()},STR0058,OemToAnsi(STR0059),.F.)	//"Proje‡„o de SCs"###"Analisando SCs ..."
	Processa({|lEnd| A710ProjPC()},STR0060,OemToAnsi(STR0061),.F.)	//"Proje‡„o de Pedidos de Compra"###"Analisando Pedidos de Compra ..."
	Processa({|lEnd| A710OPPMP(@cArqNtx,@cArqNtx1)} ,STR0064,OemToAnsi(STR0065),.F.)	//"Proje‡„o do Plano Mestre de Produ‡„o"###"Analisando Plano Mestre de Producao ..."
	Processa({|lEnd| A710CalNes()},STR0036,OemToAnsi(STR0037),.F.)	//"Proje‡„o de Necessidades"###"Calculando Necessidades ..."
	Processa({|lEnd| MA710ReCal(.F.)},STR0066,OemToAnsi(STR0067),.F.)	//"Recalculo de Necessidades"###"Recalculando Necessidades ..."
	dbSelectArea("TR2")
	dbCloseArea()
	Ferase(cArquivo + GetDBExtension())
	Ferase(cArquivo + OrdBagExt())
	dbSelectArea("TR3")
	dbCloseArea()
	Ferase(Trim(cArquivo3) + GetDBExtension())
	Ferase(Trim(cArquivo3) + OrdBagExt())
Else
	Processa({|lEnd| A710SalIni()},STR0062,OemToAnsi(STR0063),.F.)	//"Proje‡„o de Saldos Iniciais"###"Analisando Saldos Iniciais ..."
	Processa({|lEnd| A710ProjOP()},STR0068,OemToAnsi(STR0069),.F.)	//"Proje‡„o de OPs"###"Analisando OPs ..."
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se considera Pedidos de Venda                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aOpcoes[5][1]= "x"
		Processa({|lEnd| A710ProjPed()},STR0070,OemToAnsi(STR0071),.F.)	//"Proje‡„o de Pedidos de Venda"###"Analisando Pedidos de Venda ..."
	EndIf
	Processa({|lEnd| A710ProjPV()},STR0072,OemToAnsi(STR0073),.F.)	//"Proje‡„o de Previs”es de Venda"###"Analisando Previsoes de Venda ..."
	Processa({|lEnd| A710ProjSC()},STR0074,OemToAnsi(STR0075),.F.) //"Proje‡„o de Solicita‡”es de Compra"###"Analisando Solicitacoes de Compra ..."
	Processa({|lEnd| A710ProjPC()},STR0076,OemToAnsi(STR0077),.F.)	//"Proje‡„o de Pedidos de Compra"###"Analisando Pedidos de Compra ..."
	Processa({|lEnd| A710ProjEmp()},STR0078,OemToAnsi(STR0079),.F.)	//"Proje‡„o de Empenhos"###"Analisando Empenhos ..."
	Processa({|lEnd| A710CalNes()},STR0036,OemToAnsi(STR0037),.F.)	//"Proje‡„o de Necessidades"###"Calculando Necessidades ..."
	Processa({|lEnd| MA710ReCal(.F.)},STR0066,OemToAnsi(STR0067),.F.)	//"Recalculo de Necessidades"###"Recalculando Necessidades ..."
EndIf

dbSelectArea("SH5")
dbGoTop()
If nTipo != 7
	Reclock("SH5",.T.)
	Replace H5_TIPO with Str(aOpcoes[2][1],2,0)
	Replace H5_PER01 with Val(Substr(DtoC(dDataBase),1,2)+Substr(DtoC(dDataBase),4,2)+Substr(Dtoc(dDataBase),7+nY2T,2)+Str(nTipo,1,0))
	Replace H5_DTINI with dDataBase
	Replace H5_TIPOPER with nTipo
Else
	For i:=1 to aOpcoes[2][1]
		Reclock("SH5",.T.)
		Replace H5_TIPO with Str(aOpcoes[2][1],2,0)
		Replace H5_PER01 with Val(Substr(aDiversos[i],1,2)+Substr(aDiversos[i],4,2)+Substr(aDiversos[i],7,2)+Str(nTipo,1,0))
		Replace H5_DTINI with CTOD(aDiversos[i],"ddmmyy")
		Replace H5_TIPOPER with nTipo
	Next I
EndIf

If (ExistBlock("MTA710"))
	ExecBlock("MTA710",.F.,.F.)
EndIf
Return NIL

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A710ProjOP ³ Autor ³ Ary Medeiros        ³ Data ³ 25/08/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz projecao das  OP's em aberto                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA711                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710ProjOP()
Local nCusto,nSaldo,cPeriodo,cCampo
Local cOpAnt:= "SDRVS",cItemAnt:="SDRVS", aNeedDate:={}, dDate, dLead
Local nTotal
Local cTmpSC2 := CriaTrab(,.F.)
Local cQuery  := ""
Local nIndSc2 := 0

dbSelectArea("SC2")
dbSeek(xFilial("SC2"))
nTotal := LastRec()
ProcRegua(nTotal)

dbSelectArea("SC2")
dbSetOrder(1)
cQuery := "C2_FILIAL=='"+xFilial("SC2")+"'.And."
cQuery += "Dtos(C2_DATRF)=='"+Space(8)+"'.And."
cQuery += "C2_LOCAL>='"+cAlmoxd+"'.And."
cQuery += "C2_LOCAL<='"+cAlmoxa+"'"
// Inclui condicao se nao considera OPs Suspensas
If !lConsSusp
	cQuery += ".And.C2_STATUS!='U'"
EndIf
// Inclui condicao se nao considera OPs Sacramentadas
If !lConsSacr
	cQuery += ".And.C2_STATUS!='S'"
EndIf

If lA710Fil
	cA710Fil := ExecBlock("A710FIL", .F., .F., {"SC2", cQuery})
	If ValType(cA710Fil) == "C"
		cQuery := cA710Fil
	Endif
Endif		

IndRegua("SC2",cTmpSC2,Indexkey(),,cQuery)

nIndSc2 := RetIndex("SC2")
#IFNDEF TOP
	dbSetIndex(cTmpSc2+OrdBagExt())
#ENDIF
dbSetOrder(nIndSc2+1)
dbGotop()

While ( !Eof() )
	IncProc()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o Tipo e Grupo do Produto                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SB1")
	dbSeek(xFilial("SB1")+SC2->C2_PRODUTO)
	If M710AvalProd()
		dbSelectArea("SH5")
		If ( !dbSeek(SC2->C2_PRODUTO+"2") )
			A710Cria(SC2->C2_PRODUTO)
			dbSeek(SC2->C2_PRODUTO+"2")
		EndIf
		cPeriodo := A650DtoPer(A710DtOp())
		If !Empty(cPeriodo)
			If Len(cPeriodo)>2
				cPeriodo	:= SubStr(cPeriodo,2,2)
			EndIf
			cCampo := "H5_PER"+cPeriodo
			Replace &cCampo with &cCampo+Max(0,SC2->C2_QUANT-SC2->C2_QUJE-SC2->C2_PERDA)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Funcao para Controle de Opcionais                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			A710Opc(cPeriodo,SC2->C2_PRODUTO,SC2->C2_OPC,-Max(0,SC2->C2_QUANT-SC2->C2_QUJE-SC2->C2_PERDA))
		EndIf
	EndIf
	dbSelectArea("SC2")
	DbSkip()
EndDo
dbSelectArea("SC2")
RetIndex("SC2")
Ferase(cTmpSC2+OrdBagExt())

RETURN

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A710ProjPed³ Autor ³ Ary Medeiros        ³ Data ³ 25/08/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz projecao dos pedidos de venda (OP's nao geradas)       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA711                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710ProjPed()
Local nCusto, nSaldo, cPeriodo, cCampo,i
Local dDate, dLead, nLastNivel, aNeedDate := {}
Local nTotal
Local cTmpSC6 := CriaTrab(,.F.)
Local cQuery  := ""
Local nIndSc6 := 0
// Variaveis criadas para prever tamanho de campo com erro - NAO MEXER
Local cComp1  := CriaVar("C6_BLQ")
Local cComp2  := "N"+Space(Len(cComp1)-1)

dbSelectArea("SC6")
dbSeek(xFilial("SC6"))
nTotal := LastRec()

ProcRegua(nTotal)

dbSelectArea("SC6")
dbSetOrder(1)
cQuery := "C6_FILIAL=='"+xFilial("SC6")+"'.And."
cQuery += "(C6_BLQ=='"+cComp1+"'.Or.C6_BLQ=='"+cComp2+"').And."
cQuery += "C6_LOCAL>='"+cAlmoxd+"'.And."
cQuery += "C6_LOCAL<='"+cAlmoxa+"'.And."
cQuery += "((C6_QTDVEN-C6_QTDENT)>0)"

If lA710Fil
	cA710Fil := ExecBlock("A710FIL", .F., .F., {"SC6", cQuery})
	If ValType(cA710Fil) == "C"
		cQuery := cA710Fil
	Endif
Endif	

IndRegua("SC6",cTmpSC6,IndexKey(),,cQuery)

nIndSc6 := RetIndex("SC6")
#IFNDEF TOP
	dbSetIndex(cTmpSc6+OrdBagExt())
#ENDIF
dbSetOrder(nIndSc6+1)
dbGotop()

While ( !Eof() )
	IncProc()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o TES atualiza Estoque                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SF4")
	dbSetOrder(1)
	If ( dbSeek(xFilial("SF4")+SC6->C6_TES) .And. SF4->F4_ESTOQUE == "S" )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o Tipo e Grupo do Produto                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SB1")
		dbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
		If M710AvalProd()
			cPeriodo := A650DtoPer(SC6->C6_ENTREG)
			If Len(cPeriodo)>2
				cPeriodo	:= SubStr(cPeriodo,2,2)
			EndIf			
			If RetFldProd(SB1->B1_COD,"B1_FANTASM")== "S" .And. !Empty(cPeriodo)
				MontStr(SC6->C6_PRODUTO,(SC6->C6_QTDVEN-SC6->C6_QTDENT),Val(cPeriodo),,.T.,SC6->C6_OPC)
			Else
				dbSelectArea("SH5")
				dbSetOrder(1)
				If !dbSeek(SC6->C6_PRODUTO+"3")
					A710Cria(SC6->C6_PRODUTO)
					dbSetOrder(1)
					dbSeek(SC6->C6_PRODUTO+"3")
				EndIf
				If !Empty(cPeriodo)
					cCampo := "H5_PER"+cPeriodo
					Replace &cCampo with &cCampo+(SC6->C6_QTDVEN-SC6->C6_QTDENT)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Funcao para Controle de Opcionais                  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					A710Opc(cPeriodo,SC6->C6_PRODUTO,SC6->C6_OPC,(SC6->C6_QTDVEN-SC6->C6_QTDENT))
				EndIf
			EndIf
		EndIf
	EndIf
	dbSelectArea("SC6")
	dBSkip()
EndDo
dbSelectArea("SC6")
RetIndex("SC6")
Ferase(cTmpSC6+OrdBagExt())

RETURN

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A710ProjPV ³ Autor ³ Ary Medeiros        ³ Data ³ 25/08/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz projecao da Previsao de Vendas                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA711                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710ProjPV()
Local nCusto,nSaldo,cPeriodo,cCampo,i
Local dDate, dLead, nLastNivel, aNeedDate := {},nTotal
LOCAL nAcho:=0

dbSelectArea("SC4")
dbSeek(xFilial("SC4"))
nTotal := LastRec()
ProcRegua(nTotal)

While !Eof() .And. SC4->C4_FILIAL == xFilial("SC4")
	IncProc()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o Tipo e Grupo do Produto                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SB1")
	dbSeek(xFilial("SB1")+SC4->C4_PRODUTO)
	If M710AvalProd()
		dbSelectArea("SC4")
		If C4_FILIAL == xFilial("SC4") .And. C4_DATA >= dPar07 .And. C4_DATA <= dPar08;
				.And.	SC4->C4_LOCAL >= cAlmoxd .And. SC4->C4_LOCAL <= cAlmoxa
			dbSelectArea("SH5")
			dbSetOrder(1)
			dbSeek(SC4->C4_PRODUTO+"3")
			If !Found()
				A710Cria(SC4->C4_PRODUTO)
				dbSetOrder(1)
				dbSeek(SC4->C4_PRODUTO+"3")
			EndIf
			cPeriodo := A650DtoPer(SC4->C4_DATA)
			If !Empty(cPeriodo)
				If Len(cPeriodo)>2
					cPeriodo	:= SubStr(cPeriodo,2,2)
				EndIf			
				cCampo := "H5_PER"+cPeriodo
				Replace &cCampo with &cCampo+SC4->C4_QUANT
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Funcao para Controle de Opcionais                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				A710Opc(cPeriodo,SC4->C4_PRODUTO,SC4->C4_OPC,SC4->C4_QUANT)
			EndIf
		EndIf
	EndIf
	dbSelectArea("SC4")
	DbSkip()
EndDo

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A710ProjSC ³ Autor ³ Ary Medeiros        ³ Data ³ 08/10/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz projecao das Solicitacoes de compras                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA711                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710ProjSC()
Local cPeriodo,cCampo,nTotal
Local cTmpSC1 := CriaTrab(,.F.)
Local cQuery := ""
Local nIndSc1 := 0

dbSelectArea("SC1")
dbSeek(xFilial("SC1"))
nTotal := LastRec()

ProcRegua(nTotal)

dbSelectArea("SC1")
dbSetOrder(1)

cQuery := "C1_FILIAL=='"+xFilial("SC1")+"'.And."
cQuery += "C1_LOCAL>='"+cAlmoxd+"'.And."
cQuery += "C1_LOCAL<='"+cAlmoxa+"'.And."
cQuery += "C1_QUANT>C1_QUJE"

If lA710Fil
	cA710Fil := ExecBlock("A710FIL", .F., .F., {"SC1", cQuery})
	If ValType(cA710Fil) == "C"
		cQuery := cA710Fil
	Endif
Endif	

IndRegua("SC1",cTmpSC1,IndexKey(),,cQuery)
nIndSc1 := RetIndex("SC1")

#IFNDEF TOP
	dbSetIndex(cTmpSc1+OrdBagExt())
#ENDIF

dbSetOrder(nIndSc1+1)
dbGotop()

While ( !Eof() )
	IncProc()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o Tipo e Grupo do Produto                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SB1")
	dbSeek(xFilial("SB1")+SC1->C1_PRODUTO)
	If M710AvalProd()
		// Verifica SC2 se nao considera OPs Suspensas ou se nao considera
		// OPs Sacramentadas
		If !lConsSusp .Or. !lConsSacr .And. !Empty(SC1->C1_OP)
			dbSelectArea("SC2")
			dbSetOrder(1)
			If dbSeek(xFilial("SC2")+SC1->C1_OP)
				// Verifica se considera OPs suspensas
				If !lConsSusp .And. C2_STATUS == "U"
					dbSelectArea("SC1")
					dbSkip()
					Loop
				EndIf
				// Verifica se considera OPs sacramentadas
				If !lConsSacr .And. C2_STATUS == "S"
					dbSelectArea("SC1")
					dbSkip()
					Loop
				EndIf
			EndIf
		EndIf
		dbSelectArea("SH5")
		If ( !dbSeek(SC1->C1_PRODUTO+"2") )
			A710Cria(SC1->C1_PRODUTO)
			dbSeek(SC1->C1_PRODUTO+"2")
		EndIf
		If nPar01 == 2
			If SC1->C1_DATPRF - CalcPrazo(SC1->C1_PRODUTO,SC1->C1_QUANT-SC1->C1_QUJE) < dDataBase
				cPeriodo := A650DtoPer(dDataBase)   // BOPS 71871     + CalcPrazo(SC1->C1_PRODUTO,SC1->C1_QUANT-SC1->C1_QUJE))
			Else
				cPeriodo := A650DtoPer(SC1->C1_DATPRF)
			EndIf
		Else
			cPeriodo := A650DtoPer(SC1->C1_DATPRF)
		EndIf
		If !Empty(cPeriodo)
			If Len(cPeriodo)>2
				cPeriodo	:= SubStr(cPeriodo,2,2)
			EndIf			
			cCampo := "H5_PER"+cPeriodo
			Replace &cCampo with &cCampo+(SC1->C1_QUANT-SC1->C1_QUJE)
		EndIf
	EndIf
	dbSelectArea("SC1")
	DbSkip()
EndDo
dbSelectArea("SC1")
RetIndex("SC1")
Ferase(cTmpSC1+OrdBagExt())
RETURN

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A710ProjPC ³ Autor ³ Ary Medeiros        ³ Data ³ 08/10/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz projecao dos Pedidos de Compras                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA711                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710ProjPC()
Local cPeriodo,cCampo,nTotal,dDtPed
Local cTmpSC7 := CriaTrab(,.F.)
Local cQuery  := ""
Local nIndSc7 := 0

dbSelectArea("SC7")
dbSeek(xFilial("SC7"))
nTotal := LastRec()

ProcRegua(nTotal)

dbSelectArea("SC7")
dbSetOrder(1)

cQuery := "C7_FILIAL=='"+xFilial("SC7")+"'.And."
cQuery += "C7_QUANT-C7_QUJE>0.And."
cQuery += "C7_RESIDUO=='"+Space(Len(SC7->C7_RESIDUO))+"'.And."
cQuery += "C7_LOCAL>='"+cAlmoxd+"'.And."
cQuery += "C7_LOCAL<='"+cAlmoxa+"'"

If lA710Fil
	cA710Fil := ExecBlock("A710FIL", .F., .F., {"SC7", cQuery})
	If ValType(cA710Fil) == "C"
		cQuery := cA710Fil
	Endif
Endif	

IndRegua("SC7",cTmpSC7,IndexKey(),,cQuery)

nIndSc7 := RetIndex("SC7")
#IFNDEF TOP
	dbSetIndex(cTmpSc7+OrdBagExt())
#ENDIF
dbSetOrder(nIndSc7+1)
dbGotop()

While ( !Eof() )
	IncProc()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o Tipo e Grupo do Produto                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SB1")
	dbSeek(xFilial("SB1")+SC7->C7_PRODUTO)
	If M710AvalProd()
		// Verifica SC2 se nao considera OPs Suspensas ou se nao considera
		// OPs Sacramentadas
		If !lConsSusp .Or. !lConsSacr .And. !Empty(SC7->C7_OP)
			dbSelectArea("SC2")
			dbSetOrder(1)
			If dbSeek(xFilial("SC2")+SC7->C7_OP)
				// Verifica se considera OPs suspensas
				If !lConsSusp .And. C2_STATUS == "U"
					dbSelectArea("SC7")
					dbSkip()
					Loop
				EndIf
				// Verifica se considera OPs sacramentadas
				If !lConsSacr .And. C2_STATUS == "S"
					dbSelectArea("SC7")
					dbSkip()
					Loop
				EndIf
			EndIf
		EndIf
		dbSelectArea("SH5")
		If ( !dbSeek(SC7->C7_PRODUTO+"2") )
			A710Cria(SC7->C7_PRODUTO)
			dbSeek(SC7->C7_PRODUTO+"2")
		EndIf
		dDtPed := SC7->C7_DATPRF
		If nPar01 == 2
			If aOpcoes[1][2] != " "  // Forca 2.Feira para semanal
				While Dow(dDtPed) != 2
					dDtPed--
				EndDo
			EndIf
			If dDtPed < dDataBase
				cPeriodo := A650DtoPer(dDataBase)
			Else
				cPeriodo := A650DtoPer(dDtPed)
			EndIf
		Else
			cPeriodo := A650DtoPer(dDtPed)
		EndIf
		If !Empty(cPeriodo)
			If Len(cPeriodo)>2
				cPeriodo	:= SubStr(cPeriodo,2,2)
			EndIf					
			cCampo := "H5_PER"+cPeriodo
			Replace &cCampo with &cCampo+(SC7->C7_QUANT-SC7->C7_QUJE)
		EndIf
	EndIf
	dbSelectArea("SC7")
	DbSkip()
EndDo
dbSelectArea("SC7")
RetIndex("SC7")
Ferase(cTmpSC7+OrdBagExt())
RETURN

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A710Pagto  ³ Autor ³ Ary Medeiros        ³ Data ³ 25/08/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Devolve nome do campo da necessidade financeira            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpC1 := A710Pagto(ExpN2,ExpA3,ExpC4)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 := Retorna nome do campo                             ³±±
±±³          ³ ExpN2 := Numero do periodo atual                           ³±±
±±³          ³ ExpA3 := Array com periodos                                ³±±
±±³          ³ ExpC4 := Produto atual                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA711                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710Pagto(nPeriodo,aPeriodos,cProduto,nQuant)
Local dData, cRet,cPeriodo

dData := aPeriodos[nPeriodo]
If aOpcoes[3][1] == "x"
	dData += CalcPrazo(cProduto,nQuant)
EndIf
dData += aOpcoes[4][1]
cPeriodo := A650DtoPer(dData)
If Empty(cPeriodo)
	cRet := ""
Else
	If Len(cPeriodo)>2
		cPeriodo	:= SubStr(cPeriodo,2,2)
	EndIf			
	cRet :="H5_PER"+cPeriodo
EndIf
Return cRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³FUN‡…O    ³ A710Lote   ³ AUTOR ³ ARY MEDEIROS        ³ DATA ³ 25/08/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI‡…O ³ Devolve a quantidade considerendo lote econ.,min e toler.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE   ³ ExpN1 := A710Lote(ExpN2,ExpC3)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³PARAMETROS³ ExpN1 := Retorna quantidade                                ³±±
±±³          ³ ExpN2:=  Quantidade a ser considerada                      ³±±
±±³          ³ ExpC3:= Produto a ser pesquisado                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ USO      ³ MATA711                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function A710Lote(nQtdTotal,cProduto,nSaldo)
Local cAlias := Alias()
Local aQtdes := {}, nX
Local nQtdRet := 0

If nSaldo == Nil
	nSaldo := 0
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se Tem Sub-estrutura. Se encontrar calcula Lote    ³
//³ economico considerando tambem lote minimo de producao.      ³
//³ Caso contrario calculo LE considerando QTDE EMB para compra.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SG1")
dbSeek(xFilial("SG1")+cProduto)

If Found()
	aQtdes := CalcLote(cProduto,nQtdTotal,"F")
Else
	aQtdes := CalcLote(cProduto,nQtdTotal,"C")
EndIf

For nX := 1 to Len(aQtdes)
	nQtdRet += aQtdes[nX]
Next

dbSelectArea(cAlias)
Return nQtdRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³  A710Cria  ³ Autor ³ Ary Medeiros        ³ Data ³ 25/08/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria registros em branco no arquivo de projecao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A710Cria(ExpC1)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 := produto a ser inserido                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GENERICO                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710Cria(cProduto)
Local nNivel,nRegG1
Local aOrdem[6]
aOrdem[1] := STR0080	//"Saldo Ant. "
aOrdem[2] := STR0081	//"Entradas   "
aOrdem[3] := STR0082	//"Saidas     "
aOrdem[4] := STR0083	//"Saldo      "
aOrdem[5] := STR0084	//"Necessidade"
aOrdem[6] := STR0085	//"Valor      "

nRegG1 := SG1->(Recno())
If SG1->(dbSeek(xFilial("SG1")+cProduto))
	nNivel := SG1->G1_NIV
Else
	nNivel := "99"
EndIf
SG1->(dbGoTo(nRegG1))

dbSelectArea("SB1")
dbSeek(xFilial("SB1")+cProduto)
dbSelectArea("SH5")
Reclock("SH5",.T.)
Replace H5_PRODUTO with cProduto
Replace H5_TIPO with SB1->B1_TIPO
Replace H5_ORDEM  with "1"  //TIPO with "SAT"
Replace H5_LINE WITH If(Val(H5_ORDEM)< 1,aOrdem[1],aOrdem[Val(H5_ORDEM)])
Replace H5_COD With IIf(H5_ORDEM=="1",H5_PRODUTO,SPACE(Len(H5_Produto)))
Replace H5_TP With IIf(H5_ORDEM=="1",SB1->B1_TIPO,SPACE(Len(SB1->B1_TIPO)))
Replace H5_PER01 with A710GetSaldo(cProduto)
Replace H5_NIVEL with nNivel
MsUnLock()
Reclock("SH5",.T.)
Replace H5_PRODUTO with cProduto
Replace H5_TIPO with SB1->B1_TIPO
Replace H5_ORDEM  with "2"  // TIPO with "ENT"
Replace H5_LINE WITH If(Val(H5_ORDEM)< 1,aOrdem[1],aOrdem[Val(H5_ORDEM)])
Replace H5_COD With IIf(H5_ORDEM=="1",H5_PRODUTO,SPACE(Len(H5_Produto)))
Replace H5_TP With IIf(H5_ORDEM=="1",SB1->B1_TIPO,SPACE(Len(SB1->B1_TIPO)))
Replace H5_NIVEL with nNivel
MsUnLock()
Reclock("SH5",.T.)
Replace H5_PRODUTO with cProduto
Replace H5_TIPO with SB1->B1_TIPO
Replace H5_ORDEM with "3"  // "SAI"
Replace H5_LINE WITH If(Val(H5_ORDEM)< 1,aOrdem[1],aOrdem[Val(H5_ORDEM)])
Replace H5_COD With IIf(H5_ORDEM=="1",H5_PRODUTO,SPACE(Len(H5_Produto)))
Replace H5_TP With IIf(H5_ORDEM=="1",SB1->B1_TIPO,SPACE(Len(SB1->B1_TIPO)))
Replace H5_NIVEL with nNivel
MsUnLock()
Reclock("SH5",.T.)
Replace H5_PRODUTO with cProduto
Replace H5_TIPO with SB1->B1_TIPO
Replace H5_ORDEM with "4"  // TIPO with "SAL"
Replace H5_LINE WITH If(Val(H5_ORDEM)< 1,aOrdem[1],aOrdem[Val(H5_ORDEM)])
Replace H5_COD With IIf(H5_ORDEM=="1",H5_PRODUTO,SPACE(Len(H5_Produto)))
Replace H5_TP With IIf(H5_ORDEM=="1",SB1->B1_TIPO,SPACE(Len(SB1->B1_TIPO)))
Replace H5_NIVEL with nNivel
MsUnLock()
Reclock("SH5",.T.)
Replace H5_PRODUTO with cProduto
Replace H5_TIPO with SB1->B1_TIPO
Replace H5_ORDEM with "5"  // "NES"
Replace H5_LINE WITH If(Val(H5_ORDEM)< 1,aOrdem[1],aOrdem[Val(H5_ORDEM)])
Replace H5_COD With IIf(H5_ORDEM=="1",H5_PRODUTO,SPACE(Len(H5_Produto)))
Replace H5_TP With IIf(H5_ORDEM=="1",SB1->B1_TIPO,SPACE(Len(SB1->B1_TIPO)))
Replace H5_NIVEL with nNivel
MsUnLock()
Reclock("SH5",.T.)
Replace H5_PRODUTO with cProduto
Replace H5_TIPO with SB1->B1_TIPO
Replace H5_ORDEM with "6"  // "VAL"
Replace H5_LINE WITH If(Val(H5_ORDEM)< 1,aOrdem[1],aOrdem[Val(H5_ORDEM)])
Replace H5_COD With IIf(H5_ORDEM=="1",H5_PRODUTO,SPACE(Len(H5_Produto)))
Replace H5_TP With IIf(H5_ORDEM=="1",SB1->B1_TIPO,SPACE(Len(SB1->B1_TIPO)))
Replace H5_NIVEL with nNivel
MsUnLock()
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A710GeraSC³ Autor ³ Ary Medeiros          ³ Data ³ 04/09/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de geracao de SC's                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710GeraSC(nPeriodo,nQuant,cProduto,lPMP)
Local lRet := .F.
Local nNum:=0,nItem:=0
Local lQuant:=.F.
Local lData :=.F.
Local nQuantBaixa:=0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indica se necessidade foi gerada por PMP                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lPMP:=IF(lPMP==NIL,.F.,lPMP)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o produto tem contrato de parceria             ³
//³ Se nao, gera solic.Compra; Se sim, gera Autor. de Entrega  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SB1->B1_CONTRAT $"N "
	lRet := A710GravC1(nPeriodo,nQuant,cProduto,,,,lPMP)
Else
	dbSelectArea("SC3")
	dbSetOrder(5)
	If dbSeek(xFilial("SC3")+SB1->B1_COD+SB1->B1_PROC+SB1->B1_LOJPROC)
		While !Eof() .And. SC3->C3_FILIAL+SC3->C3_PRODUTO+SC3->C3_FORNECE+SC3->C3_LOJA == xFilial("SC3")+SB1->B1_COD+SB1->B1_PROC+SB1->B1_LOJPROC
			lData:=.F.
			lQuant:=.F.
			lData:= !(aPeriodos[nPeriodo] >= SC3->C3_DATPRI  .And. ;
				aPeriodos[nPeriodo] <= SC3->C3_DATPRF)
			lQuant:=(SC3->C3_QUANT <= SC3->C3_QUJE .And. SC3->C3_ENCER =="E")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Nao Considera Contratos de Parceria Encerrados ou fora da data³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If	lData .Or. lQuant
				dbSkip()
				Loop
			EndIf
			Exit
		EndDo
	EndIf
	If Eof() .Or. lData .Or. lQuant
		lRet := A710GravC1(nPeriodo,nQuant,cProduto,.T.,,,lPMP)
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera P.C. somente do saldo disponivel no Contrato          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nQuantBaixa:=If((SC3->C3_QUANT-SC3->C3_QUJE) <= nQuant,(SC3->C3_QUANT-SC3->C3_QUJE),nQuant)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Obtem numero da proxima AE                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SC7")
		dbSeek(xFilial("SC7")+"z",.T.)
		dbSkip(-1)
		If xFilial("SC7") == SC7->C7_FILIAL
			nNum := Val(C7_NUM)+1
		Else
			nNum := 1
		EndIf
		nItem := 1
		If A710GravC7(nNum,nItem,nPeriodo,nQuantBaixa,cProduto)
			If __lSX8
				ConFirmSX8()
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera S.C. da quantidade que nao foi atendida pelo Contrato ³
		//³ de Parceria                                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nQuantBaixa < nQuant
			lRet := A710GravC1(nPeriodo,nQuant - nQuantBaixa,cProduto,.T.,.F.,.T.,lPMP)
		EndIf
	EndIf
EndIf
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A710GravC1³ Autor ³ Marcos Bregantim      ³ Data ³ 20/05/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de gravacao SC's                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710GravC1(nPeriodo,nQuant,cProduto,lAutEnt,lSemData,lSemQuant,lPMP)
Static cUser

Local cAlias := Alias(),cCpo, lRet := .T.
Local cNum:=CriaVar("C1_NUM")
Local cItem:="01"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao utilizada para verificar a ultima versao dos fontes      ³
//³ SIGACUS.PRW, SIGACUSA.PRX e SIGACUSB.PRX, aplicados no rpo do   |
//| cliente, assim verificando a necessidade de uma atualizacao     |
//| nestes fontes. NAO REMOVER !!!							        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF !(FindFunction("SIGACUS_V") .and. SIGACUS_V() >= 20050512)
	Final("Atualizar SIGACUS.PRW !!!")
Endif
IF !(FindFunction("SIGACUSA_V") .and. SIGACUSA_V() >= 20050512)
	Final("Atualizar SIGACUSA.PRX !!!")
Endif
IF !(FindFunction("SIGACUSB_V") .and. SIGACUSB_V() >= 20050512)
	Final("Atualizar SIGACUSB.PRX !!!")
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtem usuario e grupo de compras utilizado                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cUser == NIL
	cUser 	:= RetCodUsr()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indica se necessidade foi gerada por PMP                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lPMP:=IF(lPMP==NIL,.F.,lPMP)

lAutEnt := IIf(lAutEnt==NIL,.F.,lAutEnt)
lSemData:= IIf(lSemData==NIL,.F.,lSemData)
lSemQuant:= IIf(lSemQuant==NIL,.F.,lSemQuant)

If Empty(cNum)
	cNum := ProximoNum("SC1")
Else
	If __lSX8
		ConFirmSX8()
	EndIf
	dbSelectArea("SC1")
	dbSetOrder(1)
	While dbSeek(xFilial("SC1")+cNum,.F.)
		cNum:=GetSX8Num("SC1","C1_NUM")
		If __lSX8
			ConFirmSX8()
		EndIf
	End
EndIf

dbSelectArea("SB1")
dbSeek(xFilial("SB1")+cProduto)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nao Emite SC's para Mao-de-Obra                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !IsProdMod(SB1->B1_COD) .And. (SB1->B1_TIPO != "BN" .Or. (SB1->B1_TIPO == "BN" .And. MatBuyBN())) // nao gera para mao de obra e tipo = "BN" (Beneficiamento)

	Begin Transaction

		dbSelectArea("SC1")
		RecLock("SC1",.T.)
		Replace C1_FILIAL  With xFilial("SC1"),;
			C1_NUM     With cNum,;
			C1_ITEM    With cItem,;
			C1_PRODUTO With cProduto,;
			C1_DESCRI  With SB1->B1_DESC,;
			C1_UM      With SB1->B1_UM,;
			C1_SEGUM   With SB1->B1_SEGUM,;
			C1_LOCAL   With RetFldProd(SB1->B1_COD,"B1_LOCPAD"),;
			C1_CC      With SB1->B1_CC,;
			C1_FORNECE With SB1->B1_PROC,;
			C1_LOJA    With SB1->B1_LOJPROC,;
			C1_QUANT   With nQuant,;
			C1_QTSEGUM With ConvUm(SB1->B1_COD,nQuant,0,2),;
			C1_EMISSAO With dDataBase,;
			C1_DATPRF  With aPeriodos[nPeriodo],;
			C1_SOLICIT WITH "MRP",;
			C1_IMPORT With SB1->B1_IMPORT,;
			C1_TPOP With If(lGeraFirme,"F","P"),;
			C1_GRUPCOM With MaRetComSC(SB1->B1_COD,UsrRetGrp(),cUser),;
			C1_USER	 With cUser

		If lMT710C1
			ExecBlock( "MT710C1",.F.,.F. )
		EndIf
		If lAutEnt
			If lSemData
				Replace C1_OBS With STR0086	//"FORA DA DATA CONTR. PARCERIA"
			ElseIf lSemQuant
				Replace C1_OBS With STR0093	//"QUANT. DO CONTRATO ESGOTADA"
			Else
				Replace C1_OBS With STR0087	//"SEM CONTRATO DE PARCERIA"
			EndIf
		EndIf

		dbSelectArea("SB2")
		dbSetOrder(1)
		dbSeek(xFilial("SB2")+cProduto+SC1->C1_LOCAL)
		If Eof()
			CriaSB2(cProduto,SC1->C1_LOCAL)
		EndIf
		GravaB2Pre("+",SC1->C1_QUANT,SC1->C1_TPOP)

		If !Empty(nPeriodo) .And. !lPMP
			cCpo := "H5_PER"+StrZero(nPeriodo,2)
			dbSelectArea("SH5")
			dbSetOrder(1)
			dbSeek(cProduto+"2")
			RecLock("SH5",.F.)
			Replace &(cCpo) with &(cCpo)+nQuant
			dbSeek(cProduto+"5")
			dbSetOrder(2)
			RecLock("SH5",.F.)
			Replace &(cCpo) with &(cCpo)-nQuant
		EndIf

	End Transaction

Else

	lRet := .F.

EndIf

dbSelectArea(cAlias)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A710GravC7³ Autor ³ Marcos Bregantim      ³ Data ³ 20/05/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de gravacao SC's                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710GravC7(nNum,nItem,nPeriodo,nQuant,cProduto)
Local cAlias := Alias(),cCpo, lRet := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nao Emite SC's para Mao-de-Obra                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !IsProdMod(SB1->B1_COD) .And. (SB1->B1_TIPO != "BN" .Or. (SB1->B1_TIPO == "BN" .And. MatBuyBN())) // nao gera para mao de obra e tipo = "BN" (Beneficiamento)

	Begin Transaction

		dbSelectArea("SC7")
		RecLock("SC7",.T.)
		Replace	C7_FILIAL  	With xFilial("SC7")        ,;
			C7_NUMSC   	With SC3->C3_NUM    ,;
			C7_ITEMSC  	With SC3->C3_ITEM   ,;
			C7_PRECO   	With SC3->C3_PRECO  ,;
			C7_LOJA    	With SC3->C3_LOJA   ,;
			C7_TOTAL   	With nQuant*SC3->C3_PRECO,;
			C7_IPI     	With SC3->C3_IPI    ,;
			C7_COND	  	With SC3->C3_COND   ,;
			C7_CONTATO 	With SC3->C3_CONTATO,;
			C7_FILENT  	With SC3->C3_FILENT	,;
			C7_REAJUST 	With SC3->C3_REAJUST,;
			C7_FRETE   	With SC3->C3_FRETE  ,;
			C7_DATPRF  	With aPeriodos[nPeriodo],;
			C7_LOCAL   	With SC3->C3_LOCAL  ,;
			C7_FORNECE  With SC3->C3_FORNECE,;
			C7_PRODUTO 	With SC3->C3_PRODUTO,;
			C7_MSG	  	With SC3->C3_MSG    ,;
			C7_TPFRETE 	With SC3->C3_TPFRETE,;
			C7_OBS     	With SC3->C3_OBS    ,;
			C7_QUANT   	With nQuant         ,;
			C7_UM      	With SB1->B1_UM     ,;
			C7_SEGUM   	With SB1->B1_SEGUM  ,;
			C7_CONTA   	With SB1->B1_CONTA  ,;
			C7_CC 		With SB1->B1_CC     ,;
			C7_TIPO		With 2              ,;
			C7_DESCRI  	With SB1->B1_DESC   ,;
			C7_QTSEGUM 	With ConvUm(SB1->B1_COD,nQuant,0,2),;
			C7_NUM      With StrZero(nNum,Len(C7_NUM)),;
			C7_ITEM     With StrZero(nItem,Len(C7_ITEM)),;
			C7_QUJE	  	With 0              ,;
			C7_DESC1    With 0              ,;
			C7_DESC2   	With 0              ,;
			C7_DESC3    With 0              ,;
			C7_EMISSAO  With dDataBase      ,;
			C7_EMITIDO 	With "N"            ,;         // Emitido o relatorio de PC
			C7_QTDREEM 	With 0              ,;         // Qtde que foi emitido o PC
			C7_CODLIB  	With Space(Len(C7_CODLIB)) ,;  // Controle de Alcada
			C7_NUMCOT  	With Space(Len(C7_NUMCOT)) ,;  // Numero da Cotacao
			C7_TX       With Space(Len(C7_TX))     ,;  // Transmissao de Arquivos
			C7_CONTROL 	With Space(Len(C7_CONTROL)),;  // Controle de Alcadas
			C7_ENCER    With " "                   ,;  // " "- PC em aberto , "E" - PC encerrado
			C7_IPIBRUT 	With "B"                   ,;  // IPI calculado pelo Bruto
			C7_OP       With Space(Len(C7_OP))		,;
			C7_TPOP		With If(lGeraFirme,"F","P")
		nQuant:=SC7->C7_QUANT		
		If lMT710C7
			ExecBlock( "MT710C7",.F.,.F. )
		EndIf

		dbSelectArea("SC3")
		RecLock("SC3",.F.)
		Replace C3_QUJE 	With C3_QUJE + nQuant
		If C3_QUANT - C3_QUJE <= 0
			Replace C3_ENCER 	With "E"
		EndIf
		MsUnlock()

		dbSelectArea("SB2")
		dbSetOrder(1)
		dbSeek(xFilial("SB2")+cProduto+SC7->C7_LOCAL)
		If Eof()
			CriaSB2(cProduto,SC7->C7_LOCAL)
		EndIf
		GravaB2Pre("+",SC7->C7_QUANT,SC7->C7_TPOP)

		If !Empty(nPeriodo)
			cCpo := "H5_PER"+StrZero(nPeriodo,2)
			dbSelectArea("SH5")
			dbSetOrder(1)
			dbSeek(cProduto+"2")
			RecLock("SH5",.F.)
			Replace &(cCpo) with &(cCpo)+nQuant
			dbSeek(cProduto+"5")
			dbSetOrder(2)
			RecLock("SH5",.F.)
			Replace &(cCpo) with &(cCpo)-nQuant
		EndIf

	End Transaction

Else

	lRet := .F.

EndIf

dbSelectArea(cAlias)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A710GeraOP³ Autor ³ Ary Medeiros          ³ Data ³ 04/09/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de geracao de OP's                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710GeraOP(cNumOp,nItem,nSequen,xPeriodo,nQuant,cProduto,cCpoProj,cOpcionais)
Local cAlias := Alias(),nPrazo ,dDataFab
Local dPeriodo := IIf(ValType(xPeriodo)=="D",xPeriodo,aPeriodos[xPeriodo])
Local aAreaSH5:=SH5->(GetArea())
Local l710GrC2 := Existblock("M710GRC2")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao utilizada para verificar a ultima versao dos fontes      ³
//³ SIGACUS.PRW, SIGACUSA.PRX e SIGACUSB.PRX, aplicados no rpo do   |
//| cliente, assim verificando a necessidade de uma atualizacao     |
//| nestes fontes. NAO REMOVER !!!							        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF !(FindFunction("SIGACUS_V") .and. SIGACUS_V() >= 20050512)
	Final("Atualizar SIGACUS.PRW !!!")
Endif
IF !(FindFunction("SIGACUSA_V") .and. SIGACUSA_V() >= 20050512)
	Final("Atualizar SIGACUSA.PRX !!!")
Endif
IF !(FindFunction("SIGACUSB_V") .and. SIGACUSB_V() >= 20050512)
	Final("Atualizar SIGACUSB.PRX !!!")
Endif

dbSelectArea("SB1")
dbSeek(xFilial("SB1")+cProduto)

xPeriodo:=IIf(ValType(xPeriodo)=="D",Val(A650DtoPer(xPeriodo)),xPeriodo)
cOpcionais:=IF(cOpcionais == NIL,CriaVar("C2_OPC"),cOpcionais)
nPrazo := CalcPrazo(cProduto,nQuant)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Baixa quantidade do arquivo de opcionais ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nPar10 == 2 .And. !Empty(cOpcionais)
	dbSelectArea("OPC")
	dbSetOrder(2)
	If dbSeek(StrZero(xPeriodo,2)+cProduto+cProduto+cOpcionais)
		RecLock("OPC",.F.)
		Replace QUANTIDADE With 0
		MsUnlock()
	EndIf
EndIf
Begin Transaction
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Esta funcao cria o registro no SC2 , zerando os valores acumulados ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock("SC2",.T.)
	Replace  C2_PRODUTO With cProduto , C2_FILIAL  With xFilial("SC2"),;
		C2_NUM  With cNumOp			, C2_ITEM With StrZero(nItem,Len(C2_ITEM)),;
		C2_EMISSAO	With dDataBase  , C2_LOCAL With RetFldProd(SB1->B1_COD,"B1_LOCPAD"),;
		C2_CC     	With SB1->B1_CC , C2_UM With SB1->B1_UM,;
		C2_QUANT  	With nQuant , C2_DATPRF  With dPeriodo,;
		C2_DESTINA	With "E" , C2_PRIOR   With "500",;
		C2_SEQUEN 	With StrZero(nSequen,Len(C2_SEQUEN)),;
		C2_DATPRI 	With (dPeriodo - nPrazo),;
		C2_QTSEGUM	With ConvUm(SB1->B1_COD,nQuant,0,2),;
		C2_OPC		With cOpcionais,;
		C2_TPOP		With If(lGeraFirme,"F","P")

	If l710GrC2
		Execblock("M710GRC2",.F.,.F.)		// permite complemento da OP
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Envia para funcao de inclusao de OP's do SIGAPCP        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cCpoProj == "INICIO"      // Ajustando Pelo MRP
		RecLock("SC2",.F.)
		dDataFab := SHC->HC_DTAJU
		If !lConsSabDom .And. Dow(dDataFab) == 7
			dDataFab+=2
		ElseIf !lConsSabDom .And. Dow(dDataFab) == 1
			dDataFab++
		EndIf
		Replace C2_DATPRI With SHC->HC_DATA - calcPrazo(cProduto,nQuant),;
			C2_DATPRF With SHC->HC_DATA, C2_DATAJF With dDataFab,;
			C2_DATAJI With dDataFab - CalcPrazo(cProduto,nQuant),;
			C2_OPC With SHC->HC_OPC
	EndIf
	A650Inclui("SC2",RecNo(),1,,,cCpoProj,SC2->C2_TPOP)
End Transaction

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a quantidade empenhada do produto    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aAreaSH5)
dbSelectArea(cAlias)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A710SalIni ³ Autor ³ Ary Medeiros        ³ Data ³ 08/10/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz analise dos saldos iniciais                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA711                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710SalIni()
Local cProduto, nTotal, nSaldo, nRec
Local aOpc    :={}
Local cTmpSB2 := ""
Local cQuery  := ""
Local nIndSb2 := 0
Local lMT710B2:= ExistBlock("MT710B2")
Local lM710NOPC:=ExistBlock("M710NOPC")
Local nz

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao utilizada para verificar a ultima versao dos fontes      ³
//³ SIGACUS.PRW, SIGACUSA.PRX e SIGACUSB.PRX, aplicados no rpo do   |
//| cliente, assim verificando a necessidade de uma atualizacao     |
//| nestes fontes. NAO REMOVER !!!							        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF !(FindFunction("SIGACUS_V") .and. SIGACUS_V() >= 20050512)
	Final("Atualizar SIGACUS.PRW !!!")
Endif
IF !(FindFunction("SIGACUSA_V") .and. SIGACUSA_V() >= 20050512)
	Final("Atualizar SIGACUSA.PRX !!!")
Endif
IF !(FindFunction("SIGACUSB_V") .and. SIGACUSB_V() >= 20050512)
	Final("Atualizar SIGACUSB.PRX !!!")
Endif

cQuery := 'B2_FILIAL == "'+xFilial("SB2")+'".And.'
cQuery += 'B2_LOCAL >= "'+cAlmoxd+'" .and. B2_LOCAL <= "'+cAlmoxa+'"'

// Executa P.E. para tratar filtro do SB2
If lMT710B2
	cQuery:=ExecBlock("MT710B2",.F.,.F.,cQuery)
EndIf

cTmpSB2:= CriaTrab(,.F.)
IndRegua("SB2",cTmpSB2,"B2_FILIAL+B2_COD+B2_LOCAL",,cQuery,STR0088)	//"Gerando Indice Cond.Saldos"

nIndSb2 := RetIndex("SB2")
#IFNDEF TOP
	dbSetIndex(cTmpSb2+OrdBagExt())
#ENDIF
dbSetOrder(nIndSb2+1)

dbSelectArea("SB1")
dbSeek(xFilial("SB1"))
nTotal := LastRec()

ProcRegua(nTotal)


While !Eof() .And. B1_FILIAL == xFilial("SB1")
	IncProc()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso nao utilize TOP ou AXS filtra registros aqui³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !M710AvalProd()
		dbSkip()
		Loop
	EndIf
	nRec := Recno()
	cProduto := SB1->B1_COD
	dbSelectArea("SB2")
	dbSeek(xFilial("SB2")+cProduto)
	nSaldo := 0
	While !Eof() .And. B2_FILIAL+B2_COD == xFilial("SB2")+cProduto
		nSaldo += B2_QATU
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Considera quantidade nossa em poder de 3§   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nPar04 == 1
			nSaldo += B2_QNPT
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Considera quantidade de 3§ em nosso poder   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nPar05 == 1
			nSaldo -= B2_QTNP
		EndIf
		dbSkip()
	EndDo
	nSaldo -= CalcEstSeg( RetFldProd(SB1->B1_COD,"B1_ESTFOR") )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de Entrada MA710NOPC para Necessidade        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lM710NOPC
		aOpc := ExecBlock('M710NOPC',.F.,.F.,{SB1->B1_COD,nSaldo})
		If ValType(aOpc) == 'A'
			For nz:=1 to Len(aOpc)
				A710SIniOpc(SB1->B1_COD,aOPc[nz,1],aOPc[nz,2],"1")			
			Next nz
		EndIf
	EndIf
	dbSelectArea("SH5")
	If !(dbSeek(cProduto+"1"))
		A710Cria(cProduto)
		dbSeek(cProduto+"1")
	EndIf
	Replace H5_PER01 with nSaldo
	dbSelectArea("SB1")
	DbGoto(nRec)
	DbSkip()
EndDo

dbSelectArea("SB2")
RetIndex("SB2")
Ferase(cTmpSB2+OrdBagExt())

RETURN

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MA710ReCal³ Autor ³ Ary Medeiros          ³ Data ³ 25/08/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula a necessidade do item                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MA710ReCal(ExpL1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA711                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MA710ReCal(lAposGerarOP)
Local i, nNeed, cCampo, cSal, cSat, cEnt, cSai, cNes
Local nTotal,cProduto,nRecSG1
Local nBackSaidas:= 0
Local nBackNeed  := 0
Local lM710Need  := ExistBlock('M710NEED')
Local lM710Sai   := ExistBlock("M710SAI")
Local lM710Tudo  := ExistBlock("M710TUDO")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao utilizada para verificar a ultima versao dos fontes      ³
//³ SIGACUS.PRW, SIGACUSA.PRX e SIGACUSB.PRX, aplicados no rpo do   |
//| cliente, assim verificando a necessidade de uma atualizacao     |
//| nestes fontes. NAO REMOVER !!!							        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF !(FindFunction("SIGACUS_V") .and. SIGACUS_V() >= 20050512)
	Final("Atualizar SIGACUS.PRW !!!")
Endif
IF !(FindFunction("SIGACUSA_V") .and. SIGACUSA_V() >= 20050512)
	Final("Atualizar SIGACUSA.PRX !!!")
Endif
IF !(FindFunction("SIGACUSB_V") .and. SIGACUSB_V() >= 20050512)
	Final("Atualizar SIGACUSB.PRX !!!")
Endif

dbSelectArea("SH5")
dbSetOrder(1)
DbGoTop()
nTotal := LastRec()/6 // Seis registros por produto

ProcRegua(nTotal)

While !Eof()
	IncProc()
	cProduto := H5_PRODUTO
	dbSelectArea("SH5")
	dbSeek(cProduto+"1")
	nSaldo := H5_PER01
	dbSeek(cProduto+"2")
	cEnt := H5_PER01
	dbSeek(cProduto+"3")
	cSai := H5_PER01
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Saida do Produto com RDMAKE M710SAI     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lM710Sai
		nBackSaidas:=cSai
		cSai:=ExecBlock("M710SAI",.F.,.F.,{cProduto,cSai,aPeriodos[1]})
		If ValType(cSai) # "N"
			cSai:=nBackSaidas
		Else
			Replace H5_PER01 with cSai
		EndIf
	EndIf

	dbSeek(cProduto+"4")
	Replace H5_PER01 with nSaldo+cEnt-cSai
	nNeed := If(H5_PER01 >=0 , 0, (-1*H5_PER01))
	If nNeed > 0
		nNeed := A710Lote(nNeed,cProduto)
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de Entrada MA710NEED para Necessidade        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lM710Need
		nBackNeed := nNeed
		nNeed := ExecBlock('M710NEED', .F., .F., {cProduto, nNeed,aPeriodos[1]})
		If ValType(nNeed) # 'N'
			nNeed := nBackNeed
		EndIf
	EndIf

	dbSeek(cProduto+"5")
	Replace H5_PER01 with nNeed
	dbSeek(cProduto+"6")
	If nNeed > 0
		dbSelectArea("SB1")
		dbSeek(xFilial("SB1")+cProduto)
		dbSelectArea("SG1")
		nRecSG1 := Recno()
		dbSeek(xFilial("SG1")+cProduto)
		If !Found()
			dbSelectArea("SH5")
			Replace H5_PER01 with (nNeed*RetFldProd(SB1->B1_COD,"B1_CUSTD"))
		EndIf
		dbSelectArea("SG1")
		dbgoto(nRecSG1)
		dbSelectArea("SH5")
	Else
		Replace H5_PER01 with 0
	EndIf
	If aOpcoes[2][1] > 1
		For i:= 2 to aOpcoes[2][1]
			dbSeek(cProduto+"5")
			cCampo := "H5_PER"+StrZero(i-1,2)
			cNes := &cCampo
			dbSeek(cProduto+"4")
			cSat := &cCampo
			dbSeek(cProduto+"1")
			cCampo := "H5_PER"+StrZero(i,2)
			Replace &cCampo with cSat+cNes
			cSat := &cCampo
			dbSeek(cProduto+"2")
			cEnt := &cCampo
			dbSeek(cProduto+"3")
			cSai := &cCampo

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza Saida do Produto com RDMAKE M710SAI     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lM710Sai
				nBackSaidas:=cSai
				cSai:=ExecBlock("M710SAI",.F.,.F.,{cProduto,cSai,aPeriodos[i]})
				If ValType(cSai) # "N"
					cSai:=nBackSaidas
				Else
					Replace &cCampo with cSai
				EndIf
			EndIf

			dbSeek(cProduto+"4")
			Replace &cCampo with cSat+cEnt-cSai
			nNeed := If(&cCampo >=0 , 0, (-1*&cCampo))
			If nNeed > 0
				nNeed := A710Lote(nNeed,cProduto)
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ponto de Entrada MA710NEED para Necessidade        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lM710Need
				nBackNeed := nNeed
				nNeed := ExecBlock('M710NEED', .F., .F., {cProduto, nNeed,aPeriodos[i]})
				If ValType(nNeed) # 'N'
					nNeed := nBackNeed
				EndIf
			EndIf
			dbSeek(cProduto+"5")
			Replace &cCampo with nNeed
			cPagto := A710Pagto(i,aPeriodos,cProduto,nNeed)
			dbSeek(cProduto+"6")
			If nNeed > 0 .and.!Empty(cPagto)
				dbSelectArea("SB1")
				dbSeek(xFilial("SB1")+cProduto)
				dbSelectArea("SG1")
				nRecSG1 := Recno()
				dbSeek(xFilial("SG1")+cProduto)
				If !Found()
					dbSelectArea("SH5")
					Replace &cPagto with nNeed*RetFldProd(SB1->B1_COD,"B1_CUSTD")
				EndIf
				dbSelectArea("SG1")
				dbgoto(nRecSG1)
				dbSelectArea("SH5")
			EndIf
		Next i
	EndIf
	dbSelectArea("SH5")
	dbSeek(cProduto+"6")
	DbSkip()
end
// Executa P.E. apos todos os calculos
If lM710Tudo
	ExecBlock("M710TUDO",.F.,.F.,lAposGerarOP)
EndIf
Return NIL

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MA710GoTop³ Autor ³ Ary Medeiros          ³ Data ³ 25/08/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Posiciona o ponteiro no topo do arquivo                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA711                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MA710GoTop()
nPosBco := 1
DbGoTop()

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A710ProjEmp³ Autor ³ Ary Medeiros        ³ Data ³ 08/10/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz projecao dos Empenhos                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA711                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710ProjEmp()
Local cPeriodo,cCampo,nTotal,cOp, nEmpenho
Local cTmpSD4 := CriaTrab(,.F.)
Local cQuery  := ""
Local nIndSd4 := 0

dbSelectArea("SD4")
dbSetOrder(1)

dbSelectArea("SD4")
dbSetOrder(1)
cQuery := "D4_FILIAL=='"+xFilial("SD4")+"'.And."
cQuery += "D4_QUANT > 0 .And."
cQuery += "D4_LOCAL>='"+cAlmoxd+"'.And."
cQuery += "D4_LOCAL<='"+cAlmoxa+"'"
IndRegua("SD4",cTmpSD4,Indexkey(),,cQuery)

nIndSd4 := RetIndex("SD4")
#IFNDEF TOP
	dbSetIndex(cTmpSd4+OrdBagExt())
#ENDIF
dbSetOrder(nIndSd4+1)
dbGotop()

dbGotop()

nTotal := LastRec()

ProcRegua(nTotal)

While !Eof()
	IncProc()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o Tipo e Grupo do Produto                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SB1")
	dbSeek(xFilial("SB1")+SD4->D4_COD)
	If M710AvalProd()
		// Verifica SC2 se nao considera OPs Suspensas ou se nao considera
		// OPs Sacramentadas
		If !lConsSusp .Or. !lConsSacr
			dbSelectArea("SC2")
			dbSetOrder(1)
			If dbSeek(xFilial("SC2")+SD4->D4_OP)
				// Verifica se considera OPs suspensas
				If !lConsSusp .And. C2_STATUS == "U"
					dbSelectArea("SD4")
					dbSkip()
					Loop
				EndIf
				// Verifica se considera OPs sacramentadas
				If !lConsSacr .And. C2_STATUS == "S"
					dbSelectArea("SD4")
					dbSkip()
					Loop
				EndIf
			EndIf
		EndIf
		dbSelectArea("SH5")
		dbSetOrder(1)
		dbSeek(SD4->D4_COD+"3")
		If !Found()
			A710Cria(SD4->D4_COD)
			dbSetOrder(1)
			dbSeek(SD4->D4_COD+"3")
		EndIf
		cPeriodo := A650DtoPer(SD4->D4_DATA)
		If !Empty(cPeriodo)
			If Len(cPeriodo)>2
				cPeriodo	:= SubStr(cPeriodo,2,2)
			EndIf					
			cCampo := "H5_PER"+cPeriodo
			Replace &cCampo with &cCampo+(SD4->D4_QUANT)
		EndIf
	EndIf
	dbSelectArea("SD4")
	dbSkip()
EndDo
dbSelectArea("SD4")
RetIndex("SD4")
Ferase(cTmpSD4+OrdBagExt())

RETURN

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A710CalNes ³ Autor ³ Ary Medeiros        ³ Data ³ 08/10/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula necessidade dos produtos para os periodos.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA711                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710CalNes()
LOCAL cProduto:="",cCampo:=""
LOCAL nSalAnt, nEntradas, nSaidas, nSaldo:=0,nNeed, dDate,i,lPIPA
LOCAL nSavRec
LOCAL nNeedAnt, cCampo1,nTotal, cNivAlter := GetMV("MV_NIVALT"),nRecSG1
Local nNesPai
Local nPct

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis utilizada para controle de opcionais ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL nTotOpc:=0,nAumentoOpc:=0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao utilizada para verificar a ultima versao dos fontes      ³
//³ SIGACUS.PRW, SIGACUSA.PRX e SIGACUSB.PRX, aplicados no rpo do   |
//| cliente, assim verificando a necessidade de uma atualizacao     |
//| nestes fontes. NAO REMOVER !!!							        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF !(FindFunction("SIGACUS_V") .and. SIGACUS_V() >= 20050512)
	Final("Atualizar SIGACUS.PRW !!!")
Endif
IF !(FindFunction("SIGACUSA_V") .and. SIGACUSA_V() >= 20050512)
	Final("Atualizar SIGACUSA.PRX !!!")
Endif
IF !(FindFunction("SIGACUSB_V") .and. SIGACUSB_V() >= 20050512)
	Final("Atualizar SIGACUSB.PRX !!!")
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Niveis das Estruturas               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cNivAlter == "S"
	MA320Nivel(Nil,lCalcNivel,!lCalcNivel)
EndIf

dbSelectArea("SH5")
dbSetOrder(2)
dbGoTop()

nTotal := SB1->(LastRec())
ProcRegua(nTotal)

While !Eof()
	IncProc()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o Tipo e Grupo do Produto                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SB1")
	dbSeek(xFilial("SB1")+SH5->H5_PRODUTO)
	If !M710AvalProd()
		dbSelectArea("SH5")
		DbSkip(6)
		Loop
	EndIf
	dbSelectArea("SH5")
	cProduto := H5_PRODUTO
	If (SG1->(dbSeek(xFilial("SG1")+cProduto))) .and. (nPar01 == 2 .And. RetFldProd(SB1->B1_COD,"B1_FANTASM") == "S")
		lPIPA :=.T.
	Else
		lPIPA :=.F.
	EndIf
	For i:= 1 to Len(aPeriodos)
		nSavRec := Recno()
		cCampo := "H5_PER"+StrZero(i,2)
		If i > 1 .and. nSaldo > 0
			Replace &cCampo with nSaldo
		EndIf
		If i > 1 .and. nSaldo < 0 .and. lPIPA
			Replace &cCampo With nSaldo
		EndIf
		nSalAnt := &(cCampo)
		dbSkip()
		nEntradas := &(cCampo)
		dbSkip()
		nSaidas := &(cCampo)
		dbSkip()
		nSaldo := nSalAnt+nEntradas-nSaidas
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza Saldo do Produto                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Replace &(cCampo) with nSaldo
		dbSkip()
		nNeed := If(nSaldo<0,(-1*nSaldo),0)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza Necessidade                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Replace &(cCampo) with nNeed
		nNeedAnt := nNeed
		If nNeed > 0 .and. !lPIPA
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Calcula necessidade de acordo com o Lote Economico ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nNeed := A710Lote(nNeed,cProduto)

			If (nPct := (nNeedAnt  / nNeed) * 100) <= 50
				A710GravaOco(STR0098 + cProduto + STR0099 + Str(nPct, 3) + STR0100) //"Produto "###" necessidade representa "###"% do Lote Economico"
			Endif	

			If nSalAnt < CalcEstSeg(RetFldProd(SB1->B1_COD,"B1_ESTFOR"))
				A710GravaOco(STR0098 + cProduto + STR0101) //"Produto "###" saldo inicial inferior ao estoque de seguranca"
			Endif	

			Replace &(cCampo) with nNeed
			If nNeed != nNeedAnt
				dbSelectArea("OPC")
				dbSetOrder(3)
				If dbSeek(StrZero(i,2)+cProduto)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Obtem indice de aumento pelo ajuste dos LE's      ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nAumentoOpc:=0
					If nNeedAnt < nNeed
						nAumentoOpc:=nNeed/nNeedAnt
					EndIf
					If nAumentoOpc > 0
						While !Eof() .And. StrZero(i,2)+cProduto == PERIODO+PRODUTO
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Ajusta quantidade dos Opcionais proporcionalizando³
							//³ com o ajuste dos LE's                             ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							Reclock("OPC",.F.)
							Replace QUANTIDADE With Max(QUANTIDADE,0)
							Replace QUANTIDADE With (QUANTIDADE*nAumentoOpc)
							MsUnlock()
							dbSkip()
						EndDo
					EndIf
				EndIf
				dbSelectArea("SH5")
				dbSkip(-1)
				Replace &(cCampo) With &cCampo+(nNeed-nNeedAnt)
				dbSkip()
				If i < Len(aPeriodos)
					dbSkip(-4)
					cCampo1 := "H5_PER"+StrZero(i+1,2)
					Replace &(cCampo1) With &cCampo1+(nNeed-nNeedAnt)
					dbSkip(4)
				EndIf
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza necessidade financeira                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSkip()
			cPagto := A710Pagto(i,aPeriodos,cProduto,nNeed)
			If !Empty(cPagto)
				dbSelectArea("SB1")
				dbSeek(xFilial("SB1")+cProduto)
				dbSelectArea("SG1")
				nRecSG1 := Recno()
				dbSeek(xFilial("SG1")+cProduto)
				If !Found()
					dbSelectArea("SH5")
					Replace &cPagto with &cPagto+(nNeed*RetFldProd(SB1->B1_COD,"B1_CUSTD"))
				EndIf
				dbSelectArea("SG1")
				dbgoto(nRecSG1)
				dbSelectArea("SH5")
			EndIf
			dbSelectArea("SH5")
			dbSetOrder(1)
			dbSeek(cProduto+"5")
			nNesPai := FieldGet(FieldPos("H5_PER" + StrZero(i,2)))
			dbSetOrder(2)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Caso este produto utilize algum opcional, quebrar  ³
			//³ as necessidades pelos opcionais                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nTotOpc:=0
			dbSelectArea("OPC")
			dbSetOrder(3)
			If dbSeek(StrZero(i,2)+cProduto)
				While !Eof() .And. StrZero(i,2)+cProduto == PERIODO+PRODUTO
					Reclock("OPC",.F.)
					Replace QUANTIDADE With Max(QUANTIDADE,0)
					MsUnlock()
					If QUANTIDADE > 0
						*BOPS 11643			nTotOpc+=QUANTIDADE
						*BOPS 11643			MontStr(cProduto,QUANTIDADE,i,,,OPCIONAL)
						nTotOpc+=If(Empty(OPCIONAL), nNesPai, QUANTIDADE)
						MontStr(cProduto,If(Empty(OPCIONAL), nNesPai, QUANTIDADE),i,,,OPCIONAL)
					EndIf
					dbSkip()
				EndDo
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera necessidade normalmente do saldo que nao      ³
				//³ utiliza controle de opcionais                      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nTotOpc != nNeed
					MontStr(cProduto,nNeed-nTotOpc,i)
				EndIf
			Else
				MontStr(cProduto,nNeed,i) //, CalcPrazo1(cProduto, nNeed))
			EndIf
		EndIf
		dbSelectArea("SH5")
		dbGoTo(nSavRec)
	Next
	dbSkip(6)
end
dbSetOrder(1)
Return nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A710GetSa³ Autor ³ Ary Medeiros          ³ Data ³ 04/09/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retornar o Saldo do SB2.                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710GetSaldo(cProduto)
Local nSaldo, cAlias := Alias()
Local lMT710B2:= ExistBlock("MT710B2")
Local cQuery := "B2_LOCAL>='"+cAlmoxd+"'.And.B2_LOCAL<='"+cAlmoxa+"'"

// Executa P.E. para tratar filtro do SB2
If lMT710B2
	cQuery:=ExecBlock("MT710B2",.F.,.F.,cQuery)
EndIf

dbSelectArea("SB1")
dbSeek(xFilial("SB1")+cProduto)
dbSelectArea("SB2")
dbSeek(xFilial("SB2")+cProduto)
nSaldo := 0
Do While !SB2->(Eof()) .And. B2_COD == cProduto .and. B2_FILIAL == xFilial("SB2")
	If &(cQuery)
		nSaldo += B2_QATU
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Considera quantidade nossa em poder de 3§   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nPar04 == 1
			nSaldo += B2_QNPT
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Considera quantidade de 3§ em nosso poder   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nPar05 == 1
			nSaldo -= B2_QTNP
		EndIf
	EndIf
	SB2->(dBSkip())
EndDo
nSaldo -= CalcEstSeg( RetFldProd(SB1->B1_COD,"B1_ESTFOR") )
dbSelectArea(cAlias)
Return nSaldo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A710OPSC ³ Autor ³ Ary Medeiros          ³ Data ³ 04/09/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de controle da emissao de OP's e SC's               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710OPSC(lGeradas)
Local cNumOP,nItemOP,i,nRec,nQuant,k,cNumSC:="",cCampo:=""
Local nLoteQtd, nSequenOP
LOCAL lA650CCF := ExistBlock("A650CCF")
LOCAL cTipo:="",cOldTipo:=""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis utilizada para controle de opcionais ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL nTotOpc:=0
LOCAL nPeriodo:=0,nRecOPc:=0
LOCAL nAumentoOpc:=0,nDifOpc:=0

PRIVATE Inclui := .F.

pergunte("MTA650",.F.)
If Type('cAlmoxD') == 'C'
	mv_par03 := cAlmoxD
	mv_par04 := cAlmoxA
EndIf

If lGeradas
	Help(" ",1,"OP/SCGerad")
	Return nil
EndIf
lGeradas := .T.

SB1->(dbSetOrder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtem numero da proxima OP                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("SC2")
dbSetOrder(1)
dbSeek(xFilial("SC2")+AllTrim(cNumOpDig))
cNumOp := If(!Empty(cNumOpDig) .And. Eof(),cNumOpDig, GetNumSc2())

nItemOP := 1
nSequenOP := 1

If nPar01 == 2
	dbSelectArea("SHC")
	dbSeek(xFilial("SHC"))
	While !Eof() .And. xFilial("SHC") == SHC->HC_FILIAL
		SB1->(MsSeek(xFilial("SB1") + SHC->HC_PRODUTO))

		If (!Empty(HC_STATUS)) .Or. (! M710AvalProd())
			dbSkip()
			Loop
		EndIf
		cTipo:="F"
		nPeriodo:=Val(A650DtoPer(SHC->HC_DTAJU))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Executa execblock para verificar se     ³
		//³ produto sera fabricado ou comprado      ³
		//³ "COMPONENTE FABRICADO OU COMPRADO"      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lA650CCF
			cOldTipo:=cTipo
			cTipo:=ExecBlock("A650CCF",.F.,.F.,{SHC->HC_PRODUTO,cTipo,aPeriodos[nPeriodo]})
			If !(ValType(cTipo) == "C") .Or. !(cTipo $ "FC")
				cTipo:=cOldtipo
			EndIf
		EndIf
		If cTipo == "C"
			If (nPar06 == 1 .And. Substr(cSelPer,i,1) == "û") .Or. (nPar06 == 2 .And. Substr(cSelPerSC,i,1) == "û")
				If A710GeraSC(nPeriodo,SHC->HC_QUANT,SHC->HC_PRODUTO,.T.)
					If __lSX8
						ConFirmSX8()
					EndIf
				EndIf
			EndIf
		Else
			If Substr(cSelPer,nPeriodo,1) == "û"
				A710GeraOP(cNumOP, nItemOP,nSequenOP,SHC->HC_DTAJU,SHC->HC_QUANT,SHC->HC_PRODUTO,"INICIO",SHC->HC_OPC)
				dbSelectArea("SHC")
				RecLock("SHC",.F.)
				Replace HC_STATUS With "E"
				Replace HC_OP With cNumOp+StrZero(nItemOp,2,0)+StrZero(nSequenOP,3,0)
				MsUnlock()
				If nPar09 == 1
					nItemOP++
					If nItemOP > 99
						cNumOp := GetNumSc2()
						nItemOP := 1
						nSequenOp := 1
					EndIf
				Else
					cNumOp := GetNumSc2()
					nItemOP := 1
					nSequenOp := 1
				EndIf
			EndIf
		EndIf
		dbSkip()
	End
	dbSelectArea("SH5")
EndIf

*
* Geração de OPs em duas situações diferentes, de acordo com o parametro:
* Gerar OP? Amarrado por OP ou pela Necessidade? (mv_par03 ou npar_03)
* Qualquer alteração abaixo (Até o Endif), fazer nos dois blocos. No If e no Else.
* E, ao testar a geração de OPs, testar com as duas opções do parametro mv_par03.
* A alteração visa corrigir dupla geração de OPs para PIs, de PAs com prazo de entrega.
* Iuspa - Maio/2001
*
If nPar03 == 2
	For i := 1 to Len(aPeriodos)
		If (nPar06 == 1 .And. Substr(cSelPer,i,1) == "û") .Or. nPar06 == 2
			dbSelectArea("SH5")
			nTotal := LastRec() /6
			ProcRegua(nTotal)			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gera OP's para todos os periodos da projecao        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSetOrder(2)
			dbGoTop()			
			While !Eof()
				IncProc()
				cProduto := H5_PRODUTO
				nNivel := H5_NIVEL
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera SC OPs para todos os periodos da projecao      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSeek(nNivel+cProduto+"5")
				cCampo := "SH5->H5_PER"+StrZero(i,2)
				nLoteQtd := A710Lote(&cCampo,cProduto)
				dbSelectArea("SG1")
				If dbSeek(xFilial("SG1")+cProduto)
					cTipo := "F"
				Else
					cTipo := "C"
				Endif
				SB1->(dbSeek(xFilial("SB1")+cProduto))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Executa execblock para verificar se     ³
				//³ produto sera fabricado ou comprado      ³
				//³ "COMPONENTE FABRICADO OU COMPRADO"      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lA650CCF
					cOldTipo:=cTipo
					cTipo:=ExecBlock("A650CCF",.F.,.F.,{cProduto,cTipo,aPeriodos[i]})
					If !(ValType(cTipo) == "C") .Or. !(cTipo $ "FC")
						cTipo:=cOldtipo
					EndIf
				EndIf
				If cTipo == "C" .And. nLoteQtd > 0 .And. RetFldProd(SB1->B1_COD,"B1_FANTASM") # "S"
					If (nPar06 == 1 .And. Substr(cSelPer,i,1) == "û") .Or. (nPar06 == 2 .And. Substr(cSelPerSC,i,1) == "û")
						If A710GeraSC(i,nLoteQtd,cProduto)
							If __lSX8
								ConFirmSX8()
							EndIf
						EndIf
					EndIf
				ElseIf cTipo == "F" .And. RetFldProd(SB1->B1_COD,"B1_FANTASM") # "S"
					If Substr(cSelPer,i,1) == "û"
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Caso este produto utilize algum opcional, quebrar  ³
						//³ as necessidades pelos opcionais                    ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						dbSelectArea("OPC")
						If nPar10 == 1
							dbSetOrder(1)
							cCompara:="PERIODO+PRODUTO"
						Else
							dbSetOrder(2)
							cCompara:="PERIODO+PRODPAI"
						EndIf
						If dbSeek(StrZero(i,2)+cProduto)
							nTotOpc:=0;nAumentoOpc:=0;nDifOpc:=0
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Obtem indice de aumento pelo ajuste dos LE's      ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If &cCampo < nLoteQtd
								nAumentoOpc:=nLoteQtd/&cCampo
							EndIf
							While !Eof() .And. StrZero(i,2)+cProduto == &(cCompara)
								If QUANTIDADE > 0
									nTotOpc+=QUANTIDADE
									nRecOpc:=Recno()
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ Ajusta quantidade dos Opcionais proporcionalizando³
									//³ com o ajuste dos LE's                             ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									If nAumentoOpc > 0
										nDifOpc+=((QUANTIDADE*nAumentoOpc)-QUANTIDADE)
										Reclock("OPC",.F.)
										Replace QUANTIDADE With (QUANTIDADE*nAumentoOpc)
										MsUnlock()
									EndIf
									A710GeraOP(cNumOP,nItemOP,nSequenOP,i,QUANTIDADE,cProduto,cCampo,OPCIONAL)
									If nPar09 == 1
										nItemOP++
										If nItemOP > 99
											cNumOp := GetNumSc2()
											nItemOP	:= 1
											nSequenOp:= 1
										EndIf
									Else
										cNumOp := GetNumSc2()
										nItemOP	:= 1
										nSequenOp:= 1
									EndIf
									dbSelectArea("OPC")
									If nPar10 == 1
										dbSetOrder(1)
									Else
										dbSetOrder(2)
									EndIf
									dbGoto(nRecOpc)
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ Baixa quantidade do arquivo de opcionais ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									RecLock("OPC",.F.)
									Replace QUANTIDADE With 0
									MsUnlock()
								EndIf
								dbSkip()
							EndDo
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Gera necessidade normalmente do saldo que nao      ³
							//³ utiliza controle de opcionais                      ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If nTotOpc < &cCampo
								A710GeraOP(cNumOP,nItemOP,nSequenOP,i,(nLoteQtd-nTotOpc-nDifOpc),cProduto,cCampo)
								If nPar09 == 1
									nItemOP++
									If nItemOP > 99
										cNumOp := GetNumSc2()
										nItemOP := 1
										nSequenOp := 1
									EndIf
								Else
									cNumOp := GetNumSc2()
									nItemOP := 1
									nSequenOp := 1
								EndIf
							EndIf
						ElseIf nLoteQtd > 0
							A710GeraOP(cNumOP, nItemOP,nSequenOP,i,nLoteQtd,cProduto,cCampo)
							If nPar09 == 1
								nItemOP++
								If nItemOP > 99
									cNumOp := GetNumSc2()
									nItemOP := 1
									nSequenOp := 1
								EndIf
							Else
								cNumOp := GetNumSc2()
								nItemOP := 1
								nSequenOp := 1
							EndIf
						EndIf
					EndIf
				EndIf
				If __lSX8
					ConFirmSX8()
				EndIf
				dbSelectArea("SH5")
				dbSeek(nNivel+cProduto+"5")
				dbSkip(2)
			End
		EndIf
	Next
Else
	* Gerando OPs de PIs amarrado por OP devo inverter a ordem de geração...
	* As OPs serão geradas por ordem de produto e não por ordem de data
	dbSelectArea("SH5")
	nTotal := LastRec() /6
	ProcRegua(nTotal)	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera OP's para todos os periodos da projecao        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSetOrder(2)
	dbGoTop()	
	While !Eof()
		IncProc()	
		For i := 1 to Len(aPeriodos)
			If (nPar06 == 1 .And. Substr(cSelPer,i,1) == "û") .Or. nPar06 == 2				
				cProduto := H5_PRODUTO
				nNivel := H5_NIVEL	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera SC OPs para todos os periodos da projecao      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSeek(nNivel+cProduto+"5")
				cCampo := "SH5->H5_PER"+StrZero(i,2)
				nLoteQtd := A710Lote(&cCampo,cProduto)
				dbSelectArea("SG1")
				If dbSeek(xFilial("SG1")+cProduto)
					cTipo := "F"
				Else
					cTipo := "C"
				Endif
				SB1->(dbSeek(xFilial("SB1")+cProduto))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Executa execblock para verificar se     ³
				//³ produto sera fabricado ou comprado      ³
				//³ "COMPONENTE FABRICADO OU COMPRADO"      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lA650CCF
					cOldTipo:=cTipo
					cTipo:=ExecBlock("A650CCF",.F.,.F.,{cProduto,cTipo,aPeriodos[i]})
					If !(ValType(cTipo) == "C") .Or. !(cTipo $ "FC")
						cTipo:=cOldtipo
					EndIf
				EndIf
				If cTipo == "C" .And. nLoteQtd > 0 .And. RetFldProd(SB1->B1_COD,"B1_FANTASM") # "S" .And. nPar02 == 2
					If (nPar06 == 1 .And. Substr(cSelPer,i,1) == "û") .Or. (nPar06 == 2 .And. Substr(cSelPerSC,i,1) == "û")
						If A710GeraSC(i,nLoteQtd,cProduto)
							If __lSX8
								ConFirmSX8()
							EndIf
						EndIf
					EndIf
				ElseIf cTipo == "F" .And. RetFldProd(SB1->B1_COD,"B1_FANTASM") # "S"
					If Substr(cSelPer,i,1) == "û"
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Caso este produto utilize algum opcional, quebrar  ³
						//³ as necessidades pelos opcionais                    ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						dbSelectArea("OPC")
						If nPar10 == 1
							dbSetOrder(1)
							cCompara:="PERIODO+PRODUTO"
						Else
							dbSetOrder(2)
							cCompara:="PERIODO+PRODPAI"
						EndIf
						If dbSeek(StrZero(i,2)+cProduto)
							nTotOpc:=0;nAumentoOpc:=0;nDifOpc:=0
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Obtem indice de aumento pelo ajuste dos LE's      ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If &cCampo < nLoteQtd
								nAumentoOpc:=nLoteQtd/&cCampo
							EndIf
							While !Eof() .And. StrZero(i,2)+cProduto == &(cCompara)
								If QUANTIDADE > 0
									nTotOpc+=QUANTIDADE
									nRecOpc:=Recno()
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ Ajusta quantidade dos Opcionais proporcionalizando³
									//³ com o ajuste dos LE's                             ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									If nAumentoOpc > 0
										nDifOpc+=((QUANTIDADE*nAumentoOpc)-QUANTIDADE)
										Reclock("OPC",.F.)
										Replace QUANTIDADE With (QUANTIDADE*nAumentoOpc)
										MsUnlock()
									EndIf
									A710GeraOP(cNumOP,nItemOP,nSequenOP,i,QUANTIDADE,cProduto,cCampo,OPCIONAL)
									If nPar09 == 1
										nItemOP++
										If nItemOP > 99
											cNumOp := GetNumSc2()
											nItemOP	:= 1
											nSequenOp:= 1
										EndIf
									Else
										cNumOp := GetNumSc2()
										nItemOP	:= 1
										nSequenOp:= 1
									EndIf
									dbSelectArea("OPC")
									If nPar10 == 1
										dbSetOrder(1)
									Else
										dbSetOrder(2)
									EndIf
									dbGoto(nRecOpc)
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ Baixa quantidade do arquivo de opcionais ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									RecLock("OPC",.F.)
									Replace QUANTIDADE With 0
									MsUnlock()
								EndIf
								dbSkip()
							EndDo
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Gera necessidade normalmente do saldo que nao      ³
							//³ utiliza controle de opcionais                      ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If nTotOpc < &cCampo
								A710GeraOP(cNumOP,nItemOP,nSequenOP,i,(nLoteQtd-nTotOpc-nDifOpc),cProduto,cCampo)
								If nPar09 == 1
									nItemOP++
									If nItemOP > 99
										cNumOp := GetNumSc2()
										nItemOP := 1
										nSequenOp := 1
									EndIf
								Else
									cNumOp := GetNumSc2()
									nItemOP := 1
									nSequenOp := 1
								EndIf
							EndIf
						ElseIf nLoteQtd > 0
							A710GeraOP(cNumOP, nItemOP,nSequenOP,i,nLoteQtd,cProduto,cCampo)
							If nPar09 == 1
								nItemOP++
								If nItemOP > 99
									cNumOp := GetNumSc2()
									nItemOP := 1
									nSequenOp := 1
								EndIf
							Else
								cNumOp := GetNumSc2()
								nItemOP := 1
								nSequenOp := 1
							EndIf
						EndIf
					EndIf
				EndIf
				If __lSX8
					ConFirmSX8()
				EndIf
				dbSelectArea("SH5")
			Endif
		Next
		dbSelectArea("SH5")
		dbSeek(nNivel+cProduto+"5")
		dbSkip(2)
	End
Endif
dbSetOrder(1)
dbSelectArea("SH5")
Return nil

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³ MontStr  ³ Autor ³ Marcos Bregantim      ³ Data ³ 28/10/93 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Monta um array com a estrutura do produto                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ MontStr(ExpC1,ExpN1)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do produto a ser explodido                  ³±±
±±³          ³ ExpN1 = Quantidade base a ser explodida                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA711                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function MontStr(cProduto,nQuant,nXi,nPrazo,lFant,cOpcionais)
LOCAL nOldRecno:=Recno(),nOldOrder:=IndexOrd(),cOldAlias:=Alias()
LOCAL nQuantItem,nRegFan,cTipo,cNivel,nTime
LOCAL cGravaOpc:="",nAchouOpc:=0
LOCAL aEstru:={}
PRIVATE nEstru:=0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Opcionais utilizados devem ser considerados em     ³
//³ todos os niveis da estrutura                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOpcionais:=IIF(cOpcionais == NIL,CriaVar("G1_OPC"),cOpcionais)
lFant := IIf(lFant == Nil,.F.,lFant)

If lFant
	nPrazo := IIf(nPrazo == Nil,0,nPrazo)
Else
	nPrazo := 0
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no produto desejado                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SG1")
dbSeek(xFilial("SG1")+cProduto)

While !Eof() .And. G1_FILIAL+G1_COD == xFilial("SG1")+cProduto
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza necessidade dos componentes da estrutura  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nQuantItem := ExplEstr(nQuant,aPeriodos[nXi],cOpcionais)
	dbSelectArea("SB1")
	dbSeek(xFilial("SB1")+SG1->G1_COMP)
	If (QtdComp(nQuantItem) == QtdComp(0)) .Or. !(Found()) .Or. (RetFldProd(SB1->B1_COD,"B1_MRP") == "N" .And. RetFldProd(SB1->B1_COD,"B1_FANTASM") != "S") .Or. !(SB1->B1_TIPO $ cStrTipo .and. SB1->B1_GRUPO$cStrGrupo) // Ignora os nao selecionados
		dbSelectArea("SG1")
		dbSkip()
		Loop
	EndIf
	dbSelectArea("SG1")
	nRegFan := SG1->(Recno())
	If dbSeek(xFilial("SG1")+SG1->G1_COMP)
		cNivel:= SG1->G1_NIV
		cTipo := "F"
	Else
		cNivel:="99"
		cTipo := "C"
	EndIf
	dbGoTo(nRegFan)

	If (RetFldProd(SB1->B1_COD,"B1_FANTASM") == "S") .Or. (cTipo == "F" .And. !lGeraPI)
		If !lFant
			nTime := CalcPrazo(cProduto,nQuantItem)
		Else
			nTime := nPrazo
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Incrementa variavel dos opcionais                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nQuantItem > 0 .And. !Empty(cOpcionais) .And. ;
				!Empty(SG1->G1_GROPC) .And. !Empty(SG1->G1_OPC) .And. ;
				(SG1->G1_GROPC+SG1->G1_OPC $ cOpcionais)
			cGravaOpc+=SG1->G1_GROPC+SG1->G1_OPC+"/"
		EndIf
		MontStr(SG1->G1_COMP,nQuantItem,nXi,nTime,.T.,cOpcionais)
	Else
		If nQuantItem > 0
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Incrementa variavel dos opcionais                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(cOpcionais) .And. !Empty(SG1->G1_GROPC) .And. ;
					!Empty(SG1->G1_OPC) .And. (SG1->G1_GROPC+SG1->G1_OPC $ cOpcionais)
				cGravaOpc+=SG1->G1_GROPC+SG1->G1_OPC+"/"
			EndIf
			If !lFant
				nTime := CalcPrazo(cProduto,nQuantItem)
			Else
				nTime := 0
			EndIf
			dDate := aPeriodos[nXi] - (nTime + nPrazo)
			dbSelectArea("SH5")
			dbSetOrder(1)
			dbSeek(SG1->G1_COMP+"3")
			If !Found()
				A710Cria(SG1->G1_COMP)
				dbSetOrder(1)
				dbSeek(SG1->G1_COMP+"3")
			EndIf
			dbSetOrder(2)
			cPeriodo := A650DtoPer(dDate)
			If !Empty(cPeriodo)
				If Len(cPeriodo)>2
					cPeriodo	:= SubStr(cPeriodo,2,2)
				EndIf							
				cCampo := "H5_PER"+cPeriodo
				nEntradas :=  &(cCampo)+nQuantItem
				Replace &(cCampo) with nEntradas
				A710NecEst(SG1->G1_COMP, cPeriodo, nQuantItem)
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Funcao para Controle de Opcionais                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			A710Opc(cPeriodo,SG1->G1_COMP,cOpcionais,nQuantItem,SG1->G1_COD)
		EndIf
	EndIf
	dbSelectArea("SG1")
	dbGoTo(nRegFan)
	dbSkip()
Enddo
dbSelectArea(cOldAlias);dbSetOrder(nOldOrder);dbGoto(nOldRecno)
// Grava opcionais corretos no arquivo de opcionais
If !Empty(cOpcionais)
	Reclock("OPC",.F.)
	Replace OPCIONAL With IF(nPar10 == 1,cGravaOpc,cOpcionais)
	If nPar10 == 1 .And. nPar11 == 1
		// Salva area
		nOldRecno:=Recno();nOldOrder:=IndexOrd();cOldAlias:=Alias()
		aEstru:=Estrut(cProduto,nQuant)
		nAchouOpc:=ASCAN(aEstru,{|x| x[6]+x[7] $ Alltrim(cOpcionais)})
		If nAchouOpc > 0
			Reclock("OPC",.F.)
			Replace OPCIONAL With cOpcionais
		EndIf
		// Restaura area
		dbSelectArea(cOldAlias);dbSetOrder(nOldOrder);dbGoto(nOldRecno)
	EndIf
	If Empty(OPCIONAL)
		Reclock("OPC",.F.,.T.)
		dbDelete()
	EndIf
	MsUnlock()
EndIf
Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A710NivC2 ³ Autor ³ Marcos Bregantim      ³ Data ³ 30/03/94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava os niveis no SC2                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A710NivC2()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA711                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710NivC2(nTotal)
ProcRegua(nTotal)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acerta os niveis do arquivo de OP's (SC2)                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SC2")
dbSeek(xFilial("SC2"))

While !Eof() .And. C2_FILIAL == xFilial("SC2")
	nTotal--
	IncProc()
	If SC2->C2_LOCAL >= cAlmoxd .And. SC2->C2_LOCAL <= cAlmoxa .And. If(!lConsSusp,C2_STATUS!="U",.T.) .And. If(!lConsSacr,C2_STATUS!="S",.T.)
		dbSelectArea("SG1")
		dbSeek(xFilial("SG1")+SC2->C2_PRODUTO)
		dbSelectArea("SC2")
		RecLock("SC2",.F.)
		Replace C2_NIVEL With StrZero(100-Val(SG1->G1_NIV),2)
		Msunlock()
	EndIf
	dbSkip()
EndDo

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³ A710OPPMP ³ Autor ³ Wilson Junior         ³ Data ³ 14/12/94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Faz MRP pelo Inicio de Op e PMP                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ A710OPPMP()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA711                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function A710OPPMP(cArqNtx,cArqNtx1)
Local nIndex,nTotal
Local nCount:=0

nAtual := 0
nTotal := LastRec() * 2
dbSeek("SHC")
nTotal += LastRec() * 2

Processa({|lEnd| A710NivC2(@nTotal)},STR0089,OemToAnsi(STR0090),.F.)	//"Analise de OPs e PMPs"###"Analisando OPs e PMPs ..."
Processa({|lEnd| A710Proc(@cArqNtx,nIndex,@cArqNTX1,nTotal)},STR0089,OemToAnsi(STR0090),.F.)	//"Analise de OPs e PMPs"###"Analisando OPs e PMPs ..."

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³ A710Proc  ³ Autor ³ Wilson Junior         ³ Data ³ 14/12/94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Processa MRP pelo Inicio de Op e PMP                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ A710Proc()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA711                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function a710Proc(cArqNtx,nIndex,cArqNTX1,nTotal)

LOCAL cCond
LOCAL cPeriodo
LOCAL cQuery:=""
// Inclui condicao se nao considera OPs Suspensas
If !lConsSusp
	cQuery += "C2_STATUS!='U'"
	If !lConsSacr
		cQuery += ".And."
	EndIf
EndIf
// Inclui condicao se nao considera OPs Sacramentadas
If !lConsSacr
	cQuery += "C2_STATUS!='S'"
EndIf

ProcRegua(nTotal)

dbSelectArea("SHC")
dbSetOrder(1)
dbSeek(xFilial("SHC"))

Do While !Eof() .and. xFilial("SHC") == HC_FILIAL
	If !Empty(HC_STATUS) .Or. A710NAOMRP(SHC->HC_PRODUTO)
		dbSkip()
		Loop
	EndIf
	IncProc()
	dbSelectArea("SG1")
	dbSeek(xFilial("SG1")+SHC->HC_PRODUTO)
	dbSelectArea("SHC")
	RecLock("SHC")
	Replace HC_NIVEL With Strzero(100-Val(SG1->G1_NIV),2)
	MsUnLock()
	dbSkip()
EndDo

dbSelectArea("SC2")
// GERACAO DA OP E SC DEVE SER PELO INVERSO DO NIVEL DO SH5

If lA710Fil
	cA710Fil := ExecBlock("A710FIL", .F., .F., {"SC2", cQuery})
	If ValType(cA710Fil) == "C"
		cQuery := cA710Fil
	Endif
Endif		

cArqNtx := CriaTrab(,.F.)
#IFNDEF TOP
	IndRegua("SC2",cArqNtx,"C2_FILIAL+C2_NIVEL+Dtos(C2_DATRF)+C2_PRODUTO",,cQuery,STR0091)	//"Gerando Indice OP's"
#ELSE
	IndRegua("SC2",cArqNtx,"C2_FILIAL+C2_NIVEL+Dtos(C2_DATRF)+C2_PRODUTO",,cQuery,STR0091)	//"Gerando Indice OP's"
#ENDIF

nIndex := RETINDEX("SC2")
#IFNDEF TOP
	dbSetIndex(cArqNtx+OrdBagExt())
#ENDIF
dbSetOrder(nIndex+1)
dbGoTop()
dbSelectArea("SC2")
dbSeek(xFilial("SC2"))

// Ordem inversa do nivel+dtos(data)
Do While !Eof() .and. xFilial("SC2") == C2_FILIAL
	IncProc()
	If !Empty(C2_DATRF) .or. (C2_QUANT-C2_QUJE-C2_PERDA) <=0 .Or. A710NAOMRP(SC2->C2_PRODUTO);
			.Or. SC2->C2_LOCAL < cAlmoxd .Or. SC2->C2_LOCAL > cAlmoxa
		dbSkip()
		Loop
	EndIf
	nqtd := C2_QUANT-C2_QUJE-C2_PERDA

	CriaTR2()                    // Recriar o TR2	
	dbSelectArea("SC2")
	dPrazo := A710CALCDT(C2_PRODUTO,nQtd)
	dPrazo := IIf(A710DtOp() > dPrazo,A710DtOp(),dPrazo)
	cPeriodo := A650DtoPer(dPrazo)
	If Len(cPeriodo)>2
		cPeriodo	:= SubStr(cPeriodo,2,2)
	EndIf			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Funcao para Controle de Opcionais                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	A710Opc(cPeriodo,SC2->C2_PRODUTO,SC2->C2_OPC,-nQtd)
	A710GRSH5(C2_PRODUTO,dPrazo,nQtd,C2_OPC,.T.)
	RecLock("SC2")
	Replace C2_DTUPROG With dPrazo
	Replace C2_DATAJF With dPrazo
	Replace C2_DATAJI With dPrazo - CalcPrazo(C2_PRODUTO,nQtd)
	A710SH5ENT(C2_PRODUTO,dPrazo,nQtd)
	dbSelectArea("SC2")
	MsUnLock()
	dbSkip()
EndDo

dbSelectArea("SHC")
cArqNtx1 := CriaTrab(,.F.)
#IFNDEF TOP
	cCond:='Empty(HC_STATUS) .And. Empty(HC_OP) .And. DTOS(HC_DATA)>="'+DTOS(dPar07)+'".And.DTOS(HC_DATA)<="'+DTOS(dPar08)+'"'
	If lA710Fil
		cA710Fil := ExecBlock("A710FIL", .F., .F., {"SHC", cCond})
		If ValType(cA710Fil) == "C"
			cCond := cA710Fil
		Endif
	Endif	
	IndRegua("SHC",cArqNtx1,"HC_FILIAL+HC_NIVEL+Dtos(HC_DATA)+HC_PRODUTO",,cCond,STR0092)	//"Gerando Indice PMP's"
#ELSE
	cCond:='HC_STATUS = "'+Space(LEN(SHC->HC_STATUS))+'" .And. HC_OP == "'+Space(Len(SHC->HC_OP))+'" .And. DTOS(HC_DATA)>="'+DTOS(dPar07)+'".And.DTOS(HC_DATA)<="'+DTOS(dPar08)+'"'
	If lA710Fil
		cA710Fil := ExecBlock("A710FIL", .F., .F., {"SHC", cCond})
		If ValType(cA710Fil) == "C"
			cCond := cA710Fil
		Endif
	Endif	
	IndRegua("SHC",cArqNtx1,"HC_FILIAL+HC_NIVEL+HC_DATA+HC_PRODUTO",,cCond,STR0092)	//"Gerando Indice PMP's"
#ENDIF

nIndex := RETINDEX("SHC")
#IFNDEF TOP
	dbSetIndex(cArqNtx1+OrdBagExt())
#ENDIF
dbSetOrder(nIndex+1)
dbGoTop()
dbSeek(xFilial("SHC"))

// Ordem inversa do nivel+dtos(data)
Do While !Eof() .and. xFilial("SHC") == HC_FILIAL
	IncProc()
	If A710NAOMRP(SHC->HC_PRODUTO)
		dbSkip()
		Loop
	EndIf

	CriaTR2()     //Cria um TR2 NOVO

	dbSelectArea("SHC")
	dPrazo := A710CALCDT(HC_PRODUTO,HC_QUANT)
	dPrazo := IIf(dPrazo > HC_DATA,dPrazo,HC_DATA)
	cPeriodo := A650DtoPer(dPrazo)
	If Len(cPeriodo)>2
		cPeriodo	:= SubStr(cPeriodo,2,2)
	EndIf			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Funcao para Controle de Opcionais                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	A710Opc(cPeriodo,HC_PRODUTO,HC_OPC,HC_QUANT)
	A710GRSH5(HC_PRODUTO,dPrazo,A710Lote(HC_QUANT, HC_PRODUTO),HC_OPC)
	RecLock("SHC",.F.)
	Replace HC_DTAJU WITH dPrazo
	A710SH5ENT(HC_PRODUTO,dPrazo,HC_QUANT)
	dbSelectArea("SHC")
	MsUnLock()
	dbSkip()
EndDo
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A710CALCDT³ Autor ³ Ary Medeiros          ³ Data ³ 04/09/92 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710CALCDT(cProd,nQuant)
Local cAlias := Alias(),nRegG1:=SG1->(Recno()),nRegB1:=SB1->(Recno())
Local nNeces:=0,dMin:=CTOD("  /  /  "),dCalc
dbSelectArea("SB1")
dbSeek(xFilial("SB1")+cProd)
dbSelectArea("SG1")
dbSeek(xFilial("SG1")+cProd)
Do While !Eof() .and. xFilial("SG1")+cProd == SG1->G1_FILIAL+SG1->G1_COD
	If A710NAOMRP(SG1->G1_COMP)
		dbSkip()
		Loop
	EndIf
	nNeces := ExplEstr(nQuant)
	If A710FANTASMA(SG1->G1_COMP)
		dMin := A710CALCDT(SG1->G1_COMP,nNeces)
	Else
		dCalc:= A710VESALDO(SG1->G1_COMP,nNeces)
		dMin := IIf(dMin > dCalc,dMin,dCalc)
	EndIf
	dbSelectArea("SG1")
	dbSkip()
EndDo
dMin := dMin  // +CalcPrazo(cProd,nQuant)
SB1->(dbGoto(nRegB1))
SG1->(dbGoto(nRegG1))
dbSelectArea(cAlias)
Return(dMin)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A710VESALDO³ Autor ³ Ary Medeiros         ³ Data ³ 04/09/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710VESALDO(cProduto,nQuant)
Local nRegB1 := SB1->(Recno()),cPeriodo
Local ni,dMenor:=Ctod("31/12/49","ddmmyy"),nRegG1:=SG1->(Recno()),lEof,dPrazoCp,aSaldo,cDtMax, cPer1, cPer2
aSaldo := A710SLDSH5(cProduto)

dbSelectArea("SG1")
dbSeek(xFilial("SG1")+cProduto)
lEof:= Eof()
dbgoto(nRegG1)
If lEof
	dPrazoCp := dDataBase  //+CalcPrazo(cProduto)
	cDtMAx := A650DtoPer(dPrazoCp)
	For ni:= Val(cDtMAx) to 1 step -1
		If aSaldo[ni] < nQuant  // Cair Fora se nao tem saldo
			Exit
		EndIf
		dMenor := aPeriodos[ni]  // pegar data do periodo
	Next ni
Else
	For ni:= Len(aPeriodos) to 1 step -1
		If aSaldo[ni] < nQuant  // Cair Fora se nao tem saldo
			Exit
		EndIf
		dMenor := aPeriodos[ni]  // pegar data do periodo
	Next ni
	dPrazoCp := A710CALCDT(cProduto,nQuant)
EndIf
If dMenor < aPeriodos[Len(aPeriodos)]
	cPer1 := A650DTOPER(dMenor)
Else
	cPer1 := StrZero(Len(aPeriodos),2,0)
EndIf
cPer2 := A650DTOPER(dPrazoCp)
If cPer1 >= cPer2
	cPer2 := IIf(Val(cPer2)<1,"01",cPer2)
	cPer2 := IIf(Val(cPer2)> Len(aPeriodos),StrZero(Len(aPeriodos),2,0),cPer2)
	dMenor := aPeriodos[Val(cPer2)]
Else
	cPeriodo := A650DTOPER(dMenor)
	If Len(cPeriodo)>2
		cPeriodo	:= SubStr(cPeriodo,2,2)
	EndIf			
	dbSelectArea("TR2")
	dbSeek(cProduto+cPeriodo)
	RecLock("TR2",TR2->(Eof()))
	Replace T2_PRODUTO With cProduto,T2_PERIODO WITH cPeriodo,T2_QTDE With nQuant
	MsUnLock()
EndIf
SB1->(dbGoto(nRegB1))
SG1->(dbGoto(nRegG1))
Return(dMenor)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A710GRSH5  ³ Autor ³ Ary Medeiros         ³ Data ³ 04/09/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710GRSH5(cProduto,dDataProd,nQuant,cOpcionais,lOp)
Local cAlias := Alias()
Local dDataRec := dDataProd - CalcPrazo(cProduto,nQuant)
Local nRegG1:=SG1->(Recno()),nRegB1 := SB1->(Recno()),nRegG1A,lEof, nTenho
Local nNeces:=0
Local cPeriodo := A650DtoPer(dDataProd)

Static nRecursiva
nRecursiva := If(nRecursiva == Nil, 1, nRecursiva + 1)	
If Len(cPeriodo)>2
	cPeriodo	:= SubStr(cPeriodo,2,2)
EndIf			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Opcionais utilizados devem ser considerados em     ³
//³ todos os niveis da estrutura                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOpcionais:=IIF(cOpcionais == NIL,CriaVar("G1_OPC"),cOpcionais)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se explode necessidades por empenho       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lOp:=IIF(lOp == NIL,.F.,lOp .And. lEmpenho)

If !lOp
	dbSelectArea("SB1")
	dbSeek(xFilial("SB1")+cProduto)
	dbSelectArea("SG1")
	dbSeek(xFilial("SG1")+cProduto)
	Do While !Eof() .and. xFilial("SG1")+cProduto == SG1->G1_FILIAL+SG1->G1_COD
		If A710NAOMRP(SG1->G1_COMP)
			dbSkip()
			Loop
		EndIf
		nNeces := ExplEstr(nQuant,dDataProd,cOpcionais)
		nRegG1a := Recno()
		dbSeek(xFilial("SG1")+SG1->G1_COMP)
		leof:= Eof()
		dbGoto(nRegG1a)
		If A710FANTASMA(SG1->G1_COMP)
			A710GRSH5(SG1->G1_COMP,dDataRec,nNeces,cOpcionais)
		Else
			If !lEof
				nTenho := A710Saldo(SG1->G1_COMP,dDataRec-CalcPrazo(SG1->G1_COMP))
				If nNeces > nTenho
					A710ENTPI(SG1->G1_COMP,dDataRec,nNeces-nTenho)
					A710GRSH5(SG1->G1_COMP,dDataRec,nNeces-nTenho,cOpcionais)
				EndIf
			EndIf
			dbGoto(nRegG1a)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Funcao para Controle de Opcionais                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nRecursiva == 1 .Or. nPar01 == 1 .Or. A710FANTASMA(SG1->G1_COD)
				A710Opc(cPeriodo,SG1->G1_COMP,cOpcionais,nNeces,SG1->G1_COD)
				A710SH5SAI(SG1->G1_COMP,dDataRec,nNeces)
			Endif	
		EndIf
		dbSelectArea("SG1")
		dbSkip()
	EndDo
	SB1->(dbGoto(nRegB1))
	SG1->(dbGoto(nRegG1))
	dbSelectArea(cAlias)
Else
	dbSelectArea("SD4")
	dbSetOrder(2)
	dbSeek(xFilial("SD4")+SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN+SC2->C2_ITEMGRD)
	Do While !Eof() .And. D4_FILIAL+D4_OP == xFilial("SD4")+SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN+SC2->C2_ITEMGRD
		If A710NAOMRP(SD4->D4_COD)
			SD4->(dbSkip())
			Loop
		EndIf
		A710SH5SAI(SD4->D4_COD,SD4->D4_DATA,SD4->D4_QUANT)
		SD4->(dbSkip())
	EndDo
EndIf
nRecursiva --
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A710SH5SAI ³ Autor ³ Ary Medeiros         ³ Data ³ 04/09/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710SH5SAI(cProduto,dData,nQuant)
Local cPeriodo := A650DTOPER(dData)
Local cCampo
Local aArea:={Alias(),IndexOrd(),Recno()}


If dData < aPeriodos[1]
	A710GravaOco(STR0098 + cProduto + STR0102 + dtoc(dData) ) //"Produto "###" deveria ter sido comprado em "
Endif	

If !Empty(cPeriodo)
	If Len(cPeriodo)>2
		cPeriodo	:= SubStr(cPeriodo,2,2)
	EndIf			
	cCampo := "H5_PER"+cPeriodo
	dbSelectArea("SH5")
	dbSetOrder(1)
	dbSeek(cProduto+"3")
	If !Found()
		A710Cria(cProduto)
		dbSetOrder(1)
		dbSeek(cProduto+"3")
	EndIf
	Replace &cCampo with &cCampo + nQuant
EndIf
dbSelectArea(aArea[1])
dbSetOrder(aArea[2])
dbGoto(aArea[3])
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A710SH5ENT ³ Autor ³ Ary Medeiros         ³ Data ³ 04/09/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710SH5ENT(cProduto,dData,nQuant)
Local cPeriodo := A650DTOPER(dData)
Local cCampo

If !Empty(cPeriodo)
	If Len(cPeriodo)>2
		cPeriodo	:= SubStr(cPeriodo,2,2)
	EndIf			

	cCampo := "H5_PER"+cPeriodo
	dbSelectArea("SH5")
	dbSeek(cProduto+"2")
	If !Found()
		A710Cria(cProduto)
		dbSeek(cProduto+"2")
	EndIf
	Replace &cCampo with &cCampo + nQuant
EndIf

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A710FANTASM³ Autor ³ Ary Medeiros         ³ Data ³ 04/09/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710FANTASMA(cProduto)
Local nRegB1 := SB1->(Recno()),lRet:=.F.,nRegG1:=SG1->(Recno())
SB1->(dbSeek(xFilial("SB1")+cProduto))

If RetFldProd(SB1->B1_COD,"B1_FANTASM") == "S"
	lRet := .T.
ElseIf !lGeraPi
	SG1->(dbSeek(xFilial("SG1")+cProduto))
	lRet := SG1->(Found())
EndIf
SB1->(dbGoto(nRegB1))
SG1->(dbGoto(nRegG1))
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A710SLDSH5 ³ Autor ³ Ary Medeiros         ³ Data ³ 04/09/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710SLDSH5(cProduto)
Local nSaldo := 0,aEntrada:={},aSaida:={},aSaldo:={},nPeriodo,i

dbSelectArea("SH5")
dbSeek(cProduto+"2")
For i:=1 to Len(aPeriodos)
	If Found()
		AADD ( aEntrada,  &("H5_PER"+Strzero(i,2)) )
	Else
		AADD ( aEntrada,  0 )
	EndIf
Next

dbSelectArea("SH5")
dbSetOrder(1)
dbSeek(cProduto+"3")
For i:=1 to Len(aPeriodos)
	If Found()
		AADD ( aSaida,  &("H5_PER"+Strzero(i,2)) )
	Else
		AADD ( aSaida,  0 )
	EndIf
Next
dbSelectArea("TR2")
dbSeek(cProduto)

While !Eof() .and. cProduto == T2_PRODUTO
	nPeriodo := Val(T2_PERIODO)
	aSaida [ nPeriodo ] += T2_QTDE
	dbSkip()
End

dbSelectArea("TR3")
dbSeek(cProduto)

While !Eof() .and. cProduto == T3_PRODUTO
	If Empty(T3_PERIODO)
		nPeriodo:=Len(aEntrada)
	Else
		nPeriodo:=Val(T3_PERIODO)
	EndIf
	aEntrada [ nPeriodo ] += T3_QTDE
	dbSkip()
End

dbSelectArea("SH5")
dbSeek(cProduto+"1")
If Found()
	nSaldo := H5_PER01
Else
	nSaldo = 0
EndIf

For i:= 1 to Len(aPeriodos)
	If i != 1
		AADD ( aSaldo , aSaldo[i-1]+aEntrada[i]-aSaida[i] )
	Else
		AADD ( aSaldo , nSaldo+aEntrada[i]-aSaida[i])
	EndIf
Next
Return(aSaldo)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A710NAOMRP ³ Autor ³ Ary Medeiros         ³ Data ³ 04/09/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710NAOMRP(cProduto)
Local nRegB1 :=SB1->(Recno()),lRet := .F.
SB1->( dbSeek(xFilial("SB1")+cProduto) )
If !M710AvalProd()
	lRet := .T.
EndIf
SB1->( dbGoto(nRegB1) )
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A710ENTPI  ³ Autor ³ Ary Medeiros         ³ Data ³ 04/09/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Simula como se fosse a entrada do SH5                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710ENTPI(cProduto,dData,nQuant)
Local cPeriodo := A650DtoPer(dData)

If Len(cPeriodo)>2
	cPeriodo	:= SubStr(cPeriodo,2,2)
EndIf			
dbSelectArea("TR3")
dbSeek(cProduto+cPeriodo)
If Eof()
	REcLock("TR3",.T.)
Else
	Reclock("TR3")
EndIf
Replace T3_PRODUTO With cProduto, T3_PERIODO With cPeriodo,T3_QTDE With T3_QTDE+nQuant
MsUnLock()
Return Nil

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A710Visual  ³ Autor ³ Waldemiro L. Lustosa³ Data ³ 08/02/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de montagem de array aperiodos para Visual          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA711                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710Visual()
Local i, dInicio, cArquivo,cFileOpc
Local cDrvSH5

#IFDEF WNTX
	cDrvSh5 := "DBFNTX"
#ENDIF
#IFDEF WCDX
	cDrvSh5 := "DBFCDX"
#ENDIF
#IFDEF WCODEBASE
	cDrvSh5 := "DBFCDXTTS"
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta arquivo de Opcionais                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aPeriodos := {}
dbSelectArea("SX2")
dbSeek("SH")
cFileOpc := RetArq(cDrvSH5,AllTrim(X2_PATH)+"OPC"+Substr(cNumEmp,1,2)+"0",.t.)
If MSFile(cFileOpc,,cDrvSH5)
	dbUseArea( .T.,cDrvSH5,cFileOpc,"OPC",If(.F. .OR. .T., !.T., NIL), .F. )
	If !Used()
		Help(" ",1,"OPCEmUso")
		Return NIL
	EndIf
Else
	Help(" ",1,"A710OPC")
	Return NIL
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a existencias dos indices                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !File(FileNoExt(cFileOpc)+"1"+OrdBagExt())
	IndRegua("OPC",FileNoExt(cFileOpc)+"1","PERIODO+PRODUTO+OPCIONAL+PRODPAI",,,STR0057)	//"Selecionando Registros..."
EndIf
dbSetIndex( FileNoExt(cFileOpc)+"1"+OrdBagExt() )
If !File(FileNoExt(cFileOpc)+"2"+OrdBagExt())
	IndRegua("OPC",FileNoExt(cFileOpc)+"2","PERIODO+PRODPAI+PRODUTO+OPCIONAL",,,STR0057)	//"Selecionando Registros..."
EndIf
dbSetIndex( FileNoExt(cFileOpc)+"2"+OrdBagExt() )
If !File(FileNoExt(cFileOpc)+"3"+OrdBagExt())
	IndRegua("OPC",FileNoExt(cFileOpc)+"3","PERIODO+PRODUTO",,,STR0057)							//"Selecionando Registros..."
EndIf
dbSetIndex( FileNoExt(cFileOpc)+"1"+OrdBagExt() )
dbSetIndex( FileNoExt(cFileOpc)+"2"+OrdBagExt() )
dbSetIndex( FileNoExt(cFileOpc)+"3"+OrdBagExt() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta arquivo principal da projecao                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aPeriodos := {}
dbSelectArea("SX2")
dbSeek("SH")
cArquivo := RetArq(cDrvSH5,AllTrim(X2_PATH)+"SH5"+Substr(cNumEmp,1,2)+"0",.t.)
If MSFile(cArquivo,,cDrvSH5)
	dbUseArea( .T.,cDrvSH5, cArquivo, "SH5", If(.F. .OR. .T., !.T., NIL), .F. )
	If !Used()
		Help(" ",1,"SH5EmUso")
		Return NIL
	EndIf
Else
	Help(" ",1,"A710SH5")
	Return NIL
EndIf
If !File(FileNoExt(cArquivo)+"1"+OrdBagExt())
	IndRegua("SH5",FileNoExt(cArquivo)+"1","H5_PRODUTO+H5_ORDEM",,,STR0057)	//"Selecionando Registros..."
EndIf
If !File(FileNoExt(cArquivo)+"2"+OrdBagExt())
	IndRegua("SH5",FileNoExt(cArquivo)+"2","H5_NIVEL+H5_PRODUTO+H5_ORDEM",,,STR0057)	//"Selecionando Registros..."
EndIf
dbSetIndex(FileNoExt(cArquivo)+"1"+OrdBagExt())
dbSetIndex(FileNoExt(cArquivo)+"2"+OrdBagExt())

A710OpenNec()
dbSelectArea("SH5")

dbSetOrder(1)
dbGoTop()
nTipo := SH5->H5_TIPOPER
dInicio := SH5->H5_DTINI
aOpcoes[2][1] := Val(SH5->H5_TIPO)
If (nTipo == 2)                         // Semanal
	While Dow(dInicio)!=2
		dInicio--
	end
ElseIf (nTipo == 3) .or. (nTipo=4)      // Quinzenal ou Mensal
	dInicio:= CtoD("01"+Substr(Dtoc(dInicio),3,6),"ddmmyy")
ElseIf (nTipo == 5)                     // Trimestral
	If Month(dInicio) < 4
		dInicio := CtoD("01/01/"+Substr(DtoC(dInicio),7,2),"ddmmyy")
	ElseIf (Month(dInicio) >= 4) .and. (Month(dInicio) < 7)
		dInicio := CtoD("01/04/"+Substr(DtoC(dInicio),7,2),"ddmmyy")
	ElseIf (Month(dInicio) >= 7) .and. (Month(dInicio) < 10)
		dInicio := CtoD("01/07/"+Substr(DtoC(dInicio),7,2),"ddmmyy")
	ElseIf (Month(dInicio) >=10)
		dInicio := CtoD("01/10/"+Substr(DtoC(dInicio),7,2),"ddmmyy")
	EndIf
ElseIf (nTipo == 6)                     // Semestral
	If Month(dInicio) <= 6
		dInicio := CtoD("01/01/"+Substr(DtoC(dInicio),7,2),"ddmmyy")
	Else
		dInicio := CtoD("01/07/"+Substr(DtoC(dInicio),7,2),"ddmmyy")
	EndIf
EndIf
If nTipo != 7
	For i := 1 to aOpcoes[2][1]
		AADD(aPeriodos,dInicio)
		If nTipo == 1
			dInicio ++
			While !lConsSabDom .And. ( DOW(dInicio) == 1 .or. DOW(dInicio) == 7 )
				dInicio++
			end
		ElseIf nTipo == 2
			dInicio+=7
		ElseIf nTipo == 3
			dInicio := CtoD(If(Substr(DtoC(dInicio),1,2)="01","15"+Substr(DtoC(dInicio),3,6),;
				"01/"+If(Month(dInicio)+1<=12,StrZero(Month(dInicio)+1,2)+"/"+;
				SubStr(DtoC(dInicio),7,2),"01/"+Substr(Str(Year(dInicio)+1,4),3,2))),"ddmmyy")
		ElseIf nTipo == 4
			dInicio := CtoD("01/"+If(Month(dInicio)+1<=12,StrZero(Month(dInicio)+1,2)+;
				"/"+Substr(Str(Year(dInicio),4),3,2),"01/"+Substr(Str(Year(dInicio)+1,4),3,2)),"ddmmyy")
		ElseIf nTipo == 5
			dInicio := CtoD("01/"+If(Month(dInicio)+3<=12,StrZero(Month(dInicio)+3,2)+;
				"/"+Substr(Str(Year(dInicio),4),3,2),"01/"+Substr(Str(Year(dInicio)+1,4),3,2)),"ddmmyy")
		ElseIf nTipo == 6
			dInicio := CtoD("01/"+If(Month(dInicio)+6<=12,StrZero(Month(dInicio)+6,2)+;
				"/"+Substr(Str(Year(dInicio),4),3,2),"01/"+Substr(Str(Year(dInicio)+1,4),3,2)),"ddmmyy")
		EndIf
	Next i
Else
	dbSelectArea("SH5")
	dbGoTop()
	cTipo := H5_TIPO
	While !Eof() .And. H5_TIPO == cTipo
		AADD(aPeriodos,H5_DTINI)
		dbSkip()
	End
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a existencias dos indices                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !File(FileNoExt(cArquivo)+"1"+OrdBagExt())
	IndRegua("SH5",FileNoExt(cArquivo)+"1","H5_PRODUTO+H5_ORDEM",,,STR0057)	//"Selecionando Registros..."
EndIf
dbSetIndex(FileNoExt(cArquivo)+"1"+OrdBagExt())

If !File(FileNoExt(cArquivo)+"2"+OrdBagExt())
	IndRegua("SH5",FileNoExt(cArquivo)+"2","H5_NIVEL+H5_PRODUTO+H5_ORDEM",,,STR0057)	//"Selecionando Registros..."
EndIf
dbSetIndex(FileNoExt(cArquivo)+"2"+OrdBagExt())
cSelPer:=cSelPerSC:=Replicate("û",Len(aPeriodos))
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A710Saldo³ Autor ³ Wilson Junior         ³ Data ³ 12/02/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica saldo antes de gerar Entrada/Saida                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA711                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A710Saldo(cCod,dData,nQuant)
Local nRet := 0, aSaldo, nPeriodo, ni

If dData < dDatabase
	Return 0
EndIf

aSaldo := A710SLDSH5(cCod)
nPeriodo := Val(A650DtoPer(A710DtOp()))
nPeriodo := IIf(nPeriodo < 1,1,nPeriodo)

If nPeriodo > Len(aPeriodos)
	Return aSaldo[Len(aSaldo)]
EndIf

nRet := aSaldo[nPeriodo]   // Pegar o menor saldo deste periodo para frente
For ni:= nPeriodo to Len(aSaldo)
	If aSaldo[ni] < nRet
		nRet := aSaldo[ni]
	EndIf
Next
Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A710Opc  ³ Autor ³Rodrigo de A. Sartorio ³ Data ³ 27/08/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza caso necessario o arquivo de Opcionais            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA711                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710Opc(cPeriodo,cProduto,cOpcionais,nQuant,cProdPai)
LOCAL cAlias:=Alias()
cProdPai:=IF(cProdPai == NIL,cProduto,cProdPai)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava registro somente se os opcionais estiverem preenchidos e a  ³
//³quantidade for maior que zero                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cOpcionais) .And. nQuant # 0
	If ValType(cPeriodo) == "N"
		cPeriodo:=StrZero(cPeriodo,2)
	EndIf
	nRet:=A710SIniOpc(cProduto,cOPcionais,nQuant,"2")
	If QtdComp(nRet) < QtdComp(nQuant)
		dbSelectArea("OPC")
		dbSetOrder(1)
		If dbSeek(cPeriodo+cProduto+cOpcionais+cProdPai)
			RecLock("OPC",.F.)
		Else
			RecLock("OPC",.T.)
			Replace PERIODO With cPeriodo
			Replace PRODUTO With cProduto
			Replace PRODPAI With cProdPai
			Replace OPCIONAL With cOpcionais
		EndIf
		Replace QUANTIDADE With QUANTIDADE+(nQuant-nRet)
		MsUnlock()
	EndIf
EndIf
dbSelectArea(cAlias)
RETURN

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A710ArqOpc³ Autor ³Rodrigo de A. Sartorio ³ Data ³ 28/08/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Acerto o arquivo de opcionais                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA711                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710ArqOpc()
Local cAlias:=Alias()
dbSelectArea("OPC")
dbGotop()
Do While !Eof()
	If Empty(OPCIONAL)
		RecLock("OPC",.F.,.T.)
		dbDelete()
		MsUnlock()
	EndIf
	dbSkip()
EndDo
dbSelectArea(cAlias)
RETURN

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M710AvalProd³ Autor ³Rodrigo de A. Sartorio ³ Data ³ 29/11/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Avalia se Produto devera ser Considerado ou Nao no MRP       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA711                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M710AvalProd()
Static lMT710B1
Local lRet:=(SB1->B1_TIPO$cStrTipo) .And. (SB1->B1_GRUPO$cStrGrupo) .And. (RetFldProd(SB1->B1_COD,"B1_MRP")$" S")

lMT710B1:=If(ValType(lMT710B1) == "L",lMT710B1,ExistBlock("MT710B1"))

// Executa P.E. para tratar filtro do SB1
If lRet .And. lMT710B1
	lRet:=ExecBlock("MT710B1",.F.,.F.,SB1->B1_COD)
	If ValType(lRet) # "L"
		lRet:=.T.
	EndIf
EndIf
Return lRet


Static Function CriaTr2()
Local aStru

IF Select("TR2") > 0
	dbSelectArea("TR2")
	dbCloseArea()
Endif

aStru:={}
AADD(aStru ,{"T2_PRODUTO","C",15,0})
AADD(aStru ,{"T2_PERIODO","C",2,0})
AADD(aStru ,{"T2_QTDE","N",18,5})
cArquivo := CriaTrab(aStru,.T.)
Use &cArquivo Alias TR2 Exclusive New Via __LocalDriver
IndRegua("TR2",cArquivo,"T2_PRODUTO+T2_PERIODO",,,STR0057)	//"Selecionando Registros..."
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A710Dtop    ³ Autor ³Rodrigo de A. Sartorio ³ Data ³ 08/08/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Avalia qual data deve ser utilizada para posiciona OP        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA711                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710DtOp()
RETURN IF(Empty(SC2->C2_DATAJF),SC2->C2_DATPRF,SC2->C2_DATAJF)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A710GravaLog³ Autor ³Marcelo Antonio Iuspa  ³ Data ³ 21/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava arquivo de Log com ocorrencias MRP                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA711                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710GravaOco(cTexto)
Local cCr := Chr(13) + Chr(10)
Static nHdl
If nHdl == Nil .Or. ! File(cArqLog)
	nHdl := MSFCreate(cArqLog, 0)
Endif	
If cTexto == Nil
	fClose(nHdl)
Else	
	do While "  " $ cTexto
		cTexto := StrTran(cTexto, "  ", " ")
	Enddo	
	fWrite(nHdl, cTexto + cCr)
Endif	
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CalcPrazo2  ³ Autor ³Marcelo Antonio Iuspa  ³ Data ³ 22/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Calcula o Prazo de entrega baseando na estrutura e saldos    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA711                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CalcPrazo1(cProduto, nNeces)
Local aEstru := {}, cSeek, x, nPos, nRet
dbSelectArea("SG1")
dbSetOrder(1)
dbSeek(cSeek := xFilial("SG1") + cProduto)
Do While ! Eof() .And. cSeek == G1_FILIAL + G1_COD
	Aadd(aEstru, {G1_COMP, G1_QUANT * nNeces, 0})
	dbSkip()
Enddo	
For x := 1 to Len(aEstru)
	If dbSeek(cSeek := xFilial("SG1") + aEstru[x, 1])
		Do While ! Eof() .And. cSeek == G1_FILIAL + G1_COD
			If (nPos := aScan(aEstru, {|a| a[1] == G1_COMP})) = 0
				Aadd(aEstru, {G1_COMP, 0, 0})
				nPos := Len(aEstru)
			Endif
			aEstru[nPos, 2] += G1_QUANT * aEstru[x, 2]
			dbSkip()
		Enddo
	Endif
Next				
For x := 1 to Len(aEstru)
	SB2->(dbSeek(xFilial("SB2") + aEstru[x,1]))
	If SaldoSB2() < aEstru[x, 2]
		aEstru[x, 3] := CalcPrazo(aEstru[x, 1], aEstru[x, 2])
	Endif
Next
aEstru := aSort(aEstru,,, {|a,b| a[3] > b[3]})
nRet := If(Len(aEstru)>0,aEstru[1,3],0)
Return(nRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A710ShowOcr ³ Autor ³Marcelo Antonio Iuspa  ³ Data ³ 22/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe as ocorrencias na tela                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA711                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710ShowOCR()
Local cFile := "MRP.OCR"
Local cString
Local i,aOcorr:={},oOcorr
Local oDlg
Local nNumLinhas

If !File(cFile)
	Aviso('A710ShowOCR', STR0103+AllTrim(cFile)+STR0104, {'Ok'}) //'Arquivo de ocorrencias '###' nao encontrado.'
	Return
Endif

cString := MemoRead(cFile)
nNumLinhas := MlCount(cString)
// Monta array para ListBox
For i:=1 to nNumLinhas
	AADD(aOcorr,OemToAnsi(MemoLine(cString,63,i)))
Next i
If Len(aOcorr)>0
	DEFINE MSDIALOG oDlg TITLE STR0097 From 8,05 To 20,65 OF oMainWnd //"Ocorrencias"
	@ 1,001 LISTBOX oOcorr Fields HEADER Space(63) SIZE 190,70
	oOcorr:SetArray(aOcorr)
	oOcorr:bLine := { || {aOcorr[oOcorr:nAT]} }
	DEFINE SBUTTON FROM 18,202 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg
	DEFINE SBUTTON FROM 31,202 TYPE 6 ACTION (A710ImpOcorr(aOcorr),oDlg:End()) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg
Else
	Aviso('A710ShowOCR', STR0105, {'Ok'})	 //'Nao foram geradas ocorrencias.'
EndIf	
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A710ImpOcorr³ Autor ³Marcelo Antonio Iuspa³ Data ³ 22/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio que imprime as ocorrencias                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA711                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710ImpOcorr(aOcorr)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL titulo   := STR0106 //"Relatorio de Ocorrencias"
LOCAL cDesc1   := STR0107 //"Emite a relacao das ocorrencias encontradas durante o processamento"
LOCAL cDesc2   := STR0108 //"da rotina MRP."
LOCAL cDesc3   := ""
LOCAL cString  := "SB1"
LOCAL wnrel    := "A710OCOR"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis tipo Private padrao de todos os relatorios         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aReturn:= {STR0109, 1,STR0110, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
PRIVATE nLastKey:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:=SetPrint(cString,wnrel,"",@titulo,cDesc1,cDesc2,cDesc3,.F.,,,,,,.F.)

SetDefault(aReturn,cString)

RptStatus({|lEnd| A710Imp(@lEnd,wnRel,titulo,aOcorr)},titulo)
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A710Imp  ³ Autor ³ Marcelo Antonio Iuspa ³ Data ³ 22/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA711                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A710Imp(lEnd,WnRel,titulo,aOcorr)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis locais exclusivas deste programa                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL Tamanho  := "P"
LOCAL nTipo    := 0
LOCAL cRodaTxt := STR0111 //"Ocorrencia"
LOCAL nLinhas  := 0
Local i

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetRegua(Len(aOcorr))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE li := 80 ,m_pag := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o cabecalho.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cabec1 := STR0111 //"OCORRENCIA"

For i:=1 To Len(aOcorr)
	If li > 58
		cabec(titulo,cabec1,"",wnrel,Tamanho,nTipo)
	EndIf
	@ li,00 PSay aOcorr[i]
	nLinhas++
	li++
Next i

IF li != 80
	Roda(nLinhas,cRodaTxt,Tamanho)
EndIF

Set Device to Screen

If aReturn[5] = 1
	Set Printer To
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A710Necess³ Autor ³ Marcelo Antonio Iuspa ³ Data ³ 25/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Preenche array private aNec com a necessidade do produto   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA711                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710Necess
Local nPer := 0
Local aNec := {}
Local nNec := 0
Local aAre := {Alias(), SH5->(RecNo())}
Local x
dbSelectArea("SH5")
aEval(dbStruct(), {|x| nPer := If("H5_PER" $ x[1], Max(Val(StrTran(x[1], "H5_PER", "")), nPer), nPer)})
dbGoTop()
dbSkip()
do While ! Eof()
	dbSkip(4)
	For x := 1 to nPer
		If (nNec := FieldGet(FieldPos("H5_PER" + StrZero(nPer, 2)))) > 0
			Aadd(aNec, {H5_PRODUTO, StrZero(nPer, 2), nNec})
		Endif
	Next
	dbSkip(2)
Enddo			
dbGoto(aAre[2])
dbSelectArea(aAre[1])	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A710IniOpc³ Autor ³ Rodrigo Sartorio      ³ Data ³ 16/09/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Efetua controle de saldo por opcional                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Produto, Opcional, quan. e tipo 1 - Soma Saldo 2 - Subtr Sal³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA710                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710SIniOpc(cCod,cOPc,nQuant,cTipo)
Local nret:=0
Local i
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona registro em array totalizador por produto³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSalIniOpc[Len(aSalIniOPc)]) > 4095
	AADD(aSalIniOPc,{})
EndIf
For i:=1 to Len(aSalIniOpc)
	nAchouOPC:=ASCAN(aSalIniOpc[i],{ |x| x[1] == cCod .And. x[2] == cOpc})
	If nAchouOPC != 0
		If cTipo == "1"
			aSalIniOpc[i,nAchouOPC,3] += nQuant
		Else
			nRet :=	Min(aSalIniOpc[i,nAchouOPC,3],nQuant)
			aSalIniOpc[i,nAchouOPC,3] -= nRet
		EndIf
		Exit
	EndIf
Next i
If nAchouOPC ==0 .And. cTipo == "1"
	AADD(aSalIniOPc[Len(aSalIniOPc)],{cCod,cOPc,nQuant})
EndIf
RETURN nRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A710NecEst³ Autor ³ Marcelo Iuspa         ³ Data ³ 16/09/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna ou atualiza quantidade por estrutura                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA710                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710NecEst(cComp, cPeriodo, nQuant)
Local aArea := GetArea()
Local lGrava:= nQuant # Nil .And. nQuant > 0
Local nRet  := 0
dbSelectArea("SHF")
If ! dbSeek(cComp+cPeriodo) .And. lGrava
	dbAppend()
	SHF->PRODUTO := cComp
	SHF->PERIODO := cPeriodo
Endif	
If lGrava
	SHF->QUANT := SHF->QUANT + nQuant
Endif	
nRet := If(! Eof(), SHF->QUANT, 0)
RestArea(aArea)
Return(nRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A710OpenNec³ Autor ³ Marcelo Iuspa         ³ Data ³ 16/09/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria/Abre arquivo SHF e indices para controle de necessidade ³±±
±±³          ³por estrutura                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA710                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A710OpenNec(lErase)
Local cDir    := Nil
Local cFile   := "SHF" + Substr(cNumEmp,1,2)+"0"
Local cArqDBF := Nil
Local cArqInd := Nil
Local cDrvSH5 := "DBFCDX"
Local aAreSX2 := {SX2->(IndexOrd()), SX2->(RecNo())}
Local aTamOP  := TamSX3("C2_QUANT")
Local cAlias  := Alias()

#IFDEF WNTX
	cDrvSh5 := "DBFNTX"
#ENDIF
#IFDEF WCDX
	cDrvSh5 := "DBFCDX"
#ENDIF
#IFDEF WAXS
	cDrvSh5 := "DBFCDXAX"
#ENDIF
#IFDEF WCODEBASE
	cDrvSh5 := "DBFCDXTTS"
#ENDIF

SX2->(dbSetOrder(1))
SX2->(dbSeek("SH"))
cDir := AllTrim(SX2->X2_PATH)

SX2->(dbSetOrder(aAreSX2[1]))
SX2->(dbGoto(    aAreSX2[2]))

cArqDBF := REtArq(cDrvSH5,cDir + cFile,.t.)
cArqInd := FileNoExt(cArqDBF) + "1" + OrdBagExt()

If ! File(cArqDBF) .Or. (lErase # Nil .And. lErase)
	If Select("SHF") > 0
		SHF->(dbCloseArea())
	Endif
	dbCreate(	cArqDBF, ;
		{	{"PRODUTO", "C", Len(SB1->B1_COD), 0}, ;
		{"PERIODO", "C", 2, 0}, ;
		{"QUANT"  , "N", aTamOP[1]+2,aTamOP[2]}})
	fErase(cArqInd)
Endif
dbUseArea( .T.,cDrvSh5, cArqDBF,"SHF", .F.,.F.)
If ! File(cArqInd)
	IndRegua("SHF",FileNoExt(cArqInd)+"1","PRODUTO+PERIODO",,,STR0057)	//"Selecionando Registros..."
Else
	dbClearIndex()
	dbSetIndex( cArqInd )
Endif
dbSelectArea(cAlias)	
Return(.T.)
