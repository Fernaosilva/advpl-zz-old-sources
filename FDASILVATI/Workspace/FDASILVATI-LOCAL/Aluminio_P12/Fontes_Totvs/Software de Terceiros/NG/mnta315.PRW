#INCLUDE "mnta315.ch"
#Include "Protheus.ch"

#DEFINE _nVERSAO 7//Versao do fonte
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MNTA315  ³ Autor ³ Ricardo Dal Ponte     ³ Data ³09/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa para Distribuicao de Solicitacao de Servico       ³±±
±±³          ³ em lote                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Objetivo  ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTA315()

	Local aTMPFIELD ,bTMPFUNC, cTMPBRW

	Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)

	//Verifica se o update de facilities foi aplicado
	If FindFunction("MNTUPDFAC") .And. MNTUPDFAC(.F.)
		ShowHelpDlg(STR0046, {STR0047},1,{STR0048}) //"ATENÇÃO" ## "O sistema está utilizando o Módulo Facilities. Desta forma, a distribuição em lote deve ser realizada através da rotina de Distribuição." ## "Será redirecionado para a rotina de Distribuição."
		MNTA296()
		Return .F.
	EndIf

	Private asMenu

	asMenu := NGRIGHTCLICK("MNTA315")

	Private cTRB315
	Private aVETINR := {}, cARQTA315
	Private cPESQUI := ""
	Private aPESQUI := {STR0001,; //"Solicitação"
	                    STR0002,; //"Bem/Localização+Serviço"
	                    STR0003,; //"Bem/Localização+Centro Custo+Serviço"
	                    STR0004,; //"Bem/Localização+Data Abertura"
	                    STR0005,; //"Solicitante+Serviço"
	                    STR0006,; //"Solicitante+Centro Custo+Serviço"
	                    STR0007,; //"Solicitante+Serviço+Data Abertura"
	                    STR0005,; //"Solicitante+Serviço"
	                    STR0008,; //"Data Abertura+Solicitante"
	                    STR0009,; //"Data Abertura+Centro Custo"
	                    STR0010,; //"Serviço+Centro Custo"
	                    STR0011} //"Serviço+Data Abertura"

	Private aPESQUIF := {"TQB_SOLICI"                             ,;
	                     "TQB_CODBEM+TQB_NOMSER"                  ,;
	                     "TQB_CODBEM+TQB_NMCUST+TQB_NOMSER"       ,;
	                     "TQB_CODBEM+DTOS(TQB_DTABER)"            ,;
	                     "TQB_NMSOLI+TQB_NOMSER"                  ,;
	                     "TQB_NMSOLI+TQB_NMCUST+TQB_NOMSER"       ,;
	                     "TQB_NMSOLI+TQB_NOMSER+DTOS(TQB_DTABER)" ,;
	                     "TQB_NMSOLI+TQB_NOMSER"                  ,;
	                     "DTOS(TQB_DTABER)+TQB_NMSOLI"            ,;
	                     "DTOS(TQB_DTABER)+TQB_NMCUST"            ,;
	                     "TQB_NOMSER+TQB_NMCUST"                  ,;
	                     "TQB_NOMSER+DTOS(TQB_DTABER)"}

	Private lALLMARK   := .F.
	Private aCpos      := {}
	Private aCampos    := {}
	Private cInd1TRB
	Private cMarca
	Private cPAlta     := "1"
	Private cPMedia    := "2"
	Private cPBaixa    := "3"
	Private aRotina    := MenuDef()
	Private aIndTQB    := {},lSH1 := .F.
	Private bFiltraBrw := {|| Nil}

	Private cCadastro := Oemtoansi(STR0012) //"Distribuição de Solicitação de Servico em Lote"
	Private lDigServ  := .T.
	Private lLEABRE   := .F.
	Private lLEFECHA  := .T.
	Private lTEMFACI  := .F.
	Private lSSClassi := .T.
	Private lSSPriori := .T.

	Private aHeader   := {}
	Private cARQUISAI := "XXX"
	Private cPROGRAMA := "MNTA315"
	Private cMarcaEK
	Private cMEMOCHF,cMEMOTEF,cMEMOTES

	//CRIA ARQUIVO TEMPORARIO
	A315WDET()
	//POPULA TEMPORARIO
	A315ADET()

	dbSelectArea(cTRB315)
	dbSetOrder(13)
	dbGoTop()

	//cMarca   := GetMark()
	cMarcaEK := GetMark()

	MarkBrow(cTRB315,"TQB_MKBROW",,aCpos,,cMarcaEK,'A315ALLMAR(cTRB315)',,,,'A315UNIMAR(cTRB315)')

	//Deleta o arquivo temporario fisicamente
	NGDELETRB(cTRB315,cARQTA315)

	Set Filter To

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Devolve variaveis armazenadas (NGRIGHTCLICK)                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	NGRETURNPRM(aNGBEGINPRM)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA315DIS³ Autor ³ Ricardo Dal Ponte     ³ Data ³06/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Distribuicao da solicitacao de servico                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA315                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
 Function MNTA315DIS(cCADNOV)

	Local nContX, nContY, cMsgSS := ""
	Local aSolici   := {}
	Local lEnvWorkf := .F.
	Local cDesc     := ""

	Private cNMRESP  := Space(40)
	Private cCDSERV  := Space(Len(TQ3->TQ3_CDSERV))
	Private cNMSERV  := Space(Len(TQ3->TQ3_NMSERV))
	Private cCDEXEC  := Space(Len(TQ4->TQ4_CDEXEC))
	Private cNMEXEC  := Space(Len(TQ4->TQ4_NMEXEC))
	Private cDESCSS  := Space(80)
	Private aPRIORI  := {}
	Private oMenu

	aPRIORI := {STR0013, STR0014, STR0015} //"Alta"###"Media"###"Baixa"
	cPRIORI := aPRIORI[1]

    //--inicio--SS 027048 //
    //Na SS 027048 foi solicitado um ponto de entrada para mostrar registros de todas as filiais na distribuição de SS.
    //Porém para distribuir em lote é necessário fazer diversas validações, visto que pode distruibir de filiais diferente.
    //Nesse caso, o a filial logada é jogada para uma filial de bkp.
	cFilAntBkp := cFilAnt
    //---fim----SS 027048 //

	Private cServ     := ""
	Private lPreenche := .T.

	dbSelectArea(cTRB315)
	dbGoTop()
	While !Eof()
		If (cTRB315)->TQB_MKBROW = cMarcaEK

            //--inicio--SS 027048 //
            //Considera para como filial logada a filial do registro da linha da get dados. A variavel cFilAnt influencia no retorno da dos xFilial,
            //por isso é feita essa validação, para sempre validar conforme a filial do registro.
			cFilAnt    := (cTRB315)->TQB_FILIAL
            //---fim----SS 027048 //

			dbSelectArea("TQB")
			dbSetOrder(1)
			If dbSeek(xFilial("TQB")+(cTRB315)->TQB_SOLICI)

				If Empty(cServ)
					cServ := TQB->TQB_CDSERV
				EndIf

				If cServ != TQB->TQB_CDSERV
					lPreenche := .F.
				EndIf

				nPos := aSCAN(aSolici,{|x| x[1] == TQB->TQB_CODBEM})
				If nPos > 0
					aAdd(aSolici[nPos],TQB->TQB_SOLICI)
				Else
					aAdd(aSolici,{TQB->TQB_CODBEM,TQB->TQB_SOLICI})
				EndIf

			EndIf
		EndIf
		dbSelectArea(cTRB315)
		dbSkip()
	EndDo

	cFilAnt := cFilAntBkp

	For nContX := 1 To Len(aSolici)
		If Len(aSolici[nContX]) > 2
			For nContY := 2 To Len(aSolici[nContX])
				cMsgSS += "- SS "+aSolici[nContX,nContY]+CHR(13)
			Next nConY
		EndIf
		If !Empty(cMsgSS)
			If !APMSGNOYES(STR0037+CHR(13)+;  //"Foram selecionadas Solicitações de Serviço com duplicidade no Bem/Localização"
				STR0038+"'"+AllTrim(aSolici[nContX,1])+"' "+STR0039+AllTrim(NGRETTITULO('TQB_CDSERV'))+":"+; //"para "##"que serão distribuídas com o mesmo "
				CHR(13)+cMsgSS+CHR(13)+STR0040,STR0041) //"Deseja prosseguir com a distribuição?"##"Duplicidade de S.S."
				Return .F.
			Else
				cMsgSS := ""
			EndIf
		EndIf
	Next nContX

	If lPreenche .And. !Empty(cServ)
		cCDSERV := cServ
		A315EXV(cCDSERV)
	EndIf

	nOPCA := 0
	If Len(cCDEXEC) > 15

		DEFINE MSDIALOG oDLGB TITLE OemToAnsi(STR0012) From 15,20 To 34,109 OF oMainWnd //"Distribuição de Solicitação de Servico em Lote"

		oDLGB:lMaximized := .T.
		oPanel           := TPanel():New(0, 0, Nil, oDLGB, Nil, .T., .F., Nil, Nil, 0, 0, .T., .F. )
		oPanel:Align     := CONTROL_ALIGN_ALLCLIENT

		@ 0.5,01  SAY OemToAnsi(STR0016) SIZE 6,7 OF oPanel //"Supervisor"
		@ 0.4,06  MSGET cNMRESP Picture '@!' SIZE 150,7 When .F. OF oPanel

		@ 1.5,01  SAY OemToAnsi(STR0017) SIZE 6,7 COLOR CLR_HBLUE OF oPanel //"Tipo Servico"
		@ 1.4,06  MSGET cCDSERV Picture '@!' SIZE 30,7 F3 "TQ3" OF oPanel Valid If(Empty(cCDSERV),.T.,ExistCpo('TQ3',cCDSERV)) .And. A315EXV(cCDSERV) HASBUTTON
		@ 1.5,19  SAY OemToAnsi(STR0018)SIZE 6,7 OF oPanel  //"Nome Servico"
		@ 1.4,26  MSGET cNMSERV Picture '@!' SIZE 138,7 When .F. OF oPanel

		@ 2.5,01  SAY OemToAnsi(STR0019) SIZE 6,7 COLOR CLR_HBLUE OF oPanel //"Executante"
		@ 2.4,06  MSGET cCDEXEC Picture '@!' SIZE 96,7 F3 "TQ4" OF oPanel Valid If(Empty(cCDEXEC),.T.,ExistCpo('TQ4',cCDEXEC)) .And. A315EXEC(cCDEXEC) HASBUTTON
		@ 2.5,19  SAY OemToAnsi(STR0020) SIZE 6,7 OF oPanel //"Nome Executante"
		@ 2.4,26  MSGET cNMEXEC Picture '@!' SIZE 138,7 When .F. OF oPanel

		@ 3.5,01  SAY OemToAnsi(STR0021) SIZE 6,7 COLOR CLR_HBLUE OF oPanel //"Prioridade"
		@ 3.4,06  MSCOMBOBOX cPRIORI ITEMS aPRIORI SIZE 70,12 OF oPanel

		@ 4.5,01  SAY OemToAnsi(STR0022) SIZE 6,7 OF oPanel //"Servico"
		@ 4.4,06  GET cDESCSS MULTILINE SIZE 297,55 OF oPanel

	Else

		DEFINE MSDIALOG oDLGB TITLE OemToAnsi(STR0012) From 15,20 To 34,103 OF oMainWnd //"Distribuição de Solicitação de Servico em Lote"
		oDLGB:lMaximized := .T.
		oPanel           := TPanel():New(0, 0, Nil, oDLGB, Nil, .T., .F., Nil, Nil, 0, 0, .T., .F. )
		oPanel:Align     := CONTROL_ALIGN_ALLCLIENT

		@ 0.5,01  SAY OemToAnsi(STR0016) SIZE 6,7 OF oPanel  //"Supervisor"
		@ 0.4,06  MSGET cNMRESP Picture '@!' SIZE 150,7 When .F. OF oPanel

		@ 1.5,01  SAY OemToAnsi(STR0017) SIZE 6,7 COLOR CLR_HBLUE OF oPanel  //"Tipo Servico"
		@ 1.4,06  MSGET cCDSERV Picture '@!' SIZE 30,7 F3 "TQ3" OF oPanel Valid If(Empty(cCDSERV),.T.,ExistCpo('TQ3',cCDSERV)) .And. A315EXV(cCDSERV) HASBUTTON
		@ 1.5,15  SAY OemToAnsi(STR0018)SIZE 6,7 OF oPanel   //"Nome Servico"
		@ 1.4,22  MSGET cNMSERV Picture '@!' SIZE 145,7 When .F. OF oPanel

		@ 2.5,01  SAY OemToAnsi(STR0019) SIZE 6,7 COLOR CLR_HBLUE OF oPanel  //"Executante"
		@ 2.4,06  MSGET cCDEXEC Picture '@!' SIZE 64,7 F3 "TQ4" OF oPanel Valid If(Empty(cCDEXEC),.T.,ExistCpo('TQ4',cCDEXEC)) .And. A315EXEC(cCDEXEC) HASBUTTON
		@ 2.5,15  SAY OemToAnsi(STR0020) SIZE 6,7 OF oPanel  //"Nome Executante"
		@ 2.4,22  MSGET cNMEXEC Picture '@!' SIZE 145,7 When .F. OF oPanel

		@ 3.5,01  SAY OemToAnsi(STR0021) SIZE 6,7 COLOR CLR_HBLUE OF oPanel  //"Prioridade"
		@ 3.4,06  MSCOMBOBOX cPRIORI ITEMS aPRIORI SIZE 70,12 OF oPanel

		@ 4.5,01  SAY OemToAnsi(STR0022) SIZE 6,7 OF oPanel  //"Servico"
		@ 4.4,06  GET cDESCSS MULTILINE SIZE 272,55 OF oPanel

	EndIf

	NGPOPUP(aSMenu,@oMenu,oPanel)
	oPanel:bRClicked := { |o,x,y| oMenu:Activate(x,y,oPanel)}
	ACTIVATE MSDIALOG oDLGB ON INIT EnchoiceBar(oDLGB,{||nOPCA:=1,If(!A315OKD(),nOPCA:= 0,oDLGB:End())},{||oDLGB:End()})

	INCLUI   := .F.
	lDigServ := .T.

	If nOPCA = 1
		dbSelectArea(cTRB315)
		dbGoTop()

		While !Eof()
			If (cTRB315)->TQB_MKBROW = cMarcaEK

				dbSelectArea("TQB")
				dbSetOrder(1)

                //--inicio--SS 027048 //
                //Considera para como filial logada a filial do registro da linha da get dados. A variavel cFilAnt influencia no retorno da dos xFilial,
                //por isso é feita essa validação, para sempre validar conforme a filial do registro.
				cFilAnt    := (cTRB315)->TQB_FILIAL
                //---fim----SS 027048 //

				If dbSeek(xFilial("TQB")+(cTRB315)->TQB_SOLICI)

                    //--inicio--SS 027048 //
                    //Caso o cliente esteja utilizando o ponto de entrada, será obrigátorio ter o Executante e o Código de Serviço tanto na filial logada,
                    //quanto na filial do registro que ta sendo distribuido.
					If ExistBlock("MNTA3153")
						DbSelectArea("TQ3")
						DbSetOrder(1)
						If !dbSeek(xFilial("TQ3") + cCDSERV)
							MsgStop(STR0049 + (cTRB315)->TQB_SOLICI + Chr(13) + Chr(10) + ; // "Não foi possivel fazer a distribuição da seguinte SS: "
							Chr(13) + Chr(13) + STR0050     + Chr(13) + Chr(10) +         ; // "Motivo: O código de serviço, não existe na filial. "
							STR0051 + cCDSERV + STR0052 + xFilial("TQ3"))                   // "Solução: Incluir o código de serviço " + " na filial "
							dbSelectArea(cTRB315)
							dbSkip()
							Loop
						Else
							If !NGSEEKCPO("TQ4",cCDEXEC,1,(cTRB315)->TQB_FILIAL,.F.)
								MsgStop(STR0049   + (cTRB315)->TQB_SOLICI + Chr(13) + Chr(10) + ; // "Não foi possivel fazer a distribuição da seguinte SS: "
								Chr(13) + Chr(13) + STR0053  + Chr(13)    + Chr(10) +           ; // "Motivo: O código de serviço, não existe na filial. "
								STR0054 + Alltrim(cCDEXEC)   + STR0052    + xFilial("TQ3"))       // "Solução: Incluir o código de serviço " + " na filial "
								dbSelectArea(cTRB315)
								dbSkip()
								Loop
							EndIf
						EndIf
					EndIf
                    //---fim----SS 027048 //

					cDesc := AllTrim(Msmm(TQB->TQB_CODMSS,,,,3))
					cDesc += CRLF+cDESCSS

					RecLock("TQB",.F.)

					TQB->TQB_CDSERV := cCDSERV
					TQB->TQB_CDEXEC := cCDEXEC
					TQB->TQB_PRIORI := Alltrim(Str(aSCAN(aPRIORI, {|x| x == cPRIORI})))
					TQB->TQB_SOLUCA := "D"

					MSMM(TQB->TQB_CODMSS,,,cDesc,1,,,"TQB","TQB_CODMSS")

					TQB->(MsUnLock())

					RecLock(cTRB315,.F.)
					(cTRB315)->( dbDelete() )
					(cTRB315)->(MsUnLock())

					lEnvWorkf := MNTW040((cTRB315)->TQB_SOLICI,cCDEXEC,cCDSERV)//Workflow disparado para o Executante da S.S.

				EndIf
			EndIf

			dbSelectArea(cTRB315)
			dbSkip()
		End
	EndIf

	cFilAnt := cFilAntBkp

	If lEnvWorkf
		MsgInfo(STR0036+": "+AllTrim(NGSEEK("TQ4",cCDEXEC,1,"TQ4_EMAIL1"))+"!") //"Aviso da Distribuição de S.S. enviado para o executante"
	EndIf

	dbSelectArea(cTRB315)
	dbGoTop()

 Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A315EXV   ³ Autor ³ Ricardo Dal Ponte     ³ Data ³ 29/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega Responsavel da Solicitacao de Servico              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A315EXV(cCdServ)
Local cRetCdResp := ""
Local cAlias := Alias()
Local cSavOrd := IndexOrd()
Local cCodUser := CriaVar("AN_USER")

dbSelectArea("TQ3")
dbSetOrder(1)

cNMSERV    := ""

If dbSeek(xFilial("TQ3")+cCdServ)
	cRetCdResp := TQ3->TQ3_CDRESP
   cNMSERV    := TQ3->TQ3_NMSERV
EndIf

PswOrder(2)

If PswSeek(cRetCdResp)
   cCodUser := PswRet(1)[1][1]
EndIf

dbSelectArea(cAlias)
dbSetOrder(cSavOrd)

cNMRESP := Alltrim(SubStr(UsrFullName(cCodUser), 1, 40))

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A315EXEC ³ Autor ³ Ricardo Dal Ponte     ³ Data ³ 29/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Executante  da Solicitacao de Servico                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A315EXEC(cCDEXEC)
dbSelectArea("TQ4")
dbSetOrder(1)

cNMEXEC    := ""

If dbSeek(xFilial("TQ4")+cCDEXEC)
   cNMEXEC    := TQ4->TQ4_NMEXEC
EndIf
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A315OKD   ³ Autor ³ Ricardo Dal Ponte     ³ Data ³29/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consistencia final antes da distribuicao                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA315                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A315OKD()

Local aArea := GetArea()
Local nRegTQB := TQB->(RecNo())
Local lRet := .T.
Local aBENS := {}, nCont, nQtdD := 0

If Empty(cCDSERV) .Or. Empty(cCDEXEC) .Or. Empty(cPRIORI)
   MsgInfo(STR0023,STR0024) //"Campos obrigatorios nao informados"###"NAO CONFORMIDADE"
   Return .F.
EndIf

dbSelectArea(cTRB315)
dbGoTop()
While !Eof()
	If (cTRB315)->TQB_MKBROW = cMarcaEK
		dbSelectArea("TQB")
		dbSetOrder(1)
		If dbSeek(xFilial("TQB")+(cTRB315)->TQB_SOLICI)
			nPos := aSCAN(aBENS,{|x| x == TQB->TQB_CODBEM})
			If nPos == 0
				aAdd(aBENS,(cTRB315)->TQB_CODBEM)
			EndIf
		EndIf
	EndIf
	dbSelectArea(cTRB315)
	dbSkip()
EndDo

For nCont := 1 To Len(aBENS)
	nQtdD := 0
	If lRet
		//ALERTA DUPLICIDADE DE SS (CODBEM+CDSERV)
		dbSelectArea("TQB")
		dbSetOrder(05)
		dbSeek(xFilial("TQB")+aBENS[nCont],.T.)
		While lRet .And. !Eof() .And. TQB->TQB_FILIAL == xFilial("TQB") .And. TQB->TQB_CODBEM == aBENS[nCont]
			If TQB->TQB_CDSERV == cCDSERV .And. TQB->TQB_SOLUCA == "D" //somente distribuidas
				nQtdD++
			EndIf
			dbSkip()
		EndDo
		If nQtdD > 0
			If !APMSGYESNO(STR0042+CHR(13)+;  //"Existe pelo menos uma Solicitação de Serviço distribuída"
								STR0043+" '"+AllTrim(aBENS[nCont])+"' "+STR0044+CHR(13)+;  //"para o mesmo bem/localização"##"e serviço desta S.S."
								STR0045,STR0041) //"Deseja confirmar a distribuição?"##"Duplicidade de S.S."
				lRet := .F.
			EndIf
		EndIf
	Else
		Exit
	EndIf
Next nCont

TQB->(dbGoTo(nRegTQB))
RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Ricardo Dal Ponte     ³ Data ³29/11/2006³±±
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
±±³          ³	  1 - Pesquisa e Posiciona em um Banco de Dados            ³±±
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
*/

Static Function MenuDef()

Local aROTINA := {{STR0025,"A315Pq()"   , 0, 1},; //"Pesquisar"
                   {STR0026,"A315CHASS()"  , 0, 2},;  //"Visualizar"
                   {STR0027,"MNTA315DIS()" , 0, 4}} //"Distribuir"

If ExistBlock("MNTA3151")
	_aRotina := ExecBlock("MNTA3151",.F.,.F.,{aRotina})
	If (ValType(_aRotina) == "A")
		aRotina := ACLONE(_aRotina)
	EndIf
EndIf

Return(aRotina)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A315WDET  ³ Autor ³ Ricardo Dal Ponte     ³ Data ³25/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria Arquivos Temporarios para o detalhamento das SS        ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMNT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A315WDET()
//Local nx
aCampos := ()

dbSelectArea("TQB")
dbGoTop()
aCampos := DbStruct()
Aadd(aCampos,{"TQB_MKBROW", "C", 2})
Aadd(aCampos,{"TRB_FILIAL", "C", 2})
Aadd(aCampos,{"TQB_NMTIPO", "C", 11})
Aadd(aCampos,{"TQB_NOMEBM", "C", 23})
Aadd(aCampos,{"TQB_NMCUST", "C", 23})
Aadd(aCampos,{"TQB_NOMCTR", "C", 20})
Aadd(aCampos,{"TQB_NOMLOC", "C", 20})
Aadd(aCampos,{"TQB_NOMSER", "C", 20})
Aadd(aCampos,{"TQB_NMSOLI", "C", 20})

vINDA315  := {"TQB_SOLICI","TQB_CODBEM+TQB_NOMSER","TQB_CODBEM+TQB_NMCUST+TQB_NOMSER","TQB_CODBEM+DTOS(TQB_DTABER)",;
              "TQB_NMSOLI+TQB_NOMSER","TQB_NMSOLI+TQB_NMCUST+TQB_NOMSER","TQB_NMSOLI+TQB_NOMSER+DTOS(TQB_DTABER)",;
              "TQB_NMSOLI+TQB_NOMSER","DTOS(TQB_DTABER)+TQB_NMSOLI","DTOS(TQB_DTABER)+TQB_NMCUST",;
              "TQB_NOMSER+TQB_NMCUST","TQB_NOMSER+DTOS(TQB_DTABER)","TQB_CDSERV+TQB_SOLICI"}
cTRB315   := GetNextAlias()
cARQTA315 := NGCRIATRB(aCampos,vINDA315,cTRB315)

aCpos := {}
aaDD(aCpos,{"TQB_MKBROW", NIL, ""})
Aadd(aCpos,{"TQB_SOLICI", NIL, NGSEEKDIC("SX3","TQB_SOLICI",2,"X3_TITULO")})
Aadd(aCpos,{"TQB_NMTIPO", NIL, NGSEEKDIC("SX3","TQB_TIPOSS",2,"X3_TITULO")})
Aadd(aCpos,{"TQB_CDSERV", NIL, NGSEEKDIC("SX3","TQB_CDSERV",2,"X3_TITULO")})
Aadd(aCpos,{"TQB_NOMSER", NIL, NGSEEKDIC("SX3","TQB_NMSERV",2,"X3_TITULO")})
Aadd(aCpos,{"TQB_CODBEM", NIL, NGSEEKDIC("SX3","TQB_CODBEM",2,"X3_TITULO")})
Aadd(aCpos,{"TQB_NOMEBM", NIL, NGSEEKDIC("SX3","TQB_NOMBEM",2,"X3_TITULO")})
Aadd(aCpos,{"TQB_NMCUST", NIL, NGSEEKDIC("SX3","TQB_CCUSTO",2,"X3_TITULO")+Space(5)})
Aadd(aCpos,{"TQB_NOMCTR", NIL, NGSEEKDIC("SX3","TQB_CENTRA",2,"X3_TITULO")})
Aadd(aCpos,{"TQB_NOMLOC", NIL, NGSEEKDIC("SX3","TQB_LOCALI",2,"X3_TITULO")})
Aadd(aCpos,{"TQB_DTABER", NIL, NGSEEKDIC("SX3","TQB_DTABER",2,"X3_TITULO")})
Aadd(aCpos,{"TQB_HOABER", NIL, NGSEEKDIC("SX3","TQB_HOABER",2,"X3_TITULO")})
Aadd(aCpos,{"TQB_RAMAL" , NIL, NGSEEKDIC("SX3","TQB_RAMAL" ,2,"X3_TITULO")})
Aadd(aCpos,{"TQB_NMSOLI", NIL, NGSEEKDIC("SX3","TQB_CDSOLI",2,"X3_TITULO")})
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A315ADET  ³ Autor ³ Ricardo Dal Ponte     ³ Data ³25/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Popula arquivo temporario                                   ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMNT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A315ADET()

	dbSelectArea("TQB")
	dbSetOrder(1)

	cChave  := IndexKey()
	cFilPRI := ""

	//--inicio--SS 027048 #
	// Ponto de Entrada para alterar filtro da filial.
	If ExistBlock("MNTA3153")
		cFilPRI := ExecBlock("MNTA3153",.F.,.F.)
	Else
		cFilPRI := " TQB_FILIAL == '"+xFilial('TQB')+"' .And. "
	EndIf
	//---fim----SS 027048 #

	cFilPRI += " TQB_SOLUCA == 'A' "

	If ExistBlock("MNTA3152")
		_cFil := ExecBlock("MNTA3152",.F.,.F.)
		If (ValType(_cFil) == "C")
			cFilPRI += _cFil
		EndIf
	EndIf
	cIndTQB := CriaTrab(Nil, .F.)

	IndRegua("TQB",cIndTQB,TQB->(IndexKey(1)),,cFilPRI,STR0028) //"Selecionando Registros"

	dbSelectArea("TQB")
	dbGoTop()

	While !Eof()
		dbSelectArea(cTRB315)
		RecLock(cTRB315,.T.)

		(cTRB315)->TQB_FILIAL := TQB->TQB_FILIAL
		(cTRB315)->TQB_SOLICI := TQB->TQB_SOLICI
		(cTRB315)->TQB_TIPOSS := TQB->TQB_TIPOSS

		If (cTRB315)->TQB_TIPOSS = "B"
			(cTRB315)->TQB_NMTIPO  := STR0029 //"Bem"
		EndIf

		If (cTRB315)->TQB_TIPOSS = "L"
			(cTRB315)->TQB_NMTIPO  := STR0030 //"Localização"
		EndIf

		(cTRB315)->TQB_CODBEM := TQB->TQB_CODBEM
		(cTRB315)->TQB_CCUSTO := TQB->TQB_CCUSTO
		(cTRB315)->TQB_CENTRA := TQB->TQB_CENTRA
		(cTRB315)->TQB_LOCALI := TQB->TQB_LOCALI

		//CARREGA DESCRICOES
		A315BEMLOC(TQB->TQB_TIPOSS)

		(cTRB315)->TQB_DTABER := TQB->TQB_DTABER
		(cTRB315)->TQB_HOABER := TQB->TQB_HOABER
		(cTRB315)->TQB_RAMAL  := TQB->TQB_RAMAL

		(cTRB315)->TQB_CDSERV := TQB->TQB_CDSERV
		(cTRB315)->TQB_NOMSER := ""

		dbSelectArea("TQ3")
		dbSetOrder(1)

		If dbSeek((cTRB315)->TQB_FILIAL+(cTRB315)->TQB_CDSERV)
			(cTRB315)->TQB_NOMSER := SubStr(TQ3->TQ3_NMSERV,1,20)
		EndIf

		(cTRB315)->TQB_CDSOLI := TQB->TQB_CDSOLI
		(cTRB315)->TQB_NMSOLI := UsrRetName((cTRB315)->TQB_CDSOLI)
		(cTRB315)->(MsUnlock())

		dbSelectArea("TQB")
		dbSkip()
	End

	dbSelectArea("TQB")
	dbClearFilter()
	RetIndex("TQB")
	Ferase(cIndTQB+OrdBagExt())

	dbSelectArea("TQB")
	Set Filter To

 Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A315BEMLOC ³ Autor ³ Ricardo Dal Ponte     ³ Data ³27/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorno da descricao do bem/localizacao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GENERICO                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
 Function A315BEMLOC(cTIPOS)

	If cTIPOS = "B"
		If !NGSEEKCPO("ST9",(cTRB315)->TQB_CODBEM,1,(cTRB315)->TQB_FILIAL,.T.)
			Return .T.
		EndIf

		(cTRB315)->TQB_NOMEBM  := NGSEEK("ST9",(cTRB315)->TQB_CODBEM,1,"T9_NOME",(cTRB315)->TQB_FILIAL)
		(cTRB315)->TQB_NMCUST  := NGSEEK("CTT",(cTRB315)->TQB_CCUSTO,1,"CTT_DESC01",(cTRB315)->TQB_FILIAL)
		(cTRB315)->TQB_NOMLOC  := NGSEEK("TPS",(cTRB315)->TQB_LOCALI,1,"TPS_NOME",(cTRB315)->TQB_FILIAL)
		(cTRB315)->TQB_NOMCTR  := NGSEEK("SHB",(cTRB315)->TQB_CENTRA,1,"HB_NOME",(cTRB315)->TQB_FILIAL)
	Else
		dbSelectArea("TAF")
		dbSetOrder(7)
		If !dbSeek((cTRB315)->TQB_FILIAL+"X2"+Substr((cTRB315)->TQB_CODBEM,1,3))
			Return .T.
		EndIf
		If cTIPOS = "L"
			(cTRB315)->TQB_NOMEBM := TAF->TAF_NOMNIV
			(cTRB315)->TQB_NMCUST := NGSEEK("CTT",(cTRB315)->TQB_CCUSTO,1,"CTT_DESC01",(cTRB315)->TQB_FILIAL)
			(cTRB315)->TQB_NOMCTR := NGSEEK("SHB",(cTRB315)->TQB_CENTRA,1,"HB_NOME",(cTRB315)->TQB_FILIAL)
			(cTRB315)->TQB_NOMLOC := Space(Len((cTRB315)->TQB_LOCALI))
		EndIf
	EndIf

 Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A315ALLMAR³ Autor ³ Ricardo Dal Ponte     ³ Data ³27/01/07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Marca/Desmarca todos os registros do browse                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMNT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A315ALLMAR(cAlias)
CursorWait()

dbSelectArea(cAlias)
nRecno := &(cAlias)->(Recno())
dbGoTop()

While !Eof()
   RecLock(cAlias,.F.)
   If lALLMARK = .T.
      &(cAlias)->(TQB_MKBROW) := "  "
   Else
      &(cAlias)->(TQB_MKBROW) := cMarcaEK
   EndIf
   &(cAlias)->(MsUnLock())
   dbSkip()
End

lALLMARK := !lALLMARK
&(cAlias)->(dbGoto(nRecno))

CursorArrow()
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A315UNIMAR³ Autor ³ Ricardo Dal Ponte     ³ Data ³27/01/07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Marca/Desmarca o registro do browse                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMNT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A315UNIMAR(cAlias)
CursorWait()

dbSelectArea(cAlias)

RecLock(cAlias,.F.)
If &(cAlias)->(TQB_MKBROW) = cMarcaEK
   &(cAlias)->(TQB_MKBROW) := "  "
Else
   &(cAlias)->(TQB_MKBROW) := cMarcaEK
EndIf
&(cAlias)->(MsUnLock())

CursorArrow()
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A315CHASS ³ Autor ³ Ricardo Dal Ponte     ³ Data ³27/01/07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Abre a Visualizacao da Solicitacao de Servico               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMNT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A315CHASS()
Local nRecnoTRBD
Local nSOLICI
Local aNao

dbSelectArea(cTRB315)
nRecnoTRBD := (cTRB315)->(Recno())
nSOLICI := (cTRB315)->TQB_SOLICI

If Empty(nSOLICI)
   MsgInfo(STR0031,STR0032) //"Nenhuma Solicitação de Serviço foi selecionada para visualização."###"INFORMAÇÃO"
   Return .T.
EndIf
aNao		:= {"TQB_OBSATE", "TQB_OBSPRA"}
aChoice	:= NGCAMPNSX3("TQB",aNao)

aRotina := {{STR0025 ,"AxPesqui",0,1},; //"Pesquisar"
            {STR0026,"NGCAD01",0,2}} //"Visualizar"
cCadastro := OemtoAnsi(STR0033) //"Visualização da Solicitação de Serviço"

CursorWait()
dbSelectArea("TQB")
dbSetOrder(1)
dbSeek(xFilial("TQB")+nSOLICI)

NGCAD01('TQB',Recno(),2)
CursorArrow()
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³A315Pq    ³ Autor ³ Jorge Queiroz 		³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pesquisas genericas										  ³±±
±±³			 ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ A315Pq()										     		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A315Pq()
Local oPanel
Private CFILTRO := Space(60)
cPESQUI := aPESQUI[1]

nOPCA := 0

DEFINE MSDIALOG oDLGC TITLE OemToAnsi(STR0034) From 10,14 To 20,58 OF oMainWnd //"Distribuição de Solicitação de Servico em Lote - Pesquisa"

	   @ 1.6,01  SAY OemToAnsi(STR0025+":") SIZE 6,7 COLOR CLR_BLUE OF oDLGC  //"Pesquisar"
	   @ 2.4,01  MSCOMBOBOX cPESQUI ITEMS aPESQUI SIZE 125,12 OF oDLGC
	   @ 3.4,01  MSGET cFILTRO Picture '@!' SIZE 160,7 OF oDLGC
		@ 5.4,29.5  Button STR0035 Size 50,12 Action (oDLGC:End()) OF oDLGC //"&Pesquisar"


ACTIVATE MSDIALOG oDLGC ON INIT EnchoiceBar(oDLGC,{||nOPCA:=1,oDLGC:End()},{||oDLGC:End()})

INCLUI := .F.
lDigServ := .T.
nPOS := aSCAN(aPESQUI, {|x| x == cPESQUI})

dbSelectArea(cTRB315)
dbSetOrder(nPOS)
dbSeek(Alltrim(cFILTRO),.T.)
cFILCMP := ""
Return
