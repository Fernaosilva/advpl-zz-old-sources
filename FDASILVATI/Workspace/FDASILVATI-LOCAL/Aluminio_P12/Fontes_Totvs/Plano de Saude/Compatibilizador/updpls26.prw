#INCLUDE "UPDPLS26.ch"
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
    
   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Atualiza SXA                                                               |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If MsgYesNo (STR0045) //"Popular tabela BLR - Faixas Etarias Plano Familiar?"
	    IncProc (STR0046) //"Populando tabela de Tipo de Lançamento..."
    	cTexto += Replicate("-",120) + CHR(13) + CHR(10)
	    cTexto += STR0047 //"Realizada carga de dados na tabela BLR - Faixas Etarias Plano Familiar." + CHR(13) + CHR(10)
    	cTexto += " " + CHR(13) + CHR(10)
		UPDBLR()
	Endif   
    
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
±±³Fun‡ao    ³ UPDPLS09  ³ Autor ³ Daher                 ³ Data ³ 02.12.06 ³±±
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

User Function UPDPLS26()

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
Private cCompat   := "UPDPLS26"
Private cBops     := "00000023587/2010"
Private cRef      :=  STR0015 //"Desconto por Faixa de Producao" 
Set Dele On      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0016) //"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,STR0017) //"e demais ajustes referente a FNC abaixo:"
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
// BY6 - Rda x Valor Producao x Desc
SX3->(dbSetOrder(1))  
SX3->(MsSeek("BY6"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BY6"
	cSeq := Soma1(SX3->X3_ORDEM)
EndIf             

aAdd(aSX3,{	"BY6",; //X3_ARQUIVO
		      cSeq,; //X3_ORDEM
		      'BY6_VIGINI',; //X3_CAMPO
		      'D',; //X3_TIPO
		      8,; //X3_TAMANHO
		      0,; //X3_DECIMAL
		      STR0028,; //X3_TITULO //"Vig. Inicial"
		      STR0028,; //X3_TITSPA //"Vig. Inicial"
		      STR0028,; //X3_TITENG //"Vig. Inicial"
		      STR0029,; //X3_DESCRIC //"Data de inicio da Vigência"
		      STR0029,; //X3_DESCSPA //"Data de inicio da Vigência"
		      STR0029,; //X3_DESCENG //"Data de inicio da Vigência"
		      '@D'	,; //X3_PICTURE
		      'PlsVigBY6()'	,; //X3_VALID
		      X3_USADO,; //X3_USADO
		      '',; //X3_RELACAO
		      '',; //X3_F3
		      0,; //X3_NIVEL
		      'þA',; //X3_RESERV
		      '',; //X3_CHECK
		      '',; //X3_TRIGGER
		      '',; //X3_PROPRI
		      'S',; //X3_BROWSE
		      'A',; //X3_VISUAL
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
			  'S',;	// X3_PYME
			  '',;	// X3_CONDSQL
			  '',;	// X3_CHKSQL
			  'N',;	// X3_IDXSRV
			  'N',;	// X3_ORTOGRA
			  'N',;	// X3_IDXFLD
			  '',;	//X3_TELA
		      STR0030,; //"Informar a data de inicio da vigência."
		      ''})
		          
cSeq := Soma1(cSeq)

aAdd(aSX3,{	"BY6",; //X3_ARQUIVO
		      cSeq,; //X3_ORDEM
		      'BY6_VIGFIN',; //X3_CAMPO
		      'D',; //X3_TIPO
		      8,; //X3_TAMANHO
		      0,; //X3_DECIMAL
		      STR0031,; //X3_TITULO //"Vig. Final"
		      STR0031,; //X3_TITSPA //"Vig. Final"
		      STR0031,; //X3_TITENG  //"Vig. Final"
		      STR0032,; //X3_DESCRIC //"Data Final da Vigência"
		      STR0032,; //X3_DESCSPA //"Data Final da Vigência"
		      STR0032,; //X3_DESCENG //"Data Final da Vigência"
		      '@D'	,; //X3_PICTURE
		      'PlsVigBY6()'	,; //X3_VALID
		      X3_USADO,; //X3_USADO
		      '',; //X3_RELACAO
		      '',; //X3_F3
		      0,; //X3_NIVEL
		      'þA',; //X3_RESERV
		      '',; //X3_CHECK
		      '',; //X3_TRIGGER
		      '',; //X3_PROPRI
		      'S',; //X3_BROWSE
		      'A',; //X3_VISUAL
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
			  'S',;	// X3_PYME
			  '',;	// X3_CONDSQL
			  '',;	// X3_CHKSQL
			  'N',;	// X3_IDXSRV
			  'N',;	// X3_ORTOGRA
			  'N',;	// X3_IDXFLD
			  '',;	//X3_TELA
		      STR0033,; //"Informar a data final da vigência."
		      ''})
		      
// BRL - Faixas Etarias Plano Familiar 
SX3->(dbSetOrder(1))  
SX3->(MsSeek("BLR"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BLR"
	cSeq := Soma1(SX3->X3_ORDEM)
EndIf             

aAdd(aSX3,{	"BLR",; //X3_ARQUIVO
		      cSeq,; //X3_ORDEM
		      'BLR_DESPRO',; //X3_CAMPO
		      'C',; //X3_TIPO
		      1,; //X3_TAMANHO
		      0,; //X3_DECIMAL
		      STR0048,; //X3_TITULO //"Desc. Prod?"
		      STR0048,; //X3_TITSPA
		      STR0048,; //X3_TITENG
		      STR0049,; //X3_DESCRIC //"Desconto por Producao?   "
		      STR0049,; //X3_DESCSPA
		      STR0049,; //X3_DESCENG
		      '@!'	,; //X3_PICTURE
		      ''	,; //X3_VALID
		      X3_USADO,; //X3_USADO
		      "'0'",; //X3_RELACAO
		      '',; //X3_F3
		      0,; //X3_NIVEL
		      'þA',; //X3_RESERV
		      '',; //X3_CHECK
		      '',; //X3_TRIGGER
		      '',; //X3_PROPRI
		      'S',; //X3_BROWSE
		      'A',; //X3_VISUAL
		      'R',; //X3_CONTEXT
		      '',; //X3_OBRIGAT
		      '',; //X3_VLDUSER
		      '0=Nao;1=Sim',; //X3_CBOX
		      '0=Nao;1=Sim',; //X3_CBOXSPA
		      '0=Nao;1=Sim',; //X3_CBOXENG
		      '',; //X3_PICTVAR
		      '',; //X3_WHEN
		      '',; //X3_INIBRW
		      '',; //X3_GRPSXG
		      '',; //X3_FOLDER
			  'S',;	// X3_PYME
			  '',;	// X3_CONDSQL
			  '',;	// X3_CHKSQL
			  'N',;	// X3_IDXSRV
			  'N',;	// X3_ORTOGRA
			  'N',;	// X3_IDXFLD
			  '',;	//X3_TELA
		      STR0050,; //"Informar se deve considerar o Desconto por Produção."
		      ''})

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
		IncProc(STR0034) //"Atualizando Dicionário de Dados..."
	EndIf
next i

If lSX3
	cTexto := STR0035+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) //"Foram alteradas as estruturas das seguintes tabelas : "
	cTexto += STR0036+ CHR(13)+CHR(10)+cCampos+CHR(13)+CHR(10) //"Sendo criados/alterados os seguintes campos: "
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
	Aviso( STR0006, STR0037, { STR0038 }, 2 ) //"Atenção !"###"Não foi possível a abertura da tabela de empresas de forma exclusiva !"###"Ok"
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
Local cTitulo  := STR0039 //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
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
		Aviso( cTitulo, STR0040, {STR0038} ) //"Nao existe bancos a consultar"###"Ok"
		Return
	Endif
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
	
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
	" ", "Recno", STR0041,STR0042,STR0043 ; //"Cod Empresa"###"Cod Filial"###"Empresa /Filial"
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
	
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT STR0044 SIZE 60,007 PIXEL OF oDlg ; //"Marca/Desmarca"
	ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
	
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER
Endif

Return   

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ UPDBLR	ºAutor  ³Andreia J da Silva  ³ Data ³ 26/03/08    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Inclusao de Registros na tabela BJ2                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ UCM                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function UPDBLR()
Local aBLR := {}

PLSSQLEXEC("DELETE FROM "+RetSqlName("BLR")+" WHERE ( BLR_CODLAN = '01' OR BLR_CODLAN = '02' OR BLR_CODLAN = '03' OR BLR_CODLAN = '04' OR BLR_CODLAN = '05' OR BLR_CODLAN = '06' OR BLR_CODLAN = '07' OR BLR_CODLAN = '70' OR BLR_CODLAN = '79' OR BLR_CODLAN = '80' OR BLR_CODLAN = '81' OR BLR_CODLAN = '82' OR BLR_CODLAN = '83' OR BLR_CODLAN = '84' OR BLR_CODLAN = '85' OR BLR_CODLAN = '86' OR BLR_CODLAN = '87' OR BLR_CODLAN = '88' OR BLR_CODLAN = '89' OR BLR_CODLAN = '90' OR BLR_CODLAN = '91' OR BLR_CODLAN = '92' OR BLR_CODLAN = '93' OR BLR_CODLAN = '94' OR BLR_CODLAN = '95' OR BLR_CODLAN = '96' OR BLR_CODLAN = '97' OR BLR_CODLAN = '98' OR BLR_CODLAN = '99' )")

Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","01"},{"BLR_DESCRI",STR0051},{"BLR_SEQUEN","001"},{"BLR_DEBCRE","2"},{"BLR_VERBA","   "},{"BLR_IMG","S4WB005N            "},{"BLR_CONTAB","0"},{"BLR_USO","3"},{"BLR_DIRF"," "}}) //"Producao Medica                                   "
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","02"},{"BLR_DESCRI",STR0052},{"BLR_SEQUEN","002"},{"BLR_DEBCRE","1"},{"BLR_VERBA","   "},{"BLR_IMG","S4WB005N            "},{"BLR_CONTAB","0"},{"BLR_USO","3"},{"BLR_DIRF"," "}}) //"Debitos mensais fixos                             "
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","03"},{"BLR_DESCRI",STR0053},{"BLR_SEQUEN","003"},{"BLR_DEBCRE","2"},{"BLR_VERBA","   "},{"BLR_IMG","S4WB005N            "},{"BLR_CONTAB","0"},{"BLR_USO","3"},{"BLR_DIRF"," "}}) //"Creditos mensais fixos                            "
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","04"},{"BLR_DESCRI",STR0054},{"BLR_SEQUEN","004"},{"BLR_DEBCRE","2"},{"BLR_VERBA","   "},{"BLR_IMG","S4WB005N            "},{"BLR_CONTAB","0"},{"BLR_USO","3"},{"BLR_DIRF"," "}}) //"Creditos variaveis                                "
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","05"},{"BLR_DESCRI",STR0055},{"BLR_SEQUEN","005"},{"BLR_DEBCRE","1"},{"BLR_VERBA","   "},{"BLR_IMG","S4WB005N            "},{"BLR_CONTAB","0"},{"BLR_USO","3"},{"BLR_DIRF"," "}}) //"Debitos variaveis                                 "
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","06"},{"BLR_DESCRI",STR0056},{"BLR_SEQUEN","006"},{"BLR_DEBCRE","2"},{"BLR_VERBA","   "},{"BLR_IMG","SALARIOS            "},{"BLR_CONTAB","0"},{"BLR_USO","3"},{"BLR_DIRF"," "}}) //"Apontamentos Producao                             "###"SALARIOS            "
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","07"},{"BLR_DESCRI",STR0057},{"BLR_SEQUEN","007"},{"BLR_DEBCRE","1"},{"BLR_VERBA","   "},{"BLR_IMG","S4WB005N            "},{"BLR_CONTAB","0"},{"BLR_USO","3"},{"BLR_DIRF"," "}}) //"Faixa de Desconto"
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","70"},{"BLR_DESCRI",STR0058},{"BLR_SEQUEN","970"},{"BLR_DEBCRE","3"},{"BLR_VERBA","   "},{"BLR_IMG","DEPEDENTES          "},{"BLR_CONTAB","0"},{"BLR_USO","1"},{"BLR_DIRF"," "}}) //"Sal Contrib INSS Out Empresas                     "###"DEPEDENTES          "
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","79"},{"BLR_DESCRI",STR0059},{"BLR_SEQUEN","979"},{"BLR_DEBCRE","1"},{"BLR_VERBA","   "},{"BLR_IMG","DEPEDENTES          "},{"BLR_CONTAB","0"},{"BLR_USO","3"},{"BLR_DIRF"," "}}) //"Prov INSS PJ                                      "###"DEPEDENTES          "
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","80"},{"BLR_DESCRI",STR0060},{"BLR_SEQUEN","980"},{"BLR_DEBCRE","1"},{"BLR_VERBA","   "},{"BLR_IMG","DEPEDENTES          "},{"BLR_CONTAB","0"},{"BLR_USO","3"},{"BLR_DIRF"," "}}) //"Prov INSS PF                                      "###"DEPEDENTES          "
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","81"},{"BLR_DESCRI",STR0061},{"BLR_SEQUEN","981"},{"BLR_DEBCRE","2"},{"BLR_VERBA","   "},{"BLR_IMG","DEPEDENTES          "},{"BLR_CONTAB","0"},{"BLR_USO","3"},{"BLR_DIRF"," "}}) //"Cred Prov INSS                                    "###"DEPEDENTES          "
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","82"},{"BLR_DESCRI",STR0062},{"BLR_SEQUEN","982"},{"BLR_DEBCRE","3"},{"BLR_VERBA","   "},{"BLR_IMG","DEPEDENTES          "},{"BLR_CONTAB","0"},{"BLR_USO","3"},{"BLR_DIRF"," "}}) //"Valor Base INSS                                   "###"DEPEDENTES          "
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","83"},{"BLR_DESCRI",STR0063},{"BLR_SEQUEN","983"},{"BLR_DEBCRE","1"},{"BLR_VERBA","   "},{"BLR_IMG","RESPONSA            "},{"BLR_CONTAB","0"},{"BLR_USO","3"},{"BLR_DIRF"," "}}) //"Valor INSS                                        "
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","84"},{"BLR_DESCRI",STR0064},{"BLR_SEQUEN","984"},{"BLR_DEBCRE","3"},{"BLR_VERBA","   "},{"BLR_IMG","DEPEDENTES          "},{"BLR_CONTAB","0"},{"BLR_USO","2"},{"BLR_DIRF"," "}}) //"Valor Base ISS                                    "###"DEPEDENTES          "
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","85"},{"BLR_DESCRI",STR0065},{"BLR_SEQUEN","985"},{"BLR_DEBCRE","1"},{"BLR_VERBA","   "},{"BLR_IMG","RESPONSA            "},{"BLR_CONTAB","0"},{"BLR_USO","2"},{"BLR_DIRF"," "}}) //"Valor ISS                                         "
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","86"},{"BLR_DESCRI",STR0066},{"BLR_SEQUEN","986"},{"BLR_DEBCRE","3"},{"BLR_VERBA","   "},{"BLR_IMG","DEPEDENTES          "},{"BLR_CONTAB","0"},{"BLR_USO","2"},{"BLR_DIRF"," "}}) //"Valor Base PIS                                    "###"DEPEDENTES          "
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","87"},{"BLR_DESCRI",STR0067},{"BLR_SEQUEN","987"},{"BLR_DEBCRE","1"},{"BLR_VERBA","   "},{"BLR_IMG","RESPONSA            "},{"BLR_CONTAB","0"},{"BLR_USO","2"},{"BLR_DIRF"," "}}) //"Valor PIS                                         "
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","88"},{"BLR_DESCRI",STR0068},{"BLR_SEQUEN","988"},{"BLR_DEBCRE","3"},{"BLR_VERBA","   "},{"BLR_IMG","DEPEDENTES          "},{"BLR_CONTAB","0"},{"BLR_USO","2"},{"BLR_DIRF"," "}}) //"Valor Base COFINS                                 "###"DEPEDENTES          "
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","89"},{"BLR_DESCRI",STR0069},{"BLR_SEQUEN","989"},{"BLR_DEBCRE","1"},{"BLR_VERBA","   "},{"BLR_IMG","RESPONSA            "},{"BLR_CONTAB","0"},{"BLR_USO","2"},{"BLR_DIRF"," "}}) //"Valor COFINS                                      "
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","90"},{"BLR_DESCRI",STR0070},{"BLR_SEQUEN","990"},{"BLR_DEBCRE","3"},{"BLR_VERBA","   "},{"BLR_IMG","DEPEDENTES          "},{"BLR_CONTAB","0"},{"BLR_USO","2"},{"BLR_DIRF"," "}}) //"Valor Base CSLL                                   "###"DEPEDENTES          "
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","91"},{"BLR_DESCRI",STR0071},{"BLR_SEQUEN","991"},{"BLR_DEBCRE","1"},{"BLR_VERBA","   "},{"BLR_IMG","RESPONSA            "},{"BLR_CONTAB","0"},{"BLR_USO","2"},{"BLR_DIRF"," "}}) //"Valor CSLL                                        "
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","92"},{"BLR_DESCRI",STR0072},{"BLR_SEQUEN","992"},{"BLR_DEBCRE","3"},{"BLR_VERBA","   "},{"BLR_IMG","DEPEDENTES          "},{"BLR_CONTAB","0"},{"BLR_USO","1"},{"BLR_DIRF"," "}}) //"Valor Base INSS PF                                "
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","93"},{"BLR_DESCRI",STR0073},{"BLR_SEQUEN","993"},{"BLR_DEBCRE","1"},{"BLR_VERBA","   "},{"BLR_IMG","RESPONSA            "},{"BLR_CONTAB","0"},{"BLR_USO","1"},{"BLR_DIRF"," "}}) //"Valor INSS PF                                     "
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","94"},{"BLR_DESCRI",STR0074},{"BLR_SEQUEN","994"},{"BLR_DEBCRE","3"},{"BLR_VERBA","   "},{"BLR_IMG","DEPEDENTES          "},{"BLR_CONTAB","0"},{"BLR_USO","1"},{"BLR_DIRF"," "}}) //"Valor Base INSS PJ                                "###"DEPEDENTES          "
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","95"},{"BLR_DESCRI",STR0075},{"BLR_SEQUEN","995"},{"BLR_DEBCRE","1"},{"BLR_VERBA","   "},{"BLR_IMG","RESPONSA            "},{"BLR_CONTAB","0"},{"BLR_USO","1"},{"BLR_DIRF"," "}}) //"Valor INSS PJ                                     "
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","96"},{"BLR_DESCRI",STR0076},{"BLR_SEQUEN","996"},{"BLR_DEBCRE","3"},{"BLR_VERBA","   "},{"BLR_IMG","DEPEDENTES          "},{"BLR_CONTAB","0"},{"BLR_USO","1"},{"BLR_DIRF"," "}}) //"Valor Base INSS PJ Filantropicas                  "
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","97"},{"BLR_DESCRI",STR0077},{"BLR_SEQUEN","997"},{"BLR_DEBCRE","1"},{"BLR_VERBA","   "},{"BLR_IMG","RESPONSA            "},{"BLR_CONTAB","0"},{"BLR_USO","1"},{"BLR_DIRF"," "}}) //"Valor INSS PJ Filantropicas                       "
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","98"},{"BLR_DESCRI",STR0078},{"BLR_SEQUEN","998"},{"BLR_DEBCRE","3"},{"BLR_VERBA","   "},{"BLR_IMG","DEPEDENTES          "},{"BLR_CONTAB","0"},{"BLR_USO","3"},{"BLR_DIRF"," "}}) //"Valor Base Imposto de Renda                       "###"DEPEDENTES          "
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","99"},{"BLR_DESCRI",STR0079},{"BLR_SEQUEN","999"},{"BLR_DEBCRE","1"},{"BLR_VERBA","   "},{"BLR_IMG","RESPONSA            "},{"BLR_CONTAB","0"},{"BLR_USO","3"},{"BLR_DIRF"," "}}) //"Imposto de Renda                                  "

Processa({|lEnd| PLSLoadAlias("BLR",aBLR,PlsIntPad())},STR0025,STR0080,.F.) //"Processando "###"Aguarde"
                
Return()         

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSLoadAlias³ Autor ³ Geraldo Felix Jr.   ³ Data ³24.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de carga de base padrao PLS                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PlsLoad                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PLS                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PlsLoadAlias(cAlias,aTrab)
Local nY
Local nX

dbSelectArea("SX2")
dbSeek(cAlias)

dbSelectArea(cAlias)    
(cAlias)->( dbSetorder(01) )                      

ProcRegua(Len(aTrab))

For nX := 1 to Len(aTrab)
	RecLock(cAlias,.T.)
		IncProc(STR0081+Alltrim(X2Nome(cAlias))) //"Populando tabela..."
		For nY := 1 to Len(aTrab[nX])
			FieldPut(FieldPos(aTrab[nX][nY][1]),aTrab[nX][nY][2])
		Next nY
	MsUnlock()
Next nX

Return 