#INCLUDE "mntw025.ch"
#INCLUDE "RWMAKE.CH" 
#INCLUDE "PROTHEUS.CH"   
#INCLUDE "TOPCONN.CH"  

#DEFINE _nVERSAO 11 //Versao do fonte

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTW025
Programa para enviar workflow de aviso de inclusao de
ss para o responsavel pelo servico.

@type function

@source MNTW025.prw

@author Ricardo Dal Ponte
@since 08/12/2006

@sample MNTW025()

@return Lógico
/*/
//---------------------------------------------------------------------
Function MNTW025(cCDSS, cCCEmp, cCCFil)
	
	Local aVETINR		:= {}
	Private cSS			:= cCDSS
	Private dDtProxMan	
	Private nQtdAVcto	:= 0
	private lAMBIE		:= .F.
	private cIniFile	:= GetAdv97()
	private cCodEmp		:= ""
	private cCodFil		:= ""
	Private cEmail		:= ""
	Private cARQ1		:= ""

	If !Empty(cSS)
		cCodEmp := cCCEmp
		cCodFil := cCCFil
	Endif

	Processa({ || MNTW025TRB()})

	DbSelectArea("TRB")
	DbGotop()

	If RecCount() <= 0
		//Deleta o arquivo temporario fisicamente
		NGDELETRB("TRB",cARQ1)
		return .f.
	Endif

	//Abre tabelas necessarias
	If !(Type("oMainWnd")=="O")
	
		lAMBIE  := .T.
	
		If Empty(cSS)
			cCodEmp := GetPvProfString("ONSTART",STR0001,"",cInIfile) //"Empresa"
			cCodFil := GetPvProfString("ONSTART",STR0002 ,"",cInIfile) //"Filial"
		EndIf
		conout(STR0001+": "+cCodEmp) //"Empresa"
		conout(STR0002+".: "+cCodFil) //"Filial"
		conout(" ")
	
		If cCodEmp == '-1' .Or. cCodFil == '-1'
			cEcho := MsgUserLog(STR0003,STR0004) //"Configuração invalida de Filial"###"Verificar Empresa/Filial nos Jobs"
			conout(cEcho)
			Return .f.
		Endif
	
		RPCSetType(3)
	
		//Abre empresa/filial/modulo/arquivos
		RPCSetEnv(cCodEmp,cCodFil,"","","MNT","",{"ST9"})
	
		//Faz a chamada da funcao para inciar o processo de exportacao dos dados
		conout(" ")
		conout(STR0005) //"Iniciando o Workflow"
		conout("=======================================================")
		conout(STR0006 + ":" + DTOC(MsDate()) + " " + STR0007 + ": " + Time()) //"Data"###"Hora"
		Processa({ || MNTW025F()}) //WorkFlow
		conout("=======================================================")
	Else
		Processa({ || MNTW025F()}) //WorkFlow
	EndIf

	//Deleta o arquivo temporario fisicamente
	NGDELETRB("TRB",cARQ1)

Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTW025TRB
GERACAO DE ARQUIVO TEMPORARIO

@type function

@source MNTW025.prw

@author Ricardo Dal Ponte
@since 24/11/2006

@sample MNTW025TRB()

@return Lógico
/*/
//---------------------------------------------------------------------
Function MNTW025TRB()

	Local aDBF			:= {}
	Local aEMAILS		:= {}
	Local aEMAIL_All	:= {}
	Local aMailTSK		:= {}
	Local cIndR025		:= ""
	Local cEMAIL_All	:= ""
	Local cMailTSK		:= ""
	Local cCdResp		:= ""
	Local cNmServ		:= ""
	Local cCodUser		:= ""
	Local c				:= 0
	Local nI			:= 0
	Local lUPD87		:= NGCADICBASE("TSK_TIPUSE","A","TSK",.F.)
	Private cEMAIL1		:= ""
	Private cEMAIL2		:= ""
	
	//criacao arquivo temporario
	//----------------------------------------
	//Numero SS / Data abertura / tipo serviço / Solicitante e descrição do serviço.
	aDBF := {{"SOLICI" ,"C",TAMSX3("TQB_SOLICI")[1],0},;
	         {"DTABER" ,"D",8,0},;
	         {"HRABER" ,"C",5,0},;
	         {"CDSERV" ,"C",TAMSX3("TQB_CDSERV")[1],0},;
	         {"NMSERV" ,"C",25,0},;
	         {"CDSOLI" ,"C",TAMSX3("TQB_CDSOLI")[1],0},;
	         {"NMSOLI" ,"C",25,0},;
	         {"CDRESP" ,"C",Len(TQ3->TQ3_CDRESP),0},;
	         {"EMAIL"  ,"C",100,0},;
	         {"CODMSS" ,"C",06,0},;
	         {"DESMSS" ,"M",80,0}}
	
	cARQ1 := CriaTrab(aDBF)
	dbUseArea(.T.,,cARQ1,"TRB",.f.)  
	cIndR025 := CriaTrab(Nil, .F.)
	            
	IndRegua("TRB",cIndR025,"SOLICI",,,STR0008) //"Selecionando Registros..."
	dbClearIndex()
	dbSetIndex(cIndR025 + OrdBagExt())
	
	dbSelectArea("TQB")
	dbSetOrder(1)
	If dbSeek(xFilial("TQB")+cSS)
	
		dbSelectArea("TQ3")
		dbSetOrder(1)	
		If dbSeek(xFilial("TQ3")+TQB->TQB_CDSERV)
			cCdResp := TQ3->TQ3_CDRESP
			cNmServ := TQ3->TQ3_NMSERV
		Endif
		
		PswOrder(2)
		//Usuário responsável pelo Tipo de Serviço
		If PswSeek(cCdResp)
			cCodUser := PswRet(1)[1][1]
			cEMAIL1 := Alltrim(SubStr(UsrRetMail(cCodUser), 1, 50))		
		Endif
		
		PswOrder(1)
		//Usuário no qual está acessando o sistema
		If PswSeek(TQB->TQB_CDSOLI)
			cCodUser := PswRet(1)[1][1]		
			cEMAIL2 := Alltrim(SubStr(UsrRetMail(cCodUser), 1, 50))
		EndIf
			
		RecLock("TRB",.T.)
		
		TRB->SOLICI := TQB->TQB_SOLICI
		TRB->DTABER := TQB->TQB_DTABER
		TRB->HRABER := TQB->TQB_HOABER
		TRB->CDSERV := TQB->TQB_CDSERV
		TRB->NMSERV := cNmServ
		TRB->CDRESP := cCdResp
		TRB->CDSOLI := TQB->TQB_CDSOLI
		TRB->NMSOLI := Padr(UsrRetName(cCodUser),40)
		TRB->CODMSS := TQB->TQB_CODMSS
		TRB->DESMSS := MSMM(TRB->CODMSS,80)
		
		MsUnlock("TQB")
			
		If ExistBlock("MNTW0251")
			//Variaveis que se tem acesso no Ponto de Entrada:
			//TRB->SOLICI  - Número da Solicitação de Serviço (SS)
			//TRB->DTABER  - Data de Abertura
			//TRB->HRABER  - Hora de Abertura
			//TRB->CDSERV  - Código do Serviço
			//TRB->NMSERV  - Nome do Serviço
			//TRB->CDRESP  - Código do Usuário Responsável
			//cEMAIL1      - E-mail do Usuário Responsável
			//TRB->CDSOLI  - Código do Usuário Solicitante
			//TRB->NMSOLI  - Nome do Usuário Solicitante
			//cEMAIL2      - E-mail do Usuário Solicitante
			//TRB->DESMSS  - Solicitação (Descrição)
			aEMAILS := ACLONE(ExecBlock("MNTW0251",.F.,.F.))
		EndIf
		
		cEMAIL_All := IIf(!(AllTrim(cEMAIL1) $ AllTrim(cEMAIL2)),AllTrim(cEMAIL1) +";"+ AllTrim(cEMAIL2),AllTrim(cEMAIL1))
		
		If Len(aEMAILS) > 0
			For c := 1 To Len(aEMAILS)
				cEMAIL_All += ";"+aEMAILS[c]
			Next
		EndIf
	
		If lUPD87
			//Seleciona o usuário da TSK para utilizar o E-mail para envio do WorkFlow
			cMailTSK	:= NgEmailWF("1","MNTW025")
			
			aEMAIL_All	:= StrTokArr( cEMAIL_All, ";" )
			aMailTSK	:= StrTokArr( cMailTSK  , ";" )
			
			For nI := 1 To Len(aMailTSK)
				If aScan(aEMAIL_All,{|x| x == aMailTSK[nI] }) == 0
					cEMAIL_All	+= ";" + AllTrim(aMailTSK[nI])
				EndIf
			Next
			
		EndIf  
	
		RecLock("TRB",.F.)
		TRB->EMAIL := Padr(cEMAIL_All,100)
		MsUnlock("TRB")
	Endif

Return .t.

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTW025F
Programa para exportar dados para gerar workflow com
alerta de Ordem de servico atrasada.

@type function

@source MNTW025.prw

@author Ricardo Dal Ponte
@since 24/11/2006

@sample MNTW025F()

@return Lógico
/*/
//---------------------------------------------------------------------
Function MNTW025F()
	
	Local aArea			:= GetArea()
	Local aRegistros 	:= {}
	Local cAssunto   	:= DTOC(MsDate())+ " - " + STR0015 + " - " + STR0016 + " " + cSS
	Local cEMAIL_All	:= ""
	Local cSmtp			:= GetNewPar("MV_RELSERV", "") 	//Servidor SMTP
	Local cConta		:= GetNewPar("MV_RELAUSR","") 	// Usuário para autenticação no servidor de e-mail
	Local cCntEmail		:= GetNewPar("MV_RELACNT","")	// Conta de e-mail do usuário no servidor de e-mail
	Local lAutentica	:= GetNewPar("MV_RELAUTH",.F.)	// Autenticação (Sim/Não) 
	Local lUPD87		:= NGCADICBASE("TSK_TIPUSE","A","TSK",.F.)
	Local lEmailRet		:= .T.
	Local nSmtpPort		:= GetNewPar("MV_PORSMTP",0)	// Porta Servidor SMTP
	Local nPos			:= 0 
	Local i 			:= 0
	
	If (nPos := At(":",cSmtp)) <> 0
		nSmtpPort		:= Val( SubStr( cSmtp, nPos+1, Len( cSmtp ) ) )
		cSmtp			:= SubStr( cSmtp, 1, nPos-1 )
	EndIf
	
	dbSelectArea("TRB")
	dbSetOrder(1)
	ProcRegua(LastRec())
	
	While !Eof()
		IncProc()
		cEmailEnv := Alltrim(TRB->EMAIL)
		aAdd(aRegistros,{	STR0010,; //"Número SS"
							STR0011,; //"Dt. Abertura"
							STR0007,; //"Hora"
							STR0012,; //"Serviço"
							STR0013,; //"Solicitante"
							"   "+STR0014+":",; //"Solicitação"
							TRB->SOLICI,;
							TRB->DTABER,;
							TRB->HRABER,;
							TRB->NMSERV,;
							TRB->NMSOLI,;
							TRB->DESMSS})
		
		DbSelectArea("TRB")
		DbSkip()
	End
	
	If Len(aRegistros) = 0 .Or. Empty(cEmailEnv)
		Return .T.
	EndIf
	
	//Estrutura HTML do e-mail
	cMailMsg := '<html>'
	cMailMsg += '<head>'
	cMailMsg += '<meta http-equiv="Content-Language" content="pt-br">'
	cMailMsg += '<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">'
	cMailMsg += '<title>Solicitação de Serviços - Aviso de Inclusão</title>'
	cMailMsg += '</head>'
	cMailMsg += '<body bgcolor="#FFFFFF">'
	cMailMsg += '<p><b><font face="Arial">' + STR0015 + " - " + STR0016 + " " + cSS + '</font></b></p>'
	cMailMsg += '<div align="left">'
	cMailMsg += '<table border=0 WIDTH="500" cellpadding="2">'
	cMailMsg += '<tr>'
	cMailMsg += '   <td bgcolor="#C0C0C0" align="left" ><b><font face="Arial" size="2">' + aRegistros[1,1] + '</font></b></td>' //"Número S.S."
	cMailMsg += '   <td bgcolor="#C0C0C0" align="left" ><b><font face="Arial" size="2">' + aRegistros[1,2] + '</font></b></td>' //"Dt. Abertura"
	cMailMsg += '   <td bgcolor="#C0C0C0" align="left" ><b><font face="Arial" size="2">' + aRegistros[1,3] + '</font></b></td>' //"Hora"
	cMailMsg += '   <td bgcolor="#C0C0C0" align="left" ><b><font face="Arial" size="2">' + aRegistros[1,4] + '</font></b></td>' //"Serviço"
	cMailMsg += '   <td bgcolor="#C0C0C0" align="left" ><b><font face="Arial" size="2">' + aRegistros[1,5] + '</font></b></td>' //"Solicitante"
	cMailMsg += '</tr>'
	
	ProcRegua(Len(aRegistros))
	
	For i := 1 to Len(aRegistros)
		IncProc()
	
		cMailMsg += '<tr>'
		cMailMsg += '    <td bgcolor="#EEEEEE" align="left" ><font face="Arial" size="1">' + aRegistros[i,7] + '</font></td>'
		cMailMsg += '    <td bgcolor="#EEEEEE" align="left" ><font face="Arial" size="1">' + DTOC(aRegistros[i,8]) + '</font></td>'
		cMailMsg += '    <td bgcolor="#EEEEEE" align="left" ><font face="Arial" size="1">' + aRegistros[i,9] + '</font></td>'
		cMailMsg += '    <td bgcolor="#EEEEEE" align="left" ><font face="Arial" size="1">' + aRegistros[i,10] + '</font></td>'
		cMailMsg += '    <td bgcolor="#EEEEEE" align="left" ><font face="Arial" size="1">' + aRegistros[i,11] + '</font></td>'
	Next i
		cMailMsg += '     <tr>'
		cMailMsg += '		    <td bgcolor="#DDDDDD" align="left" width="100%" colspan="5"><b><font face="Arial" size="2">' + aRegistros[1,6] + '</b><br>' //"Solicitação"
		cMailMsg += '	    </tr>'
		
	ProcRegua(Len(aRegistros))
	
	For i := 1 to Len(aRegistros)
		IncProc()
		cMailMsg += '     <tr>'
		cMailMsg += '         <td bgcolor="#EEEEEE" align="left" width="100%" colspan="5"><font face="Arial" size="1">' + aRegistros[i,12] + '<br>'
		cMailMsg += '     </tr>'
	Next i
	
	cMailMsg += '</table>'
	cMailMsg += '<br><hr>'
	cMailMsg += '</body>'
	cMailMsg += '</html>'
	
	If !Empty(cEmailEnv) .And. !(AllTrim(cEmailEnv) $ cEMAIL_All)
		cEMAIL_All 	+= ";" + AllTrim(cEmailEnv)
	ElseIf Empty(cEmailEnv)
		ShowHelpDlg(STR0018, {STR0026 + (IIF(lUPD87, STR0023 + ".", "."))}, 2, {STR0024}, 1)//"Destinatário do E-mail não informado."##" Favor, verificar parâmetro MV_RELACNT"##"ou se o funcionário possui E-mail cadastrado no sistema."##"Envio de E-mail cancelado!"
	EndIf
	
	// Validação SMTP, se não informado, cancela envio de WF
	If Empty(cSmtp)
		MsgInfo(STR0027 + STR0024) //"Servidor SMTP não informado! Favor, verificar parâmetro MV_RELSERV."##" Envio do e-mail cancelado!"
		Return .F.
	EndIf
	
	If lAutentica .And. Empty(cConta)
		MsgInfo(STR0020 + STR0021 + STR0024) //"Verifique os parâmetros de configuração: "##"MV_RELAUSR e MV_RELAUTH."##" Envio do e-mail cancelado!"
		Return .F.
	EndIf
	
	//Função de envio de WorkFlow
	lEmailRet := NGSendMail( , AllTrim(cEMAIL_All) + Chr(59) , , , OemToAnsi( cAssunto ) , , cMailMsg )
	
	If IsInCallStack("MNTA280") .And. lEmailRet
		MsgInfo(STR0017+": " + cEMAIL_All + "!") //"Aviso de Inclusão de SS enviado para o responsável"
	Endif
	
	RestArea(aArea)

Return
