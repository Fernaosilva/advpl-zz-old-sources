#Include "PROTHEUS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} UPDPLSZD
Atualiza dicionario de dados para PTU A400/450 Versao 7.0

@author  PLS TEAM
@version P11
@since   01.06.16
/*/
//------------------------------------------------------------------- 
User Function UPDPLSZD()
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
Private cFNC      := "TUWAEA"
Private cRef      := "PTU A400/A450 Versão 7.0  "
Private cRef1     := ""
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


//-------------------------------------------------------------------
/*/{Protheus.doc} PLSProc
Funcao de processamento da gravacao dos arquivos 

@author  PLS TEAM
@version P11
@since   01.06.16
/*/
//------------------------------------------------------------------- 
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


//-------------------------------------------------------------------
/*/{Protheus.doc} PlsAtuSX3
Atualiza SX3  

@author  PLS TEAM
@version P11
@since   01.06.16
/*/
//------------------------------------------------------------------- 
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
 
SX3->(DbSetOrder(2))

If SX3->(MsSeek("BBF_CDATU2")) .And. Alltrim(SX3->X3_USADO) <> Alltrim(cUsFil)
	SX3->(RecLock("SX3",.F.))
	SX3->X3_USADO := cUsFil 
	SX3->( MsUnlock() )    
	cTexto += 'Alterado o campo "BBF_CDATU2" com sucesso' + CHR(13) + CHR(10) 
EndIf

If SX3->(MsSeek("BB8_EMAIL"))
	AADD(aSX3,{"BB8",; 						// X3_ARQUIVO
			nil,; 					  		// X3_ORDEM
			"BB8_EMAIL",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			80,;						  	// X3_TAMANHO
			0,;								// X3_DECIMAL
			nil ,; 	  						// X3_TITULO
			nil,; 	  		 				// X3_TITSPA
			nil,; 	   	  					// X3_TITENG
			nil,; 							// X3_DESCRIC
			nil,; 							// X3_DESCSPA
			nil,;							// X3_DESCENG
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
			nil,;							// X3_CBOX
			nil,;							// X3_CBOXSPA
			nil,;							// X3_CBOXENG
			nil,;							// X3_PICTVAR
			nil,; 							// X3_WHEN
			nil,; 							// X3_INIBRW
			nil,;							// X3_GRPSXG
			nil,;							// X3_FOLDER
			nil,;                        	// PYME    
			nil,;                           // X3_IDXSRV
			nil,;                           // X3_ORTOGRA 
			nil,;                           // X3_IDXFLD     
			{"Informe o email para contato do Local",;
			  "da Rede de Atendimento."}})	// HELP 
	cTexto += 'Foi alterado o campo "BB8_EMAIL" com sucesso' + CHR(13) + CHR(10) 
EndIf
    
SX3->(DbSetOrder(2))
If SX3->(MsSeek("BB8_WEB"))
	AADD(aSX3,{"BB8",; 						// X3_ARQUIVO
			nil,; 					  		// X3_ORDEM
			"BB8_WEB",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			80,;						  	// X3_TAMANHO
			0,;								// X3_DECIMAL
			nil ,; 	  						// X3_TITULO
			nil,; 	  		 				// X3_TITSPA
			nil,; 	   	  					// X3_TITENG
			nil,; 							// X3_DESCRIC
			nil,; 							// X3_DESCSPA
			nil,;							// X3_DESCENG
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
			nil,;							// X3_CBOX
			nil,;							// X3_CBOXSPA
			nil,;							// X3_CBOXENG
			nil,;							// X3_PICTVAR
			nil,; 							// X3_WHEN
			nil,; 							// X3_INIBRW
			nil,;							// X3_GRPSXG
			nil,;							// X3_FOLDER
			nil,;                        	// PYME    
			nil,;                           // X3_IDXSRV
			nil,;                           // X3_ORTOGRA 
			nil,;                           // X3_IDXFLD     
			{"Informe a pagina Web do Local de ",;
		     "Atendimento."}})	// HELP 
		cTexto += 'Foi alterado o campo "BB8_WEB" com sucesso' + CHR(13) + CHR(10) 
EndIf

SX3->(DbSetOrder(1))
SX3->(MsSeek("BB8"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BB8"     

	cOrdem := Soma1(SX3->X3_ORDEM,2)
	AADD(aSX3,{"BB8",; 						// X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"BB8_EMASEC",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			80,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"E-mail Sec.",; 				// X3_TITULO
			"E-mail Sec.",; 				// X3_TITSPA
			"E-mail Sec.",; 				// X3_TITENG
			"E-mail Secundário",; 			// X3_DESCRIC
			"E-mail Secundário",; 			// X3_DESCSPA
			"E-mail Secundário",; 			// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			'',;							// X3_RELACAO
			"",;							// X3_F3
			nNivel,; 						// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"S",; 							// X3_BROWSE
			"A",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",;							// X3_CBOX
			"",; 							// X3_CBOXSPA
			"",; 							// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"1",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Informe o email secundário para ",;
			  "contato do Local da Rede de Atendimento."}})	// HELP 
	cTexto += 'Foi incluído o campo "BB8_EMASEC" com sucesso' + CHR(13) + CHR(10)  
EndIf	
    

SX3->(MsSeek("BLJ"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BLJ"     

	cOrdem := Soma1(SX3->X3_ORDEM,2)
	AADD(aSX3,{"BLJ",; 						// X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"BLJ_INDEDI",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			1,;						   		// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Espec/Atuac",; 				// X3_TITULO
			"Espec/Atuac",; 				// X3_TITSPA
			"Espec/Atuac",; 				// X3_TITENG
			"Especialidade/Atuação EDI",; 	// X3_DESCRIC
			"Especialidade/Atuação EDI",; 	// X3_DESCSPA
			"Especialidade/Atuação EDI",; 	// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"Vazio() .Or. (Pertence('1234') .And. PLVLDBJLPT())",;// X3_VALID
			cUsado,; 						// X3_USADO			
			'',;							// X3_RELACAO
			"",;							// X3_F3
			nNivel,; 						// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"S",; 							// X3_BROWSE
			"A",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"1=Especialidade 1;2=Especialidade 2;3=Área Atuação 1;4=Área Atuação 2",;	// X3_CBOX
			"1=Especialidade 1;2=Especialidade 2;3=Área Atuação 1;4=Área Atuação 2",; 	// X3_CBOXSPA
			"1=Especialidade 1;2=Especialidade 2;3=Área Atuação 1;4=Área Atuação 2",; 	// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"1",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Informe em qual nível a residência",;
			  "médica se refere."}})	// HELP 
	cTexto += 'Foi incluído o campo "BLJ_INDEDI" com sucesso' + CHR(13) + CHR(10)  
EndIf	


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos B3Z                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOrdem := "01"
aAdd(aSX3,{	"B3Z",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B3Z_FILIAL",;					    // Campo
			"C",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Filial",;		         			// Titulo
			"Filial",; 							// Titulo SPA
			"Filial",; 							// Titulo ENG
			"Filial",;	    					// Descricao
			"Filial",;						    // Descricao SPA
			"Filial",;		 	    			// Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsFil,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivFil,;		 				   	// Nivel
	   		cResFil,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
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
			{"Filial do sistema."}})	// HELP 
    cTexto += 'Foi incluído o campo "B3Z_FILIAL" com sucesso' + CHR(13) + CHR(10)   
           

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B3Z",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B3Z_CODIGO",;					  	  // Campo
			"C",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Cód. Plano",;			    	  	// Titulo
			"Cód. Plano",; 				 		// Titulo SPA
			"Cód. Plano",;	 			 		// Titulo ENG
			"Código do Plano",;	 		 		// Descricao
			"Código do Plano",;			  		// Descricao SPA
			"Código do Plano",; 			    // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsFil,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivFil,;		 				   	// Nivel
	   		cResFil,;	   	 					// Reserv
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
			{"Código da Operadora/Produto."}})			// HELP 
    cTexto += 'Foi incluído o campo "B3Z_CODIGO" com sucesso' + CHR(13) + CHR(10)   
    
 
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B3Z",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B3Z_VERSAO",;					  	  // Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Versão",;			    	  		// Titulo
			"Versão",; 				 			// Titulo SPA
			"Versão",;	 			 			// Titulo ENG
			"Versão",;	 		 				// Descricao
			"Versão",;					  		// Descricao SPA
			"Versão",;			 			    // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
 			cUsFil,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivFil,;		 				   	// Nivel
	   		cResFil,;	   	 					// Reserv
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
			{"Versão do produto."}})			// HELP 
    cTexto += 'Foi incluído o campo "B3Z_VERSAO" com sucesso' + CHR(13) + CHR(10)   


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B3Z",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B3Z_CODRDA",;			  	  	    // Campo
			"C",;								// Tipo
			 6,;								// Tamanho
			 0,;								// Decimal
			"Cód. Rda",;		    	  		// Titulo
			"Cód. Rda",; 			 			// Titulo SPA
			"Cód. Rda",;			 			// Titulo ENG
			"Código Rda",;		 				// Descricao
			"Código Rda",;				  		// Descricao SPA
			"Código Rda",;			 		    // Descricao ENG
			"@!",;        						// Picture           			
			'BAU->(ExistCpo("BAU",M->B3Z_CODRDA,1)) .And. PL800RdaPT()',;	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"BAUPLS",;    				  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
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
			{"Código da Rede de Atendimento."}})			// HELP 
    cTexto += 'Foi incluído o campo "B3Z_CODRDA" com sucesso' + CHR(13) + CHR(10) 
                    
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B3Z",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B3Z_NOMRDA",;			  	  	    // Campo
			"C",;								// Tipo
			 40,;								// Tamanho
			 0,;								// Decimal
			"Nome Rda",;		    	  		// Titulo
			"Nome Rda",; 			 			// Titulo SPA
			"Nome Rda",;			 			// Titulo ENG
			"Nome Rede de Atendimento",;		// Descricao
			"Nome Rede de Atendimento",;		// Descricao SPA
			"Nome Rede de Atendimento",;	    // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			'',;								// Relacao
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
			{"Descrição da Rede de Atendimento."}})			// HELP 
    cTexto += 'Foi incluído o campo "B3Z_NOMRDA" com sucesso' + CHR(13) + CHR(10)       
   
 
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B3Z",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B3Z_INDEXC",;			  	  	    // Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Indic.Exc.",;		    	  		// Titulo
			"Indic.Exc.",; 			 			// Titulo SPA
			"Indic.Exc.",;			 			// Titulo ENG
			"Indicador Exceção",;	  			// Descricao
			"Indicador Exceção",;	  			// Descricao SPA
	 		"Indicador Exceção",;	   			 // Descricao ENG
			"@!",;        						// Picture           			
			"Vazio() .Or. Pertence('12')",; 	// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"€",;								// Obrigat
			"",;								// VldUser
			"1=Inclusão;2=Exclusão",;			// CBox
			"1=Inclusão;2=Exclusão",;			// CBox SPA
			"1=Inclusão;2=Exclusão",;			// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Indicador de exceção."}})			// HELP 
    cTexto += 'Foi incluído o campo "B3Z_INDEXC" com sucesso' + CHR(13) + CHR(10)       
   
                              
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

//-------------------------------------------------------------------
/*/{Protheus.doc} MyOpenSM0Ex 
Efetua a abertura do SM0 exclusivo

@author  PLS TEAM
@version P11
@since   01.06.16
/*/
//------------------------------------------------------------------- 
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
 

//-------------------------------------------------------------------
/*/{Protheus.doc} UpdEmp 
Trata Empresa. Verifica as Empresas para Atualizar

@author  PLS TEAM
@version P11
@since   01.06.16
/*/
//------------------------------------------------------------------- 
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


//-------------------------------------------------------------------
/*/{Protheus.doc} GeraSX2 
Funcao generica para copia de dicionarios

@author  PLS TEAM
@version P11
@since   01.06.16
/*/
//-------------------------------------------------------------------   
Static Function GeraSX2()
LOCAL cPath	 := ''		
LOCAL aSX2	 := {}
LOCAL aEstrut:= {}
LOCAL I		 := 0
LOCAL J		 := 0
LOCAL lSX2	 := .F.
LOCAL cAlias := ''
LOCAL cTexto := ""  

aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"  , "X2_NOMESPA", "X2_NOMEENG", ;
            "X2_DELET"  , "X2_MODO"   , "X2_TTS"    , "X2_ROTINA", "X2_PYME"   , "X2_UNICO"  , ;
            "X2_MODOEMP", "X2_MODOUN" , "X2_MODULO" }

dbSelectArea("SX2")

SX2->(dbGoTop())
cPath := SX2->X2_PATH
cEmpr := Substr(SX2->X2_ARQUIVO,4)


aAdd( aSX2,{	'B3Z',; //X2_CHAVE
				cPath,; //X2_PATH
				'B3Z'+cEmpr,; //X2_ARQUIVO
				'Excecoes Rda x Rede Interc.',; //X2_NOME
				'Excecoes Rda x Rede Interc.',; //X2_NOMESPA
				'Excecoes Rda x Rede Interc.',; //X2_NOMEENG
				NIL,; //X2_DELET
				'C',; //X2_MODO
				NIL,; //X2_TTS
				NIL,; //X2_ROTINA
				'N',; //X2_PYME
				'B3Z_FILIAL+B3Z_CODIGO+B3Z_VERSAO+B3Z_CODRDA',; //X2_UNICO       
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
	cTexto += "As seguintes tabelas foram criadas/alteradas no SX2 : "+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10)
endIf

Return (cTexto)      

//-------------------------------------------------------------------
/*/{Protheus.doc} GeraSIX 
Funcao generica para copia de dicionarios

@author  PLS TEAM
@version P11
@since   01.06.16
/*/
//-------------------------------------------------------------------   
Static Function GeraSIX()
Local aArea 		:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

aRegs  := {}
AADD(aRegs,{"B3Z","1",'B3Z_FILIAL+B3Z_CODIGO+B3Z_VERSAO+B3Z_CODRDA',"Produto+Versao+Cód.RDA","Produto+Versao+Cód.RDA","Produto+Versao+Cód.RDA","U"," ","          ","S"})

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
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ PLSAtuSX7 º Autor ³ TOTVS Protheus     º Data ³ 31/05/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX7 - Gatilhos  	  ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDPLSGHI										          ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX7()
Local aEstrut   := {}
Local aSX7      := {}
Local cTexto	:= ""
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX7->X7_CAMPO )

aEstrut := { "X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK", "X7_ALIAS", "X7_ORDEM"  , "X7_CHAVE", "X7_PROPRI", "X7_CONDIC" }

aAdd( aSX7, {'B3Z_CODRDA','001','BAU->BAU_NOME','B3Z_NOMRDA','P','S','BAU',1,'xFilial("BAU") + M->B3Z_CODRDA','S',''} )   

dbSelectArea( "SX7" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX7 )

	If !SX7->( dbSeek( PadR( aSX7[nI][1], nTamSeek ) + aSX7[nI][2] ) )

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + "/"
			cTexto += "Foi incluído o gatilho: " + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF//Foi incluído o gatilho 
		EndIf

		RecLock( "SX7", .T. )
	Else

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + "/"
			cTexto += "Foi alterado o gatilho: " + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF//Foi alterado o gatilho
		EndIf

		RecLock( "SX7", .F. )
	EndIf

	For nJ := 1 To Len( aSX7[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSX7[nI][nJ] )
		EndIf
	Next nJ

	dbCommit()
	MsUnLock()

Next nI

If Empty(cTexto)
	cTexto := "Não houve alterações no dicionário de gatilhos..." + CRLF//"Não houve alterações no dicionário de gatilhos..."
Endif

Return (cTexto)
