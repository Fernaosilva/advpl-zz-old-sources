#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWIZARD.CH"
#INCLUDE "FWSMALLAPPLICATION.CH"
#INCLUDE "FILEIO.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TSF_CFG   ³ Autor ³Liber De esteban       ³ Data ³08.02.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao do assistente de configuracao da conexao entre o TSF ³±±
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
Function TSF_CFG(oPanel,oApp)
Local	oPn1, oPn2, oPn3, oPn4, oPn5, oPn6
Local	oWizard, oPnGet, oPnSay, oURL, oURLFTP, oFTPPORT
Local	aTexto		:=	{}
Local	cUrlWiz 	:= IIF(lOnlyPt,cPtURL,cURLTss)
Local	cUrlFtpWiz 	:= IIF(lOnlyPt,cPtUrlFtp,cUrlFtp)
Local	cPorFtpWiz 	:= IIF(lOnlyPt,cPtFtpPort,cFtpPort)

If VerSrvTotvs(.T.,cIdEnt)
	aadd(aTexto,{})
	aTexto[01] := "Esta rotina tem como objetivo ajuda-lo na configuração do Totvs SPED Fiscal(TSF). "
	aTexto[01] += "Esse aplicativo possibilita a geração de arquivos no formato SPED Fiscal, e disponibiliza uma interface para importação das escriturações para o Protheus. "
	
	oApp:SetFolderTitle("Assistente de configuração do Totvs SPED Fiscal")
	oWizard:= FwSmallWizard():New(oPanel, "Atenção", "Siga atentamente os passos para a configuração do Totvs SPED Fiscal.", aTexto[01], {|| .T.}, {|| oApp:SetPanel(1),.T.}, {|| .T.},.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Assistente de configuracao da URL do servidor TSS ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oWizard:NewPanel( "Atenção", "Siga atentamente os passos para a configuração do Totvs SPED Fiscal.", {|| .T.}, {|| VerSrvTotvs()}, {|| oApp:SetPanel(3),.T.}, {|| .T.}, /*lPanel*/)	//"Atenção"###"Siga atentamente os passos para a configuração do Totvs SPED Manager."
	@ 000, 000 MSPANEL oPn1 SIZE 000,010 OF oWizard:oMPanel[2]
	oPn1:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnSay OF oPn1 SIZE 000,015
	oPnSay:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000,000 SAY "Informe a URL do servidor Totvs SPED Service(TSS)" SIZE 270,010 PIXEL OF oPnSay COLOR RGB(103, 103, 103) 
	
	@ 000, 000 MSPANEL oPn2 OF oWizard:oMPanel[2] SIZE 000,015
	oPn2:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnGet OF oPn2 SIZE 000,000
	oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000,000 MSGET oURL VAR cUrlWiz SIZE 270,010 PIXEL OF oPnGet COLOR RGB(103, 103, 103) READONLY
	
	@ 000, 000 MSPANEL oPn3 SIZE 000,010 OF oWizard:oMPanel[2]
	oPn3:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnSay OF oPn3 SIZE 000,015
	oPnSay:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000,000 SAY "Informe o endereço FTP para alocação dos arquivos de escrituração" SIZE 270,010 PIXEL OF oPnSay COLOR RGB(103, 103, 103) 
	
	@ 000, 000 MSPANEL oPn4 OF oWizard:oMPanel[2] SIZE 000,015
	oPn4:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnGet OF oPn4 SIZE 000,000
	oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000,000 MSGET oURLFtp VAR cUrlFtpWiz SIZE 270,010 PIXEL OF oPnGet COLOR RGB(103, 103, 103) READONLY
	
	@ 000, 000 MSPANEL oPn5 SIZE 000,010 OF oWizard:oMPanel[2]
	oPn5:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnSay OF oPn5 SIZE 000,015
	oPnSay:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000,000 SAY "Informe a porta de acesso do endereço FTP" SIZE 270,010 PIXEL OF oPnSay COLOR RGB(103, 103, 103) 
	
	@ 000, 000 MSPANEL oPn6 OF oWizard:oMPanel[2] SIZE 000,015
	oPn6:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnGet OF oPn6 SIZE 000,000
	oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000,000 MSGET oFTPPORT VAR cPorFtpWiz SIZE 270,010 PIXEL OF oPnGet COLOR RGB(103, 103, 103) READONLY

	oWizard:Activate()
	
	oURL:Align := CONTROL_ALIGN_LEFT
	oURL:setCSS( STYLE_FORM )
	oURLFtp:Align := CONTROL_ALIGN_LEFT
	oURLFtp:setCSS( STYLE_FORM )
	oFTPPORT:Align := CONTROL_ALIGN_LEFT
	oFTPPORT:setCSS( STYLE_FORM )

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
Function VerSrvTotvs(lHelp,cIdEnt)
Local	oWs
Local	lRetorno	:=	.T.

DEFAULT lHelp  := .T.
DEFAULT cIdEnt := "000000"

If !lOnlyPt .And. Empty(cIdEnt)
	lRetorno := .F.
	If lHelp
		MyAviso("Totvs SPED Fiscal","Nenhuma entidade selecionada",{"Ok"},3)
	EndIf
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o servidor da Totvs esta no ar                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oWs := WSSPEDFILEFISCAL():New()
	oWs:cUserToken := "TOTVS"
	If lOnlyPt
		oWS:_URL := AllTrim(cPtURL)+"/SPEDFILEFISCAL.apw"
		lRetorno := oWs:FISConnectPT()
	Else
		oWS:_URL := AllTrim(cURLTss)+"/SPEDFILEFISCAL.apw"
		lRetorno := oWs:FISConnect()
	EndIf
	
	If !lRetorno
		If lHelp
			MyAviso("Totvs SPED Fiscal",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)
		EndIf
	EndIf
EndIf

Return lRetorno
