#Include "PROTHEUS.CH"
#Include "UPDGHPAD.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLSD9  ³ Autor ³ Microsiga		     ³ Data ³ 16/10/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ 	                                                           ³±±
±±³          ³ 															   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPLS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function UPDPLSD9()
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
Private cFNC      := "TPDDOV" 
Private cRef      := "Criação campo Município de Nascimento da Vida" //"Ptu A400 Batch Ver 5.0"
Private cRef1     := ""
Private cAlias    := ''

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
	
	  	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza SX3                                                               |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cTexto += PlsAtuSX3() 
	    cTexto += Replicate("-",128)+CHR(13)+CHR(10) 
  		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza SX7                                                               |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    cTexto += PLSAtuSX7()
 	    cTexto += Replicate("-",128)+CHR(13)+CHR(10) 
   	    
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


DbSelectArea("SX3")
SX3->(DbSetOrder(2))
If !SX3->(MsSeek("BTS_CDMNAS")) .And. SX3->(MsSeek("BTS_DATNAS")) 
	SX3->(DbSetOrder(1)) 
	cOrdem := Soma1(SX3->X3_ORDEM)
	cOrdem1 := Soma1(cOrdem) 
	cOrdem2 := Soma1(cOrdem1)
	cOrdem3 := Soma1(cOrdem2)
	cOrdem4 := cOrdem3 
	SX3->(DbSkip())
	While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BTS" 
		SX3->(Reclock("SX3"))
			SX3->X3_ORDEM:= soma1(cOrdem3)
			cOrdem3 := SX3->X3_ORDEM
		SX3->(MsUnlock())
		SX3->(DbSkip())	
	End 
	SX3->(DbSetOrder(2))
	If SX3->(MsSeek("BTS_IDADE"))  
		SX3->(Reclock("SX3"))
			SX3->X3_ORDEM:= cOrdem4
		SX3->(MsUnlock())
	Endif

	If SX3->(MsSeek("BTS_ESTCIV"))  
		SX3->(Reclock("SX3"))
		SX3->X3_ORDEM:= soma1(cOrdem4)
		cOrdem4 := SX3->X3_ORDEM
		SX3->(MsUnlock())
		If SX3->(MsSeek("BTS_DESCIV"))
			SX3->(Reclock("SX3"))
			SX3->X3_ORDEM:= soma1(cOrdem4)
			SX3->(MsUnlock())
		Endif
	Endif 
	
	aAdd(aSX3,{	"BTS",;							// Arquivo
		cOrdem,;							// Ordem
		"BTS_CDMNAS",;						// Campo
		"C",;								// Tipo
		 7,;								// Tamanho
		 0,;								// Decimal
		"Cd.Mun.Nasc.",;			     			// Titulo
		"Cd.Mun.Nasc.",;        					// Titulo SPA
		"Cd.Mun.Nasc.",;        					// Titulo ENG
		"Cod.Municipio Nascimento",;			// Descricao
		"Cod.Municipio Nascimento",; 			// Descricao SPA
		"Cod.Municipio Nascimento",;			// Descricao ENG
		"@!",;        						// Picture           			
		'BID->(ExistCpo("BID",M->BTS_CDMNAS,1))',; 								// Valid
		"€€€€€€€€€€€€€€ ",;							// Usado
		"",;                                // Relacao
		"B57PLS",;    					  		// F3
		1,;		 				   	// Nivel
	   	"şA",;	   	 					// Reserv
		"",;								// Check
		"S",;								// Trigger
		"",;								// Propri
		"",;								// Browse
		"A",;								// Visual
		"",;								// Context
		"",;								// Obrigat
		"",;								// VldUser
		"",;						// CBox
		"",;	  					// CBox SPA
		"",;						// CBox ENG
		"",;							    // PictVar
		"",;								// When
		"",;								// IniBrw
		"",;								// SXG
		"1",;				   				// Folder			
		"N",;                        		// PYME
		{"Infica o código Município de Nascimento",;
		"Código buscado cadastro de Municípios (BID)."}})	  
	    
	    cTexto += 'Foi incluído o campo "BTS_CDMNAS" com sucesso' + CHR(13) + CHR(10)     
	
		aAdd(aSX3,{	"BTS",;							// Arquivo
		cOrdem1,;							// Ordem
		"BTS_MUNNAS",;						// Campo
		"C",;								// Tipo
		  30,;								// Tamanho
		 0,;								// Decimal
		"Munic. Nasc.",;			     			// Titulo
		"Munic. Nasc.",;        					// Titulo SPA
		"Munic. Nasc.",;        					// Titulo ENG
		"Municipio Nascimento",;			// Descricao
		"Municipio Nascimento",; 			// Descricao SPA
		"Municipio Nascimento",;			// Descricao ENG
		"@!",;        						// Picture           			
		'',; 								// Valid
		"€€€€€€€€€€€€€€ ",;							// Usado
		"",;                                // Relacao
		"",;    					  		// F3
		1,;		 				   	// Nivel
	   	"şA",;	   	 					// Reserv
		"",;								// Check
		"",;								// Trigger
		"",;								// Propri
		"",;								// Browse
		"V",;								// Visual
		"",;								// Context
		"",;								// Obrigat
		"",;								// VldUser
		"",;						// CBox
		"",;	  					// CBox SPA
		"",;						// CBox ENG
		"",;							    // PictVar
		"",;								// When
		"",;								// IniBrw
		"",;								// SXG
		"1",;				   				// Folder			
		"N",;                        		// PYME
		{"Município de Nascimento"}})	  
	    
	    cTexto += 'Foi incluído o campo "BTS_MUNNAS" com sucesso' + CHR(13) + CHR(10)     
	
		aAdd(aSX3,{	"BTS",;							// Arquivo
		cOrdem2,;							// Ordem
		"BTS_ESTNAS",;						// Campo
		"C",;								// Tipo
		  2,;								// Tamanho
		 0,;								// Decimal
		"Estado Nasc.",;			     			// Titulo
		"Estado Nasc.",;        					// Titulo SPA
		"Estado Nasc.",;        					// Titulo ENG
		"Estado do Nascimento",;			// Descricao
		"Estado do Nascimento",; 			// Descricao SPA
		"Estado do Nascimento",;			// Descricao ENG
		"@!",;        						// Picture           			
		'',; 								// Valid
		"€€€€€€€€€€€€€€ ",;							// Usado
		"",;                                // Relacao
		"",;    					  		// F3
		1,;		 				   	// Nivel
	   	"şA",;	   	 					// Reserv
		"",;								// Check
		"",;								// Trigger
		"",;								// Propri
		"",;								// Browse
		"V",;								// Visual
		"",;								// Context
		"",;								// Obrigat
		"",;								// VldUser
		"",;						// CBox
		"",;	  					// CBox SPA
		"",;						// CBox ENG
		"",;							    // PictVar
		"",;								// When
		"",;								// IniBrw
		"",;								// SXG
		"1",;				   				// Folder			
		"N",;                        		// PYME
		{"Estado de Nascimento"}})	  
	    
	    cTexto += 'Foi incluído o campo "BTS_ESTNAS" com sucesso' + CHR(13) + CHR(10)     
	
Endif	    

DbSelectArea("SX3")
SX3->(DbSetOrder(2))
If !SX3->(MsSeek("BA1_CDMNAS")) .And. SX3->(MsSeek("BA1_DATNAS")) 
	SX3->(DbSetOrder(1)) 
	cOrdem := Soma1(SX3->X3_ORDEM)
	cOrdem1 := Soma1(cOrdem) 
	cOrdem2 := Soma1(cOrdem1)
	cOrdem3 := Soma1(cOrdem2)
	cOrdem4 := cOrdem3
	SX3->(DbSkip())
	While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BA1" 
		SX3->(Reclock("SX3"))
			SX3->X3_ORDEM:= soma1(cOrdem3)
			cOrdem3 := SX3->X3_ORDEM
		SX3->(MsUnlock())
		SX3->(DbSkip())	
	End   
	SX3->(DbSetOrder(2))
	If SX3->(MsSeek("BA1_IDADE"))  
		SX3->(Reclock("SX3"))
			SX3->X3_ORDEM:= cOrdem4
		SX3->(MsUnlock())
	Endif 
	If SX3->(MsSeek("BA1_TIPUSU"))  
		SX3->(Reclock("SX3"))
		SX3->X3_ORDEM:= soma1(cOrdem4)
		cOrdem4 := SX3->X3_ORDEM
		SX3->(MsUnlock())
		If SX3->(MsSeek("BA1_DESUSU"))
			SX3->(Reclock("SX3"))
			SX3->X3_ORDEM:= soma1(cOrdem4)
			SX3->(MsUnlock())
		Endif
	Endif 

	aAdd(aSX3,{	"BA1",;							// Arquivo
		cOrdem,;							// Ordem
		"BA1_CDMNAS",;						// Campo
		"C",;								// Tipo
		 7,;								// Tamanho
		 0,;								// Decimal
		"Cd.Mun.Nasc.",;			     			// Titulo
		"Cd.Mun.Nasc.",;        					// Titulo SPA
		"Cd.Mun.Nasc.",;        					// Titulo ENG
		"Cod.Municipio Nascimento",;			// Descricao
		"Cod.Municipio Nascimento",; 			// Descricao SPA
		"Cod.Municipio Nascimento",;			// Descricao ENG
		"@!",;        						// Picture           			
		'BID->(ExistCpo("BID",M->BA1_CDMNAS,1))',; 								// Valid
		"€€€€€€€€€€€€€€ ",;							// Usado
		"",;                                // Relacao
		"B57PLS",;    					  		// F3
		1,;		 				   	// Nivel
	   	"şA",;	   	 					// Reserv
		"",;								// Check
		"S",;								// Trigger
		"",;								// Propri
		"",;								// Browse
		"V",;								// Visual
		"",;								// Context
		"",;								// Obrigat
		"",;								// VldUser
		"",;						// CBox
		"",;	  					// CBox SPA
		"",;						// CBox ENG
		"",;							    // PictVar
		"",;								// When
		"",;								// IniBrw
		"",;								// SXG
		"1",;				   				// Folder			
		"N",;                        		// PYME
		{"Infica o código Município de Nascimento",;
		"Código buscado cadastro de Municípios (BID)."}})	  
	    
	    cTexto += 'Foi incluído o campo "BA1_CDMNAS" com sucesso' + CHR(13) + CHR(10)     
	
		aAdd(aSX3,{	"BA1",;							// Arquivo
		cOrdem1,;							// Ordem
		"BA1_MUNNAS",;						// Campo
		"C",;								// Tipo
		  30,;								// Tamanho
		 0,;								// Decimal
		"Munic. Nasc.",;			     			// Titulo
		"Munic. Nasc.",;        					// Titulo SPA
		"Munic. Nasc.",;        					// Titulo ENG
		"Municipio Nascimento",;			// Descricao
		"Municipio Nascimento",; 			// Descricao SPA
		"Municipio Nascimento",;			// Descricao ENG
		"@!",;        						// Picture           			
		'',; 								// Valid
		"€€€€€€€€€€€€€€ ",;							// Usado
		"",;                                // Relacao
		"",;    					  		// F3
		1,;		 				   	// Nivel
	   	"şA",;	   	 					// Reserv
		"",;								// Check
		"",;								// Trigger
		"",;								// Propri
		"",;								// Browse
		"V",;								// Visual
		"",;								// Context
		"",;								// Obrigat
		"",;								// VldUser
		"",;						// CBox
		"",;	  					// CBox SPA
		"",;						// CBox ENG
		"",;							    // PictVar
		"",;								// When
		"",;								// IniBrw
		"",;								// SXG
		"1",;				   				// Folder			
		"N",;                        		// PYME
		{"Município de Nascimento"}})	  
	    
	    cTexto += 'Foi incluído o campo "BA1_MUNNAS" com sucesso' + CHR(13) + CHR(10)   
	      
		aAdd(aSX3,{	"BA1",;							// Arquivo
		cOrdem2,;							// Ordem
		"BA1_ESTNAS",;						// Campo
		"C",;								// Tipo
		  2,;								// Tamanho
		 0,;								// Decimal
		"Estado Nasc.",;			     			// Titulo
		"Estado Nasc.",;        					// Titulo SPA
		"Estado Nasc.",;        					// Titulo ENG
		"Estado do Nascimento",;			// Descricao
		"Estado do Nascimento",; 			// Descricao SPA
		"Estado do Nascimento",;			// Descricao ENG
		"@!",;        						// Picture           			
		'',; 								// Valid
		"€€€€€€€€€€€€€€ ",;							// Usado
		"",;                                // Relacao
		"",;    					  		// F3
		1,;		 				   	// Nivel
	   	"şA",;	   	 					// Reserv
		"",;								// Check
		"",;								// Trigger
		"",;								// Propri
		"",;								// Browse
		"V",;								// Visual
		"",;								// Context
		"",;								// Obrigat
		"",;								// VldUser
		"",;						// CBox
		"",;	  					// CBox SPA
		"",;						// CBox ENG
		"",;							    // PictVar
		"",;								// When
		"",;								// IniBrw
		"",;								// SXG
		"1",;				   				// Folder			
		"N",;                        		// PYME
		{"Estado de Nascimento"}})	  
	    
	    cTexto += 'Foi incluído o campo "BA1_ESTNAS" com sucesso' + CHR(13) + CHR(10) 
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
±±³Fun?ao    ³PLSAtuSX7 ³ Autor ³ Leonardo Candido	    ³ Data ³ 22.02.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri??o ³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX7()

Local aSX7   	:= {}
Local aEstrut	:= {}
Local nI     	:= 0
Local nJ      	:= 0
Local cTexto    := ""

aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC", "X7_PROPRI"}

AADD(aSX7,{	'BTS_CDMNAS',; 	  							// X7_CAMPO
			'001',;		   								// X7_SEQUENC
			'BID->BID_DESCRI',;		   					// X7_REGRA
			'BTS_MUNNAS',;								// X7_CDOMIN
			'P',;										// X7_TIPO
			'S',;										// X7_SEEK
			'BID',;										// X7_ALIAS
			1,;		   									// X7_ORDEM
			'xFilial("BID")+M->BTS_CDMNAS',;	  			// X7_CHAVE
			'',;		   								// X7_CONDIC
			'S'})

 AADD(aSX7,{'BTS_CDMNAS',; 	  							// X7_CAMPO
			'002',;		   								// X7_SEQUENC
			'BID->BID_EST',;		   					// X7_REGRA
			'BTS_ESTNAS',;								// X7_CDOMIN
			'P',;										// X7_TIPO
			'N',;										// X7_SEEK
			'',;										// X7_ALIAS
			0,;		   									// X7_ORDEM
			'',;	  			// X7_CHAVE
			'',;		   								// X7_CONDIC
			'S'})
			
AADD(aSX7,{	'BA1_CDMNAS',; 	  							// X7_CAMPO
			'001',;		   								// X7_SEQUENC
			'BID->BID_DESCRI',;		   					// X7_REGRA
			'BA1_MUNNAS',;								// X7_CDOMIN
			'P',;										// X7_TIPO
			'S',;										// X7_SEEK
			'BID',;										// X7_ALIAS
			1,;		   									// X7_ORDEM
			'xFilial("BID")+M->BA1_CDMNAS',;	  			// X7_CHAVE
			'',;		   								// X7_CONDIC
			'S'})

 AADD(aSX7,{'BA1_CDMNAS',; 	  							// X7_CAMPO
			'002',;		   								// X7_SEQUENC
			'BID->BID_EST',;		   					// X7_REGRA
			'BA1_ESTNAS',;								// X7_CDOMIN
			'P',;										// X7_TIPO
			'N',;										// X7_SEEK
			'',;										// X7_ALIAS
			0,;		   									// X7_ORDEM
			'',;	  			// X7_CHAVE
			'',;		   								// X7_CONDIC
			'S'})
 
AADD(aSX7,{'BA1_CPFUSR',; 	  							// X7_CAMPO
			'038',;		   								// X7_SEQUENC
			'BTS->BTS_CDMNAS',;		   					// X7_REGRA
			'BA1_CDMNAS',;								// X7_CDOMIN
			'P',;										// X7_TIPO
			'N',;										// X7_SEEK
			'',;										// X7_ALIAS
			0,;		   									// X7_ORDEM
			'',;	  			// X7_CHAVE
			'',;		   								// X7_CONDIC
			'S'})

AADD(aSX7,{'BA1_CPFUSR',; 	  							// X7_CAMPO
			'039',;		   								// X7_SEQUENC
			'BTS->BTS_MUNNAS',;		   					// X7_REGRA
			'BA1_MUNNAS',;								// X7_CDOMIN
			'P',;										// X7_TIPO
			'N',;										// X7_SEEK
			'',;										// X7_ALIAS
			0,;		   									// X7_ORDEM
			'',;	  			// X7_CHAVE
			'',;		   								// X7_CONDIC
			'S'})

AADD(aSX7,{'BA1_CPFUSR',; 	  							// X7_CAMPO
			'040',;		   								// X7_SEQUENC
			'BTS->BTS_ESTNAS',;		   					// X7_REGRA
			'BA1_ESTNAS',;								// X7_CDOMIN
			'P',;										// X7_TIPO
			'N',;										// X7_SEEK
			'',;										// X7_ALIAS
			0,;		   									// X7_ORDEM
			'',;	  			// X7_CHAVE
			'',;		   								// X7_CONDIC
			'S'})
							    

AADD(aSX7,{'BA1_MATVID',; 	  							// X7_CAMPO
			'039',;		   								// X7_SEQUENC
			'Pls260DEnd("BTS_CDMNAS")',;		   		// X7_REGRA
			'BA1_CDMNAS',;								// X7_CDOMIN
			'P',;										// X7_TIPO
			'N',;										// X7_SEEK
			'',;										// X7_ALIAS
			0,;		   									// X7_ORDEM
			'',;	  									// X7_CHAVE
			'!PL260WEND("BA1")',;		   				// X7_CONDIC
			'S'})

AADD(aSX7,{'BA1_MATVID',; 	  							// X7_CAMPO
			'040',;		   								// X7_SEQUENC
			'Pls260DEnd("BTS_MUNNAS")',;		   					// X7_REGRA
			'BA1_MUNNAS',;								// X7_CDOMIN
			'P',;										// X7_TIPO
			'N',;										// X7_SEEK
			'',;										// X7_ALIAS
			0,;		   									// X7_ORDEM
			'',;	  			// X7_CHAVE
			'!PL260WEND("BA1")',;		   								// X7_CONDIC
			'S'})

AADD(aSX7,{'BA1_MATVID',; 	  							// X7_CAMPO
			'041',;		   								// X7_SEQUENC
			'Pls260DEnd("BTS_ESTNAS")',;		   					// X7_REGRA
			'BA1_ESTNAS',;								// X7_CDOMIN
			'P',;										// X7_TIPO
			'N',;										// X7_SEEK
			'',;										// X7_ALIAS
			0,;		   									// X7_ORDEM
			'',;	  			// X7_CHAVE
			'!PL260WEND("BA1")',;		   								// X7_CONDIC
			'S'})

dbSelectArea("SX7")
SX7->(DbSetOrder(1))
For nI:= 1 To Len(aSX7)
	If !Empty(aSX7[nI][1])
		If !dbSeek(aSX7[nI,1]+aSX7[nI,2])
			RecLock("SX7",.T.)
		Else
			RecLock("SX7",.F.)
		Endif
		For nJ:=1 To Len(aSX7[nI])
			If !Empty(FieldName(FieldPos(aEstrut[nJ])))
				FieldPut(FieldPos(aEstrut[nJ]),aSX7[nI,nJ])
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Gatilhos...")
	EndIf

cTexto += CRLF + 'Criacao dos Gatilhos: '+ aSX7[nI,1] + CRLF + CRLF

Next nI

cTexto += CRLF + 'Final da Atualizacao dos Gatilhos' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF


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




