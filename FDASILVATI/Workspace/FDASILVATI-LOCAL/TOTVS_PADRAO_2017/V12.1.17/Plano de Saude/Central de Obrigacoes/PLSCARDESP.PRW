#include 'totvs.ch'
#include 'FWMVCDEF.CH'
#IFDEF lLinux
	#define CRLF Chr(13) + Chr(10)
#ELSE
	#define CRLF Chr(10)
#ENDIF
#DEFINE ARQUIVO_LOG		"job_eventodespesa.log"
#DEFINE BANCO				Alltrim(Upper(TCGetDb()))
#DEFINE NAT_CODIGO 		1
#DEFINE NAT_DIAS 		2
#DEFINE NAT_DATCAR		3
#DEFINE NAT_IDADE		4
#DEFINE NAT_IDADE2		5
#DEFINE NAT_SEXO			6
#DEFINE NAT_NIVEL		7
#DEFINE NAT_CODSUP		8
#DEFINE TERAPIAS			"'20104243','20104251','20104278','20104286','20104294','20104308','20104430','30909031','30909139','30909147','31303269','31303293','40401014','41203070','41203089','41203097'"//TODO Levar essa configuracao para a terminologia TUSS
#DEFINE MV_PLCENDB		GetNewPar("MV_PLCENDB",.F.)
#DEFINE MV_STATISS		GetNewPar("MV_STATISS",.F.)
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSCARDESP

Funcao criada para carregar os eventos x despesas referente ao SIP para a central de obrigacoes (B3L)

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSCARDESP()
	Local aSay    := {}
	Local aButton := {}
	Local nX     	:= 0
	Local nOpc		:= 0
	Local Titulo	:= 'Importacao de Eventos x Despesas - SIP'
	Local cDesc1	:= 'Esta rotina fará a importação de eventos x despesas referente ao SIP para o '
	Local cDesc2	:= 'núcleo de informações e obrigações.'
	Local cDesc3	:= ""
	Local lOk		:= .T.
	Local cDataRef	:= "" //Data informada pelo usuaio
	Local cTipData	:= "" //1-Digitacao,2-Pagamento,3-Procedimento
	Local cRegANS	:= "" //Codigo de registro da operadora
	Local cLocNew	:= "" //Codigo de registro da operadora
	Local cTipProc	:= "" //Tipo de processamento 1=Evento x Desp;2=Calc ben exp;3=Ambos
	Local cLocDigIgn:= "" //Tipo de processamento 1=Evento x Desp;2=Calc ben exp;3=Ambos
	Local lGerRepas	:= .F. //Indica se gera T. ou nao .F. para beneficiario de repasse

	aAdd( aSay, cDesc1 )
	aAdd( aSay, cDesc2 )
	aAdd( aSay, cDesc3 )

	aAdd( aButton, { 5, .T., { || nOpc := 1, Pergunte('PLSCARDESP',.T.,Titulo,.F.) } } )
	aAdd( aButton, { 1, .T., { || nOpc := 2, Iif( ValidaPergunta(), FechaBatch(), nOpc := 0 ) } } )
	aAdd( aButton, { 2, .T., { || FechaBatch() } } )

	FormBatch( Titulo, aSay, aButton, , 200, 450 )

	If MV_PLCENDB
		MsgInfo("Parametro MV_PLCENDB definido como .T. Somente um JOB sera iniciado")
	EndIf

	If nOpc == 2
	
		cDataRef	:= Iif(!Empty(mv_par01),DTOS(mv_par01),"")
		cTipData	:= AllTrim(Str(mv_par02))
		cRegANS		:= mv_par03
		cTipProc	:= mv_par04
		lGerRepas	:= AllTrim(Str(mv_par05)) == '1'
		cLocDigIgn	:= mv_par06
		If !Empty(cLocDigIgn)
			aLocDig := strtokarr(AllTrim(cLocDigIgn),",")
			nLen := Len(aLocDig)
			For nX = 1 To nLen
				cLocNew += "'" + aLocDig[nX] + "'"
				If nX <> nLen
					cLocNew += ","
				EndIf
			Next
			cLocDigIgn := "( " + cLocNew + " )"
		EndIf
	
		If !Empty(cDataRef) .Or. !Empty(cTipData) .Or. !Empty(cRegANS) .Or. !Empty(cTipProc)
			Processa( { || lOk := PLSJOBSIP(cDataRef,cTipData,cRegANS,cTipProc,lGerRepas,cLocDigIgn) },'Aguarde','Processando...',.F.)
		Else
			MsgInfo("Para confirmar o processamento informe todos os parâmetros.","TOTVS")
			Pergunte('PLSCARDESP',.T.,Titulo,.F.)
			FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "[" + DTOS(Date()) + " " + Time() + "] PLSJOBSIP NAO FOI INICIADO!" , 0, 0, {})
		EndIf
	
	EndIf

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ValidaPergunta

Funcao criada para verificar se todas perguntas foram respondidas

@return lRet	Verdadeiro (.T.) se todas as perguntas foram respondidas, senao Falso (.F.)

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ValidaPergunta()
	Local lRet	:= .T.
	Local cMsg	:= ""

	If Empty(mv_par01)
		lRet := .F.
		cMsg += "Qual a data de referencia ?" + CRLF
	EndIf

	If Empty(mv_par02)
		lRet := .F.
		cMsg += "Considerar a data de ?" + CRLF
	EndIf

	If Empty(mv_par03)
		lRet := .F.
		cMsg += "Qual a operadora padrao ?" + CRLF
	EndIf

	If Empty(mv_par04)
		lRet := .F.
		cMsg += "Tipo de processamento ?" + CRLF
	EndIf

	If Empty(mv_par05)
		lRet := .F.
		cMsg += "Gerar para benef. de repasse ?" + CRLF
	EndIf

	If !lRet
		MsgInfo("Os seguintes parametros nao foram respondidos: " + CRLF + CRLF + cMsg ,"TOTVS")
	EndIf

Return lRet
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSJOBSIP

Funcao criada para disparar os JOBs de importacao de dados para as tabelas do SIP na Central de Obrigacoes
JOB PLSIPDES - job de eventos x despesas (SADT e GHI)
JOB PLSIPACU - job de alto custo
JOB PLSIPREE - job de reembolso
JOB PLSIPEXP - job de beneficiarios expostos
JOB PLSSIPTOT- job de totalizacao

@param cDataRef	Data de referencia para limite da pesquisa
@param cTipData	Tipo de data 1=Digitacao; 2=Pagamento; 3=Procedimento
@param cRegANS		Numero de registro da operadora na ANS
@param cTipProc	Tipo de processamento: 1-Despesa, 2-Alto custo
@param lGerRepas	Indica se ira (.T.) importar registros referentes a beneficiarios de repasse
@param cLocDigIgn	Lista de locais de digitacao a serem ignorados

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSJOBSIP(cDataRef,cTipData,cRegANS,cTipProc,lGerRepas,cLocDigIgn)
	Local nFor			:= 0
	Local lContinua	:= .T. //Indica se deve .T. ou nao .F. continuar
	Local aThreads		:= {}
	Local aTipProc		:= {}
	Local lQryInter	:= .F. //Query de SADT BD5 .F. ou internacao BE4 .T.
	Local cCodObr		:= ""
	Local cAnoCmp		:= ""
	Local cCdComp		:= ""
	Local lUsaSIP		:= '1' $ GetNewPar('MV_PLSTIPO','') 
	Default cDataRef	:= DTOS(dDataBase)
	Default cTipData	:= '1'
	Default cRegANS	:= '000000'
	Default cTipProc	:= '1,2,3,4'
	Default lGerRepas	:= .F.
	Default cLocDigIgn	:= ""

	aTipProc := StrTokArr(cTipProc,',')
	For nFor := 1 TO Len(aTipProc)
		AdicionaThreads(aThreads,Val(aTipProc[nFor]))
	Next nFor

	PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Inicio criação dos jobs PLSJOBSIP ",ARQUIVO_LOG)

	//Processamento de SADT+Internacao
	If lContinua .And. '1' $ cTipProc

		//TmpExcDesp()//Limpo a tabela B3Q antes de iniciar a carga

		If MV_PLCENDB

			nFor := 3//threads para debug - nFor - valor impar = BD5, valor par = BE4
			StartJob("PLSIPDES",GetEnvServer(),.T.,cEmpAnt,cFilAnt,aThreads,cDataRef,cTipData,cRegANS,lGerRepas,nFor,3,{},cLocDigIgn,.T.)
			nFor := 3
			StartJob("PLSIPDES",GetEnvServer(),.T.,cEmpAnt,cFilAnt,aThreads,cDataRef,cTipData,cRegANS,lGerRepas,nFor,3,{},cLocDigIgn,.F.)

		Else

			For nFor := 1 TO 3 //Um job para cada mes do trimestre

				lQryInter := .F.
				StartJob("PLSIPDES",GetEnvServer(),.F.,cEmpAnt,cFilAnt,aThreads,cDataRef,cTipData,cRegANS,lGerRepas,nFor,1,{},cLocDigIgn,lQryInter)//JOB para guias BD5

				If cTipData <> "3"
					lQryInter := .T.
					StartJob("PLSIPDES",GetEnvServer(),.F.,cEmpAnt,cFilAnt,aThreads,cDataRef,cTipData,cRegANS,lGerRepas,nFor,1,{},cLocDigIgn,lQryInter)//JOB paga guias BE4
				EndIf

				If cTipData == "3"
					StartJob("PLSIPDES",GetEnvServer(),.F.,cEmpAnt,cFilAnt,aThreads,cDataRef,cTipData,cRegANS,lGerRepas,nFor,2,{},cLocDigIgn)
				EndIf

			Next nFor

		EndIf

	EndIf

	//Processamento de de alto custo
	If lContinua .And. '2' $ cTipProc
		StartJob("PLSIPACU",GetEnvServer(),.F.,cEmpAnt,cFilAnt,aThreads,cDataRef,cTipData,cRegANS,lGerRepas,cLocDigIgn)
	EndIf

	//Processamento de reembolso
	If lContinua .And. '3' $  cTipProc
		
		If MV_PLCENDB

			StartJob("PLSIPREE",GetEnvServer(),.F.,cEmpAnt,cFilAnt,aThreads,cDataRef,cTipData,cRegANS,lGerRepas,cLocDigIgn,1)
			
		Else

			For nFor := 1 TO 3 //Um job para cada mes do trimestre

				StartJob("PLSIPREE",GetEnvServer(),.F.,cEmpAnt,cFilAnt,aThreads,cDataRef,cTipData,cRegANS,lGerRepas,cLocDigIgn,nFor)

			Next nFor

		EndIf

	EndIf

	//Processamento de beneficiarios expostos
	If lContinua .And. '4' $ cTipProc
		
		If MV_PLCENDB

			StartJob("PLSIPEXP",GetEnvServer(),.F.,cEmpAnt,cFilAnt,aThreads,cDataRef,cTipData,cRegANS,lGerRepas,{},1,cLocDigIgn,lUsaSIP)
			
		Else

			aBenef := ListaBenef(cDataRef)
			nLen := Len(aBenef)
			For nFor := 1 TO nLen//Um Job para cada range de recnos BA1
				StartJob("PLSIPEXP",GetEnvServer(),.F.,cEmpAnt,cFilAnt,aThreads,cDataRef,cTipData,cRegANS,lGerRepas,aBenef[nFor],nFor,cLocDigIgn,lUsaSIP)
				Sleep(2000)
			Next nFor
		
		EndIf

	EndIf

	//Job de finalizacao - migra os dados de despesas  da B3Q para B3L totalizando os itens
	//aInfo := GetUserInfoArray()
	If lContinua .And. '5' $  cTipProc //.And. aScan(aInfo,{ |x| AllTrim(x[5]) == "PLSSIPTOT" }) == 0//Nao deixo lancar o job se ele ja existir

		cTriRec := DataTrimestre(cDataRef)

		If LocalizaCompromisso(cTriRec,@cCodObr,@cAnoCmp,"",@cCdComp,cRegANS)
			CENDELTOT(cRegANS,cCodObr,cAnoCmp,cCdComp)
		EndIf

		StartJob("PLSSIPTOT",GetEnvServer(),.F.,cEmpAnt,cFilAnt,cRegANS,cDataRef,.F.)

	EndIf

	PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Jobs criados PLSJOBSIP",ARQUIVO_LOG)

Return 

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} CENDELTOT

Funcao criada para deletar os totais antigos

@author everton.mateus
@since 10/10/2017
/*/
//--------------------------------------------------------------------------------------------------
Function CENDELTOT(cCodOpe,cCodObr,cAnoCmp,cCdComp,cItem,cTrioco,cUF)
	Local cSql := ""
	Local nRet := 0
	Default cItem		:= ""
	Default cTrioco	:= ""
	Default cUF	:= ""

	PlsAtuMonitor(1,"Limpando criticas")

	PlsLogFil("Data;" + DTOS(Date()) + ";Hora;" + Time() + ";CENDELTOT Inicio",ARQUIVO_LOG)

	cSql := " DELETE FROM " + RetSqlName('B3F') + " B3F "
	cSql += " WHERE B3F_ORICRI = 'B3L' "
	cSql := " AND B3F_CHVORI IN (SELECT B3L.R_E_C_N_O_ FROM " + RetSqlName('B3L') + " B3L "
	cSql += " WHERE "
	cSql += "	B3L_FILIAL = '" + xFilial('B3L') + "' "
	cSql += "	AND B3L_CODOPE = '" + cCodOpe + "' "
	cSql += "	AND B3L_CODOBR = '" + cCodObr + "' "
	cSql += "	AND B3L_ANOCMP = '" + cAnoCmp + "' "
	cSql += "	AND B3L_CDCOMP = '" + cCdComp + "' "
	If !Empty(cItem)
		cSql += "	AND B3L_CLAINT = '" + cItem + "' "
		cSql += "	AND B3L_TRIOCO = '" + cTrioco + "' "
		cSql += "	AND B3L_UF = '" + cUF + "' "
	EndIf
	cSql += "	AND (B3L_EVEDES = B3L_MATRIC OR (B3L_CDTPTB = '' AND B3L_CODEVE = '') ) )"
		
	nRet := TCSQLEXEC(cSql)
	If nRet >= 0 .AND. SubStr(Alltrim(Upper(TCGetDb())),1,6) == "ORACLE"
		nRet := TCSQLEXEC("COMMIT")
	Endif

	PlsAtuMonitor(1,"Limpando despesas")

	cSql := " DELETE FROM " + RetSqlName('B3L')
	cSql += " WHERE "
	cSql += "	B3L_FILIAL = '" + xFilial('B3L') + "' "
	cSql += "	AND B3L_CODOPE = '" + cCodOpe + "' "
	cSql += "	AND B3L_CODOBR = '" + cCodObr + "' "
	cSql += "	AND B3L_ANOCMP = '" + cAnoCmp + "' "
	cSql += "	AND B3L_CDCOMP = '" + cCdComp + "' "
	cSql += "	AND (B3L_EVEDES = B3L_MATRIC OR (B3L_CDTPTB = '' AND B3L_CODEVE = '') )"
	If !Empty(cItem)
		cSql += "	AND B3L_CLAINT = '" + cItem + "' "
		cSql += "	AND B3L_TRIOCO = '" + cTrioco + "' "
		cSql += "	AND B3L_UF = '" + cUF + "' "
	EndIf
		
	nRet := TCSQLEXEC(cSql)
	If nRet >= 0 .AND. SubStr(Alltrim(Upper(TCGetDb())),1,6) == "ORACLE"
		nRet := TCSQLEXEC("COMMIT")
	Endif

	PlsLogFil("Data;" + DTOS(Date()) + ";Hora;" + Time() + ";Termino Inicio",ARQUIVO_LOG)

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} AdicionaThreads

Funcao criada para alimentar de forma padronizada a matriz de threads

@param aThreads		Matriz com as informacoes referente as threads
@param nTipProc		Tipo de processamento a ser realizado

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function AdicionaThreads(aThreads,nTipProc)
	Default aThreads	:= {}
	Default nTipProc	:= 0

	aAdd(aThreads,{;
		{2},;								//01-
	"JobSIP"+StrZero(nTipProc,2),;		//02-
	"Nao",;								//03-
	nTipProc,;							//04-
	0,;									//05-
	Time(),;							//06-
	"",;								//07-
	"",;								//08-
	"JobSIPSta"+StrZero(nTipProc,2),;	//09-
	"BR_VERDE",;						//10-
	"JobSIPPerc"+StrZero(nTipProc,2),;	//11-
	Nil,;								//12-
	"JobSIPProc"+StrZero(nTipProc,2),;	//13-
	"JobSIPEvPr"+StrZero(nTipProc,2),;	//14-
	0,;									//15-
	"JobSIPEvDs"+StrZero(nTipProc,2),;	//16-
	0,;									//17-
	"Normal",;							//18-
	0,;									//19-
	0,;									//20-
	.F.,;								//21-
	{},;								//22-
	})

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSIPDES

Funcao criada para carregar eventos x despesas na tabela temporaria do SIP - B3Q

@param cEmp			Empresa do sistema
@param cFil			Filial do sistema
@param aThreads	Informacoes da thread
@param cDataRef	Data de referencia
@param cTipData	1-Digitacao,2-Pagamento,3-Procedimento
@param cRegANS		Numero de registro da operadora na ANS
@param lGerRepass	Indica se gera .T. ou nao .F. grupo empresa de repasse
@param nThread		Numero da thread
@param nQuinzena	Indica se 1 - primeira ou 2 - segunda quinzena do mes a ser processada
@param aLotePgto	Informacoes sobre o lote de pagamento a ser processado
@param cLocDigIgn	Lista de locais de digitacao a serem ignorados

@return lRetorno	Retorna Verdadeiro (.T.) para processamento ok e (.F.) para problema

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSIPDES(cEmp,cFil,aThreads,cDataRef,cTipData,cRegANS,lGerRepas,nThread,nQuinzena,aLotePgto,cLocDigIgn,lQryInter)
	Local lRetorno		:= .T.
	Local lPacote		:= .F.
	Local lProSemCla	:= .F.//.T. - procedimento tem classificacao; .F. - procedimento NAO tem classificacao
	Local cChaveGuia	:= ""
	Local cChaveProd	:= ""
	Local cMatric		:= ""
	Local cCodObri		:= ""
	Local cAnoComp		:= ""
	Local cSazComp		:= ""
	Local cCodComp		:= ""
	Local cAlias	 	:= 'TRBDES'
	Local nRecnoBD7	:= 0
	Local nQtdRegPro	:= 0 //Quantidade de registros processados
	Local nQtdRegLid	:= 0 //Quantidade de registros lidos
	Local aClasEven	:= {} //Matriz com dados da classificacao do evento
	Local aProSemCla	:= {}
	Local aClasEspe	:= {}
	Local aProduto		:= {}
	Local aForSeg		:= {}
	Local nPulaRepa	:= 0
	Local nPulaProd	:= 0
	Local nPulaEstor	:= 0
	Local nPulaSolic	:= 0
	Local nSemClass	:= 0
	Local nPacote		:= 0
	Local nRegSel		:= 0
	Local nQtdPacote	:= 0 //Quantidade de registros procesados pelo pacote
	Local nIdade		:= 0 //Idade do beneficiario
	Local nAtuMonitor:= 0
	Default nThread		:= 0
	Default nQuinzena	:= 1
	Default aLotePgto	:= {}
	Default cLocDigIgn	:= ""
	Default lQryInter	:= .F.

	PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Inicio PLSIPDES " + Iif(lQryInter,"BE4","BD5") + " (" + AllTrim(Str(nThread)) + AllTrim(Str(nQuinzena)) + ")",ARQUIVO_LOG)

	RpcSetType(3)
	RpcSetEnv(cEmp,cFil,,,'PLS')

	PlsAtuMonitor(1,"PLSSIPDES " + Iif(lQryInter,"BE4","BD5") + " (" + AllTrim(Str(nThread)) + AllTrim(Str(nQuinzena)) + ")")

	cTriRec := DataTrimestre(cDataRef)
	If !LocalizaCompromisso(cTriRec,@cCodObri,@cAnoComp,@cSazComp,@cCodComp,cRegANS)
		PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] PLSIPDES " + Iif(lQryInter,"BE4","BD5") + " (" + AllTrim(Str(nThread)) + AllTrim(Str(nQuinzena)) + ") nao foi possivel localizar o compromisso",ARQUIVO_LOG)
		lRetorno := .F.
	EndIf

	If Empty(cLocDigIgn)
		cLocDigIgn := RetLocIgn()
	EndIf

	bBlock := ErrorBlock( { |e| ChecErro(e,nThread) } )
	BEGIN SEQUENCE

		If Len(aLotePgto) >= 5 .And. !aLotePgto[5] .And. CarregaB3L(cAlias,aLotePgto)//Exclusao do pagamento
	
			ExcDesp(cAlias)
			lRetorno := .F.
	
		EndIf

		Inicializa()
/*
//Essa parte serve para fazer um count dos registros antes de processar.
//Se a imformação for pertinente durante a implantação pode descomentar senão deixe comentado, pois o count e demorado...
If CarregaDados(cAlias,cDataRef,cTipData,cRegANS,nThread,0,nQuinzena,aLotePgto,.T.,cLocDigIgn)
nRegSel := (cAlias)->Total
EndIf
*/
		If lRetorno .And. CarregaDados(cAlias,cDataRef,cTipData,cRegANS,nThread,0,nQuinzena,aLotePgto,,cLocDigIgn,lQryInter)
	
			aClasEspe := IniciaEspecialidade()
			aProduto := IniciaProduto()

			While !(cAlias)->(Eof())
		
				lProSemCla := .T.
				nQtdRegLid++
				nAtuMonitor++
				LimpaArray(@aClasEven)
				nRecnoBD7	:= (cAlias)->RECNOBD7
				cChaveGuia	:= (cAlias)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
				cMatric		:= (cAlias)->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_DIGITO)
				lPacote		:= (cAlias)->BR8_TPPROC == "6"
		
				If nAtuMonitor % 1000 == 0 .Or. nAtuMonitor == 1
					PlsAtuMonitor(nQtdRegLid,"PLSSIPDES " + Iif(lQryInter,"BE4","BD5") + " (" + AllTrim(Str(nThread)) + AllTrim(Str(nQuinzena)) + "): " + AllTrim(Str(nQtdRegPro)) + " processados de " + AllTrim(Str(nQtdRegLid)) + " lidos. Total de Selecionados " + AllTrim(Str(nRegSel)) )
				EndIf
		
				/*		ALGUNS DESCARTES JA FACO AQUI		*/
		
				If !lGerRepas .And. PulaRepasse(cAlias,@cChaveGuia)//Despreza usuario de grupo empresa de repasse
					nPulaRepa++
					Loop
			
				EndIf
		
				cChaveProd := PegaProduto(cAlias) //Vou pegar o produto na familia ou beneficiario
		
				If PulaProduto(cAlias,cChaveProd,@aProduto)//Despreza produto nao informado a ANS
					nPulaProd++
					Loop
			
				EndIf
		
				If PulaEstorno(cAlias,@cChaveGuia)//Despreza guias de consulta e servico estornadas
					nPulaEstor++
					Loop
			
				EndIf
		
				If (cAlias)->BD7_TIPGUI == '03' //A principio nao vou considerar as guias de solicitacao de internacao
					nPulaSolic++
					ProximaGuia(cAlias,cChaveGuia)
					Loop
			
				EndIf
		
		//Para procedimentos sem classificacao como mat/med por exemplo eu somo o valor e atribuo ao evento principal
				If !lPacote .And. Empty((cAlias)->BR8_TPCONS) .And. Empty((cAlias)->BR8_CLASIP) .And. Empty((cAlias)->BR8_CLASP2)  .And. ( (cAlias)->BD7_TIPGUI == '02' .And. !( (cAlias)->BR8_TPPROC $ "1,2,3,9" ) )
			
					cCodPro := AllTrim((cAlias)->BD7_CODPAD) + AllTrim((cAlias)->BD7_CODPRO)
					lConsulta := PlsIsCon((cAlias)->BD7_CODPAD,(cAlias)->BD7_CODPRO)
					cDataProc := Iif( !Empty((cAlias)->BD7_DATPRO),(cAlias)->BD7_DATPRO,(cAlias)->BD6_DATPRO )
					cTipoProc := (cAlias)->BR8_TPPROC
					nVlrDesp := (cAlias)->BD7_VLRPAG
					cTrimOcor := DataTrimestre(cDataProc,"3")
					cChvGuiGrv := (cAlias)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV)
					cMatric := (cAlias)->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_DIGITO)
					cUF := Iif( !Empty((cAlias)->BA1_ESTADO),(cAlias)->BA1_ESTADO,"ZZ")
					nIdade := Calc_Idade(STOD(cDataProc),STOD((cAlias)->BA1_DATNAS))
					dDatInt := CTOD("")
					dDatAlta := CTOD("")
					cHoraAlta := ""
					cTrimReco := DataTrimestre(DataReconhece(cAlias,cTipData),"3")
					nQtdNasViv := 0
					cDente := ""
					cGuiInt := ""
					
					aClasEven := {/*1*/cCodPro,/*2*/lConsulta,/*3 cClaSIPSer*/"",/*4 cClaSIPEsp*/"",/*5 cClaSIPInt*/"",/*6 nQtdeReal*/0,/*7*/cDataProc,/*8*/cTipoProc,/*9*/nVlrDesp,/*10*/cTrimOcor,;
						/*11 cGrupoInt*/"",/*12 cRegimeInt*/"",/*13*/cChvGuiGrv,/*14*/cMatric,/*15*/cUF,/*16 cCID*/"",/*17*/nIdade,/*18*/dDatInt,/*19 cHoraInt*/"",/*20*/dDatAlta,;
						/*21*/cHoraAlta,/*22*/cTrimReco,/*23*/nQtdNasViv,/*24*/cDente,/*25*/cGuiInt}
					
					
					aAdd(aProSemCla,{cRegANS,cCodObri,cAnoComp,cCodComp,(cAlias)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV),cMatric,(cAlias)->BD7_VLRPAG,aClone(aClasEven)})
					(cAlias)->(dbSkip())
					nSemClass++
					lProSemCla := .F.
					Loop
			
				EndIf
		
				/*		VOU CHAMAR AS CLASSIFICACOES		*/
		
				If lPacote //Pacote
			
					nQtdPacote := TrataPacote(cAlias,cRegANS,cChaveGuia,cTipData,@nQtdRegPro,cCodObri,cAnoComp,cCodComp)
					nQtdRegPro += nQtdPacote//Isso pode fazer com que os processados sejam mais do que os lidos
			
				ElseIf (cAlias)->BD7_TIPGUI $ '05,06' .OR. !Empty((cAlias)->BD5_GUIINT) //guias de resumo de internacao, de honorario individual ou que possua vinculo com internacao
			
					aClasEven := ClassInternacao(cAlias,cChaveGuia,cTipData,lPacote,@nIdade,@aClasEspe)
			
				ElseIf (cAlias)->BD7_TIPGUI $ '01,02' //guias de consulta e sadt
			
					aClasEven := ClassSADT(cAlias,cChaveGuia,cTipData,lPacote,@nIdade,@aClasEspe)
			
				Else
			
					ProximaGuia(cAlias,cChaveGuia)
					//LimpaArray(@aProSemCla)
					nPacote++
					Loop
			
				EndIf
		
				/*		IMPLEMENTACAO DE EXCECOES		*/
				If !lPacote
		
					If AllTrim(aClasEven[1]) == '40601137' .And. ( nIdade < 25 .Or. nIdade > 59 )
						aClasEven[3] := 'C3'
						aClasEven[4] := 'C3'
						aClasEven[5] := 'C3'
					EndIf
		
					If AllTrim(SubStr(aClasEven[1],3)) $ '40808033,40808041,40808173' .And. ( nIdade >= 50 .And. nIdade <= 69 )
						aClasEven[3] := 'C101'
						aClasEven[4] := 'C101'
						aClasEven[5] := 'C101'
					EndIf
		
					If AllTrim(aClasEven[1]) $ '40303136,40303250' .And. ( nIdade >= 50 .And. nIdade <= 69 )
						aClasEven[3] := 'C14'
						aClasEven[4] := 'C14'
						aClasEven[5] := 'C14'
					EndIf
		
				EndIf
				/*		GRAVACAO DO EVENTO X DESPESA		*/
		
				If !lPacote .And. TmpIncDesp(cRegANS,cCodObri,cAnoComp,cCodComp,aClasEven,@aForSeg,lProSemCla)
			
					nQtdRegPro++
			
				EndIf
		
				/*		EVENTO PRINCIPAL RECEBE DEMAIS VALORES		*/
				If SubStr(cChaveGuia,1,Len(cChaveGuia)-3) <> (cAlias)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV)//Se mudei de guia
			
					If Len(aProSemCla) > 0 .And. Len(aProSemCla[1,8]) > 0//Tenho eventos da guia sem classificacao
				
						AtuPrinc(aProSemCla)//Atribuo os valores sem classificacao ao evento principal
				
					EndIf
			
				EndIf
		
				/*		PROXIMO EVENTO X DESPESA		*/
				If nRecnoBD7 == (cAlias)->RECNOBD7
			
					(cAlias)->(dbSkip())
			
				EndIf
		
			EndDo //!(cAlias)->(Eof())
	
		EndIf //CarregaDados()

//Caso o ultimo registro tenha sido um evento sem classificacao
		If Len(aProSemCla) > 0 .And. Len(aProSemCla[1,8]) > 0
	
			AtuPrinc(aProSemCla)
	
		ElseIf !(cAlias)->(Eof())
			
			cCodPro := AllTrim((cAlias)->BD7_CODPAD) + AllTrim((cAlias)->BD7_CODPRO)
			lConsulta := PlsIsCon((cAlias)->BD7_CODPAD,(cAlias)->BD7_CODPRO)
			cDataProc := Iif( !Empty((cAlias)->BD7_DATPRO),(cAlias)->BD7_DATPRO,(cAlias)->BD6_DATPRO )
			cTipoProc := (cAlias)->BR8_TPPROC
			nVlrDesp := (cAlias)->BD7_VLRPAG
			cTrimOcor := DataTrimestre(cDataProc,"3")
			cChvGuiGrv := (cAlias)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV)
			cMatric := (cAlias)->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_DIGITO)
			cUF := Iif( !Empty((cAlias)->BA1_ESTADO),(cAlias)->BA1_ESTADO,"ZZ")
			nIdade := Calc_Idade(STOD(cDataProc),STOD((cAlias)->BA1_DATNAS))
			dDatInt := CTOD("")
			dDatAlta := CTOD("")
			cHoraAlta := ""
			cTrimReco := DataTrimestre(DataReconhece(cAlias,cTipData),"3")
			nQtdNasViv := 0
			cDente := ""
			cGuiInt := ""
					
			aClasEven := {/*1*/cCodPro,/*2*/lConsulta,/*3 cClaSIPSer*/"",/*4 cClaSIPEsp*/"",/*5 cClaSIPInt*/"",/*6 nQtdeReal*/0,/*7*/cDataProc,/*8*/cTipoProc,/*9*/nVlrDesp,/*10*/cTrimOcor,;
				/*11 cGrupoInt*/"",/*12 cRegimeInt*/"",/*13*/cChvGuiGrv,/*14*/cMatric,/*15*/cUF,/*16 cCID*/"",/*17*/nIdade,/*18*/dDatInt,/*19 cHoraInt*/"",/*20*/dDatAlta,;
				/*21*/cHoraAlta,/*22*/cTrimReco,/*23*/nQtdNasViv,/*24*/cDente,/*25*/cGuiInt}
	
			aAdd(aProSemCla,{cRegANS,cCodObri,cAnoComp,cCodComp,"","",0,aClone(aClasEven)})
	
		EndIf

		LimpaArray(@aProSemCla)

		cStr := "Pulou " + Alltrim(Str(nPulaRepa)) + " repasses " + CRLF + ;
			"Pulou " + Alltrim(Str(nPulaProd)) + " produtos " + CRLF +;
			"Pulou " +  Alltrim(Str(nPulaEstor)) + " estornos " + CRLF +;
			"Pulou " +  Alltrim(Str(nPulaSolic)) + " solicitações " + CRLF +;
			"Total de Itens sem classificação " +  Alltrim(Str(nSemClass)) + " " + CRLF +;
			"Total de Processados " +  Alltrim(Str(nQtdRegPro)) + " " + CRLF +;
			"Total de Lidos " +  Alltrim(Str(nQtdRegLid)) + " " + CRLF +;
			"Total de Selecionados " +  Alltrim(Str(nRegSel)) + " " + CRLF +;
			"Total de Pacotes " +  Alltrim(Str(nPacote)) + " " + CRLF

		PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Resultado da Thread " + Iif(lQryInter,"BE4","BD5") + " (" + AllTrim(Str(nThread)) + AllTrim(Str(nQuinzena)) + ")" + cStr,ARQUIVO_LOG)

	END SEQUENCE
	ErrorBlock(bBlock)

	If lRetorno .And. Select(cAlias) > 0
		(cAlias)->(dbCloseArea())
	EndIf

	PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Termino da Thread PLSIPDES " + Iif(lQryInter,"BE4","BD5") + " (" + AllTrim(Str(nThread)) + AllTrim(Str(nQuinzena)) + ")" ,ARQUIVO_LOG)

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSIPACU

Funcao criada para carregar despesa de alto custo na tabela temporaria do SIP - B3Q

@param cEmp			Empresa do sistema
@param cFil			Filial do sistema
@param aThreads	Informacoes da thread
@param cDataRef	Data de referencia
@param cTipData	1-Digitacao,2-Pagamento,3-Procedimento
@param cRegANS		Numero de registro da operadora na ANS
@param lGerRepass	Indica se gera .T. ou nao .F. grupo empresa de repasse
@param cLocDigIgn	Lista de locais de digitacao a serem ignorados

@return lRetorno	Retorna Verdadeiro (.T.) para processamento ok e (.F.) para problema

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSIPACU(cEmp,cFil,aThreads,cDataRef,cTipData,cRegANS,lGerRepas,cLocDigIgn)
	Local lRetorno		:= .T.
	Local cChaveGuia	:= ""
	Local cChaveProd	:= ""
	Local cMatric		:= ""
	Local cCodObri		:= ""
	Local cAnoComp		:= ""
	Local cSazComp		:= ""
	Local cCodComp		:= ""
	Local cAlias	 	:= 'TRBACU'
	Local nRecnoBD7	:= 0
	Local nTerminal	:= 0
	Local nIncluidos	:= 0
	Local aClasEven	:= {} //Matriz com dados da classificacao do evento
	Local aClasEspe	:= {}
	Local aProduto		:= {}

	PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Inicio PLSIPACU",ARQUIVO_LOG)

	RpcSetType(3)
	RpcSetEnv(cEmp,cFil,,,'PLS')

	PlsAtuMonitor(1,"PLSIPACU: importando alto custo" )

	cTriRec := DataTrimestre(cDataRef)
	If !LocalizaCompromisso(cTriRec,@cCodObri,@cAnoComp,@cSazComp,@cCodComp,cRegANS)
		PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] PLSIPACU(" + AllTrim(Str(nThread)) + AllTrim(Str(nQuinzena)) + ") nao foi possivel localizar o compromisso",ARQUIVO_LOG)
		lRetorno := .F.
	EndIf

	If Empty(cLocDigIgn)
		cLocDigIgn := RetLocIgn()
	EndIf

	bBlock := ErrorBlock( { |e| ChecErro(e) } )
	BEGIN SEQUENCE
	
		aClasEspe := IniciaEspecialidade()
		aProduto := IniciaProduto()

		If CarregaDados(cAlias,cDataRef,cTipData,cRegANS,0,{},1,{},,cLocDigIgn)
	
			While !(cAlias)->(Eof())
		
				nRecnoBD7	:= (cAlias)->RECNOBD7
				cChaveGuia	:= (cAlias)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
				cMatric		:= (cAlias)->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_DIGITO)
		
				PlsAtuMonitor(@nTerminal,"PLSSIPACU: Incluidos[" + AllTrim(Str(nIncluidos)) + "]" )
		
				/*		ALGUNS DESCARTES JA FACO AQUI		*/
		
				If !lGerRepas .And. PulaRepasse(cAlias,@cChaveGuia)//Despreza usuario de grupo empresa de repasse
			
					Loop
			
				EndIf
		
				cChaveProd := PegaProduto(cAlias) //Vou pegar o produto na familia ou beneficiario
		
				If PulaProduto(cAlias,cChaveProd,@aProduto)//Despreza produto nao informado a ANS
			
					Loop
			
				EndIf
		
				If PulaEstorno(cAlias,@cChaveGuia)//Despreza guias de consulta e servico estornadas
			
					Loop
			
				EndIf
		
				/*		VOU CHAMAR AS CLASSIFICACOES		*/
		
				If (cAlias)->BD7_TIPGUI == '03'
			
					ProximaGuia(cAlias,cChaveGuia)
					Loop
			
				ElseIf (cAlias)->BD7_TIPGUI $ '05,06' .OR. !Empty((cAlias)->BD5_GUIINT)
			
					aClasEven := ClassInternacao(cAlias,cChaveGuia,cTipData,/*lPacote*/,/*@nIdade*/,@aClasEspe)//cAlias,cChaveGuia,cTipData,lPacote,@nIdade,@aClasEspe
			
				ElseIf (cAlias)->BD7_TIPGUI $ '01,02'
			
					aClasEven := ClassSADT(cAlias,cChaveGuia,cTipData,/*lPacote*/,/*@nIdade*/,@aClasEspe)
			
				Else
			
					ProximaGuia(cAlias,cChaveGuia)
					Loop
			
				EndIf
		
				/*		GRAVACAO DO EVENTO X DESPESA		*/
		
				If LocalizaCompromisso(aClasEven[10],@cCodObri,@cAnoComp,@cSazComp,@cCodComp,cRegANS) .And.;
						!ExisteDespesa(cRegANS,cCodObri,cAnoComp,cCodComp,cChaveGuia,cMatric,cAlias,"",aClasEven,,,,"",aClasEven[15])
			
					If TmpIncDesp(cRegANS,cCodObri,cAnoComp,cCodComp,aClasEven)
						nIncluidos++
					EndIf
			
				EndIf
		
				/*		PROXIMO EVENTO X DESPESA		*/
				If nRecnoBD7 == (cAlias)->RECNOBD7
			
					(cAlias)->(dbSkip())
			
				EndIf
				nTerminal++
		
			EndDo //!(cAlias)->(Eof())
	
		EndIf //CarregaDados()

	END SEQUENCE
	ErrorBlock(bBlock)

	If select(cAlias) > 0
		(cAlias)->(dbCloseArea())
	EndIf

	PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Termino PLSIPACU",ARQUIVO_LOG)

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSIPREE

Funcao criada para carregar reembolsos na tabela temporaria do SIP - B3Q

@param cEmp			Empresa do sistema
@param cFil			Filial do sistema
@param aThreads	Informacoes da thread
@param cDataRef	Data de referencia
@param cTipData	1-Digitacao,2-Pagamento,3-Procedimento
@param cRegANS		Numero de registro da operadora na ANS
@param lGerRepass	Indica se gera .T. ou nao .F. grupo empresa de repasse
@param cLocDigIgn	Lista de locais de digitacao a serem ignorados

@return lRetorno	Retorna Verdadeiro (.T.) para processamento ok e (.F.) para problema

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSIPREE(cEmp,cFil,aThreads,cDataRef,cTipData,cRegANS,lGerRepas,cLocDigIgn,nThread,cChvRee,lExcRee)
	Local lRetorno		:= .T.
	Local cChaveGuia	:= ""
	Local cChaveProd	:= ""
	Local cMatric		:= ""
	Local cCodObri		:= ""
	Local cAnoComp		:= ""
	Local cSazComp		:= ""
	Local cCodComp		:= ""
	Local cAlias	 	:= 'TRBREE'
	Local nRecnoBD7	:= 0
	Local nTerminal	:= 0
	Local nIncluidos	:= 0
	Local aClasEven	:= {} //Matriz com dados da classificacao do evento
	Local aClasEspe	:= {}
	Local aProduto		:= {}
	Local aLotePagto := {}
	Default nThread	:= 1
	Default cChvRee	:= ""
	Default lExcRee	:= .F.

	RpcSetType(3)
	RpcSetEnv(cEmp,cFil,,,'PLS')
	
	aClasEspe := IniciaEspecialidade()
	aProduto := IniciaProduto()

	PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Inicio PLSIPREE [" + AllTrim(Str(nThread)) + "]",ARQUIVO_LOG)

	PlsAtuMonitor(1,"PLSIPREE [" + AllTrim(Str(nThread)) + "] importando reembolso" )

	If Empty(cLocDigIgn)
		cLocDigIgn := RetLocIgn()
	EndIf

	cTriRec := DataTrimestre(cDataRef)
	If !LocalizaCompromisso(cTriRec,@cCodObri,@cAnoComp,@cSazComp,@cCodComp,cRegANS)
		PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] PLSIPACU(" + AllTrim(Str(nThread)) + AllTrim(Str(nQuinzena)) + ") nao foi possivel localizar o compromisso",ARQUIVO_LOG)
		lRetorno := .F.
	EndIf

	bBlock := ErrorBlock( { |e| ChecErro(e,nThread) } )
	BEGIN SEQUENCE
	
		If lExcRee .And. !Empty(cChvRee)

			ExcDespRee(cRegANS,cCodObri,cAnoComp,cCodComp,cChvRee)
			lRetorno := .F.

		EndIf

		If !Empty(cChvRee)
			aAdd(aLotePagto,SubStr(cChvRee,1,4))
			aAdd(aLotePagto,SubStr(cChvRee,5,4))
			aAdd(aLotePagto,SubStr(cChvRee,9,8))
			aAdd(aLotePagto,SubStr(cChvRee,17,8))
		EndIf

		If lRetorno .And. CarregaDados(cAlias,cDataRef,cTipData,cRegANS,nThread,{}    ,0       ,aLotePagto,.F.   ,cLocDigIgn,.F.)
	
			While !(cAlias)->(Eof())
		
				nRecnoBD7	:= (cAlias)->RECNOBD7
				cChaveGuia	:= (cAlias)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
				cMatric		:= (cAlias)->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_DIGITO)
		
				PlsAtuMonitor(@nTerminal,"PLSSIPREE [" + AllTrim(Str(nThread)) + "] Incluidos[" + AllTrim(Str(nIncluidos)) + "]" )
		
				/*		ALGUNS DESCARTES JA FACO AQUI		*/
		
				If !lGerRepas .And. PulaRepasse(cAlias,@cChaveGuia)//Despreza usuario de grupo empresa de repasse
			
					Loop
			
				EndIf
		
				cChaveProd := PegaProduto(cAlias) //Vou pegar o produto na familia ou beneficiario
		
				If PulaProduto(cAlias,cChaveProd,@aProduto)//Despreza produto nao informado a ANS
			
					Loop
			
				EndIf
		
				/*		VOU CHAMAR A CLASSIFICACAO		*/
		
				If (cAlias)->BD7_TIPGUI == '04'
			
					aClasEven := ClassSADT(cAlias,cChaveGuia,cTipData)
			
				Else
			
					ProximaGuia(cAlias,cChaveGuia)
					PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] PLSIPREE despesa não reembolso [" + AllTrim(cChaveGuia) + "]",ARQUIVO_LOG)
					Loop
			
				EndIf
		
				/*		GRAVACAO DO REEMBOLSO		*/
		
				If !ExisteDespesa(cRegANS,cCodObri,cAnoComp,cCodComp,cChaveGuia,cMatric,cAlias,"",aClasEven,,,,"",aClasEven[15])
			
					If TmpIncDesp(cRegANS,cCodObri,cAnoComp,cCodComp,aClasEven)
						nIncluidos++
					EndIf
			
				EndIf
		
				/*		PROXIMO REEMBOLSO		*/
				If nRecnoBD7 == (cAlias)->RECNOBD7
			
					(cAlias)->(dbSkip())
			
				EndIf
				nTerminal++
		
			EndDo //!(cAlias)->(Eof())
	
		EndIf //CarregaDados()

	END SEQUENCE
	ErrorBlock(bBlock)

	If select(cAlias) > 0
		(cAlias)->(dbCloseArea())
	EndIf

	PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Termino PLSIPREE [" + AllTrim(Str(nThread)) + "]",ARQUIVO_LOG)

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSIPEXP

Funcao criada para carregar beneficiarios expostos na tabela temporaria do SIP - B3Q

@param cEmp			Empresa do sistema
@param cFil			Filial do sistema
@param aThreads	Informacoes da thread
@param cDataRef	Data de referencia
@param cTipData	1-Digitacao,2-Pagamento,3-Procedimento
@param cRegANS		Numero de registro da operadora na ANS
@param lGerRepass	Indica se gera .T. ou nao .F. grupo empresa de repasse
@param aBenef		Informacoes do beneficiario
@param nThread		Numero da thread
@param cLocDigIgn	Lista de locais de digitacao a serem ignorados

@return lRetorno	Retorna Verdadeiro (.T.) para processamento ok e (.F.) para problema

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSIPEXP(cEmp,cFil,aThreads,cDataRef,cTipData,cRegANS,lGerRepas,aBenef,nThread,cLocDigIgn,lUsaSIP)
	Local lRetorno		:= .T.
	Local lAtenOdon	:= .F.
	Local lPodeBR8		:= .F.
	Local lIdade		:= .F.
	Local lSexo			:= .F.
	Local cSexo			:= ""
	Local cCodSeg		:= ""
	Local cAlias		:= "TRBEXP"
	Local cChaveProd	:= ""
	Local cClaSIP		:= ""
	Local cCodObri		:= ""
	Local cAnoComp		:= ""
	Local cSazComp		:= ""
	Local cCodComp		:= ""
	Local cDatCar		:= ""
	Local cClaCar		:= ""
	Local cForCon		:= ""
	Local cDataReal	:= cDataRef
	Local cDataBlo		:= ""
	Local aNatSaude	:= {}
	Local aNatSaBkp	:= {}
	Local aNatSaIte	:= {}
	Local aSomaTotal	:= {}
	Local nPosCar		:= 0
	Local nPosIte		:= 0
	Local nIdade		:= 0
	Local nFor			:= 0
	Local nTerminal	:= 0
	Local nSeconds		:= 0
	Local nDifSec		:= 0
	Local nIncluidos	:= 0
	Local dDtIniTri	:= STOD(DataTrimestre(cDataRef,"1"))
	Local dDtFinTri	:= STOD(DataTrimestre(cDataRef,"2"))
	Default nThread	:= 0
	Default aBenef	:= {}
	Default lUsaSIP	:= .T.

	PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Inicio Thread PLSIPEXP(" + AllTrim(Str(nThread)) + ")",ARQUIVO_LOG)

	RpcSetType(3)
	RpcSetEnv(cEmp,cFil,,,'PLS')
	PlsAtuMonitor(@nTerminal,"PLSIPEXP(" + AllTrim(Str(nThread)) + ") beneficiarios expostos" )
	cTriRec := DataTrimestre(cDataRef)

	bBlock := ErrorBlock( { |e| ChecErro(e,nThread) } )
	BEGIN SEQUENCE

		If !LocalizaCompromisso(cTriRec,@cCodObri,@cAnoComp,@cSazComp,@cCodComp,cRegANS)
			PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] PLSIPEXP(" + AllTrim(Str(nThread)) + "): nao foi possivel localizar o compromisso",ARQUIVO_LOG)
			lRetorno := .F.
		EndIf

		aNatSaude := PegaNatSaude()//carrego as naturezas de saude no formato {Codigo,0, / / ,Idade Ini,Idade Fin,Sexo,Nivel}
		aNatSaBkp := aClone(aNatSaude)

		Inicializa()

		If lRetorno .And. CarregaDados(cAlias,cDataRef,cTipData,cRegANS,nThread,aBenef)
	
			While !(cAlias)->(Eof())//Beneficiarios
		
				nSeconds := Seconds()
		
				If !lGerRepas .And. PulaRepasse(cAlias,(cAlias)->(BA1_CODINT+BA1_CODEMP))
			
					(cAlias)->(dbSkip())
					Loop
			
				EndIf
		
				If (cAlias)->BA1_DATINC > cDataRef .Or. BenefBloqueio(cAlias,cDataRef,@cDataBlo)//Ignora beneficiario bloqueados no periodo ou incluidos apos o periodo
			
					(cAlias)->(dbSkip())
					Loop
			
				EndIf
		
				cChaveProd := PegaProduto(cAlias,@lPodeBR8,@cCodSeg,@lAtenOdon,@cForCon)//Vou pegar o produto na familia ou beneficiario, segmentacao, forma de contratacao e se atende odonto
		
				If PulaProduto(cAlias,cChaveProd)//Despreza produto nao informado a ANS
			
					(cAlias)->(dbSkip())
					Loop
			
				EndIf
		
				aNatSaude := {}
				aNatSaude := aClone(aNatSaBkp)
				dDatNas := STOD((cAlias)->BA1_DATNAS)
				nIdade	:= Calc_Idade(dDataBase,dDatNas)
				cSexo	:= (cAlias)->BA1_SEXO
				cDatCar	:= (cAlias)->BA1_DATCAR
		
				//Função que encapsula o carregamento de coberturas
				//Será utilizado aqui e nas funções do PLS que alteram o cadastro de beneficiários
				If lUsaSIP
					PlCenCarCob(cAlias,(cAlias)->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),(cAlias)->(BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB),cChaveProd,cDatCar,;
						@nIncluidos,lAtenOdon,aNatSaude,lPodeBR8,(cAlias)->BA1_CODINT,cDataRef,cRegANS,cCodObri,cAnoComp,cCodComp,.T.,cSexo,dDatNas,cCodSeg,cForCon,STOD(cDataBlo))
				EndIf
				
				(cAlias)->(dbSkip())
				nTerminal++
				nDifSec := Seconds() - nSeconds
				PlsAtuMonitor(@nTerminal,"PLSIPEXP(" + AllTrim(Str(nThread)) + "): Incluidos[" + AllTrim(Str(nIncluidos)) + "]" )
		//PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] " + cAlias + "(" + AllTrim(Str(nThread)) + "1) [" + AllTrim(Str(nDifSec)) + "]: ",ARQUIVO_LOG)
				cDataBlo := ""
			EndDo //!(cAlias)->(Eof()) - Beneficiarios
	
		EndIf //CarregaDados()

	END SEQUENCE
	ErrorBlock(bBlock)

	PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Termino Thread PLSIPEXP(" + AllTrim(Str(nThread)) + ")",ARQUIVO_LOG)

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ChecErro

Funcao criada para capturar o erro as variáveis __cError e __cCallStk sao private e precisam ser criadas
na rotina que ira ter o controle SEQUENCE que chama esta funcao

@param e			Referencia ao erro
@param nThread	Numero da thread em execucao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ChecErro(e,nThread)
	Default nThread := 0

	PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] ERRO PLSIPEXP (" + AllTrim(Str(nThread)) + "):"+ chr(13) +" Descrição" + e:Description + chr(13)+ "Callstack: " + e:ErrorStack,ARQUIVO_LOG)

	BREAK

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ClassSADT

Funcao criada para classificar os eventos de guias de consulta e SADT

@param cAlias		Area de trabalho corrente
@param cChaveGuia	Chave da guia no PLS
@param cTipData	1-Digitacao,2-Pagamento,3-Procedimento
@param lPacote		Indica com Verdadeiro (.T.) se estiver classificando pacote

@return aRetorno	Matriz com as informacoes para o SIP do evento classificado

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ClassSADT(cAlias,cChaveGuia,cTipData,lPacote,nIdade,aClasEspe)
	Local lConsulta	:= .F.
	Local lPacInter	:= .F.
	Local cCodEspMed	:= ""
	Local cCodProc		:= ""
	Local cClaSIPSer	:= ""
	Local cClaSIPEsp	:= ""
	Local cClaSIPInt	:= ""
	Local cTrimOcor	:= ""
	Local cTipoProc	:= ""
	Local cTrimReco	:= ""
	Local cDataProc	:= ""
	//Deixar gravar NC para UF gera a crítica: Em uma mesma forma de contratação e segmentação, quando existir um quadro nacional, ele deve ser único, não podendo existir outros 
	//quadros para mesma segmentação, contratação e data de ocorrência
	Local cUF			:= "ZZ"
	Local cCID			:= ""
	Local cHoraInt		:= ""
	Local cHoraAlta	:= ""
	Local cGrupoInt	:= ""
	Local cRegimeInt	:= ""
	Local cChvGuiGrv	:= ""
	Local cGuiInt		:= ""
	Local cDente		:= ""
	Local dDatInt		:= STOD("")
	Local dDatAlta		:= STOD("")
	Local dDatPro		:= Iif( !Empty((cAlias)->BD7_DATPRO),(cAlias)->BD7_DATPRO,(cAlias)->BD6_DATPRO )
	Local cMatric		:= (cAlias)->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_DIGITO)
	Local nVlrDesp		:= 0
	Local nQtdeReal	:= 0
	Local nQtdNasViv	:= 0
	Local aRetorno		:= {}
	Local aPacInter		:= {}
	Default aClasEspe	:= {}
	Default cAlias		:= 'TRBDES'
	Default cChaveGuia	:= ""
	Default cTipData		:= '1'
	Default lPacote		:= .T.
	Default nIdade		:= 0

	cCodProc	:= AllTrim((cAlias)->(BD7_CODPAD+BD7_CODPRO))
	lConsulta	:= PlsIsCon((cAlias)->BD7_CODPAD,(cAlias)->BD7_CODPRO)
	cClaSIPSer	:= Iif(!Empty((cAlias)->BR8_CLASIP),(cAlias)->BR8_CLASIP,"")
//Tratamento de procedimentos relacionados
	If (!Empty((cAlias)->(BD6_PROREL)) .And. (cAlias)->(BR8_TPPROC) == '0') .Or. lPacote
	
		If BR8->(msSeek(xFilial("BR8")+Iif(lPacote,(cAlias)->(BD7_CODPRO+BD7_CODPAD),(cAlias)->(BD6_PROREL)))) .And. !Empty(BR8->BR8_CLASIP)
			cClaSIPSer := BR8->BR8_CLASIP
		EndIf
	
	EndIf
	If !Empty((cAlias)->(BD7_CODESP))
		cCodEspMed	:= (cAlias)->(BD6_CODOPE+BD7_CODESP)
	Else
		cCodEspMed	:= (cAlias)->(BD6_CODOPE+BD6_CODESP)
	EndIf

	If (cAlias)->BR8_TPCONS == '1'
		cClaSIPEsp := ClassificaEspecialidade(cCodEspMed,@aClasEspe)
	EndIf

	If !lPacote
		cClaSIPInt	:= Iif(!Empty((cAlias)->BR8_CLASP2),(cAlias)->BR8_CLASP2,"")
	Else
		cClaSIPInt	:= Iif(!Empty(BR8->BR8_CLASP2),BR8->BR8_CLASP2,"")
	EndIf
	cTrimReco	:= DataTrimestre(DataReconhece(cAlias,cTipData),"3")//O trimestre de reconhecimento refere-se ao trimestre dentro do qual a operadora reconheceu a prestação de serviços 1-digitacao, 2-procedimento e 3-pagamento
	cTrimOcor	:= DataTrimestre(dDatPro,"3")//O trimestre de ocorrência refere-se ao trimestre dentro do qual ocorreu a prestação dos serviços
	cDataProc   := dDatPro
	cTipoProc 	:= Iif(!lPacote,(cAlias)->BR8_TPPROC,BR8->BR8_TPPROC)
	nQtdeReal	:= (cAlias)->BD6_QTDPRO
	cUF			:= Iif( !Empty((cAlias)->BA1_ESTADO),(cAlias)->BA1_ESTADO,"ZZ")
	cCID		:= (cAlias)->BD6_CID
	cChvGuiGrv	:= (cAlias)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV)

	If !lConsulta .And. !Empty((cAlias)->BD5_GUIINT)

		aDadInt := RetDadInt( (cAlias)->BD5_GUIINT )

		If aDadInt[1] 
		
			lPacInter	:= .T.
			cGuiInt		:= aDadInt[2]//Chave da solicitação de internação  BE4_CODOPE + BE4_CODLDP + BE4_CODPEG + BE4_NUMERO
			cGrupoInt	:= aDadInt[3]//Grupo de Internação
			cRegimeInt	:= aDadInt[4]//Regime de Internação
			cHoraInt	:= aDadInt[5]//Hora de Internação
			cHoraAlta	:= aDadInt[6]//Hora de Alta
			dDatInt		:= aDadInt[7]//Data de Internação
			dDatAlta	:= aDadInt[8]//Data de Alta
			nQtdNasViv	:= aDadInt[9]+aDadInt[10]//Nascido Vivo+Nascido Prematuro

		Else

			lPacInter	:= .F.
			cGuiInt		:= ""
			cGrupoInt	:= ""
			cRegimeInt	:= ""
			cHoraInt	:= ""
			cHoraAlta	:= ""
			dDatInt		:= STOD("")
			dDatAlta	:= STOD("")
			nQtdNasViv	:= 0

		EndIf

	EndIf

	LimpaArray(@aPacInter)

	If lPacInter .And. Empty(cGuiInt) .And. (cAlias)->BD7_TIPGUI <> '04'
		If !Empty((cAlias)->BD5_GUIINT)
			cGuiInt := (cAlias)->BD5_GUIINT
		EndIf
	Else
	//Item B - excessao - Procedimentos de vasectomia (item E) realizados em ambulatorio em paciente nao internado devem ser classificados em B - Outros atendimentos ambulatoriais
		If (cAlias)->BD7_CODPRO == '31205046'
			cClaSIPSer := 'B'
			cClaSIPEsp := 'B'
			cClaSIPInt := 'B'
		EndIf
	EndIf

	If AllTrim((cAlias)->BR8_CLASIP) $ "I33,I4,I5,I6,I7,I8,I9" .Or. AllTrim(Iif(!lPacote,(cAlias)->BR8_CLASP2,BR8->BR8_CLASP2)) $ "I33,I4,I5,I6,I7,I8,I9"
		cDente	:=  BuscaDente((cAlias)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV))
	EndIf

//Para procedimentos de consulta a classificacao vem da especialidade medica
	If lConsulta .And. !Empty(cClaSIPEsp)
		cClaSIPSer := cClaSIPEsp
	EndIf

//Se um exame do item C foi feito dentro de uma terapia ele deve ser considerado no item D - Terapia
//1-Material, 2-Medicamento, 3-Taxa e 9-Outros tambem acompanham a terapia
	If ( SubStr(cClaSIPSer,1,1) == "C" .Or. ( Empty(cClaSIPSer) .And. (cAlias)->BR8_TPPROC $ "1,2,3,9" ) ) .And. ExisteTerapia(cChaveGuia,cAlias)
		If (cAlias)->BD7_TIPGUI <> '04'
			nQtdeReal := 0
		EndIf
		cClaSIPSer := "D"
	EndIf

//Materiais, Medicamentos, Taxas e Outros serao classificados como outros atendimentos ambulatoriais
	If Empty(cClaSIPSer) .And. (cAlias)->BR8_TPPROC $ "1,2,3,9" //1-Material, 2-Medicamento, 3-Taxa e 9-Outros
		cClaExm := ExisteExame(cChaveGuia)
		If !Empty(cClaExm)
			cClaSIPSer := cClaExm
			nQtdeReal := 0
		//Else
			//cClaSIPSer := "B"//agora deixo ir procedimento sem classificacao
		EndIf
	EndIf

	nIdade := Calc_Idade(STOD(cDataProc),STOD((cAlias)->BA1_DATNAS))

	If lPacote
	
		nVlrDesp += (cAlias)->BD7_VLRPAG
	
	Else
	
		While !(cAlias)->(Eof()) .And. (cAlias)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) ==  cChaveGuia
			nVlrDesp += (cAlias)->BD7_VLRPAG
			(cAlias)->(dbSkip())
		EndDo
	
	EndIf

	If (cAlias)->BD7_TIPGUI == '04'
		IF valtype(cGuiInt) <> 'C'
			cGuiInt := ""
		ENDIF
		IF EMPTY(cClaSIPSer) .OR. EMPTY(cClaSIPInt)
			IF lPacInter
				cClaSIPSer := 'H'
				cClaSIPEsp := 'H'
				cClaSIPInt := 'H'
			//ELSE
				//cClaSIPSer := 'B'
				//cClaSIPEsp := 'B'
				//cClaSIPInt := 'B'
			ENDIF
		ENDIF
	ENDIF

	IF valtype(cGuiInt) <> 'C'
		FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "Falha no cGuiInt" , 0, 0, {})
		cGuiInt := ""
	ENDIF

	aRetorno := {/*1*/cCodProc,/*2*/lConsulta,/*3*/cClaSIPSer,/*4*/cClaSIPEsp,/*5*/cClaSIPInt,/*6*/nQtdeReal,/*7*/cDataProc,/*8*/cTipoProc,/*9*/nVlrDesp,/*10*/cTrimOcor,;
/*11*/cGrupoInt,/*12*/cRegimeInt,/*13*/cChvGuiGrv,/*14*/cMatric,/*15*/cUF,/*16*/cCID,/*17*/nIdade,/*18*/dDatInt,/*19*/cHoraInt,/*20*/dDatAlta,;
/*21*/cHoraAlta,/*22*/cTrimReco,/*23*/nQtdNasViv,/*24*/cDente,/*25*/cGuiInt}

Return aRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ClassInternacao

Funcao criada para classificar os eventos de guias de internacao

@param cAlias		Area de trabalho corrente
@param cChaveGuia	Chave da guia no PLS
@param cTipData		1-Digitacao,2-Pagamento,3-Procedimento
@param lPacote		Indica com Verdadeiro (.T.) se estiver classificando pacote

@return aRetorno	Matriz com as informacoes para o SIP do evento classificado

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ClassInternacao(cAlias,cChaveGuia,cTipData,lPacote,nIdade,aClasEspe)
	Local lConsulta		:= .F.
	Local lSeekBE4		:= .F.
	Local cCodEspMed	:= ""
	Local cCodProc		:= ""
	Local cClaSIPSer	:= ""
	Local cClaSIPEsp	:= ""
	Local cClaSIPInt	:= ""
	Local cDataProc		:= ""
	Local cTipoProc		:= ""
	Local cTrimReco		:= ""
	Local cTrimOcor		:= ""
	Local cGrupoInt		:= ""
	Local cRegimeInt	:= ""
	Local cMatric		:= (cAlias)->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_DIGITO)
	Local cUF			:= "ZZ"
	Local cCID			:= ""
	Local cChvGuiGrv	:= ""
	Local cDente		:= ""
	Local nVlrDesp		:= 0
	Local nQtdeReal		:= 0
	Local nQtdNasViv	:= 0
	Local cHoraInt		:= ""
	Local cHoraAlta		:= ""
	Local cGuiInt		:= ""
	Local dDatInt		:= STOD("")
	Local dDatAlta		:= STOD("")
	Local dDatPro		:= Iif( !Empty((cAlias)->BD7_DATPRO),(cAlias)->BD7_DATPRO,(cAlias)->BD6_DATPRO )
	Local aRetorno		:= {}
	Local aClaIteE		:= {}
	Default aClasEspe	:= {}
	Default cAlias		:= 'TRBDES'
	Default cChaveGuia	:= ""
	Default cTipData	:= '1'
	Default lPacote		:= .T.
	Default nIdade		:= 0

	IniciaE1(@aClaIteE)

	cCodProc	:= AllTrim((cAlias)->(BD7_CODPAD+BD7_CODPRO))
	lConsulta	:= PlsIsCon((cAlias)->BD7_CODPAD,(cAlias)->BD7_CODPRO)
	If !lPacote
		cClaSIPSer	:= Iif(!Empty((cAlias)->BR8_CLASP2),(cAlias)->BR8_CLASP2,(cAlias)->BR8_CLASIP)
	Else
		cClaSIPSer	:= IIf(!Empty(BR8->BR8_CLASP2),BR8->BR8_CLASP2,BR8->BR8_CLASIP)
	EndIf
//Tratamento de procedimentos relacionados
	If (!Empty((cAlias)->(BD6_PROREL)) .And. (cAlias)->(BR8_TPPROC) == '0') .Or. lPacote
	
		If BR8->(msSeek(xFilial("BR8")+Iif( lPacote, (cAlias)->(BD7_CODPRO+BD7_CODPAD) , (cAlias)->(BD6_PROREL) )))
			cClaSIPSer := IIf(!Empty(BR8->BR8_CLASP2),BR8->BR8_CLASP2,BR8->BR8_CLASIP)
		EndIf
	
	EndIf
	If !Empty((cAlias)->(BD7_CODESP))
		cCodEspMed	:= (cAlias)->(BD6_CODOPE+BD7_CODESP)
	Else
		cCodEspMed	:= (cAlias)->(BD6_CODOPE+BD6_CODESP)
	EndIf

	If (cAlias)->BR8_TPCONS == '1'
		cClaSIPEsp := ClassificaEspecialidade(cCodEspMed,@aClasEspe)
	EndIf

	If !lPacote
		cClaSIPInt	:= Iif(!Empty((cAlias)->BR8_CLASP2),(cAlias)->BR8_CLASP2,"")
	Else
		cClaSIPInt	:= Iif(!Empty(BR8->BR8_CLASP2),BR8->BR8_CLASP2,"")
	EndIf
	cTrimReco	:= DataTrimestre(DataReconhece(cAlias,cTipData),"3")//O trimestre de reconhecimento refere-se ao trimestre dentro do qual a operadora reconheceu a prestaÃ§Ã£o de serviÃ§os 1-digitacao, 2-procedimento e 3-pagamento
	cTrimOcor	:= DataTrimestre(dDatPro,"3")//O trimestre de ocorrÃªncia refere-se ao trimestre dentro do qual ocorreu a prestaÃ§Ã£o dos serviÃ§os
	cDataProc	:= dDatPro
	cTipoProc 	:= (cAlias)->(BR8_TPPROC)
	nQtdeReal	:= (cAlias)->BD6_QTDPRO
	cUF			:= Iif( !Empty((cAlias)->BA1_ESTADO),(cAlias)->BA1_ESTADO,"ZZ")
	cCID			:= PegaCIDInt((cAlias)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_SITUAC+BD7_FASE))
	cChvGuiGrv	:= (cAlias)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV)

	//Se não for guia de Resumo e possuir vinculo
	If (cAlias)->BD7_TIPGUI <> '05' .And. !Empty((cAlias)->BD5_GUIINT)
		cGuiInt := (cAlias)->BD5_GUIINT
	EndIf

	//Se for guia de resumo 
	If (cAlias)->BD7_TIPGUI == '05'
		If !Empty((cAlias)->BE4_GUIINT)//e possuir vinculo
			cGuiInt := (cAlias)->BE4_GUIINT
		EndIf
	EndIf
	
	If Empty(cGuiInt)
		cGuiInt := (cAlias)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO)
	EndIf

	If !Empty(cGuiInt)

		aDadInt := RetDadInt(cGuiInt)

		If aDadInt[1] 
		
			lPacInter	:= .T.
			cGuiInt		:= aDadInt[2]//Chave da solicitação de internação  BE4_CODOPE + BE4_CODLDP + BE4_CODPEG + BE4_NUMERO
			cGrupoInt	:= aDadInt[3]//Grupo de Internação
			cRegimeInt	:= aDadInt[4]//Regime de Internação
			cHoraInt	:= aDadInt[5]//Hora de Internação
			cHoraAlta	:= aDadInt[6]//Hora de Alta
			dDatInt		:= STOD(aDadInt[7])//Data de Internação
			dDatAlta	:= STOD(aDadInt[8])//Data de Alta
			nQtdNasViv	:= aDadInt[9]+aDadInt[10]//Nascido Vivo+Nascido Prematuro

		Else

			lPacInter	:= .F.
			cGuiInt		:= ""
			cGrupoInt	:= ""
			cRegimeInt	:= ""
			cHoraInt	:= ""
			cHoraAlta	:= ""
			dDatInt		:= STOD("")
			dDatAlta	:= STOD("")
			nQtdNasViv	:= 0

		EndIf

	EndIf

//Para procedimentos de consulta a classificacao vem da especialidade medica
	If lConsulta .And. !Empty(cClaSIPEsp)
		cClaSIPSer := cClaSIPEsp
	EndIf

	nIdade := Calc_Idade(STOD(cDataProc),STOD((cAlias)->BA1_DATNAS))

//Materiais, Medicamentos, Taxas e Outros serao classificados como outros atendimentos ambulatoriais
	If (cAlias)->BR8_TPPROC $ "1,2,3,9" //1-Material, 2-Medicamento, 3-Taxa e 9-Outros
		nQtdeReal := 0
	EndIf

//Classificacao ITEM E
	cCdPrc := SubStr(cCodProc,3)
	cItemE := "E2"+cRegimeInt//Agora no claint vou gravar o regime E21,E22,E23
	cClaSIPInt := ClasItemE(aClaIteE,cItemE,cCdPrc,cClaSIPInt)
	LimpaArray(@aClaIteE)

//Parto
	cClaSIPInt := AllTrim(cClaSIPInt)
	cClaSIPSer := AllTrim(cClaSIPSer)
	aParto := { "E131","E132","E133" }
	nPos := aScan(aParto,{ |x| x == cClaSIPInt })

	If nPos > 0 .And. cClaSIPSer <> cClaSIPInt
		cClaSIPSer := cClaSIPInt
	EndIf

	nPos := aScan(aParto,{ |x| x == cClaSIPSer })
	If nPos > 0 .And. cClaSIPSer <> cClaSIPInt
		cClaSIPInt := cClaSIPSer
	EndIf

	//Se tenho motivo de bloqueio , o valor de pagamento deve estar na guia de honorario
	//Encontrar o valor de pagamento da guia que nÃ£o tem bd7_blopag=1 mas tem bd7_motblo <> de vazio
	If !lPacote .And. (cAlias)->BD7_BLOPAG <>"1" .And. !Empty((cAlias)->BD7_MOTBLO)

		//nVlrDesp := SIPVLRBD7((cAlias)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO),(cAlias)->BD7_CODOPE,DataTrimestre((cAlias)->BD7_DTPAGT,"1"),DataTrimestre((cAlias)->BD7_DTPAGT,"2"),"",(cAlias)->BD7_CODPAD,(cAlias)->BD7_CODPRO,(cAlias)->BD7_DATPRO,"",(cAlias)->BD7_FASE)

		If nVlrDesp <= 0
			nVlrDesp := (cAlias)->BD7_VLRPAG
		EndIf

	Else

		If lPacote
		
			nVlrDesp += (cAlias)->BD7_VLRPAG

		Else
		
			While !(cAlias)->(Eof()) .And. (cAlias)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) ==  cChaveGuia
				nVlrDesp += (cAlias)->BD7_VLRPAG
				(cAlias)->(dbSkip())
			EndDo

		EndIf

	EndIf

	aRetorno := {/*1*/cCodProc,/*2*/lConsulta,/*3*/cClaSIPSer,/*4*/cClaSIPEsp,/*5*/cClaSIPInt,/*6*/nQtdeReal,/*7*/cDataProc,/*8*/cTipoProc,/*9*/nVlrDesp,/*10*/cTrimOcor,;
/*11*/cGrupoInt,/*12*/cRegimeInt,/*13*/cChvGuiGrv,/*14*/cMatric,/*15*/cUF,/*16*/cCID,/*17*/nIdade,/*18*/dDatInt,/*19*/cHoraInt,/*20*/dDatAlta,;
/*21*/cHoraAlta,/*22*/cTrimReco,/*23*/nQtdNasViv,/*24*/cDente,/*25*/cGuiInt}

Return aRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Semaforo

Funcao criada para abrir e fechar semaforo em arquivo

@param cOpcao		A-abrir; F-Fechar
@param nArquivo		Handle do arquivo no disco

@return nArquivo	Handle do arquivo criado o zero quando fechar

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function Semaforo(cOpcao,nArquivo)
	Local cArquivo		:= 'job_eventodespesa.smf'
	Default nArquivo	:= 0
	Default cOpcao	:= 'A'

	Do Case
	
	Case cOpcao == 'A' //Vou criar/abrir o semaforo/arquivo
		
		nArquivo := FCreate(cArquivo)
		
	Case cOpcao == 'F' //Vou apagar/fechar o semaforo/arquivo
		
		If FClose(nArquivo)
			nArquivo := 0
		EndIf
		
	EndCase

Return nArquivo
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} CarregaDados

Funcao cria a area de trabalho TRBXXX com as informacoes de todos os beneficarios (BA1) ou despesa (BD7,...)

@param cAlias		Nome da area de trabalho a ser criada
@param cDataRef	Data de referencia
@param cTipData	1-Digitacao,2-Pagamento,3-Procedimento
@param cRegANS		Numero de registro da operadora na ANS
@param nThread		Numero da thread / job sendo executada
@param aBenef		Matriz com o range de recnos a ser utilizado em cada consulta
@param nQuinzena	Indica se 1 - primeira ou 2 - segunda quinzena do mes a ser processada
@param aLotePgto	Informacoes do lote de pagamento a ser filtrado
@param lCount		Incica se ira .T. ou nao .F. retornar a quantidade de registros a serem processados
@param cLocDigIgn	Lista de locais de digitacao a serem ignorados

@return lRetorno	Indica se foi .T. ou nao .F. encontrado registros para a consulta

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function CarregaDados(cAlias,cDataRef,cTipData,cRegANS,nThread,aBenef,nQuinzena,aLotePgto,lCount,cLocDigIgn,lQryInter)
	Local cSql			:= ""
	Local cSelect		:= ""
	Local cMes			:= ""
	Local lRetorno		:= .F.
	Local cDataIni		:= ""
	Local cDataFin		:= ""
	Local cLisReps		:= GetNewPar("MV_PLSGEIN ","0050")
	Default cAlias	:= ""
	Default cDataRef	:= DTOS(dDataBase)
	Default cTipData	:= '1'
	Default cRegANS	:= '000000'
	Default nThread	:= 0
	Default nQuinzena:= 1
	Default aBenef	:= {}
	Default aLotePgto:= {}
	Default lCount	:= .F.
	Default cLocDigIgn	:= ""
	Default lQryInter	:= .F.

	If lCount
	
		cSelect += " SELECT Count(1) Total "
	
	Else
	
		cSelect += "SELECT BD7_NUMLOT, BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_ORIMOV, BD7_VLRPAG, BD7_CODRDA, BD7_CODPAD, BD7_CODPRO, BD7_DATPRO, BD7_SEQUEN, "
		cSelect += "BD7_BLOPAG, BD7_MOTBLO, BD7_TIPGUI, BD7_LIBERA, BD7_CODESP, BD7_FASE, BD7_SITUAC, BD7_RECSIP, BD7_DTPAGT, BD7.R_E_C_N_O_ RECNOBD7, BD6_DTDIGI, BD6_CID, BD6_QTDPRO, "
		cSelect += "BD6_DATPRO, BD6_CODOPE, BD6_PROREL, BD6_CODEMP, BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DIGITO, BD6_CODESP, BR8_CLASP2, BR8_CLASIP, "
		cSelect += "BR8_TPPROC, BR8_TPCONS, BA0_SUSEP, BA0_CODIDE, BA0_CODINT, BA1_ESTADO, BA1_CODPLA, BA1_VERSAO, BA1_CODINT, BA1_CODEMP, BA1_MATRIC, BA1_TIPREG, "
		cSelect += "BA1_DIGITO, BA1_DATNAS, BA3_CODPLA, BA3_VERSAO, "
		
	EndIf

	If cAlias == "TRBDES"

		If !lQryInter
			cSelect += " BD5_GUIINT "
		Else
			cSelect += " BE4_GUIINT, BE4_CODOPE, BE4_ANOINT, BE4_MESINT, BE4_NUMINT "
		EndIf

		If MV_STATISS
			cSelect += ", BCI_DTHRLB "
		EndIf
	
		cSql := cSelect + "FROM " + RetSqlName("BD7") + " BD7, " + RetSqlName("BD6") + " BD6, " + RetSqlName("BA1") + " BA1, " + RetSqlName("BA3") + " BA3, " + RetSqlName("BR8") + " BR8, " + RetSqlName("BA0") + " BA0, " + RetSqlName("BCI") + " BCI, "

		If !lQryInter
			cSql += RetSqlName("BD5") + " BD5 "
		Else
			cSql += RetSqlName("BE4") + " BE4 "
		EndIf
	
		If !lQryInter
			cSql += "WHERE BD5_FILIAL = '" + xFilial("BD5") + "' "
		Else
			cSql += "WHERE BE4_FILIAL = '" + xFilial("BE4") + "' "
		EndIf

		cSql += "AND BD7_FILIAL = '" + xFilial("BD7") + "' AND BD6_FILIAL = '" + xFilial("BD6") + "' AND BA1_FILIAL = '" + xFilial("BA1") + "' AND BA3_FILIAL = '" + xFilial("BA3") + "' AND BA0_FILIAL = '" + xFilial("BA0") + "' AND BR8_FILIAL = '" + xFilial("BR8") + "' AND BCI_FILIAL = '" + xFilial("BCI") + "' "
	
		If !lQryInter
			cSql += "AND BD5_CODOPE = BD6_CODOPE AND BD5_CODLDP = BD6_CODLDP AND BD5_CODPEG = BD6_CODPEG AND BD5_NUMERO = BD6_NUMERO "
			cSql += "AND BD5_CODOPE = BCI_CODOPE AND BD5_CODLDP = BCI_CODLDP AND BD5_CODPEG = BCI_CODPEG "
		Else
			cSql += "AND BE4_CODOPE = BD6_CODOPE AND BE4_CODLDP = BD6_CODLDP AND BE4_CODPEG = BD6_CODPEG AND BE4_NUMERO = BD6_NUMERO "
			cSql += "AND BE4_CODOPE = BCI_CODOPE AND BE4_CODLDP = BCI_CODLDP AND BE4_CODPEG = BCI_CODPEG "
		EndIf

		cSql += "AND BD7_CODOPE = BD6_CODOPE AND BD7_CODLDP = BD6_CODLDP AND BD7_CODPEG = BD6_CODPEG AND BD7_NUMERO = BD6_NUMERO AND BD7_SEQUEN = BD6_SEQUEN "
		cSql += "AND BD7_CODOPE = BD6_CODOPE AND BD7_CODLDP = BD6_CODLDP AND BD7_CODPEG = BD6_CODPEG AND BD7_NUMERO = BD6_NUMERO AND BD7_SEQUEN = BD6_SEQUEN "
		cSql += "AND BD6_OPEUSR = BA1_CODINT AND BD6_CODEMP = BA1_CODEMP AND BD6_MATRIC = BA1_MATRIC AND BD6_TIPREG = BA1_TIPREG AND BD6_DIGITO = BA1_DIGITO "
		cSql += "AND BA1_CODINT = BA3_CODINT AND BA1_CODEMP = BA3_CODEMP AND BA1_MATRIC = BA3_MATRIC "
		cSql += "AND BD6_CODPAD = BR8_CODPAD AND BD6_CODPRO = BR8_CODPSA "
		cSql += "AND BD7_CODOPE = BA0_CODIDE||BA0_CODINT "
		cSql += "AND BD7_LIBERA <>'1' AND BD7_FASE = '" + GetNewPar("MV_PLFSSIP","4") + "' AND BD7_SITUAC = '" + GetNewPar("MV_PLSTSIP","1") + "' AND BD7_CODEMP NOT IN ('" + StrTran(cLisReps,",","','") + "') "

		If !Empty(cLocDigIgn)//Locais de digiticao a serem ignorados
			cSql += " AND BD7_CODLDP NOT IN " + cLocDigIgn + " "
		EndIf

		cSql += "AND BD7_RECSIP = ' ' "

		If Len(aLotePgto) > 0//{BAF->BAF_CODOPE,BAF->BAF_ANOLOT,BAF_MESLOT,BAF->BAF_NUMLOT}
		
			cSql += " AND BD7_CODOPE = '" + aLotePgto[1] + "' AND BD7_OPELOT = '" + aLotePgto[1] + "' AND BD7_NUMLOT = '" + aLotePgto[2]+aLotePgto[3]+aLotePgto[4] + "' "
		
		Else
		
			Do case
			
			case cTipData == '1'//Data de digitacao
			
				If !MV_STATISS
				
					If nThread == 0

						cSql += "AND BD7_DTDIG1 >= '" + cDataRef + "' "
					
					Else
					
						AtualizaDatas(@cDataIni,@cDataFin,cDataRef,nThread)
					
						cSql += "AND BD7_DTDIG1 BETWEEN '" + cDataIni + "' AND '" + cDataFin + "' "
						
					EndIf
					
				Else
				
					If nThread == 0

						cSql += " AND BCI_DTHRLB <> ' ' AND SUBSTRING(BCI_DTHRLB,1,8) > '" + cDataIni + "' "

					Else
					
						AtualizaDatas(@cDataIni,@cDataFin,cDataRef,nThread)

						cSql += " AND BCI_DTHRLB <> ' ' AND SUBSTRING(BCI_DTHRLB,1,8) BETWEEN '" + cDataIni + "' AND '" + cDataFin + "' "

					EndIf

				EndIf
				
			case cTipData == '2'//Lote de pagamento
				
				If nThread == 0
					
					cSql += "AND BD7_OPELOT = BA0_CODIDE||BA0_CODINT AND BD7_NUMLOT BETWEEN '" + Substr(DataTrimestre(cDataRef,"1"),1,6) + "0000' AND '" + Substr(DataTrimestre(cDataRef,"2"),1,6) + "9999' "
					
				Else
					
					cCompetencia := DataTrimestre(cDataRef,"1")//201510
					cMes := SubStr(cCompetencia,5,2)
					If cMes $ "01,02,03"
						If nThread == 1
							cMes := "01"
						ElseIf nThread == 2
							cMes := "02"
						Else
							cMes := "03"
						EndIf
					ElseIf cMes $ "04,05,06"
						If nThread == 1
							cMes := "04"
						ElseIf nThread == 2
							cMes := "05"
						Else
							cMes := "06"
						EndIf
					ElseIf cMes $ "07,08,09"
						If nThread == 1
							cMes := "07"
						ElseIf nThread == 2
							cMes := "08"
						Else
							cMes := "09"
						EndIf
					ElseIf cMes $ "10,11,12"
						If nThread == 1
							cMes := "10"
						ElseIf nThread == 2
							cMes := "11"
						Else
							cMes := "12"
						EndIf
					EndIf
					
					cCompIni := SubStr(cCompetencia,1,4) + cMes + "0000" //2015100000
					cCompFin := SubStr(cCompetencia,1,4) + cMes + "9999" //2015109999
					cSql += "AND BD7_OPELOT = BA0_CODIDE||BA0_CODINT AND BD7_NUMLOT BETWEEN '" + cCompIni + "' AND '" + cCompFin + "'"
					
				EndIf
				
			OtherWise//Data do procedimento
				
				If nThread == 0
					
					cSql += "AND BD7_DATPRO >= '" + cDataRef + "' "
					
				Else
					
					AtualizaDatas(@cDataIni,@cDataFin,cDataRef,nThread)
					
					If nThread != 0
						cSql += "AND BD7_DATPRO BETWEEN '" + Iif(nQuinzena == 1,cDataIni,SubStr(cDataIni,1,6)+'16') + "' AND '" + Iif(nQuinzena == 1,SubStr(cDataFin,1,6)+'15',cDataFin) + "' "
					EndIf
					
				EndIf//If nThread == 0
				
			EndCase//cTipData == '1'
		
		EndIf//If Len(aLotePgto) > 0
	
		If !MV_STATISS
			cSql += "AND BD6_CONMUS <> '0' "
		EndIf
		cSql += "AND BA1_INFANS = '1' AND BA0_SUSEP = '" + cRegANS + "' "
	
		If !lQryInter
			cSql += "AND BD5.D_E_L_E_T_ = ' ' "
		Else
			cSql += "AND BE4.D_E_L_E_T_ = ' ' "
		EndIf

		cSql += "AND BD7.D_E_L_E_T_ = ' ' AND BD6.D_E_L_E_T_ = ' ' AND BA1.D_E_L_E_T_ = ' ' AND BA3.D_E_L_E_T_ = ' ' AND BA0.D_E_L_E_T_ = ' ' AND BR8.D_E_L_E_T_ = ' ' AND BCI.D_E_L_E_T_ = ' ' "
	
		cSql += "ORDER BY BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BR8_TPPROC"
	
	ElseIf cAlias == "TRBREE"

		If !lQryInter
			cSelect += " ' ' BD5_GUIINT "
		Else
			cSelect += " ' ' BE4_GUIINT "
		EndIf

		If MV_STATISS
			cSelect += ", B44_DTLBFN, BCI_DTHRLB "
		EndIf
	
		cSql := cSelect + "FROM " + RetSqlName("BD7") + " BD7, " + RetSqlName("BD6") + " BD6, " + RetSqlName("BA1") + " BA1, " + RetSqlName("BA3") + " BA3, " + RetSqlName("BR8") + " BR8, " + RetSqlName("BA0") + " BA0, " + RetSqlName("B44") + " B44, " + RetSqlName("BCI") + " BCI "

		If !MV_STATISS
			cSql += ", " + RetSqlName("SE1") + " SE1 "
		EndIf

		cSql += "WHERE BD7_FILIAL = '" + xFilial("BD7") + "' AND BD6_FILIAL = '" + xFilial("BD6") + "' AND BA1_FILIAL = '" + xFilial("BA1") + "' AND BA3_FILIAL = '" + xFilial("BA3") + "' AND BA0_FILIAL = '" + xFilial("BA0") + "' AND BR8_FILIAL = '" + xFilial("BR8") + "' AND B44_FILIAL = '" + xFilial("B44") + "' "
	
		If !MV_STATISS
			cSql += " AND E1_FILIAL = '" +	xFilial("SE1") + "' "
		EndIf

		cSql += " AND BD7_RECSIP = ' ' "
		cSql += "AND BD7_CODOPE = BD6_CODOPE AND BD7_CODLDP = BD6_CODLDP AND BD7_CODPEG = BD6_CODPEG AND BD7_NUMERO = BD6_NUMERO AND BD7_SEQUEN = BD6_SEQUEN "
		cSql += "AND BD6_CODOPE = BCI_CODOPE AND BD6_CODLDP = BCI_CODLDP AND BD6_CODPEG = BCI_CODPEG "
		cSql += "AND BD6_OPEUSR = BA1_CODINT AND BD6_CODEMP = BA1_CODEMP AND BD6_MATRIC = BA1_MATRIC AND BD6_TIPREG = BA1_TIPREG AND BD6_DIGITO = BA1_DIGITO "
		cSql += "AND BA1_CODINT = BA3_CODINT AND BA1_CODEMP = BA3_CODEMP AND BA1_MATRIC = BA3_MATRIC "
		cSql += "AND B44_OPEUSR = BD6_CODOPE AND B44_CODLDP = BD6_CODLDP AND B44_CODPEG = BD6_CODPEG AND B44_NUMGUI = BD6_NUMERO "
		If !MV_STATISS
			cSql += "AND E1_PREFIXO = B44_PREFIX AND E1_NUM = B44_NUM "
		EndIf
		cSql += "AND BD6_CODPAD = BR8_CODPAD AND BD6_CODPRO = BR8_CODPSA "
		cSql += "AND BD7_CODOPE = BA0_CODIDE||BA0_CODINT "

		If !Empty(cLocDigIgn)
			cSql += " AND BD7_CODLDP NOT IN " + cLocDigIgn + " "
		EndIf
	
		Do case

		case cTipData == '1'

			If MV_STATISS
				AtualizaDatas(@cDataIni,@cDataFin,cDataRef,nThread)
				cSql += " AND B44_DTLBFN BETWEEN '" + cDataIni + "' AND '" + cDataFin + "' "
			Else
				cSql += "AND BD6_DTDIGI >= '" + cDataRef + "' "
			EndIf

		case cTipData == '2' .And. !MV_STATISS
			cSql += "AND E1_EMIS1 >= '" + DataTrimestre(cDataRef) + "00' "

		OtherWise
			cSql += "AND BD7_DATPRO >= '" + cDataRef + "' "

		EndCase
	
		If !MV_STATISS
			cSql += "AND BD6_CONMUS <> '0' "
		EndIf
	
		cSql += "AND BA1_INFANS = '1' AND BA0_SUSEP = '" + cRegANS + "' "
		//Quando aLotePgto estiver preenchido esta vindo da integracao
		If Len(aLotePgto) > 0
			cSql += " AND B44_OPEMOV = '" + aLotePgto[1] + "' AND B44_CODLDP = '" + aLotePgto[2] + "' AND B44_CODPEG = '" + aLotePgto[3] + "' AND B44_NUMGUI = '" + aLotePgto[4] + "' "
		EndIf
		cSql += "AND BD7.D_E_L_E_T_ = ' ' AND BD6.D_E_L_E_T_ = ' ' AND BCI.D_E_L_E_T_ = ' ' AND BA1.D_E_L_E_T_ = ' ' AND BA3.D_E_L_E_T_ = ' ' AND BA0.D_E_L_E_T_ = ' ' AND BR8.D_E_L_E_T_ = ' ' AND B44.D_E_L_E_T_ = ' ' "
		If !MV_STATISS
			cSql += "AND SE1.D_E_L_E_T_ = ' '  "
		EndIf
		cSql += "ORDER BY BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BR8_TPPROC"
	
	ElseIf cAlias == "TRBACU"
	
		cSql := cSelect + "FROM " + RetSqlName("BD7") + " BD7 "
		cSql += RetSqlName("BD6") + " BD6, " + RetSqlName("BA1") + " BA1, " + RetSqlName("BA3") + " BA3, " + RetSqlName("BR8") + " BR8, " + RetSqlName("BA0") + " BA0, " + RetSqlName("B19") + " B19, " + RetSqlName("SD1") + " SD1, " + RetSqlName("SF1") + " SF1 "
		cSql += "WHERE BD7_FILIAL = '" + xFilial("BD7") + "' AND BD6_FILIAL = '" + xFilial("BD6") + "' AND BA1_FILIAL = '" + xFilial("BA1") + "' AND BA3_FILIAL = '" + xFilial("BA3") + "' AND BA0_FILIAL = '" + xFilial("BA0") + "' AND BR8_FILIAL = '" + xFilial("BR8") + "' AND B19_FILIAL = '" + xFilial("B19") + "' AND D1_FILIAL = '" + xFilial("SD1") + "' AND F1_FILIAL = '" + xFilial("SF1") + "'"
		cSql += " AND BD7_RECSIP = ' ' "
		cSql += "AND BD7_CODOPE = BD6_CODOPE AND BD7_CODLDP = BD6_CODLDP AND BD7_CODPEG = BD6_CODPEG AND BD7_NUMERO = BD6_NUMERO AND BD7_SEQUEN = BD6_SEQUEN "
		cSql += "AND BD6_OPEUSR = BA1_CODINT AND BD6_CODEMP = BA1_CODEMP AND BD6_MATRIC = BA1_MATRIC AND BD6_TIPREG = BA1_TIPREG AND BD6_DIGITO = BA1_DIGITO "
		cSql += "AND BA1_CODINT = BA3_CODINT AND BA1_CODEMP = BA3_CODEMP AND BA1_MATRIC = BA3_MATRIC "
		cSql += "AND BD7_CODOPE = SUBSTRING(B19_GUIA, 1, 4) AND BD7_CODLDP = SUBSTRING(B19_GUIA, 5, 4) AND BD7_CODPEG = SUBSTRING(B19_GUIA, 9, 8) AND BD7_NUMERO = SUBSTRING(B19_GUIA, 17, 8) AND BD7_ORIMOV = SUBSTRING(B19_GUIA, 25, 1) AND BD7_SEQUEN = SUBSTRING(B19_GUIA, 26, 3) "
		cSql += "AND D1_DOC = B19_DOC AND D1_SERIE = B19_SERIE AND D1_FORNECE = B19_FORNEC AND D1_LOJA = B19_LOJA AND D1_ITEM = B19_ITEM AND D1_COD = B19_COD "
		cSql += "AND D1_DOC = F1_DOC AND D1_SERIE = F1_SERIE AND D1_FORNECE = F1_FORNECE AND F1_LOJA = D1_LOJA "
		cSql += "AND BD6_CODPAD = BR8_CODPAD AND BD6_CODPRO = BR8_CODPSA "
		cSql += "AND BD7_CODOPE = BA0_CODIDE||BA0_CODINT "

		If !Empty(cLocDigIgn)
			cSql += " AND BD7_CODLDP NOT IN " + cLocDigIgn + " "
		EndIf
	
		Do case
		case cTipData == '1'
			cSql += "AND BD6_DTDIGI >= '" + cDataRef + "' "
		case cTipData == '2'
			cSql += "AND D1_DTDIGIT >= '" + DataTrimestre(cDataRef) + "00' "
		OtherWise
			cSql += "AND BD7_DATPRO >= '" + cDataRef + "' "
		EndCase
	
		If !MV_STATISS
			cSql += "AND BD6_CONMUS <> '0' "
		EndIf
	
		cSql += "AND BA1_INFANS = '1' AND BA0_SUSEP = '" + cRegANS + "' "
		cSql += "AND BD7.D_E_L_E_T_ = ' '  AND BD6.D_E_L_E_T_ = ' '  AND BA1.D_E_L_E_T_ = ' '  AND BA3.D_E_L_E_T_ = ' '  AND BA0.D_E_L_E_T_ = ' '   AND BR8.D_E_L_E_T_ = ' '  AND B19.D_E_L_E_T_ = ' '  AND SD1.D_E_L_E_T_ = ' '  AND SF1.D_E_L_E_T_ = ' ' "
		cSql += "ORDER BY BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BR8_TPPROC"
	
	ElseIf cAlias == "TRBEXP"
	
		cSql := "SELECT BA0_CODIDE, BA0_CODINT, BA1_CODINT, BA1_CODEMP, BA1_MATRIC, BA1_TIPREG, BA1_DATCAR, BA1_DATINC, BA1_DATNAS, BA1_DATBLO, BA1_SEXO, "
		cSql += "BA1_NOMUSR, BA3_CODPLA, BA3_VERSAO, BA1_CODPLA, BA1_VERSAO, BA1_CONEMP, BA1_VERCON, BA1_SUBCON, BA1_VERSUB, BA1_DIGITO, BG9_TIPO "
		cSql += "FROM " + RetSqlName("BA1") + " BA1, " + RetSqlName("BA3") + " BA3, " + RetSqlName("BG9") + " BG9, " + RetSqlName("BA0") + " BA0 "
		cSql += "WHERE BA1_FILIAL = '" + xFilial("BA1") + "' AND BA3_FILIAL = '" + xFilial("BA3") + "' AND BG9_FILIAL = '" + xFilial("BG9") + "' AND BA0_FILIAL = '" + xFilial("BA0") + "' "
		cSql += "AND BA0_SUSEP = '" + cRegANS + "'  "
		cSql += "AND BA1_CODINT = BA3_CODINT AND BA1_CODEMP = BA3_CODEMP AND BA1_MATRIC = BA3_MATRIC "
		cSql += "AND BA1_CODINT = BG9_CODINT AND BA1_CODEMP = BG9_CODIGO "
		cSql += "AND BA1_CODINT = BA0_CODIDE||BA0_CODINT AND BA1_OPEORI = BA0_CODIDE||BA0_CODINT "
		If Len(aBenef) > 0
			cSql += "AND BA1.R_E_C_N_O_ BETWEEN " + Alltrim(Str(aBenef[1])) + " AND " + Alltrim(Str(aBenef[2])) + " "
		EndIf
		cSql += "AND BA1.D_E_L_E_T_ = ' ' AND BA3.D_E_L_E_T_ = ' ' AND BG9.D_E_L_E_T_ = ' ' AND BA0.D_E_L_E_T_ = ' ' "
	
	Endif

	cSql := ChangeQuery(cSql)

	PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] " + cAlias + " " + Iif(lQryInter,"BE4","BD5") + " (" + AllTrim(Str(nThread)) + AllTrim(Str(nQuinzena)) + ") " + cSql,ARQUIVO_LOG)

	If select(cAlias) > 0
		(cAlias)->(dbCloseArea())
	EndIf

	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cAlias,.F.,.T.)

	PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] " + cAlias + " " + Iif(lQryInter,"BE4","BD5") + " (" + AllTrim(Str(nThread)) + AllTrim(Str(nQuinzena)) + ") Fim da query" ,ARQUIVO_LOG)
	FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "[" + Time() + "] Termino Carregadados" , 0, 0, {})

	If Empty(cAlias) .Or. (cAlias)->(Eof())
		lRetorno := .F.
	Else
		lRetorno := .T.
	EndIf

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TmpIncDesp

Funcao criada para incluir despesas na tabela temporaria B3Q da Central de Obrigacoes

@param cRegANS		Numero de registro da operadora na ANS
@param cCodObri	Chave da obrigacao
@param cAnoComp	Ano do compromisso
@param cCodComp	Chave do compromisso
@param aClasEven	Informacoes do evento classificado a ser incluido

@return lRetorno	Indica Verdadeiro (.T.) se inclui o registro ou Falso (.F.) para erro

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function TmpIncDesp(cRegANS,cCodObri,cAnoComp,cCodComp,aClasEven,aForSeg,lProSemCla)
	Local lRetorno		:= .T. //Indica se incluiu .T. ou nao .F. a despesa
	Local cForCon		:= "" //Forma de contratacao do plano
	Local cSegmen		:= "" //Segmentacao do plano
	Local cUF			:= Upper(aClasEven[15])
	Local nForSeg		:= 0
	Default cCodObri	:= "" //Chave da obrigacao
	Default cAnoComp	:= "" //Ano do compromisso
	Default cCodComp	:= "" //Codigo do compromisso
	Default cRegANS	:= '00000'
	Default aForSeg	:= {}
	Default lProSemCla	:= Empty(aClasEven[3]) .And. Empty(aClasEven[5])

	If !Empty(aClasEven[14]) //Vou recuperar forma de contratacao e segmentacao do plano do beneficiario

		If B3K->(msSeek(xFilial("B3K")+cRegANS+aClasEven[14]))//B3K_FILIAL||B3K_CODOPE||B3K_MATRIC
		
			nForSeg := aScan(aForSeg,{ |x| x[1] == cRegANS+B3K->B3K_CODPRO })

			If nForSeg > 0
				cForCon := aForSeg[nForSeg,2]
				cSegmen := aForSeg[nForSeg,3]
			EndIf

			If nForSeg == 0 .And. B3J->(msSeek(xFilial("B3J")+cRegANS+B3K->B3K_CODPRO))
				cForCon := B3J->B3J_FORCON
				cSegmen := B3J->B3J_SEGMEN
				aAdd(aForSeg,{cRegANS+B3K->B3K_CODPRO,cForCon,cSegmen})
			EndIf
		
			If cUF == "ZZ"
				cUF := B3K->B3K_UF
			EndIf
		
		EndIf
	
	EndIf
	AjustaSeg(IIf(Empty(alltrim(aClasEven[3])),aClasEven[5],aClasEven[3]),cSegmen)
//Conout("[" + Time() + "] Inicio TmpIncDesp")
	RecLock("B3Q",.T.)
	B3Q->B3Q_FILIAL := xFilial('B3Q')
	B3Q->B3Q_CODOPE := cRegANS
	B3Q->B3Q_CODOBR := cCodObri
	B3Q->B3Q_ANOCMP := cAnoComp
	B3Q->B3Q_CDCOMP := cCodComp
	B3Q->B3Q_MATRIC := aClasEven[14]
	B3Q->B3Q_EVEDES := aClasEven[13]
	B3Q->B3Q_EVDEIN := aClasEven[25]
	B3Q->B3Q_UF		:= Upper(aClasEven[15])
	B3Q->B3Q_TRIREC := aClasEven[22]
	B3Q->B3Q_TRIOCO := aClasEven[10]
	B3Q->B3Q_CDTPTB := Left(aClasEven[1],2)
	B3Q->B3Q_CODEVE := Right(aClasEven[1],Len(aClasEven[1])-2)
	B3Q->B3Q_DATEVE := STOD(aClasEven[7])
	B3Q->B3Q_QTDEVE := aClasEven[6]
	B3Q->B3Q_VLREVE := aClasEven[9]
	B3Q->B3Q_CLAAMB := aClasEven[3]
	B3Q->B3Q_CLAINT := aClasEven[5]
	B3Q->B3Q_GRPINT := aClasEven[11]
	B3Q->B3Q_REGINT := aClasEven[12]
	B3Q->B3Q_CID	:= Upper(aClasEven[16])
	B3Q->B3Q_DATINT := aClasEven[18]
	B3Q->B3Q_HORINT := aClasEven[19]
	B3Q->B3Q_DATALT := aClasEven[20]
	B3Q->B3Q_HORALT := aClasEven[21]
	B3Q->B3Q_NASVIV := aClasEven[23]
	B3Q->B3Q_DENREG := aClasEven[24]
	B3Q->B3Q_FORCON := cForCon
	B3Q->B3Q_SEGMEN := cSegmen
	B3Q->B3Q_STATUS := Iif(lProSemCla,'1','Z')
	B3Q->(msUnLock())
//Conout("[" + Time() + "] Termino TmpIncDesp")
	MarcaBD7(aClasEven[13],aClasEven[22])

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} AjustaSeg

Funcao criada para realizar o ajuste da segmentacao da despesa que esta sendo processada

@param cItem	Item do SIP que esta sendo procesado
@param cSegmen	Codigo da Segmentacao encontrado

@return cSeg	Novo codigo de segmentacao ajustado

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function AjustaSeg(cItem,cSegmen)
	Local cSeg := ""

//Ajusta a Segmentação
	If cItem $ 'E13,E131,E132'
		cSeg := '3' //3=Hospitalar obstetrico
	ElseIf cItem >= 'A' .AND. cItem <= 'A999' .OR. ;
			cItem >= 'B' .AND. cItem <= 'B999' .OR. ;
			cItem >= 'C' .AND. cItem <= 'C999' .OR. ;
			cItem >= 'D' .AND. cItem <= 'D999' .OR. ;
			cItem >= 'H' .AND. cItem <= 'H999'
		cSeg := '1' //1=Ambulatorial
	ElseIf cItem >= 'E' .AND. cItem <= 'E999' .OR. ;
			cItem >= 'F' .AND. cItem <= 'F999' .OR. ;
			cItem >= 'G' .AND. cItem <= 'G999'
		cSeg := '2' //2=Hospitalar
	ElseIf cItem >= 'I' .AND. cItem <= 'I999'
		cSeg := '4' //4=Odontologico
	Else
		cSeg := cSegmen
	EndIf

Return cSeg
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ExisteDespesa

Funcao criada para verificar se ja existe a despesa / carencia cadastrada na central de obrigacaoes

@param cRegANS		Numero de registro da operadora  na ANS
@param cCodObri	Chave da obrigacao
@param cAnoComp	Ano do compromisso
@param cCodComp	Chave do compromisso
@param cChaveGuia	Chave da guia
@param cMatric		Matricula do beneficiario
@param cAlias		Area de trabalho corrente
@param cItem		Codigo do item assistencial
@param aClasEven	Matria com informacoes do evento classificado
@param nRecB3L		Numero do recno encontrado na tabela B3L
@param cForCon		Forma de contratacao do plano
@param cSegmen 	Segmentacao do plano
@param cDatEve		Data de realizacao do evento

@return lRetorno	Indica Verdadeiro (.T.) se encontrou registro ou Falso (.F.) caso nao encontre

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ExisteDespesa(cRegANS,cCodObri,cAnoComp,cCodComp,cChaveGuia,cMatric,cAlias,cItem,aClasEven,nRecB3L,cForCon,cSegmen,cDatEve,cUF,cEvDeIn)
	Local lRetorno		:= .F.
	Local cSql			:= ""
	Default cRegANS	:= ""
	Default cCodObri	:= ""
	Default cAnoComp	:= ""
	Default cCodComp	:= ""
	Default cChaveGuia	:= ""
	Default cMatric	:= ""
	Default cItem		:= ""
	Default aClasEven:= array(23)
	Default nRecB3L	:= 0
	Default cForCon	:= ""
	Default cSegmen	:= ""
	Default cDatEve	:= ""
	Default cUF		:= "ZZ"
	Default cEvDeIn	:= ""

	If cAlias != "TRBEXP"

		cSql := "SELECT R_E_C_N_O_ FROM " + RetSqlName("B3L") + " "
		If BANCO == "MSSQL7"
			cSql += "WITH (NOLOCK) "
		EndIf
		cSql += "WHERE B3L_FILIAL = '" + xFilial("B3L") + "' "
		cSql += "AND B3L_CODOPE = '" + cRegANS + "' "
		cSql += "AND B3L_CODOBR = '" + cCodObri + "' "
		cSql += "AND B3L_ANOCMP = '" + cAnoComp + "' "
		cSql += "AND B3L_CDCOMP = '" + cCodComp + "' "
		cSql += "AND B3L_EVEDES = '" + cChaveGuia + "' "
		cSql += "AND B3L_MATRIC = '" + cMatric + "' "
		If Empty(cItem)//Item
			cSql += "AND B3L_CDTPTB = '" + SubStr(aClasEven[1],1,2) + "' "
			cSql += "AND B3L_CODEVE = '" + SubStr(aClasEven[1],3,Len(aClasEven[1])) + "' "
			cSql += "AND B3L_CLAAMB = '" + aClasEven[3] + "' "
			cSql += "AND B3L_CLAINT = '" + aClasEven[5] + "' "
			cSql += "AND B3L_UF = '" + cUF + "' "//UF so tem aqui mesmo pois nao coube na chave unica
		Else//Totalizador
			cSql += "AND B3L_CDTPTB = ' ' "
			cSql += "AND B3L_CODEVE = ' ' "
			cSql += "AND B3L_CLAAMB = '" + cItem + "' "
			cSql += "AND B3L_CLAINT = '" + cItem + "' "
		EndIf
		If !Empty(cForCon)
			cSql += "AND B3L_FORCON = '" + cForCon + "' "
		Else
			cSql += "AND B3L_FORCON = ' ' "
		EndIf
		If !Empty(cSegmen)
			cSql += "AND B3L_SEGMEN = '" + cSegmen + "' "
		Else
			cSql += "AND B3L_SEGMEN = ' ' "
		EndIf
		If !Empty(cDatEve)
			cSql += "AND B3L_DATEVE = '" + cDatEve + "' "
		Else
			cSql += "AND B3L_DATEVE = ' ' "
		EndIf
		cSql += "AND D_E_L_E_T_ = ' ' "
	
	Else
	//B3O_FILIAL+B3O_CODOPE+B3O_CDOBRI+B3O_ANO+B3O_CDCOMP+B3O_MATRIC+B3O_ITEM
		cSql := "SELECT R_E_C_N_O_ FROM " + RetSqlName("B3O") + " "
		If BANCO == "MSSQL7"
			cSql += "WITH (NOLOCK) "
		EndIf
		cSql += "WHERE B3O_FILIAL = '" + xFilial("B3O") + "' "
		If !Empty(cRegANS)
			cSql += "AND B3O_CODOPE = '" + cRegANS + "' "
		EndIf
		If !Empty(cCodObri)
			cSql += "AND B3O_CDOBRI = '" + cCodObri + "' "
		EndIf
		If !Empty(cAnoComp)
			cSql += "AND B3O_ANO = '" + cAnoComp + "' "
		EndIf
		If !Empty(cCodComp)
			cSql += "AND B3O_CDCOMP = '" + cCodComp + "' "
		EndIf
		If !Empty(cMatric)
			cSql += "AND B3O_MATRIC = '" + cMatric + "' "
		EndIf
		If !Empty(cItem)
			cSql += "AND B3O_ITEM = '" + cItem + "' "
		EndIf
		cSql += "AND D_E_L_E_T_ = ' ' "
	
	EndIf

	cSql := ChangeQuery(cSql)
	cSql := InsereNoLock(cSql)
//Conout("[" + Time() + "] Inicio ExisteDespesa " + cAlias)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBEXI",.F.,.T.)
//Conout("[" + Time() + "] Termino ExisteDespesa " + cAlias)

	If !TRBEXI->(Eof())
		lRetorno := .T.
		nRecB3L := TRBEXI->R_E_C_N_O_
	EndIf

	TRBEXI->(dbCloseArea())

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} LocalizaCompromisso

Funcao criada para alimetar as variaveis referente a chave do compromisso se este for encontrado

@param cDataReal	Data de realizacao ou database
@param cCodObri	Chave do obrigacao
@param cAnoComp	Ano do compromisso
@param cSazComp	Chave da sazonalidade
@param cCodComp	Codigo do compromisso
@param cRegANS		Numero de registro da operadora na ANS

@return lRetorno	Retorna Verdadeiro (.T.) se localizou ou Falso (.F.) caso nao encontre

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function LocalizaCompromisso(cDataReal,cCodObri,cAnoComp,cSazComp,cCodComp,cRegANS)
	Local lRetorno		:= .T.
	Default cDataReal:= DTOS(dDataBase)
	Default cCodObri	:= ""
	Default cAnoComp	:= ""
	Default cSazComp	:= ""
	Default cCodComp	:= ""
	Default cRegANS	:= '000000'

	B3A->(dbSetOrder(2))//B3A_FILIAL + B3A_CODOPE + B3A_TIPO
	If B3A->(msSeek(xFilial("B3A")+cRegANS+'1')) .And. B3A->B3A_ATIVO = '1'
		cCodObri := B3A->B3A_CODIGO
		cSazComp := B3A->B3A_SZNLDD
	Else
		lRetorno := .F.
	EndIf

	B3D->(dbSetOrder(1))//B3D_FILIAL+B3D_CODOPE+B3D_CDOBRI+B3D_ANO+B3D_CODIGO
	If lRetorno .And. B3D->(msSeek(xFilial('B3D')+cRegANS+cCodObri+Left(cDataReal,4)+"0"+Right(cDataReal,2)))
		cAnoComp := B3D->B3D_ANO
		cCodComp := B3D->B3D_CODIGO
	Else
		lRetorno := .F.
	EndIf

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ProximaGuia

Funcao criada para movimentar a area de trabalho para a proxima guia a ser processada

@param cAlias		Alias / area de trabalho que esta sendo movimentado
@param cChaveGuia	Chave da guia posicionada (BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ProximaGuia(cAlias,cChaveGuia)
	Default cChaveGuia	:= ""

	While (cAlias)->(!Eof()) .And. cChaveGuia == (cAlias)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
		(cAlias)->(dbSkip())
	End

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} DataReconhece

Funcao criada para retornar a data de ocorrencia do procedimento

@param cAlias		Area de trabalho ou tabela que esta sendo movimentada
@param cTipData		Tipo de data que sera retornada como data de ocorrencia

@return cDatReco	Data de reconhecimento identificada

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function DataReconhece(cAlias,cTipData)
	Local cDatReco		:= ""
	Default cAlias	:= 'TRBDES'
	Default cTipData	:= '1'

	If cTipData == '2' //2-Pagamento
		cDatReco := Iif(cAlias == 'TRBDES',Iif(!Empty((cAlias)->BD7_DTPAGT),(cAlias)->BD7_DTPAGT,(cAlias)->BD7_DATPRO),(cAlias)->BD7_DATPRO)
	ElseIf cTipData == '3' //3-Procedimento
		cDatReco := (cAlias)->BD7_DATPRO
	Else //1-Digitacao
		If MV_STATISS
			cDatReco := AllTrim(DataReconPeg(cAlias))
			If Len(cDatReco) < 6
				cDatReco := (cAlias)->BD6_DTDIGI
			EndIf
		Else
			cDatReco := (cAlias)->BD6_DTDIGI
		EndIf
	EndIf

Return cDatReco
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} DataTrimestre

Funcao criada para transformar a data em trimestre valido para o SIP

@param cData	Data (AAAAMMDD) que sera transformata em trimestre (AAAAMM) ou AAAAMMDD inicial ou final do trimestre
@param nOpc		Tipo de retorno
					1 - monto o retorno da data AAAAMMDD inicial
					2 - monto o retorno da data AAAAMMDD final
					3 - default - monto o retorno do trimestre AAAAMM

@return cTrimestre	Retorno o trimestre identificado

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function DataTrimestre(cData,cOpc)
	Local nTrimestre	:= 1
	Local nAscan		:= 0
	Local cTrimestre	:= ""
	Local aPeriodos	:= {}
	Default cData		:= DTOS(dDataBase)
	Default cOpc		:= ""// "" - AAAADD, "1" - AAAAMMDD inicial, "2" - AAAAMMDD final

	aAdd(aPeriodos,{"01","02","03"})
	aAdd(aPeriodos,{"04","05","06"})
	aAdd(aPeriodos,{"07","08","09"})
	aAdd(aPeriodos,{"10","11","12"})

//Identifico o trimestre que pertence a data
	nAscan := Ascan( aPeriodos,{|x| x[1] == Substr(cData,5,2) .Or. x[2] == Substr(cData,5,2) .Or. x[3] == Substr(cData,5,2)})
	If nAscan > 0//Devo proteger nTrimestre de receber zero
		nTrimestre := nAscan
	EndIf

	If cOpc == "1"//monto o retorno da data AAAAMMDD inicial
	
		cTrimestre := SubStr(cData,1,4)
		cTrimestre += aPeriodos[nTrimestre,1]
		cTrimestre += "01"
	
	ElseIf cOpc == "2"//monto o retorno da data AAAAMMDD final
	
		cTrimestre := SubStr(cData,1,4)
		cTrimestre += aPeriodos[nTrimestre,3]
		If nTrimestre == 1
			If SubStr(cTrimestre,5,2) == "02"
				If Val(SubStr(cTrimestre,1,4)) % 4 == 0
					cTrimestre += "29"
				Else
					cTrimestre += "28"
				EndIf
			Else
				cTrimestre += "31"
			EndIf
		Else
			If SubStr(cTrimestre,5,2) $ "04,06,09,10"
				cTrimestre += "30"
			Else
				cTrimestre += "31"
			EndIf
		EndIf
	
	Else//monto o retorno do trimestre AAAAMM
		cTrimestre := Substr(cData,1,4)+PADL(Alltrim(Str(nTrimestre)),2,"0")
	EndIf

Return cTrimestre
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} EscreveLog

Funcao criada para escrever o log das despesas que nao puderam ser gravadas na central obrigacoes

@param aErro		Matriz de erros retornada pelo model
@param cMatUsu		Matricula do beneficiario
@param cChvDes		Chave da despesa ou chave da guia
@param cTipGui		Tipo da guia que originou a despesa

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function EscreveLog(aErro,cMatUsu,cChvDes,cTipGui)
	Default aErro		:= {"","","","","","","","",""}
	Default cMatUsu	:= ""
	Default cChvDes	:= ""
	Default cTipGui	:= ""

	PlsLogFil("Data;" + DTOS(Date()) + ";Hora;" + Time() + ";Usuario;" + cMatUsu + ";Chave da despesa;" + cChvDes + ";Tipo da guia;" + cTipGui + ";Erro;" + aErro[6],"job_eventodespesa_erros.csv")

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PegaProduto

Funcao criado para retornar a chave do produto do beneficiario

@param cAlias		Alias / area de trabalho que esta sendo movimentado
@param lPodeBR		Indica que deverá as regras estabelecidas na tabela padrão deverão ser consideradas para este produto
@param cCodSeg		Codigo da segmentacao do produto
@param lAtenOdon	Indica se o produto permite .T. ou nao .F. atendimento odontologico
@param cForCon		Forma de contratacao do produto / plano

@return cChaveProd	Chave do produto do beneficiario operadora+codigo+versao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function PegaProduto(cAlias,lPodeBR8,cCodSeg,lAtenOdon,cForCon)
	Local cChaveProd	:= ""
	Default cCodSeg	:= "1"
	Default cForCon	:= "1"
	Default lPodeBR8	:= .F.
	Default lAtenOdon:= .F.

	If !Empty((cAlias)->(BA3_CODPLA+BA3_VERSAO))
		cChaveProd := (cAlias)->(BA0_CODIDE+BA0_CODINT+BA3_CODPLA+BA3_VERSAO)
	Else
		cChaveProd := (cAlias)->(BA0_CODIDE+BA0_CODINT+BA1_CODPLA+BA1_VERSAO)
	EndIf

	If cAlias == "TRBEXP"
	
		If BI3->(msSeek(xFilial("BI3")+cChaveProd))
		
			lPodeBR8	:= BI3->BI3_TODOS == "1"
		
			If BI6->(msSeek(xFilial("BI6")+BI3->BI3_CODSEG))
				lAtenOdon	:= BI6->BI6_ODONTO == "1"
				cCodSeg		:= BI6->BI6_SEGSIP
			EndIf
		
			If BII->(msSeek(xFilial("BII")+BI3->BI3_TIPCON))
				cForCon := BII->BII_TIPPLA
			EndIf
		
		EndIf
	
	EndIf

Return cChaveProd
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PulaRepasse

Funcao criada para descartar / pular beneficiarios pertencentes a contrato de repasse

@param cAlias		Alias / area de trabalho que esta sendo movimentado
@param cChaveGuia	Chave da guia posicionada (BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)

@return lRetorno	Indica se pulou .T. ou nao .F. o grupo empresa considerado como repasse

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function PulaRepasse(cAlias,cChave)
	Local lRetorno		:= .F.
	Default cAlias	:= ""
	Default cChave	:= ""

	If !Empty(cAlias) .And. !Empty(cChave) .And. BG9->(msSeek(xFilial("BG9")+(cAlias)->(BA0_CODIDE+BA0_CODINT+BA1_CODEMP))) .And. BG9->BG9_REPASS == '1'
	
		If cAlias != "TRBEXP"//Proxima guia somente quando nao estiver contando beneficiarios expostos
			ProximaGuia(cAlias,@cChave)
		EndIf
		lRetorno := .T.
	
	EndIf

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PulaEstorno

Funcao criara para descartar / pular as despesas estornadas que nao devem ser consideradas=

@param cAlias		Alias / area de trabalho que esta sendo movimentado
@param cChaveGuia	Chave da guia posicionada (BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)

@return lRetorno	Indica se pulou .T. ou nao .F. despesa

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function PulaEstorno(cAliEst,cChaveGuia)
	Local lRetorno			:= .F.
	Default cAliEst		:= ""
	Default cChaveGuia	:= ""

//Despreza guias de consulta e servico estornadas | Esta do Indice 1 da BD5
	If !Empty(cAliEst) .And. !Empty(cChaveGuia) .And. (cAliEst)->BD7_TIPGUI $ '01,02' .And. BD5->(msSeek(xFilial("BD5")+cChaveGuia)) .And. !Empty(BD5->BD5_GUESTO) .And. BD5->BD5_ESTORI == "1"
	
		ProximaGuia(cAliEst,cChaveGuia)
		lRetorno := .T.
	
	EndIf

	BD5->(dbCloseArea())

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PulaProduto

Funcao criara para descartar / pular os produtos que nao sao informados para ANS

@param cAlias		Alias / area de trabalho que esta sendo movimentado
@param cChaveGuia	Chave do produto que sera testado

@return lRetorno	Indica se pulou .T. ou nao .F. produto

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function PulaProduto(cAliPrd,cChaveProd,aProduto)
	Local lRetorno			:= .F.
	Local nProduto			:= 0
	Default cAliPrd		:= ""
	Default cChaveProd	:= ""
	Default aProduto		:= {}

	nProduto := aScan(aProduto,{|x| x[1] == cChaveProd})

	If nProduto == 0 .And. !Empty(cAliPrd) .And. !Empty(cChaveProd) .And. BI3->(msSeek(xFilial("BI3")+cChaveProd)) .And. BI3->BI3_INFANS == '0'
	
		If cAliPrd != 'TRBEXP'
			ProximaGuia(cAliPrd,cChaveProd)
		EndIf
		lRetorno := .T.
		aAdd(aProduto,{cChaveProd,BI3->BI3_INFANS})

	Else

		If nProduto > 0 .And. cAliPrd != 'TRBEXP' .And. aProduto[nProduto,1] == '0'
			ProximaGuia(cAliPrd,cChaveProd)
			lRetorno := .T.
		EndIf

	EndIf

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PegaNatSaude

Funcao criada para retornar a matriz de natureza de saude BF0

@param cClasip	opicional - quando informado retorna apenas os itens pertencetees ao grupo cClaSip

@return aNatSaude	Matriz de natureza de saude
@description
[1] - BF0_CODIGO	-	codigo da naturea de saude
[2] - 0				-	zero
[3] - data vazia	-	data vazia
[4] - BF0_IDADE1	-	idade de
[5] - BF0_IDADE2	-	idade ate
[6] - BF0_SEXO		-	sexo
[7] - BF0_NIVEL	-	1-grupo; 2-subgrupo; 3-item
[7] - BF0_CODSUP	-	1-grupo; 2-subgrupo; 3-item

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function PegaNatSaude(cClaSIP)
	Local aNatSaude	:= {}
	Local cSql			:= ""
	Default cClaSIP	:= ""

	BF0->(dbSetOrder(3))//BF0_FILIAL+BF0_GRUGEN+BF0_CODSUP+BF0_CODIGO

	cSql := "SELECT BF0_CODSUP, BF0_CODIGO, BF0_NIVEL, BF0_IDADE1, BF0_IDADE2, BF0_SEXO "
	cSql += "FROM " + RetSqlName("BF0") + " BF0 "
	cSql += "WHERE BF0_FILIAL = '" + xFilial("BF0") + "' AND BF0_GRUGEN = '" + GetNewPar("MV_PLGRSIP","0001") + "' AND BF0_BENEF = '1' "
	If Empty(cClaSIP)
		cSql += "AND BF0.D_E_L_E_T_ = ' '  "
		cSql += "ORDER BY BF0_CODIGO"
	Else
		cSql += " AND BF0_NIVEL = '3' AND BF0_CODSUP = '" + cClaSIP + "' AND (BF0_IDADE1+BF0_IDADE2 > 0 OR BF0_SEXO <> ' ' ) AND BF0.D_E_L_E_T_ = ' '  "
	EndIf

	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBBF0",.F.,.T.)

	If Empty(cClaSIP)
	
		While !TRBBF0->(Eof())
		
			If TRBBF0->BF0_NIVEL < '3' //1=Grupo;2=Sub-Grupo;3=Item - Para os itens sinteticos devo buscar todas as classificacoes analiticas
			
				If BF0->(msSeek(xFilial("BF0")+GetNewPar("MV_PLGRSIP","0001")+TRBBF0->BF0_CODIGO))
				
					While !BF0->(Eof()) .And. BF0->BF0_CODSUP == TRBBF0->BF0_CODIGO
					
						If aScan(aNatSaude,{|x| x[1] == BF0->BF0_CODIGO}) == 0
						
							aAdd(aNatSaude,{BF0->BF0_CODIGO,0,CTOD(""),BF0->BF0_IDADE1, BF0->BF0_IDADE2,BF0->BF0_SEXO, BF0->BF0_NIVEL})
						
						EndIf
					
						BF0->(DbSkip())
					
					EndDo
				
				EndIf//BF0->(msSeek(xFilial("BF0")+GetNewPar("MV_PLGRSIP","0001")+TRBBF0->BF0_CODIGO))
			
				If aScan(aNatSaude,{|x| x[1] == TRBBF0->BF0_CODIGO}) == 0
				
					aAdd(aNatSaude,{TRBBF0->BF0_CODIGO,0,CTOD(""),TRBBF0->BF0_IDADE1, TRBBF0->BF0_IDADE2, TRBBF0->BF0_SEXO, TRBBF0->BF0_NIVEL})
				
				EndIf
			
			EndIf//If TRBBF0->BF0_NIVEL < '3'
		
			TRBBF0->(dbSkip())
		
		EndDo
	
	Else //Empty(cClaSIP)
	
		While !TRBBF0->(Eof())
		
			aAdd(aNatSaude,{TRBBF0->BF0_CODIGO,0,CTOD(""),TRBBF0->BF0_IDADE1, TRBBF0->BF0_IDADE2,TRBBF0->BF0_SEXO, TRBBF0->BF0_NIVEL})
			TRBBF0->(dbSkip())
		
		EndDo
	
	EndIf

	If Len(aNatSaude) > 0
		aSort(aNatSaude,,,{|x,y| x[1] < y[1]})
	EndIf

	BF0->(dbCloseArea())
	TRBBF0->(dbCloseArea())

Return aNatSaude
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} BenefBloqueio

Funcao criada para verificar se o beneficiario esta bloqueado no periodo do envio do SIP

@param cAlias		Alias / area de trabalho que esta sendo movimentado
@param cDataRef	Data de referencia
@param cDataBlo	Data de bloqueio do beneficiario

@return lRetorno	Indica se o beneficiario estava .T. ou nao .F. bloqueado no periodo

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function BenefBloqueio(cAlias,cDataRef,cDataBlo)
	Local lRetorno	:= .F.
	Local lBlqANS	:= .F.
	Local cSql		:= ""
	Local cDataIni	:= DataTrimestre(cDataRef)+"00"
	Local cDataFin	:= Left(cDataIni,4)+Soma1(SubStr(cDataIni,5,2),2)+"99"

	cDataBlo	:= (cAlias)->BA1_DATBLO

	cSql := "SELECT BCA_TIPO, BCA_DATA, BCA_MOTBLO, BCA_NIVBLQ "
	cSql += "FROM " + RetSqlName("BCA") +" BCA "
	cSql += "WHERE BCA_FILIAL = '"+ xFilial("BCA") +"' AND BCA_MATRIC = '" + (cAlias)->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC) + "' AND BCA_TIPREG = '" + (cAlias)->BA1_TIPREG + "' "
	cSql += "AND BCA_DATA >= '" + cDataIni + "' AND BCA_DATA <= '" + cDataFin + "' AND BCA_TIPO = '0' AND BCA.D_E_L_E_T_ = ' '  "
	cSql += "ORDER BY BCA_DATA, R_E_C_N_O_"

	cSql := ChangeQuery(cSql)
//Conout("[" + Time() + "] Inicio BenefBloqueio")
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBBCA",.F.,.T.)
//Conout("[" + Time() + "] Termino BenefBloqueio")

	While !TRBBCA->(Eof())
	
		lBlqANS := .F.
	
		Do Case
		
		Case TRBBCA->BCA_NIVBLQ == "U" // Nivel de Usuario
			
			If  BG3->(msSeek(xFilial("BG3")+TRBBCA->BCA_MOTBLO))
				If  !Empty(BG3->BG3_BLQANS)
					lBlqANS := .T.
				EndIf
			EndIf
			
		Case TRBBCA->BCA_NIVBLQ == "F" // Nivel de Familia
			
			If  BG1->(MsSeek(xFilial("BG1")+TRBBCA->BCA_MOTBLO))
				If  !Empty(BG1->BG1_BLQANS)
					lBlqANS := .T.
				EndIf
			EndIf
			
		Case TRBBCA->BCA_NIVBLQ == "S" // Nivel de Sub-Contrato
			
			If  BQU->(MsSeek(xFilial("BQU")+TRBBCA->BCA_MOTBLO))
				If  !Empty(BQU->BQU_BLQANS)
					lBlqANS := .T.
				EndIf
			EndIf
			
		EndCase
	
		If  lBlqANS
			cDataBlo := TRBBCA->BCA_DATA
		EndIf
	
		TRBBCA->(dbSkip())
	
	EndDo

	TRBBCA->(dbCloseArea())

	If !Empty(cDataBlo) .And. cDataBlo < cDataIni
		lRetorno := .T.
	EndIf

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} CarregaCarencia

Funcao criada para carregar informacoes de carencia do beneficiario

@param cAlias		Alias / area de trabalho que esta sendo movimentado
@param cMatric		Matricula do beneficiario
@param cContrato	Chave completa do contrato do beneficiario
@param cProduto	Chave completa do produto do beneficiario

@return lRetorno	Indica se foi .T. ou nao .F. encontrado carencia para o beneficiario no PLS

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function CarregaCarencia(cAlias,cMatUsu,cContrato,cProduto)
	Local lRetorno	:= .F.
	Local cSql		:= ""
	Local cOpeUsr	:= SubStr(cMatUsu,1,4)
	Local cCodEmp	:= SubStr(cMatUsu,5,4)
	Local cMatric	:= SubStr(cMatUsu,9,6)
	Local cTipReg	:= SubStr(cMatUsu,15,2)
	Local cNumCon	:= SubStr(cContrato,5,12)
	Local cVerCon	:= SubStr(cContrato,17,3)
	Local cSubCon	:= SubStr(cContrato,21,9)
	Local cVerSub	:= SubStr(cContrato,29,3)
	Local cCodPro	:= SubStr(cProduto,1,4)
	Local cVerPro	:= SubStr(cProduto,6,3)

//Consulta para obter os dados de cobertura/carencia, otimizado para o Exposto.
	cSql := " SELECT BR8_CODPAD, BR8_CODPSA, BR8_CLASIP, BR8_CLASP2, BG8_CODGRU, BR8_REGATD, "
	cSql += " BFG_CARENC, BFG_UNCAR,  BFG_CLACAR, BFG_DATCAR, BFG_BENUTL, "
	cSql += " BFE_CODGRU, BFE_DATCAR, "
	cSql += " BFD_CARENC, BFD_UNCAR, BFD_CLACAR, BFD_BENUTL, "
	cSql += " BFC_CODGRU, "
	cSql += " BT8_CARENC, BT8_UNCAR, BT8_CLACAR, BT8_BENUTL, "
	cSql += " BT7_CARENC, BT7_UNCAR, "
	cSql += " BB2_CARENC, BB2_UNCAR, BB2_CLACAR, BB2_BENUTL, "
	cSql += " BRV_CODGRU,BG8_CARENC, BG8_UNCAR, BG8_CLACAR, BG8_BENUTL, "
	cSql += " BR8_CARENC, BR8_UNCAR, BR8_CLACAR "

	cSql += " FROM " + RetSqlName("BR8") + " BR8 "
//LIGAR DIRETAMENTE NO PROCEDIMENTO PARA OBTER OS GRUPOS DE COBERTURA DE CADA UM...
	cSql += " LEFT OUTER JOIN " + RetSqlName("BG8") + " BG8 "
	cSql += " ON BG8_FILIAL = '" + xFilial("BG8") + "' "
	cSql += " AND BG8_CODPAD = BR8_CODPAD "
	cSql += " AND BG8_CODPSA = BR8_CODPSA "
	cSql += " AND BG8.D_E_L_E_T_ = ' '  "

//COBERTURA NO USUARIO - PROCEDIMENTOS EXCLUSIVOS PARA O BENEFICIARIO
	cSql += " LEFT OUTER JOIN " + RetSqlName("BFG") + " BFG "
	cSql += " ON BFG_FILIAL = '" + xFilial("BFG") + "' "
	cSql += " AND BFG_CODPAD = BR8_CODPAD "
	cSql += " AND BFG_CODPSA = BR8_CODPSA "
	cSql += " AND BFG_CODINT = '"+cOpeUsr+"' "
	cSql += " AND BFG_CODEMP = '"+cCodEmp+"' "
	cSql += " AND BFG_MATRIC = '"+cMatric+"' "
	cSql += " AND BFG_TIPREG = '"+cTipReg+"' "
	cSql += " AND BFG.D_E_L_E_T_ = ' '  "

//GRUPO DE COBERTURA NO USUARIO
	cSql += " LEFT OUTER JOIN " + RetSqlName("BFE") + " BFE "
	cSql += " ON BFE_FILIAL = '" + xFilial("BFE") + "' "
	cSql += " AND BFE_CODINT = '" + cOpeUsr + "' "
	cSql += " AND BFE_CODEMP = '" + cCodEmp + "' "
	cSql += " AND BFE_MATRIC = '" + cMatric + "' "
	cSql += " AND BFE_TIPREG = '" + cTipReg + "' "
	cSql += " AND BFE_CODGRU = BG8_CODGRU "
	cSql += " AND BFE.D_E_L_E_T_ = ' '  "

//COBERTURA FAMILIA - EXCLUSIVOS DE PROCEDIMENTOS NA FAMILIA...
	cSql += " LEFT OUTER JOIN " + RetSqlName("BFD") + " BFD "
	cSql += " ON BFD_FILIAL = '" + xFilial("BFD") + "' "
	cSql += " AND BFD_CODINT = '" + cOpeUsr + "' "
	cSql += " AND BFD_CODEMP = '" + cCodEmp + "' "
	cSql += " AND BFD_MATRIC = '" + cMatric + "' "
	cSql += " AND BFD_CODPAD = BR8_CODPAD "
	cSql += " AND BFD_CODPSA = BR8_CODPSA "
	cSql += " AND BFD.D_E_L_E_T_ = ' '  "

//GRUPOS DE COBERTURA CONTIDOS NA FAMILIA...
	cSql += " LEFT OUTER JOIN " + RetSqlName("BFC") + " BFC "
	cSql += " ON BFC_FILIAL = '" + xFilial("BFC") + "' "
	cSql += " AND BFC_CODINT = '" + cOpeUsr + "' "
	cSql += " AND BFC_CODEMP = '" + cCodEmp + "' "
	cSql += " AND BFC_MATRIC = '" + cMatric + "' "
	cSql += " AND BFC_CODGRU = BG8_CODGRU "
	cSql += " AND BFC.D_E_L_E_T_ = ' '  "

//OBTEM PROCEDIMENTOS PARAMETRIZADOS EXCLUSIVOS NO CONTRATO/SUBCONTRATO
	cSql += " LEFT OUTER JOIN " + RetSqlName("BT8") + " BT8 "
	cSql += " ON BT8_FILIAL = '" + xFilial("BT8") + "' "
	cSql += " AND BT8_CODINT = '" + cOpeUsr + "' "
	cSql += " AND BT8_CODIGO = '" + cCodEmp + "' "
	cSql += " AND BT8_NUMCON = '" + cNumCon + "' "
	cSql += " AND BT8_VERCON = '" + cVerCon + "' "
	cSql += " AND BT8_SUBCON = '" + cSubCon + "' "
	cSql += " AND BT8_VERSUB = '" + cVerSub + "' "
	cSql += " AND BT8_CODPRO = '" + cCodPro + "' "
	cSql += " AND BT8_VERPRO = '" + cVerPro + "' "
	cSql += " AND BT8_CODPAD = BR8_CODPAD "
	cSql += " AND BT8_CODPSA = BR8_CODPSA "
	cSql += " AND BT8.D_E_L_E_T_ = ' '  "

//OBTEM GRUPOS DE COBERTURA EXCLUSIVOS DO CONTRATO/SUBCONTRATO
	cSql += " LEFT OUTER JOIN " + RetSqlName("BT7") + " BT7 "
	cSql += " ON BT7_FILIAL = '" + xFilial("BT7") + "' "
	cSql += " AND BT7_CODINT = '" + cOpeUsr + "' "
	cSql += " AND BT7_CODIGO = '" + cCodEmp + "' "
	cSql += " AND BT7_NUMCON = '" + cNumCon + "' "
	cSql += " AND BT7_VERCON = '" + cVerCon + "' "
	cSql += " AND BT7_SUBCON = '" + cSubCon + "' "
	cSql += " AND BT7_VERSUB = '" + cVerSub + "' "
	cSql += " AND BT7_CODPRO = '" + cCodPro + "' "
	cSql += " AND BT7_VERPRO = '" + cVerPro + "' "
	cSql += " AND BT7_CODGRU = BG8_CODGRU "
	cSql += " AND BT7.D_E_L_E_T_ = ' '  "

//OBTEM CARENCIAS POR PROCEDIMENTO NO PRODUTO DO BENEFICIARIO
	cSql += " LEFT OUTER JOIN " + RetSqlName("BB2") + " BB2 "
	cSql += " ON BB2_FILIAL = '" + xFilial("BB2") + "' "
	cSql += " AND BB2_CODIGO = '" + cOpeUsr + cCodPro + "' " //OPERADORA E PRODUTO
	cSql += " AND BB2_VERSAO = '" + cVerPro + "' "
	cSql += " AND BB2_CODPAD = BR8_CODPAD "
	cSql += " AND BB2_CODPSA = BR8_CODPSA "
	cSql += " AND BB2_BENUTL = '1' " //SOMENTE OS ATIVOS
	cSql += " AND BB2.D_E_L_E_T_ = ' '  "

//GRUPOS DE COBERTURA DO PRODUTO DO BENEFICIARIO...
	cSql += " LEFT OUTER JOIN " + RetSqlName("BRV") + " BRV "
	cSql += " ON BRV_FILIAL = '" + xFilial("BRV") + "' "
	cSql += " AND BRV_CODPLA = '" + cOpeUsr + cCodPro + "' " //OPERADORA + PRODUTO
	cSql += " AND BRV_VERSAO = '" + cVerPro + "' "
	cSql += " AND BRV_CODGRU = BG8_CODGRU "
	cSql += " AND BRV.D_E_L_E_T_ = ' '  "

//LEMBRETE CASO O PRODUTO SEJA CONSIDERA PADRAO = SIM, DEVE-SE PEGAR TAMBEM COMO COBERTURA/CARENCIA OS DADOS DA BR8
	cSql += " WHERE BR8_FILIAL = '" + xFilial("BR8") + "' "
	cSql += " AND (BR8_CLASIP <> ' ' OR BR8_CLASP2 <> ' ') "
	cSql += " AND BR8_BENUTL = '1' "

//CASO SEJA PARAMETRIZADO SOMENTE COM PROCEDIMENTOS, HABILITAR O PARAMETRO ABAIXO (MAIOR DESEMPENHO).
	If GetNewPar("MV_PLFCSOP","0") == "1"
		cSql += " AND BR8_TPPROC = '0' "
	EndIf

//CAMPO CRIADO PARA CONFIGURAR SE CONSIDERA OU NAO NO CALCULO DE BENEF FORA DE CARENCIA...
	cSql += " AND BR8_FCAREN = '1' "
	cSql += " AND BR8.D_E_L_E_T_ = ' '  "

	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBCAR",.F.,.T.)

	If TRBCAR->(Eof())
		lRetorno := .F.
	Else
		lRetorno := .T.
	EndIf

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSNioInCo

Funcao criada para alimentar a tabela de carencia x beneficiario B3O

@param cRegANS		Numero de registro da operadora na ANS
@param cMatric		Matricula do beneficiario na operadora
@param cItem		Codigo do item assistencial
@param nDiasCob	Quantidade de dias coberto
@param cCodObri	Chave da obrigacao
@param cCodComp	Chave do compromisso
@param cAno			Ano do compromisso
@param nOpe			Codigo da operacao 3-Inclui ou 4-Altera

@return lRetorno	Indica se .T. inclui ou nao .F. carencia para o beneficiario

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSNioInCo(cRegANS,cMatric,cItem,nDiasCob,cCodObri,cCodComp,cAno,nOpe)
	Local lRetorno		:= .F.
	Default cRegANS	:= ""
	Default cMatric	:= ""
	Default cItem		:= ""
	Default cCodObri	:= ""
	Default cCodComp	:= ""
	Default cAno		:= ""
	Default nDiasCob	:= 0
	Default nOpe		:= MODEL_OPERATION_INSERT

	oModel	:= FWLoadModel( 'PLSMVCCAR' )
	oModel:SetOperation( nOpe )
	oModel:Activate()
	If nOpe != MODEL_OPERATION_DELETE
		oModel:SetValue( 'B3OMASTER', 'B3O_FILIAL'	, xFilial('B3O') )
		oModel:SetValue( 'B3OMASTER', 'B3O_CODOPE'	, cRegANS )
		oModel:SetValue( 'B3OMASTER', 'B3O_MATRIC'	, cMatric )
		oModel:SetValue( 'B3OMASTER', 'B3O_ITEM'		, cItem )
		oModel:SetValue( 'B3OMASTER', 'B3O_DIACOB'	, nDiasCob )
		oModel:SetValue( 'B3OMASTER', 'B3O_CDOBRI'	, cCodObri )
		oModel:SetValue( 'B3OMASTER', 'B3O_CDCOMP'	, cCodComp )
		oModel:SetValue( 'B3OMASTER', 'B3O_ANO'		, cAno )
	EndIf
	If oModel:VldData()
		oModel:CommitData()
		lRetorno := .T.
	Else
		aErro := oModel:GetErrorMessage()
		EscreveLog(aErro,cMatric,cItem,'EXP')
	EndIf

	oModel:DeActivate()
	oModel:Destroy()
	FreeObj(oModel)
	oModel := Nil
	DelClassInf()

Return lRetorno

Function PLSIncCob(cRegANS,cMatric,cItem,nDiasCob,cCodObri,cCodComp,cAno,nOpe,aEstruB3O)
	Local lRetorno		:= .F.
	Local cFilB3O		:= xFilial("B3O")
	Default cRegANS		:= ""
	Default cMatric		:= ""
	Default cItem		:= ""
	Default cCodObri	:= ""
	Default cCodComp	:= ""
	Default cAno		:= ""
	Default nDiasCob	:= 0
	Default nOpe		:= MODEL_OPERATION_INSERT

	dbAppend()

	FieldPut(CENPOSCMP(aEstruB3O,'B3O_FILIAL'),cFilB3O)
	FieldPut(CENPOSCMP(aEstruB3O,'B3O_CODOPE'),cRegANS)
	FieldPut(CENPOSCMP(aEstruB3O,'B3O_CDOBRI'),cMatric)
	FieldPut(CENPOSCMP(aEstruB3O,'B3O_CDCOMP'),cItem)
	FieldPut(CENPOSCMP(aEstruB3O,'B3O_ANO'),cCodObri)
	FieldPut(CENPOSCMP(aEstruB3O,'B3O_MATRIC'),cCodComp)
	FieldPut(CENPOSCMP(aEstruB3O,'B3O_ITEM'),cItem)
	FieldPut(CENPOSCMP(aEstruB3O,'B3O_DIACOB'),nDiasCob)

	dbcommit()

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SomaExpTot

Funcao criada para somar o total de dias dos beneficiarios expostos

@param aExpTot		Matriz com [1] classificacao, [2] dias coberto, [3] tipo de plano, [4] segmentacao, [5] matricula
@param cClaSip		Classificacao do SIP
@param nDiasCob	Quantidade de dias coberto
@param cTpPlan		Tipo de plano / forma de contratacao
@param cCodSeg		Segmentacao do plano
@param cMatric		Matricula do beneficiario

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SomaExpTot(aExpTot,cClaSip,nDiasCob,cTpPlan,cCodSeg,cMatric)
	Local nPos := 0

	nPos := aScan(aExpTot,{|x| x[1]+x[3]+x[4]+x[5] == cClaSip+cTpPlan+cCodSeg+cMatric})

	If nPos > 0
		aExpTot[nPos,2] += nDiasCob
	Else
		aAdd(aExpTot,{cClaSip,nDiasCob,cTpPlan,cCodSeg,cMatric})
	EndIf

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlsAtuMonitor

Funcao criada para atualizar mensagem de observacao no servidor

@param nQtdeReg		Quantidade de registros processados
@param cMsg			Mensagem informativa

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function PlsAtuMonitor(nQtdeReg,cMsg)
	Default nQtdeReg	:= 0
	Default cMsg		:= ""

	If nQtdeReg % 1000 == 0 .Or. nQtdeReg == 1
	
		PtInternal(1,AllTrim(cMsg))
	
	EndIf

Return Nil
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ListaBenef

Funcao criada para criar os ranges de beneficiarios a serem processados em cada job de expostos

@param cDataRef		Data de inicio do periodo a ser apurado

@return aBenef		Matriz com os 6 (seis) ranges de beneficiarios

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ListaBenef(cDataRef)
	Local aBenef 	:= {}
	Local cSql		:= ""
	Local cWhere	:= ""//" AND BA1_CODINT = '0001' AND BA1_CODEMP = '0001' AND BA1_MATRIC = '009681' AND BA1_TIPREG = '00' AND BA1_DIGITO = '3' "
	Local nProcAux	:= 0
	Local nJ			:= 0

	cSql := "SELECT COUNT(1) QTDE FROM " + RetSqlName("BA1") + " WHERE BA1_FILIAL = '" + xFilial("BA1") + "' "
	cWhere += " AND BA1_INFANS = '1' AND D_E_L_E_T_ = ' '  AND (BA1_DATBLO = '"+ Space(8) +"' OR BA1_DATBLO >= '" + DataTrimestre(cDataRef) + "') "
	cSql += cWhere

	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TEMP",.F.,.T.)

	If !TEMP->(Eof())
		nQtd := TEMP->QTDE
		TEMP->(dbCloseArea())
	
		cSql := "SELECT R_E_C_N_O_ RECNO FROM " + RetSqlName("BA1") + " WHERE BA1_FILIAL = '" + xFilial("BA1") + "' AND D_E_L_E_T_ = ' ' "
		cSql += cWhere
		cSql += " ORDER BY R_E_C_N_O_ "
		cSql := ChangeQuery(cSql)
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TEMP",.F.,.T.)
	
		If !TEMP->(Eof())
		
			nQtdRng := nQtd / 6
			If nQtdRng > int(nQtdRng)
				nQtdRng := Int(nQtdRng) + 1
			EndIf
		
			nProc := 1
			nVolta := 1
			While !TEMP->(Eof()) .AND. nVolta <= 6
			
				aAdd(aBenef,{})
			
			//Guardo o primeiro Recno do range
				TEMP->(DbGoto(nProc))
				aAdd(aBenef[nVolta],TEMP->RECNO)
			//Guardo o ultimo rencno do range
			
				nProcAux := nProc //Somo a qtd de itens que haverá no range
				nProc += nQtdRng - 1 //Somo a qtd de itens que haverá no range
			//Por ser uma query, não consigo dar um DbGoto, então vou avançando até o registro que eu quero
				For nJ := nProcAux to nProc
					If TEMP->(Eof())
						Exit
					Else
						nRecnoAux := TEMP->RECNO
						TEMP->(dbSkip())
					EndIf
				
				Next nJ
			
				aAdd(aBenef[nVolta],nRecnoAux)
			
				nProc++
				nVolta++
			
			EndDo
		
		EndIf
	EndIf

	TEMP->(dbCloseArea())

Return aBenef
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PegaCIDInt

Funcao criada para retornar o CID informado na guia de internacao

@param cChvGuia		Chave da guia

@return cCID		Codigo do CID encontrado

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function PegaCIDInt(cChvGuia)
	Local cCID			:= ""
	Default cChvGuia	:= ""

	BE4->(dbSetOrder(1))//BE4_FILIAL + BE4_CODOPE + BE4_CODLDP + BE4_CODPEG + BE4_NUMERO + BE4_SITUAC + BE4_FASE

	If !Empty(cChvGuia) .And. BE4->(msSeek(xFilial("BE4")+cChvGuia))
	
		If Empty(BE4->BE4_CIDREA)
		
			cCID := BE4->BE4_CID
		
		Else
		
			BA9->(dbSetOrder(1))
			If BA9->(msSeek(xFilial("BA9")+BE4->BE4_CIDREA))
				cCID := BA9->BA9_CODDOE
			EndIf
			BA9->(dbCloseArea())
		
		EndIf
	
	EndIf

	BE4->(dbCloseArea())

Return cCID
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SIPVLRBD7

Funcao criada para retornar o valor do evento existente na GRI

@description
No SIP eh considerado sempre o evento da GRI quando este tambem existe na GHI. Aqui eu vou retornar o
valor do evento pago na GHI, pois na GRI ele tem motivo de bloqueio ou esta bloqueado o pagamento

@param pGuiInt		Chave da guia de internacao
@param pOpeLot		Codigo da operadora de pagamento
@param pLotIni		Valor inicial do range de lotes de pagamento
@param pLotFin		Valor final do range de lotes de pagamento
@param pCodEmp		Codigo do grupo empresa
@param pCodPad		Tipo de tabela
@param pCodPro		Codigo do evento
@param pDatPro		Data do procedimento
@param pHorPro		Hora do procediemnto
@param pFase		Fase da guia

@return nValorBD7	Valor de pagamento do evento apurado

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SIPVLRBD7(pGuiInt,pOpeLot,pLotIni,pLotFin,pCodEmp,pCodPad,pCodPro,pDatPro,pHorPro,pFase)
	Local nValorBD7 := 0
	Local cQuery    := ""
	Local cLisReps		:= GetNewPar("MV_PLSGEIN ","0050")
	Default pGuiInt := ""
	Default pOpeLot := PlsIndPad()
	Default pLotIni := ""
	Default pLotFin := ""
	Default pCodEmp := GetNewPar("MV_PLSGEIN","0050")
	Default pCodPad := ""
	Default pCodPro := ""
	Default pDatPro := ""
	Default pHorPro := ""
	Default pFase   := "4"

	cQuery := "SELECT BD7_VLRPAG FROM " + RetSqlName("BD7") + " BD7 "
	cQuery += " INNER JOIN " + RetSqlName("BD5") + " BD5 ON "
	cQuery += "     BD5_FILIAL = BD7_FILIAL "
	cQuery += " AND BD5_GUIINT = '" + pGuiInt + "'"
	cQuery += " AND BD5_CODOPE = BD7_CODOPE "
	cQuery += " AND BD5_CODLDP = BD7_CODLDP "
	cQuery += " AND BD5_CODPEG = BD7_CODPEG "
	cQuery += " AND BD5_NUMERO = BD7_NUMERO "
	cQuery += " AND BD5_SITUAC = BD7_SITUAC "
	cQuery += " AND BD5_FASE   = BD7_FASE   "
	cQuery += " AND BD5.D_E_L_E_T_ = ' ' "
	cQuery += " WHERE BD7_FILIAL  = '" + xFilial("BD5") + "' "
	cQuery += "   AND BD7_OPELOT  = '" + pOpeLot + "' "
	cQuery += "   AND BD7_NUMLOT >= '" + pLotIni + "'"
	cQuery += "   AND BD7_NUMLOT <= '" + pLotFin + "'"
	cQuery += "   AND BD7_CODEMP NOT IN ('" + StrTran(cLisReps,",","','") + "')"
	cQuery += "   AND BD7_CODPAD  = '" + pCodPad + "'"
	cQuery += "   AND BD7_CODPRO  = '" + pCodPro + "'"
	cQuery += "   AND BD7_DATPRO  = '" + pDatPro + "'"
//cQuery += "   AND BD7_HORPRO  = '" + pHorPro + "'"
	cQuery += "   AND BD7_LIBERA <> '1' "
	cQuery += "   AND BD7_FASE    = '" + pFase + "' "
	cQuery += "   AND BD7_SITUAC  = '1' "
	cQuery += "   AND (BD7_BLOPAG <> '1' Or BD7_MOTBLO = ' ')"
	cQuery += "   AND BD5_TIPGUI = '06'"
	cQuery += "   AND BD7.D_E_L_E_T_ = ' '"
	cQuery += "   AND BD5.D_E_L_E_T_ = ' '"

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRBSIP",.F.,.T.)

	If !TRBSIP->(Eof())
		nValorBD7 := TRBSIP->BD7_VLRPAG
	EndIf

	TRBSIP->(dbCloseArea())

Return nValorBD7
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} BuscaDente

Funcao criada para retorna em qual dente foi realizado o evento do grupo I

@param cChaveGuia	(cAlias)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO)

@return cDente		Identificacao do dente

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function BuscaDente(cChaveGuia)
	Local cSql				:= ""
	Local cDente			:= ""
	Default cChaveGuia	:= ""

	cSql := "SELECT BE2_DENREG FROM " + RetSqlName("BE2") + " BE2, " + RetSqlName("BEA") + " BEA "
	cSql += "WHERE BE2_FILIAL = '" + xFilial("BE2") + "' AND BE2_FILIAL = '" + xFilial("BE2") + "' AND BE2_OPEMOV = BEA_OPEMOV AND BE2_ANOAUT = BEA_ANOAUT AND BE2_MESAUT = BEA_MESAUT AND BE2_NUMAUT = BEA_NUMAUT "
	cSql += "AND BEA_OPEMOV = '" + SubStr(cChaveGuia,1,4) + "' AND BEA_CODLDP = '" + SubStr(cChaveGuia,5,4) + "' AND BEA_CODPEG = '" + SubStr(cChaveGuia,9,8) + "' AND BEA_NUMGUI = '" + SubStr(cChaveGuia,17,8) + "' "
	cSql += "AND BEA_ORIMOV = '" + SubStr(cChaveGuia,25,1) + "' AND BE2.D_E_L_E_T_ = ' '  AND BEA.D_E_L_E_T_ = ' '  "

	cSql := ChangeQuery(cSql)
//Conout("[" + Time() + "] Inicio BuscaDente")
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"DENT",.F.,.T.)
//Conout("[" + Time() + "] Termino BuscaDente")

	If !DENT->(Eof())
		cDente := DENT->BE2_DENREG
	EndIf

	DENT->(dbCloseArea())

Return cDente
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} AtuPrinc

Funcao criada para atualizar o evento principal da guia com os valores de eventos sem classificacao

@param aProSemCla	Matriz com informacoes dos procedimentos nao classificados

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function AtuPrinc(aProSemCla)
	Local lContinua	:= .T.
	Local cSql			:= ""
	Local aGuia			:= {}
	Local nFor			:= 0
	Local nVlrEve		:= 0
	Default aProSemCla	:= {}
	//B3L_FILIAL+B3L_CODOPE+B3L_CODOBR+B3L_ANOCMP+[B3L_CDCOMP]+B3L_EVEDES+B3L_MATRIC+B3L_CDTPTB+B3L_CODEVE+B3L_CLAAMB+B3L_CLAINT+B3L_FORCON+B3L_SEGMEN+DTOS(B3L_DATEVE) 
	//Vou filtrar a guia para montrar a matriz aGuia
	cSql := "SELECT R_E_C_N_O_ RECNO, B3Q_CLAAMB, B3Q_CLAINT, B3Q_GRPINT, B3Q_REGINT FROM " + RetSqlName("B3Q") + " "
	If BANCO == "MSSQL7"
		cSql += "WITH (NOLOCK) "
	EndIf
	cSql += "WHERE B3Q_FILIAL = '" + xFilial("B3Q") + "' "
	cSql += "AND B3Q_CODOPE = '" + aProSemCla[1,1] + "' AND B3Q_CODOBR = '" + aProSemCla[1,2] + "' AND B3Q_ANOCMP = '" + aProSemCla[1,3] + "' AND B3Q_CDCOMP = '" + aProSemCla[1,4] + "' AND B3Q_EVEDES = '" + aProSemCla[1,5] + "' "
	cSql += "AND B3Q_MATRIC = '" + aProSemCla[1,6] + "' AND D_E_L_E_T_ = ' ' "
	cSql := ChangeQuery(cSql)
	cSql := InsereNoLock(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TPRI",.F.,.T.)

	If !TPRI->(Eof())
	
		While !TPRI->(Eof())
		
			If Empty(TPRI->B3Q_GRPINT) .And. Empty(TPRI->B3Q_REGINT) //Nao tem como ser internacao
				aAdd(aGuia,{Iif(!Empty(TPRI->B3Q_CLAAMB),TPRI->B3Q_CLAAMB,TPRI->B3Q_CLAINT),TPRI->RECNO})
			Else
				aAdd(aGuia,{Iif(!Empty(TPRI->B3Q_CLAINT),TPRI->B3Q_CLAINT,TPRI->B3Q_CLAAMB),TPRI->RECNO})
			EndIf
		
			TPRI->(dbSkip())
		
		EndDo
	
		//Ordeno pelas classificacoes encontradas na guia
		aSort(aGuia,,,{ |x,y| x[1] > y[1]})
	
		For nFor := 1 TO Len(aProSemCla)
		
			nVlrEve += aProSemCla[nFor,7]//somo todos os valores dos itens sem classificacao
		
		Next nFor
	
		B3Q->(dbGoTo(aGuia[1,2]))//Posiciono no primeiro/principal item da guia
		B3Q->(RecLock("B3Q",.F.))
		B3Q->B3Q_VLREVE	+= nVlrEve//acrescento o valor somado ao item principal
		B3Q->B3Q_STATUS := '1'
		B3Q->(msUnLock())

	Else

		For nFor := 1 TO Len(aProSemCla)
		
			If !TmpIncDesp(aProSemCla[1,1],aProSemCla[1,2],aProSemCla[1,3],aProSemCla[1,4],aProSemCla[nFor,8])
				PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Despesa não integrada [" + aProSemCla[1,5] + "]",ARQUIVO_LOG)
			EndIf
		
		Next nFor

	EndIf
	
	LimpaArray(aProSemCla)
	TPRI->(dbCloseArea())

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TmpExcDesp

Funcao criada para limpar fisicamente os registros da tabela temporaria B3Q

@param aRecnos		Matriz de recnos que sera excluidos

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function TmpExcDesp(aRecnos)
	Local cQryDel		:= ""
	Local cRecnos		:= ""
	Local nFor			:= 0
	Default aRecnos	:= {}

	If Len(aRecnos) > 0
	
		For nFor := 1 TO Len(aRecnos)
		
			cRecnos += AllTrim(Str(aRecnos[nFor])) + ","
		
		Next nFor
	
		cRecnos := Left(cRecnos,Len(cRecnos)-1)//Retiro a ultima virgula
		cQryDel := "DELETE FROM " + RetSqlName("B3Q") + " WHERE R_E_C_N_O_ IN (" + cRecnos + ")"
	//Conout("[" + Time() + "] Inicio TmpExcDesp DELETE")
		TcSQLExec(cQryDel)
	//Conout("[" + Time() + "] Termino TmpExcDesp DELETE")
	//Conout("[" + Time() + "] Inicio TmpExcDesp COMMIT")
		TcSQLExec("COMMIT")
	//Conout("[" + Time() + "] Termino TmpExcDesp COMMIT")
	//PlsLogFil(cqrydel,'plscardesp-del.log')
	//PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] TmpExcDesp: " + cQryDel,ARQUIVO_LOG)
	Else
		cQryDel := "DELETE FROM " + RetSqlName("B3Q")
		TcSQLExec(cQryDel)
		TcSQLExec("COMMIT")
		FErase('PLSSIPTOT.SMF')
		FErase('B3QTOB3L1.SMF')
		FErase('B3QTOB3L2.SMF')
		FErase('B3QTOB3L3.SMF')
		FErase('B3QTOB3L4.SMF')
		FErase('B3QTOB3L5.SMF')
	EndIf

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} CalculaIdade

Funcao criada para calcular a idade do beneficiario com base na data de nascimento na tabela B3K

@param cAlias	Area de trabalho corrente

@return nIdade	Idade calculada para o beneficiario

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function CalculaIdade(cAlias)
	Local nIdade := 0

	B3K->(dbSetOrder(1))
	If B3K->(msSeek(xFilial("B3K")+(cAlias)->B3Q_CODOPE+(cAlias)->B3Q_MATRIC))
		nIdade := Calc_Idade(STOD((cAlias)->B3Q_DATEVE),B3K->B3K_DATNAS)
	EndIf

	B3K->(dbCloseArea())

Return nIdade

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} CarregaB3L

Funcao criada para carregar as despesas que foram desmarcadas pela exclusao do lote de pagamento

@param cAlias		Area de trabalho corrente
@param aLotePagto	Matriz com informacoes do lote de pagamento no PLS

@return lRetorno	Retorna .T. se carregou despesas senao retorna .F.

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function CarregaB3L(cAlias,aLotePagto)
	Local cSql			:= ""
	Local lRetorno		:= .F.
	Default cAlias		:= ""
	Default aLotePagto	:= {}

	If Len(aLotePagto) >= 4

		Sleep(300000)//Aguardo 5 minutos
	
		cSql := "SELECT BD7.R_E_C_N_O_ RECNOBD7, B3L.R_E_C_N_O_ RECNOB3L, BD6_QTDPRO, B3L_QTDEVE, BD7_VLRPAG, B3L_VLREVE ,BD7_CODPRO, BD7_NUMLOT, B3L_CLAAMB, B3L_CLAINT, B3L_DATINT "
		cSql += "FROM " + RetSqlName("BD7") + " BD7, " + RetSqlName("BD6") + " BD6, " + RetSqlName("BA0") + " BA0, " + RetSqlName("B3L") + " B3L "
		cSql += "WHERE BD7_FILIAL = '" + xFilial("BD7") + "' AND BD6_FILIAL = '" + xFilial("BD6") + "' AND BA0_FILIAL = '" + xFilial("BA0") + "' AND B3L_FILIAL = '" + xFilial("B3L") + "' "
		cSql += "AND BD7_CODOPE = BD6_CODOPE AND BD7_CODLDP = BD6_CODLDP AND BD7_CODPEG = BD6_CODPEG AND BD7_NUMERO = BD6_NUMERO AND BD7_SEQUEN = BD6_SEQUEN "
		cSql += "AND BD7_CODOPE = BA0_CODIDE + BA0_CODINT "
		cSql += "AND BD7_CODOPE||BD7_CODLDP||BD7_CODPEG||BD7_NUMERO||BD7_ORIMOV = B3L_EVEDES AND BD6_OPEUSR||BD6_CODEMP||BD6_MATRIC||BD6_TIPREG||BD6_DIGITO = B3L_MATRIC AND BD7_CODPAD = B3L_CDTPTB AND BD7_CODPRO = B3L_CODEVE "
		cSql += "AND BD7_RECSIP = 'EXCLUI' "
		cSql += "AND BD7.D_E_L_E_T_ = ' '  AND BD6.D_E_L_E_T_ = ' '  AND BA0.D_E_L_E_T_ = ' '  AND B3L.D_E_L_E_T_ = ' '  "
		cSql += "ORDER BY B3L.R_E_C_N_O_ "
		cSql := ChangeQuery(cSql)
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cAlias,.F.,.T.)

		If (cAlias)->(Eof())
			lRetorno := .F.
		Else
			lRetorno := .T.
		EndIf
	
	EndIf

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ExcDesp

Funcao criada para tratar a exclusao de lote de pagamento que atualiza a tabela de despesas B3L

@param cAlias	Area de trabalho corrente

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ExcDesp(cAlias)
	Local nRecnoB3L	 := 0//(cAlias)->RECNOB3L

	While (cAlias)->(!Eof())

		If (cAlias)->RECNOB3L <> nRecnoB3L

			B3L->(dbGoTo(nRecnoB3L))
			ExcluiB3L(nRecnoB3L)
		
		EndIf
	
		nRecnoB3L := (cAlias)->RECNOB3L
		(cAlias)->(dbSkip())
	
	EndDo

	B3L->(dbGoTo(nRecnoB3L))
	ExcluiB3L(nRecnoB3L)

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ExcluiB3L

Funcao criada para excluir fisicamente um registro na tabela de despesas B3L da Central de Obrigacoes

@param nRecnoB3L	numero do recno a ser excluido

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ExcluiB3L(nRecnoB3L)

	If TcSQLExec("DELETE FROM " + RetSqlName("B3L") + " WHERE R_E_C_N_O_ = " + AllTrim(Str(nRecnoB3L))) < 0
		PlsLogFil("ExcluiB3L "+TCSQLError(),ARQUIVO_LOG)
	EndIf
	If TcSQLExec("COMMIT") < 0
		PlsLogFil("ExcluiB3L commit "+TCSQLError(),ARQUIVO_LOG)
	EndIf

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlCenCarCob

Funcao que encapsula o carregamento de coberturas

@description
Sera utilizado aqui e nas funcoese do PLS que alteram o cadastro de beneficiarios

@param cAlias		Area de trabalho corrente
@param cMatUsu		Matricula do beneficiario na operadora
@param cContrato	Chave completa do contrato para beneficiarios nao PF
@param cProduto		Chave completa do produto
@param cDatCarBen	Data de carencia encontrada para o beneficiario
@param nIncluidos	Quantidade de registros incluidos
@param lAtenOdon	Indicase se o produto atende .T. oun nao .F. odonto
@param aNatSaude	Matriz de natureza de saude carregadas da tabela BF0
@param lPodeBR8		Indica se o produto permite considerar cobertura na tabela padrao
@param cCodIntBen	Codigo da operadora do beneficiario - BA1_CODINT
@param cDataRef		Data de referencia do processamento do trimestre
@param cRegANS		Numero de registro da operadora na ANS
@param cCodObri		Codigo da obrigacao encontrada
@param cAnoComp		Ano da competencia
@param cCodComp		Codigo da competencia
@param lImport		Indica se e .T. ou nao .F. importacao de uma carga inicial
@param cSexo		Sexo do beneficiario
@param dDatNas		Data de nascimento do beneficiario
@param cCodSeg		Codigo da segmentacao do produto
@param cForCon		Forma de contratacao do produto
@param dDataBlo		Data de bloqueio do beneficiario

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PlCenCarCob(cAlias,cMatUsu,cContrato,cProduto,cDatCarBen,nIncluidos,lAtenOdon,aNatSaude,lPodeBR8,cCodIntBen,;
		cDataRef,cRegANS,cCodObri,cAnoComp,cCodComp,lImport,cSexo,dDatNas,cCodSeg,cForCon,dDataBlo)

	Local cClaSIP		:= ""
	Local cDatCar		:= ""
	Local cUnCar		:= ""
	Local cClaCar 	:= ""
	Local nCarenc		:= 0
	Local nPosCar		:= 0
	Local nFor			:= 0
	Local lTemCob		:= .F.
	Local lIdade		:= .F.
	Local lSexo			:= .F.
	Local dDtIniTri	:= STOD(DataTrimestre(cDataRef,"1"))
	Local dDtFinTri	:= STOD(DataTrimestre(cDataRef,"2"))
	Local cArqLog		:= ""
	Local aSomaTotal	:= {}
	Local aDadCob		:= {}
	Default lAtenOdon	:= .F.
	Default lPodeBR8	:= .F.
	Default aNatSaude	:= {}
	Default cRegANS		:= '000000'
	Default cCodObri	:= ""
	Default cAnoComp	:= ""
	Default cCodComp	:= ""
	Default lImport		:= .T.
	Default dDataBlo	:= StoD("")

	cDatCar	:= cDatCarBen
	cArqLog	:= "expostos.log"
	nIdade	:= Calc_Idade(dDataBase,dDatNas)

	If Len(aNatSaude) == 0
		aNatSaude := PegaNatSaude()//carrego as naturezas de saude no formato {Codigo,0, / / ,Idade Ini,Idade Fin,Sexo,Nivel}
	EndIf

//Vou criar a area de trabalho TRBCAR com as carencias do beneficiario se houver
	If CarregaCarencia(cAlias,cMatUsu,cContrato,cProduto)
	
		While !TRBCAR->(Eof())
		
			cClaSIP		:= Iif(TRBCAR->BR8_REGATD <> '2', TRBCAR->BR8_CLASIP, TRBCAR->BR8_CLASP2)
			nPosCar		:= aScan(aNatSaude,{|x| x[1] == cClaSIP})
		
			If (Left(cClaSIP,1) == "I" .And. !lAtenOdon) .Or. nPosCar <= 0//Devo despresar itens I que o produto nao atende odonto ou se nao encontrou a classificacao no aNatSaude
				TRBCAR->(dbSkip())
				Loop
			EndIf
		
		//Caso a classificacao seja subgrupo, deve-se verificar se o item sera mais adequado por tratar-se de idade e sexo...
			If nPosCar > 0
				If aNatSaude[nPosCar,NAT_NIVEL] == '2'//Nivel - 1=Grupo;2=Subgrupo;3=Item
				
					aNatSaIte	:= PegaNatSaude(cClaSIP)
					nPosIte		:= aScan(aNatSaIte,{|x| x[1] == cClaSIP})
				
					If nPosIte > 0
					
						lIdade	:= (aNatSaude[nPosIte,NAT_IDADE]+aNatSaude[nPosIte,NAT_IDADE2] == 0) .Or. (nIdade >= aNatSaude[nPosIte,NAT_IDADE] .And. nIdade <= aNatSaude[nPosIte,NAT_IDADE2])
						lSexo	:= Empty(cSexo) .Or. (cSexo == aNatSaIte[nPosIte,6])
					
						If lIdade .And. lSexo//Atualizao cClaSIP e nPosCar se achei um item que trata sexo e idade
							cClaSIP	:= aNatSaIte[nPosIte,NAT_CODIGO]
							nPosCar	:= nPosIte
						EndIf
					
					Else
					
						lIdade	:= (aNatSaude[nPosCar,NAT_IDADE]+aNatSaude[nPosCar,NAT_IDADE2] == 0) .Or. (nIdade >= aNatSaude[nPosCar,NAT_IDADE] .And. nIdade <= aNatSaude[nPosCar,NAT_IDADE2])
						lSexo	:= Empty(aNatSaude[nPosCar,NAT_SEXO]) .Or. (cSexo == aNatSaude[nPosCar,NAT_SEXO])
					
						If !lIdade .Or. !lSexo
							nPosCar := 0
						EndIf
					
					EndIf
				
				Else
				
					lIdade	:= (aNatSaude[nPosCar,NAT_IDADE]+aNatSaude[nPosCar,NAT_IDADE2] == 0) .Or. (nIdade >= aNatSaude[nPosCar,NAT_IDADE] .And. nIdade <= aNatSaude[nPosCar,NAT_IDADE2])
					lSexo	:= Empty(aNatSaude[nPosCar,NAT_SEXO]) .Or. (cSexo == aNatSaude[nPosCar,NAT_SEXO])
				
					If !lIdade .Or. !lSexo
						nPosCar := 0
					EndIf
				
				EndIf
			EndIf
		
			If nPosCar == 0
				lTemCob		:= .F.
				cDatCar	:= cDatCarBen
				nCarenc		:= 0
				cUnCar		:= ""
				cClaCar		:= ""
			Else
			
				Do Case
				//Se encontrar parametrizacao para o procedimento, tem cobertura e ve a carencia...
				Case TRBCAR->BFG_BENUTL == "1"
					If !Empty(TRBCAR->BFG_UNCAR) .Or. !Empty(TRBCAR->BFG_DATCAR)
						nCarenc := TRBCAR->BFG_CARENC
						cUnCar  := TRBCAR->BFG_UNCAR
						cClaCar := TRBCAR->BFG_CLACAR
						cDatCar := TRBCAR->BFG_DATCAR
						//PlsLogFil("Data;" + DTOS(Date()) + ";Hora;" + Time() + ";Tab;" + "BFG",cArqLog)
					Else
						nCarenc := 0
						cUnCar  := "2"
						cClaCar := ""
						//PlsLogFil("Data;" + DTOS(Date()) + ";Hora;" + Time() + ";Tab;" + "NBFG",cArqLog)
					EndIf
					lTemCob	:= .T.
					//Se encontrar o grupo de cobertura na familia, tem cobertura.
				Case TRBCAR->BFD_BENUTL == "1"
					If !Empty(TRBCAR->BFD_UNCAR) .Or. !Empty(TRBCAR->BFD_CLACAR)
						nCarenc := TRBCAR->BFD_CARENC
						cUnCar  := TRBCAR->BFD_UNCAR
						cClaCar := TRBCAR->BFD_CLACAR
						//PlsLogFil("Data;" + DTOS(Date()) + ";Hora;" + Time() + ";Tab;" + "BFD",cArqLog)
					Else
						nCarenc := 0
						cUnCar  := "2"
						cClaCar := ""
						//PlsLogFil("Data;" + DTOS(Date()) + ";Hora;" + Time() + ";Tab;" + "NBFD",cArqLog)
					EndIf
					lTemCob	:= .T.
					//Se encontrar o grupo de cobertura na familia, tem cobertura.
				Case !Empty(TRBCAR->BFC_CODGRU)
					lTemCob := .T.
					//PlsLogFil("Data;" + DTOS(Date()) + ";Hora;" + Time() + ";Tab;" + "BFC",cArqLog)
					//Se encontrar o procedimentos no contrato/sub, tem cobertura...
				Case TRBCAR->BT8_BENUTL == "1"
					If !Empty(TRBCAR->BT8_UNCAR) .Or. !Empty(TRBCAR->BT8_CLACAR)
						nCarenc := TRBCAR->BT8_CARENC
						cUnCar  := TRBCAR->BT8_UNCAR
						cClaCar := TRBCAR->BT8_CLACAR
						//PlsLogFil("Data;" + DTOS(Date()) + ";Hora;" + Time() + ";Tab;" + "BT8",cArqLog)
					Else
						nCarenc := 0
						cUnCar  := "2"
						cClaCar := ""
						//PlsLogFil("Data;" + DTOS(Date()) + ";Hora;" + Time() + ";Tab;" + "NBT8",cArqLog)
					EndIf
					lTemCob	:= .T.
					//Se encontrar o grupo de cobertura no contrato/sub, tem cobertura...
				Case !Empty(TRBCAR->BT7_UNCAR)
					nCarenc := TRBCAR->BT7_CARENC
					cUnCar  := TRBCAR->BT7_UNCAR
					lTemCob	:= .T.
					//PlsLogFil("Data;" + DTOS(Date()) + ";Hora;" + Time() + ";Tab;" + "BT7",cArqLog)
					//Se encontrar parametrizacao diretamente no produto do usuario, tem cobertura e ve a carencia...
				Case TRBCAR->BB2_BENUTL == "1"
					
					If !Empty(TRBCAR->BB2_UNCAR) .Or. !Empty(TRBCAR->BB2_CLACAR)
						nCarenc := TRBCAR->BB2_CARENC
						cUnCar  := TRBCAR->BB2_UNCAR
						cClaCar := TRBCAR->BB2_CLACAR
						//PlsLogFil("Data;" + DTOS(Date()) + ";Hora;" + Time() + ";Tab;" + "BB2",cArqLog)
					Else
						nCarenc := 0
						cUnCar  := "2"
						cClaCar := ""
						//PlsLogFil("Data;" + DTOS(Date()) + ";Hora;" + Time() + ";Tab;" + "NBB2",cArqLog)
					EndIf
					lTemCob	:= .T.
					
					//Se encontrar o grupo de cobertura no produto, tem cobertura.
				Case TRBCAR->BG8_BENUTL == "1"
					If !Empty(TRBCAR->BG8_UNCAR) .Or. !Empty(TRBCAR->BG8_CLACAR)//TODO aqui talvez seja And pois esta vindo UNCAR vazio
						nCarenc := TRBCAR->BG8_CARENC
						cUnCar  := TRBCAR->BG8_UNCAR
						cClaCar := TRBCAR->BG8_CLACAR
						//PlsLogFil("Data;" + DTOS(Date()) + ";Hora;" + Time() + ";Tab;" + "BG8",cArqLog)
					Else
						//If !Empty(TRBCAR->BRV_CODGRU)
						nCarenc := 0
						cUnCar  := "2"
						cClaCar := ""
						//PlsLogFil("Data;" + DTOS(Date()) + ";Hora;" + Time() + ";Tab;" + "NBG8",cArqLog)
						//Else
						//nCarenc := 0
						//cUnCar  := "2"
						//cClaCar := ""
						//EndIf
					EndIf
					lTemCob	:= .T.
					
					//Se encontrar o grupo de cobertura no produto, tem cobertura.
				Case (!Empty(TRBCAR->BR8_UNCAR) .Or. !Empty(TRBCAR->BR8_CLACAR)) .And. lPodeBR8
					nCarenc := TRBCAR->BR8_CARENC
					cUnCar  := TRBCAR->BR8_UNCAR
					cClaCar := TRBCAR->BR8_CLACAR
					//PlsLogFil("Data;" + DTOS(Date()) + ";Hora;" + Time() + ";Tab;" + "BR8",cArqLog)
					lTemCob	:= .T.
					
				EndCase
			
			//Caso tenha cobertura, calcular os dias em carencia...
				If lTemCob
				
				//Se encontrar o grupo de cobertura no usuario, tem cobertura.
					If !Empty(TRBCAR->BFE_CODGRU) .And. !Empty(TRBCAR->BFE_DATCAR)
						cDatCar := TRBCAR->BFE_DATCAR
					Endif
					If Empty(cUnCar) .Or. (! Empty(cClaCar) .And. lPodeBR8)
					//classe de carencia dentro do protudo
						If BAN->(msSeek(xFilial("BAN")+cCodIntBen+cProduto+cClaCar))
							nCarenc := BAN->BAN_QTDCAR
							cUnCar := BAN->BAN_UNCAR
						Else//classe de carencia
							If BDL->(msSeek(xFilial("BDL")+cCodIntBen+cClaCar))
								nCarenc := BDL->BDL_CARENC
								cUnCar := BDL->BDL_UNCAR
							Else
								nCarenc := 0
								cUnCar := "2"
							EndIf
						EndIf
					EndIf
				
					If cUnCar $ "2,3,4" // Dias,Meses,Anos
						nDiasAux := PLSCarDias(nCarenc,cUnCar) // Calcula em dias
					Else
						nDiasAux := 1
					EndIf
				
					If Empty(aNatSaude[nPosCar,NAT_DATCAR])
						aNatSaude[nPosCar,NAT_DIAS] := nDiasAux
						aNatSaude[nPosCar,NAT_DATCAR] := cDatCar
					Else
						If STOD(cDatCar)+nDiasAux > STOD(aNatSaude[nPosCar,NAT_DATCAR])+aNatSaude[nPosCar,NAT_DIAS]
							aNatSaude[nPosCar,NAT_DIAS] := nDiasAux
							aNatSaude[nPosCar,NAT_DATCAR] := cDatCar
						EndIf
					EndIf
				
				EndIf//If lTemCob
			
			EndIf
		
			TRBCAR->(dbSkip())
		
		EndDo//!TRBCAR->(Eof())
	
		For nFor := 1 To Len(aNatSaude)
		
			nDiasCob	:= 0//Quantidade de dias que usuario esta coberto
			if dDataBlo >= dDtIniTri .AND. dDataBlo < dDtFinTri
				dDtFinTri := dDataBlo
			Else
				dDtFinTri := dDtFinTri
			EndIf
			nDiasPer	:= dDtFinTri - dDtIniTri + 1 //Quantidade de dias do periodo / trimestre
			If !Empty(aNatSaude[nFor,NAT_DATCAR]) //Data de carencia
				If aNatSaude[nFor,NAT_DATCAR] <= cDataRef //A data e inferior a data de referencia
					nDiasCob := dDtFinTri-(STOD(aNatSaude[nFor,NAT_DATCAR])+aNatSaude[nFor,NAT_DIAS])//Data final do trimestre - data de carencia mais quantidade de dias
				Else
					nDiasCob := nDiasPer//Como a data de carencia e posterior a data de referencia o beneficiario esta coberto durante todo o periodo
				EndIf
				If nDiasCob > nDiasPer
					nDiasCob := (dDtFinTri-dDtIniTri) + 1
				EndIf
				nDiasCob := Iif(nDiasCob > 0,nDiasCob, 0)
				SomaExpTot(@aSomaTotal,aNatSaude[nFor,NAT_CODIGO],nDiasCob,cForCon,cCodSeg,cMatUsu)
			EndIf
		
		Next nFor
	
	EndIf//If CarregaCarencia()

	TRBCAR->(dbCloseArea())

	dbSelectArea("B3O")
	aEstruB3O := dbStruct()

	For nFor := 1 To Len(aSomaTotal)
	
		cItem		:= aSomaTotal[nFor,1]
		nQtdBen	:= aSomaTotal[nFor,2]//Int(aSomaTotal[nFor,2]/nDiasPer)
		cForCon	:= aSomaTotal[nFor,3]
		cCodSeg	:= aSomaTotal[nFor,4]
		cMatric	:= aSomaTotal[nFor,5]
	
		If lImport
			If !ExisteDespesa(cRegANS,cCodObri,cAnoComp,cCodComp,"",cMatric,"TRBEXP",cItem,{})
				If !PLSNioInCo(cRegANS,cMatric,cItem,nQtdBen,cCodObri,cCodComp,SubStr(cTriRec,1,4),MODEL_OPERATION_INSERT)
					PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] PLSIPEXP(" + AllTrim(Str(nThread)) + "): nao foi possivel incluir carencia para: " + cMatric,ARQUIVO_LOG)
				Else
					nIncluidos++
				EndIf
				DelClassInf()
			EndIf
		Else
			aAdd(aDadCob,{cRegANS,cMatric,cItem,nQtdBen})
		EndIf
	
	Next nFor

	LimpaArray(@aSomaTotal)

Return aDadCob
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TrataPacote

Funcao criada para abrir os pacotes e chamar as funcoes de classificacao

@param cAliPct		Alias de trabalho corrente
@param cRegANS		Numero de registro da operadora na ANS
@param cChaveGuia	Chave da guia
@param cTipData	1-Digitacao,2-Pagamento,3-Procedimento
@param nQtdRegPro	Quantidade de registros processados a ser atualizado
@param cCodObri	Chave da obrigacao
@param cAnoComp	Ano do compromisso
@param cCodComp 	Chave do compromisso

@return VarRetorno Descriacao do retorno

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function TrataPacote(cAliPct,cRegANS,cChaveGuia,cTipData,nQtdRegPro,cCodObri,cAnoComp,cCodComp)
	Local aClasEven		:= {} //Matriz com dados da classificacao do evento
	Local nQtdPacote	:= 0
	Default cAliPct		:= "TRBDES"
	Default cRegANS		:= ""
	Default cChaveGuia	:= ""
	Default cTipData	:= ""
	Default nQtdRegPro	:= 0
	Default cCodObri	:= ""
	Default cAnoComp	:= ""
	Default cCodComp	:= ""

	If CarregaPacote(cAliPct,cRegANS,cChaveGuia,cTipData)
	
		While !TRBPCT->(Eof())
		
			If (cAliPct)->BD7_TIPGUI $ '05,06' .OR. !Empty((cAliPct)->BD5_GUIINT) //guias de resumo de internacao e de honorario individual
			
				aClasEven := ClassInternacao("TRBPCT",cChaveGuia,cTipData,.T.)
			
			ElseIf (cAliPct)->BD7_TIPGUI $ '01,02' //guias de consulta e sadt
			
				aClasEven := ClassSADT("TRBPCT",cChaveGuia,cTipData,.T.)
			
			EndIf
		
			If TmpIncDesp(cRegANS,cCodObri,cAnoComp,cCodComp,aClasEven)
			
				nQtdPacote++
			
			EndIf
		
			TRBPCT->(dbSkip())
		
		EndDo
	
	EndIf

	TRBPCT->(dbCloseArea())

Return nQtdPacote
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} CarregaPacote

Funcao criada para carregar os dados do pacote aberto

@param cAlias		Area de trabalho corrente
@param cRegANS		Numero de registro da operadora na ANS

@return lRetorno	Retorna .T. se encontrou dados senao retorna .F.

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function CarregaPacote(cAlias,cRegANS)
	Local lRetorno 	:= .F.
	Local cSelect	:= ""
	Local cLisReps	:= GetNewPar("MV_PLSGEIN ","0050")
	Default cAlias	:= "TRBDES"

	cSelect += "SELECT BD7_NUMLOT, BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_ORIMOV,BLE_VALFIX, BD7_VLRPAG, BD7_CODRDA, BLE_CPADOC, BD7_CODPAD,BLE_CODOPC, BD7_CODPRO, BD7_DATPRO, BD7_SEQUEN, "
	cSelect += "BD7_BLOPAG, BD7_MOTBLO, BD7_TIPGUI, BD7_LIBERA, BD7_CODESP, BD7_FASE, BD7_SITUAC, BD7_RECSIP, BD7_DTPAGT, BD7.R_E_C_N_O_ RECNOBD7, BD6_DTDIGI, BD6_CID, BD6_QTDPRO, "
	cSelect += "BD6_CODOPE, BD6_PROREL, BD6_CODEMP, BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DIGITO, BD6_CODESP, BR8_CLASP2, BR8_CLASIP, "
	cSelect += "BR8_TPPROC, BR8_TPCONS, BA0_SUSEP, BA0_CODIDE, BA0_CODINT, BA1_ESTADO, BA1_CODPLA, BA1_VERSAO, BA1_CODINT, BA1_CODEMP, BA1_MATRIC, BA1_TIPREG, BA1_DIGITO, BA1_DATNAS, BA3_CODPLA, BA3_VERSAO "
	cSelect += "FROM " + RetSqlName("BD7") + " BD7, " + RetSqlName("BD6") + " BD6, " + RetSqlName("BA1") + " BA1, " + RetSqlName("BA3") + " BA3, " + RetSqlName("BR8") + " BR8, " + RetSqlName("BA0") + " BA0, " + RetSqlName("BLE") + " BLE "
	cSelect += "WHERE BD7_FILIAL = '" + xFilial("BD7") + "' AND BD6_FILIAL = '" + xFilial("BD6") + "' AND BA1_FILIAL = '" + xFilial("BA1") + "' AND BA3_FILIAL = '" + xFilial("BA3") + "' AND BA0_FILIAL = '" + xFilial("BA0") + "' AND BR8_FILIAL = '" + xFilial("BR8") + "' AND BLE_FILIAL = '" + xFilial("BLE") + "'"
	cSelect += "AND BD7_CODOPE = BD6_CODOPE AND BD7_CODLDP = BD6_CODLDP AND BD7_CODPEG = BD6_CODPEG AND BD7_NUMERO = BD6_NUMERO AND BD7_SEQUEN = BD6_SEQUEN "
	cSelect += "AND BD6_OPEUSR = BA1_CODINT AND BD6_CODEMP = BA1_CODEMP AND BD6_MATRIC = BA1_MATRIC AND BD6_TIPREG = BA1_TIPREG AND BD6_DIGITO = BA1_DIGITO "
	cSelect += "AND BA1_CODINT = BA3_CODINT AND BA1_CODEMP = BA3_CODEMP AND BA1_MATRIC = BA3_MATRIC "
	cSelect += "AND BD6_CODPAD = BR8_CODPAD AND BD6_CODPRO = BR8_CODPSA AND BR8_CODPAD = BLE_CPADOC AND BR8_CODPSA = BLE_CODPRO "
	cSelect += "AND BD7_CODOPE = BA0_CODIDE||BA0_CODINT "
	cSelect += "AND BD7_LIBERA <>'1' AND BD7_FASE = '" + GetNewPar("MV_PLFSSIP","4") + "' AND BD7_SITUAC = '" + GetNewPar("MV_PLSTSIP","1") + "' AND BD7_CODEMP NOT IN ('" + StrTran(cLisReps,",","','") + "') "
	
	If !MV_STATISS
		cSql += "AND BD6_CONMUS <> '0' "
	EndIf
	
	cSelect += "AND BA1_INFANS = '1' AND BA0_SUSEP = '" + cRegANS + "' AND BD7_CODPEG = '" + (cAlias)->BD7_CODPEG + "' AND BD7_NUMERO = '" + (cAlias)->BD7_NUMERO + "' "
	cSelect += "AND BD7.D_E_L_E_T_ = ' '  AND BD6.D_E_L_E_T_ = ' '  AND BA1.D_E_L_E_T_ = ' '  AND BA3.D_E_L_E_T_ = ' '  AND BA0.D_E_L_E_T_ = ' '   AND BR8.D_E_L_E_T_ = ' '  AND BLE.D_E_L_E_T_ = ' '  "

	cSelect := ChangeQuery(cSelect)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSelect),"TRBPCT",.F.,.T.)

	If TRBPCT->(Eof())
		lRetorno := .F.
	Else
		lRetorno := .T.
	EndIf

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MesPorThread

Funcao criada para atualizar os parametros de data inicial e final da quinzena a ser utilizado na query

@param pDataIni	Data inicial a ser atualizada
@param pDataFin	Data final a ser atualizada
@param pDataRef	Data de referencia a ser utilizada para encontrar as datas anteriores
@param pThread	Thread que esta sendo executada

@author timoteo.bega
@since 07/06/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function AtualizaDatas(pDataIni,pDataFin,pDataRef,pThread)
	Default pDataIni	:= DTOS(dDataBase)
	Default pDataFin	:= DTOS(dDataBase)
	Default pDataRef	:= DTOS(dDataBase)
	Default pThread		:= 1

	If pThread == 0

		If SubStr(pDataRef,5,2) $ "01,04,07,10"
			pThread := 1
		ElseIf SubStr(pDataRef,5,2) $ "02,05,08,11"
			pThread := 2
		Else
			pThread := 3
		EndIf

	EndIf

	If SubStr(pDataRef,5,2) $ "01,02,03"
		If pThread == 1
			pDataIni := SubStr(pDataRef,1,4) + "0101"
			pDataFin := SubStr(pDataRef,1,4) + "0131"
		ElseIf pThread == 2
			pDataIni := SubStr(pDataRef,1,4) + "0201"
			If Val(SubStr(pDataRef,1,4)) % 4 == 0//29
				pDataFin := SubStr(pDataRef,1,4) + "0229"
			Else
				pDataFin := SubStr(pDataRef,1,4) + "0228"
			EndIf
		ElseIf pThread == 3
			pDataIni := SubStr(pDataRef,1,4) + "0301"
			pDataFin := SubStr(pDataRef,1,4) + "0331"
		EndIf
	ElseIf SubStr(pDataRef,5,2) $ "04,05,06"
		If pThread == 1
			pDataIni := SubStr(pDataRef,1,4) + "0401"
			pDataFin := SubStr(pDataRef,1,4) + "0430"
		ElseIf pThread == 2
			pDataIni := SubStr(pDataRef,1,4) + "0501"
			pDataFin := SubStr(pDataRef,1,4) + "0531"
		ElseIf pThread == 3
			pDataIni := SubStr(pDataRef,1,4) + "0601"
			pDataFin := SubStr(pDataRef,1,4) + "0630"
		EndIf
	ElseIf SubStr(pDataRef,5,2) $ "07,08,09"
		If pThread == 1
			pDataIni := SubStr(pDataRef,1,4) + "0701"
			pDataFin := SubStr(pDataRef,1,4) + "0731"
		ElseIf pThread == 2
			pDataIni := SubStr(pDataRef,1,4) + "0801"
			pDataFin := SubStr(pDataRef,1,4) + "0831"
		ElseIf pThread == 3
			pDataIni := SubStr(pDataRef,1,4) + "0901"
			pDataFin := SubStr(pDataRef,1,4) + "0930"
		EndIf
	ElseIf SubStr(pDataRef,5,2) $ "10,11,12"
		If pThread == 1
			pDataIni := SubStr(pDataRef,1,4) + "1001"
			pDataFin := SubStr(pDataRef,1,4) + "1031"
		ElseIf pThread == 2
			pDataIni := SubStr(pDataRef,1,4) + "1101"
			pDataFin := SubStr(pDataRef,1,4) + "1130"
		ElseIf pThread == 3
			pDataIni := SubStr(pDataRef,1,4) + "1201"
			pDataFin := SubStr(pDataRef,1,4) + "1231"
		EndIf
	EndIf

Return

Static Function Inicializa()

//Inicio - Tabelas utilizadas durante o processamento
	dbSelectArea("BG9")
	BG9->(dbSetOrder(1))
	dbSelectArea("BG3")
	BG3->(dbSetOrder(1))
	dbSelectArea("BG1")
	BG1->(dbSetOrder(1))
	dbSelectArea("BQU")
	BQU->(dbSetOrder(1))
	dbSelectArea("BI3")
	BI3->(dbSetOrder(1))
	dbSelectArea("BI6")
	BI6->(dbSetOrder(1))
	dbSelectArea("BII")
	BII->(dbSetOrder(1))
	dbSelectArea("BE4")
	BE4->(dbSetOrder(1))//1 - BE4_FILIAL + BE4_CODOPE + BE4_CODLDP + BE4_CODPEG + BE4_NUMERO + BE4_SITUAC + BE4_FASE
	dbSelectArea("BD5")
	BD5->(dbSetOrder(1))
	dbSelectArea("BR8")
	BR8->(dbSetorder(3))
	dbSelectArea("BAQ")
	BAQ->(dbSetOrder(1))//BAQ_FILIAL + BAQ_CODINT + BAQ_CODESP
	dbSelectArea("B3K")
	B3K->(dbSetOrder(1))
	dbSelectArea("B3J")//Produtos /Planos
	B3J->(dbSetOrder(1))//B3K_FILIAL||B3K_CODOPE||B3K_MATRIC
	dbSelectArea("B3L")

Return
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

	aParam := { "P","PLSCARDESP",,aOrdem,""}

Return aParam
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PulaBenCober

Funcao criada para desprezar beneficiarios ja encontrados na tabela de coberturas

@param cAlias		Nome da area de trabalho corrente
@param cRegANS		Numero de registro da operadora na ANS

@return lRetorno	Retorna .T. se encontrou dados senao retorna .F.

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function PulaBenCober(cAlias,cRegANS)
	Local lRetorno	:= .T.
	Local cSql		:= ""
	Default cAlias	:= ""
	Default cRegANS	:= ""

	If Empty(cAlias) .Or. Empty(cRegANS)
		lRetorno := .F.
	EndIf

	If lRetorno
	
		cSql := "SELECT B3O_MATRIC FROM " + RetSqlName("B3O") + " WHERE B3O_FILIAL = '" + xFilial("B3O") + "' AND B3O_CODOPE = '" + cRegANS + "' AND B3O_MATRIC = '" + (cAlias)->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO) + "' AND D_E_L_E_T_=' '"
		cSql := ChangeQuery(cSql)
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"CORBEN",.F.,.T.)
	
		If !CORBEN->(Eof())
		
			While (cAlias)->(!Eof()) .And. AllTrim((cAlias)->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)) == AllTrim(CORBEN->B3O_MATRIC)
				(cAlias)->(dbSkip())
			EndDo
		
		EndIf
	
		CORBEN->(dbCloseArea())
	
	EndIf

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MarcaBD7

Funcao criada para marcar com '999999' ou desmarcar com vazio os registros BD7 importados para a central

@return cChaveGuia	Chave da guia: BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_ORIMOV, BD7_SEQUEN
@return cMarca			Marca a ser grava no campo BD7_RECSIP

@author timoteob.bega
@since 05/07/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function MarcaBD7(cChaveGuia,cMarca)
	Local cUpdate		:= ""
	Default cChaveGuia	:= ""
	Default cMarca		:= ""

	If !Empty(cChaveGuia)
	
		cUpdate := "UPDATE " + RetSqlName("BD7") + " SET BD7_RECSIP = '" + cMarca + "' WHERE BD7_FILIAL = '" + xFilial("BD7") + "' "
		cUpdate += "AND BD7_CODOPE = '" + SubStr(cChaveGuia,1,4) + "' "
		cUpdate += "AND BD7_CODLDP = '" + SubStr(cChaveGuia,5,4) + "' "
		cUpdate += "AND BD7_CODPEG = '" + SubStr(cChaveGuia,9,8) + "' "
		cUpdate += "AND BD7_NUMERO = '" + SubStr(cChaveGuia,17,8) + "' "
		cUpdate += "AND BD7_ORIMOV = '" + SubStr(cChaveGuia,25,1) + "' "
		cUpdate += "AND BD7_SITUAC = '1'"
		cUpdate += "AND BD7_LIBERA <>'1' AND BD7_FASE = '" + GetNewPar("MV_PLFSSIP","4") + "' AND BD7_SITUAC = '" + GetNewPar("MV_PLSTSIP","1") + "' "
		cUpdate += "AND D_E_L_E_T_ = ' '"
		TcSQLExec(cUpdate)
		TcSQLExec("COMMIT")
	
	EndIf

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MaiorItemGuia

Funcao criada para retornar o maior item da guia, se tem A,B e C vai retornar C

@return cAlias		Alias corrente do PLSIPFIM

@author timoteob.bega
@since 05/07/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function MaiorItemGuia(cAlias)
	Local aIteCla	:= {"",""}
	Local cSql		:= ""
	Default cAlias	:= "TRBFIM"

	cSql := "SELECT MAX(B3L_CLAAMB) B3L_CLAAMB, MAX(B3L_CLAINT) B3L_CLAINT FROM " + RetSqlName("B3L") + " "
	If BANCO == "MSSQL7"
		cSql += "WITH (NOLOCK) "
	EndIf
	cSql += "WHERE B3L_FILIAL = '" + xFilial("B3L") + "' "
	cSql += " AND B3L_CODOPE = '" + (cAlias)->B3Q_CODOPE + "' AND B3L_CODOBR = '" + (cAlias)->B3Q_CODOBR + "' AND B3L_ANOCMP = '" + (cAlias)->B3Q_ANOCMP + "' AND B3L_CDCOMP = '" + (cAlias)->B3Q_CDCOMP + "' AND B3L_EVEDES = '" + (cAlias)->B3Q_EVEDES + "' "
	cSql += " AND B3L_MATRIC = '" + (cAlias)->B3Q_MATRIC + "' AND D_E_L_E_T_ = ' '"
	cSql := ChangeQuery(cSql)
	cSql := InsereNoLock(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBC",.F.,.T.)

	If !TRBC->(Eof())
		aIteCla := {AllTrim(TRBC->B3L_CLAAMB),AllTrim(TRBC->B3L_CLAINT)}
	EndIf

	TRBC->(dbCloseArea())

Return aIteCla

//Chamadas de funcoes para retirar os warnings de compilacao
PulaBenCober("","")
SchedDef()
Semaforo()

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ExisteTerapia

Funcao criada para retornar se existe algum procedimento de terapia na guia

@param	cChaveGuia	Chave da guia para buscar o procedimento

@return	lRetorno		Retorna .T. quando existir algum exame do item C acompanhando uma terapia

@author timoteob.bega
@since 06/07/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ExisteTerapia(cChaveGuia,cAlias)
	Local cSql		:= ""
	Local cCodOpe	:= SubStr(cChaveGuia,1,4)
	Local cCodLdp	:= SubStr(cChaveGuia,5,4)
	Local cCodPeg	:= SubStr(cChaveGuia,9,8)
	Local cNumero	:= SubStr(cChaveGuia,17,8)
	Local cOrimov	:= SubStr(cChaveGuia,25,1)
	Local cSequen	:= SubStr(cChaveGuia,26,3)
	Local lRetorno	:= .F.
	Local cAliSql	:= GetNextAlias()
	Default cAlias	:= ""

	If !Empty(cAlias) .And. SubStr((cAlias)->BR8_CLASIP,1,1) == 'D'
		lRetorno := .T.
	EndIf

	cSql := "SELECT R_E_C_N_O_ FROM " + RetSqlName("BD6") + " WHERE BD6_FILIAL = '" + xFilial("BD6") + "' "
	If !Empty(cCodOpe)
		cSql += "AND BD6_CODOPE = '" + cCodOpe + "' "
	EndIf
	If !Empty(cCodLdp)
		cSql += "AND BD6_CODLDP = '" + cCodLdp + "' "
	EndIf
	If !Empty(cCodPeg)
		cSql += "AND BD6_CODPEG = '" + cCodPeg + "' "
	EndIf
	If !Empty(cNumero)
		cSql += "AND BD6_NUMERO = '" + cNumero + "' "
	EndIf
	If !Empty(cOrimov)
		cSql += "AND BD6_ORIMOV = '" + cOrimov + "' "
	EndIf
	cSql += "AND BD6_CODPRO IN (" + TERAPIAS + ") "
	cSql += "AND BD6_FASE = '4' AND BD6_LIBERA <> '1'  AND BD6_SITUAC = '1' "
	If !MV_STATISS
		cSql += "AND BD6_CONMUS <> '0' "
	EndIf
	cSql += "AND D_E_L_E_T_ = ' '"

	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cAliSql,.F.,.T.)

	If !(cAliSql)->(Eof()) .Or. lRetorno
		lRetorno := .T.
	EndIf

	(cAliSql)->(dbCloseArea())

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ExisteExame

Funcao criada para retornar se existe algum procedimento de EXAME na guia

@param	cChaveGuia	Chave da guia para buscar o procedimento

@return	cClaExm		Classificacao de exame encontrada na guia

@author timoteob.bega
@since 19/07/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ExisteExame(cChaveGuia)
	Local cSql		:= ""
	Local cCodOpe	:= SubStr(cChaveGuia,1,4)
	Local cCodLdp	:= SubStr(cChaveGuia,5,4)
	Local cCodPeg	:= SubStr(cChaveGuia,9,8)
	Local cNumero	:= SubStr(cChaveGuia,17,8)
	Local cOrimov	:= SubStr(cChaveGuia,25,1)
	Local cSequen	:= SubStr(cChaveGuia,26,3)
	Local cClaExm := ""
	Local cAliSql	:= GetNextAlias()

	cSql := "SELECT MAX(BR8_CLASIP) BR8_CLASIP FROM " + RetSqlName("BD6") + " BD6, " + RetSqlName("BR8") + " BR8 "
	cSql += "WHERE BD6_FILIAL = '" + xFilial("BD6") + "' AND BR8_FILIAL = '" + xFilial("BR8") + "' "
	cSql += "AND BD6_CODPAD = BR8_CODPAD AND BR8_CODPSA = BD6_CODPRO "
	If !Empty(cCodOpe)
		cSql += "AND BD6_CODOPE = '" + cCodOpe + "' "
	EndIf
	If !Empty(cCodLdp)
		cSql += "AND BD6_CODLDP = '" + cCodLdp + "' "
	EndIf
	If !Empty(cCodPeg)
		cSql += "AND BD6_CODPEG = '" + cCodPeg + "' "
	EndIf
	If !Empty(cNumero)
		cSql += "AND BD6_NUMERO = '" + cNumero + "' "
	EndIf
	If !Empty(cOrimov)
		cSql += "AND BD6_ORIMOV = '" + cOrimov + "' "
	EndIf
	cSql += "AND BD6_FASE = '4' AND BD6_LIBERA <> '1'  AND BD6_SITUAC = '1' "
	If !MV_STATISS
		cSql += "AND BD6_CONMUS <> '0' "
	EndIf
	cSql += "AND BR8_CLASIP BETWEEN 'C' AND 'C999' "
	cSql += "AND BD6.D_E_L_E_T_ = ' ' AND BR8.D_E_L_E_T_ = ' '"

	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cAliSql,.F.,.T.)

	If !(cAliSql)->(Eof())
		cClaExm := (cAliSql)->BR8_CLASIP
	EndIf

	(cAliSql)->(dbCloseArea())

Return cClaExm
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} IniciaE1

Funcao inicializa a matriz de eventos e classificacoes para os itens E11 ate E15
Regras definidas baseadas na planilha da ANS de de-para SIP x TUSS de 20/06/2016

@param	aClaIteE	Matriz a ser atualizada com os procedimentos e suas respectivas classificacoes

@author timoteob.bega
@since 31/07/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function IniciaE1(aClaIteE)
	Default aClaIteE := {}

	aAdd(aClaIteE,{"E11",{}})
	aAdd(aClaIteE,{"E121",{"31002218","31002390","10101039"}})
	aAdd(aClaIteE,{"E122",{"31304010","31304052"}})
	aAdd(aClaIteE,{"E123",{"31205046","31205070"}})
	aAdd(aClaIteE,{"E124",{"30725127","30725135","30725160","30725100","30725119","30725194","30724058","30724066","30724074","30724082"}})
	aAdd(aClaIteE,{"E125",{"30724279","30726255","30717159"}})
	aAdd(aClaIteE,{"E126",{"30904021","30904161",}})
	aAdd(aClaIteE,{"E127",{"30904145","30904137","30904099","30904080","30904102","30904064","30904153","30904110","30904129"}})
	aAdd(aClaIteE,{"E131",{"31309127"}})
	aAdd(aClaIteE,{"E132",{"31309054","31309208"}})
	aAdd(aClaIteE,{"E14",{}})
	aAdd(aClaIteE,{"E15",{}})

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ClasItemE

Funcao criada para retornar a classificacoes dos itens E11 ate E15

@param	aClaIteE	Matriz com os procedimentos e suas respectivas classificacoes
@param	cItemE		Item que sera classificado
@param	cCdPrc		Codigo do procedimento
@param	cClaSIPInt	Classificacao de internacao e retorno da funcao

@return	cClaSIPInt	Classificacao de internacao e retorno da funcao

@author timoteob.bega
@since 31/07/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ClasItemE(aClaIteE,cItemE,cCdPrc,cClaSIPInt)
	Local nPosIte			:= 0
	Local nPosPrc			:= 0
	Default aClaIteE	:= {}
	Default cItemE		:= ""
	Default cCdPrc		:= ""
	Default cClaSIPInt	:= ""

	nPosIte := aScan(aClaIteE,{|x| SubStr(x[1],1,3) == SubStr(cItemE,1,3)})

	If nPosIte > 0

	//If aClaIteE[nPosIte,1] $ "E11,E14,E15"//Nao tem subitem

		//cClaSIPInt := cItemE
	
	//Else

		nPosPrc := aScan(aClaIteE[nPosIte,2],{|x| x == cCdPrc})
	
		If nPosPrc > 0
			cClaSIPInt := aClaIteE[nPosIte,1]
		//Else
			//cClaSIPInt := cItemE
		EndIf

	//EndIf

	Else

		cClaSIPInt := cItemE

	EndIf

Return cClaSIPInt
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} LimpaArray

Funcao criada para limpar array

@param	aTemp	Array a ser limpo

@author timoteob.bega
@since 09/08/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function LimpaArray(aTemp)
	Local nForArr	:= 0

	If Len(aTemp) > 0

		For nForArr := 1 TO Len(aTemp)
			aDel(aTemp,nForArr)
		Next nForArr
	
		ASize(aTemp,0)
		aTemp := {}

	EndIf

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} InsereNoLock

Funcao criada para inserir clausula na query de consulta

@param	cSql	Query a ser atualizada

@author timoteob.bega
@since 16/08/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function InsereNoLock(cSql)
	Default cSql := ""

	cSql := StrTran(cSql,"WITH"," WITH (NOLOCK) ")

Return cSql
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ClassificaEspecialidade

Funcao criada para classificar a especialidade baseada na matriz de especialidade

@param	cCodEspMed	Chave da especialidade
@param	aClasEspe	Matriz de especialidade

@author timoteob.bega
@since 16/08/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ClassificaEspecialidade(cCodEspMed,aClasEspe)
	Local nEspe				:= 0
	Local cClaSIPEsp		:= ""
	Default cCodEspMed	:= ""
	Default aClasEspe	:= {}

	nEspe := aScan(aClasEspe,{|x| x[1] == cCodEspMed})

	If nEspe == 0 .And. BAQ->(msSeek(xFilial("BAQ")+cCodEspMed)) .And. !Empty(BAQ->BAQ_ESPSP2)
		cClaSIPEsp := BAQ->BAQ_ESPSP2
		aAdd(aClasEspe,{BAQ->(BAQ_CODINT+BAQ_CODESP),BAQ->BAQ_ESPSP2})
	ElseIf  nEspe > 0
		cClaSIPEsp := aClasEspe[nEspe,2]
	Else
		cClaSIPEsp := ""
	EndIf

Return cClaSIPEsp
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} IniciaEspecialidade

Funcao criada para inserir a especialidade na matriz de especialidade para classificacao de consultas

@author timoteob.bega
@since 16/08/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function IniciaEspecialidade()
	Local aClasEspe	:= {}
	Local cSql			:= "SELECT BAQ_CODINT, BAQ_CODESP, BAQ_ESPSP2 FROM " + RetSqlName("BAQ") + " WHERE BAQ_FILIAL = '" + xFilial("BAQ") + "' AND BAQ_CODINT = '" + PlsIntPad() + "' AND BAQ_ESPSP2 <> ' ' AND D_E_L_E_T_ = ' '"

	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TBAQ",.F.,.T.)

	While !TBAQ->(Eof())

		aAdd(aClasEspe,{TBAQ->(BAQ_CODINT+BAQ_CODESP),TBAQ->BAQ_ESPSP2})
		TBAQ->(dbSkip())

	EndDo

	TBAQ->(dbCloseArea())

Return aClasEspe
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} IniciaProduto

Funcao criada para inserir o produto na matriz de produtos para descartes de produtos nao informados a ANS

@author timoteob.bega
@since 16/08/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function IniciaProduto()
	Local aProduto		:= {}
	Local cSql			:= "SELECT BI3_CODINT, BI3_CODIGO, BI3_VERSAO, BI3_INFANS FROM " + RetSqlName("BI3") + " WHERE BI3_FILIAL = '" + xFilial("BI3") + "' AND BI3_CODINT = '" + PlsIntPad() + "' AND D_E_L_E_T_ = ' '"

	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TBI3",.F.,.T.)

	While !TBI3->(Eof())

		aAdd(aProduto,{TBI3->(BI3_CODINT+BI3_CODIGO+BI3_VERSAO),TBI3->BI3_INFANS})
		TBI3->(dbSkip())

	EndDo

	TBI3->(dbCloseArea())

Return aProduto

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} DataReconPeg

Funcao criada para retornar a data de reconhecimento da despesa quando MV_STATISS = .T.

@author timoteob.bega
@since 22/08/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function DataReconPeg(cAlias)
	Local cDatReco		:= ""
	Default cAlias	:= ""

	If MV_STATISS .And. cAlias == 'TRBREE' .And. !Empty((cAlias)->B44_DTLBFN)
		cDatReco := (cAlias)->B44_DTLBFN
	Else

		BCI->(dbSetOrder(14))
		If (cAlias)->BD7_TIPGUI <> '04' .And. BCI->(dbSeek(xFilial("BCI")+(cAlias)->BD7_CODPEG))
			cDatReco := SubStr(BCI->BCI_DTHRLB,1,8)
		Else
			cDatReco := Iif( !Empty((cAlias)->BD6_DTDIGI) , (cAlias)->BD6_DTDIGI , (cAlias)->BD7_DATPRO )
		EndIf

	EndIf

Return cDatReco

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PosicionaInternacao

Funcao criada para posicionar a internacao BE4 apos o verificar que o paciente estava internado

@author timoteob.bega
@since 09/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function PosicionaInternacao(cGuiInt)
	Local lRetorno		:= .F.
	Local cSql			:= ""
	Local nRecBE4		:= 0
	Local cCodOpe		:= ""
	Local cCodldp		:= ""
	Local cCodPeg		:= ""
	Local cNumero		:= ""
	Local cOriMov		:= ""

	If ValType(cGuiInt) == "C" .And. Len(cGuiInt) >= 25

		cCodOpe		:= Substr(cGuiInt,1,4)
		cCodldp		:= Substr(cGuiInt,5,4)
		cCodPeg		:= Substr(cGuiInt,9,8)
		cNumero		:= Substr(cGuiInt,17,8)
		cOriMov		:= Substr(cGuiInt,25,1)
	
	Else

		cGuiInt := ""

	EndIf

	cSql := "SELECT R_E_C_N_O_ REC FROM " + RetSqlName("BE4") + " WHERE BE4_FILIAL='" + xFilial("BE4") + "' AND BE4_CODOPE='"+cCodOpe+"' AND BE4_CODLDP='"+cCodldp+"' AND BE4_CODPEG='"+cCodPeg+"' AND BE4_NUMERO='"+cNumero+"' "
	If !Empty(cOriMov)
		cSql += "AND BE4_ORIMOV='"+cOriMov+"' "
	EndIf
	cSql += "AND D_E_L_E_T_=' '"
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TBE4",.F.,.T.)
//PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] PosicionaInternacao[1] " + cSql,ARQUIVO_LOG)

	If !TBE4->(Eof())

		nRecBE4 := TBE4->REC
		lRetorno := .T.

	ElseIf !Empty(cGuiInt)

		TBE4->(dbCloseArea())
		cSql := "SELECT R_E_C_N_O_ REC FROM " + RetSqlName("BE4") + " WHERE BE4_FILIAL='" + xFilial("BE4") + "' AND BE4_GUIINT='"+cGuiInt+"' AND D_E_L_E_T_=' '"
		cSql := ChangeQuery(cSql)
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TBE4",.F.,.T.)
	//PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] PosicionaInternacao[2] " + cSql,ARQUIVO_LOG)
	
		If !TBE4->(Eof())
			nRecBE4 := TBE4->REC
			lRetorno := .T.
		EndIf

	EndIf

	TBE4->(dbCloseArea())

	If nRecBE4 > 0
		BE4->(dbGoTo(nRecBE4))
	EndIf

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} RetDadInt

Funcao criada para retorna a chave de internação da despesa

@param	cChvPsq	Chave da internacao proveniente de BD5_GUIINT de SADT, BE4_GUIINT de Resumo com vinculo, BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT de Resumo sem vinculo

@author timoteob.bega
@since 11/05/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function RetDadInt(cChvPsq,cTipGui)
	Local aDadInt	:= {.F.,"","","","","",STOD(""),STOD(""),0,0}
	Local aDadRes	:= {.F.,"","","","","",STOD(""),STOD(""),0,0}
	Local cSql		:= ""
	Local cNAlias	:= GetNextAlias()
	Local cNAlia2	:= GetNextAlias()
	Default cChvPsq	:= ""
	Default cTipGui := "03"

	cSql := "SELECT BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO BE4_SOLINT, BE4_GRPINT, BE4_REGINT, BE4_HORPRO, BE4_HRALTA, BE4_DATPRO, BE4_DTALTA, BE4_NASVIV, BE4_NASVPR "
	cSql += " FROM " + RetSqlName("BE4") + " WHERE BE4_FILIAL='" + xFilial("BE4") + "' AND BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO='" + cChvPsq + "' AND BE4_TIPGUI='" + cTipGui + "' AND D_E_L_E_T_=''"
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cNAlias,.F.,.T.)
	
	If !(cNAlias)->(Eof())

		SetDadInt(aDadInt,cNAlias)
		(cNAlias)->(dbCloseArea())

	Else

		(cNAlias)->(dbCloseArea())
		cSql := "SELECT BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT BE4_SOLINT, BE4_GRPINT, BE4_REGINT, BE4_HORPRO, BE4_HRALTA, BE4_DATPRO, BE4_DTALTA, BE4_NASVIV, BE4_NASVPR "
		cSql += " FROM " + RetSqlName("BE4") + " WHERE BE4_FILIAL='" + xFilial("BE4") + "' AND BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT='" + cChvPsq + "' AND BE4_TIPGUI='" + cTipGui + "' AND D_E_L_E_T_=''"
		cSql := ChangeQuery(cSql)
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cNAlia2,.F.,.T.)
	
		If !(cNAlia2)->(Eof())
		
			SetDadInt(aDadInt,cNAlia2)
			
		EndIf
		(cNAlia2)->(dbCloseArea())

	EndIf

	If aDadInt[1]

		aDadRes := RetDadInt(aDadInt[2],"05")
		If !aDadRes[1]
			aDatInt := aDadRes
		EndIf

	EndIf

Return aDadInt

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SetDadInt

Funcao criada para preencher a matriz de internação da despesa

@param	aDatInt	matriz a receber os dados da internação
@param	cChvPsq	Chave da internacao proveniente de BD5_GUIINT de SADT, BE4_GUIINT de Resumo com vinculo, BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT de Resumo sem vinculo

@author timoteob.bega
@since 11/05/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function SetDadInt(aDadInt,cAliTr)

	aDadInt[1] := .T.
	aDadInt[2] := (cAliTr)->BE4_SOLINT//Chave da solicitação de internação - BE4_CODOPE + BE4_CODLDP + BE4_CODPEG + BE4_NUMERO
	aDadInt[3] := Iif( !Empty((cAliTr)->BE4_GRPINT),(cAliTr)->BE4_GRPINT,"1")//Grupo de Internação - default 1
	aDadInt[4] := Iif( !Empty((cAliTr)->BE4_REGINT),(cAliTr)->BE4_REGINT,"1")//Regime de Internação - default 1
	aDadInt[5] := (cAliTr)->BE4_HORPRO//Hora de Internação
	aDadInt[6] := (cAliTr)->BE4_HRALTA//Hora de Alta
	aDadInt[7] := (cAliTr)->BE4_DATPRO//Data de Internação
	aDadInt[8] := (cAliTr)->BE4_DTALTA//Data de Alta
	aDadInt[9] := (cAliTr)->BE4_NASVIV//Nascido Vivo
	aDadInt[10] := (cAliTr)->BE4_NASVPR//Nascido Prematuro

Return aDadInt

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GetChvInter

Funcao criada para retorna a chave de internação do beneficiario

@param	cMatUsr		BA1_CODINT + BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO
@param	dData		BD7_DATPRO ou BD6_DATPRO
@param	cChvGuiGrv	BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO + BD7_ORIMOV

@author timoteob.bega
@since 15/12/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function GetChvInter(cMatUsr,dData,cChvGuiGrv)
	Local cGuiInt		:= ""
	Local cCodInt		:= ""
	Local cCodEmp		:= ""
	Local cMatric		:= ""
	Local cTipReg		:= ""
	Local cSql			:= ""
	Local cNAlias		:= GetNextAlias()
	Local cN2Alia		:= GetNextAlias()
	Default cMatric	:= ""
	Default dData		:= STOD("")
	Default cChvGuiGrv	:= ""
	
	If !Empty(cMatUsr)

		cCodInt := SubStr(cMatUsr,1,4)
		cCodEmp := SubStr(cMatUsr,5,4)
		cMatric := SubStr(cMatUsr,9,6)
		cTipReg := SubStr(cMatUsr,15,2)
		cSql := "SELECT BE4_CODOPE, BE4_CODLDP, BE4_CODPEG, BE4_NUMERO, BE4_ORIMOV, BE4_GUIINT, R_E_C_N_O_ RECBE4 FROM " + RetSqlName("BE4") + " WHERE BE4_FILIAL = '" + xFilial("BE4") + "' " 
		cSql += "AND BE4_OPEUSR = '" + cCodInt + "' AND BE4_CODEMP = '" + cCodEmp + "' AND BE4_MATRIC = '" + cMatric + "' AND BE4_TIPREG = '" + cTipReg + "' AND BE4_CANCEL <> '1' AND BE4_SITUAC <> '2' "
		If !Empty(dData)
			cSql += "AND (BE4_DATPRO <> '' AND BE4_DATPRO <= '" + DTOS(dData) + "') "
			cSql += "AND (BE4_DTALTA = '' OR BE4_DTALTA >= '" + DTOS(dData) + "') "
		EndIf
		cSql += "AND D_E_L_E_T_ = ' '"

	EndIf
	
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cNAlias,.F.,.T.)
	
	If !(cNAlias)->(Eof())

		BE4->(dbGoTo((cNAlias)->RECBE4))

		If Empty((cNAlias)->BE4_GUIINT)
			cGuiInt := (cNAlias)->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO+BE4_ORIMOV)
		Else
			cGuiInt := (cNAlias)->BE4_GUIINT
		EndIf

	Else

		cSql := "SELECT BE4_CODOPE, BE4_CODLDP, BE4_CODPEG, BE4_NUMERO, BE4_ORIMOV, BE4_GUIINT, R_E_C_N_O_ RECBE4 FROM " + RetSqlName("BE4") + " WHERE BE4_FILIAL='" + xFilial("BE4") + "' " 
		cSql += " AND BE4_GUIINT='"+cGuiInt+"' AND BE4_GUIINT <> ' ' AND BE4_CANCEL <> '1' AND BE4_SITUAC <> '2' AND D_E_L_E_T_=' '"
		If !Empty(dData)
			cSql += "AND (BE4_DATPRO <> '' AND BE4_DATPRO <= '" + DTOS(dData) + "') "
			cSql += "AND (BE4_DTALTA = '' OR BE4_DTALTA >= '" + DTOS(dData) + "') "
		EndIf
		cSql := ChangeQuery(cSql)
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cN2Alia,.F.,.T.)
		
		If !(cN2Alia)->(Eof())

			BE4->(dbGoTo((cN2Alia)->RECBE4))

			If Empty((cN2Alia)->BE4_GUIINT)
				cGuiInt := (cN2Alia)->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO+BE4_ORIMOV)
			Else
				cGuiInt := (cN2Alia)->BE4_GUIINT
			EndIf
		
		EndIf
		
		(cN2Alia)->(dbCloseArea())

	EndIf
	
	(cNAlias)->(dbCloseArea())
	
Return cGuiInt

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ExcDespRee

Funcao criada para excluir as despesas de reembolso da central

@author timoteob.bega
@since 21/12/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ExcDespRee(cRegANS,cCodObri,cAnoComp,cCodComp,cChvRee)
	Local cSql			:= ""
	Local cNArea		:= GetNextAlias()
	Default cRegANS	:= ""
	Default cCodObri	:= ""
	Default cAnoComp	:= ""
	Default cCodComp	:= ""
	Default cChvRee	:= ""

	cSql := "SELECT R_E_C_N_O_ RECB3L FROM " + RetSqlName('B3L') + " WHERE B3L_FILIAL='" + xFilial("B3L") + "' AND B3L_CODOPE='" + cRegANS + "' AND B3L_CODOBR='" + cCodObri + "' "
	cSql += "AND B3L_ANOCMP='" + cAnoComp + "' AND B3L_CDCOMP='" + cCodComp + "' AND B3L_EVEDES='" + cChvRee + "' "
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cNArea,.F.,.T.)

	While !(cNArea)->(Eof())

		ExcluiB3L((cNArea)->RECB3L)
		PLSDESPSNT(cRegANS+cCodObri+cAnoComp+cCodComp,.F.)
		(cNArea)->(dbSkip())

	EndDo

	(cNArea)->(dbCloseArea())
	
Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} RetLocIgn

Retorna a lista de locais de atendimento que a operadora deseja ignorar na integração PLS x Central

@author timoteo.bega
@since 10/05/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function RetLocIgn()
	Local cLocais	:= ""
	Local cLista	:= GetNewPar("MV_LLDPIGN","")

	If !Empty(cLista)

		cLocais := "('"
		cLocais += StrTran(cLista,",","','")
		cLocais += "')"

	EndIf

Return cLocais