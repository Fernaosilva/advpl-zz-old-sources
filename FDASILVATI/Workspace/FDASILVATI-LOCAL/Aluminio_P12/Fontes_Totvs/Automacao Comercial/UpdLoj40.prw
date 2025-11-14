#INCLUDE "PROTHEUS.CH"   
#INCLUDE "UPDLOJ40.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ UpdLoj40  ³Autor  ³ Vendas Cliente       ³ Data ³ 18/03/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria o campo L2_SITTRIB e LR_SITTRIB para a implementacao  ³±±
±±³          ³  de entrega por periodos de turnos no venda assistida.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGALOJA                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UpdLoj40()
Local cMsg 		:= ""			// Mensagem de abertura do update

cArqEmp := "SIGAMAT.emp"
__cInterNet := Nil

Private cMessage	:= ""	
Private aArqUpd		:= {}
Private aREOPEN		:= {}
Private oMainWnd

Set Delete On

cMsg += STR0001			// "Este programa tem como objetivo ajustar os dicionários de dados em função do BOPS 147220. "
cMsg += STR0002			// "Esta rotina deve ser processada em modo exclusivo! "
cMsg += STR0003			// "Faça um backup dos dicionários e base de dados antes do processamento!"

oMainWnd 			:= MSDIALOG():Create()
oMainWnd:cName		:= "oMainWnd"             
oMainWnd:cCaption	:= STR0004		// "BOPS 147220"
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

			cTexto := ModAtuSIX()
			cTexto += ModAtuSX2()			
			cTexto += ModAtuSX3()
			cTexto += ModAtuSX6()
			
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
Local cUsadoNao		:= ""		//Valor para o X3_USADO de campos fora de uso
Local cUsadoOpc		:= ""		//Valor para o X3_USADO de campos opcionais
Local cUsadoObr		:= ""		//Valor para o X3_USADO de campos obrigatorios
Local cUsadoKey		:= ""		//Valor para o X3_USADO de campos chave (nao podem ser alterados)
Local cReservNao	:= ""		//Valor para o X3_RESERV de campos fora de uso
Local cReservOpc	:= ""		//Valor para o X3_RESERV de campos opcionais
Local cReservObr	:= ""		//Valor para o X3_RESERV de campos obrigatorios
Local cReservKey	:= ""		//Valor para o X3_RESERV de campos chave (nao podem ser alterados)
Local cTexto 		:= ''
Local lSX3			:= .F.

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
If SX3->( !dbSeek( "L2_SITTRIB" ) )
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SL2"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .And. SX3->X3_ARQUIVO == "SL2"
		cOrdem  := Soma1(SX3->X3_ORDEM)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela SL1             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd( aSX3,{"SL2",;											//Arquivo
				cOrdem,;				  						//Ordem
				"L2_SITTRIB",;		   							//Campo
				"C",;				   							//Tipo
				5,;					 							//Tamanho
				0,;					 							//Decimal
				"Alíquota",;									//Titulo
				"Alícuota",;						   			//Titulo SPA
				"Aliquot",; 									//Titulo ENG
				"Situação tributada ECF",;						//Descricao
				"Ubicación impuestos",;							//Descricao SPA
				"Location taxed",;								//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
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


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtendo a Proxima Ordem disponivel na tabela  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( dbSetOrder(2) )
If SX3->( !dbSeek( "LR_SITTRIB" ) )
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SLR"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .And. SX3->X3_ARQUIVO == "SLR"
		cOrdem  := Soma1(SX3->X3_ORDEM)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela SL1             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd( aSX3,{"SLR",;											//Arquivo
				cOrdem,;				  						//Ordem
				"LR_SITTRIB",;		   							//Campo
				"C",;				   							//Tipo
				5,;					 							//Tamanho
				0,;					 							//Decimal
				"Alíquota",;									//Titulo
				"Alícuota",;						   			//Titulo SPA
				"Aliquot",; 									//Titulo ENG
				"Situação tributada ECF",;						//Descricao
				"Ubicación impuestos",;							//Descricao SPA
				"Location taxed",;								//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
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
If SX3->( !dbSeek( "D2_SITTRIB" ) )
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SD2"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .And. SX3->X3_ARQUIVO == "SD2"
		cOrdem  := Soma1(SX3->X3_ORDEM)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela SL1             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd( aSX3,{"SD2",;											//Arquivo
				cOrdem,;				  						//Ordem
				"D2_SITTRIB",;		   							//Campo
				"C",;				   							//Tipo
				5,;					 							//Tamanho
				0,;					 							//Decimal
				"Alíquota",;									//Titulo
				"Alícuota",;						   			//Titulo SPA
				"Aliquot",; 									//Titulo ENG
				"Situação tributada ECF",;						//Descricao
				"Ubicación impuestos",;							//Descricao SPA
				"Location taxed",;								//Descricao ENG
				"",;											//Picture
				"",;											//VALID                  
				cUsadoNao,;						   				//USADO
				"",;					  						//RELACAO - default
				"",;			 								//F3
				1,;												//NIVEL
				cReservOpc,;		   							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualizando os campos da Tabela MDS             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aSX3,{"MDS",;											//Arquivo
			"01",;					  						//Ordem
			"MDS_FILIAL",;		   							//Campo
			"C",;				   							//Tipo
			FWGETTAMFILIAL,;	 							//Tamanho
			0,;					 							//Decimal
			"Filial",;		  								//Titulo
			"Filial",;			 							//Titulo SPA
			"Filial",;		  								//Titulo ENG
			"Filial",;										//Descricao
			"Filial",;										//Descricao SPA
			"Filial",;										//Descricao ENG
			"",;											//Picture
			"",;											//VALID                  
			cUsadoNao,;						   				//USADO
			"",;					  						//RELACAO - default
			"",;			 								//F3
			1,;												//NIVEL
			cReservNao,;		   							//RESERV
			"",;					 						//CHECK
			"",;											//TRIGGER
			"",;					  						//PROPRI
			"",;					 						//BROWSE
			"",;											//VISUAL
			"",;				   							//CONTEXT
			"",;											//OBRIGAT
			"",;											//VLDUSER
			"",;											//CBOX
			"",;				   							//CBOX SPA
			"",;					  						//CBOX ENG
			"",;											//PICTVAR
			"",;											//WHEN
			"",;					  						//INIBRW
			"",;											//SXG
			"",;				  							//FOLDER
			"S"})											//PYME


aAdd( aSX3,{"MDS",;											//Arquivo
			"02",;				  							//Ordem
			"MDS_DATA",;		   							//Campo
			"D",;				   							//Tipo
			8,;					 							//Tamanho
			0,;					 							//Decimal
			"Data",;		  								//Titulo
			"Data",;			 							//Titulo SPA
			"Date",;		  								//Titulo ENG
			"Data do movimento",;							//Descricao
			"Fecha de circulación",;						//Descricao SPA
			"Date movement",;								//Descricao ENG
			"",;											//Picture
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
			"",;											//CBOX
			"",;				   							//CBOX SPA
			"",;					  						//CBOX ENG
			"",;											//PICTVAR
			"",;											//WHEN
			"",;					  						//INIBRW
			"",;											//SXG
			"",;				  							//FOLDER
			"S"})											//PYME				
			                                                                
aAdd( aSX3,{"MDS",;											//Arquivo
			"03",;				  							//Ordem
			"MDS_PDV",;	 		   							//Campo
			"C",;				   							//Tipo
			10,;					 						//Tamanho
			0,;					 							//Decimal
			"Pdv",;		  									//Titulo
			"Pdv",;			 								//Titulo SPA
			"Pdv",;		  									//Titulo ENG
			"Código do PDV",;								//Descricao
			"PDV Code",;									//Descricao SPA
			"Código do PDV",;								//Descricao ENG
			"",;											//Picture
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
			"",;											//CBOX
			"",;				   							//CBOX SPA
			"",;					  						//CBOX ENG
			"",;											//PICTVAR
			"",;											//WHEN
			"",;					  						//INIBRW
			"",;											//SXG
			"",;				  							//FOLDER
			"S"})											//PYME						
			
			
aAdd( aSX3,{"MDS",;											//Arquivo
			"04",;				  							//Ordem
			"MDS_BA0700",; 		   							//Campo
			"N",;				   							//Tipo
			15,;					 						//Tamanho
			2,;					 							//Decimal
			"Base 7",;		  								//Titulo
			"Base 7",;			 							//Titulo SPA
			"Base 7",;		  								//Titulo ENG
			"Base de ICMS alíquota 7",;						//Descricao
			"Base de ICMS alíquota 7",;						//Descricao SPA
			"Base de ICMS alíquota 7",;						//Descricao ENG
			"",;											//Picture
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
			"",;											//CBOX
			"",;				   							//CBOX SPA
			"",;					  						//CBOX ENG
			"",;											//PICTVAR
			"",;											//WHEN
			"",;					  						//INIBRW
			"",;											//SXG
			"",;				  							//FOLDER
			"S"})											//PYME	
			
			
aAdd( aSX3,{"MDS",;											//Arquivo
			"05",;				  							//Ordem
			"MDS_BA1200",; 		   							//Campo
			"N",;				   							//Tipo
			15,;					 						//Tamanho
			2,;					 							//Decimal
			"Base 12",;		  								//Titulo
			"Base 12",;			 							//Titulo SPA
			"Base 12",;		  								//Titulo ENG
			"Base de ICMS alíquota 12",;					//Descricao
			"Base de ICMS alíquota 12",;					//Descricao SPA
			"Base de ICMS alíquota 12",;					//Descricao ENG
			"",;											//Picture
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
			"",;											//CBOX
			"",;				   							//CBOX SPA
			"",;					  						//CBOX ENG
			"",;											//PICTVAR
			"",;											//WHEN
			"",;					  						//INIBRW
			"",;											//SXG
			"",;				  							//FOLDER
			"S"})											//PYME	
			
			
aAdd( aSX3,{"MDS",;											//Arquivo
			"06",;				  							//Ordem
			"MDS_BA1800",; 		   							//Campo
			"N",;				   							//Tipo
			15,;					 						//Tamanho
			2,;					 							//Decimal
			"Base 18",;		  								//Titulo
			"Base 18",;			 							//Titulo SPA
			"Base 18",;		  								//Titulo ENG
			"Base de ICMS alíquota 18",;					//Descricao
			"Base de ICMS alíquota 18",;					//Descricao SPA
			"Base de ICMS alíquota 18",;					//Descricao ENG
			"",;											//Picture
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
			"",;											//CBOX
			"",;				   							//CBOX SPA
			"",;					  						//CBOX ENG
			"",;											//PICTVAR
			"",;											//WHEN
			"",;					  						//INIBRW
			"",;											//SXG
			"",;				  							//FOLDER
			"S"})											//PYME									
			
			
aAdd( aSX3,{"MDS",;											//Arquivo
			"07",;				  							//Ordem
			"MDS_BA2500",; 		   							//Campo
			"N",;				   							//Tipo
			15,;					 						//Tamanho
			2,;					 							//Decimal
			"Base 25",;		  								//Titulo
			"Base 25",;			 							//Titulo SPA
			"Base 25",;		  								//Titulo ENG
			"Base de ICMS alíquota 25",;					//Descricao
			"Base de ICMS alíquota 25",;					//Descricao SPA
			"Base de ICMS alíquota 25",;					//Descricao ENG
			"",;											//Picture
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
			"",;											//CBOX
			"",;				   							//CBOX SPA
			"",;					  						//CBOX ENG
			"",;											//PICTVAR
			"",;											//WHEN
			"",;					  						//INIBRW
			"",;											//SXG
			"",;				  							//FOLDER
			"S"})											//PYME					
 
aAdd( aSX3,{"MDS",;											//Arquivo
			"08",;				  							//Ordem
			"MDS_BA0720",; 		   							//Campo
			"N",;				   							//Tipo
			15,;					 						//Tamanho
			2,;					 							//Decimal
			"Base 7,2",;		  								//Titulo
			"Base 7,2",;			 							//Titulo SPA
			"Base 7,2",;		  								//Titulo ENG
			"Base de ICMS alíquota 7,2",;					//Descricao
			"Base de ICMS alíquota 7,2",;					//Descricao SPA
			"Base de ICMS alíquota 7,2",;					//Descricao ENG
			"",;											//Picture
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
			"",;											//CBOX
			"",;				   							//CBOX SPA
			"",;					  						//CBOX ENG
			"",;											//PICTVAR
			"",;											//WHEN
			"",;					  						//INIBRW
			"",;											//SXG
			"",;				  							//FOLDER
			"S"})											//PYME	
			
aAdd( aSX3,{"MDS",;											//Arquivo
			"09",;				  							//Ordem
			"MDS_BA0840",; 		   							//Campo
			"N",;				   							//Tipo
			15,;					 						//Tamanho
			2,;					 							//Decimal
			"Base 8,4",;		  							//Titulo
			"Base 8,4",;									//Titulo SPA
			"Base 8,4",;		  							//Titulo ENG
			"Base de ICMS alíquota 8,4",;					//Descricao
			"Base de ICMS alíquota 8,4",;					//Descricao SPA
			"Base de ICMS alíquota 8,4",;					//Descricao ENG
			"",;											//Picture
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
			"",;											//CBOX
			"",;				   							//CBOX SPA
			"",;					  						//CBOX ENG
			"",;											//PICTVAR
			"",;											//WHEN
			"",;					  						//INIBRW
			"",;											//SXG
			"",;				  							//FOLDER
			"S"})											//PYME					
			

	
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

If lSX3
	cTexto := 'Incluidos novos campos na tabela SL2 '+CHR(13)+CHR(10)
	cTexto += 'Incluidos novos campos na tabela SLR '+CHR(13)+CHR(10)
EndIf

Return cTexto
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

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ModAtuSX2  ³Autor  ³ Vendas Cliente       ³ Data ³ 18/03/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua a manutenção da tabela SX2                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ModAtuSX2()
Local aSX2   := {}							//Array que contem as informacoes das tabelas
Local aEstrut:= {}							//Array que contem a estrutura da tabela SX2
Local i      := 0							//Contador para laco
Local j      := 0							//Contador para laco
Local cTexto := ''							//Retorno da funcao, sera utilizado pela funcao chamadora
Local cAlias := ''     						//Nome da tabela
Local cPath									//String para caminho do arquivo 
Local cNome									//String para nome da empresa e filial

aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG",;
			"X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_UNICO","X2_PYME"}

dbSelectArea("SX2")
SX2->(DbSetOrder(1))	
MsSeek("SA1") //Seleciona a tabela que eh padrao do sistema para pegar algumas informacoes
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)  

/******************************************************************************************
* Adiciona as informacoes das tabelas num array, para trabalho posterior
*******************************************************************************************/
aAdd(aSX2,{	"MDS",; 								//Chave
			cPath,;									//Path
			"MDS"+cNome,;							//Nome do Arquivo
			"Movimento diário de ICMS",;			//Nome 
			"Movimento diário de ICMS",;			//Nome ENG
			"Movimento diário de ICMS",;			//Nome SPA
			0,;										//Delete
			"E",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"",;									//Unico
			"S"})									//Pyme
		
ProcRegua(Len(aSX2))

/*******************************************************************************************
Realiza a inclusao das tabelas
*******************************************/
For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If SX2->( !dbSeek(aSX2[i,1]) )
			If !(aSX2[i,1]$cAlias)
				cAlias += aSX2[i,1]+"/"
			EndIf
			RecLock("SX2",.T.) //Adiciona registro
			For j:=1 To Len(aSX2[i])
				If FieldPos(aEstrut[j]) > 0
					FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
				EndIf
			Next j
			SX2->X2_PATH := cPath
			SX2->X2_ARQUIVO := aSX2[i,1]+cNome
			MsUnLock()
			IncProc("Atualizando Dicionario de Arquivos...")
			cTexto +="Criado a tabela "+aSX2[i,1] +CHR(13)+CHR(10)
		EndIf
	EndIf
Next i

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ModAtuSX6 ³ Autor ³  Vendas e CRM    		³ Data ³09/06/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDLOJ17				                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ModAtuSX6()

Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''

aEstrut:= {	"X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
			"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

AADD(aSx6,{	Space(FWGETTAMFILIAL),"MV_LJIPECF","L",;
			STR0030,; //"Calcula o ICMS conforme o ECF"
			STR0030,;
			STR0030,;
			"","","","","","","T","T","T","S","S"})
			
			
DbSelectArea("SX6")
DbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		If !dbSeek(aSX6[i,1]+aSX6[i,2])
			If !(aSX6[i,2]$cAlias)
				If lSx6
					cAlias += " / "
				EndIf
				cAlias += aSX6[i,2]
			EndIf
			lSX6	:= .T.
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
			IncProc("Atualizando Parametros...")
		EndIf
	EndIf
Next i

If lSX6
	cTexto := 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades: '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ModAtuSIX  ³Autor  ³ Vendas Cliente       ³ Data ³ 18/03/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua a manutenção da tabela SIX                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ModAtuSIX()
//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME SHOWPESQ
Local cTexto    := ''						//String para msg ao fim do processo
Local lSix      := .F.                      //Verifica se houve atualizacao
Local aSix      := {}						//Array que armazenara os indices
Local aEstrut   := {}				        //Array com a estrutura da tabela SiX
Local i         := 0 						//Contador para laco
Local j         := 0 						//Contador para laco
Local cAlias    := ''						//Alias para tabelas
Local lDelInd   := .F.
Local lUsaTop                               //Verifica se utiliza ambiente TopConnect

DEFAULT lUsaTop := .T.  

#IFDEF TOP
	lUsaTop := .T.
#ELSE
	lUsaTop := .F.
#ENDIF
/*********************************************************************************************
Define estrutura do array
*********************************************************************************************/
aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3",;
		   "NICKNAME","SHOWPESQ"}

aAdd( aSIX,{"MDS",;   									//Indice
			"1",;                 						//Ordem
			"MDS_FILIAL+DTOS(MDS_DATA)+MDS_PDV",;  			//Chave
			"Data + PDV ",;								//Descicao Port.
			"Data + PDV",;								//Descicao Spa.
			"Data + PDV",;								//Descicao Eng.
			"S",; 										//Proprietario
			"",;  										//F3
			"",;  										//NickName
			"S"}) 										//ShowPesq  

aAdd( aSIX,{"MDS",;   						  			//Indice
			"2",;                 						//Ordem
			"MDS_FILIAL+MDS_PDV+DTOS(MDS_DATA)",;				//Chave
			"Pdv + Data ",;								//Descicao Port.
			"Pdv + Data ",;								//Descicao Spa.
			"Pdv + Data ",;								//Descicao Eng.
			"S",; 										//Proprietario
			"",;  										//F3
			"",;  										//NickName
			"S"}) 										//ShowPesq  
			


/*********************************************************************************************
Grava as informacoes do array na tabela six
*********************************************************************************************/
ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !MsSeek(aSIX[i,1]+aSIX[i,2])
			RecLock("SIX",.T.)
			lDelInd := .F.
		Else
			RecLock("SIX",.F.)
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		EndIf
		
		If UPPER(AllTrim(CHAVE)) != UPPER(Alltrim(aSIX[i,3]))
			aAdd(aArqUpd,aSIX[i,1])
			lSix := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias += aSIX[i,1]+"/"
			EndIf
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			MsUnLock()
			cTexto  += (aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10))
			If lDelInd .AND. lUsaTop
				TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			Endif	
		EndIf
		IncProc("Atualizando índices...")
	EndIf
Next i

If lSix
	cTexto += " Indices atualizados  : "+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto
