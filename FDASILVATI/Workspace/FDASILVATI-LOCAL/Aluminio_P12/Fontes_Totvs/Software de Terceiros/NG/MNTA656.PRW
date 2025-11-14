#INCLUDE "MNTA656.ch"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'

#DEFINE _nVERSAO 96 // Versao do fonte

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTA656

Programa de digitação de abastecimentos em Lote de posto interno

@author Evaldo Cevinscki Jr.
@since 17/10/2008
@version 1.0
@sample MNTFrota
@return True
/*/
//---------------------------------------------------------------------
Function MNTA656()

	//Guarda conteudo e declara variaveis padroes
	Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)

	//Parametros SX6 utilizados
	Private cConEst    := AllTrim(GetMv("MV_ESTHOME"))
	Private lRastr     := Alltrim(GetMv("MV_RASTRO")) == "S" .And. Alltrim(GetMv("MV_NGMNTES")) == "S"
	Private cIntMntEst := AllTrim(GetMv("MV_NGMNTES"))
	Private cGeraPrev  := AllTrim(GETMv("MV_NGGERPR"))
	Private cUsaInt3   := AllTrim(GetMv("MV_NGMNTES"))
	Private lESTNEGA   := AllTrim(GetMv("MV_ESTNEG")) == "S"
	Private cCGenerico := GetNewPar("MV_NGCCGEN","N")
	Private lMultEmp   := GetNewPar("MV_NGMULEM","N") == "S"
	Private cTipMot    := GetNewPar("MV_NGMOTAB","1")
	Private lUtiFrota  := GetNewPar("MV_NGMNTFR","N") == "S"
	Private cContab    := GetMv("MV_MCONTAB")
	Private cTabCC     := If(CtbInUse(), "CTT", "SI3")

	Private oDlg1
	Private nCapTan  := 0
	Private cCodCom  := " "
	Private cFilBem  := "  "
	Private lCORRET  := .T.
	Private aOldCols := {}
	Private aIndTTA  := {}
	Private cRetPar  := " "

	Private lRotAbast  := .T.
	Private lNaoAlt656 := .T.
	Private lRegVir    := .F.
	Private nDifVir    := 0

	//Modo das tabelas utilizadas
	Private cModoCC  := NGSX2MODO(cTabCC)
	Private cModoDA4 := NGSX2MODO("DA4")
	Private cModoSB1 := NGSX2MODO("SB1")
	Private cModoSB2 := NGSX2MODO("SB2")
	Private cModoSD3 := NGSX2MODO("SD3")
	Private cModoST9 := NGSX2MODO("ST9")
	Private cModoTT8 := NGSX2MODO("TT8")
	Private cModoTQI := NGSX2MODO("TQI")
	Private cModoTQJ := NGSX2MODO("TQJ")
	Private cModoTQN := NGSX2MODO("TQN")
	Private nTamTable  := Len(cArqTab)

	Private aFilEmp := {}
	Private cEmpTTM := ''
	Private cFilTTM := ''

	Private cMotGer    := AllTrim(GetMv("MV_NGMOTGE"))  //CPF do motorista generico
	Private cMotorista := Space(06)

	//Define o cabecalho da tela de atualizacoes
	Private cCadastro := OemtoAnsi(STR0001) //"Abastecimento de Posto Interno em Lote"
	Private aChkDel   := {}
	Private aRotina   := MenuDef()
	Private cProComb	:= ""
	Private lChkLote	:= .F.
	Private aRastro	:= {}
	Private aQtdRas	:= {}
	Private aBensLocks := {}
	Private lUPDMNTB8 := NGCADICBASE("TPE_SITUAC", "A", "TPE", .F.)

	Private lUPDMNTC1 := NGCADICBASE("TTH_CCUSTO", "A", "TTH",.F.)
	Private cTTHCusto := ""
	Private cBEMHIST := ""
	Private cProduto := AllTrim(STR0018)
	Private cFiliST9 := xFilial("ST9")	//Variável utilizada em chamadas de função do MNTA655

	Private dBlQMov := SuperGetMV("MV_DBLQMOV",.F.,CtoD("  /  /    "))//Data de bloqueio das movimentações

	Private lUPDMNTC5	:= NGCADICBASE("TT8_TIPO", "A", "TT8",.F.)
	Private cPerg := "MNTA656   "
	Private dDtQDAB
	Private cHQDAB

	f656Param()

/*	dbSelectArea("SX1")
	dbSetOrder(01)
	If dbSeek(cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"01")
		MV_PAR01 := SToD(X1_CNT01)
	Else
		MV_PAR01 := CToD("  /  /    ")
	EndIf
	If dbSeek(cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"02")
		MV_PAR02 := Trim(X1_CNT01)
	Else
		MV_PAR02 := "  :  "
	EndIf

	dDtQDAB := MV_PAR01
	cHQDAB := MV_PAR02*/

	//Faz Alteracoes no dicionario
	MNTA655ATU()
	MNTA656ATU()

	If !Empty(cMotGer)
		dbSelectArea("DA4")
		dbSetOrder(3)
		If dbSeek(xFilial("DA4")+cMotGer)
			cMotorista := DA4->DA4_COD
		EndIf
	EndIf

	//Endereca a funcao de BROWSE
	dbSelectArea("TTA")//Nome da tabela usada
	dbSetOrder(1)

	If NGCADICBASE("TTA_ORIGEM", "A", "TTA", .F.)
		Set Filter To TTA->TTA_ORIGEM <> 'MNTA681'
	EndIf

	mBrowse(6,1,22,75,"TTA")

	//Retorna conteudo de variaveis padroes
	NGRETURNPRM(aNGBEGINPRM)

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MNTA656INC³ Autor ³ Evaldo Cevinscki Jr.  ³ Data ³ 17/10/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de inclusao,alteracao e exclusao de abastecimento em³±±
±±³          ³ lote                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias - Alias                                             ³±±
±±³          ³ nRecno - Recno do registro                                 ³±±
±±³          ³ nOpcx  - Opcao selecionada no menu                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA656                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTA656INC(cAlias,nRecno,nOpcx)

	Local cOldEmp   := cEmpAnt
	Local cOldFil   := cFilAnt
	Local nOpc      := GD_INSERT+GD_DELETE+GD_UPDATE
	Local cBlKDesc  := "{|| MNTA656WHD()}"
	Local cBlKWhen  := "{|| MNTA656WHE()}"
	Local cBlKTudo  := "{|| MNTA656BLO()}"
	Local cBlKWIA   := "{|| MNTA656WIA()}"
	Local cBlkLub   := "{|| MNT656LAN()}"
	Local cBlkTq    := "{|| MNT656TPLUB()}"
	Local nOpca     := 0
	Local aFilEmp   := {}
	Local nRecTTA
	Local cCondHod
	Local lMMoeda   := NGCADICBASE("TL_MOEDA","A","STL",.F.)
	Local aCstMoeda := {}
	Local nJ := 0
	Local nI := 0
	Local Nx := 0
	Local aArea	:= {}
	Local cComb     := ''
	Local cF3Respon := IIF((AllTrim(NGSEEKDIC("SX3", "TTA_RESPON", 2, "SX3->X3_F3")) $ "SRA-ST1"),;
	                        AllTrim(NGSEEKDIC("SX3", "TTA_RESPON", 2, "SX3->X3_F3")), "SRA")
	Local nLoop
	Local aTTVBkp := {}
	Local bCalled := .F.
	Local lExit := .F.
	Local cFilTQF
	Local cUM
	Local cDocumSD3
	Local lDelSTP := .F.
	Local nAltera
	Local lExclui
	Local nSize
	Local lAlterTQN
	Local lConc := .F.

	Private cFolha     := ""
	Private cPosto     := IIF(Inclui,Space(Len(TTA->TTA_POSTO)),TTA->TTA_POSTO)
	Private cOldPosto  := IIF(Inclui,Space(Len(TTA->TTA_POSTO)),TTA->TTA_POSTO)
	Private cLoja      := IIF(Inclui,Space(Len(TTA->TTA_LOJA)),TTA->TTA_LOJA)
	Private cOldLoja   := IIF(Inclui,Space(Len(TTA->TTA_LOJA)),TTA->TTA_LOJA)
	Private cTanque    := IIF(Inclui,Space(Len(TTA->TTA_TANQUE)),TTA->TTA_TANQUE)
	Private cBomba     := IIF(Inclui,Space(Len(TTA->TTA_BOMBA)),TTA->TTA_BOMBA)
	Private cTTAComb   := ""
	Private cFolhaWhen := ""
	Private cFolValid  := ""
	Private cFolVldUsr := ""
	Private cDesRepo, cDesTroca
	Private nPOSDATAB, nPOSHORAB, nPOSQUANT, nPOSFROTA, nPOSHODOM, nPOSMOTOR, nPOSLUBRI, nPOSTRREP, nPOSMARCA, nPOSQUALU, nPOSPLACA, nPOSCUSTO
	Private nPOSLOTE, nPOSSUBLO, nPOSDTVAL, nPOSLOCAL, nPOSNUMSE, nPOSALMOX, nPOSCONT2, nPOSMOEDA
	Private lTrava656  := .F.
	Private nW         := 0
	Private lGravaTQJ  := .F.
	Private lVIRADA    := .F.
	Private lPrev      := .T.
	Private lPosIntAlt := .T.
	Private TIPOACOM   := .T.
	Private TipoAcom2  := .F.
	Private lSegCont   := NGCADICBASE("TQN_POSCO2","A","TQN",.F.)
	Private lLub       := .F.

	Private nCombAnt   := 0
	Private nTotalTQN  := 0

	Private nCombAtu   := 0
	Private nCombDif   := 0
	Private nCombDig   := IIF(Inclui,0,TTA->TTA_TOTCOM)
	Private nCombTot   := IIF(Inclui,0,TTA->TTA_TOTCOM)
	Private nDigTTH    := 0
	Private nLubDif    := 0
	Private nLubDig    := IIF(Inclui,0,TTA->TTA_TOTLUB)
	Private nLubInf    := IIF(Inclui,0,TTA->TTA_TOTLUB)

	Private cTroca     := IIF(Inclui,Space(Len(ST4->T4_SERVICO)),TTA->TTA_SERTRO)
	Private cReposicao := IIF(Inclui,Space(Len(ST4->T4_SERVICO)),TTA->TTA_SERREP)

	Private dDataAbast := IIF(Inclui,dDATABASE-1,TTA->TTA_DTABAS)

	Private cHrAb656   := IIF(Inclui,SubStr(TIME(),1,5),IIF(Empty(TTA->TTA_HRABAS), "  :  ", TTA->TTA_HRABAS))
	Private nLanca
	Private cResp      := IIF(Inclui,Space(Len(SRA->RA_MAT)),TTA->TTA_RESPON), lObrigResp := .F.
	Private noBrw1     := 0
	Private cOSLub     := " "
	Private _oDlg				// Dialog Principal
	Private oScrollBox
	Private aSize      := MsAdvSize(,.F.,430), aObjects := {},a656Button := {}
	Private nLargura   := aSize[5]
	Private nAltura    := aSize[6]
	Private aCols656   := {}
	Private lTpLub     := .F.
	Private lGeraOSAut := .F.
	Private lAferTTH   := .F.
	Private aAferTTH   := {}
	Private aHeadTTH   := {}
	Private nDigiTTH   := 0
	Private aGravaLog  := {}
	Private lTemTTX    := NGCADICBASE("TTX_MOTTTH","A","TTX",.F.)
	Private nSomaCols  := 0
	Private nDifCont   := 0,nAcum655 := 0,nAcu6552 := 0
	Private oMenu,oPanel
	Private nICond
	Private lCUSTO     := IIF(cUsaInt3=='N',.T.,.F.)
	Private aOSLub     := {}
	Private cFil
	Private lAltCnt := .F. //Variável que verifica se somente o contador poderá ser alterado durante alteração
	Private lFCon := .F. //Informa se a folha é conciliada (se possui ao menos um registro conciliado)
	Private aConc := {} //Array com as datas dos registros conciliados
	Private aDebEst := {}//Array que informa se a linha conciliada irá debitar do estoque

	Private cBensFil //Bem utilizado para filtro específico ST9ESP
	Private cFilBens //Filial do bem utilizado para filtro específico ST9ESP
	Private cCombust := ""
	Private cTanqueAnt := ""
	Private cCCusto := ""
	Private aRetTPN := {}
	Private cNumSeqD := ""

	dBlQMov := SuperGetMV("MV_DBLQMOV",.F.,CtoD("  /  /    "))//Data de bloqueio das movimentações

	If !Empty(dDtQDAB) .And. (nOpcx == 3 .Or. nOpcx == 5) .And.;
	   (dDataAbast < dDtQDAB .Or. (dDataAbast == dDtQDAB .And. !Empty(cHQDAB) .And. cHrAb656 <= cHQDAB))
		ApMsgStop(STR0210+; //Nenhuma inclusão ou exclusão de abastecimento poderá ser processada antes de:
				  cValToChar(dDtQDAB) + ".",STR0037) //"ATENÇÃO"
				  Return .F.
	EndIf

	dbSelectArea("TTA")
	nRecTTA := Recno()

	// Carrega obrigatoriedade dos campo em tela montados na mão
	fObrigCpos()

	//ponto de entrada para carregar variaveis
	If ExistBlock("MNTA6561")
		ExecBlock("MNTA6561", .F. , .F.)
	EndIf

	dbSelectArea("SX3")
	dbSetOrder(2)
	dbseek("TTA_FOLHA")
	cFolha     := IIF(Inclui,IIF("GETSXENUM" $ Alltrim(SX3->X3_RELACAO),GETSXENUM('TTA','TTA_FOLHA'),Space(Len(TTA->TTA_FOLHA))),TTA->TTA_FOLHA)
	cFolhaWhen := IIF(Empty(SX3->X3_WHEN), cBlKWhen, SX3->X3_WHEN)
	cFolValid  := SX3->X3_VALID
	cFolVldUsr := SX3->X3_VLDUSER
	cTTAComb   := IIF(Inclui,Space(Len(TQN->TQN_CODCOM)),fBscCmbTQN())

	If NGCADICBASE("TTH_FOLHA","A","TTH",.F.)
		Aadd(a656Button , { "TANQUE" , {|| MNT656AFER(nOpcx) } , STR0127 , STR0128 }) //"Saídas de Combustíveis"###"Saídas"
		lAferTTH := .T.
		If !Inclui
			dbSelectArea("TTH")
			dbSetOrder(2)
			dbSeek(xFilial("TTH")+cPosto+cLoja+cFolha)
			While !Eof() .And. TTH->(TTH_FILIAL+TTH_POSTO+TTH_LOJA+TTH_FOLHA) == xFilial("TTH")+cPosto+cLoja+cFolha
				If TTH->TTH_MOTIVO $ "4-5"
					If !lTemTTX

						If lUPDMNTC1
							aAdd(aAferTTH, {TTH->TTH_CODCOM, TTH->TTH_DTABAS, TTH->TTH_HRABAS, TTH->TTH_MOTIVO, TTH->TTH_QUANT,;
							                TTH->TTH_MATRIC, TTH->TTH_CCUSTO, .F.})
						Else
							aAdd(aAferTTH, { TTH->TTH_CODCOM, TTH->TTH_DTABAS, TTH->TTH_HRABAS, TTH->TTH_MOTIVO, TTH->TTH_QUANT, TTH->TTH_MATRIC, .F. })
						EndIf

					Else

						If lUPDMNTC1
							aAdd(aAferTTH, { TTH->TTH_CODCOM, TTH->TTH_DTABAS, TTH->TTH_HRABAS, TTH->TTH_MOTIV2,;
							                NGSEEK('TTX',TTH->TTH_MOTIV2,1,'TTX->TTX_DESCRI'), TTH->TTH_QUANT, TTH->TTH_MATRIC, TTH->TTH_CCUSTO, .F. })
						Else
							aAdd(aAferTTH, {TTH->TTH_CODCOM, TTH->TTH_DTABAS, TTH->TTH_HRABAS, TTH->TTH_MOTIV2,;
							                NGSEEK('TTX',TTH->TTH_MOTIV2,1,'TTX->TTX_DESCRI'), TTH->TTH_QUANT, TTH->TTH_MATRIC, .F. })
						EndIf

					EndIf
					nDigiTTH += TTH->TTH_QUANT
				EndIf
				TTH->(dbSkip())
			End
		EndIf
		aHeadTTH := {}
		dbSelectArea("SX3")
		dbSetOrder(2)
		dbseek("TTH_CODCOM")
		Aadd(aHeadTTH,{X3_TITULO,X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,X3_VALID,X3_USADO,X3_TIPO,X3_F3,X3_CONTEXT,X3_CBOX,X3_RELACAO})
		dbseek("TTH_DTABAS")
		Aadd(aHeadTTH,{X3_TITULO,X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,X3_VALID,X3_USADO,X3_TIPO,X3_F3,X3_CONTEXT,X3_CBOX,X3_RELACAO})
		dbseek("TTH_HRABAS")
		Aadd(aHeadTTH,{X3_TITULO,X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,X3_VALID,X3_USADO,X3_TIPO,X3_F3,X3_CONTEXT,X3_CBOX,X3_RELACAO})
		If !lTemTTX
			dbseek("TTH_MOTIVO")
			cVldTTH := "MNTMOTTH('1',M->TTH_MOTIVO)"
			Aadd(aHeadTTH,{X3_TITULO,X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,cVldTTH,X3_USADO,X3_TIPO,X3_F3,X3_CONTEXT,X3_CBOX,X3_RELACAO})
		Else
			dbseek("TTH_MOTIV2")
			Aadd(aHeadTTH, {X3_TITULO, X3_CAMPO, X3_PICTURE, X3_TAMANHO, X3_DECIMAL, X3_VALID+' .And. MNT656GAT()', X3_USADO, X3_TIPO, X3_F3,;
			                X3_CONTEXT, X3_CBOX, X3_RELACAO})
			dbseek("TTH_DESCRI")
			Aadd(aHeadTTH,{X3_TITULO,X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,X3_VALID,X3_USADO,X3_TIPO,X3_F3,X3_CONTEXT,X3_CBOX,X3_RELACAO})
		EndIf
		dbseek("TTH_QUANT")
		Aadd(aHeadTTH,{X3_TITULO,X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,X3_VALID,X3_USADO,X3_TIPO,X3_F3,X3_CONTEXT,X3_CBOX,X3_RELACAO})
		dbseek("TTH_MATRIC")
		Aadd(aHeadTTH,{X3_TITULO,X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,X3_VALID,X3_USADO,X3_TIPO,X3_F3,X3_CONTEXT,X3_CBOX,X3_RELACAO})

		If lUPDMNTC1
			dbseek("TTH_CCUSTO")
			Aadd(aHeadTTH,{X3_TITULO,X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,X3_VALID,X3_USADO,X3_TIPO,X3_F3,X3_CONTEXT,X3_CBOX,X3_RELACAO})
		EndIf

	EndIf
	//Declaração de variaveis private utilizadas na validação de alguns campos de data e hora de abastecimento.
	Private nPDtAbas := aSCAN(aHeadTTH,{|x| Trim(Upper(x[2])) == "TTH_DTABAS"})
	Private nPHrAbas := aSCAN(aHeadTTH,{|x| Trim(Upper(x[2])) == "TTH_HRABAS"})

	//Declaração de Variaveis Private dos Objetos
	SetPrvt("oSay15","oSay16","oSay17","oSay18","oPosto","oTanque","oBomba","oFolha","oCombAnt","oCombAtu")
	SetPrvt("oCombDig","oCombDif","oGrp3","oSay7","oSay8","oSay9","oSay10","oSay11","oSay12","oTroca","oReposicao")
	SetPrvt("oLubDig","oLubDif","oDesTroca","oDesRepo","oGrp4","oBrw1","oSay19","oResp","oBrwSaid")

	Define MsDialog oDlg1 Title STR0001 From aSize[7],0 To nAltura,nLargura Of oMainWnd Pixel COLOR CLR_BLACK,CLR_WHITE
	oDlg1:lMaximized := .T. //"Abastecimento de Posto Interno em Lote"

	oPanel := TPanel():New(0, 0, Nil, oDlg1, Nil, .T., .F., Nil, Nil, 0, 0 , .T., .F.)
	oPanel:Align := CONTROL_ALIGN_TOP
	oPanel:nHeight := 368.3

	Aadd(aObjects,{150,10,.T.,.T.})//Indica dimensoes x e y e indica que redimensiona x e y
	Aadd(aObjects,{200,30,.T.,.T.})//Indica dimensoes x e y e indica que redimensiona x e y e assume que retorno sera em linha final coluna final (.F.)

	NGPOPUP(aSMenu,@oMenu,oPanel)
	oPanel:bRClicked := { |o,x,y| oMenu:Activate(x,y,oPanel)}

	aSize:=MsAdvSize()
	aInfo:={aSize[1],aSize[2],aSize[3],aSize[4],3,3}
	aPosObj:=MsObjSize(aInfo,aObjects,.T.)


	//Definicao do Dialog e todos os seus componentes.
	oSay1      := TSay():New(C(005),C(006),{||STR0002},oPanel,,,.F.,.F.,.F.,.T.,CLR_HBLUE,CLR_WHITE,020,008) //"Data"


	bValid   := {|| VALDT(dDataAbast) .And. MNTA656DAT()}
	If Inclui
		dbSelectArea("SX3")
		dbSetOrder(2)
		If dbSeek("TTA_DTABAS")
			If !Empty(X3_RELACAO)
				yy  := Trim(X3_RELACAO)
				dDataAbast := &yy.
			EndIf
			oData	:= TGet():New(C(003),C(030),{|u| If(PCount()>0,dDataAbast:=u,dDataAbast)},oPanel,048,008,'',;
			           bValid,CLR_BLACK,CLR_WHITE,,,,.T.,"",,&(cBlKWhen),.F.,.F.,,!Inclui,.F.,"","TTA_DTABAS",,,,.T.)
		EndIf
	Else
		oData	:= TGet():New(C(003),C(030),{|u| If(PCount()>0,dDataAbast:=u,dDataAbast)},oPanel,048,008,'',;
		           bValid,CLR_BLACK,CLR_WHITE,,,,.T.,"",,&(cBlKWhen),.F.,.F.,,/*lReadOnly*/!Inclui,.F.,"","dDataAbast",,,,.T.)
		oData:bHelp := {|| ShowHelpCpo("TTA_DTABAS", { STR0186 }, 1, {}, 1)} //"Data do Lançamento da folha de abastecimento em lote."
	EndIf

	oSay18 := TSay():New(C(005),C(097),{||STR0003},oPanel,,,.F.,.F.,.F.,.T.,CLR_HBLUE,CLR_WHITE,020,008) //"Hora"

	bValid      := {|| VALHORA(cHrAb656) .And. If(dDataAbast==dDATABASE,NGCPHORAATU(cHrAb656,'<=',,.T.),.T.) .And. MNT656ENC(4) .And. MNT656QDAB()}
	oHora       := TGet():New(C(003),C(121),{|u| If(PCount()>0,cHrAb656:=u,cHrAb656)},oPanel,024,008,'99:99',bValid,;
	               CLR_BLACK,CLR_WHITE,,,,.T.,"",,&(cBlKWhen),.F.,.F.,,!Inclui,.F.,"","cHrAb656",,,,.T.)
	oHora:bHelp := {|| ShowHelpCpo("TTA_HRABAS", { STR0187 }, 1, {}, 1)} //"Hora do Lançamento da folha de abastecimento em lote."

	oSay2  := TSay():New(C(005),C(160),{||STR0004},oPanel,,,.F.,.F.,.F.,.T.,CLR_HBLUE,CLR_WHITE,044,008) //"Tipo Lançamento"
	bValid := {|| MNT656LISE()}
	oLanca := TComboBox():New(C(003),C(215),{|u| If(PCount()>0,nLanca:=u,nLanca)},{STR0005,STR0006,STR0018},072,010,oPanel,,,bValid,;
	          CLR_BLACK,CLR_WHITE,.T.,,"",,&(cBlKWhen),,,,,nLanca) //"Abastecimento"###"Abastecimento+Produto"###"Produto"
	oLanca:bHelp := {|| ShowHelpCpo("nLanca", { STR0188 }, 1, {}, 1)}//Tipo de lançamento, podendo ser Abastecimento, Abastecimento + Produto, Produto.
	oLanca:Disable()
	oLanca:lReadOnly := !Inclui

	oSay19      := TSay():New(C(005),C(307),{||STR0160},oPanel,,,.F.,.F.,.F.,.T.,If(lObrigResp,CLR_HBLUE,CLR_BLACK),CLR_WHITE,044,008) //"Responsável"
	bValid      := {|| If(lObrigResp .Or. !Empty(cResp), NaoVazio() .And. EXISTCPO(cF3Respon,cResp,1), .T.) }
	oResp       := TGet():New(C(003),C(350),{|u| If(PCount()>0,cResp:=u,cResp)},oPanel,048,008,'@!',bValid,CLR_BLACK,CLR_WHITE,,,,.T.,;
	               "",,&(cBlKWhen),.F.,.F.,,!Inclui,.F.,cF3Respon,"cResp",,,,.T.)
	oResp:bHelp := {|| ShowHelpCpo("TTA_RESPON", { STR0189 }, 1, {}, 1)}//"Matrícula do funcionário do abastecimento/lubrificação.
	                                                                    //Pressione as teclas [Enter]+[F3] para selecionar um funcionário."
	oGrp2      := TGroup():New(C(15),aPosObj[1,2]-1,C(75),aPosObj[1,4],STR0005,oPanel,CLR_BLACK,CLR_WHITE,.T.,.F.) //"Abastecimento"

	oSay3      := TSay():New(C(028),C(006),{||STR0007},oGrp2,,,.F.,.F.,.F.,.T.,CLR_HBLUE,CLR_WHITE,020,008) //"Folha"
	oSay5      := TSay():New(C(040),C(006),{||STR0008},oGrp2,,,.F.,.F.,.F.,.T.,CLR_HBLUE,CLR_WHITE,020,008) //"Posto"
	oSay5      := TSay():New(C(040),C(120),{||STR0009},oGrp2,,,.F.,.F.,.F.,.T.,CLR_HBLUE,CLR_WHITE,020,008) //"Loja"
	oSay4      := TSay():New(C(055),C(006),{||STR0010},oGrp2,,,.F.,.F.,.F.,.T.,CLR_HBLUE,CLR_WHITE,020,008) //"Tanque"
	oSay6      := TSay():New(C(055),C(120),{||STR0011},oGrp2,,,.F.,.F.,.F.,.T.,CLR_HBLUE,CLR_WHITE,020,008) //"Bomba"
	oSay20     := TSay():New(C(055),C(050),{||STR0212},oGrp2,,,.F.,.F.,.F.,.T.,CLR_HBLUE,CLR_WHITE,030,008) //"Combustível"
	oSay13     := TSay():New(C(023),C(250),{||STR0012},oGrp2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,156,008) //"Combustivel"
	oSay14     := TSay():New(C(033),C(255),{||STR0013},oGrp2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,020,008) //"Anterior"
	oSay15     := TSay():New(C(033),C(310),{||STR0014},oGrp2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,016,008) //"Atual"
	oSay16     := TSay():New(C(033),C(362),{||STR0015},oGrp2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,016,008) //"Total"
	oSay17     := TSay():New(C(051),C(277),{||STR0016},oGrp2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,020,008) //"Digitado"
	oSay18     := TSay():New(C(051),C(333),{||STR0017},oGrp2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008) //"Diferença"

	bValid       := {|| MNT656ValF() }
	oFolha       := TGet():New(C(027),C(030),{|u| If(PCount()>0,cFolha:=u,cFolha)},oGrp2,050,008,Replicate("9",Len(TTA->TTA_FOLHA)),bValid,;
	                CLR_BLACK,CLR_WHITE,,,,.T.,"",,&(cFolhaWhen),.F.,.F.,,!Inclui,.F.,"","cFolha",,,,.T.)
	oFolha:bHelp := {|| ShowHelpCpo("TTA_FOLHA", { STR0190 }, 1, {}, 1)} //"Código da folha de abastecimentos."

	bValid       := {|| If(VAZIO(),.T.,MNT656LTB(1)) }
	oPosto       := TGet():New(C(039),C(030),{|u| If(PCount()>0,cPosto:=u,cPosto)},oGrp2,090,008,'@!',bValid,;
	                CLR_BLACK,CLR_WHITE,,,,.T.,"",,&(cBlKTudo),.F.,.F.,,.F.,.F.,"NGN","cPosto",,,,.T.)
	oPosto:bHelp := {|| ShowHelpCpo("TTA_POSTO", { STR0191 }, 1, {}, 1)}//"Código do posto interno dos abstecimentos.
	                                                                    //Pressione as teclas [Enter]+[F3] para selecionar um Posto."
	bValid       := {|| If(VAZIO(),.T.,MNT656LTB(2) .And. MNT655POIN()) }
	oLoja        := TGet():New(C(039),C(140),{|u| If(PCount()>0,cLoja:=u,cLoja)},oGrp2,020,008,'@!',bValid,CLR_BLACK,CLR_WHITE,,,,.T.,"",,&(cBlKTudo),.F.,.F.,,.F.,.F.,"","cLoja",,,,.T.)
	oLoja:bHelp  := {|| ShowHelpCpo("TTA_LOJA", { STR0192 }, 1, {}, 1)} //"Código identificador de cada uma das unidades (lojas) de um posto."

	bValid        := {|| If(VAZIO(),.T.,MNT656TABO(1)) }
	oTanque       := TGet():New(C(053),C(030),{|u| If(PCount()>0,cTanque:=u,cTanque)},oGrp2,020,008,'',bValid,CLR_BLACK,CLR_WHITE,,,,.T.,"",,&(cBlkTq),.F.,.F.,,.F.,.F.,"NGMTNQ","cTanque",,,,.T.)
	oTanque:bHelp := {|| ShowHelpCpo("TTA_TANQUE", { STR0193 }, 1, {}, 1)} //"Tanque de combustíveis dos abastecimentos. Pressione as teclas [Enter]+[F3] para selecionar um Tanque."

	bValid           := {|| If(VAZIO(),.T.,MNT656COMB()) }
	oCombst          := TGet():New( C(053),C(075),{|u| If(PCount()>0,cTTAComb:=u,cTTAComb)},oGrp2,020,008,'@!',bValid,CLR_BLACK,CLR_WHITE,,,,.T.,"",,&(cBlkTq),.F.,.F.,,.F.,.F.,"NGMCOM","cTTAComb" ,,,,.T.)
	oCombst:bHelp    := {|| ShowHelpCpo("cTTAComb", {STR0213}, 1, {}, 1)} //"Informe o código do combustível do abastecimento. Pressione as teclas [Enter]+[F3] para selecionar um Combustível."

	bValid       := {|| If(VAZIO(),.T.,MNT656TABO(2)) }
	oBomba       := TGet():New(C(053),C(140),{|u| If(PCount()>0,cBomba:=u,cBomba)},oGrp2,028,008,'',bValid,CLR_BLACK,CLR_WHITE,,,,.T.,"",,&(cBlkTq),.F.,.F.,,.F.,.F.,"TQJ","cBomba",,,,.T.)
	oBomba:bHelp := {|| ShowHelpCpo("TTA_BOMBA", { STR0194 }, 1, {}, 1)} //"Bomba de combustíveis dos abastecimentos. Pressione as teclas [Enter]+[F3] para selecionar uma Bomba."

	oCombAnt       := TGet():New(C(040),C(245),{|u| If(PCount()>0,nCombAnt:=u,nCombAnt)},oGrp2,050,008,'@E 9,999,999.999',,CLR_BLACK,CLR_HGRAY,,,,.T.,"",,&(cBlKDesc),.F.,.F.,,.F.,.F.,"","nCombAnt",,,,.T.)
	oCombAnt:bHelp := {|| ShowHelpCpo("nCombAnt", { STR0195 }, 1, {}, 1)} //"Quantidade de combustível já utilizado em abastecimentos anteriores."

	bValid         := {|| MNT656CTOT() }
	oCombAtu       := TGet():New(C(040),C(297),{|u| If(PCount()>0,nCombAtu:=u,nCombAtu)},oGrp2,050,008,'@E 9,999,999.999',bValid,CLR_BLACK,CLR_WHITE,,,,.T.,"",,&(cBlKWIA),.F.,.F.,,.F.,.F.,"","nCombAtu",,,,.T.)
	oCombAtu:bHelp := {|| ShowHelpCpo("TTA_CONBOM", { STR0196 }, 1, {}, 1)} //"Quantidade de combustível abastecido na presente folha somada a quantidade do campo Anterior."

	oCombTot       := TGet():New(C(040),C(350),{|u| If(PCount()>0,nCombTot:=u,nCombTot)},oGrp2,050,008,'@E 9,999,999.999',,CLR_BLACK,CLR_LIGHTGRAY,,,,.T.,"",,&(cBlKDesc),.F.,.F.,,.F.,.F.,"","nCombTot",,,,.T.)
	oCombTot:bHelp := {|| ShowHelpCpo("TTA_TOTCOM", { STR0197 }, 1, {}, 1)} //"Quantidade de combustível total abastecido na presente folha."

	oCombDig       := TGet():New(C(059),C(267),{|u| If(PCount()>0,nCombDig:=u,nCombDig)},oGrp2,050,008,'@E 9,999,999.999',,CLR_BLACK,CLR_LIGHTGRAY,,,,.T.,"",,&(cBlKDesc),.F.,.F.,,.F.,.F.,"","nCombDig",,,,.T.)
	oCombDig:bHelp := {|| ShowHelpCpo("nCombDig", { STR0198 }, 1, {}, 1)} //"Quantidade de combustível abastecido na presente folha conforme soma das Quantidades (TQQ_QUANT) dos registros inclusos."

	oCombDif       := TGet():New(C(059),C(326),{|u| If(PCount()>0,nCombDif:=u,nCombDif)},oGrp2,050,008,'@E 9,999,999.999',,CLR_BLACK,CLR_LIGHTGRAY,,,,.T.,"",,&(cBlKDesc),.F.,.F.,,.F.,.F.,"","nCombDif",,,,.T.)
	oCombDif:bHelp := {|| ShowHelpCpo("nCombDif", { STR0199 }, 1, {}, 1)} //"Quantidade de combustível que falta para completar a presente folha conforme soma das Quantidades (TQQ_QUANT) dos registros inclusos."

	oGrp3      := TGroup():New(C(77),aPosObj[2,2]-1,C(137),aPosObj[2,4],STR0018,oPanel,CLR_BLACK,CLR_WHITE,.T.,.F.) //"Produto"
	oSay7      := TSay():New(C(092),C(006),{||STR0019},oGrp3,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,040,008) //"Serviço 1-Troca"
	oSay8      := TSay():New(C(105),C(006),{||STR0020},oGrp3,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,052,008) //"Serviço 2-Reposição"
	oSay9      := TSay():New(C(087),C(240),{||STR0021},oGrp3,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,152,008) //"_______________________Produto_______________________"
	oSay10     := TSay():New(C(096),C(276),{||STR0022},oGrp3,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,024,008) //"Informado"
	oSay11     := TSay():New(C(096),C(329),{||STR0016},oGrp3,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,020,008) //"Digitado"
	oSay12     := TSay():New(C(115),C(302),{||STR0017},oGrp3,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,024,008) //"Diferença"

	bValid       := {|| IIF(!Empty(cTroca),MNTA656SEC(cTroca) .And. MNTA656SER(1),MNTA656SER(1))}
	oTroca       := TGet():New(C(091),C(064),{|u| If(PCount()>0,cTroca:=u,cTroca)},oGrp3,032,008,'',bValid,CLR_BLACK,CLR_WHITE,,,,.T.,"",,&(cBlkLub),.F.,.F.,,.F.,.F.,"ST3","cTroca",,,,.T.)
	oTroca:bHelp := {|| ShowHelpCpo("TTA_SERTRO", { STR0200 }, 1, {}, 1)} //"Serviço utilizado para troca de produto (Lubrificante). Pressione as teclas [Enter]+[F3] para selecionar um Serviço."

	bValid           := {|| IIF(!Empty(cReposicao),MNTA656SEC(cReposicao) .And. MNTA656SER(2),MNTA656SER(2))}
	oReposicao       := TGet():New(C(103),C(064),{|u| If(PCount()>0,cReposicao:=u,cReposicao)},oGrp3,032,008,'',bValid,CLR_BLACK,CLR_WHITE,,,,.T.,"",,&(cBlkLub),.F.,.F.,,.F.,.F.,"ST3","cReposicao",,,,.T.)
	oReposicao:bHelp := {|| ShowHelpCpo("TTA_SERREP", { STR0201 }, 1, {}, 1)} //"Serviço utilizado para reposição de produto (Lubrificante). Pressione as teclas [Enter]+[F3] para selecionar um Serviço."

	bValid        := {|| MNT656CLUB() }
	oLubInf       := TGet():New(C(105),C(268),{|u| If(PCount()>0,nLubInf:=u,nLubInf)},oGrp3,040,008,'@E 999,999.999',bValid,CLR_BLACK,CLR_WHITE,,,,.T.,"",,&(cBlkLub),.F.,.F.,,.F.,.F.,"","nLubInf",,,,.T.)
	oLubInf:bHelp := {|| ShowHelpCpo("nLubInf", { STR0202 }, 1, {}, 1)} //"Quantidade de produto (Lubrificante) utilizado em toda a folha."

	oLubDig       := TGet():New(C(105),C(320),{|u| If(PCount()>0,nLubDig:=u,nLubDig)},oGrp3,040,008,'@E 999,999.999',,CLR_BLACK,CLR_LIGHTGRAY,,,,.T.,"",,&(cBlKDesc),.F.,.F.,,.F.,.F.,"","nLubDig",,,,.T.)
	oLubDig:bHelp := {|| ShowHelpCpo("TTA_TOTLUB", { STR0203 }, 1, {}, 1)} //"Quantida de produto (Lubrificante) digitado nos registros inclusos através do campo Qtde Lub.(TPE_AJUSCO)."

	oLubDif       := TGet():New(C(122),C(294),{|u| If(PCount()>0,nLubDif:=u,nLubDif)},oGrp3,040,008,'@E 999,999.999',,CLR_BLACK,CLR_LIGHTGRAY,,,,.T.,"",,&(cBlKDesc),.F.,.F.,,.F.,.F.,"","nLubDif",,,,.T.)
	oLubDif:bHelp := {|| ShowHelpCpo("nLubDif", { STR0204 }, 1, {}, 1)} //"Quantidade de produto (Lubrificante) no qual não foi digitado nos registros inclusos."

	oDesTroca  := TGet():New(C(091),C(100),{|u| If(PCount()>0,cDesTroca:=u,cDesTroca)},oGrp3,125,008,'@!',,CLR_BLACK,CLR_LIGHTGRAY,,,,.T.,"",,&(cBlKDesc),.F.,.F.,,.F.,.F.,"","cDesTroca",,,,.T.)
	oDesRepo   := TGet():New(C(103),C(100),{|u| If(PCount()>0,cDesRepo:=u,cDesRepo)},oGrp3,125,008,'@!',,CLR_BLACK,CLR_LIGHTGRAY,,,,.T.,"",,&(cBlKDesc),.F.,.F.,,.F.,.F.,"","cDesRepo",,,,.T.)

	aHeader := {}
	aCols   := {}
	MNT655Head(nOpcx)

	If Inclui
		MNT655Brw()
		lPrev := .T.
	Else
		MNT656VIS()
		If !Altera
			lPrev := .F.
			TIPOACOM := .F.
			TIPOACOM2 := .F.
		EndIf
	EndIF

	aAlterCols := {}
	nObjAltura := fPosObjet() //C(265)==339
	nObjAltura := If(Valtype(nObjAltura)<>"N",339,nObjAltura)
	aSize(aDebEst, Len(aCols))
	aFill(aDebEst, .F.)

	If nOpcx==2 .OR. nOpcx==5//Visualizar ou Excluir
		nOpcxOld := nOpcx
		oBrw1    := MsNewGetDados():New(C(155),aPosObj[2,2],nObjAltura,aPosObj[2,4],nOpcx,'AllwaysTrue()','AllwaysTrue()','',aAlterCols,0,;
		                                Len(aCols),'AllwaysTrue()','','AllwaysTrue()',oDlg1,aHeader,aCols)
		oBrw1:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
		aOldCols := aClone(oBrw1:aCols)

		If(aScan(aCols,{|x| x[nPOSDATAB] <= dBlQMov}) > 0) .And. nOpcx==5//Se for exclusão e Data do estoque fechada

			ApMsgStop(STR0224+; //Existem registros com data anterior a data de fechamento de estoque (dBlQMov), o que impede a sua exclusão.
					  DtoC(dBlQMov) + STR0225,STR0037) //"ATENÇÃO"
					  DisarmTransaction()
					  Return .F.
		EndIf

		nOpcx    := 2

		Activate MsDialog oDlg1 Centered On Init EnchoiceBar(oDlg1,{||nOpca:=1,oDlg1:End()},{||nOpca:=0,oDlg1:End()})
		nOpcx := nOpcxOld
	Else
		aAlterCols := {"TQN_DTABAS","TQN_HRABAS","TQN_FROTA","TQN_HODOM","TQQ_QUANT","TT_CODIGO","TPE_AJUSCO","TQG_ORDENA",;
		               "TQN_CODMOT","TL_LOCAL","TQN_PLACA"}
		If nOpcx == 3 .Or. nOpcx == 4
			If cUsaInt3 == 'N'
				AADD(aAlterCols,"TTA_CONBOM")
				If lMMoeda
					AADD(aAlterCols,"TL_MOEDA")
				EndIf
			EndIf
			If lRastr
				AADD(aAlterCols,"TL_LOTECTL")
				AADD(aAlterCols,"TL_NUMLOTE")
				AADD(aAlterCols,"TL_DTVALID")
				AADD(aAlterCols,"TL_NUMSERI")
				AADD(aAlterCols,"TL_LOCALIZ")
			EndIf
		EndIf
		If nOpcx == 3 .Or. nOpcx == 4
			If lSegCont
				AADD(aAlterCols,"TQN_POSCO2")
			EndIf
		EndIf

		aTTVBkp := {}
		nAltera := 0
		lExclui := .T.
		For nI := 1 to Len(aCols)//Procura na folha por registros conciliados e copia da TTV os registros a serem alterados
			dbSelectArea("TQN")
			dbSetOrder(01)
			If(dbSeek(xFilial("TQN")+aCols[nI,nPOSFROTA]+DTOS(aCols[nI,nPOSDATAB])+aCols[nI,nPOSHORAB]))
				If !Empty(TQN->TQN_DTCON) .And. Altera
					lFCon := .T. //Informa que a folha é conciliada e, por isso, não pode ser deletada
				EndIf
				aAdd(aConc, {nI, If(!Empty(TQN->TQN_DTCON), TQN->TQN_DTCON, SToD(""))})

				If Altera
					aArea := GetArea()
					dbSelectArea("TTV")
					dbSetOrder(02)
					If dbSeek(xFilial("TTV")+ TQN->TQN_NABAST)//Copia da TTV os registros a serem alterados
						Aadd(aTTVBkp, {TTV->TTV_POSTO, TTV->TTV_LOJA, TTV->TTV_TANQUE, TTV->TTV_BOMBA, TTV->TTV_DATA,;
						               TTV->TTV_HORA, TTV->TTV_POSFIM, TTV->TTV_ACUMCO, TTV->TTV_NABAST})
					EndIf
						TTV->(dbSkip())
					RestArea(aArea)
				EndIf

				If!((aCols[nI,nPOSDATAB] > dDtQDAB) .Or. ((aCols[nI,nPOSDATAB] == dDtQDAB) .And.;
				    (aCols[nI,nPOSHORAB] > cHQDAB)))//Se data do parâmetro de digitação de abastecimento estiver fechada
					If Altera
						nAltera := nAltera + 1
					ElseIf nOpcx == 5//Exlcui
						lExclui := .F.
					EndIf
				EndIf

			EndIf
		Next nI

		For nLoop := 1 to Len(aTTVBkp)
			NGDelTTVAba(aTTVBkp[nLoop, 9])//Exclui histórico de contador da bomba
		Next nLoop

		nDigTTH := fLoadTTHC()

		oBrw1 := MsNewGetDados():New(C(155),aPosObj[2,2],nObjAltura,aPosObj[2,4],nOpc,'AllwaysTrue()',IIF(lFCon,'AllwaysTrue()','MNT656OK()'),;
									 '',aAlterCols,,2000,'AllwaysTrue()','','MNT656LIDE()',oDlg1,aHeader,aCols)
		oBrw1:oBrowse:bChange := { || f656Change() }
		oBrw1:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
		aOldCols := aClone(oBrw1:aCols)
		aCols656 := aClone(oBrw1:aCols) //Valida data/hora de fechamento dos registros de abastecimento

		If(dDataAbast > dDtQDAB) .Or. ((dDataAbast == dDtQDAB) .And.;//Se data do parâmetro de digitação de abastecimento estiver aberta e se Data do
		  (cHrAb656 <= cHQDAB)) .And. (!Empty(dBlQMov) .And. (aScan(aCols,{|x| x[nPOSDATAB] > dBlQMov}) == 0)) .And. nOpcx != 2//estoque aberta não exclui no modo visualização

			fDelFolha()

		EndIf

		Activate MsDialog oDlg1 Centered On Init EnchoiceBar(oDlg1,{||nOpca:=1,IIf(oBrw1:tudoOk() .And. MNTA656VAL(),;
																	oDlg1:End(),nOpca := 0)},;
		                                                           {||nOpca:=0,oDlg1:End()},,a656Button)

	EndIf

	For nI := 1 to Len(aCols)//Remove do array aDebEst todos os elementos excluidos do array aCols na mesma posicao
		If aCols[nI,Len(aHeader)+1] == .T. .And. Len(aDebEst) >= nI//Se o elemento foi excluido e exista no aDebEst
			aDel(aDebEst, nI)
		EndIf
	Next nI
	If Len(aDebEst) < Len(aCols)
		nSize := Len(aDebEst)//Tamanho do array antes de adicionar as linhas criadas no aCols
		aSize(aDebEst, Len(aCols))
		aFill(aDebEst, .F.,IIF(aDebEst[nSize] != Nil, nSize + 1, nSize))
	EndIf

	Begin Transaction

	//Verifica se cancelou a tela e se está na inclusão para "reutilizar" o código quando utilizando GETSXENUM().
	If nOpcx == 3
		If nOpca == 0
			RollBackSX8()
		Else
			ConfirmSX8()
		EndIf
	EndIf

	If nOpcx == 2//Visualizar
		DisarmTransaction()
		Return .F.
	EndIf

	If nOpca == 1 .And. nOpcx == 4 .And. (Empty(dBlQMov) .Or.;
	   aScan(aCols,{|x| x[nPOSDATAB] <= dBlQMov}) == 0) .And. (!lFCon .Or. aScan(aDebEst,.T.) > 0)

		fDelTQN()//Deleta os registros da TQN para esse abastecimento
	EndIf

	If nOpca == 0 //Se o usuário cancelou, os registros da folha antiga devem ser novamente inseridos, pois foram deletados anteriormente.
		aCols := aOldCols
	Else
		aCols := aClone(oBrw1:aCols)
	EndIf

	If(dDataAbast < dDtQDAB) .Or. ((dDataAbast == dDtQDAB) .And.;//Se a data do parâmetro de digitação de abastecimento estiver aberta,
	  (cHrAb656 <= cHQDAB)) .And. (dDataAbast > dBlQMov)//e a Data do estoque também estiver aberta
	
		If nOpca == 1 .And. nOpcx == 4//Alterar e confirmar
			For nI := 1 to Len(aCols)
				dbSelectArea("TQN")
				dbSetOrder(01)
				If(dbSeek(xFilial("TQN")+aCols[nI,nPOSFROTA]+DTOS(aCols[nI,nPOSDATAB])+aCols[nI,nPOSHORAB]))
					If !Empty(TQN->TQN_DTCON)//Se a folha está conciliada, só altera Contador
						RecLock("TQN",.F.)
						TQN->TQN_HODOM  := aCols[nI][nPOSHODOM]
						TQN->(MsUnLock())
					EndIf
				EndIf
			Next nI
		EndIf
	EndIf

	If (Inclui .And. nOpca == 1) .Or. Altera

		If lGravaTQJ
			dbSelectArea("TQJ")
			dbSetOrder(01)
			If dbSeek(xFilial("TQJ")+cPosto+cLoja+cTanque+cBomba)
				RecLock("TQJ",.F.)
				TQJ->TQJ_MOTIVO := '1'
				TQJ->(MsUnlock())
			EndIf
		EndIf
		DbSelectArea("TTA")
		DbSetOrder(1)
		If !DbSeek(xFilial("TTA")+cPosto+cLoja+cFolha)
			RecLock("TTA",.T.)
			TTA->TTA_FILIAL := xFilial("TTA")
			TTA->TTA_FOLHA  := cFolha
			TTA->TTA_POSTO  := cPosto
			TTA->TTA_LOJA   := cLoja
			TTA->TTA_TANQUE := cTanque
			TTA->TTA_BOMBA  := cBomba
			TTA->TTA_DTABAS := dDataAbast
			TTA->TTA_HRABAS := cHrAb656
			TTA->TTA_TOTCOM := nCombTot
			TTA->TTA_SERTRO := cTroca
			TTA->TTA_SERREP := cReposicao
			TTA->TTA_TOTLUB := nLubDig

			If NGCADICBASE("TTA_ORIGEM", "A", "TTA", .F.)
				TTA->TTA_ORIGEM := FunName()
			EndIf

		Else
			RecLock("TTA",.F.)
		EndIf
		TTA->TTA_RESPON := cResp
		TTA->TTA_CONBOM := nCombAtu
		TTA->(MsUnlock())
		nRecTTA := Recno()

		If lAferTTH
			If lTemTTX
				nSomaCols := 1
			EndIf
			dbSelectArea("TTH")
			dbSetOrder(2)
			dbSeek(xFilial("TTH")+cPosto+cLoja+cFolha)
			While ("TTH")->(!Eof()) .And. TTH->(TTH_FILIAL+TTH_POSTO+TTH_LOJA+TTH_FOLHA) == xFilial("TTH")+cPosto+cLoja+cFolha
				If aSCAN(aAferTTH,{|x| !x[Len(x)] .And. x[1] == TTH->TTH_CODCOM .And. x[2] == TTH->TTH_DTABAS .And. x[3] == TTH->TTH_HRABAS .And.;
					x[4] == IIF(lTemTTX,TTH->TTH_MOTIV2,TTH->TTH_MOTIVO) .And. x[5+nSomaCols] == TTH->TTH_QUANT .And.;
					x[6+nSomaCols] == TTH->TTH_MATRIC }) == 0
					RecLock("TTH",.F.)
					dbDelete()
					TTH->(MsUnLock())

					dbSelectArea("TTH")
				EndIf
				TTH->(dbSkip())
			End
			For nI := 1 To Len(aAferTTH)
				If !aAferTTH[nI][Len(aAferTTH[nI])]
					lAlteraTTH := .F.
					cTTH_Comb := aAferTTH[nI,1]
					dTTH_Data := aAferTTH[nI,2]
					cTTH_Hora := aAferTTH[nI,3]
					dbSelectArea("TTH")
					dbSetOrder(1)
					If dbSeek(xFilial("TTH")+cPosto+cLoja+cTanque+cTTH_Comb+cBomba+DtoS(dTTH_Data)+cTTH_Hora)
						RecLock("TTH",.F.)
						lAlteraTTH := .T.
					Else
						RecLock("TTH",.T.)
						TTH->TTH_FILIAL := xFilial("TTH")
						TTH->TTH_POSTO  := cPosto
						TTH->TTH_LOJA   := cLoja
						TTH->TTH_TANQUE := cTanque
						TTH->TTH_CODCOM := cTTH_Comb
						TTH->TTH_BOMBA  := cBomba
						TTH->TTH_DTABAS := dTTH_Data
						TTH->TTH_HRABAS := cTTH_Hora
					EndIf
					TTH->TTH_TIPO   := "1"
					If !lTemTTX
						TTH->TTH_MOTIVO := aAferTTH[nI,4]
					Else
						TTH->TTH_MOTIV2 := aAferTTH[nI,4]
						TTH->TTH_MOTIVO := NGSEEK('TTX',aAferTTH[nI,4],1,'TTX->TTX_MOTTTH')
					EndIf
					TTH->TTH_QUANT  := aAferTTH[nI,5+nSomaCols]
					TTH->TTH_MATRIC := aAferTTH[nI,6+nSomaCols]
					TTH->TTH_FOLHA  := cFolha

					If lUPDMNTC1
						TTH->TTH_CCUSTO := aAferTTH[nI,7+nSomaCols]
					EndIf

					TTH->(MsUnLock())

					If AliasInDic("TTV") .And. (Empty(dBlQMov) .Or.;
					   (dDataAbast > dBlQMov)) .And. !lFCon
						If lAlteraTTH
							NGAltTTVQnt(TTH->TTH_POSTO,TTH->TTH_LOJA,TTH->TTH_TANQUE,TTH->TTH_BOMBA,TTH->TTH_DTABAS,TTH->TTH_HRABAS,'3',TTH->TTH_QUANT)
						Else
							NGIncTTV(TTH->TTH_POSTO,TTH->TTH_LOJA,TTH->TTH_TANQUE,TTH->TTH_BOMBA,TTH->TTH_DTABAS,;
							         TTH->TTH_HRABAS,"2",,TTH->TTH_QUANT, GETSXENUM('TQN','TQN_NABAST'))

							cTTHCusto := IIf(lUPDMNTC1, TTH->TTH_CCUSTO, "")

							// GERA SD3
							If cUsaInt3  = "S" .And. NGSEEK("TTX",TTH->TTH_MOTIV2,1,'TTX_ATUEST') = "1"
								NGIFDBSEEK("TQI",TTH->TTH_POSTO+TTH->TTH_LOJA+TTH->TTH_TANQUE+TTH->TTH_CODCOM+cCombust,1)
								cDocumSD3 := NextNumero("SD3",2,"D3_DOC",.T.)
								cNumSeqD := MntMovEst("RE0",TTH->TTH_TANQUE,TQI->TQI_PRODUT,TTH->TTH_QUANT,TTH->TTH_DTABAS,cDocumSD3,,cTTHCusto)
								dbSelectArea("TTH")
								RecLock("TTH",.F.)
								TTH->TTH_NUMSEQ  := cNumSeqD
								TTH->(MsUnLock())
							EndIf
						EndIf
					EndIf
				EndIf
			Next nI
		EndIf

		If nOpca == 1 .And. nOpcx == 4//Altera

			fDelSTP()//Exclui STP dos registros da folha

			For nI := 1 to Len(aOldCols)

				If cConEst == "S"
					cUM := NGSEEK('TQM',cCodCom,1,'TQM->TQM_UM')
					DbSelectArea("TQI")
					DbSetOrder(1)
					If DbSeek(xFilial("TQI")+cPosto+cLoja+cTanque+cCombust)
						cComb := TQI->TQI_PRODUT
					EndIf
				EndIf

				dbSelectArea("TPE")
				dbSetOrder(1)
				If dbSeek(xFilial("TPE")+aCols[nI,nPOSFROTA])
					TipoAcom2 := IIf(lUPDMNTB8, TPE->TPE_SITUAC == "1", .T.)
				Else
					TipoAcom2 := .F.
				EndIf

				cDocumSD3 := NextNumero("SD3",2,"D3_DOC",.T.)
				dbSelectArea("TQN")
				dbSetOrder(01)
				If(dbSeek(xFilial("TQN")+aOldCols[nI,nPOSFROTA]+DTOS(aOldCols[nI,nPOSDATAB])+aOldCols[nI,nPOSHORAB]))
					If !lFCon//Deleta somente se o registro da folha não está conciliado
						RecLock("TQN",.F.)
						DBDelete()
					EndIf
					TQN->(MsUnLock())
				EndIf
				If !Empty(aOldCols[nI,nPOSQUALU]) .And. (aOldCols[nI,nPOSDATAB] > dBlQMov)
					MNT656EXJG(aOldCols[nI,nPOSFROTA], nI, aOldCols[nI,nPOSDATAB], .F., lDelSTP)
				EndIf

			Next nI
		EndIf

		For nI := 1 to Len(aCols)

			nW := nI

			If !Empty(aDebEst)
				If aDebEst[nI] == Nil
					aDebEst[nI] := .F.
				EndIf
			EndIf

			lNao_SD3 := .F.
			If ExistBlock("MNT656VL") //Verifica se nao deve atualizar estoque e hodometro
				lNao_SD3 := U_MNT656VL(aCols[nI][nPOSFROTA])
			EndIf

			If Len(aOldCols) >= nI
				If Altera .And. aCols[nI][nPOSHODOM] != aOldCols[nI][nPOSHODOM] .And. !Empty(aCols[nI][nPOSLUBRI])
					fAtuSTJ(nI)
				EndIf
			EndIf

			If !aCols[nI][Len(aCols[nI])]

				If lMultEmp
					aFilEmp := NGFILEMPRO(aCols[nI][nPOSFROTA])
					cEmpTTM := aFilEmp[1] //Empresa que o Bem esta cadastrado
					cFil := aFilEmp[2] //Filial que o bem esta cadastrado
					If !Empty(cEmpTTM)
						NGPrepTBL({{"ST9",01},{"TQN",01},{"TPE",01},{"STZ",01},{"STC",01},{"TQS",01}},cEmpTTM)
					EndIf
				Else
					cFil := MNTA656FIL(aCols[nI][nPOSFROTA],aCols[nI][nPOSDATAB],aCols[nI][nPOSHORAB],aCols[nI][nPOSPLACA])
				EndIf
				If cFil == cOldFil .And. (!lMultEmp .Or. (cEmpTTM == cOldEmp .And. !Empty(cEmpTTM)))
					//verifica se foi reportado Produto
					cOSLub := " "
					If !Empty(aCols[nI][nPOSLUBRI]) .And. !Empty(aOSLub)
						cOSLub := aOSLub[nI]
					EndIf
				EndIf

				//validacoes de contador
				lVirada := .F.
				n := nI
				cUM := " "
				cNumSeqD := " "

				If !Empty(aCols[nI][nPOSQUANT])

					cCCusto := ""

					If Empty(aCols[nI][nPOSPLACA])
						dbSelectArea("ST9")
						dbSetOrder(1)
						If dbSeek(cFiliST9 + aCols[nI][nPOSFROTA])
							cCCusto  := ST9->T9_CCUSTO
						EndIf
					Else
						dbSelectArea("ST9")
						dbSetOrder(14)
						If dbSeek(aCols[nI][nPOSPLACA])
							cCCusto  := ST9->T9_CCUSTO
						EndIf
					EndIf

					If lMultEmp .And. !Empty(cEmpTTM)
						If cEmpTTM <> If(FindFunction("FWGrpCompany"),FWGrpCompany(),SM0->M0_CODIGO)
							cCCusto := cCGenerico
						ElseIf cFilTTM <> If(FindFunction("FWCodFil"),FWCodFil(),SM0->M0_CODFIL)
							cCCusto := " "
						EndIf
					EndIf

					aRetTPN := MNT655TPN(aCols[nI][nPOSFROTA],aCols[nI][nPOSDATAB],aCols[nI][nPOSHORAB],aCols[nI][nPOSPLACA],xFilial("ST9"))

					If !Empty(aRetTPN[1]) .And. !Empty(aRetTPN[2])
						cCCusto  := aRetTPN[2]
					EndIf

					//chamada da funcao para debitar do estoque
					If cConEst == "S" .And. !lNao_SD3 .And. (!lFCon .Or. aDebEst[nI])
						cUM := NGSEEK('TQM',cCodCom,1,'TQM->TQM_UM')
						DbSelectArea("TQI")
						DbSetOrder(1)
						If DbSeek(xFilial("TQI")+cPosto+cLoja+cTanque+cCombust)
							cComb := TQI->TQI_PRODUT
						EndIf
						//Verifica se o MV_DOCSEQ está certo antes de entrar em execução automática, para mostrar mensagem de erro e finalizar
						If Empty(ProxNum())
							cEmpAnt := cOldEmp
							cFilAnt := cOldFil
							If lMultEmp
								NGPrepTBL({{"ST9",01},{"TQN",01},{"DA4",01},{"TT8",01},{"TPE",01},{"STZ",01},{"STC",01},{"TQS",01}},cOldEmp)
								NGABRESX("SX6",cOldEmp)
							EndIf
						EndIf
						lChkLote := .F.
						If AllTrim(GetMV("MV_NGMNTES")) == 'S' .And. !Empty(cComb) .And. ;
							((AllTrim(GetMV("MV_RASTRO")) == 'S' .And. NGSEEK('SB1',cComb,1,"B1_RASTRO") <> "N");
							.Or. (AllTrim(GetMV("MV_LOCALIZ")) == 'S' .And. NGSEEK('SB1',cComb,1,"B1_LOCALIZ") == "S"))
							lChkLote := .T.
						EndIf
						DbSelectArea("TQN")
						DbSetOrder(1)
						If aCols[nI,nPOSDATAB] > dBlQMov
							If !DbSeek(xFilial("TQN",cFil)+aCols[nI][nPOSFROTA]+DtoS(aCols[nI][nPOSDATAB])+aCols[nI][nPOSHORAB])
								cDocumSD3 := NextNumero("SD3",2,"D3_DOC",.T.)
								cNumSeqD  := MntMovEst('RE0',cTANQUE,cComb,aCols[nI][nPOSQUANT],aCols[nI][nPOSDATAB],cDocumSD3,,cCCusto)
							Else
								If TQN->TQN_QUANT <> aCols[nI][nPOSQUANT]
									cNumSeqD  := MntMovEst('DE0',cTANQUE,cComb,TQN->TQN_QUANT,TQN->TQN_DTABAST,"",,"",.T.,TQN->TQN_NUMSEQ)
									cDocumSD3 := NextNumero("SD3",2,"D3_DOC",.T.)
									cNumSeqD  := MntMovEst('RE0',cTANQUE,cComb,aCols[nI][nPOSQUANT],aCols[nI][nPOSDATAB],cDocumSD3,,cCCusto)
								EndIf
							EndIf
						EndIf

						/*If (Empty(cNumSeqD) .And. aOldCols[nI,nPOSDATAB] > dBlQMov) .And. (INCLUI .Or. (nOpca == 1 .And. nOpcx == 4))
							DisarmTransaction()
							Return .F.
						EndIf*/
						//Ponto de Entrada para altecoes finais no SD3
						If ExistBlock("MNT655D3CC")
							ExecBlock("MNT655D3CC", .F. , .F. , {'RE0', ST9->T9_CODBEM, cCCusto, ST9->T9_FILIAL })
						EndIf
					EndIf

					cAbast := GETSXENUM('TQN','TQN_NABAST')
					aArea := GetArea()
					DbSelectArea("TQN")
					DbSetOrder(01)
					If ((Empty(dBlQMov) .Or. (aCols[nI][nPOSDATAB] <= dBlQMov)) .And. (lFCon .Or. !aDebEst[nI])) .And.;
					   DbSeek(xFilial("TQN",cFil)+aCols[nI][nPOSFROTA]+DtoS(aCols[nI][nPOSDATAB])+aCols[nI][nPOSHORAB])
					   //Se Data de estoque fechada e folha conciliada, só altera Contador

						RecLock("TQN",.F.)
						TQN->TQN_HODOM := aCols[nI][nPOSHODOM]
						TQN->(MsUnLock())

					If !Empty(aConc)
						lConc := !Empty(aConc[nI][2])
					EndIf

					ElseIf (!DbSeek(xFilial("TQN",cFil)+aCols[nI][nPOSFROTA]+DtoS(aCols[nI][nPOSDATAB])+aCols[nI][nPOSHORAB])) .Or.;
					       ((aCols[nI][nPOSDATAB] >= dBlQMov) .And. lConc)

						If Altera .And. aDebEst[nI] .And. (Empty(dBlQMov) .Or. (aCols[nI][nPOSDATAB] > dBlQMov)) .And. Len(aOldCols) >= nI

							cFilTQF := MNT655FTQF(aOldCols[nI][nPOSDATAB],cNumSeqD,aOldCols[nI][nPOSQUANT])
							cUM := NGSEEK('TQM', cCombust, 1, 'TQM->TQM_UM', cFilTQF)
							cDocumSD3 := NGSEEK('SD3', cNumSeqD + 'E0', 4,'SD3->D3_DOC', cFilTQF)

							NgMovEstoque('PRO',cTanque,TQI->TQI_PRODUT,cNumSeqD,cUM,aOldCols[nI][nPOSQUANT],;
							             aOldCols[nI][nPOSDATAB],cDocumSD3,cCCusto,cFilTQF,aOldCols[nI][nPOSFROTA])
						EndIf

						If !Empty(aConc) .And. Len(aConc) >= nI
							lConc := !Empty(aConc[nI][2])
						EndIf

						lAlterTQN := .T.
						If (DbSeek(xFilial("TQN",cFil)+aCols[nI][nPOSFROTA]+DtoS(aCols[nI][nPOSDATAB])+aCols[nI][nPOSHORAB])) .And.;
					       ((aCols[nI][nPOSDATAB] >= dBlQMov) .And. lConc)
							lAlterTQN := .F.
						EndIf

						RecLock("TQN",lAlterTQN)
						TQN->TQN_FILIAL := IIF(NGSX2MODO("TQN")=="C",xFilial("TQN"),cFIL)
						TQN->TQN_PLACA  := aCols[nI][nPOSPLACA]
						TQN->TQN_FROTA  := aCols[nI][nPOSFROTA]
						TQN->TQN_CNPJ   := NGSEEK('TQF',cPosto+cLoja,1,'TQF->TQF_CNPJ')
						TQN->TQN_POSTO  := cPosto
						TQN->TQN_LOJA   := cLoja
						TQN->TQN_NOTFIS := cFolha
						TQN->TQN_DTABAS := aCols[nI][nPOSDATAB]
						TQN->TQN_HRABAS := aCols[nI][nPOSHORAB]
						TQN->TQN_QUANT  := aCols[nI][nPOSQUANT]
						TQN->TQN_CODCOM := cCombust //Código do combustível.

						If lMMoeda .And. FindFunction("NGCALCUSMD")
							aCstMoeda       := MNT656VUMD(aCols[nI][nPOSDATAB],aCols[nI][nPOSHORAB],TQN->TQN_CODCOM,If(lMMoeda,aCols[nI][nPOSMOEDA],""))
							TQN->TQN_VALUNI := aCstMoeda[1]
							TQN->TQN_MOEDA  := aCstMoeda[2]
				   		Else
				   			TQN->TQN_VALUNI := MNT656VALU(aCols[nI][nPOSDATAB],aCols[nI][nPOSHORAB],TQN->TQN_CODCOM,If(lMMoeda,aCols[nI][nPOSMOEDA],""))
				     		If lMMoeda
				     			TQN->TQN_MOEDA := "1"
				     		EndIf
				     	EndIf

						TQN->TQN_VALTOT := aCols[nI][nPOSQUANT] * TQN->TQN_VALUNI
						TQN->TQN_HODOM  := aCols[nI][nPOSHODOM]
						TQN->TQN_CODVIA := " "
						TQN->TQN_ESCALA := " "
						TQN->TQN_TANQUE := cTanque
						TQN->TQN_BOMBA  := cBomba
						TQN->TQN_NABAST := cAbast
						If !Empty(aCols[nI][nPOSMOTOR])
							TQN->TQN_CODMOT := aCols[nI][nPOSMOTOR]
						Else
							TQN->TQN_CODMOT := cMotorista
						EndIf
						TQN->TQN_USUARI := If(Len(TQN->TQN_USUARI) > 15,cUsername,Substr(cUsuario,7,15))
						TQN->TQN_AUTO   := "2"
						TQN->TQN_NUMSEQ := cNumSeqD
						TQN->TQN_DTEMIS := aCols[nI][nPOSDATAB]
						TQN->TQN_DTPGMT := MNT635DTPG(cPosto,cLoja,aCols[nI][nPOSDATAB],aCols[nI][nPOSHORAB])
						TQN->TQN_CCUSTO := cCCusto
						TQN->TQN_CENTRA := ST9->T9_CENTRAB
						TQN->TQN_ORDENA := INVERTE(aCols[nI][nPOSDATAB])
						TQN->TQN_NUMSGC := MN655NUMSGC()
						TQN->TQN_DTDIGI := dDatabase
						TQN->TQN_OSLUBR := cOSLub
						If NGCADICBASE('TQN_EMPORI','D','TTM',.F.)
							TQN->TQN_EMPORI := cOldEmp
							TQN->TQN_FILORI := cOldFil
						EndIf
						If lSegCont
							TQN->TQN_POSCO2 := aCols[nI][nPOSCONT2]
						EndIf
						If nI <= Len(aConc) .And. !aDebEst[nI]
							TQN->TQN_DTCON  := aConc[nI][2]//Data da conciliação
						EndIf
						TQN->(MsUnlock())
						dbSelectArea("TQN")
						ConfirmSX8()
						AADD(aGravaLog,{SubStr(cUsuario,7,15),DTOC(dDATABASE),Time(),"INCLUSAO",AllTrim(Str(Recno())),TQN->TQN_NOTFIS,TQN->TQN_FILIAL,SM0->M0_CODIGO})
					EndIf

					RestArea(aArea)

						//----------------------------------------
						//Inclui historico do contador da Bomba
						//----------------------------------------
						NGIncTTV(TQN->TQN_POSTO,TQN->TQN_LOJA,TQN->TQN_TANQUE,TQN->TQN_BOMBA,TQN->TQN_DTABAS,TQN->TQN_HRABAS,"2",,TQN->TQN_QUANT,TQN->TQN_NABAST) //,TTA->TTA_RESPON)
				EndIf
				//GRAVA STP
				If !lNao_SD3
					If !lVirada
						n := nI
						NGTRETCON(aCols[nI][nPOSFROTA],aCols[nI][nPOSDATAB],aCols[nI][nPOSHODOM],aCols[nI][nPOSHORAB],1,,,IIF(!Empty(aCols[nI][nPOSQUANT]),"A","C"),cFil)
						//GERAR O.S AUTOMATICA POR CONTADOR
						If !lGeraOSAut
							If nI == 1
								If (cGeraPrev = "S" .Or. cGeraPrev = "C" .Or. cGeraPrev = "A") .And. !Empty(aCols[nI][nPOSHODOM])
									If cGeraPrev = "C"
										If MsgYesNo(STR0123+chr(13)+chr(13); //"Deseja que seja verificado a existência de o.s automática por contador?"
											+STR0122,STR0037) //"Confirma (Sim/Não)"###"ATENÇÃO"
											NGGEROSAUT(aCols[nI][nPOSFROTA],aCols[nI][nPOSHODOM],cFil)
											lGeraOSAut := .T.
										EndIf
									Else
										NGGEROSAUT(aCols[nI][nPOSFROTA],aCols[nI][nPOSHODOM],cFil)
										lGeraOSAut := .T.
									EndIf
								EndIf
							EndIf
						ElseIf !Empty(aCols[nI][nPOSHODOM])
							NGGEROSAUT(aCols[nI][nPOSFROTA],aCols[nI][nPOSHODOM],cFil)
						EndIf
					Else
						DbSelectArea("STP")
						DbSetOrder(5)
						DbSeek(xFilial("STP",cFil)+aCols[nI][nPOSFROTA]+DTOS(aCols[nI][nPOSDATAB])+aCols[nI][nPOSHORAB])
						If STP->TP_POSCONT == aCols[nI][nPOSHODOM] .And. (STP->TP_TIPOLAN $ 'CM')
							RecLock("STP",.F.)
							STP->TP_TIPOLAN := IIF(!Empty(aCols[nI][nPOSQUANT]),"A","C")
							STP->(MsUnlock())
						EndIf
					EndIf
					//gravacao contador 2
					If lSegCont
						If TIPOACOM2
//							If !MNT655HOD(2)
								cEmpAnt := cOldEmp
								cFilAnt := cOldFil
								If lMultEmp
									NGPrepTBL({{"ST9",01},{"TQN",01},{"DA4",01},{"TT8",01},{"TPE",01},{"STZ",01},{"STC",01},{"TQS",01}},cOldEmp)
									NGABRESX("SX6",cOldEmp)
								EndIf
//							EndIf
							n := nI
							If !lVirada
								NGTRETCON(aCols[nI][nPOSFROTA],aCols[nI][nPOSDATAB],aCols[nI][nPOSCONT2],aCols[nI][nPOSHORAB],2,,,IIF(!Empty(aCols[nI][nPOSQUANT]),"A","C"),cFil)
								//GERAR O.S AUTOMATICA POR CONTADOR
								If !lGeraOSAut
									If nI == 1
										If (cGeraPrev = "S" .Or. cGeraPrev = "C" .Or. cGeraPrev = "A") .And. !Empty(aCols[nI][nPOSCONT2])
											If cGeraPrev = "C"
												If MsgYesNo(STR0123+chr(13)+chr(13); //"Deseja que seja verificado a existência de o.s automática por contador?"
													+STR0122,STR0037) //"Confirma (Sim/Não)"###"ATENÇÃO"
													NGGEROSAUT(aCols[nI][nPOSFROTA],aCols[nI][nPOSCONT2],cFil)
													lGeraOSAut := .T.
												EndIf
											Else
												NGGEROSAUT(aCols[nI][nPOSFROTA],aCols[nI][nPOSCONT2],cFil)
												lGeraOSAut := .T.
											EndIf
										EndIf
									EndIf
								ElseIf !Empty(aCols[nI][nPOSCONT2])
									NGGEROSAUT(aCols[nI][nPOSFROTA],aCols[nI][nPOSCONT2],cFil)
								EndIf
							Else
								DbSelectArea("TPP")
								DbSetOrder(5)
								DbSeek(xFilial("TPP",cFil)+aCols[nI][nPOSFROTA]+DTOS(aCols[nI][nPOSDATAB])+aCols[nI][nPOSHORAB])
								If TPP->TPP_POSCON == aCols[nI][nPOSCONT2]  .And. (TPP->TPP_TIPOLA $ 'CM')
									RecLock("TPP",.F.)
									TPP->TPP_TIPOLA := "A"
									TPP->(MsUnLock())
								EndIf
							EndIf
						EndIf
					EndIf
				EndIf
				If lMultEmp .And. !Empty(cEmpTTM)
					NGPrepTBL({{"ST9",01},{"TQN",01},{"TPE",01},{"STZ",01},{"STC",01},{"TQS",01}},cOldEmp)
				EndIf
			EndIf

		Next nI
		aRastro := {}
		aQtdRas := {}

	ElseIf nOpca == 1 .And. nOpcx == 5

		If(dDataAbast < dDtQDAB) .Or.;
		  ((dDataAbast == dDtQDAB) .And. (cHrAb656 <= cHQDAB))//Se a data do parâmetro de digitação de abastecimento estiver fechada

				ApMsgStop(STR0210+; //Nenhuma inclusão ou exclusão de abastecimento poderá ser processada depois de:
						  cValToChar(dDtQDAB) + ".",STR0037) //"ATENÇÃO"
						  DisarmTransaction()
						  Return .F.

		EndIf

		For nI := 1 to Len(aCols)
			If lMultEmp
				aFilEmp := NGFILEMPRO(aCols[nI][nPOSFROTA])
				cEmpTTM := aFilEmp[1] //Empresa que o Bem esta cadastrado
				cFilBem := aFilEmp[2] //Filial que o bem esta cadastrado
				If !Empty(cEmpTTM)
					NGPrepTBL({{"ST9",01},{"TQN",01},{"TPE",01},{"STZ",01},{"STC",01},{"TQS",01}},cEmpTTM)
				EndIf
			EndIf

			dbSelectArea("ST9")
			dbSetOrder(16)
			dbSeek(aCols[nI][nPOSFROTA])
			cCodBem := ST9->T9_CODBEM
			n := nI
			MNT656EXJG(aCols[nI,nPOSFROTA], nI, aCols[nI,nPOSDATAB])

			If lMultEmp .And. !Empty(cEmpTTM)
				NGPrepTBL({{"ST9",01},{"TQN",01},{"TPE",01},{"STZ",01},{"STC",01},{"TQS",01}},cOldEmp)
			EndIf
		Next

		dbSelectArea("TTA")
		dbGoTo(nRecno)
		RecLock("TTA",.F.)
		dbDelete()
		TTA->(MsUnlock())

		If lAferTTH
			dbSelectArea("TTH")
			dbSetOrder(2)
			dbSeek(xFilial("TTH")+cPosto+cLoja+cFolha)
			While !Eof() .And. TTH->(TTH_FILIAL+TTH_POSTO+TTH_LOJA+TTH_FOLHA) == xFilial("TTH")+cPosto+cLoja+cFolha
				If AliasInDic("TTV")
					If NGIFDBSEEK("TTV",TTH->TTH_POSTO+TTH->TTH_LOJA+TTH->TTH_TANQUE+TTH->TTH_BOMBA+;
						DTOS(TTH->TTH_DTABAS)+TTH->TTH_HRABAS+Space(Len(TTV->TTV_NABAST)),1)
						NGDelTTV()
					EndIf
				EndIf

				If cUsaInt3  = "S" .And. NGSEEK("TTX",TTH->TTH_MOTIV2,1,'TTX_ATUEST') = "1"
					NGIFDBSEEK("TQI",TTH->TTH_POSTO+TTH->TTH_LOJA+TTH->TTH_TANQUE+TTH->TTH_CODCOM,1)
					MntMovEst("DE0",TTH->TTH_TANQUE,TQI->TQI_PRODUT,TTH->TTH_QUANT,TTH->TTH_DTABAS,"",Nil,Nil,.T.,TTH->TTH_NUMSEQ)
				EndIf

				dbSelectArea("TTH")
				RecLock("TTH",.F.)
				dbDelete()
				TTH->(MsUnLock())
				TTH->(dbSkip())
			End
		EndIf
	EndIf

	If Len(aGravaLog) != 0
		If ExistBlock("LOGABAST")
			ExecBlock("LOGABAST",.F.,.F.,{aGravaLog})
		EndIf
	EndIf

	cEmpAnt := cOldEmp
	cFilAnt := cOldFil
	If lMultEmp
		NGPrepTBL({{"ST9",01},{"TQN",01},{"DA4",01},{"TT8",01},{"TPE",01},{"STZ",01},{"STC",01},{"TQS",01}},cOldEmp)
		NGABRESX("SX6",cOldEmp)
	EndIf

	For nI := 1 To Len(aBensLocks)
		UnLockByName(aBensLocks[nI])
	Next nI

	DbSelectArea("TTA")
	DbSetOrder(1)
	dbGoTo(nRecTTA)

	End Transaction

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} RecBkpTTV
Recupera o backup efetuado na TTV

@sample
RecBkpTTV(aTTVBkp)

@param aTTVBkp: Array com os registros a serem recuperados
@author Wexlei Silveira
@since 07/04/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Function RecBkpTTV(aTTVBkp)

Local nLoop

For nLoop := 1 to Len(aTTVBkp)
	NGIncTTV(aTTVBkp[nLoop,1], aTTVBkp[nLoop,2], aTTVBkp[nLoop,3], aTTVBkp[nLoop,4], aTTVBkp[nLoop,5],;
			 aTTVBkp[nLoop,6], "2", aCols[nLoop,14], aCols[nLoop,7], aTTVBkp[nLoop,9])
Next nLoop

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} fDelTQN
Deleta a folha de abastecimento que foi editada, comparando o aCols
antigo (aOldCols) com o aCols novo para deletar o registro alterado
antes de inserir o novo.

@sample
fDelTQN()

@author Wexlei Silveira
@since 15/04/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fDelTQN()

Local nLoop

For nLoop := 1 to Len(aOldCols)
	If(aOldCols[nLoop,1] != aCols[nLoop,1] .Or. aOldCols[nLoop,2] != aCols[nLoop,2] .Or. aOldCols[nLoop,3] != aCols[nLoop,3] .Or. aOldCols[nLoop,4] != aCols[nLoop,4] .Or.;
	   aOldCols[nLoop,5] != aCols[nLoop,5] .Or. aOldCols[nLoop,6] != aCols[nLoop,6] .Or. aOldCols[nLoop,7] != aCols[nLoop,7] .Or. aOldCols[nLoop,8] != aCols[nLoop,8] .Or.;
	   aOldCols[nLoop,9] != aCols[nLoop,9] .Or. aOldCols[nLoop,10] != aCols[nLoop,10] .Or. aOldCols[nLoop,11] != aCols[nLoop,11])
		dbSelectArea("TQN")
		dbSetOrder(01)
		If(dbSeek(xFilial("TQN",cFilBem)+aOldCols[nLoop,nPOSFROTA]+DTOS(aOldCols[nLoop,nPOSDATAB])+aOldCols[nLoop,nPOSHORAB]))
			RecLock("TQN",.F.)
			DBDelete()
			TQN->(MsUnLock())
		EndIf
	EndIf
Next nLoop

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |MNT655Head³ Autor ³ Marcos Wagner Junior  ³ Data ³ 15/10/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta aHeader da MsNewGetDados para o Alias: TQN           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA656                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNT655Head(nOpcx)

Local cCstWhen := ""

dbSelectArea("SX3")
dbSetOrder(2)

dbseek("TQN_DTABAS")
noBrw1++
cValidTNQ := "MNT656VLC() .And. MNT656ENC(1) .And. VAL656DTHR(M->TQN_DTABAS,1,.T.)"
If !Empty(SX3->X3_VALID)
	cValidTNQ += " .And. "+Alltrim(SX3->X3_VALID)
EndIf
Aadd(aHeader,{STR0023,X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,cValidTNQ,X3_USADO,X3_TIPO,X3_F3,/*X3_CONTEXT*/.T.,X3_CBOX,'dDataAbast', "MNT656HED('DTABAST')"}) //"Data Abast."

dbseek("TQN_HRABAS")
noBrw1++
If !Empty(SX3->X3_VALID)
	cValidTNQ := Alltrim(SX3->X3_VALID) + " .And. MNT656VLC() .And. MNT656ENC(2) .And. VAL656DTHR(M->TQN_HRABAS,2,.T.)"
EndIf
aAdd(aHeader,{STR0024,X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,cValidTNQ,X3_USADO,X3_TIPO,X3_F3, X3_CONTEXT, X3_CBOX, X3_RELACAO, "MNT656HED('HRABAST')"}) //"Hora Abast."

dbseek("TQN_FROTA")
noBrw1++
cValidTNQ := "MNT656VLC() .And. MNT656COM()"
If !Empty(SX3->X3_VALID)
	cValidTNQ += " .And. "+ "MNT656EXIST()"
EndIf
Aadd(aHeader,{STR0025,X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,cValidTNQ,X3_USADO,X3_TIPO,X3_F3,/*X3_CONTEXT*/.T.,X3_CBOX,X3_RELACAO, "MNT656HED('VEIC')"}) //"Veiculo"

dbseek("TQN_PLACA")
noBrw1++
Aadd(aHeader,{Trim(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"MNT656VLC() .And. MNT656PLACA()",X3_USADO,X3_TIPO,X3_F3,/*X3_CONTEXT*/.T.,X3_CBOX,X3_RELACAO, "MNT656HED('PLACA')"}) //Placa

dbseek("TQN_HODOM")
noBrw1++

	cValidTNQ := Alltrim(SX3->X3_VALID)
If!Altera
	If !Empty(cValidTNQ)
		cValidTNQ += " .And. "
	EndIf

	cValidTNQ += "MNT655HOD()"
EndIf

Aadd(aHeader,{STR0026,X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,cValidTNQ,X3_USADO,X3_TIPO,X3_F3,/*X3_CONTEXT*/.T.,X3_CBOX,X3_RELACAO, "MNT656HED('CONTADOR')"}) //"Contador"

If lSegCont
	dbseek("TQN_POSCO2")
	noBrw1++
	cValidTNQ := Alltrim(SX3->X3_VALID)
	If !Altera
		If !Empty(cValidTNQ)
			cValidTNQ += " .And. "
		EndIf
		cValidTNQ += "MNT655HOD(2)"
	EndIf
	Aadd(aHeader,{Trim(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,cValidTNQ,X3_USADO,X3_TIPO,X3_F3,/*X3_CONTEXT*/.T.,X3_CBOX,X3_RELACAO, "MNT656HED('CONTADOR2')"}) //"Contador 2"
EndIf

dbseek("TQN_QUANT")
If Inclui
	cTQNValid := StrTran(SX3->X3_VALID,'NGMAQUEZERO(M->TQN_QUANT,"TQN_QUANT",.T.)','IF(!Empty(M->TQQ_QUANT),NGMAQUEZERO(M->TQQ_QUANT,"TQQ_QUANT",.T.),.T.)')
Else
	cTQNValid := StrTran(SX3->X3_VALID,'NGMAQUEZERO(M->TQN_QUANT,"TQN_QUANT",.T.)','NGMAQUEZERO(M->TQQ_QUANT,"TQQ_QUANT",.T.)')
EndIf

cTQNValid := StrTran(Upper(cTQNValid), Upper("MNA655QC()"), "(!Empty(TQN->TQN_DTCON) .Or. MNA655QC())")//Só valida se o registro não estiver conciliado

dbseek("TQQ_QUANT")
noBrw1++
cValidTNQ := "MNT656VLC() .And. MNTA656CAP()"
If !Empty(cTQNValid)
	cValidTNQ += " .And. " + Alltrim(cTQNValid)
EndIf
cValidTNQ += " .And. MNTA656MAR(1)"
Aadd(aHeader,{STR0027,X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,cValidTNQ,X3_USADO,X3_TIPO,X3_F3,/*X3_CONTEXT*/.T.,X3_CBOX,X3_RELACAO, "nLanca <> cProduto .And. MNT656HED('QUANTID')"}) //"Quantidade"

dbseek("TT_CODIGO")
noBrw1++
Aadd(aHeader,{STR0018,X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"MNT656VLC() .And. EXISTCPO('SB1',M->TT_CODIGO) .And. MNT656BLOK()",X3_USADO,X3_TIPO,"SB1",/*X3_CONTEXT*/.T.,X3_CBOX,X3_RELACAO}) //"Produto"

dbseek("TPE_AJUSCO")
noBrw1++
cValidTNQ := "MNT656VLC() .And. "
If lUPDMNTC5
	cValidTNQ += "MNT656BCAD() .And. "
EndIf
cValidTNQ += "POSITIVO() .And. MNTA656MAR(2)"
Aadd(aHeader,{STR0028,X3_CAMPO,"@E 999,999.999",9,3,cValidTNQ,X3_USADO,X3_TIPO,X3_F3,X3_CONTEXT,X3_CBOX,X3_RELACAO}) //"Qtd Prod."

dbseek("TQG_ORDENA")
noBrw1++
Aadd(aHeader,{STR0029,X3_CAMPO,X3_PICTURE,1,X3_DECIMAL,"MNT656VLC() .And. MNT656VLUB()",X3_USADO,X3_TIPO,X3_F3,/*X3_CONTEXT*/.T.,STR0030,X3_RELACAO}) //"T/R"###"1=Troca;2=Reposicao"

dbseek("TQN_CODMOT")
noBrw1++
Aadd(aHeader,{STR0031,X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"MNT656VLC() .And. " + X3_VALID,X3_USADO,X3_TIPO,"DA4",/*X3_CONTEXT*/.T.,X3_CBOX,X3_RELACAO, "MNT656HED('MOTORIS')"}) //"Motorista"

Dbseek("TL_LOCAL")
noBrw1++
Aadd(aHeader,{Trim(X3TITULO()),x3_campo,x3_picture,x3_tamanho,x3_decimal,"MNT656VLC() .And. NG656ALM()",x3_usado,x3_tipo,x3_f3,/*X3_CONTEXT*/.T.,x3_cbox,x3_relacao})

If lRastr

	dbseek("TL_LOTECTL")
	noBrw1++
	Aadd(aHeader,{Trim(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"MNT656VLC() .And. NG656LOTCT()",X3_USADO,X3_TIPO,X3_F3,/*X3_CONTEXT*/.T.,X3_CBOX,X3_RELACAO})

	dbseek("TL_NUMLOTE")
	noBrw1++
	Aadd(aHeader,{Trim(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"MNT656VLC() .And. NG656NUMLO()",X3_USADO,X3_TIPO,X3_F3,/*X3_CONTEXT*/.T.,X3_CBOX,X3_RELACAO})

	dbseek("TL_DTVALID")
	noBrw1++
	Aadd(aHeader,{Trim(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"MNT656VLC() .And. " + X3_VALID,X3_USADO,X3_TIPO,X3_F3,/*X3_CONTEXT*/.T.,X3_CBOX,X3_RELACAO})

	dbseek("TL_LOCALIZ")
	noBrw1++
	Aadd(aHeader,{Trim(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"MNT656VLC() .And. NG656LOCAL()",X3_USADO,X3_TIPO,X3_F3,/*X3_CONTEXT*/.T.,X3_CBOX,X3_RELACAO})

	dbseek("TL_NUMSERI")
	noBrw1++
	Aadd(aHeader,{Trim(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"MNT656VLC() .And. " + X3_VALID,X3_USADO,X3_TIPO,X3_F3,/*X3_CONTEXT*/.T.,X3_CBOX,X3_RELACAO})
EndIf
dbseek("TTA_CONBOM")
noBrw1++
Aadd(aHeader,{STR0153,X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"MNT656VLC() .And. Positivo()",X3_USADO,X3_TIPO,X3_F3,/*X3_CONTEXT*/.T.,X3_CBOX,X3_RELACAO}) //"Custo"
cCstWhen := SX3->X3_WHEN

If dbseek("TL_MOEDA")
	noBrw1++
	Aadd(aHeader,{Trim(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"MNT656VLC() .And. " + X3_VALID,X3_USADO,X3_TIPO,X3_F3,/*X3_CONTEXT*/.T.,X3_CBOX,X3_RELACAO,cCstWhen}) //"Moeda"
EndIf

dbseek("TP9_VALANO")
noBrw1++
Aadd(aHeader,{STR0032,X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"MNT656VLC() .And. " + X3_VALID,X3_USADO,X3_TIPO,X3_F3,/*X3_CONTEXT*/.T.,X3_CBOX,X3_RELACAO}) //"Marcador"

//-------------------------------------------------------------
// Ponto de Entrada que possibilita mudar ordenação do aHeader
//-------------------------------------------------------------
If ExistBlock("MNTA656H")
	ExecBlock("MNTA656H", .F. , .F.,{aHeader})
EndIf

// Carrega Tecla de Atalho F6 no campo Produto
If lUPDMNTC5
	SetKey(VK_F6, {|| MNT656F6() }) // Lubrificantes
EndIf

nPOSDATAB := aSCAN(aHeader,{|x| Trim(Upper(x[2])) == "TQN_DTABAS"})
nPOSHORAB := aSCAN(aHeader,{|x| Trim(Upper(x[2])) == "TQN_HRABAS"})
nPOSFROTA := aSCAN(aHeader,{|x| Trim(Upper(x[2])) == "TQN_FROTA"})
nPOSHODOM := aSCAN(aHeader,{|x| Trim(Upper(x[2])) == "TQN_HODOM"})
nPOSQUANT := aSCAN(aHeader,{|x| Trim(Upper(x[2])) == "TQQ_QUANT"})
nPOSPLACA := aSCAN(aHeader,{|x| Trim(Upper(x[2])) == "TQN_PLACA"})
If lSegCont
	nPOSCONT2 := aSCAN(aHeader,{|x| Trim(Upper(x[2])) == "TQN_POSCO2"})
EndIf
nPOSLUBRI := aSCAN(aHeader,{|x| Trim(Upper(x[2])) == "TT_CODIGO"})
nPOSQUALU := aSCAN(aHeader,{|x| Trim(Upper(x[2])) == "TPE_AJUSCO"})
nPOSTRREP := aSCAN(aHeader,{|x| Trim(Upper(x[2])) == "TQG_ORDENA"})
nPOSMOTOR := aSCAN(aHeader,{|x| Trim(Upper(x[2])) == "TQN_CODMOT"})
nPOSALMOX := aSCAN(aHeader,{|x| Trim(Upper(x[2])) == "TL_LOCAL"})
nPOSLOTE  := aSCAN(aHeader,{|x| Trim(Upper(x[2])) == "TL_LOTECTL"})
nPOSSUBLO := aSCAN(aHeader,{|x| Trim(Upper(x[2])) == "TL_NUMLOTE"})
nPOSDTVAL := aSCAN(aHeader,{|x| Trim(Upper(x[2])) == "TL_DTVALID"})
nPOSLOCAL := aSCAN(aHeader,{|x| Trim(Upper(x[2])) == "TL_LOCALIZ"})
nPOSNUMSE := aSCAN(aHeader,{|x| Trim(Upper(x[2])) == "TL_NUMSERI"})
nPOSCUSTO := aSCAN(aHeader,{|x| Trim(Upper(x[2])) == "TTA_CONBOM"})
nPOSMARCA := aSCAN(aHeader,{|x| Trim(Upper(x[2])) == "TP9_VALANO"})
nPOSMOEDA := aSCAN(aHeader,{|x| Trim(Upper(x[2])) == "TL_MOEDA"  })

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} MNT656VLC
Valida se o registro está conciliado e exibe mensagem caso o campo
sofra alteração.

@sample
MNT656HED()

@author Wexlei Silveira
@since 14/04/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Function MNT656VLC()
/*Se data do parâmetro de digitação de abastecimento estiver aberta, data do
estoque aberta, folha já conciliada e a alteração envolve a exclusão de linha, ou
alteração de litros, deve emitir mensagem ao usuário, apenas 1x por linha, advertindo
que a informação já está conciliada e que os valores serão estornados do estoque.*/
Local aArea := GetArea()

	dbSelectArea("TQN")
	dbSetOrder(01)
	If(dbSeek(xFilial("TQN")+aCols[n,nPOSFROTA]+DTOS(aCols[n,nPOSDATAB])+aCols[n,nPOSHORAB]))

		If ((dDataAbast > dDtQDAB) .Or. ((dDataAbast == dDtQDAB) .And. (cHrAb656 > cHQDAB)) .And. (dDataAbast > dBlQMov)) .And. !Empty(TQN->TQN_DTCON)
		    If !aDebEst[n]
		    	MsgInfo(STR0209,STR0138)//A informação já está conciliada, por isso, os valores serão estornados do estoque
		    	aDebEst[n] := .T.
		    EndIf
		EndIf
	EndIf

RestArea(aArea)

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} MNT656HED
Habilita os campos para edição

@sample
MNT656HED()

@param cCampo: Nome (ou parte) do campo a ser validado

@author Wexlei Silveira
@since 14/04/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Function MNT656HED(cCampo)
// #1: Se a	Data do parâmetro de digitação de abastecimento (MV_MNTQDAB) estiver fechada,
		 //não deve permitir qualquer tipo de alteração, exclusão, inclusão da folha
// #2: Se Data do estoque (MV_DBLQMOV) fechada:
// #2#1: Se Folha já conciliada (baixada): não deve permitir exclusão. Se for alteração, só deve permitir caso seja de odometro
		   //Se Folha não conciliada: permite qualquer tipo de alteração/exclusão
// #2#2: Data do estoque (MV_DBLQMOV) aberta:
		   //Folha já conciliada (baixada): se a alteração envolve a exclusão de linha, ou alteração de litros,
		   //deve emitir mensagem ao usuário advertindo que a informação já está conciliada e que os valores serão estornados do estoque.
		   //Após salvar a folha novamente, estornar estoque baixado, e a nova informação digitada deve aparecer novamente durante a conciliação
		   //das informações de abastecimento para aquela filial + posto + tanque + combustível
		   //Folha não conciliada: permite qualquer tipo de alteração/exclusão
Local lHabilita := .T.
Local lSegCon

dbSelectArea("TPE")
dbSetOrder(1)
lSegCon := dbSeek(xFilial("TPE") + aCols[n,nPOSFROTA])

If Altera

	If aCols[n,nPOSDATAB] > dBlQMov .Or. (cCampo == 'CONTADOR' .Or. cCampo == 'CONTADOR2')
		If(aCols[n,nPOSDATAB] > dDtQDAB) .Or. ((aCols[n,nPOSDATAB] == dDtQDAB) .And.;
		  (aCols[n,nPOSHORAB] > cHQDAB))//Se data do parâmetro de digitação de abastecimento estiver aberta

			If lFCon .And. !(aCols[n,nPOSDATAB] > dBlQMov)//Se a folha está conciliada e data do estoque fechada

				lHabilita := (cCampo == 'CONTADOR' .Or. (cCampo == 'CONTADOR2' .And. lSegCon))

			ElseIf(aCols[n,nPOSDATAB] > dBlQMov)//Se Data do estoque aberta

				lHabilita := .T.

			Else//Se data do estoque fechada

				If !Empty(TQN->TQN_DTCON)//Folha já conciliada
					lHabilita := (cCampo == 'CONTADOR' .Or. (cCampo == 'CONTADOR2' .And. lSegCon))
				Else
					lHabilita := .T.
				EndIf

			EndIf

		Else//Se data do parâmetro de digitação de abastecimento estiver fechada, não permite alteração
			lHabilita := .F.
		EndIf
	Else
		lHabilita := .F.
	EndIf

EndIf

If (cCampo == 'CONTADOR2' .And. !lSegCon) .Or. (Altera .And. !Empty(aCols[n,nPOSLUBRI]) .And. (cCampo != 'CONTADOR' .Or. cCampo != 'CONTADOR2') .And. cCampo != "QUANTID")
	lHabilita := .F.
ElseIf cCampo == 'CONTADOR2' .And. lUPDMNTB8
	dbSelectArea("TPE")
	dbSetOrder(1)
	If dbSeek(xFilial("TPE")+aCols[n,nPOSFROTA])
		lHabilita := IIf(lUPDMNTB8, TPE->TPE_SITUAC == "1", .T.)
	Else
		lHabilita := .F.
	EndIf
EndIf

Return lHabilita
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |MNT655Brw ³ Autor ³ Marcos Wagner Junior  ³ Data ³ 15/10/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta aCols da MsNewGetDados para o Alias: TQN             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA656                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNT655Brw()

Local nI

Aadd(aCols,Array(noBrw1+1))
For nI := 1 To noBrw1
   aCols[1][nI] := CriaVar(aHeader[nI][2])
	If nI == 1
		aCols[1][nPOSDATAB] := dDataAbast
	EndIf
Next
aCols[1][noBrw1+1] := .F.

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MenuDef  ³ Autor ³ Rafael Diogo Richter  ³ Data ³02/02/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Utilizacao de Menu Funcional.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMNT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados         ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
Local aRotTmp
Local aRotina :=	{ { STR0033 , "AxPesqui"   , 0 , 1},; //"Pesquisar"
		              { STR0034, "MNTA656INC" , 0 , 2},; //"Visualizar"
      		        { STR0035, "MNTA656INC" , 0 , 3},; //"Incluir"
		              { STR0056, "MNTA656INC" , 0 , 4},; //"Alterar"
      		        { STR0057, "MNTA656DEL"    , 0 , 5, 3}} //"Excluir"

//AAdd(aRotina,{STR0100,"MNT656FIL()",0,6}) //"Filtro"
dbSelectArea("SX6")
dbSetOrder(1)
If dbSeek(xFilial("SX6")+"MV_MNTQDAB")
	AAdd(aRotina,{STR0101,"MNT656PAR",0,2}) //"Parâmetro"
EndIf

If ExistBlock("MNTA656B")
	aRotTmp := ExecBlock("MNTA656B", .F. , .F.,{aRotina})
	If ValType(aRotTmp) == "A"
		aRotina := aRotTmp
	EndIf
EndIf

Return aRotina
//-------------------------------------------------------------------
/*/{Protheus.doc} MNTA656WHD

Fecha os campos descritivos

@author Marcos Wagner Junior
@since 15/10/2008
@sample MNTA656
/*/
//-------------------------------------------------------------------
Function MNTA656WHD()
Return .F.
//-------------------------------------------------------------------
/*/{Protheus.doc} MNTA656WHE

Fecha os campos quando nao se esta incluindo

@author Marcos Wagner Junior
@since 15/10/2008
@sample MNTA656
/*/
//-------------------------------------------------------------------
Function MNTA656WHE()
Return Inclui .Or. Altera
//-------------------------------------------------------------------
/*/{Protheus.doc} MNTA656WIA

Fecha o campo Combustivel Atual

@author Marcos Wagner Junior
@since 15/10/2008
@sample MNTA656
/*/
//-------------------------------------------------------------------
Function MNTA656WIA()

If Inclui .And. !lTpLub .And. !Empty(cTanque) .And. !Empty(cBomba) .And. !Empty(cTTAComb)
	Return .T.
Endif
/*
nCombAtu  := 0
nCombTot  := 0
nCombDign := 0
CombDif   := 0
*/
Return .F.
//-------------------------------------------------------------------
/*/{Protheus.doc} MNTA656SEC

Validacao dos campos "Servico"

@author Marcos Wagner Junior
@since 20/11/2008
@sample MNTA656
/*/
//-------------------------------------------------------------------
Function MNTA656SEC(cSERVICO)

Local lRet := .T.
Local aOldArea := GetArea()

dbSelectArea('ST4')
dbSetOrder(1)
If !dbSeek(xFilial('ST4')+cSERVICO)
	Help(" ",1,"SERVNAOEXI")
	RestArea(aOldArea)
	lRet := .F.
Else
    If NGFUNCRPO("NGSERVBLOQ",.F.) .And. !NGSERVBLOQ(cSERVICO)
      lRet := .F.
   Else
	   dbSelectArea('STE')
      dbSetOrder(01)
   	If dbSeek(xFilial('STE')+ST4->T4_TIPOMAN)
	   	If STE->TE_CARACTE != 'C'
		   	MsgStop(STR0079,STR0037) //"Serviço deverá ser do tipo Corretivo!"###"ATENÇÃO"
			   lRet := .F.
		   EndIf
	   EndIf
   EndIf
EndIf

RestArea(aOldArea)

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA656SER³ Autor ³ Marcos Wagner Junior  ³ Data ³ 15/10/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gatilho dos campos referentes a "Servico"                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA656                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTA656SER(nPar)

Local lRet := .T.

If nPar == 1
	cDesTroca := IIF(!Empty(cTroca),ST4->T4_NOME,Space(Len(ST4->T4_SERVICO)))
Else
	cDesRepo  := IIF(!Empty(cReposicao),ST4->T4_NOME,Space(Len(ST4->T4_SERVICO)))
EndIf

If nPar == 2 .And. cReposicao == cTroca .And. !Empty(cTroca)
	ApMsgStop(STR0223,STR0037)//Este serviço já foi selecionado para Troca. Selecione um serviço diferente.//"ATENÇÃO"
	lRet := .F.
EndIf

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA656VAL³ Autor ³ Marcos Wagner Junior  ³ Data ³ 15/10/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao do botao OK							                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA656                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTA656VAL()

Local nI
Local nJ
Local cOldFil := cFilAnt

If Empty(dDataAbast)
	MsgStop(STR0036,STR0037) //"Campo 'Data' deverá ser informado!"###"ATENÇÃO"
	Return .F.
ElseIf Empty(cResp) .And. lObrigResp
	MsgStop(STR0087,STR0037) //"Campo 'Responsável' deverá ser informado!"###"ATENÇÃO"
	Return .F.
ElseIf Empty(cFolha)
	MsgStop(STR0038,STR0037) //"Campo 'Folha' deverá ser informado!"###"ATENÇÃO"
	Return .F.
ElseIf Empty(cPosto)
	MsgStop(STR0039,STR0037) //"Campo 'Posto' deverá ser informado!"###"ATENÇÃO"
	Return .F.
ElseIf Empty(cLoja)
	MsgStop(STR0040,STR0037) //"Campo 'Loja' deverá ser informado!"###"ATENÇÃO"
	Return .F.
ElseIf Empty(cTanque) .And. !lTpLub
	MsgStop(STR0041,STR0037) //"Campo 'Tanque' deverá ser informado!"###"ATENÇÃO"
	Return .F.
ElseIf Empty(cBomba) .And. !lTpLub
	MsgStop(STR0042,STR0037) //"Campo 'Bomba' deverá ser informado!"###"ATENÇÃO"
	Return .F.
ElseIf Empty(cTTAComb) .And. !lTpLub
	MsgStop(STR0214,STR0037) //"Código do combustível do abastecimento não foi informado"###"ATENÇÃO"
	Return .F.
EndIf

If nCombDif <> 0
	ApMsgStop(STR0047+AllTrim(Str(nCombDig))+chr(13)+; //"A quantidade de combustivel digitado: "
				 STR0048+AllTrim(Str(nCombTot))+".",STR0037) //"esta diferente do total informado: "###"ATENÇÃO"
	Return .F.
EndIf
If nLubDif <> 0
	ApMsgStop(STR0049+AllTrim(Str(nLubDig))+chr(13)+; //"A quantidade de Produto digitado:"
	          STR0048+AllTrim(Str(nLubInf))+".",STR0037) //"esta diferente do total informado: "###"ATENÇÃO"
	Return .F.
EndIf

If Altera
	fDelSTP()
	If !fValCnt()//Valida contadores
		Return .F.
	EndIf
EndIf

aCols := aClone(oBrw1:aCols)
If Inclui .OR. Altera

	aOSLub := {}
	For nI := 1 to Len(aCols)
		nW := nI

		Aadd(aOSLub,'')

		lNao_SD3 := .F.
		If ExistBlock("MNT656VL") //Verifica se nao deve atualizar estoque e hodometro
			lNao_SD3 := U_MNT656VL(aCols[nI][nPOSFROTA])
		EndIf
		If Inclui .OR. (Altera .And. aScan(aOldCols,{|x| DtoS(x[nPOSDATAB])+x[nPOSHORAB]+x[nPOSFROTA] ==;
		   DtoS(aCols[nI][nPOSDATAB])+aCols[nI][nPOSHORAB]+aCols[nI][nPOSFROTA] }) == 0)
			If !aCols[nI][Len(aCols[nI])]
				If lMultEmp
					aFilEmp := NGFILEMPRO(aCols[nI][nPOSFROTA])
					cEmpTTM := aFilEmp[1] //Empresa que o Bem esta cadastrado
					cFil := aFilEmp[2] //Filial que o bem esta cadastrado
					If !Empty(cEmpTTM)
						NGPrepTBL({{"ST9",01},{"TQN",01},{"TPE",01},{"STZ",01},{"STC",01},{"TQS",01}},cEmpTTM)
					EndIf
				Else
					cFil := MNTA656FIL(aCols[nI][nPOSFROTA],aCols[nI][nPOSDATAB],aCols[nI][nPOSHORAB],aCols[nI][nPOSPLACA])
				EndIf
				If cFil == cOldFil .And. (!lMultEmp .or. (cEmpTTM == cOldEmp .And. !Empty(cEmpTTM)))
					//verifica se foi reportado Produto
					cOSLub := " "
					If !Empty(aCols[nI][nPOSLUBRI])
						cOSLub := MNT656LUB(aCols[nI][nPOSFROTA],If(aCols[nI][nPOSTRREP] == "1",cTroca,cReposicao),aCols[nI][nPOSLUBRI],aCols[nI][nPOSQUALU],;
						aCols[nI][nPOSDATAB],aCols[nI][nPOSHORAB],aCols[nI][nPOSHODOM],nI,,aCols[nI][nPOSCUSTO], cFil)
						If Empty(cOSLub)
							For nJ := 1 to Len(aOSLub)
								If !Empty(aOSLub[nJ])
		   						NGDELETOS(aOSLub[nJ],'000000')
		   					EndIf
   						Next nJ
							Return .F.
						Else
							aOSLub[nI] := cOSLub
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf

		If aCols[nI][nPOSHODOM] == 0 .And. !aCols[nI][Len(aCols[nI])]//Primeiro contador
			ApMsgStop(STR0220 + STR0221 + Trim(aCols[nI][nPOSFROTA]) + STR0222,STR0037) //Contador do bem XXXXX não pode ser igual a zero.
			Return .F.
		EndIf
		dbSelectArea("TPE")
		dbSetOrder(1)
		If dbSeek(xFilial("TPE") + aCols[nI,nPOSFROTA]) .And. aCols[nI][nPOSCONT2] == 0 .And. !aCols[nI][Len(aCols[nI])]//Segundo contador
			//Verificar se o segundo contador está ativo.
			If !lUPDMNTB8 .Or. ( lUPDMNTB8 .And. TPE->TPE_SITUAC == "1")
				ApMsgStop(STR0220 + " 2" + STR0221 + Trim(aCols[nI][nPOSFROTA]) + STR0222,STR0037) //Contador 2 do bem XXXXX não pode ser igual a zero.
				Return .F.
			EndIf
		EndIf

	Next
EndIf

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT656LTB ³ Autor ³ Marcos Wagner Junior  ³ Data ³ 15/10/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Limpa campos Loja, Tanque e Bomba quando informado Posto   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA656                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT656LTB(nPar)

	Local aOldArea := GetArea()
	Local lRet := .T.
	Local cChaveTQF

	If ReadVar() == 'CPOSTO'
		cChaveTQF := cPosto
	ElseIf ReadVar() == 'CLOJA'
		cChaveTQF := cPosto + cLoja
	ElseIf ReadVar() == 'CFOLHA'
		Return .T.
	EndIf

	lRet := ExistCpo('TQF', cChaveTQF, 1)

	If (nPar == 1 .And. cPosto != cOldPosto .And. !Empty(cOldPosto)) .Or.;
		(nPar == 2 .And. cLoja != cOldLoja .And. !Empty(cOldLoja))

		cTanque := Space(TamSX3('TTA_TANQUE')[1])
		cBomba  := Space(TamSX3('TTA_BOMBA')[1])

	EndIf

	cOldPosto := cPosto
	cOldLoja  := cLoja

	If nPar == 2
		lRet := MNTA656FOL(cPosto, cLoja, cFolha)
	EndIf

	RestArea(aOldArea)

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |MNT655POIN³ Autor ³ Marcos Wagner Junior  ³ Data ³ 15/10/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se o Posto/Loja digitado(a) e um Posto Interno    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA656                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT655POIN()

Local aOldArea := GetArea()
Local lRet := .T.

dbSelectArea("TQF")
dbSetOrder(01)
If dbSeek(xFilial("TQF")+cPosto+cLoja) .And. !Empty(cPosto) .And. !Empty(cLoja)
	If TQF->TQF_TIPPOS != '2'
		MsgStop(STR0044,STR0037) //"Posto informado não é um Posto Interno!"###"ATENÇÃO"
		lRet := .F.
	EndIf
EndIf

RestArea(aOldArea)

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |MNT656TABO³ Autor ³ Marcos Wagner Junior  ³ Data ³ 15/10/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica o Tanque ou Bomba digitada								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA656                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT656TABO(nPar, dDataAbs, cHrAbas)

Local aOldArea := GetArea()
Local lNaoEntra := .T.
Local lRet := .T.
Local cCombBKP := IIf(Empty(cTTAComb) .Or. cTanqueAnt <> cTanque,"",cTTAComb)

Default dDataAbs	:= IIf(Empty(dDataAbs), CToD('  \  \   '), dDataAbs)
Default cHrAbas	:= IIf(Empty(cHrAbas), '  :  ', cHrAbas)

	If Empty(cCombust)
		dbSelectArea("TQI")
		dbSetOrder(1)
		If dbSeek(xFilial("TQI") + cPosto + cLoja + cTanque + cCombBKP)
			cCombust := TQI->TQI_CODCOM //Código do combustível.
		EndIf
	EndIf

	dbSelectArea("TQJ")
	dbSetOrder(01)
	If nPar == 1

		If !dbSeek(xFilial("TQJ") + cPosto + cLoja + cTanque)
			MsgStop(STR0045,STR0037) //"Tanque informado não pertence ao Posto!"###"ATENÇÃO"
			lRet := .F.
		EndIf

		cCodCom  := NGSEEK('TQI', cPosto + cLoja + cTanque + cCombBKP, 1, 'TQI->TQI_CODCOM')
		cProComb := NGSEEK('TQI', cPosto + cLoja + cTanque + cCombBKP, 1, 'TQI->TQI_PRODUT')

		If Empty(cTTAComb) .Or. cTanqueAnt <> cTanque
			// Caso o combustível esteja vazio, pega o primeiro combustível do tanque, visto que em geral, só haverá um combustível por tanque.
			cTTAComb := cCodCom
		EndIf

		cTanqueAnt := cTanque
		lChkLote := .F.
		//Validação para que não permita selecionar um produto com controle de Rastro
		If GetNewPar("MV_RASTRO","N") == "S" .And. NGSEEK('SB1',cProComb,1,"B1_RASTRO") <> "N"
			If !EXISTCPO('SB1',cProComb)
				lRet := .F.
			Else
				If SB1->B1_RASTRO <> "N" .And. !Empty(SB1->B1_RASTRO) 
					MsgStop(STR0206) //"Não é possivel infomar um produto que utiliza rastro ou lote/sublote."
					Return .F.
				EndIf
			EndIf
		EndIf

		If AllTrim(GetMV("MV_NGMNTES")) == 'S' .And. !Empty(cProComb) .And. ;
				((AllTrim(GetMV("MV_RASTRO")) == 'S' .And. NGSEEK('SB1', cProComb, 1, "B1_RASTRO") <> "N") .Or.;
					(AllTrim(GetMV("MV_LOCALIZ")) == 'S' .And. NGSEEK('SB1',cProComb,1,"B1_LOCALIZ") == "S"))

			lChkLote := .T.
		EndIf
	Else
		If !dbSeek(xFilial("TQJ") + cPosto + cLoja + cTanque + cBomba) .And. ((!Empty(cTanque) .And. !Empty(cBomba)) .Or. (Empty(cTanque)))
			MsgStop(STR0046,STR0037) //"Bomba informada não pertence ao Tanque!"###"ATENÇÃO"
			lRet := .F.
		Else
			If TQJ->TQJ_MOTIVO == '3'
				lNaoEntra := .F.
				nCombAnt := TQJ->TQJ_CONINI
			EndIf
		EndIf
	EndIf

	If lNaoEntra
		MNT656CABO(nPar, dDataAbs, cHrAbas)
	EndIf

	nTotalTQN := nCombAnt

	RestArea(aOldArea)

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} MNTA656MAR
Alimenta o campo Marcador

@param nPar: 1 = Linha do aCols, 2 = todo o aCols
@author Marcos Wagner Junior
@since 15/10/08
@return .T.
/*/
//-------------------------------------------------------------------
Function MNTA656MAR(nPar)

Local nX
Local nTotalTQN := nCombAnt
Local nSomaComb := 0

If !aCols[n][Len(aCols[n])] .OR. ReadVar() == 'NCOMBATU' .OR. ReadVar() == 'NLUBINF'
	If nPar == 1
		For nX := 1 to Len(aCols)
			If !aCols[nX][Len(aCols[nX])]
				If nX == n
					nTotalTQN := nTotalTQN + If(ReadVar()=='M->TQQ_QUANT',M->TQQ_QUANT,aCols[n][nPOSQUANT])
				Else
			  		nTotalTQN := nTotalTQN + aCols[nX][nPOSQUANT]
			  		nSomaComb += aCols[nX][nPOSQUANT]
			 	EndIf
				aCols[nX][nPOSMARCA] := nTotalTQN
			EndIf
		Next

		If aCols[n][nPOSQUANT] <> 0 .And. !Altera
			nCombDig -= aCols[n][nPOSQUANT]
			nCombDif += aCols[n][nPOSQUANT]
			nCombDig += M->TQQ_QUANT
			nCombDif := nCombTot - nCombDig
		ElseIf Altera
			nCombDig := nSomaComb + M->TQQ_QUANT + fLoadTTHC()
			nCombDif := nCombTot - nCombDig
		Else
			nCombDig := M->TQQ_QUANT + nSomaComb + nDigTTH
			nCombDif := nCombTot - nCombDig
		EndIf
		oCombDig:Refresh()
		oCombDif:Refresh()

	ElseIf nPar == 2
		If aCols[n][nPOSQUALU] <> 0
			nLubDig -= aCols[n][nPOSQUALU]
			nLubDif += aCols[n][nPOSQUALU]
			nLubDig += M->TPE_AJUSCO
			nLubDif := nLubInf - nLubDig
		Else
			nLubDig += M->TPE_AJUSCO
			nLubDif := nLubInf - nLubDig
		EndIf
		oLubDig:Refresh()
		oLubDif:Refresh()
	EndIf
EndIf

Return .T.
//-------------------------------------------------------------------
/*/{Protheus.doc} MNT656OK
TudoOK

@author Marcos Wagner Junior
@since 15/10/08
@return .T.
/*/
//-------------------------------------------------------------------
Static Function MNT656OK()

Local nI
Local nInd
Local nX
Local lNaoValid   := .F. //Variavel para nao validar os campos HODOMETRO e COD MOTORISTA
Local lDtAbsIgual := .F. //Indica se todos os abastecimentos deverao ter a mesma data
Local lInformLub  := .F.
Local lInformAba  := .F.
Local lTemAfer    := .F.//Indica se tem afericao
Local cAbast656   := AllTrim(STR0005) //"Abastecimento"
Local cLubri656   := AllTrim(STR0018) //"Produto"
Local cCombustiv  := NGSEEK("TQI",cPosto+cLoja+cTanque+cTTAComb,1,"TQI->TQI_CODCOM")
Local nLinha      := n
Local cOldEmp     := cEmpAnt
Local aValAbast   := {}
Local lRet        := .T.
Local lUPDMNTC5	  := NGCADICBASE("TT8_TIPO", "A", "TT8",.F.)
Local aArea

Private lAfericao := If(SuperGetMv("MV_NGMNTAF",.F.,"2") == "1",.T.,.F.)//Verifica parametro que indica se deve validar com afericao

If Inclui .And. !NG656ALM(n)
	Return .F.
EndIf

If ExistBlock("MNT656VL")
	lNaoValid := U_MNT656VL(aCols[n][nPOSFROTA])
EndIf
If ExistBlock("MNT656DTIG")
	lDtAbsIgual := .T.
EndIf

MNT656CABO(3)
If !MNT656CTOT() //Verifica se nao vai passar o limite do contador da bomba
	Return .F.
EndIf

If nCombDif <> 0
	ApMsgStop(STR0047+AllTrim(Str(nCombDig))+chr(13)+; //"A quantidade de combustivel digitado: "
				 STR0048+AllTrim(Str(nCombTot))+".",STR0037) //"esta diferente do total informado: "###"ATENÇÃO"
   Return .F.
EndIf
If nLubDif <> 0
	ApMsgStop(STR0049+AllTrim(Str(nLubDig))+chr(13)+; //"A quantidade de Produto digitado:"
	          STR0048+AllTrim(Str(nLubInf))+".",STR0037) //"esta diferente do total informado: "###"ATENÇÃO"
   Return .F.
EndIf

dTmpDtIni := StoD("")
lDatasOK := .T.
For nX := 1 to Len(aCols)

	If !aCols[nX][Len(aHeader)+1]

		If lMultEmp
			aFilEmp := NGFILEMPRO(aCols[nX][nPOSFROTA])
			cEmpTTM := aFilEmp[1] //Empresa que o Bem esta cadastrado
			cFilTTM := aFilEmp[2] //Filial que o bem esta cadastrado
			If !Empty(cEmpTTM)
				NGPrepTBL({{"ST9",01},{"TT8",01},{"TPE",01}},cEmpTTM)
			EndIf
		EndIf

//		If Empty(aCols[nX][nPOSPLACA])
			dbSelectArea("ST9")
			dbSetOrder(1)
			dbSeek(cFiliST9 + aCols[nX][nPOSFROTA])
/*		Else
			dbSelectArea("ST9")
			dbSetOrder(14)
			dbSeek(aCols[nX][nPOSPLACA])
		EndIf*/

		For nI := 1 to Len(aHeader)
			If Len(nLanca) == Len(cLubri656) //Se Lancamento for igual a "Produto"
				If Empty(aCols[nX][nPOSLUBRI])
					HELP(" ",1,"OBRIGAT",,aHeader[nPOSLUBRI][1],05)
					Return .F.
				ElseIf Empty(aCols[nX][nPOSQUALU])
					HELP(" ",1,"OBRIGAT",,aHeader[nPOSQUALU][1],05)
					Return .F.
				ElseIf Empty(aCols[nX][nPOSTRREP])
					HELP(" ",1,"OBRIGAT",,aHeader[nPOSTRREP][1],05)
					Return .F.
				ElseIf Empty(aCols[nX][nPOSCUSTO]) .And. cUsaInt3 == 'N'
					HELP(" ",1,"OBRIGAT",,aHeader[nPOSCUSTO][1],05)
					Return .F.
				EndIf
				If lRastr
					If !MNTA656TU(n)
						Return .F.
					EndIf
				EndIf
			ElseIf Len(nLanca) == Len(cAbast656) //Se Lancamento for igual a "Abastecimento"
				If Empty(aCols[nX][nPOSHODOM]) .And. ST9->T9_TEMCONT = "S"
					HELP(" ",1,"OBRIGAT",,aHeader[nPOSHODOM][1],05)
					Return .F.
				ElseIf Empty(aCols[nX][nPOSQUANT])
					HELP(" ",1,"OBRIGAT",,aHeader[nPOSQUANT][1],05)
					Return .F.
				ElseIf Empty(aCols[nX][nPOSMOTOR]) .And. ST9->T9_TEMCONT = "S"
					If Empty(cMotGer) .Or. Empty(cMotorista)
						HELP(" ",1,"OBRIGAT",,aHeader[nPOSMOTOR][1],05)
						Return .F.
					EndIf
				EndIf
			ElseIf !((!Empty(aCols[nX][nPOSLUBRI]) .And. !Empty(aCols[nX][nPOSQUALU]) .And. !Empty(aCols[nX][nPOSTRREP])) .OR.;
				      (!Empty(aCols[nX][nPOSQUANT])))
						ApMsgStop(STR0105,STR0037) //"Deverá ser lançado um Produto ou um abastecimento!"###"ATENÇÃO"
						Return .F.
			Else
				If lRastr
					If !MNTA656TU(n)
						Return .F.
					EndIf
				EndIf
			EndIf

			If nI = nPOSLUBRI
				If Empty(aCols[nX][nPOSQUALU]) .And. !Empty(aCols[nX][nPOSLUBRI])
					HELP(" ",1,"OBRIGAT",,aHeader[nPOSQUALU][1],05)
					Return .F.
				ElseIf Empty(aCols[nX][nPOSTRREP]) .And. !Empty(aCols[nX][nPOSLUBRI])
					HELP(" ",1,"OBRIGAT",,aHeader[nPOSTRREP][1],05)
					Return .F.
				ElseIf Empty(aCols[nX][nPOSALMOX]) .And. !Empty(aCols[nX][nPOSLUBRI])
					HELP(" ",1,"OBRIGAT",,aHeader[nPOSALMOX][1],05)
					Return .F.
				ElseIf Empty(aCols[nX][nPOSCUSTO]) .And. !Empty(aCols[nX][nPOSLUBRI]) .And. cUsaInt3 == 'N'
					HELP(" ",1,"OBRIGAT",,aHeader[nPOSCUSTO][1],05)
					Return .F.
				EndIf
			ElseIf nI = nPOSQUALU
				If Empty(aCols[nX][nPOSLUBRI]) .And. !Empty(aCols[nX][nPOSQUALU])
					HELP(" ",1,"OBRIGAT",,aHeader[nPOSLUBRI][1],05)
					Return .F.
				ElseIf Empty(aCols[nX][nPOSTRREP]) .And. !Empty(aCols[nX][nPOSQUALU])
					HELP(" ",1,"OBRIGAT",,aHeader[nPOSTRREP][1],05)
					Return .F.
				ElseIf Empty(aCols[nX][nPOSCUSTO]) .And. !Empty(aCols[nX][nPOSQUALU]) .And. cUsaInt3 == 'N'
					HELP(" ",1,"OBRIGAT",,aHeader[nPOSCUSTO][1],05)
					Return .F.
				EndIf
			ElseIf nI = nPOSTRREP
				If Empty(aCols[nX][nPOSLUBRI]) .And. !Empty(aCols[nX][nPOSTRREP])
					HELP(" ",1,"OBRIGAT",,aHeader[nPOSLUBRI][1],05)
					Return .F.
				ElseIf Empty(aCols[nX][nPOSQUALU]) .And. !Empty(aCols[nX][nPOSTRREP])
					HELP(" ",1,"OBRIGAT",,aHeader[nPOSQUALU][1],05)
					Return .F.
				ElseIf Empty(aCols[nX][nPOSCUSTO]) .And. !Empty(aCols[nX][nPOSTRREP]) .And. cUsaInt3 == 'N'
					HELP(" ",1,"OBRIGAT",,aHeader[nPOSCUSTO][1],05)
					Return .F.
				EndIf
			ElseIf nI = nPOSCUSTO
				If Empty(aCols[nX][nPOSLUBRI]) .And. !Empty(aCols[nX][nPOSCUSTO])
					HELP(" ",1,"OBRIGAT",,aHeader[nPOSLUBRI][1],05)
					Return .F.
				ElseIf Empty(aCols[nX][nPOSQUALU]) .And. !Empty(aCols[nX][nPOSCUSTO])
					HELP(" ",1,"OBRIGAT",,aHeader[nPOSQUALU][1],05)
					Return .F.
				ElseIf Empty(aCols[nX][nPOSTRREP]) .And. !Empty(aCols[nX][nPOSCUSTO])
					HELP(" ",1,"OBRIGAT",,aHeader[nPOSTRREP][1],05)
					Return .F.
				EndIf
		   ElseIf nI = nPOSLOTE .Or. nI = nPOSSUBLO .Or. nI = nPOSDTVAL .Or. nI = nPOSLOCAL .Or. nI = nPOSNUMSE
		   	Loop
		   Else
				If (nI = nPOSHODOM .Or. nI = nPOSMOTOR) .And. lNaoValid
					Loop
				EndIf
				If Empty(aCols[nX][nI]) .And. nI != nPOSQUANT
					If nI == nPOSMARCA
						//oBrw1:aCols[nX][nPOSMARCA] := IIF(Empty(oBrw1:aCols[nX][nPOSMARCA]),nCombAnt,oBrw1:aCols[nX][nPOSMARCA])
					ElseIf nI == nPOSMOTOR
						If !Empty(aCols[nX][nPOSQUANT]) .And. nI == nPOSMOTOR .And. !lTpLub .And. ST9->T9_TEMCONT == "S" //Se Quantidade preenchida e motorista em branco e não for somente Produto
							If Empty(cMotGer) .Or. Empty(cMotorista)
								HELP(" ",1,"OBRIGAT",,aHeader[nPOSMOTOR][1],05)
								Return .F.
							EndIf
						EndIf
					ElseIf nI == nPOSHODOM
						If ST9->T9_TEMCONT = "S"
							HELP(" ",1,"OBRIGAT",,aHeader[nI][1],05)
							Return .F.
						EndIf
					ElseIf nI == nPOSCONT2
						aArea := GetArea()
						dbSelectArea("TPE")
						dbSetOrder(1)
						If dbSeek(xFilial("TPE") + aCols[nX][nPOSFROTA])
							If !Empty(TPE->TPE_CODBEM)
								If lUPDMNTB8
									If TPE->TPE_SITUAC == "1"
										HELP(" ",1,"OBRIGAT",,aHeader[nI][1],05)
										Return .F.
									EndIf
								Else
									HELP(" ",1,"OBRIGAT",,aHeader[nI][1],05)
									Return .F.
								EndIf
							EndIf
						EndIf
					RestArea(aArea)
					EndIf
				EndIf
			EndIf
			/*
			MNT659VAL - Função que valida abastecimento de acordo com parâmetro MV_NGABAVL
				Se tiver algum retorno falso no segundo vetor mostra divergencia/erro.
				ex.:Retorno: 
				{{"Mensagem"}- Mensagem que será apresentada no abastecimento manual
				{{.F.," 47"} - Validação de Esquema Padrão	 - código da inconsistencia pela importação
				{.F.," 48"}  - Validação de Estrutura Padrão - código da inconsistencia pela importação
				{.F.," 49"}  - Validação de Manutenção Padrão- código da inconsistencia pela importação
				{.F.," 50"}}}- Validação de Manutenção		 - código da inconsistencia pela importação
				*/

				If FindFunction("MNT659VAL")
					aValAbast:= MNT659VAL(aCols[nX][nPOSFROTA], cFiliST9 ,aCols[nX][nPOSDATAB],aCols[nX][nPOSHORAB])
					If aScan(aValAbast[2], {|x| x[1] == .F. }) > 0
						MsgInfo(aValAbast[1][1])
					Return .F.
				EndIf
			EndIf

			//Validação da quantidade de Produto (Aditivo) para o tanque do bem.
			If lUPDMNTC5
				//Verifica se é Produto Aditivo (para o tanque do bem) ou Produto Lubrificante
				dbSelectArea("TT8")
				dbSetOrder(1)
				If DbSeek(xFilial("TT8")+aCols[nX][3]+"2"+aCols[nX][8])
					If TT8->TT8_CAPMAX < aCols[nX][9]
						ApMsgStop(STR0184,STR0037)		//"A quantidade de Produto (Aditivo) supera a capacidade máxima permitida."###"ATENÇÃO"
						Return .F.
					EndIf
				EndIf
			EndIf

		Next

		//Verifica se Data/Hora do abastecimento é valida, de acordo com o parametro MV_MNTQDAB, que indica a data/hora limite para digitação de abastecimento.
		lUpdaCols := .F.
		If !aCols[nX,Len(aCols[nX])] .And. Type("aCols656") == "A"
			If Len(aCols) >= nX .And. Len(aCols656) >= nX
				lUpdaCols := .F.
				For nInd := 1 To Len(aCols[nX])
					If aCols[nX,nInd] <> aCols656[nX,nInd]
						lUpdaCols := .T.
						Exit
					EndIf
				Next nInd
			Else
				lUpdaCols := .T.
			EndIf
		EndIf

		If lUpdaCols
			If !Empty(cHQDAB)
				If DtoS(aCols[nX][nPOSDATAB])+aCols[nX][nPOSHORAB] <  DtoS(dDtQDAB)+cHQDAB
					ApMsgStop(STR0090+; //"Nenhuma movimentação de abastecimento poderá ser processada antes da data/hora: "
								DtoC(dDtQDAB) + " " + cHQDAB + ".",STR0037) //"ATENÇÃO"
					Return .F.
				EndIf
			Else
				If aCols[nX][nPOSDATAB] <  dDtQDAB
					ApMsgStop(STR0091+; //"Nenhuma movimentação de abastecimento poderá ser processada antes da data: "
								DtoC(dDtQDAB)+".",STR0037) //"ATENÇÃO"
					Return .F.
				EndIf
			EndIf
		EndIf

		If lAfericao  .And. Inclui .And. nLanca <> STR0018 //Verificar se o Tipo Lançamento é diferente de Produto
			lTemAfer := .F.
			//Verifica a aferição da bomba
			dbSelectArea("TQL")
			dbSetOrder(1)
			If dbSeek(xFilial("TQL")+cPosto+cLoja+cTanque+cBomba+DTOS(aCols[nX][nPOSDATAB]))
				While !Eof() .And. ;
					TQL->TQL_FILIAL+TQL->TQL_POSTO+TQL->TQL_LOJA+TQL->TQL_TANQUE+TQL->TQL_BOMBA+DTOS(TQL->TQL_DTCOLE) == xFilial("TQL")+cPosto+cLoja+cTanque+cBomba+DTOS(aCols[nX][nPOSDATAB])
					If aCols[nX][nPOSHORAB] > TQL->TQL_HRINIC .And. Empty(TQL->TQL_HRFIM)
						lTemAfer := .T.
					Elseif aCols[nX][nPOSHORAB] > TQL->TQL_HRINIC .And. !Empty(TQL->TQL_HRFIM) .And. aCols[nX][nPOSHORAB] < TQL->TQL_HRFIM
						lTemAfer := .T.
					EndIf
					TQL->(dbSkip())
				End
			EndIf

			If !lTemAfer
				ShowHelpDlg("ATENÇÃO",{STR0154},2,{STR0155},2)
				/*"ATENCAO"###"Tanque/Bomba não possui aferição para data do abastecimento.
				 "###"Inclua uma aferição para a mesma data e com hora infeior ao abastecimento
				 ou selecione um Tanque/Bomba aferido."*/
				Return .F.
			EndIf
		EndIf

		If !aCols[nX][Len(aCols[nX])]
			If (nLanca == STR0006 .OR. nLanca == STR0018) //"Abastecimento+Produto"###"Produto"
				If lMultEmp
					aFilEmp := NGFILEMPRO(aCols[nX][nPOSFROTA])
					cEmpTTM := aFilEmp[1] //Empresa que o Bem esta cadastrado
					cFilTTM := aFilEmp[2] //Filial que o bem esta cadastrado
					If !Empty(cEmpTTM)
						NGPrepTBL({{"ST9",01}},cEmpTTM)
					EndIf
				EndIf
				If lMultEmp .And. !Empty(cEmpTTM) .And. cEmpTTM != cEmpAnt
					MsgStop(STR0130+Chr(13)+Chr(10)+; //"Para Folha com opção de lançamento de Produtos somente poderão ser digitados veículos da filial em uso."
							STR0131+aCols[nX][nPOSFROTA]+Chr(13)+Chr(10)+; //"Veículo: "
							STR0158+cEmpTTM+Chr(13)+Chr(10)+; //"Empresa do Veículo: "
							STR0132+cFilTTM+Chr(13)+Chr(10)+;//"Filial do Veículo: "
							STR0133+cFilAnt+Chr(13)+Chr(10)+;//"Filial Em Uso: "
							STR0159+cEmpAnt) // //"Empresa em Uso: "
					If lMultEmp .And. !Empty(cEmpTTM)
						NGPrepTBL({{"ST9",01}}, cOldEmp)
					EndIf
					Return .F.
				Else
					If !Empty(aCols[nX][nPOSPLACA])
						dbSelectArea("ST9")
						dbSetOrder(14)
						If dbSeek(aCols[nX][nPOSPLACA] + "A")
							If ST9->T9_FILIAL <> cFilAnt   .And. !Empty(ST9->T9_FILIAL)
								MsgStop(STR0130+Chr(13)+Chr(10)+; //"Para Folha com opção de lançamento de Produtos somente poderão ser digitados veículos da filial em uso."
								STR0132+ST9->T9_FILIAL+Chr(13)+Chr(10)+; //"Filial do Veículo: "
								STR0133+cFilAnt) //"Filial Em Uso: "
								lRet := .F.
							EndIf
						EndIf
					Else
						dbSelectArea("ST9")
						dbSetOrder(16)
						If dbSeek(aCols[nX][nPOSFROTA])
							While !Eof() .And. ST9->T9_CODBEM == aCols[nX][nPOSFROTA]
								If ST9->T9_FILIAL <> cFilAnt .And. !Empty(ST9->T9_FILIAL)
									If lMultEmp .And. !Empty(cEmpTTM)
										NGPrepTBL({{"ST9",01}}, cOldEmp)
									EndIf
									lRet := .F.
								Else
									lRet := .T.
									Exit
								EndIf
								
								dbSelectArea("ST9")
								dbSkip()
							End
							If !lRet
								MsgStop(STR0130+Chr(13)+Chr(10)+; //"Para Folha com opção de lançamento de Produtos somente poderão ser digitados veículos da filial em uso."
									STR0131+aCols[nX][nPOSFROTA]+Chr(13)+Chr(10)+; //"Veículo: "
									STR0132+ST9->T9_FILIAL+Chr(13)+Chr(10)+; //"Filial do Veículo: "
									STR0133+cFilAnt) //"Filial Em Uso: "

							EndIf

						EndIf
					EndIf
				EndIf
				If lMultEmp .And. !Empty(cEmpTTM)
					NGPrepTBL({{"ST9",01}}, cOldEmp)
				EndIf
			EndIf

			If Empty(dTmpDtIni)
				dTmpDtIni := aCols[nX][nPOSDATAB]
			Else
				If dTmpDtIni <> aCols[nX][nPOSDATAB]
					lDatasOK := .F.
				EndIf
			EndIf
			If !Empty(aCols[nX][nPOSQUANT])
				lInformAba := .T.
			EndIf
			If !Empty(aCols[nX][nPOSLUBRI]) .And. !Empty(aCols[nX][nPOSQUALU]) .And. !Empty(aCols[nX][nPOSTRREP])
				lInformLub := .T.
			EndIf
			If lInformLub .And. lRastr
				If !MNTA656TU()
					Return .F.
				EndIf
			EndIf
		EndIf
		If lAfericao .And. Inclui .And. nLanca <> STR0018 //Verificar se o Tipo Lançamento é diferente de Produto
			lTemAfer := .F.
			//Verifica a aferição da bomba
			dbSelectArea("TQL")
			dbSetOrder(1)
			If dbSeek(xFilial("TQL")+cPosto+cLoja+cTanque+cBomba+DTOS(aCols[nX][nPOSDATAB]))
				While !Eof() .And. ;
					TQL->TQL_FILIAL+TQL->TQL_POSTO+TQL->TQL_LOJA+TQL->TQL_TANQUE+TQL->TQL_BOMBA+DTOS(TQL->TQL_DTCOLE) == xFilial("TQL")+cPosto+cLoja+cTanque+cBomba+DTOS(aCols[nX][nPOSDATAB])
					If aCols[nX][nPOSHORAB] > TQL->TQL_HRINIC .And. Empty(TQL->TQL_HRFIM)
						lTemAfer := .T.
					Elseif aCols[nX][nPOSHORAB] > TQL->TQL_HRINIC .And. !Empty(TQL->TQL_HRFIM) .And. aCols[nX][nPOSHORAB] < TQL->TQL_HRFIM
						lTemAfer := .T.
					EndIf
					TQL->(dbSkip())
				End
			EndIf

			If !lTemAfer
				ShowHelpDlg("ATENÇÃO",{STR0154},2,{STR0155},2)
				/*"ATENCAO"###"Tanque/Bomba não possui aferição para data do abastecimento.
				 "###"Inclua uma aferição para a mesma data e com hora infeior ao abastecimento
				 ou selecione um Tanque/Bomba aferido."*/
				Return .F.
			EndIf
		EndIf
	EndIf
Next nI

If lDtAbsIgual //Somente se existir ponto de entrada
	If !lDatasOK
		ApMsgStop(STR0097,STR0037) //"Todos os registros de abastecimentos devem ter a mesma data."###"ATENÇÃO"
		Return .F.
	EndIf
EndIf
If Len(nLanca) != Len(cAbast656) //Se Lancamento diferente de "Abastecimento"
	If !lInformLub
		ApMsgStop(STR0098,STR0037) //"Deverá existir pelo menos 1 lançamento de produto!"###"ATENÇÃO"
		Return .F.
	EndIf
EndIf
If Len(nLanca) != Len(cLubri656) //Se Lancamento diferente de "Produto"
	If	!lInformAba
		ApMsgStop(STR0099,STR0037) //"Deverá existir pelo menos 1 lançamento de abastecimento!"###"ATENÇÃO"
		Return .F.
	EndIf
EndIf

For nI := 1 to Len(aCols)
	//validacoes de contador
	lVirada := .F.
	cUM := " "
	cNumSeqD := " "
	cFil := MNTA656FIL(aCols[nI][nPOSFROTA],aCols[nI][nPOSDATAB],aCols[nI][nPOSHORAB],aCols[nI][nPOSPLACA])

    lTesta := .F.

    If !aCols[nI][Len(aCols[nI])]
       If Inclui
          lTesta := .T.
       ElseIf Altera
          If aScan(aOldCols,{|x| DtoS(x[nPOSDATAB])+x[nPOSHORAB]+x[nPOSFROTA] == DtoS(aCols[nI][nPOSDATAB])+aCols[nI][nPOSHORAB]+aCols[nI][nPOSFROTA] }) == 0
             lTesta := .T.
          Else
             nPosX := aScan(aOldCols,{|x| DtoS(x[nPOSDATAB])+x[nPOSHORAB]+x[nPOSFROTA] == DtoS(aCols[nI][nPOSDATAB])+aCols[nI][nPOSHORAB]+aCols[nI][nPOSFROTA] })
             If !Empty(nPosX)
                If aCols[nI][nPOSHODOM] <> aOldCols[nPosX,nPOSHODOM] .Or. (lSegCont .And. aCols[nI][nPOSCONT2] <> aOldCols[nPosX,nPOSCONT2])
                  lTesta := .T.
                EndIf
             EndIf
          EndIf
       EndIf
    EndIf

    If lTesta//comentado para permitir edição da data
/*		If !MNT655HOD()
			Return .F.
		EndIf*/
		If !lVIRADA// .And. !Altera  //se houve virada de contador com mesma dt e hr de abast. nao faz reporte de contador
			If !NGCHKHISTO(aCols[nI][nPOSFROTA],aCols[nI][nPOSDATAB],aCols[nI][nPOSHODOM],aCols[nI][nPOSHORAB],1,,.T.,cFil,cCodCom)
				Return .F.
			EndIf
			If !NGVALIVARD(aCols[nI][nPOSFROTA],aCols[nI][nPOSHODOM],aCols[nI][nPOSDATAB],aCols[nI][nPOSHORAB],1,.T.,,cFil)
				Return .F.
			EndIf
		EndIf
		If TipoAcom2// .And. !Altera
			lVirada := .F.
			If lSegCont .And. aCols[nI][nPOSCONT2] > 0
		 	   	If !MNT655HOD(2)
			 	   	Return .F.
			 	EndIf
			 	If !lVIRADA  //se houve virada de contador com mesma dt e hr de abast. nao faz reporte de contador
			 	   	If !NGCHKHISTO(aCols[nI][nPOSFROTA],aCols[nI][nPOSDATAB],aCols[nI][nPOSCONT2],aCols[nI][nPOSHORAB],2,,.T.,cFil,cCodCom)
			 	   		Return .F.
				 	EndIf
				 	If !NGVALIVARD(aCols[nI][nPOSFROTA],aCols[nI][nPOSCONT2],aCols[nI][nPOSDATAB],aCols[nI][nPOSHORAB],2,.T.,,cFil)
				 		Return .F.
				 	EndIf
				EndIf
			EndIf
		EndIf
	EndIf
Next

cMensag := ''
//Comment
/*If !lNaoValid
	For nI := 1 to Len(aCols)
		If nI == 1
			cPlacaCols := aCols[nI][nPOSFROTA]
			dDataCols  := aCols[nI][nPOSDATAB]
			cHoraCols  := aCols[nI][nPOSHORAB]
			cDataHora  := DTOS(aCols[nI][nPOSDATAB])+aCols[nI][nPOSHORAB]
		EndIf

		cCodCom := NGSEEK('TQI',cPosto+cLoja+cTanque+cTTAComb,1,'TQI->TQI_CODCOM')
		If !MNTA656AUT(aCols[nI][nPOSFROTA],aCols[nI][nPOSDATAB],aCols[nI][nPOSHORAB],aCols[nI][nPOSHODOM],.T.,cCodCom)
			Return .F.
		EndIf

		If !aCols[nI][Len(aHeader)+1]
			If aCols[nI][nPOSTRREP] == '1' .And. Empty(cTroca)
				MsgStop(STR0081,STR0037)//"Serviço 1-Troca deverá ser preenchido!"###"ATENÇÃO"
				Return .F.
			ElseIf aCols[nI][nPOSTRREP] == '2' .And. Empty(cReposicao)
				MsgStop(STR0082,STR0037)//"Serviço 2-Reposição deverá ser preenchido!"###"ATENÇÃO"
				Return .F.
			EndIf
			If ST9->T9_TEMCONT = "S"
				If cPlacaCols == aCols[nI][nPOSFROTA] .And. nI != n .And. !aCols[nI][Len(aCols[nI])] .And. !aCols[n][Len(aCols[n])]
					If DTOS(aCols[nI][nPOSDATAB])+aCols[nI][nPOSHORAB] >= DTOS(dDataCols)+cHoraCols .And.;
						aCols[nI][nPOSHODOM] < aCols[n][nPOSHODOM]
						If cDataHora <= DTOS(aCols[nI][nPOSDATAB])+aCols[nI][nPOSHORAB]
							If !MNT656QV(cPlacaCols,DTOS(aCols[nI][nPOSDATAB]),aCols[nI][nPOSHORAB]) .And.; //checa se nao houve quebra ou virada
								IIf(ExistBlock("MNTA6554"),ExecBlock("MNTA6554",.F.,.F.,{AllTrim(Str(aCols[n][nPOSHODOM])),;
								    AllTrim(Str(aCols[nI][nPOSHODOM])),AllTrim(Str(aCols[nI][nPOSHODOM]))}),.T.)
								cMensag:= STR0058+Chr(10)+Chr(10)+; //"Contador informado é inválido!"
										  STR0059+Chr(13)+; //"Abastecimento Anterior: "
										  STR0002+".................: "+DTOC(dDataCols)+Chr(13)+; //"Data"
										  STR0003+".................: "+cHoraCols+Chr(13)+; //"Hora"
										  STR0026+"..........: "+AllTrim(Str(aCols[n][nPOSHODOM]))+Chr(10)+Chr(10)+; //"Contador"
										  STR0060+Chr(13)+; //"Abastecimento Posterior: "
										  STR0002+".................: "+DTOC(aCols[nI][nPOSDATAB])+Chr(13)+; //"Data"
										  STR0003+".................: "+aCols[nI][nPOSHORAB]+Chr(13)+; //"Hora"
										  STR0026+"..........: "+AllTrim(Str(aCols[nI][nPOSHODOM]))+Chr(13) //"Contador"
								cDataHora := DTOS(aCols[nI][nPOSDATAB])+aCols[nI][nPOSHORAB]
							EndIf
						EndIf
					ElseIf DTOS(aCols[nI][nPOSDATAB])+aCols[nI][nPOSHORAB] <= DTOS(dDataCols)+cHoraCols .And.;
						aCols[nI][nPOSHODOM] > aCols[n][nPOSHODOM]
						If cDataHora <= DTOS(aCols[nI][nPOSDATAB])+aCols[nI][nPOSHORAB]
							If !MNT656QV(cPlacaCols,DTOS(dDataCols),cHoraCols) .And.; //checa se nao houve quebra ou virada
								IIf(ExistBlock("MNTA6554"),ExecBlock("MNTA6554",.F.,.F.,{AllTrim(Str(aCols[n][nPOSHODOM])),;
								    AllTrim(Str(aCols[nI][nPOSHODOM])),AllTrim(Str(aCols[nI][nPOSHODOM]))}),.T.)
								cMensag:= STR0058+Chr(10)+Chr(10)+; //"Contador informado é inválido!"
										  STR0059+Chr(13)+; //"Abastecimento Anterior: "
										  STR0002+".................: "+DTOC(aCols[nI][nPOSDATAB])+Chr(13)+; //"Data"
										  STR0003+".................: "+aCols[nI][nPOSHORAB]+Chr(13)+; //"Hora"
										  STR0026+"..........: "+AllTrim(Str(aCols[nI][nPOSHODOM]))+Chr(10)+Chr(10)+; //"Contador"
										  STR0060+Chr(13)+; //"Abastecimento Posterior: "
										  STR0002+".................: "+DTOC(dDataCols)+Chr(13)+; //"Data"
										  STR0003+".................: "+cHoraCols+Chr(13)+; //"Hora"
										  STR0026+"..........: "+AllTrim(Str(aCols[n][nPOSHODOM]))+Chr(13) //"Contador"
						   	cDataHora := DTOS(aCols[nI][nPOSDATAB])+aCols[nI][nPOSHORAB]
						   EndIf
				  		EndIf
					EndIf
				EndIf
			EndIf

		EndIf
	Next
	If !Empty(cMensag)
		MsgInfo(cMensag,STR0078) //"NAO CONFORMIDADE"
		Return .F.
	EndIf
EndIf*/

If lChkLote
	cNComb	:= NGSEEK('TQM',cCodCom,1,'TQM->TQM_NOMCOM')
	cPComb 	:= NGSEEK('TQI',cPosto+cLoja+cTanque+cTTAComb,1,'TQI->TQI_PRODUT')
	nPosR 	:= aScan(aRastro,{|x| x[8] == n })

	//se altera a qtd de combustivel faz os acertos nos arrays
	If nPosR > 0 .And. Len(aRastro[nPosR]) == 9
		If aRastro[nPosR][9] <> aCols[n][nPOSQUANT]
			nPOSX := Ascan(aQtdRas,{|x| x[1]+x[2]+x[3] == aRastro[nPosR][1]+aRastro[nPosR][3]+aRastro[nPosR][2]})
     		If nPOSX > 0
     			aQtdRas[nPOSX][4] -= aRastro[nPosR][9]
     			aQtdRas[nPOSX][4] += aCols[nPosR][nPOSQUANT]
     		EndIf
			aRastro[nPosR][9] := aCols[n][nPOSQUANT]
		EndIf
	EndIf

	If nPosR <> n //grava as informacoes de rastreabilidade num array
		If(nPosR == 0)
		aAdd(aRastro,NGINFRASTRO(cNComb,cPComb,aCols[n][nPOSDATAB],n,aCols[n][nPOSQUANT]))
		nPosRastro := Len(aRastro)
		If nPosRastro > 0
			aAdd(aRastro[nPosRastro],n)
			aAdd(aRastro[nPosRastro],aCols[n][nPOSQUANT])
			EndIf
		Else
			nPosRastro := Len(aRastro)
		EndIf

		//delete registro da array
		If !aRastro[nPosRastro][7]
			aDel(aRastro,n)
			aSize(aRastro,Len(aRastro) - 1)
			Return .F.
		EndIf

		//aglutina as qtds dos lotes/localizaçoes iguais
		nPOSX := Ascan(aQtdRas,{|x| x[1]+x[2]+x[3] == aRastro[nPosRastro][1]+aRastro[nPosRastro][3]+aRastro[nPosRastro][2]})
     	If nPOSX = 0
     		Aadd(aQtdRas,{aRastro[nPosRastro][1],aRastro[nPosRastro][3],aRastro[nPosRastro][2],aCols[nPosRastro][nPOSQUANT]})
     	Else
      	aQtdRas[nPOSX][4] += aCols[nPosRastro][nPOSQUANT]
     	EndIf
     	If !NGCHKFRASTO(cPComb,aCols[nPosRastro][nPOSDATAB],aRastro[nPosRastro][2],aRastro[nPosRastro][3],;
     	   aRastro[nPosRastro][1],aRastro[nPosRastro][4],aRastro[nPosRastro][5],If(nPOSX > 0,aQtdRas[nPOSX][4],;
     	   aCols[nPosRastro][nPOSQUANT]))
			Return .F.
		EndIf

	Else
		//checa se total por lotes/localizaçoes existe saldo...
		nPOSX := Ascan(aQtdRas,{|x| x[1]+x[2]+x[3] == aRastro[nPosR][1]+aRastro[nPosR][3]+aRastro[nPosR][2]})
     	If nPOSX = 0
     		nQtdTot := aCols[nPosR][nPOSQUANT]
     	Else
      	nQtdTot := aQtdRas[nPOSX][4]
     	EndIf
		If !NGCHKFRASTO(cPComb,aCols[nPosR][nPOSDATAB],aRastro[nPosR][2],aRastro[nPosR][3],aRastro[nPosR][1],aRastro[nPosR][4],aRastro[nPosR][5],nQtdTot)
			Return .F.
		EndIf
	EndIf
EndIf
//Comment
For nI := 1 To Len(aCols)
	nLinha := nI

	//-----------------------------------------------------------
	//Ponto de Entrada - Validacao Personalizada da Linha
	//-----------------------------------------------------------
	If ExistBlock("MNTA6565")
		If !ExecBlock("MNTA6565",.F.,.F.,{2,cPosto,cLoja,cTanque,cCombustiv,aCols,nLinha})
			Return .F.
		EndIf
	EndIf
Next nI

If lMultEmp .And. !Empty(cEmpTTM)
	NGPrepTBL({{"ST9",01},{"TT8",01},{"TPE",01}},cOldEmp)
EndIf

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} MNT656VUMD
Retorna valor unitario do combustivel, conforme moeda informada.

@param dDtAbas Data do Abastecimento
@param cHrAbas Hora do Abastecimento
@param cCdCom  Codigo do Combustivel
@param cMoeda  Moeda utilizada para conversao

@author Hugo R. Pereira
@since 28/05/2012
@version MP10
@return nValor Valor conforme a moeda repassada
/*/
//---------------------------------------------------------------------
Function MNT656VUMD(dDtAbas, cHrAbas, cCdCom, cMoeda)

Local nCusto     := 0
Private cMdCusto := "1"

	nCusto := MNT656VALU(dDtAbas, cHrAbas, cCdCom, cMoeda)

Return {nCusto, cMdCusto}
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |MNT656VALU³ Autor ³ Marcos Wagner Junior  ³ Data ³ 17/10/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Busca o valor unitario do combustivel							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA656                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT656VALU(dDtAbas,cHrAbas,cCdCom, cMoeda)

Local nRecno := 0, nVALUNI := 0
Local cProdCom := Space(Len(SB2->B2_COD))
Local lMMoeda  := NGCADICBASE("TL_MOEDA","A","STL",.F.)

Default cMoeda := ""

If GetNewPar("MV_NGPRSB2","N") == "S"
	cProdCom := NGSEEK('TQI',cPosto+cLoja+cTanque+cTTAComb,1,'TQI->TQI_PRODUT')
	DbSelectArea("SB2")
	DbSetOrder(1)
	If DbSeek(xFilial("SB2")+cProdCom+Space(Len(SB2->B2_COD)-Len(cProdCom))+cTanque)

		If lMMoeda .And. Type("cMdCusto") == "C"
			cMdCusto := "1"
		EndIf

		Return SB2->B2_CM1
	EndIf
Else
	DbSelectArea("TQH")
	DbSetOrder(1)
	DbSeek(xFilial("TQH")+cPosto+cLoja+cCdCom)
	cUltDtH := DTOS(TQH->TQH_DTNEG)+TQH->TQH_HRNEG
	Do While !Eof() .And. xFilial("TQH") == TQH->TQH_FILIAL .And. TQH->TQH_CODPOS == cPosto .And.;
																						 TQH->TQH_LOJA == cLoja .And.;
																						 TQH->TQH_CODCOM == cCdCom

		IF cUltDtH > DTOS(TQH->TQH_DTNEG)+TQH->TQH_HRNEG .OR. DTOS(TQH->TQH_DTNEG)+TQH->TQH_HRNEG > DTOS(dDtAbas)+cHrAbas
		   DbSelectArea("TQH")
		   DbSkip()
		   Loop
		EndIf

		cUltDtH := DTOS(TQH->TQH_DTNEG)+TQH->TQH_HRNEG
		nRecno := Recno()
		DbSelectArea("TQH")
		DbSkip()
	EndDo
EndIf

DbSelectArea("TQH")
If !Empty(nRecno)
	  DbGoTo(nRecno)
	nVALUNI := If(lMMoeda .And. !Empty(cMoeda),xMoeda(TQH->TQH_PRENEG,Val(TQH->TQH_MOEDA),Val(cMoeda),TQH->TQH_DTNEG,TAMSX3("TQH_PRENEG")[2]),TQH->TQH_PRENEG)
	If lMMoeda .And. Empty(cMoeda) .And. Type("cMdCusto") == "C"
		cMdCusto := TQH->TQH_MOEDA
	EndIf
EndIf

Return nVALUNI

//---------------------------------------------------------------------
/*/{Protheus.doc} MNT656CTOT

Checa o contador da bomba

@author Evaldo Cecinscki Jr.
@since 17/10/08
@version MP12
@sample MNTA656
@Return True
/*/
//---------------------------------------------------------------------
Function MNT656CTOT()

Local cCombTQI := ' '

If nCombAtu > 0

	dbSelectArea("TQJ")
	dbSetOrder(01)
	If dbSeek(xFilial("TQJ")+cPosto+cLoja+cTanque+cBomba)
		If TQJ->TQJ_LIMCON < nCombAtu
			ApMsgInfo(STR0061) //"Quantidade atual não poderá superar o Limite de Contador da Bomba!"
			Return .F.
		EndIf
	
		If AliasInDic("TTV")
			nCombTot := nCombAtu - nCombAnt
			If nCombAtu < nCombAnt
				lGravaTQJ := .T.
				nCombTot  := TQJ->TQJ_LIMCON - nCombAnt + nCombAtu
			EndIf
		Else
			If TQJ->TQJ_MOTIVO == '2' .OR. TQJ->TQJ_MOTIVO == '3'
				If TQJ->TQJ_MOTIVO == '2'
					If nCombAtu < nCombAnt
						lGravaTQJ := .T.
						nCombTot  := TQJ->TQJ_LIMCON - nCombAnt + nCombAtu + 0.01
					EndIf
				ElseIf TQJ->TQJ_MOTIVO == '3'
					lGravaTQJ := .T.
					dbSelectArea("TQJ")
					dbSetOrder(01)
					If dbSeek(xFilial("TQJ")+cPosto+cLoja+cTanque+cBomba)
						If nCombAtu < nCombAnt
							ApMsgInfo(STR0126) //"Quantidade atual deve ser maior que anterior!"
							Return .F.
						EndIf
						nCombTot := nCombAtu - nCombAnt
					EndIf
				EndIf
			Else
				If nCombAtu < nCombAnt
					ApMsgInfo(STR0050) //"Quantidade atual deve ser maior que anterior, ou deverá ser informada uma virada/quebra de contador da bomba!"
					Return .F.
				EndIf
				nCombTot := nCombAtu - nCombAnt
			EndIf
		EndIf
	EndIf
	
	nCombDif := nCombTot - nCombDig
	
	cCombTQI := NGSEEK('TQI',cPosto+cLoja+cTanque+cTTAComb,1,'TQI->TQI_PRODUT')
	If !Empty(cCombTQI)
	   If cUsaInt3 == 'S'
	      If !lESTNEGA .And. cConEst == 'S'
				If !NGSALSB2(cCombTQI,cTanque,nCombDif,,,dDataAbast)
					Return .F.
				EndIf
		  EndIf
	   EndIf
	Endif
Else
	nCombTot  := 0
	nCombDign := 0
	CombDif   := 0
EndIf

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |MNT656CLUB³ Autor ³Marcos Wagner Junior   ³ Data ³ 29/10/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Checa o contador do Produto.        						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA656                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNT656CLUB()

//If !Empty(nLubDif)
nLubDif := nLubInf - nLubDig
//EndIf

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |MNT656LUB ³ Autor ³Evaldo Cecinscki Jr.   ³ Data ³ 20/10/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera O.S. corretiva do Produto    		   				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA656                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT656LUB(cFrota,cServ,cProdLub,nQtdLub,dDtLub,cHrLub,nPosCont,nX,cAlmoxarifado,_nCusto, cFil, cMoeda)

Local lMMoeda  := NGCADICBASE("TL_MOEDA","A","STL",.F.)
Local _cAlmoxa
Local cRetOk := " "

Default cFil := xFilial("ST9")
Default cMoeda := "1"

Private cVerific := If(NGVERIFY("STJ"),"0",0)


If FunName() == "MNTA656"
	_cAlmoxa := aCols[nX][nPOSALMOX]
Else
	_cAlmoxa := cAlmoxarifado
EndIf

aRetornoOS := NGGERAOS('C',dDtLub,cFrota,cServ,cVerific,'N','N','N',cFil)
If aRetornoOS[1][1] == 'N'
	MsgStop(aRetornoOS[1][2],STR0037)//"ATENÇÃO"
Else
If lRastr
	NGRETINS(aRetornoOS[1][3],"000000",'C'," "," "," ",'0','P',cProdLub,nQtdLub,NGSEEK('SB1',cProdLub,1,'SB1->B1_UM'),;
	         "T",STR0051,dDtLub,cHrLub,'F',_cAlmoxa,aCols[nX][nPOSLOTE],; //"Consumo Produto"
	         aCols[nX][nPOSSUBLO],aCols[nX][nPOSDTVAL],aCols[nX][nPOSLOCAL])
Else
	NGRETINS(aRetornoOS[1][3],"000000",'C'," "," "," ",'0','P',cProdLub,nQtdLub,NGSEEK('SB1',cProdLub,1,'SB1->B1_UM'),;
	         "T",STR0051,dDtLub,cHrLub,'F',_cAlmoxa,,,,)  //"Consumo Produto"
EndIf

DBSELECTAREA("STJ")
DBSETORDER(1)
If DBSEEK(xFILIAL("STJ")+aRetornoOS[1][3]+"000000")
	RecLock("STJ",.F.)
   STJ->TJ_SEQRELA := "0"
   STJ->TJ_DTORIGI := dDtLub
   STJ->TJ_HORACO1 := cHrLub
   STJ->TJ_HORACO2 := cHrLub
   STJ->TJ_POSCONT := nPosCont
   STJ->TJ_USUARIO := If(Len(STJ->TJ_USUARIO) > 15,cUsername,Substr(cUsuario,7,15))
   STJ->TJ_DTMPINI := dDtLub
   STJ->TJ_HOMPINI := cHrLub
   STJ->TJ_DTMPFIM := dDtLub
   STJ->TJ_HOMPFIM := cHrLub
   STJ->TJ_DTMRINI := dDtLub
   STJ->TJ_HOMRINI := cHrLub
   STJ->TJ_DTMRFIM := dDtLub
   STJ->TJ_HOMRFIM := cHrLub
   STJ->TJ_CONTINI := nPosCont
   STJ->TJ_USUAINI := STJ->TJ_USUARIO
   STJ->(MsUnlock())
EndIf

//----------------------------------------------------------------------------
// Deve estar posicionado no SD3 (Movimentação Interna), para que usuário
// possa manipular o registro, este é o objetivo do PE.
//----------------------------------------------------------------------------
If cIntMntEst == "S" // Apenas caso esteja integrado com estoque
	DbSelectArea("SD3")
	If ExistBlock("MNT655D3CC")
		ExecBlock("MNT655D3CC" , .F. , .F. , { 'RE0' , cFrota , STJ->TJ_CCUSTO , cFil })
	EndIf
EndIf

DbSelectArea("STL")
DbSetOrder(1)
DbSeek(xFilial("STL")+aRetornoOS[1][3]+"000000")
While STL->(!EOF()) .And. STL->TL_FILIAL == xFilial("STL") .And. STL->TL_ORDEM == aRetornoOS[1][3] .And. STL->TL_PLANO == "000000"
  	If STL->TL_CODIGO == cProdLub
	   Reclock("STL",.F.)
	   STL->TL_USACALE := "N"
	   STL->TL_GARANTI := "N"
		If cIntMntEst == 'S'
			STL->TL_NUMSEQ  := SD3->D3_NUMSEQ
			STL->TL_CUSTO   := SD3->D3_CUSTO1
			If lMMoeda
	 			STL->TL_MOEDA  := "1"
	    	EndIf
		Else
			STL->TL_CUSTO   := IIF(ValType(_nCusto)=='N',_nCusto,STL->TL_CUSTO)
			If lMMoeda
	 			STL->TL_MOEDA  := IIF(ValType(_nCusto) == 'N',cMoeda,STL->TL_MOEDA)
		EndIf
		EndIf
		STL->TL_NOTFIS  := cFolha
		STL->TL_LOCAL   := _cAlmoxa
		If nPOSLOTE > 0
			STL->TL_LOTECTL := aCols[nX][nPOSLOTE]
			STL->TL_NUMLOTE := aCols[nX][nPOSSUBLO]
			STL->TL_DTVALID := aCols[nX][nPOSDTVAL]
			STL->TL_LOCALIZ := aCols[nX][nPOSLOCAL]
			STL->TL_NUMSERI := aCols[nX][nPOSNUMSE]
		EndIf
		If NGCADICBASE("TL_FORNEC","A","STL",.F.)
			STL->TL_FORNEC := cPosto
			STL->TL_LOJA   := cLoja
		EndIf
	   STL->(MsUnlock())
	EndIf

	STL->(DbSkip())
End

NGFINAL(STJ->TJ_ORDEM,STJ->TJ_PLANO,STJ->TJ_DTPRINI,STJ->TJ_HOPRINI,;
           STJ->TJ_DTPRFIM,STJ->TJ_HOPRFIM,0,0,;
           cFrota,STJ->TJ_HORACO1,STJ->TJ_HORACO2)

	cRetOk := aRetornoOS[1][3]
EndIf

Return cRetOk
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |MNT656VLUB³ Autor ³Evaldo Cecinscki Jr.   ³ Data ³ 21/10/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Checa se os servicos de Produto foram informados           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA656                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT656VLUB()

If !Empty(aCols[n][nPOSQUALU])
	NaoVazio()
EndIf

If M->TQG_ORDENA == "1" .And. Empty(cTroca)
	MsgStop(STR0052,STR0037) //"Para Troca de Produto, deve ser informado o seu respectivo serviço."###"ATENÇÃO"
	M->TQG_ORDENA := " "
	Return .F.
ElseIf M->TQG_ORDENA == "2" .And. Empty(cReposicao)
	MsgStop(STR0053,STR0037) //"Para Reposição de Produto, deve ser informado o seu respectivo serviço."###"ATENÇÃO"
	M->TQG_ORDENA := " "
	Return .F.
EndIf

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |MNT656VIS ³ Autor ³Evaldo Cecinscki Jr.   ³ Data ³ 22/10/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega os campos na Visualizacao                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA656                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT656VIS()

Local lMMoeda	  := NGCADICBASE("TL_MOEDA","A","STL",.F.) // Multi-Moeda
Local lTemLub   := .F.
Local lTemAbast := .F.
Local nI,nC, i, nRecSM0
Local aEmpFil := {}

	MNT656TABO(2)

	If nCombAtu >= nCombAnt .OR. nCombAtu == 0 //Senao foi quebra de contador
		nCombAtu  := 	nCombTot + nCombAnt
	EndIf

	nMarc := nCombAnt

	If lMultEmp
		dbSelectArea("SM0")
		nRecSM0 := SM0->(Recno())
		dbGoTop()
		dbSetOrder(01)
		While SM0->(!Eof())
			If Ascan(aEMPFIL,{|x| x == SM0->M0_CODIGO}) == 0
				aAdd(aEMPFIL,SM0->M0_CODIGO)
			EndIf
			SM0->(dbSkip())
		End
		dbGoto(nRecSM0)
	Else
		aAdd(aEmpFil, SM0->M0_CODIGO)
	EndIf

	nCombDig := 0

	For i := 1 To Len(aEmpFil)

		cAliasQry := GetNextAlias()

		cQuery := "SELECT * "

		If lMultEmp
			cQuery += "  FROM " + "TQN" + aEmpFil[i] + "0"
		Else
			cQuery += "  FROM " + RetSqlName("TQN")
		EndIf

		cQuery += " WHERE TQN_POSTO	= " + ValToSql(cPosto)
		cQuery += "   AND TQN_LOJA 	= " + ValToSql(cLoja)
		cQuery += "   AND TQN_NOTFIS 	= " + ValToSql(cFolha)
		cQuery += "   AND D_E_L_E_T_ <> '*' "
		cQuery += " ORDER BY TQN_POSTO, TQN_LOJA, TQN_DTABAS, TQN_HRABAS"

		cQuery := ChangeQuery(cQuery)

		dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

		While (cAliasQry)->(!EoF())

			nQtdLub := 0
			cLub	 := Space(TamSX3('B1_COD')[1])
			cAlmo	 := Space(TamSX3('TL_LOCAL')[1])
			cTR		 := " "

			If !Empty((cAliasQry)->TQN_OSLUBR)

				dbSelectArea("STJ")
				dbSetOrder(1)
				If dbSeek(xFilial("STJ") + (cAliasQry)->TQN_OSLUBR + "000000")

					If STJ->TJ_SERVICO == cTroca
						cTR := "1"
					ElseIf STJ->TJ_SERVICO == cReposicao
						cTR := "2"
					EndIf
				EndIf

				dbSelectArea("STL")
				dbSetOrder(1)
				If dbSeek(xFilial("STL") + (cAliasQry)->TQN_OSLUBR + "000000")
					cLub	 := STL->TL_CODIGO
					cAlmo	 := STL->TL_LOCAL
					nQtdLub := STL->TL_QUANTID
				EndIf

				lTemLub := .T.
			EndIf

			nCombDig += (cAliasQry)->TQN_QUANT
			nMarc += (cAliasQry)->TQN_QUANT

			aAdd(aCols, Array(Len(aHeader) + 1))

			nPosTQN := Len(aCols)

			aCols[nPosTQN][nPOSDATAB] := StoD((cAliasQry)->TQN_DTABAS)
			aCols[nPosTQN][nPOSHORAB] := (cAliasQry)->TQN_HRABAS
			aCols[nPosTQN][nPOSFROTA] := (cAliasQry)->TQN_FROTA
			aCols[nPosTQN][nPOSPLACA] := (cAliasQry)->TQN_PLACA
			aCols[nPosTQN][nPOSHODOM] := (cAliasQry)->TQN_HODOM

			If lSegCont
				aCols[nPosTQN][nPOSCONT2] := (cAliasQry)->TQN_POSCO2
			EndIf

			aCols[nPosTQN][nPOSQUANT] := (cAliasQry)->TQN_QUANT
			aCols[nPosTQN][nPOSLUBRI] := cLub
			aCols[nPosTQN][nPOSQUALU] := nQtdLub
			aCols[nPosTQN][nPOSTRREP] := cTR
			aCols[nPosTQN][nPOSMOTOR] := (cAliasQry)->TQN_CODMOT

			If lRastr
				aCols[nPosTQN][nPOSALMOX] := Space(Len(STL->TL_LOCAL))
				aCols[nPosTQN][nPOSLOTE]  := Space(Len(STL->TL_LOTECTL))
				aCols[nPosTQN][nPOSSUBLO] := Space(Len(STL->TL_NUMLOTE))
				aCols[nPosTQN][nPOSDTVAL] := CtoD("  /  /  ")
				aCols[nPosTQN][nPOSLOCAL] := Space(Len(STL->TL_LOCALIZ))
				aCols[nPosTQN][nPOSNUMSE] := Space(Len(STL->TL_NUMSERI))
			Else
				aCols[nPosTQN][nPOSALMOX] := cAlmo
			EndIf

			aCols[nPosTQN][nPOSCUSTO] := 0
			aCols[nPosTQN][nPOSMARCA] := nMarc

			If nPOSMOEDA > 0
				aCols[nPosTQN][nPOSMOEDA] := (cAliasQry)->TQN_MOEDA
			EndIf

			aTail(aCols[nPosTQN]) := .F.

			lTemAbast := .T.

			dbSelectArea(cAliasQry)
			dbSkip()
		EndDo

		(cAliasQry)->(dbCloseArea())
	Next i

	nCombDig += nDigiTTH
	nCombDif := nCombTot - nCombDig

	cAliasQry := GetNextAlias()

	cQuery := " SELECT * FROM " + RetSqlName("STL") + " STL, "  + RetSqlName("STJ") + " STJ "
	cQuery += " WHERE "

	If NGCADICBASE("TL_FORNEC","A","STL",.F.)
		cQuery += " STL.TL_FORNEC = " + ValToSql(cPosto)
		cQuery += " AND STL.TL_LOJA   = " + ValToSql(cLoja)
		cQuery += " AND STL.TL_NOTFIS = " + ValToSql(cFolha) + " AND"
	EndIf

	cQuery += " STJ.TJ_ORDEM  = STL.TL_ORDEM "
	cQuery += " AND   STJ.TJ_PLANO  = STL.TL_PLANO "
	//cQuery += " AND   STJ.TJ_TERMINO = 'S' "
	cQuery += " AND   STJ.D_E_L_E_T_ <> '*' AND STJ.TJ_FILIAL = " + ValToSql(xFilial("STJ"))
	cQuery += " AND   STL.D_E_L_E_T_ <> '*' AND STL.TL_FILIAL = " + ValToSql(xFilial("STL"))
	cQuery += " ORDER BY STL.TL_FILIAL, STL.TL_DTINICI, STL.TL_HOINICI "

	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

	If (cAliasQry)->(!EoF())
		While (cAliasQry)->(!EoF())

			cTR := " "

			If (cAliasQry)->TJ_SERVICO == cTroca
				cTR := "1"
			ElseIf (cAliasQry)->TJ_SERVICO == cReposicao
				cTR := "2"
			Else
				dbSelectArea(cAliasQry)
				dbSkip()
				Loop
			EndIf

			If ((cAliasQry)->TJ_DTMPFIM + (cAliasQry)->TJ_HOMPFIM) > DtoS(TTA->TTA_DTABAS) + TTA->TTA_HRABAS
				dbSelectArea(cAliasQry)
				dbSkip()
				Loop
			EndIf

			nPos := (aScan(aCOLS,{|x| DtoS(x[nPOSDATAB])+x[nPOSHORAB]+x[nPOSFROTA] == (cAliasQry)->TL_DTINICI+(cAliasQry)->TL_HOINICI+(cAliasQry)->TJ_CODBEM }))

			If nPos == 0
				aAdd(aCols,Array(Len(aHeader)+1))
				nPosTQN := Len(aCols)

				aCols[nPosTQN][nPOSDATAB] := StoD((cAliasQry)->TL_DTINICI)
				aCols[nPosTQN][nPOSHORAB] := (cAliasQry)->TL_HOINICI
				aCols[nPosTQN][nPOSFROTA] := (cAliasQry)->TJ_CODBEM
				aCols[nPosTQN][nPOSPLACA] := NGSEEK('ST9',(cAliasQry)->TJ_CODBEM,1,'ST9->T9_PLACA')
				aCols[nPosTQN][nPOSHODOM] := (cAliasQry)->TJ_POSCONT

				If lSegCont
					aCols[nPosTQN][nPOSCONT2] := (cAliasQry)->TJ_POSCON2
				EndIf

				aCols[nPosTQN][nPOSQUANT] := 0
				aCols[nPosTQN][nPOSLUBRI] := (cAliasQry)->TL_CODIGO
				aCols[nPosTQN][nPOSQUALU] := (cAliasQry)->TL_QUANTID
				aCols[nPosTQN][nPOSTRREP] := cTR
				aCols[nPosTQN][nPOSMOTOR] := Space(Len(TQN->TQN_CODMOT))
				aCols[nPosTQN][nPOSALMOX] := (cAliasQry)->TL_LOCAL

				If lRastr
					aCols[nPosTQN][nPOSLOTE]  := (cAliasQry)->TL_LOTECTL
					aCols[nPosTQN][nPOSSUBLO] := (cAliasQry)->TL_NUMLOTE
					aCols[nPosTQN][nPOSDTVAL] := StoD((cAliasQry)->TL_DTVALID)
					aCols[nPosTQN][nPOSLOCAL] := (cAliasQry)->TL_LOCALIZ
					aCols[nPosTQN][nPOSNUMSE] := (cAliasQry)->TL_NUMSERI
				EndIf

				aCols[nPosTQN][nPOSCUSTO] := (cAliasQry)->TL_CUSTO
				aCols[nPosTQN][nPOSMARCA] := 0

				If nPOSMOEDA > 0
					aCols[nPosTQN][nPOSMOEDA] := (cAliasQry)->TL_MOEDA
				EndIf

				aTail(aCols[nPosTQN]) := .F.

			Else
				// Continua com o contador encontrado na TQN (Contador 1 e 2)
				aCols[nPos][nPOSLUBRI] := (cAliasQry)->TL_CODIGO
				aCols[nPos][nPOSQUALU] := (cAliasQry)->TL_QUANTID
				aCols[nPos][nPOSTRREP] := cTR
				aCols[nPos][nPOSALMOX] := (cAliasQry)->TL_LOCAL

				If lRastr
					aCols[nPos][nPOSLOTE]  := (cAliasQry)->TL_LOTECTL
					aCols[nPos][nPOSSUBLO] := (cAliasQry)->TL_NUMLOTE
					aCols[nPos][nPOSDTVAL] := StoD((cAliasQry)->TL_DTVALID)
					aCols[nPos][nPOSLOCAL] := (cAliasQry)->TL_LOCALIZ
					aCols[nPos][nPOSNUMSE] := (cAliasQry)->TL_NUMSERI
				EndIf

				aCols[nPos][nPOSCUSTO] := (cAliasQry)->TL_CUSTO

				If nPOSMOEDA > 0
					aCols[nPosTQN][nPOSMOEDA] := (cAliasQry)->TL_MOEDA
				EndIf

			EndIf

			dbSelectArea(cAliasQry)
			dbSkip()
		EndDo

		aSort(aCols,,, { |x,y| DTOS(x[1])+x[2]+x[3] < DTOS(y[1])+y[2]+y[3] })
		nMarc := nCombAnt

		For nI := 1 to Len(aCols)
			nMarc += aCols[nI][nPOSQUANT]
			aCols[nI][nPOSMARCA] := nMarc
		Next nI

		lTemLub := .T.
	EndIf

	(cAliasQry)->(dbCloseArea())

	cDesTroca := NGSEEK('ST4', cTroca, 1, 'ST4->T4_NOME')
	cDesRepo  := NGSEEK('ST4', cReposicao, 1, 'ST4->T4_NOME')

	If lTemLub .And. lTemAbast

		nLanca := STR0006 //"Abastecimento+Produto"

	ElseIf lTemLub .And. !lTemAbast
		nLanca		:= STR0018 //"Produto"
		lTpLub		:= .T.
		TIPOACOM	:= .F.
		TIPOACOM2	:= .F.
	EndIf

	If !lTpLub
		MNT656TABO(2)
	EndIf

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |MNT656LAN ³ Autor ³Evaldo Cecinscki Jr.   ³ Data ³ 22/10/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Checa o tipo de lancamento para habilitar/desabilitar campo³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA656                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT656LAN()

Local lRet := .F.

If (nLanca == STR0006 .OR. nLanca == STR0018) .And. Inclui //"Abastecimento+Produto"###"Produto"
	lRet := .T.
	lTrava656 := .T.
EndIf

If ExistBlock("MNTA6563")
	lRet := ExecBlock("MNTA6563",.F.,.F.)
EndIf

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |MNT656COM ³ Autor ³Evaldo Cevinscki Jr.   ³ Data ³ 22/10/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida se o combustivel do tanque do posto eh = ao do bem  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA656                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT656COM(oGetBrw,nPos)

Local aArea := {}
Local lComb := .F.
Local lRet  := .T.
Local cFilB
Local cPlac
Local cOldEmp := cEmpAnt
Local cFilAtuSt9 := xFilial("ST9")
Local nQuantSoma := 0
Local nI

Default oGetBrw := oBrw1
Default nPos    := 0

	If nPos > 0
		n := nPos
	EndIf

	Store '' To cFilB, cPlac

	nQuant := oGetBrw:aCols[n, nPosQuant]

	If FunName() == "MNTA656" .And. ReadVar() == "M->TQN_PLACA"
		cFrota := M->TQN_FROTA

		cPlac  := M->TQN_PLACA
	Else
		cFrota := oGetBrw:aCols[n, nPosFrota]
		cPlac  := oGetBrw:aCols[n, nPOSPlaca]

	EndIf

	//-------------------------------------------------------------------------------------
	// Controle de semáforo para o código do bem
	// Faz lock do código do bem, para que seja possível apenas um reporte de combustível
	// para o mesmo bem por vez, esse ajuste foi feito para controlar a integridade de
	// registro do contador, pois ocorria inconsistência na base quando dois usuários
	// confirmavam a rotina ao mesmo tempo caso fosse abastecimento para o mesmo bem
	//-------------------------------------------------------------------------------------
	If lRet .And. FunName() == "MNTA656" .And. ReadVar() == "M->TQN_FROTA"
		If !LockByName("MNTA656" + M->TQN_FROTA) // STR0168
			ShowHelpDlg(STR0037,{STR0168 + M->TQN_FROTA},3,; // "Já existe um reporte de abastecimento sendo feito para o veículo ";
				{STR0169},3) // "Aguarde um instante e tente novamente."
			Return .F.
		Else
			// Adiciona no array para fazer a liberação dos códigos quando sair da rotina
			If aScan(aBensLocks,{ |x| AllTrim(x) == AllTrim("MNTA656" + M->TQN_FROTA) }) == 0
				aAdd(aBensLocks,"MNTA656" + M->TQN_FROTA)
			EndIf
		EndIf
	EndIf

	cCodCom := NGSEEK('TQI',cPosto+cLoja+cTanque+cTTAComb,1,'TQI_CODCOM')

	If lMultEmp
		aFilEmp := NGFILEMPRO(If(ReadVar()=='M->TQN_FROTA',M->TQN_FROTA,cFrota))
		cEmpTTM := aFilEmp[1] //Empresa que o Bem esta cadastrado
		cFilTTM := aFilEmp[2] //Filial que o bem esta cadastrado
		If !Empty(cEmpTTM)
			NGPrepTBL({{"ST9",01},{"TT8",01},{"TPE",01}},cEmpTTM)
		EndIf
	EndIf

	If (nLanca == STR0006 .OR. nLanca == STR0018) //"Abastecimento+Produto"###"Produto"
		If lMultEmp .And. !Empty(cEmpTTM) .And. cEmpTTM != cEmpAnt
			MsgStop(STR0130+Chr(13)+Chr(10)+; //"Para Folha com opção de lançamento de produtos somente poderão ser digitados veículos da filial em uso."
			STR0158+cEmpTTM+Chr(13)+Chr(10)+; //"Empresa do Veículo: "
			STR0132+cFilTTM+Chr(13)+Chr(10)+;//"Filial do Veículo: "
			STR0133+cFilAnt+Chr(13)+Chr(10)+;//"Filial Em Uso: "
			STR0159+cEmpAnt) // //"Empresa em Uso: "
			lRet := .F.
		Else
			If !Empty(cPlac)
			dbSelectArea("ST9")
				dbSetOrder(14)
				If dbSeek(cPlac + "A")
					If ST9->T9_FILIAL <> cFilAtuSt9   .And. !Empty(ST9->T9_FILIAL)
						MsgStop(STR0130+Chr(13)+Chr(10)+; //"Para Folha com opção de lançamento de Produtos somente poderão ser digitados veículos da filial em uso."
						STR0132+ST9->T9_FILIAL+Chr(13)+Chr(10)+; //"Filial do Veículo: "
						STR0133+cFilAnt) //"Filial Em Uso: "
						lRet := .F.
					EndIf
				EndIf
			Else
			
				dbSelectArea("ST9")
			dbSetOrder(16)
			If dbSeek(If(ReadVar()=='M->TQN_FROTA',M->TQN_FROTA,cFrota))
					While !Eof() .And. ST9->T9_CODBEM == If(ReadVar()=='M->TQN_FROTA',M->TQN_FROTA,cFrota) 
				If ST9->T9_FILIAL <> cFilAtuSt9   .And. !Empty(ST9->T9_FILIAL)
							
							lRet := .F.
						Else
							lRet := .T.
							Exit
						EndIf
						
						dbSelectarea("ST9")
						dbSkip()
					End
					If !lRet
					MsgStop(STR0130+Chr(13)+Chr(10)+; //"Para Folha com opção de lançamento de Produtos somente poderão ser digitados veículos da filial em uso."
					STR0132+ST9->T9_FILIAL+Chr(13)+Chr(10)+; //"Filial do Veículo: "
					STR0133+cFilAnt) //"Filial Em Uso: "
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf

	If lRet .And. !MNTA656CAP()
		lRet := .F.
	EndIf

	If FunName() == "MNTA656"
		nPos := aScan(aCOLS,{|x| DtoS(x[nPOSDATAB])+x[nPOSHORAB]+x[nPOSHORAB] == DtoS(aCols[n][nPOSDATAB])+aCols[n][nPOSHORAB]+M->TQN_FROTA })
	Else
		nPos := aScan(oGetBrw:aCols, {|x| x[nPosFrota] + x[nPosHoraB] == M->TQN_FROTA + oGetBrw:aCols[n, nPosHoraB] })

	EndIf

	If lRet .And. nPos > 0 .And. nPos != n .And. !aCols[nPos][Len(aCols[nPos])]
		MsgStop(STR0055)  //"Já existe um lançamento para esse bem com mesma data e hora!."
		lRet := .F.
	EndIf

	If lRet .And. FunName() == "MNTA656"
		If Altera .And. M->TQN_FROTA != aCols[n][nPOSFROTA] .And. !Empty(aCols[n][nPOSLUBRI])
			MsgStop(STR0062) //"Bem não poderá ser alterado, pois o abastecimento relacionado possui O.S. de Lubrificação"
			lRet := .F.
		EndIf
	EndIf

	nCombDig := 0
	For nI := 1 To Len(aCols)
		If !aCols[nI][Len(aCols[nI])]
			nCombDig += aCols[nI][nPOSQUANT]
		EndIf
	Next nI

	If M->TQN_FROTA != cFrota .And. Inclui .And. !Empty(cFrota) .And. nCombDig > 0
		nCombDif := nCombTot - nCombDig

		oGetBrw:aCols[n, nPosHodom] := 0

		If FunName() == "MNTA656" .And. lSegCont
			oGetBrw:aCols[n, nPosCont2] := 0
		EndIf
	EndIf

	If Altera

		If M->TQN_FROTA != aCols[n][nPOSFROTA] .And. !Empty(aCols[n][nPOSFROTA])

			For nI := 1 to Len(aCols656)

				nQuantSoma += aCols656[nI][nPOSQUANT]

			Next

			If nQuantSoma != nCombTot .And. nCombDig > 0
				nCombDig -= aCols[n][nPOSQUANT]
				nCombDif := nCombDig - aCols[n][nPOSQUANT]
			EndIf

			If FunName() == "MNTA656" .And. lSegCont
				oGetBrw:aCols[n, nPosCont2] := 0
			EndIf
		EndIf

		nCombDig += fLoadTTHC()

	EndIf

	//ponto de entrada para carregar variaveis
	If ExistBlock("MNTA6562")
		oGetBrw:aCols[n][nPOSMOTOR] := ExecBlock("MNTA6562", .F. , .F.)
		M->TQN_CODMOT := oGetBrw:aCols[n][nPOSMOTOR]
		lRefresh := .T.
	EndIf

	aArea := GetArea()
	If lMultEmp .And. !Empty(cEmpTTM)
		cFilB := cFilTTM
	Else
		If NGSX2MODO("ST9") == "E" .And. !(ReadVar() == "M->TQN_PLACA")
			dbSelectArea("ST9")
			dbSetOrder(16)
			If dbSeek(If(ReadVar()=='M->TQN_FROTA',M->TQN_FROTA,cFrota)) .And. cPlac <> ST9->T9_PLACA
				If ST9->T9_FILIAL <> cFilAnt .And. !Empty(ST9->T9_FILIAL)
					cFilB := ST9->T9_FILIAL
				Else
					If NGSX2MODO("ST9") == NGSX2MODO("TPE")
						cFilB := xFilial("ST9")
					Else
						cFilB := xFilial("TPE")
					EndIf
				EndIf
			Else
				dbSelectArea("ST9")
				dbSetOrder(14)
				If dbSeek(If(ReadVar()=='M->TQN_PLACA',M->TQN_PLACA,cPlac))
					If ST9->T9_FILIAL <> cFilAnt .And. !Empty(ST9->T9_FILIAL)
						cFilB := ST9->T9_FILIAL
					Else
						If NGSX2MODO("ST9") == NGSX2MODO("TPE")
							cFilB := xFilial("ST9")
						Else
							cFilB := xFilial("TPE")
						EndIf
					EndIf
				EndIf
			EndIf
		Else
			dbSelectArea("ST9")
			dbSetOrder(14)
			If dbSeek(If(ReadVar()=='M->TQN_PLACA',M->TQN_PLACA,cPlac))
				If ST9->T9_FILIAL <> cFilAnt .And. !Empty(ST9->T9_FILIAL)
					cFilB := ST9->T9_FILIAL
				Else
					If NGSX2MODO("ST9") == NGSX2MODO("TPE")
						cFilB := xFilial("ST9")
					Else
						cFilB := xFilial("TPE")
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf

	RestArea(aArea)

	dbSelectArea("TPE")
	dbSetOrder(1)
	If dbSeek(xFilial("TPE",cFilB)+If(ReadVar()=='M->TQN_FROTA',M->TQN_FROTA,cFrota))
		TipoAcom2 := IIf(lUPDMNTB8, TPE->TPE_SITUAC == "1", .T.)
	Else
		TipoAcom2 := .F.
	EndIf

	If FunName() == "MNTA656"
		oCombDig:Refresh()
		oCombDif:Refresh()
		oLubDig:Refresh()
		oLubDif:Refresh()
		oGetBrw:oBrowse:Refresh()
	EndIf

	If lMultEmp .And. !Empty(cEmpTTM)
		NGPrepTBL({{"ST9",01},{"TT8",01},{"TPE",01}},cOldEmp)
	EndIf

	// Caso a validação do campo tenha retornado falso,
	// então libera o código que havia lockado
	If !lRet .And. FunName() == "MNTA656" .And. ReadVar() == "M->TQN_FROTA"
		UnLockByName("MNTA656" + M->TQN_FROTA)
	EndIf

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |C         ³ Autor ³Evaldo Cecinscki Jr.   ³ Data ³ 22/10/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica a resolucao do monitor e o tema p/ montar tela    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA656                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function C(nTam)

Local nHRes	:=	oMainWnd:nClientWidth	// Resolucao horizontal do monitor
nTamRet := nTam

If nHRes == 640	// Resolucao 640x480 (soh o Ocean e o Classic aceitam 640)
	nTamRet := nTam * 0.8
ElseIf (nHRes == 798).Or.(nHRes == 800)	// Resolucao 800x600
	nTamRet := nTam * 1
Else	//Resolucao 1024x768 e acima
	nTamRet := nTam * 1.28
EndIf

	//------------------------------
	//Tratamento para tema "Flat"
	//------------------------------
If "P10" $ oApp:cVersion
	If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()
		nTamRet := nTam * 0.9
	EndIf
EndIf

Return Int(nTamRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA656AUT³ Autor ³ Marcos Wagner Junior  ³ Data ³27/10/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Programa para calcular a autonomia do veiculo.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMNT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametro³cBem  = Bem para verificar contador;                        ³±±
±±³          ³dData = Data do Contador;                                   ³±±
±±³          ³cHora = Hora Contador;                                      ³±±
±±³          ³nPosCont = Posicao do contador                              ³±±
±±³          ³lGetVar = .T. retorna .T. ou .F.                            ³±±
±±³          ³          .F. retorna array                                 ³±±
±±³          ³cCombus = Codigo do Combustivel                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTA656AUT(cBem, dData, cHora, nPosCont, lGetVar, cCombus, oGetBrw, cTipoCom)

Local nKmA := 0
Local nKmB := 0
Local aKmsR := {}
Local aVETRE := {}
Local cMensag := " "
Local lReturn := .T.
Local aArea := GetArea()
Local lMsg := .F.
Local lMsgAuton := .F.
Local nPercAuto := IIF(Empty(GetNewPar("MV_NGPRAUT"," ")),0,GetNewPar("MV_NGPRAUT"," "))
Local cComb := If(cCombus == Nil," ",cCombus)
Local nI
Local cMsgAuto := ''
Local lBloqAut := AllTrim(GetNewPar("MV_NGBLQAU","N")) == "1"
Local cOldEmp  := cEmpAnt
Local lUPDMNTC5		:= NGCADICBASE("TT8_TIPO", "A", "TT8",.F.)
Local cChaveTT8		:= ""

Default oGetBrw := oBrw1
Default cTipoCom := "1"

	aCols656 := aClone(oGetBrw:aCols)

	cData := SubStr(DTOS(dData),7,2)+"/"+SubStr(DTOS(dData),5,2)+"/"+SubStr(DTOS(dData),3,2)
	aVETRE := {.T.,cMensag}
	cBem := cBem+(Space(Len(ST9->T9_CODBEM) - Len(cBem)))

	DbSelectArea("SIX")
	DbSetOrder(1)
	If DbSeek("ST9G")
		If lMultEmp
			aFilEmp := NGFILEMPRO(cBem)
			cEmpTTM := aFilEmp[1] //Empresa que o Bem esta cadastrado
			cFilTTM := aFilEmp[2] //Filial que o bem esta cadastrado

			If !Empty(cEmpTTM)
				NGPrepTBL({{"ST9",01},{"TT8",01},{"TPE",01}},cEmpTTM)
			EndIf
		EndIf

		DbSelectArea("ST9")
		DbSetOrder(16)
		If DbSeek(cBem+"A")
			If FieldPos('T9_MEDIA') > 0 .And. FieldPos('T9_CAPMAX') > 0

				aKmsR := NGRETSTP(ST9->T9_FILIAL,cBem,DTOS(dData),cHora)

				aColsSTP := {}
				For nI := 1 to Len(aCols656)
					If !aCols656[n][Len(aCols656[n])]
						Aadd(aColsSTP,aCols656[nI])
					EndIf
				Next

				If Len(aColsSTP) > 1
					If FunName() == "MNTA656"
						aSort(aColsSTP,,, { |x,y| x[nPOSFROTA]+DTOS(x[nPOSDATAB])+x[nPOSHORAB] < y[nPOSFROTA]+DTOS(y[nPOSDATAB])+y[nPOSHORAB] })

					Else
						aSort(aColsSTP,,, { |x,y| x[nPOSFROTA]+x[nPOSHORAB] < y[nPOSFROTA]+y[nPOSHORAB] })

					EndIf
					For nI := 1 to Len(aColsSTP)
						If FunName() == "MNTA656"
							_dData := aColsSTP[nI][nPOSDATAB]
							_dDataCorr := aCols656[n][nPOSDATAB]
						Else
							_dData := dDataAbast
							_dDataCorr := dDataAbast
						EndIf
						If DTOS(_dData)+aColsSTP[nI][nPOSHORAB] <= DTOS(_dDataCorr)+aCols656[n][nPOSHORAB] .And.;
								aColsSTP[nI][nPOSFROTA] == aCols656[n][nPOSFROTA] .And. !aCols656[n][Len(aCols656[n])] .And.; //Nao deletado
							aColsSTP[nI] != aCols656[n]
							If DTOS(_dData)+aColsSTP[nI][nPOSHORAB] >= DTOS(aKmsR[9])+aKmsR[10]
								aKmsR[1]  := aColsSTP[nI][nPOSHODOM]
								aKmsR[9]  := _dData
								aKmsR[10] := aColsSTP[nI][nPOSHORAB]
							EndIf
						EndIf
					Next
				EndIf

				If AliasInDic("TT8")
					DbSelectArea("TT8")
					DbSetOrder(1)
					If lUPDMNTC5
						cChaveTT8	:= ST9->T9_FILIAL+ST9->T9_CODBEM+cTipoCom+If(!Empty(cComb),cComb,"")
					Else
						cChaveTT8	:= ST9->T9_FILIAL+ST9->T9_CODBEM+If(!Empty(cComb),cComb,"")
					EndIf
					
					If DbSeek(cChaveTT8)
						If TT8->TT8_MEDIA > 0 .And. TT8->TT8_CAPMAX > 0
							nKmB := TT8->TT8_MEDIA * TT8->TT8_CAPMAX
						EndIf
					Else
						If ST9->T9_MEDIA > 0 .And. ST9->T9_CAPMAX > 0
							nKmB := ST9->T9_MEDIA * ST9->T9_CAPMAX
						EndIf
					EndIf
				Else
					If ST9->T9_MEDIA > 0 .And. ST9->T9_CAPMAX > 0
						nKmB := ST9->T9_MEDIA * ST9->T9_CAPMAX
					EndIf
				EndIf

				If nKmB > 0
					nKmA := nPosCont - aKmsR[1]
					If nKmA >= (nKmB-(nKmB*(nPercAuto/100))) .And. nKmA <= (nKmB+(nKmB*(nPercAuto/100))) .And. nPercAuto != 0
						lMsgAuton := .T.
					EndIf
					If nKmA > nKmB  .And. aKmsR[1] <> 0
						If !aKmsR[8] .And. lGetVar .And. FunName() $ "MNTA656"
							If MsgYesNo(STR0063,STR0037) //"Essa posição do contador superou a autonomia, porém é o primeiro lançamento de contador. Confirma?"###"ATENÇÃO"
								lMsg := .T.
							EndIf
						EndIf
						If !lMsg
							If lMsgAuton
								cMensag:= STR0064+Chr(13)+; //"Essa posição do contador superou a autonomia do veículo."
								STR0065+"("+AllTrim(Str(nPercAuto))+"%)."+Chr(13)+; //"Entretanto está dentro do percentual tolerável "
								STR0066+Chr(10)+Chr(10)+; //"Deseja confirmar?"
								STR0067+".........: "+AllTrim((cBem))+Chr(10)+; //"Veículo"
								STR0002+"..............: "+(cData)+Chr(13)+; //"Data"
								STR0003+"..............: "+(cHora)+Chr(13)+; //"Hora"
								STR0026+".......: "+AllTrim(Str(nPosCont))+Chr(10)+Chr(10)+; //"Contador"
								AllTrim(STR0068)+' '+AllTrim(Str(nKmA))+Chr(13)+; //"Km Percorrido:   "
								STR0069+"......:"+' '+AllTrim(Str(nKmB))+Chr(13)+; //"Autonomia"
								STR0070+AllTrim(Str((nKmB+(nKmB*(nPercAuto/100)))))+Chr(13) //"Aut. Permitida : "
							Else
								If !lBloqAut
									cMsgAuto := STR0066+Chr(10)+Chr(10) //"Deseja confirmar?"
								EndIf
								cMensag:= STR0064+Chr(13)+; //"Essa posição do contador superou a autonomia do veículo."
								cMsgAuto+;
									STR0067+".........: "+AllTrim((cBem))+Chr(10)+; //"Veículo"
								STR0002+"..............: "+(cData)+Chr(13)+; //"Data"
								STR0003+"..............: "+(cHora)+Chr(13)+; //"Hora"
								STR0026+".......: "+AllTrim(Str(nPosCont))+Chr(10)+Chr(10)+; //"Contador"
								AllTrim(STR0068)+' '+AllTrim(Str(nKmA))+Chr(13)+; //"Km Percorrido:   "
								STR0069+"......:"+' '+AllTrim(Str(nKmB)) //"Autonomia"
							EndIf
							aVETRE := {.F.,cMensag} //Return .F.
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf

		If lGETVAR
			If !aVETRE[1]
				lLimiteAut := .F.
				If (!lBloqAut .And. !lMsgAuton) .OR. lMsgAuton
					If !MsgYesNo(aVETRE[2],STR0037) //"ATENÇÃO"
						lRETURN := .F.
					EndIf
				Else
					MsgInfo(aVETRE[2],STR0037) //"ATENÇÃO"
					lRETURN := .F.
				EndIf
			EndIf

			RestArea(aArea)

			Return lRETURN
		EndIf

		If lMultEmp .And. !Empty(cEmpTTM)
			NGPrepTBL({{"ST9",01},{"TT8",01},{"TPE",01}},cEmpTTM)
		EndIf
	EndIf

	RestArea(aArea)

Return If(lGetVar,lReturn,aVETRE)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA656DEL³ Autor ³ Marcos Wagner Junior  ³ Data ³ 29/10/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao que ira deletar a Folha de Pagamento                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA656                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTA656DEL(cAlias,nRecno,nOpcx)

Local lRet      := .T.
Local cMensag   := STR0074+Chr(13)+Chr(13) //"Operação não permitida. Para exclusão da Folha deve-se:"
Local lNaoTemAb := .F.
Local lExitTQN  := .F.
Local nRecSM0, i, aEMPFIL := {}
Local aValAbast := {} 

If(dDataBase <= dBlQMov)//Se Data do estoque fechada
	ApMsgStop(STR0211 + cValToChar(dBlQMov) + ".",STR0037)
	Return .F.
EndIf

	cMDataHora := DTOS(TTA->TTA_DTABAS)+TTA->TTA_HRABAS
	cAliasQry  := GetNextAlias()
	cQuery     := " SELECT TTA_DTABAS, TTA_HRABAS "
	cQuery     += "   FROM " + RetSqlName("TTA")
	cQuery     += "  WHERE TTA_FILIAL = '"+TTA->TTA_FILIAL+"'"
	cQuery     += "    AND TTA_POSTO  = '"+TTA->TTA_POSTO+"'"
	cQuery     += "    AND TTA_LOJA   = '"+TTA->TTA_LOJA+"'"
	cQuery     += "    AND TTA_TANQUE = '"+TTA->TTA_TANQUE+"'"
	cQuery     += "    AND TTA_BOMBA  = '"+TTA->TTA_BOMBA+"'"
	cQuery     += "    AND D_E_L_E_T_ <> '*' "
	cQuery     := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
	dbGoTop()
	While (cAliasQry)->(!Eof())
		If cMDataHora < (cAliasQry)->TTA_DTABAS+(cAliasQry)->TTA_HRABAS
			cMensag := STR0125 //"Deleção permitida apenas para a última folha lançada."
			MsgInfo(cMensag,STR0078) //"NAO CONFORMIDADE"
			(cAliasQry)->(DbCloseArea())
			Return .F.
		EndIf
		(cAliasQry)->(dbSkip())
	End

	If lMultEmp
		dbSelectArea("SM0")
		nRecSM0 := SM0->(Recno())
		dbGoTop()
		dbSetOrder(01)
		While SM0->(!Eof())
			If Ascan(aEMPFIL,{|x| x == SM0->M0_CODIGO}) == 0
				aAdd(aEMPFIL,SM0->M0_CODIGO)
			EndIf
			SM0->(dbSkip())
		End
		dbGoto(nRecSM0)
	Else
		aAdd(aEMPFIL,SM0->M0_CODIGO)
	EndIf

	For i:=1 to Len(aEMPFIL)
		cAliasQry := GetNextAlias()
		cQuery := " SELECT * "
		If lMultEmp
			cQuery += " FROM " + "TQN"+aEMPFIL[i]+"0"
		Else
			cQuery += " FROM " + RetSqlName("TQN")
		EndIf
		cQuery += " WHERE TQN_NOTFIS = '"+TTA->TTA_FOLHA+"'"
		cQuery += " AND TQN_FILIAL = '"+xFilial("TQN")+"' "
		cQuery += " AND TQN_POSTO  = '"+TTA->TTA_POSTO+"'"
		cQuery += " AND TQN_LOJA   = '"+TTA->TTA_LOJA+"'"
		cQuery += " AND TQN_TANQUE = '"+TTA->TTA_TANQUE+"'"
		cQuery += " AND TQN_BOMBA  = '"+TTA->TTA_BOMBA+"'"
		cQuery += " AND D_E_L_E_T_ <> '*' "

		If lMultEmp
			cQuery += " AND TQN_EMPORI = '"+cEmpAnt+"' AND TQN_FILORI = '"+cFilAnt+"'"
		EndIf
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
		dbGoTop()
		If !Eof()
			While !Eof()
				If !Empty(cHQDAB)
					If (cAliasQry)->TQN_DTABAS+(cAliasQry)->TQN_HRABAS <  DtoS(dDtQDAB)+cHQDAB
						ApMsgStop(STR0090+; //"Nenhuma movimentação de abastecimento poderá ser processada antes da data/hora: "
									DtoC(dDtQDAB) + " " + cHQDAB + ".",STR0037) //"ATENÇÃO"
						(cAliasQry)->(DbCloseArea())
						Return .F.
					EndIf
				Else
					If StoD((cAliasQry)->TQN_DTABAS) <  dDtQDAB
						ApMsgStop(STR0091+; //"Nenhuma movimentação de abastecimento poderá ser processada antes da data: "
									DtoC(dDtQDAB)+".",STR0037) //"ATENÇÃO"
						(cAliasQry)->(DbCloseArea())
						Return .F.
					EndIf
				EndIf
				(cAliasQry)->(dbSkip())
			End
		EndIf
	If FindFunction("MNT659VAL")
		dbSelectArea(cAliasQry)
		dbGoTop()
		While !Eof() 
			/*
			MNT659VAL - Função que valida abastecimento de acordo com parâmetro MV_NGABAVL
			Se tiver algum retorno falso no segundo vetor mostra divergencia/erro.
			ex.:Retorno: 
			{{"Mensagem"}- Mensagem que será apresentada no abastecimento manual
			{{.F.," 47"} - Validação de Esquema Padrão	 - código da inconsistencia pela importação
			{.F.," 48"}  - Validação de Estrutura Padrão - código da inconsistencia pela importação
			{.F.," 49"}  - Validação de Manutenção Padrão- código da inconsistencia pela importação
			{.F.," 50"}}}- Validação de Manutenção		 - código da inconsistencia pela importação
			*/
			aValAbast:= MNT659VAL((cAliasQry)->TQN_FROTA,(cAliasQry)->TQN_FILIAL,StoD((cAliasQry)->TQN_DTABAST),(cAliasQry)->TQN_HRABAST)
			If aScan(aValAbast[2], {|x| x[1] == .F. }) > 0
				MsgInfo(aValAbast[1][1])
				Return .f.
			EndIf
			dbSelectArea(cAliasQry)
			dbSkip()
		EndDo
	EndIf	

		dbSelectArea(cAliasQry)
		dbGoTop()
		If !Eof()
			While (cAliasQry)->(!Eof()) .And. !lExitTQN
				If !Empty((cAliasQry)->TQN_DTCON)
					If !MsgYesNo(STR0075) //"Há abastecimento(s) conciliado(s) para a folha. Deseja prosseguir?"
						Return .F.
					Else
						lExitTQN := .T.
					EndIf
				EndIf
				(cAliasQry)->(dbSkip())
			End
		Else
			lNaoTemAb := .T.
		EndIf
		(cAliasQry)->(DbCloseArea())
	Next i

	cAliasQry := GetNextAlias()
	cQuery := " SELECT * FROM " + RetSqlName("TQN") + " TQN, "  + RetSqlName("STJ") + " STJ "
	cQuery += " WHERE TQN.TQN_NOTFIS = '"+TTA->TTA_FOLHA+"'"
	cQuery += " AND TQN.TQN_OSLUBR = STJ.TJ_ORDEM "
	If NGSX2MODO("TQN") == NGSX2MODO("STJ")
		cQuery += " AND TQN.TQN_FILIAL = STJ.TJ_FILIAL "
	Else
		cQuery += " AND STJ.TJ_FILIAL  = '"+xFilial("STJ")+"'"
		cQuery += " AND TQN.TQN_FILIAL = '"+xFilial("TQN")+"'"
	EndIf
	cQuery += " AND STJ.TJ_SITUACA <> 'C' "
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
	dbGoTop()
	If !Eof()
		cMensag += STR0205  +Chr(13) +; //"- Reabrir a O.S. pela rotina de Reabertura de O.S. e "
		               STR0076+Chr(13)+; //"- Cancelar as O.S. referentes à lubrificação"
				      STR0077 //"pela rotina de Retorno de O.S."
		lRet := .F.
	EndIf
	(cAliasQry)->(DbCloseArea())

	//checagem quando for somente Produto
	If lNaoTemAb
		cAliasQry := GetNextAlias()
		cQuery := " SELECT * FROM " + RetSqlName("STJ") + " STJ, "  + RetSqlName("STL") + " STL "
		cQuery += " WHERE STL.TL_NOTFIS = '"+TTA->TTA_FOLHA+"'"
		cQuery += " AND STJ.TJ_ORDEM = STL.TL_ORDEM "
		If NGCADICBASE("TL_FORNEC","A","STL",.F.)
			cQuery += " AND STL.TL_FORNEC = '"+TTA->TTA_POSTO+"' "
			cQuery += " AND STL.TL_LOJA  = '"+TTA->TTA_LOJA+"'"
		EndIf
		cQuery += " AND STJ.TJ_SITUACA <> 'C' "
		cQuery += " AND STJ.D_E_L_E_T_<>'*' AND STL.D_E_L_E_T_<>'*'"
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
		dbGoTop()
		If !Eof()
			cMensag += STR0205  +Chr(13) +; //"- Reabrir a O.S. pela rotina de Reabertura de O.S. e "
		               STR0076+Chr(13)+; //"- Cancelar as O.S. referentes à lubrificação"
					      STR0077 //"pela rotina de Retorno de O.S."
			lRet := .F.
		EndIf
		(cAliasQry)->(DbCloseArea())
	EndIf
	//fim

	If !lRet
		MsgInfo(cMensag,STR0078) //"NAO CONFORMIDADE"
		Return .F.
	EndIf


	MNTA656INC(cAlias,nRecno,nOpcx)

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT656LISE³ Autor ³ Marcos Wagner Junior  ³ Data ³ 26/11/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Limpa os campos referentes a Servico 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA656                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNT656LISE()

Local lMMoeda := NGCADICBASE("TL_MOEDA","A","STL",.F.) // Multi-Moeda
Local nI

If nLanca == STR0005 //"Abastecimento"
	cTroca     := Space(Len(ST4->T4_SERVICO))
	cReposicao := Space(Len(ST4->T4_SERVICO))
	cDesRepo   := ''
	cDesTroca  := ''
	nLubDif    := 0
 	nLubDig    := 0
 	nLubInf    := 0
	oLubDif:Refresh()
	oLubDig:Refresh()
	oLubInf:Refresh()
	oLubDig:Refresh()
	oLubDif:Refresh()
	For nI := 1 to Len(aCols)
		aCols[nI][nPOSLUBRI] := Space(Len(SB1->B1_COD))
		aCols[nI][nPOSQUALU] := 0
		aCols[nI][nPOSTRREP] := ' '
		aCols[nI][nPOSCUSTO] := 0
		If lMMoeda
			aCols[nI][nPOSMOEDA] := "1"
		EndIf
	Next
	lTrava656 := .F.
ElseIf nLanca == STR0018 //"Produto"
	nCombAtu   := 0
	nCombDif   := 0
	nCombDig   := 0
	nCombTot   := 0
	cTanque    := "  "
	cBomba     := "   "
	oCombAtu:Refresh()
	oCombTot:Refresh()
	oCombDig:Refresh()
	oCombDif:Refresh()
	For nI := 1 to Len(aCols)
		aCols[nI][nPOSQUANT] := 0
		aCols[nI][nPOSMOTOR] := Space(Len(TQN->TQN_CODMOT))
		If lRastr
			aCols[nI][nPOSLOTE]  := Space(Len(STL->TL_LOTECTL))
		EndIf
	Next
EndIf
oBrw1:oBrowse:Refresh()

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT656LIDE³ Autor ³ Marcos Wagner Junior  ³ Data ³ 05/12/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Limpa os campos referentes a Servico 					        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA656                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT656LIDE()

Local nX, nTotalTQN := nCombAnt
Local lUpdaCols := .F.

If(dDataAbast > dDtQDAB) .Or. ((dDataAbast == dDtQDAB) .And.;
  (cHrAb656 > cHQDAB))//Se data do parâmetro de digitação de abastecimento estiver fechada, não permite alteração

	/*If(dDataAbast > dBlQMov)//Se Data do estoque aberta

		If !Empty(TQN->TQN_DTCON)//Se Folha conciliada, não permite qualquer tipo de alteração/exclusão
			If lMsg
			  	MsgInfo(STR0209,STR0138)//A informação já está conciliada, por isso, os valores serão estornados do estoque
			   	lMsg := .F.
			   	lDebEst := .T.
			EndIf
		EndIf*/

//	Else//Se data do estoque fechada

		If(!Empty(TQN->TQN_DTCON)) .And. !(dDataAbast > dBlQMov)//Se folha já conciliada não deve permitir exclusão.
			Return .F.
		EndIf

//	EndIf

Else
	Return .F.
EndIf
//--------------------------------------------------------------
//Verifica os abastecimentos do mesmo Posto/Loja/Tanque/Bomba
//--------------------------------------------------------------
If !NGVALABAST(cPosto,cLoja,cTanque,cBomba,aCols[n][nPOSDATAB],aCols[n][nPOSHORAB],.T.,.T.)
	Return .F.
EndIf

//Ao deletar uma linha do acols libera o registro do controle de semafaro
If !aCols[n][Len(aCols[n])]
	UnLockByName("MNTA656" + aCols[n][nPOSFROTA])
ElseIf aCols[n][Len(aCols[n])]

	//Verifica se esse registro estra preso no controle de semafaro
	If !LockByName("MNTA656" + aCols[n][nPOSFROTA]) // STR0168
		ShowHelpDlg(STR0037,{STR0168 + aCols[n][nPOSFROTA]},3,; // "Já existe um reporte de abastecimento sendo feito para o veículo ";
			{STR0169},3) // "Aguarde um instante e tente novamente."
		Return .F.
	EndIf

	//Adiciona o registro ao controle de semafaro
	LockByName("MNTA656" + aCols[n][nPOSFROTA])

EndIf

If Altera
	//Verifica se abastecimento ja foi conciliado
	If Len(aOldCols) >= n
		If !MNT656CONC()
			ApMsgStop(STR0124) //"Abastecimento já foi conciliado e não poderá ser deletado."
			Return .F.
		EndIf
	EndIf

	//Verifica se a data/hora limite para movimentar abastecimento foi ultrapassada
	If !aCols[n,Len(aCols[n])] .And. Type("aCols656") == "A"
		If Len(aCols) >= n .And. Len(aCols656) >= n
			lUpdaCols := .T.
		EndIf
	EndIf
	If lUpdaCols
		If !Empty(cHQDAB)
			If DtoS(aCols[n][nPOSDATAB])+aCols[n][nPOSHORAB] <  DtoS(dDtQDAB)+cHQDAB
				ApMsgStop(STR0090+; //"Nenhuma movimentação de abastecimento poderá ser processada antes da data/hora: "
							DtoC(dDtQDAB) + " " + cHQDAB + ".",STR0037) //"ATENÇÃO"
				Return .F.
			EndIf
		Else
			If aCols[n][nPOSDATAB] <  dDtQDAB
				ApMsgStop(STR0091+; //"Nenhuma movimentação de abastecimento poderá ser processada antes da data: "
							DtoC(dDtQDAB)+".",STR0037) //"ATENÇÃO"
				Return .F.
			EndIf
		EndIf
	EndIf
	If !Empty(aCols[n][nPOSLUBRI])
		MsgStop(STR0218) //"Não é possível excluir esta linha, pois o abastecimento relacionado possui O.S. de Lubrificação terminada."
		Return .F.
	EndIf
EndIf

If !aCols[n][Len(aCols[n])]
	nCombDig -= If(ReadVar()=='M->TQQ_QUANT',M->TQQ_QUANT,aCols[n][nPOSQUANT])
	nLubDig  -= If(ReadVar()=='M->TPE_AJUSCO',M->TPE_AJUSCO,aCols[n][nPOSQUALU])
	If lChkLote
		nPosR	:= aScan(aRastro,{|x| x[8] == n })
		If nPosR > 0
			nPOSX := Ascan(aQtdRas,{|x| x[1]+x[2]+x[3] == aRastro[nPosR][1]+aRastro[nPosR][3]+aRastro[nPosR][2]})
     		If nPOSX > 0
     			aQtdRas[nPOSX][4] -= aCols[n][nPOSQUANT]
     		EndIf
	   EndIf
	EndIf
Else
	nCombDig += If(ReadVar()=='M->TQQ_QUANT',M->TQQ_QUANT,aCols[n][nPOSQUANT])
	nLubDig  += If(ReadVar()=='M->TPE_AJUSCO',M->TPE_AJUSCO,aCols[n][nPOSQUALU])
	If lChkLote
		nPosR	:= aScan(aRastro,{|x| x[8] == n })
		If nPosR > 0
			nPOSX := Ascan(aQtdRas,{|x| x[1]+x[2]+x[3] == aRastro[nPosR][1]+aRastro[nPosR][3]+aRastro[nPosR][2]})
     		If nPOSX > 0
     			aQtdRas[nPOSX][4] += aCols[n][nPOSQUANT]
     		EndIf
	   EndIf
	EndIf
EndIf

For nX := 1 to Len(aCols)
	If nX == n
		If aCols[nX][Len(aCols[nX])]
			nTotalTQN := nTotalTQN + aCols[nX][nPOSQUANT]
			aCols[nX][nPOSMARCA] := nTotalTQN
		EndIf
	Else
		If !aCols[nX][Len(aCols[nX])]
			nTotalTQN := nTotalTQN + aCols[nX][nPOSQUANT]
			aCols[nX][nPOSMARCA] := nTotalTQN
		EndIf
	EndIf
Next

oBrw1:oBrowse:Refresh()

nCombDif := nCombTot - nCombDig
nLubDif  := nLubInf  - nLubDig

oCombDig:Refresh()
oCombDif:Refresh()
oLubDig:Refresh()
oLubDif:Refresh()

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA656DAT³ Autor ³ Marcos Wagner Junior  ³ Data ³ 15/12/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Altera a data do abastecimento caso ainda nao foi digitado ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA656                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTA656DAT()

Local nI, lDigitado := .F.

If Len(oBrw1:aCols) == 1 .And. Inclui
	For nI := 1 to Len(aHeader)
		If nI <> nPOSDATAB .And. nI <> nPOSALMOX
			If !Empty(oBrw1:aCols[1][nI])
				lDigitado := .T.
			EndIf
		EndIf
	Next
	If !lDigitado
		oBrw1:aCols := BLANKGETD(aHEADER)
		oBrw1:aCols[1][nPOSDATAB] := dDataAbast
		oBrw1:oBrowse:Refresh()
	EndIf
EndIf

Return MNT656ENC(3)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT656CABO³ Autor ³ Marcos Wagner Junior  ³ Data ³ 15/12/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega o campo referente ao abastecimento anterior		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA656                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT656CABO(nPar, dDtAbas, cHoraAbas)

Local nTotalAnt, nRecSM0, i
Local aOldArea, aEmpFil := {}
Local cNAbast := ''
Local dDtAbasTQN	:= IIf(Empty(dDtAbas), CToD('  \  \   '), dDtAbas)
Local cHrAbTQN	:= IIf(Empty(cHoraAbas), '  :  ', cHoraAbas)

	If nPar == 2

		nCombAnt := 0

		dbSelectArea("TQJ")
		dbSetOrder(01)
		If dbSeek(xFilial("TQJ") + cPosto + cLoja + cTanque + cBomba)
			nCombAnt := TQJ->TQJ_CONINI
		EndIf

		If FWAliasInDic("TTV")

			If lMultEmp
				dbSelectArea("SM0")
				nRecSM0 := SM0->(Recno())
				dbGoTop()
				dbSetOrder(01)
				While SM0->(!Eof())
					If Ascan(aEMPFIL,{|x| x == SM0->M0_CODIGO}) == 0
						aAdd(aEMPFIL,SM0->M0_CODIGO)
					EndIf
					SM0->(dbSkip())
				End
				dbGoto(nRecSM0)
			Else
				aAdd(aEmpFil, SM0->M0_CODIGO)
			EndIf

			For i := 1 To Len(aEmpFil)

				cAliasQry := GetNextAlias()

				cQuery := " SELECT * "

				cQuery += " FROM " + IIf(lMultEmp, "TQN" + aEmpFil[i] + "0", RetSqlName("TQN"))
				cQuery += " WHERE TQN_POSTO || TQN_LOJA || TQN_NOTFIS = " + ValToSql(cPosto + cLoja + cFolha)
				cQuery += " AND D_E_L_E_T_<>'*' "

				If lMultEmp
					cQuery += " AND TQN_EMPORI = '" + cEmpAnt + "' AND TQN_FILORI = '" + cFilAnt + "'"
				EndIf

				cQuery += " ORDER BY TQN_DTABAS, TQN_HRABAS"

				cQuery := ChangeQuery(cQuery)

				dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

				While (cAliasQry)->(!EoF())

					If (dDtAbasTQN > SToD((cAliasQry)->TQN_DTABAS)) .Or. Empty(dDtAbasTQN)
						dDtAbasTQN := SToD((cAliasQry)->TQN_DTABAS)
					EndIf

					If (HToM(cHrAbTQn) > HToM((cAliasQry)->TQN_HRABAS)) .Or. cHrAbTQn == "  :  "
						cHrAbTQn := (cAliasQry)->TQN_HRABAS
					EndIf

					cNABAST += IIf(!Empty(cNAbast), ",","") + ValToSql((cAliasQry)->TQN_NABAST)

					dbSelectArea(cAliasQry)
					dbSkip()
				EndDo

				(cAliasQry)->(dbCloseArea())
			Next i

			If Inclui
				dDtAbasTQN := dDataAbast
				cHrAbTQn := cHrAb656
			EndIf

			nCombAnt := NGUltConBom(cPosto, cLoja, cTanque, cBomba, dDtAbasTQN, cHrAbTQn, IIf(!Empty(cNABAST), cNABAST,))

		Else

			dbSelectArea("TTA")
			dbSetOrder(02)

			aOldArea := GetArea()

			If dbSeek(xFilial("TTA") + cPosto + cLoja + cTanque + cBomba)
				While !EoF() .And. TTA->TTA_FILIAL == xFilial("TTA") .And. TTA->TTA_POSTO == cPosto .And. TTA->TTA_LOJA == cLoja;
						.And. TTA->TTA_TANQUE == cTanque .And. TTA->TTA_BOMBA == cBomba

					If DToS(TTA->TTA_DTABAS) + TTA->TTA_HRABAS <= DToS(dDataAbast) + cHrAb656

						nCombAnt := TTA->TTA_CONBOM - IIf(!Inclui, TTA->TTA_TOTCOM, 0)

						//Se foi quebrado o contador, entao pega o contador da bomba da folha anterior
						If nCombAnt < 0
							nCombAnt := nTotalAnt
							nCombAtu := IIf(nCombAtu==0 .Or. TTA->TTA_CONBOM < nCombAnt .And. !Inclui,TTA->TTA_CONBOM,nCombAtu) //Para
						Else
							nCombAtu := IIf(Inclui, nCombAtu, TTA->TTA_CONBOM)
						EndIf

						nTotalAnt := TTA->TTA_CONBOM
					EndIf

					dbSelectArea('TTA')
					dbSkip()
				EndDo
			EndIf

			RestArea(aOldArea)
		EndIf
	EndIf

	If Inclui .And. FunName() == "MNTA656" .And. !Empty(aCols)
		aCols[1, nPosMarca] := IIf(!Empty(aCols[1, nPosMarca]),aCols[1][nPOSMARCA],nCombAnt)
		oBrw1:oBrowse:Refresh()
	EndIf

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT656ENC ³ Autor ³ Marcos Wagner Junior  ³ Data ³ 05/12/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida os abastecimentos com relacao a data e hora da folha³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA656                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT656ENC(nPar)

Local i
Local cHora, dData
Local lAbastLote := .F. //Lote
Local lAferSaida := .F. //Aferição/Saída

If nPar == 1
	If M->TQN_DTABAS > dDataAbast
		MsgStop(STR0083,STR0037) //"Data do Abastecimento não pode ser maior que a data de encerramento da folha."###"ATENÇÃO"
		Return .F.
	EndIf
	If M->TQN_DTABAS < dDtQDAB
		MsgStop(STR0216,STR0037) //"Data do Abastecimento não pode ser menor que a data limite para digitação."###"ATENÇÃO"
		Return .F.
	EndIf
	dData := M->TQN_DTABAS
	cHora := oBrw1:aCols[n][nPOSHORAB]
ElseIf nPar == 2
	If oBrw1:aCols[n][nPOSDATAB] == dDataAbast .And. M->TQN_HRABAS > cHrAb656
		MsgStop(STR0084,STR0037) //"Hora do Abastecimento não pode ser maior que a hora de encerramento da folha."###"ATENÇÃO"
		Return .F.
	EndIf
	If oBrw1:aCols[n][nPOSDATAB] <= dDtQDAB .And. M->TQN_HRABAS > cHQDAB
		MsgStop(STR0084,STR0037) //"Hora do Abastecimento não pode ser maior que a hora limite para digitação."###"ATENÇÃO"
		Return .F.
	EndIf
	dData := oBrw1:aCols[n][nPOSDATAB]
	cHora := M->TQN_HRABAS
ElseIf nPar == 3
	If Len(oBrw1:aCols) > 0
		lDtEnc := .F.
		For i:= 1 to Len(oBrw1:aCols)
			If dDataAbast < oBrw1:aCols[i][nPOSDATAB] .And. !Empty(oBrw1:aCols[i][nPOSDATAB])
				lDtEnc := .T.
			EndIf
		Next i
		If lDtEnc
			MsgStop(STR0085,STR0037) //"Já existe abastecimento informado com data maior!"###"ATENÇÃO"
			Return .F.
		EndIf
	EndIf
	dData := dDataAbast
	cHora := cHrAb656
ElseIf nPar == 4
	If Len(oBrw1:aCols) > 0
		lHrEnc := .F.
		For i:= 1 to Len(oBrw1:aCols)
			If dDataAbast == oBrw1:aCols[i][nPOSDATAB] .And.;
				!Empty(oBrw1:aCols[i][nPOSDATAB]) .And.;
				cHrAb656 < oBrw1:aCols[i][nPOSHORAB]
				lHrEnc := .T.
			EndIf
		Next i
		If lHrEnc
			MsgStop(STR0086,STR0037) //"Já existe abastecimento informado com hora maior!"###"ATENÇÃO"
			Return .F.
		EndIf
	EndIf
	dData := dDataAbast
	cHora := cHrAb656
EndIf

If !Empty(cPosto) .And. !Empty(cLoja) .And. !Empty(cTanque) .And. ;
	!Empty(cBomba) .And. !Empty(dData) .And. !Empty(CHora)

	If nPar == 1 .OR. nPar == 2
		//--------------------------------------------------------------
		//Verifica os abastecimentos do mesmo Posto/Loja/Tanque/Bomba
		//--------------------------------------------------------------
		If !NGVALABAST(cPosto,cLoja,cTanque,cBomba,dData,CHora,.T.,.F.)
			Return .F.
		EndIf
	EndIf

	If Inclui

		Inclui := .F.

		//Verifica se há reporte de contador de abastecimento em lote após data
		If NGVDHBomba(cPosto,cLoja,cTanque,cBomba,dData,cHora,"'2'")
			lAbastLote := .T.
		End

		//Verifica se há reporte de contador de aferição/saída após data
		If NGVDHBomba(cPosto,cLoja,cTanque,cBomba,dData,cHora,"'3'")
			lAferSaida := .T.
		EndIf

		//Verifica se houve algum reporte após a data do abastecimento
		If lAbastLote .Or. lAferSaida
			// Verifica se existe tanto um abastecimento em lote quanto uma aferição/saída após a data do abastecimento
			If lAbastLote .And. lAferSaida
				ShowHelpDlg(STR0037,{STR0162},3,; //"Já existe um Abastecimento em Lote e Aferição(ões) de Bomba(s)/Saída(s) de Combustível com data/hora superior a informada."
										{STR0163},3) //"Exclua os Abastecimento em Lote e as Aferições/Saídas cadastradas com data/hora superior ou altere a data/hora deste abastecimento."
			//Verifica se há um abastecimento em lote após a data do abastecimento
			ElseIf lAbastLote
				ShowHelpDlg(STR0037,{STR0164},3,; //"Já existe um Abastecimento(s) em Lote de Combustível com data/hora superior a informada."
										{STR0165},3) //"Exclua os Abastecimento em Lote cadastrados com data/hora superior ou altere a data/hora deste abastecimento."
			//Se for aferição/saída
			ElseIf lAferSaida
				ShowHelpDlg(STR0037,{STR0166},3,; //"Já existe Aferição(ões) de Bomba(s)/Saída(s) de Combustível com data/hora superior a informada."
										{STR0167},3) //"Exclua as Aferições/Saídas cadastradas com data/hora superior ou altere a data/hora deste abastecimento."
			EndIf
			Inclui := .T.
			Return .F.
		EndIf

		Inclui := .T.
	EndIf

EndIf

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA656CAP³ Autor ³ Marcos Wagner Junior  ³ Data ³ 18/12/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega a capacidade maxima do tanque do veiculo           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA656                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTA656CAP()

	Local lComb   := .F.
	Local cOldEmp := cEmpAnt
	Local lRet    := .T.
	Local cPlaca  := If(ReadVar() == 'M->TQN_PLACA', M->TQN_PLACA, aCols[n][nPOSPLACA])

	If !Empty(cPlaca)
		DbSelectArea("ST9")
		DbSetOrder(14)
		If DbSeek(cPlaca)
			If Empty(cFilBens)
				cFilBens := ST9->T9_FILIAL
			EndIf
		EndIf
	EndIf

	cCodCom := NGSEEK('TQI',cPosto+cLoja+cTanque+cTTAComb,1,'TQI_CODCOM')

	If FunName() == "MNTA656"
		cFrota656 := aCols[n][nPOSFROTA]
	Else
		cFrota656 := aCols[n][nPOSFROTA]
	EndIf

	If MNT655TT8()	.And. !lTpLub //nao valida quando for somente Produto
		If lMultEmp
			aFilEmp := NGFILEMPRO(If(ReadVar()=='M->TQN_FROTA',M->TQN_FROTA,aCols[n][nPOSFROTA]))
			cEmpTTM := aFilEmp[1] //Empresa que o Bem esta cadastrado
			cFilTTM := aFilEmp[2] //Filial que o bem esta cadastrado
			If !Empty(cEmpTTM)
				NGPrepTBL({{"ST9",01},{"TT8",01}},cEmpTTM)
			EndIf
		EndIf

		lComb := MNT656VDTC(cCodCom) // Válida compatibilidade do tanque X bem.

		If !lComb
			MsgStop(STR0054)  //"Combustível do tanque do posto é incompatível com o combustível do bem."
			lRet := .F.
		EndIf

		If lMultEmp .And. !Empty(cEmpTTM) .And. !IsInCallStack("MNTA656")
			NGPrepTBL({{"ST9",01},{"TT8",01}},cOldEmp)
		EndIf

	EndIf

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA656FIL³ Autor ³ Marcos Wagner Junior  ³ Data ³ 20/12/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega a filial do bem                         	        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA656                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTA656FIL(cFrotaFIL,dDataFIL,cHoraFil,cPlacaBem)

Local cPlaca := ''
Default cPlacaBem := ''

If Empty(cPlacaBem)
	dbSelectArea("ST9")
	dbSetOrder(1)
	If dbSeek(cFiliST9+cFrotaFIL)
		cPLACA   := ST9->T9_PLACA
		cFIL     := ST9->T9_FILIAL
		cCCusto  := ST9->T9_CCUSTO
		cCentrab := ST9->T9_CENTRAB
	EndIf
Else
	dbSelectArea("ST9")
	dbSetOrder(14)
	If dbSeek(cPlacaBem)
		cPLACA   := ST9->T9_PLACA
		cFIL     := ST9->T9_FILIAL
		cCCusto  := ST9->T9_CCUSTO
		cCentrab := ST9->T9_CENTRAB
	EndIf
EndIf

aRetTPN := MNT655TPN(cFrotaFIL,dDataFIL,cHoraFil,cPLACA,xFilial("ST9"))

If !Empty(aRetTPN[1]) .And. !Empty(aRetTPN[2])
	cFIL     := aRetTPN[1]
	cCCusto  := aRetTPN[2]
	cCentrab := aRetTPN[3]
EndIf

If NGSX2MODO("TQN") == "E"
	cFil := ST9->T9_FILIAL
	If Empty(cFil) .And. !Empty(aRetTPN[1])
		cFil := aRetTPN[1]
	ElseIf Empty(cFil) .And. Empty(aRetTPN[1])
		cFil := xFilial("TQN")
	EndIf
EndIf

Return cFil
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MNT656FIL  ³ Autor ³Marcos Wagner Junior  ³ Data ³20/12/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Filtra os abastecimentos em lote.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA656 / UTILIZADO POR PONTOS DE ENTRADA                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT656FIL()

ENDFILBRW("TTA",aIndTTA)
cRetPar := BuildExpr("TTA",,cRetPar,.F.)

If !Empty(cRetPar)
   set filter to
   bFiltraBrw := {|| FilBrowse("TTA",@aIndTTA,@cRetPar) }
   Eval(bFiltraBrw)
EndIf

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³fPosObjet ³ Autor ³Denis Hyroshi de Souza ³ Data ³ 01/06/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Define posicionamento da getdados                           |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fPosObjet()

Local nIReAltu := 339
Local nPorcVert := 1 //% em relação a resolucao maxima

//Verifica resolução Vertical
If aSize[6] >= 934
	nPorcVert := 1
ElseIf aSize[6] >= 870
	nPorcVert := 0.93
ElseIf aSize[6] >= 774
	nPorcVert := 0.82
ElseIf aSize[6] >= 720
	nPorcVert := 0.77
ElseIf aSize[6] >= 678
	nPorcVert := 0.70 //678/934
ElseIf aSize[6] >= 620
	nPorcVert := 0.65
Else	//If aSize[6] >= 510
	nPorcVert := 0.54
EndIf

nIReAltu := 450 * nPorcVert //Altura

Return nIReAltu

Function MNT656AFE()
Local aArea := GetArea()
lPosto := .T.

dbSelectArea("TQL")
dbSetOrder(1)
NgCad01("TQL",Recno(),3)

RestArea(aArea)

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MNT656PAR ³ Autor ³Denis Hyroshi de Souza ³ Data ³ 01/06/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Tela de Parametros                                         |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT656PAR()

Local nSizeFil := If(FindFunction("FWSizeFilial"),FwSizeFilial(),Len(SM0->M0_CODFIL))

f656Param()

If pergunte(cPerg,.T.,STR0104) //"Data/hora limite para digitação de abastecimento"
	dbSelectArea("SX6")
	dbSetOrder(1)
	If (dbSeek(xFilial("SX6")+"MV_MNTQDAB") .or. dbSeek(Space(nSizeFil)+"MV_MNTQDAB")) .And. ;
			!Empty(dDtQDAB) .And. Alltrim(cHQDAB) <> ":" .And. !Empty(cHQDAB)
		RecLock("SX6",.F.)
		SX6->X6_CONTEUD := DtoC(MV_PAR01) + " " + MV_PAR02
		SX6->X6_CONTENG := DtoC(MV_PAR01) + " " + MV_PAR02
		SX6->X6_CONTSPA := DtoC(MV_PAR01) + " " + MV_PAR02
		SX6->(MsUnLock())
	EndIf
EndIf

dDtQDAB := MV_PAR01
cHQDAB := MV_PAR02

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} f656Param
Atualiza as variáveis e o SX1 com o valor do parâmetro MV_MNTQDAB no SX6

@author Wexlei Silveira
@since 29/03/2017
@return vazio
/*/
//-------------------------------------------------------------------
Static Function f656Param()

Local cParamAf := SuperGetMv("MV_MNTQDAB",.F.,"")

dbSelectArea("SX6")
dbSetOrder(01)
If dbSeek(xFilial("SX6") + "MV_MNTQDAB")
	#IFDEF SPANISH
		cParamAf := SX6->X6_CONTSPA
	#ELSE
		#IFDEF ENGLISH
			cParamAf := SX6->X6_CONTENG
		#ELSE
			cParamAf := SX6->X6_CONTEUD
		#ENDIF
	#ENDIF
EndIf

dbSelectArea("SX1")
dbSetOrder(01)
If !dbSeek(cPerg+"01")
   Reclock('SX1',.T.)
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "01"
   SX1->X1_VARIAVL := "mv_ch1"
   SX1->X1_PERGUNT := STR0102 //"Data ?"
   SX1->X1_TIPO    := "D"
   SX1->X1_TAMANHO := 8
   SX1->X1_DECIMAL := 0
   SX1->X1_GSC     := "G"
   SX1->X1_VALID   := "NaoVazio()"
   SX1->X1_VAR01   := "MV_PAR01"
   SX1->X1_CNT01   := SubStr(cParamAf,1,10)
   SX1->(MsUnLock())
Else
	RecLock('SX1',.F.)
	SX1->X1_CNT01   := SubStr(cParamAf,1,10)
	SX1->(MsUnLock())
EndIf
If !dbSeek(cPerg+"02")
   Reclock('SX1',.T.)
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "02"
   SX1->X1_VARIAVL := "mv_ch2"
   SX1->X1_PERGUNT := STR0103 //"Hora ?"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 5
   SX1->X1_DECIMAL := 0
   SX1->X1_GSC     := "G"
   SX1->X1_VALID   := "NaoVazio()"
   SX1->X1_VAR01   := "MV_PAR02"
   SX1->X1_PICTURE := "99:99"
   SX1->X1_CNT01   := SubStr(cParamAf,12,5)
   SX1->(MsUnLock())
Else
	RecLock('SX1',.F.)
	SX1->X1_CNT01   := SubStr(cParamAf,12,5)
	SX1->(MsUnLock())
EndIf

dDtQDAB := CToD(SubStr(cParamAf,1,10))
cHQDAB := SubStr(cParamAf,12,5)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³f656Change³ Autor ³ Marcos Wagner Junior  ³ Data ³20/12/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao chamada ao trocar a linha da aCols                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA990                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function f656Change()

Local aOldArea := GetArea()
Local nI 		:= oBrw1:nAt
Local cOldEmp := cEmpAnt
lNaoAlt656 := .T.
TIPOACOM := .F.

If ValType(nI) == 'N'
	If nI <= Len(aCols)
		If lMultEmp
			aFilEmp := NGFILEMPRO(aCols[nI][nPOSFROTA])
			cEmpTTM := aFilEmp[1] //Empresa que o Bem esta cadastrado
			If !Empty(cEmpTTM)
				NGPrepTBL({{"ST9",01},{"TPE",01}},cEmpTTM)
			EndIf
		EndIf
		dbSelectArea("ST9")
		dbSetOrder(16)
		If dbSeek(aCols[nI][nPOSFROTA])
			TIPOACOM := If(ST9->T9_TEMCONT = "S",.T.,.F.)
		EndIf
		If Altera
			If aScan(aOldCols,{|x| DtoS(x[nPOSDATAB])+x[nPOSHORAB]+x[nPOSFROTA] == DtoS(aCols[nI][nPOSDATAB])+aCols[nI][nPOSHORAB]+aCols[nI][nPOSFROTA] }) != 0
				lNaoAlt656 := .F.
			EndIf
		EndIf
		DbSelectArea("TPE")
		DbSetOrder(1)
		If DbSeek(xFilial("TPE")+aCols[nI][nPOSFROTA])
			TIPOACOM2 := .T.
		Else
			TIPOACOM2 := .F.
		EndIf
	Else
		lNaoAlt656 := .T.
	EndIf
Else
	If Altera
		lNaoAlt656 := .F.
	EndIf
EndIf

//Indica qual celula ficará com foco ao mudar de linha (posição 1 quando data não for o primeiro campo -específico)
/*oBrw1:OBROWSE:NCOLPOS := If(nPOSDATAB==1,2,1)
oBrw1:oBrowse:Refresh()
*/
RestArea(aOldArea)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MNT656TPLUB³ Autor ³ Evaldo Cevinscki Jr.  ³ Data ³ 12/01/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Checa se lancamento da folha eh somente de Produto           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT656TPLUB()
lTpLub := .F.

If nLanca == STR0018 //"Produto"
	lTpLub := .T.
	Return .F.
EndIf

Return Inclui
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MNTA656BLO³ Autor ³ Marcos Wagner Junior  ³ Data ³13/01/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Bloqueia Posto, Loja							                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA990                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MNTA656BLO()

If ExistBlock("MNTA6564")
	Return ExecBlock("MNTA6564",.F.,.F.)
EndIf

Return Inclui
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³NG656LOTCT³ Autor ³ Evaldo Cevinscki Jr.  ³ Data ³ 16/01/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida o campo TL_LOTECTL                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NG656LOTCT()
Return If(!Empty(M->TL_LOTECTL),NGVRASTSB8(aCols[n][nPOSLUBRI],aCols[n][nPOSALMOX],M->TL_LOTECTL,aCols[n][nPOSSUBLO]),.T.)
//---------------------------------------------------------------------
/*/{Protheus.doc} NG656ALM
Verifica se insumo no almoxarifado possui saldo positivo e testa se
existe insumo gravado com o local informado.

@author Evaldo Cevinscki Jr.
@since  16.01.09
@return .T.
/*/
//---------------------------------------------------------------------
Function NG656ALM(nITE)

Local nX		 := 0
Local nQtdLubr := 0
Local nCodigo		:= aSCAN(oBrw1:aHeader,{|x| Trim(Upper(x[2])) == "TT_CODIGO"}) //Pesquisa o valor do produto no aHeader.
Local nLubrif		:= aSCAN(oBrw1:aHeader,{|x| Trim(Upper(x[2])) == "TPE_AJUSCO"}) //Pesquisa o valor da Qtd de Lub. no aHeader.
Local nITEM	 := If(nITE <> NIL,nITE,n)
Local cLOCA	 := If(nITE <> NIL,aCols[nITEM][nPOSALMOX],M->TL_LOCAL)
Local cCodLubri := aCols[nITEM,nPOSLUBRI]

	For nX := 1 To Len(aCols) //Percorre o Acols.
		If cCodLubri == aCols[nX][nCodigo] //Verifica se o produto que está sendo incluso é o mesmo que contém no Acols.
			If !aCols[nX][Len(aCols[nX])] //E se a linha não estiver deletada.
				nQtdLubr += aCols[nX][nLubrif] //Atribui a quantidade de saldo para a variável que será passada como parâmetro para a função NGSALSB2().
			EndIf
		EndIf
	Next nX

	If cUsaInt3 == 'S' .And.  !Empty(cCodLubri) .And. !Empty(cLOCA)
		NGPROALM(aCols[nITEM][nPOSLUBRI],cLOCA,nITEM)//Verifica se existe o produto do SB2 com o local informado, se nao tiver cria o produto no al.
		If !lESTNEGA //Testa poder ter saldo negativo se retornar .T.(Prossegue e nao testa o saldo em estoque)se .F.(Testa se o Saldo esta negativo)
			If !NGSALSB2(aCols[nITEM][nPOSLUBRI],cLOCA,nQtdLubr,,,aCols[nITEM][nPOSDATAB])//Testa se o saldo esta negativo
				Return .F.
			EndIf
		EndIf
	EndIf

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³NG656NUMLO³ Autor ³ Evaldo Cevinscki Jr.  ³ Data ³ 16/01/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida o campo TL_NUMLOTE                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NG656NUMLO()
Return If(!Empty(M->TL_NUMLOTE),NGVRASTSB8(aCols[n][nPOSLUBRI],aCols[n][nPOSALMOX],aCols[n][nPOSLOTE],M->TL_NUMLOTE),.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³NG656LOCAL³ Autor ³ Evaldo Cevinscki Jr.  ³ Data ³ 16/01/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida o campo TL_LOCALIZ                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NG656LOCAL()
Return If(!Empty(M->TL_LOCALIZ),ExistCpo('SBE',aCols[n][nPOSALMOX]+M->TL_LOCALIZ),.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MNTA656TU ³ Autor ³ Evaldo Cevinscki Jr.  ³ Data ³ 19.01.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica campos obrigatorios                               ³±±
±±³          ³ Mesma funcionalidade da funcao MNTA415TU do MNTA415()      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lRETOR                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTA656TU(nN)

Local cMENSA    := Space(1)
Local lRETOR    := .T.
Local nININC    := If(nN = NIL,1,nN)
Local nVEZIN    := If(nN = NIL,Len(aCols),nN),xx
Local aINSALMOX := {}, aINSALRAST := {}, nF := 0,aLocFi := {}

For xx := nININC to nVEZIN
	If !aCOLS[xx][LEN(aCOLS[xx])] .And. !Empty(aCOLS[xx][nPOSLUBRI])

		If Empty(aCOLS[xx][nPOSQUALU]) .And. !Empty(aCols[xx][nPOSTRREP])
			cMENSA := STR0107+str(xx,3) //"'Qtde Lub.' nao informada no item  "
         Exit
      EndIf
      If Empty(aCOLS[xx][nPOSALMOX]) .And. !Empty(aCols[xx][nPOSTRREP])
	   	cMENSA := STR0110+str(xx,3) //"Almoxarifado nao informado no item  "
         Exit
     	EndIf

      If Empty(cMENSA) .And. nN <> nil .And. !Empty(aCols[xx][nPOSTRREP]) //Checagem na linha do acols
      	If !NG656ALM(xx)
         	Return .F.
       	EndIf
      EndIf

      //Alimenta a array para checar o saldo dos produtos de toda
      //a acols
      If Empty(cMENSA) .And. nN = nil
      	If cIntMntEst = "S" .And. !lESTNEGA
         	nPOS656 := Ascan(aINSALMOX,{|x| x[1]+x[2] == aCOLS[xx][nPOSLUBRI]+aCOLS[xx][nPOSALMOX]})
            If nPOS656 = 0
            	Aadd(aINSALMOX,{aCOLS[xx][nPOSLUBRI],aCOLS[xx][nPOSALMOX],aCOLS[xx][nPOSQUALU],aCOLS[xx][nPOSDATAB]})
            Else
            	aINSALMOX[nPOS656][3] += aCOLS[xx][nPOSQUALU]
            EndIf
       	EndIf
		EndIf

      If Empty(cMENSA)

            //Valida saldo(SB8) de controle de rastreabilidade por lote do produto
      	If cIntMntEst = "S" .And. Rastro(aCOLS[xx][nPOSLUBRI])

         	If Rastro(aCOLS[xx][nPOSLUBRI],"S") //Valida o sub-lote
            	If Empty(aCOLS[xx][nPOSSUBLO])
            		Help(" ",1,"NGATENCAO",,STR0111+Str(xx,3),3,1)  //"Numero do sub-lote não informado item "
            		Return .F.
	            Else
	            	If nN = nil
	            		nPOS656X := Ascan(aINSALRAST,{|x| x[1]+x[2]+x[3]+x[4] == aCOLS[xx][nPOSLUBRI]+aCOLS[xx][nPOSALMOX]+aCOLS[xx][nPOSLOTE]+aCOLS[xx][nPOSSUBLO]})
	            		If nPOS656X = 0
	            			Aadd(aINSALRAST,{aCOLS[xx][nPOSLUBRI],aCOLS[xx][nPOSALMOX],aCOLS[xx][nPOSLOTE],aCOLS[xx][nPOSSUBLO],aCOLS[xx][nPOSQUALU],aCOLS[xx][nPOSDATAB],"S"})
	            		Else
	            			aINSALRAST[nPOS656X][5] += aCOLS[xx][nPOSQUALU]
	            			aINSALRAST[nPOS656X][6] := Min(aINSALRAST[nPOS656X][6],aCOLS[xx][nPOSDATAB])
                    	EndIf
	             	Else
	             		DbSelectArea("SB8")
	             		DbSetOrder(02)
	             		If DbSeek(xFilial("SB8")+aCOLS[xx][nPOSSUBLO]+aCOLS[xx][nPOSLOTE]+aCOLS[xx][nPOSLUBRI]+aCOLS[xx][nPOSALMOX])
			            	nSaldoLote := SB8Saldo(.F.,!Empty(aCOLS[xx][nPOSLOTE]+aCOLS[xx][nPOSSUBLO]),NIL,NIL,NIL,NIL,NIL,aCOLS[xx][nPOSDATAB])
			            	If QtdComp(nSaldoLote) < QtdComp(aCOLS[xx][nPOSQUALU])
			            		cHelp := OemToAnsi(STR0112)+AllTrim(aCOLS[xx][nPOSLUBRI])+OemToAnsi(STR0113)+aCOLS[xx][nPOSALMOX]+OemToAnsi(STR0114); //"Produto "#" Local "#" Saldo Disponivel "
			            				 +Alltrim(Transform(nSaldoLote,PesqPictQt("B8_SALDO", 14)))+OemToAnsi(STR0115)+Alltrim(aCOLS[xx][nPOSLOTE]); //" Lote "
			            				 +OemToAnsi(STR0116)+Alltrim(aCOLS[xx][nPOSSUBLO]) //Sub-lote
			            				 Help(" ",1,"A240LOTENE",,cHelp,4,1)
			            				 Return .F.
			              	EndIf
			            Else
			               Help(" ",1,"NGATENCAO",,STR0117+Chr(13)+Chr(10)+; //"Numero do sub-lote não corresponde ao produto que foi "
			                    STR0118,3,1) //" informado. Digite um sub-lote correspondente."
		                   Return .F.
		                EndIf
		            EndIf
				EndIf
			Else//Valida o lote
            	If Empty(aCOLS[xx][nPOSLOTE])
            		Help(" ",1,"NGATENCAO",,STR0119+Str(xx,3),3,1)  //"Numero do lote não informado item "
            		Return .F.
	            Else
	            	If nN = nil
	            		nPOS656X := Ascan(aINSALRAST,{|x| x[1]+x[2]+x[3] == aCOLS[xx][nPOSLUBRI]+aCOLS[xx][nPOSALMOX]+aCOLS[xx][nPOSLOTE]})
	            		If nPOS656X = 0
	            			Aadd(aINSALRAST,{aCOLS[xx][nPOSLUBRI],aCOLS[xx][nPOSALMOX],aCOLS[xx][nPOSLOTE],aCOLS[xx][nPOSSUBLO],aCOLS[xx][nPOSQUALU],aCOLS[xx][nPOSDATAB],"L"})
	            		Else
	            			aINSALRAST[nPOS656X][5] += aCOLS[xx][nPOSQUALU]
	            			aINSALRAST[nPOS656X][6] := Min(aINSALRAST[nPOS656X][6],aCOLS[xx][nPOSDATAB])
                    	EndIf
					Else
						DbSelectArea("SB8")
						DbSetOrder(03)
						If DbSeek(xFilial("SB8")+aCOLS[xx][nPOSLUBRI]+aCOLS[xx][nPOSALMOX]+aCOLS[xx][nPOSLOTE])
							nSaldo := SaldoLote(aCOLS[xx][nPOSLUBRI],aCOLS[xx][nPOSALMOX],aCOLS[xx][nPOSLOTE],NIL,.F.,!Empty(aCOLS[xx][nPOSLOTE]+aCOLS[xx][nPOSSUBLO]),NIL,aCOLS[xx][nPOSDATAB])
							cHelp := OemToAnsi(STR0112)+AllTrim(aCOLS[xx][nPOSLUBRI])+OemToAnsi(STR0113)+aCOLS[xx][nPOSALMOX]+OemToAnsi(STR0114);//"Produto "#" Local "#" Saldo Disponivel "
									 +Alltrim(Transform(nSaldo,PesqPictQt("B8_SALDO", 14)))+OemToAnsi(STR0115)+Alltrim(aCOLS[xx][nPOSLOTE]) //" Lote "
			            	If QtdComp(nSaldo) < QtdComp(aCOLS[xx][nPOSQUALU])
			            		Help(" ",1,"A240LOTENE",,cHelp,4,1)
			            		Return .F.
			            	EndIf
			            Else
			            	Help(" ",1,"NGATENCAO",,STR0120+Chr(13)+Chr(10)+; //"Numero do lote não corresponde ao produto que foi "
  			               	STR0121,3,1)  //" informado. Digite um lote correspondente."
  			               	Return .F.
		              	EndIf
					EndIf
				EndIf
			EndIf
		EndIf
   	EndIf

      If Empty(cMENSA)
      	If nN <> nil
         	If cIntMntEst = "S"
            	If LOCALIZA(Trim(ACOLS[xx,nPOSLUBRI]))
               	//Valida a obrigatoriedade de informar o enderecamento fisico se o produto
                  //tem o controle
                  If Empty(ACOLS[xx,nPOSLOCAL]) .And. Empty(ACOLS[xx,nPOSNUMSE])
                  	Help(" ",1,"LOCALIZOBR")
                     Return .F.
                  ElseIf Empty(ACOLS[xx,nPOSLOCAL])
                  	Help(" ",1,"LOCALIZOBR")
                   	Return .F.
                  EndIf

                  //Verifica a obrigatoriedade da quantidade do insumo quando informado a serie
                  If !MtAvlNSer(ACOLS[xx,nPOSLUBRI],ACOLS[xx,nPOSNUMSE],ACOLS[xx,nPOSQUALU])
                  	Return .F.
                  EndIf

                  cLOC := aCols[xx][nPOSALMOX]  // Local/almoxarifado
                  cLOL := aCols[xx][nPOSLOCAL]  // Localizacao fisica
                  cCOD := aCols[xx][nPOSLUBRI]  // Codigo
                  cNUS := aCols[xx][nPOSNUMSE]  // Numero da serie
                  cSBL := aCols[xx][nPOSSUBLO]  // Numero do lote
                  nQTD := aCols[xx][nPOSQUALU]  // Quantidade
                  cLOT := aCols[xx][nPOSLOTE]  // lotectla

                  For nf := 1 To Len(acols)
                  	If nf <> nN
                     	If !aCOLS[nf][LEN(aCOLS[nf])]
                        	If aCols[nf][nPOSALMOX]+aCols[nf][nPOSLOCAL]+aCols[nf][nPOSLUBRI]+;
                           	aCols[nf][nPOSNUMSE]+aCols[nf][nPOSLOTE]+aCols[nf][nPOSSUBLO] = cLOC+cLOL+cCOD+cNUS+cLOT+cSBL
                              nQTD += aCols[nf][nPOSQUALU]
                         	EndIf
                      	EndIf
                   	EndIf
						Next nf

                  If (!Empty(cLOC) .Or. !Empty(cNUS)) .And.;
                  	QtdComp(SaldoSBF(cLOC,cLOL,cCOD,cNUS,cLOT,cSBL,.F.)) < QtdComp(nQTD)
                     Help(" ",1,"SALDOLOCLZ")
                     Return .F.
                  EndIf

					EndIf
				EndIf
    		Else
         	If cIntMntEst = "S"
            	cLOC := aCols[xx][nPOSALMOX]  // Local/almoxarifado
               cLOL := aCols[xx][nPOSLOCAL]  // Localizacao fisica
               cCOD := aCols[xx][nPOSLUBRI]  // Codigo
               cNUS := aCols[xx][nPOSNUMSE]  // Numero da serie
               cSBL := aCols[xx][nPOSSUBLO]  // Numero do lote
               nQTD := aCols[xx][nPOSQUALU]  // Quantidade
               cLOT := aCols[xx][nPOSLOTE]  // lotectla

               nPosLF := Ascan(aLocFi,{|x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6] == cLOC+cLOL+cCOD+cNUS+cLOT+cSBL})
               If nPosLF = 0
               		Aadd(aLocFi,{cLOC,cLOL,cCOD,cNUS,cLOT,cSBL,nQTD})
               Else
               		aLocFi[nPosLF,7] += nQTD
               EndIf
               EndIf
            EndIf
		EndIf
	EndIf
Next xx

If nN = nil .And. Empty(cMENSA)
//Valida estoque negativo
If Len(aINSALMOX) >  0
	For xx := 1 To Len(aINSALMOX)
		If cUsaInt3 == 'S'
			If !lESTNEGA
				If !NGSALSB2(aINSALMOX[xx][1],aINSALMOX[xx][2],aINSALMOX[xx][3],,,aINSALMOX[xx][4])
					Return .F.
				EndIf
			EndIf
		EndIf
	Next
EndIf

   //Checa Saldos por Lote
	If Len(aINSALRAST) > 0
   	For xx := 1 To Len(aINSALRAST)
      	If aINSALRAST[xx][7] = "S" //Sub-lote
         	DbSelectArea("SB8")
            DbSetOrder(02)
            If DbSeek(xFilial("SB8")+aINSALRAST[xx][4]+aINSALRAST[xx][3]+aINSALRAST[xx][1]+aINSALRAST[xx][2])
            	nSaldoLote := SB8Saldo(.F.,!Empty(aINSALRAST[xx][3]+aINSALRAST[xx][4]),NIL,NIL,NIL,NIL,NIL,aINSALRAST[xx][6])
   			   If QtdComp(nSaldoLote) < QtdComp(aINSALRAST[xx][5])
			      	cHelp := OemToAnsi(STR0112)+AllTrim(aINSALRAST[xx][1])+OemToAnsi(STR0113)+aINSALRAST[xx][2]+OemToAnsi(STR0114); //"Produto "#" Local "#" Saldo Disponivel "
			         	      +Alltrim(Transform(nSaldoLote,PesqPictQt("B8_SALDO", 14)))+OemToAnsi(STR0115)+Alltrim(aINSALRAST[xx][3]); //" Lote "
			           		   +OemToAnsi(STR0116)+Alltrim(aINSALRAST[xx][4]) //Sub-lote
 			       	Help(" ",1,"A240LOTENE",,cHelp,4,1)
			       	Return .F.
			    	EndIf
			 	Else
			   	Help(" ",1,"NGATENCAO",,STR0117+Chr(13)+Chr(10)+; //"Numero do sub-lote não corresponde ao produto que foi "
			      	   STR0118,3,1) //" informado. Digite um sub-lote correspondente."
		        	Return .F.
			 	EndIf
			Else //Lote
         	DbSelectArea("SB8")
            DbSetOrder(03)
            If DbSeek(xFilial("SB8")+aINSALRAST[xx][1]+aINSALRAST[xx][2]+aINSALRAST[xx][3])
            	nSaldo := SaldoLote(aINSALRAST[xx][1],aINSALRAST[xx][2],aINSALRAST[xx][3],NIL,.F.,!Empty(aINSALRAST[xx][3]+aINSALRAST[xx][4]),NIL,aINSALRAST[xx][6])
		        	cHelp  := OemToAnsi(STR0112)+AllTrim(aINSALRAST[xx][1])+OemToAnsi(STR0113)+aINSALRAST[xx][2]+OemToAnsi(STR0114);//"Produto "#" Local "#" Saldo Disponivel "
		         	         +Alltrim(Transform(nSaldo,PesqPictQt("B8_SALDO", 14)))+OemToAnsi(STR0115)+Alltrim(aINSALRAST[xx][3]) //" Lote "
			   	If QtdComp(nSaldo) < QtdComp(aINSALRAST[xx][5])
	   		   	Help(" ",1,"A240LOTENE",,cHelp,4,1)
			       	Return .F.
			    	EndIf
			 	Else
			   	Help(" ",1,"NGATENCAO",,STR0120+Chr(13)+Chr(10)+; //"Numero do lote não corresponde ao produto que foi "
  			      	  STR0121,3,1)  //" informado. Digite um lote correspondente."
		        	Return .F.
			 	EndIf
			EndIf
		Next
   EndIf
EndIf

If Len(aLocFi) > 0 .And. cIntMntEst = "S"
   For nf := 1 To Len(aLocFi)
      If LOCALIZA(Trim(aLocFi[nf,3]))

         //Valida a obrigatoriedade de informar o enderecamento fisico se o produto
         //tem o controle
      	If Empty(aLocFi[nf,2]) .And. Empty(aLocFi[nf,4])
         	Help(" ",1,"LOCALIZOBR")
            Return .F.
         ElseIf Empty(aLocFi[nf,2])
            Help(" ",1,"LOCALIZOBR")
            Return .F.
         EndIf

         //Verifica a obrigatoriedade da quantidade do insumo quando informado a serie
         If !MtAvlNSer(aLocFi[nf,3],aLocFi[nf,4],aLocFi[nf,7])
            Return .F.
         EndIf
         If (!Empty(aLocFi[nf,1]) .Or. !Empty(aLocFi[nf,4])) .And.;
            QtdComp(SaldoSBF(aLocFi[nf,1],aLocFi[nf,2],aLocFi[nf,3],aLocFi[nf,4],aLocFi[nf,5],aLocFi[nf,6],.F.)) < QtdComp(aLocFi[nf,7])
            Help(" ",1,"SALDOLOCLZ",,STR0061+" "+aLocFi[nf,3],5,1)
           Return .F.
         EndIf
      EndIf
   Next nf
EndIf

If !Empty(cMENSA)
   MsgInfo(cMENSA,STR0037)//'ATENCAO'
   lRETOR := .F.
EndIf

Return lRETOR
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MNT656CONC³ Autor ³ Evaldo Cevinscki Jr.  ³ Data ³ 21/01/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ X3_WHEN dos campos Quantidade, Motorista, Contador         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT656CONC()

Local aArea := GetArea()
Local cAliasQry
Local i, aEMPFIL := {}, nRecSM0
Local lConciliad := .T.

If FunName() == "MNTA656"
	If lMultEmp
		dbSelectArea("SM0")
		nRecSM0 := SM0->(Recno())
		dbGoTop()
		dbSetOrder(01)
		While SM0->(!Eof())
			If Ascan(aEMPFIL,{|x| x == SM0->M0_CODIGO}) == 0
				aAdd(aEMPFIL,SM0->M0_CODIGO)
			EndIf
			SM0->(dbSkip())
		End
		dbGoto(nRecSM0)
	Else
		aAdd(aEMPFIL,SM0->M0_CODIGO)
	EndIf
	For i:=1 to Len(aEMPFIL)
		cAliasQry := GetNextAlias()
		cQuery := " SELECT TQN.TQN_DTCON "
		If lMultEmp
			cQuery += " FROM " + "TQN"+aEMPFIL[i]+"0"
		Else
			cQuery += " FROM " + RetSqlName("TQN")
		EndIf
		cQuery += " TQN WHERE TQN.TQN_FROTA  = '"+aCols[n][nPOSFROTA]+"'"
		cQuery += " AND   TQN.TQN_DTABAS = '"+DTOS(aCols[n][nPOSDATAB])+"'"
		cQuery += " AND   TQN.TQN_HRABAS = '"+aCols[n][nPOSHORAB]+"'"
		cQuery += " AND   TQN.D_E_L_E_T_ <> '*' "

		If lMultEmp
			cQuery += " AND TQN.TQN_EMPORI = '"+cEmpAnt+"' AND TQN.TQN_FILORI = '"+cFilAnt+"'"
		EndIf
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
		dbGoTop()
		If !Empty((cAliasQry)->TQN_DTCON)
			lConciliad := .F.
		EndIf
		(cAliasQry)->(DbCloseArea())
	Next i
EndIf

RestArea(aArea)

Return lConciliad
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MNT656EXJG³ Autor ³ Marcos Wagner Junior  ³ Data ³ 28/01/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exclui abastecimentos gravados (Copia da funcao do MNTA655 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNT656EXJG(cCodBem, nI, dDtAbas, lCCivil, lDelSTP)

	Local lIncluiOld

	Default dDtAbas := aCols[nI, nPosDataB]
	Default lCCivil := .F.
	Default lDelSTP := .F.//Informado se for necessário excluir somente a STP do registro

	aRetTPN := NgFilTPN(cCodBem, dDtAbas,aCols[nI][nPOSHORAB])
	cFilTPN := IIf(Empty(cFilTPN := aRetTPN[1]), TQN->TQN_FILIAL, cFilTPN)

	dbSelectArea("TQN")
	dbSetOrder(01)
	If dbSeek(xFilial("TQN", cFilTPN) + cCodBem + DToS(dDtAbas) + aCols[nI, nPosHoraB])

		vVDadoE := { TQN->TQN_FROTA, TQN->TQN_DTABAS, TQN->TQN_HRABAS, TQN->TQN_NUMSEQ,;
						TQN->TQN_TANQUE, TQN->TQN_CODCOM, TQN->TQN_QUANT, TQN->TQN_POSTO,;
						TQN->TQN_LOJA, TQN->TQN_NOTFIS, TQN->TQN_CCUSTO, TQN->TQN_CNPJ }

		cFilTQF := MNT655FTQF(vVDadoE[2],vVDadoE[4],vVDadoE[7]) //Data / Numseq / Quantidade

		If !Empty(vVDadoE[4]) .And. !lDelSTP

			cUM		  := NGSEEK('TQM', vVDadoE[6], 1, 'TQM->TQM_UM', cFilTQF)
			cComb	  := NGSEEK('TQI', vVDadoE[8] + vVDadoE[9] + vVDadoE[5] + vVDadoE[6], 1,'TQI->TQI_PRODUT', cFilTQF)
			cDocumSD3 := NGSEEK('SD3', vVDadoE[4] + 'E0', 4,'SD3->D3_DOC', cFilTQF)

			lIncluiOld	:= Inclui
			Inclui		:= .T.   //Para validar a A241QTDGRA()

			If cConEst == "S"
				NgMovEstoque('PRO',vVDadoE[5],cComb,vVDadoE[4],cUM,vVDadoE[7],vVDadoE[2],cDocumSD3/*vVDadoE[10]*/,vVDadoE[11],cFilTQF,TQN->TQN_FROTA)
			EndIf

			//Ponto de Entrada para altecoes finais no SD3
			If ExistBlock("MNT655D3CC")
				ExecBlock("MNT655D3CC", .F. , .F. , {'DE0', TQN->TQN_FROTA, vVDadoE[11], cFilTQF })
			EndIf

			Inclui := lIncluiOld //Para validar a A241QTDGRA()

		EndIf

		//Referentes ao primeiro contador (aARALTC e aARABEM são usados na função MNTA875ADEL e não devem ser declarados aqui)
		aARALTC :=  {'STP','STP->TP_FILIAL','STP->TP_CODBEM',;
						'STP->TP_DTLEITU','STP->TP_HORA','STP->TP_POSCONT',;
						'STP->TP_ACUMCON','STP->TP_VARDIA','STP->TP_VIRACON'}

		aARABEM := {'ST9','ST9->T9_POSCONT', 'ST9->T9_CONTACU',;
						'ST9->T9_DTULTAC', 'ST9->T9_VARDIA'}

		dbSelectArea(aARALTC[1])
		dbsetorder(5)
		If dbSeek(xFilial(aARALTC[1],cFilTPN) + vVDadoE[1] + DToS(vVDadoE[2]) + vVDadoE[3])

			nRECNSTP := Recno()
			lULTIMOP := .T.
			nACUMFIP := 0
			nCONTAFP := 0
			nVARDIFP := 0
			dDTACUFP := Ctod('  /  /  ')
			cHRACU   := "  :  "

			dbSelectArea(aARALTC[1])
			dbSkip(-1)

			If !Eof() .And. !Bof() .And. &(aARALTC[2]) = xFilial(aARALTC[1],cFilTPN) .And.;
					&(aARALTC[3]) = vVDadoE[1]
				nACUMFIP := &(aARALTC[7])
				dDTACUFP := &(aARALTC[4])
				nCONTAFP := &(aARALTC[6])
				nVARDIFP := &(aARALTC[8])
				cHRACU	:= &(aARALTC[5])
			EndIf
			dbGoTo(nRECNSTP)

			nACUMDEL := stp->tp_acumcon

			dbSelectArea(aARALTC[1])

			RecLock(aARALTC[1], .F.)
			dbDelete()
			MsUnlock()

			MNTA875ADEL(vVDadoE[1],vVDadoE[2],vVDadoE[3],1,cFilTPN,cFilTPN)//Atualiza os filhos do lançamento

			If ExistBlock("NGUTIL4C")
				ExecBlock("NGUTIL4C", .F., .F., {vVDadoE[1], dDTACUFP, cHRACU, nCONTAFP, nACUMFIP})
			EndIf
		EndIf

		//Referentes ao segundo contador
		If !lCCivil .And. lSegCont
			dbSelectArea("TPE")
			dbSetOrder(1)
			If DbSeek(If(NGSX2MODO("TPE")="E",cFilTPN,xFilial("TPE"))+vVDadoE[1])

				aARALTC := { 'TPP','TPP->TPP_FILIAL', 'TPP->TPP_CODBEM',;
								'TPP->TPP_DTLEIT', 'TPP->TPP_HORA', 'TPP->TPP_POSCON',;
								'TPP->TPP_ACUMCO', 'TPP->TPP_VARDIA', 'TPP->TPP_VIRACO'}

				aARABEM := {'TPE', 'TPE->TPE_POSCON', 'TPE->TPE_CONTAC',;
								'TPE->TPE_DTULTA', 'TPE->TPE_VARDIA'}

				dbSelectArea(aARALTC[1])
				dbSetOrder(5)
				If dbSeek(xFilial(aARALTC[1], cFilTPN) + vVDadoE[1] + DToS(vVDadoE[2]) + vVDadoE[3])

					nRECNSTP := Recno()
					lULTIMOP := .T.
					nACUMFIP := 0
					nCONTAFP := 0
					nVARDIFP := 0
					dDTACUFP := Ctod('  /  /  ')
					cHRACU   := "  :  "

					dbSelectArea(aARALTC[1])
					dbSkip(-1)

					If !Eof() .And. !Bof() .And. &(aARALTC[2]) = xFilial(aARALTC[1],cFilTPN) .And.;
							&(aARALTC[3]) = vVDadoE[1]
						nACUMFIP := &(aARALTC[7])
						dDTACUFP := &(aARALTC[4])
						nCONTAFP := &(aARALTC[6])
						nVARDIFP := &(aARALTC[8])
						cHRACU	:= &(aARALTC[5])
					EndIf

					dbGoTo(nRECNSTP)

					nACUMDEL := TPP->TPP_ACUMCO

					dbSelectArea(aARALTC[1])

					RecLock(aARALTC[1],.F.)
					dbdelete()
					MsUnlock()

					MNTA875ADEL(vVDadoE[1],vVDadoE[2],vVDadoE[3],2,cFilTPN,cFilTPN)//Atualiza os filhos do lançamento

					If ExistBlock("NGUTIL4C")
						ExecBlock("NGUTIL4C",.F.,.F.,{vVDadoE[1],dDTACUFP,cHRACU,nCONTAFP,nACUMFIP})
					EndIf
				EndIf
			EndIf
		EndIf

		//----------------------------------------
		//Deleta historico do contador da Bomba
		//----------------------------------------
		If !lDelSTP
			NGDelTTVAba(TQN->TQN_NABAST)

			If !lCCivil
				aAdd(aGravaLog, {SubStr(cUsuario, 7, 15), DToC(dDATABASE), Time(), "EXCLUSAO", AllTrim(Str(Recno())), TQN->TQN_NOTFIS,;
				                 TQN->TQN_FILIAL, SM0->M0_CODIGO })
			EndIf

			dbSelectArea("TQN")

			TQN->(RecLock("TQN", .F.))
			TQN->(dbDelete())
			TQN->(MsUnlock())
		EndIf

	EndIf

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MNT656AFER³ Autor ³Denis Hyroshi de Souza ³ Data ³ 01/06/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ1ÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Abre tela para informar registro de afericao               |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNT656AFER(nOpcx)
Local cKEY2,nYY, oDlg, oGet1, nX, nY
Local nOpcTLW := 0
Local aOldHea := aClone(aHeader)
Local aOldCol := aClone(aCols)
Local cKEY
Local nPosReg, nOldReg
Local nOldTTH := 0

Private nPCodCom := aSCAN(aHeadTTH,{|x| Trim(Upper(x[2])) == "TTH_CODCOM"})
Private nPMotivo := aSCAN(aHeadTTH,{|x| Trim(Upper(x[2])) == IIF(lTemTTX,"TTH_MOTIV2","TTH_MOTIVO")})
Private nDesMoti := aSCAN(aHeadTTH,{|x| Trim(Upper(x[2])) == "TTH_DESCRI"})
Private nPQuant  := aSCAN(aHeadTTH,{|x| Trim(Upper(x[2])) == "TTH_QUANT"})
Private nPMatric := aSCAN(aHeadTTH,{|x| Trim(Upper(x[2])) == "TTH_MATRIC"})

Private M->TTH_TIPO   := "1"
Private M->TTH_POSTO  := cPosto
Private M->TTH_LOJA   := cLoja
Private M->TTH_TANQUE := cTanque
Private M->TTH_BOMBA  := cBomba
Private M->TTH_MOTIVO := "5"
Private aColsSaid := {}

If Len(aHeadTTH) == 0
	MsgStop(STR0134) //"Não foram encontrados campos na tabela TTH"
	Return .F.
EndIf

nOldTTH := 0
For nX := 1 To Len(aAferTTH)
	If !aAferTTH[nX][Len(aAferTTH[nX])]
		nOldTTH += aAferTTH[nX,nPQuant]
	EndIf
Next nX

aHeader := aClone(aHeadTTH)
cVldTemp := Alltrim(aHeader[nPDtAbas][06])
aHeader[nPDtAbas][06] := cVldTemp+If(!Empty(cVldTemp)," .And. ","")+"Val656DTHR(M->TTH_DTABAS,1,.F.)"
cVldTemp := Alltrim(aHeader[nPHrAbas][06])
aHeader[nPHrAbas][06] := cVldTemp+If(!Empty(cVldTemp)," .And. ","")+"Val656DTHR(M->TTH_HRABAS,2,.F.)"
aCols  := {}
n := 1

If Len(aAferTTH) == 0
	aCols := BLANKGETD(aHeader)
Else
	aCols := aClone(aAferTTH)
EndIf

DEFINE MSDIALOG oDlg TITLE STR0135 From 0,0 To 420,620 OF oMainWnd PIXEL //"Registro de saída de combustível na bomba"
	oPnlPai := TPanel():New(00,00,,oDlg,,,,,,620,420,.F.,.F.)
			   oPnlPai:Align := CONTROL_ALIGN_ALLCLIENT
	@ 0.5 ,.8 SAY OemToAnsi(STR0008) Of oPnlPai//"Posto"
	@ 0.5 ,5  MSGET M->TTH_POSTO SIZE 25,10 WHEN .F.Of oPnlPai
	@ 0.5 ,10 SAY OemToAnsi(STR0009) Of oPnlPai//"Loja"
	@ 0.5 ,14 MSGET M->TTH_LOJA SIZE 20,10 WHEN .F.Of oPnlPai
	@ 0.5 ,18 SAY OemToAnsi(STR0136) Of oPnlPai//"Nome Posto"
	@ 0.5 ,24 MSGET Posicione("SA2",1,xFilial("SA2")+M->TTH_POSTO+M->TTH_LOJA,"A2_NOME") SIZE 100,10 WHEN .F. Of oPnlPai

	@ 1.7 ,.8 SAY OemToAnsi(STR0010) Of oPnlPai//"Tanque"
	@ 1.7 ,5  MSGET M->TTH_TANQUE SIZE 20,10  WHEN .F. Of oPnlPai
	@ 1.7 ,10 SAY OemToAnsi(STR0011) Of oPnlPai//"Bomba"
	@ 1.7 ,14 MSGET M->TTH_BOMBA SIZE 20,10 WHEN .F. Of oPnlPai

	dbSelectArea("TTH")
	oBrwSaid := MsNewGetDados():New(35,5,195,310,nOpcx,"MNTTHLINOK","MNTTHALLOK","",,,2000,'AllwaysTrue()','','',oDlg,aHeader,aCols)
	oBrwSaid:oBrowse:bChange := { || fSaiChange() }
	oBrwSaid:oBrowse:Refresh()
	aColsSaid:= aClone(oBrwSaid:aCols)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcTLW:=1,if(oBrwSaid:TudoOk(),oDlg:End(),nOpcTLW := 0)},{||oDlg:End(),nOpcTLW := 0}) CENTERED

If nOpcTLW == 1
	aTemp := {}
	nDigTTH := 0
	For nX := 1 To Len(oBrwSaid:aCols)
		If !oBrwSaid:aCols[nX][Len(oBrwSaid:aCols[nX])]
			aAdd(aTemp , aClone(oBrwSaid:aCols[nX]))
			nDigTTH += oBrwSaid:aCols[nX,nPQuant]
		EndIf
	Next nX

	aAferTTH := aClone(aTemp)

	//Ordenando por data+hora devolucao
	aSort(aAferTTH , , , { |x,y| DTOS(x[nPDtAbas]) + x[nPHrAbas] < DTOS(y[nPDtAbas]) + y[nPHrAbas] })

	nCombDig -= nOldTTH
	nCombDig += nDigTTH
	nCombDif := nCombTot - nCombDig
EndIf

aHeader := aClone(aOldHea)
aCols := aClone(aOldCol)
n := 1

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTTHALLOK ³ Autor ³ Denis Hyroshi de Souza³ Data ³ 15/01/09³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida confirmacao da tela de Devolucao Parcial            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTTHALLOK()
Local nX
Local cMsg := STR0137 //"A quantidade utilizada na aferição não pode ser maior que o total informado."
Local nTotalDig := 0
Local dDtUlMes := SuperGetMv("MV_ULMES", .F., "")

If Empty(dDtUlMes)
	dDtUlmes := CtoD("  /  /    ")
EndIf

//Tratamento adicionado para considerar da data de fechamento do estoque.
For nX := 1 To Len(oBrwSaid:aCols)
	If oBrwSaid:aCols[nX][nPDtAbas] <= dDtUlMes
		MsgStop(STR0180,STR0037) //"Data de abastecimento não pode ser menor ou igual a data do fechamento de estoque."###"ATENÇÃO"
		Return .F.
	EndIf
Next nX

For nX := 1 To Len(oBrwSaid:aCols)
	If !oBrwSaid:aCols[nX][Len(oBrwSaid:aCols[nX])]
		nTotalDig += oBrwSaid:aCols[nX][nPQuant]
	EndIf
Next nX

If nTotalDig > nCombTot
	HELP(" ",1,STR0138,STR0138,Alltrim(Memoline(cMsg,43,1))+CHR(13)+CHR(10)+Memoline(cMsg,43,2),3,4) //"ATENCAO"###"ATENCAO"
	Return .F.
EndIf
Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTTHLINOK³ Autor ³ Denis Hyroshi de Souza³ Data ³ 15/01/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida confirmacao da linha de Devolucao Parcial           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTTHLINOK()

Local nX,nInd ,nAc := oBrwSaid:nAt
Local cMsg := STR0139 //"Já existe registro com a mesma Data/Hora Aferição."
Local lTemAfer := .F.
Local dDtUlMes := SuperGetMv("MV_ULMES", .F., "")	//Data fechamento do estoque
Private lAfericao := If(SuperGetMv("MV_NGMNTAF",.F.,"2") == "1",.T.,.F.)//Verifica parametro que indica se deve validar com afericao

If Empty(dDtUlMes)
	dDtUlMes := CtoD("  /  /    ")
EndIf

If oBrwSaid:aCols[nAc][Len(oBrwSaid:aCols[nAc])]
	Return .T.
EndIf

For nX := 1 To Len(oBrwSaid:aCols)
	If !oBrwSaid:aCols[nX][Len(oBrwSaid:aCols[nX])] .And. nX <> n
		If oBrwSaid:aCols[nAc][nPDtAbas] == oBrwSaid:aCols[nX][nPDtAbas] .And. oBrwSaid:aCols[nAc][nPHrAbas] == oBrwSaid:aCols[nX][nPHrAbas]
			HELP(" ",1,STR0138,STR0138,Alltrim(Memoline(cMsg,40,1))+CHR(13)+CHR(10)+Memoline(cMsg,40,2),3,4) //"ATENCAO"###"ATENCAO"
			Return .F.
		EndIf
	EndIf
Next nX

If Empty(oBrwSaid:aCols[nAc][nPDtAbas])
	HELP(" ",1,STR0138,STR0138,STR0140,3,4) //"ATENCAO"###"ATENCAO"###"O campo Data é obrigatório."
	Return .F.
EndIf

If Empty(oBrwSaid:aCols[nAc][nPHrAbas]) .or. Alltrim(oBrwSaid:aCols[nAc][nPHrAbas]) == ":"
	HELP(" ",1,STR0138,STR0138,STR0141,3,4) //"ATENCAO"###"ATENCAO"###"O campo Hora é obrigatório."
	Return .F.
EndIf

If Empty(oBrwSaid:aCols[nAc][nPCodCom])
	HELP(" ",1,STR0138,STR0138,STR0142,3,4) //"ATENCAO"###"ATENCAO"###"O campo Combustivel é obrigatório."
	Return .F.
EndIf

If Empty(oBrwSaid:aCols[nAc][nPQuant])
	HELP(" ",1,STR0138,STR0138,STR0143,3,4) //"ATENCAO"###"ATENCAO"###"O campo Quantidade é obrigatório."
	Return .F.
EndIf

If Empty(oBrwSaid:aCols[nAc][nPMotivo])
	HELP(" ",1,STR0138,STR0138,STR0144,3,4) //"ATENCAO"###"ATENCAO"###"O campo Motivo é obrigatório."
	Return .F.
EndIf

If Empty(oBrwSaid:aCols[nAc][nPMatric])
	HELP(" ",1,STR0138,STR0138,STR0145,3,4) //"ATENCAO"###"ATENCAO"###"O campo Matricula é obrigatório."
	Return .F.
EndIf

If oBrwSaid:aCols[nAc][nPDtAbas] > dDataAbast
	MsgStop(STR0146,STR0037) //"Data da Aferição não pode ser maior que a data de encerramento da folha."###"ATENÇÃO"
	Return .F.
EndIf
If oBrwSaid:aCols[nAc][nPDtAbas] == dDataAbast .And. oBrwSaid:aCols[nAc][nPHrAbas] > cHrAb656
	MsgStop(STR0147,STR0037) //"Hora da Aferição não pode ser maior que a hora de encerramento da folha."###"ATENÇÃO"
	Return .F.
EndIf

//Tratamento adicionado para considerar da data de fechamento do estoque.
If oBrwSaid:aCols[nAc][nPDtAbas] <= dDtUlMes
	MsgStop(STR0180,STR0037) //"Data de abastecimento não pode ser menor ou igual a data do fechamento de estoque."###"ATENÇÃO"
	Return .F.
EndIf

If lAfericao .And. Inclui .And. nLanca <> STR0018 //Verificar se o Tipo Lançamento é diferente de Produto
	//Verifica a aferição da bomba
	dbSelectArea("TQL")
	dbSetOrder(1)
	If dbSeek(xFilial("TQL")+M->TTH_POSTO+M->TTH_LOJA+M->TTH_TANQUE+M->TTH_BOMBA+DTOS(oBrwSaid:aCols[nAc][nPDtAbas]))
		While !Eof() .And. ;
			TQL->TQL_FILIAL+TQL->TQL_POSTO+TQL->TQL_LOJA+TQL->TQL_TANQUE+TQL->TQL_BOMBA+DTOS(TQL->TQL_DTCOLE) == xFilial("TQL")+M->TTH_POSTO+M->TQL_LOJA+M->TTH_TANQUE+M->TTH_BOMBA+DTOS(oBrwSaid:aCols[nAc][nPDtAbas])
			If aCols[nAc][nPHrAbas] > TQL->TQL_HRINIC .And. Empty(TQL->TQL_HRFIM)
				lTemAfer := .T.
			Elseif oBrwSaid:aCols[nAc][nPHrAbas] > TQL->TQL_HRINIC .And. !Empty(TQL->TQL_HRFIM) .And. oBrwSaid:aColsoBrwSaid:aCols[nAc][nPHrAbas] < TQL->TQL_HRFIM
				lTemAfer := .T.
			EndIf
			TQL->(dbSkip())
		End
	EndIf

	If !lTemAfer
		ShowHelpDlg(STR0138,{STR0154},2,{STR0155},2)//"ATENCAO"###"Tanque/Bomba não possui aferição para data do abastecimento."###"Inclua uma aferição para a mesma data e com hora infeior ao abastecimento ou selecione um Tanque/Bomba aferido."
		Return .F.
	EndIf
EndIf

lUpdaCols := .F.
If !oBrwSaid:aCols[nAc,Len(oBrwSaid:aCols[nAc])] .And. Type("aColsSaid") == "A"
	If Len(oBrwSaid:aCols) >= nAc .And. Len(aColsSaid) >= nAc
		lUpdaCols := .F.
		For nInd := 1 To Len(oBrwSaid:aCols[nAc])
			If oBrwSaid:aCols[nAc,nInd] <> aColsSaid[nAc,nInd]
				lUpdaCols := .T.
				Exit
			EndIf
		Next nInd
	Else
		lUpdaCols := .T.
	EndIf
EndIf
If lUpdaCols
	If !Empty(cHQDAB)
		If DtoS(oBrwSaid:aCols[nAc][nPDtAbas])+oBrwSaid:aCols[nAc][nPHrAbas] <  DtoS(dDtQDAB)+cHQDAB
			ApMsgStop(STR0090+; //"Nenhuma movimentação de abastecimento poderá ser processada antes da data/hora: "
						DtoC(dDtQDAB) + " " + cHQDAB + ".",STR0037) //"ATENÇÃO"
			Return .F.
		EndIf
	Else
		If oBrwSaid:aCols[nAc][nPDtAbas] <  dDtQDAB
			ApMsgStop(STR0091+; //"Nenhuma movimentação de abastecimento poderá ser processada antes da data: "
						DtoC(dDtQDAB)+".",STR0037) //"ATENÇÃO"
			Return .F.
		EndIf
	EndIf
EndIf

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MNT656QV  ³ Autor ³ Evaldo Cevinscki Jr.  ³ Data ³ 03/06/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Checa se houve quebra/virada de contador e permite lancamen³±±
±±³          ³ to com contador menor que anterior                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT656QV(cFrt,cDtAba,cHrAba)

Local lRetQV := .F.
Local aArea := GetArea()
cFil := MNTA656FIL(cFrt,StoD(cDtAba),cHrAba)

DbSelectArea("STP")
DbSetOrder(5)
DbSeek(xFilial("STP",cFil)+cFrt+cDtAba+cHrAba,.T.)
If !Found()
	DbSkip(-1)
	If !Eof() .And. !Bof() .And. STP->TP_FILIAL = xFilial("STP",cFil) .And.;
		STP->TP_CODBEM == cFrt
		If STP->TP_TIPOLAN $ "QV"
			lRetQV := .T.
		EndIf
	EndIf
Else
	lRetQV := .T.
EndIf
RestArea(aArea)

Return lRetQV
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MNTA656ATU³ Autor ³Vitor Emanuel Batista  ³ Data ³02/09/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz alteracoes no dicionario                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNTA656ATU()

If lMultEmp
	dbSelectArea("SX3")
	dbSetOrder(2)
	If dbSeek("TQN_PLACA")
		If SX3->X3_F3 <> "TTMFIP"
			RecLock("SX3",.F.)
			SX3->X3_F3 := "TTMFIP"
		   SX3->(MsUnlock())
		EndIf
	EndIf
	If dbSeek("TQN_FROTA")
		If SX3->X3_F3 <> "TTMFIV"
			RecLock("SX3",.F.)
			SX3->X3_F3 := "TTMFIV"
		   SX3->(MsUnlock())
		EndIf
	EndIf
	If dbSeek("TQN_DESFRO")
		If SX3->X3_RELACAO <> "MNT655DESF()"
			RecLock("SX3",.F.)
			SX3->X3_RELACAO := "MNT655DESF()"
			SX3->(MsUnlock())
		EndIf
	EndIf
EndIf

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("TQN_HODOM")
	If At("MNT656CONC()",SX3->X3_WHEN) == 0
		If Empty(SX3->X3_WHEN)
			cAltDicSX3 := "MNT656CONC()"
		Else
			cAltDicSX3 := AllTrim(SX3->X3_WHEN)+" .And. MNT656CONC()"
		EndIf
		RecLock("SX3")
		SX3->X3_WHEN := cAltDicSX3
		SX3->(MsUnlock())
	EndIf
EndIf

If dbSeek("TQQ_QUANT")
	If At("MNT656CONC()",SX3->X3_WHEN) == 0
		If Empty(SX3->X3_WHEN)
			cAltDicSX3 := "MNT656CONC()"
		Else
			cAltDicSX3 := AllTrim(SX3->X3_WHEN)+" .And. MNT656CONC()"
		EndIf
		RecLock("SX3")
		SX3->X3_WHEN := cAltDicSX3
		SX3->(MsUnlock())
	EndIf
EndIf

If dbSeek("TQN_CODMOT")
	If At("MNT656CONC()",SX3->X3_WHEN) == 0
		If Empty(SX3->X3_WHEN)
			cAltDicSX3 := "MNT656CONC()"
		Else
			cAltDicSX3 := AllTrim(SX3->X3_WHEN)+" .And. MNT656CONC()"
		EndIf
		RecLock("SX3")
		SX3->X3_WHEN := cAltDicSX3
		SX3->(MsUnlock())
	EndIf
EndIf

If dbSeek("TQN_DTABAS")
	If At("lNaoAlt656",SX3->X3_WHEN) == 0
		If Empty(SX3->X3_WHEN)
			cAltDicSX3 := "lNaoAlt656"
		Else
			cAltDicSX3 := AllTrim(SX3->X3_WHEN)+" .And. lNaoAlt656"
		EndIf
		RecLock("SX3")
		SX3->X3_WHEN := cAltDicSX3
		SX3->(MsUnlock())
	EndIf
EndIf

If dbSeek("TQN_HRABAS")
	If SX3->X3_WHEN != "lPrev .And. lNaoAlt656"
		RecLock("SX3")
		SX3->X3_WHEN := "lPrev .And. lNaoAlt656"
		SX3->(MsUnlock())
	EndIf
EndIf

If dbSeek("TQN_FROTA")
	If At("lNaoAlt656",SX3->X3_WHEN) == 0
		If Empty(SX3->X3_WHEN)
			cAltDicSX3 := "lNaoAlt656"
		Else
			cAltDicSX3 := AllTrim(SX3->X3_WHEN)+" .And. lNaoAlt656"
		EndIf
		RecLock("SX3")
		SX3->X3_WHEN := cAltDicSX3
		SX3->(MsUnlock())
	EndIf
EndIf

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MNT656GAT ³ Autor ³ Marcos Wagner Junior  ³ Data ³02/09/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz alteracoes no dicionario                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT656GAT()

If lTemTTX
	aCols[n][nDesMoti] := NGSEEK('TTX',M->TTH_MOTIV2,1,'TTX->TTX_DESCRI')
EndIf

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MNA656EXIST³ Autor ³Heverson Vitoreti      ³ Data ³ 15/02/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Validacao da Frota                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA656                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MNT656EXIST()

Local lATIVO := .F.

If Empty(cFilBens)
	cFilBens := cFiliST9
EndIf
If FunName() == "MNTA656"
	cFrota655 := If(ReadVar() == 'M->TQN_FROTA', M->TQN_FROTA, aCols[n][nPOSFROTA])
	dbSelectArea("ST9")
	dbSetOrder(1)
	dbSeek(cFilBens + cFrota655)
	cPlaca655 := ST9->T9_PLACA
	cFILBEM	:= ST9->T9_FILIAL
ElseIf FunName() == "MNTA655"
	cFrota655 := M->TQN_FROTA
	cPlaca655 := M->TQN_PLACA
Else
	cFrota655 := If(ReadVar()=='M->TQN_FROTA',M->TQN_FROTA,aCols[n][nPOSFROTA])
	dbSelectArea("ST9")
	dbSetOrder(16)
	dbSeek(cFrota655)
	cPlaca655 := ST9->T9_PLACA
EndIf

MNTA655TRO("DA4",cModoDA4,.T.,.T.)
MNTA655TRO("ST9",cModoST9,.T.,.T.)
MNTA655TRO("TT8",cModoTT8,.T.,.T.)
If lMultEmp
	NGABRESX("SX6",IF(Inclui,SM0->M0_CODIGO,TQN->TQN_EMPORI))
EndIf

If Inclui
	M->TQN_AUTO   := "2"
	M->TQN_USUARI := SubStr(cUsuario,7,15)
EndIf
If !(FunName() == "MNTA656")
	DbSelectArea("ST9")
	DbSetOrder(16)
	IF DbSeek(cFrota655)
		cFILBEM := ST9->T9_FILIAL
	Else
		HELP(" ",1,STR0037,,STR0151,3,1) //"ATENÇÃO"###"Veiculo não cadastrado."
		Return .F.
	EndIf
EndIf

DbSelectArea("ST9")
DbSetOrder(1)
If !DbSeek(cFilBem+cFrota655)
	HELP(" ",1,STR0037,,STR0151,3,1) //"ATENÇÃO"###"Veiculo não cadastrado."
	Return .F.
Else
	aCols[n][nPOSPLACA] := ST9->T9_PLACA
	M->TQN_DESFRO := ST9->T9_NOME
	Store 0 To M->TQN_HODOM,M->TQN_HODANT,M->TQN_KMROD,M->TQN_VARDIA
	M->TQN_DTAANT := Ctod("  /  /    ")
	M->TQN_HRAANT := "  :  "
	M->TQN_MEDIA  := 0.00
	TIPOACOM := If(st9->t9_temcont = "S",.T.,.F.)

	If M->TQN_FROTA != aCols[n][nPOSFROTA]
		aCols[n][nPOSLUBRI]	:= Space(Len(SB1->B1_COD))
		nLubDig				:= nLubDig - aCols[n][nPOSQUALU] //M->TPE_AJUSCO
		aCols[n][nPOSQUALU]	:= 0.00
		//Atualiza os campos Digitado e Diferença quando alterado o bem
		oLubDig:Refresh()
		oLubDif:Refresh()
	EndIf

	If FunName() == "MNTA655"
		If TIPOACOM .And. lSegCont //Verifica se o campo existe (UPDITA02)
			M->TQN_DTAAN2 := STOD("  /  /  ")
			M->TQN_HRAAN2 := "  :  "
			Store 0 To M->TQN_HODAN2,M->TQN_VARDI2,M->TQN_KMROD2,M->TQN_MEDI2,M->TQN_POSCO2
			MNT655ANT(0)

			MNT655AN2()
			oPanel2:Show()
		Else
			M->TQN_HODOM := 0
			oPanel2:Hide()
		EndIf
	EndIf
EndIf

If ST9->T9_SITBEM != 'A'
	While ST9->(!Eof()) .And. ST9->T9_PLACA == cPlaca655
		If ST9->T9_SITBEM = 'A'
			lATIVO := .T.
		EndIf
		ST9->(DbSkip())
	End
Else
	lATIVO := .T.
EndIf
If !lATIVO
	HELP(" ",1,STR0037,,STR0152,3,1) //"ATENÇÃO"###"Veículo Inativo!"
	Return .F.
EndIf

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MNA656PLACA³ Autor ³Heverson Vitoreti      ³ Data ³ 15/02/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Validacao da placa                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA656                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MNT656PLACA()

Local lRETVH := .T.
LOcal lAtivo := .F.
Local aOldArea := GetArea()
Local cOldEmp := cEmpAnt

cPlaca655 := M->TQN_PLACA

If lMultEmp
	aFilEmp := NGFILEMPRO(,cPlaca655)
	cEmpTTM := aFilEmp[1] //Empresa que o Bem esta cadastrado
	cFilTTM := aFilEmp[2] //Filial que o bem esta cadastrado
	If !Empty(cEmpTTM)
		NGPrepTBL({{"ST9",01},{"TT8",01},{"TPE",01},{"DA4",01}},cEmpTTM)
		NGABRESX("SX6",cEmpTTM)
	EndIf
EndIf

DbSelectArea("ST9")
DbSetOrder(14)
DbSeek(cPlaca655)

cFilBem := ST9->T9_FILIAL

If cPlaca655 <> ST9->T9_PLACA
	HELP(" ",1,STR0037,,STR0150,3,1) //"ATENÇÃO"###"Placa Invalida."
	lRETVH := .F.
EndIf

If ST9->T9_SITBEM != 'A'
	While ST9->(!Eof()) .And. ST9->T9_PLACA == cPlaca655
		If ST9->T9_SITBEM = 'A'
			cFilBem := ST9->T9_FILIAL
			M->TQN_FROTA := ST9->T9_CODBEM
			lATIVO := .T.
		EndIf
		ST9->(DbSkip())
	End
Else
	M->TQN_FROTA := ST9->T9_CODBEM
	lATIVO := .T.
EndIf
If Inclui
	M->TQN_AUTO   := "2"
	M->TQN_USUARI := SubStr(cUsuario,7,15)
EndIf

If ST9->T9_TEMCONT == "S"
	TIPOACOM := .T.
EndIf

DbSelectArea("TPE")
DbSetOrder(1)
If DbSeek(xFilial("TPE",cFilBem)+ST9->T9_CODBEM)
	TIPOACOM2 := .T.
Else
	TIPOACOM2 := .F.
EndIf

If lMultEmp .And. !Empty(cEmpTTM) .And. !IsInCallStack("MNTA656")
	NGPrepTBL({{"ST9",01},{"DA4",01},{"TT8",01},{"TPE",01}},cOldEmp)
	NGABRESX("SX6",cOldEmp)
EndIf

RestArea(aOldArea)

If lRETVH
	lRETVH := MNT656COM()
EndIf

Return lRETVH
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MNT656BLOK ³ Autor ³ Marcos Wagner Junior  ³ Data ³ 28/03/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Bloqueia o campo caso o Produto nao seja preenchido          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA656                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MNT656BLOK()

Local lCanAplPrd := .T.

	If GetNewPar("MV_NGMNTCC","N") == "S"

		If !(lCanAplPrd := (NGSeek('ST9', aCols[n, nPosFrota], 1,'ST9->T9_LUBRIFI') == '1'))

			ShowHelpDlg(STR0037, { STR0170 }, 1, { STR0171 + NGRetTitulo('T9_LUBRIFI') + STR0172 })

			//"Atenção" ## "Este bem não permite aplicação de produto."
			//"Verifique o campo " ## " no cadastro de bens."
		EndIf
	EndIf

	lLub := !Empty(M->TT_CODIGO) .And. lCanAplPrd

Return lCanAplPrd
//---------------------------------------------------------------------
/*/{Protheus.doc} fObrigCpos
Carrega variáveis PRIVATE que indicam se o campo montado na mão em tela
é obrigatório ou não.

@author Wagner Sobral de Lacerda
@since 17/07/2012

@return .T.
/*/
//---------------------------------------------------------------------
Static Function fObrigCpos()

	// Salve a área atual
	Local aArea := GetArea()

	// Busca campos e define obrigatoriedade
	dbSelectArea("SX3")
	dbSetOrder(2)

	lObrigResp := .F.
	If dbSeek("TTA_RESPON")
		lObrigResp := X3Obrigat(SX3->X3_CAMPO)
	EndIf

	// Devolve a área
	RestArea(aArea)

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} fSaiChange
Carrega campo data do abastecimento no getdados da tela de saída de combutível.

@author Cezar Augusto Padilha
@since 04/12/2012

@return .T.
/*/
//---------------------------------------------------------------------
Static Function fSaiChange()

Local aOldArea := GetArea()
Local nT := oBrwSaid:nAt

If oBrwSaid:aCols[nT][nPDtAbas] > dDataAbast .or. Empty(oBrwSaid:aCols[nT][nPDtAbas])
	oBrwSaid:aCols[nT][nPDtAbas] := dDataAbast
EndIf

oBrwSaid:oBrowse:Refresh()
RestArea(aOldArea)

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} Val656DTHR
Valida data e hora informada para verficicar se já não há abastecimentos ou saídas para
o mesmo momento da bomba.

@Param cVar  = conteúdo a ser validado
	   nOpcv = opção da validação (1=Data, 2=Hora)
	   lTQN  = indica qual array deve consistir, se for abastecimento (TQN) lTQN = .T.
@author Cezar Augusto Padilha
@since 05/12/2012

@return .T.
/*/
//---------------------------------------------------------------------
Function Val656DTHR(cVar,nOpcv,lTQN)

Local nAc
Local nPHrPAc := aSCAN(oBrw1:aHeader,{|x| Trim(Upper(x[2])) == "TQN_HRABAS"})
Local nPDtPAc := aSCAN(oBrw1:aHeader,{|x| Trim(Upper(x[2])) == "TQN_DTABAS"})
Local aSaiCols := {}
Local lRet := .T.

If Type("oBrwSaid") == "O" // Verifica e carrega se houver informações da tela de saídas
	aSaiCols := oBrwSaid:aCols
	nPHrPAc := aSCAN(oBrwSaid:aHeader,{|x| Trim(Upper(x[2])) == "TTH_HRABAS"})
	nPDtPAc := aSCAN(oBrwSaid:aHeader,{|x| Trim(Upper(x[2])) == "TTH_DTABAS"})
Else
	aSaiCols := aAferTTH
EndIf

If nOpcv == 1
	If cVar > dDataAbast
		MsgStop(STR0083,STR0037) //"Data do Abastecimento não pode ser maior que a data de encerramento da folha."###"ATENÇÃO"
		Return .F.
	EndIf
EndIf
If lTQN // Validações dos campos data e hora da primeira tela (tabela TQN)
	nAc := oBrw1:nAt
	If nOpcv == 1 // Valida Data
		nPos := aScan(aSaiCols,{|x| DtoS(x[nPDtAbas])+x[nPHrAbas] == DtoS(cVar)+aCols[nAc][nPHrPAc]})
		If !Empty(aCols[nAc][nPDtPAc])
			If nPos > 0 .And. !aSaiCols[nPos][Len(aSaiCols[nPos])]
				lRet := .F.
			EndIf
		EndIf
		nPos := aScan(aCols,{|x| DtoS(x[nPDtPAc])+x[nPHrPAc] == DtoS(cVar)+aCols[nAc][nPHrPAc]})
		If nPos > 0 .And. nPos != nAc .And. !aCols[nPos][Len(aCols[nPos])]
			lRet:= .F.
		EndIf
	ElseIf nOpcv == 2 // Valida Hora
		If aCols[nAc][nPDtPAc] == dDataAbast .And. cVar > cHrAb656
			MsgStop(STR0084,STR0037) //"Hora do Abastecimento não pode ser maior que a hora de encerramento da folha."###"ATENÇÃO"
			Return .F.
		EndIf
		nPos := aScan(aSaiCols,{|x| DtoS(x[nPDtAbas])+x[nPHrAbas] == DtoS(aCols[nAc][nPDtPAc])+cVar})
		If nPos > 0 .And. !aSaiCols[nPos][Len(aSaiCols[nPos])]
			lRet:= .F.
		EndIf
		nPos := aScan(aCols,{|x| DtoS(x[nPDtPAc])+x[nPHrPAc] == DtoS(aCols[nAc][nPDtPAc])+cVar})
		If nPos > 0 .And. nPos != nAc .And. !aCols[nPos][Len(aCols[nPos])]
			lRet:= .F.
		EndIf
	EndIf
Else // Validações para os campas de Data e Hora da tela de saídas (TTH)
	nAc := oBrwSaid:nAt
	If nOpcv == 1 // Valida Data
		nPos := aScan(aCols,{|x| DtoS(x[nPDtPAc])+x[nPHrPAc] == DtoS(cVar)+aSaiCols[nAc][nPHrAbas]})
		If !Empty(aSaiCols[nAc][nPHrAbas])
			If nPos > 0 .And. !aCols[nPos][Len(aCols[nPos])]
				lRet := .F.
			EndIf
		EndIf
		nPos := aScan(aSaiCols,{|x| DtoS(x[nPDtAbas])+x[nPHrAbas] == DtoS(cVar)+aSaiCols[nAc][nPHrAbas]})
		If nPos > 0 .And. nPos != nAc .And. !aSaiCols[nPos][Len(aSaiCols[nPos])]
			lRet:= .F.
		EndIf
	ElseIf nOpcv == 2 // Valida Hora
		If aSaiCols[nAc][nPDtAbas] == dDataAbast .And. cVar > cHrAb656
			MsgStop(STR0084,STR0037) //"Hora do Abastecimento não pode ser maior que a hora de encerramento da folha."###"ATENÇÃO"
			Return .F.
		EndIf
		If (!f656VBomba(cPosto,cLoja,cTanque,cBomba,aSaiCols[nAc][nPDtAbas],cVar))// Consiste se há saídas para a data e hora já gravadas na base de dados (TTV)
			MsgStop(STR0161) //"Já existe um lançamento para essa bomba com mesma data e hora."
			Return .F.
		EndIf
		nPos := aScan(aCols,{|x| DtoS(x[nPDtPAc])+x[nPHrPAc] == IIF(ValType(aSaiCols[nAc][nPDtAbas]) == 'D', DtoS(aSaiCols[nAc][nPDtAbas]),aSaiCols[nAc][nPDtAbas])+cVar})
		If nPos > 0 .And. !aCols[nPos][Len(aCols[nPos])]
			lRet:= .F.
		EndIf
		nPos := aScan(aSaiCols,{|x| DtoS(x[nPDtAbas])+x[nPHrAbas] == IIF(ValType(aSaiCols[nAc][nPDtAbas]) == 'D', DtoS(aSaiCols[nAc][nPDtAbas]),aSaiCols[nAc][nPDtAbas])+cVar})
		If nPos > 0 .And. nPos != nAc .And. !aSaiCols[nPos][Len(aSaiCols[nPos])]
			lRet:= .F.
		EndIf
	EndIf
EndIf
aSaiCols := {}

If !lRet
	MsgStop(STR0161)  //"Já existe um lançamento para essa bomba com mesma data e hora."
	Return lRet
EndIf

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} f656VBomba
Valida há algum abastecimento ou saída superior ou igual a data e hora
que esta sendo reportada.

@Param cPosto = Código do Posto
	   cLoja = Código da Loja
	   cTanque = Código do tanque do posto
	   cBomba = Código da bomba do tanque
	   dData = Data a ser verificada
	   cHora = Hora a ser verificada
	   cEmp = Código da empresa
	   cFil = Código da filial
@author Cezar Augusto Padilha
@since 06/12/2012

@return .T.
/*/
//---------------------------------------------------------------------
Function f656VBomba(cPosto,cLoja,cTanque,cBomba,dData,cHora,cEmp,cFil)

Local lRet := .T.
Local cAliasQry, cQuery
Local aArea := GetArea()

cAliasQry := GetNextAlias()
cQuery := "SELECT COUNT(*) AS TTV_COUNT FROM " + NGRetX2("TTV",cEmp) + " TTV "
cQuery += " WHERE TTV.TTV_POSTO||TTV.TTV_LOJA||TTV.TTV_TANQUE||TTV.TTV_BOMBA  = "+ValToSql(cPosto+cLoja+cTanque+cBomba)
cQuery += "   AND TTV.TTV_DATA||TTV.TTV_HORA = " + ValToSql(DTOS(dData)+cHora)
cQuery += "   AND TTV.TTV_FILIAL = " + ValToSql(NGTROCAFILI("TTV",cFil,cEmp)) + " AND TTV.D_E_L_E_T_ = '' "
cQuery := ChangeQuery(cQuery)
dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

dbSelectArea(cAliasQry)
dbGoTop()
If !Eof() .And. (cAliasQry)->TTV_COUNT > 0
	lRet := .F.
EndIf
(cAliasQry)->(dbCloseArea())

RestArea(aArea)
Return lRet
//---------------------------------------------------------------------
/*/{Protheus.doc} f656VBomba
Valida se o gatilho do campo TQN_VNPJ deve ser disparado


@author Cezar Augusto Padilha
@since 06/12/2012

@return .T.
/*/
//---------------------------------------------------------------------
Function MNT656CNPJ()

	Local cTQFCnpj := ""

	//Verifica se o CNPJ ja foi informado para este posto
	If !Empty(M->TQN_POSTO) .And. !Empty(M->TQN_LOJA)
		cTQFCnpj := NGSEEK("TQF",M->TQN_POSTO+M->TQN_LOJA,1,"TQF_CNPJ",xFilial("TQF"))
		If cTQFCnpj == M->TQN_CNPJ
			Return .F.
		EndIf
	EndIf

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} MNTA656FOL
Verifica chave única da tabela TTA

@author Pedro Henrique Soares de Souza
@since 15/09/2015
/*/
//---------------------------------------------------------------------
Function MNTA656FOL(cPostoVal, cLojaVal, cFolhaVal)

Local aOldArea := GetArea()
Local aEmpFil	 := {}

Local nI, lRet := .T.

	If !Empty(cPostoVal) .And. !Empty(cLojaVal) .And. !Empty(cFolhaVal)

		dbSelectArea("TTA")
		dbSetOrder(1)
		If !(lRet := !dbSeek(xFilial("TTA") + cPostoVal + cLojaVal + cFolhaVal))

			ShowHelpDlg(STR0037, { STR0156 }, 1, { STR0157 })

			//"Atenção" ## "Esta Folha já foi informada em outro abastecimento para este posto e loja."
			//"Altere o numero da Folha."
		EndIf

		//Verifica se já existe abastecimento na TQN com mesma nota fiscal
		If lRet .And. STR0005 $ nLanca //"Abastecimento"

			If lMultEmp
				aEmpFil := NGRetEmp()
			Else
				aAdd(aEmpFil, SM0->M0_CODIGO)
			EndIf

			For nI := 1 To Len(aEmpFil)

				cAliasQry := GetNextAlias()

				cQuery := " SELECT * "

				If lMultEmp
					cQuery += " FROM " + "TQN" + aEmpFil[nI] + "0"
				Else
					cQuery += " FROM " + RetSqlName("TQN")
				EndIf

				cQuery += " WHERE TQN_POSTO	= " + ValToSql(cPosto)
				cQuery += " AND TQN_LOJA 	= " + ValToSql(cLoja)
				cQuery += " AND TQN_NOTFIS 	= " + ValToSql(cFolha)
				cQuery += " AND D_E_L_E_T_<>'*' "

				If lMultEmp
					cQuery += " AND TQN_EMPORI = '" + cEmpAnt + "' AND TQN_FILORI = '" + cFilAnt + "'"
				Else
					cQuery += " AND TQN_FILIAL = '" + xFilial("TQN") + "' "
				EndIf

				cQuery += " ORDER BY TQN_FILIAL,TQN_POSTO,TQN_LOJA,TQN_DTABAS,TQN_HRABAS"

				cQuery := ChangeQuery(cQuery)

				dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),cAliasQry, .F., .T.)

				If !(lRet := (cAliasQry)->(EoF()))

					ShowHelpDlg(STR0037, { STR0156 }, 1, { STR0157 })

					//"Atenção"###"Esta Folha já foi informada em outro abastecimento para este posto e loja."
					//"Altere o numero da Folha."
				EndIf

				(cAliasQry)->(dbCloseArea())
			Next nI
		EndIf
	EndIf

	RestArea(aOldArea)

Return lRet
//---------------------------------------------------------------------
/*/{Protheus.doc} MNT656ValF()
Utiliza o X3_VALID e/ou X3_VLDUSER do campo TTA_FOLHA se estiverem preenchidos

@author Rodrigo Luan Backes
@since 01/02/2015
/*/
//---------------------------------------------------------------------
Function MNT656ValF()

	If (Empty(cFolValid) .And. Empty(cFolVldUsr))
		If (!Empty(cPosto) .And. !Empty(cLoja))
			Return MNT656LTB(2)
		Else
			Return .T.
		EndIf
	Else
		If(Empty(cFolValid))
			Return &(cFolVldUsr) //Executa o conteúdo do ValidUser
		Else
			If(Empty(cFolVldUsr))
				Return &(cFolValid) //Executa o conteúdo do Valid
			Else
				Return &(cFolValid + " .And. " + cFolVldUsr) //Executa o conteúdo do Valid e do ValidUser
			EndIf
		EndIf
	EndIf

Return .T.
//----------------------------------------------------------------------------
/*/{Protheus.doc} MNT656VDTC()
Válida tanque de Combustivel. Verificando se o Combustível do tanque do posto
é incompatível com o combustível do bem.

Essa função foi feita para facilitar o entendimento das condições utilizada
na validação.

@param  cCodCom -> Código do Combustivel.

@author Maicon André Pinheiro
@since 25/02/2016
@return lComb   -> Compatibilidade do combustivel do Tanque X Bem

/*/
//-----------------------------------------------------------------------------
Function MNT656VDTC(cCodCom)

Local lComb   := .F. 
Local cFilEmp := If(Empty(cFilBens),xFilial("ST9"),cFilBens)

    If ReadVar() == 'M->TQN_PLACA'
    	lComb := MNT656BSPL(cFilEmp,cCodCom)
    Else
    	lComb := MNT656BSFR(cFilEmp,cCodCom,"1")
	EndIf

Return lComb
//------------------------------------------------------------------------
/*/{Protheus.doc} MNT656BSFR
Busca a capacidade do tanque de combustivel utilizando o campo frota.

@param cFilEmp -> Filial do Bem/Placa que está executando o abastecimento. 
       cCodCom -> Código do Combustivel.
       cTipCom -> Tipo do Produto (1=Combustível/2=Aditivo)

@author Maicon André Pinheiro
@since 25/02/2016
@return lComb   -> Compatibilidade do combustivel do Tanque X Bem

/*/
//------------------------------------------------------------------------
Function MNT656BSFR(cFilEmp, cCodCom, cTipCom)

	Local cFrota 		:= If( ReadVar() == 'M->TQN_FROTA' , M->TQN_FROTA , aCols[n][nPOSFROTA])
	Local lComb  		:= .F.
	Local cChaveTT8		:= ""
	Private lUPDMNTC5	:= NGCADICBASE("TT8_TIPO", "A", "TT8",.F.) //Não retirar para não gerar erro no MNTA681

	DbSelectArea("ST9")
	DbSetOrder(1)
	If DbSeek( cFilEmp + cFrota )

		DbSelectArea("TT8")
		DbSetOrder(1)

		If lUPDMNTC5
			cChaveTT8	:= cFilEmp + cFrota + cTipCom + cCodCom
		Else
			cChaveTT8	:= cFilEmp + cFrota + cCodCom
		EndIf

		If DbSeek( cChaveTT8 )
			lComb   := .T.
			nCapTan := TT8->TT8_CAPMAX
		EndIf

	EndIf

Return lComb
//-------------------------------------------------------------------
/*/{Protheus.doc} MNT656BSPL
Busca a capacidade do tanque de combustivel utilizando o campo Placa.

@param cFilEmp -> Filial do Bem/Placa que está executando o abastecimento. 
       cCodCom -> Código do Combustivel.

@author Maicon André Pinheiro
@since 25/02/2016
@return lComb   -> Compatibilidade do combustivel do Tanque X Bem
/*/
//-------------------------------------------------------------------
Function MNT656BSPL(cFilEmp, cCodCom)

	Local lComb  	:= .F.
	Local cPlaca 	:= If( ReadVar() == 'M->TQN_PLACA', M->TQN_PLACA, aCols[n][nPOSPLACA] )
	Local cChaveTT8	:= ""

	DbSelectArea("ST9")
	DbSetOrder(14)

	If DbSeek( cPlaca )
		DbSelectArea("TT8")
		DbSetOrder(1)

		If lUPDMNTC5
			cChaveTT8	:= cFilEmp + ST9->T9_CODBEM + "1" + cCodCom
		Else
			cChaveTT8	:= cFilEmp + ST9->T9_CODBEM + cCodCom
		EndIf

		If DbSeek( cChaveTT8 )
			lComb   := .T.
			nCapTan := TT8->TT8_CAPMAX
		EndIf
	
	EndIf

Return lComb
//-------------------------------------------------------------------
/*/{Protheus.doc} MNT656F6
Consulta específica F6 do campo TT_CODIGO para trazer os lubrificantes da tabela TZZ.
SS.: 027176

@author Rodrigo Luan Backes
@since 31/05/2016
@return nil
/*/
//-------------------------------------------------------------------
Static Function MNT656F6()

	Local bF6		:= SetKey(VK_F6)
	Local lCONDP	:= .T.
	Local lUsouF6	:= .F.
	Local lComb		:= .F. 
	Local cFilEmp	:= If(Empty(cFilBens),xFilial("ST9"),cFilBens)

	If ReadVar() == "M->TT_CODIGO"
		//Consulta padrão sobre a TZZ (F6)
		lCONDP := CONPAD1(NIL,NIL,NIL,"TZZ   ",NIL,NIL,.F.)
		If lCONDP //Se confirmou a consulta

			lComb := MNT656BSFR(cFilEmp,TZZ->TZZ_PRODUT,"2")
			If lComb
				If  nLubInf < nLubDig
					ApMsgStop(STR0049+AllTrim(Str(nLubDig))+chr(13)+;		//"A quantidade de Produto digitado:"
							STR0048+AllTrim(Str(nLubInf))+".",STR0037)		//"esta diferente do total informado: "###"ATENÇÃO"
				ElseIf nCapTan < aCols[n][9]
					ApMsgStop(STR0184,STR0037)		//"A quantidade de aditivo supera a capacidade máxima permitida."###"ATENÇÃO"
				Else
					M->TT_CODIGO := TZZ->TZZ_PRODUT
					lUsouF6 := .T.
				EndIf
			Else
				ApMsgStop(STR0185,STR0037)			//"Produto (Aditivo) é incompatível com o tanque do bem."###"ATENÇÃO"
				M->TT_CODIGO := Space( TamSX3('TT_CODIGO')[1] )
			EndIf
		EndIf
	EndIf
	SetKey(VK_F6, bF6)

Return .T.
//------------------------------------------------------------------------
/*/{Protheus.doc} MNT656BCAD
Busca a capacidade do tanque de combustivel (Aditivo) utilizando o 
campo frota.
SS.: 027176

@author Rodrigo Luan Backes
@since 28/07/2016
@return lComb   -> Compatibilidade do combustivel do Tanque X Bem
/*/
//------------------------------------------------------------------------
Function MNT656BCAD()

	Local cFrota 	:= aCols[n][nPOSFROTA]
	Local lComb  	:= .T.
	Local cChaveTT8	:= ""
	Local nCodCom	:= aSCAN(aHeader,{|x| Trim(Upper(x[2])) == "TT_CODIGO"})
	Local cTipCom	:= "2"	// É chumbado "2" pois valida apenas Produto/Aditivo

	If lUPDMNTC5
		DbSelectArea("ST9")
		DbSetOrder(1)
		If DbSeek( xFilial("ST9") + cFrota )

			DbSelectArea("TT8")
			DbSetOrder(1)

			cCodCom := aCols[n][nCodCom]
			cChaveTT8	:= xFilial("TT8") + cFrota + cTipCom + cCodCom

			If DbSeek( cChaveTT8 )
				nCapTan := TT8->TT8_CAPMAX
				If nCapTan < M->TPE_AJUSCO
					ApMsgStop(STR0184,STR0037)		//"A quantidade de aditivo supera a capacidade máxima permitida."###"ATENÇÃO"
					lComb := .F.
				EndIf
			EndIf
		EndIf
	EndIf

Return lComb
//-------------------------------------------------------------------
/*/{Protheus.doc} fDelFolha
Exclui a folha de abastecimento antes de iniciar a edição

@author Wexlei Silveira	
@since 01/06/2016
@return True
/*/
//-------------------------------------------------------------------
Static Function fDelFolha()

Local nI

	For nI := 1 to Len(aCols) //Exclui Abastecimentos ja gravados
		If Altera .And. (aScan(aOldCols,{|x| DTOS(x[nPOSDATAB])+x[nPOSHORAB]+;
		   x[nPOSFROTA] == DTOS(aCols[nI][nPOSDATAB])+aCols[nI][nPOSHORAB]+aCols[nI][nPOSFROTA]}) > 0)
			If lMultEmp
				aFilEmp := NGFILEMPRO(aCols[nI][nPOSFROTA])
				cEmpTTM := aFilEmp[1] //Empresa que o Bem esta cadastrado
				cFilBem := aFilEmp[2] //Filial que o bem esta cadastrado
				If !Empty(cEmpTTM)
					NGPrepTBL({{"ST9",01},{"TQN",01},{"TPE",01},{"STZ",01},{"STC",01},{"TQS",01}},cEmpTTM)
				EndIf
			EndIf

			dbSelectArea("ST9")
			dbSetOrder(16)
			dbSeek(aCols[nI][nPOSFROTA])
			If !lMultEmp .Or. Empty(cFilBem)
				cFilBem := ST9->T9_FILIAL
			EndIf
			cCodBem := ST9->T9_CODBEM
			n := nI

			dbSelectArea("TQN")
			dbSetOrder(01)
			If(dbSeek(xFilial("TQN",ST9->T9_FILIAL)+aCols[nI,nPOSFROTA]+DTOS(aCols[nI,nPOSDATAB])+aCols[nI,nPOSHORAB]))
				If Empty(TQN->TQN_DTCON) .And. (aCols[nI,nPOSDATAB] > dBlQMov)//Deleta somente se folha não conciliada e data de estoque aberta
					MNT656EXJG(cCodBem,nI)
				EndIf
			EndIf
		EndIf
	Next

Return .T.
//-------------------------------------------------------------------
/*/{Protheus.doc} MNT656QDAB
Valida a data e hora da folha de abastecimento com a data limite do
parâmetro MV_MNTQDAB

@author Wexlei Silveira
@since 18/08/2016
@return lRet (falso se extrapolar a data)
/*/
//-------------------------------------------------------------------
Function MNT656QDAB()

Local lRet := .T.

If !Empty(dDtQDAB)

	If(dDataAbast < dDtQDAB) .Or. ((dDataAbast == dDtQDAB) .And. (cHrAb656 <= cHQDAB))

			ApMsgStop(STR0208+; //Não é permitido inserir um abastecimento depois da data:
				  	  cValToChar(dDtQDAB) + ".",STR0037) //"ATENÇÃO"

			lRet := .F.

	EndIf

EndIf

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} fDelSTP
Exclui todas as STP da folha editada

@author Wexlei Silveira
@since 25/10/2016
@return NIL
/*/
//-------------------------------------------------------------------
Static Function fDelSTP()

Local nI
Local cCNPJ := IIF(NGSEEK('TQF',cPosto+cLoja,1,'TQF->TQF_CNPJ') = Nil, "", NGSEEK('TQF',cPosto+cLoja,1,'TQF->TQF_CNPJ'))

For nI := 1 to Len(aCols)

	aRetTPN := NgFilTPN(aCols[nI,nPOSFROTA], aCols[nI,nPOSDATAB],aCols[nI][nPOSHORAB])
	cFilTPN := IIf(Empty(cFilTPN := aRetTPN[1]), xFilial("TQN",TQN->TQN_FILIAL), cFilTPN)

	dbSelectArea("TQN")
	dbSetOrder(01)

	If (dbSeek(xFilial("TQN")+aCols[nI,nPOSFROTA]+DTOS(aCols[nI,nPOSDATAB])+aCols[nI,nPOSHORAB]))

		vVDadoE := {TQN->TQN_FROTA, TQN->TQN_DTABAS, TQN->TQN_HRABAS, TQN->TQN_NUMSEQ,;
					TQN->TQN_TANQUE, TQN->TQN_CODCOM, TQN->TQN_QUANT, TQN->TQN_POSTO,;
					TQN->TQN_LOJA, TQN->TQN_NOTFIS, TQN->TQN_CCUSTO, TQN->TQN_CNPJ}
	Else
		vVDadoE := {aCols[nI,nPOSFROTA],aCols[nI,nPOSDATAB],aCols[nI,nPOSHORAB],cNumSeqD,;
					cTanque,cCombust,aCols[nI,nPOSQUANT],cPosto,;
					cLoja,cFolha,cCCusto,cCNPJ}
	EndIf

	//Referentes ao primeiro contador (aARALTC e aARABEM são usados na função MNTA875ADEL e não devem ser declarados aqui)
	aARALTC :=  {'STP','STP->TP_FILIAL','STP->TP_CODBEM',;
					'STP->TP_DTLEITU','STP->TP_HORA','STP->TP_POSCONT',;
					'STP->TP_ACUMCON','STP->TP_VARDIA','STP->TP_VIRACON'}

	aARABEM := {'ST9','ST9->T9_POSCONT', 'ST9->T9_CONTACU',;
					'ST9->T9_DTULTAC', 'ST9->T9_VARDIA'}

	dbSelectArea(aARALTC[1])
	dbsetorder(5)
	If dbSeek(xFilial(aARALTC[1],cFilTPN) + vVDadoE[1] + DToS(vVDadoE[2]) + vVDadoE[3])

		nRECNSTP := Recno()
		lULTIMOP := .T.
		nACUMFIP := 0
		nCONTAFP := 0
		nVARDIFP := 0
		dDTACUFP := Ctod('  /  /  ')
		cHRACU   := "  :  "

		dbSelectArea(aARALTC[1])
		dbSkip(-1)

		If !Eof() .And. !Bof() .And. &(aARALTC[2]) = xFilial(aARALTC[1],cFilTPN) .And.;
				&(aARALTC[3]) = vVDadoE[1]
			nACUMFIP := &(aARALTC[7])
			dDTACUFP := &(aARALTC[4])
			nCONTAFP := &(aARALTC[6])
			nVARDIFP := &(aARALTC[8])
			cHRACU	 := &(aARALTC[5])
		EndIf
		dbGoTo(nRECNSTP)

		nACUMDEL := stp->tp_acumcon

		dbSelectArea(aARALTC[1])

		RecLock(aARALTC[1], .F.)
		dbDelete()
		MsUnlock()

		MNTA875ADEL(vVDadoE[1],vVDadoE[2],vVDadoE[3],1,cFilTPN,cFilTPN)//Atualiza os filhos do lançamento

		If ExistBlock("NGUTIL4C")
			ExecBlock("NGUTIL4C", .F., .F., {vVDadoE[1], dDTACUFP, cHRACU, nCONTAFP, nACUMFIP})
		EndIf
	EndIf

	//Referentes ao segundo contador
	If lSegCont
		dbSelectArea("TPE")
		dbSetOrder(1)
		If DbSeek(If(NGSX2MODO("TPE")="E",cFilTPN,xFilial("TPE"))+vVDadoE[1])

			aARALTC := {'TPP','TPP->TPP_FILIAL', 'TPP->TPP_CODBEM',;
							'TPP->TPP_DTLEIT', 'TPP->TPP_HORA', 'TPP->TPP_POSCON',;
							'TPP->TPP_ACUMCO', 'TPP->TPP_VARDIA', 'TPP->TPP_VIRACO'}

			aARABEM := {'TPE', 'TPE->TPE_POSCON', 'TPE->TPE_CONTAC',;
							'TPE->TPE_DTULTA', 'TPE->TPE_VARDIA'}

			dbSelectArea(aARALTC[1])
			dbSetOrder(5)
			If dbSeek(xFilial(aARALTC[1], cFilTPN) + vVDadoE[1] + DToS(vVDadoE[2]) + vVDadoE[3])

				nRECNSTP := Recno()
				lULTIMOP := .T.
				nACUMFIP := 0
				nCONTAFP := 0
				nVARDIFP := 0
				dDTACUFP := Ctod('  /  /  ')
				cHRACU   := "  :  "

				dbSelectArea(aARALTC[1])
				dbSkip(-1)

				If !Eof() .And. !Bof() .And. &(aARALTC[2]) = xFilial(aARALTC[1],cFilTPN) .And.;
						&(aARALTC[3]) = vVDadoE[1]
					nACUMFIP := &(aARALTC[7])
					dDTACUFP := &(aARALTC[4])
					nCONTAFP := &(aARALTC[6])
					nVARDIFP := &(aARALTC[8])
					cHRACU	:= &(aARALTC[5])
				EndIf

				dbGoTo(nRECNSTP)

				nACUMDEL := TPP->TPP_ACUMCO

				dbSelectArea(aARALTC[1])

				RecLock(aARALTC[1],.F.)
				dbdelete()
				MsUnlock()

				MNTA875ADEL(vVDadoE[1],vVDadoE[2],vVDadoE[3],2,cFilTPN,cFilTPN)//Atualiza os filhos do lançamento

				If ExistBlock("NGUTIL4C")
					ExecBlock("NGUTIL4C",.F.,.F.,{vVDadoE[1],dDTACUFP,cHRACU,nCONTAFP,nACUMFIP})
				EndIf
			EndIf
		EndIf
	EndIf

	aARALTC := {}
	aARABEM := {}

Next nI

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} fValCnt
Valida os contadores da folha editada

@author Wexlei Silveira
@since 26/10/2016
@return lRet
/*/
//-------------------------------------------------------------------
Static Function fValCnt()

Local lRet
Local nI
Local aCont := {}
Local aCodBem := {}

For nI := 1 to Len(oBrw1:aCols)

	If !Empty(aCodBem) .And. aScan(aCodBem, oBrw1:aCols[nI,nPOSFROTA]) != 0

		If oBrw1:aCols[nI,nPOSHODOM] < aCont[aScan(aCodBem, oBrw1:aCols[nI,nPOSFROTA])]

			ApMsgStop("Contador informado para o bem " + AllTrim(cValToChar(oBrw1:aCols[nI,nPOSFROTA])) +;
					  " com data " + AllTrim(cValToChar(oBrw1:aCols[nI,nPOSDATAB])) + CRLF +;
					  " e hora " + AllTrim(cValToChar(oBrw1:aCols[nI,nPOSHORAB])) +;
					  " é menor que contador anterior informado para o mesmo bem.",STR0037)
			Return .F.

		EndIf

	EndIf

	If Empty(aCodBem) .Or. (aScan(aCodBem, oBrw1:aCols[nI,nPOSFROTA]) == 0)

		aAdd(aCodBem, oBrw1:aCols[nI,nPOSFROTA])//Adiciona o código do bem a ser validado
		aAdd(aCont, oBrw1:aCols[nI,nPOSHODOM])//Armazena o valor de contador do bem

	EndIf

	If aScan(aCodBem, oBrw1:aCols[nI,nPOSFROTA]) != 0
		aCont[aScan(aCodBem, oBrw1:aCols[nI,nPOSFROTA])] := oBrw1:aCols[nI,nPOSHODOM]//Substitui o contador anterior pelo atual na posição do bem
	EndIf

Next nI

For nI := 1 to Len(oBrw1:aCols)
	n := nI
	lRet := MNA655HO(1)
	If !lRet
		Exit
	EndIf
	If lSegCont .And. TipoAcom2
		dbSelectArea("TPP")
		dbSetOrder(02)
		If dbSeek(xFilial("TPP")+oBrw1:aCols[nI,nPOSFROTA])//Verifica se o bem tem segundo contador para ser validado
			lRet := MNA655HO(2)
		EndIf
	EndIf
	If !lRet
		Exit
	EndIf
Next nI

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} fBscCmbTQN

Função para buscar o combustível utilizado no abastecimento do folha.
Utilizada quando Não estiver em uma inclusão.

@author Maicon André Pinheiro
@since 24/10/2016
@return cComb
/*/
//-------------------------------------------------------------------
Static Function fBscCmbTQN()

	Local cComb     := ""
	Local cQuery    := ""
	Local cAliasQry := GetNextAlias()

	cQuery := " SELECT TQN_CODCOM "
	cQuery += "   FROM " + RetSqlName("TQN")
	cQuery += "  WHERE TQN_POSTO	= " + ValToSql(cPosto)
	cQuery += "    AND TQN_LOJA 	= " + ValToSql(cLoja)
	cQuery += "    AND TQN_NOTFIS 	= " + ValToSql(cFolha)
	If lMultEmp
		cQuery += "    AND TQN_EMPORI = " + ValToSql(cEmpAnt)
		cQuery += "    AND TQN_FILORI = " + ValToSql(cFilAnt)
	Else
		cQuery += "    AND TQN_FILIAL = " + ValToSql(xFilial("TQN"))
	EndIf
	cQuery += "    AND D_E_L_E_T_ <> '*' "
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
	dbGoTop()
	If !Eof()
		cComb := (cAliasQry)->TQN_CODCOM
	EndIf
	(cAliasQry)->(DbCloseArea())

Return cComb

//-------------------------------------------------------------------
/*/{Protheus.doc} MNT656COMB

Verifica o combustível digitado.

@author Maicon André Pinheiro
@since 24/10/2016
@return cComb
/*/
//-------------------------------------------------------------------
Static Function MNT656COMB()

	Local aArea    := getArea()
	Local aAreaTQI := TQI->(GetArea())
	Local aAreaTT8 := TT8->(GetArea())

	If Empty(NGSEEK('TQI',cPosto+cLoja+cTanque+cTTAComb,1,'TQI->TQI_CODCOM')) // Valida Combustível x Tanque posto
		MsgStop(STR0215,STR0037) //"Combustível do abastecimento incompatível com o tanque do posto."###"ATENÇÃO"
		Return .F.
	EndIf

	//Valida novamente o tanque
	cCombust := ""
	If !MNT656TABO(1)
		Return .F.
	EndIf

	If !Empty(oBrw1:aCols[1][nPOSFROTA]) // Verifica se está alterando o combustível depois de informado o bem.
		cChaveTT8 := xFilial("TT8") + oBrw1:aCols[1][nPOSFROTA] + IIf(lUPDMNTC5,"1" + cTTAComb,cTTAComb)
		dbSelectArea("TT8")
		dbSetOrder(1)
		If !DbSeek( cChaveTT8 )
			MsgStop(STR0054,STR0037) //"Combustível do tanque do posto é incompatível com o combustível do bem."###"ATENÇÃO"
			Return .F.
		EndIf
	EndIf

	RestArea(aAreaTQI)
	RestArea(aAreaTT8)
	RestArea(aArea)

Return .T.
//-------------------------------------------------------------------
/*/{Protheus.doc} fAtuSTJ
Atualiza os dados da OS de lubrificação

@param nI: Posição no aCols para posicionar no registro correto (Obrigatório)
@author Wexlei Silveira
@since 23/02/2017
@return lRet: Valor lógico informando se efetuou ou não a atualização
/*/
//-------------------------------------------------------------------
Static Function fAtuSTJ(nI)

Local cQrySTJ   := ""
Local cAliasSTJ := GetNextAlias()
Local aArea := GetArea()
Local lRet := .F.

cQrySTJ := "SELECT TJ_TIPOOS, TJ_SERVICO, TJ_SEQRELA, TJ_ORDEM, TJ_PLANO"
cQrySTJ += "  FROM " + RetSQLName("STJ")
cQrySTJ += " WHERE TJ_FILIAL = " + ValToSQL(xFilial("STJ"))
cQrySTJ += "   AND TJ_CODBEM = " + ValToSQL(aCols[nI,nPOSFROTA])
cQrySTJ += "   AND TJ_DTORIGI = " + ValToSQL(DToS(aCols[nI,nPOSDATAB]))
cQrySTJ += "   AND TJ_HORACO1 = " + ValToSQL(aCols[nI,nPOSHORAB])
cQrySTJ += "   AND D_E_L_E_T_ <> '*'"

cQrySTJ := ChangeQuery(cQrySTJ)
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQrySTJ), cAliasSTJ, .F., .T.)
dbSelectArea(cAliasSTJ)

dbSelectArea("STJ")
dbSetOrder(01)
If dbSeek(xFilial("STJ")+(cAliasSTJ)->TJ_ORDEM+(cAliasSTJ)->TJ_PLANO+(cAliasSTJ)->TJ_TIPOOS+aCols[nI,nPOSFROTA]+(cAliasSTJ)->TJ_SERVICO+(cAliasSTJ)->TJ_SEQRELA)
	Reclock("STJ")
	STJ->TJ_POSCONT := aCols[nI][nPOSHODOM]
	STJ->TJ_POSCON2 := aCols[nI][nPOSCONT2]
	STJ->TJ_CONTINI := aCols[nI][nPOSHODOM]
	STJ->TJ_CONTFIM := aCols[nI][nPOSHODOM]
	STJ->(MsUnLock())
	lRet := .T.
EndIf

(cAliasSTJ)->(DbCloseArea())

RestArea(aArea)

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} fLoadTTHC
Soma todas as saídas de combustível da folha editada

@author Wexlei Silveira
@since 06/04/2017
@return nComb: Total de combustível de saída da folha
/*/
//-------------------------------------------------------------------
Static Function fLoadTTHC()

Local nComb := 0
Local aArea := GetArea()

	DbselectArea("TTH")
	dbSetOrder(2)//TTH_FILIAL, TTH_POSTO, TTH_LOJA, TTH_FOLHA
	dbSeek(xFilial("TTH")+cPosto+cLoja+cFolha)
	While !EoF() .And. (TTH->TTH_POSTO == cPosto .And. TTH->TTH_LOJA == cLoja .And. TTH->TTH_FOLHA == cFolha)

		nComb += TTH->TTH_QUANT

		TTH->(DbSkip())

	End

	RestArea(aArea)

Return nComb