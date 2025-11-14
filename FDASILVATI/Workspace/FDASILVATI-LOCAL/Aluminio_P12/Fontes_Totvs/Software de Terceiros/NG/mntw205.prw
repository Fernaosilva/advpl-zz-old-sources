#INCLUDE "MNTW205.ch"
#INCLUDE "RWMAKE.CH" 
#INCLUDE "PROTHEUS.CH"   
#INCLUDE "TOPCONN.CH"  

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTW205
Workflow - Multas Vencidas/A Vencer

@type function

@source MNTW205.prw

@author Marcos Wagner Junior
@since 13/08/2008

	Nota: Atualizado para utilização da função de envio de workflow 
	NGSendMail() pois o antigo processo TMailMessage() estava gerando 
	problemas recorrentes.
	@author Rodrigo Luan Backes
	@since 05/09/2016
	@author Bruno Lobo de Souza
	@since 05/09/2016
	S.S.: 028780

@sample MNTW205()

@return Lógico
/*/
//---------------------------------------------------------------------
Function MNTW205()

	Local lUPD87 := NGCADICBASE("TSK_TIPUSE","A","TSK",.F.)
 
	private cIniFile := GetAdv97()
	private cCodEmp  := ""
	private cCodFil  := ""
	Private cARQ1, aVETINR  := {}
	Private cEmailTAB := ""
	Private cEmailSRA := ""
	Private cEmailPAR := AllTrim(GetMv("MV_NGRESMU"))

	If lUPD87
		cEmailTAB += NgEmailWF("3","MNTW205")
	Else
		dbSelectArea("TSK")
		dbSetOrder(1)
		dbSeek(xFilial("TSK"))
		While !Eof() .And. xFilial("TSK") == TSK->TSK_FILIAL .And. TSK->TSK_FILMS == xFilial("TS2")
			If TSK->TSK_PROCES == '3' .OR. TSK->TSK_PROCES == '6'
				cEmailSRA := ""
				dbSelectArea("SRA")
				dbSetOrder(13)
				If dbSeek(TSK->TSK_CODFUN)
					cEmailSRA := Alltrim(SRA->RA_EMAIL)
				EndIf
	
				If Empty(cEmailTAB)
					If !Empty(cEmailSRA)
						cEmailTAB := AllTrim(cEmailSRA)
					EndIf
				Else
					If !Empty(cEmailSRA)
						cEmailTAB := cEmailTAB+";"+AllTrim(cEmailSRA)
					EndIf
				Endif
			Endif
	
			dbSelectArea("TSK")
			dbSkip()
		End
	
		If Empty(cEmailTAB)
			cEmailTAB := cEmailPAR
		Else
			cEmailTAB := cEmailTAB + ";" + cEmailPAR
		Endif
	EndIf

	If Empty(cEmailTAB)
		Return
	EndIf

	//Abre tabelas necessarias
	If !(Type("oMainWnd")=="O")

		cCodEmp := GetPvProfString("ONSTART",STR0001,"",cInIfile) //"Empresa"
		cCodFil := GetPvProfString("ONSTART",STR0002,"",cInIfile) //"Filial"

		conout(STR0001+": "+cCodEmp) //"Empresa"
		conout(STR0002+".: "+cCodFil) //"Filial"
		conout(" ")

		If cCodEmp == '-1' .Or. cCodFil == '-1'
			cEcho := MsgUserLog(STR0003,STR0004) //"Configuração invalida de Filial"###"Verificar Empresa/Filial nos Jobs"
			conout(cEcho)
			Return .f.
		Endif

		//Faz a chamada da funcao para inciar o processo de exportacao dos dados
		conout(" ")
		conout(STR0005) //"Iniciando o Workflow"
		conout("=======================================================")
		conout(STR0006+":"+dtoc(MsDate())+" "+STR0007+": "+Time()) //"Data"###"Hora"
		//Processa({ || MNTW205F()}) //WorkFlow
		MNTW205F()
		conout("=======================================================")
	Else
		//Processa({ || MNTW205F()}) //WorkFlow
		MNTW205F()
	EndIf

Return  .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTW205F
Envio do Workflow

@type function

@source MNTW205.prw

@author Marcos Wagner Junior
@since 13/08/2008

	Nota: Atualizado para utilização da função de envio de workflow 
	NGSendMail() pois o antigo processo TMailMessage() estava gerando 
	problemas recorrentes.
	@author Rodrigo Luan Backes
	@since 05/09/2016
	@author Bruno Lobo de Souza
	@since 05/09/2016
	S.S.: 028780

@sample MNTW205F()

@return Lógico
/*/
//---------------------------------------------------------------------
Function MNTW205F()       
	
	Local lRetu			:= .T.
	Local aRegistros	:= {}
	Local i				:= 0
	Local cMailMsg		:= ""
	Local cEmail		:= ""
	Local cEMAIL_All	:= ""
	Local cAssunto		:= dtoc(MsDate()) + " - " + STR0009 //"Multas Vencidas/A Vencer"
	
	Local cSmtp			:= GetNewPar("MV_RELSERV", "") 	//Servidor SMTP
	Local cConta		:= GetNewPar("MV_RELAUSR","") 	// Usuário para autenticação no servidor de e-mail
	Local cCntEmail		:= GetNewPar("MV_RELACNT","")	// Conta de e-mail do usuário no servidor de e-mail
	Local lAutentica	:= GetNewPar("MV_RELAUTH",.F.)	// Autenticação (Sim/Não) 
	Local nSmtpPort		:= GetNewPar("MV_PORSMTP",0)	// Porta Servidor SMTP
	
	Local lUPD87		:= NGCADICBASE("TSK_TIPUSE","A","TSK",.F.)
	
	If (nPos := At(":",cSmtp)) <> 0
		nSmtpPort	:= Val( SubStr( cSmtp, nPos+1, Len( cSmtp ) ) )
		cSmtp		:= SubStr( cSmtp, 1, nPos-1 )
	EndIf
	
	dbSelectArea("TRX")
	dbSetOrder(01)
	dbSeek(xFilial("TRX"))
	dbGoTop()
	While !Eof() .AND. TRX->TRX_FILIAL == xFilial("TRX")
	
		If !Empty(TRX->TRX_DTVECI) .AND. TRX->TRX_DTVECI <= dDATABASE .AND. TRX->TRX_PAGTO == '2' 
		  
			AADD(aRegistros,{	TRX->TRX_MULTA,;
									TRX->TRX_PLACA,;
									TRX->TRX_CODBEM,;
									NGSEEK("ST9",TRX->TRX_CODBEM,1,'T9_NOME'),;
									TRX->TRX_NUMAIT,;
									TRX->TRX_DTVECI,;
									Transform(TRX->TRX_VALOR,"@E 999,999,999.99")})								
	
		Endif
		dbSelectArea("TRX")
		dbSkip()
	End
	
	If Len(aRegistros) = 0
		ApMsgAlert(STR0019) //"Não existem dados para enviar o workflow!"
		Return .t.
	EndIf 
	If ExistBlock("MNTW2051") 
		ExecBlock("MNTW2051",.F.,.F.,{aRegistros})
		Return lRetu		
	Else
	
		aSORT(aRegistros,,,{|x,y| Dtos(x[6])+x[1] < Dtos(y[6])+y[1] })

		cMailMsg := '<html>'
		cMailMsg += '<head>'
		cMailMsg += '<meta http-equiv="Content-Language" content="pt-br">'
		cMailMsg += '<meta http-equiv="Content-Type" content="text/html; charset=windows-1252">'
		cMailMsg += '<meta name="GENERATOR" content="Microsoft FrontPage 4.0">'
		cMailMsg += '<meta name="ProgId" content="FrontPage.Editor.Document">'
		cMailMsg += '<title>Documentos Vencidos/A Vencer</title>'
		cMailMsg += '</head>'
		cMailMsg += '<body bgcolor="#FFFFFF">'
		cMailMsg += '<p><b><font face="Arial">'+STR0009+'</font></b></p>'
		cMailMsg += '<div align="left">'
		cMailMsg += '<table border=0 WIDTH=100% cellpadding="2">'
		cMailMsg += '<tr>'
		cMailMsg += '	<td bgcolor="#C0C0C0" align="center" width="40" ><b><font face="Arial" size="2">'+STR0011+'</font></b></td>'
		cMailMsg += '	<td bgcolor="#C0C0C0" align="center" width="40" ><b><font face="Arial" size="2">'+STR0012+'</font></b></td>'
		cMailMsg += '	<td bgcolor="#C0C0C0" align="center" width="110"><b><font face="Arial" size="2">'+STR0013+'</font></b></td>'
		cMailMsg += '	<td bgcolor="#C0C0C0" align="center" width="85" ><b><font face="Arial" size="2">'+STR0014+'</font></b></td>'
		cMailMsg += '	<td bgcolor="#C0C0C0" align="center" width="85" ><b><font face="Arial" size="2">'+STR0015+'</font></b></td>'
		cMailMsg += '	<td bgcolor="#C0C0C0" align="center" width="75" ><b><font face="Arial" size="2">'+STR0016+'</font></b></td>'
		cMailMsg += '	<td bgcolor="#C0C0C0" align="center" width="75" ><b><font face="Arial" size="2">'+STR0017+'</font></b></td>'
		cMailMsg += '</tr>'
		cMailMsg += '</u>'
		For i := 1 To Len(aRegistros)
			cMailMsg += '<tr>'
			cMailMsg += '	<td bgcolor="#EEEEEE" align="center" width="40" ><b><font face="Arial" size="1">'+aRegistros[i,1]+'</font></b></td>'
			cMailMsg += '	<td bgcolor="#EEEEEE" align="center" width="40" ><b><font face="Arial" size="1">'+aRegistros[i,2]+'</font></b></td>'
			cMailMsg += '	<td bgcolor="#EEEEEE" align="center" width="110"><b><font face="Arial" size="1">'+aRegistros[i,3]+'</font></b></td>'
			cMailMsg += '	<td bgcolor="#EEEEEE" align="center" width="85" ><b><font face="Arial" size="1">'+aRegistros[i,4]+'</font></b></td>'
			cMailMsg += '	<td bgcolor="#EEEEEE" align="center" width="85" ><b><font face="Arial" size="1">'+aRegistros[i,5]+'</font></b></td>'
			cMailMsg += '	<td bgcolor="#EEEEEE" align="center" width="75" ><b><font face="Arial" size="1">'+DtoC(aRegistros[i,6])+'</font></b></td>'
			cMailMsg += '	<td bgcolor="#EEEEEE" align="center" width="75" ><b><font face="Arial" size="1">'+aRegistros[i,7]+'</font></b></td>'
			cMailMsg += '</tr>'
		Next i
		cMailMsg += '</table>'
		cMailMsg += '</div>'
		cMailMsg += '<U>'
		cMailMsg += '<br><hr>'
		cMailMsg += '</body>'
		cMailMsg += '</html>'
	
		cEmail		:= cEmailTAB
		
		If lUPD87 .And. !Empty(cEmail)
			cEMAIL_All 		:= cEmail
		ElseIf !Empty(cCntEmail)
			cEMAIL_All 		:= cCntEmail
		Else
			ShowHelpDlg(STR0022, {STR0026 + STR0023 + (IIF(lUPD87, STR0024 + ".", "."))}, 2, {STR0025}, 1)//"Destinatário do E-mail não informado."##" Favor, verificar parâmetro MV_RELACNT"##" ou se o funcionário possui E-mail cadastrado no sistema."##"Envio de E-mail cancelado!"
		EndIf
		
		If Empty(cSmtp)
			MsgInfo(STR0027 + STR0025) //"Servidor SMTP não informado! Favor, verificar parâmetro MV_RELSERV."##" Envio do e-mail cancelado!"
			Return .F.
		EndIf
		
		If lAutentica .And. Empty(cConta)
			MsgInfo(STR0020 + STR0021 + STR0025) //"Verifique os parâmetros de configuração: "##"MV_RELAUSR e MV_RELAUTH."##" Envio do e-mail cancelado!"
			Return .F.
		EndIf
		
		//Função de envio de WorkFlow
		lRetu := NGSendMail(, cEMAIL_All,,, cAssunto,, cMailMsg )
		
		If lRetu
			MsgInfo(STR0018) //"Workflow enviado!"
		EndIf
	
	EndIf

Return lRetu
