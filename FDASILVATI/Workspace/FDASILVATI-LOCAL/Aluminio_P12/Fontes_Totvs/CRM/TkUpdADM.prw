#INCLUDE "Protheus.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TkUpdADM  ³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao do dicionario de dados                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function TkUpdADM()

cArqEmp := "SigaMAT.Emp"

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

Set Dele On

lHistorico 	:= MsgYesNo("Deseja efetuar a atualizacao do Dicionário? Esta rotina deve ser utilizada em modo exclusivo! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização!", "Atenção")

If lHistorico
	DEFINE MSDIALOG oMainWnd FROM 0,0 TO 01,30 TITLE "Atualização do Dicionário"
	
	ACTIVATE MSDIALOG oMainWnd ON INIT ( Processa( {|lEnd| DoProc(@lEnd)}, "Processando", "Aguarde! Preparação dos arquivos...", .F. ), oMainWnd:End() )
EndIf
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ DoProc   ³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function DoProc(lEnd)
Local cTexto    := '' 				//Exibira o log ao final do processo
Local cFile     := "" //Nome do arquivo, caso o usuario deseje salvar o log das operacoes
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0                //Contador para laco
Local nX        := 0	            //Contador para laco
Local aRecnoSM0 := {}				     
Local lOpen     := .F. 				//Retorna se conseguiu acesso exclusivo a base de dados
Local nModulo	:= 13 				//SIGATMK
Local aTabela	:= {"AF1","AF2","AF3","AF5","AF7","ADR"}	// Tabelas alteradas no update
/********************************************************************************************
Inicia o processamento.
********************************************************************************************/
ProcRegua(1)
IncProc("Verificando integridade dos dicionários....")
If ( lOpen := MyOpenSm0Ex() )

	dbSelectArea("SM0")
	dbGotop()
	While !Eof() 
  		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			aAdd(aRecnoSM0,{Recno(),M0_CODIGO})
		EndIf			
		dbSkip()
	EndDo	
		
	If lOpen
		For nI := 1 To Len(aRecnoSM0)

			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(3)
			RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL)
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ProcRegua(8)
			IncProc("Analisando Dicionario de Arquivos...")
			cTexto += AtuSX2()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Dados...")
			cTexto += AtuSX3()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os gatilhos.          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Gatilhos...")
			AtuSX7()
   			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza as pastas de campos   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   			
			IncProc("Atualizando pastas de campos...")
			AtuSXA()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os indices.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando arquivos de índices. "+"Empresa : "+SM0->M0_CODIGO+" Filial : "+FWGETCODFILIAL+"-"+SM0->M0_NOME) 
			cTexto += AtuSIX()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o parametro³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando parametro...") 
			cTexto += AtuSx6( SM0->M0_CODIGO )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza Consultas  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando consultas padroes...") 
			cTexto += AtuSxB( SM0->M0_CODIGO )
			Ft530SXB()

			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : "+ aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela.",{"Continuar"},2)
					cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "+aArqUpd[nx] +CHR(13)+CHR(10)
				EndIf
			Next nX

			//Utiliza o Select Area para forcar a criacao das tabelas
			For nX := 1 to Len(aTabela)
				If Select(aTabela[nX])>0
					(aTabela[nX])->(DbCloseArea())
				EndIf
				ChkFile(aTabela[nX])
			Next nX
			
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		   
		If lOpen
			
			cTexto := "Log da atualizacao "+CHR(13)+CHR(10)+cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE "Atualizacao concluida." From 3,0 to 340,417 PIXEL
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
			
		EndIf 
		
	EndIf
		
EndIf 	

Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSX2  ³ Autor ³                       ³ Data ³30/Nov/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2 - Arquivos      ³±± 
±±³          ³ Adiciona as tabelas para regra de visibilidade             ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AtuSX2()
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

ProcRegua(Len(aSX2))

dbSelectArea("SX2")
SX2->(DbSetOrder(1))	
MsSeek("SA1") //Seleciona a tabela que eh padrao do sistema para pegar algumas informacoes

cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)  

/******************************************************************************************
* Adiciona as informacoes das tabelas num array, para trabalho posterior
******************************************************************************************/
aAdd(aSX2,{	"ADM",; 								//Chave
			cPath,;									//Path
			"ADM"+cNome,;							//Nome do Arquivo
			"Perfis de contato",;		 			//Nome Port
			"Perfis de contato",;		 			//Nome Port
			"Perfis de contato",;		 			//Nome Port
			0,;										//Delete
			"C",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"ADM_FILIAL+ADM_CODIGO",;				//Unico
			"S"})									//Pyme

aAdd(aSX2,{	"ADN",; 								//Chave
			cPath,;									//Path
			"ADN"+cNome,;							//Nome do Arquivo
			"Perfil X Contato",;					//Nome Port
			"Perfil X Contato",;					//Nome Port
			"Perfil X Contato",;					//Nome Port
			0,;										//Delete
			"C",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"ADN_FILIAL+ADN_CODCON+ADN_CODPER",;	//Unico
			"S"})									//Pyme
			
aAdd(aSX2,{	"ADR",; 								//Chave
			cPath,;									//Path
			"ADR"+cNome,;							//Nome do Arquivo
			"Componentes",;		  					//Nome Port
			"Componentes",;		  					//Nome Port
			"Componentes",;		  					//Nome Port
			0,;										//Delete
			"C",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"ADR_FILIAL+ADR_CODIGO",;				//Unico
			"S"})									//Pyme

aAdd(aSX2,{	"ADS",; 								//Chave
			cPath,;									//Path
			"ADS"+cNome,;							//Nome do Arquivo
			"Tipos de tarefas",;					//Nome Port
			"Tipos de tarefas",;					//Nome Port
			"Tipos de tarefas",;					//Nome Port
			0,;										//Delete
			"C",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"ADS_FILIAL+ADS_CODIGO",;				//Unico
			"S"})									//Pyme
			
aAdd(aSX2,{	"ADT",; 								//Chave
			cPath,;									//Path
			"ADT"+cNome,;							//Nome do Arquivo
			"Relac.Componente x Tp.Tarefa",;		//Nome Port
			"Relac.Componente x Tp.Tarefa",;		//Nome Port
			"Relac.Componente x Tp.Tarefa",;		//Nome Port
			0,;										//Delete
			"C",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"ADT_FILIAL+ADT_CODCMP+ADT_CODTAR",;	//Unico
			"S"})									//Pyme

aAdd(aSX2,{	"ADU",; 								//Chave
			cPath,;									//Path
			"ADU"+cNome,;							//Nome do Arquivo
			"Itens de complexidade",;		 		//Nome Port
			"Itens de complexidade",;		 		//Nome Port
			"Itens de complexidade",;		 		//Nome Port
			0,;										//Delete
			"C",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"ADU_FILIAL+ADU_CODCMP+ADU_ITEM",;		//Unico
			"S"})									//Pyme

aAdd(aSX2,{	"ADV",; 								//Chave
			cPath,;									//Path
			"ADV"+cNome,;							//Nome do Arquivo
			"Componentes da composicao",;	 		//Nome Port
			"Componentes da composicao",;	 		//Nome Port
			"Componentes da composicao",;	 		//Nome Port
			0,;										//Delete
			"C",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"ADV_FILIAL+ADV_COMPOS+ADV_CODCMP",;	//Unico
			"S"})									//Pyme

aAdd(aSX2,{	"ADX",; 								//Chave
			cPath,;									//Path
			"ADX"+cNome,;							//Nome do Arquivo
			"Componentes da tarefa",;				//Nome Port
			"Componentes da tarefa",;				//Nome Port
			"Componentes da tarefa",;				//Nome Port
			0,;										//Delete
			"C",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"ADX_FILIAL+ADX_ORCAME+ADX_TAREFA+ADX_ITEM",;	//Unico
			"S"})									//Pyme 

aAdd(aSX2,{	"AG6",; 								//Chave
			cPath,;									//Path
			"AG6"+cNome,;							//Nome do Arquivo
			"Perguntas x Processos",;				//Nome Port
			"Perguntas x Processos",;				//Nome Port
			"Perguntas x Processos",;				//Nome Port
			0,;										//Delete
			"C",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"AG6_FILIAL+AG6_TIPO+AG6_CODPRO+AG6_LOCAL+AG6_CODPER",;	//Unico
			"S"})									//Pyme
/*******************************************************************************************
Realiza a inclusao das tabelas
*******************************************/
For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !MsSeek(aSX2[i,1])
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
			dbCommit()
			MsUnLock()
			IncProc("Atualizando Dicionario de Arquivos...")
		EndIf
	EndIf
Next i

/*******************************************************************************************
Realiza a alteração das tabelas
*******************************************/
If dbSeek("AG6")
	RecLock("SX2",.F.) //Altera registro
	SX2->X2_UNICO := "AG6_FILIAL+AG6_TIPO+AG6_CODPRO+AG6_PROORI+AG6_LOCAL+AG6_CODPER"	//Unico
	dbCommit()
	MsUnLock()
EndIf

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSX3  ³ Autor ³                       ³ Data ³30/Nov/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AtuSX3()
Local aSX3			:= {}				//Array com os campos das tabelas
Local aEstrut		:= {}              //Array com a estrutura da tabela SX3
Local i,j			:= 0				//Laco para contador
Local lSX3			:= .F.             //Indica se houve atualizacao
Local cTexto		:= ''				//String para msg ao fim do processo
Local cAlias		:= ''				//String para utilizacao do noem da tabela
Local cUsadoKey		:= ''
Local cUsadoObr		:= ''
Local cUsadoOpc		:= ''
Local cUsadoNao		:= ''
Local cReservKey	:= ''
Local cReservObr	:= ''
Local cReservOpc	:= ''
Local cReservNao	:= ''
Local cOrdem		:= '' 
Local cOrdRef		:= ''
Local aRecnos		:= {}

/*******************************************************************************************
Define a estrutura do array
*******************************************/
aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,;
			"X3_TITSPA" ,"X3_TITENG" ,"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,;
			"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER",;
			"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"   ,;
			"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,;
			"X3_PYME"   ,"X3_CONDSQL","X3_CHKSQL" ,"X3_IDXSRV" ,"X3_ORTOGRA","X3_IDXFLD" }
			
dbSelectArea("SX3")
SX3->(DbSetOrder(2))

/*******************************************************************************************
Seleciona as informacoes de alguns campos para uso posterior
*******************************************/
If SX3->( dbSeek("JAE_CODIGO") ) //Este campo eh chave
	cUsadoKey	:= SX3->X3_USADO
	cReservKey	:= SX3->X3_RESERV
EndIf

If SX3->( dbSeek("JAE_DESC") ) //Este campo eh obrigatorio e permite alterar
	cUsadoObr	:= SX3->X3_USADO
	cReservObr	:= SX3->X3_RESERV
EndIf

If SX3->( dbSeek("AE1_GRPCOM") ) //Este campo eh opcional e permite alterar
	cUsadoOpc	:= SX3->X3_USADO
	cReservOpc	:= SX3->X3_RESERV
EndIf

If SX3->( dbSeek("JAE_FILIAL") ) //Este campo nao eh usado
	cUsadoNao	:= SX3->X3_USADO
	cReservNao	:= SX3->X3_RESERV
EndIf

/*******************************************************************************************
Monta o array com os campos das tabelas/*
********************************************************************************************/


////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Tabela AE1 // Composicoes                                                                                      //
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

SX3->(DbSetOrder(2))

If !SX3->(DbSeek("ADM_FILIAL"))

	aAdd(aSX3,{	"ADM",;								//Arquivo
				"01",;								//Ordem
				"ADM_FILIAL",;						//Campo
				"C",;								//Tipo
				FWGETTAMFILIAL ,;						//Tamanho
				0,;									//Decimal
				"Filial",;						    //Titulo
				"Filial",;				  		   	//Titulo SPA
				"Filial",;	    	   				//Titulo ENG
				"Filial",;		 					//Descricao
				"Filial",;							//Descricao SPA
				"Filial",;			   				//Descricao ENG
				"@!",;								//Picture
				"",;								//VALID
				cUsadoNao,;							//USADO
				"",;								//RELACAO
				"",;								//F3
				1,;									//NIVEL
				cReservNao,;						//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"S",;								//PROPRI
				"N",;								//BROWSE
				"V",;								//VISUAL
				"R",;								//CONTEXT
				"",;								//OBRIGAT
				"",;								//VLDUSER
				"",;								//CBOX
				"",;								//CBOX SPA
				"",;								//CBOX ENG
				"",;								//PICTVAR
				"",;								//WHEN
				"",;								//INIBRW
				"",;								//SXG
				"1",;								//FOLDER
				"S",;								//PYME
				"",;								//CONDSQL
				"",;								//CHKSQL
				"N",;								//IDXSRV
				"N",;								//ORTOGRA
				"N" })								//IDXFLD 
EndIf

If !SX3->(DbSeek("ADM_CODIGO")) 

	aAdd(aSX3,{	"ADM",;								//Arquivo
				"02",;								//Ordem
				"ADM_CODIGO",;						//Campo
				"C",;								//Tipo
				6,;									//Tamanho
				0,;									//Decimal
				"Codigo",;						    //Titulo
				"Codigo",;						    //Titulo
				"Codigo",;						    //Titulo
				"Codigo do Perfil",;			    //Titulo
				"Codigo do Perfil",;			    //Titulo
				"Codigo do Perfil",;			    //Titulo
				"@!",;								//Picture
				"ExistChav('ADM')",;				//VALID
				cUsadoObr,;							//USADO
				"",;								//RELACAO
				"",;								//F3
				1,;									//NIVEL
				cReservObr,;						//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"S",;								//PROPRI
				"S",;								//BROWSE
				"A",;								//VISUAL
				"R",;								//CONTEXT
				"S",;								//OBRIGAT
				"",;								//VLDUSER
				"",;								//CBOX
				"",;								//CBOX SPA
				"",;								//CBOX ENG
				"",;								//PICTVAR
				"INCLUI",;								//WHEN
				"",;								//INIBRW
				"",;								//SXG
				"",;								//FOLDER
				"S",;								//PYME
				"",;								//CONDSQL
				"",;								//CHKSQL
				"N",;								//IDXSRV
				"N",;								//ORTOGRA
				"N" })								//IDXFLD
EndIf


If !SX3->(DbSeek("ADM_DESCRI")) 
	
	aAdd(aSX3,{	"ADM",;								//Arquivo
				"03",;								//Ordem
				"ADM_DESCRI",;						//Campo
				"C",;								//Tipo
				30,;								//Tamanho
				0,;									//Decimal
				"Descricao",;					    //Titulo
				"Descricao",;					    //Titulo
				"Descricao",;					    //Titulo
				"Descr. do perfil",;			    //Titulo
				"Descr. do perfil",;		    	//Titulo
				"Descr. do perfil",;		   		//Titulo
				"@!",;								//Picture
				"",; 								//VALID
				cUsadoObr,;							//USADO
				"",;								//RELACAO
				"",;								//F3
				1,;									//NIVEL
				cUsadoObr,;							//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"S",;								//PROPRI
				"S",;								//BROWSE
				"A",;								//VISUAL
				"R",;								//CONTEXT
				"S",;								//OBRIGAT
				"",;								//VLDUSER
				"",;								//CBOX
				"",;								//CBOX SPA
				"",;								//CBOX ENG
				"",;								//PICTVAR
				"",;	 							//WHEN
				"",;								//INIBRW
				"",;								//SXG
				"",;								//FOLDER
				"S",;								//PYME
				"",;								//CONDSQL
				"",;								//CHKSQL
				"N",;								//IDXSRV
				"N",;								//ORTOGRA
				"N" })								//IDXFLD
EndIf
          

///////////////////////////////////////////////////////////////////////////////////////////////////////////////////

If !SX3->(DbSeek("ADN_FILIAL"))

	aAdd(aSX3,{	"ADN",;								//Arquivo
				"01",;								//Ordem
				"ADN_FILIAL",;						//Campo
				"C",;								//Tipo
				FWGETTAMFILIAL ,;						//Tamanho
				0,;									//Decimal
				"Filial",;						    //Titulo
				"Filial",;				  		   	//Titulo SPA
				"Filial",;	    	   				//Titulo ENG
				"Filial",;		 					//Descricao
				"Filial",;							//Descricao SPA
				"Filial",;			   				//Descricao ENG
				"@!",;								//Picture
				"",;								//VALID
				cUsadoNao,;							//USADO
				"",;								//RELACAO
				"",;								//F3
				1,;									//NIVEL
				cReservNao,;						//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"S",;								//PROPRI
				"N",;								//BROWSE
				"V",;								//VISUAL
				"R",;								//CONTEXT
				"",;								//OBRIGAT
				"",;								//VLDUSER
				"",;								//CBOX
				"",;								//CBOX SPA
				"",;								//CBOX ENG
				"",;								//PICTVAR
				"",;								//WHEN
				"",;								//INIBRW
				"",;								//SXG
				"1",;								//FOLDER
				"S",;								//PYME
				"",;								//CONDSQL
				"",;								//CHKSQL
				"N",;								//IDXSRV
				"N",;								//ORTOGRA
				"N" })								//IDXFLD 
EndIf

If !SX3->(DbSeek("ADN_CODCON")) 

	aAdd(aSX3,{	"ADN",;								//Arquivo
				"02",;								//Ordem
				"ADN_CODCON",;						//Campo
				"C",;								//Tipo
				6,;									//Tamanho
				0,;									//Decimal
				"Contato",;						    //Titulo
				"Contato",;						    //Titulo
				"Contato",;						    //Titulo
				"Codigo do Contato",;			    //Titulo
				"Codigo do Contato",;			    //Titulo
				"Codigo do Contato",;			    //Titulo
				"@!",;								//Picture
				"ExistCpo('SU5')",;					//VALID
				cUsadoNao,;							//USADO
				"",;								//RELACAO
				"SU5",;								//F3
				1,;									//NIVEL
				cUsadoNao,;						//RESERV
				"",;								//CHECK
				"S",;								//TRIGGER
				"S",;								//PROPRI
				"S",;								//BROWSE
				"V",;								//VISUAL
				"R",;								//CONTEXT
				"S",;								//OBRIGAT
				"",;								//VLDUSER
				"",;								//CBOX
				"",;								//CBOX SPA
				"",;								//CBOX ENG
				"",;								//PICTVAR
				"",;								//WHEN
				"",;								//INIBRW
				"",;								//SXG
				"",;								//FOLDER
				"S",;								//PYME
				"",;								//CONDSQL
				"",;								//CHKSQL
				"N",;								//IDXSRV
				"N",;								//ORTOGRA
				"N" })								//IDXFLD
EndIf

If !SX3->(DbSeek("ADN_CODPER")) 

	aAdd(aSX3,{	"ADN",;								//Arquivo
				"03",;								//Ordem
				"ADN_CODPER",;						//Campo
				"C",;								//Tipo
				6,;									//Tamanho
				0,;									//Decimal
				"Perfil",;						    //Titulo
				"Perfil",;						    //Titulo
				"Perfil",;						    //Titulo
				"Perfil do Contato",;			    //Titulo
				"Perfil do Contato",;			    //Titulo
				"Perfil do Contato",;			    //Titulo
				"@!",;								//Picture
				"ExistCpo('ADM')",;					//VALID
				cUsadoObr,;							//USADO
				"",;								//RELACAO
				"ADM",;								//F3
				1,;									//NIVEL
				cReservObr,;						//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"S",;								//PROPRI
				"S",;								//BROWSE
				"A",;								//VISUAL
				"R",;								//CONTEXT
				"S",;								//OBRIGAT
				"",;								//VLDUSER
				"",;								//CBOX
				"",;								//CBOX SPA
				"",;								//CBOX ENG
				"",;								//PICTVAR
				"",;								//WHEN
				"",;								//INIBRW
				"",;								//SXG
				"",;								//FOLDER
				"S",;								//PYME
				"",;								//CONDSQL
				"",;								//CHKSQL
				"N",;								//IDXSRV
				"N",;								//ORTOGRA
				"N" })								//IDXFLD
EndIf

If !SX3->(DbSeek("ADN_DESCRI")) 
	
	aAdd(aSX3,{	"ADN",;								//Arquivo
				"04",;								//Ordem
				"ADN_DESCRI",;						//Campo
				"C",;								//Tipo
				30,;								//Tamanho
				0,;									//Decimal
				"Descricao",;					    //Titulo
				"Descricao",;					    //Titulo
				"Descricao",;					    //Titulo
				"Descr. do perfil",;			    //Titulo
				"Descr. do perfil",;		    	//Titulo
				"Descr. do perfil",;		   		//Titulo
				"@!",;								//Picture
				"",; 								//VALID
				cUsadoOpc,;							//USADO
				"",;								//RELACAO
				"",;								//F3
				1,;									//NIVEL
				cUsadoOpc,;							//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"S",;								//PROPRI
				"S",;								//BROWSE
				"V",;								//VISUAL
				"V",;								//CONTEXT
				"S",;								//OBRIGAT
				"",;								//VLDUSER
				"",;								//CBOX
				"",;								//CBOX SPA
				"",;								//CBOX ENG
				"",;								//PICTVAR
				"",;	 							//WHEN
				"",;								//INIBRW
				"",;								//SXG
				"",;								//FOLDER
				"S",;								//PYME
				"",;								//CONDSQL
				"",;								//CHKSQL
				"N",;								//IDXSRV
				"N",;								//ORTOGRA
				"N" })								//IDXFLD
EndIf

If !SX3->(DbSeek("ADN_ATIVO")) 

	aAdd(aSX3,{	"ADN",;								//Arquivo
				"05",;								//Ordem
				"ADN_ATIVO",;						//Campo
				"C",;								//Tipo
				1,;									//Tamanho
				0,;									//Decimal
				"Ativo",;						    //Titulo
				"Ativo",;						    //Titulo
				"Ativo",;						    //Titulo
				"Perfil Ativo",;				    //Titulo
				"Perfil Ativo",;				    //Titulo
				"Perfil Ativo",;				    //Titulo
				"",;								//Picture
				"Pertence('12')",;					//VALID
				cUsadoObr,;							//USADO
				"'1'",;								//RELACAO
				"",;								//F3
				1,;									//NIVEL
				cReservObr,;						//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"S",;								//PROPRI
				"S",;								//BROWSE
				"A",;								//VISUAL
				"R",;								//CONTEXT
				"S",;								//OBRIGAT
				"",;								//VLDUSER
				"1=Sim;2=Nao",;						//CBOX
				"1=Sim;2=Nao",;						//CBOX SPA
				"1=Sim;2=Nao",;						//CBOX ENG
				"",;								//PICTVAR
				"",;								//WHEN
				"",;								//INIBRW
				"",;								//SXG
				"",;								//FOLDER
				"S",;								//PYME
				"",;								//CONDSQL
				"",;								//CHKSQL
				"N",;								//IDXSRV
				"N",;								//ORTOGRA
				"N" })								//IDXFLD
EndIf

If !SX3->(DbSeek("ADN_ATIVO")) 

	aAdd(aSX3,{	"ADN",;								//Arquivo
				"06",;								//Ordem
				"ADN_VALID",;						//Campo
				"D",;								//Tipo
				8,;									//Tamanho
				0,;									//Decimal
				"Validade",;					    //Titulo
				"Validade",;					    //Titulo
				"Validade",;					    //Titulo
				"Validade do perfil",;			    //Titulo
				"Validade do perfil",;			    //Titulo
				"Validade do perfil",;			    //Titulo
				"",;								//Picture
				"",;								//VALID
				cUsadoOpc,;							//USADO
				"CTOD('')",;						//RELACAO
				"",;								//F3
				1,;									//NIVEL
				cReservOpc,;						//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"S",;								//PROPRI
				"S",;								//BROWSE
				"A",;								//VISUAL
				"R",;								//CONTEXT
				"S",;								//OBRIGAT
				"",;								//VLDUSER
				"",;								//CBOX
				"",;								//CBOX SPA
				"",;								//CBOX ENG
				"",;								//PICTVAR
				"",;								//WHEN
				"",;								//INIBRW
				"",;								//SXG
				"",;								//FOLDER
				"S",;								//PYME
				"",;								//CONDSQL
				"",;								//CHKSQL
				"N",;								//IDXSRV
				"N",;								//ORTOGRA
				"N" })								//IDXFLD
EndIf

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Tabela SKG // Questoes do GPR                                                                                  //
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
SX3->(DbSetOrder(1))
SX3->(DbSeek("SKH"))
SX3->(DbSkip(-1))
cOrdem	:=SX3->X3_ORDEM
	
SX3->(DbSetOrder(2))

If !SX3->(DbSeek("KG_FORMUL"))

	cOrdem	:= Soma1(cOrdem)

	aAdd(aSX3,{	"SKG",;								//Arquivo
				cOrdem,;							//Ordem
				"KG_FORMUL",;						//Campo
				"C",;								//Tipo
				128,;								//Tamanho
				0,;									//Decimal
				"Formula",;						    //Titulo
				"Formula",;				  		   	//Titulo SPA
				"Formula",;		    	   			//Titulo ENG
				"Tipo da Tarefa",;		 			//Descricao
				"Tipo da Tarefa",;					//Descricao SPA
				"Tipo da Tarefa",;		   			//Descricao ENG
				"@!",;								//Picture
				"GP030VldOp()",;					//VALID
				cUsadoOpc,;							//USADO
				"",;								//RELACAO
				"",;								//F3
				1,;									//NIVEL
				cReservOpc,;						//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"S",;								//PROPRI
				"N",;								//BROWSE
				"",;								//VISUAL
				"",;								//CONTEXT
				"",;								//OBRIGAT
				"",;								//VLDUSER
				"",;								//CBOX
				"",;								//CBOX SPA
				"",;								//CBOX ENG
				"",;								//PICTVAR
				"",;								//WHEN
				"",;								//INIBRW
				"",;								//SXG
				"4",;								//FOLDER
				"S",;								//PYME
				"",;								//CONDSQL
				"",;								//CHKSQL
				"N",;								//IDXSRV
				"N",;								//ORTOGRA
				"N" })								//IDXFLD
				 
	//Help do Campo
	aPHelpPor := {"Formula utilizada no simulador"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PSKG_FORMUL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

EndIf

If !SX3->(DbSeek("KG_OPERA"))

	cOrdem	:= Soma1(cOrdem)

	aAdd(aSX3,{	"SKG",;											//Arquivo
				cOrdem,;										//Ordem
				"KG_OPERA",;									//Campo
				"C",;											//Tipo
				1,;												//Tamanho
				0,;												//Decimal
				"Operacao",;					   	 			//Titulo
				"Operacao",;			  		   				//Titulo SPA
				"Operacao",;	    	   						//Titulo ENG
				"Operacao executada",;	 						//Descricao
				"Operacao executada",;							//Descricao SPA
				"Operacao executada",;	   						//Descricao ENG
				"@!",;											//Picture
				"Pertence('1234')",;							//VALID
				cUsadoOpc,;										//USADO
				"'1'",;											//RELACAO
				"",;											//F3
				1,;												//NIVEL
				cReservOpc,;									//RESERV
				"",;											//CHECK
				"",;											//TRIGGER
				"S",;											//PROPRI
				"N",;											//BROWSE
				"",;											//VISUAL
				"",;				   						 	//CONTEXT
				"",;							 				//OBRIGAT
				"",;											//VLDUSER
				"1=Soma;2=Subtracao;3=Multiplicacao;4=Divisao",;//CBOX
				"1=Soma;2=Subtracao;3=Multiplicacao;4=Divisao",;//CBOX SPA
				"1=Soma;2=Subtracao;3=Multiplicacao;4=Divisao",;//CBOX ENG
				"",;											//PICTVAR
				"",;											//WHEN
				"",;											//INIBRW
				"",;											//SXG
				"4",;											//FOLDER
				"S",;											//PYME
				"",;											//CONDSQL
				"",;											//CHKSQL
				"N",;											//IDXSRV
				"N",;											//ORTOGRA
				"N" })											//IDXFLD
				 
	//Help do Campo
	aPHelpPor := {"Tipo de operacao executada"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PKG_OPERA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

EndIf 

If !SX3->(DbSeek("KG_VALOR"))

	cOrdem	:= Soma1(cOrdem)

	aAdd(aSX3,{	"SKG",;								//Arquivo
				cOrdem,;							//Ordem
				"KG_VALOR",;						//Campo
				"N",;								//Tipo
				9,;									//Tamanho
				4,;									//Decimal
				"Valor",;							//Titulo
				"Valor",;			  		   		//Titulo SPA
				"Valor",;	    	   				//Titulo ENG
				"Val. associado a operacao",;		//Descricao
				"Val. associado a operacao",;		//Descricao SPA
				"Val. associado a operacao",;		//Descricao ENG
				"@E 9999.9999",;					//Picture
				"GP030VldOp()",;  					//VALID
				cUsadoOpc,;							//USADO
				"",;								//RELACAO
				"",;								//F3
				1,;									//NIVEL
				cReservOpc,;						//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"S",;								//PROPRI
				"N",;								//BROWSE
				"",;								//VISUAL
				"",;				   				//CONTEXT
				"",;							 	//OBRIGAT
				"",;								//VLDUSER
				"",;								//CBOX
				"",;								//CBOX SPA
				"",;								//CBOX ENG
				"",;								//PICTVAR
				"",;								//WHEN
				"",;								//INIBRW
				"",;								//SXG
				"4",;								//FOLDER
				"S",;								//PYME
				"",;								//CONDSQL
				"",;								//CHKSQL
				"N",;								//IDXSRV
				"N",;								//ORTOGRA
				"N" })								//IDXFLD
				 
	//Help do Campo
	aPHelpPor := {"Fator de acrescimo percentual"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PKG_FATOR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

EndIf

If !SX3->(DbSeek("KG_FATOR"))

	cOrdem	:= Soma1(cOrdem)

	aAdd(aSX3,{	"SKG",;								//Arquivo
				cOrdem,;							//Ordem
				"KG_FATOR",;						//Campo
				"N",;								//Tipo
				9,;									//Tamanho
				4,;									//Decimal
				"Fator",;							//Titulo
				"Fator",;			  		   		//Titulo SPA
				"Fator",;	    	   				//Titulo ENG
				"Acrescimo percetual",;	 			//Descricao
				"Acrescimo percetual",;				//Descricao SPA
				"Acrescimo percetual",;	   			//Descricao ENG
				"@E 9999.9999",;					//Picture
				"GP030VldOp()",;	   				//VALID
				cUsadoOpc,;							//USADO
				"",;								//RELACAO
				"",;								//F3
				1,;									//NIVEL
				cReservOpc,;						//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"S",;								//PROPRI
				"N",;								//BROWSE
				"",;								//VISUAL
				"",;				   				//CONTEXT
				"",;							 	//OBRIGAT
				"",;								//VLDUSER
				"",;								//CBOX
				"",;								//CBOX SPA
				"",;								//CBOX ENG
				"",;								//PICTVAR
				"",;								//WHEN
				"",;								//INIBRW
				"",;								//SXG
				"4",;								//FOLDER
				"S",;								//PYME
				"",;								//CONDSQL
				"",;								//CHKSQL
				"N",;								//IDXSRV
				"N",;								//ORTOGRA
				"N" })								//IDXFLD
				 
	//Help do Campo
	aPHelpPor := {"Fator de acrescimo percentual"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PKG_FATOR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

EndIf

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Tabela AE1 // Composicoes                                                                                      //
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
If !SX3->(DbSeek("AE1_TPTARE"))

	SX3->(DbSetOrder(1))
	SX3->(DbSeek("AE2"))
	SX3->(DbSkip(-1))
	
	cOrdem	:= Soma1(SX3->X3_ORDEM)
	
	aAdd(aSX3,{	"AE1",;								//Arquivo
				cOrdem,;							//Ordem
				"AE1_TPTARE",;						//Campo
				"C",;								//Tipo
				6,;									//Tamanho
				0,;									//Decimal
				"Tipo Tarefa",;					    //Titulo
				"Tipo Tarefa",;			  		   	//Titulo SPA
				"Tipo Tarefa",;	    	   			//Titulo ENG
				"Tipo da Tarefa",;		 			//Descricao
				"Tipo da Tarefa",;					//Descricao SPA
				"Tipo da Tarefa",;		   			//Descricao ENG
				"@!",;								//Picture
				"Vazio() .OR. PA010Taref()",;	//VALID
				cUsadoOpc,;							//USADO
				"",;								//RELACAO
				"ADS",;								//F3
				1,;									//NIVEL
				cReservOpc,;						//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"S",;								//PROPRI
				"N",;								//BROWSE
				"",;								//VISUAL
				"",;								//CONTEXT
				"",;								//OBRIGAT
				"",;								//VLDUSER
				"",;								//CBOX
				"",;								//CBOX SPA
				"",;								//CBOX ENG
				"",;								//PICTVAR
				"",;								//WHEN
				"",;								//INIBRW
				"",;								//SXG
				"1",;								//FOLDER
				"S",;								//PYME
				"",;								//CONDSQL
				"",;								//CHKSQL
				"N",;								//IDXSRV
				"N",;								//ORTOGRA
				"N" })								//IDXFLD 
	//Help do Campo
	aPHelpPor := {"Tipo da tarefa desta composicao"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAE1_TPTARE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndIf
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Tabela AE2 // Recursos da composicao                                                                           //
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

SX3->(DbSetOrder(2))

If !SX3->(DbSeek("AE2_FATOR"))

	SX3->(DbSetOrder(1))
	SX3->(DbSeek("AE2"))
	aRecnos	:= {}
	cOrdem	:= ""

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Encontra a ordem para o campo, armazenando a ordem³
	//³que deve ser a mais proxima para sua exibicao     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !SX3->(Eof()) .AND. SX3->X3_ARQUIVO == "AE2"
		
		AAdd(aRecnos,SX3->(Recno()))
		
		If AllTrim(SX3->X3_CAMPO) == "AE2_QUANT"
			cOrdRef	:= SX3->X3_ORDEM
		EndIf
		
		If SX3->X3_ORDEM > cOrdem
			cOrdem := SX3->X3_ORDEM
		EndIf
		
		SX3->(DbSkip())
		
	End 

	cOrdem := Soma1(cOrdem,2)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Troca a ordem dos campos que ficarao apos o campo³
	//³criado                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For i := Len(aRecnos) to 1 Step -1
		
		SX3->(DbGoTo(aRecnos[i]))
		
		If SX3->X3_ORDEM <= cOrdRef
			Exit
		EndIf

		If VerByte(SX3->X3_RESERV,6)
			cOrdBkp	:= SX3->X3_ORDEM
			RecLock("SX3",.F.)
			Replace SX3->X3_ORDEM With cOrdem
			MsUnLock()
			cOrdem := cOrdBkp
		EndIf

	Next i
	
	aAdd(aSX3,{	"AE2",;								//Arquivo
				cOrdem,;							//Ordem
				"AE2_FATOR",;						//Campo
				"N",;								//Tipo
				12,;								//Tamanho
				4,;									//Decimal
				"Fator",;						    //Titulo
				"Fator",;				  		   	//Titulo SPA
				"Fator",;		    	   			//Titulo ENG
				"Fator multiplicador",;	 			//Descricao
				"Fator multiplicador",;				//Descricao SPA
				"Fator multiplicador",;	   			//Descricao ENG
				"@E 999,999.9999",;					//Picture
				"Vazio() .OR. Positivo()",;			//VALID
				cUsadoOpc,;							//USADO
				"",;								//RELACAO
				"",;								//F3
				1,;									//NIVEL
				cReservOpc,;						//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"S",;								//PROPRI
				"N",;								//BROWSE
				"",;								//VISUAL
				"",;								//CONTEXT
				"",;								//OBRIGAT
				"",;								//VLDUSER
				"",;								//CBOX
				"",;								//CBOX SPA
				"",;								//CBOX ENG
				"",;								//PICTVAR
				"",;								//WHEN
				"",;								//INIBRW
				"",;								//SXG
				"",;								//FOLDER
				"S",;								//PYME
				"",;								//CONDSQL
				"",;								//CHKSQL
				"N",;								//IDXSRV
				"N",;								//ORTOGRA
				"N" })								//IDXFLD 
	//Help do Campo
	aPHelpPor := {"Fator de multiplicacao pelo total de componentes"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAE2_FATOR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndIf

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Tabela AF1 // Orçamentos                                                                                       //
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
SX3->(DbSetOrder(1))
SX3->(DbSeek("AF2"))
SX3->(DbSkip(-1))
cOrdem	:= SX3->X3_ORDEM

SX3->(DbSetOrder(2))

If !DbSeek("AF1_TIPO")
	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{	"AF1",;								//Arquivo
				cOrdem,;							//Ordem
				"AF1_TIPO",;						//Campo
				"C",;								//Tipo
				1,;									//Tamanho
				0,;									//Decimal
				"Tipo Modelo",;					    //Titulo
				"Tipo Modelo",;					    //Titulo
				"Tipo Modelo",;					    //Titulo
				"Tipo do modelo",;					//Titulo
				"Tipo do modelo",;					//Titulo
				"Tipo do modelo",;					//Titulo
				"9",;								//Picture
				'',;								//VALID
				cUsadoNao,;							//USADO
				"",;								//RELACAO
				"",;								//F3
				1,;									//NIVEL
				cReservNao,;						//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"S",;								//PROPRI
				"N",;								//BROWSE
				"V",;								//VISUAL
				"R",;								//CONTEXT
				"",;								//OBRIGAT
				"",;								//VLDUSER
				"",;								//CBOX
				"",;								//CBOX SPA
				"",;								//CBOX ENG
				"",;								//PICTVAR
				"",;								//WHEN
				"",;								//INIBRW
				"",;								//SXG
				"",;								//FOLDER
				"S",;								//PYME
				"",;								//CONDSQL
				"",;								//CHKSQL
				"N",;								//IDXSRV
				"N",;								//ORTOGRA
				"N" })								//IDXFLD
	//Help do Campo
	aPHelpPor := {"Indica se o registro se refere a um modelo ou a uma proposta"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAF1_TIPO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndIf

If !DbSeek("AF1_CODORC")
	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{	"AF1",;								//Arquivo
				cOrdem,;							//Ordem
				"AF1_CODORC",;						//Campo
				"C",;								//Tipo
				6,;									//Tamanho
				0,;									//Decimal
				"Orcamento",;					    //Titulo
				"Orcamento",;					    //Titulo
				"Orcamento",;					    //Titulo
				"Orcamento",;						//Titulo
				"Orcamento",;						//Titulo
				"Orcamento",;						//Titulo
				"",;								//Picture
				'',;								//VALID
				cUsadoNao,;							//USADO
				"",;								//RELACAO
				"",;								//F3
				1,;									//NIVEL
				cReservNao,;						//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"S",;								//PROPRI
				"N",;								//BROWSE
				"V",;								//VISUAL
				"R",;								//CONTEXT
				"",;								//OBRIGAT
				"",;								//VLDUSER
				"",;								//CBOX
				"",;								//CBOX SPA
				"",;								//CBOX ENG
				"",;								//PICTVAR
				"",;								//WHEN
				"",;								//INIBRW
				"",;								//SXG
				"",;								//FOLDER
				"S",;								//PYME
				"",;								//CONDSQL
				"",;								//CHKSQL
				"N",;								//IDXSRV
				"N",;								//ORTOGRA
				"N" })								//IDXFLD
	//Help do Campo
	aPHelpPor := {"Codigo do orcamento"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAF1_CODORC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

EndIf
	
//
// Tabela AF5 // EDT's dos pre-projetos
//
SX3->(DbSetOrder(1))
SX3->(DbSeek("AF6"))
SX3->(DbSkip(-1))
cOrdem	:= SX3->X3_ORDEM

SX3->(DbSetOrder(2))

If !DbSeek("AF5_STATUS")
	cOrdem := Soma1(cOrdem)			
	aAdd(aSX3,{	"AF5",;								//Arquivo
				cOrdem,;							//Ordem
				"AF5_STATUS",;						//Campo
				"C",;								//Tipo
				1,;									//Tamanho
				0,;									//Decimal
				"Status",;						    //Titulo
				"Status",;						    //Titulo
				"Status",;						    //Titulo
				"Status Instalacao",;			    //Titulo
				"Status Instalacao",;			    //Titulo
				"Status Instalacao",;			    //Titulo
				"",;								//Picture
				"Pertence('123')",;					//VALID
				cUsadoOpc,;							//USADO
				"'1'",;								//RELACAO
				"",;								//F3
				1,;									//NIVEL
				cReservOpc,;						//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"S",;								//PROPRI
				"N",;								//BROWSE
				"A",;								//VISUAL
				"R",;								//CONTEXT
				"",;								//OBRIGAT
				"",;								//VLDUSER
				"1=Utilizado;2=Nao Utilizado;3=Preexistente",;	//CBOX
				"1=Utilizado;2=Nao Utilizado;3=Preexistente",;	//CBOX SPA
				"1=Utilizado;2=Nao Utilizado;3=Preexistente",;	//CBOX ENG
				"",;								//PICTVAR
				"",;								//WHEN
				"",;								//INIBRW
				"",;								//SXG
				"1",;								//FOLDER
				"S",;								//PYME
				"",;								//CONDSQL
				"",;								//CHKSQL
				"N",;								//IDXSRV
				"N",;								//ORTOGRA
				"N" })								//IDXFLD
EndIf

If !DbSeek("AF5_MODORI")
	cOrdem := Soma1(cOrdem)			
	aAdd(aSX3,{	"AF5",;								//Arquivo
				cOrdem,;							//Ordem
				"AF5_MODORI",;						//Campo
				"C",;								//Tipo
				12,;								//Tamanho
				0,;									//Decimal
				"Mod.Origem",;					    //Titulo
				"Mod.Origem",;					    //Titulo
				"Mod.Origem",;					    //Titulo
				"Modelo de origem",;			    //Titulo
				"Modelo de origem",;			    //Titulo
				"Modelo de origem",;			    //Titulo
				"",;								//Picture
				"",;								//VALID
				cUsadoOpc,;							//USADO
				"",;								//RELACAO
				"",;								//F3
				1,;									//NIVEL
				cReservOpc,;						//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"S",;								//PROPRI
				"N",;								//BROWSE
				"V",;								//VISUAL
				"R",;								//CONTEXT
				"",;								//OBRIGAT
				"",;								//VLDUSER
				"",;								//CBOX
				"",;								//CBOX SPA
				"",;								//CBOX ENG
				"",;								//PICTVAR
				"",;								//WHEN
				"",;								//INIBRW
				"",;								//SXG
				"1",;								//FOLDER
				"S",;								//PYME
				"",;								//CONDSQL
				"",;								//CHKSQL
				"N",;								//IDXSRV
				"N",;								//ORTOGRA
				"N" })								//IDXFLD
EndIf
	
//
// Tabela AF2 // Tarefas dos pre-projetos
//
SX3->(DbSetOrder(1))
SX3->(DbSeek("AF3"))
SX3->(DbSkip(-1))
cOrdem	:= SX3->X3_ORDEM

SX3->(DbSetOrder(2))

If !DbSeek("AF2_STATUS")
	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{	"AF2",;								//Arquivo
				cOrdem,;							//Ordem
				"AF2_STATUS",;						//Campo
				"C",;								//Tipo
				1,;									//Tamanho
				0,;									//Decimal
				"Status",;	  					    //Titulo
				"Status",;	 					    //Titulo
				"Status",;						    //Titulo
				"Status Instalacao",;			    //Titulo
				"Status Instalacao",;			    //Titulo
				"Status Instalacao",;			    //Titulo
				"",;								//Picture
				"Pertence('123')",;					//VALID
				cUsadoOpc,;							//USADO
				"'1'",;								//RELACAO
				"",;								//F3
				1,;									//NIVEL
				cReservOpc,;						//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"S",;								//PROPRI
				"N",;								//BROWSE
				"A",;								//VISUAL
				"R",;								//CONTEXT
				"",;								//OBRIGAT
				"",;								//VLDUSER
				"1=Utilizado;2=Nao Utilizado;3=Preexistente",;//CBOX
				"1=Utilizado;2=Nao Utilizado;3=Preexistente",;//CBOX SPA
				"1=Utilizado;2=Nao Utilizado;3=Preexistente",;//CBOX ENG
				"",;								//PICTVAR
				"",;								//WHEN
				"",;								//INIBRW
				"",;								//SXG
				"1",;								//FOLDER
				"S",;								//PYME
				"",;								//CONDSQL
				"",;								//CHKSQL
				"N",;								//IDXSRV
				"N",;								//ORTOGRA
				"N" })								//IDXFLD
EndIf

If !SX3->(DbSeek("AF2_TPTARE"))
	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{	"AF2",;								//Arquivo
				cOrdem,;							//Ordem
				"AF2_TPTARE",;						//Campo
				"C",;								//Tipo
				6,;									//Tamanho
				0,;									//Decimal
				"Tipo Tarefa",;					    //Titulo
				"Tipo Tarefa",;			  		   	//Titulo SPA
				"Tipo Tarefa",;	    	   			//Titulo ENG
				"Tipo da Tarefa",;		 			//Descricao
				"Tipo da Tarefa",;					//Descricao SPA
				"Tipo da Tarefa",;		   			//Descricao ENG
				"@!",;								//Picture
				"Vazio() .OR. PA010Taref()",;	//VALID
				cUsadoOpc,;							//USADO
				"",;								//RELACAO
				"ADS",;								//F3
				1,;									//NIVEL
				cReservOpc,;						//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"S",;								//PROPRI
				"N",;								//BROWSE
				"",;								//VISUAL
				"",;								//CONTEXT
				"",;								//OBRIGAT
				"",;								//VLDUSER
				"",;								//CBOX
				"",;								//CBOX SPA
				"",;								//CBOX ENG
				"",;								//PICTVAR
				"",;								//WHEN
				"",;								//INIBRW
				"",;								//SXG
				"1",;								//FOLDER
				"S",;								//PYME
				"",;								//CONDSQL
				"",;								//CHKSQL
				"N",;								//IDXSRV
				"N",;								//ORTOGRA
				"N" })								//IDXFLD 
	//Help do Campo
	aPHelpPor := {"Tipo da tarefa desta composicao"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAF2_TPTARE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndIf      

//
// Tabela AF3 // Recursos e Produtos das Tarefas
//        
SX3->(DbSetOrder(1))
SX3->(DbSeek("AF4"))
SX3->(DbSkip(-1))
cOrdem	:= SX3->X3_ORDEM

SX3->(DbSetOrder(2))

If !DbSeek("AF3_CALCTR")
	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{	"AF3",;								//Arquivo
				cOrdem,;							//Ordem
				"AF3_CALCTR",;						//Campo
				"C",;								//Tipo
				1,;									//Tamanho
				0,;									//Decimal
				"Calc.Trasl.",;					    //Titulo
				"Calc.Trasl.",;					    //Titulo
				"Calc.Trasl.",;					    //Titulo
				"Calcula Traslado?",;				//Titulo
				"Calcula Traslado?",;			    //Titulo
				"Calcula Traslado?",;			    //Titulo
				"@!",;								//Picture
				"Pertence('12')",;					//VALID
				cUsadoOpc,;							//USADO
				"'1'",;								//RELACAO
				"",;								//F3
				0,;									//NIVEL
				cReservOpc,;						//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"",;								//PROPRI
				"N",;								//BROWSE
				"A",;								//VISUAL
				"R",;								//CONTEXT
				"",;								//OBRIGAT
				"",;								//VLDUSER
				"1=Sim;2=Nao",;						//CBOX
				"1=Sim;2=Nao",;						//CBOX SPA
				"1=Sim;2=Nao",;						//CBOX ENG
				"",;								//PICTVAR
				"",;								//WHEN
				"",;								//INIBRW
				"",;								//SXG
				"1",;								//FOLDER
				"S",;								//PYME
				"",;								//CONDSQL
				"",;								//CHKSQL
				"N",;								//IDXSRV
				"N",;								//ORTOGRA
				"N" })								//IDXFLD
EndIf

If !SX3->(DbSeek("AF3_TURNO"))
	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{	"AF3",;								//Arquivo
				cOrdem,;							//Ordem
				"AF3_TURNO",;						//Campo
				"C",;								//Tipo
				3,;									//Tamanho
				0,;									//Decimal
				"Turno",;				   		    //Titulo
				"Turno",;				  		   	//Titulo SPA
				"Turno",;	    	   				//Titulo ENG
				"Turno do recurso",;		 		//Descricao
				"Turno do recurso",;				//Descricao SPA
				"Turno do recurso",;		   		//Descricao ENG
				"@!",;								//Picture
				"Vazio() .OR. ExistCpo('SH7')",;	//VALID
				cUsadoOpc,;							//USADO
				"",;								//RELACAO
				"SH7",;								//F3
				0,;									//NIVEL
				cReservOpc,;						//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"",;								//PROPRI
				"N",;								//BROWSE
				"A",;								//VISUAL
				"R",;								//CONTEXT
				"",;								//OBRIGAT
				"",;								//VLDUSER
				"",;								//CBOX
				"",;								//CBOX SPA
				"",;								//CBOX ENG
				"",;								//PICTVAR
				"",;								//WHEN
				"",;								//INIBRW
				"",;								//SXG
				"",;								//FOLDER
				"S",;								//PYME
				"",;								//CONDSQL
				"",;								//CHKSQL
				"N",;								//IDXSRV
				"N",;								//ORTOGRA
				"N" })								//IDXFLD 
	//Help do Campo
	aPHelpPor := {"Tipo da tarefa desta composicao"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAF2_TPTARE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndIf     

//Atualiza inicializador padrao
If DbSeek("AF3_DESCRI")
	RecLock("SX3",.F.)
	SX3->X3_RELACAO	:= 'If(!Inclui,Posicione("SB1",1,xFilial("SB1")+AF3->AF3_PRODUT,"B1_DESC" ),"")'
	MsUnLock()
EndIf

If DbSeek("AF3_TIPO")
	RecLock("SX3",.F.)
	SX3->X3_RELACAO	:= 'If(!Inclui,Posicione("SB1",1,xFilial("SB1")+AF3->AF3_PRODUT,"B1_TIPO"),"")'
	MsUnLock()
EndIf

If DbSeek("AF3_UM")
	RecLock("SX3",.F.)
	SX3->X3_RELACAO	:= 'If(!Inclui,Posicione("SB1",1,xFilial("SB1")+AF3->AF3_PRODUT,"B1_UM" ),"")'
	MsUnLock()
EndIf

If DbSeek("AF3_SEGUM")
	RecLock("SX3",.F.)
	SX3->X3_RELACAO	:= 'If(!Inclui,Posicione("SB1",1,xFilial("SB1")+AF3->AF3_PRODUT,"B1_SEGUM" ),"")'
	MsUnLock()
EndIf

If DbSeek("AF3_SIMBMO")
	RecLock("SX3",.F.)
	SX3->X3_RELACAO	:= 'If(ALTERA,SuperGetMv("MV_SIMB"+AllTrim(Str(M->AF3_MOEDA,2,0))),"")'
	MsUnLock()
EndIf

If !DbSeek("AF3_FATOR") 

	SX3->(DbSetOrder(1))
	SX3->(DbSeek("AF3"))
	aRecnos	:= {}
	cOrdem	:= ""

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Encontra a ordem para o campo, armazenando a ordem³
	//³que deve ser a mais proxima para sua exibicao     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !SX3->(Eof()) .AND. SX3->X3_ARQUIVO == "AF3"
		
		AAdd(aRecnos,SX3->(Recno()))
		
		If AllTrim(SX3->X3_CAMPO) == "AF3_QUANT"
			cOrdRef	:= SX3->X3_ORDEM
		EndIf
		
		If SX3->X3_ORDEM > cOrdem
			cOrdem := SX3->X3_ORDEM
		EndIf
		
		SX3->(DbSkip())
		
	End 

	cOrdem := Soma1(cOrdem,2)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Troca a ordem dos campos que ficarao apos o campo³
	//³criado                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For i := Len(aRecnos) to 1 Step -1
		
		SX3->(DbGoTo(aRecnos[i]))
		
		If SX3->X3_ORDEM <= cOrdRef
			Exit
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se o campo puder ser movido, troca a sua ordem³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If VerByte(SX3->X3_RESERV,6)
			cOrdBkp	:= SX3->X3_ORDEM
			RecLock("SX3",.F.)
			Replace SX3->X3_ORDEM With cOrdem
			MsUnLock()
			cOrdem := cOrdBkp
		EndIf

	Next i
	
	aAdd(aSX3,{	"AF3",;								//Arquivo
				cOrdem,;							//Ordem
				"AF3_FATOR",;						//Campo
				"N",;								//Tipo
				12,;								//Tamanho
				4,;									//Decimal
				"Fator",;						    //Titulo
				"Fator",;				  		   	//Titulo SPA
				"Fator",;		    	   			//Titulo ENG
				"Fator multiplicador",;	 			//Descricao
				"Fator multiplicador",;				//Descricao SPA
				"Fator multiplicador",;	   			//Descricao ENG
				"@E 999,999.9999",;					//Picture
				"Ft531VlFat()",;					//VALID
				cUsadoObr,;							//USADO
				"",;								//RELACAO
				"",;								//F3
				1,;									//NIVEL
				cReservObr,;						//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"S",;								//PROPRI
				"N",;								//BROWSE
				"",;								//VISUAL
				"",;								//CONTEXT
				"S",;								//OBRIGAT
				"",;								//VLDUSER
				"",;								//CBOX
				"",;								//CBOX SPA
				"",;								//CBOX ENG
				"",;								//PICTVAR
				"",;								//WHEN
				"",;								//INIBRW
				"",;								//SXG
				"",;								//FOLDER
				"S",;								//PYME
				"",;								//CONDSQL
				"",;								//CHKSQL
				"N",;								//IDXSRV
				"N",;								//ORTOGRA
				"N" })								//IDXFLD 
	//Help do Campo
	aPHelpPor := {"Fator de multiplicacao pelo total de componentes"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAF3_FATOR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndIf

//
// Tabela ADR // Componentes
//
aAdd(aSX3,{	"ADR",;								//Arquivo
			"01",;								//Ordem
			"ADR_FILIAL",;						//Campo
			"C",;								//Tipo
			FWGETTAMFILIAL ,;						//Tamanho
			0,;									//Decimal
			"Filial",;						    //Titulo
			"Filial",;						   	//Titulo SPA
			"Filial",;			    			//Titulo ENG
			"Filial",;							//Descricao
			"Filial",;							//Descricao SPA
			"Filial",;							//Descricao ENG
			"@!",;								//Picture
			"",;								//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservNao,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"V",;								//VISUAL
			"R",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Filial"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

aAdd(aSX3,{	"ADR",;								//Arquivo
			"02",;								//Ordem
			"ADR_CODIGO",;						//Campo
			"C",;								//Tipo
			6,;									//Tamanho
			0,;									//Decimal
			"Codigo",;						    //Titulo
			"Codigo",;						    //Titulo
			"Codigo",;						    //Titulo
			"Codigo do componente",;		    //Titulo
			"Codigo do componente",;		    //Titulo
			"Codigo do componente",;		    //Titulo
			"@!",;								//Picture
			"ExistChav('ADR').And.FreeForUse('ADR')",;	//VALID
			cUsadoObr,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"S",;								//BROWSE
			"A",;								//VISUAL
			"R",;								//CONTEXT
			"S",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"INCLUI",;							//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD
//Help do Campo
aPHelpPor := {"Codigo do componente"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_CODIGO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aAdd(aSX3,{	"ADR",;								//Arquivo
			"03",;								//Ordem
			"ADR_DESCRI",;						//Campo
			"C",;								//Tipo
			30,;								//Tamanho
			0,;									//Decimal
			"Descricao",;					    //Titulo
			"Descricao",;					    //Titulo
			"Descricao",;					    //Titulo
			"Descr. do domponente",;		    //Titulo
			"Descr. do componente",;		    //Titulo
			"Descr. do componente",;		    //Titulo
			"@!",;								//Picture
			"",; 								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"S",;								//BROWSE
			"A",;								//VISUAL
			"R",;								//CONTEXT
			"S",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;	 							//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD
//Help do Campo
aPHelpPor := {"Descricao do componente"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_DESCRI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)


//
// Tabela ADS // Tipos de Tarefas
//
aAdd(aSX3,{	"ADS",;								//Arquivo
			"01",;								//Ordem
			"ADS_FILIAL",;						//Campo
			"C",;								//Tipo
			FWGETTAMFILIAL ,;						//Tamanho
			0,;									//Decimal
			"Filial",;						    //Titulo
			"Filial",;						   	//Titulo SPA
			"Filial",;			    			//Titulo ENG
			"Filial",;							//Descricao
			"Filial",;							//Descricao SPA
			"Filial",;							//Descricao ENG
			"@!",;								//Picture
			"",;								//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservNao,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"V",;								//VISUAL
			"R",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Filial"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADS_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

aAdd(aSX3,{	"ADS",;								//Arquivo
			"02",;								//Ordem
			"ADS_CODIGO",;						//Campo
			"C",;								//Tipo
			6,;									//Tamanho
			0,;									//Decimal
			"Codigo",;						    //Titulo
			"Codigo",;						    //Titulo
			"Codigo",;						    //Titulo
			"Codigo da Tarefa",;			    //Titulo
			"Codigo da Tarefa",;			    //Titulo
			"Codigo da Tarefa",;			    //Titulo
			"@!",;								//Picture
			"ExistChav('ADS').And.FreeForUse('ADS')",;	//VALID
			cUsadoObr,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"S",;								//BROWSE
			"A",;								//VISUAL
			"R",;								//CONTEXT
			"S",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"INCLUI",;							//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD
//Help do Campo
aPHelpPor := {"Codigo da tarefa"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADS_CODIGO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aAdd(aSX3,{	"ADS",;								//Arquivo
			"03",;								//Ordem
			"ADS_DESCRI",;						//Campo
			"C",;								//Tipo
			100,;								//Tamanho
			0,;									//Decimal
			"Descricao",;					    //Titulo
			"Descricao",;					    //Titulo
			"Descricao",;					    //Titulo
			"Descr. da tarefa",;			    //Titulo
			"Descr. da tarefa",;		    	//Titulo
			"Descr. da tarefa",;		   		//Titulo
			"@!",;								//Picture
			"",; 								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"S",;								//BROWSE
			"A",;								//VISUAL
			"R",;								//CONTEXT
			"S",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;	 							//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD
//Help do Campo
aPHelpPor := {"Descricao da tarefa"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADS_DESCRI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//
// Tabela ADT // Amarracao Componente X Tarefa
//
aAdd(aSX3,{	"ADT",;								//Arquivo
			"01",;								//Ordem
			"ADT_FILIAL",;						//Campo
			"C",;								//Tipo
			FWGETTAMFILIAL ,;						//Tamanho
			0,;									//Decimal
			"Filial",;						    //Titulo
			"Filial",;						   	//Titulo SPA
			"Filial",;			    			//Titulo ENG
			"Filial",;							//Descricao
			"Filial",;							//Descricao SPA
			"Filial",;							//Descricao ENG
			"@!",;								//Picture
			"",;								//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservNao,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"V",;								//VISUAL
			"R",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Filial"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADT_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

aAdd(aSX3,{	"ADT",;								//Arquivo
			"02",;								//Ordem
			"ADT_CODTAR",;						//Campo
			"C",;								//Tipo
			6,;									//Tamanho
			0,;									//Decimal
			"Tarefa",;						    //Titulo
			"Tarefa",;						    //Titulo
			"Tarefa",;						    //Titulo
			"Codigo da Tarefa",;			    //Titulo
			"Codigo da Tarefa",;			    //Titulo
			"Codigo da Tarefa",;			    //Titulo
			"@!",;								//Picture
			"",;								//VALID
			cUsadoObr,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"S",;								//BROWSE
			"V",;								//VISUAL
			"R",;								//CONTEXT
			"S",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			".F.",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD
//Help do Campo
aPHelpPor := {"Codigo da tarefa"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADT_CODTAR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aAdd(aSX3,{	"ADT",;								//Arquivo
			"03",;								//Ordem
			"ADT_DSCTAR",;						//Campo
			"C",;								//Tipo
			30,;								//Tamanho
			0,;									//Decimal
			"Descricao",;					    //Titulo
			"Descricao",;					    //Titulo
			"Descricao",;					    //Titulo
			"Descr. da tarefa",;			    //Titulo
			"Descr. da tarefa",;		    	//Titulo
			"Descr. da tarefa",;		   		//Titulo
			"@!",;								//Picture
			"",; 								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"S",;								//BROWSE
			"V",;								//VISUAL
			"V",;								//CONTEXT
			"N",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;	 							//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD
//Help do Campo
aPHelpPor := {"Descricao da tarefa"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADT_DSCTAR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aAdd(aSX3,{	"ADT",;								//Arquivo
			"04",;								//Ordem
			"ADT_CODCMP",;						//Campo
			"C",;								//Tipo
			6,;									//Tamanho
			0,;									//Decimal
			"Componente",;					    //Titulo
			"Componente",;					    //Titulo
			"Componente",;					    //Titulo
			"Cod. Componente",;				    //Titulo
			"Cod. Componente",;		 		    //Titulo
			"Cod. Componente",;		 		    //Titulo
			"@!",;								//Picture
			"ExistCpo('ADR')",;					//VALID
			cUsadoObr,;							//USADO
			"",;								//RELACAO
			"ADR",;								//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"S",;								//BROWSE
			"A",;								//VISUAL
			"R",;								//CONTEXT
			"S",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD
//Help do Campo
aPHelpPor := {"Codigo do componente"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADT_CODCMP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aAdd(aSX3,{	"ADT",;								//Arquivo
			"05",;								//Ordem
			"ADT_DSCCMP",;						//Campo
			"C",;								//Tipo
			30,;								//Tamanho
			0,;									//Decimal
			"Descricao",;					    //Titulo
			"Descricao",;					    //Titulo
			"Descricao",;					    //Titulo
			"Descr.componente",;			    //Titulo
			"Descr.componente",;		    	//Titulo
			"Descr.componente",;		   		//Titulo
			"@!",;								//Picture
			"",; 								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"S",;								//BROWSE
			"V",;								//VISUAL
			"V",;								//CONTEXT
			"N",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;	 							//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD
//Help do Campo
aPHelpPor := {"Descricao do componente"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADT_DSCCMP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)    

//
// Tabela ADU // Itens de complexidade
//
aAdd(aSX3,{	"ADU",;								//Arquivo
			"01",;								//Ordem
			"ADU_FILIAL",;						//Campo
			"C",;								//Tipo
			FWGETTAMFILIAL ,;						//Tamanho
			0,;									//Decimal
			"Filial",;						    //Titulo
			"Filial",;						   	//Titulo SPA
			"Filial",;			    			//Titulo ENG
			"Filial",;							//Descricao
			"Filial",;							//Descricao SPA
			"Filial",;							//Descricao ENG
			"@!",;								//Picture
			"",;								//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservNao,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"V",;								//VISUAL
			"R",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Filial"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADU_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

aAdd(aSX3,{	"ADU",;								//Arquivo
			"02",;								//Ordem
			"ADU_CODCMP",;						//Campo
			"C",;								//Tipo
			6,;									//Tamanho
			0,;									//Decimal
			"Componente",;					    //Titulo
			"Componente",;	 				   	//Titulo SPA
			"Componente",;		    			//Titulo ENG
			"Cod.Componente",;					//Descricao
			"Cod.Componente",;					//Descricao SPA
			"Cod.Componente",;					//Descricao ENG
			"@!",;								//Picture
			"",;								//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservNao,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"V",;								//VISUAL
			"R",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Codigo do componente"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADU_CODCMP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

aAdd(aSX3,{	"ADU",;								//Arquivo
			"03",;								//Ordem
			"ADU_ITEM",;						//Campo
			"C",;								//Tipo
			2,;									//Tamanho
			0,;									//Decimal
			"Item",;						    //Titulo
			"Item",;						   	//Titulo SPA
			"Item",;			    			//Titulo ENG
			"Item",;							//Descricao
			"Item",;							//Descricao SPA
			"Item",;							//Descricao ENG
			"@!",;								//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"V",;								//VISUAL
			"R",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Item"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADU_ITEM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)    

aAdd(aSX3,{	"ADU",;								//Arquivo
			"04",;								//Ordem
			"ADU_DESC",;						//Campo
			"C",;								//Tipo
			30,;								//Tamanho
			0,;									//Decimal
			"Descricao",;					    //Titulo
			"Descricao",;					   	//Titulo SPA
			"Descricao",;		    			//Titulo ENG
			"Desc. do item",;					//Descricao
			"Desc. do item",;					//Descricao SPA
			"Desc. do item",;					//Descricao ENG
			"",;								//Picture
			"",;								//VALID
			cUsadoObr,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"A",;								//VISUAL
			"R",;								//CONTEXT
			"S",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Descricao do item"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADU_DESC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aAdd(aSX3,{	"ADU",;								//Arquivo
			"05",;								//Ordem
			"ADU_QUANT",;						//Campo
			"N",;								//Tipo
			12,;								//Tamanho
			4,;									//Decimal
			"Quantidade",;					    //Titulo
			"Quantidade",;					   	//Titulo SPA
			"Quantidade",;		    			//Titulo ENG
			"Fator da Operacao",;				//Descricao
			"Fator da Operacao",;				//Descricao SPA
			"Fator da Operacao",;				//Descricao ENG
			"@E 999,999.9999",;					//Picture
			"Positivo()",;						//VALID
			cUsadoObr,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"A",;								//VISUAL
			"R",;								//CONTEXT
			"S",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Fator da Operacao"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADU_QUANT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

aAdd(aSX3,{	"ADU",;								//Arquivo
			"06",;								//Ordem
			"ADU_OPERA",;						//Campo
			"C",;								//Tipo
			1,; 								//Tamanho
			0,;									//Decimal
			"Operacao",;					    //Titulo
			"Operacao",;					   	//Titulo SPA
			"Operacao",;		    			//Titulo ENG
			"Operacao",;		  				//Descricao
			"Operacao",;		   	 			//Descricao SPA
			"Operacao",;	   		   			//Descricao ENG
			"",;								//Picture
			"Pertence('1234')",;				//VALID
			cUsadoObr,;							//USADO
			"'1'",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"A",;								//VISUAL
			"R",;								//CONTEXT
			"S",;								//OBRIGAT
			"",;								//VLDUSER
			"1=Soma;2=Subtrai",;				//CBOX
			"1=Soma;2=Subtrai",;				//CBOX SPA
			"1=Soma;2=Subtrai",;				//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Operador"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADU_OPERA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

                                                        
aAdd(aSX3,{	"ADU",;								//Arquivo
			"07",;								//Ordem
			"ADU_IMPRES",;						//Campo
			"C",;								//Tipo
			1,; 								//Tamanho
			0,;									//Decimal
			"Impresso",;					    //Titulo
			"Impresso",;					   	//Titulo SPA
			"Impresso",;		    			//Titulo ENG
			"Impresso na proposta",;			//Descricao
			"Impresso na proposta",; 			//Descricao SPA
			"Impresso na proposta",;   			//Descricao ENG
			"",;								//Picture
			"Pertence('12')",;					//VALID
			cUsadoObr,;							//USADO
			"'2'",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"A",;								//VISUAL
			"R",;								//CONTEXT
			"S",;								//OBRIGAT
			"",;								//VLDUSER
			"1=Sim;2=Nao",;						//CBOX
			"1=Sim;2=Nao",;						//CBOX SPA
			"1=Sim;2=Nao",;						//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Indica se este item deve ser impresso na proposta"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADU_IMPRES",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)    

aAdd(aSX3,{	"ADU",;								//Arquivo
			"08",;								//Ordem
			"ADU_IMPMEM",;						//Campo
			"C",;								//Tipo
			1,; 								//Tamanho
			0,;									//Decimal
			"Impr.Memo",;					    //Titulo
			"Impr.Memo",;					   	//Titulo SPA
			"Impr.Memo",;		    			//Titulo ENG
			"Imprime Memo na proposta",;		//Descricao
			"Imprime Memo na proposta",; 		//Descricao SPA
			"Imprime Memo na proposta",;   		//Descricao ENG
			"",;								//Picture
			"Pertence('12')",;					//VALID
			cUsadoObr,;							//USADO
			"'2'",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"A",;								//VISUAL
			"R",;								//CONTEXT
			"S",;								//OBRIGAT
			"",;								//VLDUSER
			"1=Sim;2=Nao",;						//CBOX
			"1=Sim;2=Nao",;						//CBOX SPA
			"1=Sim;2=Nao",;						//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Indica se o Memo deve ser impresso na proposta"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADU_IMPMEM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aAdd(aSX3,{	"ADU",;								//Arquivo
			"09",;								//Ordem
			"ADU_CODMEM",;						//Campo
			"C",;								//Tipo
			6,; 								//Tamanho
			0,;									//Decimal
			"Cod.Memo",;					    //Titulo
			"Cod.Memo",;					   	//Titulo SPA
			"Cod.Memo",;		    			//Titulo ENG
			"Cod.Memo",;	  					//Descricao
			"Cod.Memo",; 	 					//Descricao SPA
			"Cod.Memo",;  						//Descricao ENG
			"",;								//Picture
			"",;								//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservNao,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"V",;								//VISUAL
			"R",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 

aAdd(aSX3,{	"ADU",;								//Arquivo
			"10",;								//Ordem
			"ADU_MEMO",;						//Campo
			"M",;								//Tipo
			60,; 								//Tamanho
			0,;									//Decimal
			"Complemento",;					    //Titulo
			"Complemento",;					   	//Titulo SPA
			"Complemento",;		    			//Titulo ENG
			"Complemento de informacao",;		//Descricao
			"Complemento de informacao",; 		//Descricao SPA
			"Complemento de informacao",;  		//Descricao ENG
			"",;								//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			"If(!INCLUI,MSMM(ADU->ADU_CODMEM),'')",;//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"A",;								//VISUAL
			"V",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Indica se o Memo deve ser impresso na proposta"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADU_IMPMEM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 


///////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Tabela ADV // Componentes da composicao                                                                       //
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////
aAdd(aSX3,{	"ADV",;								//Arquivo
			"01",;								//Ordem
			"ADV_FILIAL",;						//Campo
			"C",;								//Tipo
			FWGETTAMFILIAL ,;						//Tamanho
			0,;									//Decimal
			"Filial",;						    //Titulo
			"Filial",;						   	//Titulo SPA
			"Filial",;			    			//Titulo ENG
			"Filial",;							//Descricao
			"Filial",;							//Descricao SPA
			"Filial",;							//Descricao ENG
			"@!",;								//Picture
			"",;								//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservNao,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"V",;								//VISUAL
			"R",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Filial"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADV_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

aAdd(aSX3,{	"ADV",;								//Arquivo
			"02",;								//Ordem
			"ADV_COMPOS",;						//Campo
			"C",;								//Tipo
			10,;								//Tamanho
			0,;									//Decimal
			"Composicao",;						//Titulo
			"Composicao",;						//Titulo
			"Composicao",;						//Titulo
			"Cod. Composicao",;				    //Titulo
			"Cod. Composicao",;		 		    //Titulo
			"Cod. Composicao",;				    //Titulo
			"@!",;								//Picture
			"",;								//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservNao,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"S",;								//BROWSE
			"",;								//VISUAL
			"",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD
//Help do Campo
aPHelpPor := {"Codigo da composicao"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADV_COMPOS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aAdd(aSX3,{	"ADV",;								//Arquivo
			"03",;								//Ordem
			"ADV_ITEM",;						//Campo
			"C",;								//Tipo
			2,;									//Tamanho
			0,;									//Decimal
			"Item",;							//Titulo
			"Item",;							//Titulo
			"Item",;							//Titulo
			"Num. do Item",;				    //Titulo
			"Num. do Item",;		 		    //Titulo
			"Num. do Item",;				    //Titulo
			"@!",;								//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"S",;								//BROWSE
			"V",;								//VISUAL
			"R",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			".F.",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD
//Help do Campo
aPHelpPor := {"Numero do item"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADV_ITEM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aAdd(aSX3,{	"ADV",;								//Arquivo
			"04",;								//Ordem
			"ADV_CODCMP",;						//Campo
			"C",;								//Tipo
			6,;									//Tamanho
			0,;									//Decimal
			"Componente",;					    //Titulo
			"Componente",;					    //Titulo
			"Componente",;					    //Titulo
			"Cod. Componente",;				    //Titulo
			"Cod. Componente",;		 		    //Titulo
			"Cod. Componente",;		 		    //Titulo
			"@!",;								//Picture
			"PA010COMPO()",;					//VALID
			cUsadoObr,;							//USADO
			"",;								//RELACAO
			"ADR2",;							//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"S",;								//BROWSE
			"A",;								//VISUAL
			"R",;								//CONTEXT
			"S",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD
//Help do Campo
aPHelpPor := {"Codigo do componente"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADV_CODCMP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aAdd(aSX3,{	"ADV",;								//Arquivo
			"05",;								//Ordem
			"ADV_DSCCMP",;						//Campo
			"C",;								//Tipo
			30,;									//Tamanho
			0,;									//Decimal
			"Descricao",;					    //Titulo
			"Descricao",;					    //Titulo
			"Descricao",;					    //Titulo
			"Descricao",;				   		//Titulo
			"Descricao",;		 		   	 	//Titulo
			"Descricao",;		 		   	 	//Titulo
			"",;								//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			'',;   								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"S",;								//BROWSE
			"V",;								//VISUAL
			"V",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD
//Help do Campo
aPHelpPor := {"Descricao do componente"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADV_DSCCMP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
                                                              
aAdd(aSX3,{	"ADV",;								//Arquivo
			"06",;								//Ordem
			"ADV_ITCOMP",;						//Campo
			"C",;								//Tipo
			2,;									//Tamanho
			0,;									//Decimal
			"It.Complex.",;					    //Titulo
			"It.Complex.",;					    //Titulo
			"It.Complex.",;					    //Titulo
			"Item de Complexidade",;		    //Titulo
			"Item de Complexidade",; 		    //Titulo
			"Item de Complexidade",; 		    //Titulo
			"@!",;								//Picture
			"PA010ITCOM()",;					//VALID
			cUsadoObr,;							//USADO
			"",;								//RELACAO
			"ADU",;								//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"S",;								//BROWSE
			"A",;								//VISUAL
			"R",;								//CONTEXT
			"S",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD
//Help do Campo
aPHelpPor := {"Item de complexidade"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADV_ITCOMP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

aAdd(aSX3,{	"ADV",;								//Arquivo
			"07",;								//Ordem
			"ADV_DSCITE",;						//Campo
			"C",;								//Tipo
			30,;								//Tamanho
			0,;									//Decimal
			"Descri.Item",;					    //Titulo
			"Descri.Item",;					    //Titulo
			"Descri.Item",;					    //Titulo
			"Descricao do Item",;		   		//Titulo
			"Descricao do Item",;		   	 	//Titulo
			"Descricao do Item",;		   	 	//Titulo
			"",;								//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			'',;   								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"S",;								//BROWSE
			"V",;								//VISUAL
			"V",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD
//Help do Campo
aPHelpPor := {"Descricao do item"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADV_DSCITE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

aAdd(aSX3,{	"ADV",;								//Arquivo
			"08",;								//Ordem
			"ADV_QUANT",;						//Campo
			"N",;								//Tipo
			12,;								//Tamanho
			4,;									//Decimal
			"Quantidade",;					    //Titulo
			"Quantidade",;					   	//Titulo SPA
			"Quantidade",;		    			//Titulo ENG
			"Fator da Operacao",;				//Descricao
			"Fator da Operacao",;				//Descricao SPA
			"Fator da Operacao",;				//Descricao ENG
			"@E 999,999.9999",;					//Picture
			"Positivo()",;						//VALID
			cUsadoObr,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"A",;								//VISUAL
			"R",;								//CONTEXT
			"S",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Fator da Operacao"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADV_QUANT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)     

aAdd(aSX3,{	"ADV",;								//Arquivo
			"09",;								//Ordem
			"ADV_OPERA",;						//Campo
			"C",;								//Tipo
			1,; 								//Tamanho
			0,;									//Decimal
			"Operacao",;					    //Titulo
			"Operacao",;					   	//Titulo SPA
			"Operacao",;		    			//Titulo ENG
			"Operacao",;		  				//Descricao
			"Operacao",;		   	 			//Descricao SPA
			"Operacao",;	   		   			//Descricao ENG
			"",;								//Picture
			"Pertence('1234')",;				//VALID
			cUsadoObr,;							//USADO
			"'1'",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"A",;								//VISUAL
			"R",;								//CONTEXT
			"S",;								//OBRIGAT
			"",;								//VLDUSER
			"1=Soma;2=Subtrai",;				//CBOX
			"1=Soma;2=Subtrai",;				//CBOX SPA
			"1=Soma;2=Subtrai",;				//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Operador"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADV_OPERA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
                                                            
aAdd(aSX3,{	"ADV",;								//Arquivo
			"10",;								//Ordem
			"ADV_IMPRES",;						//Campo
			"C",;								//Tipo
			1,; 								//Tamanho
			0,;									//Decimal
			"Impresso",;					    //Titulo
			"Impresso",;					   	//Titulo SPA
			"Impresso",;		    			//Titulo ENG
			"Impresso na proposta",;			//Descricao
			"Impresso na proposta",; 			//Descricao SPA
			"Impresso na proposta",;   			//Descricao ENG
			"",;								//Picture
			"Pertence('12')",;					//VALID
			cUsadoObr,;							//USADO
			"'2'",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"A",;								//VISUAL
			"R",;								//CONTEXT
			"S",;								//OBRIGAT
			"",;								//VLDUSER
			"1=Sim;2=Nao",;						//CBOX
			"1=Sim;2=Nao",;						//CBOX SPA
			"1=Sim;2=Nao",;						//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Indica se este item deve ser impresso na proposta"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADV_IMPRES",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)    

aAdd(aSX3,{	"ADV",;								//Arquivo
			"11",;								//Ordem
			"ADV_IMPMEM",;						//Campo
			"C",;								//Tipo
			1,; 								//Tamanho
			0,;									//Decimal
			"Impr.Memo",;					    //Titulo
			"Impr.Memo",;					   	//Titulo SPA
			"Impr.Memo",;		    			//Titulo ENG
			"Imprime Memo na proposta",;		//Descricao
			"Imprime Memo na proposta",; 		//Descricao SPA
			"Imprime Memo na proposta",;   		//Descricao ENG
			"",;								//Picture
			"Pertence('12')",;					//VALID
			cUsadoObr,;							//USADO
			"'2'",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"A",;								//VISUAL
			"R",;								//CONTEXT
			"S",;								//OBRIGAT
			"",;								//VLDUSER
			"1=Sim;2=Nao",;						//CBOX
			"1=Sim;2=Nao",;						//CBOX SPA
			"1=Sim;2=Nao",;						//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Indica se o Memo deve ser impresso na proposta"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADV_IMPMEM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aAdd(aSX3,{	"ADV",;								//Arquivo
			"12",;								//Ordem
			"ADV_CODMEM",;						//Campo
			"C",;								//Tipo
			6,; 								//Tamanho
			0,;									//Decimal
			"Cod.Memo",;					    //Titulo
			"Cod.Memo",;					   	//Titulo SPA
			"Cod.Memo",;		    			//Titulo ENG
			"Cod.Memo",;	  					//Descricao
			"Cod.Memo",; 	 					//Descricao SPA
			"Cod.Memo",;  						//Descricao ENG
			"",;								//Picture
			"",;								//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservNao,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"V",;								//VISUAL
			"R",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 

aAdd(aSX3,{	"ADV",;								//Arquivo
			"13",;								//Ordem
			"ADV_MEMO",;						//Campo
			"M",;								//Tipo
			60,; 								//Tamanho
			0,;									//Decimal
			"Complemento",;					    //Titulo
			"Complemento",;					   	//Titulo SPA
			"Complemento",;		    			//Titulo ENG
			"Complemento de informacao",;		//Descricao
			"Complemento de informacao",; 		//Descricao SPA
			"Complemento de informacao",;  		//Descricao ENG
			"",;								//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			"If(!INCLUI,MSMM(ADV->ADV_CODMEM),'')",;//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"A",;								//VISUAL
			"V",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Indica se o Memo deve ser impresso na proposta"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADV_IMPMEM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

///////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Tabela ADX // Componentes da composicao                                                                       //
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////

aAdd(aSX3,{	"ADX",;								//Arquivo
			"01",;								//Ordem
			"ADX_FILIAL",;						//Campo
			"C",;								//Tipo
			FWGETTAMFILIAL ,;						//Tamanho
			0,;									//Decimal
			"Filial",;						    //Titulo
			"Filial",;						   	//Titulo SPA
			"Filial",;			    			//Titulo ENG
			"Filial",;							//Descricao
			"Filial",;							//Descricao SPA
			"Filial",;							//Descricao ENG
			"@!",;								//Picture
			"",;								//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservNao,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"",;								//VISUAL
			"",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD

aAdd(aSX3,{	"ADX",;								//Arquivo
			"02",;								//Ordem
			"ADX_ORCAME",;						//Campo
			"C",;								//Tipo
			10,;								//Tamanho
			0,;									//Decimal
			"Pre-Projeto",;					    //Titulo
			"Pre-Projeto",;					    //Titulo
			"Pre-Projeto",;					    //Titulo
			"Cod. Pre-Projeto",;				//Titulo
			"Cod. Pre-Projeto",;				//Titulo
			"Cod. Pre-Projeto",;				//Titulo
			"@!",;								//Picture
			'',;								//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservNao,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"",;								//VISUAL
			"",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD

aAdd(aSX3,{	"ADX",;								//Arquivo
			"03",;								//Ordem
			"ADX_TAREFA",;						//Campo
			"C",;								//Tipo
			12,;								//Tamanho
			0,;									//Decimal
			"Tarefa",;						    //Titulo
			"Tarefa",;						    //Titulo
			"Tarefa",;						    //Titulo
			"Tarefa",;						    //Titulo
			"Tarefa",;						    //Titulo
			"Tarefa",;						    //Titulo
			"@!",;								//Picture
			"",;								//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservNao,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"",;								//VISUAL
			"",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"014",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD

aAdd(aSX3,{	"ADX",;								//Arquivo
			"04",;								//Ordem
			"ADX_ITEM",;						//Campo
			"C",;								//Tipo
			2,;									//Tamanho
			0,;									//Decimal
			"Item",;							//Titulo
			"Item",;							//Titulo
			"Item",;							//Titulo
			"Num. do Item",;				    //Titulo
			"Num. do Item",;		 		    //Titulo
			"Num. do Item",;				    //Titulo
			"@!",;								//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"S",;								//BROWSE
			"V",;								//VISUAL
			"R",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			".F.",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD
//Help do Campo
aPHelpPor := {"Numero do item"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADX_ITEM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aAdd(aSX3,{	"ADX",;								//Arquivo
			"05",;								//Ordem
			"ADX_CODCMP",;						//Campo
			"C",;								//Tipo
			6,;									//Tamanho
			0,;									//Decimal
			"Componente",;					    //Titulo
			"Componente",;					    //Titulo
			"Componente",;					    //Titulo
			"Cod. Componente",;				    //Titulo
			"Cod. Componente",;		 		    //Titulo
			"Cod. Componente",;		 		    //Titulo
			"@!",;								//Picture
			"",;								//VALID
			cUsadoObr,;							//USADO
			"",;								//RELACAO
			"ADR3",;							//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"S",;								//BROWSE
			"A",;								//VISUAL
			"R",;								//CONTEXT
			"S",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD
//Help do Campo
aPHelpPor := {"Codigo do componente"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADX_CODCMP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aAdd(aSX3,{	"ADX",;								//Arquivo
			"06",;								//Ordem
			"ADX_DSCCMP",;						//Campo
			"C",;								//Tipo
			30,;									//Tamanho
			0,;									//Decimal
			"Descricao",;					    //Titulo
			"Descricao",;					    //Titulo
			"Descricao",;					    //Titulo
			"Descricao",;				   		//Titulo
			"Descricao",;		 		   	 	//Titulo
			"Descricao",;		 		   	 	//Titulo
			"",;								//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			'',;   								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"S",;								//BROWSE
			"V",;								//VISUAL
			"V",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD
//Help do Campo
aPHelpPor := {"Descricao do componente"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADX_DSCCMP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
                                                              
aAdd(aSX3,{	"ADX",;								//Arquivo
			"07",;								//Ordem
			"ADX_ITCOMP",;						//Campo
			"C",;								//Tipo
			2,;									//Tamanho
			0,;									//Decimal
			"It.Complex.",;					    //Titulo
			"It.Complex.",;					    //Titulo
			"It.Complex.",;					    //Titulo
			"Item de Complexidade",;		    //Titulo
			"Item de Complexidade",; 		    //Titulo
			"Item de Complexidade",; 		    //Titulo
			"@!",;								//Picture
			"",;								//VALID
			cUsadoObr,;							//USADO
			"",;								//RELACAO
			"ADU2",;							//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"S",;								//BROWSE
			"A",;								//VISUAL
			"R",;								//CONTEXT
			"S",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD
//Help do Campo
aPHelpPor := {"Item de complexidade"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADX_ITCOMP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

aAdd(aSX3,{	"ADX",;								//Arquivo
			"08",;								//Ordem
			"ADX_DSCITE",;						//Campo
			"C",;								//Tipo
			30,;								//Tamanho
			0,;									//Decimal
			"Descri.Item",;					    //Titulo
			"Descri.Item",;					    //Titulo
			"Descri.Item",;					    //Titulo
			"Descricao do Item",;		   		//Titulo
			"Descricao do Item",;		   	 	//Titulo
			"Descricao do Item",;		   	 	//Titulo
			"",;								//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			'',;   								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"S",;								//BROWSE
			"V",;								//VISUAL
			"V",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD
//Help do Campo
aPHelpPor := {"Descricao do item"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADX_DSCITE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

aAdd(aSX3,{	"ADX",;								//Arquivo
			"09",;							//Ordem
			"ADX_QTDORI",;						//Campo
			"N",;								//Tipo
			12,;								//Tamanho
			4,;									//Decimal
			"Qtd.Modelo",;					    //Titulo
			"Qtd.Modelo",;					    //Titulo
			"Qtd.Modelo",;					    //Titulo
			"Qtd. original do modelo",;			//Titulo
			"Qtd. original do modelo",;		    //Titulo
			"Qtd. original do modelo",;		    //Titulo
			"@E 9,999,999.9999",;				//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			0,;									//NIVEL
			cReservOpc,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"",;								//PROPRI
			"N",;								//BROWSE
			"V",;								//VISUAL
			"R",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD
//Help do Campo
aPHelpPor := {"Qtd. original(modelo)"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADX_QTDORI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aAdd(aSX3,{	"ADX",;								//Arquivo
			"10",;								//Ordem
			"ADX_QUANT",;						//Campo
			"N",;								//Tipo
			12,;								//Tamanho
			4,;									//Decimal
			"Quantidade",;					    //Titulo
			"Quantidade",;					   	//Titulo SPA
			"Quantidade",;		    			//Titulo ENG
			"Fator da Operacao",;				//Descricao
			"Fator da Operacao",;				//Descricao SPA
			"Fator da Operacao",;				//Descricao ENG
			"@E 999,999.9999",;					//Picture
			"Positivo()",;						//VALID
			cUsadoObr,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"A",;								//VISUAL
			"R",;								//CONTEXT
			"S",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Fator da Operacao"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADX_QUANT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aAdd(aSX3,{	"ADX",;								//Arquivo
			"11",;								//Ordem
			"ADX_OPERA",;						//Campo
			"C",;								//Tipo
			1,; 								//Tamanho
			0,;									//Decimal
			"Operacao",;					    //Titulo
			"Operacao",;					   	//Titulo SPA
			"Operacao",;		    			//Titulo ENG
			"Operacao",;		  				//Descricao
			"Operacao",;		   	 			//Descricao SPA
			"Operacao",;	   		   			//Descricao ENG
			"",;								//Picture
			"Pertence('1234')",;				//VALID
			cUsadoObr,;							//USADO
			"'1'",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"A",;								//VISUAL
			"R",;								//CONTEXT
			"S",;								//OBRIGAT
			"",;								//VLDUSER
			"1=Soma;2=Subtrai",;				//CBOX
			"1=Soma;2=Subtrai",;				//CBOX SPA
			"1=Soma;2=Subtrai",;				//CBOX ENG
			"",;								//PICTVAR
			"lFt530Mod",;						//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Operador"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADX_OPERA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aAdd(aSX3,{	"ADX",;								//Arquivo
			"12",;								//Ordem
			"ADX_VALPER",;						//Campo
			"N",;								//Tipo
			12,;								//Tamanho
			4,;									//Decimal
			"Tot.Pergunta",;				    //Titulo
			"Tot.Pergunta",;				   	//Titulo SPA
			"Tot.Pergunta",;	    			//Titulo ENG
			"Valor das perguntas",;				//Descricao
			"Valor das perguntas",;				//Descricao SPA
			"Valor das perguntas",;				//Descricao ENG
			"@E 999,999.9999",;					//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"V",;								//VISUAL
			"",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Valor das perguntas"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor

PutHelp("PADX_VALPER",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aAdd(aSX3,{	"ADX",;								//Arquivo
			"13",;								//Ordem
			"ADX_IMPRES",;						//Campo
			"C",;								//Tipo
			1,; 								//Tamanho
			0,;									//Decimal
			"Impresso",;					    //Titulo
			"Impresso",;					   	//Titulo SPA
			"Impresso",;		    			//Titulo ENG
			"Impresso na proposta",;			//Descricao
			"Impresso na proposta",; 			//Descricao SPA
			"Impresso na proposta",;   			//Descricao ENG
			"",;								//Picture
			"Pertence('12')",;					//VALID
			cUsadoObr,;							//USADO
			"'2'",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"A",;								//VISUAL
			"R",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"1=Sim;2=Nao",;						//CBOX
			"1=Sim;2=Nao",;						//CBOX SPA
			"1=Sim;2=Nao",;						//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Indica se este item deve ser impresso na proposta"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADX_IMPRES",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)    

aAdd(aSX3,{	"ADX",;								//Arquivo
			"14",;								//Ordem
			"ADX_IMPMEM",;						//Campo
			"C",;								//Tipo
			1,; 								//Tamanho
			0,;									//Decimal
			"Impr.Memo",;					    //Titulo
			"Impr.Memo",;					   	//Titulo SPA
			"Impr.Memo",;		    			//Titulo ENG
			"Imprime Memo na proposta",;		//Descricao
			"Imprime Memo na proposta",; 		//Descricao SPA
			"Imprime Memo na proposta",;   		//Descricao ENG
			"",;								//Picture
			"Pertence('12')",;					//VALID
			cUsadoObr,;							//USADO
			"'2'",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"A",;								//VISUAL
			"R",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"1=Sim;2=Nao",;						//CBOX
			"1=Sim;2=Nao",;						//CBOX SPA
			"1=Sim;2=Nao",;						//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Indica se o Memo deve ser impresso na proposta"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADX_IMPMEM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aAdd(aSX3,{	"ADX",;								//Arquivo
			"15",;								//Ordem
			"ADX_CODMEM",;						//Campo
			"C",;								//Tipo
			6,; 								//Tamanho
			0,;									//Decimal
			"Cod.Memo",;					    //Titulo
			"Cod.Memo",;					   	//Titulo SPA
			"Cod.Memo",;		    			//Titulo ENG
			"Cod.Memo",;	  					//Descricao
			"Cod.Memo",; 	 					//Descricao SPA
			"Cod.Memo",;  						//Descricao ENG
			"",;								//Picture
			"",;								//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservNao,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"V",;								//VISUAL
			"R",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 


aAdd(aSX3,{	"ADX",;								//Arquivo
			"16",;								//Ordem
			"ADX_MEMO",;						//Campo
			"M",;								//Tipo
			60,; 								//Tamanho
			0,;									//Decimal
			"Complemento",;					    //Titulo
			"Complemento",;					   	//Titulo SPA
			"Complemento",;		    			//Titulo ENG
			"Complemento de informacao",;		//Descricao
			"Complemento de informacao",; 		//Descricao SPA
			"Complemento de informacao",;  		//Descricao ENG
			"",;								//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			"If(!INCLUI,MSMM(ADX->ADX_CODMEM),'')",;//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"A",;								//VISUAL
			"V",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Indica se o Memo deve ser impresso na proposta"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADX_IMPMEM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aAdd(aSX3,{	"ADX",;								//Arquivo
			"17",;								//Ordem
			"ADX_PROORI",;						//Campo
			"C",;								//Tipo
			10,;								//Tamanho
			0,;									//Decimal
			"Proc. Origem",;					    //Titulo
			"Proc. Origem",;					   	//Titulo SPA
			"Proc. Origem",;		    			//Titulo ENG
			"Processo Origem",;			//Descricao
			"Processo Origem",;			//Descricao SPA
			"Processo Origem",;			//Descricao ENG
			"@!",;							//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			0,;									//NIVEL
			cReservOpc,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"V",;								//VISUAL
			"R",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela AG6 - Relacionamento Perguntas X Processos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSX3,{	"AG6",;								//Arquivo
			"01",;								//Ordem
			"AG6_FILIAL",;						//Campo
			"C",;								//Tipo
			FWGETTAMFILIAL ,;						//Tamanho
			0,;									//Decimal
			"Filial",;						    //Titulo
			"Filial",;						   	//Titulo SPA
			"Filial",;			    			//Titulo ENG
			"Filial",;							//Descricao
			"Filial",;							//Descricao SPA
			"Filial",;							//Descricao ENG
			"@!",;								//Picture
			"",;								//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservNao,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"",;								//VISUAL
			"",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD

aAdd(aSX3,{	"AG6",;								//Arquivo
			"02",;								//Ordem
			"AG6_TIPO",;						//Campo
			"C",;								//Tipo
			1,;									//Tamanho
			0,;									//Decimal
			"Tipo",;						    //Titulo
			"Tipo",;						   	//Titulo SPA
			"Tipo",;			    			//Titulo ENG
			"Tipo do processo",;				//Descricao
			"Tipo do processo",;				//Descricao SPA
			"Tipo do processo",;				//Descricao ENG
			"@!",;								//Picture
			"Pertence('123')",;					//VALID
			cUsadoObr,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			0,;									//NIVEL
			cReservObr,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"V",;								//VISUAL
			"",;								//CONTEXT
			"S",;								//OBRIGAT
			"",;								//VLDUSER
			"1-Composicao;2-Modelo;3-Simulacao",;//CBOX
			"1-Composicao;2-Modelo;3-Simulacao",;//CBOX SPA
			"1-Composicao;2-Modelo;3-Simulacao",;//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD

aAdd(aSX3,{	"AG6",;								//Arquivo
			"03",;								//Ordem
			"AG6_CODPRO",;						//Campo
			"C",;								//Tipo
			10,;								//Tamanho
			0,;									//Decimal
			"Cod.Process",;					    //Titulo
			"Cod.Process",;					   	//Titulo SPA
			"Cod.Process",;		    			//Titulo ENG
			"Codigo do processo",;				//Descricao
			"Codigo do processo",;				//Descricao SPA
			"Codigo do processo",;				//Descricao ENG
			"@!",;								//Picture
			"",;								//VALID
			cUsadoObr,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			0,;									//NIVEL
			cReservObr,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"V",;								//VISUAL
			"",;								//CONTEXT
			"S",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD
 
aAdd(aSX3,{	"AG6",;								//Arquivo
			"04",;								//Ordem
			"AG6_LOCAL",;						//Campo
			"C",;								//Tipo
			12,;								//Tamanho
			0,;									//Decimal
			"Localizacao",;					    //Titulo
			"Localizacao",;					   	//Titulo SPA
			"Localizacao",;		    			//Titulo ENG
			"Localizacao da pergunta",;			//Descricao
			"Localizacao da pergunta",;			//Descricao SPA
			"Localizacao da pergunta",;			//Descricao ENG
			"@!",;								//Picture
			"",;								//VALID
			cUsadoObr,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			0,;									//NIVEL
			cReservObr,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"V",;								//VISUAL
			"",;								//CONTEXT
			"S",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD

aAdd(aSX3,{	"AG6",;								//Arquivo
			"05",;								//Ordem
			"AG6_CODPER",;						//Campo
			"C",;								//Tipo
			6,;							 		//Tamanho
			0,;									//Decimal
			"Pergunta",;					    //Titulo
			"Pergunta",;					   	//Titulo SPA
			"Pergunta",;		    			//Titulo ENG
			"Codigo da pergunta",;				//Descricao
			"Codigo da pergunta",;				//Descricao SPA
			"Codigo da pergunta",;				//Descricao ENG
			"@!",;								//Picture
			"ExistCpo('SKG')",;					//VALID
			cUsadoObr,;							//USADO
			"",;								//RELACAO
			"SKG3",;							//F3
			0,;									//NIVEL
			cReservObr,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"A",;								//VISUAL
			"",;								//CONTEXT
			"S",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD
			
aAdd(aSX3,{	"AG6",;								//Arquivo
			"06",;								//Ordem
			"AG6_DSCPER",;						//Campo
			"C",;								//Tipo
			80,;					 			//Tamanho
			0,;									//Decimal
			"Descricao",;					    //Titulo
			"Descricao",;					   	//Titulo SPA
			"Descricao",;		    			//Titulo ENG
			"Desrcicao da pergunta",;			//Descricao
			"Desrcicao da pergunta",;			//Descricao SPA
			"Desrcicao da pergunta",;			//Descricao ENG
			"@S50",;								//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			0,;									//NIVEL
			cReservOpc,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"V",;								//VISUAL
			"V",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD

aAdd(aSX3,{	"AG6",;								//Arquivo
			"07",;								//Ordem
			"AG6_RESP",;						//Campo
			"C",;								//Tipo
			60,;								//Tamanho
			0,;									//Decimal
			"Resposta",;					    //Titulo
			"Resposta",;					   	//Titulo SPA
			"Resposta",;		    			//Titulo ENG
			"Resposta da pergunta",;			//Descricao
			"Resposta da pergunta",;			//Descricao SPA
			"Resposta da pergunta",;			//Descricao ENG
			"@S30",;							//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			0,;									//NIVEL
			cReservOpc,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"V",;								//VISUAL
			"",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD

aAdd(aSX3,{	"AG6",;								//Arquivo
			"08",;								//Ordem
			"AG6_PROORI",;						//Campo
			"C",;								//Tipo
			10,;								//Tamanho
			0,;									//Decimal
			"Proc. Origem",;					    //Titulo
			"Proc. Origem",;					   	//Titulo SPA
			"Proc. Origem",;		    			//Titulo ENG
			"Processo Origem",;			//Descricao
			"Processo Origem",;			//Descricao SPA
			"Processo Origem",;			//Descricao ENG
			"@!",;							//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			0,;									//NIVEL
			cReservOpc,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"N",;								//BROWSE
			"V",;								//VISUAL
			"R",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"",;								//CBOX
			"",;								//CBOX SPA
			"",;								//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"S",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD





	

/******************************************************************************************
Grava informacoes do array no banco de dados
******************************************************************************************/
ProcRegua(Len(aSX3))

SX3->(DbSetOrder(2))	

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])
			lSX3	:= .T.
			If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			EndIf
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc("Atualizando Dicionario de Dados...") //
		Endif
	EndIf
Next i

If lSX3
	cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSX7  ³ Autor ³                       ³ Data ³30/Nov/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao GE                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AtuSX7()

Local aSX7   := {}					//Array que contera os dados dos gatilhos
Local aEstrut:= {}					//Array que contem a estrutura da tabela SX7
Local i      := 0					//Contador para laco
Local j      := 0					//Contador para laco
/*********************************************************************************************
Define a estrutura da tabela SX7
*********************************************************************************************/
aEstrut:= { "X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS",;
			"X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"} 
			
aadd(aSX7,{	"ADN_CODPER",;			 		//Campo
			"001",;							//Sequencia
			"ADM->ADM_DESCRI",;				//Regra
			"ADN_DESCRI",;      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"ADM",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('ADM')+M->ADN_CODPER",;//Chave
			"S",;							//Proprietario
			""})							//Condicao 

/*********************************************************************************************
Realiza a gravacao das informacoes do array na tabela SX7
*********************************************************************************************/
ProcRegua(Len(aSX7))

dbSelectArea("SX7")
SX7->(DbSetOrder(1))	
For i:= 1 To Len(aSX7)
	If !Empty(aSX7[i][1])
		If !Msseek(aSX7[i,1]+Space(10-Len(aSX7[i,1]))+aSX7[i,2])
			RecLock("SX7",.T.)
		Else	
			RecLock("SX7",.F.)
		Endif	
		For j:=1 To Len(aSX7[i])
			If !Empty(FieldName(FieldPos(aEstrut[j])))
				FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Gatilhos...")
	EndIf
Next i

Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSIX    ³ Autor ³                       ³ Data ³30/Nov/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AtuSIX()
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

aAdd( aSIX,{"ADR",;   											//Indice
			"1",;                 								//Ordem
			"ADR_FILIAL+ADR_CODIGO",;							//Chave
			"Cod. Componente",;									//Descicao Port.
			"Cod. Componente",;									//Descicao Port.
			"Cod. Componente",;									//Descicao Port.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"}) 
			
aAdd( aSIX,{"ADR",;   											//Indice
			"2",;                 								//Ordem
			"ADR_FILIAL+ADR_DESCRI",;							//Chave
			"Descr. Componente",;								//Descicao Port.
			"Descr. Componente",;								//Descicao Port.
			"Descr. Componente",;								//Descicao Port.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"}) 

aAdd( aSIX,{"ADS",;   											//Indice
			"1",;                 								//Ordem
			"ADS_FILIAL+ADS_CODIGO",;							//Chave
			"Cod. Tp. Tarefa",;									//Descicao Port.
			"Cod. Tp. Tarefa",;									//Descicao Port.
			"Cod. Tp. Tarefa",;									//Descicao Port.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"})

aAdd( aSIX,{"ADT",;   											//Indice
			"1",;                 								//Ordem
			"ADT_FILIAL+ADT_CODTAR+ADT_CODCMP",;				//Chave
			"Tarefa+Componente",;								//Descicao Port.
			"Tarefa+Componente",;								//Descicao Port.
			"Tarefa+Componente",;								//Descicao Port.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"})
			
aAdd( aSIX,{"ADU",;   											//Indice
			"1",;                 								//Ordem
			"ADU_FILIAL+ADU_CODCMP+ADU_ITEM",;					//Chave
			"Componente+Item",;	 								//Descicao Port.
			"Componente+Item",;		 							//Descicao Port.
			"Componente+Item",;									//Descicao Port.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"})                               

aAdd( aSIX,{"ADU",;   											//Indice
			"2",;                 								//Ordem
			"ADU_FILIAL+ADU_DESC",;								//Chave
			"Descricao",;		 								//Descicao Port.
			"Descricao",;		 	   							//Descicao Port.
			"Descricao",;										//Descicao Port.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"})

aAdd( aSIX,{"ADT",;   											//Indice
			"2",;                 								//Ordem
			"ADT_FILIAL+ADT_CODCMP+ADT_CODTAR",;				//Chave
			"Componente+Tarefa",;								//Descicao Port.
			"Componente+Tarefa",;								//Descicao Port.
			"Componente+Tarefa",;								//Descicao Port.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"})

aAdd( aSIX,{"ADV",;   											//Indice
			"1",;                 								//Ordem
			"ADV_FILIAL+ADV_COMPOS+ADV_ITEM",;					//Chave
			"Composicao+Item",;									//Descicao Port.
			"Composicao+Item",;									//Descicao Port.
			"Composicao+Item",;									//Descicao Port.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"})

aAdd( aSIX,{"ADV",;   											//Indice
			"2",;                 								//Ordem
			"ADV_FILIAL+ADV_COMPOS+ADV_CODCMP",;				//Chave
			"Composicao+Componente",;							//Descicao Port.
			"Composicao+Componente",;							//Descicao Port.
			"Composicao+Componente",;							//Descicao Port.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"})


aAdd( aSIX,{"ADX",;   											//Indice
			"1",;                 								//Ordem
			"ADX_FILIAL+ADX_ORCAME+ADX_TAREFA+ADX_ITEM",;		//Chave
			"Pre-Projeto+Codigo Tarefa+Item",;					//Descicao Port.
			"Pre-Projeto+Codigo Tarefa+Item",;					//Descicao Port.
			"Pre-Projeto+Codigo Tarefa+Item",;					//Descicao Port.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"}) 												//ShowPesq

AAdd(aSIX,{	"AF1",; 											//INDICE
			"4",;						  						//ORDEM 
			"AF1_FILIAL+AF1_CODORC",;	   						//CHAVE
			"Orcamento",;				   						//DESCRICAO
			"Orcamento",;		 		   						//DESCSPA
			"Orcamento",;				   						//DESCENG
			"S",;  						   						//PROPRI
			"",;						   						//F3
			"",;						  						//NICKNAME
			""})						  						//SHOWPESQ

AAdd(aSIX,{	"AF2",; 											//INDICE
			"4",;						  						//ORDEM 
			"AF2_FILIAL+AF2_ORCAME+AF2_DESCRI",;				//CHAVE
			"Orcamento+Descricao",;		   						//DESCRICAO
			"Orcamento+Descricao",;		   						//DESCSPA
			"Orcamento+Descricao",;		   						//DESCENG
			"S",;  						   						//PROPRI
			"",;						   						//F3
			"",;						  						//NICKNAME
			""})						  						//SHOWPESQ

AAdd(aSIX,{	"AG6",; 												//INDICE
			"1",;						  							//ORDEM 
			"AG6_FILIAL+AG6_TIPO+AG6_CODPRO+AG6_LOCAL+AG6_CODPER",;	//CHAVE
			"Tipo+Processo+Localizacao+Pergunta",;			  		//DESCRICAO
			"Tipo+Processo+Localizacao+Pergunta",;					//DESCSPA
			"Tipo+Processo+Localizacao+Pergunta",;					//DESCENG
			"S",;  						   							//PROPRI
			"",;						   							//F3
			"",;						  							//NICKNAME
			""})

AAdd(aSIX,{	"AG6",; 												//INDICE
			"2",;						  							//ORDEM 
			"AG6_FILIAL+AG6_TIPO+AG6_CODPRO+AG6_CODPER+AG6_LOCAL",;	//CHAVE
			"Tipo+Processo+Pergunta+Localizacao",;			  		//DESCRICAO
			"Tipo+Processo+Pergunta+Localizacao",;					//DESCSPA
			"Tipo+Processo+Pergunta+Localizacao",;					//DESCENG
			"S",;  						   							//PROPRI
			"",;						   							//F3
			"",;						  							//NICKNAME
			""})

AAdd(aSIX,{	"AG6",; 												//INDICE
			"3",;						  							//ORDEM 
			"AG6_FILIAL+AG6_TIPO+AG6_CODPRO+AG6_PROORI+AG6_LOCAL+AG6_CODPER",;	//CHAVE
			"Tipo+Cod. Process+Proc. Origem+Localizacao+Pergunta",;			  		//DESCRICAO
			"Tipo+Cod. Process+Proc. Origem+Localizacao+Pergunta",;					//DESCSPA
			"Tipo+Cod. Process+Proc. Origem+Localizacao+Pergunta",;					//DESCENG
			"S",;  						   							//PROPRI
			"",;						   							//F3
			"",;						  							//NICKNAME
			""})

aAdd( aSIX,{"ADM",;   											//Indice
			"1",;                 								//Ordem
			"ADM_FILIAL+ADM_CODIGO",;							//Chave
			"Cod. Perfil",;										//Descicao Port.
			"Cod. Perfil",;			   							//Descicao Port.
			"Cod. Perfil",;			   							//Descicao Port.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"})  
			
aAdd( aSIX,{"ADM",;   											//Indice
			"2",;                 								//Ordem
			"ADM_FILIAL+ADM_DESCRI",;							//Chave
			"Descricao",;										//Descicao Port.
			"Descricao",;			   							//Descicao Port.
			"Descricao",;			   							//Descicao Port.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"})
			
aAdd( aSIX,{"ADN",;   											//Indice
			"1",;                 								//Ordem
			"ADN_FILIAL+ADN_CODCON+ADN_CODPER",;				//Chave
			"Contato+Perfil",;									//Descicao Port.
			"Contato+Perfil",;					  				//Descicao Port.
			"Contato+Perfil",;					  				//Descicao Port.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"})

aAdd( aSIX,{"ADN",;   											//Indice
			"2",;                 								//Ordem
			"ADN_FILIAL+ADN_CODPER+ADN_CODCON",;				//Chave
			"Perfil+Contato",;									//Descicao Port.
			"Perfil+Contato",;					  				//Descicao Port.
			"Perfil+Contato",;					  				//Descicao Port.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"})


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
			dbCommit()        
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



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSX6  ³ Autor ³                         ³ Data ³30/Nov/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para atualizacao de parametro de regra de visibili- ³±±
±±³          ³ dade (MV_ACVISIB)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AtuSX6( cCodFilial)
Local cTexto    := ''						//String para msg ao fim do processo
Local lSx6      := .F.                      //Verifica se houve atualizacao
Local aSx6      := {}						//Array que armazenara os indices
Local aEstrut   := {}				        //Array com a estrutura da tabela SX6
Local i         := 0 						//Contador para laco
Local j         := 0 						//Contador para laco
Local cAlias    := ''						//Alias para tabelas

/*********************************************************************************************
Define estrutura do array
*********************************************************************************************/
aEstrut:= { "X6_Filial","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1",;
			"X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2", "X6_CONTEUD","X6_CONTSPA", "X6_CONTENG",;
			"X6_PROPRI", "X6_PYME"}

/*********************************************************************************************
Define os dados do parametro
*********************************************************************************************/
/*
aAdd( aSx6,{cCodFilial,;											//Filial
			"MV_ACVISIB",;											//Var
			"C",;                 									//Tipo
			"Regra Visibilidade onde 1=Ligado 2=Desligado",; 		//Descric
			"Regra Visibilidade onde 1=Ligado 2=Desligado",; 		//DscSpa
			"Regra Visibilidade onde 1=Ligado 2=Desligado",; 		//DscEng
			"Posicoes:1-Ativo 2-Curso 3-Unid. 4-Turno 5-Grupo",;	//Desc1
			"Posicoes:1-Ativo 2-Curso 3-Unid. 4-Turno 5-Grupo",;	//DscSpa1
			"Posicoes:1-Ativo 2-Curso 3-Unid. 4-Turno 5-Grupo",;	//DscEng1
			"6-Area",; 												//Desc2
			"6-Area",;												//DscSpa2
			"6-Area",;												//DscEng2
			"222222",;												//Conteud
			"222222",;												//ContSpa
			"222222",;												//ContEng
			"S",;													//Propri		
			"S"})													//Pyme
*/
/*********************************************************************************************
Grava as informacoes do array na tabela six
*********************************************************************************************/
ProcRegua(Len(aSx6))

dbSelectArea("SX6")
SX6->(DbSetOrder(1))	

For i:= 1 To Len(aSx6)
	If !Empty(aSx6[i,1])
		If !DbSeek(xFilial("SX6")+aSx6[i,2])
			RecLock("SX6",.T.)
		Else
			RecLock("SX6",.F.)
		EndIf
		
		aAdd(aArqUpd,aSx6[i,1])
		lSx6 := .T.
		If !(aSx6[i,1]$cAlias)
			cAlias += aSx6[i,1]+"/"
		EndIf
		For j:=1 To Len(aSx6[i])
			If FieldPos(aEstrut[j])>0
				FieldPut(FieldPos(aEstrut[j]),aSx6[i,j])
			EndIf
		Next j
		dbCommit()        
		MsUnLock()
		cTexto  += (aSx6[i][1] + " - " + aSx6[i][3] + Chr(13) + Chr(10))
	EndIf
	IncProc("Atualizando parametros...")
Next i

If lSx6
	cTexto += "parametros atualizados  : MV_ACVISIB" + Chr(13)
EndIf

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AtuSXB   ³ Autor ³                     ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para atualização das consultas padroes do sistema   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AtuSXB(cCodFilial)
Local cTexto    := ''						//String para msg ao fim do processo
Local lSXB      := .F.                      //Verifica se houve atualizacao
Local aSXB      := {}						//Array que armazenara os indices
Local aEstrut   := {}				        //Array com a estrutura da tabela SXB
Local i         := 0 						//Contador para laco
Local j         := 0 						//Contador para laco

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSXB com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consulta padrao para pesquisa de Perfis³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSXB,{"ADM","1","01","DB","Perfil Contato"		,"Perfil Contato"	,"Perfil Contato"	,"ADM"})
Aadd(aSXB,{"ADM","2","01","01","Codigo Perfil"		,"Codigo Perfil"	,"Codigo Perfil"	,""})
Aadd(aSXB,{"ADM","2","02","02","Descr. Perfil"		,"Descr. Perfil"	,"Descr. Perfil"	,""})
Aadd(aSXB,{"ADM","3","01","01","Cadastra Novo"		,"Cadastra Novo"	,"Cadastra Novo"	,"01"})
Aadd(aSXB,{"ADM","4","01","01","Codigo"				,"Codigo"			,"Codigo"			,"ADM_CODIGO"})
Aadd(aSXB,{"ADM","4","01","02","Descricao"			,"Descricao"		,"Descricao"		,"ADM_DESCRI"})
Aadd(aSXB,{"ADM","4","02","01","Descricao"			,"Descricao"		,"Descricao"		,"ADM_DESCRI"})
Aadd(aSXB,{"ADM","4","02","02","Codigo"				,"Codigo"			,"Codigo"			,"ADM_CODIGO"})
Aadd(aSXB,{"ADM","5","01",""  ,""					,""			   		,""			 		,"ADM->ADM_CODIGO"})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consulta padrao para pesquisa de Componentes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSXB,{"ADR","1","01","DB","Componentes" 		,"Componentes"		,"Componentes"		,"ADR"})
Aadd(aSXB,{"ADR","2","01","01","Cod. Componente"	,"Cod. Componente"	,"Cod. Componente"	,""})
Aadd(aSXB,{"ADR","2","02","02","Descr. Componente"	,"Descr. Componente","Descr. Componente",""})
Aadd(aSXB,{"ADR","3","01","01","Cadastra Novo"		,"Cadastra Novo"	,"Cadastra Novo"	,"01"})
Aadd(aSXB,{"ADR","4","01","01","Codigo"				,"Codigo"			,"Codigo"			,"ADR_CODIGO"})
Aadd(aSXB,{"ADR","4","01","02","Descricao"			,"Descricao"		,"Descricao"		,"ADR_DESCRI"})
Aadd(aSXB,{"ADR","4","02","01","Descricao"			,"Descricao"		,"Descricao"		,"ADR_DESCRI"})
Aadd(aSXB,{"ADR","4","02","02","Codigo"				,"Codigo"			,"Codigo"			,"ADR_CODIGO"})
Aadd(aSXB,{"ADR","5","01",""  ,""					,""			   		,""			 		,"ADR->ADR_CODIGO"})

Aadd(aSXB,{"ADR2","1","01","RE","Componentes"		,"Componentes"		,"Componentes"		,"ADR"})
Aadd(aSXB,{"ADR2","2","01","01",""					,""					,""					,'PA010Psq("ADR")'})
Aadd(aSXB,{"ADR2","5","01",""  ,""					,""					,""					,"ADR->ADR_CODIGO"})

Aadd(aSXB,{"ADR3","1","01","RE","Componentes"		,"Componentes"		,"Componentes"		,"ADR"})
Aadd(aSXB,{"ADR3","2","01","01",""					,""					,""					,'FT531Psq("ADR")'})
Aadd(aSXB,{"ADR3","5","01",""  ,""					,""					,""					,"ADR->ADR_CODIGO"})

Aadd(aSXB,{"ADS","1","01","DB","Tipos de tarefas"	,"Tipos de tarefas"	,"Tipos de tarefas"	,"ADS"})
Aadd(aSXB,{"ADS","2","01","01","Cod. Tarefa"		,"Cod. Tarefa"		,"Cod. Tarefa"		,""})
Aadd(aSXB,{"ADS","2","02","02","Descr. Tarefa"		,"Descr. Tarefa"	,"Descr. Tarefa"	,""})
Aadd(aSXB,{"ADS","3","01","01","Cadastra Novo"		,"Cadastra Novo"	,"Cadastra Novo"	,"01"})
Aadd(aSXB,{"ADS","4","01","01","Codigo"				,"Codigo"			,"Codigo"			,"ADS_CODIGO"})
Aadd(aSXB,{"ADS","4","01","02","Descricao"			,"Descricao"		,"Descricao"		,"ADS_DESCRI"})
Aadd(aSXB,{"ADS","4","02","01","Descricao"			,"Descricao"		,"Descricao"		,"ADS_DESCRI"})
Aadd(aSXB,{"ADS","4","02","02","Codigo"				,"Codigo"			,"Codigo"			,"ADS_CODIGO"})
Aadd(aSXB,{"ADS","5","01",""  ,""					,""			   		,""			 		,"ADS->ADS_CODIGO"})

Aadd(aSXB,{"ADU","1","01","RE","Item de Complexidade"	,"Item de Complexidade"	,"Item de Complexidade"	,"ADU"})
Aadd(aSXB,{"ADU","2","01","01",""				   		,""				 		,""						,'PA010Psq("ADU")'})
Aadd(aSXB,{"ADU","5","01",""  ,""				   		,""				 		,""						,"ADU->ADU_ITEM"})

Aadd(aSXB,{"ADU2","1","01","RE","Item de Complexidade"	,"Item de Complexidade"	,"Item de Complexidade"	,"ADU"})
Aadd(aSXB,{"ADU2","2","01","01",""				   		,""				 		,""						,'FT531Psq("ADU")'})
Aadd(aSXB,{"ADU2","5","01",""  ,""				   		,""				 		,""						,"ADU->ADU_ITEM"})

Aadd(aSXB,{"SKG3","1","01","RE","Questoes simulador"	,"Questoes simulador"	,"Questoes simulador"	,"SKG"})
Aadd(aSXB,{"SKG3","2","01","01",""				   		,""				 		,""						,'FT531Psq("SKG")'})
Aadd(aSXB,{"SKG3","5","01",""  ,""				   		,""				 		,""						,"SKG->KG_CODQST"})


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Processa consultas para alteracao                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua(Len(aSXB))

dbSelectArea("SXB")
SXB->(dbSetOrder(1)) //XB_ALIAS+XB_TIPO+XB_SEQ+XB_COLUNA
For i := 1 To Len(aSXB)
	If !dbSeek(aSXB[i,1]+Space(6-Len(aSXB[i,1]))+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
		RecLock("SXB",.T.)
	Else
		RecLock("SXB",.F.)
	EndIf
	lSxB := .T.             
	For j:=1 To Len(aSXB[i])
		If FieldPos(aEstrut[j]) > 0
			FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
		EndIf
	Next j
	dbCommit()
	MsUnLock()
	cTexto  += (aSXB[i][1]+Chr(13)+Chr(10))
	IncProc("Atualizando consulta padrao...")
Next i

If lSXB
	cTexto += "Consultas atualizadas com sucesso"
EndIf

Return(cTexto)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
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
	Aviso( "Atencao !", "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 ) 
EndIf                                 

Return( lOpen )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AtuSXA       ºAutor  ³Michel W. Mosca  º Data ³  27/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria os folders no dicionario de dados.                     º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuSXA()
Local aSXA 		:= {}															//Registros a serem inseridos
Local aEstrut 	:= {"XA_ALIAS",		"XA_ORDEM", "XA_DESCRIC", "XA_DESCSPA",; 	//Estrutura do SXA
					"XA_DESCENG", 	"XA_PROPRI"}
Local nCount																	//Contador utilizado no Loop
Local nItens																	//Total de itens do SXA
Local nCols																		//Colunas do SXA

AAdd(aSXA,{	"SKG",; 		//XA_ALIAS
			"4",;			//XA_ORDEM
			"Simulador",;	//XA_DESCRIC
			"Simulador",;	//XA_DESCSPA
			"Simulador",;	//XA_DESCENG
			"S"})			//XA_PROPRI
                    
dbSelectArea("SXA")
dbSetOrder(1)
nItens := Len(aSXA)
For nCount := 1 To nItens  
	If !dbSeek(aSXA[nCount][1] + aSXA[nCount][2])
		RecLock("SXA",.T.)
		For nCols:=1 To Len(aSXA[nCount])
			If FieldPos(aEstrut[nCols])>0
				FieldPut(FieldPos(aEstrut[nCols]),aSXA[nCount,nCols])
			EndIf
		Next nCols
		dbCommit()
		MsUnLock()			
	EndIf
Next nCount

Return Nil
