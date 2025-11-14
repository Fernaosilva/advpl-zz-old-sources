#Include "Protheus.Ch"
#Include "PCOXLOAD.Ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ PCO7LOAD      ºAutor  ³Kazoolo             º Data ³ 20/07/2010  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para carregar os dados nas tabelas de Fase, Eventos e    º±±
±±º			 ³ Amarracao entre Fase e Eventos ("AMO","AMQ" e "AMR").           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SigaPco                                                     	   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³																   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³  Lógico - lRet                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCODefLoad()

	MsgRun(STR0024,STR0025,{|| PcoProcLoad()})
	
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ PcoProcLoad   ºAutor  ³Kazoolo             º Data ³ 13/09/2010  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para chamada das funcoes para popular as tabelas de 	   º±±
±±º			 ³ fases orcamentarias          								   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SigaPco                                                     	   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³																   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³  			                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoProcLoad()

Local cSinc :=  SuperGetMV("MV_PCOSINC",.T.,"1")
local lCtPcox 	:= ExistBlock("PCOXCAN") //P.E. para retirada da verificação
local lRet		:=.T. 
		


dbSelectArea("SX3")
dbSetOrder(2)
If !dbSeek("AL3_CONFIG") .Or. ; // Verifica o campo AL3_CONFIG PCO.PRW v.07/07/2005
	(dbSeek("AKA_CHAVE").And.SX3->X3_TAMANHO!=150)
	Aviso(STR0019,STR0026,{STR0027},2)	 //"Atencao!"###"Foram detectadas atualizacoes importantes na estrutura do SIGAPCO - Protheus 8 Release 2. Para utilizacao correta do módulo, contate o administrador do sistema para execucao da rotina de atualizacao U_UPDPCO que deve ser chamado a partir do remote."###"Finalizar"
	Final(STR0028) //"Atualizacao U_UPDPCO do SIGAPCO nao executada."
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³  Funcao para popular a tabela de processos AK8.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PcoChkAK8()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³  Popula a AKL e AKM  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	A160Popula()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³  Ajuste no campo AKA_CHAVE pois estava truncando c 80 posic.  ³
	//³  alterado pco.prw para aumentar para 150                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PcoAjstBlq()
	If cSinc =="2"
		PcoSincCO("CT1",4)
	   ElseIf cSinc =="3"
		PcoSincCO("CTT",4)
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³  Elimina os registros referente a lancamentos de bloqueio que por  ³
	//³  alguma anormalidade nao foram aproveitados pela                   ³
	//³  funcao pcodetlan() ou por queda do sistema no momento da          ³
	//³  gravacao dos lancamentos normais.                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PcoChkBlq()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³  Verica se existe campo AKG_ENTIDA na tabela AKG e em caso  ³
	//³  positivo se estiver em branco popula com "2"controle total.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PcoAjstEntd()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³  Retira o status bloqueado (AL1_STATUS)quando reprocessamento de cubo  ³
	//³  gerencial por qq motivo nao terminar normalmente                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PcoChkCubo()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³  Verifica se as tabelas AMO, AMQ e AMR existem no dicionario  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If lCtPcox
		lRet:= ExecBlock("PCOXCAN")
		
	EndIf	
	If lRet
		If AliasInDic("AMO") .And. AliasInDic("AMQ") .And. AliasInDic("AMR")	
			PcoChkAmq()
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³  Verifica se as tabelas AMG, AMH e AMI existem no dicionario  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	 	If AliasInDic("AMG") .And. AliasInDic("AMH") .And. AliasInDic("AMI")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³  Verifica se já existe fases padroes cadastradas  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectarea("AMG")
			DbSetOrder(1)
			If !AMG->(DbSeek(xFilial("AMG")+"001"))
	   			PcoChkAmg()
	 		EndIf
	 	EndIf
	EndIf
	//----------------------------------------------------
	// Realiza a correcao do X3_VALID do campo AKD_IDREF
	// Processo incluso neste fonte para atender ao teste
	// 11.80 com ATUSX congelado
	//----------------------------------------------------
	DbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->(DbSeek("AKD_IDREF") .And. AllTrim(X3_VALID) == ".f.")
		RecLock("SX3",.F.)
		SX3->X3_VALID := ""
		SX3->(MsUnlock())
	EndIf

EndIf

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ PcoChkAmq     ºAutor  ³Kazoolo             º Data ³ 13/09/2010  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para gravacao das fases com seus respectivos eventos.	   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SigaPco                                                     	   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³																   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ 					                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoChkAmq()

Local alEvento	:= {}
Local alFase	:= {}
Local alItFaEv	:= {}
Local alRecAMQ	:= {}
Local alRecAMO	:= {}
Local alRecAMR	:= {}
Local nlI		:= 0
Local nlJ		:= 0

Pco007Ar(@alEvento,@alFase,@alItFaEv)

	For nlI := 1 to Len(alEvento)
	dbSelectArea("AMQ")
	dbSetOrder(1)
		If !dbSeek(xFilial("AMQ")+alEvento[nlI][1])
			RecLock("AMQ",.T.)
		Else
			RecLock("AMQ",.F.)
		EndIf		
		AMQ->AMQ_FILIAL	:= xFilial("AMQ")
		AMQ->AMQ_EVENT 	:= alEvento[nlI][1]
		AMQ->AMQ_DESCRI	:= alEvento[nlI][2]
		MsUnlock()
		aAdd(alRecAMQ,AMQ->(RecNo()))
	Next nlI
	
	For nlI := 1 to Len(alFase)
		dbSelectArea("AMO")
		dbSetOrder(1)
		If !dbSeek(xFilial("AMO")+alFase[nlI][1])
			RecLock("AMO",.T.)
		Else
			RecLock("AMO",.F.)
		EndIf		
		AMO->AMO_FILIAL	:= xFilial("AMO")
		AMO->AMO_FASE 	:= alFase[nlI][1]
		AMO->AMO_DESCRI	:= alFase[nlI][2]
		AMO->AMO_CORBRW	:= alFase[nlI][3]
		MSMM(,TamSx3("AMO_MSG")[1],, alFase[nlI][4],1,,,"AMO","AMO_MSG")		
		MsUnlock()
		aAdd(alRecAMO,AMO->(RecNo()))
	Next nlI
	
	For nlI := 1 to Len(alFase)
		For nlJ := 1 To Len(alItFaEv)
			If alFase[nlI][1] == alItFaEv[nlJ][1]
				dbSelectArea("AMR")
				dbSetOrder(1)
				If !dbSeek(xFilial("AMR")+alFase[nlI][1]+alItFaEv[nlJ][2])
					RecLock("AMR",.T.)
					AMR->AMR_FILIAL	:= xFilial("AMR")
					AMR->AMR_FASE 	:= alFase[nlI][1]
					AMR->AMR_EVENT 	:= alItFaEv[nlJ][2]
					AMR->AMR_PERMIT	:= alItFaEv[nlJ][4]
				Else
					RecLock("AMR",.F.)
					AMR->AMR_FILIAL	:= xFilial("AMR")
					AMR->AMR_FASE 	:= alFase[nlI][1]
					AMR->AMR_EVENT 	:= alItFaEv[nlJ][2]
				EndIf		
				MSMM(,TamSx3("AMR_MSG")[1],, alItFaEv[nlI][5],1,,,"AMR","AMR_MSG")
				MsUnlock()
				aAdd(alRecAMR,AMR->(RecNo()))
			EndIf
		Next nlJ
	Next nlI

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ PcoVldFE     ºAutor  ³Kazoolo              º Data ³ 13/09/2010  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para validacao das fases.								   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SigaPco                                                     	   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ clCodFas,clCodEv, clEvent									   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Lógico - llOk	                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoVldFE(clCodFas,clCodEv, clEvent)

	Local llOk		:= .F.
	Local alEvent	:= {}
	Local alFase	:= {}
	Local alItFaEv	:= {}
	
	Pco007Ar(@alEvent,@alFase,@alItFaEv)
	
	If !Empty(clCodEv)
		If clEvent == 2	
			If aScan(alEvent,{|x| x[1] == clCodEv}) == 0	
				DbSelectArea("AMR")
				DbSetOrder(2)
				If !DbSeek(xFilial("AMR")+clCodEv)
					llOk := .T.
				Else
					Aviso(STR0019,STR0021,{STR0020})
				EndIf  		
			Else
				Aviso(STR0019,STR0022,{STR0020})
			EndIf
		Else
			If	aScan(alItFaEv,{|x| x[2] == clCodEv .And. x[1] == clCodFas }) == 0	.Or. Empty(clCodFas)
				llOk	:= .T.
			Else
				Aviso(STR0019,STR0021,{STR0020})
			EndIf
		EndIf
	ELse
		llOk	:= .T.	
	EndIf	
			
Return(llOk)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ Pco007Ar      ºAutor  ³Kazoolo              º Data ³ 13/09/2010  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para preenchimento do array com os eventos e acoes 	   º±±
±±º			 ³ padroes do sistema								   			   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SigaPco                                                     	   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ alEvento,alFase,alItFaEv  									   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ 					                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Pco007Ar(alEvento,alFase,alItFaEv)

	aAdd(alEvento,	{"0001",STR0001}) 
	aAdd(alEvento,	{"0002",STR0002}) 
	aAdd(alEvento,	{"0003",STR0003}) 
	aAdd(alEvento,	{"0004",STR0004}) 
	aAdd(alEvento,	{"0005",STR0005}) 
	aAdd(alEvento,	{"0006",STR0006}) 
	aAdd(alEvento,	{"0007",STR0007}) 
	aAdd(alEvento,	{"0008",STR0008}) 
	aAdd(alEvento,	{"0009",STR0009}) 
	aAdd(alEvento,	{"0010",STR0010}) 
	aAdd(alEvento,	{"0011",STR0011}) 
	aAdd(alEvento,	{"0012",STR0012}) 
	aAdd(alEvento,	{"0013",STR0013}) 
	aAdd(alEvento,	{"0014",STR0014}) 
	aAdd(alEvento,	{"0015",STR0015}) 
	aAdd(alEvento,	{"0016",STR0016})
	aAdd(alEvento,	{"0017",STR0017})
	aAdd(alEvento,	{"0018",STR0018})
	aAdd(alEvento,	{"0019",STR0029})
	aAdd(alEvento,	{"0020",STR0030})
	 
	aAdd(alFase,	{"001","PLANEJAMENTO","8",STR0031}) // "Ação não permitida!" STR0031
	aAdd(alItFaEv,	{"001","0001",STR0001	,"1",""})  
	aAdd(alItFaEv,	{"001","0002",STR0002	,"1",""})  
	aAdd(alItFaEv,	{"001","0003",STR0003	,"1",""}) 
	aAdd(alItFaEv,	{"001","0004",STR0004	,"1",""}) 
	aAdd(alItFaEv,	{"001","0005",STR0005	,"1",""}) 
	aAdd(alItFaEv,	{"001","0006",STR0006	,"1",""}) 
	aAdd(alItFaEv,	{"001","0007",STR0007	,"1",""}) 
	aAdd(alItFaEv,	{"001","0008",STR0008	,"1",""}) 
	aAdd(alItFaEv,	{"001","0009",STR0009	,"1",""}) 
	aAdd(alItFaEv,	{"001","0010",STR0010	,"1",""}) 
	aAdd(alItFaEv,	{"001","0011",STR0011	,"1",""}) 
	aAdd(alItFaEv,	{"001","0012",STR0012	,"1",""}) 
	aAdd(alItFaEv,	{"001","0013",STR0013	,"1",""}) 
	aAdd(alItFaEv,	{"001","0014",STR0014	,"1",""}) 
	aAdd(alItFaEv,	{"001","0015",STR0015	,"1",""}) 
	aAdd(alItFaEv,	{"001","0016",STR0016	,"1",""})
	aAdd(alItFaEv,	{"001","0017",STR0017	,"1",""})
	aAdd(alItFaEv,	{"001","0018",STR0018	,"1",""})
	aAdd(alItFaEv,	{"001","0019",STR0029	,"1",""})
	aAdd(alItFaEv,	{"001","0020",STR0030	,"1",""})
		
	aAdd(alFase,	{"002","EXECUCAO","2",STR0031}) // "Ação não permitida!"
	aAdd(alItFaEv,	{"002","0001",STR0001	,"2",""})  
	aAdd(alItFaEv,	{"002","0002",STR0002	,"2",""})  
	aAdd(alItFaEv,	{"002","0003",STR0003	,"2",""}) 
	aAdd(alItFaEv,	{"002","0004",STR0004	,"2",""}) 
	aAdd(alItFaEv,	{"002","0005",STR0005	,"2",""}) 
	aAdd(alItFaEv,	{"002","0006",STR0006	,"2",""}) 
	aAdd(alItFaEv,	{"002","0007",STR0007	,"2",""}) 
	aAdd(alItFaEv,	{"002","0008",STR0008	,"2",""}) 
	aAdd(alItFaEv,	{"002","0009",STR0009	,"2",""}) 
	aAdd(alItFaEv,	{"002","0010",STR0010	,"2",""}) 
	aAdd(alItFaEv,	{"002","0011",STR0011	,"2",""}) 
	aAdd(alItFaEv,	{"002","0012",STR0012	,"2",""}) 
	aAdd(alItFaEv,	{"002","0013",STR0013	,"2",""}) 
	aAdd(alItFaEv,	{"002","0014",STR0014	,"2",""}) 
	aAdd(alItFaEv,	{"002","0015",STR0015	,"2",""}) 
	aAdd(alItFaEv,	{"002","0016",STR0016	,"2",""})
	aAdd(alItFaEv,	{"002","0017",STR0017	,"2",""})
	aAdd(alItFaEv,	{"002","0018",STR0018	,"2",""})
	aAdd(alItFaEv,	{"002","0019",STR0029	,"2",""})
	aAdd(alItFaEv,	{"002","0020",STR0030	,"2",""})
	
	aAdd(alFase,	{"003","REVISAO","1",STR0031}) // "Ação não permitida!"
	aAdd(alItFaEv,	{"003","0001",STR0001	,"2",""})  
	aAdd(alItFaEv,	{"003","0002",STR0002	,"2",""})  
	aAdd(alItFaEv,	{"003","0003",STR0003	,"2",""}) 
	aAdd(alItFaEv,	{"003","0004",STR0004	,"2",""}) 
	aAdd(alItFaEv,	{"003","0005",STR0005	,"2",""}) 
	aAdd(alItFaEv,	{"003","0006",STR0006	,"2",""}) 
	aAdd(alItFaEv,	{"003","0007",STR0007	,"2",""}) 
	aAdd(alItFaEv,	{"003","0008",STR0008	,"2",""}) 
	aAdd(alItFaEv,	{"003","0009",STR0009	,"2",""}) 
	aAdd(alItFaEv,	{"003","0010",STR0010	,"2",""}) 
	aAdd(alItFaEv,	{"003","0011",STR0011	,"2",""}) 
	aAdd(alItFaEv,	{"003","0012",STR0012	,"2",""}) 
	aAdd(alItFaEv,	{"003","0013",STR0013	,"2",""}) 
	aAdd(alItFaEv,	{"003","0014",STR0014	,"2",""}) 
	aAdd(alItFaEv,	{"003","0015",STR0015	,"2",""}) 
	aAdd(alItFaEv,	{"003","0016",STR0016	,"2",""})
	aAdd(alItFaEv,	{"003","0017",STR0017	,"2",""}) 
	aAdd(alItFaEv,	{"003","0018",STR0018	,"2",""}) 
	aAdd(alItFaEv,	{"003","0019",STR0029	,"2",""}) 
	aAdd(alItFaEv,	{"003","0020",STR0030	,"2",""})

Return()
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PCO5ARRPAD³ Autor ³ Luiz Enrique	     	³ Data ³ 22/07/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorno Por Referencia dos Arrays das Fases e Acoes Padroes. ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPCO                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PCO5ARRPAD (aFases,aAcoes)

//					|AMG           |COR| |MEMO Principal        |
aAdd(aFases,	{"Criacao"		,"1","Operacao nao permitida.","01"}) 
aAdd(aFases,	{"Elaboracao"	,"2","Operacao nao permitida.","02"})
aAdd(aFases,	{"Finalizado"	,"3","Operacao nao permitida.","03"})

// A  T  E  N  C  A  O
//INCLUSOES DE NOVAS ACOES, SOMENTE NO FINAL DOS ARRAY.

//					|AMI							 							  |AMH-Permissoes: 1=Sim, 2=Nao|                 
aAdd(aAcoes,	{"Permitir Planejar"								,"1","1","2"})   
aAdd(aAcoes,	{"Definir Estrutura de Planejamento"				,"1","2","2"})
aAdd(aAcoes,	{"Incluir Distribuicao de Entidades"			 	,"2","1","2"}) 
aAdd(aAcoes,	{"Alterar Distribuicao de Entidades" 	  	  		,"2","1","2"})  
aAdd(aAcoes,	{"Excluir Distribuicao de Entidades"				,"2","1","2"}) 
aAdd(aAcoes,	{"Definir Valores da Distribuicao"					,"2","1","2"}) 
aAdd(aAcoes,	{"Permite Reajuste de Valor"						,"2","1","2"})
aAdd(aAcoes,	{"Controla Restricao de Conta Orcamentaria"			,"2","1","1"}) 
aAdd(aAcoes,	{"Controla Restricao de Centro de Custo"			,"2","1","1"})  
aAdd(aAcoes,	{"Controla Resticao de Item Contabil"				,"2","1","1"})
aAdd(aAcoes,	{"Controla Restricao de Classe de Valor"			,"2","1","1"})
aAdd(aAcoes,	{"Permite Gerar variacao de Movimento"				,"2","1","2"})
aAdd(aAcoes,	{"Permite Gerar Outras Variacoes"					,"2","1","2"}) 
aAdd(aAcoes,	{"Permite Revisao"									,"2","2","2"})
aAdd(aAcoes,	{"Permite Simulacao"								,"2","1","2"}) 
aAdd(aAcoes,	{"Gera Planilha Orcamentaria"						,"2","2","1"})
aAdd(aAcoes,	{"Permite limite de Valor"							,"1","2","2"})

Return  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoChkAmg ³ Autor ³ Luiz Enrique	        ³ Data ³ 22/07/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para carregar dados iniciais nas tabelas AMI,AMG,AMH  ³±±
±±³			 ³ do Modulo de Monitor do Planejamento Orcamentario.			³±±  
±±³			 ³ AMI: Tabela das ACOES;										³±±
±±³			 ³ AMG: Tabela das FASES;										³±±
±±³			 ³ AMH: Tabela das ACOES X FASES.								³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPCO                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PcoChkAmg()

	Local nAc 
	Local nAf
	Local aAcoes:= {}
	Local aFases:= {}
	
	//Inclui ACOES Pre-Definidas 
	PCO5ARRPAD (@aFases,@aAcoes)
	
	AMI->(dbSetOrder(2)) //Filial + Descricao
	
	For nAc:= 1 To Len(aAcoes)
	
		If !AMI->(DbSeek(xFilial()+Upper(aAcoes[nAc,1])))
	 		AMI->(RecLock("AMI",.T.))
	 	Else
	 		Loop
	 	Endif  			 	
		AMI->AMI_FILIAL := xFilial("AMI") 
		AMI->AMI_CODEVT := Strzero(nAc,4)	//GetSx8Num('AMI','AMI_CODEVT')
		AMI->AMI_DESCRI := Upper(aAcoes[nAc,1])
		AMI->(MsUnlock())	
		//ConfirmSX8() 
			
	Next
	
	//Inclui FASES Pre-Definidas
	
	AMG->(dbSetOrder(2)) //Filial + Descricao
	
	For nAc:= 1 To Len(aFases)
	
		If !AMG->(DbSeek(xFilial()+Upper(aFases[nAc,1])))
	 		AMG->(RecLock("AMG",.T.))
	 	Else
	 		Loop
	 	Endif 	 		 	
		AMG->AMG_FILIAL := xFilial("AMG")
		AMG->AMG_COD := aFases[nAc,4]//GetSx8Num('AMG','AMG_COD')
		AMG->AMG_DESCRI := Upper(aFases[nAc,1])
		AMG->AMG_CORBRW := aFases[nAc,2]
		MSMM(,TamSx3("AMG_MSG")[1],,aFases[nAc,3],1,,, "AMG", "AMG_CODMEM" )	  
		AMG->(MsUnlock())	
		ConfirmSX8()
			
	Next
	
	//Inclui AMARRACAO ACAO x FASES Pre-Definidas
	
	AMI->(dbSetOrder(2)) //ACOES:			Filial + Descricao
	AMG->(dbSetOrder(2)) //FASES:			Filial + Descricao
	AMH->(dbSetOrder(1)) //AMARRACAO:	Filial + Codigos da Fase + Codigo da Acao
	
	For nAc:= 1 To Len(aAcoes)
	
		//Posiciona em ACAO
		AMI->(DbSeek(xFilial()+Upper(aAcoes[nAc,1])))
				
		For nAF:= 1 To Len(aFases) 
			
			//Posiciona em FASES
			AMG->(DbSeek(xFilial()+Upper(aFases[nAf,1])))
	
			If !AMH->(DbSeek(xFilial()+AMG->AMG_COD+AMI->AMI_CODEVT))
		 		AMH->(RecLock("AMH",.T.))
		 	Else
		 		Loop
		 	Endif 		 			 	
			AMH->AMH_FILIAL := xFilial("AMH")
			AMH->AMH_CODFAS := AMG->AMG_COD
			AMH->AMH_CODEVT := AMI->AMI_CODEVT 
			AMH->AMH_PERMIT	:= aAcoes[nAc,nAF+1]
			//MSMM(,TamSx3("AMH_MSG")[1],,"",1,,,"AMH","AMH_CODMEM" )
			AMH->(MsUnlock())
			
		Next		
	Next
Return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoAjstBlqºAutor  ³Paulo Carnelossi    º Data ³  15/07/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajuste no campo AKA_CHAVE pois estava truncando c 80 posic. º±±
±±º          ³alterado pco.prw para aumentar para 150                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoAjstBlq()
Local aArea := GetArea()
Local aAreaAKA := AKA->(GetArea())

dbSelectArea("AKA")
If dbSeek(xFilial("AKA")+"000002"+"01") .And. ;
	Alltrim(AKA->AKA_CHAVE) != "xFilial('SE2')+M->E2_FILIAL+M->E2_PREFIXO+M->E2_NUM+M->E2_PARCELA+M->E2_TIPO+M->E2_FORNECE+M->E2_LOJA"
	RecLock("AKA", .F.)
	AKA_CHAVE := "xFilial('SE2')+M->E2_PREFIXO+M->E2_NUM+M->E2_PARCELA+M->E2_TIPO+M->E2_FORNECE+M->E2_LOJA"
	MsUnLock()
EndIf

RestArea(aAreaAKA)
RestArea(aArea)

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoAjstEntd ºAutor  ³Paulo Carnelossi  º Data ³  20/04/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verica se existe campo AKG_ENTIDA na tabela AKG e em caso  º±±
±±º          ³ positivo se estiver em branco popula com "2"controle total º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoAjstEntd()
Local aArea := GetArea()
#IFDEF TOP
Local cQuery
#ENDIF

If AKG->(FieldPos("AKG_ENTIDA")) > 0
	#IFDEF TOP

	cQuery := " SELECT R_E_C_N_O_ "
	cQuery += " FROM " + RetSQLName("AKG") + " AKG "
	cQuery += "  WHERE "
	cQuery	+=	" AKG_FILIAL='"+xFilial('AKG')+"' AND "	
	cQuery += "  AKG_ENTIDA = ' ' AND"
	cQuery	+=	" D_E_L_E_T_= ' ' "
	
	cQuery	:=	ChangeQuery(cQuery)
   	
   	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRYTRB", .F., .F. )
   	dbSelectArea("QRYTRB")
   	dbGoTop()
    
    While !Eof()
     
    	dbSelectArea("AKG")
    	dbGoto(QRYTRB->R_E_C_N_O_) 
	    RecLock("AKG", .F.)
	    AKG->AKG_ENTIDA := "2"
	    MsUnLock()
	    
	   	dbSelectArea("QRYTRB")
	   	QRYTRB->(dbSkip())
	   	
	End

   	dbSelectArea("QRYTRB")
	DbCloseArea()   

	#ENDIF
EndIf	

RestArea(aArea)

Return

