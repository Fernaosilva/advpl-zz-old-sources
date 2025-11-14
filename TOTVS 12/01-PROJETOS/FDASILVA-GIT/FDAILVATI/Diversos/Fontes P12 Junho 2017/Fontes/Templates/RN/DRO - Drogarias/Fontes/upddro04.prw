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

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza as Abas          .³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( dtoc( Date() )+" "+Time()+" "+"Inicio - Pasta(s)" )
			Conout( dtoc( Date() )+" "+Time()+" "+"Inicio - Pasta(s)")
			cTexto += "Analisando Base de Dados..."+CHR(13)+CHR(10)
			FSAtuSXA( @cTexto )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX6         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cTexto += "Dicionário de parâmetros" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..."  //"Dicionário de parâmetros"
			FSAtuSX6( @cTexto )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			// Atualiza o dicionário SXB
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			cTexto += "Dicionário de consultas padrão" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..."  //Dicionário de consultas padrão
			
			FSAtuSXB()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os helps                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cTexto +=  "Helps de Campo - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..."  //"Helps de Campo - "
			LJ114HLPAtu( @cTexto )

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
Local cObrigatorio	:= "€"		//Valor para o X3_OBRIGAT de campos opcionais
Local cOrdem        := ""       //Ordem para a gravacao dos campos.
Local lAtuLk9		:= .F.		// Utilizado para atualizar os campos que já existem na lk9 
Local lAtuLkb		:= .F.		// Utilizado para atualizar os campos que já existem na lkb 
Local lAtuSB1		:= .F.		// Utilizado para atualizar os campos que já existem na SB1 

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
	SX3->(MsUnlock())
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
If SX3->( !dbSeek( "LK9_QUANTP" ) )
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
				cOrdem,;			  					//Ordem
				"LK9_QUANTP",;	   						//Campo
				"N",;			   						//Tipo
				11,;				 					//Tamanho
				2,;					 					//Decimal
				"Qtd. Presc.",;		 					//Titulo
				"Qtd. Presc.",;							//Titulo SPA
				"Qtd. Presc.",; 						//Titulo ENG
				"Qtd. Prescrita",;						//Descricao
				"Qtd. Prescrita",;						//Descricao SPA
				"Qtd. Prescrita",;						//Descricao ENG
				"@E 99999999.99",;						//Picture
				"",;									//VALID                  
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
	
	aAdd( aSX3,{"LK9",;										//Arquivo
				cOrdem,;			  						//Ordem
				"LK9_UNIDAP",;	   							//Campo
				"C",;			   							//Tipo
				1,;				 							//Tamanho
				0,;					 						//Decimal
				"Unid. Idade",;		 						//Titulo
				"Unid. Idade",;								//Titulo SPA
				"Unid. Idade",; 							//Titulo ENG
				"Unidade Idade Pac.",;						//Descricao
				"Unidade Idade Pac.",;						//Descricao SPA
				"Unidade Idade Pac.",;						//Descricao ENG
				"",;										//Picture
				"Pertence('12')",;							//VALID                  
				cUsadoOpc,;				   					//USADO
				"'1'",;										//RELACAO - default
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
				"1=Anos;2=Meses",; 							//CBOX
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

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek( "LK9_OBSPER" ) )
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LK9"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LK9"
		cOrdem := Iif (Alltrim(cOrdem) = "" , Soma1(SX3->X3_ORDEM), Soma1(cOrdem))
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela LK9  - Campos Observacao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aAdd( aSX3,{"LK9",;									//Arquivo
				cOrdem,;			  						//Ordem
				"LK9_OBSPER",;	   							//Campo
				"M",;			   							//Tipo
				10 ,;				 							//Tamanho
				0  ,;					 						//Decimal
				"Obs. Perda"  ,;		 					//Titulo
				"Obs. Perda",;							//Titulo SPA
				"Obs. Perda",; 							//Titulo ENG
				"Observação ",;						//Descricao
				"Observação ",;						//Descricao SPA
				"Observação ",;						//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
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
				"",;										//OBRIGAT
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


SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LK9_CODLIS") )  // Tipo de lista a qual o medicamento pertence
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LK9"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LK9"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"LK9",;										//Arquivo
				cOrdem,;			  						//Ordem
				"LK9_CODLIS",;	   							//Campo
				"C",;			   							//Tipo
				2,;				 							//Tamanho
				0,;					 						//Decimal
				"Cod.Lista",;		 						//Titulo
				"Cod.Lista",;								//Titulo SPA
				"Cod.Lista",; 								//Titulo ENG
				"Codigo da Lista",;							//Descricao
				"Codigo da Lista",;							//Descricao SPA
				"Codigo da Lista",;							//Descricao ENG
				"@!",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;					   				//USADO
				"",;										//RELACAO - default
				"LX5T8D",;									//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"N",;					 					//BROWSE
				"A",;										//VISUAL
				"R",;				   						//CONTEXT
				""  ,;										//OBRIGAT
				"",;										//VLDUSER
				"",;			 							//CBOX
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
If SX3->( !dbSeek("LK9_LIVRO") )  // Numero do livro na mudanca de lista
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LK9"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LK9"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"LK9",;										//Arquivo
				cOrdem,;			  						//Ordem
				"LK9_LIVRO",;	   							//Campo
				"C",;			   							//Tipo
				25,;				 						//Tamanho
				0,;					 						//Decimal
				"Livro Origem",;		 					//Titulo
				"Livro Origem",;							//Titulo SPA
				"Livro Origem",; 							//Titulo ENG
				"Livro de Origem do Prod.",;				//Descricao
				"Livro de Origem do Prod",;				//Descricao SPA
				"Livro de Origem do Prod",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"A",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LK9_PAGINA") )  // Numero da pagina na mudanca de lista
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LK9"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LK9"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"LK9",;										//Arquivo
				cOrdem,;			  						//Ordem
				"LK9_PAGINA",;	   							//Campo
				"C",;			   							//Tipo
				5,;				 						//Tamanho
				0,;					 						//Decimal
				"Num. Pagina",;		 					//Titulo
				"Num. Pagina",;							//Titulo SPA
				"Num. Pagina",; 							//Titulo ENG
				"Pagina Livro Origem",;				//Descricao
				"Pagina Livro Origem",;				//Descricao SPA
				"Pagina Livro Origem",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"A",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LX5_COMPLE") )  // Complemento do tipo de receita
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LX5"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LX5"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"LX5",;										//Arquivo
				cOrdem,;			  						//Ordem
				"LX5_COMPLE",;	   							//Campo
				"C",;			   							//Tipo
				15,;				 							//Tamanho
				0,;					 						//Decimal
				"Complemento",;		 						//Titulo
				"Complemento",;								//Titulo SPA
				"Complemento",; 								//Titulo ENG
				"Complemento",;							//Descricao
				"Complemento",;							//Descricao SPA
				"Complemento",;							//Descricao ENG
				"@!",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;					   				//USADO
				"",;										//RELACAO - default
				"",;	    								//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"N",;					 					//BROWSE
				"A",;										//VISUAL
				"R",;				   						//CONTEXT
				""  ,;										//OBRIGAT
				"",;										//VLDUSER
				"",;			 							//CBOX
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

SX3->( dbSetOrder(2) )
If SX3->(dbSeek("LK9_TIPMOV" ) ) 
	Reclock("SX3",.F.)
	Replace SX3->X3_VALID With "Pertence('1234567')"
	Replace SX3->X3_CBOX With "1=Compra;2=Venda;3=Transferencia;4=Perda;5=XML ANVISA;6=Inventario ANVISA;7=Estorno Compra"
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

// ajusta alteracoes na tabela de farmaceutico
SX3->( dbSetOrder(2) )
If SX3->(dbSeek("LKB_CPF" ) ) 
	Reclock("SX3",.F.)
	Replace SX3->X3_VALID With "T_DroCPF(M->LKB_CPF)"
	MsUnlock()
	lAtuLkb := .T.
EndIf

// ajusta alteracoes na tabela de farmaceutico
SX3->( dbSetOrder(2) )
If SX3->(dbSeek("LKB_CRF" ) ) 
	Reclock("SX3",.F.)
	Replace SX3->X3_VALID With "T_DroCRF(M->LKB_CRF)"
	MsUnlock()
	lAtuLkb := .T.
EndIf


If lAtuLkb 
	X31UpdTable("LKB")
	Conout("Atualizando campos LKB")
	If __GetX31Error()
		Alert(__GetX31Trace())
	Aviso(STR0017, STR0021 + "LKB" + STR0012, {STR0020},2)  	//"Atencao!",	"Ocorreu um erro desconhecido durante a atualizacao da tabela : ",	". Verifique a integridade do dicionario e da tabela.",	"Continuar"
	Conout(STR0017 +' ' + STR0021 + " LKB " + STR0012)					 	   	//"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
	EndIf
EndIf


                                             
// ajusta alteracoes na tabela de produto SB1
SX3->( dbSetOrder(2) )
If SX3->(dbSeek("B1_FABRIC" ) ) 
	Reclock("SX3",.F.)
	Replace SX3->X3_RELACAO With "Iif(!inclui,Posicione('SA2',1,xFilial('SA2')+M->B1_CODFAB+M->B1_LOJA,'A2_NOME'),'')"
	MsUnlock()
	lAtuLkb := .T.
EndIf

If lAtuSB1 
	X31UpdTable("SB1")
	Conout("Atualizando campos SB1")
	If __GetX31Error()
		Alert(__GetX31Trace())
	Aviso(STR0017, STR0021 + "SB1" + STR0012, {STR0020},2)  	//"Atencao!",	"Ocorreu um erro desconhecido durante a atualizacao da tabela : ",	". Verifique a integridade do dicionario e da tabela.",	"Continuar"
	Conout(STR0017 +' ' + STR0021 + " SB1 " + STR0012)					 	   	//"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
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
	
	aAdd( aSX3,{"SB1",;									    //Arquivo
				cOrdem,;			  						//Ordem
				"B1_CLASSTE",;	   							//Campo
				"C",;			   							//Tipo
				1,;				 							//Tamanho
				0,;					 						//Decimal
				"Clas. Terap.",;		 					//Titulo
				"Clas. Terap.",;							//Titulo SPA
				"Clas. Terap.",; 							//Titulo ENG
				"Classe Terapeutica",;						//Descricao
				"Classe Terapeutica",;						//Descricao SPA
				"Classe Terapeutica",;						//Descricao ENG
				"",;										//Picture
				"Vazio() .OR. Pertence('12')",;				//VALID                  
				cUsadoOpc,;				   					//USADO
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
				""  ,;										//OBRIGAT
				"",;										//VLDUSER
				"1=AntiMicrobiano;2=Sujeito a Controle Especial",; //CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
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
If SX3->( !dbSeek("B1_VDFORAU") )  // venda fora do estado
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SB1"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SB1"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela LK9 Classe Terapeutica ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aAdd( aSX3,{"SB1",;										//Arquivo
				cOrdem,;			  						//Ordem
				"B1_VDFORAU",;	   							//Campo
				"C",;			   							//Tipo
				1,;				 							//Tamanho
				0,;					 						//Decimal
				"Venda Fora UF",;		 					//Titulo
				"Venda Fora UF",;							//Titulo SPA
				"Venda Fora UF",; 							//Titulo ENG
				"Venda Fora do Est.",;						//Descricao
				"Venda Fora do Est.",;						//Descricao SPA
				"Venda Fora do Est.",;						//Descricao ENG
				"",;										//Picture
				"Vazio() .OR. Pertence('12')",;				//VALID                  
				cUsadoOpc,;				   					//USADO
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
				""  ,;										//OBRIGAT
				"",;										//VLDUSER
				"1=SIM;2=Não",; 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf


SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("B1_TIPMED") )  // Tipo de medicamentoo
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SB1"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SB1"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela LK9 Classe Terapeutica ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aAdd( aSX3,{"SB1",;										//Arquivo
				cOrdem,;			  						//Ordem
				"B1_TIPMED",;	   							//Campo
				"C",;			   							//Tipo
				6,;				 							//Tamanho
				0,;					 						//Decimal
				"Tipo Medic. ",;		 					//Titulo
				"Tipo Medic. ",;							//Titulo SPA
				"Tipo Medic. ",; 							//Titulo ENG
				"Tipo Medicamento",;						//Descricao
				"Tipo Medicamento",;						//Descricao SPA
				"Tipo Medicamento",;						//Descricao ENG
				"@!",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;					   				//USADO
				"",;										//RELACAO - default
				"LX5T7",;									//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"N",;					 					//BROWSE
				"A",;										//VISUAL
				"R",;				   						//CONTEXT
				""  ,;										//OBRIGAT
				"",;										//VLDUSER
				"",;			 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf


SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("B1_DESCTPM") )  // Descricao do Tipo de medicamentoo
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SB1"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SB1"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela LK9 Classe Terapeutica ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aAdd( aSX3,{"SB1",;										//Arquivo
				cOrdem,;			  						//Ordem
				"B1_DESCTPM",;	   							//Campo
				"C",;			   							//Tipo
				60,;				 						//Tamanho
				0,;					 						//Decimal
				"Desc.Tp.Med.",;		 					//Titulo
				"Desc.Tp.Med.",;							//Titulo SPA
				"Desc.Tp.Med.",; 							//Titulo ENG
				"Desc. Tipo de Medicamento",;				//Descricao
				"Desc. Tipo de Medicamento",;				//Descricao SPA
				"Desc. Tipo de Medicamento",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;					   				//USADO
				"",;										//RELACAO - default
				"",;										//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"N",;					 					//BROWSE
				"V",;										//VISUAL
				"R",;				   						//CONTEXT
				""  ,;										//OBRIGAT
				"",;										//VLDUSER
				"",;			 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf


SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("B1_CODLIS") )  // Tipo de lista a qual o medicamento pertence
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SB1"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SB1"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela LK9 Classe Terapeutica ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aAdd( aSX3,{"SB1",;										//Arquivo
				cOrdem,;			  						//Ordem
				"B1_CODLIS",;	   							//Campo
				"C",;			   							//Tipo
				2,;				 							//Tamanho
				0,;					 						//Decimal
				"Cod.Lista",;		 						//Titulo
				"Cod.Lista",;								//Titulo SPA
				"Cod.Lista",; 								//Titulo ENG
				"Codigo da Lista",;							//Descricao
				"Codigo da Lista",;							//Descricao SPA
				"Codigo da Lista",;							//Descricao ENG
				"@!",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;					   				//USADO
				"",;										//RELACAO - default
				"LX5T8D",;									//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"N",;					 					//BROWSE
				"A",;										//VISUAL
				"R",;				   						//CONTEXT
				""  ,;										//OBRIGAT
				"",;										//VLDUSER
				"",;			 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("B1_DESCLIS") )  // Descricao de lista a qual o medicamento pertence
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SB1"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SB1"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela LK9 Classe Terapeutica ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aAdd( aSX3,{"SB1",;										//Arquivo
				cOrdem,;			  						//Ordem
				"B1_DESCLIS",;	   							//Campo
				"C",;			   							//Tipo
				60,;				 						//Tamanho
				0,;					 						//Decimal
				"Desc. Lista",;		 						//Titulo
				"Desc. Lista",;								//Titulo SPA
				"Desc. Lista",; 							//Titulo ENG
				"Descricao da Lista",;						//Descricao
				"Descricao da Lista",;						//Descricao SPA
				"Descricao da Lista",;						//Descricao ENG
				"@!",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;					   				//USADO
				"",;										//RELACAO - default
				"",;										//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"N",;					 					//BROWSE
				"V",;										//VISUAL
				"R",;				   						//CONTEXT
				"" ,;										//OBRIGAT
				"",;										//VLDUSER
				"",;			 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("B1_CONCENT") )  // Concentracao do produto
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SB1"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SB1"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela LK9 Classe Terapeutica ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aAdd( aSX3,{"SB1",;										//Arquivo
				cOrdem,;			  						//Ordem
				"B1_CONCENT",;	   							//Campo
				"C",;			   							//Tipo
				15,;				 						//Tamanho
				0,;					 						//Decimal
				"Concentracao",;							//Titulo
				"Concentracao",;							//Titulo SPA
				"Concentracao",; 							//Titulo ENG
				"Concentracao do Ativo",;					//Descricao
				"Concentracao do Ativo",;					//Descricao SPA
				"Concentracao do Ativo",;					//Descricao ENG
				"@!",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;					   				//USADO
				"",;										//RELACAO - default
				"",;										//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"N",;					 					//BROWSE
				"A",;										//VISUAL
				"R",;				   						//CONTEXT
				""  ,;										//OBRIGAT
				"",;										//VLDUSER
				"",;			 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf


SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("B1_QTDEMBA") )  // Quantidade Embalagem 
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SB1"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SB1"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela LK9 Classe Terapeutica ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aAdd( aSX3,{"SB1",;										//Arquivo
				cOrdem,;			  						//Ordem
				"B1_QTDEMBA",;	   							//Campo
				"C",;			   							//Tipo
				6,;				 							//Tamanho
				0,;					 						//Decimal
				"Unidades",;								//Titulo
				"Unidades",;								//Titulo SPA
				"Unidades",; 								//Titulo ENG
				"Qtd. conteudo Embalagem",;					//Descricao
				"Qtd. conteudo Embalagem",;					//Descricao SPA
				"Qtd. conteudo Embalagem",;					//Descricao ENG
				"@!",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;					   				//USADO
				"",;										//RELACAO - default
				"",;										//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"N",;					 					//BROWSE
				"A",;										//VISUAL
				"R",;				   						//CONTEXT
				""  ,;										//OBRIGAT
				"",;										//VLDUSER
				"",;			 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf


SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("B1_OBSALTE") )  // venda fora do estado
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SB1"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SB1"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"SB1",;									//Arquivo
				cOrdem,;			  						//Ordem
				"B1_OBSALTE",;	   						//Campo
				"C",;			   							//Tipo
				150,;				 						//Tamanho
				0,;					 						//Decimal
				"OBs Alt/Inclu",;		 					//Titulo
				"OBs Alt/Inclu",;							//Titulo SPA
				"OBs Alt/Inclu",; 							//Titulo ENG
				"OBs de Inclusao/Alter",;					//Descricao
				"OBs de Inclusao/Alter",;					//Descricao SPA
				"OBs de Inclusao/Alter",;					//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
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
				cObrigatorio,;							 //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 										//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf


SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("B1_USAPRO") )  // usuario que aprovou a manutencao
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SB1"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SB1"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"SB1",;										//Arquivo
				cOrdem,;			  						//Ordem
				"B1_USAPRO",;	   							//Campo
				"C",;			   							//Tipo
				25,;				 						//Tamanho
				0,;					 						//Decimal
				"Usu. Aprova",;		 					//Titulo
				"Usu. Aprova",;							//Titulo SPA
				"Usu. Aprova",; 							//Titulo ENG
				"Usu. que aprovou o Orc.",;				//Descricao
				"Usu. que aprovou o Orc.",;				//Descricao SPA
				"Usu. que aprovou o Orc.",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"N",;					 					//BROWSE
				"V",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 										//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("B1_USVENDA") )  // Usuario que vendeu
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SB1"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SB1"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"SB1",;										//Arquivo
				cOrdem,;			  						//Ordem
				"B1_USVENDA",;	   							//Campo
				"C",;			   							//Tipo
				25,;				 						//Tamanho
				0,;					 						//Decimal
				"Usuario Orc.",;		 					//Titulo
				"Usuario Orc.",;							//Titulo SPA
				"Usuario Orc.",; 							//Titulo ENG
				"Usu. que realizou o Orc.",;				//Descricao
				"Usu. que realizou o Orc.",;				//Descricao SPA
				"Usu. que realizou o Orc.",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"V",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("B1_LIVRO") )  // Numero do livro na mudanca de lista
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SB1"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SB1"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"SB1",;										//Arquivo
				cOrdem,;			  						//Ordem
				"B1_LIVRO",;	   							//Campo
				"C",;			   							//Tipo
				25,;				 						//Tamanho
				0,;					 						//Decimal
				"Livro Origem",;		 					//Titulo
				"Livro Origem",;							//Titulo SPA
				"Livro Origem",; 							//Titulo ENG
				"Livro de Origem do Prod.",;				//Descricao
				"Livro de Origem do Prod",;				//Descricao SPA
				"Livro de Origem do Prod",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"A",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("B1_PAGINA") )  // Numero da pagina na mudanca de lista
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SB1"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SB1"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"SB1",;										//Arquivo
				cOrdem,;			  						//Ordem
				"B1_PAGINA",;	   							//Campo
				"C",;			   							//Tipo
				5,;				 						//Tamanho
				0,;					 						//Decimal
				"Num. Pagina",;		 					//Titulo
				"Num. Pagina",;							//Titulo SPA
				"Num. Pagina",; 							//Titulo ENG
				"Pagina Livro Origem",;				//Descricao
				"Pagina Livro Origem",;				//Descricao SPA
				"Pagina Livro Origem",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"A",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("B1_SUBATIV") )  // Substancia Ativa
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SB1"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SB1"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela LK9 Classe Terapeutica ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aAdd( aSX3,{"SB1",;										//Arquivo
				cOrdem,;			  						//Ordem
				"B1_SUBATIV",;	   							//Campo
				"C",;			   							//Tipo
				60,;				 						//Tamanho
				0,;					 						//Decimal
				"Subs. Ativa ",;							//Titulo
				"Subs. Ativa ",;							//Titulo SPA
				"Subs. Ativa ",; 							//Titulo ENG
				"Substancia Ativa",;					//Descricao
				"Substancia Ativa",;					//Descricao SPA
				"Substancia Ativa",;					//Descricao ENG
				"@!",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;					   				//USADO
				"",;										//RELACAO - default
				"",;										//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"N",;					 					//BROWSE
				"A",;										//VISUAL
				"R",;				   						//CONTEXT
				""  ,;										//OBRIGAT
				"",;										//VLDUSER
				"",;			 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("B1_DCB") )  // A DCB é a nomenclatura genérica a ser utilizada no país para insumos farmacêuticos, soros hiperimunes, vacinas, radiofármaco
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SB1"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SB1"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela LK9 Classe Terapeutica ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aAdd( aSX3,{"SB1",;										//Arquivo
				cOrdem,;			  						//Ordem
				"B1_DCB",;	   							//Campo
				"C",;			   							//Tipo
				15,;				 						//Tamanho
				0,;					 						//Decimal
				"DCB ",;							//Titulo
				"DCB ",;							//Titulo SPA
				"DCB ",; 							//Titulo ENG
				"DCB",;					//Descricao
				"DCB",;					//Descricao SPA
				"DCB",;					//Descricao ENG
				"@!",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;					   				//USADO
				"",;										//RELACAO - default
				"",;										//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"N",;					 					//BROWSE
				"A",;										//VISUAL
				"R",;				   						//CONTEXT
				""  ,;										//OBRIGAT
				"",;										//VLDUSER
				"",;			 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf


SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LEL_OBSALT") )  // venda fora do estado
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LEL"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LEL"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"LEL",;									//Arquivo
				cOrdem,;			  						//Ordem
				"LEL_OBSALT",;	   						//Campo
				"C",;			   							//Tipo
				150,;				 						//Tamanho
				0,;					 						//Decimal
				"OBs Alt/Inclu",;		 					//Titulo
				"OBs Alt/Inclu",;							//Titulo SPA
				"OBs Alt/Inclu",; 							//Titulo ENG
				"OBs de Inclusao/Alter",;					//Descricao
				"OBs de Inclusao/Alter",;					//Descricao SPA
				"OBs de Inclusao/Alter",;					//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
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
				cObrigatorio,;								 //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 										//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LEO_OBSALT") )  // venda fora do estado
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LEO"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LEO"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"LEO",;									//Arquivo
				cOrdem,;			  						//Ordem
				"LEO_OBSALT",;	   						//Campo
				"C",;			   							//Tipo
				150,;				 						//Tamanho
				0,;					 						//Decimal
				"OBs Alt/Inclu",;		 					//Titulo
				"OBs Alt/Inclu",;							//Titulo SPA
				"OBs Alt/Inclu",; 							//Titulo ENG
				"OBs de Inclusao/Alter",;					//Descricao
				"OBs de Inclusao/Alter",;					//Descricao SPA
				"OBs de Inclusao/Alter",;					//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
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
				cObrigatorio,;							    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 										//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LEO_USAPRO") )  // venda fora do estado
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LEO"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LEO"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"LEO",;										//Arquivo
				cOrdem,;			  						//Ordem
				"LEO_USAPRO",;	   							//Campo
				"C",;			   							//Tipo
				25,;				 						//Tamanho
				0,;					 						//Decimal
				"Usu. Aprova",;		 					//Titulo
				"Usu. Aprova",;							//Titulo SPA
				"Usu. Aprova",; 							//Titulo ENG
				"Usu. que aprovou o Orc.",;				//Descricao
				"Usu. que aprovou o Orc.",;				//Descricao SPA
				"Usu. que aprovou o Orc.",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"V",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LEO_USVEND") )  // venda fora do estado
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LEO"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LEO"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"LEO",;										//Arquivo
				cOrdem,;			  						//Ordem
				"LEO_USVENDA",;	   							//Campo
				"C",;			   							//Tipo
				25,;				 						//Tamanho
				0,;					 						//Decimal
				"Usuario Orc.",;		 					//Titulo
				"Usuario Orc.",;							//Titulo SPA
				"Usuario Orc.",; 							//Titulo ENG
				"Usu. que realizou o Orc.",;				//Descricao
				"Usu. que realizou o Orc.",;				//Descricao SPA
				"Usu. que realizou o Orc.",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"V",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf



SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LEK_OBSALT") )  // venda fora do estado
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LEK"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LEK"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"LEK",;									//Arquivo
				cOrdem,;			  						//Ordem
				"LEK_OBSALT",;	   						//Campo
				"C",;			   							//Tipo
				150,;				 						//Tamanho
				0,;					 						//Decimal
				"OBs Alt/Inclu",;		 					//Titulo
				"OBs Alt/Inclu",;							//Titulo SPA
				"OBs Alt/Inclu",; 							//Titulo ENG
				"OBs de Inclusao/Alter",;					//Descricao
				"OBs de Inclusao/Alter",;					//Descricao SPA
				"OBs de Inclusao/Alter",;					//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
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
				cObrigatorio,;								//X3_OBRIGAT
				"",;										//VLDUSER
				"",; 										//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LEK_USAPRO") )  // venda fora do estado
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LEK"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LEK"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"LEK",;										//Arquivo
				cOrdem,;			  						//Ordem
				"LEK_USAPRO",;	   							//Campo
				"C",;			   							//Tipo
				25,;				 						//Tamanho
				0,;					 						//Decimal
				"Usu. Aprova",;		 					//Titulo
				"Usu. Aprova",;							//Titulo SPA
				"Usu. Aprova",; 							//Titulo ENG
				"Usu. que aprovou o Orc.",;				//Descricao
				"Usu. que aprovou o Orc.",;				//Descricao SPA
				"Usu. que aprovou o Orc.",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"V",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LEK_USVEND") )  // venda fora do estado
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LEK"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LEK"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"LEK",;										//Arquivo
				cOrdem,;			  						//Ordem
				"LEK_USVENDA",;	   							//Campo
				"C",;			   							//Tipo
				25,;				 						//Tamanho
				0,;					 						//Decimal
				"Usuario Orc.",;		 					//Titulo
				"Usuario Orc.",;							//Titulo SPA
				"Usuario Orc.",; 							//Titulo ENG
				"Usu. que realizou o Orc.",;				//Descricao
				"Usu. que realizou o Orc.",;				//Descricao SPA
				"Usu. que realizou o Orc.",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"V",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf


SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LIP_OBSALT") )  // venda fora do estado
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LIP"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LIP"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"LIP",;									//Arquivo
				cOrdem,;			  						//Ordem
				"LIP_OBSALT",;	   						//Campo
				"C",;			   							//Tipo
				150,;				 						//Tamanho
				0,;					 						//Decimal
				"OBs Alt/Inclu",;		 					//Titulo
				"OBs Alt/Inclu",;							//Titulo SPA
				"OBs Alt/Inclu",; 							//Titulo ENG
				"OBs de Inclusao/Alter",;					//Descricao
				"OBs de Inclusao/Alter",;					//Descricao SPA
				"OBs de Inclusao/Alter",;					//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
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
				cObrigatorio,;	 						    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 										//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LIP_USAPRO") )  // venda fora do estado
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LIP"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LIP"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"LIP",;										//Arquivo
				cOrdem,;			  						//Ordem
				"LIP_USAPRO",;	   							//Campo
				"C",;			   							//Tipo
				25,;				 						//Tamanho
				0,;					 						//Decimal
				"Usu. Aprova",;		 					//Titulo
				"Usu. Aprova",;							//Titulo SPA
				"Usu. Aprova",; 							//Titulo ENG
				"Usu. que aprovou o Orc.",;				//Descricao
				"Usu. que aprovou o Orc.",;				//Descricao SPA
				"Usu. que aprovou o Orc.",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"V",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LIP_USVEND") )  // venda fora do estado
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LIP"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LIP"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"LIP",;										//Arquivo
				cOrdem,;			  						//Ordem
				"LIP_USVENDA",;	   							//Campo
				"C",;			   							//Tipo
				25,;				 						//Tamanho
				0,;					 						//Decimal
				"Usuario Orc.",;		 					//Titulo
				"Usuario Orc.",;							//Titulo SPA
				"Usuario Orc.",; 							//Titulo ENG
				"Usu. que realizou o Orc.",;				//Descricao
				"Usu. que realizou o Orc.",;				//Descricao SPA
				"Usu. que realizou o Orc.",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"V",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf


SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LEL_USAPRO") )  // venda fora do estado
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LEL"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LEL"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"LEL",;										//Arquivo
				cOrdem,;			  						//Ordem
				"LEL_USAPRO",;	   							//Campo
				"C",;			   							//Tipo
				25,;				 						//Tamanho
				0,;					 						//Decimal
				"Usu. Aprova",;		 					//Titulo
				"Usu. Aprova",;							//Titulo SPA
				"Usu. Aprova",; 							//Titulo ENG
				"Usu. que aprovou o Orc.",;				//Descricao
				"Usu. que aprovou o Orc.",;				//Descricao SPA
				"Usu. que aprovou o Orc.",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"V",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LEL_USVEND") )  // venda fora do estado
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LEL"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LEL"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"LEL",;										//Arquivo
				cOrdem,;			  						//Ordem
				"LEL_USVENDA",;	   							//Campo
				"C",;			   							//Tipo
				25,;				 						//Tamanho
				0,;					 						//Decimal
				"Usuario Orc.",;		 					//Titulo
				"Usuario Orc.",;							//Titulo SPA
				"Usuario Orc.",; 							//Titulo ENG
				"Usu. que realizou o Orc.",;				//Descricao
				"Usu. que realizou o Orc.",;				//Descricao SPA
				"Usu. que realizou o Orc.",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"V",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf


SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LEL_OBSALT") )  // venda fora do estado
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LEL"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LEL"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"LEL",;									//Arquivo
				cOrdem,;			  						//Ordem
				"LEL_OBSALT",;	   						//Campo
				"C",;			   							//Tipo
				150,;				 						//Tamanho
				0,;					 						//Decimal
				"OBs Alt/Inclu",;		 					//Titulo
				"OBs Alt/Inclu",;							//Titulo SPA
				"OBs Alt/Inclu",; 							//Titulo ENG
				"OBs de Inclusao/Alter",;					//Descricao
				"OBs de Inclusao/Alter",;					//Descricao SPA
				"OBs de Inclusao/Alter",;					//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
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
				cObrigatorio,;								//X3_OBRIGAT
				"",;										//VLDUSER
				"",; 										//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LEM_USAPRO") )  // venda fora do estado
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LEM"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LEM"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"LEM",;										//Arquivo
				cOrdem,;			  						//Ordem
				"LEM_USAPRO",;	   							//Campo
				"C",;			   							//Tipo
				25,;				 						//Tamanho
				0,;					 						//Decimal
				"Usu. Aprova",;		 					//Titulo
				"Usu. Aprova",;							//Titulo SPA
				"Usu. Aprova",; 							//Titulo ENG
				"Usu. que aprovou o Orc.",;				//Descricao
				"Usu. que aprovou o Orc.",;				//Descricao SPA
				"Usu. que aprovou o Orc.",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"V",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LEM_USVEND") )  // venda fora do estado
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LEM"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LEM"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"LEM",;										//Arquivo
				cOrdem,;			  						//Ordem
				"LEM_USVENDA",;	   							//Campo
				"C",;			   							//Tipo
				25,;				 						//Tamanho
				0,;					 						//Decimal
				"Usuario Orc.",;		 					//Titulo
				"Usuario Orc.",;							//Titulo SPA
				"Usuario Orc.",; 							//Titulo ENG
				"Usu. que realizou o Orc.",;				//Descricao
				"Usu. que realizou o Orc.",;				//Descricao SPA
				"Usu. que realizou o Orc.",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"V",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf



SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LEM_OBSALT") )  // venda fora do estado
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LEM"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LEM"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"LEM",;									//Arquivo
				cOrdem,;			  						//Ordem
				"LEM_OBSALT",;	   						//Campo
				"C",;			   							//Tipo
				150,;				 						//Tamanho
				0,;					 						//Decimal
				"OBs Alt/Inclu",;		 					//Titulo
				"OBs Alt/Inclu",;							//Titulo SPA
				"OBs Alt/Inclu",; 							//Titulo ENG
				"OBs de Inclusao/Alter",;					//Descricao
				"OBs de Inclusao/Alter",;					//Descricao SPA
				"OBs de Inclusao/Alter",;					//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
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
				cObrigatorio,;								//X3_OBRIGAT
				"",;										//VLDUSER
				"",; 										//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf


SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LK9_OBSALT") )  // venda fora do estado
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LK9"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LK9"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"LK9",;									//Arquivo
				cOrdem,;			  						//Ordem
				"LK9_OBSALT",;	   						//Campo
				"C",;			   							//Tipo
				150,;				 						//Tamanho
				0,;					 						//Decimal
				"OBs Alt/Inclu",;		 					//Titulo
				"OBs Alt/Inclu",;							//Titulo SPA
				"OBs Alt/Inclu",; 							//Titulo ENG
				"OBs de Inclusao/Alter",;					//Descricao
				"OBs de Inclusao/Alter",;					//Descricao SPA
				"OBs de Inclusao/Alter",;					//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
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
				cObrigatorio,;							    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 										//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LK9_USAPRO") )  // usuario aprova
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LK9"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LK9"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"LK9",;										//Arquivo
				cOrdem,;			  						//Ordem
				"LK9_USAPRO",;	   							//Campo
				"C",;			   							//Tipo
				25,;				 						//Tamanho
				0,;					 						//Decimal
				"Usu. Aprova",;		 					//Titulo
				"Usu. Aprova",;							//Titulo SPA
				"Usu. Aprova",; 							//Titulo ENG
				"Usu. que aprovou o Orc.",;				//Descricao
				"Usu. que aprovou o Orc.",;				//Descricao SPA
				"Usu. que aprovou o Orc.",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"V",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LK9_USVEND") )  // USUARIO DA VENDA
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LK9"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LK9"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"LK9",;										//Arquivo
				cOrdem,;			  						//Ordem
				"LK9_USVENDA",;	   							//Campo
				"C",;			   							//Tipo
				25,;				 						//Tamanho
				0,;					 						//Decimal
				"Usuario Orc.",;		 					//Titulo
				"Usuario Orc.",;							//Titulo SPA
				"Usuario Orc.",; 							//Titulo ENG
				"Usu. que realizou o Orc.",;				//Descricao
				"Usu. que realizou o Orc.",;				//Descricao SPA
				"Usu. que realizou o Orc.",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"V",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf


SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LKA_OBSALT") )  // venda fora do estado
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LKA"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LKA"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"LKA",;									//Arquivo
				cOrdem,;			  						//Ordem
				"LKA_OBSALT",;	   						//Campo
				"C",;			   							//Tipo
				150,;				 						//Tamanho
				0,;					 						//Decimal
				"OBs Alt/Inclu",;		 					//Titulo
				"OBs Alt/Inclu",;							//Titulo SPA
				"OBs Alt/Inclu",; 							//Titulo ENG
				"OBs de Inclusao/Alter",;					//Descricao
				"OBs de Inclusao/Alter",;					//Descricao SPA
				"OBs de Inclusao/Alter",;					//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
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
				cObrigatorio,;							    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 										//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LKA_USAPRO") )  // venda fora do estado
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LKA"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LKA"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"LKA",;										//Arquivo
				cOrdem,;			  						//Ordem
				"LKA_USAPRO",;	   							//Campo
				"C",;			   							//Tipo
				25,;				 						//Tamanho
				0,;					 						//Decimal
				"Usu. Aprova",;		 					//Titulo
				"Usu. Aprova",;							//Titulo SPA
				"Usu. Aprova",; 							//Titulo ENG
				"Usu. que aprovou o Orc.",;				//Descricao
				"Usu. que aprovou o Orc.",;				//Descricao SPA
				"Usu. que aprovou o Orc.",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"V",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LKA_USVEND") )  // venda fora do estado
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LKA"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LKA"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"LKA",;										//Arquivo
				cOrdem,;			  						//Ordem
				"LKA_USVENDA",;	   							//Campo
				"C",;			   							//Tipo
				25,;				 						//Tamanho
				0,;					 						//Decimal
				"Usuario Orc.",;		 					//Titulo
				"Usuario Orc.",;							//Titulo SPA
				"Usuario Orc.",; 							//Titulo ENG
				"Usu. que realizou o Orc.",;				//Descricao
				"Usu. que realizou o Orc.",;				//Descricao SPA
				"Usu. que realizou o Orc.",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"V",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LKB_CRF") )  // Codigo registro Farmaceutico 
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LKB"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LKB"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"LKB",;									//Arquivo
				cOrdem,;			  						//Ordem
				"LKB_CRF",;	   						//Campo
				"C",;			   							//Tipo
				5,;				 						//Tamanho
				0,;					 						//Decimal
				"Cod. CRF.",;		 					//Titulo
				"Cod. CRF.",;							//Titulo SPA
				"Cod. CRF.",; 							//Titulo ENG
				"Cod. CRF. Farmaceutico",;					//Descricao
				"Cod. CRF. Farmaceutico",;					//Descricao SPA
				"Cod. CRF. Farmaceutico",;					//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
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
				cObrigatorio,;							    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 										//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LKB_CUSERI") )  // Codigo registro Farmaceutico 
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LKB"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LKB"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"LKB",;									//Arquivo
				cOrdem,;			  						//Ordem
				"LKB_CUSERI",;	   						//Campo
				"C",;			   							//Tipo
				6,;				 						//Tamanho
				0,;					 						//Decimal
				"User Id     ",;		 					//Titulo
				"User Id     ",;							//Titulo SPA
				"User Id     .",; 							//Titulo ENG
				"User Id     ",;					//Descricao
				"User Id     ",;					//Descricao SPA
				"User Id     ",;					//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"N",;					 					//BROWSE
				"V",;										//VISUAL
				"R",;				   						//CONTEXT
				cObrigatorio,;							    //X3_OBRIGAT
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

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LKB_RESPON") )  // venda fora do estado
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LKB"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LKB"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"LKB",;									//Arquivo
				cOrdem,;			  						//Ordem
				"LKB_RESPON",;	   						//Campo
				"C",;			   							//Tipo
				1,;				 						//Tamanho
				0,;					 						//Decimal
				"Responsavel",;		 					//Titulo
				"Responsavel",;							//Titulo SPA
				"Responsavel",; 							//Titulo ENG
				"Farmaceutico Responsavel",;					//Descricao
				"Farmaceutico Responsavel",;					//Descricao SPA
				"Farmaceutico Responsavel",;					//Descricao ENG
				"",;										//Picture
				"Vazio() .OR. Pertence('12')",;				//VALID                  
				cUsadoOpc,;				   					//USADO
				"2",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"A",;										//VISUAL
				"R",;				   						//CONTEXT
				cObrigatorio,;							    //X3_OBRIGAT
				"",;										//VLDUSER
				"1=SIM;2=Não",; 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LKB_OBSALT") )  // venda fora do estado
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LKB"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LKB"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"LKB",;									//Arquivo
				cOrdem,;			  						//Ordem
				"LKB_OBSALT",;	   						//Campo
				"C",;			   							//Tipo
				150,;				 						//Tamanho
				0,;					 						//Decimal
				"OBs Alt/Inclu",;		 					//Titulo
				"OBs Alt/Inclu",;							//Titulo SPA
				"OBs Alt/Inclu",; 							//Titulo ENG
				"OBs de Inclusao/Alter",;					//Descricao
				"OBs de Inclusao/Alter",;					//Descricao SPA
				"OBs de Inclusao/Alter",;					//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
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
				cObrigatorio,;								//X3_OBRIGAT
				"",;										//VLDUSER
				"",; 										//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LKB_USAPRO") )  // venda fora do estado
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LKB"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LKB"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"LKB",;										//Arquivo
				cOrdem,;			  						//Ordem
				"LKB_USAPRO",;	   							//Campo
				"C",;			   							//Tipo
				25,;				 						//Tamanho
				0,;					 						//Decimal
				"Usu. Aprova",;		 					//Titulo
				"Usu. Aprova",;							//Titulo SPA
				"Usu. Aprova",; 							//Titulo ENG
				"Usu. que aprovou o Orc.",;				//Descricao
				"Usu. que aprovou o Orc.",;				//Descricao SPA
				"Usu. que aprovou o Orc.",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"V",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LKB_USVEND") )  // venda fora do estado
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("LKB"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "LKB"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"LKB",;										//Arquivo
				cOrdem,;			  						//Ordem
				"LKB_USVENDA",;	   							//Campo
				"C",;			   							//Tipo
				25,;				 						//Tamanho
				0,;					 						//Decimal
				"Usuario Orc.",;		 					//Titulo
				"Usuario Orc.",;							//Titulo SPA
				"Usuario Orc.",; 							//Titulo ENG
				"Usu. que realizou o Orc.",;				//Descricao
				"Usu. que realizou o Orc.",;				//Descricao SPA
				"Usu. que realizou o Orc.",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"V",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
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
				""  , ;										//OBRIGAT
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
	SX3->(MsUnlock())	
	
	X31UpdTable("SBI")
	Conout("Atualizando campos SBI")
	If __GetX31Error()
		Alert(__GetX31Trace())
		Aviso(STR0017, STR0021 + "SBI" + STR0012, {STR0020},2)  	//"Atencao!",	"Ocorreu um erro desconhecido durante a atualizacao da tabela : ",	". Verifique a integridade do dicionario e da tabela.",	"Continuar"
		Conout(STR0017 +' ' + STR0021 + " SBI " + STR0012)			//"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
	EndIf
EndIf

SX3->( dbSetOrder(2) )
SX3->( dbSeek( "A1_BAIRRO" ) )
cUsadoOpc		:= SX3->X3_USADO
cReservOpc		:= SX3->X3_RESERV
cObrigatorio	:= SX3->X3_OBRIGAT

SX3->(dbSetOrder(1))
SX3->(dbSeek("SLQ"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SLQ"
	cOrdem := SX3->X3_ORDEM
EndIf
 
SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LQ_USVENDA") )  // usuario que realizou a venda
	cOrdem := Soma1(SX3->X3_ORDEM)
	aAdd( aSX3,{"SLQ",;										//Arquivo
				cOrdem,;			  						//Ordem
				"LQ_USVENDA",;	   							//Campo
				"C",;			   							//Tipo
				25,;				 						//Tamanho
				0,;					 						//Decimal
				"Usuario Orc.",;		 					//Titulo
				"Usuario Orc.",;							//Titulo SPA
				"Usuario Orc.",; 							//Titulo ENG
				"Usu. que realizou o Orc.",;				//Descricao
				"Usu. que realizou o Orc.",;				//Descricao SPA
				"Usu. que realizou o Orc.",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"V",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
Else
	RecLock("SX3",.F.)
	SX3->X3_USADO	:= cUsadoOpc 
	SX3->X3_RESERV	:= cReservOpc
	SX3->X3_OBRIGAT	:= cObrigatorio
	SX3->(MsUnlock())
	
	If !("DBF" $__cRDD)
		X31UpdTable("SLQ")
		Conout("Atualizando campos SLQ")
		If __GetX31Error()
			Alert(__GetX31Trace())
			Aviso(STR0017, STR0021 + "SLQ" + STR0012, {STR0020},2)  	//"Atencao!",	"Ocorreu um erro desconhecido durante a atualizacao da tabela : ",	". Verifique a integridade do dicionario e da tabela.",	"Continuar"
			Conout(STR0017 +' ' + STR0021 + " SLQ " + STR0012)			//"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
		EndIf
	EndIf
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("LQ_USAPROV") )  // venda fora do estado
	cOrdem := Soma1(SX3->X3_ORDEM)
	
	aAdd( aSX3,{"SLQ",;										//Arquivo
				cOrdem,;			  						//Ordem
				"LQ_USAPROV",;	   							//Campo
				"C",;			   							//Tipo
				25,;				 						//Tamanho
				0,;					 						//Decimal
				"Usu. Aprova",;		 					//Titulo
				"Usu. Aprova",;							//Titulo SPA
				"Usu. Aprova",; 							//Titulo ENG
				"Usu. que aprovou o Orc.",;				//Descricao
				"Usu. que aprovou o Orc.",;				//Descricao SPA
				"Usu. que aprovou o Orc.",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"V",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
Else
	RecLock("SX3",.F.)
	SX3->X3_USADO	:= cUsadoOpc 
	SX3->X3_RESERV	:= cReservOpc
	SX3->X3_OBRIGAT	:= cObrigatorio
	SX3->(MsUnlock())
	
	If !("DBF" $__cRDD)
		X31UpdTable("SLQ")
		Conout("Atualizando campos SLQ")
		If __GetX31Error()
			Alert(__GetX31Trace())
			Aviso(STR0017, STR0021 + "SLQ" + STR0012, {STR0020},2)  	//"Atencao!",	"Ocorreu um erro desconhecido durante a atualizacao da tabela : ",	". Verifique a integridade do dicionario e da tabela.",	"Continuar"
			Conout(STR0017 +' ' + STR0021 + " SLQ " + STR0012)			//"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
		EndIf
	EndIf
EndIf

SX3->( dbSetOrder(1) )
SX3->( dbSeek("SL1"+"Z",.T.) )
SX3->( dbSkip(-1) )
If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SL1"
	cOrdem := SX3->X3_ORDEM
EndIf
 
SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("L1_USVENDA") )  // venda fora do estado
	
	cOrdem := Soma1(SX3->X3_ORDEM)
	
	aAdd( aSX3,{"SL1",;										//Arquivo
				cOrdem,;			  						//Ordem
				"L1_USVENDA",;	   							//Campo
				"C",;			   							//Tipo
				25,;				 						//Tamanho
				0,;					 						//Decimal
				"Usuario Orc.",;		 					//Titulo
				"Usuario Orc.",;							//Titulo SPA
				"Usuario Orc.",; 							//Titulo ENG
				"Usu. que realizou o Orc.",;				//Descricao
				"Usu. que realizou o Orc.",;				//Descricao SPA
				"Usu. que realizou o Orc.",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"2",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"V",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
Else
	RecLock("SX3",.F.)
	SX3->X3_USADO	:= cUsadoOpc 
	SX3->X3_RESERV	:= cReservOpc
	SX3->X3_OBRIGAT	:= cObrigatorio
	SX3->(MsUnlock())
	
	If !("DBF" $__cRDD)
		X31UpdTable("SL1")
		Conout("Atualizando campos SL1")
		If __GetX31Error()
			Alert(__GetX31Trace())
			Aviso(STR0017, STR0021 + "SL1" + STR0012, {STR0020},2)  	//"Atencao!",	"Ocorreu um erro desconhecido durante a atualizacao da tabela : ",	". Verifique a integridade do dicionario e da tabela.",	"Continuar"
			Conout(STR0017 +' ' + STR0021 + " SL1 " + STR0012)			//"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
		EndIf
	EndIf
EndIf

If SX3->( !dbSeek("L1_USAPROV") )  // venda fora do estado
	cOrdem := Soma1(SX3->X3_ORDEM)
	
	aAdd( aSX3,{"SL1",;										//Arquivo
				cOrdem,;			  						//Ordem
				"L1_USAPROV",;	   							//Campo
				"C",;			   							//Tipo
				25,;				 						//Tamanho
				0,;					 						//Decimal
				"Usu. Aprova",;		 					//Titulo
				"Usu. Aprova",;							//Titulo SPA
				"Usu. Aprova",; 							//Titulo ENG
				"Usu. que aprovou o Orc.",;				//Descricao
				"Usu. que aprovou o Orc.",;				//Descricao SPA
				"Usu. que aprovou o Orc.",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"2",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"V",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
Else
	RecLock("SX3",.F.)
	SX3->X3_USADO	:= cUsadoOpc 
	SX3->X3_RESERV	:= cReservOpc
	SX3->X3_OBRIGAT	:= cObrigatorio
	SX3->(MsUnlock())
	
	If !("DBF" $__cRDD)
		X31UpdTable("SL1")
		Conout("Atualizando campos SL1")
		If __GetX31Error()
			Alert(__GetX31Trace())
			Aviso(STR0017, STR0021 + "SL1" + STR0012, {STR0020},2)  	//"Atencao!",	"Ocorreu um erro desconhecido durante a atualizacao da tabela : ",	". Verifique a integridade do dicionario e da tabela.",	"Continuar"
			Conout(STR0017 +' ' + STR0021 + " SL1 " + STR0012)			//"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
		EndIf
	EndIf
EndIf

SX3->( dbSetOrder(2) )
SX3->( dbSeek( "LK9_CODPRO" ) )
cUsadoOpc		:= SX3->X3_USADO
cReservOpc		:= SX3->X3_RESERV
cObrigatorio	:= SX3->X3_OBRIGAT

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("B7_OBSALTE") )  // venda fora do estado
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SB7"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SB7"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"SB7",;									//Arquivo
				cOrdem,;			  						//Ordem
				"B7_OBSALTE",;	   						//Campo
				"C",;			   							//Tipo
				150,;				 						//Tamanho
				0,;					 						//Decimal
				"OBs Alt/Inclu",;		 					//Titulo
				"OBs Alt/Inclu",;							//Titulo SPA
				"OBs Alt/Inclu",; 							//Titulo ENG
				"OBs de Inclusao/Alter",;					//Descricao
				"OBs de Inclusao/Alter",;					//Descricao SPA
				"OBs de Inclusao/Alter",;					//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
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
				cObrigatorio,;							 //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 										//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("B7_USAPRO") )  // usuario aprova
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SB7"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SB7"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"SB7",;										//Arquivo
				cOrdem,;			  						//Ordem
				"B7_USAPRO",;	   							//Campo
				"C",;			   							//Tipo
				25,;				 						//Tamanho
				0,;					 						//Decimal
				"Usu. Aprova",;		 					//Titulo
				"Usu. Aprova",;							//Titulo SPA
				"Usu. Aprova",; 							//Titulo ENG
				"Usu. que aprovou o Inv.",;				//Descricao
				"Usu. que aprovou o Inv.",;				//Descricao SPA
				"Usu. que aprovou o Inv.",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"V",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("B7_USVEND") )  // USUARIO DA VENDA
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SB7"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SB7"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"SB7",;										//Arquivo
				cOrdem,;			  						//Ordem
				"B7_USVENDA",;	   							//Campo
				"C",;			   							//Tipo
				25,;				 						//Tamanho
				0,;					 						//Decimal
				"Usuario Orc.",;		 					//Titulo
				"Usuario Orc.",;							//Titulo SPA
				"Usuario Orc.",; 							//Titulo ENG
				"Usu. que realizou o Inv.",;				//Descricao
				"Usu. que realizou o Inv.",;				//Descricao SPA
				"Usu. que realizou o Inv.",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"V",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("B7_LIVRO") )  // Numero do livro na mudanca de lista
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SB7"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SB7"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"SB7",;										//Arquivo
				cOrdem,;			  						//Ordem
				"B7_LIVRO",;	   							//Campo
				"C",;			   							//Tipo
				25,;				 						//Tamanho
				0,;					 						//Decimal
				"Livro Espec.",;		 					//Titulo
				"Livro Espec.",;							//Titulo SPA
				"Livro Espec.",; 							//Titulo ENG
				"Livro na mudanca de Clas",;				//Descricao
				"Livro na mudanca de Clas",;				//Descricao SPA
				"Livro na mudanca de Clas",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"A",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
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
If SX3->( !dbSeek("B7_PAGINA") )  // Numero da pagina na mudanca de lista
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SB7"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SB7"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"SB7",;										//Arquivo
				cOrdem,;			  						//Ordem
				"B7_PAGINA",;	   							//Campo
				"C",;			   							//Tipo
				5,;				 						//Tamanho
				0,;					 						//Decimal
				"Num. Pagina",;		 					//Titulo
				"Num. Pagina",;							//Titulo SPA
				"Num. Pagina",; 							//Titulo ENG
				"Num. Pagina Alt. Class",;				//Descricao
				"Num. Pagina Alt. Class",;				//Descricao SPA
				"Num. Pagina Alt. Class",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"A",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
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
If SX3->( !dbSeek("B9_OBSALTE") )  // venda fora do estado
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SB9"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SB9"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"SB9",;									//Arquivo
				cOrdem,;			  						//Ordem
				"B9_OBSALTE",;	   						//Campo
				"C",;			   							//Tipo
				150,;				 						//Tamanho
				0,;					 						//Decimal
				"OBs Alt/Inclu",;		 					//Titulo
				"OBs Alt/Inclu",;							//Titulo SPA
				"OBs Alt/Inclu",; 							//Titulo ENG
				"OBs de Inclusao/Alter",;					//Descricao
				"OBs de Inclusao/Alter",;					//Descricao SPA
				"OBs de Inclusao/Alter",;					//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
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
				cObrigatorio,;							 //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 										//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf


SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("B9_USAPRO") )  // usuario aprova
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SB9"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SB9"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"SB9",;										//Arquivo
				cOrdem,;			  						//Ordem
				"B9_USAPRO",;	   							//Campo
				"C",;			   							//Tipo
				25,;				 						//Tamanho
				0,;					 						//Decimal
				"Usu. Aprova",;		 					//Titulo
				"Usu. Aprova",;							//Titulo SPA
				"Usu. Aprova",; 							//Titulo ENG
				"Usu. que aprovou o Inv.",;				//Descricao
				"Usu. que aprovou o Inv.",;				//Descricao SPA
				"Usu. que aprovou o Inv.",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"V",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("B9_USVEND") )  // USUARIO DA VENDA
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SB9"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SB9"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"SB9",;										//Arquivo
				cOrdem,;			  						//Ordem
				"B9_USVENDA",;	   							//Campo
				"C",;			   							//Tipo
				25,;				 						//Tamanho
				0,;					 						//Decimal
				"Usuario Orc.",;		 					//Titulo
				"Usuario Orc.",;							//Titulo SPA
				"Usuario Orc.",; 							//Titulo ENG
				"Usu. que realizou o Inv.",;				//Descricao
				"Usu. que realizou o Inv.",;				//Descricao SPA
				"Usu. que realizou o Inv.",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"V",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"9",;				  						//FOLDER
				"S"})										//PYME
EndIf

SX3->( dbSetOrder(2) )
If SX3->( !dbSeek("B9_LIVRO") )  // Numero do livro na mudanca de lista
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SB9"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SB9"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"SB9",;										//Arquivo
				cOrdem,;			  						//Ordem
				"B9_LIVRO",;	   							//Campo
				"C",;			   							//Tipo
				25,;				 						//Tamanho
				0,;					 						//Decimal
				"Livro Espec.",;		 					//Titulo
				"Livro Espec.",;							//Titulo SPA
				"Livro Espec.",; 							//Titulo ENG
				"Livro na mudanca de Clas",;				//Descricao
				"Livro na mudanca de Clas",;				//Descricao SPA
				"Livro na mudanca de Clas",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"A",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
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
If SX3->( !dbSeek("B9_PAGINA") )  // Numero da pagina na mudanca de lista
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SB9"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SB9"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	
	aAdd( aSX3,{"SB9",;										//Arquivo
				cOrdem,;			  						//Ordem
				"B9_PAGINA",;	   							//Campo
				"C",;			   							//Tipo
				5,;				 						//Tamanho
				0,;					 						//Decimal
				"Num. Pagina",;		 					//Titulo
				"Num. Pagina",;							//Titulo SPA
				"Num. Pagina",; 							//Titulo ENG
				"Num. Pagina Alt. Class",;				//Descricao
				"Num. Pagina Alt. Class",;				//Descricao SPA
				"Num. Pagina Alt. Class",;				//Descricao ENG
				"",;										//Picture
				"",;										//VALID                  
				cUsadoOpc,;				   					//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;											//NIVEL
				cReservOpc,;		   						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"T",;					  					//PROPRI
				"S",;					 					//BROWSE
				"A",;										//VISUAL
				"R",;				   						//CONTEXT
				,;										    //X3_OBRIGAT
				"",;										//VLDUSER
				"",; 							//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"",;				  						//FOLDER
				"S"})										//PYME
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
				If ColumnPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] <> NIL
					FieldPut(ColumnPos(aEstrut[nJ]),aSX3[nI,nJ])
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
aAdd( aSIX ,{"LX5" ,"2" ,"LX5_FILIAL+LX5_TABELA+LX5_CHAVE" ,"Tabela+Chave" ,"Tabela+Chave" ,"Tabela+Chave","T","S"})
aAdd( aSIX ,{"LKB" ,"2" ,"LKB_FILIAL+LKB_CRF" ,"Cod. CRF." ,"Cod. CRF." ,"Cod. CRF.","T","S"})

ProcRegua(Len(aSIX))

dbSelectArea("SIX")
dbSetOrder(1)

For i:= 1 To Len(aSIX)
		If dbSeek(aSIX[i,1])
			While SIX->( !Eof() ) .AND. aSIX[i,1] == SIX->INDICE
				If !(UPPER(Alltrim(aSIX[i,3]))==UPPER(AllTrim(SIX->CHAVE)))
					lNew	:= .T.
					nOrdem := Val(Soma1(SIX->ORDEM))  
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
				If ColumnPos(aEstrut[j])>0
					FieldPut(ColumnPos(aEstrut[j]),aSIX[i,j])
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
aAdd(aDados, {"","T7","1"		,"ANTIBACTERIANO","ANTIBACTERIANO","ANTIBACTERIANO"})
aAdd(aDados, {"","T7","2"		,"ANESTESICOS","ANESTESICOS","ANESTESICOS" })
aAdd(aDados, {"","T7","3"		,"CARDIOVASCULAR","CARDIOVASCULAR","CARDIOVASCULAR"})
aAdd(aDados, {"","T7","4"		,"ANTI-HEMORRAGICOS","ANTI-HEMORRAGICOS","ANTI-HEMORRAGICOS"})
aAdd(aDados, {"","T7","5"		,"ANTITUSSICOS E EXPECTORANTE","ANTITUSSICOS E EXPECTORANTE","ANTITUSSICOS E EXPECTORANTE"})
aAdd(aDados, {"","T7","6"		,"APARELHO DIGESTIVO","APARELHO DIGESTIVO","APARELHO DIGESTIVO"})
aAdd(aDados, {"","T7","7"		,"APARELHO GENITURINARIIO","APARELHO GENITURINARIIO","APARELHO GENITURINARIIO"})
aAdd(aDados, {"","T7","8"		,"DOENCAS ENDOCRINAS","DOENCAS ENDOCRINAS","DOENCAS ENDOCRINAS"})
aAdd(aDados, {"","T7","9"		,"APARELHO LOCOMOTOR","APARELHO LOCOMOTOR","APARELHO LOCOMOTOR"})
aAdd(aDados, {"","T7","10"		,"MEDICAO ANTIALERGICA","MEDICAO ANTIALERGICA","MEDICAO ANTIALERGICA"})
aAdd(aDados, {"","T7","11"		,"NUTRICAO","NUTRICAO","NUTRICAO"})
aAdd(aDados, {"","T7","12"		,"HIDROELECTROLITICAS E EQUILIBRIO ACID-BASE","HIDROELECTROLITICAS E EQUILIBRIO ACID-BASE","HIDROELECTROLITICAS E EQUILIBRIO ACID-BASE"})
aAdd(aDados, {"","T7","13"		,"AFECCOES CUTANEAS","AFECCOES CUTANEAS","AFECCOES CUTANEAS"})
aAdd(aDados, {"","T7","14"		,"AFECCOES OTORRINOLARINGOLOGAS","AFECCOES OTORRINOLARINGOLOGAS","AFECCOES OTORRINOLARINGOLOGAS"})
aAdd(aDados, {"","T7","15"		,"OFTAMOLOGIA","OFTAMOLOGIA","OFTAMOLOGIA"})
aAdd(aDados, {"","T7","16"		,"MEDICAMENTOS ANTINEOPLASICOS E IMUNOMODULADORES","MEDICAMENTOS ANTINEOPLASICOS E IMUNOMODULADORES","MEDICAMENTOS ANTINEOPLASICOS E IMUNOMODULADORES"})
aAdd(aDados, {"","T7","17"		,"MEDICAMENTOS USADOS NO TRATAMENTO DAS INTOXICACOES","MEDICAMENTOS USADOS NO TRATAMENTO DAS INTOXICACOES","MEDICAMENTOS USADOS NO TRATAMENTO DAS INTOXICACOES"})
aAdd(aDados, {"","T7","18"		,"VACINAS E IMUNOGLOBULINAS","VACINAS E IMUNOGLOBULINAS","VACINAS E IMUNOGLOBULINAS"})
aAdd(aDados, {"","T7","19"		,"MEIOS DE DIAGNOSTICO","MEIOS DE DIAGNOSTICO","MEIOS DE DIAGNOSTICO"})
aAdd(aDados, {"","T7","20"		,"OUTROS PRODUTOS","OUTROS PRODUTOS","OUTROS PRODUTOS"})
aAdd(aDados, {"","T8","A1"		,"LISTA DAS SUBSTÂNCIAS ENTORPECENTES","LISTA DAS SUBSTÂNCIAS ENTORPECENTES","LISTA DAS SUBSTÂNCIAS ENTORPECENTES"})
aAdd(aDados, {"","T8","A2"		,"LISTA DAS SUBSTÂNCIAS ENTORPECENTES","LISTA DAS SUBSTÂNCIAS ENTORPECENTES","LISTA DAS SUBSTÂNCIAS ENTORPECENTES"})
aAdd(aDados, {"","T8","A3"		,"LISTA DAS SUBSTÂNCIAS PSICOTRÓPICAS","LISTA DAS SUBSTÂNCIAS PSICOTRÓPICAS","LISTA DAS SUBSTÂNCIAS PSICOTRÓPICAS"})
aAdd(aDados, {"","T8","B1"		,"LISTA DAS SUBSTÂNCIAS PSICOTRÓPICAS","LISTA DAS SUBSTÂNCIAS PSICOTRÓPICAS","LISTA DAS SUBSTÂNCIAS PSICOTRÓPICAS"})
aAdd(aDados, {"","T8","B2"		,"LISTA DAS SUBSTÂNCIAS PSICOTRÓPICAS ANOREXÍGENAS","LISTA DAS SUBSTÂNCIAS PSICOTRÓPICAS ANOREXÍGENAS","LISTA DAS SUBSTÂNCIAS PSICOTRÓPICAS ANOREXÍGENAS"})
aAdd(aDados, {"","T8","C1"		,"LISTA DAS OUTRAS SUBSTÂNCIAS SUJEITAS A CONTROLE ESPECIAL","LISTA DAS OUTRAS SUBSTÂNCIAS SUJEITAS A CONTROLE ESPECIAL","LISTA DAS OUTRAS SUBSTÂNCIAS SUJEITAS A CONTROLE ESPECIAL"})
aAdd(aDados, {"","T8","C2"		,"LISTA DE SUBSTÂNCIAS RETINÓICAS","LISTA DE SUBSTÂNCIAS RETINÓICAS","LISTA DE SUBSTÂNCIAS RETINÓICAS"})
aAdd(aDados, {"","T8","C3"		,"LISTA DE SUBSTÂNCIAS IMUNOSSUPRESSORAS","LISTA DE SUBSTÂNCIAS IMUNOSSUPRESSORAS","LISTA DE SUBSTÂNCIAS IMUNOSSUPRESSORAS"})
aAdd(aDados, {"","T8","C4"		,"LISTA DAS SUBSTÂNCIAS ANTI-RETROVIRAIS","LISTA DAS SUBSTÂNCIAS ANTI-RETROVIRAIS","LISTA DAS SUBSTÂNCIAS ANTI-RETROVIRAIS"})
aAdd(aDados, {"","T8","C5"		,"LISTA DAS SUBSTÂNCIAS ANABOLIZANTES","LISTA DAS SUBSTÂNCIAS ANABOLIZANTES","LISTA DAS SUBSTÂNCIAS ANABOLIZANTES"})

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
				REPLACE LX5_CHAVE	WITH aDados[nX][3]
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
	SX7->X7_SEQUENC		:= cSeqX7
	SX7->X7_REGRA 		:= "SB1->B1_CLASSTE"
	SX7->X7_CDOMIN 		:=	"LK9_CLASST"
	SX7->X7_ALIAS 		:= "SB1"
	SX7->X7_TIPO 		:= "P"
	SX7->X7_SEEK 		:= "S"     
	SX7->X7_ORDEM     	:= 1
	SX7->X7_CHAVE 		:= "xFilial('SB1')+M->LK9_CODPRO"
	SX7->X7_PROPRI 		:= "S"
	SX7->( MsUnLock() )
Endif
	                   
RestArea( aArea )
Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSXA º Autor ³ TOTVS Protheus     º Data ³  07/08/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SXA - Pastas        ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSXA   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSXA( cTexto, aSXA )
Local aEstrut   := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local cSeqAtu	  := "" //Soma atual
Local lInclui   := .T.
Local aSXA 		:= {}
Local aSX3 		:= {}
Local cOrdem 	:= ""
Local lRet		:= .F.

cTexto  += " SXA" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "XA_ALIAS",  "XA_ORDEM", "XA_DESCRIC", "XA_DESCSPA", "XA_DESCENG", "XA_PROPRI" }

SXA->( dbSetOrder(1) )
If SXA->( dbSeek("SB1"+"Z",.T.) )
	SXA->( dbSkip(-1) )
	If SXA->( !Eof() ) .AND. SXA->XA_ALIAS == "SB1"
		cOrdem := Soma1(SXA->XA_ORDEM)
	EndIf
Endif

aAdd( aSXA, { ;
		'SB1'																, ; //XA_ALIAS
		'9'		     														, ; //XA_ORDEM      // tem que ser o ultimo + 1
		"Drogaria"																, ; //XA_DESCRIC
		"Drogaria"																, ; //XA_DESCSPA
		"Drogaria"																, ; //XA_DESCENG
		'S'																	,; //XA_PROPRI
		'8'} )  //cOrdem anterior
		
DbSelectArea( "SXA" )
DbSetOrder( 1 )

For nI := 1 To Len( aSXA )
	
	If SXA->( DbSeek( aSXA[nI][1] + aSXA[nI][2] )  .AND. !(Upper(AllTrim(XA_DESCRIC)) == Upper(AllTrim( aSXA[nI][3]))) )
    	
    	SXA->( DbSeek( aSXA[nI][1] + "1" ) )
    	
    	While SXA->( !Eof() .AND. RTrim(Field->XA_ALIAS) == aSXA[nI][1])
    		
    		If SXA->( Upper(AllTrim(XA_DESCRIC)) == Upper(AllTrim( aSXA[nI][3])))
    			cSeqAtu := SXA->XA_ORDEM
    			lInclui := .F.
    			lRet := .T.
    			Exit
    		Else
    			cSeqAtu := Soma1(SXA->XA_ORDEM)
    		EndIf
    		
    		SXA->(DbSkip())
    	
    	End
   Else
       cSeqAtu := aSXA[nI][2]  
       lInclui := !SXA->(Found())
       lRet := .T.
   EndIf 
    
	If lInclui
		aSXA[nI] [02] := cSeqAtu
		
		If !( aSXA[nI][1] $ cAlias )
			cAlias += aSXA[nI][1] + "/"
		EndIf
	
		RecLock( "SXA", .T. )
		For nJ := 1 To Len( aEstrut )
			If ColumnPos( aEstrut[nJ] ) > 0
				FieldPut( ColumnPos( aEstrut[nJ] ), aSXA[nI][nJ] )
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()

		lRet := .T.

		cTexto += "Foi incluída a pasta " + aSXA[nI][1] + "/" + aSXA[nI][2]  + CRLF //"Foi incluída a pasta "

	EndIf

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SXA" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

If lRet
	aAdd(aSx3,{"B1_FABRIC"}) 
	aAdd(aSx3,{"B1_CODFAB"})
	aAdd(aSx3,{"B1_LOJA"})   
	aAdd(aSx3,{"B1_GENERIC"})
	aAdd(aSx3,{"B1_CODPRIN"})
	aAdd(aSx3,{"B1_PRINATV"})
	aAdd(aSx3,{"B1_CODAPRE"})
	aAdd(aSx3,{"B1_APRESEN"})
	aAdd(aSx3,{"B1_CODPATO"})
	aAdd(aSx3,{"B1_PATOLOG"})
	aAdd(aSx3,{"B1_CODCOTL"})
	aAdd(aSx3,{"B1_CONTROL"})
	aAdd(aSx3,{"B1_CODSMPR"})
	aAdd(aSx3,{"B1_SIMILPR"})
	aAdd(aSx3,{"B1_SUSPENC"})
	aAdd(aSx3,{"B1_SUSPVEN"})
	aAdd(aSx3,{"B1_ETIQUET"})
	aAdd(aSx3,{"B1_REFEREN"})
	aAdd(aSx3,{"B1_CONTPRE"})
	aAdd(aSx3,{"B1_MINCUS"})
	aAdd(aSx3,{"B1_DMINCUS"})
	aAdd(aSx3,{"B1_MAXCUS"}) 
	aAdd(aSx3,{"B1_DMAXCUS"})
	aAdd(aSx3,{"B1_MARKUP"})
	aAdd(aSx3,{"B1_VDFORAU"})
	aAdd(aSx3,{"B1_CLASSTE"})
	aAdd(aSx3,{"B1_REGMS"})
	aAdd(aSx3,{"B1_PSICOTR"})
	aAdd(aSx3,{"B1_TIPMED"})
	aAdd(aSx3,{"B1_DESCTPM"})
	aAdd(aSx3,{"B1_CODLIS"})
	aAdd(aSx3,{"B1_DESCLIS"})
	
	ASort(aSx3, , , {|x,y|x[1] < y[1]})
	
	dbSelectArea("SX3")

	For nI := 1 To Len( aSX3 )
		SX3->( dbSetOrder(2) )  // se tirar daqui, perde a ordem e não acha o proximo campo do array
		If SX3->( msSeek( aSx3[nI][1] ) )
			Reclock("SX3",.F.)
			Replace SX3->X3_FOLDER With "9"
			SX3->(MsUnlock())
		
			//X31UpdTable("SB1")
			Conout("Atualizando Folder dos campos de template " +  aSx3[nI][1] )
			If __GetX31Error()
				Alert(__GetX31Trace())
			Aviso("Atencao!", "Ocorreu um erro desconhecido durante a atualizacao da tabela : " + "SB1" + ". Verifique a integridade do dicionario e da tabela.", {"Continuar"},2)  	//"Atencao!",	"Ocorreu um erro desconhecido durante a atualizacao da tabela : ",	". Verifique a integridade do dicionario e da tabela.",	"Continuar"
			Conout("Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : " +' ' + ". Verifique a integridade do dicionario e da tabela." + " SB1 " + "Continuar")					 	   	//"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
			EndIf
			
		EndIf
	Next nI
			
EndIf


Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSX6 º Autor ³ TOTVS Protheus     º Data ³  03/08/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX6 - Parâmetros    ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSX6   - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSX6( cTexto )
Local aEstrut   := {}
Local aSX6      := {}
Local cAlias    := ""
Local cMsg      := ""
Local lContinua := .T.
Local lReclock  := .T.
Local lTodosNao := .F.
Local lTodosSim := .F.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0
Local nTamFil   := Len( SX6->X6_FIL )
Local nTamVar   := Len( SX6->X6_VAR )

cTexto  += "Inicio da Atualizacao" + " SX6" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "X6_FIL"    , "X6_VAR"  , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , "X6_DSCSPA1",;
             "X6_DSCENG1", "X6_DESC2", "X6_DSCSPA2", "X6_DSCENG2", "X6_CONTEUD", "X6_CONTSPA", "X6_CONTENG", "X6_PROPRI" , "X6_PYME" }

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_DROVLRC'															, ; //X6_VAR
	'N'																		, ; //X6_TIPO
	'Determina o numero de dias que uma receita pode '						, ; //X6_DESCRIC
	'                                             '							, ; //X6_DSCSPA
	'                                             '							, ; //X6_DSCENG
	'ser aceita na venda.'													, ; //X6_DESC1
	' ' 																	, ; //X6_DSCSPA1
	' '	  					   												, ; //X6_DSCENG1
	' '																		, ; //X6_DESC2
	' '																		, ; //X6_DSCSPA2
	' '	     																, ; //X6_DSCENG2
	'30' 																		, ; //X6_CONTEUD
	'30'																		, ; //X6_CONTSPA
	'30'																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_DROVLTC'															, ; //X6_VAR
	'N'																		, ; //X6_TIPO
	'Determina o numero de dias que uma receita tipo '						, ; //X6_DESCRIC
	'                                             '							, ; //X6_DSCSPA
	'                                             '							, ; //X6_DSCENG
	'C pode ser aceita na venda.'											, ; //X6_DESC1
	' ' 																	, ; //X6_DSCSPA1
	' '	  					   												, ; //X6_DSCENG1
	' '																		, ; //X6_DESC2
	' '																		, ; //X6_DSCSPA2
	' '	     																, ; //X6_DSCENG2
	'7' 																		, ; //X6_CONTEUD
	'7'																		, ; //X6_CONTSPA
	'7'																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'																		} ) //X6_PYME


aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_DROREV'															, ; //X6_VAR
	'N'																		, ; //X6_TIPO
	'Determina o numero de dias que será possivel    '						, ; //X6_DESCRIC
	'                                             '							, ; //X6_DSCSPA
	'                                             '							, ; //X6_DSCENG
	'realizar ajuste no livro '												, ; //X6_DESC1
	' ' 																	, ; //X6_DSCSPA1
	' '	  					   												, ; //X6_DSCENG1
	' '																		, ; //X6_DESC2
	' '																		, ; //X6_DSCSPA2
	' '	     																, ; //X6_DSCENG2
	'7' 																		, ; //X6_CONTEUD
	'7'																		, ; //X6_CONTSPA
	'7'																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'																		} ) //X6_PYME


aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_URLANVI'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Determina a URL de acesso ao site da ANVISA, '						, ; //X6_DESCRIC
	'                                             '							, ; //X6_DSCSPA
	'                                             '							, ; //X6_DSCENG
	'para transmissão do XML.'													, ; //X6_DESC1
	' ' 																	, ; //X6_DSCSPA1
	' '	  					   												, ; //X6_DSCENG1
	' '																		, ; //X6_DESC2
	' '																		, ; //X6_DSCSPA2
	' '	     																, ; //X6_DSCENG2
	'https://sngpc.anvisa.gov.br/webservice/sngpc_consulta/upload.aspx'		, ; //X6_CONTEUD
	' '																		, ; //X6_CONTSPA
	' '																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'																		} ) //X6_PYME

//
// Atualizando dicionário
//

dbSelectArea( "SX6" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX6 )
	lContinua := .F.
	lReclock  := .F.

	If !SX6->( dbSeek( PadR( aSX6[nI][1], nTamFil ) + PadR( aSX6[nI][2], nTamVar ) ) )
		lContinua := .T.
		lReclock  := .T.
		cTexto += "Foi incluído o parâmetro 'MV_DROVLRC' " //"Foi incluído o parâmetro "###" Conteúdo ["
	EndIf

	If lContinua
		If !( aSX6[nI][1] $ cAlias )
			cAlias += aSX6[nI][1] + "/"
		EndIf

		RecLock( "SX6", lReclock )
		For nJ := 1 To Len( aSX6[nI] )
			If ColumnPos( aEstrut[nJ] ) > 0
				FieldPut( ColumnPos( aEstrut[nJ] ), aSX6[nI][nJ] )
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
	EndIf

	

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SX6" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return NIL



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ LJ114HLPAtu º Autor ³ TOTVS Protheus  º Data ³  07/08/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao dos Helps de Campos    ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ LJ114HLPAtu   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS     ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ114HLPAtu( cTexto ,aHlpPor ,aHlpEng , aHlpSpa )

Default cTexto		:= ""
Default aHlpPor   	:= {}
Default aHlpEng   	:= {}
Default aHlpSpa   	:= {}

cTexto  += "Inicio da Atualizacao" + " " + "Helps de Campos" + CRLF + CRLF //"Inicio da Atualizacao"###"Helps de Campos"

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( "Informar o Endereço do Cliente." ) //"Informar o Endereço do Cliente."
PutHelp( "PLK9_END", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( "Informar o Nome do Paciente." ) //"Informar o Nome do Paciente."
PutHelp( "PLK9_NOMEP", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( "Informar a Classe Terapeurica do medicamento" ) //"Informar a Classe Terapeurica do medicamento"
PutHelp( "PLK9_CLASST", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( "Informar se o remedio é de Uso Prolongado" ) //"Informar se o remedio é de Uso Prolongado"
PutHelp( "PLK9_USOPRO", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( "Informar o Codigo de doença do Paciente" ) //"Informar o Codigo de doença do Paciente"
PutHelp( "PLK9_CIDPA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( "Informar a Idade do Paciente" ) //"Informar a Idade do Paciente"
PutHelp( "PLK9_IDADEP", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( "Informar a Unidade da Idade , se é em meses ou Anos" ) //"Informar a Unidade da Idade , se é meses ou Anos"
PutHelp( "PLK9_UNIDAP", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( "Informar o Sexo do Paciente" ) //"Informar o Sexo do Paciente"
PutHelp( "PLK9_SEXOPA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( "Informar o Tipo de Cadastro" ) //"Informar o Tipo de Cadastro"
PutHelp( "PLK9_TPCAD", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( "Observações Gerais" ) //"Observações Gerais"
PutHelp( "PLK9_OBSPER", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( "Informar a Classe Terapeutica do Remedio" ) //"Informar a Classe Terapeutica do Remedio"
PutHelp( "PB1_CLASSTE", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( "Informar a Classe Terapeutica do Remedio" ) //"Informar a Classe Terapeutica do Remedio"
PutHelp( "PBI_CLASSTE", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( "Informar se poderá aceitar a venda deste produto fora do Estado da Receita" ) //"Informar se poderá aceitar a venda deste produto fora do Estado da Receita"
PutHelp( "PB1_VDFORAU", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( "Observação ou motivo da alteração" ) //"Observação ou motivo da alteração"
PutHelp( "PB1_OBSALTE", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( "Observação ou motivo da alteração" )  //"Observação ou motivo da alteração"
PutHelp( "PLEL_OBSALT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( "Observação ou motivo da alteração" )  //"Observação ou motivo da alteração"
PutHelp( "PLEO_OBSALT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( "Observação ou motivo da alteração" )  //"Observação ou motivo da alteração"
PutHelp( "PLEK_OBSALT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( "Observação ou motivo da alteração" )  //"Observação ou motivo da alteração"
PutHelp( "PLIP_OBSALT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( "Observação ou motivo da alteração" )  //"Observação ou motivo da alteração"
PutHelp( "PLEL_OBSALT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( "Observação ou motivo da alteração" ) //"Observação ou motivo da alteração"
PutHelp( "PLEM_OBSALT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( "Observação ou motivo da alteração" )  //"Observação ou motivo da alteração"
PutHelp( "LK9_OBSALT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( "Observação ou motivo da alteração" ) //"Observação ou motivo da alteração"
PutHelp( "PLKA_OBSALT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( "Registro no Conselho Regional de Farmacia" )  //"Observação ou motivo da alteração"
PutHelp( "PLKB_CRFT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( "Observação ou motivo da alteração" )  //"Observação ou motivo da alteração"
PutHelp( "PLKB_OBSALT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( "Tipo de Medicameto" )  //"Tipo de Medicamento"
PutHelp( "PB1_TIPMED", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( "Informar o codigo da lista que o produto pertence" ) //"Informar o codigo da lista que o produto pertence"
PutHelp( "PB1_CODLIS", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( "Informar a concentração do principio ativo do produto" ) //"Informar a concentração do principio ativo do produto"
PutHelp( "PB1_CONCENT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( "Quantidade do produto na embalagem" ) //"Informar o codigo da lista que o produto pertence"
PutHelp( "PB1_QTDEMBA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( "Numero do livro na mudanca de lista" ) //"Numero do livro na mudanca de lista"
PutHelp( "PB1_LIVRO", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( "Numero da pagina na mudanca de lista" ) //"Numero da pagina na mudanca de lista"
PutHelp( "PB1_PAGINA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( "Numero do livro o ajuste de saldo" ) //"Numero do livro na mudanca de lista"
PutHelp( "PB7_LIVRO", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( "Numero da pagina no ajuste de saldo" ) //"Numero da pagina na mudanca de lista"
PutHelp( "PB7_PAGINA", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += CRLF + "Final da Atualizacao" + " " + "Helps de Campos" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"###"Helps de Campos"

Return {}



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FormataHelpºAutor  ³Vendas Clientes       º Data ³  13/08/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para formatar uma string em uma array respeitando       º±±
±±º          ³um tamanho maximo para visualizacao de help de campo           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FormataHelp(cTexto,nLimite)

Local aRet      := {}
Local nI        := 0
Local nTam      := 0
Local nCont     := 1
Local nPos      := 0
Local cConsoa   := "BCDFGHJKLMNPQRSTVXWYZÇÑ"
Local cVogais   := "AEIOUÁÉÍÓÚÂÊÎÔÛÀÈÌÒÙÃÕÄËÏÖÜ"
Local cPontua   := "(){}[]:.,;"
Local cEspaco   := " " + Chr(13) + Chr(10)
Local cNum      := "0123456789"
Local lPontua   := .F.
Local lUltVog   := .F.
Local lEncVoc   := .F.
Local lEncCon   := .F.
Local lTritongo := .F.
Local lEspaco   := .F.
Local lConEsp   := .F.
Local lPalDuas  := .F.
Local lPalTres  := .F. 
Local nLinMax   := 40 //Limite maximo
                
Default cTexto  := ""
Default nLimite := 35

If Empty(cTexto)
	Return aRet
EndIf

cTexto	:= AllTrim(cTexto)
nTam  	:= Len(cTexto)
aRet    := Array(1)
nPos    := Len(aRet)

If nTam > nLimite
                               
	aRet[nPos] := ""
    For nI := 1 to nTam 
                                              
		If nI > 1
                                                               
			lPontua := Upper(Substr(cTexto,nI,1)) $ (cPontua + cNum)
			lUltVog := Upper(Right(aRet[nPos],1)) $ cVogais
			lEncVoc := Upper(Substr(cTexto,nI,1)) $ cVogais .AND. lUltVog
			lEncCon := Upper(Substr(cTexto,nI,1)) $ cConsoa .AND. Upper(Substr(cTexto,nI + 1,1)) $ cConsoa
                                                               
				If lEncCon
                                                                              
					If Upper(Substr(cTexto,nI + 2,1)) $ "LR"
                                                                                              
						lTritongo := .T.
					Else
						lTritongo := .F.
					EndIf
		  
				Else
                                                               
					lTritongo := .F.
				
				EndIf
                                                               
			lEspaco := Upper(Substr(cTexto,nI,1)) $ cEspaco
			lConEsp := Upper(Substr(cTexto,nI,1)) $ cConsoa .AND. Upper(Substr(cTexto,nI + 1,1)) $ cEspaco 
                                                               
//Palavra duas letras, que nao deve ser quebrada

			If nI > 2
                                                                              
				lPalDuas := Upper(Substr(cTexto,nI - 2,1)) $ cEspaco .AND. Upper(Substr(cTexto,nI,1)) $ (cConsoa + cVogais) .AND. ;
				Upper(Substr(cTexto,nI + 2,1)) $ (cEspaco + cPontua)
	
			Else
                                                                              
				lPalDuas := .F.
	
			EndIf                                    
                                                               
//Palavra tres letras, que nao deve ser quebrada

			If !lPalDuas .AND. nI > 2
                                                                              
				lPalTres := Upper(Substr(cTexto,nI - 2,1)) $ cEspaco .AND. Upper(Substr(cTexto,nI,1)) $ (cConsoa + cVogais) .AND. ;
                Upper(Substr(cTexto,nI + 1,1)) $ (cConsoa + cVogais) .AND. Upper(Substr(cTexto,nI + 2,1)) $ (cEspaco + cPontua)
			Else
                                                               
				lPalTres := .F.
				
			EndIf
                                                               
				If nCont > nLimite .AND. ((!lPontua .AND. lUltVog .AND. !lEncVoc .AND. (!lEncCon .OR. lTritongo) .AND. !lConEsp .AND. ;
                                                                                                                                                                            !lPalDuas .AND. !lPalTres) .OR. (lEspaco))
					nCont := 0
                                                                              
						//Se nao for o ultimo caracter

						If nI < nTam
                                                                              
							//Se o caracter processado for uma consoante ou vogal e nao for um tritongo inserir o separador
	
							If Upper(Substr(cTexto,nI,1)) $ (cVogais + cConsoa)
                                                                                              
								If lTritongo
                                                                                                              
									aRet[nPos] += Substr(cTexto,nI,1) + "-"
                        
						        Else
                                                                                                              
									aRet[nPos] += "-"
					
								EndIf
                                                                                                              
							EndIf
                                                                                              
						EndIf
                                                                              
					aAdd(aRet,"")
					nPos := Len(aRet)
                                                                              
				Else
                                                               
					//Negar o tritongo, pois nao havera necessidade de quebra e a letra precisa ser adicionada
					
					lTritongo := .F.
				EndIf
                                                               
		EndIf
                                               
			If !lTritongo
                                               
				//Se for o último caractere trunca de qualquer maneira 
				
				If Len(aRet[nPos]) == nLinMax .AND. !lEspaco //nao pode adicionar mais nada trunca
				
					nCont := 0
					aAdd(aRet,"")
					nPos := Len(aRet) 
					
				EndIf
				
				aRet[nPos] += Substr(cTexto,nI,1)
			
			EndIf
     nCont++
                                               
    Next nI
                               
    For nI := 1 to Len(aRet)
                                               
		aRet[nI] := LTrim(aRet[nI])
		Next nI 
		
    Else
                               
    aRet[nPos] := cTexto
	
EndIf

Return aRet
 

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSXB
Função de processamento da gravação do SXB - Consultas Padrao
@author Varejo
@since  24/09/2014
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSXB()
Local aEstrut   := {}
Local aSXB      := {}
Local cAlias    := ""
Local cMsg      := ""
Local lTodosNao := .F.
Local lTodosSim := .F.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0

AutoGrLog( "Ínicio da Atualização" + " SXB" + CRLF ) //"Ínicio da Atualização"

aEstrut := { "XB_ALIAS"  , "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , "XB_DESCRI" , "XB_DESCSPA", "XB_DESCENG", ;
             "XB_WCONTEM", "XB_CONTEM" }
//
// Consulta LX5T7
//        
aAdd( aSXB, { ;
	'LX5T7'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	"Tipo de Medicamento"													, ; //XB_DESCRI - "Status"
	"Tipo de Medicamento"													, ; //XB_DESCSPA
	"Tipo de Medicamento "													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'LX5'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'LX5T7'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Tabela+chave'															, ; //XB_DESCRI - 'Codigo'
	'Tabela+chave'															, ; //XB_DESCSPA
	'Tabela+chave'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'LX5T7'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Chave'																	, ; //XB_DESCRI - 'Filial'
	'Chave'																	, ; //XB_DESCSPA
	'Chave'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'LX5_CHAVE'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'LX5T7'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																	, ; //XB_DESCRI - 'Filial'
	'Descricao'																	, ; //XB_DESCSPA
	'Descricao'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'LX5_DESCRI'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'LX5T7'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI - 'Codigo'
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'LX5->LX5_CHAVE'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'LX5T7'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI - 'Codigo'
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'LX5_DESCRI'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'LX5T7'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI - 'Filial'
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'LX5->LX5_TABELA == "T7" '												} ) //XB_CONTEM

//
// Consulta LX5T8D
//        

aAdd( aSXB, { ;
	'LX5T8D'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	"Lista de Medicamento"													, ; //XB_DESCRI - "Status"
	"Lista de Medicamento"													, ; //XB_DESCSPA
	"Lista de Medicamento"													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'LX5'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'LX5T8D'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Tabela+chave'															, ; //XB_DESCRI - 'Codigo'
	'Tabela+chave'															, ; //XB_DESCSPA
	'Tabela+chave'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'LX5T8D'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Chave'																	, ; //XB_DESCRI - 'Filial'
	'Chave'																	, ; //XB_DESCSPA
	'Chave'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'LX5_CHAVE'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'LX5T8D'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI - 'Filial'
	'Descricao'																, ; //XB_DESCSPA
	'Descricao'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'LX5_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'LX5T8D'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI - 'Filial'
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'LX5->LX5_CHAVE'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'LX5T8D'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI - 'Filial'
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'LX5->LX5_DESCRI'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'LX5T8D'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI - 'Filial'
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'LX5->LX5_TABELA == "T8"'												} ) //XB_CONTEM


//
// Consulta Farmaceutico para a tela de envio XML
// 

aAdd( aSXB, { ;
	'LKB2'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Farmaceutico Resp.'													, ; //XB_DESCRI - 'Filial'
	'Farmaceutico Resp.'													, ; //XB_DESCSPA
	'Farmaceutico Resp.'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'LKB'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'LKB2'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'CPF'																	, ; //XB_DESCRI - 'Filial'
	'CPF'																	, ; //XB_DESCSPA
	'CPF'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'LKB2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'CPF'																	, ; //XB_DESCRI - 'Filial'
	'CPF'																	, ; //XB_DESCSPA
	'CPF'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'LKB_CPF'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'LKB2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI - 'Filial'
	'Nome'																	, ; //XB_DESCSPA
	'Nome'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'LKB_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'LKB2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Responsavel'															, ; //XB_DESCRI - 'Filial'
	'Responsavel'															, ; //XB_DESCSPA
	'Responsavel'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'LKB_RESPON'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'LKB2'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI - 'Filial'
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'LKB->LKB_CPF'															} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	'LKB2'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI - 'Filial'
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'DRORESPON()'															} ) //XB_CONTEM

dbSelectArea( "SXB" )
dbSetOrder( 1 )

For nI := 1 To Len( aSXB )

	If !Empty( aSXB[nI][1] )

		If !SXB->( dbSeek( PadR( aSXB[nI][1], Len( SXB->XB_ALIAS ) ) + aSXB[nI][2] + aSXB[nI][3] + aSXB[nI][4] ) )

			If !( aSXB[nI][1] $ cAlias )
				cAlias += aSXB[nI][1] + "/"
				AutoGrLog( "Foi incluída a consulta padrão" + aSXB[nI][1] ) //"Foi incluída a consulta padrão "
			EndIf

			RecLock( "SXB", .T. )

			For nJ := 1 To Len( aSXB[nI] )
				If ColumnPos( aEstrut[nJ] ) > 0
					FieldPut( ColumnPos( aEstrut[nJ] ), aSXB[nI][nJ] )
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

					cMsg := "A consulta padrão " + aSXB[nI][1] + "está com o" + SXB->( FieldName( nJ ) ) + ; //"A consulta padrão "###" está com o "
					" com o conteúdo" + CRLF + ; //" com o conteúdo"
					"[" + RTrim( AllToChar( SXB->( FieldGet( nJ ) ) ) ) + "]" + CRLF + ;
					", e este é diferente do conteúdo" + CRLF + ; //", e este é diferente do conteúdo"
					"[" + RTrim( AllToChar( aSXB[nI][nJ] ) ) + "]" + CRLF +;
					"Deseja substituir ? "

					If lTodosSim
						nOpcA := 1
					ElseIf  lTodosNao
						nOpcA := 2
					Else
						nOpcA := Aviso( "ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS", cMsg,;
						 { "Sim", "Não", "Sim p/Todos", "Não p/Todos" }, 3, "Diferença de conteúdo - SXB" ) //"ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS"###"Sim"###"Não"###"Sim p/Todos"###"Não p/Todos"###"Diferença de conteúdo - SXB"
						lTodosSim := ( nOpcA == 3 )
						lTodosNao := ( nOpcA == 4 )

						If lTodosSim
							nOpcA := 1 
							lTodosSim := MsgNoYes( "Foi selecionada a opção de REALIZAR TODAS alterações no SXB e NÃO MOSTRAR mais a tela de aviso." + ;
							CRLF + "Confirma a ação [Sim p/Todos] ?" ) //"Foi selecionada a opção de REALIZAR TODAS alterações no SXB e NÃO MOSTRAR mais a tela de aviso."###"Confirma a ação [Sim p/Todos] ?"
						EndIf

						If lTodosNao
							nOpcA := 2
							lTodosNao := MsgNoYes( "Foi selecionada a opção de NÃO REALIZAR nenhuma alteração no SXB que esteja diferente da base e NÃO MOSTRAR mais a tela de aviso." +;
							 CRLF + "Confirma esta ação [Não p/Todos]?" ) //"Foi selecionada a opção de NÃO REALIZAR nenhuma alteração no SXB que esteja diferente da base e NÃO MOSTRAR mais a tela de aviso."###"Confirma esta ação [Não p/Todos]?"
						EndIf

					EndIf

					If nOpcA == 1
						RecLock( "SXB", .F. )
						FieldPut( ColumnPos( aEstrut[nJ] ), aSXB[nI][nJ] )
						dbCommit()
						MsUnLock()

							If !( aSXB[nI][1] $ cAlias )
								cAlias += aSXB[nI][1] + "/"
								AutoGrLog( "Foi alterada a consulta padrão " + aSXB[nI][1] ) //"Foi alterada a consulta padrão "
							EndIf

					EndIf

				EndIf

			Next

		EndIf

	EndIf

	Conout( "Atualizando Consultas Padrões (SXB)..." ) //"Atualizando Consultas Padrões (SXB)..."

Next nI

AutoGrLog( CRLF + "Final da Atualização" + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"

Return NIL
