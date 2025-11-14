#INCLUDE "GACXIPC.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GACXIPC   ºAutora ³Solange Zanardi     º Data ³14/11/2005   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Efetua a verificacao de reservas venciadas, bloqueia e des-º±±
±±º          ³ bloqueia usuários por atraso.                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao de Acervos                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GACXJobLib()
Local cCodEmp		:= GetJobProfString('cCodEmp','01')							//Busca o codigo da empresa configurado no .INI
Local cCodFil		:= GetJobProfString('cCodFil','01')							//Busca o codigo da filial configurado no .INI
Local aTables		:= {"JM1","JML","JMM","JMN","JMO"}							//Tabelas que seráo utilizadas no processamento
Local nSleepTime	:= Val(GetJobProfString('nSleepTime','43200'))				//Numerico que Indica de quanto em quanto tempo a thread sera acionada em segundos
Local nDiasBloque	:= 0														//Quantidade de dias que um cliente deve ficar em status de bloqueio
Local nDiasAtraso	:= 0														//Dias de atraso (permitido)
Local cTipoPublic 	:= ""														//Tipo da publicacao
Local cQuery        := ""														//String utilizada para carregar acionar a query
Local nCont			:= 0														//Contador dos processamentos efetuados

RPCSetType( 3 )																	// Não consome licensa de uso
RpcSetEnv ( cCodEmp, cCodFil,,,"GAC",, aTables )

Conout( Dtoc(Date())+" "+Time()+STR0007+cCodEmp+STR0002+cCodFil+STR0003 ) 		//" Working Thread de liberacoes da empresa ""###", filial "###" iniciada com sucesso."

While !KillApp()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Limpa as reservas vencidas                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Conout( Dtoc(Date())+" "+Time()+STR0009+cCodEmp+STR0002+cCodFil+"." ) 		//" Iniciando verificacao de reservas vencidas da empresa "###", filial "

	nCont := 0
		
	JMN->(DbSetOrder( 5 ))	//JMN_FILIAL+DTOS(JMN_DTLIM)
	JMN->(DbSeek( xFilial("JMN")+"0", .T. ))

	While !KillApp() .And. JMN->(!Eof()) .And. JMN->JMN_FILIAL == xFilial("JMN") .And. JMN->JMN_DTLIM < Date()
		If !Empty(JMN->JMN_DTLIM)
			RecLock("JMN",.F.)
			dbDelete()
			MsUnlock()
			nCont +=1
		Endif
		JMN->(DbSkip())
	Enddo
	
	Conout( Dtoc(Date())+" "+Time()+STR0010+AllTrim(Str(nCont))+STR0011+cCodEmp+STR0002+cCodFil+"." ) //" Finalizado o processo de verificacao de "###" reserva(s) vencida(s) da empresa "###", filial "
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Varre o arquivo de movimentos e verifica se existe entregas em atraso   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Conout( Dtoc(Date())+" "+Time()+STR0012+cCodEmp+STR0002+cCodFil+"." ) 							  //" Iniciando verificacao de entregas em atraso "###", filial "
	
	nCont := 0

	JMM->(DbSetOrder( 6 ))	// JMM_FILIAL+JMM_DTENT
	JMM->(DbSeek(xFilial("JMM"),.T.))                                                       

	While !KillApp() .And. JMM->(!Eof()) .And. JMM->JMM_FILIAL == xFilial("JMM") .And. Empty(JMM->JMM_DTENT)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se a dataBase for maior que a data de previsao de devolucao, bloqueia o cliente     |                                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Date() > JMM->JMM_DTPRDV
			JMO->(DbSetOrder( 1 ))	// JMO_FILIAL + JMO_CLIENTE + JMO_LOJA
			If JMO->(DbSeek(xFilial("JMO")+JMM->JMM_CLIENT+JMM->JMM_LOJA))
				cTipoPublic := Gaca180_11( JMM->JMM_EXEMPL	, "JM0_TPPUBL" )
				nDiasBloque := Gaca140_02( JMO->JMO_TPUSR	, cTipoPublic, "JML_BLQPRZ" )
				nDiasAtraso	:= Gaca140_02( JMO->JMO_TPUSR	, cTipoPublic, "JML_BLQATR" )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Efetiva o bloqueio do cliente                                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nDiasAtraso > 0
					If Date() >= JMM->JMM_DTPRDV + nDiasAtraso
						JMO->(RecLock("JMO",.F.))
						JMO->JMO_STATUS	:= "2" 		// Suspenso
						JMO->JMO_DTBLOQ	:= Date() + nDiasBloque
						JMO->(MsUnlock())
						nCont +=1											
					Endif
				Endif
			Endif
			
		Endif
		JMM->(DbSkip())
	End
	
	Conout( Dtoc(Date())+" "+Time()+STR0010+AllTrim(Str(nCont))+STR0013+cCodEmp+STR0002+cCodFil+"." ) //" Finalizado o processo de verificacao de "###" entrega(s) em atraso da empresa "###", filial "

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Varre o arquivo de usuarios (clientes) e verifica quem esta esta bloqueado mas jah teve a data de bloqueio expirada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Conout( Dtoc(Date())+" "+Time()+STR0014+cCodEmp+STR0002+cCodFil+"." ) //" Iniciando desbloqueio dos usuarios da empresa "###", filial "
	
	nCont := 0
	
	cQuery := " SELECT * FROM " + RetSQLName("JMO") + " JMO "
	cQuery += " WHERE JMO_FILIAL = '" + xFilial("JMO") + "' "
	cQuery += " AND   JMO_STATUS = '2'  "
	cQuery += " AND   JMO_DTBLOQ < '" + Dtos(Date()) + "' "
	cQuery += " AND   D_E_L_E_T_ <> '*' "
	
	cQuery := ChangeQuery( cQuery )
	
	DbUseArea( .T., "TopConn", TCGenQry(,, cQuery), "TRB", .F. , .F. )
	
	While !KillApp() .And. TRB->( !Eof() )
		JMO->(DbSetOrder( 1 ))	// JMO_FILIAL + JMO_CLIENTE + JMO_LOJA
		If JMO->(DbSeek(xFilial("JMO")+TRB->JMO_CLIENT+TRB->JMO_LOJA))
			RecLock("JMO",.F.)
			JMO->JMO_STATUS	:= "1"
			JMO->JMO_DTBLOQ	:= Ctod(Space(8))
			MsUnlock()
			nCont +=1														
		Endif
		TRB->(DbSkip())
	End
	
	TRB->( DbCloseArea() )
	
	Conout( Dtoc(Date())+" "+Time()+STR0015+AllTrim(Str(nCont))+STR0016+cCodEmp+STR0002+cCodFil+"." ) //" Finalizado o processo de desbloqueio de "###" usuario(s) da empresa "###", filial "
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Controla o tempo para iniciar o processamento das liberações³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nCont := 1 To nSleepTime
		If KillApp()
			Return(NIL)
		Endif
		Sleep( 1000 )
	Next nCont
		
End

Return(NIL)