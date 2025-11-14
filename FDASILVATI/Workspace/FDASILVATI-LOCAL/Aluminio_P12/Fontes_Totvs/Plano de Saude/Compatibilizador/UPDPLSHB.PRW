#Include "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLSHB  ³ Autor ³ Microsiga		     ³ Data ³ 24/03/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ 	                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPLS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDPLSHB()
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
Private cFNC      := "TUWBQW"
Private cRef      := "PTU A500/550/560 - Versão 7.0  "
Private cRef1     := ""
Private cAlias    := ""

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
Local cAlias         := ""   
Local cOrdem         := ""  
Local nTitSize       := 9     
Local nParcSize      := 1
Local aEstrut := { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL",;
                   "X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,"X3_DESCRIC","X3_DESCSPA","X3_DESCENG",;
                   "X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
                   "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,;
                   "X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG",;
                   "X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME",;
                   "X3_IDXSRV","X3_ORTOGRA" ,"X3_IDXFLD"}     
                                                                           

DbSelectArea("SXG")
SXG->(DbSetOrder(1)) 
If SXG->(DbSeek("011")) 
	nParcSize  := SXG->XG_SIZE
EndIf

If SXG->(DbSeek("018")) 
	nTitSize  := SXG->XG_SIZE
EndIf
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
//³ Ajusta Folder B00                                                          |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
If SX3->(MsSeek("B00"))    
	While SX3->X3_ARQUIVO == "B00"
		If Alltrim(SX3->X3_CAMPO) $ "B00_COD/B00_CONTAT/B00_DTPROT/B00_HRPROT/B00_TPENVI/B00_STATUS/B00_EMAILD/B00_QTDGER/B00_DTENCE/B00_HRENCE" .And. SX3->X3_FOLDER <> "1"
			SX3->(RecLock("SX3",.F.))
			SX3->X3_FOLDER 	:= "1"
			SX3->( MsUnlock() )    
		EndIf   
		
		If Alltrim(SX3->X3_CAMPO) $ "B00_NUMGUI/B00_DTATEN/B00_HRATEN/B00_OBSERV/B00_ALIGUI/B00_INTERC/B00_STATE " .And. SX3->X3_FOLDER <> "2"
			SX3->(RecLock("SX3",.F.))
			SX3->X3_FOLDER 	:= "2"
			SX3->( MsUnlock() )    
		EndIf   
		
		SX3->(DbSkip())
	EndDo
Endif

SX3->(DbSetOrder(1))
SX3->(MsSeek("BRJ"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BRJ"     

	cOrdem := Soma1(SX3->X3_ORDEM,2)
	AADD(aSX3,{"BRJ",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"BRJ_ARQPAR",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			1,;								// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Tp.Arq.Parc",; 				// X3_TITULO
			"Tp.Arq.Parc",; 				// X3_TITSPA
			"Tp.Arq.Parc",; 				// X3_TITENG
			"Tipo Arquivo Parcial",; 		// X3_DESCRIC
			"Tipo Arquivo Parcial",; 		// X3_DESCSPA
			"Tipo Arquivo Parcial",; 		// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"Vazio() .Or. Pertence('12')",;	// X3_VALID
			cUsado,; 						// X3_USADO			
			'',;							// X3_RELACAO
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
			"1=Parcial 1;2=Parcial 2",; 	// X3_CBOX
			"1=Parcial 1;2=Parcial 2",; 	// X3_CBOXSPA
			"1=Parcial 1;2=Parcial 2",; 	// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Último arquivo parcial importado."}})	// HELP   
			
	cTexto += 'Foi incluído o campo "BRJ_ARQPAR" com sucesso' + CHR(13) + CHR(10)     
	

	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{	"BRJ",;							// Arquivo
			cOrdem,;							// Ordem
			"BRJ_FP2PRE",;						// Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Pref. Titulo",;			     	// Titulo
			" ",;    				   			// Titulo SPA
			"",;    			  				// Titulo ENG
			"Prefixo Titulo",;	   				// Descricao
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
			"N",;                         	    // X3_IDXSRV
			"N",;                         	    // X3_ORTOGRA 
			"N",;                         	    // X3_IDXFLD     
			{"Prefixo do título Parcial 2."}})   	// HELP 
		    cTexto += 'Foi incluído o campo "BRJ_FP2PRE" com sucesso' + CHR(13) + CHR(10)    

	
	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{	"BRJ",;							// Arquivo
			cOrdem,;							// Ordem
			"BRJ_FP2TIT",;						// Campo
			"C",;								// Tipo
			 nTitSize,;							// Tamanho
			 0,;								// Decimal
			"Num Titulo",;				     	// Titulo
			"",;    							// Titulo SPA
			"",;    				   			// Titulo ENG
			"Numero Titulo",;				 	// Descricao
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
			"N",;                           	// X3_IDXSRV
			"N",;                          		 // X3_ORTOGRA 
			"N",;                           	// X3_IDXFLD     
			{"Número do título Parcial 2."}})   	// HELP 
	    	cTexto += 'Foi incluído o campo "BRJ_FP2TIT" com sucesso' + CHR(13) + CHR(10)      
	    	
	
	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{	"BRJ",;							// Arquivo
			cOrdem,;							// Ordem
			"BRJ_FP2PAR",;						// Campo
			"C",;								// Tipo
			 nParcSize,;						// Tamanho
			 0,;								// Decimal
			"Parc Titulo",;			    	 	// Titulo
			"",;    							// Titulo SPA
			"",;    				   			// Titulo ENG
			"Parcela Titulo",;	 				// Descricao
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
			"N",;                           	// X3_IDXSRV
			"N",;                           	// X3_ORTOGRA 
			"N",;                          		 // X3_IDXFLD
			{"Parcela do título Parcial 2."}})   	// HELP 
	    	cTexto += 'Foi incluído o campo "BRJ_FP2PAR" com sucesso' + CHR(13) + CHR(10)   	   
	    	
	
	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{	"BRJ",;							// Arquivo
			cOrdem,;							// Ordem
			"BRJ_FP2TIP",;						// Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Tipo Titulo",;				     	// Titulo
			"",;    							// Titulo SPA
			"",;    				   			// Titulo ENG
			"Tipo do Titulo",;	   				// Descricao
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
			"N",;                         	    // X3_IDXSRV
			"N",;                           	// X3_ORTOGRA 
			"N",;                           	// X3_IDXFLD
			{"Tipo do título parcial 2."}})   	// HELP 
	    	cTexto += 'Foi incluído o campo "BRJ_FP2TIP" com sucesso' + CHR(13) + CHR(10) 
    

  	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{	"BRJ",;							// Arquivo
			cOrdem,;							// Ordem
			"BRJ_NP2PRE",;						// Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Pref. Titulo",;			     	// Titulo
			" ",;    				   			// Titulo SPA
			"",;    			  				// Titulo ENG
			"Prefixo Titulo",;	   				// Descricao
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
			"N",;                        	  	 // X3_IDXSRV
			"N",;                         	 	 // X3_ORTOGRA 
			"N",;                          		 // X3_IDXFLD
			{"Prefixo do título parcial 2."}})   	// HELP 
		    cTexto += 'Foi incluído o campo "BRJ_NP2PRE" com sucesso' + CHR(13) + CHR(10)    

	
	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{	"BRJ",;							// Arquivo
			cOrdem,;							// Ordem
			"BRJ_NP2TIT",;						// Campo
			"C",;								// Tipo
			 nTitSize,;							// Tamanho
			 0,;								// Decimal
			"Num Titulo",;				     	// Titulo
			"",;    							// Titulo SPA
			"",;    				   			// Titulo ENG
			"Numero Titulo",;				 	// Descricao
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
			"N",;                         	  // X3_IDXSRV
			"N",;                         	  // X3_ORTOGRA 
			"N",;                         	  // X3_IDXFLD
			{"Número do título parcial 2."}})   	// HELP 
	    	cTexto += 'Foi incluído o campo "BRJ_NP2TIT" com sucesso' + CHR(13) + CHR(10)      
	    	
	
	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{	"BRJ",;							// Arquivo
			cOrdem,;							// Ordem
			"BRJ_NP2PAR",;						// Campo
			"C",;								// Tipo
			 nParcSize,;						// Tamanho
			 0,;								// Decimal
			"Parc Titulo",;			    	 	// Titulo
			"",;    							// Titulo SPA
			"",;    				   			// Titulo ENG
			"Parcela Titulo",;	 				// Descricao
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
			"N",;                         		  // X3_IDXSRV
			"N",;                         		  // X3_ORTOGRA 
			"N",;                         		  // X3_IDXFLD
			{"Parcela do título parcial 2."}})   	// HELP 
	    	cTexto += 'Foi incluído o campo "BRJ_NP2PAR" com sucesso' + CHR(13) + CHR(10)   	   
	    	
	
	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{	"BRJ",;							// Arquivo
			cOrdem,;							// Ordem
			"BRJ_NP2TIP",;						// Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Tipo Titulo",;				     	// Titulo
			"",;    							// Titulo SPA
			"",;    				   			// Titulo ENG
			"Tipo do Titulo",;	   				// Descricao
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
			"N",;                          		// X3_IDXSRV
			"N",;                          		// X3_ORTOGRA 
			"N",;                          		// X3_IDXFLD
			{"Tipo do título parcial 2."}})   	// HELP 
	    	cTexto += 'Foi incluído o campo "BRJ_NP2TIP" com sucesso' + CHR(13) + CHR(10) 
EndIf 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos BTO							                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(MsSeek("BTO"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BTO"    

	cOrdem := Soma1(SX3->X3_ORDEM,2)
	AADD(aSX3,{"BTO",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"BTO_ARQPAR",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			1,;								// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Tp.Arq.Parc",; 				// X3_TITULO
			"Tp.Arq.Parc",; 				// X3_TITSPA
			"Tp.Arq.Parc",; 				// X3_TITENG
			"Tipo Arquivo Parcial",; 		// X3_DESCRIC
			"Tipo Arquivo Parcial",; 		// X3_DESCSPA
			"Tipo Arquivo Parcial",; 		// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"Vazio() .Or. Pertence('12')",;	// X3_VALID
			cUsado,; 						// X3_USADO			
			'',;							// X3_RELACAO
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
			"1=Parcial 1;2=Parcial 2",; 	// X3_CBOX
			"1=Parcial 1;2=Parcial 2",; 	// X3_CBOXSPA
			"1=Parcial 1;2=Parcial 2",; 	// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Último arquivo parcial importado."}})	// HELP   
			
	cTexto += 'Foi incluído o campo "BTO_ARQPAR" com sucesso' + CHR(13) + CHR(10)    
	

	cOrdem := Soma1(cOrdem)	 
    aAdd(aSX3,{	"BTO",;							// Arquivo
			cOrdem,;							// Ordem
			"BTO_SLDGP2",;						// Campo
			"N",;								// Tipo
			 16,;								// Tamanho
			 2,;								// Decimal
			"Sld.Glo.Par2",;			     	// Título
			"Sld.Glo.Par2",; 		   			// Título SPA
			"Sld.Glo.Par2",; 					// Título ENG
			"Saldo Glosa Parcial 2",;			// Descricao
			"Saldo Glosa Parcial 2",; 			// Descricao SPA
			"Saldo Glosa Parcial 2",;			// Descricao ENG
			"@E 9,999,999,999,999.99",;	    	// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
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
			"N",;                          		// X3_IDXSRV
			"N",;                          		// X3_ORTOGRA 
			"N",;                          		// X3_IDXFLD
			{"Saldo de Glosa Parcial 2."}})   	// HELP         

		    cTexto += 'Foi incluído o campo "BTO_SLDGP2" com sucesso' + CHR(13) + CHR(10)          
		    
		    
    cOrdem := Soma1(cOrdem)	 
    aAdd(aSX3,{	"BTO",;							// Arquivo
			cOrdem,;							// Ordem
			"BTO_GP2PRE",;						// Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Pre.Tit.Par2",;			    	// Título
			"Pre.Tit.Par2",;    	   	  		// Título SPA
			"Pre.Tit.Par2",;      				// Título ENG
			"Pref.Titulo Glosa Parcial 2",;    	// Descricao
			"Pref.Titulo Glosa Parcial 2",;   	// Descricao SPA
			"Pref.Titulo Glosa Parcial 2",;		// Descricao ENG
			"@!",;				  				// Picture           			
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
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME  
			"N",;                          		// X3_IDXSRV
			"N",;                          		// X3_ORTOGRA 
			"N",;                          		// X3_IDXFLD
			{"Prefixo Título Glosa Parcial 2"}})   	// HELP 
		    cTexto += 'Foi incluído o campo "BTO_GP2PRE" com sucesso' + CHR(13) + CHR(10)    
               


	cOrdem := Soma1(SX3->X3_ORDEM)
	aAdd(aSX3,{	"BTO",;							// Arquivo
			cOrdem,;							// Ordem
			"BTO_GP2TIT",;						// Campo
			"C",;								// Tipo
			 nTitSize,;							// Tamanho
			 0,;								// Decimal
			"Num.Tít.P2",;				   	// Título
			"Num.Tít.P2",;    				// Título SPA
			"Num.Tít.P2",;    				// Título ENG
			"Num.Título Glosa Parcial 2",; 	// Descricao
			"Num.Título Glosa Parcial 2",;  	// Descricao SPA
			"Num.Título Glosa Parcial 2",;	// Descricao ENG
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
			"018",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME  
			"N",;                          		// X3_IDXSRV
			"N",;                          		// X3_ORTOGRA 
			"N",;                          		// X3_IDXFLD
			{"Número Título Glosa Parcial 2"}})   	// HELP 
	    	cTexto += 'Foi incluído o campo "BTO_GP2TIT" com sucesso' + CHR(13) + CHR(10)      
	    	


	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{	"BTO",;							// Arquivo
			cOrdem,;							// Ordem
			"BTO_GP2PAR",;						// Campo
			"C",;								// Tipo
			 nParcSize,;						// Tamanho
			 0,;								// Decimal
			"Par.Tít.Par2",;				   	// Título
			"Par.Tít.Par2",;  					// Título SPA
			"Par.Tít.Par2",;	    	  		// Título ENG
			"Parc.Título Glosa Parcial 2",; 	// Descricao
			"Parc.Título Glosa Parcial 2",;  	// Descricao SPA
			"Parc.Título Glosa Parcial 2",;		// Descricao ENG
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
			"011",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME 
			"N",;                          		// X3_IDXSRV
			"N",;                          		// X3_ORTOGRA 
			"N",;                          		// X3_IDXFLD
			{"Parcela Título Glosa Parcial 2"}})   	// HELP 
	    	cTexto += 'Foi incluído o campo "BTO_GP2PAR" com sucesso' + CHR(13) + CHR(10)   	   
	    	
	
	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{	"BTO",;							// Arquivo
			cOrdem,;							// Ordem
			"BTO_GP2TIP",;						// Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Tip.Tít.Par2",;			     	// Título
			"Tip.Tít.Par2",;    				// Título SPA
			"Tip.Tít.Par2",;    				// Título ENG
			"Tipo Título Glosa Parc/Fecham",;	// Descricao
			"Tipo Título Glosa Parc/Fecham",;  	// Descricao SPA
			"Tipo Título Glosa Parc/Fecham",;	// Descricao ENG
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
			"N",;                          		// X3_IDXSRV
			"N",;                          		// X3_ORTOGRA 
			"N",;                          		// X3_IDXFLD
			{"Tipo Título Glosa Parcial 2"}})   	// HELP 
	    	cTexto += 'Foi incluído o campo "BTO_GP2TIP" com sucesso' + CHR(13) + CHR(10) 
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

