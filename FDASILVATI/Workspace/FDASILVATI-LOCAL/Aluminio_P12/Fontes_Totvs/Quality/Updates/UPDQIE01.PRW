#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDQIE01.CH"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao alterar o nome das DEFINE's  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#DEFINE X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#DEFINE X3_RESERV	    "”€"              	// Usado QIE / NO BROWSE

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDQIE01  ³ Autor ³ Sergio S. Fuzinaka    ³ Data ³ 15.09.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Rotina de compatibilizacao das tabelas do ambiente SIGAQIE  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAQIE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDQIE01()

Private cArqEmp		:= "SIGAMAT.EMP"
Private __cInterNet	:= NIL
Private __lPyme 	:= .F.
Private cMessage	:= NIL
Private aArqUpd	 	:= {}
Private aREOPEN	 	:= {}
Private oMainWnd 	:= NIL
Private lEnd     	:= NIL
Private nModulo	 	:= 21 		//SIGAQIE

Set Dele On

If MsgYesNo(STR0002,Upper(STR0001))  //"Deseja efetuar a atualização do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !"###"Atenção"
	
	DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE STR0002 //"Atualização do Dicionário"
	
	ACTIVATE WINDOW oMainWnd ;
		ON INIT (Processa({|lEnd| QIEProc(@lEnd)},STR0004,STR0005,.F.),oMainWnd:End()) //"Processando"###"Aguarde , processando preparação dos arquivos"###"Atualização efetuada!"

Endif
	
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³QIEProc   ³ Autor ³ Sergio S. Fuzinaka    ³ Data ³ 15.09.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao de processamento da gravacao dos arquivos            ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function QIEProc(lEnd)

Local cTexto    := ""
Local cFile     := ""
Local cMask     := STR0007	//"Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local aRecnoSM0 := {}     
Local lOpen     := .F.

ProcRegua(1)
IncProc(STR0008) 	//"Verificando integridade dos dicionários...."

If ( lOpen := MyOpenSm0Ex() )
	dbSelectArea("SM0")
	dbGotop()
	While !Eof() 
  		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		EndIf			
		dbSkip()
	EndDo	
		
	If lOpen
		For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(2) 
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			nModulo		:= 21 	//SIGAQIE
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0009+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)	//"Empresa : "

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ProcRegua(3)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os Perguntes              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//			IncProc(STR0010)//"Analisando Perguntes..."
//			cTexto += QIEAtuSX1()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os Dicionario de Arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//			IncProc(STR0011)//"Analisando Dicionario de Arquivos..."
//			cTexto += QIEAtuSX2()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os Dicionario de Dados    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(STR0012)//"Analisando Dicionario de Dados..."
			cTexto += QIEAtuSX3()			

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os indices                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//			IncProc(STR0013+STR0009+SM0->M0_CODIGO+STR0014+SM0->M0_CODFIL+"-"+SM0->M0_NOME)//"Analisando arquivos de índices. "###"Empresa : "###" Filial : " 
//			cTexto += QIEAtuSIX()				

			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc(STR0015+aArqUpd[nx]+"]") //"Atualizando estruturas. Aguarde... ["
				
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso(STR0016,STR0017+aArqUpd[nx]+STR0018,{STR0019},2)		//"Atencao!"###"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
					cTexto += STR0020+aArqUpd[nx]+CHR(13)+CHR(10) 				//"Ocorreu um erro desconhecido durante a atualizacao da tabela : "
				EndIf
			Next nX		
		
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		   
		If lOpen
			
			cTexto := STR0021+CHR(13)+CHR(10)+cTexto //"Log da atualizacao "
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0022 From 3,0 to 340,417 PIXEL //"Atualizacao concluida "
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
			
		EndIf 
		
	EndIf
EndIf 	

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³QIEAtuSX3 ³ Autor ³ Sergio S. Fuzinaka    ³ Data ³ 15.09.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao de processamento da gravacao do SX3 - Campos         ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function QIEAtuSX3()

Local aSX3         := {}
Local aEstrut      := {}
Local i            := 0
Local j            := 0
Local lSX3	       := .F.
Local lIncSX3      := .F.
Local cTexto       := ""
Local cAlias       := ""
Local cOrdem       := ""

aEstrut:= {	"X3_ARQUIVO"	,;	//01
			"X3_ORDEM"  	,;	//02
			"X3_CAMPO"  	,;	//03
			"X3_TIPO"   	,;	//04
			"X3_TAMANHO"	,;	//05
			"X3_DECIMAL"	,;	//06
			"X3_TITULO" 	,;	//07
			"X3_TITSPA" 	,;	//08
			"X3_TITENG" 	,;	//09
			"X3_DESCRIC"	,;	//10
			"X3_DESCSPA"	,;	//11
			"X3_DESCENG"	,;	//12
			"X3_PICTURE"	,;	//13
			"X3_VALID"  	,;	//14
			"X3_USADO"  	,;	//15
			"X3_RELACAO"	,;	//16
			"X3_F3"     	,;	//17
			"X3_NIVEL"  	,;	//18
			"X3_RESERV" 	,;	//19
			"X3_CHECK"  	,;	//20
			"X3_TRIGGER"	,;	//21
			"X3_PROPRI" 	,;	//22
			"X3_BROWSE" 	,;	//23
			"X3_VISUAL" 	,;	//24
			"X3_CONTEXT"	,;	//25
			"X3_OBRIGAT"	,;	//26
			"X3_VLDUSER"	,;	//27
			"X3_CBOX"   	,;	//28
			"X3_CBOXSPA"	,;	//29
			"X3_CBOXENG"	,;	//30
			"X3_PICTVAR"	,;	//31
			"X3_WHEN"   	,;	//32
			"X3_INIBRW" 	,;	//33
			"X3_GRPSXG" 	,;	//34
			"X3_FOLDER"		,;	//35
			"X3_PYME"		}	//36

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ QEK_DOCENT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("QEK"+"Z",.T.)
dbSkip(-1)
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "QEK"

	cOrdem := Soma1(SX3->X3_ORDEM)

	Aadd(aSX3,{	"QEK"						,;	//01 - X3_ARQUIVO
				cOrdem						,;	//02 - X3_ORDEM
				"QEK_DOCENT"				,;	//03 - X3_CAMPO
				"C"							,;	//04 - X3_TIPO
				TamSX3("D1_LOTEFOR")[1]		,;	//05 - X3_TAMANHO
				TamSX3("D1_LOTEFOR")[2]		,;	//06 - X3_DECIMAL
				"Doc. Entrada"				,;	//07 - X3_TITULO
				"Doc. Entrada"				,;	//08 - X3_TITSPA
				"Infl. Docum"				,;	//09 - X3_TITENG
				"Documento de Entrada"		,;	//10 - X3_DESCRIC
				"Documento de Entrada"		,;	//11 - X3_DESCSPA
				"Inflow Document"			,;	//12 - X3_DESCENG
				"@!"						,;	//13 - X3_PICTURE
				""							,;	//14 - X3_VALID
				X3_USADO_EMUSO				,;	//15 - X3_USADO
				""							,;	//16 - X3_RELACAO
				""							,;	//17 - X3_F3
				1							,;	//18 - X3_NIVEL
				X3_RESERV					,;	//19 - X3_RESERV
				""							,;	//20 - X3_CHECK
				""							,;	//21 - X3_TRIGGER
				""							,;	//22 - X3_PROPRI
				"S"							,;	//23 - X3_BROWSE
				""							,;	//24 - X3_VISUAL
				""							,;	//25 - X3_CONTEXT
				""		 					,;	//26 - X3_OBRIGAT
				""							,;	//27 - X3_VLDUSER
				""							,;	//28 - X3_CBOX
				""							,;	//29 - X3_CBOXSPA
				""							,;	//30 - X3_CBOXENG
				""							,;	//31 - X3_PICTVAR
				""							,;	//32 - X3_WHEN
				""							,;	//33 - X3_INIBRW
				""							,;	//34 - X3_GRPSXG
				""							,;	//35 - X3_FOLDER
				"S"							})	//36 - X3_PYME 

Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ QEP_DOCENT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSeek("QEP"+"Z",.T.)
dbSkip(-1)
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "QEP"

	cOrdem := Soma1(SX3->X3_ORDEM)

	Aadd(aSX3,{	"QEP"						,;	//01 - X3_ARQUIVO
				cOrdem						,;	//02 - X3_ORDEM
				"QEP_DOCENT"				,;	//03 - X3_CAMPO
				"C"							,;	//04 - X3_TIPO
				TamSX3("D1_LOTEFOR")[1]		,;	//05 - X3_TAMANHO
				TamSX3("D1_LOTEFOR")[2]		,;	//06 - X3_DECIMAL
				"Doc. Entrada"				,;	//07 - X3_TITULO
				"Doc. Entrada"				,;	//08 - X3_TITSPA
				"Infl. Docum"				,;	//09 - X3_TITENG
				"Documento de Entrada"		,;	//10 - X3_DESCRIC
				"Documento de Entrada"		,;	//11 - X3_DESCSPA
				"Inflow Document"			,;	//12 - X3_DESCENG
				"@!"						,;	//13 - X3_PICTURE
				""							,;	//14 - X3_VALID
				X3_USADO_EMUSO				,;	//15 - X3_USADO
				""							,;	//16 - X3_RELACAO
				""							,;	//17 - X3_F3
				1							,;	//18 - X3_NIVEL
				X3_RESERV					,;	//19 - X3_RESERV
				""							,;	//20 - X3_CHECK
				""							,;	//21 - X3_TRIGGER
				""							,;	//22 - X3_PROPRI
				"S"							,;	//23 - X3_BROWSE
				""							,;	//24 - X3_VISUAL
				""							,;	//25 - X3_CONTEXT
				""		 					,;	//26 - X3_OBRIGAT
				""							,;	//27 - X3_VLDUSER
				""							,;	//28 - X3_CBOX
				""							,;	//29 - X3_CBOXSPA
				""							,;	//30 - X3_CBOXENG
				""							,;	//31 - X3_PICTVAR
				""							,;	//32 - X3_WHEN
				""							,;	//33 - X3_INIBRW
				""							,;	//34 - X3_GRPSXG
				""							,;	//35 - X3_FOLDER
				"S"							})	//36 - X3_PYME 

Endif

ProcRegua(Len(aSX3))

SX3->(dbSetOrder(2))	

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If Ascan(aArqUpd,aSX3[i,1]) == 0
			cTexto += STR0023 + aSX3[i,1] + CRLF //" Atualizacao da Tabela     "
			Aadd(aArqUpd,aSX3[i,1])
		Endif
		If !dbSeek(aSX3[i,3])
			RecLock("SX3",.T.)
			lIncSX3	:= .T.
			cTexto	+= STR0024 + aSX3[i,3] + CRLF //" Criacao do Campo   "
		Else
			RecLock("SX3",.F.)
			lIncSX3	:= .F.
			cTexto	+= STR0025 + aSX3[i,3] + CRLF  //"    Atualizacao do campo "
		Endif
		For j:=1 To Len(aSX3[i])
			If lIncSX3
				If FieldPos(aEstrut[j]) > 0 
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			EndIf
			If !lIncSX3   // Na atualizacao nao altera a ordem
				If FieldPos(aEstrut[j]) > 0 .And. !(aEstrut[j] $ "X3_ORDEM")
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf			
			EndIf
		Next j
		dbCommit()
		MsUnLock()
	EndIf
	IncProc(STR0026) //"Atualizando Dicionario de Dados..."
Next i

If lSX3
	cTexto := STR0027+cAlias+CHR(13)+CHR(10) //"Foram alteradas as estruturas das seguintes tabelas : "
EndIf

Return( cTexto )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MyOpenSM0Ex³ Autor ³ Sergio Silveira      ³ Data ³ 07.01.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Efetua a abertura do SM0 exclusivo                          ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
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
	Aviso( STR0016, STR0033, { "Ok" }, 2 ) //"Atencao !"###"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
	lEnd := .F.
Else
	lEnd := .T.
EndIf                                 

Return( lOpen ) 
