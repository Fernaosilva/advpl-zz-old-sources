#INCLUDE "MNTW200.ch"
#INCLUDE "RWMAKE.CH" 
#INCLUDE "PROTHEUS.CH"   
#INCLUDE "TOPCONN.CH"  

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTW200
Workflow - Documentos Vencidos/A Vencer

@type function

@source MNTW200.prx

@author Marcos Wagner Junior
@since 13/08/2008

	Nota: Atualizado para utilização da função de envio de workflow 
	NGSendMail() pois o antigo processo TMailMessage() estava gerando 
	problemas com as tabelas compartilhadas.
	@author Rodrigo Luan Backes
	@since 15/08/2016
	S.S.: 028323

@sample MNTW200()

@return Lógico
/*/
//---------------------------------------------------------------------
Function MNTW200()
 
private cIniFile := GetAdv97()
private cCodEmp  := ""
private cCodFil  := ""   
Private cARQ1, aVETINR  := {}
Private cEmailTAB := ""
Private cEmailSRA := ""
Private cEmailPAR := ""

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
   
   RPCSetType(3)

   //Abre empresa/filial/modulo/arquivos
   RPCSetEnv(cCodEmp,cCodFil,"","","MNT","",{"ST9"})
   
   //Pega os e-mail cadastrado na Tabela TSK
   cEmailTAB := MNTW200EM() 
   cEmailPAR := AllTrim(GetMv("MV_NGRESDO"))

   //Faz a chamada da funcao para inciar o processo de exportacao dos dados
	conout(" ")
	conout(STR0005) //"Iniciando o Workflow"
	conout("=======================================================")
	conout(STR0006+":"+dtoc(MsDate())+" "+STR0007+": "+Time()) //"Data"###"Hora"
	//Processa({ || MNTW200F()}) //WorkFlow
	MNTW200F()
   conout("=======================================================")
Else
	//Pega os e-mail cadastrado na Tabela TSK
	cEmailTAB := MNTW200EM()
	cEmailPAR := AllTrim(GetMv("MV_NGRESDO"))
	//Processa({ || MNTW200F()}) //WorkFlow
	MNTW200F()
EndIf

Return  .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTW200F
Envio do Workflow

@type function

@source MNTW200.prx

@author Marcos Wagner Junior
@since 13/08/2008

	Nota: Atualizado para utilização da função de envio de workflow 
	NGSendMail() pois o antigo processo TMailMessage() estava gerando 
	problemas com as tabelas compartilhadas.
	@author Rodrigo Luan Backes
	@since 15/08/2016
	S.S.: 028323

@sample MNTW200F()

@return Lógico
/*/
//---------------------------------------------------------------------
Function MNTW200F()
	
	Local aArea			:= GetArea()
	Local cSmtp			:= GetNewPar("MV_RELSERV", "") 	//Servidor SMTP
	Local cConta		:= GetNewPar("MV_RELAUSR","") 	// Usuário para autenticação no servidor de e-mail
	Local cCntEmail		:= GetNewPar("MV_RELACNT","")	// Conta de e-mail do usuário no servidor de e-mail
	Local lAutentica	:= GetNewPar("MV_RELAUTH",.F.)	// Autenticação (Sim/Não) 
	Local nSmtpPort		:= GetNewPar("MV_PORSMTP",0)	// Porta Servidor SMTP
	
	Local cArquivo		:= "MNTW200.htm"
	Local cDir			:= Alltrim(GetMV("MV_WFDIR"))
	
	Local cAssunto   	:= dtoc(MsDate())+" - "+STR0009 //"Documentos Vencidos/A Vencer"
	Local i 			:= 0
	Local aRegistros 	:= {}
	Local lUPD87		:= NGCADICBASE("TSK_TIPUSE","A","TSK",.F.)
	
	Local nPos			:= 0 
	Local cEMAIL_All	:= ""
	Local lEmailRet		:= .T.
	
	If (nPos := At(":",cSmtp)) <> 0
		nSmtpPort		:= Val( SubStr( cSmtp, nPos+1, Len( cSmtp ) ) )
		cSmtp			:= SubStr( cSmtp, 1, nPos-1 )
	EndIf

	//Coloco a barra no final do parametro do diretorio
	If Substr(cDir,Len(cDir),1) != "\"
		cDir += "\"
	Endif
	
	//Verifico se existe o arquivo de workflow
	If !File(cDir+cArquivo)
		MsgInfo(">>> "+STR0008+" "+cDir+cArquivo) //"Nao foi encontrado o arquivo"
		Return .F.
	Endif
	
	dbSelectArea("TS2")
	dbSetOrder(01)
	dbSeek(xFilial("TS2"))
	dbGoTop()
	While !Eof()
		If TS2->TS2_FILIAL == xFilial("TS2")
			dbSelectArea("TS0")
			dbSetOrder(01)
			dbSeek(xFilial("TS0")+TS2->TS2_DOCTO)
			If Empty(TS2->TS2_DTPGTO) .AND. Empty(TS2->TS2_NOTFIS) .AND. TS2->TS2_DTVENC <= dDATABASE	
				AADD(aRegistros,{	TS2->TS2_PLACA,;
									TS2->TS2_CODBEM,;
									NGSEEK("ST9",TS2->TS2_CODBEM,1,'T9_NOME'),;
									TS2->TS2_DOCTO,;
									TS0->TS0_NOMDOC,;
									TS2->TS2_DTVENC,;
									TS2->TS2_PARCEL,;
									Transform(TS2->TS2_VALOR,"@E 999,999.99")})
			EndIf
		EndIf
		dbSelectArea("TS2")
		dbSkip()
	End
	
	If Len(aRegistros) = 0
		ApMsgAlert(STR0019) //"Não existem dados para enviar o workflow!"
		Return .t.
	EndIf
	
	If ExistBlock("MNTW2001") 
		ExecBlock("MNTW2001",.F.,.F.,{aRegistros})
		Return lRetu 
	Else	
		aSORT(aRegistros,,,{|x,y| Dtos(x[6])+x[1] < Dtos(y[6])+y[1] })
		                                                              		
		//Inicia o processo
		cMailMsg := '<html>'
		cMailMsg += '<head>'
		cMailMsg += '<meta http-equiv="Content-Language" content="pt-br">'
		cMailMsg += '<meta http-equiv="Content-Type" content="text/html; charset=windows-1252">'
		cMailMsg += '<meta name="GENERATOR" content="Microsoft FrontPage 4.0">'
		cMailMsg += '<meta name="ProgId" content="FrontPage.Editor.Document">'
		cMailMsg += '<title>Aviso sobre Solicitação de Serviços</title>'
		cMailMsg += '</head>'
		cMailMsg += '<body bgcolor="#FFFFFF">'
		cMailMsg += '<table border=0 WIDTH=100% cellpadding="1">'
		cMailMsg += '<tr>'
		cMailMsg += '   <td bgcolor="#C0C0C0" align="left"><b><font face="Arial" size="2">'+STR0011+'</font></b></td>' //"Proxima Manutencao"
		cMailMsg += '   <td bgcolor="#C0C0C0" align="left"><b><font face="Arial" size="2">'+STR0012+'</font></b></td>'   //"Bem"
		cMailMsg += '   <td bgcolor="#C0C0C0" align="left"><b><font face="Arial" size="2">'+STR0013+'</font></b></td>'   //"Nome do Bem"
		cMailMsg += '   <td bgcolor="#C0C0C0" align="left"><b><font face="Arial" size="2">'+STR0014+'</font></b></td>'   //"Centro Custo"
		cMailMsg += '   <td bgcolor="#C0C0C0" align="left"><b><font face="Arial" size="2">'+STR0013+'</font></b></td>'   //"Nome do C.C"
		cMailMsg += '   <td bgcolor="#C0C0C0" align="left"><b><font face="Arial" size="2">'+STR0015+'</font></b></td>'   //"Servico"
		cMailMsg += '   <td bgcolor="#C0C0C0" align="left"><b><font face="Arial" size="2">'+STR0016+'</font></b></td>'   //"Nome do Servico"
		cMailMsg += '   <td bgcolor="#C0C0C0" align="left"><b><font face="Arial" size="2">'+STR0017+'</font></b></td>' //"Sequencia"
		cMailMsg += '</tr>'
		
		ProcRegua(Len(aRegistros))
		
		For i := 1 to Len(aRegistros)
			IncProc()
			cMailMsg += '<tr>'
			cMailMsg += '   <td bgcolor="#EEEEEE" align="left"><font face="Arial" size="1">'+aRegistros[i,1]+'</font></td>'
			cMailMsg += '   <td bgcolor="#EEEEEE" align="left"><font face="Arial" size="1">'+aRegistros[i,2]+'</font></td>'
			cMailMsg += '   <td bgcolor="#EEEEEE" align="left"><font face="Arial" size="1">'+aRegistros[i,3]+'</font></td>'
			cMailMsg += '   <td bgcolor="#EEEEEE" align="left"><font face="Arial" size="1">'+aRegistros[i,4]+'</font></td>'
			cMailMsg += '   <td bgcolor="#EEEEEE" align="left"><font face="Arial" size="1">'+aRegistros[i,5]+'</font></td>'
			cMailMsg += '   <td bgcolor="#EEEEEE" align="left"><font face="Arial" size="1">'+DTOC(aRegistros[i,6])+'</font></td>'
			cMailMsg += '   <td bgcolor="#EEEEEE" align="left"><font face="Arial" size="1">'+aRegistros[i,7]+'</font></td>'
			cMailMsg += '   <td bgcolor="#EEEEEE" align="left"><font face="Arial" size="1">'+aRegistros[i,8]+'</font></td>'
			cMailMsg += '</tr>'
		Next
		
		cMailMsg += '</table>'
		cMailMsg += '<br><hr>'
		cMailMsg += '</body>'
		cMailMsg += '</html>'
		
	EndIf
	
	If lUPD87 .And. !Empty(cEmailTAB)
		cEMAIL_All 		:= cEmailTAB
	ElseIf !Empty(cCntEmail)
		cEMAIL_All 		:= cCntEmail
	Else
		ShowHelpDlg(STR0028, {STR0026 + STR0022 + (IIF(lUPD87, STR0023 + ".", "."))}, 2, {STR0024}, 1)//"Destinatário do E-mail não informado."##" Favor, verificar parâmetro MV_RELACNT"##"ou se o funcionário possui E-mail cadastrado no sistema."##"Envio de E-mail cancelado!"
	EndIf
	
	If lAutentica
		// Validação SMTP, se não informado, cancela envio de WF
		If Empty(cSmtp)
			MsgInfo(STR0027 + STR0024) //"Servidor SMTP não informado! Favor, verificar parâmetro MV_RELSERV."##" Envio do e-mail cancelado!"
			Return .F.
		EndIf
		
		If Empty(cConta)
			MsgInfo(STR0020 + STR0021 + STR0024) //"Verifique os parâmetros de configuração: MV_RELAUSR e MV_RELAUTH."##" Envio do e-mail cancelado!"
			Return .F.
		EndIf
	EndIf
	
	//Função de envio de WorkFlow
	lEmailRet := NGSendMail( , cEMAIL_All + Chr(59) , , , OemToAnsi( cAssunto ) , , cMailMsg )
	
	If lEmailRet
		MsgInfo(STR0009 + STR0029 + ": " + cEMAIL_All + "!") //"Documentos Vencidos/A Vencer"##" enviados para"
	Endif

Return lEmailRet

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTW200EM
Busca e-mail na tabela TSK

@type static function

@source MNTW200.prx

@author Tainã Alberto Cardoso
@since 15/10/2015
	
	Nota: Atualizado para utilização da função de envio de workflow 
	NGSendMail() pois o antigo processo TMailMessage() estava gerando 
	problemas com as tabelas compartilhadas.
	@author Rodrigo Luan Backes
	@since 15/08/2016
	S.S.: 028323

@sample MNTW200EM()

@return Lógico
/*/
//---------------------------------------------------------------------
Static Function MNTW200EM()

	Local lUPD87 := NGCADICBASE("TSK_TIPUSE","A","TSK",.F.)
	Local cEmailSRA := "", cEmailTAB := ""
	
	If !lUPD87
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
	Else
		cEmailTAB := NgEmailWF("5","MNTW200")
	EndIf

Return cEmailTAB