#include "PROTHEUS.CH"
#include "UPDGHPAD.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLS0W  ³ Autor ³ TOTVS S/A             ³ Data ³ 13/05/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualizacao de dicionario de dados referente CPM            ³±±
±±³          ³ Cadastro dos Prestadores Medicos                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDPLS0W()
Local nOpca       := 0
Local lOpen       := .F.
Local aSays       := {}
Local aButtons 	  := {}
Local aRecnoSM0   := {}
Private aArqUpd	  := {}
Private aREOPEN	  := {}
Private cCadastro := "Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "UPDPLS0W"
Private cFNC      := "THCFSI - Cadastro de Profissionais Prestadores"
Private cAlias    := ''
Private nModulo	  := 0
Private cMessage
Private oMainWnd

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil
__lPyme     :=.F.

Set Dele On
aadd(aSays,"ATENÇÃO!!!")
aadd(aSays,"Esta rotina irá efetuar a compatibilização dos dicionários de")
aadd(aSays,"dados, banco de dados e demais ajustes referentes ao chamado:")
aadd(aSays, cFNC )
aadd(aSays,"Esta rotina deve ser utilizada em modo exclusivo!")
aadd(aSays,"Faça um backup dos dicionários e da Base de Dados!")
aadd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
aadd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )
FormBatch( cCadastro, aSays, aButtons,, 230, 400 )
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
IncProc("VerIficando integridade dos dicionários....")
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
		
		ProcRegua(8)
		
		IncProc("Analisando Arquivo de Tabelas...")
		ProcessMessage()
		cTexto += PLSAtuSX2()
		
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()
		cTexto += PLSAtuSX3()
		
		IncProc("Analisando Arquivo de Índices...")
		ProcessMessage()
		cTexto += PLSAtuSIX()
		
		IncProc("Analisando Arquivo de Consultas...")
		ProcessMessage()
		cTexto += PLSAtuSXB()
		
		IncProc("Analisando Arquivo de Perguntas...")
		ProcessMessage()
		cTexto += PLSAtuSX1()
		
		IncProc("Analisando Arquivo de Help...")
		ProcessMessage()
		cTexto += PLSAtuHlp()

		IncProc("Gerando registros de titulação...")
		ProcessMessage()		
		cTexto += Titulacao()

		IncProc("Gerando registros de especialidades...")
		ProcessMessage()		
		cTexto += Especialid()
		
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
±±³Fun‡ao    ³ PlsAtuSX3³ Autor ³ TOTVS S/A             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PlsAtuSX3()
Local aArea   := GetArea()
Local i       := 0
Local j       := 0
Local aRegs   := {}
Local cTexto  := ''
Local lInclui := .F.
Local cOrdem  := "01"

AADD(aRegs,{"BXW",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"BXW_FILIAL",; // X3_CAMPO
			"C",; // X3_TIPO
			FWSIZEFILIAL(),; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Filial",; // X3_TITULO
			"Filial",; // X3_TITSPA
			"Filial",; // X3_TITENG
			"Filial do sistema",; // X3_DESCRIC
			"Filial do sistema",; // X3_DESCSPA
			"Filial do sistema",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€€",; // X3_USADO
			'',; // X3_RELACAO
			"",; // X3_F3
			1,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"N",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"N",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"BXW",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"BXW_CODIGO",; // X3_CAMPO
			"C",; // X3_TIPO
			03,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Código",; // X3_TITULO
			"C´digo",; // X3_TITSPA
			"Código",; // X3_TITENG
			"Código do título",; // X3_DESCRIC
			"Código do título",; // X3_DESCSPA
			"Código do título",; // X3_DESCENG
			"@R 999",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€„€€€€€€€€€€",; // X3_USADO
			'',; // X3_RELACAO
			"",; // X3_F3
			0,; // X3_NIVEL
			"şA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"S",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"€",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"N",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"BXW",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"BXW_DESCRI",; // X3_CAMPO
			"C",; // X3_TIPO
			80,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Título",; // X3_TITULO
			"Título",; // X3_TITSPA
			"Título",; // X3_TITENG
			"Título",; // X3_DESCRIC
			"Título",; // X3_DESCSPA
			"Título",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€„€€€€€€€€€€",; // X3_USADO
			'',; // X3_RELACAO
			"",; // X3_F3
			0,; // X3_NIVEL
			"şA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"S",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"€",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"N",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

cOrdem := "01"
AADD(aRegs,{"BXY",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"BXY_FILIAL",; // X3_CAMPO
			"C",; // X3_TIPO
			FWSIZEFILIAL(),; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Filial",; // X3_TITULO
			"Filial",; // X3_TITSPA
			"Filial",; // X3_TITENG
			"Filial",; // X3_DESCRIC
			"Filial",; // X3_DESCSPA
			"Filial",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€€",; // X3_USADO
			'',; // X3_RELACAO
			"",; // X3_F3
			1,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"N",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"N",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"BXY",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"BXY_CODIGO",; // X3_CAMPO
			"C",; // X3_TIPO
			03,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Código",; // X3_TITULO
			"C´digo",; // X3_TITSPA
			"Código",; // X3_TITENG
			"Código da especialidade",; // X3_DESCRIC
			"Código do especialidade",; // X3_DESCSPA
			"Código do especialidade",; // X3_DESCENG
			"@R 999",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€„€€€€€€€€€€",; // X3_USADO
			'',; // X3_RELACAO
			"",; // X3_F3
			0,; // X3_NIVEL
			"şA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"S",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"€",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"N",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"BXY",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"BXY_DESCRI",; // X3_CAMPO
			"C",; // X3_TIPO
			80,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Especialidade",; // X3_TITULO
			"Especialidade",; // X3_TITSPA
			"Especialidade",; // X3_TITENG
			"Especialidade",; // X3_DESCRIC
			"Especialidade",; // X3_DESCSPA
			"Especialidade",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€„€€€€€€€€€€",; // X3_USADO
			'',; // X3_RELACAO
			"",; // X3_F3
			0,; // X3_NIVEL
			"şA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"S",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"N",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_

dbSelectArea("SX3")
SX3->(DbSetOrder(1))	
SX3->(MsSeek("BLJ"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BLJ"
	cOrdem := SX3->X3_ORDEM
EndIf				
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"BLJ",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"BLJ_ORGREG",; // X3_CAMPO
			"C",; // X3_TIPO
			01,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Orgao Reg.",; // X3_TITULO
			"Orgao Reg.",; // X3_TITSPA
			"Orgao Reg.",; // X3_TITENG
			"Orgao Regulador",; // X3_DESCRIC
			"Orgao Regulador",; // X3_DESCSPA
			"Orgao Regulador",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€„€€€€€€€€€€",; // X3_USADO
			'',; // X3_RELACAO
			"",; // X3_F3
			0,; // X3_NIVEL
			"şA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"N",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"1=AMB;2=CNRM;3=OUTROS",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"N",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"BLJ",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"BLJ_CODTIT",; // X3_CAMPO
			"C",; // X3_TIPO
			03,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Cod. Titulo",; // X3_TITULO
			"Cod. Titulo",; // X3_TITSPA
			"Cod. Titulo",; // X3_TITENG
			"Codigo do titulo",; // X3_DESCRIC
			"Codigo do titulo",; // X3_DESCSPA
			"Codigo do titulo",; // X3_DESCENG
			"@!",; // X3_PICTURE
			'EXISTCPO("BXW",M->BLJ_CODTIT,1) .And. PlsSeek("BXW",1,,"BLJ_DESTIT","BXW_DESCRI")',; // X3_VALID
			"€€€€„€€€€€€€€€€",; // X3_USADO
			'',; // X3_RELACAO
			"PLSBXW",; // X3_F3
			0,; // X3_NIVEL
			"şA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"N",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"N",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"BLJ",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"BLJ_DESTIT",; // X3_CAMPO
			"C",; // X3_TIPO
			80,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Nome Titulo",; // X3_TITULO
			"Nome Titulo",; // X3_TITSPA
			"Nome Titulo",; // X3_TITENG
			"Nome do titulo",; // X3_DESCRIC
			"Nome do titulo",; // X3_DESCSPA
			"Nome do titulo",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€„€€€€€€€€€€",; // X3_USADO
			'',; // X3_RELACAO
			"",; // X3_F3
			0,; // X3_NIVEL
			"şA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"N",; // X3_BROWSE
			"V",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"N",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

dbSelectArea("SX3")
SX3->(DbSetOrder(1))	
SX3->(MsSeek("BAQ"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BAQ"
	cOrdem := SX3->X3_ORDEM
EndIf				
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"BAQ",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"BAQ_ESPCFM",; // X3_CAMPO
			"C",; // X3_TIPO
			03,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Cd. Esp. CFM",; // X3_TITULO
			"Cd. Esp. CFM",; // X3_TITSPA
			"Cd. Esp. CFM",; // X3_TITENG
			"Cd. Especialidade CFM",; // X3_DESCRIC
			"Cd. Especialidade CFM",; // X3_DESCSPA
			"Cd. Especialidade CFM",; // X3_DESCENG
			"@R 999",; // X3_PICTURE
			'EXISTCPO("BXW",M->BAQ_ESPCFM,1)',; // X3_VALID
			"€€€€„€€€€€€€€€€",; // X3_USADO
			'',; // X3_RELACAO
			"PLSBXY",; // X3_F3
			0,; // X3_NIVEL
			"şA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"N",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"N",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_

dbSelectArea("SX3")
SX3->(DbSetOrder(1))	
SX3->(MsSeek("BAU"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BAU"
	cOrdem := SX3->X3_ORDEM
EndIf				
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"BAU",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"BAU_NRCRNA",; // X3_CAMPO
			"C",; // X3_TIPO
			15,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Nr Cart Nac.",; // X3_TITULO
			"Nr Cart Nac.",; // X3_TITSPA
			"Nr Cart Nac.",; // X3_TITENG
			"Nr Cartao Nacional Saude",; // X3_DESCRIC
			"Nr Cartao Nacional Saude",; // X3_DESCSPA
			"Nr Cartao Nacional Saude",; // X3_DESCENG
			"@R 999999999999999",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€„€€€€€€€€€€",; // X3_USADO
			'',; // X3_RELACAO
			"",; // X3_F3
			0,; // X3_NIVEL
			"şA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"N",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"N",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"BAU",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"BAU_MATVID",; // X3_CAMPO
			"C",; // X3_TIPO
			08,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Matric. Vid.",; // X3_TITULO
			"Matric. Vid.",; // X3_TITSPA
			"Matric. Vid.",; // X3_TITENG
			"Matricula vida",; // X3_DESCRIC
			"Matricula vida",; // X3_DESCSPA
			"Matricula vida",; // X3_DESCENG
			"@R 99999999",; // X3_PICTURE
			'EXISTCPO("BTS",M->BAU_MATVID,1)',; // X3_VALID
			"€€€€„€€€€€€€€€€",; // X3_USADO
			'',; // X3_RELACAO
			"BYFPLS",; // X3_F3
			0,; // X3_NIVEL
			"şA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"N",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"N",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

dbSelectArea("SX3")
SX3->(DbSetOrder(1))	
SX3->(MsSeek("BB0"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BB0"
	cOrdem := SX3->X3_ORDEM
EndIf				
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"BB0",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"BB0_SEXO",; // X3_CAMPO
			"C",; // X3_TIPO
			1,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Sexo",; // X3_TITULO
			"Sexo",; // X3_TITSPA
			"Sexo",; // X3_TITENG
			"Sexo do profissional",; // X3_DESCRIC
			"Sexo do profissional",; // X3_DESCSPA
			"Sexo do profissional",; // X3_DESCENG
			"",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€„€€€€€€€€€€",; // X3_USADO
			'',; // X3_RELACAO
			"",; // X3_F3
			0,; // X3_NIVEL
			"şA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"N",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"0=Masculino;1=Feminino",; // X3_CBOX
			"0=Masculino;1=Feminino",; // X3_CBOXSPA
			"0=Masculino;1=Feminino",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"N",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"BB0",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"BB0_NRCRNA",; // X3_CAMPO
			"C",; // X3_TIPO
			15,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Nr Cart Nac.",; // X3_TITULO
			"Nr Cart Nac.",; // X3_TITSPA
			"Nr Cart Nac.",; // X3_TITENG
			"Nr Cartao Nacional Saude",; // X3_DESCRIC
			"Nr Cartao Nacional Saude",; // X3_DESCSPA
			"Nr Cartao Nacional Saude",; // X3_DESCENG
			"@R 999999999999999",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€„€€€€€€€€€€",; // X3_USADO
			'',; // X3_RELACAO
			"",; // X3_F3
			0,; // X3_NIVEL
			"şA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"N",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"N",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"BB0",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"BB0_DATNAS",; // X3_CAMPO
			"D",; // X3_TIPO
			8,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Data Nasc.",; // X3_TITULO
			"Data Nasc.",; // X3_TITSPA
			"Data Nasc.",; // X3_TITENG
			"Data de nascimento",; // X3_DESCRIC
			"Data de nascimento",; // X3_DESCSPA
			"Data de nascimento",; // X3_DESCENG
			"",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€„€€€€€€€€€€",; // X3_USADO
			'',; // X3_RELACAO
			"",; // X3_F3
			0,; // X3_NIVEL
			"şA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"N",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"N",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"BB0",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"BB0_DATVIN",; // X3_CAMPO
			"D",; // X3_TIPO
			8,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Data Vinculo",; // X3_TITULO
			"Data Vinculo",; // X3_TITSPA
			"Data Vinculo",; // X3_TITENG
			"Dt vinculo com operadora",; // X3_DESCRIC
			"Dt vinculo com operadora",; // X3_DESCSPA
			"Dt vinculo com operadora",; // X3_DESCENG
			"",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€„€€€€€€€€€€",; // X3_USADO
			'',; // X3_RELACAO
			"",; // X3_F3
			0,; // X3_NIVEL
			"şA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"N",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"N",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"BB0",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"BB0_TEL",; // X3_CAMPO
			"C",; // X3_TIPO
			15,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Telefone",; // X3_TITULO
			"Telefone",; // X3_TITSPA
			"Telefone",; // X3_TITENG
			"Numero do telefone",; // X3_DESCRIC
			"Numero do telefone",; // X3_DESCSPA
			"Numero do telefone",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€„€€€€€€€€€€",; // X3_USADO
			'',; // X3_RELACAO
			"",; // X3_F3
			0,; // X3_NIVEL
			"şA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"N",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"N",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"BB0",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"BB0_EMAIL",; // X3_CAMPO
			"C",; // X3_TIPO
			60,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"E-mail",; // X3_TITULO
			"E-mail",; // X3_TITSPA
			"E-mail",; // X3_TITENG
			"E-mail do profissional",; // X3_DESCRIC
			"E-mail do profissional",; // X3_DESCSPA
			"E-mail do profissional",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€„€€€€€€€€€€",; // X3_USADO
			'',; // X3_RELACAO
			"",; // X3_F3
			0,; // X3_NIVEL
			"şA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"N",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"N",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

SX3->(dbSetOrder(1))
For i := 1 To Len(aRegs)
	
	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf
	
	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])
	
	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")
	
	RecLock("SX3", lInclui)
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
Return('SX3 : ' + cTexto  + CHR(13) + CHR(10))


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ PlsAtuSX1³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PlsAtuSX1()
Local aRegs := {}
Local cPerg := ""

dbSelectArea("SX1")
SX1->(dbSetOrder(1))
cPerg := PADR("PLSM371",Len(SX1->X1_GRUPO))

aAdd(aRegs,{cPerg,"01","Operadora ?                   ","","","mv_ch0","C", 4,0,0,"G","          ","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","B89PLS","N","","","@!",""})
aAdd(aRegs,{cPerg,"02","Rede de Atendimento de ?      ","","","mv_ch1","C", 6,0,0,"G","          ","MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","","BAUPLS","N","","","@!",""})
aAdd(aRegs,{cPerg,"03","Rede de Atendimento ate ?     ","","","mv_ch2","C", 6,0,0,"G","NaoVazio()","MV_PAR03","","","","","","","","","","","","","","","","","","","","","","","","","BAUPLS","N","","","@!",""})
aAdd(aRegs,{cPerg,"04","Classe da Rede de Atendimento?","","","mv_ch3","C",99,0,0,"G","NaoVazio()","MV_PAR04","","","","","","","","","","","","","","","","","","","","","","","","","BYTPLS","N","","","@!",""})
aAdd(aRegs,{cPerg,"05","Tipo da Rede de Atend. ?      ","","","mv_ch4","N", 1,0,0,"C","          ","MV_PAR05","Fisico","","","","","Juridico","","","","","Ambos","","","","","","","","","","","","","","","N","","","@!",""})
aAdd(aRegs,{cPerg,"06","Considera RDA bloqueado ?     ","","","mv_ch5","N", 1,0,0,"C","          ","MV_PAR06","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","N","","","@!",""})
aAdd(aRegs,{cPerg,"07","Considera Esp. bloqueada ?    ","","","mv_ch6","N", 1,0,0,"C","          ","MV_PAR07","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","N","","","@!",""})
aAdd(aRegs,{cPerg,"08","Data de vinculo em?           ","","","mv_ch7","N", 1,0,0,"C","NaoVazio()","MV_PAR08","Dt.Inclusao","","","","","Dt Ini Serv","","","","","Dt Ini Contr","","","","","","","","","","","","","","","N","","","@!",""})
aAdd(aRegs,{cPerg,"09","Considera Cad. Profissional ? ","","","mv_ch8","N", 1,0,0,"C","          ","MV_PAR09","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","N","","","@!",""})
aAdd(aRegs,{cPerg,"10","Profissional de Saude de ?    ","","","mv_ch9","C", 6,0,0,"G","          ","MV_PAR10","","","","","","","","","","","","","","","","","","","","","","","","","BB0PLS","N","","","@!",""})
aAdd(aRegs,{cPerg,"11","Profissional de Saude ate ?   ","","","mv_cha","C", 6,0,0,"G","          ","MV_PAR11","","","","","","","","","","","","","","","","","","","","","","","","","BB0PLS","N","","","@!",""})
aAdd(aRegs,{cPerg,"12","Cons. Prof. Saude Bloqueado ? ","","","mv_chb","N", 1,0,0,"C","          ","MV_PAR12","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","N","","","@!",""})
aAdd(aRegs,{cPerg,"13","Considera CNS da Vida ?       ","","","mv_chc","N", 1,0,0,"C","          ","MV_PAR13","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","N","","","@!",""})
aAdd(aRegs,{cPerg,"14","Mensagem p/ ANS               ","","","mv_chd","C",99,0,0,"G","          ","MV_PAR14","","","","","","","","","","","","","","","","","","","","","","","","","","N","","","@!",""})
aAdd(aRegs,{cPerg,"15","Mensagem p/ ANS cont.         ","","","mv_che","C",99,0,0,"G","          ","MV_PAR15","","","","","","","","","","","","","","","","","","","","","","","","","","N","","","@!",""})
cTexto := "PLSM371"

PlsVldPerg(aRegs)

Return('SX1 : ' + cTexto + CHR(13) + CHR(10))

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
±±³Descri‡…o ³ Trata Empresa. VerIfica as Empresas para Atualizar         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function  UpdEmp(aRecnoSM0,lOpen)
Local cVar     := Nil
Local oDlg     := Nil
Local cTitulo  := STR0027  //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := Nil
Local bCode    := {||oDlg:End(),Processa({|lEnd| PLSProc(@lEnd,aRecnoSM0,lOpen)},STR0008,STR0009,.F.)} //"Processando","Aguarde, processando preparação dos arquivos"
Local nI       := 0
Local aRecSM0  := {}
Private lChk   := .F.
Private oLbx   := Nil

If ( lOpen := MyOpenSm0Ex() )
	dbSelectArea("SM0")
	dbGotop()	
	aRecSM0:=FWLoadSM0()	
	
	For nI := 1 to  len(aRecSM0)
		Aadd(aRecnoSM0,{lMark,aRecSM0[nI][1],aRecSM0[nI][6],aRecSM0[nI][2],aRecSM0[nI][3],aRecSM0[nI][4],aRecSM0[nI][5],aRecSM0[nI][7],aRecSM0[nI][12]})
	Next nI

	If Len( aRecnoSM0 ) == 0
		Aviso( cTitulo, STR0028, {"Ok"} ) //"Nao existe bancos a consultar"
		Return
	EndIf
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,550 PIXEL
	
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER " ","Filial","Descricao", "Codigo",/*"Empresa","Unidade",*/"Filial","Descricao","Recno" ;
	SIZE 250,095 OF oDlg PIXEL ON dblClick(aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1],oLbx:Refresh())
	
	oLbx:SetArray( aRecnoSM0)
	oLbx:bLine := {|| {IIf(aRecnoSM0[oLbx:nAt,1],oOk,oNo),;
	aRecnoSM0[oLbx:nAt,2],;
	aRecnoSM0[oLbx:nAt,3],;
	aRecnoSM0[oLbx:nAt,4],;
	aRecnoSM0[oLbx:nAt,7],;
	aRecnoSM0[oLbx:nAt,8],;
	Alltrim(Str(aRecnoSM0[oLbx:nAt,9]))}}

	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  STR0029 SIZE 60,007 PIXEL OF oDlg ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
	
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ PlsAtuSX2³ Autor ³ TOTVS S/A             ³ Data ³ 13/05/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PlsAtuSX2()
Local aArea   := GetArea()
Local i       := 0
Local j       := 0
Local aRegs   := {}
Local cTexto  := ''
Local lInclui := .F.
Local cEmpr	  := ""
Local cPath	  := ""

dbSelectArea( 'SX2' )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

aRegs  := {}
AADD(aRegs,{"BXW",; // X2_CHAVE
			cPath,; // X2_PATH
			"BXW"+cEmpr,; // X2_ARQUIVO
			"Titulação CFM",; // X2_NOME
			"Titulação CFM",; // X2_NOMESPA
			"Titulação CFM",; // X2_NOMEENG
			"",; // X2_ROTINA
			"C",; // X2_MODO
			'C',; // X2_MODOUN
			'C',; // X2_MODOEMP
			0,; // X2_DELET
			"",; // X2_TTS
			"BXW_FILIAL+BXW_CODIGO",; // X2_UNICO
			"N",; // X2_PYME
			33,; // X2_MODULO
			"BXW_CODIGO+BXW_DESCRI"}) // X2_DISPLAY

AADD(aRegs,{"BXY",;
			cPath,;
			"BXY"+cEmpr,;
			"Especialidades CFM",;
			"Especialidades CFM",;
			"Especialidades CFM",;
			"",;
			"C",;
			'C',;
			'C',;
			00,;
			"",;
			"BXY_FILIAL+BXY_CODIGO",;
			"N",;
			33,;
			"BXY_CODIGO+BXY_DESCRI"})

SX2->(dbSetOrder(1))

For i := 1 To Len(aRegs)
	
	SX2->(dbSetOrder(1))
	lInclui := !DbSeek(aRegs[i, 1])
	
	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")
	
	RecLock("SX2", lInclui)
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
Return('SX2 : ' + cTexto  + CHR(13) + CHR(10))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ PlsAtuSIX³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PlsAtuSIX()
Local aArea 		:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

aRegs  := {}
AADD(aRegs,{"BXW","1","BXW_FILIAL+BXW_CODIGO","Filial+Codigo","Filial+Codigo","Filial+Codiogo","S","","","S"})
AADD(aRegs,{"BXW","2","BXW_FILIAL+BXW_DESCRI","Filial+Titulo","Filial+Titulo","Filial+Titulo","S","","","S"})
AADD(aRegs,{"BXY","1","BXY_FILIAL+BXY_CODIGO","Filial+Codigo","Filial+Codigo","Filial+Codiogo","S","","","S"})
AADD(aRegs,{"BXY","2","BXY_FILIAL+BXY_DESCRI","Filial+Especialidade","Filial+Especialidade","Filial+Especialidade","S","","","S"})

dbSelectArea("SIX")
dbSetOrder(1)

For i := 1 To Len(aRegs)
	
	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf
	
	dbSetOrder(1)
	lInclui := !DbSeek(aRegs[i, 1] + aRegs[i, 2])
	
	If lInclui
		cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")
		
		RecLock("SIX", lInclui)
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
	Else
		cTexto += "Já atualizado" + CHR(13) + CHR(10)
	EndIf
Next i

RestArea(aArea)

Return('SIX : ' + cTexto + CHR(13) + CHR(10))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ PlsAtuSXB³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSAtuSXB()
Local aSXB   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
LOCAL cTexto	:= ''

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}

SXB->( dbSetorder(01) )
If !SXB->( dbSeek("PLSBXW") )

	aAdd(aSXB,{	"PLSBXW",;// ALIAS
			"1",;// TIPO
			"01",;// SEQUENCIA
			"DB",;// COLUNA
			"Titulacoes CFM",;// DESCRICAO
			"",;// DESCRICAO SPA
			"",;// DESCRICAL ENG
			"BXW",;// CONTEUDO
			''})// CONTEUDO WEB

	aAdd(aSXB,{	"PLSBXW",;// ALIAS
			"2",;// TIPO
			"01",;// SEQUENCIA
			"01",;// COLUNA
			"Filial+Codigo",;// DESCRICAO
			"",;// DESCRICAO SPA
			"",;// DESCRICAL ENG
			"",;// CONTEUDO
			''})// CONTEUDO WEB

	aAdd(aSXB,{	"PLSBXW",;// ALIAS
			"2",;// TIPO
			"02",;// SEQUENCIA
			"02",;// COLUNA
			"Filial+Titulo",;// DESCRICAO
			"",;// DESCRICAO SPA
			"",;// DESCRICAL ENG
			"",;// CONTEUDO
			''})// CONTEUDO WEB

	aAdd(aSXB,{	"PLSBXW",;// ALIAS
			"3",;// TIPO
			"01",;// SEQUENCIA
			"01",;// COLUNA
			"Cadastra Novo",;// DESCRICAO
			"",;// DESCRICAO SPA
			"",;// DESCRICAL ENG
			"01",;// CONTEUDO
			''})// CONTEUDO WEB

	aAdd(aSXB,{	"PLSBXW",;// ALIAS
			"4",;// TIPO
			"01",;// SEQUENCIA
			"01",;// COLUNA
			"Codigo",;// DESCRICAO
			"",;// DESCRICAO SPA
			"",;// DESCRICAL ENG
			"BXW_CODIGO",;// CONTEUDO
			''})// CONTEUDO WEB

	aAdd(aSXB,{	"PLSBXW",;// ALIAS
			"4",;// TIPO
			"01",;// SEQUENCIA
			"02",;// COLUNA
			"Titulo",;// DESCRICAO
			"",;// DESCRICAO SPA
			"",;// DESCRICAL ENG
			"BXW_DESCRI",;// CONTEUDO
			''})// CONTEUDO WEB

	aAdd(aSXB,{	"PLSBXW",;// ALIAS
			"4",;// TIPO
			"02",;// SEQUENCIA
			"01",;// COLUNA
			"Código",;// DESCRICAO
			"",;// DESCRICAO SPA
			"",;// DESCRICAL ENG
			"BXW_CODIGO",;// CONTEUDO
			''})// CONTEUDO WEB

	aAdd(aSXB,{	"PLSBXW",;// ALIAS
			"4",;// TIPO
			"02",;// SEQUENCIA
			"02",;// COLUNA
			"Título",;// DESCRICAO
			"",;// DESCRICAO SPA
			"",;// DESCRICAL ENG
			"BXW_DESCRI",;// CONTEUDO
			''})// CONTEUDO WEB

	aAdd(aSXB,{	"PLSBXW",;// ALIAS
			"5",;// TIPO
			"01",;// SEQUENCIA
			"",;// COLUNA
			"",;// DESCRICAO
			"",;// DESCRICAO SPA
			"",;// DESCRICAL ENG
			"BXW->BXW_CODIGO",;// CONTEUDO
			''})// CONTEUDO WEB

cTexto := "A consulta PLSBXW foi criada com sucesso..."+CHR(13)+CHR(10)

EndIf

If !SXB->( dbSeek("PLSBXY") )

	aAdd(aSXB,{	"PLSBXY",;// ALIAS
			"1",;// TIPO
			"01",;// SEQUENCIA
			"DB",;// COLUNA
			"Especialidades CFM",;// DESCRICAO
			"",;// DESCRICAO SPA
			"",;// DESCRICAL ENG
			"BXY",;// CONTEUDO
			''})// CONTEUDO WEB

	aAdd(aSXB,{	"PLSBXY",;// ALIAS
			"2",;// TIPO
			"01",;// SEQUENCIA
			"01",;// COLUNA
			"Filial+Codigo",;// DESCRICAO
			"",;// DESCRICAO SPA
			"",;// DESCRICAL ENG
			"",;// CONTEUDO
			''})// CONTEUDO WEB

	aAdd(aSXB,{	"PLSBXY",;// ALIAS
			"2",;// TIPO
			"02",;// SEQUENCIA
			"02",;// COLUNA
			"Filial+Especialidade",;// DESCRICAO
			"",;// DESCRICAO SPA
			"",;// DESCRICAL ENG
			"",;// CONTEUDO
			''})// CONTEUDO WEB

	aAdd(aSXB,{	"PLSBXY",;// ALIAS
			"3",;// TIPO
			"01",;// SEQUENCIA
			"01",;// COLUNA
			"Cadastra Novo",;// DESCRICAO
			"",;// DESCRICAO SPA
			"",;// DESCRICAL ENG
			"01",;// CONTEUDO
			''})// CONTEUDO WEB

	aAdd(aSXB,{	"PLSBXY",;// ALIAS
			"4",;// TIPO
			"01",;// SEQUENCIA
			"01",;// COLUNA
			"Codigo",;// DESCRICAO
			"",;// DESCRICAO SPA
			"",;// DESCRICAL ENG
			"BXY_CODIGO",;// CONTEUDO
			''})// CONTEUDO WEB

	aAdd(aSXB,{	"PLSBXY",;// ALIAS
			"4",;// TIPO
			"01",;// SEQUENCIA
			"02",;// COLUNA
			"Especialidade",;// DESCRICAO
			"",;// DESCRICAO SPA
			"",;// DESCRICAL ENG
			"BXY_DESCRI",;// CONTEUDO
			''})// CONTEUDO WEB

	aAdd(aSXB,{	"PLSBXY",;// ALIAS
			"4",;// TIPO
			"02",;// SEQUENCIA
			"01",;// COLUNA
			"Código",;// DESCRICAO
			"",;// DESCRICAO SPA
			"",;// DESCRICAL ENG
			"BXY_CODIGO",;// CONTEUDO
			''})// CONTEUDO WEB

	aAdd(aSXB,{	"PLSBXY",;// ALIAS
			"4",;// TIPO
			"02",;// SEQUENCIA
			"02",;// COLUNA
			"Especialidade",;// DESCRICAO
			"",;// DESCRICAO SPA
			"",;// DESCRICAL ENG
			"BXY_DESCRI",;// CONTEUDO
			''})// CONTEUDO WEB

	aAdd(aSXB,{	"PLSBXY",;// ALIAS
			"5",;// TIPO
			"01",;// SEQUENCIA
			"",;// COLUNA
			"",;// DESCRICAO
			"",;// DESCRICAO SPA
			"",;// DESCRICAL ENG
			"BXY->BXY_CODIGO",;// CONTEUDO
			''})// CONTEUDO WEB

cTexto += "A consulta PLSBXY foi criada com sucesso..."+CHR(13)+CHR(10)

EndIf
			
ProcRegua(Len(aSXB))

dbSelectArea("SXB")
SXB->(DbSetOrder(1))
For i:= 1 To Len(aSXB)
	RecLock("SXB",.T.)
	
	For j:=1 To Len(aSXB[i])
		If !Empty(FieldName(FieldPos(aEstrut[j]))) .And. aSXB[i,j] != NIL
			FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
		EndIf
	Next j
	
	dbCommit()
	MsUnLock()
	IncProc("Atualizando consultas padroes...")
Next i

Return(cTexto)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ Titulacao³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Titulacao()
Local nFor := 0
Local cTexto := ""
Local aTitulos := {	{"1","ACUPUNTURA"},;
					{"2","ALERGIA e IMUNOLOGIA"},;
					{"3","ANESTESIOLOGIA"},;
					{"4","ANGIOLOGIA"},;
					{"5","CANCEROLOGIA/CANCEROLOGIA CLINICA"},;
					{"6","CANCEROLOGIA/CANCEROLOGIA CIRURGICA"},;
					{"7","CANCEROLOGIA/CANCEROLOGIA PEDIATRICA"},;
					{"8","CARDIOLOGIA"},;
					{"9","CIRURGIA CARDIOVASCULAR"},;
					{"10","CIRURGIA DA MAO"},;
					{"11","CIRURGIA DE CABECA E PESCOCO"},;
					{"12","CIRURGIA DO APARELHO DIGESTIVO"},;
					{"13","CIRURGIA GERAL"},;
					{"14","CIRURGIA PEDIATRICA"},;
					{"15","CIRURGIA PLASTICA"},;
					{"16","CIRURGIA TORAXICA"},;
					{"17","CIRURGIA VASCULAR"},;
					{"18","CLINICA RDA"},;
					{"19","COLOPROCTOLOGIA"},;
					{"20","DERMATOLOGIA"},;
					{"21","ENDOCRINOLOGIA E METABOLOGIA"},;
					{"22","ENDOSCOPIA"},;
					{"23","GASTROENTEROLOGIA"},;
					{"24","GENETICA RDA"},;
					{"25","GERIATRIA"},;
					{"26","GINECOLOGIA E OBSTETRICIA"},;
					{"27","HEMATOLOGIA E HEMOTERAPIA"},;
					{"28","HOMEOPATIA"},;
					{"29","INFECTOLOGIA"},;
					{"30","MASTOLOGIA"},;
					{"31","MEDICINA DE FAMILIA E COMUNIDADE"},;
					{"32","MEDICINA DO TRABALHO"},;
					{"33","MEDICINA DE TRAFEGO"},;
					{"34","MEDICINA ESPORTIVA"},;
					{"35","MEDICINA FISICA E REABILITACAO"},;
					{"36","MEDICINA INTENSIVA"},;
					{"37","MEDICINA LEGAL E PERICIA"},;
					{"38","MEDICINA NUCLEAR"},;
					{"39","MEDICINA PREVENTIVA E SOCIAL"},;
					{"40","NEFROLOGIA"},;
					{"41","NEUROCIRURGIA"},;
					{"42","NEUROLOGIA"},;
					{"43","NUTROLOGIA"},;
					{"44","OFTALMOLOGIA"},;
					{"45","ORTOPEDIA E TRAUMATOLOGIA"},;
					{"46","OTORRINOLARINGOLOGIA"},;
					{"47","PATOLOGIA"},;
					{"48","PATOLOGIA CLINICA/MEDICINA LABORATORIAL"},;
					{"49","PEDIATRIA"},;
					{"50","PNEUMOLOGIA"},;
					{"51","PSIQUIATRIA"},;
					{"52","RADIOLOGIA E DIAGNOSTICO POR IMAGEM"},;
					{"53","DIAGNOSTICO POR IMAGEM - ULTRASSONOGRAFIA GERAL"},;
					{"54","DIAGNOSTICO POR IMAGEM - RADIOLOGIA INTERVENCIONISTA E ANGIORRADIOLOGIA"},;
					{"55","RADIOTERAPIA"},;
					{"56","REUMATOLOGIA"},;
					{"57","UROLOGIA"}}

dbSelectArea("BXW")
BXW->(dbGoTop())

If BXW->(Eof())

	For nFor := 1 To Len(aTitulos)

		BXW->(RecLock("BXW",.T.))
		BXW->BXW_FILIAL := ""
		BXW->BXW_CODIGO := PADL(aTitulos[nFor,1],3,'0')
		BXW->BXW_DESCRI := aTitulos[nFor,2]
		BXW->(msUnLock())

	Next nFor

	cTexto := "Incluído registros de titulações."

EndIf

BXW->(dbCloseArea())

Return cTexto+CHR(13)+CHR(10)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³Especialid³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Especialid()
Local nFor := 0
Local cTexto := ""
Local aEspec := {{"1","Acupuntura"},;
{"2","Alergia e Imunologia"},;
{"3","Anestesiologia"},;
{"4","Angiologia"},;
{"5","Cancerologia"},;
{"6","Cardiologia"},;
{"7","Cirurgia Cardiovascular"},;
{"8","Cirurgia da Mão"},;
{"9","Cirurgia de Cabeça e Pescoço"},;
{"10","Cirurgia do Aparelho Digestivo"},;
{"11","Cirurgia Geral"},;
{"12","Cirurgia Pediatrica"},;
{"13","Cirurgia Plastica"},;
{"14","Cirurgia Toracica"},;
{"15","Cirurgia Vascular"},;
{"16","Clinica RDA"},;
{"17","Coloproctologia"},;
{"18","Dermatologia"},;
{"19","Endocrinologia e Metabologia"},;
{"20","Endoscopia"},;
{"21","Gastroenterologia"},;
{"22","Genetica RDA"},;
{"23","Geriatria"},;
{"24","Ginecologia e Obstetricia"},;
{"25","Hematologia e Hemoterapia"},;
{"26","Homeopatia"},;
{"27","Infectologia"},;
{"28","Mastologia"},;
{"29","Medicina de Familia e Comunidade"},;
{"30","Medicina do Trabalho"},;
{"31","Medicina de Trafego"},;
{"32","Medicina Esportiva"},;
{"33","Medicina Fisica e Reabilitacao"},;
{"34","Medicina Intensiva"},;
{"35","Medicina Legal e Pericia"},;
{"36","Medicina Nuclear"},;
{"37","Medicina Preventiva e Social"},;
{"38","Nefrologia"},;
{"39","Neurocirurgia"},;
{"40","Neurologia"},;
{"41","Nutrologia"},;
{"42","Oftalmologia"},;
{"43","Ortopedia e Traumatologia"},;
{"44","Otorrinolaringologia"},;
{"45","Patologia"},;
{"46","Patologia Clinica/Medicina Laboratorial"},;
{"47","Pediatria"},;
{"48","Pneumologia"},;
{"49","Psiquiatria"},;
{"50","Radiologia e Diagnostico por Imagem"},;
{"51","Radioterapia"},;
{"52","Reumatologia"},;
{"53","Urologia"},;
{"54","Administracao em Saude"},;
{"55","Alergia e Imunologia Pediatrica"},;
{"56","Angiorradiologia e Cirurgia Endovascular"},;
{"57","Atendimento ao Queimado"},;
{"58","Cardiologia Pediatrica"},;
{"59","Cirurgia Cranio-Maxilo-Facial"},;
{"60","Cirurgia do Trauma"},;
{"61","Cirurgia Videolaparoscopia"},;
{"62","Citopatologia"},;
{"63","Densitometria Ossea"},;
{"64","Dor"},;
{"65","Ecocardiografia"},;
{"66","Ecografia Vascular com Doppler"},;
{"67","Eletrofisiologia Clinica Invasiva"},;
{"68","Endocrinologia Pediatrica"},;
{"69","Endoscopia Digestiva"},;
{"70","Endoscopia Ginecologia"},;
{"71","Endoscopia Respiratoria"},;
{"72","Ergometria"},;
{"73","Foniatria"},;
{"74","Gastroenterologia Pediatrica"},;
{"75","Hansenologia"},;
{"76","Hematologia e Hemoterapia Pediatrica"},;
{"77","Hemodinamica e Cardiologia Intervencionista"},;
{"78","Hepatologia"},;
{"79","Infectologia Hospitalar"},;
{"80","Infectologia Pediatrica"},;
{"81","Mamografia"},;
{"82","Medicina de Urgencia"},;
{"83","Medicina do Adolescente"},;
{"84","Medicina do Sono"},;
{"85","Medicina Fetal"},;
{"86","Medicina Intensiva Pediatrica"},;
{"87","Medicina Paliativa"},;
{"88","Medicina Tropical"},;
{"89","Nefrologia Pediatrica"},;
{"90","Neonatologia"},;
{"91","Neurofisiologia Clinica"},;
{"92","Neurologia Pediatrica"},;
{"93","Neurorradiologia"},;
{"94","Nutricao Parenteral e Enteral"},;
{"95","Nutricao Parenteral e Enteral Pediatrica"},;
{"96","Nutrologia Pediatrica"},;
{"97","Pneumologia Pediatrica"},;
{"98","Psicogeriatria"},;
{"99","Psicoterapia"},;
{"100","Psiquiatria da Infancia e Adolescencia"},;
{"101","Psiquiatria Forense"},;
{"102","Radiologia Intervencionista e Angiorradiologia"},;
{"103","Reumatologia Pediatrica"},;
{"104","Sexologia"},;
{"105","Toxicologia"},;
{"106","Transplante de Medula Ossea"},;
{"107","Ultrassonografia em Ginecologia e Obstetrica"}}

dbSelectArea("BXY")
BXY->(dbGoTop())

If BXY->(Eof())

	For nFor := 1 To Len(aEspec)

		BXY->(RecLock("BXY",.T.))
		BXY->BXY_FILIAL := ""
		BXY->BXY_CODIGO := PADL(aEspec[nFor,1],3,'0')
		BXY->BXY_DESCRI := aEspec[nFor,2]
		BXY->(msUnLock())

	Next nFor

	cTexto := "Incluído registros de especialidades."

EndIf

BXY->(dbCloseArea())

Return cTexto+CHR(13)+CHR(10)
             
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³PLSAtuHlp º Autor ³ TOTVS S/A          º Data ³  13/05/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao dos Helps de Campos    ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuHlp()
Local cTexto := ""

PutSx1Help("P.PLSM37101.",{"Informe o código da operadora de planos","que deseja informar no Cadastro de pro","fissionais prestadores"},{},{})
PutSx1Help("P.PLSM37102.",{"Informe o código do limite inferior do ","intervalo de RDAs a serem considerados"},{},{})
PutSx1Help("P.PLSM37103.",{"Informe o código do limite superior do ","intervalo de RDAs a serem considerados"},{},{})
PutSx1Help("P.PLSM37104.",{"Marque quais as classe de RDAs devem ser","considerados para geração do arquivo CPM"},{},{})
PutSx1Help("P.PLSM37105.",{"Informe o tipo de RDA, F=Fisica J=Juridi","ca ou para A=Ambos"},{},{})
PutSx1Help("P.PLSM37106.",{"Informe se deseja informar no arquivo as","RDAs bloqueadas (BAU_DATBLO)"},{},{})
PutSx1Help("P.PLSM37107.",{"Informe se deseja informar no arquivo es","pecialidades cadastradas para a RDA, mas","que se encontram bloqueadas (BBF_DATBLO)"},{},{})
PutSx1Help("P.PLSM37108.",{"Informe de qual campo deseja fazer a lei","tura do início do vínculo da RDA com a ","operadora"},{},{})
PutSx1Help("P.PLSM37109.",{"Informe S=Sim para que o cadastro de Pro","fissional (BB0) também seja considerado ","na geração do arquivo"},{},{})
PutSx1Help("P.PLSM37110.",{"Informe o código do limite inferior do  ","intervalo de profissionais a serem consi","derados na geração do arquivo"},{},{})
PutSx1Help("P.PLSM37111.",{"Informe o código do limite superior do  ","intervalo de profissionais a serem consi","derados na geração do arquivo"},{},{})
PutSx1Help("P.PLSM37112.",{"Informe S=Sim para considerar ou N=Não  ","para não considerar profissionais (BB0) ","bloqueado (BB0_DATBLO)"},{},{})
PutSx1Help("P.PLSM37113.",{"Informe S=Sim para considerar CNS infor ","mado no cadastro de Vidas(BTS) Qdo não  ","informado no cadastro de RDA/Prof. Sau"},{},{})
PutSx1Help("P.PLSM37114.",{"Informe a primeira parte da mensagem que","será enviada pelo arquivo à ANS.       ","Não obrigatório."},{},{})
PutSx1Help("P.PLSM37115.",{"Informe a segunda parte da mensagem que ","será enviada pelo arquivo à ANS.       ","Não obrigatório."},{},{})

cTexto := 'Atualização dos helps das perguntas' + CRLF

PutHelp("PBXW_FILIAL",{"Filial do sistema"}, {},{},.T.)
PutHelp("PBXW_CODIGO",{"Informe o código para identificar essa ","titulação"},{},{},.T.)
PutHelp("PBXW_DESCRI",{"Informe o nome que identifica essa ", "titulação"}, {},{},.T.)
PutHelp("PBXY_FILIAL",{"Filial do sistema"}, {},{},.T.)
PutHelp("PBXY_CODIGO",{"Informe o código para identificar essa","especialidade do CFM"},{},{},.T.)
PutHelp("PBXY_DESCRI",{"Informe o nome que identifica essa espe","cialidade do CFM"},{},{},.T.)
PutHelp("PBLJ_ORGREG",{"Selecione o órgão regulador da formação","profissional"},{},{},.T.)
PutHelp("PBLJ_CODTIT",{"Selecione a Titulação CFM correspondente","a esta formação profissional"},{},{},.T.)
PutHelp("PBLJ_DESTIT",{"Descrição correspondente ao código da ti","tulação informada"},{},{},.T.)
PutHelp("PBAQ_ESPCFM",{"Código da especialidade equivalente reco","nhecida pelo CFM"},{},{},.T.)
PutHelp("PBAU_MATVID",{"Selecione a matrícula da vida do benefi","ciário cadastrado no Plano de Saúde"},{},{},.T.)
PutHelp("PBAU_NRCRNA",{"Nº do Cartão Nacional de Saúde da RDA"}, {},{},.T.)
PutHelp("PBB0_SEXO"  ,{"Sexo do profissional de saúde"}, {},{},.T.)
PutHelp("PBB0_NRCRNA",{"Número do Cartão Nacional de Saúde do ","profissional de saúde"},{},{},.T.)
PutHelp("PBB0_DATNAS",{"Data de nascimento do profissional de ","saúde"},{},{},.T.)
PutHelp("PBB0_DATVIN",{"Data início do vínculo do profissional","de saúde com a operadora"},{},{},.T.)
PutHelp("PBB0_TEL"   ,{"Telefone para contato com o profissional","de saúde"},{},{},.T.)
PutHelp("PBB0_EMAIL" ,{"E-mail do profissional de saúde"}, {},{},.T.)

cTexto += 'Atualização dos helps de campos' + CRLF

Return cTexto