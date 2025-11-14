#INCLUDE "UPDLOJ31.ch"
#INCLUDE "PROTHEUS.CH"   
#INCLUDE "UPDLOJ31.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ UpdLoj17  ³Autor  ³ Vendas Cliente       ³ Data ³ 18/03/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria tabela e campos necessarios para a funcionalidade do  ³±±
±±³          ³ vale-presente no SIGALOJA                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGALOJA                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UpdLoj31()
Local cMsg 		:= ""			// Mensagem de abertura do update

cArqEmp := "SIGAMAT.emp"
__cInterNet := Nil

Private cMessage	:= ""	
Private aArqUpd		:= {}
Private aREOPEN		:= {}
Private oMainWnd

Set Delete On

cMsg += STR0068	// "Este programa tem como objetivo ajustar os dicionários de dados em função do BOPS 147220. " //"Este programa tem como objetivo ajustar os dicionários de dados em função do FNC 9812/2009."
cMsg += STR0002											// "Esta rotina deve ser processada em modo exclusivo! " //"Esta rotina deve ser processada em modo exclusivo! "
cMsg += STR0003						// "Faça um backup dos dicionários e base de dados antes do processamento!" //"Faça um backup dos dicionários e base de dados antes do processamento!"

oMainWnd 			:= MSDIALOG():Create()
oMainWnd:cName		:= "oMainWnd"             
oMainWnd:cCaption	:= STR0069		// "FNC 9812/2009"
oMainWnd:nLeft 		:= 0
oMainWnd:nTop 		:= 0
oMainWnd:nWidth 	:= 640
oMainWnd:nHeight 	:= 460
oMainWnd:lShowHint 	:= .F.
oMainWnd:lCentered 	:= .T.
oMainWnd:bInit := {|| If( Aviso( STR0005 , cMsg, { STR0006, STR0007 }, 2 ) == 2 , ;				// "Atualizador de Base", "Cancelar", "Prosseguir"    //"Atualizador de Base"###"Cancelar"###"Prosseguir"
								( Processa({|lEnd| ModProc(@lEnd)} , STR0005 ), oMainWnd:End() ), ;		// "Atualizador de Base" //"Atualizador de Base"
								( MsgAlert( STR0008 ), oMainWnd:End() ) ) }								// "Operaçao cancelada!" //"Operaçao cancelada!"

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
Local cTexto    := '' 								// Exibira o log ao final do processo
Local cFile     := "" 								// Nome do arquivo, caso o usuario deseje salvar o log das operacoes
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"	// "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0								// Contador para laco
Local nX        := 0	            				// Contador para laco
Local aRecnoSM0 := {}			
Local lOpen     := .F. 				// Retorna se conseguiu acesso exclusivo a base de dados

/********************************************************************************************
Inicia o processamento.
********************************************************************************************/
IncProc( STR0009 ) //"Verificando integridade dos dicionários..."
Conout( STR0009 ) //"Verificando integridade dos dicionários..."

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
			RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL)
			lMsFinalAuto := .F.


			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0010+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa : "

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ProcRegua(nI)
			IncProc( STR0010+SM0->M0_CODIGO+SM0->M0_NOME ) //"Empresa : "


			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0011 ) //"Inicio - Dicionario de Dados"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0011) //"Inicio - Dicionario de Dados"
			cTexto += STR0012+CHR(13)+CHR(10) //"Analisando Dicionario de Dados..."
			
			ModAtuSX1()
			ModAtuSX2()
			ModAtuSX3()

			ModAtuSIX()

			
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0013 ) //"Fim - Dicionario de Dados"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0013 ) //"Fim - Dicionario de Dados"

			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc( dtoc( Date() )+" "+Time()+" "+ STR0014 +aArqUpd[nx]) //"Inicio Atualizando Estruturas "
				Conout( dtoc( Date() )+" "+Time()+" "+ STR0014 +aArqUpd[nx]) //"Inicio Atualizando Estruturas "
				cTexto += STR0015+aArqUpd[nx]+"]"+CHR(13)+CHR(10) //"Atualizando estruturas. Aguarde... ["
				If Select(aArqUpd[nx])>0
					DbSelectArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				
				If AllTrim(aArqUpd[nx]) == "MDL"
					ChkFile( aArqUpd[nx] )
				EndIf

				X31UpdTable( aArqUpd[nx] )
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso(STR0016, STR0017 + aArqUpd[nx] + STR0018 ,{STR0019},2) //"Atencao!"###"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
					cTexto += STR0020 +aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
				EndIf
				IncProc( dtoc( Date() )+" "+Time()+" "+STR0021+aArqUpd[nx]) //"Fim Atualizando Estruturas "
				Conout( dtoc( Date() )+" "+Time()+" "+STR0021+aArqUpd[nx]) //"Fim Atualizando Estruturas "
			Next nX

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Chamar o alias de todas as tabelas alteradas para forçar a criação  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0022 ) //"Inicio - Abrindo Tabelas"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0022 ) //"Inicio - Abrindo Tabelas"
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0023 ) //"Fim - Abrindo Tabelas"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0023 ) //"Fim - Abrindo Tabelas"
			
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		   
		If lOpen
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0024  ) //"Atualização Concluída."
			Conout( dtoc( Date() )+" "+Time()+" "+STR0024 ) //"Atualização Concluída."
			
			cTexto := STR0025 +CHR(13)+CHR(10)+cTexto //"Log da Atualização "
			__cFileLog := MemoWrite(Criatrab(,.F.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0026 From 3,0 to 340,417 PIXEL //"Atualizacao Concluída."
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
Local cPerg1 := PADR("LJR131",6) 		//Grupo de perguntas
Local aHelpPor := {}					//Array com o Help do PutSx1
Local aHelpEsp := {}					//Array com o Help do PutSx1
Local aHelpIng := {}					//Array com o Help do PutSx1

Aadd(aHelpPor,STR0027) //"Digite inicio data de emissao"
Aadd(aHelpEsp,STR0027) //"Digite inicio data de emissao"
Aadd(aHelpIng,STR0027)	 //"Digite inicio data de emissao"

PutSx1(	cPerg1		,	"01"	,	STR0028	,	STR0029	,	; //"De Data"###"De Fecha"
		"From Date"	,	"mv_par01",	"D"			,	8			,	;
		0			,	0		,	"G"			,	""			,	;
		""			,	""		,	""			,	"mv_par01"	,	;
		""			,	""		,	""			,	""			,	;
		""			,	""		,	""			,	""			,	;
		""			,	""		,	""			,	""			,	;
		""		,	""		,	""		,	""			,	;
		aHelpPor,  aHelpIng	,  aHelpEsp	,	""				)

aHelpPor := {}					
aHelpEsp := {}					
aHelpIng := {}					

Aadd(aHelpPor,STR0030) //"Digite termino data de emissao"
Aadd(aHelpEsp,STR0030) //"Digite termino data de emissao"
Aadd(aHelpIng,STR0030)	 //"Digite termino data de emissao"

PutSx1(	cPerg1		,	"02"	,	STR0031	,	STR0032	,	; //"Ate Data"###"A Fecha"
		STR0033	,	"mv_par02",	"D"			,	8			,	; //"To Date"
		0			,	0		,	"G"			,	""			,	;
		""			,	""		,	""			,	"mv_par02"	,	;
		""			,	""		,	""			,	""			,	;
		""			,	""		,	""			,	""			,	;
		""			,	""		,	""			,	""			,	;
		""		,	""		,	""		,	""			,	;
		aHelpPor,  aHelpIng	,  aHelpEsp	,	""				)

aHelpPor := {}					
aHelpEsp := {}					
aHelpIng := {}					


Aadd(aHelpPor,STR0034) //"Digite o número da nota inicial"
Aadd(aHelpEsp,STR0034) //"Digite o número da nota inicial"
Aadd(aHelpIng,STR0034)	 //"Digite o número da nota inicial"

PutSx1(	cPerg1		,	"03"	,	STR0035		,	STR0035	,	; //"NF de"###"NF de"
		STR0035		,	"mv_par03",	"C"			,	9			,	; //"NF de"
		0			,	0		,	"G"			,	""			,	;
		""			,	""		,	""			,	"mv_par03"	,	;
		""			,	""		,	""			,	""			,	;
		""			,	""		,	""			,	""			,	;
		""			,	""		,	""			,	""			,	;
		""		,	""		,	""		,	""			,	;
		aHelpPor,  aHelpIng	,  aHelpEsp	,	""				)

aHelpPor := {}					
aHelpEsp := {}					
aHelpIng := {}					

Aadd(aHelpPor,STR0036) //"Digite o número da serie inicial"
Aadd(aHelpEsp,STR0036) //"Digite o número da serie inicial"
Aadd(aHelpIng,STR0036)	 //"Digite o número da serie inicial"

PutSx1(	cPerg1		,	"04"	,	STR0037	,	STR0037	,	; //"Serie de"###"Serie de"
		STR0037	,"mv_par04" ,	"C"			,	3			,	; //"Serie de"
		0			,	0		,	"G"			,	""			,	;
		""			,	""		,	""			,	"mv_par04"	,	;
		""			,	""		,	""			,	""			,	;
		""			,	""		,	""			,	""			,	;
		""			,	""		,	""			,	""			,	;
		""		,	""		,	""		,	""			,	;
		aHelpPor,  aHelpIng	,  aHelpEsp	,	""				)

aHelpPor := {}					
aHelpEsp := {}					
aHelpIng := {}					

Aadd(aHelpPor,STR0038) //"Digite o número da nota final"
Aadd(aHelpEsp,STR0038) //"Digite o número da nota final"
Aadd(aHelpIng,STR0038)	 //"Digite o número da nota final"

PutSx1(	cPerg1		,	"05"	,	STR0039	,	STR0039	,	; //"NF ate"###"NF ate"
		STR0039	,	"mv_par05",	"C"			,	9			,	; //"NF ate"
		0			,	0		,	"G"			,	""			,	;
		""			,	""		,	""			,	"mv_par05"	,	;
		""			,	""		,	""			,	""			,	;
		""			,	""		,	""			,	""			,	;
		""			,	""		,	""			,	""			,	;
		""		,	""		,	""		,	""			,	;
		aHelpPor,  aHelpIng	,  aHelpEsp	,	""				)

aHelpPor := {}					
aHelpEsp := {}					
aHelpIng := {}					

Aadd(aHelpPor,STR0040) //"Digite o número da serie final"
Aadd(aHelpEsp,STR0040) //"Digite o número da serie final"
Aadd(aHelpIng,STR0040)	 //"Digite o número da serie final"

PutSx1(	cPerg1		,	"06"	,	STR0041	,	STR0041	,	; //"Serie ate"###"Serie ate"
		STR0041	,"mv_par06" ,	"C"			,	3			,	; //"Serie ate"
		0			,	0		,	"G"			,	""			,	;
		""			,	""		,	""			,	"mv_par06"	,	;
		""			,	""		,	""			,	""			,	;
		""			,	""		,	""			,	""			,	;
		""			,	""		,	""			,	""			,	;
		""		,	""		,	""		,	""			,	;
		aHelpPor,  aHelpIng	,  aHelpEsp	,	""				)

aHelpPor := {}					
aHelpEsp := {}					
aHelpIng := {}					


//"Digite o cliente para a nota"
Aadd(aHelpPor,STR0042) //"Digite o cliente para a nota"
Aadd(aHelpEsp,STR0042) //"Digite o cliente para a nota"
Aadd(aHelpIng,STR0042)	 //"Digite o cliente para a nota"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui a pergunta ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//"Cliente    ?"
PutSx1( cPerg1  	,   "07"   	,   STR0043	,   STR0043		,	; //"Cliente    ?"###"Cliente    ?"
		STR0043	,"Mv_par07"	,	"C"		,	6			,	; //"Cliente    ?"
		0		,	0		,	"G"		,""				,	;
		"SA1"	,	""		,	""		,"Mv_par07"		,	;
		""		,	""		,	""		,	""			,	;
		""		,	""		,	""		,	""			,	;
		""		,	""		,	""		,	""			,	;
		""		,	""		,	""		,	""			,	;
		aHelpPor,  aHelpIng	,  aHelpEsp	,	""				)

aHelpPor := {}					
aHelpEsp := {}					
aHelpIng := {}					

//"Digite a loja para a nota"
Aadd(aHelpPor,STR0044) //"Digite a loja para a nota"
Aadd(aHelpEsp,STR0044) //"Digite a loja para a nota"
Aadd(aHelpIng,STR0044)	 //"Digite a loja para a nota"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui a segunda pergunta ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//"Loja       ?"
PutSx1( cPerg1  	,   "08"   	,   STR0045	,   STR0045		,	; //"Loja       ?"###"Loja       ?"
		STR0045	,"Mv_par08"	,	"C"		,	2			,	; //"Loja       ?"
		0		,	0		,	"G"		,	""			,	;
		""		,	""		,	""		,"Mv_par08"		,	;
		""		,	""		,	""		,	""			,	;
		""		,	""		,	""		,	""			,	;
		""		,	""		,	""		,	""			,	;
		""		,	""		,	""		,	""			,	;
		aHelpPor,  aHelpIng	,  aHelpEsp	,	""				)


aHelpPor := {}					
aHelpEsp := {}					
aHelpIng := {}					


Aadd(aHelpPor,STR0046) //"Gerar ou estornar NF s/Cupom."
Aadd(aHelpEsp,STR0046) //"Gerar ou estornar NF s/Cupom."
Aadd(aHelpIng,STR0046) //"Gerar ou estornar NF s/Cupom."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui a segunda pergunta ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PutSx1( cPerg1  		,   "09"   	,   STR0047	,   STR0047		,	; //"Processo"###"Processo"
		STR0047	,"Mv_par09"	,	"N"		,	1			,	; //"Processo"
		0		,	1		,	"C"		,	""			,	;
		""		,	""		,	"S"		,"Mv_par09"		,	;
		STR0048 ,	STR0048,	STR0048,	""			,	; //"Gerar"###"Gerar"###"Gerar"
		STR0049,STR0049,"Estornar",	""			,	; //"Estornar"###"Estornar"
		""		,	""		,	""		,	""			,	;
		""		,	""		,	""		,	""			,	;
		aHelpPor,  aHelpIng	,  aHelpEsp	,	""				)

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
aAdd(aSX2,{	"MDL",; 								//Chave
			cPath,;									//Path
			"MDL"+cNome,;							//Nome do Arquivo
			STR0050,;						//Nome  //"Cupom vs. Nf Cupom"
			STR0050,;						//Nome ENG //"Cupom vs. Nf Cupom"
			STR0050,;						//Nome SPA //"Cupom vs. Nf Cupom"
			0,;										//Delete
			"E",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"",;				//Unico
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
			IncProc(STR0051) //"Atualizando Dicionario de Arquivos..."
			aAdd(aArqUpd, "MDL")
		Else
			If !Empty(SX2->X2_UNICO) 
				RecLock("SX2",.F.)
				SX2->X2_UNICO := ""
				MsUnLock()
				aAdd(aArqUpd, "MDL")
			EndIf	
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
Local aCampos		:= {}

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

aAdd( aSX3,{"MDL",;											//Arquivo
			"01",;					  						//Ordem
			"MDL_FILIAL",;		   							//Campo
			"C",;				   							//Tipo
			2,;					 							//Tamanho
			0,;					 							//Decimal
			STR0052,;		  								//Titulo //"Filial"
			STR0052,;			 							//Titulo SPA //"Filial"
			STR0052,;		  								//Titulo ENG //"Filial"
			STR0052,;										//Descricao //"Filial"
			STR0052,;										//Descricao SPA //"Filial"
			STR0052,;										//Descricao ENG //"Filial"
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


aAdd( aSX3,{"MDL",;											//Arquivo
			"02",;					  						//Ordem
			"MDL_NFCUP",;		   							//Campo
			"C",;				   							//Tipo
			9,;	  				 							//Tamanho
			0,;					 							//Decimal
			STR0053,;	  								//Titulo //"NF Venda"
			STR0053,;									//Titulo SPA //"NF Venda"
			STR0053,;	  								//Titulo ENG //"NF Venda"
			STR0054 ,;							//Descricao //"Nota Fiscal s/ CF"
			STR0054,;							//Descricao SPA //"Nota Fiscal s/ CF"
			STR0054,;							//Descricao ENG //"Nota Fiscal s/ CF"
			"@!",;											//Picture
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
			"V",;											//VISUAL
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


aAdd( aSX3,{"MDL",;											//Arquivo
			"03",;					  						//Ordem
			"MDL_SERIE",;		   							//Campo
			"C",;				   							//Tipo
			3,;	  				 							//Tamanho
			0,;					 							//Decimal
			STR0055 ,;	  								//Titulo //"Serie NF"
			STR0055 ,;									//Titulo SPA //"Serie NF"
			STR0055 ,;	  								//Titulo ENG //"Serie NF"
			STR0056,;							//Descricao //"Serie da NF CF  "
			STR0056,;							//Descricao SPA //"Serie da NF CF  "
			STR0056,;							//Descricao ENG //"Serie da NF CF  "
			"@!",;											//Picture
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
			"V",;											//VISUAL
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


aAdd( aSX3,{"MDL",;											//Arquivo
			"04",;					  						//Ordem
			"MDL_CUPOM",;		   							//Campo
			"C",;				   							//Tipo
			9,;	  				 							//Tamanho
			0,;					 							//Decimal
			STR0053,;	  								//Titulo //"NF Venda"
			STR0053,;									//Titulo SPA //"NF Venda"
			STR0053,;	  								//Titulo ENG //"NF Venda"
			STR0054 ,;							//Descricao //"Nota Fiscal s/ CF"
			STR0054,;							//Descricao SPA //"Nota Fiscal s/ CF"
			STR0054,;							//Descricao ENG //"Nota Fiscal s/ CF"
			"@!",;											//Picture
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
			"V",;											//VISUAL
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


aAdd( aSX3,{"MDL",;											//Arquivo
			"05",;					  						//Ordem
			"MDL_SERCUP",;		   							//Campo
			"C",;				   							//Tipo
			3,;	  				 							//Tamanho
			0,;					 							//Decimal
			STR0055 ,;	  								//Titulo //"Serie NF"
			STR0055 ,;									//Titulo SPA //"Serie NF"
			STR0055 ,;	  								//Titulo ENG //"Serie NF"
			STR0056,;							//Descricao //"Serie da NF CF  "
			STR0056,;							//Descricao SPA //"Serie da NF CF  "
			STR0056,;							//Descricao ENG //"Serie da NF CF  "
			"@!",;											//Picture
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
			"V",;											//VISUAL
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

aAdd( aSX3,{"MDL",;											//Arquivo
			"06",;					  						//Ordem
			"MDL_F2RECN",;		   							//Campo
			"N",;				   							//Tipo
			11,;	  				 						//Tamanho
			0,;					 							//Decimal
			STR0067 ,;	  							  		//Titulo //"Recno F2"
			STR0067 ,;								  		//Titulo SPA //"Recno NF"
			STR0067 ,;	  							  		//Titulo ENG //"Recno NF"
			STR0066,;								  		//Descricao //"Recno do NF  "
			STR0066,;								  		//Descricao SPA //"Recno do NF  "
			STR0066,;										//Descricao ENG //"Recno do NF  "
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
			"V",;											//VISUAL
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

DbSelectArea("SX3")
SX3->( DbSetOrder(2) )
aCampos	:= 	{"L1_HORA" , "F2_HORA" , "F3_HORA"}
aSX3	:= {}
aAdd( aSX3, {8} )		//X3_TAMANHO

For nI := 1 to Len(aCampos)
	If SX3->( DbSeek(aCampos[nI]) )
		Aadd( aArqUpd, SX3->&(aEstrut[1]) )	//Adiciona a tabela para ser atualizado
		RecLock("SX3",.F.)
		If FieldPos( aEstrut[5] ) > 0 .AND. aSX3[1,1] <> NIL
			FieldPut(FieldPos(aEstrut[5]),aSX3[1,1])
		EndIf
		MsUnLock()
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

aAdd( aSIX,{"MDL",;   										//Indice
			"1",;                 								//Ordem
			"MDL_FILIAL+MDL_NFCUP+MDL_SERIE+MDL_CUPOM+MDL_SERCUP",; //Chave
			STR0059,;						//Descicao Port. //"NFCup+Serie+Cupom+SerieCupom"
			STR0059,;						//Descicao Spa. //"NFCup+Serie+Cupom+SerieCupom"
			STR0059,;						//Descicao Eng. //"NFCup+Serie+Cupom+SerieCupom"
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"}) 												//ShowPesq  


aAdd( aSIX,{"MDL",;   										//Indice
			"2",;                 								//Ordem
			"MDL_FILIAL+MDL_CUPOM+MDL_SERCUP+MDL_NFCUP+MDL_SERIE",; //Chave
			STR0060,;						//Descicao Port. //"Cupom+SerieCupom+NFCup+Serie"
			STR0060,;						//Descicao Spa. //"Cupom+SerieCupom+NFCup+Serie"
			STR0060,;						//Descicao Eng. //"Cupom+SerieCupom+NFCup+Serie"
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
		IncProc(STR0061) //"Atualizando índices..."
	EndIf
Next i

If lSix
	cTexto += STR0062+cAlias+CHR(13)+CHR(10) //"Índices atualizados  : "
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
	Aviso( STR0063, STR0064, { STR0065 }, 2 ) //"Atencao !"###"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"###"OK"
EndIf

Return lOpen
