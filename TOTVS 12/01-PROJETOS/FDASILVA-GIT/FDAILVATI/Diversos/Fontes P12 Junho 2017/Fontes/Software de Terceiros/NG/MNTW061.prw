#INCLUDE "MNTW061.ch"
#INCLUDE "RWMAKE.CH" 
#INCLUDE "PROTHEUS.CH"   
#INCLUDE "TOPCONN.CH"  

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTW061
Workflow de aviso de inclusão de notificação

@type function

@source MNTW061.prw

@author Diego de Oliveira
@since 14/12/2016
@version 1.0
@sample MNTW061()

@param	cNOTIF - Número da Notificação
@return Lógico
/*/
//---------------------------------------------------------------------
Function MNTW061(cNOTIF)

	Private cIniFile  := GetAdv97()
	Private cCodEmp   := ""
	Private cCodFil   := ""
	Private cEmail    := ""
	Private cEmailMul := AllTrim(GetMv("MV_NGRESMU"))

	//----------------------------------------------------------------//
	//	Carrega email do responsável pelo leasing					  //
	//	se status do Veículo em Leasing gerar workflow somente para	  //
	//	o responsável da tabela TSJ									  //
	//----------------------------------------------------------------//

	//--------------------------//
	//	Início da verificação	//
	//--------------------------//

	lRespLeain := .F.
	dbSelectArea("ST9")
	dbSetOrder(14)
	If dbSeek(TRX->TRX_PLACA)
		dbSelectArea("TSJ")
		dbSetOrder(1)
		If ST9->T9_STATUS = Getmv("MV_NGLEASP")
			If dbSeek(xFilial("TSJ") + ST9->T9_CODBEM)
				lRespLeain := .T.
				If !Empty(TSJ->TSJ_EMAIL)
				   cEmail := AllTrim(TSJ->TSJ_EMAIL)
				EndIf
			EndIf
		EndIf
	EndIf

	//-----------------------//
	//	Fim da verificação	//
	//----------------------//

	If !(AllTrim(NgEmailWF("3", "MNTW061")) $ cEmail)
		cEmail += NgEmailWF("3", "MNTW061")
	EndIf

	//Ponto de entrada para alterar destinatário de email de notificações
	If ExistBlock("MNTW0611")
		cEmail := ExecBlock("MNTW0611", .F., .F., cEmail)
	EndIf

	If Empty(cEmail)
		cEmail := AllTrim(cEmailMul)
	Else
		If !Empty(cEmailMul) .And. !(AllTrim(cEmailMul) $ cEmail)
			cEmail := AllTrim(cEmail) + ";" + AllTrim(cEmailMul)
		EndIf
	EndIf

	//Abre as tabelas necessárias
	If !(Type("oMainWnd") == "O")
		cCodEmp := GetPvProfString("ONSTART", STR0001, "", cInIfile)	//"Empresa"
		cCodFil := GetPvProfString("ONSTART", STR0002, "", cInIfile)	//"Filial"

		ConOut(STR0001 + ": " + cCodEmp)	//"Empresa"
		ConOut(STR0002 + ".: " + cCodFil)	//"Filial"
		ConOut(" ")

		If cCodEmp == '-1' .Or. cCodFil == '-1'
			cEcho := MsgUserLog(STR0003, STR0004)  //"Configuração inválida de Filial"###"Verificar Empresa/Filial nos Jobs"
			ConOut(cEcho)
			Return .F.

		EndIf
		//Faz a chamada da função para inciar o processo de exportação dos dados
		ConOut(" ")
		ConOut(STR0005) //"Iniciando o Workflow"
		ConOut("=======================================================")
		ConOut(STR0006 + ":" + DtoC(MsDate()) + " " + STR0007 + ": " + Time())	//"Data"###"Hora"
		Processa({ || MNTW061F()})	//WorkFlow
		ConOut("=======================================================")
	Else
		Processa({ || MNTW061F()}) //WorkFlow
	EndIf

Return  .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTW061F
Envio do Workflow

@type function

@source MNTW061.prw

@author Diego de Oliveira
@since 14/12/2016
@version 1.0
@sample MNTW061F()

@return Lógico
/*/
//---------------------------------------------------------------------
Function MNTW061F() 
      
	Local aArea			:= GetArea()
	Local cSmtp			:= GetNewPar("MV_RELSERV", "")	// Servidor SMTP
	Local cConta		:= GetNewPar("MV_RELAUSR", "")	// Usuário para autenticação no servidor de email
	Local cCntEmail		:= GetNewPar("MV_RELACNT", "")	// Conta de e-mail do usuário no servidor de e-mail
	Local lAutentica	:= GetNewPar("MV_RELAUTH", .F.)	// Autenticação (Sim/Não)
	Local nSmtpPort		:= GetNewPar("MV_PORSMTP", 0)	// Porta Servidor SMTP
	Local cBodyHtml  	:= ""
	Local aRegistros 	:= {}
	Local nPos			:= 0
	Local lEmailRet 	:= .T.  
		
	If Empty(cEmail)
		cEmail := AllTrim(cCntEmail)
	Else
		If !Empty(cCntEmail) .And. !(AllTrim(cCntEmail) $ cEmail)
			If !Empty(cEmail)
				cEmail += AllTrim(cCntEmail)
			EndIf
		EndIf
	EndIf

	If (nPos := At(":",cSmtp)) <> 0
		nSmtpPort	:= Val( SubStr( cSmtp, nPos+1, Len( cSmtp ) ) )
		cSmtp		:= SubStr( cSmtp, 1, nPos-1 )

	EndIf
	dbSelectArea("DA4")
	dbSetOrder(1)
	cMotorista := ""
	If dbSeek(xfilial("DA4")+TRX->TRX_CODMO)
		cMotorista := DA4->DA4_NOME
	EndIf
	
	If !Empty(cMotorista)
		cStrTEXTO1 := STR0008 + " " + cMotorista + " " + STR0009 + ":" //"O motorista Sr."###"cometeu o seguinte ato infracional"
	Else
		cStrTEXTO1 := STR0031 + ":" //"O motorista não foi informado no ato infracional"
	EndIf
	cStrTEXTO2 := STR0010 + " " + ; //"Caso o infrator queira recorrer da notificação, o mesmo deverá entrar em contato"
    	          STR0011 + "."		//"com a Gestão de Riscos para as devidas orientações."
	
	cTRX_DTINFR := DTOC(TRX->TRX_DTINFR)
	cTRX_RHINFR := TRX->TRX_RHINFR
	cTRX_LOCAL  := TRX->TRX_LOCAL
	cTRX_CIDINF := TRX->TRX_CIDINF
	cTRX_UFINF  := TRX->TRX_UFINF
	
	dbSelectArea("ST9")
	dbSetOrder(14)
	
	cNOMBEM := ""
	cPLACA := ""
	If dbSeek(TRX->TRX_PLACA)
		cNOMBEM := Alltrim(ST9->T9_NOME)
		cPLACA := Alltrim(ST9->T9_PLACA)
	Endif
	
	cTRX_Frota  := cPLACA+" - "+ cNOMBEM
	
	cTRX_NUMAIT := TRX->TRX_NUMAIT
	cTRX_CODINF := TRX->TRX_CODINF
	
	dbSelectArea("TSH")
	dbSetOrder(1)
	
	cTRX_DESART := ""
	cTRX_PONTOS := ""
	If dbSeek(xfilial("TSH")+TRX->TRX_CODINF)
	   cTRX_DESART := Alltrim(TSH->TSH_DESART)
	   cTRX_PONTOS := TSH->TSH_PONTOS
	EndIf
	
	dbSelectArea("TRX")
	cTRX_DESOBS := IIf(FieldPos('TRX_MMSYP') > 0, MSMM(TRX->TRX_MMSYP, 80), IIf(FieldPos('TRX_OBS') > 0, TRX->TRX_OBS, " "))
	
	AADD(aRegistros,{STR0012,; //"Data Infração"
						STR0013,; //"Horário"
	                  	STR0014,; //"Local"
	                  	STR0015,;  //"Município"
	                  	STR0016,; //"UF"
	                  	STR0017,; //"Placa/Veículo"
	                  	STR0018,; //"Auto de Infração"
	                  	STR0019,; //"Infração"
	                  	STR0020,; //"Descrição"
	                  	STR0021,; //"Observação"
	                  	STR0022,; //"Pontos"
						cTRX_DTINFR,;
						cTRX_RHINFR,;
						cTRX_LOCAL,;
						cTRX_CIDINF,;
						cTRX_UFINF,;
						cTRX_Frota,;
						cTRX_NUMAIT,;
						cTRX_CODINF,;
						cTRX_DESART,;
						cTRX_DESOBS,;
						cTRX_PONTOS})
	   
	If Len(aRegistros) == 0 .Or. Empty(cEmail)
		Return .T.
	EndIf

	cBodyHtml += '<html>'
	cBodyHtml += '<head>'
	cBodyHtml += '<meta http-equiv="Content-Language" content="pt-br">'
	cBodyHtml += '<meta http-equiv="Content-Type" content="text/html; charset=windows-1252">'
	cBodyHtml += '<meta name="GENERATOR" content="Microsoft FrontPage 4.0">'
	cBodyHtml += '<meta name="ProgId" content="FrontPage.Editor.Document">'
	cBodyHtml += '<title>'+ STR0023 + '</title>' //"Aviso de Inclusão de Notificação"
	cBodyHtml += '</head>'

	cBodyHtml += '<noscript><b><U><font face="Arial" size=2 color="#FF0000"></font></b>'
	cBodyHtml += '</noscript>'

	cBodyHtml += '<p><b><font face="Arial">' + DtoC(MsDate()) + " - " + STR0023 + '</font></b></p>' //"Aviso de Inclusão de Notificação"
	cBodyHtml += '</u>'

	cBodyHtml += '<table border=0 WIDTH=100% cellpadding="1">'
	cBodyHtml += '<tr>'
	cBodyHtml += '<p><font face="Arial" size="2">' + cStrTEXTO1 + '</font></p>'
	cBodyHtml += '</tr>'
	cBodyHtml += '</table>'
	cBodyHtml += '<table border=0 WIDTH=100% cellpadding="1">'
	cBodyHtml += '<tr>'
	cBodyHtml += '<td bgcolor="#C0C0C0" align="left"><b><font face="Arial" size="2">' + aRegistros[1,1] + '</font></b></td>'
	cBodyHtml += '<td bgcolor="#C0C0C0" align="left"><b><font face="Arial" size="2">' + aRegistros[1,2] + '</font></b></td>'
	cBodyHtml += '<td bgcolor="#C0C0C0" align="left"><b><font face="Arial" size="2">' + aRegistros[1,3] + '</font></b></td>'
	cBodyHtml += '<td bgcolor="#C0C0C0" align="left"><b><font face="Arial" size="2">' + aRegistros[1,4] + '</font></b></td>'
	cBodyHtml += '<td bgcolor="#C0C0C0" align="left"><b><font face="Arial" size="2">' + aRegistros[1,5] + '</font></b></td>'
	cBodyHtml += '<td bgcolor="#C0C0C0" align="left"><b><font face="Arial" size="2">' + aRegistros[1,6] + '</font></b></td>'
	cBodyHtml += '<td bgcolor="#C0C0C0" align="left"><b><font face="Arial" size="2">' + aRegistros[1,7] + '</font></b></td>'
	cBodyHtml += '<tr>'
	cBodyHtml += '<td bgcolor="#EEEEEE" align="left"><font face="Arial" size="1">' + aRegistros[1,12] + '</font></td>'
	cBodyHtml += '<td bgcolor="#EEEEEE" align="left"><font face="Arial" size="1">' + aRegistros[1,13] + '</font></td>'
	cBodyHtml += '<td bgcolor="#EEEEEE" align="left"><font face="Arial" size="1">' + aRegistros[1,14] + '</font></td>'
	cBodyHtml += '<td bgcolor="#EEEEEE" align="left"><font face="Arial" size="1">' + aRegistros[1,15] + '</font></td>'
	cBodyHtml += '<td bgcolor="#EEEEEE" align="left"><font face="Arial" size="1">' + aRegistros[1,16] + '</font></td>'
	cBodyHtml += '<td bgcolor="#EEEEEE" align="left"><font face="Arial" size="1">' + aRegistros[1,17] + '</font></td>'
	cBodyHtml += '<td bgcolor="#EEEEEE" align="left"><font face="Arial" size="1">' + aRegistros[1,18] + '</font></td>'
	cBodyHtml += '</tr>'

	cBodyHtml += '</table>'
	cBodyHtml += '&nbsp;'
	cBodyHtml += '<table border=0 WIDTH=655 cellpadding="1">'

	cBodyHtml += '<tr>'
	cBodyHtml += '<td bgcolor="#EEEEEE" align="left" width="157"><b><font face="Arial" size="2">' + aRegistros[1,8] + '</font></b></td>'
	cBodyHtml += '<td bgcolor="#EEEEEE" align="left" width="420"><font face="Arial" size="1">' + aRegistros[1,19] + '</font></td>'
	cBodyHtml += '<tr>'
	cBodyHtml += '<td bgcolor="#EEEEEE" align="left" width="157"><b><font face="Arial" size="2">' + aRegistros[1,9] + '</font></b></td>'
	cBodyHtml += '<td bgcolor="#EEEEEE" align="left" width="420"><font face="Arial" size="1">' + aRegistros[1,20] + '</font></td>'
	cBodyHtml += '<tr>'
	cBodyHtml += '<td bgcolor="#EEEEEE" align="left" width="157"><b><font face="Arial" size="2">' + aRegistros[1,10] + '</font></b></td>'
	cBodyHtml += '<td bgcolor="#EEEEEE" align="left" width="420"><font face="Arial" size="1">' + aRegistros[1,21] + '</font></td>'
	cBodyHtml += '<tr>'
	cBodyHtml += '<td bgcolor="#EEEEEE" align="left" width="157"><b><font face="Arial" size="2">' + aRegistros[1,11] + '</font></b></td>'
	cBodyHtml += '<td bgcolor="#EEEEEE" align="left" width="420"><font face="Arial" size="1">' + aRegistros[1,22] + '</font></td>'
	cBodyHtml += '</table>'
	cBodyHtml += '<br><hr>'
	
	//Valida destinatário, se não informado, cancela envio de WF
	If Empty(cCntEmail)
		ShowHelpDlg(STR0025, {STR0028}, 1, {STR0029}, 1)//"Atenção"##"Problema no envio de Workflow!"##"Destinatário do E-mail não informado! Favor, verificar parâmetro MV_RELACNT. Envio do e-mail cancelado!"
		Return .F.
	EndIf
	
	// Validação SMTP, se não informado, cancela envio de WF
	If Empty(cSmtp)
		ShowHelpDlg(STR0025, {STR0028}, 1, {STR0026}, 1)//"Atenção"##"Problema no envio de Workflow!"##"Servidor SMTP não informado! Favor, verificar parâmetro MV_RELSERV. Envio do e-mail cancelado!"
		Return .F.
	EndIf
	
	If lAutentica .And. Empty(cConta)
		ShowHelpDlg(STR0025, {STR0028}, 1, {STR0027}, 1)//"Atenção"##"Problema no envio de Workflow!"##"Verifique os parâmetros de configuração: MV_RELAUSR e MV_RELAUTH. Envio do e-mail cancelado!"
		Return .F.
	EndIf
	
	//Função de envio de WorkFlow
	lEmailRet := NGSendMail( , cEmail , , , STR0023 , , cBodyHtml ) //"Aviso de Inclusão de Notificação"
	If lEmailRet 
		MsgInfo(STR0024+ ": " + Lower(cEmail),STR0025) //"Aviso de Inclusão de Notificação enviado para"###"Atenção"
	EndIf

	RestArea(aArea)

Return