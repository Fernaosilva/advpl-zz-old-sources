#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDLOJ55.CH" 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ UpdLoj55  ³Autor  ³ Vendas Cliente       ³ Data ³ 16/06/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria campos L5_VALIMP1 ate' L5_VALIMP5 para gerar os valo- ³±±
±±³          ³ res acumulados na rotina "Acumulados Diarios"              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGALOJA                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UpdLoj55()
Local cMsg 		:= ""			// Mensagem de abertura do update

cArqEmp := "SIGAMAT.emp"
__cInterNet := Nil

Private cMessage	:= ""
Private aArqUpd		:= {}
Private aREOPEN		:= {}
Private oMainWnd

Set Delete On

cMsg += STR0001 	//"Este programa tem como objetivo ajustar os dicionários de dados em função do FNC 10367/2009. "
cMsg += STR0002 	//"Esta rotina deve ser processada em modo exclusivo! "
cMsg += STR0003 	//"Faça um backup dos dicionários e base de dados antes do processamento!"

oMainWnd 			:= MSDIALOG():Create()
oMainWnd:cName		:= "oMainWnd"
oMainWnd:cCaption	:= STR0032			// "FNC 10367/2009"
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
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL,,,'FRT')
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
±±³Fun‡„o    ³ModAtuSX3  ³Autor  ³ Vendas Cliente       ³ Data ³ 16/06/09 ³±±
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
Local cUsadoNao		:= ""		//Valor para o X3_USADO de campos fora de uso
Local cUsadoOpc		:= ""		//Valor para o X3_USADO de campos opcionais
Local cUsadoObr		:= ""		//Valor para o X3_USADO de campos obrigatorios
Local cUsadoKey		:= ""		//Valor para o X3_USADO de campos chave (nao podem ser alterados)
Local cReservNao	:= ""		//Valor para o X3_RESERV de campos fora de uso
Local cReservOpc	:= ""		//Valor para o X3_RESERV de campos opcionais
Local cReservObr	:= ""		//Valor para o X3_RESERV de campos obrigatorios
Local cReservKey	:= ""		//Valor para o X3_RESERV de campos chave (nao podem ser alterados)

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
//³ Obtendo valores para USADO e RESERV           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( dbSetOrder(2) )
SX3->( dbSeek( "A1_COD" ) )
cUsadoKey	:= SX3->X3_USADO
cReservKey	:= SX3->X3_RESERV

SX3->( dbSeek( "A1_NOME" ) )
cUsadoObr	:= SX3->X3_USADO
cReservObr	:= SX3->X3_RESERV

SX3->( dbSeek( "A1_INSCRM" ) )
cUsadoOpc	:= SX3->X3_USADO
cReservOpc	:= SX3->X3_RESERV

SX3->( dbSeek( "A1_FILIAL" ) )
cUsadoNao	:= SX3->X3_USADO
cReservNao	:= SX3->X3_RESERV

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtendo a Proxima Ordem disponivel na tabela  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( dbSetOrder(2) )
If SX3->( !dbSeek( "L5_VALIMP1" ) )
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SL5"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SL5"
		cOrdem  := Soma1(SX3->X3_ORDEM)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela SL5 - L5_VALIMP1³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aAdd( aSX3,{"SL5",;								//Arquivo
	cOrdem,;				  						//Ordem
	"L5_VALIMP1",;		   							//Campo
	"N",;				   							//Tipo
	14,;				 							//Tamanho
	2,;					 							//Decimal
	"Val Imp 1",;							    	//Titulo
	"Val Imp 1",;							    	//Titulo SPA
	"Tax 1 Val",; 						    		//Titulo ENG
	"Valor Imposto 1",; 			        		//Descricao
	"Valor Impuesto 1",;				        	//Descricao SPA
	"Tax 1 Value",;					        		//Descricao ENG
	"@E 99,999,999,999.99",;						//Picture
	"",;											//VALID
	cUsadoOpc,;						   				//USADO
	"",;					  						//RELACAO - default
	"",;			 								//F3
	1,;												//NIVEL
	cReservOpc,;		   							//RESERV
	"",;					 						//CHECK
	"",;											//TRIGGER
	"",;					  						//PROPRI
	"",;					 						//BROWSE
	"",;											//VISUAL
	"",;				   							//CONTEXT
	"",;											//OBRIGAT
	"",;											//VLDUSER
	"",;					   						//CBOX
	"",;											//CBOX SPA
	"",;											//CBOX ENG
	"",;											//PICTVAR
	"",;											//WHEN
	"",;					  						//INIBRW
	"",;											//SXG
	"",;				  							//FOLDER
	"S"})											//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek( "L5_VALIMP2" ) )
	cOrdem  := Soma1( cOrdem ) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela SL5 - L5_VALIMP2³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aAdd( aSX3,{"SL5",;								//Arquivo
	cOrdem,;				  						//Ordem
	"L5_VALIMP2",;		   							//Campo
	"N",;				   							//Tipo
	14,;				 							//Tamanho
	2,;					 							//Decimal
	"Val Imp 2",;							    	//Titulo
	"Val Imp 2",;							    	//Titulo SPA
	"Tax 2 Val",; 						    		//Titulo ENG
	"Valor Imposto 2",; 			        		//Descricao
	"Valor Impuesto 2",;				        	//Descricao SPA
	"Tax 2 Value",;					        		//Descricao ENG
	"@E 99,999,999,999.99",;						//Picture
	"",;											//VALID
	cUsadoOpc,;						   				//USADO
	"",;					  						//RELACAO - default
	"",;			 								//F3
	1,;												//NIVEL
	cReservOpc,;		   							//RESERV
	"",;					 						//CHECK
	"",;											//TRIGGER
	"",;					  						//PROPRI
	"",;					 						//BROWSE
	"",;											//VISUAL
	"",;				   							//CONTEXT
	"",;											//OBRIGAT
	"",;											//VLDUSER
	"",;					   						//CBOX
	"",;											//CBOX SPA
	"",;											//CBOX ENG
	"",;											//PICTVAR
	"",;											//WHEN
	"",;					  						//INIBRW
	"",;											//SXG
	"",;				  							//FOLDER
	"S"})											//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek( "L5_VALIMP3" ) )
	cOrdem  := Soma1( cOrdem )
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela SL5 - L5_VALIMP3³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aAdd( aSX3,{"SL5",;								//Arquivo
	cOrdem,;				  						//Ordem
	"L5_VALIMP3",;		   							//Campo
	"N",;				   							//Tipo
	14,;				 							//Tamanho
	2,;					 							//Decimal
	"Val Imp 3",;							    	//Titulo
	"Val Imp 3",;							    	//Titulo SPA
	"Tax 3 Val",; 						    		//Titulo ENG
	"Valor Imposto 3",; 			        		//Descricao
	"Valor Impuesto 3",;				        	//Descricao SPA
	"Tax 3 Value",;					        		//Descricao ENG
	"@E 99,999,999,999.99",;						//Picture
	"",;											//VALID
	cUsadoOpc,;						   				//USADO
	"",;					  						//RELACAO - default
	"",;			 								//F3
	1,;												//NIVEL
	cReservOpc,;		   							//RESERV
	"",;					 						//CHECK
	"",;											//TRIGGER
	"",;					  						//PROPRI
	"",;					 						//BROWSE
	"",;											//VISUAL
	"",;				   							//CONTEXT
	"",;											//OBRIGAT
	"",;											//VLDUSER
	"",;					   						//CBOX
	"",;											//CBOX SPA
	"",;											//CBOX ENG
	"",;											//PICTVAR
	"",;											//WHEN
	"",;					  						//INIBRW
	"",;											//SXG
	"",;				  							//FOLDER
	"S"})											//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek( "L5_VALIMP4" ) )
	cOrdem  := Soma1( cOrdem )
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela SL5 - L5_VALIMP4³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aAdd( aSX3,{"SL5",;								//Arquivo
	cOrdem,;				  						//Ordem
	"L5_VALIMP4",;		   							//Campo
	"N",;				   							//Tipo
	14,;				 							//Tamanho
	2,;					 							//Decimal
	"Val Imp 4",;							    	//Titulo
	"Val Imp 4",;							    	//Titulo SPA
	"Tax 4 Val",; 						    		//Titulo ENG
	"Valor Imposto 4",; 			        		//Descricao
	"Valor Impuesto 4",;				        	//Descricao SPA
	"Tax 4 Value",;					        		//Descricao ENG
	"@E 99,999,999,999.99",;						//Picture
	"",;											//VALID
	cUsadoOpc,;						   				//USADO
	"",;					  						//RELACAO - default
	"",;			 								//F3
	1,;												//NIVEL
	cReservOpc,;		   							//RESERV
	"",;					 						//CHECK
	"",;											//TRIGGER
	"",;					  						//PROPRI
	"",;					 						//BROWSE
	"",;											//VISUAL
	"",;				   							//CONTEXT
	"",;											//OBRIGAT
	"",;											//VLDUSER
	"",;					   						//CBOX
	"",;											//CBOX SPA
	"",;											//CBOX ENG
	"",;											//PICTVAR
	"",;											//WHEN
	"",;					  						//INIBRW
	"",;											//SXG
	"",;				  							//FOLDER
	"S"})											//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek( "L5_VALIMP5" ) )
	cOrdem  := Soma1( cOrdem )
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela SL5 - L5_VALIMP5³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aAdd( aSX3,{"SL5",;								//Arquivo
	cOrdem,;				  						//Ordem
	"L5_VALIMP5",;		   							//Campo
	"N",;				   							//Tipo
	14,;				 							//Tamanho
	2,;					 							//Decimal
	"Val Imp 5",;							    	//Titulo
	"Val Imp 5",;							    	//Titulo SPA
	"Tax 5 Val",; 						    		//Titulo ENG
	"Valor Imposto 5",; 			        		//Descricao
	"Valor Impuesto 5",;				        	//Descricao SPA
	"Tax 5 Value",;					        		//Descricao ENG
	"@E 99,999,999,999.99",;						//Picture
	"",;											//VALID
	cUsadoOpc,;						   				//USADO
	"",;					  						//RELACAO - default
	"",;			 								//F3
	1,;												//NIVEL
	cReservOpc,;		   							//RESERV
	"",;					 						//CHECK
	"",;											//TRIGGER
	"",;					  						//PROPRI
	"",;					 						//BROWSE
	"",;											//VISUAL
	"",;				   							//CONTEXT
	"",;											//OBRIGAT
	"",;											//VLDUSER
	"",;					   						//CBOX
	"",;											//CBOX SPA
	"",;											//CBOX ENG
	"",;											//PICTVAR
	"",;											//WHEN
	"",;					  						//INIBRW
	"",;											//SXG
	"",;				  							//FOLDER
	"S"})											//PYME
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

