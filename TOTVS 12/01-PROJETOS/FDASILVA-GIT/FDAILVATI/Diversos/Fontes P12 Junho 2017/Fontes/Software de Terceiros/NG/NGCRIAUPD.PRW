#Include "NGCriaUpd.ch"
#Include "Protheus.ch"
#include "Tbiconn.ch"

Static lFWCodFil := FindFunction("FWCodFil")
 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³NGCriaUpd ³ Autor ³Vitor Emanuel Batista  ³ Data ³06/03/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Programa generico que faz update do dicionario e base de    ³±±
±±³          ³acordo com os parametros passados.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ _cModulo  -> Modulo que sera feita a atualizacao  - Obrig. ³±±
±±³          ³ _bPrepare  -> Bloco de Codigo que sera executado antes das ³±±
±±³          ³              demais funcoes para carregar as veriaveis de  ³±±
±±³          ³              atualizacoes  (aSIX,aSX2,aSX3, etc)           ³±±
±±³          ³ _nVersao  -> Versao do Update                              ³±±
±±³          ³ _bFinish  -> Bloco de Codigo que sera executado apos todas ³±±
±±³          ³              as funcoes de atualizacoes do dic. e base     ³±±
±±³          ³ _bVerEmp  -> Faz validacao em todas as empresas verificando³±±
±±³          ³              se sera feita a atualizacao                   ³±±
±±³          ³ _cObs     -> Observacoes antes de iniciar o update         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Variaveis ³ aHelp    -> Array contendo Helps para Inclusao/Alteracao   ³±±
±±³Utilizadas³ aSIX     -> Array contendo Indices para Inclusao/Alteracao ³±±
±±³          ³ aSX2     -> Array contendo Tabelas para Inclusao/Alteracao ³±±
±±³          ³ aSX3     -> Array contendo Campos para Inclusao/Alteracao  ³±±
±±³          ³ aSx3Alter-> Array contendo Campos para Alteracao           ³±±
±±³          ³ aSX6     -> Array contendo Parametros para inclusao        ³±±
±±³          ³ aSX7     -> Array contendo Gatilhos para inclusao          ³±±
±±³          ³ aSx7Alter-> Array contendo Campos para Alteracao           ³±±
±±³          ³ aSX9     -> Array contendo relacionamento entre tabelas    ³±±
±±³          ³ aSXA     -> Array contendo Identificacao do Folder SXA     ³±±
±±³          ³ aSXB     -> Array contendo Consultas para inclusao         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Obs       ³As atualizacoes no dicionario e base serao feitas de acordo ³±±
±±³          ³com as variaveis aSX*, porem deverao ser informadas no aSX2 ³±±
±±³          ³as tabelas utilizadas para que seja gerado o relatorio      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³  Nil                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GENERICO                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGCriaUpd(_cModulo,_bPrepare,_nVersao,_bFinish,_bVerEmp,_cObs)
	Local cMsg := ""	
	Local oWorkFolder,oWorkSpace, oFont
	
	//Altura/Largura da Tela
	Local nLargura    := GetScreenRes()[1]
	Local nAltura     := GetScreenRes()[2]

	//Indica que update sera automatico
	Private lAutomatico := If(Type("lAutoUpd")="L",lAutoUpd,.F.)		
	
	If !lAutomatico
		Set DELE On
		IF ( Type( "oMainWnd" ) == "O" )
			cMsg := STR0001 + CRLF //"Esta rotina não pode ser executada a partir do menu."
			cMsg += CRLF
			cMsg += STR0002 //"Deverá ser executada via IDE."
			MsgInfo( cMsg , STR0003 ) //"Aviso!"
			Return( NIL )
		EndIf
	EndIf

	//Utiliza padrao Britanico de data (dd/mm/yy)
	Set Date To British
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Prepara variaveis utilizadas  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//Variaveis de Atualizacao
	Private aSx3Alter := If(Type("aSx3Alter")=="A",aSx3Alter,{})	
	Private aSx7Alter := If(Type("aSx7Alter")=="A",aSx7Alter,{})	
	Private aSIX      := If(Type("aSIX")=="A" ,aSIX,{})
	Private aSIXOLD   := If(Type("aSIXOLD")=="A" ,aSIXOLD,{})
	Private aSX2      := If(Type("aSX2")=="A" ,aSX2,{})
	Private aSX3      := If(Type("aSX3")=="A" ,aSX3,{})
	Private aSX6      := If(Type("aSX6")=="A" ,aSX6,{})
	Private aSX7      := If(Type("aSX7")=="A" ,aSX7,{})
	Private aSX9      := If(Type("aSX9")=="A" ,aSX9,{})	
	Private aSXA      := If(Type("aSXA")=="A" ,aSXA,{})		
	Private aSXB      := If(Type("aSXB")=="A" ,aSXB,{})
	Private aHelp     := If(Type("aHelp")=="A",aHelp,{})	

	//Variaveis do programa
	Private oMainWnd	
	Private cPrograma := Substr(ProcName(1),3,Len(ProcName(1)))
	Private nVersao   := If(ValType(_nVersao)  != "N",1   ,_nVersao)
	Private bPrepare  := If(ValType(_bPrepare) != "B",{||},_bPrepare)
	Private bFinish   := If(ValType(_bFinish)  != "B",{||},_bFinish)
	Private bVerEmp   := If(ValType(_bVerEmp)  != "B",{|| .t.},_bVerEmp)	
	Private cObs
	
	//Variaveis do sistema/update
	Private cModulo	:= _cModulo
	Private cNomeMod  := RetModulo(cModulo,.f.)
	Private nCodMod   := RetModulo(cModulo)
	Private cProgVer  := cPrograma + " v" + AllTrim(Str(nVersao))
	Private cCadastro := cModulo + " - " + cNomeMod + " (" + cProgVer + ")"
	Private cArqEmp   := "SIGAMAT.EMP"
	Private cVersao   := GetVersao()   
	Private cDataBase := DTOC(Date())
	
	Private cNomPro := "NGCRIAUPD"
	Private cTitulo := STR0077 //"Detalhes do processo."
	Private cCabec1 := {}
	Private cCabec2 := {}
	If ValType(_cObs) == "C"
		cObs := CRLF + CRLF + _cObs + CRLF //+ CRLF
	Else
		cObs := ""
	EndIf

	//Declara Variaveis para X3_RESERV, X3_OBRIGAT e X3_USADO
	_SetOwnerPrvt("X3_OBRIGATORIO","€")
	_SetOwnerPrvt("X3_X3OBRIG","€")
	_SetOwnerPrvt("X3_OBRIGAT_RESERV","A€")
	_SetOwnerPrvt("X3_NAOUSADO_RESERV","€€")
	_SetOwnerPrvt("X3_USADO_RESERV","þÀ")
	_SetOwnerPrvt("X3_NAOALTERA_USADO","€€€€€€€€€€€€€€°")
	_SetOwnerPrvt("X3_NAOUSADO_USADO","€€€€€€€€€€€€€€€")
	_SetOwnerPrvt("X3_EMUSO_USADO","€€€€€€€€€€€€€€ ")
	_SetOwnerPrvt("X3_BITMAP_USADO", "ÿÿïýÿð€€€€€€ƒ€")
	_SetOwnerPrvt("X3_BITMAP_RESERV", "€A"	)
	
		
	//Executa update automaticamente
	If lAutomatico
		UpdExec()
	Else
		DEFINE WINDOW oMainWnd FROM 1, 1 TO 22, 75 TITLE OemToAnsi(STR0006) //"Atualização do Dicionário de Dados"
			DEFINE FONT oFont NAME "MS Sans Serif" SIZE 0, -9
			oMainWnd:oFont := oFont
	
			//Cria Logo superior
			MainToolBar()
			
			//Cria WorkFolder
			oWorkFolder := TWorkspaceFolder():New( oMainWnd, 000, 050, nLargura/2, nAltura/2,.f. )		
				oWorkFolder:Align := CONTROL_ALIGN_ALLCLIENT
				oWorkSpace := TWorkSpace():New( '', oWorkFolder )				
					If nAltura > 800
						oWorkSpace:ScrollStatusBar := .F.
					EndIf
			
			//Utiliza tema do SIGAMDI
			PtSetTheme("MDI")
			SetStyle(5)
	
			//Cria Barra inferior
			SET MESSAGE OF oMainWnd TO oEmToAnsi(cVersao)  NOINSET FONT oFont
				DEFINE MSGITEM OF oMainWnd:oMsgBar PROMPT cDataBase SIZE 100
				DEFINE MSGITEM OF oMainWnd:oMsgBar PROMPT STR0070+Substr(Time(),1,5) SIZE 100 //"Início: "
				DEFINE MSGITEM OF oMainWnd:oMsgBar PROMPT cProgVer SIZE 180
				DEFINE MSGITEM OF oMainWnd:oMsgBar PROMPT cNomeMod SIZE 180
	
		ACTIVATE WINDOW oMainWnd MAXIMIZED ON INIT (UpdExec(),oMainWnd:End())
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³  UpdExec ³ Autor ³Vitor Emanuel Batista  ³ Data ³25/02/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Cria janela para processamento                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³NGCRIAUPD                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdExec()
	Local lRet := lAutomatico
	Private aRecnoSM0 := {}
	Private oDlg	
	
	//Se nao for update automatico pergunta se deseja rodar update
	If !lAutomatico .And. MsgYesNo(STR0004 + cModulo + STR0005 + cObs + CRLF + CRLF + STR0064 + CRLF + STR0063 , cCadastro ) //"Esta rotina atualiza o ambiente para o módulo "###" e deve ser usada em modo exclusivo. Deseja continuar a operação?"	
		lRet := .T.
	EndIf
	
	If lRet
		DEFINE MSDIALOG oDlg TITLE cCadastro From 0,0 To 600,670 COLOR CLR_BLACK,CLR_WHITE STYLE nOr(DS_MODALFRAME,WS_POPUP,WS_CAPTION) PIXEL 
			oDlg:lEscClose := .F. 
		ACTIVATE MSDIALOG oDlg ON INIT UpdProc() CENTERED
	EndIf

Return .t.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UpdProc  ³ Autor ³Vitor Emanuel Batista  ³ Data ³25/02/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao de processamento da gravacao dos arquivos            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³NGCRIAUPD                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdProc()
	Local cTexto    := ""
	Local cTextoL   := ""
	Local cTextoE   := ""
	Local cTextoI   := ""
	Local cTextoF   := ""
	Local cSM0Erro  := ""
	Local cArq      := ""
	Local cErro     := ""
	Local nI        := 0
	Local nX        := 0
	Local nL        := 0
	Local nAtual    := 0
	Local aSM0      := {}
	Local aEmpr     := {}
	Local aStatus   := {}
	Local lOpen     := .t. 
	Local lRet      := .t.
	Local oBrwEmp
	Local oBrwOp
	Local oPnlOp
	Local oPnlEmp
	Local oPnlMsg
	
	Private oMeter
	Private oFtArial10B := TFont():New("Arial",,20,,.T.,,,10,.T.,,,,,,,)
	Private aItens      := {}
	Private cX2Nome     := ""
	Private cExtArq     := GetDbExtension()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Variaveis de atualizacao de dicionario    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	Private lPrepara := .f.
	Private aArqUpd   := {}
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Variaveis de arquivo Log                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Private aSXBLog	:= {}
	Private aSX2Log	:= {}
	Private aSX3Log	:= {}
	Private aSIXLog	:= {}
	Private aSX6Log	:= {}
	Private aSX7Log	:= {}
	Private aSX9Log	:= {}
	Private aSM0Log	:= {}
	Private aSM0Erro	:= {}
	Private aObserv	:= {}
	Private cTableErr	:= ''

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria Painel com barra de processamento    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nBaseMtr := 0
	oPnlMsg := TPanel():New(0,0,STR0007,oDlg,oFtArial10B,.T.,,,,10,10,.F.,.F.) //"Verificando o ambiente. Aguarde..."
		oPnlMsg:Align := CONTROL_ALIGN_ALLCLIENT
	oMtrMsg := TMeter():New(00,00,,100,oPnlMsg,10,10,,.T.,,,.F.,,,,,)
		oMtrMsg:Align := CONTROL_ALIGN_BOTTOM
		oMtrMsg:nHeight := 20
		oMtrMsg:Set(0)
	nValMtr := 0
	ProcessMessages()
	nBaseMtr := oMtrMsg:nWidth / 8
	oMtrMsg:nTotal := nBaseMtr
	nTotal  := nBaseMtr	
	
	nValMtr := 0
	nTotal  := 1
	oMtrMsg:Set(0)
	ProcessMessages()

	If Type("__LocalDriver") == "U"
		#IFDEF TOP
			#IFDEF WNTX
				Private __LocalDriver := "DBFNTX"
			#ELSE
				Private __LocalDriver := "DBFCDX"
			#ENDIF
		#ELSE
			#IFDEF BTV
				Private __LocalDriver := "DBFCDX"
			#ELSE
				#IFDEF CTREE
					Private __LocalDriver    := "DBFCDX"
				#ELSE
					#IFDEF CDX
						Private __LocalDriver := "DBFCDX"
					#ELSE
						Private __LocalDriver := "DBFNTX"
					#ENDIF
				#ENDIF
			#ENDIF
		#ENDIF
	EndIf

	#IFDEF SPANISH
		cX2Nome := "SX2->X2_NOMESPA"
	#ELSE
		#IFDEF ENGLISH
			cX2Nome := "SX2->X2_NOMEENG"
		#ELSE
			cX2Nome := "SX2->X2_NOME"
		#ENDIF
	#ENDIF

	If MyOpenSm0Ex() 
		dbSelectArea("SM0")
		dbGotop()
		While !Eof() 
			If aSCAN(aSM0,{|x| x == SM0->M0_CODIGO}) > 0
				dbSkip()
				Loop
			EndIf
			
			cFilAnt  := If( lFWCodFil, FWCodFil(), SM0->M0_CODFIL )
			lEmpOk   := .F.
			lShowErr := .F.

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Abre o SX6    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cArqSx6 := "SX6" + SM0->M0_CODIGO + "0"
			lEmpOk  := If(MsFile(cArqSX6+cExtArq,,__LocalDriver),.t.,.f.)
			If !UpdVerTable(lEmpOk,cArqSx6)
				Return
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Abre o SX2    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cArqSx2 := "SX2" + SM0->M0_CODIGO + "0"
			lEmpOk := If (lEmpOk .And. MsFile(cArqSX2+cExtArq,,__LocalDriver),.t.,.f.)
			If !UpdVerTable(lEmpOk,cArqSx2)
				Return
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Abre o SX3    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cArqSx3 := "SX3" + SM0->M0_CODIGO + "0"
			lEmpOk := If(lEmpOk .And. MsFile(cArqSX3+cExtArq,,__LocalDriver),.t.,.f.)
			If !UpdVerTable(lEmpOk,cArqSx3)
				Return
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Abre o SIX    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cArqSix := "SIX" + SM0->M0_CODIGO + "0"
			If !File(cArqSix+cExtArq)
				cArqSix := "SINDEX"
			Endif			
			lEmpOk := If(lEmpOk .And. MsFile(cArqSIX+cExtArq,,__LocalDriver),.t.,.f.)
			If !UpdVerTable(lEmpOk,cArqSix)
				Return
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Abre o SX1    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
            cArqSX1 := "SX1" + SM0->M0_CODIGO + "0"
            lEmpOk := If(lEmpOk .And. MsFile(cArqSX1+cExtArq,,__LocalDriver),.t.,.f.)
			If !UpdVerTable(lEmpOk,cArqSX1)
				Return
			EndIf
			            
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Abre o SX7    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			cArqSX7 := "SX7" + SM0->M0_CODIGO + "0"
			lEmpOk := If (lEmpOk .And. MsFile(cArqSX7+cExtArq,,__LocalDriver),.t.,.f.)          
			If !UpdVerTable(lEmpOk,cArqSX7)
				Return
			EndIf
			            
          //ÚÄÄÄÄÄÄÄÄÄÄÄ¿
          //³Abre o SX9 ³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÙ
			cArqSX9 := "SX9" + SM0->M0_CODIGO + "0"
			lEmpOk := If (lEmpOk .And. MsFile(cArqSX9+cExtArq,,__LocalDriver),.t.,.f.)   
			If !UpdVerTable(lEmpOk,cArqSX9)
				Return
			EndIf    

          //ÚÄÄÄÄÄÄÄÄÄÄÄ¿
          //³Abre o SXB ³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÙ
			cArqSXB := "SXB" + SM0->M0_CODIGO + "0"
			lEmpOk := If(lEmpOk .And. MsFile(cArqSXB+cExtArq,,__LocalDriver),.t.,.f.)   
			If !UpdVerTable(lEmpOk,cArqSXB)
				Return
			EndIf
							
			aAdd(aRecnoSM0,{ SM0->(RECNO()) , lEmpOk })
			aAdd(aSM0,SM0->M0_CODIGO)
			aAdd(aEmpr,{1,SM0->M0_CODIGO + "  " + SM0->M0_NOMECOM,Space(25)})
			dbSelectArea("SM0")
			dbSkip()
		End While
		
		nValMtr := 0
		nTotal  := ((Len(aRecnoSM0)*3) + 1)
		oMtrMsg:Set(0)
		ProcessMessages() 
				
		For nI := 1 To Len(aRecnoSM0)
			If aRecnoSM0[nI][2]
				dbSelectArea("SM0")
				dbSetOrder(1)
				dbGoTo(aRecnoSM0[nI][1])
				RpcSetType(3)
				MeterInc()
				
				RpcSetEnv(SM0->M0_CODIGO, If( lFWCodFil, FWCodFil(), SM0->M0_CODFIL ),,,cModulo)

				//Limpa a Array de Observacoes
				aObserv := {}
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se sera possivel fazer as alteracoes na Empresa³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lVerEmp := Eval(bVerEmp)
				lVerEmp := If(ValType(lVerEmp) != "L",.f.,lVerEmp)
				If !lVerEmp
					lEmpOk := .f.
					aRecnoSM0[nI][2] := .f.
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se foi incluida alguma observacao sobre o Erro ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

					cTextoI := ""
					cTextoF := ""
					For nX := 1 to Len(aObserv)
						If !aObserv[nX][2]
							cTextoI += aObserv[nX][1] + CRLF
						Else
							cTextoF += aObserv[nX][1] + CRLF
						EndIf
					Next nX

					aAdd(aSM0Erro,{SM0->M0_CODIGO,cTextoI + cTextoF}) 
				EndIf
				
				MeterInc()
				RpcClearEnv()
				MeterInc()
				If !( lOpen := MyOpenSm0Ex() )
					Exit 
				EndIf 
			Else
				MeterInc()
				MeterInc()
				MeterInc()			
			EndIf
		Next nI
		
		MeterInc()
		  oMtrMsg:Free()
		  oPnlMsg:Free()

		If lOpen

			aAdd(aItens,{6,"",{|| } })
			
			oPnlEmp := TPanel():New(01,01,,oDlg,,,,,,5,10,.F.,.F.)
				oPnlEmp:Align := CONTROL_ALIGN_ALLCLIENT
			oPnlMsg := TPanel():New(01,01,"  "+STR0009,oDlg,oFtArial10B,,,CLR_RED,RGB(221,221,221),5,10,.F.,.F.) // //"Concluído!"
				oPnlMsg:Align := CONTROL_ALIGN_BOTTOM
				oPnlMsg:nHeight := 30
				oSBtnFim := SButton():New(02,02,1,{||oDlg:End(), __Quit()},oPnlMsg,.T.,,)
				oSBtnFim:Align := CONTROL_ALIGN_RIGHT
				oPnlMsg:lVisible := .F.
			oPnlOp := TPanel():New(01,01,,oDlg,,,,,,5,10,.F.,.F.)
				oPnlOp:Align := CONTROL_ALIGN_BOTTOM
				oPnlOp:nHeight := oDlg:nHeight/2 - 20
			
			aStatus := {	{LoadBitmap(GetResources(),"br_cinza")		,Space(6)+STR0010},;	//"Em espera"
								{LoadBitmap(GetResources(),"br_amarelo")	,Space(6)+STR0011},;	//"Processando"
								{LoadBitmap(GetResources(),"br_verde")		,Space(6)+STR0012},;	//"Finalizado"
								{LoadBitmap(GetResources(),"br_cancel")	,Space(6)+STR0013},;	//"Com Erros"
								{LoadBitmap(GetResources(),"checked")		,Space(9)+STR0014},;	//"Processado"
								{LoadBitmap(GetResources(),"unchecked")	,Space(9)+STR0015}}	//"         Não Processado"
			Legenda(aStatus)
			
			oBrwEmp := TCBrowse():New(0,0,100,100,,,,oPnlEmp,,,,,,,,,,,,,,.T.,,,,.T.,)
				oBrwEmp:AddColumn(TCColumn():New(" ",{|| aStatus[aEmpr[oBrwEmp:nAt,1],1]},,,,,10,.T.,.F.,,,,,))
				oBrwEmp:AddColumn(TCColumn():New(STR0016,{|| aEmpr[oBrwEmp:nAt,2]},,,,,150,.F.,.F.,,,,,))  //"Empresa"
				oBrwEmp:AddColumn(TCColumn():New(STR0017,{|| aEmpr[oBrwEmp:nAt,3]},,,,,50,.F.,.F.,,,,,))  //"Registro de atualização"
				oBrwEmp:Align := CONTROL_ALIGN_ALLCLIENT
				oBrwEmp:lAutoEdit := .F.
				oBrwEmp:lReadOnly := .F.
				oBrwEmp:SetArray(aEmpr)
				oBrwEmp:bLine := {|| {aStatus[aEmpr[oBrwEmp:nAt,1],1],aEmpr[oBrwEmp:nAt,2]}}
				oBrwEmp:bLDblClick := {|| UpdVerLog(aEmpr[oBrwEmp:nAt,3],aRecnoSM0[oBrwEmp:nAt,1])}
				oBrwEmp:Refresh()
			oBrwOp := TCBrowse():New(0,0,100,100,,,,oPnlOp,,,,,,,,,,,,,,.T.,,,,.T.,)
				oBrwop:AddColumn(TCColumn():New(" ",{|| aStatus[aItens[oBrwOp:nAt,1],1]},,,,,15,.T.,.F.,,,,,))
				oBrwop:AddColumn(TCColumn():New(STR0018,{|| aItens[oBrwOp:nAt,2]},,,,,50,.F.,.F.,,,,,))  //"Operação"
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

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³While de todas as empresas do SIGAMAT³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			While (nI < Len(aRecnoSM0)) .And. lContinua
				nI++

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Altera focus da linha do TCBrowse da Empresa³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nI > 14
					oBrwEmp:nAt := nI+1
				EndIf
				
				SM0->(dbGoto(aRecnoSM0[nI][1]))
				
				cTextoE := CRLF + STR0016 + ": "+SM0->M0_CODIGO + " " + SM0->M0_NOMECOM + CRLF+ CRLF //"Empresa"
				cTextoE := STR0017 + " - " + Dtoc(Date()) + " - " + Time() + CRLF + cTextoE //"Registro de atualização"
				cTextoE += Replicate('-',61) + CRLF
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Se houver erros na empresa - Gera Log e vai para a proxima empresa  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !aRecnoSM0[nI][2]
					aEmpr[nI,1] := 4
					For nAtual := 1 To Len(aItens)
						aItens[nAtual,1] := 4
					Next
					oBrwOp:Refresh()
					oBrwEmp:Refresh()
					
					If (nX :=aSCAN(aSM0Log,{|x| x[1] == SM0->M0_CODIGO}) ) == 0	
						cSM0Erro:= ""
						cSM0Erro:= STR0082 + CRLF
						For nX := 1 to Len(aSM0Erro)
							If (aSM0Erro[nX][1] == SM0->M0_CODIGO) 
								cSM0Erro  += Space(6) + aSM0Erro[nX][2] + CRLF
							EndIf 
						Next nX

						cTexto := cTextoE + cSM0Erro
						cArq   := cPrograma + "_"+ SM0->M0_CODIGO + "_" + Dtos(Date()) + "_" + StrTran(Time(),":","") + ".LOG"
						__cFileLog := MemoWrite(cArq,cTexto)
						aAdd(aSM0Log,{SM0->M0_CODIGO,cArq})					
					Else
						cArq := aSM0Log[nX][2] 
					EndIf
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Altera focus da linha do TCBrowse da Empresa³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aEmpr[nI,3] := cArq
					If nI < 15
						oBrwEmp:GoDown()
					EndIf					
					Loop
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Limpa a Array de Observacoes ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aObserv := {}
				
				aEmpr[nI,1] := 2
				For nX := 1 To Len(aItens)
					aItens[nX,1] := 6
				Next nX
				
				oBrwOp:Refresh()
				oBrwEmp:Refresh()
				RpcSetType(3) 
				RpcSetEnv(SM0->M0_CODIGO, If( lFWCodFil, FWCodFil(), SM0->M0_CODFIL ),,,cModulo)

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Prepara variaveis para Atualizacao³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aItens := {}
				aAdd(aItens,{2,STR0065,{||} }) //"Validando informações para a atualização."
				oBrwOp:SetArray(aItens)
				oBrwOp:Refresh()				
				Eval(bPrepare)
				aItens[1,1] := 5
				oBrwOp:Refresh()
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Variavel para Atualizacao do Banco de Dados³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aArqUpd := {}
				//Verifica Tabela pelo aSX2
				For nX := 1 to Len(aSX2)
					aAdd(aArqUpd,aSX2[nX,1])
				Next nX
				//Verifica Tabela pelo aSX3
				For nX := 1 to Len(aSX3)
					If aSCAN(aArqUpd,{|x| (x) == aSX3[nX,1]}) == 0  
						aAdd(aArqUpd,aSX3[nX,1])
					EndIf
				Next nX
				//Verifica Tabela pelo aSX3Alter
				For nX := 1 to Len(aSx3Alter)
					If aSCAN(aArqUpd,{|x| (x) == aSx3Alter[nX,1]}) == 0  
						aAdd(aArqUpd,aSx3Alter[nX,1])
					EndIf
				Next nX
				
				aItens := {}
				If Len(aSX6) > 0
					aAdd(aItens,{6,STR0019,{|| UpdAtuSX6()} }) //"Verificando Parâmetros"
				EndIf
				If Len(aSXB) > 0
					aAdd(aItens,{6,STR0020,{|| UpdAtuSXB()} })	 //"Verificando Consultas"
				EndIf
				If Len(aSX7) > 0 .Or. Len(aSX7Alter) > 0
					aAdd(aItens,{6,STR0021,{|| UpdAtuSX7()} }) //"Verificando Gatilhos"
				EndIf
				If Len(aSX9) > 0
					aAdd(aItens,{6,STR0071,{|| UpdAtuSX9()} }) //"Verificando Relacionamentos"
				EndIf
				If Len(aSX2) > 0
					aAdd(aItens,{6,STR0022,{|| UpdAtuSX2()} }) //"Verificando Tabelas"
				EndIf
				If Len(aSX3) > 0 .OR. Len(aSX3Alter) > 0
					aAdd(aItens,{6,STR0024,{|| UpdAtuSX3()} }) //"Verificando dicionário de dados"
				EndIf
				If Len(aSIX) > 0
					aAdd(aItens,{6,STR0023,{|| UpdAtuSIX()} }) //"Verificando Índices"
				EndIf
				If Len(aArqUpd) > 0
					aAdd(aItens,{6,STR0025,{|| UpdApdTable(@oBrwOp)} }) //"Atualizando banco de dados. "
				EndIf
				If GetCBSource(bFinish) != "{||}" .Or. Len(aHelp) > 0 .Or. Len(aSXA) > 0
					aAdd(aItens,{6,STR0026,{|| UpdFinal()} }) //"Finalizando as atualizações"
				EndIf
				oBrwOp:SetArray(aItens)
				oBrwOp:Refresh()

				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Executa Itens da Array aItens ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nAtual := 1 To Len(aItens)
					If aEmpr[nI,1] != 4
						If lContinua
							aItens[nAtual,1] := 2 //Altera Status para 'Processando'
							oBrwOp:Refresh()
							
							lRet := Eval(aItens[nAtual,3]) //Executa Funcao
							
							If lRet
								aItens[nAtual,1] := 5 //Altera Status para 'Processado'
							Else
								aItens[nAtual,1] := 4 //Altera Status para 'Com Erros'
								aEmpr[nI,1] := 4
								oBrwEmp:Refresh()
							EndIf
							
							oBrwOp:Refresh()
						Else
							aItens[nAtual,1] := 4 //Altera Status para 'Com Erros'
							oBrwOp:Refresh()
						EndIf
					EndIf
				Next nAtual 
							
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Gera arquivo Log  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cTextoL := ""
				For nL := 1 to Len(aSX2Log)
					If nL == 1
						cTextoL += STR0027 + CRLF	 //"Alteração nas tabelas: "
					EndIf
					cTextoL += Space(4) + aSX2Log[nL,1] + aSX2Log[nL,2] + CRLF
					If aSCAN(aSX3Log,{|x| (x[1]) == aSX2Log[nL,1]}) > 0
						cTextoL += Space(6) + STR0028 //"Campos:"
						For nX := 1 to Len(aSX3Log)
							If aSX3Log[nX,1] == aSX2Log[nL,1]
								cTextoL += CRLF + Space(8) + aSX3Log[nX,2] 
							EndIf
						Next nX
						cTextoL += CRLF
					EndIf
					
					If aSCAN(aSIXLog,{|x| (x[1]) == aSX2Log[nL,1]}) > 0  
						cTextoL += CRLF + Space(6) + STR0029 + CRLF //"Índices na ordem:"
						For nX := 1 to Len(aSIXLog)
							If aSIXLog[nX,1] == aSX2Log[nL,1]
								cTextoL += Space(8) + aSIXLog[nX,2] + CRLF
							EndIf
						Next nX
					EndIf
					cTextoL += Space(45)+Replicate('-',20)
					cTextoL += CRLF
					cTextoL += CRLF
				Next nL
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Gera arquivo Log -Parametros ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Len(aSX6Log) > 0
					cTextoL += Replicate('-',61) + CRLF
					cTextoL += STR0030 + CRLF	 //"Parâmetros: "
					For nX := 1 to Len(aSX6Log)
						cTextoL += Space(6) + aSX6Log[nX] + CRLF
					Next nX
				EndIf 

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Gera arquivo Log - Consultas ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Len(aSXBLog) > 0
					cTextoL += Replicate('-',61) + CRLF
					cTextoL += STR0062 + CRLF	 //"Consultas: "
					For nX := 1 to Len(aSXBLog)
						cTextoL += Space(6) + aSXBLog[nX] + CRLF
					Next nX
				EndIf
				            
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Gera arquivo Log - Gatilhos  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Len(aSX7Log) > 0
					cTextoL += Replicate('-',61) + CRLF
					cTextoL += STR0058 + CRLF	 //"Gatilhos: "
					For nX := 1 to Len(aSX7Log)
						cTextoL += Space(6) + aSX7Log[nX] + CRLF
					Next nX
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Gera arquivo Log - Relacionamentos ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Len(aSX9Log) > 0
					cTextoL += Replicate('-',61) + CRLF
					cTextoL += STR0072 + CRLF //"Relacionamentos SX9"
					For nX := 1 to Len(aSX9Log)
						cTextoL += Space(6) + aSX9Log[nX] + CRLF
					Next nX
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Observacoes Finais - NGUpdObserv³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cTextoI := ""
				cTextoF := ""
				If Len(aObserv) > 0
					For nX := 1 to Len(aObserv)
						If !aObserv[nX][2]
							cTextoI += aObserv[nX][1] + CRLF
						Else
							cTextoF += aObserv[nX][1] + CRLF
						EndIf
					Next nX
				EndIf
				
				If (nX :=aSCAN(aSM0Log,{|x| x[1] == SM0->M0_CODIGO}) ) == 0
					cTexto := cTextoE + cTextoI + cTextoL + cTextoF
					cArq   := cPrograma + "_"+ SM0->M0_CODIGO + "_" + Dtos(Date()) + "_" + StrTran(Time(),":","") + ".LOG"
					__cFileLog := MemoWrite(cArq,cTexto)
					aAdd(aSM0Log,{SM0->M0_CODIGO,cArq})
				Else
					cArq := aSM0Log[nX][2]
				EndIf
				
				RpcClearEnv()
				If lOpen .And. aEmpr[nI,1] != 4
					aEmpr[nI,1] := 3
				Else
					aEmpr[nI,1] := 4
				Endif
				aEmpr[nI,3] := cArq
				oBrwEmp:Refresh()
				If lContinua
					lContinua := ( lOpen := MyOpenSm0Ex() )
				Endif

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Altera focus da linha do TCBrowse da Empresa³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				If nI < 15
					oBrwEmp:GoDown()
				EndIf
			Enddo
			oMeter:Free()
			oPnlOp:lVisible  := .F.
			oPnlMsg:lVisible := .T.
			oBrwEmp:GoTop()
			oBrwEmp:nAt := 1
			oBrwEmp:Refresh()			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Controle de Versao de Updates ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If FindFunction("NGGRAPLIC") .And. aSCAN(aRecnoSM0,{|x| x[2]}) > 0
				NGGRAPLIC(cPrograma,nVersao)
			Endif
		Endif
	Else  
		MeterInc()
		oPnlMsg := TPanel():New(01,01,"  "+STR0031,oDlg,oFtArial10B,,,CLR_RED,RGB(221,221,221),5,10,.F.,.F.) // //"Processo encerrado. Execute Update em modo Exclusivo!"
			oPnlMsg:Align := CONTROL_ALIGN_BOTTOM
			oPnlMsg:nHeight := 30
			oSBtnFim := SButton():New(02,02,1,{||oDlg:End(), __Quit()},oPnlMsg,.T.,,)
			oSBtnFim:Align := CONTROL_ALIGN_RIGHT
	Endif
	
	If lAutomatico
		oDlg:End()
	EndIf
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Legenda   ³ Autor ³Vitor Emanuel Batista  ³ Data ³25/02/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Cria a barra com o significado dos icones                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³NGCRIAUPD                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Legenda(aStatus)
	Local nG    := 0
	Local nH    := 0
	Local aPnls := {}
	Local oPnlLeg
	
	oPnlLeg := TPanel():New(00,00,,oDlg,,.T.,,,RGB(221,221,221),12,100,.F.,.F.)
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
±±³Funcao    ³UpdAtuHlp ³ Autor ³Vitor Emanuel Batista  ³ Data ³25/02/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Atualiza o help dos campos                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Variavel ³aHelp                                                       ³±±
±±³          ³     [x][1] - Campo a ser atualizado.                       ³±±
±±³          ³     [x][2] - Descricao do help.                            ³±±
±±³          ³     [x][2] - Help SX1 ?  (.T./.F.)       -Nao Obrigatorio  ³±±
±±³          ³     [x][2] - Idioma do Help. (P,E,S)     -Nao Obrigatorio  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³NGCRIAUPD                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdAtuHlp()
	Local nX
	
	NGTotalMeter(Len(aHelp) + 1)
		
	For nX := 1 to Len(aHelp)
		NgHelp(aHelp[nX][1],;
				 aHelp[nX][2],;
				 If(Len(aHelp[nX])<3,Nil,aHelp[nX][3]),;
				 If(Len(aHelp[nX])<4 .Or. aHelp[nX][4] == Nil .Or. Empty(aHelp[nX][4]),Nil,aHelp[nX][4]))
		NGSetMeter(nX)
	Next nX
	
	NGSetMeter(nX)
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UpdFinal ³ Autor ³Vitor Emanuel Batista  ³ Data ³25/02/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Faz alteracoes finais                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³NGCRIAUPD                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdFinal()
	Local lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza o help dos campos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	UpdAtuHlp()

	//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inclui SXA ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
	UpdAtuSXA()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Bloco de Codigo para alteracoes finais ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lRet := Eval(bFinish)
	lRet := If(ValType(lRet) = "L",lRet,.t.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Salva atualizacoes pendentes  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	dbCommitAll()
	
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UpdAtuSX2 ³ Autor ³Vitor Emanuel Batista  ³ Data ³25/02/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao de processamento da gravacao do SX2                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³NGCRIAUPD                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdAtuSX2()
	Local nI,nA
	Local cPath := ""
	
	dbSelectarea("SX2")
	dbSetOrder(1)
	If dbSeek("SRA")
		cPath := SX2->X2_PATH
	Endif
	
	aSX2Log := {}
	NGTotalMeter(Len(aSX2) + 1)
	
	For nI := 1 to Len(aSX2)
		dbSelectArea("SX2")
		dbSetOrder(1)
		If !dbSeek(aSX2[nI,1])
			RecLock("SX2",.T.)

			SX2->X2_CHAVE   := aSx2[nI,1]
			SX2->X2_PATH    := If(Empty(aSx2[nI,2]),cPath,aSx2[nI,2])
			SX2->X2_ARQUIVO := aSx2[nI,1]+SM0->M0_CODIGO+"0"
			SX2->X2_NOME    := aSx2[nI,3]
			SX2->X2_NOMESPA := aSx2[nI,4]
			SX2->X2_NOMEENG := aSx2[nI,5]
			SX2->X2_MODO    := aSx2[nI,6]
			SX2->X2_DELET   := 0
			SX2->X2_PYME    := "N"
			
			If !Empty(aSx2[nI,7])
				SX2->X2_UNICO := aSx2[nI,7]
			Endif
			If FieldPos('X2_MODULO') > 0
				SX2->X2_MODULO := nCodMod
			EndIf
			//Se existir o modo de Unidade no sigamat
			If FieldPos('X2_MODOUN') > 0
				If Len(aSx2[nI]) > 7
					SX2->X2_MODOUN := If(aSx2[nI,8] != Nil,If(!Empty(aSx2[nI,8]),aSx2[nI,8],"E"),"E")
				Else
					SX2->X2_MODOUN := "E"
				Endif
			EndIf
			//Se existir o modo de Empresa no sigamat
			If FieldPos('X2_MODOEMP') > 0
				If Len(aSx2[nI]) > 8
					SX2->X2_MODOEMP := If(aSx2[nI,9] != Nil,If(!Empty(aSx2[nI,9]),aSx2[nI,9],"E"),"E")
				Else
					SX2->X2_MODOEMP := "E"
				Endif
			EndIf
			MsUnLock()
			aAdd(aSX2Log,{aSX2[nI,1]," ("+AllTrim(Capital(&cX2Nome))+STR0032}) //") - Tabela Criada"
		Else
			If Len(aSx2[nI]) >= 7 .And. (aSx2[nI,7] != Nil) .And. AllTrim(SX2->X2_UNICO) <> AllTrim(aSx2[nI,7])
				RecLock("SX2",.F.)
				SX2->X2_UNICO := aSx2[nI,7]
				MsUnLock()
				aAdd(aSX2Log,{aSX2[nI,1]," ("+AllTrim(Capital(&cX2Nome))+STR0033}) //") - Teve sua Chave Única alterada"
			Else
				aAdd(aSX2Log,{aSX2[nI,1]," ("+AllTrim(Capital(&cX2Nome))+")" })
			EndIf
		Endif
	Next nI
	
	NGSetMeter(nI)	
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UpdAtuSIX ³ Autor ³Vitor Emanuel Batista  ³ Data ³25/02/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao de processamento da gravacao do SIX                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³NGCRIAUPD                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdAtuSIX()
	Local nX, lDelInd   := .F.
    
	aSIXLog := {}
	NGTotalMeter(Len(aSIX) + 1)

	dbSelectArea("SX2")
	dbSetOrder(1)

	For nX := 1 to Len(aSIX)

		dbSelectArea("SIX")
		dbSetOrder(1)
		If !dbSeek(aSix[nX,1]+aSix[nX,2]) .OR. (File("SINDEX"+cExtArq) .AND. aScan(aSIXOLD,{|x| x[1]+x[2] == aSix[nX,3]+"I"}) > 0)
			If !dbSeek(aSix[nX,1]+aSix[nX,2])
				RecLock("SIX",.T.)
				SIX->INDICE 		:= aSix[nX,1]
				SIX->ORDEM			:= aSix[nX,2]
				SIX->CHAVE			:= aSix[nX,3]
				SIX->DESCRICAO		:= aSix[nX,4]
				SIX->DESCSPA		:= aSix[nX,5]
				SIX->DESCENG		:= aSix[nX,6]
				SIX->PROPRI			:= aSix[nX,7]
				SIX->SHOWPESQ		:= aSix[nX,8]
				SIX->NICKNAME		:= If(Len(aSix[nX]) > 8 .And. aSIX[nX][9] <>  NIL ,aSix[nX,9]," ")
				MsUnlock()
				lDelInd := .f.
				aAdd(aSIXOLD,{aSix[nX,3],"I"})
			Endif
			aAdd(aSIXLog,{aSix[nX,1],aSix[nX,2] + " (" + AllTrim(aSix[nX,4])+")" + STR0034}) //" - Criado"
		Else
			aAdd(aSIXLog,{aSix[nX,1],aSix[nX,2] + " (" + AllTrim(aSix[nX,4])+")" + STR0035}) //" - Já existente"
			If Alltrim(SIX->CHAVE) <> Alltrim(aSix[nX,3]) .OR. (File("SINDEX"+cExtArq) .AND. aScan(aSIXOLD,{|x| x[1]+x[2] == aSix[nX,3]+"A"}) > 0)
				If Alltrim(SIX->CHAVE) <> Alltrim(aSix[nX,3])
					RecLock("SIX",.f.)
					SIX->CHAVE	:= aSix[nX,3]
					MsUnlock()
					lDelInd := .t.
					aAdd(aSIXOLD,{aSix[nX,3],"A"})
				Endif
				aSIXLog[Len(aSIXLog),2] := aSix[nX,2] + " (" + AllTrim(aSix[nX,4])+")" + STR0036 + aSix[nX,2] //" - Alterado Chave da Ordem "
			Endif
			If aSix[nX,4] != Nil .And. aSix[nX,5] != Nil .And. aSix[nX,6] != Nil .And. ;
				!Empty(aSix[nX,4]) .And. !Empty(aSix[nX,5]) .And. !Empty(aSix[nX,6])
				RecLock("SIX",.f.)
				SIX->DESCRICAO	:= aSix[nX,4]
				SIX->DESCSPA	:= aSix[nX,5]
				SIX->DESCENG	:= aSix[nX,6]
				MsUnlock()				
			EndIf
		EndIf
		
		//Quando ha alteracao de um indice que ja existe no banco, eh deletado
		If lDelInd
			TcInternal(60,RetFullName(aSix[nX,1]) + "|" + RetFullName(aSix[nX,1]) + aSix[nX,2])
		Endif
		
		NGSetMeter(nX)
	Next nX
	NGSetMeter(nX)
Return .t.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UpdAtuSX3 ³ Autor ³Vitor Emanuel Batista  ³ Data ³25/02/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao de processamento da gravacao do SX3                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³NGCRIAUPD                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdAtuSX3()
	Local nX, nY
	Local cOrdem  := ""
	Local cGRPSXG := ""
	Local nSizeFil
	
	aSX3Log := {}
	NGTotalMeter(Len(aSX3) + Len(aSX3Alter) + 1)

	For nX := 1 to Len(aSX3)

		//Grupo de Campo SXG
		If Len(aSX3[nX]) > 34
			cGRPSXG := aSX3[nX,34]
		EndIf
		
		//Verifica campo Filial e indica X3_TAMANHO e X3_DECIMAL
		If "_FILIAL" $ aSX3[nX,03] .Or. cGRPSXG == "033"
			nSizeFil := If(lFWCodFil,FWSizeFilial(),2)
			aSX3[nX,05] := nSizeFil
			aSX3[nX,06] := 0
			cGRPSXG := "033"
		EndIf
      
		aSX3[nX,3] := aSX3[nX,3] + Space(Len(SX3->X3_CAMPO) - Len(aSX3[nX,3]))
		dbSelectArea("SX3")
		dbSetOrder(2)
		lExistSX3 := dbSeek(aSX3[nX,3])
		
		If lExistSX3
			aAdd(aSX3Log,{aSX3[nX,1],aSX3[nX,3] + STR0056}) //" - Campo já criado"
			If AllTrim(SX3->X3_VALID) <> AllTrim(aSX3[nX,14])     
				aSX3Log[Len(aSX3Log),2] := aSX3[nX,3] + STR0038 //" - Alterado validação"
			EndIf
			If AllTrim(SX3->X3_F3) <> AllTrim(aSX3[nX,17])
				aSX3Log[Len(aSX3Log),2] := aSX3[nX,3] + STR0039 //" - Alterado F3 do campo "
			EndIf
			If (SX3->X3_TAMANHO <> aSX3[nX,05]) .Or. (SX3->X3_DECIMAL <> aSX3[nX,06])
				aSX3Log[Len(aSX3Log),2] := aSX3[nX,3] + STR0040 //" - Alterado tamanho do campo "
			EndIf
			If AllTrim(SX3->X3_TITULO) <> AllTrim(aSX3[nX,7])
				aSX3Log[Len(aSX3Log),2] := aSX3[nX,3] + STR0078 //" - Alterado Titulo do campo "
			EndIf 
			If AllTrim(SX3->X3_USADO) <> AllTrim(aSX3[nX,15])
				aSX3Log[Len(aSX3Log),2] := aSX3[nX,3] + STR0080 //" - Alterado Usado do campo "
			EndIf
			cOrdem := If(Empty(aSX3[nX,02]),SX3->X3_ORDEM,aSX3[nX,02])
		Else
			//Incrementa o X3_ORDEM automaticamente
			cOrdem := If(Empty(aSX3[nX,02]),NGSX3PROXORD(aSX3[nX,01]),aSX3[nX,02])
			cOrdem := If(Empty(cOrdem),'01',cOrdem)			
			aAdd(aSX3Log,{aSX3[nX,1],aSX3[nX,3] + STR0037}) //" - Campo criado"
		EndIf
				
		RecLock("SX3",!lExistSX3)
		SX3->X3_ARQUIVO   := aSX3[nX,01]
		SX3->X3_ORDEM     := cOrdem
		SX3->X3_CAMPO     := aSX3[nX,03]
		SX3->X3_TIPO      := aSX3[nX,04]
		SX3->X3_TAMANHO   := aSX3[nX,05]
		SX3->X3_DECIMAL   := aSX3[nX,06]
		SX3->X3_TITULO    := aSX3[nX,07]
		SX3->X3_TITSPA    := If(Empty(aSX3[nX,08]),aSX3[nX,07],aSX3[nX,08])
		SX3->X3_TITENG    := If(Empty(aSX3[nX,09]),aSX3[nX,07],aSX3[nX,09])
		SX3->X3_DESCRIC   := aSX3[nX,10]
		SX3->X3_DESCSPA   := If(Empty(aSX3[nX,11]),aSX3[nX,10],aSX3[nX,11])
		SX3->X3_DESCENG   := If(Empty(aSX3[nX,12]),aSX3[nX,10],aSX3[nX,12])
		SX3->X3_PICTURE   := aSX3[nX,13]
		SX3->X3_VALID     := aSX3[nX,14]
		SX3->X3_USADO     := aSX3[nX,15]
		SX3->X3_RELACAO   := aSX3[nX,16]
		SX3->X3_F3        := aSX3[nX,17]
		SX3->X3_NIVEL     := aSX3[nX,18]
		SX3->X3_RESERV    := aSX3[nX,19]
		SX3->X3_CHECK     := aSX3[nX,20]
		SX3->X3_TRIGGER   := aSX3[nX,21]
		SX3->X3_PROPRI    := aSX3[nX,22]
		SX3->X3_BROWSE    := aSX3[nX,23]
		SX3->X3_VISUAL    := aSX3[nX,24]
		SX3->X3_CONTEXT   := aSX3[nX,25]
		SX3->X3_OBRIGAT   := aSX3[nX,26]
		SX3->X3_VLDUSER   := If(Len(aSX3[nX]) >= 27,aSX3[nX,27],'')
		SX3->X3_CBOX      := If(Len(aSX3[nX]) >= 28,aSX3[nX,28],'')
		SX3->X3_CBOXSPA   := If(Len(aSX3[nX]) >= 29,aSX3[nX,29],'')
		SX3->X3_CBOXENG   := If(Len(aSX3[nX]) >= 30,aSX3[nX,30],'')
		SX3->X3_PICTVAR   := If(Len(aSX3[nX]) >= 31,aSX3[nX,31],'')
		SX3->X3_WHEN      := If(Len(aSX3[nX]) >= 32,aSX3[nX,32],'')
		SX3->X3_INIBRW    := If(Len(aSX3[nX]) >= 33,aSX3[nX,33],'')
		SX3->X3_GRPSXG    := cGRPSXG
		SX3->X3_FOLDER    := If(Len(aSX3[nX]) >= 35,aSX3[nX,35],'')
		SX3->X3_PYME      := If(Len(aSX3[nX]) >= 36,aSX3[nX,36],'')
		SX3->X3_CONDSQL   := If(Len(aSX3[nX]) >= 37,aSX3[nX,37],'')
		SX3->X3_CHKSQL    := If(Len(aSX3[nX]) >= 38,aSX3[nX,38],'')
		If FieldPos('X3_IDXSRV') > 0
			SX3->X3_IDXSRV    := "N"
		EndIf
		If FieldPos('X3_IDXFLD') > 0
			SX3->X3_IDXFLD    := "N"
		EndIf
		If FieldPos('X3_ORTOGRA') > 0
			SX3->X3_ORTOGRA   := "N"
		EndIf
		MsUnlock("SX3")

		NGSetMeter(nX)
	Next nX
	
	//Alterando campos especificos
	For nY := 1 To Len(aSx3Alter)
		dbSelectArea("SX3")
		dbSetOrder(2)
		If dbSeek(aSx3Alter[nY,2],.F.)
			
			If (AllTrim(aSx3Alter[nY,3]) == "X3_TAMANHO" .AND. SX3->X3_TAMANHO <> aSx3Alter[nY,04]) .OR.;
				(AllTrim(aSx3Alter[nY,3]) == "X3_DECIMAL" .AND. SX3->X3_DECIMAL <> aSx3Alter[nY,04])
				aAdd(aSX3Log,{aSx3Alter[nY,1],aSx3Alter[nY,2]+STR0040}) //" - Alterado tamanho do campo "
			ElseIf aSx3Alter[nY,3] $ "X3_TAMANHO/X3_DECIMAL"
				aAdd(aSX3Log,{aSx3Alter[nY,1],aSx3Alter[nY,2]+STR0076}) //" - Tamanho do campo já alterado"
			EndIf
			
			If (AllTrim(aSx3Alter[nY,3]) == "X3_PICTURE" .AND. SX3->X3_PICTURE <> aSx3Alter[nY,04])
				aAdd(aSX3Log,{aSx3Alter[nY,1],aSx3Alter[nY,2]+STR0069}) //" - Alterado formato do campo "
			EndIf
			
			If AllTrim(aSx3Alter[nY,3]) == "X3_VALID" 
				If AllTrim(SX3->X3_VALID) <> AllTrim(aSx3Alter[nY,04])
					aAdd(aSX3Log,{aSx3Alter[nY,1],aSx3Alter[nY,2]+STR0038}) //" - Alterado validação"
				Else
					aAdd(aSX3Log,{aSx3Alter[nY,1],aSx3Alter[nY,2]+" - Validação já alterada."})
				EndIf
			EndIf

			If AllTrim(aSx3Alter[nY,3]) == "X3_ORDEM" 
				If SX3->X3_ORDEM <> aSx3Alter[nY,04]
					aAdd(aSX3Log,{aSx3Alter[nY,1],aSx3Alter[nY,2]+" - Alterado Ordem do campo."})
				Else
					aAdd(aSX3Log,{aSx3Alter[nY,1],aSx3Alter[nY,2]+" - Já alterado Ordem do campo."})
				EndIf
			EndIf
			
			If AllTrim(aSx3Alter[nY,3]) == "X3_F3" .And. AllTrim(SX3->X3_F3) <> AllTrim(aSx3Alter[nY,04])
				aAdd(aSX3Log,{aSx3Alter[nY,1],aSx3Alter[nY,2]+" - Alterado consulta F3."})
			EndIf
			If AllTrim(aSx3Alter[nY,3]) == "X3_TITULO" 
				If AllTrim(SX3->X3_TITULO) <> AllTrim(aSx3Alter[nY,04])
					aAdd(aSX3Log,{aSx3Alter[nY,1],aSx3Alter[nY,2]+STR0078})//" - Alterado Titulo do campo " 
				Else
					aAdd(aSX3Log,{aSx3Alter[nY,1],aSx3Alter[nY,2]+STR0079})//" - Já alterado Titulo do campo."
				Endif
			EndIf 
			If AllTrim(aSx3Alter[nY,3]) == "X3_USADO" 
				If AllTrim(SX3->X3_USADO) <> AllTrim(aSx3Alter[nY,04])
					aAdd(aSX3Log,{aSx3Alter[nY,1],aSx3Alter[nY,2]+STR0080})//" - Alterado Usado do campo "
				Else 
					aAdd(aSX3Log,{aSx3Alter[nY,1],aSx3Alter[nY,2]+STR0081})//" - Já alterado Usado do campo."				
				EndIf
			EndIf
			
			cCpoAlter := "SX3->"+aSx3Alter[nY,3]
			RecLock("SX3",.F.)
			&(cCpoAlter) := aSx3Alter[nY,4]
			MsUnlock()
		EndIf
		NGSetMeter(nX + nY)
	Next nX                
	
	NGSetMeter(nX + nX)	
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UpdAtuSX6 ³ Autor ³Vitor Emanuel Batista  ³ Data ³25/02/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao de processamento da gravacao do SX6                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³NGCRIAUPD                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdAtuSX6()
	Local x
	Local nSizeFil := If(FindFunction("FWSizeFilial"),FWSizeFilial(),Len(xFilial("SX6")))

	aSX6Log := {}
	NGTotalMeter(Len(aSX6) + 1)

	For x := 1 To Len(aSX6)
		If !NGIFDICIONA("SX6",Space(nSizeFil)+aSX6[x,1],1)
			RecLock("SX6",.T.)
			SX6->X6_Fil     := Space(nSizeFil)
			SX6->X6_VAR     := aSX6[x,1]
			SX6->X6_TIPO    := aSX6[x,2]
			SX6->X6_DESCRIC := aSX6[x,3]
			SX6->X6_DSCSPA  := If(aSX6[x,4] <> Nil .Or. Empty(aSX6[x,4]),;
			                            aSX6[x,3],aSX6[x,4])
			SX6->X6_DSCENG  := If(aSX6[x,5] <> Nil .Or. Empty(aSX6[x,5]),;
			                            aSX6[x,3],aSX6[x,5])
			If aSX6[x,6] <> Nil
				SX6->X6_DESC1 := aSX6[x,6]
			Endif
			SX6->X6_DSCSPA1 := If(aSX6[x,7] = Nil .Or. Empty(aSX6[x,7]),SX6->X6_DESC1,aSX6[x,7])
			SX6->X6_DSCENG1 := If(aSX6[x,8] = Nil .Or. Empty(aSX6[x,8]),SX6->X6_DESC1,aSX6[x,8])
			If aSX6[x,9] <> Nil
				SX6->X6_DESC2 := aSX6[x,9]
			Endif
			SX6->X6_DSCSPA2 := If(aSX6[x,10] = Nil .Or. Empty(aSX6[x,10]),SX6->X6_DESC2,aSX6[x,10])
			SX6->X6_DSCENG2 := If(aSX6[x,11] = Nil .Or. Empty(aSX6[x,11]),SX6->X6_DESC2,aSX6[x,11])
			SX6->X6_CONTEUD := aSX6[x,12]
			SX6->X6_CONTSPA := If(aSX6[x,13] = Nil .Or. Empty(aSX6[x,13]),SX6->X6_CONTEUD,aSX6[x,13])
			SX6->X6_CONTENG := If(aSX6[x,14] = Nil .Or. Empty(aSX6[x,14]),SX6->X6_CONTEUD,aSX6[x,14])
			SX6->X6_PROPRI  := If(aSX6[x,15] = Nil .Or. Empty(aSX6[x,15]),"S",aSX6[x,15])
			SX6->X6_PYME    := 'N'
			SX6->X6_VALID   := If(Len(aSX6[x]) > 15 .And. aSX6[x,16] <>  NIL ,aSX6[x,16]," ")
			SX6->(MSUNLOCK())
			aAdd(aSX6Log,STR0041 + SX6->X6_VAR) //"Criado Parâmetro "
		Else
			aAdd(aSX6Log,STR0042 + SX6->X6_VAR) //"Já existe Parâmetro "
		Endif
		NGSetMeter(x)
	Next x
	NGSetMeter(x)
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UpdAtuSX7 ³ Autor ³Vitor Emanuel Batista  ³ Data ³27/02/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao de processamento da gravacao do SX7                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³NGCRIAUPD                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdAtuSX7()
	Local nX, nY
 	Local nX7Campo  := Len(SX7->X7_CAMPO)
 	Local nX7SEQUENC:= Len(SX7->X7_SEQUENC)
	aSX7Log := {}

	NGTotalMeter(Len(aSX7) + Len(aSX7Alter) + 1)

	For nX := 1 To Len(aSX7)
	
		dbSelectArea("SX7")
		dbSetOrder(1)
		If !Empty(aSX7[nX][1])

			//Ajusta tamanho dos valores
			aSX7[nX,1] := AllTrim(aSX7[nX][1])+Space(nX7Campo - Len(AllTrim(aSX7[nX][1])))
			aSX7[nX,2] := StrZero(Val(aSX7[nX,2]),nX7SEQUENC)
			
			If !dbSeek(aSX7[nX,1]+aSX7[nX,2])	
				RecLock("SX7",.T.)
				SX7->X7_CAMPO   := aSx7[nX,1]
				SX7->X7_SEQUENC := aSx7[nX,2]
				SX7->X7_REGRA   := aSx7[nX,3]
				SX7->X7_CDOMIN  := aSx7[nX,4]
				SX7->X7_TIPO    := aSx7[nX,5]
				SX7->X7_SEEK    := aSx7[nX,6]
				SX7->X7_ALIAS   := aSx7[nX,7]
				SX7->X7_ORDEM   := aSx7[nX,8]
				SX7->X7_CHAVE   := aSx7[nX,9]
				SX7->X7_CONDIC  := aSx7[nX,10]
				SX7->X7_PROPRI  := aSx7[nX,11]
				MsUnLock("SX7")
				aAdd(aSX7Log,STR0057 + SX7->X7_CAMPO) //"Criado Gatilho para campo "
			Else
				aAdd(aSX7Log,STR0059 + SX7->X7_CAMPO) //"Já criado Gatilho para campo "
			EndIf				
		EndIf
		NGSetMeter(nX)
	Next nX
	
	//Alterando campos especificos
	For nY := 1 To Len(aSx7Alter)
		dbSelectArea("SX7")
		dbSetOrder(1)
		If dbSeek(aSx7Alter[nY,1]+aSx7Alter[nY,2])
			cCpoAlter := "SX7->"+aSx7Alter[nY,3]
			RecLock("SX7",.F.)
			&(cCpoAlter) := aSx7Alter[nY,4]
			MsUnlock()
			aAdd(aSX7Log,"Alterado gatilho do campo " + SX7->X7_CAMPO)
		EndIf
		NGSetMeter(nX + nY)
	Next nY
	
	NGSetMeter(nX + nY)
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UpdAtuSX9 ³ Autor ³Vitor Emanuel Batista  ³ Data ³25/06/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao de processamento da gravacao do SX9                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³NGCRIAUPD                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdAtuSX9()
	Local i
	Local cIdent
	Local lGrava := .T.
	
	aSX9Log := {}

	NGTotalMeter(Len(aSX9) + 1)

	For i := 1 To Len(aSX9)
		
		lGrava := .T.
		dbSelectArea("SX9")
		dbsetOrder(2)
		If dbSeek(aSX9[i,3]+aSX9[i,1])
			While !Eof() .And. aSX9[i,3] == SX9->X9_CDOM .And. aSX9[i,1] == SX9->X9_DOM
				If AllTrim(SX9->X9_EXPDOM) == aSX9[i,4] .And. AllTrim(SX9->X9_EXPCDOM) == aSX9[i,5]
					lGrava := .F.
					Exit
				EndIf
				dbSelectArea("SX9")
				dbSkip()
			EndDo
		EndIf
		
		If lGrava
			cIdent := If(Empty(aSX9[i,2]),NGPROXSX9(aSX9[i,1]),aSX9[i,2])
			cIdent := If(Empty(cIdent),'001',cIdent)
		   RecLock("SX9",.T.)
		   SX9->X9_DOM      := aSX9[i,1]
		   SX9->X9_IDENT    := cIdent
		   SX9->X9_CDOM     := aSX9[i,3]
		   SX9->X9_EXPDOM   := aSX9[i,4]
		   SX9->X9_EXPCDOM  := aSX9[i,5]
		   SX9->X9_PROPRI   := aSX9[i,6]
		   SX9->X9_LIGDOM   := aSX9[i,7]
		   SX9->X9_LIGCDOM  := aSX9[i,8]
		   SX9->X9_CONDSQL  := aSX9[i,9]
		   SX9->X9_USEFIL   := aSX9[i,10]
		   SX9->X9_ENABLE   := aSX9[i,11]
		   MsUnlock("SX9")
			aAdd(aSX9Log,STR0073 + SX9->X9_DOM + STR0074 + SX9->X9_CDOM) //"Criado relacionamento "##" com "
		Else
			aAdd(aSX9Log,STR0075 + SX9->X9_DOM + STR0074 + SX9->X9_CDOM) //"Já criado relacionamento "##" com "
		EndIf
		NGSetMeter(i)
	Next i          
	NGSetMeter(i)
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UpdAtuSXA ³ Autor ³Vitor Emanuel Batista  ³ Data ³17/11/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao de processamento da gravacao do SXA                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³NGCRIAUPD                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdAtuSXA()
	Local i

	NGTotalMeter(Len(aSXA) + 1)

	For i := 1 To Len(aSXA)
		dbSelectArea("SXA")
		dbsetOrder(1)
		If !DbSeek(aSXA[i,1]+aSXA[i,2])
					
		   RecLock("SXA",.T.)
			SXA->XA_ALIAS   := aSXA[i,1]
			SXA->XA_ORDEM   := aSXA[i,2]
			SXA->XA_DESCRIC := aSXA[i,3]
			SXA->XA_DESCSPA := aSXA[i,4]
			SXA->XA_DESCENG := aSXA[i,5]
			SXA->XA_PROPRI  := aSXA[i,6]
		   MsUnlock("SXA")
		EndIf
		NGSetMeter(i)
	Next i          
	NGSetMeter(i)
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UpdAtuSXB ³ Autor ³Vitor Emanuel Batista  ³ Data ³06/05/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao de processamento da gravacao do SXB                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³NGCRIAUPD                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdAtuSXB()
	Local i
	Local aSXBOld := {}

	aSXBLog := {}

	NGTotalMeter(Len(aSXB) + 1)

	For i := 1 To Len(aSXB)
		//Ajusta tamanho de acordo com XB_ALIAS
		aSXB[I,1] := AllTrim(aSXB[I,1]) + Space(Len(SXB->XB_ALIAS) - Len(AllTrim(aSXB[I,1])))
		
		dbSelectArea("SXB")
		dbSetOrder(1)
		If !dbSeek(aSXB[I,1]+aSXB[I,2]+aSXB[I,3]+aSXB[I,4])
			RecLock("SXB",.T.)
			SXB->XB_ALIAS   := aSXB[I,1]
			SXB->XB_TIPO    := aSXB[I,2]
			SXB->XB_SEQ     := aSXB[I,3]
			SXB->XB_COLUNA  := aSXB[I,4]
			SXB->XB_DESCRI  := aSXB[I,5]
			SXB->XB_DESCSPA := aSXB[I,6]
			SXB->XB_DESCENG := aSXB[I,7]
			SXB->XB_CONTEM  := aSXB[I,8]
			dbCommit()        
			MsUnLock("SXB")
			If aScan(aSXBOld,{|x| x == aSXB[I,1]}) == 0
				aAdd(aSXBLog,STR0060 + SXB->XB_ALIAS) //"Criada consulta  "
				aAdd(aSXBOld,aSXB[I,1])
			EndIf
		Else
			If aScan(aSXBOld,{|x| x == aSXB[I,1]}) == 0
				aAdd(aSXBLog,STR0061 + SXB->XB_ALIAS) //"Já criada consulta "
				aAdd(aSXBOld,aSXB[I,1])
			EndIf
		EndIf
		NGSetMeter(i)
	Next i          
	NGSetMeter(i)

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UpdApdTable³ Autor ³Vitor Emanuel Batista ³ Data ³26/02/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Faz BackUp, e cria nova tabela atualizada                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³NGCRIAUPD                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdApdTable(oBrwOp)
	Local nX   := 1
	Local lAbriu, lRet := .t.
	Local cArqIni 	 := ""
	Local cArqPath  := ""
	Local cArqBkp   := ""
	Local cArquivo  := ""
	Local aItensOld := aClone(oBrwOp:AARRAY)
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Destrava todos os registros ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsUnlockAll()
	
	nRecnoSM0 := SM0->(RECNO())

	NGTotalMeter(Len(aArqUpd) + 1)

	lOpen := .T.
	cErro := ""
	__SetX31Mode(.F.)
	For nX := 1 to Len(aArqUpd)
		cAliasAlt := aArqUpd[nX]
		
		dbSelectArea("SX2")
		dbSetOrder(1)
		If dbSeek(cAliasAlt)
			cArqNom     := AllTrim(Capital(&(cX2Nome)))
			cArqIni     := AllTrim(SX2->X2_ARQUIVO)
			cArqPath 	:= AllTrim(SX2->X2_PATH)
			cArquivo 	:= RetArq(__cRDD,cArqPath+cArqIni,.T.)
		Endif

		//Localiza a linha em que esta o processo de atualizacao das tabelas
		If (nA := aSCAN(aItensOld,{|x| x[1] == 2 })) > 0  
			aItens   := aClone(aItensOld)
			aItens[nA,2] += STR0043 + cAliasAlt + " (" + cArqNom + ")" //" Tabela: "
			oBrwOp:SetArray(aItens)
			oBrwOp:Refresh()
		EndIf
         
		//Fecha a tabela se estiver sendo utilizada
		lAbriu := .F.
		If Select(cAliasAlt) > 0
			lAbriu := .T.
			dbSelecTArea(aArqUpd[nx])
			dbCloseArea()
		EndIf
		
		//TcAlter(cArqIni , aStruAtual, aStruNova ) 
		X31UpdTable(aArqUpd[nX])
		If __GetX31Error()
			NGUpdObserv(STR0067 + cArqIni + CRLF + ; //"Não foi possível atualizar no banco de dados tabela "
							STR0068 + CRLF,.f.) //"Favor atualizar tabela manualmente."
			lRet := .f.
		ElseIf !lAbriu
			dbSelectArea(aArqUpd[nx])
			dbCloseArea()
		EndIf

		If nA > 0
			oBrwOp:SetArray(aClone(aItensOld))
			oBrwOp:Refresh()
		EndIf
		
		NGSetMeter(nX)			
	Next nX
	
	NGSetMeter(nX)
Return lRet
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MyOpenSM0Ex³ Autor ³Vitor Emanuel Batista ³ Data ³25/02/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³NGCRIAUPD                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MyOpenSM0Ex()
	Local lOpen := .T. 
	Local nLoop := 0 

	If Empty( Select( "SM0" ) )
		lOpen := .F. 
		For nLoop := 1 To 20
			dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 
			If !Empty( Select( "SM0" ) )
				lOpen := .T.
				If !File("SIGAMAT.IND")
					INDEX ON M0_CODIGO+M0_CODFIL TO SIGAMAT.IND
				Else
					MsOpenIdx("SIGAMAT.IND",'M0_CODIGO+M0_CODFIL',.T.,,,"SIGAMAT.IND")
					dbSetIndex("SIGAMAT.IND")
				EndIf
				Exit	
			EndIf
			Sleep( 500 )  
		Next nLoop 
		If !lOpen
			Aviso( STR0044, STR0045, { "Ok" }, 1 )  //"Atenção"###"Impossível abrir a tabela de empresas de forma exclusiva !"
		EndIf
	EndIf
Return(lOpen)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³   MtrInc  ³ Autor ³Vitor Emanuel Batista ³ Data ³25/02/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Incrementa a regua de processo                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³NGCRIAUPD                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MeterInc()
	nValMtr++
	nValMtr := Min(nValMtr,nTotal)
	oMtrMsg:Set((nValMtr * nBaseMtr) / nTotal)
	ProcessMessages()   
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UpdVerTable³ Autor ³Vitor Emanuel Batista ³ Data ³26/02/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Verifica se deseja continuar processo se houver problemas  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³NGCRIAUPD                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdVerTable(lContinua,cTable)
 
	If !lContinua .And. !lShowErr .And. !(cTable $ cTableErr)
		lShowErr  := .t.
		cTableErr += cTable+"/"
		
		If !lAutomatico .And. Aviso( STR0044, STR0046+cTable+STR0047, { STR0048,STR0049 }, 1 ) == 2 //"Atenção" ## "Impossível abrir arquivo "###". Deseja continuar o update nas demais empresas?"###"Sim"###"Não"
			MeterInc()
			oPnlMsg := TPanel():New(01,01,"  "+STR0050+cTable,oDlg,oFtArial10B,,,CLR_RED,RGB(221,221,221),5,10,.F.,.F.) // //"Processo encerrado. Problema com arquivo "
				oPnlMsg:Align := CONTROL_ALIGN_BOTTOM
				oPnlMsg:nHeight := 30
				oSBtnFim := SButton():New(02,02,1,{||oDlg:End(),__Quit()},oPnlMsg,.T.,,)
				oSBtnFim:Align := CONTROL_ALIGN_RIGHT
				Return .F.
		Else
			aAdd(aSM0Erro,{SM0->M0_CODIGO,STR0051 + cTable}) //"Problema com arquivo "
		EndIf
	EndIf	
Return .t.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UpdVerLog ³ Autor ³Vitor Emanuel Batista  ³ Data ³25/02/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Exibe o arquivo de log da atualizacao                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³NGCRIAUPD                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdVerLog(cArq,nRecno)

	Local cTexto := ""
	Local oFont, oDlgl
	Local cMask  := STR0052 //"Arquivos Texto (*.TXT) |*.txt|"
	
	Private aLog   := Array(1)
		
	If !Empty(cArq)
		cTexto := MemoRead(AllTrim(cArq)) 
		aLog[1] := {cTexto}
		cLog := STR0053 //"Atualizacao de Dados"
		DEFINE FONT oFont NAME "Courier New" SIZE 5,0
		DEFINE MSDIALOG oDlgl TITLE STR0054 From 3,0 to 340,417 COLOR CLR_BLACK,CLR_WHITE PIXEL //"Processo concluído"
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlgl PIXEL
				oMemo:bRClicked := {||AllwaysTrue()}
				oMemo:oFont := oFont
				oMemo:lReadOnly := .T.
				
			DEFINE SBUTTON FROM 153,175 TYPE 1 ACTION oDlgl:End() ENABLE OF oDlgl PIXEL
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,OemToAnsi(STR0055)),If(cFile="",.t.,MemoWrite(cFile,cTexto)),oDlg:End()) ENABLE OF oDlgl PIXEL //"Salvar Como..."
			DEFINE SBUTTON  FROM 153,115 TYPE 6 ACTION UPDPRINT(aLog,nRecno) ENABLE OF oDlgl PIXEL //"Atualização do Dicionário de Dados"
		ACTIVATE MSDIALOG oDlgl CENTERED
	Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDPRINT ³ Autor ³Vitor Emanuel Batista  ³ Data ³25/02/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Imprime Log final da empresa selecionada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³NGCRIAUPD                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UPDPRINT(aLog,nRecno)
	Local nX
	Local lImprime := .t.
	Local aTitle   := {}
	
	If MyOpenSM0Ex()
		CursorWait()
		SM0->(dbGoto(nRecno))	
		If (nX := aSCAN(aRecnoSM0,{|x| x[1] == SM0->(RECNO())})) > 0
			If !aRecnoSM0[nX][2]
				lImprime := .f.
				For nX:=1 to Len(aRecnoSM0)
					If aRecnoSM0[nX][2]
						SM0->(dbGoto(aRecnoSM0[nX][1]))
						lImprime := .t.
						Exit
					EndIf
				Next nX
			EndIf
		EndIf
	
		If lImprime 	
			RpcSetType(3)	
			RpcSetEnv(SM0->M0_CODIGO, If( lFWCodFil, FWCodFil(), SM0->M0_CODFIL ),,cModulo)
			__cInternet	:= NIL //Para que a OurSpool Possa ser Executada	
		EndIf
		
		CursorArrow()

		If lImprime
			NGIMPRGRAFI({|| NGUPDDET()},.T.)
		EndIf		
		
		RpcClearEnv()
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    | RetModulo   | Autor³Vitor Emanuel Batista ³ Data³06/03/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o |Retorna o codigo do modulo                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAliasModulo -> Prefixo do modulo                 - Obrig. ³±±
±±³Parametros³ lRetCod      -> .t. retorna o Codigo, .f. retorna o nome   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³NGCRIAUPD                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Static Function RetModulo(cAliasModulo,lRetCod)
	Local nX   := 0
	Local uRetorno
	Local aModulos  := RetModName()
	lRetCod := If(lRetCod == Nil,.t.,.f.)
	
	nX := aScan( aModulos,{ |x| Substr(x[2],5,7) == cAliasModulo } )
	If nX > 0
		If lRetCod
			uRetorno  := aModulos[nX][1]
		Else
			uRetorno  := aModulos[nX][3]	
		EndIf
	EndIf
Return uRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    | NGUpdObserv | Autor³Vitor Emanuel Batista ³ Data³11/05/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o |Adiciona Observacoes no Log da empresa coor empresa         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lAddFim - Indica se deve adicionar a observacao no final   ³±±
±±³          ³ cObserv - Descricao da Observacao no Log                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³NGCRIAUPD                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Function NGUpdObserv(cObserv,lAddFim)
	Default lAddFim := .t.
	If IsInCallStack("NGCRIAUPD")	
		aAdd(aObserv,{cObserv,lAddFim})
	EndIf
Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    |NGTotalMeter | Autor³Vitor Emanuel Batista ³ Data³11/05/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o |Indica o valor total que o objeto oMeter tera para preencher³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nTotal                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³NGCRIAUPD                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Function NGTotalMeter(nTotal)
	If IsInCallStack("NGCRIAUPD")
		oMeter:nTotal := nTotal
		oMeter:Set(0)
	EndIf
Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    | NGSetMeter  | Autor³Vitor Emanuel Batista ³ Data³11/05/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o |Indica o valor que a barra do oMeter devera estar           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nSet                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³NGCRIAUPD                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Function NGSetMeter(nSet)
	If IsInCallStack("NGCRIAUPD")
		oMeter:Set(nSet)
	EndIf
Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    | NGUPDGFR    | Autor³Vitor Emanuel Batista ³ Data³12/05/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o | Verifica se a empresa utiliza Gestao de Frota, se nao uti- ³±±
±±³          | lizar o retorno sera falso e incluido no Log final         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³NGCRIAUPD                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Function NGUPDGFR() 
	Local lRet := NGVERUTFR()
	If IsInCallStack("NGCRIAUPD")
		If !lRet
			NGUpdObserv(STR0066,.f.) //"Este update é de uso exclusivo do módulo de Manutenção de Ativos com Gestão de Frotas."
		EndIf
	EndIf
Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGUPDDET  ³Autor  ³ Inacio Luiz Kolling ³Data³20/05/11      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Processo de impressao dos detalhes                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA260IMP                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function NGUPDDET()

Local i

cTexto := aLog[1][1]
For i := 1 to MLCOUNT(cTexto,75)
	cImpTex := MemoLine(cTexto,75,i)
	NGCABECEMP()
   oPrint:Say(li,35,cImpTex,oCouNew10)
Next
Return
