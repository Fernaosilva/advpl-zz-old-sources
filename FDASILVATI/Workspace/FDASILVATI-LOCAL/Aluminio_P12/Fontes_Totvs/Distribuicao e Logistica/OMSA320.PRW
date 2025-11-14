#INCLUDE "OMSA320.CH"
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OMSA320  ³ Rev.  ³ Henry Fila            ³ Data ³ 10.05.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa de Retorno do carregamento                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void OMSA320(void)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function OMSA320()
Local aArea        := GetArea()
Local aIndDAK      := {}
Local cCondicao    := ""
Local aCores       := {	{ 'DAK_ACECAR=="2"' , 'BR_VERDE' 	},; //-- "Em Aberto"
						{ 'DAK_ACECAR=="1"' , 'BR_VERMELHO' } } //-- "Processado"

Private lCriaInd   := .T.
Private nIndSd1    := 0
Private bFiltraBrw := {|| Nil}
Private cCadastro  := OemtoAnsi(STR0001) //"Retorno de Cargas"
Private aRotina    := MenuDef()

If (AMIIn(5,39)) // SigaFat - SigaOms

	AjustaSx3()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega as Perguntas.                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("DAK")
	dbSetOrder(1)

	cCondicao := " DAK_FEZNF = '1' And DAK_FILIAL = '"+xFilial("DAK")+"'"

	If ExistBlock("OM320FIL")
		cCondicao += " And "+ExecBlock("OM320FIL",.F.,.F.)
	EndIf

	mBrowse(6,1,22,75,"DAK",,,,,,aCores,,,,,,,,cCondicao)
	
	Set Key VK_F12 To
	dbSelectArea("DAK")
	RetIndex("DAK")
	dbClearFilter()

EndIf

Return (.T.)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OMS320MAN ³ Autor ³ Henry Fila            ³ Data ³08.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de manutencao do retorno de carga                     ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Alias da tabela de carga                              ³±±
±±³          ³ExpN2: Numero do Registro                                    ³±±
±±³          ³ExpN3: Opcao do aRotina                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo realizar o retorno da carga    ³±±
±±³          ³a partir de uma nota fiscal de saida.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Oms320Man(cAlias,nReg,nOpcX)
Local aArea     := GetArea()
Local aAreaSX3  := SX3->(GetArea())
Local aStruSF2  := {}
Local aPosObj   := {}
Local aObjects  := {}
Local aSize     := {}
Local aInfo     := {}
Local aFilial   := {}
Local aButtons  := {}
Local aButtonUsr:= {}
Local aGet      := {}
Local aCpoEnable:= { "F2_DTENTR" }
Local aCpoUsr   := {}
Local aRecSF2   := {}
Local lRetParc  := SuperGetMV("MV_OMSRETP", .F., .F.) // Permite efetuar retorno da carga parcial conforme informada as datas de entrega das notas.
Local lAltStat  := .T.
Local bWhile
Local cCodCarga := DAK->DAK_COD
Local cSeqCarga := DAK->DAK_SEQCAR
Local cQuery    := ""
Local cAliasSF2 := "SF2"
Local cCondicao := ""
Local cIndSF2   := ""
Local cKey      := ""
Local cSF2Cpo   := ""
Local dDataGer  := DAK->DAK_DATA
Local lQuery    := .F.

Local nOpcA     := 0
Local nUsado    := 0
Local nX        := 0
Local nI        := 0
Local nTipoOper := OsVlEntCom()
Local nIndSF2   := 0
Local nPosCpo   := 0
Local lTabDFI   := AliasIndic("DFI")
Local aNoFields := {}
Local nIndex   := 5
Local cSeek    := NIL
Local cWhile   := ""
Local bCond    := {|| .T.} // Se bCond .T. executa bAction1, senao executa bAction2
Local bAction1 := {|| Oms320Rec(@aRecSF2,lQuery,cAliasSF2) } // Retornar .T. para considerar o registro e .F. para desconsiderar
Local bAction2 := {|| .F.} // Retornar .T. para considerar o registro e .F. para desconsiderar

Local oDlg
Local oGetD

PRIVATE aHeader := {}
PRIVATE aCols   := {}

If nOpcX == 3
	aButtons  := {{ "RECALC" ,	{ || Oms320Dev("D") },OemToAnsi(STR0011),OemToAnsi(STR0024)},; //"Devolucao/Retorno do Documento de Saida"##"Devol."
					{ "RECALC" ,	{ || Oms320Dev("B") },OemToAnsi(STR0011),OemToAnsi(STR0040)},; //"Retorno do Documento de Saida"##"Benefic."
					{ "EXCLUIR",	{ || Oms320Del() },OemToAnsi(STR0012),OemToAnsi(STR0025)},; //"Exclusao das notas de devolucao"##"Exclusao"
					{ "PESQUISA",	{ || GdSeek(oGetD,OemtoAnsi(STR0002),,,.T.)},OemToAnsi(STR0002),OemToAnsi(STR0002)},; //"Pesquisa"
					{ "CLOCK02",	{ || Oms320Ap()  },OemToAnsi(STR0023),OemToAnsi(STR0026)} } //"Apontamento da Janela de Entregas"##"Apont."
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se ja foi prestado conta da carga                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If DAK->DAK_ACECAR == "2" .Or. nOpcX == 2

	If ExistBlock("OS320BTN")
		aButtonUsr := ExecBlock("OS320BTN",.F.,.F.)
		If ValType(aButtonUsr) == "A"
			For nI := 1 To Len(aButtonUsr)
				aAdd(aButtons,aClone(aButtonUsr[nI]))
			Next
		EndIf
	EndIf

	#IFDEF TOP
		cAliasSF2 := GetNextAlias()
		lQuery := .T.
		//-- Retira campos do tipo MEMO para permitir uso de QUERY na FillGetDados.
		SX3->(DbSetOrder(1))
		SX3->(MsSeek("SF2"))
		While SX3->(!Eof() .And. X3_ARQUIVO == "SF2")
			If SX3->X3_TIPO == "M"
				aAdd(aNoFields, AllTrim(SX3->X3_CAMPO))
			EndIf
			SX3->(dbSkip())
		EndDo
		cQuery := "SELECT SF2.*,SF2.R_E_C_N_O_ SF2RECNO "
		cQuery += "FROM "+RetSqlName("SF2")+" SF2 "
		cQuery += "WHERE "
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica o tipo de operacao logistica para trazer outras filiais³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If	nTipoOper == 1
			cQuery += "SF2.F2_FILIAL = '"+xFilial("SF2")+"' AND "
		EndIf
		cQuery += "SF2.F2_CARGA  = '"+cCodCarga+"' AND "
		cQuery += "SF2.F2_SEQCAR = '"+cSeqCarga+"' AND "
		cQuery += "SF2.D_E_L_E_T_= ' ' "
		cQuery += "ORDER BY "+SqlOrder(SF2->(IndexKey()))
		cQuery := ChangeQuery(cQuery)
	#ELSE
		If	nTipoOper == 1
			nIndex := 5
			cSeek  := xFilial("SF2")+cCodCarga+cSeqCarga
			cWhile := "SF2->F2_FILIAL+SF2->F2_CARGA+SF2->F2_SEQCAR"
		Else
			dbSelectArea(cAliasSF2)
			dbSetOrder(5)
			cIndSF2   := CriaTrab(NIL,.F.)
			cKey      := IndexKey()
			cWhile    := "!Eof()"
			cCondicao := 'F2_CARGA == "'+cCodCarga+'" .And. F2_SEQCAR == "'+cSeqCarga+'" '
			If	nTipoOper == 1
				cCondicao += '.And. SF2.F2_FILIAL == "'+xFilial("SF2")+'" '
			EndIf
			IndRegua(cAliasSF2,cIndSF2,cKey,,cCondicao)
			nIndex := RetIndex(cAliasSF2) + 1
			dbSetIndex(cIndSF2+OrdBagExt())
			dbSetOrder(nIndex)
			dbGotop()
		EndIf
	#ENDIF

	//-- Ponto de entrada para permitir editar campos especificos.
	If	ExistBlock("OM320CPO")
		aCpoUsr := ExecBlock("OM320CPO",.F.,.F.)
		If	ValType(aCpoUsr) == "A"
			For nI := 1 To Len(aCpoUsr)
				aAdd(aCpoEnable,aCpoUsr[nI])
			Next
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do aHeader e aCols                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³FillGetDados( nOpcx, cAlias, nOrder, cSeekKey, bSeekWhile, uSeekFor, aNoFields, aYesFields, lOnlyYes,       ³
	//³               cQuery, bMountFile, lInclui )                                                                ³
	//³nOpcx        - Opcao (inclusao, exclusao, etc).                                                             ³
	//³cAlias       - Alias da tabela referente aos itens                                                          ³
	//³nOrder       - Ordem do SINDEX                                                                              ³
	//³cSeekKey     - Chave de pesquisa                                                                            ³
	//³bSeekWhile   - Loop na tabela cAlias                                                                        ³
	//³uSeekFor     - Valida cada registro da tabela cAlias (retornar .T. para considerar e .F. para desconsiderar ³
	//³               o registro)                                                                                  ³
	//³aNoFields    - Array com nome dos campos que serao excluidos na montagem do aHeader                         ³
	//³aYesFields   - Array com nome dos campos que serao incluidos na montagem do aHeader                         ³
	//³lOnlyYes     - Flag indicando se considera somente os campos declarados no aYesFields + campos do usuario   ³
	//³cQuery       - Query para filtro da tabela cAlias (se for TOP e cQuery estiver preenchido, desconsidera     ³
	//³	              parametros cSeekKey e bSeekWhiele)                                                           ³
	//³bMountFile   - Preenchimento do aCols pelo usuario (aHeader e aCols ja estarao criados)                     ³
	//³lInclui      - Se inclusao passar .T. para qua aCols seja incializada com 1 linha em branco                 ³
	//³aHeaderAux   -                                                                                              ³
	//³aColsAux     -                                                                                              ³
	//³bAfterCols   - Bloco executado apos inclusao de cada linha no aCols                                         ³
	//³bBeforeCols  - Bloco executado antes da inclusao de cada linha no aCols                                     ³
	//³bAfterHeader -                                                                                              ³
	//³cAliasQry    - Alias da Query                                                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aHeader,{RTrim(RetTitle("F2_FILIAL")),"F2_FILIAL","@!",1,0,"AllwaysTrue()","û","C","SF2","" } )
	FillGetDados	(2,					"SF2",							nIndex,			cSeek,;
					{|| &cWhile },		{{bCond,bAction1,bAction2}},	aNoFields,	/*aYesFields*/,;
					/*lOnlyYes*/,		cQuery,							/*bMontCols*/,	/*lEmpty*/,;
					/*aHeaderAux*/,		/*aColsAux*/,					/*bAfterCols*/,	/*bBeforeCols*/,;
					/*bAfterHeader*/,	cAliasSF2,						/*bCriaVar*/)
	If !lQuery
		dbSelectArea("SF2")
		RetIndex("SF2")
		dbClearFilter()
		FErase(cIndSF2+OrdBagExt())
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se ha notas a serem exibidas                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If	Len(aCols) <> 0
		dbSelectArea("SX3")
		dbSetOrder(2)
		MsSeek("DAK_COD")
		aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

		dbSelectArea("SX3")
		dbSetOrder(2)
		MsSeek("DAK_DATA")
		aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

		aSize := MsAdvSize()
		aAdd(aObjects, { 100, 020, .T., .F. })
		aAdd(aObjects, { 100, 100, .T., .T. })
		aInfo   := {aSize[1], aSize[2], aSize[3], aSize[4], 5, 5}
		aPosObj := MsObjSize(aInfo, aObjects,.T.)

		DEFINE MSDIALOG oDlg TITLE OemtoAnsi(STR0006) From aSize[7],0 To aSize[6],aSize[5] of oMainWnd PIXEL //"Notas Fiscais da Carga

			@ aPosObj[1,1],aPosObj[1,2] TO aPosObj[1,3],aPosObj[1,4] LABEL "" OF oDlg PIXEL

			@ aPosObj[1,1]+05,aPosObj[1,2]+02 SAY aGet[1][1] SIZE 50,7 OF oDlg PIXEL
			@ aPosObj[1,1]+05,aPosObj[1,2]+32 MsGet cCodCarga PICTURE aGet[1][2] WHEN .F. SIZE 30,7 OF oDlg PIXEL
			@ aPosObj[1,1]+05,aPosObj[1,2]+62 MsGet cSeqCarga WHEN .F. SIZE 20,7 OF oDlg PIXEL

			@ aPosObj[1,1]+05,aPosObj[1,2]+92 SAY aGet[2][1] SIZE 50,7 OF oDlg PIXEL
			@ aPosObj[1,1]+05,aPosObj[1,2]+107 MsGet dDataGer PICTURE aGet[1][2] WHEN .F. SIZE 40,7 OF oDlg PIXEL

			oGetD := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpcx,"Oms320LOk()","Oms320TOk()",,.F.,aCpoEnable,1,,9999)

		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(oGetd:TudoOk(),(nOpcA := 1,oDlg:End()),nOpcA := 0)},{||oDlg:End()},,aButtons)

		If	nOpcA == 1 .And. nOpcX == 3
			//-- Parametro MV_OMSRETP: Verifica se existe nota sem data de entrega.
			If lRetParc
				nPosCpo := Ascan(aHeader,{|x| Alltrim(x[2]) == "F2_DTENTR"})
				If	nPosCpo > 0
					For nI := 1 to Len(aCols)
						If Empty(aCols[nI][nPosCpo])
							lAltStat := .F. //-- Nao alterar status da carga se existe nota sem data de entrega
							Exit
						EndIf
					Next nI
					If !lAltStat
						MsgAlert("Status da carga não sera alterado. Existem notas sem data de entrega informado.", "Retorno de Carga parcial")
					EndIf
				EndIf
			EndIf

			Begin Transaction
				//-- Atualiza campo de entrega real da nota fiscal + editaveis especificos.
				For nI := 1 to Len(aCols)
					SF2->(MsGoto(aRecSF2[nI]))
					RecLock("SF2",.F.)
					For nX := 1 To Len(aCpoEnable)
						cSF2Cpo := aCpoEnable[nX]
						nPosCpo := Ascan(aHeader,{|x| Alltrim(x[2]) == cSF2Cpo})
						If	nPosCpo > 0
							&cSF2Cpo := aCols[nI][nPosCpo]
						EndIf
					Next nX
					MsUnLock()
				Next nI

				If lAltStat
					//-- Flag de Retorno de Carga
					OsAvalDAK("DAK",5)
				EndIf

				If ExistBlock("OM320GRV")
					ExecBlock("OM320GRV",.F.,.F.)
				EndIf
			End Transaction

		EndIf
	Else
		If	lTabDFI
			//Com a nova implementacao preciso encerrar a carga, mesmo que nao exista SF2, pois
			//--pode ocorrer de todas as notas da carga ja estar em outra devido a reentrega
			OsAvalDAK("DAK",5)
		Else
			Help(" ",1,"OMS320NONF")
		EndIf
	EndIf
Else
	Help(" ",1,"OMS320JAAC") //Carga ja encerrada
EndIf
MbrChgLoop() //nao chama a tela de inclusao novamente
RestArea(aAreaSX3)
RestArea(aArea)
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Oms320LOk³ Autor ³ VICCO                  ³ Data ³22/07/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³ Validacao de digitacao de linha                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAOMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Oms320LOk()
Local lRet   := .T.
Local lRetPE := .T.
If	ExistBlock("OM320LOK")
	lRetPE := ExecBlock("OM320LOK",.F.,.F.,{lRet})
	lRet   := If(ValType(lRetPE)=="L",lRetPE,lRet)
EndIf
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Oms320TOk³ Autor ³ VICCO                  ³ Data ³22/07/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³ Validacao de confirmacao para gravacao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAOMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Oms320TOk()
Local lRet   := .T.
Local lRetPE := .T.
If	ExistBlock("OM320TOK")
	lRetPE := ExecBlock("OM320TOK",.F.,.F.)
	lRet   := If(ValType(lRetPE)=="L",lRetPE,lRet)
EndIf
Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OMS341DEV ³ Autor ³ Henry Fila            ³ Data ³08.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de carregamento dos dados da nota fiscal selecionada  ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo realizar o carregamento dos    ³±±
±±³          ³dados necessarios para efetuar e devolucao da nota fiscal    ³±±
±±³          ³de saida.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Oms320Dev(cTipo)
Local aArea     := GetArea()
Local aAreaSF2  := SF2->(GetArea())
Local aCab      := {}
Local aLinha    := {}
Local aItens    := {}
Local aStruSD2  := {}
Local aColsLoc  := aClone(aCols)
Local aHeaderLoc:= aClone(aHeader)

Local cQuery    := ""
Local cAliasSD2 := "SD2"
Local cFilOri   := cFilAnt
Local cTipoNf   := ""

Local nPCliente := aScan( aHeader, { |x| AllTrim( x[2] ) == "F2_CLIENTE" } )
Local nPLoja    := aScan( aHeader, { |x| AllTrim( x[2] ) == "F2_LOJA"    } )
Local nPNFiscal := aScan( aHeader, { |x| AllTrim( x[2] ) == "F2_DOC"     } )
Local nPSerie   := aScan( aHeader, { |x| AllTrim( x[2] ) == "F2_SERIE"   } )
Local nPCond    := aScan( aHeader, { |x| AllTrim( x[2] ) == "F2_COND"    } )
Local nPFilial  := aScan( aHeader, { |x| AllTrim( x[2] ) == "F2_FILIAL"  } )
Local nPEspecie := aScan( aHeader, { |x| AllTrim( x[2] ) == "F2_ESPECIE" } )
Local nPosAcols := N
Local nX        := 0
Local nPosNfOri := 0
Local nPosSrOri := 0
Local nPosItOri := 0
Local nSldDev   := 0

Local lDevolucao:= .T.
Local lQuery    := .F.

Default cTipo   := "D"

dbSelectArea("SF2")
dbSetOrder(1)
If	MsSeek(aCols[n][nPFilial]+aCols[n][nPNFiscal]+aCols[n][nPSerie]+aCols[n][nPCliente]+aCols[n][nPLoja]) .And.;
	SoftLock("SF2")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do Cabecalho da Nota fiscal de Devolucao/Retorno       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AAdd( aCab, { "F1_DOC"    , CriaVar("F1_DOC",.F.)	, Nil } )	// Numero da NF : Obrigatorio
	AAdd( aCab, { "F1_SERIE"  , CriaVar("F1_SERIE",.F.), Nil } )	// Serie da NF  : Obrigatorio
	AAdd( aCab, { "F1_TIPO"   , cTipo 					, Nil } )	// Tipo da NF   : Obrigatorio
	AAdd( aCab, { "F1_FORNECE", aCols[n][nPCliente]	, Nil } )	// Codigo do Fornecedor : Obrigatorio
	AAdd( aCab, { "F1_LOJA"   , aCols[n][nPLoja]   	, Nil } )	// Loja do Fornecedor   : Obrigatorio
	AAdd( aCab, { "F1_EMISSAO", dDataBase           	, Nil } )	// Emissao da NF        : Obrigatorio
	AAdd( aCab, { "F1_FORMUL" , "S"                 	, Nil } )  // Formulario
	If	cPaisLoc=="BRA"
		If	nPEspecie == 0
			AAdd( aCab, { "F1_ESPECIE", "NF "               , Nil } )  // Especie
		Else
			AAdd( aCab, { "F1_ESPECIE", aCols[n][nPEspecie] , Nil } )  // Especie
		Endif
	Endif
	AAdd( aCab, { "F1_COND"   , aCols[n][nPCond]   	, Nil } )	// Condicao do Fornecedor
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem dos itens da Nota Fiscal de Devolucao/Retorno          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SD2")
	dbSetOrder(3)
	#IFDEF TOP
		lQuery    := .T.
		cAliasSD2 := "Oms320Dev"
		aStruSD2  := SD2->(dbStruct())
		cQuery    := "SELECT SD2.*,SD2.R_E_C_N_O_  SD2RECNO "
		cQuery    += "FROM "+RetSqlName("SD2")+" SD2 "

		cQuery    += "WHERE SD2.D2_FILIAL='"+OsFilial("SD2",aCols[n][nPFilial])+"' AND "
		cQuery    += "SD2.D2_DOC = '"+SF2->F2_DOC+"' AND "
		cQuery    += "SD2.D2_SERIE = '"+SF2->F2_SERIE+"' AND "
		cQuery    += "SD2.D2_CLIENTE = '"+SF2->F2_CLIENTE+"' AND "
		cQuery    += "SD2.D2_LOJA = '"+SF2->F2_LOJA+"' AND "
		cQuery    += "SD2.D2_QTDEDEV < SD2.D2_QUANT AND "
		cQuery    += "SD2.D_E_L_E_T_=' ' "
		cQuery    += "ORDER BY "+SqlOrder(SD2->(IndexKey()))

		cQuery    := ChangeQuery(cQuery)

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSD2,.T.,.T.)

		For nX := 1 To Len(aStruSD2)
			If aStruSD2[nX][2]<>"C"
				TcSetField(cAliasSD2,aStruSD2[nX][1],aStruSD2[nX][2],aStruSD2[nX][3],aStruSD2[nX][4])
			EndIf
		Next nX
	#ELSE
		MsSeek( OsFilial("SD2",aCols[n][nPFilial])+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA)
	#ENDIF
	While !Eof() .And. (cAliasSD2)->D2_FILIAL == OsFilial("SD2",aCols[n][nPFilial]) .And.;
		(cAliasSD2)->D2_DOC == SF2->F2_DOC .And.;
		(cAliasSD2)->D2_SERIE == SF2->F2_SERIE .And.;
		(cAliasSD2)->D2_CLIENTE == SF2->F2_CLIENTE .And.;
		(cAliasSD2)->D2_LOJA == SF2->F2_LOJA

		If (cAliasSD2)->D2_QTDEDEV < (cAliasSD2)->D2_QUANT
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se existe um tes de devolucao correspondente           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SF4")
			DbSetOrder(1)
			If MsSeek(OsFilial("SF4",aCols[n][nPFilial])+(cAliasSD2)->D2_TES)
				If Empty(SF4->F4_TESDV) .Or. !(SF4->(MsSeek(OsFilial("SF4",aCols[n][nPFilial])+SF4->F4_TESDV)))
					Help(" ",1,"DSNOTESDEV")
					lDevolucao := .F.
					Exit
				EndIf
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Calcula o Saldo a devolver                                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cTipoNF := (cAliasSD2)->D2_TIPO
			If	SF4->F4_PODER3=="D"
				nSldDev := CalcTerc((cAliasSD2)->D2_COD,(cAliasSD2)->D2_CLIENTE,(cAliasSD2)->D2_LOJA,(cAliasSD2)->D2_IDENTB6,(cAliasSD2)->D2_TES,cTipoNF)[1]
			Else
				nSldDev := (cAliasSD2)->D2_QUANT-(cAliasSD2)->D2_QTDEDEV
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Efetua a montagem da Linha                                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aLinha := {}
			AAdd( aLinha, { "D1_COD"    , (cAliasSD2)->D2_COD    , Nil } )
			AAdd( aLinha, { "D1_QUANT"  , (cAliasSD2)->D2_QUANT-(cAliasSD2)->D2_QTDEDEV, Nil } )
			AAdd( aLinha, { "D1_VUNIT"  , ((cAliasSD2)->D2_TOTAL+(cAliasSD2)->D2_DESCON+(cAliasSD2)->D2_DESCZFR)/(cAliasSD2)->D2_QUANT, Nil })

			If (cAliasSD2)->D2_QUANT==nSldDev
				AAdd( aLinha, { "D1_TOTAL"  , (cAliasSD2)->D2_TOTAL+(cAliasSD2)->D2_DESCON+(cAliasSD2)->D2_DESCZFR,Nil } )
				AAdd( aLinha, { "D1_VALDESC", (cAliasSD2)->D2_DESCON+(cAliasSD2)->D2_DESCZFR , Nil } )
			Else
				AAdd( aLinha, { "D1_TOTAL"  , A410Arred(aLinha[2][2]*aLinha[3][2],"D1_TOTAL"),Nil } )
				AAdd( aLinha, { "D1_VALDESC"  , A410Arred((cAliasSD2)->D2_DESCON/(cAliasSD2)->D2_QUANT*aLinha[2][2],"D1_VALDESC"),Nil } )
			EndIf

			AAdd( aLinha, { "D1_PICM"   , (cAliasSD2)->D2_PICM   , Nil } )
			AAdd( aLinha, { "D1_IPI"    , (cAliasSD2)->D2_IPI    , Nil } )
			AAdd( aLinha, { "D1_LOCAL"  , (cAliasSD2)->D2_LOCAL  , Nil } )
			AAdd( aLinha, { "D1_TES" 	, SF4->F4_CODIGO , Nil } )
			AAdd( aLinha, { "D1_CF" 	, SubStr("123",At(SubStr(SF4->F4_CF,1,1),"567"),1)+SubStr(SF4->F4_CF,2), Nil } )
			AAdd( aLinha, { "D1_UM"     , (cAliasSD2)->D2_UM , Nil } )
			If Rastro((cAliasSD2)->D2_COD)
				AAdd( aLinha, { "D1_LOTECTL", (cAliasSD2)->D2_LOTECTL, Nil } )
				AAdd( aLinha, { "D1_NUMLOTE", (cAliasSD2)->D2_NUMLOTE, Nil } )
			EndIf
			AAdd( aLinha, { "D1_NFORI"  , (cAliasSD2)->D2_DOC    , Nil } )
			AAdd( aLinha, { "D1_SERIORI", (cAliasSD2)->D2_SERIE  , Nil } )
			AAdd( aLinha, { "D1_ITEMORI", (cAliasSD2)->D2_ITEM   , Nil } )
			AAdd( aLinha, { "D1_IDENTB6", (cAliasSD2)->D2_IDENTB6, Nil } )
			AAdd( aLinha, { "D1_CC"     , (cAliasSD2)->D2_CCUSTO , Nil } )
			AAdd( aLinha, { "D1_CLVL"   , (cAliasSD2)->D2_CLVL   , Nil } )
			AAdd( aLinha, { "D1_CONTA"  , (cAliasSD2)->D2_CONTA  , Nil } )
			AAdd( aLinha, { "D1_ITEMCTA", (cAliasSD2)->D2_ITEMCC , Nil } )
			AAdd( aLinha, { "D1RECNO",    Iif(lQuery,(cAliasSD2)->SD2RECNO,(cAliasSD2)->(RECNO()) ), Nil } )

			If	ExistBlock("OM320LIN")
				aLinha := Execblock("OM320LIN",.F.,.F.,aLinha)
			EndIf

			AAdd( aItens, aLinha)
		EndIf

		dbSelectArea(cAliasSD2)
		dbSkip()
	EndDo
	If	lQuery
		dbSelectArea(cAliasSD2)
		dbCloseArea()
		dbSelectArea("SD2")
	EndIf
	If	lDevolucao
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se ha itens a serem devolvidos                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		If	Len(aItens)>0
			cFilAnt := aCols[n][nPFilial]

			If cPaisLoc != "BRA"
				OmsDevLoc(SF2->F2_ESPECIE,aCab,aItens)
			Else
				Mata103( aCab, aItens,3,.T. )
			EndIf
			cFilAnt := cFilOri

			aCols   := aClone(aColsLoc)
			aHeader := aClone(aHeaderLoc)
			n       := nPosACols
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Executa ponto de entrada apos o termino da nota fiscal          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If	ExistBlock("OM320DEV")
				dbSelectArea("SF2")
				dbSetOrder(1)
				MsSeek(aCols[n][nPFilial]+aCols[n][nPNFiscal]+aCols[n][nPSerie]+aCols[n][nPCliente]+aCols[n][nPLoja])

				ExecBlock("OM320DEV",.F.,.F.)
			EndIf
		Else
			Help(" ",1,"OMS320NFD") //Nota Fiscal de devolucao ja gerada
		EndIf
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a entrada da rotina                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsUnLockAll()

RestArea(aAreaSF2)
RestArea(aArea)
Return(.T.)
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OMS320Del ³ Autor ³ Henry Fila            ³ Data ³08.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de estorno do retorno de carga                        ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo realizar o estorno do retorno  ³±±
±±³          ³da carga                                                     ³±±
±±³          ³        .                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Oms320Del()

Local aArea      := GetArea()
Local aNfOri     := {}
Local nPosClie   := aScan( aHeader, { |x| AllTrim( x[2] ) == "F2_CLIENTE" } )
Local nPosLoja   := aScan( aHeader, { |x| AllTrim( x[2] ) == "F2_LOJA"   } )
Local nPosNFis   := aScan( aHeader, { |x| AllTrim( x[2] ) == "F2_DOC"   } )
Local nPosSerie  := aScan( aHeader, { |x| AllTrim( x[2] ) == "F2_SERIE"  } )
Local nPosCond   := aScan( aHeader, { |x| AllTrim( x[2] ) == "F2_COND"  } )
Local nPosFilial := aScan( aHeader, { |x| AllTrim( x[2] ) == "F2_FILIAL"  } )
Local lQuery     := .F.
Local cAliasSA1  := "SA1"
Local cAliasSD1  := "SD1"
Local cAliasSF1  := "SF1"
Local cIndSD1    := ""
Local cKeySD1    := ""
Local cSavFil    := cFilAnt
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica a filial da nota Fiscal de saida                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nPosFilial > 0
	cFilAnt := aCols[n][nPosFilial]
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se necessita criar o indice por nota original no SD1³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFDEF TOP

	If TcSrvType() != "AS/400"

		lQuery    := .T.
		cAliasSD1 := "TMPSF1"

		cQuery := "SELECT D1_FILIAL,D1_NFORI,D1_SERIORI,D1_DOC,D1_SERIE,D1_FORNECE,D1_LOJA,D1_TIPO,F1_TIPO,A1_NOME,SF1.R_E_C_N_O_ SF1RECNO "

		cQuery += "FROM "+RetSqlName("SD1")+" SD1, "
		cQuery += RetSqlName("SF1")+" SF1, "
		cQuery += RetSqlName("SA1")+" SA1 "
		cQuery += "WHERE SD1.D1_FILIAL = '"+xFilial("SD1")+"' AND "
		cQuery += "SD1.D1_NFORI = '"+aCols[n][nPosNFis]+"' AND "
		cQuery += "SD1.D1_SERIORI = '"+aCols[n][nPosSerie]+"' AND "
		cQuery += "SD1.D_E_L_E_T_=' ' AND "

		cQuery += "SF1.F1_FILIAL = '"+xFilial("SF1")+"' AND "
		cQuery += "SF1.F1_DOC = SD1.D1_DOC AND "
		cQuery += "SF1.F1_SERIE = SD1.D1_SERIE AND "
		cQuery += "SF1.F1_FORNECE = SD1.D1_FORNECE AND "
		cQuery += "SF1.F1_LOJA = SD1.D1_LOJA AND "
		cQuery += "SF1.F1_TIPO = SD1.D1_TIPO AND "
		cQuery += "SF1.D_E_L_E_T_=' ' AND "

		cQuery += "SA1.A1_FILIAL = '"+xFilial("SA1")+"' AND "
		cQuery += "SA1.A1_COD  = SF1.F1_FORNECE AND "
		cQuery += "SA1.A1_LOJA = SF1.F1_LOJA AND "
		cQuery += "SA1.D_E_L_E_T_=' ' "

		cQuery += "GROUP BY D1_FILIAL,D1_NFORI,D1_SERIORI,D1_DOC,D1_SERIE,D1_FORNECE,D1_LOJA,D1_TIPO,F1_TIPO,A1_NOME,SF1.R_E_C_N_O_"

		cQuery := ChangeQuery(cQuery)

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSD1,.T.,.T.)

		cAliasSA1  := "TMPSF1"
		cAliasSD1  := "TMPSF1"
		cAliasSF1  := "TMPSF1"

	Else
#ENDIF
		If lCriaInd
			dbSelectArea("SD1")
			dbSetOrder(2)
			cIndSD1 := CriaTrab(NIL,.F.)

			cKeySD1 := "D1_FILIAL+D1_NFORI+D1_SERIORI"
			IndRegua("SD1",cIndSD1,cKeySD1)
			nIndSD1 := RetIndex("SD1")+1

			#IFNDEF TOP
				dbSetIndex(cIndSD1+OrdBagExT())
			#ENDIF

			lCriaInd := .F.

		EndIf

#IFDEF TOP
	EndIf
#ENDIF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Varre a notas orginais para trazer para selecao                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lQuery
	dbSelectArea("SD1")
	dbSetOrder(nIndSD1)
	MsSeek(xFilial("SD1")+aCols[n][nPosNFis]+aCols[n][nPosSerie])
EndIf
	While !Eof() .And. (cAliasSD1)->D1_FILIAL+(cAliasSD1)->D1_NFORI+(cAliasSD1)->D1_SERIORI == ;
		xFilial("SD1")+aCols[n][nPosNFis]+aCols[n][nPosSerie]

		If aScan(aNfOri,{|x| x[1]+x[2]+x[3]+x[4] == (cAliasSD1)->D1_DOC+(cAliasSD1)->D1_SERIE+(cAliasSD1)->D1_FORNECE+(cAliasSD1)->D1_LOJA}) == 0 .And.;
			(cAliasSD1)->D1_TIPO == "D"

			If !lQuery
				SF1->(dbSetOrder(1))
				SF1->(MsSeek(xFilial("SF1")+(cAliasSD1)->D1_DOC+(cAliasSD1)->D1_SERIE+(cAliasSD1)->D1_FORNECE+(cAliasSD1)->D1_LOJA))
				If (cAliasSD1)->D1_TIPO != (cAliasSF1)->F1_TIPO
					dbSelectArea(cAliasSD1)
					dbSkip()
					Loop
				EndIf
			EndIf

			If !lQuery
				SA1->(dbSetOrder(1))
				SA1->(MsSeek(xFilial("SA1")+(cAliasSD1)->D1_FORNECE+(cAliasSD1)->D1_LOJA))
			EndIf

			Aadd(aNfOri,{(cAliasSD1)->D1_DOC,(cAliasSD1)->D1_SERIE,(cAliasSD1)->D1_FORNECE,(cAliasSD1)->D1_LOJA,(cAliasSA1)->A1_NOME,Iif(lQuery,(cAliasSD1)->SF1RECNO,(cAliasSF1)->(Recno()))})

		EndIf
		dbSelectArea(cAliasSD1)
		dbSkip()
	Enddo

Do Case
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Qdo existir apenas uma nota fiscal de devolucao                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case Len(aNfOri) == 1
		SF1->(MsGoto(aNfOri[1,6]))
		If cPaisLoc != "BRA"
			NFxExclui("SF1",,SF1->(Recno()))
		Else
			Mata103(,,5,.T.)
		EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Qdo existir diversas notas de devolucao deve haver intervencao do  ³
	//³usuario                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	Case Len(aNfOri) > 1
		DEFINE MSDIALOG oDlgDev FROM 009, 000 TO 28,80 TITLE OemtoAnsi(STR0020) OF oMainWnd //"Notas Fiscais Devolvidas"

			@ 015,005 LISTBOX oNfOri VAR cVar Fields HEADER OemtoAnsi(STR0015),;  //"Nota Fiscal"
															OemtoAnsi(STR0016),; //"Serie"
															OemtoAnsi(STR0017),; //"Cliente"
															OemtoAnsi(STR0018),; //"Loja"
															OemtoAnsi(STR0019) ; //"Nome"
															SIZE 300,120 OF oDlgDev PIXEL
			oNfOri:SetArray(aNfOri)
			oNfOri:bLine:={ ||{aNfOri[oNfOri:nAT,1],;
								aNfOri[oNfOri:nAT,2],;
								aNfOri[oNfOri:nAT,3],;
								aNfOri[oNfOri:nAT,4],;
								aNfOri[oNfOri:nAT,5]}}
			oNfOri:Refresh()
		If cPaisLoc != "BRA"
			bButtonOk := { || NFxExclui("SF1",,aNfOri[oNfOri:nAT,6]),oDlgDev:End()}
		Else
			bButtonOk := { || SF1->(MsGoto(aNfOri[oNfOri:nAT,6])),Mata103(,,5,.T.),oDlgDev:End()}
		EndIf

		ACTIVATE MSDIALOG  oDlgDev ON INIT EnchoiceBar( oDlgDev, bButtonOk , {||oDlgDev:End()}) CENTERED
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Qdo nao existir nota fiscal de devolucao                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case Len(aNfOri) == 0
		Help(" ",1,"OMS320NODV")
EndCase
If lQuery
	dbSelectArea(cAliasSD1)
	dbCloseArea()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura a integridade da rotina                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFilAnt := cSavFil
RestArea(aArea)
Return(.T.)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OMS320EST ³ Autor ³ Henry Fila            ³ Data ³08.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de estorno do retorno de carga                        ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo realizar o estorno do retorno  ³±±
±±³          ³de carga                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Oms320Est()
Local aArea := GetArea()
Local lTabDFI := AliasIndic("DFI")
Local lRet    := .T.
Local cTipUso := "2" //--Carga

If DAK->DAK_ACEFIN == "1" .Or. DAK->DAK_ACEFIN == "3"
	Help(" ",1,"OMS320JAFIN") //"Acerto financeiro ja efetuado"
	lRet := .F.
EndIf

If DAK->DAK_ACECAR == "2"
	MsgAlert(STR0038,STR0039) //"Retorno de carga não efetuado !"##"Estorno de retorno de carga"
	lRet := .F.
EndIf

If lRet .And. lTabDFI
	DTY->(dbSetOrder(5))
	If DTY->(dbSeek(xFilial("DTY")+cTipUso+DAK->DAK_IDENT))
		MsgAlert(STR0030) //"Contrato de Carreteiro gerado, nao e permitido Estornar o Retorno da Carga"
		lRet := .F.
	EndIf
EndIf

If lRet .And. MsgYesNo(OemtoAnsi(STR0007)) //"Confirma o estorno do retorno da carga ?"
	Begin Transaction

		If lRet
			OsAvalDAK("DAK",6)
		EndIf

		If ExistBlock("OM320EST")
			ExecBlock("OM320EST",.F.,.F.)
		EndIf

	End Transaction
EndIf
RestArea(aArea)
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OMS320AP  ³ Autor ³ Henry Fila            ³ Data ³08.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de apontamento de entrega da carga                    ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo realizar o estorno do retorno  ³±±
±±³          ³de carga                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Oms320Ap()

Local aArea     := GetArea()
Local aAreaDAI  := DAI->(GetArea())
Local aPosObj   := {}
Local aObjects  := {}
Local aSize     := {}
Local aInfo     := {}
Local aGet      := {}
Local aRecno    := {}

Local nPosCli   := 0
Local nPosLoja  := 0
Local nPosHrChg := 0
Local nPosTmSrv := 0
Local nPosHrSai := 0
Local nPosSeq   := 0
Local nUsado    := 0
Local nPosChgRea:= 0
Local nPosTmRea := 0
Local nPosSdRea := 0
Local nOpca     := 0
Local nCntFor   := 0
Local nCntFor2  := 0

Local cSeek     := ""
Local cWhile    := ""

Private aHeader := {}
Private aCols   := {}

dbSelectArea("SX3")
dbSetOrder(2)
MsSeek("DAK_COD")
aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

dbSelectArea("SX3")
dbSetOrder(2)
MsSeek("DAK_DATA")
aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se ja foi efetuado o apontamento da carga³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DAH->(dbSetOrder(1))
If DAH->(MsSeek(xFilial("DAH")+DAK->DAK_COD+DAK->DAK_SEQCAR))
	cSeek  := xFilial("DAH")+DAK->DAK_COD+DAK->DAK_SEQCAR
	cWhile := "DAH->DAH_FILIAL+DAH->DAH_CODCAR+	DAH->DAH_SEQCAR"
	FillGetDados(2,"DAH",1,cSeek,{|| &cWhile },{||.T.},/*aNoFields*/,/*aYesFields*/,/*lOnlyYes*/,/*cQuery*/,/*bMontCols*/,/*lEmpty*/,/*aHeaderAux*/,/*aColsAux*/,{|x| Oms320ACol(x,@aRecno)},/*bBeforeCols*/)
Else

	// Apenas monta o aHeader, o aCols sera preenchido manualmente pois existem linhas 
	// que podem ser aglutinadas por cliente
	FillGetDados(2,"DAH",1,/*cSeek*/,/*{|| &cWhile }*/,{||.F.},/*aNoFields*/,/*aYesFields*/,/*lOnlyYes*/,/*cQuery*/,/*bMontCols*/,/*lEmpty*/,/*aHeaderAux*/,/*aColsAux*/,/*bAfterCols*/,/*bBeforeCols*/)

	nPosCli    := GDFieldPos("DAH_CODCLI")
	nPosLoja   := GDFieldPos("DAH_LOJA")
	nPosHrChg  := GDFieldPos("DAH_HRCHEG")
	nPosTmSrv  := GDFieldPos("DAH_TMSERV")
	nPosHrSai  := GDFieldPos("DAH_HRSAID")
	nPosSeq    := GDFieldPos("DAH_SEQUEN")
	nPosChgRea := GDFieldPos("DAH_CHGREA")
	nPosTmRea  := GDFieldPos("DAH_TMREAL")
	nPosSdRea  := GDFieldPos("DAH_SDREAL")
	nPosRec    := GDFieldPos("DAH_REC_WT")
	nPosAlias  := GDFieldPos("DAH_ALI_WT")

	aCols := {}
	ADel(aHeader,nPosAlias)
	ADel(aHeader,nPosRec)
	ASize(aHeader,Len(aHeader)-2)
	nUsado := Len(aHeader)


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso ainda nao foi feito o apontamento faz resumo da carga³
	//³para trazer ja preechido                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DAI->(dbSetOrder(1))
	If DAI->(MsSeek(xFilial("DAI")+DAK->DAK_COD+DAK->DAK_SEQCAR))

		While DAI->(!Eof()) .And. DAI->DAI_FILIAL == xFilial("DAI") .And. ;
									DAI->DAI_COD == DAK->DAK_COD .And. ;
									DAI->DAI_SEQCAR == DAK->DAK_SEQCAR 

			nPosCols := Ascan(aCols,{|x| x[nPosCli]+x[nPosLoja] == DAI->DAI_CLIENT+DAI->DAI_LOJA })
			If nPosCols == 0
				aadd(aCols,Array(nUsado+1))
				nPosCols := Len(aCols)

				// Cria variaveis aCols
				For nCntFor := 1 To nUsado
					If ( aHeader[nCntFor][10] != "V" )
						aCols[Len(aCols)][nCntFor] := DAH->(FieldGet(FieldPos(aHeader[nCntFor][2])))
					Else
						aCols[Len(aCols)][nCntFor] := CriaVar(aHeader[nCntFor,2])
					EndIf
				Next

				aCols[nPosCols][nPosSeq]   := DAI->DAI_SEQUEN
				aCols[nPosCols][nPosCli]   := DAI->DAI_CLIENT
				aCols[nPosCols][nPosLoja]  := DAI->DAI_LOJA
				aCols[nPosCols][nPosHrChg] := DAI->DAI_CHEGAD
				aCols[nPosCols][nPosTmSrv] := DAI->DAI_TMSERV
				aCols[nPosCols][nPosHrSai] := IntToHora(HoratoInt(DAI->DAI_CHEGAD,2)+HoraToInt(DAI->DAI_TMSERV,4),2)

			Else
				aCols[nPosCols][nPosTmSrv] += IntToHora(HoratoInt(aCols[nPosCols][nPosTmSrv],4)+HoratoInt(DAI->DAI_TMSERV,4),4)
				aCols[nPosCols][nPosHrSai] += IntToHora(HoraToInt(aCols[nPosCols][nPosHrChg],2)+HoratoInt(aCols[nPosCols][nPosTmSrv],4),2)
			Endif

			aCols[nPosCols][nPosChgRea]:= aCols[nPosCols][nPosHrChg]
			aCols[nPosCols][nPosTmRea] := aCols[nPosCols][nPosTmSrv]
			aCols[nPosCols][nPosSdRea] := aCols[nPosCols][nPosHrSai]

			aCols[Len(aCols)][Len(aHeader)+1] := .F.

			DAI->(dbSkip())

		EndDo

	Endif

EndIf

aSize := MsAdvSize()
aAdd(aObjects, { 100, 020, .T., .F. } )
aAdd(aObjects, { 100, 100, .T., .T. } )
aInfo   := { aSize[1], aSize[2], aSize[3], aSize[4], 5, 5 }
aPosObj := MsObjSize( aInfo, aObjects,.T.)

DEFINE MSDIALOG oDlg TITLE OemtoAnsi(STR0006) From aSize[7],0 To aSize[6],aSize[5] of oMainWnd PIXEL //"Notas Fiscais da Carga

	@ aPosObj[1,1],aPosObj[1,2] TO aPosObj[1,3],aPosObj[1,4] LABEL "" OF oDlg PIXEL

	@ 12,007 SAY aGet[1][1] SIZE 50,7 OF oDlg PIXEL
	@ 10,037 MsGet DAK->DAK_COD		WHEN .F. SIZE 30,7 OF oDlg PIXEL
	@ 10,067 MsGet DAK->DAK_SEQCAR	WHEN .F. SIZE 20,7 OF oDlg PIXEL

	@ 12,097 SAY aGet[2][1] SIZE 50,7 OF oDlg PIXEL
	@ 10,117 MsGet DAK->DAK_DATA	WHEN .F. SIZE 40,7 OF oDlg PIXEL

	oGetD := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],3,"AllwaysTrue","AllWaysTrue()",,.F.,,1,,9999)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(oGetd:TudoOk(),(nOpcA := 1,oDlg:End()),nOpcA := 0)},{||oDlg:End()})

If nOpca == 1

	For nCntFor := 1 To Len(aCols)
		If !aCols[nCntFor,Len(aCols[nCntFor])]

			If nCntFor > Len(aRecno)
				RecLock("DAH",.T.)
			Else
				DAH->(dbGoto(aRecno[nCntFor]))
				RecLock("DAH",.F.)
			Endif


			For nCntFor2 := 1 To Len(aHeader)
				If (aHeader[nCntFor2][10] != "V" )
					DAH->(FieldPut(FieldPos(aHeader[nCntFor2][2]),aCols[nCntFor][nCntFor2]))
				EndIf
			Next nCntFor2

			DAH->DAH_FILIAL := xFilial("DAH")
			DAH->DAH_CODCAR := DAK->DAK_COD
			DAH->DAH_SEQCAR := DAK->DAK_SEQCAR

			MsUnlock()
		Else

			If nCntFor <= Len(aRecno)
				DAH->(dbGoto(aRecno[nCntFor]))
				RecLock("DAH")
					dbDelete()
				MsUnlock()
			Endif

		Endif

	Next nCntFor

Endif

RestArea(aAreaDAI)
RestArea(aArea)
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OMS320Calc³ Autor ³ Henry Fila            ³ Data ³08.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de calculo do apontamento                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                          ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo realizar o calculo do intervalo³±±
±±³          ³do apontamento                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Oms320Calc()
Local cCampo   := ReadVar()
Local nPosCheg := Ascan(aHeader,{|x| Alltrim(x[2]) == "DAH_CHGREA"})
Local nPosTSer := Ascan(aHeader,{|x| Alltrim(x[2]) == "DAH_TMREAL"})
Local nPosSai  := Ascan(aHeader,{|x| Alltrim(x[2]) == "DAH_SDREAL"})

Do Case
	Case cCampo == "M->DAH_CHGREA"
		aCols[n][nPosSai] := IntToHora(HoratoInt(M->DAH_CHGREA,2)+HoratoInt(aCols[n][nPosTSer],4),2)

	Case cCampo == "M->DAH_TMREAL"
		aCols[n][nPosSai] := IntToHora(HoratoInt(aCols[n][nPosCheg],2)+HoratoInt(M->DAH_TMREAL,4),2)	
EndCase

Return(.T.)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A320NfData ³ Autor ³ Guilherme C. Leal    ³ Data ³2002.09.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Array com campos do cabecalho da NF.                  ³±±
±±³          ³ExpN2: Array com campos dos Itens da NF.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A320NfData(aCab, aItens)
Local nI := 0
Local nJ := 0
Local nPosCpo := 0
Local cCampo := ""

AEval(aCab, {|x,y| &("M->"+x[1]) := x[2] } )

If Len(aItens) = 0
	Return
EndIf

aCols := {}

For nI := 1 To Len(aItens)
	oGetDados:AddLine()
	For nJ := 1 To Len(aHeader)
		cCampo  := Upper(Alltrim(aHeader[nJ][2]))
		nPosCpo := AScan(aItens[nI],{|x| Upper(Alltrim(x[1]))==cCampo })
		If nPosCpo >0
			aCols[Len(aCols)][nJ] := aItens[nI][nPosCpo][2]
		EndIf
	Next nJ
Next nI

oGetDados:lNewLine := .F.
MaFisClear()
MaColsToFis(aHeader,aCols,,"MT100",.T.)
oGetDados:obrowse:refresh()

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OmsDevLoc  ³ Autor ³ Guilherme C. Leal    ³ Data ³2001.12.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Tipo de Documento                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function OmsDevLoc(cEspNF,aCab,aItens)
Local oDlgRet,oSBtn2,oSBtn3,oSay4,oCboTipos
Local aTpNf := {}
Local anTipos := {}
cEspNF := Alltrim(cEspNF)
cEspecie := Alltrim(cEspNF)
Do Case
	Case !IsRemito(1,'SF2->F2_TIPODOC')
		AAdd(aTpNf, "NCC - " + Posicione("SX5",1,xFilial("SX5")+ "42NCC   ","X5Descri()"))
		AAdd(anTipos , 4)

		AAdd(aTpNf, "NDE - " + Posicione("SX5",1,xFilial("SX5")+ "42NDE   ","X5Descri()"))
		AAdd(anTipos , 5)

		AAdd(aTpNf, "RFD - " + Posicione("SX5",1,xFilial("SX5")+ "42RFD   ","X5Descri()"))
		AAdd(anTipos , 51)

	Case IsRemito(1,'SF2->F2_TIPODOC')

		AAdd(aTpNf, "RFD - " + Posicione("SX5",1,xFilial("SX5")+"42RFD   ","X5Descri()"))
		AAdd(anTipos , 51)

EndCase

If Len(anTipos) == 1
	NFxInclui( anTipos[1],{ || A320NfData(aCab, aItens) } )
	Return
EndIf

oDlgRet := MSDIALOG():Create()
oDlgRet:cName := "oDlgRet"
oDlgRet:cCaption := FunDesc()
oDlgRet:nLeft := 0
oDlgRet:nTop := 0
oDlgRet:nWidth := 306
oDlgRet:nHeight := 160
oDlgRet:lShowHint := .F.
oDlgRet:lCentered := .T.

oSay4 := TSAY():Create(oDlgRet)
oSay4:cName := "oSay4"
oSay4:cCaption := STR0022
oSay4:nLeft := 14
oSay4:nTop := 13
oSay4:nWidth := 255
oSay4:nHeight := 28
oSay4:lShowHint := .F.
oSay4:lReadOnly := .F.
oSay4:Align := 0
oSay4:lVisibleControl := .T.
oSay4:lWordWrap := .F.
oSay4:lTransparent := .F.

oCboTipos:= TComboBox():Create(oDlgRet)
oCboTipos:aItems := AClone(aTpNf)
oCboTipos:cName := "oSay4"
oCboTipos:nLeft := 16
oCboTipos:nTop := 35
oCboTipos:nWidth := 255
oCboTipos:nHeight := 28
oCboTipos:lShowHint := .F.
oCboTipos:Align := 0
oCboTipos:lVisibleControl := .T.

oSBtn2 := SBUTTON():Create(oDlgRet)
oSBtn2:cName := "oSBtn2"
oSBtn2:nLeft := 165
oSBtn2:nTop := 100
oSBtn2:nWidth := 52
oSBtn2:nHeight := 22
oSBtn2:lShowHint := .F.
oSBtn2:lReadOnly := .F.
oSBtn2:Align := 0
oSBtn2:lVisibleControl := .T.
oSBtn2:nType := 1
oSBtn2:bAction := { || NFxInclui( anTipos[Max(1,oCboTipos:nAt)],{ || A320NfData(aCab, aItens) } ) , oDlgRet:End() }

oSBtn3 := SBUTTON():Create(oDlgRet)
oSBtn3:cName := "oSBtn3"
oSBtn3:nLeft := 225
oSBtn3:nTop := 100
oSBtn3:nWidth := 52
oSBtn3:nHeight := 22
oSBtn3:lShowHint := .F.
oSBtn3:lReadOnly := .F.
oSBtn3:Align := 0
oSBtn3:lVisibleControl := .T.
oSBtn3:nType := 2
oSBtn3:bAction := { || oDlgRet:End() }

oDlgRet:Activate()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Marco Bianchi         ³ Data ³01/09/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³    1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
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
Private aRotina := {	{ OemtoAnsi(STR0002),	"PesqBrw"  ,0,1,0,.F.},;	//"Pesquisa"
						{ OemtoAnsi(STR0003),	"Oms320Man",0,2,0,NIL},;	//"Visualiza"
						{ OemtoAnsi(STR0004),	"Oms320Man",0,4,0,NIL},;	//"Efetua Retorno"
						{ OemtoAnsi(STR0005),	"Oms320Est",0,5,0,NIL},;	//"Estorna Retorno"
						{ OemtoAnsi(STR0037),	"Oms320Leg",0,6,0,.F.} }	//"Legenda"
If ExistBlock("OM320MNU")
	ExecBlock("OM320MNU",.F.,.F.)
EndIf
Return(aRotina)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OmsLOkCmp³ Autor ³ Rodolfo                ³ Data ³12.05.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Linha Ok da digitacao do valor informado                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OmsLOkCmp()
Local lRet    := .T.
Local aKeyCmp := {'DVW_CODPAS'}
//-- Nao avalia linhas deletadas
If !GDdeleted(n) .And. (lRet:=MaCheckCols(aHeader,aCols,n))
	//-- Analisa se ha itens duplicados na GetDados
	lRet := GDCheckKey(aKeyCmp, 4)
EndIf
Return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsTOkCmp³ Autor ³ Rodolfo                ³ Data ³12.05.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Tudo Ok da digitacao do valor informado                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OmsTOkCmp()
Local lRet := .T.
//-- Analisa se os campos obrigatorios da GetDados foram informados
If	lRet
	lRet := oGetCmp:ChkObrigat(n)
EndIf
//-- Analisa o linha ok
If	lRet
	lRet := OmsLOkCmp()
EndIf
Return(lRet)
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Oms320Leg³ Autor ³ Andre Godoi            ³ Data ³01.04.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Legenda                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Oms320Leg()
Local aCores
aCores := {	{ 'BR_VERDE',		STR0035 },; //"Não efetuado"
			{ 'BR_VERMELHO',	STR0036 } } //"Efetuado"
BrwLegenda( cCadastro, STR0037, aCores) //"Legenda"
Return(Nil)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Oms320Rec ³ Autor ³ Marco Bianchi         ³ Data ³22/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao disparada para validar cada registro da tabela      ³±±
±±³          ³ SF2 e adicionar recno no array aRecSF2.                    ³±±
±±³          ³ Se retornar .T. considera o registro.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1: Array com numero dos registros da tabela SF2         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Oms320Rec(aRecSF2,lQuery,cAliasSF2)
aAdd(aRecSF2,Iif(lQuery,(cAliasSF2)->SF2RECNO, SF2->(Recno())))
Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Oms320ACol³ Autor ³ Marco Bianchi         ³ Data ³22/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza campo Hora de Saida                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico. Se .F. sai do laco While da FillGetdados            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1: Array aCols                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Oms320ACol(aCols,aRecno)
Local nPosHrSai  := GDFieldPos("DAH_HRSAID")
aCols[Len(aCols)][nPosHrSai] := IntToHora(HoraToint(DAH->DAH_HRCHEG,2)+HoraToInt(DAH->DAH_TMSERV,4),2)
aadd(aRecno,DAH->(Recno()))
Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Oms320ACol³ Autor ³ Fabio Sampaio         ³ Data ³11/07/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza X3_USADO		                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³												              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1:			                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function AjustaSx3()

	SX3->(DbSetOrder(1))
	SX3->(MsSeek('DVW'))
	While SX3->(! Eof() .And. SX3->X3_ARQUIVO == 'DVW')
		If AllTrim(SX3->X3_CAMPO)$'DVW_CODPAS.DVW_DESPAS.DVW_VALOR'
			RecLock('SX3', .F.) 
			Replace X3_USADO  With "€€€€€€€€€€€€€€ "
			MsUnlock()
		EndIf
		SX3->(DbSkip())
	EndDo

Return ()
