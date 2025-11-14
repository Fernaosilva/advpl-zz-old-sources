#Include "PROTHEUS.CH"
#Include "UPDGHPAD.CH"

#DEFINE RESERV Chr(128) + Chr(128)

#DEFINE USADO  Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	
	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLSB9  ³ Autor ³ TOTVS PLS             ³ Data ³ 07/03/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ 															   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPLS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDPLSB9()

Local nOpca       := 0
Local aSays       := {}, aButtons := {}   
Local aRecnoSM0   := {}  
Local lOpen       := .F.

Private nModulo   := 33 // modulo SIGAPLS
Private cMessage  := ""
Private aArqUpd	  := {}
Private aREOPEN	  := {} 
Private oMainWnd 
Private cCadastro := STR0001 //"Compatibilizador de Dicionários x Banco de dados"
Private lAtuMsg	  := .F.
Private cFNC      := "THERUS"
Private cRef      := "Criação de campos referente ao recebimento"
Private cRef2     := "e envio de respostas via PTU Online"

Set Dele On

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0002)				//"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,STR0003)				//"e demais ajustes referentes a FNC abaixo:"
aadd(aSays,"   Chamado: " + cFnc)
aadd(aSays,STR0004 + cRef)		//"   Referência: "
aadd(aSays,"        " + cRef2)
aadd(aSays," ")
aadd(aSays,STR0005)   			//"Atenção: efetuar backup dos dicionários e do banco de dados previamente "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta botoes para janela de processamento                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
aadd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe janela de processamento                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FormBatch( cCadastro , aSays , aButtons ,, 240 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa                                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  nOpca == 1
	If  Aviso(STR0006, STR0007, {"Sim","Não"}) == 1
          Processa( {|| UpdEmp( aRecnoSM0 , lOpen ) } , STR0008 , STR0009 , .F. ) //"Processando", "Aguarde , processando preparação dos arquivos"
    Endif
Endif

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PLSProc  ³ Autor ³ Microsiga	            ³ Data ³ 07/03/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PLSProc( lEnd , aRecnoSM0 , lOpen )

Local cTexto    := ''
Local cFile     := ""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local lSel      := .T.
Local cCodigo	:= ""
	
ProcRegua(1)
IncProc("Verificando integridade dos dicionários....")
ProcessMessage()

If lOpen

	lSel:=.F.

	For nI := 1 To Len(aRecnoSM0)
	
		DbSelectArea("SM0")
  		DbGotop()
 		SM0->(dbGoto(aRecnoSM0[nI,9]))
		 			
		If !aRecnoSM0[nI,1] .OR. SM0->M0_CODIGO == cCodigo   // Se for o mesmo Grupo Empresa nao e necessario rodar novamente
			loop
		Endif 
		lSel:=.T.   
		
		RpcSetType(2)
		RpcSetEnv(  SM0->M0_CODIGO, FWGETCODFILIAL)
		cCodigo := SM0->M0_CODIGO
 		nModulo := 33 // modulo SIGAPLS
		lMsFinalAuto := .F.
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += "Grupo Empresa: " + aRecnoSM0[nI][2] + CHR(13) + CHR(10)
		
		ProcRegua(8)
		
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()
		cTexto += PLSAtuSX3(.T.)

		If lAtuMsg
			PLSAtuMsg()
		Endif

		IncProc("Desabilitando os antigos campos 'MSG'...")
		ProcessMessage()
		cTexto += PLSAtuSX3(.F.)

		cCodigo := SM0->M0_CODIGO
		__SetX31Mode(.F.)
		
		For nX := 1 To Len(aArqUpd)
		
			IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
			
			ProcessMessage()
			
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			
			X31UpdTable(aArqUpd[nx])
			
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso("Atenção!", "Ocorreu um erro desconhecido durante a atualização da tabela: "+ aArqUpd[nx] + ". Verifique a integridade do dicionário e da tabela.",{"Continuar"},2)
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
		
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
		
		DEFINE MSDIALOG oDlg TITLE "Atualização concluída." From 3,0 to 340,417 PIXEL
		
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
		
		oMemo:bRClicked := {||AllwaysTrue() } 
		
		oMemo:oFont:=oFont
		
		DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		
		DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
		
		ACTIVATE MSDIALOG oDlg CENTER
		
	EndIf
	
EndIf
		
Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³ Microsiga            ³ Data ³ 07/03/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MyOpenSM0Ex()
LOCAL lOpen 	:= .F. 
LOCAL nLoop 	:= 0       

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
	Aviso("Atenção !", "Não foi possível a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 ) 
EndIf            

Return( lOpen )
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UpdEmp   ³ Autor ³ Microsiga		        ³ Data ³ 07/03/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Trata Empresa. Verifica as Empresas para Atualizar         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function UpdEmp( aRecnoSM0 , lOpen )
		
Local cVar		:= Nil
Local oDlg		:= Nil
Local cTitulo	:= "Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark		:= .F.
Local oOk		:= LoadBitmap( GetResources() , "CHECKED" )
Local oNo		:= LoadBitmap( GetResources() , "UNCHECKED" )
Local oChk		:= Nil
Local bCode		:= {|| oDlg:End() , Processa( {|lEnd| PLSProc( @lEnd , aRecnoSM0 , lOpen ) } , STR0008 , STR0009 , .F. ) }
Local nI			:=0
Local aRecSM0	:={}

Private lChk	:= .F.
Private oLbx	:= Nil


If ( lOpen := MyOpenSm0Ex() )

	dbSelectArea("SM0")
	dbGotop()
		
	aRecSM0:=FWLoadSM0()		

	For nI := 1 to  len(aRecSM0)
		Aadd(aRecnoSM0,{lMark,aRecSM0[nI][1],aRecSM0[nI][6],aRecSM0[nI][2],aRecSM0[nI][3],aRecSM0[nI][4],aRecSM0[nI][5],aRecSM0[nI][7],aRecSM0[nI][12]})
	Next nI 

	If Len( aRecnoSM0 ) == 0
   		Aviso( cTitulo, "Não existem bancos a consultar...", {"Ok"} )
	   	Return()
	Endif

	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
   
	@ 10,10	LISTBOX oLbx VAR cVar FIELDS HEADER " ","Grupo Emp","Descricao", "Codigo","Empresa","Unidade","Filial","Descricao","Recno" SIZE 430,095 OF oDlg PIXEL ;
			ON dblClick( aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1] , oLbx:Refresh() )

	oLbx:SetArray( aRecnoSM0 )
	oLbx:bLine := {|| {Iif(	aRecnoSM0[oLbx:nAt,1],oOk,oNo)      ,;
                           aRecnoSM0[oLbx:nAt,2]               ,;
                           aRecnoSM0[oLbx:nAt,3]               ,;
                           aRecnoSM0[oLbx:nAt,4]               ,;
                           aRecnoSM0[oLbx:nAt,5]               ,;
                           aRecnoSM0[oLbx:nAt,6]               ,;
                           aRecnoSM0[oLbx:nAt,7]               ,;
                           aRecnoSM0[oLbx:nAt,8]               ,;
                           Alltrim(Str(aRecnoSM0[oLbx:nAt,9])) }}
     
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT "Marca/Desmarca" SIZE 60,007 PIXEL OF oDlg ON CLICK( aEval( aRecnoSM0 , {|x| x[1] := lChk } ) , oLbx:Refresh() )
 
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	
	ACTIVATE MSDIALOG oDlg CENTER
	
Endif 

Return()
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ PlsAtuSX3 ³ Autor ³ TOTVS                 ³ Data ³20/10/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao³ Atualiza SX3                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador PLS                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX3(lAtu)
Local aSX3    := {}
Local ni      := 0
Local nj      := 0
Local lSX3	  := .F.
Local cTexto  := ""
Local cAlias  := ""
Local cOrdem  := ""
Local cReserv := "„€"
Local cUsado  := '€€€€€€€€€€€€€€ '
Local aEstrut := { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL",;
					"X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,"X3_DESCRIC","X3_DESCSPA","X3_DESCENG",;
					"X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
					"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,;
					"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG",;
					"X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME",;
					"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"}


If lAtu 
	//Alterando o tamanho do campo de solicitacao da tabela BE1
	SX3->(dbSetOrder(2))
	If SX3->(MsSeek("BE1_MSG04"))
		cOrdem := SX3->X3_ORDEM
	Endif
	
	aAdd(aSX3,{	"BE1",;				  				// Arquivo
				cOrdem,;   							// Ordem
				"BE1_MSG04",;						// Campo
				NIL,;								// Tipo
				254,; 								// Tamanho
				NIL,;								// Decimal
				NIL,;				 	   			// Titulo
				NIL,;			   					// Titulo SPA
				NIL,;								// Titulo ENG
				NIL,;   							// Descricao
			    NIL,;						 		// Descricao SPA
				NIL,;								// Descricao ENG
				NIL,;								// Picture
				NIL,;								// Valid
				NIL,;  								// Usado
				NIL,; 								// Relacao
				NIL,;								// F3
				NIL,;								// Nivel
				NIL,;				   				// Reserv
				NIL,;								// Check
				NIL,;								// Trigger
				NIL,;								// Propri
				NIL,;								// Browse
				NIL,;								// Visual
				NIL,;								// Context
				NIL,;								// Obrigat
				NIL,;								// VldUser
				NIL,;								// CBox
				NIL,;								// CBox SPA
				NIL,;								// CBox ENG
				NIL,;							    // PictVar
				NIL,;								// When
				NIL,;								// IniBrw
				NIL,;								// SXG
				NIL,;				   				// Folder
				NIL,;								// PYME
				NIL,;								// X3_CONDSQL
				NIL,;								// X3_IDXSRV
				NIL,;								// X3_ORTOGRA
				NIL,;								// X3_IDXFLD
				NIL,;								// X3_TELA
				NIL}) 								// HELP
	
	cTexto += 'O campo BE1_MSG04 foi alterado com sucesso' + CHR(13) + CHR(10)
	
	//Criando o segundo campo de Solicitacao
	SX3->(dbSetOrder(2))
	If SX3->(MsSeek("BE1_MSG06"))
		cOrdem := SX3->X3_ORDEM
	Else
		cOrdem := Soma1(cOrdem)
	Endif
	
	aAdd(aSX3,{"BE1",;				  				// Arquivo
				cOrdem,;   							// Ordem
				"BE1_MSG06",;						// Campo
				"C",;								// Tipo
				254,; 								// Tamanho
				0,;									// Decimal
				"Sol. Revi. 2",;					// Titulo
				"Sol. Revi. 2",;		   			// Titulo SPA
				"Rev.Req. 2",;						// Titulo ENG
				"Solicitacao de Revisao 2",;		// Descricao
				"Solicitud de Revision 2",;		 	// Descricao SPA
				"Review Request 2",;				// Descricao ENG
				"@!",;								// Picture
				"",;								// Valid
				cUsado,;  							// Usado
				'If(inclui,"",BEA->BEA_MSG06)',;	// Relacao
				"",;								// F3
				1,;									// Nivel
				cReserv,;			   				// Reserv
				"",;								// Check
				"",;								// Trigger
				"",;								// Propri
				"N",;								// Browse
				"V",;								// Visual
				"V",;								// Context
				"",;								// Obrigat
				"",;								// VldUser
				"",;								// CBox
				"",;								// CBox SPA
				"",;								// CBox ENG
				"",;							    // PictVar
				"",;								// When
				"",;								// IniBrw
				"",;								// SXG
				"1",;				   				// Folder
				"N",;								// PYME
				"",;								// X3_CONDSQL
				"N",;								// X3_IDXSRV
				"N",;								// X3_ORTOGRA
				"N",;								// X3_IDXFLD
				"",;								// X3_TELA
				""}) 								// HELP
	cTexto += 'O campo BE1_MSG06 foi criado com sucesso' + CHR(13) + CHR(10)
	
	//Recalculando a ordem dos campos seguintes
	SX3->(dbSetOrder(2))
	If !SX3->(MsSeek("BE1_MSG06"))
		CalcOrd("BE1",cOrdem)
	Endif
	
	//Alterando o tamanho do campo de resposta da tabela BE1
	SX3->(dbSetOrder(2))
	If SX3->(MsSeek("BE1_MSG05"))
		cOrdem := SX3->X3_ORDEM
	Endif
	
	aAdd(aSX3,{	"BE1",;				  				// Arquivo
				cOrdem,;   							// Ordem
				"BE1_MSG05",;						// Campo
				NIL,;								// Tipo
				254,; 								// Tamanho
				NIL,;								// Decimal
				NIL,;				 	   			// Titulo
				NIL,;			   					// Titulo SPA
				NIL,;								// Titulo ENG
				NIL,;   							// Descricao
			    NIL,;						 		// Descricao SPA
				NIL,;								// Descricao ENG
				NIL,;								// Picture
				NIL,;								// Valid
				NIL,;  								// Usado
				NIL,; 								// Relacao
				NIL,;								// F3
				NIL,;								// Nivel
				NIL,;				   				// Reserv
				NIL,;								// Check
				NIL,;								// Trigger
				NIL,;								// Propri
				NIL,;								// Browse
				NIL,;								// Visual
				NIL,;								// Context
				NIL,;								// Obrigat
				NIL,;								// VldUser
				NIL,;								// CBox
				NIL,;								// CBox SPA
				NIL,;								// CBox ENG
				NIL,;							    // PictVar
				NIL,;								// When
				NIL,;								// IniBrw
				NIL,;								// SXG
				NIL,;				   				// Folder
				NIL,;								// PYME
				NIL,;								// X3_CONDSQL
				NIL,;								// X3_IDXSRV
				NIL,;								// X3_ORTOGRA
				NIL,;								// X3_IDXFLD
				NIL,;								// X3_TELA
				NIL}) 								// HELP
	
	cTexto += 'O campo BE1_MSG05 foi alterado com sucesso' + CHR(13) + CHR(10)
	
	//Criando o segundo campo de Resposta
	SX3->(dbSetOrder(2))
	If SX3->(MsSeek("BE1_MSG07"))
		cOrdem := SX3->X3_ORDEM
	Else
		cOrdem := Soma1(cOrdem)
	Endif
	
	aAdd(aSX3,{"BE1",;				  				// Arquivo
				cOrdem,;   							// Ordem
				"BE1_MSG07",;						// Campo
				"C",;								// Tipo
				254,; 								// Tamanho
				0,;									// Decimal
				"Resp. Rev. 2",;					// Titulo
				"Resp. Rev. 2",;		   			// Titulo SPA
				"Review Ans 2",;					// Titulo ENG
				"Resposta da Revisao 2",;			// Descricao
				"Respuesta da Revision 2",;		 	// Descricao SPA
				"Review Answer 2",;					// Descricao ENG
				"@!",;								// Picture
				"",;								// Valid
				cUsado,;  							// Usado
				'If(inclui,"",BEA->BEA_MSG07)',;	// Relacao
				"",;								// F3
				1,;									// Nivel
				cReserv,;			   				// Reserv
				"",;								// Check
				"",;								// Trigger
				"",;								// Propri
				"N",;								// Browse
				"V",;								// Visual
				"V",;								// Context
				"",;								// Obrigat
				"",;								// VldUser
				"",;								// CBox
				"",;								// CBox SPA
				"",;								// CBox ENG
				"",;							    // PictVar
				"",;								// When
				"",;								// IniBrw
				"",;								// SXG
				"1",;				   				// Folder
				"N",;								// PYME
				"",;								// X3_CONDSQL
				"N",;								// X3_IDXSRV
				"N",;								// X3_ORTOGRA
				"N",;								// X3_IDXFLD
				"",;								// X3_TELA
				""}) 								// HELP
	
	cTexto += 'O campo BE1_MSG07 foi criado com sucesso' + CHR(13) + CHR(10)
	
	//Recalculando a ordem dos campos seguintes
	SX3->(dbSetOrder(2))
	If !SX3->(MsSeek("BE1_MSG07"))
		CalcOrd("BE1",cOrdem)
	Endif
	
	//---------------------------------------------------------------------------------------------------------
	
	//Alterando o tamanho do campo de solicitacao da tabela BE4
	SX3->(dbSetOrder(2))
	If SX3->(MsSeek("BE4_MSG04"))
		cOrdem := SX3->X3_ORDEM
	Endif
	
	aAdd(aSX3,{	"BE4",;				  				// Arquivo
				cOrdem,;   							// Ordem
				"BE4_MSG04",;						// Campo
				NIL,;								// Tipo
				254,; 								// Tamanho
				NIL,;								// Decimal
				NIL,;				 	   			// Titulo
				NIL,;			   					// Titulo SPA
				NIL,;								// Titulo ENG
				NIL,;   							// Descricao
			    NIL,;						 		// Descricao SPA
				NIL,;								// Descricao ENG
				NIL,;								// Picture
				NIL,;								// Valid
				NIL,;  								// Usado
				NIL,; 								// Relacao
				NIL,;								// F3
				NIL,;								// Nivel
				NIL,;				   				// Reserv
				NIL,;								// Check
				NIL,;								// Trigger
				NIL,;								// Propri
				NIL,;								// Browse
				NIL,;								// Visual
				NIL,;								// Context
				NIL,;								// Obrigat
				NIL,;								// VldUser
				NIL,;								// CBox
				NIL,;								// CBox SPA
				NIL,;								// CBox ENG
				NIL,;							    // PictVar
				NIL,;								// When
				NIL,;								// IniBrw
				NIL,;								// SXG
				NIL,;				   				// Folder
				NIL,;								// PYME
				NIL,;								// X3_CONDSQL
				NIL,;								// X3_IDXSRV
				NIL,;								// X3_ORTOGRA
				NIL,;								// X3_IDXFLD
				NIL,;								// X3_TELA
				NIL}) 								// HELP
	
	cTexto += 'O campo BE4_MSG04 foi alterado com sucesso' + CHR(13) + CHR(10)
	
	//Criando o segundo campo de Solicitacao
	SX3->(dbSetOrder(2))
	If SX3->(MsSeek("BE4_MSG06"))
		cOrdem := SX3->X3_ORDEM
	Else
		cOrdem := Soma1(cOrdem)
	Endif
	
	aAdd(aSX3,{"BE4",;				  				// Arquivo
				cOrdem,;   							// Ordem
				"BE4_MSG06",;						// Campo
				"C",;								// Tipo
				254,; 								// Tamanho
				0,;									// Decimal
				"Sol. Revi. 2",;					// Titulo
				"Sol. Revi. 2",;		   			// Titulo SPA
				"Rev.Req. 2",;						// Titulo ENG
				"Solicitacao de Revisao 2",;		// Descricao
				"Solicitud de Revision 2",;		 	// Descricao SPA
				"Review Request 2",;				// Descricao ENG
				"@!",;								// Picture
				"",;								// Valid
				cUsado,;  							// Usado
				"",;								// Relacao
				"",;								// F3
				1,;									// Nivel
				cReserv,;			   				// Reserv
				"",;								// Check
				"",;								// Trigger
				"",;								// Propri
				"N",;								// Browse
				"V",;								// Visual
				"",;								// Context
				"",;								// Obrigat
				"",;								// VldUser
				"",;								// CBox
				"",;								// CBox SPA
				"",;								// CBox ENG
				"",;							    // PictVar
				"",;								// When
				"",;								// IniBrw
				"",;								// SXG
				"1",;				   				// Folder
				"N",;								// PYME
				"",;								// X3_CONDSQL
				"N",;								// X3_IDXSRV
				"N",;								// X3_ORTOGRA
				"N",;								// X3_IDXFLD
				"",;								// X3_TELA
				""}) 								// HELP
				
	cTexto += 'O campo BE4_MSG06 foi criado com sucesso' + CHR(13) + CHR(10)
	
	//Recalculando a ordem dos campos seguintes
	SX3->(dbSetOrder(2))
	If !SX3->(MsSeek("BE4_MSG06"))
		CalcOrd("BE4",cOrdem)
	Endif
	
	//Alterando o tamanho do campo de resposta da tabela BE4
	SX3->(dbSetOrder(2))
	If SX3->(MsSeek("BE4_MSG05"))
		cOrdem := SX3->X3_ORDEM
	Endif
	
	aAdd(aSX3,{	"BE4",;				  				// Arquivo
				cOrdem,;   							// Ordem
				"BE4_MSG05",;						// Campo
				NIL,;								// Tipo
				254,; 								// Tamanho
				NIL,;								// Decimal
				NIL,;				 	   			// Titulo
				NIL,;			   					// Titulo SPA
				NIL,;								// Titulo ENG
				NIL,;   							// Descricao
			    NIL,;						 		// Descricao SPA
				NIL,;								// Descricao ENG
				NIL,;								// Picture
				NIL,;								// Valid
				NIL,;  								// Usado
				NIL,; 								// Relacao
				NIL,;								// F3
				NIL,;								// Nivel
				NIL,;				   				// Reserv
				NIL,;								// Check
				NIL,;								// Trigger
				NIL,;								// Propri
				NIL,;								// Browse
				NIL,;								// Visual
				NIL,;								// Context
				NIL,;								// Obrigat
				NIL,;								// VldUser
				NIL,;								// CBox
				NIL,;								// CBox SPA
				NIL,;								// CBox ENG
				NIL,;							    // PictVar
				NIL,;								// When
				NIL,;								// IniBrw
				NIL,;								// SXG
				NIL,;				   				// Folder
				NIL,;								// PYME
				NIL,;								// X3_CONDSQL
				NIL,;								// X3_IDXSRV
				NIL,;								// X3_ORTOGRA
				NIL,;								// X3_IDXFLD
				NIL,;								// X3_TELA
				NIL}) 								// HELP
	
	cTexto += 'O campo BE4_MSG05 foi alterado com sucesso' + CHR(13) + CHR(10)
	
	//Criando o segundo campo de Resposta
	SX3->(dbSetOrder(2))
	If SX3->(MsSeek("BE4_MSG07"))
		cOrdem := SX3->X3_ORDEM
	Else
		cOrdem := Soma1(cOrdem)
	Endif
	
	aAdd(aSX3,{"BE4",;				  				// Arquivo
				cOrdem,;   							// Ordem
				"BE4_MSG07",;						// Campo
				"C",;								// Tipo
				254,; 								// Tamanho
				0,;									// Decimal
				"Resp. Rev. 2",;					// Titulo
				"Resp. Rev. 2",;		   			// Titulo SPA
				"Review Ans 2",;					// Titulo ENG
				"Resposta da Revisao 2",;			// Descricao
				"Respuesta da Revision 2",;		 	// Descricao SPA
				"Review Answer 2",;					// Descricao ENG
				"@!",;								// Picture
				"",;								// Valid
				cUsado,;  							// Usado
				"",;								// Relacao
				"",;								// F3
				1,;									// Nivel
				cReserv,;			   				// Reserv
				"",;								// Check
				"",;								// Trigger
				"",;								// Propri
				"N",;								// Browse
				"V",;								// Visual
				"",;								// Context
				"",;								// Obrigat
				"",;								// VldUser
				"",;								// CBox
				"",;								// CBox SPA
				"",;								// CBox ENG
				"",;							    // PictVar
				"",;								// When
				"",;								// IniBrw
				"",;								// SXG
				"1",;				   				// Folder
				"N",;								// PYME
				"",;								// X3_CONDSQL
				"N",;								// X3_IDXSRV
				"N",;								// X3_ORTOGRA
				"N",;								// X3_IDXFLD
				"",;								// X3_TELA
				""}) 								// HELP
	
	cTexto += 'O campo BE4_MSG07 foi criado com sucesso' + CHR(13) + CHR(10)
	
	//Recalculando a ordem dos campos seguintes
	SX3->(dbSetOrder(2))
	If !SX3->(MsSeek("BE4_MSG07"))
		CalcOrd("BE4",cOrdem)
	Endif
	
	//---------------------------------------------------------------------------------------------------------
	
	//Alterando o tamanho do campo de solicitacao da tabela BEA
	SX3->(dbSetOrder(2))
	If SX3->(MsSeek("BEA_MSG04"))
		cOrdem := SX3->X3_ORDEM
	Endif
	
	aAdd(aSX3,{	"BEA",;				  				// Arquivo
				cOrdem,;   							// Ordem
				"BEA_MSG04",;						// Campo
				NIL,;								// Tipo
				254,; 								// Tamanho
				NIL,;								// Decimal
				NIL,;				 	   			// Titulo
				NIL,;			   					// Titulo SPA
				NIL,;								// Titulo ENG
				NIL,;   							// Descricao
			    NIL,;						 		// Descricao SPA
				NIL,;								// Descricao ENG
				NIL,;								// Picture
				NIL,;								// Valid
				NIL,;  								// Usado
				NIL,; 								// Relacao
				NIL,;								// F3
				NIL,;								// Nivel
				NIL,;				   				// Reserv
				NIL,;								// Check
				NIL,;								// Trigger
				NIL,;								// Propri
				NIL,;								// Browse
				NIL,;								// Visual
				NIL,;								// Context
				NIL,;								// Obrigat
				NIL,;								// VldUser
				NIL,;								// CBox
				NIL,;								// CBox SPA
				NIL,;								// CBox ENG
				NIL,;							    // PictVar
				NIL,;								// When
				NIL,;								// IniBrw
				NIL,;								// SXG
				NIL,;				   				// Folder
				NIL,;								// PYME
				NIL,;								// X3_CONDSQL
				NIL,;								// X3_IDXSRV
				NIL,;								// X3_ORTOGRA
				NIL,;								// X3_IDXFLD
				NIL,;								// X3_TELA
				NIL}) 								// HELP
	
	cTexto += 'O campo BEA_MSG04 foi alterado com sucesso' + CHR(13) + CHR(10)
	
	//Criando o segundo campo de Solicitacao
	SX3->(dbSetOrder(2))
	If SX3->(MsSeek("BEA_MSG06"))
		cOrdem := SX3->X3_ORDEM
	Else
		cOrdem := Soma1(cOrdem)
	Endif
	
	aAdd(aSX3,{"BEA",;				  				// Arquivo
				cOrdem,;   							// Ordem
				"BEA_MSG06",;						// Campo
				"C",;								// Tipo
				254,; 								// Tamanho
				0,;									// Decimal
				"Sol. Revi. 2",;					// Titulo
				"Sol. Revi. 2",;		   			// Titulo SPA
				"Rev.Req. 2",;						// Titulo ENG
				"Solicitacao de Revisao 2",;		// Descricao
				"Solicitud de Revision 2",;		 	// Descricao SPA
				"Review Request 2",;				// Descricao ENG
				"@!",;								// Picture
				"",;								// Valid
				cUsado,;  							// Usado
				"",;								// Relacao
				"",;								// F3
				1,;									// Nivel
				cReserv,;			   				// Reserv
				"",;								// Check
				"",;								// Trigger
				"",;								// Propri
				"N",;								// Browse
				"V",;								// Visual
				"",;								// Context
				"",;								// Obrigat
				"",;								// VldUser
				"",;								// CBox
				"",;								// CBox SPA
				"",;								// CBox ENG
				"",;							    // PictVar
				"",;								// When
				"",;								// IniBrw
				"",;								// SXG
				"",;				   				// Folder
				"N",;								// PYME
				"",;								// X3_CONDSQL
				"N",;								// X3_IDXSRV
				"N",;								// X3_ORTOGRA
				"N",;								// X3_IDXFLD
				"",;								// X3_TELA
				""}) 								// HELP
				
	cTexto += 'O campo BEA_MSG06 foi criado com sucesso' + CHR(13) + CHR(10)
	
	//Recalculando a ordem dos campos seguintes
	SX3->(dbSetOrder(2))
	If !SX3->(MsSeek("BEA_MSG06"))
		CalcOrd("BEA",cOrdem)
	Endif
	
	//Alterando o tamanho do campo de resposta da tabela BE4
	SX3->(dbSetOrder(2))
	If SX3->(MsSeek("BEA_MSG05"))
		cOrdem := SX3->X3_ORDEM
	Endif
	
	aAdd(aSX3,{	"BEA",;				  				// Arquivo
				cOrdem,;   							// Ordem
				"BEA_MSG05",;						// Campo
				NIL,;								// Tipo
				254,; 								// Tamanho
				NIL,;								// Decimal
				NIL,;				 	   			// Titulo
				NIL,;			   					// Titulo SPA
				NIL,;								// Titulo ENG
				NIL,;   							// Descricao
			    NIL,;						 		// Descricao SPA
				NIL,;								// Descricao ENG
				NIL,;								// Picture
				NIL,;								// Valid
				NIL,;  								// Usado
				NIL,; 								// Relacao
				NIL,;								// F3
				NIL,;								// Nivel
				NIL,;				   				// Reserv
				NIL,;								// Check
				NIL,;								// Trigger
				NIL,;								// Propri
				NIL,;								// Browse
				NIL,;								// Visual
				NIL,;								// Context
				NIL,;								// Obrigat
				NIL,;								// VldUser
				NIL,;								// CBox
				NIL,;								// CBox SPA
				NIL,;								// CBox ENG
				NIL,;							    // PictVar
				NIL,;								// When
				NIL,;								// IniBrw
				NIL,;								// SXG
				NIL,;				   				// Folder
				NIL,;								// PYME
				NIL,;								// X3_CONDSQL
				NIL,;								// X3_IDXSRV
				NIL,;								// X3_ORTOGRA
				NIL,;								// X3_IDXFLD
				NIL,;								// X3_TELA
				NIL}) 								// HELP
				
	cTexto += 'O campo BEA_MSG05 foi alterado com sucesso' + CHR(13) + CHR(10)
	
	//Criando o segundo campo de Resposta
	SX3->(dbSetOrder(2))
	If SX3->(MsSeek("BEA_MSG07"))
		cOrdem := SX3->X3_ORDEM
	Else
		cOrdem := Soma1(cOrdem)
	Endif
	
	aAdd(aSX3,{"BEA",;				  				// Arquivo
				cOrdem,;   							// Ordem
				"BEA_MSG07",;						// Campo
				"C",;								// Tipo
				254,; 								// Tamanho
				0,;									// Decimal
				"Resp. Rev. 2",;					// Titulo
				"Resp. Rev. 2",;		   			// Titulo SPA
				"Review Ans 2",;					// Titulo ENG
				"Resposta da Revisao 2",;			// Descricao
				"Respuesta da Revision 2",;		 	// Descricao SPA
				"Review Answer 2",;					// Descricao ENG
				"@!",;								// Picture
				"",;								// Valid
				cUsado,;  							// Usado
				"",;								// Relacao
				"",;								// F3
				1,;									// Nivel
				cReserv,;			   				// Reserv
				"",;								// Check
				"",;								// Trigger
				"",;								// Propri
				"N",;								// Browse
				"V",;								// Visual
				"",;								// Context
				"",;								// Obrigat
				"",;								// VldUser
				"",;								// CBox
				"",;								// CBox SPA
				"",;								// CBox ENG
				"",;							    // PictVar
				"",;								// When
				"",;								// IniBrw
				"",;								// SXG
				"",;				   				// Folder
				"N",;								// PYME
				"",;								// X3_CONDSQL
				"N",;								// X3_IDXSRV
				"N",;								// X3_ORTOGRA
				"N",;								// X3_IDXFLD
				"",;								// X3_TELA
				""}) 								// HELP
				
	cTexto += 'O campo BEA_MSG07 foi criado com sucesso' + CHR(13) + CHR(10)
	
	//Recalculando a ordem dos campos seguintes
	SX3->(dbSetOrder(2))
	If !SX3->(MsSeek("BEA_MSG07"))
		CalcOrd("BEA",cOrdem)
	Endif
	
	//---------------------------------------------------------------------------------------------------------
	aAdd(aSX3,{	"BVX",;				  				// Arquivo
				NIL,;   							// Ordem
				"BVX_SOLREV",;						// Campo
				NIL,;								// Tipo
				254,; 								// Tamanho
				NIL,;								// Decimal
				NIL,;				 	   			// Titulo
				NIL,;			   					// Titulo SPA
				NIL,;								// Titulo ENG
				NIL,;   							// Descricao
			    NIL,;						 		// Descricao SPA
				NIL,;								// Descricao ENG
				NIL,;								// Picture
				NIL,;								// Valid
				NIL,;  								// Usado
				NIL,; 								// Relacao
				NIL,;								// F3
				NIL,;								// Nivel
				NIL,;				   				// Reserv
				NIL,;								// Check
				NIL,;								// Trigger
				NIL,;								// Propri
				NIL,;								// Browse
				NIL,;								// Visual
				NIL,;								// Context
				NIL,;								// Obrigat
				NIL,;								// VldUser
				NIL,;								// CBox
				NIL,;								// CBox SPA
				NIL,;								// CBox ENG
				NIL,;							    // PictVar
				NIL,;								// When
				NIL,;								// IniBrw
				NIL,;								// SXG
				NIL,;				   				// Folder
				NIL,;								// PYME
				NIL,;								// X3_CONDSQL
				NIL,;								// X3_IDXSRV
				NIL,;								// X3_ORTOGRA
				NIL,;								// X3_IDXFLD
				NIL,;								// X3_TELA
				NIL}) 								// HELP
				
	cTexto += 'O campo BVX_SOLREV foi alterado com sucesso' + CHR(13) + CHR(10)
	
	dbSelectArea("BVX")
	If !BVX->(FieldPos("BVX_MSG")) > 0

		dbSelectArea("SX3")
		SX3->(dbSetOrder(1))
		
		SX3->(MsSeek("BVX"))
		
		While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BVX"
			cOrdem := Soma1(SX3->X3_ORDEM)
			SX3->(DbSkip())
		Enddo
		
		aAdd(aSX3,{	"BVX",;				  				// Arquivo
					cOrdem,;   							// Ordem
					"BVX_MSG",;							// Campo
					M,;									// Tipo
					80,; 								// Tamanho
					0,;									// Decimal
					"Mensagem",;				 		// Titulo
					"Mensaje",;				   			// Titulo SPA
					"Message",;							// Titulo ENG
					"Mensagem",;   						// Descricao
					"Mensaje",;					 		// Descricao SPA
					"Message",;							// Descricao ENG
					"@C",;								// Picture
					"",;								// Valid
					USADO,;  							// Usado
					"",; 								// Relacao
					"",;								// F3
					1,;									// Nivel
					RESERV,;			   				// Reserv
					"",;								// Check
					"",;								// Trigger
					"",;								// Propri
					"",;								// Browse
					"",;								// Visual
					"",;								// Context
					"",;								// Obrigat
					"",;								// VldUser
					"",;								// CBox
					"",;								// CBox SPA
					"",;								// CBox ENG
					"",;							    // PictVar
					"",;								// When
					"",;								// IniBrw
					"",;								// SXG
					"",;				   				// Folder
					"S",;								// PYME
					"",;								// X3_CONDSQL
					"",;								// X3_IDXSRV
					"",;								// X3_ORTOGRA
					"",;								// X3_IDXFLD
					"",;								// X3_TELA
					""}) 								// HELP
					
		cTexto += 'O campo BVX_MSG foi criado com sucesso' + CHR(13) + CHR(10)
		
		lAtuMsg := .T.
	Endif
Else
	cReserv := ""
	cUsado  := ""
	
	aAdd(aSX3,{	"BVX",;				  				// Arquivo
				NIL,;   							// Ordem
				"BVX_MSG01",;						// Campo
				NIL,;								// Tipo
				NIL,; 								// Tamanho
				NIL,;								// Decimal
				NIL,;				 	   			// Titulo
				NIL,;			   					// Titulo SPA
				NIL,;								// Titulo ENG
				NIL,;   							// Descricao
			    NIL,;						 		// Descricao SPA
				NIL,;								// Descricao ENG
				NIL,;								// Picture
				NIL,;								// Valid
				cUsado,;							// Usado
				NIL,; 								// Relacao
				NIL,;								// F3
				NIL,;								// Nivel
				cReserv,;				   			// Reserv
				NIL,;								// Check
				NIL,;								// Trigger
				NIL,;								// Propri
				NIL,;								// Browse
				NIL,;								// Visual
				NIL,;								// Context
				NIL,;								// Obrigat
				NIL,;								// VldUser
				NIL,;								// CBox
				NIL,;								// CBox SPA
				NIL,;								// CBox ENG
				NIL,;							    // PictVar
				NIL,;								// When
				NIL,;								// IniBrw
				NIL,;								// SXG
				NIL,;				   				// Folder
				NIL,;								// PYME
				NIL,;								// X3_CONDSQL
				NIL,;								// X3_IDXSRV
				NIL,;								// X3_ORTOGRA
				NIL,;								// X3_IDXFLD
				NIL,;								// X3_TELA
				NIL}) 								// HELP
			
	cTexto += 'O campo BVX_MSG01 foi desabilitado' + CHR(13) + CHR(10)

	aAdd(aSX3,{	"BVX",;				  				// Arquivo
				NIL,;   							// Ordem
				"BVX_MSG02",;						// Campo
				NIL,;								// Tipo
				NIL,; 								// Tamanho
				NIL,;								// Decimal
				NIL,;				 	   			// Titulo
				NIL,;			   					// Titulo SPA
				NIL,;								// Titulo ENG
				NIL,;   							// Descricao
			    NIL,;						 		// Descricao SPA
				NIL,;								// Descricao ENG
				NIL,;								// Picture
				NIL,;								// Valid
				cUsado,;							// Usado
				NIL,; 								// Relacao
				NIL,;								// F3
				NIL,;								// Nivel
				cReserv,;				   			// Reserv
				NIL,;								// Check
				NIL,;								// Trigger
				NIL,;								// Propri
				NIL,;								// Browse
				NIL,;								// Visual
				NIL,;								// Context
				NIL,;								// Obrigat
				NIL,;								// VldUser
				NIL,;								// CBox
				NIL,;								// CBox SPA
				NIL,;								// CBox ENG
				NIL,;							    // PictVar
				NIL,;								// When
				NIL,;								// IniBrw
				NIL,;								// SXG
				NIL,;				   				// Folder
				NIL,;								// PYME
				NIL,;								// X3_CONDSQL
				NIL,;								// X3_IDXSRV
				NIL,;								// X3_ORTOGRA
				NIL,;								// X3_IDXFLD
				NIL,;								// X3_TELA
				NIL}) 								// HELP
				
	cTexto += 'O campo BVX_MSG02 foi desabilitado' + CHR(13) + CHR(10)
	
	aAdd(aSX3,{	"BVX",;				  				// Arquivo
				cOrdem,;   							// Ordem
				"BVX_MSG03",;						// Campo
				NIL,;								// Tipo
				NIL,; 								// Tamanho
				NIL,;								// Decimal
				NIL,;				 	   			// Titulo
				NIL,;			   					// Titulo SPA
				NIL,;								// Titulo ENG
				NIL,;   							// Descricao
			    NIL,;						 		// Descricao SPA
				NIL,;								// Descricao ENG
				NIL,;								// Picture
				NIL,;								// Valid
				cUsado,;							// Usado
				NIL,; 								// Relacao
				NIL,;								// F3
				NIL,;								// Nivel
				cReserv,;				   			// Reserv
				NIL,;								// Check
				NIL,;								// Trigger
				NIL,;								// Propri
				NIL,;								// Browse
				NIL,;								// Visual
				NIL,;								// Context
				NIL,;								// Obrigat
				NIL,;								// VldUser
				NIL,;								// CBox
				NIL,;								// CBox SPA
				NIL,;								// CBox ENG
				NIL,;							    // PictVar
				NIL,;								// When
				NIL,;								// IniBrw
				NIL,;								// SXG
				NIL,;				   				// Folder
				NIL,;								// PYME
				NIL,;								// X3_CONDSQL
				NIL,;								// X3_IDXSRV
				NIL,;								// X3_ORTOGRA
				NIL,;								// X3_IDXFLD
				NIL,;								// X3_TELA
				NIL}) 								// HELP
				
	cTexto += 'O campo BVX_MSG03 foi desabilitado' + CHR(13) + CHR(10)
	
	aAdd(aSX3,{	"BVX",;				  				// Arquivo
				cOrdem,;   							// Ordem
				"BVX_MSG04",;						// Campo
				NIL,;								// Tipo
				NIL,; 								// Tamanho
				NIL,;								// Decimal
				NIL,;				 	   			// Titulo
				NIL,;			   					// Titulo SPA
				NIL,;								// Titulo ENG
				NIL,;   							// Descricao
			    NIL,;						 		// Descricao SPA
				NIL,;								// Descricao ENG
				NIL,;								// Picture
				NIL,;								// Valid
				cUsado,;							// Usado
				NIL,; 								// Relacao
				NIL,;								// F3
				NIL,;								// Nivel
				cReserv,;				   			// Reserv
				NIL,;								// Check
				NIL,;								// Trigger
				NIL,;								// Propri
				NIL,;								// Browse
				NIL,;								// Visual
				NIL,;								// Context
				NIL,;								// Obrigat
				NIL,;								// VldUser
				NIL,;								// CBox
				NIL,;								// CBox SPA
				NIL,;								// CBox ENG
				NIL,;							    // PictVar
				NIL,;								// When
				NIL,;								// IniBrw
				NIL,;								// SXG
				NIL,;				   				// Folder
				NIL,;								// PYME
				NIL,;								// X3_CONDSQL
				NIL,;								// X3_IDXSRV
				NIL,;								// X3_ORTOGRA
				NIL,;								// X3_IDXFLD
				NIL,;								// X3_TELA
				NIL}) 								// HELP
				
	cTexto += 'O campo BVX_MSG04 foi desabilitado' + CHR(13) + CHR(10)
Endif

//---------------------------------------------------------------------------------------------------------

ProcRegua(Len(aSX3))
dBSelectArea("SX3")
SX3->(DbSetOrder(2))
For nI:= 1 To Len(aSX3)

	If !Empty(aSX3[nI][1])
		If !dbSeek(aSX3[nI,3])
			RecLock("SX3",.T.)
		Else
			RecLock("SX3",.F.)
		EndIf
		lSX3 := .T.
		If !(aSX3[nI,1]$cAlias)
			cAlias += CHR(13)+CHR(10)+aSX3[nI,1]+CHR(13)+CHR(10)
			aAdd(aArqUpd,aSX3[nI,1])
		EndIf
		For nJ:=1 To Len(aSX3[nI])
			If nJ < 41
				If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] != Nil
					FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
				EndIf
				If aEstrut[nJ] == "L_DELETED"
					If Len(aSX3[nI]) == nJ .and. aSX3[nI,nJ] != Nil .and. aSX3[nI,nJ] == .T.
						DbDelete()
					EndIf
				EndIf
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionário de Dados...")
	EndIf
Next nI

Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ CalcOrd   ³ Autor ³ TOTVS                 ³ Data ³03/05/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao³ Reordena os campos da tabela para melhor apresentacao       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador PLS                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CalcOrd(cAlias,cOrdem)

SX3->(dbSetOrder(1))

SX3->(MsSeek(cAlias+cOrdem,.T.))

While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == cAlias
   	SX3->(Reclock("SX3",.F.))
	SX3->X3_ORDEM := Soma1(SX3->X3_ORDEM)
	SX3->(MsUnlock())
	SX3->(DbSkip())
Enddo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³PLSAtuMsg º Autor ³ TOTVS 			 º Data ³  18/12/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Realiza a cópia das mensagens já digitadas para o novo     ³±± 
±±º          ³ campo                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³                                                            ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PLSAtuMsg()

Local aSalvAmb := GetArea() 


dbSelectArea("BVX")
dbSetOrder(1)

If BVX->(MSSeek(xFilial("BVX")))
	Do While !BVX->(EOF())
		RecLock( "BVX" , .F. )
		if alltrim(BVX->BVX_MSG) == ""
			BVX->BVX_MSG := BVX->BVX_MSG01 + chr(13) + chr(10) +;
							  BVX->BVX_MSG02 + chr(13) + chr(10) +;
							  BVX->BVX_MSG03 + chr(13) + chr(10) +;
							  BVX->BVX_MSG04 + chr(13) + chr(10) +;
							  BVX->BVX_MSG05
		EndIf 
		MsUnLock()
		BVX->(dbSkip())
	EndDO
EndIf

RestArea(aSalvAmb)

Return