#INCLUDE "CNTA140.ch"
#INCLUDE "Protheus.ch"
#INCLUDE "ApWizard.ch"
#INCLUDE "GCTXDEF.CH"

//Tipos de Revisao
#DEFINE DEF_ADITI "1" //Aditivo
#DEFINE DEF_REAJU "2" //Reajuste
#DEFINE DEF_REALI "3" //Realinhamento
#DEFINE DEF_READQ "4" //Readequacao
#DEFINE DEF_PARAL "5" //Paralisacao
#DEFINE DEF_REINI "6" //Reinicio
#DEFINE DEF_CLAUS "7" //Alteracao de Clausula
#DEFINE DEF_CRCTB "8" //Cronograma Contabil
#DEFINE DEF_INDIC "9" //Indice
#DEFINE DEF_FORNE "A" //Fornecedor

//Identificacao da coluna Novo Desconto
#DEFINE DEF_NDESC "CNBNDESC"

//Identificacao da coluna Novo Valor de Desconto
#DEFINE DEF_NVLDESC "CNBNVLDESC"

//Nome de alteracao do campo CNB_DESC
//para impedir execucao do gatilho
#DEFINE DEF_DESCNA "CNBDESC"

//Nome de alteracao do campo CNB_DESC
//para impedir execucao do gatilho
#DEFINE DEF_VLDECNA "CNBVLDESC"

//Transacoes
#DEFINE DEF_TRAINC "027"//Inclusao de Revisoes
#DEFINE DEF_TRAEDT "028"//Edicao de Revisoes
#DEFINE DEF_TRAEXC "029"//Exclusao de Revisoes

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³CN140GerRev³ Autor ³ Marcelo Custodio      ³ Data ³15.02.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Gera contrato de revisao                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CNTA140(cExp01,cExp02,cExp03,cExp04,cExp05,dExp06,dExp07,   ³±±
±±³          ³         cExp08,aExp09,aExp10,aExp11,aExp12,dExp13,aExp14,   ³±±
±±³          ³         cExp15,aExp16)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp01 - Codigo do contrato                                 ³±±
±±³          ³ cExp02 - Codigo da revisao                                  ³±±
±±³          ³ cExp03 - Codigo do tipo de revisao                          ³±±
±±³          ³ cExp04 - Justificativa                                      ³±±
±±³          ³ cExp05 - Codigo de paralisacao                              ³±±
±±³          ³ cExp06 - Data de Reinicio                                   ³±±
±±³          ³ dExp07 - Data de reajuste                                   ³±±
±±³          ³ dExp08 - Clausulas alteradas                                ³±±
±±³          ³ cExp09 - Itens das planilhas                                ³±±
±±³          ³ aExp10 - Planilhas selecionadas                             ³±±
±±³          ³ aExp11 - Parcelas dos cronogramas                           ³±±
±±³          ³ aExp12 - Cronogramas selecionados                           ³±±
±±³          ³ dExp13 - Data de termino do contrato                        ³±±
±±³          ³ aExp14 - Array com a estrutura dos itens de planilha        ³±±
±±³          ³ aExp15 - Array com o cabecalho do cronograma fisico         ³±±
±±³          ³ aExp16 - Array com as parcelas do cronograma fisico         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CN140GerRev(cContra,cRevisa,cCodTR,cJust,cCodPr,dDtRein,dDtReaj,cClaus,aItens,aPlan,aParcelas,aCron,dFContra,aHeaderIt,aHeadParc,aColsParc,aItensCtb,nValor,lAltVlr,nVgAdit,aReman,cFornec,cLoja,dDtRefe)
Local aContra := {}

Local cNrevisa := Soma1(if(Empty(cRevisa),strzero(0,TamSX3("CN9_REVISA")[1]),cRevisa))
Local cEspRev  := Posicione("CN0",1,xFilial("CN0")+cCodTR,"CN0_ESPEC")
Local cUnVig   := ""

Local nX
Local nTContra
Local nValAdit := 0
Local nSldAdit := 0
Local nVlInd   := 0
Local nOrigAdt := 0//Valor aditivado da revisao original
Local nOrigSld := 0//Saldo da revisao original
Local nOrigAtu := 0//valor atual da revisao original

Local lRet     := .T.
Local lPERev   := ExistBlock("CN140GREV")
Local lCN140BRV:= .T.

Local dFimOld  := dFContra
DEFAULT aReman :={}
DEFAULT cFornec:=""
DEFAULT cLoja  :=""

cTpRev   := Posicione("CN0",1,xFilial("CN0")+cCodTR,"CN0_TIPO")

If Empty(cJust)
	Help("CNTA140", 1, "CNTA140_16")
	lRet := .F.
EndIf

If	Type("oUnVig")=="O"
	If oUnVig:nat == 1
		cUnVig := "1"
	ElseIf oUnVig:nat == 2
		cUnVig := "2"
	ElseIf oUnVig:nat == 3
		cUnVig := "3"
	Else
		cUnVig := "4"
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada que confirma a gravação da revisão ou não.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("CN140BRV")
	lCN140BRV := ExecBlock("CN140BRV",.F.,.F.,{cContra,cRevisa,cCodTR,cJust,cCodPr,dDtRein,dDtReaj,cClaus,aItens,aPlan,aParcelas,aCron,dFContra,aHeaderIt,aHeadParc,aColsParc,nValor,lAltVlr,nVgAdit})
	If valtype(lCN140BRV) == "L"
		lRet := lCN140BRV
	EndIf
EndIf

If lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Seleciona revisao anterior                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := "SELECT CNF.R_E_C_N_O_ as RECNO "
	cQuery += "  FROM "+RetSQLName("CNF")+" CNF "
	cQuery += " WHERE CNF.CNF_FILIAL = '"+xFilial("CNF")+"'"
	cQuery += "   AND CNF.CNF_CONTRA = '"+cContra+"'"
	cQuery += "   AND CNF.CNF_REVISA = '"+cRevisa+"'"
	cQuery += "   AND CNF.D_E_L_E_T_ <> '*' "

	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CNFTMP", .F., .F. )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui lancamento do PCO  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !CNFTMP->(Eof())
		CNF->(dbGoTo(CNFTMP->RECNO))
		PcoDetLan("000357","01","CNTA110",.T.)
		CNFTMP->(dbSkip())
	EndDo

	CNFTMP->(dbCloseArea())

	Begin Transaction
	dbSelectArea("CN9")
	dbSetOrder(1)
	dbSeek(xFilial("CN9")+cContra+cRevisa)

	If	(!Empty(aReman) .Or. !Empty(cFornec)) .And. CN9->(!Eof())
		RecLock("CN9",.F.)
		CN9->CN9_SITUAC := DEF_SREVD
		MsUnlock()
	EndIf

	If	Type("lMedeve")!="L"
		lMedeve  := (Posicione("CN1",1,xFilial("CN1")+CN9->CN9_TPCTO,"CN1_MEDEVE") == "1")
	EndIf
	If	Type("lFisico")!="L"
		lFisico  := (Posicione("CN1",1,xFilial("CN1")+CN9->CN9_TPCTO,"CN1_CROFIS") == "1")
	EndIf
	If	Type("lContab")!="L"
		lContab  := (Posicione("CN1",1,xFilial("CN1")+CN9->CN9_TPCTO,"CN1_CROCTB") == "1")
	EndIf
	If	Type("oUnVig")!="O"
		cUnVig:=CN9->CN9_UNVIGE
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Quando alteracao nao cria registro, caso contrario  ³
	//³ adiciona o mesmo.                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lRevisad
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Total de campos do arquivo CN9                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nTContra := FCount()

		aContra := Array(nTContra)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Transmite campos para o array                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX:=1 to nTContra
			aContra[nX]:=FieldGet(nX)
		Next

		//Atualiza origem
		RecLock("CN9",.F.)
			CN9->CN9_REVATU := cNrevisa
		MsUnlock()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera Registro de Revisao	                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("CN9",.T.)
		For nX:=1 to nTContra
			FieldPut(nX,aContra[nX])
		Next

	Else
		If nRevRtp == 2
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Armazena valores do contrato original quando reinicio³
			//³ de revisao                                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nOrigAdt := CN9->CN9_VLADIT
			nOrigSld := CN9->CN9_SALDO
			nOrigAtu := CN9->CN9_VLATU
		EndIf

		dbSeek(xFilial("CN9")+CN9->CN9_NUMERO+CN9->CN9_REVATU)
		RecLock("CN9",.F.)
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Copia campos especificos                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CN9->CN9_REVISA := cNrevisa
	CN9->CN9_SITUAC := DEF_SREVS
	CN9->CN9_TIPREV := cCodTR
	CN9->CN9_DTREV  := dDataBase
	CN9->CN9_REVATU := ""
	CN9->CN9_VIGE   := nVgAdit
	CN9->CN9_UNVIGE := cUnVig
	If	(!Empty(aReman) .Or. !Empty(cFornec))
		CN9->CN9_RESREM := " "
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza valores do contrato       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lAltVlr
		If nValor < CN9->CN9_SALDO
			CN9->CN9_SALDO -= (CN9->CN9_VLATU-nValor)
		Else
			CN9->CN9_SALDO += (nValor-CN9->CN9_VLATU)
		EndIf
		CN9->CN9_VLATU := nValor
	EndIf


	Do Case
		Case cTpRev = DEF_PARAL//Paralisacao
			CN9->CN9_MOTPAR := cCodPr
			CN9->CN9_DTFIMP := dDtRein
		Case cTpRev = DEF_REAJU//Reajuste
			CN9->CN9_DTREAJ := dDtReaj
			CN9->CN9_DREFRJ := dDtRefe
	EndCase

	MsUnlock()

	MSMM(,,,cJust,1,,,"CN9","CN9_CODJUS")

	If cTpRev == DEF_CLAUS
		MSMM(,,,cClaus,1,,,"CN9","CN9_CODCLA")
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera copia dos fornecedores do contrato             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CN140RevCNC(cContra,cRevisa,cNRevisa)

	If cTpRev == DEF_ADITI
		If cEspRev == "1" //Aditivo de quantidade
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gera copia das planilhas                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			CN140GerPlan(cContra,cRevisa,cNRevisa,aItens,aPlan,@nValAdit,aHeaderIt)
			CNA->(dbCommit())
			CNB->(dbCommit())

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gera copia das Medicoes                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			CN140RevMed(cContra,cRevisa,cNRevisa)

			If !lRevisad .Or. (lRevisad .And. nRevRtp == 2)
				If !lMedeve
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Gera copia de todos os cronogramas                  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					CN140GerCron(@aParcelas,aCron,cContra,cRevisa,cNRevisa,aHeadParc,aColsParc)

					If lFisico
						CNA->(dbCommit())
						CNB->(dbCommit())
						CNF->(dbCommit())
						CNS->(dbCommit())
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Atualiza valores do cronograma com base nos valores ³
						//³ realinhados e no cronograma fisico                  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						CN140AtuFsc(cContra,cNRevisa,.T.,cRevisa)
					EndIf
				EndIf
				If lContab
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Gera copia dos cronogramas contabeis                ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					CN140CopCtb(cContra,cRevisa,cNRevisa)
				EndIf
			EndIf

			If  (lRevisad .And. nRevRtp == 1)  //Atualiza Cronograma na Opcao PROSSEGUIR
	 			If lFisico .And. !lMedeve
					CNA->(dbCommit())
	  				CNB->(dbCommit())
					CNF->(dbCommit())
					CNS->(dbCommit())
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Atualiza valores do cronograma com base nos valores ³
					//³ realinhados e no cronograma fisico                  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					CN140AtuFsc(cContra,cNRevisa,.T.,cRevisa)
				EndIf
			EndIf

			RecLock("CN9",.F.)
				If lRevisad .And. nRevRtp == 2//Reinicio de revisao
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Atualiza dados quantitativos do contrato com base   ³
					//³ nos valores do contrato de origem                   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					CN9->CN9_VLADIT := nOrigAdt + nValAdit
					CN9->CN9_VLATU  := nOrigAtu + nValAdit
					CN9->CN9_SALDO  := nOrigSld + nValAdit
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Incrementa dados quantitativos do contrato          ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					CN9->CN9_VLADIT += nValAdit
					CN9->CN9_VLATU  += nValAdit
					CN9->CN9_SALDO  += nValAdit
				EndIf
			MsUnlock()

		ElseIf cEspRev == "3"
			If !lMedeve
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera copia dos cronogramas alterados                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				CN140GerCron(@aParcelas,aCron,cContra,cRevisa,cNRevisa,aHeadParc,aColsParc)
			EndIF

			If lContab
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera copia dos cronogramas contabeis                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				CN140GerCt(aItensCtb,cContra,cRevisa,cNRevisa)
			EndIf

			If !lRevisad
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera copia das planilhas quando nao for alteracao   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				CN140GerPlan(cContra,cRevisa,cNRevisa,aItens,aPlan,@nValAdit,aHeaderIt)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera copia das Medicoes                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				CN140RevMed(cContra,cRevisa,cNRevisa)
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica data maxima dos cronogramas                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dFimOld := CN9->CN9_DTFIM
			RecLock("CN9",.F.)
				CN9->CN9_DTFIM := dFContra
			MsUnlock()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Ajusta datas da planilha   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			CN140AjuDt(cContra,cNRevisa,dFimOld,CN9->CN9_DTFIM,lMedeve)

		Else //Aditivo de Quantidade e Prazo
			If !lMedeve
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera copia dos cronogramas alterados                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				CN140GerCron(@aParcelas,aCron,cContra,cRevisa,cNRevisa,aHeadParc,aColsParc)
			EndIF

			If lContab
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera copia dos cronogramas contabeis                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				CN140GerCt(aItensCtb,cContra,cRevisa,cNRevisa)
			EndIF

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gera copia das planilhas alteradas                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			CN140GerPlan(cContra,cRevisa,cNRevisa,aItens,aPlan,@nValAdit,aHeaderIt,      ,.T.   ,        ,aReman)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gera copia das Medicoes                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			CN140RevMed(cContra,cRevisa,cNRevisa)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualzia cabecalho do contrato                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dFimOld := CN9->CN9_DTFIM
			RecLock("CN9",.F.)
				CN9->CN9_DTFIM := dFContra
				If lRevisad .And. nRevRtp == 2
					CN9->CN9_VLADIT := nOrigAdt + nValAdit
					CN9->CN9_VLATU  := nOrigAtu + nValAdit
					CN9->CN9_SALDO  := nOrigSld + nValAdit
				Else
					CN9->CN9_VLADIT += nValAdit
					CN9->CN9_VLATU  += nValAdit
					CN9->CN9_SALDO  += nValAdit
				EndIf
			MsUnlock()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Ajusta datas da planilha   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			CN140AjuDt(cContra,cNRevisa,dFimOld,CN9->CN9_DTFIM,lMedeve)
		EndIf

	ElseIf cTpRev == DEF_REINI
		If !lMedeve
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gera copia dos cronogramas alterados                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			CN140GerCron(@aParcelas,aCron,cContra,cRevisa,cNRevisa,aHeadParc,aColsParc)
		EndIf
		If lContab
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gera copia dos cronogramas contabeis                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			CN140CopCtb(cContra,cRevisa,cNRevisa)
		EndIf
		If !lRevisad
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gera copia das planilhas quando nao for alteracao   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			CN140GerPlan(cContra,cRevisa,cNRevisa,aItens,aPlan,@nValAdit,aHeaderIt)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gera copia das Medicoes                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			CN140RevMed(cContra,cRevisa,cNRevisa)
		EndIf

	ElseIf cTpRev == DEF_REALI
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava alteracao das planilhas                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CN140GerPlan(cContra,cRevisa,cNRevisa,aItens,aPlan,@nValAdit,aHeaderIt,.T.,.F.,@nSldAdit)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera copia das Medicoes                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CN140RevMed(cContra,cRevisa,cNRevisa)

		If !lRevisad .Or. (lRevisad .And. nRevRtp == 2)
			If !lMedeve
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera copia de todos os cronogramas                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				CN140CopCron(cContra,cRevisa,cNRevisa)

				If lFisico
					CNA->(dbCommit())
					CNB->(dbCommit())
					CNF->(dbCommit())
					CNS->(dbCommit())
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Atualiza valores do cronograma com base nos valores ³
					//³ realinhados e no cronograma fisico                  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					CN140AtuFsc(cContra,cNRevisa,.T.,cRevisa)
				EndIf
			EndIf
			If lContab
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera copia dos cronogramas contabeis                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				CN140CopCtb(cContra,cRevisa,cNRevisa)
			EndIf
		EndIf

		If  (lRevisad .And. nRevRtp == 1)  //Atualiza Cronograma na Opcao PROSSEGUIR
	 		If lFisico .And. !lMedeve
				CNA->(dbCommit())
	  			CNB->(dbCommit())
				CNF->(dbCommit())
				CNS->(dbCommit())
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza valores do cronograma com base nos valores ³
				//³ realinhados e no cronograma fisico                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				CN140AtuFsc(cContra,cNRevisa,.T.,cRevisa)
			EndIf
		EndIf

		RecLock("CN9",.F.)
			If lRevisad .And. nRevRtp == 2//Reinicio de revisao
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza dados quantitativos do contrato com base   ³
				//³ nos valores do contrato de origem                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				CN9->CN9_VLATU  := nOrigAtu + nValAdit
				CN9->CN9_SALDO  := nOrigSld + nSldAdit
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Incrementa dados quantitativos do contrato          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				CN9->CN9_VLATU  += nValAdit
				CN9->CN9_SALDO  += nSldAdit
			EndIf
		MsUnlock()

	ElseIf cTpRev == DEF_READQ
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera copia das planilhas readequadas                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CN140GerPlan(cContra,cRevisa,cNRevisa,aItens,aPlan,@nValAdit,aHeaderIt,,.T.)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera copia das Medicoes                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CN140RevMed(cContra,cRevisa,cNRevisa)

		If !lRevisad .Or. (lRevisad .And. nRevRtp == 2)
			If !lMedeve
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera copia de todos os cronogramas                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				CN140CopCron(cContra,cRevisa,cNRevisa)
			EndIf
			If lContab
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera copia dos cronogramas contabeis                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				CN140CopCtb(cContra,cRevisa,cNRevisa)
			EndIf
		EndIf

	ElseIf cTpRev == DEF_CRCTB
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera copia dos cronogramas contabeis                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CN140GerCt(aItensCtb,cContra,cRevisa,cNRevisa)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera copia das planilhas quando nao for alteracao   ³
		//³ para todas as revisoes                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lRevisad .Or. (lRevisad .And. nRevRtp == 2)
			CN140GerPlan(cContra,cRevisa,cNRevisa,aItens,aPlan,@nValAdit,aHeaderIt)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gera copia das Medicoes                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			CN140RevMed(cContra,cRevisa,cNRevisa)


			If !lMedeve
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera copia de todos os cronogramas                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				CN140CopCron(cContra,cRevisa,cNRevisa)
			EndIf
		EndIf

	ElseIf cTpRev == DEF_INDIC
		//-- Troca o indice do contrato
		RecLock("CN9",.F.)
		CN9->CN9_INDICE := cIndNovo
		MsUnLock()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera copia das planilhas                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CN140GerPlan(cContra,cRevisa,cNRevisa,aItens,aPlan,@nValAdit,aHeaderIt)
		CNA->(dbCommit())
		CNB->(dbCommit())

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera copia das Medicoes                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CN140RevMed(cContra,cRevisa,cNRevisa)

		If !lMedeve
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gera copia de todos os cronogramas                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			CN140CopCron(cContra,cRevisa,cNRevisa)
		EndIf
		If lContab
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gera copia dos cronogramas contabeis                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			CN140CopCtb(cContra,cRevisa,cNRevisa)
		EndIf

		CN140Indice("4",,,cRevisa,cNRevisa)

	ElseIf cTpRev == DEF_FORNE

		If	Type("oGetDad1")=="O"
			aItFor := AClone(oGetDad1:aCols)
		Else
			CN140Forne("1",cNRevisa)
		EndIf

		If	lRet
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gera copia das planilhas                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			CN140GerPlan(cContra,cRevisa,cNRevisa,aItens,aPlan,@nValAdit,aHeaderIt)
			CNA->(dbCommit())
			CNB->(dbCommit())

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gera copia das Medicoes                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			CN140RevMed(cContra,cRevisa,cNRevisa)

			If !lMedeve
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera copia de todos os cronogramas                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				CN140CopCron(cContra,cRevisa,cNRevisa)
			EndIf

			If lContab
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera copia dos cronogramas contabeis                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				CN140CopCtb(cContra,cRevisa,cNRevisa)
			EndIf

			CN140Forne("5",cNRevisa,,cFornec,cLoja)

		EndIf

	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera copia das planilhas quando nao for alteracao   ³
		//³ para todas as revisoes                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lRevisad .Or. (lRevisad .And. nRevRtp == 2)
			CN140GerPlan(cContra,cRevisa,cNRevisa,aItens,aPlan,@nValAdit,aHeaderIt)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gera copia das Medicoes                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			CN140RevMed(cContra,cRevisa,cNRevisa)


			If !lMedeve
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera copia de todos os cronogramas                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				CN140CopCron(cContra,cRevisa,cNRevisa)
			EndIf
			If lContab
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera copia dos cronogramas contabeis                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				CN140CopCtb(cContra,cRevisa,cNRevisa)
			EndIf
		EndIf
	EndIf
	If cTpRev == DEF_REAJU
		CN150VdApr(CN9->CN9_DREFRJ,CN9->CN9_DTREAJ,CN9->CN9_INDICE,@nVlInd)
		Processa({|| lRet := CN150Reaj(cContra,cNRevisa,cRevisa,lMedeve,CN9->CN9_DTREAJ,CN9->CN9_DREFRJ,nVlInd,lFisico,lFixo,lContab)})
	Endif
	End Transaction
	If lRet .And. lPERev
	   ExecBlock("CN140GREV",.F.,.F.,{cContra,cRevisa,cNRevisa,cCodTR,cJust,cClaus})
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³CN140GerCron³ Autor ³ Marcelo Custodio      ³ Data ³15.02.2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Gera cronogramas alterados para a nova revisao                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CN140GerCron(aExp01,aExp02,cExp03,cExp04,cExp05,aExp06,aExp07)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aExp01 - Parcelas dos cronogramas                             ³±±
±±³          ³ aExp02 - Cronogramas selecionados                             ³±±
±±³          ³ cExp03 - Contrato selecionado                                 ³±±
±±³          ³ cExp04 - Revisao selecionada                                  ³±±
±±³          ³ cExp05 - Codigo da nova revisao                               ³±±
±±³          ³ aExp06 - Array com o cabecalho do cronograma fisico           ³±±
±±³          ³ aExp07 - Array com as parcelas do cronograma fisico           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CN140GerCron(aParcelas,aCron,cContra,cRevisa,cNRevisa,aHeadParc,aColsParc)

Local nPosCpo :=0
Local nPos1   := 0
Local nPos2   := 0
Local nPos3   := 0
Local nPos4   := 0
Local nPos5   := 0
Local nPos6   := 0
Local nPos7   := 0
Local nPos8   := 0
Local nX
Local nY
Local nZ
Local nCron
Local nParc
Local nReg
Local nPosDPar
Local nPosPeri

Local cFilCod  := xFilial("CNF")
Local cQuery   := ""
Local cCrons   := ""
Local cPlan    :=""

Local lDeleta  := .F.
Local lEditad  := .F.
Local lRet     := .T.
Local lRetorna := .F.

Local aNCron   := {}//Armazena cronogramas nao alterados
Local aArea    := GetArea()

If !Empty(aParcelas)
	nPosDPar := aScan(oGetDados:aHeader,{ |x| UPPER(AllTrim(x[2])) == "CNF_DIAPAR"})
	nPosPeri := aScan(oGetDados:aHeader,{ |x| UPPER(AllTrim(x[2])) == "CNF_PERIOD"})
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Quando em alteracao                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRevisad
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza variavel de revisao, para a revisao gerada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("CN9")
	dbSetORder(1)
	If dbSeek(xFilial("CN9")+cContra+cRevisa) .And. !Empty(CN9->CN9_REVATU)
		cNRevisa := CN9->CN9_REVATU
	EndIf

	For nX:=1 to Len(aCron)
		cCrons += "'"+aCron[nX]+"',"
	Next

	cCrons:=SubStr(cCrons,1,len(cCrons)-1)

	If lFisico
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Seleciona cronogramas fisicos              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := "SELECT CNS.R_E_C_N_O_ as RECNO "
		cQuery += "  FROM "+RetSQLName("CNS")+" CNS "
		cQuery += " WHERE CNS.CNS_FILIAL = '"+xFilial("CNS")+"'"
		cQuery += "   AND CNS.CNS_CRONOG in ("+cCrons+")"
		cQuery += "   AND CNS.CNS_CONTRA = '"+cContra+"'"
		cQuery += "   AND CNS.CNS_REVISA = '"+cNRevisa+"'"
		cQuery += "   AND CNS.D_E_L_E_T_ = ' ' "

		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CNSTMP", .F., .F. )

		dbSelectArea("CNS")

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Apaga cronogramas alterados                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While !CNSTMP->(Eof())
			dbGoTo(CNSTMP->RECNO)
			RecLock("CNS")
				dbDelete()
			MsUnlock()

			CNSTMP->(dbSkip())
		EndDo

		CNSTMP->(dbCloseArea())
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Filtra cronogramas alterados                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := "SELECT CNF.R_E_C_N_O_ as RECNO "
	cQuery += "  FROM "+RetSQLName("CNF")+" CNF "
	cQuery += " WHERE CNF.CNF_FILIAL  = '"+xFilial("CNF")+"'"
	cQuery += "   AND CNF.CNF_NUMERO in ("+cCrons+")"
	cQuery += "   AND CNF.CNF_CONTRA  = '"+cContra+"'"
	cQuery += "   AND CNF.CNF_REVISA  = '"+cNRevisa+"'"
	cQuery += "   AND CNF.D_E_L_E_T_ <> '*' "
	cQuery += " ORDER BY CNF.CNF_NUMERO,CNF.CNF_PARCEL"

	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CNFTMP", .F., .F. )

	dbSelectArea("CNF")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Apaga cronogramas alterados                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !CNFTMP->(Eof())
		dbGoTo(CNFTMP->RECNO)
		RecLock("CNF")
			dbDelete()
		MsUnlock()

		CNFTMP->(dbSkip())
	EndDo

	CNFTMP->(dbCloseArea())
EndIf

cQuery := "SELECT DISTINCT CNF.CNF_NUMERO "
cQuery += "  FROM "+RetSQLName("CNF")+" CNF "
cQuery += " WHERE CNF.CNF_FILIAL = '"+xFilial("CNF")+"'"
cQuery += "   AND CNF.CNF_CONTRA = '"+cContra+"'"
cQuery += "   AND CNF.CNF_REVISA = '"+cRevisa+"'"
cQuery += "   AND CNF.D_E_L_E_T_ <> '*' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CNFTMP", .F., .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza cronogramas alterados                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !CNFTMP->(Eof())
	nX := aScan(aCron,CNFTMP->CNF_NUMERO)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o cronograma foi alterado               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nX > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Seleciona o codigo da planilha do contrato ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lFisico
			CNA->(dbSetOrder(2))
			CNA->(dbSeek(xFilial("CNA")+CNFTMP->CNF_NUMERO))
			cPlan := CNA->CNA_NUMERO
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Altera valores do cronograma                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nY:=1 to len(aParcelas[nX])
			lParcelas := .T.
			RecLock("CNF",.T.)
		      	For nZ:=1 to len(oGetDados:aHeader)
		      		If oGetDados:aHeader[nZ,10] != "V"
			      		CNF->&(oGetDados:aHeader[nZ,2]) := aParcelas[nX,nY,nZ]
			      	EndIf
		      	Next

				CNF->CNF_CONTRA := cContra
				CNF->CNF_REVISA := cNRevisa
				CNF->CNF_MAXPAR := len(aParcelas[nX])
				CNF->CNF_NUMERO := aCron[nX]
				CNF->CNF_FILIAL := xFilial("CNF")
				CNF->CNF_PERIOD := aParcelas[nX,1,nPosPeri]
				CNF->CNF_DIAPAR := aParcelas[nX,1,nPosDPar]

			MsUnlock()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Executa lancamento do PCO ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			PcoDetLan("000357","01","CNTA110")

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava o cronograma fisico                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lFisico
				For nZ:=1 to len(aColsParc[nx,ny])
					RecLock("CNS",.T.)
						CNS->CNS_FILIAL := xFilial("CNS")
						CNS->CNS_CONTRA := CNF->CNF_CONTRA
						CNS->CNS_REVISA := CNF->CNF_REVISA
						CNS->CNS_CRONOG := CNF->CNF_NUMERO
						CNS->CNS_PARCEL := CNF->CNF_PARCEL
						CNS->CNS_PLANI  := cPlan
						For nPosCpo:=1 to len(aHeadParc)
							CNS->&(aHeadParc[nPosCpo,2]) := aColsParc[nX,nY,nZ,nPosCpo]
						Next
					MsUnlock()
				Next
			EndIf
		Next
	ElseIf !lRevisad
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Adiciona cronograma para geracao de copia           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAdd(aNCron,CNFTMP->CNF_NUMERO)
	EndIf
	CNFTMP->(dbSkip())
EndDo

CNFTMP->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Realiza alteracao de cronogramas                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If len(aNCron) > 0
	CN140CopCron(cContra,cRevisa,cNRevisa,@aNCron)
EndIf

RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³CN140CopCron³ Autor ³ Marcelo Custodio      ³ Data ³15.02.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Gera copia dos cronogramas do contrato                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CN140CopCron(cExp01,cExp02,cExp03)                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp01 - Codigo do contrato seleciona                        ³±±
±±³          ³ cExp02 - Codigo da revisao selecionada                       ³±±
±±³          ³ cExp03 - Codigo da revisao gerada                            ³±±
±±³          ³ aExp04 - Cronogramas que devem ser copiados                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CN140CopCron(cContra,cRevisa,cNRevisa,aCron)
Local nX       := 0
Local aAreaCN9 := {}
Local cCrons   := ""
Local cAlias   := ""
Local cFilCNS  := ""
local cCronCtr := ""
Local aStrucCNF:= CNF->(dbStruct())
Local aStrucCNS:= CNS->(dbStruct())

DEFAULT aCron := {}

If lFisico
	cFilCNS := xFilial("CNS")
EndIf

If len(aCron) > 0
	For nX:=1 to Len(aCron)
		cCrons += "'"+aCron[nX]+"',"
	Next

	cCrons:=SubStr(cCrons,1,len(cCrons)-1)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Quando em alteracao                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRevisad
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza variavel de revisao, para a revisao gerada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAreaCN9 := CN9->(GetArea())
	dbSelectArea("CN9")
	dbSetOrder(1)
	If dbSeek(xFilial("CN9")+cContra+cRevisa) .And. !Empty(CN9->CN9_REVATU)
		cNRevisa := CN9->CN9_REVATU
	EndIf
	RestArea(aAreaCN9)

	cQuery := "SELECT CNS.R_E_C_N_O_ as RECNO "
	cQuery += "  FROM "+RetSQLName("CNS")+" CNS "
	cQuery += " WHERE CNS.CNS_FILIAL = '"+xFilial("CNS")+"'"
	cQuery += "   AND CNS.CNS_CONTRA = '"+cContra+"'"
	cQuery += "   AND CNS.CNS_REVISA = '"+cNRevisa+"'"
	cQuery += "   AND "
	If !Empty(cCrons)	//Filtra cronogramas que serao copiados
		cQuery += " CNS.CNS_NUMERO in ("+ cCrons +") AND "
	EndIF
	cQuery += " CNS.D_E_L_E_T_ = ' '"

	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CNSTMP", .F., .F. )

	For nx:=1 to len(aStrucCNS)
		if CNSTMP->(FieldPos(aStrucCNS[nx,1])) > 0 .And. aStrucCNS[nx,2] <> "C"
			TCSetField( "CNSTMP", aStrucCNS[nx,1], aStrucCNS[nx,2], aStrucCNS[nx,3], aStrucCNS[nx,4] )
		endif
	Next
	dbSelectArea("CNS")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui cronograma fisico                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !CNSTMP->(Eof())
		dbGoTo(CNSTMP->RECNO)
		RecLock("CNS")
			dbDelete()
		MsUnlock()

		CNSTMP->(dbSkip())
	EndDo

	CNSTMP->(dbCloseArea())

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Filtra cronogramas da revisao                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := "SELECT CNF.R_E_C_N_O_ as RECNO "
	cQuery += "  FROM "+RetSQLName("CNF")+" CNF "
	cQuery += " WHERE CNF.CNF_FILIAL = '"+xFilial("CNF")+"'"
	cQuery += "   AND CNF.CNF_CONTRA = '"+cContra+"'"
	cQuery += "   AND CNF.CNF_REVISA = '"+cNRevisa+"'"
	cQuery += "   AND "
	If !Empty(cCrons)//Filtra cronogramas que serao copiados
		cQuery += " CNF.CNF_NUMERO in ("+ cCrons +") AND "
	EndIF
	cQuery += " CNF.D_E_L_E_T_ <> '*'"

	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CNFTMP", .F., .F. )

	For nx:=1 to len(aStrucCNF)
		if CNFTMP->(FieldPos(aStrucCNF[nx,1])) > 0 .And. aStrucCNF[nx,2] <> "C"
			TCSetField( "CNFTMP", aStrucCNF[nx,1], aStrucCNF[nx,2], aStrucCNF[nx,3], aStrucCNF[nx,4] )
		endif
	Next
	dbSelectArea("CNF")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Apaga cronogramas da revisao                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !CNFTMP->(Eof())
		dbGoTo(CNFTMP->RECNO)
		RecLock("CNF")
			dbDelete()
		MsUnlock()

		CNFTMP->(dbSkip())
	EndDo

	CNFTMP->(dbCloseArea())
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Filtra cronogramas da revisao original              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT CNF.* "
cQuery += "  FROM "+RetSQLName("CNF")+" CNF "
cQuery += " WHERE CNF.CNF_FILIAL = '"+xFilial("CNF")+"'"
cQuery += "   AND CNF.CNF_CONTRA = '"+cContra+"'"
cQuery += "   AND CNF.CNF_REVISA = '"+cRevisa+"'"
cQuery += "   AND "
If !Empty(cCrons)//Filtra cronogramas que serao copiados
	cQuery += " CNF.CNF_NUMERO in ("+ cCrons +") AND "
EndIF
cQuery += " CNF.D_E_L_E_T_ <> '*'"

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CNFTMP", .F., .F. )

For nx:=1 to len(aStrucCNF)
	if CNFTMP->(FieldPos(aStrucCNF[nx,1])) > 0 .And. aStrucCNF[nx,2] <> "C"
		TCSetField( "CNFTMP", aStrucCNF[nx,1], aStrucCNF[nx,2], aStrucCNF[nx,3], aStrucCNF[nx,4] )
	EndIf
Next
dbSelectArea("CNF")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera copia dos cronogramas                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !CNFTMP->(Eof())
	RecLock("CNF",.T.)
		For nx:=1 to CNF->(FCount())
			If  aStrucCNF[nx,2]<>"M"
				FieldPut(nx,CNFTMP->&(CNF->( FieldName(nX) )))
			EndIf
		Next
		CNF->CNF_REVISA := cNRevisa
	MsUnlock()

	If lFisico
		If Empty(cAlias) .Or. cCronCtr != CNFTMP->CNF_NUMERO
			cCronCtr := CNFTMP->CNF_NUMERO
			If !Empty(cAlias)
				(cAlias)->(dbCloseArea())
			EndIf
			//Itens sem valor antigo, significa que foi incluso na revisao
			cQuery := "SELECT CNA.CNA_NUMERO,CNB.CNB_ITEM "
			cQuery += "  FROM "+RetSQLName("CNB")+" CNB, "+RetSQLName("CNA")+" CNA "
			cQuery += " WHERE CNB.CNB_FILIAL = '"+xFilial("CNB")+"'"
			cQuery += "   AND CNA.CNA_FILIAL = '"+xFilial("CNA")+"'"
			cQuery += "   AND CNB.CNB_CONTRA = '"+cContra+"'"
			cQuery += "   AND CNB.CNB_CONTRA = CNA.CNA_CONTRA "
			cQuery += "   AND CNB.CNB_REVISA = '"+cNRevisa+"'"
			cQuery += "   AND CNB.CNB_REVISA = CNA.CNA_REVISA"
			cQuery += "   AND CNB.CNB_NUMERO = CNA.CNA_NUMERO"
			cQuery += "   AND CNA.CNA_CRONOG = '"+CNFTMP->CNF_NUMERO+"'"
			cQuery += "   AND CNB.CNB_PRCORI = 0 "
			cQuery += "   AND CNB.D_E_L_E_T_ = ' '"
			cQuery += "   AND CNA.D_E_L_E_T_ = ' '"

			cQuery := ChangeQuery( cQuery )
			cAlias := GetNextAlias()
			dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
		EndIf

		(cAlias)->(dbGoTop())
		dbSelectArea("CNS")
		While !(cAlias)->(Eof())
			RecLock("CNS",.T.)
				CNS->CNS_FILIAL := cFilCNS
				CNS->CNS_CONTRA := CNFTMP->CNF_CONTRA
				CNS->CNS_REVISA := cNRevisa
				CNS->CNS_CRONOG := CNFTMP->CNF_NUMERO
				CNS->CNS_PARCEL := CNFTMP->CNF_PARCEL
				CNS->CNS_ITEM   := (cAlias)->CNB_ITEM
				CNS->CNS_PLANI  := (cAlias)->CNA_NUMERO
			MsUnlock()
			(cAlias)->(dbSkip())
		EndDo
	EndIf
	CNFTMP->(dbSkip())
EndDo

If !Empty(cAlias)
	(cAlias)->(dbCloseArea())
EndIf

CNFTMP->(dbCLoseArea())

If lFisico
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Seleciona cronograma fisico                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := "SELECT CNS.* "
	cQuery += "  FROM "+RetSQLName("CNS")+" CNS "
	cQuery += " WHERE CNS.CNS_FILIAL = '"+xFilial("CNS")+"'"
	cQuery += "   AND CNS.CNS_CONTRA = '"+cContra+"'"
	cQuery += "   AND CNS.CNS_REVISA = '"+cRevisa+"'"
	cQuery += "   AND "
	If !Empty(cCrons)//Filtra cronogramas que serao copiados
		cQuery += " CNS.CNS_CRONOG in ("+ cCrons +") AND "
	EndIF
	cQuery += " CNS.D_E_L_E_T_ <> '*'"

	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CNSTMP", .F., .F. )

	For nx:=1 to len(aStrucCNS)
		if CNSTMP->(FieldPos(aStrucCNS[nx,1])) > 0 .And. aStrucCNS[nx,2] <> "C"
			TCSetField( "CNSTMP", aStrucCNS[nx,1], aStrucCNS[nx,2], aStrucCNS[nx,3], aStrucCNS[nx,4] )
		endif
	Next
	dbSelectArea("CNS")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera copia do cronograma fisico            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !CNSTMP->(Eof())
		RecLock("CNS",.T.)
			For nx:=1 to CNS->(FCount())
				If  aStrucCNS[nx,2]<>"M"
					FieldPut(nx,CNSTMP->&(CNS->( FieldName(nX) )))
				EndIf
			Next
			CNS->CNS_REVISA := cNRevisa
		MsUnlock()

		CNSTMP->(dbSkip())
	EndDo
	CNSTMP->(dbCLoseArea())
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³CN140GerPlan³ Autor ³ Marcelo Custodio      ³ Data ³15.02.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Gera copia das planilhas de contrato                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN140GerPlan(cExp01,cExp02,cExp03,aExp04,aExp05,nExp06,aExp07)³±±
±±³          ³             lExp08,lExp09)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp01 - Codigo do contrato seleciona                        ³±±
±±³          ³ cExp02 - Codigo da revisao selecionada                       ³±±
±±³          ³ cExp03 - Codigo da revisao gerada                            ³±±
±±³          ³ aExp04 - Itens das planilhas                                 ³±±
±±³          ³ aExp05 - Planilhas selecionadas                              ³±±
±±³          ³ nExp06 - Valor aditivado - Referencia                        ³±±
±±³          ³ aExp07 - Array com a estrutura do Header                     ³±±
±±³          ³ lExp08 - Realinhamento                                       ³±±
±±³          ³ lExp09 - Readequacao                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CN140GerPlan(cContra,cRevisa,cNRevisa,aItens,aPlan,nValAdit,aHeader,lReali,lReadq,nSldAdit,aReman)
Local cFilCod
Local cQuery     := ""
Local cEspCtr    := ""

Local aNPlanH:={}
Local aNPlanI:={}
Local aStrucCNA  := CNA->(dbStruct())
Local aStrucCNB  := CNB->(dbStruct())
Local aAreaCN9	 := {}

Local nTotPlH
Local nTotPlI
Local nX
Local nY
Local nIt
Local nPlanT     := 0//Total de Planilhas
Local nPosPlan   := 0
Local nMotPlan   := 0
Local nPosVODes  := aScan(aHeader,{|x| x[2] == DEF_VLDECNA}) //Valor de desconto original
Local nPosVDesc  := aScan(aHeader,{|x| x[2] == DEF_NVLDESC}) //Novo valor de desconto
Local nPosDesc   := aScan(aHeader,{|x| x[2] == DEF_NDESC})   //Novo Desconto
Local nPosQtd    := aScan(aHeader,{|x| x[2] == "CNB_QUANT"}) //Quantidade
Local nPosQtdAc  := aScan(aHeader,{|x| x[2] == "CNB_QTRDAC"})//Quantidade Acrescida
Local nPosQtdRd  := aScan(aHeader,{|x| x[2] == "CNB_QTRDRZ"})//Quantidade Reduzida
Local nPosVlTot  := aScan(aHeader,{|x| x[2] == "CNB_VLTOT"}) //Valor Total
Local nPosVlUnit := aScan(aHeader,{|x| x[2] == "CNB_VLUNIT"})//Valor Unitario
Local nPosIt     := aScan(aHeader,{|x| x[2] == "CNB_ITEM"})  //Item
Local nPosProd   := aScan(aHeader,{|x| x[2] == "CNB_PRODUT"})//Produto
Local nPosDescr  := aScan(aHeader,{|x| x[2] == "CNB_DESCRI"})//Descricao do Produto
Local nPosUmed   := aScan(aHeader,{|x| x[2] == "CNB_UM"})    //Unidade de Medida
Local nPosQtdOr  := aScan(aHeader,{|x| x[2] == "CNB_QTDORI"})//Quantidade original
Local nPosPrcOr  := aScan(aHeader,{|x| x[2] == "CNB_PRCORI"})//Preco original
Local nPosVlRel  := aScan(aHeader,{|x| x[2] == "CNB_REALI"})//Valor Realinhado
Local nPosDtRel  := aScan(aHeader,{|x| x[2] == "CNB_DTREAL"})//Data base de Realinhamento
Local nVlTReal   := 0
Local nVlDMReal  := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametro que informa se havera realinhamento das medicoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lRealMed := (GetNewPar("MV_CNREALM", "S") == "S")
Local lContinua:= .T.
Local lCalcReal:= .F.
Local nplmn    := 0
Local nPlani   := 0
Local nItMed   := 0
Local aItAtd   := {}
Local aRecParc := {}

DEFAULT lReali   := .F.
DEFAULT lReadq   := .F.
DEFAULT nSldAdit := 0
DEFAULT aReman   := {}

If lRevisad .And. nRevRtp == 1 //Quando alteracao de revisao
	aAreaCN9 := CN9->(GetArea())
	dbSelectArea("CN9")
	dbSetOrder(1)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza campo cRevisa para a revisao gerada        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If dbSeek(xFilial("CN9")+cContra+cRevisa) .And. !Empty(CN9->CN9_REVATU)
		cRevisa := CN9->CN9_REVATU
	EndIf
	RestArea(aAreaCN9)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄH¿
//³Retorna total dos itens medidos mas nao recebidos    	   ³
//³antes da data atual                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄHÙ

aItAtd:= VerItNMed(cContra,cRevisa,lRealMed)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Filtra planilhas                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT CNA.*,CNA.R_E_C_N_O_ as RECNO "
cQuery += "  FROM "+ RetSQLName("CNA")+" CNA "
cQuery += " WHERE CNA.CNA_FILIAL = '"+xFilial("CNA")+"'"
cQuery += "   AND CNA.CNA_CONTRA = '"+cContra+"'"
cQuery += "   AND CNA.CNA_REVISA = '"+cRevisa+"'"
cQuery += "   AND CNA.D_E_L_E_T_ <> '*' "
cQuery += " ORDER BY CNA.CNA_NUMERO"

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CNATMP", .F., .F. )

For nx:=1 to len(aStrucCNA)
	if CNATMP->(FieldPos(aStrucCNA[nx,1])) > 0 .And. aStrucCNA[nx,2] <> "C"
		TCSetField( "CNATMP", aStrucCNA[nx,1], aStrucCNA[nx,2], aStrucCNA[nx,3], aStrucCNA[nx,4] )
	endif
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exclui itens adicionados quando for reinicio de     ³
//³ revisao                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRevisad .And. nRevRtp == 2
	cQuery := "SELECT CNB.R_E_C_N_O_ as RECNO "
	cQuery += "  FROM "+RetSQLName("CNB")+" CNB "
	cQuery += " WHERE CNB.CNB_FILIAL = '"+xFilial("CNB")+"'"
	cQuery += "   AND CNB.CNB_CONTRA = '"+cContra+"'"
	cQuery += "   AND CNB.CNB_REVISA = '"+cNRevisa+"'"
	cQuery += "   AND CNB.CNB_DTANIV = '' "  //Filtra pela data de aniversario em branco
	cQuery += "   AND CNB.D_E_L_E_T_ <> '*' "

	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CNBTMP", .F., .F. )

	dbSelectArea("CNB")
	While !CNBTMP->(Eof())
		dbGoTo(CNBTMP->RECNO)
		RecLock("CNB",.F.)
			dbDelete()
		MsUnlock()
		CNBTMP->(dbSkip())
	EndDo

	CNBTMP->(dbCloseArea())
EndIf

cQuery := "SELECT CNB.*,CNB.R_E_C_N_O_ as RECNO  "
cQuery += "  FROM " +RetSQLName("CNB")+" CNB "
cQuery += " WHERE CNB.CNB_FILIAL = '"+xFilial("CNB")+"'"
cQuery += "   AND CNB.CNB_CONTRA = '"+cContra+"'"
cQuery += "   AND CNB.CNB_REVISA = '"+cRevisa+"'"
cQuery += "   AND "
cQuery += " CNB.D_E_L_E_T_ <> '*' "
cQuery += " ORDER BY CNB.CNB_NUMERO,CNB.CNB_ITEM"

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CNBTMP", .F., .F. )

For nx:=1 to len(aStrucCNB)
	if CNBTMP->(FieldPos(aStrucCNB[nx,1])) > 0 .And. aStrucCNB[nx,2] <> "C"
		TCSetField( "CNBTMP", aStrucCNB[nx,1], aStrucCNB[nx,2], aStrucCNB[nx,3], aStrucCNB[nx,4] )
	endif
Next

cFilCod := xFilial("CNA")

TotPlH := CNATMP->(FCount())//Total de campos do CNA

While !CNATMP->(Eof())

	nPlanT++   	 	//Total de planilhas
	nIt      := 1 	//Total de itens
	nMotPlan := 0 	//Valor total da planilha
	nVlTReal := 0 //Valor já realizado
	nTotPlI  := CNB->(FCount())	//Total de campos do CNB
	cEspCtr := If(Empty(CNATMP->CNA_CLIENT),"1","2")

	aSize(aNPlanI,nPlanT)
	aNPlanI[nPlanT] := {}

	nPosPlan := aScan(aPlan,{|x| x[1]==CNATMP->CNA_NUMERO})

	While !CNBTMP->(Eof()) .And. CNBTMP->CNB_NUMERO == CNATMP->CNA_NUMERO
		aRecParc:={}
		nVlTReal := 0
		//-- O vetor areman contem os produtos que estao passando pelo processo remanescente, portanto nao gere contrato com esses produtos
		If	!Empty(aReman) .And. AScan(aReman,{|x| x[3]==CNBTMP->CNB_PRODUT})>0
			//-- houve recebimento parcial
			If	CNBTMP->CNB_SLDREC > 0 .And. CNBTMP->CNB_SLDREC <= CNBTMP->CNB_QUANT
				//-- Ex: CNB_QUANT( 100 ) - saldo a receber CNB_SLDREC( 97 ) = recebeu 3
				aRecParc:={CNBTMP->CNB_QUANT-CNBTMP->CNB_SLDREC}
			EndIf
		EndIf

		dbSelectArea("CNB")
		dbSetOrder(1)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Altera itens quando revisao, ou gera uma copia      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lRevisad
			RecLock("CNB",.T.)
		Else
			If nRevRtp == 2
				dbSeek(xFilial("CNB")+cContra+cNRevisa+CNBTMP->CNB_NUMERO+CNBTMP->CNB_ITEM)
			Else
				dbGoTo(CNBTMP->RECNO)
			EndIf
         	RecLock("CNB",.F.)
  		EndIf

		//Posiciona o array aitens confome item corrente


		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Preenche campos do CNB                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 		For nx:=1 to nTotPlI
			cField := AllTrim( CNB->( FieldName(nX) ) )
 			If (nPosField := aScan(aHeader,{|x| AllTrim(x[2]) == cField})) > 0 .And. nPosPlan > 0 .And. (nIt:= aScan(aItens[nPosPlan],{|x| AllTrim(x[1]) == CNBTMP->CNB_ITEM })) > 0
				if valtype(aItens[nPosPlan][nIt][nPosField]) <>  'U'
					FieldPut(nx,aItens[nPosPlan][nIt][nPosField])
				EndIf
			Else
                if CNBTMP->(FieldPos(aStrucCNB[nx,1])) > 0
					FieldPut(nx,CNBTMP->&(CNB->( FieldName(nX) )))
				EndIf
			EndIf
		Next

		CNB->CNB_REVISA := cNRevisa
		If	!Empty(aRecParc)
			CNB->CNB_QUANT := aRecParc[1]
			CNB->CNB_VLTOT := CNB->CNB_QUANT*CNB->CNB_VLUNIT
			CNB->CNB_SLDREC:= 0
			CNB->CNB_SLDMED:= 0
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Preenche campos alterados na revisao                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nPosPlan > 0 .And. nIt >0
			If !aItens[nPosPlan][nIt][len(aHeader)+1]
				CNB->CNB_VLTOT  := aItens[nPosPlan][nIt][nPosVlTot]
				CNB->CNB_VLDESC := aItens[nPosPlan][nIt][nPosVDesc]+aItens[nPosPlan][nIt][nPosVODes]
				CNB->CNB_QUANT  := aItens[nPosPlan][nIt][nPosQtd]
				CNB->CNB_QTRDAC := aItens[nPosPlan][nIt][nPosQtdAc]
				CNB->CNB_QTRDRZ := aItens[nPosPlan][nIt][nPosQtdRd]
				CNB->CNB_QTDORI := aItens[nPosPlan][nIt][nPosQtdOr]
				CNB->CNB_PRCORI := aItens[nPosPlan][nIt][nPosPrcOr]
				CNB->CNB_DESC   := (CNB->CNB_VLDESC*100)/CNB->CNB_VLTOT//Calcula novo desconto

				If lReali
					If  CNBTMP->CNB_SLDMED == 0 //Somente realinha o item se o saldo para ser medido for maior que 0 e parametro MV_CNREALM='S'
						CNB->CNB_REALI := 0
						CNB->CNB_DTREAL:= CTOD("  /  /  ")
						CNB->CNB_VLTOTR:= 0
						nMotPlan	   += CNB->CNB_VLTOT
						lContinua      := .F.
					Else
						CNB->CNB_REALI := aItens[nPosPlan][nIt][nPosVlRel]
						CNB->CNB_DTREAL:= aItens[nPosPlan][nIt][nPosDtRel]
						CNB->CNB_VLTOTR:= (CNB->CNB_QTDMED*CNB->CNB_VLUNIT)+(CNB->CNB_SLDMED*CNB->CNB_REALI)//Calcula valor total realinhado
						lContinua := .T.
					EndIf

					If lContinua
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica se o item possui valor a ser recebido  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nPlani := aScan(aItAtd,{|x| x[1,1] == CNB->CNB_NUMERO})
						If nPlani > 0
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Considera apenas valores anteriores a data base ³
							//³ de realinhamento, pois as medicoes posteriores  ³
							//³ serao recalculadas                              ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							nItMed := 0
							aEval(aItAtd[nPlani],{|x| nItMed += If(x[2] == CNB->CNB_ITEM .AND. x[4] < DTOS(CNB->CNB_DTREAL),x[3],0)})
						Else
							nItMed := 0
						EndIf

						If lRealMed .And. (nItMed == 0)
							nVlTReal   := (CNB->CNB_SLDMED*(CNB->CNB_REALI-((CNB->CNB_REALI*CNB->CNB_DESC)/100))) +((CNB->CNB_QTDMED*(CNB->CNB_REALI-((CNB->CNB_REALI*CNB->CNB_DESC)/100)))-(CNB->CNB_REALI*(CNB->CNB_QUANT-CNB->CNB_SLDREC)))+(CNB->CNB_VLUNIT*(CNB->CNB_QUANT-CNB->CNB_SLDREC)) //Calcula valor total realinhado
						Else
							nVlTReal   := (CNB->CNB_QTDMED*(CNB->CNB_VLUNIT-((CNB->CNB_VLUNIT*CNB->CNB_DESC)/100)))+(CNB->CNB_SLDMED*(CNB->CNB_REALI-((CNB->CNB_REALI*CNB->CNB_DESC)/100)))//Calcula valor total realinhado
						EndIf
					EndIf
				EndIf

				//Limpa readequacao
				CNB->CNB_QTREAD := 0
				CNB->CNB_VLREAD := 0
				CNB->CNB_VLRDGL := 0

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Nao sera atualizado se for item de historico que passou por revisao de realinhamento ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				CNB->CNB_SLDMED += (CNB->CNB_QUANT-CNB->CNB_QTDORI)-(CNBTMP->CNB_QUANT-CNB->CNB_QTDORI)
				CNB->CNB_SLDREC += (CNB->CNB_QUANT-CNB->CNB_QTDORI)-(CNBTMP->CNB_QUANT-CNB->CNB_QTDORI)

				if CNB->CNB_QTRDAC > 0
					If lReadq
						CNB->CNB_QTREAD := CNB->CNB_QTRDAC	//Quantidade readequada
						CNB->CNB_VLREAD := CNB->CNB_QTRDAC*CNB->CNB_VLUNIT	//Valor readequado
						CNB->CNB_VLRDGL := CNB->CNB_QTRDAC*(CNB->CNB_VLUNIT-((CNB->CNB_VLUNIT*CNB->CNB_DESC)/100))	//Valor readequado global
					Endif
				elseif CNB->CNB_QTRDRZ > 0
					If lReadq
						CNB->CNB_QTREAD := CNB->CNB_QTRDRZ	//Quantidade readequada
						CNB->CNB_VLREAD := CNB->CNB_QTRDRZ*CNB->CNB_VLUNIT	//Valor readequado
						CNB->CNB_VLRDGL := CNB->CNB_QTRDRZ*(CNB->CNB_VLUNIT-((CNB->CNB_VLUNIT*CNB->CNB_DESC)/100))	//Valor readequado global
					Endif
				EndIf
			Else
				dbDelete()
			EndIf
		Else
			If lRevisad .And. nRevRtp == 1  .And. lReali
				lCalcReal := .T.
				If lRealMed
					nVlTReal   := (CNB->CNB_SLDMED*(CNB->CNB_REALI-((CNB->CNB_REALI*CNB->CNB_DESC)/100))) +((CNB->CNB_QTDMED*(CNB->CNB_REALI-((CNB->CNB_REALI*CNB->CNB_DESC)/100)))-(CNB->CNB_REALI*(CNB->CNB_QUANT-CNB->CNB_SLDREC)))+(CNB->CNB_VLUNIT*(CNB->CNB_QUANT-CNB->CNB_SLDREC)) //Calcula valor total realinhado
				Else
					nVlTReal   := (CNB->CNB_QTDMED*(CNB->CNB_VLUNIT-((CNB->CNB_VLUNIT*CNB->CNB_DESC)/100)))+(CNB->CNB_SLDMED*(CNB->CNB_REALI-((CNB->CNB_REALI*CNB->CNB_DESC)/100)))//Calcula valor total realinhado
				EndIf
			EndIf

			CNB->CNB_QTDORI := CNB->CNB_QUANT
			CNB->CNB_PRCORI := CNB->CNB_VLUNIT
		EndIf

		If !deleted()
			If !lCalcReal .And. (!lReali .Or. nPosPlan == 0)
				nMotPlan+=CNB->CNB_VLTOT-CNB->CNB_VLDESC
			Else
				nMotPlan +=nVlTReal
			EndIf
		EndIf

		MsUnLock()

		nIt++
		CNBTMP->(dbSkip())
	EndDo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica e inclui itens adicionados nas planilhas   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTpRev == DEF_ADITI
	  	If nPosPlan > 0 .And. len(aItens[nPosPlan]) > nIt-1
	  		For nX:=nIt to len(aItens[nPosPlan])
	  			If !aItens[nPosPlan][nX][len(aHeader)+1]
	  				// Verifica se o item ja existe
	  				CNB->(dBSetOrder(1))
	  				If !CNB->(DbSeek(xFilial('CNB')+CNATMP->CNA_CONTRA+cNRevisa+CNATMP->CNA_NUMERO+aItens[nPosPlan,nX,nPosIt]))
		  				RecLock("CNB",.T.)
		  			Else
		  				RecLock("CNB",.F.)
		  			Endif
		  				CNB->CNB_FILIAL := xFilial("CNB")
		  				nplmn:=0
		  				For nplmn:=1 to FCount()
		  					If aScan(aHeader,{|x| AllTrim(x[2])==CNB->(FieldName(nplmn))})>0
		  						FieldPut(nplmn,aItens[nPosPlan,nX,aScan(aHeader,{|x| x[2]==CNB->(FieldName(nplmn))})])
		  					EndIf
		  				Next
		  				CNB->CNB_NUMERO := CNATMP->CNA_NUMERO
		  				CNB->CNB_REVISA := cNRevisa
			  			CNB->CNB_CONTRA := CNATMP->CNA_CONTRA
						CNB->CNB_DTCAD  := dDataBase
						CNB->CNB_SLDMED := CNB->CNB_QUANT
						CNB->CNB_SLDREC := CNB->CNB_QUANT
						CNB->CNB_DTANIV := dDataBase
						CNB->CNB_DESC   := aItens[nPosPlan,nX,nPosDesc]
						CNB->CNB_VlDESC := aItens[nPosPlan,nX,nPosVDesc]
					MsUnLock()
	  				nMotPlan+=CNB->CNB_VLTOT-CNB->CNB_VLDESC
	  			EndIf
	  		Next
	  	EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza ou gera copia das planilhas                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("CNA")
	dbSetOrder(1)
	if !lRevisad
	   RecLock("CNA",.T.)
	Else
		dbSeek(xFilial("CNA")+cContra+cNRevisa+CNATMP->CNA_NUMERO)
		RecLock("CNA",.F.)
	EndIf

   nTotPlH := CNA->( FCount() )//Total de campos da planilha

	for nx:=1 to nTotPlH
		If  aStrucCNA[nx,2]<>"M"
			FieldPut(nx,CNATMP->&(CNA->( FieldName(nX) )))
		EndIf
	Next

	//Calcula aditivo
	nValAdit += nMotPlan-CNA->CNA_VLTOT
	nSldAdit += (nMotPlan-CNA->CNA_VLTOT)

	CNA->CNA_REVISA := cNRevisa
	CNA->CNA_SALDO  += (nMotPlan-CNA->CNA_VLTOT)
	CNA->CNA_VLTOT  := nMotPlan

	MsUnlock()

	CNATMP->(dbSkip())
EndDo

//-- Grava localizacoes fisicas
If ValType(aPlan)=="A"
	CNB->(dbSetOrder(1))
	AGW->(dbSetOrder(2))
	For nX := 1 To Len(aPlan)
		If ValType(aTail(aPlan[nX])) == "A"
			For nIt := 1 To Len(aTail(aPlan[nX]))
				If CNB->(dbSeek(xFilial("CNB")+cContra+cNRevisa+aPlan[nX,1]+aTail(aPlan[nX])[nIt,1])) .And. CNB->CNB_BASINS == '1'
					RecLock("AGW",!AGW->(dbSeek(xFilial("AGW")+cContra+aPlan[nX,1]+aTail(aPlan[nX])[nIt,1])))
					For nY := 1 To Len(aTail(aPlan[nX])[nIt,2])
						AGW->&(aTail(aPlan[nX])[nIt,2,nY,1]) := aTail(aPlan[nX])[nIt,2,nY,2]
					Next nY
					AGW->AGW_FILIAL := xFilial("AGW")
					AGW->AGW_PLANIL := CNB->CNB_NUMERO
					AGW->AGW_PRODUT := CNB->CNB_PRODUT
					AGW->(MsUnLock())
				ElseIf AGW->(dbSeek(xFilial("AGW")+cContra+aPlan[nX,1]+aTail(aPlan[nX])[nIt,1]))
					RecLock("AGW",.F.)
					AGW->(dbDelete())
					AGW->(MsUnLock())
				EndIf
			Next nIt
		EndIf
	Next nX
EndIf

CNBTMP->( dbCloseArea() )
CNATMP->( dbCloseArea() )

Return nPlanT
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³CN140VldQtd³ Autor ³ Marcelo Custodio      ³ Data ³15.02.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Rotina responsavel pela alteracao de quantidade dos itens   ³±±
±±³          ³ das planilhas, executa validacao especifica para o programa ³±±
±±³          ³ CNTA140                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CN140VldQtd()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CN140VldQtd()

Local lRet     := .T.
Local lRotAuto := Type("lMsHelpAuto") == "L" .And. lMsHelpAuto
Local nPosSld  := 0
Local nPosQOri := 0
Local nDif     := 0
Local nPosAcre := 0
Local nPosDecr := 0
Local nPosODesc:= 0	//Desconto Original
Local nPosOVDes:= 0	//Valor Desconto original
Local nPosNDesc:= 0	//Novo Desconto
Local nPosNVDes:= 0	//Novo Valor de Desconto
Local nPosVlUn := 0	//Valor unitario
Local nPosVlTot:= 0
Local nPosQtd  := 0
Local nX       := 0
Local nTotItens:= 0
Local nPlanVlT := 0

//Rotina especifica para revisao
If FunName() == "CNTA140" .And. !lRotAuto
	nPlanVlT := Posicione("CNA",1,xFilial("CNA")+cContra+cRevAtu,"CNA_VLTOT")
	nPosSld  := aScan(oGetDad1:aHeader,{|x| x[2] == "CNB_QTDMED"})
	nPosQOri := aScan(oGetDad1:aHeader,{|x| x[2] == "CNB_QTDORI"})

	lRet := (M->CNB_QUANT >= oGetDad1:aCols[oGetDad1:nAt][nPosSld])

	If lRet
		if cModo == "1"		//Quando for apenas acrescimo
			lRet     := (M->CNB_QUANT >= oGetDad1:aCols[oGetDad1:nAt][nPosQOri])
		ElseIf cModo == "2"	//Quando for apenas decrescimo
			lRet     := (M->CNB_QUANT <= oGetDad1:aCols[oGetDad1:nAt][nPosQOri])
		EndIf
	EndIf

	If lRet
		nPosAcre  := aScan(oGetDad1:aHeader,{|x| x[2] == "CNB_QTRDAC"})
		nPosDecr  := aScan(oGetDad1:aHeader,{|x| x[2] == "CNB_QTRDRZ"})
		nPosNDesc := aScan(oGetDad1:aHeader,{|x| x[2] == DEF_NDESC})
		nPosNVDes := aScan(oGetDad1:aHeader,{|x| x[2] == DEF_NVLDESC})
		nPosODesc := aScan(oGetDad1:aHeader,{|x| x[2] == DEF_DESCNA})
		nPosOVDes := aScan(oGetDad1:aHeader,{|x| x[2] == DEF_VLDECNA})
		nPosVlUn  := aScan(oGetDad1:aHeader,{|x| x[2] == "CNB_VLUNIT"})
		nPosVlTot := aScan(oGetDad1:aHeader,{|x| x[2] == "CNB_VLTOT"})
		nPosQtd   := aScan(oGetDad1:aHeader,{|x| x[2] == "CNB_QUANT"})

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Calcula diferenca                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nDif := M->CNB_QUANT - oGetDad1:aCols[oGetDad1:nAt][nPosQOri]

		nTotItens := 0
   		For nx := 1 to Len(oGetDad1:aCols)
  			If nx != n
 				nTotItens += oGetDad1:aCols[nx,nPosQtd]*oGetDad1:aCols[nx,nPosVlUn]-((ogetDad1:aCols[nx,nPosVlUn]*ogetDad1:aCols[nx,nPosNDesc])/100)
 			EndIf
		Next

		nVlPAtu := nTotItens // valor dos demais itens

		if nDif > 0
			oGetDad1:aCols[oGetDad1:nAt][nPosAcre] := nDif
			oGetDad1:aCols[oGetDad1:nAt][nPosDecr] := 0
			ogetDad1:aCols[oGetDad1:nAt][nPosNVDes]:= ((nDif*ogetDad1:aCols[oGetDad1:nAt][nPosVlUn])*ogetDad1:aCols[oGetDad1:nAt][nPosNDesc])/100
			ogetDad1:aCols[oGetDad1:nAt][nPosOVDes]:= (((M->CNB_QUANT-nDif)*ogetDad1:aCols[oGetDad1:nAt][nPosVlUn])*ogetDad1:aCols[oGetDad1:nAt][nPosODesc])/100
		 	nVlPAtu += M->CNB_QUANT*(ogetDad1:aCols[oGetDad1:nAt][nPosVlUn]-((ogetDad1:aCols[oGetDad1:nAt][nPosVlUn]*ogetDad1:aCols[oGetDad1:nAt][nPosNDesc])/100))
		 	If (nPlanVlT-nVlPAtu >0) .And. (nPlanVlT-nVlPAtu <=0.01)
		  		nVlPAtu += nPlanVlT-nVlPAtu
			EndIf
		Else
			oGetDad1:aCols[oGetDad1:nAt][nPosDecr] := nDif*-1
			oGetDad1:aCols[oGetDad1:nAt][nPosAcre] := 0
			ogetDad1:aCols[oGetDad1:nAt][nPosNVDes]:= 0
			ogetDad1:aCols[oGetDad1:nAt][nPosOVDes]:= ((M->CNB_QUANT*ogetDad1:aCols[oGetDad1:nAt][nPosVlUn])*ogetDad1:aCols[oGetDad1:nAt][nPosODesc])/100
			nVlPAtu += M->CNB_QUANT*(ogetDad1:aCols[oGetDad1:nAt][nPosVlUn]-((ogetDad1:aCols[oGetDad1:nAt][nPosVlUn]*ogetDad1:aCols[oGetDad1:nAt][nPosODesc])/100))
		EndIf
	EndIf
	oVlPAtu:Refresh()
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³CN140AtuFsc ³ Autor ³ Marcelo Custodio      ³ Data ³23.08.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Calcula os valores das parcelas financeiras com base no       ³±±
±±³          ³cronograma fisico, ao finalizar revisao do tipo realinhamento ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CN140AtuFsc(cExp01,cExp02)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cExp01 - Codigo do contrato                                   ³±±
±±³          ³cExp02 - Codigo da revisao                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CN140AtuFsc(cContra,cRevisa,lReali,cORevisa)
Local cQuery   := ""
Local cAliasCNF:= ""
Local cAliasCNS:= ""
Local cPlanAtu := ""
Local cPlanAnt := ""
Local nVlUnto  := 0
Local nVlUnt   := 0
Local nQtdTot  := 0
Local lRealMed := (GetNewPar( "MV_CNREALM", "S" ) == "S")
Local aReali   := {}
Local nParc    := 0
Local nAcmVlr  := 0
Local nAcmSld  := 0
Local cUltParc := ""
Local nTotPlan := 0
Local nTotDistr:= 0
Local nDifArred:= 0

DEFAULT lReali := .F.
DEFAULT cORevisa := ""

cAliasCNF := GetNextAlias()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona os itens e parcelas realinhados                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT CNF.CNF_CONTRA,CNF.CNF_REVISA,CNF.CNF_NUMERO, CNF.CNF_PARCEL, CNF.R_E_C_N_O_ as RECNO "
cQuery += "  FROM "+RetSQLName("CNF")+" CNF "
cQuery += " WHERE  CNF.CNF_FILIAL = '"+xFilial("CNF")+"'"
cQuery += "   AND CNF.CNF_CONTRA = '"+cContra+"'"
cQuery += "   AND CNF.CNF_REVISA = '"+cRevisa+"'"
cQuery += "   AND CNF.D_E_L_E_T_ = ' ' "
cQuery += "   ORDER BY CNF.CNF_CONTRA,CNF.CNF_REVISA,CNF.CNF_NUMERO, CNF.CNF_PARCEL"

cQuery := ChangeQuery( cQuery )
cAlias := GetNextAlias()
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAliasCNF, .F., .F. )

// Seleciona o codigo da ultima parcela
If Select(cAliasCNF) > 0
	CNF->(DbSetOrder(1))
	CNF->(dbGoTo((cAliasCNF)->RECNO))
	While CNF->(!Eof()) .And. CNF->CNF_FILIAL == xFilial("CNF") .And. CNF->CNF_CONTRA == cContra .And. CNF->CNF_REVISA == cRevisa
		cUltParc := CNF->CNF_PARCEL
		CNF->(dbSkip())
	EndDo
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega o cronograma fisico do contrato             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAliasCNS := GetNextAlias()
cQuery := "SELECT CNS.CNS_CONTRA,CNS.CNS_REVISA,CNS.CNS_CRONOG, CNS.CNS_PARCEL ,CNS.CNS_ITEM, CNS.CNS_SLDQTD, CNS.CNS_RLZQTD, CNS.CNS_PRVQTD,CNS.R_E_C_N_O_ as RECNO , "
cQuery += "       CNS.CNS_ITOR,  "
cQuery += "       CNB.CNB_VLUNIT, CNB.CNB_REALI, CNB.CNB_SLDREC,CNB.CNB_SLDMED, CNB.CNB_DESC, CNB.CNB_NUMERO "
cQuery += "  FROM "+RetSQLName("CNS")+" CNS ,"+ RetSQLName("CNB")+" CNB "
cQuery += " WHERE CNS.CNS_FILIAL = '"+xFilial("CNS")+"'"
cQuery += "   AND CNB.CNB_FILIAL = '"+xFilial("CNB")+"'"
cQuery += "   AND CNS.CNS_CONTRA = '"+cContra+"'"
cQuery += "   AND CNS.CNS_REVISA = '"+cRevisa+"'"
cQuery += "   AND CNS.CNS_CONTRA = CNB.CNB_CONTRA "
cQuery += "   AND CNS.CNS_REVISA = CNB.CNB_REVISA "
cQuery += "   AND CNS.CNS_PLANI  = CNB.CNB_NUMERO "
cQuery += "   AND CNS.CNS_ITEM   = CNB.CNB_ITEM   "
cQuery += "   AND CNB.D_E_L_E_T_ = ' ' "
cQuery += "   AND CNS.D_E_L_E_T_ =' '"
cQuery += "   ORDER BY CNS.CNS_CONTRA,CNS.CNS_REVISA,CNS.CNS_CRONOG, CNS.CNS_PARCEL ,CNS.CNS_ITEM "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasCNS,.F.,.T.)

TCSetField(cAliasCNS,"CNS_RLZQTD","N",TamSX3("CNB_VLUNIT")[1],TamSX3("CNB_VLUNIT")[2])
TCSetField(cAliasCNS,"CNS_SLDQTD","N",TamSX3("CNB_REALI")[1] ,TamSX3("CNB_REALI")[2])
TCSetField(cAliasCNS,"CNS_PRVQTD","N",TamSX3("CNB_DESC")[1]  ,TamSX3("CNB_DESC")[2])
TCSetField(cAliasCNS,"CNB_VLUNIT","N",TamSX3("CNB_VLUNIT")[1],TamSX3("CNB_VLUNIT")[2])
TCSetField(cAliasCNS,"CNB_REALI" ,"N",TamSX3("CNB_REALI")[1] ,TamSX3("CNB_REALI")[2])
TCSetField(cAliasCNS,"CNB_DESC"  ,"N",TamSX3("CNB_DESC")[1]  ,TamSX3("CNB_DESC")[2])


dbSelectArea("CNF")
While !(cAliasCNF)->(Eof())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona na parcela do cronograma                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CNF->(dbGoTo((cAliasCNF)->RECNO))


	While !(cAliasCNS)->(Eof())  .And. ((cAliasCNS)->CNS_CONTRA+(cAliasCNS)->CNS_REVISA+(cAliasCNS)->CNS_CRONOG+(cAliasCNS)->CNS_PARCEL==(cAliasCNF)->CNF_CONTRA+(cAliasCNF)->CNF_REVISA+(cAliasCNF)->CNF_NUMERO+(cAliasCNF)->CNF_PARCEL)
		CNS->(dbGoTo((cAliasCNS)->RECNO))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Calcula valores unitarios, original e realinhado           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nVlUnto := (cAliasCNS)->CNB_VLUNIT-(((cAliasCNS)->CNB_VLUNIT*(cAliasCNS)->CNB_DESC)/100)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Tratamento para itens que nao foram selecionados para o realinhamento        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (cAliasCNS)->CNB_REALI-(((cAliasCNS)->CNB_REALI*(cAliasCNS)->CNB_DESC)/100)> 0
			nVlUnt := (cAliasCNS)->CNB_REALI-(((cAliasCNS)->CNB_REALI*(cAliasCNS)->CNB_DESC)/100)
		Else
			nVlUnt := (cAliasCNS)->CNB_VLUNIT-(((cAliasCNS)->CNB_VLUNIT*(cAliasCNS)->CNB_DESC)/100)
		EndIf

   		nQtdTot := CN140PrEnt(cContra,cORevisa,lRealMed,CNF->CNF_COMPET,(cAliasCNS)->CNS_ITEM)


   		nParc++
		If CNS->CNS_SLDQTD > 0 .and. CNS->CNS_RLZQTD == 0
			nAcmVlr += Round(CNS->CNS_SLDQTD*nVlUnt,TamSX3("CNS_SLDQTD")[2])
			nAcmSld += Round(CNS->CNS_SLDQTD*nVlUnt,TamSX3("CNS_SLDQTD")[2])
		EndIf

        If CNS->CNS_SLDQTD == 0
           nAcmVlr += Round(CNS->CNS_RLZQTD*nVlUnto,TamSX3("CNS_RLZQTD")[2])
        EndIf

        If CNS->CNS_SLDQTD > 0 .and. CNS->CNS_RLZQTD > 0
           nAcmVlr += (Round(CNS->CNS_RLZQTD*nVlUnto,TamSX3("CNS_RLZQTD")[2])+ Round(CNS->CNS_SLDQTD*nVlUnt,TamSX3("CNS_SLDQTD")[2]))
           nAcmSld += Round(CNS->CNS_SLDQTD*nVlUnt,TamSX3("CNS_SLDQTD")[2])
        EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Considera no array os itens já medidos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty((cAliasCNS)->CNS_ITOR)
			Aadd(aReali,(cAliasCNS)->CNS_RLZQTD)
		EndIf

		//Considera as quantidades parcialmente entregues
		If !Empty(aReali)
			If !Empty(aReali[Len(aReali)]) .And. aReali[Len(aReali)] == (cAliasCNS)->CNS_RLZQTD .And. (cAliasCNS)->CNS_RLZQTD>0 .And. (cAliasCNS)->CNS_SLDQTD>0 .And. Empty((cAliasCNS)->CNS_ITOR)
			 	nAcmVlr  += CNS->CNS_RLZQTD*(nVlUnt-nVlUnto)
				nAcmSld  += CNS->CNS_RLZQTD*(nVlUnt-nVlUnto)
			EndIf
		EndIF



		//Executado quando parametro MV_CNREALM = S
		If lRealMed .And. lReali .And. nQtdTot== 0 .And. CNF->CNF_VLREAL > 0 .And. (cAliasCNS)->CNB_SLDREC<>(cAliasCNS)->CNB_SLDMED
			vPrevAnt:= (CNS->CNS_RLZQTD*nVlUnto)+(CNS->CNS_SLDQTD*nVlUnto)
			vPrevPos:= (CNS->CNS_RLZQTD*nVlUnt)+(CNS->CNS_SLDQTD*nVlUnt)

			If nAcmSld == 0
				nAcmVlr += (vPrevPos-vPrevAnt)-(cAliasCNS)->CNS_SLDQTD*nVlUnto
				nAcmSld:= nAcmVlr+nAcmSld
			EndIf

			If nAcmSld > 0 .And. CNS->CNS_SLDQTD > 0
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Soma valor realinhado              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			  	nAcmVlr := CNS->CNS_SLDQTD*nVlUnt
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Retorna com valor antigo no saldo  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nAcmSld := CNS->CNS_SLDQTD*nVlUnt
				nAcmVlr  := CNF->CNF_VLREAL+nAcmSld
			EndIf

		EndIf

		cPlanAtu:= CNF->CNF_NUMERO
		(cAliasCNS)->(dbSkip())
	EndDo

	RecLock("CNF",.F.)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Subtrai valor original             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CNF->CNF_VLPREV := nAcmVlr
		CNF->CNF_SALDO  := nAcmSld

		//Calcula Valor Total Distribuido entre as Parcelas
		If !Empty(cPlanAnt) .And. cPlanAtu != cPlanAnt
			nTotDistr := 0
		EndIf
		nTotDistr += Round(nAcmVlr,2)

		//Quando for a ultima parcela a realinhar verificar se houve diferença de arredondamento
		If CNF->CNF_PARCEL == cUltParc .And. !lRealMed
			nTotPlan := Posicione("CNA",1,xFilial("CNA")+cContra+cRevisa+CNS->CNS_PLANI,"CNA_VLTOT")
			nDifArred := nTotPlan - nTotDistr
			CNF->CNF_VLPREV:= CNF->CNF_VLPREV+ nDifArred
			CNF->CNF_SALDO := CNF->CNF_SALDO + nDifArred
		Endif


	MsUnLock()

	nParc:=0
	nAcmVlr := 0
	nAcmSld := 0
	cPlanAnt:= CNF->CNF_NUMERO
	(cAliasCNF)->(dbSkip())
EndDo

(cAliasCNS)->(dbCloseArea())
(cAliasCNF)->(dbCloseArea())
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³CN140GerCt  ³ Autor ³ Marcelo Custodio      ³ Data ³04.12.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Salva alteracoes dos cronogramas contabeis                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CNTA140GerCt(aExp01,cExp02,cExp03,cExp04)                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aExp01 - Itens dos cronogramas contabeis                     ³±±
±±³          ³ cExp02 - Codigo do contrato                                  ³±±
±±³          ³ cExp03 - Codigo da revisao original                          ³±±
±±³          ³ cExp04 - Codigo da nova revisao gerada                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CN140GerCt(aItensCtb,cContra,cRevisa,cNRevisa)

Local nX
Local nY
Local nZ

Local cFilCNV := xFilial("CNV")
Local cFilCNW := xFilial("CNW")
Local cQuery  := ""
Local cCrons  := ""
Local cPoName := ""

Local aNCron := {}//Armazena cronogramas nao alterados
Local aArea  := GetArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Quando em alteracao                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRevisad
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza variavel de revisao, para a revisao gerada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("CN9")
	dbSetORder(1)
	If dbSeek(xFilial("CN9")+cContra+cRevisa) .And. !Empty(CN9->CN9_REVATU)
		cNRevisa := CN9->CN9_REVATU
	EndIf

	For nX:=1 to Len(aCronCtb)
		cCrons += "'"+aCronCtb[nX]+"',"
	Next

	cCrons:=SubStr(cCrons,1,len(cCrons)-1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Seleciona cronogramas fisicos              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := "SELECT CNW.R_E_C_N_O_ as RECNO "
	cQuery += "  FROM "+RetSQLName("CNW")+" CNW "
	cQuery += " WHERE CNW.CNW_FILIAL = '"+cFilCNW+"'"
	cQuery += "   AND CNW.CNW_NUMERO in ("+cCrons+")"
	cQuery += "   AND CNW.CNW_CONTRA = '"+cContra+"'"
	cQuery += "   AND CNW.CNW_REVISA = '"+cNRevisa+"'"
	cQuery += "   AND CNW.D_E_L_E_T_ = ' ' "

	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CNWTMP", .F., .F. )

	dbSelectArea("CNW")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Apaga cronogramas alterados                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !CNWTMP->(Eof())
		dbGoTo(CNWTMP->RECNO)
		RecLock("CNW")
			dbDelete()
		MsUnlock()

		CNWTMP->(dbSkip())
	EndDo

	CNWTMP->(dbCloseArea())

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Filtra cronogramas alterados                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := "SELECT CNV.R_E_C_N_O_ as RECNO "
	cQuery += "  FROM "+RetSQLName("CNV")+" CNV "
	cQuery += " WHERE CNV.CNV_FILIAL = '"+cFilCNV+"'"
	cQuery += "   AND CNV.CNV_NUMERO in ("+cCrons+")"
	cQuery += "   AND CNV.CNV_CONTRA = '"+cContra+"'"
	cQuery += "   AND CNV.CNV_REVISA = '"+cNRevisa+"'"
	cQuery += "   AND CNV.D_E_L_E_T_ <> '*' "
	cQuery += " ORDER BY CNV.CNV_NUMERO"

	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CNVTMP", .F., .F. )

	dbSelectArea("CNV")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Apaga cronogramas alterados                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !CNVTMP->(Eof())
		dbGoTo(CNVTMP->RECNO)
		RecLock("CNV")
			dbDelete()
		MsUnlock()

		CNVTMP->(dbSkip())
	EndDo

	CNVTMP->(dbCloseArea())
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona cronogramas originais                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT * "
cQuery += "  FROM "+RetSQLName("CNV")+" CNV "
cQuery += " WHERE CNV.CNV_FILIAL = '"+cFilCNV+"'"
cQuery += "   AND CNV.CNV_CONTRA = '"+cContra+"'"
cQuery += "   AND CNV.CNV_REVISA = '"+cRevisa+"'"
cQuery += "   AND CNV.D_E_L_E_T_ <> '*' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CNVTMP", .F., .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza cronogramas alterados                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !CNVTMP->(Eof())
	nX := aScan(aCronCtb,CNVTMP->CNV_NUMERO)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o cronograma foi alterado               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nX > 0
		RecLock("CNV",.T.)
			For nY:=1 to FCount()
				cPoName := FieldName(nY)
				Do Case
					Case cPoName == "CNV_FILIAL"
						CNV->CNV_FILIAL := cFilCNV
					Case cPoName == "CNV_REVISA"
						CNV->CNV_REVISA := cNRevisa
					OtherWise
						FieldPut(nY,CNVTMP->&(cPoName))
				End Case
			Next
		MsUnlock()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Altera valores do cronograma                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nY:=1 to len(aItensCtb[nX])
			RecLock("CNW",.T.)
				For nZ:=1 to len(aHeaderCt)
					CNW->&(aHeaderCt[nZ,2]) := aItensCtb[nX,NY,nZ]
				Next
				CNW->CNW_CONTRA := cContra
				CNW->CNW_REVISA := cNRevisa
				CNW->CNW_NUMERO := aCronCtb[nX]
				CNW->CNW_FILIAL := cFilCNW
			MsUnlock()
		Next
	ElseIf !lRevisad
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Adiciona cronograma para geracao de copia           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAdd(aNCron,CNVTMP->CNV_NUMERO)
	EndIf
	CNVTMP->(dbSkip())
EndDo

CNVTMP->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Realiza alteracao de cronogramas                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If len(aNCron) > 0
	CN140CopCtb(cContra,cRevisa,cNRevisa,@aNCron)
EndIf

RestArea(aArea)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³CN140CopCtb ³ Autor ³ Marcelo Custodio      ³ Data ³04.12.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Copia os cronogramas contabeis                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CNTA140CopCtb(cExp01,cExp02,cExp03,aExp04)                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp01 - Codigo do contrato                                  ³±±
±±³          ³ cExp02 - Codigo da revisao                                   ³±±
±±³          ³ cExp03 - Codigo da nova revisao                              ³±±
±±³          ³ aExp04 - Array com os cronogramas que serao copiados - opc.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CN140CopCtb(cContra,cRevisa,cNRevisa,aCron)
Local nX       := 0
Local aAreaCN9 := {}
Local cCrons   := ""
Local aStrucCNV:= CNV->(dbStruct())
Local aStrucCNW:= CNW->(dbStruct())

DEFAULT aCron := {}

If len(aCron) > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta sequencia para filtro dos cronogramas         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX:=1 to Len(aCron)
		cCrons += "'"+aCron[nX]+"',"
	Next

	cCrons:=SubStr(cCrons,1,len(cCrons)-1)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Quando em alteracao                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRevisad
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza variavel de revisao, para a revisao gerada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAreaCN9 := CN9->(GetArea())
	dbSelectArea("CN9")
	dbSetOrder(1)
	If dbSeek(xFilial("CN9")+cContra+cRevisa) .And. !Empty(CN9->CN9_REVATU)
		cNRevisa := CN9->CN9_REVATU
	EndIf
	RestArea(aAreaCN9)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Filtra as parcelas dos cronogramas contabeis        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := "SELECT CNW.R_E_C_N_O_ as RECNO "
	cQuery += "  FROM "+RetSQLName("CNW")+" CNW "
	cQuery += " WHERE CNW.CNW_FILIAL = '"+xFilial("CNW")+"'"
	cQuery += "   AND CNW.CNW_CONTRA = '"+cContra+"'"
	cQuery += "   AND CNW.CNW_REVISA = '"+cNRevisa+"'"
	If !Empty(cCrons)//Filtra cronogramas que serao copiados
		cQuery += " AND CNW.CNW_NUMERO in ("+ cCrons +")"
	EndIF
	cQuery += " AND CNW.D_E_L_E_T_ = ' '"

	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CNWTMP", .F., .F. )

	For nx:=1 to len(aStrucCNW)
		if CNWTMP->(FieldPos(aStrucCNW[nx,1])) > 0 .And. aStrucCNW[nx,2] <> "C"
			TCSetField( "CNWTMP", aStrucCNW[nx,1], aStrucCNW[nx,2], aStrucCNW[nx,3], aStrucCNW[nx,4] )
		endif
	Next
	dbSelectArea("CNW")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui cronograma fisico                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !CNWTMP->(Eof())
		dbGoTo(CNWTMP->RECNO)
		RecLock("CNW")
			dbDelete()
		MsUnlock()

		CNWTMP->(dbSkip())
	EndDo

	CNWTMP->(dbCloseArea())

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Filtra cronogramas da revisao                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := "SELECT CNV.R_E_C_N_O_ as RECNO "
	cQuery += "  FROM "+RetSQLName("CNV")+" CNV "
	cQuery += " WHERE CNV.CNV_FILIAL = '"+xFilial("CNV")+"'"
	cQuery += "   AND CNV.CNV_CONTRA = '"+cContra+"'"
	cQuery += "   AND CNV.CNV_REVISA = '"+cNRevisa+"'"
	cQuery += "   AND "
	If !Empty(cCrons)//Filtra cronogramas que serao copiados
		cQuery += " CNV.CNV_NUMERO in ("+ cCrons +") AND "
	EndIF
	cQuery += " CNV.D_E_L_E_T_ <> '*'"

	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CNVTMP", .F., .F. )

	For nx:=1 to len(aStrucCNV)
		if CNVTMP->(FieldPos(aStrucCNV[nx,1])) > 0 .And. aStrucCNV[nx,2] <> "C"
			TCSetField( "CNVTMP", aStrucCNV[nx,1], aStrucCNV[nx,2], aStrucCNV[nx,3], aStrucCNV[nx,4] )
		endif
	Next
	dbSelectArea("CNV")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Apaga cronogramas da revisao                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !CNVTMP->(Eof())
		dbGoTo(CNVTMP->RECNO)
		RecLock("CNV")
			dbDelete()
		MsUnlock()

		CNVTMP->(dbSkip())
	EndDo

	CNVTMP->(dbCloseArea())
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Filtra cronogramas da revisao original              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT CNV.* "
cQuery += "  FROM "+RetSQLName("CNV")+" CNV "
cQuery += " WHERE CNV.CNV_FILIAL = '"+xFilial("CNV")+"'"
cQuery += "   AND CNV.CNV_CONTRA = '"+cContra+"'"
cQuery += "   AND CNV.CNV_REVISA = '"+cRevisa+"'"
cQuery += "   AND "
If !Empty(cCrons)//Filtra cronogramas que serao copiados
	cQuery += " CNV.CNV_NUMERO in ("+ cCrons +") AND "
EndIF
cQuery += " CNV.D_E_L_E_T_ <> '*'"

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CNVTMP", .F., .F. )

For nx:=1 to len(aStrucCNV)
	If CNVTMP->(FieldPos(aStrucCNV[nx,1])) > 0 .And. aStrucCNV[nx,2] <> "C"
		TCSetField( "CNVTMP", aStrucCNV[nx,1], aStrucCNV[nx,2], aStrucCNV[nx,3], aStrucCNV[nx,4] )
	Endif
Next
dbSelectArea("CNV")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera copia dos cronogramas                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !CNVTMP->(Eof())
	RecLock("CNV",.T.)
		For nx:=1 to CNV->(FCount())
			If  aStrucCNV[nx,2]<>"M"
				FieldPut(nx,CNVTMP->&(CNV->( FieldName(nX) )))
			EndIf
		Next
		CNV->CNV_REVISA := cNRevisa
	MsUnlock()

	cQuery := "SELECT * "
	cQuery += "  FROM "+RetSQLName("CNW")+" CNW "
	cQuery += " WHERE CNW.CNW_FILIAL = '"+xFilial("CNW")+"'"
	cQuery += "   AND CNW.CNW_CONTRA = '"+cContra+"'"
	cQuery += "   AND CNW.CNW_REVISA = '"+cRevisa+"'"
	cQuery += "   AND CNW.CNW_NUMERO = '"+CNVTMP->CNV_NUMERO+"'"
	cQuery += "   AND CNW.D_E_L_E_T_ = ' '"

	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CNWTMP", .F., .F. )

	For nx:=1 to len(aStrucCNW)
		If CNWTMP->(FieldPos(aStrucCNW[nx,1])) > 0 .And. aStrucCNW[nx,2] <> "C"
			TCSetField( "CNWTMP", aStrucCNW[nx,1], aStrucCNW[nx,2], aStrucCNW[nx,3], aStrucCNW[nx,4] )
		Endif
	Next
	dbSelectArea("CNW")
	While !CNWTMP->(Eof())
		RecLock("CNW",.T.)
			For nX:=1 to CNW->( FCount() )
				If  aStrucCNW[nx,2]<>"M"
					FieldPut(nX,CNWTMP->&(CNW->( FieldName(nX) )))
				EndIf
			Next
			CNW->CNW_REVISA := cNRevisa
		MsUnlock()
		CNWTMP->(dbSkip())
	EndDo

	CNWTMP->(dbCloseArea())
	CNVTMP->(dbSkip())
EndDo

CNVTMP->(dbCLoseArea())

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³CN140AjuDt  ³ Autor ³ Marcelo Custodio      ³ Data ³23.10.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Corrige as datas das planilhas                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CN140AjuDt(cExp01,cExp02,dExp03,dExp04,lExp05)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cExp01 - Codigo do contrato                                   ³±±
±±³          ³cExp02 - Codigo da revisao                                    ³±±
±±³          ³dExp03 - Data fim original do contrato                        ³±±
±±³          ³dExp04 - Data fim atual do contrato                           ³±±
±±³          ³lExp05 - Informa se o contrato possui medicao eventual        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CN140AjuDt(cContra,cNRevisa,dFContra,dFAtu,lMedeve)
Local cQuery  := ""
Local cAlias  := GetNextAlias()
Local cAlias2 := ""

If lMedeve //Medicao eventual
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Seleciona as planilhas que possuirem vigencia igual ao contrato  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := "SELECT CNA.R_E_C_N_O_ AS RECNO "
	cQuery += "  FROM "+RetSQLName("CNA")+" CNA "
	cQuery += " WHERE CNA.CNA_FILIAL = '"+xFilial("CNA")+"'"
	cQuery += "   AND CNA.CNA_CONTRA = '"+cContra+"'"
	cQuery += "   AND CNA.CNA_REVISA = '"+cNRevisa+"'"
	cQuery += "   AND CNA.CNA_DTFIM  = '"+DTOS(dFContra)+"'"
	cQuery += "   AND CNA.D_E_L_E_T_ = ' '"

	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )

	While !( cAlias )->(Eof())
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza data final da planilha  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CNA->( dbGoto( (cAlias)->RECNO ) )
		RecLock("CNA",.F.)
			CNA->CNA_DTFIM := dFAtu
		MsUnlock()
		(cAlias)->(dbSkip())
	EndDo
Else//Contrato com cronograma
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Seleciona maior data dos cronogramas  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := "SELECT CNF.CNF_NUMERO,MAX(CNF.CNF_PRUMED) AS CNF_PRUMED "
	cQuery += "  FROM "+RetSQLName("CNF")+" CNF "
	cQuery += " WHERE CNF.CNF_FILIAL = '"+xFilial("CNF")+"'"
	cQuery += "   AND CNF.CNF_CONTRA = '"+cContra+"'"
	cQuery += "   AND CNF.CNF_REVISA = '"+cNRevisa+"'"
	cQuery += "   AND CNF.D_E_L_E_T_ = ' '"
	cQuery += " GROUP BY CNF.CNF_FILIAL, CNF.CNF_CONTRA, CNF.CNF_REVISA, CNF.CNF_NUMERO"

	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )

	TCSetField(cAlias,"CNF_PRUMED","D",8,0)

	cAlias2 := GetNextAlias()
	While !(cAlias)->(Eof())
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Seleciona planilha referente ao cronograma  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := "SELECT CNA.R_E_C_N_O_ AS RECNO "
		cQuery += "  FROM "+RetSQLName("CNA")+" CNA "
		cQuery += " WHERE CNA.CNA_FILIAL = '"+xFilial("CNA")+"'"
		cQuery += "   AND CNA.CNA_CONTRA = '"+cContra+"'"
		cQuery += "   AND CNA.CNA_REVISA = '"+cNRevisa+"'"
		cQuery += "   AND CNA.CNA_CRONOG = '"+(cAlias)->CNF_NUMERO+"'"
		cQuery += "   AND CNA.D_E_L_E_T_ = ' '"

		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias2, .F., .F. )

		If !(cAlias2)->(Eof())
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posiciona na planilha  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			CNA->( dbGoto( (cAlias2)->RECNO ) )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica data final da planilha em relacao ao cronograma ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If CNA->CNA_DTFIM < (cAlias)->CNF_PRUMED
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza data final    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RecLock("CNA",.F.)
					CNA->CNA_DTFIM := (cAlias)->CNF_PRUMED
				MsUnlock()
			EndIf
		EndIf

		(cAlias2)->( dbCloseArea() )

		(cAlias)->(dbSkip())
	EndDo
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³CN140RevMed ³ Autor ³ Aline Sebrian	      ³ Data ³11.12.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Gera copia das medicoes de contrato                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN140RevMed(cExp01,cExp02,cExp03)  							³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp01 - Codigo do contrato seleciona                        ³±±
±±³          ³ cExp02 - Codigo da revisao selecionada                       ³±±
±±³          ³ cExp03 - Codigo da revisao gerada                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CN140RevMed(cContra,cRevisa,cNRevisa)
Local nX       := 0
Local nZ       := 0
Local nMemo    := 0

Local aAreaCN9 := {}
Local aMemos   := {}
Local aStruCND := {}
Local aStruCNE := {}

Local cAlias   := ""
Local cField   := ""
Local lCnRevMd := SuperGetMV("MV_CNREVMD",.F.,.T.)

If lCnRevMd
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Quando em alteracao                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRevisad
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza variavel de revisao, para a revisao gerada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAreaCN9 := CN9->(GetArea())
		dbSelectArea("CN9")
		dbSetOrder(1)
		If dbSeek(xFilial("CN9")+cContra+cRevisa) .And. !Empty(CN9->CN9_REVATU)
			cNRevisa := CN9->CN9_REVATU
		EndIf
		RestArea(aAreaCN9)
		cQuery := "SELECT CND.CND_NUMMED,CND.R_E_C_N_O_ as RECNO "
		cQuery += "  FROM "+RetSQLName("CND")+" CND "
		cQuery += " WHERE CND.CND_FILIAL = '"+xFilial("CND")+"'"
		cQuery += "   AND CND.CND_CONTRA = '"+cContra+"'"
		cQuery += "   AND CND.CND_REVISA = '"+cNRevisa+"'"
		cQuery += "   AND CND.D_E_L_E_T_ = ' '"

		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CNDTMP", .F., .F. )

		dbSelectArea("CND")

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Exclui medicao                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While !CNDTMP->(Eof())
			CND->(dbGoTo(CNDTMP->RECNO))
			RecLock("CND",.F.)
				dbDelete()
			MsUnlock()

			cQuery := "SELECT CNE.R_E_C_N_O_ as RECNO "
			cQuery += "  FROM "+RetSQLName("CNE")+" CNE "
			cQuery += " WHERE CNE.CNE_FILIAL = '"+xFilial("CNE")+"'"
			cQuery += "   AND CNE.CNE_CONTRA = '"+cContra+"'"
			cQuery += "   AND CNE.CNE_REVISA = '"+cNRevisa+"'"
			cQuery += "   AND CNE.CNE_NUMMED = '"+CNDTMP->CND_NUMMED +"'"
			cQuery += "   AND CNE.D_E_L_E_T_ = ' '"

			cQuery := ChangeQuery( cQuery )
			dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CNETMP", .F., .F. )

			dbSelectArea("CNE")

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Exclui item da Medição           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			While !CNETMP->(Eof())
				CNE->(dbGoTo(CNETMP->RECNO))
				RecLock("CNE",.F.)
					dbDelete()
				MsUnlock()
				CNETMP->(dbSkip())
			EndDo
			CNETMP->(dbCloseArea())

			CNDTMP->(dbSkip())
		EndDo

		CNDTMP->(dbCloseArea())
	EndIf

	cQuery := "SELECT CND.*,CND.R_E_C_N_O_ as RECNO "
	cQuery += "  FROM "+RetSQLName("CND")+" CND "
	cQuery += " WHERE CND.CND_FILIAL = '"+xFilial("CND")+"'"
	cQuery += "   AND CND.CND_CONTRA = '"+cContra+"'"
	cQuery += "   AND CND.CND_REVISA = '"+cRevisa+"'"
	cQuery += "   AND CND.D_E_L_E_T_ = ' '"

	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CNDTMP", .F., .F. )

	dbSelectArea("CND")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera Revisão da Medição                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !CNDTMP->(Eof())

		CND->(dbGoto(CNDTMP->RECNO))
		aStruCND := CND->(dbStruct())

		//Obtem conteudo dos campos do tipo memo
		For nZ:=1 to len(aStruCND)
			If aStruCND[nZ][2]=="M"
				Aadd(aMemos,{aStruCND[nZ][1],&("CND->"+(aStruCND[nZ][1]))})
			EndIf
		Next

		RecLock("CND",.T.)
			For nx:=1 to CND->(FCount())
				cField := FieldName(nX)
				If  Type("CNDTMP->"+cField)!= "U"
					FieldPut(nx,CNDTMP->&(CND->( FieldName(nX) )))
				EndIf

				//Grava conteudo dos campos do tipo memo
				If  Type("CND->"+cField)== "M"
					nMemo:= aScan(aMemos,{|x| x[1]==FieldName(nX)})
					If nMemo>0
						FieldPut(nx,aMemos[nMemo][2])
					EndIf
				EndIf
			Next
			CND->CND_REVISA := cNRevisa
		MsUnlock()
	    aMemos := {}

		cQuery := "SELECT CNE.*,CNE.R_E_C_N_O_ as RECNO "
		cQuery += "  FROM "+RetSQLName("CNE")+" CNE "
		cQuery += " WHERE CNE.CNE_FILIAL = '"+xFilial("CNE")+"'"
		cQuery += "   AND CNE.CNE_CONTRA = '"+cContra+"'"
		cQuery += "   AND CNE.CNE_REVISA = '"+cRevisa+"'"
		cQuery += "   AND CNE.CNE_NUMMED = '"+CNDTMP->CND_NUMMED+"'"
		cQuery += "   AND CNE.D_E_L_E_T_ = ' '"

		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CNETMP", .F., .F. )

		dbSelectArea("CNE")

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera Revisão do item da Medição            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While !CNETMP->(Eof())
			CNE->(dbGoto(CNETMP->RECNO))
			aStruCNE := CNE->(dbStruct())

			//Obtem conteudo dos campos do tipo memo
			For nZ:=1 to len(aStruCNE)
				If aStruCNE[nZ][2]=="M"
					Aadd(aMemos,{aStruCNE[nZ][1],&("CNE->"+(aStruCNE[nZ][1]))})
				EndIf
			Next

			RecLock("CNE",.T.)
				For nx:=1 to CNE->(FCount())
					cField := FieldName(nX)
					If  Type("CNETMP->"+cField)!= "U"
						FieldPut(nx,CNETMP->&(CNE->( FieldName(nX) )))
					EndIf

					//Grava conteudo dos campos do tipo memo
					If  Type("CNE->"+cField)== "M"
						nMemo:= aScan(aMemos,{|x| x[1]==FieldName(nX)})
						If nMemo>0
							FieldPut(nx,aMemos[nMemo][2])
						EndIf
					EndIf
				Next
			 	CNE->CNE_REVISA := cNRevisa
			MsUnlock()
			aMemos:= {}

			CNETMP->(dbSkip())
		EndDo
		CNETMP->(dbCloseArea())


		CNDTMP->(dbSkip())
	EndDo
	CNDTMP->(dbCloseArea())
EndIf
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CN140QTD   ³ Autor ³Aline Sebrian  		 ³Data  ³03/09/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retornar a Valor Total do Item de acordo com a quantidade. ³±±
±±³			 ³ Chamada pelo gatilho do campo CNB_VLTOT.					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GCT                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN140QTD()
Local nPosVlUn := 0
Local nPlanVlT := 0
Local nPosQtd  := 0
Local nValor   := 0
Local lRotAuto := Type("lMsHelpAuto") == "L" .And. lMsHelpAuto

If !lRotAuto
	nPosVlUn := aScan(oGetDad1:aHeader,{|x| x[2] == "CNB_VLUNIT"})
	nPosQtd  := aScan(oGetDad1:aHeader,{|x| x[2] == "CNB_QUANT"})
	nPlanVlT := Posicione("CNA",1,xFilial("CNA")+cContra+cRevAtu,"CNA_VLTOT")
	If (nPlanVlT-Round(ogetDad1:aCols[oGetDad1:nAt][nPosQtd]*ogetDad1:aCols[oGetDad1:nAt][nPosVlUn],2))>0 .And. (nPlanVlT-Round(ogetDad1:aCols[oGetDad1:nAt][nPosQtd]*ogetDad1:aCols[oGetDad1:nAt][nPosVlUn],2))<=0.01
		nValor := Round(ogetDad1:aCols[oGetDad1:nAt][nPosQtd]*ogetDad1:aCols[oGetDad1:nAt][nPosVlUn],2)+nPlanVlT-Round(M->CNB_QUANT*ogetDad1:aCols[oGetDad1:nAt][nPosVlUn],2)
	Else
	    nValor := Round(ogetDad1:aCols[oGetDad1:nAt][nPosQtd]*ogetDad1:aCols[oGetDad1:nAt][nPosVlUn],2)
	EndIf
EndIf


Return nValor

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CN140PrEnt ³ Autor ³Aline Sebrian  		 ³Data  ³17/12/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se a parcela do cronograma ja foi entregue.		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp01 - Codigo do contrato seleciona                      ³±±
±±³          ³ cExp02 - Codigo da revisao selecionada                     ³±±
±±³          ³ cExp03 - Competencia da parcela                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GCT                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN140PrEnt(cContra,cRevisa,lRealMed,cCompet,cItem)
Local aAreaCN9 := CN9->(GetArea())
Local aAreaCND := CND->(GetArea())

Local cQuery:= ""
Local nQtdEnt := 0
Local cEspCtr := Posicione("CN1",1,xFilial("CN1")+CN9->CN9_TPCTO,"CN1_ESPCTR")

If lRealMed
	If cEspCtr == "1"
		cQuery += " SELECT SUM(SC7.C7_QUJE) AS QUANT     "
		cQuery += "   FROM "+ RetSQLName("SC7") +" SC7, "+ RetSQLName("CND") +" CND   "
		cQuery += "  WHERE CND.CND_FILIAL = '"+xFilial("CND")+"' "
		cQuery += "    AND SC7.C7_FILIAL  = '"+xFilial("SC7")+"' "
		cQuery += "    AND CND.CND_CONTRA = '"+cContra+"'"
		cQuery += "    AND CND.CND_REVISA = '"+cRevisa+"'"
		cQuery += "    AND CND.CND_COMPET = '"+cCompet+"'"
		cQuery += "    AND SC7.C7_MEDICAO = CND.CND_NUMMED"
		cQuery += "    AND SC7.C7_ITEM    = '"+cItem  +"' "
		cQuery += "    AND SC7.D_E_L_E_T_ = ' '"
	Else
		cQuery := " SELECT SUM(SC6.C6_QTDENT) AS QUANT "
		cQuery += "   FROM "+ RetSQLName("SC5") +" SC5, "+ RetSQLName("SC6") +" SC6, "+ RetSQLName("CND") +" CND   "
		cQuery += "  WHERE CND.CND_FILIAL = '"+xFilial("CND")+"' "
		cQuery += "    AND SC5.C5_FILIAL  = '"+xFilial("SC5")+"' "
		cQuery += "    AND SC6.C6_FILIAL  = '"+xFilial("SC6")+"' "
		cQuery += "    AND CND.CND_CONTRA = '"+cContra+"'"
		cQuery += "    AND CND.CND_REVISA = '"+cRevisa+"'"
		cQuery += "    AND CND.CND_COMPET = '"+cCompet+"'"
		cQuery += "    AND SC5.C5_MDNUMED = CND.CND_NUMMED "
		cQuery += "    AND SC5.C5_NUM     = SC6.C6_NUM "
		cQuery += "    AND SC6.C6_ITEMED  = '"+cItem  +"' "
		cQuery += "    AND SC5.D_E_L_E_T_ = ' ' "
		cQuery += "    AND SC6.D_E_L_E_T_ = ' ' "
	EndIf

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBCND",.F.,.T.)
	While !TRBCND->(Eof())
		nQtdEnt += TRBCND->QUANT
		TRBCND->(dbSkip())
	EndDo
	TRBCND->(dbCloseArea())

EndIf

RestArea(aAreaCND)
RestArea(aAreaCN9)
Return nQtdEnt

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³CN140Indice³ Autor ³ Alex Egydio           ³ Data ³01.11.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Validacao no painel Troca Indice                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC01 - 1=Valida se o indice esta igual                    ³±±
±±³          ³          2=Validacoes no botao avancar                      ³±±
±±³          ³          3=Acoes no botao voltar                            ³±±
±±³          ³ ExpC02 - Indice Economico Atual                             ³±±
±±³          ³ ExpC03 - Indice Economico Novo                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function CN140Indice(cAcao,cIndAtu,cIndNovo,cRevisa,cNRevisa)
Local lRet := .T.
If	cAcao=="1"
	If	cIndNovo==cIndAtu
		Help("",1,"CNTA140_21",,cIndAtu,4,1)	//"Para alterar o índice econômico, selecione um índice diferente de:"
		lRet := .F.
	EndIf
//-- Botao Avancar do painel Troca Indice
ElseIf cAcao=="2"
	If	cIndNovo==cIndAtu
		Help("",1,"CNTA140_21",,cIndAtu,4,1)	//"Para alterar o índice econômico, selecione um índice diferente de:"
		lRet := .F.
	EndIf
	lRet := NaoVazio(cIndNovo)
	oWizard:NPanel := 15//Segue para painel final
//-- Botao Voltar do painel Troca Indice
ElseIf cAcao=="3"
	cIndNovo  := Space(Len(CN9->CN9_INDICE))
	//-- Volta para o painel Selecao do Contrato
	oWizard:NPanel := 4
EndIf
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³CN140Forne ³ Autor ³ Alex Egydio           ³ Data ³01.11.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Acoes do painel troca fornecedor                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC01 - 1=Montagem da Getdados para troca do fornecedor    ³±±
±±³          ³          2=Linha ok da getdados da troca do fornecedor      ³±±
±±³          ³          3=Acoes no botao avancar                           ³±±
±±³          ³          4=Acoes no botao voltar                            ³±±
±±³          ³          5=Efetua a troca do fornecedor                     ³±±
±±³          ³ ExpC02 - Nr. da revisao do contrato                         ³±±
±±³          ³ ExpA01 - Planilhas selecionadas no painel planilhas         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CN140Forne(cAcao,cRevisa,aPlan,cFornec,cLoja)
Local aAlter   	:= {}

Local lRet 	   	:= .T.
Local lDelCNC  	:= .F.
Local lCN140CNC := ExistBlock("CN140CNC")

Local n1Cnt	   	:= 0
Local nPosPlan 	:= 0
Local nPosFAtu 	:= 0
Local nPosLAtu 	:= 0
Local nPosFNov 	:= 0
Local nPosLNov 	:= 0
Local nPosCNov 	:= 0
Local nPosLCNov	:= 0
Local nPosCAtu 	:= 0
Local nPosCLAtu	:= 0

Local cEspCtr  	:= ""

DEFAULT cFornec	:= ""
DEFAULT cLoja  	:= ""

If	Type("aHdFor")=="A"
	nPosPlan := GDFieldPos("CPLANIL",aHdFor)
	nPosFAtu := GDFieldPos("CFORATU",aHdFor)
	nPosLAtu := GDFieldPos("CLOJATU",aHdFor)
	nPosFNov := GDFieldPos("CFORNOV",aHdFor)
	nPosLNov := GDFieldPos("CLOJNOV",aHdFor)
	nPosCAtu := GDFieldPos("CCLIATU",aHdFor)
	nPosCLAtu:= GDFieldPos("CCLJATU",aHdFor)
	nPosCNov := GDFieldPos("CCLINOV",aHdFor)
	nPosLCNov:= GdFieldPos("CCLJNOV",aHdFor)
EndIf


cEspCtr := CN9->CN9_ESPCTR

//-- Monta getdados do painel troca fornecedor
If cAcao == "1"

	//-- Preenche aHeader
	If Empty(aHdFor)
		If cEspCtr == "1"
			aAlter   := {"CFORNOV","CLOJNOV"}
			SX3->(dbSetOrder(2))
			If aPlan # NIL
				SX3->(dbSeek("CNA_NUMERO"))
				aAdd(aHdFor,{AllTrim(X3Titulo()),"CPLANIL","@!",SX3->X3_TAMANHO,SX3->X3_DECIMAL,".T.",,"C","",,,})
			EndIf
			SX3->(dbSeek("CNA_FORNEC"))
			aAdd(aHdFor,{AllTrim(X3Titulo()),"CFORATU","@!",SX3->X3_TAMANHO,SX3->X3_DECIMAL,".T.",,"C","",,,})
			SX3->(dbSeek("CNA_LJFORN"))
			aAdd(aHdFor,{AllTrim(X3Titulo()),"CLOJATU","@!",SX3->X3_TAMANHO,SX3->X3_DECIMAL,".T.",,"C","",,,})

			aAdd(aHdFor,{STR0146,"CFORNOV","@!",TamSX3("CNA_FORNEC")[1],TamSX3("CNA_FORNEC")[2],".T.",,"C","SA2A",,,}) //-- Novo Fornec.
			aAdd(aHdFor,{STR0147,"CLOJNOV","@!",TamSX3("CNA_LJFORN")[1],TamSX3("CNA_LJFORN")[2],".T.",,"C","",,,}) //-- Nova Lj.Fornec.
		Else
			aAlter   := {"CCLINOV","CCLJNOV"}
			SX3->(dbSetOrder(2))
			If aPlan # NIL
				SX3->(dbSeek("CNA_NUMERO"))
				aAdd(aHdFor,{AllTrim(X3Titulo()),"CPLANIL","@!",SX3->X3_TAMANHO,SX3->X3_DECIMAL,".T.",,"C","",,,})
			EndIf
			SX3->(dbSeek("CNA_CLIENT"))
			aAdd(aHdFor,{AllTrim(X3Titulo()),"CCLIATU","@!",SX3->X3_TAMANHO,SX3->X3_DECIMAL,".T.",,"C","",,,})
			SX3->(dbSeek("CNA_LOJACL"))
			aAdd(aHdFor,{AllTrim(X3Titulo()),"CCLJATU","@!",SX3->X3_TAMANHO,SX3->X3_DECIMAL,".T.",,"C","",,,})

			aAdd(aHdFor,{STR0156,"CCLINOV","@!",TamSX3("CNA_CLIENT")[1],TamSX3("CNA_CLIENT")[2],".T.",,"C","SA1",,,}) //-- Novo Cliente.
			aAdd(aHdFor,{STR0157,"CCLJNOV","@!",TamSX3("CNA_LOJACL")[1],TamSX3("CNA_LOJACL")[2],".T.",,"C","",,,}) //-- Nova Loja.Cliente.
		EndIf
	Endif

	//-- Preenche aCols
	If aPlan # NIL //-- Contrato fixo
		aItFor := {}
		CNA->(dbSetOrder(1))
		For n1Cnt := 1 To Len(aPlan)
			If CNA->(dbSeek(xFilial("CNA")+cContra+cRevisa+aPlan[n1Cnt,1])) .And. cEspCtr == "1"
		 		aAdd(aItFor,Array(Len(aHdFor)+1))
		 		aTail(aItFor)[1] := aPlan[n1Cnt,1]
		 		aTail(aItFor)[2] := CNA->CNA_FORNEC
		 		aTail(aItFor)[3] := CNA->CNA_LJFORN
		 		aTail(aItFor)[4] := Space(Len(CNC->CNC_CODIGO))
		 		aTail(aItFor)[5] := Space(Len(CNC->CNC_LOJA))
				aTail(aItFor)[Len(aHdFor)+1] := .F.
			Else
				CNC->(dbSetOrder(3))
				CNC->(dbSeek(xFilial("CNC")+cContra+cRevisa+CNA->CNA_CLIENT+CNA->CNA_LOJACL))
		 		aAdd(aItFor,Array(Len(aHdFor)+1))
		 		aTail(aItFor)[1] := aPlan[n1Cnt,1]
		 		aTail(aItFor)[2] := CNC->CNC_CLIENT
		 		aTail(aItFor)[3] := CNC->CNC_LOJACL
		 		aTail(aItFor)[4] := Space(Len(CNC->CNC_CLIENT))
		 		aTail(aItFor)[5] := Space(Len(CNC->CNC_LOJACL))
				aTail(aItFor)[Len(aHdFor)+1] := .F.
			EndIf
		Next n1Cnt
	Else	//-- Contrato variavel
		CNC->(dbSetOrder(1))
		CNC->(dbSeek(xFilial("CNC")+cContra+cRevisa))
		While !CNC->(EOF()) .And. CNC->(CNC_FILIAL+CNC_NUMERO+CNC_REVISA) == xFilial("CNC")+cContra+cRevisa
			If cEspCtr == "1"
				aAdd(aItFor,Array(Len(aHdFor)+1))
		 		aTail(aItFor)[1] := CNC->CNC_CODIGO
		 		aTail(aItFor)[2] := CNC->CNC_LOJA
		 		aTail(aItFor)[3] := Space(Len(CNC->CNC_CODIGO))
		 		aTail(aItFor)[4] := Space(Len(CNC->CNC_LOJA))
				aTail(aItFor)[Len(aHdFor)+1] := .F.
			Else
				aAdd(aItFor,Array(Len(aHdFor)+1))
		 		aTail(aItFor)[1] := CNC->CNC_CLIENT
		 		aTail(aItFor)[2] := CNC->CNC_LOJACL
		 		aTail(aItFor)[3] := Space(Len(CNC->CNC_CLIENT))
		 		aTail(aItFor)[4] := Space(Len(CNC->CNC_LOJACL))
				aTail(aItFor)[Len(aHdFor)+1] := .F.
			Endif
			CNC->(dbSkip())
		End
	EndIf

	//-- Ponto de entrada para permitir a edicao do aHeader e aCols
	If ExistBlock("CN140CNC")
		aRetPE := ExecBlock("CN140CNC",.F.,.F.,{1,aHdFor,aItFor,,aAlter})
		If ValType(aRetPE) == "A"
			If Len(aRetPE) > 0 .And. ValType(aRetPE[1]) == "A"
				aHdFor := aClone(aRetPE[1])
			EndIf
			If Len(aRetPE) > 1 .And. ValType(aRetPE[2]) == "A"
				aItFor := aClone(aRetPE[2])
			EndIf
			If Len(aRetPE) > 2 .And. ValType(aRetPE[3]) == "A"
				aAlter := aClone(aRetPE[3])
			EndIf
		EndIf
	EndIf

	oGetDad1 := MsNewGetDados():New(025,000, __DlgHeight(oWizard:oMPanel[15]), __DlgWidth(oWizard:oMPanel[15]),GD_UPDATE+GD_INSERT+GD_DELETE,"CN140Forne('2')",,,,,999,,,"Empty(oGetDad1:aCols[n,1])",oWizard:oMPanel[15],aHdFor,aItFor)
	oGetDad1:oBrowse:aAlter := aAlter

	//Carrega acols do aItens de acordo com a posicao da planilha
	oGetDad1:aCols := aClone(aItFor)
	oGetDad1:oBrowse:nAt := 1
	oGetDad1:oBrowse:Refresh()

	oWizard:NPanel := 14//Segue para painel troca fornecedor

//-- Linha ok painel troca fornecedor
ElseIf cAcao == "2"
    If cEspCtr == "1"
		If !Empty(oGetDad1:aCols[oGetDad1:nAT,nPosFNov]+oGetDad1:aCols[oGetDad1:nAT,nPosLNov])
			lRet := ExistCpo("SA2",oGetDad1:aCols[oGetDad1:nAT,nPosFNov]+oGetDad1:aCols[oGetDad1:nAT,nPosLNov])
		EndIf

		If lRet .And. If(Empty(nPosPlan),.T.,!Empty(oGetDad1:aCols[oGetDad1:nAT,nPosPlan]))
			If oGetDad1:aCols[oGetDad1:nAT,nPosFAtu]+oGetDad1:aCols[oGetDad1:nAT,nPosLAtu] == oGetDad1:aCols[oGetDad1:nAT,nPosFNov]+oGetDad1:aCols[oGetDad1:nAT,nPosLNov]
				Help("",1,"CNTA140_22",,oGetDad1:aCols[oGetDad1:nAT,nPosFNov]+"/"+oGetDad1:aCols[oGetDad1:nAT,nPosLNov],4,1)
				lRet := .F.
			EndIf
		EndIf
	Else
		If !Empty(oGetDad1:aCols[oGetDad1:nAT,nPosCNov]+oGetDad1:aCols[oGetDad1:nAT,nPosLCNov])
			lRet := ExistCpo("SA1",oGetDad1:aCols[oGetDad1:nAT,nPosCNov]+oGetDad1:aCols[oGetDad1:nAT,nPosLCNov])
		EndIf

		If lRet .And. If(Empty(nPosPlan),.T.,!Empty(oGetDad1:aCols[oGetDad1:nAT,nPosPlan]))
			If oGetDad1:aCols[oGetDad1:nAT,nPosCAtu]+oGetDad1:aCols[oGetDad1:nAT,nPosCLAtu] == oGetDad1:aCols[oGetDad1:nAT,nPosCNov]+oGetDad1:aCols[oGetDad1:nAT,nPosLCNov]
				Help("",1,"CNTA140_22",,oGetDad1:aCols[oGetDad1:nAT,nPosCNov]+"/"+oGetDad1:aCols[oGetDad1:nAT,nPosLCNov],4,1)
				lRet := .F.
			EndIf
		EndIf
	EndIf

//-- Botao avancar do painel troca fornecedor
ElseIf cAcao == "3"

	oWizard:NPanel := 15//Segue para painel justificativa

//-- Botao voltar do painel troca fornecedor
ElseIf cAcao == "4"

	If Aviso(STR0016,STR0090,{STR0091,STR0092})==2		//"Atencao"##"Não"##"Sim"
		oGetDad1:aCols := {}
		aItFor := {}
		If Empty(nPosPlan)
			oWizard:NPanel := 4//Segue para o painel de contratos
		Else
			oWizard:NPanel := 9//Segue para o painel de planilhas
		EndIf
	Else
		lRet := .F.
	EndIf

//-- Troca o Fornecedor/Cliente
ElseIf cAcao=="5"

	CNA->(dbSetOrder(1))

	For n1Cnt := 1 To Len(aItFor)

		If	!Empty(cFornec) .And. cEspCtr == "1"
			aItFor[n1Cnt,nPosFNov]:=cFornec
			aItFor[n1Cnt,nPosLNov]:=cLoja
		ElseIf !Empty(cFornec) .And. cEspCtr == "2"
			aItFor[n1Cnt,nPosCNov+2]:=cFornec
			aItFor[n1Cnt,nPosLCNov+2]:=cLoja
		EndIf

		If cEspCtr == "1"
			CNC->(dbSetOrder(1))
			If !aTail(aItFor[n1Cnt]) .And. !Empty(aItFor[n1Cnt,nPosFNov]) .And. !Empty(aItFor[n1Cnt,nPosLNov])
				//-- Cria novo fornecedor na CNC
				If !CNC->(dbSeek(xFilial("CNC")+cContra+cRevisa+aItFor[n1Cnt,nPosFNov]+aItFor[n1Cnt,nPosLNov]))
					RecLock("CNC",.T.)
						CNC->CNC_FILIAL	:= xFilial("CNC")
						CNC->CNC_NUMERO	:= cContra
						CNC->CNC_REVISA	:= cRevisa
						CNC->CNC_CODIGO	:= aItFor[n1Cnt,nPosFNov]
						CNC->CNC_LOJA	:= aItFor[n1Cnt,nPosLNov]
					CNC->(MsUnLock())
				EndIf
			Endif
		Else
			CNC->(dbSetOrder(3))
			If !aTail(aItFor[n1Cnt]) .And. !Empty(aItFor[n1Cnt,nPosCNov]) .And. !Empty(aItFor[n1Cnt,nPosLCNov])
				//-- Cria novo cliente na CNC
				If !CNC->(dbSeek(xFilial("CNC")+cContra+cRevisa+aItFor[n1Cnt,nPosCNov]+aItFor[n1Cnt,nPosLCNov]))
					RecLock("CNC",.T.)
						CNC->CNC_FILIAL	:= xFilial("CNC")
						CNC->CNC_NUMERO	:= cContra
						CNC->CNC_REVISA	:= cRevisa
						CNC->CNC_CLIENT	:= aItFor[n1Cnt,nPosCNov]
						CNC->CNC_LOJACL	:= aItFor[n1Cnt,nPosLCNov]
					CNC->(MsUnLock())
				EndIf
			Endif
		Endif
		//-- Troca fornecedor da planilha
		If cEspCtr == "1"
			If (!Empty(nPosPlan) .Or. !Empty(cFornec)) .And. CNA->(dbSeek(xFilial("CNA")+cContra+cRevisa+Iif(nPosPlan>0,aItFor[n1Cnt,nPosPlan],"")))
				RecLock("CNA",.F.)
					CNA->CNA_FORNEC := aItFor[n1Cnt,nPosFNov]
					CNA->CNA_LJFORN := aItFor[n1Cnt,nPosLNov]
					CNA->(MsUnLock())
			EndIf
		Else
			If (!Empty(nPosPlan) .Or. !Empty(cFornec)) .And. CNA->(dbSeek(xFilial("CNA")+cContra+cRevisa+Iif(nPosPlan>0,aItFor[n1Cnt,nPosPlan],"")))
				RecLock("CNA",.F.)
					CNA->CNA_CLIENT := aItFor[n1Cnt,nPosCNov]
					CNA->CNA_LOJACL := aItFor[n1Cnt,nPosLCNov]
				CNA->(MsUnLock())
			EndIf
		EndIf
		//-- Ponto de entrada para permitir a gravacao de campos customizados
		If lCN140CNC
			ExecBlock("CN140CNC",.F.,.F.,{2,aHdFor,aItFor,n1Cnt})
		EndIf
	Next n1Cnt

	//-- Remove fornecedores substituidos da CNC
	CNC->(dbSeek(xFilial("CNC")+cContra+cRevisa))
	While !CNC->(EOF()) .And. CNC->(CNC_FILIAL+CNC_NUMERO+CNC_REVISA) == xFilial("CNC")+cContra+cRevisa
		If cEspCtr == "1"
			//-- Somente processa para os fornecedores que foram trocados na revisao
			If aScan(aItFor,{|x| x[nPosFAtu]+x[nPosLAtu] == CNC->(CNC_CODIGO+CNC_LOJA) .And.;
								 !Empty(x[nPosFNov]) .And. !Empty(x[nPosLNov])}) == 0
				CNC->(dbSkip())
				Loop
			EndIf
		Else
			//-- Somente processa para os clientes que foram trocados na revisao
			If aScan(aItFor,{|x| x[nPosCNov]+x[nPosLCNov] == CNC->(CNC_CLIENT+CNC_LOJACL) .And.;
								 !Empty(x[nPosCNov]) .And. !Empty(x[nPosLCNov])}) == 0
				CNC->(dbSkip())
				Loop
			EndIf
		Endif
		lDelCNC := .T.

		If Empty(nPosPlan)
			//-- Para contrato nao fixo:
			//-- Se o fornecedor nao e novo de outro, deleta
			If cEspCtr == "1"
				lDelCNC := aScan(aItFor,{|x| x[nPosFNov]+x[nPosLNov] == CNC->(CNC_CODIGO+CNC_LOJA)}) == 0
			Else
				lDelCNC := aScan(aItFor,{|x| x[nPosCNov]+x[nPosLCNov] == CNC->(CNC_CLIENT+CNC_LOJACL)}) == 0
			Endif
		Else
			//-- Para contrato fixo:
			//-- Verifica se o fornecedor ficou sem planilhas, se sim deleta
			CNA->(dbSeek(xFilial("CNA")+cContra+cRevisa))
			While !CNA->(EOF()) .And. CNA->(CNA_FILIAL+CNA_CONTRA+CNA_REVISA) == xFilial("CNA")+cContra+cRevisa
				If (cEspCtr == "1" .And. CNA->(CNA_FORNEC+CNA_LJFORN) == CNC->(CNC_CODIGO+CNC_LOJA)) ;
				.Or. (cEspCtr == "2" .And. CNA->(CNA_CLIENT+CNA_LOJACL) == CNC->(CNC_CLIENT+CNC_LOJACL))
					//-- Se nao, cancela exclusao
					lDelCNC := .F.
					Exit
				EndIf

				CNA->(dbSkip())
			End
		EndIf

		//-- Deleta CNC
		If lDelCNC
			RecLock("CNC",.F.)
				CNC->(dbDelete())
			CNC->(MsUnLock())
		EndIf

		CNC->(dbSkip())
	End
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³CN140RevCNC³ Autor ³   Eduardo Dias        ³ Data ³27/11/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Gera copia dos dados dos fornecedores                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA140                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN140RevCNC(cContra,cRevisa,cNRevisa)
Local aArea		:= GetArea()
Local nX		:= 0
Local nY		:= 0
Local aFornece	:= {}

dbSelectArea("CNC")
dbSetOrder(1)

//-- Deleta itens da CNC quando reinicio de revisao
If lRevisad .And. nRevRtp == 2
	While dbSeek(xFilial("CNC")+cContra+cNRevisa)
		RecLock("CNC",.F.)
			dbDelete()
		MsUnLock()
	End
EndIf

If nRevRtp # 1
	//-- Copia dados da revisao anterior
	If dbSeek(xFilial("CNC")+cContra+cRevisa)
		While !EOF() .And. CNC_FILIAL+CNC_NUMERO+CNC_REVISA == xFilial("CNC")+cContra+cRevisa
			aAdd(aFornece,Array(FCount()))
			For nX := 1 to FCount()
				aTail(aFornece)[nX] := FieldGet(nX)
			Next nX
			dbSkip()
		Enddo
	Endif

	//-- Grava na nova revisao
	For nX := 1 to Len(aFornece)
		RecLock("CNC",.T.)
		For nY := 1 to Len(aFornece[nX])
			If FieldName(nY) == "CNC_REVISA"
				FieldPut(nY,cNRevisa)
			Else
				FieldPut(nY,aFornece[nX,nY])
			EndIf
		Next nY
		MsUnlock()
	Next nX
EndIf

RestArea(aArea)
Return