#INCLUDE "UPDPLS42.ch"
#INCLUDE "protheus.ch"

#DEFINE X3_NAOUSADO 	'€€€€€€€€€€€€€€€'
#DEFINE X3_USADO 	 	'€€€€€€€€€€€€€€ '
#DEFINE X3_RESERV 	'þÀ'
#DEFINE X3_OBRIGAT	'€'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLS37()³ Autor ³ Microsiga             ³ Data ³ 11.05.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualizacao de tabelas 		    				           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ XXXX				                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDPLS37()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOpca       := 0
Local aSays       := {}, aButtons := {}
Local aRecnoSM0 	:= {}
Local lOpen     	:= .F.
Private nModulo 	:= 33 // modulo SIGAHSP
Private cMessage
Private aArqUpd	  := {}
Private aREOPEN	  := {}
Private oMainWnd
Private cCadastro := STR0001 //"Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "UPDPLS37"
Private cFnc      := "SAUDE063"
Private cRef      := "Auditoria"
Set Dele On
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0003) //"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,"e demais ajustes referentes ao requisito abaixo:")  //"e demais ajustes referentes a FNC abaixo:"
aadd(aSays,"Requisito: " + cFnc) //"   FNC: "
aadd(aSays,"Referência: " + cRef) //"   Referência: "
aadd(aSays," ")
aadd(aSays, STR0007) //"Atenção: efetuar backup dos dicionários e do banco de dados previamente "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta botoes para janela de processamento                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
aadd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe janela de processamento                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FormBatch( cCadastro, aSays, aButtons,, 230 )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa calculo                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  nOpca == 1
If  Aviso(STR0008, STR0009, {STR0010,STR0011}) == 1 //"Compatibilizador"###"Deseja confirmar o processamento do compatibilizador ?"###"Sim"###"Não"
		Processa({||UpdEmp(aRecnoSM0,lOpen)},STR0012,STR0013,.F.) //"Processando"###"Aguarde , processando preparação dos arquivos"
	Endif
Endif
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
Local cTexto    	:= ""
Local cFile     	:= ""
Local cMask     	:= STR0014 // //"Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    	:= 0
Local nI        	:= 0
Local nX        	:= 0
Local cCodigo		:= ""

ProcRegua(1)
IncProc(STR0015) // //"Verificando integridade dos dicionários...."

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
		nModulo := 51 // modulo SIGAHSP
		lMsFinalAuto := .F.
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += STR0016 + aRecnoSM0[nI][2]+CHR(13)+CHR(10) // //"Empresa: "

		ProcRegua(8)

		Begin Transaction

			IncProc(STR0017) //"Atualizando dicionário de tabelas..."

			// Atualiza SX2
			cTexto += PLSAtuSX2()

			IncProc(STR0018)  //"Atualizando dicionário de campos..."
			// Atualiza SX3
			cTexto += PlsAtuSX3()

			IncProc(STR0019) //"Atualizando dicionário de índices..."
			// Atualiza SIX
    		cTexto += PlsAtuSIX()

	        IncProc(STR0020)   //"Atualizando dicionário de consultas padrões..."
			// Atualiza SXB
		    cTexto += PLSAtuSXB()

			IncProc(STR0021)    //"Atualizando dicionário de gatilhos..."
	    	// Atualiza SX7
		    cTexto += PLSAtuSX7()

			IncProc(STR0055) //"Atualizando dicionário de perguntas..."
	    	// Atualiza SX1
			cTexto += PLSAtuSX1()

			IncProc(STR0057) //"Atualizando dicionário de relacionamento..."
	    	// Atualiza SX9
			cTexto += PlsAtuSX9()

		End Transaction

		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc(STR0022 +"["+aArqUpd[nx]+"]") // //"Atualização concluída."
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(STR0023,STR0024 + aArqUpd[nx] + STR0025 ,{STR0026},2)  //"Atencao!"###"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
				cTexto += STR0027 +aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
			EndIf
			dbSelectArea(aArqUpd[nx])
		Next nX

		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf
	Next nI

	If lOpen

		cTexto 				:= STR0028 + CHR(13) + CHR(10) + cTexto // //"Log da atualizacao "

		If !lSel
			cTexto+= STR0029 // //"Não foram selecionadas nenhuma empresa para Atualização"
		Endif
		__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)

		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
		DEFINE MSDIALOG oDlg TITLE STR0005+" ["+cFnc+"]"+ STR0006  From 3,0 to 340,417 PIXEL // //"   FNC: "###"   Referência: "
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
		oMemo:bRClicked := {||AllwaysTrue()}
		oMemo:oFont:=oFont
		DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
		ACTIVATE MSDIALOG oDlg CENTER

	EndIf

EndIf

Return(Nil)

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
	Aviso( STR0001, STR0030, { STR0031 }, 2 ) //"Compatibilizador de Dicionários x Banco de dados"###"Atenção: Não foi possível abrir o arquivo de empresas!"###"Ok"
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

static function  UpdEmp(aRecnoSM0,lOpen)

Local cVar     := Nil
Local oDlg     := Nil
Local cTitulo  := STR0032 // //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := Nil
Local bCode := {||oDlg:End(),Processa({|lEnd| ProcATU(@lEnd,aRecnoSM0,lOpen)},STR0033,"Atenção!",.F.)}  //"Atualizando estruturas. Aguarde... ["
Local nI :=0
Local aRecSM0 :={}

Private lChk     := .F.
Private oLbx := Nil

If ( lOpen := MyOpenSm0Ex() )
	dbSelectArea("SM0")

	/////////////////////////////////////////
	//| Carrega o vetor conforme a condicao |/
	//////////////////////////////////////////
	dbGotop()

	aRecSM0:=FWLoadSM0()

	For nI := 1 to  len(aRecSM0)
		Aadd(aRecnoSM0,{lMark,aRecSM0[nI][1],aRecSM0[nI][6],aRecSM0[nI][2],aRecSM0[nI][3],aRecSM0[nI][4],aRecSM0[nI][5],aRecSM0[nI][7],aRecSM0[nI][12]})
	Next nI

	///////////////////////////////////////////////////
	//| Monta a tela para usuario visualizar consulta |
	///////////////////////////////////////////////////
	If Len( aRecnoSM0 ) == 0
		Aviso( cTitulo, STR0034, {"Ok"} ) // //"Não existe bancos a consultar"
		Return
	Endif

	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL

	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
	" ",STR0035,STR0036,STR0037,STR0038,STR0039,STR0040,STR0036,STR0041 ; //"Grupo Emp"###"Descrição"###"Código"###"Empresa"###"Unidade"###"Filial"###"Descrição"###"Recno"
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

	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  STR0042 SIZE 60,007 PIXEL OF oDlg ; //"Marca/Desmarca"
	ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())

	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UPDPLS05  ºAutor  ³Microsiga           º Data ³  08/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsAtuSX3()
Local aSX3           := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := STR0043 + CHR(13) + CHR(10) + " " + CHR(13) + CHR(10)  //"SX3 - Dicionário de Campos"
Local cAlias         := ""
LOCAL cSeq			 := ""

SX3->( DbSetorder(02) )
If SX3->( DbSeek("B71_CODOPE") )
	SX3->( Reclock("SX3", .F.) )
	SX3->( dbDelete() )
	SX3->( MsUnlock() )
EndIf

aAdd(aSX3,{	'BE2',; 		//X3_ARQUIVO
			'40',;			// X3_ORDEM
			'BE2_NIVCRI',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Nivel Criti.',;			// X3_TITULO
			'Nivel Criti.',;			// X3_TITSPA
			'Crit. level',;			// X3_TITENG
			'Nv Critica',;			// X3_DESCRIC
			'Nv Critica',;			// X3_DESCSPA
			'Criticism level',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€€',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			'',;			// X3_AGRUP
			'2'})			//X3_POS

aAdd(aSX3,{	'BE2',; 		//X3_ARQUIVO
			'43',;			// X3_ORDEM
			'BE2_DNIVCR',;			// X3_CAMPO
			'M',;			// X3_TIPO
			100,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Dsc Niv Crit',;			// X3_TITULO
			'Dsc Niv Crit',;			// X3_TITSPA
			'Crit.Lvl.Dsc',;			// X3_TITENG
			'Desc Niv Critica',;			// X3_DESCRIC
			'Desc Niv Critica',;			// X3_DESCSPA
			'Criticism Level Descript.',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€€',;			// X3_USADO
			'IIf(Inclui,"",PLSRETNCRI(BE2->BE2_NIVCRI))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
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
			'',;			// X3_AGRUP
			'2'})			//X3_POS


cSeq := PLSRETSEQ('BE2','BE2_PARTIC')

aAdd(aSX3,{	'BE2',; 		//X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BE2_PARTIC',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Partic.',;			// X3_TITULO
			'Partic.',;			// X3_TITSPA
			'Partic.',;			// X3_TITENG
			'Participativa',;			// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'0=Nao;1=Sim',;			// X3_CBOX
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
			'',;			// X3_AGRUP
			''})			//X3_POS


cSeq := PLSRETSEQ('BX4','BX4_CODDEP')

aAdd(aSX3,{	'BX4',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BX4_CODDEP',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cod. Depto  ',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Codigo do Depto    ',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'PlsSeek("SX5",1,"BL"+M->BX4_CODDEP,"BX4_DESDEP","X5_DESCRI")',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'BL',;		// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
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
			"Codigo do departamento referente a     ",;
			"tabela BL do SX5                       "})

cSeq := PLSRETSEQ('BX4','BX4_DESDEP',cSeq)

aAdd(aSX3,{	'BX4',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BX4_DESDEP',;	// X3_CAMPO
			'C',;			// X3_TIPO
			55,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Des. Depto  ',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Descrição do Depto ',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'If(Inclui,"",Posicione("SX5",1,xFilial("SX5")+ "BL" + BX4->BX4_CODDEP,"X5DESCRI()"))',;// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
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
			'Posicione("SX5",1,xFilial("SX5")+ "BL" + BX4->BX4_CODDEP,"X5DESCRI()")',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Descrição do departamento              ",;
			"                                       "})

cSeq := PLSRETSEQ('BX4','BX4_CODCAR',cSeq)

aAdd(aSX3,{	'BX4',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BX4_CODCAR',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cod. Cargo  ',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Codigo do Cargo    ',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'PlsSeek("SX5",1,"BM"+M->BX4_CODCAR,"BX4_DESCAR","X5_DESCRI")',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'BM',;		// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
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
			"Codigo do cargo referente a            ",;
			"tabela BM do SX5                       "})

cSeq := PLSRETSEQ('BX4','BX4_DESCAR',cSeq)

aAdd(aSX3,{	'BX4',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BX4_DESCAR',;	// X3_CAMPO
			'C',;			// X3_TIPO
			55,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Des. Cargo',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Descrição Cargo',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'If(Inclui,"",Posicione("SX5",1,xFilial("SX5")+ "BM" + BX4->BX4_CODCAR,"X5DESCRI()"))',;// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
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
			'Posicione("SX5",1,xFilial("SX5") + "BM" + BX4->BX4_CODCAR,"X5DESCRI()")',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Descrição do cargo                     ",;
			"                                       "})

cSeq := PLSRETSEQ('BX4','BX4_PERAUD',cSeq)

aAdd(aSX3,{	'BX4',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BX4_PERAUD',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Perfil',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Descricao do Perfil',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'"0"',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'0=Operacional;1=Técnica;2=Administrativa',;			// X3_CBOX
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
			"Perfil do operadora na rotina de       ",;
			"auditoria                              "})

cSeq := PLSRETSEQ('BX4','BX4_INTSAU',cSeq)

aAdd(aSX3,{	'BX4',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BX4_INTSAU',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Interna-Saud',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Interna-Saude',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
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
			'0=Não;1=Sim',;	// X3_CBOX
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
			"Auditor de processos relacionados a    ",;
			"auditoria                              "})

cSeq := PLSRETSEQ('BX4','BX4_PROCES',cSeq)

aAdd(aSX3,{	'BX4',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BX4_PROCES',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Demanda',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Demanda',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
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
			'0=Não;1=Sim',;	// X3_CBOX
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
			"Permite realizar auditoria de demanda  ",;
			"                                       "})

cSeq := PLSRETSEQ('BX4','BX4_ENCMIN',cSeq)

aAdd(aSX3,{	'BX4',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BX4_ENCMIN',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Encaminhamento',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Encaminhamento',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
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
			'0=Não;1=Sim',;	// X3_CBOX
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
			"Permite realizar encaminhamento na     ",;
			"auditoria                              "})

cSeq := PLSRETSEQ('BX4','BX4_PARTIC',cSeq)

aAdd(aSX3,{	'BX4',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BX4_PARTIC',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Participativa',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Participativa',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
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
			'0=Não;1=Sim',;	// X3_CBOX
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
			"Permite realizar auditoria participativa",;
			"                                        "})

cSeq := PLSRETSEQ('BX4','BX4_ANOTAC',cSeq)

aAdd(aSX3,{	'BX4',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BX4_ANOTAC',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Anotações',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Anotações',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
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
			'0=Não;1=Sim',;	// X3_CBOX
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
			"Permiti a inclusão de Anotações na ",;
			"auditoria                              "})

If !SX3->( dbSeek("BX4_MOTFAX") )

cSeq := PLSRETSEQ('BX4','BX4_MOTDOC',cSeq)

aAdd(aSX3,{	'BX4',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BX4_MOTDOC',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Monit. Doc. guias',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Monitor de Documento das guias',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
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
			'0=Não;1=Sim',;	// X3_CBOX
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
			"Permiti o acesso ao monitor de documento na",;
			"auditoria                              "})

cSeq := PLSRETSEQ('BX4','BX4_VISAUD',cSeq)
EndIf

aAdd(aSX3,{	'BX4',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BX4_VISAUD',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Visual. Aud.',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Visualiza Auditoria',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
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
			'0=Não;1=Sim',;	// X3_CBOX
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
			"Permiti o acesso somente de visualização",;
			"na auditoria                            "})


aAdd(aSX3,{	'AC9',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'AC9_CODOBJ',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'AC9',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'AC9_FILIAL',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'AC9',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'AC9_FILENT',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})


aAdd(aSX3,{	'BEG',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'BEG_OPEMOV',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'N',;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BEG',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'BEG_ANOAUT',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'N',;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BEG',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'BEG_MESAUT',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'N',;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BEG',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'BEG_NUMAUT',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'N',;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BEG',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'BEG_SEQUEN',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BEG',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'BEG_CODGLO',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BEG',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'BEG_DESGLO',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BEG',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'BEG_INFGLO',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BX3',; 		// X3_ARQUIVO
			'01',;			// X3_ORDEM
			'BX3_FILIAL',;	// X3_CAMPO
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
aAdd(aSX3,{	'BEL',; 		// X3_ARQUIVO
			'01',;			// X3_ORDEM
			'BEL_FILIAL',;	// X3_CAMPO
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

aAdd(aSX3,{	'BEL',; 		// X3_ARQUIVO
			'02',;			// X3_ORDEM
			'BEL_CODOPE',;	// X3_CAMPO
			'C',;			// X3_TIPO
			  4,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Oper. Movto.',;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			'Operadora Movimento',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@!',;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'N',;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'S',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

cSeq := PLSRETSEQ('BEG','BEG_OPERAD')

aAdd(aSX3,{	'BEG',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BEG_OPERAD',;	// X3_CAMPO
			'C',;			// X3_TIPO
			6,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cod. Operad',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Cod Ope Analise',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			"Operador que analisou a critica",;
			"                                       "})

cSeq := PLSRETSEQ('BEG','BEG_PENDEN',cSeq)

aAdd(aSX3,{	'BEG',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BEG_PENDEN',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Pendente',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Pendente',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'0=Não;1=Sim',;			// X3_CBOX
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
			"Se a guia esta Pendente",;
			"                                    "})

cSeq := PLSRETSEQ('BEG','BEG_TIPO',cSeq)

aAdd(aSX3,{	'BEG',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BEG_TIPO',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Tipo',;		// X3_TITULO
			'',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Tipo',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'0=Operacional;1=Técnica;2=Administrativa',;			// X3_CBOX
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
			"Tipo de Critica",;
			"                                    "})


aAdd(aSX3,{	'BEL',; 		// X3_ARQUIVO
			'03',;			// X3_ORDEM
			'BEL_ANOINT',;	// X3_CAMPO
			'C',;			// X3_TIPO
			4,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Ano Autoriz.',;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			'Ano Autorizacao',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@!',;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'S',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BEL',; 		// X3_ARQUIVO
			'04',;			// X3_ORDEM
			'BEL_MESINT',;	// X3_CAMPO
			'C',;			// X3_TIPO
			2,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Mes Autoriz.',;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			'Mes Autorizacao',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BEL',; 		// X3_ARQUIVO
			'05',;			// X3_ORDEM
			'BEL_NUMINT',;	// X3_CAMPO
			'C',;			// X3_TIPO
			8,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Num Internac',;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BEL',; 		// X3_ARQUIVO
			'06',;			// X3_ORDEM
			'BEL_SEQUEN',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Sequencia',;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			'Sequencia',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@!',;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'P092SEQCRI(0)',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'S',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BEL',; 		// X3_ARQUIVO
			'07',;			// X3_ORDEM
			'BEL_CODGLO',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cod Glosa',;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			'Codigo da Glosa',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@!',;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'S',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BEL',; 		// X3_ARQUIVO
			'08',;			// X3_ORDEM
			'BEL_DESGLO',;	// X3_CAMPO
			'C',;			// X3_TIPO
			120,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Desc Glosa',;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			'Descricao da Glosa',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@C',;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'S',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BEL',; 		// X3_ARQUIVO
			'09',;			// X3_ORDEM
			'BEL_INFGLO',;	// X3_CAMPO
			'C',;			// X3_TIPO
			120,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Infor Glosa',;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			'Informacoes da Glosa',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@C',;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'S',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

cSeq := PLSRETSEQ("BEL",'BEL_OPERAD')

aAdd(aSX3,{	'BEL',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BEL_OPERAD',;	// X3_CAMPO
			'C',;			// X3_TIPO
			6,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cod. Operad',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Cod Ope Analise',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			"Operador que analisou a critica",;
			"                                       "})

cSeq := PLSRETSEQ("BEL",'BEL_PENDEN',cSeq)

aAdd(aSX3,{	'BEL',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BEL_PENDEN',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Pendente',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Pendente',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'0=Não;1=Sim',;			// X3_CBOX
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
			"Se a guia esta Pendente",;
			"                                    "})

cSeq := PLSRETSEQ("BEL",'BEL_TIPO',cSeq)

aAdd(aSX3,{	'BEL',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BEL_TIPO',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Tipo',;		// X3_TITULO
			'',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Tipo',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'0=Operacional;1=Técnica;2=Administrativa',;			// X3_CBOX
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
			"Tipo de Critica",;
			"                                    "})

cSeq := PLSRETSEQ("BEJ",'BEJ_VLRAPR')

aAdd(aSX3,{	'BEJ',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BEJ_VLRAPR',;	// X3_CAMPO
			'N',;			// X3_TIPO
			16,;				// X3_TAMANHO
			2,;				// X3_DECIMAL
			'Vlr Apr Uni',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Vlr Apr Uni',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@E 9,999,999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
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
			"Valor apresentado para pagamento",;
			"                                       "})

cSeq := PLSRETSEQ("BEJ","BEJ_VALORI",cSeq)

aAdd(aSX3,{ "BEJ",;  			// Arquivo
			cSeq,;               // Ordem
			"BEJ_VALORI",;       // Campo
			"N",;                // Tipo
			16,;					// Tamanho
			2,;                  // Decimal
			"Vlr Apr Tot",;		// Titulo
			"Vlr Apr Tot",;         		// Titulo SPA
			"Vlr Apr Tot",;           		// Titulo ENG
			"Vlr Apr Tot",;// Descricao
			"Vlr Apr Tot",;         		// Descricao SPA
			"Vlr Apr Tot",;           		// Descricao ENG
			"@E 9,999,999,999,999.99",;				// Picture
			"",;                 // Valid
			X3_USADO,;            //X3_USADO
			'Iif(Inclui,0,BEJ->BEJ_QTDPRO*BEJ->BEJ_VLRAPR)',;                 // Relacao
			"",;		   	// F3
       	    1,;          //X3_NIVEL
          	X3_RESERV,;    //X3_RESERV
			"",;          // Check
			"",;          // Trigger
			"S",;         // Propri
			"S",;         // Browse
			"V",;         // Visual
			"V",;         // Context
			"",;          // Obrigat
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;		// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;		// X3_IDXSRV
			'N',;		// X3_ORTOGRA
			'N',;		// X3_IDXFLD
			'',;			// X3_TELA
			"Valor total do procedimento",;
			"                                       "})


aAdd(aSX3,{	'BQZ',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'BQZ_CODOPE',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'N',;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

cSeq := PLSRETSEQ("BQZ",'BQZ_OPERAD')

aAdd(aSX3,{	'BQZ',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BQZ_OPERAD',;	// X3_CAMPO
			'C',;			// X3_TIPO
			6,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cod. Operad',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Cod Ope Analise',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			"Operador que analisou a critica",;
			"                                       "})

cSeq := PLSRETSEQ("BQZ",'BQZ_PENDEN',cSeq)

aAdd(aSX3,{	'BQZ',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BQZ_PENDEN',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Pendente',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Pendente',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'0=Não;1=Sim',;			// X3_CBOX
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
			"Se a guia esta Pendente",;
			"                                    "})

cSeq := PLSRETSEQ("BQZ",'BQZ_TIPO',cSeq)

aAdd(aSX3,{	'BQZ',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BQZ_TIPO',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Tipo',;		// X3_TITULO
			'',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Tipo',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'0=Operacional;1=Técnica;2=Administrativa',;			// X3_CBOX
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
			"Tipo de Critica",;
			"                                    "})

aAdd(aSX3,{	'BQV',; 		// X3_ARQUIVO
			'01',;			// X3_ORDEM
			'BQV_FILIAL',;	// X3_CAMPO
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

cSeq := PLSRETSEQ("BQV",'BQV_DESPRO',cSeq)
aAdd(aSX3,{	'BQV',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BQV_DESPRO',;	// X3_CAMPO
			'C',;			// X3_TIPO
			50,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Descr. Proc.',;// X3_TITULO
			'Descr. Proc.',;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@!',;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			'Iif(Inclui," ",BR8->(Posicione("BR8",1,xFilial("BR8")+BQV->(BQV_CODPAD+BQV_CODPRO),"BR8_DESCRI") ) )',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			'P090PTUGEN()',;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'S',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

cSeq := PLSRETSEQ("BQV",'BQV_CODOPE',cSeq)
aAdd(aSX3,{	'BQV',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BQV_CODOPE',;	// X3_CAMPO
			'C',;			// X3_TIPO
			4,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Operadora',;// X3_TITULO
			'Descr. Proc.',;// X3_TITSPA
			NIL,;// X3_TITENG
			'Operadora',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@!',;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			'',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			'',;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'S',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

cSeq := PLSRETSEQ("BQV",'BQV_ANOINT',cSeq)
aAdd(aSX3,{	'BQV',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BQV_ANOINT',;	// X3_CAMPO
			'C',;			// X3_TIPO
			4,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Ano Autoriz.',;// X3_TITULO
			'',;// X3_TITSPA
			NIL,;// X3_TITENG
			'Ano Autorizacao',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@!',;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			'',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			'',;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'S',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

cSeq := PLSRETSEQ("BQV",'BQV_MESINT',cSeq)
aAdd(aSX3,{	'BQV',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BQV_MESINT',;	// X3_CAMPO
			'C',;			// X3_TIPO
			2,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Mes Autoriz.',;// X3_TITULO
			'',;// X3_TITSPA
			NIL,;// X3_TITENG
			'Mes Autorizacao',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@!',;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			'',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			'',;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'S',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

cSeq := PLSRETSEQ("BQV",'BQV_NUMINT',cSeq)
aAdd(aSX3,{	'BQV',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BQV_NUMINT',;	// X3_CAMPO
			'C',;			// X3_TIPO
			8,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Num Internac',;// X3_TITULO
			'',;// X3_TITSPA
			NIL,;// X3_TITENG
			'No. da Internacao',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@!',;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			'',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			'',;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'S',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

cSeq := PLSRETSEQ("BQV",'BQV_SEQUEN',cSeq)
aAdd(aSX3,{	'BQV',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BQV_SEQUEN',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Sequencia',;// X3_TITULO
			'',;// X3_TITSPA
			NIL,;// X3_TITENG
			'Evento',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@!',;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			'PLSA092SEQ(1)',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			'',;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'S',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

cSeq := PLSRETSEQ("BQV",'BQV_OPEUSR',cSeq)
aAdd(aSX3,{	'BQV',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BQV_OPEUSR',;	// X3_CAMPO
			'C',;			// X3_TIPO
			4,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Oper. Usr   ',;// X3_TITULO
			'',;// X3_TITSPA
			NIL,;// X3_TITENG
			'Operadora do Usuario',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@R !.!!!',;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			'',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			'',;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'S',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

cSeq := PLSRETSEQ("BQV",'BQV_CODEMP',cSeq)
aAdd(aSX3,{	'BQV',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BQV_CODEMP',;	// X3_CAMPO
			'C',;			// X3_TIPO
			4,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Grp/Empresa',;// X3_TITULO
			'',;// X3_TITSPA
			NIL,;// X3_TITENG
			'Grupo/Empresa',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@!',;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			'',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			'',;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'S',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

cSeq := PLSRETSEQ("BQV",'BQV_MATRIC',cSeq)
aAdd(aSX3,{	'BQV',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BQV_MATRIC',;	// X3_CAMPO
			'C',;			// X3_TIPO
			6,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Matricula',;// X3_TITULO
			'',;// X3_TITSPA
			NIL,;// X3_TITENG
			'Matricula',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@!',;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			'',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			'',;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'S',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

cSeq := PLSRETSEQ("BQV",'BQV_TIPREG',cSeq)
aAdd(aSX3,{	'BQV',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BQV_TIPREG',;	// X3_CAMPO
			'C',;			// X3_TIPO
			2,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Tipo de Reg.',;// X3_TITULO
			'',;// X3_TITSPA
			NIL,;// X3_TITENG
			'Tipo Registro',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@!',;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			'',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			'',;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'S',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

cSeq := PLSRETSEQ("BQV",'BQV_DIGITO',cSeq)
aAdd(aSX3,{	'BQV',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BQV_DIGITO',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Digito',;// X3_TITULO
			'',;// X3_TITSPA
			NIL,;// X3_TITENG
			'Digito',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@!',;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			'',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			'',;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'S',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

cSeq := PLSRETSEQ("BQV",'BQV_SEQIMP',cSeq)
aAdd(aSX3,{	'BQV',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BQV_SEQIMP',;	// X3_CAMPO
			'C',;			// X3_TIPO
			10,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Sec. Impres.',;// X3_TITULO
			'',;// X3_TITSPA
			NIL,;// X3_TITENG
			'Sequencia de Impressao',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@!',;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			'',;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'S',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

cSeq := PLSRETSEQ("BQV",'BQV_AUDITO',cSeq)
aAdd(aSX3,{	'BQV',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BQV_AUDITO',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Audito',;// X3_TITULO
			'',;// X3_TITSPA
			NIL,;// X3_TITENG
			'Auditoria',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@!',;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			'',;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'S',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

cSeq := PLSRETSEQ("BQV",'BQV_STATUS',cSeq)
aAdd(aSX3,{	'BQV',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BQV_STATUS',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Status Int.',;// X3_TITULO
			'',;// X3_TITSPA
			NIL,;// X3_TITENG
			'Status da Internacao',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@!',;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'"0"',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			'1=Autorizada;0=Nao Autorizada',;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			'',;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'N',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BDS',; 		// X3_ARQUIVO
			'01',;			// X3_ORDEM
			'BDS_FILIAL',;	// X3_CAMPO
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

cSeq := PLSRETSEQ("BDS",'BDS_OPEMOV',cSeq)
aAdd(aSX3,{	'BDS',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BDS_OPEMOV',;	// X3_CAMPO
			'C',;			// X3_TIPO
			4,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Oper. Movto ',;// X3_TITULO
			'',;// X3_TITSPA
			NIL,;// X3_TITENG
			'Oper. Movto',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@!',;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			'',;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			'',;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'N',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

cSeq := PLSRETSEQ("BDS",'BDS_ANOAUT',cSeq)
aAdd(aSX3,{	'BDS',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BDS_ANOAUT',;	// X3_CAMPO
			'C',;			// X3_TIPO
			4,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Ano Autor.',;// X3_TITULO
			'',;// X3_TITSPA
			NIL,;// X3_TITENG
			'Ano Autorizacao',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@!',;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			'',;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			'',;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'N',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

cSeq := PLSRETSEQ("BDS",'BDS_MESAUT',cSeq)
aAdd(aSX3,{	'BDS',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BDS_MESAUT',;	// X3_CAMPO
			'C',;			// X3_TIPO
			2,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Mes Autor.  ',;// X3_TITULO
			'',;// X3_TITSPA
			NIL,;// X3_TITENG
			'Mes Autorizacao   ',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@!',;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			'',;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			'',;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'N',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})


cSeq := PLSRETSEQ("BDS",'BDS_NUMAUT',cSeq)
aAdd(aSX3,{	'BDS',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BDS_NUMAUT',;	// X3_CAMPO
			'C',;			// X3_TIPO
			8,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Num Autor.',;// X3_TITULO
			'',;// X3_TITSPA
			NIL,;// X3_TITENG
			'Numero Autorizacao  ',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@!',;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			'',;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			'',;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'N',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

cSeq := PLSRETSEQ("BDS",'BDS_ORIGEM',cSeq)
aAdd(aSX3,{	'BDS',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BDS_ORIGEM',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Origem',;// X3_TITULO
			'',;// X3_TITSPA
			NIL,;// X3_TITENG
			'Origem',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@!',;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			'1=Liberacao;2=SADT/Consulta;3=Internacao;4=Odontologico;5=Reembolso',;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			'',;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'N',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

cSeq := PLSRETSEQ("BDS",'BDS_CODPAD',cSeq)
aAdd(aSX3,{	'BDS',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BDS_CODPAD',;	// X3_CAMPO
			'C',;			// X3_TIPO
			2,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cod Tp Padra',;// X3_TITULO
			'',;// X3_TITSPA
			NIL,;// X3_TITENG
			'Codigo tabela padrao',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@!',;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			'',;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			'',;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'N',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

cSeq := PLSRETSEQ("BDS",'BDS_CODPRO',cSeq)
aAdd(aSX3,{	'BDS',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BDS_CODPRO',;	// X3_CAMPO
			'C',;			// X3_TIPO
			16,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cod Proced. ',;// X3_TITULO
			'',;// X3_TITSPA
			NIL,;// X3_TITENG
			'Codigo procedimento',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@!',;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			'',;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			'',;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'N',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

cSeq := PLSRETSEQ("BDS",'BDS_DATA',cSeq)
aAdd(aSX3,{	'BDS',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BDS_DATA',;	// X3_CAMPO
			'D',;			// X3_TIPO
			8,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Data ',;// X3_TITULO
			'',;// X3_TITSPA
			NIL,;// X3_TITENG
			'Data',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@D',;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			'',;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			'',;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'N',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

cSeq := PLSRETSEQ("BDS",'BDS_HORA',cSeq)
aAdd(aSX3,{	'BDS',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BDS_HORA',;	// X3_CAMPO
			'C',;			// X3_TIPO
			4,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Hora         ',;// X3_TITULO
			'',;// X3_TITSPA
			NIL,;// X3_TITENG
			'Hora        ',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@!',;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			'',;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			'',;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'N',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

cSeq := PLSRETSEQ("BDS",'BDS_SEQUEN',cSeq)
aAdd(aSX3,{	'BDS',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BDS_SEQUEN',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Sequen',;// X3_TITULO
			'',;// X3_TITSPA
			NIL,;// X3_TITENG
			'Sequencia',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@!',;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			'',;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			'',;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'N',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

cSeq := PLSRETSEQ("BDS",'BDS_OPESIS',cSeq)
aAdd(aSX3,{	'BDS',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BDS_OPESIS',;	// X3_CAMPO
			'C',;			// X3_TIPO
			6,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Op. Sistema',;// X3_TITULO
			'',;// X3_TITSPA
			NIL,;// X3_TITENG
			'Operador do Sistema',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@!',;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			'',;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			'',;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'N',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})


cSeq := PLSRETSEQ("BDS",'BDS_NOMOPE',cSeq)
aAdd(aSX3,{	'BDS',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BDS_NOMOPE',;	// X3_CAMPO
			'C',;			// X3_TIPO
			25,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'N. Operador ',;// X3_TITULO
			'',;// X3_TITSPA
			NIL,;// X3_TITENG
			'Nome do Operador',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@!',;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			'',;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			'',;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'N',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'B45',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'B45_DESPRO',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			'Posicione("BR8",1,xFilial("BR8")+B45->(B45_CODPAD+B45_CODPRO),"BR8_DESCRI")',;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

cSeq := PLSRETSEQ("BQV",'BQV_VLRAPR')

aAdd(aSX3,{	'BQV',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BQV_VLRAPR',;	// X3_CAMPO
			'N',;			// X3_TIPO
			16,;				// X3_TAMANHO
			2,;				// X3_DECIMAL
			'Vlr Apr Uni',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Vlr Apr Uni',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@E 9,999,999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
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
			"Valor apresentado para pagamento",;
			"                                       "})

cSeq := PLSRETSEQ("BQV","BQV_VALORI",cSeq)

aAdd(  aSX3,{ "BQV",;  			// Arquivo
               cSeq,;               // Ordem
               "BQV_VALORI",;       // Campo
               "N",;                // Tipo
               16,;					// Tamanho
               2,;                  // Decimal
               "Vlr Apr Tot",;		// Titulo
               "Vlr Apr Tot",;         		// Titulo SPA
               "Vlr Apr Tot",;           		// Titulo ENG
               "Vlr Apr Tot",;// Descricao
               "Vlr Apr Tot",;         		// Descricao SPA
               "Vlr Apr Tot",;           		// Descricao ENG
               "@E 9,999,999,999,999.99",;				// Picture
               "",;                 // Valid
               X3_USADO,;            //X3_USADO
               'Iif(Inclui,0,BQV->BQV_QTDPRO*BQV->BQV_VLRAPR)',;                 // Relacao
               "",;		   	// F3
         	    1,;          //X3_NIVEL
	           X3_RESERV,;    //X3_RESERV
               "",;          // Check
               "",;          // Trigger
               "S",;         // Propri
               "S",;         // Browse
               "V",;         // Visual
               "V",;         // Context
               "",;          // Obrigat
               '',;			// X3_VLDUSER
			   '',;			// X3_CBOX
			   '',;			// X3_CBOXSPA
			   '',;			// X3_CBOXENG
			   '',;			// X3_PICTVAR
			   '',;			// X3_WHEN
			   '',;			// X3_INIBRW
			   '',;			// X3_GRPSXG
			   '',;			// X3_FOLDER
			   'S',;		// X3_PYME
			   '',;			// X3_CONDSQL
			   '',;			// X3_CHKSQL
			   'N',;		// X3_IDXSRV
			   'N',;		// X3_ORTOGRA
			   'N',;		// X3_IDXFLD
			   '',;			// X3_TELA
			   "Valor total do procedimento",;
			   "                                       "})

cSeq := PLSRETSEQ('BQV','BQV_VIA')

aAdd( aSX3, {	'BQV'																	, ; //X3_ARQUIVO
				cSeq																	, ; //X3_ORDEM
				'BQV_VIA'															, ; //X3_CAMPO
				'C'																		, ; //X3_TIPO
				1																		, ; //X3_TAMANHO
				0																		, ; //X3_DECIMAL
				'Via Acesso'																, ; //X3_TITULO
				''																, ; //X3_TITSPA
				''																, ; //X3_TITENG
				'Via de Acesso'																, ; //X3_DESCRIC
				''																, ; //X3_DESCSPA
				''																, ; //X3_DESCENG
				'@!'																		, ; //X3_PICTURE
				'BGR->(ExistCpo("BGR",PLSINTPAD()+M->BQV_VIA,1))', ; //X3_VALID
				X3_USADO					, ; //X3_USADO
				'BQV->BQV_VIA'															, ; //X3_RELACAO
				'BHRPLS'																		, ; //X3_F3
				1																		, ; //X3_NIVEL
				X3_RESERV														, ; //X3_RESERV
				''																		, ; //X3_CHECK
				''																		, ; //X3_TRIGGER
				''																		, ; //X3_PROPRI
				''																		, ; //X3_BROWSE
				''																		, ; //X3_VISUAL
				''																		, ; //X3_CONTEXT
				''																		, ; //X3_OBRIGAT
				''																		, ; //X3_VLDUSER
				''																		, ; //X3_CBOX
				''																		, ; //X3_CBOXSPA
				''																		, ; //X3_CBOXENG
				''																		, ; //X3_PICTVAR
				'BE2->BE2_PROCCI=="1"'																		, ; //X3_WHEN
				''																		, ; //X3_INIBRW
				'033'																	, ; //X3_GRPSXG
				''																		, ; //X3_FOLDER
				'S'																		} ) //X3_PYME


cSeq := PLSRETSEQ('BQV','BQV_PERVIA',cSeq)

aAdd( aSX3, {	'BQV'																	, ; //X3_ARQUIVO
				cSeq																	, ; //X3_ORDEM
				'BQV_PERVIA'															, ; //X3_CAMPO
				'N'																		, ; //X3_TIPO
				13																			, ; //X3_TAMANHO
				2																		, ; //X3_DECIMAL
				'% Via'																, ; //X3_TITULO
				''																, ; //X3_TITSPA
				''																, ; //X3_TITENG
				'% da Via'																, ; //X3_DESCRIC
				''																, ; //X3_DESCSPA
				''																, ; //X3_DESCENG
				'@E 999,999,999.99'																		, ; //X3_PICTURE
				''																		, ; //X3_VALID
				X3_USADO					, ; //X3_USADO
				'BQV->BQV_PERVIA'														, ; //X3_RELACAO
				''																		, ; //X3_F3
				1																		, ; //X3_NIVEL
				X3_RESERV														, ; //X3_RESERV
				''																		, ; //X3_CHECK
				''																		, ; //X3_TRIGGER
				''																		, ; //X3_PROPRI
				''																		, ; //X3_BROWSE
				''																		, ; //X3_VISUAL
				''																		, ; //X3_CONTEXT
				''																		, ; //X3_OBRIGAT
				''																		, ; //X3_VLDUSER
				''																		, ; //X3_CBOX
				''																		, ; //X3_CBOXSPA
				''																		, ; //X3_CBOXENG
				''																		, ; //X3_PICTVAR
				'BE2->BE2_PROCCI=="1"'																		, ; //X3_WHEN
				''																		, ; //X3_INIBRW
				''																	, ; //X3_GRPSXG
				''																		, ; //X3_FOLDER
				'S'																		} ) //X3_PYME

cSeq := PLSRETSEQ("B46",'B46_OPERAD')


aAdd(aSX3,{	'B46',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'B46_OPERAD',;	// X3_CAMPO
			'C',;			// X3_TIPO
			6,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cod. Operad',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Cod Ope Analise',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			"Operador que analisou a critica",;
			"                                       "})

cSeq := PLSRETSEQ("B46",'B46_PENDEN',cSeq)

aAdd(aSX3,{	'B46',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'B46_PENDEN',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Pendente',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Pendente',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'0=Não;1=Sim',;			// X3_CBOX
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
			"Se a guia esta Pendente",;
			"                                    "})

cSeq := PLSRETSEQ("B46",'B46_TIPO',cSeq)

aAdd(aSX3,{	'B46',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'B46_TIPO',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Tipo',;		// X3_TITULO
			'',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Tipo',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'0=Operacional;1=Técnica;2=Administrativa',;			// X3_CBOX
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
			"Tipo de Critica",;
			"                                    "})


aAdd(aSX3,{	'B46',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'B46_OPEMOV',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'N',;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'B46',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'B46_ANOAUT',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'N',;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'B46',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'B46_MESAUT',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'N',;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'B46',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'B46_NUMAUT',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'N',;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'B46',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'B46_SEQUEN',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'B46',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'B46_CODGLO',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'B46',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'B46_DESGLO',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'B46',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'B46_INFGLO',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})


cSeq := PLSRETSEQ("BR8",'BR8_REQUER')

aAdd(aSX3,{	'BR8',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BR8_REQUER',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Requerimento',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Requerimento',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'"0"',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'0=Não;1=Sim',;			// X3_CBOX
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
			"Se o procedimento e um requerimento    ",;
			"                                    "})

cSeq := PLSRETSEQ("BR8",'BR8_INFPRO',cSeq)

aAdd(aSX3,{	'BR8',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BR8_INFPRO',;	// X3_CAMPO
			'M',;			// X3_TIPO
			200,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Info. Proced',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Informacao do Procedimento',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'N',;			// X3_BROWSE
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
			"Informacao sobre o procedimento",;
			"                               "})

cSeq := PLSRETSEQ("BR8",'BR8_PARTIC',cSeq)


aAdd(aSX3,{	'BR8',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BR8_PARTIC',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Participativa',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Participativa',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'"0"',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'0=Não;1=Sim',;			// X3_CBOX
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
			"Se o procedimento é da auditoria",;
			"participativa                     "})

cSeq := PLSRETSEQ("BAU",'BAU_ACEPAR')

aAdd(aSX3,{	'BAU',; 		// X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BAU_ACEPAR',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Aceita Part.',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Aceita Participativa',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'"0"',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'0=Não;1=Sim;2=Sob Consulta',;			// X3_CBOX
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
			"Se a rda aceita auditoria",;
			"participativa                   "})

aAdd(aSX3,{	'BCT',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'BCT_TIPO',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			'0=Operacional;1=Técnica;2=Administrativa',;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BEA',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'BEA_ORIMOV',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BCT',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'BCT_PROPRI',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			'S',;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})


aAdd(aSX3,{	'BX3',; 		// X3_ARQUIVO
			'01',;			// X3_ORDEM
			'BX3_FILIAL',;	// X3_CAMPO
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

aAdd(aSX3,{	'BX3',; 		// X3_ARQUIVO
			'02',;			// X3_ORDEM
			'BX3_ALIAS',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Alias',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Alias',;// X3_DESCRIC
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
			"Informe o alias correspondente			",;
			"                                       "})

aAdd(aSX3,{	'BX3',; 		// X3_ARQUIVO
			'03',;			// X3_ORDEM
			'BX3_OPERAD',;	// X3_CAMPO
			'C',;			// X3_TIPO
			6,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cod. Operad',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Codigo do Operador',;// X3_DESCRIC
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
			"Informe o usuario correspondente		",;
			"                                       "})

aAdd(aSX3,{	'BX3',; 		// X3_ARQUIVO
			'04',;			// X3_ORDEM
			'BX3_DATA',;	// X3_CAMPO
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
			"Informe a data correspondente			",;
			"                                       "})

aAdd(aSX3,{	'BX3',; 		// X3_ARQUIVO
			'05',;			// X3_ORDEM
			'BX3_HORA',;	// X3_CAMPO
			'C',;			// X3_TIPO
			8,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Hora',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Hora',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'Time()',;			// X3_RELACAO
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
			"Informe a hora correspondente			",;
			"                                       "})
aAdd(aSX3,{	'BX3',; 		// X3_ARQUIVO
			'06',;			// X3_ORDEM
			'BX3_TIPO',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Tipo',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Tipo',;// X3_DESCRIC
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
			'0=Acesso;1=Registro',;			// X3_CBOX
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
			"Informe a tipo correspondente			",;
			"                                       "})

aAdd(aSX3,{	'BX3',; 		// X3_ARQUIVO
			'07',;			// X3_ORDEM
			'BX3_ESTTRB',;	// X3_CAMPO
			'C',;			// X3_TIPO
			20,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Estacao Trab',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Estacao de trabalho',;// X3_DESCRIC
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
			"Informe a estacao de trabalho          ",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'01',;			// X3_ORDEM
			'B53_FILIAL',;	// X3_CAMPO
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

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'02',;			// X3_ORDEM
			'B53_CODOPE',;	// X3_CAMPO
			'C',;			// X3_TIPO
			4,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Operadora',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Codigo da Operadora',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Codigo da Operadora",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'03',;			// X3_ORDEM
			'B53_CODLDP',;	// X3_CAMPO
			'C',;			// X3_TIPO
			4,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Local Dig',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Local de Digitação',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			"Local de digitação",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'04',;			// X3_ORDEM
			'B53_CODPEG',;	// X3_CAMPO
			'C',;			// X3_TIPO
			8,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Peg',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Codigo da Peg',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			"Peg da guia",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'05',;			// X3_ORDEM
			'B53_NUMERO',;	// X3_CAMPO
			'C',;			// X3_TIPO
			8,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Numero Guia',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Numero da guia',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			"Numero da guia",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'06',;			// X3_ORDEM
			'B53_ALIMOV',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Alias Relac',;	// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Alias de Relacionamento',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;	// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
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
			"Alias de movimentacao relacionado		",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'07',;			// X3_ORDEM
			'B53_RECMOV',;	// X3_CAMPO
			'C',;			// X3_TIPO
			10,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Recno Relac',;	// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Recno de Relacionamento',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;	// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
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
			"Informe o recno relacionado			",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'09',;			// X3_ORDEM
			'B53_PERAUD',;	// X3_CAMPO
			'C',;			// X3_TIPO
			20,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Perfil Audit.',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Perfil do Auditor ',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			"Informe o Perfil do Auditor            ",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'10',;			// X3_ORDEM
			'B53_STATUS',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Guia',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Guia',;// X3_DESCRIC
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
			'',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'1=Autorizada;2=Aut. Parcial;3=Nao Autorizada;4=Finalização Atendimento;5=Liq. Titulo a Receber',;	// X3_CBOX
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
			"Status da Guia",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'11',;			// X3_ORDEM
			'B53_PRIORI',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Prioridade',;	// X3_TITULO
			'',;	// X3_TITSPA
			'',;	// X3_TITENG
			'Prioridade',;	// X3_DESCRIC
			'',;	// X3_DESCSPA
			'',;	// X3_DESCENG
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
			'0=Baixa;1=Media;2=Alta',;// X3_CBOX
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
			"Prioridade de analise pelo auditor     ",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'12',;			// X3_ORDEM
			'B53_SITUAC',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Analisada',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Analisada',;// X3_DESCRIC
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
			'0=Não;1=Sim;2=Em Analise;3=Em Espera;4=Inconsistência',;	// X3_CBOX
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
			"Situação da Guia",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'13',;			// X3_ORDEM
			'B53_OPERAD',;	// X3_CAMPO
			'C',;			// X3_TIPO
			6,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Operador',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Codigo do Operador',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			"Codigo do Operador do Sistema",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'14',;			// X3_ORDEM
			'B53_NOMOPE',;	// X3_CAMPO
			'C',;			// X3_TIPO
			40,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Operador',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Nome do Operador',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;	// X3_USADO
			'',;			// X3_RELACAO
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
			'USRRETNAME(B53->B53_OPERAD)',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Nome do Operador		              ",;
			"                                       "})


aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'15',;			// X3_ORDEM
			'B53_DEMAND',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Demanda',;	// X3_TITULO
			'',;	// X3_TITSPA
			'',;	// X3_TITENG
			'Auditoria Demanda',;	// X3_DESCRIC
			'',;	// X3_DESCSPA
			'',;	// X3_DESCENG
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
			'0=Não;1=Sim',;// X3_CBOX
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
			"Auditoria Demanda",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'16',;			// X3_ORDEM
			'B53_PARTIC',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Participat',;	// X3_TITULO
			'',;	// X3_TITSPA
			'',;	// X3_TITENG
			'Auditoria Participativa',;	// X3_DESCRIC
			'',;	// X3_DESCSPA
			'',;	// X3_DESCENG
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
			'0=Não;1=Sim',;// X3_CBOX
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
			"Auditoria Participativa",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'17',;			// X3_ORDEM
			'B53_AGEPAR',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Agendada',;	// X3_TITULO
			'',;	// X3_TITSPA
			'',;	// X3_TITENG
			'Agendada',;	// X3_DESCRIC
			'',;	// X3_DESCSPA
			'',;	// X3_DESCENG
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
			'0=Não;1=Sim',;// X3_CBOX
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
			"Auditoria Participativa - Agendada",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'18',;			// X3_ORDEM
			'B53_ENCAMI',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Encaminhada',;	// X3_TITULO
			'',;	// X3_TITSPA
			'',;	// X3_TITENG
			'Guia Encaminhada',;	// X3_DESCRIC
			'',;	// X3_DESCSPA
			'',;	// X3_DESCENG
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
			'0=Não;1=Sim',;// X3_CBOX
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
			"Guia Encaminhada",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'19',;			// X3_ORDEM
			'B53_BANCON',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Banco Conhec',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Banco de Conhecimento',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;	// X3_USADO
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
			'0=Não;1=Sim',;	// X3_CBOX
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
			"Tem Registro no Banco de conhecimento",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'20',;			// X3_ORDEM
			'B53_NUMGUI',;	// X3_CAMPO
			'C',;			// X3_TIPO
			18,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Num. da Guia',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Numero da Guia',;// X3_DESCRIC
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
			"Numero da Guia de Autorização         ",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'21',;			// X3_ORDEM
			'B53_TIPO',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Atendimento',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Atendimento',;// X3_DESCRIC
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
			'1=Consulta;2=SADT;3=Internacao;4=Odontologico;5=Reembolso;6=Anx. Clinicos',;	// X3_CBOX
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
			"Tipo de Atendimento					",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'22',;			// X3_ORDEM
			'B53_ORIMOV',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Origem Movto',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Origem do Movimento',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'1=Guias de Consultas/Servicos;2=Guia de Internacao;3=Outros',;	// X3_CBOX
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
			"Informe a Origem da Guia               ",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'23',;			// X3_ORDEM
			'B53_PROINT',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Prorrogação',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Prorrogação de Internação',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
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
			'0=Não;1=Sim',;	// X3_CBOX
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
			"Prorrogação de Internação",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'24',;			// X3_ORDEM
			'B53_DATMOV',;	// X3_CAMPO
			'D',;			// X3_TIPO
			8,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Dt. Moviment',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Data da Movimen',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@D',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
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

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'25',;			// X3_ORDEM
			'B53_HORMOV',;	// X3_CAMPO
			'C',;			// X3_TIPO
			5,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Hr. Moviment',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Hora da Movimen',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'99:99',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'Time()',;			// X3_RELACAO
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
			"Informe a Hora da Movimentação         ",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'26',;			// X3_ORDEM
			'B53_DATINI',;	// X3_CAMPO
			'D',;			// X3_TIPO
			8,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Dt Ini Anali',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Data Ini Analise',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@D',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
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
			"Data inicio analise",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'27',;			// X3_ORDEM
			'B53_HORINI',;	// X3_CAMPO
			'C',;			// X3_TIPO
			5,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Ho Ini Anali',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Hora Ini Analise',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'99:99',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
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
			"Hora inicio analise",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'28',;			// X3_ORDEM
			'B53_DATFIM',;	// X3_CAMPO
			'D',;	  		// X3_TIPO
			8,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Dt Fim Anali',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Data Fim Analise',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@D',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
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
			"Data fim analise",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'29',;			// X3_ORDEM
			'B53_HORFIM',;	// X3_CAMPO
			'C',;			// X3_TIPO
			5,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Ho Fim Anali',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Hora Fim Analise',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'99:99',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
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
			"Hora fim analise",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'30',;			// X3_ORDEM
			'B53_MATUSU',;	// X3_CAMPO
			'C',;			// X3_TIPO
			17,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Matric. Usu.',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Matricula Usuario ',;// X3_DESCRIC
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
			"Informe a Matricula do Usuario         ",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'31',;			// X3_ORDEM
			'B53_NOMUSR',;	// X3_CAMPO
			'C',;			// X3_TIPO
			70,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Nome Usuario',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Nome do Usuario   ',;// X3_DESCRIC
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
			'Posicione("BA1",2,xFilial("BA1")+B53->B53_MATUSU,"BA1->BA1_NOMUSR")',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe o nome do Usuario              ",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'32',;			// X3_ORDEM
			'B53_CODRDA',;	// X3_CAMPO
			'C',;			// X3_TIPO
			6,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Codigo Rda  ',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Codigo da Rda     ',;// X3_DESCRIC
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
			"Informe o Codigo da RDA                ",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'33',;			// X3_ORDEM
			'B53_NOMRDA',;	// X3_CAMPO
			'C',;			// X3_TIPO
			25,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Nome Rda    ',;// X3_TITULO
			'            ',;// X3_TITSPA
			'            ',;// X3_TITENG
			'Nome da Rda       ',;// X3_DESCRIC
			'                  ',;// X3_DESCSPA
			'                  ',;// X3_DESCENG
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
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'Posicione("BAU",1,xFilial("BAU")+B53->B53_CODRDA,"BAU->BAU_NOME")',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe o Nome da RDA                  ",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'34',;			// X3_ORDEM
			'B53_OPEENC',;	// X3_CAMPO
			'C',;			// X3_TIPO
			6,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cod. Ope. En',;// X3_TITULO
			'',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Cod. Ope. Encaminhamento',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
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
			"Codigo do Operador do Encaminhamento   ",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'35',;			// X3_ORDEM
			'B53_NOOPEN',;	// X3_CAMPO
			'C',;			// X3_TIPO
			40,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Resp. Encam.',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Nome Ope do Encaminham.',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;	// X3_USADO
			'',;			// X3_RELACAO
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
			'USRRETNAME(B53->B53_OPEENC)',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Nome do Operador que fez encaminhamento",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'36',;			// X3_ORDEM
			'B53_CODDEP',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cod. Depto  ',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Codigo do Depto    ',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;		// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			"Codigo do departamento referente a     ",;
			"tabela BL do SX5                       "})


aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'37',;			// X3_ORDEM
			'B53_DESDEP',;	// X3_CAMPO
			'C',;			// X3_TIPO
			55,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Des. Depto  ',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Descrição do Depto',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'If(Inclui,"",Posicione("SX5",1,xFilial("SX5")+ "BL" + B53->B53_CODDEP,"X5DESCRI()"))',;// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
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
			'Posicione("SX5",1,xFilial("SX5")+ "BL" + B53->B53_CODDEP,"X5DESCRI()")',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Descrição do departamento              ",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'38',;			// X3_ORDEM
			'B53_CARINT',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Caráter Int',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Caráter Internação',;// X3_DESCRIC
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
			'E=Eletiva;U=Urgência/Emergência',;			// X3_CBOX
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
			"Regime de Internação",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'39',;			// X3_ORDEM
			'B53_REGINT',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Regime Inter',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Regime Inter',;// X3_DESCRIC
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
			'0=Não se Aplica;1=Hospitalar;2=Hospital-Dia;3=Domiciliar',;			// X3_CBOX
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
			"Regime de Internação",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'40',;			// X3_ORDEM
			'B53_CODMUN',;	// X3_CAMPO
			'C',;			// X3_TIPO
			7,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cd Municipio',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Codigo Municipio',;// X3_DESCRIC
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
			"Codigo do Municipio",;
			"                                       "})

aAdd(aSX3,{	'B53',; 		// X3_ARQUIVO
			'41',;			// X3_ORDEM
			'B53_MUN',;	// X3_CAMPO
			'C',;			// X3_TIPO
			30,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Municipio',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Descrição do Municipio',;// X3_DESCRIC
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
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'Posicione("BID",1, xFilial("BID") + B53->B53_CODMUN,"BID_DESCRI")',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Descrição do Municipio",;
			"                                       "})

aAdd(aSX3,{	'B68',; 		// X3_ARQUIVO
			'01',;			// X3_ORDEM
			'B68_FILIAL',;	// X3_CAMPO
			'C',;			// X3_TIPO
			FWSizeFilial(),;// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Filial',;		// X3_TITULO
			'',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Filial',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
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
aAdd(aSX3,{	'B68',; 		// X3_ARQUIVO
			'02',;			// X3_ORDEM
			'B68_ALIMOV',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Alias Relac',;	// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Alias de Relacionamento',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;	// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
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
			"Informe o alias relacionado			",;
			"                                       "})

aAdd(aSX3,{	'B68',; 		// X3_ARQUIVO
			'03',;			// X3_ORDEM
			'B68_RECMOV',;	// X3_CAMPO
			'C',;			// X3_TIPO
			10,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Recno Relac',;	// X3_TITULO
			'',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Recno de Relacionamento',;// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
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
			"Informe o recno relacionado			",;
			"                                       "})

aAdd(aSX3,{	'B68',; 		// X3_ARQUIVO
			'04',;			// X3_ORDEM
			'B68_DATMOV',;	// X3_CAMPO
			'D',;			// X3_TIPO
			8,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Dt. Moviment',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Data da Movimen',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@D',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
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
			"Data do Movimento				        ",;
			"                                       "})

aAdd(aSX3,{	'B68',; 		// X3_ARQUIVO
			'05',;			// X3_ORDEM
			'B68_OPERAD',;	// X3_CAMPO
			'C',;			// X3_TIPO
			6,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cod Operador',;// X3_TITULO
			'',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Codigo do Operador',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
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
			"Codigo do Operador                     ",;
			"                                       "})

aAdd(aSX3,{	'B68',; 		// X3_ARQUIVO
			'06',;			// X3_ORDEM
			'B68_NOMOPE',;	// X3_CAMPO
			'C',;			// X3_TIPO
			40,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Operador',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Nome do Operador',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;	// X3_USADO
			'',;			// X3_RELACAO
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
			'USRRETNAME(B68->B68_OPERAD)',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Nome do Operador		              ",;
			"                                       "})

aAdd(aSX3,{	'B68',; 		// X3_ARQUIVO
			'07',;			// X3_ORDEM
			'B68_NUMPRC',;	// X3_CAMPO
			'C',;			// X3_TIPO
			10,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Num Processo',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Numero do Processo',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'NextNumero("B68",1,"B68_NUMPRC",.T., "0000000001")',;	// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			X3_OBRIGAT,;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'Inclui',;			// X3_WHEN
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
			"Numero do Processo						",;
			"                                       "})

aAdd(aSX3,{	'B68',; 		// X3_ARQUIVO
			'08',;			// X3_ORDEM
			'B68_TPPROC',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Tp Processo',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Tipo de Processo',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@!',;			// X3_PICTURE
			'PlsSeek("SX5",1,"BV"+M->B68_TPPROC,"B68_DESTPP","X5_DESCRI")',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'',;	// X3_RELACAO
			'BV',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			X3_OBRIGAT,;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'IIf(!Inclui .AND. M->B68_PERPRC == "0", .F., .T.)',;			// X3_WHEN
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
			"Tipo de Processo						",;
			"                                       "})

aAdd(aSX3,{	'B68',; 		// X3_ARQUIVO
			'09',;			// X3_ORDEM
			'B68_DESTPP',;	// X3_CAMPO
			'C',;			// X3_TIPO
			55,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Des. Tip Pro',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Desc. Tipo de Proce',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'If(Inclui,"",Posicione("SX5",1,xFilial("SX5")+ "BV" + B68->B68_TPPROC,"X5DESCRI()"))',;// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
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
			'Posicione("SX5",1,xFilial("SX5")+"BV" + B68->B68_TPPROC,"X5DESCRI()")',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Descrição do tipo de processo          ",;
			"                                       "})

aAdd(aSX3,{	'B68',; 		// X3_ARQUIVO
			'10',;			// X3_ORDEM
			'B68_PERPRC',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Edita Proces',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Permite editar Processo',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'"0"',;	// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'0=Não;1=Sim',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'IIf(!Inclui .AND. B68->B68_PERPRC == "0", .F., .T.)',;			// X3_WHEN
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
			"Permite editar o Processo				",;
			"                                       "})


aAdd(aSX3,{	'B69',; 		// X3_ARQUIVO
			'01',;			// X3_ORDEM
			'B69_FILIAL',;	// X3_CAMPO
			'C',;			// X3_TIPO
			FWSizeFilial(),;// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Filial',;		// X3_TITULO
			'',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Filial',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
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

aAdd(aSX3,{	'B69',; 		// X3_ARQUIVO
			'02',;			// X3_ORDEM
			'B69_ALIMOV',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Alias Relac',;	// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Alias de Relacionamento',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;	// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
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
			"Informe o alias relacionado			",;
			"                                       "})

aAdd(aSX3,{	'B69',; 		// X3_ARQUIVO
			'03',;			// X3_ORDEM
			'B69_RECMOV',;	// X3_CAMPO
			'C',;			// X3_TIPO
			10,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Recno Relac',;	// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Recno de Relacionamento',;// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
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
			"Informe o recno relacionado			",;
			"                                       "})

aAdd(aSX3,{	'B69',; 		// X3_ARQUIVO
			'04',;			// X3_ORDEM
			'B69_SEQUEN',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Sequen',;	// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Sequencial',;// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'GetSXENum( "B69", "B69_SEQUEN" )',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			X3_OBRIGAT,;			// X3_OBRIGAT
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
			"Sequencial								",;
			"                                       "})

aAdd(aSX3,{	'B69',; 		// X3_ARQUIVO
			'05',;			// X3_ORDEM
			'B69_DATMOV',;	// X3_CAMPO
			'D',;			// X3_TIPO
			8,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Dt. Moviment',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Data da Movimen',;// X3_DESCRIC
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
			"Data do Movimento				        ",;
			"                                       "})

aAdd(aSX3,{	'B69',; 		// X3_ARQUIVO
			'06',;			// X3_ORDEM
			'B69_HORMOV',;	// X3_CAMPO
			'C',;			// X3_TIPO
			5,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Hora Movto',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Hora do Movimento',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'99:99',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'Time()',;// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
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
			"Hora do Movimento",;
			"                                       "})

aAdd(aSX3,{	'B69',; 		// X3_ARQUIVO
			'07',;			// X3_ORDEM
			'B69_OPERAD',;	// X3_CAMPO
			'C',;			// X3_TIPO
			6,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cod Operador',;// X3_TITULO
			'',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Codigo do Operador',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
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
			"Codigo do Operador                     ",;
			"                                       "})

aAdd(aSX3,{	'B69',; 		// X3_ARQUIVO
			'08',;			// X3_ORDEM
			'B69_NOMOPE',;	// X3_CAMPO
			'C',;			// X3_TIPO
			40,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Operador',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Nome do Operador',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;	// X3_USADO
			'',;			// X3_RELACAO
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
			'USRRETNAME(B69->B69_OPERAD)',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Nome do Operador		              ",;
			"                                       "})

aAdd(aSX3,{	'B69',; 		// X3_ARQUIVO
			'09',;			// X3_ORDEM
			'B69_TPNOTA',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Tp Anotações',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Tipo de Anotações',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'PlsSeek("SX5",1,"BZ"+M->B69_TPNOTA,"B69_DESCRI","X5_DESCRI")',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'BZ',;		// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			X3_OBRIGAT,;			// X3_OBRIGAT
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
			"Tipo de Anotações",;
			"Tabela BZ do SX5                       "})

aAdd(aSX3,{	'B69',; 		// X3_ARQUIVO
			'11',;			// X3_ORDEM
			'B69_DESCRI',;	// X3_CAMPO
			'C',;			// X3_TIPO
			55,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Des. Tp Anotaç',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Descrição Tipo de Anotações',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'If(Inclui,"",Posicione("SX5",1,xFilial("SX5")+ "BZ" + B69->B69_TPNOTA,"X5DESCRI()"))',;// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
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
			'Posicione("SX5",1,xFilial("SX5")+"BZ" + B69->B69_TPNOTA,"X5DESCRI()")',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Descrição do Tipo de Anotações",;
			"                                       "})

aAdd(aSX3,{	'B69',; 		// X3_ARQUIVO
			'12',;			// X3_ORDEM
			'B69_LISPRO',;	// X3_CAMPO
			'M',;			// X3_TIPO
			500,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'List Procedi',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Lista de Procedimento',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'',;	// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;	// X3_OBRIGAT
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
			"Lista de procedimentos",;
			"                                       "})

aAdd(aSX3,{	'B69',; 		// X3_ARQUIVO
			'13',;			// X3_ORDEM
			'B69_OBS',;	// X3_CAMPO
			'M',;			// X3_TIPO
			200,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Des. Anotaç',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Descrição Anotação',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;// X3_RELACAO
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
			"Descrição da Anotação",;
			"                                       "})

aAdd(aSX3,{	'B70',; 		// X3_ARQUIVO
			'01',;			// X3_ORDEM
			'B70_FILIAL',;	// X3_CAMPO
			'C',;			// X3_TIPO
			FWSizeFilial(),;// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Filial',;		// X3_TITULO
			'',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Filial',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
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

aAdd(aSX3,{	'B70',; 		// X3_ARQUIVO
			'02',;			// X3_ORDEM
			'B70_ALIMOV',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Alias Relac',;	// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Alias de Relacionamento',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;	// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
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
			"Informe o alias relacionado			",;
			"                                       "})

aAdd(aSX3,{	'B70',; 		// X3_ARQUIVO
			'03',;			// X3_ORDEM
			'B70_RECMOV',;	// X3_CAMPO
			'C',;			// X3_TIPO
			10,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Recno Relac',;	// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Recno de Relacionamento',;// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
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
			"Informe o recno relacionado			",;
			"                                       "})

aAdd(aSX3,{	'B70',; 		// X3_ARQUIVO
			'04',;			// X3_ORDEM
			'B70_SEQUEN',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Sequen',;	// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Sequencial',;// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'GetSXENum( "B70", "B70_SEQUEN" )',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			X3_OBRIGAT,;			// X3_OBRIGAT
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
			"Sequencial								",;
			"                                       "})

aAdd(aSX3,{	'B70',; 		// X3_ARQUIVO
			'05',;			// X3_ORDEM
			'B70_DATMOV',;	// X3_CAMPO
			'D',;			// X3_TIPO
			8,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Dt. Moviment',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Data da Movimen',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@D',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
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
			"Data do Movimento				        ",;
			"                                       "})

aAdd(aSX3,{	'B70',; 		// X3_ARQUIVO
			'06',;			// X3_ORDEM
			'B70_OPERAD',;	// X3_CAMPO
			'C',;			// X3_TIPO
			6,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cod Operador',;// X3_TITULO
			'',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Codigo do Operador',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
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
			"Codigo do Operador                     ",;
			"                                       "})

aAdd(aSX3,{	'B70',; 		// X3_ARQUIVO
			'07',;			// X3_ORDEM
			'B70_NOMOPE',;	// X3_CAMPO
			'C',;			// X3_TIPO
			40,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Operador',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Nome do Operador',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;	// X3_USADO
			'',;			// X3_RELACAO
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
			'USRRETNAME(B70->B70_OPERAD)',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Nome do Operador		              ",;
			"                                       "})

aAdd(aSX3,{	'B70',; 		// X3_ARQUIVO
			'08',;			// X3_ORDEM
			'B70_RELCOT',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Rel. Contato',;	// X3_TITULO
			'',;	// X3_TITSPA
			'',;	// X3_TITENG
			'Realização de Contato',;	// X3_DESCRIC
			'',;	// X3_DESCSPA
			'',;	// X3_DESCENG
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
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'0=Permite;1=Não Permite;2=Ausência de Contato',;// X3_CBOX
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
			"Se permite ou nao Realizar Contato     ",;
			"                                       "})

aAdd(aSX3,{	'B70',; 		// X3_ARQUIVO
			'09',;			// X3_ORDEM
			'B70_DATREA',;	// X3_CAMPO
			'D',;			// X3_TIPO
			8,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Dt Realiza',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Data de Realização',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@D',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'dDataBase',;	// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;	// X3_OBRIGAT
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
			"Data da Realizacao",;
			"                                       "})

aAdd(aSX3,{	'B70',; 		// X3_ARQUIVO
			'10',;			// X3_ORDEM
			'B70_HORREA',;	// X3_CAMPO
			'C',;			// X3_TIPO
			5,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Hora Realiza',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Hora da Realização',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'99:99',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'Time()',;// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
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
			"Hora da Realização",;
			"                                       "})

aAdd(aSX3,{	'B70',; 		// X3_ARQUIVO
			'11',;			// X3_ORDEM
			'B70_CODDEP',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cod. Depto  ',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Codigo do Depto    ',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'PlsSeek("SX5",1,"BL"+M->B70_CODDEP,"B70_DESDEP","X5_DESCRI")',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'BL',;		// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			X3_OBRIGAT,;			// X3_OBRIGAT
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
			"Codigo do departamento referente a     ",;
			"tabela BL do SX5                       "})


aAdd(aSX3,{	'B70',; 		// X3_ARQUIVO
			'12',;			// X3_ORDEM
			'B70_DESDEP',;	// X3_CAMPO
			'C',;			// X3_TIPO
			55,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Des. Depto  ',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Descrição do Depto ',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'If(Inclui,"",Posicione("SX5",1,xFilial("SX5")+ "BL" + B70->B70_CODDEP,"X5DESCRI()"))',;// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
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
			'Posicione("SX5",1,xFilial("SX5")+ "BL" + B70->B70_CODDEP,"X5DESCRI()")',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Descrição do departamento              ",;
			"                                       "})

aAdd(aSX3,{	'B70',; 		// X3_ARQUIVO
			'13',;			// X3_ORDEM
			'B70_CODCAR',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cod. Cargo  ',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Codigo do Cargo    ',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'PlsSeek("SX5",1,"BM"+M->B70_CODCAR,"B70_DESCAR","X5_DESCRI")',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'BM',;		// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			X3_OBRIGAT,;			// X3_OBRIGAT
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
			"Codigo do cargo referente a            ",;
			"tabela BM do SX5                       "})

aAdd(aSX3,{	'B70',; 		// X3_ARQUIVO
			'14',;			// X3_ORDEM
			'B70_DESCAR',;	// X3_CAMPO
			'C',;			// X3_TIPO
			55,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Des. Cargo  ',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Descrição do Cargo ',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'If(Inclui,"",Posicione("SX5",1,xFilial("SX5")+ "BM" + B70->B70_CODCAR,"X5DESCRI()"))',;// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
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
			'Posicione("SX5",1,xFilial("SX5") + "BM" + B70->B70_CODCAR,"X5DESCRI()")',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Descrição do cargo                     ",;
			"                                       "})


aAdd(aSX3,{	'B70',; 		// X3_ARQUIVO
			'15',;			// X3_ORDEM
			'B70_COPAGE',;	// X3_CAMPO
			'C',;			// X3_TIPO
			6,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cod Ope. Age',;// X3_TITULO
			'',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Cod Operador Agendado',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'ExistCpo("BX4",M->B70_COPAGE,1)',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'B7MPLS',;		// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			X3_OBRIGAT,;			// X3_OBRIGAT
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
			"Codigo do Operador Agendado            ",;
			"                                       "})

aAdd(aSX3,{	'B70',; 		// X3_ARQUIVO
			'16',;			// X3_ORDEM
			'B70_NOPAGE',;	// X3_CAMPO
			'C',;			// X3_TIPO
			40,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Operador Agen',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Nome Operador Age',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'If(Inclui,USRRETNAME(M->B70_COPAGE),USRRETNAME(B70->B70_COPAGE))',;			// X3_RELACAO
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
			'USRRETNAME(B70->B70_COPAGE)',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Nome do Operador Agendado              ",;
			"                                       "})

aAdd(aSX3,{	'B70',; 		// X3_ARQUIVO
			'17',;			// X3_ORDEM
			'B70_DATAGE',;	// X3_CAMPO
			'D',;			// X3_TIPO
			8,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Dt Agendame',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Data Agendamento',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@D',;			// X3_PICTURE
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
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			X3_OBRIGAT,;	// X3_OBRIGAT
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
			"Data do Agendamento",;
			"                                       "})

aAdd(aSX3,{	'B70',; 		// X3_ARQUIVO
			'18',;			// X3_ORDEM
			'B70_HORAGE',;	// X3_CAMPO
			'C',;			// X3_TIPO
			5,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Hora Agendam',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Hora do Agendamento',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'99:99',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;	// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			X3_OBRIGAT,;			// X3_OBRIGAT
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
			"Hora do agendamento",;
			"                                       "})

aAdd(aSX3,{	'B70',; 		// X3_ARQUIVO
			'19',;			// X3_ORDEM
			'B70_RELCON',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Reali Confir',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Realização Confirmada',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'"0"',;	// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'0=Não;1=Sim',;			// X3_CBOX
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
			"Auditoria Participativa foi realizada",;
			"                                       "})

aAdd(aSX3,{	'B71',; 		// X3_ARQUIVO
			'01',;			// X3_ORDEM
			'B71_FILIAL',;	// X3_CAMPO
			'C',;			// X3_TIPO
			FWSizeFilial(),;// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Filial',;		// X3_TITULO
			'',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Filial',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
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

aAdd(aSX3,{	'B71',; 		// X3_ARQUIVO
			'02',;			// X3_ORDEM
			'B71_ALIMOV',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Alias Relac',;	// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Alias de Relacionamento',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;	// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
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
			"Informe o alias relacionado			",;
			"                                       "})

aAdd(aSX3,{	'B71',; 		// X3_ARQUIVO
			'03',;			// X3_ORDEM
			'B71_RECMOV',;	// X3_CAMPO
			'C',;			// X3_TIPO
			10,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Recno Relac',;	// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Recno de Relacionamento',;// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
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
			"Informe o recno relacionado			",;
			"                                       "})

aAdd(aSX3,{	'B71',; 		// X3_ARQUIVO
			'04',;			// X3_ORDEM
			'B71_SEQUEN',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Sequen',;	// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Sequencial',;// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'GetSXENum( "B71", "B71_SEQUEN" )',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			X3_OBRIGAT,;			// X3_OBRIGAT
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
			"Sequencial								",;
			"                                       "})

aAdd(aSX3,{	'B71',; 		// X3_ARQUIVO
			'05',;			// X3_ORDEM
			'B71_DATMOV',;	// X3_CAMPO
			'D',;			// X3_TIPO
			8,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Dt. Moviment',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Data da Movimen',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@D',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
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
			"Data do Movimento				        ",;
			"                                       "})


aAdd(aSX3,{	'B71',; 		// X3_ARQUIVO
			'06',;			// X3_ORDEM
			'B71_OPERAD',;	// X3_CAMPO
			'C',;			// X3_TIPO
			6,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cod Operador',;// X3_TITULO
			'',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Codigo do Operador',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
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
			"Codigo do Operador                     ",;
			"                                       "})

aAdd(aSX3,{	'B71',; 		// X3_ARQUIVO
			'07',;			// X3_ORDEM
			'B71_NOMOPE',;	// X3_CAMPO
			'C',;			// X3_TIPO
			40,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Operador',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Nome do Operador',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;	// X3_USADO
			'',;			// X3_RELACAO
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
			'USRRETNAME(B71->B71_OPERAD)',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Nome do Operador		              ",;
			"                                       "})

aAdd(aSX3,{	'B71',; 		// X3_ARQUIVO
			'08',;			// X3_ORDEM
			'B71_SEGMEN',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Segmento',;	// X3_TITULO
			'',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Segmento',;	// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'PlsSeek("SX5",1,"C6" + M->B71_SEGMEN,"B71_DESSEG","X5_DESCRI")',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'GetNewPar("MV_PLSENSE","1")',;			// X3_RELACAO
			'C6',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			X3_OBRIGAT,;			// X3_OBRIGAT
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
			"Codigo do Segmento					    ",;
			"Tabela C6 do SX5                       "})

aAdd(aSX3,{	'B71',; 		// X3_ARQUIVO
			'09',;			// X3_ORDEM
			'B71_DESSEG',;	// X3_CAMPO
			'C',;			// X3_TIPO
			55,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Des. Segmento',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Descrição do Segmento',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'Posicione("SX5",1,xFilial("SX5")+ "C6" + M->B71_SEGMEN,"X5DESCRI()")',;// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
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
			'Posicione("SX5",1,xFilial("SX5")+"C6" + B71->B71_SEGMEN,"X5DESCRI()")',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Descrição do Segmento					",;
			"                                       "})

aAdd(aSX3,{	'B71',; 		// X3_ARQUIVO
			'10',;			// X3_ORDEM
			'B71_CODDEP',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cod. Depto',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Codigo do Depto',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'PlsSeek("SX5",1,"BL"+M->B71_CODDEP,"B71_DESDEP","X5_DESCRI")',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'BL',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			X3_OBRIGAT,;	// X3_OBRIGAT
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
			"Codigo do departamento referente a     ",;
			"tabela BL do SX5                       "})

aAdd(aSX3,{	'B71',; 		// X3_ARQUIVO
			'11',;			// X3_ORDEM
			'B71_DESDEP',;	// X3_CAMPO
			'C',;			// X3_TIPO
			55,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Des. Depto  ',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Descrição do Depto ',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'If(Inclui,"",Posicione("SX5",1,xFilial("SX5")+ "BL" + B71->B71_CODDEP,"X5DESCRI()"))',;// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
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
			'Posicione("SX5",1,xFilial("SX5")+"BL" + B71->B71_CODDEP,"X5DESCRI()")',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Descrição do departamento              ",;
			"                                       "})

aAdd(aSX3,{	'B71',; 		// X3_ARQUIVO
			'12',;			// X3_ORDEM
			'B71_LISPRO',;	// X3_CAMPO
			'M',;			// X3_TIPO
			500,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'List Procedi',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Lista de Procedimento',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'',;	// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;	// X3_OBRIGAT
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
			"Lista de procedimentos",;
			"                                       "})

aAdd(aSX3,{	'B71',; 		// X3_ARQUIVO
			'13',;			// X3_ORDEM
			'B71_OBS',;	// X3_CAMPO
			'M',;			// X3_TIPO
			200,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Observação',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Observação',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;// X3_RELACAO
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
			"Observação",;
			"                                       "})


aAdd(aSX3,{	'B72',; 		// X3_ARQUIVO
			'01',;			// X3_ORDEM
			'B72_FILIAL',;	// X3_CAMPO
			'C',;			// X3_TIPO
			FWSizeFilial(),;// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Filial',;		// X3_TITULO
			'',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Filial',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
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

aAdd(aSX3,{	'B72',; 		// X3_ARQUIVO
			'02',;			// X3_ORDEM
			'B72_ALIMOV',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Alias Relac',;	// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Alias de Relacionamento',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;	// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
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
			"Informe o alias relacionado			",;
			"                                       "})

aAdd(aSX3,{	'B72',; 		// X3_ARQUIVO
			'03',;			// X3_ORDEM
			'B72_RECMOV',;	// X3_CAMPO
			'C',;			// X3_TIPO
			10,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Recno Relac',;	// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Recno de Relacionamento',;// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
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
			"Informe o recno relacionado			",;
			"                                       "})

aAdd(aSX3,{	'B72',; 		// X3_ARQUIVO
			'04',;			// X3_ORDEM
			'B72_DATMOV',;	// X3_CAMPO
			'D',;			// X3_TIPO
			8,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Dt. Moviment',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Data da Movimen',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@D',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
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
			"Data do Movimento				        ",;
			"                                       "})

aAdd(aSX3,{	'B72',; 		// X3_ARQUIVO
			'05',;			// X3_ORDEM
			'B72_OPERAD',;	// X3_CAMPO
			'C',;			// X3_TIPO
			6,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Operador An.',;// X3_TITULO
			'',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Cod do Operador da Analise',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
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
			"Codigo do Operador realizou a analise  ",;
			"                                       "})

aAdd(aSX3,{'B72',; 		// X3_ARQUIVO
			'06',;			// X3_ORDEM
			'B72_NOMOPE',;	// X3_CAMPO
			'C',;			// X3_TIPO
			40,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Operador',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Nome do Operador',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;	// X3_USADO
			'',;			// X3_RELACAO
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
			'USRRETNAME(B72->B72_OPERAD)',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Nome do Operador		              ",;
			"                                       "})

aAdd(aSX3,{'B72',; 		// X3_ARQUIVO
			'07',;			// X3_ORDEM
			'B72_INCONS',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Inconsistenc',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Inconsistencia',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Iif(M->B72_INCONS<>"1",Eval( {|| M->B72_TPPARE:="0",M->B72_TPINCO:="",M->B72_DETPIC:="",M->B72_OBSISA:="",.T.} ),.T.)',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'"2"',;			// X3_RELACAO
			'',;		// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'1=Sim;2=Pendente;3=Finalizada',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'B72->B72_RESAUT <> "1"',;// X3_WHEN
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
			"Inconsistencia",;
			"		                       "})

aAdd(aSX3,{'B72',; 		// X3_ARQUIVO
			'08',;			// X3_ORDEM
			'B72_TPPARE',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Tp Parecer',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Tipo de Parecer',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Iif(M->B72_TPPARE=="1",Eval({||M->B72_INCONS:="3",.T.}),Iif(M->B72_TPPARE=="2",Eval({||M->B72_INCONS:="1",.T.}),.T. ) )',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'"0"',;		// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'0=Em andamento;1=Concorda;2=Não concorda',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'B72->B72_RESAUT <> "1"',;			// X3_WHEN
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
			"Tipo do Parecer do auditor",;
			"Interna-Saúde                              "})

aAdd(aSX3,{'B72',; 		// X3_ARQUIVO
			'09',;			// X3_ORDEM
			'B72_TPINCO',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Tp Inconsist',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Tipo de Inconsistencia',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'PlsSeek("SX5",1,"C7"+M->B72_TPINCO,"B72_DETPIC","X5_DESCRI")',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'C7',;		// X3_F3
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
			'B72->B72_RESAUT <> "1" .And. M->B72_INCONS $ "1"',;			// X3_WHEN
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
			"Tipo de Inconsistencia",;
			"Tabela C7 do SX5                       "})

aAdd(aSX3,{	'B72',; 		// X3_ARQUIVO
			'10',;			// X3_ORDEM
			'B72_DETPIC',;	// X3_CAMPO
			'C',;			// X3_TIPO
			55,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Des. Tp Incon',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Descrição do Tp de Incons',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'If(Inclui,"",Posicione("SX5",1,xFilial("SX5")+ "C7" + B72->B72_TPINCO,"X5DESCRI()"))',;// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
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
			'Posicione("SX5",1,xFilial("SX5")+"C7" + B72->B72_TPINCO,"X5DESCRI()")',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Descrição do Tipo de Inconsistencia",;
			"                                       "})

aAdd(aSX3,{	'B72',; 		// X3_ARQUIVO
			'11',;			// X3_ORDEM
			'B72_OBSISA',;	// X3_CAMPO
			'M',;			// X3_TIPO
			200,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Obs. Saúde',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Observação Inter Saúde',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;// X3_RELACAO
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
			'B72->B72_RESAUT <> "1" .And. M->B72_INCONS $ "1"',;			// X3_WHEN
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
			"Observação auditor interna saúde",;
			"                                       "})

aAdd(aSX3,{	'B72',; 		// X3_ARQUIVO
			'12',;			// X3_ORDEM
			'B72_SEQPRO',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Seq Proc',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Sequencia do Procedimento',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;		// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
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
			"Sequencia do procedimento",;
			"                                       "})

aAdd(aSX3,{	'B72',; 		// X3_ARQUIVO
			'13',;			// X3_ORDEM
			'B72_CODPAD',;	// X3_CAMPO
			'C',;			// X3_TIPO
			2,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Tabela',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Codigo da Tabela',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;		// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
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
			"Codigo da Tabela",;
			"                                       "})

aAdd(aSX3,{'B72',; 		// X3_ARQUIVO
			'14',;			// X3_ORDEM
			'B72_CODPRO',;	// X3_CAMPO
			'C',;			// X3_TIPO
			16,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Procedimento',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Codigo do Procedimento',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;		// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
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
			"Codigo do Procedimento",;
			"                                       "})

aAdd(aSX3,{'B72',; 		// X3_ARQUIVO
			'15',;				// X3_ORDEM
			'B72_DESPRO',;	// X3_CAMPO
			'C',;				// X3_TIPO
			50,;				// X3_TAMANHO
			0,;					// X3_DECIMAL
			'Desc. Proc.',;	// X3_TITULO
			'',;				// X3_TITSPA
			'',;				// X3_TITENG
			'Descrição do Procedimento',;// X3_DESCRIC
			'',;				// X3_DESCSPA
			'',;				// X3_DESCENG
			'@!',;				// X3_PICTURE
			'',;				// X3_VALID
			X3_USADO,;			// X3_USADO
			'Posicione("BR8",1,xFilial("BR8")+B72->B72_CODPAD+B72->B72_CODPRO,"BR8_DESCRI")',;			// X3_RELACAO
			'',;		// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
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
			'Posicione("BR8",1,xFilial("BR8")+B72->B72_CODPAD+B72->B72_CODPRO,"BR8_DESCRI")',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Descrição do Procedimento",;
			"                                       "})

aAdd(aSX3,{'B72',; 		// X3_ARQUIVO
			'16',;			// X3_ORDEM
			'B72_CODGLO',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Glosa',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Codigo da Glosa',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;		// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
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
			"Codigo da Glosa",;
			"                                       "})

aAdd(aSX3,{'B72',; 		// X3_ARQUIVO
			'17',;			// X3_ORDEM
			'B72_DESGLO',;	// X3_CAMPO
			'C',;			// X3_TIPO
			120,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Desc. Glosa',; // X3_TITULO
			'',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Descrição da Glosa',;// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'Posicione("BCT",1,xFilial("BCT")+B53->B53_CODOPE+B72->B72_CODGLO,"BCT_DESCRI")',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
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
			'Posicione("BCT",1,xFilial("BCT")+B53->B53_CODOPE+B72->B72_CODGLO,"BCT_DESCRI")',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Descrição da Glosa",;
			"                                       "})

aAdd(aSX3,{'B72',; 		// X3_ARQUIVO
			'18',;			// X3_ORDEM
			'B72_PARECE',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Parecer',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Parecer',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'"2"',;			// X3_RELACAO
			'',;		// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			X3_OBRIGAT,;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'0=Autorizado;1=Negado;2=Em Analise',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'!PLS790INS()',;	// X3_WHEN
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
			"Parecer da analise do auditor",;
			"		                       "})

aAdd(aSX3,{'B72',; 		// X3_ARQUIVO
			'19',;			// X3_ORDEM
			'B72_ACOTOD',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cons. todos',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Cons. todos',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'"1"',;			// X3_RELACAO
			'',;		// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'0=Não;1=Sim',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;          // X3_WHEN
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
			"Considera para todas as Glosas",;
			"		                       "})

aAdd(aSX3,{'B72',; 		// X3_ARQUIVO
			'20',;			// X3_ORDEM
			'B72_OBSANA',;	// X3_CAMPO
			'M',;			// X3_TIPO
			200,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Obs. Analis',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Observação da Analise',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			X3_OBRIGAT,;	// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'!PLS790INS()',;// X3_WHEN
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
			"Observação auditor na analise",;
			"                                       "})

aAdd(aSX3,{'B72',; 		// X3_ARQUIVO
			'21',;			// X3_ORDEM
			'B72_MOTIVO',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Motivo',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Motivo',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'PlsSeek("SX5",1,"BU" + M->B72_MOTIVO,"B72_DESMOT","X5_DESCRI")',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'BU',;		// X3_F3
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
			'M->B72_PARECE=="0" .And. !PLS790INS()',;			// X3_WHEN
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
			"Motivo que a critica foi autorizada",;
			"Tabela BU do SX5"})

aAdd(aSX3,{'B72',; 		// X3_ARQUIVO
			'22',;			// X3_ORDEM
			'B72_DESMOT',;	// X3_CAMPO
			'C',;			// X3_TIPO
			120,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Des. Motivo',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Descrição do Motivo',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'If(Inclui,"",Posicione("SX5",1,xFilial("SX5")+ "BU" + B72->B72_MOTIVO,"X5DESCRI()"))',;// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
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
			'!PLS790INS()',;			// X3_WHEN
			'Posicione("SX5",1, xFilial("SX5") + "BU" + B72->B72_MOTIVO,"X5DESCRI()")',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Descrição do Motivo",;
			"                                       "})

aAdd(aSX3,{'B72',; 		// X3_ARQUIVO
			'23',;			// X3_ORDEM
			'B72_QTDAUT',;	// X3_CAMPO
			'N',;			// X3_TIPO
			9,;				// X3_TAMANHO
			2,;				// X3_DECIMAL
			'Qtd. Autori',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Qtd Autorizada',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'9999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'PLS790RVQ(2)',;			// X3_RELACAO
			'',;		// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'M->B72_PARECE=="0" .And. !PLS790INS()',;			// X3_WHEN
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
			"Quantidade Autorizada",;
			"                       "})

aAdd(aSX3,{'B72',; 		// X3_ARQUIVO
			'24',;			// X3_ORDEM
			'B72_VLRAUT',;	// X3_CAMPO
			'N',;			// X3_TIPO
			16,;				// X3_TAMANHO
			4,;				// X3_DECIMAL
			'Vlr. Aut Uni',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Valor Aut Unitario',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@E 99,999,999,999.9999',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'PLS790RVQ(1)',;			// X3_RELACAO
			'',;		// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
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
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Valor Autorizado",;
			"                       "})

aAdd(aSX3,{ "B72",;  			// Arquivo
			'25',;               // Ordem
			"B72_VALORI",;       // Campo
			"N",;                // Tipo
			16,;					// Tamanho
			2,;                  // Decimal
			"Vlr Aut Tot",;		// Titulo
			"Vlr Aut Tot",;         		// Titulo SPA
			"Vlr Aut Tot",;           		// Titulo ENG
			"Vlr Aut Tot",;// Descricao
			"Vlr Aut Tot",;         		// Descricao SPA
			"Vlr Aut Tot",;           		// Descricao ENG
			"@E 9,999,999,999,999.99",;				// Picture
			"",;                 // Valid
			X3_NAOUSADO,;            //X3_USADO
			'Iif(Inclui,0,B72->B72_QTDAUT*B72->B72_VLRAUT)',;                 // Relacao
			"",;		   	// F3
       	    1,;          //X3_NIVEL
          	X3_RESERV,;    //X3_RESERV
			"",;          // Check
			"",;          // Trigger
			"S",;         // Propri
			"S",;         // Browse
			"V",;         // Visual
			"V",;         // Context
			"",;          // Obrigat
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;		// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;		// X3_IDXSRV
			'N',;		// X3_ORTOGRA
			'N',;		// X3_IDXFLD
			'',;			// X3_TELA
			"Valor total do procedimento",;
			"                                       "})

aAdd(aSX3,{'B72',; 		// X3_ARQUIVO
			'25',;			// X3_ORDEM
			'B72_INFPRO',;	// X3_CAMPO
			'M',;			// X3_TIPO
			200,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Info. Proced',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Informacao do Procedimento',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'PLSINFPRO()',;// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;	// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;// X3_WHEN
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
			"Informacao sobre o procedimento",;
			"                                       "})


aAdd(aSX3,{'B72',; 		// X3_ARQUIVO
			'26',;			// X3_ORDEM
			'B72_COPERE',;	// X3_CAMPO
			'C',;			// X3_TIPO
			6,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Operador Sau',;// X3_TITULO
			'',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Codigo Operador Saúde',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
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
			"Codigo do Operador Interna-Saúde",;
			"                                       "})

aAdd(aSX3,{'B72',; 		// X3_ARQUIVO
			'27',;			// X3_ORDEM
			'B72_NOPERE',;	// X3_CAMPO
			'C',;			// X3_TIPO
			40,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Nome Op Sau.',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Nome Operador Int Saúde',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;	// X3_USADO
			'',;			// X3_RELACAO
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
			'USRRETNAME(B72->B72_COPERE)',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Nome do Operador Interna-Saude         ",;
			"                                       "})

aAdd(aSX3,{'B72',; 		// X3_ARQUIVO
			'28',;			// X3_ORDEM
			'B72_RESAUT',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Resp. Audit.',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Resposta do Auditor    ',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'0=Não;1=Sim',;// X3_CBOX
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
			"Se o questionamento da interna saude   ",;
			"teve resposta                          "})

aAdd(aSX3,{'B72',; 		// X3_ARQUIVO
			'29',;			// X3_ORDEM
			'B72_VIA',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Via Acesso',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Via de Acesso    ',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'BGR->(ExistCpo("BGR",PLSINTPAD()+M->B72_VIA,1))',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'PLS790RVQ(3)',;			// X3_RELACAO
			'BHRPLS',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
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
			'PLS790Whe2()',;			// X3_WHEN
			'',;			// X3_INIBRW
			'033',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"",;
			""})

aAdd(aSX3,{'B72',; 		// X3_ARQUIVO
			'30',;			// X3_ORDEM
			'B72_PERVIA',;	// X3_CAMPO
			'N',;			// X3_TIPO
			13,;				// X3_TAMANHO
			2,;				// X3_DECIMAL
			'% Via',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'% da Via ',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@E 999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'PLS790RVQ(4)',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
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
			'BE2->BE2_PROCCI=="1"',;			// X3_WHEN
			'',;			// X3_INIBRW
			'033',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"",;
			""})

aAdd(aSX3,{	'B73',; 		// X3_ARQUIVO
			'01',;			// X3_ORDEM
			'B73_FILIAL',;	// X3_CAMPO
			'C',;			// X3_TIPO
			FWSizeFilial(),;// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Filial',;		// X3_TITULO
			'',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Filial',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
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

aAdd(aSX3,{	'B73',; 		// X3_ARQUIVO
			'02',;			// X3_ORDEM
			'B73_ALIMOV',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Alias Relac',;	// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Alias de Relacionamento',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;	// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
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
			"Informe o alias relacionado			",;
			"                                       "})

aAdd(aSX3,{	'B73',; 		// X3_ARQUIVO
			'03',;			// X3_ORDEM
			'B73_RECMOV',;	// X3_CAMPO
			'C',;			// X3_TIPO
			10,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Recno Relac',;	// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Recno de Relacionamento',;// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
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
			"Informe o recno relacionado			",;
			"                                       "})

aAdd(aSX3,{	'B73',; 		// X3_ARQUIVO
			'04',;			// X3_ORDEM
			'B73_SEQPRO',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Seq Pro',;	// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Sequencial Procedimento',;// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			"Sequencial de ligacao com a B72		",;
			"                                       "})

aAdd(aSX3,{	'B73',; 		// X3_ARQUIVO
			'05',;			// X3_ORDEM
			'B73_CODGLO',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Glosa',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Codigo da Glosa',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
			'',;			// X3_RELACAO
			'',;		// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			"Codigo da Glosa",;
			"                                       "})

aAdd(aSX3,{	'B73',; 		// X3_ARQUIVO
			'06',;			// X3_ORDEM
			'B73_SEQUEN',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Sequen',;	// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Sequencial',;// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'GetSXENum( "B73", "B73_SEQUEN" )',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			X3_OBRIGAT,;			// X3_OBRIGAT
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
			"Sequencial								",;
			"                                       "})

aAdd(aSX3,{	'B73',; 		// X3_ARQUIVO
			'07',;			// X3_ORDEM
			'B73_DATMOV',;	// X3_CAMPO
			'D',;			// X3_TIPO
			8,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Dt. Moviment',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Data da Movimen',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@D',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;		// X3_USADO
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
			"Data do Movimento				        ",;
			"                                       "})

aAdd(aSX3,{	'B73',; 		// X3_ARQUIVO
			'08',;			// X3_ORDEM
			'B73_OPERAD',;	// X3_CAMPO
			'C',;			// X3_TIPO
			6,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cod Operador',;// X3_TITULO
			'',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Codigo do Operador',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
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
			'N',;			// X3_BROWSE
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
			"Codigo do Operador                     ",;
			"                                       "})

aAdd(aSX3,{	'B73',; 		// X3_ARQUIVO
			'09',;			// X3_ORDEM
			'B73_NOMOPE',;	// X3_CAMPO
			'C',;			// X3_TIPO
			40,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Operador',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Nome do Operador',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'USRRETNAME(B73->B73_OPERAD)',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Nome do Operador		              ",;
			"                                       "})

aAdd(aSX3,{	'B73',; 		// X3_ARQUIVO
			'10',;			// X3_ORDEM
			'B73_TPACAO',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Tp Ação',;// X3_TITULO
			'',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Tipo de Ação',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'"3"',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			X3_OBRIGAT,;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'0=Alterada;1=Nova Guia;2=Concorda;3=Não Concorda',;			// X3_CBOX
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
			"Tipo de Ação",;
			"                                       "})

aAdd(aSX3,{	'B73',; 		// X3_ARQUIVO
			'11',;			// X3_ORDEM
			'B73_DESRES',;	// X3_CAMPO
			'M',;			// X3_TIPO
			200,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Resposta',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Resposta',;		// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			X3_OBRIGAT,;			// X3_OBRIGAT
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
			"Resposta",;
			"                                       "})

cSeq := PLSRETSEQ('BEJ','BEJ_PARTIC')

aAdd(aSX3,{	'BEJ',; 		//X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'BEJ_PARTIC',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Partic.',;			// X3_TITULO
			'Partic.',;			// X3_TITSPA
			'Partic.',;			// X3_TITENG
			'Participativa',;			// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'0=Nao;1=Sim',;			// X3_CBOX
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
			'',;			// X3_AGRUP
			''})			//X3_POS

aAdd(aSX3,{	'BE2',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'BE2_VLRAPR',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			"Vlr Apr Uni",;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			"Vlr Apr Uni",;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			'S',;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{ "BE2",;  			// Arquivo
               '91',;               // Ordem
               "BE2_VALORI",;       // Campo
               "N",;                // Tipo
               16,;					// Tamanho
               2,;                  // Decimal
               "Vlr Apr Tot",;		// Titulo
               "Vlr Apr Tot",;         		// Titulo SPA
               "Vlr Apr Tot",;           		// Titulo ENG
               "Vlr Apr Tot",;// Descricao
               "Vlr Apr Tot",;         		// Descricao SPA
               "Vlr Apr Tot",;           		// Descricao ENG
               "@E 9,999,999,999,999.99",;				// Picture
               "",;                 // Valid
              X3_USADO,;            //X3_USADO
               'Iif(Inclui,0,BE2->BE2_QTDPRO*BE2->BE2_VLRAPR)',;                 // Relacao
               "",;		   	// F3
         	    1,;          //X3_NIVEL
	          X3_RESERV,;    //X3_RESERV
               "",;          // Check
               "",;          // Trigger
               "S",;         // Propri
               "",;         // Browse
               "V",;         // Visual
               "V",;         // Context
               "",;          // Obrigat
               '',;			// X3_VLDUSER
			   '',;			// X3_CBOX
			   '',;			// X3_CBOXSPA
			   '',;			// X3_CBOXENG
			   '',;			// X3_PICTVAR
			   '',;			// X3_WHEN
			   '',;			// X3_INIBRW
			   '',;			// X3_GRPSXG
			   '',;			// X3_FOLDER
			   'S',;		// X3_PYME
			   '',;			// X3_CONDSQL
			   '',;			// X3_CHKSQL
			   'N',;		// X3_IDXSRV
			   'N',;		// X3_ORTOGRA
			   'N',;		// X3_IDXFLD
			   '',;			// X3_TELA
			   "Valor total do procedimento",;
			   "                                       "})

cSeq := PLSRETSEQ('B45','B45_PARTIC')

aAdd(aSX3,{	'B45',; 		//X3_ARQUIVO
			cSeq,;			// X3_ORDEM
			'B45_PARTIC',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Partic.',;			// X3_TITULO
			'Partic.',;			// X3_TITSPA
			'Partic.',;			// X3_TITENG
			'Participativa',;			// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'0=Nao;1=Sim',;			// X3_CBOX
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
			'',;			// X3_AGRUP
			''})			//X3_POS

aAdd(aSX3,{	'B45',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'B45_VLRAPR',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			"Vlr Apr Uni",;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			"Vlr Apr Uni",;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			'S',;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			X3_OBRIGAT,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			"2",;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(  aSX3,{ "B45",;  			// Arquivo
               "R7",;               // Ordem
               "B45_VALAPT",;       // Campo
               "N",;                // Tipo
               16,;					// Tamanho
               2,;                  // Decimal
               "Vlr Apr Tot",;		// Titulo
               "Vlr Apr Tot",;         		// Titulo SPA
               "Vlr Apr Tot",;           		// Titulo ENG
               "Vlr Apr Tot",;// Descricao
               "Vlr Apr Tot",;         		// Descricao SPA
               "Vlr Apr Tot",;           		// Descricao ENG
               "@E 9,999,999,999,999.99",;				// Picture
               "",;                 // Valid
               X3_USADO,;            //X3_USADO
               'Iif(inclui,0,B45->B45_QTDPRO*B45->B45_VLRAPR)',;                 // Relacao
               "",;		   	// F3
         	    1,;          //X3_NIVEL
	           X3_RESERV,;    //X3_RESERV
               "",;          // Check
               "",;          // Trigger
               "S",;         // Propri
               "S",;         // Browse
               "V",;         // Visual
               "V",;         // Context
               "",;          // Obrigat
               '',;			// X3_VLDUSER
			   '',;			// X3_CBOX
			   '',;			// X3_CBOXSPA
			   '',;			// X3_CBOXENG
			   '',;			// X3_PICTVAR
			   '',;			// X3_WHEN
			   '',;			// X3_INIBRW
			   '',;			// X3_GRPSXG
			   '2',;		// X3_FOLDER
			   'S',;		// X3_PYME
			   '',;			// X3_CONDSQL
			   '',;			// X3_CHKSQL
			   'N',;		// X3_IDXSRV
			   'N',;		// X3_ORTOGRA
			   'N',;		// X3_IDXFLD
			   '',;			// X3_TELA
			   "Valor Total do procedimento",;
			   "                                       "})

aAdd(aSX3,{	'BD6',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'BD6_VLRAPR',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			"Vlr Apr Uni",;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			"Vlr Apr Uni",;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BD7',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'BD7_VLRAPR',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			"Vlr Apr Uni",;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			"Vlr Apr Uni",;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BDX',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'BDX_VLRAPR',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			"Vlr Apr Uni",;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			"Vlr Apr Uni",;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})


aAdd(aSX3,{	'BE1',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'BE1_RDACON',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			'B1HPLS',;		// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BEA',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'BEA_RDACON',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			'B1HPLS',;		// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BD5',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'BD5_RDACON',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			'B1HPLS',;		// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BE4',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'BE4_RDACON',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			'B1HPLS',;		// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

cSeq := PLSRETSEQ('B0E','B0E_CODPEG')

aAdd( aSX3, { ;
	'B0E'																	, ; //X3_ARQUIVO
	cSeq																	, ; //X3_ORDEM
	'B0E_CODPEG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. PEG'																, ; //X3_TITULO
	'Cod. PEG'																, ; //X3_TITSPA
	'Cod. PEG'																, ; //X3_TITENG
	'Codigo da PEG'															, ; //X3_DESCRIC
	'Codigo da PEG'															, ; //X3_DESCSPA
	'Codigo da PEG'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(65)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	'N'																		, ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})			// X3_TELA


cSeq := PLSRETSEQ('B0E','B0E_CODLDP',cSeq)

aAdd( aSX3, { ;
	'B0E'																	, ; //X3_ARQUIVO
	cSeq																	, ; //X3_ORDEM
	'B0E_CODLDP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. Local'															, ; //X3_TITULO
	'Cod. Local'															, ; //X3_TITSPA
	'Cod. Local'															, ; //X3_TITENG
	'Codigo do Local'														, ; //X3_DESCRIC
	'Codigo do Local'														, ; //X3_DESCSPA
	'Codigo do Local'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(65)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	'N'																		, ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})			// X3_TELA

	SX3->( DbSetOrder(2) )
	If SX3->( MsSeek("B0E_CODPRO") )
	   	cTexto += 'Foi alterado o campo "B0E_CODPRO"' + CHR(13) + CHR(10)
	EndIf

	aAdd(aSX3,{ "B0E",;  			// Arquivo
                NIL,;            	// Ordem
                "B0E_CODPRO",;       // Campo
				NIL																		, ; //X3_TIPO
				16																		, ; //X3_TAMANHO
				NIL																		, ; //X3_DECIMAL
				NIL															, ; //X3_TITULO
				NIL															, ; //X3_TITSPA
				NIL															, ; //X3_TITENG
				NIL													, ; //X3_DESCRIC
				NIL													, ; //X3_DESCSPA
				NIL													, ; //X3_DESCENG
				NIL																	, ; //X3_PICTURE
				NIL																		, ; //X3_VALID
				NIL					, ; //X3_USADO
				NIL																		, ; //X3_RELACAO
				NIL																		, ; //X3_F3
				NIL																		, ; //X3_NIVEL
				NIL														, ; //X3_RESERV
				NIL																		, ; //X3_CHECK
				NIL																		, ; //X3_TRIGGER
				NIL																		, ; //X3_PROPRI
				NIL																		, ; //X3_BROWSE
				NIL																		, ; //X3_VISUAL
				NIL																		, ; //X3_CONTEXT
				NIL																		, ; //X3_OBRIGAT
				NIL																		, ; //X3_VLDUSER
				NIL																		, ; //X3_CBOX
				NIL																		, ; //X3_CBOXSPA
				NIL																		, ; //X3_CBOXENG
				NIL																		, ; //X3_PICTVAR
				NIL																		, ; //X3_WHEN
				NIL																		, ; //X3_INIBRW
				NIL																		, ; //X3_GRPSXG
				NIL																		, ; //X3_FOLDER
				'N'																		, ; //X3_PYME
				'',;			// X3_CONDSQL
				'',;			// X3_CHKSQL
				'N',;			// X3_IDXSRV
				'N',;			// X3_ORTOGRA
				'N',;			// X3_IDXFLD
				''})			// X3_TELA

	SX3->( DbSetOrder(2) )
	If SX3->( MsSeek("B0E_NUMGUI") )
	   	cTexto += 'Foi alterado o campo "B0E_NUMGUI"' + CHR(13) + CHR(10)
	EndIf

	aAdd(aSX3,{ "B0E",;  			// Arquivo
                NIL,;            	// Ordem
                "B0E_NUMGUI",;       // Campo
				NIL																		, ; //X3_TIPO
				8																		, ; //X3_TAMANHO
				NIL																		, ; //X3_DECIMAL
				'Numero'															, ; //X3_TITULO
				'Numero'															, ; //X3_TITSPA
				'Numero'															, ; //X3_TITENG
				'Numero da Guia'													, ; //X3_DESCRIC
				'Numero da Guia'													, ; //X3_DESCSPA
				'Numero da Guia'													, ; //X3_DESCENG
				NIL																	, ; //X3_PICTURE
				NIL																		, ; //X3_VALID
				NIL					, ; //X3_USADO
				NIL																		, ; //X3_RELACAO
				NIL																		, ; //X3_F3
				NIL																		, ; //X3_NIVEL
				NIL														, ; //X3_RESERV
				NIL																		, ; //X3_CHECK
				NIL																		, ; //X3_TRIGGER
				NIL																		, ; //X3_PROPRI
				NIL																		, ; //X3_BROWSE
				NIL																		, ; //X3_VISUAL
				NIL																		, ; //X3_CONTEXT
				NIL																		, ; //X3_OBRIGAT
				NIL																		, ; //X3_VLDUSER
				NIL																		, ; //X3_CBOX
				NIL																		, ; //X3_CBOXSPA
				NIL																		, ; //X3_CBOXENG
				NIL																		, ; //X3_PICTVAR
				NIL																		, ; //X3_WHEN
				NIL																		, ; //X3_INIBRW
				NIL																		, ; //X3_GRPSXG
				NIL																		, ; //X3_FOLDER
				'N'																		, ; //X3_PYME
				'',;			// X3_CONDSQL
				'',;			// X3_CHKSQL
				'N',;			// X3_IDXSRV
				'N',;			// X3_ORTOGRA
				'N',;			// X3_IDXFLD
				''})			// X3_TELA

cSeq := PLSRETSEQ('B0D','B0D_OPERDA')

aAdd( aSX3, { ;
	'B0D'																	, ; //X3_ARQUIVO
	cSeq																	, ; //X3_ORDEM
	'B0D_OPERDA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ope. Rda'																, ; //X3_TITULO
	'Ope. Rda'																, ; //X3_TITSPA
	'Ope. Rda'																, ; //X3_TITENG
	'Operadora RDA'															, ; //X3_DESCRIC
	'Operadora RDA'															, ; //X3_DESCSPA
	'Operadora RDA'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSINTPAD()'																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(65)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	'N'																		, ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})			// X3_TELA

cSeq := PLSRETSEQ('B0D','B0D_TIPPRE',cSeq)

aAdd( aSX3, { ;
	'B0D'																	, ; //X3_ARQUIVO
	cSeq																	, ; //X3_ORDEM
	'B0D_TIPPRE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tp Prestador'															, ; //X3_TITULO
	'Tp Prestador'															, ; //X3_TITSPA
	'Tp Prestador'															, ; //X3_TITENG
	'Tipo do Prestador'														, ; //X3_DESCRIC
	'Tipo do Prestador'														, ; //X3_DESCSPA
	'Tipo do Prestador'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(65)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	'N'																		, ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})			// X3_TELA

cSeq := PLSRETSEQ('B0D','B0D_OPEUSR',cSeq)

aAdd( aSX3, { ;
	'B0D'																	, ; //X3_ARQUIVO
	cSeq																	, ; //X3_ORDEM
	'B0D_OPEUSR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ope. Usuario'															, ; //X3_TITULO
	'Ope. Usuario'															, ; //X3_TITSPA
	'Ope. Usuario'															, ; //X3_TITENG
	'Ope. Usuario'															, ; //X3_DESCRIC
	'Ope. Usuario'															, ; //X3_DESCSPA
	'Ope. Usuario'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(65)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	'N'																		, ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})			// X3_TELA

cSeq := PLSRETSEQ('B0D','B0D_CODEMP',cSeq)

aAdd( aSX3, { ;
	'B0D'																	, ; //X3_ARQUIVO
	cSeq																	, ; //X3_ORDEM
	'B0D_CODEMP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Empresa'																, ; //X3_TITULO
	'Empresa'																, ; //X3_TITSPA
	'Empresa'																, ; //X3_TITENG
	'Empresa'																, ; //X3_DESCRIC
	'Empresa'																, ; //X3_DESCSPA
	'Empresa'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(65)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	'N'																		, ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})			// X3_TELA

cSeq := PLSRETSEQ('B0D','B0D_MATRIC',cSeq)

aAdd( aSX3, { ;
	'B0D'																	, ; //X3_ARQUIVO
	cSeq																	, ; //X3_ORDEM
	'B0D_MATRIC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Matricula'																, ; //X3_TITULO
	'Matricula'																, ; //X3_TITSPA
	'Matricula'																, ; //X3_TITENG
	'Matricula'																, ; //X3_DESCRIC
	'Matricula'																, ; //X3_DESCSPA
	'Matricula'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(65)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	'N'																		, ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})			// X3_TELA

cSeq := PLSRETSEQ('B0D','B0D_TIPREG',cSeq)

aAdd( aSX3, { ;
	'B0D'																	, ; //X3_ARQUIVO
	cSeq																	, ; //X3_ORDEM
	'B0D_TIPREG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tp Registro'															, ; //X3_TITULO
	'Tp Registro'															, ; //X3_TITSPA
	'Tp Registro'															, ; //X3_TITENG
	'Tp Registro'															, ; //X3_DESCRIC
	'Tp Registro'															, ; //X3_DESCSPA
	'Tp Registro'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(65)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	'N'																		, ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})			// X3_TELA

cSeq := PLSRETSEQ('B0D','B0D_DIGITO',cSeq)

aAdd( aSX3, { ;
	'B0D'																	, ; //X3_ARQUIVO
	cSeq																	, ; //X3_ORDEM
	'B0D_DIGITO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Digito'																, ; //X3_TITULO
	'Digito'																, ; //X3_TITSPA
	'Digito'																, ; //X3_TITENG
	'Digito'																, ; //X3_DESCRIC
	'Digito'																, ; //X3_DESCSPA
	'Digito'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(65)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	'N'																		, ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})			// X3_TELA

cSeq := PLSRETSEQ('B0D','B0D_VIACAR',cSeq)

aAdd( aSX3, { ;
	'B0D'																	, ; //X3_ARQUIVO
	cSeq																	, ; //X3_ORDEM
	'B0D_VIACAR'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Via Cart.'																, ; //X3_TITULO
	'Via Cart.'																, ; //X3_TITSPA
	'Via Cart.'																, ; //X3_TITENG
	'Via do Cartao'															, ; //X3_DESCRIC
	'Via do Cartao'															, ; //X3_DESCSPA
	'Via do Cartao'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(65)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	'N'																		, ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})			// X3_TELA

cSeq := PLSRETSEQ('B0D','B0D_CODLDP',cSeq)

aAdd( aSX3, { ;
	'B0D'																	, ; //X3_ARQUIVO
	cSeq																	, ; //X3_ORDEM
	'B0D_CODLDP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. Local'															, ; //X3_TITULO
	'Cod. Local'															, ; //X3_TITSPA
	'Cod. Local'															, ; //X3_TITENG
	'Codigo do Local'														, ; //X3_DESCRIC
	'Codigo do Local'														, ; //X3_DESCSPA
	'Codigo do Local'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(65)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	'N'																		, ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})			// X3_TELA

cSeq := PLSRETSEQ('B0D','B0D_CODPEG',cSeq)

aAdd( aSX3, { ;
	'B0D'																	, ; //X3_ARQUIVO
	cSeq																	, ; //X3_ORDEM
	'B0D_CODPEG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. PEG'																, ; //X3_TITULO
	'Cod. PEG'																, ; //X3_TITSPA
	'Cod. PEG'																, ; //X3_TITENG
	'Codigo da PEG'															, ; //X3_DESCRIC
	'Codigo da PEG'															, ; //X3_DESCSPA
	'Codigo da PEG'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(65)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	'N'																		, ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})			// X3_TELA

cSeq := PLSRETSEQ('B0D','B0D_NUMGUI',cSeq)

aAdd( aSX3, { ;
	'B0D'																	, ; //X3_ARQUIVO
	cSeq																	, ; //X3_ORDEM
	'B0D_NUMGUI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Numero'																, ; //X3_TITULO
	'Numero'																, ; //X3_TITSPA
	'Numero'																, ; //X3_TITENG
	'Numero da Guia'														, ; //X3_DESCRIC
	'Numero da Guia'														, ; //X3_DESCSPA
	'Numero da Guia'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(65)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	'N'																		, ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})			// X3_TELA

cSeq := PLSRETSEQ('B0D','B0D_TIPINT',cSeq)

aAdd( aSX3, { ;
	'B0D'																	, ; //X3_ARQUIVO
	cSeq																	, ; //X3_ORDEM
	'B0D_TIPINT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Intern.'															, ; //X3_TITULO
	'Tipo Intern.'															, ; //X3_TITSPA
	'Tipo Intern.'															, ; //X3_TITENG
	'Tipo de Internacao'													, ; //X3_DESCRIC
	'Tipo de Internacao'													, ; //X3_DESCSPA
	'Tipo de Internacao'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(65)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Clinica;2=Cirurgica;3=Obstetrica;4=Pediatrica;5=Psiquiatrica'		, ; //X3_CBOX
	'1=Clinica;2=Cirurgica;3=Obstetrica;4=Pediatrica;5=Psiquiatrica'		, ; //X3_CBOXSPA
	'1=Clinica;2=Cirurgica;3=Obstetrica;4=Pediatrica;5=Psiquiatrica'		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		, ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})			// X3_TELA

cSeq := PLSRETSEQ('B0D','B0D_CID',cSeq)

aAdd( aSX3, { ;
	'B0D'																	, ; //X3_ARQUIVO
	cSeq																	, ; //X3_ORDEM
	'B0D_CID'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'CID Princip.'															, ; //X3_TITULO
	'CID Princip.'															, ; //X3_TITSPA
	'CID Princip.'															, ; //X3_TITENG
	'CID Principal'															, ; //X3_DESCRIC
	'CID Principal'															, ; //X3_DESCSPA
	'CID Principal'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'BA9->(ExistCpo("BA9",M->BE4_CID,1))'									, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'BA9PLS'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(65)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	'N'																		, ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})			// X3_TELA

cSeq := PLSRETSEQ('B0D','B0D_DATPRO',cSeq)

aAdd( aSX3, { ;
	'B0D'																	, ; //X3_ARQUIVO
	cSeq																	, ; //X3_ORDEM
	'B0D_DATPRO'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0 																		, ; //X3_DECIMAL
	'Data Intern.'															, ; //X3_TITULO
	'Data Intern.'															, ; //X3_TITSPA
	'Data Intern.'															, ; //X3_TITENG
	'Data da Internacao'													, ; //X3_DESCRIC
	'Data da Internacao'													, ; //X3_DESCSPA
	'Data da Internacao'													, ; //X3_DESCENG
	'@D'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(65)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	'N'																		, ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})			// X3_TELA


cSeq := PLSRETSEQ('B0D','B0D_HORPRO',cSeq)

aAdd( aSX3, { ;
	'B0D'																	, ; //X3_ARQUIVO
	cSeq																	, ; //X3_ORDEM
	'B0D_HORPRO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0 																		, ; //X3_DECIMAL
	'Hora Intern.'															, ; //X3_TITULO
	'Hora Intern.'															, ; //X3_TITSPA
	'Hora Intern.'															, ; //X3_TITENG
	'Hora da Internacao'													, ; //X3_DESCRIC
	'Hora da Internacao'													, ; //X3_DESCSPA
	'Hora da Internacao'													, ; //X3_DESCENG
	'@R !!:!!'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(65)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	'N'																		, ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})			// X3_TELA

cSeq := PLSRETSEQ('B0D',"B0D_GUIORI",cSeq)

	aAdd(aSX3,{ "B0D",;  			// Arquivo
               cSeq,;            	// Ordem
               "B0D_GUIORI",;       // Campo
               "C",;                // Tipo
               32,;					// Tamanho
               0,;                  // Decimal
               "Guia Origem",;			// Titulo
               "Guia Origem",;			// Titulo SPA
               "Guia Origem",;           // Titulo ENG
               "Numero da Guia Original Internacao",;   // Descricao
               "Numero da Guia Original Internacao",;   // Descricao SPA
               "Numero da Guia Original Internacao",;   // Descricao ENG
               "@!",;				// Picture
               "",;                 // Valid
              	X3_USADO,; //X3_USADO
               	"",;                 // Relacao
               	"",;					// F3
           	    1						, ; //X3_NIVEL
	   			X3_RESERV			, ; //X3_RESERV
                " ",;                // Check
                " ",;                // Trigger
                "S",;                // Propri
                "N",;                // Browse
                "V",;                // Visual
                "R",;                 // Context
                "",;                 // Obrigat
                "",;                 // VldUser
                "",;	    			// CBox
           		'',; 				//X3_CBOXSPA
				'',; 				//X3_CBOXENG
   				'',; 				//X3_PICTVAR
				'',;				 //X3_WHEN
				'',; 				//X3_INIBRW
				'',; 	    		//X3_GRPSXG
				'1',; 				//X3_FOLDER
				'N',; //X3_PYME
				'',;			// X3_CONDSQL
				'',;			// X3_CHKSQL
				'N',;			// X3_IDXSRV
				'N',;			// X3_ORTOGRA
				'N',;			// X3_IDXFLD
				'',;			// X3_TELA
				'Numero da Guia Original Internacao'})	//X3_HELP

cSeq := PLSRETSEQ('B0D',"B0D_NRLBOR",cSeq)

aAdd(aSX3,{ "B0D",;  			// Arquivo
               cSeq,;            	// Ordem
               "B0D_NRLBOR",;       // Campo
               "C",;                // Tipo
               18,;					// Tamanho
               0,;                  // Decimal
               "Nr. Lib. Or",;			// Titulo
               "Nr. Lib. Or",;			// Titulo SPA
               "Nr. Lib. Or",;           // Titulo ENG
               "Número Lib. Original",;   // Descricao
               "Número Lib. Original",;   // Descricao SPA
               "Número Lib. Original",;   // Descricao ENG
               "@!",;				// Picture
               "",;                 // Valid
              	X3_NAOUSADO,; //X3_USADO
               	"",;                 // Relacao
               	"",;					// F3
           	    1						, ; //X3_NIVEL
	   			X3_RESERV	, ; //X3_RESERV
                " ",;                // Check
                " ",;                // Trigger
                "S",;                // Propri
                "N",;                // Browse
                "A",;                // Visual
                "R",;                 // Context
                "",;                 // Obrigat
                "",;                 // VldUser
                "",;	    			// CBox
           		'',; 				//X3_CBOXSPA
				'',; 				//X3_CBOXENG
   				'',; 				//X3_PICTVAR
				'',;				 //X3_WHEN
				'',; 				//X3_INIBRW
				'',; 	    		//X3_GRPSXG
				'1',; 				//X3_FOLDER
				'N', ; //X3_PYME
				'',;			// X3_CONDSQL
				'',;			// X3_CHKSQL
				'N',;			// X3_IDXSRV
				'N',;			// X3_ORTOGRA
				'N',;			// X3_IDXFLD
				'',;		// X3_TELA
				'Numero liberacao Original Internacao'})	//X3_HELP

	SX3->( DbSetOrder(2) )
	If SX3->( MsSeek("B0D_GRAPAR") )
	   	cTexto += 'Foi alterado o campo "B0D_GRAPAR"' + CHR(13) + CHR(10)
	EndIf

	aAdd(aSX3,{	"B0D",;  			// Arquivo
                NIL,;            	// Ordem
                "B0D_GRAPAR",;       // Campo
				NIL																		, ; //X3_TIPO
				NIL																		, ; //X3_TAMANHO
				NIL																		, ; //X3_DECIMAL
				NIL															, ; //X3_TITULO
				NIL															, ; //X3_TITSPA
				NIL															, ; //X3_TITENG
				NIL													, ; //X3_DESCRIC
				NIL													, ; //X3_DESCSPA
				NIL													, ; //X3_DESCENG
				NIL																	, ; //X3_PICTURE
				'VAZIO() .Or. PLValGrauPa()', ; //X3_VALID
				NIL														, ; //X3_USADO
				NIL																		, ; //X3_RELACAO
				NIL																, ; //X3_F3
				NIL																		, ; //X3_NIVEL
				NIL														, ; //X3_RESERV
				NIL																		, ; //X3_CHECK
				NIL																		, ; //X3_TRIGGER
				NIL																		, ; //X3_PROPRI
				NIL																		, ; //X3_BROWSE
				NIL																		, ; //X3_VISUAL
				NIL																		, ; //X3_CONTEXT
				NIL																		, ; //X3_OBRIGAT
				NIL																		, ; //X3_VLDUSER
				NIL																		, ; //X3_CBOX
				NIL																		, ; //X3_CBOXSPA
				NIL																		, ; //X3_CBOXENG
				NIL																		, ; //X3_PICTVAR
				NIL																		, ; //X3_WHEN
				NIL																		, ; //X3_INIBRW
				NIL																		, ; //X3_GRPSXG
				NIL																		, ; //X3_FOLDER
				'N', ; //X3_PYME
				'',;			// X3_CONDSQL
				'',;			// X3_CHKSQL
				'N',;			// X3_IDXSRV
				'N',;			// X3_ORTOGRA
				'N',;			// X3_IDXFLD
				''})		// X3_TELA


	SX3->( DbSetOrder(2) )
	If SX3->( MsSeek("B0D_NUMINT") )
	   	cTexto += 'Foi alterado o campo "B0D_NUMINT"' + CHR(13) + CHR(10)
	EndIf

	aAdd(aSX3,{	"B0D",;  			// Arquivo
                NIL,;            	// Ordem
                "B0D_NUMINT",;       // Campo
				NIL																		, ; //X3_TIPO
				18																		, ; //X3_TAMANHO
				NIL																		, ; //X3_DECIMAL
				NIL															, ; //X3_TITULO
				NIL															, ; //X3_TITSPA
				NIL															, ; //X3_TITENG
				NIL													, ; //X3_DESCRIC
				NIL													, ; //X3_DESCSPA
				NIL													, ; //X3_DESCENG
				NIL																	, ; //X3_PICTURE
				NIL, ; //X3_VALID
				NIL														, ; //X3_USADO
				NIL																		, ; //X3_RELACAO
				NIL																, ; //X3_F3
				NIL																		, ; //X3_NIVEL
				NIL														, ; //X3_RESERV
				NIL																		, ; //X3_CHECK
				NIL																		, ; //X3_TRIGGER
				NIL																		, ; //X3_PROPRI
				NIL																		, ; //X3_BROWSE
				NIL																		, ; //X3_VISUAL
				NIL																		, ; //X3_CONTEXT
				NIL																		, ; //X3_OBRIGAT
				NIL																		, ; //X3_VLDUSER
				NIL																		, ; //X3_CBOX
				NIL																		, ; //X3_CBOXSPA
				NIL																		, ; //X3_CBOXENG
				NIL																		, ; //X3_PICTVAR
				NIL																		, ; //X3_WHEN
				NIL																		, ; //X3_INIBRW
				NIL																		, ; //X3_GRPSXG
				NIL																		, ; //X3_FOLDER
				'N', ; //X3_PYME
				'',;			// X3_CONDSQL
				'',;			// X3_CHKSQL
				'N',;			// X3_IDXSRV
				'N',;			// X3_ORTOGRA
				'N',;			// X3_IDXFLD
				''})		// X3_TELA

// Ajuste na tabela B0D - GUIA DE HONORARIO
aAdd( aSX3, { ;
	'B0D'																	, ; //X3_ARQUIVO
	NIL																	, ; //X3_ORDEM
	'B0D_CNES'															, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	NIL																		, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL															, ; //X3_TITULO
	NIL															, ; //X3_TITSPA
	NIL															, ; //X3_TITENG
	NIL													, ; //X3_DESCRIC
	NIL													, ; //X3_DESCSPA
	NIL													, ; //X3_DESCENG
	NIL													, ; //X3_PICTURE
	NIL													, ; //X3_VALID
	NIL													, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL																		, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL																		, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL																		, ; //X3_PROPRI
	NIL																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	NIL																		, ; //X3_WHEN
	NIL																		, ; //X3_INIBRW
	NIL																		, ; //X3_GRPSXG
	NIL																		, ; //X3_FOLDER
	'N', ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})		// X3_TELA

aAdd( aSX3, { ;
	'B0D'												, ; //X3_ARQUIVO
	NIL													, ; //X3_ORDEM
	'B0D_CPFEXE'										, ; //X3_CAMPO
	NIL													, ; //X3_TIPO
	NIL													, ; //X3_TAMANHO
	NIL													, ; //X3_DECIMAL
	NIL													, ; //X3_TITULO
	NIL													, ; //X3_TITSPA
	NIL													, ; //X3_TITENG
	NIL													, ; //X3_DESCRIC
	NIL													, ; //X3_DESCSPA
	NIL													, ; //X3_DESCENG
	NIL													, ; //X3_PICTURE
	NIL													, ; //X3_VALID
	NIL													, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL																		, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL																		, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL																		, ; //X3_PROPRI
	NIL																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	NIL																		, ; //X3_WHEN
	NIL																		, ; //X3_INIBRW
	NIL																		, ; //X3_GRPSXG
	NIL																		, ; //X3_FOLDER
	'N', ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})		// X3_TELA


aAdd( aSX3, { ;
	'B0D'																	, ; //X3_ARQUIVO
	NIL																	, ; //X3_ORDEM
	'B0D_CNESEX'															, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	NIL																		, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL															, ; //X3_TITULO
	NIL															, ; //X3_TITSPA
	NIL															, ; //X3_TITENG
	NIL													, ; //X3_DESCRIC
	NIL													, ; //X3_DESCSPA
	NIL													, ; //X3_DESCENG
	NIL													, ; //X3_PICTURE
	NIL													, ; //X3_VALID
	NIL													, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL																		, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL																		, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL																		, ; //X3_PROPRI
	NIL																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	NIL																		, ; //X3_WHEN
	NIL																		, ; //X3_INIBRW
	NIL																		, ; //X3_GRPSXG
	NIL																		, ; //X3_FOLDER
	'N', ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})		// X3_TELA


aAdd( aSX3, { ;
	'B0D'																	, ; //X3_ARQUIVO
	NIL																	, ; //X3_ORDEM
	'B0D_CODEXE'															, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	NIL															, ; //X3_TITULO
	NIL															, ; //X3_TITSPA
	NIL															, ; //X3_TITENG
	NIL													, ; //X3_DESCRIC
	NIL													, ; //X3_DESCSPA
	NIL													, ; //X3_DESCENG
	NIL													, ; //X3_PICTURE
	'ExistCpo("BB0",M->B0D_CODEXE,1) .And. PLSINTHON(M->B0D_CODEXE)'													, ; //X3_VALID
	X3_USADO													, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	'BB0PLS'																		, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	X3_RESERV																		, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL																		, ; //X3_PROPRI
	NIL																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	NIL																		, ; //X3_WHEN
	NIL																		, ; //X3_INIBRW
	NIL																		, ; //X3_GRPSXG
	NIL																		, ; //X3_FOLDER
	'N', ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})		// X3_TELA


aAdd( aSX3, { ;
	'B0D'																	, ; //X3_ARQUIVO
	NIL																		, ; //X3_ORDEM
	'B0D_OPERDA'															, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	NIL																		, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL																		, ; //X3_TITULO
	NIL																		, ; //X3_TITSPA
	NIL																		, ; //X3_TITENG
	NIL																		, ; //X3_DESCRIC
	NIL																		, ; //X3_DESCSPA
	NIL																		, ; //X3_DESCENG
	NIL																		, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL																		, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL																		, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL																		, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL																		, ; //X3_PROPRI
	NIL																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	NIL																		, ; //X3_WHEN
	NIL																		, ; //X3_INIBRW
	NIL																		, ; //X3_GRPSXG
	NIL																		, ; //X3_FOLDER
	'N', ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})		// X3_TELA

aAdd(aSX3,{	'B0D',; 		// X3_ARQUIVO
			NIL,;			// X3_ORDEM
			'B0D_CODEXE',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			'BB0PLS',;		// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

//
// Tabela BX4
//
If !SX3->( dbSeek("BX4_DIRFAX") )
aAdd( aSX3, { ;
	'BX4'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'BX4_DIRDOC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	60																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Diret. Doc. guias'													, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Diretorio de documentos da guia'									, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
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
	'M->BX4_MOTDOC == "1"'												, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME
EndIf

aAdd( aSX3, { ;
	 'B67'																, ; //X3_ARQUIVO
	 '01'																	, ; //X3_ORDEM
	 'B67_FILIAL'														, ; //X3_CAMPO
	 'C'																	, ; //X3_TIPO
	 8																		, ; //X3_TAMANHO
	 0																		, ; //X3_DECIMAL
	 'Filial'																, ; //X3_TITULO
	 'Filial'																, ; //X3_TITSPA
	 'Filial'																, ; //X3_TITENG
	 'Filial'																, ; //X3_DESCRIC
	 'Filial'																, ; //X3_DESCSPA
	 'Filial'																, ; //X3_DESCENG
	 '@!'																	, ; //X3_PICTURE
	 ''																	, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	 ''																	, ; //X3_RELACAO
	 ''																	, ; //X3_F3
	 0																		, ; //X3_NIVEL
	 Chr(128) + Chr(128)												, ; //X3_RESERV
	 ''																	, ; //X3_CHECK
	 ''																	, ; //X3_TRIGGER
	 'S'																	, ; //X3_PROPRI
	 ''																	, ; //X3_BROWSE
	 'V'																	, ; //X3_VISUAL
	 ''																	, ; //X3_CONTEXT
	 ''																	, ; //X3_OBRIGAT
	 ''																	, ; //X3_VLDUSER
	 ''																	, ; //X3_CBOX
	 ''																	, ; //X3_CBOXSPA
	 ''																	, ; //X3_CBOXENG
	 ''																	, ; //X3_PICTVAR
	 ''																	, ; //X3_WHEN
	 ''																	, ; //X3_INIBRW
	 '033'																, ; //X3_GRPSXG
	 ''																	, ; //X3_FOLDER
	 ''																	, ; //X3_PYME
	 ''																	} ) //X3_AGRUP

aAdd( aSX3, { ;
	 'B67'															, ; //X3_ARQUIVO
	 '02'																, ; //X3_ORDEM
	 'B67_SEQUEN'										 			, ; //X3_CAMPO
	 'C'																, ; //X3_TIPO
	 3																	, ; //X3_TAMANHO
	 0																	, ; //X3_DECIMAL
	 'Sequen'															, ; //X3_TITULO
	 ''																, ; //X3_TITSPA
	 ''																, ; //X3_TITENG
	 'Sequencial'													, ; //X3_DESCRIC
	 ''																, ; //X3_DESCSPA
	 ''																, ; //X3_DESCENG
	 '@'																, ; //X3_PICTURE
	 ''																, ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	 ''																, ; //X3_RELACAO
	 ''																, ; //X3_F3
	 1																	, ; //X3_NIVEL
	 Chr(254) + Chr(192)											, ; //X3_RESERV
	 ''																, ; //X3_CHECK
	 ''																, ; //X3_TRIGGER
	 ''																, ; //X3_PROPRI
	 'S'																, ; //X3_BROWSE
	 'V'																, ; //X3_VISUAL
	 ''																, ; //X3_CONTEXT
	 ''																, ; //X3_OBRIGAT
	 ''																, ; //X3_VLDUSER
	 ''																, ; //X3_CBOX
	 ''																	, ; //X3_CBOXSPA
	 ''																	, ; //X3_CBOXENG
	 ''																	, ; //X3_PICTVAR
	 ''																	, ; //X3_WHEN
	 ''																	, ; //X3_INIBRW
	 ''																	, ; //X3_GRPSXG
	 ''																	, ; //X3_FOLDER
	 ''																	, ; //X3_PYME
	 ''																	} ) //X3_AGRUP

aAdd( aSX3, { ;
	 'B67'																	, ; //X3_ARQUIVO
	 '03'																	, ; //X3_ORDEM
	 'B67_CODPAD'															, ; //X3_CAMPO
	 'C'																	, ; //X3_TIPO
	 2																		, ; //X3_TAMANHO
	 0																		, ; //X3_DECIMAL
	 'Cod Tp Padra'														, ; //X3_TITULO
	 'Cod Tp Padra'														, ; //X3_TITSPA
	 'Cod Tp Padra'														, ; //X3_TITENG
	 'Codigo da Tabela Padrao'												, ; //X3_DESCRIC
	 'Codigo do Tabela  Padrao'											, ; //X3_DESCSPA
	 'Codigo do Tabela  Padrao'											, ; //X3_DESCENG
	 '@!'																	, ; //X3_PICTURE
	 ''																	, ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	 ''																	, ; //X3_RELACAO
	 ''																	, ; //X3_F3
	 1																		, ; //X3_NIVEL
	 Chr(254) + Chr(65)													, ; //X3_RESERV
	 ''																	, ; //X3_CHECK
	 ''																	, ; //X3_TRIGGER
	 'S'																	, ; //X3_PROPRI
	 'N'																	, ; //X3_BROWSE
	 'V'																	, ; //X3_VISUAL
	 'R'																	, ; //X3_CONTEXT
	 ''																	, ; //X3_OBRIGAT
	 ''																	, ; //X3_VLDUSER
	 ''																	, ; //X3_CBOX
	 ''																	, ; //X3_CBOXSPA
	 ''																	, ; //X3_CBOXENG
	 ''																	, ; //X3_PICTVAR
	 ''																	, ; //X3_WHEN
	 ''																	, ; //X3_INIBRW
	 ''																	, ; //X3_GRPSXG
	 ''																	, ; //X3_FOLDER
	 ''																	, ; //X3_PYME
	 ''																	} ) //X3_AGRUP

aAdd( aSX3, { ;
	 'B67'																	, ; //X3_ARQUIVO
	 '04'																	, ; //X3_ORDEM
	 'B67_CODPRO'															, ; //X3_CAMPO
	 'C'																	, ; //X3_TIPO
	 16																	, ; //X3_TAMANHO
	 0																		, ; //X3_DECIMAL
	 'Cod Proced.'															, ; //X3_TITULO
	 'Cod Proced.'															, ; //X3_TITSPA
	 'Cod Proced.'															, ; //X3_TITENG
	 'Codigo do Procedimento'												, ; //X3_DESCRIC
	 'Codigo do Procedimento'												, ; //X3_DESCSPA
	 'Codigo do Procedimento'												, ; //X3_DESCENG
	 '@!'																	, ; //X3_PICTURE
	 ''																	, ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	 ''																	, ; //X3_RELACAO
	 ''																	, ; //X3_F3
	 1																		, ; //X3_NIVEL
	 Chr(254) + Chr(65)													, ; //X3_RESERV
	 ''																	, ; //X3_CHECK
	 ''																	, ; //X3_TRIGGER
	 'S'																	, ; //X3_PROPRI
	 'N'																	, ; //X3_BROWSE
	 'V'																	, ; //X3_VISUAL
	 'R'																	, ; //X3_CONTEXT
	 ''																	, ; //X3_OBRIGAT
	 ''																	, ; //X3_VLDUSER
	 ''																	, ; //X3_CBOX
	 ''																	, ; //X3_CBOXSPA
	 ''																	, ; //X3_CBOXENG
	 ''																	, ; //X3_PICTVAR
	 ''																	, ; //X3_WHEN
	 ''																	, ; //X3_INIBRW
	 ''																	, ; //X3_GRPSXG
	 ''																	, ; //X3_FOLDER
	 ''																	, ; //X3_PYME
	 ''																	} ) //X3_AGRUP

aAdd( aSX3, { ;
	 'B67'																	, ; //X3_ARQUIVO
	 '05'																	, ; //X3_ORDEM
	 'B67_OPEMOV'															, ; //X3_CAMPO
	 'C'																	, ; //X3_TIPO
	 4																		, ; //X3_TAMANHO
	 0																		, ; //X3_DECIMAL
	 'Oper. Movto'															, ; //X3_TITULO
	 'Oper. Movto'															, ; //X3_TITSPA
	 'Oper. Movto'															, ; //X3_TITENG
	 'Oper. Movto'															, ; //X3_DESCRIC
	 'Oper. Movto'															, ; //X3_DESCSPA
	 'Oper. Movto'															, ; //X3_DESCENG
	 '@!'																	, ; //X3_PICTURE
	 ''																	, ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	 ''																	, ; //X3_RELACAO
	 ''																	, ; //X3_F3
	 1																		, ; //X3_NIVEL
	 Chr(254) + Chr(65)													, ; //X3_RESERV
	 ''																	, ; //X3_CHECK
	 ''																	, ; //X3_TRIGGER
	 'S'																	, ; //X3_PROPRI
	 'N'																	, ; //X3_BROWSE
	 'V'																	, ; //X3_VISUAL
	 'R'																	, ; //X3_CONTEXT
	 ''																	, ; //X3_OBRIGAT
	 ''																	, ; //X3_VLDUSER
	 ''																	, ; //X3_CBOX
	 ''																	, ; //X3_CBOXSPA
	 ''																	, ; //X3_CBOXENG
	 ''																	, ; //X3_PICTVAR
	 ''																	, ; //X3_WHEN
	 ''																	, ; //X3_INIBRW
	 ''																	, ; //X3_GRPSXG
	 ''																	, ; //X3_FOLDER
	 ''																	, ; //X3_PYME
	 ''																	} ) //X3_AGRUP

aAdd( aSX3, { ;
	 'B67'																	, ; //X3_ARQUIVO
	 '06'																	, ; //X3_ORDEM
	 'B67_ANOAUT'															, ; //X3_CAMPO
	 'C'																	, ; //X3_TIPO
	 4																		, ; //X3_TAMANHO
	 0																		, ; //X3_DECIMAL
	 'Ano Autor.'															, ; //X3_TITULO
	 'Ano Autor.'															, ; //X3_TITSPA
	 'Ano Autor.'															, ; //X3_TITENG
	 'Ano de Autororizacao'												, ; //X3_DESCRIC
	 'Ano de Autororizacao'												, ; //X3_DESCSPA
	 'Ano de Autororizacao'												, ; //X3_DESCENG
	 '@!'																	, ; //X3_PICTURE
	 ''																	, ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	 ''																	, ; //X3_RELACAO
	 ''																	, ; //X3_F3
	 1																		, ; //X3_NIVEL
	 Chr(254) + Chr(65)													, ; //X3_RESERV
	 ''																	, ; //X3_CHECK
	 ''																	, ; //X3_TRIGGER
	 'S'																	, ; //X3_PROPRI
	 'N'																	, ; //X3_BROWSE
	 'V'																	, ; //X3_VISUAL
	 'R'																	, ; //X3_CONTEXT
	 ''																	, ; //X3_OBRIGAT
	 ''																	, ; //X3_VLDUSER
	 ''																	, ; //X3_CBOX
	 ''																	, ; //X3_CBOXSPA
	 ''																	, ; //X3_CBOXENG
	 ''																	, ; //X3_PICTVAR
	 ''																	, ; //X3_WHEN
	 ''																	, ; //X3_INIBRW
	 ''																	, ; //X3_GRPSXG
	 ''																	, ; //X3_FOLDER
	 ''																	, ; //X3_PYME
	 ''																	} ) //X3_AGRUP

aAdd( aSX3, { ;
	 'B67'																	, ; //X3_ARQUIVO
	 '07'																	, ; //X3_ORDEM
	 'B67_MESAUT'															, ; //X3_CAMPO
	 'C'																	, ; //X3_TIPO
	 2																		, ; //X3_TAMANHO
	 0																		, ; //X3_DECIMAL
	 'Mes Autor.'															, ; //X3_TITULO
	 'Mes Autor.'															, ; //X3_TITSPA
	 'Mes Autor.'															, ; //X3_TITENG
	 'Mes de Autororizacao'												, ; //X3_DESCRIC
	 'Mes de Autororizacao'												, ; //X3_DESCSPA
	 'Mes de Autororizacao'												, ; //X3_DESCENG
	 '@!'																	, ; //X3_PICTURE
	 ''																	, ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	 ''																	, ; //X3_RELACAO
	 ''																	, ; //X3_F3
	 1																		, ; //X3_NIVEL
	 Chr(254) + Chr(65)													, ; //X3_RESERV
	 ''																	, ; //X3_CHECK
	 ''																	, ; //X3_TRIGGER
	 'S'																	, ; //X3_PROPRI
	 'N'																	, ; //X3_BROWSE
	 'V'																	, ; //X3_VISUAL
	 'R'																	, ; //X3_CONTEXT
	 ''																	, ; //X3_OBRIGAT
	 ''																	, ; //X3_VLDUSER
	 ''																	, ; //X3_CBOX
	 ''																	, ; //X3_CBOXSPA
	 ''																	, ; //X3_CBOXENG
	 ''																	, ; //X3_PICTVAR
	 ''																	, ; //X3_WHEN
	 ''																	, ; //X3_INIBRW
	 ''																	, ; //X3_GRPSXG
	 ''																	, ; //X3_FOLDER
	 ''																	, ; //X3_PYME
	 ''																	} ) //X3_AGRUP

aAdd( aSX3, { ;
	 'B67'																	, ; //X3_ARQUIVO
	 '08'																	, ; //X3_ORDEM
	 'B67_NUMAUT'															, ; //X3_CAMPO
	 'C'																	, ; //X3_TIPO
	 8																		, ; //X3_TAMANHO
	 0																		, ; //X3_DECIMAL
	 'Num Autor.'															, ; //X3_TITULO
	 'Num Autor.'															, ; //X3_TITSPA
	 'Num Autor.'															, ; //X3_TITENG
	 'Numero de Autorizacao'												, ; //X3_DESCRIC
	 'Numero de Autorizacao'												, ; //X3_DESCSPA
	 'Numero de Autorizacao'												, ; //X3_DESCENG
	 '@!'																	, ; //X3_PICTURE
	 ''																	, ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	 ''																	, ; //X3_RELACAO
	 ''																	, ; //X3_F3
	 1																		, ; //X3_NIVEL
	 Chr(254) + Chr(65)													, ; //X3_RESERV
	 ''																	, ; //X3_CHECK
	 ''																	, ; //X3_TRIGGER
	 'S'																	, ; //X3_PROPRI
	 'N'																	, ; //X3_BROWSE
	 'V'																	, ; //X3_VISUAL
	 'R'																	, ; //X3_CONTEXT
	 ''																	, ; //X3_OBRIGAT
	 ''																	, ; //X3_VLDUSER
	 ''																	, ; //X3_CBOX
	 ''																	, ; //X3_CBOXSPA
	 ''																	, ; //X3_CBOXENG
	 ''																	, ; //X3_PICTVAR
	 ''																	, ; //X3_WHEN
	 ''																	, ; //X3_INIBRW
	 ''																	, ; //X3_GRPSXG
	 ''																	, ; //X3_FOLDER
	 ''																	, ; //X3_PYME
	 ''																	} ) //X3_AGRUP

aAdd( aSX3, { ;
	 'B67'																	, ; //X3_ARQUIVO
	 '09'																	, ; //X3_ORDEM
	 'B67_ORIGEM'															, ; //X3_CAMPO
	 'C'																	, ; //X3_TIPO
	 1																		, ; //X3_TAMANHO
	 0																		, ; //X3_DECIMAL
	 'Origem'																, ; //X3_TITULO
	 'Origem'																, ; //X3_TITSPA
	 'Origem'																, ; //X3_TITENG
	 'Origem'																, ; //X3_DESCRIC
	 'Origem'																, ; //X3_DESCSPA
	 'Origem'																, ; //X3_DESCENG
	 '@!'																	, ; //X3_PICTURE
	 ''																	, ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	 ''																	, ; //X3_RELACAO
	 ''																	, ; //X3_F3
	 1																		, ; //X3_NIVEL
	 Chr(254) + Chr(65)													, ; //X3_RESERV
	 ''																	, ; //X3_CHECK
	 ''																	, ; //X3_TRIGGER
	 'S'																	, ; //X3_PROPRI
	 'N'																	, ; //X3_BROWSE
	 'V'																	, ; //X3_VISUAL
	 'R'																	, ; //X3_CONTEXT
	 ''																	, ; //X3_OBRIGAT
	 ''																	, ; //X3_VLDUSER
	 ''																	, ; //X3_CBOX
	 ''																	, ; //X3_CBOXSPA
	 ''																	, ; //X3_CBOXENG
	 ''																	, ; //X3_PICTVAR
	 ''																	, ; //X3_WHEN
	 ''																	, ; //X3_INIBRW
	 ''																	, ; //X3_GRPSXG
	 ''																	, ; //X3_FOLDER
	 ''																	, ; //X3_PYME
	 ''																	} ) //X3_AGRUP

aAdd( aSX3, { ;
	 'B67'																	, ; //X3_ARQUIVO
	 '10'																	, ; //X3_ORDEM
	 'B67_CODCRI'															, ; //X3_CAMPO
	 'C'																	, ; //X3_TIPO
	 3																		, ; //X3_TAMANHO
	 0																		, ; //X3_DECIMAL
	 'Cod. Critica'														, ; //X3_TITULO
	 'Cod. Critica'														, ; //X3_TITSPA
	 'Cod. Critica'														, ; //X3_TITENG
	 'Codigo da Critica'													, ; //X3_DESCRIC
	 'Codigo da Critica'													, ; //X3_DESCSPA
	 'Codigo da Critica'													, ; //X3_DESCENG
	 '@!'																	, ; //X3_PICTURE
	 ''																	, ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	 ''																	, ; //X3_RELACAO
	 ''																	, ; //X3_F3
	 1																		, ; //X3_NIVEL
	 Chr(254) + Chr(65)													, ; //X3_RESERV
	 ''																	, ; //X3_CHECK
	 ''																	, ; //X3_TRIGGER
	 'S'																	, ; //X3_PROPRI
	 'N'																	, ; //X3_BROWSE
	 'V'																	, ; //X3_VISUAL
	 'R'																	, ; //X3_CONTEXT
	 ''																	, ; //X3_OBRIGAT
	 ''																	, ; //X3_VLDUSER
	 ''																	, ; //X3_CBOX
	 ''																	, ; //X3_CBOXSPA
	 ''																	, ; //X3_CBOXENG
	 ''																	, ; //X3_PICTVAR
	 ''																	, ; //X3_WHEN
	 ''																	, ; //X3_INIBRW
	 ''																	, ; //X3_GRPSXG
	 ''																	, ; //X3_FOLDER
	 ''																	, ; //X3_PYME
	 ''																	} ) //X3_AGRUP

aAdd( aSX3, { ;
	 'B67'																	, ; //X3_ARQUIVO
	 '11'																	, ; //X3_ORDEM
	 'B67_DESCRI'															, ; //X3_CAMPO
	 'C'																	, ; //X3_TIPO
	 120																	, ; //X3_TAMANHO
	 0																		, ; //X3_DECIMAL
	 'Descricao'															, ; //X3_TITULO
	 'Descricao'															, ; //X3_TITSPA
	 'Descricao'															, ; //X3_TITENG
	 'Descricao da Critica'												, ; //X3_DESCRIC
	 'Descricao da Critica'												, ; //X3_DESCSPA
	 'Descricao da Critica'												, ; //X3_DESCENG
	 '@C'																	, ; //X3_PICTURE
	''																	, ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	 ''																	, ; //X3_RELACAO
	 ''																	, ; //X3_F3
	 1																		, ; //X3_NIVEL
	 Chr(254) + Chr(65)													, ; //X3_RESERV
	 ''																	, ; //X3_CHECK
	 ''																	, ; //X3_TRIGGER
	 'S'																	, ; //X3_PROPRI
	 'N'																	, ; //X3_BROWSE
	 'V'																	, ; //X3_VISUAL
	 'R'																	, ; //X3_CONTEXT
	 ''																	, ; //X3_OBRIGAT
	 ''																	, ; //X3_VLDUSER
	 ''																	, ; //X3_CBOX
	 ''																	, ; //X3_CBOXSPA
	 ''																	, ; //X3_CBOXENG
	 ''																	, ; //X3_PICTVAR
	 ''																	, ; //X3_WHEN
	 ''																	, ; //X3_INIBRW
	 ''																	, ; //X3_GRPSXG
	 ''																	, ; //X3_FOLDER
	 ''																	, ; //X3_PYME
	 ''																	} ) //X3_AGRUP

aAdd( aSX3, { ;
	 'B67'																	, ; //X3_ARQUIVO
	 '12'																	, ; //X3_ORDEM
	 'B67_INFORM'															, ; //X3_CAMPO
	 'C'																	, ; //X3_TIPO
	 50																	, ; //X3_TAMANHO
	 0																		, ; //X3_DECIMAL
	 'Informaca'															, ; //X3_TITULO
	 'Informaca'															, ; //X3_TITSPA
	 'Informaca'															, ; //X3_TITENG
	 'Informacao da Critica'												, ; //X3_DESCRIC
	 'Informacao da Critica'												, ; //X3_DESCSPA
	 'Informacao da Critica'												, ; //X3_DESCENG
	 '@C'																	, ; //X3_PICTURE
	 ''																	, ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	 ''																	, ; //X3_RELACAO
	 ''																	, ; //X3_F3
	 1																		, ; //X3_NIVEL
	 Chr(254) + Chr(65)													, ; //X3_RESERV
	 ''																	, ; //X3_CHECK
	 ''																	, ; //X3_TRIGGER
	 'S'																	, ; //X3_PROPRI
	 'N'																	, ; //X3_BROWSE
	 'V'																	, ; //X3_VISUAL
	 'R'																	, ; //X3_CONTEXT
	 ''																	, ; //X3_OBRIGAT
	 ''																	, ; //X3_VLDUSER
	 ''																	, ; //X3_CBOX
	 ''																	, ; //X3_CBOXSPA
	 ''																	, ; //X3_CBOXENG
	 ''																	, ; //X3_PICTVAR
	 ''																	, ; //X3_WHEN
	 ''																	, ; //X3_INIBRW
	 ''																	, ; //X3_GRPSXG
	 ''																	, ; //X3_FOLDER
	 ''																	, ; //X3_PYME
	 ''																	} ) //X3_AGRUP

// Guia de Honorario
SX3->( DbSetOrder(2) )
If !SX3->(MsSeek("B0D_RDACON"))

	If SX3->(MsSeek("B0D_CODRDA"))
	  SX3->(Reclock("SX3",.F.))
		  SX3->X3_CAMPO 	:= 'B0D_RDACON'
		  SX3->X3_TAMANHO 	:= 6
	  SX3->(MsUnlock())
	  cTexto += 'Foi alterado o nome do campo "B0D_CODRDA"' + CHR(13) + CHR(10)
	Endif

	If SX3->(MsSeek("B0D_RDAEXE"))
	  SX3->(Reclock("SX3",.F.))
		  SX3->X3_CAMPO 	:= 'B0D_CODRDA'
		  SX3->X3_TAMANHO 	:= 6
		  SX3->X3_VALID 	:= 'PLSZero() .And. ExistCpo("BAU",M->B0D_CODRDA,1) .And. PLSINTHON(M->B0D_CODRDA)'
	  SX3->(MsUnlock())
	  cTexto += 'Foi alterado o nome do campo "B0D_RDAEXE"' + CHR(13) + CHR(10)
	Endif
Else

	If SX3->(MsSeek("B0D_RDACON"))
	  SX3->(Reclock("SX3",.F.))
		  SX3->X3_TAMANHO 	:= 6
	  SX3->(MsUnlock())
	  cTexto += 'Foi alterado o nome do campo "B0D_RDACON"' + CHR(13) + CHR(10)
	Endif

	If SX3->(MsSeek("B0D_CODRDA"))
	  SX3->(Reclock("SX3",.F.))
		  SX3->X3_TAMANHO 	:= 6
		  SX3->X3_VALID 	:= 'PLSZero() .And. ExistCpo("BAU",M->B0D_CODRDA,1) .And. PLSINTHON(M->B0D_CODRDA)'
	  SX3->(MsUnlock())
	  cTexto += 'Foi alterado o nome do campo "B0D_CODRDA"' + CHR(13) + CHR(10)
	Endif
EndIf

SX3->( dbSetorder(02) )
If SX3->( dbSeek("BX4_MOTFAX") )
 SX3->( RecLock("SX3", .F.) )
  SX3->X3_CAMPO 	 := 'BX4_MOTDOC'
  SX3->X3_TITULO 	 := 'Monit. Doc. guias'
  SX3->X3_DESCRIC	 := 'Monitor de Documento das guias'
 SX3->( MsUnlock() )
 cTexto += 'Foi alterado o nome do campo "BX4_MOTFAX"' + CHR(13) + CHR(10)
Endif

SX3->( dbSetorder(02) )
If SX3->( dbSeek("BX4_DIRFAX") )
 SX3->( RecLock("SX3", .F.) )
  SX3->X3_CAMPO 	 := 'BX4_DIRDOC'
  SX3->X3_TITULO 	 := 'Diret. Doc. guias'
  SX3->X3_DESCRIC	 := 'Diretorio de documentos da guia'
 SX3->( MsUnlock() )
 cTexto += 'Foi alterado o nome do campo "BX4_DIRFAX"' + CHR(13) + CHR(10)
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza SX3                                                               |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua( Len(aSX3) )

dBSelectArea("SX3")
SX3->( DbSetOrder(2) )

cCampo := ""

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])

		lFound := SX3->( MsSeek( aSX3[i,3] ) )

		If !lFound
			SX3->( RecLock("SX3",.T.) )
		Else
			SX3->( RecLock("SX3",.F.) )
		EndIf

		lSX3	:= .T.
		If !(aSX3[i,1]$cAlias)
			cAlias += aSX3[i,1]+' '
			aAdd(aArqUpd,aSX3[i,1])
		EndIf

		cCampo += aSX3[i,3]+CHR(13)+CHR(10)
		For j:=1 To Len(aSX3[i])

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

				PutHelp("P"+aSX3[i,3],	{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
										{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
										{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},.T.)
			Endif
		Next j

		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionário de Dados...")
	EndIf
next i

If lSX3
	cTexto := "Foram alteradas as estruturas das seguintes tabelas : "+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10)
	cTexto += "Sendo criados/alterados os seguintes campos: "+ CHR(13)+CHR(10)+cCampo
EndIf

SX3->( dbSetorder(02) )
If SX3->( dbSeek("BX4_MOTFAX") )
 SX3->( RecLock("SX3", .F.) )
  SX3->X3_CAMPO 	 := 'BX4_MOTDOC'
  SX3->X3_TITULO 	 := 'Monit. Doc. guias'
  SX3->X3_DESCRIC	 := 'Monitor de Documento das guias'
 SX3->( MsUnlock() )
 cTexto += 'Foi alterado o nome do campo "BX4_MOTFAX"' + CHR(13) + CHR(10)
Endif

SX3->( dbSetorder(02) )
If SX3->( dbSeek("BX4_DIRFAX") )
 SX3->( RecLock("SX3", .F.) )
  SX3->X3_CAMPO 	 := 'BX4_DIRDOC'
  SX3->X3_TITULO 	 := 'Diret. Doc. guias'
  SX3->X3_DESCRIC	 := 'Diretorio de documentos da guia'
 SX3->( MsUnlock() )
 cTexto += 'Foi alterado o nome do campo "BX4_DIRFAX"' + CHR(13) + CHR(10)
Endif


Return(cTexto)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PlsAtuSIX ³ Autor ³ Alexander      		³ Data ³ 23/06/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza SIX                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador PLS                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PlsAtuSIX()

Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''
Local lDelInd   := .F.
aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

aAdd(aSIX,{	'B53',; 								// INDICE
			'1',;		   							// ORDEM
			'B53_FILIAL + B53_NUMGUI + B53_ORIMOV',;	// CHAVE
			"Numero da Guia + Origem Movto",;		// DESCRICAO
			"",;		// DESCSPA
			"",;		// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'B53',; 								// INDICE
			'2',;		   							// ORDEM
			'B53_FILIAL + B53_MATUSU',;// CHAVE
			"Matricula do Usuario",;// DESCRICAO
			"",;// DESCSPA
			"",;// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'B53',; 								// INDICE
			'3',;		   							// ORDEM
			'B53_FILIAL + B53_CODOPE + B53_CODLDP + B53_CODPEG + B53_NUMERO + B53_ORIMOV',;// CHAVE
			"Operadora + Local + Peg + Numero + Orimov",;// DESCRICAO
			"",;// DESCSPA
			"",;// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'B53',; 								// INDICE
			'4',;		   							// ORDEM
			'B53_FILIAL + B53_ALIMOV + B53_RECMOV',;// CHAVE
			"Alias Mov + Recno Mov",;// DESCRICAO
			"",;// DESCSPA
			"",;// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'N'})

aAdd(aSIX,{	'B53',; 								// INDICE
			'5',;		   							// ORDEM
			'B53_FILIAL + B53_PRIORI + DTOS(B53_DATMOV) + B53_HORMOV',;// CHAVE
			"Prioridade + Data Mov + Hora Mov",;// DESCRICAO
			"",;// DESCSPA
			"",;// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'B53',; 								// INDICE
			'6',;		   							// ORDEM
			'B53_FILIAL + DToS(B53_DATMOV) + B53_HORMOV + B53_NUMGUI + B53_ORIMOV',;// CHAVE
			"Data Mov + Hora Mov + Numero da Guia + Origem",;// DESCRICAO
			"",;// DESCSPA
			"",;// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'B53',; 								// INDICE
			'7',;		   							// ORDEM
			'B53_FILIAL + B53_SITUAC + B53_NUMGUI + B53_ORIMOV',;// CHAVE
			"Analisada + Numero da Guia + Origem",;// DESCRICAO
			"",;// DESCSPA
			"",;// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'B53',; 								// INDICE
			'8',;		   							// ORDEM
			'B53_FILIAL + B53_PARTIC + B53_NUMGUI + B53_ORIMOV',;// CHAVE
			"Participativa + Numero da Guia + Origem",;// DESCRICAO
			"",;// DESCSPA
			"",;// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'B53',; 								// INDICE
			'9',;		   							// ORDEM
			'B53_FILIAL + B53_DEMAND + B53_NUMGUI + B53_ORIMOV',;// CHAVE
			"Demanda + Numero da Guia + Origem",;// DESCRICAO
			"",;// DESCSPA
			"",;// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'B53',; 								// INDICE
			'A',;		   							// ORDEM
			'B53_FILIAL + B53_ENCAMI + B53_NUMGUI + B53_ORIMOV',;// CHAVE
			"Encaminhada + Numero da Guia + Origem",;// DESCRICAO
			"",;// DESCSPA
			"",;// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'B53',; 								// INDICE
			'B',;		   							// ORDEM
			'B53_FILIAL + B53_NOMUSR',;// CHAVE
			"Nome de Usuario",;// DESCRICAO
			"",;// DESCSPA
			"",;// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'BX3',; 								// INDICE
			'1',;		   							// ORDEM
			'BX3_FILIAL + BX3_OPERAD + BX3_TIPO + BX3_ALIAS',;// CHAVE
			"CodOpe + Tipo + Alias",;// DESCRICAO
			"",;// DESCSPA
			"",;// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'B67',; 								// INDICE
			'1',;		   							// ORDEM
			'B67_FILIAL+B67_OPEMOV+B67_ANOAUT+B67_MESAUT+B67_NUMAUT+B67_ORIGEM+B67_CODPAD+B67_CODPRO+B67_CODCRI+B67_DESCRI+B67_INFORM+B67_SEQUEN',;// CHAVE
			"Operadora + Ano + Mes + Num Autor. + Origem + Sequen + Proc + Tabela + Sequencial",;// DESCRICAO
			"",;// DESCSPA
			"",;// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'N'})

aAdd(aSIX,{	'B68',; 								// INDICE
			'1',;		   							// ORDEM
			'B68_FILIAL + B68_ALIMOV + B68_RECMOV + B68_NUMPRC + B68_TPPROC',;// CHAVE
			"Alias Mov + Recno Mov + Numero do processo + Tp Processo",;// DESCRICAO
			"",;// DESCSPA
			"",;// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'N'})


aAdd(aSIX,{	'B69',; 								// INDICE
			'1',;		   							// ORDEM
			'B69_FILIAL + B69_ALIMOV + B69_RECMOV + B69_SEQUEN',;// CHAVE
			"Alias Mov + Recno Mov + Sequencial",;// DESCRICAO
			"",;// DESCSPA
			"",;// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'N'})

aAdd(aSIX,{	'B70',; 								// INDICE
			'1',;		   							// ORDEM
			'B70_FILIAL + B70_ALIMOV + B70_RECMOV + B70_SEQUEN',;// CHAVE
			"Alias Mov + Recno Mov + Sequencial",;// DESCRICAO
			"",;// DESCSPA
			"",;// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'N'})

aAdd(aSIX,{	'B71',; 								// INDICE
			'1',;		   							// ORDEM
			'B71_FILIAL + B71_ALIMOV + B71_RECMOV + B71_SEQUEN',;// CHAVE
			"Alias Mov + Recno Mov + Sequencial",;// DESCRICAO
			"",;// DESCSPA
			"",;// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'N'})


aAdd(aSIX,{	'B72',; 								// INDICE
			'1',;		   							// ORDEM
			'B72_FILIAL + B72_ALIMOV + B72_RECMOV + B72_SEQPRO + B72_CODGLO + B72_CODPAD + B72_CODPRO',;// CHAVE
			"Alias Mov + Recno Mov + Seq Procedimento + Glosa + Tabela + Procedimento",;// DESCRICAO
			"",;// DESCSPA
			"",;// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'N'})

aAdd(aSIX,{	'B72',; 								// INDICE
			'2',;		   							// ORDEM
			'B72_FILIAL + B72_SEQPRO + B72_CODGLO + B72_CODPAD + B72_CODPRO + B72_ALIMOV + B72_RECMOV',;// CHAVE
			"Seq Procedimento + Glosa + Tabela + Procedimento + Alias Mov + Recno Mov ",;// DESCRICAO
			"",;// DESCSPA
			"",;// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'B72',; 								// INDICE
			'3',;		   							// ORDEM
			'B72_FILIAL + B72_ALIMOV + B72_RECMOV + B72_PARECE',;// CHAVE
			"Alias Mov + Recno Mov + Parecer",;// DESCRICAO
			"",;// DESCSPA
			"",;// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'N'})

aAdd(aSIX,{	'B73',; 								// INDICE
			'1',;		   							// ORDEM
			'B73_FILIAL + B73_ALIMOV + B73_RECMOV + B73_SEQPRO + B73_CODGLO + B73_SEQUEN',;// CHAVE
			"Alias Mov + Recno Mov + Seq Pro + Glosa + Sequencia",;// DESCRICAO
			"",;// DESCSPA
			"",;// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'N'})

aAdd(aSIX,{	'BEL',; 								// INDICE
			'1',;		   							// ORDEM
			'BEL_FILIAL + BEL_CODOPE + BEL_ANOINT + BEL_MESINT + BEL_NUMINT + BEL_SEQUEN',;// CHAVE
			"Operadora + Ano + Mes + Numero + Sequen",;// DESCRICAO
			"Operadora + Ano + Mes + Numero + Sequen",;// DESCSPA
			"Operadora + Ano + Mes + Numero + Sequen",;// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'BEL',; 								// INDICE
			'2',;		   							// ORDEM
			'BEL_FILIAL + BEL_CODOPE + BEL_ANOINT + BEL_MESINT + BEL_NUMINT + BEL_SEQUEN + BEL_CODGLO + BEL_DESGLO',;// CHAVE
			"Operadora + Ano + Mes + Numero + Sequen + Glosa + Descrição",;// DESCRICAO
			"Operadora + Ano + Mes + Numero + Sequen + Glosa + Descrição",;// DESCSPA
			"Operadora + Ano + Mes + Numero + Sequen + Glosa + Descrição",;// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'BEG',; 								// INDICE
			'1',;		   							// ORDEM
			'BEG_FILIAL + BEG_OPEMOV + BEG_ANOAUT + BEG_MESAUT + BEG_NUMAUT + BEG_SEQUEN',;// CHAVE
			"Operadora + Ano + Mes + Numero + Sequen",;// DESCRICAO
			"Operadora + Ano + Mes + Numero + Sequen",;// DESCSPA
			"Operadora + Ano + Mes + Numero + Sequen",;// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'BEG',; 								// INDICE
			'2',;		   							// ORDEM
			'BEG_FILIAL + BEG_OPEMOV + BEG_ANOAUT + BEG_MESAUT + BEG_NUMAUT + BEG_SEQUEN + BEG_CODGLO + BEG_DESGLO',;// CHAVE
			"Operadora + Ano + Mes + Numero + Sequen + Glosa + Descriçao",;// DESCRICAO
			"Operadora + Ano + Mes + Numero + Sequen + Glosa + Descriçao",;// DESCSPA
			"Operadora + Ano + Mes + Numero + Sequen + Glosa + Descriçao",;// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'BQZ',; 								// INDICE
			'1',;		   							// ORDEM
			'BQZ_FILIAL + BQZ_CODOPE + BQZ_ANOINT + BQZ_MESINT + BQZ_NUMINT + BQZ_SEQUEN',;// CHAVE
			"Operadora + Ano + Mes + Numero + Sequen",;// DESCRICAO
			"Operadora + Ano + Mes + Numero + Sequen",;// DESCSPA
			"Operadora + Ano + Mes + Numero + Sequen",;// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'BQZ',; 								// INDICE
			'2',;		   							// ORDEM
			'BQZ_FILIAL + BQZ_CODOPE + BQZ_ANOINT + BQZ_MESINT + BQZ_NUMINT + BQZ_SEQUEN + BQZ_CODGLO + BQZ_DESGLO',;// CHAVE
			"Operadora + Ano + Mes + Numero + Sequen + Glosa + Descrição",;// DESCRICAO
			"Operadora + Ano + Mes + Numero + Sequen + Glosa + Descrição",;// DESCSPA
			"Operadora + Ano + Mes + Numero + Sequen + Glosa + Descrição",;// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'B46',; 								// INDICE
			'1',;		   							// ORDEM
			'B46_FILIAL + B46_OPEMOV+ B46_ANOAUT + B46_MESAUT + B46_NUMAUT + B46_SEQUEN',;// CHAVE
			"Operadora + Ano + Mes + Numero + Sequen",;// DESCRICAO
			"Operadora + Ano + Mes + Numero + Sequen",;// DESCSPA
			"Operadora + Ano + Mes + Numero + Sequen",;// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'B46',; 								// INDICE
			'2',;		   							// ORDEM
			'B46_FILIAL + B46_OPEMOV+ B46_ANOAUT + B46_MESAUT + B46_NUMAUT + B46_SEQUEN + B46_CODGLO + B46_DESGLO',;// CHAVE
			"Operadora + Ano + Mes + Numero + Sequen + Glosa + Descrição",;// DESCRICAO
			"Operadora + Ano + Mes + Numero + Sequen + Glosa + Descrição",;// DESCSPA
			"Operadora + Ano + Mes + Numero + Sequen + Glosa + Descrição",;// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd( aSIX, {	'B0D'																	, ; //INDICE
				'3'																		, ; //ORDEM
				'B0D_FILIAL + B0D_RDACON'										, ; //CHAVE
				'Contratado'														, ; //DESCRICAO
				''														, ; //DESCSPA
				''														, ; //DESCENG
				'S'																		, ; //PROPRI
				''																		, ; //F3
				' '																		, ; //NICKNAME
				'S'																		} ) //SHOWPESQ

aAdd( aSIX, {	'B0D'																	, ; //INDICE
				'4'																		, ; //ORDEM
				'B0D_FILIAL + B0D_CODRDA'										, ; //CHAVE
				'Cód.Executan'														, ; //DESCRICAO
				''														, ; //DESCSPA
				''														, ; //DESCENG
				'S'																		, ; //PROPRI
				''																		, ; //F3
				' '																		, ; //NICKNAME
				'S'																		} ) //SHOWPESQ

aAdd( aSIX, {	'B0D'																	, ; //INDICE
				'5'																		, ; //ORDEM
				'B0D_FILIAL + B0D_OPEMOV + B0D_CODLDP + B0D_CODPEG + B0D_NUMGUI'										, ; //CHAVE
				'Oper. Movto. + Cd Lc Dig PG + Codigo PEG + Numero Guia'														, ; //DESCRICAO
				''														, ; //DESCSPA
				''														, ; //DESCENG
				'S'																		, ; //PROPRI
				''																		, ; //F3
				' '																		, ; //NICKNAME
				'S'																		} ) //SHOWPESQ



aAdd( aSIX, {	'B0E'																	, ; //INDICE
				'1'																		, ; //ORDEM
				'B0E_FILIAL + B0E_OPEMOV + B0E_ANOAUT + B0E_MESAUT + B0E_NUMAUT + B0E_SEQUEN'										, ; //CHAVE
				'Operadora + Ano + Mês + Número + Sequen'														, ; //DESCRICAO
				''														, ; //DESCSPA
				''														, ; //DESCENG
				'S'																		, ; //PROPRI
				''																		, ; //F3
				' '																		, ; //NICKNAME
				'S'																		} ) //SHOWPESQ

aAdd( aSIX, {	'B0E'																	, ; //INDICE
				'2'																		, ; //ORDEM
				'B0E_FILIAL + B0E_OPEMOV + B0E_ANOAUT + B0E_MESAUT + B0E_NUMAUT + B0E_CODPAD + B0E_CODPRO'										, ; //CHAVE
				'Operadora + Ano + Mês + Número + Cod Pad + Cod Pro'														, ; //DESCRICAO
				''														, ; //DESCSPA
				''														, ; //DESCENG
				'S'																		, ; //PROPRI
				''																		, ; //F3
				' '																		, ; //NICKNAME
				'N'																		} ) //SHOWPESQ

aAdd( aSIX, {	'BDS'																	, ; //INDICE
				'1'																		, ; //ORDEM
				'BDS_FILIAL + BDS_OPEMOV + BDS_ANOAUT+ BDS_MESAUT + BDS_NUMAUT + BDS_ORIGEM + BDS_CODPAD + BDS_CODPRO + BDS_SEQUEN'										, ; //CHAVE
				'Oper. Movto + Ano Autor. + Mes Autor. + Num Autor. + Origem + Cod Tp P', ; //DESCRICAO
				''														, ; //DESCSPA
				''														, ; //DESCENG
				'S'																		, ; //PROPRI
				''																		, ; //F3
				' '																		, ; //NICKNAME
				'S'																		} ) //SHOWPESQ


ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))

cTexto += STR0047+CHR(13)+CHR(10)  //"Indices atualizados  : "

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
		IncProc(STR0048) //"Atualizando dicionário de indices..."
	EndIf
Next i

Return(cTexto+CHR(13)+CHR(10))
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PlsAtuSX9 ³ Autor ³ Alexander      		³ Data ³ 23/06/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza SX9                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador PLS                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsAtuSX9()
Local cTexto    := ''
Local aSx9      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local lDelInd   := .F.

aEstrut := { 'X9_DOM'   , 'X9_IDENT'  , 'X9_CDOM'   , 'X9_EXPDOM', 'X9_EXPCDOM' ,'X9_PROPRI', ;
             'X9_LIGDOM', 'X9_LIGCDOM', 'X9_CONDSQL', 'X9_USEFIL', 'X9_ENABLE' }


aAdd(aSX9,{	'B53',; 								// DOM
			'001',;		   							// IDENT
			'BD6',;									// CDOM
			"B53_CODOPE+B53_CODLDP+B53_CODPEG+B53_NUMERO+B53_ORIMOV",;		// EXPDOM
			"BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV",;		//EXOCDOM
			"S",;									// PROPRI
			"1",;									// LIGDOM
			"N",;									// LIGCDOM
			"",;									// CONDSQL
			"S",;									// USERFIL
			'S'})									// ENABLE

aAdd(aSX9,{	'B53',; 								// DOM
			'004',;		   							// IDENT
			'B71',;									// CDOM
			"B53_ALIMOV+B53_RECMOV",;							// EXPDOM
			"B71_ALIMOV+B71_RECMOV",;							//EXOCDOM
			"S",;									// PROPRI
			"1",;									// LIGDOM
			"N",;									// LIGCDOM
			"",;									// CONDSQL
			"S",;									// USERFIL
			'S'})									// ENABLE

aAdd(aSX9,{	'B53',; 								// DOM
			'005',;		   							// IDENT
			'B72',;									// CDOM
			"B53_ALIMOV+B53_RECMOV",;							// EXPDOM
			"B72_ALIMOV+B72_RECMOV",;							//EXOCDOM
			"S",;									// PROPRI
			"1",;									// LIGDOM
			"N",;									// LIGCDOM
			"",;									// CONDSQL
			"S",;									// USERFIL
			'S'})									// ENABLE

//
// Dominio BE4
//
aAdd( aSX9, { ;
	'BE4'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'B53'																	, ; //X9_CDOM
	'BE4_FILIAL+BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO+BE4_ORIMOV'		, ; //X9_EXPDOM
	'B53_FILIAL+B53_CODOPE+B53_CODLDP+B53_CODPEG+B53_NUMERO+B53_ORIMOV'		, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

//
// Dominio BEA
//
aAdd( aSX9, { ;
	'BEA'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'B53'																	, ; //X9_CDOM
	'BEA_FILIAL+BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI+BEA_ORIMOV'		, ; //X9_EXPDOM
	'B53_FILIAL+B53_CODOPE+B53_CODLDP+B53_CODPEG+B53_NUMERO+B53_ORIMOV'		, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

ProcRegua(Len(aSX9))

dbSelectArea("SX9")
SX9->(DbSetOrder(2))

cTexto += STR0056+CHR(13)+CHR(10)  //"SX9 atualizados  : "

For i:= 1 To Len(aSX9)
	If !Empty(aSX9[i,1])
		If !MsSeek(aSX9[i,3]+aSX9[i,1])
			RecLock("SX9",.T.)
			lDelInd := .F.
		Else
			RecLock("SX9",.F.)
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		EndIf

		For j:=1 To Len(aSX9[i])
			If FieldPos(aEstrut[j])>0
				FieldPut(FieldPos(aEstrut[j]),aSX9[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()

		cTexto += +CHR(13)+CHR(10)+("X9_CDOM - "+aSX9[i,1])+CHR(13)+CHR(10)

		If lDelInd
			#IFDEF TOP
				TcInternal(60,RetSqlName(aSX9[i,1]) + "|" + RetSqlName(aSX9[i,1]) + aSX9[i,2]) //Exclui sem precisar baixar o TOP
			#ELSE
				cDelInd += aSX9[i,1]+"/"
			#ENDIF
		Endif

		IncProc(STR0057) //"Atualizando dicionário de Relacionamento..."
	EndIf
Next i

	PutHelp("PPL800VLD",{"Não é possível excluir guias",  "em análise pela auditoria."},{},{},.T.)
	PutHelp("SPL800VLD",{"É necessário a conclusão da análise."},{},{},.T.)

	PutHelp("PPL501V",{"O campo Diret.Doc. não foi preenchido."},{},{},.T.)
	PutHelp("SPL501V",{"É necessário preencher ","o campo Diret.Doc."},{},{},.T.)

	PutHelp("PPL790FAP",{"Esta guia não possui"," analise participativa."},{},{},.T.)
	PutHelp("SPL790FAP",{"Verifique a operação executada."},{},{},.T.)

Return(cTexto+CHR(13)+CHR(10))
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
LOCAL aRegs := {}
LOCAL cPerg := ""

DbSelectArea("SX1")
SX1->( DbSetOrder(1) )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ PLS790PRIO
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cPerg := "PLS790PRIO"

aAdd(aRegs,{cPerg,"01","Prioridade?","","","MV_CH1","N",1,0,1,"C","","MV_PAR01","Baixa","","","","","Media","","","","","Alta","","","","","","","","","","","","","","","S","","","",""})

PlsVldPerg(aRegs)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ PLS790PERS
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cPerg := "PLS790PERS"
aRegs := {}

aAdd(aRegs,{cPerg,"01","Operadora?"						,"","","MV_CH1","C",4 ,0,1,"G","","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","B89PLS","S","","","@!.!!!",""})
aAdd(aRegs,{cPerg,"02","Empresa?"						,"","","MV_CH2","C",4 ,0,1,"G","","MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","","BGBPLS","S","","","",""})
aAdd(aRegs,{cPerg,"03","Data Movimento De?"				,"","","MV_CH3","D",8 ,0,1,"G","","MV_PAR03","","","","","","","","","","","","","","","","","","","","","","","","","","S","","","@D",""})
aAdd(aRegs,{cPerg,"04","Data Movimento Ate?"			,"","","MV_CH4","D",8 ,0,1,"G","","MV_PAR04","","","","","","","","","","","","","","","","","","","","","","","","","","S","","","@D",""})
aAdd(aRegs,{cPerg,"05","Tipo de Glosa?"					,"","","MV_CH5","N",1 ,0,1,"C","","MV_PAR05","Todas","","","","","Operacional","","","","","Tecnica","","","","","Administrativa","","","","","","","","","","S","","","",""})
aAdd(aRegs,{cPerg,"06","Guias sem Analise?"				,"","","MV_CH6","N",1 ,0,1,"C","","MV_PAR06","Todas","","","","","Não","","","","","Sim","","","","","","","","","","","","","","","S","","","",""})
aAdd(aRegs,{cPerg,"07","Guia de minha Analise?"			,"","","MV_CH7","N",1 ,0,1,"C","","MV_PAR07","Todas","","","","","Não","","","","","Sim","","","","","","","","","","","","","","","S","","","",""})
aAdd(aRegs,{cPerg,"08","Departamento?"					,"","","MV_CH8","C",3 ,0,1,"G","","MV_PAR08","","","","","","","","","","","","","","","","","","","","","","","","","BL","S","","","",""})
aAdd(aRegs,{cPerg,"09","Tipo de Atendimento?"			,"","","MV_CH9","N",1 ,0,1,"C","","MV_PAR09","Todas","","","","","Autorização","","","","","Reembolso","","","","","","","","","","","","","","","S","","","",""})
aAdd(aRegs,{cPerg,"10","Tipo da Guia?"					,"","","MV_CHA","N",1 ,0,1,"C","","MV_PAR10","Todas","","","","","Sadt","","","","","Internação","","","","","Odontologica","","","","","","","","","","S","","","",""})
aAdd(aRegs,{cPerg,"11","Já Autorizada?"					,"","","MV_CHB","N",1 ,0,1,"C","","MV_PAR11","Todas","","","","","Não","","","","","Sim","","","","","Em Analise","","","","","","","","","","S","","","",""})
aAdd(aRegs,{cPerg,"12","Prioridade?"					,"","","MV_CHC","N",1 ,0,1,"C","","MV_PAR12","Todas","","","","","Baixa","","","","","Media","","","","","Alta","","","","","","","","","","S","","","",""})
aAdd(aRegs,{cPerg,"13","Numero da Autorização?"			,"","","MV_CHD","C",18,0,1,"G","","MV_PAR13","","","","","","","","","","","","","","","","","","","","","","","","","","S","","","",""})
aAdd(aRegs,{cPerg,"14","Beneficiário?"					,"","","MV_CHE","C",17,0,1,"G","","MV_PAR14","","","","","","","","","","","","","","","","","","","","","","","","","BY2PLS","S","","","",""})
aAdd(aRegs,{cPerg,"15","Rede de Atendimento?"			,"","","MV_CHF","C",6 ,0,1,"G","","MV_PAR15","","","","","","","","","","","","","","","","","","","","","","","","","BASPLS","S","","","",""})
aAdd(aRegs,{cPerg,"16","Solicitante?"					,"","","MV_CHG","C",6 ,0,1,"G","","MV_PAR16","","","","","","","","","","","","","","","","","","","","","","","","","BB0PLS","S","","","",""})
aAdd(aRegs,{cPerg,"17","Tabela?"						,"","","MV_CHH","C",2 ,0,1,"G","Eval({||_CodPad_:=MV_PAR17,.T.})","MV_PAR17","","","","","","","","","","","","","","","","","","","","","","","","","B41PLS","S","","","",""})
aAdd(aRegs,{cPerg,"18","Procedimento?"					,"","","MV_CHI","C",16,0,1,"G","","MV_PAR18","","","","","","","","","","","","","","","","","","","","","","","","","BDUPLS","S","","","",""})
aAdd(aRegs,{cPerg,"19","Regime Internação?"				,"","","MV_CHJ","N",1 ,0,1,"C","","MV_PAR19","Todas","","","","","Hospitalar","","","","","Hospital-Dia","","","","","Domiciliar","","","","","","","","","","S","","","",""})
aAdd(aRegs,{cPerg,"20","Condição de Atendimento?"		,"","","MV_CHK","N",1 ,0,1,"C","","MV_PAR20","Todas","","","","","Eletivo","","","","","Urgência","","","","","","","","","","","","","","","S","","","",""})
aAdd(aRegs,{cPerg,"21","Data Agendamento?"				,"","","MV_CHL","D",8 ,0,1,"G","","MV_PAR21","","","","","","","","","","","","","","","","","","","","","","","","","","S","","","@D",""})
aAdd(aRegs,{cPerg,"22","Realização. Confirmada?"		,"","","MV_CHM","N",1 ,0,1,"C","","MV_PAR22","Todas","","","","","Não","","","","","Sim","","","","","","","","","","","","","","","S","","","",""})
aAdd(aRegs,{cPerg,"23","Demanda?"						,"","","MV_CHN","N",1 ,0,1,"C","","MV_PAR23","Todas","","","","","Não","","","","","Sim","","","","","","","","","","","","","","","S","","","",""})
aAdd(aRegs,{cPerg,"24","Tipo de Processo?"				,"","","MV_CHO","C",3 ,0,1,"G","","MV_PAR24","","","","","","","","","","","","","","","","","","","","","","","","","BV","S","","","",""})
aAdd(aRegs,{cPerg,"25","Segmento?"						,"","","MV_CHP","C",3 ,0,1,"G","","MV_PAR25","","","","","","","","","","","","","","","","","","","","","","","","","C6","S","","","",""})
aAdd(aRegs,{cPerg,"26","Inconsistência?"		   		,"","","MV_CHQ","N",1 ,0,1,"C","","MV_PAR26","Todas","","","","","Sim","","","","","Pendente","","","","","Finalizada","","","","","","","","","","S","","","",""})
aAdd(aRegs,{cPerg,"27","Tipo de Inconsistência?"		,"","","MV_CHR","C",3 ,0,1,"G","","MV_PAR27","","","","","","","","","","","","","","","","","","","","","","","","","C7","S","","","",""})
aAdd(aRegs,{cPerg,"28","Tipo de Parecer?"				,"","","MV_CHS","N",1 ,0,1,"C","","MV_PAR28","Todas","","","","","Em andamento","","","","","Concorda","","","","","Não concorda","","","","","","","","","","S","","","",""})
aAdd(aRegs,{cPerg,"29","Guias que Analisei?"			,"","","MV_CHT","N",1 ,0,1,"C","","MV_PAR29","Todas","","","","","Não","","","","","Sim","","","","","","","","","","","","","","","S","","","",""})
aAdd(aRegs,{cPerg,"30","Em Andamento Interna-Saúde?"	,"","","MV_CHU","N",1 ,0,1,"C","","MV_PAR30","Todas","","","","","Não","","","","","Sim","","","","","","","","","","","","","","","S","","","",""})
aAdd(aRegs,{cPerg,"31","Municipio?"				 		,"","","MV_CHV","C",7 ,0,1,"G","","MV_PAR31","","","","","","","","","","","","","","","","","","","","","","","","","B57PLS","S","","","",""})
aAdd(aRegs,{cPerg,"32","Inconsistência por Auditor?"	,"","","MV_CHX","N",1 ,0,1,"C","","MV_PAR32","Todas","","","","","Sim","","","","","Pendente","","","","","Finalizada","","","","","","","","","","S","","","",""})

PlsVldPerg(aRegs)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return('SX1 : ' + cPerg + CHR(13) + CHR(10))
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ PLSAtuSX7³ Autor ³ Totvs				    ³ Data ³ 17.11.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX7()

Local aSX7   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
LOCAL lAtu := .F.
LOCAL cSeq := ""

aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC", "X7_PROPRI"}

aAdd(aSX7,{	'B70_COPAGE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'USRRETNAME(M->B70_COPAGE)',;			// X7_REGRA
			'B70_NOPAGE',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BX4',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BX4")+M->B70_COPAGE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI

aAdd(aSX7,{'B72_INCONS' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'iif(M->B72_INCONS="3","1","0")',;			// X7_REGRA
			'B72_TPPARE',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI

aAdd(aSX7,{	'B72_QTDAUT' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'M->B72_QTDAUT*M->B72_VLRAUT',;			// X7_REGRA
			'B72_VALORI',;			// X7_CDOMIN
	    	'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI

aAdd(aSX7,{	'B72_VLRAUT' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'M->B72_QTDAUT*M->B72_VLRAUT',;			// X7_REGRA
			'B72_VALORI',;			// X7_CDOMIN
	    	'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI

aAdd(aSX7,{	'BE2_QTDPRO' ,;		// X7_CAMPO
			'002',;			// X7_SEQUENC
			'M->BE2_QTDPRO*M->BE2_VLRAPR',;			// X7_REGRA
			'BE2_VALORI',;			// X7_CDOMIN
	    	'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI

aAdd(aSX7,{	'BE2_CODPRO' ,;		// X7_CAMPO
			'008',;			// X7_SEQUENC
			'If(EMPTY(BR8->BR8_PARTIC),"0",BR8->BR8_PARTIC)',;			// X7_REGRA
			'BE2_PARTIC',;			// X7_CDOMIN
	    	'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI

aAdd(aSX7,{	'BE2_VLRAPR' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'M->BE2_QTDPRO*M->BE2_VLRAPR',;			// X7_REGRA
			'BE2_VALORI',;			// X7_CDOMIN
	    	'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI

aAdd(aSX7,{	'BEJ_CODPRO' ,;		// X7_CAMPO
			'009',;			// X7_SEQUENC
			'If(EMPTY(BR8->BR8_PARTIC),"0",BR8->BR8_PARTIC)',;			// X7_REGRA
			'BEJ_PARTIC',;			// X7_CDOMIN
	    	'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI

aAdd(aSX7,{	'BEJ_VLRAPR' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'M->BEJ_QTDPRO*M->BEJ_VLRAPR',;			// X7_REGRA
			'BEJ_VALORI',;			// X7_CDOMIN
	    	'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI

aAdd(aSX7,{	'BEJ_QTDPRO' ,;		// X7_CAMPO
			'002',;			// X7_SEQUENC
			'M->BEJ_QTDPRO*M->BEJ_VLRAPR',;			// X7_REGRA
			'BEJ_VALORI',;			// X7_CDOMIN
	    	'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI

aAdd(aSX7,{	'B45_QTDPRO' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'M->B45_QTDPRO*M->B45_VLRAPR',;			// X7_REGRA
			'B45_VALAPT',;			// X7_CDOMIN
	    	'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI

aAdd(aSX7,{	'B45_CODPRO' ,;		// X7_CAMPO
			'002',;			// X7_SEQUENC
			'If(EMPTY(BR8->BR8_PARTIC),"0",BR8->BR8_PARTIC)',;			// X7_REGRA
			'BEJ_PARTIC',;			// X7_CDOMIN
	    	'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI

aAdd(aSX7,{	'B45_VLRAPR' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'M->B45_QTDPRO*M->B45_VLRAPR',;			// X7_REGRA
			'B45_VALAPT',;			// X7_CDOMIN
	    	'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI


aAdd(aSX7,{	'BQV_QTDPRO' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'M->BQV_QTDPRO*M->BQV_VLRAPR',;			// X7_REGRA
			'BQV_VALORI',;			// X7_CDOMIN
	    	'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI

aAdd(aSX7,{	'BQV_VLRAPR' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'M->BQV_QTDPRO*M->BQV_VLRAPR',;			// X7_REGRA
			'BQV_VALORI',;			// X7_CDOMIN
	    	'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI

aAdd(aSX7,{	'B72_VIA' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BGR->BGR_PERC',;			// X7_REGRA
			'B72_PERVIA',;			// X7_CDOMIN
	    	'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BGR',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BGR")+PLSINTPAD()+M->B72_VIA',;			// X7_CHAVE
			'',;			// X7_CONDIC
			''})			//X7_PROPRI


SX7->( dbSetorder(01) )
If SX7->( dbSeek("B72_VIA") )
	While !SX7->( Eof() ) .and. SX7->X7_CAMPO == "B72_VIA   "

		If SX7->X7_CDOMIN == "B72_PERVIA"
			SX7->( RecLock("SX7", .F.) )
				SX7->( dbDelete() )
			SX7->( MsUnlock() )

			cSeq := SX7->X7_SEQUENC
			lAtu := .T.

		Elseif lAtu
			SX7->( RecLock("SX7", .F.) )
				SX7->X7_SEQUENC := cSeq
			SX7->( MsUnlock() )

			cSeq := Soma1(cSeq)
		Endif

		SX7->( dbSkip() )
	Enddo
Endif

SX7->( dbSetorder(01) )
If SX7->( dbSeek("BE2_CODPRO") )
	While !SX7->( Eof() ) .and. SX7->X7_CAMPO == "BE2_CODPRO"

		If SX7->X7_CDOMIN == "BE2_NIVCRI"
			SX7->( RecLock("SX7", .F.) )
				SX7->( dbDelete() )
			SX7->( MsUnlock() )

			cSeq := SX7->X7_SEQUENC
			lAtu := .T.

		Elseif lAtu
			SX7->( RecLock("SX7", .F.) )
				SX7->X7_SEQUENC := cSeq
			SX7->( MsUnlock() )

			cSeq := Soma1(cSeq)
		Endif

		SX7->( dbSkip() )
	Enddo
Endif




dbSelectArea("SX7")
SX7->(DbSetOrder(1))
For i:= 1 To Len(aSX7)
	If !Empty(aSX7[i][1])
		If !Msseek(aSX7[i,1]+aSX7[i,2])
			RecLock("SX7",.T.)
		Else
			RecLock("SX7",.F.)
		Endif
		For j:=1 To Len(aSX7[i])
			If !Empty(FieldName(FieldPos(aEstrut[j])))
				FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		IncProc(STR0049) //"Atualizando Gatilhos..."
	EndIf
Next i

Return("")


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSXB ³ Autor ³ Alexander Santos		³ Data ³ 22/06/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao das consultas SXB	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ 				                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSXB()
Local aSXB   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
LOCAL cTexto	:= ''
aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}


aAdd(aSXB,{ "B7MPLS",; // Alias
			"1",;		// Tipo
			"01",;		// Sequencia
			"DB",;		// Coluna
			"Usuarios Protheus",;	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BX4"})		// Contem

aAdd(aSXB,{ "B7MPLS",; // Alias
			"2",;		// Tipo
			"01",;		// Sequencia
			"01",;		// Coluna
			"",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			''})		// Contem

aAdd(aSXB,{ "B7MPLS",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"01",;		// Coluna
			"Código",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			'BX4->BX4_CODOPE'})		// Contem

aAdd(aSXB,{ "B7MPLS",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"02",;		// Coluna
			"Descrição",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			'USRRETNAME(BX4->BX4_CODOPE)'})		// Contem

aAdd(aSXB,{ "B7MPLS",; // Alias
			"5",;		// Tipo
			"01",;		// Sequencia
			"01",;		// Coluna
			"",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			'BX4->BX4_CODOPE'})		// Contem

aAdd(aSXB,{ "B7MPLS",; // Alias
			"6",;		// Tipo
			"01",;		// Sequencia
			"",;		// Coluna
			"",;		// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BX4->BX4_CODDEP == M->B70_CODDEP .And. BX4->BX4_CODCAR == M->B70_CODCAR"})	// Contem

aAdd(aSXB,{ "BB4PLS",; // Alias
			"2",;		// Tipo
			"01",;		// Sequencia
			"01",;		// Coluna
			NIL,;		// Desc Portugues
			NIL,;		// Desc Espanhol
			NIL,;		// Desc Ingles
			"PLSPESUSER(.T.)"})	// Contem

aAdd(aSXB,{ "BAUPLS",; // Alias
			"6",;		// Tipo
			"01",;		// Sequencia
			"01",;		// Coluna
			'',;		// Desc Portugues
			'',;		// Desc Espanhol
			'',;		// Desc Ingles
			"BAW->(DbSeek(xFilial('BAW')+BAU->BAU_CODIGO+PLSINTPAD())) .And. PLSFilTp6('BAU')"})	// Contem

ProcRegua(Len(aSXB))
dbSelectArea("SXB")
SXB->(DbSetOrder(1))
For i:= 1 To Len(aSXB)

	If !MsSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
		RecLock("SXB",.T.)
	Else
		RecLock("SXB",.F.)
	Endif
	cTexto += aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4]+CHR(13)+CHR(10)
	For j:=1 To Len(aSXB[i])
		If !Empty(FieldName(FieldPos(aEstrut[j]))) .And. aSXB[i,j] != NIL
			FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
		EndIf
	Next j

	dbCommit()
	MsUnLock()
	IncProc(STR0050) //"Atualizando dicionário de consultas..."
Next i

cTexto := STR0051+CHR(13)+CHR(10)+cTexto+CHR(13)+CHR(10) //"Foram alteradas/criadas as seguintes consultas: "

Return(cTexto)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSX2 ³ Autor ³ Daher				    ³ Data ³ 11/11/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX2()
LOCAL cPath
LOCAL aSX2           := {}
LOCAL aEstrut        := {}
LOCAL i              := 0
LOCAL j              := 0
LOCAL lSX2	         := .F.
LOCAL cTexto         := ''
LOCAL cAlias         := ''

aEstrut:= { "X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA",;
			"X2_MODO","X2_MODOUN","X2_MODOEMP","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODULO","X2_DISPLAY"}

DbSelectarea("SX2")
SX2->( DbSetOrder(1) )
SX2->( MsSeek("BAU") )
cPath := SX2->X2_PATH

aAdd(aSX2,{	"B53",;								// Chave
			cPath,;								// Path
			"B53"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Auditoria de Guias",; 				// Nome Portugues
			"Auditoria de Guias",;				// Nome Espanhol
			"Auditoria de Guias",;				// nome ingles
			"",;								// Rotina
			"C",;								// Modo
			"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;									// Delet
			"",;								// TTS
			"B53_FILIAL + B53_CODOPE + B53_CODLDP + B53_CODPEG + B53_NUMERO + B53_ORIMOV + B53_RECMOV",;// Unico
			"N",;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"BX3",;								// Chave
			cPath,;								// Path
			"BX3"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Log de Utilizacao de Rotina",; 				// Nome Portugues
			"Log de Utilizacao de Rotina",;				// Nome Espanhol
			"Log de Utilizacao de Rotina",;				// nome ingles
			"",;								// Rotina
			"C",;								// Modo
			"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;									// Delet
			"",;								// TTS
			"BX3_FILIAL + BX3_OPERAD + BX3_TIPO + BX3_ALIAS",;// Unico
			"N",;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"B67",;								// Chave
			cPath,;								// Path
			"B67"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Itens - Aut. Forcadas Manual  ",; 				// Nome Portugues
			"",;				// Nome Espanhol
			"",;				// nome ingles
			"",;								// Rotina
			"C",;								// Modo
			"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;									// Delet
			"",;								// TTS
			"B67_FILIAL+B67_SEQUEN+B67_OPEMOV+B67_ANOAUT+B67_MESAUT+B67_NUMAUT+B67_ORIGEM+B67_CODPAD+B67_CODPRO+B67_CODCRI+B67_DESCRI+B67_INFORM",;// Unico
			"S",;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"B68",;								// Chave
			cPath,;								// Path
			"B68"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Demanda",; 				// Nome Portugues
			"",;				// Nome Espanhol
			"",;				// nome ingles
			"",;								// Rotina
			"C",;								// Modo
			"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;									// Delet
			"",;								// TTS
			"B68_FILIAL + B68_ALIMOV + B68_RECMOV + B68_NUMPRC + B68_TPPROC",;// Unico
			"N",;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"B69",;								// Chave
			cPath,;								// Path
			"B69"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Anotações",; 				// Nome Portugues
			"",;				// Nome Espanhol
			"",;				// nome ingles
			"",;								// Rotina
			"C",;								// Modo
			"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;									// Delet
			"",;								// TTS
			"B69_FILIAL + B69_ALIMOV + B69_RECMOV + B69_SEQUEN",;// Unico
			"N",;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"B70",;								// Chave
			cPath,;								// Path
			"B70"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Participativa",; 				// Nome Portugues
			"",;				// Nome Espanhol
			"",;				// nome ingles
			"",;								// Rotina
			"C",;								// Modo
			"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;									// Delet
			"",;								// TTS
			"B70_FILIAL + B70_ALIMOV + B70_RECMOV + B70_SEQUEN",;// Unico
			"N",;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"B71",;								// Chave
			cPath,;								// Path
			"B71"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Encaminhamento",; 				// Nome Portugues
			"",;				// Nome Espanhol
			"",;				// nome ingles
			"",;								// Rotina
			"C",;								// Modo
			"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;									// Delet
			"",;								// TTS
			"B71_FILIAL + B71_ALIMOV + B71_RECMOV + B71_SEQUEN",;// Unico
			"N",;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"B72",;								// Chave
			cPath,;								// Path
			"B72"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Interna Saúde",; 				// Nome Portugues
			"",;				// Nome Espanhol
			"",;				// nome ingles
			"",;								// Rotina
			"C",;								// Modo
			"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;									// Delet
			"",;								// TTS
			"B72_FILIAL + B72_ALIMOV + B72_RECMOV + B72_SEQPRO + B72_CODPAD + B72_CODPRO + B72_CODGLO",;// Unico
			"N",;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"B73",;								// Chave
			cPath,;								// Path
			"B73"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Interna Saúde Complemento",; 				// Nome Portugues
			"",;				// Nome Espanhol
			"",;				// nome ingles
			"",;								// Rotina
			"C",;								// Modo
			"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;									// Delet
			"",;								// TTS
			"B73_FILIAL + B73_ALIMOV + B73_RECMOV + B73_SEQPRO + B73_CODGLO + B73_SEQUEN",;// Unico
			"N",;								// PYME
			33})								// Modulo


aAdd(aSX2,{	"BEA",;								// Chave
			NIL,;								// Path
			"BEA"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Complementos Movimentacoes",; 				// Nome Portugues
			NIL,;				// Nome Espanhol
			NIL,;				// nome ingles
			NIL,;								// Rotina
			"C",;								// Modo
			"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;									// Delet
			NIL,;								// TTS
			"BEA_FILIAL + BEA_OPEMOV + BEA_ANOAUT + BEA_MESAUT + BEA_NUMAUT + DTOS(BEA_DATPRO) + BEA_HORPRO",;// Unico
			"N",;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"BE2",;								// Chave
			NIL,;								// Path
			"BE2"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Autorizacao e Procedimentos",; 				// Nome Portugues
			NIL,;				// Nome Espanhol
			NIL,;				// nome ingles
			NIL,;								// Rotina
			"C",;								// Modo
			"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;								// Delet
			NIL,;								// TTS
			"BE2_FILIAL + BE2_OPEMOV + BE2_ANOAUT + BE2_MESAUT + BE2_NUMAUT + BE2_SEQUEN",;// Unico
			"N",;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"BE4",;								// Chave
			NIL,;								// Path
			NIL,;// Arquivo
			NIL,; 				// Nome Portugues
			NIL,;				// Nome Espanhol
			NIL,;				// nome ingles
			NIL,;								// Rotina
			"C",;								// Modo
			"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;									// Delet
			NIL,;								// TTS
			"BE4_FILIAL+BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO+BE4_SITUAC+BE4_FASE",;// Unico
			NIL,;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"BEJ",;						// Chave
			NIL,;								// Path
			"BEJ"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Itens Autorizacao Internacao",; 				// Nome Portugues
			NIL,;				// Nome Espanhol
			NIL,;				// nome ingles
			NIL,;								// Rotina
			"C",;								// Modo
			"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;									// Delet
			NIL,;								// TTS
			"BEJ_FILIAL + BEJ_CODOPE + BEJ_ANOINT + BEJ_MESINT + BEJ_NUMINT + BEJ_SEQUEN",;// Unico
			"N",;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"BEL",;						// Chave
			NIL,;								// Path
			"BEL"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Criticas da Autorizacao",; 				// Nome Portugues
			NIL,;				// Nome Espanhol
			NIL,;				// nome ingles
			NIL,;								// Rotina
			"C",;								// Modo
			"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;									// Delet
			NIL,;								// TTS
			"BEL_FILIAL + BEL_CODOPE + BEL_ANOINT + BEL_MESINT + BEL_NUMINT + BEL_SEQUEN + BEL_CODGLO + BEL_DESGLO + BEL_SEQCRI",;// Unico
			"N",;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"BQV",;								// Chave
			NIL,;								// Path
			"BQV"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Evolucao das Diarias",; 				// Nome Portugues
			NIL,;				// Nome Espanhol
			NIL,;				// nome ingles
			NIL,;								// Rotina
			"C",;								// Modo
			"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;									// Delet
			NIL,;								// TTS
			"BQV_FILIAL + BQV_CODOPE + BQV_ANOINT + BQV_MESINT + BQV_NUMINT + BQV_SEQUEN",;// Unico
			"N",;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"BEG",;								// Chave
			NIL,;								// Path
			"BEG"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Autorizações Eventos Críticos ",; 				// Nome Portugues
			NIL,;				// Nome Espanhol
			NIL,;				// nome ingles
			NIL,;								// Rotina
			"C",;								// Modo
			"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;									// Delet
			NIL,;								// TTS
			"BEG_FILIAL + BEG_OPEMOV + BEG_ANOAUT + BEG_MESAUT + BEG_NUMAUT + BEG_SEQUEN + BEG_CODGLO + BEG_DESGLO + BEG_SEQCRI",;// Unico
			"N",;								// PYME
			33})								// Modulo


aAdd(aSX2,{	"BQZ",;								// Chave
			NIL,;								// Path
			"BQZ"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Criticas da Evolucao de Diaria",; 				// Nome Portugues
			NIL,;				// Nome Espanhol
			NIL,;				// nome ingles
			NIL,;								// Rotina
			"C",;								// Modo
			"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;									// Delet
			NIL,;								// TTS
			"BQZ_FILIAL + BQZ_CODOPE + BQZ_ANOINT + BQZ_MESINT + BQZ_NUMINT + BQZ_SEQUEN + BQZ_CODGLO + BQZ_DESGLO  + BQZ_SEQCRI",;// Unico
			"N",;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"B44",;								// Chave
			cPath,;								// Path
			"B44"+Substr(RetSqlName("BA1"),4),;// Arquivo
			NIL,; 				// Nome Portugues
			NIL,;				// Nome Espanhol
			NIL,;				// nome ingles
			NIL,;								// Rotina
			"C",;								// Modo
			"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;									// Delet
			NIL,;								// TTS
			"B44_FILIAL + B44_OPEMOV+ B44_ANOAUT + B44_MESAUT + B44_NUMAUT",;// Unico
			"N",;								// PYME
			33})								// Modulo


aAdd(aSX2,{	"B45",;								// Chave
			NIL,;								// Path
			"B45"+Substr(RetSqlName("BA1"),4),;// Arquivo
			NIL,; 				// Nome Portugues
			NIL,;				// Nome Espanhol
			NIL,;				// nome ingles
			NIL,;								// Rotina
			"C",;								// Modo
			"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;									// Delet
			NIL,;								// TTS
			"B45_FILIAL + B45_OPEMOV+ B45_ANOAUT + B45_MESAUT + B45_NUMAUT + B45_SEQUEN",;// Unico
			"N",;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"B46",;								// Chave
			NIL,;								// Path
			"B46"+Substr(RetSqlName("BA1"),4),;// Arquivo
			NIL,; 				// Nome Portugues
			NIL,;				// Nome Espanhol
			NIL,;				// nome ingles
			NIL,;								// Rotina
			"C",;								// Modo
			"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;									// Delet
			NIL,;								// TTS
			"B46_FILIAL + B46_OPEMOV+ B46_ANOAUT + B46_MESAUT + B46_NUMAUT + B46_SEQUEN + B46_CODGLO + B46_DESGLO",;// Unico
			"N",;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"B0D",;								// Chave
			Nil,;								// Path
			"B0D"+Substr(RetSqlName("BA1"),4),;// Arquivo
			Nil,;
			Nil,;   		// Nome Espanhol
			Nil,;   		// nome ingles
			Nil,;								// Rotina
			"C",;								// Modo
	   		"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;									// Delet
			Nil,;								// TTS
			"B0D_FILIAL + B0D_OPEMOV + B0D_ANOAUT +B0D_MESAUT + B0D_NUMAUT",;// Unico
			"N",;								// PYME
			33})								// Modulo


aAdd(aSX2,{	"B0E",;								// Chave
			Nil,;								// Path
			"B0E"+Substr(RetSqlName("BA1"),4),;// Arquivo
			Nil,;
			Nil,;   		// Nome Espanhol
			Nil,;   		// nome ingles
			Nil,;								// Rotina
			"C",;								// Modo
	   		"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;									// Delet
			Nil,;								// TTS
			"B0E_FILIAL + B0E_OPEMOV + B0E_ANOAUT + B0E_MESAUT + B0E_NUMAUT + B0E_SEQUEN",;// Unico
			"N",;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"BDS",;								// Chave
			Nil,;								// Path
			"BDS"+Substr(RetSqlName("BA1"),4),;// Arquivo
			Nil,;
			Nil,;   		// Nome Espanhol
			Nil,;   		// nome ingles
			Nil,;								// Rotina
			"C",;								// Modo
	   		"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;									// Delet
			Nil,;								// TTS
			'BDS_FILIAL+BDS_OPEMOV+BDS_ANOAUT+BDS_MESAUT+BDS_NUMAUT+BDS_ORIGEM+BDS_CODPAD+BDS_CODPRO+DTOS(BDS_DATA)+BDS_HORA+BDS_SEQUEN',;// Unico
			"N",;								// PYME
			33})								// Modulo

ProcRegua(Len(aSX2))

SX2->(DbSetOrder(1))
For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !MsSeek(aSX2[i,1])
			RecLock("SX2",.T.)
		Else
			RecLock("SX2",.F.)
		EndIf
		lSX2	:= .T.
		If !(aSX2[i,1]$cAlias)
			cAlias += aSX2[i,1]+CHR(13)+CHR(10)
			aAdd(aArqUpd,aSX2[i,1])
		EndIf
		For j:=1 To Len(aSX2[i])
			If FieldPos(aEstrut[j])>0 .And. aSX2[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		IncProc(STR0044+aSX2[i,1]+")") //"Atualizando Dicionário de Dados..."
		ProcessMessage()
	EndIf
Next i

If lSX2
	cTexto := STR0052+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) //"As seguintes tabelas foram criadas/alteradas no SX2 : "
EndIf

Return cTexto
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa  ³ PLSRETSEQ  ³ Autor ³ Totvs				³ Data ³ 04.02.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Retorna sequencia do compatibilizador						³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSRETSEQ(cAlias,cCampo,cSeq)
LOCAL cRet  := "00"
LOCAL aArea := GetArea()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Se deve pegar o ultimo da tabela - posiciona no ultimo
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If Empty(cSeq)
	SX3->( dbSetOrder(1) )
	SX3->( MsSeek( cAlias + "ZZ",.T.) )
	SX3->( DbSkip(-1) )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ pega a ultima ordem da tabela
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == cAlias
		cRet := SX3->X3_ORDEM
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Soma 1 ou retorna o posicionado
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
SX3->( DbSetOrder(2) )
If  ! SX3->( MsSeek(cCampo) )
	If Empty(cSeq)
		cRet := Soma1(cRet,2)
	Else
		cRet := Soma1(cSeq,2)
	EndIf
Else
	cRet := SX3->X3_ORDEM
EndIf

RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return(cRet)
