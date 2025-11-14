#Include "Protheus.ch"
#INCLUDE "updbpm.ch"

#define X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#define X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"
#define X3_USADO_NAOALTERA "€€€€€€€€€€€€€€° "		//Nao permite alteracao do campo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDBPM    ³ Autor ³Marcello               ³ Data ³24/03/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Programa de atualizacao das tabelas para o uso do modulo    ³±±
±±³          ³BPM                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³BPM                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Main Function UpdBPM()
	Local oMainWnd
	
	cArqEmp := "SigaMat.Emp"
	nModulo	:= 74
	Set Dele On
	If MsgYesNo(STR0001 + " " + STR0013,"BPM - Business Process Management" + " (" + STR0003 + ")") //"Esta rotina atualiza o ambiente para o módulo BPM e deve ser usada em modo exclusivo. Deseja continuar a operação"###" "Atualização"
		oMainWnd := TDialog():New(00,00,400,400,"BPM - Business Process Management" + " (" + STR0003 + ")",,,,,,,,,.T.,,,,670,500)
			oMainWnd:bInit := {|| UPDProc(oMainWnd)}
		oMainWnd:Activate(,,,.T.)
	Endif
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDPROC   ³ Autor ³Marcello               ³ Data ³24/03/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao de processamento da gravacao dos arquivos            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UPDProc(oMainWnd)
	Local cTexto    := ""
	Local cArq      := ""
	Local cErro     := ""
	Local cFunc     := ""
	Local nRecno    := 0
	Local nI        := 0
	Local nX		:= 0
	Local nAtual    := 0
	Local aRecnoSM0 := {}
	Local aItens    := {}
	Local aEmpr     := {}
	Local aStatus   := {}
	Local lOpen     := .F. 
	Local lContinuar:= .F.
	Local oBrwEmp
	Local oBrwOp
	Local oPnlOp
	Local oPnlEmp
	Local oPnlMsg
	Local oFtArial10B
	
	Private aArqUpd	:= {}
	Private oMeter
	
	If MyOpenSm0Ex()
		dbSelectArea("SM0")
		dbGotop()
		While !Eof()
			Aadd(aRecnoSM0,SM0->(RECNO()))
			Aadd(aEmpr,{1,SM0->M0_CODIGO + SM0->M0_CODFIL + "  " + SM0->M0_NOME,"                        "})
			dbSkip()
		EndDo
		oMeter := BPMPnlMsg():New(oMainWnd,STR0004) //"Verificando o ambiente. Aguarde..."
		oMeter:TtlMtr((Len(aRecnoSM0)*3) + 1)
		For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI]))
			RpcSetType(2)
			oMeter:Inc()
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			oMeter:Inc()
			RpcClearEnv()
			oMeter:Inc()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI
		oMeter:Inc()
		oMeter:Free()
		If lOpen
			oFtArial10B := TFont():New("Arial",,20,,.T.,,,10,.T.,,,,,,,)
			oPnlEmp := TPanel():New(01,01,,oMainWnd,,,,,,5,10,.F.,.F.)
				oPnlEmp:Align := CONTROL_ALIGN_ALLCLIENT
			oPnlMsg := TPanel():New(01,01,"  "+STR0005,oMainWnd,oFtArial10B,,,CLR_RED,RGB(221,221,221),5,10,.F.,.F.) //"Processo encerrado"
				oPnlMsg:Align := CONTROL_ALIGN_BOTTOM
				oPnlMsg:nHeight := 30
				oSBtnFim := SButton():New(02,02,1,{||oMainWnd:End()},oPnlMsg,.T.,,)
				oSBtnFim:Align := CONTROL_ALIGN_RIGHT
				oPnlMsg:lVisible := .F.
			oPnlOp := TPanel():New(01,01,,oMainWnd,,,,,,5,10,.F.,.F.)
				oPnlOp:Align := CONTROL_ALIGN_BOTTOM
				oPnlOp:nHeight := oMainWnd:nHeight/2 - 20
			aStatus := {{LoadBitmap(GetResources(),"br_cinza"),"      em espera"},{LoadBitmap(GetResources(),"br_amarelo"),"      processando"},{LoadBitmap(GetResources(),"br_verde"),"      finalizado"},{LoadBitmap(GetResources(),"br_vermelho"),"      com erros"},{LoadBitmap(GetResources(),"checked"),"         processado"},{LoadBitmap(GetResources(),"unchecked"),"         não processado"}}
//			Legenda(aStatus)
			aItens := {{6,STR0006,"BPMPREPAR"},{6,STR0007,"BPMATUSX3"},{6,STR0008,"BPMATUHLP"}} //"Preparando as tabelas para atualização"###"Verificando o dicionário de dados"###"Finalizando as atualizações"
			oBrwEmp := TCBrowse():New(0,0,100,100,,,,oPnlEmp,,,,,,,,,,,,,,.T.,,,,.T.,)
				oBrwEmp:AddColumn(TCColumn():New(" ",{|| aStatus[aEmpr[oBrwEmp:nAt,1],1]},,,,,10,.T.,.F.,,,,,))
				oBrwEmp:AddColumn(TCColumn():New(STR0009,{|| aEmpr[oBrwEmp:nAt,2]},,,,,150,.F.,.F.,,,,,)) //"Empresa"
				oBrwEmp:AddColumn(TCColumn():New(STR0010,{|| aEmpr[oBrwEmp:nAt,3]},,,,,50,.F.,.F.,,,,,)) //"Registro de atualização"
				oBrwEmp:Align := CONTROL_ALIGN_ALLCLIENT
				oBrwEmp:lAutoEdit := .F.
				oBrwEmp:lReadOnly := .F.
				oBrwEmp:SetArray(aEmpr)
				oBrwEmp:bLine := {|| {aStatus[aEmpr[oBrwEmp:nAt,1],1],aEmpr[oBrwEmp:nAt,2]}}
				oBrwEmp:bLDblClick := {|| BPMVerLog(aEmpr[oBrwEmp:nAt,3])}
				oBrwEmp:Refresh()
			oBrwOp := TCBrowse():New(0,0,100,100,,,,oPnlOp,,,,,,,,,,,,,,.T.,,,,.T.,)
				oBrwop:AddColumn(TCColumn():New(" ",{|| aStatus[aItens[oBrwOp:nAt,1],1]},,,,,15,.T.,.F.,,,,,))
				oBrwop:AddColumn(TCColumn():New(STR0011,{|| aItens[oBrwOp:nAt,2]},,,,,50,.F.,.F.,,,,,)) //"Operação"
				oBrwOp:Align := CONTROL_ALIGN_ALLCLIENT
				oBrwOp:lAutoEdit := .F.
				oBrwOp:lReadOnly := .F.
				oBrwOp:SetArray(aItens)
				oBrwOp:bLine := {|| {aStatus[aItens[oBrwOp:nAt,1],1],aItens[oBrwOp:nAt,2]}}
				oBrwOp:Refresh()
			oMeter := TMeter():New(0,0,,100,oPnlOp,46,6,,.T.,,,.F.,,,,,)
				oMeter:Align := CONTROL_ALIGN_BOTTOM
			lContinua := .T.
			nI := 0
			While (nI < Len(aRecnoSM0)) .And. lContinua
				nI++
				aEmpr[nI,1] := 2
				For nX := 1 To Len(aItens)
					aItens[nX,1] := 6
				Next
				oBrwOp:Refresh()
				oBrwEmp:Refresh()
				SM0->(dbGoto(aRecnoSM0[nI]))
				RpcSetType(2) 
				RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
				cTexto := Replicate("-",65)+CRLF+CRLF
				cTexto += STR0009 + ": "+SM0->M0_CODIGO + " " + SM0->M0_NOME+CRLF+CRLF	//"Empresa 
				For nAtual := 1 To Len(aItens)
					aItens[nAtual,1] := 2
					oBrwOp:Refresh()
					cFunc := aItens[nAtual,3] + "()"
					cTexto += &(cFunc)
					aItens[nAtual,1] := 5
					oBrwOp:Refresh()
				Next
				nX := 0
				__SetX31Mode(.F.)
				lOpen := .T.
				cErro := ""
				While (nX < Len(aArqUpd)) .And. lContinua .And. lOpen
					nX++
					If Select(aArqUpd[nx])>0
						dbSelecTArea(aArqUpd[nx])
						dbCloseArea()
					EndIf
					X31UpdTable(aArqUpd[nx])
					lOpen := !__GetX31Error()
				Enddo

				If !lOpen
					cErro := AllTrim(__GetX31Trace())
					lContinua := MsgYesNo(STR0012 + CRLF + CRLF + cErro + CRLF + CRLF + STR0013,STR0022) //"Ocorreram erros na atualização do ambiente:"###"Deseja continuar o processo ?"	###"Atenção!"
					cTexto += CRLF + Replicate("=",65) + CRLF
					cTexto += STR0014 + CRLF //"Erros ocorridos durante a atualização:"
					cTexto += Replicate("=",65) + CRLF
					cTexto += cErro + CRLF
				Endif

				cTexto := "BPM - " + STR0010 + " - " + Dtoc(Date()) + " - " + Time() + CRLF + cTexto	//"Registro de atualização"
				cArq   := "BPMUPD" + SM0->M0_CODIGO + SM0->M0_CODFIL + "_" + Dtos(Date()) + "_" + StrTran(Time(),":","") + ".LOG"
				__cFileLog := MemoWrite(cArq,cTexto)
				
				RpcClearEnv()
				If lOPen
					aEmpr[nI,1] := 3
				Else
					aEmpr[nI,1] := 4
				Endif
				aEmpr[nI,3] := cArq
				oBrwEmp:Refresh()
				If lContinua
					lContinua := ( lOpen := MyOpenSm0Ex() )
				Endif
			Enddo
			oMeter:Free()
			oPnlOp:lVisible  := .F.
			oPnlMsg:lVisible := .T.
		Endif
	Endif
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Legenda   ³ Autor ³ Marcello              ³ Data ³28/03/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Cria a barra com o significado dos icones                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Legenda(aStatus)
	Local nG    := 0
	Local nH    := 0
	Local aPnls := {}
	Local oPnlLeg
	
	oPnlLeg := TPanel():New(00,00,,oMainWnd,,.T.,,,RGB(221,221,221),12,100,.F.,.F.)
		oPnlLeg:Align := CONTROL_ALIGN_TOP
		oPnlLeg:nHeight := 25
		oPnlLeg:lVisible := .T.
	For nG := Len(aStatus) To 1 Step -1	
		nH++
		Aadd(aPnls,TPanel():New(00,00,aStatus[nG,2],oPnlLeg,,.F.,,,RGB(221,221,221),12,100,.F.,.F.))
		aPnls[nH]:Align  := CONTROL_ALIGN_RIGHT
		aPnls[nH]:nWidth := 110
		oBmp := TBitmap():New(00,00,10,10,aStatus[nG,1]:cName,,,aPnls[nH],,,,,,,,,.T.,,)
			oBmp:lAutoSize := .T.
			oBmp:lTransparent := .T.
	Next
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³BPMVerLog ³ Autor ³ Marcello              ³ Data ³24/03/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Exibe o arquivo de log da atualizacao                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function BPMVerLog(cArq)
	Local cTexto := ""
	Local oFonte
	Local oDlg

	If !Empty(cArq)
		cTexto := MemoRead(AllTrim(cArq))
		DEFINE FONT oFonte NAME "Mono AS" SIZE 5,12
		DEFINE MSDIALOG oDlg TITLE STR0015 From 3,0 to 340,417 PIXEL //"Processo concluído"
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFonte
			oMemo:lReadOnly := .T.
			DEFINE SBUTTON FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		ACTIVATE MSDIALOG oDlg CENTERED
	Endif
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³BPMAtuHlp ³ Autor ³ Marcello              ³ Data ³01/04/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Atualiza o help dos campos                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function BPMAtuHlp()
	Local cTexto := ""
	
	//IPB_OK 
	aPor := {"Função executada após a confirmação","dos dados do formulário."}
	aIng := {"Function to be executed after","confirming the form data."}
	aEsp := {"Funcion que se ejecutara despues de la ","confirmacion de los datos del formulario."}
	PutHelp("PIPB_OK",aPor,aIng,aEsp,.T.)
	//IPC_VAR
	aPor := {"Nome de variável de memória para ","identificar o campo."}
	aIng := {"Nome de variável de memória para ","identificar o campo."}
	aEsp := {"Nombre de la variable para","identificacion del campo."}
	PutHelp("PIPC_VAR",aPor,aIng,aEsp,.T.)
Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³BPMPrepar ³ Autor ³ Marcello              ³ Data ³28/03/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao de processamento da gravacao do SX3                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function BPMPrepar()
	Local cTexto := ""
	Local cQuery := ""
	Local nRet   := 0
	
	SX2->(DbSetOrder(1))
	cTexto := STR0016 + " (" + AllTrim(STR0025) + ")" + CRLF //"Preparação das tabelas para atualização" ###somente as que necessitam ser preparadas
	// IP6
	SX2->(DbSeek("IP6"))
//	cTexto += "    (IP6) " + Lower(AllTrim(X2Nome())) + CRLF
	cQuery += " update " + RetSQLName("IP6") + " set D_E_L_E_T_='*'"
	nRet   := TCSqlExec(cQuery)
/*	If nRet < 0
		cTexto += "        " + STR0017 + ": " + Alltrim(Str(nRet)) + CRLF //"        Erro na atualização: "
	Endif*/
	// IP7
	SX2->(DbSeek("IP7"))
	cTexto += "    (IP7) " + Lower(AllTrim(X2Nome())) + CRLF
	cQuery += " update " + RetSQLName("IP7") + " set D_E_L_E_T_='*'"
	nRet   := TCSqlExec(cQuery)
	If nRet < 0
		cTexto += "        " + STR0017 + ": " + Alltrim(Str(nRet)) + CRLF
	Endif
Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³BPMAtuSX3 ³ Autor ³ Marcello              ³ Data ³24/03/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao de processamento da gravacao do SX3                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function BPMAtuSX3()
	Local cArq    := ""
	Local cTexto  := ""
	Local cTxtAux := ""
	Local nI      := 0
	Local nJ      := 0
	Local aSX3    := {}

	dbSelectArea("SX3")
	dbSetOrder(1)
	//IPC
	Aadd(aSX3,{"A",.F.,{'IPC',Nil,'IPC_FILIAL',Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,X3_USADO_NAOUSADO,,,,"şÀ",,,,,,,,,,,,,,,,,,,,,,}})
	// IP6
	SX3->(DBSeek("IP701",.T.))
	SX3->(DbSkip(-1))
	If SX3->X3_ARQUIVO == "IP6"
		cTexto := Soma1(SX3->X3_ORDEM)
	Else
		cTexto := "01"
	Endif
	Aadd(aSX3,{"I",.F.,{'IP6',cTexto,'IP6_TIPO','C',7,0,'Tipo','Tipo','Type','Tipo do shape','Tipo del shape','Shape type','','',X3_USADO_EMUSO,'','',0,'şÀ','','','U','N','A','R','€','','','','','','','','','','','','','','N','N'}})
	// IP7
	SX3->(DBSeek("IP801",.T.))
	SX3->(DbSkip(-1))
	If SX3->X3_ARQUIVO == "IP7"
		cTexto := Soma1(SX3->X3_ORDEM)
	Else
		cTexto := "01"
	Endif
	Aadd(aSX3,{"I",.T.,{'IP7',cTexto,'IP7_ORDEM','C',3,0,'Ordem','Orden','Order','Sequencia visualizacao','Secuecia visualisación','Sequence for Viewing','','',X3_USADO_EMUSO,'','',0,'şÀ','','','','S','A','R','','','','','','','','','','','','','','N','N','N'}})
	// IPA
	SX3->(DBSeek("IPB01",.T.))
	SX3->(DbSkip(-1))
	If SX3->X3_ARQUIVO == "IPA"
		cTexto := Soma1(SX3->X3_ORDEM)
	Else
		cTexto := "01"
	Endif
	Aadd(aSX3,{"I",.T.,{'IPA',cTexto,'IPA_RESULT','C',100,0,'Resultado','Resultado','Result','Resultado da execucao','Resultado de la ejecucion','Execution result','','',X3_USADO_EMUSO,'','',0,'şÀ','','','U','S','A','R','€','','','','','','','','','','','','','N','N','N'}})
	// IPK
	SX3->(DBSeek("IPL01",.T.))
	SX3->(DbSkip(-1))
	If SX3->X3_ARQUIVO == "IPK"
		cTexto := Soma1(SX3->X3_ORDEM)
	Else
		cTexto := "01"
	Endif
	Aadd(aSX3,{"I",.T.,{'IPK',cTexto,'IPK_EVENTO','C',254,0,'Evento','Evento','Event','Interceptacao de eventos','Interceptacion de eventos','Event interruption','','',X3_USADO_EMUSO,'','',0,'şÀ','','','U','S','A','R','€','','','','','','','','','','','','','N','N','N'}})
	cTexto := Soma1(cTexto)
	Aadd(aSX3,{"I",.T.,{'IPK',cTexto,'IPK_GRPPRC','C',6,0,'Grp.processo','Grp. proceso','Proc group','Grupo do processo','Grupo de proceso','Process group','','',X3_USADO_EMUSO,'','',0,'şÀ','','','U','S','A','R','€','','','','','','','','','','','','','N','N','N'}})
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Atualizacion del diccionario³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ */
	cArq := ""
	cTexto := ""
	DbSetOrder(2)
	oMeter:nTotal := Len(aSX3) + 1
	oMeter:Set(0)
	cTexto += "-----------------------------------------------------------------" + CRLF
	cTexto += STR0018 + CRLF //"Alteração de campos"
	For nI:= 1 To Len(aSX3)
		If !Empty(aSX3[nI,3,1])
			lOk := .F.
			cTxtAux := ""
			If aSX3[nI,1] == "I"
				If !dbSeek(aSX3[nI,3,3])
					RecLock("SX3",.T.)
					If aSX3[nI,2]
						cTxtAux := "        " + STR0019 + aSX3[nI,3,3] + CRLF //"        Criação do campo "
					Endif
					lOk := .T.
				Else
					If aSX3[nI,2]
						cTxtAux := "        " + aSX3[nI,3,3] + " " + STR0020 + CRLF //"já existe nesta tabela"
					Endif
					lOk := .F.
				Endif
			ElseIf aSX3[nI,1] == "A"
				If dbSeek(aSX3[nI,3,3])
					RecLock("SX3",.F.)
					If aSX3[nI,2]
						cTxtAux := "        " + STR0024 + " " + aSX3[nI,3,3] + CRLF	//Alteração do campo
					Endif
					lOk := .T.
				Else
					If aSX3[nI,2]
						cTxtAux := "        " + aSX3[nI,3,3] + " " + STR0023 + CRLF	//não existe nesta tabela"
					Endif
					lOk := .F.
				Endif
			Endif
			If lOk
				For nJ:=1 To Len(aSX3[nI,3])
					If aSX3[nI,3,nJ] <> Nil
						FieldPut(nJ,aSX3[nI,3,nJ])
					Endif
				Next
				MsUnLock()
				DbCommit()
			Endif
			If !(cArq == aSX3[nI,3,1])
				cArq := aSX3[nI,3,1]
				If !Empty(cTxtAux)
					cTexto += "    " + STR0002 + " " + cArq + CRLF	//Tabela 
				Endif
				Aadd(aArqUpd,cArq)
			Endif
			cTexto += cTxtAux
			oMeter:Set(nI)
		EndIf
	Next
	oMeter:Set(nI)
Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MyOpenSM0Ex()
	Local lOpen := .F. 
	Local nLoop := 0 

	For nLoop := 1 To 20
		dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 
		If !Empty( Select( "SM0" ) ) 
			lOpen := .T. 
			dbSetIndex("SIGAMAT.IND") 
			Exit	
		EndIf
		Sleep( 500 ) 
	Next nLoop 
	If !lOpen
		Aviso( STR0022, STR0021, { "Ok" }, 2 )  //"Impossível abrir a tabela de empresas de forma exclusiva !" ### atencao!
	EndIf
Return(lOpen)