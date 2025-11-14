#INCLUDE "MNTW210.ch"
#INCLUDE "RWMAKE.CH" 
#INCLUDE "PROTHEUS.CH"   
#INCLUDE "TOPCONN.CH"  

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTW210
Workflow - Garantias Vencidas/A Vencer

@type function

@source MNTW210.prw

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

@sample MNTW210()

@return Lógico
/*/
//---------------------------------------------------------------------
Function MNTW210(_cMV_PAR)
	private cIniFile := GetAdv97()
	private cCodEmp  := ""
	private cCodFil  := ""
	Private cPerg := "MNW210"
	Private aPerg   :={}
	Private cMV_PAR01, cMV_PAR02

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

		//Nao consome licensas
		RPCSetType(3)
	
		//Abre empresa/filial/modulo/arquivos
		RPCSetEnv(cCodEmp,cCodFil,"","","MNT","",{"TSK","SRA","ST1","ST9"})

		//Faz a chamada da funcao para inciar o processo de exportacao dos dados
		conout(" ")
		conout(STR0005) //"Iniciando o Workflow"
		conout("=======================================================")
		conout(STR0006+":"+dtoc(MsDate())+" "+STR0007+": "+Time()) //"Data"###"Hora"
		cMV_PAR01 := STOD(_cMV_PAR[1])
		cMV_PAR02 := STOD(_cMV_PAR[2])
		MNTW210F()
		conout("=======================================================")
	Else
		DbSelectArea("SX1")
	
		DbSetOrder(01)
		If !Dbseek(cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"01")
			AAdd(aPerg, {STR0019,"D",08,0,"VALDT(MV_PAR01) .and. If((MV_PAR01)>(dDataBase),.F.,.T.)","","G","","","","","","",STR0019,STR0019})
			AAdd(aPerg, {STR0020,"D",08,0,"If ((MV_PAR02) < (MV_PAR01),.F.,.T.)","","G","","","","","","",STR0020,STR0020})
			NgChkSx1(cPerg,aPerg)
		EndIf
	
		// Corrige SX1. Elynton ss.: 017312;
		MNT210CSX1()

		If !Pergunte(cPerg,.t.)
			Return
		EndIf
		cMV_PAR01 := MV_PAR01
		cMV_PAR02 := MV_PAR02

		MNTW210F()
	EndIf

Return  .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTW210F
Envio do Workflow

@type function

@source MNTW210.prw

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

@sample MNTW210F()

@return Lógico
/*/
//---------------------------------------------------------------------
Function MNTW210F()
	
	Local lRetu			:= .T.       
	Local aRegistros	:= {}
	Local i				:= 0
	Local cMailMsg		:= ""
	Local cEmail		:= ""
	Local cEMAIL_All	:= ""
	Local cAssunto		:= dtoc(MsDate()) + " - " + STR0009 //"Garantias Vencidas/A Vencer"
	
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
	
	dbSelectArea("ST9")
	dbSetOrder(01)
	dbGoTop()
	dbSeek(xFilial("ST9"))
	While !Eof() .AND. ST9->T9_FILIAL == xFilial("ST9")
		If !Empty(ST9->T9_DTGARAN) .AND. ST9->T9_DTGARAN >= cMV_PAR01 .AND. ST9->T9_DTGARAN <= cMV_PAR02	  		
			AADD(aRegistros,{	ST9->T9_CODBEM,;
									ST9->T9_NOME,;
									ST9->T9_DTCOMPR,;
									ST9->T9_PRGARAN,;
									NGRETSX3BOX("T9_UNGARAN",ST9->T9_UNGARAN),;
									ST9->T9_DTGARAN,;
									ST9->T9_DTINSTA})								
		Endif
		
		dbSelectArea("ST9")
		dbSkip()
	End
	
	If Len(aRegistros) = 0
		ApMsgAlert(STR0017) //"Não existem dados para enviar o workflow!"
		Return .t.
	EndIf
	If ExistBlock("MNTW2101") 
		ExecBlock("MNTW2101",.F.,.F.,{aRegistros})
		Return lRetu		
	Else
		aSORT(aRegistros,,,{|x,y| Dtos(x[6])+x[1] < Dtos(y[6])+y[1] })
		
		cMailMsg := '<html>'
		cMailMsg += '	<head>'
		cMailMsg += '		<meta http-equiv="Content-Language" content="pt-br">'
		cMailMsg += '		<meta http-equiv="Content-Type" content="text/html; charset=windows-1252">'
		cMailMsg += '		<meta name="GENERATOR" content="Microsoft FrontPage 4.0">'
		cMailMsg += '		<meta name="ProgId" content="FrontPage.Editor.Document">'
		cMailMsg += '		<title>Documentos Vencidos/A Vencer</title>'
		cMailMsg += '	</head>'
		cMailMsg += '	<body bgcolor="#FFFFFF">'
		cMailMsg += '		<p><b><font face="Arial">'+STR0009+'</font></b></p>'
		cMailMsg += '		<div align="left">'
		cMailMsg += '			<table border=0 WIDTH=100% cellpadding="2">'
		cMailMsg += '				<tr>'
		cMailMsg += '					<td bgcolor="#C0C0C0" align="center" width="60"><b><font face="Arial" size="2">'+STR0013+'</font></b></td>'
		cMailMsg += '					<td bgcolor="#C0C0C0" align="center" width="135" ><b><font face="Arial" size="2">'+STR0014+'</font></b></td>'
		cMailMsg += '					<td bgcolor="#C0C0C0" align="center" width="85" ><b><font face="Arial" size="2">'+STR0011+'</font></b></td>'
		cMailMsg += '					<td bgcolor="#C0C0C0" align="center" width="85" ><b><font face="Arial" size="2">'+STR0018+'</font></b></td>'
		cMailMsg += '					<td bgcolor="#C0C0C0" align="center" width="85" ><b><font face="Arial" size="2">'+STR0015+'</font></b></td>'
		cMailMsg += '					<td bgcolor="#C0C0C0" align="center" width="85" ><b><font face="Arial" size="2">'+STR0012+'</font></b></td>'
		cMailMsg += '				</tr>'
		cMailMsg += '				</u>'
		
		For i := 1 to Len(aRegistros)
			cMailMsg += '				<tr>'
			cMailMsg += '					<td bgcolor="#EEEEEE" align="center" width="60"><b><font face="Arial" size="1">'+aRegistros[i,1]+'</font></b></td>'
			cMailMsg += '					<td bgcolor="#EEEEEE" align="center" width="135" ><b><font face="Arial" size="1">'+aRegistros[i,2]+'</font></b></td>'
			cMailMsg += '					<td bgcolor="#EEEEEE" align="center" width="85" ><b><font face="Arial" size="1">'+DtoC(aRegistros[i,3])+'</font></b></td>'
			cMailMsg += '					<td bgcolor="#EEEEEE" align="center" width="85" ><b><font face="Arial" size="1">'+DtoC(aRegistros[i,7])+'</font></b></td>'
			cMailMsg += '					<td bgcolor="#EEEEEE" align="center" width="75" ><b><font face="Arial" size="1">'+Alltrim(Str(aRegistros[i,4]))+' - '+Alltrim(aRegistros[i,5])+'</font></b></td>'
			cMailMsg += '					<td bgcolor="#EEEEEE" align="center" width="75" ><b><font face="Arial" size="1">'+DtoC(aRegistros[i,6])+'</font></b></td>'
			cMailMsg += '				</tr>'
		Next i
		
		cMailMsg += '			</table>'
		cMailMsg += '		</div>'
		cMailMsg += '		<U>'
		cMailMsg += '		<br><hr>'
		cMailMsg += '	</body>'
		cMailMsg += '</html>'
		
		cEmail		:= NGEmailTSK('',{'1','6'})
		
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
			MsgInfo(STR0028 + STR0021 + STR0025) //"Verifique os parâmetros de configuração: "##"MV_RELAUSR e MV_RELAUTH."##" Envio do e-mail cancelado!"
			Return .F.
		EndIf
		
		//Função de envio de WorkFlow
		lRetu := NGSendMail(, cEMAIL_All,,, cAssunto,, cMailMsg )
		
		If lRetu
			MsgInfo(STR0016) //"Workflow enviado!"
		EndIf
	EndIf

Return lRetu

//---------------------------------------------------------------------
/*/{Protheus.doc} NGEmailTSK
Retorna os emails dos responsaveis de acordo com parametros

@type function

@source MNTW210.prw

@author Marcos Wagner Junior
@since 01/02/2010

	Nota: Atualizado para utilização da função de envio de workflow 
	NGSendMail() pois o antigo processo TMailMessage() estava gerando 
	problemas recorrentes.
	@author Rodrigo Luan Backes
	@since 05/09/2016
	@author Bruno Lobo de Souza
	@since 05/09/2016
	S.S.: 028780

@sample NGEmailTSK()

@return Lógico
/*/
//---------------------------------------------------------------------
Function NGEmailTSK(_cEmailPAR,_aProcesso)
	Local nI, aOldArea := GetArea()
	Local _cEmailSRA := '', _cEmailTSK := '', _cProcesso := ''
	Local cNgMntRh := AllTrim(GetMv("MV_NGMNTRH"))
	Local lUPD87 := NGCADICBASE("TSK_TIPUSE","A","TSK",.F.)

	If lUPD87
		_cEmailPAR := NgEmailWF("1","MNTW210")
	Else
		For nI := 1 to Len(_aProcesso)
			If nI <> 1
				_cProcesso += " .OR. "
			Endif
			_cProcesso += " TSK->TSK_PROCES == '"+_aProcesso[nI]+"' "
		Next
	
		dbSelectArea("TSK")
		dbSetOrder(1)
		dbSeek(xFilial("TSK")+cFilAnt)
		While !Eof() .And. xFilial("TSK") == TSK->TSK_FILIAL .And. TSK->TSK_FILMS == cFilAnt
			If &(_cProcesso) //TSK->TSK_PROCES == '3' .OR. TSK->TSK_PROCES == '6'
				_cEmailSRA := ""
	
				If cNgMntRh $ "SX"
					DbSelectArea("SRA")
					DbSetOrder(01)
					If Dbseek(xfilial("SRA")+TSK->TSK_CODFUN)
						If !Empty(SRA->RA_EMAIL)
							_cEmailSRA:=AllTrim(SRA->RA_EMAIL)
						EndIf
					EndIf
				Else
					DbSelectArea("ST1")
					DbSetOrder(01)
					If Dbseek(xfilial("ST1")+TSK->TSK_CODFUN)
						If !Empty(ST1->T1_EMAIL)
							cEmail:=AllTrim(ST1->T1_EMAIL)
						EndIf
					EndIf
				Endif
	
				If Empty(_cEmailTSK)
					If !Empty(_cEmailSRA)
						_cEmailTSK := AllTrim(_cEmailSRA)
					EndIf
				Else
					If !Empty(_cEmailSRA)
						_cEmailTSK := _cEmailTSK+";"+AllTrim(_cEmailSRA)
					EndIf
				Endif
			Endif
	
			dbSelectArea("TSK")
			dbSkip()
		End
	
		If Empty(_cEmailPAR)
			If !Empty(_cEmailTSK)
				_cEmailPAR := AllTrim(_cEmailTSK)
			EndIf
		Else
			If !Empty(_cEmailTSK)
				_cEmailPAR := _cEmailPAR+";"+AllTrim(_cEmailTSK)
			EndIf
		Endif
	EndIf

	RestArea(aOldArea)

Return _cEmailPAR
 
//---------------------------------------------------------------------
/*/{Protheus.doc} MNT210CSX1
Correcao dos parametros (MV_PAR01) e (MV_PAR02)

@type function

@source MNTW210.prw

@author Elynton F. Bazzo
@since 11/12/2012

	Nota: Atualizado para utilização da função de envio de workflow 
	NGSendMail() pois o antigo processo TMailMessage() estava gerando 
	problemas recorrentes.
	@author Rodrigo Luan Backes
	@since 05/09/2016
	@author Bruno Lobo de Souza
	@since 05/09/2016
	S.S.: 028780

@sample MNT210CSX1()

@return Lógico
/*/
//---------------------------------------------------------------------
Function MNT210CSX1()

	Local cPerg := PadR( "MNW210" , Len(SX1->X1_GRUPO) )  //tamanho do campo
            
	DbSelectArea("SX1")
	DbSetOrder( 01 )
	If DbSeek( cPerg+"01" ) .And. SX1->X1_VALID != "VALDT(MV_PAR01) .and. If((MV_PAR01)>(dDataBase),.F.,.T.)"     // De data
		RecLock( "SX1",.F. )
		SX1->X1_VALID := "VALDT(MV_PAR01) .and. If((MV_PAR01)>(dDataBase),.F.,.T.)"
		MsUnlock( "SX1" )
	EndIf

	If DbSeek( cPerg+"02" ) .And. SX1->X1_VALID != "If ((MV_PAR02) < (MV_PAR01),.F.,.T.)"  // Ate data
		RecLock( "SX1",.F. )
		SX1->X1_VALID := "If ((MV_PAR02) < (MV_PAR01),.F.,.T.)"
		MsUnlock( "SX1" )
	EndIf

Return
