#INCLUDE "updpls68.ch"

#DEFINE X3_NAOUSADO '€€€€€€€€€€€€€€€'
#DEFINE X3_USADO '€€€€€€€€€€€€€€ '
#DEFINE X3_RESERV '€€'
#DEFINE X3_OBRIGAT 'ƒ€'
#DEFINE X3_NAOOBRIGAT 'şÀ'
#include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLS03()³ Autor ³ Daher                 ³ Data ³ 02.12.06 ³±±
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

User Function UPDPLS03()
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
Private cCadastro := STR0017	//"Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "UPDPLS03"
Private cBops     := "00000014231/2010"
Private cRef      := STR0116  	//"Cadastramento Sinistralidade"
Set Dele On      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0018) 		 //"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,STR0019) 		 //"e demais ajustes referentes ao bops abaixo:" //"e demais ajustes referente a fnc abaixo:"
aadd(aSays,STR0020 + cBops) //"   FNC: "
aadd(aSays,STR0021 + cRef)  //"   Referência: "
aadd(aSays," ")
aadd(aSays,STR0022)			//"Atenção: efetuar backup dos dicionários e do banco de dados previamente "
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
	If  Aviso(STR0023, STR0024, {STR0025,STR0026}) == 1 //######### //"Compatibilizador"###"Deseja confirmar o processamento do compatibilizador ?"###"Sim"###"Não"
        Processa({|| UpdEmp(aRecnoSM0,lOpen)},STR0027,STR0028,.F.) //### //"Processando"###"Aguarde, processando preparação dos arquivos"
        Final(STR0029)//"Processamento concluído com sucesso !"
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
Static Function plsproc(lEnd,aRecnoSM0,lOpen)
Local cTexto    := ''
Local cFile     := ""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local lSel      := .T.
Local cCodigo:= ""
	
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
		cTexto += STR0003 + aRecnoSM0[nI][2]//"Grupo Empresa: "

		ProcRegua(8)

		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()
		cTexto += PLSAtuSIX()
		
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()
		cTexto += PLSAtuSX2()
			
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()
		cTexto += PLSAtuSX3()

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
±±³Fun‡…o    ³PlsAtuSX3 ³ Autor ³ Daher      ³ Data ³ 02/12/06 ³		  ³±±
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
Local cTexto         := STR0030 + CHR(13) + CHR(10) + " " + CHR(13) + CHR(10)           //"SX3 - Dicionário de Campos"
Local cAlias         := ""
Local cSeqBD7		 := "00"
Local cSeqB0M 		 := "00"
Local cSeqBX9		 := "00"
Local aEstrut := { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL",;
                   "X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,"X3_DESCRIC","X3_DESCSPA","X3_DESCENG",;
                   "X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
                   "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,;
                   "X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG",;
                   "X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME",;
                   "X3_HELP"}
      

SX3->(dbSetOrder(1))  
SX3->(MsSeek("BD7"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BD7"
	cSeqBD7 := Soma1(SX3->X3_ORDEM)
EndIf             


cSeqBD7 := Soma1(cSeqBD7)
aAdd(aSX3,{	"BD7",; //X3_ARQUIVO
      cSeqBD7,; //X3_ORDEM
      'BD7_CONEMP',; //X3_CAMPO
      'C',; //X3_TIPO
      12,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0031,; //X3_TITULO  //STR0031
      STR0031,; //X3_TITSPA 
      STR0031,; //X3_TITENG 
      STR0032,; //X3_DESCRIC  //"Código Contrato"
      STR0032,; //X3_DESCSPA 
      STR0032,; //X3_DESCENG 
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
      '',; //X3_FOLDER
      ' ',;
      STR0033}) //X3_PYME     //'Indica o codigo do contrato.'

cSeqBD7 := Soma1(cSeqBD7)
aAdd(aSX3,{	"BD7",; //X3_ARQUIVO
      cSeqBD7,; //X3_ORDEM
      'BD7_VERCON',; //X3_CAMPO
      'C',; //X3_TIPO
      3,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0034,; //X3_TITULO  //"Ver.Contrato"
      STR0034,; //X3_TITSPA 
      STR0034,; //X3_TITENG 
      STR0035,; //X3_DESCRIC  //"Versao Contrato"
      STR0035,; //X3_DESCSPA 
      STR0035,; //X3_DESCENG 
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
      '',; //X3_FOLDER
      ' ',;
      STR0036}) //X3_PYME     //'Indica a versao do contrato.'

cSeqBD7 := Soma1(cSeqBD7)
aAdd(aSX3,{	"BD7",; //X3_ARQUIVO
      cSeqBD7,; //X3_ORDEM
      'BD7_SUBCON',; //X3_CAMPO
      'C',; //X3_TIPO
      9,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0037,; //X3_TITULO  //"Cod.Sub.Con."
      STR0037,; //X3_TITSPA 
      STR0037,; //X3_TITENG 
      STR0038,; //X3_DESCRIC  //"Codigo subcontrato"
      STR0038,; //X3_DESCSPA 
      STR0038,; //X3_DESCENG 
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
      '',; //X3_FOLDER
      ' ',;
      STR0039}) //X3_PYME     //'Indica o codigo do subcontrato.'

cSeqBD7 := Soma1(cSeqBD7)
aAdd(aSX3,{	"BD7",; //X3_ARQUIVO
      cSeqBD7,; //X3_ORDEM
      'BD7_VERSUB',; //X3_CAMPO
      'C',; //X3_TIPO
      3,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0040,; //X3_TITULO  //"Ver.Sub.Con."
      STR0040,; //X3_TITSPA 
      STR0040,; //X3_TITENG 
      STR0041,; //X3_DESCRIC  //"Versao sub contrato"
      STR0041,; //X3_DESCSPA 
      STR0041,; //X3_DESCENG 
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
      '',; //X3_FOLDER
      ' ',;
      STR0054}) //X3_PYME     //'Indica o codigo do subcontrato.'


      
cSeqB0M := Soma1(cSeqB0M)
aAdd(aSX3,{	"B0M",; //X3_ARQUIVO
      cSeqB0M,; //X3_ORDEM
      'B0M_FILIAL',; //X3_CAMPO
      'C',; //X3_TIPO
      FWSizeFilial(),; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0042,; //X3_TITULO  //"Filial"
      STR0042,; //X3_TITSPA 
      STR0042,; //X3_TITENG 
      STR0042,; //X3_DESCRIC 
      STR0042,; //X3_DESCSPA 
      STR0042,; //X3_DESCENG 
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
      '033',; //X3_GRPSXG
      '',; //X3_FOLDER
      ' ',;
      STR0043}) //X3_PYME     //'Indica o codigo da Filial'
       
      
cSeqB0M := Soma1(cSeqB0M)
aAdd(aSX3,{	"B0M",; //X3_ARQUIVO
      cSeqB0M,; //X3_ORDEM
      'B0M_CODINT',; //X3_CAMPO
      'C',; //X3_TIPO
      4,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0044,; //X3_TITULO  //"Operadora"
      STR0044,; //X3_TITSPA 
      STR0044,; //X3_TITENG 
      STR0044,; //X3_DESCRIC 
      STR0044,; //X3_DESCSPA 
      STR0044,; //X3_DESCENG 
      '@!',; //X3_PICTURE
      '',; //X3_VALID
      X3_USADO,; //X3_USADO
      '',; //X3_RELACAO
      'B89PLS',; //X3_F3
      0,; //X3_NIVEL
      X3_OBRIGAT,; //X3_RESERV
      '',; //X3_CHECK
      '',; //X3_TRIGGER
      'S',; //X3_PROPRI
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
      ' ',;
      STR0045}) //X3_PYME     //'Indica o codigo da Operadora'

cSeqB0M := Soma1(cSeqB0M)
aAdd(aSX3,{	"B0M",; //X3_ARQUIVO
      cSeqB0M,; //X3_ORDEM
      'B0M_CODEMP',; //X3_CAMPO
      'C',; //X3_TIPO
      4,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0046,; //X3_TITULO  //"Grp.Empresa"
      STR0046,; //X3_TITSPA 
      STR0046,; //X3_TITENG 
      STR0046,; //X3_DESCRIC 
      STR0046,; //X3_DESCSPA 
      STR0046,; //X3_DESCENG 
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
      ' ',;
      STR0047}) //X3_PYME     //'Indica o codigo da Empresa'

cSeqB0M := Soma1(cSeqB0M)
aAdd(aSX3,{	"B0M",; //X3_ARQUIVO
      cSeqB0M,; //X3_ORDEM
      'B0M_CONEMP',; //X3_CAMPO
      'C',; //X3_TIPO
      12,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0048,; //X3_TITULO  //"Contrato"
      STR0048,; //X3_TITSPA 
      STR0048,; //X3_TITENG 
      STR0048,; //X3_DESCRIC 
      STR0048,; //X3_DESCSPA 
      STR0048,; //X3_DESCENG 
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
      ' ',;
      STR0049}) //X3_PYME     //'Indica o codigo do Contrato'

cSeqB0M := Soma1(cSeqB0M)
aAdd(aSX3,{	"B0M",; //X3_ARQUIVO
      cSeqB0M,; //X3_ORDEM
      'B0M_VERCON',; //X3_CAMPO
      'C',; //X3_TIPO
      3,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0034,; //X3_TITULO  //"Ver.Contrato"
      STR0034,; //X3_TITSPA 
      STR0034,; //X3_TITENG 
      STR0034,; //X3_DESCRIC 
      STR0034,; //X3_DESCSPA 
      STR0034,; //X3_DESCENG 
      '@!',; //X3_PICTURE
      '',; //X3_VALID
      X3_USADO,; //X3_USADO
      "'001'",; //X3_RELACAO
      '',; //X3_F3
      0,; //X3_NIVEL
      X3_RESERV,; //X3_RESERV
      '',; //X3_CHECK
      '',; //X3_TRIGGER
      'S',; //X3_PROPRI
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
      ' ',;
      STR0050}) //X3_PYME     //'Indica o codigo da versao do Contrato'

cSeqB0M := Soma1(cSeqB0M)
aAdd(aSX3,{	"B0M",; //X3_ARQUIVO
      cSeqB0M,; //X3_ORDEM
      'B0M_SUBCON',; //X3_CAMPO
      'C',; //X3_TIPO
      9,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0051,; //X3_TITULO  //"SubContrato"
      STR0051,; //X3_TITSPA 
      STR0051,; //X3_TITENG 
      STR0051,; //X3_DESCRIC 
      STR0051,; //X3_DESCSPA 
      STR0051,; //X3_DESCENG 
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
      ' ',;
      STR0052}) //X3_PYME     //'Indica o codigo do SubContrato'

cSeqB0M := Soma1(cSeqB0M)
aAdd(aSX3,{	"B0M",; //X3_ARQUIVO
      cSeqB0M,; //X3_ORDEM
      'B0M_VERSUB',; //X3_CAMPO
      'C',; //X3_TIPO
      3,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0053,; //X3_TITULO  //"Ver.Sub.Cont"
      STR0053,; //X3_TITSPA 
      STR0053,; //X3_TITENG 
      STR0053,; //X3_DESCRIC 
      STR0053,; //X3_DESCSPA 
      STR0053,; //X3_DESCENG 
      '@!',; //X3_PICTURE
      '',; //X3_VALID
      X3_USADO,; //X3_USADO
      "'001'",; //X3_RELACAO
      '',; //X3_F3
      0,; //X3_NIVEL
      X3_RESERV,; //X3_RESERV
      '',; //X3_CHECK
      '',; //X3_TRIGGER
      'S',; //X3_PROPRI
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
      ' ',;
      STR0054}) //X3_PYME     //'Indica o codigo da versao do subcontrato'

cSeqB0M := Soma1(cSeqB0M)
aAdd(aSX3,{	"B0M",; //X3_ARQUIVO
      cSeqB0M,; //X3_ORDEM
      'B0M_MATRIC',; //X3_CAMPO
      'C',; //X3_TIPO
      6,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0055,; //X3_TITULO  //"Matricula"
      STR0055,; //X3_TITSPA 
      STR0055,; //X3_TITENG 
      STR0055,; //X3_DESCRIC 
      STR0055,; //X3_DESCSPA 
      STR0055,; //X3_DESCENG 
      '@!',; //X3_PICTURE
      '',; //X3_VALID
      X3_USADO,; //X3_USADO
      "",; //X3_RELACAO
      '',; //X3_F3
      0,; //X3_NIVEL
      X3_RESERV,; //X3_RESERV
      '',; //X3_CHECK
      '',; //X3_TRIGGER
      'S',; //X3_PROPRI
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
      ' ',;
      STR0056}) //X3_PYME     //'Indica o codigo da matricula'

cSeqB0M := Soma1(cSeqB0M)
aAdd(aSX3,{	"B0M",; //X3_ARQUIVO
      cSeqB0M,; //X3_ORDEM
      'B0M_TIPREG',; //X3_CAMPO
      'C',; //X3_TIPO
      2,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0057,; //X3_TITULO  //"Tp.Registro"
      STR0057,; //X3_TITSPA 
      STR0057,; //X3_TITENG 
      STR0057,; //X3_DESCRIC 
      STR0057,; //X3_DESCSPA 
      STR0057,; //X3_DESCENG 
      '@!',; //X3_PICTURE
      '',; //X3_VALID
      X3_USADO,; //X3_USADO
      "",; //X3_RELACAO
      '',; //X3_F3
      0,; //X3_NIVEL
      X3_RESERV,; //X3_RESERV
      '',; //X3_CHECK
      '',; //X3_TRIGGER
      'S',; //X3_PROPRI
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
      ' ',;
      STR0058}) //X3_PYME     //'Indica o codigo do tipo de registro'

cSeqB0M := Soma1(cSeqB0M)
aAdd(aSX3,{	"B0M",; //X3_ARQUIVO
      cSeqB0M,; //X3_ORDEM
      'B0M_SININI',; //X3_CAMPO
      'N',; //X3_TIPO
      17,; //X3_TAMANHO
      2,; //X3_DECIMAL
      STR0059,; //X3_TITULO  //"%Sin.Ini."
      STR0059,; //X3_TITSPA 
      STR0059,; //X3_TITENG 
      STR0060,; //X3_DESCRIC  //"% Sinistralidade Inicial"
      STR0060,; //X3_DESCSPA 
      STR0060,; //X3_DESCENG 
      '@E 999,999,999.99',; //X3_PICTURE
      '',; //X3_VALID
      X3_USADO,; //X3_USADO
      '',; //X3_RELACAO
      '',; //X3_F3
      0,; //X3_NIVEL
      X3_OBRIGAT,; //X3_RESERV
      '',; //X3_CHECK
      '',; //X3_TRIGGER
      'S',; //X3_PROPRI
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
      ' ',;
      STR0061}) //X3_PYME     //'Indica o % da sinistralidade incial'


cSeqB0M := Soma1(cSeqB0M)
aAdd(aSX3,{	"B0M",; //X3_ARQUIVO
      cSeqB0M,; //X3_ORDEM
      'B0M_SINFIN',; //X3_CAMPO
      'N',; //X3_TIPO
      17,; //X3_TAMANHO
      2,; //X3_DECIMAL
      STR0062,; //X3_TITULO  //"%Sin.Fin."
      STR0062,; //X3_TITSPA 
      STR0062,; //X3_TITENG 
      STR0063,; //X3_DESCRIC  //"% Sinistralidade Final"
      STR0063,; //X3_DESCSPA 
      STR0063,; //X3_DESCENG 
      '@E 999,999,999.99',; //X3_PICTURE
      '',; //X3_VALID
      X3_USADO,; //X3_USADO
      '',; //X3_RELACAO
      '',; //X3_F3
      0,; //X3_NIVEL
      X3_OBRIGAT,; //X3_RESERV
      '',; //X3_CHECK
      '',; //X3_TRIGGER
      'S',; //X3_PROPRI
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
      ' ',;
      STR0064}) //X3_PYME     //'Indica o % da sinistralidade final'

cSeqBX9 := Soma1(cSeqBX9)
aAdd(aSX3,{	"BX9",; //X3_ARQUIVO
      cSeqBX9,; //X3_ORDEM
      'BX9_SEQUEN',; //X3_CAMPO
      'C',; //X3_TIPO
      10,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0065,; //X3_TITULO  //"Sequencial"
      STR0065,; //X3_TITSPA 
      STR0065,; //X3_TITENG 
      STR0065,; //X3_DESCRIC 
      STR0065,; //X3_DESCSPA 
      STR0065,; //X3_DESCENG 
      "@!",; //X3_PICTURE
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
      ' ',;
      STR0066}) //X3_PYME     //'Sequencial do arquivo.'

cSeqB0N := "00"
cSeqB0N := Soma1(cSeqB0N)
aAdd(aSX3,{	"B0N",; //X3_ARQUIVO
      cSeqB0N,; //X3_ORDEM
      'B0N_FILIAL',; //X3_CAMPO
      'C',; //X3_TIPO
      FWSizeFilial(),; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0042,; //X3_TITULO  //"Filial"
      STR0042,; //X3_TITSPA 
      STR0042,; //X3_TITENG 
      STR0042,; //X3_DESCRIC 
      STR0042,; //X3_DESCSPA 
      STR0042,; //X3_DESCENG 
      "@!",; //X3_PICTURE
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
      '033',; //X3_GRPSXG
      '',; //X3_FOLDER
      ' ',;
      STR0067}) //X3_PYME     //'Indica a filial do registro.'

cSeqB0N := Soma1(cSeqB0N)
aAdd(aSX3,{	"B0N",; //X3_ARQUIVO
      cSeqB0N,; //X3_ORDEM
      'B0N_SEQBX9',; //X3_CAMPO
      'C',; //X3_TIPO
      10,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0065,; //X3_TITULO  //"Sequencial"
      STR0065,; //X3_TITSPA 
      STR0065,; //X3_TITENG 
      STR0065,; //X3_DESCRIC 
      STR0065,; //X3_DESCSPA 
      STR0065,; //X3_DESCENG 
      "@!",; //X3_PICTURE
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
      ' ',;
      STR0068}) //X3_PYME     //'Indica o sequencial vinculado do registro.'

cSeqB0N := Soma1(cSeqB0N)
aAdd(aSX3,{	"B0N",; //X3_ARQUIVO
      cSeqB0N,; //X3_ORDEM
      'B0N_TIPO',; //X3_CAMPO
      'C',; //X3_TIPO
      1,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0069,; //X3_TITULO  //"Tipo"
      STR0069,; //X3_TITSPA 
      STR0069,; //X3_TITENG 
      STR0069,; //X3_DESCRIC 
      STR0069,; //X3_DESCSPA 
      STR0069,; //X3_DESCENG 
      "@!",; //X3_PICTURE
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
      'A',; //X3_VISUAL
      'R',; //X3_CONTEXT
      '',; //X3_OBRIGAT
      '',; //X3_VLDUSER
      STR0070,; //X3_CBOX //'1-Receita;2-Despesas'
      STR0070,; //X3_CBOXSPA
      STR0070,; //X3_CBOXENG
      '',; //X3_PICTVAR
      '',; //X3_WHEN
      '',; //X3_INIBRW
      '',; //X3_GRPSXG
      '',; //X3_FOLDER
      ' ',;
      STR0110}) //X3_PYME     //'Indica o tipo do registro.'

cSeqB0N := Soma1(cSeqB0N)
aAdd(aSX3,{	"B0N",; //X3_ARQUIVO
      cSeqB0N,; //X3_ORDEM
      'B0N_ALIJAN',; //X3_CAMPO
      'C',; //X3_TIPO
      3,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0071,; //X3_TITULO  //STR0071
      STR0071,; //X3_TITSPA 
      STR0071,; //X3_TITENG 
      STR0072,; //X3_DESCRIC  //"Alias Janeiro"
      STR0072,; //X3_DESCSPA 
      STR0072,; //X3_DESCENG 
      "@!",; //X3_PICTURE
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
      ' ',;
      STR0073}) //X3_PYME     //STR0073



cSeqB0N := Soma1(cSeqB0N)
aAdd(aSX3,{	"B0N",; //X3_ARQUIVO
      cSeqB0N,; //X3_ORDEM
      'B0N_ALIFEV',; //X3_CAMPO
      'C',; //X3_TIPO
      3,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0071,; //X3_TITULO 
      STR0071,; //X3_TITSPA 
      STR0071,; //X3_TITENG 
      STR0074,; //X3_DESCRIC  //"Alias Fevereiro"
      STR0074,; //X3_DESCSPA 
      STR0074,; //X3_DESCENG 
      "@!",; //X3_PICTURE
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
      ' ',;
      STR0073}) //X3_PYME    

cSeqB0N := Soma1(cSeqB0N)
aAdd(aSX3,{	"B0N",; //X3_ARQUIVO
      cSeqB0N,; //X3_ORDEM
      'B0N_ALIMAR',; //X3_CAMPO
      'C',; //X3_TIPO
      3,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0071,; //X3_TITULO 
      STR0071,; //X3_TITSPA 
      STR0071,; //X3_TITENG 
      STR0075,; //X3_DESCRIC  //"Alias Marco"
      STR0075,; //X3_DESCSPA 
      STR0075,; //X3_DESCENG 
      "@!",; //X3_PICTURE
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
      ' ',;
      STR0073}) //X3_PYME    

cSeqB0N := Soma1(cSeqB0N)
aAdd(aSX3,{	"B0N",; //X3_ARQUIVO
      cSeqB0N,; //X3_ORDEM
      'B0N_ALIABR',; //X3_CAMPO
      'C',; //X3_TIPO
      3,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0071,; //X3_TITULO 
      STR0071,; //X3_TITSPA 
      STR0071,; //X3_TITENG 
      STR0076,; //X3_DESCRIC  //"Alias Abril"
      STR0076,; //X3_DESCSPA 
      STR0076,; //X3_DESCENG 
      "@!",; //X3_PICTURE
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
      ' ',;
      STR0073}) //X3_PYME    

cSeqB0N := Soma1(cSeqB0N)
aAdd(aSX3,{	"B0N",; //X3_ARQUIVO
      cSeqB0N,; //X3_ORDEM
      'B0N_ALIMAI',; //X3_CAMPO
      'C',; //X3_TIPO
      3,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0071,; //X3_TITULO 
      STR0071,; //X3_TITSPA 
      STR0071,; //X3_TITENG 
      STR0077,; //X3_DESCRIC  //"Alias Maio"
      STR0077,; //X3_DESCSPA 
      STR0077,; //X3_DESCENG 
      "@!",; //X3_PICTURE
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
      ' ',;
      STR0073}) //X3_PYME    

cSeqB0N := Soma1(cSeqB0N)
aAdd(aSX3,{	"B0N",; //X3_ARQUIVO
      cSeqB0N,; //X3_ORDEM
      'B0N_ALIJUN',; //X3_CAMPO
      'C',; //X3_TIPO
      3,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0071,; //X3_TITULO 
      STR0071,; //X3_TITSPA 
      STR0071,; //X3_TITENG 
      STR0078,; //X3_DESCRIC  //"Alias Junho"
      STR0078,; //X3_DESCSPA 
      STR0078,; //X3_DESCENG 
      "@!",; //X3_PICTURE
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
      ' ',;
      STR0073}) //X3_PYME    

cSeqB0N := Soma1(cSeqB0N)
aAdd(aSX3,{	"B0N",; //X3_ARQUIVO
      cSeqB0N,; //X3_ORDEM
      'B0N_ALIJUL',; //X3_CAMPO
      'C',; //X3_TIPO
      3,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0071,; //X3_TITULO 
      STR0071,; //X3_TITSPA 
      STR0071,; //X3_TITENG 
      STR0079,; //X3_DESCRIC  //"Alias Julho"
      STR0079,; //X3_DESCSPA 
      STR0079,; //X3_DESCENG 
      "@!",; //X3_PICTURE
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
      ' ',;
      STR0073}) //X3_PYME    

cSeqB0N := Soma1(cSeqB0N)
aAdd(aSX3,{	"B0N",; //X3_ARQUIVO
      cSeqB0N,; //X3_ORDEM
      'B0N_ALIAGO',; //X3_CAMPO
      'C',; //X3_TIPO
      3,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0071,; //X3_TITULO 
      STR0071,; //X3_TITSPA 
      STR0071,; //X3_TITENG 
      STR0080,; //X3_DESCRIC  //"Alias Agosto"
      STR0080,; //X3_DESCSPA 
      STR0080,; //X3_DESCENG 
      "@!",; //X3_PICTURE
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
      ' ',;              
      STR0073}) //X3_PYME    

cSeqB0N := Soma1(cSeqB0N)
aAdd(aSX3,{	"B0N",; //X3_ARQUIVO
      cSeqB0N,; //X3_ORDEM
      'B0N_ALISET',; //X3_CAMPO
      'C',; //X3_TIPO
      3,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0071,; //X3_TITULO 
      STR0071,; //X3_TITSPA 
      STR0071,; //X3_TITENG 
      STR0081,; //X3_DESCRIC  //"Alias Setembro"
      STR0081,; //X3_DESCSPA 
      STR0081,; //X3_DESCENG 
      "@!",; //X3_PICTURE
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
      ' ',;
      STR0073}) //X3_PYME    

cSeqB0N := Soma1(cSeqB0N)
aAdd(aSX3,{	"B0N",; //X3_ARQUIVO
      cSeqB0N,; //X3_ORDEM
      'B0N_ALIOUT',; //X3_CAMPO
      'C',; //X3_TIPO
      3,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0071,; //X3_TITULO 
      STR0071,; //X3_TITSPA 
      STR0071,; //X3_TITENG 
      STR0082,; //X3_DESCRIC  //"Alias Outubro"
      STR0082,; //X3_DESCSPA 
      STR0082,; //X3_DESCENG 
      "@!",; //X3_PICTURE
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
      ' ',;
      STR0073}) //X3_PYME    

cSeqB0N := Soma1(cSeqB0N)
aAdd(aSX3,{	"B0N",; //X3_ARQUIVO
      cSeqB0N,; //X3_ORDEM
      'B0N_ALINOV',; //X3_CAMPO
      'C',; //X3_TIPO
      3,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0071,; //X3_TITULO 
      STR0071,; //X3_TITSPA 
      STR0071,; //X3_TITENG 
      STR0083,; //X3_DESCRIC  //"Alias Novembro"
      STR0083,; //X3_DESCSPA 
      STR0083,; //X3_DESCENG 
      "@!",; //X3_PICTURE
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
      ' ',;
      STR0073}) //X3_PYME    

cSeqB0N := Soma1(cSeqB0N)
aAdd(aSX3,{	"B0N",; //X3_ARQUIVO
      cSeqB0N,; //X3_ORDEM
      'B0N_ALIDEZ',; //X3_CAMPO
      'C',; //X3_TIPO
      3,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0071,; //X3_TITULO 
      STR0071,; //X3_TITSPA 
      STR0071,; //X3_TITENG 
      STR0084,; //X3_DESCRIC  //"Alias Dezembro"
      STR0084,; //X3_DESCSPA 
      STR0084,; //X3_DESCENG 
      "@!",; //X3_PICTURE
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
      ' ',;
      STR0073}) //X3_PYME    

cSeqB0N := Soma1(cSeqB0N)
aAdd(aSX3,{	"B0N",; //X3_ARQUIVO
      cSeqB0N,; //X3_ORDEM
      'B0N_CHVJAN',; //X3_CAMPO
      'C',; //X3_TIPO
      40,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0085,; //X3_TITULO  //STR0085
      STR0085,; //X3_TITSPA 
      STR0085,; //X3_TITENG 
      STR0086,; //X3_DESCRIC  //"Chave Nivel Janeiro"
      STR0086,; //X3_DESCSPA 
      STR0086,; //X3_DESCENG 
      "@!",; //X3_PICTURE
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
      ' ',;
      STR0087}) //X3_PYME     //STR0087

cSeqB0N := Soma1(cSeqB0N)
aAdd(aSX3,{	"B0N",; //X3_ARQUIVO
      cSeqB0N,; //X3_ORDEM
      'B0N_CHVFEV',; //X3_CAMPO
      'C',; //X3_TIPO
      40,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0085,; //X3_TITULO 
      STR0085,; //X3_TITSPA 
      STR0085,; //X3_TITENG 
      STR0088,; //X3_DESCRIC  //"Chave Nivel Fevereiro"
      STR0088,; //X3_DESCSPA 
      STR0088,; //X3_DESCENG 
      "@!",; //X3_PICTURE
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
      ' ',;
      STR0087}) //X3_PYME    

cSeqB0N := Soma1(cSeqB0N)
aAdd(aSX3,{	"B0N",; //X3_ARQUIVO
      cSeqB0N,; //X3_ORDEM
      'B0N_CHVMAR',; //X3_CAMPO
      'C',; //X3_TIPO
      40,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0085,; //X3_TITULO 
      STR0085,; //X3_TITSPA 
      STR0085,; //X3_TITENG 
      STR0089,; //X3_DESCRIC  //"Chave Nivel Março"
      STR0089,; //X3_DESCSPA 
      STR0089,; //X3_DESCENG 
      "@!",; //X3_PICTURE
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
      ' ',;
      STR0087}) //X3_PYME    


cSeqB0N := Soma1(cSeqB0N)
aAdd(aSX3,{	"B0N",; //X3_ARQUIVO
      cSeqB0N,; //X3_ORDEM
      'B0N_CHVABR',; //X3_CAMPO
      'C',; //X3_TIPO
      40,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0085,; //X3_TITULO 
      STR0085,; //X3_TITSPA 
      STR0085,; //X3_TITENG 
      STR0090,; //X3_DESCRIC  //"Chave Nivel Abril"
      STR0090,; //X3_DESCSPA 
      STR0090,; //X3_DESCENG 
      "@!",; //X3_PICTURE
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
      ' ',;
      STR0087}) //X3_PYME    

cSeqB0N := Soma1(cSeqB0N)
aAdd(aSX3,{	"B0N",; //X3_ARQUIVO
      cSeqB0N,; //X3_ORDEM
      'B0N_CHVMAI',; //X3_CAMPO
      'C',; //X3_TIPO
      40,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0085,; //X3_TITULO 
      STR0085,; //X3_TITSPA 
      STR0085,; //X3_TITENG 
      STR0091,; //X3_DESCRIC  //"Chave Nivel Maio"
      STR0091,; //X3_DESCSPA 
      STR0091,; //X3_DESCENG 
      "@!",; //X3_PICTURE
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
      ' ',;
      STR0087}) //X3_PYME    

cSeqB0N := Soma1(cSeqB0N)
aAdd(aSX3,{	"B0N",; //X3_ARQUIVO
      cSeqB0N,; //X3_ORDEM
      'B0N_CHVJUN',; //X3_CAMPO
      'C',; //X3_TIPO
      40,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0085,; //X3_TITULO 
      STR0085,; //X3_TITSPA 
      STR0085,; //X3_TITENG 
      STR0092,; //X3_DESCRIC  //"Chave Nivel Junho"
      STR0092,; //X3_DESCSPA 
      STR0092,; //X3_DESCENG 
      "@!",; //X3_PICTURE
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
      ' ',;
      STR0087}) //X3_PYME    

cSeqB0N := Soma1(cSeqB0N)
aAdd(aSX3,{	"B0N",; //X3_ARQUIVO
      cSeqB0N,; //X3_ORDEM
      'B0N_CHVJUL',; //X3_CAMPO
      'C',; //X3_TIPO
      40,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0085,; //X3_TITULO 
      STR0085,; //X3_TITSPA 
      STR0085,; //X3_TITENG 
      STR0093,; //X3_DESCRIC  //"Chave Nivel Julho"
      STR0093,; //X3_DESCSPA 
      STR0093,; //X3_DESCENG 
      "@!",; //X3_PICTURE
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
      ' ',;
      STR0087}) //X3_PYME    

cSeqB0N := Soma1(cSeqB0N)
aAdd(aSX3,{	"B0N",; //X3_ARQUIVO
      cSeqB0N,; //X3_ORDEM
      'B0N_CHVAGO',; //X3_CAMPO
      'C',; //X3_TIPO
      40,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0085,; //X3_TITULO 
      STR0085,; //X3_TITSPA 
      STR0085,; //X3_TITENG 
      STR0094,; //X3_DESCRIC  //"Chave Nivel Agosto"
      STR0094,; //X3_DESCSPA 
      STR0094,; //X3_DESCENG 
      "@!",; //X3_PICTURE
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
      ' ',;
      STR0087}) //X3_PYME    

cSeqB0N := Soma1(cSeqB0N)
aAdd(aSX3,{	"B0N",; //X3_ARQUIVO
      cSeqB0N,; //X3_ORDEM
      'B0N_CHVSET',; //X3_CAMPO
      'C',; //X3_TIPO
      40,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0085,; //X3_TITULO 
      STR0085,; //X3_TITSPA 
      STR0085,; //X3_TITENG 
      STR0095,; //X3_DESCRIC  //"Chave Nivel Setembro"
      STR0095,; //X3_DESCSPA 
      STR0095,; //X3_DESCENG 
      "@!",; //X3_PICTURE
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
      ' ',;
      STR0087}) //X3_PYME    

cSeqB0N := Soma1(cSeqB0N)
aAdd(aSX3,{	"B0N",; //X3_ARQUIVO
      cSeqB0N,; //X3_ORDEM
      'B0N_CHVOUT',; //X3_CAMPO
      'C',; //X3_TIPO
      40,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0085,; //X3_TITULO 
      STR0085,; //X3_TITSPA 
      STR0085,; //X3_TITENG 
      STR0096,; //X3_DESCRIC  //"Chave Nivel Outubro"
      STR0096,; //X3_DESCSPA 
      STR0096,; //X3_DESCENG 
      "@!",; //X3_PICTURE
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
      ' ',;
      STR0087}) //X3_PYME    

cSeqB0N := Soma1(cSeqB0N)
aAdd(aSX3,{	"B0N",; //X3_ARQUIVO
      cSeqB0N,; //X3_ORDEM
      'B0N_CHVNOV',; //X3_CAMPO
      'C',; //X3_TIPO
      40,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0085,; //X3_TITULO 
      STR0085,; //X3_TITSPA 
      STR0085,; //X3_TITENG 
      STR0097,; //X3_DESCRIC  //"Chave Nivel Novembro"
      STR0097,; //X3_DESCSPA 
      STR0097,; //X3_DESCENG 
      "@!",; //X3_PICTURE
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
      ' ',;
      STR0087}) //X3_PYME    

cSeqB0N := Soma1(cSeqB0N)
aAdd(aSX3,{	"B0N",; //X3_ARQUIVO
      cSeqB0N,; //X3_ORDEM
      'B0N_CHVDEZ',; //X3_CAMPO
      'C',; //X3_TIPO
      40,; //X3_TAMANHO
      0,; //X3_DECIMAL
      STR0085,; //X3_TITULO 
      STR0085,; //X3_TITSPA 
      STR0085,; //X3_TITENG 
      STR0098,; //X3_DESCRIC  //"Chave Nivel Dezembro"
      STR0098,; //X3_DESCSPA 
      STR0098,; //X3_DESCENG 
      "@!",; //X3_PICTURE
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
      ' ',;
      STR0087}) //X3_PYME    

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
	cTexto := STR0118 + CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10)  //'Foram alteradas as estruturas das seguintes tabelas : '
	cTexto += STR0119 + CHR(13)+CHR(10)+cCampos+CHR(13)+CHR(10) //'Sendo criados/alterados os seguintes campos: '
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

aAdd(aSIX,{	"BD7",; //INDICE
      '9',; //ORDEM
      'BD7_FILIAL + BD7_OPELOT + BD7_NUMLOT + BD7_SITUAC + BD7_OPEUSR + BD7_CODEMP + BD7_CONEMP + BD7_VERCON + BD7_SUBCON + BD7_VERSUB',; //CHAVE
      STR0099,; //DESCRICAO //'Filial + Lote + Situação + Operadora + Empresa + Contrato + Subcontrato'
      '',; //DESCSPA
      '',; //DESCENG
      'S',; //PROPRI
      '',; //F3
      '',; //NICKNAME
      ''}) //SHOWPESQ


aAdd(aSIX,{	"BD7",; //INDICE
      'A',; //ORDEM
      'BD7_FILIAL + BD7_OPELOT + BD7_NUMLOT + BD7_SITUAC + BD7_OPEUSR + BD7_CODEMP + BD7_MATRIC + BD7_TIPREG',; //CHAVE
      STR0100,; //DESCRICAO //'Filial + Lote + Situação + Operadora + Empresa + Matricula + Tipo de Registro'
      '',; //DESCSPA
      '',; //DESCENG
      'S',; //PROPRI
      '',; //F3
      '',; //NICKNAME
      ''}) //SHOWPESQ


aAdd(aSIX,{	"B0M",; //INDICE
      '1',; //ORDEM
      'B0M_FILIAL + B0M_CODINT',; //CHAVE
      STR0101,; //DESCRICAO //'Filial + Operadora'
      '',; //DESCSPA
      '',; //DESCENG
      'S',; //PROPRI
      '',; //F3
      '',; //NICKNAME
      ''}) //SHOWPESQ

aAdd(aSIX,{	"B0M",; //INDICE
      '2',; //ORDEM
      'B0M_FILIAL + B0M_CODINT + B0M_CODEMP',; //CHAVE
      STR0102,; //DESCRICAO //'Filial + Operadora + Empresa'
      '',; //DESCSPA
      '',; //DESCENG
      'S',; //PROPRI
      '',; //F3
      '',; //NICKNAME
      ''}) //SHOWPESQ

aAdd(aSIX,{	"B0M",; //INDICE
      '3',; //ORDEM
      'B0M_FILIAL + B0M_CODINT + B0M_CODEMP + B0M_CONEMP + B0M_VERCON',; //CHAVE
      STR0103,; //DESCRICAO //'Filial + Operadora + Empresa + Contrato + Versao'
      '',; //DESCSPA
      '',; //DESCENG
      'S',; //PROPRI
      '',; //F3
      '',; //NICKNAME
      ''}) //SHOWPESQ

aAdd(aSIX,{	"B0M",; //INDICE
      '4',; //ORDEM
      'B0M_FILIAL + B0M_CODINT + B0M_CODEMP + B0M_CONEMP + B0M_VERCON + B0M_SUBCON + B0M_VERSUB',; //CHAVE
      STR0104,; //DESCRICAO //'Filial + Operadora + Empresa + Contrato + Versao + Subcontrato + Versao'
      '',; //DESCSPA
      '',; //DESCENG
      'S',; //PROPRI
      '',; //F3
      '',; //NICKNAME
      ''}) //SHOWPESQ

aAdd(aSIX,{	"B0M",; //INDICE
      '5',; //ORDEM
      'B0M_FILIAL + B0M_CODINT + B0M_CODEMP + B0M_MATRIC',; //CHAVE
      STR0105,; //DESCRICAO //'Filial + Operadora + Empresa + Matricula '
      '',; //DESCSPA
      '',; //DESCENG
      'S',; //PROPRI
      '',; //F3
      '',; //NICKNAME
      ''}) //SHOWPESQ

aAdd(aSIX,{	"B0M",; //INDICE
      '6',; //ORDEM
      'B0M_FILIAL + B0M_CODINT + B0M_CODEMP + B0M_MATRIC + B0M_TIPREG',; //CHAVE
      STR0106,; //DESCRICAO //'Filial + Operadora + Empresa + Matricula + Tipo Registro'
      '',; //DESCSPA
      '',; //DESCENG
      'S',; //PROPRI
      '',; //F3
      '',; //NICKNAME
      ''}) //SHOWPESQ

aAdd(aSIX,{	"B0N",; //INDICE
      '1',; //ORDEM
      'B0N_FILIAL + B0N_SEQBX9 + B0N_TIPO',; //CHAVE
      STR0107,; //DESCRICAO //'Filial + Sequencial'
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

aAdd(aSX2,{	"B0M",;								// Chave
			cPath,;								// Path
			"B0M"+Substr(RetSqlName("BA1"),4),;// Arquivo
			STR0108,;//"Sinistralidade"
			"",;								// Nome Espanhol
			"",;								// nome ingles
			"",;								// Rotina
			"C",;								// Modo
			0,;									// Delet
			"",;								// TTS
			"",;								// Unico
			"N"})								// PYME

aAdd(aSX2,{	"B0N",;								// Chave
			cPath,;								// Path
			"B0N"+Substr(RetSqlName("BA1"),4),;// Arquivo
			STR0109,;//"Sinistralidade x Itens"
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
		IncProc(STR0115+aSX2[i,1]+")") //"Atualizando Dicionário de Dados...("
		ProcessMessage()
	EndIf
Next i

If lSX2
	cTexto := STR0117+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) //'As seguintes tabelas foram criadas/alteradas no SX2 : '
EndIf

Return cTexto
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
Local bCode := {||oDlg:End(),Processa({|lEnd| PlsProc(@lEnd,aRecnoSM0,lOpen)},STR0027,STR0028,.F.)}  // //"Aguarde, processando preparação dos arquivos" //"Processando"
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
	    Aviso( cTitulo, STR0096, {"Ok"} ) //"Nao existe bancos a consultar"
	   	Return
	Endif

	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
   
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
	   " ","Grupo Emp","Descricao", "Codigo","Empresa","Unidade","Filial","Descricao","Recno" ;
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
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT STR0114 SIZE 60,007 PIXEL OF oDlg ; //"Marca/Desmarca"
    	     ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
 
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER
Endif 

Return
