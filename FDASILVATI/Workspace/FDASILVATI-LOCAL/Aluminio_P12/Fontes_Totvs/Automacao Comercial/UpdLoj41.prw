#INCLUDE "PROTHEUS.CH"   
#INCLUDE "UPDLOJ41.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ UpdLoj41  ³Autor  ³ Vendas Cliente       ³ Data ³ 18/03/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria tabela e campos necessarios para a funcionalidade do  ³±±
±±³          ³ Motivo de Desconto no Sigaloja                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGALOJA                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UpdLoj41()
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
oMainWnd:cCaption	:= STR0004		// "MOTIVO DE DESCONTO"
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
IncProc( STR0010 ) //"Verificando integridade dos dicionários..."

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
			RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL,,,'LOJ')
			RpcSetEnv(SM0->M0_CODIGO, '01',,,'LOJ')
			lMsFinalAuto := .F.


			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0011+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa : "

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ProcRegua(nI)
			IncProc( STR0011+SM0->M0_CODIGO+SM0->M0_NOME ) // "Empresa : "


			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( dtoc( Date() )+" "+Time()+" "+ STR0012) //"Inicio - Dicionario de Dados" 
			
			cTexto += STR0013 +CHR(13)+CHR(10) // "Analisando Dicionario de Dados..."
			
			ModAtuSX1() // Tabela
			ModAtuSX2() // Tabela
			ModAtuSX3() // Campo
			ModAtuSIX()	// Indice
			ModAtuSXB() // Consulta
			ModAtuSX6() // Parametros
			
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0014) // "Fim - Dicionario de Dados" 

			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc( dtoc( Date() )+" "+Time()+" "+ STR0015 +aArqUpd[nx]) // "Inicio Atualizando Estruturas "
				
				cTexto += STR0016 + " ["+aArqUpd[nx]+"]"+CHR(13)+CHR(10) //"Inicio Atualizando Estruturas "
				If Select(aArqUpd[nx])>0
					DbSelectArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso(STR0017, STR0018 + aArqUpd[nx] + STR0019 ,{STR0020},2) //"Atencao!" #"Ocorreu um erro desconhecido durante a atualizacao da tabela : " # ". Verifique a integridade do dicionario e da tabela." # "Continuar"
					cTexto += STR0021 +aArqUpd[nx] +CHR(13)+CHR(10) // "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
				EndIf
				IncProc( dtoc( Date() )+" "+Time()+" "+STR0022+aArqUpd[nx]) //"Fim Atualizando Estruturas "
			Next nX

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Chamar o alias de todas as tabelas alteradas para forçar a criação  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( dtoc( Date() )+" "+Time()+" "+ STR0023 ) // "Inicio - Abrindo Tabelas"
			IncProc( dtoc( Date() )+" "+Time()+" "+ STR0024 ) // "Fim - Abrindo Tabelas"
			
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		   
		If lOpen
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0025 ) // "Atualização Concluída." 
			
			cTexto := STR0026 +CHR(13)+CHR(10)+cTexto // "Log da Atualização "
			__cFileLog := MemoWrite(Criatrab(,.F.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0025 From 3,0 to 340,417 PIXEL //"Atualizacao Concluída." 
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
			"X2_DELET","X2_MODO","X2_MODOUN","X2_MODOEMP","X2_TTS","X2_ROTINA","X2_UNICO","X2_PYME"}

dbSelectArea("SX2")
SX2->(DbSetOrder(1))	
MsSeek("SA1") //Seleciona a tabela que eh padrao do sistema para pegar algumas informacoes
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)  

/******************************************************************************************
* Adiciona as informacoes das tabelas num array, para trabalho posterior
*******************************************************************************************/
aAdd(aSX2,{	"MDT",; 								//Chave
			cPath,;									//Path
			"MDT"+cNome,;							//Nome do Arquivo
			STR0027,;								//Nome "MOTIVO DE DESCONTO"
			STR0027,;								//Nome ENG
			STR0027,;								//Nome SPA
			0,;										//Delete
			"E",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"E",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"E",;									//Modo - (C)Compartilhado ou (E)Exclusivo			
			"",;									//TTS
			"",;									//Rotina
			"MDT_FILIAL+MDT_CODIGO",;				//Unico
			"S"})									//Pyme
		
aAdd(aSX2,{	"MDU",; 								//Chave
			cPath,;									//Path
			"MDU"+cNome,;							//Nome do Arquivo
			STR0028	,;								//Nome "MOV. MOTIVO DE DESCONTO"
			STR0028,;								//Nome ENG
			STR0028,;								//Nome SPA
			0,;										//Delete
			"E",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"E",;									//Modo - (C)Compartilhado ou (E)Exclusivo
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
		If RecLock("SX2",SX2->( !dbSeek(aSX2[i,1]) ))
			If !(aSX2[i,1]$cAlias)
				cAlias += aSX2[i,1]+"/"
			EndIf

			For j:=1 To Len(aSX2[i])
				If FieldPos(aEstrut[j]) > 0
					FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
				EndIf
			Next j
			SX2->X2_PATH := cPath
			SX2->X2_ARQUIVO := aSX2[i,1]+cNome
			SX2->(MsUnLock())
			IncProc(STR0029) // "Atualizando Dicionario de Arquivos..."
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
Local cOrdem		:= ""		//ordem de campo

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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualizando os campos da Tabela SL1             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aSX3,{"MDT",;											//Arquivo
			"01",;					  						//Ordem
			"MDT_FILIAL",;		   							//Campo
			"C",;				   							//Tipo
			FWGETTAMFILIAL,;	  				 			//Tamanho
			0,;					 							//Decimal
			STR0030,;	  									//Titulo "Filial"
			STR0030,;										//Titulo SPA
			STR0030,;	  									//Titulo ENG
			STR0030,;										//Descricao
			STR0030,;										//Descricao SPA
			STR0030,;										//Descricao ENG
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
			"S",;					 						//BROWSE
			"S",;											//VISUAL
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
			"S"})	
			

aAdd( aSX3,{"MDT",;											//Arquivo
			"02",;					  						//Ordem
			"MDT_CODIGO",;		   							//Campo
			"C",;				   							//Tipo
			3,;	  				 							//Tamanho
			0,;					 							//Decimal
			STR0031,;	  									//Titulo "Codigo"
			STR0031,;										//Titulo SPA
			STR0031,;	  									//Titulo ENG
			STR0032,;										//Descricao "Codigo do Motivo"
			STR0032,;										//Descricao SPA
			STR0032,;										//Descricao ENG
			"",;											//Picture
			"",;											//VALID
			cUsadoOpc,;						   				//USADO
			'GETSXENUM("MDT","MDT_CODIGO")',;					  						//RELACAO - default
			"",;			 								//F3
			1,;												//NIVEL
			cReservObr,;		   							//RESERV
			"",;					 						//CHECK
			"",;											//TRIGGER
			"",;					  						//PROPRI
			"S",;					 						//BROWSE
			"V",;											//VISUAL
			"",;				   							//CONTEXT
			"S",;											//OBRIGAT
			"",;											//VLDUSER
			"",;					   						//CBOX
			"",;											//CBOX SPA
			"",;											//CBOX ENG
			"",;											//PICTVAR
			"",;											//WHEN
			"",;					  						//INIBRW
			"",;											//SXG
			"",;				  							//FOLDER
			"S"})	


aAdd( aSX3,{"MDT",;											//Arquivo
			"03",;					  						//Ordem
			"MDT_DESCRICAO",;		   						//Campo
			"C",;				   							//Tipo
			30,;	  				 						//Tamanho
			0,;					 							//Decimal
			STR0033,;	  									//Titulo "Descricao"
			STR0033,;										//Titulo SPA
			STR0033,;	  									//Titulo ENG
			STR0034,;										//Descricao "Descricao do Motivo"
			STR0034,;										//Descricao SPA
			STR0034,;										//Descricao ENG
			"",;											//Picture
			"",;											//VALID
			cUsadoOpc,;						   				//USADO
			"",;					  						//RELACAO - default
			"",;			 								//F3
			1,;												//NIVEL
			cReservObr,;		   							//RESERV
			"",;					 						//CHECK
			"",;											//TRIGGER
			"",;					  						//PROPRI
			"S",;					 						//BROWSE
			"S",;											//VISUAL
			"",;				   							//CONTEXT
			"S",;											//OBRIGAT
			"",;											//VLDUSER
			"",;					   						//CBOX
			"",;											//CBOX SPA
			"",;											//CBOX ENG
			"",;											//PICTVAR
			"",;											//WHEN
			"",;					  						//INIBRW
			"",;											//SXG
			"",;				  							//FOLDER
			"S"})	


aAdd( aSX3,{"MDU",;											//Arquivo
			"01",;					  						//Ordem
			"MDU_FILIAL",;		   							//Campo
			"C",;				   							//Tipo
			FWGETTAMFILIAL,;	  				 			//Tamanho
			0,;					 							//Decimal
			STR0030,;	  									//Titulo
			STR0030,;										//Titulo SPA
			STR0030,;	  									//Titulo ENG
			STR0030,;										//Descricao
			STR0030,;										//Descricao SPA
			STR0030,;										//Descricao ENG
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
			"S",;					 						//BROWSE
			"S",;											//VISUAL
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
			"S"})


aAdd( aSX3,{"MDU",;											//Arquivo
			"02",;					  						//Ordem
			"MDU_CODIGO",;		   							//Campo
			"C",;				   							//Tipo
			3,;	  				 							//Tamanho
			0,;					 							//Decimal
			STR0031,;	  									//Titulo
			STR0031,;										//Titulo SPA
			STR0031,;	  									//Titulo ENG
			STR0032,;										//Descricao
			STR0032,;										//Descricao SPA
			STR0032,;										//Descricao ENG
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
			"S",;					 						//BROWSE
			"S",;											//VISUAL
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
			"S"})

aAdd( aSX3,{"MDU",;											//Arquivo
			"04",;					  						//Ordem
			"MDU_SERIE",;		   							//Campo
			"C",;				   							//Tipo
			3,;	  				 							//Tamanho
			0,;					 							//Decimal
			STR0035,;	  									//Titulo "Serie"
			STR0035,;										//Titulo SPA
			STR0035,;	  									//Titulo ENG
			STR0036,;										//Descricao "Serie do Doc"
			STR0036,;										//Descricao SPA
			STR0036,;										//Descricao ENG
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
			"S",;					 						//BROWSE
			"S",;											//VISUAL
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
			"S"})


aAdd( aSX3,{"MDU",;											//Arquivo
			"04",;					  						//Ordem
			"MDU_OBS",;		   								//Campo
			"C",;				   							//Tipo
			120,;	  				 						//Tamanho
			0,;					 							//Decimal
			STR0037,;	  									//Titulo "Observacao"
			STR0037,;										//Titulo SPA
			STR0037,;	  									//Titulo ENG
			STR0037,;										//Descricao
			STR0037,;										//Descricao SPA
			STR0037,;										//Descricao ENG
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
			"S",;					 						//BROWSE
			"S",;											//VISUAL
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
			"S"})


aAdd( aSX3,{"MDU",;											//Arquivo
			"05",;					  						//Ordem
			"MDU_DOC",;		   								//Campo
			"C",;				   							//Tipo
			9,;	  				 							//Tamanho
			0,;					 							//Decimal
			STR0038,;	  									//Titulo "Doccumento"
			STR0038,;										//Titulo SPA
			STR0038,;	  									//Titulo ENG
			STR0038,;										//Descricao
			STR0038,;										//Descricao SPA
			STR0038,;										//Descricao ENG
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
			"S",;					 						//BROWSE
			"S",;											//VISUAL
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
			"S"})

aAdd( aSX3,{"MDU",;											//Arquivo
			"06",;					  						//Ordem
			"MDU_DATA",;		   							//Campo
			"D",;				   							//Tipo
			8,;	  				 							//Tamanho
			0,;					 							//Decimal
			STR0039,;	  									//Titulo "Data"
			STR0039,;										//Titulo SPA
			STR0039,;	  									//Titulo ENG
			STR0040,;										//Descricao "Data do Doccumento"
			STR0040,;										//Descricao SPA
			STR0040,;										//Descricao ENG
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
			"S",;					 						//BROWSE
			"S",;											//VISUAL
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
			"S"})


aAdd( aSX3,{"MDU",;											//Arquivo
			"07",;					  						//Ordem
			"MDU_TIPO",;		   							//Campo
			"C",;				   							//Tipo
			10,;	  				 						//Tamanho
			0,;					 							//Decimal
			STR0058,;	  									//Titulo "Data"
			STR0058,;										//Titulo SPA
			STR0058,;	  									//Titulo ENG
			STR0059,;										//Descricao "Data do Doccumento"
			STR0059,;										//Descricao SPA
			STR0059,;										//Descricao ENG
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
			"S",;					 						//BROWSE
			"S",;											//VISUAL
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
			"S"})

aAdd( aSX3,{"MDU",;											//Arquivo
			"08",;					  						//Ordem
			"MDU_PRODUTO",;		   							//Campo
			"C",;				   							//Tipo
			15,;	  				 						//Tamanho
			0,;					 							//Decimal
			STR0060,;	  									//Titulo "Data"
			STR0060,;										//Titulo SPA
			STR0060,;	  									//Titulo ENG
			STR0061,;										//Descricao "Data do Doccumento"
			STR0061,;										//Descricao SPA
			STR0061,;										//Descricao ENG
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
			"S",;					 						//BROWSE
			"S",;											//VISUAL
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
			"S"})


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtendo a Proxima Ordem disponivel na tabela  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("SB1"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SB1"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 


aAdd( aSX3,{"SB1",;											//Arquivo
			cOrdem,;					  					//Ordem
			"B1_DESCONT",;		   							//Campo
			"N",;				   							//Tipo
			16,;	  				 						//Tamanho
			2,;					 							//Decimal
			STR0056,;	  									//Titulo "Desconto"
			STR0056,;										//Titulo SPA
			STR0056,;	  									//Titulo ENG
			STR0057,;										//Descricao "Desconto Porcentual" 
			STR0057,;										//Descricao SPA
			STR0057,;										//Descricao ENG
			"@E 99.99"   ,;						//Picture
			"",;											//VALID
			cUsadoOpc,;						   				//USADO
			"",;					  						//RELACAO - default
			"",;			 								//F3
			1,;												//NIVEL
			cReservOpc,;		   							//RESERV
			"",;					 						//CHECK
			"",;											//TRIGGER
			"",;					  						//PROPRI
			"S",;					 						//BROWSE
			"S",;											//VISUAL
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
			"S"})


ProcRegua(Len(aSX3))

dbSelectArea("SX3")
SX3->(DbSetOrder(2))
For nI:= 1 To Len(aSX3)
	If !Empty(aSX3[nI][1])
		If RecLock("SX3", SX3->( !dbSeek(aSX3[nI,3]) ) )
			lSX3	:= .T.

			aAdd(aArqUpd,aSX3[nI,1])
			
			For nJ:=1 To Len(aSX3[nI])
				If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] <> NIL
					FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
				EndIf
			Next nJ

			SX3->(MsUnLock())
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

aAdd( aSIX,{"MDT",;   											//Indice
			"1",;                 								//Ordem
			"MDT_FILIAL+MDT_CODIGO",;  							//Chave
			"Codigo do Motivo",;							//Descicao Port.
			"Codigo do Motivo",;							//Descicao Spa.
			"Codigo do Motivo",;							//Descicao Eng.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"}) 												//ShowPesq  

aAdd( aSIX,{"MDU",;   						  					//Indice
			"1",;                 								//Ordem
			"MDU_FILIAL+MDU_CODIGO",;			//Chave
			"Motivo",;				//Descicao Port.
			"Motivo",;				//Descicao Spa.
			"Motivo",;				//Descicao Eng.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"}) 												//ShowPesq  
			

aAdd( aSIX,{"MDU",;   						  					//Indice
			"2",;                 								//Ordem
			"MDU_FILIAL+MDU_DOC+MDU_SERIE",;					//Chave
			"Documento + Serie",;				//Descicao Port.
			"Documento + Serie",;				//Descicao Spa.
			"Documento + Serie",;				//Descicao Eng.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"}) 												//ShowPesq  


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
		
		IncProc(STR0041) //"Atualizando índices..."
	EndIf
Next i

If lSix
	cTexto += "Í" + STR0042 + ": "+cAlias+CHR(13)+CHR(10) // "Indices atualizados"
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
	Aviso( STR0017, STR0042 , { "OK" }, 2 ) //"Atencao !" #"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
EndIf

Return lOpen

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ModAtuSXB  ³Autor  ³ Vendas Cliente       ³ Data ³ 18/03/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua a manutenção da tabela SXB                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ModAtuSXB()

Local aSXB   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local cAlias := ''
Local lSXB   := .F.

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ", "XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

aAdd(aSXB,{"MDT","1","01","DB",STR0032,STR0032,STR0032,"MDT"}) //"Codigo do Motivo"
aAdd(aSXB,{"MDT","2","01","01",STR0031,STR0031,STR0031,""} )

aAdd(aSXB,{"MDT","4","01","01",STR0031,STR0031,STR0031,"MDT_CODIGO"} ) //"Codigo"
aAdd(aSXB,{"MDT","4","01","02",STR0033,STR0033,STR0033,"MDT_DESCRI"} )

aAdd(aSXB,{"MDT","5","01","","","","","MDT->MDT_CODIGO"} )
aAdd(aSXB,{"MDT","5","02","","","","","MDT->MDT_DESCRI"} )


ProcRegua(Len(aSXB))

dbSelectArea("SXB")
dbSetOrder(1)
For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][1])
		If !dbSeek(Padr(aSXB[i,1], Len(SXB->XB_ALIAS))+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])	
			lSXB := .T.
			If !(aSXB[i,1]$cAlias)
				cAlias += aSXB[i,1]+"/"
			EndIf

			RecLock("SXB",.T.)
	   
			For j:=1 To Len(aSXB[i])		
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
				EndIf
			Next j
	  
			dbCommit()        
			MsUnLock()
			IncProc(STR0046) //"Atualizando Consultas Padroes..."
		EndIf
	EndIf
Next i

If lSXB
	cTexto := STR0047 +cAlias+CRLF //"Consultas Padroes Atualizadas : "
EndIf

Return cTexto




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ModAtuSX1  ³Autor  ³ Vendas Cliente       ³ Data ³ 18/03/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua a manutenção da tabela SX1                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ModAtuSX1()
Local aHelpP	:= Array(3)	// Textos de help de pergunta em Portugues
Local aHelpE	:= Array(3)	// Textos de help de pergunta em Ingles
Local aHelpS	:= Array(3)	// Textos de help de pergunta em Espanhol

aHelpP[1] := STR0048                              		//"Filial de:"
aHelpP[2] := "                                        "
aHelpP[3] := "                                        "                                        

aHelpE[1] := STR0048
aHelpE[2] := "                                        "
aHelpE[3] := "                                        "

aHelpS[1] := STR0048
aHelpS[2] := "                                        "
aHelpS[3] := "                                        "

PutSX1( "LOJR7000","01","Filial de:","Filial de:","Filial de:","MV_CH01","C",02,0,0,"G"," "," "," "," ","mv_par01"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS )

aHelpP[1] := STR0049									//	"Filial ate:"
aHelpP[2] := "                                        "
aHelpP[3] := "                                        "                                        

aHelpE[1] := STR0049									//	"Filial ate:"
aHelpE[2] := "                                        "
aHelpE[3] := "                                        "

aHelpS[1] := STR0049									//	"Filial ate:"
aHelpS[2] := "                                        "
aHelpS[3] := "                                        "

PutSX1( "LOJR7000","02",STR0049,STR0049,STR0049,"MV_CH02","C",02,0,0,"G"," "," "," "," ","mv_par02"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS )




aHelpP[1] := STR0050 //"In. Data de Lancamento da Venda         "
aHelpP[2] := "                                        "
aHelpP[3] := "                                        "

aHelpE[1] := STR0050 //"In. Data de Lancamento da Venda         "
aHelpE[2] := "                                        "
aHelpE[3] := "                                        "

aHelpS[1] := STR0050 //"In. Data de Lancamento da Venda         "
aHelpS[2] := "                                        "
aHelpS[3] := "                                        "

PutSX1( "LOJR7000","03",STR0054,STR0054,STR0054,"MV_CH03","D",10,0,0,"G"," "," "," "," ","mv_par03"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS ) //"Lanc. de"


aHelpP[1] := STR0051		//"Fim Data de Lancamento da Venda             "
aHelpP[2] := "                                        "
aHelpP[3] := "                                        "

aHelpE[1] := STR0051		//"Fim Data de Lancamento da Venda             "
aHelpE[2] := "                                        "
aHelpE[3] := "                                        "

aHelpS[1] := STR0051		//"Fim Data de Lancamento da Venda             "
aHelpS[2] := "                                        "
aHelpS[3] := "                                        "

PutSX1( "LOJR7000","04",STR0055,STR0055,STR0055,"MV_CH04","D",10,0,0,"G"," "," "," "," ","mv_par04"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS ) // "Lanc. até:"


aHelpP[1] := STR0052	//"Codigo do Motivo de:                    "
aHelpP[2] := "                                        "
aHelpP[3] := "                                        "

aHelpS[1] := STR0052	//"Codigo do Motivo de:                    "
aHelpS[2] := "                                        "
aHelpS[3] := "                                        "

aHelpE[1] := STR0052	//"Codigo do Motivo de:                    "
aHelpE[2] := "                                        "
aHelpE[3] := "                                        "

PutSX1( "LOJR7000","05",STR0052,STR0052,STR0052,"MV_CH05","C",3,0,0,"G"," "," "," "," ","mv_par05"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS )


aHelpP[1] := STR0053	//"Codigo do Motivo ate:                    "
aHelpP[2] := "                                        "
aHelpP[3] := "                                        "

aHelpS[1] := STR0053	//"Codigo do Motivo ate:                    "
aHelpS[2] := "                                        "
aHelpS[3] := "                                        "

aHelpE[1] := STR0053	//"Codigo do Motivo ate:                    "
aHelpE[2] := "                                        "
aHelpE[3] := "                                        "

PutSX1( "LOJR7000","06",STR0053,STR0053,STR0053,"MV_CH06","C",3,0,0,"G"," "," "," "," ","mv_par06"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS )


Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AtuSX6    ³Autor  ³ Vendas Cliente       ³ Data ³ 10/12/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza Parametros SX6                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ModAtuSX6()
Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''
Local cEOL	 := CHR(13)+CHR(10)

aEstrut:= { "X6_FIL"	,"X6_VAR"		,"X6_TIPO"		,"X6_DESCRIC","X6_DSCSPA"	,"X6_DSCENG"	,"X6_DESC1"		,"X6_DSCSPA1","X6_DSCENG1",;
			"X6_DESC2"	,"X6_DSCSPA2"	,"X6_DSCENG2"	,"X6_CONTEUD","X6_CONTSPA"	,"X6_CONTENG"	,"X6_PROPRI"	,"X6_PYME"}

AADD(aSx6,{'  ','MV_LJUSAMD','L',Substr(STR0063,1,39),'','',Substr(STR0063,40,39),'','','','','','.T.','.T.','.T.','S','S'})//"Determina se está habilitado o uso de motivo de desconto"

ProcRegua(Len(aSX6))

dbSelectArea("SX6")
SX6->(dbSetOrder(1))
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		If !dbSeek(aSX6[i,1]+aSX6[i,2])
			lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
			IncProc(STR0044) //"Atualizando Parametros..."
		EndIf
	EndIf
Next i

If lSX6
	cTexto := STR0045 +cAlias+cEOL//'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '
EndIf

Return cTexto