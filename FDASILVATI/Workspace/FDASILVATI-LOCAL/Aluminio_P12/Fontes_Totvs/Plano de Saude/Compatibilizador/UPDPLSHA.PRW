#Include "PROTHEUS.CH"
#Include "UPDGHPAD.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} UPDPLSHA
Funcao de processamento da gravacao dos arquivos
@author Lucas Nonato
@since 11/05/2016
@version P11
/*/
//-------------------------------------------------------------------
User Function UPDPLSHA()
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
Private cFNC      := "TUWBX0" 
Private cRef      := "Implementação do PTU A1200 Layout 7.0"
Private cRef1     := ""
Private cAlias    := ''

Set Delete On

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
//-------------------------------------------------------------------
/*/{Protheus.doc} PLSProc
Funcao de processamento da gravacao dos arquivos
@author Lucas Nonato
@since 11/05/2016
@version P11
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
       
       cTexto += GeraSX2()
	    cTexto += Replicate("-",50)+CHR(13)+CHR(10)
        	    			
	    cTexto += PlsAtuSX3() 
	    cTexto += Replicate("-",50)+CHR(13)+CHR(10)      
	      
		cTexto += GeraSIX()
		cTexto += Replicate("-",50)+CHR(13)+CHR(10)
		
		cTexto += FSAtuSXB()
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
@author Lucas Nonato
@since 11/05/2016
@version P11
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
  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos B3T                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOrdem := "01"
aAdd(aSX3,{	"B3T",;						// Arquivo
			cOrdem,;							// Ordem
			"B3T_FILIAL",;					// Campo
			"C",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Filial",;		     	    		// Titulo
			"Filial",; 						// Titulo SPA
			"Filial",; 			 			// Titulo ENG
			"Filial",;	 	    	    		// Descricao
			"Filial",;						    // Descricao SPA
			"Filial",; 	   			 	    // Descricao ENG
			"@!",;        					// Picture           			
			"",; 								// Valid
			cUsFil,;							// Usado
			' ',;                           // Relacao
			"",;    					  		// F3
			nNivFil,;		 				   	// Nivel
	   		cResfil,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"A",;								// Propri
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
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD  
			{"Filial do sistema."}})	// HELP 
    cTexto += 'Foi incluído o campo "B3T_FILIAL" com sucesso' + CHR(13) + CHR(10)     


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B3T",;						  	// Arquivo
			cOrdem,;								// Ordem
			"B3T_CDPACO",;					    // Campo
			"C",;									// Tipo
			 16,;									// Tamanho
			 0,;									// Decimal
			"Codigo Pacote",;		     	 		// Titulo
			"Codigo Pacote",; 					// Titulo SPA
			"Codigo Pacote",; 				 	// Titulo ENG
			"Codigo Pacote Importado PTU",;	 	// Descricao
			"Codigo Pacote Importado PTU",;		// Descricao SPA
			"Codigo Pacote Importado PTU",; 	// Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			' ',;								// Relacao
			"",; 						  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"A",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"S",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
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
			{"Informe o código do pacote no Importado PTU."}})	// HELP 
    cTexto += 'Foi incluído o campo "B3T_CDPACO" com sucesso' + CHR(13) + CHR(10)

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B3T",;						  	// Arquivo
			cOrdem,;								// Ordem
			"B3T_CODIGO",;					    // Campo
			"C",;									// Tipo
			 8,;									// Tamanho
			 0,;									// Decimal
			"Codigo ",;		     	 		// Titulo
			"Codigo ",; 					// Titulo SPA
			"Codigo ",; 				 	// Titulo ENG
			"Codigo Sequencial Importado PTU",;	 	// Descricao
			"Codigo Sequencial Importado PTU",;		// Descricao SPA
			"Codigo Sequencial Importado PTU",; 	// Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			' ',;								// Relacao
			"",; 						  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"A",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"S",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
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
			{"Informe o código no Importado PTU."}})	// HELP 
    cTexto += 'Foi incluído o campo "B3T_CODIGO" com sucesso' + CHR(13) + CHR(10)
    

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B3T",;						// Arquivo
			cOrdem,;							// Ordem
			"B3T_DATA",;					// Campo
			"D",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Dt Import",;				    // Titulo
			"Dt Import",; 					// Titulo SPA
			"Dt Import",; 				 	// Titulo ENG
			"Data Importação PTU",;					// Descricao
			"Data Importação PTU",;					// Descricao SPA
			"Data Importação PTU",; 	   				// Descricao ENG
			"@!",;        					// Picture           			
			'',;								// Valid
			cUsado,;							// Usado
			'',;       // Relacao
			"",; 					  		    // F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"A",;								// Propri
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
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Indica a Data de Importação PTU"}})	// HELP 
cTexto += 'Foi incluído o campo "B3T_DATA" com sucesso' + CHR(13) + CHR(10)  

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B3T",;						// Arquivo
			cOrdem,;							// Ordem
			"B3T_ARQUIV",;					// Campo
			"C",;								// Tipo
			 60,;								// Tamanho
			 0,;								// Decimal
			"Nome Arquivo",;			     	 	// Titulo
			"Nome Arquivo",; 					// Titulo SPA
			"Nome Arquivo",; 					// Titulo ENG
			"Nome Arquivo Importado",;	 	      	// Descricao
			"Nome Arquivo Importado",;				// Descricao SPA
			"Nome Arquivo Importado",; 	   		// Descricao ENG
			"@!",;        					// Picture           			
			'',;								// Valid
			cUsado,;							// Usado
			' ',;								// Relacao
			"",; 						  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"A",;								// Propri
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
			"N",;                        	// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Nome do Arquivo Importado"}})	// HELP 
    cTexto += 'Foi incluído o campo "B3T_ARQUIV" com sucesso' + CHR(13) + CHR(10) 
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B3T",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B3T_OPEORI",;					    // Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Oper Origem",;		     	 	// Titulo
			"Oper Origem",; 					// Titulo SPA
			"Oper Origem",; 				 	// Titulo ENG
			"Operadora Origem",;	 	       		// Descricao
			"Operadora Origem",;					// Descricao SPA
			"Operadora Origem",; 	   			    // Descricao ENG
			"@!",;        						// Picture           			
			'',;// Valid
			cUsado,;							// Usado
			' ',;                                // Relacao
			"",; 					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"A",;								// Propri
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
			{"Informe o codigo da operadora origem"}})	// HELP 
    cTexto += 'Foi incluído o campo "B3T_OPEORI" com sucesso' + CHR(13) + CHR(10)

   
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B3T",;						// Arquivo
			cOrdem,;							// Ordem
			"B3T_NOMORI",;					// Campo
			"C",;								// Tipo
			 40,;								// Tamanho
			 0,;								// Decimal
			"Nm Operadora",;			     	 	// Titulo
			"Nm Operadora",; 					// Titulo SPA
			"Nm Operator",; 						// Titulo ENG
			"Nm Operadora Origem",;	 	      	 		// Descricao
			"Nm Operadora Origem",;						// Descricao SPA
			"Nm Operator",; 	   					// Descricao ENG
			"",;        				// Picture           			
			'',;								// Valid
			cUsado,;							// Usado
			'',;								// Relacao
			"",; 						  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"A",;								// Propri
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
			"N",;                        	// PYME    
			"N",;                          // X3_IDXSRV
			"N",;                          // X3_ORTOGRA 
			"N",;                          // X3_IDXFLD  
			{"Nome da Operadora Origem"}})	// HELP 
    cTexto += 'Foi incluído o campo "B3T_NOMORI" com sucesso' + CHR(13) + CHR(10)  

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B3T",;						// Arquivo
			cOrdem,;							// Ordem
			"B3T_CODPAD",;					// Campo
			"C",;								// Tipo
			 2,;								// Tamanho
			 0,;								// Decimal
			"Cd Tab Pad",;			     	 	// Titulo
			"Cd Tab Pad",; 					// Titulo SPA
			"Cd Tab Pad",; 						// Titulo ENG
			"Cod Tabela Padrao",;	 	      	 		// Descricao
			"Cod Tabela Padrao",;						// Descricao SPA
			"Cod Tabela Padrao",; 	   					// Descricao ENG
			"",;        				// Picture           			
			'',;								// Valid
			cUsado,;							// Usado
			'',;								// Relacao
			"",; 						  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"A",;								// Propri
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
			"N",;                        	// PYME    
			"N",;                          // X3_IDXSRV
			"N",;                          // X3_ORTOGRA 
			"N",;                          // X3_IDXFLD  
			{"Codigo da Tabela Padrao"}})	// HELP 
    cTexto += 'Foi incluído o campo "B3T_CODPAD" com sucesso' + CHR(13) + CHR(10)  

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B3T",;					// Arquivo
			cOrdem,;						// Ordem
			"B3T_TABPAC",;					// Campo
			"C",;								// Tipo
			 7,;								// Tamanho
			 0,;								// Decimal
			"Cd Tab Pac",;			     	 	// Titulo
			"Cd Tab Pac",; 					// Titulo SPA
			"Cd Tab Pac",; 						// Titulo ENG
			"Cod Tabela Pacote",;	 	      	 		// Descricao
			"Cod Tabela Pacote",;						// Descricao SPA
			"Cod Tabela Pacote",; 	   					// Descricao ENG
			"",;        				// Picture           			
			'',;								// Valid
			cUsado,;							// Usado
			'',;								// Relacao
			"",; 						  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"A",;								// Propri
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
			"N",;                        	// PYME    
			"N",;                          // X3_IDXSRV
			"N",;                          // X3_ORTOGRA 
			"N",;                          // X3_IDXFLD  
			{"Codigo da Tabela do Pacote"}})	// HELP 
    cTexto += 'Foi incluído o campo "B3T_TABPAC" com sucesso' + CHR(13) + CHR(10)  
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B3T",;					// Arquivo
			cOrdem,;						// Ordem
			"B3T_STATUS",;				// Campo
			"C",;							// Tipo
			 1,;							// Tamanho
			 0,;							// Decimal
			"Status",;		     	 		// Titulo
			"Status",; 					// Titulo SPA
			"Status",; 				 	// Titulo ENG
			"Status",;	 	       		// Descricao
			"Status",;						// Descricao SPA
			"Status",; 	   			    // Descricao ENG
			"@!",;        				// Picture           			
			"",; 							// Valid
			cUsFil,;						// Usado
			' ',;                       // Relacao
			"",;    					  	// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"A",;								// Propri
			"N",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"S",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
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
			{"Valor definido na rotina PLSP1200."}})	// HELP 
    cTexto += 'Foi incluído o campo "B3T_STATUS" com sucesso' + CHR(13) + CHR(10)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos BLZ                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cOrdem := '09'
aAdd(aSX3,{	"BLZ",;					// Arquivo
			cOrdem,;						// Ordem
			"BLZ_IMPORT",;				// Campo
			"C",;							// Tipo
			 1,;							// Tamanho
			 0,;							// Decimal
			"Import PTU ?",;		     	// Titulo
			"Import PTU ?",; 				// Titulo SPA
			"Import PTU ?",; 				// Titulo ENG
			"Importado PTU ?",;	 	   	// Descricao
			"Importado PTU ?",;			// Descricao SPA
			"Importado PTU ?",; 	   		// Descricao ENG
			"@!",;        				// Picture           			
			"",; 							// Valid
			cUsado,;						// Usado
			'"0"',;                       // Relacao
			"",;    					  	// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"A",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"S",;								// Obrigat
			"",;								// VldUser
			"0=Nao;1=Sim",;					// CBox
			"0=Nao;1=Sim",;					// CBox SPA
			"0=Nao;1=Sim",;					// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Identifica se o pacote foi incluido por importação PTU ou manualmente."}})	// HELP 
    cTexto += 'Foi incluído o campo "BLZ_IMPORT" com sucesso' + CHR(13) + CHR(10)

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"BLZ",;					// Arquivo
			cOrdem,;						// Ordem
			"BLZ_EXPORT",;				// Campo
			"C",;							// Tipo
			 1,;							// Tamanho
			 0,;							// Decimal
			"Export PTU ?",;		     	// Titulo
			"Export PTU ?",; 				// Titulo SPA
			"Export PTU ?",; 				// Titulo ENG
			"Exportado PTU ?",;	 	   	// Descricao
			"Exportado PTU ?",;			// Descricao SPA
			"Exportado PTU ?",; 	   		// Descricao ENG
			"@!",;        				// Picture           			
			"",; 							// Valid
			cUsado,;						// Usado
			' ',;                       // Relacao
			"",;    					  	// F3
			nNivel,;		 				// Nivel
	   		cReserv,;	   	 				// Reserv
			"",;							// Check
			"",;							// Trigger
			"A",;							// Propri
			"S",;							// Browse
			"V",;							// Visual
			"R",;							// Context
			"S",;							// Obrigat
			"",;							// VldUser
			"0=Nao;1=Sim",;				// CBox
			"0=Nao;1=Sim",;				// CBox SPA
			"0=Nao;1=Sim",;				// CBox ENG
			"",;							// PictVar
			"",;							// When
			"",;							// IniBrw
			"",;							// SXG
			"1",;				   			// Folder			
			"N",;                       // PYME    
			"N",;                       // X3_IDXSRV
			"N",;                       // X3_ORTOGRA 
			"N",;                       // X3_IDXFLD  
			{"Identifica se o pacote ja foi exportado"}})	// HELP 
    cTexto += 'Foi incluído o campo "BLZ_EXPORT" com sucesso' + CHR(13) + CHR(10)

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"BLZ",;					// Arquivo
			cOrdem,;						// Ordem
			"BLZ_TPCARG",;				// Campo
			"C",;							// Tipo
			 1,;							// Tamanho
			 0,;							// Decimal
			"Tipo Carga",;		     	// Titulo
			"Tipo Carga",; 				// Titulo SPA
			"Tipo Carga",; 				// Titulo ENG
			"Tipo de Carga",;	 	   		// Descricao
			"Tipo de Carga",;				// Descricao SPA
			"Tipo de Carga",; 	   		// Descricao ENG
			"@!",;        				// Picture           			
			"",; 							// Valid
			cUsado,;						// Usado
			'"1"',;                       // Relacao
			"",;    					  	// F3
			nNivel,;		 				// Nivel
	   		cReserv,;	   	 				// Reserv
			"",;							// Check
			"",;							// Trigger
			"A",;							// Propri
			"S",;							// Browse
			"V",;							// Visual
			"R",;							// Context
			"S",;							// Obrigat
			"",;							// VldUser
			"1=Carga para aprovacao;2=Carga Aprovada",;			 				// CBox
			"1=Carga para aprovacao;2=Carga Aprovada",;			 				// CBox SPA
			"1=Carga para aprovacao;2=Carga Aprovada",;		 					// CBox ENG
			"",;							// PictVar
			"",;							// When
			"",;							// IniBrw
			"",;							// SXG
			"1",;				   			// Folder			
			"N",;                       // PYME    
			"N",;                       // X3_IDXSRV
			"N",;                       // X3_ORTOGRA 
			"N",;                       // X3_IDXFLD  
			{"Identifica o tipo de carga para o PTU A1200"}})	// HELP 
    cTexto += 'Foi incluído o campo "BLZ_TPCARG" com sucesso' + CHR(13) + CHR(10)

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"BLZ",;					// Arquivo
			cOrdem,;						// Ordem
			"BLZ_DTNEGO",;				// Campo
			"D",;							// Tipo
			 8,;							// Tamanho
			 0,;							// Decimal
			"Dt Negociacao",;		     	// Titulo
			"Dt Negociacao",; 				// Titulo SPA
			"Dt Negociacao",; 				// Titulo ENG
			"Data da Negociacao",;	 	   	// Descricao
			"Data da Negociacao",;			// Descricao SPA
			"Data da Negociacao",; 	   		// Descricao ENG
			"@!",;        				// Picture           			
			"",; 							// Valid
			cUsado,;						// Usado
			'Date()',;                       // Relacao
			"",;    					  	// F3
			nNivel,;		 				// Nivel
	   		cReserv,;	   	 				// Reserv
			"",;							// Check
			"",;							// Trigger
			"A",;							// Propri
			"S",;							// Browse
			"A",;							// Visual
			"R",;							// Context
			"S",;							// Obrigat
			"",;							// VldUser
			"",;			 				// CBox
			"",;			 				// CBox SPA
			"",;		 					// CBox ENG
			"",;							// PictVar
			"",;							// When
			"",;							// IniBrw
			"",;							// SXG
			"1",;				   			// Folder			
			"N",;                       // PYME    
			"N",;                       // X3_IDXSRV
			"N",;                       // X3_ORTOGRA 
			"N",;                       // X3_IDXFLD  
			{"Data de negociação do pacote para envio do PTU A1200"}})	// HELP 
    cTexto += 'Foi incluído o campo "BLZ_DTNEGO" com sucesso' + CHR(13) + CHR(10)

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"BLZ",;					// Arquivo
			cOrdem,;						// Ordem
			"BLZ_DTPUBL",;				// Campo
			"D",;							// Tipo
			 8,;							// Tamanho
			 0,;							// Decimal
			"Dt Publicaca",;		     	// Titulo
			"Dt Publicaca",; 				// Titulo SPA
			"Dt Publicaca",; 				// Titulo ENG
			"Data da Publicacao",;	 	   	// Descricao
			"Data da Publicacao",;			// Descricao SPA
			"Data da Publicacao",; 	   		// Descricao ENG
			"@!",;        				// Picture           			
			"",; 							// Valid
			cUsado,;						// Usado
			'',;                       // Relacao
			"",;    					  	// F3
			nNivel,;		 				// Nivel
	   		cReserv,;	   	 				// Reserv
			"",;							// Check
			"",;							// Trigger
			"A",;							// Propri
			"S",;							// Browse
			"V",;							// Visual
			"R",;							// Context
			"S",;							// Obrigat
			"",;							// VldUser
			"",;			 				// CBox
			"",;			 				// CBox SPA
			"",;		 					// CBox ENG
			"",;							// PictVar
			"",;							// When
			"",;							// IniBrw
			"",;							// SXG
			"1",;				   			// Folder			
			"N",;                       // PYME    
			"N",;                       // X3_IDXSRV
			"N",;                       // X3_ORTOGRA 
			"N",;                       // X3_IDXFLD  
			{"Data de publicação oficial do pacote."}})	// HELP 
    cTexto += 'Foi incluído o campo "BLZ_DTPUBL" com sucesso' + CHR(13) + CHR(10)

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"BLZ",;					// Arquivo
			cOrdem,;						// Ordem
			"BLZ_CDEDI",;				// Campo
			"C",;							// Tipo
			 6,;							// Tamanho
			 0,;							// Decimal
			"Cod Rda Edi",;		     	// Titulo
			"Cod Rda Edi",; 				// Titulo SPA
			"Cod Rda Edi",; 				// Titulo ENG
			"Codigo Rda Edi ",;	 	   	// Descricao
			"Codigo Rda Edi ",;			// Descricao SPA
			"Codigo Rda Edi ",; 	   		// Descricao ENG
			"@!",;        				// Picture           			
			"",; 							// Valid
			cUsado,;						// Usado
			'',;                       	// Relacao
			"",;    					  	// F3
			nNivel,;		 				// Nivel
	   		cReserv,;	   	 				// Reserv
			"",;							// Check
			"",;							// Trigger
			"A",;							// Propri
			"S",;							// Browse
			"V",;							// Visual
			"R",;							// Context
			"S",;							// Obrigat
			"",;							// VldUser
			"",;			 				// CBox
			"",;			 				// CBox SPA
			"",;		 					// CBox ENG
			"",;							// PictVar
			"",;							// When
			"",;							// IniBrw
			"",;							// SXG
			"1",;				   			// Folder			
			"N",;                       // PYME    
			"N",;                       // X3_IDXSRV
			"N",;                       // X3_ORTOGRA 
			"N",;                       // X3_IDXFLD  
			{"Codigo da RDA pertencente a operadora origem"}})	// HELP 
    cTexto += 'Foi incluído o campo "BLZ_CDEDI" com sucesso' + CHR(13) + CHR(10)

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"BLZ",;					// Arquivo
			cOrdem,;						// Ordem
			"BLZ_NMEDI ",;				// Campo
			"C",;							// Tipo
			 40,;							// Tamanho
			 0,;							// Decimal
			"Nome RDA Edi",;		     	// Titulo
			"Nome RDA Edi",; 				// Titulo SPA
			"Nome RDA Edi",; 				// Titulo ENG
			"Nome RDA Edi PTU1200",;	 	   	// Descricao
			"Nome RDA Edi PTU1200",;			// Descricao SPA
			"Nome RDA Edi PTU1200",; 	   		// Descricao ENG
			"@!",;        				// Picture           			
			"",; 							// Valid
			cUsado,;						// Usado
			'',;                    // Relacao
			"",;    					  	// F3
			nNivel,;		 				// Nivel
	   		cReserv,;	   	 				// Reserv
			"",;							// Check
			"",;							// Trigger
			"A",;							// Propri
			"S",;							// Browse
			"V",;							// Visual
			"R",;							// Context
			"S",;							// Obrigat
			"",;							// VldUser
			"",;			 				// CBox
			"",;			 				// CBox SPA
			"",;		 					// CBox ENG
			"",;							// PictVar
			"",;							// When
			"",;							// IniBrw
			"",;							// SXG
			"1",;				   			// Folder			
			"N",;                       // PYME    
			"N",;                       // X3_IDXSRV
			"N",;                       // X3_ORTOGRA 
			"N",;                       // X3_IDXFLD  
			{"Nome da RDA pertencente a operadora origem"}})	// HELP 
    cTexto += 'Foi incluído o campo "BLZ_NMEDI " com sucesso' + CHR(13) + CHR(10)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos BLD                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cOrdem := "07"
aAdd(aSX3,{	"BLD",;					// Arquivo
			cOrdem,;						// Ordem
			"BLD_OPERES ",;				// Campo
			"C",;							// Tipo
			 4,;							// Tamanho
			 0,;							// Decimal
			"Op Resp",;		     		// Titulo
			"Op Resp",; 					// Titulo SPA
			"Op Resp",; 					// Titulo ENG
			"Operadora Responsavel",;   // Descricao
			"Operadora Responsavel",; 	// Descricao SPA
			"Operadora Responsavel",; 	// Descricao ENG
			"@!",;        				// Picture           			
			"",; 							// Valid
			cUsado,;						// Usado
			'',;                    		// Relacao
			"",;    					  	// F3
			nNivel,;		 				// Nivel
	   		cReserv,;	   	 				// Reserv
			"",;							// Check
			"",;							// Trigger
			"A",;							// Propri
			"S",;							// Browse
			"V",;							// Visual
			"R",;							// Context
			"S",;							// Obrigat
			"",;							// VldUser
			"",;			 				// CBox
			"",;			 				// CBox SPA
			"",;		 					// CBox ENG
			"",;							// PictVar
			"",;							// When
			"",;							// IniBrw
			"",;							// SXG
			"1",;				   			// Folder			
			"N",;                       // PYME    
			"N",;                       // X3_IDXSRV
			"N",;                       // X3_ORTOGRA 
			"N",;                       // X3_IDXFLD  
			{"Operadora responsavel pelo pacote quando o mesmo for importado."}})	// HELP 
    cTexto += 'Foi incluído o campo "BLD_OPERES " com sucesso' + CHR(13) + CHR(10)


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
@author Lucas Nonato
@since 11/05/2016
@version P11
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
@author Lucas Nonato
@since 11/05/2016
@version P11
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

//-------------------------------------------------------------------
/*/{Protheus.doc} GeraSX2
Funcao generica para copia de dicionarios
@author Lucas Nonato
@since 11/05/2016
@version P11
/*/
//-------------------------------------------------------------------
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


aAdd( aSX2,{	'B3T',; //X2_CHAVE
				cPath,; //X2_PATH
				'B3T'+cEmpr,; //X2_ARQUIVO
				'Importacoes de Pacote',; //X2_NOME
				'Importaciones del Paquete',; //X2_NOMESPA
				'Imports Package',; //X2_NOMEENG
				NIL,; //X2_DELET
				'C',; //X2_MODO
				NIL,; //X2_TTS
				NIL,; //X2_ROTINA
				'N',; //X2_PYME
				'B3T_FILIAL+B3T_CODIGO+B3T_CDPACO',; //X2_UNICO //AQUI
				'E',; //X2_MODOEMP
				'E',; //X2_MODOUN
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
	cTexto := "As seguintes tabelas foram criadas no SX2 : "+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10)
endIf

Return (cTexto)         

//-------------------------------------------------------------------
/*/{Protheus.doc} GeraSIX
Funcao generica para geracao do SIX 
@author Lucas Nonato
@since 11/05/2016
@version P11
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
AADD(aRegs,{"B3T","1","B3T_FILIAL+B3T_CODIGO+B3T_CDPACO","Codigo+Cód.Pacote","Codigo+Cód.Pacote","U"," ","          ","S"})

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

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSXB
Consultas Padrao

@author TOTVS Protheus
@since  13/01/2016
@obs    Gerado por EXPORDIC - V.5.1.0.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSXB()
Local aEstrut   := {}
Local aSXB      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local cTexto	:= ""

aEstrut := { "XB_ALIAS"  , "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , "XB_DESCRI" , "XB_DESCSPA", "XB_DESCENG", ;
             "XB_WCONTEM", "XB_CONTEM" }


//
// Consulta PLSBLD
//
aAdd( aSXB, { ;
	'PLSBLD'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Pacotes(SX1)'																, ; //XB_DESCRI
	'Pacotes(SX1)'																, ; //XB_DESCSPA
	'Pacotes(SX1)'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'BLD'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PLSBLD'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Cd.tp.pad. + Cod. Pa'																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''													} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PLSBLD'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																		, ; //XB_COLUNA
	'Des. Pacote         '																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'BLD_DESPRO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PLSBLD'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'BLD->BLD_CODPRO'														} ) //XB_CONTEM
//
// Atualizando dicionario
//

dbSelectArea( "SXB" )
dbSetOrder( 1 )

For nI := 1 To Len( aSXB )

	If !Empty( aSXB[nI][1] )

		If !SXB->( dbSeek( PadR( aSXB[nI][1], Len( SXB->XB_ALIAS ) ) + aSXB[nI][2] + aSXB[nI][3] + aSXB[nI][4] ) )

			If !( aSXB[nI][1] $ cAlias )
				cAlias += aSXB[nI][1] + "/"
			EndIf

			RecLock( "SXB", .T. )

			For nJ := 1 To Len( aSXB[nI] )
				If FieldPos( aEstrut[nJ] ) > 0
					FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
				EndIf
			Next nJ

			dbCommit()
			MsUnLock()

		Else

			//
			// Verifica todos os campos
			//
			For nJ := 1 To Len( aSXB[nI] )

				//
				// Se o campo estiver diferente da estrutura
				//
				If aEstrut[nJ] == SXB->( FieldName( nJ ) ) .AND. ;
					!StrTran( AllToChar( SXB->( FieldGet( nJ ) ) ), " ", "" ) == ;
					 StrTran( AllToChar( aSXB[nI][nJ]            ), " ", "" )

					RecLock( "SXB", .F. )
					FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
					dbCommit()
					MsUnLock()

					If !( aSXB[nI][1] $ cAlias )
						cAlias += aSXB[nI][1] + "/"
					EndIf

				EndIf

			Next

		EndIf

	EndIf

Next nI

Return cTexto  