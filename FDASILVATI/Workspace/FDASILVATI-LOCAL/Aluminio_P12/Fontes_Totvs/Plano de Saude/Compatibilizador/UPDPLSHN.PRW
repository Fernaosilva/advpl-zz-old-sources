#Include "PROTHEUS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} UPDPLSHN 

Compatibilizador para criacao de campos processo WebServices RN 395
@author  PLS TEAM
@version P11
@since   28/06/16
/*/
//-------------------------------------------------------------------
User Function UPDPLSHN()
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
Private cFNC      := "MSAU-256"
Private cRef      := "Resolução Normativa 395  "
Private cRef1     := "WebServices para Cooperativas Médicas Unimed"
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
@since   28/06/16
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
		
		cTexto += PLSAtuSXB()
		cTexto += Replicate("-",50)+CHR(13)+CHR(10)  
		
  	    cTexto += GeraSIX()
	  	cTexto += Replicate("-",50)+CHR(13)+CHR(10)  
	  	

		cTexto += PLSAtuSXA()  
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

Compatibilizador PLS
@author  PLS TEAM
@version P11
@since   28/06/16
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

SX3->(DbSetOrder(1))
SX3->(MsSeek("B00"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B00"     

	cOrdem := Soma1(SX3->X3_ORDEM,2)
	AADD(aSX3,{"B00",; 						// X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B00_MANIF",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			1,;								// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Tipo Manif.",; 				// X3_TITULO
			"Tipo Manif.",; 				// X3_TITSPA
			"Tipo Manif.",; 				// X3_TITENG
			"Tipo Manifestação",; 			// X3_DESCRIC
			"Tipo Manifestação",; 			// X3_DESCSPA
			"Tipo Manifestação",; 			// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			'',;							// X3_RELACAO
			"",;							// X3_F3
			1,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"S",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"1=Elogio;2=Reclamação;3=Denúncia;4=Sugestão;5=Dúvida;6=Solicitação",; // X3_CBOX
			"1=Elogio;2=Reclamação;3=Denúncia;4=Sugestão;5=Dúvida;6=Solicitação",; // X3_CBOXSPA
			"1=Elogio;2=Reclamação;3=Denúncia;4=Sugestão;5=Dúvida;6=Solicitação",; // X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"4",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Indica o tipo da manifestação."}})	// HELP 
	cTexto += 'Foi incluído o campo "B00_MANIF" com sucesso' + CHR(13) + CHR(10)  
	
	
	cOrdem := Soma1(cOrdem,2)
	AADD(aSX3,{"B00",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B00_CATEG",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			2,;								// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Categ.Man.",; 					// X3_TITULO
			"Categ.Man.",; 					// X3_TITSPA
			"Categ.Man.",; 					// X3_TITENG
			"Categoria Manifestacao",; 		// X3_DESCRIC
			"Categoria Manifestacao",; 		// X3_DESCSPA
			"Categoria Manifestacao",; 		// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			'',;							// X3_RELACAO
			"",;							// X3_F3
			1,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"#PLCtManBox()",;				// X3_CBOX
			"#PLCtManBox()",;  				// X3_CBOXSPA
			"#PLCtManBox()",;				// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"4",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Indica a categoria da manifestação."}})	// HELP 
	cTexto += 'Foi incluído o campo "B00_CATEG" com sucesso' + CHR(13) + CHR(10)  
	

	cOrdem := Soma1(cOrdem,2)
	AADD(aSX3,{"B00",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B00_SENTIM",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			1,;								// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Sentimento",; 					// X3_TITULO
			"Sentimento",; 					// X3_TITSPA
			"Sentimento",; 					// X3_TITENG
			"Sentimento Cliente",;	 		// X3_DESCRIC
			"Sentimento Cliente",; 		// X3_DESCSPA
			"Sentimento Cliente",; 		// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			'',;							// X3_RELACAO
			"",;							// X3_F3
			1,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"1=Calmo;2=Desconfiado;3=Nervoso;4=Satisfeito",; // X3_CBOX
			"1=Calmo;2=Desconfiado;3=Nervoso;4=Satisfeito",; // X3_CBOXSPA
			"1=Calmo;2=Desconfiado;3=Nervoso;4=Satisfeito",; // X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"4",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Indica o sentimento do cliente."}})	// HELP 
	cTexto += 'Foi incluído o campo "B00_SENTIM" com sucesso' + CHR(13) + CHR(10)  
     
    
	cOrdem := Soma1(cOrdem,2)
	AADD(aSX3,{"B00",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B00_STAINT",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			1,;								// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Stat.Interc.",; 				// X3_TITULO
			"Stat.Interc.",; 				// X3_TITSPA
			"Stat.Interc.",; 				// X3_TITENG
			"Status Intercâmbio",; 	 		// X3_DESCRIC
			"Status Intercâmbio",; 			// X3_DESCSPA
			"Status Intercâmbio",; 	  		// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			'',;							// X3_RELACAO
			"",;							// X3_F3
			1,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"1=Pendente;2=Em Andamento;3=Finalizado;4=Cancelado",;		// X3_CBOX
			"1=Pendente;2=Em Andamento;3=Finalizado;4=Cancelado",;		// X3_CBOXSPA
			"1=Pendente;2=Em Andamento;3=Finalizado;4=Cancelado",;		// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"4",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Indica o status de intercâmbio"}})	// HELP 
	cTexto += 'Foi incluído o campo "B00_STAINT" com sucesso' + CHR(13) + CHR(10) 
	        
	
	cOrdem := Soma1(cOrdem,2)
	AADD(aSX3,{"B00",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B00_OPESOL",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			4,;								// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Ope.Solic.",; 			  		// X3_TITULO
			"Ope.Solic.",; 			   		// X3_TITSPA
			"Ope.Solic.",; 					// X3_TITENG
			"Operadora Solicitante",; 	 	// X3_DESCRIC
			"Operadora Solicitante",; 		// X3_DESCSPA
			"Operadora Solicitante",; 		// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			'PlsIntPad()',;					// X3_RELACAO
			"",;							// X3_F3
			1,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",;	  						// X3_CBOX
			"",;	 						// X3_CBOXSPA
			"",;	  						// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"4",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Código da Operadora Solicitante"}})	// HELP 
	cTexto += 'Foi incluído o campo "B00_OPESOL" com sucesso' + CHR(13) + CHR(10)
	
	
	cOrdem := Soma1(cOrdem,2)
	AADD(aSX3,{"B00",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B00_DESOPS",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			60,;								// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Desc.Oper",; 			  		// X3_TITULO
			"Desc.Oper",; 			   		// X3_TITSPA
			"Desc.Oper",; 					// X3_TITENG
			"Desc.Oper.Solicitante",; 	 	// X3_DESCRIC
			"Desc.Oper.Solicitante",; 		// X3_DESCSPA
			"Desc.Oper.Solicitante",; 		// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			'If(!INCLUI,Posicione("BA0",1,xFilial("BA0")+B00->B00_OPESOL,"BA0_NOMINT"),"")',; // X3_RELACAO
			"",;							// X3_F3
			1,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"V",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",;	  						// X3_CBOX
			"",;	 						// X3_CBOXSPA
			"",;	  						// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"4",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Descrição da Operadora Solicitante"}})	// HELP 
	cTexto += 'Foi incluído o campo "B00_DESOPS" com sucesso' + CHR(13) + CHR(10)
	
	
	cOrdem := Soma1(cOrdem,2)
	AADD(aSX3,{"B00",; 						// X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B00_OPEDES",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			4,;								// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Ope.Destin.",; 				// X3_TITULO
			"Ope.Destin.",; 				// X3_TITSPA
			"Ope.Destin.",; 				// X3_TITENG
			"Operadora Destino",; 	   		// X3_DESCRIC
			"Operadora Destino",; 			// X3_DESCSPA
			"Operadora Destino",; 			// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			'',;							// X3_RELACAO
			"",;							// X3_F3
			1,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",;	  						// X3_CBOX
			"",;	 						// X3_CBOXSPA
			"",;	  						// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"4",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Código da Operadora Destino."}})	// HELP 
	cTexto += 'Foi incluído o campo "B00_OPEDES" com sucesso' + CHR(13) + CHR(10)
	
	
	cOrdem := Soma1(cOrdem,2)
	AADD(aSX3,{"B00",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B00_DESOPD",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			60,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Desc.Oper",; 			  		// X3_TITULO
			"Desc.Oper",; 			   		// X3_TITSPA
			"Desc.Oper",; 					// X3_TITENG
			"Desc.Oper.Destino",; 	   		// X3_DESCRIC
			"Desc.Oper.Destino",; 	  		// X3_DESCSPA
			"Desc.Oper.Destino",; 	  		// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			'If(!INCLUI,Posicione("BA0",1,xFilial("BA0")+B00->B00_OPEDES,"BA0_NOMINT"),"")',; // X3_RELACAO
			"",;							// X3_F3
			1,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"V",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",;	  						// X3_CBOX
			"",;	 						// X3_CBOXSPA
			"",;	  						// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"4",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Descrição da Operadora Destino."}})	// HELP 
	cTexto += 'Foi incluído o campo "B00_DESOPD" com sucesso' + CHR(13) + CHR(10)
	
		
	cOrdem := Soma1(cOrdem,2)
	AADD(aSX3,{"B00",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B00_TRAPRE",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			10,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Trans.Prest.",; 				// X3_TITULO
			"Trans.Prest.",; 				// X3_TITSPA
			"Trans.Prest.",; 				// X3_TITENG
			"Transação Prestadora",; 	 	// X3_DESCRIC
			"Transação Prestadora",; 		// X3_DESCSPA
			"Transação Prestadora",; 		// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			'',;				   			// X3_RELACAO
			"",;							// X3_F3
			1,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",;	  						// X3_CBOX
			"",;	 						// X3_CBOXSPA
			"",;	  						// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"4",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Código de controle da transação da ",;
			"Operadora Prestadora."}})	// HELP 
	cTexto += 'Foi incluído o campo "B00_TRAPRE" com sucesso' + CHR(13) + CHR(10)
	
	
	cOrdem := Soma1(cOrdem,2)
	AADD(aSX3,{"B00",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B00_TRAORI",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			10,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Trans.Origem",; 			  	// X3_TITULO
			"Trans.Origem",; 			  	// X3_TITSPA
			"Trans.Origem",; 				// X3_TITENG
			"Transação Origem",; 	   		// X3_DESCRIC
			"Transação Origem",; 	   		// X3_DESCSPA
			"Transação Origem",; 	   		// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			'',;				   			// X3_RELACAO
			"",;							// X3_F3
			1,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",;	  						// X3_CBOX
			"",;	 						// X3_CBOXSPA
			"",;	  						// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"4",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Código de controle da transação da ",;
			"Operadora Origem (transação encaminhada)."}})	// HELP 
	cTexto += 'Foi incluído o campo "B00_TRAORI" com sucesso' + CHR(13) + CHR(10)
	         
	
	cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B00",;				  		// Arquivo
			cOrdem,;							// Ordem
			"B00_MSGINT",;			  	  // Campo
			"M",;								// Tipo
			 999,;								// Tamanho
			 0,;								// Decimal
			"Mensagem",;		    	 	 	// Titulo
			"Mensagem",; 			 			// Titulo SPA
			"Mensagem",; 			 			// Titulo ENG
			"Mensagem Livre",; 						// Descricao
			"Mensagem Livre",;						// Descricao SPA
			"Mensagem Livre",;					    // Descricao ENG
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
			"4",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Mensagem livre da manifestação."}})			// HELP 
    cTexto += 'Foi incluído o campo "B00_MSGINT" com sucesso' + CHR(13) + CHR(10) 
    
EndIf	   

	cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B00",;				  		// Arquivo
			cOrdem,;							// Ordem
			"B00_USUSOL",;			  	  // Campo
			"C",;								// Tipo
			 100,;								// Tamanho
			 0,;								// Decimal
			"Usuar.Solic",;		    	 	 	// Titulo
			"Usuar.Solic",; 			 		// Titulo SPA
			"Usuar.Solic",; 			 		// Titulo ENG
			"Usuário Solicitante",; 			// Descricao
			"Usuário Solicitante",;				// Descricao SPA
			"Usuário Solicitante",;			    // Descricao ENG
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
			"4",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Usuário que solicitou a manifestação."}})			// HELP 
    cTexto += 'Foi incluído o campo "B00_USUSOL" com sucesso' + CHR(13) + CHR(10) 
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B00",;				  		        // Arquivo
			cOrdem,;							// Ordem
			"B00_PROANT",;			  	        // Campo
			"C",;								// Tipo
			 20,;								// Tamanho
			 0,;								// Decimal
			"Protoc.Ant",;		    	 	 	// Titulo
			"Protoc.Ant",; 			 			// Titulo SPA
			"Protoc.Ant",; 			  			// Titulo ENG
			"Protocolo Anterior",;   			// Descricao
			"Protocolo Anterior",;				// Descricao SPA
			"Protocolo Anterior",;			    // Descricao ENG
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
			"4",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Indica o protocolo anterior."}})			// HELP 
    cTexto += 'Foi incluído o campo "B00_PROANT" com sucesso' + CHR(13) + CHR(10) 
    

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B00",;				  		        // Arquivo
			cOrdem,;							// Ordem
			"B00_NRTROL",;			  	        // Campo
			"C",;								// Tipo
			 20,;								// Tamanho
			 0,;								// Decimal
			"Nr.Tr.OnLine",;		    	  	// Titulo
			"Nr.Tr.OnLine",; 			 		// Titulo SPA
			"Nr.Tr.OnLine",; 			  		// Titulo ENG
			"Numero Trans. On-Line",;   		// Descricao
			"Numero Trans. On-Line",;			// Descricao SPA
			"Numero Trans. On-Line",;		    // Descricao ENG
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
			"4",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Número da transação de intercâmbio",;
			 "online (PTU Online)."}})			// HELP 
    cTexto += 'Foi incluído o campo "B00_NRTROL" com sucesso' + CHR(13) + CHR(10) 
    

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B00",;				  		        // Arquivo
			cOrdem,;							// Ordem
			"B00_CANCEL",;			  	        // Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Cancelado",;			    	  	// Titulo
			"Cancelado",; 			 	  		// Titulo SPA
			"Cancelado",; 			  	  		// Titulo ENG
			"Cancelado",;   	  				// Descricao
			"Cancelado",;		   				// Descricao SPA
			"Cancelado",;		   				 // Descricao ENG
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
			"0=Não;1=Sim",;			 			// CBox
			"0=Não;1=Sim",;			 			// CBox SPA
	  		"0=Não;1=Sim",;		 				// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Protocolo de intercâmbio online."}})			// HELP 
    cTexto += 'Foi incluído o campo "B00_CANCEL" com sucesso' + CHR(13) + CHR(10) 


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B00",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B00_DATRES",;					  	  // Campo
			"D",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Data Resp.",;		     	  		// Titulo
			"Data Resp.",; 				  		// Titulo SPA
			"Data Resp.",; 				  		// Titulo ENG
			"Data Resposta",; 			  		// Descricao
			"Data Resposta",;			  		// Descricao SPA
			"Data Resposta",;			    	// Descricao ENG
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
			"",;   								// CBox
			"",;   								// CBox SPA
			"",;  	 							// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"4",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Data da resposta."}})		  		// HELP 
    cTexto += 'Foi incluído o campo "B00_DATRES" com sucesso' + CHR(13) + CHR(10)   

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B00",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B00_HORRES",;					  	  // Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Hora Resp.",;		     	  		// Titulo
			"Hora Resp.",; 				  		// Titulo SPA
			"Hora Resp.",; 				  		// Titulo ENG
			"Hora Resposta",; 			  		// Descricao
			"Hora Resposta",;			  		// Descricao SPA
			"Hora Resposta",;			    	// Descricao ENG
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
			"",;   								// CBox
			"",;   								// CBox SPA
			"",;  	 							// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"4",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Hora da resposta."}})		  		// HELP 
    cTexto += 'Foi incluído o campo "B00_HORRES" com sucesso' + CHR(13) + CHR(10)

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B00",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B00_TRAENC",;					  	  // Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Tran.Encamin.",;		     	  	// Titulo
			"Tran.Encamin.",; 				  	// Titulo SPA
			"Tran.Encamin.",; 				  	// Titulo ENG
			"Transação Encaminhada",; 			// Descricao
			"Transação Encaminhada",;			// Descricao SPA
			"Transação Encaminhada",;		   	// Descricao ENG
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
			"1=Oper. Origem;2=Oper. Repasse",;	// CBox
			"1=Oper. Origem;2=Oper. Repasse",;  // CBox SPA
			"1=Oper. Origem;2=Oper. Repasse",;  // CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"4",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Transação encaminhada."}})		  		// HELP 
    cTexto += 'Foi incluído o campo "B00_TRAENC" com sucesso' + CHR(13) + CHR(10)    
    
               
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos B4I                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOrdem := "01"
aAdd(aSX3,{	"B4I",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B4I_FILIAL",;					    // Campo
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
    cTexto += 'Foi incluído o campo "B4I_FILIAL" com sucesso' + CHR(13) + CHR(10)   
           
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B4I",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B4I_PROTOC",;					  	  // Campo
			"C",;								// Tipo
			 20,;								// Tamanho
			 0,;								// Decimal
			"Cód.Protoc",;		    	 	 	// Titulo
			"Cód.Protoc",; 			 			// Titulo SPA
			"Cód.Protoc",; 			 			// Titulo ENG
			"Código Protocolo",; 				// Descricao
			"Código Protocolo",;				// Descricao SPA
			"Código Protocolo",;			    // Descricao ENG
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
			{"Registro ANS da Operadora."}})			// HELP 
    cTexto += 'Foi incluído o campo "B4I_PROTOC" com sucesso' + CHR(13) + CHR(10) 
             

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B4I",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B4I_SEQUEN",;					  	  // Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Sequencia",;		    	 	 	// Titulo
			"Sequencia",; 			 			// Titulo SPA
			"Sequencia",; 			 			// Titulo ENG
			"Sequencia",; 						// Descricao
			"Sequencia",;						// Descricao SPA
			"Sequencia",;					    // Descricao ENG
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
			{"Sequencia do evento."}})			// HELP 
    cTexto += 'Foi incluído o campo "B4I_SEQUEN" com sucesso' + CHR(13) + CHR(10) 
        

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B4I",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B4I_MENSAG",;					  	  // Campo
			"M",;								// Tipo
			 100,;								// Tamanho
			 0,;								// Decimal
			"Mensagem",;		    	 	 	// Titulo
			"Mensagem",; 			 			// Titulo SPA
			"Mensagem",; 			 			// Titulo ENG
			"Mensagem Livre",; 						// Descricao
			"Mensagem Livre",;						// Descricao SPA
			"Mensagem Livre",;					    // Descricao ENG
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
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Mensagem Livre."}})			// HELP 
    cTexto += 'Foi incluído o campo "B4I_MENSAG" com sucesso' + CHR(13) + CHR(10) 


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B4I",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B4I_STATUS",;					  	  // Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Status",;		    	 	  		// Titulo
			"Status",; 			 		  		// Titulo SPA
			"Status",; 			 		  		// Titulo ENG
			"Status",; 					  		// Descricao
			"Status",;					  		// Descricao SPA
			"Status",;					    	// Descricao ENG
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
			"1=Pendente;2=Em andamento;3=Finalizado;4=Cancelado",;	// CBox
			"1=Pendente;2=Em andamento;3=Finalizado;4=Cancelado",;	// CBox SPA
			"1=Pendente;2=Em andamento;3=Finalizado;4=Cancelado",;	// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Status informado na resposta."}})			// HELP 
    cTexto += 'Foi incluído o campo "B4I_STATUS" com sucesso' + CHR(13) + CHR(10)             

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B4I",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B4I_DATRES",;					  	  // Campo
			"D",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Data Resp.",;		     	  		// Titulo
			"Data Resp.",; 				  		// Titulo SPA
			"Data Resp.",; 				  		// Titulo ENG
			"Data Resposta",; 			  		// Descricao
			"Data Resposta",;			  		// Descricao SPA
			"Data Resposta",;			    	// Descricao ENG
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
			"",;   								// CBox
			"",;   								// CBox SPA
			"",;  	 							// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Data da resposta"}})		  		// HELP 
    cTexto += 'Foi incluído o campo "B4I_DATRES" com sucesso' + CHR(13) + CHR(10)      

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B4I",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B4I_HORRES",;					  	  // Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Hora Resp.",;		     	  		// Titulo
			"Hora Resp.",; 				  		// Titulo SPA
			"Hora Resp.",; 				  		// Titulo ENG
			"Hora Resposta",; 			  		// Descricao
			"Hora Resposta",;			  		// Descricao SPA
			"Hora Resposta",;			    	// Descricao ENG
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
			"",;   								// CBox
			"",;   								// CBox SPA
			"",;  	 							// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Hora da resposta"}})		  		// HELP 
    cTexto += 'Foi incluído o campo "B4I_HORRES" com sucesso' + CHR(13) + CHR(10) 

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B4I",;				  		// Arquivo
			cOrdem,;							// Ordem
			"B4I_USUMAN",;			  	  // Campo
			"C",;								// Tipo
			 100,;								// Tamanho
			 0,;								// Decimal
			"Usuar.Manif",;		    	 	 	// Titulo
			"Usuar.Manif",; 			 		// Titulo SPA
			"Usuar.Manif",; 			 		// Titulo ENG
			"Usuário Manifestacao",; 			// Descricao
			"Usuário Manifestacao",;				// Descricao SPA
			"Usuário Manifestacao",;			    // Descricao ENG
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
			"4",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Usuário que solicitou a manifestação."}})			// HELP 
    cTexto += 'Foi incluído o campo "B4I_USUMAN" com sucesso' + CHR(13) + CHR(10) 
    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos B4J                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOrdem := "01"
aAdd(aSX3,{	"B4J",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B4J_FILIAL",;					    // Campo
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
    cTexto += 'Foi incluído o campo "B4J_FILIAL" com sucesso' + CHR(13) + CHR(10)   
           
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B4J",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B4J_CODIGO",; 				  	    // Campo
			"C",;								// Tipo
			 10,;								// Tamanho
			 0,;								// Decimal
			"Cód.Control",;		    	 	 	// Titulo
			"Cód.Control",;			 			// Titulo SPA
			"Cód.Control",;			 			// Titulo ENG
			"Código Protocolo",; 				// Descricao
			"Código Protocolo",;				// Descricao SPA
			"Código Protocolo",;			    // Descricao ENG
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
			{"Código de controle."}})			// HELP 
    cTexto += 'Foi incluído o campo "B4J_CODIGO" com sucesso' + CHR(13) + CHR(10) 


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B4J",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B4J_OPESOL",; 				  	    // Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Ope.Solic.",;		    	 	 	// Titulo
			"Ope.Solic.",;			 			// Titulo SPA
			"Ope.Solic.",;			 			// Titulo ENG
			"Operadora Solicitante",; 			// Descricao
			"Operadora Solicitante",;			// Descricao SPA
			"Operadora Solicitante",;		    // Descricao ENG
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
			{"Código da Operadora Solicitante."}})			// HELP 
    cTexto += 'Foi incluído o campo "B4J_OPESOL" com sucesso' + CHR(13) + CHR(10)          
    
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B4J",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B4J_OPEDES",; 				  	    // Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Ope.Dest.",;		    	 	 	// Titulo
			"Ope.Dest.",;			 			// Titulo SPA
			"Ope.Dest.",;			 			// Titulo ENG
			"Operadora Destino",; 			// Descricao
			"Operadora Destino",;			// Descricao SPA
			"Operadora Destino",;		    // Descricao ENG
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
			{"Código da Operadora Destino."}})			// HELP 
    cTexto += 'Foi incluído o campo "B4J_OPEDES" com sucesso' + CHR(13) + CHR(10)     
   
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B4J",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B4J_DATA",; 				  	    // Campo
			"D",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Data",;		    	 	 		// Titulo
			"Data",;			 				// Titulo SPA
			"Data",;			 				// Titulo ENG
			"Data",; 	   						// Descricao
			"Data",;							// Descricao SPA
			"Data",;		   					 // Descricao ENG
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
			{"Data da transacao."}})			// HELP 
    cTexto += 'Foi incluído o campo "B4J_DATA" com sucesso' + CHR(13) + CHR(10)            


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B4J",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B4J_HORA",; 				  	    // Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Hora",;		    	 	 		// Titulo
			"Hora",;			 				// Titulo SPA
			"Hora",;			 				// Titulo ENG
			"Hora",; 	   						// Descricao
			"Hora",;							// Descricao SPA
			"Hora",;		   					 // Descricao ENG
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
			{"Hora da transacao"}})			// HELP 
    cTexto += 'Foi incluído o campo "B4J_HORA" com sucesso' + CHR(13) + CHR(10)    


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B4J",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B4J_TIPTRA",; 				  	    // Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Tipo Trans",;		   	 	 		// Titulo
			"Tipo Trans",;						// Titulo SPA
			"Tipo Trans",;						// Titulo ENG
			"Tipo transação",; 					// Descricao
			"Tipo transação",;					// Descricao SPA
			"Tipo transação",;					 // Descricao ENG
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
			{"Tipo da transacao."}})			// HELP 
    cTexto += 'Foi incluído o campo "B4J_TIPTRA" com sucesso' + CHR(13) + CHR(10) 
    

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B4J",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B4J_DESTRA",; 				  	    // Campo
			"C",;								// Tipo
			 50,;								// Tamanho
			 0,;								// Decimal
			"Descr.Trans.",;		 	 		// Titulo
			"Descr.Trans.",;					// Titulo SPA
			"Descr.Trans.",;					// Titulo ENG
			"Descrição Transação",; 			// Descricao
			"Descrição Transação",;				// Descricao SPA
			"Descrição Transação",;		     	 // Descricao ENG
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
			{"Descricao da transacao."}})			// HELP 
    cTexto += 'Foi incluído o campo "B4J_DESTRA" com sucesso' + CHR(13) + CHR(10)                                    
    /*
	cOrdem := Soma1(cOrdem,2)
	AADD(aSX3,{"B00",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B00_STATE",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			1,;								// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Status Atend.",; 				// X3_TITULO
			"Status Atend.",; 				// X3_TITSPA
			"Status Atend.",; 				// X3_TITENG
			"Status Atendimento",; 			// X3_DESCRIC
			"Status Atendimento",; 			// X3_DESCSPA
			"Status Atendimento",; 			// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			"'0'",;							// X3_RELACAO
			"",;							// X3_F3
			1,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"0=Não informado;1=Autorizada;2=Autorizada Parcialmente;3=Nao Autorizada;4=Pendente Auditoria",;	// X3_CBOX
			"0=Não informado;1=Autorizada;2=Autorizada Parcialmente;3=Nao Autorizada;4=Pendente Auditoria",; // X3_CBOXSPA
			"0=Não informado;1=Autorizada;2=Autorizada Parcialmente;3=Nao Autorizada;4=Pendente Auditoria",;	// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"2",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Status do Atendimento."}})	// HELP 
	cTexto += 'Foi incluído o campo "B00_STATE" com sucesso' + CHR(13) + CHR(10)    
	           
	
	cOrdem := Soma1(cOrdem,2)
	AADD(aSX3,{"B00",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B00_CODATE",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			6,;								// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Cód.Atend.",; 				// X3_TITULO
			"Cód.Atend.",; 				// X3_TITSPA
			"Cód.Atend.",; 				// X3_TITENG
			"Código Atendimento",; 			// X3_DESCRIC
			"Código Atendimento",; 			// X3_DESCSPA
			"Código Atendimento",; 			// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			"",;							// X3_RELACAO
			"",;							// X3_F3
			1,; 							// X3_NIVEL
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
			"3",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Código do Atendimento Call Center."}})	// HELP 
	cTexto += 'Foi incluído o campo "B00_CODATE" com sucesso' + CHR(13) + CHR(10)   
	
	cOrdem := Soma1(cOrdem,2)
	AADD(aSX3,{"B00",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B00_OCOTMK",; 					// X3_CAMPO
			"M",; 							// X3_TIPO
			100,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Ocorrência",; 			 		// X3_TITULO
			"Ocorrência",; 			  		// X3_TITSPA
			"Ocorrência",; 			  		// X3_TITENG
			"Ocorrência Call Center",; 		// X3_DESCRIC
			"Ocorrência Call Center",; 		// X3_DESCSPA
			"Ocorrência Call Center",; 		// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			"",;							// X3_RELACAO
			"",;							// X3_F3
			1,; 							// X3_NIVEL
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
			'M->B00_TIPPRO $ "23"',; 		// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"3",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Ocorrência registrada no Call Center."}})	// HELP 
	cTexto += 'Foi incluído o campo "B00_OCOTMK" com sucesso' + CHR(13) + CHR(10)      
	  
	
	cOrdem := Soma1(cOrdem,2)
	AADD(aSX3,{"B00",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B00_SOLTMK",; 					// X3_CAMPO
			"M",; 							// X3_TIPO
			100,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Solução",; 			 		// X3_TITULO
			"Solução",; 			  		// X3_TITSPA
			"Solução",; 			  		// X3_TITENG
			"Solução Call Center",; 		// X3_DESCRIC
			"Solução Call Center",; 		// X3_DESCSPA
			"Solução Call Center",; 		// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			"",;							// X3_RELACAO
			"",;							// X3_F3
			1,; 							// X3_NIVEL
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
			'M->B00_TIPPRO $ "23"',; 		// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"3",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Ocorrência registrada no Call Center."}})	// HELP 
	cTexto += 'Foi incluído o campo "B00_SOLTMK" com sucesso' + CHR(13) + CHR(10)
	
	
	cOrdem := Soma1(cOrdem,2)
	AADD(aSX3,{"B00",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B00_MATRIC",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			17,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Matrícula",; 			 		// X3_TITULO
			"Matrícula",; 			  		// X3_TITSPA
			"Matrícula",; 			  		// X3_TITENG
			"Matrícula",; 					// X3_DESCRIC
			"Matrícula",; 					// X3_DESCSPA
			"Matrícula",; 					// X3_DESCENG
			"@R !.!!!.!!!!.!!!!!!-!!.!",; 	// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			"",;							// X3_RELACAO
			"",;							// X3_F3
			1,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"S",; 							// X3_BROWSE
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
			"1",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Matrícula do beneficiário."}})	// HELP 
	cTexto += 'Foi incluído o campo "B00_MATRIC" com sucesso' + CHR(13) + CHR(10)  
	

	cOrdem := Soma1(cOrdem,2)
	AADD(aSX3,{"B00",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B00_NOMUSR",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			70,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Nome Usuario",; 		 		// X3_TITULO
			"Nome Usuario",; 		  		// X3_TITSPA
			"Nome Usuario",; 		  		// X3_TITENG
			"Nome Usuario",; 				// X3_DESCRIC
			"Nome Usuario",; 				// X3_DESCSPA
			"Nome Usuario",; 				// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			"",;							// X3_RELACAO
			"",;							// X3_F3
			1,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"S",; 							// X3_BROWSE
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
			"1",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Nome do beneficiário."}})	// HELP 
	cTexto += 'Foi incluído o campo "B00_NOMUSR" com sucesso' + CHR(13) + CHR(10)  
	
EndIf

SX3->(DbSetOrder(1))
SX3->(MsSeek("BE1"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BE1"
	
	cOrdem := Soma1(SX3->X3_ORDEM,2)
	AADD(aSX3,{"BE1",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"BE1_PROATE",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			20,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Protocolo",; 					// X3_TITULO
			"Protocolo",; 					// X3_TITSPA
			"Protocolo",; 					// X3_TITENG
			"Protocolo de Atendimento",; 	// X3_DESCRIC
			"Protocolo de Atendimento",; 	// X3_DESCSPA
			"Protocolo de Atendimento",; 	// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			'If(Inclui,"",BEA->BEA_PROATE)',;// X3_RELACAO
			"",;							// X3_F3
			1,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"V",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",; 							// X3_CBOX
			"",; 							// X3_CBOXSPA
			"",;							// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"1",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Protocolo de atendimento do paciente."}})	// HELP 
	cTexto += 'Foi incluído o campo "BE1_PROATE" com sucesso' + CHR(13) + CHR(10) 
EndIf
 

SX3->(MsSeek("BEA"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BEA"
	
	cOrdem := Soma1(SX3->X3_ORDEM,2)
	AADD(aSX3,{"BEA",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"BEA_PROATE",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			20,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Protocolo",; 					// X3_TITULO
			"Protocolo",; 					// X3_TITSPA
			"Protocolo",; 					// X3_TITENG
			"Protocolo de Atendimento",; 	// X3_DESCRIC
			"Protocolo de Atendimento",; 	// X3_DESCSPA
			"Protocolo de Atendimento",; 	// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			'',;							// X3_RELACAO
			"",;							// X3_F3
			1,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",; 							// X3_CBOX
			"",; 							// X3_CBOXSPA
			"",;							// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"1",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Protocolo de atendimento do paciente."}})	// HELP 
	cTexto += 'Foi incluído o campo "BEA_PROATE" com sucesso' + CHR(13) + CHR(10) 
EndIf     
              

SX3->(MsSeek("B44"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B44"
	
	cOrdem := Soma1(SX3->X3_ORDEM,2)
	AADD(aSX3,{"B44",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B44_PROATE",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			20,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Protocolo",; 					// X3_TITULO
			"Protocolo",; 					// X3_TITSPA
			"Protocolo",; 					// X3_TITENG
			"Protocolo de Atendimento",; 	// X3_DESCRIC
			"Protocolo de Atendimento",; 	// X3_DESCSPA
			"Protocolo de Atendimento",; 	// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			'',;							// X3_RELACAO
			"",;							// X3_F3
			1,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",; 							// X3_CBOX
			"",; 							// X3_CBOXSPA
			"",;							// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"1",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Protocolo de atendimento do paciente."}})	// HELP 
	cTexto += 'Foi incluído o campo "B44_PROATE" com sucesso' + CHR(13) + CHR(10) 
EndIf 

SX3->(MsSeek("BE4"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BE4"
	
	cOrdem := Soma1(SX3->X3_ORDEM,2)
	AADD(aSX3,{"BE4",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"BE4_PROATE",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			20,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Protocolo",; 					// X3_TITULO
			"Protocolo",; 					// X3_TITSPA
			"Protocolo",; 					// X3_TITENG
			"Protocolo de Atendimento",; 	// X3_DESCRIC
			"Protocolo de Atendimento",; 	// X3_DESCSPA
			"Protocolo de Atendimento",; 	// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			'',;							// X3_RELACAO
			"",;							// X3_F3
			1,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",; 							// X3_CBOX
			"",; 							// X3_CBOXSPA
			"",;							// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"1",;							// X3_FOLDER
			"N",;               	   	// PYME    
			"N",;                     // X3_IDXSRV
			"N",;                  	// X3_ORTOGRA 
			"N",;                  	// X3_IDXFLD     
			{"Protocolo de atendimento do paciente."}})	// HELP 
	cTexto += 'Foi incluído o campo "BE4_PROATE" com sucesso' + CHR(13) + CHR(10) 
EndIf


SX3->(MsSeek("BQV"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BQV"
	
	cOrdem := Soma1(SX3->X3_ORDEM,2)
	AADD(aSX3,{"BQV",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"BQV_PROATE",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			20,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Protocolo",; 					// X3_TITULO
			"Protocolo",; 					// X3_TITSPA
			"Protocolo",; 					// X3_TITENG
			"Protocolo de Atendimento",; 	// X3_DESCRIC
			"Protocolo de Atendimento",; 	// X3_DESCSPA
			"Protocolo de Atendimento",; 	// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			"cNumProto",;					// X3_RELACAO
			"",;							// X3_F3
			1,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",; 							// X3_CBOX
			"",; 							// X3_CBOXSPA
			"",;							// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"",;							// X3_FOLDER
			"N",;               	     	// PYME    
			"N",;                  		    // X3_IDXSRV
			"N",;                    		// X3_ORTOGRA 
			"N",;                    		// X3_IDXFLD     
			{"Protocolo de atendimento do paciente."}})	// HELP 
	cTexto += 'Foi incluído o campo "BQV_PROATE" com sucesso' + CHR(13) + CHR(10) 
EndIf

SX3->(MsSeek("B01"+"ZZ",.T.))
SX3->(DbSkip(-1))
 
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B01"
	
	cOrdem := Soma1(SX3->X3_ORDEM,2)
	AADD(aSX3,{"B01",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B01_PROATE",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			20,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Protocolo",; 					// X3_TITULO
			"Protocolo",; 					// X3_TITSPA
			"Protocolo",; 					// X3_TITENG
			"Protocolo de Atendimento",; 	// X3_DESCRIC
			"Protocolo de Atendimento",; 	// X3_DESCSPA
			"Protocolo de Atendimento",; 	// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			'If(Inclui,"",BEA->BEA_PROATE)',;// X3_RELACAO
			"",;							// X3_F3
			1,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"V",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",; 							// X3_CBOX
			"",; 							// X3_CBOXSPA
			"",;							// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"1",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Protocolo de atendimento do paciente."}})	// HELP 
	cTexto += 'Foi incluído o campo "B01_PROATE" com sucesso' + CHR(13) + CHR(10) 
EndIf
 
SX3->(MsSeek("B4A"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B4A"
	
	cOrdem := Soma1(SX3->X3_ORDEM,2)
	AADD(aSX3,{"B4A",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B4A_PROATE",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			20,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Protocolo",; 					// X3_TITULO
			"Protocolo",; 					// X3_TITSPA
			"Protocolo",; 					// X3_TITENG
			"Protocolo de Atendimento",; 	// X3_DESCRIC
			"Protocolo de Atendimento",; 	// X3_DESCSPA
			"Protocolo de Atendimento",; 	// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			'',;							// X3_RELACAO
			"",;							// X3_F3
			1,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",; 							// X3_CBOX
			"",; 							// X3_CBOXSPA
			"",;							// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"1",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Protocolo de atendimento do paciente."}})	// HELP 
	cTexto += 'Foi incluído o campo "B4A_PROATE" com sucesso' + CHR(13) + CHR(10) 
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos Call Center - SUC                                                   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(MsSeek("SUC"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SUC"     

	cOrdem := Soma1(SX3->X3_ORDEM,2)
	AADD(aSX3,{"SUC",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"UC_MOTPLS",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			6,;								// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Motivo.ANS",; 					// X3_TITULO
			"Motivo.ANS",; 					// X3_TITSPA
			"Protoc.ANS",; 					// X3_TITENG
			"Motivo.ANS",; 					// X3_DESCRIC
			"Motivo.ANS",; 					// X3_DESCSPA
			"Motivo.ANS",; 					// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"PLMotANSCC()",;				// X3_VALID
			cUsado,; 						// X3_USADO			
			'',;							// X3_RELACAO
			"B3BTMK",;						// X3_F3
			1,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"S",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"A",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"€",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",; 							// X3_CBOX
			"",; 							// X3_CBOXSPA
			"",;							// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"1",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Protocolo de atendimento ANS."}})	// HELP 
	cTexto += 'Foi incluído o campo "UC_MOTPLS" com sucesso' + CHR(13) + CHR(10) 
	
	
	cOrdem := Soma1(SX3->X3_ORDEM,2)
	AADD(aSX3,{"SUC",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"UC_DESCPLS",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			30,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Descricao",; 					// X3_TITULO
			"Descricao",; 					// X3_TITSPA
			"Descricao",; 					// X3_TITENG
			"Descricao do Motivo PLS",;     // X3_DESCRIC
			"Descricao do Motivo PLS",; 	// X3_DESCSPA
			"Descricao do Motivo PLS",; 	// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;			   				// X3_VALID
			cUsado,; 						// X3_USADO			
			'IIF(!INCLUI,Posicione("B3B",1,xFilial("B3B") + SUC->UC_MOTPLS, "B3B_DESCRI"),"")',;// X3_RELACAO
			"",;							// X3_F3
			1,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"V",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",; 							// X3_CBOX
			"",; 							// X3_CBOXSPA
			"",;							// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"1",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Descrição do motivo de atendimento PLS."}})	// HELP 
	cTexto += 'Foi incluído o campo "UC_DESCPLS" com sucesso' + CHR(13) + CHR(10) 
	
	
	
	cOrdem := Soma1(cOrdem ,2)
	AADD(aSX3,{"SUC",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"UC_PROTANS",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			20,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Protoc.ANS",; 					// X3_TITULO
			"Protoc.ANS",; 					// X3_TITSPA
			"Protoc.ANS",; 					// X3_TITENG
			"Protocolo de Atend. ANS",; 	// X3_DESCRIC
			"Protocolo de Atend. ANS",; 	// X3_DESCSPA
			"Protocolo de Atend. ANS",; 	// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			'',;							// X3_RELACAO
			"",;							// X3_F3
			1,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",; 							// X3_CBOX
			"",; 							// X3_CBOXSPA
			"",;							// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"1",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Protocolo de atendimento ANS."}})	// HELP 
	cTexto += 'Foi incluído o campo "UC_PROTANS" com sucesso' + CHR(13) + CHR(10) 
EndIf 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos B4I                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOrdem := "01"
aAdd(aSX3,{	"B3S",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B3S_FILIAL",;					    // Campo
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
    cTexto += 'Foi incluído o campo "B3S_FILIAL" com sucesso' + CHR(13) + CHR(10)   
           
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B3S",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B3S_SUSEP",;					  	  // Campo
			"C",;								// Tipo
			 6,;								// Tamanho
			 0,;								// Decimal
			"Reg. ANS",;		    	 	 	// Titulo
			"Reg. ANS",; 			 			// Titulo SPA
			"Reg. ANS",; 			 			// Titulo ENG
			"Registro ANS",;	 				// Descricao
			"Registro ANS",;					// Descricao SPA
			"Registro ANS",; 				    // Descricao ENG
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
			{"Registro ANS da Operadora."}})			// HELP 
    cTexto += 'Foi incluído o campo "B3S_SUSEP" com sucesso' + CHR(13) + CHR(10)    
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B3S",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B3S_ANO",;					  	  // Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Ano",;		    	 	 			// Titulo
			"Ano",; 			 				// Titulo SPA
			"Ano",; 			 				// Titulo ENG
			"Ano",;	 				    		// Descricao
			"Ano",;								// Descricao SPA
			"Ano",; 					 	    // Descricao ENG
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
			{"Ano do protocolo"}})			// HELP 
    cTexto += 'Foi incluído o campo "B3S_ANO" com sucesso' + CHR(13) + CHR(10)     
    
 
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B3S",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B3S_MES",;					  	  // Campo
			"C",;								// Tipo
			 2,;								// Tamanho
			 0,;								// Decimal
			"Mês",;		    	 	 			// Titulo
			"Mês",; 			 				// Titulo SPA
			"Mês",; 			 				// Titulo ENG
			"Mês",;	 				    		// Descricao
			"Mês",;								// Descricao SPA
			"Mês",; 					 	    // Descricao ENG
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
			{"Ano do protocolo"}})			// HELP 
    cTexto += 'Foi incluído o campo "B3S_MES" com sucesso' + CHR(13) + CHR(10)     


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B3S",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B3S_DIA",;					  	  // Campo
			"C",;								// Tipo
			 2,;								// Tamanho
			 0,;								// Decimal
			"Dia",;		    	 	 			// Titulo
			"Dia",; 			 				// Titulo SPA
			"Dia",; 			 				// Titulo ENG
			"Dia",;	 				    		// Descricao
			"Dia",;								// Descricao SPA
			"Dia",; 					 	    // Descricao ENG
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
			{"Dia do protocolo"}})			// HELP 
    cTexto += 'Foi incluído o campo "B3S_DIA" com sucesso' + CHR(13) + CHR(10) 
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B3S",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B3S_CODIGO",;					   // Campo
			"C",;								// Tipo
			 6,;								// Tamanho
			 0,;								// Decimal
			"Código",;		    	 	 		// Titulo
			"Código",; 			 				// Titulo SPA
			"Código",; 			 				// Titulo ENG
			"Código",;	 				    	// Descricao
			"Código",;							// Descricao SPA
			"Mês",; 					 	    // Descricao ENG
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
			"",;								  // When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Código sequencial diário."}})			// HELP 
    cTexto += 'Foi incluído o campo "B3S_CODIGO" com sucesso' + CHR(13) + CHR(10)     
    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos B3B                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOrdem := "01"
aAdd(aSX3,{	"B3B",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B3B_FILIAL",;					    // Campo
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
			{"Filial do sistema."}})	// HELP 
    cTexto += 'Foi incluído o campo "B3B_FILIAL" com sucesso' + CHR(13) + CHR(10)   
           
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B3B",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B3B_CODIGO",;					   // Campo
			"C",;								// Tipo
			 6,;								// Tamanho
			 0,;								// Decimal
			"Cód.Motiv",;		    	 	 	// Titulo
			"Cód.Motiv",; 			 			// Titulo SPA
			"Cód.Motiv",; 			 			// Titulo ENG
			"Código Motivo",;	 				// Descricao
			"Código Motivo",;					// Descricao SPA
			"Código Motivo",; 				    // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			'GETSX8Num("B3B","B3B_CODIGO")',;   // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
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
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Código do motivo."}})			// HELP 
    cTexto += 'Foi incluído o campo "B3B_CODIGO" com sucesso' + CHR(13) + CHR(10)   
    

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B3B",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B3B_DESCRI",;					   // Campo
			"C",;								// Tipo
			 30,;								// Tamanho
			 0,;								// Decimal
			"Desc.Motiv",;		    	 	 	// Titulo
			"Desc.Motiv",; 			 			// Titulo SPA
			"Desc.Motiv",; 			 			// Titulo ENG
			"Descrição Motivo",; 				// Descricao
			"Descrição Motivo",;				// Descricao SPA
			"Descrição Motivo",;			    // Descricao ENG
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
			{"Descrição motivo."}})			// HELP 
    cTexto += 'Foi incluído o campo "B3B_DESCRI" com sucesso' + CHR(13) + CHR(10) 
    
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B3B",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B3B_GERPRO",;					   // Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Gera Protoc.",;	    	 	 	// Titulo
			"Gera Protoc.",; 		 			// Titulo SPA
			"Gera Protoc.",; 		 			// Titulo ENG
			"Gera Protocolo",; 			  		// Descricao
			"Gera Protocolo",;			  		// Descricao SPA
			"Gera Protocolo",;			  	  // Descricao ENG
			"@!",;        						// Picture           			
			"Vazio() .Or. Pertence('01')",;		// Valid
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
			"0=Não;1=Sim",;	 					// CBox
			"0=Não;1=Sim",;	 					// CBox SPA
			"0=Não;1=Sim",;						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Indica se gera protocolo no ",;
			"padrão RN 395 no Atendimento TMK."}})		// HELP 
			
    cTexto += 'Foi incluído o campo "B3B_DESCRI" com sucesso' + CHR(13) + CHR(10) 
    */
                        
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
@since   28/06/16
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
@since   28/06/16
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
@since   28/06/16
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


aAdd( aSX2,{	'B4I',; //X2_CHAVE
				cPath,; //X2_PATH
				'B4I'+cEmpr,; //X2_ARQUIVO
				'Repostas RN 395',; //X2_NOME
				'Repostas RN 395',; //X2_NOMESPA
				'Repostas RN 395',; //X2_NOMEENG
				NIL,; //X2_DELET
				'C',; //X2_MODO
				NIL,; //X2_TTS
				NIL,; //X2_ROTINA
				'N',; //X2_PYME
				'B4I_FILIAL+B4I_PROTOC+B4I_SEQUEN',; //X2_UNICO
				NIL,; //X2_MODOEMP
				NIL,; //X2_MODOUN
				33} ) //X2_MODULO


aAdd( aSX2,{	'B4J',; //X2_CHAVE
				cPath,; //X2_PATH
				'B4J'+cEmpr,; //X2_ARQUIVO
				'Control Trans Web RN395',; //X2_NOME
				'Control Trans Web RN395',; //X2_NOMESPA
				'Control Trans Web RN395',; //X2_NOMEENG
				NIL,; //X2_DELET
				'C',; //X2_MODO
				NIL,; //X2_TTS
				NIL,; //X2_ROTINA
				'N',; //X2_PYME                       	
				'B4J_FILIAL+B4J_CODIGO',; //X2_UNICO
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
@since   28/06/16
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
AADD(aRegs,{"B4I","1","B4I_FILIAL+B4I_PROTOC+B4I_SEQUEN","Protocolo+Sequencia","Protocolo+Sequencia","Protocolo+Sequencia","U"," ","          ","S"})
AADD(aRegs,{"B4J","1","B4J_FILIAL+B4J_CODIGO","Codigo","Codigo","Codigo","U"," ","          ","S"})
AADD(aRegs,{"BQV","5","BQV_FILIAL+BQV_NRTROL","Trans.Online","Trans.Online","Trans.Online","U"," ","          ","S"})
AADD(aRegs,{"B00","5","B00_FILIAL+B00_NRTROL+B00_OPESOL","Trans.Online+Ope.Solic.","Trans.Online+Ope.Solic.","Trans.Online+Ope.Solic.","U"," ","          ","S"})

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


//-------------------------------------------------------------------
/*/{Protheus.doc} PLSAtuSXB 

Funcao de processamento da gravacao das consultas SXB	
@author  PLS TEAM
@version P11
@since   28/06/16
/*/
//-------------------------------------------------------------------
Static Function PLSAtuSXB()
Local aSXB   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
LOCAL cTexto	:= ''
aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ B00ANT                                                                     |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSXB,{ "B00ANT",; 		// Alias
			"1",;			// Tipo
			"01",;			// Sequencia
			"DB",;			// Coluna
			"Protocolo",;	// Desc Portugues
			"",;			// Desc Espanhol
			"",;			// Desc Ingles
			"B00"})			// Contem

aAdd(aSXB,{ "B00ANT",; // Alias
			"2",;		// Tipo
			"01",;		// Sequencia
			"01",;		// Coluna
			"Protocolo",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			''})		// Contem

aAdd(aSXB,{ "B00ANT",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"01",;		// Coluna
			"Protocolo",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"B00->B00_COD"})		// Contem       

aAdd(aSXB,{ "B00ANT",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"02",;		// Coluna
			"Data Protoc.",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			'B00->B00_DTPROT' } )		// Contem

aAdd(aSXB,{ "B00ANT",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"03",;		// Coluna
			"Hora Protoc",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			'Substr(B00->B00_HRPROT,1,2)+":"+Substr(B00->B00_HRPROT,3,2)'})		// Contem

aAdd(aSXB,{ "B00ANT",; // Alias
			"5",;		// Tipo
			"01",;		// Sequencia
			"",;		// Coluna
			"",;		// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"B00->B00_COD"})	// Contem


aAdd(aSXB,{ "B00ANT",; // Alias
			"6",;		// Tipo
			"01",;		// Sequencia
			"",;		// Coluna
			"",;		// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"B00->B00_MATRIC == BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)"})	// Contem
			
			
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

cTexto := "Foram alteradas/criadas as seguintes consultas: "+CHR(13)+CHR(10)+cTexto+CHR(13)+CHR(10) //

Return(cTexto) 



//-------------------------------------------------------------------
/*/{Protheus.doc} PLSAtuSXA


@author  PLS TEAM
@version P11
@since   28/06/16
/*/
//-------------------------------------------------------------------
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
      '4',; //XA_ORDEM
      'Informações Solic. Intercâmbio',; //XA_DESCRIC
      'Informações Solic. Intercâmbio',; //XA_DESCSPA
      'Informações Solic. Intercâmbio',; //XA_DESCENG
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