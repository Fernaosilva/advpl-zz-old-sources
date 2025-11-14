#INCLUDE "mntw010.ch"
#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

#DEFINE _nVERSAO 2 //Versao do fonte

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTW010
Programa para exportar dados para gerar workflow com
alerta de Ordem de servico atrasada.

@type function

@source MNTW010.prw

@author Ricardo Dal Ponte
@since 02/10/2006

	Nota: Atualizado para utilização da função de envio de workflow
	NGSendMail() pois o antigo processo TMailMessage() estava gerando
	problemas recorrentes.
	@author Rodrigo Luan Backes
	@since 05/09/2016
	S.S.: 028780

@sample MNTW010()

@return Lógico
/*/
//---------------------------------------------------------------------
Function MNTW010()

	//-------------------------------------------------------------------------
	// Armazena variáveis p/ devolução (NGRIGHTCLICK)
	//-------------------------------------------------------------------------
	Local aNGBEGINPRM	:=  {}

	Local cEmail		:= Space(500)
	Local lCheck		:= .F.
	Local oCheck

	Private lSchedule	:= Type("oMainWnd")=="O"
	Private lAMBIE		:= .F.
	Private lUPD87		:= .T.
	Private cIniFile	:= GetAdv97()
	Private cCodEmp		:= ""
	Private cCodFil		:= ""
	Private cARQ1		:= ""
	Private cArq2		:= ""
	Private oDlg
	Private oScr
	Private cTrb1		:= GetNextAlias()
	Private cTrb2		:= GetNextAlias()

	If lSchedule
		aNGBEGINPRM :=	NGBEGINPRM(_nVERSAO)
	Endif

	If lSchedule
		lUPD87 := NGCADICBASE("TSK_TIPUSE","A","TSK",.F.)
		If lUPD87
			cEmail := NgEmailWF("1","MNTW010")
			MNTW010TRB(cEmail)
		Else
			DEFINE MSDIALOG oDlg TITLE STR0001 From 6,0 To 15,38 OF oMainWnd //"Parâmetros"

			@ 00,00 SCROLLBOX oScr VERTICAL SIZE 70,160 OF oDlg BORDER
			@ 10,5  SAY STR0002 Of oScr Pixel //"Obs.: Utilize ; entre cada destinatário de email."
			@ 20,5  SAY STR0003 Of oScr Pixel //"Email ?"
			@ 20,25 MsGet cEmail Size 120,08 Pixel Of oScr Valid !Empty(AllTrim(cEmail))

			//DEFINE SBUTTON FROM 50, 55 TYPE 1 ENABLE OF oScr ACTION EVAL({||MNTW010TRB(),oDlg:End()})
			DEFINE SBUTTON FROM 50, 55 TYPE 1 ENABLE OF oScr ACTION EVAL({||Processa({ || MNTW010TRB(cEmail) }),oDlg:End()})
			DEFINE SBUTTON FROM 50, 85 TYPE 2 ENABLE OF oScr ACTION oDlg:End()

			ACTIVATE MSDIALOG oDlg CENTERED
		EndIf

	Else
		//Abre tabelas necessarias
		lAMBIE  := .T.
		cCodEmp := GetPvProfString("ONSTART",STR0008,"",cInIfile) //"Empresa"
		cCodFil := GetPvProfString("ONSTART",STR0009 ,"",cInIfile) //"Filial"

		conout(STR0010+cCodEmp) //"Empresa: "
		conout(STR0011+cCodFil) //"Filial.: "
		conout(" ")

		If cCodEmp == '-1' .Or. cCodFil == '-1'
			cEcho := MsgUserLog(STR0012,STR0013) //"Configuração invalida de Filial"###"Verificar Empresa/Filial nos Jobs"
			conout(cEcho)
			Return .F.
		Endif

		RPCSetType(3)

		//Abre empresa/filial/modulo/arquivos
		RPCSetEnv(cCodEmp,cCodFil,"","","MNT","",{"ST9","STJ","TAF","CTT"})

		lUPD87 := NGCADICBASE("TSK_TIPUSE","A","TSK",.F.)

		//Faz a chamada da funcao para inciar o processo de exportacao dos dados
		conout(" ")
		conout(STR0014) //"Iniciando o Workflow"
		conout("=======================================================")
		conout(STR0015+dtoc(MsDate())+STR0016+Time()) //"Data:"###" Hora: "
		conout("=======================================================")

		If lUPD87
			cEmail := NgEmailWF("1","MNTW010")
		Else
			cEmail := AllTrim(SuperGetMv("MV_NGMNT10",.F.," "))
		EndIf

		MNTW010TRB(cEmail)
	Endif


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Devolve variaveis armazenadas (NGRIGHTCLICK) 							  	  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lSchedule
		NGRETURNPRM(aNGBEGINPRM)
	Endif

Return  .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTW010TRB
GERACAO DE ARQUIVO TEMPORARIO

@type function

@source MNTW010.prw

@author Ricardo Dal Ponte
@since 04/09/2006

	Nota: Atualizado para utilização da função de envio de workflow
	NGSendMail() pois o antigo processo TMailMessage() estava gerando
	problemas recorrentes.
	@author Rodrigo Luan Backes
	@since 05/09/2016
	S.S.: 028780

@sample MNTW010TRB()

@return Lógico
/*/
//---------------------------------------------------------------------
Function MNTW010TRB(cEmail)

	Local aDBF
	Local aIndR010
	Local nAlerta
	Local cDescMot
	Local oTmpTbl1
	Local oTmpTbl2

	If lSchedule
		@ 35,05  SAY STR0004 Of oScr Pixel //"Aguarde, gerando workflow..."
	Else
		conout(STR0004)
	Endif

	//criação arquivo temporário
	//----------------------------------------
	aDBF := {	{"DTLIMT"  ,"D" ,08 ,0 },;
				{"CODBEM"  ,"C" ,16 ,0 },;
				{"NOMBEM"  ,"C" ,40 ,0 },;
				{"CCUSTO"  ,"C" ,09 ,0 },;
				{"NCUSTO"  ,"C" ,40 ,0 },;
				{"ORDEMM"  ,"C" ,06 ,0 },;
				{"PDESCR"  ,"C" ,10 ,0 },;
				{"PLANO"   ,"C" ,06 ,0 }}

	aIndR010 := {"DTLIMT","CODBEM","ORDEMM"}
	oTmpTbl1 := FWTemporaryTable():New( cTrb1, aDBF )
	oTmpTbl1:AddIndex( "Ind01" , aIndR010 )
	oTmpTbl1:Create()

	//----------------------------------------

	//GERACAO PARA ARQUIVO DE ORDEM DE SERVICO
	DbSelectArea("STJ")
	SET FILTER TO STJ->TJ_FILIAL == xFilial("STJ") .And. ;
		STJ->TJ_DTMPFIM <= dDataBase .And. !Empty(STJ->TJ_DTMPFIM) .And. STJ->TJ_TERMINO == "N" .And. STJ->TJ_SITUACA == "L"
	DbGotop()
	While !Eof()

		DbSelectArea(cTrb1)
		DbSetOrder(01)

		If !Dbseek(DTOS(STJ->TJ_DTMPFIM)+STJ->TJ_CODBEM+STJ->TJ_ORDEM)
			(cTrb1)->(DbAppend())
			(cTrb1)->CODBEM := STJ->TJ_CODBEM

			(cTrb1)->NOMBEM := If(STJ->TJ_TIPOOS = "B",NGSEEK("ST9",STJ->TJ_CODBEM,1,"T9_NOME"),;
				NGSEEK("TAF","X2"+Substr(STJ->TJ_CODBEM,1,3),7,"TAF_NOMNIV"))

			(cTrb1)->CCUSTO := ""
			(cTrb1)->NCUSTO := ""
			(cTrb1)->PLANO  := STJ->TJ_PLANO
			(cTrb1)->ORDEMM := STJ->TJ_ORDEM

			if STJ->TJ_PLANO == "000000"
				(cTrb1)->PDESCR  := STR0006 //"Corretivo"
			Else
				(cTrb1)->PDESCR  := STR0007 //"Preventivo"
			Endif

			(cTrb1)->DTLIMT := STJ->TJ_DTMPFIM
		End If

		DbSelectArea("STJ")
		DbSkip()
	End While


	DbSelectArea("STJ")
	Set Filter To

	//GRAVA DETALHES DO ARQUIVO TEMPORARIO
	DbSelectArea(cTrb1)
	DbGotop()

	ProcRegua(LastRec())

	While !Eof()
		IncProc()

		//LEITURA DO CENTRO DE CUSTO DO BEM
		DbSelectArea("ST9")
		DbSetOrder(01)

		If Dbseek(xFilial()+(cTrb1)->CODBEM)
			(cTrb1)->CCUSTO := ST9->T9_CCUSTO
		EndIf

		//LEITURA DO NOME DO CENTRO DE CUSTO
		DbSelectArea("CTT")
		DbSetOrder(01)

		If Dbseek(xFilial()+(cTrb1)->CCUSTO)
			(cTrb1)->NCUSTO := CTT->CTT_DESC01
		EndIf

		DbSelectArea(cTrb1)
		DbSkip()
	End

	//Geração de arquivo temporário MOTIVO.
	MNTW10TRB(@oTmpTbl2)

	MNTW010F(cEmail)

	//Deleta os arquivos temporarios fisicamente
	oTmpTbl1:Delete()
	oTmpTbl2:Delete()

Return .t.

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTW010F
Programa para exportar dados para gerar workflow com
alerta de Ordem de servico atrasada.

@type function

@source MNTW010.prw

@author Ricardo Dal Ponte
@since 04/09/2006

	Nota: Atualizado para utilização da função de envio de workflow
	NGSendMail() pois o antigo processo TMailMessage() estava gerando
	problemas recorrentes.
	@author Rodrigo Luan Backes
	@since 05/09/2016
	S.S.: 028780

@sample MNTW010F()

@return Lógico
/*/
//---------------------------------------------------------------------
Function MNTW010F(cEmail)

	Local lRetu 		:= .T.
	Local cArquivo		:= "MNTW010_01.htm"
	Local cDir			:= Alltrim(SuperGetMV("MV_WFDIR"))
	Local aRegistros 	:= {}
	Local aMotivosOs 	:= {}
	Local nPosOS

	//Coloco a barra no final do parametro do diretorio
	If Substr(cDir,Len(cDir),1) != "\"
		cDir += "\"
	Endif

	//Verifico se existe o arquivo de workflow
	If !File(cDir+cArquivo)
		Msgstop(STR0017+cDir+cArquivo) //">>> Nao foi encontrado o arquivo "
		Return .F.
	Endif

	dbSelectArea(cTrb1)
	dbGotop()
	dbSetOrder(01)
	ProcRegua(LastRec())

	nRegs := 0
	While !Eof()
		IncProc()

		AADD(aRegistros,{	STR0019,; //"Data Prevista"
		STR0020,; //"Bem"
		STR0021,; //"Nome do Bem"
		STR0022,; //"Numero da OS"
		STR0023,; //"Plano"
		(cTrb1)->DTLIMT,;
			(cTrb1)->CODBEM,;
			(cTrb1)->NOMBEM,;
			(cTrb1)->ORDEMM,;
			(cTrb1)->PLANO+" - "+(cTrb1)->PDESCR})

		DbSelectArea( cTrb2 )
		DbGoTop()
		DbSetOrder( 01 )
		ProcRegua( LastRec() )
		DbSeek( (cTrb1)->ORDEMM )
		While !Eof() .And. (cTrb1)->ORDEMM == (cTrb2)->ORDEM
			IncProc()

			If( nPosOS := aScan(aMotivosOs,{|x| x[1] ==  (cTrb1)->ORDEMM })) == 0
				AADD( aMotivosOs,	{ (cTrb2)->ORDEM, {} })
				nPosOS := Len( aMotivosOs )
			EndIf

			aAdd( aMotivosOs[nPosOS][2], {	(cTrb2)->MOTIVO,;
				(cTrb2)->DESCRI,;
				(cTrb2)->DTINIC,;
				(cTrb2)->HRINIC,;
				(cTrb2)->DTFIM ,;
				(cTrb2)->HRFIM})
			DbSelectArea( cTrb2 )
			DbSkip()

		End

		//faz o envio de workflow a cada 1000 registros, quando o volume eh muito grande
		nRegs++
		If nRegs > 300
			MNTW10SEND(aRegistros,aMotivosOs,cDir,cArquivo,.f.)
			nRegs := 0
			aRegistros := {}
			aMotivosOs := {}
		EndIf

		dbSelectArea(cTrb1)
		Dbskip()
	End

	//envio de workflow menor que 1000 registros ou a diferenca que ultrapassou a ultima milhar
	If Len(aRegistros) > 0
		MNTW10SEND(aRegistros,aMotivosOs,cDir,cArquivo,.t.,cEmail)
	EndIf

Return lRetu

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTW10SEND
Funcao de envio do workflow

@type function

@source MNTW010.prw

@author Evaldo Cevinscki Jr.
@since 12/04/2010

	Nota: Atualizado para utilização da função de envio de workflow
	NGSendMail() pois o antigo processo TMailMessage() estava gerando
	problemas recorrentes.
	@author Rodrigo Luan Backes
	@since 05/09/2016
	S.S.: 028780

@sample MNTW10SEND()

@return Lógico
/*/
//---------------------------------------------------------------------
Static Function MNTW10SEND(aRegistros,aMotivosOs,cDir,cArquivo,lUltimo,cEmail)

	Local i				:= 0
	Local n				:= 0
	Local nPosOs		:= 0
	Local aMotivos		:= {}
	Local lEmailRet		:= .T.
	Local cAssunto		:= dtoc(MsDate())+" - "+STR0018+" "+STR0019+" : "+DtoC(aRegistros[1,6])+" - "+DtoC(aRegistros[Len(aRegistros),6]) //"OS em Atraso"
	Local cEMAIL_All	:= ""

	Local cSmtp			:= GetNewPar("MV_RELSERV", "") 	//Servidor SMTP
	Local cConta		:= GetNewPar("MV_RELAUSR","") 	// Usuário para autenticação no servidor de e-mail
	Local cCntEmail		:= GetNewPar("MV_RELACNT","")	// Conta de e-mail do usuário no servidor de e-mail
	Local lAutentica	:= GetNewPar("MV_RELAUTH",.F.)	// Autenticação (Sim/Não)
	Local nSmtpPort		:= GetNewPar("MV_PORSMTP",0)	// Porta Servidor SMTP

	Default aMotivosOs	:= {}

	If (nPos := At(":",cSmtp)) <> 0
		nSmtpPort	:= Val( SubStr( cSmtp, nPos+1, Len( cSmtp ) ) )
		cSmtp		:= SubStr( cSmtp, 1, nPos-1 )
	EndIf

	cBody := "<body>"
	cBody += '<meta http-equiv="Content-Language" content="pt-br">'
	cBody += '<meta http-equiv="Content-Type" content="text/html; charset=windows-1252">'
	cBody += '<meta name="GENERATOR" content="Microsoft FrontPage 4.0">'
	cBody += '<meta name="ProgId" content="FrontPage.Editor.Document">'
	cBody += '<title>'+STR0032+'</title>' //"Aviso sobre Solicitação de Serviços"
	cBody += '</head>'
	cBody += '<body bgcolor="#FFFFFF">'
	cBody += '</noscript>'
	cBody += '<p><b><U><font face="Arial">'+STR0033+'</font></b></p>' //"OS em Atraso"

	For i := 1 to Len( aRegistros )
		IncProc()
		cBody += '<table border=0 WIDTH=100% cellpadding="1">' // MAIN TABLE
		cBody += '<tr>' //CABEÇALHO - ORDENS DE SERVIÇO
		cBody += '<td border="1" width="20%" bgcolor="#C0C0C0" align="center"><b><font face="Arial"    size="2">'+STR0034+'</font></b></td>' //Data Prevista
		cBody += '<td border="1" width="20%" cellspacing="1"   bgcolor="#C0C0C0" align="left"><b><font face="Arial" size="2">'+STR0020+'</font></b></td>' //Bem
		cBody += '<td border="1" width="20%" cellspacing="1"   bgcolor="#C0C0C0" align="left"><b><font face="Arial" size="2">'+STR0021+'</font></b></td>' //Nome do Bem
		cBody += '<td border="1" width="20%" cellspacing="1"   bgcolor="#C0C0C0" align="left"><b><font face="Arial" size="2">'+STR0022+'</font></b></td>' //Número da OS
		cBody += '<td border="1" width="20%" cellspacing="1"   bgcolor="#C0C0C0" align="left"><b><font face="Arial" size="2">'+STR0023+'</font></b></td>' //Plano
		cBody += '</tr>'

		cBody += '<tr>' //CONTEÚDO - ORDENS DE SERVIÇO
		cBody += '<td border="1" width="20%" bgcolor="#EEEEEE" align="center"><font face="Arial" size="1">'+DToC(aRegistros[i,6])+'</font></td>'
		cBody += '<td border="1" width="20%" bgcolor="#EEEEEE" align="left"><font   face="Arial" size="1">'+aRegistros[i,7]+'</font></td>'
		cBody += '<td border="1" width="20%" bgcolor="#EEEEEE" align="left"><font   face="Arial" size="1">'+aRegistros[i,8]+'</font></td>'
		cBody += '<td border="1" width="20%" bgcolor="#EEEEEE" align="left"><font   face="Arial" size="1">'+aRegistros[i,9]+'</font></td>'
		cBody += '<td border="1" width="20%" bgcolor="#EEEEEE" align="left"><font   face="Arial" size="1">'+aRegistros[i,10]+'</font></td>'
		cBody += '</tr>'

		If (nPosOs := aScan(aMotivosOs,{|x| x[1] == aRegistros[i,9] })) > 0
			aMotivos := aClone(aMotivosOs[nPosOs][2])
			IncProc()
			cBody += '<tr>' //CABEÇALHO - MOTIVOS DE ATRASO DAS O.S.
			cBody += '<td colspan="5">'
			cBody += '<table border=0 align="right" WIDTH=90% cellpadding="1">'
			cBody += '<td border="1" width="10%"   bgcolor="#C0C0C0" align="center"><b><font color="white" face="Arial" size="2">'+STR0025+'</font></b></td>' //Motivo
			cBody += '<td border="1" width="40.5%" bgcolor="#C0C0C0"ç align="left"><b><font   color="white" face="Arial" size="2">'+STR0026+'</font></b></td>' //Descrição
			cBody += '<td border="1" width="10%"   bgcolor="#C0C0C0" align="left"><b><font   color="white" face="Arial" size="2">'+STR0027+'</font></b></td>' //Data Início
			cBody += '<td border="1" width="10%"   bgcolor="#C0C0C0" align="left"><b><font   color="white" face="Arial" size="2">'+STR0028+'</font></b></td>' //Hora Início
			cBody += '<td border="1" width="10%"   bgcolor="#C0C0C0" align="left"><b><font   color="white" face="Arial" size="2">'+STR0029+'</font></b></td>' //Data Fim
			cBody += '<td border="1" width="10%"   bgcolor="#C0C0C0" align="left"><b><font   color="white" face="Arial" size="2">'+STR0030+'</font></b></td>' //Hora Fim
			cBody += '</tr>'
			For n := 1 To Len( aMotivos )
				cBody += '<tr>' //CONTEÚDO - MOTIVOS DE ATRASO DAS O.S.
				cBody += '<td border="1" width="10%"   bgcolor="#FFFAFA" align="center"><font face="Arial" size="1" width="33%">'+aMotivos[n,1]+'</font></td>'
				cBody += '<td border="1" width="40.5%" bgcolor="#FFFAFA" align="left"><font   face="Arial" size="1">'+aMotivos[n,2]+'</font></td>'
				cBody += '<td border="1" width="10%"   bgcolor="#FFFAFA" align="left"><font   face="Arial" size="1">'+DToC(aMotivos[n,3])+'</font></td>'
				cBody += '<td border="1" width="10%"   bgcolor="#FFFAFA" align="left"><font   face="Arial" size="1">'+aMotivos[n,4]+'</font></td>'
				cBody += '<td border="1" width="10%"   bgcolor="#FFFAFA" align="left"><font   face="Arial" size="1">'+DToC(aMotivos[n,5])+'</font></td>'
				cBody += '<td border="1" width="10%"   bgcolor="#FFFAFA" align="left"><font   face="Arial" size="1">'+aMotivos[n,6]+'</font></td>'
				cBody += '</tr>'
			Next
			cBody += '</table>'
			cBody += '</td>'
			cBody += '</tr>'
		Else
			cBody += '<tr>' //CABEÇALHO - SEM MOTIVOS DE ATRASO DAS O.S.
			cBody += '<td colspan="5">'
			cBody += '<table border=0 align="right" WIDTH=90% cellpadding="1">'
			cBody += '<tr>'
			cBody += '<td bgcolor="#C0C0C0" align="left"><b><font color="white" face="Arial" size="2">'+STR0025+'</font></b></td>' //Motivo
			cBody += '</tr>'
			cBody += '<tr>' //CONTEÚDO - SEM MOTIVOS DE ATRASO DAS O.S.
			cBody += '<td bgcolor="#FFFAFA" align="left"><font face="Arial" size="1">'+STR0031+'</font></td>' //"Não foram cadastrados motivo(s) para a Ordem de Serviço."
			cBody += '</tr>'
			cBody += '</table>'
			cBody += '</td>'
			cBody += '</tr>'
		EndIf
		cBody += "</table>"
	Next

	cBody += "</body>"

	If lUPD87 .And. !Empty(cEmail)
		cEMAIL_All 		:= AllTrim(cEmail)
	ElseIf !Empty(cCntEmail)
		cEMAIL_All 		:= AllTrim(cCntEmail)
	Else
		ShowHelpDlg(STR0037, {STR0041 + STR0038 + (IIF(lUPD87, STR0039 + ".", "."))}, 2, {STR0031}, 1)//"Destinatário do E-mail não informado."##" Favor, verificar parâmetro MV_RELACNT"##" ou se o funcionário possui E-mail cadastrado no sistema."##"Envio de E-mail cancelado!"
	EndIf

	If Empty(cSmtp)
		MsgInfo(STR0042 + STR0040) //"Servidor SMTP não informado! Favor, verificar parâmetro MV_RELSERV."##" Envio do e-mail cancelado!"
		Return .F.
	EndIf

	If lAutentica .And. Empty(cConta)
		MsgInfo(STR0035 + STR0036 + STR0040) //"Verifique os parâmetros de configuração: "##"MV_RELAUSR e MV_RELAUTH."##" Envio do e-mail cancelado!"
		Return .F.
	EndIf

	//Função de envio de WorkFlow
	lEmailRet := NGSendMail( , AllTrim(cEMAIL_All) , , , OemToAnsi( cAssunto ) , , cBody )

	If lUltimo
		MsgInfo(STR0024) //"Workflow enviado!"
	EndIf

Return lEmailRet

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTW10TRB
Geração de arquivo temporário.

@type function

@source MNTW010.prw

@author Elynton Fellipe Bazzo
@since 22/11/2013

	Nota: Atualizado para utilização da função de envio de workflow
	NGSendMail() pois o antigo processo TMailMessage() estava gerando
	problemas recorrentes.
	@author Rodrigo Luan Backes
	@since 05/09/2016
	S.S.: 028780

@sample MNTW10TRB()

@return Lógico
/*/
//---------------------------------------------------------------------
Static Function MNTW10TRB(oTmpTbl2)

	Local aDBF2, cInd

	//criação arquivo temporário
	//----------------------------------------
	aDBF2 :={{"DTINIC" ,"D" ,08 ,0 },;
			  {"ORDEM"  ,"C" ,06 ,0 },;
			  {"MOTIVO" ,"C" ,04 ,0 },;
	          {"DESCRI" ,"C" ,40 ,0 },;
	          {"HRINIC" ,"C" ,05 ,0 },;
	          {"DTFIM"  ,"D" ,08 ,0 },;
	          {"HRFIM"  ,"C" ,05 ,0 }}

	aInd	 := {"ORDEM","DTINIC","HRINIC"}
	oTmpTbl2 := FWTemporaryTable():New( cTrb2, aDBF2 )
	oTmpTbl2:AddIndex( "Ind01" , aInd )
	oTmpTbl2:Create()

	//GERACAO PARA ARQUIVO DE ORDEM DE SERVICO
	DbSelectArea("STJ")
	SET FILTER TO STJ->TJ_FILIAL == xFilial("STJ") .And. ;
					  STJ->TJ_DTMPFIM <= dDataBase .And. !Empty(STJ->TJ_DTMPFIM) .And. STJ->TJ_TERMINO == "N" .And. STJ->TJ_SITUACA == "L"
	DbGotop()
	While !Eof()
		//LEITURA DOS MOTIVOS DE ATRASOS DAS ORDENS DE SERVICO.
		DbSelectArea( "TPL" )//Motivos Atraso OS
		DbSetOrder( 02 )//TPL_FILIAL+TPL_ORDEM+TPL_CODMOT
		If DbSeek( xFilial("TPL")+STJ->TJ_ORDEM )
			While TPL->TPL_ORDEM == STJ->TJ_ORDEM
				DbSelectArea( "TPJ" )
				DbSetOrder( 01 )
				If DbSeek(xFilial( "TPJ" )+TPL->TPL_CODMOT)
					cDescMot := TPJ->TPJ_DESMOT
				EndIf
				DbSelectArea( cTrb2 )
				RecLock( cTrb2, .T. )
				(cTrb2)->ORDEM  := TPL->TPL_ORDEM
				(cTrb2)->MOTIVO := TPL->TPL_CODMOT
				(cTrb2)->DESCRI := cDescMot
				(cTrb2)->DTINIC := TPL->TPL_DTINIC
				(cTrb2)->HRINIC := TPL->TPL_HOINIC
				(cTrb2)->DTFIM  := TPL->TPL_DTFIM
				(cTrb2)->HRFIM  := TPL->TPL_HOFIM
				MsUnlock( cTrb2 )
				DbSelectArea( "TPL" )
				DbSkip()
			End
		EndIf

		DbSelectArea("STJ")
		DbSkip()
	End

Return .T.
