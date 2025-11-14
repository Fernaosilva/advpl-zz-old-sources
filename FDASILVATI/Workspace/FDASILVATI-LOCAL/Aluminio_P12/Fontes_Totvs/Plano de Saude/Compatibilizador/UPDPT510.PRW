#Include "PROTHEUS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} UPDPT510
Compatibilizador para criacao de campos PTU A510/A515

@author  PLS TEAM
@version P11
@since    23.05.16
/*/
//-------------------------------------------------------------------
User Function UPDPT510()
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
Private cFNC      := "MSAU-254"
Private cRef      := "Campos PTU A510/A515  "
Private cRef1     := "Baixa de Faturas de Intercâmbio no Sistema de Inadimplência"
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
@since    23.05.16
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
	
		cTexto += PlsAtuSX3()
		cTexto += Replicate("-",50)+CHR(13)+CHR(10)  
		
		//------------------------------------
		// Atualiza o dicionário SX6
		//------------------------------------
		cTexto += FSAtuSX6()
		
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
@since    23.05.16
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
SX3->(MsSeek("BTO"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BTO"
	
	cOrdem := Soma1(SX3->X3_ORDEM,2)
	AADD(aSX3,{"BTO",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"BTO_STTIT",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			1,;						  		// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Status Titulo",; 				// X3_TITULO
			"Status Titulo",; 				// X3_TITSPA
			"Status Titulo",; 				// X3_TITENG
			"Status Titulo A510",;    		// X3_DESCRIC
			"Status Titulo A510",; 			// X3_DESCSPA
			"Status Titulo A510",;    		// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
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
			"0=Não comunicado;1=Comunicação OK;2=Comunicado com erro",;// X3_CBOX
			"0=Não comunicado;1=Comunicação OK;2=Comunicado com erro",;// X3_CBOXSPA
			"0=Não comunicado;1=Comunicação OK;2=Comunicado com erro",;// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"1",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Status do titulo A510."}})	// HELP 
	cTexto += 'Foi incluído o campo "BTO_STTIT" com sucesso' + CHR(13) + CHR(10) 
	
	cOrdem := Soma1(SX3->X3_ORDEM,2)
	AADD(aSX3,{"BTO",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"BTO_STTP1",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			1,;						  		// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Stat Parc 1",; 				// X3_TITULO
			"Stat Parc 1",; 				// X3_TITSPA
			"Stat Parc 1",; 				// X3_TITENG
			"Status Parcial 1 A510",;    	// X3_DESCRIC
			"Status Parcial 1 A510",; 		// X3_DESCSPA
			"Status Parcial 1 A510",;    	// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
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
			"0=Não comunicado;1=Comunicação OK;2=Comunicado com erro",;// X3_CBOX
			"0=Não comunicado;1=Comunicação OK;2=Comunicado com erro",;// X3_CBOXSPA
			"0=Não comunicado;1=Comunicação OK;2=Comunicado com erro",;// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"1",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Status de exportação PTU A510 Parcial 1."}})	// HELP 
	cTexto += 'Foi incluído o campo "BTO_STTP1" com sucesso' + CHR(13) + CHR(10) 
	
	cOrdem := Soma1(SX3->X3_ORDEM,2)
	AADD(aSX3,{"BTO",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"BTO_STTP2",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			1,;						  		// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Stat Parc 2",; 				// X3_TITULO
			"Stat Parc 2",; 				// X3_TITSPA
			"Stat Parc 2",; 				// X3_TITENG
			"Status Parcial 2 A510",;		// X3_DESCRIC
			"Status Parcial 2 A510",;		// X3_DESCSPA
			"Status Parcial 2 A510",;		// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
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
			"0=Não comunicado;1=Comunicação OK;2=Comunicado com erro",;// X3_CBOX
			"0=Não comunicado;1=Comunicação OK;2=Comunicado com erro",;// X3_CBOXSPA
			"0=Não comunicado;1=Comunicação OK;2=Comunicado com erro",;// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"1",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Status de exportação PTU A510 Parcial 2."}})	// HELP 
	cTexto += 'Foi incluído o campo "BTO_STTP2" com sucesso' + CHR(13) + CHR(10) 
	
	cOrdem := Soma1(SX3->X3_ORDEM,2)
	AADD(aSX3,{"BTO",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"BTO_STTCO",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			1,;						  		// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Stat Comp",; 				// X3_TITULO
			"Stat Comp",; 				// X3_TITSPA
			"Stat Comp",; 				// X3_TITENG
			"Status Complementar A510",;   	// X3_DESCRIC
			"Status Complementar A510",;		// X3_DESCSPA
			"Status Complementar A510",;   	// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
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
			"0=Não comunicado;1=Comunicação OK;2=Comunicado com erro",;// X3_CBOX
			"0=Não comunicado;1=Comunicação OK;2=Comunicado com erro",;// X3_CBOXSPA
			"0=Não comunicado;1=Comunicação OK;2=Comunicado com erro",;// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"1",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Status de exportação PTU A510 Complementar."}})	// HELP 
	cTexto += 'Foi incluído o campo "BTO_STTCO" com sucesso' + CHR(13) + CHR(10) 
EndIf     
              
SX3->(DbSetOrder(1))
SX3->(MsSeek("BRJ"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BRJ"
	
	cOrdem := Soma1(SX3->X3_ORDEM,2)
	AADD(aSX3,{"BRJ",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"BRJ_STTP1",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			1,;						  		// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Stat Parc 1",; 				// X3_TITULO    
			"Stat Parc 1",; 				// X3_TITSPA    
			"Stat Parc 1",; 				// X3_TITENG    
			"Status Parcial 1 A510",;    	// X3_DESCRIC   
			"Status Parcial 1 A510",; 		// X3_DESCSPA   
			"Status Parcial 1 A510",;    	// X3_DESCENG   
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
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
			"0=Não comunicado;1=Comunicação OK;2=Comunicado com erro",;// X3_CBOX
			"0=Não comunicado;1=Comunicação OK;2=Comunicado com erro",;// X3_CBOXSPA
			"0=Não comunicado;1=Comunicação OK;2=Comunicado com erro",;// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"1",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Status de exportação PTU A510 Parcial 1."}})	// HELP 
	cTexto += 'Foi incluído o campo "BRJ_STTP1" com sucesso' + CHR(13) + CHR(10) 
	
	cOrdem := Soma1(SX3->X3_ORDEM,2)
	AADD(aSX3,{"BRJ",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"BRJ_STTP2",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			1,;						  		// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Stat Parc 2",; 				// X3_TITULO      
			"Stat Parc 2",; 				// X3_TITSPA      
			"Stat Parc 2",; 				// X3_TITENG      
			"Status Parcial 2 A510",;		// X3_DESCRIC     
			"Status Parcial 2 A510",;		// X3_DESCSPA     
			"Status Parcial 2 A510",;		// X3_DESCENG     
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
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
			"0=Não comunicado;1=Comunicação OK;2=Comunicado com erro",;// X3_CBOX
			"0=Não comunicado;1=Comunicação OK;2=Comunicado com erro",;// X3_CBOXSPA
			"0=Não comunicado;1=Comunicação OK;2=Comunicado com erro",;// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"1",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Status de exportação PTU A510."}})	// HELP 
	cTexto += 'Foi incluído o campo "BRJ_STTP2" com sucesso' + CHR(13) + CHR(10) 
	
	cOrdem := Soma1(SX3->X3_ORDEM,2)
	AADD(aSX3,{"BRJ",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"BRJ_STTCO",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			1,;						  		// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Stat Comp",; 				// X3_TITULO                
			"Stat Comp",; 				// X3_TITSPA                
			"Stat Comp",; 				// X3_TITENG                
			"Status Complementar A510",;   	// X3_DESCRIC           
			"Status Complementar A510",;		// X3_DESCSPA       
			"Status Complementar A510",;   	// X3_DESCENG           
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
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
			"0=Não comunicado;1=Comunicação OK;2=Comunicado com erro",;// X3_CBOX
			"0=Não comunicado;1=Comunicação OK;2=Comunicado com erro",;// X3_CBOXSPA
			"0=Não comunicado;1=Comunicação OK;2=Comunicado com erro",;// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"1",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Status de exportação PTU A510."}})	// HELP 
	cTexto += 'Foi incluído o campo "BRJ_STTCO" com sucesso' + CHR(13) + CHR(10) 
	
	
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
  
//-------------------------------------------------------------------
/*/{Protheus.doc} MyOpenSM0Ex
Efetua a abertura do SM0 exclusivo 

@author  PLS TEAM
@version P11
@since    23.05.16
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
@since    23.05.16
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

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX6
Função de processamento da gravação do SX6 - Parametros

@author TOTVS Protheus
@since  11/11/2016
@obs    Gerado por EXPORDIC - V.5.1.0.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX6()
Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''

aEstrut := { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI"}

DbSelectarea("SX6")
SX6->(DbSetOrder(1))

aAdd(aSX6,{xFilial("SX6"),; // Filial
	"MV_P510XSD",; // Var
	"C",; // Tipo
	"Nome do arquivo .xsd das transações PTU 510/515 ",;// Desc Portugues	
	"",;// Desc Espanhol
	"",;// Desc Ingles
	"",; // Desc1 Portugues
	"",; // Desc1 Espanhol
	"",; // Desc1 Ingles
	"",; // Desc2 Portugues
	"",; // Desc2 Espanhol
	"",; // Desc2 Ingles
	"mi_Transacoes-V1_00_00.xsd",; // Conteudo Portugues
	"",; // Conteudo Espanhol
	"",; // Conteudo Ingles
	"S" }) // Proprietario
	cTexto += 'SX6 - Foi criado / atualizado o parametro MV_P510XSD' + CHR(13) + CHR(10)

aAdd(aSX6,{xFilial("SX6"),; // Filial
	"MV_P510SEN",; // Var
	"C",; // Tipo
	"Senha WSDL para comunicação PTU 510/515",;// Desc Portugues	
	"",;// Desc Espanhol
	"",;// Desc Ingles
	"",; // Desc1 Portugues
	"",; // Desc1 Espanhol
	"",; // Desc1 Ingles
	"",; // Desc2 Portugues
	"",; // Desc2 Espanhol
	"",; // Desc2 Ingles
	"",; // Conteudo Portugues
	"",; // Conteudo Espanhol
	"",; // Conteudo Ingles
	"S" }) // Proprietario
	cTexto += 'SX6 - Foi criado / atualizado o parametro MV_P510SEN' + CHR(13) + CHR(10)
	
	
aAdd(aSX6,{xFilial("SX6"),; // Filial
	"MV_PTSOLBX",; // Var
	"C",; // Tipo
	"EndPoint do WS solicitarBaixaOperation",;// Desc Portugues	
	"",;// Desc Espanhol
	"",;// Desc Ingles
	"",; // Desc1 Portugues
	"",; // Desc1 Espanhol
	"",; // Desc1 Ingles
	"",; // Desc2 Portugues
	"",; // Desc2 Espanhol
	"",; // Desc2 Ingles
	"",; // Conteudo Portugues
	"",; // Conteudo Espanhol
	"",; // Conteudo Ingles
	"S" }) // Proprietario
	cTexto += 'SX6 - Foi criado / atualizado o parametro MV_PTSOLBX' + CHR(13) + CHR(10)

aAdd(aSX6,{xFilial("SX6"),; // Filial
	"MV_P510LOG",; // Var
	"L",; // Tipo
	"Log de envio e recebimento A510",;// Desc Portugues	
	"",;// Desc Espanhol
	"",;// Desc Ingles
	"",; // Desc1 Portugues
	"",; // Desc1 Espanhol
	"",; // Desc1 Ingles
	"",; // Desc2 Portugues
	"",; // Desc2 Espanhol
	"",; // Desc2 Ingles
	".F.",; // Conteudo Portugues
	"",; // Conteudo Espanhol
	"",; // Conteudo Ingles
	"S" }) // Proprietario
	cTexto += 'SX6 - Foi criado / atualizado o parametro MV_P510LOG' + CHR(13) + CHR(10)

	
	dbSetOrder(1)
	For i:= 1 To Len(aSX6)
		If !Empty(aSX6[i][2])
			lSX6 := .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf

			If !MsSeek(aSX6[i,1]+aSX6[i,2])
				RecLock("SX6",.T.)
				//cTexto += aSX6[i,2] + CHR(13) + CHR(10)
			Else
				RecLock("SX6",.F.)
			EndIf
			
			For j:=1 To Len(aSX6[i])
				If FieldPos(aEstrut[j])>0 .And. aSX6[i,j] != NIL
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
		EndIf
	Next i

	If lSX6
		AutoGrLog( CRLF + "Final da Atualização" + " SX6" + CRLF + cTexto +  Replicate( "-", 128 ) + CRLF )
	EndIf

Return cTexto