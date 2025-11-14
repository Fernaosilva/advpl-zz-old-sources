#include 'totvs.ch'
#DEFINE ARQUIVO_LOG "job_sintetiza_despesa_sip.log"
#DEFINE MV_PLCENDB	GetNewPar("MV_PLCENDB",.F.)
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSSNTDESP

Funcao criada para Sintetizar as Despesas na tabela XML_SIP(B3M) via schedule

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSSNTDESP(cChvCom,lSint)
	PRIVATE __cError := ""
	PRIVATE __cCallStk := ""
	Default cChvCom := ""
	Default lSint	:= .T.

	SintetizaDespesas(cChvCom,lSint)

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSDESPSNT

Funcao criada para Sintetizar as Despesas na tabela XML_SIP(B3M) pelo menu

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSDESPSNT(cChvCom,lSint)
	Local aSay     := {}
	Local aButton  := {}
	Local nOpc     := 0
	Local Titulo   := 'Sintetização de Despesas'
	Local cDesc1   := 'Esta rotina fará a sintetização de despesas já validadas no núcleo de informações '
	Local cDesc2   := 'e obrigações.'
	Local cDesc3   := ''
	Local lOk      := .T.
	PRIVATE __cError := ""
	PRIVATE __cCallStk := ""
	Default cChvCom	:= ""
	Default lSint	:= .T.

	If Empty(cChvCom)

		aAdd( aSay, cDesc1 )
		aAdd( aSay, cDesc2 )
		aAdd( aSay, cDesc3 )

		aAdd( aButton, { 5, .T., { || nOpc := 1, Pergunte('SIPSDE',.T.,Titulo,.F.) } } )
		aAdd( aButton, { 1, .T., { || nOpc := 2,  FechaBatch() } } )
		aAdd( aButton, { 2, .T., { || FechaBatch() } } )

		FormBatch( Titulo, aSay, aButton )

		If nOpc == 2
		
			If Empty(cChvCom) .And. !Empty(mv_par01)
				cChvCom := mv_par01
			EndIf

			Processa( { || lOk := SintetizaDespesas(cChvCom,lSint) },'Aguarde','Processando...',.F.)
	
		EndIf
	
	Else

		SintetizaDespesas(cChvCom,lSint)

	EndIf

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SintetizaDespesas

Funcao de sintetização de despesas no NIO

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SintetizaDespesas(cChvComp,lSint)
	Local nArquivo		:= 0 //handle do arquivo/semaforo
	Local nRegPro		:= 0 //Contador de registros processados
	Local nRegSnt		:= 0 //Contador de registros sintetizados
	Local aArea			:= GetArea()
	Local cTriRec		:= ""
	Default cChvComp		:= AllTrim(MV_PAR01)
	Default lSint			:= .T.//.T. Sintetiza .F. Limpa tabela

	cRegAns := SubStr(cChvComp,1,6)
	cCodObr := SubStr(cChvComp,7,3)
	cAno := SubStr(cChvComp,10,4)
	cComp := SubStr(cChvComp,14,3)

	bBlock := ErrorBlock( { |e| ChecErro(e) } )
	BEGIN SEQUENCE

		PodeSintetizar()

		PlsAtuMonitor(1,"PLSSNTDESP")
		PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Inicio SintetizaDespesas",ARQUIVO_LOG)

		//abrir semaforo
		nArquivo := Semaforo('A',0, cChvComp)

		//Se abriu o semaforo 
		If nArquivo > 0
			B3M->(DbSetOrder(2)) //B3J_FILIAL+B3J_CODOPE+B3J_CODIGO
			PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Buscando dados para sintetizar. " ,ARQUIVO_LOG)
			
			If CarregaDespesas(cCodObr,cRegAns,cAno,cComp)
			
				cTriRec := TRBSNT->B3L_TRIREC
				LimpaB3M(TRBSNT->B3L_CODOPE, TRBSNT->B3L_TRIREC)

				If lSint//Quando for .F. so quero limpar a b3m

					While !TRBSNT->(Eof())
						nRegPro++
						
						cItem 	:= IIf(Empty(TRBSNT->B3L_CLAINT),TRBSNT->B3L_CLAAMB,TRBSNT->B3L_CLAINT)
						cTipCon := TRBSNT->B3L_FORCON
						cSeg 	:= TRBSNT->B3L_SEGMEN
						cEstado := TRBSNT->B3L_UF
						cTriRec := TRBSNT->B3L_TRIREC
						cTriOco := TRBSNT->B3L_TRIOCO
						nQtdEve := TRBSNT->QTD
						nQtdDesp := TRBSNT->VALOR
					
						If MV_PLCENDB
							PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Vai gravar. "  ,ARQUIVO_LOG)
						EndIf

						PLSAtuB3M(cRegAns,cTipCon,cSeg,cEstado,cItem,cTriRec,cTriOco,nQtdEve,nQtdDesp,.T.,.F.)
						
						nRegSnt++

						If nRegPro % 100 == 0

							PlsAtuMonitor(@nRegPro,"PLSSNTDESP("+ALLTRIM(STR(nRegPro))+"): " + cRegAns+cTipCon+cSeg+cEstado+cItem+cTriRec)
							cStr := "Processou " + Alltrim(Str(nRegPro)) + " itens da fila(B3H) " + CRLF + "Sintetizou " + Alltrim(Str(nRegSnt)) + " itens da fila na B3M "
							PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Status parcial. " + CRLF + cStr ,ARQUIVO_LOG)

						EndIf//If nRegPro % 500 == 0

						If MV_PLCENDB
							PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Gravou. "  ,ARQUIVO_LOG)
						EndIf

						TRBSNT->(DbSkip())
					
					EndDo
				
				EndIf//lSint

				TRBSNT->(DbCloseArea())
				PLSBENESNT(cChvComp,"1",.F.)

			Else
				PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Sem dados para sintetizar. =) ",ARQUIVO_LOG)
			EndIf

			FinalizaExpostos(cRegANS,cTriRec)

		Else
			PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Não foi possível abrir o arquivo do semáforo. Outra sintetização já pode estar sendo executada." ,ARQUIVO_LOG)
		EndIf
		
		//Fecha semaforo
		nArquivo := Semaforo('F',nArquivo,cCodObr+cRegAns+cAno+cComp)

		MsUnlockAll()

		RestArea(aArea)

		cStr := "Processou " + Alltrim(Str(nRegPro)) + " itens da fila(B3H) " + CRLF + "Sintetizou " + Alltrim(Str(nRegSnt)) + " itens da fila na B3M " + CRLF

		PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Fim SintetizaDespesas. " + CRLF + cStr ,ARQUIVO_LOG)

	RECOVER
		disarmTransaction()
		//Cria um registro na tabela de log de erros
		//PObrInErro()

	END SEQUENCE
	ErrorBlock(bBlock)

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} CarregaDespesas

Funcao criada para capturar os erros ocorridos em tempo de execução

@param cRegAns		Numero de registro da operadora na ANS
@param cTipCon		Tipo de contratacao do plano
@param cSeg			Segmentacao do plano
@param cEstado		Estado do beneficiario
@param cItem		Item assistencial
@param cTriRec		Trimestre de reconhecimento
@param cTriOco		Trimestre de ocorrencia
@param nQtdEve		Quantidade realizada do evento
@param nQtdDesp		Valor total das despesas
@param lSoma		Indica se devera .T. ou nao .F. somar quantidade e valor das despesas
@param lAtuTotal	Indica se havera chamada ciclica desta funcao para totalizacao 

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function CarregaDespesas(cCodObr, cRegAns, cAno, cComp)
	
	Local lTemInfo := .F.
	Local cSql := ""

	cSql += " SELECT B3L_CODOPE, B3L_TRIREC, B3L_TRIOCO, B3L_UF, B3L_FORCON, B3L_CLAAMB, B3L_CLAINT, B3L_SEGMEN "
	cSql += " ,SUM(B3L_QTDEVE) QTD ,SUM(B3L_VLREVE) VALOR "
	cSql += " FROM " + RetSqlName("B3L") + " B3L "
	cSql += " WHERE B3L_FILIAL ='" + xFilial("B3L") + "' "
	cSql += " AND B3L_MATRIC = B3L_EVEDES "
	cSql += " AND B3L_CODOBR = '"+ cCodObr + "' "
	cSql += " AND B3L_CODOPE = '"+ cRegAns + "' "
	cSql += " AND B3L_ANOCMP = '"+ cAno + "' "
	cSql += " AND B3L_CDCOMP = '"+ cComp + "' "
	cSql += " AND D_E_L_E_T_ = '' "
	cSql += " GROUP BY B3L_CODOPE, B3L_TRIREC, B3L_TRIOCO, B3L_UF,B3L_FORCON, B3L_CLAAMB, B3L_CLAINT, B3L_SEGMEN "
	cSql += " ORDER BY B3L_CODOPE, B3L_TRIREC, B3L_TRIOCO, B3L_UF,B3L_FORCON, B3L_CLAAMB, B3L_CLAINT, B3L_SEGMEN "

	cSql := ChangeQuery(cSql)
	PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] " + cSql,ARQUIVO_LOG)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBSNT",.F.,.T.)

	lTemInfo := !TRBSNT->(Eof())

Return lTemInfo
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSAtuB3M

Funcao criada para capturar os erros ocorridos em tempo de execução

@param cRegAns		Numero de registro da operadora na ANS
@param cTipCon		Tipo de contratacao do plano
@param cSeg			Segmentacao do plano
@param cEstado		Estado do beneficiario
@param cItem		Item assistencial
@param cTriRec		Trimestre de reconhecimento
@param cTriOco		Trimestre de ocorrencia
@param nQtdEve		Quantidade realizada do evento
@param nQtdDesp		Valor total das despesas
@param lSoma		Indica se devera .T. ou nao .F. somar quantidade e valor das despesas
@param lAtuTotal	Indica se havera chamada ciclica desta funcao para totalizacao 

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
FUNCTION PLSAtuB3M(cRegAns,cTipCon,cSeg,cEstado,cItem,;
		cTriRec,cTriOco,nQtdEve,nQtdDesp,lSoma,;
		lAtuTotal)
	Local aArea	:= GetArea()
	
	B3M->(dbSetOrder(1))//B3M_FILIAL+B3M_CODOPE+B3M_SAZONA+B3M_TRIREC+B3M_TRIOCO+B3M_UF+B3M_FORCON+B3M_ITEM+B3M_SEGMEN

	//Verifico se já foi feita alguma sintetização deste item
	lInclui := !B3M->(msSeek(xFilial("B3M") + cRegAns + "3" + cTriRec + cTriOco + cEstado + cItem + cTipCon + cSeg))
								
	RecLock("B3M",lInclui)
	
	B3M->B3M_FILIAL	:= xFilial("B3M")
	B3M->B3M_CODOPE	:= cRegAns
	B3M->B3M_SAZONA	:= "3"
	B3M->B3M_FORCON	:= cTipCon
	B3M->B3M_SEGMEN	:= cSeg
	B3M->B3M_UF		:= cEstado
	B3M->B3M_ITEM	:= cItem
	B3M->B3M_TRIREC	:= cTriRec
	B3M->B3M_TRIOCO	:= cTriOco
	B3M->B3M_QTDEVE	:= nQtdEve
	B3M->B3M_VLRTOT	:= nQtdDesp
			
	B3M->(MsUnlock())

	RestArea(aArea)

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ChecErro

Funcao criada para capturar o erro as variáveis __cError e __cCallStk sao private e precisam ser criadas 
na rotina que ira ter o controle SEQUENCE que chama esta funcao

@param e		Referencia ao erro
@param nThread	Numero da thread em execucao

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ChecErro(e)

	__cError := e:Description
	__cCallStk := e:ErrorStack

	PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Erro durante a sintetização. Erro: " + __cError + " CallStack: " + __cCallStk ,ARQUIVO_LOG)

	BREAK

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Semaforo

Funcao criada para abrir e fechar semaforo em arquivo

@param cOpcao		A-abrir; F-Fechar
@param nArquivo		Handle do arquivo no disco
@param cComp		Codigo do compromisso

@return nArquivo	Handle do arquivo criado o zero quando fechar

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function Semaforo(cOpcao,nArquivo,cComp)
	Local cArquivo		:= 'sintet_desp_sip_'+ cComp +'.smf'
	Default nArquivo	:= 0
	Default cOpcao		:= 'A'

	Do Case

	Case cOpcao == 'A' //Vou criar/abrir o semaforo/arquivo

		nArquivo := FOPEN(cArquivo,2)
		if nArquivo = -1
			nArquivo := FCreate(cArquivo,0)
		EndIf

	Case cOpcao == 'F' //Vou apagar/fechar o semaforo/arquivo

		If FClose(nArquivo)
			nArquivo := 0
		EndIf

	EndCase

Return nArquivo
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SchedDef

Funcao criada para definir o pergunte do schedule

@return aParam		Parametros para a pergunta do schedule 

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SchedDef()
	Local aOrdem := {}
	Local aParam := {}

	aParam := { "P",;
		"SIPSDE",;
		,;
		aOrdem,;
		""}


Return aParam
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlsAtuMonitor

Funcao criada para atualizar mensagem de observacao no servidor

@param nQtdeReg		Quantidade de registros processados
@param cMsg			Mensagem informativa 

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function PlsAtuMonitor(nTerminal,cMsg)
	Default nTerminal	:= 0
	Default cMsg		:= ""

	If nTerminal % 1 == 0

		PtInternal(1,AllTrim(cMsg))
	
	EndIf

Return Nil

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} LimpaB3M

Funcao criada para limpar a sintetizacao

@param cRegAns		Numero de registro na ANS
@param cTriRec		Trimestre de reconhecimento

@author timoteo.bega
@since 27/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function LimpaB3M(cRegAns,cTriRec)
	Local cSql			:= ""
	Local nRet			:= 0
	Default cRegAns	:= ""
	Default cTriRec	:= ""

	cSql := "DELETE FROM " + RetSqlName("B3M") + " WHERE B3M_FILIAL='"+xFilial("B3M")+"' AND B3M_CODOPE='"+cRegAns+"' AND B3M_TRIREC='"+cTriRec+"' "
	TCSQLEXEC(cSql)
	nRet := TCSQLEXEC(cSql)
	If nRet >= 0 .AND. SubStr(Alltrim(Upper(TCGetDb())),1,6) == "ORACLE"
		nRet := TCSQLEXEC("COMMIT")
	Endif

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FinalizaExpostos

Funcao criada para ajustar as quantidades de beneficiarios de cada item do SIP

@param cRegAns		Numero de registro na ANS
@param cTriRec		Trimestre de reconhecimento

@author timoteo.bega
@since 11/12/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function FinalizaExpostos(cRegANS,cTriRec)
	Local cSqlMax		:= ""
	Local cSqlIte		:= ""
	Local cNAlias		:= GetNextAlias()
	Local cAliasI		:= GetNextAlias()
	Local aItens		:= {}
	Local nItens		:= 0
	Default cRegANS	:= ""
	Default cTriRec	:= ""
	
	PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Inicio FinalizaExpostos",ARQUIVO_LOG)

	cSqlMax := "SELECT B3M_ITEM, MAX(B3M_QTDBEN) B3M_QTDBEN "
	cSqlMax += "FROM " + RetSqlName("B3M") + " WHERE B3M_FILIAL='" + xFilial("B3M") + "' AND B3M_CODOPE='" + cRegANS + "' AND B3M_TRIREC='" + cTriRec + "' AND B3M_SAZONA='3' AND D_E_L_E_T_='' "
	cSqlMax += "GROUP BY B3M_ITEM ORDER BY B3M_ITEM "
	cSqlMax := ChangeQuery(cSqlMax)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSqlMax),cNAlias,.F.,.T.)
	
	PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] " + cSqlMax,ARQUIVO_LOG)

	While !(cNAlias)->(Eof())

		aAdd(aItens,{AllTrim((cNAlias)->B3M_ITEM),(cNAlias)->B3M_QTDBEN})
		(cNAlias)->(dbSkip())

	EndDo
	
	(cNAlias)->(dbCloseArea())
	
	For nItens := 1 TO Len(aItens)

		cSqlIte := "SELECT R_E_C_N_O_ REC "
		cSqlIte += "FROM " + RetSqlName("B3M") + " WHERE B3M_FILIAL='" + xFilial("B3M") + "' AND B3M_CODOPE='" + cRegANS + "' AND B3M_TRIREC='" + cTriRec + "' AND B3M_SAZONA='3' "
		cSqlIte += "AND B3M_ITEM = '" + aItens[nItens,1] + "' AND B3M_QTDBEN <> " + AllTrim(Str(aItens[nItens,2])) + " AND D_E_L_E_T_='' "
		cSqlIte := ChangeQuery(cSqlIte)
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSqlIte),cAliasI,.F.,.T.)
	
		PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] " + cSqlIte,ARQUIVO_LOG)
	
		While !(cAliasI)->(Eof())

			B3M->(dbGoTo((cAliasI)->REC))
			RecLock("B3M",.F.)
			B3M->B3M_QTDBEN := aItens[nItens,2]
			msUnLock()
			(cAliasI)->(dbSkip())

		EndDo

		(cAliasI)->(dbCloseArea())

	Next nItens
	
	PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Termino FinalizaExpostos",ARQUIVO_LOG)

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PodeSintetizar

Funcao criada para fazer aguardar o termino da carga da B3Q para B3L e liberar o job PLSIPTOT

@author timoteo.bega
@since 11/05/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function PodeSintetizar()
	Local aInfo		:= GetUserInfoArray()
	Local nTempo	:= 0
	Local lContinua := .F.
	
	While !lContinua 
	
		If aScan(aInfo,{ |x| AllTrim(x[5]) == "PLJSIPTOT" }) == 0
			lContinua := .T.
		Else
			nTempo += 60000
			Sleep(60000)//Aguardo 1 minuto
			PtInternal(1,'Aguardando a ' + AllTrim(Str(nTempo/60000)) + ' minuto(s) para sintetizar ' )
			aInfo	:= GetUserInfoArray()
		EndIf
	
	EndDo

Return