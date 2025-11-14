#INCLUDE "PROTHEUS.CH"   
#INCLUDE "UPDLOJ26.CH"
 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ UpdLoj27  ³Autor  ³ Vendas Cliente       ³ Data ³ 18/03/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria tabela e campos necessarios para a funcionalidade de  ³±±
±±³          ³ baixa/estorno automatico no Front Loja                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGALOJA                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UpdLoj26()
Local cMsg 		:= ""			// Mensagem de abertura do update

cArqEmp := "SIGAMAT.emp"
__cInterNet := Nil

Private cMessage	:= ""	
Private aArqUpd		:= {}
Private aREOPEN		:= {}
Private oMainWnd

Set Delete On

cMsg += STR0001		// "Este programa tem como objetivo ajustar os dicionários de dados para a FNC de numero 153542. "
cMsg += STR0002		// "Esta rotina deve ser processada em modo exclusivo! "
cMsg += STR0003		// "Faça um backup dos dicionários e base de dados antes do processamento!"

oMainWnd 			:= MSDIALOG():Create()
oMainWnd:cName		:= "oMainWnd"             
oMainWnd:cCaption	:= STR0004		// "BOPS 153542"
oMainWnd:nLeft 		:= 0
oMainWnd:nTop 		:= 0
oMainWnd:nWidth 	:= 640
oMainWnd:nHeight 	:= 460
oMainWnd:lShowHint 	:= .F.
oMainWnd:lCentered 	:= .T.
oMainWnd:bInit := {|| If( Aviso( STR0005 , cMsg, { STR0006, STR0007 }, 2 ) == 2 , ;					// "Atualizador de Base", "Cancelar", "Prosseguir"   
								( Processa({|lEnd| ModProc(@lEnd)} , STR0005 ), oMainWnd:End() ), ;	// "Atualizador de Base"
								( MsgAlert( STR0008 ), oMainWnd:End() ) ) }							// "Operaçao cancelada!"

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
			

			ModAtuSX2()
			ModAtuSX3()
			ModAtuSIX()
			ModAtuSX6()
			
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
aAdd(aSX2,{	"MDI",; 								//Chave
			cPath,;									//Path
			"MDI"+cNome,;							//Nome do Arquivo
			"Monitoramento das Vendas",;			//Nome 
			"Monitoramento das Vendas",;			//Nome ENG
			"Monitoramento das Vendas",;			//Nome SPA
			0,;										//Delete
			"E",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"",;									//Unico
			"S"})									//Pyme
			
aAdd(aSX2,{	"MDJ",; 								//Chave
			cPath,;									//Path
			"MDJ"+cNome,;							//Nome do Arquivo
			"Ncc Pendente",;						//Nome 
			"Ncc Pendente",;						//Nome ENG
			"Ncc Pendente",;						//Nome SPA
			0,;										//Delete
			"E",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"",;									//Unico
			"S"})									//Pyme

aAdd(aSX2,{	"MDK",; 								//Chave
			cPath,;									//Path
			"MDK"+cNome,;							//Nome do Arquivo
			"Itens da Ncc Pendente",;				//Nome 
			"Itens da Ncc Pendente",;				//Nome ENG
			"Itens da Ncc Pendente",;				//Nome SPA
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
		EndIf
	EndIf
Next i

Return cTexto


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
 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inclusao dos campos da tabela MDI   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aAdd( aSX3,{"MDI",;											//Arquivo
			"01",;					  						//Ordem
			"MDI_FILIAL",;		   							//Campo
			"C",;				   							//Tipo
			2,;					 							//Tamanho
			0,;					 							//Decimal
			"Filial",;		  								//Titulo
			"Filial",;			 							//Titulo SPA
			"Filial",;		  								//Titulo ENG
			"Filial",;										//Descricao
			"Filial",;										//Descricao SPA
			"Filial",;										//Descricao ENG
			"",;											//Picture
			"",;											//VALID                  
			cUsadoObr,;						   				//USADO
			"",;					  						//RELACAO - default
			"",;			 								//F3
			1,;												//NIVEL
			cReservNao,;		   							//RESERV
			"",;					 						//CHECK
			"",;											//TRIGGER
			"",;					  						//PROPRI
			"S",;					 						//BROWSE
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

aAdd( aSX3,{"MDI",;											//Arquivo
			"02",;					  						//Ordem
			"MDI_NUMORC",;		   							//Campo
			"C",;				   							//Tipo
			6,;	  				 							//Tamanho
			0,;					 							//Decimal
			"Orcamento"		,;								//Titulo
			"Orcamento"		,;								//Titulo SPA
			"Orcamento"		,;								//Titulo ENG
			"Num. do Orcamento"	,;							//Descricao
			"Num. do Orcamento"	,;							//Descricao SPA
			"Num. do Orcamento"	,;							//Descricao ENG
			"",;											//Picture
			"",;											//VALID
			cUsadoObr,;						   				//USADO
			"",;					  						//RELACAO - default
			"",;			 								//F3
			1,;												//NIVEL
			cReservNao,;		   							//RESERV
			"",;					 						//CHECK
			"",;											//TRIGGER
			"",;					  						//PROPRI
			"S",;					 						//BROWSE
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
					
aAdd( aSX3,{"MDI",;											//Arquivo
			"03",;					  						//Ordem
			"MDI_ESTACA",;		   							//Campo
			"C",;				   							//Tipo
			3,;	  				 							//Tamanho
			0,;					 							//Decimal
			"Estacao"		,;								//Titulo
			"Estacao"		,;								//Titulo SPA
			"Estacao"		,;								//Titulo ENG
			"Num. da Estacao"	,;							//Descricao
			"Num. da Estacao"	,;							//Descricao SPA
			"Num. da Estacao"	,;							//Descricao ENG
			"",;											//Picture
			"",;											//VALID
			cUsadoObr,;						   				//USADO
			"",;					  						//RELACAO - default
			"",;			 								//F3
			1,;												//NIVEL
			cReservNao,;		   							//RESERV
			"",;					 						//CHECK
			"",;											//TRIGGER
			"",;					  						//PROPRI
			"S",;					 						//BROWSE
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

aAdd( aSX3,{"MDI",;											//Arquivo
			"04",;					  						//Ordem
			"MDI_EMISS",;		   							//Campo
			"D",;				   							//Tipo
			8,;					 							//Tamanho
			0,;					 							//Decimal
			"Emissao",;	  									//Titulo
			"Emissao",;		 								//Titulo SPA
			"Emissao",;	  									//Titulo ENG
			"Emissao do Documento",;						//Descricao
			"Emissao do Documento",;						//Descricao SPA
			"Emissao do Documento",;						//Descricao ENG
			"",;											//Picture
			"",;											//VALID                  
			cUsadoObr,;						   				//USADO
			"",;					  						//RELACAO - default
			"",;			 								//F3
			1,;												//NIVEL
			cReservNao,;		   							//RESERV
			"",;					 						//CHECK
			"",;											//TRIGGER
			"",;					  						//PROPRI
			"S",;					 						//BROWSE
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

aAdd( aSX3,{"MDI",;											//Arquivo
			"05",;					  						//Ordem
			"MDI_SITUA",;		   							//Campo
			"C",;				   							//Tipo
			2,;	  				 							//Tamanho
			0,;					 							//Decimal
			"Situacao",;	  								//Titulo
			"Situacao",;									//Titulo SPA
			"Situacao",;	  								//Titulo ENG
			"Situação do Registro",;						//Descricao
			"Situação do Registro",;						//Descricao SPA
			"Situação do Registro",;						//Descricao ENG
			"",;											//Picture
			"",;											//VALID
			cUsadoObr,;						   				//USADO
			"",;					  						//RELACAO - default
			"",;			 								//F3
			1,;												//NIVEL
			cReservNao,;		   							//RESERV
			"",;					 						//CHECK
			"",;											//TRIGGER
			"",;					  						//PROPRI
			"S",;					 						//BROWSE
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

aAdd( aSX3,{"MDI",;											//Arquivo
			"06",;					  						//Ordem
			"MDI_STATUS",;		   							//Campo
			"C",;				   							//Tipo
			6,;	  				 							//Tamanho
			0,;					 							//Decimal
			"Status",;	  									//Titulo
			"Status",;										//Titulo SPA
			"Status",;	  									//Titulo ENG
			"Status do Registro",;							//Descricao
			"Status do Registro",;							//Descricao SPA
			"Status do Registro",;							//Descricao ENG
			"",;											//Picture
			"",;											//VALID
			cUsadoObr,;						   				//USADO
			"",;					  						//RELACAO - default
			"",;			 								//F3
			1,;												//NIVEL
			cReservNao,;		   							//RESERV
			"",;					 						//CHECK
			"",;											//TRIGGER
			"",;					  						//PROPRI
			"S",;					 						//BROWSE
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inclusao dos campos da tabela MDJ   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aAdd( aSX3,{"MDJ",;											//Arquivo
			"01",;					  						//Ordem
			"MDJ_FILIAL",;		   							//Campo
			"C",;				   							//Tipo
			2,;					 							//Tamanho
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

aAdd( aSX3,{"MDJ",;											//Arquivo
			"02",;					  						//Ordem
			"MDJ_DOC",;			   							//Campo
			"C",;				   							//Tipo
			9,;					 							//Tamanho
			0,;					 							//Decimal
			"N. do Doc.",;	  								//Titulo
			"N. do Doc.",;		 							//Titulo SPA
			"N. do Doc.",;	  								//Titulo ENG
			"Numero do Documento",;							//Descricao
			"Numero do Documento",;							//Descricao SPA
			"Numero do Documento",;							//Descricao ENG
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
			"N",;					 						//BROWSE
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


aAdd( aSX3,{"MDJ",;											//Arquivo
			"03",;					  						//Ordem
			"MDJ_SERIE",;		   							//Campo
			"C",;				   							//Tipo
			3,;					 							//Tamanho
			0,;					 							//Decimal
			"Serie",;		  								//Titulo
			"Serie",;			 							//Titulo SPA
			"Serie",;		  								//Titulo ENG
			"Serie do Titulo",;								//Descricao
			"Serie do Titulo",;								//Descricao SPA
			"Serie do Titulo",;								//Descricao ENG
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
			"N",;					 						//BROWSE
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


aAdd( aSX3,{"MDJ",;											//Arquivo
			"04",;					  						//Ordem
			"MDJ_CLIENT",;		   							//Campo
			"C",;				   							//Tipo
			6,;					 							//Tamanho
			,;					 							//Decimal
			"Cliente",;		  								//Titulo
			"Cliente",;			 							//Titulo SPA
			"Cliente",;		  								//Titulo ENG
			"Cliente do Titulo",;							//Descricao
			"Cliente do Titulo",;							//Descricao SPA
			"Cliente do Titulo",;							//Descricao ENG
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
			"N",;					 						//BROWSE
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



aAdd( aSX3,{"MDJ",;											//Arquivo
			"05",;					  						//Ordem
			"MDJ_LOJA",;		   							//Campo
			"C",;				   							//Tipo
			2,;					 							//Tamanho
			0,;					 							//Decimal
			"Loja",;		  								//Titulo
			"Loja",;			 							//Titulo SPA
			"Loja",;		  								//Titulo ENG
			"Loja do Cliente",;								//Descricao
			"Loja do Cliente",;								//Descricao SPA
			"Loja do Cliente",;								//Descricao ENG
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
			"N",;					 						//BROWSE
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
			
aAdd( aSX3,{"MDJ",;											//Arquivo
			"06",;					  						//Ordem
			"MDJ_OPER",;		   							//Campo
			"C",;				   							//Tipo
			1,;	  				 							//Tamanho
			0,;					 							//Decimal
			"Tipo de Operacao"		,;						//Titulo
			"Tipo de Operacao"		,;						//Titulo SPA
			"Tipo de Operacao"		,;						//Titulo ENG
			"B - Baixa E - Estorno"	,;						//Descricao
			"B - Baixa E - Estorno"	,;						//Descricao SPA
			"B - Baixa E - Estorno"	,;						//Descricao ENG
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
			"",;					   						//CBOX
			"",;											//CBOX SPA
			"",;											//CBOX ENG
			"",;											//PICTVAR
			"",;											//WHEN
			"",;					  						//INIBRW
			"",;											//SXG
			"",;				  							//FOLDER
			"S"})											//PYME

                                         
aAdd( aSX3,{"MDJ",;											//Arquivo
			"07",;					  						//Ordem
			"MDJ_EMIS",;		   							//Campo
			"D",;				   							//Tipo
			8,;					 							//Tamanho
			0,;					 							//Decimal
			"Emissao",;	  									//Titulo
			"Emissao",;		 								//Titulo SPA
			"Emissao",;	  									//Titulo ENG
			"Data da Emissao",;								//Descricao
			"Data da Emissao",;								//Descricao SPA
			"Data da Emissao",;								//Descricao ENG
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
			"",;					   						//CBOX
			"",;											//CBOX SPA
			"",;											//CBOX ENG
			"",;											//PICTVAR
			"",;											//WHEN
			"",;					  						//INIBRW
			"",;											//SXG
			"",;				  							//FOLDER
			"S"})											//PYME


aAdd( aSX3,{"MDJ",;											//Arquivo
			"08",;					  						//Ordem
			"MDJ_NCCUSA",;		   							//Campo
			"N",;				   							//Tipo
			15,;					 							//Tamanho
			2,;					 							//Decimal
			"NCC Usada",;	  								//Titulo
			"NCC Usada",;		 							//Titulo SPA
			"NCC Usada",;	  								//Titulo ENG
			"NCC Usada na Venda",;							//Descricao
			"NCC Usada na Venda",;							//Descricao SPA
			"NCC Usada na Venda",;							//Descricao ENG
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
			"",;					   						//CBOX
			"",;											//CBOX SPA
			"",;											//CBOX ENG
			"",;											//PICTVAR
			"",;											//WHEN
			"",;					  						//INIBRW
			"",;											//SXG
			"",;				  							//FOLDER
			"S"})											//PYME


aAdd( aSX3,{"MDJ",;											//Arquivo
			"09",;					  						//Ordem
			"MDJ_NCCGER",;		   							//Campo
			"N",;				   							//Tipo
			15,;  				 							//Tamanho
			2,;					 							//Decimal
			"NCC Gerada",;	  								//Titulo
			"NCC Gerada",;		 							//Titulo SPA
			"NCC Gerada",;	  								//Titulo ENG
			"NCC Gerada na Venda",;							//Descricao
			"NCC Gerada na Venda",;							//Descricao SPA
			"NCC Gerada na Venda",;							//Descricao ENG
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
			"",;					   						//CBOX
			"",;											//CBOX SPA
			"",;											//CBOX ENG
			"",;											//PICTVAR
			"",;											//WHEN
			"",;					  						//INIBRW
			"",;											//SXG
			"",;				  							//FOLDER
			"S"})											//PYME

aAdd( aSX3,{"MDJ",;											//Arquivo
			"10",;					  						//Ordem
			"MDJ_NUMORC",;		   							//Campo
			"C",;				   							//Tipo
			6,;	  				 							//Tamanho
			0,;					 							//Decimal
			"Orcamento"		,;								//Titulo
			"Orcamento"		,;								//Titulo SPA
			"Orcamento"		,;								//Titulo ENG
			"Num. do Orcamento"	,;							//Descricao
			"Num. do Orcamento"	,;							//Descricao SPA
			"Num. do Orcamento"	,;							//Descricao ENG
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
			"",;					   						//CBOX
			"",;											//CBOX SPA
			"",;											//CBOX ENG
			"",;											//PICTVAR
			"",;											//WHEN
			"",;					  						//INIBRW 
			"",;											//SXG
			"",;				  							//FOLDER
			"S"})											//PYME


aAdd( aSX3,{"MDJ",;											//Arquivo
			"11",;					  						//Ordem
			"MDJ_OPERAD",;		   							//Campo
			"C",;				   							//Tipo
			3,;					 							//Tamanho
			0,;					 							//Decimal
			"Operador",;		  							//Titulo
			"Operador",;			 						//Titulo SPA
			"Operador",;		  							//Titulo ENG
			"Nome do Operador",;							//Descricao
			"Nome do Operador",;							//Descricao SPA
			"Nome do Operador",;							//Descricao ENG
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
			"",;											//CBOX SPA
			"",;											//CBOX ENG
			"",;											//PICTVAR
			"",;											//WHEN
			"",;					  						//INIBRW
			"",;											//SXG
			"",;				  							//FOLDER
			"S"})											//PYME

aAdd( aSX3,{"MDJ",;											//Arquivo
			"12",;					  						//Ordem
			"MDJ_SITUA",;		   							//Campo
			"C",;				   							//Tipo
			2,;	  				 							//Tamanho
			0,;					 							//Decimal
			"Situacao",;	  								//Titulo
			"Situacao",;									//Titulo SPA
			"Situacao",;	  								//Titulo ENG
			"OK, NP-Nao Processado e ER-Falha",;			//Descricao
			"OK, NP-Nao Processado e ER-Falha",;			//Descricao SPA
			"OK, NP-Nao Processado e ER-Falha",;			//Descricao ENG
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
			"",;					   						//CBOX
			"",;											//CBOX SPA
			"",;											//CBOX ENG
			"",;											//PICTVAR
			"",;											//WHEN
			"",;					  						//INIBRW
			"",;											//SXG
			"",;				  							//FOLDER
			"S"})											//PYME

aAdd( aSX3,{"MDJ",;											//Arquivo
			"13",;					  						//Ordem
			"MDJ_CREDIT",;		   							//Campo
			"N",;				   							//Tipo
			18,;  				 							//Tamanho
			2,;					 							//Decimal
			"Credito",;	  									//Titulo
			"Credito",;		 								//Titulo SPA
			"Credito",;	  				  					//Titulo ENG
			"Credito utilizado na Venda",;					//Descricao
			"Credito utilizado na Venda",;					//Descricao SPA
			"Credito utilizado na Venda",;					//Descricao ENG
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
			"",;					   						//CBOX
			"",;											//CBOX SPA
			"",;											//CBOX ENG
			"",;											//PICTVAR
			"",;											//WHEN
			"",;					  						//INIBRW
			"",;											//SXG
			"",;				  							//FOLDER
			"S"})											//PYME

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inclusao dos campos da tabela MDK   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aAdd( aSX3,{"MDK",;											//Arquivo
			"01",;					  						//Ordem
			"MDK_FILIAL",;		   							//Campo
			"C",;				   							//Tipo
			2,;					 							//Tamanho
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

aAdd( aSX3,{"MDK",;											//Arquivo
			"02",;					  						//Ordem
			"MDK_DOC",;			   							//Campo
			"C",;				   							//Tipo
			9,;					 							//Tamanho
			0,;					 							//Decimal
			"N. do Doc.",;	  								//Titulo
			"N. do Doc.",;		 							//Titulo SPA
			"N. do Doc.",;	  								//Titulo ENG
			"Numero do Documento",;							//Descricao
			"Numero do Documento",;							//Descricao SPA
			"Numero do Documento",;							//Descricao ENG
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
			"N",;					 						//BROWSE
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



aAdd( aSX3,{"MDK",;											//Arquivo
			"03",;					  						//Ordem
			"MDK_SERIE",;		   							//Campo
			"C",;				   							//Tipo
			3,;					 							//Tamanho
			0,;					 							//Decimal
			"Serie",;		  								//Titulo
			"Serie",;			 							//Titulo SPA
			"Serie",;		  								//Titulo ENG
			"Serie do Titulo",;								//Descricao
			"Serie do Titulo",;								//Descricao SPA
			"Serie do Titulo",;								//Descricao ENG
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
			"N",;					 						//BROWSE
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


aAdd( aSX3,{"MDK",;											//Arquivo
			"04",;					  						//Ordem
			"MDK_CLIENT",;		   							//Campo
			"C",;				   							//Tipo
			6,;					 							//Tamanho
			,;					 							//Decimal
			"Cliente",;		  								//Titulo
			"Cliente",;			 							//Titulo SPA
			"Cliente",;		  								//Titulo ENG
			"Cliente do Titulo",;							//Descricao
			"Cliente do Titulo",;							//Descricao SPA
			"Cliente do Titulo",;							//Descricao ENG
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
			"N",;					 						//BROWSE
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

aAdd( aSX3,{"MDK",;											//Arquivo
			"05",;					  						//Ordem
			"MDK_LOJA",;		   							//Campo
			"C",;				   							//Tipo
			2,;					 							//Tamanho
			0,;					 							//Decimal
			"Loja",;		  								//Titulo
			"Loja",;			 							//Titulo SPA
			"Loja",;		  								//Titulo ENG
			"Loja do Cliente",;								//Descricao
			"Loja do Cliente",;								//Descricao SPA
			"Loja do Cliente",;								//Descricao ENG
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
			"N",;					 						//BROWSE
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

aAdd( aSX3,{"MDK",;											//Arquivo
			"06",;					  						//Ordem
			"MDK_SALDO",;		   							//Campo
			"N",;				   							//Tipo
			18,;				 							//Tamanho
			2,;					 							//Decimal
			"Saldo",;		  								//Titulo
			"Saldo",;			 							//Titulo SPA
			"Saldo",;		  								//Titulo ENG
			"Saldo do titulo",;								//Descricao
			"Saldo do titulo",;								//Descricao SPA
			"Saldo do titulo",;								//Descricao ENG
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
			"N",;					 						//BROWSE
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

aAdd( aSX3,{"MDK",;											//Arquivo
			"07",;					  						//Ordem
			"MDK_TITULO",;			   						//Campo
			"C",;				   							//Tipo
			9,;					 							//Tamanho
			0,;					 							//Decimal
			"N. do Titulo",;	  							//Titulo
			"N. do Titulo",;		 						//Titulo SPA
			"N. do Titulo",;	  							//Titulo ENG
			"Numero do Titulo",;							//Descricao
			"Numero do Titulo",;							//Descricao SPA
			"Numero do Titulo",;							//Descricao ENG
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
			"N",;					 						//BROWSE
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

aAdd( aSX3,{"MDK",;											//Arquivo
			"08",;					  						//Ordem
			"MDK_DTNCC",;			   						//Campo
			"D",;				   							//Tipo
			8,;					 							//Tamanho
			0,;					 							//Decimal
			"Emissao",;	  									//Titulo
			"Emissao",;		 								//Titulo SPA
			"Emissao",;	  									//Titulo ENG
			"Emissao do Titulo",;							//Descricao
			"Emissao do Titulo",;							//Descricao SPA
			"Emissao do Titulo",;							//Descricao ENG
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
			"N",;					 						//BROWSE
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


aAdd( aSX3,{"MDK",;											//Arquivo
			"09",;					  						//Ordem
			"MDK_NUMREC",;			   						//Campo
			"N",;				   							//Tipo
			18,;				 							//Tamanho
			0,;					 							//Decimal
			"Num Recno",;	  								//Titulo
			"Num Recno",;		 							//Titulo SPA
			"Num Recno",;	  								//Titulo ENG
			"Recno do Titulo",;								//Descricao
			"Recno do Titulo",;								//Descricao SPA
			"Recno do Titulo",;								//Descricao ENG
			"",;											//Picture
			"",;   											//VALID                  
			cUsadoNao,;						   				//USADO
			"",;					  						//RELACAO - default
			"",;			 								//F3
			1,;												//NIVEL
			cReservNao,;		   							//RESERV
			"",;					 						//CHECK
			"",;											//TRIGGER
			"",;					  						//PROPRI
			"N",;					 						//BROWSE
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
			
aAdd( aSX3,{"MDK",;											//Arquivo
			"10",;					  						//Ordem
			"MDK_SALDO2",;		   							//Campo
			"N",;				   							//Tipo
			18,;				 							//Tamanho
			2,;					 							//Decimal
			"Saldo 2",;		  								//Titulo
			"Saldo 2",;			 							//Titulo SPA
			"Saldo 2",;		  								//Titulo ENG
			"Saldo 2 do titulo",;								//Descricao
			"Saldo 2 do titulo",;								//Descricao SPA
			"Saldo 2 do titulo",;								//Descricao ENG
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
			"N",;					 						//BROWSE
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
			  
			  
aAdd( aSX3,{"MDK",;											//Arquivo
			"11",;					  						//Ordem
			"MDK_MVMOED",;		   							//Campo
			"C",;				   							//Tipo
			15,;				 							//Tamanho
			0,;					 							//Decimal
			"Moeda 1",;		  								//Titulo
			"Moeda 1",;			 							//Titulo SPA
			"Moeda 1",;		  								//Titulo ENG
			"Titulo da moeda 1",;							//Descricao
			"Titulo da moeda 1",;							//Descricao SPA
			"Titulo da moeda 1",;							//Descricao ENG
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
			"N",;					 						//BROWSE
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
			    
aAdd( aSX3,{"MDK",;											//Arquivo
			"12",;					  						//Ordem
			"MDK_MOEDA",;		   							//Campo
			"N",;				   							//Tipo
			2,;					 							//Tamanho
			0,;					 							//Decimal
			"Moeda",;		  								//Titulo
			"Moeda",;			 							//Titulo SPA
			"Moeda",;		  								//Titulo ENG
			"Moeda do Titulo",;								//Descricao
			"Moeda do Titulo",;								//Descricao SPA
			"Moeda do Titulo",;								//Descricao ENG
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
			"N",;					 						//BROWSE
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
			    
aAdd( aSX3,{"MDK",;											//Arquivo
			"13",;					  						//Ordem
			"MDK_PREFIX",;		   							//Campo
			"C",;				   							//Tipo
			3,;					 							//Tamanho
			0,;					 							//Decimal
			"Prefixo",;		  								//Titulo
			"Prefixo",;			 							//Titulo SPA
			"Prefixo",;		  								//Titulo ENG
			"Prefixo do titulo",;							//Descricao
			"Prefixo do titulo",;							//Descricao SPA
			"Prefixo do titulo",;							//Descricao ENG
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
			"N",;					 						//BROWSE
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

aAdd( aSX3,{"MDK",;											//Arquivo
			"14",;					  						//Ordem
			"MDK_PARCEL",;		   							//Campo
			"C",;				   							//Tipo
			3,;					 							//Tamanho
			0,;					 							//Decimal
			"Parcela",;		  								//Titulo
			"Parcela",;			 							//Titulo SPA
			"Parcela",;		  								//Titulo ENG
			"Parcela do Titulo",;							//Descricao
			"Parcela do Titulo",;							//Descricao SPA
			"Parcela do Titulo",;							//Descricao ENG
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
			"N",;					 						//BROWSE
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
			       

aAdd( aSX3,{"MDK",;											//Arquivo
			"15",;					  						//Ordem
			"MDK_TIPO",;		   							//Campo
			"C",;				   							//Tipo
			3,;					 							//Tamanho
			0,;					 							//Decimal
			"Tipo",;		  								//Titulo
			"Tipo",;			 							//Titulo SPA
			"Tipo",;		  								//Titulo ENG
			"Tipo do titulo",;								//Descricao
			"Tipo do titulo",;								//Descricao SPA
			"Tipo do titulo",;								//Descricao ENG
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
			"N",;					 						//BROWSE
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
			
aAdd( aSX3, { ;
			'MDK'																		, ; //X3_ARQUIVO
			'16'																		, ; //X3_ORDEM
			'MDK_NUMORC'																, ; //X3_CAMPO
			'C'																			, ; //X3_TIPO
			6																			, ; //X3_TAMANHO
			0																			, ; //X3_DECIMAL
			"Orcamento"																	, ; //X3_TITULO 	// "Orçamento"
			"Orcamento"																	, ; //X3_TITSPA
			"Orcamento"																	, ; //X3_TITENG
			"Num. do Orcamento"															, ; //X3_DESCRIC 	//"Num. do Orçamento"
			"Num. do Orcamento"															, ; //X3_DESCSPA
			"Num. do Orcamento"															, ; //X3_DESCENG
			'999999'																	, ; //X3_PICTURE
			''																			, ; //X3_VALID
			'€€€€€€€€€€€€€€'															, ; //X3_USADO
			''																			, ; //X3_RELACAO
			''																			, ; //X3_F3
			0																			, ; //X3_NIVEL
			Chr(254) + Chr(192)															, ; //X3_RESERV
			''																			, ; //X3_CHECK
			''																			, ; //X3_TRIGGER
			'S'																			, ; //X3_PROPRI
			'S'																			, ; //X3_BROWSE
			'V'																			, ; //X3_VISUAL
			'R'																			, ; //X3_CONTEXT
			''																			, ; //X3_OBRIGAT
			''																			, ; //X3_VLDUSER
			''																			, ; //X3_CBOX
			''																			, ; //X3_CBOXSPA
			''																			, ; //X3_CBOXENG
			''																			, ; //X3_PICTVAR
			''																			, ; //X3_WHEN
			''																			, ; //X3_INIBRW
			''																   			, ; //X3_GRPSXG
			''																			, ; //X3_FOLDER
			'N'																			} ) //X3_PYME
		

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
/*********************************************************************************************
Define estrutura do array
*********************************************************************************************/
aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3",;
		   "NICKNAME","SHOWPESQ"}

aAdd( aSIX,{"MDI",;   															//Indice
			"1",;                 												//Ordem
			"MDI_FILIAL+MDI_NUMORC+MDI_ESTACA+MDI_SITUA",;						//Chave
			"Orcamento + Estacao + Situacao",;									//Descicao Port.
			"Orcamento + Estacao + Situacao",;									//Descicao Spa.
			"Orcamento + Estacao + Situacao",;									//Descicao Eng.
			"S",; 																//Proprietario
			"",;  																//F3
			"",;  																//NickName
			"S"}) 																//ShowPesq  

aAdd( aSIX,{"MDJ",;   															//Indice
			"1",;                 												//Ordem
			"MDJ_FILIAL+MDJ_DOC+MDJ_SERIE+MDJ_CLIENT+MDJ_LOJA",;				//Chave
			"Doc + Serie + Cliente + Loja",;									//Descicao Port.
			"Doc + Serie + Cliente + Loja",;									//Descicao Spa.
			"Doc + Serie + Cliente + Loja",;									//Descicao Eng.
			"S",; 																//Proprietario
			"",;  																//F3
			"",;  																//NickName
			"S"}) 																//ShowPesq  

aAdd( aSIX,{"MDJ",;   															//Indice
			"2",;                 												//Ordem
			"MDJ_FILIAL+MDJ_SITUA",;											//Chave
			"Situacao",;														//Descicao Port.
			"Situacao",;														//Descicao Spa.
			"Situacao",;														//Descicao Eng.
			"S",; 																//Proprietario
			"",;  																//F3
			"",;  																//NickName
			"S"}) 																//ShowPesq  
			
aAdd( aSIX,{"MDJ",;   															//Indice
			"3",;                 												//Ordem
			"MDJ_FILIAL+MDJ_NUMORC",;										//Chave
			"Orcamento",;														//Descicao Port.
			"Orcamento",;														//Descicao Spa.
			"Orcamento",;														//Descicao Eng.
			"S",; 																//Proprietario
			"",;  																//F3
			"",;  																//NickName
			"S"}) 																//ShowPesq

aAdd( aSIX,{"MDK",;   															//Indice
			"1",;                 												//Ordem
			"MDK_FILIAL+MDK_DOC+MDK_SERIE+MDK_CLIENT+MDK_LOJA",;//Chave
			"Doc + Serie + Cliente + Loja",;									//Descicao Port.
			"Doc + Serie + Cliente + Loja",;									//Descicao Spa.
			"Doc + Serie + Cliente + Loja",;									//Descicao Eng.
			"S",; 																//Proprietario
			"",;  																//F3
			"",;  																//NickName
			"S"}) 																//ShowPesq  
			                                                                 
//
// Tabela MDK
//
aAdd( aSIX, {'MDK',;														 	//INDICE
			'2'	,;																//ORDEM
			'MDK_FILIAL+MDK_NUMORC'	,;											//CHAVE
			"Doc ",;															//Descicao Port.
			"Doc ",;															//Descicao Spa.
			"Doc ",;										 					//Descicao Eng.
			"S"	,;																//PROPRI
			""	,;																//F3
			""	,;																//NICKNAME
			"S"	} ) 															//SHOWPESQ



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
			If lDelInd
				TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			Endif	
		EndIf
		IncProc("Atualizando índices...")
	EndIf
Next i

If lSix
	cTexto += "Índices atualizados  : "+cAlias+CHR(13)+CHR(10)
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

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ModAtuSX6 ³ Autor ³  Vendas e CRM    		³ Data ³09/06/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDLOJ26				                                      ³±±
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

AADD(aSx6,{	Space(FWGETTAMFILIAL),"MV_LJNCCOR","L",;
			"Gravacao da NCC do Orcamento quando salvo para",;		//"Gravacao da NCC do Orcamento quando salvo para"   //STR0030
			"",;
			"",;
			"importacao no PDV ou Finalizacao posterior no",;		//"importacao no PDV ou Finalizacao posterior no"
			"","",;
			"SigaLoja",;														//"SigaLoja"
			"","",".F.",".F.",".F.","S","S"})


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
