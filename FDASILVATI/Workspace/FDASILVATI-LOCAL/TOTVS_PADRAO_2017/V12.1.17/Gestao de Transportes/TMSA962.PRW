#INCLUDE "TMSA962.CH"
#Include "PROTHEUS.CH"
#DEFINE USADO CHR(0)+CHR(0)+CHR(1)

Static lTMSItCt := Iif(FindFunction("TmsUniNeg"),TmsUniNeg(),.F.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSA962  ³ Autor ³Valdemar Roberto Mognon³ Data ³23.09.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Simulado dos Novos Clientes                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nil                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS (Modulo de Transporte)                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSA962()
	Local cTitulo   	:= STR0001 //"Simulado dos Novos Clientes"
	Local cDesc1    	:= STR0002 //"Calcula os documentos para impressao do simulado"
	Local cDesc2    	:= STR0003 //"dos novos clientes, conforme LayOut Selecionado."
	Local cDesc3  		:= ""
	Local cPerg	 	 	:= "TMA962"
	Local aSays     	:= {}
	Local aButtons  	:= {}
	Local nOpca		 	:= 0
	Local cAliasQry 	:= GetNextAlias()
	Local lForm     	:= .F.
	Local cQuery    	:= ""
	Local cArquivo  	:= "newcli" + PswRet()[1][1] + ".par"
	Local cBuffer   	:= ""
	Local nHandle  	 	:= 0
	Local cAliasTRB 	:= "NEWCLI" + PswRet()[1][1]
	Local nJobHan   	:= 0
	Local bProcesso     := {|oSelf| TMSA962Qry(oSelf,cAliasTRB,lForm,nHandle,cArquivo) }
	Local oTProces
	Private lVersao101	:= GetRpoRelease() >= "R1.1"
	Private aJobs   	:= {}
	Private lJob    	:= .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega as perguntas selecionadas TMA962                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³mv_par01 - Cod Novo Cliente:                                           ³
//³mv_par02 - Loja Novo Cliente:                                          ³
//³mv_par03 - Nome Novo Cliente :                                         ³
//³mv_par04 - Data Proc De:                                               ³
//³mv_par05 - Data Proc Ate:                                              ³
//³mv_par06 - Arquivo Proc:                                               ³
//³mv_par07 - Base Cliente:                                               ³
//³mv_par08 - Loja Base Cliente:                                          ³
//³mv_par09 - Tipo Transporte :                                           ³
//³mv_par10 - Documento : (CTRC/Nota Fiscal/Ambos)                        ³
//³mv_par11 - Tipo Frete : (CIF/FOB/Ambos)                                ³
//³mv_par12 - Filial Origem                                               ³
//³mv_par13 - Com Imposto ? (S/N)                                         ³
//³mv_par14 - Tab Frete Simulado :                                        ³
//³mv_par15 - Tipo Tab Simulado :                                         ³
//³mv_par16 - Produto Simulado :                                          ³
//³mv_par17 - Servico Simulado :                                          ³
//³mv_par18 - Tab Frete Padrao :                                          ³
//³mv_par19 - Tipo Tab Padrao :                                           ³
//³mv_par20 - Produto Padrao :                                            ³
//³mv_par21 - Servico Padrao :                                            ³
//³mv_par22 - Calcula por Ajuste ? (S/N)                                  ³
//³mv_par23 - Tipo Relatorio:  Composicao Faixa                           ³
//³                            Resumo Cliente                             ³
//³		           			    Fil. Negociacao / Cliente                 ³
//³				     		   	 Fil. Negociacao / UF Calculo             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega as perguntas selecionadas TMA962A                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³mv_par01 - Cod Novo Cliente:                                           ³
//³mv_par02 - Loja Novo Cliente:                                          ³
//³mv_par03 - Nome Novo Cliente :                                         ³
//³mv_par04 - Data Proc De:                                               ³
//³mv_par05 - Data Proc Ate:                                              ³
//³mv_par06 - Arquivo Proc:                                               ³
//³mv_par07 - Base Cliente:                                               ³
//³mv_par08 - Loja Base Cliente:                                          ³
//³mv_par09 - Tipo Transporte :                                           ³
//³mv_par10 - Documento : (CTRC/Nota Fiscal/Ambos)                        ³
//³mv_par11 - Tipo Frete : (CIF/FOB/Ambos)                                ³
//³mv_par12 - Filial Origem                                               ³
//³mv_par13 - Com Imposto ? (S/N)                                         ³
//³mv_par14 - Tab Frete Simulado :                                        ³
//³mv_par15 - Tipo Tab Simulado :                                         ³
//³mv_par16 - Produto Simulado :                                          ³
//³mv_par17 - Servico Simulado :                                          ³
//³mv_par18 - Negociação Simulado :                                       ³
//³mv_par19 - Tab Frete Padrao :                                          ³
//³mv_par20 - Tipo Tab Padrao :                                           ³
//³mv_par21 - Produto Padrao :                                            ³
//³mv_par22 - Servico Padrao :                                            ³
//³mv_par23 - Negociação Padrao :                                         ³
//³mv_par24 - Calcula por Ajuste ? (S/N)                                  ³
//³mv_par25 - Tipo Relatorio:  Composicao Faixa                           ³
//³                            Resumo Cliente                             ³
//³		           			    Fil. Negociacao / Cliente                 ³
//³				     		   	 Fil. Negociacao / UF Calculo             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If lTMSItCt
		cPerg:= "TMA962A"
	EndIf
	
	Pergunte(cPerg,.F.)

	If ( nJobHan := TmsLock(cAliasTRB,.T.,.F.) ) == -1
		Help(' ',1,'TMSA96207' )  //-- "Apenas uma conexao do simulado por usuario e permitida"
	Return .F.
	EndIf

	If TCCanOpen( cAliasTRB )
		If MsgYesNo(STR0006) // "Existe um processamento do simulado pendente, deseja finaliza-lo?"
			If File(cArquivo)
				lForm := .T.
				FT_FUse(cArquivo)
				FT_FGoTop()
				DbSelectArea("SX1")
				DbSetOrder(1)
				DbSeek(cPerg)
				While !Eof() .And. SX1->X1_GRUPO == cPerg
					Reclock("SX1",.F.)
					If X1_GSC == "C"
						cBuffer       := FT_FReadLn()
						cBuffer       := Substr(cBuffer,At("=",cBuffer)+1,1)
						SX1->X1_PRESEL:= Val(cBuffer)
					Else
						cBuffer       := FT_FReadLn()
						cBuffer       := AllTrim( Substr(cBuffer,At("=",cBuffer)+1,60) )
						SX1->X1_CNT01 := cBuffer
					EndIf
					SX1->(MsUnlock())
					FT_FSKIP()
					SX1->(DbSkip())
				EndDo
			Else
				lForm := .F.
			EndIf
		Else
			TcDelFile(cAliasTRB)
		EndIf
	EndIf

	If File(cArquivo)
		Ferase(cArquivo)
	EndIf
	nHandle := FCreate(cArquivo, 0)
	DbSelectArea("SX1")
	DbSetOrder(1)
	DbSeek(cPerg)
	While !Eof() .And. SX1->X1_GRUPO == cPerg
		If X1_GSC == "C"
			cBuffer := AllTrim( SX1->X1_VARIAVL ) + "=" + AllTrim( Str(SX1->X1_PRESEL)) + "   " + CHR(13)+ CHR(10)
		Else
			cBuffer := AllTrim( SX1->X1_VARIAVL ) + "=" + SX1->X1_CNT01 + "   " + CHR(13)+ CHR(10)
		EndIf
		Fwrite(nHandle,cBuffer,Len(cBuffer))
		SX1->(DbSkip())
	EndDo
	
	oTProces := tNewProcess():New( "TMSA962" , STR0001, bProcesso , STR0002, cPerg,,,,,.T.,.T.  )
	oTProces:SaveLog(OemToAnsi(STR0007))


	TmsUnLock(nJobHan)
	Tm960Apaga("newcli")
Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA962Qry³ Autor ³Valdemar Roberto Mognon³ Data ³23.09.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Executa Query                          			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSA962Qry()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA962                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSA962Qry(oSelf,cAliasTRB,lForm,nHandle,cArquivo)
	Local cQuery    := ''
	Local cQueryCnt := ''
	Local cDocTMS   := ''
	Local	cCatTab   := ''
	Local cPesCob   := SuperGetMV("MV_PESCOB",NIL,"")
	Local cAliasQry := GetNextAlias()
	Local nQtdTot   := 0
	Local nNumJobs  := 0
	Local nX        := 0
	Local nRecno    := 0
	Local cAliasTmp := GetNextAlias()
	Local cWhere    := ''
	Private lJob    := .T.
	Private nDivJob := 0
	If Empty(mv_par14) .Or. Empty(mv_par15) .Or. Empty(mv_par17)
		Help(' ',1,'TMSA96201' )  // "Informe a Tabela de Frete / Tipo da Tab. Frete / Servico ..."
	Return .F.
	EndIf

	DT0->(dbSetOrder(1))
	If !DT0->(MsSeek(xFilial('DT0') + mv_par14 + mv_par15))
		Help(' ',1,'TMSA96202' )  // "Nao existe preco cadastrado para a Tabela de Informada ..."
	Return .F.
	EndIf

	cCatTab := Posicione('DTL',1, xFilial('DTL') + mv_par14 + mv_par15,'DTL_CATTAB')
	If cCatTab ==  StrZero(2,Len(DT0->DT0_CATTAB))
		Help(' ',1,'TMSA96203' )  // "Nao sera permitido utilizar tabelas de frete a Pagar ..."
	Return .F.
	EndIf

	If !lTMSItCt
		If mv_par23 == 1 .And. Empty(cPesCob)
			Help(' ',1,'TMSA96204' )  // "Parametro MV_PESCOB (Componente Peso Cobrado) nao esta preenchido ..."
			Return .F.
		EndIf
	Else
		If mv_par25 == 1 .And. Empty(cPesCob)
			Help(' ',1,'TMSA96204' )  // "Parametro MV_PESCOB (Componente Peso Cobrado) nao esta preenchido ..."
			Return .F.
		EndIf
	EndIf

	cQuery    := "SELECT DEF_FILDOC FILDOC,DEF_DOC DOC,DEF_SERIE SERIE,DEF_TIPFRE TIPFRE,DEF_PESO PESO,DEF_PESOM3 PESOM3,DEF_PESCOB PESCOB,DEF_VALMER VALMER,"
	cQuery    += "' ' CLICAL,' ' LOJCAL,DEF_CLITXT CLIREM,DEF_LOJTXT LOJREM,' ' CLIDES,' ' LOJDES,' ' CLIDEV,' ' LOJDEV,' ' CLIDPC,' ' LOJDPC,DEF_CDRORI CDRORI,"
	cQuery    += "DEF_CDRDES CDRDES,DEF_FILDOC FILNEG,DEF_FILDES FILDES,DEF_QTDVOL QTDVOL,DEF_DOCTMS DOCTMS,DEF_TIPTRA TIPTRA,DEF_DATPRO DATEMI,DEF_CDRCAL CDRCAL,"
	cQuery    += "DEF_SERTMS SERTMS,' ' NCONTR,' ' TABFRE,' ' TIPTAB,' ' SERVIC,' ' CNPJPAI,' ' CODPAI,' ' LOJPAI, R_E_C_N_O_ RECNODT6 "
	cQuery    += "  FROM " + RetSqlName("DEF") + " DEF "

	cWhere    := " WHERE DEF_FILIAL = '" + xFilial("DEF") + "'"
	cWhere    += "   AND DEF_CLITXT = '" + mv_par01 + "'"
	cWhere    += "   AND DEF_LOJTXT = '" + mv_par02 + "'"
	cWhere    += "   AND DEF_FILDOC = '" + mv_par12 + "'"
	If Empty(mv_par06) //-- Se o arquivo estiver em branco pesquisa a data
		cWhere += "   AND DEF_DATPRO BETWEEN '" + Dtos(mv_par04) + "' AND '" + Dtos(mv_par05) + "'"
	Else //-- Senao vale o arquivo
		cWhere += "   AND DEF_ARQPRO = '" + mv_par06 + "'"
	EndIf
	cWhere += "   AND DEF_TIPTRA ='" + mv_par09 + "'"
	If mv_par10 <> 3 //-- Se Documento de transporte for diferente de 'Ambos' (CTRC/Nota Fiscal)
		cDocTMS := Iif(mv_par10 == 1,'2','5')
		cWhere += "   AND DEF_DOCTMS ='" + cDocTMS + "'"
	EndIf
	cWhere   += " AND D_E_L_E_T_  = ' '"
	cQuery   += cWhere
	cQueryCnt+= cQuery

	If lForm
		cQuery += " AND NOT EXISTS( SELECT '1' FROM " + cAliasTRB
		cQuery += " TEMP WHERE DEF.R_E_C_N_O_ = TEMP.R_E_C_N_O_ ) "
	EndIf
	cQuery += " ORDER BY CLIREM,LOJREM"

	cQueryCnt := ChangeQuery(cQueryCnt)
	cQuery    := ChangeQuery(cQuery)
	dbUseArea(.T.,'TOPCONN',TCGENQRY(,,"SELECT COUNT(*) NUMREG FROM ( " + cQueryCnt + " ) QRY " ),cAliasQry,.T.,.T.)

	nQtdTot := (cAliasQry)->NUMREG

	If lForm
	//Este comando vai verificar se as informacoes que estao na temporaria continua validas
	//caso nao estejam, vai apagar da temporaria
		cQueryCnt := " SELECT COUNT(*) RegCount FROM " + cAliasTRB
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQueryCnt),cAliasTmp,.T.,.T.)
		If (cAliasTmp)->(!Eof())
			nRecno := (cAliasTmp)->RegCount
		EndIf
		(cAliasTmp)->(dbCloseArea())
	EndIf

	(cAliasQry)->( dbCloseArea() )
	If nQtdTot < 10
		lJob := .F.
	ElseIf nQtdTot >= 10 .And. nQtdTot <= 20000
		nNumJobs := 2
	ElseIf nQtdTot > 20000 .And. nQtdTot <= 40000
		nNumJobs := 3
	ElseIf nQtdTot > 40000 .And. nQtdTot <= 60000
		nNumJobs := 4
	ElseIf nQtdTot > 60000 .And. nQtdTot <= 80000
		nNumJobs := 5
	ElseIf nQtdTot > 80000
		nNumJobs := 6
	EndIf

	If lJob
		nDivJob := Round( nQtdTot / nNumJobs,0 )
		nJob    := nDivJob
		For nX := 1 To nNumJobs
			nJob := ( nDivJob * (nX - 1) )
			Aadd(aJobs,{ nX ,nJob ,.F.  } )
		Next nX
	Else
		nDivJob := nQtdTot
	EndIf

	If nQtdTot == 0
		Help(' ',1,'TMSA96205' )  // "Nao foi encontrado nenhum registro para processamento ..."
	Else
		If lTMSItCt
			TMSA960Trb(cAliasQry, mv_par04, mv_par05, 1, mv_par11, mv_par07, mv_par08,4, mv_par13, mv_par14, mv_par15, ;
			mv_par16, mv_par17, mv_par19, mv_par20, mv_par21, mv_par22, mv_par24, mv_par25, mv_par01, mv_par02, ;
			mv_par03,nRecno,cAliasTRB,lForm,cArquivo,nHandle,cQuery,nQtdTot)
		Else
			TMSA960Trb(cAliasQry, mv_par04, mv_par05, 1, mv_par11, mv_par07, mv_par08,4, mv_par13, mv_par14, mv_par15, ;
			mv_par16, mv_par17, mv_par18, mv_par19, mv_par20, mv_par21, mv_par22, mv_par23, mv_par01, mv_par02, ;
			mv_par03,nRecno,cAliasTRB,lForm,cArquivo,nHandle,cQuery,nQtdTot)
		EndIf
			
	EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA962Vld³ Autor ³Valdemar Roberto Mognon³ Data ³23.09.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Validacao do SX1                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSA962Vld()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA962                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSA962Vld(nAcao)
	Local lRet     := .T.
	Local aContrat := {}
	Local cCliGen  := SuperGetMV("MV_CLIGEN",NIL,"")

	Default nAcao := 1

//-- Verifica se o servico informado, existe no Contrato do Cliente informado no campo 'Base Cliente'
	If nAcao == 1
		aContrat := TMSContrat(mv_par07,mv_par08,,mv_par17,.F.,AllTrim(Str(mv_par11)),,,,,,,,,,,,,,,,Iif(lTMSItCt,mv_par23,''))
	Else
		aContrat := TMSContrat(Left(Alltrim(cCliGen),Len(DTC->DTC_CLIREM)),;
			Right(Alltrim(cCliGen),Len(DTC->DTC_LOJREM)),,;
			Iif(lTMSItCt,mv_par22,mv_par21),.F.,AllTrim(Str(mv_par11)),,,,,,,,,,,,,,,,Iif(lTMSItCt,mv_par23,''))
	EndIf

	If Len(aContrat) == 0
		Help(' ',1,'TMSA96206' )  // "Servico nao encontrado no Contrato do Cliente Base ..."
		lRet := .F.
	EndIf

Return lRet
