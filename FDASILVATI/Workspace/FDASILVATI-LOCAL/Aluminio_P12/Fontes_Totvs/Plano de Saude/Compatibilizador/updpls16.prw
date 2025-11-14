#INCLUDE "UpdPLS16.ch"
#DEFINE X3_NAOUSADO '€€€€€€€€€€€€€€€'
#DEFINE X3_USADO '€€€€€€€€€€€€€€ '
#DEFINE X3_RESERV '€€'
#DEFINE X3_OBRIGAT 'ƒ€'
#DEFINE X3_NAOOBRIGAT 'şÀ'
#include "Protheus.ch"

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
Static Function plsproc(lEnd,aRecnoSM0,lOpen)
Local cTexto    := ''
Local cFile     := ""
Local cMask     := STR0001 //"Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local lSel      := .T.
Local cCodigo   := ""


ProcRegua(1)
IncProc(STR0002) //"Verificando integridade dos dicionários..."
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

	//SM0->(dbGoto(aRecnoSM0[nI,2]))

	RpcSetType(2) 
	RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)

	nModulo 	 := 33 //SIGAPLS

	lMsFinalAuto := .F.

	cTexto += Replicate("-",128)+CHR(13)+CHR(10)
	cTexto += STR0003+SM0->M0_CODIGO+" - "+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa: "

	ProcRegua(12)
    Begin Transaction
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Atualiza SX3                                                               |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    IncProc(STR0004) //"Atualizando dicionário de campos..."
    ProcessMessage()
    cTexto += PlsAtuSX3()    
    
    End Transaction
    
   	__SetX31Mode(.F.)
	
	For nX := 1 To Len(aArqUpd)
		IncProc(STR0005+aArqUpd[nx]+"]") //"Atualizando estruturas. Aguarde... "

		ProcessMessage()

		If Select(aArqUpd[nx])>0
			dbSelecTArea(aArqUpd[nx])
			dbCloseArea()
		EndIf
		X31UpdTable(aArqUpd[nx])
		If __GetX31Error()
			Alert(__GetX31Trace())
			Aviso(STR0006, STR0007+ aArqUpd[nx] + STR0008,{STR0009},2) //"Atenção!"###"Ocorreu um erro desconhecido durante a atualização da tabela: "###"Verifique a integridade do dicionário e da tabela."###"Continuar"
			cTexto += STR0010+aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualização da estrutura da tabela: "
		EndIf
		dbSelectArea(aArqUpd[nx])
	  
		Next nX
		
		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit 
		EndIf 
	Next nI 
   
	If lOpen
		
		cTexto := STR0011+CHR(13)+CHR(10)+cTexto //"Log da atualização "
		
		If !lSel 
			cTexto+= STR0012 //"Não foram selecionadas nenhuma empresa para Atualização"
		Endif
		
		__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
		
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
		DEFINE MSDIALOG oDlg TITLE STR0013 From 3,0 to 340,417 PIXEL //"Atualização concluída."
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
		oMemo:bRClicked := {||AllwaysTrue() } 
		oMemo:oFont:=oFont
		DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
		ACTIVATE MSDIALOG oDlg CENTER
	
	EndIf 

EndIf

Return //(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLS15  ³ Autor ³ Daher                 ³ Data ³ 02.12.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualizacao das tabelas do PLS              				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPLS                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function UPDPLS16()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOpca       := 0 
Local aRecnoSM0   := {}                    
Local lOpen     	:= .F.   
Local aSays       := {}, aButtons := {}
Private nModulo   := 33 //SIGAPLS
Private cMessage
Private aArqUpd	  := {}
Private aREOPEN	  := {}
Private oMainWnd 
Private cCadastro := STR0014 //"Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "UPDPLS16"
Private cBops     := "00000018784/2010"
Private cRef      := STR0015 //"Banda e UCO"
Set Dele On      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0016) //"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,STR0017) // //"e demais ajustes referente a fnc abaixo:"
aadd(aSays,STR0018 + cBops) //"   FNC: "
aadd(aSays,STR0019 + cRef) //"   Referência: "
aadd(aSays," ")
aadd(aSays,STR0020) //"Atenção: efetuar backup dos dicionários e do banco de dados previamente "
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
	If  Aviso(STR0021, STR0022, {STR0023,STR0024}) == 1 //"Compatibilizador"###"Deseja confirmar o processamento do compatibilizador ?"###"Sim"###"Não"
        Processa({|| UpdEmp(aRecnoSM0,lOpen)},STR0025,STR0026,.F.) //"Processando"###"Aguarde, processando preparação dos arquivos"
    Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim do programa                                                            |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PlsAtuSX3 ³ Autor ³ Alexander		        ³ Data ³ 22/06/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza SX3                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador PLS                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsAtuSX3()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aSX3           := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := STR0027 + CHR(13) + CHR(10) + " " + CHR(13) + CHR(10)  //"SX3 - Dicionário de Campos"
Local cAlias         := ""
Local cSeq		 	 := "00"
/*
Local aEstrut := { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL",;
                   "X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,"X3_DESCRIC","X3_DESCSPA","X3_DESCENG",;
                   "X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
                   "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,;
                   "X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG",;
                   "X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME",;
                   "X3_HELP"}

*/

SX3->(dbSetOrder(1))  
SX3->(MsSeek("BAQ"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BAQ"
	cSeq := Soma1(SX3->X3_ORDEM)
EndIf             
cSeq := Soma1(cSeq)
		      
aAdd(aSX3,{	  "BAQ",; //X3_ARQUIVO
		      cSeq,; //X3_ORDEM
		      'BAQ_BANDA',; //X3_CAMPO
		      'N',; //X3_TIPO
		      17,; //X3_TAMANHO
		      2,; //X3_DECIMAL
		      STR0028,; //X3_TITULO  // //"Banda"
		      STR0028,; //X3_TITSPA  //"Banda"
		      STR0028,; //X3_TITENG  //"Banda"
		      STR0028,; //X3_DESCRIC  // //"Banda"
		      STR0028,; //X3_DESCSPA  //"Banda"
		      STR0028,; //X3_DESCENG  //"Banda"
		      '@E 99,999,999,999,999.99',; //X3_PICTURE
		      '',; //X3_VALID
		      X3_USADO,; //X3_USADO
		      '',; //X3_RELACAO
		      '',; //X3_F3
		      0,; //X3_NIVEL
		      X3_RESERV,; //X3_RESERV
		      '',; //X3_CHECK
		      '',; //X3_TRIGGER
		      'S',; //X3_PROPRI
		      'S',; //X3_BROWSE
		      '',; //X3_VISUAL
		      'R',; //X3_CONTEXT
		      '',; //X3_OBRIGAT
		      '',; //X3_VLDUSER
		      '',; //X3_CBOX
		      '',; //X3_CBOXSPA
		      '',; //X3_CBOXENG
		      '',; //X3_PICTVAR
		      '',; //X3_WHEN
		      '',; //X3_INIBRW
		      '',; //X3_GRPSXG
		      '',; //X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
		      STR0041})      // //'Informar o valor da Banda"
		      
cSeq := Soma1(cSeq)
		      
aAdd(aSX3,{	  "BAQ",; //X3_ARQUIVO
		      cSeq,; //X3_ORDEM
		      'BAQ_UCO',; //X3_CAMPO
		      'N',; //X3_TIPO
		      17,; //X3_TAMANHO
		      2,; //X3_DECIMAL
		      STR0029,; //X3_TITULO  // //"Uco"
		      STR0029,; //X3_TITSPA  //"Uco"
		      STR0029,; //X3_TITENG  //"Uco"
		      STR0029,; //X3_DESCRIC  // //"Uco"
		      STR0029,; //X3_DESCSPA  //"Uco"
		      STR0029,; //X3_DESCENG  //"Uco"
		      '@E 99,999,999,999,999.99',; //X3_PICTURE
		      '',; //X3_VALID
		      X3_USADO,; //X3_USADO
		      '',; //X3_RELACAO
		      '',; //X3_F3
		      0,; //X3_NIVEL
		      X3_RESERV,; //X3_RESERV
		      '',; //X3_CHECK
		      '',; //X3_TRIGGER
		      'S',; //X3_PROPRI
		      'S',; //X3_BROWSE
		      '',; //X3_VISUAL
		      'R',; //X3_CONTEXT
		      '',; //X3_OBRIGAT
		      '',; //X3_VLDUSER
		      '',; //X3_CBOX
		      '',; //X3_CBOXSPA
		      '',; //X3_CBOXENG
		      '',; //X3_PICTVAR
		      '',; //X3_WHEN
		      '',; //X3_INIBRW
		      '',; //X3_GRPSXG
		      '',; //X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
		      STR0042})      // //'Informar o valor do Uco"
		      
SX3->(MsSeek("BAX"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BAX"
	cSeq := Soma1(SX3->X3_ORDEM)
EndIf             
cSeq := Soma1(cSeq)
		      
aAdd(aSX3,{	  "BAX",; //X3_ARQUIVO
		      cSeq,; //X3_ORDEM
		      'BAX_BANDA',; //X3_CAMPO
		      'N',; //X3_TIPO
		      17,; //X3_TAMANHO
		      2,; //X3_DECIMAL
		      STR0028,; //X3_TITULO  // //"Banda"
		      STR0028,; //X3_TITSPA  //"Banda"
		      STR0028,; //X3_TITENG  //"Banda"
		      STR0028,; //X3_DESCRIC  // //"Banda"
		      STR0028,; //X3_DESCSPA  //"Banda"
		      STR0028,; //X3_DESCENG  //"Banda"
		      '@E 99,999,999,999,999.99',; //X3_PICTURE
		      '',; //X3_VALID
		      X3_USADO,; //X3_USADO
		      '',; //X3_RELACAO
		      '',; //X3_F3
		      0,; //X3_NIVEL
		      X3_RESERV,; //X3_RESERV
		      '',; //X3_CHECK
		      '',; //X3_TRIGGER
		      'S',; //X3_PROPRI
		      'S',; //X3_BROWSE
		      '',; //X3_VISUAL
		      'R',; //X3_CONTEXT
		      '',; //X3_OBRIGAT
		      '',; //X3_VLDUSER
		      '',; //X3_CBOX
		      '',; //X3_CBOXSPA
		      '',; //X3_CBOXENG
		      '',; //X3_PICTVAR
		      '',; //X3_WHEN
		      '',; //X3_INIBRW
		      '',; //X3_GRPSXG
		      '',; //X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
		      STR0041})      // //'Informar o valor da Banda"
		      
cSeq := Soma1(cSeq)
		      
aAdd(aSX3,{	  "BAX",; //X3_ARQUIVO
		      cSeq,; //X3_ORDEM
		      'BAX_UCO',; //X3_CAMPO
		      'N',; //X3_TIPO
		      17,; //X3_TAMANHO
		      2,; //X3_DECIMAL
		      STR0029,; //X3_TITULO  // //"Uco"
		      STR0029,; //X3_TITSPA  //"Uco"
		      STR0029,; //X3_TITENG  //"Uco"
		      STR0029,; //X3_DESCRIC  // //"Uco"
		      STR0029,; //X3_DESCSPA  //"Uco"
		      STR0029,; //X3_DESCENG  //"Uco"
		      '@E 99,999,999,999,999.99',; //X3_PICTURE
		      '',; //X3_VALID
		      X3_USADO,; //X3_USADO
		      '',; //X3_RELACAO
		      '',; //X3_F3
		      0,; //X3_NIVEL
		      X3_RESERV,; //X3_RESERV
		      '',; //X3_CHECK
		      '',; //X3_TRIGGER
		      'S',; //X3_PROPRI
		      'S',; //X3_BROWSE
		      '',; //X3_VISUAL
		      'R',; //X3_CONTEXT
		      '',; //X3_OBRIGAT
		      '',; //X3_VLDUSER
		      '',; //X3_CBOX
		      '',; //X3_CBOXSPA
		      '',; //X3_CBOXENG
		      '',; //X3_PICTVAR
		      '',; //X3_WHEN
		      '',; //X3_INIBRW
		      '',; //X3_GRPSXG
		      '',; //X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
		      STR0042})      // //'Informar o valor do Uco"

SX3->(MsSeek("BBI"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BBI"
	cSeq := Soma1(SX3->X3_ORDEM)
EndIf             
cSeq := Soma1(cSeq)
		      
aAdd(aSX3,{	  "BBI",; //X3_ARQUIVO
		      cSeq,; //X3_ORDEM
		      'BBI_BANDA',; //X3_CAMPO
		      'N',; //X3_TIPO
		      17,; //X3_TAMANHO
		      2,; //X3_DECIMAL
		      STR0028,; //X3_TITULO  // //"Banda"
		      STR0028,; //X3_TITSPA  //"Banda"
		      STR0028,; //X3_TITENG  //"Banda"
		      STR0028,; //X3_DESCRIC  // //"Banda"
		      STR0028,; //X3_DESCSPA  //"Banda"
		      STR0028,; //X3_DESCENG  //"Banda"
		      '@E 99,999,999,999,999.99',; //X3_PICTURE
		      '',; //X3_VALID
		      X3_USADO,; //X3_USADO
		      '',; //X3_RELACAO
		      '',; //X3_F3
		      0,; //X3_NIVEL
		      X3_RESERV,; //X3_RESERV
		      '',; //X3_CHECK
		      '',; //X3_TRIGGER
		      'S',; //X3_PROPRI
		      'S',; //X3_BROWSE
		      '',; //X3_VISUAL
		      'R',; //X3_CONTEXT
		      '',; //X3_OBRIGAT
		      '',; //X3_VLDUSER
		      '',; //X3_CBOX
		      '',; //X3_CBOXSPA
		      '',; //X3_CBOXENG
		      '',; //X3_PICTVAR
		      '',; //X3_WHEN
		      '',; //X3_INIBRW
		      '',; //X3_GRPSXG
		      '',; //X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
		      STR0041})      // //'Informar o valor da Banda"
		      
cSeq := Soma1(cSeq)
		      
aAdd(aSX3,{	  "BBI",; //X3_ARQUIVO
		      cSeq,; //X3_ORDEM
		      'BBI_UCO',; //X3_CAMPO
		      'N',; //X3_TIPO
		      17,; //X3_TAMANHO
		      2,; //X3_DECIMAL
		      STR0029,; //X3_TITULO  // //"Uco"
		      STR0029,; //X3_TITSPA  //"Uco"
		      STR0029,; //X3_TITENG  //"Uco"
		      STR0029,; //X3_DESCRIC  // //"Uco"
		      STR0029,; //X3_DESCSPA  //"Uco"
		      STR0029,; //X3_DESCENG  //"Uco"
		      '@E 99,999,999,999,999.99',; //X3_PICTURE
		      '',; //X3_VALID
		      X3_USADO,; //X3_USADO
		      '',; //X3_RELACAO
		      '',; //X3_F3
		      0,; //X3_NIVEL
		      X3_RESERV,; //X3_RESERV
		      '',; //X3_CHECK
		      '',; //X3_TRIGGER
		      'S',; //X3_PROPRI
		      'S',; //X3_BROWSE
		      '',; //X3_VISUAL
		      'R',; //X3_CONTEXT
		      '',; //X3_OBRIGAT
		      '',; //X3_VLDUSER
		      '',; //X3_CBOX
		      '',; //X3_CBOXSPA
		      '',; //X3_CBOXENG
		      '',; //X3_PICTVAR
		      '',; //X3_WHEN
		      '',; //X3_INIBRW
		      '',; //X3_GRPSXG
		      '',; //X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
		      STR0042})      // //'Informar o valor do Uco"
		      
SX3->(MsSeek("BBM"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BBM"
	cSeq := Soma1(SX3->X3_ORDEM)
EndIf             
cSeq := Soma1(cSeq)
		      
aAdd(aSX3,{	  "BBM",; //X3_ARQUIVO
		      cSeq,; //X3_ORDEM
		      'BBM_BANDA',; //X3_CAMPO
		      'N',; //X3_TIPO
		      17,; //X3_TAMANHO
		      2,; //X3_DECIMAL
		      STR0028,; //X3_TITULO  // //"Banda"
		      STR0028,; //X3_TITSPA  //"Banda"
		      STR0028,; //X3_TITENG  //"Banda"
		      STR0028,; //X3_DESCRIC  // //"Banda"
		      STR0028,; //X3_DESCSPA  //"Banda"
		      STR0028,; //X3_DESCENG  //"Banda"
		      '@E 99,999,999,999,999.99',; //X3_PICTURE
		      '',; //X3_VALID
		      X3_USADO,; //X3_USADO
		      '',; //X3_RELACAO
		      '',; //X3_F3
		      0,; //X3_NIVEL
		      X3_RESERV,; //X3_RESERV
		      '',; //X3_CHECK
		      '',; //X3_TRIGGER
		      'S',; //X3_PROPRI
		      'S',; //X3_BROWSE
		      '',; //X3_VISUAL
		      'R',; //X3_CONTEXT
		      '',; //X3_OBRIGAT
		      '',; //X3_VLDUSER
		      '',; //X3_CBOX
		      '',; //X3_CBOXSPA
		      '',; //X3_CBOXENG
		      '',; //X3_PICTVAR
		      '',; //X3_WHEN
		      '',; //X3_INIBRW
		      '',; //X3_GRPSXG
		      '1',; //X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
		      STR0041})      // //'Informar o valor da Banda"
		      
cSeq := Soma1(cSeq)
		      
aAdd(aSX3,{	  "BBM",; //X3_ARQUIVO
		      cSeq,; //X3_ORDEM
		      'BBM_UCO',; //X3_CAMPO
		      'N',; //X3_TIPO
		      17,; //X3_TAMANHO
		      2,; //X3_DECIMAL
		      STR0029,; //X3_TITULO  // //"Uco"
		      STR0029,; //X3_TITSPA  //"Uco"
		      STR0029,; //X3_TITENG  //"Uco"
		      STR0029,; //X3_DESCRIC  // //"Uco"
		      STR0029,; //X3_DESCSPA  //"Uco"
		      STR0029,; //X3_DESCENG  //"Uco"
		      '@E 99,999,999,999,999.99',; //X3_PICTURE
		      '',; //X3_VALID
		      X3_USADO,; //X3_USADO
		      '',; //X3_RELACAO
		      '',; //X3_F3
		      0,; //X3_NIVEL
		      X3_RESERV,; //X3_RESERV
		      '',; //X3_CHECK
		      '',; //X3_TRIGGER
		      'S',; //X3_PROPRI
		      'S',; //X3_BROWSE
		      '',; //X3_VISUAL
		      'R',; //X3_CONTEXT
		      '',; //X3_OBRIGAT
		      '',; //X3_VLDUSER
		      '',; //X3_CBOX
		      '',; //X3_CBOXSPA
		      '',; //X3_CBOXENG
		      '',; //X3_PICTVAR
		      '',; //X3_WHEN
		      '',; //X3_INIBRW
		      '',; //X3_GRPSXG
		      '1',; //X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
		      STR0042})      // //'Informar o valor do Uco"
		      
SX3->(MsSeek("BC0"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BC0"
	cSeq := Soma1(SX3->X3_ORDEM)
EndIf             

cSeq := Soma1(cSeq)
		      
aAdd(aSX3,{	  "BC0",; //X3_ARQUIVO
			cSeq,; //X3_ORDEM
			'BC0_UCO',; //X3_CAMPO
			'N',; //X3_TIPO
			17,; //X3_TAMANHO
			2,; //X3_DECIMAL
			STR0029,; //X3_TITULO  // //"Uco"
			STR0029,; //X3_TITSPA  //"Uco"
			STR0029,; //X3_TITENG  //"Uco"
			STR0029,; //X3_DESCRIC  // //"Uco"
			STR0029,; //X3_DESCSPA  //"Uco"
			STR0029,; //X3_DESCENG  //"Uco"
			'@E 99,999,999,999,999.99',; //X3_PICTURE
			'',; //X3_VALID
			X3_USADO,; //X3_USADO
			'',; //X3_RELACAO
			'',; //X3_F3
			0,; //X3_NIVEL
			X3_RESERV,; //X3_RESERV
			'',; //X3_CHECK
			'',; //X3_TRIGGER
			'S',; //X3_PROPRI
			'S',; //X3_BROWSE
			'',; //X3_VISUAL
			'R',; //X3_CONTEXT
			'',; //X3_OBRIGAT
			'',; //X3_VLDUSER
			'',; //X3_CBOX
			'',; //X3_CBOXSPA
			'',; //X3_CBOXENG
			'',; //X3_PICTVAR
			'',; //X3_WHEN
			'',; //X3_INIBRW
			'',; //X3_GRPSXG
			'',; //X3_FOLDER
			'S',;// X3_PYME
			'',;// X3_CONDSQL
			'',;// X3_CHKSQL
			'N',;// X3_IDXSRV
			'N',;// X3_ORTOGRA
			'N',;// X3_IDXFLD
			'',;//X3_TELA
			STR0042})// //'Informar o valor do Uco"
		      
SX3->(MsSeek("BC5"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BC5"
	cSeq := Soma1(SX3->X3_ORDEM)
EndIf             
		      
cSeq := Soma1(cSeq)
		      
aAdd(aSX3,{	  "BC5",; //X3_ARQUIVO
			cSeq,; //X3_ORDEM
			'BC5_UCO',; //X3_CAMPO
			'N',; //X3_TIPO
			17,; //X3_TAMANHO
			2,; //X3_DECIMAL
			STR0029,; //X3_TITULO  // //"Uco"
			STR0029,; //X3_TITSPA  //"Uco"
			STR0029,; //X3_TITENG  //"Uco"
			STR0029,; //X3_DESCRIC  // //"Uco"
			STR0029,; //X3_DESCSPA  //"Uco"
			STR0029,; //X3_DESCENG  //"Uco"
			'@E 99,999,999,999,999.99',; //X3_PICTURE
			'',; //X3_VALID
			X3_USADO,; //X3_USADO
			'',; //X3_RELACAO
			'',; //X3_F3
			0,; //X3_NIVEL
			X3_RESERV,; //X3_RESERV
			'',; //X3_CHECK
			'',; //X3_TRIGGER
			'S',; //X3_PROPRI
			'S',; //X3_BROWSE
			'',; //X3_VISUAL
			'R',; //X3_CONTEXT
			'',; //X3_OBRIGAT
			'',; //X3_VLDUSER
			'',; //X3_CBOX
			'',; //X3_CBOXSPA
			'',; //X3_CBOXENG
			'',; //X3_PICTVAR
			'',; //X3_WHEN
			'',; //X3_INIBRW
			'',; //X3_GRPSXG
			'',; //X3_FOLDER
			'S',;// X3_PYME
			'',;// X3_CONDSQL
			'',;// X3_CHKSQL
			'N',;// X3_IDXSRV
			'N',;// X3_ORTOGRA
			'N',;// X3_IDXFLD
			'',;//X3_TELA
			STR0042})// //'Informar o valor do Uco"


SX3->(MsSeek("BC6"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BC6"
	cSeq := Soma1(SX3->X3_ORDEM)
EndIf             
		      
cSeq := Soma1(cSeq)
		      
aAdd(aSX3,{	  "BC6",; //X3_ARQUIVO
			cSeq,; //X3_ORDEM
			'BC6_UCO',; //X3_CAMPO
			'N',; //X3_TIPO
			17,; //X3_TAMANHO
			2,; //X3_DECIMAL
			STR0029,; //X3_TITULO  // //"Uco"
			STR0029,; //X3_TITSPA  //"Uco"
			STR0029,; //X3_TITENG  //"Uco"
			STR0029,; //X3_DESCRIC  // //"Uco"
			STR0029,; //X3_DESCSPA  //"Uco"
			STR0029,; //X3_DESCENG  //"Uco"
			'@E 99,999,999,999,999.99',; //X3_PICTURE
			'',; //X3_VALID
			X3_USADO,; //X3_USADO
			'',; //X3_RELACAO
			'',; //X3_F3
			0,; //X3_NIVEL
			X3_RESERV,; //X3_RESERV
			'',; //X3_CHECK
			'',; //X3_TRIGGER
			'S',; //X3_PROPRI
			'S',; //X3_BROWSE
			'',; //X3_VISUAL
			'R',; //X3_CONTEXT
			'',; //X3_OBRIGAT
			'',; //X3_VLDUSER
			'',; //X3_CBOX
			'',; //X3_CBOXSPA
			'',; //X3_CBOXENG
			'',; //X3_PICTVAR
			'',; //X3_WHEN
			'',; //X3_INIBRW
			'',; //X3_GRPSXG
			'',; //X3_FOLDER
			'S',;// X3_PYME
			'',;// X3_CONDSQL
			'',;// X3_CHKSQL
			'N',;// X3_IDXSRV
			'N',;// X3_ORTOGRA
			'N',;// X3_IDXFLD
			'',;//X3_TELA
			STR0042})// //'Informar o valor do Uco"    
			
SX3->(MsSeek("BE9"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BE9"
	cSeq := Soma1(SX3->X3_ORDEM)
EndIf             
		      
cSeq := Soma1(cSeq)
		      
aAdd(aSX3,{	  "BE9",; //X3_ARQUIVO
			cSeq,; //X3_ORDEM
			'BE9_UCO',; //X3_CAMPO
			'N',; //X3_TIPO
			17,; //X3_TAMANHO
			2,; //X3_DECIMAL
			STR0029,; //X3_TITULO  // //"Uco"
			STR0029,; //X3_TITSPA  //"Uco"
			STR0029,; //X3_TITENG  //"Uco"
			STR0029,; //X3_DESCRIC  // //"Uco"
			STR0029,; //X3_DESCSPA  //"Uco"
			STR0029,; //X3_DESCENG  //"Uco"
			'@E 99,999,999,999,999.99',; //X3_PICTURE
			'',; //X3_VALID
			X3_USADO,; //X3_USADO
			'',; //X3_RELACAO
			'',; //X3_F3
			0,; //X3_NIVEL
			X3_RESERV,; //X3_RESERV
			'',; //X3_CHECK
			'',; //X3_TRIGGER
			'S',; //X3_PROPRI
			'S',; //X3_BROWSE
			'',; //X3_VISUAL
			'R',; //X3_CONTEXT
			'',; //X3_OBRIGAT
			'',; //X3_VLDUSER
			'',; //X3_CBOX
			'',; //X3_CBOXSPA
			'',; //X3_CBOXENG
			'',; //X3_PICTVAR
			'',; //X3_WHEN
			'',; //X3_INIBRW
			'',; //X3_GRPSXG
			'4',; //X3_FOLDER
			'S',;// X3_PYME
			'',;// X3_CONDSQL
			'',;// X3_CHKSQL
			'N',;// X3_IDXSRV
			'N',;// X3_ORTOGRA
			'N',;// X3_IDXFLD
			'',;//X3_TELA
			STR0042})// //'Informar o valor do Uco"
			
SX3->(MsSeek("BB8"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BB8"
	cSeq := Soma1(SX3->X3_ORDEM)
EndIf             
		      
cSeq := Soma1(cSeq)
		      
aAdd(aSX3,{	  "BB8",; //X3_ARQUIVO
			cSeq,; //X3_ORDEM
			'BB8_UCO',; //X3_CAMPO
			'N',; //X3_TIPO
			17,; //X3_TAMANHO
			2,; //X3_DECIMAL
			STR0029,; //X3_TITULO  // //"Uco"
			STR0029,; //X3_TITSPA  //"Uco"
			STR0029,; //X3_TITENG  //"Uco"
			STR0029,; //X3_DESCRIC  // //"Uco"
			STR0029,; //X3_DESCSPA  //"Uco"
			STR0029,; //X3_DESCENG  //"Uco"
			'@E 99,999,999,999,999.99',; //X3_PICTURE
			'',; //X3_VALID
			X3_USADO,; //X3_USADO
			'',; //X3_RELACAO
			'',; //X3_F3
			0,; //X3_NIVEL
			X3_RESERV,; //X3_RESERV
			'',; //X3_CHECK
			'',; //X3_TRIGGER
			'S',; //X3_PROPRI
			'S',; //X3_BROWSE
			'',; //X3_VISUAL
			'R',; //X3_CONTEXT
			'',; //X3_OBRIGAT
			'',; //X3_VLDUSER
			'',; //X3_CBOX
			'',; //X3_CBOXSPA
			'',; //X3_CBOXENG
			'',; //X3_PICTVAR
			'',; //X3_WHEN
			'',; //X3_INIBRW
			'',; //X3_GRPSXG
			'1',; //X3_FOLDER
			'S',;// X3_PYME
			'',;// X3_CONDSQL
			'',;// X3_CHKSQL
			'N',;// X3_IDXSRV
			'N',;// X3_ORTOGRA
			'N',;// X3_IDXFLD
			'',;//X3_TELA
			STR0042})// //'Informar o valor do Uco"
			
SX3->(MsSeek("BMG"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BMG"
	cSeq := Soma1(SX3->X3_ORDEM)
EndIf             
		      
cSeq := Soma1(cSeq)
		      
aAdd(aSX3,{	  "BMG",; //X3_ARQUIVO
			cSeq,; //X3_ORDEM
			'BMG_UCO',; //X3_CAMPO
			'N',; //X3_TIPO
			17,; //X3_TAMANHO
			2,; //X3_DECIMAL
			STR0029,; //X3_TITULO  // //"Uco"
			STR0029,; //X3_TITSPA  //"Uco"
			STR0029,; //X3_TITENG  //"Uco"
			STR0029,; //X3_DESCRIC  // //"Uco"
			STR0029,; //X3_DESCSPA  //"Uco"
			STR0029,; //X3_DESCENG  //"Uco"
			'@E 99,999,999,999,999.99',; //X3_PICTURE
			'',; //X3_VALID
			X3_USADO,; //X3_USADO
			'',; //X3_RELACAO
			'',; //X3_F3
			0,; //X3_NIVEL
			X3_RESERV,; //X3_RESERV
			'',; //X3_CHECK
			'',; //X3_TRIGGER
			'S',; //X3_PROPRI
			'S',; //X3_BROWSE
			'',; //X3_VISUAL
			'R',; //X3_CONTEXT
			'',; //X3_OBRIGAT
			'',; //X3_VLDUSER
			'',; //X3_CBOX
			'',; //X3_CBOXSPA
			'',; //X3_CBOXENG
			'',; //X3_PICTVAR
			'',; //X3_WHEN
			'',; //X3_INIBRW
			'',; //X3_GRPSXG
			'',; //X3_FOLDER
			'S',;// X3_PYME
			'',;// X3_CONDSQL
			'',;// X3_CHKSQL
			'N',;// X3_IDXSRV
			'N',;// X3_ORTOGRA
			'N',;// X3_IDXFLD
			'',;//X3_TELA
			STR0042})// //'Informar o valor do Uco"
			
SX3->(MsSeek("BMF"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BMF"
	cSeq := Soma1(SX3->X3_ORDEM)
EndIf             
		      
cSeq := Soma1(cSeq)
		      
aAdd(aSX3,{	  "BMF",; //X3_ARQUIVO
			cSeq,; //X3_ORDEM
			'BMF_UCO',; //X3_CAMPO
			'N',; //X3_TIPO
			17,; //X3_TAMANHO
			2,; //X3_DECIMAL
			STR0029,; //X3_TITULO  // //"Uco"
			STR0029,; //X3_TITSPA  //"Uco"
			STR0029,; //X3_TITENG  //"Uco"
			STR0029,; //X3_DESCRIC  // //"Uco"
			STR0029,; //X3_DESCSPA  //"Uco"
			STR0029,; //X3_DESCENG  //"Uco"
			'@E 99,999,999,999,999.99',; //X3_PICTURE
			'',; //X3_VALID
			X3_USADO,; //X3_USADO
			'',; //X3_RELACAO
			'',; //X3_F3
			0,; //X3_NIVEL
			X3_RESERV,; //X3_RESERV
			'',; //X3_CHECK
			'',; //X3_TRIGGER
			'S',; //X3_PROPRI
			'S',; //X3_BROWSE
			'',; //X3_VISUAL
			'R',; //X3_CONTEXT
			'',; //X3_OBRIGAT
			'',; //X3_VLDUSER
			'',; //X3_CBOX
			'',; //X3_CBOXSPA
			'',; //X3_CBOXENG
			'',; //X3_PICTVAR
			'',; //X3_WHEN
			'',; //X3_INIBRW
			'',; //X3_GRPSXG
			'',; //X3_FOLDER
			'S',;// X3_PYME
			'',;// X3_CONDSQL
			'',;// X3_CHKSQL
			'N',;// X3_IDXSRV
			'N',;// X3_ORTOGRA
			'N',;// X3_IDXFLD
			'',;//X3_TELA
			STR0042})// //'Informar o valor do Uco"
			
SX3->(MsSeek("BMI"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BMI"
	cSeq := Soma1(SX3->X3_ORDEM)
EndIf             
		      
cSeq := Soma1(cSeq)
		      
aAdd(aSX3,{	  "BMI",; //X3_ARQUIVO
			cSeq,; //X3_ORDEM
			'BMI_UCO',; //X3_CAMPO
			'N',; //X3_TIPO
			17,; //X3_TAMANHO
			2,; //X3_DECIMAL
			STR0029,; //X3_TITULO  // //"Uco"
			STR0029,; //X3_TITSPA  //"Uco"
			STR0029,; //X3_TITENG  //"Uco"
			STR0029,; //X3_DESCRIC  // //"Uco"
			STR0029,; //X3_DESCSPA  //"Uco"
			STR0029,; //X3_DESCENG  //"Uco"
			'@E 99,999,999,999,999.99',; //X3_PICTURE
			'',; //X3_VALID
			X3_USADO,; //X3_USADO
			'',; //X3_RELACAO
			'',; //X3_F3
			0,; //X3_NIVEL
			X3_RESERV,; //X3_RESERV
			'',; //X3_CHECK
			'',; //X3_TRIGGER
			'S',; //X3_PROPRI
			'S',; //X3_BROWSE
			'',; //X3_VISUAL
			'R',; //X3_CONTEXT
			'',; //X3_OBRIGAT
			'',; //X3_VLDUSER
			'',; //X3_CBOX
			'',; //X3_CBOXSPA
			'',; //X3_CBOXENG
			'',; //X3_PICTVAR
			'',; //X3_WHEN
			'',; //X3_INIBRW
			'',; //X3_GRPSXG
			'',; //X3_FOLDER
			'S',;// X3_PYME
			'',;// X3_CONDSQL
			'',;// X3_CHKSQL
			'N',;// X3_IDXSRV
			'N',;// X3_ORTOGRA
			'N',;// X3_IDXFLD
			'',;//X3_TELA
			STR0042})// //'Informar o valor do Uco"
			
SX3->(MsSeek("BMH"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BMH"
	cSeq := Soma1(SX3->X3_ORDEM)
EndIf             
		      
cSeq := Soma1(cSeq)
		      
aAdd(aSX3,{	  "BMH",; //X3_ARQUIVO
			cSeq,; //X3_ORDEM
			'BMH_UCO',; //X3_CAMPO
			'N',; //X3_TIPO
			17,; //X3_TAMANHO
			2,; //X3_DECIMAL
			STR0029,; //X3_TITULO  // //"Uco"
			STR0029,; //X3_TITSPA  //"Uco"
			STR0029,; //X3_TITENG  //"Uco"
			STR0029,; //X3_DESCRIC  // //"Uco"
			STR0029,; //X3_DESCSPA  //"Uco"
			STR0029,; //X3_DESCENG  //"Uco"
			'@E 99,999,999,999,999.99',; //X3_PICTURE
			'',; //X3_VALID
			X3_USADO,; //X3_USADO
			'',; //X3_RELACAO
			'',; //X3_F3
			0,; //X3_NIVEL
			X3_RESERV,; //X3_RESERV
			'',; //X3_CHECK
			'',; //X3_TRIGGER
			'S',; //X3_PROPRI
			'S',; //X3_BROWSE
			'',; //X3_VISUAL
			'R',; //X3_CONTEXT
			'',; //X3_OBRIGAT
			'',; //X3_VLDUSER
			'',; //X3_CBOX
			'',; //X3_CBOXSPA
			'',; //X3_CBOXENG
			'',; //X3_PICTVAR
			'',; //X3_WHEN
			'',; //X3_INIBRW
			'',; //X3_GRPSXG
			'',; //X3_FOLDER
			'S',;// X3_PYME
			'',;// X3_CONDSQL
			'',;// X3_CHKSQL
			'N',;// X3_IDXSRV
			'N',;// X3_ORTOGRA
			'N',;// X3_IDXFLD
			'',;//X3_TELA
			STR0042})// //'Informar o valor do Uco"
			
SX3->(MsSeek("BMM"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BMM"
	cSeq := Soma1(SX3->X3_ORDEM)
EndIf             
		      
cSeq := Soma1(cSeq)
		      
aAdd(aSX3,{	  "BMM",; //X3_ARQUIVO
			cSeq,; //X3_ORDEM
			'BMM_UCO',; //X3_CAMPO
			'N',; //X3_TIPO
			17,; //X3_TAMANHO
			2,; //X3_DECIMAL
			STR0029,; //X3_TITULO  // //"Uco"
			STR0029,; //X3_TITSPA  //"Uco"
			STR0029,; //X3_TITENG  //"Uco"
			STR0029,; //X3_DESCRIC  // //"Uco"
			STR0029,; //X3_DESCSPA  //"Uco"
			STR0029,; //X3_DESCENG  //"Uco"
			'@E 99,999,999,999,999.99',; //X3_PICTURE
			'',; //X3_VALID
			X3_USADO,; //X3_USADO
			'',; //X3_RELACAO
			'',; //X3_F3
			0,; //X3_NIVEL
			X3_RESERV,; //X3_RESERV
			'',; //X3_CHECK
			'',; //X3_TRIGGER
			'S',; //X3_PROPRI
			'S',; //X3_BROWSE
			'',; //X3_VISUAL
			'R',; //X3_CONTEXT
			'',; //X3_OBRIGAT
			'',; //X3_VLDUSER
			'',; //X3_CBOX
			'',; //X3_CBOXSPA
			'',; //X3_CBOXENG
			'',; //X3_PICTVAR
			'',; //X3_WHEN
			'',; //X3_INIBRW
			'',; //X3_GRPSXG
			'',; //X3_FOLDER
			'S',;// X3_PYME
			'',;// X3_CONDSQL
			'',;// X3_CHKSQL
			'N',;// X3_IDXSRV
			'N',;// X3_ORTOGRA
			'N',;// X3_IDXFLD
			'',;//X3_TELA
			STR0042})// //'Informar o valor do Uco"
			
SX3->(MsSeek("BML"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BML"
	cSeq := Soma1(SX3->X3_ORDEM)
EndIf             
		      
cSeq := Soma1(cSeq)
		      
aAdd(aSX3,{	  "BML",; //X3_ARQUIVO
			cSeq,; //X3_ORDEM
			'BML_UCO',; //X3_CAMPO
			'N',; //X3_TIPO
			17,; //X3_TAMANHO
			2,; //X3_DECIMAL
			STR0029,; //X3_TITULO  // //"Uco"
			STR0029,; //X3_TITSPA  //"Uco"
			STR0029,; //X3_TITENG  //"Uco"
			STR0029,; //X3_DESCRIC  // //"Uco"
			STR0029,; //X3_DESCSPA  //"Uco"
			STR0029,; //X3_DESCENG  //"Uco"
			'@E 99,999,999,999,999.99',; //X3_PICTURE
			'',; //X3_VALID
			X3_USADO,; //X3_USADO
			'',; //X3_RELACAO
			'',; //X3_F3
			0,; //X3_NIVEL
			X3_RESERV,; //X3_RESERV
			'',; //X3_CHECK
			'',; //X3_TRIGGER
			'S',; //X3_PROPRI
			'S',; //X3_BROWSE
			'',; //X3_VISUAL
			'R',; //X3_CONTEXT
			'',; //X3_OBRIGAT
			'',; //X3_VLDUSER
			'',; //X3_CBOX
			'',; //X3_CBOXSPA
			'',; //X3_CBOXENG
			'',; //X3_PICTVAR
			'',; //X3_WHEN
			'',; //X3_INIBRW
			'',; //X3_GRPSXG
			'',; //X3_FOLDER
			'S',;// X3_PYME
			'',;// X3_CONDSQL
			'',;// X3_CHKSQL
			'N',;// X3_IDXSRV
			'N',;// X3_ORTOGRA
			'N',;// X3_IDXFLD
			'',;//X3_TELA
			STR0042})// //'Informar o valor do Uco"
			
SX3->(MsSeek("BME"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BME"
	cSeq := Soma1(SX3->X3_ORDEM)
EndIf             
		      
cSeq := Soma1(cSeq)
		      
aAdd(aSX3,{	  "BME",; //X3_ARQUIVO
			cSeq,; //X3_ORDEM
			'BME_UCO',; //X3_CAMPO
			'N',; //X3_TIPO
			17,; //X3_TAMANHO
			2,; //X3_DECIMAL
			STR0029,; //X3_TITULO  // //"Uco"
			STR0029,; //X3_TITSPA  //"Uco"
			STR0029,; //X3_TITENG  //"Uco"
			STR0029,; //X3_DESCRIC  // //"Uco"
			STR0029,; //X3_DESCSPA  //"Uco"
			STR0029,; //X3_DESCENG  //"Uco"
			'@E 99,999,999,999,999.99',; //X3_PICTURE
			'',; //X3_VALID
			X3_USADO,; //X3_USADO
			'',; //X3_RELACAO
			'',; //X3_F3
			0,; //X3_NIVEL
			X3_RESERV,; //X3_RESERV
			'',; //X3_CHECK
			'',; //X3_TRIGGER
			'S',; //X3_PROPRI
			'S',; //X3_BROWSE
			'',; //X3_VISUAL
			'R',; //X3_CONTEXT
			'',; //X3_OBRIGAT
			'',; //X3_VLDUSER
			'',; //X3_CBOX
			'',; //X3_CBOXSPA
			'',; //X3_CBOXENG
			'',; //X3_PICTVAR
			'',; //X3_WHEN
			'',; //X3_INIBRW
			'',; //X3_GRPSXG
			'',; //X3_FOLDER
			'S',;// X3_PYME
			'',;// X3_CONDSQL
			'',;// X3_CHKSQL
			'N',;// X3_IDXSRV
			'N',;// X3_ORTOGRA
			'N',;// X3_IDXFLD
			'',;//X3_TELA
			STR0042})// //'Informar o valor do Uco"  
			
aAdd(aSX3,{	"BME",; //X3_ARQUIVO
			NIL,; //X3_ORDEM
			'BME_BANDA',; //X3_CAMPO
			NIL,; //X3_TIPO
			NIL,; //X3_TAMANHO
			NIL,; //X3_DECIMAL
			NIL,; //X3_TITULO  // //"Uco"
			NIL,; //X3_TITSPA  //"Uco"
			NIL,; //X3_TITENG  //"Uco"
			NIL,; //X3_DESCRIC  // //"Uco"
			NIL,; //X3_DESCSPA  //"Uco"
			NIL,; //X3_DESCENG  //"Uco"
			'@E 99,999,999,999,999.99',; //X3_PICTURE
			NIL,; //X3_VALID
			X3_USADO,; //X3_USADO
			NIL,; //X3_RELACAO
			NIL,; //X3_F3
			NIL,; //X3_NIVEL
			NIL,; //X3_RESERV
			NIL,; //X3_CHECK
			NIL,; //X3_TRIGGER
			NIL,; //X3_PROPRI
			NIL,; //X3_BROWSE
			'A',; //X3_VISUAL
			'R',; //X3_CONTEXT
			NIL,; //X3_OBRIGAT
			NIL,; //X3_VLDUSER
			NIL,; //X3_CBOX
			NIL,; //X3_CBOXSPA
			NIL,; //X3_CBOXENG
			NIL,; //X3_PICTVAR
			NIL,; //X3_WHEN
			NIL,; //X3_INIBRW
			NIL,; //X3_GRPSXG
			NIL,; //X3_FOLDER
			NIL,;// X3_PYME
			NIL,;// X3_CONDSQL
			NIL,;// X3_CHKSQL
			NIL,;// X3_IDXSRV
			NIL,;// X3_ORTOGRA
			NIL,;// X3_IDXFLD
			NIL,;//X3_TELA
			NIL})// 			
			
SX3->(MsSeek("BMD"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BMD"
	cSeq := Soma1(SX3->X3_ORDEM)
EndIf             
		      
cSeq := Soma1(cSeq)
		      
aAdd(aSX3,{	  "BMD",; //X3_ARQUIVO
			cSeq,; //X3_ORDEM
			'BMD_UCO',; //X3_CAMPO
			'N',; //X3_TIPO
			17,; //X3_TAMANHO
			2,; //X3_DECIMAL
			STR0029,; //X3_TITULO  // //"Uco"
			STR0029,; //X3_TITSPA  //"Uco"
			STR0029,; //X3_TITENG  //"Uco"
			STR0029,; //X3_DESCRIC  // //"Uco"
			STR0029,; //X3_DESCSPA  //"Uco"
			STR0029,; //X3_DESCENG  //"Uco"
			'@E 99,999,999,999,999.99',; //X3_PICTURE
			'',; //X3_VALID
			X3_USADO,; //X3_USADO
			'',; //X3_RELACAO
			'',; //X3_F3
			0,; //X3_NIVEL
			X3_RESERV,; //X3_RESERV
			'',; //X3_CHECK
			'',; //X3_TRIGGER
			'S',; //X3_PROPRI
			'S',; //X3_BROWSE
			'',; //X3_VISUAL
			'R',; //X3_CONTEXT
			'',; //X3_OBRIGAT
			'',; //X3_VLDUSER
			'',; //X3_CBOX
			'',; //X3_CBOXSPA
			'',; //X3_CBOXENG
			'',; //X3_PICTVAR
			'',; //X3_WHEN
			'',; //X3_INIBRW
			'',; //X3_GRPSXG
			'',; //X3_FOLDER
			'S',;// X3_PYME
			'',;// X3_CONDSQL
			'',;// X3_CHKSQL
			'N',;// X3_IDXSRV
			'N',;// X3_ORTOGRA
			'N',;// X3_IDXFLD
			'',;//X3_TELA
			STR0042})// //'Informar o valor do Uco"    
			
aAdd(aSX3,{	"BMD",; //X3_ARQUIVO
			NIL,; //X3_ORDEM
			'BMD_BANDA',; //X3_CAMPO
			NIL,; //X3_TIPO
			NIL,; //X3_TAMANHO
			NIL,; //X3_DECIMAL
			NIL,; //X3_TITULO  // //"Uco"
			NIL,; //X3_TITSPA  //"Uco"
			NIL,; //X3_TITENG  //"Uco"
			NIL,; //X3_DESCRIC  // //"Uco"
			NIL,; //X3_DESCSPA  //"Uco"
			NIL,; //X3_DESCENG  //"Uco"
			'@E 99,999,999,999,999.99',; //X3_PICTURE
			NIL,; //X3_VALID
			X3_USADO,; //X3_USADO
			NIL,; //X3_RELACAO
			NIL,; //X3_F3
			NIL,; //X3_NIVEL
			NIL,; //X3_RESERV
			NIL,; //X3_CHECK
			NIL,; //X3_TRIGGER
			NIL,; //X3_PROPRI
			NIL,; //X3_BROWSE
			'A',; //X3_VISUAL
			'R',; //X3_CONTEXT
			NIL,; //X3_OBRIGAT
			NIL,; //X3_VLDUSER
			NIL,; //X3_CBOX
			NIL,; //X3_CBOXSPA
			NIL,; //X3_CBOXENG
			NIL,; //X3_PICTVAR
			NIL,; //X3_WHEN
			NIL,; //X3_INIBRW
			NIL,; //X3_GRPSXG
			NIL,; //X3_FOLDER
			NIL,;// X3_PYME
			NIL,;// X3_CONDSQL
			NIL,;// X3_CHKSQL
			NIL,;// X3_IDXSRV
			NIL,;// X3_ORTOGRA
			NIL,;// X3_IDXFLD
			NIL,;//X3_TELA
			NIL})// 			
			
SX3->(MsSeek("BMB"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BMB"
	cSeq := Soma1(SX3->X3_ORDEM)
EndIf             
		      
cSeq := Soma1(cSeq)
		      
aAdd(aSX3,{	  "BMB",; //X3_ARQUIVO
			cSeq,; //X3_ORDEM
			'BMB_UCO',; //X3_CAMPO
			'N',; //X3_TIPO
			17,; //X3_TAMANHO
			2,; //X3_DECIMAL
			STR0029,; //X3_TITULO  // //"Uco"
			STR0029,; //X3_TITSPA  //"Uco"
			STR0029,; //X3_TITENG  //"Uco"
			STR0029,; //X3_DESCRIC  // //"Uco"
			STR0029,; //X3_DESCSPA  //"Uco"
			STR0029,; //X3_DESCENG  //"Uco"
			'@E 99,999,999,999,999.99',; //X3_PICTURE
			'',; //X3_VALID
			X3_USADO,; //X3_USADO
			'',; //X3_RELACAO
			'',; //X3_F3
			0,; //X3_NIVEL
			X3_RESERV,; //X3_RESERV
			'',; //X3_CHECK
			'',; //X3_TRIGGER
			'S',; //X3_PROPRI
			'S',; //X3_BROWSE
			'',; //X3_VISUAL
			'R',; //X3_CONTEXT
			'',; //X3_OBRIGAT
			'',; //X3_VLDUSER
			'',; //X3_CBOX
			'',; //X3_CBOXSPA
			'',; //X3_CBOXENG
			'',; //X3_PICTVAR
			'',; //X3_WHEN
			'',; //X3_INIBRW
			'',; //X3_GRPSXG
			'',; //X3_FOLDER
			'S',;// X3_PYME
			'',;// X3_CONDSQL
			'',;// X3_CHKSQL
			'N',;// X3_IDXSRV
			'N',;// X3_ORTOGRA
			'N',;// X3_IDXFLD
			'',;//X3_TELA
			STR0042})// //'Informar o valor do Uco"
			
aAdd(aSX3,{	  "BMB",; //X3_ARQUIVO
			NIL,; //X3_ORDEM
			'BMB_BANDA',; //X3_CAMPO
			NIL,; //X3_TIPO
			NIL,; //X3_TAMANHO
			NIL,; //X3_DECIMAL
			NIL,; //X3_TITULO  // //"Uco"
			NIL,; //X3_TITSPA  //"Uco"
			NIL,; //X3_TITENG  //"Uco"
			NIL,; //X3_DESCRIC  // //"Uco"
			NIL,; //X3_DESCSPA  //"Uco"
			NIL,; //X3_DESCENG  //"Uco"
			'@E 99,999,999,999,999.99',; //X3_PICTURE
			NIL,; //X3_VALID
			X3_USADO,; //X3_USADO
			NIL,; //X3_RELACAO
			NIL,; //X3_F3
			NIL,; //X3_NIVEL
			NIL,; //X3_RESERV
			NIL,; //X3_CHECK
			NIL,; //X3_TRIGGER
			NIL,; //X3_PROPRI
			NIL,; //X3_BROWSE
			'A',; //X3_VISUAL
			'R',; //X3_CONTEXT
			NIL,; //X3_OBRIGAT
			NIL,; //X3_VLDUSER
			NIL,; //X3_CBOX
			NIL,; //X3_CBOXSPA
			NIL,; //X3_CBOXENG
			NIL,; //X3_PICTVAR
			NIL,; //X3_WHEN
			NIL,; //X3_INIBRW
			NIL,; //X3_GRPSXG
			NIL,; //X3_FOLDER
			NIL,;// X3_PYME
			NIL,;// X3_CONDSQL
			NIL,;// X3_CHKSQL
			NIL,;// X3_IDXSRV
			NIL,;// X3_ORTOGRA
			NIL,;// X3_IDXFLD
			NIL,;//X3_TELA
			NIL})// 
			
SX3->(MsSeek("BMC"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BMC"
	cSeq := Soma1(SX3->X3_ORDEM)
EndIf             
		      
cSeq := Soma1(cSeq)
		      
aAdd(aSX3,{	  "BMC",; //X3_ARQUIVO
			cSeq,; //X3_ORDEM
			'BMC_UCO',; //X3_CAMPO
			'N',; //X3_TIPO
			17,; //X3_TAMANHO
			2,; //X3_DECIMAL
			STR0029,; //X3_TITULO  // //"Uco"
			STR0029,; //X3_TITSPA  //"Uco"
			STR0029,; //X3_TITENG  //"Uco"
			STR0029,; //X3_DESCRIC  // //"Uco"
			STR0029,; //X3_DESCSPA  //"Uco"
			STR0029,; //X3_DESCENG  //"Uco"
			'@E 99,999,999,999,999.99',; //X3_PICTURE
			'',; //X3_VALID
			X3_USADO,; //X3_USADO
			'',; //X3_RELACAO
			'',; //X3_F3
			0,; //X3_NIVEL
			X3_RESERV,; //X3_RESERV
			'',; //X3_CHECK
			'',; //X3_TRIGGER
			'S',; //X3_PROPRI
			'S',; //X3_BROWSE
			'',; //X3_VISUAL
			'R',; //X3_CONTEXT
			'',; //X3_OBRIGAT
			'',; //X3_VLDUSER
			'',; //X3_CBOX
			'',; //X3_CBOXSPA
			'',; //X3_CBOXENG
			'',; //X3_PICTVAR
			'',; //X3_WHEN
			'',; //X3_INIBRW
			'',; //X3_GRPSXG
			'',; //X3_FOLDER
			'S',;// X3_PYME
			'',;// X3_CONDSQL
			'',;// X3_CHKSQL
			'N',;// X3_IDXSRV
			'N',;// X3_ORTOGRA
			'N',;// X3_IDXFLD
			'',;//X3_TELA
			STR0042})// //'Informar o valor do Uco"  
			
SX3->(dbSetOrder(1))  
SX3->(MsSeek("B22"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B22"
	cSeq := Soma1(SX3->X3_ORDEM)
EndIf             
cSeq := Soma1(cSeq)
		      
aAdd(aSX3,{	  "B22",; //X3_ARQUIVO
		      cSeq,; //X3_ORDEM
		      'B22_UCO',; //X3_CAMPO
		      'N',; //X3_TIPO
		      17,; //X3_TAMANHO
		      2,; //X3_DECIMAL
		      STR0029,; //X3_TITULO  // //"Uco"
		      STR0029,; //X3_TITSPA  //"Uco"
		      STR0029,; //X3_TITENG  //"Uco"
		      STR0029,; //X3_DESCRIC  // //"Uco"
		      STR0029,; //X3_DESCSPA  //"Uco"
		      STR0029,; //X3_DESCENG  //"Uco"
		      '@E 99,999,999,999,999.99',; //X3_PICTURE
		      '',; //X3_VALID
		      X3_USADO,; //X3_USADO
		      '',; //X3_RELACAO
		      '',; //X3_F3
		      0,; //X3_NIVEL
		      X3_RESERV,; //X3_RESERV
		      '',; //X3_CHECK
		      '',; //X3_TRIGGER
		      'S',; //X3_PROPRI
		      'S',; //X3_BROWSE
		      '',; //X3_VISUAL
		      'R',; //X3_CONTEXT
		      '',; //X3_OBRIGAT
		      '',; //X3_VLDUSER
		      '',; //X3_CBOX
		      '',; //X3_CBOXSPA
		      '',; //X3_CBOXENG
		      '',; //X3_PICTVAR
		      '',; //X3_WHEN
		      '',; //X3_INIBRW
		      '',; //X3_GRPSXG
		      '',; //X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
		      STR0042})      //'Informar o valor do Uco"  
		      
SX3->(dbSetOrder(1))  
SX3->(MsSeek("B23"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B23"
	cSeq := Soma1(SX3->X3_ORDEM)
EndIf             
cSeq := Soma1(cSeq)
		      
aAdd(aSX3,{	  "B23",; //X3_ARQUIVO
		      cSeq,; //X3_ORDEM
		      'B23_UCO',; //X3_CAMPO
		      'N',; //X3_TIPO
		      17,; //X3_TAMANHO
		      2,; //X3_DECIMAL
		      STR0029,; //X3_TITULO  // //"Uco"
		      STR0029,; //X3_TITSPA  //"Uco"
		      STR0029,; //X3_TITENG  //"Uco"
		      STR0029,; //X3_DESCRIC  // //"Uco"
		      STR0029,; //X3_DESCSPA  //"Uco"
		      STR0029,; //X3_DESCENG  //"Uco"
		      '@E 99,999,999,999,999.99',; //X3_PICTURE
		      '',; //X3_VALID
		      X3_USADO,; //X3_USADO
		      '',; //X3_RELACAO
		      '',; //X3_F3
		      0,; //X3_NIVEL
		      X3_RESERV,; //X3_RESERV
		      '',; //X3_CHECK
		      '',; //X3_TRIGGER
		      'S',; //X3_PROPRI
		      'S',; //X3_BROWSE
		      '',; //X3_VISUAL
		      'R',; //X3_CONTEXT
		      '',; //X3_OBRIGAT
		      '',; //X3_VLDUSER
		      '',; //X3_CBOX
		      '',; //X3_CBOXSPA
		      '',; //X3_CBOXENG
		      '',; //X3_PICTVAR
		      '',; //X3_WHEN
		      '',; //X3_INIBRW
		      '',; //X3_GRPSXG
		      '',; //X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
		      STR0042})      //'Informar o valor do Uco"  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza SX3                                                               |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua( Len(aSX3) )
SX3->( DbSetOrder(2) )	
dBSelectArea("SX3")	
cCampos := ""
For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])
			SX3->( RecLock("SX3",.T.) )
		Else
			SX3->( RecLock("SX3",.F.) )
		EndIf
		lSX3	:= .T.
		If !(aSX3[i,1]$cAlias)
			cAlias += aSX3[i,1]+' '
			aAdd(aArqUpd,aSX3[i,1])
		EndIf                      
		cCampos += aSX3[i,3]+CHR(13)+CHR(10)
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
				cCampo := aSX3[i,3]
				
				PutHelp("P"+aSX3[i,3],	{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
										{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
										{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},.T.)	
			Endif
		Next j
				
		dbCommit()
		MsUnLock()
		IncProc(STR0030) //"Atualizando Dicionário de Dados..."
	EndIf
next i

If lSX3
	cTexto := STR0031+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) //"Foram alteradas as estruturas das seguintes tabelas : "
	cTexto += STR0032+ CHR(13)+CHR(10)+cCampos+CHR(13)+CHR(10) //"Sendo criados/alterados os seguintes campos: "
EndIf

Return(cTexto)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MyOpenSM0Ex()

Local lOpen := .F. 
Local nLoop := 0 

For nLoop := 1 to 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 
	If  ! Empty(Select("SM0")) 
		lOpen := .T. 
		dbSetIndex("SIGAMAT.IND") 
		Exit	
	EndIf
	Sleep( 500 ) 
Next nLoop 

If  ! lOpen
	Aviso( "Atenção !", STR0033, { STR0034 }, 2 ) //"Não foi possível a abertura da tabela de empresas de forma exclusiva !"###"Ok"
EndIf                                 

Return(lOpen) 

 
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
Local cTitulo  := STR0035 //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := Nil                                
Local bCode := {||oDlg:End(),Processa({|lEnd| PlsProc(@lEnd,aRecnoSM0,lOpen)},STR0025,STR0026,.F.)} //"Processando"###"Aguarde, processando preparação dos arquivos"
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
		Aviso( cTitulo, STR0036, {STR0034} ) //"Nao existe bancos a consultar"###"Ok"
		Return
	Endif
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
	
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
	" ", "Recno", STR0037,STR0038,STR0039 ; //"Cod Empresa"###"Cod Filial"###"Empresa /Filial"
	SIZE 330,095 OF oDlg PIXEL ON dblClick(aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1],oLbx:Refresh())
	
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
	
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT STR0040 SIZE 60,007 PIXEL OF oDlg ; //"Marca/Desmarca"
	ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
	
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER
Endif

Return