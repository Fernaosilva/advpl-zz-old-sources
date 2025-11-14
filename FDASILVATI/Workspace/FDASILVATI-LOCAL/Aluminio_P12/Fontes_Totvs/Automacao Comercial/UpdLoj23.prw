#INCLUDE "PROTHEUS.CH"   
#INCLUDE "UPDLOJ23.CH"

Static aRecnoSM0 := {}

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³UpdLoj20	 ³Autor  ³ Vendas Cliente       ³ Data ³ 09/10/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria os campos:          								  ³±±
±±           ³           LQ_TPORC, LQ_NUMORC                              ³±±
±±           ³           L1_TPORC, L1_NUMORC                              ³±±
±±           ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGALOJA                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UpdLoj23()
Local cMsg 		:= ""			// Mensagem de abertura do update

cArqEmp := "SIGAMAT.emp"
__cInterNet := NIL

Private cMessage	:= ""	
Private aArqUpd		:= {}
Private aREOPEN		:= {}
Private oMainWnd

Set Delete On

cMsg += STR0001			// "Este programa tem como objetivo ajustar os dicionários de dados em função do FNC 25752008. "
cMsg += STR0002			// "Esta rotina deve ser processada em modo exclusivo! "
cMsg += STR0003			// "Faça um backup dos dicionários e base de dados antes do processamento!"

oMainWnd 			:= MSDIALOG():Create()
oMainWnd:cName		:= "oMainWnd"
oMainWnd:cCaption	:= STR0004		// "FNC 25752008"
oMainWnd:nLeft 		:= 0
oMainWnd:nTop 		:= 0
oMainWnd:nWidth 	:= 640
oMainWnd:nHeight 	:= 460
oMainWnd:lShowHint 	:= .F.
oMainWnd:lCentered 	:= .T.
oMainWnd:bInit := {|| If( Aviso( STR0005 , cMsg, { STR0006, STR0007 }, 2 ) == 2 , ;		// "Atualizador de Base", "Cancelar", "Prosseguir"   
								( Processa({|lEnd| ModProc(@lEnd)} , STR0005 ), oMainWnd:End() ), ;		// "Atualizador de Base"
								( MsgAlert( STR0008 ), oMainWnd:End() ) ) }		// "Operaçao cancelada!"

oMainWnd:Activate()
	
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ModProc    ³Autor  ³ Vendas Cliente       ³ Data ³ 13/12/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chamada para a criacao dos dicionarios para todas as       ³±±
±±³          ³ empresas e filiais                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ModProc(lEnd)
Local cTexto    := '' 				// Exibira o log ao final do processo
Local cFile     :="" 				// Nome do arquivo, caso o usuario deseje salvar o log das operacoes
Local cMask     := STR0009 			// "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0				// Contador para laco
Local nX        := 0	            // Contador para laco			
Local lOpen     := .F. 				// Retorna se conseguiu acesso exclusivo a base de dados

/********************************************************************************************
Inicia o processamento.
********************************************************************************************/
IncProc( STR0010 )			// "Verificando integridade dos dicionários..."
Conout( STR0010 )			// "Verificando integridade dos dicionários..."

If ( lOpen := MyOpenSm0Ex() )

	DbSelectArea("SM0")
	dbGotop()
	While !Eof() 
  		If ( nI := Ascan( aRecnoSM0, {|x| x[2] == M0_CODIGO} ) ) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			aAdd(aRecnoSM0,{Recno(),M0_CODIGO,{}})
			nI := Len(aRecnoSM0)
		EndIf
		
		aAdd( aRecnoSM0[nI,3], FWGETCODFILIAL )
		
		dbSkip()
	EndDo	
		
	If lOpen
		For nI := 1 To Len(aRecnoSM0)
			
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(3) 
			RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL,,,'FRT')
			lMsFinalAuto := .F.


			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0011 +SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)		// "Empresa : "

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ProcRegua(nI)
			IncProc( STR0011 +SM0->M0_CODIGO+SM0->M0_NOME )					// "Empresa : "


			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( dtoc( Date() )+" "+Time()+" "+ STR0012 )			// "Inicio - Dicionario de Dados"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0012)		  		// "Inicio - Dicionario de Dados"
			cTexto += STR0013 +CHR(13)+CHR(10)							// "Analisando Dicionario de Dados..."
			
			ModAtuSIX()
			ModAtuSX3()
			ModAtuSX5(nI)
		
			IncProc( dtoc( Date() )+" "+Time()+" "+ STR0014 )			// "Fim - Dicionario de Dados"      
			Conout( dtoc( Date() )+" "+Time()+" "+ STR0014 )			// "Fim - Dicionario de Dados" 			

			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc( dtoc( Date() )+" "+Time()+" "+ STR0015 +aArqUpd[nx])	// "Inicio Atualizando Estruturas "
				Conout( dtoc( Date() )+" "+Time()+" "+ STR0015 +aArqUpd[nx])		// "Inicio Atualizando Estruturas "
				cTexto += STR0016 +aArqUpd[nx]+"]"+CHR(13)+CHR(10)					// "Atualizando estruturas. Aguarde... ["
				If Select(aArqUpd[nx])>0
					DbSelectArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					// "Atencao!", "Ocorreu um erro desconhecido durante a atualizacao da tabela : ", ". Verifique a integridade do dicionario e da tabela.", "Continuar"
					Aviso(STR0017, STR0018 + aArqUpd[nx] + STR0019 ,{STR0020},2)
					cTexto += STR0021 +aArqUpd[nx] +CHR(13)+CHR(10)				// "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
				EndIf
				IncProc( dtoc( Date() )+" "+Time()+" "+STR0022 +aArqUpd[nx])		// "Fim Atualizando Estruturas "
				Conout( dtoc( Date() )+" "+Time()+" "+STR0022+aArqUpd[nx])			// "Fim Atualizando Estruturas "
			Next nX

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Chamar o alias de todas as tabelas alteradas para forçar a criação  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( dtoc( Date() )+" "+Time()+" "+ STR0023 )			// "Inicio - Abrindo Tabelas"
			Conout( dtoc( Date() )+" "+Time()+" "+ STR0023 )			// "Inicio - Abrindo Tabelas"
			IncProc( dtoc( Date() )+" "+Time()+" "+ STR0024 )   		// "Fim - Abrindo Tabelas"
			Conout( dtoc( Date() )+" "+Time()+" "+ STR0024 ) 			// "Fim - Abrindo Tabelas"
			
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		   
		If lOpen
			IncProc( dtoc( Date() )+" "+Time()+" "+ STR0025 ) 		// "Atualização Concluída." 
			Conout( dtoc( Date() )+" "+Time()+" "+ STR0025 ) 	   		// "Atualização Concluída." 
			
			cTexto := STR0026 +CHR(13)+CHR(10)+cTexto					// "Log da Atualização "
			__cFileLog := MemoWrite(Criatrab(,.F.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0027  From 3,0 to 340,417 PIXEL		// "Atualizacao Concluída."
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
			
		EndIf
	EndIf
EndIf 	

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MyOpenSM0Ex³Autor  ³ Vendas Cliente       ³ Data ³ 13/12/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua a manutenção da tabela SX3                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ModAtuSX3()
Local nI        := 0    	//Controle de loop
Local nJ		:= 0		//Controle de loop
Local aSX3      := {}		//Array com os campos a incluir no SX3
Local cOrdem	:= ""		//Ordem para a tabela SLG - Cadastro de Estacoes
Local aEstrut:= { 	"X3_ARQUIVO",	"X3_ORDEM",		"X3_CAMPO",		"X3_TIPO"   ,;
					"X3_TAMANHO",	"X3_DECIMAL",	"X3_TITULO",	"X3_TITSPA",;
					"X3_TITENG" ,	"X3_DESCRIC",	"X3_DESCSPA",	"X3_DESCENG",;
					"X3_PICTURE",	"X3_VALID"  ,	"X3_USADO"  ,	"X3_RELACAO",;
					"X3_F3"     ,	"X3_NIVEL"  ,	"X3_RESERV" ,	"X3_CHECK"  ,;
					"X3_TRIGGER",	"X3_PROPRI" ,	"X3_BROWSE" ,	"X3_VISUAL" ,;
					"X3_CONTEXT",	"X3_OBRIGAT",	"X3_VLDUSER",	"X3_CBOX"   ,;
					"X3_CBOXSPA",	"X3_CBOXENG",	"X3_PICTVAR",	"X3_WHEN"   ,;
					"X3_INIBRW" ,	"X3_GRPSXG" ,	"X3_FOLDER",	"X3_PYME"}
					
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtendo a Proxima Ordem disponivel na tabela  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("SLQ"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SLQ"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ verifica se o campo ja' existe na tabela	  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("LQ_TPORC"))     
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela SBI             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SLQ",;								   		   		//Arquivo
				cOrdem				,;				  		  		//Ordem
				"LQ_TPORC"			,;		   					 	//Campo
				"C"					,;							   	//Tipo
				1 					,;					 			//Tamanho
				0					,;					 			//Decimal
				"Tipo de Orc"		,;								//Titulo
				"Tipo de Orc"		,;	 							//Titulo SPA
				"Tipo de Orc"   	,;	  							//Titulo ENG
				"Define o tipo do Orçamento",;			 			//Descricao
				"Define o tipo do Orçamento",;						//Descricao SPA
				"Define o tipo do Orçamento",;						//Descricao ENG
				"@!"				,;								//Picture
				"",;											  	//VALID
				"€€€€€€€€€€€€€€€"	,; 								//USADO
				"",;					  							//RELACAO - default
				"",;					 							//F3
				1,;											   		//NIVEL
				"’A",;			   									//RESERV
				"",;					 							//CHECK
				"",;												//TRIGGER
				"",;					  							//PROPRI
				"N",;					 							//BROWSE
				"A",;												//VISUAL
				"R",;				   								//CONTEXT
				"",;												//OBRIGAT
				"",;												//VLDUSER
				"",;												//CBOX
				"",;				   								//CBOX SPA
				"",;					  							//CBOX ENG
				"",;												//PICTVAR
				"",;												//WHEN
				"",;					  							//INIBRW
				"",;												//SXG
				"",;				  								//FOLDER
				"S"})												//PYME
		                                                                           
	ProcRegua(Len(aSX3))
	SX3->(DbSetOrder(2))
			
	For nI := 1 To Len(aSX3)
		If !Empty(aSX3[nI][1])
			If SX3->(!DbSeek(aSX3[nI,3]))
				lSX3	:= .T.
				RecLock("SX3",.T.)     
				
				aAdd(aArqUpd,aSX3[nI,1])
				
				For nJ := 1 To Len(aSX3[nI])
					If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] <> NIL
						FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
					EndIf
				Next nJ
				DbCommit()
				MsUnLock()
				IncProc()
			Endif
		EndIf
	Next nI
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtendo a Proxima Ordem disponivel na tabela  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("SLQ"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SLQ"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ verifica se o campo ja' existe na tabela	  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("LQ_NUMORC"))     
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela SBI             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SLQ",;								   		   		//Arquivo
				cOrdem				,;				  		  		//Ordem
				"LQ_NUMORC"			,;		   					 	//Campo
				"C"					,;							   	//Tipo
				10 					,;					 			//Tamanho
				0					,;					 			//Decimal
				"Numero DAV"		,;								//Titulo
				"Numero DAV"		,;	 							//Titulo SPA
				"Numero DAV" 	  	,;	  							//Titulo ENG
				"Define o numero da DAV",;				 			//Descricao
				"Define o numero da DAV",;							//Descricao SPA
				"Define o numero da DAV",;							//Descricao ENG
				"@!"				,;								//Picture
				"",;											  	//VALID
				"€€€€€€€€€€€€€€ ",;	   								//USADO
				"",;					  							//RELACAO - default
				"",;					 							//F3
				1,;											   		//NIVEL
				"’A",;			   									//RESERV
				"",;					 							//CHECK
				"",;												//TRIGGER
				"",;					  							//PROPRI
				"S",;					 							//BROWSE
				"V",;												//VISUAL
				"R",;				   								//CONTEXT
				"",;												//OBRIGAT
				"",;												//VLDUSER
				"",;												//CBOX
				"",;				   								//CBOX SPA
				"",;					  							//CBOX ENG
				"",;												//PICTVAR
				"",;												//WHEN
				"",;					  							//INIBRW
				"",;												//SXG
				"",;				  								//FOLDER
				"S"})												//PYME
		                                                                           
	ProcRegua(Len(aSX3))
	SX3->(DbSetOrder(2))
			
	For nI := 1 To Len(aSX3)
		If !Empty(aSX3[nI][1])
			If SX3->(!DbSeek(aSX3[nI,3]))
				lSX3	:= .T.
				RecLock("SX3",.T.)     
				
				aAdd(aArqUpd,aSX3[nI,1])
				
				For nJ := 1 To Len(aSX3[nI])
					If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] <> NIL
						FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
					EndIf
				Next nJ
				DbCommit()
				MsUnLock()
				IncProc()
			Endif
		EndIf
	Next nI
Else
	RecLock("SX3",.F.)     
	SX3->X3_BROWSE 	:= "S"
	SX3->X3_USADO	:= "€€€€€€€€€€€€€€ "
	DbCommit()
	MsUnLock()	
Endif




//___________________________________________________

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtendo a Proxima Ordem disponivel na tabela  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("SL1"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SL1"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ verifica se o campo ja' existe na tabela	  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("L1_TPORC"))     
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela SBI             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SL1",;								   		   		//Arquivo
				cOrdem				,;				  		  		//Ordem
				"L1_TPORC"			,;		   					 	//Campo
				"C"					,;							   	//Tipo
				1 					,;					 			//Tamanho
				0					,;					 			//Decimal
				"Tipo de Orc"		,;								//Titulo
				"Tipo de Orc"		,;	 							//Titulo SPA
				"Tipo de Orc"   	,;	  							//Titulo ENG
				"Define o tipo do Orçamento",;			 			//Descricao
				"Define o tipo do Orçamento",;						//Descricao SPA
				"Define o tipo do Orçamento",;						//Descricao ENG
				"@!"				,;								//Picture
				"",;											  	//VALID
				"€€€€€€€€€€€€€€€",;	   								//USADO
				"",;					  							//RELACAO - default
				"",;					 							//F3
				1,;											   		//NIVEL
				"’A",;			   									//RESERV
				"",;					 							//CHECK
				"",;												//TRIGGER
				"",;					  							//PROPRI
				"N",;					 							//BROWSE
				"A",;												//VISUAL
				"R",;				   								//CONTEXT
				"",;												//OBRIGAT
				"",;												//VLDUSER
				"",;												//CBOX
				"",;				   								//CBOX SPA
				"",;					  							//CBOX ENG
				"",;												//PICTVAR
				"",;												//WHEN
				"",;					  							//INIBRW
				"",;												//SXG
				"",;				  								//FOLDER
				"S"})												//PYME
		                                                                           
	ProcRegua(Len(aSX3))
	SX3->(DbSetOrder(2))
			
	For nI := 1 To Len(aSX3)
		If !Empty(aSX3[nI][1])
			If SX3->(!DbSeek(aSX3[nI,3]))
				lSX3	:= .T.
				RecLock("SX3",.T.)     
				
				aAdd(aArqUpd,aSX3[nI,1])
				
				For nJ := 1 To Len(aSX3[nI])
					If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] <> NIL
						FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
					EndIf
				Next nJ
				DbCommit()
				MsUnLock()
				IncProc()
			Endif
		EndIf
	Next nI
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtendo a Proxima Ordem disponivel na tabela  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("SL1"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SL1"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ verifica se o campo ja' existe na tabela	  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("L1_NUMORC"))     
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela SBI             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SL1",;								   		   		//Arquivo
				cOrdem				,;				  		  		//Ordem
				"L1_NUMORC"			,;		   					 	//Campo
				"C"					,;							   	//Tipo
				10 					,;					 			//Tamanho
				0					,;					 			//Decimal
				"Numero DAV"		,;								//Titulo
				"Numero DAV"		,;	 							//Titulo SPA
				"Numero DAV"	   	,;	  							//Titulo ENG
				"Define o numero da DAV",;				 			//Descricao
				"Define o numero da DAV",;							//Descricao SPA
				"Define o numero da DAV",;							//Descricao ENG
				"@!"				,;								//Picture
				"",;											  	//VALID
				"€€€€€€€€€€€€€€ ",;	   								//USADO
				"",;					  							//RELACAO - default
				"",;					 							//F3
				1,;											   		//NIVEL
				"’A",;			   									//RESERV
				"",;					 							//CHECK
				"",;												//TRIGGER
				"",;					  							//PROPRI
				"S",;					 							//BROWSE
				"V",;												//VISUAL
				"R",;				   								//CONTEXT
				"",;												//OBRIGAT
				"",;												//VLDUSER
				"",;												//CBOX
				"",;				   								//CBOX SPA
				"",;					  							//CBOX ENG
				"",;												//PICTVAR
				"",;												//WHEN
				"",;					  							//INIBRW
				"",;												//SXG
				"",;				  								//FOLDER
				"S"})												//PYME
		                                                                           
	ProcRegua(Len(aSX3))
	SX3->(DbSetOrder(2))
			
	For nI := 1 To Len(aSX3)
		If !Empty(aSX3[nI][1])
			If SX3->(!DbSeek(aSX3[nI,3]))
				lSX3	:= .T.
				RecLock("SX3",.T.)     
				
				aAdd(aArqUpd,aSX3[nI,1])
				
				For nJ := 1 To Len(aSX3[nI])
					If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] <> NIL
						FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
					EndIf
				Next nJ
				DbCommit()
				MsUnLock()
				IncProc()
			Endif
		EndIf
	Next nI
Endif



Return Nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MyOpenSM0Ex³Autor  ³ Vendas Cliente       ³ Data ³ 13/12/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MyOpenSM0Ex()
Local lOpen := .F. 
Local nLoop := 0 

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
	Aviso( STR0017 , STR0028 , { STR0029  }, 2 )		// "Atencao !","Nao foi possivel a abertura da tabela de empresas de forma exclusiva !",ok 
EndIf

Return lOpen
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ModAtuSX5  ³Autor  ³ Vendas Cliente       ³ Data ³ 18/03/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua a manutenção da tabela SX5                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ModAtuSX5(nI)
Local aSX5   := {}							//Array que contem as informacoes das tabelas
Local aSX5Comp:= {}							//Guarda registros compartilhados que serao substituidos por exclusivos
Local aEstrut:= {}							//Array que contem a estrutura da tabela SX2
Local i      := 0							//Contador para laco
Local j      := 0							//Contador para laco
Local cAlias := ''     						//Nome da tabela
Local nDavAtu:= 1 							//Guarda numeracao DAV atual
Local nPreAtu:= 1							//Guarda numeracao PRE atual    

aEstrut:= {"X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona as informacoes das tabelas num array, para trabalho posterior³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSX5Comp,{	Space(FWSizeFilial()),; 							//Filial
			"01",;							//Tabela
			"DAV",})						//Chave
			
aAdd(aSX5Comp,{	Space(FWSizeFilial()),; 							//Filial
			"01",;							//Tabela
			"PRE"})
			
			
DbSelectArea("SX5")
SX5->( DbSetOrder(1) )						

// Guarda numeracao atual			 
For i := 1 To Len(aSX5Comp)
	If SX5->( dbSeek(aSX5Comp[i,1]+aSX5Comp[i,2]+aSX5Comp[i,3]) ) 
		If aSX5Comp[i,3] == "DAV"
			nDavAtu := Val(X5Descri()) // Guarda numeracao atual
		ElseIf aSX5Comp[i,3] == "PRE"
			nPreAtu := Val(X5Descri()) // Guarda numeracao atual
		EndIf
	EndIf
Next i

nDavAtu := StrZero(nDavAtu, 10)
nPreAtu := StrZero(nPreAtu, 10)

For i := 1 To Len(aRecnoSM0[nI][3])
	aAdd(aSX5,{	aRecnoSM0[nI][3][i],; 							//Filial
			"01",;							//Tabela
			"DAV",;							//Chave
			nDavAtu,;						//Descricao
			nDavAtu,;						//Descricao SPA
			nDavAtu })						//Descricao ENG		
	aAdd(aSX5,{	aRecnoSM0[nI][3][i],; 					  			//Filial
			"01",;							//Tabela
			"PRE",;							//Chave
			nPreAtu,;						//Descricao
			nPreAtu,;						//Descricao SPA
			nPreAtu })						//Descricao ENG			
Next i

ProcRegua(Len(aSX5))

// Realiza inclusao dos registros
For i := 1 To Len(aSX5)
	If !Empty(aSX5[i][2])
		If SX5->( !dbSeek(aSX5[i,1]+aSX5[i,2]+aSX5[i,3]) )
			If !("SX5"$cAlias)
				cAlias += "SX5"+"/"
			EndIf
			RecLock("SX5",.T.) //Adiciona registro
			For j:=1 To Len(aSX5[i])
				If FieldPos(aEstrut[j]) > 0
					FieldPut(FieldPos(aEstrut[j]),aSX5[i,j])
				EndIf
			Next j
			MsUnLock()     
			IncProc("Atualizando Dicionario de Arquivos...")
		EndIf
	EndIf
Next i 

// Tratamento para deletar os registros compartilhados E duplicados, para caso ja tenha sido rodado este upd e duplicado registros
For i := 1 To Len(aSX5Comp)
	DbGoTop() 
	While (!EOF() .AND. SX5->( dbSeek(aSX5Comp[i,1]+aSX5Comp[i,2]+aSX5Comp[i,3])))
		RecLock("SX5",.F.)
		dbDelete()
	 	MsUnLock()
	EndDo  
Next i

Return(Nil)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ModAtuSIX  ³Autor  ³ Vendas Cliente       ³ Data ³ 22/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua a manutenção da tabela SIX                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ModAtuSIX()

Local lSIX   	:= .F.
Local lNew   	:= .F.
Local aSIX   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
Local cAlias 	:= ''
Local lDelInd   := .F.
                  
//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSIX com os indices a serem criados. Utilize a mesma ordem indicada na      ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut	 := {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indice da tabela de amarracao da Medicao x Multas     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSIX,{"SL1","D","L1_FILIAL+L1_TPORC+L1_NUMORC","Tp.Orc+Nr.Orcam","Tp.Orc+Nr.Orcam","Tp.Orc+Nr.Orcam","S","","","N"})
	
dbSelectArea("SIX")
dbSetOrder(1)

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !dbSeek(aSIX[i,1]+aSIX[i,2])
			lNew:= .T.
		Else
			lNew:= .F.
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco			
		EndIf
		
		If lNew.Or.UPPER(Alltrim(aSIX[i,3]))!=UPPER(AllTrim(CHAVE))
			aAdd(aArqUpd,aSIX[i,1])		
			lSIX := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias += aSIX[i,1]+"/"
			EndIf
	
			RecLock("SIX",lNew)
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
		EndIf 
		#IFDEF TOP  
			If lDelInd
				TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			Endif	
		#ENDIF			
	EndIf
Next i

Return Nil
