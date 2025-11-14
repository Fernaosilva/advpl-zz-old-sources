#INCLUDE "PROTHEUS.CH"   
#INCLUDE "UPDDRO04.CH"
#include "TBICONN.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ UpdDro004 ³Autor  ³ Vendas Cliente       ³ Data ³ 18/10/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria o campo de endereco e nome do paciente na tabale LK9  ³±±
±±³          ³ (LOG DA ANVISA) para relatorio MATR924                     ³±±
±±³15/12/12  ³ Cria campos para atender versao 2.0 do xml                 ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGALOJA                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UpdDro04()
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
Local cMask     := STR0009 			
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
			RpcSetType(3) 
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
					
			ModAtuSX3()
		
			
			IncProc( dtoc( Date() )+" "+Time()+" "+"Fim - Dicionario de Dados" )
			Conout( dtoc( Date() )+" "+Time()+" "+"Fim - Dicionario de Dados" )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o Indice de dados.	  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( dtoc( Date() )+" "+Time()+" "+"Inicio - Indices " )
			Conout( dtoc( Date() )+" "+Time()+" "+"Inicio - Indices")
			cTexto += "Analisando Indices do Dicionario de Dados..."+CHR(13)+CHR(10)

			DroAtuSIX() 
			
			IncProc( dtoc( Date() )+" "+Time()+" "+"Fim - Indices" )
			Conout( dtoc( Date() )+" "+Time()+" "+"Fim - Indices" )


			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza a Base se Dados      .³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( dtoc( Date() )+" "+Time()+" "+"Inicio - Base de Dados" )
			Conout( dtoc( Date() )+" "+Time()+" "+"Inicio - Base de Dados")
			cTexto += "Analisando Base de Dados..."+CHR(13)+CHR(10)
					
			DROAtuBas()
	
			IncProc( dtoc( Date() )+" "+Time()+" "+"Fim - Base de Dados" )
			Conout( dtoc( Date() )+" "+Time()+" "+"Fim - Base de Dados" )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os Gatilhos          .³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( dtoc( Date() )+" "+Time()+" "+"Inicio - Gatilho(s)" )
			Conout( dtoc( Date() )+" "+Time()+" "+"Inicio - Gatilho(s)")
			cTexto += "Analisando Base de Dados..."+CHR(13)+CHR(10)
					
			AjustSX7()
	
			IncProc( dtoc( Date() )+" "+Time()+" "+"Fim - Gatilho(s)" )
			Conout( dtoc( Date() )+" "+Time()+" "+"Fim - Gatilho(s)" )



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
Local cUsadoOpc		:= ""		//Valor para o X3_USADO de campos opcionais
Local cReservOpc	:= ""		//Valor para o X3_RESERV de campos opcionais
Local cObrigatorio	:= ""		//Valor para o X3_OBRIGAT de campos opcionais
Local cOrdem        := ""       //Ordem para a gravacao dos campos.
Local lAtuLk9		:= .F.		// Utilizado para atualizar os campos que já existem na lk9 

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
SX3->( dbSeek( "LK9_REGMS" ) )
cUsadoOpc	:= SX3->X3_USADO
cReservOpc	:= SX3->X3_RESERV

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek( "LK9_END" ) )
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LK9"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LK9"
		cOrdem  := Soma1(SX3->X3_ORDEM)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela LK9   Enderco   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aAdd( aSX3,{"LK9",;										//Arquivo
				cOrdem,;			  						//Ordem
				"LK9_END",;		   							//Campo
				"C",;			   							//Tipo
				40,;			 							//Tamanho
				0,;					 						//Decimal
				"End Cliente",;		 						//Titulo
				"End Cliente",;								//Titulo SPA
				"End Cliente",; 							//Titulo ENG
				"Endereço Cliente",;						//Descricao
				"Endereço Cliente",;						//Descricao SPA
				"Endereço Cliente",;						//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;					   				//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"",;					 					//BROWSE
				"",;										//VISUAL
				"",;				   						//CONTEXT
				"",;										//OBRIGAT
				"",;										//VLDUSER
				"",;					   					//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"4",;				  						//FOLDER
				"S"})										//PYME
EndIf 

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek( "LK9_NOMEP" ) )
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LK9"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LK9"
		cOrdem := Iif (Alltrim(cOrdem) = "" , Soma1(SX3->X3_ORDEM), Soma1(cOrdem))
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela LK9  Nome paciente ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aAdd( aSX3,{"LK9",;										//Arquivo
				cOrdem,;			  						//Ordem
				"LK9_NOMEP",;		   						//Campo
				"C",;			   							//Tipo
				30,;			 							//Tamanho
				0,;					 						//Decimal
				"N. Pacient",;		 						//Titulo
				"N. Pacient",;								//Titulo SPA
				"N. Pacient",; 							//Titulo ENG
				"Nome Paciente",;						//Descricao
				"Nome Paciente",;						//Descricao SPA
				"Nome Paciente",;						//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;					   				//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"",;					 					//BROWSE
				"",;										//VISUAL
				"",;				   						//CONTEXT
				"",;										//OBRIGAT
				"",;										//VLDUSER
				"",;					   					//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"4",;				  						//FOLDER
				"S"})										//PYME
EndIf

// Inicio Versao 2.0

SX3->( dbSetOrder(2) )
SX3->( dbSeek( "LK9_CODPRO" ) )
cUsadoOpc		:= SX3->X3_USADO
cReservOpc		:= SX3->X3_RESERV
cObrigatorio	:= SX3->X3_OBRIGAT

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek( "LK9_CLASST" ) )
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LK9"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LK9"
		cOrdem := Iif (Alltrim(cOrdem) = "" , Soma1(SX3->X3_ORDEM), Soma1(cOrdem))
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela LK9 Classe Terapeutica ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aAdd( aSX3,{"LK9",;									//Arquivo
				cOrdem,;			  						//Ordem
				"LK9_CLASST",;	   						//Campo
				"C",;			   							//Tipo
				1,;				 							//Tamanho
				0,;					 						//Decimal
				"Clas. Terap.",;		 					//Titulo
				"Clas. Terap.",;							//Titulo SPA
				"Clas. Terap.",; 							//Titulo ENG
				"Classe Terapeutica",;					//Descricao
				"Classe Terapeutica",;					//Descricao SPA
				"Classe Terapeutica",;					//Descricao ENG
				"",;										//Picture
				"Vazio() .OR. Pertence('12')",;						//VALID                  
				cUsadoOpc,;				   				//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"N",;					 					//BROWSE
				"A",;										//VISUAL
				"R",;				   						//CONTEXT
				"" ,;							//OBRIGAT
				"",;										//VLDUSER
				"1=AntiMicrobiano;2=Sujeito a Controle Especial",; //CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"",;				  						//FOLDER
				"S"})										//PYME
Else
	Reclock("SX3",.F.)
	Replace SX3->X3_OBRIGAT With ""
	Replace SX3->X3_VALID With "Vazio() .OR. Pertence('12')"
	MsUnlock()
	lAtuLk9 := .T.
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek( "LK9_USOPRO" ) )
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LK9"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LK9"
		cOrdem := Iif (Alltrim(cOrdem) = "" , Soma1(SX3->X3_ORDEM), Soma1(cOrdem))
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela LK9 Uso Prolongado     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aAdd( aSX3,{"LK9",;									//Arquivo
				cOrdem,;			  						//Ordem
				"LK9_USOPRO",;	   						//Campo
				"C",;			   							//Tipo
				1,;				 							//Tamanho
				0,;					 						//Decimal
				"Uso Prolong.",;		 					//Titulo
				"Uso Prolong.",;							//Titulo SPA
				"Uso Prolong.",; 							//Titulo ENG
				"Uso Prolongado",;						//Descricao
				"Uso Prolongado",;						//Descricao SPA
				"Uso Prolongado",;						//Descricao ENG
				"",;										//Picture
				"Vazio() .OR. Pertence('SN')",;	//VALID                  
				cUsadoOpc,;				   				//USADO
				"'N'",;									//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"A",;										//VISUAL
				"R",;				   						//CONTEXT
				"",;										//OBRIGAT
				"",;										//VLDUSER
				"S=Sim;N=Nao",;							 //CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"",;				  						//FOLDER
				"S"})										//PYME
Else

	Reclock("SX3",.F.)
	Replace SX3->X3_OBRIGAT With ""
	Replace SX3->X3_VALID With "Vazio() .OR. Pertence('SN')"
	MsUnlock()
	lAtuLk9 := .T.

EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek( "LK9_CIDPA" ) )
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LK9"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LK9"
		cOrdem := Iif (Alltrim(cOrdem) = "" , Soma1(SX3->X3_ORDEM), Soma1(cOrdem))
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela LK9 Cid Paciente       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aAdd( aSX3,{"LK9",;									//Arquivo
				cOrdem,;			  						//Ordem
				"LK9_CIDPA",;		   						//Campo
				"C",;			   							//Tipo
				4,;				 							//Tamanho
				0,;					 						//Decimal
				"CID Pac.",;			 					//Titulo
				"CID Pac.",;								//Titulo SPA
				"CID Pac.",; 								//Titulo ENG
				"CID Paciente",;							//Descricao
				"CID Paciente",;							//Descricao SPA
				"CID Paciente",;							//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   				//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"N",;					 					//BROWSE
				"A",;										//VISUAL
				"R",;				   						//CONTEXT
				"",;										//OBRIGAT
				"",;										//VLDUSER
				"",;										//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek( "LK9_IDADEP" ) )
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LK9"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LK9"
		cOrdem := Iif (Alltrim(cOrdem) = "" , Soma1(SX3->X3_ORDEM), Soma1(cOrdem))
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela LK9 Idade Paciente     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aAdd( aSX3,{"LK9",;									//Arquivo
				cOrdem,;			  						//Ordem
				"LK9_IDADEP",;	   						//Campo
				"N",;			   							//Tipo
				3,;				 							//Tamanho
				0,;					 						//Decimal
				"Idade Pac.",;		 					//Titulo
				"Idade Pac.",;							//Titulo SPA
				"Idade Pac.",; 							//Titulo ENG
				"Idade Paciente",;						//Descricao
				"Idade Paciente",;						//Descricao SPA
				"Idade Paciente",;						//Descricao ENG
				"@E 999",;									//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   				//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"N",;					 					//BROWSE
				"A",;										//VISUAL
				"R",;				   						//CONTEXT
				""	,;										//OBRIGAT
				"",;										//VLDUSER
				"",;										//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek( "LK9_UNIDAP" ) )
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LK9"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LK9"
		cOrdem := Iif (Alltrim(cOrdem) = "" , Soma1(SX3->X3_ORDEM), Soma1(cOrdem))
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela LK9 Unidade Idade Pac. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aAdd( aSX3,{"LK9",;									//Arquivo
				cOrdem,;			  						//Ordem
				"LK9_UNIDAP",;	   						//Campo
				"C",;			   							//Tipo
				1,;				 							//Tamanho
				0,;					 						//Decimal
				"Unid. Idade",;		 					//Titulo
				"Unid. Idade",;							//Titulo SPA
				"Unid. Idade",; 							//Titulo ENG
				"Unidade Idade Pac.",;					//Descricao
				"Unidade Idade Pac.",;					//Descricao SPA
				"Unidade Idade Pac.",;					//Descricao ENG
				"",;										//Picture
				"Pertence('12')",;						//VALID                  
				cUsadoOpc,;				   				//USADO
				"'1'",;									//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"N",;					 					//BROWSE
				"A",;										//VISUAL
				"R",;				   						//CONTEXT
				"" ,;										//OBRIGAT
				"",;										//VLDUSER
				"1=Anos;2=Meses",; 						//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek( "LK9_SEXOPA" ) )
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LK9"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LK9"
		cOrdem := Iif (Alltrim(cOrdem) = "" , Soma1(SX3->X3_ORDEM), Soma1(cOrdem))
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela LK9 Sexo Paciente      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aAdd( aSX3,{"LK9",;									//Arquivo
				cOrdem,;			  						//Ordem
				"LK9_SEXOPA",;	   						//Campo
				"C",;			   							//Tipo
				1,;				 							//Tamanho
				0,;					 						//Decimal
				"Sexo Pac.",;			 					//Titulo
				"Sexo Pac.",;								//Titulo SPA
				"Sexo Pac.",; 								//Titulo ENG
				"Sexo Paciente",;							//Descricao
				"Sexo Paciente",;							//Descricao SPA
				"Sexo Paciente",;							//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   				//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"N",;					 					//BROWSE
				"A",;										//VISUAL
				"R",;				   						//CONTEXT
				"" ,;										//OBRIGAT
				"",;										//VLDUSER
				"1=Masculino;2=Feminino",;				//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek( "LK9_TPCAD" ) )
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LK9"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LK9"
		cOrdem := Iif (Alltrim(cOrdem) = "" , Soma1(SX3->X3_ORDEM), Soma1(cOrdem))
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela LK9 Tipo Cadastro      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aAdd( aSX3,{"LK9",;									//Arquivo
				cOrdem,;			  						//Ordem
				"LK9_TPCAD",;	   							//Campo
				"C",;			   							//Tipo
				1,;				 							//Tamanho
				0,;					 						//Decimal
				"Tp. Cadastro",;		 					//Titulo
				"Tp. Cadastro",;							//Titulo SPA
				"Tp. Cadastro",; 							//Titulo ENG
				"Tipo de Cadastro",;						//Descricao
				"Tipo de Cadastro",;						//Descricao SPA
				"Tipo de Cadastro",;						//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   				//USADO
				"'1'",;									//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"N",;					 					//BROWSE
				"V",;										//VISUAL
				"R",;				   						//CONTEXT
				""	,;										//OBRIGAT
				"",;										//VLDUSER
				"",; 										//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"",;				  						//FOLDER
				"S"})										//PYME
EndIf

// Atualizacoes de campos na LK9 
SX3->( dbSetOrder(2) )
If SX3->(dbSeek("LK9_CONPRO" ) ) .AND. SX3->X3_TAMANHO <> 5
	Reclock("SX3",.F.)
	Replace SX3->X3_TAMANHO With 5
	MsUnlock()
	lAtuLk9 := .T.
EndIf

SX3->( dbSetOrder(2) )
If SX3->(dbSeek("LK9_CIDPA" ) ) .AND. SX3->X3_TAMANHO <> 4
	Reclock("SX3",.F.)
	Replace SX3->X3_TAMANHO With 4
	MsUnlock()
	lAtuLk9 := .T.
EndIf
   
SX3->( dbSetOrder(2) )
If SX3->(dbSeek("LK9_USOPRO" ) ) .AND. SX3->X3_RELACAO <> "'N'"
	Reclock("SX3",.F.)
	Replace SX3->X3_VALID With "Pertence('SN')"
	Replace SX3->X3_RELACAO With "'N'"
	Replace SX3->X3_CBOX With "S=Sim;N=Nao"
	MsUnlock()
	lAtuLk9 := .T.
EndIf

If lAtuLk9 
	X31UpdTable("LK9")
	Conout("Atualizando campos LK9")
	If __GetX31Error()
		Alert(__GetX31Trace())
	Aviso(STR0017, STR0021 + "LK9" + STR0012, {STR0020},2)  	//"Atencao!",	"Ocorreu um erro desconhecido durante a atualizacao da tabela : ",	". Verifique a integridade do dicionario e da tabela.",	"Continuar"
	Conout(STR0017 +' ' + STR0021 + " LK9 " + STR0012)					 	   	//"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
	EndIf
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek( "B1_CLASSTE" ) )
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SB1"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SB1"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela LK9 Classe Terapeutica ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aAdd( aSX3,{"SB1",;									//Arquivo
				cOrdem,;			  						//Ordem
				"B1_CLASSTE",;	   						//Campo
				"C",;			   							//Tipo
				1,;				 							//Tamanho
				0,;					 						//Decimal
				"Clas. Terap.",;		 					//Titulo
				"Clas. Terap.",;							//Titulo SPA
				"Clas. Terap.",; 							//Titulo ENG
				"Classe Terapeutica",;					//Descricao
				"Classe Terapeutica",;					//Descricao SPA
				"Classe Terapeutica",;					//Descricao ENG
				"",;										//Picture
				"Vazio() .OR. Pertence('12')",;						//VALID                  
				cUsadoOpc,;				   				//USADO
				"",;									//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"N",;					 					//BROWSE
				"A",;										//VISUAL
				"R",;				   						//CONTEXT
				""  ,;							//OBRIGAT
				"",;										//VLDUSER
				"1=AntiMicrobiano;2=Sujeito a Controle Especial",; //CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"8",;				  						//FOLDER
				"S"})										//PYME
Else
	Reclock("SX3",.F.)
	Replace SX3->X3_OBRIGAT With ""
	Replace SX3->X3_RELACAO With ""
	Replace SX3->X3_VALID With "Vazio() .OR. Pertence('12')"
	MsUnlock()

	X31UpdTable("SB1")
	Conout("Atualizando campos SB1")
	If __GetX31Error()
		Alert(__GetX31Trace())
	Aviso(STR0017, STR0021 + "SB1" + STR0012, {STR0020},2)  	//"Atencao!",	"Ocorreu um erro desconhecido durante a atualizacao da tabela : ",	". Verifique a integridade do dicionario e da tabela.",	"Continuar"
	Conout(STR0017 +' ' + STR0021 + " SB1 " + STR0012)					 	   	//"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
	EndIf

EndIf


SX3->( dbSetOrder(2) )
If SX3->( !dbSeek( "BI_CLASSTE" ) )
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SBI"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SBI"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela SBI Classe Terapeutica ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aAdd( aSX3,{"SBI",;									//Arquivo
				cOrdem,;			  						//Ordem
				"BI_CLASSTE",;	   						//Campo
				"C",;			   							//Tipo
				1,;				 							//Tamanho
				0,;					 						//Decimal
				"Clas. Terap.",;		 					//Titulo
				"Clas. Terap.",;							//Titulo SPA
				"Clas. Terap.",; 							//Titulo ENG
				"Classe Terapeutica",;					//Descricao
				"Classe Terapeutica",;					//Descricao SPA
				"Classe Terapeutica",;					//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   				//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"N",;					 					//BROWSE
				"A",;										//VISUAL
				"R",;				   						//CONTEXT
				""  , ;							//OBRIGAT
				"",;										//VLDUSER
				"",; 										//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"",;				  						//FOLDER
				"S"})										//PYME
Else
	Reclock("SX3",.F.)
	Replace SX3->X3_OBRIGAT With ""
	MsUnlock()

	X31UpdTable("SBI")
	Conout("Atualizando campos SBI")
	If __GetX31Error()
		Alert(__GetX31Trace())
	Aviso(STR0017, STR0021 + "SBI" + STR0012, {STR0020},2)  	//"Atencao!",	"Ocorreu um erro desconhecido durante a atualizacao da tabela : ",	". Verifique a integridade do dicionario e da tabela.",	"Continuar"
	Conout(STR0017 +' ' + STR0021 + " SBI " + STR0012)					 	   	//"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
	EndIf

EndIf

// Fim 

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
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³DroAtuSIX  ³Autor  ³ Vendas Cliente       ³ Data ³ 18/03/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao de processamento da gravacao do SIX                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function DroAtuSIX()

//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME
Local cTexto := ''
Local lSIX   := .F.
Local lNew   := .F.
Local aSIX   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cAlias := ''
Local nOrdem := 0 

If (cPaisLoc == "BRA")
	aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}
EndIf

/*****************************************************
Inclusao de registros na tabela
*****************************************************/
aAdd( aSIX ,{"LX5" ,"2" ,"LX5_FILIAL+LX5_TABELA+LX5_CHAVE" ,"Tabela+Chave" ,"Tabela+Chave" ,"Tabela+Chave","S","S"})

ProcRegua(Len(aSIX))

dbSelectArea("SIX")
dbSetOrder(1)

For i:= 1 To Len(aSIX)
		If dbSeek(aSIX[i,1])
			While SIX->( !Eof() ) .AND. aSIX[i,1] == SIX->INDICE
				If !(UPPER(Alltrim(aSIX[i,3]))==UPPER(AllTrim(SIX->CHAVE)))
					lNew	:= .T.
					nOrdem := SIX->ORDEM +1 
				Else
					lNew:= .F.
					nOrdem := 0 
				EndIf
				SIX->(dbSkip())
			End
		EndIf
		
		If lNew 
			aSIX[i,2] := Alltrim(Str(nOrdem))  
		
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
Next i
SIX->(dbCloseArea())

cTabOk	:= ""
For i := 1 To Len(aArqUpd)
	
	If !(aArqUpd[i] $ cTabOk ) .And. SX2->( DbSeek( aArqUpd[i] ) )
		cTabOk	+=	aArqUpd[i]+"/"
		cArquivo := AllTrim(SX2->X2_PATH) + AllTrim(SX2->X2_ARQUIVO)
		// Abrindo as tabelas em modo Exclusivo
		If Select( aArqUpd[i]) > 0
			(aArqUpd[i])->( DbCloseArea() )
		EndIf
		ChkFile( aArqUpd[i],.T.,aArqUpd[i] )
		dbSelectArea(aArqUpd[i])
		X31IndErase(aArqUpd[i], cArquivo, __cRdd)
		DbCloseArea()
	EndIf
Next i

/*****************************************************
alteracaoes nos campos dos registros na tabela
*****************************************************/


Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³DROAtuBas  ³Autor  ³ Vendas Cliente       ³ Data ³ 17/12/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao Atualizacao Tabela LX5                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function DROAtuBas()

Local nX   	:= 0 
Local aDados	:= {}
Local nOrdem	:= 0 

aAdd(aDados, {"","T1","5"		,"RECEITA ANTIMICROBIANO EM 2 VIAS","RECEITA ANTIMICROBIANO EM 2 VIAS","RECEITA ANTIMICROBIANO EM 2 VIAS" })	
aAdd(aDados, {"","T3","COREN"	,"CONSELHO REGIONAL DE ENFERMAGEM","CONSELHO REGIONAL DE ENFERMAGEM","CONSELHO REGIONAL DE ENFERMAGEM" })
aAdd(aDados, {"","T6","8"		,"POR DESVIO DE QUALIDADE","POR DESVIO DE QUALIDADE","POR DESVIO DE QUALIDADE"})
aAdd(aDados, {"","T6","9"		,"RECOLHIMENTO DO FABRICANTE","RECOLHIMENTO DO FABRICANTE","RECOLHIMENTO DO FABRICANTE"})

dbSelectArea("SIX")
dbSetOrder(1)
If dbSeek("LX5")
	While SIX->( !EOF()) .AND. "LX5" == SIX->INDICE
		If ("LX5_FILIAL+LX5_TABELA+LX5_CHAVE" ==UPPER(AllTrim(SIX->CHAVE)))
			nOrdem := Val(SIX->ORDEM)
		EndIf
		SIX->(dbSkip())
	End	
EndIf


If AliasInDic("LX5") .AND. nOrdem > 0 
	dbSelectArea("LX5")
	dbSetOrder(nOrdem) //LX5_FILIAL+LX5_TABELA+LX5_CHAVE
	
	BEGIN Transaction
	
		For nX := 1 to Len(aDados)     
			If !(MsSeek(xFilial("LX5")+aDados[nX][2]+aDados[nX][3]))
				Conout( dtoc( Date() )+" "+Time()+" "+" Atualizando LX5 - Tabela" + aDados[nX][2] + " Chave "  + aDados[nX][2])
				Reclock("LX5",.T.)		 	
			 	REPLACE LX5_FILIAL	WITH aDados[nX][1]
				REPLACE LX5_TABELA	WITH aDados[nX][2]
				REPLACE LX5_CHAVE		WITH aDados[nX][3]
				REPLACE LX5_DESCRI	WITH aDados[nX][4]
				REPLACE LX5_DESCSP	WITH aDados[nX][5]
				REPLACE LX5_DESCEN	WITH aDados[nX][6]
				MsUnLock()
			Else
				Conout( dtoc( Date() )+" "+Time()+" "+" Atualizando LX5 - Tabela" + aDados[nX][2] + " Chave "  + aDados[nX][2] + " ja cadastrada"  )
			EndIf
		Next nX	 
	
	END Transaction
EndIf
	
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AjustSX7   ³Autor  ³ Vendas Cliente       ³ Data ³ 17/12/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao Atualizacao Tabela SX7 - Gatilhos                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Static Function AjustSX7()
Local aArea	:= GetArea()
Local cCampoX7  := "LK9_CODPRO"
Local cSeqX7	 := "002"

//:: SX7 - Adicionar Gatilho
SX7->( dbSetOrder(1) )
If ! SX7->( dbSeek(cCampoX7+cSeqX7) )
	RecLock("SX7", .T. )
	SX7->X7_CAMPO 	 	:= cCampoX7
	SX7->X7_SEQUENC	:= cSeqX7
	SX7->X7_REGRA 		:= "SB1->B1_CLASSTE"
	SX7->X7_CDOMIN 	:=	"LK9_CLASST"
	SX7->X7_ALIAS 		:= "SB1"
	SX7->X7_TIPO 		:= "P"
	SX7->X7_SEEK 		:= "S"     
	SX7->X7_ORDEM     := 1
	SX7->X7_CHAVE 		:= "xFilial('SB1')+M->LK9_CODPRO"
	SX7->X7_PROPRI 	:= "S"
	SX7->( MsUnLock() )
Endif
	                   
RestArea( aArea )
Return Nil


