#Include "PROTHEUS.CH"
#Include "UPDGHPAD.CH"

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤ao    ЁUPDPLSB4() Ё Autor Ё Douglas Parreja       Ё Data Ё 15/05/13 Ё╠╠
╠╠цддддддддддедддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤ao Ё Atualizacao das tabelas do PLS - PTU 4.1A                   Ё╠╠
╠╠цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё SigaPLS                                                     Ё╠╠
╠╠цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ Nenhum                                                      Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
*/

User Function UPDPLSB4()

Local nOpca       := 0
Local aSays       := {}, aButtons := {}
Local aRecnoSM0   := {}
Local lOpen       := .F.

Private nModulo   := 33 // modulo SIGAPLS
Private cMessage  := ""
Private aArqUpd	  := {}
Private aREOPEN	  := {}
Private oMainWnd
Private cCadastro := STR0001 //"Compatibilizador de DicionАrios x Banco de dados"
Private cCompat   := "UPDPLSB4"
Private cFNC      := "THJXPE"
Private cRef      := "CriaГЦo dos campos para a nova versЦo 4.1A do PTU Batch"

Set Dele On

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta texto para janela de processamento                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aadd(aSays,STR0002)				//"Esta rotina irА efetuar a compatibilizaГЦo dos dicionАrios e banco de dados,"
aadd(aSays,STR0003)				//"e demais ajustes referentes a FNC abaixo:"
aadd(aSays,"   FNC: " + cFnc)
aadd(aSays,STR0004 + cRef)		//"   ReferЙncia: "
aadd(aSays," ")
aadd(aSays,STR0005)   			//"AtenГЦo: efetuar backup dos dicionАrios e do banco de dados previamente "

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta botoes para janela de processamento                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aadd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
aadd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Exibe janela de processamento                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
FormBatch( cCadastro , aSays , aButtons ,, 230 )

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processa                                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  nOpca == 1
	If  Aviso(STR0006, STR0007, {"Sim","NЦo"}) == 1
		Processa( {|| UpdEmp( aRecnoSM0 , lOpen ) } , STR0008 , STR0009 , .F. ) //"Processando", "Aguarde , processando preparaГЦo dos arquivos"
	Endif
Endif

Return()

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё PLSProc  Ё Autor Ё Microsiga				Ё Data Ё 11/09/12 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Funcao de processamento da gravacao dos arquivos           Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Atualizacao PLS                                            Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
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
IncProc("Verificando integridade dos dicionАrios....")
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
				Aviso("AtenГЦo!", "Ocorreu um erro desconhecido durante a atualizaГЦo da tabela: "+ aArqUpd[nx] + ". Verifique a integridade do dicionАrio e da tabela.",{"Continuar"},2)
				cTexto += "Ocorreu um erro desconhecido durante a atualizaГЦo da estrutura da tabela: "+aArqUpd[nx] +CHR(13)+CHR(10)
			EndIf
			
			dbSelectArea(aArqUpd[nx])
			
		Next nX
		
		RpcClearEnv()
		
		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf
		
	Next nI
	
	If lOpen
		
		cTexto := "Log da atualizaГЦo "+CHR(13)+CHR(10)+cTexto
		
		if !lSel
			cTexto+= "NЦo foram selecionadas nenhuma empresa para AtualizaГЦo"
		Endif
		
		__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
		
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
		
		DEFINE MSDIALOG oDlg TITLE "AtualizaГЦo concluМda." From 3,0 to 340,417 PIXEL
		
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
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁPlsAtuSX3 Ё Autor Ё Microsiga		        Ё Data Ё 11/09/12 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Atualiza SX3                                               Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Compatibilizador PLS                                       Ё╠╠
╠╠юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function PlsAtuSX3()  

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis                                                       |
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
              

DbSelectarea("SX3")
SX3->(DbSetOrder(2))	
// Pesquisa um campo existente para gravar o Reserv e o Usado
If SX3->(MsSeek("BA1_CODEMP")) // Este campo nao eh obrigatorio e permite alterar
	For nI := 1 To SX3->(FCount())
		If "X3_RESERV" $ SX3->(FieldName(nI))
			cReserv := "ЧA"//SX3->(FieldGet(FieldPos(FieldName(nI))))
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
			cResfil := "├A" //SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
		If "X3_USADO"  $ SX3->(FieldName(nI))
			cUsFil  := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
		If "X3_NIVEL"  $ SX3->(FieldName(nI))
			nNivFil  := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
	Next
EndIf      
  

DbSelectArea("BRJ")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BRJ"+"ZZ",.T.))
SX3->(DbSkip(-1))   
 
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BRJ"
	cOrdem := Soma1(SX3->X3_ORDEM)
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BRJ                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BRJ",;							// Arquivo
			cOrdem,;							// Ordem
			"BRJ_VLRNDC",;						// Campo
			"N",;								// Tipo
			 16,;								// Tamanho
			 2,;								// Decimal
			"Valor NDC",;			     		// Titulo
			"Valor NDC",;    					// Titulo SPA
			"Valor NDC",;    					// Titulo ENG
			"Valor NDC",;	    				// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@E 999,999.99",;					// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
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
			"N",;                        		// PYME
			{"Valor da NDC do lote"}})   	// HELP 
    cTexto += 'Foi incluМdo o campo "BRJ_VLRNDC" com sucesso' + CHR(13) + CHR(10)     
    

	cOrdem := Soma1(cOrdem)
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BRJ                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BRJ",;							// Arquivo
			cOrdem,;							// Ordem
			"BRJ_VLRFAT",;						// Campo
			"N",;								// Tipo
			 16,;								// Tamanho
			 2,;								// Decimal
			"Valor Fatura",;		     		// Titulo
			"Valor Fatura",;    				// Titulo SPA
			"Valor Fatura",;    				// Titulo ENG
			"Valor Fatura",;	   				// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@E 999,999.99",;					// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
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
			"N",;                        		// PYME
			{"Valor da Fatura do lote"}})   	// HELP 
    cTexto += 'Foi incluМdo o campo "BRJ_VLRFAT" com sucesso' + CHR(13) + CHR(10)     
    
    
    cOrdem := Soma1(cOrdem)
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BRJ                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BRJ",;							// Arquivo
			cOrdem,;							// Ordem
			"BRJ_TPCOB",;						// Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Tp. Cobranca",;		     		// Titulo
			"Tp. Cobranca",;    				// Titulo SPA
			"Tp. Cobranca",;    				// Titulo ENG
			"Tp. Cobranca",;	   				// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;								// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"1=NDC;2=Fatura;3=Ambos",;			// CBox
			"1=NDC;2=Fatura;3=Ambos",;			// CBox SPA
			"1=NDC;2=Fatura;3=Ambos",;			// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Tipo do lote importado"}})   	// HELP 
    cTexto += 'Foi incluМdo o campo "BRJ_TPCOB" com sucesso' + CHR(13) + CHR(10)  
    
    
    //----------------------------------------------------------------------------------------------
    cOrdem := Soma1(cOrdem)
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BRJ                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BRJ",;							// Arquivo
			cOrdem,;							// Ordem
			"BRJ_PRENDC",;						// Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Pre Con NDC",;		       			// Titulo
			"Pre Con NDC",;    		   			// Titulo SPA
			"Pre Con NDC",;    		  			// Titulo ENG
			"Pre Con NDC",;	   		   			// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;								// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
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
			"N",;                        		// PYME
			{"Prefixo de contestacao gerado para a NDC"}})   	// HELP 
    cTexto += 'Foi incluМdo o campo "BRJ_PRENDC" com sucesso' + CHR(13) + CHR(10)  
    
    
    cOrdem := Soma1(cOrdem)
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BRJ                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BRJ",;							// Arquivo
			cOrdem,;							// Ordem
			"BRJ_NUMNDC",;						// Campo
			"C",;								// Tipo
			 9,;								// Tamanho
			 0,;								// Decimal
			"Num Con NDC",;		       			// Titulo
			"Num Con NDC",;    		   			// Titulo SPA
			"Num Con NDC",;    		  			// Titulo ENG
			"Num Con NDC",;	   		   			// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;								// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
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
			"N",;                        		// PYME
			{"Numero da contestacao gerada para a NDC"}})   	// HELP 
    cTexto += 'Foi incluМdo o campo "BRJ_NUMNDC" com sucesso' + CHR(13) + CHR(10) 
    
    
    cOrdem := Soma1(cOrdem)     
    DbSelectArea("SX3")
    SX3->(DbSetOrder(2)) 
    SX3->(DbSeek("E2_PARCELA"))
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BRJ                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BRJ",;							// Arquivo
			cOrdem,;							// Ordem
			"BRJ_PARNDC",;						// Campo
			"C",;								// Tipo
			 SX3->X3_TAMANHO,;					// Tamanho
			 0,;								// Decimal
			"Par Con NDC",;	       			// Titulo
			"Par Con NDC",;    	   			// Titulo SPA
			"Par Con NDC",;    	  			// Titulo ENG
			"Par Con NDC",;			   		// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;								// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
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
			"011",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Parcela da contestacao gerada para a NDC"}})   	// HELP 
    cTexto += 'Foi incluМdo o campo "BRJ_PARNDC" com sucesso' + CHR(13) + CHR(10)    
                
    
    cOrdem := Soma1(cOrdem)
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BRJ                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BRJ",;							// Arquivo
			cOrdem,;							// Ordem
			"BRJ_TIPNDC",;						// Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Tip Con NDC",;	       		 		// Titulo
			"Tip Con NDC",;    	   	 			// Titulo SPA
			"Tip Con NDC",;    	 	 			// Titulo ENG
			"Tip Con NDC",;			  	 		// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;								// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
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
			"N",;                        		// PYME
			{"Tipo da contestacao gerada para a NDC"}})   	// HELP 
    cTexto += 'Foi incluМdo o campo "BRJ_TIPNDC" com sucesso' + CHR(13) + CHR(10)   
    
    //----------------------------------------------------------------------------------------------
    
    
    cOrdem := Soma1(cOrdem)
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BRJ                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BRJ",;							// Arquivo
			cOrdem,;							// Ordem
			"BRJ_PREE2N",;						// Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Prefixo NDC",;		       			// Titulo
			"Prefixo NDC",;    		   			// Titulo SPA
			"Prefixo NDC",;    		  			// Titulo ENG
			"Prefixo NDC",;	   		   			// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;								// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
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
			"N",;                        		// PYME
			{"Prefixo do titulo gerado para a NDC"}})   	// HELP 
    cTexto += 'Foi incluМdo o campo "BRJ_PREE2N" com sucesso' + CHR(13) + CHR(10)  
    
    
    cOrdem := Soma1(cOrdem)
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BRJ                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BRJ",;							// Arquivo
			cOrdem,;							// Ordem
			"BRJ_NUME2N",;						// Campo
			"C",;								// Tipo
			 9,;								// Tamanho
			 0,;								// Decimal
			"Num Tit NDC",;		       			// Titulo
			"Num Tit NDC",;    		   			// Titulo SPA
			"Num Tit NDC",;    		  			// Titulo ENG
			"Num Tit NDC",;	   		   			// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;								// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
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
			"N",;                        		// PYME
			{"Numero do titulo gerado para a NDC"}})   	// HELP 
    cTexto += 'Foi incluМdo o campo "BRJ_NUME2N" com sucesso' + CHR(13) + CHR(10) 
  
    DbSelectArea("SX3")
    SX3->(DbSetOrder(2)) 
    SX3->(DbSeek("E2_PARCELA"))
    cOrdem := Soma1(cOrdem)     
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BRJ                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BRJ",;							// Arquivo
			cOrdem,;							// Ordem
			"BRJ_PARE2N",;						// Campo
			"C",;								// Tipo
			 SX3->X3_TAMANHO,;						// Tamanho
			 0,;								// Decimal
			"Parcela NDC ",;	       			// Titulo
			"Parcela NDC ",;    	   			// Titulo SPA
			"Parcela NDC ",;    	  			// Titulo ENG
			"Parcela NDC ",;			   		// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;								// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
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
			"011",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Parcela do titulo gerado para a NDC"}})   	// HELP 
    cTexto += 'Foi incluМdo o campo "BRJ_PARE2N" com sucesso' + CHR(13) + CHR(10)    
                
    
    cOrdem := Soma1(cOrdem)
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BRJ                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BRJ",;							// Arquivo
			cOrdem,;							// Ordem
			"BRJ_TIPE2N",;						// Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Tipo NDC",;	       		 		// Titulo
			"Tipo NDC",;    	   	 			// Titulo SPA
			"Tipo NDC",;    	 	 			// Titulo ENG
			"Tipo NDC",;			  	 		// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;								// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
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
			"N",;                        		// PYME
			{"Tipo do titulo gerado para a NDC"}})   	// HELP 
    cTexto += 'Foi incluМdo o campo "BRJ_TIPE2N" com sucesso' + CHR(13) + CHR(10)  
    
    cOrdem := Soma1(cOrdem)
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BRJ                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BRJ",;							// Arquivo
			cOrdem,;							// Ordem
			"BRJ_NRNDC",;						// Campo
			"C",;								// Tipo
			 11,;								// Tamanho
			 0,;								// Decimal
			"Num. NDC",;	    	 			// Titulo
			"Numero da NDC",; 	 	 			// Titulo SPA
			"Numero da NDC",;   	 			// Titulo ENG
			"Numero da NDC",;	  		 		// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;								// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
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
			"N",;                        		// PYME
			{"Numero da NDC"}})   	// HELP 
    cTexto += 'Foi incluМdo o campo "BRJ_NRNDC" com sucesso' + CHR(13) + CHR(10) 
        
    cOrdem := Soma1(cOrdem)
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BRJ                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BRJ",;							// Arquivo
			cOrdem,;							// Ordem
			"BRJ_DTVNDC",;						// Campo
			"D",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Dt Venc NDC",;	       		 		// Titulo
			"Data Venc. NDC",; 	   	 			// Titulo SPA
			"Data Venc. NDC",;   	 			// Titulo ENG
			"Data Venc. NDC",;		  	 		// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"",;								// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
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
			"N",;                        		// PYME
			{"Data de vencimento da NDC"}})   	// HELP 
    cTexto += 'Foi incluМdo o campo "BRJ_DTVNDC" com sucesso' + CHR(13) + CHR(10)       
    
    cOrdem := Soma1(cOrdem)
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BRJ                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BRJ",;							// Arquivo
			cOrdem,;							// Ordem
			"BRJ_DTENDC",;						// Campo
			"D",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Dt Emiss NDC",;	    	 		// Titulo
			"Data Emissao NDC",; 	 			// Titulo SPA
			"Data Emissao NDC",;   	 			// Titulo ENG
			"Data Emissao NDC",;	  	 		// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"",;								// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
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
			"N",;                        		// PYME
			{"Data de emissЦo da NDC"}})   	// HELP 
    cTexto += 'Foi incluМdo o campo "BRJ_DTENDC" com sucesso' + CHR(13) + CHR(10)   
     
EndIf      

DbSelectArea("BTF")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BTF"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BTF"
	cOrdem := Soma1(SX3->X3_ORDEM)
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BTF                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BTF",;							// Arquivo
			cOrdem,;							// Ordem
			"BTF_TPCOB",;						// Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Tp. CobranГa",;		     		// Titulo
			"Tp. CobranГa",;    				// Titulo SPA
			"Tp. CobranГa",;    				// Titulo ENG
			"Tp. CobranГa",;	   				// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;	   							// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"1=NDC;2=Fatura;3=Ambos",;			// CBox
			"1=NDC;2=Fatura;3=Ambos",;			// CBox SPA
			"1=NDC;2=Fatura;3=Ambos",;			// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Informe o tipo do lote a ser gerado"}})   	// HELP 
    cTexto += 'Foi incluМdo o campo "BTF_TPCOB" com sucesso' + CHR(13) + CHR(10)    
EndIf    


DbSelectArea("BTO")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BTO"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BTO"
	cOrdem := Soma1(SX3->X3_ORDEM)
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BTO                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BTO",;							// Arquivo
			cOrdem,;							// Ordem
			"BTO_TPMOV",;						// Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Tp Movimento",;			   		// Titulo
			"Tp Movimento",;    				// Titulo SPA
			"Tp Movimento",;    				// Titulo ENG
			"Tp Movimento",;	    			// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;				 				// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"1=NDC;2=Fatura;3=Ambos",;			// CBox
			"1=NDC;2=Fatura;3=Ambos",;			// CBox SPA
			"1=NDC;2=Fatura;3=Ambos",;			// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Tipo de Movimento selecionado"}})	// HELP 
    cTexto += 'Foi incluМdo o campo "BTO_TPMOV" com sucesso' + CHR(13) + CHR(10)        
    
    cOrdem := Soma1(cOrdem)     
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BTO                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BTO",;							// Arquivo
			cOrdem,;							// Ordem
			"BTO_TPCOB",;						// Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Tp. Cobranca",;			   		// Titulo
			"Tp. Cobranca",;    				// Titulo SPA
			"Tp. Cobranca",;    				// Titulo ENG
			"Tp. Cobranca",;	    			// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;				 				// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"1=NDC;2=Fatura",;					// CBox
			"1=NDC;2=Fatura",;					// CBox SPA
			"1=NDC;2=Fatura",;					// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Tipo do titulo gerado"}})			// HELP 
    cTexto += 'Foi incluМdo o campo "BTO_TPMOV" com sucesso' + CHR(13) + CHR(10)   
    
EndIf   

DbSelectArea("BFQ")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BFQ"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BFQ"
	cOrdem := Soma1(SX3->X3_ORDEM)
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BFQ                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BFQ",;							// Arquivo
			cOrdem,;							// Ordem
			"BFQ_TPCOB",;						// Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Tp. Cobranca",;			   		// Titulo
			"Tp. Cobranca",;    				// Titulo SPA
			"Tp. Cobranca",;    				// Titulo ENG
			"Tp. Cobranca",;	    			// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;				 				// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"1=NDC;2=Fatura",;					// CBox
			"1=NDC;2=Fatura",;					// CBox SPA
			"1=NDC;2=Fatura",;					// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Tipo de fatura EDI utilizado"}})	// HELP 
    cTexto += 'Foi incluМdo o campo "BFQ_TPCOB" com sucesso' + CHR(13) + CHR(10)
EndIf       


DbSelectArea("BD6")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BD6"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BD6"
	cOrdem := Soma1(SX3->X3_ORDEM)
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BD6                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BD6",;							// Arquivo
			cOrdem,;							// Ordem
			"BD6_PRENDC",;						// Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Prefixo",;			   				// Titulo
			"Prefixo",;    						// Titulo SPA
			"Prefixo",;    		   				// Titulo ENG
			"Prefixo do titulo NDC",;	    	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;				 				// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;		   						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Prefixo do titulo de NDC gerado"}})	// HELP 
    cTexto += 'Foi incluМdo o campo "BD6_PRENDC" com sucesso' + CHR(13) + CHR(10)  
    
    cOrdem := Soma1(SX3->X3_ORDEM)
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BD6                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BD6",;							// Arquivo
			cOrdem,;							// Ordem
			"BD6_NUMNDC",;						// Campo
			"C",;								// Tipo
			 9,;								// Tamanho
			 0,;								// Decimal
			"Titulo",;			   				// Titulo
			"Titulo",;    						// Titulo SPA
			"Titulo",;    		   				// Titulo ENG
			"Numero Titulo NDC",;	    	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;				 				// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;		   						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Numero do titulo de NDC gerado"}})	// HELP 
    cTexto += 'Foi incluМdo o campo "BD6_NUMNDC" com sucesso' + CHR(13) + CHR(10)  
       
    
    DbSelectArea("SX3")
    SX3->(DbSetOrder(2)) 
    SX3->(DbSeek("E2_PARCELA"))
    cOrdem := Soma1(SX3->X3_ORDEM)  
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BD6                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BD6",;							// Arquivo
			cOrdem,;							// Ordem
			"BD6_PARNDC",;						// Campo
			"C",;								// Tipo
			 SX3->X3_TAMANHO,;						// Tamanho
			 0,;								// Decimal
			"Parcela",;			   				// Titulo
			"Parcela",;    						// Titulo SPA
	   		"Parcela",;    		   				// Titulo ENG
			"Parcela Titulo NDC",;	  	   		// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;				 				// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;		   						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"11",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Parcela do titulo de NDC gerado"}})	// HELP 
    cTexto += 'Foi incluМdo o campo "BD6_PARNDC" com sucesso' + CHR(13) + CHR(10)     
    
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BD6                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BD6",;							// Arquivo
			cOrdem,;							// Ordem
			"BD6_TIPNDC",;						// Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Tipo titulo",;			   				// Titulo
			"Tipo titulo",;    						// Titulo SPA
			"Tipo titulo",;    		   				// Titulo ENG
			"Tipo do titulo NDC",;	    	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;				 				// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;		   						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Tipo do titulo de NDC gerado"}})	// HELP 
    cTexto += 'Foi incluМdo o campo "BD6_TIPNDC" com sucesso' + CHR(13) + CHR(10)     
       
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BD6                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BD6",;							// Arquivo
			cOrdem,;							// Ordem
			"BD6_DES500",;						// Campo
			"C",;								// Tipo
			 80,;								// Tamanho
			 0,;								// Decimal
			"Desc. A500",;			   				// Titulo
			"",;    							// Titulo SPA
			"",;	    		   				// Titulo ENG
			"Descr Servico Layout A500",;	    	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;				 				// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;		   						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Descricao Arq Imp Layout A500"}})	// HELP          
    cTexto += 'Foi incluМdo o campo "BD6_DES500" com sucesso' + CHR(13) + CHR(10)      
    
EndIf   

DbSelectArea("BR8")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BR8"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BR8"
	cOrdem := Soma1(SX3->X3_ORDEM)    
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BD5                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BR8",;							// Arquivo
			cOrdem,;							// Ordem
			"BR8_GENER",;						// Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Cd Generico",;			   				// Titulo
			"",;    						// Titulo SPA
			"",;    		   				// Titulo ENG
			"Codigo Generico",;	    	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;				 				// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"0=Nao;1=Sim",;								// CBox
			"",;								// CBox SPA
			"",;		   						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"",;                        		// PYME
			{"Indica cadastro eh um cСd genИrico"}})	// HELP  
    cTexto += 'Foi incluМdo o campo "BR8_GENER" com sucesso' + CHR(13) + CHR(10)  	               
EndIf	
	

DbSelectArea("BD5")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BD5"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BD5"
	cOrdem := Soma1(SX3->X3_ORDEM)
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BD5                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BD5",;							// Arquivo
			cOrdem,;							// Ordem
			"BD5_PRENDC",;						// Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Prefixo",;			   				// Titulo
			"Prefixo",;    						// Titulo SPA
			"Prefixo",;    		   				// Titulo ENG
			"Prefixo do titulo NDC",;	    	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;				 				// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;		   						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Prefixo do titulo de NDC gerado"}})	// HELP 
    cTexto += 'Foi incluМdo o campo "BD5_PRENDC" com sucesso' + CHR(13) + CHR(10)  
    
    cOrdem := Soma1(SX3->X3_ORDEM)
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BD5                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BD5",;							// Arquivo
			cOrdem,;							// Ordem
			"BD5_NUMNDC",;						// Campo
			"C",;								// Tipo
			 9,;								// Tamanho
			 0,;								// Decimal
			"Titulo",;			   				// Titulo
			"Titulo",;    						// Titulo SPA
			"Titulo",;    		   				// Titulo ENG
			"Numero Titulo NDC",;	    	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;				 				// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;		   						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Numero do titulo de NDC gerado"}})	// HELP 
    cTexto += 'Foi incluМdo o campo "BD5_NUMNDC" com sucesso' + CHR(13) + CHR(10)  
       
    
    DbSelectArea("SX3")
    SX3->(DbSetOrder(2)) 
    SX3->(DbSeek("E2_PARCELA"))
    cOrdem := Soma1(SX3->X3_ORDEM)    
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BD5                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BD5",;							// Arquivo
			cOrdem,;							// Ordem
			"BD5_PARNDC",;						// Campo
			"C",;								// Tipo
			 SX3->X3_TAMANHO,;						// Tamanho
			 0,;								// Decimal
			"Parcela",;			   				// Titulo
			"Parcela",;    						// Titulo SPA
	   		"Parcela",;    		   				// Titulo ENG
			"Parcela Titulo NDC",;	  	   		// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;				 				// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;		   						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Parcela do titulo de NDC gerado"}})	// HELP 
    cTexto += 'Foi incluМdo o campo "BD5_PARNDC" com sucesso' + CHR(13) + CHR(10)     
    
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BD5                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BD5",;							// Arquivo
			cOrdem,;							// Ordem
			"BD5_TIPNDC",;						// Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Tipo titulo",;			   				// Titulo
			"Tipo titulo",;    						// Titulo SPA
			"Tipo titulo",;    		   				// Titulo ENG
			"Tipo do titulo NDC",;	    	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;				 				// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;		   						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Tipo do titulo de NDC gerado"}})	// HELP 
    cTexto += 'Foi incluМdo o campo "BD5_TIPNDC" com sucesso' + CHR(13) + CHR(10)  
    
EndIf   

DbSelectArea("BE4")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BE4"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BE4"
	cOrdem := Soma1(SX3->X3_ORDEM)
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BE4                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BE4",;							// Arquivo
			cOrdem,;							// Ordem
			"BE4_PRENDC",;						// Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Prefixo",;			   				// Titulo
			"Prefixo",;    						// Titulo SPA
			"Prefixo",;    		   				// Titulo ENG
			"Prefixo do titulo NDC",;	    	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;				 				// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;		   						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Prefixo do titulo de NDC gerado"}})	// HELP 
    cTexto += 'Foi incluМdo o campo "BE4_PRENDC" com sucesso' + CHR(13) + CHR(10)  
    
    cOrdem := Soma1(SX3->X3_ORDEM)
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BE4                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BE4",;							// Arquivo
			cOrdem,;							// Ordem
			"BE4_NUMNDC",;						// Campo
			"C",;								// Tipo
			 9,;								// Tamanho
			 0,;								// Decimal
			"Titulo",;			   				// Titulo
			"Titulo",;    						// Titulo SPA
			"Titulo",;    		   				// Titulo ENG
			"Numero Titulo NDC",;	    	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;				 				// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;		   						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Numero do titulo de NDC gerado"}})	// HELP 
    cTexto += 'Foi incluМdo o campo "BE4_NUMNDC" com sucesso' + CHR(13) + CHR(10)  
       
    
    DbSelectArea("SX3")
    SX3->(DbSetOrder(2)) 
    SX3->(DbSeek("E2_PARCELA"))
    cOrdem := Soma1(SX3->X3_ORDEM)    
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BE4                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BE4",;							// Arquivo
			cOrdem,;							// Ordem
			"BE4_PARNDC",;						// Campo
			"C",;								// Tipo
			 SX3->X3_TAMANHO,;						// Tamanho
			 0,;								// Decimal
			"Parcela",;			   				// Titulo
			"Parcela",;    						// Titulo SPA
	   		"Parcela",;    		   				// Titulo ENG
			"Parcela Titulo NDC",;	  	   		// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;				 				// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;		   						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Parcela do titulo de NDC gerado"}})	// HELP 
    cTexto += 'Foi incluМdo o campo "BE4_PARNDC" com sucesso' + CHR(13) + CHR(10)     
    
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BE4                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BE4",;							// Arquivo
			cOrdem,;							// Ordem
			"BE4_TIPNDC",;						// Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Tipo titulo",;			   				// Titulo
			"Tipo titulo",;    						// Titulo SPA
			"Tipo titulo",;    		   				// Titulo ENG
			"Tipo do titulo NDC",;	    	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;				 				// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;		   						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Tipo do titulo de NDC gerado"}})	// HELP 
    cTexto += 'Foi incluМdo o campo "BE4_TIPNDC" com sucesso' + CHR(13) + CHR(10)  
    
EndIf    

DbSelectArea("BDH")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BDH"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BDH"
	cOrdem := Soma1(SX3->X3_ORDEM)
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BDH                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BDH",;							// Arquivo
			cOrdem,;							// Ordem
			"BDH_PRENDC",;						// Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Prefixo",;			   				// Titulo
			"Prefixo",;    						// Titulo SPA
			"Prefixo",;    		   				// Titulo ENG
			"Prefixo do titulo NDC",;	    	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;				 				// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;		   						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Prefixo do titulo de NDC gerado"}})	// HELP 
    cTexto += 'Foi incluМdo o campo "BDH_PRENDC" com sucesso' + CHR(13) + CHR(10)  
    
    cOrdem := Soma1(SX3->X3_ORDEM)
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BDH                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BDH",;							// Arquivo
			cOrdem,;							// Ordem
			"BDH_NUMNDC",;						// Campo
			"C",;								// Tipo
			 9,;								// Tamanho
			 0,;								// Decimal
			"Titulo",;			   				// Titulo
			"Titulo",;    						// Titulo SPA
			"Titulo",;    		   				// Titulo ENG
			"Numero Titulo NDC",;	    	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;				 				// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;		   						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Numero do titulo de NDC gerado"}})	// HELP 
    cTexto += 'Foi incluМdo o campo "BDH_NUMNDC" com sucesso' + CHR(13) + CHR(10)  
       
    
    cOrdem := Soma1(SX3->X3_ORDEM)
    DbSelectArea("SX3")
    SX3->(DbSetOrder(2)) 
    SX3->(DbSeek("E2_PARCELA"))
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BDH                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BDH",;							// Arquivo
			cOrdem,;							// Ordem
			"BDH_PARNDC",;						// Campo
			"C",;								// Tipo
			 SX3->X3_TAMANHO,;						// Tamanho
			 0,;								// Decimal
			"Parcela",;			   				// Titulo
			"Parcela",;    						// Titulo SPA
	   		"Parcela",;    		   				// Titulo ENG
			"Parcela Titulo NDC",;	  	   		// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;				 				// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;		   						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Parcela do titulo de NDC gerado"}})	// HELP 
    cTexto += 'Foi incluМdo o campo "BDH_PARNDC" com sucesso' + CHR(13) + CHR(10)     
    
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BDH                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BDH",;							// Arquivo
			cOrdem,;							// Ordem
			"BDH_TIPNDC",;						// Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Tipo titulo",;			   				// Titulo
			"Tipo titulo",;    						// Titulo SPA
			"Tipo titulo",;    		   				// Titulo ENG
			"Tipo do titulo NDC",;	    	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;				 				// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;		   						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Tipo do titulo de NDC gerado"}})	// HELP 
    cTexto += 'Foi incluМdo o campo "BDH_TIPNDC" com sucesso' + CHR(13) + CHR(10)  
    
EndIf     

DbSelectArea("BEA")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BEA"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BEA"
	cOrdem := Soma1(SX3->X3_ORDEM)
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BEA                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BEA",;							// Arquivo
			cOrdem,;							// Ordem
			"BEA_PRENDC",;						// Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Prefixo",;			   				// Titulo
			"Prefixo",;    						// Titulo SPA
			"Prefixo",;    		   				// Titulo ENG
			"Prefixo do titulo NDC",;	    	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;				 				// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;		   						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Prefixo do titulo de NDC gerado"}})	// HELP 
    cTexto += 'Foi incluМdo o campo "BEA_PRENDC" com sucesso' + CHR(13) + CHR(10)  
    
    cOrdem := Soma1(SX3->X3_ORDEM)
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BEA                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BEA",;							// Arquivo
			cOrdem,;							// Ordem
			"BEA_NUMNDC",;						// Campo
			"C",;								// Tipo
			 9,;								// Tamanho
			 0,;								// Decimal
			"Titulo",;			   				// Titulo
			"Titulo",;    						// Titulo SPA
			"Titulo",;    		   				// Titulo ENG
			"Numero Titulo NDC",;	    	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;				 				// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;		   						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Numero do titulo de NDC gerado"}})	// HELP 
    cTexto += 'Foi incluМdo o campo "BEA_NUMNDC" com sucesso' + CHR(13) + CHR(10)  
       
    
    DbSelectArea("SX3")
    SX3->(DbSetOrder(2)) 
    SX3->(DbSeek("E2_PARCELA"))
    cOrdem := Soma1(SX3->X3_ORDEM)
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BEA                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BEA",;							// Arquivo
			cOrdem,;							// Ordem
			"BEA_PARNDC",;						// Campo
			"C",;								// Tipo
			 SX3->X3_TAMANHO,;						// Tamanho
			 0,;								// Decimal
			"Parcela",;			   				// Titulo
			"Parcela",;    						// Titulo SPA
	   		"Parcela",;    		   				// Titulo ENG
			"Parcela Titulo NDC",;	  	   		// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;				 				// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;		   						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"11",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Parcela do titulo de NDC gerado"}})	// HELP 
    cTexto += 'Foi incluМdo o campo "BEA_PARNDC" com sucesso' + CHR(13) + CHR(10)     
    
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Campos BEA                                                                 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aAdd(aSX3,{	"BEA",;							// Arquivo
			cOrdem,;							// Ordem
			"BEA_TIPNDC",;						// Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Tipo titulo",;			   				// Titulo
			"Tipo titulo",;    						// Titulo SPA
			"Tipo titulo",;    		   				// Titulo ENG
			"Tipo do titulo NDC",;	    	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;				 				// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;		   						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Tipo do titulo de NDC gerado"}})	// HELP 
    cTexto += 'Foi incluМdo o campo "BEA_TIPNDC" com sucesso' + CHR(13) + CHR(10) 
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
		IncProc("Atualizando DicionАrio de Dados...") 
	EndIf
next nI         

Return(cTexto)

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁMyOpenSM0ExЁ Autor ЁSergio Silveira       Ё Data Ё07/01/2003Ё╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Efetua a abertura do SM0 exclusivo                         Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Atualizacao PLS                                            Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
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
	Aviso("AtenГЦo !", "NЦo foi possМvel a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 )
EndIf

Return( lOpen )

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё UpdEmp   Ё Autor Ё Luciano Aparecido     Ё Data Ё 15.05.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Trata Empresa. Verifica as Empresas para Atualizar         Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Atualizacao PLS                                            Ё╠╠
╠╠юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/

Static Function UpdEmp( aRecnoSM0 , lOpen )

Local cVar		:= Nil
Local oDlg		:= Nil
Local cTitulo	:= "Escolha a(s) Empresa(s) que serА(Цo) Atualizada(s)"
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
		Aviso( cTitulo, "NЦo existem bancos a consultar...", {"Ok"} )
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