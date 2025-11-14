#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDQNC07.CH"
#DEFINE USADO  "€€€€€€€€€€€€€€ "  	// NAO ALTERAR
#DEFINE RESERV "şA"              	// USADO

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDQNC07 ³ Autor ³Leonardo Quintania    ³ Data ³ 07.06.11  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das tabelas do modulo QNC                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Projeto Phoenix							                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDQNC07

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil
__lPyme := .F.

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 
PRIVATE lEnd     
PRIVATE nModulo	 := 36 //SIGAQNC

Set Dele On

lHistorico 	:= MsgYesNo(STR0001, STR0002) //"Deseja efetuar a atualização do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !"###"Atenção"
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE STR0003 //"Atualização do Dicionário"

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| QNCProc(@lEnd)},STR0004,STR0005,.F.),IIf(lEnd,Final(STR0006),oMainWnd:End())),oMainWnd:End())	// "Processando"###"Aguarde , processando preparação dos arquivos"###"Atualização efetuada!"

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QNCProc  ³ Autor ³ Leonardo Quintania   ³ Data ³ 07.06.11  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Projeto Phoenix					   					      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function QNCProc(lEnd)

Local cTexto    := ''
Local cFile     := ""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local aRecnoSM0 := {}     
Local lOpen     := .F.

ProcRegua(1)
IncProc(STR0007)	//"Verificando integridade dos dicionários...."
If ( lOpen := MyOpenSm0Ex() )
	DbSelectArea("SM0")
	DbGotop()
	While !Eof() 
  		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 //So adiciona no aRecnoSM0 se a empresa for diferente
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		EndIf			
		dbSkip()
	EndDo	
		
	If lOpen
		For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(2) 
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			nModulo		:= 37 //SIGAQNC
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0008+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)	//"Empresa : "
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ProcRegua(8)
			IncProc(STR0010) //"Analisando Dicionario de Dados..."
			cTexto += QNCAtuSX3()			
            
  			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o HELP dos campos
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ajustaHlp()
            
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc(STR0014+" ["+aArqUpd[nx]+"]")    //"Atualizando estruturas. Aguarde..."
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso(STR0002,STR0015+ aArqUpd[nx] + STR0016,{STR0017},2) //"Ateção"###"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
					cTexto += STR0018+aArqUpd[nx] +CHR(13)+CHR(10)
				EndIf
			Next nX		
		
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		   
		If lOpen
			
			cTexto := STR0018+CHR(13)+CHR(10)+cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0019 From 3,0 to 340,417 PIXEL //"Atualizacao concluida "
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
			
		EndIf 
		
	EndIf
EndIf 	
                                                                                   '
Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QNCAtuSX3 ³ Autor ³ Leonardo Quintania    ³ Data ³07.06.11  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de Processamento da Gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaQNC - Projeto Phoenix							      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function QNCAtuSX3()

Local aSX3         := {}
Local aEstrut      := {}
Local i            := 0
Local j            := 0
Local lSX3	       := .F.
Local cTexto       := ''
Local cAlias       := ''
Local lRet         := .F.
Local cOrdem       := 1

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
			"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
			"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
			"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"	,;
			"X3_IDXSRV"	,"X3_ORTOGRA","X3_IDXFLD"}

DbSelectArea("SX3")
SX3->(DbSetOrder(1))	
SX3->(MsSeek("QUP"+"Z",.T.))
SX3->(DbSkip(-1))
lRet   := .F.
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "QUP"
	cOrdem  := Soma1(SX3->X3_ORDEM)
	lRet := .T.
Else      
	cOrdem  := "01"
	lRet := .T.
EndIf

If lRet //01
	Aadd(aSX3,{"QUP",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QUP_PARSEQ",;						//Campo
		"C",;								//Tipo
		1,;						   			//Tamanho
		0,;						   			//Decimal
		"Prl. Sequen?",;					//Titulo
		"Sec. Paral?",;					    //Titulo SPA
		"Prl. Sequen?",;		      		//Titulo ENG
		"Paralelismo Sequencial",;			//Descricao
		"Secuencial Paralelo",;				//Descricao SPA
		"Parallel Sequential",;				//Descricao ENG
		"@!",;		  		 				//Picture
		"Pertence('12') .AND. Q120VldSeq(1)",;		//VALID
		USADO,;								//USADO
		"'2'",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
		"S",;								//PROPRI
		"N",;								//BROWSE
		"A",;								//VISUAL
		"R",;								//CONTEXT
		"",;							    //OBRIGAT
		"",;					   			//VLDUSER
		"1=Sim;2=Nao",;			         	//CBOX
		"1=Sí;2=No",;				     	//CBOX SPA
		"1=Yes;2=No",;			    		//CBOX ENG
		"",;								//PICTVAR
		"",;								//WHEN
		"",;								//INIBRW
		"",;								//SXG
		"",;								//FOLDER
		"S",;								//PYME
		"N",;                               //IDXSRV
		"N",;                               //ORTOGRA
		"N"})								//IDXFLD

	aPHelpPor := {"Informe se a etapa será paralela",;
				  "Sequencial(1-Sim/2-Não)",;   
				  "Caso a etapa faça parte de paralelismo,",;
			      "a geração dessa etapa será feita",;
				  "conforme a alocação da etapa pai." } 
				  
	aPHelpEng := {"Indicate whether the step will be parallel",;
				  "Sequential (1-Yes/2-No)",;   
				  "If the step is part of parallelism,",;
			      "the generation of this step is done",;
				  "as the allocation step father." } 
				  
	aPHelpSpa := {"Indique si el paso será paralelo",;
				  "Secuencial (1-Sí/2-No)",;   
				  "Si el paso es parte de paralelismo,",;
			      "la generación de este paso se realiza",;
				  "como el padrastro de asignación" }  
				  
	PutHelp("PQUP_PARSEQ",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
			
EndIf


DbSelectArea("SX3")
SX3->(DbSetOrder(1))	
SX3->(MsSeek("QUP"+"Z",.T.))
SX3->(DbSkip(-1))
lRet   := .F.
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "QUP"
	cOrdem  := Soma1(SX3->X3_ORDEM)
	lRet := .T.
Else      
	cOrdem  := "01"
	lRet := .T.
EndIf

If lRet //01
	Aadd(aSX3,{"QUP",;					//Arquivo
		cOrdem,;				   			//Ordem
		"QUP_RESP2",;						//Campo
		"C",;									//Tipo
		242,;						   		//Tamanho
		0,;						   		//Decimal
		"Recursos",;						//Titulo
		"",;					   			//Titulo SPA
		"",;		      					//Titulo ENG
		"Recursos Adicionais",;				//Descricao
		"",;									//Descricao SPA
		"",;									//Descricao ENG
		"@!",;		  		 				//Picture
		"",;									//VALID
		USADO,;								//USADO
		"",;									//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV,;								//RESERV
		"",;									//CHECK
		"",;									//TRIGGER
		"S",;									//PROPRI
		"N",;									//BROWSE
		"A",;									//VISUAL
		"R",;									//CONTEXT
		"",;							    	//OBRIGAT
		"",;					   			//VLDUSER
		"",;			         			//CBOX
		"",;				     				//CBOX SPA
		"",;			    					//CBOX ENG
		"",;									//PICTVAR
		".F.",;								//WHEN
		"",;									//INIBRW
		"",;									//SXG
		"",;									//FOLDER
		"S",;									//PYME
		"N",;									//IDXSRV
		"N",;                         //ORTOGRA
		"N"})									//IDXFLD

	aPHelpPor := {	"Informe outros recursos para    ",;
 						"esta etapa, alem do recurso     ",;   
						"principal ja informado no campo ",;
						"responsavel                     ",;
						"" } 
				  
	aPHelpEng := {	"Informe outros recursos para    ",;
 						"esta etapa, alem do recurso     ",;   
						"principal ja informado no campo ",;
						"responsavel                     ",;
						"" } 
				  
	aPHelpSpa := {	"Informe outros recursos para    ",;
 						"esta etapa, alem do recurso     ",;   
						"principal ja informado no campo ",;
						"responsavel                     ",;
						"" } 
				  
	PutHelp("PQUP_RESP2",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
			
EndIf


DbSelectArea("SX3")
SX3->(DbSetOrder(1))	
SX3->(MsSeek("QI5"+"Z",.T.))
SX3->(DbSkip(-1))
lRet   := .F.
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "QI5"
	cOrdem  := Soma1(SX3->X3_ORDEM)
	lRet := .T.
Else      
	cOrdem  := "01"
	lRet := .T.
EndIf

If lRet //02
	Aadd(aSX3,{"QI5",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QI5_PARSEQ",;						//Campo
		"C",;								//Tipo
		1,;						   			//Tamanho
		0,;						   			//Decimal
		"Prl. Sequen?",;					//Titulo
		"Sec. Paral?",;					    //Titulo SPA
		"Prl. Sequen?",;		      		//Titulo ENG
		"Paralelismo Sequencial",;			//Descricao
		"Secuencial Paralelo",;				//Descricao SPA
		"Parallel Sequential",;				//Descricao ENG
		"@!",;		  		 				//Picture
		"Pertence('12')",;				  	//VALID
		USADO,;								//USADO
		"'2'",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
		"S",;								//PROPRI
		"N",;								//BROWSE
		"A",;								//VISUAL
		"R",;								//CONTEXT
		"",;							    //OBRIGAT
		"",;					   			//VLDUSER
		"1=Sim;2=Nao",;			         	//CBOX
		"1=Sí;2=No",;				     	//CBOX SPA
		"1=Yes;2=No",;			    		//CBOX ENG
		"",;								//PICTVAR
		"",;								//WHEN
		"",;								//INIBRW
		"",;								//SXG
		"",;								//FOLDER
		"S",;								//PYME
		"N",;                               //IDXSRV
		"N",;                               //ORTOGRA
		"N"})								//IDXFLD

	aPHelpPor := {"Utiliza paralelismo sequencialmente?"}
			  
	aPHelpEng := {"Uses parallelism sequentially?"} 
				  
	aPHelpSpa := {"Utiliza el paralelismo de forma secuencial?"} 
				  
	PutHelp("PQI5_PARSEQ",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
			
	cOrdem  := Soma1(cOrdem)
EndIf   

If lRet //01
	Aadd(aSX3,{"QI5",;					//Arquivo
		cOrdem,;				   			//Ordem
		"QI5_MAT2",;						//Campo
		"C",;									//Tipo
		242,;						   		//Tamanho
		0,;						   		//Decimal
		"Recursos",;						//Titulo
		"",;					   			//Titulo SPA
		"",;		      					//Titulo ENG
		"Recursos Adicionais",;				//Descricao
		"",;									//Descricao SPA
		"",;									//Descricao ENG
		"@!",;		  		 				//Picture
		"",;									//VALID
		USADO,;								//USADO
		"",;									//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV,;								//RESERV
		"",;									//CHECK
		"",;									//TRIGGER
		"S",;									//PROPRI
		"N",;									//BROWSE
		"A",;									//VISUAL
		"R",;									//CONTEXT
		"",;							    	//OBRIGAT
		"",;					   			//VLDUSER
		"",;			         			//CBOX
		"",;				     				//CBOX SPA
		"",;			    					//CBOX ENG
		"",;									//PICTVAR
		".F.",;								//WHEN
		"",;									//INIBRW
		"",;									//SXG
		"",;									//FOLDER
		"S",;									//PYME
		"N",;									//IDXSRV
		"N",;                         //ORTOGRA
		"N"})									//IDXFLD

	aPHelpPor := {	"Informe outros recursos para    ",;
 						"esta etapa, alem do recurso     ",;   
						"principal ja informado no campo ",;
						"responsavel                     ",;
						"" } 
				  
	aPHelpEng := {	"Informe outros recursos para    ",;
 						"esta etapa, alem do recurso     ",;   
						"principal ja informado no campo ",;
						"responsavel                     ",;
						"" } 
				  
	aPHelpSpa := {	"Informe outros recursos para    ",;
 						"esta etapa, alem do recurso     ",;   
						"principal ja informado no campo ",;
						"responsavel                     ",;
						"" } 
				  
	PutHelp("PQI5_MAT2",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
			
EndIf

SX3->(DbSetOrder(2)) 
If SX3->(MsSeek("QUP_RESP"))
	RecLock("SX3",.F.)
	SX3->X3_VALID := AllTrim(SX3->X3_VALID) + " .And. Q120VldSeq(2)"
	SX3->(MsUnLock())
EndIf

If SX3->(MsSeek("QUP_TRFACT"))
	RecLock("SX3",.F.)
	SX3->X3_VALID := AllTrim(SX3->X3_VALID) + " .And. Q120VldSeq(2)"
	SX3->(MsUnLock())
EndIf

ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))	
For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !DbSeek(aSX3[i,3])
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
			IncProc(STR0020)	//"Atualizando Dicionario de Arquivos..."
		Endif
	EndIf
Next i

cTexto := STR0022+cAlias+CHR(13)+CHR(10) //"Foram alteradas as estruturas das seguintes tabelas : "

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ AjustaHlpº Autor ³ Leonardo Quintania º Data ³  08/06/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao dos Helps de Campos    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDQNC07  												  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ajustaHlp() 
Local aHelpPor := {}
Local aHelpSpa := {}
Local aHelpEng := {}

aHelpPor :=	{"O tipo de alocação e o responsável "    ,"pela etapa não poderão ser alterados ","quando a etapa for paralelismo sequêncial."}			  
aHelpSpa :=	{"El tipo de asignación y responsable "   ,"el paso no puede ser cambiado "       ,"cuando el paso es el paralelismo secuencial."}
aHelpEng :=	{"The type of allocation and responsible ","the step can not be changed "         ,"when the step is sequential parallelism."}
PutHelp("PQ120PSEQ",aHelpPor,aHelpEng,aHelpSpa,.F.)     

aHelpPor :=	{'Altere o campo "Prl. Sequen." para "Não" ',"e então proceda com as alterações."}
aHelpSpa := {'Cambie el campo"Sec. Paral."a "No " '     ,"y luego proceder con los cambios." }
aHelpEng :=	{'Change the field" Prl. Sequen." to "No" ' ,"and then proceed with the changes."}
PutHelp("SQ120PSEQ",aHelpPor,aHelpEng,aHelpSpa,.F.)

Return 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³ Leonardo Quintania   ³ Data ³07.06.11  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaQNC - Projeto Phoenix							      ³±±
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
	Aviso( STR0002+" !", STR0031, { "Ok" }, 2 )  //"Atencao !" #### "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
	lEnd := .F.
Else
	lEnd := .T.
EndIf                                 

Return( lOpen )
