#INCLUDE "protheus.ch"
#INCLUDE "UPDGHPAD.ch"

#DEFINE X3_NAOUSADO '€€€€€€€€€€€€€€€'
#DEFINE X3_USADO '€€€€€€€€€€€€€€ '
//#DEFINE X3_RESERV '€€'
#DEFINE X3_OBRIGAT 'ƒ€'
#DEFINE X3_NAOOBRIGAT 'þÀ'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLSD7  ³ Autor ³ Daher		         ³ Data ³ 16.02.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ 															   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDPLSD7()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOpca       := 0
Local aSays       := {}, aButtons := {}
Local aRecnoSM0   := {}
Local lOpen       := .F.

Private nModulo   := 33 // modulo SIGAPLS
Private cMessage  := ""
Private aArqUpd	  := {}
Private aREOPEN	  := {}
Private oMainWnd
Private cCadastro := STR0001 //"Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "UPDPLSD7"
Private cChamado  := "TPOO44"

Set Dele On

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSays,STR0002) //"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
AADD(aSays,STR0003) //"e demais ajustes referentes a FNC abaixo:"
AADD(aSays, "   CHAMADO: " + cChamado + " (Ajustes validador TISS 3)") //"   CHAMADO: "
AADD(aSays,STR0005) //"Atenção: efetuar backup dos dicionários e do banco de dados previamente "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta botoes para janela de processamento                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe janela de processamento                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FormBatch( cCadastro, aSays, aButtons,, 230 )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa calculo                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  nOpca == 1
	If  Aviso(STR0006, STR0007, {"Sim","Não"}) == 1 //"Compatibilizador"###"Deseja confirmar o processamento do compatibilizador ?"###"Sim"###
		Processa({||UpdEmp(aRecnoSM0,lOpen)},STR0008,STR0009,.F.) //"Processando"###"Aguarde , processando preparação dos arquivos"
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim do programa                                                            |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ProcATU   ³ Autor ³                       ³ Data ³  /  /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Baseado na funcao criada por Eduardo Riera em 01/02/2002   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ProcATU(lEnd,aRecnoSM0,lOpen)

Local cTexto    := ""
Local cFile     := ""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local cCodigo	:= ""


ProcRegua(1)
IncProc(STR0010) //"Verificando integridade dos dicionários...."

If lOpen

	lSel:=.F.
	For nI := 1 To Len(aRecnoSM0)
		dbSelectArea("SM0")
		dbGotop()
		SM0->(dbGoto(aRecnoSM0[nI,9]))

		If !aRecnoSM0[nI,1] .OR. SM0->M0_CODIGO == cCodigo   // Se for o mesmo Grupo Empresa nao e necessario rodar novamente
			loop
		EndIf

		lSel:=.T.
		RpcSetType(2)
		RpcSetEnv(  SM0->M0_CODIGO, FWGETCODFILIAL)
		cCodigo := SM0->M0_CODIGO
		nModulo := 33 // modulo SIGAPLS
		lMsFinalAuto := .F.
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += STR0025 + aRecnoSM0[nI][2]+CHR(13)+CHR(10) //"Grupo Empresa: "

		ProcRegua(8)

		Begin Transaction

	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³Atualiza os dicionários        ³
	  	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("Atualizando Campos...")
		cTexto += PLSAtuSX3()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³Atualiza os indices            ³
	  	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//IncProc("Atualizando indices...")
		cTexto += PLSAtuSIX( )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³Atualiza as Consultas	      ³
	  	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("Atualizando Consultas...")
		cTexto += PLSAtuSXB()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³Atualiza os Helps de Campo     ³
	  	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   	IncProc("Atualizando Help de Campo...")
	    cTexto += PlsAtuHlp()

		IncProc("Limpando a stored procedure...")
		//limpo a stored procedure de sequencial de nro de autorizacao
		cEmpAtu 		:= SM0->M0_CODIGO
		cCTB020 		:= IIF(FindFunction("GetSPName"), GetSPName("CTB020","03"), "CTB020")
		cMSSTRZERO		:= IIF(Alltrim(cCTB020) = "CTB020_03", "MSSTRZERO_03"+"_"+cEmpAtu, "MSSTRZERO")
		cMSSOMA1  		:= IIF(Alltrim(cCTB020) = "CTB020_03", "MSSOMA1_03"+"_"+cEmpAtu, "MSSOMA1")
		cPLNUMAUT		:= "PLNUMAUT" + SubStr(cMSSOMA1,Len(cMSSOMA1)-5,Len(cMSSOMA1))
		cNaoUsado	:= ""
		If TCSPExist(cPLNUMAUT)
			cStr:= 'DROP PROCEDURE '+ cPLNUMAUT
       		TCSqlExec(cStr)
		Endif

		IncProc("Atualizando Menu Portal")

		End Transaction

		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc(STR0016 +"["+aArqUpd[nx]+"]") // Atualizacao Concluida
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(STR0017, STR0019 + aArqUpd[nx] + STR0018 ,{STR0030},2)  //"Atencao!"###"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
				cTexto += STR0019 +aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
			EndIf
			dbSelectArea(aArqUpd[nx])
		Next nX

	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³Atualiza a BVN                 ³
	  	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    If  MsgYesNo("Deseja carregar as configurações das mensagens costomizadasdas das críticas TISS?","Compatibilizador")
			IncProc( "Atualizando dados da BVN" ) //"Helps de Campo"
			cTexto += PlsLoadBVN()
		EndIf


		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf
	Next nI

	If lOpen

		cTexto := STR0020 + CHR(13) + CHR(10) + cTexto //"Log da atualizacao "

		If !lSel
			cTexto+= STR0026 //"Não foram selecionadas nenhuma empresa para Atualização"
		EndIf
		__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)

		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
		DEFINE MSDIALOG oDlg TITLE STR0021 +" ["+cChamado+"]"+ STR0022  From 3,0 to 340,417 PIXEL //"   FNC: "###"   Referência: "
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
		oMemo:bRClicked := {||AllwaysTrue()}
		oMemo:oFont:=oFont
		DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
		ACTIVATE MSDIALOG oDlg CENTER

	EndIf

EndIf

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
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
	Aviso( STR0017, STR0023, { "Ok" }, 2 ) //"Compatibilizador de Dicionários x Banco de dados"###"Atenção: Não foi possível abrir o arquivo de empresas!"###"Ok"
EndIf

Return( lOpen )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³PLSAtuSX3 ³ Autor ³ Leonardo Candido      ³ Data ³16/02/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSAtuSX3()

Local aArea 		:= GetArea()
Local nI      		:= 0
Local nJ      		:= 0
Local aSX3  		:= {}
Local cTexto 		:= ""
//Local lInclui		:= .F.
Local cOrdemBAQ     := ""
Local cOrdemBAQ2    := ""
Local cOrdemBAU     := ""
Local cOrdem := '00'
Local lSX3			:= .F.
Local cAlias		:= ""
Local cCampos		:= ""
Local aHelpB0X2     := {}
Local aHelpB0X3     := {}
Local aHelpBAQ1     := {}
Local aHelpBAQ2     := {}
Local aHelpBAU      := {}


aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
			"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
			"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
			"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

//
//Tabela BVN
//
aAdd( aSX3, { ;
	'BVN'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'BVN_TAGMSG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	254																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tag Mensagem'														, ; //X3_TITULO
	'Tag Mensagem'														, ; //X3_TITSPA
	'Tag Mensagem'														, ; //X3_TITENG
	'Tag para exibir na mensagem de erro'								, ; //X3_DESCRIC
	'Tag para exibir na mensagem de erro'								, ; //X3_DESCSPA
	'Tag para exibir na mensagem de erro'								, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CAMTIS'																, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BVN'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'BVN_MSGAUX'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	500																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Msg. Aux.'															, ; //X3_TITULO
	'Msg. Aux.'															, ; //X3_TITSPA
	'Msg. Aux.'															, ; //X3_TITENG
	'Mensagem auxiliar'													, ; //X3_DESCRIC
	'Mensagem auxiliar'													, ; //X3_DESCSPA
	'Mensagem auxiliar'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

ProcRegua(Len(aSX3))
SX3->(dbGoTop()) // X3_CAMPO
SX3->(dbSetOrder(2)) // X3_CAMPO
dbSelectArea("SX3")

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
			AADD(aArqUpd,aSX3[nI,1])
		EndIf

		cCampos += aSX3[nI,3]+CHR(13)+CHR(10)

		For nJ:=1 To Len(aSX3[nI])
		    If nJ < 37
				If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] != Nil
					FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
				EndIf
				If aEstrut[nJ] == "L_DELETED"
				     If Len(aSX3[nI]) == nJ .And. aSX3[nI,nJ] != Nil .And. aSX3[nI,nJ] == .T.
				          dbDelete()
				     EndIf
				EndIf
			Else
			 PutHelp("P"+aSX3[nI,3],aSX3[nI,37],aSX3[nI,37],aSX3[nI,37],.T.)
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionário de Dados...")
	EndIf
Next nI

If lSX3
	cTexto := "Foram alteradas as estruturas das seguintes tabelas : "+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10)
	cTexto += "Sendo criados/alterados os seguintes campos: "+ CHR(13)+CHR(10)+cCampos+CHR(13)+CHR(10)
EndIf

cTexto += 'Final da Atualizacao dos Dicionários de Campos' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

RestArea(aArea)
Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSXB ³ Autor ³ Leonardo Candido     ³ Data ³ 16/02/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao das consultas SXB	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDPLSD7		                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSXB()

Local aSXB   		:= {}
Local aEstrut		:= {}
Local nI      		:= 0
Local nJ      		:= 0
Local cTexTo    	:= ""
//Local cAlias    	:= ""
Local aAliasAux 	:= {}

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}

dbSelectArea("SXB")
SXB->(dbSetOrder(1)) // XB_ALIAS + XB_TIPO + XB_SEQ + XB_COLUNA


cTexTo := "Inicio da Atualização do SXB" + CHR(13) + CHR(10)

//
// Consulta CAMTIS
//
aAdd( aSXB, { ;
	'CAMTIS'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Tag/Caminho Tag XML'												, ; //XB_DESCRI
	'Tag/Caminho Tag XML'												, ; //XB_DESCSPA
	'Tag/Caminho Tag XML'												, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CAMTIS'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'								 									, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'PLS505TAG()'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CAMTIS'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'cCamTag+cTagXML'														} ) //XB_CONTEM

ProcRegua(Len(aSXB))

dbSelectArea("SXB")
SXB->(DbSetOrder(1))	// XB_ALIAS + XB_TIPO + XB_SEQ + XB_COLUNA

For nI := 1 To Len(aSXB)

	If !Empty(aSXB[nI][1])

		If !dbSeek(aSXB[nI][1]+aSXB[nI][2]+aSXB[nI,3]+aSXB[nI][4])
			RecLock("SXB",.T.)
		Else
			RecLock("SXB",.F.)
		EndIf

		nPos := Ascan(aAliasAux, aSXB[nI,1])
		If nPos == 0
			cTexto += aSXB[nI,1]+CHR(13)+CHR(10)
			AADD(aAliasAux, aSXB[nI,1])
		EndIf

	   	For nJ:=1 To Len(aSXB[nI])
			If !Empty(FieldName(FieldPos(aEstrut[nJ]))) .And. aSXB[nI,nJ] != NIL
				FieldPut(FieldPos(aEstrut[nJ]),aSXB[nI,nJ])
			EndIf
		Next nJ

		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionário de Consultas...")

   	EndIf
Next nI

cTexto += "A consulta "+ aSXB[1][1] +" foi criada/alterada com sucesso..."+CHR(13)+CHR(10)

cTexto += CRLF + 'Final da Atualizacao da Consulta Padrao' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ PLSAtuSIXº Autor ³ TOTVS Protheus     º Data ³  04/06/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSIX   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSIX(  )
Local aEstrut   := {}
Local aSIX      := {}
Local lAlt      := .F.
Local lDelInd   := .F.
Local nI        := 0
Local nJ        := 0
Local cTexto  := STR0028 + " SIX" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
             "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }

//
// Tabela BVN
//
aAdd( aSIX, { ;
	'BVN'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'BVN_FILIAL+BVN_CDITEM+BVN_CODOPE+BVN_PROPRI+BVN_CODGLO'		, ; //CHAVE
	'BVN_FILIAL+BVN_CDITEM+BVN_CODOPE+BVN_PROPRI+BVN_CODGLO'		, ; //DESCRICAO
	'BVN_FILIAL+BVN_CDITEM+BVN_CODOPE+BVN_PROPRI+BVN_CODGLO'		, ; //DESCSPA
	'BVN_FILIAL+BVN_CDITEM+BVN_CODOPE+BVN_PROPRI+BVN_CODGLO'		, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Atualizando dicionário
//
//oProcess:SetRegua2( Len( aSIX ) )

dbSelectArea( "SIX" )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )

	lAlt    := .F.
	lDelInd := .F.

	If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		cTexto += STR0037 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF //"Indice criado "
	Else
		lAlt := .T.
		aAdd( aArqUpd, aSIX[nI][1] )
		If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "") == ;
		    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" )
			cTexto += STR0038 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF //"Chave do índice alterado "
			lDelInd := .T. // Se for alteracao precisa apagar o indice do banco
		Else
			cTexto += STR0039 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF //"Indice alterado "
		EndIf
	EndIf

	RecLock( "SIX", !lAlt )
	For nJ := 1 To Len( aSIX[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
		EndIf
	Next nJ
	MsUnLock()

	dbCommit()

	If lDelInd
		TcInternal( 60, RetSqlName( aSIX[nI][1] ) + "|" + RetSqlName( aSIX[nI][1] ) + aSIX[nI][2] )
	EndIf

	//oProcess:IncRegua2( STR0040 ) //"Atualizando índices..."

Next nI

cTexto += CRLF + STR0036 + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return (cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UpdEmp   ³ Autor ³ Luciano Aparecido     ³ Data ³ 15.05.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Trata Empresa. Verifica as Empresas para Atualizar         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDPLSD7			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function  UpdEmp(aRecnoSM0,lOpen)

Local cVar     	:= Nil
Local oDlg     	:= Nil
Local cTitulo  	:= STR0027 //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    	:= .F.
Local oOk      	:= LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      	:= LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     	:= Nil
Local bCode 	:= {||oDlg:End(),Processa({|lEnd| ProcATU(@lEnd,aRecnoSM0,lOpen)},"Atualizando estruturas. Aguarde... ","Atenção!",.F.)}  //"Atualizando estruturas. Aguarde... [" //"Atenção!"
Local nI 		:=0
Local aRecSM0 	:={}

Private lChk    := .F.
Private oLbx 	:= Nil

If ( lOpen := MyOpenSm0Ex() )
	dbSelectArea("SM0")

	/////////////////////////////////////////
	//| Carrega o vetor conforme a condicao |/
	//////////////////////////////////////////
	dbGotop()

	aRecSM0:=FWLoadSM0()


	For nI := 1 To Len(aRecSM0)
		AADD(aRecnoSM0,{lMark,aRecSM0[nI][1],aRecSM0[nI][6],aRecSM0[nI][2],aRecSM0[nI][3],aRecSM0[nI][4],aRecSM0[nI][5],aRecSM0[nI][7],aRecSM0[nI][12]})
	Next nI

	///////////////////////////////////////////////////
	//| Monta a tela para usuario visualizar consulta |
	///////////////////////////////////////////////////
	If Len( aRecnoSM0 ) == 0
		Aviso( cTitulo, "Não existe bancos a consultar", {"Ok"} ) // //"Não existe bancos a consultar"
		Return
	EndIf

	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL

	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
	" ","Grupo Emp","Descrição","Código","Empresa","Unidade","Filial","Descrição","Recno" ; //"Grupo Emp"###"Descrição"###"Código"###"Empresa"###"Unidade"###"Filial"###"Descrição"###"Recno"
	SIZE 430,095 OF oDlg PIXEL ON dblClick(aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1],oLbx:Refresh())

	oLbx:SetArray( aRecnoSM0)
	oLbx:bLine := {|| {Iif(aRecnoSM0[oLbx:nAt,1],oOk,oNo),;
	aRecnoSM0[oLbx:nAt,2],;
	aRecnoSM0[oLbx:nAt,3],;
	aRecnoSM0[oLbx:nAt,4],;
	aRecnoSM0[oLbx:nAt,5],;
	aRecnoSM0[oLbx:nAt,6],;
	aRecnoSM0[oLbx:nAt,7],;
	aRecnoSM0[oLbx:nAt,8],;
	Alltrim(Str(aRecnoSM0[oLbx:nAt,9]))}}

	////////////////////////////////////////////////////////////////////
	//| Para marcar e desmarcar todos existem duas opçoes, acompanhe...
	////////////////////////////////////////////////////////////////////

	DEFINE FONT oFontAutor NAME "Currie" SIZE 000,-011

	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  "Marca/Desmarca" SIZE 60,007 PIXEL OF oDlg ; //"Marca/Desmarca"
	ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())

	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER

EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ PlsAtuHlpº Autor ³ TOTVS              º Data ³ 14/10/2011  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao dos Helps de Campos    ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ SIGAPLS                                                    ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsAtuHlp()
Local cTexto := ''
//B4D
PutHelp("PBVN_TAGMSG",{"Tag que será exibida na mensagem de","erro da crítica que substituirá a tag","que está sendo validada.","para não aparecer a tag informe um asterísco(*)."}, {},{},.T.)
PutHelp("PBVN_MSGAUX",{"Mensagem auxiliar para ser exibida","na crítica, possibilita utilizar as","variáveis da BVP e código","advpl. Ex.:'Operadora do Prestador:' + cOpeMov"}, {},{},.T.)


cTexto += 'Atualizacao dos helps de campos' + CRLF

Return cTexto

Static Function PlsLoadBVN()
Local nI := 1
Local aBVN := {}

Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","02"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX",""}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","05"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX",""}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","06"},{"BVN_TAGMSG","*                                                                                                                                                                                                                                                             "},{"BVN_MSGAUX","'Nome do arquivo: '+substr(cFileXml,Rat(PLSMUDSIS('\'),cFileXml)+1,len(cFileXml))+' Numero sequencial informado: '+cFileSeq"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","07"},{"BVN_TAGMSG","*                                                                                                                                                                                                                                                             "},{"BVN_MSGAUX","'Nome do arquivo: '+substr(cFileXml,Rat(PLSMUDSIS('\'),cFileXml)+1,len(cFileXml))+' Nome do arquivo: '+cFileXml"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","08"},{"BVN_TAGMSG","*                                                                                                                                                                                                                                                             "},{"BVN_MSGAUX","'Nome do arquivo: '+substr(cFileXml,Rat(PLSMUDSIS('\'),cFileXml)+1,len(cFileXml))+' Hash informado: '+cFileHas"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","15"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Hash informado no nome do arquivo: '+cFileHas+' Hash informado dentro do arquivo: '+PVLRTAGXML(aDadosUnic, '\MENSAGEMTISS\EPILOGO\HASH')+' Hash do conteudo do arquivo: '+PLVLDCHSH()"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","16"},{"BVN_TAGMSG","*                                                                                                                                                                                                                                                             "},{"BVN_MSGAUX",""}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","17"},{"BVN_TAGMSG","*                                                                                                                                                                                                                                                             "},{"BVN_MSGAUX","'Codigo enviado: '+cRdaOri"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","18"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Tipo de trasacao: '+AllTrim(cTpTran)+' Tipo de guia: '+AllTrim(cGuia)"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","19"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Registro da ANS: '+PVLRTAGXML(aDadosUnic, 'CABECALHO\DESTINO\REGISTROANS')"}})
Aadd(aBVN,{{"BVN_CDITEM","0002"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","19"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'TAG Registro da ANS invalida ou nao encontrada'"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","20"},{"BVN_TAGMSG","*                                                                                                                                                                                                                                                             "},{"BVN_MSGAUX","'Data Base: '+dtoc(dDataBase)"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","21"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX",""}})
Aadd(aBVN,{{"BVN_CDITEM","0002"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","21"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Data Atendimento: '+dtoc(dDatPro)"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","22"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'CID: '+PVLRTAGXML(aDadosUnic, '\DADOSSAIDAINTERNACAO\DIAGNOSTICO')"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","25"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'CBOS enviado: '+AllTrim(cCbos)"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","23"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Numero da senha enviada: '+CNUMSEN"}})
Aadd(aBVN,{{"BVN_CDITEM","0002"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","23"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Numero da senha enviada: '+CNUMSEN"}})
Aadd(aBVN,{{"BVN_CDITEM","0003"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","23"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Numero da senha enviada: '+CNUMSEN"}})
Aadd(aBVN,{{"BVN_CDITEM","0004"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","23"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Numero da senha enviada: '+CNUMSEN"}})
Aadd(aBVN,{{"BVN_CDITEM","0005"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","23"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Numero da senha enviada: '+CNUMSEN"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","24"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Codigo enviado: '+cCodRP"}})
Aadd(aBVN,{{"BVN_CDITEM","0002"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","24"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Codigo enviado: '+cCodRP"}})
Aadd(aBVN,{{"BVN_CDITEM","0003"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","24"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Codigo enviado: '+cCodRP"}})
Aadd(aBVN,{{"BVN_CDITEM","0007"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","24"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Codigo enviado: '+cCodRP"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","27"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Tabela: '+AllTrim(cSlvPad)+' - Codigo: '+AllTrim(cCodPro)+' - Descricao: ' + AllTrim(Posicione('BR8',1,xFilial('BR8')+cSlvPad+cCodPro,'BR8_DESCRI'))"}})
Aadd(aBVN,{{"BVN_CDITEM","0002"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","27"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Procedimento Nao Informado'"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","30"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Tabela: '+AllTrim(cSlvPad)+' - Codigo: '+AllTrim(cCodPro)+' - Descricao: ' + AllTrim(Posicione('BR8',1,xFilial('BR8')+cSlvPad+cCodPro,'BR8_DESCRI')) + ' Data do Evento: '+dToc(dDatPro)"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","26"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Codigo enviado: '+AllTrim(cCodRP)"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","31"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Tabela: '+AllTrim(cSlvPad)+' - Codigo: '+AllTrim(cCodPro)+' - Descricao: ' + AllTrim(Posicione('BR8',1,xFilial('BR8')+cSlvPad+cCodPro,'BR8_DESCRI')) + ' Data do Evento: '+dToc(dDatPro)"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","32"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Data Atendimento: '+dtoc(dDatPro)"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","33"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Registro da ANS: '+PVLRTAGXML(aDadosUnic, 'CABECALHO\DESTINO\REGISTROANS')+' Operadora Padao: ' + AllTrim(BA0->(Posicione('BA0',1,xFilial('BA0')+cOpeMov,'BA0_NOMINT'))) + ' Operadora Enviada: ' + AllTrim(BA0->(Posicione('BA0',1,xFilial('BA0')+cSlvOpe,'BA0_NOMINT')))"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","34"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Sigla do Conselho: '+AllTrim(cSigla)+' Numero do Conselho: '+AllTrim(cCrm)+' Uf do Conselho: '+AllTrim(cCodUf)"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","36"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Numero da senha enviada: '+AllTrim(cNumSen)"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","40"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Tabela: '+AllTrim(cSlvPad)+' - Codigo: '+AllTrim(cCodPro)+' - Descricao: '+AllTrim(Posicione('BR8',1,xFilial('BR8')+cSlvPad+cCodPro,'BR8_DESCRI'))"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","41"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Carater de Atendimento invalido: '+ PVLRTAGXML(aDadosUnic, 'CARATERATENDIMENTO')"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","37"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Tabela: '+AllTrim(cSlvPad)+' - Codigo: '+AllTrim(cCodPro)+' - Descricao: '+AllTrim(Posicione('BR8',1,xFilial('BR8')+cSlvPad+cCodPro,'BR8_DESCRI')) + ' Numero da senha enviada: '+AllTrim(cNumSen)"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","39"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Siga Conselho: '+AllTrim(cSigla)+' Codigo Conselho: '+AllTrim(cCrm)+' Estado Conselho: '+AllTrim(cCodUf)+' Nome Profissional: '+AllTrim(PVLRTAGXML(aDadosUnic, '\EQUIPESADT\NOMEPROF'))+' Codigo Profissional na Operadora: '+AllTrim(cCodRP)+' Tabela: '+AllTrim(cSlvPad)+' - Codigo: '+AllTrim(cCodPro)+' - Descricao: '+AllTrim(Posicione('BR8',1,xFilial('BR8')+cSlvPad+cCodPro,'BR8_DESCRI'))"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","42"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Tabela: '+AllTrim(cSlvPad)+' - Codigo: '+AllTrim(cCodPro)+' - Descricao: '+AllTrim(Posicione('BR8',1,xFilial('BR8')+cSlvPad+cCodPro,'BR8_DESCRI'))"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","43"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Regime de Internacao invalido: '+PVLRTAGXML(aDadosUnic, 'REGIMEINTERNACAO')"}})
Aadd(aBVN,{{"BVN_CDITEM","0002"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","33"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Registro da ANS: '+PVLRTAGXML(aDadosUnic, 'CABECALHO\DESTINO\REGISTROANS')+' Operadora Padao: '+AllTrim(BA0->(Posicione('BA0',1,xFilial('BA0')+cOpeMov,'BA0_NOMINT'))) + ' Operadora Enviada: ' + AllTrim(BA0->(Posicione('BA0',1,xFilial('BA0')+cSlvOpe,'BA0_NOMINT')))"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","44"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Para este procedimento foi solicitada a pre-autorizaca mas nao foi autorizado pela operadora. Tabela: '+AllTrim(cSlvPad)+' - Codigo: '+AllTrim(cCodPro)+' - Descricao: '+AllTrim(Posicione('BR8',1,xFilial('BR8')+cSlvPad+cCodPro,'BR8_DESCRI'))+' Numero da senha enviada: '+AllTrim(cNumSen)"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","X"},{"BVN_CODGLO","28"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Tabela: '+AllTrim(cSlvPad)+' - Codigo: '+AllTrim(cCodPro)+' - Descricao: '+AllTrim(Posicione('BR8',1,xFilial('BR8')+cSlvPad+cCodPro,'BR8_DESCRI'))+' Quantidade enviada: '+alltrim(str(nQtdPro))+' Quantidade pre-autorizada ainda nao executada: '+alltrim(str(PLQTDPRE()))+' Numero da senha enviada: '+AllTrim(cNumSen)"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","5"},{"BVN_CODGLO","44"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Tipo de Atendimento Invalido: '+PVLRTAGXML(aDadosUnic, 'TIPOATENDIMENTO')"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","5"},{"BVN_CODGLO","60"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Numero da senha enviada: '+AllTrim(cNumSen)"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","5"},{"BVN_CODGLO","13"},{"BVN_TAGMSG","ORIGEM\IDENTIFICACAOPRESTADOR\CNPJ,ORIGEM\IDENTIFICACAOPRESTADOR\CPF,ORIGEM\IDENTIFICACAOPRESTADOR\CODIGOPRESTADORNAOPERADORA                                                                                                                                "},{"BVN_MSGAUX","'Codigo do Prestador: '+AllTrim(cRdaOri)+' Operadora do Prestador: '+AllTrim(cOpeMov)+' Local de Atendimento: '+AllTrim(cCodLoc)+' Codigo da Especialidade: '+AllTrim(cCodEsp)"}})
Aadd(aBVN,{{"BVN_CDITEM","0002"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","5"},{"BVN_CODGLO","13"},{"BVN_TAGMSG","ORIGEM\IDENTIFICACAOPRESTADOR\CNPJ,ORIGEM\IDENTIFICACAOPRESTADOR\CPF,ORIGEM\IDENTIFICACAOPRESTADOR\CODIGOPRESTADORNAOPERADORA                                                                                                                                "},{"BVN_MSGAUX","'Codigo do Prestador: '+AllTrim(cRdaOri)+' Operadora do Prestador: '+PLSINTPAD()+' Local de Atendimento: '+AllTrim(cCodLoc)+' Codigo da Especialidade: '+AllTrim(cCodEsp)"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","0"},{"BVN_CODGLO","91"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Numero da senha enviada: '+AllTrim(cNumSen)"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","0"},{"BVN_CODGLO","9G"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX",""}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","5"},{"BVN_CODGLO","11"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Operadora do Prestador:' + AllTrim(cOpeMov) + ' Local de Atendimento:' + AllTrim(cCodLoc)"}})
Aadd(aBVN,{{"BVN_CDITEM","0002"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","5"},{"BVN_CODGLO","11"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Operadora do Prestador:' + AllTrim(cOpeMov) + ' Local de Atendimento:' + AllTrim(cCodLoc)"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","0"},{"BVN_CODGLO","47"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Codigo do Prestador: '+AllTrim(cRdaOri)+' Operadora do Prestador: '+AllTrim(cOpeMov)+' Local de Atendimento: '+AllTrim(cCodLoc)+' Codigo da Especialidade: '+IIF(EMPTY(cCodEsp),SPACE(3),AllTrim(cCodEsp))"}})
Aadd(aBVN,{{"BVN_CDITEM","0002"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","0"},{"BVN_CODGLO","47"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Codigo do Prestador: '+AllTrim(cRdaOri)+' Operadora do Prestador: '+AllTrim(cOpeMov)+' Local de Atendimento: '+AllTrim(cCodLoc)+' Codigo da Especialidade: '+IIF(EMPTY(cCodEsp),SPACE(3),AllTrim(cCodEsp))"}})
Aadd(aBVN,{{"BVN_CDITEM","0001"},{"BVN_TISVER","3.00.01"},{"BVN_CODOPE","0001"},{"BVN_PROPRI","5"},{"BVN_CODGLO","61"},{"BVN_TAGMSG","                                                                                                                                                                                                                                                              "},{"BVN_MSGAUX","'Tipo do Faturamento: Total  Data da Alta: VAZIO'"}})

DbSelectArea("BVN")
BVN->(DbSetOrder(4)) //BVN_FILIAL+BVN_CDITEM+BVN_CODOPE+BVN_PROPRI+BVN_CODGLO

For nI=1 To Len(aBVN)
	If (BVN->(MsSeek(xFilial("BVN")+aBVN[nI][1][2]+aBVN[nI][3][2]+aBVN[nI][4][2]+aBVN[nI][5][2])))

		RecLock("BVN",.F.)
			BVN->BVN_TAGMSG := aBVN[nI][6][2]
			BVN->BVN_MSGAUX := aBVN[nI][7][2]
		MsUnlock()

	EndIf
Next

Return "Mensagens customizadas das validações das criticas atualizada."