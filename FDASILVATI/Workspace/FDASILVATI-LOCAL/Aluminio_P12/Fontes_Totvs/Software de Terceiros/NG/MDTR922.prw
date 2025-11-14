#INCLUDE "MDTR922.ch"
#Include "Protheus.ch"
#include "ap5mail.ch"

#DEFINE _nVERSAO 7 //Versao do fonte
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³MDTR922   ³ Autor ³ Denis Hyroshi de Souza ³ Data ³16/10/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³Aviso ao Sindicato sobre Eleições CIPA                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDTR922(cCodMandato,cCliente,cLoja)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena variaveis p/ devolucao (NGRIGHTCLICK) 				  		  	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aArea := GetArea()
lSigaMdtPS := If( SuperGetMv("MV_MDTPS",.F.,"N") == "S", .t. , .f. )

PRIVATE nomeprog := "MDTR922"
PRIVATE titulo   := STR0001 //"Aviso ao Sindicato sobre Eleições CIPA"
PRIVATE cPerg    := "MDT922    "

/* Perguntas:
MDT922    ¦01      ¦Mandato CIPA ?
MDT922    ¦02      ¦E-mail do Sindicato ?
MDT922    ¦03      ¦Nome Presidente Sindicato ?
MDT922    ¦04      ¦Nome do Sindicato ?
MDT922    ¦05      ¦Cidade Sede do Sindicato ?
*/

If lSigaMdtps

	/* Perguntas
			   01      ¦Cliente      
			   02      ¦Loja              
	MDT922    ¦03      ¦Mandato CIPA ?
	MDT922    ¦04      ¦E-mail do Sindicato ?
	MDT922    ¦05      ¦Nome Presidente Sindicato ?
	MDT922    ¦06      ¦Nome do Sindicato ?
	MDT922    ¦07      ¦Cidade Sede do Sindicato ?	
	*/

	cPerg    :=  "MDT922PS  "
	dbSelectArea("SX1")
	dbSetOrder(01)
	If !dbSeek(cPerg)
		MdtCopyX1("MDT922","MDT922PS")
	Endif

    cCliMdtps := ""
   
	dbSelectArea("SX1")
	dbSetOrder(01)	         

	Dbseek(cPerg+"05")
	If AllTrim(SX1->X1_PERGUNT)	== STR0033 //"Cidade Sede do Sindicato ?"
		RecLock("SX1",.F.)
		SX1->X1_ORDEM   := "07"
		SX1->X1_VARIAVL := "mv_ch7"
		SX1->X1_VAR01   := "mv_par07" 
		SX1->X1_VALID   := "NAOVAZIO(mv_par07)"		
		MsUnLock("SX1")
	Endif             
	
	Dbseek(cPerg+"04")
	If AllTrim(SX1->X1_PERGUNT)	== STR0034 //"Nome do Sindicato ?"
		RecLock("SX1",.F.)
		SX1->X1_ORDEM   := "06"
		SX1->X1_VARIAVL := "mv_ch6"
		SX1->X1_VAR01   := "mv_par06"
		SX1->X1_VALID   := "NAOVAZIO(mv_par06)"
		MsUnLock("SX1")
	Endif             	

	Dbseek(cPerg+"03")
	If AllTrim(SX1->X1_PERGUNT)	== STR0035 //"Nome Presidente Sindicato ?"
		RecLock("SX1",.F.)
		SX1->X1_ORDEM   := "05"
		SX1->X1_VARIAVL := "mv_ch5"
		SX1->X1_VAR01   := "mv_par05"
		SX1->X1_VALID   := "NAOVAZIO(mv_par05)"		
		MsUnLock("SX1")
	Endif             	
	
	Dbseek(cPerg+"02")
	If AllTrim(SX1->X1_PERGUNT)	== STR0036 //"E-mail do Sindicato ?"
		RecLock("SX1",.F.)
		SX1->X1_ORDEM   := "04"
		SX1->X1_VARIAVL := "mv_ch4"
		SX1->X1_VAR01   := "mv_par04"
		SX1->X1_VALID   := "NAOVAZIO(mv_par04)"
		MsUnLock("SX1")
	Endif             
	
	Dbseek(cPerg+"01")
	If AllTrim(SX1->X1_PERGUNT)	== STR0037 //"Mandato CIPA ?"
		RecLock("SX1",.F.)
		SX1->X1_ORDEM   := "03"
		SX1->X1_VARIAVL := "mv_ch3"
		SX1->X1_VAR01   := "mv_par03"
		SX1->X1_VALID   := "MDT921MAND()"
		SX1->X1_F3      := "MDTTNN"										
		MsUnLock("SX1")
	Endif             		
		
	If !Dbseek(cPerg+"01")
	   RecLock("SX1",.T.)
	   SX1->X1_GRUPO   := cPerg
	   SX1->X1_ORDEM   := "01"
	   SX1->X1_PERGUNT := STR0031  //"Cliente ?"
	   SX1->X1_PERSPA  := STR0031  
	   SX1->X1_PERENG  := STR0031  	   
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
	   SX1->X1_PERGUNT := STR0032  //"Loja"
	   SX1->X1_PERSPA  := STR0032  
	   SX1->X1_PERENG  := STR0032  	   
	   SX1->X1_VARIAVL := "mv_ch2"
	   SX1->X1_TIPO    := "C"
	   SX1->X1_TAMANHO := If((TAMSX3("A1_LOJA")[1]) < 1,2,(TAMSX3("A1_LOJA")[1]))	
	   SX1->X1_GSC     := "G"
	   SX1->X1_VALID   := "MDT005VL01(2) .AND. MDT930CLI()"
	   SX1->X1_VAR01   := "mv_par02"
	   MsUnLock("SX1")
	Endif

	If dbSeek(cPerg+"03")
		If AllTrim(SX1->X1_VALID) != "MDT921MAND()" .or. Len(AllTrim(SX1->X1_VALID)) != 12
			RecLock("SX1",.F.)
			SX1->X1_VALID := "MDT921MAND()"
			MsUnLock("SX1")
		Endif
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

Else
	dbSelectArea("SX1")
	dbSetOrder(01)
	If ValType(cCodMandato) == "C"
		If dbSeek(cPerg+"01")
			Reclock('SX1',.f.)
			SX1->X1_CNT01 := cCodMandato
			MsUnLock("SX1")
		Endif
	Endif        
Endif

If Pergunte(cPerg,.t.)
	Processa({|lEND| MDTA922IMP()})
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
±±³Fun‡Æo    ³MDTA922IMP³ Autor ³ Denis Hyroshi de Souza ³ Data ³09/10/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³Funcao de impressao                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MDTA922IMP()

Local nOpcao := 0
Local oMemo,oDlg1
Local aArea       := GetArea()
Local lOk         := .F.		// Variavel que verifica se foi conectado OK
Local lAutOk      := .F. 
Local lSendOk     := .F.		// Variavel que verifica se foi enviado OK
Local cMailConta  := AllTrim(GetMV("MV_RELACNT",," "))
Local cMailServer := AllTrim(GetMV("MV_RELSERV",," "))
Local cMailSenha  := AllTrim(GetMV("MV_RELPSW" ,," "))
Local lSmtpAuth   := GetMv("MV_RELAUTH",,.F.)
Local cUserAut    := Alltrim(GetMv("MV_RELAUSR",,cMailConta)) //Usuário para Autenticação no Servidor de Email
Local cSenhAut    := Alltrim(GetMv("MV_RELAPSW",,cMailSenha)) //Senha para Autenticação no Servidor de Email
Local nTimeOut    := GetMv("MV_RELTIME",,120) //Tempo de Espera antes de abortar a Conexão

Private cNome
Private cEmailTo
Private cEmailCC
Private cAssunto
Private cMensagem
Private cAttach
Private lAciTM0
Private cCabecario
Private oMemoCabec
Private oMemoTxt

//Verifica se existe o SMTP Server
If 	Empty(cMailServer)
	Help(" ",1,STR0003,,STR0004+Chr(13)+STR0005,4,5) //"ATENCAO"###"O Servidor de SMTP nao foi configurado."###"Verifique o parametro (MV_RELSERV)."
	RestArea(aArea)
	Return
EndIf

//Verifica se existe a CONTA 
If 	Empty(cMailConta)
	Help(" ",1,STR0003,,STR0006+Chr(13)+STR0007,4,5) //"ATENCAO"###"A Conta do email nao foi configurado."###"Verifique o parametro (MV_RELACNT)."
	RestArea(aArea)
	Return
EndIf 

//Verifica se existe a Senha
If 	Empty(cMailSenha) 
	Help(" ",1,STR0003,,STR0008+Chr(13)+STR0009,4,5) //"ATENCAO"###"A Senha do email nao foi configurado."###"Verifique o parametro (MV_RELPSW)."
	RestArea(aArea)
	Return
EndIf	

If lSigaMdtps

	dbSelectArea("TNN")
	dbSetOrder(1)  //TNN_FILIAL+TNN_CLIENT+TNN_LOJAC+TNN_MANDAT
	dbSeek(xFilial("TNN")+mv_par01+mv_par02+mv_par03)
	
	cNome       := PadR(Mv_par05,60)
	cEmailTo    := PadR(Mv_par04,120)
	cEmailCC    := Space(120)
	cAssunto    := PadR(STR0002,120) //"Comunicação de processo eleitoral"
	MDTR922MSG ( , @cMensagem)
	MDTR922MSG (.T. , @cCabecario)
	cAttach     := " "
	lAciTM0 := .f.
	lReadOnly := .T.
	
	DEFINE MSDIALOG oDlg1 TITLE OemToAnsi(STR0010) FROM 00,00 TO 380,510 PIXEL //"Aviso ao Sindicato sobre o início do processo eleitoral CIPA"
		@ 0.2,1 SAY STR0011 OF oDlg1 //"Presidente"
		@ 0.2,5 MSGET cNome SIZE 130,10 OF oDlg1 Picture "@!" When .f.
		@ 1.3,1 SAY STR0012 OF oDlg1 //"Para"
		@ 1.3,5 MSGET cEmailTo SIZE 210,10 OF oDlg1
		@ 2.4,1 SAY STR0013 OF oDlg1 //"Cópia"
		@ 2.4,5 MSGET cEmailCc SIZE 210,10 OF oDlg1
		@ 3.5,1 SAY STR0014 OF oDlg1 //"Assunto"
		@ 3.5,5 MSGET cAssunto SIZE 210,10 OF oDlg1
		
		@ 3.5,1 SAY STR0042 OF oDlg1 //"Cabeçalho"
		@ 5.1,1 GET oMemoCabec VAR cCabecario MEMO SIZE 210,40 OF oDlg1
		oMemoCabec:lReadOnly := .T.
		@ 3.5,1 SAY STR0043 OF oDlg1 //"Texto"
		@ 5.1,1 GET oMemoTxt VAR cCabecario MEMO SIZE 210,64 OF oDlg1 
	
		@ 80,8  BUTTON STR0038 OF oDlg1 SIZE 30,14 PIXEL ACTION (If(!fValCpo922(),nOpcao:=0,(nOpcao := 1,oDlg1:End()))) //"&Enviar"
		@ 80,48 BUTTON STR0039 OF oDlg1 SIZE 30,14 PIXEL ACTION (MDTR922IMP()) //"&Imprimir"
		@ 80,88 BUTTON STR0040 OF oDlg1 SIZE 30,14 PIXEL ACTION (nOpcao := 0,oDlg1:End()) //"&Cancelar"
	
	ACTIVATE MSDIALOG oDlg1 CENTERED
	
	If nOpcao != 1
		Return
	Endif
	
	// Envia e-mail com os dados necessarios
	If !Empty(cMailServer) .And. !Empty(cMailConta) .And. !Empty(cMailSenha)
		CONNECT SMTP SERVER cMailServer ACCOUNT cMailConta PASSWORD cMailSenha TIMEOUT nTimeOut RESULT lOk
		If !lAutOk 
			If lSmtpAuth
				lAutOk := MailAuth(cUserAut,cSenhAut)
				If !lAutOk
					Aviso(OemToAnsi(STR0003),OemToAnsi(STR0015),{"Ok"}) //"Atencao"###"Falha na Autenticação do Usuário no Provedor de E-mail"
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
						SUBJECT Trim(cAssunto);
						BODY cCabecario + cMensagem;  
						RESULT lSendOk 
			If !lSendOk
				Help(" ",1,STR0003,,STR0016,4,5) //"ATENCAO"###"Erro no envio de Email"
			Else
				Aviso(OemToAnsi(STR0003),OemToAnsi(STR0017),{"Ok"}) //"Atencao"###"Email enviado com sucesso"
			EndIf
		Else
			Help(" ",1,STR0003,,STR0018,4,5) //"ATENCAO"###"Erro na conexao com o SMTP Server"
		EndIf
		DISCONNECT SMTP SERVER
	EndIf 

Else

	dbSelectArea("TNN")
	dbSetOrder(1)
	dbSeek(xFilial("TNN")+mv_par01)

	cNome       := PadR(Mv_par03,60)
	cEmailTo    := PadR(Mv_par02,120)
	cEmailCC    := Space(120)
	cAssunto    := PadR(STR0002,120) //"Comunicação de processo eleitoral" 
	MDTR922MSG( , @cMensagem )
	MDTR922MSG( .T. , @cCabecario )
	cAttach     := " "
	lAciTM0 := .f.
	lReadOnly:= .T.
	
	DEFINE MSDIALOG oDlg1 TITLE OemToAnsi(STR0010) FROM 00,00 TO 380,510 PIXEL //"Aviso ao Sindicato sobre o início do processo eleitoral CIPA"
		@ 0.2,1 SAY STR0011 OF oDlg1 //"Presidente"
		@ 0.2,5 MSGET cNome SIZE 130,10 OF oDlg1 Picture "@!" When .f.
		@ 1.3,1 SAY STR0012 OF oDlg1 //"Para"
		@ 1.3,5 MSGET cEmailTo SIZE 210,10 OF oDlg1
		@ 2.4,1 SAY STR0013 OF oDlg1 //"Cópia"
		@ 2.4,5 MSGET cEmailCc SIZE 210,10 OF oDlg1
		@ 3.5,1 SAY STR0014 OF oDlg1 //"Assunto"
		@ 3.5,5 MSGET cAssunto SIZE 210,10 OF oDlg1 Valid MDTR922MSG( .T. , @cCabecario )
		//
		@ 4.8,1 SAY STR0042 OF oDlg1 //"Cabeçario"
		@ 4.8,5 GET oMemoCabec VAR cCabecario MEMO SIZE 210,40 OF oDlg1
		oMemoCabec:lReadOnly := .T. 
		@ 8.2,1 SAY STR0043 OF oDlg1 //"Texto"
		@ 8.2,5 GET oMemoTxt VAR cMensagem MEMO SIZE 210,62 OF oDlg1   
		
		@ 173,138  BUTTON STR0038   OF oDlg1 SIZE 30,14 PIXEL ACTION (If(!fValCpo922(),nOpcao:=0,(nOpcao := 1,oDlg1:End()))) //"&Enviar"
		@ 173,178 BUTTON STR0039 OF oDlg1 SIZE 30,14 PIXEL ACTION (MDTR922IMP()) //"&Imprimir"
		@ 173,218 BUTTON STR0040 OF oDlg1 SIZE 30,14 PIXEL ACTION (nOpcao := 0,oDlg1:End()) //"&Cancelar"
	  
	ACTIVATE MSDIALOG oDlg1 CENTERED  
	
	If nOpcao != 1  
		Return  
	Endif
	
	// Envia e-mail com os dados necessarios
	If !Empty(cMailServer) .And. !Empty(cMailConta) .And. !Empty(cMailSenha)
		CONNECT SMTP SERVER cMailServer ACCOUNT cMailConta PASSWORD cMailSenha TIMEOUT nTimeOut RESULT lOk
		If !lAutOk 
			If lSmtpAuth
				lAutOk := MailAuth(cUserAut,cSenhAut)
				If !lAutOk
					Aviso(OemToAnsi(STR0003),OemToAnsi(STR0015),{"Ok"}) //"Atencao"###"Falha na Autenticação do Usuário no Provedor de E-mail"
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
						SUBJECT Trim(cAssunto);
						BODY cCabecario + cMensagem;  
						RESULT lSendOk 
			If !lSendOk
				Help(" ",1,STR0003,,STR0016,4,5) //"ATENCAO"###"Erro no envio de Email"
			Else
				Aviso(OemToAnsi(STR0003),OemToAnsi(STR0017),{"Ok"}) //"Atencao"###"Email enviado com sucesso"
			EndIf
		Else
			Help(" ",1,STR0003,,STR0018,4,5) //"ATENCAO"###"Erro na conexao com o SMTP Server"
		EndIf
		DISCONNECT SMTP SERVER 
	EndIf 
	
Endif	                  

RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fValCpo922³ Autor ³Denis Hyroshi de Souza ³ Data ³12/08/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao todos os campos obrigatorios                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function fValCpo922()
If 	Empty(cEmailTo)
	Aviso(OemToAnsi(STR0019),OemToAnsi(STR0020),{"Ok"}) //"Atenção"###"Não foi informado o email do destinatário."
	Return .f.
EndIf
If 	Empty(cAssunto)
	If !MsgYesNo(STR0021,OemToAnsi(STR0019)) //"Não foi informado o assunto. Deseja enviá-lo agora?"###"Atenção"
		Return .f.
	Endif
EndIf

Return .t.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDTR922MSG³ Autor ³Denis Hyroshi de Souza ³ Data ³17/10/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta mensagem de envio ao sindicato                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDTR922MSG( lCabec , cMsgRet ) 
Local cMsgDiaEl,cMensagem

Default lCabec := .F.

cMsgDiaEl := " "

If lSigaMdtps

	dbSelectArea("SA1")
	dbSetOrder(1)
	dbSeek(xFilial("SA1")+cCliMdtps)
	
	If lCabec
		cMensagem := Alltrim(SA1->A1_MUN)
		cMensagem += ", "+Strzero(Day(dDataBase),2)+STR0041 //" de "
		cMensagem += UPPER(MesExtenso(dDataBase))+STR0041 //" de "
		cMensagem += Strzero(Year(dDataBase),4)
		cMensagem += CHR(13)+CHR(10)+CHR(13)+CHR(10)
		
		cMensagem += STR0022 + CHR(13)+CHR(10) + Mv_par05 + CHR(13)+CHR(10) //"Ao(À) Exmo.(a) Sr.(a)"
		cMensagem += Mv_par06 + CHR(13)+CHR(10)
		cMensagem += Mv_par07 + CHR(13)+CHR(10)+CHR(13)+CHR(10)
		cMensagem += STR0023+cAssunto //"Assunto: "
		cMensagem += CHR(13)+CHR(10)+CHR(13)+CHR(10)+CHR(13)+CHR(10) 
	Else
		If !Empty(TNN->TNN_ELEICA)
			cMsgDiaEl := Strzero(Day(TNN->TNN_ELEICA),2)+STR0041 //" de "
			cMsgDiaEl += UPPER(MesExtenso(TNN->TNN_ELEICA))+STR0041 //" de "
			cMsgDiaEl += Strzero(Year(TNN->TNN_ELEICA),4)
		Endif
		cMensagem := STR0024+CHR(13)+CHR(10)+CHR(13)+CHR(10) //"Senhor(a) Presidente,"
		cMensagem += STR0025+cMsgDiaEl //"Comunicamos a este Sindicato, que será realizada no dia "
		cMensagem += STR0026 //", a eleição dos representantes dos empregados na Comissão Interna de "
		cMensagem += STR0027+Alltrim(SA1->A1_NOME) //"Prevenção de Acidentes - CIPA, da empresa "
		cMensagem += STR0028+Alltrim(SA1->A1_END)+" - " //" no endereço "
		cMensagem += Alltrim(SA1->A1_MUN)+"-"+SA1->A1_EST+"."
		cMensagem += CHR(13)+CHR(10)+CHR(13)+CHR(10)
		cMensagem += STR0029 //"Atenciosamente,"
		cMensagem += CHR(13)+CHR(10)+CHR(13)+CHR(10)+CHR(13)+CHR(10)
		cMensagem += STR0030 //"Responsável pela Empresa"
	EndIf
Else  
	If lCabec
		cMensagem := Alltrim(SM0->M0_CIDCOB)
		cMensagem += ", "+Strzero(Day(dDataBase),2)+STR0041 //" de "
		cMensagem += UPPER(MesExtenso(dDataBase))+STR0041 //" de "
		cMensagem += Strzero(Year(dDataBase),4)
		cMensagem += CHR(13)+CHR(10)+CHR(13)+CHR(10)
		
		cMensagem += STR0022 + CHR(13)+CHR(10) + Mv_par03 + CHR(13)+CHR(10) //"Ao(À) Exmo.(a) Sr.(a)"
		cMensagem += Mv_par04 + CHR(13)+CHR(10)
		cMensagem += Mv_par05 + CHR(13)+CHR(10)+CHR(13)+CHR(10) 
		cMensagem += STR0023+cAssunto //"Assunto: "
		cMensagem += CHR(13)+CHR(10)+CHR(13)+CHR(10)+CHR(13)+CHR(10)
	Else
		If !Empty(TNN->TNN_ELEICA)
			cMsgDiaEl := Strzero(Day(TNN->TNN_ELEICA),2)+STR0041 //" de "
			cMsgDiaEl += UPPER(MesExtenso(TNN->TNN_ELEICA))+STR0041 //" de "
			cMsgDiaEl += Strzero(Year(TNN->TNN_ELEICA),4)
		Endif
		cMensagem := STR0024+CHR(13)+CHR(10)+CHR(13)+CHR(10) //"Senhor(a) Presidente,"
		cMensagem += STR0025+cMsgDiaEl //"Comunicamos a este Sindicato, que será realizada no dia "
		cMensagem += STR0026 //", a eleição dos representantes dos empregados na Comissão Interna de "
		cMensagem += STR0027+Alltrim(SM0->M0_NOMECOM) //"Prevenção de Acidentes - CIPA, da empresa "
		cMensagem += STR0028+Alltrim(SM0->M0_ENDCOB)+" - " //" no endereço "
		cMensagem += Alltrim(SM0->M0_CIDCOB)+If(!Empty(SM0->M0_ESTCOB),"-"+SM0->M0_ESTCOB," ")+"."
		cMensagem += CHR(13)+CHR(10)+CHR(13)+CHR(10)
		cMensagem += STR0029 //"Atenciosamente,"
		cMensagem += CHR(13)+CHR(10)+CHR(13)+CHR(10)+CHR(13)+CHR(10)
		cMensagem += STR0030 //"Responsável pela Empresa"
	EndIf

Endif

cMsgRet := cMensagem

If Type( "oMemoCabec" ) == "O"
	oMemoCabec:Refresh()
EndIf

Return .T.

 /*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDTR922IMP³ Autor ³Denis Hyroshi de Souza ³ Data ³17/10/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de impressao dos dados do email                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDTR922IMP()
Local nInd

PRIVATE oPrint  := TMSPrinter():New( OemToAnsi(titulo))
PRIVATE oFont11 := TFont():New("VERDANA",11,11,,.F.,,,,.F.,.F.)

If ExistBlock("MDTA111R")
	//Verifica se a rotina de eventos foi chamada
	aParam := {}
	aAdd(aParam, {"4"})//Tipo do Evento
	If lSigaMdtPS
		aAdd(aParam, {mv_par01})
		aAdd(aParam, {mv_par02})
		aAdd(aParam, {mv_par03})
	Else
		aAdd(aParam, {mv_par01})
	Endif
	lRet := ExecBlock("MDTA111R",.F.,.F.,aParam)
	If Type("lRet") <> "L"
		lRet := .F.
	Endif
	If lRet
		Return .T.
	Endif
Endif

Lin := 4000
oPrint:SetPortrait() //retrato
oPrint:Setup()

nLinhasMemo := MLCOUNT(cCabecario + cMensagem,90)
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
	oPrint:Say(lin,200,MemoLine(cCabecario+cMensagem,90,nInd),oFont11)
	Lin += 80
Next

If nLinhasMemo > 0
	oPrint:EndPage()
Endif

oPrint:Preview()

Return
