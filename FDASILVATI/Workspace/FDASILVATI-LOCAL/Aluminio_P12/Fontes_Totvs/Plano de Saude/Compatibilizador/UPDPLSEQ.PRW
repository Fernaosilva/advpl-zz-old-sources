#Include "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLSEQ  ³ Autor ³ Microsiga		     ³ Data ³ 09/12/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ 	                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPLS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDPLSEQ()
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
Private cFNC      := "TSZ789"
Private cRef      := "Normatização da Tabela de Diárias e Taxas Hospitalares"
Private cRef1     := "   Federação Cooperativas do Estado de Minas Gerais"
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
		cTexto += Replicate("-",50)+CHR(13)+CHR(10)
		cTexto += "Grupo Empresa: " + aRecnoSM0[nI][2] + CHR(13) + CHR(10)
		
		ProcRegua(8)
		
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()  

		IncProc("Atualizando dicionário de campos...")
		ProcessMessage()    
	
	    cTexto += GeraSX2()
	    cTexto += Replicate("-",50)+CHR(13)+CHR(10)
		
		cTexto += PlsAtuSX3()
		cTexto += Replicate("-",50)+CHR(13)+CHR(10)  
		
  	    cTexto += GeraSIX()
		cTexto += Replicate("-",50)+CHR(13)+CHR(10)  
		
		cTexto += PLSAtuSXB()  
		cTexto += Replicate("-",50)+CHR(13)+CHR(10)   
		
		cTexto += PLSAtuSX7()  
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

SX3->(DbSetOrder(1))
SX3->(MsSeek("B44"+"ZZ",.T.))
SX3->(DbSkip(-1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos BAU                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(MsSeek("BAU"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BAU"
	cOrdem := Soma1(SX3->X3_ORDEM,2)

	aAdd(aSX3,{	"BAU",;						  	// Arquivo
			cOrdem,;							// Ordem
			"BAU_HOSINT",;					    // Campo
			"C",;								// Tipo
			 2,;								// Tamanho
			 0,;								// Decimal
			"Niv.Hosp.Int",;		    	  	// Titulo
			"Niv.Hosp.Int",; 					// Titulo SPA
			"Niv.Hosp.Int",; 			 		// Titulo ENG
			"Nível Hospital Intercâmbio",;	 	// Descricao
			"Nível Hospital Intercâmbio",;		// Descricao SPA
			"Nível Hospital Intercâmbio",;	    // Descricao ENG
			"@!",;				 				// Picture           			
			'Vazio() .Or. ExistCpo("B7S",M->BAU_HOSINT)',;// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"B7SPLS",; 					  		// F3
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
			"",;								// CBox 
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"3",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Indica o nivel do Hospital para ",;
			"atendimentos de intercambio."}})// HELP   
	cTexto += 'Foi incluído o campo "BAU_HOSINT" com sucesso' + CHR(13) + CHR(10) 

Endif  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos BK6                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(MsSeek("BK6"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BK6"
	cOrdem := Soma1(SX3->X3_ORDEM,2)

	aAdd(aSX3,{	"BK6",;						  	// Arquivo
			cOrdem,;							// Ordem
			"BK6_CODEDI",;					    // Campo
			"C",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Código EDI",;			    	  	// Titulo
			"Código EDI",; 						// Titulo SPA
			"Código EDI",; 				 		// Titulo ENG
			"Código EDI",;	 					// Descricao
			"Código EDI",;						// Descricao SPA
			"Código EDI",;					    // Descricao ENG
			"@!",;				 				// Picture           			
			"",;								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",; 						  		// F3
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
			"",;								// CBox 
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"3",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Indique o código do prestador",;
			"utilizado no intercâmbio."}})// HELP   
	cTexto += 'Foi incluído o campo "BK6_CODEDI" com sucesso' + CHR(13) + CHR(10)   
	

	cOrdem := Soma1(cOrdem)    
	aAdd(aSX3,{	"BK6",;						  	// Arquivo
			cOrdem,;							// Ordem
			"BK6_OPEEDI",;					    // Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Oper.EDI",;			    	  	// Titulo
			"Oper.EDI",; 						// Titulo SPA
			"Oper.EDI",; 				 		// Titulo ENG
			"Operadora EDI",;	 				// Descricao
			"Operadora EDI",;					// Descricao SPA
			"Operadora EDI",;				    // Descricao ENG
			"@!",;				 				// Picture           			
			'BA0->(ExistCpo("BA0",M->BK6_OPEEDI,1))',;	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"B89PLS",; 						 	// F3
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
			"",;								// CBox 
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"3",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Indique o código da operadora do ",;
			" prestador utilizado no intercâmbio."}})// HELP   
	cTexto += 'Foi incluído o campo "BK6_OPEEDI" com sucesso' + CHR(13) + CHR(10)      
	

	cOrdem := Soma1(cOrdem) 
	aAdd(aSX3,{	"BK6",;						  	// Arquivo
			cOrdem,;							// Ordem
			"BK6_HOSINT",;					    // Campo
			"C",;								// Tipo
			 2,;								// Tamanho
			 0,;								// Decimal
			"Niv.Hosp.Int",;		    	  	// Titulo
			"Niv.Hosp.Int",; 					// Titulo SPA
			"Niv.Hosp.Int",; 			 		// Titulo ENG
			"Nível Hospital Intercâmbio",;	 	// Descricao
			"Nível Hospital Intercâmbio",;		// Descricao SPA
			"Nível Hospital Intercâmbio",;	    // Descricao ENG
			"@!",;				 				// Picture           			
			'Vazio() .Or. ExistCpo("B7S",M->BK6_HOSINT)',;// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"B7SPLS",; 					  		// F3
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
			"",;								// CBox 
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"3",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Indica o nivel do Hospital para ",;
			"atendimentos de intercambio."}})// HELP   
	cTexto += 'Foi incluído o campo "BK6_HOSINT" com sucesso' + CHR(13) + CHR(10) 
	
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos B7S                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOrdem := "01"
aAdd(aSX3,{	"B7S",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7S_FILIAL",;					    // Campo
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
			"033",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Filial do sistema."}})	// HELP 
    cTexto += 'Foi incluído o campo "B7S_FILIAL" com sucesso' + CHR(13) + CHR(10)   
    

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7S",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7S_CODIGO",;					    // Campo
			"C",;								// Tipo
			 2,;								// Tamanho
			 0,;								// Decimal
			"Código",;		    		 	 	// Titulo
			"Código",; 							// Titulo SPA
			"Código",; 			 				// Titulo ENG
			"Código",;				 	    	// Descricao
			"Código",;							// Descricao SPA
			"Código",;			 		 	    // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			'GETSX8Num("B7S","B7S_CODIGO")',;// Relacao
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
			{"Código do Nível."}})				// HELP 
    cTexto += 'Foi incluído o campo "B7S_CODIGO" com sucesso' + CHR(13) + CHR(10)     
    
 
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7S",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7S_DESNIV",;					    // Campo
			"C",;								// Tipo
			 30,;								// Tamanho
			 0,;								// Decimal
			"Desc.Nivel",;		    	 	 	// Titulo
			"Desc.Nivel",; 						// Titulo SPA
			"Desc.Nivel",; 			 			// Titulo ENG
			"Descrição Nível",;	 	    		// Descricao
			"Descrição Nível",;					// Descricao SPA
			"Descrição Nível",; 		 	    // Descricao ENG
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
			{"Descrição do nível."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7S_DESNIV" com sucesso' + CHR(13) + CHR(10)    
    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos B7U                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOrdem := "01"
aAdd(aSX3,{	"B7U",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7U_FILIAL",;					    // Campo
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
			"033",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Filial do sistema."}})	// HELP 
    cTexto += 'Foi incluído o campo "B7U_FILIAL" com sucesso' + CHR(13) + CHR(10)  
                

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7U",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7U_GRUOPE",;					    // Campo
			"C",;								// Tipo
			 2,;								// Tamanho
			 0,;								// Decimal
			"Código",;		    		 	 	// Titulo
			"Codigo",; 							// Titulo SPA
			"Code",; 			 				// Titulo ENG
			"Código",;				 	    	// Descricao
			"Codigo",;							// Descricao SPA
			"Code",;			 		 	    // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"BGI->BGI_GRUOPE",;					// Relacao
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
			{"Código do grupo de operadora."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7U_GRUOPE" com sucesso' + CHR(13) + CHR(10) 
    

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7U",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7U_CODSEQ",;					    // Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Codigo Seq.",;		    		  	// Titulo
			"Codigo Sec.",; 					// Titulo SPA
			"SequenceCode",; 			 		// Titulo ENG
			"Codigo Sequencial",;			   	// Descricao
			"Codigo en Secuencia",;				// Descricao SPA
			"Sequence code",;			 	    // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"BGI->BGI_CODSEQ",;					// Relacao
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
			{"Código do Sequencial."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7U_CODSEQ" com sucesso' + CHR(13) + CHR(10)      
    
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7U",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7U_CODPAD",;					    // Campo
			"C",;								// Tipo
			 2,;								// Tamanho
			 0,;								// Decimal
			"Cod. Padrao",;		    		  	// Titulo
			"Cod. Estand.",; 					// Titulo SPA
			"StandardCode",; 			 		// Titulo ENG
			"Cod Padrao",;			   			// Descricao
			"Codigo estandar",;			  		// Descricao SPA
			"Standard code",;			 	    // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"BGI->BGI_CODPAD",;					// Relacao
			"B41PLS",;    					 	// F3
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
			{"Código da Tabela."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7U_CODPAD" com sucesso' + CHR(13) + CHR(10)  
    
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7U",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7U_CODPRO",;					    // Campo
			"C",;								// Tipo
			 16,;								// Tamanho
			 0,;								// Decimal
			"Cod Tab Padr",;		    	  	// Titulo
			"Cod Tab Est.",; 					// Titulo SPA
			"StndrTbCode",; 			 		// Titulo ENG
			"Codigo Tabela Padrao",;			// Descricao
			"Codigo Tabla Estandar",;	  		// Descricao SPA
			"Standard table code",;		 	    // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"BGI->BGI_CODPRO",;					// Relacao
			"BGJPLS",;    					 	// F3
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
			{"Código do Evento."}})		 		// HELP 
    cTexto += 'Foi incluído o campo "B7U_CODPRO" com sucesso' + CHR(13) + CHR(10)    
    
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7U",;								// Arquivo
			cOrdem,;							// Ordem
			"B7U_NIVHOS",;					    // Campo
			"C",;								// Tipo
			 2,;								// Tamanho
			 0,;								// Decimal
			"Nivel Hosp.",;		    		  	// Titulo
			"Nivel Hosp.",; 					// Titulo SPA
			"Nivel Hosp.",; 			 		// Titulo ENG
			"Código Nível Hospitalar",;			// Descricao
			"Código Nível Hospitalar",;	 		// Descricao SPA
			"Código Nível Hospitalar",;			// Descricao ENG
			"@!",;        				  		// Picture           			
			'Vazio() .Or. PL276FiVld("B7U_NIVHOS")',;// Valid    
			cUsado,;							// Usado
			"",;								// Relacao
			"B7SPLS",;    				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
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
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                   	     	// PYME    
			"N",;                       	    // X3_IDXSRV
			"N",;                           	// X3_ORTOGRA 
			"N",;                          		// X3_IDXFLD  
			{"Código do Nível Hospitalar."}})				// HELP 
    cTexto += 'Foi incluído o campo "B7U_NIVHOS" com sucesso' + CHR(13) + CHR(10)  
    
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7U",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7U_DESNIV",;					    // Campo
			"C",;								// Tipo
			 30,;								// Tamanho
			 0,;								// Decimal
			"Desc.Nível",;		    		  	// Titulo
			"Desc.Nível",; 						// Titulo SPA
			"Level Desc",; 				 		// Titulo ENG
			"Descricao do Nível",;		 		// Descricao
			"Descripcion do Nível",;	  		// Descricao SPA
			"Level description",;		 		// Descricao ENG
			"@!",;        						// Picture           			
			'',;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",; 		   					 	// F3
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
			{"Descrição do Nível Hospitalar."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7U_DESNIV" com sucesso' + CHR(13) + CHR(10)                               
 
 
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7U",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7U_USPCO",;					    // Campo
			"N",;								// Tipo
			 16,;								// Tamanho
			 4,;								// Decimal
			"US CO Pagto",;		    		  	// Titulo
			"US CO Pago",; 						// Titulo SPA
			"US CO Payt",; 			 			// Titulo ENG
			"Valor da US Pagamento",;			// Descricao
			"Valor de la US de Pago",;	  		// Descricao SPA
			"Amount of US Payment",;			// Descricao ENG
			"@E 9,999.9999",;        			// Picture           			
			'M->B7U_USPCO >= 0',;				// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",; 		   					 	// F3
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
			"M->B7U_VRPCO==0",;					// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Informe o valor diferenciado da unidade",;
			 "de serviço para pagamento de",;
			 "atendimentos em contratos do tipo Custo",;
             "Operacional."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7U_USPCO" com sucesso' + CHR(13) + CHR(10)    
    
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7U",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7U_VRPCO",;					    // Campo
			"N",;								// Tipo
			 16,;								// Tamanho
			 2,;								// Decimal
			"VL CO Pagto",;		    		  	// Titulo
			"VL CO Pago",; 						// Titulo SPA
			"VL CO Payt",; 			 			// Titulo ENG
			"Valor em R$ Recebimento",;			// Descricao
			"Valor en R$ Recibimiento",;  		// Descricao SPA
			"Amount in R$ Receipt",;			// Descricao ENG
			"@E 999,999,999.99",;        		// Picture           			
			'M->B7U_VRPCO >= 0',;				// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",; 		   					 	// F3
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
			"M->B7U_USPCO==0",;					// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Informe o valor diferenciado do",;
			 "procedimento para cobrança de",;
             "atendimentos em contratos do tipo Custo",;
			 "Operacional."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7U_VRPCO" com sucesso' + CHR(13) + CHR(10)    
    


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7U",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7U_USRCO",;					    // Campo
			"N",;								// Tipo
			 16,;								// Tamanho
			 4,;								// Decimal
			"US CO Recto",;		    		  	// Titulo
			"US CO Recto",; 					// Titulo SPA
			"US CO Recpt",; 			 		// Titulo ENG
			"Valor da US Recebimento",;			// Descricao
			"Valor de la US cobro",;  			// Descricao SPA
			"Amount of US Receipt",;			// Descricao ENG
			"@E 9,999.9999",;       	 		// Picture           			
			'M->B7U_USRCO >= 0',;				// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",; 		   					 	// F3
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
			"M->B7U_VRRCO==0",;					// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Informe o valor diferenciado da unidade",;
			 "de serviço para cobrança de",;
			 "atendimentosem contratos do tipo Custo",;
			 "Operacional."}})		       	    // HELP     
			 
    cTexto += 'Foi incluído o campo "B7U_USRCO" com sucesso' + CHR(13) + CHR(10)     
    
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7U",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7U_VRRCO",;					    // Campo
			"N",;								// Tipo
			 16,;								// Tamanho
			 2,;								// Decimal
			"VL CO Recto",;		    		  	// Titulo
			"VL CO Recto ",; 					// Titulo SPA
			"VL CO Recpt",; 			 		// Titulo ENG
			"Valor em R$ Recebimento",;			// Descricao
			"Valor en R$ Cobro",;  				// Descricao SPA
			"Amount in R$ Receipt",;			// Descricao ENG
			"@E 999,999,999.99",;       	 	// Picture           			
			'M->B7U_VRRCO >= 0',;				// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",; 		   					 	// F3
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
			"M->B7U_USRCO==0",;					// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Informe o valor diferenciado do",;
			 "procedimento para cobrança de",;
			 "atendimentos em contratos do tipo Custo",;	
			 "Operacional."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7U_VRRCO" com sucesso' + CHR(13) + CHR(10) 
    

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7U",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7U_VRRPP",;					    // Campo
			"N",;								// Tipo
			 16,;								// Tamanho
			 2,;								// Decimal
			"VL PP Recto",;		    		  	// Titulo
			"VL PP Recto",; 					// Titulo SPA
			"VL CO Recpt",; 			 		// Titulo ENG
			"VL PP Recpt",;		 				// Descricao
			"Valor em R$ Recebimento",;  		// Descricao SPA
			"Valor en R$ Cobro",;		 		// Descricao ENG
			"@E 999,999,999.99",;       		// Picture           			
			'M->B7U_VRRPP >= 0',;				// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",; 		   					 	// F3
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
			"M->B7U_USRPP==0",;					// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Informe o valor diferenciado do",;
			 "procedimento para cobrança de",;
			 "atendimentos em contratos do tipo",;
			 "Pre-Pagamento."}})			    // HELP 
			 
    cTexto += 'Foi incluído o campo "B7U_VRRPP" com sucesso' + CHR(13) + CHR(10)   
    
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7U",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7U_USRPP",;					    // Campo
			"N",;								// Tipo
			 16,;								// Tamanho
			 4,;								// Decimal
			"US PP Recto",;		    		  	// Titulo
			"US PP Recto",; 					// Titulo SPA
			"US PP Recpt",; 			 		// Titulo ENG
			"Valor da US Recebimento",;		 	// Descricao
			"Valor de US Cobro",;  				// Descricao SPA
			"Amount of US Receipt",;	 		// Descricao ENG
			"@E 9,999.9999",; 		      		// Picture           			
			'M->B7U_USRPP >= 0',;				// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",; 		   					 	// F3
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
			"M->B7U_VRRPP==0",;					// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Informe o valor diferenciado da unidade",;
			 "de serviço para cobrança de",;
			 "atendimentosem contratos do tipo",;
			 "Pre-Pagamento."}})		     	// HELP
			  
    cTexto += 'Foi incluído o campo "B7U_USRPP" com sucesso' + CHR(13) + CHR(10)     
    
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7U",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7U_USPPP",;					    // Campo
			"N",;								// Tipo
			 16,;								// Tamanho
			 4,;								// Decimal
			"US PP Pagto",;		    		  	// Titulo
			"US PP Pago",; 						// Titulo SPA
			"US PP Payt",; 				 		// Titulo ENG
			"Valor da US Pagamento",;		 	// Descricao
			"Valor de la US de Pago",;  		// Descricao SPA
			"Amount of US Payment",;			// Descricao ENG
			"@E 9,999.9999",; 		      		// Picture           			
			'M->B7U_USPPP >= 0',;				// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",; 		   					 	// F3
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
			"M->B7U_VRPPP==0",;					// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Informe o valor diferenciado da unidade",;
			 "de serviço para pagamento de",;
			 "atendimentos em contratos do tipo",;
			 "Pre-Pagamento."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7U_USPPP" com sucesso' + CHR(13) + CHR(10)    
    
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7U",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7U_VRPPP",;					    // Campo
			"N",;								// Tipo
			 16,;								// Tamanho
			 2,;								// Decimal
			"VL PP Pagto",;		    		  	// Titulo
			"VL PP Pago",; 						// Titulo SPA
			"VL PP Payt",; 				 		// Titulo ENG
			"Valor em R$ Recebimento",;		 	// Descricao
			"Valor en R$ Recibimiento",;  		// Descricao SPA
			"Amount in R$ Receipt",;			// Descricao ENG
			"@E 999,999,999.99",; 		      	// Picture           			
			'M->B7U_VRPPP >= 0',;				// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",; 		   					 	// F3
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
			"M->B7U_USPPP==0",;					// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Informe o valor diferenciado do",;
			 "procedimento para cobrança de",;
			 "atendimentos em contratos do tipo",;
			 "Pre-Pagamento."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7U_VRPPP" com sucesso' + CHR(13) + CHR(10)
    
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7U",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7U_TXADCO",;					    // Campo
			"N",;								// Tipo
			 16,;								// Tamanho
			 2,;								// Decimal
			"Vlr.Tx.Pagar",;		    	  	// Titulo
			"Vlr.Ts.Pagar",; 					// Titulo SPA
			"RateAmn.Pybl",; 			 		// Titulo ENG
			"Vlr.Tx.Pagamento",;	   		 	// Descricao
			"Vlr.Ts. Pago",;  	 			// Descricao SPA
			"Payment rate amount",;			// Descricao ENG
			"@E 999,999,999.99",; 	      	// Picture           			
			'',;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",; 		   					 	// F3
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
			{"Informe o valor da taxa administrativa",;
			 "referente ao pagamento de atendimentos",;
			 "de intercâmbio."}})		   		// HELP  
			 
    cTexto += 'Foi incluído o campo "B7U_TXADCO" com sucesso' + CHR(13) + CHR(10)  
    
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7U",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7U_NVVLCO",;					    // Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Niv.Vld.CO",;		    	  	// Titulo
			"Niv.Vld.CO",; 					// Titulo SPA
			"Niv.Vld.CO",; 			 		// Titulo ENG
			"Nivel Valido CO?",;	   		 	// Descricao
			"Nivel Valido CO?",;  	 		// Descricao SPA
			"Nivel Valido CO?",;	 			// Descricao ENG
			"@!",; 					     	// Picture           			
			'',;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",; 		   					 	// F3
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
			"1=Sim;0=Nao",; 					// CBox
			"1=Si;0=No",;			 			// CBox SPA
			"1=Yes;0=No",;					// CBox ENG
			"",;							    // PictVar
			"M->B7U_TXADCO==0",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Caso o valor da taxa administrativa",;
			 "seja zero este campo define se sera",;
			 "realmente zero ou se deve continuar a",;
			 "busca por   niveis mais fortes."}})		   		// HELP  
			 
    cTexto += 'Foi incluído o campo "B7U_NVVLCO" com sucesso' + CHR(13) + CHR(10)  
    
        
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7U",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7U_TXADPP",;					    // Campo
			"N",;								// Tipo
			 16,;								// Tamanho
			 2,;								// Decimal
			"Vlr.Tx.Receb",;		    	  	// Titulo
			"Vlr.Ts Cobr.",; 					// Titulo SPA
			"Coll.FeeAmn.",; 			 		// Titulo ENG
			"Vlr.Tx.Recebimento",;	   		 	// Descricao
			"Vlr.Ts. Cobrar",;  	 			// Descricao SPA
			"Collection fee amount",;	 		// Descricao ENG
			"@E 999,999,999.99",; 		      	// Picture           			
			'',;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",; 		   					 	// F3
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
			{"Informe o valor da taxa administrativa",;
			 "para cobrança referente a atendimentos",;
			 "de intercâmbio."}})				// HELP    
			 
    cTexto += 'Foi incluído o campo "B7U_TXADPP" com sucesso' + CHR(13) + CHR(10)
    

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7U",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7U_NVVLPP",;					    // Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Niv.Vld.PP",;		    	  	// Titulo
			"Niv.Vld.PP",; 					// Titulo SPA
			"Niv.Vld.PP",; 			 		// Titulo ENG
			"Nivel Valido PP?",;	   		 	// Descricao
			"Nivel Valido PP?",;  	 		// Descricao SPA
			"Nivel Valido PP?",;	 			// Descricao ENG
			"@!",; 					     	// Picture           			
			'',;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",; 		   					 	// F3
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
			"1=Sim;0=Não",; 					// CBox
			"1=Si;0=No",;			 			// CBox SPA
			"1=Yes;0=No",;					// CBox ENG
			"",;							    // PictVar
			"M->B7U_TXADPP==0",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Caso o valor da taxa administrativa",;
			 "seja zero este campo define se sera",;
			 "realmente zero ou se deve continuar a",;
			 "busca por niveis mais fortes."}})		   		// HELP  
			 
    cTexto += 'Foi incluído o campo "B7U_NVVLPP" com sucesso' + CHR(13) + CHR(10)  
        
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7U",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7U_CDNV01",;					    // Campo
			"C",;								// Tipo
			 6,;								// Tamanho
			 0,;								// Decimal
			"Cd Niv 01",;		       		  	// Titulo
			"Cd Niv 01",; 			  			// Titulo SPA
			"Cd Lev 01",; 			  			// Titulo ENG
			"Cd Nivel 01",;	   	  			 	// Descricao
			"Cd Nivel 01",;  	 				// Descricao SPA
			"Cd Level 01",;	 		  			// Descricao ENG
			"@!",; 						      	// Picture           			
			'',;								// Valid
			cUsado,;							// Usado
			"BGI->BGI_CDNV01",;					// Relacao
			"",; 		   					 	// F3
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
			{"Código do Nível 01."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7U_CDNV01" com sucesso' + CHR(13) + CHR(10)      
    
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7U",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7U_CDNV02",;					    // Campo
			"C",;								// Tipo
			 6,;								// Tamanho
			 0,;								// Decimal
			"Cd Niv 02",;		       		  	// Titulo
			"Cd Niv 02",; 			  			// Titulo SPA
			"Cd Lev 02",; 			  			// Titulo ENG
			"Cd Nivel 02",;	   	  			 	// Descricao
			"Cd Nivel 02",;  	 				// Descricao SPA
			"Cd Level 02",;	 		  			// Descricao ENG
			"@!",; 						      	// Picture           			
			'',;								// Valid
			cUsado,;							// Usado
			"BGI->BGI_CDNV02",;					// Relacao
			"",; 		   					 	// F3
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
			{"Código do Nível 02."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7U_CDNV02" com sucesso' + CHR(13) + CHR(10)    
    
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7U",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7U_CDNV03",;					    // Campo
			"C",;								// Tipo
			 6,;								// Tamanho
			 0,;								// Decimal
			"Cd Niv 03",;		       		  	// Titulo
			"Cd Niv 03",; 			  			// Titulo SPA
			"Cd Lev 03",; 			  			// Titulo ENG
			"Cd Nivel 03",;	   	  			 	// Descricao
			"Cd Nivel 03",;  	 				// Descricao SPA
			"Cd Level 03",;	 		  			// Descricao ENG
			"@!",; 						      	// Picture           			
			'',;								// Valid
			cUsado,;							// Usado
			"BGI->BGI_CDNV03",;					// Relacao
			"",; 		   					 	// F3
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
			{"Código do Nível 03."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7U_CDNV03" com sucesso' + CHR(13) + CHR(10) 
    
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7U",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7U_CDNV04",;					    // Campo
			"C",;								// Tipo
			 6,;								// Tamanho
			 0,;								// Decimal
			"Cd Niv 04",;		       		  	// Titulo
			"Cd Niv 04",; 			  			// Titulo SPA
			"Cd Lev 04",; 			  			// Titulo ENG
			"Cd Nivel 04",;	   	  			 	// Descricao
			"Cd Nivel 04",;  	 				// Descricao SPA
			"Cd Level 04",;	 		  			// Descricao ENG
			"@!",; 						      	// Picture           			
			'',;								// Valid
			cUsado,;							// Usado
			"BGI->BGI_CDNV04",;					// Relacao
			"",; 		   					 	// F3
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
			{"Código do Nível 04."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7U_CDNV04" com sucesso' + CHR(13) + CHR(10)   
                                            

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7U",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7U_NIVEL",;					    // Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Nivel",;		       		  		// Titulo
			"Nivel",; 			  		 		// Titulo SPA
			"Level",; 			  		 		// Titulo ENG
			"Nivel",;	   	  			 		// Descricao
			"Nivel",;  	 			 			// Descricao SPA
			"Level",;	 		  	 			// Descricao ENG
			"@!",; 						      	// Picture           			
			'',;								// Valid
			cUsado,;							// Usado
			"BGI->BGI_NIVEL",;					// Relacao
			"",; 		   					 	// F3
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
			{"Código do Nível."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7U_NIVEL" com sucesso' + CHR(13) + CHR(10)   
    
                       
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


aAdd( aSX2,{	'B7S',; //X2_CHAVE
				cPath,; //X2_PATH
				'B7S'+cEmpr,; //X2_ARQUIVO
				'Níveis Hospital Intercâmbio',; //X2_NOME
				'Níveis Hospital Intercâmbio',; //X2_NOMESPA
				'Níveis Hospital Intercâmbio',; //X2_NOMEENG
				NIL,; //X2_DELET
				'C',; //X2_MODO
				NIL,; //X2_TTS
				NIL,; //X2_ROTINA
				'N',; //X2_PYME
				'',; //X2_UNICO
				NIL,; //X2_MODOEMP
				NIL,; //X2_MODOUN
				33} ) //X2_MODULO


aAdd( aSX2,{	'B7U',; //X2_CHAVE
				cPath,; //X2_PATH
				'B7U'+cEmpr,; //X2_ARQUIVO
				'Eventos Níveis Hosp. Interc.',; //X2_NOME
				'Eventos Níveis Hosp. Interc.',; //X2_NOMESPA
				'Eventos Níveis Hosp. Interc.',; //X2_NOMEENG
				NIL,; //X2_DELET
				'C',; //X2_MODO
				NIL,; //X2_TTS
				NIL,; //X2_ROTINA
				'N',; //X2_PYME
				'',; //X2_UNICO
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
AADD(aRegs,{"B7S",;
			"1",;
			"B7S_FILIAL+B7S_CODIGO",;
			"Código",;
			"Código",;
			"Código",;
			"U",;
			" ",;
			"          ",;
			"S"})  

AADD(aRegs,{"B7U",;
			"1",;
			"B7U_FILIAL + B7U_GRUOPE + B7U_CODSEQ + B7U_CODPAD + B7U_CODPRO + B7U_NIVHOS + B7U_NIVEL",;
			"Codigo + Codigo Seq. + Cod. Padrao + Cod Tab Padr + Nivel Hosp + Nivel",;
			"Codigo + Codigo Sec. + Cod. Estand. + Cod Tab Est. + Nivel Hosp + Nive",;
			"Code + SequenceCode + StandardCode + StndrTbCode + Hosp Level + Level",;
			"U",;
			" ",;
			"          ",;
			"S"})    
			

AADD(aRegs,{"B7U",;
			"2",;
			"B7U_FILIAL + B7U_GRUOPE + B7U_CODSEQ + B7U_CODPAD + B7U_CDNV01 + B7U_NIVHOS + B7U_NIVEL",;
			"Codigo + Codigo Seq. + Cod. Padrao + Cd Niv 01 + Niv Hosp + Nivel",;
			"Codigo + Codigo Seq. + Cod. Padrao + Cd Niv 01 + Niv Hosp + Nivel",;
			"Code + SequenceCode + StandardCode + Cd Lev 01 + Hosp.Level + Level",;
			"U",;
			" ",;
			"          ",;
			"S"}) 			


AADD(aRegs,{"B7U",;
			"3",;
			"B7U_FILIAL + B7U_GRUOPE + B7U_CODSEQ + B7U_CODPAD + B7U_CDNV02 + B7U_NIVHOS + B7U_NIVEL",;
			"Codigo + Codigo Seq. + Cod. Padrao + Cd Niv 02 + Niv Hosp + Nivel",;
			"Codigo + Codigo Seq. + Cod. Padrao + Cd Niv 02 + Niv Hosp + Nivel",;
			"Code + SequenceCode + StandardCode + Cd Lev 02 + Hosp.Level + Level",;
			"U",;
			" ",;
			"          ",;
			"S"}) 	
 

AADD(aRegs,{"B7U",;
			"4",;
			"B7U_FILIAL + B7U_GRUOPE + B7U_CODSEQ + B7U_CODPAD + B7U_CDNV03 + B7U_NIVHOS + B7U_NIVEL",;
			"Codigo + Codigo Seq. + Cod. Padrao + Cd Niv 03 + Niv Hosp + Nivel",;
			"Codigo + Codigo Seq. + Cod. Padrao + Cd Niv 03 + Niv Hosp + Nivel",;
			"Code + SequenceCode + StandardCode + Cd Lev 03 + Hosp.Level + Level",;
			"U",;
			" ",;
			"          ",;
			"S"}) 					


AADD(aRegs,{"BK6",;
			"5",;
			"BK6_FILIAL + BK6_CODEDI + BK6_OPEEDI",;
			"Codigo Edi + Operadora Edi",;
			"Codigo Edi + Operadora Edi",;
			"Codigo Edi + Operadora Edi",;
			"U",;
			" ",;
			"          ",;
			"S"}) 	
			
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
±±³Fun‡…o    ³PLSAtuSXB ³ Autor ³ Alexander Santos		³ Data ³ 22/06/10 ³±±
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

SXB->(DbSetOrder(1))
If SXB->( MsSeek("B7SPLS") )
	While !SXB->(Eof()) .And. SXB->XB_ALIAS == "B7SPLS"
		SXB->( RecLock("SXB", .F.) )
			SXB->( dbDelete() )
		SXB->( MsUnlock() )
		SXB->(DbSkip())
	EndDo
EndIf

aAdd(aSXB,{	"B7SPLS",; 		//XB_ALIAS 			
			'1',;			// XB_TIPO
			'01',;			// XB_SEQ
			'DB',;			// XB_COLUNA
			'Níveis Hospital Intercambio',;	// XB_DESCRI
			'Níveis Hospital Intercambio',; // XB_DESCSPA
			'Níveis Hospital Intercambio',;	// XB_DESCENG
			'B7S',;			// XB_CONTEM
			''})			//XB_WCONTEM

aAdd(aSXB,{	"B7SPLS",; 		//XB_ALIAS 			
			'2',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'Código',;		// XB_DESCRI
			'Código',;		// XB_DESCSPA
			'Código',;		// XB_DESCENG
			'',;			// XB_CONTEM
			''})			//XB_WCONTEM

aAdd(aSXB,{	"B7SPLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'Código',;			// XB_DESCRI
			'Código',;			// XB_DESCSPA
			'Código',;			// XB_DESCENG
			'B7S_CODIGO',;			// XB_CONTEM
			''})			//XB_WCONTEM 
			
aAdd(aSXB,{	"B7SPLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'02',;			// XB_COLUNA
			'Descrição',;	// XB_DESCRI
			'Descrição',;	// XB_DESCSPA
			'Descrição',;	// XB_DESCENG
			'B7S_DESNIV',;	// XB_CONTEM
			''})			//XB_WCONTEM   
			
aAdd(aSXB,{	"B7SPLS",; 		//XB_ALIAS 			
			'5',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'Código',; 		// XB_DESCRI
			'Código',; 		// XB_DESCSPA
			'Código',; 		// XB_DESCENG
			'B7S_CODIGO',;	// XB_CONTEM
			''})			//XB_WCONTEM						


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

cTexto := "Foram alteradas/criadas as seguintes consultas: B7SPLS"+ CHR(13) + CHR(10) //"Foram alteradas/criadas as seguintes consultas: "

Return(cTexto)	 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ PLSAtuSX7º Autor ³ Microsiga          º Data ³  10/12/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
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

aAdd( aSX7, { ;
	'B7U_NIVHOS'	  ,; //X7_CAMPO
	'001'			  ,; //X7_SEQUENC
	'B7S->B7S_DESNIV' ,; //X7_REGRA
	'B7U_DESNIV'      ,; //X7_CDOMIN
	'P'				  ,; //X7_TIPO
	'S'				  ,; //X7_SEEK
	'B7S'             ,; //X7_ALIAS
	1            	  ,; //X7_ORDEM
	'xFilial("B7S") + M->B7U_NIVHOS',; //X7_CHAVE
	'S'				  ,; //X7_PROPRI
	''				  } )//X7_CONDIC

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