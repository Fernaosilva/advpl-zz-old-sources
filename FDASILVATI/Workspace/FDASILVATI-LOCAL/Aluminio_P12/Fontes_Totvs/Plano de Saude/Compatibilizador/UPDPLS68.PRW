#INCLUDE "protheus.ch"
#INCLUDE "UPDGHPAD.ch"
                      
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLS68  ³ Autor ³ Leonardo Candido     ³ Data ³ 02.01.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualizacao da tabela BBC - Modulo Plano de Saude           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Plano de Saude                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±                 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function UPDPLS68() 
    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOpca			:= 0
Local aSays			:= {}, aButtons := {}   
Local aRecnoSM0		:= {}  
Local lOpen     	:= .F.  
Private nModulo 	:= 33 // modulo SIGAPLS
Private cMessage
Private aArqUpd		:= {}
Private aREOPEN		:= {} 
Private oMainWnd 
Private cCadastro	:= STR0001 // "Compatibilizador de Dicionários x Banco de dados"
Private cCompat		:= "UPDPLS68"
Private cChamado	:= "TEEYGX"
Private cRef		:= "Atualização Base Dados - Campos: BBB_INCISS,BBC_INCISS e BGQ_INCISS"
Set Dele On      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texTo para janela de processamenTo                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSays,STR0002)  //"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
AADD(aSays,STR0003)//"e demais ajustes referentes a Chamado abaixo:"
AADD(aSays,"   Chamado: " + cChamado)
AADD(aSays,STR0004 + cRef +CRLF)  //"   Referência: "  
AADD(aSays," ")
AADD(aSays, STR0005)   //"Atenção: efetuar backup dos dicionários e do banco de dados previamente "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta botoes para janela de processamenTo                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe janela de processamenTo                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FormBatch( cCadastro, aSays, aButtons,, 230 )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa calculo                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  nOpca == 1
	If  Aviso(STR0006, STR0007, {"Sim","Não"}) == 1
          Processa({||UpdEmp(aRecnoSM0,lOpen)},STR0008,STR0009,.F.)//"Processando", "Aguarde , processando preparação dos arquivos"
    EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim do programa                                                            |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ProcATU   ³ Autor ³                       ³ Data ³ 04/07/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamenTo da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDPLS68													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ProcATU(lEnd,aRecnoSM0,lOpen)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cTexTo    	:= ""
Local cFile     	:= ""
Local cMask     	:= "Arquivos TexTo (*.TXT) |*.txt|"
Local nRecno    	:= 0
Local nI        	:= 0
Local nX        	:= 0
Local cCodigo		:= ""

ProcRegua(1)
IncProc(STR0010)//"Verificando integridade dos dicionários...."

If lOpen
	
	lSel:=.F.
	For nI := 1 To Len(aRecnoSM0)
		dbSelectArea("SM0")
		dbGotop()
		SM0->(dbGoto(aRecnoSM0[nI,9]))
		
		If !aRecnoSM0[nI,1] .OR. SM0->M0_CODIGO == cCodigo   // Se for o mesmo Grupo Empresa nao e necessario rodar novamente
			Loop
		EndIf
		lSel:=.T.
		
		RpcSetType(2)
		RpcSetEnv(  SM0->M0_CODIGO, FWGETCODFILIAL )
		cCodigo := SM0->M0_CODIGO
		nModulo := 33 // modulo SIGAPLS
		lMsFinalAuTo := .F.
		cTexTo += Replicate("-",128)+CHR(13)+CHR(10)
		cTexTo += STR0025 + aRecnoSM0[nI][2]+CHR(13)+CHR(10) //"Grupo Empresa: "
		
		ProcRegua(12)
		
		Begin Transaction
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o dicionario de dados.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("Analisando Dicionarios...")
		cTexTo += PLSAtuSX3()//GRUPO EMPRESA 13
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza SX7					   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("Atualizando dicionário de campos...")
		cTexto += PLSAtuSX7()
	   
		End Transaction
		
		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc(STR0016 +"["+aArqUpd[nx]+"]")
			If Select(aArqUpd[nx])>0
				dbSelectArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(STR0017,STR0019 + aArqUpd[nx] + STR0018 ,{STR0030},2) //"Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : " //". Verifique a integridade do dicionario e da tabela."  // "Continuar"
				cTexTo += STR0019 +aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
			EndIf
			dbSelectArea(aArqUpd[nx])
		Next nX
		
		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf
	Next nI
	
	If lOpen
		
		cTexTo := STR0020 + CHR(13) + CHR(10) + cTexTo //"Log da atualizacao "
		
		If !lSel
			cTexto+= STR0026//"Não foram selecionadas nenhuma empresa para Atualização"
		EndIf
		__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
		
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
		DEFINE MSDIALOG oDlg TITLE STR0021+" ["+cChamado+"]"+ STR0022  From 3,0 TO 340,417 PIXEL  //"Atualizador   Atualizacao concluida."
		@ 5,5 GET oMemo  VAR cTexTo MEMO SIZE 200,145 OF oDlg PIXEL
		oMemo:bRClicked := {||AllwaysTrue()}
		oMemo:oFont:=oFont
		DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),Iif(cFile="",.T.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
		ACTIVATE MSDIALOG oDlg CENTER
		
	EndIf
EndIf

Return(Nil)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³04/07/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDPLS68			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MyOpenSM0Ex()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
	Aviso( STR0017, STR0023, { "Ok" }, 2 ) //Atenção , "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
EndIf

Return( lOpen )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSX3  ³ Autor ³ MICROSIGA             ³ Data ³ 04/07/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ UPDPLS68                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PlsAtuSX3()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aSX3      := {}
Local aEstrut   := {}
Local aHelp     := {}
Local aHelpB    := {}
Local aHelpC    := {}
Local nI        := 0
Local nJ        := 0
Local cTexTo    := ""
Local cAlias    := ""
Local cOrdem    := "01"
Local cOrdemB   := "01"
Local cOrdemC   := "01"
    
aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
			"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
			"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
			"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

SX3->( dbSetOrder(2) )// X3_CAMPO

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela BBB					  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SX3->( !MsSeek("BBB_INCISS") )
    
   AADD(aHelp,'Incide ISS ?')
     
    SX3->(dbSetOrder(1))// X3_ARQUIVO + X3_ORDEM
	SX3->(dbSeek("BBB"))
	While !SX3->(Eof()) .And. AllTrim(SX3->X3_ARQUIVO) == "BBB"
		cOrdem := Soma1(cOrdem)
		SX3->(dbSkip())
	End
   
   	cTexto += "SX3 - campo criado na tabela BBB: BBB_INCISS, ocupando a posição "+ cOrdem +" no configurador. Caso necessite altere a ordenação do campo."+ CHR(13) + CHR(10)
   	AADD(aSX3,{ "BBB",;  					// Arquivo
                cOrdem,;               		// Ordem
                "BBB_INCISS",;	      		// Campo
                "C",;                		// Tipo
                1,;	                		// Tamanho
                0,;                	   		// Decimal
                "Incide ISS ?",;           	// Titulo
                "Incide ISS ?",;         	// Titulo SPA
                "Incide ISS ?",;           	// Titulo ENG
                "Incide ISS ?",;           	// Descricao
                "Incide ISS ?",;         	// Descricao SPA
                "Incide ISS ?",;           	// Descricao ENG
                "@!",;               		// Picture
                "",; 				        // Valid
				"€€€€€€€€€€€€€€ ",;         // Usado
				'',;					    // Relacao
				"",;						// F3
				0,;					   		// Nivel
				"ƒ€",;						// Reserv
				"",;						// Check
				"",;						// Trigger
				"",;						// Propri
				"",;						// Browse
				"A",;						// Visual
				"R",;						// Context
				"",;						// Obrigat
				"",;						// VldUser
				"1=Sim;0=Nao",;				// CBox
				"",;						// CBox SPA
				"",;						// CBox ENG
				"",;						// PictVar
				"",;						// When
				"",;						// IniBrw
				"",;						// SXG
				"",;						// Folder			
				"S",;						// PYME
				aHelp})						// HELP			
Else
	SX3->( dbSetOrder(2) )// X3_CAMPO
    SX3->( MsSeek("BBB_INCISS") )
    
    cOrdem := SX3->X3_ORDEM
	
	cTexto += "SX3 - campo BBB_INCISS ja criado. Sua ordenação atual é " +cOrdem+ ". Consulte as configurações do campo no configurador e certifique-se de que o campo";
			  +" seja do tipo Caracter, possua tamanho = 1, picture = @! e";
			  +" cBox = "+'"1=Sim;0=Nao"'+ CHR(13) + CHR(10)
	AADD(aSX3,{ "BBB",;  					// Arquivo
	                Nil,;               		// Ordem
	                "BBB_INCISS",;	      		// Campo
	                "C",;                		// Tipo
	                1,;	                		// Tamanho
	                0,;                	   		// Decimal
	                Nil,;           			// Titulo
	                Nil,;         				// Titulo SPA
	                Nil,;           			// Titulo ENG
	                Nil,;           			// Descricao
	                Nil,;         				// Descricao SPA
	                Nil,;           			// Descricao ENG
	                "@!",;               		// Picture
	                Nil,; 				        // Valid
					"€€€€€€€€€€€€€€ ",;         // Usado
					'',; 						// Relacao
					Nil,;						// F3
					0,;					   		// Nivel
					Nil,;						// Reserv
					Nil,;						// Check
					Nil,;						// Trigger
					Nil,;						// Propri
					Nil,;						// Browse
					Nil,;						// Visual
					Nil,;						// Context
					Nil,;						// Obrigat
					Nil,;						// VldUser
					"1=Sim;0=Nao",;				// CBox
					Nil,;						// CBox SPA
					Nil,;						// CBox ENG
					Nil,;						// PictVar
					Nil,;						// When
					Nil,;						// IniBrw
					Nil,;						// SXG
					Nil,;						// Folder			
					Nil})						// PYME
EndIf               

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela BBC					  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SX3->( !MsSeek("BBC_INCISS") )
    
   AADD(aHelpB,'Incide ISS ?')
     
    SX3->(dbSetOrder(1))// X3_ARQUIVO + X3_ORDEM
	SX3->(dbSeek("BBC"))
	While !SX3->(Eof()) .And. AllTrim(SX3->X3_ARQUIVO) == "BBC"
		cOrdemB := Soma1(cOrdemB)
		SX3->(dbSkip())
	End
   
   	cTexto += "SX3 - campo criado na tabela BBC: BBC_INCISS, ocupando a posição "+ cOrdemB +" no configurador. Caso necessite altere a ordenação do campo."+ CHR(13) + CHR(10)
   	AADD(aSX3,{ "BBC",;  					// Arquivo
                cOrdem,;               		// Ordem
                "BBC_INCISS",;	      		// Campo
                "C",;                		// Tipo
                1,;	                		// Tamanho
                0,;                	   		// Decimal
                "Incide ISS ?",;           	// Titulo
                "Incide ISS ?",;         		// Titulo SPA
                "Incide ISS ?",;           	// Titulo ENG
                "Incide ISS ?",;           	// Descricao
                "Incide ISS ?",;         		// Descricao SPA
                "Incide ISS ?",;           	// Descricao ENG
                "@!",;               		// Picture
                "",; 				        // Valid
				"€€€€€€€€€€€€€€ ",;         // Usado
				'If(!Inclui .And. FieldPos("BBB_INCISS") >0 ,Posicione("BBB",1,xFilial("BBB")+BBC->BBC_CODSER,"BBB_INCISS"),"")',; // Relacao
				"",;						// F3
				0,;					   		// Nivel
				"‚A",;						// Reserv
				"",;						// Check
				"",;						// Trigger
				"",;						// Propri
				"",;						// Browse
				"V",;						// Visual
				"V",;						// Context
				"",;						// Obrigat
				"",;						// VldUser
				"1=Sim;0=Nao",;				// CBox
				"",;						// CBox SPA
				"",;						// CBox ENG
				"",;						// PictVar
				"",;						// When
				"",;						// IniBrw
				"",;						// SXG
				"",;						// Folder			
				"S",;						// PYME
				aHelpB})						// HELP			
Else
	SX3->( dbSetOrder(2) )// X3_CAMPO
    SX3->( MsSeek("BBC_INCISS") )
    
    cOrdemB := SX3->X3_ORDEM
	
	cTexto += "SX3 - campo BBC_INCISS ja criado. Sua ordenação atual é " +cOrdemB+ ". Consulte as configurações do campo no configurador e certifique-se de que o campo";
			  +" seja do tipo Caracter, possua tamanho = 1, picture = @! e";
			  +" relação = If(!Inclui .And. FieldPos("+'"BBB_INCISS"'+") >0 ,Posicione("+'"BBB"'+",1,xFilial("+'"BBB"'+")+BBC->BBC_CODSER,"+'"BBB_INCISS"'+"),"+")";
			  +" cBox = "+'"1=Sim;0=Nao"'+ CHR(13) + CHR(10)
	AADD(aSX3,{ "BBC",;  					// Arquivo
	                Nil,;               		// Ordem
	                "BBC_INCISS",;	      		// Campo
	                "C",;                		// Tipo
	                1,;	                		// Tamanho
	                0,;                	   		// Decimal
	                Nil,;           	// Titulo
	                Nil,;         		// Titulo SPA
	                Nil,;           	// Titulo ENG
	                Nil,;           	// Descricao
	                Nil,;         		// Descricao SPA
	                Nil,;           	// Descricao ENG
	                "@!",;               		// Picture
	                Nil,; 				        // Valid
					"€€€€€€€€€€€€€€ ",;         // Usado
					'If(!Inclui .And. FieldPos("BBB_INCISS") >0 ,Posicione("BBB",1,xFilial("BBB")+BBC->BBC_CODSER,"BBB_INCISS"),"")',; // Relacao
					Nil,;						// F3
					0,;					   		// Nivel
					Nil,;						// Reserv
					Nil,;						// Check
					Nil,;						// Trigger
					Nil,;						// Propri
					Nil,;						// Browse
					Nil,;						// Visual
					Nil,;						// Context
					Nil,;						// Obrigat
					Nil,;						// VldUser
					"1=Sim;0=Nao",;				// CBox
					Nil,;						// CBox SPA
					Nil,;						// CBox ENG
					Nil,;						// PictVar
					Nil,;						// When
					Nil,;						// IniBrw
					Nil,;						// SXG
					Nil,;						// Folder			
					Nil})						// PYME
EndIf                  


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela BGQ					  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SX3->( !MsSeek("BGQ_INCISS") )
    
   AADD( aHelpC,'Incide ISS ?')
     
    SX3->(dbSetOrder(1))// X3_ARQUIVO + X3_ORDEM
	SX3->(dbSeek("BGQ"))
	While !SX3->(Eof()) .And. AllTrim(SX3->X3_ARQUIVO) == "BGQ"
		cOrdemC := Soma1(cOrdemC)
		SX3->(dbSkip())
	End
   
   	cTexto += "SX3 - campo criado na tabela BGQ: BGQ_INCISS, ocupando a posição "+ cOrdemC +" no configurador. Caso necessite altere a ordenação do campo."+ CHR(13) + CHR(10)
   	AADD(aSX3,{ "BGQ",;  					// Arquivo
                cOrdem,;               		// Ordem
                "BGQ_INCISS",;	      		// Campo
                "C",;                		// Tipo
                1,;	                		// Tamanho
                0,;                	   		// Decimal
                "Incide ISS ?",;           	// Titulo
                "Incide ISS ?",;         		// Titulo SPA
                "Incide ISS ?",;           	// Titulo ENG
                "Incide ISS ?",;           	// Descricao
                "Incide ISS ?",;         		// Descricao SPA
                "Incide ISS ?",;           	// Descricao ENG
                "@!",;               		// Picture
                "",; 				        // Valid
				"€€€€€€€€€€€€€€ ",;         // Usado
				'If(!Inclui .And. FieldPos("BBB_INCISS") >0 ,Posicione("BBB",1,xFilial("BBB")+BBC->BBC_CODSER,"BBB_INCISS"),"")',; // Relacao
				"",;						// F3
				0,;					   		// Nivel
				"ƒ€",;						// Reserv
				"",;						// Check
				"",;						// Trigger
				"",;						// Propri
				"",;						// Browse
				"A",;						// Visual
				"R",;						// Context
				"",;						// Obrigat
				"",;						// VldUser
				"1=Sim;0=Nao",;				// CBox
				"",;						// CBox SPA
				"",;						// CBox ENG
				"",;						// PictVar
				"",;						// When
				"",;						// IniBrw
				"",;						// SXG
				"",;						// Folder			
				"S",;						// PYME
				aHelpC})						// HELP			
Else
	SX3->( dbSetOrder(2) )// X3_CAMPO
    SX3->( MsSeek("BGQ_INCISS") )
    
    cOrdemC := SX3->X3_ORDEM
	
	cTexto += "SX3 - campo BGQ_INCISS ja criado. Sua ordenação atual é " +cOrdemC+ ". Consulte as configurações do campo no configurador e certifique-se de que o campo";
			  +" seja do tipo Caracter, possua tamanho = 1, picture = @! e";
			  +" relação = If(!Inclui .And. FieldPos("+'"BBB_INCISS"'+") >0 ,Posicione("+'"BBB"'+",1,xFilial("+'"BBB"'+")+BBC->BBC_CODSER,"+'"BBB_INCISS"'+"),"+")";
			  +" cBox = "+'"1=Sim;0=Nao"'+ CHR(13) + CHR(10)
	AADD(aSX3,{ "BGQ",;  					// Arquivo
	                Nil,;               		// Ordem
	                "BGQ_INCISS",;	      		// Campo
	                "C",;                		// Tipo
	                1,;	                		// Tamanho
	                0,;                	   		// Decimal
	                Nil,;           	// Titulo
	                Nil,;         		// Titulo SPA
	                Nil,;           	// Titulo ENG
	                Nil,;           	// Descricao
	                Nil,;         		// Descricao SPA
	                Nil,;           	// Descricao ENG
	                "@!",;               		// Picture
	                Nil,; 				        // Valid
					"€€€€€€€€€€€€€€ ",;         // Usado
					'If(!Inclui .And. FieldPos("BBB_INCISS") >0 ,Posicione("BBB",1,xFilial("BBB")+BBC->BBC_CODSER,"BBB_INCISS"),"")',; // Relacao
					Nil,;						// F3
					0,;					   		// Nivel
					Nil,;						// Reserv
					Nil,;						// Check
					Nil,;						// Trigger
					Nil,;						// Propri
					Nil,;						// Browse
					Nil,;						// Visual
					Nil,;						// Context
					Nil,;						// Obrigat
					Nil,;						// VldUser
					"1=Sim;0=Nao",;				// CBox
					Nil,;						// CBox SPA
					Nil,;						// CBox ENG
					Nil,;						// PictVar
					Nil,;						// When
					Nil,;						// IniBrw
					Nil,;						// SXG
					Nil,;						// Folder			
					Nil})						// PYME
EndIf                  

ProcRegua(Len(aSX3))
SX3->(dbSetOrder(2)) // X3_CAMPO	
dbSelectArea("SX3")	

For nI:= 1 To Len(aSX3)
		
	If !Empty(aSX3[nI][1])
		If !dbSeek(aSX3[nI,3])
			RecLock("SX3",.T.)
		Else
			RecLock("SX3",.F.)
		EndIf
		If !(aSX3[nI,1]$cAlias)
			cAlias += CHR(13)+CHR(10)+aSX3[nI,1]+CHR(13)+CHR(10)
			AADD(aArqUpd,aSX3[nI,1])
		EndIf
		For nJ:=1 To Len(aSX3[nI])
		    If nJ < 37
				If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] != Nil
					FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
				EndIf              
				If aEstrut[nJ] == "L_DELETED"
				     If Len(aSX3[nI]) == nJ .And. aSX3[nI,nJ] != Nil .And. aSX3[nI,nJ] == .T.
				          dbDelete()
				     EndIf
				EndIf
			Else
			 PutHelp("P"+aSX3[nI,3],aSX3[nI,37],aSX3[nI,37],aSX3[nI,37],.T.)
			EndIf	
		Next nJ
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionário de Dados...")
	EndIf
Next nI

cTexto += CRLF + 'Final da Atualizacao dos Dicionários de Campos' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return(cTexto)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSX7 ³ Autor ³ Geraldo Felix Junior  ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function PLSAtuSX7()

Local aSX7   	:= {}
Local aEstrut	:= {}
Local nI      	:= 0
Local nJ      	:= 0
Local cTexto 	:= ""
Local cOrdem    := "01"

aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}

SX3->( dbSetOrder(2) )  // X3_CAMPO
If SX3->( MsSeek("BBC_INCISS") )
	SX7->(dbSetOrder(1)) // X7_CAMPO + X7_SEQUENC
	SX7->(dbSeek("BBC"))
	While !SX7->(Eof()) .And. AllTrim(SX7->X7_CAMPO) == "BBC_CODSER"
		cOrdem := Soma1(cOrdem)
		SX7->(dbSkip())
	End
	
	SX7->( dbSetorder(1))
	cTexto += 'Foi incluído o gatilho '+cOrdem+' para o campo "BBC_INCISS"' + CHR(13) + CHR(10)
	AADD(aSX7,{	"BBC_CODSER",;			   							// Campo
	cOrdem,;														// Sequencia
	'IIf(BBB->(FieldPos("BBB_INCISS")) >0 ,BBB->BBB_INCISS,"")',;   // Regra
	"BBC_INCISS",;			   										// Campo Dominio
	"P",;															// Tipo
	"N",;															// Posiciona?
	"",;															// Alias
	0,;						   										// Ordem do Indice
	"",;															// Chave
	"S",;															// Proprietario
	""})					   										// Condicao
EndIf

ProcRegua(Len(aSX7))
dbSelectArea("SX7")
SX7->(dbSetOrder(1)) //  X7_CAMPO + X7_SEQUENC
For nI := 1 To Len(aSX7)
	If  ! Empty(aSX7[nI][1])
		If  SX7->(dbSeek(aSX7[nI][1]+aSX7[nI][2]))
			SX7->(RecLock("SX7",.F.))
		Else
			SX7->(RecLock("SX7",.T.))
		Endif
		For nJ:=1 To Len(aSX7[nI])
			If !Empty(FieldName(FieldPos(aEstrut[nJ]))) .And. aSX7[nI,nJ] != NIL
				FieldPut(FieldPos(aEstrut[nJ]),aSX7[nI,nJ])
			EndIf
		Next nJ
		SX7->(MsUnLock())
	EndIf
Next nI

cTexto += CRLF + 'Final da Atualizacao dos Dicionários de Gatilhos' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return(cTexto)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UpdEmp   ³ Autor ³ Microsiga             ³ Data ³ 04.07.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Trata Empresa. Verifica as Empresas para Atualizar         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDPLS68		                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function UpdEmp(aRecnoSM0,lOpen) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cVar		:= Nil
Local oDlg		:= Nil
Local cTitulo	:= STR0027  //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark		:= .F.
Local oOk		:= LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo		:= LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk		:= Nil                                
Local bCode		:= {||oDlg:End(),Processa({|lEnd| ProcATU(@lEnd,aRecnoSM0,lOpen)},STR0008,STR0009,.F.)} //"Processando","Aguarde, processando preparação dos arquivos"
Local nI		:= 0
Local aRecSM0	:= {}

Private lChk	:= .F.
Private oLbx	:= Nil


If ( lOpen := MyOpenSm0Ex() )
	dbSelectArea("SM0")

	/////////////////////////////////////////
	//| Carrega o vetor conforme a condicao |/
	//////////////////////////////////////////
	dbGotop()
		
	aRecSM0:=FWLoadSM0()		

	For nI := 1 To  Len(aRecSM0)
		AADD(aRecnoSM0,{lMark,aRecSM0[nI][1],aRecSM0[nI][6],aRecSM0[nI][2],aRecSM0[nI][3],aRecSM0[nI][4],;
			 aRecSM0[nI][5],aRecSM0[nI][7],aRecSM0[nI][12]})
	Next nI 

	///////////////////////////////////////////////////
	//| Monta a tela para usuario visualizar consulta |
	///////////////////////////////////////////////////
	If Len( aRecnoSM0 ) == 0
   		Aviso( cTitulo, STR0028, {"Ok"} ) //"Nao existe bancos a consultar"
   		Return
	EndIf

	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
   
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
		" ","Grupo Emp","Descricao", "Codigo","Empresa","Unidade","Filial","Descricao","Recno" ;
		SIZE 430,095 OF oDlg PIXEL ON dblClick(aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1],oLbx:Refresh())

	oLbx:SetArray( aRecnoSM0)
	oLbx:bLine := {|| {Iif(	aRecnoSM0[oLbx:nAt,1],oOk,oNo),;
							aRecnoSM0[oLbx:nAt,2],;
							aRecnoSM0[oLbx:nAt,3],;
							aRecnoSM0[oLbx:nAt,4],;
							aRecnoSM0[oLbx:nAt,5],;
							aRecnoSM0[oLbx:nAt,6],;
							aRecnoSM0[oLbx:nAt,7],;
							aRecnoSM0[oLbx:nAt,8],;
							Alltrim(Str(aRecnoSM0[oLbx:nAt,9]))}} 
     
	////////////////////////////////////////////////////////////////////
	//| Para marcar e desmarcar todos existem duas opçoes, acompanhe...
	////////////////////////////////////////////////////////////////////


	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  STR0029 SIZE 60,007 PIXEL OF oDlg ; //"Marca/Desmarca"
         ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
 
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER
EndIf

Return

