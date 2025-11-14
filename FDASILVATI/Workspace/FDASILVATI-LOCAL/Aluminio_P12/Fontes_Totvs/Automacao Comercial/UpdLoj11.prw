#INCLUDE "PROTHEUS.CH"   
#INCLUDE "UPDLOJ11.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³UpdLoj11   ³Autor  ³ Vendas Clientes      ³ Data ³ 21/01/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria os campos L1_PEDRES, LQ_PEDRES, L2_PEDRES, LR_PEDRES, ³±±
±±³          ³ C5_PEDRES, para permitir a utilizacao da geracao de Pedidos³±±
±±³          ³ de Venda a partir da rotina de Venda Assistida.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UpdLoj11()
Local cMsg 		:= ""			// Mensagem de abertura do update
Local cBOPS		:= "140483"

cArqEmp := "SIGAMAT.emp"
__cInterNet := Nil

Private cMessage	:= ""	
Private aArqUpd		:= {}
Private aREOPEN		:= {}
Private oMainWnd

Set Dele On

cMsg += STR0001	+ cBOPS	// "Este programa tem como objetivo ajustar os dicionários de dados em função do BOPS "
cMsg += STR0002			// ". Esta rotina deve ser processada em modo exclusivo! "
cMsg += STR0003			// "Faça um backup dos dicionários e base de dados antes do processamento!"

oMainWnd 			:= MSDIALOG():Create()
oMainWnd:cName		:= "oMainWnd"
oMainWnd:cCaption	:= STR0004 + cBOPS		// "BOPS "
oMainWnd:nLeft 		:= 0
oMainWnd:nTop 		:= 0
oMainWnd:nWidth 	:= 640
oMainWnd:nHeight 	:= 460
oMainWnd:lShowHint 	:= .F.
oMainWnd:lCentered 	:= .T.
oMainWnd:bInit := {|| if( Aviso( STR0005 , cMsg, { STR0006, STR0007 }, 2 ) == 2 , ;		// "Atualizador de Base", "Cancelar", "Prosseguir"
								( Processa({|lEnd| ModProc(@lEnd)} , STR0005 ), oMainWnd:End() ), ;		// "Atualizador de Base"
								( MsgAlert( STR0008 ), oMainWnd:End() ) ) }		// "Operaçao cancelada!"

oMainWnd:Activate()
	
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ModProc    ³Autor  ³ Vendas Clientes      ³ Data ³ 16/08/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chamada para a criação dos dicionários para todas as empre-³±±
±±³          ³ sas e filiais                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Módulo                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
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
Local aRecnoSM0 := {}			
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
			RpcSetType(2) 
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
			Conout( dtoc( Date() )+" "+Time()+" "+STR0012)			// "Inicio - Dicionario de Dados"
			cTexto += STR0013 +CHR(13)+CHR(10)							// "Analisando Dicionario de Dados..."
			ModAtuSX3()
			IncProc( dtoc( Date() )+" "+Time()+" "+ STR0014 )			// "Fim - Dicionario de Dados"
			Conout( dtoc( Date() )+" "+Time()+" "+ STR0014 )			// "Fim - Dicionario de Dados"
			
			cTexto += ProcAjSX6()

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

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ModAtuSX3  ³Autor  ³ Vendas Clientes      ³ Data ³ 05/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua a manutenção da tabela SX3                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Módulo                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ModAtuSX3()
Local aSX3      := {}		//Array com os campos a incluir no SX3
Local nI, nJ				//variaveis para loop na insersao do campo
Local cReserv2	:= ""		//Guarda conteudo do X3_RESERV
Local aEstrut   := {}		//Array com a estrutura do SX3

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
SX3->(DbSetOrder(1))
SX3->(DbSeek("SL1"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SL1"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualizando os campos da Tabela SL1             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{	"SL1",;												//Arquivo
			cOrdem,;				  							//Ordem
			"L1_PEDRES",;		   								//Campo
			"C",;				   								//Tipo
			6,;					 								//Tamanho
			0,;					 								//Decimal
			STR0030,;	//"Num. Pedido"							//Titulo
			STR0030,;	//Num. Pedido							//Titulo SPA
			STR0030,;	//Num. Pedido  							//Titulo ENG
			STR0030,;	//Num. Pedido							//Descricao
			STR0030,;	//Num. Pedido							//Descricao SPA
			STR0030,;	//Num. Pedido							//Descricao ENG
			"",;												//Picture
			"",;												//VALID
			"€€€€€€€€€€€€€€€",;				   					//USADO
			"",;					  							//RELACAO - default
			"",;					 							//F3
			1,;											   		//NIVEL
			cReserv2,;			   								//RESERV
			"",;					 							//CHECK
			"",;												//TRIGGER
			"",;					  							//PROPRI
			"N",;					 							//BROWSE
			"A",;												//VISUAL
			"R",;				   								//CONTEXT
			"",;												//OBRIGAT
			"",;												//VLDUSER
			"",;												//CBOX
			"",;												//CBOX SPA
			"",;												//CBOX ENG
			"",;												//PICTVAR
			"",;												//WHEN
			"",;					  							//INIBRW
			"",;												//SXG
			"",;				  								//FOLDER
			"N"})												//PYME

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtendo a Proxima Ordem disponivel na tabela  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("SLQ"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SLQ"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualizando os campos da Tabela SLQ             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{	"SLQ",;												//Arquivo
			cOrdem,;				  							//Ordem
			"LQ_PEDRES",;		   								//Campo
			"C",;				   								//Tipo
			6,;					 								//Tamanho
			0,;					 								//Decimal
			STR0030,;	//Num. Pedido 							//Titulo
			STR0030,;	//Num. Pedido							//Titulo SPA
			STR0030,;	//Num. Pedido  							//Titulo ENG
			STR0030,;	//Num. Pedido							//Descricao
			STR0030,;	//Num. Pedido							//Descricao SPA
			STR0030,;	//Num. Pedido							//Descricao ENG
			"",;												//Picture
			"",;												//VALID
			"€€€€€€€€€€€€€€€",;				   					//USADO
			"",;					  							//RELACAO - default
			"",;					 							//F3
			1,;											   		//NIVEL
			cReserv2,;			   								//RESERV
			"",;					 							//CHECK
			"",;												//TRIGGER
			"",;					  							//PROPRI
			"N",;					 							//BROWSE
			"A",;												//VISUAL
			"R",;				   								//CONTEXT
			"",;												//OBRIGAT
			"",;												//VLDUSER
			"",;												//CBOX
			"",;												//CBOX SPA
			"",;												//CBOX ENG
			"",;												//PICTVAR
			"",;												//WHEN
			"",;					  							//INIBRW
			"",;												//SXG
			"",;				  								//FOLDER
			"N"})												//PYME

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtendo a Proxima Ordem disponivel na tabela  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("SL2"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SL2"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualizando os campos da Tabela SL2             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{	"SL2",;												//Arquivo
			cOrdem,;				  							//Ordem
			"L2_PEDRES",;		   								//Campo
			"C",;				   								//Tipo
			6,;					 								//Tamanho
			0,;					 								//Decimal
			STR0030,;	//Num. Pedido 							//Titulo
			STR0030,;	//Num. Pedido							//Titulo SPA
			STR0030,;	//Num. Pedido  							//Titulo ENG
			STR0030,;	//Num. Pedido							//Descricao
			STR0030,;	//Num. Pedido							//Descricao SPA
			STR0030,;	//Num. Pedido							//Descricao ENG
			"",;												//Picture
			"",;												//VALID
			"€€€€€€€€€€€€€€€",;				   					//USADO
			"",;					  							//RELACAO - default
			"",;					 							//F3
			1,;											   		//NIVEL
			cReserv2,;			   								//RESERV
			"",;					 							//CHECK
			"",;												//TRIGGER
			"",;					  							//PROPRI
			"N",;					 							//BROWSE
			"A",;												//VISUAL
			"R",;				   								//CONTEXT
			"",;												//OBRIGAT
			"",;												//VLDUSER
			"",;												//CBOX
			"",;												//CBOX SPA
			"",;												//CBOX ENG
			"",;												//PICTVAR
			"",;												//WHEN
			"",;					  							//INIBRW
			"",;												//SXG
			"",;				  								//FOLDER
			"N"})												//PYME

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtendo a Proxima Ordem disponivel na tabela  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("SLR"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SLR"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualizando os campos da Tabela SLR             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{	"SLR",;												//Arquivo
			cOrdem,;				  							//Ordem
			"LR_PEDRES",;		   								//Campo
			"C",;				   								//Tipo
			6,;					 								//Tamanho
			0,;					 								//Decimal
			STR0030,;	//Num. Pedido 							//Titulo
			STR0030,;	//Num. Pedido							//Titulo SPA
			STR0030,;	//Num. Pedido  							//Titulo ENG
			STR0030,;	//Num. Pedido							//Descricao
			STR0030,;	//Num. Pedido							//Descricao SPA
			STR0030,;	//Num. Pedido							//Descricao ENG
			"",;												//Picture
			"",;												//VALID
			"€€€€€€€€€€€€€€€",;				   					//USADO
			"",;					  							//RELACAO - default
			"",;					 							//F3
			1,;											   		//NIVEL
			cReserv2,;			   								//RESERV
			"",;					 							//CHECK
			"",;												//TRIGGER
			"",;					  							//PROPRI
			"N",;					 							//BROWSE
			"A",;												//VISUAL
			"R",;				   								//CONTEXT
			"",;												//OBRIGAT
			"",;												//VLDUSER
			"",;												//CBOX
			"",;												//CBOX SPA
			"",;												//CBOX ENG
			"",;												//PICTVAR
			"",;												//WHEN
			"",;					  							//INIBRW
			"",;												//SXG
			"",;				  								//FOLDER
			"N"})												//PYME

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtendo a Proxima Ordem disponivel na tabela  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("SC5"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SC5"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualizando os campos da Tabela SC5             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{	"SC5",;												//Arquivo
			cOrdem,;				  							//Ordem
			"C5_ORCRES",;		   								//Campo
			"C",;				   								//Tipo
			6,;					 								//Tamanho
			0,;					 								//Decimal
			STR0031,;	//"Num. Orcam."							//Titulo
			STR0031,;	//"Num. Orcam."							//Titulo SPA
			STR0031,;	//"Num. Orcam."							//Titulo ENG
			STR0031,;	//"Num. Orcam."							//Descricao
			STR0031,;	//"Num. Orcam."							//Descricao SPA
			STR0031,;	//"Num. Orcam."							//Descricao ENG
			"",;												//Picture
			"",;												//VALID
			"€€€€€€€€€€€€€€€",;				   					//USADO
			"",;					  							//RELACAO - default
			"",;					 							//F3
			1,;											   		//NIVEL
			cReserv2,;			   								//RESERV
			"",;					 							//CHECK
			"",;												//TRIGGER
			"",;					  							//PROPRI
			"N",;					 							//BROWSE
			"A",;												//VISUAL
			"R",;				   								//CONTEXT
			"",;												//OBRIGAT
			"",;												//VLDUSER
			"",;												//CBOX
			"",;												//CBOX SPA
			"",;												//CBOX ENG
			"",;												//PICTVAR
			"",;												//WHEN
			"",;					  							//INIBRW
			"",;												//SXG
			"",;				  								//FOLDER
			"N"})												//PYME
    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtendo as informacoes do campo LR_ENTREGA    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(2))
If SX3->(DbSeek("LR_ENTREGA"))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela SLR             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock("SX3", .F.)
	
	REPLACE SX3->X3_VALID	WITH 'Pertence("1234")'

	//"Retira Posterior"###"Retira"###"Entrega"###"Retira Posterior c/ Pedido"
	REPLACE SX3->X3_CBOX	WITH "1=" + STR0032 + "; 2=" + STR0033 + "; 3=" + STR0034 + "; 4=" + STR0035
	REPLACE SX3->X3_CBOXSPA	WITH "1=" + STR0032 + "; 2=" + STR0033 + "; 3=" + STR0034 + "; 4=" + STR0035
	REPLACE SX3->X3_CBOXENG WITH "1=" + STR0032 + "; 2=" + STR0033 + "; 3=" + STR0034 + "; 4=" + STR0035

	SX3->(MsUnlock())

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtendo as informacoes do campo L2_ENTREGA    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(2))
If SX3->(DbSeek("L2_ENTREGA"))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela SLR             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock("SX3", .F.)
	
	REPLACE SX3->X3_VALID	WITH 'Pertence("1234")'

	//"Retira Posterior"###"Retira"###"Entrega"###"Retira Posterior c/ Pedido"
	REPLACE SX3->X3_CBOX	WITH "1=" + STR0032 + "; 2=" + STR0033 + "; 3=" + STR0034 + "; 4=" + STR0035
	REPLACE SX3->X3_CBOXSPA	WITH "1=" + STR0032 + "; 2=" + STR0033 + "; 3=" + STR0034 + "; 4=" + STR0035
	REPLACE SX3->X3_CBOXENG WITH "1=" + STR0032 + "; 2=" + STR0033 + "; 3=" + STR0034 + "; 4=" + STR0035

	SX3->(MsUnlock())

EndIf

ProcRegua(Len(aSX3))

SX3->(DbSetOrder(2))

For nI:= 1 To Len(aSX3)
	If !Empty(aSX3[nI][1])
		If SX3->(!DbSeek(aSX3[nI,3]))
			lSX3	:= .T.
			RecLock("SX3",.T.)     
			
			aAdd(aArqUpd,aSX3[nI,1])
			
			For nJ:=1 To Len(aSX3[nI])
				If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] <> NIL
					FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
				EndIf
			Next nJ
			dbCommit()
			MsUnLock()
			IncProc()
		Endif
	EndIf
Next nI                                           

Return( Nil ) 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MyOpenSM0Ex³Autor  ³ Vendas Clientes      ³ Data ³ 07/01/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Módulo                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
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
	Aviso( STR0017 , STR0028 , { STR0029  }, 2 )		// "Atencao !","Nao foi possivel a abertura da tabela de empresas de forma exclusiva !","Ok" 
EndIf

Return( lOpen )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProcAjSX6  ºAutor  ³Vendas Clientes       º Data ³  07/10/2016 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para processar as atualizacoes no SX6                   º±±
±±º          ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProcAjSX6()

	Local cRet      := ""
	Local aSX6      := {}
	Local aEstru    := {}
	Local cFil      := Space(2)
	Local nI        := 0
	Local nX        := 0

	aEstru := {	"X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1",;
				"X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD",;
				"X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

	aAdd(aSX6,{	cFil		,; // X6_FIL
				"MV_LJRESER",; // X6_VAR
				"C"			,; // X6_TIPO
				STR0036 ,; // X6_DESCRIC //"Controla como será realizada a reserva de produtos"
				STR0036		,; // X6_DSCSPA
				STR0036		,; // X6_DSCENG
				STR0037		,; // X6_DESC1 //"da venda. 1=Ao pressionar o botão F11; 2=Na gravaç"
				STR0037		,; // X6_DSCSPA1
				STR0037		,; // X6_DSCENG1
				STR0038		,; // X6_DESC2 //"ão do orçamento; 3=Na gravação da venda."
				STR0038		,; // X6_DSCSPA2
				STR0038		,; // X6_DSCENG2
				"1"			,; // X6_CONTEUD
				"1"			,; // X6_CONTSPA
				"1"			,; // X6_CONTENG
				"S"			,; // X6_PROPRI
				"S"			}) // X6_PYME
				
	aAdd(aSX6,{	cFil		,; // X6_FIL
				"MV_LJPVLIB",; // X6_VAR
				"C"			,; // X6_TIPO
				STR0039		,; // X6_DESCRIC //"Forma de geração do Pedido de Venda."
				STR0039		,; // X6_DSCSPA
				STR0039		,; // X6_DSCENG
				STR0040		,; // X6_DESC1 //"1-Gera pedido Liberado; 2=Gera pedido não Liberado"
				STR0040		,; // X6_DSCSPA1
				STR0040		,; // X6_DSCENG1
				""	  		,; // X6_DESC2
				""	  		,; // X6_DSCSPA2
				""	  		,; // X6_DSCENG2
				"1"			,; // X6_CONTEUD
				"1"			,; // X6_CONTSPA
				"1"			,; // X6_CONTENG
				"S"			,; // X6_PROPRI
				"S"			}) // X6_PYME
				
	aAdd(aSX6,{	cFil		,; // X6_FIL
				"MV_LJE1NUM",; // X6_VAR
				"C"			,; // X6_TIPO
				STR0041		,; // X6_DESCRIC //"Definicao da numeracao do titulo da venda (E1_NUM)"
				STR0041		,; // X6_DSCSPA
				STR0041		,; // X6_DSCENG
				STR0042		,; // X6_DESC1 //"Opcao 1=Padrao sistema (L1_DOC ou L1_DOCPED);"
				STR0042		,; // X6_DSCSPA1
				STR0042		,; // X6_DSCENG1
				STR0043		,; // X6_DESC2 //"Opcao 2=Considera o L1_NUM do orcamento"
				STR0043		,; // X6_DSCSPA2
				STR0043		,; // X6_DSCENG2
				"1"			,; // X6_CONTEUD
				"1"			,; // X6_CONTSPA
				"1"			,; // X6_CONTENG
				"S"			,; // X6_PROPRI
				"S"			}) // X6_PYME
				
	aAdd(aSX6,{	cFil		,; // X6_FIL
				"MV_LJNCCFI",; // X6_VAR
				"L"			,; // X6_TIPO
				STR0044		,; // X6_DESCRIC //"Permite utilizar NCC de todas as filiais"
				STR0044		,; // X6_DSCSPA
				STR0044		,; // X6_DSCENG
				""			,; // X6_DESC1
				""			,; // X6_DSCSPA1
				""			,; // X6_DSCENG1
				""			,; // X6_DESC2
				""			,; // X6_DSCSPA2
				""			,; // X6_DSCENG2
				".F."		,; // X6_CONTEUD
				".F."		,; // X6_CONTSPA
				".F."		,; // X6_CONTENG
				"S"			,; // X6_PROPRI
				"S"			}) // X6_PYME
				
	aAdd(aSX6,{	cFil		,; // X6_FIL
				"MV_LJNCCLJ",; // X6_VAR
				"L"			,; // X6_TIPO
				STR0045		,; // X6_DESCRIC //"Permite utilizar NCC de todas as lojas que o clien"
				STR0045		,; // X6_DSCSPA
				STR0045		,; // X6_DSCENG
				STR0046		,; // X6_DESC1 //"te estiver cadastrado (campo A1_LOJA)"
				STR0046		,; // X6_DSCSPA1
				STR0046		,; // X6_DSCENG1
				""			,; // X6_DESC2
				""			,; // X6_DSCSPA2
				""			,; // X6_DSCENG2
				".F."		,; // X6_CONTEUD
				".F."		,; // X6_CONTSPA
				".F."		,; // X6_CONTENG
				"S"			,; // X6_PROPRI
				"S"			}) // X6_PYME
				
	aAdd(aSX6,{	cFil		,; // X6_FIL
				"MV_LJBW701",; // X6_VAR
				"N"			,; // X6_TIPO
				STR0047		,; // X6_DESCRIC //"Define o intervalo de tempo (em minutos) para"
				STR0047		,; // X6_DSCSPA
				STR0047		,; // X6_DSCENG
				STR0048		,; // X6_DESC1 //"atualizacao (Refresh) das informacoes do Browse da"
				STR0048		,; // X6_DSCSPA1
				STR0048		,; // X6_DSCENG1
				STR0049		,; // X6_DESC2 //"rotina Venda Assistida. (Zero=Desativado)"
				STR0049		,; // X6_DSCSPA2
				STR0049		,; // X6_DSCENG2
				"0"			,; // X6_CONTEUD
				"0"			,; // X6_CONTSPA
				"0"			,; // X6_CONTENG
				"S"			,; // X6_PROPRI
				"S"			}) // X6_PYME
				
	ProcRegua(Len(aSX6))
	
	dbSelectArea("SX6")
	
	SX6->(dbSetOrder(1))
	
	For nI := 1 to Len(aSX6)
	
		IncProc()
		
		If !SX6->(dbSeek(aSX6[nI][1] + aSX6[nI][2])) 
			
			cRet += "- " + STR0050 + ": " + aSX6[nI][2] + CRLF //"- Inclusão do parâmetro : "
			RecLock("SX6",.T.)
			
			For nX := 1 to Len(aEstru)
				SX6->&(aEstru[nX]) := aSX6[nI][nX]
			Next nX
			
			dbCommit()
			MsUnlock()
			
		EndIf
		
	Next nI
	
	If !Empty(cRet)
		
		cRet := Replicate("-",125) + CRLF + STR0051 + " : " + CRLF + cRet //"AJUSTES NO SX6 : "
		
	EndIf

Return cRet