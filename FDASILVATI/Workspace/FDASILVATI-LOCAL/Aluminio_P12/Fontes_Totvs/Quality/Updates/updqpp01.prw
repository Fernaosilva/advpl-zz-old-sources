#INCLUDE "Protheus.ch"

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDQPP01 ³ Autor ³Cicero Odilio Cruz     ³ Data ³ 24.11.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das tabelas do modulo PPAP - BOPS 105000       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPPAP - Implantacao PPAP 4 Edicao                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDQPP01
cArqEmp := "SigaMat.Emp"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 
PRIVATE lEnd     
Set Dele On

lHistorico 	:= MsgYesNo("Deseja efetuar a atualização do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !", "Atenção")
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE "Atualização do Dicionário"

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| QPPProc(@lEnd)},"Processando","Aguarde , processando preparação dos arquivos",.F.),IIf(lEnd,Final("Atualização efetuada!"),oMainWnd:End())),oMainWnd:End())
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QPPProc  ³ Autor ³ Cicero Odilio Cruz    ³ Data ³ 24/11/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PPAP                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function QPPProc(lEnd)
Local cTexto    := ''
Local cFile     :=""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        :=0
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
			nModulo		:= 47 //SIGAPPAP
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ProcRegua(8)
			IncProc("Analisando Dicionario de Dados...")
			cTexto += QPPAtuSX3()			

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os parametros.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Parametros...")
			cTexto += QPPAtuSX6()
					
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
±±³Fun‡…o    ³QPPAtuSX3 ³ Autor ³ Cicero Odilio Cruz    ³ Data ³24/11/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PPAP                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function QPPAtuSX3()
Local aSX3         := {}
Local aEstrut      := {}
Local i            := 0
Local j            := 0
Local lSX3	       := .F.
Local cTexto       := ''
Local cAlias       := ''
Local cReserv      := ''
Local cUsado       := ''
Local lRet         := .F.
Local cOrdem       := 0
Local nI           := 0

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

dbSelectArea("SX3")

SX3->(DbSetOrder(2))
If SX3->(MsSeek("QK1_PPAP")) //Este campo e somente visualizacao
	For nI := 1 To SX3->(FCount())
		If "X3_RESERV" $ SX3->(FieldName(nI))
			cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
		If "X3_USADO"  $ SX3->(FieldName(nI))
			cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
	Next 							
EndIf

lRet   := .F.
SX3->(DbSetOrder(1))	
SX3->(MsSeek("QK1"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "QK1"
	cOrdem  := Soma1(SX3->X3_ORDEM)
	lRet := .T.
EndIf
If lRet
	Aadd(aSX3,{"QK1",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QK1_NALPRJ",;						//Campo
		"C",;								//Tipo
		1,;						   			//Tamanho
		0,;							//Decimal
		"Niv Alt Prj",;						//Titulo
		"",;						//Titulo SPA
		"",;			      		//Titulo ENG
		"Nivel Alteracao Projeto",;			//Descricao
		"",;						//Descricao SPA
		"",;						//Descricao ENG
		"@!",;		  		 				//Picture
		"Pertence(' 123')",;   				//VALID
		cUsado,;					//USADO
		"",;						//RELACAO
		"",;						//F3
		1,;							//NIVEL
		cReserv,;					//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"N",;						//BROWSE
		"A",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"1=Alto;2=Medio;3=Baixo",;	   		//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"N"})						//PYME

	cOrdem := Soma1(cOrdem)	   

	Aadd(aSX3,{"QK1",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QK1_ALTDOC",;						//Campo
		"C",;					  	   		//Tipo
		20,;						   		//Tamanho
		0,;							//Decimal
		"Doc Alt Eng",;						//Titulo
		"",;			   			//Titulo SPA
		"",;			      		//Titulo ENG
		"Documentos Alt Engenharia",;		//Descricao
		"",;						//Descricao SPA
		"",;						//Descricao ENG
		"@!",;		  						//Picture
		"",;   						//VALID
		cUsado,;							//USADO
		"",;						//RELACAO
		"",;						//F3
		1,;									//NIVEL
		cReserv,;				   			//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;								//PROPRI
		"N",;								//BROWSE
		"A",;								//VISUAL
		"R",;								//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;	   					//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"N"})								//PYME

	cOrdem := Soma1(cOrdem)	   

	Aadd(aSX3,{"QK1",;				 		//Arquivo
		cOrdem,;				   			//Ordem
		"QK1_CODVCL",;						//Campo
		"C",;					   	   		//Tipo
		20,;								//Tamanho
		0,;							//Decimal
		"Cod Ven Cli",;						//Titulo
		"",;			   			//Titulo SPA
		"",;			      		//Titulo ENG
		"Cod. Vendedor no Cliente",;		//Descricao
		"",;						//Descricao SPA
		"",;						//Descricao ENG
		"@!",;		  						//Picture
		"",;   						//VALID
		cUsado,;							//USADO
		"",;						//RELACAO
		"",;						//F3
		1,;									//NIVEL
		cReserv,;							//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;								//PROPRI
		"N",;								//BROWSE
		"A",;								//VISUAL
		"R",;								//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;	   					//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"N"})								//PYME
Endif

//Campos utilizados na armazenagem
lRet   := .F.
SX3->(DbSetOrder(1))	
SX3->(MsSeek("QK2"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "QK2"
	cOrdem  := Soma1(SX3->X3_ORDEM)
	lRet := .T.
EndIf
If lRet
	Aadd(aSX3,{"QK2",;					//Arquivo
		cOrdem,;				   		//Ordem
		"QK2_CHAVE",;					//Campo
		"C",;					   		//Tipo
		8,;						  		//Tamanho
		0,;						  		//Decimal
		"Cod. Ligacao",;				//Titulo
		"Cod.Vinculo",;					//Titulo SPA
		"Link Code",;			      	//Titulo ENG
		"Cod Lig Txt Condicao Test",;	//Descricao
		"",;  						//Descricao SPA
		"",;   						//Descricao ENG
		"",;		  				//Picture
		"",;   						//VALID
		cUsado,;						//USADO
		"",;						//RELACAO
		"",;						//F3
		1,;						   		//NIVEL
		cReserv,;				   		//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;							//PROPRI
		"N",;							//BROWSE
		"A",;							//VISUAL
		"R",;							//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;	   					//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"N"})							//PYME
Endif

SX3->(DbSetOrder(2))
If SX3->(MsSeek("QK1_PPAP")) //Este campo e somente visualizacao
	For nI := 1 To SX3->(FCount())
		If "X3_RESERV" $ SX3->(FieldName(nI))
			cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
		If "X3_USADO"  $ SX3->(FieldName(nI))
			cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
	Next 							
EndIf

lRet   := .F.
SX3->(DbSetOrder(1))	
SX3->(MsSeek("QKB"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "QKB"
	cOrdem  := Soma1(SX3->X3_ORDEM)
	lRet := .T.
EndIf
If lRet
	Aadd(aSX3,{"QKB",;						//Arquivo
		cOrdem,;							//Ordem
		"QKB_FTESTE",;						//Campo
		"C",;								//Tipo
		5,;									//Tamanho
		0,;							//Decimal
		"Freq. Teste",;						//Titulo
		"",;			   			//Titulo SPA
		"",;			      		//Titulo ENG
		"Frequencia de Teste",;				//Descricao
		"",;						//Descricao SPA
		"",;						//Descricao ENG
		"",;		  				//Picture
		"",;   						//VALID
		cUsado,;							//USADO
		"",;						//RELACAO
		"",;						//F3
		1,;									//NIVEL
		cReserv,;				   			//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;								//PROPRI
		"N",;								//BROWSE
		"A",;								//VISUAL
		"R",;								//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;	   					//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"N"})								//PYME

	cOrdem := Soma1(cOrdem)	 

	Aadd(aSX3,{"QKB",;						//Arquivo
		cOrdem,;							//Ordem
		"QKB_QTTEST",;						//Campo
		"C",;								//Tipo
		5,;									//Tamanho
		0,;							//Decimal
		"Qtd. Ens.",;						//Titulo
		"",;			   			//Titulo SPA
		"",;			      		//Titulo ENG
		"Quantidade Ensaiada",;				//Descricao
		"",;						//Descricao SPA
		"",;						//Descricao ENG
		"@!",;		  						//Picture
		"",;   						//VALID
		cUsado,;							//USADO
		"",;						//RELACAO
		"",;						//F3
		1,;									//NIVEL
		cReserv,;							//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;								//PROPRI
		"N",;								//BROWSE
		"A",;								//VISUAL
		"R",;								//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;	   					//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"N"})								//PYME
Endif


lRet   := .F.
SX3->(DbSetOrder(1))	
SX3->(MsSeek("QKD"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "QKD"
	cOrdem  := Soma1(SX3->X3_ORDEM)
	lRet := .T.
EndIf
If lRet
	Aadd(aSX3,{"QKD",;						//Arquivo
		cOrdem,;							//Ordem
		"QKD_FTESTE",;						//Campo
		"C",;								//Tipo
		5,;									//Tamanho
		0,;							//Decimal
		"Freq. Teste",;						//Titulo
		"",;			   			//Titulo SPA
		"",;			      		//Titulo ENG
		"Frequencia de Teste",;				//Descricao
		"",;						//Descricao SPA
		"",;						//Descricao ENG
		"",;		  				//Picture
		"",;   						//VALID
		cUsado,;							//USADO
		"",;						//RELACAO
		"",;						//F3
		1,;									//NIVEL
		cReserv,;							//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;								//PROPRI
		"N",;								//BROWSE
		"A",;								//VISUAL
		"R",;								//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;	   					//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"N"})								//PYME

	cOrdem := Soma1(cOrdem)
	
	Aadd(aSX3,{"QKD",;						//Arquivo
		cOrdem,;							//Ordem
		"QKD_QTTEST",;						//Campo
		"C",;								//Tipo
		5,;									//Tamanho
		0,;							//Decimal
		"Qtd. Ens.",;						//Titulo
		"",;			   			//Titulo SPA
		"",;			      		//Titulo ENG
		"Quantidade Ensaiada",;				//Descricao
		"",;						//Descricao SPA
		"",;						//Descricao ENG
		"@!",;		  						//Picture
		"",;   						//VALID
		cUsado,;							//USADO
		"",;						//RELACAO
		"",;						//F3
		1,;									//NIVEL
		cReserv,;							//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;								//PROPRI
		"N",;								//BROWSE
		"A",;								//VISUAL
		"R",;								//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;	   					//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"N"})								//PYME	
Endif
	
lRet   := .F.
SX3->(DbSetOrder(1))	
SX3->(MsSeek("QKI"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "QKI"
	cOrdem  := Soma1(SX3->X3_ORDEM)
	lRet := .T.
EndIf
If lRet

	Aadd(aSX3,{"QKI",;						//Arquivo
		cOrdem,;							//Ordem
		"QKI_IMDSID",;						//Campo
		"C",;								//Tipo
		20,;						   		//Tamanho
		0,;							//Decimal
		"Ident. IMDS",;						//Titulo
		"",;			   			//Titulo SPA
		"",;			      		//Titulo ENG
		"Identificador do Arquivo",;		//Descricao
		"",;						//Descricao SPA
		"",;						//Descricao ENG
		"",;		  				//Picture
		"",;   						//VALID
		cUsado,;							//USADO
		"",;						//RELACAO
		"",;						//F3
		1,;									//NIVEL
		cReserv,;							//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;								//PROPRI
		"N",;								//BROWSE
		"A",;								//VISUAL
		"R",;								//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;	   					//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"N"})								//PYME

	cOrdem := Soma1(cOrdem)	

	Aadd(aSX3,{"QKI",;				   		//Arquivo
		cOrdem,;							//Ordem
		"QKI_IMDSVE",;						//Campo
		"C",;								//Tipo
		8,;									//Tamanho
		0,;							//Decimal
		"Versao",;							//Titulo
		"",;			   			//Titulo SPA
		"",;			      		//Titulo ENG
		"Versao do Layout",;				//Descricao
		"",;						//Descricao SPA
		"",;						//Descricao ENG
		"",;		  				//Picture
		"",;   						//VALID
		cUsado,;							//USADO
		"",;						//RELACAO
		"",;						//F3
		1,;									//NIVEL
		cReserv,;							//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;								//PROPRI
		"N",;								//BROWSE
		"A",;								//VISUAL
		"R",;								//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;	   					//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"N"})								//PYME

	cOrdem := Soma1(cOrdem)	

	Aadd(aSX3,{"QKI",;				   		//Arquivo
		cOrdem,;							//Ordem
		"QKI_IMDSDT",;						//Campo
		"D",;					   			//Tipo
		8,;									//Tamanho
		0,;							//Decimal
		"Data Arq.",;						//Titulo
		"",;		  				//Titulo SPA
		"",;			      		//Titulo ENG
		"Data criacao do arquivo",;			//Descricao
		"",;						//Descricao SPA
		"",;						//Descricao ENG
		"",;		  				//Picture
		"",;   						//VALID
		cUsado,;							//USADO
		"",;						//RELACAO
		"",;						//F3
		1,;									//NIVEL
		cReserv,;							//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;								//PROPRI
		"N",;								//BROWSE
		"A",;								//VISUAL
		"R",;								//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;	   					//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"N"})								//PYME

	cOrdem := Soma1(cOrdem)	

	Aadd(aSX3,{"QKI",;				   		//Arquivo
		cOrdem,;							//Ordem
		"QKI_TMPROD",;						//Campo
		"C",;						//Tipo
		5,;							//Tamanho
		0,;							//Decimal
		"Tempo",;							//Titulo
		"",;			   			//Titulo SPA
		"",;			      		//Titulo ENG
		"Tempo de Producao",;				//Descricao
		"",;						//Descricao SPA
		"",;						//Descricao ENG
		"",;		  				//Picture
		"",;   						//VALID
		cUsado,;							//USADO
		"",;						//RELACAO
		"",;						//F3
		1,;									//NIVEL
		cReserv,;							//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;								//PROPRI
		"N",;								//BROWSE
		"A",;								//VISUAL
		"R",;								//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;	   					//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"N"})								//PYME

	cOrdem := Soma1(cOrdem)	

	Aadd(aSX3,{"QKI",;						//Arquivo
		cOrdem,;							//Ordem
		"QKI_FAXAPR",;						//Campo
		"C",;				   				//Tipo
		20,;					  			//Tamanho
		0,;							//Decimal
		"Fax Aprovad.",;					//Titulo
		"",;			   			//Titulo SPA
		"",;			      		//Titulo ENG
		"Fax do Aprovador",;				//Descricao
		"",;						//Descricao SPA
		"",;						//Descricao ENG
		"@!",;		  				//Picture
		"",;   						//VALID
		cUsado,;							//USADO
		"",;						//RELACAO
		"",;						//F3
		1,;									//NIVEL
		cReserv,;							//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;								//PROPRI
		"N",;								//BROWSE
		"A",;								//VISUAL
		"R",;								//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;	   					//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"N"})								//PYME

	cOrdem := Soma1(cOrdem)	

	Aadd(aSX3,{"QKI",;				  		//Arquivo
		cOrdem,;							//Ordem
		"QKI_EMAAPR",;						//Campo
		"C",;								//Tipo
		50,;								//Tamanho
		0,;							//Decimal
		"Email Aprov.",;					//Titulo
		"",;			   			//Titulo SPA
		"",;			      		//Titulo ENG
		"E-Mail do Aprovador",;				//Descricao
		"",;						//Descricao SPA
		"",;						//Descricao ENG
		"",;		  				//Picture
		"",;   						//VALID
		cUsado,;							//USADO
		"",;						//RELACAO
		"",;						//F3
		1,;									//NIVEL
		cReserv,;							//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;								//PROPRI
		"N",;								//BROWSE
		"A",;								//VISUAL
		"R",;								//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;	   					//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"N"})								//PYME

	cOrdem := Soma1(cOrdem)	

	Aadd(aSX3,{"QKI",;				 		//Arquivo
		cOrdem,;							//Ordem
		"QKI_FERCLI",;						//Campo
		"C",;								//Tipo
		1,;						   			//Tamanho
		0,;							//Decimal
		"Ferr. Client",;					//Titulo
		"",;			   			//Titulo SPA
		"",;			      		//Titulo ENG
		"Ferramentas do Cliente",;			//Descricao
		"",;						//Descricao SPA
		"",;						//Descricao ENG
		"",;		  				//Picture
		"",;   						//VALID
		cUsado,;							//USADO
		"",;						//RELACAO
		"",;						//F3
		1,;									//NIVEL
		cReserv,;							//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;								//PROPRI
		"N",;								//BROWSE
		"A",;								//VISUAL
		"R",;								//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;	   					//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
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
			IncProc("Atualizando Dicionario de Dados...") //
		Endif
	EndIf
Next i

If lSX3
	cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)

	//Help de Campos
	PutHelp("PQKI_IMDSDT",{"Informe a data de criacao do arquivo  ","caso o formato seja IMDS. Caso utilize ","um outro formato definido pelo Cli-","ente informe a data de confirmacao ","de recebimento."},{},{},.F.)
	PutHelp("PQK1_NALPRJ",{"Informe o nível de alteracao do Projet","o por ocasião desta revisão."},{},{},.F.)
	PutHelp("PQK1_ALTDOC",{"Informe quais documentos da engenharia","foram alterados por ocasiao desta   ","revisão."},{},{},.F.)
	PutHelp("PQK1_CODVCL",{"Informe o codigo utilizado pelo clien-","te para identificar vendedor."},{},{},.F.)
	PutHelp("PQK2_CHAVE" ,{"Codigo de ligação condicao de Teste."},{},{},.F.)
	PutHelp("PQKB_FTESTE",{"Informe a frequencia em que sao execu-","tados os testes."},{},{},.F.)
	PutHelp("PQKB_QTTEST",{"Informe a quantidade utilizada durante","os ensaios."},{},{},.F.)
	PutHelp("PQKD_FTESTE",{"Informe a frequencia em que sao execu-","tados os testes."},{},{},.F.)
	PutHelp("PQKD_QTTEST",{"Informe a quantidade utilizada durante","os ensaios."},{},{},.F.)
	PutHelp("PQKI_IMDSID",{"Informe o numero de identificacao do  ","arquivo IMDS."},{},{},.F.)
	PutHelp("PQKI_IMDSVE",{"Informe a versao do formato de regis- ","tros utilizado para a geracao do ar","quivo."},{},{},.F.)
	PutHelp("PQKI_TMPROD",{"Informe o tempo de produção de uma ta-","xa informada."},{},{},.F.)
	PutHelp("PQKI_FAXAPR",{"Informe o FAX do aprovador pelo clien-","te."},{},{},.F.)
	PutHelp("PQKI_EMAAPR",{"Informe o E-Mail do aprovador pelo cli","ente."},{},{},.F.)
    PutHelp("PQKI_FERCLI",{"Informe se as ferramentas do cliente  ","foram devidamente etiquetadas e nu-","meradas."},{},{},.F.)

	cTexto += 'Inclusao dos Help s de campo'+CHR(13)+CHR(10)
	
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QPPAtuSX6 ³ Autor ³ Cicero Odilio Cruz    ³ Data ³24/11/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PPAP                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function QPPAtuSX6()

Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''

aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
	"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
	
aadd(aSX6,{	Space(2),; 													//Filial
	"MV_QPPAPED",;	    												//Variavel
	"C",;																//Tipo
	"Indica se o layout dos formularios impressos sera",;            	//Descricao 1
	"",;
	"",;
	"impresso de acordo com a 3 Edicao ou posterior.  ",;				//Descricao 2
	"",;
	"",;
	"",;
	"",;
	"",;
	"4",;
	"",;
	"",;
	"S",;
	"N"})

ProcRegua(Len(aSX6))

dbSelectArea("SX6")
dbSetOrder(1)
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
			IncProc("Atualizando Parametros...") //
		EndIf
	EndIf
Next i

If lSX6
	cTexto := 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+cAlias+CHR(13)+CHR(10)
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
