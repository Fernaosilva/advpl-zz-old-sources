#include "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³UPDPLSDROG ³ Autor ³ Luciano Aparecido     ³ Data ³ 20.05.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualizacao das tabelas									   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPLS x Template Drogaria                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDPLSDROG()

Local aSays       := {}
Local aButtons 	  := {}
Local nOpca       := 0
Local aRecnoSM0   := {}     
Local lOpen       := .F.  
Local lOkEmp      := .F.
Local I 
Private cMessage
Private aArqUpd	  := {}
Private aREOPEN	  := {}
Private cCadastro := "Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "UPDPLSDROG"
Private cBops     := "00000146190"
Private cRef      := "Integração Plano de Saúde x Template Drogaria"
Private oMainWnd         
Private cAlias    := ''
Private nModulo	  :=0
cArqEmp := "SigaMat.Emp"
__cInterNet := Nil 
__lPyme     :=.F.

Set Dele On

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,"Esta rotina irá efetuar a compatibilização dos dicionários de dados, banco de dados e demais ajustes referentes ao bops abaixo:") 
aadd(aSays,"   Bops: " + cBops) 
aadd(aSays,"   Referência: " + cRef)
aadd(aSays," ")
aadd(aSays,"ATENÇÃO!!!") 
aadd(aSays,"Esta rotina deve ser utilizada em modo exclusivo ! ")
aadd(aSays,"Faça um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta botoes para janela de processamento                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
aadd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe janela de processamento                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FormBatch( cCadastro, aSays, aButtons,, 250, 880 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa calculo                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  nOpca == 1 
	If  Aviso("Compatibilizador", "Deseja confirmar o processamento do compatibilizador ?", {"Sim","Não"}) == 1 
        Processa({||UpdEmp(aRecnoSM0,lOpen)},"Processando","Aguarde, processando preparação dos arquivos",.F.) 
        For I := 1 To Len(aRecnoSM0)
			if aRecnoSM0[I,1]
				lOkEmp:=.T.
			    Exit
			Endif 
		Next I
        if lOkEmp
        	Final("Processamento concluído com sucesso !")
        Endif
    Endif
Endif
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PLSProc  ³ Autor ³ Luciano Aparecido     ³ Data ³ 07.04.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSProc(lEnd,aRecnoSM0,lOpen)

Local cTexto    := ''
Local cFile     := ""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|" 
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local lSel      :=.T.

ProcRegua(1)
IncProc("Verificando integridade dos dicionários....")
ProcessMessage()

If lOpen
	lSel:=.F.
	For nI := 1 To Len(aRecnoSM0)
		if ! aRecnoSM0[nI,1]
			loop
		Endif 
		lSel:=.T.
		SM0->(dbGoto(aRecnoSM0[nI,2]))
		RpcSetType(2) 
		RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
		nModulo 	 := 33 //SIGAPLS
		lMsFinalAuto := .F.
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += "Empresa: " +SM0->M0_CODIGO+" - "+SM0->M0_NOME+CHR(13)+CHR(10) 
		ProcRegua(12)
        
      	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o Arquivo de Campos  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("Analisando Arquivo de Campos"+"...")
		ProcessMessage()
		cTexto += PLSAtuSX3() 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o Arquivo de Indices ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("Atualizando SIX - Arquivo de Indíce...")
		cTexto += Replicate("-",120) + CHR(13) + CHR(10)
		cTexto += "SIX - Arquivo de Indíce" + CHR(13) + CHR(10)
		cTexto += " " + CHR(13) + CHR(10)
		cTexto += PLSAtuSIX()
		  
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Atualiza SX5                                                               |
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    IncProc("Atualizando SX5 - Tabelas Genéricas...") 
	    cTexto += Replicate("-",120) + CHR(13) + CHR(10)
	    cTexto += "SX5 - Tabelas Genéricas" + CHR(13) + CHR(10)
	    cTexto += " " + CHR(13) + CHR(10)
		cTexto += PLSAtuSX5() 
			
		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc("Atualizando estruturas. Aguarde"+"... ["+aArqUpd[nx]+"]") 
			ProcessMessage()
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso("Atenção!","Ocorreu um erro desconhecido durante a atualização da tabela: "+ aArqUpd[nx] + ". "+"Verifique a integridade do dicionário e da tabela.",{"Continuar"},2) 
				cTexto += "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela: "+aArqUpd[nx] +CHR(13)+CHR(10)
			EndIf
			dbSelectArea(aArqUpd[nx])
	  
		Next nX		
			
		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit 
		EndIf 
	Next nI 
		  
	If lOpen
		cTexto := "Log da atualização "+CHR(13)+CHR(10)+cTexto 
		if !lSel 
			cTexto+= "Não foram selecionadas nenhuma empresa para Atualização"
		Endif
		__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
		DEFINE FONT oFont NAME "Arial" SIZE 7,15 
		DEFINE MSDIALOG oDlg TITLE "Atualização concluída." From 0,0 to 420,680 PIXEL 
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 330,185 OF oDlg PIXEL  
		oMemo:bRClicked := {||AllwaysTrue() } 
		oMemo:oFont:=oFont
		DEFINE SBUTTON  FROM 195,300 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		DEFINE SBUTTON  FROM 195,270 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
		ACTIVATE MSDIALOG oDlg CENTER
	EndIf
	 
EndIf
		
Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSX3 ³ Autor ³ Luciano Aparecido     ³ Data ³ 07.04.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX3()

Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := ""
Local cOrdem         := ""
   
aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
			"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
			"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
			"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}
			
DbSelectarea("SX3") 

SX3->(DbSetOrder(1))	
SX3->(MsSeek("BI3"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BI3"
	cOrdem := SX3->X3_ORDEM
EndIf
	
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("BI3_DROGAR"))
	cTexto += "Incluído o campo "+"BI3_DROGAR" + CHR(13) + CHR(10)
	cOrdem := Soma1(cOrdem) 
		aAdd(aSX3,{	"BI3",;					// Arquivo
				cOrdem,;					// Ordem
				"BI3_DROGAR",;				// Campo
				"C",;						// Tipo
				1,;							// Tamanho
				0,;					 		// Decimal
				"T. Drogaria",;				// Titulo
				"",;			  			// Titulo SPA
				"",;			 			// Titulo ENG
				"Utilizar Templ.Drogaria",;	// Descricao
				"",;		 				// Descricao SPA
				"",;						// Descricao ENG
				"@!",;	   					// Picture
				"",;						// Valid
			Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),;// Usado
				"",;						// Relacao
				"",;						// F3
				1,;					   		// Nivel
				Chr(254)+Chr(192),;	   		// Reserv
				"",;						// Check
				"",;						// Trigger
				"S",;						// Propri
				"S",;						// Browse  
				"A",;						// Visual
				"R",;						// Context
				"",;						// Obrigat
				"",;						// VldUser
				"0=Não;1=Sim",;				// CBox
				"",;						// CBox SPA
				"",;						// CBox ENG
				"",;						// PictVar
				"T_PLSTGrOp()",;			// When
				"",;						// IniBrw
				"",;						// SXG
		  		"1",;						// Folder			
				"N",;						// PYME
		   		{"Indica se este Produto será",;
				 " habilitado para quem o utilizar ",;
		   		" dar direito à compra no Template",;
		   		 "Drogaria"}})// HELP

Endif

SX3->(DbSetOrder(1))	
SX3->(MsSeek("SLQ"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SLQ"
	cOrdem := SX3->X3_ORDEM
EndIf
	
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("SLQ_MATRIC"))
	cTexto += "Incluído o campo "+"LQ_MATRIC" + CHR(13) + CHR(10)
	cOrdem := Soma1(cOrdem) 
		aAdd(aSX3,{	"SLQ",;					// Arquivo
				cOrdem,;					// Ordem
				"LQ_MATRIC",;				// Campo
				"C",;						// Tipo
				17,;						// Tamanho
				0,;					 		// Decimal
				"Matricula PLS",;			// Titulo
				"",;			  			// Titulo SPA
				"",;			 			// Titulo ENG
				"Matricula Usuário PLS",;	// Descricao
				"",;		 				// Descricao SPA
				"",;						// Descricao ENG
				"@!",;	   					// Picture
				"",;						// Valid
			Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),;// Usado
				"",;						// Relacao
				"",;						// F3
				1,;					   		// Nivel
				Chr(254)+Chr(192),;	   		// Reserv
				"",;						// Check
				"",;						// Trigger
				"S",;						// Propri
				"S",;						// Browse  
				"V",;						// Visual
				"R",;						// Context
				"",;						// Obrigat
				"",;						// VldUser
				"",;						// CBox
				"",;						// CBox SPA
				"",;						// CBox ENG
				"",;						// PictVar
				"",;						// When
				"",;						// IniBrw
				"",;						// SXG
		  		"1",;						// Folder			
				"N",;						// PYME
		   		{"Indica a Matricula do Usuário",;
				 " para gravar no Título à Gerar."}})// HELP

Endif

SX3->(DbSetOrder(2))
If SX3->(DbSeek("SLQ_CLIENTE"))
	cTexto += "Alterado o campo "+"LQ_CLIENTE" + CHR(13) + CHR(10)
	cOrdem := Soma1(cOrdem) 
		aAdd(aSX3,{	"SLQ",;					// Arquivo
				NIL,;						// Ordem
				"LQ_CLIENTE",;				// Campo
				NIL,;						// Tipo
				NIL,;						// Tamanho
				NIL,;					 	// Decimal
				NIL,;		   				// Titulo
				NIL,;			  			// Titulo SPA
				NIL,;			 			// Titulo ENG
		   		NIL,;						// Descricao
				NIL,;		 				// Descricao SPA
				NIL,;						// Descricao ENG
				NIL,;	   					// Picture
				"ExistCpo('	SA1', M->LQ_CLIENTE+PADR(M->LQ_LOJA, 2)) .AND. If(nModulo == 12,LJ7VALCLI(),.T.)  .and. T_PLVLDMAT()",;		// Valid
				NIL,;						// Usado
				NIL,;						// Relacao
				NIL,;						// F3
				NIL,;						// Nivel
				NIL,;	   	   				// Reserv
				NIL,;						// Check
				NIL,;						// Trigger
				NIL,;						// Propri
				NIL,;						// Browse  
				NIL,;						// Visual
				NIL,;						// Context
				NIL,;						// Obrigat
				NIL,;						// VldUser
				NIL,;						// CBox
				NIL,;						// CBox SPA
				NIL,;						// CBox ENG
				NIL,;						// PictVar
				NIL,;						// When
				NIL,;						// IniBrw
				NIL,;						// SXG
		  		NIL,;						// Folder			
				NIL,;						// PYME
		   		NIL})// HELP

Endif

SX3->(DbSetOrder(1))	
SX3->(MsSeek("SL1"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SL1"
	cOrdem := SX3->X3_ORDEM
EndIf
	
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("SL1_MATRIC"))
	cTexto += "Incluído o campo "+"L1_MATRIC" + CHR(13) + CHR(10)
	cOrdem := Soma1(cOrdem) 
		aAdd(aSX3,{	"SL1",;					// Arquivo
				cOrdem,;					// Ordem
				"L1_MATRIC",;				// Campo
				"C",;						// Tipo
				17,;						// Tamanho
				0,;					 		// Decimal
				"Matricula PLS",;			// Titulo
				"",;			  			// Titulo SPA
				"",;			 			// Titulo ENG
				"Matricula Usuário PLS",;	// Descricao
				"",;		 				// Descricao SPA
				"",;						// Descricao ENG
				"@!",;	   					// Picture
				"",;						// Valid
			Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),;// Usado
				"",;						// Relacao
				"",;						// F3
				1,;					   		// Nivel
				Chr(254)+Chr(192),;	   		// Reserv
				"",;						// Check
				"",;						// Trigger
				"S",;						// Propri
				"S",;						// Browse  
				"A",;						// Visual
				"R",;						// Context
				"",;						// Obrigat
				"",;						// VldUser
				"",;						// CBox
				"",;						// CBox SPA
				"",;						// CBox ENG
				"",;						// PictVar
				"",;						// When
				"",;						// IniBrw
				"",;						// SXG
		  		"1",;						// Folder			
				"N",;						// PYME
		   		{"Indica a Matricula do Usuário",;
				 " para gravar no Título à Gerar."}})// HELP

Endif

SX3->(DbSetOrder(1))	
SX3->(MsSeek("SE1"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SE1"
	cOrdem := SX3->X3_ORDEM
EndIf
	
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("E1_TIPREG"))
	cTexto += "Incluído o campo "+"E1_TIPREG" + CHR(13) + CHR(10)
	cOrdem := Soma1(cOrdem) 
		aAdd(aSX3,{	"SE1",;					// Arquivo
				cOrdem,;					// Ordem
				"E1_TIPREG",;				// Campo
				"C",;						// Tipo
				2,;						// Tamanho
				0,;					 		// Decimal
				"Tipo Registro",;			// Titulo
				"",;			  			// Titulo SPA
				"",;			 			// Titulo ENG
				"Tipo Registro Matricula PLS",;	// Descricao
				"",;		 				// Descricao SPA
				"",;						// Descricao ENG
				"@!",;	   					// Picture
				"",;						// Valid
			Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),;// Usado
				"",;						// Relacao
				"",;						// F3
				1,;					   		// Nivel
				Chr(254)+Chr(192),;	   		// Reserv
				"",;						// Check
				"",;						// Trigger
				"S",;						// Propri
				"S",;						// Browse  
				"A",;						// Visual
				"R",;						// Context
				"",;						// Obrigat
				"",;						// VldUser
				"",;						// CBox
				"",;						// CBox SPA
				"",;						// CBox ENG
				"",;						// PictVar
				"",;						// When
				"",;						// IniBrw
				"",;						// SXG
		  		"1",;						// Folder			
				"N",;						// PYME
		   		{"Indica a o Tipo Registro da",;
				 " Matricula Usuário PLS."}})// HELP

Endif

ProcRegua(Len(aSX3))
   
SX3->(dbSelectArea("SX3"))
SX3->(DbSetOrder(2))	
For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
	
	  	If !MsSeek(aSX3[i,3])
			SX3->(RecLock("SX3",.T.))
		Else
			SX3->(RecLock("SX3",.F.))
		EndIf
		lSX3	:= .T.
		If !(aSX3[i,1]$cAlias)
			cAlias += IIf(Empty(cAlias),"","/") + aSX3[i,1]
			aAdd(aArqUpd,aSX3[i,1])
		EndIf
		For j:=1 To Len(aSX3[i])
			If j <> Len(aSX3[i]) // Help  
				If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				Endif
			Else
				If aSX3[i,j] != NIL
		  			PutHelp("P"+aSX3[i,3],aSX3[i,j],aSX3[i,j],aSX3[i,j],.T.) 
		  		Endif
		  	EndIf
		Next j
		dbCommit()
		MsUnLock()
	  
	  	IncProc("Atualizando Dicionário de Dados"+"...("+aSX3[i,1]+")")  
		ProcessMessage()
	  
	EndIf
Next i
	
If lSX3
	cTexto += 'Foram alteradas as estruturas das seguintes tabelas conforme detalhado: '+cAlias+CHR(13)+CHR(10) 
EndIf

Return cTexto  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSIX ³ Autor ³ Luciano Aparecido     ³ Data ³ 03.01.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos indices...         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSIX()

Local aSIX           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local cTexto         := ''
LOCAL lSix 			 := .F.

aEstrut:= { "INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

DbSelectarea("SIX")
SIX->(DbSetOrder(1))

If !SIX->(MsSeek("BSQ9"))
	aAdd(aSIX,{	"BSQ",;										// INDICE
				"9",;										// ORDEM
				"BSQ_FILIAL + BSQ_NUMORI + BSQ_TIPORI + BSQ_USUARI",;	// CHAVE
				"Tit. Orig. + Tipo Tit. + Matric Usuario",;		// Descricao 
				"Tit. Orig. + Tipo Tit. + Matric Usuario",;		// Descricao Espanhol
				"Tit. Orig. + Tipo Tit. + Matric Usuario",;		// Descricao ingles
				"S",;										// PROPRI
				"",;										// F3
				"",;										// NICK NAME
				"S"})										// SHOW PESQ
Endif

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
		
		If PadR(Upper(AllTrim(CHAVE)),160) != PadR(Upper(AllTrim(aSIX[i,3])),160)
			aAdd(aArqUpd,aSIX[i,1])
			lSix := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias += IIf(Empty(cAlias),"","/") + aSIX[i,1]
			EndIf
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			cTexto  += ("Índice " + aSix[i][2] + ": " + aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10))
			If lDelInd
				TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			Endif	
		EndIf
		IncProc("Atualizando índices...")
		ProcessMessage()
	EndIf
Next i

If lSix
	cTexto := 'Índices criados/alterados para as seguintes tabelas: '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto 
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSX5   ³ Autor ³ Luciano Aparecido     ³ Data ³ 27.11.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Alteração SX5                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PLSAtuSX5()

Local cTexto := ''

DBSelectArea("SX5")
SX5->(dbSetOrder(1))
If !SX5->(dbSeek(xFilial("SX5")+"24"+"PS"))
	SX5->(RecLock("SX5",.T.))
	SX5->X5_TABELA  := "24"
	SX5->X5_CHAVE   :=  "PS"		
	SX5->X5_DESCRI  := "FORMA PAGTO INTEGRAÇÃO PLANO DE SAÚDE"
	SX5->X5_DESCSPA := "."
	SX5->X5_DESCENG := "."
	SX5->(MsUnlock())
Endif	

cTexto += 'Incluída a Forma de Pagamento PS' + CHR(13) + CHR(10)

Return cTexto            
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UpdEmp   ³ Autor ³ Luciano Aparecido     ³ Data ³ 15.05.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Trata Empresa. Verifica as Empresas para Atualizar         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

static function  UpdEmp(aRecnoSM0,lOpen) 
		
Local cVar     := Nil
Local oDlg     := Nil
Local cTitulo  := "Escolha a(s) Empresa(s) que será(ão) Atualizada(s)" 
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := Nil
Local bCode := {||oDlg:End(),Processa({|lEnd| PlsProc(@lEnd,aRecnoSM0,lOpen)},"Processando","Aguarde, processando preparação dos arquivos",.F.)} 
Private lChk     := .F.
Private oLbx := Nil

If ( lOpen := MyOpenSm0Ex() )
	
	dbSelectArea("SM0")
	/////////////////////////////////////////
	//| Carrega o vetor conforme a condicao |/
	//////////////////////////////////////////
	dbGotop()
	
	While !Eof() 
  		If Ascan(aRecnoSM0,{ |x| x[3] == M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			Aadd(aRecnoSM0,{lMark,Recno(),M0_CODIGO,M0_CODFIL,M0_NOME+"/ "+M0_FILIAL})
		EndIf			
		dbSkip()
	EndDo	

	///////////////////////////////////////////////////
	//| Monta a tela para usuario visualizar consulta |
	///////////////////////////////////////////////////
	If Len( aRecnoSM0 ) == 0
   		Aviso( cTitulo, "Nao existe bancos a consultar", {"Ok"} ) 
   		Return
   	Endif

	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,500 PIXEL
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
  	" ", "Recno", "Cod Empresa","Cod Filial","Empresa /Filial" ; 
  	SIZE 230,095 OF oDlg PIXEL ON dblClick(aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1],oLbx:Refresh())

	oLbx:SetArray( aRecnoSM0)
	oLbx:bLine := {|| {Iif(aRecnoSM0[oLbx:nAt,1],oOk,oNo),;
                       aRecnoSM0[oLbx:nAt,2],;
                       aRecnoSM0[oLbx:nAt,3],;
                       aRecnoSM0[oLbx:nAt,4],;
                       aRecnoSM0[oLbx:nAt,5]}}
     
	////////////////////////////////////////////////////////////////////
	//| Para marcar e desmarcar todos 
	////////////////////////////////////////////////////////////////////

	@ 110,10 CHECKBOX oChk VAR lChk PROMPT "Marca/Desmarca" SIZE 60,007 PIXEL OF oDlg ; 
      ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
 
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER 
	
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MyOpenSM0Ex()

Local lOpen := .F. 
Local nLoop := 0 

For nLoop := 1 to 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 
	If  ! Empty(Select("SM0")) 
		lOpen := .T. 
		dbSetIndex("SIGAMAT.IND") 
		Exit	
	EndIf
	Sleep( 500 ) 
Next nLoop 

If  ! lOpen
	Aviso( "Atenção !", "Não foi possível a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 )
EndIf                                 

Return(lOpen) 
