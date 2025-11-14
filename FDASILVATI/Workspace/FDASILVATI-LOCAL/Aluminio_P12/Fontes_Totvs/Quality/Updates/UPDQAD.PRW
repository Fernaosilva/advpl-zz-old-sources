#INCLUDE "Protheus.ch"

#DEFINE USADO_I  "€€€€€ €€€€€€€€€"
#DEFINE RESERV_I "şÀ"
#DEFINE OBRIGAT  "€"

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDQQAD  ³ Autor ³Cicero Odilio Cruz     ³ Data ³ 11.01.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das tabelas do modulo QAD                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaQAD - Implementacao de Campos/Indices entre Versoes    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDQAD                  

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil
__lPyme := .F.

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 
PRIVATE lEnd     
PRIVATE nModulo	 := 37 //SIGAQAD

Set Dele On

lHistorico 	:= MsgYesNo("Deseja efetuar a atualização do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !", "Atenção")
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE "Atualização do Dicionário"

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| QADProc(@lEnd)},"Processando","Aguarde , processando preparação dos arquivos",.F.),IIf(lEnd,Final("Atualização efetuada!"),oMainWnd:End())),oMainWnd:End())

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QADProc  ³ Autor ³ Cicero Odilio Cruz    ³ Data ³ 24/11/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao QAD                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function QADProc(lEnd)
Local cTexto    := ''
Local cFile     := ""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local aRecnoSM0 := {}     
Local lOpen     := .F.

ProcRegua(1)
IncProc("Verificando integridade dos dicionários....")
If ( lOpen := MyOpenSm0Ex() )
	dbSelectArea("SM0")
	dbGotop()
	While !Eof() 
  		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		EndIf			
		dbSkip()
	EndDo	
		
	If lOpen
		For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(2) 
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			nModulo		:= 37 //SIGAQAD
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ProcRegua(8)
			IncProc("Analisando Dicionario de Dados...")
			cTexto += QADAtuSX3()			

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
±±³Fun‡…o    ³QADAtuSX3 ³ Autor ³ Cicero Odilio Cruz    ³ Data ³24/11/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao QAD                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function QADAtuSX3()
Local aSX3         := {}
Local aEstrut      := {}
Local i            := 0
Local j            := 0
Local lSX3	       := .F.
Local cTexto       := ''
Local cAlias       := ''
Local lRet         := .F.
Local cOrdem       := 0

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

dbSelectArea("SX3")
SX3->(DbSetOrder(1))	
SX3->(MsSeek("QUH"+"Z",.T.))
SX3->(dbSkip(-1))
lRet   := .F.
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "QUH"
	cOrdem  := Soma1(SX3->X3_ORDEM)
	lRet := .T.
EndIf
If lRet
	Aadd(aSX3,{"QUH",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QUH_DTIN",;						//Campo
		"D",;								//Tipo
		8,;						   			//Tamanho
		0,;						   			//Decimal
		"Data Inicio",;						//Titulo
		"",;								//Titulo SPA
		"",;			      	   			//Titulo ENG
		"Data Inicio",;						//Descricao
		"",;								//Descricao SPA
		"",;								//Descricao ENG
		"",;		  		 				//Picture
		"M->QUH_DTIN >= M->QUB_INIAUD .AND. M->QUH_DTIN <= M->QUB_ENCAUD",;   				//VALID
		USADO_I,;							//USADO
		"Ctod('  /  /  ')",;				//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
		"S",;								//PROPRI
		"N",;								//BROWSE
		"A",;								//VISUAL
		"R",;								//CONTEXT
		OBRIGAT,;								//OBRIGAT
		"",;					   			//VLDUSER
		"",;	   							//CBOX
		"",;								//CBOX SPA
		"",;								//CBOX ENG
		"",;								//PICTVAR
		"",;								//WHEN
		"",;								//INIBRW
		"",;								//SXG
		"",;								//FOLDER
		"N"})								//PYME

	cOrdem := Soma1(cOrdem)	   

	Aadd(aSX3,{"QUH",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QUH_HRIN",;						//Campo
		"C",;								//Tipo
		5,;						   			//Tamanho
		0,;						   			//Decimal
		"Hora Inicio",;						//Titulo
		"",;								//Titulo SPA
		"",;			      	   			//Titulo ENG
		"Hora Inicio",;						//Descricao
		"",;								//Descricao SPA
		"",;								//Descricao ENG
		"99:99",;		  		 			//Picture
		"IIF((Substr(M->QUH_HRIN,1,2) > '23' .Or. Substr(M->QUH_HRIN,4,2) > '59'), (MsgAlert('Hora Invalida'),.F.),.T.)",;   				//VALID
		USADO_I,;							//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
		"S",;								//PROPRI
		"N",;								//BROWSE
		"A",;								//VISUAL
		"R",;								//CONTEXT
		OBRIGAT,;								//OBRIGAT
		"",;								//VLDUSER
		"",;	   							//CBOX
		"",;								//CBOX SPA
		"",;					   			//CBOX ENG
		"",;								//PICTVAR
		"",;								//WHEN
		"",;								//INIBRW
		"",;								//SXG
		"",;								//FOLDER
		"N"})								//PYME

	cOrdem := Soma1(cOrdem)	   
	
	Aadd(aSX3,{"QUH",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QUH_DTFI",;						//Campo
		"D",;								//Tipo
		8,;						   			//Tamanho
		0,;						   			//Decimal
		"Data Fim",;						//Titulo
		"",;								//Titulo SPA
		"",;			      	   			//Titulo ENG
		"Data Fim",;						//Descricao
		"",;								//Descricao SPA
		"",;								//Descricao ENG
		"",;		  		 				//Picture
		"M->QUH_DTFI >= M->QUH_DTIN .AND. M->QUH_DTFI <= M->QUB_ENCAUD",;   				//VALID
		USADO_I,;							//USADO
		"Ctod('  /  /  ')",;				//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
		"S",;								//PROPRI
		"N",;								//BROWSE
		"A",;								//VISUAL
		"R",;								//CONTEXT
		OBRIGAT,;							//OBRIGAT
		"",;					   			//VLDUSER
		"",;	   							//CBOX
		"",;								//CBOX SPA
		"",;								//CBOX ENG
		"",;								//PICTVAR
		"",;								//WHEN
		"",;								//INIBRW
		"",;								//SXG
		"",;								//FOLDER
		"N"})								//PYME

	cOrdem := Soma1(cOrdem)	   

	Aadd(aSX3,{"QUH",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QUH_HRFI",;						//Campo
		"C",;								//Tipo
		5,;						   			//Tamanho
		0,;						   			//Decimal
		"Hora Fim",;						//Titulo
		"",;								//Titulo SPA
		"",;			      	   			//Titulo ENG
		"Hora Fim",;						//Descricao
		"",;								//Descricao SPA
		"",;								//Descricao ENG
		"99:99",;		  		 			//Picture
		"IIF((Substr(M->QUH_HRFI,1,2) > '23' .Or. Substr(M->QUH_HRFI,4,2) > '59') ,(MsgAlert('Hora Invalida'),.F.),.T.)",;   				//VALID
		USADO_I,;							//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
		"S",;								//PROPRI
		"N",;								//BROWSE
		"A",;								//VISUAL
		"R",;								//CONTEXT
		OBRIGAT,;							//OBRIGAT
		"",;								//VLDUSER
		"",;	   							//CBOX
		"",;								//CBOX SPA
		"",;					   			//CBOX ENG
		"",;								//PICTVAR
		"",;								//WHEN
		"",;								//INIBRW
		"",;								//SXG
		"",;								//FOLDER
		"N"})								//PYME
Endif

//Campos utilizados na armazenagem
lRet   := .F.
SX3->(DbSetOrder(1))	
SX3->(MsSeek("QUM"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "QUM"
	cOrdem  := Soma1(SX3->X3_ORDEM)
	lRet := .T.
EndIf
If lRet
	Aadd(aSX3,{"QUM",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QUM_DTIN",;						//Campo
		"D",;								//Tipo
		8,;						   			//Tamanho
		0,;						   			//Decimal
		"Data Inicio",;						//Titulo
		"",;								//Titulo SPA
		"",;			      	   			//Titulo ENG
		"Data Inicio",;						//Descricao
		"",;								//Descricao SPA
		"",;								//Descricao ENG
		"",;		  		 				//Picture
		"M->QUM_DTIN >= M->QUA_ALOC .AND. M->QUM_DTIN <= M->QUA_ALOCFI",;   				//VALID
		USADO_I,;							//USADO
		"Ctod('  /  /  ')",;				//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
		"S",;								//PROPRI
		"N",;								//BROWSE
		"A",;								//VISUAL
		"R",;								//CONTEXT
		OBRIGAT,;							//OBRIGAT
		"",;					   			//VLDUSER
		"",;	   							//CBOX
		"",;								//CBOX SPA
		"",;								//CBOX ENG
		"",;								//PICTVAR
		"",;								//WHEN
		"",;								//INIBRW
		"",;								//SXG
		"",;								//FOLDER
		"N"})								//PYME

	cOrdem := Soma1(cOrdem)	   

	Aadd(aSX3,{"QUM",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QUM_HRIN",;						//Campo
		"C",;								//Tipo
		5,;						   			//Tamanho
		0,;						   			//Decimal
		"Hora Inicio",;						//Titulo
		"",;								//Titulo SPA
		"",;			      	   			//Titulo ENG
		"Hora Inicio",;						//Descricao
		"",;								//Descricao SPA
		"",;								//Descricao ENG
		"99:99",;		  		 			//Picture
		"IIF((Substr(M->QUM_HRIN,1,2) > '23' .OR. Substr(M->QUM_HRIN,4,2) > '59'),(MSGALERT('Hora Invalida'),.F.),.T.)",;   				//VALID
		USADO_I,;							//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
		"S",;								//PROPRI
		"N",;								//BROWSE
		"A",;								//VISUAL
		"R",;								//CONTEXT
		OBRIGAT,;							//OBRIGAT
		"",;								//VLDUSER
		"",;	   							//CBOX
		"",;								//CBOX SPA
		"",;					   			//CBOX ENG
		"",;								//PICTVAR
		"",;								//WHEN
		"",;								//INIBRW
		"",;								//SXG
		"",;								//FOLDER
		"N"})								//PYME

	cOrdem := Soma1(cOrdem)	   
	
	Aadd(aSX3,{"QUM",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QUM_DTFI",;						//Campo
		"D",;								//Tipo
		8,;						   			//Tamanho
		0,;						   			//Decimal
		"Data Fim",;						//Titulo
		"",;								//Titulo SPA
		"",;			      	   			//Titulo ENG
		"Data Fim",;						//Descricao
		"",;								//Descricao SPA
		"",;								//Descricao ENG
		"",;		  		 				//Picture
		"M->QUM_DTFI <= M->QUA_ALOCFI .AND. M->QUM_DTFI >= M->QUM_DTIN",;   				//VALID
		USADO_I,;							//USADO
		"Ctod('  /  /  ')",;				//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
		"S",;								//PROPRI
		"N",;								//BROWSE
		"A",;								//VISUAL
		"R",;								//CONTEXT
		OBRIGAT,;							//OBRIGAT
		"",;					   			//VLDUSER
		"",;	   							//CBOX
		"",;								//CBOX SPA
		"",;								//CBOX ENG
		"",;								//PICTVAR
		"",;								//WHEN
		"",;								//INIBRW
		"",;								//SXG
		"",;								//FOLDER
		"N"})								//PYME

	cOrdem := Soma1(cOrdem)	   

	Aadd(aSX3,{"QUM",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QUM_HRFI",;						//Campo
		"C",;								//Tipo
		5,;						   			//Tamanho
		0,;						   			//Decimal
		"Hora Fim",;						//Titulo
		"",;								//Titulo SPA
		"",;			      	   			//Titulo ENG
		"Hora Fim",;						//Descricao
		"",;								//Descricao SPA
		"",;								//Descricao ENG
		"99:99",;		  		 			//Picture
		"Iif((Substr(M->QUM_HRFI,1,2) > '23' .Or. Substr(M->QUM_HRFI,4,2) > '59'),(MsgAlert('Hora Invalida'),.F.),.T.)",;   				//VALID
		USADO_I,;							//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
		"S",;								//PROPRI
		"N",;								//BROWSE
		"A",;								//VISUAL
		"R",;								//CONTEXT
		OBRIGAT,;							//OBRIGAT
		"",;								//VLDUSER
		"",;	   							//CBOX
		"",;								//CBOX SPA
		"",;					   			//CBOX ENG
		"",;								//PICTVAR
		"",;								//WHEN
		"",;								//INIBRW
		"",;								//SXG
		"",;								//FOLDER
		"N"})								//PYME
Endif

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
			IncProc("Atualizando Dicionario de Dados...")
		Endif
	EndIf
Next i

If lSX3
	cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)

	//Help de Campos
	PutHelp("PQUH_DTIN"  ,{"Informe a data prevista para o inicio ","da auditoria nesta Area.               "},{},{},.F.)
	PutHelp("PQUH_HRIN"  ,{"Informe a hora prevista para o inicio ","da auditoria nesta Area.               "},{},{},.F.)
	PutHelp("PQUH_DTFI"  ,{"Informe a data prevista para o final  ","da auditoria nesta Area.               "},{},{},.F.)
	PutHelp("PQUH_HRFI"  ,{"Informe a hora prevista para o final  ","da auditoria nesta Area.               "},{},{},.F.)
	PutHelp("PQUM_DTIN"  ,{"Informe a data prevista para o inicio ","da auditoria agendada para esta Area.  "},{},{},.F.)
	PutHelp("PQUM_HRIN"  ,{"Informe a hora prevista para o inicio ","da auditoria agendada para esta Area.  "},{},{},.F.)
	PutHelp("PQUM_DTFI"  ,{"Informe a data prevista para o final  ","da auditoria agendada para esta Area.  "},{},{},.F.)
	PutHelp("PQUM_HRFI"  ,{"Informe a hora prevista para o final  ","da auditoria agendada para esta Area.  "},{},{},.F.)

	cTexto += 'Inclusao dos Help s de campo'+CHR(13)+CHR(10)
	
EndIf

Return cTexto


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
	lEnd := .F.
Else
	lEnd := .T.
EndIf                                 

Return( lOpen ) 
