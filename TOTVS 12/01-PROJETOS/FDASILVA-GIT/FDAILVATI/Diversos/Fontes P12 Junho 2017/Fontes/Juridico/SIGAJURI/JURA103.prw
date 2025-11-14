#INCLUDE "JURA103.ch"
#include "protheus.ch"

//-------------------------------------------------------------------
//{Protheus.doc} JURA103
//Teste de Estresse - Assuntos Juridicos
//
//@author Daniel Magalhaes
//@since 15/06/2011
//@version 1.0
//-------------------------------------------------------------------
Function JURA103()

// Variaveis Locais da Funcao
Local cSJobs := STR0001 //"Número de processos"
Local cSUser := STR0002 //"Número de usuários simultâneos"
Local nGJobs := 0
Local nGUser := 0
Local oSJobs
Local oSUser
Local oGJobs
Local oGUser
Local lExec  := .F.
Local cPrcDp := GetMV('MV_JNUMPRO',.F.,'2') //Parametro que bloqueia numero de processo duplicado

// Dialog Principal
Private oBenchmark

// Variaveis que definem a Acao do Formulario
Private VISUAL := .F.
Private INCLUI := .F.
Private ALTERA := .F.
Private DELETA := .F.

// Privates dos Meters
Private nMtGeracao := 0
Private oMtGeracao
Private nMtThreads := 0
Private oMtThreads

// Privates dos says
Private cSLin1 := STR0003 //"Processos iniciados: "
Private cSLin2 := STR0004 //"Usuários simultâneos: "
Private oSLin1
Private oSLin2

// Privates do Memo
Private cMsgDisplay := ""
Private oMsgDisplay

If cPrcDp == "1" //Bloqueia inclusao de numero de processo duplicado
	JurMsgErro( STR0029 ) //"Para executar o teste, desabilite o parâmetro de bloqueio da inclusão de Número de Processo duplicado. (MV_JNUMPRO)"
	Return Nil
EndIf

DEFINE MSDIALOG oBenchmark TITLE STR0005 FROM 000,000 TO 348,444 PIXEL //"Teste de Estresse - Inclusão de Assuntos Jurídicos"

Define FONT oFont1 NAME "Courier New" Bold Size 0,14

// Cria as Groups do Sistema
@ 000,001 TO 038,223 LABEL STR0006 PIXEL OF oBenchmark //"Parâmetros do teste"
@ 042,001 TO 098,223 LABEL STR0007  PIXEL OF oBenchmark //"Andamento do teste"

@ 010,005 Say   oSJobs Prompt cSJobs Size 080,008 COLOR CLR_BLACK PIXEL OF oBenchmark
@ 007,085 MsGet oGJobs Var    nGJobs Size 060,009 COLOR CLR_BLACK Picture "@E 99,999,999" PIXEL OF oBenchmark hasbutton

@ 025,005 Say   oSUSer Prompt cSUser Size 080,008 COLOR CLR_BLACK PIXEL OF oBenchmark
@ 022,085 MsGet oGUser Var    nGUser Size 060,009 COLOR CLR_BLACK Picture "@E 99,999,999" PIXEL OF oBenchmark hasbutton

@ 050,005 Say oSLin1 Var cSLin1 Size 216,008 COLOR CLR_BLACK PIXEL OF oBenchmark
@ 060,004 METER oMtGeracao VAR nMtGeracao Size 216,008 NOPERCENTAGE PIXEL OF oBenchmark

@ 075,005 Say oSLin2 Var cSLin2 Size 216,008 COLOR CLR_BLACK PIXEL OF oBenchmark
@ 085,004 METER oMtThreads VAR nMtThreads Size 216,008 NOPERCENTAGE PIXEL OF oBenchmark

@ 102,142 Button oBtIniciar Prompt STR0008  Size 037,012 PIXEL OF oBenchmark ACTION( JURA103Vld( lExec, nGJobs, nGUser ) ) //"&Iniciar"
@ 102,182 Button oBtCancela Prompt STR0009 Size 037,012 PIXEL OF oBenchmark ACTION( oBenchmark:End() ) //"&Cancelar"

@ 120,005 Get oMsgDisplay Var cMsgDisplay FONT oFont1 MEMO HSCROLL READONLY SIZE 216,050 OF oBenchmark Pixel


oGJobs:bChange := {|| lExec := (nGJobs > 0 .And. nGUser > 0) }
oGUser:bChange := {|| lExec := (nGJobs > 0 .And. nGUser > 0) }

oMtGeracao:Refresh()
oMtGeracao:Set(0)
oMtGeracao:SetTotal(100)

oMtThreads:Refresh()
oMtThreads:Set(0)
oMtThreads:SetTotal(100)

ACTIVATE MSDIALOG oBenchmark CENTERED 

Return Nil

//-------------------------------------------------------------------
//{Protheus.doc} JURA103Proc
//Controla a execucao das processos e usuarios
//
//@author Daniel Magalhaes
//@since 15/06/2011
//@version 1.0
//-------------------------------------------------------------------
Static Function JURA103Vld( lExec, nJobs, nUser )

If lExec
	JA103MtTot( .T., 1, nJobs )
	JA103MtTot( .T., 2, nUser )
	
	cMsgDisplay := ""

	oBtIniciar:lActive := .F.
	oBtCancela:lActive := .F.

	JURA103Proc( .T., nJobs, nUser )
	
	oBtIniciar:lActive := .T.
	oBtCancela:lActive := .T.
Else
	MsgAlert( STR0010 ) //"Informe os parâmetros de teste."
	
	JA103MtSet( .T., 1, STR0003, 0) //"Processos iniciados: "
	JA103MtSet( .T., 2, STR0004, 0) //"Usuários simultâneos: "
EndIf

Return

//-------------------------------------------------------------------
//{Protheus.doc} JURA103Proc
//Controla a execucao das processos e usuarios
//
//@author Daniel Magalhaes
//@since 15/06/2011
//@version 1.0
//-------------------------------------------------------------------
Function JURA103Proc( lTela, nJobs, nUsers )
Local aInfo     := {}
Local nUniqueId := Randomize( Randomize(10000,11500),Randomize(40500,42768) )
Local cJobId    := "JURA103_" + DtoS(Date()) + Alltrim(Str(nUniqueId))
Local lRet      := .T.
Local nJobsRun  := 0
Local nUsersCnt := 0
Local cMsgProc  := ""
Local dDataIni  := CtoD("")
Local dDataFim  := CtoD("")
Local cTimeIni  := ""
Local cTimeFim  := ""
Local cMsgUser  := ""
Local aFileErr  := {}
Local nErros    := 0

Default nJobs  := 0
Default nUsers := 0

dDataIni := Date()
cTimeIni := Time()

JA103Memo( lTela, STR0011 + cJobId ) //"JURA103 - Teste de Estresse no.: "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa o controle de threads                      ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ Somo +1 na quantidade de jobs para a thread principal ³
//³ ficar em espera ate terminar a execucao do ultimo job ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nJobsRun := 1 To nJobs + 1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ As condicoes do while sao avaliadas dentro de seu processo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While .T.
		
		//Verifica quantas threads ja estao no ar
		aInfo     := GetUserInfoArray()
		nUsersCnt := 0
		aEVal( aInfo, { |x| IIf( Upper( x[11] ) == cJobId, nUsersCnt++, ) } )
		
		cMsgUser := STR0012 //"Usuários em processamento"
		JA103MtSet( lTela, 2, cMsgUser, nUsersCnt)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Condicionais para saida ou nao do loop ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		//Tem job para processar e thread livre
		If nJobsRun <= nJobs .And. nUsersCnt < nUsers

			//Atualiza mensagem
			cMsgProc := STR0003 + Alltrim(Str(nJobsRun)) + " / " + Alltrim(Str(nJobs)) //"Processos iniciados: "
			JA103MtSet( lTela, 1, cMsgProc, nJobsRun)
			
			JA103Memo( lTela, "[" + DtoC(Date()) + " " + Time() + "] " + cMsgProc)

			//Inicia a nova thread
			StartJob( "JUR103Job",GetEnvServer(),.F., cEmpAnt, cFilAnt, cJobId, nJobsRun )
			Sleep(100) //Inclui uma espera para inicializacao das threads

			Exit

		//Em espera para liberacao de thread
		ElseIf nJobsRun <= nJobs .And. nUsersCnt >= nUsers
			Loop
			
		//Em espera para processamento threads pendentes (ja iniciou todos os jobs)
		ElseIf nJobsRun > nJobs .And. nUsersCnt > 0
			Loop
			
		//Finaliza o controle de threads (sem jobs e sem threads pendentes)
		ElseIf nJobsRun > nJobs .And. nUsersCnt == 0
			Exit
		EndIf
		
	EndDo

Next nJobsRun

dDataFim := Date()
cTimeFim := Time()

JA103MtMsg( lTela, 1, STR0013 + AllTrim(Str(nJobs)) ) //"Processos executados: "
JA103MtMsg( lTela, 2, STR0014 + AllTrim(Str(nUsers)) + STR0015 ) //"Limitado a "###" usuários simultâneos."

cMsgProc := STR0016 + CRLF + CRLF //"Teste finalizado."
cMsgProc += STR0017 + CRLF //"Resultado do Teste de Estresse: "
cMsgProc += STR0013 + Alltrim(Str(nJobs)) + CRLF //"Processos executados: "
cMsgProc += STR0018 + DtoC(dDataIni) + " - " + cTimeIni + CRLF //"Data/Hora de início: "
cMsgProc += STR0019 + DtoC(dDataFim) + " - " + cTimeFim + CRLF //"Data/Hora de término: "

aFileErr := Directory( cJobId + "_????????.log" )

If Len(aFileErr) > 0
	cMsgProc += CRLF + STR0020 //"Houveram erros na execução dos jobs, verifique os arquivos: "
	For nErros := 1 To Len(aFileErr)
		cMsgProc += CRLF + "\" + aFileErr[nErros][1]
	Next nErros
EndIf

JA103Memo( lTela, cMsgProc)

MsgInfo(STR0016) //"Teste finalizado."

Return lRet

//-------------------------------------------------------------------
//{Protheus.doc} JUR103Job
//Executa a inclusao do processo
//
//@author Daniel Magalhaes
//@since 15/06/2011
//@version 1.0
//-------------------------------------------------------------------
Main Function TstJ103Job()

JUR103Job( "99", "01", Nil, 1 )

Return

Function JUR103Job( cEmp, cFil, cJobId, nSeqJob )
Local aRet     := {}
Local aErro    := {}
Local aNSZData := {}
Local aNUQData := {}
Local aNT9Data := {}
Local cTpAsJur := "" //Tipo de Assunto Juridico
Local cNSZ_COD := "" //Codigo do Assunto Juridico que sera usado como modelo
Local lRet     := .T.

Default cJobId := "Id not found"

//Identifica a thread com o Id gerado pelo processo pai
//Esta mensagem sera exibida no campo "Observacoes" do Totvs Monitor
PtInternal( 1, cJobId )

//-- RpcSetEnv ( cRpcEmp, cRpcFil, cEnvUser, cEnvPass, cEnvMod, cFunName, aTables, lShowFinal, lAbend, lOpenSX, lConnect )
If !RpcSetEnv( cEmp, cFil )
	cMensagem := "[JUR103Job - " + DtoC(Date()) + " " + Time() + STR0021 + cEmp + "/" + cFil //"] Não foi possível inicializar o ambiente. Empresa: "
	ConOut(cMensagem)
	Return .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preparando para incluir o novo Assunto Juridico ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX5->(DbSetOrder(1))
If SX5->( DbSeek(xFilial("SX5")+"JW") )
	cTpAsJur := SX5->X5_CHAVE

	cNSZ_COD := J103GetNSZ(cTpAsJur, @aNSZData)
	
	If Empty(cNSZ_COD)
		lRet := .F.
		AAdd(aErro,STR0022) //"J103GetNSZ - Modelo para cópia não encontrado."
		AAdd(aErro,STR0023 + cTpAsJur) //"Tipo de Assunto Jurídico: "
	Else
		J103GetNUQ(cNSZ_COD, @aNUQData)
		J103GetNT9(cNSZ_COD, @aNT9Data)

		aRet := J103GFWAUT(aNSZData, aNUQData, aNT9Data)
		If !aRet[1]
			lRet := .F.
			aErro := aRet[2]
		EndIf
	EndIf
EndIf

If !lRet
	JUR103Erro(cJobId,nSeqJob,aErro)
EndIf

//Sleep( nCount )

PtInternal( 1, "" )

Return lRet

//-------------------------------------------------------------------
//{Protheus.doc} J103GetNSZ
//Recupera os dados do ultimo assunto juridico cadastrado
//
//@author Daniel Magalhaes
//@since 15/06/2011
//@version 1.0
//-------------------------------------------------------------------
Static Function J103GetNSZ(cTpAsJur, aData)
Local aAreaNSZ := NSZ->( GetArea() )
Local aStrcNSZ := {}
Local cCampo   := ""
Local cCod     := ""
Local cQuery   := ""
Local cQrAlias := GetNextAlias()
Local nFor     := 0

Default aData := {}

cQuery := " select" + CRLF
cQuery += "     MAX(NSZ.NSZ_COD) as MAX_COD" + CRLF
cQuery += " from" + CRLF
cQuery += "     " + RetSqlName("NSZ") + " NSZ (nolock)" + CRLF
cQuery += " where" + CRLF
cQuery += "     NSZ.NSZ_FILIAL = '" + xFilial("NSZ") + "'" + CRLF
cQuery += "     and NSZ.NSZ_TIPOAS = '" + cTpAsJur + "'" + CRLF //Tipo de assunto juridico
cQuery += "     and NSZ.NSZ_SITUAC = '1'" + CRLF                //Em andamento
cQuery += "     and NSZ.NSZ_CANCEL = '2'" + CRLF                //Cancelado = Nao
cQuery += "     and NSZ.NSZ_CPRORI = ''" + CRLF                 //Cod Processo Origem
cQuery += "     and NSZ.D_E_L_E_T_ = ' '" + CRLF

//Nao existe nenhum vinculo com outro processo
cQuery += "     and not exists (select" + CRLF
cQuery += "                         NVO.NVO_FILIAL" + CRLF
cQuery += "                     from" + CRLF
cQuery += "                         " + RetSqlName("NVO") + " NVO (nolock)" + CRLF
cQuery += "                     where" + CRLF
cQuery += "                         NVO.NVO_FILIAL = '" + xFilial("NVO") + "'" + CRLF
cQuery += "                         and NVO_CAJUR1 = NSZ.NSZ_COD" + CRLF
cQuery += "                         and NVO.D_E_L_E_T_ = ' ')" + CRLF

//Nao existe nenhum desdobramento de processo
cQuery += "     and not exists (select" + CRLF
cQuery += "                         NSZX.NSZ_CPRORI" + CRLF
cQuery += "                     from" + CRLF
cQuery += "                         " + RetSqlName("NSZ") + " NSZX (nolock)" + CRLF
cQuery += "                         inner join " + RetSqlName("NUQ") + " NUQ (nolock)" + CRLF
cQuery += "                             on( NUQ.NUQ_FILIAL = '" + xFilial("NUQ") + "'" + CRLF
cQuery += "                                 and NUQ.NUQ_CAJURI = NSZX.NSZ_COD" + CRLF
cQuery += "                                 and NUQ.NUQ_INSATU = '1'" + CRLF //Instancia atual
cQuery += "                                 and NUQ.D_E_L_E_T_ = ' ')" + CRLF
cQuery += "                     where" + CRLF
cQuery += "                         NSZX.NSZ_FILIAL = '" + xFilial("NSZ") + "'" + CRLF
cQuery += "                         and NSZX.NSZ_CPRORI = NSZ.NSZ_COD" + CRLF //Cod Processo Origem
cQuery += "                         and NSZX.D_E_L_E_T_ = ' ')" + CRLF

cQuery := ChangeQuery ( cQuery )

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQrAlias,.T.,.F.)

cCod := IIf( !(cQrAlias)->(Eof()), (cQrAlias)->MAX_COD, "" )

(cQrAlias)->(DbCloseArea())

NSZ->(DbSetOrder(1))
If NSZ->( DbSeek( xFilial("NSZ")+cCod ) )
	aStrcNSZ := NSZ->( DbStruct() )
	
	For nFor := 1 To Len(aStrcNSZ)
		cCampo := aStrcNSZ[nFor][1]
	
		If !( AllTrim(cCampo) $ "NSZ_FILIAL,NSZ_COD" )
			AAdd(aData,{cCampo,NSZ->&(cCampo)})
		EndIf
	Next nFor
	
EndIf

NSZ->( RestArea(aAreaNSZ) )
Return cCod

//-------------------------------------------------------------------
//{Protheus.doc} J103GetNUQ
//Recupera os dados de Instancias do Processo
//
//@author Daniel Magalhaes
//@since 15/06/2011
//@version 1.0
//-------------------------------------------------------------------
Static Function J103GetNUQ(cCodNSZ, aData)
Local aAreaNUQ := NUQ->( GetArea() )
Local aAux     := {}
Local aStrcNUQ := {}
Local aRecnos  := {}
Local cCampo   := ""
Local cQuery   := ""
Local cQrAlias := GetNextAlias()
Local nFor     := 0
Local nIdx     := 0

Default aData := {}

cQuery := " select" + CRLF
cQuery += "   NUQ.R_E_C_N_O_ as NUQ_RECNO" + CRLF
cQuery += " from" + CRLF
cQuery += "   " + RetSqlName("NUQ") + " NUQ (nolock)" + CRLF
cQuery += " where" + CRLF
cQuery += "   NUQ.NUQ_FILIAL = '" + xFilial("NUQ") + "'" + CRLF
cQuery += "   and NUQ.NUQ_CAJURI = '" + cCodNSZ + "'" + CRLF
cQuery += "   and NUQ.D_E_L_E_T_ = ' '" + CRLF

cQuery := ChangeQuery ( cQuery )

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQrAlias,.T.,.F.)

DbEval( { || AAdd(aRecnos,(cQrAlias)->NUQ_RECNO) } )

(cQrAlias)->(DbCloseArea())

aStrcNUQ := NUQ->( DbStruct() )

For nIdx := 1 To Len(aRecnos)

	NUQ->( DbGoTo(aRecnos[nIdx]) )
	aAux := {}
	
	For nFor := 1 To Len(aStrcNUQ)
		cCampo := aStrcNUQ[nFor][1]

		If !( AllTrim(cCampo) $ "NUQ_FILIAL,NUQ_COD" )
			AAdd( aAux, {cCampo, NUQ->&(cCampo)} )
		EndIf
	Next nFor
	
	AAdd( aData, aAux )

Next nIdx

NUQ->( RestArea(aAreaNUQ) )
Return Nil

//-------------------------------------------------------------------
//{Protheus.doc} J103GetNUQ
//Recupera os dados de Instancias do Processo
//
//@author Daniel Magalhaes
//@since 15/06/2011
//@version 1.0
//-------------------------------------------------------------------
Static Function J103GetNT9(cCodNSZ, aData)
Local aAreaNT9 := NT9->( GetArea() )
Local aAux     := {}
Local aStrcNT9 := {}
Local aRecnos  := {}
Local cCampo   := ""
Local cQuery   := ""
Local cQrAlias := GetNextAlias()
Local nFor     := 0
Local nIdx     := 0

Default aData := {}

cQuery := " select" + CRLF
cQuery += "   NT9.R_E_C_N_O_ as NT9_RECNO" + CRLF
cQuery += " from" + CRLF
cQuery += "   " + RetSqlName("NT9") + " NT9 (nolock)" + CRLF
cQuery += " where" + CRLF
cQuery += "   NT9.NT9_FILIAL = '" + xFilial("NT9") + "'" + CRLF
cQuery += "   and NT9.NT9_CAJURI = '" + cCodNSZ + "'" + CRLF
cQuery += "   and NT9.D_E_L_E_T_ = ' '" + CRLF

cQuery := ChangeQuery ( cQuery )

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQrAlias,.T.,.F.)

DbEval( { || AAdd(aRecnos,(cQrAlias)->NT9_RECNO) } )

(cQrAlias)->(DbCloseArea())

aStrcNT9 := NT9->( DbStruct() )

For nIdx := 1 To Len(aRecnos)

	NT9->( DbGoTo(aRecnos[nIdx]) )
	aAux := {}
	
	For nFor := 1 To Len(aStrcNT9)
		cCampo := aStrcNT9[nFor][1]

		If !( AllTrim(cCampo) $ "NT9_FILIAL,NT9_COD" )
			AAdd( aAux, {cCampo, NT9->&(cCampo)} )
		EndIf
	Next nFor
	
	AAdd( aData, aAux )

Next nIdx

NT9->( RestArea(aAreaNT9) )
Return Nil

//-------------------------------------------------------------------
//{Protheus.doc} JA103MtTot
//Configura o total das reguas de processamento
//
//@author Daniel Magalhaes
//@since 15/06/2011
//@version 1.0
//-------------------------------------------------------------------
Static Function JA103MtTot( lTela, nMeter, nTotal )

Default lTela  := .F.
Default nMeter := 1
Default nTotal := 100

If lTela
	Do Case
		Case nMeter == 1
			oMtGeracao:SetTotal(nTotal)
			oMtGeracao:Set(0)
			oMtGeracao:Refresh()
		Case nMeter == 2
			oMtThreads:SetTotal(nTotal)
			oMtThreads:Set(0)
			oMtThreads:Refresh()
	EndCase
EndIf

Return Nil

//-------------------------------------------------------------------
//{Protheus.doc} JA103MtSet
//Atualiza as reguas de processamento
//
//@author Daniel Magalhaes
//@since 15/06/2011
//@version 1.0
//-------------------------------------------------------------------
Static Function JA103MtSet( lTela, nMeter, cMsgMt, nProgress )

Default lTela     := .F.
Default nMeter    := 1
Default cMsgMt    := ""
Default nProgress := 0

If lTela
	Do Case
		Case nMeter == 1
			nMtGeracao := nProgress
			oMtGeracao:Set(nMtGeracao)
			oMtGeracao:Refresh()
			
		Case nMeter == 2
			nMtThreads := nProgress
			oMtThreads:Set(nMtThreads)
			oMtThreads:Refresh()
			
	EndCase
EndIf

JA103MtMsg( lTela, nMeter, cMsgMt )

Return Nil

//-------------------------------------------------------------------
//{Protheus.doc} JA103MtMsg
//Atualiza apenas os textos das reguas de processamento
//
//@author Daniel Magalhaes
//@since 15/06/2011
//@version 1.0
//-------------------------------------------------------------------
Static Function JA103MtMsg( lTela, nMeter, cMsgLn )

Default lTela  := .F.
Default nMeter := 1
Default cMsgLn := ""

If lTela
	Do Case
		Case nMeter == 1
			cSLin1 := cMsgLn
			oSLin1:Refresh()

		Case nMeter == 2
			cSLin2 := cMsgLn
			oSLin2:Refresh()

	EndCase
EndIf

Return Nil

//-------------------------------------------------------------------
//{Protheus.doc} JA103Memo
//Atualiza o conteudo do log do teste
//
//@author Daniel Magalhaes
//@since 15/06/2011
//@version 1.0
//-------------------------------------------------------------------
Static Function JA103Memo( lTela, cMsgLn )

Default lTela  := .F.
Default cMsgLn := ""

If lTela
	If !Empty(cMsgLn)
		cMsgDisplay += cMsgLn + CRLF
		oMsgDisplay:Refresh()
	EndIf
EndIf

Return Nil

//-------------------------------------------------------------------
//{Protheus.doc} JUR103Erro
//Grava log de erro do job
//
//@author Daniel Magalhaes
//@since 16/06/2011
//@version 1.0
//-------------------------------------------------------------------
Static Function JUR103Erro( cJobId, nSeqJob, aErro )
Local cSeqJob  := StrZero(nSeqJob,8)
Local cFileLog := cJobId + "_" + cSeqJob + ".log"
Local nFor     := 0
Local nHandle

If File(cFileLog)
	fErase( cFileLog )
EndIf

nHandle := MSFCREATE(cFileLog)
If FERROR() != 0 .Or. nHandle < 0
	ConOut(STR0024 + cFileName) //"Erro ao tentar criar o arquivo texto "
	FClose(nHandle)
	Return Nil
EndIf

FWrite(nHandle,STR0025 + CRLF) //"Rotina JURA103 - Teste de Estresse - Assuntos Jurídicos"
FWrite(nHandle,STR0026 + cJobId + CRLF) //"Houveram erros na execução do job no.: "
FWrite(nHandle,STR0027 + AllTrim(Str(nSeqJob)) + CRLF + CRLF) //"Para a thread no.: "
FWrite(nHandle,STR0028 + CRLF) //"Dados para análise:"

For nFor := 1 To Len(aErro)
	FWrite(nHandle, AllToChar(aErro[nFor]) + CRLF)
Next nFor

FClose(nHandle)

Return Nil