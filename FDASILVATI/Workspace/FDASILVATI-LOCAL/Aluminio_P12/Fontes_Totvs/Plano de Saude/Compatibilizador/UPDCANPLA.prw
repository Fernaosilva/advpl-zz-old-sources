#Include "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDCANPLA ³ Autor ³ Microsiga		     ³ Data ³ 26/02/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ 	                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPLS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDCANPLA()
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
Private cFNC      := "191624"
Private cRef      := "Resolução Normativa RNº412 - Cancelamento de Planos "
Private cRef1     := ""
Private cAlias    := ''

Set Dele On

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,")	
aadd(aSays,"e demais ajustes referentes a FNC abaixo:")				
aadd(aSays,"   Ticket: " + cFnc)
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
	
	    cTexto += GeraSX2()
	    cTexto += Replicate("-",50)+CHR(13)+CHR(10)
		
		cTexto += PlsAtuSX3()
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)  
		
  	    cTexto += GeraSIX()
		cTexto += Replicate("-",50)+CHR(13)+CHR(10)
	    
	    cTexto += PLSAtuSXB()
		cTexto += Replicate("-",50)+CHR(13)+CHR(10)                        
   		
   		cTexto += PLSAtuSXA()  
		cTexto += Replicate("-",50)+CHR(13)+CHR(10)  
			
		cTexto += PLSAtuSX5()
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
If SX3->(MsSeek("BA1_CODEMP")) // Este campo nao eh obrigatorio e permite alterar
	For nI := 1 To SX3->(FCount())
		If "X3_RESERV" $ SX3->(FieldName(nI))
			cReserv := "şA"//SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
		If "X3_USADO"  $ SX3->(FieldName(nI))
			cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
		If "X3_NIVEL"  $ SX3->(FieldName(nI))
			nNivel  := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
	Next
EndIf    

If SX3->(MsSeek("BA1_FILIAL")) // campo filial
	For nI := 1 To SX3->(FCount())
		If "X3_RESERV" $ SX3->(FieldName(nI))
			cResfil := "†A" //SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
		If "X3_USADO"  $ SX3->(FieldName(nI))
			cUsFil  := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
		If "X3_NIVEL"  $ SX3->(FieldName(nI))
			nNivFil  := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
	Next
EndIf        

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos B5J                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOrdem := "01"
aAdd(aSX3,{	"B5J",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B5J_FILIAL",;					    // Campo
			"C",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Filial",;		     	    		// Titulo
			"Filial",; 							// Titulo SPA
			"Filial",; 			 				// Titulo ENG
			"Filial",;	 	    	    		// Descricao
			"Filial",;						    // Descricao SPA
			"Filial",; 	   			 	    	// Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsFil,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivFil,;		 				   	// Nivel
	   		cResfil,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Filial do sistema."}})	// HELP 
    cTexto += 'Foi incluído o campo "B5J_FILIAL" com sucesso' + CHR(13) + CHR(10)   
   
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B5J",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B5J_CODIGO",;					    // Campo
			"C",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Cód.Solic.",;		    	 	 	// Titulo
			"Cód.Solic.",; 					// Titulo SPA
			"Cód.Solic.",; 			 		// Titulo ENG
			"Código Solicitação",;	 	    	// Descricao
			"Código Solicitação",;				// Descricao SPA
			"Código Solicitação",; 		 	    // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
	 		cUsado,;							// Usado
			'GetSX8Num("B5J","B5J_CODIGO")',;   // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Código sequencial da solicitação."}})			// HELP 
    cTexto += 'Foi incluído o campo "B5J_CODIGO" com sucesso' + CHR(13) + CHR(10)      
    

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B5J",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B5J_MATSOL",;					    // Campo
			"C",;								// Tipo
			 17,;								// Tamanho
			 0,;								// Decimal
			"Matrícula",;		    	 	   	// Titulo
			"Matrícula",; 				 		// Titulo SPA
			"Matrícula",; 			 	 		// Titulo ENG
			"Matrícula",;	 	     			// Descricao
			"Matrícula",;						// Descricao SPA
			"Matrícula",; 	  			 	    // Descricao ENG
			"@!",;        						// Picture           			
			"PL99BVldFi()",;					// Valid
	 		cUsado,;							// Usado
			"",;   							    // Relacao
			"BY2PLS",;    					 	// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"€",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"INCLUI",;							// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Matrícula do titular solicitante."}})			// HELP 
    cTexto += 'Foi incluído o campo "B5J_MATSOL" com sucesso' + CHR(13) + CHR(10)    
     


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B5J",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B5J_OPESOL",;					    // Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Oper.Solic.",;		    	 	   	// Titulo
			"Oper.Solic.",; 					// Titulo SPA
			"Oper.Solic.",; 			 		// Titulo ENG
			"Operadora Solicitante",;  			// Descricao
			"Operadora Solicitante",;			// Descricao SPA
			"Operadora Solicitante",; 	 	    // Descricao ENG
			"@!",;        						// Picture           			
			"",;								// Valid
	 		cUsado,;							// Usado
			"",;                                // Relacao
			"",; 		   					 	// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Operadora da família solicitante."}})			// HELP 
    cTexto += 'Foi incluído o campo "B5J_OPESOL" com sucesso' + CHR(13) + CHR(10)
    
    

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B5J",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B5J_CODEMP",;					    // Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Cód. Empresa",;		    	 	   	// Titulo
			"Cód. Empresa",; 				 		// Titulo SPA
			"Cód. Empresa",; 			 	 		// Titulo ENG
			"Código Empresa",;	 	     			// Descricao
			"Código Empresa",;						// Descricao SPA
			"Código Empresa",; 	  			 	    // Descricao ENG
			"@!",;        						// Picture           			
			"",;								// Valid
	 		cUsado,;							// Usado
			"",;                                // Relacao
			"",; 		   					 	// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Código da empresa da família solicitante."}})			// HELP 
    cTexto += 'Foi incluído o campo "B5J_CODEMP" com sucesso' + CHR(13) + CHR(10)
    
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B5J",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B5J_MATRIC",;					    // Campo
			"C",;								// Tipo
			 6,;								// Tamanho
			 0,;								// Decimal
			"Matrícula",;		    	 	   	// Titulo
			"Matrícula",; 				 		// Titulo SPA
			"Matrícula",; 			 	 		// Titulo ENG
			"Matrícula",;	 	     			// Descricao
			"Matrícula",;						// Descricao SPA
			"Matrícula",; 	  			 	    // Descricao ENG
			"@!",;        						// Picture           			
			"",;								// Valid
	 		cUsado,;							// Usado
			"",;                                // Relacao
			"",; 		   					 	// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Matrícula da família solicitante."}})			// HELP 
    cTexto += 'Foi incluído o campo "B5J_MATRIC" com sucesso' + CHR(13) + CHR(10)    
    
        
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B5J",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B5J_NOMSOL",;					    // Campo
			"C",;								// Tipo
			 70,;								// Tamanho
			 0,;								// Decimal
			"Solicitante",;		    	   		// Titulo
			"Solicitante",; 					// Titulo SPA
			"Solicitante",; 			 		// Titulo ENG
			"Solicitante",;	 	       			// Descricao
			"Solicitante",;			   			// Descricao SPA
			"Solicitante",; 	  		 	    // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
	 		cUsado,;							// Usado
			"IIf(INCLUI,'',Posicione('BA1',2,XFILIAL('BA1')+B5J->B5J_MATSOL,'BA1_NOMUSR'))",;// Relacao
			"",; 					  			// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"V",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"Posicione('BA1',2,XFILIAL('BA1')+B5J->B5J_MATSOL,'BA1_NOMUSR')",;// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Nome do Usuário."}})			// HELP 
    cTexto += 'Foi incluído o campo "B5J_NOMSOL" com sucesso' + CHR(13) + CHR(10)  
    

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B5J",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B5J_DATSOL",;					    // Campo
			"D",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Data Solic",;		    	 	  	// Titulo
			"Data Solic",; 				 		// Titulo SPA
			"Data Solic",; 			 	 		// Titulo ENG
			"Data Solicitação",;	 	    	// Descricao
			"Data Solicitação",;				// Descricao SPA
			"Data Solicitação",; 	  		    // Descricao ENG
			"@D",;        						// Picture           			
			"",; 								// Valid
	 		cUsado,;							// Usado
			"dDataBase",;                   // Relacao
			"",;    					 		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"€",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"INCLUI",; 						// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Data da solicitação."}})			// HELP 
    cTexto += 'Foi incluído o campo "B5J_DATSOL" com sucesso' + CHR(13) + CHR(10)  
           

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B5J",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B5J_HORSOL",;					    // Campo
			"C",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Hora Solic",;		    	 	  	// Titulo
			"Hora Solic",; 				 		// Titulo SPA
			"Hora Solic",; 			 	 		// Titulo ENG
			"Hora Solicitação",;	 	    	// Descricao
			"Hora Solicitação",;				// Descricao SPA
			"Hora Solicitação",; 	  		    // Descricao ENG
			"99:99:99",;   						// Picture           			
			"",; 								// Valid
	 		cUsado,;							// Usado
			"TIME()",;                  		 // Relacao
			"",;    					 		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",; 						  		// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Hora da solicitação."}})			// HELP 
    cTexto += 'Foi incluído o campo "B5J_HORSOL" com sucesso' + CHR(13) + CHR(10)  
    
     
 cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B5J",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B5J_DATBLO",;					    // Campo
			"D",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Data Bloqu.",;		    	 	// Titulo
			"Data Bloqu.",; 				 	// Titulo SPA
			"Data Bloqu.",; 			 	 	// Titulo ENG
			"Data Bloqueio",;	 	    		// Descricao
			"Data Bloqueio",;		   			// Descricao SPA
			"Data Bloqueio",; 	  		 	    // Descricao ENG
			"@D",;        						// Picture           			
			"",; 								// Valid
	 		cUsado,;							// Usado
			"",;                 			   // Relacao
			"",;    					 		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",; 				   		 		// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Data em que foi efetuado o bloqueio."}})			// HELP 
    cTexto += 'Foi incluído o campo "B5J_DATBLO" com sucesso' + CHR(13) + CHR(10)  
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B5J",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B5J_HORBLO",;					    // Campo
			"C",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Hora Bloqu.",;		    	 	  	// Titulo
			"Hora Bloqu.",; 				 		// Titulo SPA
			"Hora Bloqu.",; 			 	 		// Titulo ENG
			"Hora Bloqueio",;		 	    	// Descricao
			"Hora Bloqueio",;					// Descricao SPA
			"Hora Bloqueio",; 	  			    // Descricao ENG
			"99:99:99",;   						// Picture           			
			"",; 								// Valid
	 		cUsado,;							// Usado
			"",;  		                		 // Relacao
			"",;    					 		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",; 						  		// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Hora da solicitação."}})			// HELP 
    cTexto += 'Foi incluído o campo "B5J_HORBLO" com sucesso' + CHR(13) + CHR(10)  
        
 cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B5J",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B5J_ORISOL",;					    // Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Orig.Solic",;		    	 	  	// Titulo
			"Orig.Solic",; 				 		// Titulo SPA
			"Orig.Solic",; 			 	 		// Titulo ENG
			"Origem Solicitação",;	 	    	// Descricao
			"Origem Solicitação",;				// Descricao SPA
			"Origem Solicitação",; 	  		    // Descricao ENG
			"@!",;        						// Picture           			
			'Pertence("123")',; 				// Valid
	 		cUsado,;							// Usado
			"1",;                               // Relacao
			"",;    					 		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"€",;								// Obrigat
			"",;								// VldUser
			"1=Presencial;2=Call Center;3=Portal Web",;	// CBox
			"1=Presencial;2=Call Center;3=Portal Web",;	// CBox SPA
			"1=Presencial;2=Call Center;3=Portal Web",;	// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Origem da solicitação."}})			// HELP 
    cTexto += 'Foi incluído o campo "B5J_ORISOL" com sucesso' + CHR(13) + CHR(10) 
       
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B5J",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B5J_STATUS",;					    // Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Status",;		    	 	  		// Titulo
			"Status",; 				 	  		// Titulo SPA
			"Status",; 			 	 	  		// Titulo ENG
			"Status",;	 	      				// Descricao
			"Status",;			  				// Descricao SPA
			"Status",; 	  					    // Descricao ENG
			"@!",;        						// Picture           			
			'Pertence("012")',; 				// Valid
	 		cUsado,;							// Usado
			"0",;                               // Relacao
			"",;    					 		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"€",;								// Obrigat
			"",;								// VldUser
			"0=Pendente;1=Bloqueio Efetuado;2=Confim. Emitida",;// CBox
			"0=Pendente;1=Bloqueio Efetuado;2=Confim. Emitida",;// CBox SPA
			"0=Pendente;1=Bloqueio Efetuado;2=Confim. Emitida",;// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Status que se encontra a solicitação."}})			// HELP 
    cTexto += 'Foi incluído o campo "B5J_STATUS" com sucesso' + CHR(13) + CHR(10)     


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B5J",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B5J_EMAIL",;					    // Campo
			"C",;								// Tipo
			 60,;								// Tamanho
			 0,;								// Decimal
			"E-mail",;		    	 	   		// Titulo
			"E-mail",; 				 			// Titulo SPA
			"E-mail",; 			 	 			// Titulo ENG
			"E-mail",;	 	     	  			// Descricao
			"E-mail",;					   		// Descricao SPA
			"E-mail",; 	  			 	    	// Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
	 		cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"E-mail para envio dos relatórios."}})			// HELP 
    cTexto += 'Foi incluído o campo "B5J_EMAIL" com sucesso' + CHR(13) + CHR(10) 


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B5J",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B5J_PROTOC",;					    // Campo
			"C",;								// Tipo
			 20,;								// Tamanho
			 0,;								// Decimal
			"Protocolo",;		    	 	   	// Titulo
			"Protocolo",; 				 		// Titulo SPA
			"Protocolo",; 			 	 		// Titulo ENG
			"Protocolo",;	 	     	  		// Descricao
			"Protocolo",;						// Descricao SPA
			"Protocolo",; 	  			 	   	// Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
	 		cUsado,;							// Usado
			"",;       							 // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"€",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Número do protocolo de atendimento."}})			// HELP 
    cTexto += 'Foi incluído o campo "B5J_PROTOC" com sucesso' + CHR(13) + CHR(10)  
    
    
cOrdem := Soma1(cOrdem)
AADD(aSX3,{"B5J",; 					   		// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B5J_OBSERV",; 					// X3_CAMPO
			"M",; 							// X3_TIPO
			100,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Observacao",; 			 		// X3_TITULO
			"Observacao",; 			  		// X3_TITSPA
			"Observacao",; 			  		// X3_TITENG
			"Observacao",; 	   				// X3_DESCRIC
			"Observacao",; 	  				// X3_DESCSPA
			"Observacao",; 	   				// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			"",;							// X3_RELACAO
			"",;							// X3_F3
			0,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"A",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",;  							// X3_CBOX
			"",; 							// X3_CBOXSPA
			"",;  							// X3_CBOXENG
			"",;							// X3_PICTVAR
			'',; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Observações da solicitação.."}})	// HELP 
	cTexto += 'Foi incluído o campo "B5J_OBSERV" com sucesso' + CHR(13) + CHR(10)   
	               
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos B5K                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOrdem := "01"
aAdd(aSX3,{	"B5K",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B5K_FILIAL",;					    // Campo
			"C",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Filial",;		     	    		// Titulo
			"Filial",; 							// Titulo SPA
			"Filial",; 			 				// Titulo ENG
			"Filial",;	 	    	    		// Descricao
			"Filial",;						    // Descricao SPA
			"Filial",; 	   			 	    	// Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsFil,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivFil,;		 				   	// Nivel
	   		cResfil,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Filial do sistema."}})	// HELP 
    cTexto += 'Foi incluído o campo "B5K_FILIAL" com sucesso' + CHR(13) + CHR(10)   
    


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B5K",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B5K_CODIGO",;					    // Campo
			"C",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Cód.Solic.",;		    	 	 	// Titulo
			"Cód.Solic.",; 					// Titulo SPA
			"Cód.Solic.",; 			 		// Titulo ENG
			"Código Solicitação",;	 	    	// Descricao
			"Código Solicitação",;				// Descricao SPA
			"Código Solicitação",; 		 	    // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
	 		cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Código sequencial da solicitação."}})			// HELP 
    cTexto += 'Foi incluído o campo "B5K_CODIGO" com sucesso' + CHR(13) + CHR(10)   
    
  /*
 cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B5K",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B5K_SEQUEN",;					    // Campo
			"C",;								// Tipo
			 2,;								// Tamanho
			 0,;								// Decimal
			"Seq.",;			    	 	 	// Titulo
			"Seq.",; 							// Titulo SPA
			"Seq.",; 			 				// Titulo ENG
			"Sequencial",;	 	    			// Descricao
			"Sequencial",;						// Descricao SPA
			"Sequencial",; 				 	    // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
	 		cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Código sequencial da solicitação."}})			// HELP 
    cTexto += 'Foi incluído o campo "B5K_SEQUEN" com sucesso' + CHR(13) + CHR(10)   
  */     

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B5K",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B5K_MATUSU",;					    // Campo
			"C",;								// Tipo
			 17,;								// Tamanho
			 0,;								// Decimal
			"Matric",;		    	 	   		// Titulo
			"Matric",; 				 			// Titulo SPA
			"Matric",; 			 	 			// Titulo ENG
			"Matrícula",;	 	     			// Descricao
			"Matrícula",;						// Descricao SPA
			"Matrícula",; 	  			 	    // Descricao ENG
			"@!",;        						// Picture           			
			"PL99BVldFi()",; 					// Valid
	 		cUsado,;							// Usado
			"",;                                // Relacao
			"B5KMAT",; 					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Matrícula do titular solicitante."}})			// HELP 
    cTexto += 'Foi incluído o campo "B5K_MATUSU" com sucesso' + CHR(13) + CHR(10) 


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B5K",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B5K_NOMBEN",;					    // Campo
			"C",;								// Tipo
			 70,;								// Tamanho
			 0,;								// Decimal
			"Benefic.",;		    	 	   	// Titulo
			"Benefic.",; 				 		// Titulo SPA
			"Benefic.",; 			 	 		// Titulo ENG
			"Beneficiário",;	 	     		// Descricao
			"Beneficiário",;					// Descricao SPA
			"Beneficiário",; 	  			    // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
	 		cUsado,;							// Usado
			"If(INCLUI,'',Posicione('BA1',2,XFILIAL('BA1')+B5K->B5K_MATUSU,'BA1_NOMUSR'))",;// Relacao
			"",; 					  	     	// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"V",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Nome do Beneficiário."}})		  		// HELP 
    cTexto += 'Foi incluído o campo "B5K_NOMBEN" com sucesso' + CHR(13) + CHR(10) 


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B5K",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B5K_CPFUSR",;					    // Campo
			"C",;								// Tipo
			 11,;								// Tamanho
			 0,;								// Decimal
			"CPF",;		    	 	   	// Titulo
			"CPF",; 				 		// Titulo SPA
			"CPF",; 			 	 		// Titulo ENG
			"CPF do Beneficiário",;	 	     		// Descricao
			"CPF do Beneficiário",;					// Descricao SPA
			"CPF do Beneficiário",; 	  			    // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
	 		cUsado,;							// Usado
			"If(INCLUI,'',Posicione('BA1',2,XFILIAL('BA1')+B5K->B5K_MATUSU,'BA1_CPFUSR'))",;// Relacao
			"",; 					  	     	// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"V",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"CPF do Beneficiário."}})		  		// HELP 
    cTexto += 'Foi incluído o campo "B5K_CPFUSR" com sucesso' + CHR(13) + CHR(10) 


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B5K",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B5K_DATINC",;					    // Campo
			"D",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Dt. Inclusão",;		    	 	// Titulo
			"Dt. Inclusão",; 				 	// Titulo SPA
			"Dt. Inclusão",; 			 	 	// Titulo ENG
			"Data Inclusão do Usuario",;	 	// Descricao
			"Data Inclusão do Usuario",;		// Descricao SPA
			"Data Inclusão do Usuario",; 	    // Descricao ENG
			"@D",;        						// Picture           			
			"",; 								// Valid
	 		cUsado,;							// Usado
			"If(INCLUI,'',Posicione('BA1',2,XFILIAL('BA1')+B5K->B5K_MATUSU,'BA1_DATINC'))",;// Relacao
			"",; 					  	     	// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"V",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Data de inclusão do beneficiário."}})		  		// HELP 
    cTexto += 'Foi incluído o campo "B5K_DATINC" com sucesso' + CHR(13) + CHR(10) 
    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos B00                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
SX3->(DbSetOrder(2))
If SX3->(MsSeek("B00_TIPPRO"))
	AADD(aSX3,{"B00",; 					// 1 - X3_ARQUIVO
			nil,; 							// X3_ORDEM
			"B00_TIPPRO",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			1,;						   		// X3_TAMANHO
			0,;								// X3_DECIMAL
			nil,; 				  			// X3_TITULO
			nil,; 				  			// X3_TITSPA
			nil,; 				   			// X3_TITENG
			nil,;  						// X3_DESCRIC
			nil,; 							// X3_DESCSPA
			nil,; 							// X3_DESCENG
			nil,; 							// X3_PICTURE
			nil,;    						// X3_VALID
			nil,; 					  		// X3_USADO			
			nil,;							// X3_RELACAO
			nil,;							// X3_F3
			nil,; 							// X3_NIVEL
			nil,; 					 		// X3_RESERV
			nil,; 							// X3_CHECK
			nil,;							// X3_TRIGGER
			nil,; 							// X3_PROPRI
			nil,; 							// X3_BROWSE
			nil,; 							// X3_VISUAL
			nil,;							// X3_CONTEXT
			nil,; 							// X3_OBRIGAT
			nil,; 							// X3_VLDUSER
			"1=Atend. PLS;2=Atend. TMK;3=Atend. PLS e TMK;4=Cancel.Plano",;// X3_CBOX
			"1=Atend. PLS;2=Atend. TMK;3=Atend. PLS e TMK;4=Cancel.Plano",;// X3_CBOXSPA
			"1=Atend. PLS;2=Atend. TMK;3=Atend. PLS e TMK;4=Cancel.Plano",;// X3_CBOXENG
			nil,;							// X3_PICTVAR
			nil,; 							// X3_WHEN
			nil,; 							// X3_INIBRW
			nil,;							// X3_GRPSXG
			nil,;							// X3_FOLDER
			nil,;                        	// PYME    
			nil,;                           // X3_IDXSRV
			nil,;                           // X3_ORTOGRA 
			nil,;                           // X3_IDXFLD     
			{"Tipo do protocolo."}})	// HELP 
	cTexto += 'Foi alterado o campo "B00_COD" com sucesso' + CHR(13) + CHR(10) 
EndIf

SX3->(DbSetOrder(1))
SX3->(MsSeek("B00"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B00"     
	
	cOrdem := Soma1(cOrdem,2)
	AADD(aSX3,{"B00",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B00_SOLCAN",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			10,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Cód.Solic",; 			 		// X3_TITULO
			"Cód.Solic",; 			  		// X3_TITSPA
			"Cód.Solic",; 			  		// X3_TITENG
			"Código Solicitacao",; 	   		// X3_DESCRIC
			"Código Solicitacao",; 	   		// X3_DESCSPA
			"Código Solicitacao",; 			// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			"",;							// X3_RELACAO
			"",;							// X3_F3
			0,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",;  							// X3_CBOX
			"",; 							// X3_CBOXSPA
			"",;  							// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"5",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Código da solicitação de cancelamento",;
			"do plano."}})	// HELP 
	cTexto += 'Foi incluído o campo "B00_SOLCAN" com sucesso' + CHR(13) + CHR(10)      
	
	
	 cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{	"B00",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B00_ORICAN",;					    // Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Orig.Solic",;		    	 	  	// Titulo
			"Orig.Solic",; 				 		// Titulo SPA
			"Orig.Solic",; 			 	 		// Titulo ENG
			"Origem Solicitação",;	 	    	// Descricao
			"Origem Solicitação",;				// Descricao SPA
			"Origem Solicitação",; 	  		    // Descricao ENG
			"@!",;        						// Picture           			
			'Pertence("123")',; 				// Valid
	 		cUsado,;							// Usado
			"1",;                               // Relacao
			"",;    					 		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"1=Presencial;2=Call Center;3=Portal Web",;	// CBox
			"1=Presencial;2=Call Center;3=Portal Web",;	// CBox SPA
			"1=Presencial;2=Call Center;3=Portal Web",;	// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"5",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Origem da solicitação."}})			// HELP 
    cTexto += 'Foi incluído o campo "B00_ORICAN" com sucesso' + CHR(13) + CHR(10) 
       
    
	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{	"B00",;					  		// Arquivo
			cOrdem,;							// Ordem
			"B00_STACAN",;					    // Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Status",;		    	 	  		// Titulo
			"Status",; 				 	  		// Titulo SPA
			"Status",; 			 	 	  		// Titulo ENG
			"Status Cancelamento",;	 	     	// Descricao
			"Status Cancelamento",;			 	// Descricao SPA
			"Status Cancelamento",; 	  	    // Descricao ENG
			"@!",;        						// Picture           			
			'Pertence("012")',; 				// Valid
	 		cUsado,;							// Usado
			"1",;                               // Relacao
			"",;    					 		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"0=Pendente;1=Bloqueio Efetuado;2=Confim. Emitida",;// CBox
			"0=Pendente;1=Bloqueio Efetuado;2=Confim. Emitida",;// CBox SPA
			"0=Pendente;1=Bloqueio Efetuado;2=Confim. Emitida",;// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"5",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Status que se encontra a solicitação."}})			// HELP 
    cTexto += 'Foi incluído o campo "B00_STACAN" com sucesso' + CHR(13) + CHR(10) 
      
	
	cOrdem := Soma1(cOrdem,2)
	AADD(aSX3,{"B00",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B00_OBSCAN",; 					// X3_CAMPO
			"M",; 							// X3_TIPO
			100,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Observ.",; 			 		// X3_TITULO
			"Observ.",; 			  		// X3_TITSPA
			"Observ.",; 			  		// X3_TITENG
			"Observações Cancelamento",; 	// X3_DESCRIC
			"Observações Cancelamento",; 	// X3_DESCSPA
			"Observações Cancelamento",; 	// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			"",;							// X3_RELACAO
			"",;							// X3_F3
			0,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"A",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",;  							// X3_CBOX
			"",; 							// X3_CBOXSPA
			"",;  							// X3_CBOXENG
			"",;							// X3_PICTVAR
			'',; 	   						// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"5",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Observações cancelamento do Plano."}})	// HELP 
	cTexto += 'Foi incluído o campo "B00_OBSCAN" com sucesso' + CHR(13) + CHR(10)
EndIf	
	                    

SX3->(DbSetOrder(1))
SX3->(MsSeek("BC3"+"ZZ",.T.))
SX3->(DbSkip(-1))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos BC3                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BC3"     
	
	cOrdem := Soma1(cOrdem,2)
	AADD(aSX3,{"BC3",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"BC3_SOL412",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			1,;								// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Sol.RN412",; 			 		// X3_TITULO
			"Sol.RN412",; 			  		// X3_TITSPA
			"Sol.RN412",; 			  		// X3_TITENG
			"Solicitação pela RN 412",; 	// X3_DESCRIC
			"Solicitação pela RN 412",; 	// X3_DESCSPA
			"Solicitação pela RN 412",; 	// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			"'0'",;							// X3_RELACAO
			"",;							// X3_F3
			0,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"0=Não;1=Sim",;  				// X3_CBOX
			"0=Não;1=Sim",; 				// X3_CBOXSPA
			"0=Não;1=Sim",; 				// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"5",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Solicitação de cancelamento realizada ",;
			"pelo titular no padrão da RN 412."}})	// HELP 
	cTexto += 'Foi incluído o campo "BC3_SOL412" com sucesso' + CHR(13) + CHR(10)    
	
EndIf


SX3->(DbSetOrder(1))
SX3->(MsSeek("BCA"+"ZZ",.T.))
SX3->(DbSkip(-1))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos BG3                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BCA"     
	
	cOrdem := Soma1(cOrdem,2)
	AADD(aSX3,{"BCA",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"BCA_SOL412",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			1,;								// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Sol.RN412",; 			 		// X3_TITULO
			"Sol.RN412",; 			  		// X3_TITSPA
			"Sol.RN412",; 			  		// X3_TITENG
			"Solicitação pela RN 412",; 	// X3_DESCRIC
			"Solicitação pela RN 412",; 	// X3_DESCSPA
			"Solicitação pela RN 412",; 	// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			"'0'",;							// X3_RELACAO
			"",;							// X3_F3
			0,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"0=Não;1=Sim",;  				// X3_CBOX
			"0=Não;1=Sim",; 				// X3_CBOXSPA
			"0=Não;1=Sim",; 				// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"5",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Solicitação de cancelamento realizada ",;
			"pelo titular no padrão da RN 412."}})	// HELP 
	cTexto += 'Foi incluído o campo "BCA_SOL412" com sucesso' + CHR(13) + CHR(10)    
	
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

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun?ao    ³ GeraSX2  ³ Autor ³ Saude                 ³ Data ³04/05/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri?ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GeraSX2(cTexto)
LOCAL cPath	:= ''		
LOCAL aSX2	:= {}
LOCAL aEstrut	:= {}
LOCAL I		:= 0
LOCAL J		:= 0
LOCAL lSX2	:= .F.
LOCAL cAlias	:= ''

aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"  , "X2_NOMESPA", "X2_NOMEENG", ;
            "X2_DELET"  , "X2_MODO"   , "X2_TTS"    , "X2_ROTINA", "X2_PYME"   , "X2_UNICO"  , ;
            "X2_MODOEMP", "X2_MODOUN" , "X2_MODULO" }

dbSelectArea("SX2")

SX2->(dbSetOrder(1))
SX2->(dbGoTop())

cPath := SX2->X2_PATH
cEmpr := Substr(SX2->X2_ARQUIVO,4)


aAdd( aSX2,{	'B5J',; //X2_CHAVE
				cPath,; //X2_PATH
				'B5J'+cEmpr,; //X2_ARQUIVO
				'Solic. Cancelamento Plano',; //X2_NOME
				'Solic. Cancelamento Plano',; //X2_NOMESPA
				'Solic. Cancelamento Plano',; //X2_NOMEENG
				NIL,; //X2_DELET
				'C',; //X2_MODO
				NIL,; //X2_TTS
				NIL,; //X2_ROTINA
				'N',; //X2_PYME
				'B5J_FILIAL+B5J_CODIGO',; //X2_UNICO
				NIL,; //X2_MODOEMP
				NIL,; //X2_MODOUN
				33} ) //X2_MODULO

aAdd( aSX2,{	'B5K',; //X2_CHAVE
				cPath,; //X2_PATH
				'B5K'+cEmpr,; //X2_ARQUIVO
				'Usuários Solic. Canc. Plano',; //X2_NOME
				'Usuários Solic. Canc. Plano',; //X2_NOMESPA
				'Usuários Solic. Canc. Plano',; //X2_NOMEENG
				NIL,; //X2_DELET
				'C',; //X2_MODO
				NIL,; //X2_TTS
				NIL,; //X2_ROTINA
				'N',; //X2_PYME
				'B5K_FILIAL+B5K_CODIGO+B5K_MATUSU',; //X2_UNICO
				NIL,; //X2_MODOEMP
				NIL,; //X2_MODOUN
				33} ) //X2_MODULO
				
								
dbSelectArea( "SX2" )
dbSetOrder( 1 )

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
	EndIf
Next i

if lSX2
	cTexto := "As seguintes tabelas foram criadas/alteradas no SX2 : "+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10)
endIf

Return (cTexto)          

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
Static Function GeraSIX()
Local aArea 		:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

aRegs  := {}
AADD(aRegs,{"B5J","1","B5J_FILIAL+B5J_CODIGO","Cód.Solic.","Cód.Solic.","Cód.Solic.","U"," ","          ","S"})
AADD(aRegs,{"B5J","2","B5J_FILIAL+B5J_PROTOC","Protocolo","Protocolo","Protocolo","U"," ","          ","S"})
AADD(aRegs,{"B5J","3","B5J_FILIAL+B5J_MATSOL","Solicitante","Solicitante","Solicitante","U"," ","          ","S"})

AADD(aRegs,{"B5K","1","B5K_FILIAL+B5K_CODIGO+B5K_MATUSU","Cód.Solic.+Matric","Cód.Solic.+Matric","Cód.Solic.+Matric","U"," ","          ","S"})   
AADD(aRegs,{"B5K","2","B5K_FILIAL+B5K_MATUSU","Matric","Matric","Matric","U"," ","          ","S"})

dbSelectArea("SIX")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 	aAdd(aArqUpd, aRegs[i,1])
 EndIf

 dbSetOrder(1)
 lInclui := !DbSeek(aRegs[i, 1] + aRegs[i, 2])
 If !lInclui
  TcInternal(60,RetSqlName(aRegs[i, 1]) + "|" + RetSqlName(aRegs[i, 1]) + aRegs[i, 2])
 Endif

 cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

 RecLock("SIX", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
   	If allTrim(Field(j)) == "X2_ARQUIVO"
   		aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
   	EndIf
    If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
     Loop
    Else
     FieldPut(j,aRegs[i,j])
    EndIf
   Endif
  Next
 MsUnlock()
Next i


RestArea(aArea)
Return('SIX : ' + cTexto  + CHR(13) + CHR(10))     


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PlsAtuSXB  ³ Autor ³Luciano Aparecido     ³ Data ³25/10/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSXB()

Local aSXB   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
LOCAL cTexto	:= ''

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ B5KMAT                                                                     |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SXB->( dbSetorder(01) )
If !SXB->( dbSeek("B5KMAT") )
			aAdd(aSXB,{	"B5KMAT",;		// ALIAS
			"1",;						// TIPO
			"01",;						// SEQUENCIA
			"DB",;						// COLUNA
			"Usuario",;	      			// DESCRICAO
			"Usuarios",;		  		// DESCRICAO SPA
			"User",;			  		// DESCRICAL ENG
			"BA1",;					// CONTEUDO
			''})						// CONTEUDO WEB
	
	aAdd(aSXB,{	"B5KMAT",;					// ALIAS
			"2",;						// TIPO
			"01",;						// SEQUENCIA
			"01",;						// COLUNA
			"Matricula",;    	 		// DESCRICAO
			"Matricula",;	    		// DESCRICAO SPA
			"Matricula",;		  		// DESCRICAL ENG
			"",;						// CONTEUDO
			''})
		
	aAdd(aSXB,{	"B5KMAT",;				// ALIAS
			"2",;						// TIPO
			"02",;						// SEQUENCIA
			"03",;						// COLUNA
			"Nome",;      				// DESCRICAO
			"Nome",;	  				  // DESCRICAO SPA
			"Nome",;		  			// DESCRICAL ENG
			"",;						// CONTEUDO
			''})						// CONTEUDO WEB
	
	aAdd(aSXB,{	"B5KMAT",;					// ALIAS
			"4",;						// TIPO
			"01",;						// SEQUENCIA
			"01",;						// COLUNA
			"Nome do usuario",;   			// DESCRICAO
			"Nome do usuario",;				// DESCRICAO SPA
			"Nome do usuario",;					// DESCRICAL ENG
			"BA1->BA1_NOMUSR",;			// CONTEUDO
			''})						// CONTEUDO WEB
	
  	aAdd(aSXB,{	"B5KMAT",;					// ALIAS
			"4",;						// TIPO
			"01",;						// SEQUENCIA
			"02",;						// COLUNA
			"CPF",;   		   			// DESCRICAO
			"CPF",;			   			// DESCRICAO SPA
			"CPF",;				  		// DESCRICAL ENG
			"BA1->BA1_CPFUSR",;			// CONTEUDO
			''})						// CONTEUDO WEB
	
	aAdd(aSXB,{	"B5KMAT",;					// ALIAS
			"4",;						// TIPO
			"01",;						// SEQUENCIA
			"03",;						// COLUNA
			"Matrícula",;   		   			// DESCRICAO
			"Matrícula",;			   			// DESCRICAO SPA
			"Matrícula",;				  		// DESCRICAL ENG
			"BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)",;			// CONTEUDO
			''})						// CONTEUDO WEB
	
	aAdd(aSXB,{	"B5KMAT",;					// ALIAS
			"4",;						// TIPO
			"01",;						// SEQUENCIA
			"04",;						// COLUNA
			"Data Inclusão",;   		   			// DESCRICAO
			"Data Inclusão",;			   			// DESCRICAO SPA
			"Data Inclusão",;				  		// DESCRICAL ENG
			"BA1->BA1_DATINC",;			// CONTEUDO
			''})						// CONTEUDO WEB
			

	aAdd(aSXB,{	"B5KMAT",;					// ALIAS
			"4",;						// TIPO
			"02",;						// SEQUENCIA
			"01",;						// COLUNA
			"Nome do usuario",;   			// DESCRICAO
			"Nome do usuario",;				// DESCRICAO SPA
			"Nome do usuario",;					// DESCRICAL ENG
			"BA1->BA1_NOMUSR",;			// CONTEUDO
			''})						// CONTEUDO WEB
	
  	aAdd(aSXB,{	"B5KMAT",;					// ALIAS
			"4",;						// TIPO
			"02",;						// SEQUENCIA
			"02",;						// COLUNA
			"CPF",;   		   			// DESCRICAO
			"CPF",;			   			// DESCRICAO SPA
			"CPF",;				  		// DESCRICAL ENG
			"BA1->BA1_CPFUSR",;			// CONTEUDO
			''})						// CONTEUDO WEB
	
	aAdd(aSXB,{	"B5KMAT",;					// ALIAS
			"4",;						// TIPO
			"02",;						// SEQUENCIA
			"03",;						// COLUNA
			"Matricula",;   		   			// DESCRICAO
			"Matricula",;			   			// DESCRICAO SPA
			"Matricula",;				  		// DESCRICAL ENG
			"BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)",;			// CONTEUDO
			''})						// CONTEUDO WEB
	
	aAdd(aSXB,{	"B5KMAT",;					// ALIAS
			"4",;						// TIPO
			"02",;						// SEQUENCIA
			"04",;						// COLUNA
			"Data Inclusao",;   		   			// DESCRICAO
			"Data Inclusao",;			   			// DESCRICAO SPA
			"Data Inclusao",;				  		// DESCRICAL ENG
			"BA1->BA1_DATINC",;			// CONTEUDO
			''})						// CONTEUDO WEB
			
	
	
	
	aAdd(aSXB,{	"B5KMAT",;					// ALIAS
			"5",;						// TIPO
			"01",;						// SEQUENCIA
			"",;						// COLUNA
			"",;						// DESCRICAO
			"",;						// DESCRICAO SPA
			"",;						// DESCRICAL ENG
			"BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)",;      // CONTEUDO
			''})
	
	aAdd(aSXB,{	"B5KMAT",;					// ALIAS
			"6",;						// TIPO
			"01",;						// SEQUENCIA
			"01",;						// COLUNA
			"",;						// DESCRICAO
			"",;						// DESCRICAO SPA
			"",;						// DESCRICAL ENG
			"Empty(BA1->BA1_MOTBLO) .And. BA1->BA1_CODINT == Substr(M->B5J_MATSOL,1,4) .And. BA1->BA1_CODEMP== Substr(M->B5J_MATSOL,5,4) .And. BA1->BA1_MATRIC== Substr(M->B5J_MATSOL,9,6)",;      // CONTEUDO
			''})
		
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ BG199B			                                                           |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SXB->( dbSeek("BG199B") )
			aAdd(aSXB,{	"BG199B",;		// ALIAS
			"1",;						// TIPO
			"01",;						// SEQUENCIA
			"DB",;						// COLUNA
			"Formas de Bloqueio  ",;	// DESCRICAO
			"Formas de Bloqueio  ",;	// DESCRICAO SPA
			"Formas de Bloqueio  ",;	// DESCRICAL ENG
			"BG1",;						// CONTEUDO
			''})						// CONTEUDO WEB
	
	aAdd(aSXB,{	"BG199B",;					// ALIAS
			"2",;						// TIPO
			"01",;						// SEQUENCIA
			"01",;						// COLUNA
			"Codigo do Bloqueio",;		// DESCRICAO
			"Codigo do Bloqueio",; 		// DESCRICAO SPA
			"Codigo do Bloqueio",; 		// DESCRICAL ENG
			"",;						// CONTEUDO
			''})      
			
	aAdd(aSXB,{	"BG199B",;					// ALIAS
			"4",;						// TIPO
			"01",;						// SEQUENCIA
			"01",;						// COLUNA
			"Codigo do Bloqueio",;		// DESCRICAO
			"Codigo do Bloqueio",; 		// DESCRICAO SPA
			"Codigo do Bloqueio",; 		// DESCRICAL ENG
			"BG1->BG1_CODBLO",;			// CONTEUDO
			''})	
			
	aAdd(aSXB,{	"BG199B",;					// ALIAS
			"4",;						// TIPO
			"01",;						// SEQUENCIA
			"02",;						// COLUNA
			"Descricao Bloqueio",;		// DESCRICAO
			"Descricao Bloqueio",; 		// DESCRICAO SPA
			"Descricao Bloqueio",; 		// DESCRICAL ENG
			"BG1->BG1_DESBLO",;			// CONTEUDO
			''})	
			
	aAdd(aSXB,{	"BG199B",;					// ALIAS
			"5",;						// TIPO
			"01",;						// SEQUENCIA
			"",;						// COLUNA
			"",;	   					// DESCRICAO
			"",; 	   					// DESCRICAO SPA
			"",; 	 					// DESCRICAL ENG
			"BG1->BG1_CODBLO",;			// CONTEUDO
			''})	  
			
	aAdd(aSXB,{	"BG199B",;					// ALIAS
			"6",;						// TIPO
			"01",;						// SEQUENCIA
			"",;						// COLUNA
			"",;	   					// DESCRICAO
			"",; 	   					// DESCRICAO SPA
			"",; 	 					// DESCRICAL ENG
			'BG1->BG1_PERBLO == "1" .And. BG1->BG1_TIPBLO == "0"',;	// CONTEUDO
			''})																		
			
EndIf 


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ BG399B			                                                           |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SXB->( dbSeek("BG399B") )
			aAdd(aSXB,{	"BG399B",;		// ALIAS
			"1",;						// TIPO
			"01",;						// SEQUENCIA
			"DB",;						// COLUNA
			"Formas de Bloqueio  ",;	// DESCRICAO
			"Formas de Bloqueio  ",;	// DESCRICAO SPA
			"Formas de Bloqueio  ",;	// DESCRICAL ENG
			"BG3",;						// CONTEUDO
			''})						// CONTEUDO WEB
	
	aAdd(aSXB,{	"BG399B",;					// ALIAS
			"2",;						// TIPO
			"01",;						// SEQUENCIA
			"01",;						// COLUNA
			"Codigo do Bloqueio",;		// DESCRICAO
			"Codigo do Bloqueio",; 		// DESCRICAO SPA
			"Codigo do Bloqueio",; 		// DESCRICAL ENG
			"",;						// CONTEUDO
			''})      
			
	aAdd(aSXB,{	"BG399B",;					// ALIAS
			"4",;						// TIPO
			"01",;						// SEQUENCIA
			"01",;						// COLUNA
			"Codigo do Bloqueio",;		// DESCRICAO
			"Codigo do Bloqueio",; 		// DESCRICAO SPA
			"Codigo do Bloqueio",; 		// DESCRICAL ENG
			"BG3->BG3_CODBLO",;			// CONTEUDO
			''})	
			
	aAdd(aSXB,{	"BG399B",;					// ALIAS
			"4",;						// TIPO
			"01",;						// SEQUENCIA
			"02",;						// COLUNA
			"Descricao Bloqueio",;		// DESCRICAO
			"Descricao Bloqueio",; 		// DESCRICAO SPA
			"Descricao Bloqueio",; 		// DESCRICAL ENG
			"BG3->BG3_DESBLO",;			// CONTEUDO
			''})	
			
	aAdd(aSXB,{	"BG399B",;					// ALIAS
			"5",;						// TIPO
			"01",;						// SEQUENCIA
			"",;						// COLUNA
			"",;	   					// DESCRICAO
			"",; 	   					// DESCRICAO SPA
			"",; 	 					// DESCRICAL ENG
			"BG3->BG3_CODBLO",;			// CONTEUDO
			''})	  
			
	aAdd(aSXB,{	"BG399B",;					// ALIAS
			"6",;						// TIPO
			"01",;						// SEQUENCIA
			"",;						// COLUNA
			"",;	   					// DESCRICAO
			"",; 	   					// DESCRICAO SPA
			"",; 	 					// DESCRICAL ENG
			'BG3->BG3_PERBLO == "1" .And. BG3->BG3_TIPBLO == "0"',;	// CONTEUDO
			''})
			
EndIf						


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ B00CAN                                                                     |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SXB->( dbSeek("B00CAN") )
	aAdd(aSXB,{ "B00CAN",; 		// Alias
				"1",;			// Tipo
				"01",;			// Sequencia
				"DB",;			// Coluna
				"Protocolo",;	// Desc Portugues
				"",;			// Desc Espanhol
				"",;			// Desc Ingles
				"B00"})			// Contem
	
	aAdd(aSXB,{ "B00CAN",; // Alias
				"2",;		// Tipo
				"01",;		// Sequencia
				"01",;		// Coluna
				"Protocolo",; 	// Desc Portugues
				"",;		// Desc Espanhol
				"",;		// Desc Ingles
				''})		// Contem
	
	aAdd(aSXB,{ "B00CAN",; // Alias
				"4",;		// Tipo
				"01",;		// Sequencia
				"01",;		// Coluna
				"Protocolo",; 	// Desc Portugues
				"",;		// Desc Espanhol
				"",;		// Desc Ingles
				"B00->B00_COD"})		// Contem       
	
	aAdd(aSXB,{ "B00CAN",; // Alias
				"4",;		// Tipo
				"01",;		// Sequencia
				"02",;		// Coluna
				"Data Protoc.",; 	// Desc Portugues
				"",;		// Desc Espanhol
				"",;		// Desc Ingles
				'B00->B00_DTPROT' } )		// Contem
	
	aAdd(aSXB,{ "B00CAN",; // Alias
				"4",;		// Tipo
				"01",;		// Sequencia
				"03",;		// Coluna
				"Hora Protoc",; 	// Desc Portugues
				"",;		// Desc Espanhol
				"",;		// Desc Ingles
				'Substr(B00->B00_HRPROT,1,2)+":"+Substr(B00->B00_HRPROT,3,2)'})		// Contem
	
	aAdd(aSXB,{ "B00CAN",; // Alias
				"5",;		// Tipo
				"01",;		// Sequencia
				"",;		// Coluna
				"",;		// Desc Portugues
				"",;		// Desc Espanhol
				"",;		// Desc Ingles
				"B00->B00_COD"})	// Contem
	
	
	aAdd(aSXB,{ "B00CAN",; // Alias
				"6",;		// Tipo
				"01",;		// Sequencia
				"",;		// Coluna
				"",;		// Desc Portugues
				"",;		// Desc Espanhol
				"",;		// Desc Ingles
				"B00->B00_STATUS == '1' .And. B00->B00_TIPPRO == '4' .And. Empty(B00->B00_SOLCAN)"})	// Contem
EndIf			
			
ProcRegua(Len(aSXB))

dbSelectArea("SXB")
SXB->(DbSetOrder(1))
For i:= 1 To Len(aSXB)
	RecLock("SXB",.T.)
	
	For j:=1 To Len(aSXB[i])
		If !Empty(FieldName(FieldPos(aEstrut[j]))) .And. aSXB[i,j] != NIL
			FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
		EndIf
	Next j
	
	dbCommit()
	MsUnLock()
	IncProc("Atualizando consultas padroes...")
Next i

cTexto := "A consulta B5KMAT foi criada com sucesso..."+CHR(13)+CHR(10)

Return(cTexto) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSXA ³ Autor ³ Microsiga			    ³ Data ³ 11/11/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSXA()
LOCAL aSXA           := {}
LOCAL aEstrut        := {}
LOCAL i              := 0
LOCAL j              := 0
LOCAL lSXA	         := .F.
LOCAL cTexto         := ''
LOCAL cAlias         := ''

aEstrut:= { "XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"} 


aAdd(aSXA,{	"B00",; //XA_ALIAS
      '5',; //XA_ORDEM
      'Solic. Cancelamento de Plano',; //XA_DESCRIC
      'Solic. Cancelamento de Plano',; //XA_DESCSPA
      'Solic. Cancelamento de Plano',; //XA_DESCENG
      'S'}) //XA_PROPRI      

DBSELECTAREA("SXA")             
ProcRegua(Len(aSXA))

SXA->(DbSetOrder(1))
For i:= 1 To Len(aSXA)
	If !Empty(aSXA[i][1]+aSXA[i][2])
		If !MsSeek(aSXA[i][1]+aSXA[i][2])
			RecLock("SXA",.T.)
		Else
			RecLock("SXA",.F.)
		EndIf
		lSXA	:= .T.
		If !(aSXA[i,1]$cAlias)
			cAlias += aSXA[i,1]
			aAdd(aArqUpd,aSXA[i,1])
		EndIf
		For j:=1 To Len(aSXA[i])
			If FieldPos(aEstrut[j])>0 .And. aSXA[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSXA[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionário de Dados...("+aSXA[i,1]+")")
		ProcessMessage()
	EndIf
Next i

If lSXA
	cTexto := 'As seguintes tabelas foram criadas/alteradas no SXA : '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto      


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSX5 ³ Autor ³                       ³ Data ³ 08/06/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX5                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PLSAtuSX5()

Local aSX5   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0 
Local cTexto 	:= ''
Local lAlter	:= .F.

aEstrut:= {	"X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}

dbSelectArea("SX5")
SX5->(DbSetOrder(1))
//sx5 - BJ		

aAdd(aSX5,{	"BJ",;											// Tabela
			"000025",;										// Chave    
			"Solic Cancelamento Plano",;					// Descrição
			"",;											// Descrição Espanhol
			""})											// Descrição Inglês						

			

dbSelectArea("SX5")
SX5->(DbSetOrder(1))
For i := 1 To Len(aSX5)
	If  ! Empty(aSX5[i][1])
		If  SX5->(dbSeek(xFilial("SX5")+aSX5[i][1]+aSX5[i][2]))
			SX5->(RecLock("SX5",.F.))
		Else
			SX5->(RecLock("SX5",.T.))
		Endif
			
		For j:=1 To Len(aSX5[i])
			If !Empty(FieldName(FieldPos(aEstrut[j]))) .And. aSX5[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSX5[i,j])
				lAlter := .T.
			EndIf
		Next j
					
		SX5->(MsUnLock())
	EndIf
Next i

cTexto := Iif(lAlter, "Incluída/Alterada Tabela BJ e T5 no Arquivo SX5"+SM0->(M0_CODIGO+M0_CODFIL),"")+CHR(13) + CHR(10)

cAlias := ""
			
Return(cTexto)