#INCLUDE "PROTHEUS.CH"   
#INCLUDE "UPDLOJ49.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³UpdLoj49	 ³Autor  ³ Vendas Cliente       ³ Data ³ 31/08/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria o campo: L4_CHEQID  								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGALOJA                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UpdLoj49()
Local cMsg 		:= ""			// Mensagem de abertura do update

cArqEmp := "SIGAMAT.emp"
__cInterNet := NIL

Private cMessage	:= ""	
Private aArqUpd		:= {}
Private aREOPEN		:= {}
Private oMainWnd
Private cPaisLoc 	:= ""

Set Delete On

cMsg += STR0001			// "Este programa tem como objetivo ajustar os dicionários de dados em função do FNC 162052009. "
cMsg += STR0002			// "Esta rotina deve ser processada em modo exclusivo! "
cMsg += STR0003			// "Faça um backup dos dicionários e base de dados antes do processamento!"

oMainWnd 			:= MSDIALOG():Create()
oMainWnd:cName		:= "oMainWnd"
oMainWnd:cCaption	:= STR0004		// "FNC 162052009"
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

			cPaisLoc := AllTrim( GetMV('MV_PAISLOC', , 'BRA') )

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
			
			If cPaisLoc == "BOL"
				ModAtuSX3()
				ModAtuSX5()
				ModAtuSX6()
			ElseIf cPaisLoc == "BRA"
				ModAtuSX3()
			EndIf
			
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
Local nTamCampo	:= 6
Local cOrdem	:= ""		//Ordem para a tabela SLG - Cadastro de Estacoes
Local aSX3      := {}		//Array com os campos a incluir no SX3
Local aEstrut	:= { 	"X3_ARQUIVO",	"X3_ORDEM",		"X3_CAMPO",		"X3_TIPO"   ,;
						"X3_TAMANHO",	"X3_DECIMAL",	"X3_TITULO",	"X3_TITSPA"	,;
						"X3_TITENG" ,	"X3_DESCRIC",	"X3_DESCSPA",	"X3_DESCENG",;
						"X3_PICTURE",	"X3_VALID"  ,	"X3_USADO"  ,	"X3_RELACAO",;
						"X3_F3"     ,	"X3_NIVEL"  ,	"X3_RESERV" ,	"X3_CHECK"  ,;
						"X3_TRIGGER",	"X3_PROPRI" ,	"X3_BROWSE" ,	"X3_VISUAL" ,;
						"X3_CONTEXT",	"X3_OBRIGAT",	"X3_VLDUSER",	"X3_CBOX"   ,;
						"X3_CBOXSPA",	"X3_CBOXENG",	"X3_PICTVAR",	"X3_WHEN"   ,;
						"X3_INIBRW" ,	"X3_GRPSXG" ,	"X3_FOLDER",	"X3_PYME"	}

//
// 	CARREGA OS CAMPOS QUE SERAO CRIADOS
//

/*
	F1_MOTIVO
 	criamos o campo F1_MOTIVO no BRA, pois ha uma legislação no AM que obriga o cliente informar alguns na troca/devolucao da venda
 */
//---
// obtendo a Proxima Ordem disponivel na tabela
//---
SX3->( DbSetOrder(1) )
SX3->( DbSeek("SF2",.T.) )
SX3->( DbSkip(-1) )
If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SF1"
	cOrdem := SX3->X3_ORDEM
EndIf
	
SX3->( DbSetOrder(2) )	
If !SX3->( DbSeek("F1_MOTIVO") )

	//se for BRA, criamos o campo F1_MOTIVO com 64 caracteres, pois esse campo sera dissertativo
	If cPaisLoc == "BRA"
		nTamCampo := 64
	EndIf

	cOrdem := Soma1(cOrdem)

	Aadd(aSX3,{;
			'SF1',;
			cOrdem,;
			'F1_MOTIVO',;
			'C',;
			nTamCampo,;
			0,;
			'Motivo Devol',;
			'Motivo Devol',;
			'Motivo Devol',;
			'Motivo Devolucao  ',;
			'Motivo Devolucao  ',;
			'Motivo Devolucao  ',;
			'',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			1,;
			'þA',;
			'',;
			'',;
			'S',;
			'N',;
			'A',;
			'R',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			''} )
EndIf

If cPaisLoc <> "BRA"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Obtendo a Proxima Ordem disponivel na tabela  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SX3->(DbSetOrder(1))
	SX3->(DbSeek("SF4",.T.))
	SX3->(DbSkip(-1))
	If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SF3"
		cOrdem  := SX3->X3_ORDEM
	EndIf 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ verifica se o campo ja' existe na tabela	  |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SX3->(DbSetOrder(2))
	If !SX3->(DbSeek("F3_NIT"))
		cOrdem  := Soma1(SX3->X3_ORDEM)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualizando os campos da Tabela SF3             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		Aadd(aSX3,{;
				'SF3',;
				cOrdem,;
				'F3_NIT',;
				'C',;
				14,;
				0,;
				'NIT Terc.',;
				'NIT Terc.',;
				'NIT Terc.',;
				'NIT de terceiros',;
				'NIT de terceiros',;
				'NIT de terceiros',;
				'@R 999.999.999-9',;
				'',;
				'€€€€€€€€€€€€€€ ',;
				'',;
				'',;
				1,;
				'þA',;
				'',;
				'',;
				'S',;
				'S',;
				'A',;
				'R',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				''})
	EndIf
	
	If !SX3->(DbSeek("F3_RAZSOC"))
		cOrdem  := Soma1(SX3->X3_ORDEM)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualizando os campos da Tabela SF3             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		Aadd(aSX3,{;
				'SF3',;
				cOrdem,;
				'F3_RAZSOC',;
				'C',;
				40,;
				0,;
				'Nome Terc.',;
				'Nome Terc.',;
				'Nome Terc.',;
				'Nome de terceiros',;//---aqui
				'Nome de terceiros',;
				'Nome de terceiros',;
				'',;
				'',;
				'€€€€€€€€€€€€€€ ',;
				'',;
				'',;
				1,;
				'þA',;
				'',;
				'',;
				'S',;
				'S',;
				'A',;
				'R',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				''})
	EndIf
						
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Obtendo a Proxima Ordem disponivel na tabela  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SX3->(DbSetOrder(1))
	SX3->(DbSeek("SL4"+"Z",.T.))
	SX3->(DbSkip(-1))
	If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SL4"
		cOrdem  := Soma1(SX3->X3_ORDEM)
	EndIf 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ verifica se o campo ja' existe na tabela	  |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SX3->(DbSetOrder(2))
	If !SX3->(DbSeek("L4_BCOCART"))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualizando os campos da Tabela SL4             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		Aadd(aSX3,{;
				'SL4',;
				cOrdem,;
				'L4_BCOCART',;
				'C',;
				3,;
				0,;
				'Bco Cartao  ',;
				'Bco Cartao  ',;
				'Bco Cartao  ',;
				'Banco associado ao cartao',;
				'Banco associado ao cartao',;
				'Banco associado ao cartao',;
				'999',;
				'',;
				'€€€€€€€€€€€€€€ ',;
				'',;
				'',;
				1,;
				'þA',;
				'',;
				'',;
				'S',;
				'S',;
				'A',;
				'R',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				''})
	EndIf		                                                                           
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Obtendo a Proxima Ordem disponivel na tabela  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SX3->(DbSetOrder(1))
	SX3->(DbSeek("SF3",.T.))
	SX3->(DbSkip(-1))
	If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SF2"
		cOrdem  := SX3->X3_ORDEM
	EndIf 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ verifica se o campo ja' existe na tabela	  |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SX3->(DbSetOrder(2))
	If !SX3->(DbSeek("F2_MANUAL"))
		cOrdem := Soma1(cOrdem)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualizando os campos da Tabela SL4             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		Aadd(aSX3,{;
				'SF2',;
				cOrdem,;
				'F2_MANUAL',;
				'C',;
				1,;
				0,;
				'NF Manual   ',;
				'NF Manual   ',;
				'NF Manual   ',;
				'Nota fiscal manual',;
				'Nota fiscal manual',;
				'Nota fiscal manual',;
				'',;
				'',;
				'€€€€€€€€€€€€€€ ',;
				'',;
				'',;
				1,;
				'þA',;
				'',;
				'',;
				'S',;
				'S',;
				'A',;
				'R',;
				'',;
				'',;
				'1=Sim;2=Nao',;
				'1=Sim;2=Nao',;
				'1=Sim;2=Nao',;
				'',;
				'',;
				'',;
				'',;
				'',;
				''})
	EndIf

EndIf

//
// CRIACAO DOS CAMPOS
//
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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ModAtuSX5 ºAutor  ³Microsiga           º Data ³  13/01/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualizacao da tabela SX5                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ModAtuSX5()

Local aSX5 		:= {}
Local aEstruSX5	:= {'X5_FILIAL','X5_TABELA','X5_CHAVE','X5_DESCRI','X5_DESCSPA','X5_DESCENG'}
Local nX		:= 0
Local nY		:= 0
Local cFilSX5	:= xFilial("SX5")

AAdd(aSX5,{cFilSX5,"00","Z0","Bancos (Bolivia)","Bancos (Bolivia)","Bancos (Bolivia)"})

AAdd(aSX5,{cFilSX5,"Z0","001","Banco Mercantil Santa Cruz","Banco Mercantil Santa Cruz","Banco Mercantil Santa Cruz"})
AAdd(aSX5,{cFilSX5,"Z0","002","Banco de Credito","Banco de Credito","Banco de Credito"})
AAdd(aSX5,{cFilSX5,"Z0","003","Banco Union","Banco Union","Banco Union"})
AAdd(aSX5,{cFilSX5,"Z0","004","Banco Nacional de Bolivia","Banco Nacional de Bolivia","Banco Nacional de Bolivia"})
AAdd(aSX5,{cFilSX5,"Z0","005","Banco Bisa","Banco Bisa","Banco Bisa"})
AAdd(aSX5,{cFilSX5,"Z0","006","Banco Ganadero","Banco Ganadero","Banco Ganadero"})
AAdd(aSX5,{cFilSX5,"Z0","007","Banco Los Andes Procredit","Banco Los Andes Procredit","Banco Los Andes Procredit"})
AAdd(aSX5,{cFilSX5,"Z0","008","Banco Solidario","Banco Solidario","Banco Solidario"})
AAdd(aSX5,{cFilSX5,"Z0","009","Banco Central de Bolivia","Banco Central de Bolivia","Banco Central de Bolivia"})
AAdd(aSX5,{cFilSX5,"Z0","010","Banco Economico","Banco Economico","Banco Economico"})

DbSelectArea("SX5")
DbSetOrder(1)

For nX := 1 to Len(aSX5)
	If !SX5->(DbSeek(aSX5[nX][1]+aSX5[nX][2]+aSX5[nX][3]))
		RecLock("SX5",.T.)
		For nY := 1 to Len(aEstruSX5)
			SX5->&(aEstruSX5[nY]) := aSX5[nX][nY]
		Next nX
		MsUnLock()
	EndIf
Next nX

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

AADD(aSx6,{	Space(FWGETTAMFILIAL),"MV_LJMDORC","N",;
			STR0030,STR0030,STR0030,;	//"Moeda padrão utilizada na venda"
			"","","",;
			"","","",;
			"1","1","1","S","S"})

AADD(aSx6,{	Space(FWGETTAMFILIAL),"MV_LJCNVDA","L",;
			STR0031,STR0031,STR0031,;	//"Habilita a integração entre os módulos SIGALOJA e"
			STR0032,STR0032,STR0032,;	//"FRONTLOJA com o cenário de vendas, utilizando as"
			STR0033,STR0033,STR0033,;	//"regras de desconto, bônus e tabela de preços."
			"T","T","T","S","S"})
			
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
