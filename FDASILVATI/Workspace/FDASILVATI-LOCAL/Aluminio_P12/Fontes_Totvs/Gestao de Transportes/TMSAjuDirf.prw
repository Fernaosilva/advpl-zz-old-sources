#Include "PROTHEUS.CH"
#Include "TMSAJUDIRF.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TMSAJUDIRF ºAutor  ³V.Raspa             º Data ³  27.Jan.10 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Programa para realizacao de acerto na base de dados histo_ º±±
±±º          ³rica do cliente. Ira ajustar os campos "E2_DIRF" e          º±±
±±º          ³"E2_CODRET" dos titulos provenientes do moduto SIGATMS      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function TMSAjuDIRF()
Local cTitulo  := STR0001	//--Ajuste - TMS x DIRF
Local aSays    := {}
Local aButtons := {}
Local nOpcA    := 0
Local cLockBy  := ""

If IntTMS() .And. nModulo == 43
	cLockBy := "TMSAJUDIRF"
	If LockByName(cLockBy)
		//--Ajusta Dicionario de Dados
		AjustaSX1()

		//--Atualiza perguntas da Rotina:
		Pergunte("TMSAJUDIRF",.F.)
	
		AADD(aSays, STR0002) //"Este programa tem como objetivo ajustar os dados necessários"
		AADD(aSays, STR0003) //"para geração da DIRF. Apenas serão considerados para ajuste"
		AADD(aSays, STR0004) //"os títulos que tiveram origem no módulo de Gestão de Transportes (TMS)"

		AADD(aButtons, { 5,.T.,{|| Pergunte("TMSAJUDIRF",.T. ) } } )
		AADD(aButtons, { 1,.T.,{|o| nOpcA:= 1,o:oWnd:End()}} )
		AADD(aButtons, { 2,.T.,{|o| o:oWnd:End() }} )

		FormBatch( cTitulo, aSays, aButtons ,,,450)
	
		If nOpcA == 1
			Processa( {|lEnd| TMSAjuSE2()} )
		
			//--Exibe log de processamento:
			ShowLog()
		EndIf
		UnLockByName(cLockBy)
	Else
		Aviso(STR0005, "O processamento do ajuste já foi iniciado por outra estação!", {"OK"})		
	EndIf
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³TMSAjuSE2 ³Autor  ³V.Raspa                ³ Data ³ 27.Jan.10³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Processa o ajuste dos titulos (SE2)                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TMSAjuSE2()
Local cQuery    := ''
Local cAliasQry := ''
Local nOpc      := 0
Local lProcessa := .T.
Local cCodRet   := Alltrim(&(GetMv("MV_TMSCRET",,''))) //-- Codigo de Retencao da DIRF - TMS
Local cUniao    := PadR( GetMV("MV_UNIAO",,""), Len(SA2->A2_COD) )		//-- Codigo do fornecedor para pagamento do Imposto de Renda
Local cPref     := ""
Local cNum      := ""
Local cParcela  := ""
Local cTipo     := ""
Local nHdlArqIR := 0

//-- Trata LOG de execucao do Ajuste:
If !File("TMSRegIR.TXT")
	nHdlArqIR := MSFCREATE( "TMSRegIR.TXT" )
Else
	nOpc := Aviso(STR0005, STR0006, {STR0007, STR0008}) //--"Atenção"###"O ajuste já foi processado anteriormente. Processar novamente?"###"SIM"###"NÃO"
	If nOpc == 1
		FErase("TMSRegIR.TXT")
		nHdlArqIR := MSFCREATE( "TMSRegIR.TXT" )
	Else
		lProcessa := .F.
	EndIf
EndIf

If lProcessa

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³LOG DE PROCESSAMENTO³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	fWrite(nHdlArqIR, "TMS - Ajuste de titulos para processamento da DIRF" + Chr(13) + Chr(10))
	fWrite(nHdlArqIR, "Processamento iniciado em: " + DtoC(Date()) + " - " + Time() + Chr(13) + Chr(10))
	fWrite(nHdlArqIR, Chr(13) + Chr(10))
	fWrite(nHdlArqIR, Chr(13) + Chr(10))

	//--Monta Query para selecao dos titulos:
	cQuery := "SELECT SE2.R_E_C_N_O_ SE2Recno"
	cQuery += "FROM " + RetSQLTab('SE2')
	cQuery += "WHERE SE2.E2_FILIAL = '" + xFilial('SE2') + "' AND "
	If MV_PAR01 == 1 //--Data de emissao
		cQuery += "SE2.E2_EMISSAO BETWEEN '" + DtoS(MV_PAR02) + "' AND '" + DtoS(MV_PAR03) + "' AND "
	ElseIf MV_PAR01 == 2 //--Vencimento
		cQuery += " AND SE2.E2_VENCTO BETWEEN '" + DtoS(MV_PAR02) + "' AND '" + DtoS(MV_PAR03) + "' AND "
	ElseIf MV_PAR01 == 3 //--Vencimento real
		cQuery += " AND SE2.E2_VENCREA BETWEEN '" + DtoS(MV_PAR02) + "' AND '" + DtoS(MV_PAR03) + "' AND "
	ElseIf MV_PAR01 == 4 //--Data de Baixa
		cQuery += " AND SE2.E2_BAIXA BETWEEN '" + DtoS(MV_PAR02) + "' AND '" + DtoS(MV_PAR03) + "' AND "
	EndIf
	cQuery += "SE2.E2_ORIGEM = 'SIGATMS' AND "
	cQuery += "SE2.D_E_L_E_T_ = ''"

	//--Processa a Query
	cQuery    := ChangeQuery(cQuery)
	cAliasQry := GetNextAlias()
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)

	ProcRegua( (cAliasQry)->(RecCount()) )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³LOG DE PROCESSAMENTO³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	fWrite(nHdlArqIR, "Titulos Ajustados:" + Chr(13) + Chr(10)) 
	fWrite(nHdlArqIR, "==============================================" + Chr(13) + Chr(10)) 
	fWrite(nHdlArqIR, "PREFIXO NUMERO    PARCELA TIPO FORNECEDOR LOJA" + Chr(13) + Chr(10)) 
	fWrite(nHdlArqIR, "==============================================" + Chr(13) + Chr(10)) 

	While !(cAliasQry)->(Eof())

		SE2->(MsGoTo((cAliasQry)->SE2Recno))
		If !(SE2->E2_TIPO $ MVISS+"/"+MVTAXA+"/"+MVTXA+"/"+MVINSS+"/"+"SES"+"/"+"AB-")

			SED->(DbSetOrder(1)) //--ED_FILIAL+ED_CODIGO
			If SED->(DbSeek(xFilial('SED')+SE2->E2_NATUREZ))
				If (SED->(FieldPos("ED_IRRFCAR")) > 0 .And. SED->ED_IRRFCAR == "S") .Or. SED->ED_CALCIRF == "S"

					If SE2->E2_IRRF > 0 
						//--Se houve retencao de IRRF, indica que o
						//--titulo de IR deve ser considerado na DIRF e 
						//--atualiza o titulo "pai" para que o mesmo nao
						//--seja considerado na DIRF:
						cPref    := SE2->E2_PREFIXO
						cNum     := SE2->E2_NUM
						cParcela := SE2->E2_PARCIR
						cTipo    := MVTAXA						

						//--Atualiza o titulo "pai"
						RecLock("SE2", .F.)
						SE2->E2_DIRF   := "2" //--NAO
						SE2->E2_CODRET := cCodRet
						SE2->(MsUnLock())
										 
						//--Atualiza os dados do titulo de imposto (Tx)
						SE2->( DbSetOrder(6) ) //--E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO
						If SE2->( DbSeek( xFilial("SE2") + cUniao + Padr('00',Len(SE2->E2_LOJA)) + cPref + cNum + cParcela + cTipo ) )
							RecLock("SE2", .F.)
							SE2->E2_DIRF   := "1" //--SIM
							SE2->E2_CODRET := cCodRet
							SE2->(MsUnLock())
                        Else
							//--Se nao encontrou o titulo de retencao
							//--de IRRF, posiciona novamente no titulo
							//--principal e ajusta os dados:
                        	SE2->(MsGoTo((cAliasQry)->SE2Recno))
							RecLock("SE2", .F.)
							SE2->E2_DIRF   := "1" //--SIM
							SE2->E2_CODRET := cCodRet
							SE2->(MsUnLock())
						EndIf					
					Else
						//--Se nao houve retencao de IRRF, mas a
						//--natureza indica que deve-se calcular o IRRF,
						//--atualiza o titulo para ser considerado na DIRF:
						RecLock("SE2", .F.)
						SE2->E2_DIRF   := "1" //--SIM
						SE2->E2_CODRET := cCodRet
						SE2->(MsUnLock())
					EndIf

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³LOG DE PROCESSAMENTO³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					fWrite(nHdlArqIR, SE2->(E2_PREFIXO + Space(5) + E2_NUM + Space(1) + E2_PARCELA + Space(5) + E2_TIPO + Space(2) + E2_FORNECE + Space(3) + E2_LOJA) + Chr(13) + Chr(10))
				EndIf
			EndIf
		EndIf
		(cAliasQry)->(DbSkip())
		IncProc()
	End

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³LOG DE PROCESSAMENTO³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	fWrite(nHdlArqIR, "==============================================" + Chr(13) + Chr(10)) 
	fWrite(nHdlArqIR, Chr(13) + Chr(10))
	fWrite(nHdlArqIR, Chr(13) + Chr(10))
	fWrite(nHdlArqIR, "Término do processamento" + Chr(13) + Chr(10))
	fWrite(nHdlArqIR, "Processamento finalizado em: " + DtoC(Date()) + " - " + Time())
	fClose(nHdlArqIR)
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ShowLog   ³Autor  ³V.Raspa                ³ Data ³ 27.Jan.10³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Exibe o Log de Processamento                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ShowLog()
Local oDlg
Local oFont
Local oMemo
Local cMemo

cMemo := MemoRead("TMSRegIR.TXT")

DEFINE FONT oFont NAME "Courier New" SIZE 5,0
DEFINE MSDIALOG oDlg TITLE "TMSRegIR.TXT" From 3,0 to 340,417 PIXEL
	@ 5,5 GET oMemo VAR cMemo MEMO SIZE 200,145 OF oDlg PIXEL 
	oMemo:bRClicked := {|| AllwaysTrue()}
	oMemo:oFont     := oFont

	DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL
	DEFINE SBUTTON  FROM 153,145 TYPE 6 ACTION (Processa( {|| PrintLog("TMSRegIR.TXT",cMemo)})		,oDlg:End()) ENABLE OF oDlg PIXEL //Imprime e Apaga

ACTIVATE MSDIALOG oDlg CENTER

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³PrintLog  ³Autor  ³V.Raspa                ³ Data ³ 27.Jan.10³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime Log de Processamento                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PrintLog(cArq, cMemo)
Local nLin      := 100
Local cLinha    := ''
Local nX        := 0
Local wnrel     := ''

Private aReturn := {"", 1, "", 1, 2, 1, "",1 }

ProcRegua( Len(cMemo) )

wnrel := SetPrint(,cArq,,"Ajuste - TMS x DIRF", cArq,'','',.F.,"",.F.,"M")
If nLastKey <> 27		
	SetDefault(aReturn,"")
	cLinha := MLCount(cMemo,132)
	For nX:= 1 To cLinha
		nLin++
		If nLin > 65
			nLin := 1
			@ 00,00 PSAY AvalImp(132)
		Endif
		@ nLin,000 PSAY Memoline(cMemo,132,nX)        	
		IncProc()
	Next nX
	MS_FLUSH()   

	If ( aReturn[5] = 1 )
		OurSpool(wnrel)
	Endif

EndIf
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³AjustaSX1 ³Autor  ³V.Raspa                ³ Data ³ 27.Jan.10³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Ajusta Dicionario de dados - SX1: Perguntas do sistema     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX1()
Local aHlpPor := {}
Local aHlpEsp := {}
Local aHlpEng := {}

aHlpPor := {	"Informe qual data a ser considerada para",;
				" realização do filtro para seleção dos",;
				" títulos a serem ajustados para apuração",;
				" da DIRF" }

aHlpEsp := {	"Proporcionar a la fecha a considerar ",;
				"para la aplicación del filtro para la",;
				" selección de valores se ajustarán para",;
				" calcular la DIRF"}

aHlpEng := {	"Provide the date to be considered for ",;
				"implementation of the filter for ",;
				"selection of securities to be adjusted",;
				" to calculate the DIRF"}

PutSx1(	"TMSAJUDIRF",;			//--Grupo
		"01",;					//--Ordem
		"Considera Data?",;		//--Titulo da Pergunta
		"¿Tiene datos?",;		//--Titulo da Pergunta - Espanhol
		"Does Data?",;			//--Titulo da Pergunta - Ingles
		"MV_CH1",;				//--cVar
		"N",;					//--Tipo da pergunta ( "C"-Caracter | "N"-Numerico, etc)
		1,;						//--Tamanho
		0,;						//--Decimais
		1,;						//--Valor Presente
		"C",;					//--Get/Combo/Say
		"",;					//--Validacao
		"",;					//--Consulta Padrao
		"",;					//--Grupo - SXG
		"",;					//--Pyme
		"MV_PAR01",;			//--Variavel
		"Emissão",;				//--Combo: Opcao1 - Portugues
		"Emission",;			//--Combo: Opcao1 - Espanhol
		"Issue Date",;			//--Combo: Opcao1 - Ingles
		"",;					//--CNT01
		"Vencimento",;			//--Combo: Opcao2 - Portugues
		"Vencimiento",;			//--Combo: Opcao2 - Espanhol
		"Due Date",;			//--Combo: Opcao2 - Ingles
		"Vencimento Real",;		//--Combo: Opcao3 - Portugues
		"VencimientoReal",;		//--Combo: Opcao3 - Espanhol
		"Actual D.Date",;		//--Combo: Opcao3 - Ingles
		"Data Baixa",;			//--Combo: Opcao4 - Portugues
		"Fhc Baja",;			//--Combo: Opcao4 - Espanhol
		"Posting Date",;		//--Combo: Opcao4 - Ingles
		"",;					//--Combo: Opcao5 - Portugues
		"",;					//--Combo: Opcao5 - Espanhol
		"",;					//--Combo: Opcao5 - Ingles
		aHlpPor,;				//--Help: Portugues
		aHlpEsp,;				//--Help: Espanhol
		aHlpEng )				//--Help: Ingles


aHlpPor := {"Informe a data inicial para filtro"}
aHlpEsp := {"Introduzca la fecha de inicio para el"," filtro"}
aHlpEng := {"Enter the start date for filter"}

PutSx1(	"TMSAJUDIRF",;			//--Grupo
		"02",;					//--Ordem
		"Data Inicial?",;		//--Titulo da Pergunta
		"Fecha de inicio",;		//--Titulo da Pergunta - Espanhol
		"Start Date",;			//--Titulo da Pergunta - Ingles
		"MV_CH2",;				//--cVar
		"D",;					//--Tipo da pergunta ( "C"-Caracter | "N"-Numerico, etc)
		8,;						//--Tamanho
		0,;						//--Decimais
		1,;						//--Valor Presente
		"G",;					//--Get/Combo/Say
		"",;					//--Validacao
		"",;					//--Consulta Padrao
		"",;					//--Grupo - SXG
		"",;					//--Pyme
		"MV_PAR02",;			//--Variavel
		"",;					//--Combo: Opcao1 - Portugues
		"",;					//--Combo: Opcao1 - Espanhol
		"",;					//--Combo: Opcao1 - Ingles
		"",;					//--CNT01
		"",;					//--Combo: Opcao2 - Portugues
		"",;					//--Combo: Opcao2 - Espanhol
		"",;					//--Combo: Opcao2 - Ingles
		"",;					//--Combo: Opcao3 - Portugues
		"",;					//--Combo: Opcao3 - Espanhol
		"",;					//--Combo: Opcao3 - Ingles
		"",;					//--Combo: Opcao4 - Portugues
		"",;					//--Combo: Opcao4 - Espanhol
		"",;					//--Combo: Opcao4 - Ingles
		"",;					//--Combo: Opcao5 - Portugues
		"",;					//--Combo: Opcao5 - Espanhol
		"",;					//--Combo: Opcao5 - Ingles
		aHlpPor,;				//--Help: Portugues
		aHlpEsp,;				//--Help: Espanhol
		aHlpEng )				//--Help: Ingles

aHlpPor := {"Informe a data final para filtro"}
aHlpEsp := {"Introduzca la fecha para el filtro"}
aHlpEng := {"Enter the date for filter"}

PutSx1(	"TMSAJUDIRF",;			//--Grupo
		"03",;					//--Ordem
		"Data Final?",;		//--Titulo da Pergunta
		"Fecha de finalización",;		//--Titulo da Pergunta - Espanhol
		"End Date",;			//--Titulo da Pergunta - Ingles
		"MV_CH3",;				//--cVar
		"D",;					//--Tipo da pergunta ( "C"-Caracter | "N"-Numerico, etc)
		8,;						//--Tamanho
		0,;						//--Decimais
		1,;						//--Valor Presente
		"G",;					//--Get/Combo/Say
		"",;					//--Validacao
		"",;					//--Consulta Padrao
		"",;					//--Grupo - SXG
		"",;					//--Pyme
		"MV_PAR03",;			//--Variavel
		"",;					//--Combo: Opcao1 - Portugues
		"",;					//--Combo: Opcao1 - Espanhol
		"",;					//--Combo: Opcao1 - Ingles
		"",;					//--CNT01
		"",;					//--Combo: Opcao2 - Portugues
		"",;					//--Combo: Opcao2 - Espanhol
		"",;					//--Combo: Opcao2 - Ingles
		"",;					//--Combo: Opcao3 - Portugues
		"",;					//--Combo: Opcao3 - Espanhol
		"",;					//--Combo: Opcao3 - Ingles
		"",;					//--Combo: Opcao4 - Portugues
		"",;					//--Combo: Opcao4 - Espanhol
		"",;					//--Combo: Opcao4 - Ingles
		"",;					//--Combo: Opcao5 - Portugues
		"",;					//--Combo: Opcao5 - Espanhol
		"",;					//--Combo: Opcao5 - Ingles
		aHlpPor,;				//--Help: Portugues
		aHlpEsp,;				//--Help: Espanhol
		aHlpEng )				//--Help: Ingles

Return