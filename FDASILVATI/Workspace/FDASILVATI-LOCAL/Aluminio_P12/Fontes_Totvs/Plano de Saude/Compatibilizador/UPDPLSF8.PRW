#Include "PROTHEUS.CH"
#Include "UPDGHPAD.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLSF8  ³ Autor ³ Microsiga		     ³ Data ³ 16/10/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ 	                                                           ³±±
±±³          ³ 															   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPLS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function UPDPLSF8()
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
Private cFNC      := "TSGS06" 
Private cRef      := "PTU A1300"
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
		cTexto += Replicate("-",50)+CHR(13)+CHR(10)
		cTexto += "Grupo Empresa: " + aRecnoSM0[nI][2] + CHR(13) + CHR(10)
		
		ProcRegua(8)
		
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()  
        
	    cTexto += GeraSX2()
	    cTexto += Replicate("-",50)+CHR(13)+CHR(10)
				
	    cTexto += PlsAtuSX3() 
	    cTexto += Replicate("-",50)+CHR(13)+CHR(10)      
	    
	    cTexto += GeraSIX()
		cTexto += Replicate("-",50)+CHR(13)+CHR(10)
		
		cTexto += GeraSX7()
		cTexto += Replicate("-",50)+CHR(13)+CHR(10)    
		
		cTexto += CriaSX1("PLSU1300")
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
Local cReserv        := ""   
Local nNivel         := 0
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

SX3->(DbSetOrder(1))
SX3->(MsSeek("B18"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B18"
	cOrdem := Soma1(SX3->X3_ORDEM)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Campos B18                                                                 |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    aAdd(aSX3,{	"B18",;							// Arquivo
			cOrdem,;							// Ordem
			"B18_CODEDI",;					    // Campo
			"C",;								// Tipo
			 2,;								// Tamanho
			 0,;								// Decimal
			"Tp.Logra.EDI",;		     	    // Titulo
			"Tp.Logra.EDI",; 					// Titulo SPA
			"Tp.Logra.EDI",; 					// Titulo ENG
			"Tipo Logradouro EDI",;	 	        // Descricao
			"Tipo Logradouro EDI",;			    // Descricao SPA
			"Tipo Logradouro EDI",;     	    // Descricao ENG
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
			"1",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Informe o código de tipo de ",;
			"logradouro informado no manual PTU."}})	// HELP 
    cTexto += 'Foi incluído o campo "B18_CODEDI" com sucesso' + CHR(13) + CHR(10)     
EndIf 
 		                                                                      

SX3->(MsSeek("BI6"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BI6"
	cOrdem := Soma1(SX3->X3_ORDEM)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Campos BI6                                                                 |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    aAdd(aSX3,{	"BI6",;							// Arquivo
			cOrdem,;							// Ordem
			"BI6_CODEDI",;					    // Campo
			"C",;								// Tipo
			 2,;								// Tamanho
			 0,;								// Decimal
			"Código EDI",;		     	    	// Titulo
			"Código EDI",; 						// Titulo SPA
			"Código EDI",; 			 			// Titulo ENG
			"Código EDI",;	 	        		// Descricao
			"Código EDI",;					    // Descricao SPA
			"Código EDI",;    		 	    	// Descricao ENG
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
			"1",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Informe o código EDI para a ",;
			"Segmentação do Produto."}})	// HELP 
    cTexto += 'Foi incluído o campo "BI6_CODEDI" com sucesso' + CHR(13) + CHR(10)     
EndIf    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos B9B                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOrdem := "01"
aAdd(aSX3,{	"B9B",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B9B_FILIAL",;					    // Campo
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
    cTexto += 'Foi incluído o campo "B9B_FILIAL" com sucesso' + CHR(13) + CHR(10)     


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B9B",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B9B_CODORI",;					    // Campo
			"C",;								// Tipo
			 2,;								// Tamanho
			 0,;								// Decimal
			"Cód. Abrang.",;		     	 	// Titulo
			"Cód. Alcance",; 					// Titulo SPA
			"Scope code",; 				 		// Titulo ENG
			"Cod. Abrangência",;	 	    	// Descricao
			"Cod. Alcance",;					// Descricao SPA
			"Scope code",; 	   			 	    // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsFil,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivFil,;		 				   	// Nivel
	   		cResfil,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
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
			{"Código de abrangência."}})			// HELP 
    cTexto += 'Foi incluído o campo "B9B_CODORI" com sucesso' + CHR(13) + CHR(10)     

 
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B9B",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B9B_CODMUN",;					    // Campo
			"C",;								// Tipo
			 7,;								// Tamanho
			 0,;								// Decimal
			"Cód.Municip.",;		     	 	// Titulo
			"Cód.Municip.",; 					// Titulo SPA
			"Cód.Municip.",; 				 	// Titulo ENG
			"Cód. Município",;	 	       		// Descricao
			"Cód. Município",;					// Descricao SPA
			"Cód. Município",; 	   			    // Descricao ENG
			"@!",;        						// Picture           			
			'BID->(ExistCpo("BID",M->B9B_CODMUN,1)) .And. PL280VMUN()',;// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"B57PLS",; 					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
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
			{"Informe o código de município."}})	// HELP 
    cTexto += 'Foi incluído o campo "B9B_CODMUN" com sucesso' + CHR(13) + CHR(10)     


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B9B",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B9B_MUNICI",;					    // Campo
			"C",;								// Tipo
			 30,;								// Tamanho
			 0,;								// Decimal
			"Município",;			     	 	// Titulo
			"Municipio",; 						// Titulo SPA
			"City",; 						 	// Titulo ENG
			"Município",;	 	      	 		// Descricao
			"Municipio",;						// Descricao SPA
			"City",; 	   					    // Descricao ENG
			"@!",;        						// Picture           			
			'',;								// Valid
			cUsado,;							// Usado
			'POSICIONE("BID",1,XFILIAL("BID")+B9B->B9B_CODMUN,"BID_DESCRI")',;// Relacao
			"",; 						  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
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
			{"Descrição do município."}})	// HELP 
    cTexto += 'Foi incluído o campo "B9B_MUNICI" com sucesso' + CHR(13) + CHR(10) 
    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos B9C                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOrdem := "01"
aAdd(aSX3,{	"B9C",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B9C_FILIAL",;					    // Campo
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
    cTexto += 'Foi incluído o campo "B9C_FILIAL" com sucesso' + CHR(13) + CHR(10)     



cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B9C",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B9C_CODORI",;					    // Campo
			"C",;								// Tipo
			 2,;								// Tamanho
			 0,;								// Decimal
			"Cód. Abrang.",;		     	 	// Titulo
			"Cod. Alcance",; 					// Titulo SPA
			"Scope code",; 				 		// Titulo ENG
			"Cód. Abrangência",;	 	    	// Descricao
			"Cod. Alcance",;					// Descricao SPA
			"Scope code",; 	   			 	    // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsFil,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivFil,;		 				   	// Nivel
	   		cResfil,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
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
			{"Código de abrangência."}})			// HELP 
    cTexto += 'Foi incluído o campo "B9C_CODORI" com sucesso' + CHR(13) + CHR(10)     
 
 
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B9C",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B9C_ESTADO",;					    // Campo
			"C",;								// Tipo
			 2,;								// Tamanho
			 0,;								// Decimal
			"Estado",;		     	 			// Titulo
			"Estado",; 							// Titulo SPA
			"Estado",; 				 			// Titulo ENG
			"Estado",;	 	       				// Descricao
			"Estado",;							// Descricao SPA
			"Estado",; 			   			    // Descricao ENG
			"@!",;        						// Picture           			
			'PL280VEST() .And. SX5->(ExistCpo("SX5","12"+M->B9C_ESTADO,1))',;// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"12",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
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
			{"Informe o Estado."}})	// HELP 
    cTexto += 'Foi incluído o campo "B9C_ESTADO" com sucesso' + CHR(13) + CHR(10)     


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B9C",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B9C_DESEST",;					    // Campo
			"C",;								// Tipo
			 40,;								// Tamanho
			 0,;								// Decimal
			"Desc.Estado",;		   	 			// Titulo
			"Desc.Estado",; 					// Titulo SPA
			"Desc.Estado",; 		 			// Titulo ENG
			"Descrição Estado",;	 	 		// Descricao
			"Descrição Estado",;				// Descricao SPA
			"Descrição Estado",; 			    // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			'POSICIONE("SX5",1,XFILIAL("X5")+"12"+B9C->B9C_ESTADO,"X5_DESCRI")',;// Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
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
			{"Descrição do Estado."}})	// HELP 
    cTexto += 'Foi incluído o campo "B9C_DESEST" com sucesso' + CHR(13) + CHR(10)   
    

SX3->(MsSeek("BG1"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BG1"
	cOrdem := Soma1(SX3->X3_ORDEM)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Campos BG1                                                                 |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    aAdd(aSX3,{	"BG1",;							// Arquivo
			cOrdem,;							// Ordem
			"BG1_CODEDI",;					    // Campo
			"C",;								// Tipo
			 2,;								// Tamanho
			 0,;								// Decimal
			"Código EDI",;		     	    	// Titulo
			"Código EDI",; 						// Titulo SPA
			"Código EDI",; 			 			// Titulo ENG
			"Código EDI",;	 	        		// Descricao
			"Código EDI",;					    // Descricao SPA
			"Código EDI",;    		 	    	// Descricao ENG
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
			"1",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Informe o código EDI para o ",;
			"bloqueio selecionado."}})	// HELP 
    cTexto += 'Foi incluído o campo "BG1_CODEDI" com sucesso' + CHR(13) + CHR(10)     
EndIf 


SX3->(MsSeek("BG3"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BG3"
	cOrdem := Soma1(SX3->X3_ORDEM)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Campos BG3                                                                 |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    aAdd(aSX3,{	"BG3",;							// Arquivo
			cOrdem,;							// Ordem
			"BG3_CODEDI",;					    // Campo
			"C",;								// Tipo
			 2,;								// Tamanho
			 0,;								// Decimal
			"Código EDI",;		     	    	// Titulo
			"Código EDI",; 						// Titulo SPA
			"Código EDI",; 			 			// Titulo ENG
			"Código EDI",;	 	        		// Descricao
			"Código EDI",;					    // Descricao SPA
			"Código EDI",;    		 	    	// Descricao ENG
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
			"1",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Informe o código EDI para o ",;
			"bloqueio selecionado."}})	// HELP 
    cTexto += 'Foi incluído o campo "BG3_CODEDI" com sucesso' + CHR(13) + CHR(10)     
EndIf 
 
SX3->(MsSeek("BQU"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BQU"
	cOrdem := Soma1(SX3->X3_ORDEM)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Campos BQU                                                                 |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    aAdd(aSX3,{	"BQU",;							// Arquivo
			cOrdem,;							// Ordem
			"BQU_CODEDI",;					    // Campo
			"C",;								// Tipo
			 2,;								// Tamanho
			 0,;								// Decimal
			"Código EDI",;		     	    	// Titulo
			"Código EDI",; 						// Titulo SPA
			"Código EDI",; 			 			// Titulo ENG
			"Código EDI",;	 	        		// Descricao
			"Código EDI",;					    // Descricao SPA
			"Código EDI",;    		 	    	// Descricao ENG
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
			"1",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Informe o código EDI para o ",;
			"bloqueio selecionado."}})	// HELP 
    cTexto += 'Foi incluído o campo "BQU_CODEDI" com sucesso' + CHR(13) + CHR(10)     
EndIf 

SX3->(MsSeek("BI3"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BI3"
	cOrdem := Soma1(SX3->X3_ORDEM)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Campos BI3                                                                 |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    aAdd(aSX3,{	"BI3",;							// Arquivo
			cOrdem,;							// Ordem
			"BI3_RRFDES",;					    // Campo
			"C",;								// Tipo
			 40,;								// Tamanho
			 0,;								// Decimal
			"Rd.Refer.Des",;		     	   	// Titulo
			"Rd.Refer.Des",; 					// Titulo SPA
			"Rd.Refer.Des",; 			 		// Titulo ENG
			"Rede Referenciada Desc.",;	 		// Descricao
			"Rede Referenciada Desc.",;			// Descricao SPA
			"Rede Referenciada Desc.",;    		// Descricao ENG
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
			"1",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Informe a descrição da Rede ",;
			"Referenciada do Produto."}})	// HELP 
     cTexto += 'Foi incluído o campo "BI3_CODEDI" com sucesso' + CHR(13) + CHR(10)     
      
	
	 cOrdem := Soma1(SX3->X3_ORDEM)
     aAdd(aSX3,{	"BI3",;							// Arquivo
			cOrdem,;							// Ordem
			"BI3_LATEDI",;					    // Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Cd.Lc.At.EDI",;		     	   	// Titulo
			"Cd.Lc.At.EDI",; 					// Titulo SPA
			"Cd.Lc.At.EDI",; 			 		// Titulo ENG
			"Cod.Local Atendimento EDI",; 		// Descricao
			"Cod.Local Atendimento EDI",;		// Descricao SPA
			"Cod.Local Atendimento EDI",;    	// Descricao ENG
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
			"1",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Informe o código do local de ",;
			"atendimento do produto."}})	// HELP 
    cTexto += 'Foi incluído o campo "BI3_LATEDI" com sucesso' + CHR(13) + CHR(10)   
    
EndIf 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta BI4                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ         
SX3->(dbSetOrder(2))
If SX3->(MsSeek("BI4_CODEDI")) .AND. SX3->X3_CBOX <> "1=Apartamento(Individual);2=Enfermaria(Coletiva);3=Nao Se Aplica;4=Ambulatorial"
  	SX3->(RecLock("SX3",.F.))
	SX3->X3_CBOX 	:= "1=Apartamento(Individual);2=Enfermaria(Coletiva);3=Nao Se Aplica;4=Ambulatorial"  
	SX3->X3_CBOXSPA	:= "1=Apartamento(Individual);2=Enfermeria(Colectivo);3=No Se Aplica;4=Paciente Externo"
	SX3->X3_CBOXENG	:= "1=Apartment(Individual);2=Nursing Station(Collective);3=Not Applicable;4=Outpatient"
	SX3->( MsUnlock() )   
	cTexto += 'Foi alterado o campo "BI4_CODEDI" com sucesso' + CHR(13) + CHR(10) 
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


aAdd( aSX2,{	'B9B',; //X2_CHAVE
				cPath,; //X2_PATH
				'B9B'+cEmpr,; //X2_ARQUIVO
				'Grp de Municipio - Abrangencia',; //X2_NOME
				'Grp de Municipio - Abrangencia',; //X2_NOMESPA
				'Grp de Municipio - Abrangencia',; //X2_NOMEENG
				NIL,; //X2_DELET
				'C',; //X2_MODO
				NIL,; //X2_TTS
				NIL,; //X2_ROTINA
				'N',; //X2_PYME
				'B9B_FILIAL+B9B_CODORI+B9B_CODMUN',; //X2_UNICO
				NIL,; //X2_MODOEMP
				NIL,; //X2_MODOUN
				33} ) //X2_MODULO

aAdd( aSX2,{	'B9C',; //X2_CHAVE
				cPath,; //X2_PATH
				'B9C'+cEmpr,; //X2_ARQUIVO
				'Grp de Estados - Abrangencia',; //X2_NOME
				'Grp de Estados - Abrangencia',; //X2_NOMESPA
				'Grp de Estados - Abrangencia',; //X2_NOMEENG
				NIL,; //X2_DELET
				'C',; //X2_MODO
				NIL,; //X2_TTS
				NIL,; //X2_ROTINA
				'N',; //X2_PYME
				'B9C_FILIAL+B9C_CODORI+B9C_ESTADO',; //X2_UNICO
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
AADD(aRegs,{"B9B","1","B9B_FILIAL+B9B_CODORI+B9B_CODMUN","Cód.Abrang+Cód.Município","Cód.Abrang+Cód.Município","Cód.Abrang+Cód.Município","U"," ","          ","S"})
AADD(aRegs,{"B9C","1","B9C_FILIAL+B9C_CODORI+B9C_ESTADO","Cód.Abrang+Estado","Cód.Abrang+Estado","Cód.Abrang+Estado","U"," ","          ","S"})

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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ PLSAtuSX7³ Autor ³ Helio F. R. Lecchi    ³ Data ³ 17.11.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GeraSX7()

Local aSX7   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0

aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC", "X7_PROPRI"}

aAdd(aSX7,{	'B9B_CODMUN' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BID->BID_DESCRI',;			// X7_REGRA
			'B9B_MUNICI',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BID',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BID")+M->B9B_CODMUN',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI


aAdd(aSX7,{	'B9C_ESTADO' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'SX5->X5_DESCRI',;			// X7_REGRA
			'B9C_DESEST',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'SX5',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("SX5")+"12"+M->B9C_ESTADO',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI
			
			     
dbSelectArea("SX7")
SX7->(DbSetOrder(1))
For i:= 1 To Len(aSX7)
	If !Empty(aSX7[i][1])
		If !Msseek(aSX7[i,1]+aSX7[i,2])
			RecLock("SX7",.T.)
		Else
			RecLock("SX7",.F.)
		Endif
		For j:=1 To Len(aSX7[i])
			If !Empty(FieldName(FieldPos(aEstrut[j])))
				FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Gatilhos...") 
	EndIf
Next i

Return("Gatilhos Atualizados: 'B9B_CODMUN/B9C_ESTADO"+ CHR(13) + CHR(10)) 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ CriaSX1  ³ Autor ³ Microsiga             ³ Data ³ 06/05/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualiza perguntas                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CriaSX1()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CriaSX1(cPerg)    
Local cTexto := "Dicionário SX1 Não Atualizado"+ CHR(13) + CHR(10)
SX1->(DbSetOrder(1))  
cPerg := cPerg+Space(len(SX1->X1_GRUPO)-len(cPerg))

If !SX1->(Dbseek(cPerg))
	
	PutSx1(cPerg,"01","Layout PTU A1300		","","","mv_ch1","C",06,0,0,"C","",""										,"","","mv_par01","","","","","","","","","","","","","","","","", {"Informar o Layout para a geraçõa do arquivo"}, {}, {}, "")
	PutSx1(cPerg,"02","Unimed Origem   		","","","mv_ch2","C",04,0,0,"G","",IIf(PlsGetVersao() >= 8,"B39PLS","B39"),"","","mv_par02","","","","","","","","","","","","","","","","", {"Informar a Unimed de Origem"}, {}, {}, "")
	PutSx1(cPerg,"03","Unimed Destino  		","","","mv_ch3","C",04,0,0,"G","",IIf(PlsGetVersao() >= 8,"B39PLS","B39"),"","","mv_par03","","","","","","","","","","","","","","","","", {"Informar a Unimed de Destino"}, {}, {}, "")
	PutSx1(cPerg,"04","Tipo de Movimentacao ","","","mv_ch4","N",01,0,0,"C","",""										,"","","mv_par04","Cadastro Ativo","","","","Cadastro Compl.","","","Mov. Periódica","","","","","","","","", {"Informe o tipo de movimentacao"}, {}, {}, "")
	PutSx1(cPerg,"05","Data Inicial         ","","","mv_ch5","D",08,0,0,"G","",	""									,"","","mv_par05","","","","","","","","","","","","","","","","", {"Informar a data inicial."}, {}, {}, "")
	PutSx1(cPerg,"06","Data Final           ","","","mv_ch6","D",08,0,0,"G","",""										,"","","mv_par06","","","","","","","","","","","","","","","","", {"Informar a dat de bloqueio Final"}, {}, {}, "")
    PutSx1(cPerg,"07","Diretório de Gravação","","","mv_ch7","C",50,0,0,"G","",""										,"","","mv_par07","","","","","","","","","","","","","","","","", {"Informar o diretório aonde será gravado o arquivo"}, {}, {}, "")
	PutSx1(cPerg,"08","Ano Ref. Contagem	","","","mv_ch8","C",04,0,0,"G","",""                                      ,"","","mv_par08","","","","","","","","","","","","","","","","", {"Informar o ano referencia para contagem."}, {}, {}, "")
	PutSx1(cPerg,"09","Mês Ref. Contagem    ","","","mv_ch9","C",02,0,0,"G","",""                                      ,"","","mv_par09","","","","","","","","","","","","","","","","", {"Informar o mês referencia para contagem."}, {}, {}, "")
    cTexto := "Dicionário SX1 Atualizado"+ CHR(13) + CHR(10)
EndIf
	
Return(cTexto) 