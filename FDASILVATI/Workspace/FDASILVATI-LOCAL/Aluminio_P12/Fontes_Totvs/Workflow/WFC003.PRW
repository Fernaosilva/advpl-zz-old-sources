#INCLUDE "WFC003.ch" 
#include "SIGAWF.CH"

/******************************************************************************
	WFC003()
	CADASTRO DE E-MAILS DO WORKFLOW
	Funcao principal do cadastro de e-mail do workflow
******************************************************************************/

FUNCTION WFC003( cAlias, nReg, nOpcx )
	Local aColors	:= {}
	
	Private lUpdSMTPSE := WF7->(FieldPos('WF7_SMTPSE')) > 0 .And. PadR( GetBuild() , 12 ) >=  "7.00.101202A"
	
	default nOpcx 	:= 0
	default nOpcx 	:= WF_INICIO

	if nOpcx == WF_INICIO
		PRIVATE aRotina := MenuDef()
		PRIVATE cCadastro := STR0001 //"Cadastro de e-mails"
			
		ChkFile("WF7")
		DbSelectArea( "WF7" )
		dbSetOrder( 1 )
		aColors := {}
		AAdd( aColors, { "WF7_ATIVO","ENABLE" } )
		AAdd( aColors, { "!WF7_ATIVO", "DISABLE" } )
		mBrowse( 6, 1, 22, 75, "WF7",,,,,, aColors )
		WF7->( DbCloseArea() )
	else
		do case
			case nOpcx == 6
				SndMsg()
			case nOpcx == 7
				SndAllMsg()
			case nOpcx == 8
				RcvMsg()
			case nOpcx == 9
				RcvAllMsg()
			case nOpcx == 10
				NewMsg()
			otherwise
				ShowDlg( cAlias, nReg, nOpcx )
		endcase
	end
Return .T.


STATIC Function MenuDef()
	local aMenuDef := {}
	AAdd( aMenuDef,	{ STR0002,"AxPesqui", 0, WF_PESQUISAR } ) //"Pesquisar"
	AAdd( aMenuDef, { STR0003, "WFC003", 0, WF_VISUALIZAR } ) //"Visualizar"
	AAdd( aMenuDef,	{ STR0004, "WFC003", 0, WF_INCLUIR } ) //"Incluir"
	AAdd( aMenuDef, { STR0005, "WFC003", 0, WF_ALTERAR } ) //"Alterar"
	AAdd( aMenuDef, { STR0006, "WFC003", 0, WF_EXCLUIR, 3 } ) //"Excluir"
	AAdd( aMenuDef, { STR0007, "WFC003", 0, 6 } ) //"Enviar"
	AAdd( aMenuDef, { STR0008, "WFC003", 0, 7 } ) //"Enviar Todos"
	AAdd( aMenuDef, { STR0009, "WFC003", 0, 8 } ) //"Receber"
	AAdd( aMenuDef, { STR0010, "WFC003", 0, 9 } ) //"Receber Todos"
//	AAdd( aMenuDef, { STR0011, "WFC003", 0, 10 } ) //"Nova Mensagem"
return aMenuDef

/******************************************************************************
	SndMsg()
	Envia todas as mensagens criadas e que estao na caixa de saida (OUTBOX)
	referida conta em que o curso do browser esta posicionado atualmente.
******************************************************************************/
STATIC FUNCTION SndMsg()
	local cMsg := STR0012 //'Deseja enviar mensagens da caixa de correio "%c"?'
	if MsgYesNo( FormatStr( cMsg, Upper( AllTrim( WF7->WF7_PASTA ) ) ), STR0013 ) //"Enviar mensagens"
		StartJob( "WFLauncher", GetEnvServer(), .f., { "WFSndMsg", { cEmpAnt, cFilAnt, AllTrim( WF7->WF7_PASTA ), .t. } } )
	end
Return

/******************************************************************************
	SndAllMsg()
	Envia todas as mensagens criadas e que estao na caixa de saida (OUTBOX)
	para todas as conta cadastradas
******************************************************************************/
STATIC FUNCTION SndAllMsg()
	local cMsg := STR0014 //"Deseja enviar mensagens para todas as caixas de correio?"
	if MsgYesNo( cMsg, STR0013 ) //"Enviar mensagens"
		StartJob( "WFLauncher", GetEnvServer(), .f., { "WFSndMsgAll", { cEmpAnt, cFilAnt } } )
	end
Return

/******************************************************************************
	RcvMsg()
	Recebe as mensagens da referida conta em que o curso do browser esta
	posicionado atualmente.
******************************************************************************/
STATIC FUNCTION RcvMsg()
	local cMsg := STR0015 //'Deseja receber mensagens da caixa de correio "%c"?'
	if MsgYesNo( FormatStr( cMsg, Upper( AllTrim( WF7->WF7_PASTA ) ) ), STR0016 ) //"Receber mensagens"
		StartJob( "WFLauncher", GetEnvServer(), .f., { "WFRcvMsg", { cEmpAnt, cFilAnt, AllTrim( WF7->WF7_PASTA ), .t. } } )
	end
Return

/******************************************************************************
	RcvAllMsg()
	Recebe as mensagens de todas as conta cadastradas
******************************************************************************/
STATIC FUNCTION RcvAllMsg()
	local cMsg := STR0017 //"Deseja receber mensagens para todas as caixas de correio?"
	if MsgYesNo( cMsg, STR0016 ) //"Receber mensagens"
		StartJob( "WFLauncher", GetEnvServer(), .f., { "WFRcvMsgAll", { cEmpAnt, cFilAnt } } )
	end
Return

STATIC FUNCTION WFImportFile( cBuffer )
	local cFileName
	/*
	cGetFile ( ExpC1, ExpC2, ExpN1, ExpC3, ExpL1, ExpN2 )
	
	ExpC1 -> Mascara para filtro (Ex: "Informes Protheus (*.##R) | *.##R")
	ExpC2 -> Titilo da Janela
	ExpN1 -> Numero da mascara default ( Ex: 1 p/ *.exe )
	ExpC3 -> Diretorio inicial se necessario
	Expl1 -> .T. para mostrar botao como "Salvar" e .F. para botao "Abrir"
	ExpN2 -> Mascara de bits para escolher as opcoes de visualizacao do Objeto. Mascar
	*/
	if !Empty( cFileName := cGetFile(STR0028, STR0029, 1,,.F.) )  //"Todos os arquivos (*.*)| *.*"###"Importar arquivo"
		if File( cFileName )
			cBuffer := WFLoadFile( cFileName )
		end
	end
return cBuffer
     

/******************************************************************************
	ShowDlg()
	Apresenta a janela de cadastro de contas de e-mail do workflow
******************************************************************************/
STATIC FUNCTION ShowDlg( cAlias, nReg, nOpcx )
	Local aFolders
	Local nFolder, nEnchoice 
	Local oDlg, oFont, oGroup, oFolder
	Local cProtocol := WFGetProtocol()[2], cCaption 
	Local nTopAdjust := 0
	
	PRIVATE aFields := Array( MB_FLDCOUNT,2 )
	PRIVATE lInsertMode := .f., lViewMode := .f., lEditMode := .f., lDeleteMode := .f.
    
    If ( GetRPORelease( "R5") ) //Ajusto os componentes na tela para a versão 11.5
	    nTopAdjust := -10
	EndIf 
    
	DbSelectArea( "WF7" )
	
	do case
		case aRotina[nOpcx][4] == 2
			lViewMode := .T.	
			cCaption := "[ %c ] " + STR0003 //"Visualizar"
		case aRotina[nOpcx][4] == 3
			lInsertMode := .T.	
			cCaption := "[ * ] " + STR0004 //"Incluir"
		case aRotina[nOpcx][4] == 4
			lEditMode := .T.
			cCaption := "[ %c ] " + STR0005 //"Alterar"
		case aRotina[nOpcx][4] == 5
			lDeleteMode	:= .T.
			lViewMode	:= .T.
			cCaption := "[ %c ] "+ STR0006 //"Excluir"
	endcase
	
	cCaption := FormatStr( cCaption + " " + cCadastro, AllTrim( WF7_PASTA ) )
	
	while .t.
		nFolder := 1
		nEnchoice := 1
		aFolders := { STR0030 } //"Caixa de Correio"
		
		if lInsertMode
			aFields[ MB_REMET,     2 ] := CriaVar( "WF7_REMETE",.t. )
			aFields[ MB_ADDRESS,   2 ] := CriaVar( "WF7_ENDERE",.t. )
			aFields[ MB_FOLDER,    2 ] := CriaVar( "WF7_PASTA ",.t. )
			aFields[ MB_TIMEOUT,   2 ] := CriaVar( "WF7_TEMPO ",.t. )
			aFields[ MB_POP3SRV,   2 ] := CriaVar( "WF7_POP3SR",.t. )
			aFields[ MB_POP3PORT,  2 ] := CriaVar( "WF7_POP3PR",.t. )
			aFields[ MB_ACCOUNT,   2 ] := CriaVar( "WF7_CONTA ",.t. )
			aFields[ MB_PASSWORD,  2 ] := CriaVar( "WF7_SENHA ",.t. )
			aFields[ MB_SMTPSRV,   2 ] := CriaVar( "WF7_SMTPSR",.t. )
			aFields[ MB_SMTPPORT,  2 ] := CriaVar( "WF7_SMTPPR",.t. )
			aFields[ MB_SMTPUSER,  2 ] := CriaVar( "WF7_AUTUSU",.t. )
			aFields[ MB_SMTPPSWD,  2 ] := CriaVar( "WF7_AUTSEN",.t. )
			aFields[ MB_MAPISRV,   2 ] := CriaVar( "WF7_MAPISR",.t. )
			aFields[ MB_MAPIPORT,  2 ] := CriaVar( "WF7_MAPIPR",.t. )
			aFields[ MB_IMAPSRV,   2 ] := CriaVar( "WF7_IMAPSR",.t. )
			aFields[ MB_IMAPPORT,  2 ] := CriaVar( "WF7_IMAPPR",.t. )
			aFields[ MB_ACTIVE,    2 ] := CriaVar( "WF7_ATIVO ",.t. )
			aFields[ MB_CONNTYPE,  2 ] := CriaVar( "WF7_TCONEX",.t. )
			aFields[ MB_DNAME,     2 ] := CriaVar( "WF7_DNOME ",.t. )
			aFields[ MB_DACCOUNT,  2 ] := CriaVar( "WF7_DCONTA",.t. )
			aFields[ MB_DPASSWORD, 2 ] := CriaVar( "WF7_DSENHA",.t. )
			aFields[ MB_DFONE,     2 ] := CriaVar( "WF7_DTELEF",.t. )   
			
			If ( lUpdSMTPSE )
				aFields[ MB_SMTPSE,       2 ] := SPACE(15)
			Else
			  	aFields[ MB_SMTPSE,       2 ] := ""
			EndIf
		else
			aFields[ MB_REMET,     2 ] := WF7_REMETE	// Remetente
			aFields[ MB_ADDRESS,   2 ] := WF7_ENDERE	// Endereco eletronico
			aFields[ MB_FOLDER,    2 ] := WF7_PASTA		// Recipiente
			aFields[ MB_TIMEOUT,   2 ] := WF7_TEMPO		// TimeOut
			aFields[ MB_POP3SRV,   2 ] := WF7_POP3SR	// Servidor POP3
			aFields[ MB_POP3PORT,  2 ] := WF7_POP3PR	// Porta POP3
			aFields[ MB_ACCOUNT,   2 ] := WF7_CONTA		// Conta
			aFields[ MB_PASSWORD,  2 ] := WF7_SENHA		// Senha
			aFields[ MB_SMTPSRV,   2 ] := WF7_SMTPSR	// Servidor SMTP
			aFields[ MB_SMTPPORT,  2 ] := WF7_SMTPPR	// Porta SMTP
			aFields[ MB_SMTPUSER,  2 ] := WF7_AUTUSU	// Autenticacao de usuario
			aFields[ MB_SMTPPSWD,  2 ] := WF7_AUTSEN	// Autenticacao de senha
			aFields[ MB_MAPISRV,   2 ] := WF7_MAPISR	// Servidor MAPI
			aFields[ MB_MAPIPORT,  2 ] := WF7_MAPIPR	// Porta MAPI
			aFields[ MB_IMAPSRV,   2 ] := WF7_IMAPSR	// Servidor IMAP
			aFields[ MB_IMAPPORT,  2 ] := WF7_IMAPPR	// Porta IMAP
			aFields[ MB_ACTIVE,    2 ] := WF7_ATIVO		// Ativar
			aFields[ MB_CONNTYPE,  2 ] := WF7_TCONEX	// Tipo de conexao: LAN ou DIALUP
			aFields[ MB_DNAME,     2 ] := WF7_DNOME		// Nome da conexao
			aFields[ MB_DACCOUNT,  2 ] := WF7_DCONTA	// Conta de usuario
			aFields[ MB_DPASSWORD, 2 ] := WF7_DSENHA	// Senha de usuario
			aFields[ MB_DFONE,     2 ] := WF7_DTELEF	// Telefone 
			
			If ( lUpdSMTPSE )  
				If ( alltrim(WF7_SMTPSE) == "" )   
					aFields[ MB_SMTPSE,       2 ] := 1		
				Elseif (alltrim(WF7_SMTPSE) == "SSL")
				    aFields[ MB_SMTPSE,       2 ] := 2
				Elseif (alltrim(WF7_SMTPSE) == "TLS")
				    aFields[ MB_SMTPSE,       2 ] := 3 
				EndIf
			EndIf 
		End	
	
		AAdd( aFolders, STR0016 ) //"Receber mensagens"
		AAdd( aFolders, STR0013 ) //"Enviar mensagens"
		AAdd( aFolders, STR0031 ) //"Conexao"
	
		DEFINE DIALOG oDlg TITLE cCaption From 8,0 To 32,64
		DEFINE FONT oFont NAME "Arial" SIZE 0, -14 BOLD
	   
	   
	    oFolder := TFolder():New( 15 + nTopAdjust, 05, aFolders, aFolders, oDlg, nFolder,,,.T., .T., 240, 150 )
        
		@   5, 10 GROUP oGroup TO 60,230 LABEL "" PIXEL OF oFolder:aDialogs[ nFolder ]
			
		//"Correio:"
		@  20, 15 SAY STR0032 COLOR CLR_BLUE PIXEL OF oFolder:aDialogs[ nFolder ] 
		@  20, 55 MSGET aFields[ MB_FOLDER,1 ] VAR aFields[ MB_FOLDER,2 ] PICTURE "@!" PIXEL SIZE 150, 10 OF oFolder:aDialogs[ nFolder ]
		
		//"Tempo Espera:"
		@  33, 15 SAY STR0033 COLOR CLR_BLUE PIXEL OF oFolder:aDialogs[ nFolder ] 
		@  33, 55 MSGET aFields[ MB_TIMEOUT,1 ] VAR aFields[ MB_TIMEOUT,2 ] PICTURE "99999" PIXEL SIZE 30, 10 OF oFolder:aDialogs[ nFolder ]
        
 		//" Remetente: " 		
		@  65, 10 GROUP oGroup TO 130,230 LABEL STR0034 PIXEL OF oFolder:aDialogs[ nFolder ] 
		
		//"Nome:"
		@  90, 15 SAY STR0035 PIXEL OF oFolder:aDialogs[ nFolder ] 
		@  90, 55 MSGET aFields[ MB_REMET,1 ] VAR aFields[ MB_REMET,2 ] PIXEL SIZE 150, 10 OF oFolder:aDialogs[ nFolder ]
		
		//"Endereco:"
		@ 103, 15 SAY STR0036 COLOR CLR_BLUE PIXEL OF oFolder:aDialogs[ nFolder ] 
		@ 103, 55 MSGET aFields[ MB_ADDRESS,1 ] VAR aFields[ MB_ADDRESS,2 ] PIXEL SIZE 150, 10 OF oFolder:aDialogs[ nFolder ]

		//"Incluir esta conta ao enviar e receber e-mails"
		@ 167 + nTopAdjust , 5 CHECKBOX aFields[ MB_ACTIVE,1 ] VAR aFields[ MB_ACTIVE,2 ] PROMPT STR0037 PIXEL SIZE 150, 10 OF oDlg 
		
		if ( lEditMode ) .or. ( lViewMode ) .or. ( lDeleteMode )
			aFields[ MB_FOLDER,1 ]:SetDisable()
		end
	
		if ( lViewMode ) .or. ( lDeleteMode )
			aFields[ MB_TIMEOUT,1 ]:SetDisable()
			aFields[ MB_REMET,1   ]:SetDisable()
			aFields[ MB_ADDRESS,1 ]:SetDisable()
			aFields[ MB_ACTIVE,1  ]:SetDisable()
		end
	
		do case
			case cProtocol == "MAPI"
				MAPIFolder( oFolder )
			case cProtocol == "IMAP"
				IMAPFolder( oFolder )
			otherwise
				POP3Folder( oFolder )
		end
	
		SMTPFolder( oFolder )
		ConnectFolder( oFolder )

		ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar( oDlg, {|| nEnchoice := BtnOk( oDlg ) }, {|| nEnchoice := 1, oDlg:End() } )
		
		if nEnchoice == 1
			exit
		end
		
	end
	
return NIL

/******************************************************************************
	POP3Folder()
	Preenche a pasta (folder) da tab referente ao protocolo POP3 (recebimento de mensagens)
******************************************************************************/
STATIC FUNCTION POP3Folder( oFolder )
	local nFolder := 2
	local oGroup, oFont
	
	DEFINE FONT oFont NAME "Arial" SIZE 0, -14 BOLD
	
	 //" Servidor POP3: "
	@   5, 10 GROUP oGroup TO 60,230 LABEL STR0038 PIXEL OF oFolder:aDialogs[ nFolder ]
	
	//"Nome:"
	@  20, 15 SAY STR0035 COLOR CLR_BLUE PIXEL OF oFolder:aDialogs[ nFolder ] 
	@  20, 55 MSGET aFields[ MB_POP3SRV,1 ] VAR aFields[ MB_POP3SRV,2 ] PIXEL SIZE 150, 10 OF oFolder:aDialogs[ nFolder ]
	
	//"Porta:"
	@  33, 15 SAY STR0039 PIXEL OF oFolder:aDialogs[ nFolder ] 
	@  33, 55 MSGET aFields[ MB_POP3PORT,1 ] VAR aFields[ MB_POP3PORT,2 ] PICTURE "99999" PIXEL SIZE 30, 10 OF oFolder:aDialogs[ nFolder ]
    
	//" Login: "
	@  65, 10 GROUP oGroup TO 130,230 LABEL STR0040 PIXEL OF oFolder:aDialogs[ nFolder ]
	
	//"Conta:" 
	@  90, 15 SAY STR0041 PIXEL COLOR CLR_BLUE OF oFolder:aDialogs[ nFolder ] 
	@  90, 55 MSGET aFields[ MB_ACCOUNT,1 ] VAR aFields[ MB_ACCOUNT,2 ] PIXEL SIZE 150, 10 OF oFolder:aDialogs[ nFolder ]
	
	//"Senha:"
	@ 103, 15 SAY STR0042 PIXEL COLOR CLR_BLUE OF oFolder:aDialogs[ nFolder ] 
	@ 103, 55 MSGET aFields[ MB_PASSWORD,1 ] VAR aFields[ MB_PASSWORD,2 ] PASSWORD PIXEL SIZE 150, 10 OF oFolder:aDialogs[ nFolder ]

	if ( lViewMode ) .or. ( lDeleteMode )
		aFields[ MB_POP3SRV,1  ]:SetDisable()
		aFields[ MB_POP3PORT,1 ]:SetDisable()
		aFields[ MB_ACCOUNT,1  ]:SetDisable()
		aFields[ MB_PASSWORD,1 ]:SetDisable()
	end

Return

/******************************************************************************
	MAPIFolder()
	Preenche a pasta (folder) da tab referente ao protocolo MAPI (recebimento de mensagens)
******************************************************************************/
STATIC FUNCTION MAPIFolder( oFolder )
	local nFolder := 2
	local oGroup, oFont
	
	DEFINE FONT oFont NAME "Arial" SIZE 0, -14 BOLD 
	
	//" Servidor MAPI: "
	@   5, 10 GROUP oGroup TO 60,230 LABEL STR0043 PIXEL OF oFolder:aDialogs[ nFolder ]   
	
	//"Nome:"
	@  20, 15 SAY STR0035 COLOR CLR_BLUE PIXEL OF oFolder:aDialogs[ nFolder ] 
	@  20, 55 MSGET aFields[ MB_MAPISRV,1 ] VAR aFields[ MB_MAPISRV,2 ] PIXEL SIZE 150, 10 OF oFolder:aDialogs[ nFolder ]
	
	//"Porta:"
	@  33, 15 SAY STR0039 PIXEL OF oFolder:aDialogs[ nFolder ] 
	@  33, 55 MSGET aFields[ MB_MAPIPORT,1 ] VAR aFields[ MB_MAPIPORT,2 ] PICTURE "99999" PIXEL SIZE 30, 10 OF oFolder:aDialogs[ nFolder ]
    
	//" Login: "
	@  65, 10 GROUP oGroup TO 130,230 LABEL STR0040 PIXEL OF oFolder:aDialogs[ nFolder ]
	
	//"Conta:" 
	@  90, 15 SAY STR0041 PIXEL COLOR CLR_BLUE OF oFolder:aDialogs[ nFolder ] 
	@  90, 55 MSGET aFields[ MB_ACCOUNT,1 ] VAR aFields[ MB_ACCOUNT,2 ] PIXEL SIZE 150, 10 OF oFolder:aDialogs[ nFolder ]
    
	//"Senha:"
	@ 103, 15 SAY STR0042 PIXEL COLOR CLR_BLUE OF oFolder:aDialogs[ nFolder ] 
	@ 103, 55 MSGET aFields[ MB_PASSWORD,1 ] VAR aFields[ MB_PASSWORD,2 ] PASSWORD PIXEL SIZE 150, 10 OF oFolder:aDialogs[ nFolder ]

	if ( lViewMode ) .or. ( lDeleteMode )
		aFields[ MB_MAPISRV,1  ]:SetDisable()
		aFields[ MB_MAPIPORT,1 ]:SetDisable()
		aFields[ MB_ACCOUNT,1  ]:SetDisable()
		aFields[ MB_PASSWORD,1 ]:SetDisable()
	end

Return

/******************************************************************************
	IMAPFolder()
	Preenche a pasta (folder) da tab referente ao protocolo IMAP (recebimento de mensagens)
******************************************************************************/
STATIC FUNCTION IMAPFolder( oFolder )
	local nFolder := 2
	local oGroup, oFont
	
	DEFINE FONT oFont NAME "Arial" SIZE 0, -14 BOLD
	
	//" Servidor IMAP: "
	@   5, 10 GROUP oGroup TO 60,230 LABEL STR0044 PIXEL OF oFolder:aDialogs[ nFolder ] 
	
	//"Nome:"
	@  20, 15 SAY STR0035 COLOR CLR_BLUE PIXEL OF oFolder:aDialogs[ nFolder ] 
	@  20, 55 MSGET aFields[ MB_IMAPSRV,1 ] VAR aFields[ MB_IMAPSRV,2 ] PIXEL SIZE 150, 10 OF oFolder:aDialogs[ nFolder ] 
	
	//"Porta:"
	@  33, 15 SAY STR0039 PIXEL OF oFolder:aDialogs[ nFolder ] 
	@  33, 55 MSGET aFields[ MB_IMAPPORT,1 ] VAR aFields[ MB_IMAPPORT,2 ] PICTURE "99999" PIXEL SIZE 30, 10 OF oFolder:aDialogs[ nFolder ]
   
	//" Login: "
	@  65, 10 GROUP oGroup TO 130,230 LABEL STR0040 PIXEL OF oFolder:aDialogs[ nFolder ] 
	
	//"Conta:"
	@  90, 15 SAY STR0041 PIXEL COLOR CLR_BLUE OF oFolder:aDialogs[ nFolder ] 
	@  90, 55 MSGET aFields[ MB_ACCOUNT,1 ] VAR aFields[ MB_ACCOUNT,2 ] PIXEL SIZE 150, 10 OF oFolder:aDialogs[ nFolder ]
    
	//"Senha:"
	@ 103, 15 SAY STR0042 PIXEL COLOR CLR_BLUE OF oFolder:aDialogs[ nFolder ] 
	@ 103, 55 MSGET aFields[ MB_PASSWORD,1 ] VAR aFields[ MB_PASSWORD,2 ] PASSWORD PIXEL SIZE 150, 10 OF oFolder:aDialogs[ nFolder ]

	if ( lViewMode ) .or. ( lDeleteMode )
		aFields[ MB_IMAPSRV,1  ]:SetDisable()
		aFields[ MB_IMAPPORT,1 ]:SetDisable()
		aFields[ MB_ACCOUNT,1  ]:SetDisable()
		aFields[ MB_PASSWORD,1 ]:SetDisable()
	end
Return

/******************************************************************************
	SMTPFolder()
	Preenche a pasta (folder) da tab referente ao protocolo SMTP (envio de mensagens)
******************************************************************************/
STATIC FUNCTION SMTPFolder( oFolder )
	local nFolder := 3
	local oGroup, oFont
	
	DEFINE FONT oFont NAME "Arial" SIZE 0, -14 BOLD
         
 	//" Servidor SMTP: "
	@   5, 10 GROUP oGroup TO 60,230  LABEL STR0045 PIXEL OF oFolder:aDialogs[ nFolder ]
          
    //"Nome:"
	@  20, 15 SAY STR0035 COLOR CLR_BLUE PIXEL OF oFolder:aDialogs[ nFolder ] 
	@  20, 55 MSGET aFields[ MB_SMTPSRV,1 ] VAR aFields[ MB_SMTPSRV,2 ] PIXEL SIZE 150, 10 OF oFolder:aDialogs[ nFolder ]
   
	//"Porta:"
	@  33, 15 SAY STR0039 PIXEL OF oFolder:aDialogs[ nFolder ] 
	@  33, 55 MSGET aFields[ MB_SMTPPORT,1 ] VAR aFields[ MB_SMTPPORT,2 ] PICTURE "99999" PIXEL SIZE 30, 10 OF oFolder:aDialogs[ nFolder ]

	//" Autenticacao: "
	@  65, 10  GROUP oGroup TO 130,230 LABEL STR0046 PIXEL OF oFolder:aDialogs[ nFolder ] 
       
    //"Usuario:"
	@  90, 15 SAY STR0047 PIXEL OF oFolder:aDialogs[ nFolder ] 
	@  90, 55 MSGET aFields[ MB_SMTPUSER,1 ] VAR aFields[ MB_SMTPUSER,2 ] PIXEL SIZE 150, 10 OF oFolder:aDialogs[ nFolder ]
	//"Senha:"
	@ 103, 15 SAY STR0042 PIXEL OF oFolder:aDialogs[ nFolder ] 
	@ 103, 55 MSGET aFields[ MB_SMTPPSWD,1 ] VAR aFields[ MB_SMTPPSWD,2 ] PASSWORD PIXEL SIZE 150, 10 OF oFolder:aDialogs[ nFolder ]

	If ( lViewMode ) .or. ( lDeleteMode )
		aFields[ MB_SMTPSRV,1  ]:SetDisable()
		aFields[ MB_SMTPPORT,1 ]:SetDisable()
		aFields[ MB_SMTPUSER,1 ]:SetDisable()
		aFields[ MB_SMTPPSWD,1 ]:SetDisable()
	EndIf
Return 

/******************************************************************************
	ConnectFolder()
	Preenche a pasta (folder) da tab referente ao tipo de conexao utilizada (LAN ou DIALUP)
******************************************************************************/
STATIC FUNCTION ConnectFolder( oFolder )
	local nFolder := 4
	local oGroup, oFont
	local aItems := {}
	local lUnix := IsSrvUnix()
	
	if !( lUnix )
		if MSRASGetEntry( @aItems )
			ASize( aItems, Len( aItems ) +1 )
			AIns( aItems, 1 )
		end
	end
	
	if ( aItems == nil ) .or. ( len(aItems) == 0 )
		aItems := {""}
	end

	aItems[1] := Left( STR0061 + space(50),50 )	//"<Nenhum>"
	
	DEFINE FONT oFont NAME "Arial" SIZE 0, -14 BOLD
     
	//"Protocolo de Segurança"   
	@   3, 10 	GROUP oGroup TO 40,230 LABEL STR0065 PIXEL OF oFolder:aDialogs[ nFolder ]    	
    @  10,15 RADIO aFields[ MB_SMTPSE,1 ] VAR aFields[ MB_SMTPSE,2 ] ITEMS STR0066, STR0067 , STR0068 SIZE 50,15 PIXEL OF oFolder:aDialogs[ nFolder ] //1-Nenhum 2-SSL 3-TLS

	If ! ( lUpdSMTPSE )
		@  12, 70 SAY STR0063 COLOR CLR_BLUE PIXEL OF oFolder:aDialogs[ nFolder ] //"Opção indisponível. Necessário BUILD a partir de 7.00.101202A" 
		@  19, 70 SAY STR0064 COLOR CLR_BLUE PIXEL OF oFolder:aDialogs[ nFolder ] //"e aplicação do updade U_UPDWF001"
	EndIF              


	//" Tipo: "
	@  40, 10 	GROUP oGroup TO 65,230 LABEL STR0048 PIXEL OF oFolder:aDialogs[ nFolder ] 
	@  45, 55 	RADIO aFields[ MB_CONNTYPE,1 ] VAR aFields[ MB_CONNTYPE,2 ] ITEMS STR0049, STR0050 SIZE 50,15 PIXEL OF oFolder:aDialogs[ nFolder ]; //"LAN"###"DIAL-UP"
				ON CHANGE ConnectType()
	if lUnix
		aFields[ MB_CONNTYPE,1 ]:SetDisable()
	end
	
	//" Discagem: "
	@  65, 10 GROUP oGroup TO 130,230 LABEL STR0051 PIXEL OF oFolder:aDialogs[ nFolder ]
	
	//"Conexoes:" 
	@  75, 15 SAY STR0052 COLOR CLR_BLUE PIXEL OF oFolder:aDialogs[ nFolder ] 
	@  75, 55 COMBOBOX aFields[ MB_DNAME,1 ] VAR aFields[ MB_DNAME,2 ] ITEMS aItems SIZE 150,10 PIXEL OF oFolder:aDialogs[ nFolder ];
				 ON CHANGE ChkDialUp()  
				 
	//"Conta:"			 
	@  88, 15 SAY STR0041 COLOR CLR_BLUE PIXEL OF oFolder:aDialogs[ nFolder ] 
	@  88, 55 MSGET aFields[ MB_DACCOUNT,1 ] VAR aFields[ MB_DACCOUNT,2 ] PIXEL SIZE 150,10 OF oFolder:aDialogs[ nFolder ]
	
	//"Senha:"
	@ 101, 15 SAY STR0042 COLOR CLR_BLUE PIXEL OF oFolder:aDialogs[ nFolder ] 
	@ 101, 55 MSGET aFields[ MB_DPASSWORD,1 ] VAR aFields[ MB_DPASSWORD,2 ] PASSWORD PIXEL SIZE 150,10 OF oFolder:aDialogs[ nFolder ]
	
	//"Telefone:"
	@ 114, 15 SAY STR0053 COLOR CLR_BLUE PIXEL OF oFolder:aDialogs[ nFolder ] 
	@ 114, 55 MSGET aFields[ MB_DFONE,1 ] VAR aFields[ MB_DFONE,2 ] PIXEL SIZE 150,10 OF oFolder:aDialogs[ nFolder ]

	if ( lViewMode ) .or. ( lDeleteMode )
		aFields[ MB_CONNTYPE,1  ]:SetDisable()
		aFields[ MB_DNAME,1     ]:SetDisable()
		aFields[ MB_DACCOUNT,1  ]:SetDisable()
		aFields[ MB_DPASSWORD,1 ]:SetDisable()
		aFields[ MB_DFONE,1     ]:SetDisable() 
		aFields[ MB_SMTPSE,1     	]:SetDisable()
	else
		ConnectType()
	end

Return 

/******************************************************************************
	CheckDialUp()
	Verifica a existencia do tipo de conexao usada em DialUp
******************************************************************************/
STATIC FUNCTION ChkDialUp()
	Local lResult := .f.
	Local cCodeArea := ""
	Local cEntryName := AllTrim( aFields[ MB_DNAME,2 ] )
	
	if Upper( AllTrim( cEntryName ) ) <> Upper( STR0061 )
		if ( lResult := MSRASDoesEntryExist( cEntryName ) )
			MSRASGetUserName( cEntryName, @aFields[ MB_DACCOUNT,2 ] )
			MSRASGetPassword( cEntryName, @aFields[ MB_DPASSWORD,2 ] )
			MSRASGetPhoneNumber( cEntryName, @aFields[ MB_DFONE,2 ], @cCodeArea )
		
			aFields[ MB_DNAME,2     ] := Left( aFields[ MB_DNAME,2 ] + Space(50), 50 )
			aFields[ MB_DACCOUNT,2  ] := Left( aFields[ MB_DACCOUNT,2 ] + Space(50), 50 )
			aFields[ MB_DPASSWORD,2 ] := Space(20)
			aFields[ MB_DFONE,2     ] := Left( aFields[ MB_DFONE,2 ] + Space(50), 50 )
		else 
			MsgStop( STR0054 ) //"Conexão Dial-up não existente!"
		end
	else
		aFields[ MB_DACCOUNT,2  ] := Space(50)
		aFields[ MB_DPASSWORD,2 ] := Space(20)
		aFields[ MB_DFONE,2     ] := Space(50)
	end
	
	aFields[ MB_DACCOUNT,1  ]:Refresh()
	aFields[ MB_DPASSWORD,1 ]:Refresh()
	aFields[ MB_DFONE,1     ]:Refresh()
Return lResult

/******************************************************************************
	ConnectType()
	Habilita os campos de edicao para o tipo de conexao utilizada (LAN ou DIALUP)
******************************************************************************/
STATIC FUNCTION ConnectType()
	If aFields[ MB_CONNTYPE,2  ] == 1
		aFields[ MB_DNAME,1     ]:SetDisable()
		aFields[ MB_DACCOUNT,1  ]:SetDisable()
		aFields[ MB_DPASSWORD,1 ]:SetDisable()
		aFields[ MB_DFONE,1     ]:SetDisable() 
	Else
		aFields[ MB_DNAME,1     ]:SetEnable()
		aFields[ MB_DACCOUNT,1  ]:SetEnable()
		aFields[ MB_DPASSWORD,1 ]:SetEnable()
		aFields[ MB_DFONE,1     ]:SetEnable()
	End  
	
	If ! ( lUpdSMTPSE )
	  	aFields[ MB_SMTPSE,1  ]:SetDisable()
	EndIf
Return

/******************************************************************************
	ValidData()
	Valida os campos obrigatorio que nao foram preenchidos e avisa ao usuario
	atraves de um alerta pela funcao Help()
******************************************************************************/
STATIC FUNCTION ValidData()
	local lResult 	:= .t.
	local nC
	local cProtocol 	:=	WFGetProtocol()[2]
	local aChkFields 	:=	{ MB_SMTPSRV, MB_FOLDER, MB_ADDRESS, MB_ACCOUNT, MB_PASSWORD }
	local aMsgsAlerta	:=	{;
								STR0091,; // "Nome na guia Enviar mensagens está vazio!"
								STR0092,; // "Correio na guia Caixa de correio está vazio!"
								STR0093,; // "Endereço na guia Caixa de correio está vazio!"
								STR0094,; // "Conta na guia Receber mensagens está vazio!"
								STR0095;  // "Senha na guia Receber mensagens está vazio!" 
							}

	do case
		case cProtocol == "POP3"
			AAdd( aChkFields, MB_POP3SRV )
			AAdd( aMsgsAlerta, STR0096 ) // "POP3 está vazio!"
		case cProtocol == "IMAP"
			AAdd( aChkFields, MB_IMAPSRV )
			AAdd( aMsgsAlerta, STR0097 ) // "IMAP está vazio!"
		case cProtocol == "MAPI"
			AAdd( aChkFields, MB_MAPISRV )
			AAdd( aMsgsAlerta, STR0098 ) // "MAPI está vazio!"
	end

	for nC := 1 to len( aChkFields )
		if empty( aFields[ aChkFields[ nC ], 2 ] )
			MsgAlert(aMsgsAlerta[nC], STR0099) // "ATENÇÃO"
			lResult := .f.
			exit
		end
	next

Return lResult

/******************************************************************************
	BtnOk()
	Aciona a execucao do botao Ok na EnchoiceBar.
	1. Se a validacao dos campos estiverem OK para o modo de insercao,
		retornara 0 (continua a incluir novos registros).
	2. Se a validacao dos campos estiverem OK para o modo de alteracao,
		retornara 1 (nao continuar a alterar registros e fechar a janela)
	3. Se o modo for para delecao, sempre retornara 1.
******************************************************************************/
STATIC FUNCTION BtnOk( oDlg )
	local lResult := .t.
	local nResult := 0

	If ( lInsertMode .or. lEditMode )
		if lInsertMode
			lResult := ExistChav( "WF7", aFields[ MB_FOLDER,2 ] )
		end
		if lResult
			lResult := SaveData()
		end
	elseif lDeleteMode
		lResult := DeleteData()
	end
	
	if lResult
	
		if !lInsertMode
			nResult := 1
		end
		
		oDlg:End()
	end

Return nResult

/******************************************************************************
	DeleteData()
	Abre uma janela de confirmacao de EXCLUSAO da caixa de correio atualmente
	apresentado na janela de cadastro atraves do botao OK.
******************************************************************************/
STATIC FUNCTION DeleteData()
	local lResult
	local cMsg := FormatStr( STR0055, AllTrim( WF7->WF7_PASTA ) )  //'Deseja realmente EXCLUIR a caixa de correio "%c"'
	DbSelectArea( "WF7" )
	if ( lResult := MsgYesNo( cMsg, STR0056 ) ) //"Excluir caixa de correio"
		if Reclock("WF7")
			DbDelete()
			MsUnlock()
		end
	end
Return lResult

/******************************************************************************
	SaveData()
	Grava as informacoes apos a verificacao da validacao dos dados.
******************************************************************************/
STATIC FUNCTION SaveData()
	local lResult
	If ( lResult := ValidData() )
		DbSelectArea( "WF7" )
		if RecLock("WF7", lInsertMode )
			WF7_FILIAL  := xFilial( "WF7" )
			WF7_REMETE  := aFields[ MB_REMET,     2 ]	// Remetente
			WF7_ENDERE  := aFields[ MB_ADDRESS,   2 ]	// Endereco eletronico
			WF7_PASTA   := aFields[ MB_FOLDER,    2 ]	// Recipiente
			WF7_TEMPO   := aFields[ MB_TIMEOUT,   2 ]	// TimeOut
			WF7_POP3SR  := aFields[ MB_POP3SRV,   2 ]	// Servidor POP3
			WF7_POP3PR  := aFields[ MB_POP3PORT,  2 ]	// Porta POP3
			WF7_CONTA   := aFields[ MB_ACCOUNT,   2 ]	// Conta
			WF7_SENHA   := aFields[ MB_PASSWORD,  2 ]	// Senha
			WF7_SMTPSR  := aFields[ MB_SMTPSRV,   2 ]	// Servidor SMTP
			WF7_SMTPPR  := aFields[ MB_SMTPPORT,  2 ]	// Porta SMTP
			WF7_AUTUSU  := aFields[ MB_SMTPUSER,  2 ]	// Autenticacao de usuario
			WF7_AUTSEN  := aFields[ MB_SMTPPSWD,  2 ]	// Autenticacao de senha
			WF7_MAPISR  := aFields[ MB_MAPISRV,   2 ]	// Servidor MAPI
			WF7_MAPIPR  := aFields[ MB_MAPIPORT,  2 ]	// Porta MAPI
			WF7_IMAPSR  := aFields[ MB_IMAPSRV,   2 ]	// Servidor IMAP
			WF7_IMAPPR  := aFields[ MB_IMAPPORT,  2 ]	// Porta IMAP
			WF7_ATIVO   := aFields[ MB_ACTIVE,    2 ]	// Ativar
			WF7_TCONEX  := aFields[ MB_CONNTYPE,  2 ]	// Tipo de conexao: LAN ou DIALUP
			WF7_DNOME   := aFields[ MB_DNAME,     2 ]	// Nome da conexao
			WF7_DCONTA  := aFields[ MB_DACCOUNT,  2 ]	// Conta de usuario
			WF7_DSENHA  := aFields[ MB_DPASSWORD, 2 ]	// Senha de usuario
			WF7_DTELEF  := aFields[ MB_DFONE,     2 ]	// Telefone   
			
			If( lUpdSMTPSE) 
				If( aFields[ MB_SMTPSE,2 ]==1 )
			   		WF7_SMTPSE:=""
				ElseIf( aFields[ MB_SMTPSE,2 ]==2 )
					WF7_SMTPSE:="SSL"
				ElseIf( aFields[ MB_SMTPSE,2 ]==3 )
				 	WF7_SMTPSE:="TLS"
				EndIf	
			EndIf
			
			MsUnlock()
		end
	end
Return lResult


