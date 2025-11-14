#Include "PROTHEUS.CH"
#Include "UPDGHPAD.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLS9E  ³ Autor ³ Microsiga		     ³ Data ³ 16/10/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ 	                                                           ³±±
±±³          ³ 															   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPLS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function UPDPLS9E()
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
Private cFNC      := "TDTLWY" 
Private cRef      := "Ptu Online Versão 4.0"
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

	    cTexto += PLSAtuSX2() 
	    cTexto += Replicate("-",128)+CHR(13)+CHR(10)
	    cTexto += PlsAtuSX3() 
	    cTexto += Replicate("-",128)+CHR(13)+CHR(10)
	    cTexto += PlsAtuSix() 
		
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
                   "X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}     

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

DbSelectArea("BF7")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BF7"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BF7"
	cOrdem := Soma1(SX3->X3_ORDEM)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Campos BF7                                                                 |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    aAdd(aSX3,{	"BF7",;							// Arquivo
			cOrdem,;							// Ordem
			"BF7_CODEDI",;						// Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Cód. EDI",;			     		// Titulo
			"",;        						// Titulo SPA
			"",;        						// Titulo ENG
			"Código EDI",;	    				// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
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
			{"Informe o código Edi da Abrangência"}})	// HELP 
    cTexto += 'Foi incluído o campo "BF7_CODEDI" com sucesso' + CHR(13) + CHR(10)     
EndIf  

DbSelectArea("BE2")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BE2"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BE2"
	cOrdem := Soma1(SX3->X3_ORDEM)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Campos BE2                                                                 |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    aAdd(aSX3,{	"BE2",;							// Arquivo
			cOrdem,;							// Ordem
			"BE2_NRTROL",;						// Campo
			"C",;								// Tipo
			 20,;								// Tamanho
			 0,;								// Decimal
			"Nr.Tr.OnLine",;		     		// Titulo
			"",;        						// Titulo SPA
			"",;        						// Titulo ENG
			"Núm. Trans. On-Line",;	        	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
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
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;					        	// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Código da transação online utilizado."}})	// HELP 
    cTexto += 'Foi incluído o campo "BE2_NRTROL" com sucesso' + CHR(13) + CHR(10)      
EndIf    

DbSelectArea("BQV")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BQV"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BQV"
	cOrdem := Soma1(SX3->X3_ORDEM)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Campos BQV                                                                 |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    aAdd(aSX3,{	"BQV",;							// Arquivo
			cOrdem,;							// Ordem
			"BQV_NRTROL",;						// Campo
			"C",;								// Tipo
			 20,;								// Tamanho
			 0,;								// Decimal
			"Nr.Tr.OnLine",;		     		// Titulo
			"",;        						// Titulo SPA
			"",;        						// Titulo ENG
			"Núm. Trans. On-Line",;	 	     	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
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
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;						        // CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Código da transação online utilizado."}})	// HELP 
    cTexto += 'Foi incluído o campo "BQV_NRTROL" com sucesso' + CHR(13) + CHR(10)       
    
    cOrdem := Soma1(cOrdem)
    aAdd(aSX3,{	"BQV",;							// Arquivo
			cOrdem,;							// Ordem
			"BQV_VLRAPR",;						// Campo
			"N",;								// Tipo
			 16,;								// Tamanho
			 2,;								// Decimal
			"Valor Pagto",;		     	     	// Titulo
			"",;        						// Titulo SPA
			"",;        						// Titulo ENG
			"Valor Pagamento",;	            	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@E 9,999,999,999,999.99",; 		// Picture           			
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
			"",;								// Visual
			"",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;					        	// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;            					// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Valor apresentado para pagamento."}})	// HELP 
    cTexto += 'Foi incluído o campo "BQV_VLRAPR" com sucesso' + CHR(13) + CHR(10)
    
    
EndIf 
 
DbSelectArea("BEJ")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BEJ"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BEJ"

    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Campos BEJ                                                                 |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
    cOrdem := Soma1(SX3->X3_ORDEM)
    cOrdem := Soma1(cOrdem)
    
    aAdd(aSX3,{	"BEJ",;							// Arquivo
			cOrdem,;							// Ordem
			"BEJ_NRTROL",;						// Campo
			"C",;								// Tipo
			 20,;								// Tamanho
			 0,;								// Decimal
			"Nr.Tr.OnLine",;		     		// Titulo
			"",;        						// Titulo SPA
			"",;        						// Titulo ENG
			"Núm. Trans. On-Line",;	         	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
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
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"1=Sim;0=Nao",;						// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Código da transação online utilizado."}})	// HELP 
    cTexto += 'Foi incluído o campo "BEJ_NRTROL" com sucesso' + CHR(13) + CHR(10)      
    
    cOrdem := Soma1(cOrdem)
    aAdd(aSX3,{	"BEJ",;							// Arquivo
			cOrdem,;							// Ordem
			"BEJ_VLRAPR",;						// Campo
			"N",;								// Tipo
			 17,;								// Tamanho
			 2,;								// Decimal
			"Valor Pagto",;		     	     	// Titulo
			"",;        						// T 'itulo SPA
			"",;        						// Titulo ENG
			"Valor Pagamento",;	            	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@E 999,999,999.9999",; 			// Picture           			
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
			"",;								// Visual
			"",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;					        	// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;            					// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Valor apresentado para pagamento."}})	// HELP 
    cTexto += 'Foi incluído o campo "BEJ_VLRAPR" com sucesso' + CHR(13) + CHR(10)        
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos B0S                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSX3,{	"B0S",;								// Arquivo
			"01",;	   							// Ordem
			"B0S_FILIAL",;						// Campo
			"C",;								// Tipo
			 FWSIZEFILIAL(),;					// Tamanho
			 0,;								// Decimal
			"Filial",;							// Titulo
			"Filial",;				   			// Titulo SPA
			"Filial",;							// Titulo ENG
			"Filial do Sistema",;		    	// Descricao
			"Filial do Sistema",;	   			// Descricao SPA
			"Filial do Sistema",;		 		// Descricao ENG
			"@!",;								// Picture
			"",;								// Valid
			cUsFil,;							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivFil,;							// Nivel
	   		cResfil,;			   				// Reserv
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
			"N",;								// PYME   
			{"Filial do Sistema"}})            // HELP 
			
aAdd(aSX3,{	"B0S",;								// Arquivo
			"02",;								// Ordem
			"B0S_NUMSEQ",;						// Campo
			"C",;								// Tipo
			 10,;								// Tamanho
			 0,;								// Decimal
			"Número Seq.",;		  			    // Titulo
			"Número Seq.",; 					// Titulo SPA
			"Número Seq.",;    				    // Titulo ENG
			"Número Sequencial",;				// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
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
			{"Código da transação online utilizado."}})	                            // HELP 
cTexto += 'Foi incluído o campo "B0S_NUMSEQ" com sucesso' + CHR(13) + CHR(10)      

aAdd(aSX3,{	"B0S",;								// Arquivo
			"03",;								// Ordem
			"B0S_TIPTRA",;						// Campo
			"C",;								// Tipo
			 5,;								// Tamanho
			 0,;								// Decimal
			"Tipo Trans.",;	        			// Titulo
			"Tipo Trans.",; 			     	// Titulo SPA
			"Tipo Trans.",;    			        // Titulo ENG
			"Tipo Transação",;			       	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// ObrDigat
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
			{"Código do tipo de transação realizada."}})  // HELP 
cTexto += 'Foi incluído o campo "B0S_TIPTRA" com sucesso' + CHR(13) + CHR(10)  

aAdd(aSX3,{	"B0S",;								// Arquivo
			"04",;								// Ordem
			"B0S_DESTRA",;						// Campo
			"C",;								// Tipo
			 20,;								// Tamanho
			 0,;								// Decimal
			"Desc. Trans.",;	  			    // Titulo
			"Desc. Trans.",;    				// Titulo SPA
			"Desc. Trans.",;    		     	// Titulo ENG
			"Desc. Transação",;			     	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// ObrDigat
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
			{"Descrição do tipo da transação realizada"}})       // HELP 
cTexto += 'Foi incluído o campo "B0S_DESTRA" com sucesso' + CHR(13) + CHR(10)      


aAdd(aSX3,{	"B0S",;								// Arquivo
			"05",;								// Ordem
			"B0S_OPESOL",;						// Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Ope. Solic.",;	  		 	    	// Titulo
			"Ope. Solic.",; 			  		// Titulo SPA
			"Ope. Solic.",;    					// Titulo ENG
			"Ope. Solicitante",;				// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// ObrDigat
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
			{"Código da Operadora Solicitante"}}) // HELP 
cTexto += 'Foi incluído o campo "B0S_OPESOL" com sucesso' + CHR(13) + CHR(10)     

aAdd(aSX3,{	"B0S",;								// Arquivo
			"06",;								// Ordem
			"B0S_OPEDES",;						// Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Ope. Destino",;	  		     	// Titulo
			"Ope. Destino",; 			    	// Titulo SPA
			"Ope. Destino",;    		     	// Titulo ENG
			"Ope. Destino",;			     	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// ObrDigat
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
			{"Código da Operadora Destino"}})  // HELP 
cTexto += 'Foi incluído o campo "B0S_OPEDES" com sucesso' + CHR(13) + CHR(10)     

aAdd(aSX3,{	"B0S",;								// Arquivo
			"07",;								// Ordem
			"B0S_ENVREC",;						// Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Envio/Receb.",;	  	   			// Titulo
			"Envio/Receb.",; 			 		// Titulo SPA
			"Envio/Receb.",;    		 		// Titulo ENG
			"Envio/Recebimento",;		  		// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// ObrDigat
			"",;								// VldUser
			"1=Envio;2=Recebimento",; 	        // CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Informa se a solicitação inicial da",;
			"transacao em questao é um envio ou ",;
			"recebimento.",;
			"1=Envio/2=Recebimento"}})	                            // HELP 
cTexto += 'Foi incluído o campo "B0S_ENVREC" com sucesso' + CHR(13) + CHR(10)       

aAdd(aSX3,{	"B0S",;								// Arquivo
			"08",;								// Ordem
			"B0S_NOMUSR",;						// Campo
			"C",;								// Tipo
			 50,;								// Tamanho
			 0,;								// Decimal
			"Nome Usuário",;	  	    		// Titulo
			"Nome Usuário",; 			     	// Titulo SPA
			"Nome Usuário",;    		    	// Titulo ENG
			"Nome Usuário",;				    // Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// ObrDigat
			"",;								// VldUser
			"",;	                        	// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Nome do beneficiário utilizado",;
			"na transação"}})                  // HELP 
cTexto += 'Foi incluído o campo "B0S_NOMUSR" com sucesso' + CHR(13) + CHR(10)     

aAdd(aSX3,{	"B0S",;								// Arquivo
			"09",;								// Ordem
			"B0S_DATPRO",;						// Campo
			"D",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Data Trans.",;	  	    	   		// Titulo
			"Data Trans.",; 			      	// Titulo SPA
			"Data Trans.",;    		       	    // Titulo ENG
			"Data Transação",;				    // Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// ObrDigat
			"",;								// VldUser
			"",;	                        	// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Data na qual a transação foi realizada."}})// HELP 
cTexto += 'Foi incluído o campo "B0S_DATPRO" com sucesso' + CHR(13) + CHR(10)     

aAdd(aSX3,{	"B0S",;								// Arquivo
			"10",;								// Ordem
			"B0S_HORPRO",;						// Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Hora Trans.",;	  	    	   		// Titulo
			"Hora Trans.",; 			       	// Titulo SPA
			"Hora Trans.",;    		       		// Titulo ENG
			"Hora Transação",;				    // Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@R !!:!!",;        		    	// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// ObrDigat
			"",;								// VldUser
			"",;	                        	// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Hora na qual a transação foi realizada."}})  // HELP 
    cTexto += 'Foi incluído o campo "B0S_HORPRO" com sucesso' + CHR(13) + CHR(10) 
  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos B0T                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSX3,{	"B0T",;							// Arquivo
			"01",;	   							// Ordem
			"B0T_FILIAL",;						// Campo
			"C",;								// Tipo
			 FWSIZEFILIAL(),;					// Tamanho
			 0,;								// Decimal
			"Filial",;							// Titulo
			"Filial",;				   			// Titulo SPA
			"Filial",;							// Titulo ENG
			"Filial do Sistema",;		    	// Descricao
			"Filial do Sistema",;	   			// Descricao SPA
			"Filial do Sistema",;		 		// Descricao ENG
			"@!",;								// Picture
			"",;								// Valid
			cUsFil,;							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivFil,;							// Nivel
	   		cResfil,;			   				// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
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
			"N"})								// PYME   
			
aAdd(aSX3,{	"B0T",;								// Arquivo
			"02",;								// Ordem
			"B0T_NUMSEQ",;						// Campo
			"C",;								// Tipo
			 10,;								// Tamanho
			 0,;								// Decimal
			"Número Seq.",;		  		     	// Titulo
			"Numero Sec.",; 					// Titulo SPA
			"Sequence No",;    			     	// Titulo ENG
			"Número Sequencial",;				// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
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
			{"Código da transação online utilizado."}})// HELP 
cTexto += 'Foi incluído o campo "B0T_NUMSEQ" com sucesso' + CHR(13) + CHR(10)        

aAdd(aSX3,{	"B0T",;								// Arquivo
			"03",;								// Ordem
			"B0T_TIPTRA",;						// Campo
			"C",;								// Tipo
			 5,;								// Tamanho
			 0,;								// Decimal
			"Tipo Trans.",;	  		        	// Titulo
			"Tipo Trans.",; 			      	// Titulo SPA
			"Tipo Trans.",;    			        // Titulo ENG
			"Tipo da Transação",;				// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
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
			{"Código do tipo de transação realizada."}})// HELP 
cTexto += 'Foi incluído o campo "B0T_TIPTRA" com sucesso' + CHR(13) + CHR(10)            

aAdd(aSX3,{	"B0T",;								// Arquivo
			"04",;								// Ordem
			"B0T_OPESOL",;						// Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Ope. Solic.",;	        			// Titulo
			"Ope. Solic.",; 			      	// Titulo SPA
			"Ope. Solic.",;    		        	// Titulo ENG
			"Ope. Solicitante",;				// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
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
			{"Código da Operadora Solicitante."}})// HELP 
cTexto += 'Foi incluído o campo "B0T_OPESOL" com sucesso' + CHR(13) + CHR(10)    

aAdd(aSX3,{	"B0T",;								// Arquivo
			"05",;								// Ordem
			"B0T_OPEDES",;						// Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Ope. Destino",;	    			// Titulo
			"Ope. Destino",;    				// Titulo SPA
			"Ope. Destino",;        			// Titulo ENG
			"Ope. Destino",;     				// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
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
			{"Código da Operadora Destino."}})	// HELP 
cTexto += 'Foi incluído o campo "B0T_OPESOL" com sucesso' + CHR(13) + CHR(10)     


aAdd(aSX3,{	"B0T",;								// Arquivo
			"06",;								// Ordem
			"B0T_IDENT",;						// Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Identif.",;	  	 		  		// Titulo
			"Identificador",; 		 			// Titulo SPA
			"Identificador",;   				// Titulo ENG
			"Identificador",;		  			// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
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
			{"Identifica o registro (Cabeçalho/Item)."}}) // HELP 
cTexto += 'Foi incluído o campo "B0T_IDENT" com sucesso' + CHR(13) + CHR(10)       

aAdd(aSX3,{	"B0T",;								// Arquivo
			"07",;								// Ordem
			"B0T_VARIAV",;						// Campo
			"C",;								// Tipo
			 10,;								// Tamanho
			 0,;								// Decimal
			"Variável",;	  	 		  		// Titulo
			"Variável",; 			 			// Titulo SPA
			"Variável",;    					// Titulo ENG
			"Variável",;			  			// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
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
			{"Código do registro correspondente no Layout."}})// HELP 
cTexto += 'Foi incluído o campo "B0T_VARIAV" com sucesso' + CHR(13) + CHR(10)     

aAdd(aSX3,{	"B0T",;								// Arquivo
			"08",;								// Ordem
			"B0T_CONTEU",;						// Campo
			"C",;								// Tipo
			 100,;								// Tamanho
			 0,;								// Decimal
			"Conteúdo",;	  	 		  		// Titulo
			"Conteúdo",; 			 			// Titulo SPA
			"Conteúdo",;    					// Titulo ENG
			"Conteúdo",;			  			// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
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
			{"Conteúdo do registro."}})          // HELP 
    cTexto += 'Foi incluído o campo "B0T_CONTEU" com sucesso' + CHR(13) + CHR(10) 

 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos B0U                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSX3,{	"B0U",;								// Arquivo
			"01",;	   							// Ordem
			"B0U_FILIAL",;						// Campo
			"C",;								// Tipo
			 FWSIZEFILIAL(),;					// Tamanho
			 0,;								// Decimal
			"Filial",;							// Titulo
			"Filial",;				   			// Titulo SPA
			"Filial",;							// Titulo ENG
			"Filial do Sistema",;		    	// Descricao
			"Filial do Sistema",;	   			// Descricao SPA
			"Filial do Sistema",;		 		// Descricao ENG
			"@!",;								// Picture
			"",;								// Valid
			cUsFil,;							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivFil,;							// Nivel
	   		cResfil,;			   				// Reserv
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
			"N"})								// PYME   
			
aAdd(aSX3,{	"B0U",;								// Arquivo
			"02",;								// Ordem
			"B0U_NUMSEQ",;						// Campo
			"C",;								// Tipo
			 10,;								// Tamanho
			 0,;								// Decimal
			"Senha/Trans.",;			        // Titulo
			"Senha/Trans.",;		        	// Titulo SPA
			"Senha/Trans.",;		        	// Titulo ENG
			"Senha/Transação",;	            	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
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
			{"Senha/Transação enviada na solicitação",;
			"da Ordem de Servico"}})	                            // HELP 
cTexto += 'Foi incluído o campo "B0U_NUMSEQ" com sucesso' + CHR(13) + CHR(10)        

aAdd(aSX3,{	"B0U",;								// Arquivo
			"03",;								// Ordem
			"B0U_OPESOL",;						// Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Ope. Solic.",;	  		        	// Titulo
			"Ope. Solic.",; 			    	// Titulo SPA
			"Ope. Solic.",;    		        	// Titulo ENG
			"Ope. Solicitante",;			        	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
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
			{"Código da Operadora Solicitante."}})	                            // HELP 
cTexto += 'Foi incluído o campo "B0U_OPESOL" com sucesso' + CHR(13) + CHR(10)    

aAdd(aSX3,{	"B0U",;								// Arquivo
			"04",;								// Ordem
			"B0U_OPEDES",;						// Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Ope. Destino",;	  			    // Titulo
			"Ope. Destino",; 			     	// Titulo SPA
			"Ope. Destino",;    			    // Titulo ENG
			"Ope. Destino",;			      	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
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
			{"Codigo da Operadora Destino."}})  // HELP 
cTexto += 'Foi incluído o campo "B0U_OPEDES" com sucesso' + CHR(13) + CHR(10)  

aAdd(aSX3,{	"B0U",;								// Arquivo
			"05",;								// Ordem
			"B0U_MATRIC",;						// Campo
			"C",;								// Tipo
			 17,;								// Tamanho
			 0,;								// Decimal
			"Matrícula",;	  	    	    	// Titulo
			"Matrícula",; 			         	// Titulo SPA
			"Matrícula",;    		         	// Titulo ENG
			"Matrícula",;				         // Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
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
			{"Matrícula do Usuário."}})	        // HELP 
cTexto += 'Foi incluído o campo "B0U_MATRIC" com sucesso' + CHR(13) + CHR(10)   
   

aAdd(aSX3,{	"B0U",;								// Arquivo
			"06",;								// Ordem
			"B0U_NOMUSR",;						// Campo
			"C",;								// Tipo
			 25,;								// Tamanho
			 0,;								// Decimal
			"Nome Usuário",;	  	    		// Titulo
			"Nome Usuário",; 			     	// Titulo SPA
			"Nome Usuário",;    		    	// Titulo ENG
			"Nome Usuário",;				    // Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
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
			{"Nome do Usuario."}})	            // HELP 
    cTexto += 'Foi incluído o campo "B0U_NOMUSR" com sucesso' + CHR(13) + CHR(10)    
    
    
    aAdd(aSX3,{	"B0U",;							// Arquivo
			"07",;						  		// Ordem
			"B0U_CID",;					    	// Campo
			"C",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"CID",;	  	    	   				// Titulo
			"CID",; 			      			// Titulo SPA
			"CID",;    		     				// Titulo ENG
			"CID",;			    			    // Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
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
			{"Código CID da Solicitação."}})	    // HELP 
    cTexto += 'Foi incluído o campo "B0U_CID" com sucesso' + CHR(13) + CHR(10)  
    
    aAdd(aSX3,{	"B0U",;							// Arquivo
			"08",;						  		// Ordem
			"B0U_DESCID",;					    // Campo
			"C",;								// Tipo
			 50,;								// Tamanho
			 0,;								// Decimal
			"Desc. CID",;    	   				// Titulo
			"Desc. CID",; 		      			// Titulo SPA
			"Desc. CID",; 	     				// Titulo ENG
			"Descrição CID",;   			    // Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			'If(Inclui,"",Posicione("BA9",1,xFilial("BA9")+B0U->B0U_CID,"BA9_DOENCA"))',;  // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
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
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Descrição CID da Solicitação."}})	    // HELP 
    cTexto += 'Foi incluído o campo "B0U_DESCID com sucesso' + CHR(13) + CHR(10)   
    
    aAdd(aSX3,{	"B0U",;							// Arquivo
			"09",;						  		// Ordem
			"B0U_UNPREQ",;					    // Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Uni Pre Requ",;	  	    	    // Titulo
			"Uni Pre Requ",; 		        	// Titulo SPA
			"Uni Pre Requ",;    		        // Titulo ENG
			"Cód. Uni. Prest Req.",;		    // Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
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
			{"Código da Unimed na qual o Prestador",;
			 "Requisitante está cadastrado."}})// HELP 
    cTexto += 'Foi incluído o campo "B0U_UNPREQ" com sucesso' + CHR(13) + CHR(10)    
    
    aAdd(aSX3,{	"B0U",;							// Arquivo
			"10",;						  		// Ordem
			"B0U_CDPRES",;					   	// Campo
			"C",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Cd. Pr. Req.",;	  	   	        // Titulo
			"Cd. Pr. Req.",;                	// Titulo SPA
			"Cd. Pr. Req.",;                	// Titulo ENG
			"Cód. Prest. Requis.",;		        // Descricao
			"",;        					    // Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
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
			{"Código do Prestador Requisitante."}}) // HELP 
    cTexto += 'Foi incluído o campo "B0U_CDPRES" com sucesso' + CHR(13) + CHR(10)       
    
      aAdd(aSX3,{"B0U",;							// Arquivo
			"11",;						  		// Ordem
			"B0U_CDUNIP",;					   	// Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Cód Uni Pres",;	  	    	    // Titulo
			"Cód Uni Pres",; 			     	// Titulo SPA
			"Cód Uni Pres",;    		   		// Titulo ENG
			"Cód. Uni. Prestador",;		        // Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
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
			{"Código da Unimed do Prestador do Serviço."}}) // HELP 
    cTexto += 'Foi incluído o campo "B0U_CDUNIP" com sucesso' + CHR(13) + CHR(10)   
    
    aAdd(aSX3,{"B0U",;							// Arquivo
			"12",;						  		// Ordem
			"B0U_CODPRE",;					   	// Campo
			"C",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Cód. Prest.",;	  	    	        // Titulo
			"Cód. Prest.",; 				    // Titulo SPA
			"Cód. Prest.",;    		    		// Titulo ENG
		    "Cód. Prestador",;			        // Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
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
			{"Código do Prestador."}})          // HELP 
    cTexto += 'Foi incluído o campo "B0U_CODPRE" com sucesso' + CHR(13) + CHR(10)  
    
    aAdd(aSX3,{"B0U",;							// Arquivo
			"13",;						  		// Ordem
			"B0U_CODESP",;					   	// Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Cód. Espec.",;	  	    	        // Titulo
			"Cód. Especialidade",; 				// Titulo SPA
			"Cód. Especialidade",;    		   	// Titulo ENG
		    "Cód. Especialidade",;			    // Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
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
			{"Código da Especialidade."}})// HELP 
    cTexto += 'Foi incluído o campo "B0U_CODESP" com sucesso' + CHR(13) + CHR(10)      
    
    aAdd(aSX3,{"B0U",;							// Arquivo
			"14",;						  		// Ordem
			"B0U_DESESP",;					   	// Campo
			"C",;								// Tipo
			 40,;								// Tamanho
			 0,;								// Decimal
			"Desc. Espec.",;	    	        // Titulo
			"Desc. Especialidade",; 			// Titulo SPA
			"Desc. Especialidade",;    		   	// Titulo ENG
		    "Desc. Especialidade",;			    // Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			'If(Inclui,"",Posicione("BAQ",1,xFilial("BAQ")+PlsIntPad()+B0U->B0U_CODESP,"BAQ_DESCRI"))',;// Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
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
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Descrição Especialidade."}})// HELP 
    cTexto += 'Foi incluído o campo "B0U_DESESP" com sucesso' + CHR(13) + CHR(10) 
    
    aAdd(aSX3,{"B0U",;							// Arquivo
			"15",;						  		// Ordem
			"B0U_URGENC",;					   	// Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Ind. Urgênc.",;	  	    	    // Titulo
			"Ind. Urgênc.",; 			      	// Titulo SPA
			"Ind. Urgênc.",;    		    	// Titulo ENG
		    "Indicador Urgência",;		        // Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"S=Sim;N=Não",;				    	// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Indicador de Urgência/Emergência."}})	                            // HELP 
    cTexto += 'Foi incluído o campo "B0U_URGENC" com sucesso' + CHR(13) + CHR(10) 
    
  
    aAdd(aSX3,{	"B0U",;							// Arquivo
			"16",;								// Ordem
			"B0U_VIACAR",;						// Campo
			"N",;								// Tipo
			 2,;								// Tamanho
			 0,;								// Decimal
			"Via Cart.",;	  	    	    	// Titulo
			"Via Cartão",; 			        	// Titulo SPA
			"Via Cartão",;    		        	// Titulo ENG
			"Via Cartão",;				        // Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"99",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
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
			{"Número da via do cartão."}})        // HELP 
    cTexto += 'Foi incluído o campo "B0U_VIACAR" com sucesso' + CHR(13) + CHR(10)   
    
     aAdd(aSX3,{"B0U",;							// Arquivo
			"17",;								// Ordem
			"B0U_DTPROV",;						// Campo
			"D",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Data Prov.",;	  	    	    	// Titulo
			"Data Prov. Atend.",; 			   	// Titulo SPA
			"Data Prov. Atend.",;    	        // Titulo ENG
			"Data Prov. Atend.",;			    // Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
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
			{"Data provável para atendimento."}})// HELP 
    cTexto += 'Foi incluído o campo "B0U_DTPROV" com sucesso' + CHR(13) + CHR(10)       

     aAdd(aSX3,{"B0U",;							// Arquivo
			"18",;								// Ordem
			"B0U_VALSEN",;						// Campo
			"D",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Data Valid.",;	  	    	    	// Titulo
			"Data Validade",; 			       	// Titulo SPA
			"Data Validade",;    	        	// Titulo ENG
			"Data Validade",;			        // Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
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
			{"Data de validade da autorização."}}) // HELP 
    cTexto += 'Foi incluído o campo "B0U_VALSEN" com sucesso' + CHR(13) + CHR(10)  
    
    aAdd(aSX3,{"B0U",;							// Arquivo
			"19",;								// Ordem
			"B0U_OBSERV",;						// Campo
			"C",;								// Tipo
			 250,;								// Tamanho
			 0,;								// Decimal
			"Observação",;	  	    	    	// Titulo
			"Observação",; 			         	// Titulo SPA
			"Observação",;    	             	// Titulo ENG
			"Observação",;			            // Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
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
			{"Observação informada na Ordem de Serviço."}})                    // HELP 
    cTexto += 'Foi incluído o campo "B0U_OBSERV" com sucesso' + CHR(13) + CHR(10)      
    
    aAdd(aSX3,{"B0U",;							// Arquivo
			"20",;								// Ordem
			"B0U_INDCLI",;						// Campo
			"C",;								// Tipo
			 250,;								// Tamanho
			 0,;								// Decimal
			"Ind. Clínica",;	  	    	   	// Titulo
			"Indicação Clínica",; 			   	// Titulo SPA
			"Indicação Clínica",;    	       	// Titulo ENG
			"Indicação Clínica",;			    // Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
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
			{"Indicação Clínica informada na Ordem de",;
			 "Serviço"}})	// HELP 
    cTexto += 'Foi incluído o campo "B0U_INDCLI" com sucesso' + CHR(13) + CHR(10) 
  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos B0V                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSX3,{	"B0V",;							// Arquivo
			"01",;	   							// Ordem
			"B0V_FILIAL",;						// Campo
			"C",;								// Tipo
			 FWSIZEFILIAL(),;					// Tamanho
			 0,;								// Decimal
			"Filial",;							// Titulo
			"Filial",;				   			// Titulo SPA
			"Filial",;							// Titulo ENG
			"Filial do Sistema",;		    	// Descricao
			"Filial do Sistema",;	   			// Descricao SPA
			"Filial do Sistema",;		 		// Descricao ENG
			"@!",;								// Picture
			"",;								// Valid
			cUsFil,;							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivFil,;							// Nivel
	   		cResfil,;			   				// Reserv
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
			"N"})								// PYME   

			
	aAdd(aSX3,{	"B0V",;								// Arquivo
			"02",;								// Ordem
			"B0V_NUMSEQ",;						// Campo
			"C",;								// Tipo
			 10,;								// Tamanho
			 0,;								// Decimal
			"Senha/Trans.",;		  		    // Titulo
			"Senha/Trans.",; 				   	// Titulo SPA
			"Senha/Trans.",;    			    // Titulo ENG
			"Senha/Transação",;				    // Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsFil,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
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
			{"Senha/Transação enviada na solicitação da Ordem de Serviço"}})// HELP 
cTexto += 'Foi incluído o campo "B0V_NUMSEQ" com sucesso' + CHR(13) + CHR(10)    

aAdd(aSX3,{	"B0V",;								// Arquivo
			"03",;								// Ordem
			"B0V_SEQUEN",;						// Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Sequen.",;		  		    // Titulo
			"Sequencial",; 				   	// Titulo SPA
			"Sequencial",;    			    // Titulo ENG
			"Sequencial",;				    // Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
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
			{"Sequencial do evento."}})// HELP 
cTexto += 'Foi incluído o campo "B0V_SEQUEN" com sucesso' + CHR(13) + CHR(10)         

aAdd(aSX3,{	"B0V",;								// Arquivo
			"04",;								// Ordem
			"B0V_OPESOL",;						// Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Ope. Solic.",;	  		        	// Titulo
			"Ope. Solic.",; 			     	// Titulo SPA
			"Ope. Solic.",;    		        	// Titulo ENG
			"Ope. Solicitante",;				// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsFil,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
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
			{"Código da Operadora Solicitante."}})// HELP 
cTexto += 'Foi incluído o campo "B0V_OPESOL" com sucesso' + CHR(13) + CHR(10)    

aAdd(aSX3,{	"B0V",;								// Arquivo
			"05",;								// Ordem
			"B0V_OPEDES",;						// Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Ope. Destino",;	  			// Titulo
			"Ope. Destino",; 				// Titulo SPA
			"Ope. Destino",;    			// Titulo ENG
			"Ope. Destino",;				// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsFil,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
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
			{"Código da Operadora Destino."}}) // HELP 
cTexto += 'Foi incluído o campo "B0V_OPEDES" com sucesso' + CHR(13) + CHR(10)  
			
aAdd(aSX3,{	"B0V",;								// Arquivo
			"06",;								// Ordem
			"B0V_CODPAD",;						// Campo
			"C",;								// Tipo
			 02,;								// Tamanho
			 0,;								// Decimal
			"Cd. Tab. Pd.",;		  			// Titulo
			"Cd. Tab. Pd.",; 					// Titulo SPA
			"Cd. Tab. Pd.",;    				// Titulo ENG
			"Cd. Tab. Pd.",;			     	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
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
			{"Tipo de tabela do procedimento."}}) // HELP 
cTexto += 'Foi incluído o campo "B0V_CODPAD" com sucesso' + CHR(13) + CHR(10)    

aAdd(aSX3,{	"B0V",;								// Arquivo
			"07",;								// Ordem
			"B0V_CODPRO",;						// Campo
			"C",;								// Tipo
			 16,;								// Tamanho
			 0,;								// Decimal
			"Cd. Proc.",;	  			        // Titulo
			"Cd. Proc.",; 			        	// Titulo SPA
			"Cd. Proc.",;    			        // Titulo ENG
			"Cod Proc.",;			        	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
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
			{"Código do Procedimento."}})	                            // HELP 
cTexto += 'Foi incluído o campo "B0V_CODPRO" com sucesso' + CHR(13) + CHR(10)    

aAdd(aSX3,{	"B0V",;								// Arquivo
			"08",;								// Ordem
			"B0V_DESPRO",;						// Campo
			"C",;								// Tipo
			 50,;								// Tamanho
			 0,;								// Decimal
			"Desc. Proc.",;	  			        // Titulo
			"Desc. Proc.",; 			        	// Titulo SPA
			"Desc. Proc.",;    			        // Titulo ENG
			"Desc. Proc.",;			        	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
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
			{"Descrição do Procedimento."}})	    // HELP 
cTexto += 'Foi incluído o campo "B0V_DESPRO" com sucesso' + CHR(13) + CHR(10)    

aAdd(aSX3,{	"B0V",;								// Arquivo
			"09",;								// Ordem
			"B0V_QTDPRO",;						// Campo
			"N",;								// Tipo
			 7,;								// Tamanho
			 2,;								// Decimal
			"Qtd Real.",;     	  	    		// Titulo
			"Qtd Realizada",; 			    	// Titulo SPA
			"Qtd Realizada",;    		     	// Titulo ENG
			"Qtd Realizada",;			     	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@E 9,999.99",;        	    			// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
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
			{"Quantidade do Procedimento."}})    // HELP 
	cTexto += 'Foi incluído o campo "B0V_QTDPRO" com sucesso' + CHR(13) + CHR(10)  
	
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos B0T                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
SX3->(DbSetOrder(1))	
SX3->(MsSeek("B0S"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B0S"
	cOrdem := SX3->X3_ORDEM
	cOrdem := soma1(cOrdem)
	
	aAdd(aSX3,{	"B0S",;							// Arquivo
			cOrdem,;							// Ordem
			"B0S_NUMARQ",;						// Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Núm Arquiv.",;	  	    	   		// Titulo
			"Núm Arquiv.",; 			      	// Titulo SPA
			"Núm Arquiv.",;    		       	    // Titulo ENG
			"Número Arquivo",;				    // Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"9",;        						// Picture           			
			"",;                            	// Valid
			cFilial,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// ObrDigat
			"",;								// VldUser
			"",;	                        	// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Sequencial da transação."}})// HELP 
	cTexto += 'Foi incluído o campo "B0S_NUMARQ" com sucesso' + CHR(13) + CHR(10)
EndIf	
      
SX3->(MsSeek("B0T"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B0T"
	cOrdem := SX3->X3_ORDEM
	cOrdem := soma1(cOrdem)
	    
   	aAdd(aSX3,{	"B0T",;							// Arquivo
			cOrdem,;							// Ordem
			"B0T_NUMARQ",;						// Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Núm Arquiv.",;	  	    	   		// Titulo
			"Núm Arquiv.",; 			      	// Titulo SPA
			"Núm Arquiv.",;    		       	    // Titulo ENG
			"Número Arquivo",;				    // Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"",;        						// Picture           			
			"",;                            	// Valid
			cFilial,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// ObrDigat
			"",;								// VldUser
			"",;	                        	// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME
			{"Sequencial da transação."}})// HELP 
	cTexto += 'Foi incluído o campo "B0T_NUMARQ" com sucesso' + CHR(13) + CHR(10)
EndIf       

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos BEA                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
SX3->(DbSetOrder(2))
If SX3->(MsSeek("BEA_RDAEDI",.T.))
    aAdd(aSX3,{	"BEA",;							// Arquivo
			nil,;							    // Ordem
			"BEA_RDAEDI",;						// Campo
			nil,;								// Tipo
			8,;	    							// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			nil,;        						// Picture           			
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BEA_RDAEDI com sucesso' + CHR(13) + CHR(10)     
EndIf    

                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos de mensagem                                                         |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
SX3->(DbSetOrder(2))
If SX3->(MsSeek("BE1_MSG01",.T.))
    aAdd(aSX3,{	"BE1",;							// Arquivo
			nil,;							    // Ordem
			"BE1_MSG01",;						// Campo
			nil,;								// Tipo
			254,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			nil,;        						// Picture           			
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BE1_MSG01 com sucesso' + CHR(13) + CHR(10)     
EndIf     

If SX3->(MsSeek("BE1_MSG02",.T.))
    aAdd(aSX3,{	"BE1",;							// Arquivo
			nil,;							    // Ordem
			"BE1_MSG02",;						// Campo
			nil,;								// Tipo
			254,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			nil,;        						// Picture           			
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BE1_MSG02 com sucesso' + CHR(13) + CHR(10)     
EndIf  
            
If SX3->(MsSeek("BE1_MSG03",.T.))
    aAdd(aSX3,{	"BE1",;							// Arquivo
			nil,;							    // Ordem
			"BE1_MSG03",;						// Campo
			nil,;								// Tipo
			254,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			nil,;        						// Picture           			
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BE1_MSG03 com sucesso' + CHR(13) + CHR(10)     
EndIf   
SX3->(DbSetOrder(2))
If SX3->(MsSeek("BEA_MSG01",.T.))
    aAdd(aSX3,{	"BEA",;							// Arquivo
			nil,;							    // Ordem
			"BEA_MSG01",;						// Campo
			nil,;								// Tipo
			254,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			nil,;        						// Picture           			
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BEA_MSG01 com sucesso' + CHR(13) + CHR(10)     
EndIf     

If SX3->(MsSeek("BEA_MSG02",.T.))
    aAdd(aSX3,{	"BEA",;							// Arquivo
			nil,;							    // Ordem
			"BEA_MSG02",;						// Campo
			nil,;								// Tipo
			254,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			nil,;        						// Picture           			
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BEA_MSG02 com sucesso' + CHR(13) + CHR(10)     
EndIf  
            
If SX3->(MsSeek("BEA_MSG03",.T.))
    aAdd(aSX3,{	"BEA",;							// Arquivo
			nil,;							    // Ordem
			"BEA_MSG03",;						// Campo
			nil,;								// Tipo
			254,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			nil,;        						// Picture           			
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BEA_MSG03 com sucesso' + CHR(13) + CHR(10)     
EndIf   

If SX3->(MsSeek("BE4_MSG01",.T.))
    aAdd(aSX3,{	"BE4",;							// Arquivo
			nil,;							    // Ordem
			"BE4_MSG01",;						// Campo
			nil,;								// Tipo
			254,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			nil,;        						// Picture           			
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BE4_MSG01 com sucesso' + CHR(13) + CHR(10)     
EndIf     

If SX3->(MsSeek("BE4_MSG02",.T.))
    aAdd(aSX3,{	"BE4",;							// Arquivo
			nil,;							    // Ordem
			"BE4_MSG02",;						// Campo
			nil,;								// Tipo
			254,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			nil,;        						// Picture           			
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BE4_MSG02 com sucesso' + CHR(13) + CHR(10)     
EndIf  
            
If SX3->(MsSeek("BE4_MSG03",.T.))
    aAdd(aSX3,{	"BE4",;							// Arquivo
			nil,;							    // Ordem
			"BE4_MSG03",;						// Campo
			nil,;								// Tipo
			254,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			nil,;        						// Picture           			
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BE4_MSG03 com sucesso' + CHR(13) + CHR(10)     
EndIf  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos CONREG                                                              |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX3")
SX3->(DbSetOrder(2))
If SX3->(MsSeek("B44_CONREG",.T.))
    aAdd(aSX3,{	"B44",;							// Arquivo
			nil,;							    // Ordem
			"B44_CONREG",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			nil,;        						// Picture           			
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo B44_CONREG com sucesso' + CHR(13) + CHR(10)     
EndIf     

If SX3->(MsSeek("BA4_CONREG",.T.))
    aAdd(aSX3,{	"BA4",;							// Arquivo
			nil,;							    // Ordem
			"BA4_CONREG",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			"@R !!-!!!!!!!!!!!!!",;				// Picture           			
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BA4_CONREG com sucesso' + CHR(13) + CHR(10)     
EndIf  

If SX3->(MsSeek("BAU_CONREG",.T.))
    aAdd(aSX3,{	"BAU",;							// Arquivo
			nil,;							    // Ordem
			"BAU_CONREG",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			nil,;        						// Picture           			
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BAU_CONREG com sucesso' + CHR(13) + CHR(10)     
EndIf     

If SX3->(MsSeek("BK6_CONREG",.T.))
    aAdd(aSX3,{	"BK6",;							// Arquivo
			nil,;							    // Ordem
			"BK6_CONREG",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			"@R !!-9999999999999",;   			// Picture           			
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BK6_CONREG com sucesso' + CHR(13) + CHR(10)     
EndIf   

If SX3->(MsSeek("BKD_CONREG",.T.))
    aAdd(aSX3,{	"BKD",;							// Arquivo
			nil,;							    // Ordem
			"BKD_CONREG",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			nil,;        						// Picture           			
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BKD_CONREG com sucesso' + CHR(13) + CHR(10)     
EndIf             

If SX3->(MsSeek("BKH_CONREG",.T.))
    aAdd(aSX3,{	"BKH",;							// Arquivo
			nil,;							    // Ordem
			"BKH_CONREG",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			nil,;        						// Picture           			
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BKH_CONREG com sucesso' + CHR(13) + CHR(10)     
EndIf    

If SX3->(MsSeek("A2_CONREG",.T.))
    aAdd(aSX3,{	"SA2",;				        	// Arquivo
			nil,;							    // Ordem
			"A2_CONREG",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			nil,;        						// Picture           			
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo A2_CONREG com sucesso' + CHR(13) + CHR(10)     
EndIf     

If SX3->(MsSeek("BAU_CONRE2",.T.))
    aAdd(aSX3,{	"BAU",;							// Arquivo
			nil,;							    // Ordem
			"BAU_CONRE2",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			nil,;        						// Picture           			
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BAU_CONRE2 com sucesso' + CHR(13) + CHR(10)     
EndIf     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos NUMCR                                                               |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
If SX3->(MsSeek("BB0_NUMCR",.T.))
    aAdd(aSX3,{	"BB0",;				        	// Arquivo
			nil,;							    // Ordem
			"BB0_NUMCR",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			nil,;        						// Picture           			
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BB0_NUMCR com sucesso' + CHR(13) + CHR(10)     
EndIf     

If SX3->(MsSeek("BC1_NUMCR",.T.))
    aAdd(aSX3,{	"BC1",;				        	// Arquivo
			nil,;							    // Ordem
			"BC1_NUMCR",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			nil,;        						// Picture           			
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BC1_NUMCR com sucesso' + CHR(13) + CHR(10)     
EndIf       

If SX3->(MsSeek("BM3_NUMCR",.T.))
    aAdd(aSX3,{	"BM3",;				        	// Arquivo
			nil,;							    // Ordem
			"BM3_NUMCR",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			nil,;        						// Picture           			
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BM3_NUMCR com sucesso' + CHR(13) + CHR(10)     
EndIf    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos REGSOL                                                              |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
If SX3->(MsSeek("B01_REGSOL",.T.))
    aAdd(aSX3,{	"B01",;				        	// Arquivo
			nil,;							    // Ordem
			"B01_REGSOL",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			"@R !!!!!!!!!!!!!!!",;           	// Picture          
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo B01_REGSOL com sucesso' + CHR(13) + CHR(10)     
EndIf     

If SX3->(MsSeek("B02_REGSOL",.T.))
    aAdd(aSX3,{	"B02",;				        	// Arquivo
			nil,;							    // Ordem
			"B02_REGSOL",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			"@R !!!!!!!!!!!!!!!",;           	// Picture          
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo B02_REGSOL com sucesso' + CHR(13) + CHR(10)     
EndIf   

If SX3->(MsSeek("BD5_REGSOL",.T.))
    aAdd(aSX3,{	"BD5",;				        	// Arquivo
			nil,;							    // Ordem
			"BD5_REGSOL",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			"@R !!!!!!!!!!!!!!!",;           	// Picture          
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BD5_REGSOL com sucesso' + CHR(13) + CHR(10)     
EndIf    

If SX3->(MsSeek("BD6_REGSOL",.T.))
    aAdd(aSX3,{	"BD6",;				        	// Arquivo
			nil,;							    // Ordem
			"BD6_REGSOL",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			"@R !!!!!!!!!!!!!!!",;           	// Picture          
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BD6_REGSOL com sucesso' + CHR(13) + CHR(10)     
EndIf    

If SX3->(MsSeek("BE1_REGSOL",.T.))
    aAdd(aSX3,{	"BE1",;				        	// Arquivo
			nil,;							    // Ordem
			"BE1_REGSOL",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			"@R !!!!!!!!!!!!!!!",;           	// Picture          
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BE1_REGSOL com sucesso' + CHR(13) + CHR(10)     
EndIf     

If SX3->(MsSeek("BE2_REGSOL",.T.))
    aAdd(aSX3,{	"BE2",;				        	// Arquivo
			nil,;							    // Ordem
			"BE2_REGSOL",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			"@R !!!!!!!!!!!!!!!",;           	// Picture          
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BE2_REGSOL com sucesso' + CHR(13) + CHR(10)     
EndIf  

If SX3->(MsSeek("BE4_REGSOL",.T.))
    aAdd(aSX3,{	"BE4",;				        	// Arquivo
			nil,;							    // Ordem
			"BE4_REGSOL",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			"@R !!!!!!!!!!!!!!!",;           	// Picture          
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BE4_REGSOL com sucesso' + CHR(13) + CHR(10)     
EndIf   

If SX3->(MsSeek("BEA_REGSOL",.T.))
    aAdd(aSX3,{	"BEA",;				        	// Arquivo
			nil,;							    // Ordem
			"BEA_REGSOL",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			"@R !!!!!!!!!!!!!!!",;           	// Picture          
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BEA_REGSOL com sucesso' + CHR(13) + CHR(10)     
EndIf      

If SX3->(MsSeek("BEF_REGSOL",.T.))
    aAdd(aSX3,{	"BEF",;				        	// Arquivo
			nil,;							    // Ordem
			"BEF_REGSOL",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			"@R !!!!!!!!!!!!!!!",;           	// Picture          
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BEF_REGSOL com sucesso' + CHR(13) + CHR(10)     
EndIf         

If SX3->(MsSeek("BEH_REGSOL",.T.))
    aAdd(aSX3,{	"BEH",;				        	// Arquivo
			nil,;							    // Ordem
			"BEH_REGSOL",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			"@R !!!!!!!!!!!!!!!",;           	// Picture          
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BEH_REGSOL com sucesso' + CHR(13) + CHR(10)     
EndIf    

If SX3->(MsSeek("BEI_REGSOL",.T.))
    aAdd(aSX3,{	"BEI",;				        	// Arquivo
			nil,;							    // Ordem
			"BEI_REGSOL",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			"@R !!!!!!!!!!!!!!!",;           	// Picture          
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BEI_REGSOL com sucesso' + CHR(13) + CHR(10)     
EndIf  

If SX3->(MsSeek("B44_REGSOL",.T.))
    aAdd(aSX3,{	"B44",;				        	// Arquivo
			nil,;							    // Ordem
			"B44_REGSOL",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			"@R !!!!!!!!!!!!!!!",;           	// Picture          
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo B44_REGSOL com sucesso' + CHR(13) + CHR(10)     
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos REGEXE                                                              |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
If SX3->(MsSeek("B01_REGEXE",.T.))
    aAdd(aSX3,{	"B01",;				        	// Arquivo
			nil,;							    // Ordem
			"B01_REGEXE",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			"@R !!!!!!!!!!!!!!!",;           	// Picture           			
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo B01_REGEXE com sucesso' + CHR(13) + CHR(10)     
EndIf     

If SX3->(MsSeek("B02_REGEXE",.T.))
    aAdd(aSX3,{	"B02",;				        	// Arquivo
			nil,;							    // Ordem
			"B02_REGEXE",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			"@R !!!!!!!!!!!!!!!",;           	// Picture         
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo B02_REGEXE com sucesso' + CHR(13) + CHR(10)     
EndIf 

If SX3->(MsSeek("BD5_REGEXE",.T.))
    aAdd(aSX3,{	"BD5",;				        	// Arquivo
			nil,;							    // Ordem
			"BD5_REGEXE",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			"@R !!!!!!!!!!!!!!!",;           	// Picture         
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BD5_REGEXE com sucesso' + CHR(13) + CHR(10)     
EndIf       

If SX3->(MsSeek("BD6_REGEXE",.T.))
    aAdd(aSX3,{	"BD6",;				        	// Arquivo
			nil,;							    // Ordem
			"BD6_REGEXE",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			"@R !!!!!!!!!!!!!!!",;           	// Picture         
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BD6_REGEXE com sucesso' + CHR(13) + CHR(10)     
EndIf     

If SX3->(MsSeek("BE1_REGEXE",.T.))
    aAdd(aSX3,{	"BE1",;				        	// Arquivo
			nil,;							    // Ordem
			"BE1_REGEXE",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			"@R !!!!!!!!!!!!!!!",;           	// Picture         
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BE1_REGEXE com sucesso' + CHR(13) + CHR(10)     
EndIf             

If SX3->(MsSeek("BE2_REGEXE",.T.))
    aAdd(aSX3,{	"BE2",;				        	// Arquivo
			nil,;							    // Ordem
			"BE2_REGEXE",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			"@R !!!!!!!!!!!!!!!",;           	// Picture         
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BE2_REGEXE com sucesso' + CHR(13) + CHR(10)     
EndIf
        
If SX3->(MsSeek("BE4_REGEXE",.T.))
    aAdd(aSX3,{	"BE4",;				        	// Arquivo
			nil,;							    // Ordem
			"BE4_REGEXE",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			"@R !!!!!!!!!!!!!!!",;           	// Picture         
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BE4_REGEXE com sucesso' + CHR(13) + CHR(10)     
EndIf   

If SX3->(MsSeek("BEA_REGEXE",.T.))
    aAdd(aSX3,{	"BEA",;				        	// Arquivo
			nil,;							    // Ordem
			"BEA_REGEXE",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			"@R !!!!!!!!!!!!!!!",;           	// Picture         
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BEA_REGEXE com sucesso' + CHR(13) + CHR(10)     
EndIf           

If SX3->(MsSeek("B44_REGEXE",.T.))
    aAdd(aSX3,{	"B44",;				        	// Arquivo
			nil,;							    // Ordem
			"B44_REGEXE",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			"@R !!!!!!!!!!!!!!!",;           	// Picture         
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo B44_REGEXE com sucesso' + CHR(13) + CHR(10)     
EndIf
  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos REGPRE                                                              |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
If SX3->(MsSeek("BD7_REGPRE",.T.))
    aAdd(aSX3,{	"BD7",;				        	// Arquivo
			nil,;							    // Ordem
			"BD7_REGPRE",;						// Campo
			nil,;								// Tipo
			15,;								// Tamanho
			nil,;								// Decimal
			nil,;			     		        // Titulo
			nil,;        						// Titulo SPA
			nil,;        						// Titulo ENG
			nil,;	    				        // Descricao
			nil,;        						// Descricao SPA
			nil,;	        					// Descricao ENG
			"@R !!!!!!!!!!!!!!!",;          	// Picture           			
			nil,;                    			// Valid
			nil,;							    // Usado
			nil,;                               // Relacao
			nil,;    					  		// F3
			nil,;		 				   	    // Nivel
	   		nil,;	   	 					    // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;								// CBox
			nil,;								// CBox SPA
			nil,;								// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME
			nil})	                            // HELP 
    cTexto += 'Alterado o campo BD7_REGPRE com sucesso' + CHR(13) + CHR(10)     
EndIf  

SX3->(DbSetOrder(1))
SX3->(MsSeek("B0U"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B0U"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Campos B0U - Cabecalho Ordem de Servico                                    |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	 cOrdem := Soma1(SX3->X3_ORDEM)  
	 aAdd(aSX3,{"B0U",;					  		// Arquivo
			cOrdem,;					  		// Ordem
			"B0U_TRASOL",;				        // Campo
			"C",;								// Tipo
			 10,;								// Tamanho
			 0,;								// Decimal
			"Núm Trans Sol",;	  	    	    // Titulo
			"Núm Trans Sol",; 		        	// Titulo SPA
			"Núm Trans Sol",;    		        // Titulo ENG
			"Núm Trans Uni Solic",;			    // Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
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
			{"Número da transação da Unimed ",;
			 "Solicitante."}})// HELP 
    cTexto += 'Foi incluído o campo "B0U_TRASOL" com sucesso' + CHR(13) + CHR(10)  
    
   
	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{"B0U",;					  		// Arquivo
			cOrdem,;					  		// Ordem
			"B0U_CDUNSO",;				        // Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Cod Uni Solic",;	  	    	    // Titulo
			"Cod Uni Solic",; 		        	// Titulo SPA
			"Cod Uni Solic",;    		        // Titulo ENG
			"Cod Unimed Solic",;			    // Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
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
			{"Código da Unimed Solicitante."}})// HELP 
	cTexto += 'Foi incluído o campo "B0U_CDUNSO" com sucesso' + CHR(13) + CHR(10)  
	
	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{"B0U",;					  		// Arquivo
			cOrdem,;					  		// Ordem
			"B0U_NOMPRE",;				        // Campo
			"C",;								// Tipo
			 40,;								// Tamanho
			 0,;								// Decimal
			"Nome Prest.",;		  	    	    // Titulo
			"Nome Prest.",; 		        	// Titulo SPA
			"Nome Prest.",;	    		        // Titulo ENG
			"Nome Prestador",;				    // Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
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
			{"Nome do Prestador."}})			// HELP 
	cTexto += 'Foi incluído o campo "B0U_NOMPRE" com sucesso' + CHR(13) + CHR(10)   
	
	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{"B0U",;					  		// Arquivo
			cOrdem,;					  		// Ordem
			"B0U_CODSIG",;				        // Campo
			"C",;								// Tipo
			 12,;								// Tamanho
			 0,;								// Decimal
			"Sigla Conselho",;	  	    	    // Titulo
			"Sigla Conselho.",; 		       	// Titulo SPA
			"Sigla Conselho",;	    	        // Titulo ENG
			"Sigla Conselho Prof.",;		    // Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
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
			{"Sigla do Conselho Profissional."}})			// HELP 
	cTexto += 'Foi incluído o campo "B0U_CODSIG" com sucesso' + CHR(13) + CHR(10)      
	
	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{"B0U",;					  		// Arquivo
			cOrdem,;					  		// Ordem
			"B0U_NUMCR",;				        // Campo
			"C",;								// Tipo
			 15,;								// Tamanho
			 0,;								// Decimal
			"Núm Conselho",;	  	    	    // Titulo
			"Núm Conselho.",; 		       		// Titulo SPA
			"Núm Conselho",;	    	        // Titulo ENG
			"Núm Conselho Prof.",;		    	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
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
			{"Número do Conseho Profissional."}})			// HELP 
	cTexto += 'Foi incluído o campo "B0U_NUMCR" com sucesso' + CHR(13) + CHR(10)   
	
	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{"B0U",;					  		// Arquivo
			cOrdem,;					  		// Ordem
			"B0U_ESTADO",;				        // Campo
			"C",;								// Tipo
			 2,;								// Tamanho
			 0,;								// Decimal
			"UF Conselho",;	  	    		    // Titulo
			"UF Conselho",; 		       		// Titulo SPA
			"UF Conselho",;		    	        // Titulo ENG
			"UF Conselho",;				    	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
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
			{"Código da Unidade Federativa do conselho."}})	// HELP 
	cTexto += 'Foi incluído o campo "B0U_ESTADO" com sucesso' + CHR(13) + CHR(10) 

EndIf   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos B0Z                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSX3,{	"B0Z",;								// Arquivo
			"01",;	   							// Ordem
			"B0Z_FILIAL",;						// Campo
			"C",;								// Tipo
			 FWSIZEFILIAL(),;					// Tamanho
			 0,;								// Decimal
			"Filial",;							// Titulo
			"Filial",;				   			// Titulo SPA
			"Filial",;							// Titulo ENG
			"Filial do Sistema",;		    	// Descricao
			"Filial do Sistema",;	   			// Descricao SPA
			"Filial do Sistema",;		 		// Descricao ENG
			"@!",;								// Picture
			"",;								// Valid
			cUsFil,;							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivFil,;							// Nivel
	   		cResfil,;			   				// Reserv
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
			"N",;								// PYME   
			{"Filial do Sistema"}})            // HELP     
			
aAdd(aSX3,{	"B0Z",;								// Arquivo
			"02",;								// Ordem
			"B0Z_MES",;							// Campo
			"C",;								// Tipo
			 2,;								// Tamanho
			 0,;								// Decimal
			"Mês",;				  			    // Titulo
			"Mês",; 							// Titulo SPA
			"Mês",;    				    		// Titulo ENG
			"Mês Referência",;					// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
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
			{"Mês referência da Contagem de",;
			"Beneficiários."}})// HELP 
cTexto += 'Foi incluído o campo "B0S_MES" com sucesso' + CHR(13) + CHR(10)      

aAdd(aSX3,{	"B0Z",;								// Arquivo
			"03",;								// Ordem
			"B0Z_ANO",;							// Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Ano",;				  			    // Titulo
			"Ano",; 							// Titulo SPA
			"Ano",;    				    		// Titulo ENG
			"Ano Referência",;					// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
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
			{"Ano referência da Contagem de ",;
			"Beneficiários."}})// HELP 
cTexto += 'Foi incluído o campo "B0S_ANO" com sucesso' + CHR(13) + CHR(10)      

aAdd(aSX3,{	"B0Z",;								// Arquivo
			"04",;								// Ordem
			"B0Z_PFCOLO",;						// Campo
			"N",;								// Tipo
			 10,;								// Tamanho
			 0,;								// Decimal
			"Qtd PF CO Loc",;				  	// Titulo
			"Qtd PF CO Loc",; 					// Titulo SPA
			"Qtd PF CO Loc",;    				// Titulo ENG
			"Qtd PF Custo Oper. Local",;		// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@E 9,999,999,999",;				// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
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
			{"Número de Beneficiários ativos Pessoa",;
			"Física com contrato em Custo Operacional",; 
			"não repassado."}})	          
cTexto += 'Foi incluído o campo "B0S_PFCOLO" com sucesso' + CHR(13) + CHR(10)    

aAdd(aSX3,{	"B0Z",;								// Arquivo
			"05",;								// Ordem
			"B0Z_PFPPLO",;						// Campo
			"N",;								// Tipo
			 10,;								// Tamanho
			 0,;								// Decimal
			"Qtd PF PP Loc",;				  	// Titulo
			"Qtd PF PP Loc",; 					// Titulo SPA
			"Qtd PF PP Loc",;    				// Titulo ENG
			"Qtd PF Pré Pagam. Local",;			// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@E 9,999,999,999",;      			// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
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
			{"Número de Beneficiários ativos Pessoa",;
			"Física com contrato em Pré Pagamento não",;
			"repassado."}})	          
cTexto += 'Foi incluído o campo "B0S_PFPPLO" com sucesso' + CHR(13) + CHR(10)   

aAdd(aSX3,{	"B0Z",;								// Arquivo
			"06",;								// Ordem
			"B0Z_PJCOLO",;						// Campo
			"N",;								// Tipo
			 10,;								// Tamanho
			 0,;								// Decimal
			"Qtd PJ CO Loc",;				  	// Titulo
			"Qtd PJ CO Loc",; 					// Titulo SPA
			"Qtd PJ CO Loc",;    				// Titulo ENG
			"Qtd PJ Custo Oper. Local",;			// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@E 9,999,999,999",;				// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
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
			{"Número de Beneficiários ativos Pessoa",;
			"Jurídica com contrato em Custo",;
			"Operacional não repassado."}})	          
cTexto += 'Foi incluído o campo "B0S_PJCOLO" com sucesso' + CHR(13) + CHR(10) 

aAdd(aSX3,{	"B0Z",;								// Arquivo
			"07",;								// Ordem
			"B0Z_PJPPLO",;						// Campo
			"N",;								// Tipo
			 10,;								// Tamanho
			 0,;								// Decimal
			"Qtd PJ PP Loc",;				  	// Titulo
			"Qtd PJ PP Loc",; 					// Titulo SPA
			"Qtd PJ PP Loc",;    				// Titulo ENG
			"Qtd PJ Pré Pagam. Local",;			// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@E 9,999,999,999",;   				// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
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
			{"Número de Beneficiários ativos Pessoa",;
			"Jurídica com contrato em Pré Pagamento",;
			"não repassado."}})	          
cTexto += 'Foi incluído o campo "B0S_PJPPLO" com sucesso' + CHR(13) + CHR(10) 

aAdd(aSX3,{	"B0Z",;								// Arquivo
			"08",;								// Ordem
			"B0Z_PFRPCO",;						// Campo
			"N",;								// Tipo
			 10,;								// Tamanho
			 0,;								// Decimal
			"Qtd PF CO Rp",;				  	// Titulo
			"Qtd PF CO Rp",; 					// Titulo SPA
			"Qtd PF CO Rp",;    				// Titulo ENG
			"Qtd PF Custo Oper. Repas",;		// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@E 9,999,999,999",;  				// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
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
			{"Número de Beneficiários ativos Pessoa",;
			"Física repassados para outra Unimed em ",;
			"Custo Operacional."}})	          
cTexto += 'Foi incluído o campo "B0S_PFRPCO" com sucesso' + CHR(13) + CHR(10)    

aAdd(aSX3,{	"B0Z",;								// Arquivo
			"09",;								// Ordem
			"B0Z_PFRPPP",;						// Campo
			"N",;								// Tipo
			 10,;								// Tamanho
			 0,;								// Decimal
			"Qtd PF PP Rp",;				  	// Titulo
			"Qtd PF PP Rp",; 					// Titulo SPA
			"Qtd PF PP Rp",;    				// Titulo ENG
			"Qtd PF Pré Pagam. Repas",;	  		// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@E 9,999,999,999",;     			// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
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
			{"Número de Beneficiários ativos Pessoa",;
			"Física repassados para outra Unimed em",;
			"Pré Pagamento."}})	          
cTexto += 'Foi incluído o campo "B0S_PFRPPP" com sucesso' + CHR(13) + CHR(10) 
			                                                                          			                                                                      
aAdd(aSX3,{	"B0Z",;								// Arquivo
			"10",;								// Ordem
			"B0Z_PJRPCO",;						// Campo
			"N",;								// Tipo
			 10,;								// Tamanho
			 0,;								// Decimal
			"Qtd PJ CO Rp",;				  	// Titulo
			"Qtd PJ CO Rp",; 					// Titulo SPA
			"Qtd PJ CO Rp",;    				// Titulo ENG
			"Qtd PJ Custo Oper. Repas",;		// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@E 9,999,999,999",;				// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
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
			{"Número de Beneficiários ativos Pessoa",;
			"Jurídica repassados para outra Unimed em",;
			"Custo Operacional."}})	          
cTexto += 'Foi incluído o campo "B0Z_PJRPCO" com sucesso' + CHR(13) + CHR(10)    

aAdd(aSX3,{	"B0Z",;								// Arquivo
			"11",;								// Ordem
			"B0Z_PJRPPP",;						// Campo
			"N",;								// Tipo
			 10,;								// Tamanho
			 0,;								// Decimal
			"Qtd PF PP Rp",;				  	// Titulo
			"Qtd PF PP Rp",; 					// Titulo SPA
			"Qtd PF PP Rp",;    				// Titulo ENG
			"Qtd PF Pré Pagam. Repas",;	  		// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@E 9,999,999,999",;            	// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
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
			{"Número de Beneficiários ativos Pessoa",;
			"Jurídica repassados para outra Unimed em",;
			"Pré Pagamento."}})	          
cTexto += 'Foi incluído o campo "B0S_PJRPPP" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B0Z",;								// Arquivo
			"12",;								// Ordem
			"B0Z_PFRCCO",;						// Campo
			"N",;								// Tipo
			 10,;								// Tamanho
			 0,;								// Decimal
			"Qtd PF CO Rc",;				  	// Titulo
			"Qtd PF CO Rc",; 					// Titulo SPA
			"Qtd PF CO Rc",;    				// Titulo ENG
			"Qtd PF Custo Oper. Receb.",;		// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@E 9,999,999,999",;  				// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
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
			{"Número de Beneficiários ativos Pessoa",;
			"Física recebidos de outra Unimed em",;
			"Custo Operacional."}})	          
cTexto += 'Foi incluído o campo "B0Z_PFRCCO" com sucesso' + CHR(13) + CHR(10)   

aAdd(aSX3,{	"B0Z",;								// Arquivo
			"13",;								// Ordem
			"B0Z_PFRCPP",;						// Campo
			"N",;								// Tipo
			 10,;								// Tamanho
			 0,;								// Decimal
			"Qtd PF PP Rc",;				  	// Titulo
			"Qtd PF PP Rc",; 					// Titulo SPA
			"Qtd PF PP Rc",;    				// Titulo ENG
			"Qtd PF Pré Pagam. Receb.",;		// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@E 9,999,999,999",;  				// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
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
			{"Número de Beneficiários ativos Pessoa",;
			"Física recebidos de outra Unimed em",;
			"Pré Pagamento"}})	          
cTexto += 'Foi incluído o campo "B0Z_PFRCPP" com sucesso' + CHR(13) + CHR(10) 

aAdd(aSX3,{	"B0Z",;								// Arquivo
			"14",;								// Ordem
			"B0Z_PJRCCO",;						// Campo
			"N",;								// Tipo
			 10,;								// Tamanho
			 0,;								// Decimal
			"Qtd PJ CO Rc",;				  	// Titulo
			"Qtd PJ CO Rc",; 					// Titulo SPA
			"Qtd PJ CO Rc",;    				// Titulo ENG
			"Qtd PJ Custo Oper. Receb.",;		// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@E 9,999,999,999",;        		// Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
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
			{"Número de Beneficiários ativos Pessoa",;
			"Jurídica recebidos de outra Unimed em",;
			"Custo Operacional."}})	          
cTexto += 'Foi incluído o campo "B0Z_PJRCCO" com sucesso' + CHR(13) + CHR(10)   

aAdd(aSX3,{	"B0Z",;								// Arquivo
			"15",;								// Ordem
			"B0Z_PJRCPP",;						// Campo
			"N",;								// Tipo
			 10,;								// Tamanho
			 0,;								// Decimal
			"Qtd PJ PP Rc",;				  	// Titulo
			"Qtd PJ PP Rc",; 					// Titulo SPA
			"Qtd PJ PP Rc",;    				// Titulo ENG
			"Qtd PJ Pré Pagam. Receb.",;		// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@E 9,999,999,999",;                // Picture           			
			"",;                            	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;        				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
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
			{"Número de Beneficiários ativos Pessoa",;
			"Jurídica recebidos de outra Unimed em",;
			"Pré Pagamento."}})	          
cTexto += 'Foi incluído o campo "B0Z_PJRCPP" com sucesso' + CHR(13) + CHR(10) 
			                                                                       			                                                                      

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
±±³Fun‡…o    ³PLSAtuSX2 ³ Autor ³ Microsiga			    ³ Data ³ 14/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza SX2                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador PLS                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX2()

Local aSX2           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX2	         := .F.
Local cTexto         := ''
Local cPath			 := ""
Local cNome          := SM0->M0_CODIGO + "0"

aEstrut:= { "X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA","X2_MODO","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODULO","X2_DISPLAY"}

dbSelectArea("SX2")
SX2->(DbSetOrder(1))	 

If !SX2->(MsSeek("B0S"))
	aAdd(aSX2,{	"B0S",;								// Chave
				cPath,;								// Path
				"B0S"+cNome,;						// Arquivo
				"Reenvio Transacoes Online",;	    // Nome
				"Reenvio Transacoes Online",;		    // Nome Espanhol
				"Reenvio Transacoes Online",;		   	// nome ingles
				"",;								// Rotina
				"C",;								// Modo
				0,;									// Delet
				"",;								// TTS
				"",;								// Unico
				"N",;								// PYME
				33,;								// Módulo
				""})								// Display
Else
	SX2->(Reclock("SX2",.F.))
	SX2->X2_NOME := 	"Reenvio Transacoes Online"
	SX2->X2_NOMESPA := 	"Reenvio Transacoes Online"
	SX2->X2_NOMEENG :=  "Reenvio Transacoes Online"
	SX2->(MsUnlock())
EndIf    

If !SX2->(MsSeek("B0T"))
	aAdd(aSX2,{	"B0T",;								// Chave
				cPath,;								// Path
				"B0T"+cNome,;						// Arquivo
				"Itens Reenvio Trans. Online",;	    // Nome
				"Itens Reenvio Trans. Online",;		// Nome Espanhol
				"Itens Reenvio Trans. Online",;		// nome ingles
				"",;								// Rotina
				"C",;								// Modo
				0,;									// Delet
				"",;								// TTS
				"",;								// Unico
				"N",;								// PYME
				33,;								// Módulo
				""})								// Display
Else
	SX2->(Reclock("SX2",.F.))
	SX2->X2_NOME := 	"Itens Reenvio Trans. Online"
	SX2->X2_NOMESPA :=  "Itens Reenvio Trans. Online"
	SX2->X2_NOMEENG :=  "Itens Reenvio Trans. Online"
	SX2->(MsUnlock())
EndIf

If !SX2->(MsSeek("B0U"))
	aAdd(aSX2,{	"B0U",;								// Chave
				cPath,;								// Path
				"B0U"+cNome,;						// Arquivo
				"Ordem Servico Trans. Online",;	    // Nome
				"Ordem Servico Trans. Online",;	    // Nome Espanhol
				"Ordem Servico Trans. Online",;		// nome ingles
				"",;								// Rotina
				"C",;								// Modo
				0,;									// Delet
				"",;								// TTS
				"",;								// Unico
				"N",;								// PYME
				33,;								// Módulo
				""})								// Display
Else
	SX2->(Reclock("SX2",.F.))
	SX2->X2_NOME := 	"Ordem Servico Trans. Online"
	SX2->X2_NOMESPA := 	"Ordem Servico Trans. Online"
	SX2->X2_NOMEENG :=  "Ordem Servico Trans. Online"
	SX2->(MsUnlock())
EndIf      

If !SX2->(MsSeek("B0V"))
	aAdd(aSX2,{	"B0V",;								// Chave
				cPath,;								// Path
				"B0V"+cNome,;						// Arquivo
				"Itens Ordem Serv Tran Online",;   // Nome
				"Itens Ordem Serv Tran Online",; 	// Nome Espanhol
				"Itens Ordem Serv Tran Online",;  	// nome ingles
				"",;								// Rotina
				"C",;								// Modo
				0,;									// Delet
				"",;								// TTS
				"",;								// Unico
				"N",;								// PYME
				33,;								// Módulo
				""})								// Display
Else
	SX2->(Reclock("SX2",.F.))
	SX2->X2_NOME := 	"Itens Ordem Serv Tran Online"
	SX2->X2_NOMESPA :=  "Itens Ordem Serv Tran Online"
	SX2->X2_NOMEENG :=  "Itens Ordem Serv Tran Online"
	SX2->(MsUnlock())
EndIf    

If !SX2->(MsSeek("B0Z"))
	aAdd(aSX2,{	"B0Z",;								// Chave
				cPath,;								// Path
				"B0Z"+cNome,;						// Arquivo
				"Contagem Beneficiarios",;	  	    // Nome
				"Contagem Beneficiarios",;	    	// Nome Espanhol
				"Contagem Beneficiarios",;	   		// nome ingles
				"",;								// Rotina
				"C",;								// Modo
				0,;									// Delet
				"",;								// TTS
				"",;								// Unico
				"N",;								// PYME
				33,;								// Módulo
				""})								// Display
Else
	SX2->(Reclock("SX2",.F.))
	SX2->X2_NOME    := 	"Contagem Beneficiarios"
	SX2->X2_NOMESPA := 	"Contagem Beneficiarios"
	SX2->X2_NOMEENG :=  "Contagem Beneficiarios"
	SX2->(MsUnlock())
EndIf    

ProcRegua(Len(aSX2))

For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !MsSeek(aSX2[i,1])
			RecLock("SX2",.T.)
		Else
			RecLock("SX2",.F.)
		EndIf
		lSX2	:= .T.
		If !(aSX2[i,1]$cAlias)
			cAlias += IIf(Empty(cAlias),"","/") + aSX2[i,1]
			aAdd(aArqUpd,aSX2[i,1])
		EndIf
		For j:=1 To Len(aSX2[i])
			If FieldPos(aEstrut[j])>0 .And. aSX2[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionário de Dados...("+aSX2[i,1]+")")
		ProcessMessage()
	EndIf
Next i

If lSX2
	cTexto := 'Atualizado SX2 com a Tabela '+cAlias+CHR(13)+CHR(10)
EndIf

cAlias := ""

Return cTexto      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSIX ³ Autor ³ Microsiga				³ Data ³ 09.07.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos indices...         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSIX()

Local aSIX           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local cTexto         := ''
LOCAL lSix 			 := .F.

aEstrut:= { "INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

DbSelectarea("SIX")
SIX->(DbSetOrder(1))      
aAdd(aSIX, {	"B0S",;										// INDICE
				"1",;										// ORDEM
				"B0S_FILIAL+B0S_NUMSEQ+B0S_TIPTRA+B0S_OPESOL+B0S_ENVREC",;// CHAVE
				"Cod. Tran + Tipo + Ope Solic.",;			// Descricao 
				"Cod. Tran + Tipo + Ope Solic.",;	      	// Descricao Espanhol
				"Cod. Tran+ Tipo + Ope Solic.",;		    // Descricao ingles
				"S",;										// PROPRI
				"",;										// F3
				"",;										// NICK NAME
				"S"})										// SHOW PESQ 
	

aAdd(aSIX, {	"B0S",;										// INDICE
				"2",;										// ORDEM
				"B0S_FILIAL+B0S_NUMSEQ+B0S_TIPTRA+B0S_OPEDES+B0S_ENVREC",;// CHAVE
				"Cod. Tran + Tipo + Ope Dest.",;	 		    // Descricao 
				"Cod. Tran + Tipo + Ope Dest.",;   			// Descricao Espanhol
		     	"Cod. Tran + Tipo + Ope Dest.",;  		        // Descricao ingles
				"S",;										// PROPRI
				"",;										// F3
				"",;										// NICK NAME
				"S"})										// SHOW PESQ  
	

aAdd(aSIX, {	"B0T",;										// INDICE
				"1",;										// ORDEM
				"B0T_FILIAL+B0T_NUMSEQ+B0T_TIPTRA+B0T_OPESOL+B0T_IDENT+B0T_VARIAV",;// CHAVE
				"Cod. Tran + Tipo + Ope. Solic. + Ident. + Variav.",;			// Descricao 
				"Cod. Tran + Tipo + Ope. Solic. + Ident. + Variav.",;	      	// Descricao Espanhol
				"Cod. Tran + Tipo + Ope. Solic. + Ident. + Variav.",;		    // Descricao ingles
				"S",;										// PROPRI
				"",;										// F3
				"",;										// NICK NAME
				"S"})										// SHOW PESQ   
	
aAdd(aSIX, {	"B0T",;										// INDICE
				"2",;										// ORDEM
				"B0T_FILIAL+B0T_NUMSEQ+B0T_TIPTRA+B0T_OPEDES+B0T_IDENT+B0T_VARIAV",;// CHAVE
		     	"Cod. Tran+ Tipo + Ope. Dest. + Ident. + Variav.",;	// Descricao 
				"Cod. Tran + Tipo + Ope. Dest. + Ident. + Variav.",;	      	// Descricao Espanhol
				"Cod. Tran + Tipo + Ope. Dest. + Ident. + Variav.",;		    // Descricao ingles
				"S",;										// PROPRI
				"",;										// F3
				"",;										// NICK NAME
				"S"})										// SHOW PESQ


aAdd(aSIX, {	"B0U",;										// INDICE
				"1",;										// ORDEM
				"B0U_FILIAL+B0U_OPESOL+B0U_NUMSEQ+B0U_MATRIC",;// CHAVE
				"Ope. Solic + Senha. + Matric.",;			// Descricao 
			    "Ope. Solic + Senha. + Matric.",;	      	// Descricao Espanhol
				"Ope. Solic + Senha. + Matric.",;		    // Descricao ingles
				"S",;										// PROPRI
				"",;										// F3
				"",;										// NICK NAME
				"S"})										// SHOW PESQ 
				

aAdd(aSIX, {	"B0U",;										// INDICE
				"2",;										// ORDEM
				"B0U_FILIAL+B0U_NOMUSR",; 					// CHAVE
				"Nome UsuÁrio",;		   			   		// Descricao 
			    "Nome UsuÁrio",;	       		  			// Descricao Espanhol
				"Nome UsuÁrio",;		   				    // Descricao ingles
				"S",;										// PROPRI
				"",;										// F3
				"",;										// NICK NAME
				"S"})										// SHOW PESQ      
				

aAdd(aSIX, {	"B0V",;										// INDICE
				"1",;										// ORDEM
				"B0V_FILIAL+B0V_OPESOL+B0V_NUMSEQ+B0V_SEQUEN",;// CHAVE
				"Ope. Solic. + Cod. Trans. + Sequencial",;	// Descricao 
			    "Ope. Solic. + Cod. Trans. + Sequencial",;	// Descricao Espanhol
				"Ope. Solic. + Cod. Trans. + Sequencial",;  // Descricao ingles
				"S",;										// PROPRI
				"",;										// F3
				"",;										// NICK NAME
				"S"})										// SHOW PESQ
				
				
aAdd(aSIX, {	"B0V",;										// INDICE
				"2",;										// ORDEM
				"B0V_FILIAL+B0V_OPESOL+B0V_NUMSEQ+B0V_CODPAD+B0V_CODPRO",; 	// CHAVE
				"Ope. Solic. + Cod. Trans. + Tabela + Procedimento",;	// Descricao 
			    "Ope. Solic. + Cod. Trans. + Tabela + Procedimento",;	       		  			// Descricao Espanhol
				"Ope. Solic. + Cod. Trans. + Tabela + Procedimento",;		   				    // Descricao ingles
				"S",;										// PROPRI
				"",;										// F3
				"",;										// NICK NAME
				"S"})										// SHOW PESQ
				

aAdd(aSIX, {	"B0Z",;								// INDICE
				"1",;								// ORDEM
				"B0Z_FILIAL+B0Z_ANO+B0Z_MES",;		// CHAVE
				"Ano + Mês",;	 					// Descricao 
				"Ano + Mês",;		   				// Descricao Espanhol
				"Ano + Mês",;						// Descricao ingles
				"S",;								// PROPRI
				"",;								// F3
				"",;								// NICK NAME
				"S"})								// SHOW PESQ        

aAdd(aSIX, {	"BEA",;								// INDICE
				"L",;								// ORDEM
				"BEA_FILIAL+BEA_PREFIX+BEA_NUMTIT+BEA_PARCEL+BEA_TIPTIT",;  // CHAVE
				"Prefixo + Título + Parcela + Tip Título",;	 	    		// Descricao 
				"Prefixo + Título + Parcela + Tip Título",;					// Descricao Espanhol
				"Prefixo + Título + Parcela + Tip Título",;	    			// Descricao ingles
				"S",;								// PROPRI
				"",;								// F3
				"",;								// NICK NAME
				"S"})								// SHOW PESQ 
				
aAdd(aSIX, {	"BEA",;								// INDICE
				"M",;								// ORDEM
				"BEA_FILIAL+BEA_NRTROL",;		    // CHAVE
				"Núm Transação",;	 	    		// Descricao 
				"Núm Transação",;					// Descricao Espanhol
				"Núm Transação",;	    			// Descricao ingles
				"S",;								// PROPRI
				"",;								// F3
				"",;								// NICK NAME
				"S"})								// SHOW PESQ 
			
ProcRegua(Len(aSIX))
                       
dbSelectArea("SIX")
SIX->(DbSetOrder(1))

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !MsSeek(aSIX[i,1]+aSIX[i,2])
			RecLock("SIX",.T.)
		//	lDelInd := .F.
		Else
			RecLock("SIX",.F.)
		//	lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		EndIf
		
		If PadR(Upper(AllTrim(CHAVE)),160) != PadR(Upper(AllTrim(aSIX[i,3])),160)
			aAdd(aArqUpd,aSIX[i,1])
			lSix := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias += IIf(Empty(cAlias),"","/") + aSIX[i,1]
			EndIf
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			cTexto  += ("Índice " + aSix[i][2] + ": " + aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10))
			//If lDelInd
				TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			//Endif	
		EndIf
		IncProc("Atualizando índices...")
		ProcessMessage()
	EndIf
Next i

If lSix
	cTexto := 'Índices criados/alterados para as seguintes tabelas: '+cAlias+CHR(13)+CHR(10)
EndIf

cAlias := ""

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




