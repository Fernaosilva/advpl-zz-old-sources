#Include "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLSZ3  ³ Autor ³ Microsiga		     ³ Data ³ 26/02/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ 	                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPLS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDPLSZS()
Local nOpca       := 0
Local aSays       := {}, aButtons := {}   
Local aRecnoSM0   := {}  
Local lOpen       := .F.

Private nModulo   := 33 // modulo SIGAPLS
Private cMessage  := ""
Private aArqUpd	  := {}
Private aREOPEN	  := {} 
Private oMainWnd 
Private cCadastro := "Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := ""
Private cFNC      := "" 
Private cRef      := "VINCULACAO TPS - CADASTRO RDA"
Private cRef1     := ""
Private cAlias    := ''

Set Dele On

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,")	
aadd(aSays,"e demais ajustes referentes a FNC abaixo:")				
aadd(aSays,"   Chamado: " + cFnc)
aadd(aSays,"   Referência: " + cRef)	
aadd(aSays,cRef1)
aadd(aSays,"Atenção: efetuar backup dos dicionários e do banco de dados previamente ")   	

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
	If  Aviso("Compatibilizador", "Deseja confirmar o processamento do compatibilizador ?" , {"Sim","Não"}) == 1
          Processa( {|| UpdEmp( aRecnoSM0 , lOpen ) } , "Processando " , "Aguarde , processando preparação dos arquivos" , .F. ) 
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
	    
		IncProc("Atualizando dicionário de campos...")
		ProcessMessage()
		cTexto += PlsAtuSX3()
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
				
		IncProc("Atualizando dicionário de índices...")
		ProcessMessage()
		cTexto += PlsAtuSIX()
		
		//------------------------------------
		// Atualiza o dicionário SXB
		//------------------------------------
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()		
		cTexto += FSAtuSXB() 
		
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

		//Popula os dados na B84 
		PodDadB84()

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
Local aSX3           := {}
Local ni              := 0
Local nj              := 0
Local lSX3	         := .F.
Local cTexto         := ""
Local cAlias         := ""   
Local cOrdem         := ""
Local aEstrut := { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL",;
                   "X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,"X3_DESCRIC","X3_DESCSPA","X3_DESCENG",;
                   "X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
                   "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,;
                   "X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG",;
                   "X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}     

SX3->(DbSetOrder(1))
SX3->(MsSeek("B84"+"ZZ",.T.))
SX3->(DbSkip(-1))

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B84_FILIAL")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B84_FILIAL"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B84_FILIAL"' + CHR(13) + CHR(10) 
EndIf

AADD(aSX3,{"B84",;						// X3_ARQUIVO
			cOrdem,;					// X3_ORDEM
			"B84_FILIAL",;				// X3_CAMPO
			"C",;						// X3_TIPO
			FWSizeFilial(),;			// X3_TAMANHO
			00,;						// X3_DECIMAL
			"Filial      ",; 			// X3_TITULO
			"Sucursal    ",; 			// X3_TITSPA
			"Branch      ",;			// X3_TITENG
			"Filial do Sistema        ",;	// X3_DESCRIC
			"Sucursal                 ",;	// X3_DESCSPA
			"Branch of the System     ",;	// X3_DESCENG
			"@!",; 			 // X3_PICTURE
			"",; 			 // X3_VALID
			"               ",; // X3_USADO			
			"",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"þA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"N",; // X3_BROWSE
			"",; // X3_VISUAL
			"",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"033",; // X3_GRPSXG
			"",; // X3_FOLDER
			""}) // X3_PYME
cTexto += "Criação / atualização do campo B84_FILIAL" + CRLF

AADD(aSX3,{"B84",;						// X3_ARQUIVO
			NIL,;					// X3_ORDEM
			"B84_SUSEP",;				// X3_CAMPO
			NIL,;						// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;						// X3_DECIMAL
			NIL,; 			// X3_TITULO
			NIL,; 			// X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;	// X3_DESCRIC
			NIL,;	// X3_DESCSPA
			NIL,;	// X3_DESCENG
			NIL,; 			 // X3_PICTURE
			NIL,; 			 // X3_VALID
			NIL,; // X3_USADO			
			NIL,; // X3_RELACAO
			NIL,; // X3_F3
			NIL,; // X3_NIVEL
			NIL,; // X3_RESERV
			NIL,; // X3_CHECK
			NIL,; // X3_TRIGGER
			NIL,; // X3_PROPRI
			NIL,; // X3_BROWSE
			NIL,; // X3_VISUAL
			NIL,; // X3_CONTEXT
			"",; // X3_OBRIGAT
			NIL,; // X3_VLDUSER
			NIL,; // X3_CBOX
			NIL,; // X3_CBOXSPA
			NIL,; // X3_CBOXENG
			NIL,; // X3_PICTVAR
			NIL,; // X3_WHEN
			NIL,; // X3_INIBRW
			NIL,; // X3_GRPSXG
			NIL,; // X3_FOLDER
			NIL}) // X3_PYME
cTexto += "Criação / atualização do campo B84_SUSEP" + CRLF

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B84_CODIGO")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B84_CODIGO"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B84_CODIGO"' + CHR(13) + CHR(10) 
EndIf

AADD(aSX3,{"B84",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B84_CODIGO",; // X3_CAMPO
			"C",; // X3_TIPO
			6,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Codigo      ",; // X3_TITULO
			"Codigo      ",; // X3_TITSPA
			"Codigo      ",; // X3_TITENG
			"Codigo      ",; // X3_DESCRIC
			"Codigo      ",; // X3_DESCSPA
			"Codigo      ",; // X3_DESCENG
			"@!",; 			 // X3_PICTURE
			"",; 			 // X3_VALID
			"               ",; // X3_USADO			
			"",; // X3_RELACAO
			"",; // X3_F3
			00,; // X3_NIVEL
			"þA",; // X3_RESERV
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
			""}) // X3_PYME
cTexto += "Criação / atualização do campo B84_CODIGO" + CRLF

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B84_CODINT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B84_CODINT"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B84_CODINT"' + CHR(13) + CHR(10) 
EndIf

AADD(aSX3,{"B84",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B84_CODINT",; // X3_CAMPO
			"C",; // X3_TIPO
			4,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Operadora   ",; // X3_TITULO
			"Operadora   ",; // X3_TITSPA
			"Operadora   ",; // X3_TITENG
			"Operadora   ",; // X3_DESCRIC
			"Operadora   ",; // X3_DESCSPA
			"Operadora   ",; // X3_DESCENG
			"@!",; 			 // X3_PICTURE
			"",; 			 // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO			
			"PLSINTPAD(RETCODUSR())",; // X3_RELACAO
			"B89PLS",; // X3_F3
			00,; // X3_NIVEL
			"þA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"S",; // X3_BROWSE
			"V",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"€",; // X3_OBRIGAT
			"PlsZero() .And. ExistCpo('BI3',M->B84_CODINT,1)",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			""}) // X3_PYME
cTexto += "Criação / atualização do campo B84_CODINT" + CRLF

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B84_CODLOC")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B84_CODLOC"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B84_CODLOC"' + CHR(13) + CHR(10) 
EndIf

AADD(aSX3,{"B84",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B84_CODLOC",; // X3_CAMPO
			"C",; // X3_TIPO
			3,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Codigo Local",; // X3_TITULO
			"Codigo Local",; // X3_TITSPA
			"Codigo Local",; // X3_TITENG
			"Codigo da Localidade     ",; // X3_DESCRIC
			"Codigo da Localidade     ",; // X3_DESCSPA
			"Codigo da Localidade     ",; // X3_DESCENG
			"@!",; 			 // X3_PICTURE
			"",; 			 // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO			
			"CCODLOC",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"þA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"S",; // X3_BROWSE
			"V",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"€",; // X3_OBRIGAT
			"TEXTO()",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			""}) // X3_PYME
cTexto += "Criação / atualização do campo B84_CODLOC" + CRLF

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B84_LOCAL")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B84_LOCAL"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B84_LOCAL"' + CHR(13) + CHR(10) 
EndIf

AADD(aSX3,{"B84",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B84_LOCAL",; // X3_CAMPO
			"C",; // X3_TIPO
			3,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Local       ",; // X3_TITULO
			"Local       ",; // X3_TITSPA
			"Local       ",; // X3_TITENG
			"Codigo Localidade        ",; // X3_DESCRIC
			"Codigo Localidade        ",; // X3_DESCSPA
			"Codigo Localidade        ",; // X3_DESCENG
			"@!",; 			 // X3_PICTURE
			"",; 			 // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO			
			"CLOCAL",; // X3_RELACAO
			"BHTPLS",; // X3_F3
			01,; // X3_NIVEL
			"þA",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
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
			""}) // X3_PYME
cTexto += "Criação / atualização do campo B84_LOCAL" + CRLF

ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))	
dBSelectArea("SX3")	
For nI:= 1 To Len(aSX3)
		
	If !Empty(aSX3[nI][1])
		If !dbSeek(aSX3[nI,3])
			RecLock("SX3",.T.)
		Else
			RecLock("SX3",.F.)
		EndIf
		lSX3	:= .T.
		If !(aSX3[nI,1]$cAlias)
			cAlias += CHR(13)+CHR(10)+aSX3[nI,1]+CHR(13)+CHR(10)                                            
			aAdd(aArqUpd,aSX3[nI,1])
		EndIf
		For nJ:=1 To Len(aSX3[nI])
			If nJ < 37
				If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] != Nil
					FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
				EndIf              
				If aEstrut[nJ] == "L_DELETED"
					If Len(aSX3[nI]) == nJ .and. aSX3[nI,nJ] != Nil .and. aSX3[nI,nJ] == .T.
						DbDelete()
					 Endif
				Endif
			Else 
				PutHelp("P"+aSX3[nI,3],aSX3[nI,37],aSX3[nI,37],aSX3[nI,37],.T.)	
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionário de Dados...") 
	EndIf
next nI         

Return(cTexto)       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSIX ³ Autor ³ Leonardo Candido     ³ Data ³ 16/02/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos indices SIX		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDPLSDO		                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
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

aAdd(aSIX,{	'B84',; 								// INDICE
			'2',;		   							// ORDEM
			'B84_FILIAL+B84_CODIGO+B84_CODINT+B84_CODLOC+B84_LOCAL+B84_CODPRO+B84_VERSAO+B84_SUSEP',;	// CHAVE
			"Codigo+Operadora+Codigo Local+Local+Cod Prod+Versao+Nr. Reg. ANS",;		// DESCRICAO
			"Codigo+Operadora+Codigo Local+Local+Cod Prod+Versao+Nr. Reg. ANS",;		// DESCSPA
			"Codigo+Operadora+Codigo Local+Local+Cod Prod+Versao+Nr. Reg. ANS",;		// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})//SHOWPESQ
			
ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

cTexto += "Indices atualizados  : "+CHR(13)+CHR(10)  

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
		IncProc("Atualizando dicionário de indices...") 
	EndIf
Next i

Return(cTexto+CHR(13)+CHR(10))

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
Local bCode		:= {|| oDlg:End() , Processa( {|lEnd| PLSProc( @lEnd , aRecnoSM0 , lOpen ) } , "Processando " , "Aguarde , processando preparação dos arquivos" , .F. ) }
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


Static Function PodDadB84()
Local cQuery 	:= ""
Local cCodigo	:= ""
Local cCodInt	:= ""
Local cCodPro	:= ""

cQuery := "Select Distinct(BB8_CNES),BB8_CODLOC,BB8_LOCAL,B84.B84_CODIGO,B83.B83_CODINT,B84.B84_CODPRO  "+CRLF
cQuery += " FROM " + CRLF 
cQuery += retSQLName("B83") + " B83 INNER JOIN " + CRLF
cQuery += retSQLName("B84") + " B84 ON " + CRLF
cQuery += " B83.B83_FILIAL = B84.B84_FILIAL AND " + CRLF
cQuery += "B83.B83_CODIGO = B84.B84_CODIGO AND " + CRLF
cQuery += "B83.B83_CODINT = B84.B84_CODINT AND " + CRLF
cQuery += "B83.D_E_L_E_T_ = '' INNER JOIN " + CRLF

cQuery += retSQLName("BB8") + " BB8 ON "+CRLF
cQuery += " BB8.BB8_FILIAL = B83.B83_FILIAL AND "+CRLF
cQuery += " BB8.BB8_CNES = B83.B83_CNES AND " + CRLF
cQuery += " BB8.D_E_L_E_T_ = '' "

cQuery += " WHERE "+CRLF
cQuery += " B83.D_E_L_E_T_ = '' " + CRLF
cQuery += " ORDER BY B84.B84_CODIGO 

cQuery := ChangeQuery( cQuery )

IIF(Select("QRYTRB")>0,QRYTRB->(DbCloseArea()),Nil)
DbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRYTRB", .F., .F.)

B84->(DbSetOrder(1)) //_FILIAL, _CODIGO, _CODINT, _CODPRO, _VERSAO, _SUSEP

If  QRYTRB->(!EOF())
	While QRYTRB->(!EOF())
		cCodigo	:= QRYTRB->B84_CODIGO
		cCodInt	:= QRYTRB->B83_CODINT
		cCodPro	:= QRYTRB->B84_CODPRO
		
		while( QRYTRB->( xFilial("B84")+B84_CODIGO+B83_CODINT+B84_CODPRO ) == xFilial("B84")+cCodigo+cCodInt+cCodPro )
			//While B84->(xFilial()+QRYTRB->(B84_CODIGO+B83_CODINT+B84_CODPRO)) == xFilial("B84")+cCodigo+cCodInt+cCodPro
			If B84->(MsSeek(xFilial("B84")+QRYTRB->(B84_CODIGO+B83_CODINT+B84_CODPRO)))
				B84->(RecLock("B84",.F.))
				B84->B84_CODLOC := QRYTRB->BB8_CODLOC
				B84->B84_LOCAL := QRYTRB->BB8_LOCAL
				B84->(MsUnLock())				
			EndIF
		QRYTRB->(DbSkip())
		EndDo
	EndDo
Else
	MSGALERT( "Atenção", "Não foram encontrados registros para ser exportados" )
EndIf

Return()



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FSAtuSXB   ³ Autor ³Luciano Aparecido     ³ Data ³25/10/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSXB()

Local aSXB   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
Local cAlias    := "" 
Local cTexto   	:= "" 

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}

AADD(aSXB,{"BI3RPS","1","01","DB","Produto RPS","Produto RPS","Produto RPS",'BI3                                                                                                                                                                                                                                                       ',''})
AADD(aSXB,{"BI3RPS","2","01","01","Operadora + Codigo ","Codigo + Operadora  ","Code + Operator ",'                                                                                                                                                                                                                                                          ',''})
AADD(aSXB,{"BI3RPS","4","01","01","Codigo       ","Codigo         ","Code          ",'BI3_CODIGO                                                                                                                                                                                                                                                ',''})
AADD(aSXB,{"BI3RPS","4","01","02","Produto         ","Producto         ","Product         ",'BI3_DESCRI                                                                                                                                                                                                                                                ',''})
AADD(aSXB,{"BI3RPS","4","01","03","Operadora           ","Operadora         ","Operator            ",'BI3_CODINT                                                                                                                                                                                                                                                   ',''})
AADD(aSXB,{"BI3RPS","4","01","04","Versao           ","Version              ","Version             ",'BI3_VERSAO                                                                                                                                                                                                                                              ',''})
AADD(aSXB,{"BI3RPS","4","01","05","Nr. Reg. ANS         ","Nr. Reg. ANS         ","ANS reg. nbr      ",'BI3_SUSEP                                                                                                                                                                                                                                                ',''})
AADD(aSXB,{"BI3RPS","4","01","06","Segmentacao          ","Segmentacion         ","Segment           ",'BI3_CODSEG                                                                                                                                                                                                                                                  ',''})
AADD(aSXB,{"BI3RPS","5","01","  ","                    ","                    ","                    ",'BI3->BI3_CODIGO                                                                                                                                                                                                                               ',''})
AADD(aSXB,{"BI3RPS","5","02","  ","                    ","                    ","                    ",'BI3->BI3_DESCRI                                                                                                                                                                                                                              ',''})
AADD(aSXB,{"BI3RPS","5","03","  ","                    ","                    ","                    ",'BI3->BI3_CODINT                                                                                                                                                                                                                               ',''})
AADD(aSXB,{"BI3RPS","5","04","  ","                    ","                    ","                    ",'BI3->BI3_VERSAO                                                                                                                                                                                                                               ',''})
AADD(aSXB,{"BI3RPS","5","05","  ","                    ","                    ","                    ",'cCodLoc',''})
AADD(aSXB,{"BI3RPS","5","06","  ","                    ","                    ","                    ",'BI3->BI3_SUSEP                                                                                                                                                                                                                              ',''})
AADD(aSXB,{"BI3RPS","5","07","  ","                    ","                    ","                    ",'cLocal',''})
AADD(aSXB,{"BI3RPS","5","08","  ","                    ","                    ","                    ",'BI3->BI3_CODSEG                                                                                                                                                                                                                             ',''})
AADD(aSXB,{"BI3RPS","5","09","  ","                    ","                    ","                    ",'BI6->BI6_DESCRI                                                                                                                                                                                                                             ',''})

AADD(aSXB,{"B52PLS","1","01","DB","Segmentacoes        ","Segmentaciones      ","Segmentations       ",'BI6',''})
AADD(aSXB,{"B52PLS","2","01","01","Codigo              ","Codigo              ","Code                ",'',''})
AADD(aSXB,{"B52PLS","2","02","02","Descricao           ","Descripcion         ","Description         ",'',''})
AADD(aSXB,{"B52PLS","3","01","01","Cadastra Novo       ","Incluye Nuevo       ","Add New             ",'01',''})
AADD(aSXB,{"B52PLS","4","01","01","Codigo              ","Codigo              ","Code                ",'BI6->BI6_CODSEG',''})
AADD(aSXB,{"B52PLS","4","01","02","Descricao           ","Descripcion         ","Description         ",'BI6->BI6_DESCRI',''})
AADD(aSXB,{"B52PLS","4","02","01","Codigo              ","Codigo              ","Code                ",'BI6->BI6_CODSEG',''})
AADD(aSXB,{"B52PLS","4","02","02","Descricao           ","Descripcion         ","Description         ",'BI6->BI6_DESCRI',''})
AADD(aSXB,{"B52PLS","5","01","  ","                    ","                    ","                    ",'BI6->BI6_CODSEG',''})
AADD(aSXB,{"B52PLS","5","02","  ","                    ","                    ","                    ",'BI6->BI6_DESCRI',''})

ProcRegua(Len(aSXB))

dbSelectArea("SXB")
SXB->(DbSetOrder(1))
For i:= 1 To Len(aSXB)
	If  !Empty(aSXB[i][1])
		If  SXB->(dbSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4]))
			SXB->(RecLock("SXB",.F.))
		Else
			SXB->(RecLock("SXB",.T.))
		Endif
		
		lSXB	:= .T.
		If !(aSXB[i,1]$cAlias)
			cAlias += aSXB[i,1]+"/"
		EndIf

		For j:=1 To Len(aSXB[i])
			If !Empty(FieldName(FieldPos(aEstrut[j]))) .And. aSXB[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
			EndIf
		Next j

		dbCommit()
		SXB->(MsUnLock())
		IncProc("Atualizando Dicionario de Dados...("+aSXB[i,1]+")")
		ProcessMessage()
	EndIf
Next i

If lSXB
	cTexto += 'Consultas criadas para as seguintes tabelas '+cAlias+CHR(13)+CHR(10)
EndIf

Return(cTexto)