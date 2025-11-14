#INCLUDE "FIVEWIN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "AP5MAIL.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "TBICODE.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "KEXA551.CH"

#DEFINE MSG_FILE 1
#DEFINE MSG_TYPE 2

Static _oServWF

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXA551   ºAutor  ³Marcelo L. Hruschka º Data ³  04/06/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcoes genericas de email, de acordo com o ap5mail.ch e    º±±
±±º          ³funcao de validacao da conta e digitacao da senha           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³KRMS 5.08, 6.09 e 7.10                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³KAccount  ³ Autor ³ Marcelo L. Hruschka   ³ Data ³ 06/04/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Rotina para a digitacao/validacao da conta e senha          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³KRMS 5.08, 6.09 e 7.10                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KAccount(_cAccount,_cPassword,_cServer)

Local _cContaMail := _cAccount  + Space(50)
Local _cSenha     := _cPassword + Space(50)
Local _nOpcao     := 0
Local _lCheck     := .F.
Local _lRet       := .T.
Local _oDlgCont
Local _oContaMail
Local _oSenha
Local _oCheck

If Empty(_cContaMail) .OR. Empty(_cSenha)
	
	DEFINE MSDIALOG _oDlgCont FROM  23,181 TO 185,486 TITLE OemToAnsi(STR0001) PIXEL	//"Dados da Conta de Email"
	
	@ 08,04 TO 65,149 LABEL "" OF _oDlgCont PIXEL
	
	@ 12,06 SAY OemToAnsi(STR0019 + _cServer) OF _oDlgCont PIXEL COLOR CLR_BLUE	//"Servidor: "
	
	@ 27,06 SAY OemToAnsi(STR0002) SIZE  70,7 OF _oDlgCont PIXEL COLOR CLR_BLUE		//"Conta"
	@ 27,54 MSGET _oContaMail VAR _cContaMail Picture "@x" SIZE 70,8 OF _oDlgCont PIXEL
	
	@ 42,06 SAY OemToAnsi(STR0003) SIZE  70,7 OF _oDlgCont PIXEL COLOR CLR_BLUE	//"Senha"
	@ 42,54 MSGET _oSenha VAR _cSenha PASSWORD SIZE 70,8 OF _oDlgCont PIXEL
	
	@ 57,06 CHECKBOX _oCheck VAR _lCheck PROMPT OemToAnsi(STR0004) SIZE  100,7 OF _oDlgCont PIXEL COLOR CLR_BLUE //"Salvar senha para proximos acessos"
	
	DEFINE SBUTTON FROM 67 ,85  TYPE 1 PIXEL ACTION (_nOpcao:= 1, _oDlgCont:End()) ENABLE OF _oDlgCont
	DEFINE SBUTTON FROM 67 ,120 TYPE 2 PIXEL ACTION (_nOpcao:= 2, _oDlgCont:End()) ENABLE OF _oDlgCont
	
	ACTIVATE MSDIALOG _oDlgCont CENTER
	
	If (_nOpcao ==1)
		_cAccount := ALLTRIM(_cContaMail)
		_cPassword:= ALLTRIM(_cSenha)
	Else
		_lRet:= .F.
	EndIf
	
	If _lCheck
		PutMv("MV_KMPSW",_cPassword)
		PutMv("MV_KMACNT",_cContaMail)
	Endif
	
EndIf

Return(_lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³KSendMail ³ Autor ³ Marcelo Luis Hruschka ³ Data ³ 04/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina para o envio de emails                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PPA Shop On Line 7.10                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista    ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Danilo Calil³31.01.06³092015³Devido alguns provedores realizarem a     ³±±
±±³            ³        ³      ³autenticacao com o e-mail inteiro (ex.    ³±±
±±³            ³        ³      ³krms@microsiga.com.br) e nao somente a    ³±±
±±³            ³        ³      ³conta (ex. krms), entao primeiro tenta    ³±±
±±³            ³        ³      ³a autenticacao com a segunda opcao, caso  ³±±
±±³            ³        ³      ³retorne .F., tenta com a primeira opcao   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KSendMail(_cAccount,_cPassWord,_cServer,_cFrom,_cEmail,_cAssunto,_cMensagem,_aAttach,_cEmailCc,_cEmailBcc,_lJob)

Local _cServ2    := "smtp.microsiga.com.br" //GetNewPar("MV_SERVER","")
Local _cAcc2     := "krms@microsiga.com.br" //GetNewPar("MV_KMACNT","")
Local _cPass2    := "krms" //GetNewPar("MV_KMPSW","")
Local _cError    := ""
Local _cEmailNew := ""
Local _cConta    := ""
Local _nTent     := GetNewPar("MV_KMTDIAL",5)
Local _lResult   := .F.
Local _lOk       := .T.
Local _lAutenti  := SuperGetMV("MV_RELAUTH",,.F.)
Local _lMsg      := .T.

If _lJob <> NIL
	If _lJob
		_lMsg := .F.
	Endif
Endif

While _nTent > 0

	// Conecta ao Servidor SMTP
	KConOut(STR0005 + _cServer )	//"* Conectando com o servidor SMTP: "

	CONNECT SMTP SERVER _cServer ACCOUNT _cAccount PASSWORD _cPassWord RESULT _lResult
	
	If !_lResult
		Get Mail Error _cError
		If _lMSg
			Aviso(OemToAnsi(STR0006),OemToAnsi(STR0007) + _cServer + CHR(13)+CHR(13) + _cError,{"OK"})
			//"Erro na conexao" ### "Problemas com o servidor "
		Else
			KConOut(STR0028+_cError) // "--> Erro : "
		EndIf
		Disconnect Smtp Server
		_nTent --
		Loop
	Else
		Exit
	EndIf
End	

If !_lResult
	//KConOut(STR0020)	//"* Conectando com o servidor SMTP: smtp2.microsiga.com.br"
	KConOut(STR0005 + _cServ2)	//"* Conectando com o servidor SMTP: "
	
	CONNECT SMTP SERVER _cServ2 ACCOUNT _cAcc2 PASSWORD _cPass2 RESULT _lResult
	
	If !_lResult
		If _lMsg
			AVISO(OemtoAnsi(STR0006),OemtoAnsi(STR0007) + _cServer + Chr(13) + Chr(13) + _cError,{"OK"})
			//"Erro na conexao" ### "Problemas com o servidor "
		Else
			KConOut(STR0008 + _cError)	//"Erro (1): "
		Endif		
	
	    Disconnect Smtp Server
	    Return (_lResult)                                      
	EndIf
	
	// Se aprovado, a conexao com o servidor da Microsiga necessita de autenticacao
	_lAutenti := .T.
EndIf

// Envia o email
KConOut(STR0021 + _cEmail)	//"* Enviando email para "

//Verifica se e necessaria a autenticacao
If _lAutenti
	_cConta := IIF(AT("@",_cFrom)>0,SubStr(_cFrom,1,AT("@",_cFrom)-1),_cFrom)
    _lOk := MailAuth(_cConta,_cPassWord)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso nao autentique na primeira vez     ³
	//³tentar realizar a autenticacao com o    ³
	//³e-mail inteiro (ex. teste@microsiga.com)³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If !_lOk
		_cConta := _cFrom
    	_lOk := MailAuth(_cConta,_cPassWord)	
	EndIf
	
EndIf	

//Se nao foi possivel autenticar exibe mensagem
If !_lOk
	If _lMsg
		AVISO(OemtoAnsi(STR0009),OemtoAnsi(STR0024) + Chr(13) + Chr(13) + _cError,{"OK"})
		//"Envio de email" ### "Não foi possivel executar a Autenticação. Verifique os parametros ou o seu provedor."
	Else
		KConOut(STR0025)
		//"--> Nao foi possivel executar a Autenticacao. Verifique os parametro ou o seu provedor"		
	EndIf	
	_lResult	:= .F.
EndIf

If _lOk
 
	SEND MAIL FROM _cFrom ;
	TO _cEmail ;
	CC _cEmailCc ;
	BCC _cEmailBcc ;
	SUBJECT _cAssunto ;
	BODY _cMensagem ;
	ATTACHMENT _aAttach ;
	RESULT _lResult
	
	If !_lResult
	
		MailSend ( _cFrom, _cEmail, _cEmailCc, _cEmailBcc,;
	   			   _cAssunto, _cMensagem, _aAttach, _lResult )
	 
	EndIf
	
	// Se apresentou erro ao enviar email, exibe-o
	If !_lResult
	
		GET MAIL ERROR _cError	
		If _lMsg
			AVISO(OemtoAnsi(STR0009),OemtoAnsi(_cError) + Chr(13) + ;
				OemToAnsi(STR0026)+ Chr(13) + _cError,{"OK"})
			//"Envio de email" ### "Problemas no envio de email:"
		Else
			KConOut(STR0028+_cError)	//"--> Erro : "
		Endif
	EndIf
EndIf

// Desconecta o servidor SMTP
DISCONNECT SMTP SERVER

Return(_lResult)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³KCountMail³ Autor ³ Marcelo L. Hruschka   ³ Data ³ 06/04/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Retorna total de email na caixa de entrada                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³KRMS 5.08, 6.09 e 7.10                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KCountMail(_cAccount,_cPassWord,_cServer)
Local _cError    := ""
Local _lResult   := .F.
Local _lMsg      := If("U"$TYPE("_lJob"),.T.,_lJob)
Local _nMsgCount := 0     

If fConectado(@_oServWF, 60,_cServer, _cAccount,_cPassWord)
	_nMsgCount := 0
	_oServWF:GetNumMsgs(@_nMsgCount)
    _oServWF:PopDisconnect()
Else
	If _lMsg
		AVISO(OemtoAnsi(STR0006),OemtoAnsi(STR0007) + _cServer + Chr(13) + Chr(13) + _cError,{"OK"})
		//"Erro na conexao" ### "Problemas com o servidor "
	Else
		KConOut("POP:: "+OemToAnsi(STR0006)+"/"+OemToAnsi(STR0007)+"=>"+_cError)
	EndIf
	_nMsgCount := -1
EndIf

Return(_nMsgCount)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³KReadMail  ³ Autor ³ Marcelo L. Hruschka  ³ Data ³ 06/04/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Efetua a leitura dos emails                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Array com conteudo das mensagens							  ³±±
±±³       	 ³ 1. Quantidade de mensagens na caixa de entrada             ³±±
±±³       	 ³ 2. Conta de origem dos emails                              ³±±
±±³       	 ³ 3. Conta de destino dos emails                             ³±±
±±³       	 ³ 4. Conta a outros destinatarios para copia das mensagens   ³±±
±±³       	 ³ 5. Conta a outros destin. para copia oculta das mensagens  ³±±
±±³       	 ³ 6. Titulo da mensagem                                      ³±±
±±³       	 ³ 7. Local para gravacao de dados referentes ao corpo da msg ³±±
±±³       	 ³ 8. Array referente aos arquivos anexados                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso    	 ³ Generico     											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Nome da conta de email origem  					  ³±±
±±³          ³ ExpC2 - Senha                     						  ³±±
±±³          ³ ExpC3 - Nome do servidor POP                     		  ³±±
±±³          ³ ExpN1 - Total de mensagens da caixa de entrada   		  ³±±
±±³          ³ ExpL1 - Determina se grava ou apaga arquivo anexado		  ³±±
±±³          ³ ExpL2 - Determina se apaga mensagem do servidor    		  ³±±
±±³          ³ ExpC4 - Caminho para gravacao do arquivo anexo     		  ³±±
±±³          ³ ExpN52- Determina os procedimenrtos para o servido de      ³±±
±±³          ³         emails                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fabio Fonga-³19.07.05³082895³Email recebidos pela conta do cliente com ³±±
±±³ro          ³        ³      ³provedor UOL estao com o nome do arquivo  ³±±
±±³            ³        ³      ³com caracteres: "=?iso-8859-1?, impedindo ³±±
±±³            ³        ³      ³que o mesmo seja gravado na pasta \Receber³±±
±±³            ³        ³      ³e nao efetua o processamento. Criada a    ³±±
±±³            ³        ³      ³função KISONAME para correcao.            ³±±
±±³            ³        ³      ³O procedimento portanto será orientar aos ³±±
±±³            ³        ³      ³clientes não utilizarem provedor UOL,     ³±±                                                                             
±±³            ³        ³      ³e caso contrário, não utilizarem o Geren- ³±±
±±³            ³        ³      ³ciador de Mensagens com provedores POP3   ³±±
±±³            ³        ³      ³para o UOL.                               ³±±
±±³            ³        ³      ³O provedor UOL não aceita o comando de    ³±±  
±±³            ³        ³      ³manter as mensagens no servidor.          ³±±  
±±³            ³        ³      ³Ao efetuar o processo de leitura das mensa³±±  
±±³            ³        ³      ³gens, o próprio servidor exclui as mesmas.³±±  
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KReadMail(_cAccount,_cPassWord,_cServer,_nMsgNumber,_lAttach,_lDelete,_cPath,_cSubFilter,_nOpcServer)
Local _aEmail     := {}
Local _aMsgNumber := {}
Local _aFiles     := {}                                  
Local _aAttach    := {}

Local _cAttach    := ""
Local _cDiretorio := Alltrim(GetSrvProfString("RootPath","\"))
Local _cError     := ""
Local _cFrom      := ""
Local _cTo        := ""
Local _cCC        := "" 
Local _cBCC       := ""
Local _cSubject   := "" 
Local _cBody      := ""
Local _cMsgID     := ""   
Local _cMsg       := ""

Local _lMsg       := IF("U"$TYPE("_lJob"),.T.,_lJob)
Local _lMsgFound  := .T.
Local _lResult    := .F.
Local _lError     := .F.

Local _nAttach    := 0
Local _nInd       := 0 
Local _nCont      := 0
Local _nMsg       := 0

Local _oMsg         
Local _xCommand   := ""            
Local _xAux       := ""                                       

// Ajustar a variavel referente ao RootPath
_cDiretorio += If(Right(_cDiretorio,1)<>"\","\","")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variavel definida para filtrar titulos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_cSubFilter  := If(_cSubFilter == Nil , ""	, _cSubFilter)
_lDisConnect := If(_nOpcServer == Nil , .T.	, .F.)
_nOpcServer  := If(_nOpcServer == Nil , 1	, _nOpcServer)

// Contagem do numero de mensagens disponiveis
If _nOpcServer <> 1
	_nMsgCount := 0
	_oServWF:GetNumMsgs(@_nMsgCount)
	_nOpcServer := If(_nMsgCount<1,1,_nOpcServer)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Conecta ao servidor POP³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _nOpcServer == 1
	If  !fConectado(@_oServWF, 60,_cServer, _cAccount,_cPassWord)
		_lError := .T.
	EndIf		
	
	If _lError 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso foi encontrado erro na conexao, devolve a ³
		//³matriz _aEmail vazia                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		If !_lMsg
		   AVISO(OemtoAnsi(STR0006),oemtoAnsi(STR0007) + _cServer + Chr(13) + Chr(13) + _cError,{"OK"})	
		   //"Erro na conexao" ### "Problemas com o servidor "
		Else
		   KConOut("POP:: "+OemToAnsi(STR0006)+"/"+OemToAnsi(STR0007)+"=>"+_cError)
		EndIf
				
		Return(_aEmail)
	EndIf
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Elimina mensagem do servidor³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _lDelete             
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³No gerenciador de mensagens, utilizaremos o conceito   ³
	//³de Message-ID, para ter certeza que estamos trabalhando³
	//³com a menssagem correta. Neste caso os parametros serao³
	//³em formato <Char>                                      ³
	//³                                                       ³
	//³As demais rotinas irao processar todas as mensagens sem³
	//³permitir escolha do usuario. Neste caso os parametros  ³
	//³serao em formato <Number>                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_aMsgNumber := _nMsgNumber
	
	If ValType(_aMsgNumber) == "N" 
		_nMsg := _aMsgNumber
		_aMsgNumber := {}
		AADD(_aMsgNumber,_nMsg)
	Endif
	
	If ValType(_aMsgNumber[1]) == "N" 
		For _nInd := 1 to Len(_aMsgNumber)
			_nMsg := _aMsgNumber[_nInd]
			_oServWF:DeleteMsg(_nMsg)
		Next _nInd
	EndIf
	
	If ValType(_aMsgNumber) == "C" 
		_cMsg       := _aMsgNumber
		_aMsgNumber := {}
		AADD(_aMsgNumber,_cMsg)
	EndIf
	
	If ValType(_aMsgNumber[1]) == "C"
	    _nMsg := 0
		_oMsg := TMailMessage():New()
		_oServWF:GetNumMsgs(@_nMsg)
		   
		For _nInd := 1 TO _nMsg
			_oMsg:Clear()
			_oMsg:Receive(_oServWF:oMail,_nInd)
			_cMsgID := _oMsg:GetCustomHeader("Message-Id:")
			
			If ASCAN(_aMsgNumber,{|x| alltrim(x) == alltrim(LEFT(_cMsgID,250)) }) > 0
				_oServWF:DeleteMsg(_nInd)
			EndIf  
		Next _nInd
	EndIf

	For _nInd := 1 to Len(_aFiles)
		If File(_aFiles[_nInd,1])
			Ferase(_aFiles[_nInd,1])
		Endif
	Next                       
Else

	// Usando o conceito de Message ID
	If ValType(_nMsgNumber) == "C"
		_nMsg      := 0  
		_oMsg      := TMailMessage():New()
		_lMsgFound := .F.
		_oServWF:GetNumMsgs(@_nMsg)
			   
		For _nInd := 1 TO _nMsg
			_oMsg:Clear()
			_oMsg:Receive(_oServWF:oMail,_nInd)
			_cMsgID := _oMsg:GetCustomHeader("Message-Id:")
			       
			If ALLTRIM(_nMsgNumber) == ALLTRIM(LEFT(_cMsgID,250))
				_nMsgNumber := _nInd
			    _lMsgFound  := .T.
			    Exit
			EndIf  
		Next _nInd
	Else
		_oMsg := TMailMessage():New()
		_oMsg:Clear()
		_oMsg:Receive( _oServWF:oMail, _nMsgNumber)
	EndIf
	
	If !_lMsgFound
		If !_lMsg
			AVISO(OemtoAnsi(STR0012),OemtoAnsi(STR0014) + AllTrim(Str(_nMsgNumber)),{"OK"}) //"Recebimento de email" ### "Erro ao ler a mensagem:"
		Else 
			KConOut("POP:: "+OemToAnsi(STR0012)+"/"+OemToAnsi(STR0014))
		EndIf	  
		
		If _nOpcServer == 3 .OR. _lDisconnect
		   _oServWF:POPDisconnect()
		EndIf
		Return(_aEmail)
	EndIf
		
	_cSubject := Alltrim(_oMsg:cSubject)
	_cBody    := _oMsg:cBody
	_cFrom    := _oMsg:cFrom
	_cTo      := _oMsg:cTo
	_cCC      := _oMsg:cCC
	_cBCC     := _oMsg:cBCC
	_cMsgID   := _oMsg:GetCustomHeader("Message-Id:")
         
    // testo o subject para avaliar a necessidade de baixar o anexo  - mauricio 11/11/04
    If !Empty(_cSubFilter)
   		If !(_cSubFilter$_cSubject) .OR. !_lMsgFound
			If _nOpcServer == 3 .OR. _lDisconnect
   				_oServWF:POPDisconnect() 
			EndIf
		    Return(_aEmail)    		
		Endif
	Endif            

	For _nInd    := 1 to _oMsg:GetAttachCount()
	    _aAttach := _oMsg:GetAttachInfo(_nInd)

		If !Empty(_aAttach[MSG_FILE])
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³E escolhido baixar a mensagen _nInd-1, porque percebemos ³
			//³que ao passar o parâmetro correto, o sistema nao esta    ³
			//³baixando corretamente o arquivo.                         ³
			//³                                                         ³
			//³Pelo que foi constatado, o primeiro arquivo retornado é o³
			//³corpo da Mensagem, porém o método SaveAttach, ele        ³
			//³considera somente os arquivos em anexo.                  ³
			//³                                                         ³
			//³Exemplo:                                                 ³
			//³--------                                                 ³
			//³                                                         ³
			//³Mensagem com 2 arquivos anexados: KODAKPA1.DBF e         ³
			//³KODAKPA2.DBF. O método GetAttachCount() e o              ³
			//³método GetAttachInfo() informaram 3 anexos, contudo o    ³
			//³método SaveAttach() considera apenas 2 anexos.           ³
			//³                                                         ³
			//³Aguardar quando o pessoal da tecnologia ajustar isto.    ³
			//³Provavelmente quem ler esta observacao estara corrigindo ³
			//³exatamente este detalhe.                                 ³
			//³                                                         ³
			//³17/03/2005 - Fabio Fongaro                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
			
			_oMsg:SaveAttach(_nInd-1,_cDiretorio+KISONAME(_aAttach[MSG_FILE]))
			
			AADD(_aFiles,{"\"+_aAttach[MSG_FILE],_aAttach[MSG_TYPE]})
		EndIf	
	Next
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Processa o corpo da mensagem, arquivo att.dat, grava na pasta temporaria email ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_cBody := ""
	_cSave := ""

	For _nInd := 1 to Len(_aFiles)
		If AT("ATT",Upper(_aFiles[_nInd,MSG_FILE])) > 0 .AND. AT(".DAT",Upper(_aFiles[_nInd,MG_FILE])) > 0 .AND. EMPTY(_cBody)
				
			Montadir("\EMAIL\")
				
			_cAuxi := "0001"
			_cBody := "BODY" + _cAuxi + ".DAT"
			_cSave := "\EMAIL\" + _cBody
				
			While File(_cSave)
				_cAuxi := Soma1(_cAuxi)
				_cBody := "BODY" + _cAuxi + ".DAT"
				_cSave := "\EMAIL\" + _cBody
			End
				
			__CopyFile(_aFiles[_nInd,MSG_FILE],_cSave)
			Ferase(_aFiles[_nInd,MSG_FILE])
		Endif
	Next
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava Array com o conteudo das mensagens³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AADD(_aEmail,{_nMsgNumber,_cFrom,_cTo,_cCC,_cBCC,_cSubject,_cSave,_aFiles,LEN(_aFiles),_cMsgID})
		
	If !_lAttach
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Apaga arquivos baixados ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For _nInd := 1 to Len(_aFiles)
			If File(_aFiles[_nInd,MSG_FILE])
				Ferase(_aFiles[_nInd,MSG_FILE])
			Endif
		Next        
	Else
		If !Empty(_cPath)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Move arquivos baixados para o caminho informado na variavel cPath ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For _nInd := 1 to Len(_aFiles)					
				If File(_aFiles[_nInd,MSG_FILE])
				
					_cPath := Alltrim(_cPath)
					_cPath := If(Right(_cPath,1)="\",Left(_cPath,LEN(_cPath)-1),_cPath)
					_cSave := _cPath + _aFiles[_nInd,MSG_FILE]
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³E possivel que o usuario faca a exportacao dos arquivos³
					//³mais de uma vez no mesmo dia. Deste modo, os arquivos  ³
					//³exportados terao o mesmo nome e poderao se sobrepor    ³
					//³                                                       ³
					//³Para evitar este problema, assim que baixa a mensagem, ³
					//³a mesma sera renomeada no final do nome do arquivo     ³
					//³com a extensao "-nnn". Exemplo:                        ³
					//³                                                       ³
					//³LJ990123.MZP ficara: LJ990123-001.MZP                  ³
					//³                                                       ³
					//³23/03/2005                                             ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					_nCont := 0
					While File(_cSave)
					      _nCont ++                     
					      _cAttach := _cSave
					      _cSave   := 	Substr(_cSave,1,AT(".",_cSave)-1) 	+;
					      		    	"-" + STRZERO(_nCont,3)				+;
					      				SubStr(_cSave,AT(".",_cSave),LEN(_cSave))
					      
					      If _lMsg
					         Aviso(OemToAnsi(STR0012),	OemToAnsi(STR0029) + _cAttach + "! "	+; // "Ja existia o arquivo "
					         							OemToAnsi(STR0030) 						+; // "Provavelmente foi realizada mais de uma exportacao no mesmo dia!"
					         							OemToAnsi(STR0031) + _cSave + "!"		,; // "O arquivo sera renomeado para "
					         							{"OK"})
					      Else
					      	KConOut(	"POP:: " + OemToAnsi(STR0012) + " / "	+;
										OemToAnsi(STR0029) + _cAttach + "! "	+;
					         			OemToAnsi(STR0030)						+;
					         			OemToAnsi(STR0031)  + _cSave + "!"	)
					      EndIf
					End
					
					__CopyFile(_aFiles[_nInd,MSG_FILE],_cSave)
								
					Ferase(_aFiles[_nInd,MSG_FILE])
								
					_nAttach++
				Endif
			Next
		Endif
	Endif
		
	_aEmail[1,9] := _nAttach
Endif
	 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Desconecta Servidor pop ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _nOpcServer == 3 .OR. _lDisconnect
	_oServWF:POPDisconnect() 
EndIf
	
Return(_aEmail)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FConectadoºAutor  ³Antonio C Ferreira  º Data ³  30/04/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FConectado(_oServer,_nTConOut,_cPop,_cConta,_cSenha,_nPortPop,_nPortSmtp)

Local _lRet      := .T.
Local _cSmtp     := AllTrim(SuperGetMv("MV_SERVER"))

_nPortPop  := If(_nPortPop==Nil,110,_nPortPop)
_nPortSmtp := If(_nPortSmtp==Nil,25,_nPortSmtp)
_oServer   :=WFMailServer()

If (_oServer<>NIL)
	_oServer:oMail:Init(_cPOP,_cSMTP,_cConta,_cSenha,_nPortPop,_nPortSmtp)
	_oServer:POP3TimeOut(_nTConOut)
	
	_lRet := _oServer:POPConnect()
EndIf

If  !_lRet .AND. (_oServer <> nil)
	_oServer:POPDisconnect() 
EndIf

Return _lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KBxEmail  ºAutor  ³Marcelo L. Hruschka º Data ³  22/06/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Busca e-mail desde os parametros de servidor pop e contas   º±±
±±º          ³estejam configurados.								  		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1 = Titulo do e-mail que sera baixado.                  º±±
±±º          ³        KDK-001 = movimento 								  º±±
±±º          ³        KDK-002 = envelopes para terceiros				  º±±
±±º          ³        KDK-003 = notas fiscais							  º±±
±±º          ³ExpL1 = Informa se a rotina foi chamada por um JOB.		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³AP6 - KODAK IMAGINE                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KBxEmail(_cTitulo,_lMsg)

Local _lRet := .F.								//Retorno de funcao
Local _cSrvPOP   := GetNewPar("MV_KMPOP3","")  	//Parametros de e-mail
Local _cUsuario  := GetNewPar("MV_KMACNT","") 	//Parametros de e-mail
Local _cSenha    := GetNewPar("MV_KMPSW" ,"")	//Parametros de e-mail
Local _aBaixa    := {}                  		//Array com mensagens para baixar
Local _lConect									//Se conectou a conta
Local _nTotMsg   := 0							//Total de msgs na conta de e-mail
Local _cDirect									//Diretorio para armazenar os anexos
Local _aInfo									//Array com os arquivos anexos
Local _nI										//Controle para FOR
Local cKDir556  := KAjustaDir(SuperGetMv("MV_KDIR556")) //Armazena o conteudo do parametro (diretorio)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se estiver o parametro MV_KDIR556 nao efetua importa³
//³cao de arquivos por email                           ³
//³                                                    ³
//³02/12/2005 - Fabio Fongaro                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cKDir556)
	//MV_KDIR556: Buscando arquivos do diretorio 
	ConOut(STR0032+cKDir556)
	K556Dir()

Else
	// Valida servidor pop
	If Empty(_cSrvPop)
	    If _lMsg
	       KConOut("POP:: "+OemToAnsi(STR0028)+"MV_KMPOP3")
	    Endif
		Return
	Endif
	
	// Valida usuarios e senhas
	If Empty(_cUsuario) .OR. Empty(_cSenha)
	
		// Pergunta usuario e senha
		If !_lMsg
			If !KAccount(@_cUsuario,@_cSenha,_cSrvPOP)
				AVISO(OemtoAnsi(STR0022),OemtoAnsi(STR0023),{"OK"})	//include
				//"Usuário/Senha" ### "É necessário definir uduário e senha."
				Return
			Endif
		Else
		    KConOut("POP:: "+OemToAnsi(STR0022)+"/"+OemToAnsi(STR0023))
			Return
		Endif
		
	Endif
	
	// Conecta a internet, caso esteja configurado no cadastro de discadores
	// Caso nao exista conexao, subtende-se que a conexao sera via speedy
	_lConect := .F.
	If KExDialUp()
	   _lConect:= kConect()
	Endif
	
	// Verifica quantos emails tem na conta
	_nTotMsg := KCountMail(_cUsuario,_cSenha,_cSrvPOP)
	If _nTotMsg <= 0
	   If _nTotMsg = 0
	      Return
	   Endif
	   
	   Return
	Endif
                
	If !_lMsg      
		ProcRegua(_nTotMsg)
	Endif	
	
	// Baixa email, salvando o anexo em \RECEBER
	For _nI := 1 To _nTotMsg
		If !_lMsg
	    	IncProc( STR0012+" "+Alltrim(Str(_nI))+" de "+ Alltrim(Str(_nTotMsg)) )
	    Endif	
	    _cDirect := GetNewPar("MV_KMSLVA","\RECEBER\")
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso a importacao esteja sendo feita pelo Ger. de ³
		//³Mensagens, nao executa a funcao KReadMail neste   ³
		//³momento, pois ela ja foi executada no KEXA550.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If FunName() <> "KEXA550"
	    	_aInfo   := KReadMail(_cUsuario,_cSenha,_cSrvPOP,_nI,.T.,.F.,_cDirect,_cTitulo)
	    EndIf	    
	    If ValType(_aInfo) == "A" .AND. Len(_aInfo) <= 0
	       Loop
	    Endif
	    
	    // Grava array para excluir a mensagem
	    AADD(_aBaixa,_nI)    
	End
    
	// Exclui somente as mensagens baixadas
	If Len(_aBaixa) > 0
	   KReadMail(_cUsuario,_cSenha,_cSrvPOP,_aBaixa,.F.,.T.,"",_cTitulo) // "KDK") entendo que deve baixar apenas ao do tipo selecionado
	Endif
	
	If _lConect
	   kDisconect()
	Endif
EndIf
	
Return(_lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KConOut   ºAutor  ³Fabio Fongaro       º Data ³  03/18/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Informa a data e hora da Expressao que se deseja           º±±
±±º          ³ Informar via ConOut                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KConOut(_cTxt)

Local _cData := DTOC(DATE())
Local _cHora := TIME()
Local _cExp  := "("+_cData+"-"+_cHora+") "+Alltrim(_cTxt)

ConOut(_cExp)
Return nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KISONAME  ºAutor  ³Fabio Fongaro       º Data ³  19/07/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retira caracteres especiais do nome do arquivo             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KRMS                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

STATIC FUNCTION KISOName(_cFile)
  Local _cNome    := ""                
  Local _nPosFim  := 0
  Local _nPosIni  := 0
  
  _cFile := ALLTRIM(_cFile)
  
  // o nome do arquivo veio sem strings de complemento
  IF AT("?",_cFile) == 0 
   _cNome := _cFile                               
   
  // limpar o nome do arquivo e separar o formato do nome correto 
  Else
   _nPosFim := RAT("?",_cFile)
   _nPosIni := RAT("?",SUBSTR(_cFile,1,_nPosFim-1))
   
   _cNome := SUBSTR(_cFile,_nPosIni+1,_nPosFim-_nPosIni-1)
  EndIf
RETURN _cNome
