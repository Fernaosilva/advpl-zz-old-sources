#INCLUDE "mntw020.ch"
#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

#DEFINE _nVERSAO 16 //Versao do fonte

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTW020
Programa para exportar dados para gerar workflow com alerta de Ordem
de servico preventiva a vencer com base no campo de tolerancia no
arquivo STF.

@type function

@source MNTW020.prx

@author Ricardo Dal Ponte
@since 28/11/2006

	Nota: Atualizado para utilização da função de envio de workflow
	NGSendMail() pois o antigo processo TMailMessage() estava gerando
	problemas recorrentes.
	@author Rodrigo Luan Backes
	@since 01/09/2016
	S.S.: 028780

@sample MNTW020()

@return Lógico
/*/
//---------------------------------------------------------------------
Function MNTW020(aParam)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Armazena variaveis p/ devolucao (NGRIGHTCLICK)                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Local bKeyF9
	Local bKeyF10
	Local bKeyF11
	Local bKeyF12
	Local aOldMenu		:= {}
	Local aNGCAD02		:= {}

	Private asMenu
	Private dDATATEM
	Private dDATACON
	Private cNgMntRh	:= "" //AllTrim(SuperGetMV("MV_NGMNTRH"))
	Private aOrdensSTJ	:= {}
	Private aMotivoSTJ	:= {}

	Private dDtProxMan
	Private nQtdAVcto	:= 0
	private lAMBIE		:= .F.
	private cIniFile	:= GetAdv97()
	Private cEmail		:= ""
	Private cARQ1		:= ""
	Private aVETINR		:= {}

	private cCodEmp		:= ""
	private cCodFil		:= ""

	Private lSchedule	:= Type("oMainWnd")=="O"

	Private lUPD87 := .T.

	Default aParam		:= {}

	bKeyF9  := SetKey(VK_F9)
	bKeyF10 := SetKey(VK_F10)
	bKeyF11 := SetKey(VK_F11)
	bKeyF12 := SetKey(VK_F12)

	SetKey( VK_F9, { | | NGVersao( "MNTW020" , 4 ) } )
	SETKEY(VK_F10,Nil)
	SETKEY(VK_F11,Nil)
	SETKEY(VK_F12,Nil)

	aNGCAD02 :={;
		IIf(Type("aCHOICE"		) == "A",ACLONE(aCHOICE)  ,{}),;
		IIf(Type("aVARNAO"		) == "A",ACLONE(aVARNAO)  ,{}),;
		IIf(Type("aGETNAO"		) == "A",ACLONE(aGETNAO)  ,{}),;
		IIf(Type("cGETWHILE"	) == "C",cGETWHILE,NIL)   ,;
		IIf(Type("cGETMAKE"		) == "C",cGETMAKE ,NIL)   ,;
		IIf(Type("cGETKEY"		) == "C",cGETKEY  ,NIL)   ,;
		IIf(Type("cGETALIAS"	) == "C",cGETALIAS,NIL)   ,;
		IIf(Type("cTUDOOK"		) == "C",cTUDOOK  ,NIL)   ,;
		IIf(Type("cLINOK"		) == "C",cLINOK   ,NIL)   ,;
		IIf(Type("aRELAC"		) == "A",ACLONE(aRELAC)   ,{}),;
		IIf(Type("aCHKDEL"		) == "A",ACLONE(aCHKDEL)  ,{}),;
		IIf(Type("bngGRAVA"		) == "A",ACLONE(bngGRAVA) ,{}),;
		IIf(Type("aNGBUTTON"	) == "A",ACLONE(aNGBUTTON),{})}

	If cCodEmp == '-1' .OR. cCodFil == '-1'
		cEcho := MsgUserLog(STR0005,STR0006)  //"Configuração invalida de Filial"###"Verificar Empresa/Filial nos Jobs"
		conout(cEcho)
		MNTW020Ret(bKeyF9,bKeyF10,bKeyF11,bKeyF12,aOldMenu,aNGCAD02)
		Return .F.
	Endif

	//Abre tabelas necessarias
	If !lSchedule

		lAMBIE  := .T.
		cCodEmp := aParam[Len(aParam)-3] //"Empresa"
		cCodFil := aParam[Len(aParam)-2] //"Filial"

		conout(STR0003+cCodEmp) //"Empresa: "
		conout(STR0004+cCodFil) //"Filial.: "
		conout(" ")

		RPCSetType(3)

		//Abre empresa/filial/modulo/arquivos
		RPCSetEnv(cCodEmp,cCodFil,"","","MNT","",{"ST9"})

		lUPD87 := NGCADICBASE("TSK_TIPUSE","A","TSK",.F.)

		aOldMenu := ACLONE(asMenu)
		asMenu   := NGRIGHTCLICK("MNTW020")

		Processa({ || MNTW020TRB()})

		DbSelectArea("TRB")
		DbGotop()
		If RecCount() <= 0
			//Deleta o arquivo temporario fisicamente
			NGDELETRB("TRB",cARQ1)
			MNTW020Ret(bKeyF9,bKeyF10,bKeyF11,bKeyF12,aOldMenu,aNGCAD02)
			return .F.
		Endif

		//Faz a chamada da funcao para inciar o processo de exportacao dos dados
		conout(" ")
		conout(STR0007) //"Iniciando o Workflow"
		conout("=======================================================")
		conout(STR0008+dtoc(MsDate())+STR0009+Time()) //"Data:"###" Hora: "
		Processa({ || MNTW020F()}) //WorkFlow
		conout("=======================================================")
	Else

		lUPD87 := NGCADICBASE("TSK_TIPUSE","A","TSK",.F.)

		aOldMenu := ACLONE(asMenu)
		asMenu   := NGRIGHTCLICK("MNTW020")

		Processa({ || MNTW020TRB()})

		DbSelectArea("TRB")
		DbGotop()
		If RecCount() <= 0
			//Deleta o arquivo temporario fisicamente
			NGDELETRB("TRB",cARQ1)
			MNTW020Ret(bKeyF9,bKeyF10,bKeyF11,bKeyF12,aOldMenu,aNGCAD02)
			return .F.
		Endif

		If ExistBlock("MNTW0201")
			ExecBlock("MNTW0201",.F.,.F.,{aOrdensSTJ,aMotivoSTJ})
		Else
			Processa({ || MNTW020F()}) //WorkFlow
		EndIf
	EndIf

	//Deleta o arquivo temporario fisicamente
	NGDELETRB("TRB",cARQ1)

	MNTW020Ret(bKeyF9,bKeyF10,bKeyF11,bKeyF12,aOldMenu,aNGCAD02)

Return  .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTW020TRB
GERACAO DE ARQUIVO TEMPORARIO

@type function

@source MNTW020.prx

@author Ricardo Dal Ponte
@since 24/11/2006

	Nota: Atualizado para utilização da função de envio de workflow
	NGSendMail() pois o antigo processo TMailMessage() estava gerando
	problemas recorrentes.
	@author Rodrigo Luan Backes
	@since 01/09/2016
	S.S.: 028780

@sample MNTW020TRB()

@return Lógico
/*/
//---------------------------------------------------------------------
Function MNTW020TRB()

	Local aDBF		:= {}
	Local cIndR020	:= ""
	Local nTolera	:= 0
	Local dTolera

	//criacao arquivo temporario
	//----------------------------------------
	aDBF := {{"CODBEM"  ,"C",16,0},;
			{"NOMBEM"  ,"C",40,0},;
			{"CCUSTO"  ,"C",09,0},;
			{"NCUSTO"  ,"C",40,0},;
			{"SERVICO" ,"C",06,0},;
			{"SEQRELA" ,"C",03,0},;
			{"NOMSERV" ,"C",40,0},;
			{"PROXMA"  ,"D",08,0},;
			{"NTOLERA" ,"N",06,0},;
			{"DTOLERA" ,"D",08,0},;
			{"CHAVE"   ,"C",25,0},;
			{"COUNT"   ,"N",12,0}}

	cARQ1 := CriaTrab(aDBF)
	dbUseArea(.T.,,cARQ1,"TRB",.F.)
	cIndR020 := CriaTrab(Nil, .F.)

	IndRegua("TRB",cIndR020,"DTOS(PROXMA)+CODBEM+SERVICO+SEQRELA",,,STR0010) //"Selecionando Registros..."

	dbClearIndex()
	dbSetIndex(cIndR020 + OrdBagExt())

	DbSelectArea("STF")
	DbSetOrder(01)
	DbSeek(xFilial("STF"))
	ProcRegua(RecCount())

	While !Eof() .AND. xFilial("STF") = STF->TF_FILIAL

		IncProc()

		If STF->TF_ATIVO == "N"
			DbSelectArea("STF")
			DbSkip()
			Loop
		EndIf

		If STF->TF_PERIODO == "E"
			DbSelectArea("STF")
			DbSkip()
			Loop
		EndIf

		If ExistBlock("MNTW0203")
			If !ExecBlock("MNTW0203",.F.,.F.)
				DbSelectArea("STF")
				DbSkip()
				Loop
			Endif
		EndIf

		nTolera := 0
		Store Ctod("  /  /  ") To dDATATEM,dDATACON
		dDtProxMan := NGXPROXMAN(STF->TF_CODBEM)
		If STF->TF_TIPACOM $ "TA"
			nTolera := STF->TF_TOLERA
			If STF->TF_TIPACOM = "A" .AND. dDATACON < dDATATEM
				nTolera := If(!Empty(STF->TF_TOLECON),Int(STF->TF_TOLECON / NGSEEK("ST9",STF->TF_CODBEM,1,"T9_VARDIA")),0)
			EndIf
		Else
			If !Empty(STF->TF_TOLECON)
				nTolera := Int(STF->TF_TOLECON / If(STF->TF_TIPACOM = "S",NGSEEK("TPE",STF->TF_CODBEM,1,"TPE_VARDIA"),;
					NGSEEK("ST9",STF->TF_CODBEM,1,"T9_VARDIA")))
			EndIf
		EndIf
		dTolera := dDtProxMan + nTolera
		If (dDtProxMan <= dDataBase)

			DbSelectArea("TRB")
			DbSetOrder(01)
			If !Dbseek(DTOS(dDtProxMan)+STF->TF_CODBEM+STF->TF_SERVICO+STF->TF_SEQRELA)
				TRB->(DbAppend())
				TRB->CODBEM  := STF->TF_CODBEM
				TRB->SERVICO := STF->TF_SERVICO
				TRB->SEQRELA := STF->TF_SEQRELA
				TRB->NOMBEM  := NGSEEK("ST9",STF->TF_CODBEM,1,'T9_NOME')
				TRB->CCUSTO  := NGSEEK("ST9",STF->TF_CODBEM,1,'T9_CCUSTO')
				TRB->NCUSTO  := NGSEEK("CTT",TRB->CCUSTO,1,'CTT_DESC01')
				TRB->NOMSERV := NGSEEK("ST4",STF->TF_SERVICO,1,'T4_NOME')
				TRB->PROXMA  := dDtProxMan
				TRB->NTOLERA := nTolera
				TRB->DTOLERA := dTolera
				TRB->CHAVE   := STF->TF_CODBEM+STF->TF_SERVICO+STF->TF_SEQRELA
			EndIf

			DbSelectArea("STJ")
			DbSetOrder(06)
			dbseek(xFilial("STJ")+"B"+STF->TF_CODBEM+STF->TF_SERVICO+STF->TF_SEQRELA)

			While !Eof() .AND. xFILIAL("STJ") == STF->TF_FILIAL	 	.AND.;
					STJ->TJ_CODBEM  == STF->TF_CODBEM  .AND.;
					STJ->TJ_SERVICO == STF->TF_SERVICO .AND.;
					STJ->TJ_SEQRELA == STF->TF_SEQRELA .AND.;
					STJ->TJ_TIPOOS  == "B"

				nCont := 1
//				If STJ->TJ_DTMPFIM == dDtProxMan
				AADD(aOrdensSTJ,{TRB->CHAVE,STJ->TJ_ORDEM,'1'})

				DbSelectArea("TPL")
				DbSetOrder(01)
				If dbseek(xFilial("TPL")+STJ->TJ_ORDEM)
					While !Eof() .AND. TPL->TPL_FILIAL == xFilial("TPL") .AND. TPL->TPL_ORDEM == STJ->TJ_ORDEM
						AADD(aMotivoSTJ,{STJ->TJ_ORDEM,TPL->TPL_CODMOT+' - '+NGSEEK("TPJ",TPL->TPL_CODMOT,1,'TPJ_DESMOT'),;
							TPL->TPL_DTINIC,TPL->TPL_HOINIC,TPL->TPL_DTFIM,TPL->TPL_HOFIM})
						nCont++
						DbSkip()
					End
				Endif
				aOrdensSTJ[Len(aOrdensSTJ)][3] := Str(nCont)

				DbSelectArea("TRB")
				Reclock("TRB",.F.)
				TRB->COUNT := nCont
				MsUnLock()

				DbSelectArea("STJ")
				dbskip()
			End
		EndIf

		DbSelectArea("STF")
		DbSkip()
	End

Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTW020F
Programa para exportar dados para gerar workflow com alerta de Ordem
de servico atrasada.

@type function

@source MNTW020.prx

@author Ricardo Dal Ponte
@since 24/11/2006

	Nota: Atualizado para utilização da função de envio de workflow
	NGSendMail() pois o antigo processo TMailMessage() estava gerando
	problemas recorrentes.
	@author Rodrigo Luan Backes
	@since 01/09/2016
	S.S.: 028780

@sample MNTW020F()

@return Lógico
/*/
//---------------------------------------------------------------------
Function MNTW020F()

	Local aRegistros	:= {}
	Local nRegs			:= 0

	cNgMntRh			:= AllTrim(SuperGetMV("MV_NGMNTRH"))

	DbSelectArea("TRB")
	DbSetOrder(1)
	ProcRegua(LastRec())

	While !Eof()
		IncProc()
		nRegs++
		AADD(aRegistros,{	TRB->PROXMA ,;
			TRB->CODBEM ,;
			TRB->NOMBEM ,;
			TRB->CCUSTO ,;
			TRB->NCUSTO ,;
			TRB->SERVICO,;
			TRB->NOMSERV,;
			TRB->SEQRELA,;
			TRB->NTOLERA,;
			TRB->DTOLERA,;
			TRB->CHAVE  })

		//faz o envio de workflow a cada 500 registros, quando o volume eh muito grande
		nRegs += TRB->COUNT

		If nRegs == 500
			MNTW20SEND(aRegistros,.F.)
			nRegs := 0
			aRegistros := {}
		EndIf

		DbSelectArea("TRB")
		Dbskip()
	End

	//envio de workflow menor que 500 registros ou a diferenca que ultrapassou 500
	If Len(aRegistros) > 0
		MNTW20SEND(aRegistros,.T.)
	EndIf

Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} W020EMAIL
GERACAO DA LISTA DE EMAILS PARA O WORKFLOW

@type function

@source MNTW020.prx

@author Ricardo Dal Ponte
@since 24/11/2006

	Nota: Atualizado para utilização da função de envio de workflow
	NGSendMail() pois o antigo processo TMailMessage() estava gerando
	problemas recorrentes.
	@author Rodrigo Luan Backes
	@since 01/09/2016
	S.S.: 028780

@sample W020EMAIL()

@return Caractere
/*/
//---------------------------------------------------------------------
Function W020EMAIL(cPrograma)
	Local cEmail :=""
	Local cEmailC:=""

	DbSelectArea("TP0")
	SET FILTER TO TP0->TP0_CODPRO = cPrograma
	DbGotop()
	While !Eof()
		DbSelectArea("TPT")
		SET FILTER TO TPT->TPT_CODGRP = TP0->TP0_CODGRP
		DbGotop()

		While !Eof()
			cCodFun :=TPT->TPT_CODFUN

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

			cEmail := ""

			DbSelectArea("TPT")
			DbSkip()
		End

		DbSelectArea("TP0")
		DbSkip()
	End

	cEmailC := NGEmailTSK(cEmailC,{'1','6'})

	DbSelectArea("TP0")
	Set Filter To

	DbSelectArea("TPT")
	Set Filter To

Return cEmailC

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTW020Ret
Programa para exportar dados para gerar workflow com alerta de
tendencia de falhas de bens.

@type function

@source MNTW020.prx

@author Felipe N. Welter
@since 28/07/2008

	Nota: Atualizado para utilização da função de envio de workflow
	NGSendMail() pois o antigo processo TMailMessage() estava gerando
	problemas recorrentes.
	@author Rodrigo Luan Backes
	@since 01/09/2016
	S.S.: 028780

@sample MNTW020Ret()

@return Lógico
/*/
//---------------------------------------------------------------------
Static Function MNTW020Ret(bKeyF9,bKeyF10,bKeyF11,bKeyF12,aOldMenu,aNGCAD02)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Devolve variaveis armazenadas (NGRIGHTCLICK) 							  	  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SETKEY(VK_F9,bKeyF9)
	SETKEY(VK_F10,bKeyF10)
	SETKEY(VK_F11,bKeyF11)
	SETKEY(VK_F12,bKeyF12)

	asMenu := ACLONE(aOldMenu)

	aCHOICE := ACLONE(aNGCAD02[1])
	aVARNAO := ACLONE(aNGCAD02[2])
	AGETNAO := ACLONE(aNGCAD02[3])

	IIf(aNGCAD02[4] != NIL,cGETWHILE := aNGCAD02[4],)
	IIf(aNGCAD02[5] != NIL,cGETMAKE  := aNGCAD02[5],)
	IIf(aNGCAD02[6] != NIL,cGETKEY   := aNGCAD02[6],)
	IIf(aNGCAD02[7] != NIL,cGETALIAS := aNGCAD02[7],)
	IIf(aNGCAD02[8] != NIL,cTUDOOK   := aNGCAD02[8],)
	IIf(aNGCAD02[9] != NIL,cLINOK    := aNGCAD02[9],)

	aRELAC    := ACLONE(aNGCAD02[10])
	aCHKDEL   := ACLONE(aNGCAD02[11])
	bngGRAVA  := ACLONE(aNGCAD02[12])
	aNGBUTTON := ACLONE(aNGCAD02[13])

Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} NGEmailTSK
Retorna os emails dos responsaveis de acordo com parametros

@type function

@source MNTW020.prx

@author Marcos Wagner Junior
@since 01/02/2010

	Nota: Atualizado para utilização da função de envio de workflow
	NGSendMail() pois o antigo processo TMailMessage() estava gerando
	problemas recorrentes.
	@author Rodrigo Luan Backes
	@since 01/09/2016
	S.S.: 028780

@sample NGEmailTSK()

@return Caractere
/*/
//---------------------------------------------------------------------
Static Function NGEmailTSK(_cEmailPAR,_aProcesso)

	Local aOldArea		:= GetArea()
	Local aEmailPAR		:= {}
	Local aMailTSK		:= {}
	Local nI			:= 0
	Local nJ			:= 0
	Local _cEmailSRA	:= ""
	Local _cEmailTSK	:= ""
	Local _cProcesso	:= ""

	If lUPD87
		If Empty(_cEmailPAR)
			_cEmailPAR := NgEmailWF("1","MNTW020")
		EndIf
	Else
		For nI := 1 to Len(_aProcesso)
			If nI <> 1
				_cProcesso += " .OR. "
			Endif
			_cProcesso += " TSK->TSK_PROCES == '"+_aProcesso[nI]+"' "
		Next

		DbSelectArea("TSK")
		DbSetOrder(1)
		DbSeek(xFilial("TSK"))
		While !Eof() .AND. xFilial("TSK") == TSK->TSK_FILIAL
			If &(_cProcesso)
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

			DbSelectArea("TSK")
			DbSkip()
		End

		If Empty(_cEmailPAR)
			If !Empty(_cEmailTSK)
				_cEmailPAR := AllTrim(_cEmailTSK)
			EndIf
		Else
			If !Empty(_cEmailTSK)
				_cEmailPAR := _cEmailPAR+";"+AllTrim(_cEmailTSK)

				aEmailPAR	:= StrTokArr( _cEmailPAR, ";" )
				aMailTSK	:= StrTokArr( _cEmailTSK  , ";" )

				For nJ := 1 To Len(aMailTSK)
					If aScan(aEmailPAR,{|x| x == aMailTSK[nJ] }) == 0
						_cEmailPAR	+= ";" + AllTrim(aMailTSK[nJ])
					EndIf
				Next
			EndIf
		Endif
	EndIf


	RestArea(aOldArea)

Return _cEmailPAR

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTW20SEND
Funcao de envio do workflow

@type function

@source MNTW020.prx

@author Felipe Helio dos Santos
@since 14/02/2013

	Nota: Atualizado para utilização da função de envio de workflow
	NGSendMail() pois o antigo processo TMailMessage() estava gerando
	problemas recorrentes.
	@author Rodrigo Luan Backes
	@since 01/09/2016
	S.S.: 028780

@sample MNTW20SEND()

@return Lógico
/*/
//---------------------------------------------------------------------
Static Function MNTW20SEND(aRegistros,lUltimo)

	Local n1 ,n3
	Local nSTJ			:= 0
	Local cSmtp			:= GetNewPar("MV_RELSERV", "") 	//Servidor SMTP
	Local cConta		:= GetNewPar("MV_RELAUSR","") 	// Usuário para autenticação no servidor de e-mail
	Local cCntEmail		:= GetNewPar("MV_RELACNT","")	// Conta de e-mail do usuário no servidor de e-mail
	Local lAutentica	:= GetNewPar("MV_RELAUTH",.F.)	// Autenticação (Sim/Não)
	Local nSmtpPort		:= GetNewPar("MV_PORSMTP",0)	// Porta Servidor SMTP
	Local cEmailEnv		:= W020EMAIL("MNTW020")+Chr(59)
	Local cEMAIL_All	:= ""

	If (nPos := At(":",cSmtp)) <> 0
		nSmtpPort	:= Val( SubStr( cSmtp, nPos+1, Len( cSmtp ) ) )
		cSmtp		:= SubStr( cSmtp, 1, nPos-1 )
	EndIf

	//Inicio o processo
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
	cMailMsg += '   <td bgcolor="#C0C0C0" align="center"><b><font face="Arial" size="2">'+STR0014+'</font></b></td>' //"Proxima Manutencao"
	cMailMsg += '   <td bgcolor="#C0C0C0" align="left"><b><font face="Arial" size="2">'+STR0015+'</font></b></td>'   //"Bem"
	cMailMsg += '   <td bgcolor="#C0C0C0" align="left"><b><font face="Arial" size="2">'+STR0016+'</font></b></td>'   //"Nome do Bem"
	cMailMsg += '   <td bgcolor="#C0C0C0" align="left"><b><font face="Arial" size="2">'+STR0017+'</font></b></td>'   //"Centro Custo"
	cMailMsg += '   <td bgcolor="#C0C0C0" align="left"><b><font face="Arial" size="2">'+STR0024+'</font></b></td>'   //"Nome do C.C"
	cMailMsg += '   <td bgcolor="#C0C0C0" align="left"><b><font face="Arial" size="2">'+STR0018+'</font></b></td>'   //"Servico"
	cMailMsg += '   <td bgcolor="#C0C0C0" align="left"><b><font face="Arial" size="2">'+STR0019+'</font></b></td>'   //"Nome do Servico"
	cMailMsg += '   <td bgcolor="#C0C0C0" align="Center"><b><font face="Arial" size="2">'+STR0020+'</font></b></td>' //"Sequencia"
	cMailMsg += '   <td bgcolor="#C0C0C0" align="left"><b><font face="Arial" size="2">'+STR0021+'</font></b></td>'   //"Dias Tolerância"
	cMailMsg += '   <td bgcolor="#C0C0C0" align="left"><b><font face="Arial" size="2">'+STR0022+'</font></b></td>'   //"Data Tolerância"
	cMailMsg += '</tr>'

	ProcRegua(Len(aRegistros))

	For n1 := 1 to Len(aRegistros)
		IncProc()
		cMailMsg += '<tr>'
		cMailMsg += '   <td bgcolor="#EEEEEE" align="center"><font face="Arial" size="1">'+DTOC(aRegistros[n1,1])+'</font></td>'
		cMailMsg += '   <td bgcolor="#EEEEEE" align="left"><font face="Arial" size="1">'+aRegistros[n1,2]+'</font></td>'
		cMailMsg += '   <td bgcolor="#EEEEEE" align="left"><font face="Arial" size="1">'+aRegistros[n1,3]+'</font></td>'
		cMailMsg += '   <td bgcolor="#EEEEEE" align="left"><font face="Arial" size="1">'+aRegistros[n1,4]+'</font></td>'
		cMailMsg += '   <td bgcolor="#EEEEEE" align="left"><font face="Arial" size="1">'+aRegistros[n1,5]+'</font></td>'
		cMailMsg += '   <td bgcolor="#EEEEEE" align="left"><font face="Arial" size="1">'+aRegistros[n1,6]+'</font></td>'
		cMailMsg += '   <td bgcolor="#EEEEEE" align="left"><font face="Arial" size="1">'+aRegistros[n1,7]+'</font></td>'
		cMailMsg += '   <td bgcolor="#EEEEEE" align="center"><font face="Arial" size="1">'+aRegistros[n1,8]+'</font></td>'
		cMailMsg += '   <td bgcolor="#EEEEEE" align="left"><font face="Arial" size="1">'+AllTrim(Str(aRegistros[n1,9]))+'</font></td>'
		cMailMsg += '   <td bgcolor="#EEEEEE" align="left"><font face="Arial" size="1">'+DTOC(aRegistros[n1,10])+'</font></td>'
		cMailMsg += '</tr>'

		While .T.

			nSTJ := aScanX(aOrdensSTJ, {|x,y| x[1] == aRegistros[n1,11] .AND. y > nSTJ })
			If nSTJ > 0
				If Val(aOrdensSTJ[nSTJ][3]) > 1 //So imprime se tiver motivo de atraso
					cMailMsg += '<tr>'
					cMailMsg += '<td></td><td rowspan="'+AllTrim(aOrdensSTJ[nSTJ][3])+'" bgcolor="#EEEEEE" align="center"><font face="Arial" size="1"><b>';
						+STR0026+'</b>'+aOrdensSTJ[nSTJ][2]+'</font></td>' //"O.S.: "
					cMailMsg += '</tr>'
					aSort(aMotivoSTJ,,,{|x,y| DTOS(x[3])+x[4] < DTOS(y[3])+y[4]})
					For n3 := 1 to Len(aMotivoSTJ)
						If aMotivoSTJ[n3][1] == aOrdensSTJ[nSTJ][2]
							cMailMsg += '<tr>'
							cMailMsg += '<td><td colspan="4" bgcolor=	"#EEEEEE" align="left"><font face="Arial" size="1"><b>';
								+STR0027+'</b>'+aMotivoSTJ[n3][2]+'</font></td>' //"Motivo do Atraso: "
							cMailMsg += '<td colspan="2" td bgcolor="#EEEEEE" align="left"><font face="Arial" size="1">'+'<b>';
								+STR0028+'</b>'+DTOC(aMotivoSTJ[n3][3])+' - '+aMotivoSTJ[n3][4]+'</font></td>' //"Data/Hora Início: "
							cMailMsg += '<td colspan="2" td bgcolor="#EEEEEE" align="left"><font face="Arial" size="1">'+'<b>';
								+STR0029+'</b>'+DTOC(aMotivoSTJ[n3][5])+' - '+aMotivoSTJ[n3][6]+'</font></td>' //"Data/Hora Fim: "
						Endif
					Next
				Endif
			Else
				Exit
			Endif

		EndDo
	Next

	If ExistBlock("MNTW0202")
		cMailMsg := ExecBlock("MNTW0202",.F.,.F.,{cMailMsg})
	EndIf

	cMailMsg += '</table>'
	cMailMsg += '<br><hr>'
	cMailMsg += '</body>'
	cMailMsg += '</html>'

	If lUPD87 .And. !Empty(cEmailEnv)
		cEMAIL_All := AllTrim(cEmailEnv)
	ElseIf !Empty(cCntEmail) .And. !(AllTrim(cCntEmail) $ cEMAIL_All)
		cEMAIL_All := AllTrim(cCntEmail)
	Else
		ShowHelpDlg(STR0036, {STR0034 + STR0031 + (IIF(lUPD87, STR0032 + ".", "."))}, 2, {STR0033}, 1)//"Destinatário do E-mail não informado."##" Favor, verificar parâmetro MV_RELACNT"##" ou se o funcionário possui E-mail cadastrado no sistema."##" Envio de E-mail cancelado!"
	EndIf

	If Empty(cSmtp)
		MsgInfo(STR0035 + STR0033) //"Servidor SMTP não informado! Favor, verificar parâmetro MV_RELSERV."##" Envio do e-mail cancelado!"
		Return .F.
	EndIf

	If lAutentica .And. Empty(cConta)
		MsgInfo(STR0037 + STR0038 + STR0033) //"Verifique os parâmetros de configuração: "##"MV_RELAUSR e MV_RELAUTH."##" Envio do e-mail cancelado!"
		Return .F.
	EndIf

	//Função de envio de WorkFlow "Manut. Prev. Atras"
	lUltimo := NGSendMail( , cEMAIL_All , , , STR0030 , , cMailMsg )//"Manut. Prev. Atras"

	If lUltimo
		MsgInfo(STR0023) //"Workflow enviado!"
	EndIf

Return .T.
