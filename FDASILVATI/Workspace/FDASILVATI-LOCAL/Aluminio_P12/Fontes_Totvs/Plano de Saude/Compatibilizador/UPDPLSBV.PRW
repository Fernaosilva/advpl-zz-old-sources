#Include "PROTHEUS.CH"
#Include "UPDGHPAD.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLSBV  ³ Autor ³ Microsiga	        ³ Data ³ 13/08/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ 	                                                         ³±±
±±³          ³ 												        			   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPLS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function UPDPLSBV()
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
Private cCompat   := ""
Private cFNC      := "TQEEIQ" 
Private cRef      := "CRIAÇÃO DE CAMPOS PARA A GUIA DE PRORROGAÇÃO DE INTERNAÇÃO ."
Private cRef1     := ""
Private cAlias    := ""

Set Dele On

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0002)				//"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,STR0003)				//"e demais ajustes referentes a FNC abaixo:"
aadd(aSays,"   Chamado: " + cFnc)
aadd(aSays,STR0004 + cRef)		//"   Referência: "
aadd(aSays,cRef1)
aadd(aSays,STR0005)   			//"Atenção: efetuar backup dos dicionários e do banco de dados previamente "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta botoes para janela de processamento                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
aadd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe janela de processamento                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FormBatch( cCadastro , aSays , aButtons ,, 230 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa                                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  nOpca == 1
	If  Aviso(STR0006, STR0007, {"Sim","Não"}) == 1
          Processa( {|| UpdEmp( aRecnoSM0 , lOpen ) } , STR0008 , STR0009 , .F. ) //"Processando", "Aguarde , processando preparação dos arquivos"
    Endif
Endif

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

Static Function PLSProc( lEnd , aRecnoSM0 , lOpen )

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
		cTexto += "Grupo Empresa: " + aRecnoSM0[nI][2] + CHR(13) + CHR(10)
		
		ProcRegua(8)
		
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()
		
        cTexto += PlsAtuSX3()
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
  
//        cTexto += PLSAtuSXB()
//		cTexto += Replicate("-",128)+CHR(13)+CHR(10)

	    	// Atualiza SX7
		    cTexto += PLSAtuSX7()

		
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
Static Function PLSAtuSX3()
Local aSX3      := {}
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX3->X3_CAMPO )
Local cAlias    := ''
Local cAliasAtu := ''
Local lChumbs	:= .T.
Local cTexto    := 'Inicio da Atualizacao do SX3' + CRLF + CRLF


Local aEstrut := { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL",;
                   "X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,"X3_DESCRIC","X3_DESCSPA","X3_DESCENG",;
                   "X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
                   "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,;
                   "X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG",;
                   "X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME",;
                   "X3_IDXSRV","X3_ORTOGRA" ,"X3_IDXFLD"}     




SX3->(DbSetOrder(1))	
SX3->(MsSeek("BQV"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BQV"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
EndIf             



SX3->(DbSetOrder(2))

If !SX3->(MsSeek("BQV_REGSOL"))
	aAdd( aSX3, { ;
		'BQV'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'BQV_REGSOL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		15																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'C.R. Solic. '															, ; //X3_TITULO
		'C.R. Solic. '															, ; //X3_TITSPA
		'C.R. Solic. '															, ; //X3_TITENG
		'Cod.Reg.Solic.'															, ; //X3_DESCRIC
		'Cod.Reg.Solic.'															, ; //X3_DESCSPA
		'Cod.Reg.Solic.'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("BB0",M->BQV_REGSOL,1)'										, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'BB0PLS'																, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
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
	
			
	    cTexto += 'Criado o campo "BQV_REGSOL" com sucesso' + CHR(13) + CHR(10)     
EndIf 


If !SX3->(MsSeek("BQV_NOMSOL"))     
	cOrdem := Soma1(SX3->X3_ORDEM,2)
	aAdd( aSX3, { ;
		'BQV'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'BQV_NOMSOL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Solicitante '															, ; //X3_TITULO
		'Solicitante '															, ; //X3_TITSPA
		'Solicitante '															, ; //X3_TITENG
		'Solicitante '															, ; //X3_DESCRIC
		'Solicitante '															, ; //X3_DESCSPA
		'Solicitante '															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'If(!INCLUI,Posicione("BB0",1,xFilial("BB0")+BQV->BQV_REGSOL,"BB0_NOME")," ")   '																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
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
	
			
	    cTexto += 'Criado o campo "BQV_NOMSOL" com sucesso' + CHR(13) + CHR(10)     
EndIf 




If !SX3->(MsSeek("BQV_GUIPRE"))          
	cOrdem := Soma1(SX3->X3_ORDEM,2)
	aAdd( aSX3, { ;
		'BQV'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'BQV_GUIPRE'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		20																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nr.Gui.Pres.'															, ; //X3_TITULO
		'Nr.Gui.Pres.'															, ; //X3_TITSPA
		'Nr.Gui.Pres.'															, ; //X3_TITENG
		'Nr.Gui.Pres.'															, ; //X3_DESCRIC
		'Nr.Gui.Pres.'															, ; //X3_DESCSPA
		'Nr.Gui.Pres.'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''									   									, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''														 				, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		'S'																		, ; //X3_PROPRI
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
	
			
	    cTexto += 'Criado o campo "BQV_GUIPRE" com sucesso' + CHR(13) + CHR(10)     
EndIf 


If !SX3->(MsSeek("BQV_CODMEM"))          
	cOrdem := Soma1(SX3->X3_ORDEM,2)
	aAdd( aSX3, { ;
		'BQV'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'BQV_CODMEM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		06																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Codigo Memo '															, ; //X3_TITULO
		'Codigo Memo '															, ; //X3_TITSPA
		'Codigo Memo '															, ; //X3_TITENG
		'Codigo Memo '															, ; //X3_DESCRIC
		'Codigo Memo '															, ; //X3_DESCSPA
		'Codigo Memo '															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''									   									, ; //X3_VALID
		''																		, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''														 				, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		'S'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		} ) //X3_PYME
	    cTexto += 'Criado o campo "BQV_CODMEM" com sucesso' + CHR(13) + CHR(10)     
EndIf 



If !SX3->(MsSeek("BQV_MEMO1"))          
	cOrdem := Soma1(SX3->X3_ORDEM,2)
	aAdd( aSX3, { ;
		'BQV'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'BQV_MEMO1'																, ; //X3_CAMPO
		'M'																		, ; //X3_TIPO
		80																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Indic.Clini.'															, ; //X3_TITULO
		'Indic.Clini.'															, ; //X3_TITSPA
		'Indic.Clini.'															, ; //X3_TITENG
		'Indic.Clini.'															, ; //X3_DESCRIC
		'Indic.Clini.'															, ; //X3_DESCSPA
		'Indic.Clini.'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''									   									, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'If(!INCLUI,MSMM(BQV->BQV_CODMEM),"")'									, ; //X3_RELACAO
		''														 				, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		'S'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'R'																		, ; //X3_VISUAL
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
		''																		} ) //X3_PYME
	    cTexto += 'Criado o campo "BQV_MEMO1" com sucesso' + CHR(13) + CHR(10)     
EndIf 


SX3->(DbSetOrder(1))	
SX3->(MsSeek("BD5"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BD5"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
EndIf             


If !SX3->(MsSeek("BD5_CNES"))          
	cOrdem := Soma1(SX3->X3_ORDEM,2)
	aAdd( aSX3, { ;
		'BD5'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'BD5_CNES'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		07																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'CNES        '															, ; //X3_TITULO
		'CNES        '															, ; //X3_TITSPA
		'CNES        '															, ; //X3_TITENG
		'Cod. CNES Contratado'													, ; //X3_DESCRIC
		'Cod. CNES Contratado'													, ; //X3_DESCSPA
		'Cod. CNES Contratado'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''									   									, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''								   										, ; //X3_RELACAO
		''														 				, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		'1'																		, ; //X3_FOLDER
		''																		} ) //X3_PYME
	    cTexto += 'Criado o campo "BD5_CNES" com sucesso' + CHR(13) + CHR(10)     
EndIf 


SX3->(DbSetOrder(1))	
SX3->(MsSeek("BE4"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BE4"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
EndIf             


If !SX3->(MsSeek("BE4_CNES"))          
	cOrdem := Soma1(SX3->X3_ORDEM,2)
	aAdd( aSX3, { ;
		'BE4'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'BE4_CNES'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		07																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'CNES        '															, ; //X3_TITULO
		'CNES        '															, ; //X3_TITSPA
		'CNES        '															, ; //X3_TITENG
		'Cod. CNES Contratado'													, ; //X3_DESCRIC
		'Cod. CNES Contratado'													, ; //X3_DESCSPA
		'Cod. CNES Contratado'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''									   									, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''								   										, ; //X3_RELACAO
		''														 				, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		'1'																		, ; //X3_FOLDER
		''																		} ) //X3_PYME
	    cTexto += 'Criado o campo "BE4_CNES" com sucesso' + CHR(13) + CHR(10)     
EndIf 




dbSelectArea( 'SX3' )
dbSetOrder( 2 )
cAliasAtu := ''

For nI := 1 To Len( aSX3 )
	
	SX3->( dbSetOrder( 2 ) )
	
	If !SX3->( dbSeek( PadR( aSX3[nI][3], nTamSeek ) ) )
		
		If !( aSX3[nI][1] $ cAlias )
			cAlias += aSX3[nI][1] + '/'
			aAdd( aArqUpd, aSX3[nI][1] )
		EndIf
		
		//
		// Busca ultima ocorrencia do alias
		//
		If ( aSX3[nI][1] <> cAliasAtu )
			cSeqAtu   := '00'
			cAliasAtu := aSX3[nI][1]
			
			dbSetOrder( 1 )
			SX3->( dbSeek( cAliasAtu + 'ZZ', .T. ) )
			dbSkip( -1 )
			
			If ( SX3->X3_ARQUIVO == cAliasAtu )
				cSeqAtu := X3_ORDEM
			EndIf
		EndIf
		
		cSeqAtu := Soma1( cSeqAtu )
		
		RecLock( 'SX3', .T. )
		For nJ := 1 To Len( aSX3[nI] )
			If     nJ == 2    // Ordem
				FieldPut( FieldPos( aEstrut[nJ] ), cSeqAtu )
				
			ElseIf FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
				
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
		
		cTexto += 'Criado o campo ' + aSX3[nI][3] + CRLF
		
	Else
		
		//
		// Verifica todos os campos
		//
		For nJ := 1 To Len( aSX3[nI] )
			
			//
			// Se o campo estiver diferente da estrutura
			//
			If aEstrut[nJ] == SX3->( FieldName( nJ ) ) .AND. ;
				PadR( StrTran( AllToChar( SX3->( FieldGet( nJ ) ) ), ' ', '' ), 250 ) <> ;
				PadR( StrTran( AllToChar( aSX3[nI][nJ] )           , ' ', '' ), 250 ) .AND. ;
				AllTrim( SX3->( FieldName( nJ ) ) ) <> 'X3_ORDEM' .AND. aSX3[nI][nJ] <> NIL			//AllTrim( AllToChar( aSX3[nI][nJ]) ) # ''
				
				If lChumbs
						cTexto += 'Alterado o campo ' + aSX3[nI][3] + CRLF
						cTexto += '   ' + PadR( SX3->( FieldName( nJ ) ), 10 ) + ' de [' + AllToChar( SX3->( FieldGet( nJ ) ) ) + ']' + CRLF
						cTexto += '            para [' + AllToChar( aSX3[nI][nJ] )          + ']' + CRLF + CRLF
						
						RecLock( 'SX3', .F. )
						FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
						dbCommit()
						MsUnLock()		
				
				Else
					If ApMsgNoYes( 'O campo ' + aSX3[nI][3] + ' está com o ' + SX3->( FieldName( nJ ) ) + ;
						' com o conteúdo' + CRLF + ;
						'[' + RTrim( AllToChar( SX3->( FieldGet( nJ ) ) ) ) + ']' + CRLF + ;
						'que será substituido pelo NOVO conteúdo' + CRLF + ;
						'[' + RTrim( AllToChar( aSX3[nI][nJ] ) ) + ']' + CRLF + ;
						'Deseja substituir ? ', 'Confirmar substituição de conteúdo' )
						
						cTexto += 'Alterado o campo ' + aSX3[nI][3] + CRLF
						cTexto += '   ' + PadR( SX3->( FieldName( nJ ) ), 10 ) + ' de [' + AllToChar( SX3->( FieldGet( nJ ) ) ) + ']' + CRLF
						cTexto += '            para [' + AllToChar( aSX3[nI][nJ] )          + ']' + CRLF + CRLF
						
						RecLock( 'SX3', .F. )
						FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
						dbCommit()
						MsUnLock()
						
					EndIf
				EndIf
				If !( aSX3[nI][1] $ cAlias )
					cAlias += aSX3[nI][1] + '/'
					aAdd( aArqUpd, aSX3[nI][1] )
				EndIf						
							
			EndIf			

		Next
		
	EndIf
	
	//oProcess:IncRegua2( 'Atualizando Campos de Tabelas (SX3)...' )
	
Next nI

cTexto += CRLF + 'Final da Atualizacao do SX3' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return cTexto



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

Static Function UpdEmp( aRecnoSM0 , lOpen )
		
Local cVar		:= Nil
Local oDlg		:= Nil
Local cTitulo	:= "Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark		:= .F.
Local oOk		:= LoadBitmap( GetResources() , "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo		:= LoadBitmap( GetResources() , "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk		:= Nil
Local bCode		:= {|| oDlg:End() , Processa( {|lEnd| PLSProc( @lEnd , aRecnoSM0 , lOpen ) } , STR0008 , STR0009 , .F. ) }
Local nI		:=0
Local aRecSM0	:={}

Private lChk	:= .F.
Private oLbx	:= Nil


If ( lOpen := MyOpenSm0Ex() )

	dbSelectArea("SM0")
	dbGotop()
		
	aRecSM0:=FWLoadSM0()		

	For nI := 1 to  len(aRecSM0)
		Aadd(aRecnoSM0,{lMark,aRecSM0[nI][1],aRecSM0[nI][6],aRecSM0[nI][2],aRecSM0[nI][3],aRecSM0[nI][4],aRecSM0[nI][5],aRecSM0[nI][7],aRecSM0[nI][12]})
	Next nI 

	If Len( aRecnoSM0 ) == 0
   		Aviso( cTitulo, "Não existem bancos a consultar...", {"Ok"} )
	   	Return()
	Endif

	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
   
	@ 10,10	LISTBOX oLbx VAR cVar FIELDS HEADER " ","Grupo Emp","Descricao", "Codigo","Empresa","Unidade","Filial","Descricao","Recno" SIZE 430,095 OF oDlg PIXEL ;
			ON dblClick( aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1] , oLbx:Refresh() )

	oLbx:SetArray( aRecnoSM0 )
	oLbx:bLine := {|| {Iif(	aRecnoSM0[oLbx:nAt,1],oOk,oNo)			,;
    	                   	aRecnoSM0[oLbx:nAt,2]					,;
        	               	aRecnoSM0[oLbx:nAt,3]					,;
            	           	aRecnoSM0[oLbx:nAt,4]					,;
                	       	aRecnoSM0[oLbx:nAt,5]					,;
                    	   	aRecnoSM0[oLbx:nAt,6]					,;
	                       	aRecnoSM0[oLbx:nAt,7]					,;
    	                   	aRecnoSM0[oLbx:nAt,8]					,;
        	               	Alltrim(Str(aRecnoSM0[oLbx:nAt,9]))	}}
     
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT "Marca/Desmarca" SIZE 60,007 PIXEL OF oDlg ON CLICK( aEval( aRecnoSM0 , {|x| x[1] := lChk } ) , oLbx:Refresh() )
 
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	
	ACTIVATE MSDIALOG oDlg CENTER
	
Endif 

Return()     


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
// Campo BYW_DATINI
//
aAdd( aSX7, { ;
	'BQV_REGSOL'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'BQV_NOMSOL:=  BB0->BB0_NOME'   									, ; //X7_REGRA
	'BQV_NOMSOL'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	'BB0'																	, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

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

 

