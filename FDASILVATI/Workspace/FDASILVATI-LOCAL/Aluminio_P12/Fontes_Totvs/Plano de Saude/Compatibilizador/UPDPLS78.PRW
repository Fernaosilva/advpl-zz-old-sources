#include "PROTHEUS.CH"
#include "UPDGHPAD.CH"
#DEFINE X3_NAOUSADO  '€€€€€€€€€€€€€€€'
#DEFINE X3_USADO 	  '€€€€€€€€€€€€€€ '
#DEFINE X3_NAORESERV 'þÀ'
#DEFINE X3_RESERV 	'þÀ'
#DEFINE X3_OBRIGAT    '€'
#DEFINE X3_GRPSXG	  '033'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLS78  ³ Autor ³ TOTVS S/A             ³ Data ³ 22/05/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualizacoes referentes ao Protocolo XML TISS               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDPLS78()
Local nOpca       := 0
Local lOpen       := .F.
Local aSays       := {}
Local aButtons 	  := {}
Local aRecnoSM0   := {}
Private aArqUpd	  := {}
Private aREOPEN	  := {}
Private cCadastro := "Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "UPDPLS78"
Private cFNC      := "TERVCV"
Private cAlias    := ''
Private nModulo	  := 0
Private cMessage
Private oMainWnd

cArqEmp := "SigaMat.Emp"
__cInterNet := NIL
__lPyme     :=.F.

Set Dele On
aAdd(aSays,"ATENÇÃO!!! Esta rotina irá efetuar a compatibilização dos dicionários de")
aAdd(aSays,"dados, banco de dados e demais ajustes referentes ao chamado: " + cFNC )
aAdd(aSays,"Atualização referente a rotina Protocolo XML TISS.")
aAdd(aSays,"Esta rotina deve ser utilizada em modo exclusivo! Faça um backup dos dicionários e da Base de Dados!")
aAdd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
aAdd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )
FormBatch( cCadastro, aSays, aButtons,, 220, 580 )
If  nOpca == 1
	If  Aviso("Compatibilizador", "Deseja confirmar o processamento do compatibilizador ?", {"Sim","Não"}) == 1
		Processa({||UpdEmp(aRecnoSM0,lOpen)},"Processando","Aguarde, processando preparação dos arquivos",.F.)
	EndIf
EndIf

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PLSProc  ³ Autor ³ Sandro Hoffman Lopes  ³ Data ³ 08.01.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSProc(lEnd,aRecnoSM0,lOpen)
Local cTexto  := ''
Local cFile   := ""
Local cMask   := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno  := 0
Local nI      := 0
Local nX      := 0
Local lSel    := .T.
Local cCodigo := ""

ProcRegua(1)
IncProc("Verificando integridade dos dicionários....")
ProcessMessage()

If lOpen

	lSel := .F.

	For nI := 1 To Len(aRecnoSM0)

		DbSelectArea("SM0")
		DbGotop()
		SM0->(dbGoto(aRecnoSM0[nI,9]))
		
		If !aRecnoSM0[nI,1] .OR. SM0->M0_CODIGO == cCodigo   // Se for o mesmo Grupo Empresa nao e necessario rodar novamente
			loop
		EndIf

		lSel := .T.
		RpcSetType(2)
		RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL)
		cCodigo := SM0->M0_CODIGO
		nModulo := 33 // modulo SIGAPLS
		lMsFinalAuto := .F.
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += STR0025 + aRecnoSM0[nI][2]+CHR(13)+CHR(10)//"Grupo Empresa: "
		
		ProcRegua(4)
		
		IncProc("Analisando Arquivo de Índices...")
		ProcessMessage()
		cTexto += PLSAtuSIX()
		
		IncProc("Analisando Arquivo de Tabelas...")
		ProcessMessage()
		cTexto += PLSAtuSX2()
		
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()
		cTexto += PLSAtuSX3()
		
		IncProc("Analisando Arquivo de Consultas...")
		ProcessMessage()
		cTexto += PLSAtuSXB()
		
		cCodigo := SM0->M0_CODIGO
		__SetX31Mode(.F.)
		
		For nX := 1 To Len(aArqUpd)
		
			IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
			ProcessMessage()
		
			If Select(aArqUpd[nx]) > 0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
		
			X31UpdTable(aArqUpd[nx])
		
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso("Atenção!", "Ocorreu um erro desconhecido durante a atualização da tabela: "+ aArqUpd[nx] + ". VerIfique a integridade do dicionário e da tabela.",{"Continuar"},2)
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

		If !lSel
			cTexto+= "Não foram selecionadas nenhuma empresa para Atualização"
		EndIf

		__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)

		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
		DEFINE MSDIALOG oDlg TITLE "Atualização concluída." From 3,0 to 340,417 PIXEL
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
		oMemo:bRClicked := {||AllwaysTrue() }
		oMemo:oFont := oFont
		DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
		ACTIVATE MSDIALOG oDlg CENTER

	EndIf
EndIf

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ PlsAtuSX2³ Autor ³ TOTVS S/A             ³ Data ³ 22/05/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualizacao do dicionario de tabelas                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PlsAtuSX2()
Local aArea   := GetArea()
Local aSX2           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX2	         := .F.
Local cTexto         := ''
Local cAlias         := ''

aEstrut:= { "X2_CHAVE"	,;
			"X2_PATH"  	,;
			"X2_ARQUIVO",;
			"X2_NOME"   ,;
			"X2_NOMESPA",;
			"X2_NOMEENG",;
			"X2_ROTINA"	,;
			"X2_MODO"	,;   
			"X2_MODOUN"	,;
			"X2_MODOEMP",;
			"X2_DELET"	,;
			"X2_TTS"	,;
			"X2_UNICO"	,;
			"X2_PYME"   ,;
			"X2_MODULO" ,;
			"X2_DISPLAY"}
			
dbSelectArea( 'SX2' )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

aAdd(aSX2,{"BXX",;				// Chave
			cPath,;				// Path
			"BXX"+cEmpr,;		// Arquivo
			"Importação XML",;// Nome Portugues
			"Importação XML",;// Nome Espanhol
			"Importação XML",;// nome ingles
			"",;				// Rotina
			"C",;				// Modo
			"E",;				// ModoUn
			"E",;				// ModoEmp
			0,;					// Delet
			"",;				// TTS
			"BXX_FILIAL+BXX_SEQUEN",;// Unico
			"N",;				// PYME
			33,;				// Modulo
			""})				// Display

ProcRegua(Len(aSX2))

dbSelectarea("SX2")
SX2->(DbSetOrder(1))
For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !dbSeek(aSX2[i,3])
			RecLock("SX2",.T.)
		Else
			RecLock("SX2",.F.)
		EndIf
		lSX2	:= .T.
		If !(aSX2[i,1]$cAlias)
			cAlias += aSX2[i,1]+"/"
			aAdd(aArqUpd,aSX2[i,1])
		EndIf
		For j:=1 To Len(aSX2[i])
			If FieldPos(aEstrut[j])>0 .And. aSX2[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
	EndIf
Next i

If lSX2
	cTexto := 'Foi includa a seguintes tabela : '+cAlias+CHR(13)+CHR(10)
EndIf

RestArea(aArea)
Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsAtuSX3 ºAutor  ³ TOTVS S/A          º Data ³ 09/05/2012  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualizacao ou criacao do dicionarios de campos             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsAtuSX3()
Local aSX3   := {}
Local i      := 0
Local j      := 0
Local lSX3	 := .F.
Local cTexto := STR0043 + CHR(13) + CHR(10) + " " + CHR(13) + CHR(10)  //"SX3 - Dicionário de Campos"
Local cAlias := "BXX"
Local cSeq	 := "01"

aAdd(aSX3,{	cAlias,; 		// X3_ARQUIVO 
			cSeq,;			// X3_ORDEM
			'BXX_FILIAL',;	// X3_CAMPO
			'C',;			// X3_TIPO
			FWSizeFilial(),;// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Filial',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Filial',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe a filial correspondente        ",;
			"                                       "})

cSeq := Soma1(cSeq)
aAdd(aSX3,{	cAlias,; 		// X3_ARQUIVO 
			cSeq,;			// X3_ORDEM
			'BXX_CODINT',;	// X3_CAMPO
			'C',;			// X3_TIPO
			4,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Operadora',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Oper. Moviment',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@R !.!!!',;	// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Operadora de Movimento	                ",;
			"                                       "})

cSeq := Soma1(cSeq)
aAdd(aSX3,{	'BXX',; 		// X3_ARQUIVO 
			cSeq,;			// X3_ORDEM
			'BXX_CODRDA',;	// X3_CAMPO
			'C',;			// X3_TIPO
			6,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Codigo',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Codigo',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;	// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe a RDA         				",;
			"                                       "})

cSeq := Soma1(cSeq)
aAdd(aSX3,{	cAlias,; 		// X3_ARQUIVO 
			cSeq,;			// X3_ORDEM
			'BXX_NOMRDA',;	// X3_CAMPO
			'C',;			// X3_TIPO
			20,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Prestador',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Prestador',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;	// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'BAU->(Posicione("BAU",1,xFilial("BAU")+BXX->BXX_CODRDA,"BAU_NREDUZ"))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'BAU->(Posicione("BAU",1,xFilial("BAU")+BXX->BXX_CODRDA,"BAU_NOME"))',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"RDA	                ",;
			"                                       "})

cSeq := Soma1(cSeq)
aAdd(aSX3,{	cAlias,; 		// X3_ARQUIVO 
			cSeq,;			// X3_ORDEM
			'BXX_SEQNFS',;	// X3_CAMPO
			'C',;			// X3_TIPO
			10,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Protocolo',;	// X3_TITULO
			'',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Cód. seq. do protocolo',;	// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_NAORESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'S',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			X3_GRPSXG,;		// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Código sequêncial do protocolo",;
			""})

cSeq := Soma1(cSeq)
aAdd(aSX3,{	cAlias,; 		// X3_ARQUIVO 
			cSeq,;			// X3_ORDEM
			'BXX_STATUS',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Status',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Status',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'"0"',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'0=Em processamento;1=Acatado;2=Nao acatado;3=Processado',;	// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Status do arquivo de Upload			",;
			"                                       "})

cSeq := Soma1(cSeq)
aAdd(aSX3,{	cAlias,; 		// X3_ARQUIVO 
			cSeq,;			// X3_ORDEM
			'BXX_DATMOV',;	// X3_CAMPO
			'D',;			// X3_TIPO
			8,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Data',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Data',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@D',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'dDataBase',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe a Data da Movimentação         ",;
			"                                       "})

cSeq := Soma1(cSeq)
aAdd(aSX3,{	cAlias,; 		// X3_ARQUIVO 
			cSeq,;			// X3_ORDEM
			'BXX_ARQIN',;	// X3_CAMPO
			'C',;			// X3_TIPO
			70,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Arquivo',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Arquivo de Entrada',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;	// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe o arquivo de entrada			",;
			"                                       "})

cSeq := Soma1(cSeq)
aAdd(aSX3,{	cAlias,; 		// X3_ARQUIVO 
			cSeq,;			// X3_ORDEM
			'BXX_ARQOUT',;	// X3_CAMPO
			'C',;			// X3_TIPO
			200,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Arq.Log Saida',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Arq.Log Saida',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;	// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe o arquivo de saida",;
			"                                       "})

cSeq := Soma1(cSeq)
aAdd(aSX3,{	cAlias,; 		// X3_ARQUIVO 
			cSeq,;			// X3_ORDEM
			'BXX_CODUSR',;	// X3_CAMPO
			'C',;			// X3_TIPO
			20,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Usuario',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Nome do Usuario',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;	// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informa o Nome do Usuario 				",;
			"                                       "})

/* PROTOCOLO */
cSeq := Soma1(cSeq)
aAdd(aSX3,{	cAlias,; 		// X3_ARQUIVO 
			cSeq,;			// X3_ORDEM
			'BXX_FASE',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Fase',;		// X3_TITULO
			'',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Fase do protocolo',;// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'"1"',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_NAORESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'S',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'1=Digitacao;2=Conferencia;3=Pronta;4=Faturada',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			X3_GRPSXG,;		// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Fase do protocolo",;
			""})

cSeq := Soma1(cSeq)
aAdd(aSX3,{	cAlias,; 		// X3_ARQUIVO 
			cSeq,;			// X3_ORDEM
			'BXX_SITUAC',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Situação',;		// X3_TITULO
			'',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Situação do protocolo',;// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'"1"',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_NAORESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'S',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'1=Ativa;2=Cancelada;3=Bloqueada',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			X3_GRPSXG,;		// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Situação do protocolo",;
			""})

ProcRegua( Len(aSX3) )                

dBSelectArea("SX3")
SX3->( DbGoTop() )
SX3->( DbSetOrder(2) )
cCampos := ""

For i:= 1 To Len(aSX3)

	If !Empty(aSX3[i][1])
		
		lFound := SX3->( dbSeek(aSX3[i,3]) )
		
		If !lFound
			SX3->( RecLock("SX3",.T.) )
		Else
			SX3->( RecLock("SX3",.F.) )
		EndIf
		
		lSX3 := .T.
		cTexto += aSX3[i,3] + ","

		If !(aSX3[i,1]$cAlias)
			cAlias += aSX3[i,1]+' '
			aAdd(aArqUpd,aSX3[i,1])
		EndIf
		
		For j := 1 To Len(aSX3[i])
		
			// Nao troca a ordem do campo caso o campo ja exista. Para evitar de refazer a ordem se rodar o comp. mais de uma vez.
			If j == 2 .and. lFound
				Loop
			Endif
			
			If j <= 42
				If aSX3[i,j] != NIL
					FieldPut(j ,aSX3[i,j])
				EndIf
			Else
				// Grava Help
				cHelp1 := Iif(Len(aSX3[i])>42,aSX3[i,43],"")
				cHelp2 := Iif(Len(aSX3[i])>43,aSX3[i,44],"")
				cHelp3 := Iif(Len(aSX3[i])>44,aSX3[i,45],"")
				cHelp4 := Iif(Len(aSX3[i])>45,aSX3[i,46],"")
				cHelp5 := Iif(Len(aSX3[i])>46,aSX3[i,47],"")
				cHelp6 := Iif(Len(aSX3[i])>47,aSX3[i,48],"")
				cCampo := aSX3[i,3]
				
				PutHelp("P"+aSX3[i,3],	{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
										{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
										{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},.T.)
			Endif
		Next j
		
		SX3->( dbCommit() )
		SX3->( MsUnLock() )
		IncProc(STR0044)  //"Atualizando Dicionário de Dados..."

	EndIf

Next i

If lSX3
	cTexto := STR0045+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10)  //"Foram alteradas as estruturas das seguintes tabelas : "
	cTexto += STR0046+ CHR(13)+CHR(10)+cCampos+CHR(13)+CHR(10)  //"Sendo criados/alterados os seguintes campos: "
EndIf

Return('SX3: ' + cTexto)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ PlsAtuSIX³ Autor ³ TOTVS S/A             ³ Data ³ 22/05/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualizacao do dicionarios de indices                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSAtuSIX()

Local aSIX           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local cTexto         := ''
LOCAL lSix 			 := .F.

aEstrut:= { "INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

DbSelectarea("SIX")
SIX->(DbSetOrder(1))  
    
aAdd(aSIX,{	'BXX',; 								// INDICE
			'1',;		   							// ORDEM
			'BXX_FILIAL + BXX_CODINT + BXX_CODRDA + BXX_ARQIN',;	// CHAVE
			"Ope. de Movto + Rda + Arquivo",;		// DESCRICAO
			"",;		// DESCSPA
			"",;		// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'BXX',; 								// INDICE
			'2',;		   							// ORDEM
			'BXX_FILIAL + BXX_CODINT + BXX_CODRDA + BXX_CODPEG + DtoS(BXX_DATMOV)',;	// CHAVE
			"Ope. de Movto + Rda + Peg + Dt. Movimento",;		// DESCRICAO
			"",;		// DESCSPA
			"",;		// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'BXX',; 								// INDICE
			'3',;		   							// ORDEM
			'BXX_FILIAL + BXX_CODINT + BXX_CODRDA + DtoS(BXX_DATMOV)',;	// CHAVE
			"Ope. de Movto + Rda + Protocolo + Dt. Movimento",;		// DESCRICAO
			"",;		// DESCSPA
			"",;		// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'BXX',; 								// INDICE
			'4',;		   							// ORDEM
			'BXX_FILIAL + BXX_CODINT + BXX_ARQIN ',;	// CHAVE
			"Ope. de Movto + Operadora + Arquivo",;		// DESCRICAO
			"",;		// DESCSPA
			"",;		// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'BXX',; 								// INDICE
			'5',;		   							// ORDEM
			'BXX_FILIAL + BXX_CODINT + BXX_STATUS + DtoS(BXX_DATMOV)',;	// CHAVE
			"Ope. de Movto + Operadora + Arquivo",;		// DESCRICAO
			"",;		// DESCSPA
			"",;		// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'BXX',; 								// INDICE
			'6',;		   							// ORDEM
			'BXX_FILIAL + BXX_CODINT + BXX_CODPEG',;	// CHAVE
			"Ope. de Movto + Protocolo",;		// DESCRICAO
			"",;		// DESCSPA
			"",;		// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'BXX',; 								// INDICE
			'7',;		   							// ORDEM
			'BXX_FILIAL + BXX_SEQUEN',;	// CHAVE
			"Sequencial",;		// DESCRICAO
			"",;		// DESCSPA
			"",;		// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})


aAdd(aSIX,{'BB8',; 	// INDICE
			'5',;	// ORDEM
			'BB8_FILIAL + BB8_TIPLOG + BB8_CEP + BB8_NR_END + BB8_EST + BB8_CODIGO + BB8_CODINT',;// CHAVE
			"Tip Log + Cep + Num + Estado + Rda + Operadora",;// DESCRICAO
			"",;		// DESCSPA
			"",;		// DESCENG
			'S',;		// PROPRI
			'',;		// F3
			'',;		// NICKNAME
			'S'})		// SHOWPESQ

ProcRegua(Len(aSIX))
                       
dbSelectArea("SIX")
SIX->(DbSetOrder(1))

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !MsSeek(aSIX[i,1]+aSIX[i,2])
			RecLock("SIX",.T.)
		//	lDelInd := .F.
		Else
			RecLock("SIX",.F.)
		//	lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		EndIf
		
		If PadR(Upper(AllTrim(CHAVE)),160) != PadR(Upper(AllTrim(aSIX[i,3])),160)
			aAdd(aArqUpd,aSIX[i,1])
			lSix := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias += IIf(Empty(cAlias),"","/") + aSIX[i,1]
			EndIf
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			cTexto  += ("Índice " + aSix[i][2] + ": " + aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10))
			//If lDelInd
				TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			//Endif	
		EndIf
		IncProc("Atualizando índices...")
		ProcessMessage()
	EndIf
Next i

If lSix
	cTexto := 'Índices criados/alterados para as seguintes tabelas: '+cAlias+CHR(13)+CHR(10)
EndIf

cAlias := ""

Return cTexto

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MyOpenSM0Ex()
Local lOpen 	:= .F.
Local nLoop 	:= 0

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
±±³Descri‡…o ³ Trata Empresa. VerIfica as Empresas para Atualizar         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function  UpdEmp(aRecnoSM0,lOpen)
Local cVar     := NIL
Local oDlg     := NIL
Local cTitulo  := STR0027  //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := NIL
Local bCode := {||oDlg:End(),Processa({|lEnd| PLSProc(@lEnd,aRecnoSM0,lOpen)},STR0008,STR0009,.F.)} //"Processando","Aguarde, processando preparação dos arquivos"
Local nI :=0
Local aRecSM0 :={}

Private lChk     := .F.
Private oLbx := NIL


If ( lOpen := MyOpenSm0Ex() )
	dbSelectArea("SM0")
	dbGotop()	
	aRecSM0:=FWLoadSM0()	
	
	For nI := 1 to  len(aRecSM0)
		aAdd(aRecnoSM0,{lMark,aRecSM0[nI][1],aRecSM0[nI][6],aRecSM0[nI][2],aRecSM0[nI][3],aRecSM0[nI][4],aRecSM0[nI][5],aRecSM0[nI][7],aRecSM0[nI][12]})
	Next nI

	If Len( aRecnoSM0 ) == 0
		Aviso( cTitulo, STR0028, {"Ok"} ) //"Nao existe bancos a consultar"
		Return
	EndIf
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
	
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER " ","Grupo Emp","Descricao", "Codigo","Empresa","Unidade","Filial","Descricao","Recno" ;
	SIZE 430,095 OF oDlg PIXEL ON dblClick(aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1],oLbx:Refresh())
	
	oLbx:SetArray( aRecnoSM0)
	oLbx:bLine := {|| {IIf(aRecnoSM0[oLbx:nAt,1],oOk,oNo),;
	aRecnoSM0[oLbx:nAt,2],;
	aRecnoSM0[oLbx:nAt,3],;
	aRecnoSM0[oLbx:nAt,4],;
	aRecnoSM0[oLbx:nAt,5],;
	aRecnoSM0[oLbx:nAt,6],;
	aRecnoSM0[oLbx:nAt,7],;
	aRecnoSM0[oLbx:nAt,8],;
	Alltrim(Str(aRecnoSM0[oLbx:nAt,9]))}}

	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  STR0029 SIZE 60,007 PIXEL OF oDlg ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
	
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsAtuSXB ºAutor  ³ TOTVS S/A          º Data ³  09/05/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualizacao do dicionario de consultas padroes             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsAtuSXB()
Local i       := 0
Local j       := 0
Local cTexto  := ''
Local lInclui := .F.
Local cSXB    := "PLSBXX"
Local aRegs   := {}
Local aArea   := GetArea()
/*XB_ALIAS,XB_TIPO,XB_SEQ,XB_COLUNA,XB_DESCRI,XB_DESCSPA,XB_DESCENG,XB_CONTEM,XB_WCONTEM*/

aAdd(aRegs,{cSXB,"1","01","DB","XMLs TISS"           ,"","","BXX"             ,""})
aAdd(aRegs,{cSXB,"2","01","01","Operadora + Cód. RDA","","",""                ,""})
aAdd(aRegs,{cSXB,"4","01","01","Cód. RDA"            ,"","","BXX_CODRDA"      ,""})
aAdd(aRegs,{cSXB,"4","01","02","Protocolo"           ,"","","BXX_SEQNFS"      ,""})
aAdd(aRegs,{cSXB,"4","01","03","Status"              ,"","","BXX_STATUS"      ,""})
aAdd(aRegs,{cSXB,"4","01","04","Arq. entrada"        ,"","","BXX_ARQIN"       ,""})
aAdd(aRegs,{cSXB,"5","01",""  ,""                    ,"","","BXX->BXX_SEQNFS" ,""})
aAdd(aRegs,{cSXB,"6","01",""  ,""                    ,"","","BXX_SEQNFS <> ''",""})

For i := 1 To Len(aRegs)
	
	dbSetOrder(1)
	lInclui := !DbSeek(aRegs[i, 1] + aRegs[i, 2] + aRegs[i, 3] + aRegs[i, 4])
	
	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")
	
	RecLock("SXB", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		EndIf
	Next
	MsUnlock()
Next i

RestArea(aArea)
Return('SXB : ' + cTexto  + CHR(13) + CHR(10))

