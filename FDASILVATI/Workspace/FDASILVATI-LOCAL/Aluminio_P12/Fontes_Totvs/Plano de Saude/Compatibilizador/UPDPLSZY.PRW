#Include "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLSZY  ³ Autor ³ Microsiga		         ³ Data ³ 20/01/17 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Alterar o tamanho dos campos relacionados ao monitoramento   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDPLSZY()
	Local nOpca				:= 0
	Local aSays				:= {}, aButtons := {}
	Local aRecnoSM0		:= {}
	Local lOpen				:= .F.
	Private nModulo		:= 33 // modulo SIGAPLS
	Private cMessage		:= ""
	Private aArqUpd		:= {}
	Private aREOPEN		:= {}
	Private oMainWnd		:= Nil
	Private cCadastro	:= "Compatibilizador de Dicionários x Banco de dados"
	Private cCompat		:= ""
	Private cFNC			:= "Monitoramento TISS"
	Private cRef			:= "Adequacao de tamanho dos campos"
	Private cRef1			:= ""
	Private cAlias		:= ''

	Set Dele On
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aadd(aSays,"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,")
	aadd(aSays,"e demais ajustes referentes a:")
	aadd(aSays,"   Assunto: " + cFnc)
	aadd(aSays,"   Referência: " + cRef)
	aadd(aSays,"   " + cRef1)
	aadd(aSays,"Atenção: efetuar backup dos dicionários e do banco de dados previamente ")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta botoes para janela de processamento                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aadd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
	aadd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe janela de processamento                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FormBatch( cCadastro , aSays , aButtons ,, 230 )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa                                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  nOpca == 1
		If  Aviso("Compatibilizador", "Deseja confirmar o processamento do compatibilizador ?" , {"Sim","Não"}) == 1
			Processa( {|| UpdEmp( aRecnoSM0 , lOpen ) } , "Processando " , "Aguarde , processando preparação dos arquivos" , .F. )
		Endif
	Endif

Return()
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PLSProc  ³ Autor ³ Sandro Hoffman Lopes  ³ Data ³ 08.01.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSProc( lEnd , aRecnoSM0 , lOpen )
	Local cTexto	:= ''
	Local cFile		:= ""
	Local cMask		:= "Arquivos Texto (*.TXT) |*.txt|"
	Local nRecno	:= 0
	Local nI			:= 0
	Local nX			:= 0
	Local lSel		:= .T.
	Local cCodigo	:= ""
	
	ProcRegua(1)
	IncProc("Verificando integridade dos dicionários....")
	ProcessMessage()

	If lOpen

		lSel:=.F.

		For nI := 1 To Len(aRecnoSM0)
	
			DbSelectArea("SM0")
			DbGotop()
			SM0->(dbGoto(aRecnoSM0[nI,9]))
		 			
			If !aRecnoSM0[nI,1] .OR. SM0->M0_CODIGO == cCodigo   // Se for o mesmo Grupo Empresa nao e necessario rodar novamente
				loop
			Endif
			lSel:=.T.
		
			RpcSetType(2)
			RpcSetEnv(  SM0->M0_CODIGO, FWGETCODFILIAL)
			cCodigo := SM0->M0_CODIGO
			nModulo := 33 // modulo SIGAPLS
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Grupo Empresa: " + aRecnoSM0[nI][2] + CHR(13) + CHR(10)
		
			ProcRegua(8)
		
			IncProc("Analisando Arquivo de Tabelas...")
			ProcessMessage()
			cTexto += FSAtuSX2()
		
			IncProc("Analisando Arquivo de Campos...")
			ProcessMessage()
	    		
			IncProc("Atualizando dicionário de campos...")
			ProcessMessage()
			cTexto += PlsAtuSX3()
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += PLSAtuSIX()
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += FSAtuSXB()
			cTexto += Replicate("-",70)+CHR(13)+CHR(10)  
		
			cCodigo := SM0->M0_CODIGO
			__SetX31Mode(.F.)
		
			For nX := 1 To Len(aArqUpd)
		
				IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
			
				ProcessMessage()
			
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
			
				X31UpdTable(aArqUpd[nx])
			
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso("Atenção!", "Ocorreu um erro desconhecido durante a atualização da tabela: "+ aArqUpd[nx] + ". Verifique a integridade do dicionário e da tabela.",{"Continuar"},2)
					cTexto += "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela: "+aArqUpd[nx] +CHR(13)+CHR(10)
				EndIf
			
				dbSelectArea(aArqUpd[nx])
	  
			Next nX

			RpcClearEnv()
		
			If !( lOpen := MyOpenSm0Ex() )
				Exit
			EndIf
		
		Next nI
	   
		If lOpen
	
			cTexto := "Log da atualização "+CHR(13)+CHR(10)+cTexto
		
			if !lSel
				cTexto+= "Não foram selecionadas nenhuma empresa para Atualização"
			Endif
		
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
		
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
		
			DEFINE MSDIALOG oDlg TITLE "Atualização concluída." From 3,0 to 340,417 PIXEL
		
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
		
			oMemo:bRClicked := {||AllwaysTrue() }
		
			oMemo:oFont:=oFont
		
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
		
			ACTIVATE MSDIALOG oDlg CENTER
		
		EndIf
	
	EndIf
		
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PlsAtuSX3 ³ Autor ³ Diogo Ximenes         ³ Data ³ 01.01.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza SX3                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador PLS                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsAtuSX3()
	Local aSX3		:= {}
	Local ni			:= 0
	Local nj			:= 0
	Local lSX3		:= .F.
	Local cTexto	:= ""
	Local cAlias	:= ""
	Local cOrdem	:= ""
	Local aEstrut	:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,"X3_DESCRIC","X3_DESCSPA","X3_DESCENG",;
		"X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,;
		"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

	AADD(aSX3,{"BE4",; // 1 - X3_ARQUIVO
	Nil,; // X3_ORDEM
	"BE4_NRDCOB",; // X3_CAMPO
	Nil,; // X3_TIPO
	11,; // X3_TAMANHO
	Nil,; // X3_DECIMAL
	Nil,; // X3_TITULO
	Nil,; // X3_TITSPA
	Nil,; // X3_TITENG
	Nil,; // X3_DESCRIC
	Nil,; // X3_DESCSPA
	Nil,; // X3_DESCENG
	Nil,; // X3_PICTURE
	Nil,; // X3_VALID
	Nil,; // X3_USADO
	Nil,; // X3_RELACAO
	Nil,; // X3_F3
	Nil,; // X3_NIVEL
	Nil,; // X3_RESERV
	Nil,; // X3_CHECK
	Nil,; // X3_TRIGGER
	Nil,; // X3_PROPRI
	Nil,; // X3_BROWSE
	Nil,; // X3_VISUAL
	Nil,; // X3_CONTEXT
	Nil,; // X3_OBRIGAT
	Nil,; // X3_VLDUSER
	Nil,; // X3_CBOX
	Nil,; // X3_CBOXSPA
	Nil,; // X3_CBOXENG
	Nil,; // X3_PICTVAR
	Nil,; // X3_WHEN
	Nil,; // X3_INIBRW
	Nil,; // X3_GRPSXG
	Nil,; // X3_FOLDER
	Nil}) // X3_PYME
	cTexto += "Alteração do tamanho do campo BE4_NRDCOB" + CRLF

	AADD(aSX3,{"B4N",; // 1 - X3_ARQUIVO
	Nil,; // X3_ORDEM
	"B4N_NRDCOB",; // X3_CAMPO
	Nil,; // X3_TIPO
	11,; // X3_TAMANHO
	Nil,; // X3_DECIMAL
	Nil,; // X3_TITULO
	Nil,; // X3_TITSPA
	Nil,; // X3_TITENG
	Nil,; // X3_DESCRIC
	Nil,; // X3_DESCSPA
	Nil,; // X3_DESCENG
	Nil,; // X3_PICTURE
	Nil,; // X3_VALID
	Nil,; // X3_USADO
	Nil,; // X3_RELACAO
	Nil,; // X3_F3
	Nil,; // X3_NIVEL
	Nil,; // X3_RESERV
	Nil,; // X3_CHECK
	Nil,; // X3_TRIGGER
	Nil,; // X3_PROPRI
	Nil,; // X3_BROWSE
	Nil,; // X3_VISUAL
	Nil,; // X3_CONTEXT
	Nil,; // X3_OBRIGAT
	Nil,; // X3_VLDUSER
	Nil,; // X3_CBOX
	Nil,; // X3_CBOXSPA
	Nil,; // X3_CBOXENG
	Nil,; // X3_PICTVAR
	Nil,; // X3_WHEN
	Nil,; // X3_INIBRW
	Nil,; // X3_GRPSXG
	Nil,; // X3_FOLDER
	Nil}) // X3_PYME
	cTexto += "Alteração do tamanho do campo B4N_NRDCOB" + CRLF
	
	AADD(aSX3,{"B4N",; // 1 - X3_ARQUIVO
	Nil,; // X3_ORDEM
	"B4N_TIPFAT",; // X3_CAMPO
	Nil,; // X3_TIPO
	Nil,; // X3_TAMANHO
	Nil,; // X3_DECIMAL
	Nil,; // X3_TITULO
	Nil,; // X3_TITSPA
	Nil,; // X3_TITENG
	Nil,; // X3_DESCRIC
	Nil,; // X3_DESCSPA
	Nil,; // X3_DESCENG
	Nil,; // X3_PICTURE
	Nil,; // X3_VALID
	Nil,; // X3_USADO
	Nil,; // X3_RELACAO
	Nil,; // X3_F3
	Nil,; // X3_NIVEL
	Nil,; // X3_RESERV
	Nil,; // X3_CHECK
	Nil,; // X3_TRIGGER
	Nil,; // X3_PROPRI
	Nil,; // X3_BROWSE
	Nil,; // X3_VISUAL
	Nil,; // X3_CONTEXT
	Nil,; // X3_OBRIGAT
	Nil,; // X3_VLDUSER
	'T=Total;P=Parcial;1-Parcial;2-Final;3-Complementar;4-Total',; // X3_CBOX
	Nil,; // X3_CBOXSPA
	Nil,; // X3_CBOXENG
	Nil,; // X3_PICTVAR
	Nil,; // X3_WHEN
	Nil,; // X3_INIBRW
	Nil,; // X3_GRPSXG
	Nil,; // X3_FOLDER
	Nil}) // X3_PYME
	cTexto += "Alteração do CBOX do campo B4N_TIPFAT" + CRLF
	
	AADD(aSX3,{"B4O",; // 1 - X3_ARQUIVO
	Nil,; // X3_ORDEM
	"B4O_CDREGI",; // X3_CAMPO
	Nil,; // X3_TIPO
	4,; // X3_TAMANHO
	Nil,; // X3_DECIMAL
	Nil,; // X3_TITULO
	Nil,; // X3_TITSPA
	Nil,; // X3_TITENG
	Nil,; // X3_DESCRIC
	Nil,; // X3_DESCSPA
	Nil,; // X3_DESCENG
	Nil,; // X3_PICTURE
	Nil,; // X3_VALID
	Nil,; // X3_USADO
	Nil,; // X3_RELACAO
	Nil,; // X3_F3
	Nil,; // X3_NIVEL
	Nil,; // X3_RESERV
	Nil,; // X3_CHECK
	Nil,; // X3_TRIGGER
	Nil,; // X3_PROPRI
	Nil,; // X3_BROWSE
	Nil,; // X3_VISUAL
	Nil,; // X3_CONTEXT
	Nil,; // X3_OBRIGAT
	Nil,; // X3_VLDUSER
	Nil,; // X3_CBOX
	Nil,; // X3_CBOXSPA
	Nil,; // X3_CBOXENG
	Nil,; // X3_PICTVAR
	Nil,; // X3_WHEN
	Nil,; // X3_INIBRW
	Nil,; // X3_GRPSXG
	Nil,; // X3_FOLDER
	Nil}) // X3_PYME
	cTexto += "Alteração do tamanho do campo B4O_CDREGI" + CRLF

	AADD(aSX3,{"B4N",; // 1 - X3_ARQUIVO
	Nil,; // X3_ORDEM
	"B4N_SOLINT",; // X3_CAMPO
	Nil,; // X3_TIPO
	20,; // X3_TAMANHO
	Nil,; // X3_DECIMAL
	Nil,; // X3_TITULO
	Nil,; // X3_TITSPA
	Nil,; // X3_TITENG
	Nil,; // X3_DESCRIC
	Nil,; // X3_DESCSPA
	Nil,; // X3_DESCENG
	Nil,; // X3_PICTURE
	Nil,; // X3_VALID
	Nil,; // X3_USADO
	Nil,; // X3_RELACAO
	Nil,; // X3_F3
	Nil,; // X3_NIVEL
	Nil,; // X3_RESERV
	Nil,; // X3_CHECK
	Nil,; // X3_TRIGGER
	Nil,; // X3_PROPRI
	Nil,; // X3_BROWSE
	Nil,; // X3_VISUAL
	Nil,; // X3_CONTEXT
	Nil,; // X3_OBRIGAT
	Nil,; // X3_VLDUSER
	Nil,; // X3_CBOX
	Nil,; // X3_CBOXSPA
	Nil,; // X3_CBOXENG
	Nil,; // X3_PICTVAR
	Nil,; // X3_WHEN
	Nil,; // X3_INIBRW
	Nil,; // X3_GRPSXG
	Nil,; // X3_FOLDER
	Nil}) // X3_PYME
	cTexto += "Alteração do tamanho do campo B4N_SOLINT" + CRLF
	
	
	AADD(aSX3,{"B4M",; // 1 - X3_ARQUIVO
	Nil,; // X3_ORDEM
	"B4M_STATUS",; // X3_CAMPO
	Nil,; // X3_TIPO
	1,; // X3_TAMANHO
	Nil,; // X3_DECIMAL
	Nil,; // X3_TITULO
	Nil,; // X3_TITSPA
	Nil,; // X3_TITENG
	Nil,; // X3_DESCRIC
	Nil,; // X3_DESCSPA
	Nil,; // X3_DESCENG
	Nil,; // X3_PICTURE
	Nil,; // X3_VALID
	Nil,; // X3_USADO
	Nil,; // X3_RELACAO
	Nil,; // X3_F3
	Nil,; // X3_NIVEL
	Nil,; // X3_RESERV
	Nil,; // X3_CHECK
	Nil,; // X3_TRIGGER
	Nil,; // X3_PROPRI
	Nil,; // X3_BROWSE
	Nil,; // X3_VISUAL
	Nil,; // X3_CONTEXT
	Nil,; // X3_OBRIGAT
	Nil,; // X3_VLDUSER
	"#PL270StBox()",; // X3_CBOX
	"#PL270StBox()",; // X3_CBOXSPA
	"#PL270StBox()",; // X3_CBOXENG
	Nil,; // X3_PICTVAR
	Nil,; // X3_WHEN
	Nil,; // X3_INIBRW
	Nil,; // X3_GRPSXG
	Nil,; // X3_FOLDER
	Nil}) // X3_PYME
	cTexto += "Alteração das Opções do campo B4M_STATUS" + CRLF
	
	ProcRegua(Len(aSX3))
	SX3->(DbSetOrder(2))
	dBSelectArea("SX3")
	For nI:= 1 To Len(aSX3)
		
		If !Empty(aSX3[nI][1])
			If !dbSeek(aSX3[nI,3])
				RecLock("SX3",.T.)
			Else
				RecLock("SX3",.F.)
			EndIf
			lSX3	:= .T.
			If !(aSX3[nI,1]$cAlias)
				cAlias += CHR(13)+CHR(10)+aSX3[nI,1]+CHR(13)+CHR(10)
				aAdd(aArqUpd,aSX3[nI,1])
			EndIf
			For nJ:=1 To Len(aSX3[nI])
				If nJ < 37
					If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] != Nil
						FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
					EndIf
					If aEstrut[nJ] == "L_DELETED"
						If Len(aSX3[nI]) == nJ .and. aSX3[nI,nJ] != Nil .and. aSX3[nI,nJ] == .T.
							DbDelete()
						Endif
					Endif
				Else
					PutHelp("P"+aSX3[nI,3],aSX3[nI,37],aSX3[nI,37],aSX3[nI,37],.T.)
				EndIf
			Next nJ
			dbCommit()
			MsUnLock()
			IncProc("Atualizando Dicionário de Dados...")
		EndIf
	next nI

Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MyOpenSM0Ex()
	LOCAL lOpen 	:= .F.
	LOCAL nLoop 	:= 0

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
		Aviso("Atenção !", "Não foi possível a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 )
	EndIf

Return( lOpen )
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UpdEmp   ³ Autor ³ Luciano Aparecido     ³ Data ³ 15.05.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Trata Empresa. Verifica as Empresas para Atualizar         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdEmp( aRecnoSM0 , lOpen )
	Local cVar		:= Nil
	Local oDlg		:= Nil
	Local cTitulo	:= "Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
	Local lMark		:= .F.
	Local oOk		:= LoadBitmap( GetResources() , "CHECKED" )   //CHECKED    //LBOK  //LBTIK
	Local oNo		:= LoadBitmap( GetResources() , "UNCHECKED" ) //UNCHECKED  //LBNO
	Local oChk		:= Nil
	Local bCode		:= {|| oDlg:End() , Processa( {|lEnd| PLSProc( @lEnd , aRecnoSM0 , lOpen ) } , "Processando " , "Aguarde , processando preparação dos arquivos" , .F. ) }
	Local nI			:= 0
	Local aRecSM0	:= {}

	Private lChk	:= .F.
	Private oLbx	:= Nil


	If ( lOpen := MyOpenSm0Ex() )

		dbSelectArea("SM0")
		dbGotop()
		
		aRecSM0:=FWLoadSM0()

		For nI := 1 to  len(aRecSM0)
			Aadd(aRecnoSM0,{lMark,aRecSM0[nI][1],aRecSM0[nI][6],aRecSM0[nI][2],aRecSM0[nI][3],aRecSM0[nI][4],aRecSM0[nI][5],aRecSM0[nI][7],aRecSM0[nI][12]})
		Next nI

		If Len( aRecnoSM0 ) == 0
			Aviso( cTitulo, "Não existem bancos a consultar...", {"Ok"} )
			Return()
		Endif

		DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
   
		@ 10,10	LISTBOX oLbx VAR cVar FIELDS HEADER " ","Grupo Emp","Descricao", "Codigo","Empresa","Unidade","Filial","Descricao","Recno" SIZE 430,095 OF oDlg PIXEL ;
			ON dblClick( aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1] , oLbx:Refresh() )

		oLbx:SetArray( aRecnoSM0 )
		oLbx:bLine := {|| {Iif(	aRecnoSM0[oLbx:nAt,1],oOk,oNo)			,;
			aRecnoSM0[oLbx:nAt,2]					,;
			aRecnoSM0[oLbx:nAt,3]					,;
			aRecnoSM0[oLbx:nAt,4]					,;
			aRecnoSM0[oLbx:nAt,5]					,;
			aRecnoSM0[oLbx:nAt,6]					,;
			aRecnoSM0[oLbx:nAt,7]					,;
			aRecnoSM0[oLbx:nAt,8]					,;
			Alltrim(Str(aRecnoSM0[oLbx:nAt,9]))	}}
     
		@ 110,10 CHECKBOX oChk VAR lChk PROMPT "Marca/Desmarca" SIZE 60,007 PIXEL OF oDlg ON CLICK( aEval( aRecnoSM0 , {|x| x[1] := lChk } ) , oLbx:Refresh() )
 
		DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	
		ACTIVATE MSDIALOG oDlg CENTER
	
	Endif

Return()      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSIX ³ Autor ³ Totvs			       ³ Data ³ 16/02/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos indices SIX		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador PLS                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSIX()
Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''
Local lDelInd   := .F.
aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

aAdd(aSIX,{	'BA0',; 						// INDICE
			'6',;		   					// ORDEM
			'BA0_FILIAL+BA0_CODRDA',;	// CHAVE
			"Filial+Codigo RDA",;		// DESCRICAO
			"Filial+Codigo RDA",;		// DESCSPA
			"Filial+Codigo RDA",;		// DESCENG
			'S',;								// PROPRI
			'',;								// F3
			'',;								// NICKNAME
			'S'})								// SHOWPESQ

aAdd(aSIX,{	'B4O',; 						// INDICE
			'1',;		   					// ORDEM
			'B4O_FILIAL+B4O_SUSEP+B4O_CMPLOT+B4O_NUMLOT+B4O_NMGOPE+B4O_DATREA+B4O_CODGRU+B4O_CODTAB+B4O_CODPRO+B4O_CDDENT+B4O_CDFACE+B4O_CDREGI+B4O_CODRDA',;	// CHAVE
			"Registro ANS+Compet. Lote+Numero Lote+CPF/CNPJ Pre+N Guia Oper.+N Guia",;		// DESCRICAO
			"Registro ANS+Compet. Lote+Numero Lote+CPF/CNPJ Pre+N Guia Oper.+N Guia",;		// DESCSPA
			"Registro ANS+Compet. Lote+Numero Lote+CPF/CNPJ Pre+N Guia Oper.+N Guia",;		// DESCENG
			'S',;								// PROPRI
			'',;								// F3
			'',;								// NICKNAME
			'S'})								// SHOWPESQ

ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

cTexto += "Indices atualizados  : "+CHR(13)+CHR(10)  

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !MsSeek(aSIX[i,1]+aSIX[i,2])
			RecLock("SIX",.T.)
			lDelInd := .F.
		Else
			RecLock("SIX",.F.)
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		EndIf
		
		If PadR(UPPER(AllTrim(CHAVE)),160) != PadR(UPPER(Alltrim(aSIX[i,3])),160)
			aAdd(aArqUpd,aSIX[i,1])
			lSix := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias := aSIX[i,1]
				cTexto += +CHR(13)+CHR(10)+("Alias - "+cAlias)+CHR(13)+CHR(10)
			EndIf
			
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			
			cTexto  += ("Índice " + aSix[i][2] + ": " + aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10))
			If lDelInd
				TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			Endif	
		Else
			MsUnLock()
		Endif
		IncProc("Atualizando dicionário de indices...")
	EndIf
Next i

Return(cTexto+CHR(13)+CHR(10))

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX2
Função de processamento da gravação do SX2 - Arquivos

@author TOTVS Protheus
@since  16/09/2016
@obs    Gerado por EXPORDIC - V.5.1.0.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX2()
Local aEstrut   := {}
Local aSX2      := {}
Local cAlias    := ""
Local cCpoUpd   := "X2_ROTINA /X2_UNICO  /X2_DISPLAY/X2_SYSOBJ /X2_USROBJ /X2_POSLGT /"
Local cEmpr     := ""
Local cPath     := ""
Local nI        := 0
Local nJ        := 0
Local cTexto	:= ""

IncProc( "Ínicio da Atualização" + " SX2" + CRLF )

aEstrut := { "X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_MODO","X2_TTS","X2_ROTINA","X2_PYME", "X2_UNICO", "X2_DISPLAY", "X2_MODOEMP", "X2_MODOUN","X2_MODULO" }

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cPath := If( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela B4O
//
aAdd( aSX2, { ;
	'B4O'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'B4O'+cEmpr																, ; //X2_ARQUIVO
	'EVENTOS MONITORAMENTO'													, ; //X2_NOME
	'EVENTOS MONITORAMENTO'													, ; //X2_NOMESPA
	'EVENTOS MONITORAMENTO'													, ; //X2_NOMEENG
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'B4O_FILIAL+B4O_SUSEP+B4O_CMPLOT+B4O_NUMLOT+B4O_NMGOPE+B4O_DATREA+B4O_CODGRU+B4O_CODTAB+B4O_CODPRO+B4O_CDDENT+B4O_CDFACE+B4O_CDREGI+B4O_CODRDA', ; //X2_UNICO
	''																		, ; //X2_DISPLAY
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	0																		} ) 

dbSelectArea( "SX2" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX2 )

	IncProc( "Atualizando Arquivos (SX2)..." )

	If !SX2->( dbSeek( aSX2[nI][1] ) )

		If !( aSX2[nI][1] $ cAlias )
			cAlias += aSX2[nI][1] + "/"
			IncProc( "Foi incluída a tabela " + aSX2[nI][1] )
			cTexto += "Foi incluída a tabela " + aSX2[nI][1] + CRLF
			EndIf

		RecLock( "SX2", .T. )
		For nJ := 1 To Len( aSX2[nI] )
				If FieldPos( aEstrut[nJ] ) > 0
				If AllTrim( aEstrut[nJ] ) == "X2_ARQUIVO"
					FieldPut( FieldPos( aEstrut[nJ] ), SubStr( aSX2[nI][nJ], 1, 3 ) + cEmpAnt +  "0" )
				Else
					FieldPut( FieldPos( aEstrut[nJ] ), aSX2[nI][nJ] )
				EndIf
			EndIf
			Next nJ
			MsUnLock()

		Else

		If  !( StrTran( Upper( AllTrim( SX2->X2_UNICO ) ), " ", "" ) == StrTran( Upper( AllTrim( aSX2[nI][12]  ) ), " ", "" ) )
			RecLock( "SX2", .F. )
			SX2->X2_UNICO := aSX2[nI][12]
			MsUnlock()

			If MSFILE( RetSqlName( aSX2[nI][1] ),RetSqlName( aSX2[nI][1] ) + "_UNQ"  )
				TcInternal( 60, RetSqlName( aSX2[nI][1] ) + "|" + RetSqlName( aSX2[nI][1] ) + "_UNQ" )
					EndIf

			IncProc( "Foi alterada a chave única da tabela " + aSX2[nI][1] )
			cTexto += "Foi alterada a chave única da tabela " + aSX2[nI][1] + CRLF
				EndIf

		RecLock( "SX2", .F. )
		For nJ := 1 To Len( aSX2[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				If PadR( aEstrut[nJ], 10 ) $ cCpoUpd
					FieldPut( FieldPos( aEstrut[nJ] ), aSX2[nI][nJ] )
		EndIf

			EndIf
		Next nJ
		MsUnLock()

	EndIf

Next nI

IncProc(  "Final da Atualização" + " SX2" + CRLF + Replicate( "-", 128 )  )
cTexto := "Final da Atualização" + " SX2" + CRLF + Replicate( "-", 128 )

Return cTexto
/*/{Protheus.doc} FSAtuSXB
Função de processamento da gravação do SXB - Consultas Padrao

@author Lucas Nonato
@since  30/03/2017
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSXB()
Local aEstrut   := {}
Local aSXB      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local cTexto	:= ""

aEstrut := { "XB_ALIAS"  , "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , "XB_DESCRI" , "XB_DESCSPA", "XB_DESCENG", ;
             "XB_WCONTEM", "XB_CONTEM" }


//
// Consulta BCGMON
//
//
// Consulta BCGMON
//
aAdd( aSXB, { ;
	'BCGMON'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Lista Locais de Digitação'													, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'BAU'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BCGMON'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'PL270LocDg(@cLocDig)'													} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BCGMON'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'cLocDig'																} ) //XB_CONTEM

//
// Atualizando dicionário
//

cTexto := "Incluida consulta padrão BCGMON"

dbSelectArea( "SXB" )
dbSetOrder( 1 )

For nI := 1 To Len( aSXB )

	If !Empty( aSXB[nI][1] )

		If !SXB->( dbSeek( PadR( aSXB[nI][1], Len( SXB->XB_ALIAS ) ) + aSXB[nI][2] + aSXB[nI][3] + aSXB[nI][4] ) )

			If !( aSXB[nI][1] $ cAlias )
				cAlias += aSXB[nI][1] + "/"
			EndIf

			RecLock( "SXB", .T. )

			For nJ := 1 To Len( aSXB[nI] )
				If FieldPos( aEstrut[nJ] ) > 0
					FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
				EndIf
			Next nJ

			dbCommit()
			MsUnLock()

		Else

			//
			// Verifica todos os campos
			//
			For nJ := 1 To Len( aSXB[nI] )

				//
				// Se o campo estiver diferente da estrutura
				//
				If aEstrut[nJ] == SXB->( FieldName( nJ ) ) .AND. ;
					!StrTran( AllToChar( SXB->( FieldGet( nJ ) ) ), " ", "" ) == ;
					 StrTran( AllToChar( aSXB[nI][nJ]            ), " ", "" )

					RecLock( "SXB", .F. )
					FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
					dbCommit()
					MsUnLock()

					If !( aSXB[nI][1] $ cAlias )
						cAlias += aSXB[nI][1] + "/"
					EndIf

				EndIf

			Next

		EndIf

	EndIf

Next nI

Return cTexto