#INCLUDE "PROTHEUS.CH"   
#INCLUDE "UPDLOJ16.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³UPDLOJ16	 ³Autor  ³ Vendas Cliente       ³ Data ³ 13/06/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria os campos L1_NUMFRT/LQ_NUMFRT, L2_NUMORIG/LR_NUMORIG, ³±±
±±           ³ L2_DOCPED/LR_DOCPED, L2_SERPED/LR_SERPED					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGALOJA / SIGAFRT                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UPDLOJ16()
Local cMsg 		:= ""			// Mensagem de abertura do update

cArqEmp := "SIGAMAT.emp"
__cInterNet := NIL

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
			ModAtuSX3()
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
Local cOrdem	:= ""		//Ordem para a tabela
Local cUsadoNao	:= ""		//Valor para o X3_USADO de campos fora de uso
Local cUsadoOpc	:= ""		//Valor para o X3_USADO de campos opcionais
Local cUsadoObr	:= ""		//Valor para o X3_USADO de campos obrigatorios
Local cUsadoKey	:= ""		//Valor para o X3_USADO de campos chave (nao podem ser alterados)
Local cReservNao:= ""		//Valor para o X3_RESERV de campos fora de uso
Local cReservOpc:= ""		//Valor para o X3_RESERV de campos opcionais
Local cReservObr:= ""		//Valor para o X3_RESERV de campos obrigatorios
Local cReservKey:= ""		//Valor para o X3_RESERV de campos chave (nao podem ser alterados)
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
					
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtendo a Proxima Ordem disponivel na tabela SL1 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
If !SX3->(DbSeek("L1_NUMFRT"))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela SL1             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SL1",;												//Arquivo
				cOrdem,;				  							//Ordem
				"L1_NUMFRT",;		   								//Campo
				"C",;				   								//Tipo
				6,;						 							//Tamanho
				0,;					 								//Decimal
				"Orc.FrontLoj",;									//Titulo
				"N Presup FRT",;									//Titulo SPA
				"Budget FRT  ",;									//Titulo ENG
				"Numero Orcam FrontLoja   ",;						//Descricao
				"No. del Presupuesto FRT  ",;						//Descricao SPA
				"Budget Number FRT        ",;						//Descricao ENG
				"@!",;												//Picture
				"",;												//VALID
				cUsadoObr,;			   								//USADO
				"",;					  							//RELACAO - default
				"",;					 							//F3
				1,;											   		//NIVEL
				cReservNao,;	   									//RESERV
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
Endif		

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtendo a Proxima Ordem disponivel na tabela SLQ ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
If !SX3->(DbSeek("LQ_NUMFRT"))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela SLQ             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SLQ",;												//Arquivo
				cOrdem,;				  							//Ordem
				"LQ_NUMFRT",;		   								//Campo
				"C",;				   								//Tipo
				6,;						 							//Tamanho
				0,;					 								//Decimal
				"Orc.FrontLoj",;									//Titulo
				"N Presup FRT",;									//Titulo SPA
				"Budget FRT  ",;									//Titulo ENG
				"Numero Orcam FrontLoja   ",;						//Descricao
				"No. del Presupuesto FRT  ",;						//Descricao SPA
				"Budget Number FRT        ",;						//Descricao ENG
				"@!",;												//Picture
				"",;												//VALID
				cUsadoObr,;			   								//USADO
				"",;					  							//RELACAO - default
				"",;					 							//F3
				1,;											   		//NIVEL
				cReservNao,;	   									//RESERV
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
Endif		

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtendo a Proxima Ordem disponivel na tabela SL2 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("SL2"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SL2"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ verifica se o campo ja' existe na tabela	  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("L2_NUMORIG"))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela SL2             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SL2",;												//Arquivo
				cOrdem,;				  							//Ordem
				"L2_NUMORIG",;		   								//Campo
				"C",;				   								//Tipo
				6,;						 							//Tamanho
				0,;					 								//Decimal
				"Orc.Original",;									//Titulo
				"Presup.Orig.",;									//Titulo SPA
				"Orig.Budget ",;									//Titulo ENG
				"Numero Orcamento Original",;						//Descricao
				"Nro. Presupuesto Original",;						//Descricao SPA
				"Original Budget Number   ",;						//Descricao ENG
				"@!",;												//Picture
				"",;												//VALID
				cUsadoObr,;			   								//USADO
				"",;					  							//RELACAO - default
				"",;					 							//F3
				1,;											   		//NIVEL
				cReservNao,;	   									//RESERV
				"",;					 							//CHECK
				"",;												//TRIGGER
				"",;					  							//PROPRI
				"N",;					 							//BROWSE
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
	cOrdem  := Soma1(cOrdem)					
Endif		

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ verifica se o campo ja' existe na tabela	  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("L2_DOCPED"))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela SL2             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SL2",;												//Arquivo
				cOrdem,;				  							//Ordem
				"L2_DOCPED",;		   								//Campo
				"C",;				   								//Tipo
				9,;						 							//Tamanho
				0,;					 								//Decimal
				"Nota Fiscal ",;									//Titulo
				"Factura     ",;									//Titulo SPA
				"Invoice     ",;									//Titulo ENG
				"Numero da Nota Fiscal    ",;						//Descricao
				"Numero de la Factura     ",;						//Descricao SPA
				"Invoice Number           ",;						//Descricao ENG
				"@!",;												//Picture
				"",;												//VALID
				cUsadoObr,;			   								//USADO
				"",;					  							//RELACAO - default
				"",;					 							//F3
				1,;											   		//NIVEL
				cReservNao,;	   									//RESERV
				"",;					 							//CHECK
				"",;												//TRIGGER
				"",;					  							//PROPRI
				"",;					 							//BROWSE
				"",;												//VISUAL
				"",;				   								//CONTEXT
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
	cOrdem  := Soma1(cOrdem)					
Endif		

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ verifica se o campo ja' existe na tabela	  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("L2_SERPED"))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela SL2             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SL2",;												//Arquivo
				cOrdem,;				  							//Ordem
				"L2_SERPED",;		   								//Campo
				"C",;				   								//Tipo
				3,;						 							//Tamanho
				0,;					 								//Decimal
				"Serie       ",;									//Titulo
				"Serie Fact. ",;									//Titulo SPA
				"Inv.Series  ",;									//Titulo ENG
				"Serie da Nota Fiscal     ",;						//Descricao
				"Serie de la Factura      ",;						//Descricao SPA
				"Invoice Series           ",;						//Descricao ENG
				"@!",;												//Picture
				"",;												//VALID
				cUsadoObr,;			   								//USADO
				"",;					  							//RELACAO - default
				"",;					 							//F3
				1,;											   		//NIVEL
				cReservNao,;	   									//RESERV
				"",;					 							//CHECK
				"",;												//TRIGGER
				"",;					  							//PROPRI
				"N",;					 							//BROWSE
				"",;												//VISUAL
				"",;				   								//CONTEXT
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
Endif		

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtendo a Proxima Ordem disponivel na tabela SLR ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("SLR"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SLR"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ verifica se o campo ja' existe na tabela	  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("LR_NUMORIG"))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela SLR             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SLR",;												//Arquivo
				cOrdem,;				  							//Ordem
				"LR_NUMORIG",;		   								//Campo
				"C",;				   								//Tipo
				6,;						 							//Tamanho
				0,;					 								//Decimal
				"Orc.Original",;									//Titulo
				"Presup.Orig.",;									//Titulo SPA
				"Orig.Budget ",;									//Titulo ENG
				"Numero Orcamento Original",;						//Descricao
				"Nro. Presupuesto Original",;						//Descricao SPA
				"Original Budget Number   ",;						//Descricao ENG
				"@!",;												//Picture
				"",;												//VALID
				cUsadoObr,;			   								//USADO
				"",;					  							//RELACAO - default
				"",;					 							//F3
				1,;											   		//NIVEL
				cReservNao,;	   									//RESERV
				"",;					 							//CHECK
				"",;												//TRIGGER
				"",;					  							//PROPRI
				"N",;					 							//BROWSE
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
	cOrdem  := Soma1(cOrdem)				
Endif		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ verifica se o campo ja' existe na tabela	  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("LR_DOCPED"))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela SLR             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SLR",;												//Arquivo
				cOrdem,;				  							//Ordem
				"LR_DOCPED",;		   								//Campo
				"C",;				   								//Tipo
				9,;						 							//Tamanho
				0,;					 								//Decimal
				"Nota Fiscal ",;									//Titulo
				"Factura     ",;									//Titulo SPA
				"Invoice     ",;									//Titulo ENG
				"Numero da Nota Fiscal    ",;						//Descricao
				"Numero de la Factura     ",;						//Descricao SPA
				"Invoice Number           ",;						//Descricao ENG
				"@!",;												//Picture
				"",;												//VALID
				cUsadoObr,;			   								//USADO
				"",;					  							//RELACAO - default
				"",;					 							//F3
				1,;											   		//NIVEL
				cReservNao,;	   									//RESERV
				"",;					 							//CHECK
				"",;												//TRIGGER
				"",;					  							//PROPRI
				"",;					 							//BROWSE
				"",;												//VISUAL
				"",;				   								//CONTEXT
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
	cOrdem  := Soma1(cOrdem)			
Endif		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ verifica se o campo ja' existe na tabela	  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("LR_SERPED"))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela SLR             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SLR",;												//Arquivo
				cOrdem,;				  							//Ordem
				"LR_SERPED",;		   								//Campo
				"C",;				   								//Tipo
				3,;						 							//Tamanho
				0,;					 								//Decimal
				"Serie       ",;									//Titulo
				"Serie Fact. ",;									//Titulo SPA
				"Inv.Series  ",;									//Titulo ENG
				"Serie da Nota Fiscal     ",;						//Descricao
				"Serie de la Factura      ",;						//Descricao SPA
				"Invoice Series           ",;						//Descricao ENG
				"@!",;												//Picture
				"",;												//VALID
				cUsadoObr,;			   								//USADO
				"",;					  							//RELACAO - default
				"",;					 							//F3
				1,;											   		//NIVEL
				cReservNao,;	   									//RESERV
				"",;					 							//CHECK
				"",;												//TRIGGER
				"",;					  							//PROPRI
				"N",;					 							//BROWSE
				"",;												//VISUAL
				"",;				   								//CONTEXT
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
Endif		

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
