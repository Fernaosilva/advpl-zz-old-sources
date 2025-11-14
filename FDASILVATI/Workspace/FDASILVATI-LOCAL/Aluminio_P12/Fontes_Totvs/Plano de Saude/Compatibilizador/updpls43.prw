#include "PROTHEUS.CH"   
#INCLUDE "UPDGHPAD.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLS43  ³ Autor ³ Microsiga             ³ Data ³ 05/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Alteracoes referentes a Rotina de Reembolso	 	           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPLS                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDPLS43()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOpca       := 0
Local aSays       := {}, aButtons := {}   
Local aRecnoSM0   := {}  
Local lOpen       := .F.  
Private nModulo   := 33 // modulo SIGAPLS
Private cMessage
Private aArqUpd	  := {}
Private aREOPEN	  := {} 
Private oMainWnd 
Private cCadastro := STR0001 // "Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "UPDPLS43"
Private cFNC      := "" 
Private cRef      := "Ajuste Rerefente rotina Reembolso"
Set Dele On      

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0002)  //"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,STR0003)//"e demais ajustes referentes a FNC abaixo:"
aadd(aSays,"   FNC: " + cFnc)
aadd(aSays,STR0004 + cRef)  //"   Referência: "
aadd(aSays," ")
aadd(aSays, STR0005)   //"Atenção: efetuar backup dos dicionários e do banco de dados previamente "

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
	If  Aviso(STR0006, STR0007, {"Sim","Não"}) == 1
          Processa({||UpdEmp(aRecnoSM0,lOpen)},STR0008,STR0009,.F.)//"Processando", "Aguarde , processando preparação dos arquivos"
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
		cTexto += STR0025 + aRecnoSM0[nI][2] + CHR(13) + CHR(10) //"Grupo Empresa: "
		
		ProcRegua(8)

		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()
		cTexto += PLSAtuSX3()
		
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()		
		cTexto += PLSAtuSX7() 
		
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()
		cTexto += PLSAtuSXB()
		
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()		
		cTexto += PLSAtuSIX()
		
	   		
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aArea 		:= GetArea()
Local aSX3          := {}
Local aEstrut       := {}
Local i             := 0
Local j             := 0
Local cTexto        := ""
Local cAlias        := ""
Local cOrdem		:= "00"

    
aEstrut:= { 	"X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
				"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
				"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
				"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER"	, "X3_PYME", "X3_HELP"}


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos da tabela recém criada B44..³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(MsSeek("B44"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B44"
	cOrdem := SX3->X3_ORDEM
EndIf				

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B44_UFATE")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B44_UFATE"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B44_UFATE"' + CHR(13) + CHR(10) 
EndIf    

aAdd( aSX3, { ;
	'B44'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B44_UFATE'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'UF Atend.'																, ; //X3_TITULO
	'UF Atend.'																, ; //X3_TITSPA
	'UF Atend.'												 				, ; //X3_TITENG
	'Estado do Atendimento'													, ; //X3_DESCRIC
	'Estado do Atendimento'													, ; //X3_DESCSPA
	'Estado do Atendimento'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'Vazio() .Or. ExistCpo("B12",M->B44_OPERDA+UPPER(M->B44_UFATE),1)'				, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'B44991'																, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																   		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	'N'																		, ; //X3_PYME
	'Estado do Atendimento'	  		 										} ) //X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B44_MUNATE")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B44_MUNATE"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B44_MUNATE"' + CHR(13) + CHR(10) 
EndIf    
	
aAdd( aSX3, { ;
	'B44'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B44_MUNATE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	7																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Mun. Atend.'															, ; //X3_TITULO
	'Mun. Atend.'															, ; //X3_TITSPA
	'Mun. Atend.'															, ; //X3_TITENG
	'Municipio de Atendimento'												, ; //X3_DESCRIC
	'Municipio de Atendimento'												, ; //X3_DESCSPA
	'Municipio de Atendimento'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'Vazio() .Or. ExistCpo("B13",M->B44_OPERDA+UPPER(M->B44_UFATE+M->B44_MUNATE),1)', ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'B44992'																, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																	, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	'N'																		, ; //X3_PYME
	'Municipio de Atendimento'	 	 										} ) //X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B44_DESMUN")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B44_DESMUN"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B44_DESMUN"' + CHR(13) + CHR(10) 
EndIf    
	
aAdd( aSX3, { ;
	'B44'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B44_DESMUN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Munic'															, ; //X3_TITULO
	'Desc Munic'															, ; //X3_TITSPA
	'Desc Munic'															, ; //X3_TITENG
	'Desc Municipio de Atendimento'												, ; //X3_DESCRIC
	'Desc Municipio de Atendimento'												, ; //X3_DESCSPA
	'Desc Municipio de Atendimento'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																	, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	'N'																		, ; //X3_PYME
	'Descricao Municipio de Atendimento'									} ) //X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B44_NUMLIB")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B44_NUMLIB"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B44_NUMLIB"' + CHR(13) + CHR(10) 
EndIf    

aAdd( aSX3, { ;
	'B44'																	, ; //X3_ARQUIVO
	cOrdem																		, ; //X3_ORDEM
	'B44_NUMLIB'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	18																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Num Lib'																, ; //X3_TITULO
	'Num Lib'																, ; //X3_TITSPA
	'Num Lib'																, ; //X3_TITENG
	'Numero Liberação'														, ; //X3_DESCRIC
	'Numero Liberação'														, ; //X3_DESCSPA
	'Numero Liberação'														, ; //X3_DESCENG
	'@R !.!!!-!!!!.!!-!!!!!!!!'												, ; //X3_PICTURE
	'PLSAB44LIB(M->B44_NUMLIB)'												, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'B98PLS'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	'PLSNLBWEN()'			  												, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	'N'																		, ; //X3_PYME
	'Numero Liberação. Deve selecionar apenas as liberaçoes que ' 		, ; //X3_HELP 
	'tenham alguma participação negada.'									} ) //X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B44_LOTGUI")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B44_LOTGUI"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B44_LOTGUI"' + CHR(13) + CHR(10) 
EndIf
//
// Tabela BEA
//
aAdd( aSX3, { ;
	'B44'																	, ; //X3_ARQUIVO
	 cOrdem																	, ; //X3_ORDEM
	'B44_LOTGUI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Lote Guia'																, ; //X3_TITULO
	'Lot form'																, ; //X3_TITSPA
	'form lot'																, ; //X3_TITENG
	'Numero Lote Guia'														, ; //X3_DESCRIC
	'Numero lote form'														, ; //X3_DESCSPA
	'form lot number'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	'1'																		, ; //X3_FOLDER
	'N'																		, ; //X3_PYME
	'Numero do Lote da Guia'			  									})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B44_NROBCO")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B44_NROBCO"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B44_NROBCO"' + CHR(13) + CHR(10) 
EndIf
//
// Tabela BEA
//
aAdd( aSX3, { ;
	'B44'																	, ; //X3_ARQUIVO
	 cOrdem																	, ; //X3_ORDEM
	"B44_NROBCO"															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Num Banco'																, ; //X3_TITULO
	'Num Banco'																, ; //X3_TITSPA
	'Num Banco'																, ; //X3_TITENG
	'Numero do Banco'														, ; //X3_DESCRIC
	'Numero do Banco'														, ; //X3_DESCSPA
	'Numero do Banco'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	"SA6->(ExistCpo('SA6',M->B44_NROBCO,1))"								, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'B44'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	'1'																		, ; //X3_FOLDER
	'N'																		, ; //X3_PYME
	'Código do Banco do Beneficiário'	  									})	//X3_HELP	
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B44_DESBCO ")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B44_DESBCO "' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B44_DESBCO "' + CHR(13) + CHR(10) 
EndIf
//
// Tabela BEA
//
aAdd( aSX3, { ;
	'B44'																	, ; //X3_ARQUIVO
	 cOrdem																	, ; //X3_ORDEM
	"B44_DESBCO"															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Banco'															, ; //X3_TITULO
	'Desc Banco'															, ; //X3_TITSPA
	'Desc Banco'															, ; //X3_TITENG
	'Descricao do Banco'													, ; //X3_DESCRIC
	'Descricao do Banco'													, ; //X3_DESCSPA
	'Descricao do Banco'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	""								, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	' '																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	'1'																		, ; //X3_FOLDER
	'N'																		, ; //X3_PYME
	'Nome do Banco do Beneficiário'	  										})	//X3_HELP		
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B44_NROAGE ")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B44_NROAGE "' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B44_NROAGE "' + CHR(13) + CHR(10) 
EndIf
//
// Tabela BEA
//
aAdd( aSX3, { ;
	'B44'																	, ; //X3_ARQUIVO
	 cOrdem																	, ; //X3_ORDEM
	"B44_NROAGE "															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Num Agencia'															, ; //X3_TITULO
	'Num Agencia'															, ; //X3_TITSPA
	'Num Agencia'															, ; //X3_TITENG
	'Numero da Agencia'														, ; //X3_DESCRIC
	'Numero da Agencia'														, ; //X3_DESCSPA
	'Numero da Agencia'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	""								, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	' '																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	'1'																		, ; //X3_FOLDER
	'N'																		, ; //X3_PYME
	'Código da Agência do beneficiário'	  									})	//X3_HELP		

/*SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B44_DESAGE")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B44_DESAGE "' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B44_DESAGE "' + CHR(13) + CHR(10) 
EndIf
//
// Tabela BEA
//
aAdd( aSX3, { ;
	'B44'																	, ; //X3_ARQUIVO
	 cOrdem																	, ; //X3_ORDEM
	"B44_DESAGE"															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Agenc'															, ; //X3_TITULO
	'Nome Agenc'															, ; //X3_TITSPA
	'Nome Agenc'															, ; //X3_TITENG
	'Nome da Agencia'													, ; //X3_DESCRIC
	'Nome da Agencia'													, ; //X3_DESCSPA
	'Nome da Agencia'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	""								, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	' '																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	'1'																		, ; //X3_FOLDER
	'N'																		, ; //X3_PYME
	'Nome do Banco do Beneficiário'	  										})	//X3_HELP		
*/		
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B44_NROCTA")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B44_NROCTA"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B44_NROCTA"' + CHR(13) + CHR(10) 
EndIf
//
// Tabela BEA
//
aAdd( aSX3, { ;
	'B44'																	, ; //X3_ARQUIVO
	 cOrdem																	, ; //X3_ORDEM
	"B44_NROCTA"															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Num Conta'																, ; //X3_TITULO
	'Num Conta'																, ; //X3_TITSPA
	'Num Conta'																, ; //X3_TITENG
	'Numero da Conta'														, ; //X3_DESCRIC
	'Numero da Conta'														, ; //X3_DESCSPA
	'Numero da Conta'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	""			, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	' '																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	'1'																		, ; //X3_FOLDER
	'N'																		, ; //X3_PYME
	'Número da Conta do Beneficiário'	  										})	//X3_HELP		

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos da tabela recém criada B45..³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(MsSeek("B45"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B45"
	cOrdem := SX3->X3_ORDEM
EndIf				

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B45_ABATPF")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B45_ABATPF"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B45_ABATPF"' + CHR(13) + CHR(10) 
EndIf    

aAdd( aSX3, { ;
	'B45'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B45_ABATPF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Abate Partic?'															, ; //X3_TITULO
	'Abate Partic?'															, ; //X3_TITSPA
	'Abate Partic?'															, ; //X3_TITENG
	'Abate Participação Financeira'											, ; //X3_DESCRIC
	'Abate Participação Financeira'											, ; //X3_DESCSPA
	'Abate Participação Financeira'											, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Não;1=Sim'															, ; //X3_CBOX
	'0=Não;1=Sim'															, ; //X3_CBOXSPA
	'0=Não;1=Sim'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''											   							, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	'N'																		, ; //X3_PYME
	'Informe se haverá Abatimento da Participação Financeira '	 			} ) //X3_HELP
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B45_VLRBPF")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B45_VLRBPF"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B45_VLRBPF"' + CHR(13) + CHR(10) 
EndIf    

aAdd( aSX3, { ;
	'B45'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B45_VLRBPF'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	17																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Vl Base PF'															, ; //X3_TITULO
	'Vl Base PF'															, ; //X3_TITSPA
	'Vl Base PF'															, ; //X3_TITENG
	'Valor Base PF'											 				, ; //X3_DESCRIC
	'Valor Base PF'															, ; //X3_DESCSPA
	'Valor Base PF'															, ; //X3_DESCENG
	'@E 99,999,999,999,999.99'												, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''													  					, ; //X3_CBOX
	''													 					, ; //X3_CBOXSPA
	''													 					, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	'N'																		, ; //X3_PYME
	'Exibe ao operador o valor referente à base da participação financeira.'	 			} ) //X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B45_PERCPF")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B45_PERCPF"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B45_PERCPF"' + CHR(13) + CHR(10) 
EndIf    

aAdd( aSX3, { ;
	'B45'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B45_PERCPF'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	17																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'% PF'													  				, ; //X3_TITULO
	'% PF'													 				, ; //X3_TITSPA
	'% PF'													 				, ; //X3_TITENG
	'Percentual PF'									 						, ; //X3_DESCRIC
	'Percentual PF'															, ; //X3_DESCSPA
	'Percentual PF'															, ; //X3_DESCENG
	'@E 99,999,999,999,999.99'												, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''														   				, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''												   						, ; //X3_CBOX
	''												  						, ; //X3_CBOXSPA
	''												 						, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''											  							, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	'N'																		, ; //X3_PYME
	'Exibe ao operador o percentual cobrado de participação.'	 			} ) //X3_HELP
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B45_VLRTPF")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B45_VLRTPF"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B45_VLRTPF"' + CHR(13) + CHR(10) 
EndIf    

aAdd( aSX3, { ;
	'B45'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B45_VLRTPF'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	17																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Vl Total PF'															, ; //X3_TITULO
	'Vl Total PF'															, ; //X3_TITSPA
	'Vl Total PF'															, ; //X3_TITENG
	'Valor Total PF'														, ; //X3_DESCRIC
	'Valor Total PF'														, ; //X3_DESCSPA
	'Valor Total PF'										 				, ; //X3_DESCENG
	'@E 99,999,999,999,999.99'												, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''															  			, ; //X3_RELACAO
	''															 			, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''												 						, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	'N'																		, ; //X3_PYME
	'Exibe o valor da participação já calculado (percentual x valor do procedimento) ou o valor da participação caso ela tenha sido informada em valor. '	 			} ) //X3_HELP

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos da tabela recém criada BDC..³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(2))
If SX3->(MsSeek("BDC_EXPFIF"))
	cOrdem := SX3->X3_ORDEM
	cOrdTod:= cOrdem
	SX3->(DbSetOrder(1))
	SX3->(MsSeek("BDC"+cOrdem))
	While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BDC"  
		SX3->(Reclock("SX3",.F.))
		SX3->X3_ORDEM := Soma1(cOrdTod,2)
		SX3->(MsUnlock())
		cOrdTod:= SX3->X3_ORDEM
		SX3->(dbSkip())
	End
Else
	SX3->(DbSetOrder(1))
	SX3->(MsSeek("BDC"+"ZZ",.T.))
	SX3->(DbSkip(-1))

	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BDC"
		cOrdem := SX3->X3_ORDEM
		cOrdem := Soma1(cOrdem,2)
	EndIf				
Endif
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BDC_REEMB")) 
   	cTexto += 'Foi incluído o campo "BDC_REEMB"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BDC_REEMB"' + CHR(13) + CHR(10) 
EndIf    

aAdd( aSX3, { ;
	'BDC'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'BDC_REEMB'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Som. Reemb?'															, ; //X3_TITULO
	'Som. Reemb?'															, ; //X3_TITSPA
	'Som. Reemb?'															, ; //X3_TITENG
	'Somente Reembolso'														, ; //X3_DESCRIC
	'Somente Reembolso'														, ; //X3_DESCSPA
	'Somente Reembolso'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Nao;1=Sim;2=Ambos'													, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		, ; //X3_PYME
	'Somente ira gerar guia da PEG de Reembolso'							} ) //X3_HELP

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos da tabela recém criada BDC..³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(2))
If SX3->(MsSeek("BDC_EXPFIF"))
	cOrdem := Soma1(cOrdem,2)
	cOrdTod:= cOrdem
	SX3->(DbSetOrder(1))
	SX3->(MsSeek("BDC"+cOrdem))
	While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BDC"
		SX3->(Reclock("SX3",.F.))
		SX3->X3_ORDEM := Soma1(cOrdTod,2)
		SX3->(MsUnlock())
		cOrdTod:= SX3->X3_ORDEM
		SX3->(dbSkip())
	End
Else
	SX3->(DbSetOrder(1))
	SX3->(MsSeek("BDC"+"ZZ",.T.))
	SX3->(DbSkip(-1))

	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BDC"
		cOrdem := SX3->X3_ORDEM
		cOrdem := Soma1(cOrdem,2)
	EndIf				
Endif
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BDC_DTPREE")) 
   	cTexto += 'Foi incluído o campo "BDC_DTPREE"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BDC_DTPREE"' + CHR(13) + CHR(10) 
EndIf    

aAdd( aSX3, { ;
	'BDC'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'BDC_DTPREE'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt Pag Reemb'															, ; //X3_TITULO
	'Dt Pag Reemb'															, ; //X3_TITSPA
	'Dt Pag Reemb'															, ; //X3_TITENG
	'Data Pagamento Reembolso'												, ; //X3_DESCRIC
	'Data Pagamento Reembolso'												, ; //X3_DESCSPA
	'Data Pagamento Reembolso'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'BDC990'																, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	'M->BDC_REEMB=="1"'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		, ; //X3_PYME
	'Informe a Data Pagamento Reembolso'	 								} ) //X3_HELP
	
// Ajuste na tabela BLZ
aAdd( aSX3, { ;
	'BDC'																	, ; //X3_ARQUIVO
	NIL																		, ; //X3_ORDEM
	'BDC_EXPFIF'															, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	NIL																		, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL													   					, ; //X3_TITULO
	NIL												   						, ; //X3_TITSPA
	NIL												 						, ; //X3_TITENG
	NIL											  							, ; //X3_DESCRIC
	NIL										   								, ; //X3_DESCSPA
	NIL										  								, ; //X3_DESCENG
	NIL										  								, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL			  															, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL												 						, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL											  							, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL														  				, ; //X3_PROPRI
	NIL														 				, ; //X3_BROWSE
	NIL																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	"IIF(BDC->(FieldPos('BDC_REEMB'))>0,M->BDC_REEMB<>'1',.T.)"				, ; //X3_WHEN
	NIL														  				, ; //X3_INIBRW
	NIL														 				, ; //X3_GRPSXG
	NIL														 				, ; //X3_FOLDER
	NIL														 				, ; //X3_PYME
	NIL							  											} ) //X3_HELP

// Ajuste na tabela BLZ
aAdd( aSX3, { ;
	'BDC'																	, ; //X3_ARQUIVO
	NIL																		, ; //X3_ORDEM
	'BDC_GRPCOB'															, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	NIL																		, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL													   					, ; //X3_TITULO
	NIL												   						, ; //X3_TITSPA
	NIL												 						, ; //X3_TITENG
	NIL											  							, ; //X3_DESCRIC
	NIL										   								, ; //X3_DESCSPA
	NIL										  								, ; //X3_DESCENG
	NIL										  								, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL			  															, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL												 						, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL											  							, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL														  				, ; //X3_PROPRI
	NIL														 				, ; //X3_BROWSE
	NIL																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	"IIF(BDC->(FieldPos('BDC_REEMB'))>0,M->BDC_REEMB<>'1',.T.)"							  							, ; //X3_WHEN
	NIL														  				, ; //X3_INIBRW
	NIL														 				, ; //X3_GRPSXG
	NIL														 				, ; //X3_FOLDER
	NIL														 				, ; //X3_PYME
	NIL							  											} ) //X3_HELP

// Ajuste na tabela BLZ
aAdd( aSX3, { ;
	'BDC'																	, ; //X3_ARQUIVO
	NIL																		, ; //X3_ORDEM
	'BDC_LOTREN'															, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	NIL																		, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL													   					, ; //X3_TITULO
	NIL												   						, ; //X3_TITSPA
	NIL												 						, ; //X3_TITENG
	NIL											  							, ; //X3_DESCRIC
	NIL										   								, ; //X3_DESCSPA
	NIL										  								, ; //X3_DESCENG
	NIL										  								, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL			  															, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL												 						, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL											  							, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL														  				, ; //X3_PROPRI
	NIL														 				, ; //X3_BROWSE
	NIL																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	"IIF(BDC->(FieldPos('BDC_REEMB'))>0,M->BDC_REEMB<>'1',.T.)"							  							, ; //X3_WHEN
	NIL														  				, ; //X3_INIBRW
	NIL														 				, ; //X3_GRPSXG
	NIL														 				, ; //X3_FOLDER
	NIL														 				, ; //X3_PYME
	NIL							  											} ) //X3_HELP

// Ajuste na tabela BLZ
aAdd( aSX3, { ;
	'BDC'																	, ; //X3_ARQUIVO
	NIL																		, ; //X3_ORDEM
	'BDC_MODPAG'															, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	NIL																		, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL													   					, ; //X3_TITULO
	NIL												   						, ; //X3_TITSPA
	NIL												 						, ; //X3_TITENG
	NIL											  							, ; //X3_DESCRIC
	NIL										   								, ; //X3_DESCSPA
	NIL										  								, ; //X3_DESCENG
	NIL										  								, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL			  															, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL												 						, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL											  							, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL														  				, ; //X3_PROPRI
	NIL														 				, ; //X3_BROWSE
	NIL																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	"IIF(BDC->(FieldPos('BDC_REEMB'))>0,M->BDC_REEMB<>'1',.T.)"							  							, ; //X3_WHEN
	NIL														  				, ; //X3_INIBRW
	NIL														 				, ; //X3_GRPSXG
	NIL														 				, ; //X3_FOLDER
	NIL														 				, ; //X3_PYME
	NIL							  											} ) //X3_HELP

// Ajuste na tabela BLZ
aAdd( aSX3, { ;
	'BDC'																	, ; //X3_ARQUIVO
	NIL																		, ; //X3_ORDEM
	'BDC_INTERC'															, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	NIL																		, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL													   					, ; //X3_TITULO
	NIL												   						, ; //X3_TITSPA
	NIL												 						, ; //X3_TITENG
	NIL											  							, ; //X3_DESCRIC
	NIL										   								, ; //X3_DESCSPA
	NIL										  								, ; //X3_DESCENG
	NIL										  								, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL			  															, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL												 						, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL											  							, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL														  				, ; //X3_PROPRI
	NIL														 				, ; //X3_BROWSE
	NIL																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	"IIF(BDC->(FieldPos('BDC_REEMB'))>0,M->BDC_REEMB<>'1',.T.)"							  							, ; //X3_WHEN
	NIL														  				, ; //X3_INIBRW
	NIL														 				, ; //X3_GRPSXG
	NIL														 				, ; //X3_FOLDER
	NIL														 				, ; //X3_PYME
	NIL							  											} ) //X3_HELP


// Ajuste na tabela BLZ
aAdd( aSX3, { ;
	'BDC'																	, ; //X3_ARQUIVO
	NIL																		, ; //X3_ORDEM
	'BDC_AGLUT'															, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	NIL																		, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL													   					, ; //X3_TITULO
	NIL												   						, ; //X3_TITSPA
	NIL												 						, ; //X3_TITENG
	NIL											  							, ; //X3_DESCRIC
	NIL										   								, ; //X3_DESCSPA
	NIL										  								, ; //X3_DESCENG
	NIL										  								, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL			  															, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL												 						, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL											  							, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL														  				, ; //X3_PROPRI
	NIL														 				, ; //X3_BROWSE
	NIL																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	"IIF(BDC->(FieldPos('BDC_REEMB'))>0,M->BDC_REEMB<>'1',.T.)"							  							, ; //X3_WHEN
	NIL														  				, ; //X3_INIBRW
	NIL														 				, ; //X3_GRPSXG
	NIL														 				, ; //X3_FOLDER
	NIL														 				, ; //X3_PYME
	NIL							  											} ) //X3_HELP

// Ajuste na tabela BLZ
aAdd( aSX3, { ;
	'BDC'																	, ; //X3_ARQUIVO
	NIL																		, ; //X3_ORDEM
	'BDC_CARIMP'															, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	NIL																		, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL													   					, ; //X3_TITULO
	NIL												   						, ; //X3_TITSPA
	NIL												 						, ; //X3_TITENG
	NIL											  							, ; //X3_DESCRIC
	NIL										   								, ; //X3_DESCSPA
	NIL										  								, ; //X3_DESCENG
	NIL										  								, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL			  															, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL												 						, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL											  							, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL														  				, ; //X3_PROPRI
	NIL														 				, ; //X3_BROWSE
	NIL																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	"IIF(BDC->(FieldPos('BDC_REEMB'))>0,M->BDC_REEMB<>'1',.T.)"							  							, ; //X3_WHEN
	NIL														  				, ; //X3_INIBRW
	NIL														 				, ; //X3_GRPSXG
	NIL														 				, ; //X3_FOLDER
	NIL														 				, ; //X3_PYME
	NIL							  											} ) //X3_HELP

// Ajuste na tabela BLZ
aAdd( aSX3, { ;
	'BDC'																	, ; //X3_ARQUIVO
	NIL																		, ; //X3_ORDEM
	'BDC_FATGR'															, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	NIL																		, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL													   					, ; //X3_TITULO
	NIL												   						, ; //X3_TITSPA
	NIL												 						, ; //X3_TITENG
	NIL											  							, ; //X3_DESCRIC
	NIL										   								, ; //X3_DESCSPA
	NIL										  								, ; //X3_DESCENG
	NIL										  								, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL			  															, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL												 						, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL											  							, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL														  				, ; //X3_PROPRI
	NIL														 				, ; //X3_BROWSE
	NIL																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	"IIF(BDC->(FieldPos('BDC_REEMB'))>0,M->BDC_REEMB<>'1',.T.)"							  							, ; //X3_WHEN
	NIL														  				, ; //X3_INIBRW
	NIL														 				, ; //X3_GRPSXG
	NIL														 				, ; //X3_FOLDER
	NIL														 				, ; //X3_PYME
	NIL							  											} ) //X3_HELP

// Ajuste na tabela BLZ
aAdd( aSX3, { ;
	'BDC'																	, ; //X3_ARQUIVO
	NIL																		, ; //X3_ORDEM
	'BDC_GRCOBV'															, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	NIL																		, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL													   					, ; //X3_TITULO
	NIL												   						, ; //X3_TITSPA
	NIL												 						, ; //X3_TITENG
	NIL											  							, ; //X3_DESCRIC
	NIL										   								, ; //X3_DESCSPA
	NIL										  								, ; //X3_DESCENG
	NIL										  								, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL			  															, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL												 						, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL											  							, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL														  				, ; //X3_PROPRI
	NIL														 				, ; //X3_BROWSE
	NIL																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	"IIF(BDC->(FieldPos('BDC_REEMB'))>0,M->BDC_REEMB<>'1',.T.)"							  							, ; //X3_WHEN
	NIL														  				, ; //X3_INIBRW
	NIL														 				, ; //X3_GRPSXG
	NIL														 				, ; //X3_FOLDER
	NIL														 				, ; //X3_PYME
	NIL							  											} ) //X3_HELP

// Ajuste na tabela BLZ
aAdd( aSX3, { ;
	'BLZ'																	, ; //X3_ARQUIVO
	NIL																		, ; //X3_ORDEM
	'BLZ_CODPAD'															, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	NIL																		, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL													   					, ; //X3_TITULO
	NIL												   						, ; //X3_TITSPA
	NIL												 						, ; //X3_TITENG
	NIL											  							, ; //X3_DESCRIC
	NIL										   								, ; //X3_DESCSPA
	NIL										  								, ; //X3_DESCENG
	NIL										  								, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL			  															, ; //X3_USADO
	'PLSWHENTPD()'															, ; //X3_RELACAO
	NIL												 						, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL											  							, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL														  				, ; //X3_PROPRI
	NIL														 				, ; //X3_BROWSE
	NIL																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	NIL											  							, ; //X3_WHEN
	NIL														  				, ; //X3_INIBRW
	NIL														 				, ; //X3_GRPSXG
	NIL														 				, ; //X3_FOLDER
	NIL														 				, ; //X3_PYME
	NIL							  											} ) //X3_HELP

// Ajuste na tabela BLZ
aAdd( aSX3, { ;
	'BLY'																	, ; //X3_ARQUIVO
	NIL																		, ; //X3_ORDEM
	'BLY_CPADOC'															, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	NIL																		, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL													   					, ; //X3_TITULO
	NIL												   						, ; //X3_TITSPA
	NIL												 						, ; //X3_TITENG
	NIL											  							, ; //X3_DESCRIC
	NIL										   								, ; //X3_DESCSPA
	NIL										  								, ; //X3_DESCENG
	NIL										  								, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL			  															, ; //X3_USADO
	'PLSWHENTPD()'															, ; //X3_RELACAO
	NIL												 						, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL											  							, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL														  				, ; //X3_PROPRI
	NIL														 				, ; //X3_BROWSE
	NIL																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	NIL														  				, ; //X3_WHEN
	NIL														  				, ; //X3_INIBRW
	NIL														 				, ; //X3_GRPSXG
	NIL														 				, ; //X3_FOLDER
	NIL														 				, ; //X3_PYME
	NIL							  											} ) //X3_HELP

ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))	
dBSelectArea("SX3")	 

For i:= 1 To Len(aSX3)
		
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])
			If Len(aSX3[i]) >= 37 .and. aSX3[i][Len(aSX3[i])] = NIL .And. aSX3[i][Len(aSX3[i])] == .T.
				loop
			Endif
			RecLock("SX3",.T.)
		Else
			RecLock("SX3",.F.)
		EndIf
		If !(aSX3[i,1]$cAlias)
			cAlias += CHR(13)+CHR(10)+aSX3[i,1]+CHR(13)+CHR(10)
			aAdd(aArqUpd,aSX3[i,1])
		EndIf
		For j:=1 To Len(aSX3[i])
			If j <= 36
				If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf              
				If aEstrut[j] == "L_DELETED"
				     If Len(aSX3[i]) == j .and. aSX3[i,j] != NIL .and. aSX3[i,j] == .T.
				          DbDelete()
				     Endif
				Endif
			Else	
				If aSX3[i,j] != NIL
					// Grava Help
					cHelp1 := Iif(Len(aSX3[i])>36,aSX3[i,37],"")
					cHelp2 := Iif(Len(aSX3[i])>37,aSX3[i,38],"")
					cHelp3 := Iif(Len(aSX3[i])>38,aSX3[i,39],"")
					cHelp4 := Iif(Len(aSX3[i])>39,aSX3[i,40],"")
					cHelp5 := Iif(Len(aSX3[i])>40,aSX3[i,41],"")
					cHelp6 := Iif(Len(aSX3[i])>41,aSX3[i,42],"")  
					cCampo := aSX3[i,3]
					
					PutHelp("P"+aSX3[i,3],	{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
											{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
											{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},.T.)	
				Endif
			Endif			
		Next j
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionário de Dados...")
	EndIf
next i

RestArea(aArea)
Return('SX3 : ' + cTexto  + CHR(13) + CHR(10))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ PLSAtuSX7º Autor ³ Microsiga          º Data ³  08/12/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSX7 - Gerado por EXPORDIC / Upd. V.4.01 EFS           ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX7()
Local aEstrut   := {}
Local aSX7      := {}
Local cAlias    := ''
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX7->X7_CAMPO )
Local cTexto    := ''

aEstrut := { 'X7_CAMPO', 'X7_SEQUENC', 'X7_REGRA', 'X7_CDOMIN', 'X7_TIPO', 'X7_SEEK', ;
             'X7_ALIAS', 'X7_ORDEM'  , 'X7_CHAVE', 'X7_PROPRI', 'X7_CONDIC' }

//
// Campo B44_OPCON
//
aAdd( aSX7, { ;
	'B44_OPCON'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'""'																	, ; //X7_REGRA
	'B44_NUMLIB'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo BDC_REEMB
//
aAdd( aSX7, { ;
	'BDC_REEMB'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'CTOD("  /  /    ")'													, ; //X7_REGRA
	'BDC_DTPREE'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo B44
//
aAdd( aSX7, { ;
	'B44_MUNATE'														, ; //X7_CAMPO
	'001'																, ; //X7_SEQUENC
	'""'				   												, ; //X7_REGRA
	'B44_DESMUN'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'Empty(M->B44_MUNATE)'												} ) //X7_CONDIC

					
dbSelectArea( 'SX7' )
dbSetOrder( 1 )

For nI := 1 To Len( aSX7 )

	If !SX7->( dbSeek( PadR( aSX7[nI][1], nTamSeek ) + aSX7[nI][2] ) )

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + '/'
			cTexto += 'Foi incluído o gatilho ' + aSX7[nI][1] + '/' + aSX7[nI][2] + CRLF
		EndIf

		RecLock( 'SX7', .T. )
	Else

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + '/'
			cTexto += 'Foi alterado o gatilho ' + aSX7[nI][1] + '/' + aSX7[nI][2] + CRLF
		EndIf

		RecLock( 'SX7', .F. )
	EndIf

	For nJ := 1 To Len( aSX7[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSX7[nI][nJ] )
		EndIf
	Next nJ

	dbCommit()
	MsUnLock()
	
Next nI

Return('SX7 : ' + cTexto  + CHR(13) + CHR(10))    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSXB ³ Autor ³ Luciano Aparecido		³ Data ³ 22/06/10 ³±±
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


// BDC990             
aAdd(aSXB,{ "BDC990",; // Alias
			"1",;		// Tipo
			"01",;		// Sequencia
			"DB",;		// Coluna
			"Consulta Dt de Pagamento",;	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BXU"})		// Contem
			
aAdd(aSXB,{ "BDC990",; // Alias
			"2",;		// Tipo
			"01",;		// Sequencia
			"01",;		// Coluna
			"Ano+Mes+Num+DatPag",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			""})		// Contem

aAdd(aSXB,{ "BDC990",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"01",;		// Coluna
			"Ano",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BXU_ANO"})		// Contem

aAdd(aSXB,{ "BDC990",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"02",;		// Coluna
			"Mes",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BXU_MES"})	// Contem

aAdd(aSXB,{ "BDC990",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"03",;		// Coluna
			"Cod Data",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BXU_NUMDAT"})	// Contem

aAdd(aSXB,{ "BDC990",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"04",;		// Coluna
			"Data Pagto",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BXU_DATPAG"})	// Contem

aAdd(aSXB,{ "BDC990",; // Alias
			"5",;		// Tipo
			"01",;		// Sequencia
			"",;		// Coluna
			"Data Pagto",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BXU->BXU_DATPAG"})	// Contem

aAdd(aSXB,{ "BDC990",; // Alias
			"6",;		// Tipo
			"01",;		// Sequencia
			"",;		// Coluna
			"",;		// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BXU_CODINT ==M->BDC_CODOPE .And. BXU_ANO ==M->BDC_ANOINI .And. BXU_MES ==M->BDC_MESINI .And. BXU_REEMB == '1'"})	// Contem

//
// Consulta B44991
//
aAdd( aSXB, { ;
	'B44991'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Consuta Estado'														, ; //XB_DESCRI
	'Consuta Estado'														, ; //XB_DESCSPA
	'Consuta Estado'														, ; //XB_DESCENG
	'B12'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B44991'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado+tabela'															, ; //XB_DESCRI
	'Estado+tabela'															, ; //XB_DESCSPA
	'Estado+tabela'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B44991'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado UF'																, ; //XB_DESCRI
	'Estado UF'																, ; //XB_DESCSPA
	'Estado UF'																, ; //XB_DESCENG
	'B12_CODEST'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B44991'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descri. UF'															, ; //XB_DESCRI
	'Descri. UF'															, ; //XB_DESCSPA
	'Descri. UF'															, ; //XB_DESCENG
	'B12_DESEST'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B44991'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Tabela'															, ; //XB_DESCRI
	'Tabela'															, ; //XB_DESCSPA
	'Tabela'															, ; //XB_DESCENG
	'B12_CODTAB'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B44991'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'B12->B12_CODEST'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B44991'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'B12_FILIAL == xFilial("B44") .AND. B12_CODINT == M->B44_OPERDA'		} ) //XB_CONTEM

//
// Consulta B44992
//
aAdd( aSXB, { ;
	'B44992'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Consulta Municipio'													, ; //XB_DESCRI
	'Consulta Municipio'													, ; //XB_DESCSPA
	'Consulta Municipio'													, ; //XB_DESCENG
	'B13'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B44992'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'CodEstado'																, ; //XB_DESCRI
	'CodEstado'																, ; //XB_DESCSPA
	'CodEstado'																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B44992'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado UF'																, ; //XB_DESCRI
	'Estado UF'																, ; //XB_DESCSPA
	'Estado UF'																, ; //XB_DESCENG
	'B13_CODEST'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B44992'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Cd.Municipio'															, ; //XB_DESCRI
	'Cd.Municipio'															, ; //XB_DESCSPA
	'Cd.Municipio'															, ; //XB_DESCENG
	'B13_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B44992'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descri. Mun'															, ; //XB_DESCRI
	'Descri. Mun'															, ; //XB_DESCSPA
	'Descri. Mun'															, ; //XB_DESCENG
	'B13_DESMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B44992'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Tabela'															, ; //XB_DESCRI
	'Tabela'															, ; //XB_DESCSPA
	'Tabela'															, ; //XB_DESCENG
	'B13_CODTAB'															} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	'B44992'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'B13->B13_CODMUN'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B44992'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'B13->B13_DESMUN'														} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	'B44992'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'B13->B13_FILIAL == xFilial("B13")  .AND.  B13->B13_CODINT == M->B44_OPERDA  .AND. B13->B13_CODEST == M->B44_UFATE'} ) //XB_CONTEM

//
// Consulta B44
//
aAdd( aSXB, { ;
	'B44'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Bco+Nome+Agencia+Cta'													, ; //XB_DESCRI
	'Bco+Nome+Agencia+Cta'													, ; //XB_DESCSPA
	'Bco+Nome+Agencia+Cta'													, ; //XB_DESCENG
	'SA6'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B44'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo + Nro Agencia'													, ; //XB_DESCRI
	'Codigo + Nro Agencia'													, ; //XB_DESCSPA
	'Codigo + Nro Agencia'													, ; //XB_DESCENG
	''																		} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	'B44'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Codigo'																, ; //XB_DESCENG
	'A6_COD'																} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	'B44'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome Banco'															, ; //XB_DESCRI
	'Nome Banco'															, ; //XB_DESCSPA
	'Nome Banco'															, ; //XB_DESCENG
	'A6_NOME'																} ) //XB_CONTEM	
	
aAdd( aSXB, { ;
	'B44'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nro Agencia'															, ; //XB_DESCRI
	'Nro Agencia'															, ; //XB_DESCSPA
	'Nro Agencia'															, ; //XB_DESCENG
	'A6_AGENCIA'															} ) //XB_CONTEM		
	
/*aAdd( aSXB, { ;
	'B44'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Nome Agencia'															, ; //XB_DESCRI
	'Nome Agencia'															, ; //XB_DESCSPA
	'Nome Agencia'															, ; //XB_DESCENG
	'A6_NOMEAGE'															} ) //XB_CONTEM			
*/	
aAdd( aSXB, { ;
	'B44'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Nro Conta'																, ; //XB_DESCRI
	'Nro Conta'																, ; //XB_DESCSPA
	'Nro Conta'																, ; //XB_DESCENG
	'A6_NUMCON'																} ) //XB_CONTEM			
	                                        		
aAdd( aSXB, { ;
	'B44'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SA6->A6_COD'															} ) //XB_CONTEM		
	
aAdd( aSXB, { ;
	'B44'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SA6->A6_NOME'															} ) //XB_CONTEM		
	
aAdd( aSXB, { ;
	'B44'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SA6->A6_AGENCIA'														} ) //XB_CONTEM		
/*	
aAdd( aSXB, { ;
	'B44'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SA6->A6_NOMEAGE'														} ) //XB_CONTEM		
*/	
aAdd( aSXB, { ;
	'B44'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SA6->A6_NUMCON'														} ) //XB_CONTEM						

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
	IncProc("Atualizando dicionário de consultas...") 
Next i

cTexto := "Foram alteradas/criadas as seguintes consultas: "+CHR(13)+CHR(10)+cTexto+CHR(13)+CHR(10) 

Return( 'SXB : ' + cTexto  + CHR(13) + CHR(10) )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSIX  ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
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

//
// Tabela B12
//
aAdd( aSIX, { ;
	'B12'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'B12_FILIAL+B12_CODINT+B12_CODEST+B12_CODTAB'							, ; //CHAVE
	'Cd Operadora+Estado+Tabela'	  										, ; //DESCRICAO
	'Cd Operadora+Estado+Tabela'	  										, ; //DESCSPA
	'Cd Operadora+Estado+Tabela'	  										, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela BXU
//
aAdd( aSIX, { ;
	'B13'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'B13_FILIAL+B13_CODINT+B13_CODEST+B13_CODMUN+B13_CODTAB'				, ; //CHAVE
	'Cd Operadora+Estado+Municipio+Tabela'									, ; //DESCRICAO
	'Cd Operadora+Estado+Municipio+Tabela'									, ; //DESCSPA
	'Cd Operadora+Estado+Municipio+Tabela'									, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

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
		IncProc("Atualizando índices...") 
	EndIf
Next i

If lSix
	cTexto += "Índices atualizados  : "+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) 
EndIf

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
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  STR0029 SIZE 60,007 PIXEL OF oDlg ; //"Marca/Desmarca"
    	     ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
 
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER
Endif 

Return
