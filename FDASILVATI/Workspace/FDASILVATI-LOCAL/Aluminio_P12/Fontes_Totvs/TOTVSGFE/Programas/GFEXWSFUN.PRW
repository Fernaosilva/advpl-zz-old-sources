#Include "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#DEFINE SEP_FIELDS ";"
#DEFINE SEP_RECORDS CHR(30)
#DEFINE SEP_GROUP CHR(28)
#DEFINE NULL_VALUE CHR(31)

// Função responsável por iniciar o ambiente e retornar o array com as informações
Function GFEWSInit()
	Local aPrepareIn
	Local cMsgIni := ""
	Local lReturn := .T.
	Local cEnvSource
	
	If Type("cEmpAnt")=="U"
		cPrepareIn := GetPvProfString(GetWebJob() , "GFEPREPAREIN" , "ERROR" , GetAdv97() )
		aPreparein := StrTokArr(cPreparein,",")

		If aPreparein[1] == "ERROR"
			cMsgIni := "CHAVE [GFEPREPAREIN] NAO ENCONTRADA NA SECAO ["+GetWebJob()+"] DO ARQUIVO DE CONFIGURACAO ["+GetAdv97()+"]"
			lReturn := .F.
		EndIf

		If lReturn
			SetsDefault()
			OpenSM0()
			If SM0->(DbSeek(aPreparein[1]))
				// Armazena em memória que o ambiente foi carregado pelo GFEPREPAREIN (Não consome licença)
				PutGlbValue("GFE_WS_ENV_SOURCE", "GFEPREPAREIN")
				RpcsetType(3)
				RpcSetEnv(aPrepareIn[1],aPrepareIn[2])
				SetModulo("SIGAGFE","GFE")
				GFEConout("INFO", "[WSGFE.GFEWSInit] Instância do WebService para uso padrão. ")
			Else
				cMsgIni := "GFE-FALHA INICILIZACAO AMBIENTE - OpenSM0()"
				lReturn := .F.
			EndIf
		EndIf
	Else
		cEnvSource := GetGlbValue("GFE_WS_ENV_SOURCE")
		
		// Verifica qual a origem de carregamento do ambiente PREPAREIN ou GFEPREPAREIN
		If Empty(cEnvSource)
			cPrepareIn := GetPvProfString(GetWebJob() , "GFEPREPAREIN" , "" , GetAdv97() )
			If Empty(cPrepareIn)
				PutGlbValue("GFE_WS_ENV_SOURCE", "PREPAREIN")
				GFEConout("INFO", "[WSGFE.GFEWSInit] Instância do WebService para uso de métodos customizado.")
			Else
				PutGlbValue("GFE_WS_ENV_SOURCE", "GFEPREPAREIN")
				GFEConout("INFO", "[WSGFE.GFEWSInit] Instância do WebService para uso padrão.")
			EndIf
		EndIF
	EndIf
	
	If !lReturn
		GFEConout("ERROR", "[WSGFE.GFEWSInit] Falha na inicialização do ambiente. Motivo: " + cMsgIni, .F.)
	EndIf

Return {lReturn,cMsgIni}

// Função que trata a string recebida em Code64 e retorna em array
Function GFEWSDados(cDados,lDecode)
	Local nCont, aDados 	:= {}
	Default lDecode 		:= .T.

	If lDecode
		cDados := Decode64(cDados)
	EndIf
	
	// Tratamento para campos com valor nulo
	cDados := UPPER(cDados) + ';'
	If SubStr(cDados, 1, 1)  == ";"
		cDados := "$" + cDados
	EndIf
	
	While ';;' $ cDados
		cDados := STRTRAN(cDados , ';;' , ';$;')
	EndDo

	aDados := STRTOKARR( cDados , ';' )
	While ASCAN(aDados, {|x| x == '$'}) != 0
		nCont := ASCAN(aDados, {|x| x == '$'})
		aDados[nCont] := ''
	EndDo
	
Return aDados

// Função responsável por realizar o tratamento de dados em array
Function GFEWSMultiDados(cDados, lDecode)
	Local nCont, nI, cRecord
	Local aDados, aRecord 	 	:= {}
	Default lDecode				:= .T.
	
	If lDecode
		cDados := Decode64(cDados)
	EndIf
	
	// Tratamento para campos com valor nulo
	cDados := UPPER(cDados)
	aDados := STRTOKARR( cDados , SEP_RECORDS )
	
	For nI := 1 To Len(aDados)
		cRecord := aDados[nI]
		If SubStr(cRecord, 1, 1)  == SEP_FIELDS
			cRecord := NULL_VALUE + cRecord
		EndIf
		
		While SEP_FIELDS + SEP_FIELDS $ cRecord
			cRecord := STRTRAN(cRecord, SEP_FIELDS + SEP_FIELDS, SEP_FIELDS + NULL_VALUE + SEP_FIELDS)
		EndDo
		aDados[nI] := STRTOKARR(cRecord, SEP_FIELDS )
		While ASCAN(aDados[nI], {|x| x == NULL_VALUE}) != 0
			nCont := ASCAN(aDados[nI], {|x| x == NULL_VALUE})
			aDados[nI][nCont] := ''
		EndDo
	Next
	
Return aDados

// Busca o conteudo do parametro pela filial informada, caso esteja vazio, busca sem a filial.
Static Function BuscaParam(cParam,cFil,xPadrao)
	Local xConteudo

	xConteudo := GETNEWPAR(cParam, xPadrao ,cFil )

	If Empty(xConteudo)
		xConteudo := GETNEWPAR(cParam, "" )
	EndIf

Return xConteudo

// Função responsável por incluir registros na tabela Grupo de emitente
Function GFEInsGU1(aDados)

	dbSelectArea('GU1')
	dbSetOrder(1)
	// Realiza a busca do registro na base
	If dbSeek(xFilial('GU1')+PADR(Alltrim(aDados[1]) , TamSX3("GU1_CDGREM" )[1],''))  	//Se encontrar registro, então Altera
		RecLock('GU1',.F.)
			GU1->GU1_DSGREM := aDados[2]
			GU1->GU1_SIT    := '1'
		MsUnlock()
	Else
	    // Senão cria  o registro
		RecLock('GU1',.T.)
			GU1->GU1_FILIAL := xFilial('GU1')
			GU1->GU1_CDGREM := Alltrim(aDados[1])
			GU1->GU1_DSGREM := Alltrim(aDados[2])
			GU1->GU1_SIT    := '1'
			GU1->GU1_TPGRP  := '1'
			GU1->GU1_ORIGEM := '2'
		MsUnlock()
	EndIf

Return

// Função responsavel por incluir registros na tabela cidades**************************************************************
Function GFEInsGU7(aDados)
	Local cTab		:= 'GU7' // Armazena a tabela
	Local cCDPAIS := ""
	Local cNRCID 	:= ''

	dbSelectArea("SYA")
	dbSetOrder(2)
	If dbSeek(xFilial("SYA") + PADR(Alltrim(aDados[6]) , TamSX3("YA_DESCR" )[1],''))
		cCDPAIS := SYA->YA_CODGI
	Else
		cCDPAIS := Alltrim(aDados[4])
	EndIf

	// Verifica se não existe uma cidade com o mesmo codigo**************************************************************
	dbSelectArea("GU7")
	dbSetOrder(1)
	If !dbSeek( xFilial("GU7") + PADR(Alltrim(aDados[1]) , TamSX3("GU7_NRCID" )[1],'') )
		cNRCID := Alltrim(aDados[1])
	Else
		cNRCID := GETSXENUM("GU7","GU7_NRCID")
		ConfirmSx8()
	EndIf

	dbSelectArea("GU7")
	dbSetOrder(3)
	If !dbSeek( xFilial("GU7") + PADR(Alltrim(aDados[2]) , TamSX3("GU7_NMCID" )[1],'') + PADR(Alltrim(aDados[3]) , TamSX3("GU7_CDUF" )[1],''))
	    // Senão cria  o registro
		RecLock(cTab,.T.)
			GU7->GU7_FILIAL := xFilial(cTab)
			GU7->GU7_NRCID  := cNRCID
			GU7->GU7_NMCID  := aDados[2]
			GU7->GU7_CDUF   := Alltrim(aDados[3])
			GU7->GU7_CDPAIS := cCDPAIS
			GU7->GU7_SIGLA  := Alltrim(aDados[5])
			GU7->GU7_SIT    := '1'
		MsUnlock()
	EndIf

Return

// Função responsavel por incluir registros na tabela unitizadores
Function GFEInsGUG(aDados)
	Local cTab := 'GUG' // Armazena a tabela

	dbSelectArea(cTab)
	// Busca o registro na tabela
	If dbSeek(xFilial(cTab)+PADR(Alltrim(aDados[1]) , TamSX3("GUG_CDUNIT" )[1],''))  	//Se encontrar registro, então Altera
		RecLock(cTab,.F.)
			GUG->GUG_DSUNIT := aDados[2]
			GUG->GUG_TARA   := VAL(STRTRAN ( aDados[3] , "," , "."  ) )
			GUG->GUG_VOLUME := VAL(STRTRAN ( aDados[4] , "," , "."  ) )
			GUG->GUG_SIT    := '1'
		MsUnlock()
	Else
	    //Senão cria  o registro
		RecLock(cTab,.T.)
			GUG->GUG_FILIAL := xFilial(cTab)
			GUG->GUG_CDUNIT := Alltrim(aDados[1])
			GUG->GUG_DSUNIT := aDados[2]
			GUG->GUG_TARA   := VAL(STRTRAN ( aDados[3] , "," , "."  ) )
			GUG->GUG_VOLUME := VAL(STRTRAN ( aDados[4] , "," , "."  ) )
			GUG->GUG_SIT    := '1'
		MsUnlock()
	EndIf

Return

// Função responsavel por incluir registros na tabela Contas Contábeis
Function GFEInsGUE(aDados)
	Local cTab := 'GUE' // Armazena a tabela

	dbSelectArea(cTab)
	// Busca o registro na tabela
	If dbSeek(xFilial(cTab)+PADR(Alltrim(aDados[1]) , TamSX3("GUE_CTACTB" )[1],''))  	//Se encontrar registro, então Altera
		RecLock(cTab,.F.)
			GUE->GUE_TITULO  := aDados[2]
			GUE->GUE_SIT     := '1'
		MsUnlock()
	Else
    	//Senão cria  o registro
		RecLock(cTab,.T.)
			GUE->GUE_FILIAL  := xFilial(cTab)
			GUE->GUE_CTACTB  := Alltrim(aDados[1])
			GUE->GUE_TITULO  := aDados[2]
			GUE->GUE_SIT     := '1'
		MsUnlock()
	EndIf

Return

// Função responsavel por incluir registros na tabela Centro de Custo
Function GFEInsGUH(aDados)
	Local cTab := 'GUH' // Armazena a tabela

	dbSelectArea(cTab)
	// Busca o registro na tabela
	If dbSeek(xFilial(cTab)+PADR(Alltrim(aDados[1]) , TamSX3("GUH_CCUSTO" )[1],''))  	//Se encontrar registro, então Altera
		RecLock(cTab,.F.)
			GUH->GUH_DESC   := aDados[2]
			GUH->GUH_SIT    := '1'
		MsUnlock()
	Else
		//Senão cria  o registro
		RecLock(cTab,.T.)
			GUH->GUH_FILIAL := xFilial(cTab)
			GUH->GUH_CCUSTO := aDados[1]
			GUH->GUH_DESC   := aDados[2]
			GUH->GUH_SIT    := '1'
		MsUnlock()
	EndIf

Return

// Função responsavel por incluir registros na tabela Romaneios
Function GFEInsGWN(aDados)
	Local cTab 		:= 'GWN' // Armazena a tabela
	Local cPlaca 		:= ""
	Local cMotorista	:= ""
	Local cOBS			:= ""

	// Busca se a placa pertence a um veiculo do sistema
	DbSelectArea("GU8")
	dbSetOrder(2)
	If DbSeek(xFilial("GU8")+Alltrim(aDados[4]) )
		cPlaca	:= Alltrim(aDados[4])
	Else
		cOBS	:= "PLACA: " +Transform(Alltrim(aDados[4]), PESQPICT("GWN","GWN_PLACAD"))
	EndIf

	// Busca se o motorista está cadastrado no sistema
	DbSelectArea("GUU")
	dbSetOrder(3)
	If DbSeek(xFilial("GUU")+Alltrim(aDados[5]) )
		cMotorista	:= GUU->GUU_CDMTR
	Else
		cOBS		:= cOBS + CRLF +	 "MOTORISTA: " + Alltrim(aDados[5])
	EndIf

	dbSelectArea(cTab)
	If dbSeek(	PADR(Alltrim(aDados[1]) , TamSX3("GWN_FILIAL" )[1],'') + ;
				PADR(Alltrim(aDados[2]) , TamSX3("GWN_NRROM" )[1],'')) // Se encontrar registro, então Altera
		// Validação pra alterar apenas embarques com a situação igual a 'Digitado'
		If GWN->GWN_SIT == "1"
			RecLock(cTab,.F.)
				GWN->GWN_CDTRP   := Alltrim(aDados[3])
				GWN->GWN_OBS     := cOBS
				GWN->GWN_PLACAD  := cPlaca
				GWN->GWN_CDMTR   := cMotorista
				If GWN->GWN_CALC == "1"
					GWN->GWN_CALC := '4'
				EndIf		
			MsUnlock()
		EndIf
	Else
		// Senão cria  o registro
		RecLock(cTab,.T.)
			GWN->GWN_FILIAL  := Alltrim(aDados[1])
			GWN->GWN_NRROM   := Alltrim(aDados[2])
			GWN->GWN_CDTRP   := Alltrim(aDados[3])
			GWN->GWN_CDTPOP  := BuscaParam("MV_TPOPEMB","",Alltrim(aDados[1]))
			GWN->GWN_DTIMPL  := DATE()
			GWN->GWN_HRIMPL  := TIME()
			GWN->GWN_OBS     := cOBS
			GWN->GWN_PLACAD  :=  cPlaca
			GWN->GWN_CDMTR   := cMotorista
			GWN->GWN_SIT     := '1'
			GWN->GWN_CALC    := '2'
			GWN->GWN_AGRUP   := '2'
			GWN->GWN_BLOQPF  := '2'
			GWN->GWN_ORI     := '1'
			GWN->GWN_USUIMP  := USRRETNAME(RETCODUSR())
		MsUnlock()
	EndIf

	// Ponto de entrada permitirá gravar dados em campos específicos do registro de
	// Romaneio através da rotina de webservice de importação de romaneios
	If ExistBlock("GFEYWS01")
		ExecBlock("GFEYWS01",.F.,.F.,{aDados})
	EndIf

Return

// Função responsavel por incluir registros na tabela Emitentes
Function GFEInsGU3(aDados)
	Local cTab 	:= 'GU3' // Armazena a tabela
	Local cNRCID	:= ''

	dbSelectArea("GU7")
	dbSetOrder(3)
	If dbSeek( xFilial("GU7") + PADR(Alltrim(aDados[26]) , TamSX3("GU7_NMCID" )[1],'') + PADR(Alltrim(aDados[27]) , TamSX3("GU7_CDUF" )[1],''))
		cNRCID	:= GU7->GU7_NRCID
	Else
		cNRCID	:= Alltrim(aDados[14])
	EndIf

	dbSelectArea(cTab)
	// Busca o registro na tabela
	If dbSeek(xFilial(cTab)+ PADR(Alltrim(aDados[1]) , TamSX3("GU3_CDEMIT" )[1],'') )  	//Se encontrar registro, então Altera
		RecLock(cTab,.F.)
			GU3->GU3_NMEMIT	:= aDados[2]
			GU3->GU3_NMFAN	:= aDados[2]
			GU3->GU3_NMABRV	:= aDados[3]
			GU3->GU3_NATUR	:= Alltrim(aDados[4])
			GU3->GU3_CDGREM	:= Alltrim(aDados[5])
			GU3->GU3_DTIMPL	:= If(!empty(StoD(aDados[6])),StoD(aDados[6]),DDATABASE)
			GU3->GU3_TRANSP	:= Alltrim(aDados[7])
			GU3->GU3_CLIEN	:= Alltrim(aDados[8])
			GU3->GU3_FORN		:= Alltrim(aDados[9])
			GU3->GU3_AUTON	:= Alltrim(aDados[10])
			GU3->GU3_ENDER	:= aDados[11]
			GU3->GU3_BAIRRO	:= aDados[12]
			GU3->GU3_CEP		:= Alltrim(aDados[13])
			GU3->GU3_NRCID	:= cNRCID
			GU3->GU3_IDFED	:= Alltrim(aDados[15])
			GU3->GU3_IE		:= Alltrim(aDados[16])
			GU3->GU3_IM		:= Alltrim(aDados[17])
			GU3->GU3_CXPOS	:= Alltrim(aDados[18])
			GU3->GU3_EMAIL	:= Alltrim(aDados[19])
			GU3->GU3_FONE1	:= Alltrim(aDados[20])
			GU3->GU3_RAMAL1	:= VAL( SUBSTRING( aDados[21],1,4 ))
			GU3->GU3_FAX		:= Alltrim(aDados[22])
			GU3->GU3_WSITE	:= Alltrim(aDados[23])
			GU3->GU3_ACAOVC	:= If(!Empty(aDados[24]),aDados[24],GU3->GU3_ACAOVC)
			GU3->GU3_CTE		:= If(!Empty(aDados[25]),aDados[25],GU3->GU3_CTE)
			If Len(aDados) >= 30
				GU3->GU3_SIT	:= Alltrim(aDados[30]) 
			Else
				GU3->GU3_SIT	:= "1"
			EndIf
			GU3->GU3_CONICM	:= Alltrim(aDados[28])
		MsUnlock()
	Else
	    //Senão cria  o registro
		RecLock(cTab,.T.)
			GU3->GU3_FILIAL	:= xFilial(cTab)
			GU3->GU3_CDEMIT	:= Alltrim(aDados[1])
			GU3->GU3_NMEMIT	:= aDados[2]
			GU3->GU3_NMFAN	:= aDados[2]
			GU3->GU3_NMABRV	:= Alltrim(aDados[3])
			GU3->GU3_NATUR	:= Alltrim(aDados[4])
			GU3->GU3_CDGREM	:= Alltrim(aDados[5])
			GU3->GU3_DTIMPL	:= If(!empty(StoD(aDados[6])),StoD(aDados[6]),DDATABASE)
			GU3->GU3_ORIGEM	:= '2'
			If Len(aDados) >= 30
				GU3->GU3_SIT	:= Alltrim(aDados[30]) 
			Else
				GU3->GU3_SIT	:= "1"
			EndIf
			GU3->GU3_EMFIL	:= '2'
			GU3->GU3_TRANSP	:= Alltrim(aDados[7])
			GU3->GU3_CLIEN	:= Alltrim(aDados[8])
			GU3->GU3_FORN 	:= Alltrim(aDados[9])
			GU3->GU3_AUTON	:= Alltrim(aDados[10])
			GU3->GU3_ENDER	:= Alltrim(aDados[11])
			GU3->GU3_BAIRRO	:= aDados[12]
			GU3->GU3_CEP		:= Alltrim(aDados[13])
			GU3->GU3_NRCID	:= cNRCID
			GU3->GU3_IDFED	:= Alltrim(aDados[15])
			GU3->GU3_TPTRIB	:= '1'
			GU3->GU3_CONICM	:= Alltrim(aDados[28])
			GU3->GU3_CONISS	:= Iif( GU3->GU3_NATUR == "J" .Or. GU3->GU3_NATUR == "j", "1", "2") //tratamento para o caso de ser integrado um emitente pessoa física.
			GU3->GU3_IE		:= Alltrim(aDados[16])
			GU3->GU3_IM		:= Alltrim(aDados[17])
			GU3->GU3_CXPOS	:= Alltrim(aDados[18])
			GU3->GU3_EMAIL	:= Alltrim(aDados[19])
			GU3->GU3_FONE1	:= Alltrim(aDados[20])
			GU3->GU3_RAMAL1	:= VAL( SUBSTRING( aDados[21],1,4 ))
			GU3->GU3_FAX		:= Alltrim(aDados[22])
			GU3->GU3_WSITE	:= Alltrim(aDados[23])
			GU3->GU3_MVTERC	:= '2'
			GU3->GU3_FRCOMB	:= '2'
			GU3->GU3_MAXDOC	:= 999
			GU3->GU3_AGRDOC	:= '2'
			GU3->GU3_ACOCO	:= '1'
			GU3->GU3_PFFIL	:= '2'
			GU3->GU3_PFUF		:= '2'
			GU3->GU3_PFCLAS	:= '2'
			GU3->GU3_PFTPFR	:= '2'
			GU3->GU3_PFNORM	:=  1
			GU3->GU3_PFCPVL	:=  1
			GU3->GU3_PFCPIC	:=  1
			GU3->GU3_PFDEV	:=  1
			GU3->GU3_PFREDE	:=  1
			GU3->GU3_PFREEN	:=  1
			GU3->GU3_PFSERV	:=  1
			GU3->GU3_ENTOBR	:= '2'
			GU3->GU3_CALCVC	:= '2'
			GU3->GU3_ACAOVC	:= If(!Empty(aDados[24]),aDados[24],'2')
			GU3->GU3_TPFREQ	:= '0'
			GU3->GU3_SEGUN	:= '2'
			GU3->GU3_TERCA	:= '2'
			GU3->GU3_QUARTA	:= '2'
			GU3->GU3_QUINTA	:= '2'
			GU3->GU3_SEXTA	:= '2'
			GU3->GU3_ICMPRE	:= '2'
			GU3->GU3_SBTRIB	:= '2'
			GU3->GU3_APUICM	:= '1'
			GU3->GU3_APUISS	:= '1'
			GU3->GU3_CTE		:= If(!Empty(aDados[25]),aDados[25],'2')
			GU3->GU3_FATAUT	:= '2'
			GU3->GU3_CAUTPF	:= '2'
			GU3->GU3_PFCALC	:= '2'
			GU3->GU3_MODAL	:= '1'	
			If GU3->GU3_TRANSP == '1'
				GU3->GU3_CATTRP	:= '1'	
			ElseIf GU3->GU3_AUTON == '1'
				GU3->GU3_CATTRP	:= '2'	
			Else
				GU3->GU3_CATTRP	:= '8'	
			EndIf	
		MsUnlock()
	EndIf

Return

// Função responsavel por incluir registros na tabela Contatos
Function GFEInsGU2(aDados)
	Local cTab	:= 'GU2' // Armazena a tabela

	dbSelectArea(cTab)
	// Busca registro na tabela
	If dbSeek(	xFilial(cTab) +;
			 	PADR(Alltrim(aDados[1]) , TamSX3("GU2_CDEMIT" )[1],'') + ;
			 	PADR(Alltrim(aDados[2]) , TamSX3("GU2_SEQ" )[1]   ,''))// Se encontrar registro, então Altera
		RecLock(cTab,.F.)
			GU2->GU2_NOME 	:= aDados[3]
			GU2->GU2_SETOR 	:= aDados[4]
			GU2->GU2_CARGO 	:= aDados[5]
			GU2->GU2_EMAIL 	:= Alltrim(aDados[6])
			GU2->GU2_FONE1	:= Alltrim(aDados[7])
			GU2->GU2_RAMAL1	:= VAL( SUBSTRING( aDados[8],1,4 ))
			GU2->GU2_FAX		:= Alltrim(aDados[9])
			GU2->GU2_RAMALF	:= VAL(aDados[10])
			GU2->GU2_OBS		:= aDados[11]
			GU2->GU2_SIT		:= '1'
		MsUnlock()
	Else
		// Senão cria  o registro
		RecLock(cTab,.T.)
			GU2->GU2_FILIAL 	:= xFilial(cTab)
			GU2->GU2_CDEMIT 	:= Alltrim(aDados[1])
			GU2->GU2_SEQ 		:= Alltrim(aDados[2])
			GU2->GU2_SIT 		:= '1'
			GU2->GU2_NOME 	:= aDados[3]
			GU2->GU2_SETOR 	:= aDados[4]
			GU2->GU2_CARGO 	:= aDados[5]
			GU2->GU2_EMAIL 	:= Alltrim(aDados[6])
			GU2->GU2_FONE1 	:= Alltrim(aDados[7])
			GU2->GU2_RAMAL1 	:= VAL( SUBSTRING( aDados[8],1,4 ))
			GU2->GU2_FAX 		:= Alltrim(aDados[9])
			GU2->GU2_RAMALF 	:= VAL(aDados[10])
			GU2->GU2_OBS 		:= aDados[11]
		MsUnlock()
	EndIf

Return

// Função responsavel por incluir registros na tabela Documentos de Carga
Function GFEInsGW1(aDados)
	Local cTab			:= 'GW1' //Armazena a tabela
	Local cNRCID		:= ""
	Local nLenADados	:= Len(aDados)

	dbSelectArea("GU7")
	dbSetOrder(3)
	If dbSeek( xFilial("GU7") + PADR(Alltrim(aDados[24]) , TamSX3("GU7_NMCID" )[1],'') + PADR(Alltrim(aDados[25]) , TamSX3("GU7_CDUF" )[1],''))
		cNRCID	:= GU7->GU7_NRCID
	Else
		cNRCID	:= Alltrim(aDados[20])
	EndIf

	dbSelectArea(cTab)
	dbSetOrder(1)
	If !dbSeek(	PADR(Alltrim(aDados[1]) , TamSX3("GW1_FILIAL" )[1],'') +;
					PADR(Alltrim(aDados[2]) , TamSX3("GW1_CDTPDC" )[1],'') + ;
					PADR(Alltrim(aDados[3]) , TamSX3("GW1_EMISDC" )[1],'') + ;
					PADR(Alltrim(aDados[4]) , TamSX3("GW1_SERDC" )[1] ,'') + ;
					PADR(Alltrim(aDados[5]) , TamSX3("GW1_NRDC" )[1]  ,'') )
		// Cria  o registro
		RecLock(cTab,.T.)
			GW1->GW1_FILIAL    := Alltrim(aDados[1])
			GW1->GW1_CDTPDC    := Alltrim(aDados[2])
			GW1->GW1_EMISDC    := Alltrim(aDados[3])
			GW1->GW1_SERDC     := Alltrim(aDados[4])
			GW1->GW1_NRDC      := Alltrim(aDados[5])
			GW1->GW1_DTEMIS    := StoD(Alltrim(aDados[6]))
			GW1->GW1_CDDEST    := Alltrim(aDados[7])
			GW1->GW1_SIT       := Alltrim(aDados[8])
			GW1->GW1_DTIMPL    := DDATABASE
			GW1->GW1_TPFRET    := Alltrim(aDados[10])
			GW1->GW1_NRROM     := Alltrim(aDados[11])
			GW1->GW1_DSESP     := Alltrim(aDados[12])
			GW1->GW1_REGCOM    := Alltrim(aDados[13])
			GW1->GW1_REPRES    := Alltrim(aDados[14])
			GW1->GW1_USO       := Alltrim(aDados[15])
			GW1->GW1_CDREM     := Alltrim(aDados[16])
			GW1->GW1_ENTEND    := Alltrim(aDados[17])
			GW1->GW1_ENTBAI    := Alltrim(aDados[18])
			GW1->GW1_ENTCEP    := Alltrim(aDados[19])
			GW1->GW1_ENTNRC    := cNRCID
			GW1->GW1_DTPENT    := StoD(Alltrim(aDados[21]))
			GW1->GW1_DTPSAI    := StoD(Alltrim(aDados[22]))
			GW1->GW1_HRPSAI    := If(len(Alltrim(aDados[23]) ) == 4 , '0' + Alltrim(aDados[23]), Alltrim(aDados[23]))
			GW1->GW1_ORIGEM    := '2'  //ERP
			GW1->GW1_HRIMPL    := TIME()
			GW1->GW1_ENVEDI    := '2'
			GW1->GW1_ICMSDC    := '1'
			GW1->GW1_HRPENT    := TIME()
			GW1->GW1_AUTSEF    := Alltrim(aDados[26])
			GW1->GW1_DANFE     := Alltrim(aDados[27])
			If Len(aDados) >= 32
				GW1->GW1_QTVOL	:= Val(Alltrim(aDados[32]))
			EndIf		
	    	If  GfeVerCmpo({"GW1_ROMTV"})
				GW1->GW1_ROMTV	:= If(nLenADados >= 28, Alltrim(aDados[28]), '')
				GW1->GW1_ROMCF	:= If(nLenADados >= 29, Alltrim(aDados[29]), '')
				GW1->GW1_ROMTO	:= If(nLenADados >= 30, Alltrim(aDados[30]), '')
			Endif
			If GfeVerCmpo({"GW1_SITFT"})	
		        GW1->GW1_SITFT	:= '1'
			Endif		
			// Valor inicial (vazio) no Datasul = 0, no GFE = vazio
	    	If AllTrim(GW1->GW1_NRROM) == '0'
	    		GW1->GW1_NRROM	:= ''
	    	EndIf
			// Início Ponto de Entrada LordPlastics
			If ExistBlock("GFEYWS03")
				ExecBlock("GFEYWS03",.F.,.F.,{aDados})
			EndIf
		MsUnlock()
		
	   	If !Empty(GW1->GW1_NRROM) 
	    	If  GfeVerCmpo({"GW1_ROMTV"})
				dbSelectArea("GWN")
				dbSetOrder(1)
				If dbSeek(GW1->GW1_FILIAL + GW1->GW1_NRROM)
					RecLock("GWN", .F.)
						If !Empty(GW1->GW1_ROMCF)
							GWN->GWN_CDCLFR := GW1->GW1_ROMCF
						EndIf
						If !Empty(GW1->GW1_ROMTV)
							GWN->GWN_CDTPVC := GW1->GW1_ROMTV
						EndIf
						If !Empty(GW1->GW1_ROMTO)
							GWN->GWN_CDTPOP	:= PadR(AllTrim(GW1->GW1_ROMTO),10)
						EndIf
					GWN->( MsUnlock() )
				EndIf
			EndIf
	   	EndIf

		// Execução Automática da função de liberação do documento de carga
		If Len(aDados) >= 31
			If Alltrim(aDados[31]) == 'Y'
				GFEX101REG()
			EndIf
		EndIf
	Else
		// Modifica  o registro
		If Empty(GW1->GW1_DANFE)
			RecLock(cTab,.F.)
				GW1->GW1_AUTSEF    := Alltrim(aDados[26])
				GW1->GW1_DANFE     := Alltrim(aDados[27])
			MsUnlock()
		EndIf	
	EndIf

	If ExistBlock("GFEYWS02")
		ExecBlock("GFEYWS02",.f.,.f.,{aDados})
	EndIf

Return

// Função responsavel por incluir registros na tabela Trechos do Documentos de Carga
Function GFEInsGWU(aDados)
	Local cTab := 'GWU' // Armazena a tabela
	Local cNRCID := ''
	Local cSeq	   	:= AllTrim(aDados[6])
	
	cSeq := StrZero(Val(cSeq), 2)

	dbSelectArea("GU7")
	dbSetOrder(3)
	If dbSeek( xFilial("GU7") + PADR(Alltrim(aDados[10]) , TamSX3("GU7_NMCID" )[1],'') + PADR(Alltrim(aDados[11]) , TamSX3("GU7_CDUF" )[1],''))
		cNRCID	:= GU7->GU7_NRCID
	Else
		cNRCID := Alltrim(aDados[8])
	EndIf

	dbSelectArea(cTab)
	dbSetOrder(1)
	If dbSeek(	PADR(Alltrim(aDados[1]) , TamSX3("GWU_FILIAL" )[1],'') +;
				PADR(Alltrim(aDados[2]) , TamSX3("GWU_CDTPDC" )[1],'') + ;
				PADR(Alltrim(aDados[3]) , TamSX3("GWU_EMISDC" )[1],'') + ;
				PADR(Alltrim(aDados[4]) , TamSX3("GWU_SERDC" )[1] ,'') + ;
				PADR(Alltrim(aDados[5]) , TamSX3("GWU_NRDC" )[1] ,'') + ;
				PADR(cSeq , TamSX3("GWU_SEQ" )[1]  ,'') )
		dbSelectArea("GW1")
		dbSetOrder(1)
		dbSeek(GWU->GWU_FILIAL + GWU->GWU_CDTPDC + GWU->GWU_EMISDC + GWU->GWU_SERDC + GWU->GWU_NRDC)
		If Empty(GW1->GW1_NRROM)
			RecLock(cTab,.F.)
				GWU->GWU_CDTRP     := Alltrim(aDados[7])
				GWU->GWU_NRCIDD    := cNRCID
				GWU->GWU_PAGAR     := Alltrim(aDados[9])
			MsUnlock()
		EndIf
	Else
		RecLock(cTab,.T.)
			GWU->GWU_FILIAL    := Alltrim(aDados[1])
			GWU->GWU_CDTPDC    := Alltrim(aDados[2])
			GWU->GWU_EMISDC    := Alltrim(aDados[3])
			GWU->GWU_SERDC     := Alltrim(aDados[4])
			GWU->GWU_NRDC      := Alltrim(aDados[5])
			GWU->GWU_SEQ       := cSeq
			GWU->GWU_CDTRP     := Alltrim(aDados[7])
			GWU->GWU_NRCIDD    := cNRCID
			GWU->GWU_PAGAR     := Alltrim(aDados[9])
			If Len(aDados) >= 12
				GWU->GWU_CDTPVC 	 := Alltrim(aDados[12])
			EndIf
		MsUnlock()
	EndIf

Return

// Função responsável por incluir registros na tabela Unitizadores do Documentos de Carga
Function GFEInsGWB(aDados)
	Local cTab := 'GWB' // Armazena a tabela

	dbSelectArea(cTab)
	dbSetOrder(2)
	// Busca o registro na base
	If dbSeek(	PADR(Alltrim(aDados[1]) , TamSX3("GWB_FILIAL" )[1],'') +;
				PADR(Alltrim(aDados[2]) , TamSX3("GWB_CDTPDC" )[1],'') + ;
				PADR(Alltrim(aDados[3]) , TamSX3("GWB_EMISDC" )[1],'') + ;
				PADR(Alltrim(aDados[4]) , TamSX3("GWB_SERDC" )[1] ,'') + ;
				PADR(Alltrim(aDados[5]) , TamSX3("GWB_NRDC" )[1] ,'') + ;
				PADR(Alltrim(aDados[6]) , TamSX3("GWB_CDUNIT" )[1]  ,'') )
		RecLock(cTab,.F.)
			GWB->GWB_QTDE      := Val(aDados[7])
		MsUnlock()
	Else
	// Senão cria o registro
		RecLock(cTab,.T.)
			GWB->GWB_FILIAL    := Alltrim(aDados[1])
			GWB->GWB_CDTPDC    := Alltrim(aDados[2])
			GWB->GWB_EMISDC    := Alltrim(aDados[3])
			GWB->GWB_SERDC     := Alltrim(aDados[4])
			GWB->GWB_NRDC      := Alltrim(aDados[5])
			GWB->GWB_CDUNIT    := Alltrim(aDados[6])
			GWB->GWB_QTDE      := VAL(STRTRAN ( aDados[7] , "," , "."  ) )	
		MsUnlock()
	EndIf

Return

// Função responsavel por incluir registros na tabela Itens do Documentos de Carga
Function GFEInsGW8(aDados)
	Local cTab 		:= 'GW8' // Armazena a tabela
	Local cClassFRT	:= BuscaClasFrete( PADR(Alltrim(aDados[7]), TamSX3("GW8_ITEM")[1], ''), PADR(Alltrim(aDados[1]), TamSX3("GW8_FILIAL" )[1], ''))
	Local cCDTI		:= BuscaTpIt( PADR(Alltrim(aDados[7]), TamSX3("GW8_ITEM")[1], ''), PADR(Alltrim(aDados[1]) , TamSX3("GW8_FILIAL" )[1],'')  )

	dbSelectArea(cTab)
	dbSetOrder(2)
	// Busca o registro na tabela
	If dbSeek(	PADR(Alltrim(aDados[1]) , TamSX3("GW8_FILIAL" )[1],'') +;
				PADR(Alltrim(aDados[2]) , TamSX3("GW8_CDTPDC" )[1],'') + ;
				PADR(Alltrim(aDados[3]) , TamSX3("GW8_EMISDC" )[1],'') + ;
				PADR(Alltrim(aDados[4]) , TamSX3("GW8_SERDC" )[1] ,'') + ;
				PADR(Alltrim(aDados[5]) , TamSX3("GW8_NRDC" )[1]  ,'') + ;
				PADR(Alltrim(aDados[6]) , TamSX3("GW8_SEQ" )[1]  ,'') )

		dbSelectArea("GW1")
		dbSetOrder(1)
		dbSeek(GW8->GW8_FILIAL + GW8->GW8_CDTPDC + GW8->GW8_EMISDC + GW8->GW8_SERDC + GW8->GW8_NRDC)
		If Empty(GW1->GW1_NRROM)
			RecLock(cTab,.F.)
				GW8->GW8_QTDE		:= VAL(STRTRAN ( aDados[8] , "," , "."  ) )
				GW8->GW8_VALOR	:= VAL(STRTRAN ( aDados[9] , "," , "."  ) )
				GW8->GW8_PESOR	:= VAL(STRTRAN ( aDados[10] , "," , "."  ) )
				GW8->GW8_INFO1	:= Alltrim(aDados[11])
				GW8->GW8_UNINEG	:= Alltrim(aDados[12])
				GW8->GW8_DSITEM	:= aDados[13]
				GW8->GW8_VOLUME	:= VAL(STRTRAN ( aDados[14] , "," , "."  ) )
				GW8->GW8_INFO3	:= Alltrim(aDados[15])
				GW8->GW8_INFO4	:= Alltrim(aDados[16])
				GW8->GW8_INFO5	:= Alltrim(aDados[17])
				GW8->GW8_CDCLFR	:= cClassFRT
				GW8->GW8_RATEIO	:= Iif(Len(aDados)>20, aDados[21], '1')
				GW8->GW8_TPITEM	:= cCDTI
				GW8->GW8_TRIBP	:= Iif(Len(aDados)>19, aDados[20], '1')
				GW8->GW8_INFO2	:= Alltrim(aDados[18])
				GW8->GW8_CRDICM	:= Alltrim(aDados[22])
				GW8->GW8_DIFICM	:= 0
				GW8->GW8_QTDALT	:= VAL(STRTRAN ( aDados[19] , "," , "."  ) )
			MsUnlock()
		EndIf
	Else
		// Senão cria  o registro
		RecLock(cTab,.T.)
			GW8->GW8_FILIAL	:= Alltrim(aDados[1])
			GW8->GW8_CDTPDC	:= Alltrim(aDados[2])
			GW8->GW8_EMISDC	:= Alltrim(aDados[3])
			GW8->GW8_SERDC	:= Alltrim(aDados[4])
			GW8->GW8_NRDC		:= Alltrim(aDados[5])
			GW8->GW8_SEQ		:= Alltrim(aDados[6])
			GW8->GW8_ITEM		:= Alltrim(aDados[7])
			GW8->GW8_QTDE		:= VAL(STRTRAN ( aDados[8] , "," , "."  ) )
			GW8->GW8_VALOR	:= VAL(STRTRAN ( aDados[9] , "," , "."  ) )
			GW8->GW8_PESOR	:= VAL(STRTRAN ( aDados[10] , "," , "."  ) )
			GW8->GW8_INFO1	:= Alltrim(aDados[11])
			GW8->GW8_UNINEG	:= Alltrim(aDados[12])
			GW8->GW8_DSITEM	:= aDados[13]
			GW8->GW8_VOLUME	:= VAL(STRTRAN ( aDados[14] , "," , "."  ) )
			GW8->GW8_INFO3	:= Alltrim(aDados[15])
			GW8->GW8_INFO4	:= Alltrim(aDados[16])
			GW8->GW8_INFO5	:= Alltrim(aDados[17])
			GW8->GW8_CDCLFR	:= cClassFRT
			GW8->GW8_RATEIO	:= Iif(Len(aDados)>20, aDados[21], '1')
			GW8->GW8_TPITEM	:= cCDTI
			GW8->GW8_TRIBP	:= Iif(Len(aDados)>19, aDados[20], '1')
			GW8->GW8_INFO2	:= Alltrim(aDados[18])
			GW8->GW8_CRDICM	:= Alltrim(aDados[22])
			GW8->GW8_DIFICM	:= 0
			GW8->GW8_QTDALT	:= VAL(STRTRAN ( aDados[19] , "," , "."  ) )
		MsUnlock()
	EndIf

Return

// Função responsavel por incluir registros na tabela Documentos de Carga de Entrada
Function GFEInsGW1Ent(aDados)
	Local cRet := ""
	Local cTab := 'GW1' // Armazena a tabela
	Local nLenADados := Len(aDados)

	dbSelectArea(cTab)
	dbSetOrder(1)

	If !dbSeek(	PADR(Alltrim(aDados[1]) , TamSX3("GW1_FILIAL" )[1],'') +; //
					PADR(Alltrim(aDados[2]) , TamSX3("GW1_CDTPDC" )[1],'') + ;
					PADR(Alltrim(aDados[3]) , TamSX3("GW1_EMISDC" )[1],'') + ;
					PADR(Alltrim(aDados[4]) , TamSX3("GW1_SERDC" )[1] ,'') + ;
					PADR(Alltrim(aDados[5]) , TamSX3("GW1_NRDC" )[1]  ,'') )

		RecLock(cTab,.T.)
			GW1->GW1_FILIAL    := Alltrim(aDados[1])
			GW1->GW1_CDTPDC    := Alltrim(aDados[2])
			GW1->GW1_EMISDC    := Alltrim(aDados[3])
			GW1->GW1_SERDC     := Alltrim(aDados[4])
			GW1->GW1_NRDC      := Alltrim(aDados[5])
			GW1->GW1_DTEMIS    := FormataData(aDados[6])
			GW1->GW1_CDREM     := Alltrim(aDados[7])
			GW1->GW1_CDDEST    := Alltrim(aDados[8])
			GW1->GW1_SIT       := '2'
			GW1->GW1_DTIMPL    := DDATABASE
			GW1->GW1_TPFRET    := Alltrim(aDados[10])
			GW1->GW1_ORIGEM    := '2'  // ERP
			GW1->GW1_HRIMPL    := TIME()
			GW1->GW1_ENVEDI    := '2'
			GW1->GW1_USO       := If(nLenADados >= 11, aDados[11], '1')
			GW1->GW1_ICMSDC    := '1'
			GW1->GW1_HRPENT    := TIME()		
			If GfeVerCmpo({"GW1_SITFT"})
				GW1->GW1_SITFT		:= '6'
			EndIf
			If GfeVerCmpo({"GW1_ROMTV"})
				GW1->GW1_ROMTV		:= If(nLenADados >= 12, Alltrim(aDados[12]), '')
				GW1->GW1_ROMCF		:= If(nLenADados >= 13, Alltrim(aDados[13]), '')
				GW1->GW1_ROMTO		:= If(nLenADados >= 14, Alltrim(aDados[14]), '')
			EndIf
			GW1->GW1_CARREG		:= If(nLenADados >= 15, Alltrim(aDados[15]), '')
			GW1->GW1_DANFE		:= Alltrim(aDados[16])    	
	    	// Valor inicial (vazio) no Datasul = 0, no GFE = vazio
			If AllTrim(GW1->GW1_CARREG) == '0'
				GW1->GW1_CARREG := ''
			EndIf
			// Execução Automática da função de liberação do documento de carga
			If Alltrim(aDados[17]) == 'Y'
				cRet := GFEX101REG()
			EndIf
			// Início Ponto de Entrada LordPlastics
			If ExistBlock("GFEYWS04")
				ExecBlock("GFEYWS04",.F.,.F.,{aDados})
			EndIf
		MsUnlock()
	EndIf

	If cRet == ""
		dbSelectArea("GWN")
		dbSetOrder(1)
		If dbSeek(GW1->GW1_FILIAL + GW1->GW1_NRROM)
			// 	Retornar situação do cálculo automático (conteúdo do campo GWN_CALC) + "observação do cálculo do Romaneio" (GWN_MTCALC)
			//	1=Calculado com Sucesso;2=Nao Calculado;3=Tentativa sem Sucesso;4=Necessita Recalculo
			If GWN->GWN_CALC == '1'
				cRet := NoAcento(AnsiToOem( "#GWN|Calculado com Sucesso|" 	+ StrTran(GWN->GWN_MTCALC,CRLF," ") )) + "|"
			ElseIf GWN->GWN_CALC == '2'
				cRet := NoAcento(AnsiToOem( "#GWN|Não Calculado|" 			+ StrTran(GWN->GWN_MTCALC,CRLF," ") )) + "|"
			ElseIf GWN->GWN_CALC == '3'
				cRet := NoAcento(AnsiToOem( "#GWN|Tentativa sem Sucesso|" 	+ StrTran(GWN->GWN_MTCALC,CRLF," ") )) + "|"
			ElseIf GWN->GWN_CALC == '4'
				cRet := NoAcento(AnsiToOem( "#GWN|Necessita Recálculo|" 	+ StrTran(GWN->GWN_MTCALC,CRLF," ") )) + "|"
			EndIf
		EndIf
	EndIf
	
Return cRet

// Função responsável por incluir registros na tabela Trechos do Documentos de Carga
Function GFEInsGWUEnt(aDados)
	Local cNRCID 	:= ''
	Local cSeq	   	:= AllTrim(aDados[6])
	
	cSeq := StrZero(Val(cSeq), 2)
	
	dbSelectArea("GU7")
	dbSetOrder(3)
	If dbSeek(xFilial("GU7") + PADR(Alltrim(aDados[10]) , TamSX3("GU7_NMCID" )[1]  ,'') + PADR(Alltrim(aDados[11]) , TamSX3("GU7_CDUF" )[1]  ,'') )
		cNRCID := GU7->GU7_NRCID
	Else
		cNRCID := Alltrim(aDados[8])
	EndIf

	dbSelectArea('GWU')
	GWU->( dbSetOrder(1) )
	If GWU-> ( !dbSeek(	PADR(Alltrim(aDados[1]) , TamSX3("GWU_FILIAL" )[1],'') +;
							PADR(Alltrim(aDados[2]) , TamSX3("GWU_CDTPDC" )[1],'') + ;
							PADR(Alltrim(aDados[3]) , TamSX3("GWU_EMISDC" )[1],'') + ;
							PADR(Alltrim(aDados[4]) , TamSX3("GWU_SERDC" )[1] ,'') + ;
							PADR(Alltrim(aDados[5]) , TamSX3("GWU_NRDC" )[1] ,'') + ;
							PADR(cSeq , TamSX3("GWU_SEQ" )[1]  ,'') ) )
		RecLock('GWU', .T.)
			GWU->GWU_FILIAL := Alltrim(aDados[1])
			GWU->GWU_CDTPDC := Alltrim(aDados[2])
			GWU->GWU_EMISDC := Alltrim(aDados[3])
			GWU->GWU_SERDC  := Alltrim(aDados[4])
			GWU->GWU_NRDC   := Alltrim(aDados[5])
			GWU->GWU_SEQ    := cSeq
			GWU->GWU_CDTRP  := Alltrim(aDados[7])
			GWU->GWU_NRCIDD := cNRCID
			GWU->GWU_PAGAR  := Alltrim(aDados[9])
			GWU->GWU_CDTPVC := Alltrim(aDados[12])
		MsUnlock()
	EndIf

Return

// Função responsável por incluir registros na tabela Itens do Documentos de Carga de Entrada
Function GFEInsGW8Ent(aDados)
	Local cClasFrt  	:= BuscaClasFrete( PADR(Alltrim(aDados[7]), TamSX3("GW8_ITEM")[1], '') , PADR(Alltrim(aDados[1]) , TamSX3("GW1_FILIAL" )[1],'')  )
	Local cTPITEM   	:= BuscaTpIt( PADR(Alltrim(aDados[7]), TamSX3("GW8_ITEM")[1], '') , PADR(Alltrim(aDados[1]) , TamSX3("GW1_FILIAL" )[1],'')  )
	Local cSeqItem  	:= PadL("1", TamSX3("GW8_SEQ")[1], "0")
	Local nLenAdados	:= Len(aDados)
	
	dbSelectArea("GW8")
	GW8->( dbSetOrder(1) )
	If GW8->( dbSeek(	PadR(aDados[1] , TamSX3("GW1_FILIAL"  )[1]) + ;
						PadR(aDados[2] , TamSX3("GW1_CDTPDC"  )[1]) + ;
						PadR(aDados[3] , TamSX3("GW1_EMISDC"  )[1]) + ;
						PadR(aDados[4] , TamSX3("GW1_SERDC"   )[1]) + ;
						PadR(aDados[5] , TamSX3("GW1_NRDC"    )[1]) + ;
						PadR(aDados[7] , TamSX3("GW8_ITEM"    )[1]) + ; // GW8_ITEM
						PadR(aDados[18], TamSX3("GW8_UNINEG"  )[1]) + ; // GW8_UNINEG
						PadR(aDados[14], TamSX3("GW8_INFO1"   )[1]) )) // GW8_INFO1	
		Return
	EndIf	
	
	dbSelectArea("GW8")
	GW8->( dbSetOrder(2) )
	GW8->( dbSeek(PadR(aDados[1], TamSX3("GW1_FILIAL")[1]) + ;
					PadR(aDados[2], TamSX3("GW1_CDTPDC")[1]) + ;
					PadR(aDados[3], TamSX3("GW1_EMISDC")[1]) + ;
					PadR(aDados[4], TamSX3("GW1_SERDC")[1] ) + ;
					PadR(aDados[5], TamSX3("GW1_NRDC")[1]  ) + ;
					Replicate("z" , TamSX3("GW8_SEQ")[1]   ), .T.) )
	GW8->( dbSkip(-1) )
	If !GW8->( Eof() ) .And.	GW8->GW8_FILIAL == PadR(aDados[1], TamSX3("GW1_FILIAL")[1]) .And.;
								GW8->GW8_CDTPDC == PadR(aDados[2], TamSX3("GW1_CDTPDC")[1]) .And.;
								GW8->GW8_EMISDC == PadR(aDados[3], TamSX3("GW1_EMISDC")[1]) .And.;
								GW8->GW8_SERDC  == PadR(aDados[4], TamSX3("GW1_SERDC")[1] ) .And.;
								GW8->GW8_NRDC   == PadR(aDados[5], TamSX3("GW1_NRDC")[1])

		cSeqItem := StrZero(Val(GW8->GW8_SEQ) + 1, TamSX3("GW8_SEQ")[1])
	EndIf

	RecLock("GW8", .T.)
		GW8->GW8_FILIAL   :=  Alltrim(aDados[1])
		GW8->GW8_CDTPDC   :=  Alltrim(aDados[2])
		GW8->GW8_EMISDC   :=  Alltrim(aDados[3])
		GW8->GW8_SERDC    :=  Alltrim(aDados[4])
		GW8->GW8_NRDC     :=  Alltrim(aDados[5])
		GW8->GW8_SEQ      :=  cSeqItem
		GW8->GW8_ITEM     :=  Alltrim(aDados[7])
		GW8->GW8_DSITEM   :=  Alltrim(aDados[8])
		GW8->GW8_QTDE     :=  VAL(STRTRAN ( aDados[9]  , "," , "."  ) )
		GW8->GW8_VALOR    :=  VAL(STRTRAN ( aDados[10] , "," , "."  ) )
		GW8->GW8_VOLUME   :=  VAL(STRTRAN ( aDados[11] , "," , "."  ) )
		GW8->GW8_PESOR    :=  VAL(STRTRAN ( aDados[12] , "," , "."  ) )
		GW8->GW8_PESOC    :=  VAL(STRTRAN ( aDados[13] , "," , "."  ) )
		GW8->GW8_INFO1    :=  Alltrim(aDados[14])
		GW8->GW8_INFO3    :=  Alltrim(aDados[15])
		GW8->GW8_INFO5    :=  Alltrim(aDados[16])
		GW8->GW8_UNINEG   :=  Alltrim(aDados[18])
		// Verifica se existe a posição no array de integração, caso não exista, usa o inicializar padrão
		GW8->GW8_CRDICM   := IIF(nLenAdados >= 19, aDados[19], "1")
		GW8->GW8_DIFICM   := IIF(nLenAdados > 19,  VAL(STRTRAN( aDados[20] , "," , "." )),  0 )
		GW8->GW8_TRIBP    :=  Alltrim(aDados[17])
		GW8->GW8_CDCLFR   :=  cClasFrt
		GW8->GW8_RATEIO   := Iif(Len(aDados)>20, aDados[21], '1')
		GW8->GW8_TPITEM   := cTPITEM
	MsUnlock()
	
	// Quando adiciona itens a um documento de carga já existente que possui cálculo automático
	// e o mesmo já foi efetuado, deve deixar a situação do cálculo automático como pendente
	// para que seja realizado novamente
	
	If GfeVerCmpo({"GW1_CALCAT"})
		cChaveGW1 := 	PadR(aDados[1], TamSX3("GW1_FILIAL")[1]) + ;
						PadR(aDados[2], TamSX3("GW1_CDTPDC")[1]) + ;
						PadR(aDados[3], TamSX3("GW1_EMISDC")[1]) + ;
						PadR(aDados[4], TamSX3("GW1_SERDC")[1]) + ;
						PadR(aDados[5], TamSX3("GW1_NRDC")[1])
		
		dbSelectArea("GW1")
		If Posicione("GW1",1,cChaveGW1,"GW1_CALCAT") $ "2;3"
			GW1->(dbSetOrder(1))
			If GW1->( dbSeek(cChaveGW1) )
				RecLock("GW1",.F.)
					GW1->GW1_CALCAT := "1"
					GW1->GW1_SIT    := "2"
				MsUnlock("GW1")
			EndIf
		EndIf		
	EndIf
	
Return

// Função responsável por incluir registros de cálculo Combinado
Function GFEInsGWF(aDados)
	// Estrutura do array aDados
	// 1.	GW1_FILIAL
	// 2. 	GW1_SERDC
	// 3.	GW1_NRDC
	// 4.	GW1_CDTPDC
	// 5.	GW1_CDDEST
	// 6.	GW1_EMISDC
	// 7.	GWG_NRTAB
	// 	8.	GWG_CDCLFR
	// 9.	GWG_DTVALI
	// 10.	GWG_NRROTA
	// 11.	GWG_CDTPOP
	// 12.	GWG_CDTPVC
	// 13.	GWU_SEQ	
	// 14.	GWI_CDCOMP
	// 15.	GWI_VLFRET
	// 16.	{Repete componentes}
	Local aTam := {	TamSX3("GW1_FILIAL")[1]	,;
						TamSX3("GW1_SERDC")[1]	,;
						TamSX3("GW1_NRDC")[1]	,;
						TamSX3("GW1_CDTPDC")[1]	,;
						TamSX3("GW1_CDDEST")[1]	,;
						TamSX3("GW1_EMISDC")[1]	,;
						TamSX3("GWG_NRTAB")[1]	,;
						TamSX3("GWG_CDCLFR")[1]	,;
						TamSX3("GWG_DTVALI")[1]	,;
						TamSX3("GWG_NRROTA")[1]	,;
						TamSX3("GWG_CDTPOP")[1]	,;
						TamSX3("GWG_CDTPVC")[1]	,;
						TamSX3("GWU_SEQ")[1]	,;
						TamSX3("GWI_CDCOMP")[1]	,;
						TamSX3("GWI_VLFRET")[1]	}
	Local cChaveGW1 :=	PadR(aDados[1], aTam[1])+ ;
							PadR(aDados[4], aTam[4]) + ;
							PadR(aDados[6], aTam[6]) + ;
							PadR(aDados[2], aTam[2]) + ;
							PadR(aDados[3], aTam[3])
	Local lCalcCot  	:= .F. // Tem cálculo combinado
	Local oModel		:= FwLoadModel("GFEA084")
	Local oModelGWH 	:= oModel:GetModel("GFEA084_GWH")
	Local oModelGWI 	:= oModel:GetModel("GFEA084_GWI")
	Local aComp 		:= {} // Armazena os trechos para teste de agrupamento em unidades de cálculo
	Local cChaveGWH 	:= ""
	Local nCompoIni 	:= 14 // Posição de início dos componentes
	Local nCompoTam 	:= 2 // Quantidade de posição do componente
	Local nDados 		:= Len(aDados)
	Local cSeq 		:= StrZero(Val(aDados[13]),aTam[13])
	Local cSeqTre 	:= PadR(StrZero(Val(aDados[13]),aTam[13]),TamSx3("GWF_SEQTRE")[1])
	Local aCalcDel 	:= {}
	Local nX
	Local cFilAtu 	:= cFilAnt
	Private GFELogWSF
	
	cFilAnt := GW1->GW1_FILIAL
	
	dbSelectArea("GW1")
	GW1->(dbSetOrder(1))
	If !GW1->(dbSeek(cChaveGW1))
		Return
	EndIf
	
	dbSelectArea("GWU")
	GWU->(dbSetOrder(1))
	If !GWU->(dbSeek(cChaveGW1))
		Return
	EndIf
	
	// Verifica se já existe um calcúlo ORIGEM 3 para o documento/trecho e exclui-o
	dbSelectArea("GWH")
	GWH->(dbSetOrder(2))
	dbSelectArea("GWF")
	GWF->(dbSetOrder(1))
	If GWH->(dbSeek(cChaveGW1))
		While !GWH->(Eof()) .And. cChaveGW1 == GWH->(GWH_FILIAL+GWH_CDTPDC+GWH_EMISDC+GWH_SERDC+GWH_NRDC)
			If GWF->(dbSeek(GWH->(GWH_FILIAL+GWH_NRCALC))) .And. GWF->GWF_SEQTRE == cSeqTre .And. GWF->GWF_ORIGEM == '4'
				aAdd(aCalcDel,{GWF->GWF_NRCALC,GWF->GWF_FILIAL})
			EndIf
			GWH->(dbSkip()) 
		EndDo
	EndIf
	For nX := 1 to Len(aCalcDel)
		GFEDelCalc(aCalcDel[nX][1],aCalcDel[nX][2],.T.)
	Next nX
	
	aComp := GFEXGrupTre(cChaveGW1,cSeq) 
	
	dbSelectArea("GWN")
	GWN->(dbSetOrder(1))
	If !Empty(GW1->GW1_NRROM) .And. GWN->(dbSeek(GW1->GW1_FILIAL + GW1->GW1_NRROM))
		dbSelectArea("GWF")
		GWF->(dbSetOrder(4))
		dbSelectArea("GWH")
		GWH->(dbSetOrder(1))
		// Pelo Romaneio
		While !GWF->(Eof()) .And. GWF->GWF_FILIAL + GWF->GWF_NRROM == GW1->GW1_FILIAL + GW1->GW1_NRROM
			If  GWF->GWF_ORIGEM == "4" ;
				.And. GWH->(dbSeek(GWF->GWF_FILIAL + GWF->GWF_NRCALC))
				// Verifica se é possível agrupar no mesmo cálculo do documento posicionado
				cChaveGWH := GWH->(GWH_FILIAL + GWH_CDTPDC + GWH_EMISDC + GWH_SERDC + GWH_NRDC)
				
				If GFEXAGRUPC(cChaveGWH,cChaveGW1,GFEXGrupTre(cChaveGWH,cSeq),aComp)
					lCalcCot:= .T.
					Exit
				EndIF
				
			EndIf
			GWF->(dbSkip())
		EndDo
	EndIf
	
	If lCalcCot
		oModel:SetOperation(MODEL_OPERATION_UPDATE)
	Else
		oModel:SetOperation(MODEL_OPERATION_INSERT)
	EndIf
	
	oModel:Activate()

	If !lCalcCot 
		oModel:GetModel("GFEA084_GWF"):LoadValue("GWF_OBS","Frete gerado através de simulação selecionada no Datasul."+CHR(13)+CHR(10)+;
									"Dados utilizados para cálculo:"+CHR(13)+CHR(10)+;
									"Tabela: " + AllTrim(aDados[7]) +CHR(13)+CHR(10)+;
									"Rota: " + AllTrim(aDados[10]) +CHR(13)+CHR(10)+;
									"Cl. Frete: " + If(AllTrim(aDados[8]) == "0","0",AllTrim(aDados[8])) +CHR(13)+CHR(10)+;
									"Dt. Vig.: " + AllTrim(aDados[9]) +CHR(13)+CHR(10)+;
									"Cód. Operação: " + AllTrim(aDados[11])+CHR(13)+CHR(10)+;
									"Tipo de Veículo: " + AllTrim(aDados[12]))
		oModel:GetModel("GFEA084_GWF"):LoadValue("GWF_ORIGEM","4")
		oModel:GetModel("GFEA084_GWF"):LoadValue("GWF_USUCRI","INTEGRACAO")
		
	EndIf
	If !Empty(oModelGWH:GetValue("GWH_NRDC",1))
		oModelGWH:AddLine(.T.)
	EndIf
	
	oModelGWH:LoadValue("GWH_FILIAL",PadR(aDados[1], aTam[1]))
	oModelGWH:LoadValue("GWH_CDTPDC",PadR(aDados[4], aTam[4]))
	oModelGWH:LoadValue("GWH_EMISDC",PadR(aDados[6], aTam[6]))
	oModelGWH:LoadValue("GWH_SERDC"	,PadR(aDados[2], aTam[2]))
	oModelGWH:LoadValue("GWH_NRDC"	,PadR(aDados[3], aTam[3]))
	oModelGWH:LoadValue("GWH_TRECHO",cSeq)
	oModelGWH:VldLineData()
	
	While (nCompoIni+nCompoTam-1) <= nDados .And. !Empty(aDados[nCompoIni])
		If !oModelGWI:SeekLine({{"GWI_CDCOMP", PadR(aDados[nCompoIni], aTam[14])}})
			If !Empty(oModelGWI:GetValue("GWI_CDCOMP",1))
				oModelGWI:AddLine(.T.)
			EndIf
			oModelGWI:LoadValue("GWI_CDCOMP",PadR(aDados[nCompoIni], aTam[14]))
			oModelGWI:LoadValue("GWI_BASICM","1")
			oModelGWI:LoadValue("GWI_BASPIS","1")
		EndIF
		oModelGWI:LoadValue("GWI_VLFRET",oModelGWI:GetValue("GWI_VLFRET") + Val(STRTRAN(aDados[nCompoIni+1],",",".")))
		nCompoIni+=nCompoTam
	EndDo
	
	If oModel:VldData()
		oModel:CommitData()
		dbSelectArea("GW1")
		GW1->(dbSetOrder(1))
		GW1->(dbSeek(cChaveGW1))
		RecLock("GW1",.F.)
			GW1->GW1_CALCAT := "0"
		MsUnlock("GW1")
	Else
		If Type("GFELogWSF") == "U"
			GFELogWSF := GFELog():New("Calculo_Combinado", "Cálculo Combinado - Importação Datasul", SuperGetMV('MV_GFEEDIL',,'1'))
		EndIf
		GFELogWSF:Add("Documento" + CRLF + Replicate("-", 20))
		
		GFELogWSF:Add("Filial..........: " + aDados[1])
		GFELogWSF:Add("Tipo de Docto...: " + aDados[4])
		GFELogWSF:Add("Emitente Docto..: " + aDados[6])
		GFELogWSF:Add("Série Docto.....: " + aDados[2])
		GFELogWSF:Add("Número Docto....: " + aDados[3])
		
		GFELogWSF:NewLine()
		GFELogWSF:Add("Mensagem de erro" + CRLF + Replicate("-", 20))
		GFELogWSF:Add("Campo.: " + oModel:GetErrorMessage()[4])
		GFELogWSF:Add("Erro..: " + oModel:GetErrorMessage()[6])
	EndIf
	If Type("GFELogWSF") != "U"
		GFELogWSF:EndLog()
	EndIf
	cFilAnt := cFilAtu
	oModel:DeActivate()
	
Return GWF->GWF_NRCALC

// Função responsável por 'excluir'(Seta como inativo) registros na tabela Grupo de emitente
Function GFEDelGU1(aDados)
	dbSelectArea('GU1')
	If dbSeek(xFilial('GU1')+PADR(Alltrim(aDados[1]) , TamSX3("GU1_CDGREM" )[1],''))
		RecLock('GU1',.F.)
			GU1->GU1_SIT	:= '2'
		MsUnlock()
	EndIf

Return

// Função responsável por 'excluir'(Seta como inativo) registros na tabela cidades
Function GFEDelGU7(aDados)
	Local cTab := 'GU7' // Armazena a tabela

	dbSelectArea(cTab)
	dbsetOrder(1)
	// Se encontrar registro, então Altera
	If dbSeek(xFilial(cTab)+ PADR(Alltrim(aDados[1]) , TamSX3("GU7_NRCID" )[1],'') )
		RecLock(cTab,.F.)
			GU7->GU7_SIT	:= '2'
		MsUnlock()
	EndIf

Return

// Função responsável por 'excluir'(Seta como inativo) registros na tabela unitizadores
Function GFEDelGUG(aDados)
	Local cTab := 'GUG' // Armazena a tabela

	dbSelectArea(cTab)
	If dbSeek(xFilial(cTab)+PADR(Alltrim(aDados[1]) , TamSX3("GUG_CDUNIT" )[1],''))
		RecLock(cTab,.F.)
			GUG->GUG_SIT	:= '2'
		MsUnlock()
	EndIf

Return

// Função responsável por 'excluir'(Seta como inativo) registros na tabela Contas Contábeis
Function GFEDelGUE(aDados)
	Local cTab := 'GUE' // Armazena a tabela

	dbSelectArea(cTab)
	If dbSeek(xFilial(cTab)+PADR(Alltrim(aDados[1]) , TamSX3("GUE_CTACTB" )[1],''))
		RecLock(cTab,.F.)
			GUE->GUE_SIT	:= '2'
		MsUnlock()
	EndIf

Return

// Função responsável por 'excluir'(Seta como inativo) registros na tabela Centro de Custo
Function GFEDelGUH(aDados)
	Local cTab := 'GUH' // Armazena a tabela

	dbSelectArea(cTab)
	If dbSeek(xFilial(cTab)+PADR(Alltrim(aDados[1]) , TamSX3("GUH_CCUSTO" )[1],''))
		RecLock(cTab,.F.)
			GUH->GUH_SIT    := '2'
		MsUnlock()
	EndIf

Return

// Função responsável por 'excluir'(Seta como inativo) registros na tabela Romaneios
Function GFEDelGWN(aDados)
	Local cTab		:= 'GWN' // Armazena a tabela
	Local oModel
	Local aErro	:= {}

	oModel:= FWLoadModel("GFEA050")
	oModel:SetOperation( 5 ) // Exclusão

	dbSelectArea(cTab)
	If dbSeek(	PADR(Alltrim(aDados[1]) , TamSX3("GWN_FILIAL" )[1],'') + ;
				PADR(Alltrim(aDados[2]) , TamSX3("GWN_NRROM" )[1],''))
		
		oModel:Activate()
		lRet:= oModel:VldData()
		If (lRet)
			oModel:CommitData()
		Else
			//  Estrutura do vetor aErro com erro é:
			//  [1] Id do formulário de origem
			//  [2] Id do campo de origem
			//  [3] Id do formulário de erro
			//  [4] Id do campo de erro
			//  [5] Id do erro
			//  [6] mensagem do erro
			//  [7] mensagem da solução
			//  [8] Valor atribuido
			//  [9] Valor anterior
			aErro := oModel:GetErrorMessage()
			
			conout("[" + Time() + "] [ERROR  ] [SEM AMBIENTE ] [WSGFE.GFEDelGWN] Erro na exclusão do registro. Motivo: " + aErro[6])
		EndIf	
	EndIf

	oModel:DeActivate()
	oModel:Destroy()

Return

// Função responsável por 'excluir'(Seta como inativo) registros na tabela Emitentes
Function GFEDelGU3(aDados)
	Local cTab := 'GU3' //Armazena a tabela

	dbSelectArea(cTab)
	If dbSeek(xFilial(cTab)+ PADR(Alltrim(aDados[1]) , TamSX3("GU3_CDEMIT" )[1],'') )
		RecLock(cTab,.F.)
			GU3->GU3_SIT	:= '2'
		MsUnlock()
	EndIf

Return

// Função responsável por excluir registros na tabela Contatos
Function GFEDelGU2(aDados)
	Local cTab := 'GU2' // Armazena a tabela

	dbSelectArea(cTab)
	If dbSeek(	xFilial(cTab) +;
				PADR(Alltrim(aDados[1]) , TamSX3("GU2_CDEMIT" )[1],'') + ;
				PADR(Alltrim(aDados[2]) , TamSX3("GU2_SEQ" )[1]   ,''))
		RecLock(cTab,.F.)
			dbDelete()
		MsUnlock()
	EndIf

Return

// Função responsável por cancelar os registros de notas fiscais de saída
Function GFEDelGW1(aDados)
	dbSelectArea("GW1")
	dbSetOrder(1)
	If dbSeek(	PADR(Alltrim(aDados[1]) , TamSX3("GW1_FILIAL" )[1],'') + ;
				PADR(Alltrim(aDados[2]) , TamSX3("GW1_CDTPDC" )[1],'') + ;
				PADR(Alltrim(aDados[3]) , TamSX3("GW1_EMISDC" )[1],'') + ;
				PADR(Alltrim(aDados[4]) , TamSX3("GW1_SERDC" )[1] ,'') + ;
				PADR(Alltrim(aDados[5]) , TamSX3("GW1_NRDC" )[1]  ,'') )

		If !Empty(GW1->GW1_NRROM)
			dbSelectArea("GWN")
			dbSetOrder(1)
			If (dbSeek(GW1->GW1_FILIAL + GW1->GW1_NRROM) .AND. GWN->GWN_SIT == '1')
			
				RecLock("GW1",.F.)
					GW1->GW1_SIT    := '7'
					GW1->GW1_DTCAN  := DATE()
					GW1->GW1_HRCAN  := TIME()
					GW1->GW1_USUCAN := "ERP"
				MsUnlock()
			
				RecLock("GWN", .F.)
					GWN->GWN_CALC   := "4" // Necessita Recalcular
					GWN->GWN_MTCALC := "Um Documento de Carga relacionado ao Romaneio foi cancelado."
					GWN->GWN_DTCALC := CToD("  /  /    ")
					GWN->GWN_HRCALC := ""
				GWN->( MsUnlock() )
			
				dbSelectArea("GWH")
				dbSetOrder(2)
				If dbSeek(GW1->GW1_FILIAL + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC)
					dbSelectArea("GWF")
					dbSetOrder(1)
					If dbSeek( GWH->GWH_FILIAL + GWH->GWH_NRCALC)
						GFEDelCalc(GWF->GWF_NRCALC)
					EndIf
				EndIf
			Else
				Return "Nao e possivel cancelar a nota fiscal pois a mesma esta vinculada a um Romaneio com situacao diferente de digitado no GFE(Gestao de Frete Embarcador)."
			EndIf
		Else
			dbSelectArea("GWH")
			dbSetOrder(2)
			If dbSeek(GW1->GW1_FILIAL + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC)
				dbSelectArea("GWF")
				dbSetOrder(1)
				If dbSeek( GWH->GWH_FILIAL + GWH->GWH_NRCALC) .And. GWF->GWF_TPCALC == "8"
					GFEDelCalc(GWF->GWF_NRCALC)
				EndIf
			EndIf
			
			RecLock("GW1",.F.)
				GW1->GW1_SIT    := '7'
				GW1->GW1_DTCAN  := DATE()
				GW1->GW1_HRCAN  := TIME()
				GW1->GW1_USUCAN := "ERP"
			GW1->( MsUnlock() )
		EndIf
	EndIf

Return "TRUE"

// Função responsável por excluir os registros de notas fiscais de entrada
Function GFEDelGW1Ent(aDados)
	Local lRetGWN		:= .F.
	Local cSeekGW1	:= ""
	Local cFilGW1
	Local cTipoGW1
	Local cEmisGW1
	Local cSerGW1
	Local cNumGW1
	Private cTexto1 	:= 'Reabertura automatica realizado pelo Modulo DATASUL'

	dbSelectArea("GW1")
	dbSetOrder(1)
	If dbSeek(	PADR(Alltrim(aDados[1]) , TamSX3("GW1_FILIAL" )[1],'') + ;
				PADR(Alltrim(aDados[2]) , TamSX3("GW1_CDTPDC" )[1],'') + ;
				PADR(Alltrim(aDados[3]) , TamSX3("GW1_EMISDC" )[1],'') + ;
				PADR(Alltrim(aDados[4]) , TamSX3("GW1_SERDC" )[1] ,'') + ;
				PADR(Alltrim(aDados[5]) , TamSX3("GW1_NRDC" )[1]  ,'') )

		dbSelectArea("GW4")
		dbSetOrder(2)
		If dbSeek(GW1->GW1_FILIAL+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC+GW1->GW1_CDTPDC)
			Return "Nao e possivel excluir a nota fiscal pois a mesma esta vinculada a um Documento de Frete no GFE(Gestao de Frete Embarcador)."
		EndIf
	
		//Validação
		If !Empty(GW1->GW1_NRROM)
			dbSelectArea("GWN")
			dbSetOrder(1)
			If dbSeek(GW1->GW1_FILIAL+GW1->GW1_NRROM)
				// Validar se o romaneio possui cálculos vinculados a contrato com autônomo
				dbSelectArea("GWF")
				GWF->( dbSetOrder(4) )
				GWF->( dbSeek(xFilial("GWF") + GWN->GWN_NRROM) )
				While !GWF->( Eof() ) .And. GWF->GWF_FILIAL == xFilial("GWF") .And. GWF->GWF_NRROM == GWN->GWN_NRROM

					If !Empty(GWF->GWF_NRCONT)
						Return "Romaneio possui calculos vinculados a contrato e nao pode ser reaberto"
					EndIF

					dbSelectArea("GWJ")
					GWJ->( dbSetOrder(1) )
					If GWJ->( dbSeek(GWF->GWF_FILPRE + GWF->GWF_NRPREF) ).And. GWJ->GWJ_SIT <> "4"
						Return "Romaneio vinculado a uma Pre-fatura ainda ativa"
					EndIf

					GWF->( dbSkip() )
				EndDo

				If GWN->GWN_SIT == '4'
					Return "Nao e possivel excluir a nota fiscal pois a mesma esta vinculada a um Romaneio com situacao de encerrado no GFE(Gestao de Frete Embarcador)."
				EndIf
	
				If GWN->GWN_SIT == '3'
					lRetGWN := GFEABTREA()
					If lRetGWN
						cFilGW1  := GW1->GW1_FILIAL
						cTipoGW1 := GW1->GW1_CDTPDC
						cEmisGW1 := GW1->GW1_EMISDC
						cSerGW1  := GW1->GW1_SERDC
						cNumGW1  := GW1->GW1_NRDC
						
						ProcRoman(GWN->GWN_FILIAL, GWN->GWN_NRROM)
					EndIf
				ElseIf GWN->GWN_SIT < '3'
					cFilGW1  := GW1->GW1_FILIAL
					cTipoGW1 := GW1->GW1_CDTPDC
					cEmisGW1 := GW1->GW1_EMISDC
					cSerGW1  := GW1->GW1_SERDC
					cNumGW1  := GW1->GW1_NRDC
					
					ProcRoman(GWN->GWN_FILIAL, GWN->GWN_NRROM)
				EndIf
			EndIf
		Else
			cFilGW1  := GW1->GW1_FILIAL
			cTipoGW1 := GW1->GW1_CDTPDC
			cEmisGW1 := GW1->GW1_EMISDC
			cSerGW1  := GW1->GW1_SERDC
			cNumGW1  := GW1->GW1_NRDC
		EndIf

		dbSelectArea("GW1")
		dbSetOrder(1)
		If dbSeek(cFilGW1+cTipoGW1+cEmisGW1+cSerGW1+cNumGW1)
			dbSelectArea("GWU")
			dbSetOrder(1)
			dbSeek( GW1->GW1_FILIAL + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC )
			While !Eof() .AND. GW1->GW1_FILIAL + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC == ;
					GWU->GWU_FILIAL + GWU->GWU_CDTPDC + GWU->GWU_EMISDC + GWU->GWU_SERDC + GWU->GWU_NRDC
				RecLock("GWU",.F.)
					dbDelete()
				MsUnlock()
				dbSkip()
			EndDo

			dbSelectArea("GW8")
			dbSetOrder(1)
			dbSeek( GW1->GW1_FILIAL + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC )
			While !Eof() .AND. GW1->GW1_FILIAL + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC == ;
					GW8->GW8_FILIAL + GW8->GW8_CDTPDC + GW8->GW8_EMISDC + GW8->GW8_SERDC + GW8->GW8_NRDC
				RecLock("GW8",.F.)
					dbDelete()
				MsUnlock()
				dbSkip()
			EndDo
	
			dbSelectArea("GWH")
			dbSetOrder(2)
			If dbSeek(GW1->GW1_FILIAL + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC)
				dbSelectArea("GWF")
				dbSetOrder(1)
				If dbSeek( GWH->GWH_FILIAL + GWH->GWH_NRCALC) .And. GWF->GWF_TPCALC == "8"
					GFEDelCalc(GWF->GWF_NRCALC)
				EndIf
			EndIf
	
			RecLock("GW1",.F.)
				dbDelete()
			MsUnlock()
		EndIf
	EndIf

Return "TRUE"

// Função responsável por realizar a exclusão a mudanção de situação do romaneio
Static Function ProcRoman(cFilRom, cNrRom)
	Local nContGW1 	:= 0
	Local cNumRom  	:= cNrRom
	Local cFilialRom 	:= cFilRom
	
	dbSelectArea("GWN")
	dbSetOrder(1)
	If dbSeek(cFilialRom+cNumRom)
		dbSelectArea("GW1")
		dbSetOrder(9)
		If dbSeek(GWN->GWN_FILIAL+GWN->GWN_NRROM)
			While !Eof() .And. GW1->GW1_FILIAL + GW1->GW1_NRROM == GWN->GWN_FILIAL + GWN->GWN_NRROM
				nContGW1 += 1
				GW1->(dbSkip())
			EndDo
		EndIf
	EndIf
	
	dbSelectArea("GWF")
	dbSetOrder(4)
	If dbSeek(GWN->GWN_FILIAL + GWN->GWN_NRROM)
		RecLock("GWF",.F.)
			dbDelete()
		MsUnlock()
	EndIf
	
	If nContGW1 > 1
		RecLock("GWN",.F.)
			GWN->GWN_CALC := "4"
		MsUnlock()
	Else
		RecLock("GWN",.F.)
			dbDelete()
		MsUnlock()
	EndIf

Return Nil

// Realiza o retorno do tipo de Item
Static Function BuscaTpIt(cChave,cFil)
	Local cCDTI1

	dbSelectArea("GUK")
	dbSetorder(1)
	If dbSeek( xFilial("GUK") + cChave ) .AND. !Empty(GUK->GUK_TPITEM)
		cCDTI1 := GUK->GUK_TPITEM
	EndIf

Return cCDTI1

// Realiza o retorno da classificação de frete
Static Function BuscaClasFrete(cChave,cFil)
	Local cCDCF := BuscaParam("MV_CDCLFR",cFil,"")

	dbSelectArea("GUK")
	dbSetorder(1)
	If dbSeek( xFilial("GUK") + cChave ) .AND. !Empty(GUK->GUK_CDCLFR)
		cCDCF := GUK->GUK_CDCLFR
	EndIf

Return cCDCF

// Função responsável por contar o numero de registro de uma tabela que sejam de origem ERP e ativos caso a tabela possua essas opções
Function GFEX101CON(cTabela)
	Local cCont, cQuery, cTmp

	cQuery := ""
	cQuery += "SELECT COUNT(*) QTD FROM " + RetSQLName( cTabela ) + " TAB "
	cQuery += "WHERE TAB.D_E_L_E_T_ = ' ' "

	If cTabela $ "GU1/GU7/GUG/GUE/GUH/GWN/GU3/GU2/GW1"
		cQuery += "AND TAB."+cTabela+"_SIT = '1' "
	EndIf
	If cTabela $ "GW1/GU1"
		cQuery += "AND TAB."+cTabela+"_ORIGEM = '2' "
	EndIf

	cQuery := ChangeQuery(cQuery)
	cTmp := GetNextAlias()
	dbUseArea( .T., 'TOPCONN', TcGenQry(,,cQuery), cTmp, .T., .T. )

	cCont :=  (cTmp)->QTD

	(cTmp)->(dbCloseArea())

Return cCont

// Função responsável por realizar o envio das integrações para o Datasul (CD0433)
Function GFEWSGETDATA(cTabela,cCodInt,cFil)
	Local  cQuery, cTmp, cString, nTemp := 0
	Local nValorGWJ 		:= 0
	Local cValorFret
	Local cValorPed
	Local cDtDip
	Local cDtSit
	Local nValorFrete
	Local nCriRat 		:= GetNewPar("MV_CRIRAT", "1")
	Local nValorIcmsCred := 0
	Local cAdcINEM 		:= SuperGetMV('MV_ADINEM',,'2')
	Local nValorDoc
	Local cNrPF 			:= ""
	Local cCdEmitDoc 		:= ""
	Local cAliasGW8
	Local nBASEICMS 		:= 0
	Local cVLICMS			:= " "
	Local nBASEPIS		:= 0
	Local cVLPIS			:= " "
	Local nBASECOF		:= 0
	Local nValProd		:= 0
	Local cVLCOFI			:= " "
	Local cBASEICM 		:= " "
	Local cBASEPIS		:= " "
	Local cBASECOF 		:= " "
	Local nTOTICM 		:= 0
	Local nTOTPIS 		:= 0
	Local nTOTCOF 		:= 0
	Local nValPis 		:= 0
	Local nValCof 		:= 0
	Local cTOTICM 		:= " "
	Local cTOTPIS 		:= " "
	Local cTOTCOF 		:= " "
	Local cGW8_SEQ 		:= " "
	Local cGW8_SERDC 		:= " "
	Local cGW8_NRDC 		:= " "
	Local cGW8_EMISDC		:= " "
	Local cGW8_INFO1		:= " "
	Local nItens 			:= 0
	Local nItens1 		:= 0
	Local nContDoc		:= 0
	Local nContDoc1 		:= 0

	cQuery := QueryBase(cTabela,cFil)

	Do Case // Situação Pendente ou Pendente Desatualização
		Case cTabela == "GWJ" .AND. cCodInt == '2'
			// Pré-Fatura e Cod integração seja Financeiro
			cQuery += " AND (TAB.GWJ_SITFIN = '2' OR TAB.GWJ_SITFIN = '5') "
		Case cTabela == "GW6"  .AND. cCodInt == '2'
			 // Fatura e Cod integração seja Financeiro
			cQuery += " AND (TAB.GW6_SITFIN = '2' OR TAB.GW6_SITFIN = '5') "
		Case cTabela == "GW3" .AND. cCodInt == '1'
			// Doc Frete e Cod integração seja Fiscal
			cQuery += " AND (TAB.GW3_SITFIS = '2' OR TAB.GW3_SITFIS = '5') "
		Case cTabela == "GW3" .AND. cCodInt == '3'
			// Doc Frete e Cod integração seja Recebimento
			cQuery += " AND (TAB.GW3_SITREC = '2' OR TAB.GW3_SITREC = '5') "
		Case cTabela == "GW2" .AND. cCodInt == '2'
			// Contratos e Cod integração seja Financeiro
			cQuery += " AND (TAB.GW2_SITFIN = '2' OR TAB.GW2_SITFIN = '5') "
		Case cTabela == "GW2" .AND. cCodInt == '3'
			// Contratos e Cod integração seja Recebimento
			cQuery += " AND (TAB.GW2_SITREC = '2' OR TAB.GW2_SITREC = '5') "
		Case cTabela == "GW2" .AND. cCodInt == '4'
			// Contratos e Cod integração seja RH
			cQuery += " AND (TAB.GW2_SITRH = '2' OR TAB.GW2_SITRH = '5') "
		Case cTabela == "GW1" .AND. cCodInt == '5' .AND. GfeVerCmpo({"GW1_SITFT"})
			// Integração com o Faturamento
			cQuery += " AND (TAB.GW1_SITFT = '2' OR TAB.GW1_SITFT = '5') "
	EndCase

	cQuery += " ) "

	cQuery := ChangeQuery(cQuery)
	cTmp   := GetNextAlias()
	dbUseArea( .T., 'TOPCONN', TcGenQry(,,cQuery), cTmp, .T., .F. )

	If (cTmp)->(Eof())
		// Provisão de frete, caso não tenha pré-faturas para integrar, procurar por Lotes de provisão
		If cTabela == "GWJ" .AND. cCodInt == '2' .And. TemTabProv()
			(cTmp)->(dbCloseArea())
			
			cTabela := "GXE"
			
			cQuery := QueryBase(cTabela,cFil)
			cQuery += " AND (TAB.GXE_SIT = '2' OR TAB.GXE_SIT = '5')  ) "
			
			cQuery := ChangeQuery(cQuery)
			cTmp   := GetNextAlias()
			dbUseArea( .T., 'TOPCONN', TcGenQry(,,cQuery), cTmp, .T., .F. )
		
			If (cTmp)->(Eof())
				(cTmp)->(dbCloseArea())
				Return "#NRD#" // Nenhum registro disponivel
			EndIf
		Else
			(cTmp)->(dbCloseArea())
			Return "#NRD#" // Nenhum registro disponivel
		EndIf
	EndIf

	Do Case
		// Documento de Carga
		Case cTabela == "GW1"
			cString := "#GW1|"
			cString += (cTmp)->GW1_FILIAL + "|"
			cString += (cTmp)->GW1_CDTPDC + "|"
			cString += (cTmp)->GW1_EMISDC + "|"
			cString += (cTmp)->GW1_SERDC  + "|"
			cString += (cTmp)->GW1_NRDC   + "|"
			cString += (cTmp)->GW1_DTEMIS + "|"
			cString += (cTmp)->GW1_SITFT  + "|"
			cString += (cTmp)->GW1_DTSAI
		// Fatura de Frete
		Case cTabela == "GW6"
			nTemp := 0
	
			dbSelectArea("GW3")
			dbSetOrder()
			dbSeek(xFilial("GW3") + (cTmp)->GW6_FILIAL + (cTmp)->GW6_EMIFAT + (cTmp)->GW6_SERFAT + (cTmp)->GW6_NRFAT + (cTmp)->GW6_DTEMIS)
			While !Eof() .And. xFilial("GW3") + (cTmp)->GW6_FILIAL + (cTmp)->GW6_EMIFAT + (cTmp)->GW6_SERFAT + (cTmp)->GW6_NRFAT + (cTmp)->GW6_DTEMIS == ;
					GW3->GW3_FILIAL+GW3->GW3_FILFAT+GW3->GW3_EMIFAT+GW3->GW3_SERFAT+GW3->GW3_NRFAT+DTOS(GW3->GW3_DTEMFA)
	
				If GW3->GW3_TPDF == '3' .And. GW3->GW3_TPIMP == '2'
					nTemp += GW3->GW3_VLIMP
				EndIf
	
				GW3->(DbSkip())
			EndDo
	
			cString := "#GW6|"
			cString += (cTmp)->GW6_FILIAL 			+ "|"
			cString += (cTmp)->GW6_EMIFAT 			+ "|"
			cString += (cTmp)->GW6_SERFAT 			+ "|"
			cString += (cTmp)->GW6_NRFAT  			+ "|"
			cString += (cTmp)->GW6_DTEMIS 			+ "|"
			cString += (cTmp)->GW6_DTVENC 			+ "|"
			cString += STR((cTmp)->GW6_VLFATU) 		+ "|"
			cString += STR((cTmp)->GW6_VLICRE) 		+ "|"
			cString += STR((cTmp)->GW6_VLISRE) 		+ "|"
			cString += (cTmp)->GW6_SITFIN 			+ "|"
			cString += (cTmp)->GW6_DTFIN   			+ "|"
			cString += BuscaParam("MV_MATREX",(cTmp)->GW6_FILIAL,"")    + "|"
			cString += IIF( (cTmp)->GW6_ORIGEM=="3" ,BuscaParam("MV_DSESCT",(cTmp)->GW6_FILIAL,""), GETNEWPAR("MV_DSESPF","") )   + "|"
			cString += BuscaParam("MV_DSICCD",(cTmp)->GW6_FILIAL,"")  	+ "|"
			cString += BuscaParam("MV_DSICCL",(cTmp)->GW6_FILIAL,"")	+ "|"
			cString += BuscaParam("MV_DSISCD",(cTmp)->GW6_FILIAL,"")	+ "|"
			cString += BuscaParam("MV_DSISCL",(cTmp)->GW6_FILIAL,"")+ "|"
			cString += STR((cTmp)->GW6_VLDESC)
	
			dbSelectArea("GWJ")
			dbSetorder(7)
			dbSeek( (cTmp)->GW6_FILIAL + (cTmp)->GW6_EMIFAT + (cTmp)->GW6_SERFAT + (cTmp)->GW6_NRFAT  + (cTmp)->GW6_DTEMIS )
			While !Eof() .AND. (cTmp)->GW6_FILIAL + (cTmp)->GW6_EMIFAT + (cTmp)->GW6_SERFAT + (cTmp)->GW6_NRFAT  + (cTmp)->GW6_DTEMIS == ;
									GWJ->GWJ_FILFAT + GWJ->GWJ_EMIFAT + GWJ->GWJ_SERFAT + GWJ->GWJ_NRFAT + DTOS(GWJ->GWJ_DTEMFA)
	
				// Busca o valor da pré-fatura
				nValorGWJ := 0
				dbSelectArea("GWF")
				dbSetOrder(3)
				dbSeek(GWJ->GWJ_FILFAT + GWJ->GWJ_NRPF)
				While !GWF->( Eof() ) .AND. GWF->GWF_FILPRE == GWJ->GWJ_FILFAT .AND. GWF->GWF_NRPREF == GWJ->GWJ_NRPF
					nValorGWJ += VLTOTFRET()
					GWF->(dbSkip())
				EndDo
						
				If SuperGetMv("MV_NRPF", .F., "1") == "2"
					cNrPF := GWJ->GWJ_FILIAL + GWJ->GWJ_NRPF
				Else
					cNrPF := GWJ->GWJ_NRPF
				EndIf
						
				cString += "#GWJ|"+GWJ->GWJ_FILIAL+"|"+BuscaParam("MV_DSEPRO",(cTmp)->GW6_FILIAL,"") + "|" + cNrPF + "|" + AllTrim(STR(nValorGWJ))
				cNrPF := ""
				GWJ->(dbSkip())
			EndDo
	
			dbSelectArea("GW7")
			dbSetOrder(1)
			dbSeek((cTmp)->GW6_FILIAL  + (cTmp)->GW6_EMIFAT + (cTmp)->GW6_SERFAT + (cTmp)->GW6_NRFAT  + (cTmp)->GW6_DTEMIS )
			While !Eof() .AND. (cTmp)->GW6_EMIFAT + (cTmp)->GW6_SERFAT + (cTmp)->GW6_NRFAT  + (cTmp)->GW6_DTEMIS == ;
					GW7->GW7_EMIFAT + GW7->GW7_SERFAT + GW7->GW7_NRFAT + DTOS(GW7->GW7_DTEMIS)
	
				If GW7->GW7_LANCTO == '1'
					cString += "#GW7|"+GW7->GW7_CCUSTO+"|"+GW7->GW7_CTACTB+"|"+GW7->GW7_UNINEG+"|"+STR(GW7->GW7_VLMOV)
				EndIf
	
				GW7->(dbSkip())
			EndDo
		// Pré-fatura com Financeiro
		Case cTabela == "GWJ" .AND. cCodInt == "2"
			// Busca o valor do parâmetro para verificar se será contabilizado pelo valor bruto ou pelo valor líquido.
			// "1=Despesa Total","2=Despesa menos Impostos Recuperáveis","3=Despesa menos Impostos","4=Despesa e Impostos Recuperáveis"
			cParamCont := SuperGetMv("MV_PROVCON",.F., "1")
				
			dbSelectArea("GWJ")
			dbSetOrder(1)
			If dbSeek((cTmp)->GWJ_FILIAL + (cTmp)->GWJ_NRPF )
				nTemp := GFEA055VL()
			Else
				nTemp := 0
			EndIf
				
			If SuperGetMv("MV_NRPF", .F., "1") == "2"
				cNrPF := (cTmp)->GWJ_FILIAL + (cTmp)->GWJ_NRPF
			Else
				cNrPF := (cTmp)->GWJ_NRPF
			EndIf
	
			cString :=  "#GWJ|"
			cString +=  (cTmp)->GWJ_FILIAL        	+ "|"
			cString +=  (cTmp)->GWJ_CDTRP         	+ "|"
			cString +=  cNrPF 	         		   	+ "|"
			cString +=  (cTmp)->GWJ_DTIMPL  		+ "|"
			cString +=  (cTmp)->GWJ_DTVCTO  		+ "|"
			cString +=  cValToChar(GFEValPF(Alltrim((cTmp)->GWJ_FILIAL), Alltrim((cTmp)->GWJ_NRPF))) + "|"
			cString +=  (cTmp)->GWJ_DTFIN	   		+ "|"
			cString +=  (cTmp)->GWJ_SITFIN       	+ "|"
			cString +=  BuscaParam("MV_DSEPRO",(cTmp)->GWJ_FILIAL ,"") + "|"
			cString +=  BuscaParam("MV_MATREX",(cTmp)->GWJ_FILIAL ,"")
				
			cNrPF := ""
				
			dbSelectArea("GWK")
			dbSetOrder(1)
			dbSeek( (cTmp)->GWJ_FILIAL + (cTmp)->GWJ_NRPF )
				
			While !Eof() .AND. (cTmp)->GWJ_FILIAL + (cTmp)->GWJ_NRPF == GWK->GWK_FILIAL + GWK->GWK_NRPF
				If GWK->GWK_LANCTO == '1'
					cString += "#GWK|"+GWK->GWK_CCUSTO+"|"+GWK->GWK_CTACTB+"|"+GWK->GWK_UNINEG+"|"+STR(GWK->GWK_VLMOV)
				EndIf
					
				GWK->(dbSkip())
			EndDo		
		// Lote de Provisão
		Case cTabela == "GXE" .AND. cCodInt == "2"
			// Devido a uma validação no DATASUL, a data de transação não pode ser menor que a data de emissão 
			cDtDip := DTOS(GFEA096DIP((cTmp)->GXE_PERIOD))
			If (cTmp)->GXE_DTSIT < cDtDip
				cDtSit := (cTmp)->GXE_DTSIT
			Else
				cDtSit := cDtDip
			EndIf
	    	
	    	// Quando for estorno, cDtDip é usado no lugar de cDtSit.
	    	// A data do estorno deve ser o último dia do mês seguinte ao período do lote e menor que a DDATABASE
	   		cDtDip := DTOS(GFEA096DIP((cTmp)->GXE_PERIOD,1))
	    	
			If DTOS(DDATABASE) < cDtDip
				cDtDip := DTOS(DDATABASE)
			EndIf
		    	
			cString := "#GWJ|"
			cString += (cTmp)->GXE_FILIAL 									+ "|"
			cString += (cTmp)->GXE_CDEMIT 									+ "|"
			cString += (cTmp)->GXE_CODLOT 									+ "|"
			cString += cDtSit								  				+ "|" //Ultimo dia do período,Data de Emissão
			cString += DTOS(GFEA096DIP((cTmp)->GXE_PERIOD,1))				+ "|" //Ultimo dia do período do próximo mes,Data de Vencimento
			cString += STR(GFEA096VL((cTmp)->GXE_FILIAL,(cTmp)->GXE_CODLOT))+ "|"
			cString += If ((cTmp)->GXE_SIT == '5',cDtDip,cDtSit)			+ "|" //Data de Transação
			cString += (cTmp)->GXE_SIT	 									+ "|"
			cString +=  BuscaParam("MV_DSEPRO",(cTmp)->GXE_FILIAL ,"")  	+ "|"
			cString +=  BuscaParam("MV_MATREX",(cTmp)->GXE_FILIAL ,"")
				
			dbSelectArea("GXF")
			GXF->(dbSetOrder(1))
			GXF->(dbSeek((cTmp)->GXE_FILIAL + (cTmp)->GXE_CODLOT ))
			While !GXF->(Eof()) .And. GXF->GXF_FILIAL == (cTmp)->GXE_FILIAL .And. GXF->GXF_CODLOT == (cTmp)->GXE_CODLOT
				cString += "#GWK|"+GXF->GXF_CCUSTO+"|"+GXF->GXF_CONTA+"|"+GXF->GXF_UNINEG+"|"+STR(GXF->GXF_VALOR)
				GXF->(dbSkip())
			EndDo
		// Documento de frete integrando com o Fiscal
		Case cTabela == "GW3" .AND. cCodInt == "1"
			cString := "#GW3|"
			cString += (cTmp)->GW3_FILIAL        + "|"
			cString += (cTmp)->GW3_CDESP         + "|"
			cString += (cTmp)->GW3_EMISDF        + "|"
			cString += (cTmp)->GW3_SERDF         + "|"
			cString += (cTmp)->GW3_NRDF          + "|"
			cString += (cTmp)->GW3_DTEMIS  		 + "|"
			cString += (cTmp)->GW3_DTFIS    		 + "|" //Alteração de GW3_DTENT para GW3_DTFIS
			cString += (cTmp)->GW3_CFOP          + "|"
			cString += (cTmp)->GW3_CTE           + "|"
			cString += (cTmp)->GW3_NATFRE        + "|"
			cString += GetNewPar('MV_DSOFIT','',(cTmp)->GW3_FILIAL) + "|"
			cString += POSICIONE("GVT",1,XFILIAL("GVT")+(cTmp)->GW3_CDESP,"GVT_TPIMP")          + "|"
			cString += (cTmp)->GW3_TRBIMP        + "|"
			cString += STR((cTmp)->GW3_VLDF  )   + "|"
			cString += STR((cTmp)->GW3_BASIMP)   + "|"
			cString += STR((cTmp)->GW3_PCIMP )   + "|"
			cString += STR((cTmp)->GW3_VLIMP )   + "|"
			cString += STR((cTmp)->GW3_PEDAG)    + "|"
			cString += (cTmp)->GW3_PDGFRT        + "|"
			cString += (cTmp)->GW3_ICMPDG        + "|"
			cString += (cTmp)->GW3_CRDPC         + "|"
			cString += STR((cTmp)->GW3_BASPIS)   + "|"
			cString += STR(GetNewPar('MV_PCPIS',0)) + "|"
			cString += STR((cTmp)->GW3_VLPIS )   + "|"
			cString += STR((cTmp)->GW3_BASCOF)   + "|"
			cString += STR(GetNewPar('MV_PCCOFI',0))   + "|"
			cString += STR((cTmp)->GW3_VLCOF )   + "|"
			cString += (cTmp)->GW3_SITFIS + "|"
			cString += (cTmp)->GW3_CRDICM + "|"
			cString += STR((cTmp)->GW3_IMPRET) + "|"
			cString += (cTmp)->GW3_TPCTE + "|"
			cString += (cTmp)->GW3_NATFRE + "|"
			
			dbSelectArea("GW4")
			GW4->( dbSetOrder(1) )
			GW4->( dbSeek((cTmp)->GW3_FILIAL + (cTmp)->GW3_EMISDF + (cTmp)->GW3_CDESP + (cTmp)->GW3_SERDF + (cTmp)->GW3_NRDF) )
				
			dbSelectArea("GV5")
			GV5->( dbSetOrder(1) )
			If GV5->( dbSeek(xFilial("GV5") + GW4->GW4_TPDC) ) .And. GV5->GV5_SENTID == "2"
				cCdEmitDoc := (cTmp)->GW3_CDDEST
				cString += "0|"
			Else
				cCdEmitDoc := (cTmp)->GW3_CDREM
				cString += "1|"
			EndIf
			   
			dbSelectArea("GWM")
			dbSetOrder(1)
			If dbSeek(xFilial("GWM") + "2" + (cTmp)->GW3_CDESP + (cTmp)->GW3_EMISDF + (cTmp)->GW3_SERDF + (cTmp)->GW3_NRDF + (cTmp)->GW3_DTEMIS)
				While !EoF() .And. GWM->GWM_FILIAL+GWM->GWM_TPDOC+GWM->GWM_CDESP+GWM->GWM_CDTRP+GWM->GWM_SERDOC+GWM->GWM_NRDOC+DTOS(GWM->GWM_DTEMIS) == ;
						xFilial("GWM")+"2"+(cTmp)->GW3_CDESP+(cTmp)->GW3_EMISDF+(cTmp)->GW3_SERDF+(cTmp)->GW3_NRDF+(cTmp)->GW3_DTEMIS
					Do Case
					Case nCriRat == "1"
						nValorIcmsCred := nValorIcmsCred + GWM->GWM_VLICMS
					Case nCriRat == "2"
						nValorIcmsCred := nValorIcmsCred + GWM->GWM_VLICM1
					Case nCriRat == "3"
						nValorIcmsCred := nValorIcmsCred + GWM->GWM_VLICM3
					Case nCriRat == "4"
						nValorIcmsCred := nValorIcmsCred + GWM->GWM_VLICM2
					Otherwise
						nValorIcmsCred := nValorIcmsCred + 0
					EndCase
					GWM->(dbSkip())
				EndDo
			EndIf
			cString += STR(nValorIcmsCred) + "|"
			
			dbSelectArea("GU3")
			dbSetOrder(1)
			If dbSeek(xFilial("GU3") + cCdEmitDoc)
				dbSelectArea("GU7")
				dbSetOrder(1)
				If dbSeek(xFilial("GU7") + (GU3->GU3_NRCID))
					cString += GU7->GU7_CDUF
				Else
					cString += ""
				EndIf
			Else
				cString += ""
			EndIf
		// Documento de frete integrando com o Recebimento
		Case cTabela == "GW3" .AND. cCodInt == "3"
			cString := "#GW3|"
			cString += (cTmp)->GW3_FILIAL			+ "|"
			cString += (cTmp)->GW3_CDESP			+ "|"
			cString += (cTmp)->GW3_EMISDF			+ "|"
			cString += (cTmp)->GW3_SERDF			+ "|"
			cString += (cTmp)->GW3_NRDF		   		+ "|"
			cString += (cTmp)->GW3_DTEMIS  			+ "|"
			cString += (cTmp)->GW3_CFOP		  		+ "|"
			cString += POSICIONE("GVT",1,XFILIAL("GVT")+(cTmp)->GW3_CDESP,"GVT_TPIMP") 			+ "|"
			cString += (cTmp)->GW3_TRBIMP			+ "|"
			cString += STR((cTmp)->GW3_VLDF	)  		+ "|"
			cString += STR((cTmp)->GW3_BASIMP	)	+ "|"
			cString += STR((cTmp)->GW3_PCIMP	)	+ "|"
			cString += STR((cTmp)->GW3_VLIMP	)	+ "|"
			cString += STR((cTmp)->GW3_BASPIS	)	+ "|"
			cString += STR((cTmp)->GW3_VLPIS	)	+ "|"
			cString += STR((cTmp)->GW3_BASCOF	)	+ "|"
			cString += STR((cTmp)->GW3_VLCOF	)	+ "|"
			cString += (cTmp)->GW3_SITREC			+ "|"
			cString += (cTmp)->GW3_DTREC			+ "|"
			cString += (cTmp)->GW3_CTE		    	+ "|"
			cString += (cTmp)->GW3_TPCTE			+ "|"
			cString += (cTmp)->GW3_NATFRE			+ "|"			
			
			dbSelectArea("GU3")
			dbSetOrder(1)
			If dbSeek(xFilial("GU3") + (cTmp)->GW3_CDREM)
				dbSelectArea("GU7")
				dbSetOrder(1)
				If dbSeek(xFilial("GU7") + (GU3->GU3_NRCID))
					cString += GU7->GU7_CDUF + "|"
				Else
					cString += "|"
				EndIf
			Else
				cString += "|"
			EndIf
			cString += (cTmp)->GW3_USUIMP
			
			nItens 	:=	0
			nItens1 	:=	0
			nContDoc 	:=	0
			nContDoc1 	:=	0
						
			dbSelectArea("GWM")
			dbSetOrder(1)
			If dbSeek(xFilial("GWM") + "2" + (cTmp)->GW3_CDESP + (cTmp)->GW3_EMISDF + (cTmp)->GW3_SERDF + (cTmp)->GW3_NRDF + (cTmp)->GW3_DTEMIS)
				While GWM->(!EoF()) 										;
						.And. GWM->GWM_FILIAL       == xFilial("GWM") 	;
						.And. GWM->GWM_TPDOC        == "2" 				;
						.And. GWM->GWM_CDESP        == (cTmp)->GW3_CDESP ;
						.And. GWM->GWM_CDTRP        == (cTmp)->GW3_EMISDF;
						.And. GWM->GWM_SERDOC       == (cTmp)->GW3_SERDF ;
						.And. GWM->GWM_NRDOC        == (cTmp)->GW3_NRDF 	;
						.And. DTOS(GWM->GWM_DTEMIS) == (cTmp)->GW3_DTEMIS
	
					nItens := nItens + 1
	
					GWM->(dbSkip())
				EndDo
			EndIf
			
			dbSelectArea("GW4")
			dbSetOrder(1)
			If dbSeek((cTmp)->GW3_FILIAL + (cTmp)->GW3_EMISDF + (cTmp)->GW3_CDESP + (cTmp)->GW3_SERDF + (cTmp)->GW3_NRDF +(cTmp)->GW3_DTEMIS )
				While GW4->(!Eof()) ;
						.AND. (cTmp)->GW3_FILIAL == GW4->GW4_FILIAL ;
						.And. (cTmp)->GW3_EMISDF == GW4->GW4_EMISDF ;
						.And. (cTmp)->GW3_CDESP  == GW4->GW4_CDESP ;
						.And. (cTmp)->GW3_SERDF  == GW4->GW4_SERDF ;
						.And. (cTmp)->GW3_NRDF   == GW4->GW4_NRDF ;
						.And. (cTmp)->GW3_DTEMIS == DTOS(GW4->GW4_DTEMIS)
	
					nContDoc := nContDoc + 1
	
					GW4->(dbSkip())
				EndDo
			EndIf
			
			dbSeek((cTmp)->GW3_FILIAL + (cTmp)->GW3_EMISDF + (cTmp)->GW3_CDESP + (cTmp)->GW3_SERDF + (cTmp)->GW3_NRDF +(cTmp)->GW3_DTEMIS )
			While GW4->(!Eof()) .AND. (cTmp)->GW3_FILIAL + (cTmp)->GW3_EMISDF + (cTmp)->GW3_CDESP + (cTmp)->GW3_SERDF + (cTmp)->GW3_NRDF + (cTmp)->GW3_DTEMIS == GW4->GW4_FILIAL+GW4->GW4_EMISDF+GW4->GW4_CDESP+GW4->GW4_SERDF+GW4->GW4_NRDF+DTOS(GW4->GW4_DTEMIS)
				nContDoc1 := nContDoc1 + 1
				cAliasGW8 := GetNextAlias()
				
				cQuery := "SELECT * FROM " + RetSQLName("GW8") + " GW8 WHERE"
				cQuery += " GW8.GW8_FILIAL = '"+ GW4->GW4_FILIAL +	"' AND "
				cQuery += " GW8.GW8_CDTPDC = '"+ GW4->GW4_TPDC +		"' AND "
				cQuery += " GW8.GW8_EMISDC = '"+ GW4->GW4_EMISDC +	"' AND "
				cQuery += " GW8.GW8_SERDC  = '"+ GW4->GW4_SERDC +	"' AND "
				cQuery += " GW8.GW8_NRDC   = '"+ GW4->GW4_NRDC +		"' AND "
				cQuery += " GW8.D_E_L_E_T_ <> '*'"

				If nCriRat == "1" //Peso
					cQuery += " ORDER BY GW8.GW8_PESOR	"
				ElseIf nCriRat == "2" //Valor
					cQuery += " ORDER BY GW8.GW8_VALOR "
				ElseIf nCriRat == "3" //Volume
					cQuery += " ORDER BY GW8.GW8_VOLUME"
				ElseIf nCriRat == "4" //Qtde
					cQuery += " ORDER BY GW8.GW8_QTDE	"
				EndIf
				
				cQuery := ChangeQuery(cQuery)
				dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasGW8, .F., .T.)
				
				(cAliasGW8)->( dbGoTop() )

				While !(cAliasGW8)->( Eof() ) 							.AND. 	;
						(cAliasGW8)->GW8_FILIAL == GW4->GW4_FILIAL		.AND.	;
						(cAliasGW8)->GW8_CDTPDC == GW4->GW4_TPDC		.AND.	;
						(cAliasGW8)->GW8_EMISDC == GW4->GW4_EMISDC		.AND.	;
						(cAliasGW8)->GW8_SERDC  == GW4->GW4_SERDC 		.AND.	;
						(cAliasGW8)->GW8_NRDC   == GW4->GW4_NRDC
					nValProd := 0
					nItens1 := nItens1 + 1
					aValor 	:= BscVlFret((cAliasGW8)->GW8_FILIAL, '2' /*Valor fixo, pra doccumento de frete*/, (cTmp)->GW3_CDESP, (cTmp)->GW3_EMISDF, (cTmp)->GW3_SERDF, (cTmp)->GW3_NRDF, (cTmp)->GW3_DTEMIS, (cAliasGW8)->GW8_CDTPDC, (cAliasGW8)->GW8_EMISDC, (cAliasGW8)->GW8_SERDC, (cAliasGW8)->GW8_NRDC, (cAliasGW8)->GW8_SEQ )
						
					nBASEICMS		:= GFETratDec(aValor[4] / ((cTmp)->GW3_PCIMP / 100))
					cVLICMS		:= Replace(AllTrim(Str(aValor[4])),".",",")
					nBASEPIS		:= GFETratDec(aValor[2] / (GetNewPar('MV_PCPIS' , 0) / 100))
					cVLPIS			:= Replace(AllTrim(Str(aValor[2])),".",",")
					nBASECOF		:= GFETratDec(aValor[3] / (GetNewPar('MV_PCCOFI', 0) / 100))
					cVLCOFI		:= Replace(AllTrim(Str(aValor[3])),".",",")
					cGW8_SEQ		:= (cAliasGW8)->GW8_SEQ
					cGW8_SERDC		:= (cAliasGW8)->GW8_SERDC
					cGW8_NRDC		:= (cAliasGW8)->GW8_NRDC
					cGW8_EMISDC	:= (cAliasGW8)->GW8_EMISDC
					cGW8_INFO1		:= (cAliasGW8)->GW8_INFO1
	
					If nCriRat == "1" //Peso
						nValProd += (cAliasGW8)->GW8_PESOR
					ElseIf nCriRat == "2" //Valor
						nValProd += (cAliasGW8)->GW8_VALOR
					ElseIf nCriRat == "3" //Volume
						nValProd += (cAliasGW8)->GW8_VOLUME
					ElseIf nCriRat == "4" //Qtde
						nValProd += (cAliasGW8)->GW8_QTDE
					EndIf
										
					cValorPed 	:= BscVlPed((cAliasGW8)->GW8_FILIAL, '2' /*Valor fixo, pra doccumento de frete*/, (cTmp)->GW3_CDESP, (cTmp)->GW3_EMISDF, (cTmp)->GW3_SERDF, (cTmp)->GW3_NRDF, (cTmp)->GW3_DTEMIS, GW8->GW8_CDTPDC, GW8->GW8_EMISDC, GW8->GW8_SERDC, GW8->GW8_NRDC, GW8->GW8_SEQ )
											     
					(cAliasGW8)->( dbSkip() )
					
					//Arredondamento Base e valor ICMS/Pis/Cofins
					IF (cAliasGW8)->(Eof()) .and. nValProd != 0 .and. nItens == nItens1
						cBASEICM := alltrim((Replace(str((cTmp)->GW3_BASIMP - nTOTICM), ".", ",")))
						cBASEPIS := alltrim((Replace(str((cTmp)->GW3_BASPIS - nTOTPIS), ".", ",")))
						cBASECOF := alltrim((Replace(str((cTmp)->GW3_BASCOF - nTOTCOF), ".", ",")))
		
						nValPis += aValor[2]
						nValCof += aValor[3]
	
						IF nValPis <> (cTmp)->GW3_VLPIS
							cVLPIS := alltrim((Replace(str(aValor[2] - nValPis), ".", ",")))
						Endif
							
						IF nValCof <> (cTmp)->GW3_VLCOF
							cVLCofI := alltrim((Replace(str(aValor[3] - nValCof), ".", ",")))
						Endif
	
						cString  += "#GW8|" + cGW8_SEQ	+ "|" + cGW8_SERDC	+ "|" + cGW8_NRDC	+ "|" + cGW8_EMISDC	+ "|" + cGW8_INFO1 + "|" + STR(aValor[1]) + "|" + cValorPed + "|" + cBASEICM + "|" + cVLICMS + "|" + cBASEPIS + "|" + cVLPIS + "|" + cBASECOF + "|" + cVLCOFI
					Else
						nTOTICM += nBASEICMS
						nTOTPIS += nBASEPIS
						nTOTCOF += nBASECOF
						cTOTICM := alltrim(Replace(str(nBASEICMS), ".", ","))
						cTOTPIS := alltrim(Replace(str(nBASEPIS), ".", ","))
						cTOTCOF := alltrim(Replace(str(nBASECOF), ".", ","))
						nValPis += aValor[2]
						nValCof += aValor[3]
					
						cString 	+= "#GW8|" + cGW8_SEQ	+ "|" + cGW8_SERDC	+ "|" + cGW8_NRDC	+ "|" + cGW8_EMISDC	+ "|" + cGW8_INFO1 + "|" + STR(aValor[1]) + "|" + cValorPed + "|" + cTOTICM + "|" + cVLICMS + "|" + cTOTPIS + "|" + cVLPIS + "|" + cTOTCOF + "|" + cVLCOFI
					EndIf
				EndDo
				(cAliasGW8)->( dbCloseArea() )
				GW4->(dbSkip())
			EndDo
		// Contrato com Autônomo integrando com o Financeiro
		Case cTabela == "GW2" .AND. cCodInt == "2"
		
			nValorFrete := (cTmp)->GW2_VLFRET
				
			dbSelectArea("GW5")
			dbSetOrder(1)
			dbSeek((cTmp)->GW2_FILIAL+(cTmp)->GW2_NRCONT)
			While !Eof() .AND. (cTmp)->GW2_FILIAL+(cTmp)->GW2_NRCONT == GW5->GW5_FILIAL + GW5->GW5_NRCONT
				nValorFrete := nValorFrete + GW5->GW5_VALOR
					
				GW5->(DbSkip())
			EndDo
			
			cString := "#GW2|"
			cString += (cTmp)->GW2_FILIAL				+ "|"
			cString += (cTmp)->GW2_NRCONT				+ "|"
			cString += (cTmp)->GW2_CDPROP				+ "|"
			cString += (cTmp)->GW2_DTCRIA				+ "|"
			cString += (cTmp)->GW2_DTVENC				+ "|"
			cString += STR(nValorFrete)			   	+ "|"
			cString += STR((cTmp)->GW2_VLINEM)			+ "|"
			cString += STR((cTmp)->GW2_VLISS )	   		+ "|"
			cString += STR((cTmp)->GW2_VLIRRF)	   		+ "|"
			cString += STR((cTmp)->GW2_VLINSS)			+ "|"
			cString += STR((cTmp)->GW2_VLSEST) 	   	        + "|"
			cString += (cTmp)->GW2_SITFIN	   			+ "|"
			cString += (cTmp)->GW2_DTFIN				+ "|"
			cString += BuscaParam("MV_DSESCO",(cTmp)->GW2_FILIAL,"") 		+ "|"
			cString += BuscaParam("MV_DSINCD",(cTmp)->GW2_FILIAL,"")    	        + "|"
			cString += BuscaParam("MV_DSINCL",(cTmp)->GW2_FILIAL,"") 		+ "|"
			cString += BuscaParam("MV_DSIACD",(cTmp)->GW2_FILIAL,"") 		+ "|"
			cString += BuscaParam("MV_DSIACL",(cTmp)->GW2_FILIAL,"")  		+ "|"
			cString += BuscaParam("MV_DSSSCD",(cTmp)->GW2_FILIAL,"")   		+ "|"
			cString += BuscaParam("MV_DSSSCL",(cTmp)->GW2_FILIAL,"")   		+ "|"
			cString += BuscaParam("MV_DSIRCD",(cTmp)->GW2_FILIAL,"")   		+ "|"
			cString += BuscaParam("MV_DSIRCL",(cTmp)->GW2_FILIAL,"")     	        + "|"
			cString += BuscaParam("MV_DSISCD",(cTmp)->GW2_FILIAL,"") 		+ "|"
			cString += BuscaParam("MV_DSISCL",(cTmp)->GW2_FILIAL,"") 		+ "|"
			cString += BuscaParam("MV_MATREX",(cTmp)->GW2_FILIAL,"")

			dbSelectArea("GW9")
			dbSetOrder(1)
			dbSeek((cTmp)->GW2_FILIAL+(cTmp)->GW2_NRCONT)
			While !Eof() .AND. (cTmp)->GW2_FILIAL+(cTmp)->GW2_NRCONT == GW9->GW9_FILIAL + GW9->GW9_NRCONT
	
				cString += "#GW9|"+GW9->GW9_CCUSTO+"|"+GW9->GW9_CTACTB+"|"+GW9->GW9_UNINEG+"|"+STR(GW9->GW9_VLMOV)
	
				GW9->(DbSkip())
			EndDo
		// Contrato com Autônomo integrando com o Recebimento
		Case cTabela == "GW2" .AND. cCodInt == "3"
	   		// Verificação do parâmetro referente a soma do valor de INSS Embarcador ao valor Total. */
			If cAdcINEM == "1"
				nValorDoc := (cTmp)->GW2_VLFRET + (cTmp)->GW2_VLINEM
			Else
				nValorDoc := (cTmp)->GW2_VLFRET
			EndIf

			cString := "#GW2|"
			cString += (cTmp)->GW2_FILIAL			+ "|"
			cString += (cTmp)->GW2_NRCONT			+ "|"
			cString += (cTmp)->GW2_CDPROP			+ "|"
			cString += (cTmp)->GW2_DTIMPR			+ "|"
			cString += STR(nValorDoc)  				+ "|"
			cString += (cTmp)->GW2_SITREC			+ "|"
			cString += (cTmp)->GW2_DTREC			+ "|"
			cString += (cTmp)->GW2_USUREC

			dbSelectArea("GWF")
			dbSetOrder(2)
			dbSeek((cTmp)->GW2_FILIAL+(cTmp)->GW2_NRCONT )
			While !Eof() .AND. (cTmp)->GW2_FILIAL+(cTmp)->GW2_NRCONT == GWF->GWF_FILIAL+GWF->GWF_NRCONT
				dbSelectArea("GWH")
				dbSetOrder(1)
				dbSeek(GWF->GWF_FILIAL+GWF->GWF_NRCALC)
				While !Eof() .AND. GWF->GWF_FILIAL+GWF->GWF_NRCALC == GWH->GWH_FILIAL+GWH->GWH_NRCALC
					DbSelectArea("GW8")
					dbSetOrder(1)
					dbSeek(GWH->GWH_FILIAL+GWH->GWH_CDTPDC+GWH->GWH_EMISDC+GWH->GWH_SERDC+GWH->GWH_NRDC)
					While !Eof() .AND. GWH->GWH_FILIAL+GWH->GWH_CDTPDC+GWH->GWH_EMISDC+GWH->GWH_SERDC+GWH->GWH_NRDC == GW8->GW8_FILIAL+GW8->GW8_CDTPDC+GW8->GW8_EMISDC+GW8->GW8_SERDC+GW8->GW8_NRDC
	
						cString += "#GW8|"+GW8->GW8_SEQ+"|"+GW8->GW8_SERDC+"|"+GW8->GW8_NRDC+"|"+GW8->GW8_EMISDC+"|"+GW8->GW8_INFO1
	
						GW8->(dbSkip())
					EndDo
					GWH->(dbSkip())
				EndDo
				GWF->(dbSkip())
			EndDo
		// Contrato com Autônomo integrando com o RH (HCM Datasul)
		Case cTabela == "GW2" .AND. cCodInt == "4"
			cString := "#GW2|"
			cString += (cTmp)->GW2_FILIAL			+ "|"
			cString += (cTmp)->GW2_NRCONT 			+ "|"
			cString += Posicione("GU3",1,xFilial("GU3")+(cTmp)->GW2_CDPROP, "GU3_IDFED" )			+ "|"
			cString += (cTmp)->GW2_DTCRIA			+ "|"
			cString += (cTmp)->GW2_DTIMPR 			+ "|"
			cString += STR((cTmp)->GW2_VLLIQ)  		+ "|"
			cString += STR((cTmp)->GW2_VLINSS) 		+ "|"
			cString += STR((cTmp)->GW2_VLSEST) 		+ "|"
			cString += STR((cTmp)->GW2_VLISS ) 		+ "|"
			cString += STR((cTmp)->GW2_VLDEDP) 		+ "|"
			cString += STR((cTmp)->GW2_VLINSS) 		+ "|"
			cString += STR((cTmp)->GW2_QTDEIR) 		+ "|"
			cString += STR((cTmp)->GW2_VLBAIR) 		+ "|"
			cString += STR((cTmp)->GW2_VLIRRF)		+ "|"
			cString += (cTmp)->GW2_SITRH 	        + "|"
			cString += STR((cTmp)->GW2_VLBAIN)		+ "|"
			cString += (cTmp)->GW2_DTVENC			+ "|"
			
			dbSelectarea("GWA")
			GWA->(dbSetOrder(3))
			If dbSeek((cTmp)->GW2_FILIAL+"3"+(cTmp)->GW2_NRCONT)
				cString += GWA->GWA_CTADEB	+ "|"
				cString += GWA->GWA_CCDEB	+ "|"
				cString += GWA->GWA_UNINEG  + "|"
			Else
				cString += "|"
				cString += "|"
				cString += "|"
			EndIf
			cString += (cTmp)->GW2_USURH
	EndCase

	(cTmp)->(dbCloseArea())

Return cString

// Função responsável por alterar a situação do documento quando retornado da integração Datasul
Function GFEWSSETDATA(cTabela,cCodInt,aDados)
	Local cMV_GFEI13 := ""
	Local cMV_GFEI14 := ""
	Local cMV_DSDTRE := ""
	Local cMV_DSOFDT := ""
	Local cNrPF 	   := ""
	Local nQtdFil	   := 0
	Local aArea := {}

	cMV_GFEI13 := GetMv("MV_GFEI13")
	cMV_GFEI14 := GetMv("MV_GFEI14")
	cMV_DSDTRE := GetMv("MV_DSDTRE")
	cMV_DSOFDT := GetMv("MV_DSOFDT")

	Do Case
		// Documento de Carga
		Case cTabela == "GW1"
			dbSelectArea("GW1")
			dbSetOrder(1)
			If DbSeek( PADR(Rtrim(aDados[1]) , TamSX3("GW1_FILIAL" )[1]	,'') +;
					PADR(Rtrim(aDados[2]) , TamSX3("GW1_CDTPDC" )[1]	,'') +;
					PADR(Rtrim(aDados[3]) , TamSX3("GW1_EMISDC" )[1]	,'') +;
					PADR(Rtrim(aDados[4]) , TamSX3("GW1_SERDC"  )[1]	,'') +;
					PADR(Rtrim(aDados[5]) , TamSX3("GW1_NRDC"   )[1]	,'')   	)
				If cCodInt == "5" .AND. GfeVerCmpo({"GW1_SITFT"})
					RecLock("GW1",.F.)
						GW1->GW1_SITFT := aDados[6]
						GW1->GW1_MOTFT := aDados[7]
					MsUnlock()
				EndIf
			EndIf
		// Documento de Frete
		Case cTabela == "GW3"
			If Len(aDados) > 6
				dbSelectArea("GW3")
				dbSetOrder(1)
				If dbSeek(	PADR(Rtrim(aDados[1]) , TamSX3("GW3_FILIAL" )[1]	,'') +;
							PADR(Rtrim(aDados[8]) , TamSX3("GW3_CDESP"  )[1]  ,'') +;
							PADR(Rtrim(aDados[2]) , TamSX3("GW3_EMISDF" )[1]	,'') +;
							PADR(Rtrim(aDados[3]) , TamSX3("GW3_SERDF"  )[1] 	,'') +;
							PADR(Rtrim(aDados[4]) , TamSX3("GW3_NRDF"   )[1] 	,'') +;
							PADR(Rtrim(aDados[7]) , TamSX3("GW3_DTEMIS" )[1]  ,''))
					If cCodInt == '1' // Fiscal
						RecLock("GW3",.F.)
							GW3->GW3_SITFIS := aDados[5]
							GW3->GW3_MOTFIS := aDados[6]
							If aDados[5] == "1"
								GW3->GW3_DTFIS  := StoD("        ")
							EndIf
						MsUnlock()
					ElseIf cCodInt == '3'  // Recebimento
						RecLock("GW3",.F.)
							GW3->GW3_SITREC := aDados[5]
							GW3->GW3_MOTREC := aDados[6]
							If aDados[5] == "1"
								GW3->GW3_DTREC  := StoD("        ")
							EndIf
						MsUnlock()
					EndIf
				EndIf
			Else
				dbSelectArea("GW3")
				dbSetOrder(10)
				If dbSeek(	PADR(Rtrim(aDados[1]) , TamSX3("GW3_FILIAL" )[1]	,'') +;
							PADR(Rtrim(aDados[2]) , TamSX3("GW3_EMISDF" )[1]	,'') + ;
							PADR(Rtrim(aDados[3]) , TamSX3("GW3_SERDF" )[1] 	,'') + ;
							PADR(Rtrim(aDados[4]) , TamSX3("GW3_NRDF" )[1] 	,'') )
					If cCodInt == '1' //Fiscal
						RecLock("GW3",.F.)
							GW3->GW3_SITFIS := aDados[5]
							GW3->GW3_MOTFIS := aDados[6]
							If aDados[5] == "1"
								GW3->GW3_DTFIS  := StoD("        ")
							EndIf
						MsUnlock()
					ElseIf cCodInt == '3'  //Recebimento
						RecLock("GW3",.F.)
							GW3->GW3_SITREC := aDados[5]
							GW3->GW3_MOTREC := aDados[6]
							If aDados[5] == "1"
								GW3->GW3_DTREC  := StoD("        ")
							EndIf
						MsUnlock()
					EndIf
				EndIf
			EndIf
		// Fatura de Frete
		Case cTabela == "GW6"
			If Len(aDados) > 6
				dbSelectArea("GW6")
				dbSetOrder(1)
				If dbSeek(	PADR(Rtrim(aDados[1]) , TamSX3("GW6_FILIAL" )[1]	,'') + ;
							PADR(Rtrim(aDados[2]) , TamSX3("GW6_EMIFAT" )[1]	,'') + ;
							PADR(Rtrim(aDados[3]) , TamSX3("GW6_SERFAT" )[1]	,'') + ;
							PADR(Rtrim(aDados[4]) , TamSX3("GW6_NRFAT" )[1] 	,'') + ;
							PADR(Rtrim(aDados[7]) , TamSX3("GW6_DTEMIS")[1]  ,'') )
					If cCodInt == '2'
						// Início Ponto de Entrada Britania
						If ExistBlock("XGFEWGW6")
							aRotAdic := ExecBlock("XGFEWGW6",.f.,.f.,{GW6->GW6_FILIAL, GW6->GW6_EMIFAT, GW6->GW6_SERFAT, GW6->GW6_NRFAT, GW6->GW6_DTEMIS, aDados[5]})
						EndIf
						// Fim Ponto de Entrada Britania
	
						RecLock("GW6",.F.)
							GW6->GW6_SITFIN := aDados[5]
							GW6->GW6_MOTFIN := aDados[6]
							If aDados[5] == "1"
								GW6->GW6_DTFIN  := StoD("        ")
								GW6->GW6_HRFIN  := "     "
								GW6->GW6_USUFIN := " "
							EndIf
						MsUnlock()
						
						//TTLANW
						If aDados[5] == "4"
							aAreaGW3 := GetArea()
							
							If (cMV_GFEI13 == "2" .And. cMV_DSOFDT == "2") .Or.  (cMV_GFEI14 == "2" .And. cMV_DSDTRE == "4") //Fiscal Automático ou Recebimento Automático
								
								dbSelectArea("GW3")
								dbSetOrder(8)
								If dbSeek(	PADR(Rtrim(aDados[1]) , TamSX3("GW6_FILIAL" )[1]	,'') + ;
											PADR(Rtrim(aDados[2]) , TamSX3("GW6_EMIFAT" )[1]	,'') + ;
											PADR(Rtrim(aDados[3]) , TamSX3("GW6_SERFAT" )[1]	,'') + ;
											PADR(Rtrim(aDados[4]) , TamSX3("GW6_NRFAT" )[1] 	,'') + ;
											PADR(Rtrim(aDados[7]) , TamSX3("GW6_DTEMIS")[1]  ,'') )
									While  PADR(Rtrim(aDados[1]) , TamSX3("GW6_FILIAL" )[1]	,'') == GW3->GW3_FILFAT .AND. ;
											PADR(Rtrim(aDados[2]) , TamSX3("GW6_EMIFAT" )[1]	,'') == GW3->GW3_EMIFAT .AND. ;
											PADR(Rtrim(aDados[3]) , TamSX3("GW6_SERFAT" )[1]	,'') == GW3->GW3_SERFAT .AND. ;
											PADR(Rtrim(aDados[4]) , TamSX3("GW6_NRFAT" )[1] 	,'') == GW3->GW3_NRFAT .AND. ;
											PADR(Rtrim(aDados[7]) , TamSX3("GW6_DTEMIS")[1]  ,'') == DTOS(GW3->GW3_DTEMFA)
										If cMV_GFEI13 == "2" .And. cMV_DSOFDT == "2"
											If GW3->GW3_SITFIS $ "1;3"
												RecLock("GW3",.F.)
													GW3->GW3_SITFIS := "2"
													GW3->GW3_DTFIS  := GW6->GW6_DTFIN
												MsUnlock()
											EndIf
										EndIf
										If cMV_GFEI14 == "2" .And. cMV_DSDTRE == "4"
											If GW3->GW3_SITREC $ "1;3"
												RecLock("GW3",.F.)
													GW3->GW3_SITREC := "2"
													GW3->GW3_DTREC  := GW6->GW6_DTFIN
												MsUnlock()
											EndIf
										EndIf
										GW3->( dbSkip() )
									EndDo
								EndIf
							EndIf						
							RestArea(aAreaGW3)
						EndIf						
					EndIf
				EndIf
			Else
				dbSelectArea("GW6")
				dbSetOrder(1)
				If dbSeek(	PADR(Rtrim(aDados[1]) , TamSX3("GW6_FILIAL" )[1]	,'') +;
							PADR(Rtrim(aDados[2]) , TamSX3("GW6_EMIFAT" )[1]	,'') + ;
							PADR(Rtrim(aDados[3]) , TamSX3("GW6_SERFAT" )[1]	,'') + ;
							PADR(Rtrim(aDados[4]) , TamSX3("GW6_NRFAT" )[1] 	,'') )	
					If cCodInt == '2'
						// Início Ponto de Entrada Britania
						If ExistBlock("XGFEWGW6")
							aRotAdic := ExecBlock("XGFEWGW6",.f.,.f.,{GW6->GW6_FILIAL, GW6->GW6_EMIFAT, GW6->GW6_SERFAT, GW6->GW6_NRFAT, GW6->GW6_DTEMIS, aDados[5]})
						EndIf
						// Fim Ponto de Entrada Britania
						RecLock("GW6",.F.)
							GW6->GW6_SITFIN := aDados[5]
							GW6->GW6_MOTFIN := aDados[6]
							If aDados[5] == "1"
								GW6->GW6_DTFIN  := StoD("        ")
								GW6->GW6_HRFIN  := "     "
								GW6->GW6_USUFIN := " "
							EndIf
						MsUnlock()
						
						//TTLANW
						If aDados[5] == "4"
							aAreaGW3 := GetArea()
						
							If (cMV_GFEI13 == "2" .And. cMV_DSOFDT == "2") .Or.  (cMV_GFEI14 == "2" .And. cMV_DSDTRE == "4") //Fiscal Automático ou Recebimento Automático
								dbSelectArea("GW3")
								dbSetOrder(8)
								If dbSeek(	PADR(Rtrim(aDados[1]) , TamSX3("GW6_FILIAL" )[1]	,'') + ;
											PADR(Rtrim(aDados[2]) , TamSX3("GW6_EMIFAT" )[1]	,'') + ;
											PADR(Rtrim(aDados[3]) , TamSX3("GW6_SERFAT" )[1]	,'') + ;
											PADR(Rtrim(aDados[4]) , TamSX3("GW6_NRFAT" )[1] 	,'') )
									While  PADR(Rtrim(aDados[1]) , TamSX3("GW6_FILIAL" )[1]	,'') == GW3->GW3_FILFAT .AND. ;
											PADR(Rtrim(aDados[2]) , TamSX3("GW6_EMIFAT" )[1]	,'') == GW3->GW3_EMIFAT .AND. ;
											PADR(Rtrim(aDados[3]) , TamSX3("GW6_SERFAT" )[1]	,'') == GW3->GW3_SERFAT .AND. ;
											PADR(Rtrim(aDados[4]) , TamSX3("GW6_NRFAT" )[1] 	,'') == GW3->GW3_NRFAT
										If cMV_GFEI13 == "2" .And. cMV_DSOFDT == "2"
											If GW3->GW3_SITFIS $ "1;3"
												RecLock("GW3",.F.)
													GW3->GW3_SITFIS := "2"
													GW3->GW3_DTFIS  := GW6->GW6_DTFIN
												MsUnlock()
											EndIf
										EndIf
										If cMV_GFEI14 == "2" .And. cMV_DSDTRE == "4"
											If GW3->GW3_SITREC $ "1;3"
												RecLock("GW3",.F.)
													GW3->GW3_SITREC := "2"
													GW3->GW3_DTREC  := GW6->GW6_DTFIN
												MsUnlock()
											EndIf
										EndIf										
										GW3->( dbSkip() )
									EndDo
								EndIf
							EndIf						
							RestArea(aAreaGW3)
						EndIf						
					EndIf
				EndIf
			EndIf
		// Contrato de Autônomo
		Case cTabela == "GW2"
			dbSelectArea("GW2")
			dbSetOrder(1)
			If dbSeek(	PADR(Rtrim(aDados[1]) , TamSX3("GW2_FILIAL" )[1]	,'') +;
						PADR(Rtrim(aDados[2]) , TamSX3("GW2_NRCONT" )[1]	,'') )
				If cCodInt == '2'
					RecLock("GW2",.F.)
						GW2->GW2_SITFIN := aDados[3]
						GW2->GW2_MOTFIN := aDados[4]
						If aDados[3] == "1"
							GW2->GW2_DTFIN  := StoD("        ")
							GW2->GW2_HRFIN  := "     "
							GW2->GW2_USUFIN := " "
						EndIf
					MsUnlock()
				ElseIf cCodInt == '3'
					RecLock("GW2",.F.)
						GW2->GW2_SITREC := aDados[3]
						GW2->GW2_MOTREC := aDados[4]
						If aDados[3] == "1"
							GW2->GW2_DTREC  := StoD("        ")
							GW2->GW2_HRREC  := "     "
							GW2->GW2_USUREC := " "
						EndIf
					MsUnlock()
				ElseIf cCodInt == '4'
					RecLock("GW2",.F.)
						GW2->GW2_SITRH := aDados[3]
						GW2->GW2_MOTRH := aDados[4]
						If aDados[3] == "1"
							GW2->GW2_DTRH  := StoD("        ")
							GW2->GW2_HRRH	 := "     "
							GW2->GW2_USURH := " "
						EndIf
					MsUnlock()
				EndIf
			EndIf
		// Pré-fatura
		Case cTabela == "GWJ" .And. cCodInt == '2'
			nQtdFil := Len(xFilial("GWJ"))
			
			If SuperGetMv("MV_NRPF", .F., "1") == "2"
				cNrPF := Substr(Rtrim(aDados[2]),nQtdFil + 1)
			Else
				cNrPF := Rtrim(aDados[2])
			EndIf
			
			dbSelectArea("GWJ")
			dbSetOrder(1)
			If dbSeek(	PADR(Rtrim(aDados[1]) , TamSX3("GWJ_FILIAL" )[1]	,'') +;
						PADR(cNrPF , TamSX3("GWJ_NRPF" )[1]	,'') )
				RecLock("GWJ",.F.)
					GWJ->GWJ_SITFIN := aDados[3]
					GWJ->GWJ_MOTFIN := aDados[4]
					If aDados[3] == "1"
						GWJ->GWJ_DTFIN  := StoD("        ")
					EndIf
				MsUnlock()
			ElseIf TemTabProv() // Procurar por um lote de provisão contábil caso não encontrar préfatura
				dbSelectArea("GXE")
				GXE->(dbSetOrder(1))
				If GXE-> (dbSeek(	PADR(Rtrim(aDados[1]) , TamSX3("GXE_FILIAL" )[1]	,'') +;
						PADR(Rtrim(aDados[2]) , TamSX3("GXE_CODLOT" )[1]	,'') ) )
					RecLock("GXE",.F.)
						If GXE->GXE_SIT == "5" .And. AllTrim(aDados[3]) == "1" // Estorno Ok
							GXE->GXE_SIT	:= "6"
						Else
							GXE->GXE_SIT	:= aDados[3]
						EndIf
						GXE->GXE_MOTIVO	:= aDados[4]
					MsUnlock("GXE")					
				EndIf
			EndIf
			
			cNrPF := ""
	Endcase

Return "TRUE"

// Função responsável por restaurar a situação de um registro já integrado ao seu estado inicial, ou seja "não integrado"
Function GFEWSUndo(cTabela,cCodInt,aDados)

	Do Case
		Case cCodInt == '1' // Fiscal
			dbSelectArea("GW3")
			dbSetOrder(10)
			If dbSeek(	PADR(Alltrim(aDados[1]) , TamSX3("GW3_FILIAL" )[1]	,'') +;
						PADR(Alltrim(aDados[2]) , TamSX3("GW3_EMISDF" )[1]	,'') + ;
						PADR(Alltrim(aDados[3]) , TamSX3("GW3_SERDF" )[1] 	,'') + ;
						PADR(Alltrim(aDados[4]) , TamSX3("GW3_NRDF" )[1] 	,'') )	
				RecLock("GW3",.F.)
					GW3->GW3_SITFIS := "1"
					GW3->GW3_MOTFIS := ""
					GW3->GW3_DTFIS  := StoD("        ")
				MsUnlock()	
			EndIf
		Case cCodInt == '2' // Financeiro
			If cTabela == "GW6"
				dbSelectArea("GW6")
				dbSetOrder(1)
	
				If dbSeek(	PADR(Alltrim(aDados[1]) , TamSX3("GW6_FILIAL" )[1]	,'') +;
							PADR(Alltrim(aDados[2]) , TamSX3("GW6_EMIFAT" )[1]	,'') + ;
							PADR(Alltrim(aDados[3]) , TamSX3("GW6_SERFAT" )[1]	,'') + ;
							PADR(Alltrim(aDados[4]) , TamSX3("GW6_NRFAT" )[1] 	,'') )
					RecLock("GW6",.F.)
						GW6->GW6_SITFIN := "1"
						GW6->GW6_MOTFIN := ""
						GW6->GW6_DTFIN  := StoD("        ")
					MsUnlock()	
				EndIf
			ElseIf cTabela == "GW2"
				dbSelectArea("GW2")
				dbSetOrder(1)
				If dbSeek(	PADR(Alltrim(aDados[1]) , TamSX3("GW2_FILIAL" )[1]	,'') +;
							PADR(Alltrim(aDados[2]) , TamSX3("GW2_NRCONT" )[1]	,'') )
					RecLock("GW2",.F.)
						GW2->GW2_SITFIN := "1"
						GW2->GW2_MOTFIN := ""
						GW2->GW2_DTFIN	:= StoD("        ")
					MsUnlock()
				EndIf
			ElseIf cTabela == "GWJ"
				dbSelectArea("GWJ")
				dbSetOrder(1)
				If dbSeek(	PADR(Alltrim(aDados[1]) , TamSX3("GWJ_FILIAL" )[1]	,'') +;
							PADR(Alltrim(aDados[2]) , TamSX3("GWJ_NRPF" )[1]	,'') )
					RecLock("GWJ",.F.)
						GWJ->GWJ_SITFIN := "1"
						GWJ->GWJ_MOTFIN := ""
						GWJ->GWJ_DTFIN  := StoD("        ")
					MsUnlock()
				ElseIf TemTabProv()
					dbSelectArea("GXE")
					GXE->(dbSetOrder(1))
					If GXE-> (dbSeek(	PADR(Alltrim(aDados[1]) , TamSX3("GXE_FILIAL" )[1]	,'') +;
										PADR(Alltrim(aDados[2]) , TamSX3("GXE_CODLOT" )[1]	,'') ) )
						RecLock("GXE",.F.)
							If GXE->GXE_SIT == "5" // Estorno Ok
								GXE->GXE_SIT	:= "6"
							Else
								GXE->GXE_SIT	:= "1"
							EndIf
							GXE->GXE_MOTIVO	:= ""
							GXE->GXE_DTSIT	:= StoD("        ")
						MsUnlock("GXE")						
					EndIf
				EndIf
			EndIf
		Case cCodInt == '3' // Recebimento
			If cTabela == "GW3"
				dbSelectArea("GW3")
				dbSetOrder(10)
				If dbSeek(	PADR(Alltrim(aDados[1]) , TamSX3("GW3_FILIAL" )[1]	,'') +;
							PADR(Alltrim(aDados[2]) , TamSX3("GW3_EMISDF" )[1]	,'') + ;
							PADR(Alltrim(aDados[3]) , TamSX3("GW3_SERDF" )[1] 	,'') + ;
							PADR(Alltrim(aDados[4]) , TamSX3("GW3_NRDF" )[1] 	,'') )
					RecLock("GW3",.F.)
						GW3->GW3_SITREC := "1"
						GW3->GW3_MOTREC := ""
						GW3->GW3_DTFIS  := StoD("        ")
					MsUnlock()	
				EndIf
			ElseIf cTabela == "GW2"
				dbSelectArea("GW2")
				dbSetOrder(1)
				If dbSeek(	PADR(Alltrim(aDados[1]) , TamSX3("GW2_FILIAL" )[1]	,'') +;
							PADR(Alltrim(aDados[2]) , TamSX3("GW2_NRCONT" )[1]	,'') )
					RecLock("GW2",.F.)
						GW2->GW2_SITREC := "1"
						GW2->GW2_MOTREC := ""
						GW2->GW2_DTREC	:= StoD("        ")
					MsUnlock()
				EndIf
			EndIf
	EndCase

Return "TRUE"

// Função que converte a data de DD/MM/AAAA para AAAAMMDD
Static Function FormataData(cData)
	Local aData := {}, dRetorno

	aData := STRTOKARR( cData + '/' , '/' )

	dRetorno := StoD('20' + aData[3] + aData[2] + aData[1])

Return dRetorno

/*--------------------------------------------------------------------*/
/*/{Protheus.doc} BscVlFret
//Função para retornar o valor do frete por item para ser enviado para o Datasul via integração do Recebimento.
@param  cFilItem...: Filial do item do documento de carga (GW8)
@param  cTpDoc.....: Tipo de documento -> 1=Calculo Frete;2=CTRC/NFS;3=Contrato Autonomo
@param  cCDespDf...: Código da espécie do documento de frete
@param  cEmisDf....: Emissor do documento de frete
@param  cSerDf.....: Série do documento de frete
@param  cNrDf......: Número do documento de frete
@param  cDtEmisDf..: Data de emissão do documento de frete
@param  cCdTpDc....: Código do tipo de documento de carga
@param  cEmisDc....: Emissor do documento de carga
@param  cSerDc.....: Série do documento de carga
@param  cNrDc......: Número do documento de carga
@param  cSeqGw8....: Sequencia do item do documento de carga

@author Hercílio / Lidiomar Machado
@since 03/10/2013
@version 1.8
/*/
/*-------------------------------------------------------------------*/
Static Function BscVlFret(cFilItem, cTpDoc, cCDespDf, cEmisDf, cSerDf, cNrDf,cDtEmisDf,cCdTpDc,cEmisDc,cSerDc,cNrDc,cSeqGw8 )
	Local cParam := SuperGetMv("MV_CRIRAT",, "1")
	Local aValor := {0,0,0,0}
	
	dbSelectArea("GWM")
	dbSetOrder(1)
	If dbSeek(cFilItem + cTpDoc + cCDespDf + cEmisDf + cSerDf + cNrDf + cDtEmisDf + cCdTpDc + cEmisDc + cSerDc + cNrDc + cSeqGw8)
		If cParam == "1" // Peso carga
			aValor[1] := GWM->GWM_VLFRET
			aValor[2] := GWM->GWM_VLPIS
			aValor[3] := GWM->GWM_VLCOFI
			aValor[4] := GWM->GWM_VLICMS
		ElseIf cParam == "2" // Valor carga
			aValor[1] := GWM->GWM_VLFRE1
			aValor[2] := GWM->GWM_VLPIS1
			aValor[3] := GWM->GWM_VLCOF1
			aValor[4] := GWM->GWM_VLICM1
		ElseIf cParam == "3" // Volume carga
			aValor[1] := GWM->GWM_VLFRE3
			aValor[2] := GWM->GWM_VLPIS3
			aValor[3] := GWM->GWM_VLCOF3
			aValor[4] := GWM->GWM_VLICM3
		ElseIf cParam == "4" // Qtde Itens
			aValor[1] := GWM->GWM_VLFRE2
			aValor[2] := GWM->GWM_VLPIS2
			aValor[3] := GWM->GWM_VLCOF2
			aValor[4] := GWM->GWM_VLICM2
		EndIf
	EndIf

Return aValor

/*--------------------------------------------------------------------*/
/*/{Protheus.doc} BscVlPed
Função para retornar o valor do pedagio por item para ser enviado para o Datasul via integração do Recebimento.
@param  cFilItem...: Filial do item do documento de carga (GW8)
@param  cTpDoc.....: Tipo de documento -> 1=Calculo Frete;2=CTRC/NFS;3=Contrato Autonomo
@param  cCDespDf...: Código da espécie do documento de frete
@param  cEmisDf....: Emissor do documento de frete
@param  cSerDf.....: Série do documento de frete
@param  cNrDf......: Número do documento de frete
@param  cDtEmisDf..: Data de emissão do documento de frete
@param  cCdTpDc....: Código do tipo de documento de carga
@param  cEmisDc....: Emissor do documento de carga
@param  cSerDc.....: Série do documento de carga
@param  cNrDc......: Número do documento de carga
@param  cSeqGw8....: Sequencia do item do documento de carga

@author Hercílio Neto / Lidiomar Machado
@since 03/10/2013
@version 1.8
/*/
/*-------------------------------------------------------------------*/
Static Function BscVlPed(cFilItem, cTpDoc, cCDespDf, cEmisDf, cSerDf, cNrDf, cDtEmisDf, cCdTpDc, cEmisDc, cSerDc, cNrDc, cSeqGw8)
	Local cPedagio := "0,00"
	Local cParam := SuperGetMv("MV_CRIRAT",, "1")

	dbSelectArea("GW3")
	dbSetOrder(1)
	If dbSeek(cFilItem + cCDespDf + cEmisDf + cSerDf + cNrDf + cDtEmisDf)
		// Se o pedagio frete for sim e a informação de pedágio for não no ICMS ou no PIS/COFINS
		If (GW3->GW3_PDGFRT = '1' .And. (GW3->GW3_ICMPDG = '2' .Or. GW3->GW3_PDGPIS = '2'))
			dbSelectArea("GWM")
			dbSetOrder(1)
			If dbSeek(cFilItem + cTpDoc + cCDespDf + cEmisDf + cSerDf + cNrDf + cDtEmisDf + cCdTpDc + cEmisDc + cSerDc + cNrDc + cSeqGw8)
				If cParam == "1" // Peso
					cPedagio := cValToChar(GWM->GWM_PEDAG)
				ElseIf cParam == "2" // Valor
					cPedagio := cValToChar(GWM->GWM_PEDAG1)
				ElseIf cParam == "3" // Volume
					cPedagio := cValToChar(GWM->GWM_PEDAG3)
				ElseIf cParam == "4" // Qtde
					cPedagio := cValToChar(GWM->GWM_PEDAG2)
				EndIf
			EndIf
		EndIf
	EndIf
Return cPedagio

/*/{Protheus.doc} GFEValPF

Busca o valor para provisionamento da pré-fatura, levando em consideração o parâmetro MV_PROVCON

@author Alan Victor Lamb
@since 06/08/2014
@version 1.0
@param cFilPref, character, Filial da pré-fatura
@param cNRPref, character, Número da pré-fatura
@return nVal, valor da pré-fatura
/*/
Function GFEValPF(cFilPref, cNRPref)
	Local nVal := 0
	
	dbSelectArea("GWF")
	GWF->(dbSetOrder(3))
	If GWF->(dbSeek(PadR(cFilPref, TamSX3("GWF_FILPRE")[1])+PadR(cNrPref, TamSX3("GWF_NRPREF")[1])))
		While GWF->(!Eof()) .And.;
				GWF->GWF_FILPRE == PadR(cFilPref, TamSX3("GWF_FILPRE")[1]) .And.;
				GWF->GWF_NRPREF == PadR(cNrPref, TamSX3("GWF_NRPREF")[1])
			nVal += VLFRTPROV()
			GWF->( dbSkip() )
		EndDo
	EndIf
Return nVal

// Função para realizar o retorno do valor líquido da pré-fatura
Static Function GFEValLiq(cFilPref, cNrPref)
	Local nValLiq := 0

	dbSelectArea("GWK")
	dbSetOrder(1)
	If dbSeek(PadR(cFilPref, TamSX3("GWK_FILIAL")[1])+PadR(cNrPref, TamSX3("GWK_NRPF")[1]))
		While !Eof() .And. GWK->GWK_FILIAL == PadR(cFilPref, TamSX3("GWK_FILIAL")[1]) .And. GWK->GWK_NRPF == PadR(cNrPref, TamSX3("GWK_NRPF")[1])
			// A partir das melhorias realizadas no IRM001821 e nos chamados TPXSR9 e TQCGWO
			// a tabela GWK só é gerada para os valores que são provisionados, não sendo 
			// necessária a verificação do campo GWK_TRANS 
			If GWK->GWK_LANCTO == '1' //.And. GWK->GWK_TRANS = '1'
				nValLiq += GWK->GWK_VLMOV
			EndIf
			
			GWK->( dbSkip() )
		EndDo
	EndIf

	GWK->( dbCloseArea() )

Return cValToChar(nValLiq)

// Função para retornar a query de consulta de uma tabela
Static Function QueryBase(cTabela,cFil)
	Local cQuery := "",aFil := {}, nCont := 1
	
	cQuery += "SELECT * FROM " + RetSQLName( cTabela ) + " "
	cQuery += "WHERE R_E_C_N_O_ =  ( "
	cQuery += " 	SELECT MIN(R_E_C_N_O_) "
	cQuery += "      FROM " +  RetSQLName( cTabela ) + " TAB "
	cQuery += "     WHERE TAB.D_E_L_E_T_ <> '*' "

	// Verifica se o parametro Filial tem conteudo
	If !Empty(cFil)
		// Transforma a string enviada com os codigos das filiais em um array
		aFil := GFEWSDados(cFil,.F.)
		cQuery += "AND ("

		For nCont := 1 to len(aFil)
			If !Empty(aFil[nCont])

				If nCont > 1
					cQuery += " OR "
				EndIf

				cQuery += " TAB."+cTabela+"_FILIAL = '"+ aFil[nCont] + "' "
			EndIf

		Next nCont

		cQuery += " ) "
	EndIf
	
Return cQuery

// Função para verificar a existência da tabela de provisão
Static Function TemTabProv()

Return ExistSx3("GXE_SIT")

/*--------------------------------------------------------------------*/
/*/{Protheus.doc} GFEXAGRUPC
Função que retorna se o documento passado no primeiro parâmetro pode ser agrupado no cálculo do documento
do cálculo posicionado
@param cChaveDoc, char, Chave do documento a ser comparado
@param cChaveAdd, char, Chave do documento a ser agrupado
@param aCompGWU, Array, Retorno da função GFEXGrupTre do documento a ser comparado
@param aCompAdd, Array, Retorno da função GFEXGrupTre do documento a ser agrupado

@author Siegklenes.Beulke
@since 03/10/2013
@version 1.8
/*/
/*-------------------------------------------------------------------*/
Function GFEXAGRUPC(cChaveDoc,cChaveAdd,aCompGWU,aCompAdd)
	Local aAreaGW1 := GW1->(GetArea())
	Local cCompDoc := ""
	Local cCompAdd := ""
	Local nX := 0
	Local aCompDoc := {}
	Local aCompAddDc := {}
	
	dbSelectArea("GW1")
	GW1->(dbSetOrder(1))
	
	GW1->(dbSeek(cChaveDoc))
	cCompDoc := GW1->GW1_CDREM+GW1->GW1_CDDEST+ GW1->GW1_CDTPDC+GW1->GW1_TPFRET+;
				GW1->GW1_NRREG+GW1->GW1_USO+GW1->GW1_ENTNRC+GW1->GW1_ENTBAI+GW1->GW1_ENTEND
	
	aCompDoc := {GW1->GW1_CDREM,GW1->GW1_CDDEST, GW1->GW1_CDTPDC,GW1->GW1_TPFRET,;
				GW1->GW1_NRREG,GW1->GW1_USO,GW1->GW1_ENTNRC,GW1->GW1_ENTBAI,GW1->GW1_ENTEND,;
				GW1->GW1_FILIAL,GW1->GW1_EMISDC,GW1->GW1_SERDC,GW1->GW1_NRDC}
	
	GW1->(dbSeek(cChaveAdd))
	cCompAdd := GW1->GW1_CDREM+GW1->GW1_CDDEST+ GW1->GW1_CDTPDC+GW1->GW1_TPFRET+;
				GW1->GW1_NRREG+GW1->GW1_USO+GW1->GW1_ENTNRC+GW1->GW1_ENTBAI+GW1->GW1_ENTEND
	
	aCompAddDc := {GW1->GW1_CDREM,GW1->GW1_CDDEST, GW1->GW1_CDTPDC,GW1->GW1_TPFRET,;
					GW1->GW1_NRREG,GW1->GW1_USO,GW1->GW1_ENTNRC,GW1->GW1_ENTBAI,GW1->GW1_ENTEND,;
					GW1->GW1_FILIAL,GW1->GW1_EMISDC,GW1->GW1_SERDC,GW1->GW1_NRDC}
	
	If cCompDoc != cCompAdd
		GFELogWSF := GFELog():New("Calculo_Combinado", "Cálculo Combinado - Importação Datasul", SuperGetMV('MV_GFEEDIL',,'1'))
		GFELogWSF:Add("Não é possivel agrupar o documento" + CRLF + Replicate("-", 20))
		
		GFELogWSF:Add("Filial..........: " + aCompAddDc[10])
		GFELogWSF:Add("Tipo de Docto...: " + aCompAddDc[3])
		GFELogWSF:Add("Emitente Docto..: " + aCompAddDc[11])
		GFELogWSF:Add("Série Docto.....: " + aCompAddDc[12])
		GFELogWSF:Add("Número Docto....: " + aCompAddDc[13])
		GFELogWSF:NewLine()
		GFELogWSF:Add("Ao cálculo com o documento" + CRLF + Replicate("-", 20))
		GFELogWSF:Add("Filial..........: " + aCompDoc[10])
		GFELogWSF:Add("Tipo de Docto...: " + aCompDoc[3])
		GFELogWSF:Add("Emitente Docto..: " + aCompDoc[11])
		GFELogWSF:Add("Série Docto.....: " + aCompDoc[12])
		GFELogWSF:Add("Número Docto....: " + aCompDoc[13])
		GFELogWSF:NewLine()
		GFELogWSF:Add("Informações comparadas" + CRLF + Replicate("-", 20))
		GFELogWSF:Add( PadR("Remetente ",Len(GW1->GW1_CDREM)) + PadR("Destinatário ",Len(GW1->GW1_CDDEST)) + "Tipo DC " + "Tipo Frete " + "Região " + "Uso " + "Nr Cidade Entrega " + PadR("Bairro Entrega",Len(GW1->GW1_ENTBAI)) + "Endereço Entrega")
		GFELogWSF:Add( aCompAddDc[1] + aCompAddDc[2] + PadR(aCompAddDc[3],8) + PadR(aCompAddDc[4],11) + PadR(aCompAddDc[5],7) + PadR(aCompAddDc[6],4) + PadR(aCompAddDc[7],18) + aCompAddDc[8] + AllTrim(aCompAddDc[9]))
		GFELogWSF:Add( aCompDoc[1] + aCompDoc[2] + PadR(aCompDoc[3],8) + PadR(aCompDoc[4],11) + PadR(aCompDoc[5],7) + PadR(aCompDoc[6],4) + PadR(aCompDoc[7],18) + aCompDoc[8] + AllTrim(aCompDoc[9]))
		Return .F.
	EndIf
	
	//Procura por trechos similiares do documento atual com os aque já existes
	For nX := 1 to Len(aCompGWU)
		If aScan(aCompAdd,{|x| x == aCompGWU[nX]}) == 0
			GFELogWSF := GFELog():New("Calculo_Combinado", "Cálculo Combinado - Importação Datasul", SuperGetMV('MV_GFEEDIL',,'1'))
			GFELogWSF:Add("Não é possivel agrupar o documento" + CRLF + Replicate("-", 20))
			
			GFELogWSF:Add("Filial..........: " + aCompAddDc[10])
			GFELogWSF:Add("Tipo de Docto...: " + aCompAddDc[3])
			GFELogWSF:Add("Emitente Docto..: " + aCompAddDc[11])
			GFELogWSF:Add("Série Docto.....: " + aCompAddDc[12])
			GFELogWSF:Add("Número Docto....: " + aCompAddDc[13])
			GFELogWSF:NewLine()
			GFELogWSF:Add("Ao cálculo com o documento" + CRLF + Replicate("-", 20))
			GFELogWSF:Add("Filial..........: " + aCompDoc[10])
			GFELogWSF:Add("Tipo de Docto...: " + aCompDoc[3])
			GFELogWSF:Add("Emitente Docto..: " + aCompDoc[11])
			GFELogWSF:Add("Série Docto.....: " + aCompDoc[12])
			GFELogWSF:Add("Número Docto....: " + aCompDoc[13])
			GFELogWSF:NewLine()
			GFELogWSF:Add("Informações comparadas" + CRLF + Replicate("-", 20))
			GFELogWSF:Add("Trecho " + "Cidade Origem " + "Cidade Destino " + "Transportador")
			GFELogWSF:Add(PadR(SubStr(aCompAdd[nX],1,2),7) + PadR(SubStr(aCompAdd[nX],3,7),14) + PadR(SubStr(aCompAdd[nX],10,7),15) + SubStr(aCompAdd[nX],17))
			GFELogWSF:Add(PadR(SubStr(aCompGWU[nX],1,2),7) + PadR(SubStr(aCompGWU[nX],3,7),14) + PadR(SubStr(aCompGWU[nX],10,7),15) + SubStr(aCompGWU[nX],17))
			Return .F.
		EndIf
	Next nX
	
	RestArea(aAreaGW1)
Return .T.

// Função para retornar as informações de trecho para agrupamento
Function GFEXGrupTre(cChave,cSeq)
	Local aTre := {}
	Local cCidDest := ""
	Local cOrigem := ""
	Local aAreaGW1 := GW1->(GetArea())
	Local aAreaGWU := GWU->(GetArea())
	Local nRecTRE
	
	dbSelectArea("GW1")
	GW1->(dbSetOrder(1))
	GW1->(dbSeek(cChave))
	
	dbSelectArea("GWU")
	GWU->(dbSetOrder(1))
	GWU->(dbSeek(cChave+cSeq))
	If !GWU->(Eof())
		// A origem do 1o trecho sempre é o remetente do documento de carga
		// A partir do 2o trecho, a origem do trecho é o destino do trecho anterior
		nRecTRE := GWU->(RecNo())
		If cSeq == "01"
			dbSelectArea("GWN")
			dbSetOrder(1)
			If dbSeek(xFilial("GWN")+GW1->GW1_NRROM) .AND.  GFEVerCmpo({"GWN_NRCIDO"}) .AND. !Empty(GWN->GWN_NRCIDO)
				cOrigem := GWN->GWN_NRCIDO
			Else
				cOrigem := Posicione("GU3",1,xFilial("GU3")+GW1->GW1_CDREM,"GU3_NRCID")
			EndIf
			cCidDest := GWU->GWU_NRCIDD
		Else	
			GWU->(dbSkip(-1))
			cOrigem := GWU->GWU_NRCIDD
			GWU->(dbSkip(2))
			If !GWU->(Eof()) .And. GWU->GWU_FILIAL+GWU->GWU_CDTPDC+GWU->GWU_EMISDC+GWU->GWU_SERDC+GWU->GWU_NRDC == cChave
			    // Se houver destino informado no trecho assume a cidade destino informado, caso contrario assume a cidade do
			    // transportador do trecho seguinte, exceto o ultimo trecho, que tem outro tratamento
				cCidDest := Posicione("GU3",1,xFilial("GU3")+GWU->GWU_CDTRP,"GU3_NRCID")
			Else
				// Ultimo trecho
				If !Empty(GW1->GW1_ENTNRC) .AND. GW1->GW1_ENTNRC != PADR("0",50)
					// Se a cidade de entrega do documento foi informada, esta sera a cidade de destino
					cCidDest := GW1->GW1_ENTNRC
				Else
					// Senao assume a cidade destino do destinatario do documento
					cCidDest := Posicione("GU3",1,xFilial("GU3")+GW1->GW1_CDDEST,"GU3_NRCID")
				EndIf
			EndIf
		EndIf
		GWU->(dbgoTo(nRecTRE))
		aAdd(aTre,cSeq+cOrigem+cCidDest+If(Empty(GWU->GWU_CDTRP),GWN->GWN_CDTRP,GWU->GWU_CDTRP))
	EndIf
	
	RestArea(aAreaGW1)
	RestArea(aAreaGWU)
	
Return aTre

/*--------------------------------------------------------------------*/
/*/{Protheus.doc} GFEWSSIMULATION
Realiza a simulação de frete via WebService. 

@param cOrigem	Origem dos dados (PD4000
@param aParamSim	Array com os parâmetros de simulação
@param aDadosGW1	Array com os dados do cabeçalho da nota
@param aDadosGW8	Array com os itens da nota
@param aDadosGWU	Array com os trechos da nota

@author Israel Alcantara Possoli
@since 20/08/2013
@version 1.8
/*/
/*--------------------------------------------------------------------*/
Function GFEWSSIMULATION(cOrigem, aParamSim, aDadosGW1, aDadosGW8, aDadosGWU)
	Local cWsReturn 	:= ""
	Local nI
	Local lLog 		:= IIF(SuperGetMv("MV_LOGCALC",,'1') == '2',.F., .T.)
	Local aAgrFrt   	:= {}	// Agrupadores de frete
	Local aDocCarg 	:= {}	// Documento de carga
	Local aItDoc 		:= {}		// Itens do Documento
	Local aTrchDoc 	:= {}	// Trechos
	Local cErroSim
	Local cNrCidd
	Local cNmCidd
	Local cUfd
	Local cCdClFr
	Local cDescTrechos 	:= ""
	Local nTrechosPago 	:= 0
	Local nTimeCalc 		:= 0		// Tempo da simulação da rotina calculo de frete
	Local lConsNeg
	
	Private cTRBCCF, cTRBITE, cTRBTRE, cTRBTCF, cTRBUNC, cTRBDOC, cTRBAGRU, cTRBSIM    //variaveis utilizadas na rotina de calculo de frete
	Private aTRBUNC  := {}
	Private aTRBTCF  := {}
	Private aTRBCCF3 := {}
	Private lTabTemp := .F.
	Private aTRBGRB
	Private aTRBSIM
	Private idpGRU 	:= 1 // posição do array de agrupamento cTRBAGRU
	Private idxGRU 	:= 1 // Indice da array de agrupamento cTRBAGRU
	Private _aCmpGRU 	:= {"NRAGRU",;	//Numero do Agrupador
						 	"CDTRP" ,;	//Transportador
						 	"CDTPVC",;	//Tipo de Veiculo
						 	"CDCLFR",;	//Classificacao de Frete
						 	"CDTPOP",;	//Tipo de Operacao
						 	"DISTAN",;	//Distancia Percorrida
						 	"NRCIDD",;	//Cidade Destino
						 	"CEPD"  ,;	//CEP Destino
						 	"ERRO"  }	//Parametro criado para verificação de erro no momento da montagem do cálculo do romaneio	
	Private idpUNC 	:= 1
	Private idxUNC 	:= 1
	Private _aCmpUNC 	:= {"NRCALC",; // 1
						 	"TIPO"  ,; // 2
						 	"FINALI",; // 3
						 	"DTPREN",; // 4
						 	"HRPREN",; // 5
						 	"TPTRIB",; // 6
						 	"BASICM",; // 7
						 	"PCICMS",; // 8
						 	"VLICMS",; // 9
						 	"ICMRET",; // 10
						 	"BASISS",; // 11
						 	"PCISS" ,; // 12
						 	"VLISS" ,; // 13
						 	"BAPICO",; // 14
						 	"VLPIS" ,; // 15
						 	"VLCOFI",; // 16
						 	"PCREIC",; // 17
						 	"VALTAB",; // 18
						 	"NRAGRU",; // 19
						 	"IDFRVI",; // 20
						 	"SEQTRE",; // 21
						 	"CALBAS",; // 22
						 	"ADICIS",; // 23
						 	"CHVGWU",; // 24
						 	"DELETE"}  // 25						 
	Private aTRBTCF
	Private idpTCF 	:= 1 // posição do array cTRBTCF
	Private idxTCF 	:= 1 // Indice da array cTRBTCF
	Private _aCmpTCF 	:= {"NRCALC",; //1
						 	"CDCLFR",; //2
						 	"CDTPOP",; //3
						 	"SEQ"   ,; //4
						 	"DTVIGE",; //5
						 	"ITEM"  ,; //6
						 	"CDTRP" ,; //7
						 	"NRTAB" ,; //8
						 	"NRNEG" ,; //9
						 	"CDFXTV",; //10
						 	"CDTPVC",; //11
						 	"NRROTA",; //12
						 	"QTCALC",; //13
						 	"QTDE"  ,; //14
						 	"PESOR" ,; //15
						 	"PESCUB",; //16
						 	"QTDALT",; //17
						 	"VALOR" ,; //18
						 	"VOLUME",; //19
						 	"NRGRUP",; //20
						 	"CDEMIT",; //21
						 	"PEDROM",; //22
						 	"PESPED",; //23
						 	"PRAZO" ,;  //24
						 	"DELETE"}
	Private idpCCF 	:= 1 // posição do array cTRBCCF
	Private idxCCF 	:= 1 // Indice  da array cTRBCCF
	Private _aCmpCCF 	:= {"NRCALC",; // 1
							"CDCLFR",; // 2
							"CDTPOP",; // 3
							"SEQ"   ,; // 4
							"CDCOMP",; // 5
							"CATVAL",; // 6
							"QTDE"  ,; // 7
							"VALOR" ,; // 8
							"TOTFRE",; // 9
							"BASIMP",; // 10
							"BAPICO",; // 11
							"FREMIN",; // 12
							"IDMIN" ,; // 13
							"VLFRMI",; // 14
							"DELETE"}  // 15												 
	Private aTRBTRE	:= {} 	// Indice 1
	Private idpTRE 	:= 1  	// Posição do array cTRBTRE
	Private idxTRE 	:= 1  	// Indice  da array cTRBTRE
	Private _aCmpTRE 	:= {"EMISDC",; // 1
							"SERDC" ,; // 2
							"NRDC"  ,; // 3
							"CDTPDC",; // 4
							"SEQ"   ,; // 5
							"CDTRP" ,; // 6
							"NRCIDD",; // 7
							"CDTPVC",; // 8
							"PAGAR" ,; // 9
							"ORIGEM",; // 10
							"DESTIN",; // 11
							"NRGRUP",; // 12
							"NRCALC",; // 13
							"DELETE"}  // 14
	
	If cOrigem == "PD4000" .OR. cOrigem == "CUSTOM"
		// Estrutura aParamSim
		//	[1] GWN_CDTPVC
		//	[2] GWN_CDCLFR
		//	[3] GWN_CDTPOP
		//	[4] Considera tabelas em negociação (Opcional, suavizar caso não seja passado como parâmetro)
		
		// Validação do tipo de veículo
		If !dbFind("GV3", aParamSim[1])
			cWsReturn := GFEWSRetError("Código '" + cValToChar(aParamSim[1]) + "' do tipo de veículo inválido.", "WSGFE:SIMULATION")
			
			Return(cWsReturn)
		EndIf
		
		// Validação da classificação de frete
		If !dbFind("GUB", aParamSim[2])
			cWsReturn := GFEWSRetError("Código '" + cValToChar(aParamSim[2]) + "' da classificação de frete inválido.", "WSGFE:SIMULATION")
			
			Return(cWsReturn)
		EndIf
		
		// Validação da classificação de frete
		If !dbFind("GV4", aParamSim[3])
			cWsReturn := GFEWSRetError("Código '" + cValToChar(aParamSim[3]) + "' do tipo de operação inválido.", "WSGFE:SIMULATION")
			
			Return(cWsReturn)
		EndIf
		
		// Se não for informado parâmetro, considerará tabelas com e sem negociação
		If Len(aParamSim) <= 3			
			Aadd(aParamSim, '1')
		EndIf
		
		IIf(aParamSim[4] == '1', lConsNeg := .T., lConsNeg := .F.) 
		
		// Busca a classificação de frete padrão caso não seja recebida pelos parâmetros
		cCdClFr := aParamSim[2]
		
		If Empty(cCdClFr)
			cCdClFr := SuperGetMv("MV_CDCLFR",.F.,"")
		EndIf
		
		If Empty(cCdClFr)
			cWsReturn := GFEWSRetError("Classificação de Frete não informada. Verifique o parâmetro MV_CDCLFR no Frete Embarcador.", "WSGFE:SIMULATION")
			
			Return(cWsReturn)
		EndIf
		
		GFETraceVerbose(GFETraceCfg(), "[WSGFE:SIMULATION] aAgrFrt:")
		AAdd(aAgrFrt, {;
			GetValue("99999999"	 , "GWN_NRROM")	,;  // GWN_NRROM
			GetValue(""		   	 , "GWN_CDTRP")	,;  // GWN_CDTRP
			GetValue(aParamSim[1] , "GWN_CDTPVC"),;	// GWN_CDTPVC
			GetValue(cCdClFr		 , "GWN_CDCLFR"),; 	// GWN_CDCLFR
			GetValue(aParamSim[3] , "GWN_CDTPOP"),;	// GWN_CDTPOP
			0					 ,;     					// GWN_DISTAN
			PADR("",TamSx3("GWN_NRCIDD")[1]),;   		// GWN_NRCIDD
			PADR("",8)					 ,;   				// GWN_CEPD
			"0"					 ,;							// Erro
		})
			
		// Estrutura aDadosGW1 
		// [1] GW1_EMISDC 
		// [2] GW1_SERDC 
		// [3] GW1_NRDC  
		// [4] GW1_CDTPDC
		// [5] GW1_CDREM 
		// [6] GW1_CDDEST
		// [7] GW1_ENTEND
		// [8] GW1_ENTBAI
		// [9] GW1_ENTNRC
		// [10] GW1_ENTCEP
		// [11] GW1_NRREG 
		// [12] GW1_TPFRET
		// [13] GW1_ICMSDC
		// [14] GW1_USO   
		// [15] GW1_CARREG
		// [16] GW1_ENTCID
		// [17] GW1_ENTUF			 
				
		// Define o código da cidade a ser utilizado na simulação		
		cNrCidd := AllTrim(Upper(aDadosGW1[9]))
		cNmCidd := AllTrim(Upper(aDadosGW1[16]))
		cUfd	:= AllTrim(Upper(aDadosGW1[17]))
		
		dbSelectArea("GU7")
		dbSetOrder(1)
		If Empty(cNrCidd) .Or. !GU7->(dbSeek(xFilial("GU7") + cNrCidd))
			If !Empty(cNmCidd) .And. !Empty(cUfd)
				dbSetOrder(3)
				If dbSeek(xFilial("GU7") + PadR(cNmCidd, TamSx3("GU7_NMCID")[1]) + PadR(cUfd, TamSx3("GU7_CDUF")[1]))
					cNrCidd := GU7->GU7_NRCID	
				Else
					cWsReturn := GFEWSRetError("Cidade '" + cNmCidd + "/" + cUfd + "' não encontrada no cadastro de cidade do Frete Embarcador.", "WSGFE:SIMULATION")
					
					Return(cWsReturn)
				EndIf
			EndIf
			
			If Empty(cNrCidd)
				cWsReturn := GFEWSRetError("Cidade de entrega não informada.", "WSGFE:SIMULATION")
					
				Return(cWsReturn)
			EndIf
		EndIf
		
		// Validação do código do tipo de documento de carga
		If !dbFind("GV5", aDadosGW1[4], .F.)
			cWsReturn := GFEWSRetError("Código do tipo do Documento de Carga inválido.", "WSGFE:SIMULATION")
			
			Return(cWsReturn)
		EndIf
		
		GFETraceVerbose(GFETraceCfg(), "[WSGFE:SIMULATION] aDocCarg:")
		aAdd(aDocCarg, {;
			GetValue(aDadosGW1[1] , "GW1_EMISDC"),;	// GW1_EMISDC
			GetValue(aDadosGW1[2] , "GW1_SERDC") ,; 	// GW1_SERDC
			GetValue(aDadosGW1[3] , "GW1_NRDC")  ,; 	// GW1_NRDC
			GetValue(aDadosGW1[4] , "GW1_CDTPDC"),; 	// GW1_CDTPDC
			GetValue(aDadosGW1[5] , "GW1_CDREM") ,; 	// GW1_CDREM
			GetValue(aDadosGW1[6] , "GW1_CDDEST"),;	// GW1_CDDEST
			GetValue(aDadosGW1[7] , "GW1_ENTEND"),; 	// GW1_ENTEND
			GetValue(aDadosGW1[8] , "GW1_ENTBAI"),; 	// GW1_ENTBAI
			GetValue(cNrCidd 	  , "GW1_ENTNRC"),; 		// GW1_ENTNRC
			GetValue(aDadosGW1[10], "GW1_ENTCEP"),; 	// GW1_ENTCEP
			GetValue(aDadosGW1[11], "GW1_NRREG") ,; 	// GW1_NRREG
			GetValue(aDadosGW1[12], "GW1_TPFRET"),; 	// GW1_TPFRET - Tipo de Frete
			GetValue(aDadosGW1[13], "GW1_ICMSDC"),; 	// GW1_ICMSDC - ICMS?
			GetValue(aDadosGW1[14], "GW1_USO")   ,; 	// GW1_USO - Finalidade da mercadoria
			GetValue(aDadosGW1[15], "GW1_CARREG"),; 	// GW1_CARREG - Número do carregamento
			GetValue("99999999"   , "GW1_NRROM") ,; 	// GW1_NRROM - Numero do Agrupador
			1			 						  ; 		// GW1_QTUNI ou GW1_QTVOL - Quantidade de Unitizadores ou qtde de volumes do documento de carga
		})

		// Estrutura aDadosGW8
		// [1] GW8_ITEM  
		// [2] GW8_CDCLFR
		// [3] GW8_QTDE  
		// [4] GW8_PESOR 
		// [5] GW8_PESOC 
		// [6] GW8_VALOR 
		// [7] GW8_VOLUME
		
		GFETraceVerbose(GFETraceCfg(), "[WSGFE:SIMULATION] aItDoc:")
		For nI := 1 To Len(aDadosGW8)
			GFETraceVerbose(GFETraceCfg(), "[WSGFE:SIMULATION] #" + cValToChar(nI))
			
			// Trecho responsável por buscar a classificação de frete padrão, caso a mesma não seja preenchida no Datasul
			cCdClFr := aDadosGW8[nI][2]
			
			If Empty(cCdClFr)
				cCdClFr := SuperGetMv("MV_CDCLFR",.F.,"")
			EndIf
		
			aAdd(aItDoc, {;
				GetValue(aDadosGW1[1]	 , "GW8_EMISDC"),;		// GW8_EMISDC
				GetValue(aDadosGW1[2]	 , "GW8_SERDC"),;			// GW8_SERDC
				GetValue(aDadosGW1[3]	 , "GW8_NRDC"),;			// GW8_NRDC
				GetValue(aDadosGW1[4]	 , "GW8_CDTPDC"),;		// GW8_CDTPDC
				GetValue(aDadosGW8[nI][1], "GW8_ITEM"),;			// GW8_ITEM
				GetValue(cCdClFr			 , "GW8_CDCLFR"),;		// GW8_CDCLFR
				SPACE(TamSX3("GW8_TPITEM")[1]),;					// GW8_TPITEM
				GetValue(aDadosGW8[nI][3], "GW8_QTDE", "N"),;		// GW8_QTDE
				GetValue(aDadosGW8[nI][4], "GW8_PESOR", "N"),;	// GW8_PESOR
				GetValue(aDadosGW8[nI][5], "GW8_PESOC", "N"),;	// GW8_PESOC
				0,;														// GW8_QTDALT
				GetValue(aDadosGW8[nI][6], "GW8_VALOR", "N"),;	// GW8_VALOR
				GetValue(aDadosGW8[nI][7], "GW8_VOLUME", "N"),;	// GW8_VOLUME
				"1";													// GW8_TRIBP
			})
		Next
		
		// Estrutura aDadosGWU
		// [1] GWU_SEQ   
		// [2] GWU_CDTRP 
		// [3] GWU_NRCIDD
		// [4] GWU_PAGAR 
		// [5] GWU_NMCIDD
		// [6] GWU_UFD
		
		GFETraceVerbose(GFETraceCfg(), "[WSGFE:SIMULATION] aTrchDoc:")
		For nI := 1 To Len(aDadosGWU)
			GFETraceVerbose(GFETraceCfg(), "[WSGFE:SIMULATION] #" + cValToChar(nI))
		
			// Define o código da cidade a ser utilizado na simulação		
			cNrCidd	:= AllTrim(Upper(aDadosGWU[nI][3]))
			cNmCidd 	:= AllTrim(Upper(aDadosGWU[nI][5]))
			cUfd		:= AllTrim(Upper(aDadosGWU[nI][6]))
			
			dbSelectArea("GU7")
			dbSetOrder(1)
			If Empty(cNrCidd) .OR. !GU7->(dbSeek(xFilial("GU7") + cNrCidd))
				If !Empty(cNmCidd) .And. !Empty(cUfd)
					dbSetOrder(3)
					If dbSeek(xFilial("GU7") + PadR(cNmCidd, TamSx3("GU7_NMCID")[1]) + PadR(cUfd, TamSx3("GU7_CDUF")[1]))
						cNrCidd := GU7->GU7_NRCID	
					Else
						cWsReturn := GFEWSRetError("Cidade '" + cNmCidd + "/" + cUfd + "' não encontrada no cadastro de cidade do Frete Embarcador para o trecho: " + cValToChar(nI), "WSGFE:SIMULATION")
						
						Return(cWsReturn)
					EndIf
				EndIf
				
				If Empty(cNrCidd)
					cWsReturn := GFEWSRetError("Cidade de entrega não informada.", "WSGFE:SIMULATION")
						
					Return(cWsReturn)
				EndIf
			EndIf
		
			aAdd(aTrchDoc, {;
				GetValue(aDadosGW1[1]    , "GWU_EMISDC"),;	// GWU_EMISDC
				GetValue(aDadosGW1[2]    , "GWU_SERDC")	,;	// GWU_SERDC
				GetValue(aDadosGW1[3]    , "GWU_NRDC")	,;		// GW8_NRDC
				GetValue(aDadosGW1[4]    , "GWU_CDTPDC"),;	// GWU_CDTPDC
				GetValue(aDadosGWU[nI][1], "GWU_SEQ")	,;		// GWU_SEQ
				GetValue(aDadosGWU[nI][2], "GWU_CDTRP")	,;	// GWU_CDTRP
				GetValue(aDadosGWU[nI][3], "GWU_NRCIDD"),;	// GWU_NRCIDD
				SPACE(TamSX3("GWU_CDTPVC")[1])			,;		// GWU_CDTPVC
				GetValue(aDadosGWU[nI][4], "GWU_PAGAR") ;		// GWU_PAGAR				
			})			
			
			cDescTrechos += "[#" + cValToChar(nI) + ", Transp: " + aDadosGWU[nI][2] + ", Destino: " + aDadosGWU[nI][3] + " (" + aDadosGWU[nI][5] + "/" + aDadosGWU[nI][6] + ") " + Iif(aTrchDoc[nI, 9] == "1", "PAGO", "NÃO PAGO") + "] "
			
			If aTrchDoc[nI, 9] == "1" // GWU_PAGAR
				nTrechosPago++
			EndIf
		Next		
	EndIf
	
	// Não realiza o cálculo caso não exista nenhum trecho pago
	If nTrechosPago == 0
		cWsReturn := GFEWSRetError("Nenhum trecho a ser pago, verificar o campo Cidade Cif.", "WSGFE:SIMULATION")
					
		Return(cWsReturn)
	EndIf
	
	nTimeCalc := SECONDS()
	
	aRet := GFECLCFRT(aAgrFrt, aDocCarg, aTrchDoc, aItDoc,,.F., 0,,lConsNeg,/*iTpSimul*/,/*lCalcLote*/, /*lHideProgress*/, lLog, /*lServ*/)
	
	GFETrace(GFETraceCfg(), "[WSGFE:SIMULATION] [" + cOrigem + "] Emissor: " + AllTrim(aDocCarg[1, 1]) + ", Trechos: " + cDescTrechos + " [Tempo total da simulação: " + PrintElapsed(nTimeCalc) + "]")
	
	If aRet[1]
		aTRBGRB 	:= aRet[05]
		aTRBTCF 	:= aRet[06]
		lTabTemp	:= aRet[07]
		aTRBUNC		:= aRet[08]
		aTRBTRE		:= aRet[09]
		aTRBCCF3	:= aRet[10]
		aTRBSIM		:= aRet[11]
		
		cWsReturn := Sim_GeraMsgRetorno(cOrigem)
				
	Else
		cErroSim := GFERomErro(aRet[3], "99999999")
		cWsReturn := GFEWSRetError(cErroSim)
	EndIf
	
	If lTabTemp
		GFEDelTab(cTRBTCF)
		GFEDelTab(cTRBUNC)
		GFEDelTab(cTRBTRE)
		GFEDelTab(cTRBCCF)
		GFEDelTab(cTRBDOC)
		GFEDelTab(cTRBAGRU)
		GFEDelTab(cTRBSIM)
	Else
		IIF(aTRBTCF == NIL,,aSize(aTRBTCF, 0))
		IIF(aTRBUNC == NIL,,aSize(aTRBUNC, 0))
		IIF(aTRBTRE == NIL,,aSize(aTRBTRE, 0))
		IIF(aTRBCCF3== NIL,,aSize(aTRBCCF3,0))
		IIF(aTRBSIM == NIL,,aSize(aTRBSIM ,0))
		aTRBTCF := Nil
		aTRBUNC := Nil
		aTRBTRE := Nil
		aTRBCCF3:= Nil
		aTRBSIM := Nil
	EndIf
	
	// Os Grupos de Entrega sempre são controlados por array,
	// mesmo quando o cálculo é parametrizado para ser por tabtemp
	IIF(aTRBGRB ==NIL,,aSize(aTRBGRB, 0))
	aTRBGRB := Nil
	
	GFETraceVerbose(GFETraceCfg(), "[WSGFE:SIMULATION] Mensagem de retorno: " + cWsReturn)
	
Return(cWsReturn)

// Retorna o valor de um determinado campo, fazendo os tratamentos necessários
// com o dicionário de dados e tipo de valor.
Static Function GetValue(cValue, cCampo, cTipo)
	Default cTipo := "C"
	Default cCampo := ""
	
	GFETraceVerbose(GFETraceCfg(), "[WSGFE:SIMULATION]   > " + cCampo + " = " + AllTrim(cValToChar(cValue)))
	
	If Empty(cCampo)
		Return cValue
	EndIf
	
	If cTipo == "C"
		Return PadR(cValue, TamSX3(cCampo)[1])
	ElseIf cTipo == "N"
		Return Val(AllTrim(cValue))
	EndIf
Return(cValue)

/*--------------------------------------------------------------------*/
/* Sim_GeraMsgRetorno
Uso Iterno
Gera a mensagem de retorno da simulação, com base nas informações 
do cálculo de frete


@author Israel Alcantara Possoli
@since 21/08/2013
@version 1.8
*/
/*--------------------------------------------------------------------*/
Static Function Sim_GeraMsgRetorno(cOrigem)
	Local cRetorno := ".T." + SEP_GROUP
	Local cComponentes := ""
	Local cCompName
	Local cCompCat
	Local nCompValor
	Local cRotaOri, cRotaDest
	Local cPrevisaoDias
	Local nValorFrete
	Local aUniCalc := {}
	Local cSelTabFrt := SUPERGETMV("MV_ESCTBAT",.F.,"1") // Escolha da negociação
	Local nIdTrbUnc, nIdMelhorNeg
	Local nI, nJ
	Local cNrCalc
	LOcal dDtPrEn
	
	/* Totaliza o valor do frete para cada unidade de cálculo */
	GFEXFB_1AREA(lTabTemp , cTRBUNC, @aTRBUNC) // dbSelectArea(cTRBUNC)
	GFEXFB_BORDER(lTabTemp, cTRBUNC, 01, 6) // dbSetOrder(1)
	GFEXFB_2TOP(lTabTemp  , cTRBUNC, @aTRBUNC, 6) // dbGoTop()
	
	While !GFEXFB_3EOF(lTabTemp, cTRBUNC, @aTRBUNC, 6) // ((cTRBUNC)->(Eof()))
		cNrCalc := GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC, 6, "NRCALC")
		nTotFrete := 0
		
		GFEXFB_1AREA(lTabTemp, cTRBTCF, @aTRBTCF) // dbSelectArea(cTRBTCF)
		GFEXFB_BORDER(lTabTemp,cTRBTCF,01,5) // dbSetOrder(1)
		If GFEXFB_CSEEK(lTabTemp, cTRBTCF, @aTRBTCF, 5, {cNrCalc}) // dbSeek((cTRBUNC)->NRCALC)
			GFEXFB_1AREA(lTabTemp, cTRBCCF, @aTRBCCF3) // dbSelectArea(cTRBCCF)
			GFEXFB_BORDER(lTabTemp, cTRBCCF, 03, 9) // dbSetOrder(3)
			If GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF3, 9, {cNrCalc}) // dbSeek()
				While !GFEXFB_3EOF(lTabTemp, cTRBCCF, @aTRBCCF3, 9) .AND. ;
						GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF3, 9,"NRCALC") == cNrCalc
				       
					cCompCat	:= GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF3, 9,"CATVAL")
					cCompName	:= AllTrim(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF3, 9,"CDCOMP"))
					nCompValor	:= GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF3, 9,"VALOR")
				       
					IF !Empty(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF3, 9,"CDCLFR") + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF3, 9,"CDTPOP")) .AND. GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF3, 9,"TOTFRE") == "1"
						cComponentes += cNrCalc + SEP_FIELDS + cCompName + SEP_FIELDS + cCompCat + SEP_FIELDS + cValToChar(nCompValor) + SEP_RECORDS
						nTotFrete := nTotFrete + nCompValor
					ElseIf Empty(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF3, 9,"CDCLFR") + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF3, 9,"CDTPOP")) .AND. GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF3, 9,"TOTFRE") == "1"
						cComponentes += cNrCalc + SEP_FIELDS + cCompName + SEP_FIELDS + cCompCat + SEP_FIELDS + cValToChar(nCompValor) + SEP_RECORDS
						nTotFrete := nTotFrete + nCompValor
					EndIf
				    
					GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF3) // dbSelectArea(cTRBCCF)
					GFEXFB_8SKIP(lTabTemp, cTRBCCF, 9) // dbSkip()
				EndDo
			EndIf
		EndIf
		 
		aAdd(aUniCalc, {cNrCalc, nTotFrete, GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC, 6, "DTPREN"), .F. })
		
	
		GFEXFB_1AREA(lTabTemp, cTRBUNC, @aTRBUNC) // dbSelectArea(cTRBUNC)
		GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) // dbSkip()
	EndDo
	
	If Len(aUniCalc) < 1
		cWsReturn := GFEWSRetError("Erro no resultado da simulação (COD 01). Verifique o arquivo de log do cálculo no GFE.", "WSGFE:SIMULATION")
		Return(cRetorno)
	EndIf
	
	// Define qual a melhor negociação
	nIdMelhorNeg := 1
	For nI := 1 To Len(aUniCalc)
		If cSelTabFrt == "1"	// Menor Valor
			If aUniCalc[nI][2] < aUniCalc[nIdMelhorNeg][2]
				nIdMelhorNeg := nI
			EndIf
		ElseIf cSelTabFrt == "2"	// Menor Prazo
			If !Empty(aUniCalc[nI][3])
				If Empty(aUniCalc[nIdMelhorNeg][3])
					nIdMelhorNeg := nI
				EndIf
				
				If aUniCalc[nI][3] < aUniCalc[nIdMelhorNeg][3]
					nIdMelhorNeg := nI
				EndIf
			EndIf
		EndIf
	Next
	aUniCalc[nIdMelhorNeg][4] := .T.
	
	If cOrigem = "PD4000" .OR. cOrigem = "CUSTOM"
		GFEXFB_1AREA(lTabTemp , cTRBUNC, @aTRBUNC)
		GFEXFB_BORDER(lTabTemp, cTRBUNC, 01, 6)
		GFEXFB_2TOP(lTabTemp  , cTRBUNC, @aTRBUNC, 6)
		
		While !GFEXFB_3EOF(lTabTemp, cTRBUNC, @aTRBUNC, 6)
			cNrCalc := GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC, 6, "NRCALC")
			
			nIdTrbUnc 	:= aScan(aUniCalc, {|x| x[1] == cNrCalc})
			If nIdTrbUnc == 0
				cWsReturn := GFEWSRetError("Erro no resultado da simulação (COD 02). Não foi possível obter os dados da unidade de cálculo da simulação.", "WSGFE:SIMULATION")
				Return(cRetorno)
			EndIF
			
			AddMsg(@cRetorno, "NRCALC", cNrCalc)
			AddMsg(@cRetorno, "MELHOR_NEG", IIf(aUniCalc[nIdTrbUnc][4], "T", "F"))
			AddMsg(@cRetorno, "SEQTRE", GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC, 6, "SEQTRE"))
						
			GFEXFB_1AREA(lTabTemp ,cTRBTRE, @aTRBTRE)
			GFEXFB_BORDER(lTabTemp,cTRBTRE, 01, 7)
			If !GFEXFB_CSEEK(lTabTemp, cTRBTRE, @aTRBTRE, 7,{cNrCalc})
				If !GFEXFB_CSEEK(lTabTemp, cTRBTRE, @aTRBTRE, 7,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC, 6,"CALBAS")})
					cWsReturn := GFEWSRetError("Erro no resultado da simulação (COD 03). Verifique o arquivo de log do cálculo no GFE.", "WSGFE:SIMULATION")
					Return(cRetorno)
				EndIf
			EndIf
			
			GFEXFB_1AREA(lTabTemp ,cTRBTCF, @aTRBTCF) // dbSelectArea(cTRBTCF)
			GFEXFB_BORDER(lTabTemp,cTRBTCF, 01, 5) // dbSetOrder(1)
			If !GFEXFB_CSEEK(lTabTemp, cTRBTCF, @aTRBTCF, 5, {cNrCalc}) // dbSeek( Alltrim((cTRBCal01)->NRCALC) )
				cWsReturn := GFEWSRetError("Erro no resultado da simulação (COD 04). Verifique o arquivo de log do cálculo no GFE.", "WSGFE:SIMULATION")
				Return(cRetorno)
			EndIf
					
			AddMsg(@cRetorno, "CDTRP", GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF, 5, "CDTRP"))
			AddMsg(@cRetorno, "NRTAB", GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF, 5, "NRTAB"))
			
			cRotaOri  := AllTrim(POSICIONE("GU7",1,XFILIAL("GU7")+GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE, 7, "ORIGEM"),"GU7_NMCID"))
			cRotaDest := AllTrim(POSICIONE("GU7",1,XFILIAL("GU7")+GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE, 7, "DESTIN"),"GU7_NMCID"))
						
			AddMsg(@cRetorno, "ROTA_ORIGEM", cRotaOri)
			AddMsg(@cRetorno, "ROTA_DESTINO", cRotaDest)
			AddMsg(@cRetorno, "NR_ROTA", GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF, 5, "NRROTA"))
			AddMsg(@cRetorno, "DS_ROTA", cRotaOri + " x " + cRotaDest)
			
			dDtPrEn := GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC, 6, "DTPREN")
			AddMsg(@cRetorno, "PREVISAO_ENT", DTOC(dDtPrEn))
			
			cPrevisaoDias := ""
			If !Empty(dDtPrEn)
				If dDtPrEn > DATE()
					cPrevisaoDias := cValToChar(dDtPrEn - DATE())
				Else
					cPrevisaoDias := cValToChar(DATE() - dDtPrEn)
				EndIf
			EndIf
			
			AddMsg(@cRetorno, "PREVISAO_DIAS"  , cPrevisaoDias)
			AddMsg(@cRetorno, "VALOR_FRETE"    , cValToChar(aUniCalc[nIdTrbUnc][2]))
			AddMsg(@cRetorno, "VALOR_FRETECOMB", cValToChar(aUniCalc[nIdTrbUnc][2]))
			
			AddMsg(@cRetorno, "TIPO_VEICULO"   , GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF, 5, "CDTPVC"))
			AddMsg(@cRetorno, "TIPO_OPERACAO"  , GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF, 5, "CDTPOP"))
			AddMsg(@cRetorno, "CLASS_FRETE"    , GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF, 5, "CDCLFR"))
			AddMsg(@cRetorno, "DT_VALIDADE"    , DTOC(GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF, 5, "DTVIGE")))
			
			cRetorno := cRetorno + SEP_RECORDS
			
			GFEXFB_1AREA(lTabTemp, cTRBUNC, @aTRBUNC)
			GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6)
		EndDo		
	EndIf
		
	// Componentes de Frete
	cRetorno += SEP_GROUP + cComponentes

Return(cRetorno)

// Função Adiciona dados na variável 'cVar'  fazendo os tratamentos e adicionando separador
Static Function AddMsg(cVar, cCampo, cValue)
	
	cVar := cVar + AllTrim(cValue) + SEP_FIELDS
Return

/* dbFind
Verifica se um determinado código de registro existe
Uso Iterno

lEmpty (.T.) Permite ou não o código estar em branco

@author 
@since 21/08/2013
@version 1.8
*/
Static Function dbFind(cTable, cCodigo, lEmpty)
	Default lEmpty := .T.
	
	// Código em branco - Permite
	If lEmpty .AND. Empty(cCodigo)
		Return .T.
	EndIf
	
	// Código em branco - Não Permite
	If !lEmpty .AND. Empty(cCodigo)
		Return .F.
	EndIf
	
	// Código contém valor - Verifica se existe
	dbSelectArea(cTable)
	dbSetOrder(1)
Return dbSeek(xFilial(cTable) + cCodigo)

/*----------------------------------------------------------------------------
PrintElapsed
Retorna o tempo decorrido com base em um tempo inicial e o tempo atual
----------------------------------------------------------------------------*/
Static Function PrintElapsed(nTempoIni)
	Local nTempoTotal
	Local cRet := ""

	nTempoTotal := SECONDS() - nTempoIni

	If nTempoTotal > 60
		cRet := cValToChar(NoRound(nTempoTotal / 60, 1)) + " Minutos"
	Else
		cRet := cValToChar(NoRound(nTempoTotal, 1)) + " Segundos"
	EndIf

Return(cRet)

//--------------------------------------------------------------------
/*/{Protheus.doc} GFEWSRetError
Gera a mensagem de retorno de erro do WebService, com geração de log

@param  cError		Mensagem de erro a ser retornada
@param  cFunction   Nome da função do WebService que causou a exceção (Opcional)
@param  lEncode   	Codifica a mensagem em Base64 (Opcional). Default: .F.
@param  lLog   		Gera log do erro (De acordo com o configurado no GFETrace) (Opcional). Default: .T.


@author Israel A Possoli
@since 15/01/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEWSRetError(cError, cFunction, lEncode, lLog)
	Local cRet
	Default lEncode 	:= .F.
	Default lLog 		:= .T.
	Default cFunction	:= ""
	
	If !Empty(cFunction)
		cFunction := "[" + cFunction + "]"
	EndIf
	
	If lLog
		GFETraceErro(GFETraceCfg(), cFunction + " ** " + cError)
	EndIf
	
	cRet := ".F." + SEP_GROUP + cError
	
	If (lEncode)
		cRet := Encode64(cRet)
	EndIF

Return (cRet)