#INCLUDE "WFA008.ch"
#include "fivewin.ch"
#include "SIGAWF.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ WFA008   ³ Autor ³ Yale                  ³ Data ³ 15.02.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Janela de Cadastro de Parametros de Envio de Arquivos      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ Void WFA008(void)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function WFA008()
	ShowDlg()
return nil

static function ShowDlg()
	Local oDlg
	Local cDir
	Local aMV
	
	aMV := {;
				{ "MV_WFENV  ", "\workflow\enviar", STR0001, nil },; //"Dir. Envio:"
				{ "MV_WFENVBK", "\workflow\envbk", STR0002, nil },; //"Dir. Bkp. Envio:"
				{ "MV_WFREC  ", "\workflow\receber", STR0003, nil },; //"Dir. Recebimento:"
				{ "MV_WFRECBK", "\workflow\recbk", STR0004, nil },; //"Dir. Bkp. Recebto:"
				{ "MV_WFCONTA", "", STR0005, nil },; //"Conta:"
				{ "MV_WFSENHA", "", STR0006, nil },; //"Senha:"
				{ "MV_WFENDML", "", STR0007, nil },; //"Endereço:"
				{ "MV_WFNOME ", "", STR0008,  nil },; //"Nome:"
				{ "MV_WFPOP3S", "", STR0009, nil },; //"Servidor Pop3:"
				{ "MV_WFSMTPS", "", STR0010, nil },; //"Servidor Smtp:"
				{ "MV_WFPOP3P", 110, STR0011, nil },; //"Porta:"
				{ "MV_WFSMTPP", 25, STR0011, nil },; //"Porta:"
				{ "MV_WFTOUT ", 20, STR0012, nil },; //"Tempo Espera:"
				{ "MV_WFLOG  ", "\workflow", STR0013, nil },; //"Dir. log e txt´s:"
				{ "MV_WFENVVZ", "1", STR0014, nil },; //"Opcao Envio:"
				{ "MV_WFROOTP", "", STR0015, nil },; //"RootPath:"
				{ "MV_WFTICON", "1", STR0016, nil },; //"Conexão:"
				{ "MV_WFZIPEX", ".MZP", STR0020, nil },; //"Extensâo:"
				{ "MV_WFUSAUT", "", "Usuário(Aut.):", nil },; 
				{ "MV_WFSEAUT", "", "Senha(Aut.):", nil },;
				{ "MV_WFMLAUT", "", "Emails Autoriz:", nil };
			}					
	aMV := WFAGetMV( aMV )

	DEFINE MSDIALOG oDlg FROM 92,69 TO 498,600 TITLE STR0017 PIXEL //"Parâmetros de Envio de Arquivos"

	// Nome
	@ 05, 7  SAY aMV[8,3] OF oDlg PIXEL
	@ 05,50  MSGET aMV[8,4] VAR aMV[8,2] SIZE 92,10 OF oDlg PIXEL

	// Conta
	@ 18, 7  SAY aMV[5,3] OF oDlg PIXEL
	@ 18,50  MSGET aMV[5,4] VAR aMV[5,2] SIZE 92,10 OF oDlg PIXEL

	// Senha
	@ 18,150  SAY aMV[6,3] OF oDlg PIXEL
	@ 18,180  MSGET aMV[6,4] VAR aMV[6,2] PASSWORD SIZE 70,10 OF oDlg PIXEL

	// Endereço eletronico (e-mail)
	@ 31, 7  SAY aMV[7,3] OF oDlg PIXEL
	@ 31,50  MSGET aMV[7,4] VAR aMV[7,2] SIZE 120,10 OF oDlg PIXEL

	// Tempo de Espera (timeout)
	@ 31,180  SAY aMV[13,3] OF oDlg PIXEL
	@ 31,220  MSGET aMV[13,4] VAR aMV[13,2] SIZE 30,10 PICTURE "99999" OF oDlg PIXEL

	// Servidor Pop3
	@ 44, 7  SAY aMV[9,3] OF oDlg PIXEL
	@ 44,50  MSGET aMV[9,4] VAR aMV[9,2] SIZE 120,10 OF oDlg PIXEL

	// Porta Pop3
	@ 44,180  SAY aMV[11,3] OF oDlg PIXEL
	@ 44,210  MSGET aMV[11,4] VAR aMV[11,2] SIZE 40,10 PICTURE "99999" OF oDlg PIXEL

	// Servidor Smtp
	@ 57, 7  SAY aMV[10,3] OF oDlg PIXEL
	@ 57,50  MSGET aMV[10,4] VAR aMV[10,2] SIZE 120,10 OF oDlg PIXEL

	// Porta Smtp
	@ 57,180  SAY aMV[12,3] OF oDlg PIXEL
	@ 57,210  MSGET aMV[12,4] VAR aMV[12,2] SIZE 40,10 PICTURE "99999" OF oDlg PIXEL

	// Diretorio de envio
	@ 70, 7  SAY aMV[1,3] OF oDlg PIXEL
	@ 70,50  MSGET aMV[1,4] VAR aMV[1,2] SIZE 200,10 OF oDlg PIXEL
	@ 70,250 BUTTON "..." Size 13,13 OF oDlg ACTION if( Empty(cDir := AllTrim( cGetFile(,,,,.T.,128) ) ), nil, aMV[1,2] := Left( cDir+ Space(250), 250 ) ) PIXEL

	// Diretorio de backup apos o envio
	@ 83, 7  SAY aMV[2,3] OF oDlg PIXEL
	@ 83,50  MSGET aMV[2,4] VAR aMV[2,2] SIZE 200,10 OF oDlg PIXEL
	@ 83,250 BUTTON "..." Size 13,13 OF oDlg ACTION if( Empty(cDir := AllTrim( cGetFile(,,,,.T.,128) ) ), nil, aMV[2,2] := Left( cDir+ Space(250), 250 ) ) PIXEL

	// Diretorio de recebimento
	@ 96, 7  SAY aMV[3,3] OF oDlg PIXEL
	@ 96,50  MSGET aMV[3,4] VAR aMV[3,2] SIZE 200,10 OF oDlg PIXEL
	@ 96,250 BUTTON "..." Size 13,13 OF oDlg ACTION if( Empty(cDir := AllTrim( cGetFile(,,,,.T.,128) ) ), nil, aMV[3,2] := Left( cDir+ Space(250), 250 ) ) PIXEL

	// Diretorio de backup apos recebimento
	@ 109, 7  SAY aMV[4,3] OF oDlg PIXEL
	@ 109,50  MSGET aMV[4,4] VAR aMV[4,2] SIZE 200,10 OF oDlg PIXEL
	@ 109,250 BUTTON "..." Size 13,13 OF oDlg ACTION if( Empty(cDir := AllTrim( cGetFile(,,,,.T.,128) ) ), nil, aMV[4,2] := Left( cDir+ Space(250), 250 ) ) PIXEL

	// Diretorio onde gravará o arquivos log
	@ 122, 7  SAY aMV[14,3] OF oDlg PIXEL
	@ 122,50  MSGET aMV[14,4] VAR aMV[14,2] SIZE 200,10 OF oDlg PIXEL
	@ 122,250 BUTTON "..." Size 13,13 OF oDlg ACTION if( Empty(cDir := AllTrim( cGetFile(,,,,.T.,128) ) ), nil, aMV[14,2] := Left( cDir+ Space(250), 250 ) ) PIXEL

	// Opcao de Envio
	@ 135, 7  SAY aMV[15,3] OF oDlg PIXEL
	@ 135,50  COMBOBOX aMV[15,4] VAR aMV[15,2] ITEMS { STR0018, STR0019 } SIZE 110,10 OF oDlg PIXEL  //"1=Enviar somente com arquivos anexos"###"2=Enviar sem restricao"

	// Conexão por:   ( ) LAN  ( ) Dial-Up
	@ 135,180  SAY aMV[17,3] OF oDlg PIXEL
	@ 135,210  COMBOBOX aMV[17,4] VAR aMV[17,2] ITEMS { "1=LAN", "2=Dial-up" } SIZE 40,10 OF oDlg PIXEL 

	// RootPath Mapeado
	@ 148,7   SAY aMV[16,3] OF oDlg PIXEL
	@ 148,50  MSGET aMV[16,4] VAR aMV[16,2] SIZE 100,10 PICTURE "@!" OF oDlg PIXEL
                       
	// Extensão
	@ 148,165  SAY aMV[18,3] OF oDlg PIXEL
	@ 148,200 MSGET aMV[18,4] VAR aMV[18,2] SIZE 50,10 PICTURE "@!" OF oDlg PIXEL 

	// Usuario - Autentica SMTP
	@ 161, 7  SAY aMV[19,3] OF oDlg PIXEL
	@ 161,50  MSGET aMV[19,4] VAR aMV[19,2] SIZE 82,10 OF oDlg PIXEL

	// Senha - Autentica SMTP
	@ 161,140 SAY aMV[20,3] OF oDlg PIXEL
	@ 161,180 MSGET aMV[20,4] VAR aMV[20,2] PASSWORD SIZE 70,10 OF oDlg PIXEL

	// Lista de enderecos autorizados para receber anexos vindos de meios diferentes do transdados.
	@ 174, 7  SAY aMV[21,3] OF oDlg PIXEL
	@ 174,50  MSGET aMV[21,4] VAR aMV[21,2] SIZE 200,10 OF oDlg PIXEL

	DEFINE SBUTTON FROM 189,200 TYPE 1 ENABLE OF oDlg ACTION ( WFASetMV( aMV ), oDlg:End() ) PIXEL
	DEFINE SBUTTON FROM 189,230 TYPE 2 ENABLE OF oDlg ACTION ( oDlg:End() ) PIXEL

	ACTIVATE MSDIALOG oDlg CENTERED
return
