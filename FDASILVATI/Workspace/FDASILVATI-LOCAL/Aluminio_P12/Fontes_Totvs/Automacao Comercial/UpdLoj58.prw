#INCLUDE "PROTHEUS.CH"
#INCLUDE "UpdLoj58.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ UpdLoj58  ³Autor  ³ Vendas Cliente       ³ Data ³ 04/08/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria os campos E5_FORMAPG, F4_TIPOTES, FI_DOCBC, FI_DOCA,  ³±±
±±³          ³ FI_DOCFIS, FI_IVAFIS, FI_IINTFIS, FI_PERCFIS, FI_NCREDBC,  ³±±
±±³          ³ FI_NCREDA, FI_NCRED, FI_IVANCC, FI_IINTNCC, FI_PERCNCC,    ³±±
±±³          ³ FI_ULTREMI necessarios para o recebimento de titulos em    ³±±
±±³          ³ moeda diferente do padrao, venda com imposto interno na    ³±±
±±³          ³ impressora Hasar SMH/P-435F e a gravacao dos dados do      ³±±
±±³          ³ fechamento de caixa na impressora Hasar SMH/P-435F.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 

User Function UpdLoj58()
Local cMsg			:= ""

cArqEmp := "SIGAMAT.emp"
__cInterNet := Nil

Private cMessage	:= ""	
Private aArqUpd		:= {}
Private aREOPEN		:= {}
Private oMainWnd

Set Delete On

cMsg += STR0030			// "Esta FNC cria os campos necessários para o recebimento de títulos em moeda diferente do padrão. Venda com imposto
						// interno e a gravação dos dados da redução Z na impressora Hasar SMH/P-435F. "
cMsg += STR0002			// "Esta rotina deve ser processada em modo exclusivo! "
cMsg += STR0003			// "Faça um backup dos dicionários e base de dados antes do processamento!"

oMainWnd 			:= MSDIALOG():Create()
oMainWnd:cName		:= "oMainWnd"             
oMainWnd:cCaption	:= STR0004																				// "FNC 00000008261/2010"
oMainWnd:nLeft 		:= 0
oMainWnd:nTop 		:= 0
oMainWnd:nWidth 	:= 640
oMainWnd:nHeight 	:= 460
oMainWnd:lShowHint 	:= .F.
oMainWnd:lCentered 	:= .T.
oMainWnd:bInit		:= {|| If( Aviso( STR0005 , cMsg, { STR0006, STR0007 }, 2 ) == 2 , ;					// "Atualizador de Base", "Cancelar", "Prosseguir"   
								( Processa({|lEnd| ModProc(@lEnd)} , STR0005 ), oMainWnd:End() ), ;		// "Atualizador de Base"
								( MsgAlert( STR0008 ), oMainWnd:End() ) ) }								// "Operaçao cancelada!"

oMainWnd:Activate()
	
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ModProc   ³Autor  ³ Vendas Cliente       ³ Data ³ 18/03/08 ³±±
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
Local cFile     := "" 				// Nome do arquivo, caso o usuario deseje salvar o log das operacoes
Local cMask     := STR0009 			// "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0				// Contador para laco
Local nX        := 0	            // Contador para laco
Local aRecnoSM0 := {}			
Local lOpen     := .F. 				// Retorna se conseguiu acesso exclusivo a base de dados

/********************************************************************************************
Inicia o processamento.
********************************************************************************************/
IncProc( "Verificando integridade dos dicionários..." )
Conout( "Verificando integridade dos dicionários..." )

If ( lOpen := MyOpenSm0Ex() )

	DbSelectArea("SM0")
	dbGotop()
	While !Eof() 
  		If ( nI := Ascan( aRecnoSM0, {|x| x[2] == M0_CODIGO} ) ) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			aAdd(aRecnoSM0,{Recno(),M0_CODIGO,{}})
			nI := Len(aRecnoSM0)
		EndIf
		
		aAdd( aRecnoSM0[nI,3], SM0->M0_CODFIL )
		
		dbSkip()
	EndDo	
		
	If lOpen
		For nI := 1 To Len(aRecnoSM0)
			
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(2) 
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			lMsFinalAuto := .F.


			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ProcRegua(nI)
			IncProc( "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME )


			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( dtoc( Date() )+" "+Time()+" "+"Inicio - Dicionario de Dados" )
			Conout( dtoc( Date() )+" "+Time()+" "+"Inicio - Dicionario de Dados")
			cTexto += "Analisando Dicionario de Dados..."+CHR(13)+CHR(10)
		  
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o SX3                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
			ModAtuSX3()		    
			
			IncProc( dtoc( Date() )+" "+Time()+" "+"Fim - Dicionario de Dados" )
			Conout( dtoc( Date() )+" "+Time()+" "+"Fim - Dicionario de Dados" )

			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc( dtoc( Date() )+" "+Time()+" "+ "Inicio Atualizando Estruturas " +aArqUpd[nx])
				Conout( dtoc( Date() )+" "+Time()+" "+ "Inicio Atualizando Estruturas " +aArqUpd[nx])
				cTexto += "Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]"+CHR(13)+CHR(10)
				If Select(aArqUpd[nx])>0
					DbSelectArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso("Atencao!", "Ocorreu um erro desconhecido durante a atualizacao da tabela : " + aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela." ,{"Continuar"},2)
					cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : " +aArqUpd[nx] +CHR(13)+CHR(10)
				EndIf
				IncProc( dtoc( Date() )+" "+Time()+" "+"Fim Atualizando Estruturas "+aArqUpd[nx])
				Conout( dtoc( Date() )+" "+Time()+" "+"Fim Atualizando Estruturas "+aArqUpd[nx])
			Next nX

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Chamar o alias de todas as tabelas alteradas para forçar a criação  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( dtoc( Date() )+" "+Time()+" "+"Inicio - Abrindo Tabelas" )
			Conout( dtoc( Date() )+" "+Time()+" "+"Inicio - Abrindo Tabelas" )
			IncProc( dtoc( Date() )+" "+Time()+" "+"Fim - Abrindo Tabelas" )
			Conout( dtoc( Date() )+" "+Time()+" "+"Fim - Abrindo Tabelas" )
			
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		   
		If lOpen
			IncProc( dtoc( Date() )+" "+Time()+" "+"Atualização Concluída."  )
			Conout( dtoc( Date() )+" "+Time()+" "+"Atualização Concluída." )
			
			cTexto := "Log da Atualização " +CHR(13)+CHR(10)+cTexto
			__cFileLog := MemoWrite(Criatrab(,.F.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE "Atualizacao Concluída." From 3,0 to 340,417 PIXEL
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
±±³Fun‡„o    ³ModAtuSX3  ³Autor  ³ Vendas Cliente       ³ Data ³ 18/03/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua a manutenção da tabela SX3                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 

Static Function ModAtuSX3()
Local aSX3			:= {}		//Array com os campos a incluir no SX3
Local nJ			:= 0		//variaveis para loop na insersao do campo
Local nI			:= 0        //variaveis para loop na insersao do campo
Local aEstrut		:= {}		//Array com a estrutura do SX3
Local cOrdem        := ""       //Ordem para criacao do campo

aEstrut:= { 	"X3_ARQUIVO",	"X3_ORDEM",		"X3_CAMPO",		"X3_TIPO"   ,;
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
SX3->( dbSetOrder(2) )
If SX3->( !dbSeek( "E5_FORMAPG" ) )
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek( "SE5" + "Z", .T. ) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SE5"
		cOrdem  := Soma1(SX3->X3_ORDEM)
	EndIf

	AADD(aSX3,{	"SE5",;													// ARQUIVO
				cOrdem,;			  	  								// ORDEM
	           	"E5_FORMAPG",;   										// CAMPO
	           	"C",;			   										// TIPO
	           	5,;	     		 										// TAMANHO
	           	0,;					 									// DECIMAL
	           	"FORMA PAGTO",; 		 								// TITULO
	           	"FORMA PAGTO",; 										// TITULO SPA
	           	"FORMA PAGTO",; 	 									// TITULO ENG
			   	"FORMA DE PAGAMENTO",; 									// DESCRICAO
			   	"FORMA DE PAGAMENTO",;  								// DESCRICAO SPA
			   	"FORMA DE PAGAMENTO",;									// DESCRICAO ENG
			   	"@!",;	 												// PICTURE
			   	"",;  													// VALID
			   	"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá",;					   					// USADO
			   	"",;													// RELACAO - default
			   	"",;			 										// F3
			   	1,;										 				// NIVEL
			   	"å+",;									 				// RESERVADO
			   	"",;							 						// CHECK
			   	"",;													// TRIGGER
			   	"U",;					  								// PROPRI
			   	"N",;					 								// BROWSE
			   	"",;													// VISUAL
			   	"R",;				   									// CONTEXT
			   	"",;													// OBRIGAT
			   	"",;													// VLDUSER
			   	"",; 	  												// CBOX
			   	"",;													// CBOX SPA
			   	"",;													// CBOX ENG
			   	"",;													// PICTVAR
			   	"",;													// WHEN
			   	"",;					  								// INIBRW
			   	"",;													// SXG
			   	"",;				  									// FOLDER
			   	""})													// PYME
EndIf

If SX3->( !dbSeek( "F4_TIPOTES" ) )
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek( "SF4" + "Z", .T. ) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SF4"
		cOrdem  := Soma1(SX3->X3_ORDEM)
	EndIf

	AADD(aSX3,{	"SF4",;													// ARQUIVO
	           	cOrdem,;			  	  								// ORDEM
	           	"F4_TIPOTES",;   										// CAMPO
	           	"C",;			   										// TIPO
	           	1,;	     		 										// TAMANHO
	           	0,;					 									// DECIMAL
	           	"Incl./Discr",; 		 								// TITULO
	           	"Incl./Discr",; 										// TITULO SPA
	           	"Incl./Discr",; 	 									// TITULO ENG
			   	"Incluido ou Discriminado",;							// DESCRICAO
			   	"Incluido ou Discriminado",;							// DESCRICAO SPA
			   	"Incluido ou Discriminado",;							// DESCRICAO ENG
			   	"@!",; 													// PICTURE
			   	'PERTENCE("12 ")',;										// VALID
			   	"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇÇ",;					   					// USADO
			   	"",;													// RELACAO - default
			   	"",;			 										// F3
			   	1,;										 				// NIVEL
			   	"å+",;									 				// RESERVADO
			   	"",;							 						// CHECK
			   	"",;													// TRIGGER
			   	"U",;					  								// PROPRI
			   	"S",;					 								// BROWSE
			   	"",;													// VISUAL
			   	"R",;				   									// CONTEXT
			   	"",;													// OBRIGAT
			   	"",;													// VLDUSER
			   	"1=Incluido ;2=Discriminado ",;							// CBOX
			   	"1=Incluido ;2=Discriminado ",;							// CBOX SPA
			   	"1=Incluido ;2=Discriminado ",;							// CBOX ENG
				"",;													// PICTVAR
				"",;													// WHEN
				"",;					  								// INIBRW
				"",;													// SXG
				"",;				  									// FOLDER
				""})													// PYME
EndIf

If SX3->( !dbSeek( "FI_DOCA" ) )
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek( "SFI" + "Z", .T. ) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SFI"
		cOrdem  := Soma1(SX3->X3_ORDEM)
	EndIf

	AADD(aSX3,{	"SFI",;													// ARQUIVO
	           	cOrdem,;			  	  								// ORDEM
	           	"FI_DOCA",;		   										// CAMPO
	           	"C",;			   										// TIPO
	           	8,;	     		 										// TAMANHO
	           	0,;					 									// DECIMAL
	           	"Ult. Doc A",; 		 									// TITULO
	           	"Ult. Doc A",; 											// TITULO SPA
	           	"Ult. Doc A",; 	 										// TITULO ENG
			   	"Ultimo Documento A",;									// DESCRICAO
			   	"Ultimo Documento A",;									// DESCRICAO SPA
			   	"Ultimo Documento A",;									// DESCRICAO ENG
			   	"@!",; 													// PICTURE
			   	"",;													// VALID
			   	"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇÇ",;					   					// USADO
			   	"",;													// RELACAO - default
			   	"",;			 										// F3
			   	1,;										 				// NIVEL
			   	"å+",;									 				// RESERVADO
			   	"",;							 						// CHECK
			   	"",;													// TRIGGER
			   	"U",;					  								// PROPRI
			   	"S",;					 								// BROWSE
			   	"A",;													// VISUAL
			   	"R",;				   									// CONTEXT
			   	"",;													// OBRIGAT
			   	"",;													// VLDUSER
			   	"",; 	  												// CBOX
			   	"",;													// CBOX SPA
			   	"",;													// CBOX ENG
				"",;													// PICTVAR
				"",;													// WHEN
				"",;					  								// INIBRW
				"",;													// SXG
				"",;				  									// FOLDER
				""})													// PYME
EndIf

If SX3->( !dbSeek( "FI_DOCBC" ) )
	cOrdem  := Soma1( cOrdem )

	AADD(aSX3,{	"SFI",;													// ARQUIVO
	           	cOrdem,;			  	  								// ORDEM
	           	"FI_DOCBC",;		   									// CAMPO
	           	"C",;			   										// TIPO
	           	8,;	     		 										// TAMANHO
	           	0,;					 									// DECIMAL
	           	"Ult. Doc B/C",; 		 								// TITULO
	           	"Ult. Doc B/C",; 										// TITULO SPA
	           	"Ult. Doc B/C",; 	 									// TITULO ENG
			   	"Ultimo Documento B/C",;								// DESCRICAO
			   	"Ultimo Documento B/C",;								// DESCRICAO SPA
			   	"Ultimo Documento B/C",;								// DESCRICAO ENG
			   	"@!",; 													// PICTURE
			   	"",;													// VALID
			   	"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇÇ",;					   					// USADO
			   	"",;													// RELACAO - default
			   	"",;			 										// F3
			   	1,;										 				// NIVEL
			   	"å+",;									 				// RESERVADO
			   	"",;							 						// CHECK
			   	"",;													// TRIGGER
			   	"U",;					  								// PROPRI
			   	"S",;					 								// BROWSE
			   	"A",;													// VISUAL
			   	"R",;				   									// CONTEXT
			   	"",;													// OBRIGAT
			   	"",;													// VLDUSER
			   	"",; 	  												// CBOX
			   	"",;													// CBOX SPA
			   	"",;													// CBOX ENG
				"",;													// PICTVAR
				"",;													// WHEN
				"",;					  								// INIBRW
				"",;													// SXG
				"",;				  									// FOLDER
				""})													// PYME
EndIf

If SX3->( !dbSeek( "FI_NCREDBC" ) )
	cOrdem  := Soma1( cOrdem )

	AADD(aSX3,{	"SFI",;													// ARQUIVO
	           	cOrdem,;			  	  								// ORDEM
	           	"FI_NCREDBC",;	   										// CAMPO
	           	"C",;			   										// TIPO
	           	8,;	     		 										// TAMANHO
	           	0,;					 									// DECIMAL
	           	"Ult NCC B/C",; 		 								// TITULO
	           	"Ult NCC B/C",; 										// TITULO SPA
	           	"Ult NCC B/C",; 	 									// TITULO ENG
			   	"Ultima Nota Credito B/C",;								// DESCRICAO
			   	"Ultima Nota Credito B/C",;								// DESCRICAO SPA
			   	"Ultima Nota Credito B/C",;								// DESCRICAO ENG
			   	"@!",; 													// PICTURE
			   	"",;													// VALID
			   	"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇÇ",;					   					// USADO
			   	"",;													// RELACAO - default
			   	"",;			 										// F3
			   	1,;										 				// NIVEL
			   	"å+",;									 				// RESERVADO
			   	"",;							 						// CHECK
			   	"",;													// TRIGGER
			   	"U",;					  								// PROPRI
			   	"S",;					 								// BROWSE
			   	"A",;													// VISUAL
			   	"R",;				   									// CONTEXT
			   	"",;													// OBRIGAT
			   	"",;													// VLDUSER
			   	"",; 	  												// CBOX
			   	"",;													// CBOX SPA
			   	"",;													// CBOX ENG
				"",;													// PICTVAR
				"",;													// WHEN
				"",;					  								// INIBRW
				"",;													// SXG
				"",;				  									// FOLDER
				""})													// PYME
EndIf

If SX3->( !dbSeek( "FI_NCREDA" ) )
	cOrdem  := Soma1( cOrdem )

	AADD(aSX3,{	"SFI",;													// ARQUIVO
	           	cOrdem,;			  	  								// ORDEM
	           	"FI_NCREDA",;	   										// CAMPO
	           	"C",;			   										// TIPO
	           	8,;	     		 										// TAMANHO
	           	0,;					 									// DECIMAL
	           	"Ult NCC A",;	 		 								// TITULO
	           	"Ult NCC A",;	 										// TITULO SPA
	           	"Ult NCC A",; 		 									// TITULO ENG
			   	"Ultima Nota Credito A",;								// DESCRICAO
			   	"Ultima Nota Credito A",;								// DESCRICAO SPA
			   	"Ultima Nota Credito A",;								// DESCRICAO ENG
			   	"@!",; 													// PICTURE
			   	"",;													// VALID
			   	"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇÇ",;					   					// USADO
			   	"",;													// RELACAO - default
			   	"",;			 										// F3
			   	1,;										 				// NIVEL
			   	"å+",;									 				// RESERVADO
			   	"",;							 						// CHECK
			   	"",;													// TRIGGER
			   	"U",;					  								// PROPRI
			   	"S",;					 								// BROWSE
			   	"A",;													// VISUAL
			   	"R",;				   									// CONTEXT
			   	"",;													// OBRIGAT
			   	"",;													// VLDUSER
			   	"",; 	  												// CBOX
			   	"",;													// CBOX SPA
			   	"",;													// CBOX ENG
				"",;													// PICTVAR
				"",;													// WHEN
				"",;					  								// INIBRW
				"",;													// SXG
				"",;				  									// FOLDER
				""})													// PYME
EndIf

If SX3->( !dbSeek( "FI_ULTREMI" ) )
	cOrdem  := Soma1( cOrdem )

	AADD(aSX3,{	"SFI",;													// ARQUIVO
	           	cOrdem,;			  	  								// ORDEM
	           	"FI_ULTREMI",;	   										// CAMPO
	           	"C",;			   										// TIPO
	           	8,;	     		 										// TAMANHO
	           	0,;					 									// DECIMAL
	           	"Ult. Remito",; 		 								// TITULO
	           	"Ult. Remito",; 										// TITULO SPA
	           	"Ult. Remito",; 	 									// TITULO ENG
			   	"Numero do ultimo remito",;								// DESCRICAO
			   	"Numero do ultimo remito",;								// DESCRICAO SPA
			   	"Numero do ultimo remito",;								// DESCRICAO ENG
			   	"@!",; 													// PICTURE
			   	"",;													// VALID
			   	"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇÇ",;					   					// USADO
			   	"",;													// RELACAO - default
			   	"",;			 										// F3
			   	1,;										 				// NIVEL
			   	"å+",;									 				// RESERVADO
			   	"",;							 						// CHECK
			   	"",;													// TRIGGER
			   	"U",;					  								// PROPRI
			   	"S",;					 								// BROWSE
			   	"A",;													// VISUAL
			   	"R",;				   									// CONTEXT
			   	"",;													// OBRIGAT
			   	"",;													// VLDUSER
			   	"",; 	  												// CBOX
			   	"",;													// CBOX SPA
			   	"",;													// CBOX ENG
				"",;													// PICTVAR
				"",;													// WHEN
				"",;					  								// INIBRW
				"",;													// SXG
				"",;				  									// FOLDER
				""})													// PYME
EndIf

If SX3->( !dbSeek( "FI_DOCFIS" ) )
	cOrdem  := Soma1( cOrdem )

	AADD(aSX3,{	"SFI",;													// ARQUIVO
	           	cOrdem,;			  	  								// ORDEM
	           	"FI_DOCFIS",;	   										// CAMPO
	           	"N",;			   										// TIPO
	           	12,;	     		 									// TAMANHO
	           	2,;					 									// DECIMAL
	           	"Val. Doc Fis",; 		 								// TITULO
	           	"Val. Doc Fis",; 										// TITULO SPA
	           	"Val. Doc Fis",; 	 									// TITULO ENG
			   	"Valor vendido em doc. fis",;							// DESCRICAO
			   	"Valor vendido em doc. fis",;							// DESCRICAO SPA
			   	"Valor vendido em doc. fis",;							// DESCRICAO ENG
			   	"@E 9999,999.99",;										// PICTURE
			   	"",;													// VALID
			   	"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇÇ",;					   					// USADO
			   	"",;													// RELACAO - default
			   	"",;			 										// F3
			   	1,;										 				// NIVEL
			   	"å+",;									 				// RESERVADO
			   	"",;							 						// CHECK
			   	"",;													// TRIGGER
			   	"U",;					  								// PROPRI
			   	"S",;					 								// BROWSE
			   	"A",;													// VISUAL
			   	"R",;				   									// CONTEXT
			   	"",;													// OBRIGAT
			   	"",;													// VLDUSER
			   	"",; 	  												// CBOX
			   	"",;													// CBOX SPA
			   	"",;													// CBOX ENG
				"",;													// PICTVAR
				"",;													// WHEN
				"",;					  								// INIBRW
				"",;													// SXG
				"",;				  									// FOLDER
				""})													// PYME
EndIf

If SX3->( !dbSeek( "FI_IVAFIS" ) )
	cOrdem  := Soma1( cOrdem )

	AADD(aSX3,{	"SFI",;													// ARQUIVO
	           	cOrdem,;			  	  								// ORDEM
	           	"FI_IVAFIS",;	   										// CAMPO
	           	"N",;			   										// TIPO
	           	12,;	     		 									// TAMANHO
	           	2,;					 									// DECIMAL
	           	"Val. IVA Fis",; 		 								// TITULO
	           	"Val. IVA Fis",; 										// TITULO SPA
	           	"Val. IVA Fis",; 	 									// TITULO ENG
			   	"Valor IVA em doc fis",;								// DESCRICAO
			   	"Valor IVA em doc fis",;								// DESCRICAO SPA
			   	"Valor IVA em doc fis",;								// DESCRICAO ENG
			   	"@E 9999,999.99",;										// PICTURE
			   	"",;													// VALID
			   	"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇÇ",;					   					// USADO
			   	"",;													// RELACAO - default
			   	"",;			 										// F3
			   	1,;										 				// NIVEL
			   	"å+",;									 				// RESERVADO
			   	"",;							 						// CHECK
			   	"",;													// TRIGGER
			   	"U",;					  								// PROPRI
			   	"S",;					 								// BROWSE
			   	"A",;													// VISUAL
			   	"R",;				   									// CONTEXT
			   	"",;													// OBRIGAT
			   	"",;													// VLDUSER
			   	"",; 	  												// CBOX
			   	"",;													// CBOX SPA
			   	"",;													// CBOX ENG
				"",;													// PICTVAR
				"",;													// WHEN
				"",;					  								// INIBRW
				"",;													// SXG
				"",;				  									// FOLDER
				""})													// PYME
EndIf

If SX3->( !dbSeek( "FI_IINTFIS" ) )
	cOrdem  := Soma1( cOrdem )

	AADD(aSX3,{	"SFI",;													// ARQUIVO
	           	cOrdem,;			  	  								// ORDEM
	           	"FI_IINTFIS",;	   										// CAMPO
	           	"N",;			   										// TIPO
	           	12,;	     		 									// TAMANHO
	           	2,;					 									// DECIMAL
	           	"Val IInt Fis",; 		 								// TITULO
	           	"Val IInt Fis",; 										// TITULO SPA
	           	"Val IInt Fis",; 	 									// TITULO ENG
			   	"Valor Imp Int em doc fis",;							// DESCRICAO
			   	"Valor Imp Int em doc fis",;							// DESCRICAO SPA
			   	"Valor Imp Int em doc fis",;							// DESCRICAO ENG
			   	"@E 9999,999.99",;										// PICTURE
			   	"",;													// VALID
			   	"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇÇ",;					   					// USADO
			   	"",;													// RELACAO - default
			   	"",;			 										// F3
			   	1,;										 				// NIVEL
			   	"å+",;									 				// RESERVADO
			   	"",;							 						// CHECK
			   	"",;													// TRIGGER
			   	"U",;					  								// PROPRI
			   	"S",;					 								// BROWSE
			   	"A",;													// VISUAL
			   	"R",;				   									// CONTEXT
			   	"",;													// OBRIGAT
			   	"",;													// VLDUSER
			   	"",; 	  												// CBOX
			   	"",;													// CBOX SPA
			   	"",;													// CBOX ENG
				"",;													// PICTVAR
				"",;													// WHEN
				"",;					  								// INIBRW
				"",;													// SXG
				"",;				  									// FOLDER
				""})													// PYME
EndIf

If SX3->( !dbSeek( "FI_PERCFIS" ) )
	cOrdem  := Soma1( cOrdem )

	AADD(aSX3,{	"SFI",;													// ARQUIVO
	           	cOrdem,;			  	  								// ORDEM
	           	"FI_PERCFIS",;	   										// CAMPO
	           	"N",;			   										// TIPO
	           	12,;	     		 									// TAMANHO
	           	2,;					 									// DECIMAL
	           	"Val Perc Fis",; 		 								// TITULO
	           	"Val Perc Fis",; 										// TITULO SPA
	           	"Val Perc Fis",; 	 									// TITULO ENG
			   	"Valor percep em doc fis",;								// DESCRICAO
			   	"Valor percep em doc fis",;								// DESCRICAO SPA
			   	"Valor percep em doc fis",;								// DESCRICAO ENG
			   	"@E 9999,999.99",;										// PICTURE
			   	"",;													// VALID
			   	"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇÇ",;					   					// USADO
			   	"",;													// RELACAO - default
			   	"",;			 										// F3
			   	1,;										 				// NIVEL
			   	"å+",;									 				// RESERVADO
			   	"",;							 						// CHECK
			   	"",;													// TRIGGER
			   	"U",;					  								// PROPRI
			   	"S",;					 								// BROWSE
			   	"A",;													// VISUAL
			   	"R",;				   									// CONTEXT
			   	"",;													// OBRIGAT
			   	"",;													// VLDUSER
			   	"",; 	  												// CBOX
			   	"",;													// CBOX SPA
			   	"",;													// CBOX ENG
				"",;													// PICTVAR
				"",;													// WHEN
				"",;					  								// INIBRW
				"",;													// SXG
				"",;				  									// FOLDER
				""})													// PYME
EndIf

If SX3->( !dbSeek( "FI_NCRED" ) )
	cOrdem  := Soma1( cOrdem )

	AADD(aSX3,{	"SFI",;													// ARQUIVO
	           	cOrdem,;			  	  								// ORDEM
	           	"FI_NCRED",;	   										// CAMPO
	           	"N",;			   										// TIPO
	           	12,;	     		 									// TAMANHO
	           	2,;					 									// DECIMAL
	           	"Valor NCC",; 			 								// TITULO
	           	"Valor NCC",; 											// TITULO SPA
	           	"Valor NCC",;	 	 									// TITULO ENG
			   	"Valor vendido em NCC",;								// DESCRICAO
			   	"Valor vendido em NCC",;								// DESCRICAO SPA
			   	"Valor vendido em NCC",;								// DESCRICAO ENG
			   	"@E 9999,999.99",;										// PICTURE
			   	"",;													// VALID
			   	"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇÇ",;					   					// USADO
			   	"",;													// RELACAO - default
			   	"",;			 										// F3
			   	1,;										 				// NIVEL
			   	"å+",;									 				// RESERVADO
			   	"",;							 						// CHECK
			   	"",;													// TRIGGER
			   	"U",;					  								// PROPRI
			   	"S",;					 								// BROWSE
			   	"A",;													// VISUAL
			   	"R",;				   									// CONTEXT
			   	"",;													// OBRIGAT
			   	"",;													// VLDUSER
			   	"",; 	  												// CBOX
			   	"",;													// CBOX SPA
			   	"",;													// CBOX ENG
				"",;													// PICTVAR
				"",;													// WHEN
				"",;					  								// INIBRW
				"",;													// SXG
				"",;				  									// FOLDER
				""})													// PYME
EndIf

If SX3->( !dbSeek( "FI_IVANCC" ) )
	cOrdem  := Soma1( cOrdem )

	AADD(aSX3,{	"SFI",;													// ARQUIVO
	           	cOrdem,;			  	  								// ORDEM
	           	"FI_IVANCC",;	   										// CAMPO
	           	"N",;			   										// TIPO
	           	12,;	     		 									// TAMANHO
	           	2,;					 									// DECIMAL
	           	"Val IVA NCC",; 			 							// TITULO
	           	"Val IVA NCC",; 										// TITULO SPA
	           	"Val IVA NCC",;	 	 									// TITULO ENG
			   	"Valor de IVA em NCC",;									// DESCRICAO
			   	"Valor de IVA em NCC",;									// DESCRICAO SPA
			   	"Valor de IVA em NCC",;									// DESCRICAO ENG
			   	"@E 9999,999.99",;										// PICTURE
			   	"",;													// VALID
			   	"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇÇ",;					   					// USADO
			   	"",;													// RELACAO - default
			   	"",;			 										// F3
			   	1,;										 				// NIVEL
			   	"å+",;									 				// RESERVADO
			   	"",;							 						// CHECK
			   	"",;													// TRIGGER
			   	"U",;					  								// PROPRI
			   	"S",;					 								// BROWSE
			   	"A",;													// VISUAL
			   	"R",;				   									// CONTEXT
			   	"",;													// OBRIGAT
			   	"",;													// VLDUSER
			   	"",; 	  												// CBOX
			   	"",;													// CBOX SPA
			   	"",;													// CBOX ENG
				"",;													// PICTVAR
				"",;													// WHEN
				"",;					  								// INIBRW
				"",;													// SXG
				"",;				  									// FOLDER
				""})													// PYME
EndIf

If SX3->( !dbSeek( "FI_IINTNCC" ) )
	cOrdem  := Soma1( cOrdem )

	AADD(aSX3,{	"SFI",;													// ARQUIVO
	           	cOrdem,;			  	  								// ORDEM
	           	"FI_IINTNCC",;	   										// CAMPO
	           	"N",;			   										// TIPO
	           	12,;	     		 									// TAMANHO
	           	2,;					 									// DECIMAL
	           	"Val IINT NCC",; 			 							// TITULO
	           	"Val IINT NCC",; 										// TITULO SPA
	           	"Val IINT NCC",;	 	 								// TITULO ENG
			   	"Valor Imp Interno em NCC",;							// DESCRICAO
			   	"Valor Imp Interno em NCC",;							// DESCRICAO SPA
			   	"Valor Imp Interno em NCC",;							// DESCRICAO ENG
			   	"@E 9999,999.99",;										// PICTURE
			   	"",;													// VALID
			   	"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇÇ",;					   					// USADO
			   	"",;													// RELACAO - default
			   	"",;			 										// F3
			   	1,;										 				// NIVEL
			   	"å+",;									 				// RESERVADO
			   	"",;							 						// CHECK
			   	"",;													// TRIGGER
			   	"U",;					  								// PROPRI
			   	"S",;					 								// BROWSE
			   	"A",;													// VISUAL
			   	"R",;				   									// CONTEXT
			   	"",;													// OBRIGAT
			   	"",;													// VLDUSER
			   	"",; 	  												// CBOX
			   	"",;													// CBOX SPA
			   	"",;													// CBOX ENG
				"",;													// PICTVAR
				"",;													// WHEN
				"",;					  								// INIBRW
				"",;													// SXG
				"",;				  									// FOLDER
				""})													// PYME
EndIf

If SX3->( !dbSeek( "FI_PERCNCC" ) )
	cOrdem  := Soma1( cOrdem )

	AADD(aSX3,{	"SFI",;													// ARQUIVO
	           	cOrdem,;			  	  								// ORDEM
	           	"FI_PERCNCC",;	   										// CAMPO
	           	"N",;			   										// TIPO
	           	12,;	     		 									// TAMANHO
	           	2,;					 									// DECIMAL
	           	"Val Perc NCC",; 			 							// TITULO
	           	"Val Perc NCC",; 										// TITULO SPA
	           	"Val Perc NCC",;	 	 								// TITULO ENG
			   	"Valor percepcion em NCC",;								// DESCRICAO
			   	"Valor percepcion em NCC",;								// DESCRICAO SPA
			   	"Valor percepcion em NCC",;								// DESCRICAO ENG
			   	"@E 9999,999.99",;										// PICTURE
			   	"",;													// VALID
			   	"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇÇ",;					   					// USADO
			   	"",;													// RELACAO - default
			   	"",;			 										// F3
			   	1,;										 				// NIVEL
			   	"å+",;									 				// RESERVADO
			   	"",;							 						// CHECK
			   	"",;													// TRIGGER
			   	"U",;					  								// PROPRI
			   	"S",;					 								// BROWSE
			   	"A",;													// VISUAL
			   	"R",;				   									// CONTEXT
			   	"",;													// OBRIGAT
			   	"",;													// VLDUSER
			   	"",; 	  												// CBOX
			   	"",;													// CBOX SPA
			   	"",;													// CBOX ENG
				"",;													// PICTVAR
				"",;													// WHEN
				"",;					  								// INIBRW
				"",;													// SXG
				"",;				  									// FOLDER
				""})													// PYME
EndIf

ProcRegua(Len(aSX3))

dbSelectArea("SX3")
SX3->(DbSetOrder(2))
For nI:= 1 To Len(aSX3)
	If !Empty(aSX3[nI][1])
		If SX3->( !dbSeek(aSX3[nI,3]) )
			lSX3	:= .T.
			RecLock("SX3",.T.)     
			
			aAdd(aArqUpd,aSX3[nI,1])
			
			For nJ:=1 To Len(aSX3[nI])
				If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] <> NIL
					FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
				EndIf
			Next nJ

			MsUnLock()
			IncProc()
		Endif
	EndIf
Next nI

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MyOpenSM0Ex³Autor  ³ Vendas Cliente       ³ Data ³ 18/03/08 ³±±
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
	Aviso( "Atencao !", "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !", { "OK" }, 2 )
EndIf

Return lOpen