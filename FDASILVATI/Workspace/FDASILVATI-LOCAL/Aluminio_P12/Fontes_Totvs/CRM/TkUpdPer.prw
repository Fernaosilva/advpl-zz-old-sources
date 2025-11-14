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
User Function TkUpdPer()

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
Local aTabela	:= {"ADM","ADN"}	// Tabelas alteradas no update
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

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os indices.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando arquivos de índices. "+"Empresa : "+SM0->M0_CODIGO+" Filial : "+FWGETCODFILIAL+"-"+SM0->M0_NOME) 
			cTexto += AtuSIX()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza Consultas  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando consultas padroes...") 
			cTexto += AtuSxB( SM0->M0_CODIGO )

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
				2,;									//Tamanho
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
				2,;									//Tamanho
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