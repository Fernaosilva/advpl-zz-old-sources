#Include 'Protheus.ch'
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ UpdOms01 | Autor ³ TOTVS/N3-DL             ³Data³02.02.2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das tabelas do OMS para permitir o ajuste de   ³±±
±±³          ³ tamanho do campo "Codigo da Rota" para ate 10 posicoes.    ³±±
±±³          ³ Note que essa rotina não atualiza campos customizados      ³±±
±±³          ³ automaticamente.                                           ³±±
±±³          ³ DA8_COD/DA9_ROTEIR/DAI_ROTEIR/DAK_ROTEIR/DAL_ROTEIR/       ³±±
±±³          ³ DCB_ROTORI/DCB_ROTDES/DEK_ROTA/DF7_ROTA/DI4_ROTA/DI5_ROTA/ ³±±
±±³          ³ DIK_ROTA/DT4_ROTA/DT5_ROTPRE/DT6_ROTENT/DTC_ROTA/DTM_ROTA/ ³±±
±±³          ³ DTQ_ROTA/DTS_ROTA/DTT_ROTA/DU2_ROTA/DUN_ROTEI/DVM_ROTEIR   ³±±
±±³          ³ Pergunte (SX1): OMR060 / TMA144 / TMR050 / TMR290          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
User Function UPDOMS01()
Local lRet := .F.
cArqEmp := "SigaMat.Emp"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd := {}
PRIVATE aREOPEN := {}
PRIVATE oMainWnd 

SET DELETED ON
lHistorico := MsgYesNo(OemToAnsi("Deseja efetuar a atualizacao do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !"), OemToAnsi("Atenção"))
lEmpenho   := .F.
lAtuMnu    := .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE OemToAnsi("Atualização do Dicionário")
oMainWnd :nStyle := nOR(DS_MODALFRAME, WS_POPUP, WS_CAPTION, WS_VISIBLE)
ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| lRet:=OmsProc(@lEnd)}, ;
	OemToAnsi("Processando"), ;
	OemToAnsi("Aguarde , processando preparação dos arquivos"),.F.), ;
	If(lRet,Final(OemToAnsi("Atualização efetuada!")),oMainWnd:End())),oMainWnd:End())
Return
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OmsProc  | Autor ³ TOTVS/N3-DL             ³Data³10.05.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processamento da gravacao dos arquivos                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function OmsProc(lEnd)
Local cTexto    := ''
Local cFile     := ''
Local cMask     := 'Arquivos Texto (*.TXT) |*.txt|'
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local aRecnoSM0 := {}
Local lOpen     := .F.

ProcRegua(1)
IncProc(OemToAnsi("Verificando integridade dos dicionários...."))
If (lOpen := MyOpenSm0Ex())
	dbSelectArea("SM0")
	dbGotop()
	While !Eof()
		//--So adiciona no aRecnoSM0 se a empresa for diferente
  		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		EndIf
		dbSkip()
	EndDo
	If	lOpen
		For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(2) 
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			//-- Codigo do Modulo OMS (Ordering Management System)
			nModulo := 39
			lMsFinalAuto := .F.
			cTexto += Replicate('-',128)+CHR(13)+CHR(10)
			cTexto += 'Empresa : '+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
			ProcRegua(8)

			//-- Atualiza o dicionario de dados (SX3)
			IncProc(OemToAnsi('Analisando Dicionario de Dados...'))
			cTexto += OmsAtuSX3()

			//-- Atualiza o dicionario de dados (SX3)
			IncProc(OemToAnsi('Analisando grupos de perguntas (SX1)...'))
			cTexto += OmsAtuSX1()

			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		If	lOpen
			cTexto := 'Log da atualizacao '+CHR(13)+CHR(10)+cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.)+'.LOG',cTexto)
			DEFINE FONT oFont NAME 'Mono AS' SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE 'Atualizacao concluida.' From 3,0 to 340,417 PIXEL
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,''),If(cFile='',.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //'Salvar Como...'
			ACTIVATE MSDIALOG oDlg CENTER
		EndIf
	EndIf
EndIf
Return(lOpen)
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OmsAtuSX3| Autor ³ TOTVS/N3-DL              ³Data³12.02.2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processamento da gravacao do SX3 - Campos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function OmsAtuSX3()
Local nI       := 0
Local cTexto   := ""
Local aCposPad := {	"DA8_COD","DA9_ROTEIR","DAI_ROTEIR","DAK_ROTEIR","DAL_ROTEIR",;
					"DCB_ROTORI","DCB_ROTDES","DEK_ROTA","DF7_ROTA","DI4_ROTA","DI5_ROTA",;
					"DIK_ROTA","DT4_ROTA","DT5_ROTPRE","DT6_ROTENT","DTC_ROTA","DTM_ROTA",;
					"DTQ_ROTA","DTS_ROTA","DTT_ROTA","DU2_ROTA","DUN_ROTEI","DVM_ROTEIR" }
//--Atualiza o SXG
SXG->(dbSetOrder(1)) //XG_GRUPO
If !SXG->(dbSeek("041"))
	RecLock("SXG", .T.)
	SXG->XG_GRUPO   := "041"
	SXG->XG_DESCRI  := "Codigo da Rota"
	SXG->XG_PICTURE := "@!"
	SXG->XG_SIZE    := 6
	SXG->XG_SIZEMIN := 6
	SXG->XG_SIZEMAX := 10
	SXG->(MsUnlock())
	//--Atualiza o grupo dos campos padrões
	cTexto += "Campos atualizados:" + CRLF
	SX3->(dbSetOrder(2)) //X3_CAMPO
	For nI := 1 To Len(aCposPad)
		If	SX3->(dbSeek(aCposPad[nI]))
			cTexto += AllTrim(SX3->X3_CAMPO) + CRLF
			RecLock("SX3")
			SX3->X3_GRPSXG := "041"
			SX3->(MsUnlock())
		EndIf
	Next
EndIf
Return cTexto
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OmsAtuSX1| Autor ³ TOTVS/N3-DL              ³Data³12.02.2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processamento da gravacao do SX3 - Campos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function OmsAtuSX1()
Local nI       := 0
Local cTexto   := ""
Local cPerg    := ""
Local aPergPad := {	{ "OMR060", "01" }, { "OMR060", "02" },;
					{ "TMA144", "03" }, { "TMA144", "04" },;
					{ "TMR050", "01" }, { "TMR050", "02" },;
					{ "TMR290", "03" }, { "TMR290", "04" } }
//--Atualiza o grupo dos campos padrões
cTexto += "Perguntas atualizadas:" + CRLF
SX1->(dbSetOrder(1)) //X1_GRUPO+X1_ORDEM
For nI := 1 To Len(aPergPad)
	//Monta a pesquisa (X1_GRUPO tem 10 caracteres)
	cPerg := PadR(aPergPad[nI, 1], Len(SX1->X1_GRUPO), " ") + aPergPad[nI, 2]
	If	SX1->(dbSeek(cPerg)) .And. SX1->X1_GRPSXG <> "041" .And. SX1->X1_GSC <> "R" //Tipo Range
		cTexto += AllTrim(cPerg) + CRLF
		RecLock("SX1")
		SX1->X1_GRPSXG := "041"
		SX1->(MsUnlock())
	EndIf
Next
Return cTexto
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³ TOTVS/N3-DL          ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function MyOpenSM0Ex()
Local lOpen := .F.
Local nLoop := 0
For nLoop := 1 To 20
	dbUseArea(.T.,, "SIGAMAT.EMP", "SM0", .F., .F.)
	If !Empty(Select("SM0"))
		lOpen := .T.
		dbSetIndex("SIGAMAT.IND")
		Exit
	EndIf
	Sleep(500)
Next nLoop
If !lOpen
	Aviso("Atencao !", "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !", {"Ok"}, 2)
EndIf
Return(lOpen)