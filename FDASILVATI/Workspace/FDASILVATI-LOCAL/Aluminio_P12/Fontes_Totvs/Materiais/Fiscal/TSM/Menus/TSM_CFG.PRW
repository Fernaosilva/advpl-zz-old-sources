#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWIZARD.CH"
#INCLUDE "FWSMALLAPPLICATION.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TSMCFG.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TSM_CFG   ³ Autor ³Gustavo G. Rueda       ³ Data ³17.03.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao do assistente de configuracao da conexao entre o TSM ³±±
±±³          ³ e o TSS.                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TSM_CFG(oPanel,oApp,cURL,cIdEnt,cCNPJEnt,cRazaoS)
Local	oPn1, oPn2, oPn3, oPn4, oPn5, oPn6, oPn7, oPn8, oPn9, oPn10, oPn11, oPn12, oPn13, oPn14, oPn15, oPn16, oPn17, oPn18
Local	oAutorizaoURL, oWizard, oCombo, oPnGet, oNotificacao, oEmailNotif
Local	oPnSay, oCert, oBtDir1, oBtDir2, oKey, oPwd, oSMTP, oLogin1, oSenha1, oConta, oChkBox, oPOP, oLogin2, oSenha2, oConexSeg
Local	aTexto		:=	{}
Local	cCert		:=	Space(250)
Local	cCombo		:=	STR0001	//"1-Formato Apache(.pem)"
Local	aItens		:=	{STR0001,STR0002}	//"1-Formato Apache(.pem)"###"2-Formato PFX(.pfx ou .p12)"
Local	cKey		:=	Space(250)
Local	cPwd		:=	Space(050)
Local	cSMTP      	:= 	Space(250)
Local	cLogin1		:=	Space(250)
Local	cSenha1		:=	Space(050)
Local	cConta		:=	Space(250)
Local	cPOP      	:= 	Space(250)
Local	cLogin2		:=	Space(250)
Local	cSenha2		:=	Space(050)
Local	lAutoriza	:=	.F.
Local	lRet		:=	.T.
Local	lCertificado:=	.F.
Local	cNotificacao:=	Space(10)
Local	aNotificacao:=	{"1-Sim","2-Nao"}
Local	lConexSeg   :=	.F.
Local	cEMailNotif		:=	Space(250)

oApp:SetCenterMessage("ID: "+cIdEnt+" -- CNPJ: "+cCNPJEnt+" -- Razão Social: "+cRazaoS)

If (lRet := GENIsReady(cURL,cIdEnt,3,.T.,@lCertificado,"CFG")) .Or. (!lRet .And. lCertificado)
	aadd(aTexto,{})
	aTexto[01] := STR0003		//"Esta rotina tem como objetivo ajuda-lo na configuração do Totvs SPED Manager(TSM), aplicativo que permite enviar os documentos fiscais da entidade a Secretaria da Fazendo(SEFAZ) de respectivo estado, possibilitando monitoramento dos mesmos em tempo real, exibindo status documento a documento, que quando autorizado, poderá ter a emissão da DANFE efetuada. "
	
	oApp:SetFolderTitle(STR0005)	//"Assistente de configuração do Totvs SPED Manager"
  	oWizard:= FwSmallWizard():New(oPanel, STR0006, STR0038, aTexto[01], {|| .T.}, {|| oApp:SetPanel(3),.T.}, {|| .T.},.T.)	//"Atenção"###"Siga atentamente os passos para a configuração do Totvs SPED Manager."
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³Assistente de configuracao da URL do servidor TSS.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oWizard:NewPanel( STR0006, STR0007, {|| .T.}, {|| VerSrvTotvs(cURL)}, {|| .T.}, {|| .T.}, /*lPanel*/)	//"Atenção"###"Siga atentamente os passos para a configuração do Totvs SPED Manager."

	@ 000, 000 MSPANEL oPn1 SIZE 000,010 OF oWizard:oMPanel[2]
	oPn1:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnSay OF oPn1 SIZE 000,015
	oPnSay:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000,000 SAY STR0008 SIZE 270,010 PIXEL OF oPnSay COLOR RGB(103, 103, 103)	//"Informe a URL do servidor Totvs SPED Service(TSS)" 
	
	@ 000, 000 MSPANEL oPn2 OF oWizard:oMPanel[2] SIZE 000,015
	oPn2:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnGet OF oPn2 SIZE 000,000
	oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000,000 MSGET oURL VAR cURL SIZE 270,010 PIXEL OF oPnGet COLOR RGB(103, 103, 103) READONLY

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Assistente de configuracao do certificado digital de assinatura da nota fiscal. ³
	//³ Este certificado devera ser informado somente quando nao existir no TSS.       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oWizard:NewPanel(STR0006, STR0004, {|| .T.}, {|| VerCDigital(cURL,cIdEnt,oCombo:nAt,cCert,cKey,cPwd, oApp),.T.}, {|| .T.}, {|| .T.}, /*lPanel*/)	//"Atenção"###"Neste passo devemos fornecer as informações do certificado digital."
	@ 000, 000 MSPANEL oPn3 OF oWizard:oMPanel[3] SIZE 000,015
	oPn3:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnGet OF oPn3 SIZE 000,000
	oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000, 000 MSPANEL oPnSay OF oPn3 SIZE 100,000
	oPnSay:Align := CONTROL_ALIGN_LEFT
	@ 004,000 SAY STR0009 SIZE 270,010 PIXEL OF oPnSay COLOR RGB(103, 103, 103)	//"Informe o tipo de certificado digital"
	@ 000,100 COMBOBOX oCombo VAR cCombo ITEMS aItens SIZE 120,010 OF oPnGet PIXEL WHEN !IsSrvUnix() COLOR RGB(103, 103, 103)
	
	@ 000, 000 MSPANEL oPn4 OF oWizard:oMPanel[3] SIZE 000,015
	oPn4:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnSay OF oPn4 SIZE 100,000
	oPnSay:Align := CONTROL_ALIGN_LEFT
	@ 004,000 SAY STR0010 SIZE 270,010 PIXEL OF oPnSay COLOR RGB(103, 103, 103)	//"Informe o nome do arquivo do certificado digital"
	
	@ 000, 000 MSPANEL oPn5 OF oWizard:oMPanel[3] SIZE 000,015
	oPn5:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnGet OF oPn5 SIZE 000,000
	oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000,000 MSGET oCert VAR cCert SIZE 240,010 PIXEL OF oPnGet COLOR RGB(103, 103, 103)
	oBtDir1	:=	TButton():New( 030,250,STR0011,oPnGet,{||cCert := cGetFile(IIF(oCombo:nAt == 1,STR0012,STR0013),STR0014,0,"",.T.,GETF_LOCALHARD),.T.},40,12,,oWizard:oMPanel[3]:oFont,,.T.,.F.,,.T., ,, .F.) 	//"Diretório:"###"Arquivos .PEM |*.PEM"###"Arquivos(.PFX)|*.PFX|Arquivos(.P12)|*.P12"###"Selecione o certificado"
	
	@ 000, 000 MSPANEL oPn6 OF oWizard:oMPanel[3] SIZE 000,015
	oPn6:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnSay OF oPn6 SIZE 100,000
	oPnSay:Align := CONTROL_ALIGN_LEFT
	@ 004,000 SAY STR0015 SIZE 270,010 PIXEL OF oPnSay COLOR RGB(103, 103, 103)	//"Informe o nome do arquivo da private key"
	
	@ 000, 000 MSPANEL oPn7 OF oWizard:oMPanel[3] SIZE 000,015
	oPn7:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnGet OF oPn7 SIZE 000,000
	oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000,010 MSGET oKey VAR cKey SIZE 240,010 PIXEL OF oPnGet WHEN oCombo:nAt == 1 COLOR RGB(103, 103, 103)
	oBtDir2	:=	TButton():New( 060,250,STR0011,oPnGet,{||cKey := cGetFile(STR0016,STR0014,0,"",.T.,GETF_LOCALHARD),.T.},40,12,,oWizard:oMPanel[3]:oFont,,.T.,.F.,,.T., ,, .F.)	//"Diretório:"###"Selecione o certificado"
	
	@ 000, 000 MSPANEL oPn8 OF oWizard:oMPanel[3] SIZE 000,015
	oPn8:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnSay OF oPn8 SIZE 100,000
	oPnSay:Align := CONTROL_ALIGN_LEFT
	@ 004,000 SAY STR0017 SIZE 270,010 PIXEL OF oPnSay COLOR RGB(103, 103, 103)	//"Informe senha do arquivo digital"
	
	@ 000, 000 MSPANEL oPn9 OF oWizard:oMPanel[3] SIZE 000,015
	oPn9:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnGet OF oPn9 SIZE 000,000
	oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000,000 MSGET oPwd VAR cPwd SIZE 060,010 PIXEL OF oPnGet PASSWORD COLOR RGB(103, 103, 103)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Assistente de configuracao do servidor SMTP, conta e senha para envio de e-mails pelo TSS.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oWizard:NewPanel( STR0006, STR0036, {|| .T.}, {|| .T.}, {|| VerMail(cURL,cIdEnt,1,cSMTP,cLogin1,cSenha1,cConta,lAutoriza,cNotificacao,cEMailNotif,lConexSeg),(MyAviso(STR0025,STR0039,{"Ok"},3),oApp:SetPanel(3),.T.),.t.}, {|| .T.}, /*lPanel*/)	//"Atenção"###"Neste passo devemos informar os dados para envio de e-mail."
	@ 000, 000 MSPANEL oPn10 OF oWizard:oMPanel[4] SIZE 000,015
	oPn10:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnGet OF oPn10 SIZE 000,000
	oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000, 000 MSPANEL oPnSay OF oPn10 SIZE 070,000
	oPnSay:Align := CONTROL_ALIGN_LEFT
	@ 004,000 SAY STR0018 SIZE 050,010 PIXEL OF oPnSay COLOR RGB(103, 103, 103)	//"Servidor SMTP ?"
	@ 000,000 MSGET oSMTP VAR cSMTP SIZE 200,010 PIXEL OF oPnGet COLOR RGB(103, 103, 103)
	
	@ 000, 000 MSPANEL oPn11 OF oWizard:oMPanel[4] SIZE 000,015
	oPn11:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnGet OF oPn11 SIZE 000,000
	oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000, 000 MSPANEL oPnSay OF oPn11 SIZE 070,000
	oPnSay:Align := CONTROL_ALIGN_LEFT
	@ 004,000 SAY STR0019 SIZE 050,010 PIXEL OF oPnSay COLOR RGB(103, 103, 103)	//"Login do e-mail ?"
	@ 000,000 MSGET oLogin1 VAR cLogin1 SIZE 200,010 PIXEL OF oPnGet COLOR RGB(103, 103, 103)
	
	@ 000, 000 MSPANEL oPn12 OF oWizard:oMPanel[4] SIZE 000,015
	oPn12:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnGet OF oPn12 SIZE 000,000
	oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000, 000 MSPANEL oPnSay OF oPn12 SIZE 070,000
	oPnSay:Align := CONTROL_ALIGN_LEFT
	@ 004,000 SAY STR0020 SIZE 050,010 PIXEL OF oPnSay COLOR RGB(103, 103, 103)	//"Senha ?"
	@ 000,000 MSGET oSenha1 VAR cSenha1 SIZE 200,010 PIXEL OF oPnGet PASSWORD COLOR RGB(103, 103, 103)
	
	@ 000, 000 MSPANEL oPn13 OF oWizard:oMPanel[4] SIZE 000,015
	oPn13:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnGet OF oPn13 SIZE 000,000
	oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000, 000 MSPANEL oPnSay OF oPn13 SIZE 070,000
	oPnSay:Align := CONTROL_ALIGN_LEFT
	@ 004,000 SAY STR0021 SIZE 050,010 PIXEL OF oPnSay COLOR RGB(103, 103, 103)	//"Conta de e-mail ?"
	@ 000,000 MSGET oConta VAR cConta SIZE 200,010 PIXEL OF oPnGet COLOR RGB(103, 103, 103)
	
	@ 000, 000 MSPANEL oPn14 OF oWizard:oMPanel[4] SIZE 000,015
	oPn14:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnGet OF oPn14 SIZE 000,000
	oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000, 000 MSPANEL oPnSay OF oPn14 SIZE 070,000
	oPnSay:Align := CONTROL_ALIGN_LEFT
	@ 004,000 SAY STR0022 SIZE 070,010 PIXEL OF oPnSay COLOR RGB(103, 103, 103)	//"Autenticação"
	@ 002,000 CHECKBOX oAutoriza VAR lAutoriza PROMPT STR0023 SIZE 50,10 OF oPnGet PIXEL COLOR RGB(103, 103, 103)	//"Requerida"
	
	@ 000, 000 MSPANEL oPn15 OF oWizard:oMPanel[4] SIZE 000,015
	oPn15:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnGet OF oPn15 SIZE 000,000
	oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000, 000 MSPANEL oPnSay OF oPn15 SIZE 070,000
	oPnSay:Align := CONTROL_ALIGN_LEFT
	@ 004,000 SAY STR0042 SIZE 050,010 PIXEL OF oPnSay COLOR RGB(103, 103, 103)	//"E-Mail Notificação"
	@ 000,000 MSGET oEmailNotif VAR cEmailNotif SIZE 200,010 PIXEL OF oPnGet COLOR RGB(103, 103, 103)
	
	@ 000, 000 MSPANEL oPn16 OF oWizard:oMPanel[4] SIZE 000,015
	oPn16:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnGet OF oPn16 SIZE 000,000
	oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000, 000 MSPANEL oPnSay OF oPn16 SIZE 070,000
	oPnSay:Align := CONTROL_ALIGN_LEFT
	@ 004,000 SAY STR0043 SIZE 050,010 PIXEL OF oPnSay COLOR RGB(103, 103, 103)	//"Enviar Notificacao"
	@ 000,000 COMBOBOX oNotificacao VAR cNotificacao ITEMS aNotificacao SIZE 050,010 OF oPnGet PIXEL COLOR RGB(103, 103, 103)
	
	@ 000, 000 MSPANEL oPn18 OF oWizard:oMPanel[4] SIZE 000,015
	oPn18:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnGet OF oPn18 SIZE 000,000
	oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000, 000 MSPANEL oPnSay OF oPn18 SIZE 070,000
	oPnSay:Align := CONTROL_ALIGN_LEFT
	@ 004,000 SAY STR0041 SIZE 070,010 PIXEL OF oPnSay COLOR RGB(103, 103, 103)	//"Utiliza conexão segura ?"
	@ 002,000 CHECKBOX oConexSeg VAR lConexSeg  PROMPT STR0023 SIZE 050,010 OF oPnGet PIXEL COLOR RGB(103, 103, 103)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Assistente de configuracao do servidor POP para recebimento de e-mail pelo TSS.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//oWizard:NewPanel(STR0006, STR0037, {|| .T.}, {|| .T.}, {|| Iif(VerMail(cURL,cIdEnt,2,cPOP,cLogin2,cSenha2),(MyAviso(STR0025,STR0039,{"Ok"},3),oApp:SetPanel(3),.T.),.T.)}, {|| .T.}, /*lPanel*/)	// "Atenção"###"Neste passo devemos informar os dados da conta de recebimento de e-mails."###"Totvs SPED Manager"###
	/*
	@ 000, 000 MSPANEL oPn15 OF oWizard:oMPanel[5] SIZE 000,015
	oPn15:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnGet OF oPn15 SIZE 000,000
	oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000, 000 MSPANEL oPnSay OF oPn15 SIZE 050,000
	oPnSay:Align := CONTROL_ALIGN_LEFT
	@ 004,000 SAY STR0024 SIZE 050,010 PIXEL OF oPnSay COLOR RGB(103, 103, 103)	//"Servidor POP ?"
	@ 000,000 MSGET oPOP VAR cPOP SIZE 200,010 PIXEL OF oPnGet COLOR RGB(103, 103, 103)
	
	@ 000, 000 MSPANEL oPn16 OF oWizard:oMPanel[5] SIZE 000,015
	oPn16:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnGet OF oPn16 SIZE 000,000
	oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000, 000 MSPANEL oPnSay OF oPn16 SIZE 050,000
	oPnSay:Align := CONTROL_ALIGN_LEFT
	@ 004,000 SAY STR0019 SIZE 050,010 PIXEL OF oPnSay COLOR RGB(103, 103, 103)	//"Login do e-mail ?"
	@ 000,000 MSGET oLogin2 VAR cLogin2 SIZE 200,010 PIXEL OF oPnGet COLOR RGB(103, 103, 103)
	@ 000, 000 MSPANEL oPn17 OF oWizard:oMPanel[5] SIZE 000,015
	oPn17:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnGet OF oPn17 SIZE 000,000
	oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000, 000 MSPANEL oPnSay OF oPn17 SIZE 050,000
	oPnSay:Align := CONTROL_ALIGN_LEFT
	@ 004,000 SAY STR0020 SIZE 050,010 PIXEL OF oPnSay COLOR RGB(103, 103, 103)	//"Senha ?"
	@ 000,000 MSGET oSenha2 VAR cSenha2 SIZE 200,010 PIXEL OF oPnGet PASSWORD COLOR RGB(103, 103, 103)
	*/
	oWizard:Activate()
	
	oURL:Align := CONTROL_ALIGN_LEFT
	oURL:setCSS( STYLE_FORM )
	oCombo:Align := CONTROL_ALIGN_LEFT
	oCombo:SETCSS(STYLE_COMBOBOX)
	oCert:Align := CONTROL_ALIGN_LEFT
	oCert:setCSS( STYLE_FORM )
	oBtDir1:Align := CONTROL_ALIGN_LEFT
	oBtDir1:SETCSS( STYLE_BTN_COMFIRM )
	oKey:Align := CONTROL_ALIGN_LEFT
	oKey:setCSS( STYLE_FORM )
	oBtDir2:Align := CONTROL_ALIGN_LEFT
	oBtDir2:SETCSS( STYLE_BTN_COMFIRM )
	oPwd:Align := CONTROL_ALIGN_LEFT
	oPwd:setCSS( STYLE_FORM )
	oSMTP:Align := CONTROL_ALIGN_LEFT
	oSMTP:setCSS( STYLE_FORM )
	oLogin1:Align := CONTROL_ALIGN_LEFT
	oLogin1:setCSS( STYLE_FORM )
	oSenha1:Align := CONTROL_ALIGN_LEFT
	oSenha1:setCSS( STYLE_FORM )
	oConta:Align := CONTROL_ALIGN_LEFT
	oConta:setCSS( STYLE_FORM )
	oNotificacao:Align := CONTROL_ALIGN_LEFT
	oNotificacao:SETCSS(STYLE_COMBOBOX)
	oEmailNotif:Align := CONTROL_ALIGN_LEFT
	oEmailNotif:SETCSS(STYLE_FORM)
	//oPOP:Align := CONTROL_ALIGN_LEFT
	//oPOP:setCSS( STYLE_FORM )
	//oLogin2:Align := CONTROL_ALIGN_LEFT
	//oLogin2:setCSS( STYLE_FORM )
	//oSenha2:Align := CONTROL_ALIGN_LEFT
	//oSenha2:setCSS( STYLE_FORM )
Else
	oApp:SetPanel(1)
EndIf
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VerSrvTotv³ Autor ³Gustavo G. Rueda       ³ Data ³17.03.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida a URL da conexao com o TSS.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function VerSrvTotvs(cURL)
Local	oWs
Local	lRetorno	:=	.T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o servidor da Totvs esta no ar                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oWs := WsSpedCfgNFe():New()
oWs:cUserToken := "TOTVS"
oWS:_URL := AllTrim(cURL)+"/SPEDCFGNFe.apw"
If oWs:CFGCONNECT()
	lRetorno := .T.
Else
	MyAviso(STR0025,IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)	//"Totvs SPED Manager"
	lRetorno := .F.
EndIf                            
Return lRetorno
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VerCDigita³ Autor ³Gustavo G. Rueda       ³ Data ³17.03.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida os certificados informados no wizard de configuracao.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function VerCDigital(cURL,cIdEnt,nTipo,cCert,cKey,cPassWord, oApp)
Local oWS
Local lRetorno := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem o codigo da entidade                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (!Empty(cCert) .And. !Empty(cKey) .And. !Empty(cPassWord) .And. nTipo == 1) .Or.;
	(!Empty(cCert) .And. !Empty(cPassWord) .And. nTipo == 2)
	
	If !File(cCert)
		MyAviso(STR0025,STR0026,{"Ok"},3) //"Totvs SPED Manager"###"Arquivo de certificado não foi encontrado."
		lRetorno	:=	.F.
	EndIf
	If nTipo == 1 .And. !File(cKey)
		MyAviso(STR0025,STR0027,{"Ok"},3) //"Totvs SPED Manager"###"Arquivo da private key não foi encontrado."
		lRetorno	:=	.F.
	EndIf
	If lRetorno
		oWs:= WsSpedCfgNFe():New()
		oWs:cUSERTOKEN   := "TOTVS"
		oWs:cID_ENT      := cIdEnt
		oWs:cCertificate := GENLoadTXT(cCert)
		If nTipo == 1
			oWs:cPrivateKey  := GENLoadTXT(cKey)
		EndIf
		oWs:cPASSWORD    := AllTrim(cPassWord)
		oWS:_URL         := AllTrim(cURL)+"/SPEDCFGNFe.apw"
		If IIF(nTipo==1,oWs:CfgCertificate(),oWs:CfgCertificatePFX())
			MyAviso(STR0025,IIF(nTipo==1,oWS:cCfgCertificateResult,oWS:cCfgCertificatePFXResult),{"Ok"},3)	//"Totvs SPED Manager"
		Else
			lRetorno := .F.
			MyAviso(STR0025,IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)	//"Totvs SPED Manager"
		EndIf	
	EndIf
EndIf
//oApp:SetPanel(3)
Return(lRetorno)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³  VerMail ³ Autor ³Gustavo G. Rueda       ³ Data ³17.03.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida os enderecos SMTP e POP informados no wizard de      ³±±
±±³Descri‡…o ³ configuracao.                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function VerMail(cURL,cIdEnt,nTipo,cServer,cLogin,cSenha,cFrom,lAuth,cNotificacao,cEMailNotif,lConexSeg)
Local oWS
Local cMsg     := ""
Local lRetorno := .T.

DEFAULT lAuth  := .F.
DEFAULT cLogin := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem o codigo da entidade                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nTipo == 1
	If !lAuth .Or. (!Empty(AllTrim(cLogin)) .And. !Empty(AllTrim(cSenha)))
		If !Empty(AllTrim(cServer))			
			If !Empty(cIdEnt)
				oWs:= WsSpedCfgNFe():New()
				oWs:cUSERTOKEN      := "TOTVS"
				oWs:cID_ENT         := cIdEnt
				oWS:_URL            := AllTrim(cURL)+"/SPEDCFGNFe.apw"
				lOk                 := oWs:CfgTSSVersao()
				
				oWs:oWsSMTP                         := SPEDCFGNFE_SMTPSERVER():New()
				oWs:oWsSMTP:cMailServer             := cServer
				oWS:oWsSMTP:cLoginAccount           := cLogin
				oWs:oWsSMTP:cMailPassword           := cSenha
				oWs:oWsSMTP:cMailAccount            := cFrom				
				oWs:oWsSMTP:lAuthenticationRequered	:= lAuth
				oWs:oWsSMTP:cMailAdmin				:=	cEMailNotif
				oWS:_URL         := AllTrim(cURL)+"/SPEDCFGNFe.apw"
				If lOk
					If oWs:cCfgTSSVersaoResult >= "1.14p"
						oWs:oWsSMTP:lSSL := lConexSeg
					EndIf
				EndIf
				
				If oWs:CfgSMTPMail()
					MyAviso(STR0025,oWS:cCfgSMTPMailResult,{"Ok"},3)	//"Totvs SPED Manager"
				Else
					lRetorno := .F.
					MyAviso(STR0025,IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)	//"Totvs SPED Manager"
				EndIf
				
				oWs:= WsSpedCfgNFe():New()
				oWs:cUSERTOKEN      		:= "TOTVS"
				oWs:cID_ENT         		:= cIdEnt
				oWs:nNOTIFICACAO	:=	Val(SubStr(cNotificacao,1,1))
				oWS:_URL            := AllTrim(cURL)+"/SPEDCFGNFe.apw"
				If oWs:CFGNotificacao()
					//MyAviso(STR0025,oWS:cCFGNOTIFICACAORESULT,{"Ok"},3)	//"Totvs SPED Manager"
				Else
					lRetorno := .F.
					MyAviso(STR0025,IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)	//"Totvs SPED Manager"
				EndIf
				
			EndIf
		Else
			oWs:= WsSpedCfgNFe():New()
			oWs:cUSERTOKEN      := "TOTVS"
			oWs:cID_ENT         := cIdEnt
			oWS:_URL            := AllTrim(cURL)+"/SPEDCFGNFe.apw"
			lOk                 := oWs:CfgTSSVersao()
			If oWs:GetSMTPMail()
				cMsg := STR0028+CRLF+CRLF	//"O Servidor de SMTP do Totvs SPED não foi configurado"
				cMsg += STR0029+oWS:oWSGETSMTPMAILRESULT:cMAILSERVER+CRLF	//"Servidor SMTP: "
				cMsg += STR0030+oWS:oWSGETSMTPMAILRESULT:cLOGINACCOUNT+CRLF	//"Login do e-mail: "
				cMsg += STR0031+oWS:oWSGETSMTPMAILRESULT:cMAILPASSWORD+CRLF	//"Senha: "
				cMsg += STR0032+oWS:oWSGETSMTPMAILRESULT:cMAILACCOUNT+CRLF	//"Conta de e-mail: "
				cMsg += STR0033+IIF(oWS:oWSGETSMTPMAILRESULT:lAUTHENTICATIONREQUERED,".T.",".F.")+CRLF		//"Autenticação: "
				cMsg += STR0040+": "+oWS:oWSGETSMTPMAILRESULT:cMailAdmin+CRLF	//"Conta de e-mail de notificação"
				If lOk
					If oWs:cCfgTSSVersaoResult >= "1.14p"
						cMsg += STR0041+": "+Iif(oWs:oWSGETSMTPMAILRESULT:lSSL, ".T.", ".F.")+CRLF
					EndIf
				EndIf
				MyAviso(STR0025,cMsg,{"Ok"},3)	//"Totvs SPED Manager"
			Else
				MyAviso(STR0025,IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)	//"Totvs SPED Manager"
			EndIf
		EndIf
	EndIf
Else
	If !Empty(AllTrim(cServer))		
		If !Empty(cIdEnt)
			oWs:= WsSpedCfgNFe():New()
			oWs:cUSERTOKEN      := "TOTVS"
			oWs:cID_ENT         := cIdEnt
			oWS:_URL            := AllTrim(cURL)+"/SPEDCFGNFe.apw"
			oWs:oWsPOP                         := SPEDCFGNFE_POPSERVER():New()
			oWs:oWsPOP:cMailServer             := cServer
			oWs:oWsPOP:cLoginAccount           := cLogin
			oWs:oWsPOP:cMailPassword           := cSenha
			If oWs:CfgPOPMail()
				MyAviso(STR0025,oWS:cCfgPOPMailResult,{"Ok"},3)	//"Totvs SPED Manager"
			Else
				lRetorno := .F.
				MyAviso(STR0025,IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)	//"Totvs SPED Manager"
			EndIf
		EndIf
	Else
		oWs:= WsSpedCfgNFe():New()
		oWs:cUSERTOKEN      := "TOTVS"
		oWs:cID_ENT         := cIdEnt
		oWS:_URL            := AllTrim(cURL)+"/SPEDCFGNFe.apw"
		If oWs:GetPOPMail()
			cMsg := STR0034+CRLF+CRLF	//"O Servidor de POP do Totvs SPED não foi configurado"
			cMsg += STR0035+oWS:oWSGETPOPMAILRESULT:cMAILSERVER+CRLF	//"Servidor POP: "
			cMsg += STR0030+oWS:oWSGETPOPMAILRESULT:cLOGINACCOUNT+CRLF	//"Login do e-mail: "
			cMsg += STR0031+oWS:oWSGETPOPMAILRESULT:cMAILPASSWORD+CRLF	//"Senha: "
			MyAviso(STR0025,cMsg,{"Ok"},3)	//"Totvs SPED Manager"
		Else
			MyAviso(STR0025,IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)	//"Totvs SPED Manager"
		EndIf
	EndIf
EndIf
Return(lRetorno)