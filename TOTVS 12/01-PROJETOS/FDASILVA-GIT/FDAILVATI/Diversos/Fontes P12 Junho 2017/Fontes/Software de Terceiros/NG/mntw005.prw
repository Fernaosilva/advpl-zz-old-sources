#INCLUDE "mntw005.ch"
#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

#DEFINE _nVERSAO 1 //Versao do fonte

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTW005
Programa para exportar dados para gerar workflow com alerta de
tendencia de falhas de bens.

@type function

@source MNTW005.prw

@author Ricardo Dal Ponte
@since 04/09/2006

	Nota: Atualizado para utilização da função de envio de workflow
	NGSendMail() pois o antigo processo TMailMessage() estava gerando
	problemas recorrentes.
	@author Rodrigo Luan Backes
	@since 01/09/2016
	S.S.: 028780

@sample MNTW005()

@return Lógico
/*/
//---------------------------------------------------------------------
Function MNTW005()

	Local lAMBIE   := .F.
	Local cIniFile := GetAdv97()
	Local cCodEmp  := ""
	Local cCodFil  := ""

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Armazena variaveis p/ devolucao (NGRIGHTCLICK) 						  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)

	//checa se parametro de irregularidade "MV_NGTNDFL" esta habilidado
	If !NGCHKIRREG(2)
		NGRETURNPRM(aNGBEGINPRM)
		Return .t.
	EndIf

	Private aVETINR  := {}

	Private cMailMsg := ""

	Private cTRB
	Private oTmpTRB

	If !MNTW005TRB()
		dbSelectArea(cTRB)
		Set Filter To

		dbSelectArea("STJ")
		Set Filter To

		dbSelectArea("STS")
		Set Filter To

		DbSelectArea("TP8")
		Set Filter To

		DbSelectArea("TP0")
		Set Filter To

		DbSelectArea("TPT")
		Set Filter To

		NGRETURNPRM(aNGBEGINPRM)
		Return .t.
	EndIf

	//Abre tabelas necessarias
	If !(Type("oMainWnd")=="O")

		lAMBIE  := .T.
		cCodEmp := GetPvProfString("ONSTART",STR0001,"",cInIfile) //"Empresa"
		cCodFil := GetPvProfString("ONSTART",STR0002 ,"",cInIfile) //"Filial"

		conout(STR0003+cCodEmp)  //"Empresa: "
		conout(STR0004+cCodFil)  //"Filial.: "
		conout(" ")

		If cCodEmp == '-1' .Or. cCodFil == '-1'
			cEcho := MsgUserLog(STR0005,STR0006)  //"Configuração invalida de Filial"###"Verificar Empresa/Filial nos Jobs"
			conout(cEcho)
			NGRETURNPRM(aNGBEGINPRM)
			Return .f.
		Endif

		RPCSetType(3)

		//Abre empresa/filial/modulo/arquivos
		RPCSetEnv(cCodEmp,cCodFil,"","","MNT","",{"ST9"})

		//Faz a chamada da funcao para inciar o processo de exportacao dos dados
		conout(" ")
		conout(STR0007) //"Iniciando o Workflow"
		conout("=======================================================")
		conout(STR0008+dtoc(MsDate())+STR0009+Time()) //### //"Data: "###" Hora: "
		MNTW005F() //WorkFlow de Controle de Qualidade
		conout("=======================================================")
	Else
		MNTW005F()
	EndIf

	dbSelectArea(cTRB)
	Set Filter To

	dbSelectArea("STJ")
	Set Filter To

	dbSelectArea("STS")
	Set Filter To

	DbSelectArea("TP8")
	Set Filter To

	DbSelectArea("TP0")
	Set Filter To

	DbSelectArea("TPT")
	Set Filter To

	oTmpTRB:Delete()

	NGRETURNPRM(aNGBEGINPRM)

Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTW005F
Programa para exportar dados para gerar workflow com alerta de
tendencia de falhas de bens.

@type function

@source MNTW005.prw

@author Ricardo Dal Ponte
@since 04/09/2006

	Nota: Atualizado para utilização da função de envio de workflow
	NGSendMail() pois o antigo processo TMailMessage() estava gerando
	problemas recorrentes.
	@author Rodrigo Luan Backes
	@since 01/09/2016
	S.S.: 028780

@sample MNTW005F()

@return Lógico
/*/
//---------------------------------------------------------------------
Function MNTW005F()

	Local i,x,y
	Local lRetu			:= .T.
	Local cEmailPAR		:= ""
	Local cArquivo		:= "MNTW005_01.htm"
	Local cDir			:= Alltrim(GetMV("MV_WFDIR"))
	Local aRegistros	:= {}
	Local aArea			:= GetArea()
	Local cSmtp			:= GetNewPar("MV_RELSERV", "") 	// Servidor SMTP
	Local cConta		:= GetNewPar("MV_RELAUSR","") 	// Usuário para autenticação no servidor de e-mail
	Local cCntEmail		:= GetNewPar("MV_RELACNT","")	// Conta de e-mail do usuário no servidor de e-mail
	Local lAutentica	:= GetNewPar("MV_RELAUTH",.F.)	// Autenticação (Sim/Não)
	Local nSmtpPort		:= GetNewPar("MV_PORSMTP",0)	// Porta Servidor SMTP

	Local cAssunto   	:= dtoc(MsDate())+" - "+STR0011 //"Alerta de Tendencias de Falhas"
	//Verifica se o update 87 referente ao Roadmap 2013/14 - Item 32 já foi executado.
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
		Msgstop(STR0010+cDir+cArquivo) //">>> Nao foi encontrado o arquivo "
		Return .F.
	Endif

	dbSelectArea(cTRB)
	SET FILTER TO (cTRB)->QUANTI >= (cTRB)->QTDALE
	dbGoTop()

	While !Eof()

		AADD(aRegistros,{STR0012,; //"BEM: "
		(cTRB)->CODBEM,;
			(cTRB)->NOMBEM,;
			STR0013,;  //"CENTRO DE CUSTO: "
		(cTRB)->CCUSTO,;
			(cTRB)->NCUSTO,;
			STR0014,;  //"CENTRO DE TRABALHO: "
		(cTRB)->CENTRAB,;
			(cTRB)->NOMTRAB,;
			STR0015,;  //"IRREGULARIDADE: "
		(cTRB)->CODIRE,;
			(cTRB)->NOMIRE,;
			STR0016,;  //"QUANTIDADE OCORRENCIAS: "
		(cTRB)->QUANTI,;
			STR0017,;  //"PERIODO DE ANALISE: "
		(cTRB)->DTLIMT,;
			STR0018,;  //"  ATE  "
		dDataBase })

		dbSelectArea(cTRB)
		Dbskip()
	End

	If Len(aRegistros) > 0
		//Inicio o processo
		If ExistBlock("MNTW0051")
			ExecBlock("MNTW0051",.F.,.F.,{aRegistros})
			Return lRetu
		Else

			If lUPD87
				cEMAIL_All := NgEmailWF("1","MNTW005")
			Else
				cEMAIL_All := W005EMAIL("MNTW005")
			EndIf

			cMailMsg := '<html>'
			cMailMsg += '<head>'
			cMailMsg += '<meta http-equiv="Content-Language" content="pt-br">'
			cMailMsg += '<meta http-equiv="Content-Type" content="text/html; charset=windows-1252">'
			cMailMsg += '<meta name="GENERATOR" content="Microsoft FrontPage 4.0">'
			cMailMsg += '<meta name="ProgId" content="FrontPage.Editor.Document">'
			cMailMsg += '<title>Aviso sobre Solicitação de Serviços</title>'
			cMailMsg += '</head>'

			cMailMsg += '<body bgcolor="#FFFFFF">'

			cMailMsg += '<p><b><font face="Arial"> ' + STR0011 + '</font></b></p>'
			For i := 1 to Len(aRegistros)
				cMailMsg += '</u>'
				cMailMsg += '<tr>'
				cMailMsg += '   <table border=0 WIDTH=100% cellpadding="1">'
				cMailMsg += '     <tr>'
				cMailMsg += '        <td bgcolor="#C0C0C0" align="left" width="100%" height="5"><b><font face="Arial" size="2">' + aRegistros[i,1] + '</font> <font face="Arial" size="2">' + aRegistros[i,2] + ' - ' + aRegistros[i,3] + '</font></b></td>'

				cMailMsg += '     <tr>'
				cMailMsg += '        <td bgcolor="#EEEEEE" align="left" width="100%" height="5"><font face="Arial" size="1">' + aRegistros[i,4] + '</font> <font face="Arial" size="1">' + aRegistros[i,5] + ' - ' + aRegistros[i,6] + '</font></td>'

				cMailMsg += '     <tr>'
				cMailMsg += '        <td bgcolor="#EEEEEE" align="left" width="100%" height="5"><font face="Arial" size="1">' + aRegistros[i,7] + '</font> <font face="Arial" size="1">' + aRegistros[i,8] + ' - ' + aRegistros[i,9] + '</font></td>'

				cMailMsg += '     <tr>'
				cMailMsg += '        <td bgcolor="#EEEEEE" align="left" width="100%" height="5"><font face="Arial" size="1">' + aRegistros[i,10] + '</font> <font face="Arial" size="1">' + aRegistros[i,11] + ' - ' + aRegistros[i,12] + '</font></td>'

				cMailMsg += '     <tr>'
				cMailMsg += '        <td bgcolor="#EEEEEE" align="left" width="100%" height="5"><font face="Arial" size="1">' + aRegistros[i,13] + '</font> <font face="Arial" size="1">' + cValToChar(aRegistros[i,14]) + '</font></td>'

				cMailMsg += '     <tr>'
				cMailMsg += '        <td bgcolor="#EEEEEE" align="left" width="100%" height="5"><font face="Arial" size="1">' + aRegistros[i,15] + '</font> <font face="Arial" size="1">' + dToC(aRegistros[i,16]) + '</font><font face="Arial" size="1">' + aRegistros[i,17] + '</font> <font face="Arial" size="1">' +  dToC(aRegistros[i,18]) + '</font></td>'

				cMailMsg += '     <tr>'
				cMailMsg += '        <td bgcolor=white align="left" width="100%" height="5"><font face="Arial" size="0" color=white> - </font></td>'
			Next i

			cMailMsg += '     </tr>'
			cMailMsg += '     </tr>'
			cMailMsg += '     </tr>'
			cMailMsg += '     </tr>'
			cMailMsg += '     </tr>'
			cMailMsg += '     </tr>'
			cMailMsg += '     </tr>'
			cMailMsg += '   </table>'
			cMailMsg += '</u>'
			cMailMsg += '</tr>'
			cMailMsg += '</div>'

			cMailMsg += '&nbsp;<hr>'
			cMailMsg += '</body>'
			cMailMsg += '</html>'

			If !Empty(cCntEmail) .And. !(AllTrim(cCntEmail) $ cEMAIL_All)
				cEMAIL_All 		:= cCntEmail
			Else
				ShowHelpDlg(STR0028, {STR0026 + STR0023 + (IIF(lUPD87, STR0024 + ".", "."))}, 2, {STR0025}, 1)//"Destinatário do E-mail não informado."##" Favor, verificar parâmetro MV_RELACNT"##"ou se o funcionário possui E-mail cadastrado no sistema."##"Envio de E-mail cancelado!"
			EndIf

			// Validação SMTP, se não informado, cancela envio de WF
			If Empty(cSmtp)
				MsgInfo(STR0027 + STR0025) //"Servidor SMTP não informado! Favor, verificar parâmetro MV_RELSERV."##" Envio do e-mail cancelado!"
				Return .F.
			EndIf

			If lAutentica .And. Empty(cConta)
				MsgInfo(STR0021 + STR0022 + STR0025) //"Verifique os parâmetros de configuração: "##"MV_RELAUSR e MV_RELAUTH."##" Envio do e-mail cancelado!"
				Return .F.
			EndIf

			//Função de envio de WorkFlow
			NGSendMail( , cEMAIL_All + Chr(59) , , , OemToAnsi( cAssunto ) , , cMailMsg )

		EndIf
	Else
		If !(Type("oMainWnd")=="O")
			conout(" ")
			conout("=======================================================")
			conout(STR0020) //"Não foram encontrados registros de Tendencias de Falhas"
			conout("=======================================================")
		Else
			ApMsgAlert(STR0020) //"Não foram encontrados registros de Tendencias de Falhas"
		EndIf
	EndIf

	RestArea(aArea)

Return lRetu

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTW005TRB
GERACAO DE ARQUIVO TEMPORARIO

@type function

@source MNTW005.prw

@author Ricardo Dal Ponte
@since 04/09/2006

	Nota: Atualizado para utilização da função de envio de workflow
	NGSendMail() pois o antigo processo TMailMessage() estava gerando
	problemas recorrentes.
	@author Rodrigo Luan Backes
	@since 01/09/2016
	S.S.: 028780

@sample MNTW005TRB()

@return Lógico
/*/
//---------------------------------------------------------------------
Function MNTW005TRB()
	Local aDBF, cIndR005
	Local nAlerta
	Local dDtLimit1, dDtLimit2
	Local cFilter1 := ""
	Local cFilter2 := ""
	Local cFilter3 := ""

	//criacao arquivo temporario
	//----------------------------------------
	aDBF :={{"CODBEM"  ,"C",16,0},;
			{"NOMBEM"  ,"C",40,0},;
			{"CODIRE"  ,"C",03,0},;
			{"NOMIRE"  ,"C",40,0},;
			{"CCUSTO"  ,"C",09,0},;
			{"NCUSTO"  ,"C",40,0},;
			{"CENTRAB" ,"C",06,0},;
			{"NOMTRAB" ,"C",40,0},;
			{"DTLIMT"  ,"D",08,0},;
			{"QTDALE"  ,"N",08,0},;
			{"QUANTI"  ,"N",08,0}}

	//Variavel recebe GetNextAlias()
	cTRB := GetNextAlias()
	//Intancia classe FWTemporaryTable
	oTmpTRB := FWTemporaryTable():New(cTRB, aDBF)
	//Cria indices
	oTmpTRB:AddIndex("Ind01", {"CODBEM","CODIRE"})
	//Cria a tabela temporaria
	oTmpTRB:Create()

	//----------------------------------------
	nAlerta		:= GetMv("MV_NGALERT")
	dDtLimit1	:= dDataBase - nAlerta

	IF dDtLimit1 = dDataBase
		Return .f.
	EndIf

	//GERACAO PARA ARQUIVO DE ORDEM DE SERVICO
	DbSelectArea("STJ")

	cFilter1 := "STJ->TJ_PLANO = '000000' .And. "  //ST9->T9_CODBEM
	cFilter1 += "STJ->TJ_TERMINO = 'S' .And. "
	cFilter1 += "STJ->TJ_IRREGU <> '"+Space(Len(STJ->TJ_IRREGU))+"' .And.
	cFilter1 += "(DTOS(STJ->TJ_DTMRFIM) >= "+ValToSql(dDtLimit1)+" .And. DTOS(STJ->TJ_DTMRFIM) <= "+ValToSql(dDataBase)+")"

	SET FILTER TO &cFilter1

	DbGotop()
	While !Eof()
		DbSelectArea(cTRB)
		DbSetOrder(01)

		If !Dbseek(STJ->TJ_CODBEM+STJ->TJ_IRREGU)
			(cTRB)->(DbAppend())
			(cTRB)->CODBEM := STJ->TJ_CODBEM
			(cTRB)->NOMBEM := ""
			(cTRB)->CODIRE := STJ->TJ_IRREGU
			(cTRB)->NOMIRE := ""
			(cTRB)->CCUSTO := ""
			(cTRB)->NCUSTO := ""
			(cTRB)->CENTRAB := ""
			(cTRB)->NOMTRAB := ""
			(cTRB)->QUANTI := 0

			DbSelectArea("TP7")
			DbSetOrder(01)

			If Dbseek(xFilial()+STJ->TJ_IRREGU)
				If TP7->TP7_UNDTMP == "1"
					//Unidade de Dias
					dDtLimit2 := dDataBase - (TP7->TP7_QTDTMP)
				ElseIf TP7->TP7_UNDTMP == "2"
					//Unidade de Mes
					dDtLimit2 := dDataBase - (TP7->TP7_QTDTMP * 30)
				ElseIf TP7->TP7_UNDTMP == "3"
					//Unidade de Ano
					dDtLimit2 := dDataBase - (TP7->TP7_QTDTMP * 365)
				EndIf

				(cTRB)->QTDALE := TP7->TP7_QTDALE
				(cTRB)->NOMIRE := TP7->TP7_NOME
				(cTRB)->DTLIMT := dDtLimit2
			EndIf
		EndIf

		If STJ->TJ_DTMRFIM >= (cTRB)->DTLIMT
			(cTRB)->QUANTI := (cTRB)->QUANTI + 1
		EndIf

		DbSelectArea("STJ")
		DbSkip()
	End

	//GERACAO PARA ARQUIVO DE ORDEM DE SERVICO - HISTORICO
	DbSelectArea("STS")

	cFilter2 := "STS->TS_PLANO = '000000' .And. "
	cFilter2 += "STS->TS_TERMINO = 'S' .And. "
	cFilter2 += "STS->TS_IRREGU <> '"+Space(Len(STS->TS_IRREGU))+"' .And. "
	cFilter2 += "(DTOS(STS->TS_DTMRFIM) >= "+ValToSql(dDtLimit1)+" .And. DTOS(STS->TS_DTMRFIM) <= "+ValToSql(dDataBase)+")"

	SET FILTER TO &cFilter2
	DbGotop()
	While !Eof()
		DbSelectArea(cTRB)
		DbSetOrder(01)

		If !Dbseek(STS->TS_CODBEM+STS->TS_IRREGU)
			(cTRB)->(DbAppend())
			(cTRB)->CODBEM := STS->TS_CODBEM
			(cTRB)->NOMBEM := ""
			(cTRB)->CODIRE := STS->TS_IRREGU
			(cTRB)->NOMIRE := ""
			(cTRB)->CCUSTO := ""
			(cTRB)->NCUSTO := ""
			(cTRB)->CENTRAB := ""
			(cTRB)->NOMTRAB := ""
			(cTRB)->QUANTI := 0

			DbSelectArea("TP7")
			DbSetOrder(01)

			If Dbseek(xFilial()+STS->TS_IRREGU)
				If TP7->TP7_UNDTMP == "1"
					//Unidade de Dias
					dDtLimit2 := dDataBase - (TP7->TP7_QTDTMP)
				ElseIf TP7->TP7_UNDTMP == "2"
					//Unidade de Mes
					dDtLimit2 := dDataBase - (TP7->TP7_QTDTMP * 30)
				ElseIf TP7->TP7_UNDTMP == "3"
					//Unidade de Ano
					dDtLimit2 := dDataBase - (TP7->TP7_QTDTMP * 365)
				EndIf

				(cTRB)->QTDALE := TP7->TP7_QTDALE
				(cTRB)->NOMIRE := TP7->TP7_NOME
				(cTRB)->DTLIMT := dDtLimit2
			EndIf
		EndIf

		If STS->TS_DTMRFIM >= (cTRB)->DTLIMT
			(cTRB)->QUANTI := (cTRB)->QUANTI + 1
		EndIf

		DbSelectArea("STS")
		DbSkip()
	End

	//GERACAO PARA ARQUIVO DE DIGITACAO DO PCP
	DbSelectArea("TP8")

	cFilter3 := "DTOS(TP8->TP8_DTOCOR) >= "+ValToSql(dDtLimit1)+" .And. DTOS(TP8->TP8_DTOCOR) <= "+ValToSql(dDataBase)

	SET FILTER TO &cFilter3
	DbGotop()

	While !Eof()
		DbSelectArea(cTRB)
		DbSetOrder(01)

		If !Dbseek(TP8->TP8_CODBEM+TP8->TP8_CODIRE)
			(cTRB)->(DbAppend())
			(cTRB)->CODBEM := TP8->TP8_CODBEM
			(cTRB)->NOMBEM := ""
			(cTRB)->CODIRE := TP8->TP8_CODIRE
			(cTRB)->NOMIRE := ""
			(cTRB)->CCUSTO := ""
			(cTRB)->NCUSTO := ""
			(cTRB)->CENTRAB := ""
			(cTRB)->NOMTRAB := ""
			(cTRB)->QUANTI := 0

			DbSelectArea("TP7")
			DbSetOrder(01)

			If Dbseek(xFilial()+TP8->TP8_CODIRE)
				If TP7->TP7_UNDTMP == "1"
					//Unidade de Dias
					dDtLimit2 := dDataBase - (TP7->TP7_QTDTMP)
				ElseIf TP7->TP7_UNDTMP == "2"
					//Unidade de Mes
					dDtLimit2 := dDataBase - (TP7->TP7_QTDTMP * 30)
				ElseIf TP7->TP7_UNDTMP == "3"
					//Unidade de Ano
					dDtLimit2 := dDataBase - (TP7->TP7_QTDTMP * 365)
				EndIf

				(cTRB)->QTDALE := TP7->TP7_QTDALE
				(cTRB)->NOMIRE := TP7->TP7_NOME
				(cTRB)->DTLIMT := dDtLimit2
			EndIf
		EndIf

		If TP8->TP8_DTOCOR >= (cTRB)->DTLIMT
			(cTRB)->QUANTI := (cTRB)->QUANTI + 1
		EndIf

		DbSelectArea("TP8")
		DbSkip()
	End

	//GRAVA DETALHES DO ARQUIVO TEMPORARIO
	DbSelectArea(cTRB)
	DbGotop()

	While !Eof()
		//LEITURA DO NOME DO BEM
		DbSelectArea("ST9")
		DbSetOrder(01)

		If Dbseek(xFilial()+(cTRB)->CODBEM)
			(cTRB)->NOMBEM := ST9->T9_NOME
			(cTRB)->CCUSTO := ST9->T9_CCUSTO
			(cTRB)->CENTRAB:= ST9->T9_CENTRAB
		EndIf

		//LEITURA DO CENTRO DE CUSTO
		DbSelectArea("CTT")
		DbSetOrder(01)

		If Dbseek(xFilial()+(cTRB)->CCUSTO)
			(cTRB)->NCUSTO := CTT->CTT_DESC01
		EndIf

		//LEITURA DO CENTRO DE TRABALHO
		DbSelectArea("SHB")
		DbSetOrder(01)

		If Dbseek(xFilial()+(cTRB)->CENTRAB)
			(cTRB)->NOMTRAB := SHB->HB_NOME
		EndIf

		DbSelectArea(cTRB)
		DbSkip()
	End
Return .t.

//---------------------------------------------------------------------
/*/{Protheus.doc} W005EMAIL
GERACAO DA LISTA DE EMAILS PARA O WORKFLOW

@type function

@source MNTW005.prw

@author Ricardo Dal Ponte
@since 04/09/2006

	Nota: Atualizado para utilização da função de envio de workflow
	NGSendMail() pois o antigo processo TMailMessage() estava gerando
	problemas recorrentes.
	@author Rodrigo Luan Backes
	@since 01/09/2016
	S.S.: 028780

@sample W005EMAIL()

@return Caractere
/*/
//---------------------------------------------------------------------
Function W005EMAIL(cPrograma)
	Local cEmail		:= ""
	Local cEmailC		:= ""
	Local cNgMntRh		:= ""

	//VERIFICA SE EXISTE SISTEMA DE RH VINSULADO
	cNgMntRh := AllTrim(GetMv("MV_NGMNTRH"))

	DbSelectArea("TP0")
	SET FILTER TO TP0->TP0_CODPRO = cPrograma
	DbGotop()

	While !Eof()
		DbSelectArea("TPT")
		SET FILTER TO TPT->TPT_CODGRP = TP0->TP0_CODGRP
		DbGotop()

		While !Eof()
			cCodFun := TPT->TPT_CODFUN

			If cNgMntRh $ "SX"
				//CARREGA EMAIL DO CADASTRO DE FUNCIONARIOS DO SISTEMA DE RH (TABELA SRA)
				DbSelectArea("SRA")
				DbSetOrder(01)
				If Dbseek(xfilial("SRA")+cCodFun)
					If !Empty(SRA->RA_EMAIL)
						cEmail:=AllTrim(SRA->RA_EMAIL)
					EndIf
				EndIf
			EndIf

			If Empty(cEmail)
				//CARREGA EMAIL DO CADASTRO DE FUNCIONARIOS DO SISTEMA DE MNT (TABELA ST1)
				DbSelectArea("ST1")
				DbSetOrder(01)
				If Dbseek(xfilial("ST1")+cCodFun)
					If !Empty(ST1->T1_EMAIL)
						cEmail:=AllTrim(ST1->T1_EMAIL)
					EndIf
				EndIf
			EndIf

			If cEmailC == ""
				cEmailC := cEmail
			Else
				If cEmail <> ""
					cEmailC := cEmailC+";"+cEmail
				EndIf
			EndIf

			cEmail	:= ""

			DbSelectArea("TPT")
			DbSkip()
		End While

		DbSelectArea("TP0")
		DbSkip()
	End While

Return cEmailC
