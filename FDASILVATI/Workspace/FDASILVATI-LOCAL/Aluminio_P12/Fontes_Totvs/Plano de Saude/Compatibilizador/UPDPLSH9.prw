#Include "PROTHEUS.CH"
#Include "UPDGHPAD.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLSH9  ³ Autor ³ Microsiga		     ³ Data ³ 16/10/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ 	                                                           ³±±
±±³          ³ 															   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPLS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function UPDPLSH9()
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
Private cFNC      := 'TWEPLM' 
Private cRef      := "PTU A400 Versão 8.0 "
Private cRef1     := " "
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
		cTexto += Replicate("-",50)+CHR(13)+CHR(10)
		cTexto += "Grupo Empresa: " + aRecnoSM0[nI][2] + CHR(13) + CHR(10)
		
		ProcRegua(8)
		
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()  
        
	   
				
	    cTexto += PlsAtuSX3() 
	    cTexto += Replicate("-",50)+CHR(13)+CHR(10)      
	  
	    
		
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
Local cUsado         := ""
Local cUsFil   		:= ""
Local nNivFil			:= 1
Local cReserv        := ""   
Local nNivel         := 0
Local cResfil			:= ""
Local cAlias         := ""   
Local cOrdem         := ""
Local aEstrut := { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL",;
                   "X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,"X3_DESCRIC","X3_DESCSPA","X3_DESCENG",;
                   "X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
                   "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,;
                   "X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG",;
                   "X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME",;
                   "X3_IDXSRV","X3_ORTOGRA" ,"X3_IDXFLD"}     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Usado, Reservado e Nivel                                                   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                       
DbSelectarea("SX3")
SX3->(DbSetOrder(2))
// Pesquisa um campo existente para gravar o Reserv e o Usado
If SX3->(MsSeek("B7O_DESCRI")) // Este campo nao eh obrigatorio e permite alterar
	For nI := 1 To SX3->(FCount())
		If "X3_RESERV" $ SX3->(FieldName(nI))
			cReserv := "þA"//SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
		If "X3_USADO"  $ SX3->(FieldName(nI))
			cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
		If "X3_NIVEL"  $ SX3->(FieldName(nI))
			nNivel  := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
	Next
EndIf    

  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos B7O                                                                |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOrdem := "01"
If SX3->(MsSeek("B7O_FILIAL")) // campo filial
	While !SX3->(Eof()) .And. AllTrim(SX3->X3_ARQUIVO) == 'B7O' //.AND. AllTrim(SX3->X3_CAMPO) <> 'BA1_TELEFO'
		cOrdem := Soma1(cOrdem)
		SX3->(dbSkip())
	EndDo
EndIf

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7O",;						// Arquivo
			cOrdem,;							// Ordem
			"B7O_NVEXC",; 					// Campo
			"C",;								// Tipo
			 2,;								// Tamanho
			 0,;								// Decimal
			"Niv.Exclusao",; 					// X3_TITULO
			"",; 					// X3_TITSPA
			"",; 					// X3_TITENG
			"Nivel da Exclusao",; 			// X3_DESCRIC
			"",; 			// X3_DESCSPA
			"",; 			// X3_DESCENG
			"@!",;        					// Picture           			
			'',;								// Valid
			'€€€€€€€€€€€€€€€',;				// Usado
			'"01"',;                    			// Relacao
			"",; 					  		    // F3
			nNivel,;		 				   	// Nivel
	   		"†A",;	   	 						// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			'01=Prestador;02=Plano/Produto;03=Rede;04=Endereco;05=Plano x Rede;06=Plano x Endereco;07=Rede x Endereco;08=Plano x Rede x Ender',;// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"PTU A400 R406"}})	// HELP 
cTexto += 'Foi incluído o campo B7O_NVEXC com sucesso' + CHR(13) + CHR(10)

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7O",;						// Arquivo
			cOrdem,;							// Ordem
			"B7O_REDEXC",; 					// Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Rede Excluid",; 					// X3_TITULO
			"",; 					// X3_TITSPA
			"",; 					// X3_TITENG
			"Rede Excluida",; 			// X3_DESCRIC
			"",; 			// X3_DESCSPA
			"",; 			// X3_DESCENG
			"@!",;        					// Picture           			
			'',;								// Valid
			'€€€€€€€€€€€€€€€',;				// Usado
			'',;                    			// Relacao
			"",; 					  		    // F3
			nNivel,;		 				   	// Nivel
	   		"†A",;	   	 						// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			'',;								// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"PTU A400 R406"}})	// HELP 
cTexto += 'Foi incluído o campo B7O_REDEXC com sucesso' + CHR(13) + CHR(10)

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7O",;						// Arquivo
			cOrdem,;							// Ordem
			"B7O_ENDEXC",; 					// Campo
			"C",;								// Tipo
			 2,;								// Tamanho
			 0,;								// Decimal
			"End Excluido",; 					// X3_TITULO
			"",; 								// X3_TITSPA
			"",; 								// X3_TITENG
			"Endereco Excluido",; 			// X3_DESCRIC
			"",; 								// X3_DESCSPA
			"",; 								// X3_DESCENG
			"@!",;        					// Picture           			
			'',;								// Valid
			'€€€€€€€€€€€€€€€',;				// Usado
			'',;                    			// Relacao
			"",; 					  		    // F3
			nNivel,;		 				   	// Nivel
	   		"†A",;	   	 						// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			'',;								// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD  
			{"PTU A400 R406"}})				// HELP 
cTexto += 'Foi incluído o campo B7O_ENDEXC com sucesso' + CHR(13) + CHR(10)

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7O",;						// Arquivo
			cOrdem,;							// Ordem
			"B7O_DTBLOQ",; 					// Campo
			"D",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Data de Bloq",; 					// X3_TITULO
			"",; 					// X3_TITSPA
			"",; 					// X3_TITENG
			"Data de Bloqueio",; 			// X3_DESCRIC
			"",; 			// X3_DESCSPA
			"",; 			// X3_DESCENG
			"@!",;        					// Picture           			
			'',;								// Valid
			'€€€€€€€€€€€€€€€',;				// Usado
			'',;                    			// Relacao
			"",; 					  		    // F3
			nNivel,;		 				   	// Nivel
	   		"†A",;	   	 						// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			'',;								// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"PTU A400 R406"}})	// HELP 
cTexto += 'Foi incluído o campo B7O_DTBLOQ com sucesso' + CHR(13) + CHR(10)

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7O",;							// Arquivo
			cOrdem,;						// Ordem
			"B7O_PLAEXC",; 					// Campo
			"C",;							// Tipo
			 20,;							// Tamanho
			 0,;							// Decimal
			"Plano Exclui",; 				// X3_TITULO
			"",; 							// X3_TITSPA
			"",; 							// X3_TITENG
			"Plano Excluido",; 				// X3_DESCRIC
			"",; 							// X3_DESCSPA
			"",; 							// X3_DESCENG
			"@!",;        					// Picture           			
			'',;							// Valid
			'€€€€€€€€€€€€€€€',;				// Usado
			'',;                    			// Relacao
			"",; 					  		    // F3
			nNivel,;		 				   	// Nivel
	   		"†A",;	   	 						// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			'',;								// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"PTU A400 R406"}})	// HELP 
cTexto += 'Foi incluído o campo B7O_PLAEXC com sucesso' + CHR(13) + CHR(10)
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos BB8                                                                |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOrdem := "01"
If SX3->(MsSeek("BB8_FILIAL")) // campo filial
	While !SX3->(Eof()) .And. AllTrim(SX3->X3_ARQUIVO) == 'BB8' //.AND. AllTrim(SX3->X3_CAMPO) <> 'BA1_TELEFO'
		cOrdem := Soma1(cOrdem)
		SX3->(dbSkip())
	EndDo
EndIf

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"BB8",;						// Arquivo
			cOrdem,;							// Ordem
			"BB8_FIMATE",; 					// Campo
			"D",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Dt Fim Atend",; 					// X3_TITULO
			"",; 					// X3_TITSPA
			"",; 					// X3_TITENG
			"Data Final de Atendimento",; 			// X3_DESCRIC
			"",; 			// X3_DESCSPA
			"",; 			// X3_DESCENG
			"@!",;        					// Picture           			
			'',;								// Valid
			'€€€€€€€€€€€€€€',;				// Usado
			'',;                    			// Relacao
			"",; 					  		    // F3
			nNivel,;		 				   	// Nivel
	   		"þA",;	   	 						// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			'',;								// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Data Final do Atendimento de um prestador no local de atendimento, não será bloqueado pois ainda pode continuar atuando em outra função."}})	// HELP 
cTexto += 'Foi incluído o campo BB8_FIMATE com sucesso' + CHR(13) + CHR(10)      

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos BAU                                                                |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("BAU")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BAU"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BAU"
cOrdem := Soma1(SX3->X3_ORDEM)

	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{	"BAU",;					// Arquivo
				cOrdem,;				// Ordem
				"BAU_INDDOU",; 			// Campo
				"C",;					// Tipo
				 2,;					// Tamanho
				 0,;					// Decimal
				"Ind.Doutorado",; 		// X3_TITULO
				"Ind.Doutorado",; 		// X3_TITSPA
				"Ind.Doutorado",; 		// X3_TITENG
				"Ind. Doutorado/Pós-Doutorado",;   	// X3_DESCRIC
				"Ind. Doutorado/Pós-Doutorado",; 	// X3_DESCSPA
				"Ind. Doutorado/Pós-Doutorado",; 	// X3_DESCENG
				"@!",;        						// Picture           			
				'',;								// Valid
				'€€€€€€€€€€€€€€',;					// Usado
				"",;                    			// Relacao
				"",; 					  		    // F3
				nNivel,;		 				   	// Nivel
		   		"þA",;	   	 						// Reserv
				"",;								// Check
				"",;								// Trigger
				"S",;								// Propri
				"N",;								// Browse
				"A",;								// Visual
				"R",;								// Context
				"",;								// Obrigat
				"",;								// VldUser
				"1=Sim;2=Não",;						// CBox
				"1=Sim;2=Não",;			 			// CBox SPA
				"1=Sim;2=Não",;		 				// CBox ENG
				"",;							    // PictVar
				"",;								// When
				"",;								// IniBrw
				"",;								// SXG
				"",;				   				// Folder			
				"N",;                         		// PYME    
				"N",;                           	// X3_IDXSRV
				"N",;                               // X3_ORTOGRA 
				"N",;                               // X3_IDXFLD  
				{"Indicador de Doutorado ou Pós-doutorado",;
				"em saúde reconhecido pelo MEC."} })	// HELP 
	cTexto += 'Foi incluído o campo BAU_INDDOU com sucesso' + CHR(13) + CHR(10)        
EndIf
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
			If nJ < 40
				If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] != Nil
					FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
				EndIf              
				If aEstrut[nJ] == "L_DELETED"
					If Len(aSX3[nI]) == nJ .and. aSX3[nI,nJ] != Nil .and. aSX3[nI,nJ] == .T.
						DbDelete()
					 Endif
				Endif
			Else 
				PutHelp("P"+aSX3[nI,3],aSX3[nI,40],aSX3[nI,40],aSX3[nI,40],.T.)	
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