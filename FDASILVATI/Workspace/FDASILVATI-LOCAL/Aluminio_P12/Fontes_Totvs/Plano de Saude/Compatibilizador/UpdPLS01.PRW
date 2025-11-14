#INCLUDE "UpdPLS01.ch"
#DEFINE X3_NAOUSADO '€€€€€€€€€€€€€€€'
#DEFINE X3_USADO '€€€€€€€€€€€€€€ '
#DEFINE X3_RESERV '€€'
#DEFINE X3_OBRIGAT 'ƒ€'
#DEFINE X3_NAOOBRIGAT 'þÀ'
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
IncProc(STR0002) //"Verificando integridade dos dicionários...."
ProcessMessage()

If lOpen
		lSel:=.F.
	For nI := 1 To Len(aRecnoSM0) 
		DbSelectArea("SM0")
		DbGotop()
		SM0->(dbGoto(aRecnoSM0[nI,9]))

		If !aRecnoSM0[nI,1] .OR. SM0->M0_CODIGO == cCodigo
		loop
	Endif 
	lSel:=.T.

//	SM0->(dbGoto(aRecnoSM0[nI,2]))

	RpcSetType(2) 
	RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)

	nModulo 	 := 33 //SIGAPLS

	lMsFinalAuto := .F.

	cTexto += Replicate("-",128)+CHR(13)+CHR(10)
	cTexto += STR0003+SM0->M0_CODIGO+" - "+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa: "

	ProcRegua(12)
	
	Begin Transaction
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Atualiza SX2                                                               |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    IncProc(STR0004) //"Atualizando dicionário de tabelas..."
    ProcessMessage()
    cTexto += PlsAtuSX2() 
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Atualiza SX3                                                               |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    IncProc(STR0005) //"Atualizando dicionário de campos..."
    ProcessMessage()
    cTexto += PlsAtuSX3() 
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Atualiza SXB                                                               |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    IncProc(STR0006) //"Atualizando dicionário de consultas..."
    ProcessMessage()
    cTexto += PLSAtuSXB()
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Atualiza SIX                                                               |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    IncProc(STR0007) //"Atualizando dicionário de indices..."
    ProcessMessage()
    cTexto += PlsAtuSIX()                                     
    
	End Transaction
	
	__SetX31Mode(.F.)
	
	For nX := 1 To Len(aArqUpd)
		IncProc(STR0008+aArqUpd[nx]+"]") //"Atualizando estruturas. Aguarde... ["

		ProcessMessage()

		If Select(aArqUpd[nx])>0
			dbSelecTArea(aArqUpd[nx])
			dbCloseArea()
		EndIf
		X31UpdTable(aArqUpd[nx])
		If __GetX31Error()
			Alert(__GetX31Trace())
			Aviso(STR0009, STR0010+ aArqUpd[nx] + STR0011,{STR0012},2) //"Atenção!"###"Ocorreu um erro desconhecido durante a atualização da tabela: "###". Verifique a integridade do dicionário e da tabela."###"Continuar"
			cTexto += STR0013+aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualização da estrutura da tabela: "
		EndIf
		dbSelectArea(aArqUpd[nx])
	  
		Next nX
		
		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit 
		EndIf 
	Next nI 
   
	If lOpen
		
		cTexto := STR0014+CHR(13)+CHR(10)+cTexto  //"Log da atualização "
		
		If !lSel 
			cTexto+= STR0015 //"Não foram selecionadas nenhuma empresa para Atualização"
		Endif
		
		__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
		
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
		DEFINE MSDIALOG oDlg TITLE STR0016 From 3,0 to 340,417 PIXEL //"Atualização concluída."
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
		oMemo:bRClicked := {||AllwaysTrue() } 
		oMemo:oFont:=oFont
		DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
		ACTIVATE MSDIALOG oDlg CENTER
	
	EndIf 

EndIf

Return(Nil) //(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLS01()³ Autor ³ Daher                 ³ Data ³ 02.12.06 ³±±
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

User Function UPDPLS01()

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
Private cCadastro := STR0017 //"Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "UPDPLS01"
Private cBops     := "00000009759/2010"
Private cRef      := STR0018 //"Parcelamento de Guias"
Set Dele On      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0019) //"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,STR0020) //"e demais ajustes referentes ao bops abaixo:"
aadd(aSays,STR0021 + cBops) //"   FNC: "
aadd(aSays,STR0022 + cRef) //"   Referência: "
aadd(aSays," ")
aadd(aSays,STR0023) //"Atenção: efetuar backup dos dicionários e do banco de dados previamente "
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
	If  Aviso(STR0024, STR0025, {STR0026,STR0027}) == 1 //"Compatibilizador"###"Deseja confirmar o processamento do compatibilizador ?"###"Sim"###"Não"
        Processa({|| UpdEmp(aRecnoSM0,lOpen)},STR0028,STR0029,.F.) //"Processando"###"Aguarde, processando preparação dos arquivos"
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
±±³Fun‡…o    ³PlsAtuSX3 ³ Autor ³ Daher      ³ Data ³ 02/12/06 ³±±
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
Local cTexto         := "SX3 - Dicionário de Campos" + CHR(13) + CHR(10) + " " + CHR(13) + CHR(10)          
Local cAlias         := ""
Local cSeqBD5		 := "00"
Local cSeqBSQ 		 := "00"
Local cSeqB0K		 := "00"
Local cSeqB0L		 := "00" 
Local cSeqBD6		 := "00"
Local aEstrut := { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL",;
                   "X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,"X3_DESCRIC","X3_DESCSPA","X3_DESCENG",;
                   "X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
                   "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,;
                   "X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG",;
                   "X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME",;
                   "X3_HELP"}
      
SX3->(dbSetOrder(1))  
SX3->(MsSeek("BD5"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BD5"
	cSeqBD5 := Soma1(SX3->X3_ORDEM)
EndIf             

SX3->(dbSetOrder(1))  
SX3->(MsSeek("BD6"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BD6"
	cSeqBD6 := Soma1(SX3->X3_ORDEM)
EndIf             

aAdd(aSX3,{	"BD6",; //X3_ARQUIVO
      cSeqBD6,; //X3_ORDEM
      'BD6_NRLBOR',; //X3_CAMPO
      'C',; //X3_TIPO
      18,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0031,; //X3_TITULO //'Nr. Lib. Or.'
      STR0031,; //X3_TITSPA //'Nr. Lib. Or.'
      STR0031,; //X3_TITENG //'Nr. Lib. Or.'
      STR0032,; //X3_DESCRIC //'Número Liberacao Original'
      STR0032,; //X3_DESCSPA //'Número Liberacao Original'
      STR0032,; //X3_DESCENG //'Número Liberacao Original'
      '@!',; //X3_PICTURE
      '',; //X3_VALID
      X3_NAOUSADO,; //X3_USADO
      '',; //X3_RELACAO
      '',; //X3_F3
      0,; //X3_NIVEL
      X3_RESERV,; //X3_RESERV
      '',; //X3_CHECK
      '',; //X3_TRIGGER
      'S',; //X3_PROPRI
      'N',; //X3_BROWSE
      'V',; //X3_VISUAL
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
      '2',; //X3_FOLDER
      ' ',;
      STR0033}) //X3_PYME     //"Indica o numero da liberação Original"
       
aAdd(aSX3,{	"BD5",; //X3_ARQUIVO
      cSeqBD5,; //X3_ORDEM
      'BD5_OKMARK',; //X3_CAMPO
      'C',; //X3_TIPO
      4,; //X3_TAMANHO
      0,; //X3_DECIMAL
      'Mark',; //X3_TITULO
      'Mark',; //X3_TITSPA
      'Mark',; //X3_TITENG
      STR0034,; //X3_DESCRIC //'Flag de parcelamento'
      STR0034,; //X3_DESCSPA //'Flag de parcelamento'
      STR0034,; //X3_DESCENG //'Flag de parcelamento'
      '@!',; //X3_PICTURE
      '',; //X3_VALID
      X3_NAOUSADO,; //X3_USADO
      '',; //X3_RELACAO
      '',; //X3_F3
      0,; //X3_NIVEL
      X3_RESERV,; //X3_RESERV
      '',; //X3_CHECK
      '',; //X3_TRIGGER
      'S',; //X3_PROPRI
      '',; //X3_BROWSE
      '',; //X3_VISUAL
      '',; //X3_CONTEXT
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
      ' ',;
      STR0035}) //X3_PYME     //"Indica o campo flag para utilização no markbrowse"
             
cSeqBD5 := SOMA1(cSeqBD5)
aAdd(aSX3,{	"BD5",; //X3_ARQUIVO
      cSeqBD5,; //X3_ORDEM
      'BD5_LOTPAR',; //X3_CAMPO
      'C',; //X3_TIPO
      8,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0036,; //X3_TITULO //'Lote Parc.'
      STR0036,; //X3_TITSPA //'Lote Parc.'
      STR0036,; //X3_TITENG //'Lote Parc.'
      STR0036,; //X3_DESCRIC //'Lote Parc.'
      STR0036,; //X3_DESCSPA //'Lote Parc.'
      STR0036,; //X3_DESCENG //'Lote Parc.'
      '@!',; //X3_PICTURE
      '',; //X3_VALID
      X3_USADO,; //X3_USADO
      '',; //X3_RELACAO
      '',; //X3_F3
      0,; //X3_NIVEL
      X3_RESERV,; //X3_RESERV
      '',; //X3_CHECK
      '',; //X3_TRIGGER
      'S',; //X3_PROPRI
      '',; //X3_BROWSE
      'V',; //X3_VISUAL
      '',; //X3_CONTEXT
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
      ' ',;
      STR0037}) //X3_PYME     //"Indica o lote de parcelamento vinculado à guia."
 
SX3->(dbSetOrder(1))  
SX3->(MsSeek("BSQ"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BSQ"
	cSeqBSQ := Soma1(SX3->X3_ORDEM)
EndIf             

aAdd(aSX3,{	"BSQ",; //X3_ARQUIVO
      cSeqBSQ,; //X3_ORDEM
      'BSQ_LOTPAR',; //X3_CAMPO
      'C',; //X3_TIPO
      8,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0036,; //X3_TITULO //'Lote Parc.'
      STR0036,; //X3_TITSPA //'Lote Parc.'
      STR0036,; //X3_TITENG //'Lote Parc.'
      STR0036,; //X3_DESCRIC //'Lote Parc.'
      STR0036,; //X3_DESCSPA //'Lote Parc.'
      STR0036,; //X3_DESCENG //'Lote Parc.'
      '@!',; //X3_PICTURE
      '',; //X3_VALID
      X3_USADO,; //X3_USADO
      '',; //X3_RELACAO
      '',; //X3_F3
      0,; //X3_NIVEL
      X3_RESERV,; //X3_RESERV
      '',; //X3_CHECK
      '',; //X3_TRIGGER
      'S',; //X3_PROPRI
      '',; //X3_BROWSE
      'V',; //X3_VISUAL
      '',; //X3_CONTEXT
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
      ' ',;
      STR0038}) //X3_PYME     //"Indica o lote de parcelamento vinculado ao lancamento."

cSeqBSQ := Soma1(cSeqBSQ)
aAdd(aSX3,{	"BSQ",; //X3_ARQUIVO
      cSeqBSQ,; //X3_ORDEM
      'BSQ_TPPART',; //X3_CAMPO
      'C',; //X3_TIPO
      1,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0039,; //X3_TITULO //'Tipo Parcel.'
      STR0039,; //X3_TITSPA //'Tipo Parcel.'
      STR0039,; //X3_TITENG //'Tipo Parcel.'
      STR0039,; //X3_DESCRIC //'Tipo Parcel.'
      STR0039,; //X3_DESCSPA //'Tipo Parcel.'
      STR0039,; //X3_DESCENG //'Tipo Parcel.'
      '@!',; //X3_PICTURE
      '',; //X3_VALID
      X3_USADO,; //X3_USADO
      '',; //X3_RELACAO
      '',; //X3_F3
      0,; //X3_NIVEL
      X3_RESERV,; //X3_RESERV
      '',; //X3_CHECK
      '',; //X3_TRIGGER
      'S',; //X3_PROPRI
      '',; //X3_BROWSE
      'V',; //X3_VISUAL
      '',; //X3_CONTEXT
      '',; //X3_OBRIGAT
      '',; //X3_VLDUSER
      STR0040,; //X3_CBOX //'1=Medico;2=Odontologico'
      STR0040,; //X3_CBOXSPA //'1=Medico;2=Odontologico'
      STR0040,; //X3_CBOXENG //'1=Medico;2=Odontologico'
      '',; //X3_PICTVAR
      '',; //X3_WHEN
      '',; //X3_INIBRW
      '',; //X3_GRPSXG
      '',; //X3_FOLDER
      ' ',;
      STR0041}) //X3_PYME     //"Indica o tipo de parcelamento."


cSeqBSQ := Soma1(cSeqBSQ)
aAdd(aSX3,{	"BSQ",; //X3_ARQUIVO
      cSeqBSQ,; //X3_ORDEM
      'BSQ_BLOCOB',; //X3_CAMPO
      'C',; //X3_TIPO
      1,; //X3_TAMANHO
      0,; //X3_DECIMAL
      'Bloq. Cob?',; //X3_TITULO
      'Bloq. Cob?',; //X3_TITSPA
      'Bloq. Cob?',; //X3_TITENG
      'Bloq. Cob?',; //X3_DESCRIC
      'Bloq. Cob?',; //X3_DESCSPA
      'Bloq. Cob?',; //X3_DESCENG
      '@!',; //X3_PICTURE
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
      '',; //X3_CONTEXT
      '',; //X3_OBRIGAT
      '',; //X3_VLDUSER
      STR0042,; //X3_CBOX //'1=Sim;0=Nao'
      STR0042,; //X3_CBOXSPA //'1=Sim;0=Nao'
      STR0042,; //X3_CBOXENG //'1=Sim;0=Nao'
      '',; //X3_PICTVAR
      '',; //X3_WHEN
      '',; //X3_INIBRW
      '',; //X3_GRPSXG
      '',; //X3_FOLDER
      ' ',;
      STR0043}) //X3_PYME     //"Indica o bloqueio da cobrança do lancamento."

      
SX3->(dbSetOrder(1))  
SX3->(MsSeek("BGQ"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BGQ"
	cSeqBGQ := Soma1(SX3->X3_ORDEM)
EndIf             

aAdd(aSX3,{	"BGQ",; //X3_ARQUIVO
      cSeqBGQ,; //X3_ORDEM
      'BGQ_LOTPAR',; //X3_CAMPO
      'C',; //X3_TIPO
      8,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0036,; //X3_TITULO //'Lote Parc.'
      STR0036,; //X3_TITSPA //'Lote Parc.'
      STR0036,; //X3_TITENG //'Lote Parc.'
      STR0036,; //X3_DESCRIC //'Lote Parc.'
      STR0036,; //X3_DESCSPA //'Lote Parc.'
      STR0036,; //X3_DESCENG //'Lote Parc.'
      '@!',; //X3_PICTURE
      '',; //X3_VALID
      X3_USADO,; //X3_USADO
      '',; //X3_RELACAO
      '',; //X3_F3
      0,; //X3_NIVEL
      X3_RESERV,; //X3_RESERV
      '',; //X3_CHECK
      '',; //X3_TRIGGER
      'S',; //X3_PROPRI
      '',; //X3_BROWSE
      'V',; //X3_VISUAL
      '',; //X3_CONTEXT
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
      ' ',;
      STR0044}) //X3_PYME     //"Indica o lote de parcelamento vinculado ao lançamento."
 
cSeqBGQ := soma1(cSeqBGQ)
aAdd(aSX3,{	"BGQ",; //X3_ARQUIVO
      cSeqBGQ,; //X3_ORDEM
      'BGQ_SEBSQP',; //X3_CAMPO
      'C',; //X3_TIPO
      8,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0045,; //X3_TITULO //'Lote BSQ'
      STR0045,; //X3_TITSPA //'Lote BSQ'
      STR0045,; //X3_TITENG //'Lote BSQ'
      STR0045,; //X3_DESCRIC //'Lote BSQ'
      STR0045,; //X3_DESCSPA //'Lote BSQ'
      STR0045,; //X3_DESCENG //'Lote BSQ'
      '@!',; //X3_PICTURE
      '',; //X3_VALID
      X3_USADO,; //X3_USADO
      '',; //X3_RELACAO
      '',; //X3_F3
      0,; //X3_NIVEL
      X3_RESERV,; //X3_RESERV
      '',; //X3_CHECK
      '',; //X3_TRIGGER
      'S',; //X3_PROPRI
      '',; //X3_BROWSE
      'V',; //X3_VISUAL
      '',; //X3_CONTEXT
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
      ' ',;
      STR0046}) //X3_PYME     //"Indica o debito credito do beneficiario vinculado ao lançamento."
                         
cSeqBGQ := Soma1(cSeqBGQ)
aAdd(aSX3,{	"BGQ",; //X3_ARQUIVO
      cSeqBSQ,; //X3_ORDEM
      'BGQ_BLOPAG',; //X3_CAMPO
      'C',; //X3_TIPO
      1,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0047,; //X3_TITULO //'Bloq. Pag?'
      STR0047,; //X3_TITSPA //'Bloq. Pag?'
      STR0047,; //X3_TITENG //'Bloq. Pag?'
      STR0047,; //X3_DESCRIC //'Bloq. Pag?'
      STR0047,; //X3_DESCSPA //'Bloq. Pag?'
      STR0047,; //X3_DESCENG //'Bloq. Pag?'
      '@!',; //X3_PICTURE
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
      '',; //X3_CONTEXT
      '',; //X3_OBRIGAT
      '',; //X3_VLDUSER
      STR0042,; //X3_CBOX //'1=Sim;0=Nao'
      STR0042,; //X3_CBOXSPA //'1=Sim;0=Nao'
      STR0042,; //X3_CBOXENG //'1=Sim;0=Nao'
      '',; //X3_PICTVAR
      '',; //X3_WHEN
      '',; //X3_INIBRW
      '',; //X3_GRPSXG
      '',; //X3_FOLDER
      ' ',;
      STR0048}) //X3_PYME     //"Indica o bloqueio do pagamento do lançamento."
      
cSeqB0K := Soma1(cSeqB0K)
aAdd(aSX3,{	"B0K",; //X3_ARQUIVO
      cSeqB0K,; //X3_ORDEM
      'B0K_FILIAL',; //X3_CAMPO
      'C',; //X3_TIPO
      FWSIZEFILIAL(),; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0049,; //X3_TITULO //'Filial'
      STR0049,; //X3_TITSPA //'Filial'
      STR0049,; //X3_TITENG //'Filial'
      STR0049,; //X3_DESCRIC //'Filial'
      STR0049,; //X3_DESCSPA //'Filial'
      STR0049,; //X3_DESCENG //'Filial'
      '@!',; //X3_PICTURE
      '',; //X3_VALID
      X3_NAOUSADO,; //X3_USADO
      '',; //X3_RELACAO
      '',; //X3_F3
      0,; //X3_NIVEL
      X3_RESERV,; //X3_RESERV
      '',; //X3_CHECK
      '',; //X3_TRIGGER
      'S',; //X3_PROPRI
      '',; //X3_BROWSE
      'V',; //X3_VISUAL
      '',; //X3_CONTEXT
      '',; //X3_OBRIGAT
      '',; //X3_VLDUSER
      '',; //X3_CBOX
      '',; //X3_CBOXSPA
      '',; //X3_CBOXENG
      '',; //X3_PICTVAR
      '',; //X3_WHEN
      '',; //X3_INIBRW
      '033',; //X3_GRPSXG
      '',; //X3_FOLDER
      ' ',;
      STR0050}) //X3_PYME     //"Indica o codigo da filial."
      
cSeqB0K := Soma1(cSeqB0K)
aAdd(aSX3,{	"B0K",; //X3_ARQUIVO
      cSeqB0K,; //X3_ORDEM
      'B0K_CODOPE',; //X3_CAMPO
      'C',; //X3_TIPO
      4,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0051,; //X3_TITULO //'Operadora'
      STR0051,; //X3_TITSPA //'Operadora'
      STR0051,; //X3_TITENG //'Operadora'
      STR0051,; //X3_DESCRIC //'Operadora'
      STR0051,; //X3_DESCSPA //'Operadora'
      STR0051,; //X3_DESCENG //'Operadora'
      '@!',; //X3_PICTURE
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
      'V',; //X3_VISUAL
      '',; //X3_CONTEXT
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
      ' ',;
      STR0052}) //X3_PYME     //"Indica o codigo da operadora"

cSeqB0K := Soma1(cSeqB0K)
aAdd(aSX3,{	"B0K",; //X3_ARQUIVO
      cSeqB0K,; //X3_ORDEM
      'B0K_LOTPAR',; //X3_CAMPO
      'C',; //X3_TIPO
      8,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0036,; //X3_TITULO //'Lote Parc.'
      STR0036,; //X3_TITSPA //'Lote Parc.'
      STR0036,; //X3_TITENG //'Lote Parc.'
      STR0036,; //X3_DESCRIC //'Lote Parc.'
      STR0036,; //X3_DESCSPA //'Lote Parc.'
      STR0036,; //X3_DESCENG //'Lote Parc.'
      '@!',; //X3_PICTURE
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
      'V',; //X3_VISUAL
      '',; //X3_CONTEXT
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
      ' ',;
      STR0053}) //X3_PYME     //"Indica o lote de parcelamento."

cSeqB0K := Soma1(cSeqB0K)
aAdd(aSX3,{	"B0K",; //X3_ARQUIVO
      cSeqB0K,; //X3_ORDEM
      'B0K_DATGER',; //X3_CAMPO
      'D',; //X3_TIPO
      8,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0054,; //X3_TITULO //'Data Ger.'
      STR0054,; //X3_TITSPA //'Data Ger.'
      STR0054,; //X3_TITENG //'Data Ger.'
      STR0054,; //X3_DESCRIC //'Data Ger.'
      STR0054,; //X3_DESCSPA //'Data Ger.'
      STR0054,; //X3_DESCENG //'Data Ger.'
      '@!',; //X3_PICTURE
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
      'V',; //X3_VISUAL
      '',; //X3_CONTEXT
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
      ' ',;
      STR0055}) //X3_PYME     //"Indica a data da geração"

cSeqB0K := Soma1(cSeqB0K)
aAdd(aSX3,{	"B0K",; //X3_ARQUIVO
      cSeqB0K,; //X3_ORDEM
      'B0K_HORGER',; //X3_CAMPO
      'C',; //X3_TIPO
      4,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0056,; //X3_TITULO //'Hora Ger.'
      STR0056,; //X3_TITSPA //'Hora Ger.'
      STR0056,; //X3_TITENG //'Hora Ger.'
      STR0056,; //X3_DESCRIC //'Hora Ger.'
      STR0056,; //X3_DESCSPA //'Hora Ger.'
      STR0056,; //X3_DESCENG //'Hora Ger.'
      '@R !!:!!',; //X3_PICTURE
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
      'V',; //X3_VISUAL
      '',; //X3_CONTEXT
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
      ' ',;
      STR0057}) //X3_PYME     //"Indica a hora da geração."

cSeqB0K := Soma1(cSeqB0K)
aAdd(aSX3,{	"B0K",; //X3_ARQUIVO
      cSeqB0K,; //X3_ORDEM
      'B0K_USUOPE',; //X3_CAMPO
      'C',; //X3_TIPO
      25,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0058,; //X3_TITULO //'Operador'
      STR0058,; //X3_TITSPA //'Operador'
      STR0058,; //X3_TITENG //'Operador'
      STR0058,; //X3_DESCRIC //'Operador'
      STR0058,; //X3_DESCSPA //'Operador'
      STR0058,; //X3_DESCENG //'Operador'
      '@!',; //X3_PICTURE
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
      'V',; //X3_VISUAL
      '',; //X3_CONTEXT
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
      ' ',;
      STR0059}) //X3_PYME //"Indica o código do operador."

cSeqB0L := Soma1(cSeqB0L)
aAdd(aSX3,{	"B0L",; //X3_ARQUIVO
      cSeqB0L,; //X3_ORDEM
      'B0L_FILIAL',; //X3_CAMPO
      'C',; //X3_TIPO
      FWSIZEFILIAL(),; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0049,; //X3_TITULO //'Filial'
      STR0049,; //X3_TITSPA //'Filial'
      STR0049,; //X3_TITENG //'Filial'
      STR0049,; //X3_DESCRIC //'Filial'
      STR0049,; //X3_DESCSPA //'Filial'
      STR0049,; //X3_DESCENG //'Filial'
      '@!',; //X3_PICTURE
      '',; //X3_VALID
      X3_NAOUSADO,; //X3_USADO
      '',; //X3_RELACAO
      '',; //X3_F3
      0,; //X3_NIVEL
      X3_RESERV,; //X3_RESERV
      '',; //X3_CHECK
      '',; //X3_TRIGGER
      'S',; //X3_PROPRI
      '',; //X3_BROWSE
      'V',; //X3_VISUAL
      '',; //X3_CONTEXT
      '',; //X3_OBRIGAT
      '',; //X3_VLDUSER
      '',; //X3_CBOX
      '',; //X3_CBOXSPA
      '',; //X3_CBOXENG
      '',; //X3_PICTVAR
      '',; //X3_WHEN
      '',; //X3_INIBRW
      '033',; //X3_GRPSXG
      '',; //X3_FOLDER
      ' ',;
      STR0060}) //X3_PYME     //"Indica a filial do sistema."


cSeqB0L := Soma1(cSeqB0L)
aAdd(aSX3,{	"B0L",; //X3_ARQUIVO
      cSeqB0L,; //X3_ORDEM
      'B0L_CODOPE',; //X3_CAMPO
      'C',; //X3_TIPO
      4,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0051,; //X3_TITULO //'Operadora'
      STR0051,; //X3_TITSPA //'Operadora'
      STR0051,; //X3_TITENG //'Operadora'
      STR0051,; //X3_DESCRIC //'Operadora'
      STR0051,; //X3_DESCSPA //'Operadora'
      STR0051,; //X3_DESCENG //'Operadora'
      '@!',; //X3_PICTURE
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
      'V',; //X3_VISUAL
      '',; //X3_CONTEXT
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
      ' ',;
      STR0061}) //X3_PYME     //"Indica o codigo da operadora."

cSeqB0L := Soma1(cSeqB0L)
aAdd(aSX3,{	"B0L",; //X3_ARQUIVO
      cSeqB0L,; //X3_ORDEM
      'B0L_CODSEQ',; //X3_CAMPO
      'C',; //X3_TIPO
      8,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0062,; //X3_TITULO //'Sequencial'
      STR0062,; //X3_TITSPA //'Sequencial'
      STR0062,; //X3_TITENG //'Sequencial'
      STR0062,; //X3_DESCRIC //'Sequencial'
      STR0062,; //X3_DESCSPA //'Sequencial'
      STR0062,; //X3_DESCENG //'Sequencial'
      '@!',; //X3_PICTURE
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
      'V',; //X3_VISUAL
      '',; //X3_CONTEXT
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
      ' ',;
      STR0063}) //X3_PYME     //"Indica o sequencial de controle."

cSeqB0L := Soma1(cSeqB0L)
aAdd(aSX3,{	"B0L",; //X3_ARQUIVO
      cSeqB0L,; //X3_ORDEM
      'B0L_ANO',; //X3_CAMPO
      'C',; //X3_TIPO
      4,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0064,; //X3_TITULO //'Ano'
      STR0064,; //X3_TITSPA //'Ano'
      STR0064,; //X3_TITENG //'Ano'
      STR0064,; //X3_DESCRIC //'Ano'
      STR0064,; //X3_DESCSPA //'Ano'
      STR0064,; //X3_DESCENG //'Ano'
      '@!',; //X3_PICTURE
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
      'V',; //X3_VISUAL
      '',; //X3_CONTEXT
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
      ' ',;
      STR0065}) //X3_PYME     //"Indica o ano da alteração."

cSeqB0L := Soma1(cSeqB0L)
aAdd(aSX3,{	"B0L",; //X3_ARQUIVO
      cSeqB0L,; //X3_ORDEM
      'B0L_MES',; //X3_CAMPO
      'C',; //X3_TIPO
      2,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0066,; //X3_TITULO //'Mes'
      STR0066,; //X3_TITSPA //'Mes'
      STR0066,; //X3_TITENG //'Mes'
      STR0066,; //X3_DESCRIC //'Mes'
      STR0066,; //X3_DESCSPA //'Mes'
      STR0066,; //X3_DESCENG //'Mes'
      '@!',; //X3_PICTURE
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
      'V',; //X3_VISUAL
      '',; //X3_CONTEXT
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
      ' ',;
      STR0067}) //X3_PYME     //"Indica o mes da alteração."

cSeqB0L := Soma1(cSeqB0L)
aAdd(aSX3,{	"B0L",; //X3_ARQUIVO
      cSeqB0L,; //X3_ORDEM
      'B0L_DESCRI',; //X3_CAMPO
      'C',; //X3_TIPO
      50,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0068,; //X3_TITULO //'Descricao'
      STR0068,; //X3_TITSPA //'Descricao'
      STR0068,; //X3_TITENG //'Descricao'
      STR0068,; //X3_DESCRIC //'Descricao'
      STR0068,; //X3_DESCSPA //'Descricao'
      STR0068,; //X3_DESCENG //'Descricao'
      '@!',; //X3_PICTURE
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
      'V',; //X3_VISUAL
      '',; //X3_CONTEXT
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
      ' ',;
      STR0069}) //X3_PYME     //"Indica a descricao da alteração."

cSeqB0L := Soma1(cSeqB0L)
aAdd(aSX3,{	"B0L",; //X3_ARQUIVO
      cSeqB0L,; //X3_ORDEM
      'B0L_USUARI',; //X3_CAMPO
      'C',; //X3_TIPO
      20,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0058,; //X3_TITULO //'Operador'
      STR0058,; //X3_TITSPA //'Operador'
      STR0058,; //X3_TITENG //'Operador'
      STR0058,; //X3_DESCRIC //'Operador'
      STR0058,; //X3_DESCSPA //'Operador'
      STR0058,; //X3_DESCENG //'Operador'
      '@!',; //X3_PICTURE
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
      'V',; //X3_VISUAL
      '',; //X3_CONTEXT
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
      ' ',;
      STR0070}) //X3_PYME     //"Indica o operador do sistema"

cSeqB0L := Soma1(cSeqB0L)
aAdd(aSX3,{	"B0L",; //X3_ARQUIVO
      cSeqB0L,; //X3_ORDEM
      'B0L_DATALT',; //X3_CAMPO
      'D',; //X3_TIPO
      8,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0071,; //X3_TITULO //'Data'
      STR0071,; //X3_TITSPA //'Data'
      STR0071,; //X3_TITENG //'Data'
      STR0071,; //X3_DESCRIC //'Data'
      STR0071,; //X3_DESCSPA //'Data'
      STR0071,; //X3_DESCENG //'Data'
      '@!',; //X3_PICTURE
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
      'V',; //X3_VISUAL
      '',; //X3_CONTEXT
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
      ' ',;
      STR0072}) //X3_PYME     //"Indica a data da alteração."

cSeqB0L := Soma1(cSeqB0L)
aAdd(aSX3,{	"B0L",; //X3_ARQUIVO
      cSeqB0L,; //X3_ORDEM
      'B0L_OPELOT',; //X3_CAMPO
      'C',; //X3_TIPO
      4,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0051,; //X3_TITULO //'Operadora'
      STR0051,; //X3_TITSPA //'Operadora'
      STR0051,; //X3_TITENG //'Operadora'
      STR0051,; //X3_DESCRIC //'Operadora'
      STR0051,; //X3_DESCSPA //'Operadora'
      STR0051,; //X3_DESCENG //'Operadora'
      '@!',; //X3_PICTURE
      '',; //X3_VALID
      X3_NAOUSADO,; //X3_USADO
      '',; //X3_RELACAO
      '',; //X3_F3
      0,; //X3_NIVEL
      X3_RESERV,; //X3_RESERV
      '',; //X3_CHECK
      '',; //X3_TRIGGER
      'S',; //X3_PROPRI
      'N',; //X3_BROWSE
      'V',; //X3_VISUAL
      '',; //X3_CONTEXT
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
      ' ',;
      STR0073}) //X3_PYME     //"Indica codigo da operadora"

cSeqB0L := Soma1(cSeqB0L)
aAdd(aSX3,{	"B0L",; //X3_ARQUIVO
      cSeqB0L,; //X3_ORDEM
      'B0L_LOTPAR',; //X3_CAMPO
      'C',; //X3_TIPO
      8,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0074,; //X3_TITULO //'Lote'
      STR0074,; //X3_TITSPA //'Lote'
      STR0074,; //X3_TITENG //'Lote'
      STR0074,; //X3_DESCRIC //'Lote'
      STR0074,; //X3_DESCSPA //'Lote'
      STR0074,; //X3_DESCENG //'Lote'
      '@!',; //X3_PICTURE
      '',; //X3_VALID
      X3_NAOUSADO,; //X3_USADO
      '',; //X3_RELACAO
      '',; //X3_F3
      0,; //X3_NIVEL
      X3_RESERV,; //X3_RESERV
      '',; //X3_CHECK
      '',; //X3_TRIGGER
      'S',; //X3_PROPRI
      'N',; //X3_BROWSE
      'V',; //X3_VISUAL
      '',; //X3_CONTEXT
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
      ' ',;
      STR0075}) //X3_PYME     //"Indica o lote do parcelamento"

cSeqB0L := Soma1(cSeqB0L)
aAdd(aSX3,{	"B0L",; //X3_ARQUIVO
      cSeqB0L,; //X3_ORDEM
      'B0L_TIPO',; //X3_CAMPO
      'C',; //X3_TIPO
      1,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0076,; //X3_TITULO //'Tipo'
      STR0076,; //X3_TITSPA //'Tipo'
      STR0076,; //X3_TITENG //'Tipo'
      STR0076,; //X3_DESCRIC //'Tipo'
      STR0076,; //X3_DESCSPA //'Tipo'
      STR0076,; //X3_DESCENG //'Tipo'
      '@!',; //X3_PICTURE
      '',; //X3_VALID
      X3_NAOUSADO,; //X3_USADO
      '',; //X3_RELACAO
      '',; //X3_F3
      0,; //X3_NIVEL
      X3_RESERV,; //X3_RESERV
      '',; //X3_CHECK
      '',; //X3_TRIGGER
      'S',; //X3_PROPRI
      'N',; //X3_BROWSE
      'V',; //X3_VISUAL
      '',; //X3_CONTEXT
      '',; //X3_OBRIGAT
      '',; //X3_VLDUSER
      STR0077,; //X3_CBOX //'1=Beneficiario;2=Prestador'
      '',; //X3_CBOXSPA
      '',; //X3_CBOXENG
      '',; //X3_PICTVAR
      '',; //X3_WHEN
      '',; //X3_INIBRW
      '',; //X3_GRPSXG
      '',; //X3_FOLDER
      ' ',;
      STR0078}) //X3_PYME     //"Indica o tipo de lancamento"

cSeqB0L := Soma1(cSeqB0L)
aAdd(aSX3,{	"B0L",; //X3_ARQUIVO
       cSeqB0L,; //X3_ORDEM
       'B0L_VALOR',; //X3_CAMPO
       'N',; //X3_TIPO
       17,; //X3_TAMANHO
       2,; //X3_DECIMAL
      STR0079,; //X3_TITULO //'Valor'
      STR0079,; //X3_TITSPA //'Valor'
      STR0079,; //X3_TITENG //'Valor'
      STR0079,; //X3_DESCRIC //'Valor'
      STR0079,; //X3_DESCSPA //'Valor'
      STR0079,; //X3_DESCENG //'Valor'
      '@E 999,999,999.99',; //X3_PICTURE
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
      'V',; //X3_VISUAL
      '',; //X3_CONTEXT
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
      ' ',;
      STR0080}) //X3_PYME     //"Indica o valor do lancamento."
             
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza SX3                                                               |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))	
dBSelectArea("SX3")	
cCampos := ""
For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])
			RecLock("SX3",.T.)
		Else
			RecLock("SX3",.F.)
		EndIf
		lSX3	:= .T.
		If !(aSX3[i,1]$cAlias)
			cAlias += aSX3[i,1]+' '
			aAdd(aArqUpd,aSX3[i,1])
		EndIf                      
		cCampos += aSX3[i,3]+CHR(13)+CHR(10)
		For j:=1 To Len(aSX3[i])
			If j < 37
				If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Else
				PutHelp("P"+aSX3[i,3],{aSX3[i,37],"",""},{aSX3[i,37],"",""},{aSX3[i,37],"",""},.T.)	
			Endif
		Next j
				
		dbCommit()
		MsUnLock()
		IncProc(STR0081) // //"Atualizando Dicionário de Dados..."
	EndIf
next i

If lSX3
	cTexto := STR0082+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) //'Foram alteradas as estruturas das seguintes tabelas : '
	cTexto += STR0083+ CHR(13)+CHR(10)+cCampos+CHR(13)+CHR(10) //'Sendo criados/alterados os seguintes campos: '
EndIf

Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PlsAtuSIX ³ Autor ³ Daher      ³ Data ³ 02/12/06 ³±±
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

aAdd(aSIX,{	"BD5",; //INDICE
      'B',; //ORDEM
      'BD5_FILIAL + BD5_OKMARK',; //CHAVE
      STR0084,; //DESCRICAO //'Flag de controle de parcelamento'
      '',; //DESCSPA
      '',; //DESCENG
      'S',; //PROPRI
      '',; //F3
      '',; //NICKNAME
      ''}) //SHOWPESQ

aAdd(aSIX,{	"BB8",; //INDICE
      '4',; //ORDEM
      'BB8_FILIAL + BB8_CODIGO + BB8_CODINT + BB8_TIPLOG + BB8_CEP + BB8_NR_END + BB8_EST',; //CHAVE
      STR0085,; //DESCRICAO //'Codigo + Tp Logradour + CEP + Numero + Estadoo'
      '',; //DESCSPA
      '',; //DESCENG
      'S',; //PROPRI
      '',; //F3
      '',; //NICKNAME
      ''}) //SHOWPESQ

aAdd(aSIX,{	"BD5",; //INDICE
      'C',; //ORDEM
      'BD5_FILIAL + BD5_CODOPE + BD5_LOTPAR',; //CHAVE
      STR0086,; //DESCRICAO //'Operadora+Lote de Parcelamento'
      '',; //DESCSPA
      '',; //DESCENG
      'S',; //PROPRI
      '',; //F3
      '',; //NICKNAME
      ''}) //SHOWPESQ
                 


aAdd(aSIX,{	"B0K",; //INDICE
      '1',; //ORDEM
      'B0K_FILIAL + B0K_CODOPE + B0K_LOTPAR',; //CHAVE
      STR0087,; //DESCRICAO //'Operadora+Lote Parcelamento'
      '',; //DESCSPA
      '',; //DESCENG
      'S',; //PROPRI
      '',; //F3
      '',; //NICKNAME
      ''}) //SHOWPESQ


aAdd(aSIX,{	"BSQ",; //INDICE
      'A',; //ORDEM
      'BSQ_FILIAL + BSQ_CODINT + BSQ_LOTPAR',; //CHAVE
      STR0087,; //DESCRICAO //'Operadora+Lote Parcelamento'
      '',; //DESCSPA
      '',; //DESCENG
      'S',; //PROPRI
      '',; //F3
      '',; //NICKNAME
      ''}) //SHOWPESQ


aAdd(aSIX,{	"BGQ",; //INDICE
      '9',; //ORDEM
      'BGQ_FILIAL + BGQ_CODOPE + BGQ_LOTPAR',; //CHAVE
      STR0087,; //DESCRICAO //'Operadora+Lote Parcelamento'
      '',; //DESCSPA
      '',; //DESCENG
      'S',; //PROPRI
      '',; //F3
      '',; //NICKNAME
      ''}) //SHOWPESQ


aAdd(aSIX,{	"BGQ",; //INDICE
      'A',; //ORDEM
      'BGQ_FILIAL + BGQ_CODOPE + BGQ_SEBSQP',; //CHAVE
      STR0088,; //DESCRICAO //'Operadora+Lote Parcelamento Benef'
      '',; //DESCSPA
      '',; //DESCENG
      'S',; //PROPRI
      '',; //F3
      '',; //NICKNAME
      ''}) //SHOWPESQ

aAdd(aSIX,{	"B0L",; //INDICE
      '1',; //ORDEM
      'B0L_FILIAL + B0L_CODOPE + B0L_CODSEQ',; //CHAVE
      STR0089,; //DESCRICAO //'Operadora + Sequencial'
      '',; //DESCSPA
      '',; //DESCENG
      'S',; //PROPRI
      '',; //F3
      '',; //NICKNAME
      ''}) //SHOWPESQ

aAdd(aSIX,{	"B0L",; //INDICE
      '2',; //ORDEM
      'B0L_FILIAL + B0L_OPELOT + B0L_LOTPAR + B0L_TIPO',; //CHAVE
      STR0090,; //DESCRICAO //'Operadora + Lote Parcelamento + Tipo'
      '',; //DESCSPA
      '',; //DESCENG
      'S',; //PROPRI
      '',; //F3
      '',; //NICKNAME
      ''}) //SHOWPESQ

ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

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
				cAlias += aSIX[i,1]+CHR(13)+CHR(10)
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
		IncProc(STR0091) //"Atualizando índices..."
	EndIf
Next i

If lSix
	cTexto += STR0092+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) //"Índices atualizados  : "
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
	Aviso( STR0093, STR0094, { "Ok" }, 2 )  //"Atenção !"###"Não foi possível a abertura da tabela de empresas de forma exclusiva !"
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
Local cTitulo  := STR0095 //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := Nil                                
Local bCode := {||oDlg:End(),Processa({|lEnd| plsproc(@lEnd,aRecnoSM0,lOpen)},"Processando","Aguarde, processando preparação dos arquivos",.F.)} //"Processando","Aguarde, processando preparação dos arquivos"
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
   		Aviso( cTitulo, STR0028, {"Ok"} ) //"Nao existe bancos a consultar"
   	Return
Endif  

/*
If ( lOpen := MyOpenSm0Ex() )
	dbSelectArea("SM0")


 /////////////////////////////////////////
//| Carrega o vetor conforme a condicao |/
//////////////////////////////////////////
	dbGotop()
		
	While !Eof()
		If Ascan(aRecnoSM0,{ |x| x[3] == M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			Aadd(aRecnoSM0,{lMark,Recno(),M0_CODIGO,M0_CODFIL,M0_NOME+"/ "+M0_FILIAL})
		EndIf
		dbSkip()
	EndDo

///////////////////////////////////////////////////
//| Monta a tela para usuario visualizar consulta |
///////////////////////////////////////////////////
	If Len( aRecnoSM0 ) == 0
   Aviso( cTitulo, STR0096, {"Ok"} ) //"Nao existe bancos a consultar"
   	Return
Endif
*/
DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
   
@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
   " ","Grupo Emp","Descricao", "Codigo","Empresa","Unidade","Filial","Descricao","Recno" ;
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


@ 110,10 CHECKBOX oChk VAR lChk PROMPT  "Marca/Desmarca" SIZE 60,007 PIXEL OF oDlg ; 
         ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
 
DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
ACTIVATE MSDIALOG oDlg CENTER
Endif

Return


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

aEstrut:= { "X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA","X2_MODO","X2_DELET","X2_TTS","X2_UNICO","X2_PYME"}

DbSelectarea("SX2")                                                                                    
SX2->( DbSetOrder(1) )     
SX2->( MsSeek("BAU") )
cPath := SX2->X2_PATH

aAdd(aSX2,{	"B0K",;								// Chave
			cPath,;								// Path
			"B0K"+Substr(RetSqlName("BA1"),4),;// Arquivo
			STR0097,;	// Nome //"Lote de Parcelamento de Cobranca"
			"",;								// Nome Espanhol
			"",;								// nome ingles
			"",;								// Rotina
			"C",;								// Modo
			0,;									// Delet
			"",;								// TTS
			"",;								// Unico
			"N"})								// PYME

aAdd(aSX2,{	"B0L",;								// Chave
			cPath,;								// Path
			"B0L"+Substr(RetSqlName("BA1"),4),;// Arquivo
			STR0098,;	// Nome //"Historico de alteracoes"
			"",;								// Nome Espanhol
			"",;								// nome ingles
			"",;								// Rotina
			"C",;								// Modo
			0,;									// Delet
			"",;								// TTS
			"",;								// Unico
			"N"})								// PYME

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
		IncProc(STR0099+aSX2[i,1]+")") //"Atualizando Dicionário de Dados...("
		ProcessMessage()
	EndIf
Next i

If lSX2
	cTexto := STR0100+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) //'As seguintes tabelas foram criadas/alteradas no SX2 : '
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSXB ³ Autor ³ Daher					³ Data ³ 23/08/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao das consultas SXB	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ BOPS 110851                                                ³±±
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

	aAdd(aSXB,{	"BQ2PLS",; //XB_ALIAS
	      '1',; //XB_TIPO
	      '01',; //XB_SEQ
	      'DB',; //XB_COLUNA
	      STR0101,; //XB_DESCRI //'Grupo Empresa'
	      STR0101,; //XB_DESCSPA //'Grupo Empresa'
	      STR0101,; //XB_DESCENG //'Grupo Empresa'
	      'BG9',; //XB_CONTEM
	      ''}) //XB_WCONTEM
	
	aAdd(aSXB,{	"BQ2PLS",; //XB_ALIAS
	      '2',; //XB_TIPO
	      '01',; //XB_SEQ
	      '01',; //XB_COLUNA
	      STR0102,; //XB_DESCRI //'Operadora + Codigo'
	      STR0102,; //XB_DESCSPA //'Operadora + Codigo'
	      STR0102,; //XB_DESCENG //'Operadora + Codigo'
	      '',; //XB_CONTEM
	      ''}) //XB_WCONTEM

	aAdd(aSXB,{	"BQ2PLS",; //XB_ALIAS
	      '2',; //XB_TIPO
	      '02',; //XB_SEQ
	      '02',; //XB_COLUNA
	      STR0068,; //XB_DESCRI //'Descricao'
	      STR0068,; //XB_DESCSPA //'Descricao'
	      STR0068,; //XB_DESCENG //'Descricao'
	      '',; //XB_CONTEM
	      ''}) //XB_WCONTEM

	aAdd(aSXB,{	"BQ2PLS",; //XB_ALIAS
	      '4',; //XB_TIPO
	      '01',; //XB_SEQ
	      '01',; //XB_COLUNA
	      STR0051,; //XB_DESCRI //'Operadora'
	      STR0051,; //XB_DESCSPA //'Operadora'
	      STR0051,; //XB_DESCENG //'Operadora'
	      'BG9->BG9_CODINT',; //XB_CONTEM
	      ''}) //XB_WCONTEM

	aAdd(aSXB,{	"BQ2PLS",; //XB_ALIAS
	      '4',; //XB_TIPO
	      '01',; //XB_SEQ
	      '02',; //XB_COLUNA
	      STR0103,; //XB_DESCRI //'Codigo'
	      STR0103,; //XB_DESCSPA //'Codigo'
	      STR0103,; //XB_DESCENG //'Codigo'
	      'BG9->BG9_CODIGO',; //XB_CONTEM
	      ''}) //XB_WCONTEM


	aAdd(aSXB,{	"BQ2PLS",; //XB_ALIAS
	      '4',; //XB_TIPO
	      '01',; //XB_SEQ
	      '03',; //XB_COLUNA
	      STR0068,; //XB_DESCRI //'Descricao'
	      STR0068,; //XB_DESCSPA //'Descricao'
	      STR0068,; //XB_DESCENG //'Descricao'
	      'BG9->BG9_DESCRI',; //XB_CONTEM
	      ''}) //XB_WCONTEM

	aAdd(aSXB,{	"BQ2PLS",; //XB_ALIAS
	      '4',; //XB_TIPO
	      '02',; //XB_SEQ
	      '01',; //XB_COLUNA
	      STR0051,; //XB_DESCRI //'Operadora'
	      STR0051,; //XB_DESCSPA //'Operadora'
	      STR0051,; //XB_DESCENG //'Operadora'
	      'BG9->BG9_CODINT',; //XB_CONTEM
	      ''}) //XB_WCONTEM

	aAdd(aSXB,{	"BQ2PLS",; //XB_ALIAS
	      '4',; //XB_TIPO
	      '02',; //XB_SEQ
	      '02',; //XB_COLUNA
	      STR0103,; //XB_DESCRI //'Codigo'
	      STR0103,; //XB_DESCSPA //'Codigo'
	      STR0103,; //XB_DESCENG //'Codigo'
	      'BG9->BG9_CODIGO',; //XB_CONTEM
	      ''}) //XB_WCONTEM

	aAdd(aSXB,{	"BQ2PLS",; //XB_ALIAS
	      '4',; //XB_TIPO
	      '02',; //XB_SEQ
	      '03',; //XB_COLUNA
	      STR0068,; //XB_DESCRI //'Descricao'
	      STR0068,; //XB_DESCSPA //'Descricao'
	      STR0068,; //XB_DESCENG //'Descricao'
	      'BG9->BG9_DESCRI',; //XB_CONTEM
	      ''}) //XB_WCONTEM

	aAdd(aSXB,{	"BQ2PLS",; //XB_ALIAS
	      '5',; //XB_TIPO
	      '01',; //XB_SEQ
	      '',; //XB_COLUNA
	      ' ',; //XB_DESCRI
	      ' ',; //XB_DESCSPA
	      ' ',; //XB_DESCENG
	      'BG9->BG9_CODIGO',; //XB_CONTEM
	      ''}) //XB_WCONTEM

	aAdd(aSXB,{	"BQ2PLS",; //XB_ALIAS
	      '6',; //XB_TIPO
	      '01',; //XB_SEQ
	      '',; //XB_COLUNA
	      ' ',; //XB_DESCRI
	      ' ',; //XB_DESCSPA
	      ' ',; //XB_DESCENG
	      'BG9->BG9_CODINT >= cCdOpeDe .and. BG9->BG9_CODINT <= cCdOpeAte',; //XB_CONTEM
	      ''}) //XB_WCONTEM
	      
	aAdd(aSXB,{	"PLSMAT",; //XB_ALIAS
	      '1',; //XB_TIPO
	      '01',; //XB_SEQ
	      'DB',; //XB_COLUNA
	      'Matricula Familia',; //XB_DESCRI
	      'Matricula Familia',; //XB_DESCSPA
	      'Matricula Familia',; //XB_DESCENG
	      'BA3',; //XB_CONTEM
	      ''}) //XB_WCONTEM
	
	aAdd(aSXB,{	"PLSMAT",; //XB_ALIAS
	      '2',; //XB_TIPO
	      '01',; //XB_SEQ
	      '01',; //XB_COLUNA
	      'Operadora + Grupo/Em',; //XB_DESCRI
	      'Operadora + Grupo/Em',; //XB_DESCSPA
	      'Operadora + Grupo/Em',; //XB_DESCENG
	      '',; //XB_CONTEM
	      ''}) //XB_WCONTEM

	aAdd(aSXB,{	"PLSMAT",; //XB_ALIAS
	      '2',; //XB_TIPO
	      '02',; //XB_SEQ
	      '02',; //XB_COLUNA
	      STR0068,; //XB_DESCRI //'Descricao'
	      STR0068,; //XB_DESCSPA //'Descricao'
	      STR0068,; //XB_DESCENG //'Descricao'
	      '',; //XB_CONTEM
	      ''}) //XB_WCONTEM

	aAdd(aSXB,{	"PLSMAT",; //XB_ALIAS
	      '4',; //XB_TIPO
	      '01',; //XB_SEQ
	      '01',; //XB_COLUNA
	      STR0051,; //XB_DESCRI //'Operadora'
	      STR0051,; //XB_DESCSPA //'Operadora'
	      STR0051,; //XB_DESCENG //'Operadora'
	      'BA3->BA3_CODINT',; //XB_CONTEM
	      ''}) //XB_WCONTEM

	aAdd(aSXB,{	"PLSMAT",; //XB_ALIAS
	      '4',; //XB_TIPO
	      '01',; //XB_SEQ
	      '02',; //XB_COLUNA
	      'Grupo/Empr.',; //XB_DESCRI //'Codigo'
	      'Grupo/Empr.',; //XB_DESCSPA //'Codigo'
	      'Grupo/Empr.',; //XB_DESCENG //'Codigo'
	      'BA3->BA3_CODEMP',; //XB_CONTEM
	      ''}) //XB_WCONTEM


	aAdd(aSXB,{	"PLSMAT",; //XB_ALIAS
	      '4',; //XB_TIPO
	      '01',; //XB_SEQ
	      '03',; //XB_COLUNA
	      'Matricula',; //XB_DESCRI
	      'Matricula',; //XB_DESCSPA
	      'Matricula',; //XB_DESCENG
	      'BA3->BA3_MATRIC',; //XB_CONTEM
	      ''}) //XB_WCONTEM

	aAdd(aSXB,{	"PLSMAT",; //XB_ALIAS
	      '5',; //XB_TIPO
	      '01',; //XB_SEQ
	      '',; //XB_COLUNA
	      ' ',; //XB_DESCRI
	      ' ',; //XB_DESCSPA
	      ' ',; //XB_DESCENG
	      'BA3->BA3_MATRIC',; //XB_CONTEM
	      ''}) //XB_WCONTEM

	aAdd(aSXB,{	"PLSMAT",; //XB_ALIAS
	      '6',; //XB_TIPO
	      '01',; //XB_SEQ
	      '',; //XB_COLUNA
	      ' ',; //XB_DESCRI
	      ' ',; //XB_DESCSPA
	      ' ',; //XB_DESCENG
	      'BA3->BA3_CODINT >= cCdOpeDe .and. BA3->BA3_CODINT <= cCdOpeAte .And. BA3->BA3_CODEMP >= cEmpDe .And. BA3->BA3_CODEMP <= cEmpAte',; //XB_CONTEM
	      ''}) //XB_WCONTEM

	aAdd(aSXB,{	"PLSLOC",; //XB_ALIAS
	      '1',; //XB_TIPO
	      '01',; //XB_SEQ
	      'DB',; //XB_COLUNA
	      'Locais Digitacao PEG',; //XB_DESCRI
	      'Locais Digitacao PEG',; //XB_DESCSPA
	      'Locais Digitacao PEG',; //XB_DESCENG
	      'BCG',; //XB_CONTEM
	      ''}) //XB_WCONTEM
	
	aAdd(aSXB,{	"PLSLOC",; //XB_ALIAS
	      '2',; //XB_TIPO
	      '01',; //XB_SEQ
	      '01',; //XB_COLUNA
	      'Local',; //XB_DESCRI
	      'Local',; //XB_DESCSPA
	      'Local',; //XB_DESCENG
	      '',; //XB_CONTEM
	      ''}) //XB_WCONTEM

	aAdd(aSXB,{	"PLSLOC",; //XB_ALIAS
	      '4',; //XB_TIPO
	      '01',; //XB_SEQ
	      '01',; //XB_COLUNA
	      "Codigo do Local",; //XB_DESCRI
	      "Codigo do Local",; //XB_DESCSPA
	      "Codigo do Local",; //XB_DESCENG
	      'BCG->BCG_CODLDP',; //XB_CONTEM
	      ''}) //XB_WCONTEM

	aAdd(aSXB,{	"PLSLOC",; //XB_ALIAS
	      '4',; //XB_TIPO
	      '01',; //XB_SEQ
	      '02',; //XB_COLUNA
	      "Descricao do local",; //XB_DESCRI
	      "Descricao do local",; //XB_DESCSPA
	      "Descricao do local",; //XB_DESCENG
	      'BCG->BCG_DESCRI',; //XB_CONTEM
	      ''}) //XB_WCONTEM

	aAdd(aSXB,{	"PLSLOC",; //XB_ALIAS
	      '5',; //XB_TIPO
	      '01',; //XB_SEQ
	      '',; //XB_COLUNA
	      ' ',; //XB_DESCRI
	      ' ',; //XB_DESCSPA
	      ' ',; //XB_DESCENG
	      'BCG->BCG_CODLDP',; //XB_CONTEM
	      ''}) //XB_WCONTEM

	aAdd(aSXB,{	"PLSLOC",; //XB_ALIAS
	      '6',; //XB_TIPO
	      '01',; //XB_SEQ
	      '',; //XB_COLUNA
	      ' ',; //XB_DESCRI
	      ' ',; //XB_DESCSPA
	      ' ',; //XB_DESCENG
	      'BCG->BCG_CODOPE == PlsIntPad()',; //XB_CONTEM
	      ''}) //XB_WCONTEM

	      	      	      	      	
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
	IncProc(STR0104) //"Atualizando consultas padroes..."
Next i
       
cTexto := STR0105+CHR(13)+CHR(10)+cTexto+CHR(13)+CHR(10)         //"Foram alteradas/criadas as seguintes consultas: "

Return(cTexto)

Return
