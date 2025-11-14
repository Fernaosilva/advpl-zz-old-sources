#INCLUDE "Protheus.ch"
#INCLUDE "UPDQIE.ch"
//ATENCAO NAO MUDAR OS DEFINES
#DEFINE USADO_I  "€€€€€€€€€€€€€€€"  // Usado por Todos os Módulos
#DEFINE RESERV_I "”€"               // Usado QIE / NO BROWSE
#DEFINE RESERV_II "„€"				
#DEFINE OBRIGAT  " "                // OBRIGATORIO

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDQIE   ³ Autor ³Cicero Odilio Cruz     ³ Data ³ 31.01.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das tabelas do modulo QIE                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaQIE - Criação de campos BOPs 103737					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDQIE()                  

Local lMigrador := If(Type("__UpDate101")<>"U",__UpDate101,.F.)  
cArqEmp := "SigaMat.Emp"
__cInterNet := Nil
__lPyme := .F.

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 
PRIVATE lEnd     
PRIVATE nModulo	 := 21 //SIGAQIE

Set Dele On

If !lMigrador
	lHistorico 	:= MsgYesNo(STR0002,STR0001)  //"Deseja efetuar a atualização do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !"###"Atenção"
	
	DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE STR0002 //"Atualização do Dicionário"
	
	ACTIVATE WINDOW oMainWnd ;
		ON INIT If(lHistorico,(Processa({|lEnd| QIEProc(@lEnd, lMigrador)},STR0004,STR0005,.F.),IIf(lEnd,Final(STR0006),oMainWnd:End())),oMainWnd:End()) //"Processando"###"Aguarde , processando preparação dos arquivos"###"Atualização efetuada!"
	
Else 
	lHistorico 	:= .T.
	QIEProc(@lEnd, lMigrador)
EndIf


Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QIEProc  ³ Autor ³ Cicero Odilio Cruz    ³ Data ³ 31/01/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao QIE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function QIEProc(lEnd, lMigrador)
Local cTexto    := ''
Local cFile     := ""
Local cMask     := STR0007//"Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local aRecnoSM0 := {}     
Local lOpen     := .F.

If !lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(1)
	IncProc(STR0008) //"Verificando integridade dos dicionários...."
Else	
	UpdSet01(1)
	UpdInc01(STR0008,.T.) //"Verificando integridade dos dicionários...."
EndIf
If ( lOpen := MyOpenSm0Ex(lMigrador) )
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
			nModulo		:= 21 //SIGAQIE
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0009+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)//"Empresa : "
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
				ProcRegua(8)

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza os Perguntes.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				IncProc(STR0010)//"Analisando Perguntes..."
				cTexto += QIEAtuSX1(lMigrador)

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza os Dicionario de Arquivos.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				IncProc(STR0011)//"Analisando Dicionario de Arquivos..."
				cTexto += QIEAtuSX2(lMigrador)

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza os Dicionario de Dados.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				IncProc(STR0012)//"Analisando Dicionario de Dados..."
				cTexto += QIEAtuSX3(lMigrador)			
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza os indices.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				IncProc(STR0013+STR0009+SM0->M0_CODIGO+STR0014+SM0->M0_CODFIL+"-"+SM0->M0_NOME)//"Analisando arquivos de índices. "###"Empresa : "###" Filial : " 
				cTexto += QIEAtuSIX(lMigrador)				
	
			Else	
				UpdSet01(8)
				UpdInc01(STR0010,.T.) 
				cTexto += QIEAtuSX1(lMigrador)

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza os Dicionario de Arquivos.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				UpdInc01(STR0011,.T.)
				cTexto += QIEAtuSX2(lMigrador)

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza os Dicionario de Dados.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				UpdInc01(STR0012,.T.)
				cTexto += QIEAtuSX3(lMigrador)			
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza os indices.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				UpdInc01(STR0013+STR0009+SM0->M0_CODIGO+STR0014+SM0->M0_CODFIL+"-"+SM0->M0_NOME,.T.)//"Analisando arquivos de índices. "###"Empresa : "###" Filial : "
				cTexto += QIEAtuSIX(lMigrador)

			EndIf

			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				If !lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
					IncProc(STR0015+aArqUpd[nx]+"]") //"Atualizando estruturas. Aguarde... ["
				Else	
					UpdInc01(STR0015+aArqUpd[nx]+"]",.T.) //"Atualizando estruturas. Aguarde... ["
				EndIf
				
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If !lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
					If __GetX31Error()
						Alert(__GetX31Trace())
						Aviso(STR0016,STR0017 + aArqUpd[nx] + STR0018,{STR0019},2)//"Atencao!"###"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
						cTexto += STR0020 +aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualizacao da tabela : "
					EndIf
				Else	
					UpdInc01(__GetX31Trace(),.T.) // 
					UpdInc01(SRT0020+ aArqUpd[nx] + STR0018,.T.)  //"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."
				EndIf

			Next nX		
		
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		   
		If lOpen .AND.  !lMigrador
			
			cTexto := STR0021+CHR(13)+CHR(10)+cTexto //"Log da atualizacao "
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0022 From 3,0 to 340,417 PIXEL //"Atualizacao concluida "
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
±±³Fun‡…o    ³QIEAtuSX3 ³ Autor ³ Cicero Odilio Cruz    ³ Data ³24/11/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao QNC                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function QIEAtuSX3(lMigrador)
Local aSX3         := {}
Local aEstrut      := {}
Local i            := 0
Local j            := 0
Local lSX3	       := .F.
Local lIncSX3      := .F.
Local cTexto       := ''
Local cAlias       := ''
Local lRet         := .F.
Local cOrdem       := 0  
//Indica se o BOPs foi aplicado
//Local l103737   := IIF(QEL->(FieldPos('QEL_NISERI')) > 0,.t.,.f.)
//Armazeno o Tamanho do campo
Local nTamNISERI := TamSx3("D1_DOC")[1]+TamSx3("D1_SERIE")[1]+TamSx3("D1_ITEM")[1]
Local nTamDOC 	 := TamSx3("D1_DOC")[1]
Local nTamSERIE  := TamSx3("D1_SERIE")[1]
Local nTamITEM 	 := TamSx3("D1_ITEM")[1]

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

dbSelectArea("SX3")
SX3->(DbSetOrder(1))	
SX3->(MsSeek("QEL"+"Z",.T.))
SX3->(dbSkip(-1))
lRet   := .F.
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "QEL"
	cOrdem  := Soma1(SX3->X3_ORDEM)
	lRet := .T.
EndIf
If lRet
	Aadd(aSX3,{"QEL",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QEL_NISERI",;						//Campo
		"C",;								//Tipo
		nTamNISERI,;						   	//Tamanho
		0,;						   			//Decimal
		"Agr.N.Fiscal",;					//Titulo
		"",;								//Titulo SPA
		"",;			      	   			//Titulo ENG
		"Nota Fiscal/Serie/Item",;			//Descricao
		"",;								//Descricao SPA
		"",;								//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			   					//VALID
		USADO_I,;							//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
		"",;								//PROPRI
		"N",;								//BROWSE
		"",;								//VISUAL
		"",;								//CONTEXT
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
		"S"})								//PYME    
	
	cOrdem  := Soma1(cOrdem)			
	
	Aadd(aSX3,{"QEL",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QEL_TIPONF",;						//Campo
		"C",;								//Tipo
		1,;						   			//Tamanho
		0,;						   			//Decimal
		"Tipo de NF",;						//Titulo
		"",;								//Titulo SPA
		"",;			      	   			//Titulo ENG
		"Tipo de Nota Fiscal",;		   		//Descricao
		"",;								//Descricao SPA
		"",;								//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			   					//VALID
		USADO_I,;							//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_II,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
		"",;								//PROPRI
		"N",;								//BROWSE
		"",;								//VISUAL
		"",;								//CONTEXT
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
		"S"})								//PYME 		
Endif

//Campos utilizados na armazenagem
lRet   := .F.
SX3->(DbSetOrder(1))	
SX3->(MsSeek("QER"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "QER"
	cOrdem  := Soma1(SX3->X3_ORDEM)
	lRet := .T.
EndIf
If lRet
	Aadd(aSX3,{"QER",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QER_NISERI",;						//Campo
		"C",;								//Tipo
		nTamNISERI,;						   	//Tamanho
		0,;						   			//Decimal
		"Agr.N.Fiscal",;					//Titulo
		"",;								//Titulo SPA
		"",;			      	   			//Titulo ENG
		"Nota Fiscal/Serie/Item",;			//Descricao
		"",;								//Descricao SPA
		"",;								//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			   					//VALID
		USADO_I,;							//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
		"",;								//PROPRI
		"N",;								//BROWSE
		"",;								//VISUAL
		"",;								//CONTEXT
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

	cOrdem  := Soma1(cOrdem)			
	
	Aadd(aSX3,{"QER",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QER_TIPONF",;						//Campo
		"C",;								//Tipo
		1,;						   			//Tamanho
		0,;						   			//Decimal
		"Tipo de NF",;						//Titulo
		"",;								//Titulo SPA
		"",;			      	   			//Titulo ENG
		"Tipo de Nota Fiscal",;		   		//Descricao
		"",;								//Descricao SPA
		"",;								//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			   					//VALID
		USADO_I,;							//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_II,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
		"",;								//PROPRI
		"N",;								//BROWSE
		"",;								//VISUAL
		"",;								//CONTEXT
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
		"S"})								//PYME 
Endif

//Campos utilizados na armazenagem
lRet   := .F.
SX3->(DbSetOrder(1))	
SX3->(MsSeek("QEY"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "QEY"
	cOrdem  := Soma1(SX3->X3_ORDEM)
	lRet := .T.
EndIf
If lRet
	Aadd(aSX3,{"QEY",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QEY_NTFISC",;						//Campo
		"C",;								//Tipo
		nTamDOC,;						   	//Tamanho
		0,;						   			//Decimal
		"Nota Fiscal",;						//Titulo
		"",;								//Titulo SPA
		"",;			      	   			//Titulo ENG
		"Nota Fiscal",;						//Descricao
		"",;								//Descricao SPA
		"",;								//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			   					//VALID
		USADO_I,;							//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
		"",;								//PROPRI
		"",;								//BROWSE
		"",;								//VISUAL
		"",;								//CONTEXT
		OBRIGAT,;							//OBRIGAT
		"",;					   			//VLDUSER
		"",;	   							//CBOX
		"",;								//CBOX SPA
		"",;								//CBOX ENG
		"",;								//PICTVAR
		"",;								//WHEN
		"",;								//INIBRW
		"018",;								//SXG
		"",;								//FOLDER
		"S"})								//PYME

	cOrdem  := Soma1(cOrdem)			
	
	Aadd(aSX3,{"QEY",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QEY_SERINF",;						//Campo
		"C",;								//Tipo
		nTamSERIE,;						   			//Tamanho
		0,;						   			//Decimal
		"Serie NF",;						//Titulo
		"",;								//Titulo SPA
		"",;			      	   			//Titulo ENG
		"Serie de Nota Fiscal",;		   		//Descricao
		"",;								//Descricao SPA
		"",;								//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			   					//VALID
		USADO_I,;							//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_II,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
		"",;								//PROPRI
		"",;								//BROWSE
		"",;								//VISUAL
		"",;								//CONTEXT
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
		"S"})                               //PYME

	cOrdem  := Soma1(cOrdem)			
	
	Aadd(aSX3,{"QEY",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QEY_ITEMNF",;						//Campo
		"C",;								//Tipo
		nTamITEM,;						   			//Tamanho
		0,;						   			//Decimal
		"Item NF",;					   		//Titulo
		"",;								//Titulo SPA
		"",;			      	   			//Titulo ENG
		"Item de Nota Fiscal",;		   		//Descricao
		"",;								//Descricao SPA
		"",;								//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			   					//VALID
		USADO_I,;							//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_II,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
		"",;								//PROPRI
		"N",;								//BROWSE
		"",;								//VISUAL
		"",;								//CONTEXT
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
		"S"})								//PYME
	cOrdem  := Soma1(cOrdem)			
	
	Aadd(aSX3,{"QEY",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QEY_TIPONF",;						//Campo
		"C",;								//Tipo
		1,;						   			//Tamanho
		0,;						   			//Decimal
		"Tipo de NF",;						//Titulo
		"",;								//Titulo SPA
		"",;			      	   			//Titulo ENG
		"Tipo de Nota Fiscal",;		   		//Descricao
		"",;								//Descricao SPA
		"",;								//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			   					//VALID
		USADO_I,;							//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_II,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
		"",;								//PROPRI
		"N",;								//BROWSE
		"",;								//VISUAL
		"",;								//CONTEXT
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
		"S"})			                 	//PYME
Endif

//Campos utilizados na armazenagem
lRet   := .F.
SX3->(DbSetOrder(1))	
SX3->(MsSeek("QEZ"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "QEZ"
	cOrdem  := Soma1(SX3->X3_ORDEM)
	lRet := .T.
EndIf
If lRet
	Aadd(aSX3,{"QEZ",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QEZ_NTFISC",;						//Campo
		"C",;								//Tipo
		nTamDOC,;						   	//Tamanho
		0,;						   			//Decimal
		"Nota Fiscal",;						//Titulo
		"",;								//Titulo SPA
		"",;			      	   			//Titulo ENG
		"Nota Fiscal",;						//Descricao
		"",;								//Descricao SPA
		"",;								//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			   					//VALID
		USADO_I,;							//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
		"",;								//PROPRI
		"",;								//BROWSE
		"",;								//VISUAL
		"",;								//CONTEXT
		OBRIGAT,;							//OBRIGAT
		"",;					   			//VLDUSER
		"",;	   							//CBOX
		"",;								//CBOX SPA
		"",;								//CBOX ENG
		"",;								//PICTVAR
		"",;								//WHEN
		"",;								//INIBRW
		"018",;								//SXG
		"",;								//FOLDER
		"S"})								//PYME

	cOrdem  := Soma1(cOrdem)			
	
	Aadd(aSX3,{"QEZ",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QEZ_SERINF",;						//Campo
		"C",;								//Tipo
		nTamSERIE,;						   			//Tamanho
		0,;						   			//Decimal
		"Serie NF",;						//Titulo
		"",;								//Titulo SPA
		"",;			      	   			//Titulo ENG
		"Serie de Nota Fiscal",;		   		//Descricao
		"",;								//Descricao SPA
		"",;								//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			   					//VALID
		USADO_I,;							//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_II,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
		"",;								//PROPRI
		"",;								//BROWSE
		"",;								//VISUAL
		"",;								//CONTEXT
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
		"S"})                               //PYME

	cOrdem  := Soma1(cOrdem)			
	
	Aadd(aSX3,{"QEZ",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QEZ_ITEMNF",;						//Campo
		"C",;								//Tipo
		nTamITEM,;						   			//Tamanho
		0,;						   			//Decimal
		"Item NF",;					   		//Titulo
		"",;								//Titulo SPA
		"",;			      	   			//Titulo ENG
		"Item de Nota Fiscal",;		   		//Descricao
		"",;								//Descricao SPA
		"",;								//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			   					//VALID
		USADO_I,;							//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_II,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
		"",;								//PROPRI
		"N",;								//BROWSE
		"",;								//VISUAL
		"",;								//CONTEXT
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
		"S"})								//PYME
	cOrdem  := Soma1(cOrdem)			
	
	Aadd(aSX3,{"QEZ",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QEZ_TIPONF",;						//Campo
		"C",;								//Tipo
		1,;						   			//Tamanho
		0,;						   			//Decimal
		"Tipo de NF",;						//Titulo
		"",;								//Titulo SPA
		"",;			      	   			//Titulo ENG
		"Tipo de Nota Fiscal",;		   		//Descricao
		"",;								//Descricao SPA
		"",;								//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			   					//VALID
		USADO_I,;							//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_II,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
		"",;								//PROPRI
		"N",;								//BROWSE
		"",;								//VISUAL
		"",;								//CONTEXT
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
		"S"})			                 	//PYME
Endif

ProcRegua(Len(aSX3))

SX3->(DbSetOrder(2))	

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If Ascan(aArqUpd,aSX3[i,1]) == 0
			cTexto += STR0023 + aSX3[i,1] + CRLF //" Atualização da Tabela     "
			Aadd(aArqUpd,aSX3[i,1])
		Endif
		If !dbSeek(aSX3[i,3])
			RecLock("SX3",.T.)
			lIncSX3 := .T.
			cTexto += STR0024 + aSX3[i,3] + CRLF //" Criacao do Campo   "
		Else
			RecLock("SX3",.F.)
			lIncSX3 := .F.
			cTexto += STR0025 + aSX3[i,3] + CRLF  //"    Atualização do campo "
		Endif
		For j:=1 To Len(aSX3[i])
			If lIncSX3
				If FieldPos(aEstrut[j])>0 
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			EndIf
			If !lIncSX3   // Na atualização não altera a ordem
				If FieldPos(aEstrut[j])>0 .AND. !(aEstrut[j] $ "X3_ORDEM")
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf			
			EndIf
		Next j
		dbCommit()
		MsUnLock()
	EndIf
	If !lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		IncProc(STR0026) //"Atualizando Dicionario de Dados..."
	Else	
		UpdInc01(STR0026,.T.) //"Atualizando Dicionario de Dados..."
	EndIf
	
Next i

If lSX3
	cTexto := STR0027+cAlias+CHR(13)+CHR(10) //"Foram alteradas as estruturas das seguintes tabelas : "

	PutHelp("PQER_TIPONF",{"Tipo da Nota Fiscal         "},{},{},.F.)
	PutHelp("PQEL_TIPONF",{"Tipo da Nota Fiscal         "},{},{},.F.)
EndIf

Return cTexto


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QIEAtuSIX ³ Autor ³Cicero Cruz            ³ Data ³01/02/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao QIE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function QIEAtuSIX(lMigrador)
//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME SHOWPESQ
Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''
Local lDelInd   := .F.

aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

	Aadd(aSIX,{"QEL",;
		"3",;
		"QEL_FILIAL+QEL_FORNEC+QEL_LOJFOR+QEL_PRODUT+QEL_NISERI+QEL_TIPONF+DTOS(QEL_DTENTR)+QEL_LOTE+QEL_LABOR",;
		"Fornecedor + Loja Fornec. + Produto + Agr.N.Fiscal + Tipo NF + Data En",;
		"Proveedor + Tda. Proveed + Producto + Agr. Fact. + Tipo Fact. + Fch En",;
		"Supplier + Suppl. Unit + Product + Grp.Invoice + Inv. Type + Delivery",;
		"S",;
		"",;
		"",;
		"N"})

	Aadd(aSIX,{"QEP",;
		"2",;
		"QEP_FILIAL+QEP_CODTAB+QEP_FORNEC+QEP_LOJFOR+QEP_PRODUT+QEP_NTFISC+QEP_SERINF+QEP_ITEMNF+QEP_TIPONF+DTOS(QEP_DTENTR)+QEP_LOTE+QEP_NUMSEQ",;
		"Status + Fornecedor + Loja Fornec. + Produto + Nota Fiscal + Serie N.F",;
		"Estatus + Proveedor + Tda. Provee + Producto + Factura + Serie Fact. +",;
		"Status + Supplier + Suppl. Unit + Product + Invoice + Inv. Series + In",;
		"S",;
		"",;
		"",;
		"N"})
		
	Aadd(aSIX,{"QEZ",;
		"3",;
		"QEZ_FILIAL+QEZ_FORNEC+QEZ_LOJFOR+QEZ_GRUPO+QEZ_NTFISC+QEZ_SERINF+QEZ_ITEMNF+QEZ_TIPONF+DTOS(QEZ_DTENTR)+QEZ_LOTE+QEZ_ENSAIO",;
		"Fornecedor + Loja Fornec. + Grupo + Nota Fiscal + Serie NF + Item NF +",;
		"Proveedor + Tda. Proveed + Grupo + Factura + Serie Fact + Item Fact +",;
		"Supplier + Suppl. Unit + Group + Invoice + Invoice Ser. + Invoice Item",;
		"S",;
		"",;
		"",;
		"S"})

	Aadd(aSIX,{"QEY",;
		"4",;
		"QEY_FILIAL+QEY_FORNEC+QEY_LOJFOR+QEY_PRODUT+QEY_NTFISC+QEY_SERINF+QEY_ITEMNF+QEY_TIPONF+DTOS(QEY_DTENTR)+QEY_LOTE+QEY_ENSAIO",;
		"Fornecedor + Loja Fornec. + Produto + Nota Fiscal + Serie NF + Item NF",;
		"Proveedor + Tda. Proveed + Producto + Factura + Serie Fact + Item Fact",;
		"Supplier + Suppl. Unit + Product + Invoice + Invoice Ser. + Invoice It",;
		"S",;
		"",;
		"",;
		"S"})
		
	Aadd(aSIX,{"QEK",;
		"E",;
		"QEK_FILIAL+QEK_FORNEC+QEK_LOJFOR+QEK_PRODUT+QEK_NTFISC+QEK_SERINF+DTOS(QEK_DTENTR)+QEK_LOTE+QEK_NUMSEQ",;
		"Forn/Cliente + Loja + Produto + Nota Fiscal + Serie N.F. + Data Entreg",;
		"Proveedor + Tda. Proveed + Producto + Factura + Serie Fact. + Fch Entr",;
		"Supp/Client + Store + Product + Invoice + Inv.Series + Delivery Dt. + ",;
		"S",;
		"",;
		"",;
		"N"}) 
		
	Aadd(aSIX,{"QER",;
		"5",;
		"QER_FILIAL+QER_PRODUT+QER_REVI+QER_FORNEC+QER_LOJFOR+QER_NISERI+QER_TIPONF+QER_LOTE+QER_LABOR+QER_ENSAIO+DTOS(QER_DTMEDI)+QER_HRMEDI",;
		"Produto + Revisao + Fornecedor + Loja Fornec. + Agr.N.Fiscal + Tipo de",;
		"Producto + Revision + Proveedor + Tda. Proveed + Agr. Factura + Tipo d",;
		"Product + Revision + Supplier + Suppl. Unit + Grp.Invoice + Inv. Type",;
		"S",;
		"",;
		"",;
		"S"})
		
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
		If !lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
			IncProc(STR0028)//"Atualizando índices..."
		Else	
			UpdInc01(STR0028,.T.)//"Atualizando índices..."
		EndIf
		
	EndIf
Next i

If lSix
	cTexto += STR0029+cAlias+CHR(13)+CHR(10)//"indices atualizados  : "
EndIf

Return cTexto
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QIEAtuSX1 ³ Autor ³Cicero Cruz            ³ Data ³11/02/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos SX1                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao SX1                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function QIEAtuSX1(lMigrador)
Local nTamNota := TamSx3("D1_DOC")[1]
Local lSX1	   := .F.
Local cPerg    := ""
Local cTexto       := ''

dbSelectArea("SX1")
dbSetOrder(1)

If dbSeek("QPR050    10")
	lSX1 := .T.
	cPerg += "QPR050    10 / "   
   	RecLock("SX1",.F.)
   	SX1->X1_TAMANHO 	:= nTamNota
   	SX1->X1_GRPSXG   := "018"
   	MsUnLock()
Endif

If dbSeek("QPR50R    04")
	lSX1 := .T.
	cPerg += "QPR50R    04 / "  
   	RecLock("SX1",.F.)
   	SX1->X1_TAMANHO  := nTamNota
   	SX1->X1_GRPSXG   := "018"
   	MsUnLock()
Endif    

If dbSeek("QER030    13")
	lSX1 := .T.
	cPerg += "QER030    13 / "  
   	RecLock("SX1",.F.)
   	SX1->X1_TAMANHO  := nTamNota
   	SX1->X1_GRPSXG   := "018"
   	SX1->X1_F3       := "QEK2"
   	MsUnLock()
Endif

If dbSeek("QER040    16")
	lSX1 := .T.
	cPerg += "QER040    16 / "  
   	RecLock("SX1",.F.)
   	SX1->X1_TAMANHO  := nTamNota
   	SX1->X1_GRPSXG   := "018"  
   	SX1->X1_F3       := "QEK2"         
   	MsUnLock()
Endif

If dbSeek("QER050    08")
	lSX1 := .T.
	cPerg += "QER050    08 / "  
   	RecLock("SX1",.F.)
   	SX1->X1_TAMANHO  := nTamNota
   	SX1->X1_GRPSXG   := "018"
	SX1->X1_F3       := "QEK2"
   	MsUnLock()
Endif

If dbSeek("QER170    08")
	lSX1 := .T.
	cPerg += "QER170    08 / "  
   	RecLock("SX1",.F.)
   	SX1->X1_TAMANHO  := nTamNota
   	SX1->X1_GRPSXG   := "018"
	SX1->X1_F3       := "QEK2"
   	MsUnLock()
Endif

If dbSeek("QER200    12")
	lSX1 := .T.
	cPerg += "QER200    12 / "  
   	RecLock("SX1",.F.)
   	SX1->X1_TAMANHO  := nTamNota
   	SX1->X1_GRPSXG   := "018"
	SX1->X1_F3       := "QEK2"
   	MsUnLock()
Else
	PutSx1("QER200","12","Nota Fiscal ?","¿Factura ?"   ,"Invoice ?"       ,"mv_chc","C",nTamNota,0,0,"G","","QEK2","018","","mv_par12",,,,,,,,,,,,,,,,,{"Digite o numero da Nota Fiscal."},{"Enter invoice number."},{"Digite el numero de factura."})
	PutSx1("QER200","13","Serie NF ?"   ,"¿Serie Fact.?","Invoice Series ?","mv_chd","C",3       ,0,0,"G","",""    ,""   ,"","mv_par13",,,,,,,,,,,,,,,,,{"Digite a serie da Nota Fiscal."} ,{"Enter invoice series."},{"Digite la serie de factura."})
Endif

If dbSeek("QIE210    03")
	lSX1 := .T.
	cPerg += "QIE210    03 / "  
   	RecLock("SX1",.F.)
   	SX1->X1_TAMANHO  := nTamNota
   	SX1->X1_GRPSXG   := "018"
	SX1->X1_F3       := "QEK2"
   	MsUnLock()
Endif

If dbSeek("QER270    14")
	lSX1 := .T.
	cPerg += "QER270    14 / "  
   	RecLock("SX1",.F.)
   	SX1->X1_TAMANHO  := nTamNota
   	SX1->X1_GRPSXG   := "018"
	SX1->X1_F3       := "QEK2"
   	MsUnLock()
Endif

If lSX1
	cTexto += STR0030+cPerg+CHR(13)+CHR(10) //"Pergunte(s) Atualizado(s)  : "
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QIEAtuSX2 ³ Autor ³Cicero Cruz            ³ Data ³01/02/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao QIE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function QIEAtuSX2 (lMigrador)
Local 	aSX2   	:= 	{}
Local 	aEstrut	:= 	{}
Local 	nI     	:=	0
Local 	nJ     	:= 	0
Local 	lSX2 	:= 	.F.
//Local 	cPath	:=	""
//Local 	cNome	:=	""
Local	cTexto	:=	""
Local	lNew	:=	.F.
//
aEstrut := {"X2_CHAVE", "X2_UNICO"}
//
Aadd(aSX2,{"QEL",;				//X2_CHAVE
	"QEL_FILIAL+QEL_FORNEC+QEL_LOJFOR+QEL_PRODUT+QEL_NISERI+QEL_TIPONF+DTOS(QEL_DTENTR)+QEL_LOTE+QEL_LABOR"})	//X2_UNICO

Aadd(aSX2,{"QER",;				//X2_CHAVE
	"QER_FILIAL+QER_PRODUT+QER_REVI+QER_FORNEC+QER_LOJFOR+QER_NISERI+QER_TIPONF+DTOS(QER_DTENTR)+QER_LOTE+QER_LABOR+QER_ENSAIO+DTOS(QER_DTMEDI)+QER_HRMEDI"})	//X2_UNICO

Aadd(aSX2,{"QEZ",;				//X2_CHAVE
	"QEZ_FILIAL+QEZ_FORNEC+QEZ_LOJFOR+QEZ_GRUPO+QEZ_NTFISC+QEZ_SERINF+QEZ_ITEMNF+DTOS(QEZ_DTENTR)+QEZ_LOTE+QEZ_ENSAIO"})	//X2_UNICO

Aadd(aSX2,{"QEY",;				//X2_CHAVE
	"QEY_FILIAL+QEY_FORNEC+QEY_LOJFOR+QEY_PRODUT+QEY_NTFISC+QEY_SERINF+QEY_ITEMNF+QEY_TIPONF+DTOS(QEY_DTENTR)+QEY_LOTE+QEY_ENSAIO"})	//X2_UNICO

ProcRegua (Len (aSX2))

DbSelectArea("SX2")
SX2->(DbSetOrder(1))

For nI := 1 To Len (aSX2)
	If SX2->(DbSeek (aSX2[nI][1]))
		lNew	:= .F.
		lSX2	:= .T.

		RecLock("SX2", lNew)
		For nJ := 1 To Len (aSX2[nI])
			If (SX2->(FieldPos (aEstrut[nJ]))>0)
				SX2->(FieldPut (FieldPos (aEstrut[nJ]), aSX2[nI, nJ]))
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
    
	EndIf
	If !lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		IncProc(STR0031)//"Atualizando Dicionario de Arquivos..."
	Else	
		UpdInc01(STR0031,.T.) //"Atualizando Dicionario de Arquivos..."
	EndIf
Next nI

If (lSX2)
	cTexto := STR0032+CHR(13)+CHR(10) //"- Cadastro de tabelas foi alterada. Favor reindexar a tabela: SX2"
	cTexto += CHR(13)+CHR(10)
EndIf

Return (cTexto)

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
Static Function MyOpenSM0Ex(lMigrador)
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
	If !lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		Aviso( STR0016, STR0033, { "Ok" }, 2 ) //"Atencao !"###"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
	Else	
		UpdInc01(STR0033,.T.) //"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
	EndIf
	lEnd := .F.
Else
	lEnd := .T.
EndIf                                 

Return( lOpen ) 
