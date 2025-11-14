#Include "PROTHEUS.CH"
#Include "UPDGHPAD.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLSCT  ³ Autor ³ Microsiga		        ³ Data ³ 16/10/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ 	                                                         ³±±
±±³          ³ 												        			   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPLS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function UPDPLSCT()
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
Private cFNC      := "TILFPF" 
Private cRef      := "Campos quantidades limite para coparticipação."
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





SX3->(DbSetOrder(2))
If SX3->(MsSeek("BVJ_QTD"))

    aAdd(aSX3,{"BVJ",;						// Arquivo
			NIL,;								// Ordem
			"BVJ_QTD",;					// Campo
			NIL,;								// Tipo
			6,;								// Tamanho
			NIL,;								// Decimal
			NIL,;						     	// Titulo
			NIL,; 								// Titulo SPA
			NIL,; 								// Titulo ENG
			NIL,;								// Descricao
			NIL,;								// Descricao SPA
			NIL,;								// Descricao ENG
			"999999",;			// Picture           			
			NIL,; // Valid
			NIL,;								// Usado
			NIL,;                               // Relacao
			NIL,;    					  		// F3
			NIL,;		 				 		// Nivel
	   		NIL,;	   	 						// Reserv
			NIL,;								// Check
			NIL,;								// Trigger
			NIL,;								// Propri
			NIL,;								// Browse
			NIL,;								// Visual
			NIL,;								// Context
			NIL,;								// Obrigat
			NIL,;								// VldUser
			NIL,;								// CBox
			NIL,;								// CBox SPA
			NIL,; 								// CBox ENG
			NIL,;							    // PictVar
			NIL,;								// When
			NIL,;								// IniBrw
			NIL,;								// SXG
			NIL,;				   				// Folder			
			NIL,;                        		// PYME    
			NIL,;                               // X3_IDXSRV
			NIL,;                               // X3_ORTOGRA 
			NIL})                               // X3_IDXFLD  
		
    cTexto += 'Alterado o campo "BVJ_QTD" com sucesso' + CHR(13) + CHR(10)     
EndIf  

SX3->(DbSetOrder(2))
If SX3->(MsSeek("BVC_QTD"))

    aAdd(aSX3,{"BVC",;						// Arquivo
			NIL,;								// Ordem
			"BVC_QTD",;					// Campo
			NIL,;								// Tipo
			6,;								// Tamanho
			NIL,;								// Decimal
			NIL,;						     	// Titulo
			NIL,; 								// Titulo SPA
			NIL,; 								// Titulo ENG
			NIL,;								// Descricao
			NIL,;								// Descricao SPA
			NIL,;								// Descricao ENG
			"999999",;			// Picture           			
			NIL,; // Valid
			NIL,;								// Usado
			NIL,;                               // Relacao
			NIL,;    					  		// F3
			NIL,;		 				 		// Nivel
	   		NIL,;	   	 						// Reserv
			NIL,;								// Check
			NIL,;								// Trigger
			NIL,;								// Propri
			NIL,;								// Browse
			NIL,;								// Visual
			NIL,;								// Context
			NIL,;								// Obrigat
			NIL,;								// VldUser
			NIL,;								// CBox
			NIL,;								// CBox SPA
			NIL,; 								// CBox ENG
			NIL,;							    // PictVar
			NIL,;								// When
			NIL,;								// IniBrw
			NIL,;								// SXG
			NIL,;				   				// Folder			
			NIL,;                        		// PYME    
			NIL,;                               // X3_IDXSRV
			NIL,;                               // X3_ORTOGRA 
			NIL})                               // X3_IDXFLD  
		
    cTexto += 'Alterado o campo "BVC_QTD" com sucesso' + CHR(13) + CHR(10)     
EndIf  



SX3->(DbSetOrder(2))
If SX3->(MsSeek("BLW_QTD"))

    aAdd(aSX3,{"BLW",;						// Arquivo
			NIL,;								// Ordem
			"BLW_QTD",;					// Campo
			NIL,;								// Tipo
			6,;								// Tamanho
			NIL,;								// Decimal
			NIL,;						     	// Titulo
			NIL,; 								// Titulo SPA
			NIL,; 								// Titulo ENG
			NIL,;								// Descricao
			NIL,;								// Descricao SPA
			NIL,;								// Descricao ENG
			"999999",;			// Picture           			
			NIL,; // Valid
			NIL,;								// Usado
			NIL,;                               // Relacao
			NIL,;    					  		// F3
			NIL,;		 				 		// Nivel
	   		NIL,;	   	 						// Reserv
			NIL,;								// Check
			NIL,;								// Trigger
			NIL,;								// Propri
			NIL,;								// Browse
			NIL,;								// Visual
			NIL,;								// Context
			NIL,;								// Obrigat
			NIL,;								// VldUser
			NIL,;								// CBox
			NIL,;								// CBox SPA
			NIL,; 								// CBox ENG
			NIL,;							    // PictVar
			NIL,;								// When
			NIL,;								// IniBrw
			NIL,;								// SXG
			NIL,;				   				// Folder			
			NIL,;                        		// PYME    
			NIL,;                               // X3_IDXSRV
			NIL,;                               // X3_ORTOGRA 
			NIL})                               // X3_IDXFLD  
		
    cTexto += 'Alterado o campo "BLW_QTD" com sucesso' + CHR(13) + CHR(10)     
EndIf  


SX3->(DbSetOrder(2))
If SX3->(MsSeek("BLX_QTD"))

    aAdd(aSX3,{"BLX",;						// Arquivo
			NIL,;								// Ordem
			"BLX_QTD",;					// Campo
			NIL,;								// Tipo
			6,;								// Tamanho
			NIL,;								// Decimal
			NIL,;						     	// Titulo
			NIL,; 								// Titulo SPA
			NIL,; 								// Titulo ENG
			NIL,;								// Descricao
			NIL,;								// Descricao SPA
			NIL,;								// Descricao ENG
			"999999",;			// Picture           			
			NIL,; // Valid
			NIL,;								// Usado
			NIL,;                               // Relacao
			NIL,;    					  		// F3
			NIL,;		 				 		// Nivel
	   		NIL,;	   	 						// Reserv
			NIL,;								// Check
			NIL,;								// Trigger
			NIL,;								// Propri
			NIL,;								// Browse
			NIL,;								// Visual
			NIL,;								// Context
			NIL,;								// Obrigat
			NIL,;								// VldUser
			NIL,;								// CBox
			NIL,;								// CBox SPA
			NIL,; 								// CBox ENG
			NIL,;							    // PictVar
			NIL,;								// When
			NIL,;								// IniBrw
			NIL,;								// SXG
			NIL,;				   				// Folder			
			NIL,;                        		// PYME    
			NIL,;                               // X3_IDXSRV
			NIL,;                               // X3_ORTOGRA 
			NIL})                               // X3_IDXFLD  
		
    cTexto += 'Alterado o campo "BLX_QTD" com sucesso' + CHR(13) + CHR(10)     
EndIf  


SX3->(DbSetOrder(2))
If SX3->(MsSeek("BHE_QTD"))

    aAdd(aSX3,{"BHE",;						// Arquivo
			NIL,;								// Ordem
			"BHE_QTD",;					// Campo
			NIL,;								// Tipo
			6,;								// Tamanho
			NIL,;								// Decimal
			NIL,;						     	// Titulo
			NIL,; 								// Titulo SPA
			NIL,; 								// Titulo ENG
			NIL,;								// Descricao
			NIL,;								// Descricao SPA
			NIL,;								// Descricao ENG
			"999999",;			// Picture           			
			NIL,; // Valid
			NIL,;								// Usado
			NIL,;                               // Relacao
			NIL,;    					  		// F3
			NIL,;		 				 		// Nivel
	   		NIL,;	   	 						// Reserv
			NIL,;								// Check
			NIL,;								// Trigger
			NIL,;								// Propri
			NIL,;								// Browse
			NIL,;								// Visual
			NIL,;								// Context
			NIL,;								// Obrigat
			NIL,;								// VldUser
			NIL,;								// CBox
			NIL,;								// CBox SPA
			NIL,; 								// CBox ENG
			NIL,;							    // PictVar
			NIL,;								// When
			NIL,;								// IniBrw
			NIL,;								// SXG
			NIL,;				   				// Folder			
			NIL,;                        		// PYME    
			NIL,;                               // X3_IDXSRV
			NIL,;                               // X3_ORTOGRA 
			NIL})                               // X3_IDXFLD  
		
    cTexto += 'Alterado o campo "BHE_QTD" com sucesso' + CHR(13) + CHR(10)     
EndIf  
                                    
SX3->(DbSetOrder(2))
If SX3->(MsSeek("BGL_QTD"))

    aAdd(aSX3,{"BGL",;						// Arquivo
			NIL,;								// Ordem
			"BGL_QTD",;					// Campo
			NIL,;								// Tipo
			6,;								// Tamanho
			NIL,;								// Decimal
			NIL,;						     	// Titulo
			NIL,; 								// Titulo SPA
			NIL,; 								// Titulo ENG
			NIL,;								// Descricao
			NIL,;								// Descricao SPA
			NIL,;								// Descricao ENG
			"999999",;			// Picture           			
			NIL,; // Valid
			NIL,;								// Usado
			NIL,;                               // Relacao
			NIL,;    					  		// F3
			NIL,;		 				 		// Nivel
	   		NIL,;	   	 						// Reserv
			NIL,;								// Check
			NIL,;								// Trigger
			NIL,;								// Propri
			NIL,;								// Browse
			NIL,;								// Visual
			NIL,;								// Context
			NIL,;								// Obrigat
			NIL,;								// VldUser
			NIL,;								// CBox
			NIL,;								// CBox SPA
			NIL,; 								// CBox ENG
			NIL,;							    // PictVar
			NIL,;								// When
			NIL,;								// IniBrw
			NIL,;								// SXG
			NIL,;				   				// Folder			
			NIL,;                        		// PYME    
			NIL,;                               // X3_IDXSRV
			NIL,;                               // X3_ORTOGRA 
			NIL})                               // X3_IDXFLD  
		
    cTexto += 'Alterado o campo "BGL_QTD" com sucesso' + CHR(13) + CHR(10)     
EndIf  

                                    
SX3->(DbSetOrder(2))
If SX3->(MsSeek("BGS_QTD"))

    aAdd(aSX3,{"BGS",;						// Arquivo
			NIL,;								// Ordem
			"BGS_QTD",;					// Campo
			NIL,;								// Tipo
			6,;								// Tamanho
			NIL,;								// Decimal
			NIL,;						     	// Titulo
			NIL,; 								// Titulo SPA
			NIL,; 								// Titulo ENG
			NIL,;								// Descricao
			NIL,;								// Descricao SPA
			NIL,;								// Descricao ENG
			"999999",;			// Picture           			
			NIL,; // Valid
			NIL,;								// Usado
			NIL,;                               // Relacao
			NIL,;    					  		// F3
			NIL,;		 				 		// Nivel
	   		NIL,;	   	 						// Reserv
			NIL,;								// Check
			NIL,;								// Trigger
			NIL,;								// Propri
			NIL,;								// Browse
			NIL,;								// Visual
			NIL,;								// Context
			NIL,;								// Obrigat
			NIL,;								// VldUser
			NIL,;								// CBox
			NIL,;								// CBox SPA
			NIL,; 								// CBox ENG
			NIL,;							    // PictVar
			NIL,;								// When
			NIL,;								// IniBrw
			NIL,;								// SXG
			NIL,;				   				// Folder			
			NIL,;                        		// PYME    
			NIL,;                               // X3_IDXSRV
			NIL,;                               // X3_ORTOGRA 
			NIL})                               // X3_IDXFLD  
		
    cTexto += 'Alterado o campo "BGS_QTD" com sucesso' + CHR(13) + CHR(10)     
EndIf  
                                    



SX3->(DbSetOrder(2))
If SX3->(MsSeek("BHG_QTD"))

    aAdd(aSX3,{"BHG",;						// Arquivo
			NIL,;								// Ordem
			"BHG_QTD",;					// Campo
			NIL,;								// Tipo
			6,;								// Tamanho
			NIL,;								// Decimal
			NIL,;						     	// Titulo
			NIL,; 								// Titulo SPA
			NIL,; 								// Titulo ENG
			NIL,;								// Descricao
			NIL,;								// Descricao SPA
			NIL,;								// Descricao ENG
			"999999",;			// Picture           			
			NIL,; // Valid
			NIL,;								// Usado
			NIL,;                               // Relacao
			NIL,;    					  		// F3
			NIL,;		 				 		// Nivel
	   		NIL,;	   	 						// Reserv
			NIL,;								// Check
			NIL,;								// Trigger
			NIL,;								// Propri
			NIL,;								// Browse
			NIL,;								// Visual
			NIL,;								// Context
			NIL,;								// Obrigat
			NIL,;								// VldUser
			NIL,;								// CBox
			NIL,;								// CBox SPA
			NIL,; 								// CBox ENG
			NIL,;							    // PictVar
			NIL,;								// When
			NIL,;								// IniBrw
			NIL,;								// SXG
			NIL,;				   				// Folder			
			NIL,;                        		// PYME    
			NIL,;                               // X3_IDXSRV
			NIL,;                               // X3_ORTOGRA 
			NIL})                               // X3_IDXFLD  
		
    cTexto += 'Alterado o campo "BHG_QTD" com sucesso' + CHR(13) + CHR(10)     
EndIf  


SX3->(DbSetOrder(2))
If SX3->(MsSeek("BHF_QTD"))

    aAdd(aSX3,{"BHF",;						// Arquivo
			NIL,;								// Ordem
			"BHF_QTD",;					// Campo
			NIL,;								// Tipo
			6,;								// Tamanho
			NIL,;								// Decimal
			NIL,;						     	// Titulo
			NIL,; 								// Titulo SPA
			NIL,; 								// Titulo ENG
			NIL,;								// Descricao
			NIL,;								// Descricao SPA
			NIL,;								// Descricao ENG
			"999999",;			// Picture           			
			NIL,; // Valid
			NIL,;								// Usado
			NIL,;                               // Relacao
			NIL,;    					  		// F3
			NIL,;		 				 		// Nivel
	   		NIL,;	   	 						// Reserv
			NIL,;								// Check
			NIL,;								// Trigger
			NIL,;								// Propri
			NIL,;								// Browse
			NIL,;								// Visual
			NIL,;								// Context
			NIL,;								// Obrigat
			NIL,;								// VldUser
			NIL,;								// CBox
			NIL,;								// CBox SPA
			NIL,; 								// CBox ENG
			NIL,;							    // PictVar
			NIL,;								// When
			NIL,;								// IniBrw
			NIL,;								// SXG
			NIL,;				   				// Folder			
			NIL,;                        		// PYME    
			NIL,;                               // X3_IDXSRV
			NIL,;                               // X3_ORTOGRA 
			NIL})                               // X3_IDXFLD  
		
    cTexto += 'Alterado o campo "BHF_QTD" com sucesso' + CHR(13) + CHR(10)     
EndIf  
                                    

SX3->(DbSetOrder(2))
If SX3->(MsSeek("BYK_QTD"))

    aAdd(aSX3,{"BYK",;						// Arquivo
			NIL,;								// Ordem
			"BYK_QTD",;					// Campo
			NIL,;								// Tipo
			6,;								// Tamanho
			NIL,;								// Decimal
			NIL,;						     	// Titulo
			NIL,; 								// Titulo SPA
			NIL,; 								// Titulo ENG
			NIL,;								// Descricao
			NIL,;								// Descricao SPA
			NIL,;								// Descricao ENG
			"999999",;			// Picture           			
			NIL,; // Valid
			NIL,;								// Usado
			NIL,;                               // Relacao
			NIL,;    					  		// F3
			NIL,;		 				 		// Nivel
	   		NIL,;	   	 						// Reserv
			NIL,;								// Check
			NIL,;								// Trigger
			NIL,;								// Propri
			NIL,;								// Browse
			NIL,;								// Visual
			NIL,;								// Context
			NIL,;								// Obrigat
			NIL,;								// VldUser
			NIL,;								// CBox
			NIL,;								// CBox SPA
			NIL,; 								// CBox ENG
			NIL,;							    // PictVar
			NIL,;								// When
			NIL,;								// IniBrw
			NIL,;								// SXG
			NIL,;				   				// Folder			
			NIL,;                        		// PYME    
			NIL,;                               // X3_IDXSRV
			NIL,;                               // X3_ORTOGRA 
			NIL})                               // X3_IDXFLD  
		
    cTexto += 'Alterado o campo "BYK_QTD" com sucesso' + CHR(13) + CHR(10)     
EndIf  

SX3->(DbSetOrder(2))
If SX3->(MsSeek("BGD_QTD"))

    aAdd(aSX3,{"BGD",;						// Arquivo
			NIL,;								// Ordem
			"BGD_QTD",;					// Campo
			NIL,;								// Tipo
			6,;								// Tamanho
			NIL,;								// Decimal
			NIL,;						     	// Titulo
			NIL,; 								// Titulo SPA
			NIL,; 								// Titulo ENG
			NIL,;								// Descricao
			NIL,;								// Descricao SPA
			NIL,;								// Descricao ENG
			"999999",;			// Picture           			
			NIL,; // Valid
			NIL,;								// Usado
			NIL,;                               // Relacao
			NIL,;    					  		// F3
			NIL,;		 				 		// Nivel
	   		NIL,;	   	 						// Reserv
			NIL,;								// Check
			NIL,;								// Trigger
			NIL,;								// Propri
			NIL,;								// Browse
			NIL,;								// Visual
			NIL,;								// Context
			NIL,;								// Obrigat
			NIL,;								// VldUser
			NIL,;								// CBox
			NIL,;								// CBox SPA
			NIL,; 								// CBox ENG
			NIL,;							    // PictVar
			NIL,;								// When
			NIL,;								// IniBrw
			NIL,;								// SXG
			NIL,;				   				// Folder			
			NIL,;                        		// PYME    
			NIL,;                               // X3_IDXSRV
			NIL,;                               // X3_ORTOGRA 
			NIL})                               // X3_IDXFLD  
		
    cTexto += 'Alterado o campo "BGD_QTD" com sucesso' + CHR(13) + CHR(10)     
EndIf  
                                    
SX3->(DbSetOrder(2))
If SX3->(MsSeek("BHD_QTD"))

    aAdd(aSX3,{"BHD",;						// Arquivo
			NIL,;								// Ordem
			"BHD_QTD",;					// Campo
			NIL,;								// Tipo
			6,;								// Tamanho
			NIL,;								// Decimal
			NIL,;						     	// Titulo
			NIL,; 								// Titulo SPA
			NIL,; 								// Titulo ENG
			NIL,;								// Descricao
			NIL,;								// Descricao SPA
			NIL,;								// Descricao ENG
			"999999",;			// Picture           			
			NIL,; // Valid
			NIL,;								// Usado
			NIL,;                               // Relacao
			NIL,;    					  		// F3
			NIL,;		 				 		// Nivel
	   		NIL,;	   	 						// Reserv
			NIL,;								// Check
			NIL,;								// Trigger
			NIL,;								// Propri
			NIL,;								// Browse
			NIL,;								// Visual
			NIL,;								// Context
			NIL,;								// Obrigat
			NIL,;								// VldUser
			NIL,;								// CBox
			NIL,;								// CBox SPA
			NIL,; 								// CBox ENG
			NIL,;							    // PictVar
			NIL,;								// When
			NIL,;								// IniBrw
			NIL,;								// SXG
			NIL,;				   				// Folder			
			NIL,;                        		// PYME    
			NIL,;                               // X3_IDXSRV
			NIL,;                               // X3_ORTOGRA 
			NIL})                               // X3_IDXFLD  
		
    cTexto += 'Alterado o campo "BHD_QTD" com sucesso' + CHR(13) + CHR(10)     
EndIf  
                                    
                                    
                                    SX3->(DbSetOrder(2))
If SX3->(MsSeek("BCW_QTD"))

    aAdd(aSX3,{"BCW",;						// Arquivo
			NIL,;								// Ordem
			"BCW_QTD",;					// Campo
			NIL,;								// Tipo
			6,;								// Tamanho
			NIL,;								// Decimal
			NIL,;						     	// Titulo
			NIL,; 								// Titulo SPA
			NIL,; 								// Titulo ENG
			NIL,;								// Descricao
			NIL,;								// Descricao SPA
			NIL,;								// Descricao ENG
			"999999",;			// Picture           			
			NIL,; // Valid
			NIL,;								// Usado
			NIL,;                               // Relacao
			NIL,;    					  		// F3
			NIL,;		 				 		// Nivel
	   		NIL,;	   	 						// Reserv
			NIL,;								// Check
			NIL,;								// Trigger
			NIL,;								// Propri
			NIL,;								// Browse
			NIL,;								// Visual
			NIL,;								// Context
			NIL,;								// Obrigat
			NIL,;								// VldUser
			NIL,;								// CBox
			NIL,;								// CBox SPA
			NIL,; 								// CBox ENG
			NIL,;							    // PictVar
			NIL,;								// When
			NIL,;								// IniBrw
			NIL,;								// SXG
			NIL,;				   				// Folder			
			NIL,;                        		// PYME    
			NIL,;                               // X3_IDXSRV
			NIL,;                               // X3_ORTOGRA 
			NIL})                               // X3_IDXFLD  
		
    cTexto += 'Alterado o campo "BCW_QTD" com sucesso' + CHR(13) + CHR(10)     
EndIf  
                                    

SX3->(DbSetOrder(2))
If SX3->(MsSeek("BHI_QTD"))

    aAdd(aSX3,{"BHI",;						// Arquivo
			NIL,;								// Ordem
			"BHI_QTD",;					// Campo
			NIL,;								// Tipo
			6,;								// Tamanho
			NIL,;								// Decimal
			NIL,;						     	// Titulo
			NIL,; 								// Titulo SPA
			NIL,; 								// Titulo ENG
			NIL,;								// Descricao
			NIL,;								// Descricao SPA
			NIL,;								// Descricao ENG
			"999999",;			// Picture           			
			NIL,; // Valid
			NIL,;								// Usado
			NIL,;                               // Relacao
			NIL,;    					  		// F3
			NIL,;		 				 		// Nivel
	   		NIL,;	   	 						// Reserv
			NIL,;								// Check
			NIL,;								// Trigger
			NIL,;								// Propri
			NIL,;								// Browse
			NIL,;								// Visual
			NIL,;								// Context
			NIL,;								// Obrigat
			NIL,;								// VldUser
			NIL,;								// CBox
			NIL,;								// CBox SPA
			NIL,; 								// CBox ENG
			NIL,;							    // PictVar
			NIL,;								// When
			NIL,;								// IniBrw
			NIL,;								// SXG
			NIL,;				   				// Folder			
			NIL,;                        		// PYME    
			NIL,;                               // X3_IDXSRV
			NIL,;                               // X3_ORTOGRA 
			NIL})                               // X3_IDXFLD  
		
    cTexto += 'Alterado o campo "BHI_QTD" com sucesso' + CHR(13) + CHR(10)     
EndIf  
                                    

SX3->(DbSetOrder(2))
If SX3->(MsSeek("BHJ_QTD"))

    aAdd(aSX3,{"BHJ",;						// Arquivo
			NIL,;								// Ordem
			"BHJ_QTD",;					// Campo
			NIL,;								// Tipo
			6,;								// Tamanho
			NIL,;								// Decimal
			NIL,;						     	// Titulo
			NIL,; 								// Titulo SPA
			NIL,; 								// Titulo ENG
			NIL,;								// Descricao
			NIL,;								// Descricao SPA
			NIL,;								// Descricao ENG
			"999999",;			// Picture           			
			NIL,; // Valid
			NIL,;								// Usado
			NIL,;                               // Relacao
			NIL,;    					  		// F3
			NIL,;		 				 		// Nivel
	   		NIL,;	   	 						// Reserv
			NIL,;								// Check
			NIL,;								// Trigger
			NIL,;								// Propri
			NIL,;								// Browse
			NIL,;								// Visual
			NIL,;								// Context
			NIL,;								// Obrigat
			NIL,;								// VldUser
			NIL,;								// CBox
			NIL,;								// CBox SPA
			NIL,; 								// CBox ENG
			NIL,;							    // PictVar
			NIL,;								// When
			NIL,;								// IniBrw
			NIL,;								// SXG
			NIL,;				   				// Folder			
			NIL,;                        		// PYME    
			NIL,;                               // X3_IDXSRV
			NIL,;                               // X3_ORTOGRA 
			NIL})                               // X3_IDXFLD  
		
    cTexto += 'Alterado o campo "BHJ_QTD" com sucesso' + CHR(13) + CHR(10)     
EndIf  
                                    

SX3->(DbSetOrder(2))
If SX3->(MsSeek("BHK_QTD"))

    aAdd(aSX3,{"BHK",;						// Arquivo
			NIL,;								// Ordem
			"BHK_QTD",;					// Campo
			NIL,;								// Tipo
			6,;								// Tamanho
			NIL,;								// Decimal
			NIL,;						     	// Titulo
			NIL,; 								// Titulo SPA
			NIL,; 								// Titulo ENG
			NIL,;								// Descricao
			NIL,;								// Descricao SPA
			NIL,;								// Descricao ENG
			"999999",;			// Picture           			
			NIL,; // Valid
			NIL,;								// Usado
			NIL,;                               // Relacao
			NIL,;    					  		// F3
			NIL,;		 				 		// Nivel
	   		NIL,;	   	 						// Reserv
			NIL,;								// Check
			NIL,;								// Trigger
			NIL,;								// Propri
			NIL,;								// Browse
			NIL,;								// Visual
			NIL,;								// Context
			NIL,;								// Obrigat
			NIL,;								// VldUser
			NIL,;								// CBox
			NIL,;								// CBox SPA
			NIL,; 								// CBox ENG
			NIL,;							    // PictVar
			NIL,;								// When
			NIL,;								// IniBrw
			NIL,;								// SXG
			NIL,;				   				// Folder			
			NIL,;                        		// PYME    
			NIL,;                               // X3_IDXSRV
			NIL,;                               // X3_ORTOGRA 
			NIL})                               // X3_IDXFLD  
		
    cTexto += 'Alterado o campo "BHK_QTD" com sucesso' + CHR(13) + CHR(10)     
EndIf  
                                    
SX3->(DbSetOrder(2))
If SX3->(MsSeek("BHC_QTD"))

    aAdd(aSX3,{"BHC",;						// Arquivo
			NIL,;								// Ordem
			"BHC_QTD",;					// Campo
			NIL,;								// Tipo
			6,;								// Tamanho
			NIL,;								// Decimal
			NIL,;						     	// Titulo
			NIL,; 								// Titulo SPA
			NIL,; 								// Titulo ENG
			NIL,;								// Descricao
			NIL,;								// Descricao SPA
			NIL,;								// Descricao ENG
			"999999",;			// Picture           			
			NIL,; // Valid
			NIL,;								// Usado
			NIL,;                               // Relacao
			NIL,;    					  		// F3
			NIL,;		 				 		// Nivel
	   		NIL,;	   	 						// Reserv
			NIL,;								// Check
			NIL,;								// Trigger
			NIL,;								// Propri
			NIL,;								// Browse
			NIL,;								// Visual
			NIL,;								// Context
			NIL,;								// Obrigat
			NIL,;								// VldUser
			NIL,;								// CBox
			NIL,;								// CBox SPA
			NIL,; 								// CBox ENG
			NIL,;							    // PictVar
			NIL,;								// When
			NIL,;								// IniBrw
			NIL,;								// SXG
			NIL,;				   				// Folder			
			NIL,;                        		// PYME    
			NIL,;                               // X3_IDXSRV
			NIL,;                               // X3_ORTOGRA 
			NIL})                               // X3_IDXFLD  
		
    cTexto += 'Alterado o campo "BHC_QTD" com sucesso' + CHR(13) + CHR(10)     
EndIf  

SX3->(DbSetOrder(2))
If SX3->(MsSeek("BWW_QTD"))

    aAdd(aSX3,{"BWW",;						// Arquivo
			NIL,;								// Ordem
			"BWW_QTD",;					// Campo
			NIL,;								// Tipo
			6,;								// Tamanho
			NIL,;								// Decimal
			NIL,;						     	// Titulo
			NIL,; 								// Titulo SPA
			NIL,; 								// Titulo ENG
			NIL,;								// Descricao
			NIL,;								// Descricao SPA
			NIL,;								// Descricao ENG
			"999999",;			// Picture           			
			NIL,; // Valid
			NIL,;								// Usado
			NIL,;                               // Relacao
			NIL,;    					  		// F3
			NIL,;		 				 		// Nivel
	   		NIL,;	   	 						// Reserv
			NIL,;								// Check
			NIL,;								// Trigger
			NIL,;								// Propri
			NIL,;								// Browse
			NIL,;								// Visual
			NIL,;								// Context
			NIL,;								// Obrigat
			NIL,;								// VldUser
			NIL,;								// CBox
			NIL,;								// CBox SPA
			NIL,; 								// CBox ENG
			NIL,;							    // PictVar
			NIL,;								// When
			NIL,;								// IniBrw
			NIL,;								// SXG
			NIL,;				   				// Folder			
			NIL,;                        		// PYME    
			NIL,;                               // X3_IDXSRV
			NIL,;                               // X3_ORTOGRA 
			NIL})                               // X3_IDXFLD  
		
    cTexto += 'Alterado o campo "BWW_QTD" com sucesso' + CHR(13) + CHR(10)     
EndIf  


SX3->(DbSetOrder(2))
If SX3->(MsSeek("BSY_QTD"))

    aAdd(aSX3,{"BSY",;						// Arquivo
			NIL,;								// Ordem
			"BSY_QTD",;					// Campo
			NIL,;								// Tipo
			6,;								// Tamanho
			NIL,;								// Decimal
			NIL,;						     	// Titulo
			NIL,; 								// Titulo SPA
			NIL,; 								// Titulo ENG
			NIL,;								// Descricao
			NIL,;								// Descricao SPA
			NIL,;								// Descricao ENG
			"999999",;			// Picture           			
			NIL,; // Valid
			NIL,;								// Usado
			NIL,;                               // Relacao
			NIL,;    					  		// F3
			NIL,;		 				 		// Nivel
	   		NIL,;	   	 						// Reserv
			NIL,;								// Check
			NIL,;								// Trigger
			NIL,;								// Propri
			NIL,;								// Browse
			NIL,;								// Visual
			NIL,;								// Context
			NIL,;								// Obrigat
			NIL,;								// VldUser
			NIL,;								// CBox
			NIL,;								// CBox SPA
			NIL,; 								// CBox ENG
			NIL,;							    // PictVar
			NIL,;								// When
			NIL,;								// IniBrw
			NIL,;								// SXG
			NIL,;				   				// Folder			
			NIL,;                        		// PYME    
			NIL,;                               // X3_IDXSRV
			NIL,;                               // X3_ORTOGRA 
			NIL})                               // X3_IDXFLD  
		
    cTexto += 'Alterado o campo "BSY_QTD" com sucesso' + CHR(13) + CHR(10)     
EndIf                               

SX3->(DbSetOrder(2))
If SX3->(MsSeek("BZP_QTD"))

    aAdd(aSX3,{"BZP",;						// Arquivo
			NIL,;								// Ordem
			"BZP_QTD",;					// Campo
			NIL,;								// Tipo
			6,;								// Tamanho
			NIL,;								// Decimal
			NIL,;						     	// Titulo
			NIL,; 								// Titulo SPA
			NIL,; 								// Titulo ENG
			NIL,;								// Descricao
			NIL,;								// Descricao SPA
			NIL,;								// Descricao ENG
			"999999",;			// Picture           			
			NIL,; // Valid
			NIL,;								// Usado
			NIL,;                               // Relacao
			NIL,;    					  		// F3
			NIL,;		 				 		// Nivel
	   		NIL,;	   	 						// Reserv
			NIL,;								// Check
			NIL,;								// Trigger
			NIL,;								// Propri
			NIL,;								// Browse
			NIL,;								// Visual
			NIL,;								// Context
			NIL,;								// Obrigat
			NIL,;								// VldUser
			NIL,;								// CBox
			NIL,;								// CBox SPA
			NIL,; 								// CBox ENG
			NIL,;							    // PictVar
			NIL,;								// When
			NIL,;								// IniBrw
			NIL,;								// SXG
			NIL,;				   				// Folder			
			NIL,;                        		// PYME    
			NIL,;                               // X3_IDXSRV
			NIL,;                               // X3_ORTOGRA 
			NIL})                               // X3_IDXFLD  
		
    cTexto += 'Alterado o campo "BZP_QTD" com sucesso' + CHR(13) + CHR(10)     
EndIf  

SX3->(DbSetOrder(2))
If SX3->(MsSeek("BZ1_QTD"))

    aAdd(aSX3,{"BZ1",;						// Arquivo
			NIL,;								// Ordem
			"BZ1_QTD",;					// Campo
			NIL,;								// Tipo
			6,;								// Tamanho
			NIL,;								// Decimal
			NIL,;						     	// Titulo
			NIL,; 								// Titulo SPA
			NIL,; 								// Titulo ENG
			NIL,;								// Descricao
			NIL,;								// Descricao SPA
			NIL,;								// Descricao ENG
			"999999",;			// Picture           			
			NIL,; // Valid
			NIL,;								// Usado
			NIL,;                               // Relacao
			NIL,;    					  		// F3
			NIL,;		 				 		// Nivel
	   		NIL,;	   	 						// Reserv
			NIL,;								// Check
			NIL,;								// Trigger
			NIL,;								// Propri
			NIL,;								// Browse
			NIL,;								// Visual
			NIL,;								// Context
			NIL,;								// Obrigat
			NIL,;								// VldUser
			NIL,;								// CBox
			NIL,;								// CBox SPA
			NIL,; 								// CBox ENG
			NIL,;							    // PictVar
			NIL,;								// When
			NIL,;								// IniBrw
			NIL,;								// SXG
			NIL,;				   				// Folder			
			NIL,;                        		// PYME    
			NIL,;                               // X3_IDXSRV
			NIL,;                               // X3_ORTOGRA 
			NIL})                               // X3_IDXFLD  
		
    cTexto += 'Alterado o campo "BZ1_QTD" com sucesso' + CHR(13) + CHR(10)     
EndIf  

SX3->(DbSetOrder(2))
If SX3->(MsSeek("BWA_QTD"))

    aAdd(aSX3,{"BWA",;						// Arquivo
			NIL,;								// Ordem
			"BWA_QTD",;					// Campo
			NIL,;								// Tipo
			6,;								// Tamanho
			NIL,;								// Decimal
			NIL,;						     	// Titulo
			NIL,; 								// Titulo SPA
			NIL,; 								// Titulo ENG
			NIL,;								// Descricao
			NIL,;								// Descricao SPA
			NIL,;								// Descricao ENG
			"999999",;			// Picture           			
			NIL,; // Valid
			NIL,;								// Usado
			NIL,;                               // Relacao
			NIL,;    					  		// F3
			NIL,;		 				 		// Nivel
	   		NIL,;	   	 						// Reserv
			NIL,;								// Check
			NIL,;								// Trigger
			NIL,;								// Propri
			NIL,;								// Browse
			NIL,;								// Visual
			NIL,;								// Context
			NIL,;								// Obrigat
			NIL,;								// VldUser
			NIL,;								// CBox
			NIL,;								// CBox SPA
			NIL,; 								// CBox ENG
			NIL,;							    // PictVar
			NIL,;								// When
			NIL,;								// IniBrw
			NIL,;								// SXG
			NIL,;				   				// Folder			
			NIL,;                        		// PYME    
			NIL,;                               // X3_IDXSRV
			NIL,;                               // X3_ORTOGRA 
			NIL})                               // X3_IDXFLD  
		
    cTexto += 'Alterado o campo "BWA_QTD" com sucesso' + CHR(13) + CHR(10)     
EndIf  

SX3->(DbSetOrder(2))
If SX3->(MsSeek("BV2_QTD"))

    aAdd(aSX3,{"BV2",;						// Arquivo
			NIL,;								// Ordem
			"BV2_QTD",;					// Campo
			NIL,;								// Tipo
			6,;								// Tamanho
			NIL,;								// Decimal
			NIL,;						     	// Titulo
			NIL,; 								// Titulo SPA
			NIL,; 								// Titulo ENG
			NIL,;								// Descricao
			NIL,;								// Descricao SPA
			NIL,;								// Descricao ENG
			"999999",;			// Picture           			
			NIL,; // Valid
			NIL,;								// Usado
			NIL,;                               // Relacao
			NIL,;    					  		// F3
			NIL,;		 				 		// Nivel
	   		NIL,;	   	 						// Reserv
			NIL,;								// Check
			NIL,;								// Trigger
			NIL,;								// Propri
			NIL,;								// Browse
			NIL,;								// Visual
			NIL,;								// Context
			NIL,;								// Obrigat
			NIL,;								// VldUser
			NIL,;								// CBox
			NIL,;								// CBox SPA
			NIL,; 								// CBox ENG
			NIL,;							    // PictVar
			NIL,;								// When
			NIL,;								// IniBrw
			NIL,;								// SXG
			NIL,;				   				// Folder			
			NIL,;                        		// PYME    
			NIL,;                               // X3_IDXSRV
			NIL,;                               // X3_ORTOGRA 
			NIL})                               // X3_IDXFLD  
		
    cTexto += 'Alterado o campo "BV2_QTD" com sucesso' + CHR(13) + CHR(10)     
EndIf  

SX3->(DbSetOrder(2))
If SX3->(MsSeek("BVA_QTD"))

    aAdd(aSX3,{"BVA",;						// Arquivo
			NIL,;								// Ordem
			"BVA_QTD",;					// Campo
			NIL,;								// Tipo
			6,;								// Tamanho
			NIL,;								// Decimal
			NIL,;						     	// Titulo
			NIL,; 								// Titulo SPA
			NIL,; 								// Titulo ENG
			NIL,;								// Descricao
			NIL,;								// Descricao SPA
			NIL,;								// Descricao ENG
			"999999",;			// Picture           			
			NIL,; // Valid
			NIL,;								// Usado
			NIL,;                               // Relacao
			NIL,;    					  		// F3
			NIL,;		 				 		// Nivel
	   		NIL,;	   	 						// Reserv
			NIL,;								// Check
			NIL,;								// Trigger
			NIL,;								// Propri
			NIL,;								// Browse
			NIL,;								// Visual
			NIL,;								// Context
			NIL,;								// Obrigat
			NIL,;								// VldUser
			NIL,;								// CBox
			NIL,;								// CBox SPA
			NIL,; 								// CBox ENG
			NIL,;							    // PictVar
			NIL,;								// When
			NIL,;								// IniBrw
			NIL,;								// SXG
			NIL,;				   				// Folder			
			NIL,;                        		// PYME    
			NIL,;                               // X3_IDXSRV
			NIL,;                               // X3_ORTOGRA 
			NIL})                               // X3_IDXFLD  
		
    cTexto += 'Alterado o campo "BVA_QTD" com sucesso' + CHR(13) + CHR(10)     
EndIf  


//
// Atualizando dicionário
//
//aSort( aSX3,,, { |x,y| x[1]+x[2]+x[3] < y[1]+y[2]+y[3] } )

//oProcess:SetRegua2( Len( aSX3 ) )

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

