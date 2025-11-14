#INCLUDE "MDTR930.ch"
#Include "Protheus.ch"
#include "ap5mail.ch"

#DEFINE _nVERSAO 7 //Versao do fonte
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³MDTR930   ³ Autor ³ Denis Hyroshi de Souza ³ Data ³16/11/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Registro da CIPA na DRT                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDTR930(cCodMandato,cCliente,cLoja)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena variaveis p/ devolucao (NGRIGHTCLICK) 				  		  	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aArea := GetArea()                          

lSigaMdtPS := If( SuperGetMv("MV_MDTPS",.F.,"N") == "S", .t. , .f. )

PRIVATE nomeprog := "MDTR930"
PRIVATE titulo   := STR0001 //"Registro da CIPA na DRT"
PRIVATE cPerg    := "MDT930    "

If ExistBlock("MDTA111R")
	//Verifica se a rotina de eventos foi chamada
	aParam := {}
	aAdd(aParam, {"E"})//Tipo do Evento
	If ValType(cCodMandato) == "C"
		aAdd(aParam, {cCodMandato})
	Else
		aAdd(aParam, {""})	
	Endif
	If lSigaMdtPS
		If ValType(cCliente) == "C" .AND. ValType(cLoja) == "C"
			aAdd(aParam, {cCliente})
			aAdd(aParam, {cLoja})
		Else
		aAdd(aParam, {""})
		aAdd(aParam, {""})
		Endif
	Endif
	lRet := ExecBlock("MDTA111R",.F.,.F.,aParam)
	If Type("lRet") <> "L"
		lRet := .F.
	Endif
	If lRet
		Return .T.
	Endif
Endif

/*
MDT930    ¦01      ¦Mandato CIPA ?
MDT930    ¦02      ¦E-mail do DRT ?
MDT930    ¦03      ¦Nome Representante do DRT ?
MDT930    ¦04      ¦Cidade / UF do DRT ?
MDT930    ¦05      ¦Func. Autônomos ?
*/

If lSigaMdtps
	
	/* Perguntas
	01      ¦Cliente
	02      ¦Loja
	MDT930    ¦03      ¦Mandato CIPA ?
	MDT930    ¦04      ¦E-mail do DRT ?
	MDT930    ¦05      ¦Nome Representante do DRT ?
	MDT930    ¦06      ¦Cidade / UF do DRT ?
	MDT930    ¦07      ¦Func. Autônomos ?
	*/
	
	cPerg    :=  "MDT930PS  "
	dbSelectArea("SX1")
	dbSetOrder(01)
	If !dbSeek(cPerg)
		MdtCopyX1("MDT930","MDT930PS")
	Endif
	
	cCliMdtps := ""
	
	dbSelectArea("SX1")
	dbSetOrder(01)
	
	Dbseek(cPerg+"04")
	If AllTrim(SX1->X1_PERGUNT)	== STR0051 //"Cidade / UF do DRT ?"
		RecLock("SX1",.F.)
		SX1->X1_ORDEM   := "06"
		SX1->X1_VARIAVL := "mv_ch6"
		SX1->X1_VAR01   := "mv_par06"
		SX1->X1_VALID   := "NAOVAZIO(Mv_par06)"
		MsUnLock("SX1")
	Endif 
	
	Dbseek(cPerg+"03")
	If AllTrim(SX1->X1_PERGUNT)	== STR0052 //"Nome Representante do DRT ?"
		RecLock("SX1",.F.)
		SX1->X1_ORDEM   := "05"
		SX1->X1_VARIAVL := "mv_ch5"
		SX1->X1_VAR01   := "mv_par05"
		SX1->X1_VALID   := "NAOVAZIO(Mv_par05)"
		MsUnLock("SX1")
	Endif
	
	Dbseek(cPerg+"02")
	If AllTrim(SX1->X1_PERGUNT)	== STR0053 //"E-mail do DRT ?"
		RecLock("SX1",.F.)
		SX1->X1_ORDEM   := "04"
		SX1->X1_VARIAVL := "mv_ch4"
		SX1->X1_VAR01   := "mv_par04"
		SX1->X1_VALID   := "NAOVAZIO(mv_par04)"
		MsUnLock("SX1")
	Endif
	
	Dbseek(cPerg+"01")
	If AllTrim(SX1->X1_PERGUNT)	== STR0054 //"Mandato CIPA ?"
		RecLock("SX1",.F.)
		SX1->X1_ORDEM   := "03"
		SX1->X1_VARIAVL := "mv_ch3"
		SX1->X1_VAR01   := "mv_par03"
		SX1->X1_VALID   := "MDT921MAND()"
		SX1->X1_F3      := "MDTTNN"
		MsUnLock("SX1")
	Endif
	If dbSeek(cPerg+"03") .and. AllTrim(SX1->X1_PERGUNT) == STR0054 //"Mandato CIPA ?"
		If AllTrim(SX1->X1_VALID) != "MDT921MAND()"
			RecLock("SX1",.F.)
			SX1->X1_VALID := "MDT921MAND()"
			MsUnlock("SX1")
		Endif
	Endif
	If !Dbseek(cPerg+"01")
		RecLock("SX1",.T.)
		SX1->X1_GRUPO   := cPerg
		SX1->X1_ORDEM   := "01"
		SX1->X1_PERGUNT := STR0049  //"Cliente ?"
		SX1->X1_PERSPA  := STR0049
		SX1->X1_PERENG  := STR0049
		SX1->X1_VARIAVL := "mv_ch1"
		SX1->X1_TIPO    := "C"
		SX1->X1_TAMANHO := If((TAMSX3("A1_COD")[1]) < 1,6,(TAMSX3("A1_COD")[1]))
		SX1->X1_GSC     := "G"
		SX1->X1_VALID   := "MDT005VL01(1)  .AND. MDT930CLI()"
		SX1->X1_VAR01   := "mv_par01"
		SX1->X1_F3      := "SA1"
		MsUnLock("SX1")
	Endif
	If !Dbseek(cPerg+"02")
		RecLock("SX1",.T.)
		SX1->X1_GRUPO   := cPerg
		SX1->X1_ORDEM   := "02"
		SX1->X1_PERGUNT := STR0050  //"Loja"
		SX1->X1_PERSPA  := STR0050
		SX1->X1_PERENG  := STR0050
		SX1->X1_VARIAVL := "mv_ch2"
		SX1->X1_TIPO    := "C"
		SX1->X1_TAMANHO := If((TAMSX3("A1_LOJA")[1]) < 1,2,(TAMSX3("A1_LOJA")[1]))
		SX1->X1_GSC     := "G"
		SX1->X1_VALID   := "MDT005VL01(2) .AND. MDT930CLI()"
		SX1->X1_VAR01   := "mv_par02"
		MsUnLock("SX1")
	Endif
	
	If ValType(cCodMandato) == "C"
		dbSelectArea("SX1")
		dbSetOrder(01)
		If dbSeek(cPerg+"03")
			Reclock('SX1',.f.)
			SX1->X1_CNT01 := cCodMandato
			MsUnLock("SX1")
		Endif
	Endif
	
	If ValType(cCliente) == "C" .AND. ValType(cLoja) == "C"
		dbSelectArea("SX1")
		dbSetOrder(01)
		If dbSeek(cPerg+"01")
			Reclock('SX1',.f.)
			SX1->X1_CNT01 := cCliente
			MsUnLock("SX1")
		Endif
		If dbSeek(cPerg+"02")
			Reclock('SX1',.f.)
			SX1->X1_CNT01 := cLoja
			MsUnLock("SX1")
		Endif
	Endif
	
	If !Dbseek(cPerg+"07")
	   RecLock("SX1",.T.)
	   SX1->X1_GRUPO   := cPerg
	   SX1->X1_ORDEM   := "07"
	   SX1->X1_PERGUNT := STR0058//"Func. Autônomos ?"
	   SX1->X1_PERSPA  := STR0058
	   SX1->X1_PERENG  := STR0058
	   SX1->X1_VARIAVL := "mv_ch7"
	   SX1->X1_TIPO    := "N"
	   SX1->X1_TAMANHO := 01
	   SX1->X1_GSC     := "C"
	   SX1->X1_VALID   := "naovazio()"
	   SX1->X1_PRESEL  := 1
	   SX1->X1_VAR01   := "mv_par07"
	   SX1->X1_DEF01   := "Sim"
	   SX1->X1_DEF02   := "Não"
	   SX1->X1_HELP    := cPerg+"07"
	   MsUnLock("SX1")
	EndIf
	//Adiciona o Help a pergunta
	NgHelp(cPerg+"07",STR0059)//"Determina leva em consideração os Funcionários Autônomos."
	
Else
	
	If ValType(cCodMandato) == "C"
		dbSelectArea("SX1")
		dbSetOrder(01)
		If dbSeek(cPerg+"01")
			Reclock('SX1',.f.)
			SX1->X1_CNT01 := cCodMandato
			MsUnLock("SX1")
		Endif
	Endif
	
	dbSelectArea("SX1")
	dbSetOrder(01)  
	 
	If !Dbseek(cPerg+"05") 
	   RecLock("SX1",.T.)
	   SX1->X1_GRUPO   := cPerg
	   SX1->X1_ORDEM   := "05"
	   SX1->X1_PERGUNT := STR0058//"Func. Autônomos ?"
	   SX1->X1_PERSPA  := STR0058
	   SX1->X1_PERENG  := STR0058
	   SX1->X1_VARIAVL := "mv_ch5"   
	   SX1->X1_TIPO    := "N"
	   SX1->X1_TAMANHO := 01
	   SX1->X1_GSC     := "C"
	   SX1->X1_VALID   := "naovazio()"
	   SX1->X1_PRESEL  := 1     
	   SX1->X1_VAR01   := "mv_par05"  
	   SX1->X1_DEF01   := "Sim"   
	   SX1->X1_DEF02   := "Não"
	   SX1->X1_HELP    := cPerg+"05"
	   MsUnLock("SX1")
	EndIf
	//Adiciona o Help a pergunta
	NgHelp(cPerg+"05",STR0059)//"Determina leva em consideração os Funcionários Autônomos."
	
Endif

If Pergunte(cPerg,.t.,titulo)
	Processa({|lEND| MDTA930IMP()})
Endif

RestArea(aArea)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve variaveis armazenadas (NGRIGHTCLICK)                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NGRETURNPRM(aNGBEGINPRM)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³MDTA930IMP³ Autor ³ Denis Hyroshi de Souza ³ Data ³09/10/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³Funcao de impressao                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MDTA930IMP()

Local nOpcao := 0
Local oMemo,oDlg1
Local aArea       := GetArea()
Local lOk         := .F.		// Variavel que verifica se foi conectado OK
Local lAutOk      := .F. 
Local lSendOk     := .F.		// Variavel que verifica se foi enviado OK
Local cMailConta  := AllTrim(GetNewPar("MV_RELACNT"," "))
Local cMailServer := AllTrim(GetNewPar("MV_RELSERV"," "))
Local cMailSenha  := AllTrim(GetNewPar("MV_RELPSW" ," "))
Local lSmtpAuth   := GetMv("MV_RELAUTH",,.F.)
Local cUserAut    := Alltrim(GetMv("MV_RELAUSR",,cMailConta)) //Usuário para Autenticação no Servidor de Email
Local cSenhAut    := Alltrim(GetMv("MV_RELAPSW",,cMailSenha)) //Senha para Autenticação no Servidor de Email
Local nTimeOut    := GetMv("MV_RELTIME",,120) //Tempo de Espera antes de abortar a Conexão

Private cNomeR930
Private cEmailTo
Private cEmailCC
Private cAssu930
Private cMensR930
Private cAttach
Private lAciTM0
PRIVATE oPrint01,oPrint02,oPrint03

If lSigaMdtps

	dbSelectArea("TNN")
	dbSetOrder(3)  //TNN_FILIAL+TNN_CLIENT+TNN_LOJAC+TNN_MANDAT
	dbSeek(xFilial("TNN")+mv_par01+mv_par02+mv_par03)
	
	cNomeR930   := PadR(Mv_par05,60)
	cEmailTo    := PadR(Mv_par04,120)
	cEmailCC    := Space(120)
	cAssu930    := PadR(STR0001,120) //"Registro da CIPA na DRT"
	cMensR930   := MDTR930MSG()
	cAttach     := " "
	lAciTM0     := .f.
	
	//Verifica se existe o SMTP Server
	If 	Empty(cMailServer)
		Help(" ",1,STR0002,,STR0003+Chr(13)+STR0004,4,5) //"ATENCAO"###"O Servidor de SMTP nao foi configurado."###"Verifique o parametro (MV_RELSERV)."
		RestArea(aArea)
		Return
	EndIf
	
	//Verifica se existe a CONTA 
	If 	Empty(cMailConta)
		Help(" ",1,STR0002,,STR0005+Chr(13)+STR0006,4,5) //"ATENCAO"###"A Conta do email nao foi configurado."###"Verifique o parametro (MV_RELACNT)."
		RestArea(aArea)
		Return
	EndIf
	
	//Verifica se existe a Senha
	If 	Empty(cMailSenha) 
		Help(" ",1,STR0002,,STR0007+Chr(13)+STR0008,4,5) //"ATENCAO"###"A Senha do email nao foi configurado."###"Verifique o parametro (MV_RELPSW)."
		RestArea(aArea)
		Return
	EndIf
	
	//Ata da Eleição
	oPrint01  := TMSPrinter():New( OemToAnsi(STR0009)) //"Ata de Eleição"
	cAnexo01 := ""
	MDTR927(Mv_par03,.t.,Mv_par01,Mv_par02,.F.)
	If Valtype(cAnexo01) == "L"
		Return
	Endif
	
	//Ata de Instalação e Posse do novo mandato CIPA
	oPrint02  := TMSPrinter():New( OemToAnsi(STR0010)) //"Ata de Instalacao e Posse da CIPA"
	cAnexo02 := ""
	MDTR928(Mv_par03,.t.,Mv_par01,Mv_par02,.F.)
	If Valtype(cAnexo02) == "L"
		Return
	Endif
	
	//Calendário de reuniões ordinárias CIPA
	oPrint03  := TMSPrinter():New( OemToAnsi(STR0011)) //"Calendário Anual das Reuniões Ordinárias da CIPA"
	cAnexo03 := ""
	MDTR929(Mv_par03,.t.,Mv_par01,Mv_par02,.F.)
	If Valtype(cAnexo03) == "L"
		Return
	Endif
	
	DEFINE MSDIALOG oDlg1 TITLE OemToAnsi(STR0001) FROM 00,00 TO 395,550 PIXEL //"Registro da CIPA na DRT"
		@ 2.0,1 SAY STR0012 OF oDlg1 //"Nome"
		@ 2.0,5 MSGET cNomeR930 SIZE 130,10 OF oDlg1 Picture "@!" When .f.
		@ 3.1,1 SAY STR0013 OF oDlg1 //"Para"
		@ 3.1,5 MSGET cEmailTo SIZE 230,10 OF oDlg1
		@ 4.2,1 SAY STR0014 OF oDlg1 //"Cópia"
		@ 4.2,5 MSGET cEmailCc SIZE 230,10 OF oDlg1
		@ 5.3,1 SAY STR0015 OF oDlg1 //"Assunto"
		@ 5.3,5 MSGET cAssu930 SIZE 230,10 OF oDlg1
		
		@ 6.5,1.1 GET oMemo VAR cMensR930 MEMO SIZE 260,105 OF oDlg1
	
		@ 8,10  BUTTON STR0016   OF oDlg1 SIZE 35,11 PIXEL ACTION (If(!fValCpo930(),nOpcao:=0,(nOpcao := 1,oDlg1:End()))) //"&Enviar"
		@ 8,50  BUTTON STR0017 OF oDlg1 SIZE 35,11 PIXEL ACTION (MDTR930IMP()) //"&Imprimir"
		@ 8,90  BUTTON STR0018 OF oDlg1 SIZE 35,11 PIXEL ACTION (nOpcao := 0,oDlg1:End()) //"&Cancelar"
		@ 2,130 TO 23,275 LABEL STR0019 of oDlg1 Pixel //"Visualizar Documentos"
		@ 8,135 BUTTON STR0020 OF oDlg1 SIZE 40,11 PIXEL ACTION (oPrint01:Preview()) //"&Ata Eleição"
		@ 8,180 BUTTON STR0021 OF oDlg1 SIZE 40,11 PIXEL ACTION (oPrint02:Preview()) //"Ata de &Posse"
		@ 8,225 BUTTON STR0022 OF oDlg1 SIZE 45,11 PIXEL ACTION (oPrint03:Preview()) //"Agenda &Reuniões"
	
	ACTIVATE MSDIALOG oDlg1 CENTERED
	
	If nOpcao != 1
		Return
	Endif

Else

	dbSelectArea("TNN")
	dbSetOrder(1)
	dbSeek(xFilial("TNN")+mv_par01)
	
	cNomeR930   := PadR(Mv_par03,60)
	cEmailTo    := PadR(Mv_par02,120)
	cEmailCC    := Space(120)
	cAssu930    := PadR(STR0001,120) //"Registro da CIPA na DRT"
	cMensR930   := MDTR930MSG()
	cAttach     := " "
	lAciTM0     := .f.
	
	//Verifica se existe o SMTP Server
	If 	Empty(cMailServer)
		Help(" ",1,STR0002,,STR0003+Chr(13)+STR0004,4,5) //"ATENCAO"###"O Servidor de SMTP nao foi configurado."###"Verifique o parametro (MV_RELSERV)."
		RestArea(aArea)
		Return
	EndIf
	
	//Verifica se existe a CONTA 
	If 	Empty(cMailConta)
		Help(" ",1,STR0002,,STR0005+Chr(13)+STR0006,4,5) //"ATENCAO"###"A Conta do email nao foi configurado."###"Verifique o parametro (MV_RELACNT)."
		RestArea(aArea)
		Return
	EndIf
	
	//Verifica se existe a Senha
	If 	Empty(cMailSenha) 
		Help(" ",1,STR0002,,STR0007+Chr(13)+STR0008,4,5) //"ATENCAO"###"A Senha do email nao foi configurado."###"Verifique o parametro (MV_RELPSW)."
		RestArea(aArea)
		Return
	EndIf
	
	//Ata da Eleição
	oPrint01  := TMSPrinter():New( OemToAnsi(STR0009)) //"Ata de Eleição"
	cAnexo01 := ""
	MDTR927(Mv_par01,.t.,,,.F.)
	If Valtype(cAnexo01) == "L"
		Return
	Endif
	
	//Ata de Instalação e Posse do novo mandato CIPA
	oPrint02  := TMSPrinter():New( OemToAnsi(STR0010)) //"Ata de Instalacao e Posse da CIPA"
	cAnexo02 := ""
	MDTR928(Mv_par01,.t.,,,.F.)
	If Valtype(cAnexo02) == "L"
		Return
	Endif
	
	//Calendário de reuniões ordinárias CIPA
	oPrint03  := TMSPrinter():New( OemToAnsi(STR0011)) //"Calendário Anual das Reuniões Ordinárias da CIPA"
	cAnexo03 := ""
	MDTR929(Mv_par01,.t.,,,.F.)
	If Valtype(cAnexo03) == "L"
		Return
	Endif
	
	DEFINE MSDIALOG oDlg1 TITLE OemToAnsi(STR0001) FROM 00,00 TO 395,550 PIXEL //"Registro da CIPA na DRT"
		@ 2.0,1 SAY STR0012 OF oDlg1 //"Nome"
		@ 2.0,5 MSGET cNomeR930 SIZE 130,10 OF oDlg1 Picture "@!" When .f.
		@ 3.1,1 SAY STR0013 OF oDlg1 //"Para"
		@ 3.1,5 MSGET cEmailTo SIZE 230,10 OF oDlg1
		@ 4.2,1 SAY STR0014 OF oDlg1 //"Cópia"
		@ 4.2,5 MSGET cEmailCc SIZE 230,10 OF oDlg1
		@ 5.3,1 SAY STR0015 OF oDlg1 //"Assunto"
		@ 5.3,5 MSGET cAssu930 SIZE 230,10 OF oDlg1
		
		@ 6.5,1.1 GET oMemo VAR cMensR930 MEMO SIZE 260,105 OF oDlg1
	
		@ 8,10  BUTTON STR0016   OF oDlg1 SIZE 35,11 PIXEL ACTION (If(!fValCpo930(),nOpcao:=0,(nOpcao := 1,oDlg1:End()))) //"&Enviar"
		@ 8,50  BUTTON STR0017 OF oDlg1 SIZE 35,11 PIXEL ACTION (MDTR930IMP()) //"&Imprimir"
		@ 8,90  BUTTON STR0018 OF oDlg1 SIZE 35,11 PIXEL ACTION (nOpcao := 0,oDlg1:End()) //"&Cancelar"
		@ 2,130 TO 23,275 LABEL STR0019 of oDlg1 Pixel //"Visualizar Documentos"
		@ 8,135 BUTTON STR0020 OF oDlg1 SIZE 40,11 PIXEL ACTION (oPrint01:Preview()) //"&Ata Eleição"
		@ 8,180 BUTTON STR0021 OF oDlg1 SIZE 40,11 PIXEL ACTION (oPrint02:Preview()) //"Ata de &Posse"
		@ 8,225 BUTTON STR0022 OF oDlg1 SIZE 45,11 PIXEL ACTION (oPrint03:Preview()) //"Agenda &Reuniões"
	
	ACTIVATE MSDIALOG oDlg1 CENTERED
	
	If nOpcao != 1
		Return
	Endif

Endif



// Envia e-mail com os dados necessarios
If !Empty(cMailServer) .And. !Empty(cMailConta) .And. !Empty(cMailSenha)
	CONNECT SMTP SERVER cMailServer ACCOUNT cMailConta PASSWORD cMailSenha TIMEOUT nTimeOut RESULT lOk
	If !lAutOk 
		If lSmtpAuth
			lAutOk := MailAuth(cUserAut,cSenhAut)
			If !lAutOk
				Aviso(OemToAnsi(STR0002),OemToAnsi(STR0023),{"Ok"}) //"Atencao"###"Falha na Autenticação do Usuário no Provedor de E-mail"
				RestArea(aArea)
				DISCONNECT SMTP SERVER
				Return
			Endif
		Else
			lAutOk := .T.
		EndIf
	EndIf
	If lOk .and. lAutOk
			SEND MAIL FROM cMailConta;
					TO cEmailTo;
 					CC cEmailcc;					
					SUBJECT Trim(cAssu930);
					BODY cMensR930;  
					ATTACHMENT cAnexo01+cAnexo02+cAnexo03;
					RESULT lSendOk 
		If !lSendOk
			Help(" ",1,STR0002,,STR0024,4,5) //"ATENCAO"###"Erro no envio de Email"
		Else
			Aviso(OemToAnsi(STR0002),OemToAnsi(STR0025),{"Ok"}) //"Atencao"###"Email enviado com sucesso"
		EndIf
	Else
		Help(" ",1,STR0002,,STR0026,4,5) //"ATENCAO"###"Erro na conexao com o SMTP Server"
	EndIf

	DISCONNECT SMTP SERVER
EndIf                   

RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fValCpo930³ Autor ³Denis Hyroshi de Souza ³ Data ³12/08/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao todos os campos obrigatorios                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function fValCpo930()
If 	Empty(cEmailTo)
	Aviso(OemToAnsi(STR0027),OemToAnsi(STR0028),{"Ok"}) //"Atenção"###"Não foi informado o email do destinatário."
	Return .f.
EndIf
If 	Empty(cAssu930)
	If !MsgYesNo(STR0029,OemToAnsi(STR0027)) //"Não foi informado o assunto. Deseja enviá-lo agora?"###"Atenção"
		Return .f.
	Endif
EndIf

Return .t.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDTR930MSG³ Autor ³Denis Hyroshi de Souza ³ Data ³17/10/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta mensagem de envio ao sindicato                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDTR930MSG()
Local cMensR930 := ""
Local aAreaSA1 := SA1->(GetArea())

nTotalFun := QtdeFunc()

If lSigaMdtps

	dbSelectArea("SA1")
	dbSetOrder(1)
	dbSeek(xFilial("SA1")+mv_par01+mv_par02)
	
	dbSelectarea("TOE")
	dbSetorder(1)
	dbSeek(xFilial("TOE")+SA1->A1_CNAE)
	
	cMensR930 += STR0030 //"Ao(À) Exmo.(a) Sr.(a)"
	cMensR930 += CHR(13)+CHR(10)
	cMensR930 += Alltrim(Mv_par05)
	cMensR930 += CHR(13)+CHR(10)
	cMensR930 += STR0031 //"Delegado(a) Regional do Trabalho"
	cMensR930 += CHR(13)+CHR(10)
	cMensR930 += Alltrim(Mv_par06)
	cMensR930 += CHR(13)+CHR(10)+CHR(13)+CHR(10)
	cMensR930 += STR0032 //"Assunto: Registro da CIPA"
	cMensR930 += CHR(13)+CHR(10)+CHR(13)+CHR(10)
	cMensR930 += STR0033 //"Senhor Delegado,"
	cMensR930 += CHR(13)+CHR(10)+CHR(13)+CHR(10)
	cMensR930 += STR0034+Alltrim(SA1->A1_NOME)+STR0035+Alltrim(SA1->A1_END)+" - " //"A empresa "###", situada à "
	cMensR930 += Alltrim(SA1->A1_MUN)+"-"+SA1->A1_EST+", "
	cMensR930 += STR0055+Alltrim(SA1->A1_CEP)+STR0036+Alltrim(SA1->A1_TEL) //", Telefone " //"C.E.P. "
	If !Empty(TOE->TOE_DESCRI)
		cMensR930 += STR0037+Alltrim(TOE->TOE_DESCRI) //", com atividade de "
	Endif
	If !Empty(SA1->A1_CNAE)
		cMensR930 += ","+STR0056+SA1->A1_CNAE //" CNAE: "
	Endif
	cMensR930 += ","+STR0057+Transform(SA1->A1_CGC,"@R 99999999/9999-99") //" CNPJ: "
	cMensR930 += STR0038+nTotalFun+STR0039 //", com "###" colaboradores vem, "
	cMensR930 += STR0040 //"respeitosamente, requerer à Vossa Senhoria o protocolo para arquivamento "
	cMensR930 += STR0041 //"de documentos da Comissão Interna de Prevenção de Acidentes - CIPA, de conformidade "
	cMensR930 += STR0042 //"com o artigo 163 da CLT e a NR5 da Portaria n. 3.214 de 08/06/78 e Portaria n. 08 de 23/02/1999."
	cMensR930 += CHR(13)+CHR(10)+CHR(13)+CHR(10)
	cMensR930 += STR0043 //"Para tanto, anexamos os seguintes documentos:"
	cMensR930 += CHR(13)+CHR(10)
	cMensR930 += STR0044 //"	- Cópia da Ata de Eleição;"
	cMensR930 += CHR(13)+CHR(10)
	cMensR930 += STR0045 //"	- Cópia da Ata de Instalação de Posse;"
	cMensR930 += CHR(13)+CHR(10)
	cMensR930 += STR0046 //"	- Calendário Anual das reuniões ordinárias da CIPA."
	cMensR930 += CHR(13)+CHR(10)+CHR(13)+CHR(10)
	cMensR930 += STR0047 //"Atenciosamente,"
	cMensR930 += CHR(13)+CHR(10)+CHR(13)+CHR(10)
	cMensR930 += STR0048 //"Presidente da empresa"
	
	RestArea(aAreaSA1)

Else

	dbSelectarea("TOE")
	dbSetorder(1)
	dbSeek(xFilial("TOE")+SM0->M0_CNAE)
	
	cMensR930 += STR0030 //"Ao(À) Exmo.(a) Sr.(a)"
	cMensR930 += CHR(13)+CHR(10)
	cMensR930 += Alltrim(Mv_par03)
	cMensR930 += CHR(13)+CHR(10)
	cMensR930 += STR0031 //"Delegado(a) Regional do Trabalho"
	cMensR930 += CHR(13)+CHR(10)
	cMensR930 += Alltrim(Mv_par04)
	cMensR930 += CHR(13)+CHR(10)+CHR(13)+CHR(10)
	cMensR930 += STR0032 //"Assunto: Registro da CIPA"
	cMensR930 += CHR(13)+CHR(10)+CHR(13)+CHR(10)
	cMensR930 += STR0033 //"Senhor Delegado,"
	cMensR930 += CHR(13)+CHR(10)+CHR(13)+CHR(10)
	cMensR930 += STR0034+Alltrim(SM0->M0_NOMECOM)+STR0035+Alltrim(SM0->M0_ENDCOB)+" - " //"A empresa "###", situada à "
	cMensR930 += Alltrim(SM0->M0_CIDCOB)+If(!Empty(SM0->M0_ESTCOB),"-"+SM0->M0_ESTCOB," ")+", "
	cMensR930 += STR0055+Alltrim(SM0->M0_CEPCOB)+STR0036+Alltrim(SM0->M0_TEL) //", Telefone " //"C.E.P. "
	If !Empty(TOE->TOE_DESCRI)
		cMensR930 += STR0037+Alltrim(TOE->TOE_DESCRI) //", com atividade de "
	Endif
	If !Empty(SM0->M0_CNAE)
		cMensR930 += ","+STR0056+SM0->M0_CNAE //" CNAE: "
	Endif
	If SM0->M0_TPINSC == 2 
		cMensR930 += ","+STR0057+Transform(SM0->M0_CGC,"@R 99999999/9999-99") //" CNPJ: "
	Else
		cMensR930 += ","+STR0057+Transform(SM0->M0_CGC,"@R 99.999.99999/99") //" CNPJ: "
	Endif
	cMensR930 += STR0038+nTotalFun+STR0039 //", com "###" colaboradores vem, "
	cMensR930 += STR0040 //"respeitosamente, requerer à Vossa Senhoria o protocolo para arquivamento "
	cMensR930 += STR0041 //"de documentos da Comissão Interna de Prevenção de Acidentes - CIPA, de conformidade "
	cMensR930 += STR0042 //"com o artigo 163 da CLT e a NR5 da Portaria n. 3.214 de 08/06/78 e Portaria n. 08 de 23/02/1999."
	cMensR930 += CHR(13)+CHR(10)+CHR(13)+CHR(10)
	cMensR930 += STR0043 //"Para tanto, anexamos os seguintes documentos:"
	cMensR930 += CHR(13)+CHR(10)
	cMensR930 += STR0044 //"	- Cópia da Ata de Eleição;"
	cMensR930 += CHR(13)+CHR(10)
	cMensR930 += STR0045 //"	- Cópia da Ata de Instalação de Posse;"
	cMensR930 += CHR(13)+CHR(10)
	cMensR930 += STR0046 //"	- Calendário Anual das reuniões ordinárias da CIPA."
	cMensR930 += CHR(13)+CHR(10)+CHR(13)+CHR(10)
	cMensR930 += STR0047 //"Atenciosamente,"
	cMensR930 += CHR(13)+CHR(10)+CHR(13)+CHR(10)
	cMensR930 += STR0048 //"Presidente da empresa"

Endif

Return cMensR930
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDTR930IMP³ Autor ³Denis Hyroshi de Souza ³ Data ³17/10/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de impressao dos dados do email                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDTR930IMP()
Local nInd

PRIVATE oPrint  := TMSPrinter():New( OemToAnsi(titulo))
PRIVATE oFont11 := TFont():New("VERDANA",11,11,,.F.,,,,.F.,.F.)

Lin := 4000
oPrint:SetPortrait() //retrato
oPrint:Setup()

nLinhasMemo := MLCOUNT(cMensR930,90)
For nInd := 1 To nLinhasMemo
	If Lin > 3100
		If nInd <> 1
			oPrint:EndPage()
		Endif
		oPrint:StartPage()
		Lin := 300
		//------------------------------------------------------------------------------
	   // Localização do Logo da Empresa
	   If FindFunction("NGLocLogo")
			oPrint:SayBitMap(Lin-225,200,NGLocLogo(),250,50)
	   EndIf
	   //------------------------------------------------------------------------------
	Endif
	oPrint:Say(lin,200,MemoLine(cMensR930,90,nInd),oFont11)
	Lin += 80
Next

If nLinhasMemo > 0
	oPrint:EndPage()
Endif

oPrint:Preview()

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QtdeFunc ³ Autor ³Denis Hyroshi de Souza ³ Data ³17/10/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Quantidade de funcionarios na empresa                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function QtdeFunc()
Local cQtde := 0
Local nAuto := If(!lSigaMdtPs,Mv_par05,Mv_par07)

#IFNDEF TOP  

	dbSelectArea("SRA")
	dbSetorder(1)
	dbSeek(xFilial("SRA"))
	While !Eof() .and. xFilial("SRA") == SRA->RA_FILIAL
		If Empty(SRA->RA_DEMISSA) .and. SRA->RA_SITFOLH <> "D" .And. If(nAuto == 2,SRA->RA_CATFUNC <> "A",.T.)
			cQtde++
		Endif
		dbSkip()
	End
	
#ELSE

	cALIASSRA := "TRBFUN"

	cQuery := " SELECT COUNT(*) QTDFUN "
	cQuery += " FROM " + RetSQLName("SRA") + " SRA "
	cQuery += " WHERE SRA.D_E_L_E_T_ = ' ' AND SRA.RA_SITFOLH <> 'D' AND"
	cQuery += " SRA.RA_DEMISSA = '        ' AND SRA.RA_FILIAL = '"+xFilial("SRA")+"' "
	If nAuto == 2
		cQuery += "AND SRA.RA_CATFUNC != 'A'" 
	Endif  
	 
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cALIASSRA, .F., .T.)
	
	dbSelectArea(cALIASSRA)
	dbGotop()
	cQtde := (cALIASSRA)->QTDFUN
	
	(cALIASSRA)->( dbCloseArea() )
#ENDIF

Return Alltrim(Str(cQtde,9))
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDT930CLI³ Autor ³Andre Perez Alvarez    ³ Data ³28/11/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza a variavel cCliMdtps                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT930CLI(_nDeCC,_nAteCC)
Private xVarDe  := "Mv_par"
Private xVarAte := "Mv_par"

cCliMdtps := mv_par01+mv_par02

If ValType(_nDeCC) == "N"
	xVarDe := xVarDe + StrZero(_nDeCC,2)
	If ValType(&(xVarDe)) == "C"
		If Substr(&(xVarDe),1,Len(cCliMdtps)) <> cCliMdtps
			&(xVarDe) := Space(Len(&(xVarDe)))
		Endif
	Endif
Endif
If ValType(_nAteCC) == "N"
	xVarAte := xVarAte + StrZero(_nAteCC,2)
	If ValType(&(xVarAte)) == "C"
		If Substr(&(xVarAte),1,Len(cCliMdtps)) <> cCliMdtps
			&(xVarAte) := Replicate("Z",Len(&(xVarAte)))
		Endif
	Endif
Endif

Return .T.
