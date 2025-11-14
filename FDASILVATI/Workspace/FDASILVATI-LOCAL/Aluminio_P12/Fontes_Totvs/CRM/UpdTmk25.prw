#INCLUDE "Protheus.ch"
#INCLUDE "updtmk25.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³UpdTmk25  ³ Autor ³ Vendas CRM            ³ Data ³16/04/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Atualizacao do dicionario de dados                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UpdTmk25()

cArqEmp := "SigaMAT.Emp"

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

Set Dele On

lHistorico 	:= MsgYesNo(STR0001, STR0002)

If lHistorico
	DEFINE MSDIALOG oMainWnd FROM 0,0 TO 01,30 TITLE STR0003
	
	ACTIVATE MSDIALOG oMainWnd ON INIT ( Processa( {|lEnd| DoProc(@lEnd)}, STR0004, STR0005, .F. ), oMainWnd:End() )
EndIf
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ DoProc   ³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function DoProc(lEnd)
Local cTexto    := '' 					//Exibira o log ao final do processo
Local cFile     := "" 					//Nome do arquivo, caso o usuario deseje salvar o log das operacoes
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0      	        	//Contador para laco
Local nX        := 0	            	//Contador para laco
Local nTipo		:= 0					//Contador para laco
Local aRecnoSM0 := {}					     
Local lOpen     := .F. 					//Retorna se conseguiu acesso exclusivo a base de dados
Local nModulo	:= 13 	  				//SIGATMK
Local aTabela	:= {"SU9","SUX","SUY"}	// Tabelas alteradas no update
Local aTipoOco	:= {STR0029,STR0030,STR0031,STR0032,STR0033,STR0034,STR0035,STR0036,STR0037,STR0038,STR0039,STR0040,STR0041,STR0042,STR0043}
/********************************************************************************************
Inicia o processamento.
********************************************************************************************/
ProcRegua(1)
IncProc(STR0006)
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
			IncProc(STR0007)
			cTexto += AtuSX2()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(STR0008)
			cTexto += AtuSX3()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os gatilhos.          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(STR0009)
			AtuSX7()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os indices.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(STR0010 +" " + STR0011 + " : "+SM0->M0_CODIGO+" " + STR0012 + " : "+FWGETCODFILIAL+"-"+SM0->M0_NOME) 
			cTexto += AtuSIX()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza Consultas  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(STR0013) 
			cTexto += AtuSxB( SM0->M0_CODIGO )

			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc(STR0014 + " ["+aArqUpd[nx]+"]")
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso(STR0002 + "!",STR0015 + " : "+ aArqUpd[nx] + ". " + STR0016,{"Continuar"},2)
					cTexto += STR0017 + " : "+aArqUpd[nx] +CHR(13)+CHR(10)
				EndIf
			Next nX

			//Utiliza o Select Area para forcar a criacao das tabelas
			For nX := 1 to Len(aTabela)
				If Select(aTabela[nX])>0
					(aTabela[nX])->(DbCloseArea())
				EndIf
				ChkFile(aTabela[nX])
			Next nX

			dbSelectArea("SUX")
			For nTipo = 1 to Len(aTipoOco)
				RecLock("SUX",.T.)
				SUX->UX_CODTPO := cValToChar(getSxEnum("SUX","UX_CODTPO"))
				SUX->UX_DESTOC := aTipoOco[nTipo]
				SUX->UX_HABTXT := "1"
				MsUnlock()
				ConfirmSX8()
			Next
			
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
			
		Next nI 
		   
		If lOpen
			
			cTexto := STR0019 + " "+CHR(13)+CHR(10)+cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0018 + "." From 3,0 to 340,417 PIXEL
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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³AtuSX2    ³ Autor ³                       ³ Data ³16/04/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Funcao de processamento da gravacao do SX2 - Arquivos      ³±± 
±±³          ³ Adiciona as tabelas para regra de visibilidade             ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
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
aAdd(aSX2,{	"SUX",; 								//Chave
			cPath,;									//Path
			"SUX"+cNome,;							//Nome do Arquivo
			"TIPO DE OCORRENCIAS",;		 			//Nome Port
			"TIPO DE OCORRENCIAS",;		 			//Nome Port
			"TIPO DE OCORRENCIAS",;		 			//Nome Port
			0,;										//Delete
			"C",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"UX_FILIAL+UX_CODTPO",;					//Unico
			"S"})									//Pyme

aAdd(aSX2,{	"SUY",; 								//Chave
			cPath,;									//Path
			"SUY"+cNome,;							//Nome do Arquivo
			"DEPENDENCIAS ENTRE OCORRENCIAS",;					//Nome Port
			"DEPENDENCIAS ENTRE OCORRENCIAS",;					//Nome Port
			"DEPENDENCIAS ENTRE OCORRENCIAS",;					//Nome Port
			0,;										//Delete
			"C",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"UY_FILIAL+UY_CODOCO+UY_CODDEP",;		//Unico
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
			IncProc(STR0020)
		EndIf
	EndIf
Next i

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³AtuSX3    ³ Autor ³                       ³ Data ³16/04/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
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
Local aPHelpPor		:= {}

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

SX3->(DbSetOrder(2))

If !SX3->(DbSeek("U9_TIPOOCO")) 

	aAdd(aSX3,{	"SU9",;								//Arquivo
				"12",;								//Ordem
				"U9_TIPOOCO",;						//Campo
				"C",;								//Tipo
				6,;									//Tamanho
				0,;									//Decimal
				"Tipo da Ocor",;				    //Titulo
				"Tipo da Ocor",;				    //Titulo
				"Tipo da Ocor",;				    //Titulo
				"Tipo da Ocorrencia",;			    //Titulo
				"Tipo da Ocorrencia",;			    //Titulo
				"Tipo da Ocorrencia",;			    //Titulo
				"999999",;							//Picture
				"ExistCpo('SUX')",;					//VALID
				cUsadoObr,;							//USADO
				"",;								//RELACAO
				"SUX",;								//F3
				1,;									//NIVEL
				cReservObr,;						//RESERV
				"",;								//CHECK
				"S",;								//TRIGGER
				"",;								//PROPRI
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
				
aPHelpPor := {"Código do tipo de ocorrência que ",;
			  "Será utilizado no atendimento."}
PutHelp("PU9_TIPOOCO",aPHelpPor,aPHelpPor,aPHelpPor,.T.)
				
EndIf

If !SX3->(DbSeek("U9_DESTPOC")) 

	aAdd(aSX3,{	"SU9",;								//Arquivo
				"13",;								//Ordem
				"U9_DESTPOC",;						//Campo
				"C",;								//Tipo
				40,;								//Tamanho
				0,;									//Decimal
				"Desc. Tp. Oc.",;				    //Titulo
				"Desc. Tp. Oc.",;				    //Titulo
				"Desc. Tp. Oc.",;				    //Titulo
				"Descricao do tipo da ocorrencia",; //Titulo
				"Descricao do tipo da ocorrencia",; //Titulo
				"Descricao do tipo da ocorrencia",; //Titulo
				"",;								//Picture
				"",;								//VALID
				cUsadoOpc,;							//USADO
				"IF(!INCLUI,POSICIONE('SUX',1,XFILIAL('SUX')+SU9->U9_TIPOOCO,'UX_DESTOC'),'')",;	//RELACAO
				"",;								//F3
				1,;									//NIVEL
				cReservOpc,;						//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"U",;								//PROPRI
				"S",;								//BROWSE
				"V",;								//VISUAL
				"V",;								//CONTEXT
				"S",;								//OBRIGAT
				"",;								//VLDUSER
				"",;								//CBOX
				"",;								//CBOX SPA
				"",;								//CBOX ENG
				"",;								//PICTVAR
				"",;								//WHEN
				"!INCLUI,POSICIONE('SUX',1,XFILIAL('SUX')+SU9->U9_TIPOOCO,'UX_DESTOC')",;	//INIBRW
				"",;								//SXG
				"",;								//FOLDER
				"S",;								//PYME
				"",;								//CONDSQL
				"",;								//CHKSQL
				"N",;								//IDXSRV
				"N",;								//ORTOGRA
				"N" })								//IDXFLD
				
aPHelpPor := {"Descrição do tipo de ocorrência que ",;
			  "Será utilizado no atendimento."}
PutHelp("PU9_DESTPOC",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

EndIf

If !SX3->(DbSeek("UX_FILIAL"))

	aAdd(aSX3,{	"SUX",;								//Arquivo
				"01",;								//Ordem
				"UX_FILIAL",;						//Campo
				"C",;								//Tipo
				FWGETTAMFILIAL,;					//Tamanho
				0,;									//Decimal
				"Filial",;						    //Titulo
				"Sucursal",;			  		   	//Titulo SPA
				"Branch",;	    	   				//Titulo ENG
				"Filial do Sistema",;				//Descricao
				"Sucursal",;						//Descricao SPA
				"Branch of the System",;			//Descricao ENG
				"@!",;								//Picture
				"",;								//VALID
				cUsadoNao,;							//USADO
				"",;								//RELACAO
				"",;								//F3
				1,;									//NIVEL
				cReservNao,;						//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"U",;								//PROPRI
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

If !SX3->(DbSeek("UX_CODTPO")) 

	aAdd(aSX3,{	"SUX",;								//Arquivo
				"02",;								//Ordem
				"UX_CODTPO",;						//Campo
				"C",;								//Tipo
				6,;									//Tamanho
				0,;									//Decimal
				"Cod Tp. Ocor",;				    //Titulo
				"Cod Tp. Ocor",;				    //Titulo
				"Cod Tp. Ocor",;				    //Titulo
				"Codigo do Tipo de Ocorrencia",;	//Titulo
				"Codigo do Tipo de Ocorrencia",;    //Titulo
				"Codigo do Tipo de Ocorrencia",;    //Titulo
				"@!",;								//Picture
				"",;								//VALID
				cUsadoObr,;							//USADO
				"GETSXENUM('SUX','UX_CODTPO')",;	//RELACAO
				"",;								//F3
				1,;									//NIVEL
				cReservObr,;						//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"U",;								//PROPRI
				"S",;								//BROWSE
				"A",;								//VISUAL
				"R",;								//CONTEXT
				"S",;								//OBRIGAT
				"ExistChav('SUX')",;				//VLDUSER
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
				"",;								//IDXSRV
				"N",;								//ORTOGRA
				"N" })								//IDXFLD
				
aPHelpPor := {"Código do tipo de ocorrência que ",;
			  "Será utilizado no atendimento."}
PutHelp("PUX_CODTPO",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

EndIf


If !SX3->(DbSeek("UX_DESTOC")) 
	
	aAdd(aSX3,{	"SUX",;								//Arquivo
				"03",;								//Ordem
				"UX_DESTOC",;						//Campo
				"C",;								//Tipo
				40,;								//Tamanho
				0,;									//Decimal
				"Nome Tp. Oco",;				    //Titulo
				"Nome Tp. Oco",;					    //Titulo
				"Nome Tp. Oco",;					    //Titulo
				"Nome do Tipo de Ocorrencia",;			    //Titulo
				"Nome do Tipo de Ocorrencia",;		    	//Titulo
				"Nome do Tipo de Ocorrencia",;		   		//Titulo
				"@!",;								//Picture
				"",; 								//VALID
				cUsadoObr,;							//USADO
				"",;								//RELACAO
				"",;								//F3
				1,;									//NIVEL
				cReservObr,;							//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"U",;								//PROPRI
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
				"",;								//IDXSRV
				"N",;								//ORTOGRA
				"N" })								//IDXFLD
				
aPHelpPor := {"Descrição do tipo de ocorrência ",;
			  "que será utilizado no atendimento."}
PutHelp("PUX_DESTOC",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

EndIf
          

///////////////////////////////////////////////////////////////////////////////////////////////////////////////////

If !SX3->(DbSeek("UX_TEXTO"))

	aAdd(aSX3,{	"SUX",;								//Arquivo
				"04",;								//Ordem
				"UX_TEXTO",;						//Campo
				"M",;								//Tipo
				100,;								//Tamanho
				0,;									//Decimal
				"Texto Apoio",;					    //Titulo
				"Texto Apoio",;			  		   	//Titulo SPA
				"Texto Apoio",;	    				//Titulo ENG
				"Texto Padrão de Apoio",;			//Descricao
				"Texto Padrão de Apoio",;			//Descricao SPA
				"Texto Padrão de Apoio",;			//Descricao ENG
				"",;								//Picture
				"",;								//VALID
				cUsadoOpc,;							//USADO
				"",;								//RELACAO
				"",;								//F3
				0,;									//NIVEL
				cReservOpc,;						//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"U",;								//PROPRI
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
				"1",;								//FOLDER
				"S",;								//PYME
				"",;								//CONDSQL
				"",;								//CHKSQL
				"",;								//IDXSRV
				"N",;								//ORTOGRA
				"N" })								//IDXFLD 
				
aPHelpPor := {"Texto padrão da ocorrência que ",;
			  "será utilizada no atendimento."}
PutHelp("PUX_TEXTO",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

EndIf

If !SX3->(DbSeek("UX_HABTXT")) 
	
	aAdd(aSX3,{	"SUX",;								//Arquivo
				"05",;								//Ordem
				"UX_HABTXT",;						//Campo
				"C",;								//Tipo
				1,;								//Tamanho
				0,;									//Decimal
				"Usa Txt Pad",;				    //Titulo
				"Usa Txt Pad",;					    //Titulo
				"Usa Txt Pad",;					    //Titulo
				"Usa Texto Padrao",;			    //Titulo
				"Usa Texto Padrao",;		    	//Titulo
				"Usa Texto Padrao",;		   		//Titulo
				"9",;								//Picture
				"",; 								//VALID
				cUsadoObr,;							//USADO
				"'1'",;								//RELACAO
				"",;								//F3
				0,;									//NIVEL
				cReservObr,;						//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"U",;								//PROPRI
				"S",;								//BROWSE
				"A",;								//VISUAL
				"R",;								//CONTEXT
				"S",;								//OBRIGAT
				"",;								//VLDUSER
				"1=Sim;2=Não;3=Pergunta",;			//CBOX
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
				"",;								//IDXSRV
				"N",;								//ORTOGRA
				"N" })								//IDXFLD
				
aPHelpPor := {"Indica se o tipo de ocorrência ",;
			  "selecionado vai inserir o texto",;
			  "padrão na tela de atendimento."}
PutHelp("PUX_HABTXT",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

EndIf

If !SX3->(DbSeek("UY_FILIAL")) 

	aAdd(aSX3,{	"SUY",;								//Arquivo
				"01",;								//Ordem
				"UY_FILIAL",;						//Campo
				"C",;								//Tipo
				FWGETTAMFILIAL,;					//Tamanho
				0,;									//Decimal
				"Filial",;						    //Titulo
				"Sucursal",;			  		   	//Titulo SPA
				"Branch",;	    	   				//Titulo ENG
				"Filial do Sistema",;				//Descricao
				"Sucursal",;						//Descricao SPA
				"Branch of the System",;			//Descricao ENG
				"@!",;								//Picture
				"",;								//VALID
				cUsadoNao,;							//USADO
				"",;								//RELACAO
				"",;								//F3
				1,;									//NIVEL
				cReservNao,;						//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"U",;								//PROPRI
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

If !SX3->(DbSeek("UY_CODOCO")) 

	aAdd(aSX3,{	"SUY",;								//Arquivo
				"02",;								//Ordem
				"UY_CODOCO",;						//Campo
				"C",;								//Tipo
				6,;									//Tamanho
				0,;									//Decimal
				"Cod. Ocorr.",;						//Titulo
				"Cod. Ocorr.",;						//Titulo
				"Cod. Ocorr.",;						//Titulo
				"Codigo da Ocorrencia",;			//Titulo
				"Codigo da Ocorrencia",;		    //Titulo
				"Codigo da Ocorrencia",;	    	//Titulo
				"999999",;							//Picture
				"",;								//VALID
				cUsadoObr,;							//USADO
				"",;								//RELACAO
				"",;								//F3
				0,;									//NIVEL
				cReservObr,;						//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"U",;								//PROPRI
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
				"",;								//IDXSRV
				"N",;								//ORTOGRA
				"N" })								//IDXFLD
				
aPHelpPor := {"Código da ocorrência queserá ",;
			  "utilizado no atendimento."}
PutHelp("PUY_CODOCO",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

EndIf

If !SX3->(DbSeek("UY_CODDEP")) 
	
	aAdd(aSX3,{	"SUY",;								//Arquivo
				"03",;								//Ordem
				"UY_CODDEP",;						//Campo
				"C",;								//Tipo
				6,;									//Tamanho
				0,;									//Decimal
				"Cod. Oc. Dep.",;				    //Titulo
				"Cod. Oc. Dep.",;				    //Titulo
				"Cod. Oc. Dep.",;				    //Titulo
				"Ocorrencia Predecessora",;		    //Titulo
				"Ocorrencia Predecessora",;		   	//Titulo
				"Ocorrencia Predecessora",;	  		//Titulo
				"999999",;							//Picture
				"",; 								//VALID
				cUsadoObr,;							//USADO
				"",;								//RELACAO
				"",;								//F3
				1,;									//NIVEL
				cUsadoObr,;							//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"U",;								//PROPRI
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
				"",;								//IDXSRV
				"N",;								//ORTOGRA
				"N" })								//IDXFLD
				
aPHelpPor := {"Código do tipo de ocorrência ",;
			  "predecessor."}
PutHelp("PUY_CODDEP",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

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
			IncProc(STR0021) //
		Endif
	EndIf
Next i

If lSX3
	cTexto := STR0022 + ' : '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³AtuSX7    ³ Autor ³                       ³ Data ³16/04/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao GE                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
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

aadd(aSX7,{	"U9_TIPOOCO",;			 		//Campo
			"001",;							//Sequencia
			"Posicione('SUX',1,xFilial('SUX')+M->U9_TIPOOCO,'UX_DESTOC')",;	//Regra
			"U9_DESTPOC",;      			//Campo Dominio
			"P",;              				//Tipo
			"N",;  							//Posiciona?
			"",;							//Alias
			0,;								//Ordem do Indice
			"",;//Chave
			"U",;							//Proprietario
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
		IncProc(STR0023)
	EndIf
Next i

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³AtuSIX    ³ Autor ³                       ³ Data ³16/04/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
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

aAdd( aSIX,{"SU9",;   											//Indice
			"3",;                 								//Ordem
			"U9_FILIAL+U9_TIPOOCO",;							//Chave
			"TipoOco",;											//Descicao Port.
			"TipoOco",;				   							//Descicao Port.
			"TipoOco",;				   							//Descicao Port.
			"U",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"})  												//SHOWPESQ
			
aAdd( aSIX,{"SUX",;   											//Indice
			"1",;                 								//Ordem
			"UX_FILIAL+UX_CODTPO",;								//Chave
			"Codigo Tipo Ocorrencia",;							//Descicao Port.
			"Codigo Tipo Ocorrencia",;							//Descicao Port.
			"Codigo Tipo Ocorrencia",;							//Descicao Port.
			"U",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"})
			
aAdd( aSIX,{"SUY",;   											//Indice
			"1",;                 								//Ordem
			"UY_FILIAL+UY_CODOCO+UY_CODDEP",;					//Chave
			"Codigo Tipo Ocorrencia",;							//Descicao Port.
			"Codigo Tipo Ocorrencia",;							//Descicao Port.
			"Codigo Tipo Ocorrencia",;							//Descicao Port.
			"U",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"})

aAdd( aSIX,{"SUY",;   											//Indice
			"2",;                 								//Ordem
			"UY_FILIAL+UY_CODDEP",;								//Chave
			"CODDEP",;											//Descicao Port.
			"CODDEP",;							  				//Descicao Port.
			"CODDEP",;							  				//Descicao Port.
			"U",; 												//Proprietario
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
		IncProc(STR0024)
	EndIf
Next i

If lSix
	cTexto += STR0025 + "  : "+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ AtuSXB   ³ Autor ³                     ³ Data ³14/04/2010  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Funcao para atualização das consultas padroes do sistema   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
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
Aadd(aSXB,{"SUX","1","01","DB","Tipos de Ocorrencias","Tipos de Ocorrencias"	,"Tipos de Ocorrencias"	,"SUX"})
Aadd(aSXB,{"SUX","2","01","01","Codigo Tipo Ocorrenc","Codigo Tipo Ocorrenc"	,"Codigo Tipo Ocorrenc"	,""})
Aadd(aSXB,{"SUX","3","01","01","Cadastra Novo"		  ,"Cadastra Novo"	 		,"Cadastra Novo"   		,"01"})
Aadd(aSXB,{"SUX","4","01","01","Cod Tp. Ocor"		  ,"Cod Tp. Ocor"			,"Cod Tp. Ocor"	   		,"UX_CODTPO"})
Aadd(aSXB,{"SUX","4","01","02","Nome Tp. Ocor"	 	  ,"Nome Tp. Ocor" 			,"Nome Tp. Ocor"  		,"UX_DESTOC"})
Aadd(aSXB,{"SUX","4","01","03","Texto Apoio"		  ,"Texto Apoio"   			,"Texto Apoio"	  		,"UX_TEXTO"})
Aadd(aSXB,{"SUX","5","01",""  ,""					  ,""			   			,""				   		,"SUX->UX_CODTPO"})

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
	IncProc(STR0026)
Next i

If lSXB
	cTexto += STR0027
EndIf

Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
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
	Aviso( STR0002 + "!", STR0028, { "Ok" }, 2 ) 
EndIf                                 

Return( lOpen )