#Include "PROTHEUS.CH"
#Include "UPDGHPAD.CH"
//
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLS9Y  ³ Autor ³ Microsiga		     ³ Data ³ 16/10/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ 	                                                           ³±±
±±³          ³ 															   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPLS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function UPDPLS9Y()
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
Private cFNC      := "TEUS65"
Private cRef      := "Criação de campos para Lote de pagamento 2.0      "
Set Dele On

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0002)				//"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,STR0003)				//"e demais ajustes referentes a FNC abaixo:"
aadd(aSays,"   FNC: " + cFnc)
aadd(aSays,STR0004 + cRef)		//"   Referência: "
aadd(aSays," ")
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
		cTexto += PLSAtuSX3() 
		
		IncProc("Atualizando Indices...")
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
±±³Fun‡…o    ³PlsAtuSX3 ³ Autor ³ Luciano Aparecido     ³ Data ³ 14/11/07 ³±±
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
Local aEstrut := { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL",;
                   "X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,"X3_DESCRIC","X3_DESCSPA","X3_DESCENG",;
                   "X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
                   "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,;
                   "X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG",;
                   "X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}
                   


DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BLR"+"ZZ",.T.))
SX3->(DbSkip(-1))       	
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BLR"
    cOrdem := Soma1(SX3->X3_ORDEM)
    aAdd(aSX3,{	"BLR",;							// Arquivo
			cOrdem,;	   						// Ordem
			"BLR_TES",;						// Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Tipo Entrada ",;					// Titulo
			"Tipo Entrada ",;		   			// Titulo SPA
			"Tipo Entrada  ",;					// Titulo ENG
			"Tipo de Entrada          ",;    	// Descricao
			"Tipo de Entrada          ",;	 	// Descricao SPA
			"Tipo de Entrada          ",;		// Descricao ENG
			"@9",;								// Picture
			"existcpo('SF4').And. MaAvalTes('E',M->BLR_TES)",;	     			// Valid
			'€€€€€€€€€€€€€€ ',;					// Usado
			"",;  				           		// Relacao
			"SF4",;								// F3
			1,;									// Nivel
	   		"",;	     		   				// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S",;				     			// PYME        
			{"Tipo de Entrada"}})				// HELP 
    cTexto += 'Foi incluído o campo "BLR_TES" com sucesso' + CHR(13) + CHR(10)    
Endif

DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BLR"+"ZZ",.T.))
SX3->(DbSkip(-1))       	


If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BLR"
    
    cOrdem := Soma1(cOrdem)
    aAdd(aSX3,{	"BLR",;							// Arquivo
			cOrdem,;	   						// Ordem
			"BLR_CODPRO",;						// Campo
			"C",;								// Tipo
			 30,;								// Tamanho
			 0,;								// Decimal
			"Produto       ",;					// Titulo
			"Produto       ",;		   			// Titulo SPA
			"Produto       ",;					// Titulo ENG
			"Produto                  ",;    	// Descricao
			"Produto                  ",;	 	// Descricao SPA
			"Produto                  ",;		// Descricao ENG
			"@!",;								// Picture
			"ExistCpo('SB1')",;	     			// Valid
			'€€€€€€€€€€€€€€ ',;					// Usado
			"",;  				           		// Relacao
			"SB1",;								// F3
			1,;									// Nivel
	   		"",;	     		   				// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"A",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"030",;								// SXG
			"1",;				   				// Folder			
			"S",;			     				// PYME        
			{"Produto ERP"}})				// HELP 
    cTexto += 'Foi incluído o campo "BLR_CODPRO" com sucesso' + CHR(13) + CHR(10)    
Endif



DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BLS"+"ZZ",.T.))
SX3->(DbSkip(-1))       	
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BLS"
                                               
    cOrdem := Soma1(SX3->X3_ORDEM)
    aAdd(aSX3,{	"BLS",;							// Arquivo
			cOrdem,;	   						// Ordem
			"BLS_TES",;						// Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Tipo Entrada ",;					// Titulo
			"Tipo Entrada ",;		   			// Titulo SPA
			"Tipo Entrada  ",;					// Titulo ENG
			"Tipo de Entrada          ",;    	// Descricao
			"Tipo de Entrada          ",;	 	// Descricao SPA
			"Tipo de Entrada          ",;		// Descricao ENG
			"@9",;								// Picture
			"existcpo('SF4').And. MaAvalTes('E',M->BLS_TES)",;// Valid
			'€€€€€€€€€€€€€€ ',;					// Usado
			"",;  				           		// Relacao
			"SF4",;								// F3
			1,;									// Nivel
	   		"",;	     		   				// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"A",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S",;				     			// PYME        
			{"Tipo de Entrada"}})				// HELP 
    cTexto += 'Foi incluído o campo "BLS_TES" com sucesso' + CHR(13) + CHR(10)    
Endif


DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BBB"+"ZZ",.T.))
SX3->(DbSkip(-1))       	
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BBB"
                                               
    cOrdem := Soma1(SX3->X3_ORDEM)
    aAdd(aSX3,{	"BBB",;							// Arquivo
			cOrdem,;	   						// Ordem
			"BBB_TES",;						// Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Tipo Entrada ",;					// Titulo
			"Tipo Entrada ",;		   			// Titulo SPA
			"Tipo Entrada  ",;					// Titulo ENG
			"Tipo de Entrada          ",;    	// Descricao
			"Tipo de Entrada          ",;	 	// Descricao SPA
			"Tipo de Entrada          ",;		// Descricao ENG
			"@9",;								// Picture
			"Existcpo('SF4') .AND. MaAvalTes('E',M->BBB_TES)",;	     			// Valid
			'€€€€€€€€€€€€€€ ',;					// Usado
			"",;  				           		// Relacao
			"SF4",;								// F3
			1,;									// Nivel
	   		"",;	     		   				// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"A",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S",;				     			// PYME        
			{"Tipo de Entrada"}})				// HELP 
    cTexto += 'Foi incluído o campo "BBB_TES" com sucesso' + CHR(13) + CHR(10)    
Endif


DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BGQ"+"ZZ",.T.))
SX3->(DbSkip(-1))       	
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BGQ"
                                               
    
    cOrdem := Soma1(SX3->X3_ORDEM)
    aAdd(aSX3,{	"BGQ",;							// Arquivo
			cOrdem,;	   						// Ordem
			"BGQ_TES",;						// Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Tipo Entrada ",;					// Titulo
			"Tipo Entrada ",;		   			// Titulo SPA
			"Tipo Entrada  ",;					// Titulo ENG
			"Tipo de Entrada          ",;    	// Descricao
			"Tipo de Entrada          ",;	 	// Descricao SPA
			"Tipo de Entrada          ",;		// Descricao ENG
			"@9",;								// Picture
			"Existcpo('SF4') .And. MaAvalTes('E',M->BGQ_TES)",;	     			// Valid
			'€€€€€€€€€€€€€€ ',;					// Usado
			"",;  				           		// Relacao
			"SF4",;								// F3
			1,;									// Nivel
	   		"",;	     		   				// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"A",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S",;				     			// PYME        
			{"Tipo de Entrada"}})				// HELP 
    cTexto += 'Foi incluído o campo "BGQ_TES" com sucesso' + CHR(13) + CHR(10)    
Endif





DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("SC7"+"ZZ",.T.))
SX3->(DbSkip(-1))       	      

cOrdem := SX3->X3_ORDEM

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SC7"
    cOrdem := Soma1(cOrdem)
    aAdd(aSX3,{	"SC7",;										// Arquivo
			cOrdem,;	   									// Ordem
			"C7_BASECSL",;									// Campo
			"N",;											// Tipo
			 14,;											// Tamanho
			 2,;											// Decimal
			"Base CSLL    ",;								// Titulo
			"Base CSLL    ",;		   						// Titulo SPA
			"Base CSLL    ",;								// Titulo ENG
			"Base CSLL   			  ",;    				// Descricao
			"Base CSLL   			  ",;	 				// Descricao SPA
			"Base CSLL   			  ",;					// Descricao ENG
			"@E 99,999,999,999.99"    ,;						// Picture
			'MaFisRef("IT_BASECSL","MT120",M->C7_BASECSL)',;	// Valid
			'€€€€€€€€€€€€€€ ',;								// Usado
			"",;  				           					// Relacao
			"",;											// F3
			0,;												// Nivel
	   		"şA",;	     		   				// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"S",;				     			// PYME        
			{"Base CSLL"}})				// HELP 
    cTexto += 'Foi incluído o campo "C7_BASECSL" com sucesso' + CHR(13) + CHR(10)    
Endif





DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("SC7"+"ZZ",.T.))
SX3->(DbSkip(-1))       	
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SC7"
    
    cOrdem := Soma1(cOrdem)
    aAdd(aSX3,{	"SC7",;										// Arquivo
			cOrdem,;	   									// Ordem
			"C7_BASIMP5",;									// Campo
			"N",;											// Tipo
			 14,;											// Tamanho
			 2,;											// Decimal
			"Base Imp. 5  ",;								// Titulo
			"Base Imp. 5  ",;		   						// Titulo SPA
			"Base Imp. 5  ",;								// Titulo ENG
			"Base de Calculo Imp(COF) ",;    				// Descricao
			"Base de Calculo Imp(COF) ",;	 				// Descricao SPA
			"Base de Calculo Imp(COF) ",;					// Descricao ENG
			"@E 99,999,999,999.99",;						// Picture
			'MaFisRef("IT_BASEIV5","MT120",M->C7_BASIMP5)',;	// Valid
			'€€€€€€€€€€€€€€ ',;								// Usado
			"",;  				           					// Relacao
			"",;											// F3
			0,;												// Nivel
	   		"şA",;	     		   				// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"S",;				     			// PYME        
			{"Base de Calculo Imp(COF)"}})				// HELP 
    cTexto += 'Foi incluído o campo "C7_BASIMP5" com sucesso' + CHR(13) + CHR(10)    
Endif


DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("SC7"+"ZZ",.T.))
SX3->(DbSkip(-1))       	
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SC7"
    cOrdem := Soma1(cOrdem)
    aAdd(aSX3,{	"SC7",;										// Arquivo
			cOrdem,;	   									// Ordem
			"C7_BASIMP6",;									// Campo
			"N",;											// Tipo
			 14,;											// Tamanho
			 2,;											// Decimal
			"Base Imp. 6  ",;								// Titulo
			"Base Imp. 6  ",;		   						// Titulo SPA
			"Base Imp. 6  ",;								// Titulo ENG
			"Base de Calculo Imp(PIS) ",;    				// Descricao
			"Base de Calculo Imp(PIS) ",;	 				// Descricao SPA
			"Base de Calculo Imp(PIS) ",;					// Descricao ENG
			"@E 99,999,999,999.99",;						// Picture
			'MaFisRef("IT_BASEIV6","MT120",M->C7_BASIMP6)',;	// Valid
			'€€€€€€€€€€€€€€ ',;								// Usado
			"",;  				           					// Relacao
			"",;											// F3
			0,;												// Nivel
	   		"şA",;	     		   				// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"S",;				     			// PYME        
			{"Base de Calculo Imp(PIS)"}})				// HELP 
    cTexto += 'Foi incluído o campo "C7_BASIMP6" com sucesso' + CHR(13) + CHR(10)    
Endif



DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("SC7"+"ZZ",.T.))
SX3->(DbSkip(-1))       	
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SC7"
    cOrdem := Soma1(cOrdem)
    aAdd(aSX3,{	"SC7",;										// Arquivo
			cOrdem,;	   									// Ordem
			"C7_VALIMP5",;									// Campo
			"N",;											// Tipo
			 14,;											// Tamanho
			 2,;											// Decimal
			"Valor Imp. 5 ",;								// Titulo
			"Valor Imp. 5 ",;		   						// Titulo SPA
			"Tax Value  5  ",;								// Titulo ENG
			"Valor do Imposto 5 (COF) ",;    				// Descricao
			"Valor do Imposto 5 (COF) ",;	 				// Descricao SPA
			"Valor do Imposto 5 (COF) ",;					// Descricao ENG
			"@E 99,999,999,999.99",;						// Picture
			'MaFisRef("IT_VALIV5","MT120",M->C7_VALIMP5)',;	// Valid
			'€€€€€€€€€€€€€€ ',;								// Usado
			"",;  				           					// Relacao
			"",;											// F3
			0,;												// Nivel
	   		"şA",;	     		   				// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"S",;				     			// PYME        
			{"Valor do Imposto 5 (COF)"}})				// HELP 
    cTexto += 'Foi incluído o campo "C7_VALIMP5" com sucesso' + CHR(13) + CHR(10)    
Endif




DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("SC7"+"ZZ",.T.))
SX3->(DbSkip(-1))       	
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SC7"
    cOrdem := Soma1(cOrdem)
    aAdd(aSX3,{	"SC7",;										// Arquivo
			cOrdem,;	   									// Ordem
			"C7_VALIMP6",;									// Campo
			"N",;											// Tipo
			 14,;											// Tamanho
			 2,;											// Decimal
			"Valor Imp. 6 ",;								// Titulo
			"Valor Imp. 6 ",;		   						// Titulo SPA
			"Tax Value  6  ",;								// Titulo ENG
			"Valor do Imposto 6 (PIS) ",;    				// Descricao
			"Valor do Imposto 6 (PIS) ",;	 				// Descricao SPA
			"Valor do Imposto 6 (PIS) ",;					// Descricao ENG
			"@E  99,999,999,999.99",;						// Picture
			'MaFisRef("IT_VALIV6","MT120",M->C7_VALIMP6)',;	// Valid
			'€€€€€€€€€€€€€€ ',;								// Usado
			"",;  				           					// Relacao
			"",;											// F3
			0,;												// Nivel
	   		"şA",;	     		   			   				// Reserv
			"",;											// Check
			"",;											// Trigger
			"",;											// Propri
			"N",;											// Browse
			"A",;									   		// Visual
			"R",;											// Context
			"",;											// Obrigat
			"",;											// VldUser
			"",;											// CBox
			"",;											// CBox SPA
			"",;											// CBox ENG
			"",;										    // PictVar
			"",;											// When
			"",;											// IniBrw
			"",;											// SXG
			"",;							   				// Folder			
			"S",;				     					// PYME        
			{"Valor do Imposto 6 (PIS)"}})				// HELP 
    cTexto += 'Foi incluído o campo "C7_VALIMP6" com sucesso' + CHR(13) + CHR(10)    
Endif


DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("SC7"+"ZZ",.T.))
SX3->(DbSkip(-1))       	
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SC7"
    cOrdem := Soma1(cOrdem)
    aAdd(aSX3,{	"SC7",;										// Arquivo
			cOrdem,;	   									// Ordem
			"C7_BASEISS",;									// Campo
			"N",;											// Tipo
			 14,;											// Tamanho
			 2,;											// Decimal
			"Base de ISS  ",;								// Titulo
			"Base de ISS  ",;		   						// Titulo SPA
			"Base de ISS  ",;								// Titulo ENG
			"Base de calculo do ISS",;    				// Descricao
			"Base de calculo do ISS",;	 				// Descricao SPA
			"Base de calculo do ISS",;					// Descricao ENG
			"@E  99,999,999,999.99",;						// Picture
			'MaFisRef("IT_BASEISS","MT120",M->C7_BASEISS)',;	// Valid
			'€€€€€€€€€€€€€€ ',;								// Usado
			"",;  				           					// Relacao
			"",;											// F3
			0,;											// Nivel
	   		"şA",;	     		   				// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"S",;				     			// PYME        
			{"Base de calculo do ISS"}})				// HELP 
    cTexto += 'Foi incluído o campo "C7_BASEISS" com sucesso' + CHR(13) + CHR(10)    
Endif




DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("SC7"+"ZZ",.T.))
SX3->(DbSkip(-1))       	
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SC7"
    cOrdem := Soma1(cOrdem)
    aAdd(aSX3,{	"SC7",;										// Arquivo
			cOrdem,;	   									// Ordem
			"C7_ALIQISS",;									// Campo
			"N",;											// Tipo
			 5,;											// Tamanho
			 2,;											// Decimal
			"Aliq. ISS    ",;								// Titulo
			"Aliq. ISS    ",;		   						// Titulo SPA
			"Aliq. ISS    ",;								// Titulo ENG
			"Aliquota de ISS        ",;    					// Descricao
			"Aliquota de ISS		",;	 					// Descricao SPA
			"Aliquota de ISS		",;						// Descricao ENG
			"@E 99.99",;									// Picture
			'MaFisRef("IT_ALIQISS","MT120",M->C7_ALIQISS)',;	// Valid
			'€€€€€€€€€€€€€€ ',;								// Usado
			"",;  				           					// Relacao
			"",;											// F3
			0,;											// Nivel
	   		"şA",;	     		   				// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"S",;				     			// PYME        
			{"Aliquota de ISS"}})				// HELP 
    cTexto += 'Foi incluído o campo "C7_ALIQISS" com sucesso' + CHR(13) + CHR(10)    
Endif




DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("SC7"+"ZZ",.T.))
SX3->(DbSkip(-1))       	
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SC7"
    cOrdem := Soma1(cOrdem)
    aAdd(aSX3,{	"SC7",;										// Arquivo
			cOrdem,;	   									// Ordem
			"C7_VALISS",;									// Campo
			"N",;											// Tipo
			 14,;											// Tamanho
			 2,;											// Decimal
			"Valor do ISS ",;								// Titulo
			"Valor do ISS ",;		   						// Titulo SPA
			"Valor do ISS ",;								// Titulo ENG
			"Valor do ISS	  	    ",;    					// Descricao
			"Valor do ISS  			",;	 					// Descricao SPA
			"Valor do ISS			",;						// Descricao ENG
			"@E 999,999,999.99",;							// Picture
			'MaFisRef("IT_VALISS","MT120",M->C7_VALISS)',;	// Valid
			'€€€€€€€€€€€€€€ ',;								// Usado
			"",;  				           					// Relacao
			"",;											// F3
			0,;											// Nivel
	   		"šA",;	     		   				// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"S",;				     			// PYME        
			{"Valor do ISS"}})					// HELP 
    cTexto += 'Foi incluído o campo "C7_VALISS" com sucesso' + CHR(13) + CHR(10)    
Endif




DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("SC7"+"ZZ",.T.))
SX3->(DbSkip(-1))       	
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SC7"
    cOrdem := Soma1(cOrdem)
    aAdd(aSX3,{	"SC7",;										// Arquivo
			cOrdem,;	   									// Ordem
			"C7_BASEINS",;									// Campo
			"N",;											// Tipo
			 14,;											// Tamanho
			 2,;											// Decimal
			"Base de INSS ",;								// Titulo
			"Base de INSS ",;		   						// Titulo SPA
			"Base de INSS ",;								// Titulo ENG
			"Base de INSS	  	    ",;    					// Descricao
			"Base de INSS  			",;	 					// Descricao SPA
			"Base de INSS			",;						// Descricao ENG
			"@E 999,999,999.99",;							// Picture
			'MaFisRef("IT_BASEINS","MT120",M->C7_BASEINS)',;// Valid
			'€€€€€€€€€€€€€€ ',;								// Usado
			"",;  				           					// Relacao
			"",;											// F3
			0,;											// Nivel
	   		"şA",;	     		   				// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"S",;				     			// PYME        
			{"Base de INSS"}})					// HELP 
    cTexto += 'Foi incluído o campo "C7_BASEINS" com sucesso' + CHR(13) + CHR(10)    
Endif

                


DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("SC7"+"ZZ",.T.))
SX3->(DbSkip(-1))       	
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SC7"
    cOrdem := Soma1(cOrdem)
    aAdd(aSX3,{	"SC7",;										// Arquivo
			cOrdem,;	   									// Ordem
			"C7_ALIQINS",;									// Campo
			"N",;											// Tipo
			 5,;											// Tamanho
			 2,;											// Decimal
			"Aliq. INSS   ",;								// Titulo
			"Aliq. INSS   ",;		   						// Titulo SPA
			"Aliq. INSS   ",;								// Titulo ENG
			"Aliquota de INSS  	    ",;    					// Descricao
			"Aliquota de INSS		",;	 					// Descricao SPA
			"Aliquota de INSS		",;						// Descricao ENG
			"@E 99.99",;									// Picture
			'MaFisRef("IT_ALIQINS","MT120",M->C7_ALIQINS)',;// Valid
			'€€€€€€€€€€€€€€ ',;								// Usado
			"",;  				           					// Relacao
			"",;											// F3
			0,;												// Nivel
	   		"şA",;	      				   					// Reserv
			"",;											// Check
			"",;											// Trigger
			"",;											// Propri
			"N",;											// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"S",;				     			// PYME        
			{"Aliquota de INSS"}})					// HELP 
    cTexto += 'Foi incluído o campo "C7_ALIQINS" com sucesso' + CHR(13) + CHR(10)    
Endif



DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("SC7"+"ZZ",.T.))
SX3->(DbSkip(-1))       	
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SC7"
    cOrdem := Soma1(cOrdem)
    aAdd(aSX3,{	"SC7",;										// Arquivo
			cOrdem,;	   									// Ordem
			"C7_VALINS",;									// Campo
			"N",;											// Tipo
			 14,;											// Tamanho
			 2,;											// Decimal
			"Vlr. do INSS ",;								// Titulo
			"Vlr. do INSS ",;		   						// Titulo SPA
			"Vlr. do INSS ",;								// Titulo ENG
			"Valor do Seguro Social",;    					// Descricao
			"Valor del Seguro Social",;	 					// Descricao SPA
			"Valor del Seguro Social",;						// Descricao ENG
			"@E 999,999,999.99",;							// Picture
			'MaFisRef("IT_VALINS","MT120",M->C7_VALINS)',;// Valid
			'€€€€€€€€€€€€€€ ',;								// Usado
			"",;  				           					// Relacao
			"",;											// F3
			0,;												// Nivel
	   		"şA",;	      				   					// Reserv
			"",;											// Check
			"",;											// Trigger
			"",;											// Propri
			"N",;											// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"S",;				     			// PYME        
			{"Valor do Seguro Social"}})					// HELP 
    cTexto += 'Foi incluído o campo "C7_VALINS" com sucesso' + CHR(13) + CHR(10)    
Endif



DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("SC7"+"ZZ",.T.))
SX3->(DbSkip(-1))       	
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SC7"
    cOrdem := Soma1(SX3->X3_ORDEM)
    aAdd(aSX3,{	"SC7",;										// Arquivo
			cOrdem,;	   									// Ordem
			"C7_ALQCSL",;									// Campo
			"N",;											// Tipo
			 6,;											// Tamanho
			 2,;											// Decimal
			"Aliq. CSLL	 ",;								// Titulo
			"Aliq. CSLL  ",;		   						// Titulo SPA
			"Aliq. CSLL  ",;								// Titulo ENG
			"Aliquota CSLL",;  			  					// Descricao
			"Aliquota CSLL",;	 							// Descricao SPA
			"Aliquota CSLL",;								// Descricao ENG
			"@E 999.99",;									// Picture
			'MaFisRef("IT_ALIQCSL","MT120",M->C7_ALQCSL)',;// Valid
			'€€€€€€€€€€€€€€ ',;								// Usado
			"",;  				           					// Relacao
			"",;											// F3
			0,;												// Nivel
	   		"şA",;	      				   					// Reserv
			"",;											// Check
			"",;											// Trigger
			"",;											// Propri
			"N",;											// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"S",;				     			// PYME        
			{"Aliquota CSLL"}})					// HELP 
    cTexto += 'Foi incluído o campo "C7_ALQCSL" com sucesso' + CHR(13) + CHR(10)    
Endif



DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("SC7"+"ZZ",.T.))
SX3->(DbSkip(-1))       	
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SC7"
    cOrdem := Soma1(cOrdem)
    aAdd(aSX3,{	"SC7",;										// Arquivo
			cOrdem,;	   									// Ordem
			"C7_VALCSL",;									// Campo
			"N",;											// Tipo
			 14,;											// Tamanho
			 2,;											// Decimal
			"Valor CSLL	 ",;								// Titulo
			"Valor CSLL  ",;		   						// Titulo SPA
			"Valor CSLL  ",;								// Titulo ENG
			"Valor CSLL",;  			  					// Descricao
			"Valor CSLL",;	 								// Descricao SPA
			"Valor CSLL",;									// Descricao ENG
			"@E 99,999,999,999.99",;						// Picture
			'MaFisRef("IT_VALCSL","MT120",M->C7_VALCSL)',;// Valid
			'€€€€€€€€€€€€€€ ',;								// Usado
			"",;  				           					// Relacao
			"",;											// F3
			0,;												// Nivel
	   		"şA",;	      				   					// Reserv
			"",;											// Check
			"",;											// Trigger
			"",;											// Propri
			"N",;											// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"S",;				     			// PYME        
			{"Valor CSLL"}})					// HELP 
    cTexto += 'Foi incluído o campo "C7_VALCSL" com sucesso' + CHR(13) + CHR(10)    
Endif
                     



DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("SC7"+"ZZ",.T.))
SX3->(DbSkip(-1))       	
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SC7"
    cOrdem := Soma1(cOrdem)
    aAdd(aSX3,{	"SC7",;										// Arquivo
			cOrdem,;	   									// Ordem
			"C7_LOTPLS",;									// Campo
			"C",;											// Tipo
			 10,;											// Tamanho
			 0,;											// Decimal
			"Lote Pls 	 ",;								// Titulo
			"Lote Pls    ",;		   						// Titulo SPA
			"Lote Pls    ",;								// Titulo ENG
			"Lote Pls    ",;  			  					// Descricao
			"Lote Pls    ",;	 							// Descricao SPA
			"Lote Pls    ",;								// Descricao ENG
			"@!"		  ,;								// Picture
			"",;											// Valid
			'€€€€€€€€€€€€€€ ',;								// Usado
			"",;  				           					// Relacao
			"",;											// F3
			0,;												// Nivel
	   		"şA",;	      				   					// Reserv
			"",;											// Check
			"",;											// Trigger
			"",;											// Propri
			"N",;											// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"S",;				     			// PYME        
			{"Lote de Pagamento no Pls"}})					// HELP 
    cTexto += 'Foi incluído o campo "C7_LOTPLS" com sucesso' + CHR(13) + CHR(10)    
Endif





DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("SC7"+"ZZ",.T.))
SX3->(DbSkip(-1))       	
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SC7"
    cOrdem := Soma1(cOrdem)
    aAdd(aSX3,{	"SC7",;										// Arquivo
			cOrdem,;	   									// Ordem
			"C7_CODRDA",;									// Campo
			"C",;											// Tipo
			 6,;											// Tamanho
			 0,;											// Decimal
			"Cod.RDA.Pag.",;								// Titulo
			"Cod.RDA.Pag.",;		   						// Titulo SPA
			"Cod.RDA.Pag.",;								// Titulo ENG
			"Cod.RDA.Pag.",;  			  					// Descricao
			"Cod.RDA.Pag.",;	 							// Descricao SPA
			"Cod.RDA.Pag.",;								// Descricao ENG
			"@!"		  ,;								// Picture
			"",;											// Valid
			'€€€€€€€€€€€€€€ ',;								// Usado
			"",;  				           					// Relacao
			"",;											// F3
			0,;												// Nivel
	   		"şA",;	      				   					// Reserv
			"",;											// Check
			"",;											// Trigger
			"",;											// Propri
			"N",;											// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"S",;				     			// PYME        
			{"Codigo da RDA no Pls"}})					// HELP 
    cTexto += 'Foi incluído o campo "C7_CODRDA" com sucesso' + CHR(13) + CHR(10)    
Endif






DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("SRC"+"ZZ",.T.))
SX3->(DbSkip(-1))       	
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SRC"
    cOrdem := Soma1(SX3->X3_ORDEM)
    aAdd(aSX3,{	"SRC",;										// Arquivo
			cOrdem,;	   									// Ordem
			"RC_LOTPLS",;									// Campo
			"C",;											// Tipo
			 10,;											// Tamanho
			 0,;											// Decimal
			"Lote Pls 	 ",;								// Titulo
			"Lote Pls    ",;		   						// Titulo SPA
			"Lote Pls    ",;								// Titulo ENG
			"Lote Pls    ",;  			  					// Descricao
			"Lote Pls    ",;	 							// Descricao SPA
			"Lote Pls    ",;								// Descricao ENG
			"@!"		  ,;								// Picture
			"",;											// Valid
			'€€€€€€€€€€€€€€ ',;								// Usado
			"",;  				           					// Relacao
			"",;											// F3
			0,;												// Nivel
	   		"şA",;	      				   					// Reserv
			"",;											// Check
			"",;											// Trigger
			"",;											// Propri
			"N",;											// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"S",;				     			// PYME        
			{"Lote de Pagamento no Pls"}})					// HELP 
    cTexto += 'Foi incluído o campo "RC_LOTPLS" com sucesso' + CHR(13) + CHR(10)    
Endif








DbSelectArea("SX3")
SX3->(DbSetOrder(2))
SX3->(DbGotop()) 

If !SX3->(DbSeek("RC_CODRDA"))

	SX3->(DbSetOrder(1))
	SX3->(DbGotop()) 
	SX3->(MsSeek("SRC"+"ZZ",.T.))
	SX3->(DbSkip(-1))       	
    
    cOrdem := Soma1(cOrdem)
    aAdd(aSX3,{	"SRC",;										// Arquivo
			cOrdem,;	   									// Ordem
			"RC_CODRDA",;									// Campo
			"C",;											// Tipo
			 6,;											// Tamanho
			 0,;											// Decimal
			"Cod.RDA.Pag.",;								// Titulo
			"Cod.RDA.Pag.",;		   						// Titulo SPA
			"Cod.RDA.Pag.",;								// Titulo ENG
			"Cod.RDA.Pag.",;  			  					// Descricao
			"Cod.RDA.Pag.",;	 							// Descricao SPA
			"Cod.RDA.Pag.",;								// Descricao ENG
			"@!"		  ,;								// Picture
			"",;											// Valid
			'€€€€€€€€€€€€€€ ',;								// Usado
			"",;  				           					// Relacao
			"",;											// F3
			0,;												// Nivel
	   		"şA",;	      				   					// Reserv
			"",;											// Check
			"",;											// Trigger
			"",;											// Propri
			"N",;											// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"S",;				     			// PYME        
			{"Codigo da RDA no Pls"}})					// HELP 
    cTexto += 'Foi incluído o campo "RC_CODRDA" com sucesso' + CHR(13) + CHR(10)    
Endif




DbSelectArea("SX3")
SX3->(DbSetOrder(2))
SX3->(DbGotop()) 

If !SX3->(DbSeek("BAU_MATFU2"))

	SX3->(DbSetOrder(1))
	SX3->(DbGotop()) 
	SX3->(MsSeek("BAU"+"ZZ",.T.))
	SX3->(DbSkip(-1))       	
    
    cOrdem := Soma1(cOrdem)
    aAdd(aSX3,{	"BAU",;										// Arquivo
			cOrdem,;	   									// Ordem
			"BAU_MATFU2",;									// Campo
			"C",;											// Tipo
			 6,;											// Tamanho
			 0,;											// Decimal                              ?
			"Mat.Fun 20% ",;								// Titulo
			"Mat.Fun 20% ",;		   						// Titulo SPA
			"Mat.Fun 20% ",;								// Titulo ENG
			"Matric.Funcion. 20% INNS ",;  					// Descricao
			"Matric.Funcion. 20% INNS ",;					// Descricao SPA
			"Matric.Funcion. 20% INNS ",;					// Descricao ENG
			"@!"		  ,;								// Picture
			'',;								// Valid
			'€€€€€€€€€€€€€€',;								// Usado
			"",;  				           					// Relacao
			"BZRPLS",;											// F3
			1,;												// Nivel
	   		"şA",;	      				   					// Reserv
			"",;											// Check
			"",;											// Trigger
			"S",;											// Propri
			"",;											// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"7",;				   				// Folder			
			"S",;				     			// PYME        
			{"Mat. Func. para 20% INSS"}})					// HELP 
    cTexto += 'Foi incluído o campo "BAU_MATFU2" com sucesso' + CHR(13) + CHR(10)    
Endif


DbSelectArea("SX3")
SX3->(DbSetOrder(2))
SX3->(DbGotop()) 

If !SX3->(DbSeek("BAU_FILFU2"))

	SX3->(DbSetOrder(1))
	SX3->(DbGotop()) 
	SX3->(MsSeek("BAU"+"ZZ",.T.))
	SX3->(DbSkip(-1))       	
    
    cOrdem := Soma1(cOrdem)
    aAdd(aSX3,{	"BAU",;										// Arquivo
			cOrdem,;	   									// Ordem
			"BAU_FILFU2",;									// Campo
			"C",;											// Tipo
			 8,;											// Tamanho
			 0,;											// Decimal
			"Fil.Func 20%",;								// Titulo
			"Fil.Func 20%",;		   						// Titulo SPA
			"Fil.Func 20%",;								// Titulo ENG
			"Filial Funcion. 20% INNS ",;  					// Descricao
			"Filial Funcion. 20% INNS ",;					// Descricao SPA
			"Filial Funcion. 20% INNS ",;					// Descricao ENG
			"@!"		  ,;								// Picture
			"",;								// Valid
			'€€€€€€€€€€€€€€',;								// Usado
			"",;  				           					// Relacao
			"",;											// F3
			1,;												// Nivel
	   		"şA",;	      				   					// Reserv
			"",;											// Check
			"",;											// Trigger
			"",;											// Propri
			"",;											// Browse
			"V",;								// Visual
			"",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"033",;								// SXG
			"7",;				   				// Folder			
			"S",;				     			// PYME        
			{"Filial Funcion. 20% INSS"}})					// HELP 
    cTexto += 'Foi incluído o campo "BAU_FILFU2" com sucesso' + CHR(13) + CHR(10)    
Endif





DbSelectArea("SX3")
SX3->(DbSetOrder(2))
SX3->(DbGotop()) 

If !SX3->(DbSeek("BAU_NOMFU2"))

	SX3->(DbSetOrder(1))
	SX3->(DbGotop()) 
	SX3->(MsSeek("BAU"+"ZZ",.T.))
	SX3->(DbSkip(-1))       	
    
    cOrdem := Soma1(cOrdem)
    aAdd(aSX3,{	"BAU",;										// Arquivo
			cOrdem,;	   									// Ordem
			"BAU_NOMFU2",;									// Campo
			"C",;											// Tipo
			 30,;											// Tamanho
			 0,;											// Decimal
			"Nome Fun.20%",;								// Titulo
			"Nome Fun.20%",;		   						// Titulo SPA
			"Nome Fun.20%",;								// Titulo ENG
			"Nome do Funcion. 20%INNS ",;  					// Descricao
			"Nome do Funcion. 20%INNS ",;					// Descricao SPA
			"Nome do Funcion. 20%INNS ",;					// Descricao ENG
			"@!"		  ,;								// Picture
			"",;								// Valid
			'€€€€€€€€€€€€€€',;								// Usado
			'If(Inclui,"",SRA->(Posicione("SRA",1,BAU->(BAU_FILFU2+BAU_MATFU2),"RA_NOME")))',;  				           					// Relacao
			"",;											// F3
			1,;												// Nivel
	   		"şA",;	      				   					// Reserv
			"",;											// Check
			"",;											// Trigger
			"",;											// Propri
			"",;											// Browse
			"V",;								// Visual
			"V",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"7",;				   				// Folder			
			"S",;				     			// PYME        
			{"Nome Funcionario 20% INSS"}})					// HELP 
    cTexto += 'Foi incluído o campo "BAU_NOMFU2" com sucesso' + CHR(13) + CHR(10)    
Endif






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
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSIX ³ Autor ³ Sandro Hoffman Lopes  ³ Data ³ 15/12/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos indices...         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSIX()

Local aSIX           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local cTexto         := ''
Local cAlias         := ''
Local cOrdem         := ''
LOCAL lSix 			 := .F.
Local lExiste		 :=.F.


aEstrut:= { "INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

DbSelectarea("SIX")
SIX->(DbSetOrder(1))     
SIX->(DbGoTop())     


SIX->(DbSeek("SC7"))

While !SIX->(Eof()) .and. SIX->(INDICE)="SC7"
	cOrdem:=SIX->(ORDEM)    
	If SIX->(NICKNAME)="LOTEPLS"
	   lExiste:=.T.
	   Exit
	Endif
	SIX->(DbsKip())
Enddo     

If !lExiste
	cOrdem:=Soma1(cOrdem)
	
	
	aAdd(aSIX,{	"SC7",;										// INDICE
				cOrdem,;									// ORDEM
				"C7_FILIAL+C7_LOTPLS+C7_CODRDA",;						// CHAVE
				"Lote Pls+Cod.RDA.Pag.",;								// Descricao 
				"",;										// Descricao Espanhol
				"",;										// Descricao ingles
				"S",;										// PROPRI
				"",;										// F3
				"LOTEPLS",;									// NICK NAME
				"S"})										// SHOW PESQ
Endif


SIX->(DbGoTop())     
SIX->(DbSeek("SRC"))

lExiste:=.F.

While !SIX->(Eof()) .and. SIX->(INDICE)="SRC"
	cOrdem:=SIX->(ORDEM)    
	If SIX->(NICKNAME)="LOTEPLS"
	   lExiste:=.T.
	   Exit
	Endif
	SIX->(DbsKip())
Enddo     

If !lExiste
	cOrdem:=Soma1(cOrdem)
	
	
	aAdd(aSIX,{	"SRC",;										// INDICE
				cOrdem,;									// ORDEM
				"RC_FILIAL+RC_LOTPLS",;						// CHAVE
				"Lote Pls.",;								// Descricao 
				"",;										// Descricao Espanhol
				"",;										// Descricao ingles
				"S",;										// PROPRI
				"",;										// F3
				"LOTEPLS",;									// NICK NAME
				"S"})										// SHOW PESQ
Endif


	
ProcRegua(Len(aSIX))
	                       
SIX->(DbSetOrder(1))
For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i][1])

		If !MsSeek(aSIX[i,1]+aSIX[i,2])
			RecLock("SIX",.T.)
		Else
			RecLock("SIX",.F.)
		Endif

		lSIX	:= .T.
		If !(aSIX[i,1]$cAlias)
			cAlias += aSIX[i,1]+"/"
			aAdd(aArqUpd,aSIX[i,1])
		EndIf
		For j:=1 To Len(aSIX[i])
			If FieldPos(aEstrut[j])>0 .And. aSIX[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionario de Dados...("+aSIX[i,1]+")")
		ProcessMessage()
	EndIf
Next i
	
If lSIX
	cTexto := 'Indices criados/alterados para as seguintes tabelas '+cAlias+CHR(13)+CHR(10)
EndIf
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


