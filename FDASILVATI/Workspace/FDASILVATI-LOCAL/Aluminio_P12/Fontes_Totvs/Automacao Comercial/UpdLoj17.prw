#INCLUDE "PROTHEUS.CH"   
#INCLUDE "UPDLOJ17.CH"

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
User Function UpdLoj17()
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
			
			ModAtuSX1()
			ModAtuSX2()
			ModAtuSX3()
			ModAtuSX5()
			ModAtuSX6()
			ModAtuSIX()
			ModAtuSXB()
			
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

aHelpP[1] := "Informe o primeiro vale presente a ser  "
aHelpP[2] := "gerado.                                 "
aHelpP[3] := "                                        "

aHelpE[1] := "Informe o primeiro vale presente a ser  "
aHelpE[2] := "gerado.                                 "
aHelpE[3] := "                                        "

aHelpS[1] := "Informe o primeiro vale presente a ser  "
aHelpS[2] := "gerado.                                 "
aHelpS[3] := "                                        "

PutSX1( "LJA830","01","Vale Inicial","Vale Inicial","Vale Inicial","MV_CH1","C",15,0,0,"G"," "," "," "," ","mv_par01"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS )


aHelpP[1] := "Informe o último vale presente a ser    "
aHelpP[2] := "gerado.                                 "
aHelpP[3] := "                                        "

aHelpE[1] := "Informe o último vale presente a ser    "
aHelpE[2] := "gerado.                                 "
aHelpE[3] := "                                        "

aHelpS[1] := "Informe o último vale presente a ser    "
aHelpS[2] := "gerado.                                 "
aHelpS[3] := "                                        "

PutSX1( "LJA830","02","Vale Final","Vale Final","Vale Final","MV_CH2","C",15,0,0,"G"," "," "," "," ","mv_par02"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS )


aHelpP[1] := "Informe o produto associado ao vales    "
aHelpP[2] := "presentes que deseja gerar.             "
aHelpP[3] := "                                        "

aHelpE[1] := "Informe o produto associado ao vales    "
aHelpE[2] := "presentes que deseja gerar.             "
aHelpE[3] := "                                        "

aHelpS[1] := "Informe o produto associado ao vales    "
aHelpS[2] := "presentes que deseja gerar.             "
aHelpS[3] := "                                        "

PutSX1( "LJA830","03","Produto","Produto","Produto","MV_CH3","C",15,0,0,"G","Lj830VlPro()","SB1"," "," ","mv_par03"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS )


aHelpP[1] := "Informe o valor de face dos vales       "
aHelpP[2] := "presentes que deseja gerar.             "
aHelpP[3] := "                                        "

aHelpE[1] := "Informe o valor de face dos vales       "
aHelpE[2] := "presentes que deseja gerar.             "
aHelpE[3] := "                                        "

aHelpS[1] := "Informe o valor de face dos vales       "
aHelpS[2] := "presentes que deseja gerar.             "
aHelpS[3] := "                                        "

PutSX1( "LJA830","04","Valor","Valor","Valor","MV_CH4","N",10,2,0,"G","Lj830VlVal(MV_PAR03, MV_PAR04)"," "," "," ","mv_par04"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS )


aHelpP[1] := "Informe a loja detentora dos vales      "
aHelpP[2] := "presentes que deseja gerar.             "
aHelpP[3] := "                                        "

aHelpE[1] := "Informe a loja detentora dos vales      "
aHelpE[2] := "presentes que deseja gerar.             "
aHelpE[3] := "                                        "

aHelpS[1] := "Informe a loja detentora dos vales      "
aHelpS[2] := "presentes que deseja gerar.             "
aHelpS[3] := "                                        "

PutSX1( "LJA830","05","Loja","Loja","Loja","MV_CH5","C",6,0,0,"G"," ","SLJ"," "," ","mv_par05"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS )


aHelpP[1] := "Informe a data de início da vigência    "
aHelpP[2] := "dos vales presentes que deseja gerar.   "
aHelpP[3] := "                                        "

aHelpE[1] := "Informe a data de início da vigência    "
aHelpE[2] := "dos vales presentes que deseja gerar.   "
aHelpE[3] := "                                        "

aHelpS[1] := "Informe a data de início da vigência    "
aHelpS[2] := "dos vales presentes que deseja gerar.   "
aHelpS[3] := "                                        "

PutSX1( "LJA830","06","Início Vig.","Início Vig.","Início Vig.","MV_CH6","D",8,0,0,"G"," "," "," "," ","mv_par06"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS )


aHelpP[1] := "Informe a data de termino da vigência   "
aHelpP[2] := "dos vales presentes que deseja gerar.   "
aHelpP[3] := "                                        "

aHelpE[1] := "Informe a data de termino da vigência   "
aHelpE[2] := "dos vales presentes que deseja gerar.   "
aHelpE[3] := "                                        "

aHelpS[1] := "Informe a data de termino da vigência   "
aHelpS[2] := "dos vales presentes que deseja gerar.   "
aHelpS[3] := "                                        "

PutSX1( "LJA830","07","Termino Vig.","Termino Vig.","Termino Vig.","MV_CH7","D",8,0,0,"G"," "," "," "," ","mv_par07"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS )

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
aAdd(aSX2,{	"MDD",; 								//Chave
			cPath,;									//Path
			"MDD"+cNome,;							//Nome do Arquivo
			"Vales Presentes",;						//Nome 
			"Vales Presentes",;						//Nome ENG
			"Vales Presentes",;						//Nome SPA
			0,;										//Delete
			"C",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"MDD_FILIAL+MDD_CODIGO",;				//Unico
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualizando os campos da Tabela SL1             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aAdd( aSX3,{"MDD",;											//Arquivo
			"01",;					  						//Ordem
			"MDD_FILIAL",;		   							//Campo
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

aAdd( aSX3,{"MDD",;											//Arquivo
			"02",;					  						//Ordem
			"MDD_CODIGO",;		   							//Campo
			"C",;				   							//Tipo
			15,;				 							//Tamanho
			0,;					 							//Decimal
			"Codigo Vale",;	  								//Titulo
			"Codigo Vale",;		 							//Titulo SPA
			"Codigo Vale",;	  								//Titulo ENG
			"Codigo do Vale Presente",;						//Descricao
			"Codigo do Vale Presente",;						//Descricao SPA
			"Codigo do Vale Presente",;						//Descricao ENG
			"",;											//Picture
			"ExistChav('MDD', M->MDD_CODIGO)",;				//VALID                  
			cUsadoKey,;						   				//USADO
			"",;					  						//RELACAO - default
			"",;			 								//F3
			1,;												//NIVEL
			cReservKey,;		   							//RESERV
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
			"Inclui",;										//WHEN
			"",;					  						//INIBRW
			"",;											//SXG
			"",;				  							//FOLDER
			"S"})											//PYME


aAdd( aSX3,{"MDD",;											//Arquivo
			"03",;					  						//Ordem
			"MDD_PROD",;		   							//Campo
			"C",;				   							//Tipo
			15,;				 							//Tamanho
			0,;					 							//Decimal
			"Produto",;		  								//Titulo
			"Produto",;			 							//Titulo SPA
			"Produto",;		  								//Titulo ENG
			"Codigo do Produto",;							//Descricao
			"Codigo do Produto",;							//Descricao SPA
			"Codigo do Produto",;							//Descricao ENG
			"@!",;											//Picture
			"Lj830VlPro()",;								//VALID                  
			cUsadoObr,;						   				//USADO
			"",;					  						//RELACAO - default
			"SB1",;			 								//F3
			1,;												//NIVEL
			cReservObr,;		   							//RESERV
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


aAdd( aSX3,{"MDD",;											//Arquivo
			"04",;					  						//Ordem
			"MDD_LOJA",;		   							//Campo
			"C",;				   							//Tipo
			6,;					 							//Tamanho
			0,;					 							//Decimal
			"Loja",;		  								//Titulo
			"Loja",;			 							//Titulo SPA
			"Loja",;		  								//Titulo ENG
			"Loja do Vale Presente",;						//Descricao
			"Loja do Vale Presente",;						//Descricao SPA
			"Loja do Vale Presente",;						//Descricao ENG
			"",;											//Picture
			"ExistCpo('SLJ', M->MDD_LOJA)",;				//VALID                  
			cUsadoObr,;						   				//USADO
			"",;					  						//RELACAO - default
			"SLJ",;			 								//F3
			1,;												//NIVEL
			cReservObr,;		   							//RESERV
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


aAdd( aSX3,{"MDD",;											//Arquivo
			"05",;					  						//Ordem
			"MDD_VALOR",;		   							//Campo
			"N",;				   							//Tipo
			10,;					 						//Tamanho
			2,;					 							//Decimal
			"Valor",;		  								//Titulo
			"Valor",;			 							//Titulo SPA
			"Valor",;		  								//Titulo ENG
			"Valor do Vale Presente",;						//Descricao
			"Valor do Vale Presente",;						//Descricao SPA
			"Valor do Vale Presente",;						//Descricao ENG
			"@E 999,999.99",;								//Picture
			"Lj830VlVal(M->MDD_PROD, M->MDD_VALOR)",;		//VALID
			cUsadoObr,;						   				//USADO
			"",;					  						//RELACAO - default
			"",;			 								//F3
			1,;												//NIVEL
			cReservObr,;		   							//RESERV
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
			"M->MDD_STATUS == '1'",;						//WHEN
			"",;					  						//INIBRW
			"",;											//SXG
			"",;				  							//FOLDER
			"S"})											//PYME


aAdd( aSX3,{"MDD",;											//Arquivo
			"06",;					  						//Ordem
			"MDD_STATUS",;		   							//Campo
			"C",;				   							//Tipo
			1,;					 							//Tamanho
			0,;					 							//Decimal
			"Status",;		  								//Titulo
			"Status",;			 							//Titulo SPA
			"Status",;		  								//Titulo ENG
			"Status do Vale Presente",;						//Descricao
			"Status do Vale Presente",;						//Descricao SPA
			"Status do Vale Presente",;						//Descricao ENG
			"",;											//Picture
			"Pertence('1234')",;							//VALID                  
			cUsadoObr,;						   				//USADO
			"'1'",;					  						//RELACAO - default
			"",;			 								//F3
			1,;												//NIVEL
			cReservObr,;		   							//RESERV
			"",;					 						//CHECK
			"",;											//TRIGGER
			"",;					  						//PROPRI
			"",;					 						//BROWSE
			"V",;											//VISUAL
			"",;				   							//CONTEXT
			"",;											//OBRIGAT
			"",;											//VLDUSER
			"1=Ativo;2=Vendido;3=Recebido;4=Inativo",;		//CBOX
			"1=Ativo;2=Vendido;3=Recebido;4=Inativo",;		//CBOX SPA
			"1=Ativo;2=Vendido;3=Recebido;4=Inativo",;		//CBOX ENG
			"",;											//PICTVAR
			"",;											//WHEN
			"",;					  						//INIBRW
			"",;											//SXG
			"",;				  							//FOLDER
			"S"})											//PYME


aAdd( aSX3,{"MDD",;											//Arquivo
			"07",;					  						//Ordem
			"MDD_USUCAD",;		   							//Campo
			"C",;				   							//Tipo
			25,;				 							//Tamanho
			0,;					 							//Decimal
			"User Cad",;	  								//Titulo
			"User Cad",;		 							//Titulo SPA
			"User Cad",;	  								//Titulo ENG
			"Usuario Responsavel",;							//Descricao
			"Usuario Responsavel",;							//Descricao SPA
			"Usuario Responsavel",;							//Descricao ENG
			"",;											//Picture
			"",;											//VALID                  
			cUsadoOpc,;						   				//USADO
			"cUserName",;			  						//RELACAO - default
			"",;			 								//F3
			1,;												//NIVEL
			cReservOpc,;		   							//RESERV
			"",;					 						//CHECK
			"",;											//TRIGGER
			"",;					  						//PROPRI
			"",;					 						//BROWSE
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


aAdd( aSX3,{"MDD",;											//Arquivo
			"08",;					  						//Ordem
			"MDD_DTINI",;		   							//Campo
			"D",;				   							//Tipo
			8,;	  				 							//Tamanho
			0,;					 							//Decimal
			"Inicio Vig",;	  								//Titulo
			"Inicio Vig",;		 							//Titulo SPA
			"Inicio Vig",;	  								//Titulo ENG
			"Inicio da vigencia",;							//Descricao
			"Inicio da vigencia",;							//Descricao SPA
			"Inicio da vigencia",;							//Descricao ENG
			"",;											//Picture
			"Vazio() .OR. Empty(M->MDD_DTFIM) .OR. M->MDD_DTINI <= M->MDD_DTFIM",;	//VALID
			cUsadoObr,;						   				//USADO
			"",;					  						//RELACAO - default
			"",;			 								//F3
			1,;												//NIVEL
			cReservObr,;		   							//RESERV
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


aAdd( aSX3,{"MDD",;											//Arquivo
			"09",;					  						//Ordem
			"MDD_DTFIM",;		   							//Campo
			"D",;				   							//Tipo
			8,;	  				 							//Tamanho
			0,;					 							//Decimal
			"Fim Vig",;	  									//Titulo
			"Fim Vig",;		 								//Titulo SPA
			"Fim Vig",;	  									//Titulo ENG
			"Fim da vigencia",;								//Descricao
			"Fim da vigencia",;								//Descricao SPA
			"Fim da vigencia",;								//Descricao ENG
			"",;											//Picture
			"Vazio() .OR. Empty(M->MDD_DTINI) .OR. M->MDD_DTINI <= M->MDD_DTFIM",;	//VALID
			cUsadoObr,;						   				//USADO
			"",;					  						//RELACAO - default
			"",;			 								//F3
			1,;												//NIVEL
			cReservObr,;		   							//RESERV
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


aAdd( aSX3,{"MDD",;											//Arquivo
			"10",;					  						//Ordem
			"MDD_VEND",;		   							//Campo
			"C",;				   							//Tipo
			6,;	  				 							//Tamanho
			0,;					 							//Decimal
			"Vendedor",;	  								//Titulo
			"Vendedor",;									//Titulo SPA
			"Vendedor",;	  								//Titulo ENG
			"Codigo do Vendedor",;							//Descricao
			"Codigo do Vendedor",;							//Descricao SPA
			"Codigo do Vendedor",;							//Descricao ENG
			"",;											//Picture
			"",;											//VALID
			cUsadoOpc,;						   				//USADO
			"",;					  						//RELACAO - default
			"SA3",;			 								//F3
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


aAdd( aSX3,{"MDD",;											//Arquivo
			"11",;					  						//Ordem
			"MDD_DOCV",;		   							//Campo
			"C",;				   							//Tipo
			9,;	  				 							//Tamanho
			0,;					 							//Decimal
			"Doc Venda",;	  								//Titulo
			"Doc Venda",;									//Titulo SPA
			"Doc Venda",;	  								//Titulo ENG
			"Documendo de Venda",;							//Descricao
			"Documento de Venda",;							//Descricao SPA
			"Documento de Venda",;							//Descricao ENG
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
			
aAdd( aSX3,{"MDD",;											//Arquivo
			"12",;					  						//Ordem
			"MDD_ESTV",;		   							//Campo
			"C",;				   							//Tipo
			3,;	  				 							//Tamanho
			0,;					 							//Decimal
			"Est Venda",;	  								//Titulo
			"Est Venda",;									//Titulo SPA
			"Est Venda",;	  								//Titulo ENG
			"Estacao da Venda",;							//Descricao
			"Estacao da Venda",;							//Descricao SPA
			"Estacao da Venda",;							//Descricao ENG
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


aAdd( aSX3,{"MDD",;											//Arquivo
			"13",;					  						//Ordem
			"MDD_PDVV",;		   							//Campo
			"C",;				   							//Tipo
			10,;	  				 						//Tamanho
			0,;					 							//Decimal
			"PDV Venda",;	  								//Titulo
			"PDV Venda",;									//Titulo SPA
			"PDV Venda",;	  								//Titulo ENG
			"PDV da Venda",;								//Descricao
			"PDV da Venda",;								//Descricao SPA
			"PDV da Venda",;								//Descricao ENG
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


aAdd( aSX3,{"MDD",;											//Arquivo
			"14",;					  						//Ordem
			"MDD_DATAV",;		   							//Campo
			"D",;				   							//Tipo
			8,;	  				 							//Tamanho
			0,;					 							//Decimal
			"Data Venda",;	  								//Titulo
			"Data Venda",;									//Titulo SPA
			"Data Venda",;	  								//Titulo ENG
			"Data da Venda",;								//Descricao
			"Data da Venda",;								//Descricao SPA
			"Data da Venda",;								//Descricao ENG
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


aAdd( aSX3,{"MDD",;											//Arquivo
			"15",;					  						//Ordem
			"MDD_HORAV",;		   							//Campo
			"C",;				   							//Tipo
			5,;	  				 							//Tamanho
			0,;					 							//Decimal
			"Hora Venda",;	  								//Titulo
			"Hora Venda",;									//Titulo SPA
			"Hora Venda",;	  								//Titulo ENG
			"Hora da Venda",;								//Descricao
			"Hora da Venda",;								//Descricao SPA
			"Hora da Venda",;								//Descricao ENG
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


aAdd( aSX3,{"MDD",;											//Arquivo
			"16",;					  						//Ordem
			"MDD_CLIV",;		   							//Campo
			"C",;				   							//Tipo
			6,;	  				 							//Tamanho
			0,;					 							//Decimal
			"Cliente Venda",;  								//Titulo
			"Cliente Venda",;								//Titulo SPA
			"Cliente Venda",;  								//Titulo ENG
			"Cliente da Venda",;							//Descricao
			"Cliente da Venda",;							//Descricao SPA
			"Cliente da Venda",;							//Descricao ENG
			"",;											//Picture
			"",;											//VALID
			cUsadoOpc,;						   				//USADO
			"",;					  						//RELACAO - default
			"SA1",;			 								//F3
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


aAdd( aSX3,{"MDD",;											//Arquivo
			"17",;					  						//Ordem
			"MDD_LJCLIV",;		   							//Campo
			"C",;				   							//Tipo
			2,;	  				 							//Tamanho
			0,;					 							//Decimal
			"Lj Cliente Vd",;  								//Titulo
			"Lj Cliente Vd",;								//Titulo SPA
			"Lj Cliente Vd",;  								//Titulo ENG
			"Loja Cliente da Venda",;						//Descricao
			"Loja Cliente da Venda",;						//Descricao SPA
			"Loja Cliente da Venda",;						//Descricao ENG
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


aAdd( aSX3,{"MDD",;											//Arquivo
			"18",;					  						//Ordem
			"MDD_CAIXA",;		   							//Campo
			"C",;				   							//Tipo
			3,;	  				 							//Tamanho
			0,;					 							//Decimal
			"Caixa",;		  								//Titulo
			"Caixa",;										//Titulo SPA
			"Caixa",;  										//Titulo ENG
			"Caixa do Recebimento",;						//Descricao
			"Caixa do Recebimento",;						//Descricao SPA
			"Caixa do Recebimento",;						//Descricao ENG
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


aAdd( aSX3,{"MDD",;											//Arquivo
			"19",;					  						//Ordem
			"MDD_LOJAR",;		   							//Campo
			"C",;				   							//Tipo
			6,;	  				 							//Tamanho
			0,;					 							//Decimal
			"Loja Rcto",;	  								//Titulo
			"Loja Rcto",;									//Titulo SPA
			"Loja Rcto",;									//Titulo ENG
			"Loja do Recebimento",;							//Descricao
			"Loja do Recebimento",;							//Descricao SPA
			"Loja do Recebimento",;							//Descricao ENG
			"",;											//Picture
			"",;											//VALID
			cUsadoOpc,;						   				//USADO
			"",;					  						//RELACAO - default
			"SLJ",;			 								//F3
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

aAdd( aSX3,{"MDD",;											//Arquivo
			"20",;					  						//Ordem
			"MDD_DOCR",;		   							//Campo
			"C",;				   							//Tipo
			9,;	  				 							//Tamanho
			0,;					 							//Decimal
			"Doc Rcto",;	  								//Titulo
			"Doc Rcto",;									//Titulo SPA
			"Doc Rcto",;	  								//Titulo ENG
			"Documento de Rcto",;							//Descricao
			"Documento de Rcto",;							//Descricao SPA
			"Documento de Rcto",;							//Descricao ENG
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

aAdd( aSX3,{"MDD",;											//Arquivo
			"21",;					  						//Ordem
			"MDD_ESTR",;		   							//Campo
			"C",;				   							//Tipo
			3,;	  				 							//Tamanho
			0,;					 							//Decimal
			"Est Rcto",;	  								//Titulo
			"Est Rcto",;									//Titulo SPA
			"Est Rcto",;	  								//Titulo ENG
			"Estacao do Recebimento",;						//Descricao
			"Estacao do Recebimento",;						//Descricao SPA
			"Estacao do Recebimento",;						//Descricao ENG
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


aAdd( aSX3,{"MDD",;											//Arquivo
			"22",;					  						//Ordem
			"MDD_PDVR",;		   							//Campo
			"C",;				   							//Tipo
			10,;	  			 							//Tamanho
			0,;					 							//Decimal
			"PDV Rcto",;	  								//Titulo
			"PDV Rcto",;									//Titulo SPA
			"PDV Rcto",;	  								//Titulo ENG
			"PDV do Recebimento",;							//Descricao
			"PDV do Recebimento",;							//Descricao SPA
			"PDV do Recebimento",;							//Descricao ENG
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


aAdd( aSX3,{"MDD",;											//Arquivo
			"23",;					  						//Ordem
			"MDD_DATAR",;		   							//Campo
			"D",;				   							//Tipo
			8,;	  				 							//Tamanho
			0,;					 							//Decimal
			"Data Rcto",;	  								//Titulo
			"Data Rcto",;									//Titulo SPA
			"Data Rcto",;	  								//Titulo ENG
			"Data do Recebimento",;							//Descricao
			"Data do Recebimento",;							//Descricao SPA
			"Data do Recebimento",;							//Descricao ENG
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


aAdd( aSX3,{"MDD",;											//Arquivo
			"24",;					  						//Ordem
			"MDD_HORAR",;		   							//Campo
			"C",;				   							//Tipo
			5,;	  				 							//Tamanho
			0,;					 							//Decimal
			"Hora Rcto",;	  								//Titulo
			"Hora Rcto",;									//Titulo SPA
			"Hora Rcto",;	  								//Titulo ENG
			"Hora do Rcto",;								//Descricao
			"Hora do Rcto",;								//Descricao SPA
			"Hora do Rcto",;								//Descricao ENG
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


aAdd( aSX3,{"MDD",;											//Arquivo
			"25",;					  						//Ordem
			"MDD_CLIR",;		   							//Campo
			"C",;				   							//Tipo
			6,;	  				 							//Tamanho
			0,;					 							//Decimal
			"Cliente Rcto",;  								//Titulo
			"Cliente Rcto",;								//Titulo SPA
			"Cliente Rcto",;  								//Titulo ENG
			"Cliente do Recebimento",;						//Descricao
			"Cliente do Recebimento",;						//Descricao SPA
			"Cliente do Recebimento",;						//Descricao ENG
			"",;											//Picture
			"",;											//VALID
			cUsadoOpc,;						   				//USADO
			"",;					  						//RELACAO - default
			"SA1",;			 								//F3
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


aAdd( aSX3,{"MDD",;											//Arquivo
			"26",;					  						//Ordem
			"MDD_LJCLIR",;		   							//Campo
			"C",;				   							//Tipo
			2,;	  				 							//Tamanho
			0,;					 							//Decimal
			"Lj Cliente Rc",;  								//Titulo
			"Lj Cliente Rc",;								//Titulo SPA
			"Lj Cliente Rc",;  								//Titulo ENG
			"Loja Cliente do Recebimento",;					//Descricao
			"Loja Cliente do Recebimento",;					//Descricao SPA
			"Loja Cliente do Recebimento",;					//Descricao ENG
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


aAdd( aSX3,{"MDD",;											//Arquivo
			"27",;					  						//Ordem
			"MDD_USUINA",;		   							//Campo
			"C",;				   							//Tipo
			25,;				 							//Tamanho
			0,;					 							//Decimal
			"User Inat",;								//Titulo
			"User Inat",;								//Titulo SPA
			"User Inat",;								//Titulo ENG
			"Usuario Inativacao",;							//Descricao
			"Usuario Inativacao",;							//Descricao SPA
			"Usuario Inativacao",;							//Descricao ENG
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


aAdd( aSX3,{"MDD",;											//Arquivo
			"28",;					  						//Ordem
			"MDD_SUPINA",;		   							//Campo
			"C",;				   							//Tipo
			25,;				 							//Tamanho
			0,;					 							//Decimal
			"Sup Inativ",;								//Titulo
			"Sup Inativ",;								//Titulo SPA
			"Sup Inativ",; 								//Titulo ENG
			"Superior Inativacao",;							//Descricao
			"Superior Inativacao",;							//Descricao SPA
			"Superior Inativacao",;							//Descricao ENG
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


aAdd( aSX3,{"MDD",;											//Arquivo
			"29",;					  						//Ordem
			"MDD_MOTINA",;			   							//Campo
			"M",;				   							//Tipo
			80,;				 							//Tamanho
			0,;					 							//Decimal
			"Motivo Inaiv",;								//Titulo
			"Motivo Inaiv",;								//Titulo SPA
			"Motivo Inaiv",; 								//Titulo ENG
			"Motivo Inativacao",;							//Descricao
			"Motivo Inativacao",;							//Descricao SPA
			"Motivo Inativacao",;							//Descricao ENG
			"",;											//Picture
			"",;											//VALID                  
			cUsadoOpc,;						   				//USADO
			"If(Inclui,'',MSMM(MDD->MDD_MEMO1))",;			//RELACAO - default
			"",;			 								//F3
			1,;												//NIVEL
			cReservOpc,;		   							//RESERV
			"",;					 						//CHECK
			"",;											//TRIGGER
			"",;					  						//PROPRI
			"",;					 						//BROWSE
			"V",;											//VISUAL
			"V",;				   							//CONTEXT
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

aAdd( aSX3,{"MDD",;											//Arquivo
			"30",;					  						//Ordem
			"MDD_MEMO1",;		   							//Campo
			"C",;				   							//Tipo
			6,;					 							//Tamanho
			0,;					 							//Decimal
			"Motivo Inaiv",;								//Titulo
			"Motivo Inaiv",;								//Titulo SPA
			"Motivo Inaiv",; 								//Titulo ENG
			"Motivo Inativacao",;							//Descricao
			"Motivo Inativacao",;							//Descricao SPA
			"Motivo Inativacao",;							//Descricao ENG
			"",;											//Picture
			"",;											//VALID                  
			cUsadoNao,;						   				//USADO
			"",;											//RELACAO - default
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
			

aAdd( aSX3,{"MDD",;											//Arquivo
			"31",;					  						//Ordem
			"MDD_SERIV",;		   							//Campo
			"C",;				   							//Tipo
			3,;	  				 							//Tamanho
			0,;					 							//Decimal
			"Serie Venda",;	  								//Titulo
			"Serie Venda",;									//Titulo SPA
			"Serie Venda",;	  								//Titulo ENG
			"Serie da Venda",;								//Descricao
			"Serie da Venda",;								//Descricao SPA
			"Serie da Venda",;								//Descricao ENG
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
			"S"})	
			
aAdd( aSX3,{"MDD",;											//Arquivo
			"32",;					  						//Ordem
			"MDD_SERIR",;		   							//Campo
			"C",;				   							//Tipo
			3,;	  				 							//Tamanho
			0,;					 							//Decimal
			"Serie Rcto",;	  								//Titulo
			"Serie Rcto",;									//Titulo SPA
			"Serie Rcto",;	  								//Titulo ENG
			"Serie de Rcto",;								//Descricao
			"Serie de Rcto",;								//Descricao SPA
			"Serie de Rcto",;								//Descricao ENG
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
			"S"})	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtendo a Proxima Ordem disponivel na tabela  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( dbSetOrder(2) )
If SX3->( !dbSeek( "B1_VALEPRE" ) )
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SB1"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SB1"
		cOrdem  := Soma1(SX3->X3_ORDEM)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela SB0             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aAdd( aSX3,{"SB1",;											//Arquivo
				cOrdem,;				  						//Ordem
				"B1_VALEPRE",;		   							//Campo
				"C",;				   							//Tipo
				1,;					 							//Tamanho
				0,;					 							//Decimal
				"Vale Presente?",;								//Titulo
				"Vale Presente?",;								//Titulo SPA
				"Vale Presente?",; 								//Titulo ENG
				"Produto é Vale Presente ?",;					//Descricao
				"Produto é Vale Presente ?",;					//Descricao SPA
				"Produto é Vale Presente ?",;					//Descricao ENG
				"",;											//Picture
				"Pertence('12')",;								//VALID                  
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
				"1=Sim;2=Não",;			   						//CBOX
				"1=Sim;2=Não",;									//CBOX SPA
				"1=Sim;2=Não",;									//CBOX ENG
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
If SX3->( !dbSeek( "L2_VALEPRE" ) )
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
				"L2_VALEPRE",;		   							//Campo
				"C",;				   							//Tipo
				15,;					 							//Tamanho
				0,;					 							//Decimal
				"Vale Presente",;								//Titulo
				"Vale Presente",;								//Titulo SPA
				"Vale Presente",; 								//Titulo ENG
				"Codigo do Vale Presente",;						//Descricao
				"Codigo do Vale Presente",;						//Descricao SPA
				"Codigo do Vale Presente",;						//Descricao ENG
				"",;											//Picture
				"ExistCpo('MDD',M->L2_VALEPRE)",;				//VALID                  
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"MDD",;			 								//F3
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


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtendo a Proxima Ordem disponivel na tabela  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( dbSetOrder(2) )
If SX3->( !dbSeek( "LR_VALEPRE" ) )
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
				"LR_VALEPRE",;		   							//Campo
				"C",;				   							//Tipo
				15,;					 							//Tamanho
				0,;					 							//Decimal
				"Vale Presente",;								//Titulo
				"Vale Presente",;								//Titulo SPA
				"Vale Presente",; 								//Titulo ENG
				"Codigo do Vale Presente",;						//Descricao
				"Codigo do Vale Presente",;						//Descricao SPA
				"Codigo do Vale Presente",;						//Descricao ENG
				"",;											//Picture
				"ExistCpo('MDD',M->LR_VALEPRE)",;				//VALID                  
				cUsadoOpc,;						   				//USADO
				"",;					  						//RELACAO - default
				"MDD",;			 								//F3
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

	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtendo a Proxima Ordem disponivel na tabela  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( dbSetOrder(2) )
If SX3->( !dbSeek( "BI_VALEPRE" ) )
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("SBI"+"Z",.T.) )
	SX3->( dbSkip(-1) )
	If SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SBI"
		cOrdem  := Soma1(SX3->X3_ORDEM)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando os campos da Tabela SB0             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aAdd( aSX3,{"SBI",;											//Arquivo
				cOrdem,;				  						//Ordem
				"BI_VALEPRE",;		   							//Campo
				"C",;				   							//Tipo
				1,;					 							//Tamanho
				0,;					 							//Decimal
				"Vale Presente?",;								//Titulo
				"Vale Presente?",;								//Titulo SPA
				"Vale Presente?",; 								//Titulo ENG
				"Produto é Vale Presente ?",;					//Descricao
				"Produto é Vale Presente ?",;					//Descricao SPA
				"Produto é Vale Presente ?",;					//Descricao ENG
				"",;											//Picture
				"Pertence('12')",;								//VALID                  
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
				"1=Sim;2=Não",;			   						//CBOX
				"1=Sim;2=Não",;									//CBOX SPA
				"1=Sim;2=Não",;									//CBOX ENG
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
±±³Fun‡„o    ³ModAtuSX5  ³Autor  ³ Vendas Cliente       ³ Data ³ 18/03/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua a manutenção da tabela SX5                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ModAtuSX5()
Local aSX5   := {}							//Array que contem as informacoes das tabelas
Local aEstrut:= {}							//Array que contem a estrutura da tabela SX2
Local i      := 0							//Contador para laco
Local j      := 0							//Contador para laco
Local cTexto := ''							//Retorno da funcao, sera utilizado pela funcao chamadora
Local cAlias := ''     						//Nome da tabela

aEstrut:= {"X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}

/******************************************************************************************
* Adiciona as informacoes das tabelas num array, para trabalho posterior
*******************************************************************************************/
aAdd(aSX5,{	Space(FWGETTAMFILIAL),; 									//Filial
			"24    ",;								//Tabela
			"VP",;									//Chave
			"VALE PRESENTE",;						//Descricao
			"VALE PRESENTE",;						//Descricao SPA
			"VALE PRESENTE" })						//Descricao ENG

ProcRegua(Len(aSX5))

/*******************************************************************************************
Realiza a inclusao das tabelas
*******************************************/
dbSelectArea("SX5")
SX5->( dbSetOrder(1) )

For i:= 1 To Len(aSX5)
	If !Empty(aSX5[i][2])
		If SX5->( !dbSeek(aSX5[i,1]+aSX5[i,2]+aSX5[i,3]) )
			If !(aSX5[i,1]$cAlias)
				cAlias += aSX5[i,1]+"/"
			EndIf
			RecLock("SX5",.T.) //Adiciona registro
			For j:=1 To Len(aSX5[i])
				If FieldPos(aEstrut[j]) > 0
					FieldPut(FieldPos(aEstrut[j]),aSX5[i,j])
				EndIf
			Next j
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

aAdd( aSIX,{"MDD",;   											//Indice
			"1",;                 								//Ordem
			"MDD_FILIAL+MDD_CODIGO",;  							//Chave
			"Codigo do Vale Presente",;							//Descicao Port.
			"Codigo do Vale Presente",;							//Descicao Spa.
			"Codigo do Vale Presente",;							//Descicao Eng.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"}) 												//ShowPesq  

aAdd( aSIX,{"MDD",;   						  					//Indice
			"2",;                 								//Ordem
			"MDD_FILIAL+MDD_SERIR+MDD_DOCR+MDD_PDVR",;			//Chave
			"Serie + Nota Fiscal + Numero PDV",;				//Descicao Port.
			"Serie + Nota Fiscal + Numero PDV",;				//Descicao Spa.
			"Serie + Nota Fiscal + Numero PDV",;				//Descicao Eng.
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
//  XB_ALIAS XB_TIPO XB_SEQ XB_COLUNA XB_DESCRI XB_DESCSPA XB_DESCENG XB_CONTEM 

Local aSXB   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local cAlias := ''
Local lSXB   := .F.

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

aAdd(aSXB,{"MDD001","1","01","DB","Vales-Presentes","Vales-Presentes","Vales-Presentes","MDD"})
aAdd(aSXB,{"MDD001","2","01","01","Codigo","Codigo","Codigo",""} )
aAdd(aSXB,{"MDD001","4","01","01","Codigo","Codigo","Codigo","MDD_CODIGO"} )
aAdd(aSXB,{"MDD001","4","01","02","Valor","Valor","Valor","MDD_VALOR"} )
aAdd(aSXB,{"MDD001","4","01","03","Produto","Produto","Produto","MDD_PROD"} )
aAdd(aSXB,{"MDD001","4","01","04","Inicio Vig.","Inicio Vig.","Inicio Vig.","MDD_DTINI"} )
aAdd(aSXB,{"MDD001","4","01","05","Fim Vig.","Fim Vig.","Fim Vig.","MDD_DTFIM"} )
aAdd(aSXB,{"MDD001","5","01","","","","","MDD->MDD_CODIGO"} )
aAdd(aSXB,{"MDD001","6","01","","","","","MDD->MDD_STATUS=='1'"} )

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
			IncProc("Atualizando Consultas Padroes...")
		EndIf
	EndIf
Next i

If lSXB
	cTexto := 'Consultas Padroes Atualizadas : '+cAlias+CRLF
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

AADD(aSx6,{	Space(FWGETTAMFILIAL),"MV_LJVALEP","L",;
			STR0030,;		//"Define se utiliza Vale Presente"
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
