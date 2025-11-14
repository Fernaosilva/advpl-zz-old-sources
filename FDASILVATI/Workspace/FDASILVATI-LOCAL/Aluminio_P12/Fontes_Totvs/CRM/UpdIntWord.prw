#INCLUDE "Protheus.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdIntWord³ Autor ³                       ³ Data ³          ³±±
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
User Function UpdIntWord(lTelaConf)

Local lAtualiza	:= .F.
Local lShowLog	:= .T.

cArqEmp := "SigaMAT.Emp"

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

Set Dele On

lAtualiza 	:= !lTelaConf .OR. (lTelaConf .AND. MsgYesNo("Deseja efetuar a atualizacao do Dicionário? Esta rotina deve ser utilizada em modo exclusivo! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização!", "Atenção"))
lShowLog	:= lTelaConf

If lAtualiza

	DEFINE MSDIALOG oMainWnd FROM 0,0 TO 01,30 TITLE "Atualização do Dicionário"
	
	ACTIVATE MSDIALOG oMainWnd ON INIT ( Processa( {|lEnd| DoProc(@lEnd,lShowLog)}, "Processando", "Aguarde! Preparação dos arquivos...", .F. ), oMainWnd:End() )
	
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
Static Function DoProc(lEnd,lShowLog)
Local cTexto    := '' 				//Exibira o log ao final do processo
Local cFile     := "" //Nome do arquivo, caso o usuario deseje salvar o log das operacoes
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0                //Contador para laco
Local nX        := 0	            //Contador para laco
Local aRecnoSM0 := {}				     
Local lOpen     := .F. 				//Retorna se conseguiu acesso exclusivo a base de dados
Local nModulo	:= 13 				//SIGATMK
Local aTabela	:= {"AG1","AG2","AG3","AG4"}			// Tabelas alteradas no update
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
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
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

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os indices.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando arquivos de índices. "+"Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME) 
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
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza Tabelas    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando tabelas...") 
			cTexto += AtuSx5( SM0->M0_CODIGO )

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
		   
		If lOpen .AND. lShowLog
			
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
±±³Fun‡…o    ³AtuSX2  	³ Autor ³                       ³ Data ³		  ³±±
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
aAdd(aSX2,{	"AG1",; 								//Chave
			cPath,;									//Path
			"AG1"+cNome,;							//Nome do Arquivo
			"Cadastro de Modelos Cabecalho",;		//Nome Port
			"Cadastro de Modelos Cabecalho",;		//Nome Port
			"Cadastro de Modelos Cabecalho",;		//Nome Port
			0,;										//Delete
			"C",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"",;									//Unico
			"S"})									//Pyme

aAdd(aSX2,{	"AG2",; 								//Chave
			cPath,;									//Path
			"AG2"+cNome,;							//Nome do Arquivo
			"Cadastro de Modelos Itens",;			//Nome Port
			"Cadastro de Modelos Itens",;			//Nome Port
			"Cadastro de Modelos Itens",;			//Nome Port
			0,;										//Delete
			"C",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"",;									//Unico
			"S"})									//Pyme
			
aAdd(aSX2,{	"AG3",; 								//Chave
			cPath,;									//Path
			"AG3"+cNome,;							//Nome do Arquivo
			"Cadastro de Componentes Cabecalho",;	//Nome Port
			"Cadastro de Componentes Cabecalho",;	//Nome Port
			"Cadastro de Componentes Cabecalho",;	//Nome Port
			0,;										//Delete
			"C",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"",;									//Unico
			"S"})									//Pyme			
			
aAdd(aSX2,{	"AG4",; 								//Chave
			cPath,;									//Path
			"AG4"+cNome,;							//Nome do Arquivo
			"Cadastro de Componentes Itens",;		//Nome Port
			"Cadastro de Componentes Itens",;		//Nome Port
			"Cadastro de Componentes Itens",;		//Nome Port
			0,;										//Delete
			"C",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"",;									//Unico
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

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSX3 	³ Autor ³                       ³ Data ³		  ³±±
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

///////////////////////////////////////////////
// Tabela AG1 - Cadastro de Modelos Cabecalho//
///////////////////////////////////////////////
aAdd(aSX3,{	"AG1",;								//Arquivo
			"01",;								//Ordem
			"AG1_FILIAL",;						//Campo
			"C",;								//Tipo
			2,;									//Tamanho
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
			"",;								//PYME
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

aAdd(aSX3,{	"AG1",;								//Arquivo
			"02",;								//Ordem
			"AG1_CODIGO",;						//Campo
			"C",;								//Tipo
			3,;									//Tamanho
			0,;									//Decimal
			"Codigo",;						    //Titulo
			"Codigo",;						    //Titulo
			"Codigo",;						    //Titulo
			"Codigo do modelo",;			    //Titulo
			"Codigo do modelo",;			    //Titulo
			"Codigo do modelo",;			    //Titulo
			"@!",;								//Picture
			"ExistChav('PAQ') .AND. NAOVAZIO()",;//VALID
			cUsadoObr,;							//USADO
			"iif(INCLUI,A620NumSeq('AG1','AG1_CODIGO'),'')",;//RELACAO
			"",;								//F3
			0,;									//NIVEL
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
aPHelpPor := {"Codigo do modelo"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_CODIGO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aAdd(aSX3,{	"AG1",;								//Arquivo
			"03",;								//Ordem
			"AG1_DESCRI",;						//Campo
			"C",;								//Tipo
			100,;								//Tamanho
			0,;									//Decimal
			"Modelo",;						    //Titulo
			"Modelo",;						    //Titulo
			"Modelo",;						    //Titulo
			"Nome do modelo",;				    //Titulo
			"Nome do modelo",;				    //Titulo
			"Nome do modelo",;				    //Titulo
			"@!",;								//Picture
			"NAOVAZIO()",; 						//VALID
			cUsadoObr,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			0,;									//NIVEL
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
aPHelpPor := {"Nome do modelo"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_DESCRI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

///////////////////////////////////////////
// Tabela AG2 - Cadastro de Modelos Itens//
///////////////////////////////////////////
aAdd(aSX3,{	"AG2",;								//Arquivo
			"01",;								//Ordem
			"AG2_FILIAL",;						//Campo
			"C",;								//Tipo
			2,;									//Tamanho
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
			"",;								//PYME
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

aAdd(aSX3,{	"AG2",;								//Arquivo
			"02",;								//Ordem
			"AG2_COD",;							//Campo
			"C",;								//Tipo
			03,;								//Tamanho
			0,;									//Decimal
			"Cod.Modelo",;					    //Titulo
			"Cod.Modelo",;					    //Titulo
			"Cod.Modelo",;					    //Titulo
			"Codigo do Modelo",;			    //Titulo
			"Codigo do Modelo",;			    //Titulo
			"Codigo do Modelo",;			    //Titulo
			"@!",;								//Picture
			"",; 								//VALID
			cUsadoObr,;							//USADO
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
			"",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD
//Help do Campo
aPHelpPor := {"Codigo do Modelo"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_COD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aAdd(aSX3,{	"AG2",;								//Arquivo
			"03",;								//Ordem
			"AG2_ORDEM",;						//Campo
			"C",;								//Tipo
			03,;								//Tamanho
			0,;									//Decimal
			"Ordem",;						    //Titulo
			"Ordem",;						    //Titulo
			"Ordem",;						    //Titulo
			"Ordem do Capitulo",;			    //Titulo
			"Ordem do Capitulo",;			    //Titulo
			"Ordem do Capitulo",;			    //Titulo
			"999",;								//Picture
			"",; 								//VALID
			cUsadoObr,;							//USADO
			"iif(INCLUI,'001','')",;			//RELACAO
			"",;								//F3
			0,;									//NIVEL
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
			"",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD
//Help do Campo
aPHelpPor := {"Ordem do Capitulo"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_ORDEM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aAdd(aSX3,{	"AG2",;								//Arquivo
			"04",;								//Ordem
			"AG2_DESCRI",;						//Campo
			"C",;								//Tipo
			100,;								//Tamanho
			0,;									//Decimal
			"Nm Modelo",;					    //Titulo
			"Nm Modelo",;					    //Titulo
			"Nm Modelo",;					    //Titulo
			"Nome do Modelo",;				    //Titulo
			"Nome do Modelo",;			    	//Titulo
			"Nome do Modelo",;			    	//Titulo
			"@!",;								//Picture
			"",; 								//VALID
			cUsadoObr,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			0,;									//NIVEL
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
			"",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD
//Help do Campo
aPHelpPor := {"Nome do Modelo"} 
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_DESCRI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aAdd(aSX3,{	"AG2",;								//Arquivo
			"05",;								//Ordem
			"AG2_COMPPR",;						//Campo
			"C",;								//Tipo
			3,;									//Tamanho
			0,;									//Decimal
			"Comp. Princ.",;				    //Titulo
			"Comp. Princ.",;				    //Titulo
			"Comp. Princ.",;				    //Titulo
			"Componente Principal",;		    //Titulo
			"Componente Principal",;	    	//Titulo
			"Componente Principal",;	    	//Titulo
			"@!",;								//Picture
			"ExistCpo('AG3')",;					//VALID
			cUsadoObr,;							//USADO
			"",;								//RELACAO
			"AG3CP2",;							//F3
			0,;									//NIVEL
			cReservOpc,;						//RESERV
			"",;								//CHECK
			"S",;								//TRIGGER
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
			"",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD
//Help do Campo
aPHelpPor := {"Componente Principal"} 
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_COMPPR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aAdd(aSX3,{	"AG2",;								//Arquivo
			"06",;								//Ordem
			"AG2_DSCPPR",;						//Campo
			"C",;								//Tipo
			100,;								//Tamanho
			0,;									//Decimal
			"Desc Com Pri",;				    //Titulo
			"Desc Com Pri",;				    //Titulo
			"Desc Com Pri",;				    //Titulo
			"Desc Com. Principal",;			    //Titulo
			"Desc Com. Principal",;		    	//Titulo
			"Desc Com. Principal",;	    		//Titulo
			"@!",;								//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			"IIf(!INCLUI,Posicione('AG3',1,xFilial('AG3')+AG2->AG2_COMPPR,'AG3_DESCRI'),'')",;	//RELACAO
			"",;								//F3
			0,;									//NIVEL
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
			"",;	 							//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD
//Help do Campo
aPHelpPor := {"Desc Com. Principal"} 
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_DSCPPR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aAdd(aSX3,{	"AG2",;								//Arquivo
			"07",;								//Ordem
			"AG2_COMPAS",;						//Campo
			"C",;								//Tipo
			3,;									//Tamanho
			0,;									//Decimal
			"Comp. Assoc.",;				    //Titulo
			"Comp. Assoc.",;				    //Titulo
			"Comp. Assoc.",;				    //Titulo
			"Componente Associado",;		    //Titulo
			"Componente Associado",;	    	//Titulo
			"Componente Associado",;    		//Titulo
			"@!",;								//Picture
			"ExistCpo('AG3')",;					//VALID
			cUsadoObr,;							//USADO
			"",;								//RELACAO
			"AG3CP1",;							//F3
			0,;									//NIVEL
			cReservOpc,;						//RESERV
			"",;								//CHECK
			"S",;								//TRIGGER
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
			"",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD
//Help do Campo
aPHelpPor := {"Componente Associado"} 
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_COMPAS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aAdd(aSX3,{	"AG2",;								//Arquivo
			"08",;								//Ordem
			"AG2_DSCPAS",;						//Campo
			"C",;								//Tipo
			100,;								//Tamanho
			0,;									//Decimal
			"Des Comp Ass",;				    //Titulo
			"Des Comp Ass",;				    //Titulo
			"Des Comp Ass",;				    //Titulo
			"Des. Com. Associado",;			    //Titulo
			"Des. Com. Associado",;	     		//Titulo
			"Des. Com. Associado",;    			//Titulo
			"@!",;								//Picture
			"ExistCpo('AG3')",;					//VALID
			cUsadoOpc,;							//USADO
			"IIF(!INCLUI,Posicione('AG3',1,xFilial('AG3')+AG2->AG2_COMPAS,'AG3_DESCRI'),'')",;	//RELACAO
			"",;								//F3
			0,;									//NIVEL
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
			"",;	 							//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD
//Help do Campo
aPHelpPor := {"Des. Com. Associado"} 
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_DSCPAS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aAdd(aSX3,{	"AG2",;								//Arquivo
			"09",;								//Ordem
			"AG2_OBRIGA",;						//Campo
			"C",;								//Tipo
			1,;									//Tamanho
			0,;									//Decimal
			"Obrigatorio",;					    //Titulo
			"Obrigatorio",;					    //Titulo
			"Obrigatorio",;					    //Titulo
			"Componente Obrigatorio",;		    //Titulo
			"Componente Obrigatorio",;	   		//Titulo
			"Componente Obrigatorio",;    		//Titulo
			"@!",;								//Picture
			"PERTENCE('12')",;					//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			0,;									//NIVEL
			cReservOpc,;						//RESERV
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
			"",;	 							//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD
//Help do Campo
aPHelpPor := {"Componente Obrigatorio"} 
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_OBRIGA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aAdd(aSX3,{	"AG2",;								//Arquivo
			"10",;								//Ordem
			"AG2_INCCAP",;						//Campo
			"C",;								//Tipo
			1,;									//Tamanho
			0,;									//Decimal
			"Incr. Cap.?",;					    //Titulo
			"Incr. Cap.?",;					    //Titulo
			"Incr. Cap.?",;					    //Titulo
			"Incr. Cap.?",;		 			   //Titulo
			"Incr. Cap.?",;	   					//Titulo
			"Incr. Cap.?",;    					//Titulo
			"9",;								//Picture
			"PERTENCE('12')",;					//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			0,;									//NIVEL
			cReservOpc,;						//RESERV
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
			"",;	 							//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD
//Help do Campo
aPHelpPor := {"Incr. Cap.?"} 
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_INCCAP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aAdd(aSX3,{	"AG2",;								//Arquivo
			"11",;								//Ordem
			"AG2_SUBCAP",;						//Campo
			"C",;								//Tipo
			1,;									//Tamanho
			0,;									//Decimal
			"Seq.SubCapit",;				    //Titulo
			"Seq.SubCapit",;				    //Titulo
			"Seq.SubCapit",;				    //Titulo
			"Mantem Seq.SubCapitulo",; 			//Titulo
			"Mantem Seq.SubCapitulo",;	   		//Titulo
			"Mantem Seq.SubCapitulo",;    		//Titulo
			"9",;								//Picture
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
			"A",;								//VISUAL
			"R",;								//CONTEXT
			"",;								//OBRIGAT
			"",;								//VLDUSER
			"1=Sim;2=Nao",;						//CBOX
			"1=Sim;2=Nao",;						//CBOX SPA
			"1=Sim;2=Nao",;						//CBOX ENG
			"",;								//PICTVAR
			"",;	 							//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD
//Help do Campo
aPHelpPor := {"Mantem Seq.SubCapitulo"} 
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_SUBCAP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

/////////////////////////////////////////////////////
// Tabela AG3 - Cadastro de Componentes Cabecalho  //
/////////////////////////////////////////////////////
aAdd(aSX3,{	"AG3",;								//Arquivo
			"01",;								//Ordem
			"AG3_FILIAL",;						//Campo
			"C",;								//Tipo
			2,;									//Tamanho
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
			"",;								//PYME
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

aAdd(aSX3,{	"AG3",;								//Arquivo
			"02",;								//Ordem
			"AG3_CODIGO",;						//Campo
			"C",;								//Tipo
			3,;									//Tamanho
			0,;									//Decimal
			"Codigo",;						    //Titulo
			"Codigo",;						   	//Titulo SPA
			"Codigo",;			    			//Titulo ENG
			"Codigo do Componente",;			//Descricao
			"Codigo do Componente",;			//Descricao SPA
			"Codigo do Componente",;			//Descricao ENG
			"@!",;								//Picture
			"ExistChav('AG3') .AND. NAOVAZIO()",; //VALID
			cUsadoObr,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			0,;									//NIVEL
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
			"",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Codigo do Componente"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_CODIGO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

aAdd(aSX3,{	"AG3",;								//Arquivo
			"03",;								//Ordem
			"AG3_DESCRI",;						//Campo
			"C",;								//Tipo
			100,;								//Tamanho
			0,;									//Decimal
			"Nome Comp",;					    //Titulo
			"Nome Comp",;					   	//Titulo SPA
			"Nome Comp",;		    			//Titulo ENG
			"Nome do Componente",;				//Descricao
			"Nome do Componente",;				//Descricao SPA
			"Nome do Componente",;				//Descricao ENG
			"@!",;								//Picture
			"NAOVAZIO()",;						//VALID
			cUsadoObr,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			0,;									//NIVEL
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
			"",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Nome do Componente"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_DESCRI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

aAdd(aSX3,{	"AG3",;								//Arquivo
			"04",;								//Ordem
			"AG3_DOCWOR",;						//Campo
			"C",;								//Tipo
			90,;								//Tamanho
			0,;									//Decimal
			"Nm. Doc.Word",;				    //Titulo
			"Nm. Doc.Word",;				   	//Titulo SPA
			"Nm. Doc.Word",;		   			//Titulo ENG
			"Nome Doc.Word",;					//Descricao
			"Nome Doc.Word",;					//Descricao SPA
			"Nome Doc.Word",;					//Descricao ENG
			"@!",;								//Picture
			"A630ValDOT(M->AG3_DOCWOR)",;		//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			0,;									//NIVEL
			cReservNao,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"S",;								//BROWSE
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
			"",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Nome Doc.Word"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_DOCWOR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

aAdd(aSX3,{	"AG3",;								//Arquivo
			"05",;								//Ordem
			"AG3_TIPO",;						//Campo
			"C",;								//Tipo
			1,;									//Tamanho
			0,;									//Decimal
			"Tipo",;						    //Titulo
			"Tipo",;						   	//Titulo SPA
			"Tipo",;		   					//Titulo ENG
			"Tipo de Componente",;				//Descricao
			"Tipo de Componente",;				//Descricao SPA
			"Tipo de Componente",;				//Descricao ENG
			"@X",;								//Picture
			"Pertence('12')",;					//VALID
			cUsadoObr,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			0,;									//NIVEL
			cReservObr,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"S",;								//BROWSE
			"A",;								//VISUAL
			"R",;								//CONTEXT
			"S",;								//OBRIGAT
			"",;								//VLDUSER
			"1=Capitulo;2=Texto",;				//CBOX
			"1=Capitulo;2=Texto",;				//CBOX SPA
			"1=Capitulo;2=Texto",;				//CBOX ENG
			"",;								//PICTVAR
			"",;								//WHEN
			"",;								//INIBRW
			"",;								//SXG
			"",;								//FOLDER
			"",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Tipo de Componente"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_TIPO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

aAdd(aSX3,{	"AG3",;								//Arquivo
			"06",;								//Ordem
			"AG3_FUNCAO",;						//Campo
			"C",;								//Tipo
			8,;									//Tamanho
			0,;									//Decimal
			"Rotina",;						    //Titulo
			"Rotina",;						   	//Titulo SPA
			"Rotina",;		   					//Titulo ENG
			"Rotina",;							//Descricao
			"Rotina",;							//Descricao SPA
			"Rotina",;							//Descricao ENG
			"@!",;								//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			0,;									//NIVEL
			cReservNao,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"S",;								//BROWSE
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
			"",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Rotina"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_FUNCAO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

aAdd(aSX3,{	"AG3",;								//Arquivo
			"07",;								//Ordem
			"AG3_ATUALI",;						//Campo
			"C",;								//Tipo
			1,;									//Tamanho
			0,;									//Decimal
			"Atualiza DOC",;				    //Titulo
			"Atualiza DOC",;				   	//Titulo SPA
			"Atualiza DOC",;					//Titulo ENG
			"Atualiza Documento",;				//Descricao
			"Atualiza Documento",;				//Descricao SPA
			"Atualiza Documento",;				//Descricao ENG
			"@!",;								//Picture
			"PERTENCE('12')",;					//VALID
			cUsadoObr,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			0,;									//NIVEL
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
			"",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"At. Doc. via Web"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_ATUALI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aAdd(aSX3,{	"AG3",;								//Arquivo
			"08",;								//Ordem
			"AG3_NIVEL",;						//Campo
			"N",;								//Tipo
			2,;									//Tamanho
			0,;									//Decimal
			"Qtde. Nivel",;				    	//Titulo
			"Qtde. Nivel",;				   		//Titulo SPA
			"Qtde. Nivel",;	   					//Titulo ENG
			"Qtde. Nivel do Componente",;		//Descricao
			"Qtde. Nivel do Componente",;		//Descricao SPA
			"Qtde. Nivel do Componente",;		//Descricao ENG
			"99",;								//Picture
			"M->AG3_NIVEL >= 0",;				//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			0,;									//NIVEL
			cReservNao,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"S",;								//BROWSE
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
			"",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Qtde. Nivel do Componente"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_NIVEL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aAdd(aSX3,{	"AG3",;								//Arquivo
			"09",;								//Ordem
			"AG3_SUBNIV",;						//Campo
			"N",;								//Tipo
			2,;									//Tamanho
			0,;									//Decimal
			"Qtde. SubNiv",;			    	//Titulo
			"Qtde. SubNiv",;			   		//Titulo SPA
			"Qtde. SubNiv",;					//Titulo ENG
			"Qtde. Sub Nivel",;					//Descricao
			"Qtde. Sub Nivel",;					//Descricao SPA
			"Qtde. Sub Nivel",;					//Descricao ENG
			"99",;								//Picture
			"M->AG3_SUBNIV >= 0",;				//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			0,;									//NIVEL
			cReservNao,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"S",;								//BROWSE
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
			"",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Qtde. Sub Nivel"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_SUBNIV",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aAdd(aSX3,{	"AG3",;								//Arquivo
			"10",;								//Ordem
			"AG3_VLDCOM",;						//Campo
			"C",;								//Tipo
			200,;								//Tamanho
			0,;									//Decimal
			"Cond. Mostra",;			    	//Titulo
			"Cond. Mostra",;			   		//Titulo SPA
			"Cond. Mostra",;					//Titulo ENG
			"Cond.visual. componente",;			//Descricao
			"Cond.visual. componente",;			//Descricao SPA
			"Cond.visual. componente",;			//Descricao ENG
			"@!",;								//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			0,;									//NIVEL
			cReservNao,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"S",;								//BROWSE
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
			"",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Cond.visual. componente"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_VLDCOM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

///////////////////////////////////////////////
// Tabela AG4 - Cadastro de Componentes Itens//
///////////////////////////////////////////////
aAdd(aSX3,{	"AG4",;								//Arquivo
			"01",;								//Ordem
			"AG4_FILIAL",;						//Campo
			"C",;								//Tipo
			2,;									//Tamanho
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
			"",;								//PYME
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

aAdd(aSX3,{	"AG4",;								//Arquivo
			"02",;								//Ordem
			"AG4_CODIGO",;						//Campo
			"C",;								//Tipo
			3,;									//Tamanho
			0,;									//Decimal
			"Codigo",;						    //Titulo
			"Codigo",;						   	//Titulo SPA
			"Codigo",;			    			//Titulo ENG
			"Codigo do Componente",;			//Descricao
			"Codigo do Componente",;			//Descricao SPA
			"Codigo do Componente",;			//Descricao ENG
			"@!",;								//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			0,;									//NIVEL
			cReservNao,;						//RESERV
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
aPHelpPor := {"Codigo do Componente"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_CODIGO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

aAdd(aSX3,{	"AG4",;								//Arquivo
			"03",;								//Ordem
			"AG4_ITEM",;						//Campo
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
			"NAOVAZIO()",;						//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			0,;									//NIVEL
			cReservNao,;						//RESERV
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
aPHelpPor := {"Item"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_ITEM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

aAdd(aSX3,{	"AG4",;								//Arquivo
			"04",;								//Ordem
			"AG4_PAIS",;						//Campo
			"C",;								//Tipo
			3,;									//Tamanho
			0,;									//Decimal
			"Pais",;						    //Titulo
			"Pais",;						   	//Titulo SPA
			"Pais",;			    			//Titulo ENG
			"Pais",;							//Descricao
			"Pais",;							//Descricao SPA
			"Pais",;							//Descricao ENG
			"@!",;								//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"SO",;								//F3
			0,;									//NIVEL
			cReservNao,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"S",;								//BROWSE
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
aPHelpPor := {"Pais"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_PAIS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

aAdd(aSX3,{	"AG4",;								//Arquivo
			"05",;								//Ordem
			"AG4_IDIOMA",;						//Campo
			"C",;								//Tipo
			3,;									//Tamanho
			0,;									//Decimal
			"Idioma",;						    //Titulo
			"Idioma",;						   	//Titulo SPA
			"Idioma",;			    			//Titulo ENG
			"Idioma",;							//Descricao
			"Idioma",;							//Descricao SPA
			"Idioma",;							//Descricao ENG
			"@!",;								//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"SP",;								//F3
			0,;									//NIVEL
			cReservNao,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"S",;								//BROWSE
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
aPHelpPor := {"Idioma"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_IDIOMA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

aAdd(aSX3,{	"AG4",;								//Arquivo
			"06",;								//Ordem
			"AG4_FUNCAO",;						//Campo
			"C",;								//Tipo
			8,;									//Tamanho
			0,;									//Decimal
			"Rotina",;						    //Titulo
			"Rotina",;						   	//Titulo SPA
			"Rotina",;			    			//Titulo ENG
			"Rotina",;							//Descricao
			"Rotina",;							//Descricao SPA
			"Rotina",;							//Descricao ENG
			"@!",;								//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			0,;									//NIVEL
			cReservNao,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"S",;								//BROWSE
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
aPHelpPor := {"Rotina"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_FUNCAO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

aAdd(aSX3,{	"AG4",;								//Arquivo
			"07",;								//Ordem
			"AG4_DOCWOR",;						//Campo
			"C",;								//Tipo
			90,;								//Tamanho
			0,;									//Decimal
			"Nm. Doc.Word",;				    //Titulo
			"Nm. Doc.Word",;				   	//Titulo SPA
			"Nm. Doc.Word",;					//Titulo ENG
			"Nome Doc.Word",;	  				//Descricao
			"Nome Doc.Word",;					//Descricao SPA
			"Nome Doc.Word",;	  				//Descricao ENG
			"@!",;								//Picture
			"A630ValDOT(M->AG4_DOCWOR)",;		//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			0,;									//NIVEL
			cReservNao,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"S",;								//BROWSE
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
aPHelpPor := {"Nome Doc.Word"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_DOCWOR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

aAdd(aSX3,{	"AG4",;								//Arquivo
			"08",;								//Ordem
			"AG4_ATUALI",;						//Campo
			"C",;								//Tipo
			1,;									//Tamanho
			0,;									//Decimal
			"Atualiza DOC",;				    //Titulo
			"Atualiza DOC",;				   	//Titulo SPA
			"Atualiza DOC",;					//Titulo ENG
			"Atualiza Documento",;				//Descricao
			"Atualiza Documento",;				//Descricao SPA
			"Atualiza Documento",;				//Descricao ENG
			"@!",;								//Picture
			"PERTENCE('12')",;					//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			0,;									//NIVEL
			cReservNao,;						//RESERV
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
			"",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"At. Doc. via Web"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_ATUALI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

aAdd(aSX3,{	"AG4",;								//Arquivo
			"09",;								//Ordem
			"AG4_NIVEL",;						//Campo
			"N",;								//Tipo
			2,;									//Tamanho
			0,;									//Decimal
			"Qtde. Nivel",;				    	//Titulo
			"Qtde. Nivel",;				   		//Titulo SPA
			"Qtde. Nivel",;	    		 		//Titulo ENG
			"Qtde. Nivel do Componente",;		//Descricao
			"Qtde. Nivel do Componente",;		//Descricao SPA
			"Qtde. Nivel do Componente",;		//Descricao ENG
			"99",;								//Picture
			"M->AG4_NIVEL >= 0",;				//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			0,;									//NIVEL
			cReservNao,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"S",;								//BROWSE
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
			"",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Qtde. Nivel do Componente"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_NIVEL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

aAdd(aSX3,{	"AG4",;								//Arquivo
			"10",;								//Ordem
			"AG4_SUBNIV",;						//Campo
			"N",;								//Tipo
			2,;									//Tamanho
			0,;									//Decimal
			"Qtde. SubNiv",;				    //Titulo
			"Qtde. SubNiv",;				   	//Titulo SPA
			"Qtde. SubNiv",;	    		 	//Titulo ENG
			"Qtde. Sub Nivel",;					//Descricao
			"Qtde. Sub Nivel",;					//Descricao SPA
			"Qtde. Sub Nivel",;					//Descricao ENG
			"99",;								//Picture
			"M->AG4_SUBNIV >= 0",;				//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			0,;									//NIVEL
			cReservNao,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"S",;								//BROWSE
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
			"",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Qtde. Sub Nivel"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_SUBNIV",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

aAdd(aSX3,{	"AG4",;								//Arquivo
			"11",;								//Ordem
			"AG4_VLDCOM",;						//Campo
			"C",;								//Tipo
			200,;								//Tamanho
			0,;									//Decimal
			"Cond. Mostra",;				    //Titulo
			"Cond. Mostra",;				   	//Titulo SPA
			"Cond. Mostra",;	    		 	//Titulo ENG
			"Cond.visual. componente",;			//Descricao
			"Cond.visual. componente",;			//Descricao SPA
			"Cond.visual. componente",;			//Descricao ENG
			"@!",;								//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			0,;									//NIVEL
			cReservNao,;						//RESERV
			"",;								//CHECK
			"",;								//TRIGGER
			"S",;								//PROPRI
			"S",;								//BROWSE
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
			"",;								//PYME
			"",;								//CONDSQL
			"",;								//CHKSQL
			"N",;								//IDXSRV
			"N",;								//ORTOGRA
			"N" })								//IDXFLD 
//Help do Campo
aPHelpPor := {"Cond.visual. componente"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PADR_VLDCOM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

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
±±³Fun‡…o    ³AtuSX7    ³ Autor ³                       ³ Data ³ 		  ³±±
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

aadd(aSX7,{	"AG2_COMPPR",;			 						//Campo
			"001",;											//Sequencia
			"AG3->AG3_DESCRI",;								//Regra
			"AG2_DSCPPR",;      							//Campo Dominio
			"P",;              								//Tipo
			"S",;  											//Posiciona?
			"AG3",;											//Alias
			1,;												//Ordem do Indice
			"Xfilial('AG3')+BuscaCols('AG2_COMPPR')",;		//Chave
			"S",;											//Proprietario
			""})											//Condicao
			
aadd(aSX7,{	"AG2_COMPAS",;			 						//Campo
			"001",;											//Sequencia
			"AG3->AG3_DESCRI",;								//Regra
			"AG2_DSCPAS",;      							//Campo Dominio
			"P",;              								//Tipo
			"S",;  											//Posiciona?
			"AG3",;											//Alias
			1,;												//Ordem do Indice
			"xFilial('AG3') + BuscaCols('AG2_COMPAS')",;	//Chave
			"S",;											//Proprietario
			""})											//Condicao			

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
±±³Fun‡…o    ³AtuSIX    ³ Autor ³                       ³ Data ³		  ³±±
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

aAdd( aSIX,{"AG1",;   												//Indice
			"1",;                 									//Ordem
			"AG1_FILIAL+AG1_CODIGO",;								//Chave
			"Codigo do modelo",;									//Descicao Port.
			"Codigo do modelo",;									//Descicao Port.
			"Codigo do modelo",;									//Descicao Port.
			"S",; 													//Proprietario
			"",;  													//F3
			"",;  													//NickName
			"S"}) 
			
aAdd( aSIX,{"AG2",;   												//Indice
			"1",;                 									//Ordem
			"AG2_FILIAL+AG2_COD+AG2_ORDEM",;						//Chave
			"Codigo do modelo + Ordem",;							//Descicao Port.
			"Codigo do modelo + Ordem",;							//Descicao Port.
			"Codigo do modelo + Ordem",;							//Descicao Port.
			"S",; 													//Proprietario
			"",;  													//F3
			"",;  													//NickName
			"S"}) 
			
aAdd( aSIX,{"AG3",;   												//Indice
			"1",;                 									//Ordem
			"AG3_FILIAL+AG3_CODIGO",;								//Chave
			"Codigo do componente",;								//Descicao Port.
			"Codigo do componente",;	  							//Descicao Port.
			"Codigo do componente",;								//Descicao Port.
			"S",; 													//Proprietario
			"",;  													//F3
			"",;  													//NickName
			"S"}) 

aAdd( aSIX,{"AG3",;   												//Indice
			"2",;                 									//Ordem
			"AG3_FILIAL+AG3_CODIGO+AG3_TIPO",;						//Chave
			"Codigo do componente + Tipo de Componente",;			//Descicao Port.
			"Codigo do componente + Tipo de Componente",;			//Descicao Port.
			"Codigo do componente + Tipo de Componente",;			//Descicao Port.
			"S",; 													//Proprietario
			"",;  													//F3
			"",;  													//NickName
			"S"})
			
aAdd( aSIX,{"AG4",;   												//Indice
			"1",;                 									//Ordem
			"AG4_FILIAL+AG4_CODIGO+AG4_ITEM",;						//Chave
			"Codigo do componente + Tipo de Componente",;			//Descicao Port.
			"Codigo do componente + Tipo de Componente",;			//Descicao Port.
			"Codigo do componente + Tipo de Componente",;			//Descicao Port.
			"S",; 													//Proprietario
			"",;  													//F3
			"",;  													//NickName
			"S"})			
			
aAdd( aSIX,{"AG4",;   												//Indice
			"2",;                 									//Ordem
			"AG4_FILIAL+AG4_CODIGO+AG4_PAIS+AG4_IDIOMA+AG4_ITEM",;	//Chave
			"Componente + Pais + Idioma + Item",;					//Descicao Port.
			"Componente + Pais + Idioma + Item",;					//Descicao Port.
			"Componente + Pais + Idioma + Item",;					//Descicao Port.
			"S",; 													//Proprietario
			"",;  													//F3
			"",;  													//NickName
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
±±³Fun‡…o    ³AtuSX6  	³ Autor ³                       ³ Data ³		  ³±±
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

aAdd( aSx6,{cCodFilial,;											//Filial
			"MV_PATWORD",;											//Var
			"C",;                 									//Tipo
			"Diretorio que esta todos componentes",; 				//Descric
			"Diretorio que esta todos componentes",; 				//DscSpa
			"Diretorio que esta todos componentes",; 				//DscEng
			"( c:\wordstd )",;										//Desc1
			"( c:\wordstd )",;										//DscSpa1
			"( c:\wordstd )",;										//DscEng1
			"",;			 										//Desc2
			"",;													//DscSpa2
			"",;													//DscEng2
			"c:\wordstd\",;											//Conteud
			"c:\wordstd\",;											//ContSpa
			"c:\wordstd\",;											//ContEng
			"S",;													//Propri		
			"S"})													//Pyme
			
aAdd( aSx6,{cCodFilial,;											//Filial
			"MV_PATTERM",;											//Var
			"C",;                 									//Tipo
			"Diretorio que sera gravada o        ",; 				//Descric
			"Diretorio que sera gravada o        ",; 				//DscSpa
			"Diretorio que sera gravada o        ",; 				//DscEng
			"documento final",;										//Desc1
			"documento final",;										//DscSpa1
			"documento final",;										//DscEng1
			"",;			 										//Desc2
			"",;													//DscSpa2
			"",;													//DscEng2
			"c:\wordtmp\",;											//Conteud
			"c:\wordtmp\",;											//ContSpa
			"c:\wordtmp\",;											//ContEng
			"S",;													//Propri		
			"S"})													//Pyme			

aAdd( aSx6,{cCodFilial,;											//Filial
			"MV_DOCAR",;											//Var
			"C",;                 									//Tipo
			"Diretorio no servidor de aplicacao  ",; 				//Descric
			"Diretorio no servidor de aplicacao  ",; 				//DscSpa
			"Diretorio no servidor de aplicacao  ",; 				//DscEng
			"que ficam os DOTS originais		 ",;				//Desc1
			"que ficam os DOTS originais		 ",;				//DscSpa1
			"que ficam os DOTS originais		 ",;				//DscEng1
			"",;			 										//Desc2
			"",;													//DscSpa2
			"",;													//DscEng2
			"\System\WORD\DOC_AR\",;								//Conteud
			"\System\WORD\DOC_AR\",;								//ContSpa
			"\System\WORD\DOC_AR\",;								//ContEng
			"S",;													//Propri		
			"S"})													//Pyme			

aAdd( aSx6,{cCodFilial,;											//Filial
			"MV_NOMEDOT",;											//Var
			"C",;                 									//Tipo
			"Nome do DOT principal que contem    ",; 				//Descric
			"Nome do DOT principal que contem    ",; 				//DscSpa
			"Nome do DOT principal que contem    ",; 				//DscEng
			"todas as macro usados na integracao ",;				//Desc1
			"todas as macro usados na integracao ",;				//DscSpa1
			"todas as macro usados na integracao ",;				//DscEng1
			"",;			 										//Desc2
			"",;													//DscSpa2
			"",;													//DscEng2
			"MacroPadrao.DOT",;										//Conteud
			"MacroPadrao.DOT",;										//ContSpa
			"MacroPadrao.DOT",;										//ContEng
			"S",;													//Propri		
			"S"})													//Pyme						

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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consulta padrao para pesquisa de Componentes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSXB,{"AG1MOD","1","01","DB"	,"Cadastro de Modelo"	,"Cadastro de Modelo"	,"Cadastro de Modelo"	,"AG1"})
Aadd(aSXB,{"AG1MOD","2","01","01"	,"Cod. Modelo"			,"Cod. Modelo"			,"Cod. Modelo"			,""})
Aadd(aSXB,{"AG1MOD","4","01","01"	,"Cod. Modelo"			,"Cod. Modelo"			,"Cod. Modelo"			,""})
Aadd(aSXB,{"AG1MOD","4","01","02"	,"Nome Componente"		,"Nome Componente"		,"Nome Componente"		,""})
Aadd(aSXB,{"AG1MOD","5","01",""  	,""						,""			   			,""			 			,"AG1->AG1_CODIGO"})

Aadd(aSXB,{"AG3CP1","1","01","DB"	,"Cad. Componentes"		,"Cad. Componentes"		,"Cad. Componentes"		,"AG3"})
Aadd(aSXB,{"AG3CP1","2","01","01"	,"Cod. Componente"		,"Cod. Componente"		,"Cod. Componente"		,""})
Aadd(aSXB,{"AG3CP1","4","01","01"	,"Cod. Componente"		,"Cod. Componente"		,"Cod. Componente"		,"AG3_CODIGO"})
Aadd(aSXB,{"AG3CP1","4","01","02"	,"Descricao"			,"Descricao"			,"Descricao"			,"AG3_DESCRI"})
Aadd(aSXB,{"AG3CP1","5","01",""		,""						,""						,""						,"AG3->AG3_CODIGO"})
Aadd(aSXB,{"AG3CP1","6","01",""		,""						,""						,""						,"AG3->AG3_TIPO=='2'"})

Aadd(aSXB,{"AG3CP2","1","01","DB"	,"Componentes Capitulo"	,"Componentes Capitulo"	,"Componentes Capitulo"	,"AG3"})
Aadd(aSXB,{"AG3CP2","2","01","02"	,"Codigo+tipo"			,"Codigo+tipo"			,"Codigo+tipo"			,""})
Aadd(aSXB,{"AG3CP2","4","01","01"	,"Codigo"				,"Codigo"				,"Codigo"				,"AG3_CODIGO"})
Aadd(aSXB,{"AG3CP2","4","01","02"	,"Descricao"			,"Descricao"			,"Descricao"			,"AG3_DESCRI"})
Aadd(aSXB,{"AG3CP2","4","01","03"	,"Tipo"					,"Tipo"					,"Tipo"					,"AG3_TIPO"})
Aadd(aSXB,{"AG3CP2","5","01",""		,""						,""						,""						,"AG3->AG3_CODIGO"})
Aadd(aSXB,{"AG3CP2","6","01",""		,""						,""						,""						,"AG3->AG3_TIPO=='1'"})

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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ CTBAtuSX5 ³ Autor ³ 						   ³ Data ³ 		 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX5                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGACTB                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuSX5(cCodFilial)

Local aSX5   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX5	 := .F.
Local cTexto := ""	

If (cPaisLoc == "BRA")
	aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}
Else
	aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}
EndIf

AADD(aSX5,{"  ","SO","BRA","BRASIL"		,"BRASIL"	,"BRASIL" })
AADD(aSX5,{"  ","SP","POR","PORTUGUES"	,"PORTUGUES","PORTUGUES" })

ProcRegua(Len(aSX5))

dbSelectArea("SX5")
dbSetOrder(1)
For i:= 1 To Len(aSX5)
	If !Empty(aSX5[i][2])
		If !dbSeek(aSX5[i,1]+aSX5[i,2]+aSX5[i,3])
    		
    		lSX5 := .T.
			RecLock("SX5",.T.)
			
			For j:=1 To Len(aSX5[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX5[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc("Atualizando Tabelas...")
		EndIf
	EndIf
Next i

If lSX5
	cTexto += "Arquivo de tabelas (SX5) atualizado"
EndIf

Return cTexto


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³			            ³ Data ³		  ³±±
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