#include "PROTHEUS.CH"
#INCLUDE "UPDGHPAD.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLS0F  ³ Autor ³ Microsiga             ³ Data ³ 04/02/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Alteracoes referentes a Grupo Redutor de Custos             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPLS                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDPLS0F()
Local nOpca       := 0
Local lOpen       := .F.
Local aSays       := {}
Local aButtons 	  := {}
Local aRecnoSM0   := {}
Private aArqUpd	  := {}
Private aREOPEN	  := {}
Private cCadastro := "Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "UPDPLS0F"
Private cFNC      := "00000002286/2011"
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
aadd(aSays,"dados, banco de dados e demais ajustes referentes à FNC:")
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
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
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
		
		IncProc("Analisando Arquivo de Índices...")
		ProcessMessage()
		cTexto += PLSAtuSIX()
		
		IncProc("Analisando Arquivo de Tabelas...")
		ProcessMessage()
		cTexto += PLSAtuSX2()
		
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()
		cTexto += PLSAtuSX3()
		
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()
		cTexto += PLSAtuSXB()
		
		IncProc("Analisando Arquivo de Perguntas...")
		ProcessMessage()
		cTexto += PLSAtuSX1()
		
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
±±³Fun‡ao    ³ PlsAtuSX2³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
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
AADD(aRegs,{"B65",; // X2_CHAVE
			cPath,; // X2_PATH
			"B65"+cEmpr,; // X2_ARQUIVO
			"Grupo Redutor",; // X2_NOME
			"Grupo Redutor",; // X2_NOMESPA
			"Grupo Redutor",; // X2_NOMEENG
			"",; // X2_ROTINA
			"C",; // X2_MODO
			"E",; // X2_MODOUN
			"E",; // X2_MODOEMP
			00,; // X2_DELET
			"",; // X2_TTS
			"",; // X2_UNICO
			"N",; // X2_PYME
			33,; // X2_MODULO
			""}) // X2_DISPLAY
AADD(aRegs,{"B66",;
			cPath,;
			"B66"+cEmpr,;
			"Grupo Redutor - Itens",;
			"Grupo Redutor - Itens",;
			"Grupo Redutor - Itens",;
			"",;
			"C",;
			"E",;
			"E",;
			00,;
			"",;
			"",;
			"N",;
			33,;
			""})

dbSetOrder(1)

For i := 1 To Len(aRegs)
	
	dbSetOrder(1)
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
±±³Fun‡ao    ³ PlsAtuSX3³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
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

aRegs  := {}
AADD(aRegs,{"B65",; // X3_
			cOrdem,; // X3_
			"B65_FILIAL",; // X3_
			"C",; // X3_
			FWSIZEFILIAL(),; // X3_
			00,; // X3_
			"Filial",; // X3_
			"Filial",; // X3_
			"Filial",; // X3_
			"Filial do Sistema",; // X3_
			"Filial do Sistema",; // X3_
			"Filial do Sistema",; // X3_
			"",; // X3_
			"",; // X3_
			"€€€€€€€€€€€€€€€",; // X3_USADO
			"",; // X3_
			"",; // X3_
			01,; // X3_
			"€€",; // X3_
			"",; // X3_
			"",; // X3_
			"",; // X3_
			"N",; // X3_
			"",; // X3_
			"",; // X3_
			"",; // X3_
			"",; // X3_
			"",; // X3_
			"",; // X3_
			"",; // X3_
			"",; // X3_
			"",; // X3_
			"",; // X3_
			"033",; // X3_
			"",; // X3_
			"N",; // X3_
			"",; // X3_
			"",; // X3_
			"N",; // X3_
			"N",; // X3_
			"N",; // X3_
			"",; // X3_
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)
AADD(aRegs,{"B65",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B65_CODIGO",; // X3_CAMPO
			"C",; // X3_TIPO
			04,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Cd. Grp. Red",; // X3_TITULO
			"Cd. Grp. Red",; // X3_TITSPA
			"Cd. Grp. Red",; // X3_TITENG
			"Codigo da Grupo Redutor",; // X3_DESCRIC
			"Codigo da Grupo Redutor",; // X3_DESCSPA
			"Codigo da Grupo Redutor",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€",; // X3_USADO
			'GETSX8NUM("B65","B65_CODIGO")',; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"şA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"",; // X3_PROPRI
			"S",; // X3_BROWSE
			"V",; // X3_VISUAL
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
AADD(aRegs,{"B65",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B65_CODINT",; // X3_CAMPO
			"C",; // X3_TIPO
			04,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Operadora",; // X3_TITULO
			"Operadora",; // X3_TITSPA
			"Operadora",; // X3_TITENG
			"Codigo da Operadora",; // X3_DESCRIC
			"Codigo da Operadora",; // X3_DESCSPA
			"Codigo da Operadora",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€",; // X3_USADO
			"PLSINTPAD()",; // X3_RELACAO
			"B89PLS",; // X3_F3
			01,; // X3_NIVEL
			"şA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"",; // X3_PROPRI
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
AADD(aRegs,{"B65",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B65_DESCRI",; // X3_CAMPO
			"C",; // X3_TIPO
			40,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Grp. Redudor",; // X3_TITULO
			"Grp. Redudor",; // X3_TITSPA
			"Grp. Redudor",; // X3_TITENG
			"Descricao grupo redutor",; // X3_DESCRIC
			"Descricao grupo redutor",; // X3_DESCSPA
			"Descricao grupo redutor",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€",; // X3_USADO
			"",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"şA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"",; // X3_PROPRI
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
AADD(aRegs,{"B65",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B65_PERPRI",; // X3_CAMPO
			"N",; // X3_TIPO
			17,; // X3_TAMANHO
			02,; // X3_DECIMAL
			"% Principal",; // X3_TITULO
			"% Principal",; // X3_TITSPA
			"% Principal",; // X3_TITENG
			"% principal do gr. red.",; // X3_DESCRIC
			"% principal do gr. red.",; // X3_DESCSPA
			"% principal do gr. red.",; // X3_DESCENG
			"@E 999,999,999.99",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€",; // X3_USADO
			"100",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"şA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"",; // X3_PROPRI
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
AADD(aRegs,{"B65",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B65_PERSUB",; // X3_CAMPO
			"N",; // X3_TIPO
			17,; // X3_TAMANHO
			02,; // X3_DECIMAL
			"% Subsequen",; // X3_TITULO
			"% Subsequen",; // X3_TITSPA
			"% Subsequen",; // X3_TITENG
			"% P/ Even. Subsequentes",; // X3_DESCRIC
			"% P/ Even. Subsequentes",; // X3_DESCSPA
			"% P/ Even. Subsequentes",; // X3_DESCENG
			"@E 999,999,999.99",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€",; // X3_USADO
			"",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"şA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"",; // X3_PROPRI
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
			
cOrdem := "01"
AADD(aRegs,{"B66",; // X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B66_FILIAL",; // X3_CAMPO
			"C",; // X3_TIPO
			FWSIZEFILIAL(),; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Filial",; // X3_TITULO
			"Filial",; // X3_TITSPA
			"Filial",; // X3_TITENG
			"Filial do Sistema",; // X3_DESCRIC
			"Filial do Sistema",; // X3_DESCSPA
			"Filial do Sistema",; // X3_DESCENG
			"",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€€",; // X3_USADO			
			"",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"",; // X3_PROPRI
			"",; // X3_BROWSE
			"",; // X3_VISUAL
			"",; // X3_CONTEXT
			"€",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"033",; // X3_GRPSXG
			"",; // X3_FOLDER
			"",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)
AADD(aRegs,{"B66",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B66_CODIGO",; // X3_CAMPO
			"C",; // X3_TIPO
			04,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Cd. Grp. Red",; // X3_TITULO
			"Cd. Grp. Red",; // X3_TITSPA
			"Cd. Grp. Red",; // X3_TITENG
			"Codigo da Grupo Redutor",; // X3_DESCRIC
			"Codigo da Grupo Redutor",; // X3_DESCSPA
			"Codigo da Grupo Redutor",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€",; // X3_USADO
			"",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"şA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"",; // X3_PROPRI
			"S",; // X3_BROWSE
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
AADD(aRegs,{"B66",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B66_CODTAB",; // X3_CAMPO
			"C",; // X3_TIPO
			02,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Tp.Pad.Saude",; // X3_TITULO
			"Tp.Pad.Saude",; // X3_TITSPA
			"Tp.Pad.Saude",; // X3_TITENG
			"Cod. Tipo Tabela",; // X3_DESCRIC
			"Cod. Tipo Tabela",; // X3_DESCSPA
			"Cod. Tipo Tabela",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€",; // X3_USADO
			"",; // X3_RELACAO
			"B41PLS",; // X3_F3
			01,; // X3_NIVEL
			"şA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"",; // X3_PROPRI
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
AADD(aRegs,{"B66",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B66_CODPSA",; // X3_CAMPO
			"C",; // X3_TIPO
			16,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Cod.Tab.Pad.",; // X3_TITULO
			"Cod.Tab.Pad.",; // X3_TITSPA
			"Cod.Tab.Pad.",; // X3_TITENG
			"Cod. Tabela Padrao",; // X3_DESCRIC
			"Cod. Tabela Padrao",; // X3_DESCSPA
			"Cod. Tabela Padrao",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"PL476PRO()",; // X3_VALID
			"€€€€€€€€€€€€€€",; // X3_USADO
			"",; // X3_RELACAO
			"B66PRO",; // X3_F3
			01,; // X3_NIVEL
			"şA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"",; // X3_PROPRI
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
AADD(aRegs,{"B66",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B66_DESPRO",; // X3_CAMPO
			"C",; // X3_TIPO
			230,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Desc.Tb.Pd.",; // X3_TITULO
			"Desc.Tb.Pd.",; // X3_TITSPA
			"Desc.Tb.Pd.",; // X3_TITENG
			"Descricao Tabela Padrao",; // X3_DESCRIC
			"Descricao Tabela Padrao",; // X3_DESCSPA
			"Descricao Tabela Padrao",; // X3_DESCENG
			"",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€",; // X3_USADO
			"",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"şA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"",; // X3_PROPRI
			"S",; // X3_BROWSE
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
AADD(aRegs,{"B66",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B66_LISUNM",; // X3_CAMPO
			"C",; // X3_TIPO
			70,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Un. Medida",; // X3_TITULO
			"Un. Medida",; // X3_TITSPA
			"Un. Medida",; // X3_TITENG
			"Unidades Medida de Saude",; // X3_DESCRIC
			"Unidades Medida de Saude",; // X3_DESCSPA
			"Unidades Medida de Saude",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€",; // X3_USADO
			"",; // X3_RELACAO
			"B87F3",; // X3_F3
			01,; // X3_NIVEL
			"şA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"",; // X3_PROPRI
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
AADD(aRegs,{"B66",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B66_VIGDE",; // X3_CAMPO
			"D",; // X3_TIPO
			08,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Vig. Inicial",; // X3_TITULO
			"Vig. Inicial",; // X3_TITSPA
			"Vig. Inicial",; // X3_TITENG
			"Dt. inicial da vigência",; // X3_DESCRIC
			"Dt. inicial da vigência",; // X3_DESCSPA
			"Dt. inicial da vigência",; // X3_DESCENG
			"",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€",; // X3_USADO
			"",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"şA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"",; // X3_PROPRI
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
AADD(aRegs,{"B66",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B66_VIGDE",; // X3_CAMPO
			"D",; // X3_TIPO
			08,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Vig. Inicial",; // X3_TITULO
			"Vig. Inicial",; // X3_TITSPA
			"Vig. Inicial",; // X3_TITENG
			"Dt. inicial da vigência",; // X3_DESCRIC
			"Dt. inicial da vigência",; // X3_DESCSPA
			"Dt. inicial da vigência",; // X3_DESCENG
			"",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€",; // X3_USADO
			"",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"şA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"",; // X3_PROPRI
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
AADD(aRegs,{"B66",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B66_VIGATE",; // X3_CAMPO
			"D",; // X3_TIPO
			08,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Vig. Final",; // X3_TITULO
			"Vig. Final",; // X3_TITSPA
			"Vig. Final",; // X3_TITENG
			"Dt. final da vigência",; // X3_DESCRIC
			"Dt. final da vigência",; // X3_DESCSPA
			"Dt. final da vigência",; // X3_DESCENG
			"",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€",; // X3_USADO
			"",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"şA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"",; // X3_PROPRI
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
SX3->(MsSeek("BD7"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BD7"
	cOrdem := SX3->X3_ORDEM
EndIf				
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"BD7",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"BD7_REDCUS",; // X3_CAMPO
			"C",; // X3_TIPO
			01,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Red. Custo?",; // X3_TITULO
			"Red. Custo?",; // X3_TITSPA
			"Red. Custo?",; // X3_TITENG
			"Reduziu custo do item?",; // X3_DESCRIC
			"Reduziu custo do item?",; // X3_DESCSPA
			"Reduziu custo do item?",; // X3_DESCENG
			"",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€",; // X3_USADO
			"",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"şA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"",; // X3_PROPRI
			"N",; // X3_BROWSE
			"V",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"1=Sim;0=Nao",; // X3_CBOX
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
±±³Fun‡ao    ³ PlsAtuSIX³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PlsAtuSIX()
Local aArea 			:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

aRegs  := {}
AADD(aRegs,{"B65","1","B65_FILIAL+B65_CODINT+B65_CODIGO","Filial+Operadora+Codigo","Filial+Operadora+Codigo","Filial+Operadora+Codiogo","S","","","S"})
AADD(aRegs,{"B66","1","B66_FILIAL+B66_CODIGO","Filial+Codigo","Filial+Codigo","Filial+Codiogo","S","","","S"})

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
Return('SIX : ' + cTexto  + CHR(13) + CHR(10))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ PlsAtuSX1³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PlsAtuSX1()
Local aRegs := {}
Local cPerg := ""

dbSelectArea("SX1")
SX1->(dbSetOrder(1))
cPerg := PADR("PLSM250",Len(SX1->X1_GRUPO))

aAdd(aRegs,{cPerg,"01","Rede Atend De ?       ","","","mv_ch1","C",6 ,0,0,"G","","mv_ch01","","","","","","","","","","","","","","","","","","","","","","","","","BAUPLS","N","","","",""})
aAdd(aRegs,{cPerg,"02","Rede Atend Ate ?      ","","","mv_ch2","C",6 ,0,0,"G","","mv_ch02","","","","","","","","","","","","","","","","","","","","","","","","","BAUPLS","N","","","",""})
aAdd(aRegs,{cPerg,"03","Data Movto De ?       ","","","mv_ch3","D",8 ,0,0,"G","","mv_ch03","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"04","Data Movto Ate ?      ","","","mv_ch4","D",8 ,0,0,"G","","mv_ch04","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"05","Grupo Redutor ?       ","","","mv_ch5","C",40,0,0,"G","","mv_ch05","","","","","","","","","","","","","","","","","","","","","","","","","B65","N","","","",""})
cTexto := "PLSM250"

PlsVldPerg(aRegs)

Return('SX1 : ' + cTexto + CHR(13) + CHR(10))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ PlsAtuSXB³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PlsAtuSXB()
Local aArea   := GetArea()
Local i       := 0
Local j       := 0
Local aRegs   := {}
Local cTexto  := ''
Local lInclui := .F.

aRegs  := {}
AADD(aRegs,{"B87F3",; // XB_ALIAS
			"1",; // XB_TIPO
			"01",; // XB_SEQ
			"RE",; // XB_COLUNA
			"Unid. Medida Saude",; // XB_DESCRI
			"",; // XB_DESCSPA
			"",; // XB_DESCENG
			"SX5",; // XB_CONTEM
			""}) // XB_WCONTEM
AADD(aRegs,{"B87F3",; // XB_ALIAS
			"2",; // XB_TIPO
			"01",; // XB_SEQ
			"01",; // XB_COLUNA
			"",; // XB_DESCRI
			"",; // XB_DESCSPA
			"",; // XB_DESCENG
			"PLSUnsMed(@M->B66_LISUNM)",; // XB_CONTEM
			""}) // XB_WCONTEM
AADD(aRegs,{"B87F3",; // XB_ALIAS
			"5",; // XB_TIPO
			"01",; // XB_SEQ
			"",; // XB_COLUNA
			"",; // XB_DESCRI
			"",; // XB_DESCSPA
			"",; // XB_DESCENG
			"XX",; // XB_CONTEM
			""}) // XB_WCONTEM

AADD(aRegs,{"B65",; // XB_ALIAS
			"1",; // XB_TIPO
			"01",; // XB_SEQ
			"RE",; // XB_COLUNA
			"Grupos Redutores",; // XB_DESCRI
			"Grupos Redutores",; // XB_DESCSPA
			"Grupos Redutores",; // XB_DESCENG
			"SX5",; // XB_CONTEM
			""}) // XB_WCONTEM
AADD(aRegs,{"B65",; // XB_ALIAS
			"2",; // XB_TIPO
			"01",; // XB_SEQ
			"01",; // XB_COLUNA
			"",; // XB_DESCRI
			"",; // XB_DESCSPA
			"",; // XB_DESCENG
			"PlsGrpRed(@mv_par05)",; // XB_CONTEM
			""}) // XB_WCONTEM
AADD(aRegs,{"B65",; // XB_ALIAS
			"5",; // XB_TIPO
			"01",; // XB_SEQ
			"",; // XB_COLUNA
			"",; // XB_DESCRI
			"",; // XB_DESCSPA
			"",; // XB_DESCENG
			"XX",; // XB_CONTEM
			""}) // XB_WCONTEM

AADD(aRegs,{"B66PRO",; // XB_ALIAS
			"1",; // XB_TIPO
			"01",; // XB_SEQ
			"RE",; // XB_COLUNA
			"Tabela Padrão",; // XB_DESCRI
			"",; // XB_DESCSPA
			"",; // XB_DESCENG
			"BR8",; // XB_CONTEM
			""}) // XB_WCONTEM
AADD(aRegs,{"B66PRO",; // XB_ALIAS
			"2",; // XB_TIPO
			"01",; // XB_SEQ
			"01",; // XB_COLUNA
			"",; // XB_DESCRI
			"",; // XB_DESCSPA
			"",; // XB_DESCENG
			"PL476Pesq()",; // XB_CONTEM
			""}) // XB_WCONTEM
AADD(aRegs,{"B66PRO",; // XB_ALIAS
			"5",; // XB_TIPO
			"01",; // XB_SEQ
			"",; // XB_COLUNA
			"",; // XB_DESCRI
			"",; // XB_DESCSPA
			"",; // XB_DESCENG
			"BR8->BR8_CODPSA",; // XB_CONTEM
			""}) // XB_WCONTEM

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
/*/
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
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
static function  UpdEmp(aRecnoSM0,lOpen)

Local cVar     := Nil
Local oDlg     := Nil
Local cTitulo  := STR0027  //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := Nil
Local bCode := {||oDlg:End(),Processa({|lEnd| PLSProc(@lEnd,aRecnoSM0,lOpen)},STR0008,STR0009,.F.)} //"Processando","Aguarde, processando preparação dos arquivos"
Local nI :=0
Local aRecSM0 :={}

Private lChk     := .F.
Private oLbx := Nil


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