#include "rwmake.ch"
#include "protheus.ch"
#Include "FILEIO.ch"


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FixWindow ºAutor  ³Cesar A. Bianchi    º Data ³ 17/Fev/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta janela para confirmacao da execucao dos diversos      º±±
±±º          ³Fix. Funcao eh clone da FixWindow do AcFixDb.prw            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Ajuste de base de dados                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FixWindow( nBOPS, bRun, cPerg, aMsgPerson )
Local cMsg		:= ""
Local lPerg		:= .T.
Local aSays		:= {}
Local aButtons	:= {}
Local nOpc		:= 0

cPerg := if( cPerg # nil, cPerg, "" )

Private oMainWnd

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis PRIVATE da CONEXAO TOP. NAO ALTERAR - CESAR A. BIANCHI³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nAmbTOP
Private nAmbCLASSIS
Private cTopServer
Private cTopDataBase
Private cTopAlias
Private cBaseRM
Private cIniFile 	:= GetAdv97()

Default aMsgPerson := {}
 
if !OpenSm0()
	Return
endif

if len(aMsgPerson) > 0
	//Mensagem personalizada
	aSays := aMsgPerson
else
	//Mensagem Padrao
	aAdd(aSays, "Este programa tem como objetivo ajustar a base de dados afetada pela não-conformidade" )
	aAdd(aSays, "identificada nº "+Alltrim(Str(nBOPS))+"." + " da integração Protheus x RM Classis Net")
	aAdd(aSays, " ")
	aAdd(aSays, "O processamento da correçao pode levar alguns minutos.")
endif

if !Empty(cPerg)
	lPerg := .F.
	aAdd(aButtons, { 5, .T., { || lPerg := Pergunte(cPerg,.T.) }})
endif
aAdd(aButtons, { 1, .T., { || nOpc := if( lPerg .or. Pergunte(cPerg,.T.), 1, 2 ), if( nOpc == 1, FechaBatch(), nil ) }})
aAdd(aButtons, { 2, .T., { || FechaBatch() }})

FormBatch("Ajuste de base de dados", aSays, aButtons)

if nOpc == 1
	Processa( {|| RunFix( nBOPS, bRun ) }, "Ajuste de base de dados" )
endif

Return

//
// RunFIX
//
Static Function RunFix( nBOPS, bRun )
Local aEmpOk	:= {}
Local cNomeArq	:= "FIX"+Alltrim(Str(nBOPS))
Local cExtArq	:= ".##R"
Local nRecSM0	:= 0

Private cLogFile

Set Dele On

// Faz o laco de repeticao para cada empresa do sistema
ProcRegua( SM0->( RecCount() ) )
SM0->( dbGotop() )

while SM0->( !eof() )
	IncProc( "Processando empresa "+SM0->M0_CODIGO+", filial "+SM0->M0_CODFIL )
	
	// Verifica se a empresa ja foi processada (em caso de tabelas compartilhadas)
	if SM0->( Deleted() ) .or. aScan( aEmpOk, SM0->M0_CODIGO ) > 0 .or. SM0->M0_CODIGO == "99"
		SM0->( dbSkip() )
		loop
	endif
	
	RPCSetType(3)
	RPCSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )
	lMsFinalAuto := .F.
	
	cLogFile	:= __RelDir + cNomeArq + cExtArq
	FixLog( cLogFile, "Iniciando processamento na empresa "+SM0->M0_CODIGO+", filial "+SM0->M0_CODFIL+"." )
	
	// Se a tabela JC7 for compartilhada, efetua somente uma vez por empresa
	// se estiver exclusiva, efetua o processo para cada filial
	SX2->( dbSetOrder(1) )
	if SX2->( dbSeek("JC7") .and. Upper(X2_MODO) == "C" )
		aAdd( aEmpOk, SM0->M0_CODIGO )
	endif
	
	// Executa a correção para a empresa/filial
	Eval( bRun )
	
	FixLog( cLogFile, "Fim do processamento na empresa "+SM0->M0_CODIGO+", filial "+SM0->M0_CODFIL+"." )
	
	nRecSM0 := SM0->( Recno() )
	RPCClearEnv()
	
	if Select("SM0") == 0
		OpenSm0()
		SM0->( dbGoTo(nRecSM0) )
	endif
	
	SM0->( dbSkip() )
end

FixLog( cLogFile, "Processamento concluído." )

MsgAlert( "Programa de correçao finalizado!"+Chr(13)+Chr(10)+"Consulte o arquivo '"+cLogFile+"' para maiores detalhes." )

Return

//
// OpenSM0
//
Static Function OpenSM0()

Local lOpen := .F.
Local nLoop := 0

For nLoop := 1 To 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .T., .T. )
	If !Empty( Select( "SM0" ) )
		lOpen := .T.
		dbSetIndex("SIGAMAT.IND")
		Exit
	EndIf
	Sleep( 500 )
Next nLoop

If !lOpen
	Aviso( "Atencao !", "Nao foi possivel a abertura da tabela de empresas!", { "Ok" }, 2 )
EndIf

Return lOpen

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³_UpdConstrºAutor  ³Cesar A. Bianchi    º Data ³  17/02/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Habilita ou Desabilita as CONSTRAINS de uma ou mais tabelas º±±
±±º          ³passadas atraves do parametro aTables.                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºObservac. ³Esta funcao deve ser chamada apos a execucao da funcao      º±±
±±º          ³_IntRMTpCon Conexoes com as bases de dados Corpore x Protheusº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ lEnable: 												  º±±
±±º          ³      .T. - Ativa a Constraint. 	                          º±±
±±º          ³		.F. - Desativa a Constraint.						  º±±
±±º          ³ aTables:													  º±±
±±º          ³		[x] - Nome das tabelas a habili/desabilitar           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Logico:													  º±±
±±º          ³		.T. - Funcao executada com sucesso.					  º±±
±±º          ³		.F. - Funcao encontrou falhas durante o processamento.º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus RM sistemas                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function _UpdConstr(lEnable,aTables,nAmbCLASSIS,nAmbTop)
Local nI		:= 0 
Local lRet		:= .F.
Local cQuery 	:= ""
Local lOracle	:= "ORACLE" $ Upper(TCGetDB())
Default aTables := {}
Default lEnable := .T.


For nI := 1 to len(aTables)
	if TcCanOpen(aTables[nI])
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a operacao eh de ativacao ou desativacao da constraint³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		if lEnable
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Habilita as contraints³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			if lOracle
				cQuery := "ALTER TABLE " + aTables[nI] + " ENABLE ALL CONSTRAINT "
			else
			    cQuery := "ALTER TABLE " + aTables[nI] + " CHECK CONSTRAINT ALL "
			endif
		else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Desabilita as contraints³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			if lOracle
			    cQuery := "ALTER TABLE " + aTables[nI] + " DISABLE ALL CONSTRAINT "
			else
				cQuery := "ALTER TABLE " + aTables[nI] + " NOCHECK CONSTRAINT ALL "
			endif				
		endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ativa a conexao do top com o banco Corpore³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TCSetConn(nAmbCLASSIS)	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Executa no banco³
	 	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if !Empty(cQuery) .and. TcCanOpen(aTables[nI])
			TcSqlExec(cQuery)
			lRet := .T.
		else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Em caso de erro aborta a operacao para controle do lRet³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Return .F.
		endif
	endif
Next nI

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FixLog    ºAutor  ³Cesar A. Bianchi    º Data ³  27/11/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera arquivo de Log. Funcao eh clone da AcaLog.             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³Aca150Log ( ExpC1, ExpC2 )                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1 - Path e nome do arquivo para gerar o log             º±±
±±º          ³ExpC2 - Texto a ser gravado no arquivo de log.              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FIX DA INTEGRACAO PROTHEUS X CLASSIS NET                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FixLog( cArquivo, cTexto )
Local nHdl 		:= 0

If !File(cArquivo)
	nHdl := FCreate(cArquivo)
Else
	nHdl := FOpen(cArquivo, FO_READWRITE)
Endif
FSeek(nHdl,0,FS_END)
cTexto := dtoc(date())+" "+Time()+ ' - ' + cTexto + Chr(13)+Chr(10)
FWrite(nHdl, cTexto, Len(cTexto))
FClose(nHdl)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FIX_INT01 ºAutor  ³Cesar A. Bianchi    º Data ³  01/20/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza a correcao dos campos A1_MSALDO, A1_SALFIN,         º±±
±±º          ³A1_SALDUP, A1_SALDUPM, A1_SALFINM.                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus GE x Classis Net                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FIX_INT01()
FixWindow( 01, {|| INT01Go() } )
Return

Static Function INT01go()
Local cQuery  := ""

dbSelectArea('SA1')
SA1->(dbSetOrder(1))
SA1->(dbGoTop())
ProcRegua(SA1->(RecCount()))

While SA1->(!Eof())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem os valores de A1_MSALDO, A1_SALDUP E A1_SALDUPM³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " SELECT ISNULL (MAX(SE1.E1_SALDO),0) MSALDO, ISNULL (SUM(SE1.E1_SALDO),0) SALDUP FROM "
	cQuery += retsqlname('SE1') + " SE1, "  + retsqlname('SA1') + " SA1 "
	cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial('SE1') + "'"
	cQuery += " 	AND SE1.E1_STATUS <> 'B' "
	cQuery += " 	AND SE1.E1_CLIENTE = '" + SA1->A1_COD + "'"
	cQuery += "		AND SE1.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem os valores de A1_SALFIN e A1_SALFINM³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " SELECT ISNULL (MAX(SE1.E1_SALDO),0) SALFIN FROM " 
	cQuery += retsqlname('SE1') + " SE1, " + retsqlname('SES') + " SES "
	cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial('SE1') + "'"
	cQuery += " 	AND SES.ES_FILIAL = '" + xFilial('SES') + "'"
	cQuery += " 	AND SE1.E1_STATUS <> 'B' "
	cQuery += " 	AND SE1.E1_CLIENTE = '" + SA1->A1_COD + "'"
	cQuery += "	    AND SE1.E1_TIPO = SES.ES_TIPO "
	cQuery += " 	AND SES.ES_SALDUP  = '2' "
	cQuery += "		AND SE1.D_E_L_E_T_ = ' ' "
	cQuery += "		AND SES.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .F.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza os campos com os valores obtidos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock('SA1',.F.)
	SA1->A1_MSALDO  := TCQ->MSALDO
	SA1->A1_SALFIN  := QRY->SALFIN
	SA1->A1_SALFINM := QRY->SALFIN
	SA1->A1_SALDUP  := TCQ->SALDUP
	SA1->A1_SALDUPM := TCQ->SALDUP
	SA1->(msUnlock())
	SA1->(dbSkip())
	IncProc('Corigindo o Cliente Numero:' + alltrim(SA1->A1_COD)+ " " + alltrim(SA1->A1_NOME))
	FixLog(cLogFile,'Corigindo o Cliente Numero:' + alltrim(SA1->A1_COD)+ " " + alltrim(SA1->A1_NOME))
EndDo

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FIX_INT02 ºAutor  ³Cesar A. Bianchi    º Data ³  01/20/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza a correcao dos campos CNABSTATUS para os titulos da º±±
±±º          ³SE1 que possuem o campo E1_NUMBOR alimentado.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus GE x Classis Net                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FIXINT02()
FixWindow( 02, {|| INT02Go() } )
Return

Static Function INT02go()
Local lStart   := .F.
Local aTit := {}
Local cQuery   := "" 
Local nI := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estabelece comunicacao com as bases de dados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lStart := _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se tudo ok com as conexoes, inicia a FIX³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lStart
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registra as bases utilizadas no arquivo de log³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FixLog(cLogFile,'Base de Dados utilizada pelo Protheus: ' + alltrim(cTopAlias))
	FixLog(cLogFile,'Base de Dados utilizada pelo CorporeRM: '+ alltrim(cBaseRM))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ativa a base do PROTHEUS ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetConn(nAmbTOP)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe o campo necessario E1_IDLAN³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea('SE1')
	SE1->(dbSetOrder(1))
	if SE1->(FieldPos('E1_IDLAN')) > 0	                                 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Varre a SE1 coletando a chave dos titulos que possuem o campo E1_NUMBOR alimentado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := "SELECT SE1.E1_IDLAN FROM " + retsqlname('SE1') + " SE1 "
		cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial('SE1') + "'"
		cQuery += " 	AND SE1.E1_NUMBOR <> ' ' "
		cQuery += " 	AND SE1.E1_IDLAN <> ' ' "
		cQuery += " 	AND SE1.D_E_L_E_T_ = ' ' "
		cQuery += " ORDER BY SE1.R_E_C_N_O_ ASC "
		cQuery := ChangeQuery(cQuery)
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)
        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Adiciona no array aTit³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While TCQ->(!Eof())
			aAdd(aTit,TCQ->E1_IDLAN)
			TCQ->(dbSkip())
		EndDo
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Fecha a area e Ativa a Base do CorporeRM³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TCQ->(dbCloseArea())
		TCSetConn(nAmbCLASSIS)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Para cada titulo presente no array aTit, atualza a FLAN - CNASTATUS com '1'³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nI := 1 to len(aTit)
			cQuery := " UPDATE FLAN SET CNABSTATUS = '1' WHERE IDLAN = " + alltrim(str(aTit[nI]))
			TcSqlExec(cQuery) 
			FixLog(cLogFile,'Titulo IDLAN: ' + alltrim(str(aTit[nI])) + ' atualizado com sucesso.')	
		Next nI
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Reativa a base do Protheus para encerrar a rotina³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		TCSetConn(nAmbTOP)
	else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Registra em log que nao encontrou E1_IDLAN³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FixLog(cLogFile,'Campo obrigatorio E1_IDLAN não encontrado na tabela '+retsqlname('SE1')+'. Processo abortado')
	endif
endif

if lStart
	TCUNLINK(nAmbCLASSIS) // Finaliza a conexao com o ambiente RM Classis Net (RM Sistemas) [nAmbCLASSIS]
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ativa a base do PROTHEUS ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TCSetConn(nAmbTOP)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FIX_INT03 ºAutor  ³Cesar A. Bianchi    º Data ³  30/01/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza a sincronizacao entre SE1 e SE5 para clientes que   º±±
±±º          ³utilizam a integração Protheus x Classis NET. 			  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus GE x Classis Net                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FIXINT03()
FixWindow( 03, {|| INT03Go() } )
Return

Static Function INT03go()
Local cQuery := ""

//if MsgYesNo('Tem certeza que deseja executar o reprocessamento dos arquivos do financeiro para ambientes que possuam a integração Protheus x Classis NET na empresa: ' + SM0->M0_CODIGO + ' Filial: ' + SM0->M0_CODFIL + ' ? Este processo pode levar varios minutos para ser concluído, dependento do tamanho da base de dados. Certifique-se de que o backup da base de dados tenha sido executado com sucesso. Este processo é irreversível. Deseja continuar ?')
			  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seleciona os registros da SE1 que possuem origem no Classis NET e nao tenha SE5 associada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " SELECT DISTINCT SE1.E1_FILIAL, SE1.E1_NUM, SE1.E1_PREFIXO, SE1.E1_PARCELA, SE1.E1_TIPO, SE1.E1_CLIENTE, SE1.E1_LOJA, "
	cQuery += " SE1.E1_MOEDA, SE1.E1_DESCONT, SE1.E1_JUROS, SE1.E1_MULTA, SE1.E1_CORREC, SE1.E1_VALLIQ, SE1.E1_BAIXA, "
	cQuery += " SE1.E1_NATUREZ, SE1.E1_PORTADO, SE1.E1_AGEDEP, SE1.E1_CONTA, SE1.E1_NOMCLI, SE1.E1_SITUACA, "
	cQuery += " SE1.E1_PREFIXO+SE1.E1_NUM+SE1.E1_PARCELA+SE1.E1_TIPO KEYSE1 "
	cQuery += " FROM " + retsqlname('SE1') + " SE1, " + retsqlname('SE5') + " SE5 "
	cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial('SE1') + "'"
	cQuery += " 	AND SE5.E5_FILIAL = '" + xFilial('SE5') + "'"
	cQuery += "		AND SE1.E1_ORIGEM = 'S' "
	cQuery += " 	AND SE1.E1_STATUS = 'B' "
	cQuery += " 	AND SE1.E1_PREFIXO+SE1.E1_NUM+SE1.E1_PARCELA+SE1.E1_TIPO <> SE5.E5_PREFIXO+SE5.E5_NUMERO+SE5.E5_PARCELA+SE5.E5_TIPO "
	cQuery += " 	AND SE1.D_E_L_E_T_ = ' ' "
	cQuery += " 	AND SE5.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Para cada registro encontrado, cria a SE5³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While TCQ->(!Eof())
     	Reclock("SE5",.T.)
		SE5->E5_FILIAL := TCQ->E1_FILIAL
		SE5->E5_NUMERO := TCQ->E1_NUM
		SE5->E5_PREFIXO:= TCQ->E1_PREFIXO
		SE5->E5_PARCELA:= TCQ->E1_PARCELA
		SE5->E5_TIPO   := TCQ->E1_TIPO
		SE5->E5_CLIFOR := TCQ->E1_CLIENTE
		SE5->E5_LOJA   := TCQ->E1_LOJA
		SE5->E5_RECPAG := "R"
		SE5->E5_VALOR  := TCQ->E1_VALLIQ
		SE5->E5_VLMOED2:= xMoeda(SE5->E5_VALOR,1,TCQ->E1_MOEDA,TCQ->E1_BAIXA)
		SE5->E5_DATA   := STOD(TCQ->E1_BAIXA)
		SE5->E5_DTDIGIT:= STOD(TCQ->E1_BAIXA)
		SE5->E5_NATUREZ:= TCQ->E1_NATUREZ
		SE5->E5_BANCO  := TCQ->E1_PORTADO
		SE5->E5_AGENCIA:= TCQ->E1_AGEDEP
		SE5->E5_CONTA  := TCQ->E1_CONTA
		SE5->E5_BENEF  := TCQ->E1_NOMCLI
		SE5->E5_HISTOR := "Valor recebido s/ Titulo"
		SE5->E5_TIPODOC:= iif(TCQ->E1_SITUACA $ "27","V2","VL")
		SE5->E5_MOTBX  := "NOR"
		SE5->E5_DTDISPO	:= SE5->E5_DATA
		SE5->E5_VLJUROS	:= TCQ->E1_JUROS
		SE5->E5_VLMULTA	:= TCQ->E1_MULTA
		SE5->E5_VLCORRE	:= TCQ->E1_CORREC
		SE5->E5_VLDESCO	:= TCQ->E1_DESCONT
		SE5->(MsUnlock())
		FixLog(cLogFile,'Criado registro na SE5 para o Título: '+TCQ->KEYSE1)
		TCQ->(dbSkip())
	EndDo
	TCQ->(dbCloseArea())
//else
//	FixLog(cLogFile,'Cancelado pelo usuário')
//endif

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FIXINT04  ºAutor  ³Cesar A. Bianchi    º Data ³  16/02/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza a correcao do cadastro de contas bancarias, acrescenº±±
±±º          ³tando o digito ao numero da conta bancaria.                 º±±
±±º          ³Esta fix trabalha considerando que o digito da conta esta   º±±
±±º          ³gravado no campo DIGCONTA da tabela FCONTA, conforme era o  º±±
±±º          ³modelo de operacao da procedure pr_ContaCaixa antes da data º±±
±±º          ³de 16/02/2009. Apos sua execucao o campo DIGCONTA sera limpoº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºObservacao³Esta fix depende OBRIGATORIAMENTE q integridade referencial º±±
±±º          ³(constraints) do SGDB esteja desabilitada para o banco de daº±±
±±º          ³dos do ClassisNET. Esta operacao esta sendo realizada atra- º±±
±±º          ³ves da funcao _UpdConstr()		   	  					  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus GE x Classis Net                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FIXINT04()
FixWindow( 04, {|| INT04Go() } )
Return

Static Function INT04go()
Local cQuery    := ""
Local cCodBco	:= ""
Local cCodAge	:= ""
Local cCodCon	:= ""
Local cCodDig	:= ""
Local cCodCol	:= substr(SM0->M0_CODIGO,2,2)
Local aTables	:= {}
Local lLinkOk 	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define as tabelas que terao constrains habilitadas/desabilitadas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aTables,"FCXA")
aAdd(aTables,"FCONTA")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estabelece comunicacao com as bases de dados e desabilita as constraints ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lLinkOk := _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)

if lLinkOk .and. _UpdConstr(.F.,aTables)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seta a conexao do TopConnect com o banco do CorporeRM³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetConn(nAmbCLASSIS)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seleciona todas as contas existentes na FCONTA³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := "SELECT NUMBANCO, NUMAGENCIA, NROCONTA, DIGCONTA FROM FCONTA "
	cQuery += "WHERE CODCOLIGADA = '" + cCodCol + "'"
	cQuery += " 	AND DIGCONTA IS NOT NULL "
	cQuery += " 	AND DIGCONTA <> '' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)
    
	While TCQ->(!Eof())
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Coleta os codigos de Banco-Agencia-Conta-Digito e		³
		//³Trata as variaveis para que nenhuma esteja com valor NULL³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cCodBco := iif(TCQ->NUMBANCO 	== nil	,""	,TCQ->NUMBANCO 		)
		cCodAge := iif(TCQ->NUMAGENCIA 	== nil	,""	,TCQ->NUMAGENCIA	)
		cCodCon := iif(TCQ->NROCONTA 	== nil	,""	,TCQ->NROCONTA		)
		cCodDig := iif(TCQ->DIGCONTA 	== nil	,""	,TCQ->DIGCONTA		)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Corrige as evidencias caso nada esteja vazio³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		if !Empty(cCodBco) .and. !Empty(cCodAge) .and. !Empty(cCodCon) .and. !Empty(cCodDig)
			BEGIN TRANSACTION

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Corrige todas as evidencias da FCONTA³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cQuery := "UPDATE FCONTA SET "
			cQuery += " NROCONTA = '" + alltrim(cCodCon) +  alltrim(cCodDig) + "'"
			cQuery += " , DIGCONTA = '' "      					//limpa o digito da conta
			cQuery += " WHERE NUMBANCO = '" + cCodBco + "'"
			cQuery += " 	AND NUMAGENCIA = '" + cCodAge + "'"
			cQuery += " 	AND NROCONTA = '" + cCodCon + "'"
			cQuery += " 	AND CODCOLIGADA = '" + cCodCol + "'"
			TcSqlExec(cQuery)
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Corrige todas as evidencias da FCXA³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cQuery := "UPDATE FCXA SET NROCONTA = '" + alltrim(cCodCon) +  alltrim(cCodDig) + "'"
			cQuery += " WHERE NUMBANCO = '" + cCodBco + "'"
			cQuery += " 	AND NUMAGENCIA = '" + cCodAge + "'"
			cQuery += " 	AND NROCONTA = '" + cCodCon + "'"
			cQuery += " 	AND CODCOLIGADA = '" + cCodCol + "'"
			TcSqlExec(cQuery)
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Seta a conexao do TopConnect com o banco do MProtheus³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			TCSetConn(nAmbTOP)
            
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Corrige todas as evidencias da INT_TITULO³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ          
            //::Titulos que ainda nao estao na SE1
            cQuery := "UPDATE INT_TITULO "  
			cQuery += " SET TIT_CONTABCO = '" + alltrim(cCodCon) +  alltrim(cCodDig) + "'"
			cQuery += "	FROM INT_TITULO, " + retsqlname('SE1') 
			cQuery += " WHERE TIT_BANCO = '" + cCodBco + "'"
			cQuery += " 	AND TIT_AGENCIA = '" + cCodAge + "'"
			cQuery += " 	AND TIT_CONTABCO = '" + cCodCon + "'"
			cQuery += " 	AND TIT_COLIGADA = '" + cCodCol + "'"
			cQuery += " 	AND TIT_IDLAN <> E1_IDLAN "
			cQuery += " 	AND E1_FILIAL = '" + xFilial('SE1')  + "'"
			cQuery += " 	AND D_E_L_E_T_ = ' ' "
			TcSqlExec(cQuery)
			//::Titulos que estao na SE1 EM ABERTO
			cQuery := "UPDATE INT_TITULO "
			cQuery += " SET TIT_CONTABCO = '" + alltrim(cCodCon) +  alltrim(cCodDig) + "'"
			cQuery += "	FROM INT_TITULO, " + retsqlname('SE1') 
			cQuery += " WHERE TIT_BANCO = '" + cCodBco + "'"
			cQuery += " 	AND TIT_AGENCIA = '" + cCodAge + "'"
			cQuery += " 	AND TIT_CONTABCO = '" + cCodCon + "'"
			cQuery += " 	AND TIT_COLIGADA = '" + cCodCol + "'"
			cQuery += " 	AND TIT_IDLAN = E1_IDLAN "
			cQuery += " 	AND E1_FILIAL = '" + xFilial('SE1') + "'"
			cQuery += " 	AND E1_STATUS = 'A' "
			cQuery += " 	AND D_E_L_E_T_ = ' ' "
			TcSqlExec(cQuery)
 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Corrige todas as evidencias da SE1 - titulos em aberto³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cQuery := "UPDATE " + retsqlname('SE1') + " SET E1_CONTA = '" + alltrim(cCodCon) +  alltrim(cCodDig) + "'"
			cQuery += " WHERE E1_FILIAL = '" + xFilial('SE1') + "'"
			cQuery += " 	AND E1_PORTADO = '" + cCodBco + "'"
			cQuery += " 	AND E1_AGEDEP = '" + cCodAge + "'"
			cQuery += " 	AND E1_CONTA = '" + cCodCon + "'"
			cQuery += " 	AND E1_STATUS = 'A' "
		 	cQuery += " 	AND D_E_L_E_T_ = ' ' "
			TcSqlExec(cQuery)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Retorna a conexao do TopConnect com o banco do CorporeRM³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TCSetConn(nAmbCLASSIS)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Registra em Log³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FixLog(cLogFile,'Banco: ' + alltrim(cCodBco) + ' Agencia: '+alltrim(cCodAge)+' Conta: '+alltrim(cCodCon)+alltrim(cCodDig)+ ' corrigido com sucesso.')
			
			END TRANSACTION
		endif
		TCQ->(dbSkip())
	EndDo
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Reabilita as constraints³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_UpdConstr(.T.,aTables)

if lLinkOk
	TCUNLINK(nAmbCLASSIS) // Finaliza a conexao com o ambiente RM Classis Net (RM Sistemas) [nAmbCLASSIS]
endif

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FIXINT05  ºAutor  ³Cesar A. Bianchi    º Data ³  18/02/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza a exclusao do titulo no CorporeRM para os titulos q º±±
±±º          ³estao excluidos na SE1 e presentes na FLAN, alem da INT_TITUº±±
±±º          ³Realiza a exclusao atraves da procedure pr_ContasReceber.	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus GE x Classis Net                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FIXINT05()
FixWindow( 05, {|| INT05Go() } )
Return

Static Function INT05go()
Local cQuery  := ""
Local cBcoPr  := ""
Local cBcoRm  := ""
Local cCodCol := substr(SM0->M0_CODIGO,2,2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Coleta o nome da base do CorporeRM³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := " SELECT INT_ALIAS NOME FROM INT_ALIASBD "
cQuery += " WHERE INT_SISTEMA = 'RM' "
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)
cBcoRm := alltrim(TCQ->NOME)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Coleta o nome da base do Protheus ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := " SELECT INT_ALIAS NOME FROM INT_ALIASBD "
cQuery += " WHERE INT_SISTEMA = 'PR' "
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)
cBcoPr := alltrim(TCQ->NOME)

if !Empty(cBcoPr) .and. !Empty(cBcoRm) 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seleciona os titulos que:                    ³
	//³Estao excluidos na SE1 e,                    ³
	//³Presentes na FLAN e,                         ³
	//³Presentes na INT_TITULO com status import '2'³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " SELECT SE1.* "
	cQuery += " FROM " + cBcoPr + ".dbo." + retsqlname('SE1') + " SE1, "
	cQuery += cBcoPr + ".dbo.INT_TITULO TIT, "
	cQuery += cBcoRm + ".dbo.FLAN FLAN "
	cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial('SE1') + "'"
	cQuery += " 	AND TIT.TIT_COLIGADA = '" + cCodCol + "'"
	cQuery += " 	AND FLAN.CODCOLIGADA = '" + cCodCol + "'"
	cQuery += " 	AND SE1.E1_IDLAN = FLAN.IDLAN "
	cQuery += " 	AND SE1.E1_IDLAN = TIT.TIT_IDLAN "
	cQuery += " 	AND TIT.TIT_STATUSIMPORT = '2' "
	cQuery += " 	AND SE1.D_E_L_E_T_ = '*' "           //SOMENTE DELETADOS.
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Para cada titulo encontrado, exclui do Corpore, conforme operacao da pr_ContasReceberMAN em exclusao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While TCQ->(!Eof())
		ClsExcTit(TCQ->R_E_C_N_O_,'1','FIX05')		
		FixLog(cLogFile,'Titulo IDLAN: #'+alltrim(STR(TCQ->E1_IDLAN))+ "# processado." )
		TCQ->(dbSkip())
		
	Enddo
else
	FixLog(cLogFile,'Não foi possível localizar os nomes das databases do Protheus e do CorporeRM')
endif

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FIXINT06  ºAutor  ³Cesar A. Bianchi    º Data ³  11/03/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza a correcao do campo A1_MSBLQL alimentado incorreta- º±±
±±º          ³mente para os clientes que utilizam a integracao Protheus x º±±
±±º          ³CorporeRM e ambiente Oracle                             	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus GE x Classis Net                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FIXINT06()
FixWindow( 06, {|| INT06Go() } )
Return

Static Function INT06go()
Local cQuery  := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona todos os clientes importados para o protheus:  ³
//³ 1 - Com origem no Classis Net.							³
//³ 2 - Presentes na INT_CLIENTE.							³
//³ 3 - Bloqueados atraves do campo A1_MSBLQL				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT SA1.A1_COD CODIGO, SA1.R_E_C_N_O_ RECN FROM " + retsqlname('SA1') + " SA1, INT_CLIENTE INT "
cQuery += " WHERE SA1.A1_FILIAL = '" + xFilial('SA1') + "'"
cQuery += " 	AND INT.CLI_COLIGADA = '" + substr(SM0->M0_CODIGO,2,1) + "'"
cQuery += " 	AND SA1.A1_COD = INT.CLI_CODIGO "
cQuery += " 	AND SA1.A1_MSBLQL = '1' "
cQuery += " 	AND SA1.D_E_L_E_T_ <> '*' "
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Para cada registro encontrado, define a AI_MSBLQL como '2'³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SA1')
SA1->(dbSetOrder(1))
While TCQ->(!Eof())
	if SA1->(dbSeek(xFilial('SA1')+TCQ->CODIGO))
		RecLock('SA1',.F.)
		SA1->A1_MSBLQL := '2'
		SA1->(msUnlock())
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Registra em log³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FixLog(cLogFile,'Cliente nro: '+ alltrim(TCQ->CODIGO) +' revertido com sucesso. A1_MSBLQL = 2')
	endif
	TCQ->(dbSkip())
EndDo

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FIXINT07  ºAutor  ³Cesar A. Bianchi    º Data ³  12/03/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza a alimentacao do campo E1_EMIS1 nao preenchido ante-º±±
±±º          ³riormente para os clientes que utilizam a integracao Prothe-º±±
±±º          ³us x CorporeRM e ambiente Oracle                        	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus GE x Classis Net                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FIXINT07()
FixWindow( 07, {|| INT07Go() } )
Return

Static Function INT07go()
Local cQuery := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona todos os titulos da SE1 que estao com o campo ³
//³E1_EMIS1 em branco e foram originados pelo CorporeRm    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := " SELECT SE1.E1_EMISSAO DTEMISSAO, SE1.R_E_C_N_O_ RECN, SE1.E1_IDLAN E1_IDLAN FROM " 
cQuery += retsqlname('SE1') + " SE1, INT_TITULO INT "
cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial('SE1') + "'"
cQuery += " 	AND SE1.E1_EMIS1 = ' ' "
cQuery += " 	AND SE1.E1_IDLAN = INT.TIT_IDLAN "
cQuery += " 	AND SE1.D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Corrige o campo E1_EMIS1 alimentando-o com o conteudo em E1_EMISSAO³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SE1')
SE1->(dbSetOrder(1))
While TCQ->(!Eof())
	SE1->(dbGoTo(TCQ->RECN))
	RecLock('SE1',.F.)
	SE1->E1_EMIS1 := SE1->E1_EMISSAO
	SE1->(msUnlock())
                     
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registra em log³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FixLog(cLogFile,'Titulo IDLAN Nro: '+ alltrim(TCQ->E1_IDLAN) +' corrigido com sucesso. E1_EMIS1 = '+alltrim(TCQ->DTEMISSAO))
	
	TCQ->(dbSkip())
EndDo

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FIXINT08  ºAutor  ³Microsiga           º Data ³  30/03/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza a sincronizacao da tabela INT_ALUNO                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus GE x Classis Net                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FIXINT08()
FixWindow( 08, {|| INT08Go() } )
Return

Static Function INT08go()
Local cQuery := ""
Local lLinkOk := .F.
Local nAmbTOP := 0
Local nAmbCLASSIS := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica a conexão com as bases de dados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lLinkOk := _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)
if lLinkOk
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seta a conexao do top com a base do RM³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetConn(nAmbCLASSIS)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seleciona os alunos a importar³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " SELECT DISTINCT SAL.CODCOLIGADA CODCOLIGADA, SAL.CODPESSOA CODPESSOA, SAL.RA NUMRA, PPE.NOME NOME, "
	cQuery += " SAL.CODCFO CODCFO, SAL.CODTIPOCURSO CODTIPOCURSO "
	cQuery += " FROM SALUNO SAL, PPESSOA PPE "
	cQuery += " WHERE SAL.CODPESSOA = PPE.CODIGO "
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)
	                      
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seta a conexao do top com a base do Protheus³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetConn(nAmbTOP)	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava os registros na INT_ALUNO³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !TCQ->(Eof())
		cQuery := " INSERT INTO INT_ALUNO(ALU_COLIGADA,ALU_CODPESSOA,ALU_NUMRA,ALU_NOME,ALU_CODCFO) 
		cQuery += " VALUES("
		cQuery += alltrim(str(TCQ->CODCOLIGADA)) + ","
		cQuery += alltrim(str(TCQ->CODPESSOA)) + ","  
		cQuery += "'" + alltrim(TCQ->NUMRA) + "',"
		cQuery += "'" + alltrim(TCQ->NOME) + "',"
		cQuery += "'" + alltrim(TCQ->CODCFO) + "')"
		if TcSqlExec(cQuery) < 0
			Conout( TcSqlError() ) //Retornando erro durante a criação (no caso de haver um)
		else
			conout('Importado o aluno:' + alltrim(TCQ->NOME))
		endif
		TCQ->(dbSkip())
	EndDo
endif
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FIXINT09  ºAutor  ³Cesar e Alberto D   º Data ³  04/05/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza o ajuste do tamanho do campo CODCFO                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus GE x Classis Net                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FIXINT09()
FixWindow( 09, {|| INT09Go() } )
Return

Static Function INT09go()
Local cQuery := ""
Local nAmbTop := 0         
Local nAmbClassis := 0
Local cAux := ""


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica a conexão com as bases de dados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ativa a conexao com a base do Corpore³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetConn(nAmbCLASSIS)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta as queries para trazer os nomes das tabelas que tenham o campo CODCFO³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cQuery := "select distinct 'select '''+CHILDTABLE+''' TABELA from '+ CHILDTABLE +' "
	cQuery += "	where CODCFO is not null group by CODCFO having count(*) > 0 UNION ' CMD "
	cQuery += " from GLINKSREL "
	cQuery += " where MASTERTABLE = 'FCFO'"
	cQuery += " and CHILDTABLE in ( select obj.name  "
	cQuery += "   from syscolumns col, sysobjects obj "
	cQuery += " 		 where col.name = 'CODCFO' "
	cQuery += "					   and col.id = obj.id )
	cQuery += " UNION "
	cQuery += " SELECT ' select ''FCFO'' TABELA from FCFO where CODCFO is not null "
	cQuery += " group by CODCFO having count(*) > 0 ' CMD "
	cQuery += " ORDER BY CMD DESC	"
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca o nome de todas as tabelas que tenham o campo "CODCFO"³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cAux := ""	
	While TCQ->(!Eof())
		cAux += TCQ->CMD + chr(13) + chr(10)
		TCQ->(dbSkip())	
	EndDo
	cQuery := cAux
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Desabilita as constraints de todas as tabelas localizadas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCQ->(dbGoTop())
	While TCQ->(!Eof())
		cQuery := " ALTER TABLE " + alltrim(TCQ->TABELA) + " NOCHECK CONSTRAINT ALL "
		FixLog(cLogFile,cQuery)
		if TcSqlExec(cQuery) < 0
			conout(TcSqlError())
			FixLog(cLogFile,TcSqlError())
		endif
		TCQ->(dbSkip())	
	EndDo	  
	TcSqlExec("ALTER TABLE EALUNOS NOCHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE PFMOVTOMADOR NOCHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE MPRJ NOCHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE PLANCFINANC NOCHECK CONSTRAINT ALL")		 
	TcSqlExec("ALTER TABLE DLAFTRANSP NOCHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE IBEM NOCHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE HPROSPECT NOCHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE TWCORCAMENTO NOCHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE TTMV NOCHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE TMOVTRANSP NOCHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE PFRATEIOTOMADOR NOCHECK CONSTRAINT ALL")

		 	                    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria um Bkp da FCFO³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " SELECT * INTO BKP1_FCFO FROM FCFO "
	FixLog(cLogFile,cQuery)
	if TcSqlExec(cQuery) < 0
		conout(TcSqlError())
		FixLog(cLogFile,TcSqlError())
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicia o Update³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCQ->(dbGoTop())
	While TCQ->(!Eof())
		cQuery := " UPDATE " + TCQ->TABELA + " SET CODCFO = SUBSTRING(CODCFO,1,1) + SUBSTRING(CODCFO,(LEN(CODCFO)-4),6) "
		FixLog(cLogFile,cQuery)
		if TcSqlExec(cQuery) < 0
			conout(TcSqlError())
			FixLog(cLogFile,TcSqlError())
		else
			Conout("Atualizou a tabela: " + alltrim(  TCQ->TABELA  ))
		endif
		TCQ->(dbSkip())
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Re-Habilita  as constraints de todas as tabelas localizadas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCQ->(dbGoTop())
	While TCQ->(!Eof())
		cQuery := " ALTER TABLE " + alltrim(TCQ->TABELA) + " CHECK CONSTRAINT ALL "
		FixLog(cLogFile,cQuery)
		if TcSqlExec(cQuery) < 0
			conout(TcSqlError())
			FixLog(cLogFile,TcSqlError())
		endif
		TCQ->(dbSkip())	
	EndDo
	TcSqlExec("ALTER TABLE EALUNOS CHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE PFMOVTOMADOR CHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE MPRJ CHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE PLANCFINANC CHECK CONSTRAINT ALL")	
	TcSqlExec("ALTER TABLE DLAFTRANSP CHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE IBEM CHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE HPROSPECT CHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE TWCORCAMENTO CHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE TTMV CHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE TMOVTRANSP CHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE PFRATEIOTOMADOR CHECK CONSTRAINT ALL")
   

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ativa a conexao com a base do Protheus³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetConn(nAmbTop)		

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Fecha a conexao com a base do Corpore³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCUnlink(nAmbClassis)
	
endif

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FIXINT10  ºAutor  ³Cesar A. Bianchi    º Data ³  04/05/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza o re-cadastramento da FCFO, reescrevendo os dados daº±±
±±º          ³da CODCFO                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus GE x Classis Net                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FIXINT10()
FixWindow( 10, {|| INT10Go() } )
Return

Static Function INT10go()
Local cQuery := ""
Local nAmbTop := 0         
Local nAmbClassis := 0
Local cAux := ""


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica a conexão com as bases de dados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ativa a conexao com a base do Corpore³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetConn(nAmbCLASSIS)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria a tabela auxiliar FCFO_AUX³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if !TcCanOpen('FCFO_AUX')
	  	cQuery := "	CREATE TABLE [dbo].[FCFO_AUX] ( "
		cQuery += "    [CODCFO_OLD]           	varchar(6) NOT NULL, "
		cQuery += "    [CODCFO_ID]           	int IDENTITY(1,1) NOT NULL, "
		cQuery += "    [CODCOLIGADA]           	int int NOT NULL, "		
		cQuery += "    CONSTRAINT [PK_FCFO_AUX] PRIMARY KEY([CODCFO_ID]) "
		cQuery += " )"
		FixLog(cLogFile,cQuery)
		if TcSqlExec(cQuery) < 0
			conout(TcSqlError())
			FixLog(cLogFile,TcSqlError())
		endif
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Alimenta toda a FCFO_AUX, com os codigos presentes na FCFO³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " SELECT CODCFO, CODCOLIGADA FROM FCFO ORDER BY CODCFO "
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)
	
	While TCQ->(!Eof())
		cQuery := " INSERT INTO FCFO_AUX (CODCFO_OLD,CODCOLIGADA) "
		cQuery += " VALUES ('" + substr(TCQ->CODCFO,1,6) + "'," + alltrim(str(TCQ->CODCOLIGADA)) + " )"
		if TcSqlExec(cQuery) < 0
			conout(TcSqlError())
			FixLog(cLogFile,TcSqlError())
		else
			conout('Gravou o codigo: ' + substr(TCQ->CODCFO,1,6))
		endif		
		TCQ->(dbSkip())	
	Enddo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta as queries para trazer os nomes das tabelas que tenham o campo CODCFO³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cQuery := "select distinct 'select '''+CHILDTABLE+''' TABELA from '+ CHILDTABLE +' "
	cQuery += "	where CODCFO is not null group by CODCFO having count(*) > 0 UNION ' CMD "
	cQuery += " from GLINKSREL "
	cQuery += " where MASTERTABLE = 'FCFO'"
	cQuery += " and CHILDTABLE in ( select obj.name  "
	cQuery += "   from syscolumns col, sysobjects obj "
	cQuery += " 		 where col.name = 'CODCFO' "
	cQuery += "					   and col.id = obj.id )
	cQuery += " UNION "
	cQuery += " SELECT ' select ''FCFO'' TABELA from FCFO where CODCFO is not null "
	cQuery += " group by CODCFO having count(*) > 0 ' CMD "
	cQuery += " ORDER BY CMD DESC	"
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca o nome de todas as tabelas que tenham o campo "CODCFO"³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cAux := ""	
	While TCQ->(!Eof())
		cAux += TCQ->CMD + chr(13) + chr(10)
		TCQ->(dbSkip())	
	EndDo
	cQuery := cAux
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Desabilita as constraints de todas as tabelas localizadas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCQ->(dbGoTop())
	While TCQ->(!Eof())
		cQuery := " ALTER TABLE " + alltrim(TCQ->TABELA) + " NOCHECK CONSTRAINT ALL "
		FixLog(cLogFile,cQuery)
		if TcSqlExec(cQuery) < 0
			conout(TcSqlError())
			FixLog(cLogFile,TcSqlError())
		endif
		TCQ->(dbSkip())	
	EndDo	  
	TcSqlExec("ALTER TABLE EALUNOS NOCHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE PFMOVTOMADOR NOCHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE MPRJ NOCHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE PLANCFINANC NOCHECK CONSTRAINT ALL")		 
	TcSqlExec("ALTER TABLE DLAFTRANSP NOCHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE IBEM NOCHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE HPROSPECT NOCHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE TWCORCAMENTO NOCHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE TTMV NOCHECK CONSTRAINT ALL") 
	TcSqlExec("ALTER TABLE TMOVTRANSP NOCHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE PFRATEIOTOMADOR NOCHECK CONSTRAINT ALL")
		 		 	                    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria um Bkp da FCFO³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " SELECT * INTO BKP2_FCFO FROM FCFO "
	FixLog(cLogFile,cQuery)
	if TcSqlExec(cQuery) < 0
		conout(TcSqlError())
		FixLog(cLogFile,TcSqlError())
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicia o Update³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCQ->(dbGoTop())
	While TCQ->(!Eof())
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Executa a update para cada tabela que tenha CODFCO³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := " SELECT TABAUX.CODCFO_ID NOVO, TABAUX.CODCFO_OLD VELHO FROM FCFO_AUX TABAUX, " + alltrim(TCQ->TABELA) + " TABATU "
        cQuery += " WHERE TABAUX.CODCFO_OLD = TABATU.CODCFO "
		iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .T.)      
  
        While QRY->(!Eof())	
									
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Executa a update para cada registro da tabela corrente³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			cQuery := " UPDATE " + alltrim(TCQ->TABELA) + " SET CODCFO = '" + alltrim(str(QRY->NOVO)) + "'"
			cQuery += " WHERE CODCFO = '" + alltrim(QRY->VELHO) + "'"
			if TcSqlExec(cQuery) < 0
				conout(TcSqlError())
				FixLog(cLogFile,TcSqlError())
			endif        	
        	QRY->(dbSkip())
        EndDo
		TCQ->(dbSkip())			
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Re-Habilita  as constraints de todas as tabelas localizadas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCQ->(dbGoTop())
	While TCQ->(!Eof())
		cQuery := " ALTER TABLE " + alltrim(TCQ->TABELA) + " CHECK CONSTRAINT ALL "
		FixLog(cLogFile,cQuery)
		if TcSqlExec(cQuery) < 0
			conout(TcSqlError())
			FixLog(cLogFile,TcSqlError())
		endif
		TCQ->(dbSkip())	
	EndDo
	TcSqlExec("ALTER TABLE EALUNOS CHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE PFMOVTOMADOR CHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE MPRJ CHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE PLANCFINANC CHECK CONSTRAINT ALL")	
	TcSqlExec("ALTER TABLE DLAFTRANSP CHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE IBEM CHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE HPROSPECT CHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE TWCORCAMENTO CHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE TTMV CHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE TMOVTRANSP CHECK CONSTRAINT ALL")
	TcSqlExec("ALTER TABLE PFRATEIOTOMADOR CHECK CONSTRAINT ALL")
   

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ativa a conexao com a base do Protheus³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetConn(nAmbTop)		

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Fecha a conexao com a base do Corpore³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCUnlink(nAmbClassis)
endif

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FIXINT11 ºAutor  ³ Alberto Deviciente º Data ³ 08/Jun/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Corrige registros da tabela SCONTACORRENTE.                º±±
±±º          ³ Essa correcao eh necessaria devido mudanca no tratamento   º±±
±±º          ³da gravacao na tabela SCONTACORRENTE, em que agora somente  º±±
±±º          ³sera gravado na tabela SCONTACORRENTE registros de Debito e º±±
±±º          ³nao mais de Credito tambem como era gravado.                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus x RM Classis Net                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FIXINT11()
FixWindow( 11, {|| INT11Go() } )
Return

Static Function INT11go()
Local cQuery 	:= ""
Local cQryAlu 	:= ""
Local lLinkOk 	:= .F.
Local cEmpresa 	:= AllTrim(Str(Val(SM0->M0_CODIGO)))
Local cNatureza := "D" //Debito
Local cTipo  	:= "2" //Pagamento a menor
Local nIDSCC	:= 0
Local lNaoEncontr:= .T.
Local lMSSQL	:= "MSSQL"$Upper(TCGetDB())
Local lContinua := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe o campo E1_IDLAN na empresa em questao  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SE1')
if SE1->(FieldPos('E1_IDLAN')) == 0 //Se nao existir o campo na tabela, desconsidera o processamento
	FixLog(cLogFile," ********** Empresa/Filial Desconsiderada ********** ")
	Return
endif
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica a conexão com as bases de dados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lLinkOk := _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)
if lLinkOk
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seta a conexao do top com a base do Protheus³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetConn(nAmbTOP)
	
	//Seleciona todos os registros da tabela SE1 que sao originarios da integracao
	cQuery := "SELECT E1_IDLAN"
	cQuery += "  FROM "+RetSQLName("SE1")
	cQuery += " WHERE E1_IDLAN > 0"
	cQuery += "   AND D_E_L_E_T_  = ' '"
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"_QYR1", .F., .F.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seta a conexao do top com a base do RM³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetConn(nAmbCLASSIS)
	
	FixLog(cLogFile,"")
	FixLog(cLogFile,"---------- 1a. Parte - Inicio: Exclusao de registros da tabela SCONTACORRENTE ----------")
	
	//Exclui todos os registros da tabela SCONTACORRENTE cujo IDLAN se refere as parcelas que estao integradas entre Protheus e RM
	if _QYR1->( !EoF() )
		while _QYR1->( !EoF() )
			//Verifica se o registro existe antes de excluir, para documentar correto no arquivo de LOG os registros que serao efetivamente excluidos
			cQuery := "SELECT count(*) QTD FROM SCONTACORRENTE WHERE IDLAN = "+alltrim(str(_QYR1->E1_IDLAN))
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"_QYR4", .F., .F.)
			
			if _QYR4->QTD > 0
				cQuery := "DELETE FROM SCONTACORRENTE WHERE IDLAN = "+alltrim(str(_QYR1->E1_IDLAN))
				if TcSqlExec(cQuery) < 0
					MsgStop( TcSqlError() ) //Retorna o erro, caso ocorra
					conout( TcSqlError() )
				else
					FixLog(cLogFile,"Excluido o registro da tabela SCONTACORRENTE -> IDLAN = "+alltrim(str(_QYR1->E1_IDLAN)))
				endif
				lNaoEncontr := .F.
			endif
			_QYR4->( dbCloseArea() )
			_QYR1->( dbSkip() )
		end
	endif
	
	if lNaoEncontr
		FixLog(cLogFile,SPACE(10)+" ***** Nenhum registro encontrado para processamento. *****")
	endif
	
	FixLog(cLogFile,"---------- 1a. Parte - Fim: Exclusao de registros da tabela SCONTACORRENTE ----------")
	_QYR1->( dbCloseArea() )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seta a conexao do top com a base do Protheus³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetConn(nAmbTOP)
	
	//Seleciona apenas os registros que sofreram baixa parcial na tabela SE1
	cQuery := "SELECT E1_IDLAN, E1_NUMRA, E1_IDAPLIC, E1_SALDO, E1_BAIXA, E1_CLIENTE "
	cQuery += "  FROM "+RetSQLName("SE1")
	cQuery += " WHERE E1_IDLAN > 0" //Registros originarios da integracao
	cQuery += "   AND E1_SALDO > 0" //Que ainda nao ocorreu a baixa total
	cQuery += "   AND E1_SALDO <> E1_VALOR" //Cujo valor seja diferente do saldo (Baixa Parcial)
	cQuery += "   AND E1_BAIXA <> ' '"
	cQuery += "   AND D_E_L_E_T_  = ' '"
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"_QYR1", .F., .F.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seta a conexao do top com a base do RM³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetConn(nAmbCLASSIS)
	
	FixLog(cLogFile,"")
	FixLog(cLogFile,"---------- 2a. Parte - Inicio: Inclusao de registros na tabela SCONTACORRENTE ----------")
	
	if _QYR1->( !EoF() )
		
		//Verifica se jah existe controle de numeracao para o campo 'IDCONTACORRENTE' na tabela GAUTOINC
		cQuery := "SELECT count(*) QTD "
		cQuery += "  FROM GAUTOINC "
		cQuery += " WHERE CODCOLIGADA = " + cEmpresa
		cQuery += "   AND CODSISTEMA = 'S'"
		cQuery += "   AND CODAUTOINC = 'IDCONTACORRENTE'"
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"_QYR2", .F., .F.)
		
		if _QYR2->( !EoF() ) .and. _QYR2->QTD == 0
			
			//Verifica se jah existe registro na tabela SCONTACORRENTE
			cQuery := "SELECT COUNT(*) QTD, MAX(IDCONTACORRENTE) MAXID FROM SCONTACORRENTE WHERE CODCOLIGADA = "+ cEmpresa
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"_QYR3", .F., .F.)
			
			if _QYR3->( !EoF() )  .and. _QYR3->QTD > 0
				nIDSCC := _QYR3->MAXID
			endif
			_QYR3->( dbCloseArea() )
			
			cQuery := "INSERT INTO GAUTOINC "
			cQuery += "(CODCOLIGADA, CODSISTEMA, CODAUTOINC, VALAUTOINC) "
			cQuery += " VALUES "
			cQuery += "("+cEmpresa+", 'S', 'IDCONTACORRENTE', '"+alltrim(str(nIDSCC))+"')"
			if TcSqlExec(cQuery) < 0
				MsgStop( TcSqlError() ) //Retorna o erro, caso ocorra
				conout( TcSqlError() )
			endif
		endif
		_QYR2->( dbCloseArea() )
		
		while _QYR1->( !EoF() )
			
	        //Verifica se existe a Matriz Aplicada para evitar erro de Foreign Key quando for inserir na tabela SCONTACORRENTE
			cQuery := "SELECT count(*) QTD FROM SHABILITACAOFILIAL"
			cQuery += " WHERE CODCOLIGADA = "+cEmpresa
			cQuery += "   AND IDHABILITACAOFILIAL = "+alltrim(str(_QYR1->E1_IDAPLIC))
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"_QYR5", .F., .F.)
			
			if _QYR5->( !EoF() ) .and. _QYR5->QTD > 0
				
				//Verifica se existe o aluno para evitar erro de Foreign Key quando for inserir na tabela SCONTACORRENTE
				cQryAlu := "SELECT ALU.RA RA FROM SALUNO ALU"
				cQryAlu += " WHERE ALU.CODCOLIGADA = "+cEmpresa
				cQryAlu += "   AND LTRIM(RTRIM(ALU.RA)) = '"+alltrim(_QYR1->E1_NUMRA)+"'"
				dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQryAlu),"_QYR6", .F., .F.)
				
				if _QYR6->( !EoF() )
					lContinua := .T.
				else
					lContinua := .F.
				endif
				_QYR6->( dbCloseArea() )
				
			else
				lContinua := .F.
			endif
			_QYR5->( dbCloseArea() )
			
			if lContinua
			
				//Busca o proximo numero sequencial IDCONTACORRENTE na tabela GAUTOINC
				cQuery := "SELECT VALAUTOINC "
				cQuery += "  FROM GAUTOINC "
				cQuery += " WHERE CODCOLIGADA = " + cEmpresa
				cQuery += "   AND CODSISTEMA = 'S'"
				cQuery += "   AND CODAUTOINC = 'IDCONTACORRENTE'"
				dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"_QYR2", .F., .F.)
				
				nIDSCC := (_QYR2->VALAUTOINC + 1)  //Incrementa "um" do codigo
				_QYR2->( dbCloseArea() )
				
				//Atualiza a tabela GAUTOINC com o proximo numero que sera usado
				cQuery := "UPDATE GAUTOINC SET VALAUTOINC = '"+alltrim(str(nIDSCC))+"'"
				cQuery += " WHERE CODCOLIGADA = " + cEmpresa
				cQuery += "   AND CODSISTEMA = 'S'"
				cQuery += "   AND CODAUTOINC = 'IDCONTACORRENTE'"
				if TcSqlExec(cQuery) < 0
					MsgStop( TcSqlError() ) //Retorna o erro, caso ocorra
					conout( TcSqlError() )
				endif
				
				//Inclui registro na tabela SCONTACORRENTE
				
				cQuery := ""
				
				if lMSSQL
					cQuery := "DECLARE @cRA varchar(20)"
					cQuery += "SET @cRA = ("+cQryAlu+")"
				endif
				
				cQuery += "INSERT INTO SCONTACORRENTE "
				cQuery += "(CODCOLIGADA, IDCONTACORRENTE, RA, IDHABILITACAOFILIAL, IDLAN, VALOR, NATUREZA, TIPO, DATA, CODUSUARIO, CODCOLCFO, CODCFO) "
				cQuery += " VALUES "
				cQuery += "( "+cEmpresa+", "+alltrim(str(nIDSCC))+", "
				if lMSSQL //SQL Server
					cQuery += " @cRA "
				else //Oracle
					cQuery += " ("+cQryAlu+") "
				endif
				cQuery += ", " + alltrim(str(_QYR1->E1_IDAPLIC))+", "+alltrim(str(_QYR1->E1_IDLAN))+", "+alltrim(str(_QYR1->E1_SALDO))+", '"+cNatureza+"', "+cTipo+", "
				if lMSSQL //SQL Server
					cQuery += "'"+_QYR1->E1_BAIXA+"'"
				else //Oracle
					cQuery += "TO_DATE('" + _QYR1->E1_BAIXA + "', 'YYYYMMDD')"
				endif
				cQuery += ", 'mestre', "+cEmpresa+" , '"+_QYR1->E1_CLIENTE+"')"
				if TcSqlExec(cQuery) < 0
					MsgStop( TcSqlError() ) //Retorna o erro, caso ocorra
					conout( TcSqlError() )
				else
					FixLog(cLogFile,"Incluido o registro na tabela SCONTACORRENTE -> IDLAN = "+alltrim(str(_QYR1->E1_IDLAN)))
				endif
				
			endif
			
			_QYR1->( dbSkip() )
		end
	else
		FixLog(cLogFile,SPACE(10)+" ***** Nenhum registro encontrado para processamento. *****")
	endif
	FixLog(cLogFile,"---------- 2a. Parte - Fim: Inclusao de registros na tabela SCONTACORRENTE ----------")
	FixLog(cLogFile,"")
	_QYR1->( dbCloseArea() )
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seta a conexao do top com a base do Protheus³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetConn(nAmbTop)		

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Fecha a conexao com a base do RM     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCUnlink(nAmbClassis)
endif
	
Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FIXINT12  ºAutor  ³Cesar A. Bianchi    º Data ³  21/07/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Corrige o campo bolsa nao gerado na TIT_VALORBOLSA          º±±
±±º          ³Fix desenvolvida em carater de cortesia para o cliente FIP  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus GE x Classis Net                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FIXINT12()
FixWindow( 12, {|| INT12Go() } )
Return

Static Function INT12go()
Local cQuery := ""
Local nAmbTop := 0         
Local nAmbClassis := 0
Local cEmp := substr(SM0->M0_CODIGO,2,1)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica a conexão com as bases de dados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)
	
    FixLog(cLogFile,Replicate("#",255))
	FixLog(cLogFile,"Iniciando a FIX: 012 -> Correção dos campos TIT_VALORBOLSA, E1_VLBOLSA e VALOROP2")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ativa a conexao com a base do Corpore³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetConn(nAmbCLASSIS)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Marca os titulos como baixados no RMClassis Net quando os mesmos³
	//³ja foram baixados pelo PROTHEUS                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := "UPDATE CLASSIS.dbo.FLAN SET STATUSLAN = 1 "
	cQuery += " WHERE VALORBAIXADO > 0 AND STATUSLAN = 0 "
	TcSqlExec(cQuery)


	cQuery := "UPDATE CLASSIS.dbo.FLAN SET VALOROP2 = VALOROP1, VALOROP1 = 0 "
	TcSqlExec(cQuery)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seleciona os titulos do CorporeRM que estao com o valor BOLSA dentro de DESCONTO³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := "SELECT IDLAN, VALORDESCONTO FROM FLAN WHERE STATUSLAN = 0 "
	cQuery += " AND CODCOLIGADA = " + cEmp 
	cQuery += " AND VALORDESCONTO > 0 "
	cQuery += " ORDER BY IDLAN ASC "
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),'TCQ')
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)
	
	While TCQ->(!Eof())
		//1* Atualiza os valores dentro da FLAN
		TCSetConn(nAmbCLASSIS)
		cQuery := " UPDATE FLAN SET VALOROP2 = " + alltrim(str(TCQ->VALORDESCONTO)) + ", VALORDESCONTO = 0 "
		cQuery += " WHERE CODCOLIGADA = " + cEmp  
		cQuery += " AND IDLAN = " + alltrim(str(TCQ->IDLAN))     
	    TcSqlExec(cQuery)                          
		TCSetConn(nAmbTOP)
	
	    //2* Atualiza a INT_TITULO
	    cQuery := "UPDATE INT_TITULO SET TIT_VALORBOLSA = " + alltrim(str(TCQ->VALORDESCONTO)) 
	    cQuery += ", TIT_VALORBOLSA = 0 WHERE TIT_COLIGADA = " + cEmp + " AND TIT_IDLAN = " + alltrim(str(TCQ->IDLAN))
    	TcSqlExec(cQuery)
    	
    	//3* Atualiza a SE1010
		cQuery := "UPDATE " + retsqlname('SE1') + " SET E1_VLBOLSA = " + alltrim(str(TCQ->VALORDESCONTO)) 
		cQuery += " , E1_DESCONT = 0 WHERE E1_IDLAN = " + alltrim(str(TCQ->IDLAN))
		cQuery += " AND D_E_L_E_T_ = ' ' "
	  	TcSqlExec(cQuery)    	    		    
		TCQ->(dbSkip())
		
		FixLog(cLogFile,"Titulo E1_IDLAN: " +  alltrim(str(TCQ->IDLAN)) + " regularizado com sucesso.") 
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ativa a conexao com a base do Protheus³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),'TCQ')
	TCSetConn(nAmbTop)		

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Fecha a conexao com a base do Corpore³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCUnlink(nAmbClassis)
	
	FixLog(cLogFile,"Final da FIX: 012 -> Correção dos campos TIT_VALORBOLSA, E1_VLBOLSA e VALOROP2")
	FixLog(cLogFile,Replicate("&",255))
	FixLog(cLogFile,'-')
endif

Return 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FIXINT13  ºAutor  ³Cesar A. Bianchi    º Data ³  31/08/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza a correcao do campo "Data Emissao" de titulos presenº±±
±±º          ³tes na SE1 que possuem a data de baixa anterior a da emissaoº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus GE x Classis Net                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FIXINT13()
FixWindow( 13, {|| INT13Go() } )
Return

Static Function INT13go()
Local cQuery := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o cabeçalho do LOG³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FixLog(cLogFile,Replicate("#",255))
FixLog(cLogFile,"Iniciando a FIX: 013 -> Correção dos campos E1_EMISSAO superior a E1_BAIXA")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona os titulos a serem ajustados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SE1")
SE1->(dbSetOrder(1))
cQuery := " SELECT SE1.R_E_C_N_O_ RCN, SE1.E1_IDLAN IDLAN FROM " + RetSqlName("SE1") + " SE1 "
cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial('SE1') + "'" 
cQuery += " 	AND SE1.E1_EMISSAO > SE1.E1_BAIXA "
cQuery += " 	AND SE1.E1_BAIXA <> ' ' "
cQuery += " 	AND SE1.D_E_L_E_T_ = ' ' "
cQuery += " 	ORDER BY SE1.E1_IDLAN ASC "
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),'TCQ')
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta o registro selecionado e imprime LOG³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While TCQ->(!Eof())
	SE1->(dbGoTo(TCQ->RCN))
	RecLock("SE1",.F.)
	SE1->E1_EMISSAO := SE1->E1_BAIXA
	SE1->(msUnlock())
	
	FixLog(cLogFile,"Titulo E1_IDLAN: " +  alltrim(str(TCQ->IDLAN)) + " regularizado com sucesso.")
	TCQ->(dbSkip())
EndDo
   
FixLog(cLogFile,"Final da FIX: 013 -> Correção dos campos E1_EMISSAO superior a E1_BAIXA")
FixLog(cLogFile,Replicate("&",255))
FixLog(cLogFile,'-')

Return 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FIXINT14  ºAutor  ³Cesar A. Bianchi    º Data ³  31/08/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza a baixa dos titulos dentro da SE1 para titulos que  º±±
±±º          ³possuam movimentacao de baixa na SE5                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus GE x Classis Net                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FIXINT14()
FixWindow( 14, {|| INT14Go() } )
Return

Static Function INT14go()
Local cQuery := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o cabeçalho do LOG³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FixLog(cLogFile,Replicate("#",255))
FixLog(cLogFile,"Iniciando a FIX: 014 -> Correção dos titulos abertos em SE1 e baixados em SE5")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona os titulos em aberto na SE1 e Baixados na SE5³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SE1")
SE1->(dbSetOrder(1))
cQuery := " SELECT SE1.R_E_C_N_O_ RCN, SE1.E1_IDLAN IDLAN, SE5.E5_VALOR VALOR, SE5.E5_DATA DTBAIXA FROM "
cQuery +=  RetSqlName("SE1") + " SE1, " + RetSqlName("SE5") + " SE5 "
cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial('SE1') + "'"
cQuery += " 	AND SE5.E5_FILIAL = '" + xFilial('SE5') + "'"
cQuery += " 	AND SE1.E1_PREFIXO = SE5.E5_PREFIXO "
cQuery += " 	AND SE1.E1_NUM = SE5.E5_NUMERO "
cQuery += " 	AND SE1.E1_PARCELA = SE5.E5_PARCELA "
cQuery += " 	AND SE1.E1_TIPO = SE5.E5_TIPO "
cQuery += " 	AND SE1.E1_STATUS = 'A' "
cQuery += " 	AND SE1.D_E_L_E_T_ = ' ' "
cQuery += " 	AND SE5.D_E_L_E_T_ = ' ' "
cQuery += " 	ORDER BY SE1.E1_IDLAN ASC "
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),'TCQ')
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)

While TCQ->(!Eof())	
	SE1->(dbGoTo(TCQ->RCN))
	RecLock("SE1",.F.)
	SE1->E1_SALDO   	:= SE1->E1_VALOR - TCQ->VALOR
	SE1->E1_STATUS  	:= iif(SE1->E1_VALOR - TCQ->VALOR > 0,'A','B')
	SE1->E1_BAIXA   	:= STOD(TCQ->DTBAIXA)
	SE1->E1_MOVIMEN		:= STOD(TCQ->DTBAIXA)
	SE1->E1_VALLIQ  	:= TCQ->VALOR
	SE1->(msUnlock())	
	
	FixLog(cLogFile,"Titulo E1_IDLAN: " +  alltrim(str(TCQ->IDLAN)) + " regularizado com sucesso.")
	TCQ->(dbSkip())
EndDo
     
FixLog(cLogFile,"Final da FIX: 014 -> Correção dos titulos abertos em SE1 e baixados em SE5")
FixLog(cLogFile,Replicate("&",255))
FixLog(cLogFile,'-')

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FIXINT15  ºAutor  ³Cesar A. Bianchi    º Data ³  31/08/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza a baixa dos titulos dentro da SE1 para titulos que  º±±
±±º          ³estejam baixados dentro da FLAN. Ao final realiza o ajuste  º±±
±±º          ³da SE1 com a SE5, verificando se algum registro da SE5 esta º±±
±±º          ³faltando. Se sim, cria.									  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus GE x Classis Net                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FIXINT15()
FixWindow( 15, {|| INT15Go() } )
Return

Static Function INT15go()
Local cQuery      := ""
Local cBancoMC    := ""
Local cBancoRM    := ""
Local cEmp := substr(SM0->M0_CODIGO,2,1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o cabeçalho do LOG³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FixLog(cLogFile,Replicate("#",255))
FixLog(cLogFile,"Iniciando a FIX: 015 -> Correção dos titulos baixados em FLAN e abertos em SE1")
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Coleta os nomes dos bancos presentes na INT_ALIASBD³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT INT_ALIAS ALIAS FROM INT_ALIASBD WHERE INT_SISTEMA = 'PR'"
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),'TCQ')
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)
cBancoMC := alltrim(TCQ->ALIAS)

cQuery := "SELECT INT_ALIAS ALIAS FROM INT_ALIASBD WHERE INT_SISTEMA = 'RM'"
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),'TCQ')
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)
cBancoRM := alltrim(TCQ->ALIAS)
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza uma copia de backup da FLAN para dentro do banco de dados do PROTHEUS.       ³
//³Este passo eh realizado para permitir a execucao de uma JOIN entre FLAN_BKP e SE1010 ³
//³Eliminando a necessidade de realizar multiplas conexoes entre os bancos              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FixLog(cLogFile,"Iniciando Backup da FLAN")
cQuery := " SELECT * INTO " + cBancoMC + ".dbo.FLAN_BKP FROM " + cBancoRM + ".dbo.FLAN"
FixLog(cLogFile,"Backup da FLAN Completo")
TcSqlExec(cQuery)

if TcCanOpen("FLAN_BKP")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seleciona os titulos que estao em aberto na SE1 e baixados na FLAN_BKP via JOIN³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    dbSelectArea('SE1')
    SE1->(dbSetOrder(1))
    cQuery := " SELECT SE1.R_E_C_N_O_ RCN, SE1.E1_IDLAN IDLAN, CONVERT(VARCHAR(10),FLAN.DATABAIXA,103) DTBAIXA, FLAN.VALORBAIXADO VALOR FROM " 
    cQuery += RetSqlName('SE1') + " SE1, FLAN_BKP FLAN "
    cQuery += " WHERE FLAN.CODCOLIGADA = " + cEmp 
    cQuery += " 	AND SE1.E1_IDLAN = FLAN.IDLAN "
    cQuery += " 	AND SE1.E1_STATUS = 'A' "
    cQuery += " 	AND FLAN.VALORBAIXADO > 0 "
    cQuery += " 	AND SE1.D_E_L_E_T_ = ' ' "
    cQuery += " 	ORDER BY SE1.E1_IDLAN ASC "
    cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),'TCQ')
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)
	
    While TCQ->(!Eof())
	   	SE1->(dbGoTo(TCQ->RCN))
		RecLock("SE1",.F.)
		SE1->E1_SALDO   	:= SE1->E1_VALOR - TCQ->VALOR
		SE1->E1_STATUS  	:= iif(SE1->E1_VALOR - TCQ->VALOR > 0,'A','B')
		SE1->E1_BAIXA   	:= STOD(TCQ->DTBAIXA)
		SE1->E1_MOVIMEN		:= STOD(TCQ->DTBAIXA)
		SE1->E1_VALLIQ  	:= TCQ->VALOR
		SE1->(msUnlock())	
		
		FixLog(cLogFile,"Titulo E1_IDLAN: " +  alltrim(str(TCQ->IDLAN)) + " regularizado com sucesso.")
		TCQ->(dbSkip())
    EndDo
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Por fim DROPA a tabela FLAN_BKP criada apenas para a auxiliar a FIX³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " DROP TABLE FLAN_BKP "
	TcSqlExec(cQuery)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registra final em LOG³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	FixLog(cLogFile,"Final da FIX: 015 -> Correção dos titulos baixados em FLAN e abertos em SE1")
	FixLog(cLogFile,Replicate("&",255))
	FixLog(cLogFile,'-')	
else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime no log a falha de comunicacao entre os bancos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
    FixLog(cLogFile,Replicate("$",255))
	FixLog(cLogFile,"Erro-fatal na FIX: 015 -> Não foi possivel realizar a JOIN entre FLAN e SE1. Execução da fix cancelada.")
endif
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FIXINT16  ºAutor  ³Cesar A. Bianchi    º Data ³  31/08/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza a alimentação do campo E1_VALJUR, nao alimentado    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus GE x Classis Net                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FIXINT16()
FixWindow( 16, {|| INT16Go() } )
Return

Static Function INT16go()
Local cQuery   := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o cabeçalho do LOG³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FixLog(cLogFile,Replicate("#",255))
FixLog(cLogFile,"Iniciando a FIX: 016 -> Alimentacao do campo E1_VALJUR para registros em branco (apenas para titulos em aberto)")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona os registros em branco³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := " SELECT SE1.E1_IDLAN IDLAN, SE1.R_E_C_N_O_ RCN FROM " + RetSqlName('SE1') + " SE1 "
cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial('SE1') + "'"
cQuery += " 	AND SE1.E1_STATUS = 'A' "
cQuery += " 	AND SE1.E1_SALDO = SE1.E1_VALOR "
cQuery += " 	AND SE1.E1_VALJUR <= 0 "
cQuery += " 	ORDER BY SE1.E1_IDLAN ASC "
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),'TCQ')
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)

While TCQ->(!Eof())
	SE1->(dbGoTo(TCQ->RCN))
	RecLock("SE1",.F.)
	SE1->E1_VALJUR := ((SE1->E1_PORCJUR * SE1->E1_VALOR) / 100)
	SE1->(msUnlock())

	FixLog(cLogFile,"Titulo E1_IDLAN: " +  alltrim(str(TCQ->IDLAN)) + " regularizado com sucesso.")
	TCQ->(dbSkip())
EndDo
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registra final em LOG³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
FixLog(cLogFile,"Final da FIX: 016 -> Alimentacao do campo E1_VALJUR para registros em branco (apenas para titulos em aberto)")
FixLog(cLogFile,Replicate("&",255))
FixLog(cLogFile,'-')
Return 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FIXINT17  ºAutor  ³Cesar A. Bianchi    º Data ³  31/08/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria a Procedure Consulta CCL								  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºOBSERVACAO³Aplicavel somente ao cliente FIP (Fac. Porto Velho).        º±±
±±º          ³Desenvolvido em carater de cortesia ao cliente.             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus GE x Classis Net                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FIXINT17()
FixWindow( 17, {|| INT17Go() } )
Return

Static Function INT17go()
Local cQuery   := ""
Local cNewLin  := Chr(13) + Chr(10)
Local cExecProc:= ""
Local lMsSql   := "MSSQL" $ Upper(TCGetDB())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o cabeçalho do LOG³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FixLog(cLogFile,Replicate("#",255))
FixLog(cLogFile,"Iniciando a FIX: 017 -> Elaboração de consulta de titulos baixados por CCL via Query. (OBS: Não tem efeito de correção de base)")

if lMsSql 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Compila a Procedure³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " if exists( select name from sysobjects where name = N'ConsultaCCL' and type = 'P' )"
	cQuery += cNewLin + " begin"    
	cQuery += cNewLin + " 	drop procedure dbo.ConsultaCCL"
	cQuery += cNewLin + " end"
	TcSqlExec(cQuery)
	
	cQuery := "/*"
	cQuery += cNewLin + "--------------------------------------------------------------------------"
	cQuery += cNewLin + "|ºProcedure ³ConsultaCCL ºAutor ³Cesar Bianchi       º Data ³  17/06/08  |"
	cQuery += cNewLin + "|------------------------------------------------------------------------|"
	cQuery += cNewLin + "|ºDesc.     ³ Retorna os dados de um titulo Cancelado por CCL            |"
	cQuery += cNewLin + "|------------------------------------------------------------------------|"
	cQuery += cNewLin + "|ºUso       ³ Desenvolvido em carater de cortesia para a Faculdade Porto |"
	cQuery += cNewLin + "|           ³ Velho p/ auxiliar usuarios na identificação de titulos CCL |"
	cQuery += cNewLin + "-------------------------------------------------------------------------- "
	cQuery += cNewLin + "*/"
	cQuery += cNewLin + "CREATE PROCEDURE [dbo].[ConsultaCCL]( "
	cQuery += cNewLin + "@cEmpresa   varchar(2),"
	cQuery += cNewLin + "@cFilial    varchar(2),"
	cQuery += cNewLin + "@cPrefixo   varchar(3),"
	cQuery += cNewLin + "@cNumTit    varchar(9),"
	cQuery += cNewLin + "@cParcela   varchar(2),"
	cQuery += cNewLin + "@cTipo      varchar(3),"
	cQuery += cNewLin + "@cAlias_PR  varchar(30),"
	cQuery += cNewLin + "@cAlias_RM  nvarchar(30))"
	cQuery += cNewLin + " "
	cQuery += cNewLin + "as"
	cQuery += cNewLin + "Begin"
	cQuery += cNewLin + "    declare @cmd nvarchar(4000)"
	cQuery += cNewLin + " "
	cQuery += cNewLin + "	 /*Trata o prefixo em branco*/ "
	cQuery += cNewLin + "    if( @cPrefixo = '' ) "
	cQuery += cNewLin + "    	begin "
	cQuery += cNewLin + "     		set @cPrefixo = '   ' "
	cQuery += cNewLin + "     	end "
	cQuery += cNewLin + "    else if( @cPrefixo is null ) "
	cQuery += cNewLin + "    	begin "
	cQuery += cNewLin + "     		set @cPrefixo = '   ' "
	cQuery += cNewLin + "     	end "
	cQuery += cNewLin + "    else if( datalength(@cPrefixo) = 0  ) "
	cQuery += cNewLin + "     	begin "
	cQuery += cNewLin + "     		set @cPrefixo = '   ' "
	cQuery += cNewLin + "        end "
	cQuery += cNewLin + " " 
	cQuery += cNewLin + "    /*Procura evidencias do titulo a ser pesquisado*/ "
	cQuery += cNewLin + "    set @cmd =        ' SELECT DISTINCT SE1.E1_NUMRA RA, SE1.E1_CLIENTE CODCLI, SE1.E1_NOMCLI NOME, '"
	cQuery += cNewLin + "    set @cmd = @cmd + '     SE1.E1_IDLAN IDLAN, SE1.E1_VALOR VALOR_TITULO, SE1.E1_STATUS STATUS_TITULO, '"
	cQuery += cNewLin + "    set @cmd = @cmd + '     SE5.E5_MOTBX MOTIVO_BAIXA, FLAN.DATACANCELAMENTO DATA_CANCELAMENTO_TITULO, FLAN.USUARIO USUARIO, '"
	cQuery += cNewLin + "    set @cmd = @cmd + '     SCONTRATO.CODCONTRATO COD_CONTRATO, SCONTRATO.STATUS CONTRATO_CANCELADO, SCONTRATO.DTCANCELAMENTO DATA_CANCELAMENTO_CONTRATO '
	cQuery += cNewLin + "    set @cmd = @cmd + ' FROM '"
	cQuery += cNewLin + "    set @cmd = @cmd + @cAlias_RM + '.dbo.FLAN FLAN, '"
	cQuery += cNewLin + "    set @cmd = @cmd + @cAlias_RM + '.dbo.SLAN SLAN, '"
	cQuery += cNewLin + "    set @cmd = @cmd + @cAlias_RM + '.dbo.SPARCELA SPARCELA, '"
	cQuery += cNewLin + "    set @cmd = @cmd + @cAlias_RM + '.dbo.SCONTRATO SCONTRATO, '"
	cQuery += cNewLin + "    set @cmd = @cmd + @cAlias_PR + '.dbo.SE1' + @cEmpresa + '0 SE1, ' "
	cQuery += cNewLin + "    set @cmd = @cmd + @cAlias_PR + '.dbo.SE5' + @cEmpresa + '0 SE5 ' "
	cQuery += cNewLin + "    set @cmd = @cmd + ' WHERE ' "
	cQuery += cNewLin + "    set @cmd = @cmd + '          SE1.E1_FILIAL = ''' + @cFilial + '''' "
	cQuery += cNewLin + "    set @cmd = @cmd + '      AND SE1.E1_PREFIXO = ''' + @cPrefixo + '''' "
	cQuery += cNewLin + "    set @cmd = @cmd + '      AND SE1.E1_NUM = ''' + @cNumTit + '''' "
	cQuery += cNewLin + "    set @cmd = @cmd + '      AND SE1.E1_PARCELA = ''' + @cParcela + '''' "
	cQuery += cNewLin + "    set @cmd = @cmd + '      AND SE1.E1_TIPO = ''' + @cTipo + '''' "
	cQuery += cNewLin + "    set @cmd = @cmd + '      AND FLAN.IDLAN = SE1.E1_IDLAN ' "
	cQuery += cNewLin + "    set @cmd = @cmd + '      AND FLAN.IDLAN = SLAN.IDLAN ' "
	cQuery += cNewLin + "    set @cmd = @cmd + '      AND SPARCELA.IDPARCELA = SLAN.IDPARCELA '"
	cQuery += cNewLin + "    set @cmd = @cmd + '      AND SCONTRATO.CODCONTRATO = SPARCELA.CODCONTRATO '"
	cQuery += cNewLin + "    set @cmd = @cmd + '      AND SPARCELA.CODCOLIGADA = ' + substring(@cEmpresa,2,1)"
	cQuery += cNewLin + "    set @cmd = @cmd + '      AND FLAN.CODCOLIGADA = ' + substring(@cEmpresa,2,1) "
	cQuery += cNewLin + "    set @cmd = @cmd + '      AND SLAN.CODCOLIGADA = ' + substring(@cEmpresa,2,1)"
	cQuery += cNewLin + "    set @cmd = @cmd + '      AND SCONTRATO.CODCOLIGADA = ' + substring(@cEmpresa,2,1)"
	cQuery += cNewLin + "    set @cmd = @cmd + '      AND SE5.E5_FILIAL = SE1.E1_FILIAL ' "
	cQuery += cNewLin + "    set @cmd = @cmd + '      AND SE5.E5_PREFIXO = SE1.E1_PREFIXO ' "
	cQuery += cNewLin + "    set @cmd = @cmd + '      AND SE5.E5_NUMERO = SE1.E1_NUM ' "
	cQuery += cNewLin + "    set @cmd = @cmd + '      AND SE5.E5_PARCELA = SE1.E1_PARCELA '"
	cQuery += cNewLin + "    set @cmd = @cmd + '      AND SE5.E5_TIPO = SE1.E1_TIPO ' "
	cQuery += cNewLin + "    set @cmd = @cmd + '      AND SE1.D_E_L_E_T_ = '' ''' "
	cQuery += cNewLin + "    set @cmd = @cmd + '      AND SE5.D_E_L_E_T_ = '' ''' "
	cQuery += cNewLin + "    exec (@cmd)"
	cQuery += cNewLin + "End"
	if TcSqlExec(cQuery) < 0
	    FixLog(cLogFile,Replicate("$",255))
		FixLog(cLogFile,"Erro-fatal na FIX: 017 -> Falha na compilação da Procedure ConsultaCCL. Processo abortado.")
	else
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Monta a Query de consulta (query para executar a procedure ConsultaCCL)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cExecProc := ""
		cExecProc += cNewLin + ""
		cExecProc += cNewLin + "/*EXEMPLO DE CONSULTA DE TITULO BAIXADO POR CCL - EXECUTAR VIA 'QUERY ANALIZER' */"
		cExecProc += cNewLin + " EXEC [dbo].[ConsultaCCL] "			
		cExecProc += cNewLin + " 	@cEmpresa = '01',				/*COD DA EMPRESA DO TITULO A PESQUISAR C/ ZERO A ESQUERDA*/"
		cExecProc += cNewLin + " 	@cFilial = '01',				/*COD DA FILIAL DO TITULO A PESQUISAR C/ ZERO A ESQUERDA*/"
		cExecProc += cNewLin + " 	@cPrefixo = '   ',				/*PREFIXO DO TIT. PESQUISADO (3 ESPACOS EM BRANCO SE Ñ POSSUI*/ "
		cExecProc += cNewLin + " 	@cNumTit = '000000019',			/*NUMERO DO TITULO PESQUISADO*/"
		cExecProc += cNewLin + " 	@cParcela = '13',				/*PARCELA DO TITULO */"
		cExecProc += cNewLin + " 	@cTipo = 'MES',			  		/*TIPO DO TITULO */"
		cExecProc += cNewLin + " 	@cAlias_PR = 'BANCO_PROTHEUS',	/*NOME DO BANCO DE DADOS DO MICROSIGA PROTHEUS*/"
		cExecProc += cNewLin + " 	@cAlias_RM = 'BANCO_CORPORE'	/*NOME DO BANCO DE DADOS DO RM CORPORE*/"
		cExecProc += cNewLin + ""
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime a Query de consulta no Log³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FixLog(cLogFile,"Procedure ConsultaCCL compilada com sucesso. Para consultar titulos baixados por CCL, utilizar a sintaxe EXEMPLO abaixo.")
		FixLog(cLogFile,"")
		FixLog(cLogFile,cExecProc)
		FixLog(cLogFile,"")
	endif
else
	FixLog(cLogFile,"Este não é um ambiente MS-SQL valido. Abortando execução.")
endif
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registra final em LOG³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FixLog(cLogFile,"Final da FIX: 017 -> Elaboração de consulta de titulos baixados por CCL via Query. (OBS: Não tem efeito de correção de base)")
FixLog(cLogFile,Replicate("&",255))
FixLog(cLogFile,'-')

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FIXINT18  ºAutor  ³Cesar A. Bianchi    º Data ³  31/08/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Baixa na FLAN os titulos baixados na SE1+SE5   			  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºOBSERVACAO³Aplicavel somente ao cliente FIP (Fac. Porto Velho).        º±±
±±º          ³Desenvolvido em carater de cortesia ao cliente.             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus GE x Classis Net                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FIXINT18()
FixWindow( 18, {|| INT18Go() } )
Return

Static Function INT18go()
Local cQuery   := ""
Local cBancoMC := ""
Local cBancoRM := ""
Local nAmbTOP
Local nAmbCLASSIS
Local cEmp := substr(SM0->M0_CODIGO,2,1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o cabeçalho do LOG³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FixLog(cLogFile,Replicate("#",255))
FixLog(cLogFile,"Iniciando a FIX: 018 -> Correção dos titulos baixados em no Protheus e abertos em Classis")
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Coleta os nomes dos bancos presentes na INT_ALIASBD³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT INT_ALIAS ALIAS FROM INT_ALIASBD WHERE INT_SISTEMA = 'PR'"
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),'TCQ')
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)
cBancoMC := alltrim(TCQ->ALIAS)

cQuery := "SELECT INT_ALIAS ALIAS FROM INT_ALIASBD WHERE INT_SISTEMA = 'RM'"
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),'TCQ')
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)
cBancoRM := alltrim(TCQ->ALIAS)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica a conexão com as bases de dados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)
	
    FixLog(cLogFile,Replicate("#",255))
	FixLog(cLogFile,"Iniciando a FIX: 018 -> Conexao com as duas bases realizada com sucesso.")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ativa a conexao com a base do Corpore³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetConn(nAmbCLASSIS)
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Elimina backup's anteriores³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if TcCanOpen('SE1_BKP')
		cQuery := " DROP TABLE dbo.SE1_BKP"
		TcSqlExec(cQuery)
	endif
	if TcCanOpen('SE5_BKP')
		cQuery := " DROP TABLE dbo.SE5_BKP"
		TcSqlExec(cQuery)
	endif		
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza uma copia de backup da SE1 para dentro do banco de dados do CORPORE.         ³
	//³Este passo eh realizado para permitir a execucao de uma JOIN entre FLAN e SE1010_BKP ³
	//³Eliminando a necessidade de realizar multiplas conexoes entre os bancos              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FixLog(cLogFile,"Iniciando Backup da SE1 e SE5")
	cQuery := " SELECT * INTO " + cBancoRM + ".dbo.SE1_BKP FROM " + cBancoMC + ".dbo." + RetSqlName('SE1')
	TcSqlExec(cQuery)
	cQuery := " SELECT * INTO " + cBancoRM + ".dbo.SE5_BKP FROM " + cBancoMC + ".dbo." + RetSqlName('SE5')
	TcSqlExec(cQuery)
	FixLog(cLogFile,"Backup da SE1 e SE5 Completo")
	
	if TcCanOpen("SE1_BKP") .and. TcCanOpen('SE5_BKP')
		//Seleciona os titulos em aberto na FLAN e baixados na SE1/SE5
	    cQuery := " SELECT DISTINCT SE1.E1_IDLAN IDLAN, SE5.E5_DATA DTBAIXA, (SE1.E1_VALOR - SE1.E1_SALDO) VALORBAIXADO "
	    cQuery += " FROM SE1_BKP SE1, SE5_BKP SE5, FLAN FLAN"
	    cQuery += " WHERE FLAN.CODCOLIGADA = " + cEmp 
	    cQuery += " 	AND FLAN.IDLAN = SE1.E1_IDLAN "
	    cQuery += " 	AND FLAN.VALORBAIXADO <= 0 "
	    cQuery += " 	AND SE1.E1_BAIXA <> ' ' "
	    cQuery += " 	AND SE1.E1_FILIAL = '" + xFilial('SE1') + "'"
	    cQuery += " 	AND SE5.E5_FILIAL = '" + xFilial('SE5') + "'"
	    cQuery += " 	AND SE1.E1_PREFIXO = SE5.E5_PREFIXO "
	    cQuery += " 	AND SE1.E1_NUM = SE5.E5_NUMERO "
		cQuery += " 	AND SE1.E1_PARCELA = SE5.E5_PARCELA "
		cQuery += " 	AND SE1.E1_TIPO = SE5.E5_TIPO "
		cQuery += " 	AND SE1.E1_STATUS = 'B' "
		cQuery += " 	AND SE1.D_E_L_E_T_ = ' '
		cQuery += " 	AND SE5.D_E_L_E_T_ = ' '
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),'TCQ')
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)
		
		While TCQ->(!Eof())
			cQuery := " UPDATE FLAN SET "
			cQuery += " 	VALORBAIXADO = " + alltrim(str(TCQ->VALORBAIXADO)) + ","
			cQuery += " 	DATABAIXA = '" + alltrim(str(Month(STOD(TCQ->DTBAIXA)))) + "/" + alltrim(str(Day(STOD(TCQ->DTBAIXA)))) + "/" + alltrim(str(Year(STOD(TCQ->DTBAIXA)))) + " " + Time() + "', "
			cQuery += " 	STATUSLAN = 1 " 
			cQuery += " WHERE CODCOLIGADA = " + cEmp
			cQuery += " 	AND IDLAN = " + alltrim(str(TCQ->IDLAN))
			if TcSqlExec(cQuery) < 0
				FixLog(cLogFile,"Falha na atualizacao do Titulo E1_IDLAN: " +  alltrim(str(TCQ->IDLAN)) + ". Update error.")			
				FixLog(cLogFile,cQuery)
			else
				FixLog(cLogFile,"Titulo E1_IDLAN: " +  alltrim(str(TCQ->IDLAN)) + " regularizado com sucesso.")			
			endif

			TCQ->(dbSkip())
		EndDo
		
		//Drop as tabelas de backup.
		cQuery := " DROP TABLE dbo.SE1_BKP"
		cQuery := " DROP TABLE dbo.SE5_BKP"
	else
		//Imprime no log a falha de comunicacao entre os bancos
	    FixLog(cLogFile,Replicate("$",255))
		FixLog(cLogFile,"Erro-fatal na FIX: 018 -> Não foi possivel realizar a JOIN entre FLAN e SE1/SE5. Execução da fix cancelada.")
	endif
	
	//Encerra a conexao com a base do Corpore.
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),'TCQ')
	TCSetConn(nAmbTop)		
	TCUnlink(nAmbClassis)
	
else
	//Imprime no log a falha de comunicacao entre os bancos
    FixLog(cLogFile,Replicate("$",255))
	FixLog(cLogFile,"Erro-fatal na FIX: 018 -> Não foi possivel realizar a conexão com todos os bancos de dados")
endif	
	      
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FIXINTFIP ºAutor  ³Cesar A. Bianchi    º Data ³  31/08/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Executa um conjunto de funcoes de FIX a partir de uma lista º±±
±±º          ³de problemas causados por falhas de implantacao e uso.      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºOBSERVACAO³Aplicavel somente ao cliente FIP (Fac. Porto Velho).        º±±
±±º          ³Desenvolvido em carater de cortesia ao cliente.             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus GE x Classis Net                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FIXINTFIP()
FixWindow( 00, {|| INTFIPGo() } )
Return

Static Function INTFIPgo()
Local lMsSql := "MSSQL" $ Upper(TCGetDB())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se banco for MS-SQL executa as fix's desenvolvidas para a FIP³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lMsSql
	//INT03go()
	INT12go()
	INT13go()
	INT14go()
	INT15go()
	INT16go()
	INT17go()
	INT18go()
else
	MsgStop("Este não é um ambiente MS-SQL válido. Não será executado para a empresa: " + SM0->M0_CODIGO)
	FixLog(cLogFile,"Anulando a execução da fix para a empresa " + SM0->M0_CODIGO + " pois não pertence a um ambiente MS-SQL válido.")
endif

FixLog(cLogFile,"")
FixLog(cLogFile,"")

Return
                                       


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FIXSX5    ºAutor  ³Karen Honda         º Data ³  12/03/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Correcao da SE5 que esta com registros duplicados de baixa  º±±
±±º          ³do mesmo titulo                                             º±±
±±º          ³FNC 00000005031/2010                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºOBSERVACAO³Aplicavel somente ao cliente FIP (Fac. Porto Velho).        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus GE x Classis Net                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/        
           
User Function FIXSX5()
FixWindow( 5031, {|| FIXSX5Go() } )
Return

Static Function FIXSX5go()
Local cQuery := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se banco for MS-SQL executa as fix's desenvolvidas para a FIP³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cQuery := " SELECT  SE51.R_E_C_N_O_, SE51.E5_PREFIXO, SE51.E5_NUMERO, SE51.E5_PARCELA, SE51.E5_TIPO, SE51.E5_DATA, "
cQuery += " SE51.E5_HISTOR, E5_BANCO, E5_MOTBX,SE51.E5_VALOR  FROM "
cQuery += RetSqlName("SE5") + " SE51, "
cQuery += " (SELECT SE5.E5_PREFIXO, SE5.E5_NUMERO, SE5.E5_PARCELA, SE5.E5_TIPO, SE5.E5_DATA ,  SE5.E5_VALOR "
cQuery += " FROM " + RetSqlName("SE5") + " SE5, " + RetSqlName("SE1") + " SE1  "
cQuery += " WHERE "
cQuery += " SE5.E5_FILIAL = '" + xFilial("SE5") + "' "        
cQuery += " AND SE1.E1_FILIAL = '" + xFilial("SE1") + "' "
cQuery += " AND SE5.E5_PREFIXO = SE1.E1_PREFIXO "            
cQuery += " AND SE5.E5_NUMERO = SE1.E1_NUM AND SE5.E5_PARCELA = SE1.E1_PARCELA "
cQuery += " AND SE5.E5_TIPO = SE1.E1_TIPO AND SE5.E5_DATA = SE1.E1_BAIXA "
cQuery += " AND SE1.E1_STATUS = 'B' AND SE1.E1_ORIGEM = 'S' "
cQuery += " AND SE5.E5_RECPAG = 'R' AND SE5.E5_VALOR = SE1.E1_VALLIQ "
cQuery += " AND SE5.D_E_L_E_T_ = ' '  AND SE1.D_E_L_E_T_ = ' '  "
cQuery += " GROUP BY  SE5.E5_PREFIXO, SE5.E5_NUMERO, SE5.E5_PARCELA, SE5.E5_TIPO, SE5.E5_DATA ,  SE5.E5_VALOR "
cQuery += " HAVING COUNT(*) > 1 ) DPL "
cQuery += " WHERE SE51.E5_FILIAL = '" + xFilial("SE5") + "' " 
cQuery += " AND SE51.E5_PREFIXO = DPL.E5_PREFIXO AND SE51.E5_NUMERO= DPL.E5_NUMERO "
cQuery += " AND SE51.E5_PARCELA = DPL.E5_PARCELA AND SE51.E5_TIPO=DPL.E5_TIPO  "
cQuery += " AND SE51.E5_DATA = DPL.E5_DATA AND SE51.E5_VALOR = DPL.E5_VALOR "   
cQuery += " AND LTRIM(RTRIM(SE51.E5_HISTOR)) = 'Valor recebido s/ Titulo' "
cQuery += " AND SE51.E5_MOTBX = 'NOR' AND SE51.E5_RECPAG = 'R'  "
cQuery += " AND SE51.E5_TIPODOC IN ('V2','VL') "
cQuery += " AND  SE51.E5_ARQCNAB = ' ' "
cQuery += " AND SE51.D_E_L_E_T_ = ' ' "
 
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),'TCQ')
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)

While TCQ->(!Eof())
	SE5->(dbGoTo(TCQ->R_E_C_N_O_))
	RecLock("SE5",.F.)
   	SE5->( DbDelete() )
   	SE5->(msUnlock())

   	FixLog(cLogFile,"Registro duplicado excluído RECNO: " +  alltrim(str(TCQ->R_E_C_N_O_)) + " - Chave: " + TCQ->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO) )
   	TCQ->(dbSkip())
EndDo
    
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),'TCQ')

FixLog(cLogFile,"")

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FIXINT19A ºAutor  ³Cesar A. Bianchi    º Data ³  26/02/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza a correcao do campo E1_BAIXA de acordo com a SE5	  º±±
±±º          ³correta do cliente.                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus GE x Classis Net                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FIXINT19()
FixWindow( 19, {|| Fix19Go()} )
Return

Static Function Fix19Go()
Local cQuery := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona todos os titulos que estejam com E1_BAIXA diferente da ultima E5_DATA correspondente a baixa³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := " SELECT DISTINCT SE1.R_E_C_N_O_ RECN, SE1.E1_FILIAL + SE1.E1_PREFIXO + SE1.E1_NUM + SE1.E1_PARCELA + SE1.E1_TIPO CHAVE, SE5.E5_DATA DATAOK FROM "
cQuery += retsqlname('SE1') + " SE1, " + retsqlname('SE5') + " SE5 "
cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial('SE1') + "'" 
cQuery += " 	AND SE5.E5_FILIAL = '" + xFilial('SE5') + "'"
cQuery += " 	AND SE1.E1_PREFIXO = SE5.E5_PREFIXO "
cQuery += " 	AND SE1.E1_NUM = SE5.E5_NUMERO "
cQuery += " 	AND SE1.E1_PARCELA = SE5.E5_PARCELA "
cQuery += " 	AND SE1.E1_TIPO = SE5.E5_TIPO "
cQuery += " 	AND SE1.E1_STATUS = 'B' " 				//SOMENTE TITULOS JA BAIXADOS
cQuery += " 	AND SE5.E5_RECPAG = 'R' "				//SOMENTE RECEBIMENTOS
cQuery += " 	AND SE1.E1_BAIXA <> SE5.E5_DATA "		//SOMENTE AONDE DATAS NAO CONFEREM
cQuery += " 	AND SE1.E1_BAIXA <> '' "				//BAIXA NAO VAZIA
cQuery += " 	AND SE1.D_E_L_E_T_ = ' ' "
cQuery += " 	AND SE5.D_E_L_E_T_ = ' ' "
cQuery += " 	AND SE5.R_E_C_N_O_ = (SELECT MAX(SE5B.R_E_C_N_O_) " 
cQuery += " 		FROM " + retsqlname('SE5') + " SE5B "
cQuery += " 		WHERE SE5B.E5_FILIAL = SE5.E5_FILIAL "
cQuery += " 			AND SE5B.E5_PREFIXO = SE5.E5_PREFIXO "
cQuery += " 			AND SE5B.E5_NUMERO = SE5.E5_NUMERO "
cQuery += " 			AND SE5B.E5_TIPO = SE5.E5_TIPO "
cQuery += " 			AND SE5B.E5_CURSO <> ' ' "     	//ATENCAO -> CAMPO DE USUARIO (DIFERENCIA JUROS/MULTA DE RECEBIMENTO!)
cQuery += " 			AND SE5B.E5_PERIODO <> ' ' "	//ATENCAO -> CAMPO DE USUARIO (DIFERENCIA JUROS/MULTA DE RECEBIMENTO!)
cQuery += " 			AND SE5B.D_E_L_E_T_ = ' ' "
cQuery += " 			AND SE5B.E5_RECPAG = 'R') "		//SOMENTE RECEBIMENTOS
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),NIl)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registra em log o inicio da correcao das baixas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FixLog(cLogFile,"Iniciando correcao de datas baixa vs recibos incorretas para a empresa " + SM0->M0_CODIGO)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicia a correcao dos registros localizados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if TCQ->(!Eof())
	dbSelectArea('SE1')
	SE1->(dbSetOrder(1))
	While TCQ->(!Eof())
		SE1->(dbGoTo(TCQ->RECN))
		RecLock('SE1',.F.)  
		SE1->E1_BAIXA := stod(TCQ->DATAOK)
		SE1->(msUnlock())

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Registra em log o o item modificado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FixLog(cLogFile,"Registro RECNO: " + alltrim(str(TCQ->RECN)) + " Chave |" + TCQ->CHAVE + "| corrigido com sucesso.")
		TCQ->(dbSkip())	
	EndDo
else
	FixLog(cLogFile,"Não foram encontrados registros incorretos de data baixa x recibo para a empresa " + SM0->M0_CODIGO)
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registra em log o final da correcao das baixas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FixLog(cLogFile,"Finalizando a correcao de datas baixa incorretas para a empresa " + SM0->M0_CODIGO)
     
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FIXINT19B ºAutor  ³Cesar A. Bianchi    º Data ³  26/02/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza a comparação de todos os titulos baixados em 2009   º±±
±±º          ³SOMENTE PARA O CLIENTE FIP-RONDONIA                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus GE x Classis Net                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FIX19B()
Local cMsg	 := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a mensagem de alerta, sobre a EXTREMA necessidade³
//³de backup da base de dados.                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMsg := "Esta rotina realizara a comparação de todos os titulos baixados no ano letivo de 2009 com a SE5, verificando "
cMsg += "se os mesmos foram baixados corretamente. A execução do BACKUP DA BASE DE DADOS é de extrema importancia, além de "
cMsg += "uma análise profunda após a conclusão, comparando o log com os titulos modificados, em busca de não conformidades. " + chr(13) + chr(10)
cMsg += "Recomenda-se a execução primaria em ambiente de testes e a execução em ambiente de produção somente após todas as "
cMsg += "validações necessárias. Certifique-se de que o backup dos dados foram realizados com sucesso e estão armazenados em "
cMsg += "local seguro. "
cMsg += chr(13) + chr(10) + chr(13) + chr(10) 
cMsg += "Este procedimento após executado torna-se irreversivel. " + chr(13) + chr(10) 
cMsg += "Continuar com a execução ? "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Exibe mensagem de alerta ao usuario. NAO REMOVER - SIGA3286³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If MsgYesNo(cMsg)
	FixWindow( 19, {|| INT19B()} )
endif 

Return

Static Function INT19B()
Local cQuery := ""
Local nSaldoPG := 0
Local nVlrTit	:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona todos os titulos baixados no ano de 2009³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := " SELECT SE1.R_E_C_N_O_ RECN, SE1.E1_PREFIXO + SE1.E1_NUM + SE1.E1_PARCELA + SE1.E1_TIPO CHAVE, "
cQuery += " SE1.E1_VALOR VALOR, SE1.E1_DESCONT DESCONT, SE1.E1_MULTA MULTA, SE1.E1_JUROS JUROS "
cQuery += " FROM " + retsqlname('SE1') + " SE1 "
cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial('SE1') + "'"	
cQuery += " 	AND SE1.E1_STATUS = 'B' "
cQuery += " 	AND SE1.E1_BAIXA BETWEEN '20090101' AND '20091231' " 	//Somente baixados em 2009
cQuery += " 	AND SE1.E1_SALDO = 0 "									//Somente com saldo 0
cQuery += " 	AND SE1.D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY SE1.R_E_C_N_O_ "
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),NIl)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Para cada titulo selecionado, busca ocorrencias na SE5³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While TCQ->(!Eof())		
	cQuery := " SELECT SE5.R_E_C_N_O_ RECN, SE5.E5_VALOR VALOR, SE5.E5_HISTOR DETAIL, SE5.E5_CURSO CURSO, "
	cQuery += " SE5.E5_PERIODO PERIOD, SE5.E5_RECPAG RECPAG "
	cQuery += " FROM " + retsqlname('SE5') + " SE5 "
	cQuery += " WHERE SE5.E5_FILIAL = '" + xFilial('SE5') + "'"
	cQuery += " 	AND SE5.E5_PREFIXO + SE5.E5_NUMERO + SE5.E5_PARCELA + SE5.E5_TIPO = '" + TCQ->(CHAVE) + "'"
	cQuery += " 	AND SE5.D_E_L_E_T_ = ' ' "
	cQuery += " 	ORDER BY SE5.R_E_C_N_O_ "
	cQuery := ChangeQuery(cQuery)
	iif(Select('QRY')>0,QRY->(dbCloseArea()),NIl)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³A partir das ocorrencias SE5, verifica se o titulo esta com saldo em aberto ou nao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nSaldoPG := 0
	While QRY->(!Eof())
		If alltrim(upper(QRY->DETAIL)) == "CANCELAMENTO DA BAIXA"
			nSaldoPG -= QRY->VALOR
		ElseIF "DESCONTO" $ alltrim(upper(QRY->DETAIL))
			nSaldoPG -= QRY->VALOR
		ElseIF alltrim(upper(QRY->RECPAG)) == "R"
			//Senao, eh multa, juros ou recebimento. (segundo a base do cliente)
			nSaldoPG += QRY->VALOR
		endif			

		//Tratamento para multiplos cancelamentos seguidos (erro na base do cliente)
		if nSaldoPG < 0
			nSaldoPG := 0
		endif
		QRY->(dbSkip())			
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se saldo PAGO MENOR, eh pq houve erro na baixa = CORRIGIR  ³
	//³Se saldo PAGO MAIOR, eh pq pagou com juros/multa = OK	  ³
	//³Se saldo PAGO IGUAL, eh pq pagou normalmente = OK 		  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nVlrTit := (TCQ->VALOR + TCQ->MULTA + TCQ->JUROS - TCQ->DESCONT)
	If nSaldoPG < nVlrTit
		FixLog(cLogFile,"O Titulo |" + TCQ->CHAVE + "| R_E_C_N_O_: |" + alltrim(str(TCQ->RECN)) + "| apresenta historico de valores inconsistentes na SE5xSE1. Favor verificar." )		
	endif
	TCQ->(dbSkip())	
EndDo

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FIXINT20  ºAutor  ³Cesar A. Bianchi    º Data ³  19/03/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Transforma a MOEDA REAL R$ como a 01. (SOMENTE PARA DETERMI-º±±
±±º          ³NADOS CLIENTES QUE EXECUTARAM O SINCRONIZADOR COM  CTO VAZIAº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus GE x Classis Net                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FIXINT20()
FixWindow( 20, {|| Fix20Go()} )
Return

Static Function Fix20Go()
Local cQuery 	:= ""
Local aReal		:= {/*cod velho*/,/*cod novo*/}
Local aOutraM	:= {/*cod velho*/,/*cod novo*/}
Local nRecReal	:= 0
Local lMudou	:= .F.
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³1* Renomeia o codigo da MOEDA R$ para 01 na CTO³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se possui a moeda REAL na CTO³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := " SELECT COUNT(*) TOTAL FROM " + retsqlname('CTO') + " CTO "
cQuery += " WHERE CTO.CTO_FILIAL = '" + xFilial('CTO') + "'" 
cQuery += " 	AND CTO.CTO_SIMB = 'R$' " 
cQuery += " 	AND CTO.D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
iif(Select("TCQ")>0,TCQ->(dbCloseArea()),NIl)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)

if TCQ->TOTAL > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se a moeda R$ não eh a 01 na CTO³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " SELECT CTO.CTO_MOEDA CODMOEDA, CTO.R_E_C_N_O_ RECN FROM " + retsqlname('CTO') + " CTO "
	cQuery += " WHERE CTO.CTO_FILIAL = '" + xFilial('CTO') + "'"
	cQuery += " 	AND CTO.CTO_SIMB = 'R$' "
	cQuery += " 	AND CTO.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	iif(Select("TCQ")>0,TCQ->(dbCloseArea()),NIl)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)
    If alltrim(TCQ->CODMOEDA) != "01"

		//Armazena o codigo atual da moeda real
		aReal := {alltrim(TCQ->CODMOEDA),"01"}
		nRecReal := TCQ->RECN
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se existe alguma outra moeda utilizando o codigo 01.   ³
		//³Se existir, entao renomeia para ultimo codigo disponivel na CTO ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := " SELECT CTO.CTO_SIMB SIMB, CTO.R_E_C_N_O_ RECN FROM " + retsqlname('CTO') + " CTO "
		cQuery += " WHERE CTO.CTO_FILIAL = '" + xFilial('CTO') + "'" 
		cQuery += " 	AND CTO.CTO_MOEDA = '01' "
		cQuery += " 	AND CTO.D_E_L_E_T_ = ' ' "
		cQuery := ChangeQuery(cQuery)
		iif(Select("TCQ")>0,TCQ->(dbCloseArea()),NIl)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)
		if TCQ->(!Eof()) .and. !Empty(TCQ->SIMB)
			dbSelectArea('CTO')
			CTO->(dbSetOrder(1))
			CTO->(dbGoTo(TCQ->RECN))
			RecLock('CTO',.F.)
			CTO->CTO_MOEDA := GetSx8Num("CTO","CTO_MOEDA")
			CTO->(msUnlock())
						
			//Armazena o codigo novo da moeda renomeada
			aOutraM := {"01",CTO->CTO_MOEDA}
			
			//Registra em log
			FixLog(cLogFile,"A moeda " + alltrim(TCQ->SIMB) + " empresa " + SM0->M0_CODIGO + " foi alterada para o codigo " + CTO->CTO_MOEDA)
		endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Renomeia a MOEDA REAL para 01³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea('CTO')
		CTO->(dbSetOrder(1))
		CTO->(dbGoTo(nRecReal))
		RecLock('CTO',.F.)
		CTO->CTO_MOEDA := "01"
		CTO->(msUnlock())
		lMudou := .T.
		
		//Registra em log
		FixLog(cLogFile,"A moeda R$ empresa " + SM0->M0_CODIGO + " foi alterada para o codigo 01")
    else
		FixLog(cLogFile,"A Moeda R$ ja esta definida como 01 na tabela CTO da empresa " + SM0->M0_CODIGO + " não foram necessárias alterações.")    	
    endif
else
	FixLog(cLogFile,"A Moeda R$ não foi localizada na tabela CTO da empresa " + SM0->M0_CODIGO + " . Execute o sincronizador de bases U_UPDF010 para compatibilizar os dados.")
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³2* Parte - Corrige os dados de moeda da SE1, SE2 e SA6³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lMudou
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Corrige toda a SE1³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FixLog(cLogFile,"Iniando replace de dados na tabela " + RetSqlName('SE1'))

	//1* Inverte o codigo da moeda renomeada
	If !Empty(aOutraM[1])
		cQuery := " SELECT SE1.R_E_C_N_O_ RECN, SE1.E1_PREFIXO + SE1.E1_NUM + SE1.E1_PARCELA + SE1.E1_TIPO CHAVE "
		cQuery += " FROM " + RetSqlName('SE1') + " SE1 "
		cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial('SE1') + "'"
		cQuery += " 	AND SE1.E1_MOEDA = '" + aOutraM[1] + "'"
		cQuery += " 	AND SE1.E1_STATUS <> 'B' "		//SOMENTE TITULOS NAO BAIXADOS
		cQuery += " 	AND SE1.D_E_L_E_T_ = ' ' "
		cQuery := ChangeQuery(cQuery)
		iif(Select("TCQ")>0,TCQ->(dbCloseArea()),NIl)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)
		dbSelectArea('SE1')
		SE1->(dbSetOrder(1))
		While TCQ->(!Eof())
			SE1->(dbGoTo(TCQ->RECN))
			RecLock('SE1',.F.)
			SE1->E1_MOEDA := aOutraM[2]
			SE1->(msUnLock())
			FixLog(cLogFile,"Moeda do Titulo-SE1 Chave: |" + TCQ->CHAVE + "| alterada De: " + aOutraM[1] + " Para: " + aOutraM[2] + " RECNO: |" + alltrim(str(TCQ->RECN)) + "|")
			TCQ->(dbSkip())	
		EndDo
	endif
	
	//2* Inverte o codigo da moeda REAL
	If !Empty(aReal[1])
		cQuery := " SELECT SE1.R_E_C_N_O_ RECN, SE1.E1_PREFIXO + SE1.E1_NUM + SE1.E1_PARCELA + SE1.E1_TIPO CHAVE "
		cQuery += " FROM " + RetSqlName('SE1') + " SE1 "
		cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial('SE1') + "'"
		cQuery += " 	AND SE1.E1_MOEDA = '" + aReal[1] + "'"
		cQuery += " 	AND SE1.D_E_L_E_T_ = ' ' "
		cQuery := ChangeQuery(cQuery)
		iif(Select("TCQ")>0,TCQ->(dbCloseArea()),NIl)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)
		dbSelectArea('SE1')
		SE1->(dbSetOrder(1))
		While TCQ->(!Eof())
			SE1->(dbGoTo(TCQ->RECN))
			RecLock('SE1',.F.)
			SE1->E1_MOEDA := val(aReal[2])
			SE1->(msUnLock())
			FixLog(cLogFile,"Moeda do Titulo-SE1 Chave: |" + TCQ->CHAVE + "| alterada De: " + aReal[1] + " Para: " + aReal[2] + " RECNO: |" + alltrim(str(TCQ->RECN)) + "|")
			TCQ->(dbSkip())	
		EndDo
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Corrige toda a SE2³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FixLog(cLogFile,"Iniando replace de dados na tabela " + RetSqlName('SE2'))
	
	//1* - Inverte o codigo da moeda renomeada
	if !Empty(aOutraM[1])
		cQuery := " SELECT SE2.R_E_C_N_O_ RECN, SE2.E2_PREFIXO + SE2.E2_NUM + SE2.E2_PARCELA + SE2.E2_TIPO + SE2.E2_FORNECE + SE2.E2_LOJA CHAVE "
		cQuery += " FROM " + retsqlname('SE2') + " SE2 "
		cQuery += " WHERE SE2.E2_FILIAL = '" + xFilial('SE2') + "'"
		cQuery += " 	AND SE2.E2_STATUS <> 'B' "				//SOMENTE TITULOS NAO BAIXADOS
		cQuery += " 	AND SE2.E2_MOEDA = '" + aOutraM[1] + "'"		
		cQuery += " 	AND SE2.D_E_L_E_T_ = ' ' "
		cQuery := ChangeQuery(cQuery)
		iif(Select("TCQ")>0,TCQ->(dbCloseArea()),NIl)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)	
		dbSelectArea('SE2')
		SE2->(dbSetOrder(1))
		While TCQ->(!Eof())
		     SE2->(dbGoTo(TCQ->RECN))
			 RecLock('SE2',.F.)
			 SE2->E2_MOEDA := val(aOutraM[2])
			 SE2->(msUnlock())
		     FixLog(cLogFile,"Moeda do Titulo-SE2 Chave: |" + TCQ->CHAVE + "| alterada De: " + aOutraM[1] + " Para: " + aOutraM[2] + " RECNO: |" + alltrim(str(TCQ->RECN)) + "|")
		     TCQ->(dbSkip())
		EndDo
	endif
	
	//2* - Inverte o codigo da moeda REAL
	if !Empty(aReal[1])
		cQuery := " SELECT SE2.R_E_C_N_O_ RECN, SE2.E2_PREFIXO + SE2.E2_NUM + SE2.E2_PARCELA + SE2.E2_TIPO + SE2.E2_FORNECE + SE2.E2_LOJA CHAVE "
		cQuery += " FROM " + retsqlname('SE2') + " SE2 "
		cQuery += " WHERE SE2.E2_FILIAL = '" + xFilial('SE2') + "'"
		cQuery += " 	AND SE2.E2_STATUS <> 'B' "				//SOMENTE TITULOS NAO BAIXADOS
		cQuery += " 	AND SE2.E2_MOEDA = '" + aReal[1] + "'"		
		cQuery += " 	AND SE2.D_E_L_E_T_ = ' ' "
		cQuery := ChangeQuery(cQuery)
		iif(Select("TCQ")>0,TCQ->(dbCloseArea()),NIl)
		dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)	
		dbSelectArea('SE2')
		SE2->(dbSetOrder(1))
		While TCQ->(!Eof())
		     SE2->(dbGoTo(TCQ->RECN))
			 RecLock('SE2',.F.)
			 SE2->E2_MOEDA := val(aReal[2])
			 SE2->(msUnlock())
		     FixLog(cLogFile,"Moeda do Titulo-SE2 Chave: |" + TCQ->CHAVE + "| alterada De: " + aReal[1] + " Para: " + aReal[2] + " RECNO: |" + alltrim(str(TCQ->RECN)) + "|")
		     TCQ->(dbSkip())
		EndDo
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Corrige toda a SA6³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FixLog(cLogFile,"Iniando replace de dados na tabela " + RetSqlName('SA6'))
	                                                                      
	//1* Inverte o codigo da moeda renomeada
	if !Empty(aOutraM[1])
		cQuery := " SELECT SA6.R_E_C_N_O_ RECN, SA6.A6_COD + SA6.A6_AGENCIA + SA6.A6_NUMCON CHAVE "
		cQuery += " FROM " + retsqlname('SA6') + " SA6 "
		cQuery += " WHERE SA6.A6_FILIAL = '" + xFilial('SA6') + "'"
		cQuery += " 	AND SA6.A6_MOEDA = '" + aOutraM[1] + "'"
		cQuery += " 	AND SA6.D_E_L_E_T_ = ' ' "
		cQuery := ChangeQuery(cQuery)
		iif(Select("TCQ")>0,TCQ->(dbCloseArea()),NIl)
		dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)	
		dbSelectArea('SA6')
		SA6->(dbSetOrder(1))
		While TCQ->(!Eof())
		    SA6->(dbGoTo(TCQ->RECN)) 
		    RecLock('SA6',.F.)
		    SA6->A6_MOEDA := val(aOutraM[2])
		    SA6->(msUnlock())
			FixLog(cLogFile,"Banco/Conta Chave: |" + TCQ->CHAVE + "| Alterada De: " + aOutraM[1] + " Para: " + aOutraM[2] + " RECNO: |" + alltrim(str(TCQ->RECN)) + "|")
		    TCQ->(dbSkip())
		EndDo
	endif
	
	//2* - Inverte o codigo da moeda REAL
	if !Empty(aReal[1])
	cQuery := " SELECT SA6.R_E_C_N_O_ RECN, SA6.A6_COD + SA6.A6_AGENCIA + SA6.A6_NUMCON CHAVE "
		cQuery += " FROM " + retsqlname('SA6') + " SA6 "
		cQuery += " WHERE SA6.A6_FILIAL = '" + xFilial('SA6') + "'"
		cQuery += " 	AND SA6.A6_MOEDA = '" + aReal[1] + "'"
		cQuery += " 	AND SA6.D_E_L_E_T_ = ' ' "
		cQuery := ChangeQuery(cQuery)
		iif(Select("TCQ")>0,TCQ->(dbCloseArea()),NIl)
		dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)	
		dbSelectArea('SA6')
		SA6->(dbSetOrder(1))
		While TCQ->(!Eof())
		    SA6->(dbGoTo(TCQ->RECN)) 
		    RecLock('SA6',.F.)
		    SA6->A6_MOEDA := val(aReal[2])
		    SA6->(msUnlock())
			FixLog(cLogFile,"Banco/Conta Chave: |" + TCQ->CHAVE + "| Alterada De: " + aReal[1] + " Para: " + aReal[2] + " RECNO: |" + alltrim(str(TCQ->RECN)) + "|")
		    TCQ->(dbSkip())
		EndDo
	endif
endif

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FIXINT21  ºAutor  ³Alberto Deviciente  º Data ³  19/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Alimenta o Novo campo E1_TURMA devido melhoria implementada.º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FIX - Integracao Protheus x RM Classis Net                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FIXINT21()
Local aMsg := {}

//Mensagem personalizada
aAdd(aMsg, "Este programa tem como objetivo ajustar a base de dados por motivo da implementação" )
aAdd(aMsg, "do campo E1_TURMA na integração Protheus x RM Classis Net (Educacional).")
aAdd(aMsg, " ")
aAdd(aMsg, "Este processamento pode levar alguns minutos.")

FixWindow( 21, {|| Fix21Go()}, , aMsg )
Return

Static Function Fix21Go()
Local cQuery 	:= ""
Local cDBPr 	:= ""
Local cDBRM 	:= ""
Local lConectOK := .F.
Local cEmp   	:=  alltrim(str(Val(SM0->M0_CODIGO)))


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe o campo E1_IDLAN na empresa em questao  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SE1")
if SE1->(FieldPos("E1_IDLAN")) == 0 //Se nao existir o campo na tabela, desconsidera o processamento
	FixLog(cLogFile," ********** Empresa/Filial Desconsiderada ********** ")
	Return
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estabelece comunicacao com as bases de dados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lConectOK := _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS,,@cDBPr,@cDBRM)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se tudo ok com as conexoes, inicia FIX  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lConectOK
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registra as bases utilizadas no arquivo de log³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FixLog(cLogFile,'Base de Dados utilizada pelo Protheus: ' + alltrim(cDBPr))
	FixLog(cLogFile,'Base de Dados utilizada pelo RM Classis (Educacional): '+ alltrim(cDBRM))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ativa conexao com a base do PROTHEUS   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetConn(nAmbTOP)
	
	//Busca todos os registros a serem atualizados na tabela SE1 para a empresa em questao
	cQuery := " SELECT E1_IDLAN, R_E_C_N_O_ RECSE1 "
	cQuery += "   FROM " + RetSqlName("SE1")
	cQuery += "  WHERE E1_IDLAN > 0" 
	cQuery += "    AND E1_TURMA = ' '"
	cQuery += "    AND D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ21", .F., .T.)
	
	while TCQ21->( !EoF() )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ativa conexao com a base do RM Classis ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TCSetConn(nAmbCLASSIS)
		
		cQuery := "SELECT SMATRICPL.CODTURMA CODTURMA"
		cQuery += "  FROM SLAN, SPARCELA, SCONTRATO, SMATRICPL"
		cQuery += " WHERE SPARCELA.CODCOLIGADA = SLAN.CODCOLIGADA"
		cQuery += "   AND SPARCELA.IDPARCELA = SLAN.IDPARCELA"
		cQuery += "   AND SCONTRATO.CODCOLIGADA = SPARCELA.CODCOLIGADA"
		cQuery += "   AND SCONTRATO.RA = SPARCELA.RA"
		cQuery += "   AND SCONTRATO.CODCONTRATO = SPARCELA.CODCONTRATO"
		cQuery += "   AND SCONTRATO.IDPERLET = SPARCELA.IDPERLET"
		cQuery += "   AND SMATRICPL.CODCOLIGADA = SCONTRATO.CODCOLIGADA"
		cQuery += "   AND SMATRICPL.RA = SCONTRATO.RA"
		cQuery += "   AND SMATRICPL.IDPERLET = SCONTRATO.IDPERLET"
		cQuery += "   AND SMATRICPL.IDHABILITACAOFILIAL = SCONTRATO.IDHABILITACAOFILIAL"
		cQuery += "   AND SLAN.IDLAN = "+alltrim(str(TCQ21->E1_IDLAN))
		cQuery += "   AND SLAN.CODCOLIGADA = "+cEmp
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQTURMA", .F., .T.)
		
		if TCQTURMA->( !EoF() )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Ativa conexao com a base do PROTHEUS   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TCSetConn(nAmbTOP)
			SE1->(dbGoTo(TCQ21->RECSE1))
		    RecLock("SE1",.F.)
		    SE1->E1_TURMA := TCQTURMA->CODTURMA
		    SE1->(msUnlock())
			
			FixLog(cLogFile,"Atualizado o campo E1_TURMA = ("+TCQTURMA->CODTURMA+") do registro E1_IDLAN: " +alltrim(str(TCQ21->E1_IDLAN)))
		else
			FixLog(cLogFile,"Nao existe turma relacionada ao E1_IDLAN: " +alltrim(str(TCQ21->E1_IDLAN)))
		endif
		
		TCQTURMA->(dbCloseArea())
		
		TCQ21->( dbskip() )
	end
	
	TCUNLINK(nAmbCLASSIS) // Finaliza a conexao com o ambiente RM Classis Net (RM Sistemas)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ativa conexao com a base do PROTHEUS   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetConn(nAmbTOP)
endif

TCQ21->(dbCloseArea())
DbSelectArea("SE1")

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FIXINT22  ºAutor  ³Cesar A. Bianchi    º Data ³  19/03/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Alimenta o campo TIT_IDPARCELA, criado em 19/08/10		  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus GE x Classis Net                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FIXINT22()
FixWindow( 22, {|| Fix22Go()} )
Return

Static Function Fix22Go()
Local cQuery 		:= ""
Local nAmbTOP 		:= 0
Local nAmbCLASSIS 	:= 0
Local cEmp 			:= alltrim(str(val(SM0->M0_CODIGO)))
Local nIdParcela 	:= 0


If TcCanOpen('INT_TITULO')
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seleciona todos os IDLAN's que estao com o TIT_IDPARCELA em branco na INT_TITULO³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " SELECT TIT_IDLAN IDLAN FROM INT_TITULO WHERE TIT_COLIGADA = " + cEmp + " AND TIT_IDPARCELA <= 0 ORDER BY TIT_ID "
	cQuery := ChangeQuery(cQuery)
	iif(Select("TCQ")>0,TCQ->(dbCloseArea()),NIl)
	dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica a conexao com a base da RM³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)	
	    FixLog(cLogFile,Replicate("#",255))
		FixLog(cLogFile,"Iniciando a FIX: 018 -> Conexao com as duas bases realizada com sucesso.")
		
		While TCQ->(!Eof())
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Conecta na base da RM e                       ³
			//³Busca o IDPARCELA referente ao titulo corrente³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TCSetConn(nAmbCLASSIS)
			cQuery := " SELECT IDPARCELA FROM SLAN WHERE CODCOLIGADA = " + cEmp + " AND IDLAN = " + alltrim(TCQ->IDLAN)
			dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .T.)	
			nIdParcela := QRY->IDPARCELA
			QRY->(dbCloseArea())
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Conecta na base da Microsiga e faz update na TIT_IDPARCELA³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TCSetConn(nAmbTOP)
			cQuery := " UPDATE INT_TITULO SET TIT_IDPARCELA = " + alltrim(str(nIdParcela)) + " WHERE TIT_COLIGADA = " + cEmp + " AND TIT_IDLAN = " + alltrim(TCQ->IDLAN)
			if TcSqlExec(cQuery) < 0
				FixLog(cLogFile,"Falha na atualizacao do registro TIT_IDLAN: " +  alltrim(TCQ->IDLAN) + ". Update error.")			
				FixLog(cLogFile,cQuery)
			else
				FixLog(cLogFile,"Registro TIT_IDLAN: " +  alltrim(TCQ->IDLAN) + " regularizado com sucesso.")			
			endif
			TCQ->(dbSkip())	
		EndDo
	EndIf
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FIX_SGILOCºAutor  ³Cesar A. Bianchi    º Data ³  19/03/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Acrescenta no nome do indicador-filho o nome do ind. pai    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus GE x Classis Net                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FIX_SGILOC()
FixWindow( 23, {|| FixSGI()} )
Return

Static Function FixSGI()
Local cQuery 		:= ""

//Coleta todos os indicadores que possuem PAI
cQuery := "SELECT DISTINCT ID, SUBSTR(NOME,1,17) NOME, ID_INDICA "
cQuery += " FROM SGI015 WHERE ID_SCOREC > '0000000411' "
cQuery += " AND ID_INDICA <> ' '"
cQuery += " AND LENGTH(LTRIM(RTRIM(NOME))) <= 16 "
cQuery += " AND SUBSTR(NOME,1,1) NOT IN ('F','H')"
cQuery += " AND D_E_L_E_T_ = ' '"
iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .T.)	
While QRY->(!Eof())
	//Coleta o nome do indicador PAI.
	cQuery := "SELECT ' (' || SUBSTR(NOME,1,25) || ')' SOBRENOME FROM SGI015 WHERE ID = '"	 + QRY->ID_INDICA + "' AND D_E_L_E_T_ = ' ' "
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)	

	FixLog(cLogFile,"ID: " + alltrim(QRY->ID) + " NOME VELHO: " +  alltrim(QRY->NOME) + " NOVO NOME: " + QRY->NOME + TCQ->SOBRENOME )	

	//Atualiza o filho com sobrenome
	cQuery := " UPDATE SGI015 SET NOME = '" + QRY->NOME + TCQ->SOBRENOME + "' WHERE ID = '" + QRY->ID + "' AND D_E_L_E_T_ = ' '"
	TcSqlExec(cQuery)			
    QRY->(dbSkip())
EndDo


Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FIXINT23  ºAutor  ³Cesar A. Bianchi    º Data ³  19/03/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Sincroniza os campos da SA1 com a FCFO afetados pela nao conº±±
±±º          ³formidade relatada no chamado XXX		                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus GE x Classis Net                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FIXINT23()
FixWindow( 23, {|| Fix23Go()} )
Return

Static Function Fix23Go()
Local cQuery		:= ""
Local nAmbTOP		:= 0
Local nAmbCLASSIS	:= 0
Local cArqTRB		:= ""
Local cIndTRB 		:= ""
Local aCmpTRB		:= {}
Local lMsSql 		:= "MSSQL" $ Upper(TCGetDB())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a integracao esta ativa³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If GetNewPar("MV_RMCLASS",.F.)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca conexão com as bases da RM e da Microsiga³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)		

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Monta a estrutura do arquivo de trabalho³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Aadd( aCmpTRB, {"A1_FILIAL"			,"C"    ,TamSx3("A1_FILIAL")[1]	 	,0    })
		Aadd( aCmpTRB, {"A1_COD"			,"C"    ,TamSx3("A1_COD")[1]	 	,0    })
		Aadd( aCmpTRB, {"A1_LOJA"			,"C"    ,TamSx3("A1_LOJA")[1]	 	,0    })
		Aadd( aCmpTRB, {"A1_NOME"			,"C"    ,TamSx3("A1_NOME")[1]	 	,0    })
		Aadd( aCmpTRB, {"A1_PESSOA"			,"C"    ,TamSx3("A1_PESSOA")[1]	 	,0    })
		Aadd( aCmpTRB, {"A1_NREDUZ"			,"C"    ,TamSx3("A1_NREDUZ")[1]	 	,0    })
		Aadd( aCmpTRB, {"A1_END"			,"C"    ,TamSx3("A1_END")[1]	 	,0    })
		Aadd( aCmpTRB, {"A1_TIPO"			,"C"    ,TamSx3("A1_TIPO")[1]	 	,0    })
		Aadd( aCmpTRB, {"A1_MUN"			,"C"    ,TamSx3("A1_MUN")[1]	 	,0    })
		Aadd( aCmpTRB, {"A1_EST"			,"C"    ,TamSx3("A1_EST")[1]	 	,0    })
		Aadd( aCmpTRB, {"A1_BAIRRO"			,"C"    ,TamSx3("A1_BAIRRO")[1]	 	,0    })
		Aadd( aCmpTRB, {"A1_ESTADO"			,"C"    ,TamSx3("A1_ESTADO")[1]	 	,0    })
		Aadd( aCmpTRB, {"A1_CEP"			,"C"    ,TamSx3("A1_CEP")[1]	 	,0    })
		Aadd( aCmpTRB, {"A1_TEL"			,"C"    ,TamSx3("A1_TEL")[1]		,0    })
		Aadd( aCmpTRB, {"A1_TELEX"			,"C"    ,TamSx3("A1_TELEX")[1]	 	,0    })
		Aadd( aCmpTRB, {"A1_FAX"			,"C"    ,TamSx3("A1_FAX")[1]	 	,0    })
		Aadd( aCmpTRB, {"A1_ENDCOB"			,"C"    ,TamSx3("A1_ENDCOB")[1]	 	,0    })
		Aadd( aCmpTRB, {"A1_PAIS"			,"C"    ,TamSx3("A1_PAIS")[1]	 	,0    })
		Aadd( aCmpTRB, {"A1_ENDENT"			,"C"    ,TamSx3("A1_ENDENT")[1]	 	,0    })
		Aadd( aCmpTRB, {"A1_CONTATO"		,"C"    ,TamSx3("A1_CONTATO")[1]	,0    })
		Aadd( aCmpTRB, {"A1_CGC"			,"C"    ,TamSx3("A1_CGC")[1]	 	,0    })
		Aadd( aCmpTRB, {"A1_INSCR"			,"C"    ,TamSx3("A1_INSCR")[1]	 	,0    })
		Aadd( aCmpTRB, {"A1_INSCRM"			,"C"    ,TamSx3("A1_INSCRM")[1]	 	,0    })
		Aadd( aCmpTRB, {"A1_RG"				,"C"    ,TamSx3("A1_RG")[1]	 		,0    })
		Aadd( aCmpTRB, {"A1_DTNASC"			,"D"    ,TamSx3("A1_DTNASC")[1]	 	,0    })
		Aadd( aCmpTRB, {"A1_BAIRROC"		,"C"    ,TamSx3("A1_BAIRROC")[1] 	,0    })
		Aadd( aCmpTRB, {"A1_CEPC"			,"C"    ,TamSx3("A1_CEPC")[1]	 	,0    })
		Aadd( aCmpTRB, {"A1_MUNC"			,"C"    ,TamSx3("A1_MUNC")[1]	 	,0    })
		Aadd( aCmpTRB, {"A1_ESTC"			,"C"    ,TamSx3("A1_ESTC")[1]	 	,0    })
		Aadd( aCmpTRB, {"A1_BAIRROE"		,"C"    ,TamSx3("A1_BAIRROE")[1] 	,0    })
		Aadd( aCmpTRB, {"A1_CEPE"			,"C"    ,TamSx3("A1_CEPE")[1]	 	,0    })
		Aadd( aCmpTRB, {"A1_MUNE"			,"C"    ,TamSx3("A1_MUNE")[1]	 	,0    })
		Aadd( aCmpTRB, {"A1_ESTE"			,"C"    ,TamSx3("A1_ESTE")[1]	 	,0    })
		Aadd( aCmpTRB, {"A1_EMAIL"			,"C"    ,TamSx3("A1_EMAIL")[1]	 	,0    })
		Aadd( aCmpTRB, {"A1_ORIGEM"			,"C"    ,TamSx3("A1_ORIGEM")[1]	 	,0    })

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Cria o arquivo de trabalho³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		iif(Select('TRB')>0,TRB->(dbCloseArea()),Nil)
		Iif(File(cArqTRB + GetDBExtension()),FErase(cArqTRB  + GetDBExtension()) ,Nil)
		cArqTRB := CriaTrab(aCmpTRB, .T.)		
		dbUseArea(.T.,,cArqTRB,"TRB",.F.)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Cria o indice 1 do arquivo de trabalho³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Iif(File(cIndTRB + OrdBagExt())    ,FErase(cIndTRB + OrdBagExt()     ) ,Nil)   
		cIndTRB := CriaTrab(Nil, .F.)
		IndRegua("TRB",cIndTRB,"A1_FILIAL + A1_COD",,,"Creating Index for TRB")
		dbClearIndex()
		dbSetIndex(cIndTRB + OrdBagExt())

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conecta na base da RM, seleciona os itens da FCFO³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TCSetConn(nAmbCLASSIS)		
		cQuery := "SELECT CODCFO, NOMEFANTASIA, NOME, CGCCFO, RUA, NUMERO, COMPLEMENTO, BAIRRO, CIDADE, CODETD, CEP, TELEFONE, "
		cQuery += " RUAPGTO, NUMEROPGTO, COMPLEMENTOPGTO, BAIRROPGTO, CIDADEPGTO, CODETDPGTO, CEPPGTO, TELEFONEPGTO, "
		cQuery += " RUAENTREGA, NUMEROENTREGA, COMPLEMENTREGA, BAIRROENTREGA, CIDADEENTREGA, CODETDENTREGA, CEPENTREGA, TELEFONEENTREGA, "
		cQuery += " FAX, TELEX, EMAIL, PESSOAFISOUJUR, CONTATO, INSCRESTADUAL, INSCRMUNICIPAL, CIDENTIDADE, "
		If lMsSql
			cQuery += " Convert(varchar(8), DTNASCIMENTO, 112) DTNASC "
		Else
			cQuery += " TO_CHAR(DTNASCIMENTO,'YYYYMMDD') DTNASC "
		EndIf
		cQuery += " FROM FCFO "
		cQuery += " WHERE CODCOLIGADA = " + alltrim(str(val(SM0->M0_CODIGO)))
		iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
		dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .T.)	
  		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava os itens selecionados no TRB³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  		While QRY->(!Eof())
			RecLock('TRB',.T.)
			TRB->A1_FILIAL	:= xFilial('SA1')
			TRB->A1_COD 	:= QRY->CODCFO 
			TRB->A1_LOJA	:= "01"
			TRB->A1_NOME	:= alltrim(QRY->NOME)
			TRB->A1_PESSOA	:= alltrim(QRY->PESSOAFISOUJUR)
			TRB->A1_NREDUZ	:= alltrim(QRY->NOMEFANTASIA)
			TRB->A1_END		:= alltrim(QRY->RUA) + " - " + alltrim(QRY->NUMERO)
			TRB->A1_TIPO	:= "F"
			TRB->A1_MUN		:= alltrim(QRY->CIDADE)
			TRB->A1_EST		:= alltrim(QRY->CODETD)
			TRB->A1_BAIRRO	:= QRY->BAIRRO
			TRB->A1_ESTADO	:= Tabela("12",QRY->CODETD,.F.)
			TRB->A1_CEP 	:= Replace(QRY->CEP,"-","")
			TRB->A1_TEL		:= Replace(Replace(Replace(Replace(QRY->TELEFONE,"-","")," ",""),")",""),"(","")
			TRB->A1_TELEX	:= Replace(Replace(Replace(Replace(QRY->TELEX,"-","")," ",""),")",""),"(","")
			TRB->A1_FAX		:= Replace(Replace(Replace(Replace(QRY->FAX,"-","")," ",""),")",""),"(","")
			TRB->A1_ENDCOB	:= alltrim(QRY->RUAPGTO) + " - " + alltrim(QRY->NUMEROPGTO)
			TRB->A1_PAIS	:= '10'
			TRB->A1_ENDENT	:= alltrim(QRY->RUAENTREGA) + " - " + alltrim(QRY->NUMEROENTREGA)
			TRB->A1_CONTATO	:= alltrim(QRY->CONTATO)
			TRB->A1_CGC		:= Replace(Replace(Replace(Replace(QRY->CGCCFO,"-",""),".",""),"/",""),"\","")
			TRB->A1_INSCR	:= QRY->INSCRESTADUAL
			TRB->A1_INSCRM	:= QRY->INSCRMUNICIPAL
			TRB->A1_RG		:= alltrim(QRY->CIDENTIDADE)
			TRB->A1_DTNASC	:= STOD(Substr(QRY->DTNASC,1,8))
			TRB->A1_BAIRROC := QRY->BAIRROPGTO
			TRB->A1_CEPC	:= Replace(QRY->CEPPGTO,"-","") 
			TRB->A1_MUNC	:= QRY->CIDADEPGTO
			TRB->A1_ESTC	:= QRY->CODETDPGTO
			TRB->A1_BAIRROE	:= QRY->BAIRROENTREGA
			TRB->A1_CEPE	:= Replace(QRY->CEPENTREGA,"-","") 
			TRB->A1_MUNE	:= alltrim(QRY->CIDADEENTREGA)
			TRB->A1_ESTE	:= alltrim(QRY->CODETDENTREGA)
			TRB->A1_EMAIL	:= alltrim(QRY->EMAIL)
			TRB->A1_ORIGEM	:= "S"
			TRB->(msUnlock())
			QRY->(dbSkip())
  		EndDo
    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Volta a conexao do top para a base do Protheus³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TCSetConn(nAmbTOP)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza a SA1 com os dados preenchidos no TRB³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea('SA1')
		SA1->(dbSetOrder(1))	
		TRB->(dbGoTop())
		TRB->(dbGoTo(1))			
		While TRB->(!Eof())
			If SA1->(dbSeek(TRB->A1_FILIAL+TRB->A1_COD))
				RecLock('SA1',.F.)
				SA1->A1_FILIAL 	:= 	TRB->A1_FILIAL
				SA1->A1_COD 	:=	TRB->A1_COD 
				SA1->A1_LOJA 	:=	TRB->A1_LOJA
				SA1->A1_NOME 	:=	TRB->A1_NOME
				SA1->A1_PESSOA 	:=	TRB->A1_PESSOA
				SA1->A1_NREDUZ 	:=	TRB->A1_NREDUZ
				SA1->A1_END 	:=	TRB->A1_END
				SA1->A1_TIPO 	:=	TRB->A1_TIPO
				SA1->A1_MUN 	:=	TRB->A1_MUN
				SA1->A1_EST 	:=	TRB->A1_EST
				SA1->A1_BAIRRO 	:=	TRB->A1_BAIRRO
				SA1->A1_ESTADO 	:=	TRB->A1_ESTADO
				SA1->A1_CEP 	:=	TRB->A1_CEP
				SA1->A1_TEL 	:=	TRB->A1_TEL
				SA1->A1_TELEX 	:=	TRB->A1_TELEX
				SA1->A1_FAX 	:=	TRB->A1_FAX
				SA1->A1_ENDCOB 	:=	TRB->A1_ENDCOB
				SA1->A1_PAIS 	:=	TRB->A1_PAIS
				SA1->A1_ENDENT 	:=	TRB->A1_ENDENT
				SA1->A1_CONTATO	:=	TRB->A1_CONTATO
				SA1->A1_CGC 	:=	TRB->A1_CGC
				SA1->A1_INSCR	:=	TRB->A1_INSCR
				SA1->A1_INSCRM 	:=	TRB->A1_INSCRM
				SA1->A1_RG 		:=	TRB->A1_RG
				SA1->A1_DTNASC 	:=	TRB->A1_DTNASC
				SA1->A1_BAIRROC :=	TRB->A1_BAIRROC
				SA1->A1_CEPC 	:=	TRB->A1_CEPC
				SA1->A1_MUNC 	:=	TRB->A1_MUNC
				SA1->A1_ESTC 	:=	TRB->A1_ESTC
				SA1->A1_BAIRROE	:=	TRB->A1_BAIRROE
				SA1->A1_CEPE 	:=	TRB->A1_CEPE
				SA1->A1_MUNE 	:=	TRB->A1_MUNE
				SA1->A1_ESTE 	:=	TRB->A1_ESTE
				SA1->A1_EMAIL 	:=	TRB->A1_EMAIL
				SA1->A1_ORIGEM 	:=	TRB->A1_ORIGEM
				SA1->(msUnlock())	
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Imprime no arquivo de log³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				FixLog(cLogFile,"INFO: Cliente: " + alltrim(TRB->A1_COD) + " foi atualizado com sucesso.")
			Else
				FixLog(cLogFile,"WARNING: O Cliente: " + alltrim(TRB->A1_COD) + " nao foi localizado no cadastro de clientes (" + RetSqlName('SA1') + ") do Microsiga Protheus.")
			Endif
			TRB->(dbSkip())
		EndDo
		
		//Encerra a conexao com a base do Corpore.
		iif(Select('TRB')>0,TRB->(dbCloseArea()),Nil)
		Iif(File(cArqTRB + GetDBExtension()),FErase(cArqTRB  + GetDBExtension()) ,Nil)
		Iif(File(cIndTRB + OrdBagExt())    ,FErase(cIndTRB + OrdBagExt()     ) ,Nil)	
		iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
		TCSetConn(nAmbTop)
		TCUnlink(nAmbClassis)
	Else
		FixLog(cLogFile,"Nao foi possivel realizar a conexao com as bases do RM e Microsiga para a Empresa: " + alltrim(SM0->M0_CODIGO) + " / Filial: " + alltrim(SM0->M0_CODFIL))
	EndIf
Else
	FixLog(cLogFile,"A Empresa: " + alltrim(SM0->M0_CODIGO) + " / Filial: " + alltrim(SM0->M0_CODFIL) + " não possui o parametro MV_RMCLASS igual a true. Esta Fix nao se aplica a esta emp/fil.")
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³U_Fix24   ºAutor  ³Cesar A. Bianchi    º Data ³  24/01/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º     	 ³ *** FIX EXCLUSIVA AO CLIENTE FUNDACAO NOKIA DE ENSINO ***  º±±
±±º          ³                                                            º±±
±±º        	 ³1 - Compila a trigger tr_ContasReceber (especifica e temp)  º±±
±±º        	 ³2 - Compila a procedure pr_ContasReceber (especifica e temp)º±±
±±º        	 ³3 - Dropa o campo TIT_PRODUTO da INT_TITULO (caso houver)	  º±±
±±º        	 ³OBS: Esta fix eh especifica a NOKIA pois o cliente atualizouº±±
±±º        	 ³o Protheus sem atualizar o classis (nao havia controle 	  º±±
±±º        	 ³ClsIsVersion implementado na ocasiao						  º±±
±±º        	 ³                             MAIORES INFORMACOES: - SIGA3286º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus GE x Classis Net                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FIXINT24()
FixWindow( 24, {|| Fix24Go()} )
Return

Static Function Fix24Go()
Local cSql 		:= ""
Local cMsgErr   := ""
Local aFields	:= {}
Local nI		:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ 1 - Compila a trigger tr_ContasReceber³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := "create or replace trigger TR_ContasReceber"
cSQL += Chr(10) + "       after insert or update"
cSQL += Chr(10) + "       on INT_TITULO"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + "-- Author:		Alberto Deviciente"
cSQL += Chr(10) + "-- Create date: 07/07/2008"
cSQL += Chr(10) + "-- Description:	Trigger disparada na insercao efetuada pelo RM (CLASSIS.NET)"
cSQL += Chr(10) + "--             	Chama a Procedure pr_ContasReceber para efetuar manutencao na tabela SE1 do Protheus"
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + " "
cSQL += Chr(10) + "--Declaracao de Variaveis"
cSQL += Chr(10) + "declare "
cSQL += Chr(10) + " "
cSQL += Chr(10) + "v_cOperacao varchar2(1);"
cSQL += Chr(10) + "v_nID int;"
cSQL += Chr(10) + "v_cEmpresa varchar2(2);"
cSQL += Chr(10) + "v_cE1_FILIAL varchar2(2);"
cSQL += Chr(10) + "v_cE1_PREFIXO varchar2(3);"
cSQL += Chr(10) + "v_cE1_NUM varchar2(9);"
cSQL += Chr(10) + "v_cE1_NRDOC varchar2(23);"
cSQL += Chr(10) + "v_nE1_IDLAN float;"
cSQL += Chr(10) + "v_cE1_PARCELA varchar2(2);"
cSQL += Chr(10) + "v_cE1_TIPO varchar2(3);"
cSQL += Chr(10) + "v_cE1_NATUREZ varchar2(10);"
cSQL += Chr(10) + "v_cE1_CLIENTE varchar2(6);"
cSQL += Chr(10) + "v_cE1_LOJA varchar2(2);"
cSQL += Chr(10) + "v_cE1_NOMCLI varchar2(20);"
cSQL += Chr(10) + "v_cE1_EMISSAO varchar2(8);"
cSQL += Chr(10) + "v_cE1_VENCTO varchar2(8);"
cSQL += Chr(10) + "v_cE1_VENCREA varchar2(8);"
cSQL += Chr(10) + "v_nE1_VALOR float;"
cSQL += Chr(10) + "v_cE1_BAIXA varchar2(8);"
cSQL += Chr(10) + "v_cE1_HIST varchar2(255);"
cSQL += Chr(10) + "v_cE1_CCD varchar2(9);"
cSQL += Chr(10) + "v_cE1_SITUACA varchar2(1);"
cSQL += Chr(10) + "v_nE1_SALDO float;"
cSQL += Chr(10) + "v_nE1_DESCONT float;"
cSQL += Chr(10) + "v_nE1_MULTA float;"
cSQL += Chr(10) + "v_nE1_MULTDIA float;"
cSQL += Chr(10) + "v_nE1_JUROS float;"
cSQL += Chr(10) + "v_nE1_VALLIQ float;"
cSQL += Chr(10) + "v_cE1_VENCORI varchar2(8);"
cSQL += Chr(10) + "v_nE1_VALJUR float;"
cSQL += Chr(10) + "v_nE1_PORCJUR float;"
cSQL += Chr(10) + "v_nE1_MOEDA float;"
cSQL += Chr(10) + "v_nE1_VLCRUZ float;"
cSQL += Chr(10) + "v_cE1_STATUS varchar2(1);"
cSQL += Chr(10) + "v_cE1_ORIGEM varchar2(8);"
cSQL += Chr(10) + "v_cE1_NUMRA varchar2(20);"
cSQL += Chr(10) + "v_nE1_VLBOLSA float;"
cSQL += Chr(10) + "v_nE1_IDAPLIC float;"
cSQL += Chr(10) + "v_nE1_VLMULTA float;"
cSQL += Chr(10) + "v_cTIT_STATUS varchar2(1);"
cSQL += Chr(10) + "v_cROTGRAVA varchar2(6);"
cSQL += Chr(10) + "v_cSimbolo varchar2(10);"
cSQL += Chr(10) + "v_cmd varchar2(1000);"
cSQL += Chr(10) + "v_cTabela varchar2(6);"
cSQL += Chr(10) + "v_cMoeda varchar2(2);"
cSQL += Chr(10) + "v_cE1_ITEMD varchar2(9); --Item contabil"
cSQL += Chr(10) + "v_cE1_CLVLDB varchar2(9); --Classe de valor"
cSQL += Chr(10) + "v_cSTATUSIMPORT varchar2(1);"
cSQL += Chr(10) + "v_nE1_VLBOLP float;"
cSQL += Chr(10) + "v_cE1_PORTADO varchar2(3);"
cSQL += Chr(10) + "v_cE1_AGEDEP varchar2(5);"
cSQL += Chr(10) + "v_cE1_CONTA varchar2(10);"
cSQL += Chr(10) + "v_cE1_NUMBCO varchar2(15);"
cSQL += Chr(10) + "v_cE1_SERVICO varchar2(10);"
cSQL += Chr(10) + "v_nE1_IDBOLET float;"
cSQL += Chr(10) + "v_nE1_NUMINSC float;"
cSQL += Chr(10) + "v_nE1_PROCEL float;"
cSQL += Chr(10) + "v_nE1_VLFIES float;"
cSQL += Chr(10) + "v_cFILIALCTO varchar2(2);"
cSQL += Chr(10) + "v_cE1_TURMA varchar2(20);"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "begin"
cSQL += Chr(10) + "  for i in 1 .. INT_TITULO_pkg.newRows.count loop "
cSQL += Chr(10) + " "
cSQL += Chr(10) + "    SELECT "
cSQL += Chr(10) + "TIT_ROTGRAVA,"
cSQL += Chr(10) + "TIT_STATUSIMPORT,"
cSQL += Chr(10) + "TIT_PROCIMPORT,"
cSQL += Chr(10) + "TIT_ID,"
cSQL += Chr(10) + "TIT_STATUS,"
cSQL += Chr(10) + "cast(TIT_COLIGADA as varchar2(1)),"
cSQL += Chr(10) + "TIT_FILIAL,"
cSQL += Chr(10) + "TIT_PREFIXO,"
cSQL += Chr(10) + "TIT_IDTITULO,"
cSQL += Chr(10) + "TIT_NRDOC,"
cSQL += Chr(10) + "TIT_IDLAN,"
cSQL += Chr(10) + "TIT_PARCELA,"
cSQL += Chr(10) + "TIT_TIPO,"
cSQL += Chr(10) + "TIT_NATUREZA,"
cSQL += Chr(10) + "TIT_CLIENTE,"
cSQL += Chr(10) + "'01',"
cSQL += Chr(10) + "TIT_NOMECLI,"
cSQL += Chr(10) + "TO_CHAR(TIT_EMISSAO,'YYYYMMDD'),"
cSQL += Chr(10) + "TO_CHAR(TIT_VENCIMENTO,'YYYYMMDD'),"
cSQL += Chr(10) + "TO_CHAR(TIT_VENCIMENTO,'YYYYMMDD'),"
cSQL += Chr(10) + "TIT_VALOR,"
cSQL += Chr(10) + "TIT_HISTORICO,"
cSQL += Chr(10) + "TIT_CENTROCUSTO,"
cSQL += Chr(10) + "'0', --0=Em Carteira"
cSQL += Chr(10) + "TIT_DESCONTO,"
cSQL += Chr(10) + "TIT_MULTA,"
cSQL += Chr(10) + "TIT_MULTADIA,"
cSQL += Chr(10) + "TIT_JUROS,"
cSQL += Chr(10) + "TIT_VALORBAIXADO,"
cSQL += Chr(10) + "TO_CHAR(TIT_VENCIMENTO,'YYYYMMDD'),"
cSQL += Chr(10) + "TIT_JUROS,"
cSQL += Chr(10) + "TIT_JUROSDIA,"
cSQL += Chr(10) + "RTRIM(TIT_MOEDA),"
cSQL += Chr(10) + "TIT_VALOR,"
cSQL += Chr(10) + "TIT_STATUS,"
cSQL += Chr(10) + "'S', --S=Indica que a gravacao eh originária do Classis"
cSQL += Chr(10) + "TIT_NUMRA,"
cSQL += Chr(10) + "TIT_VALORBOLSA,"
cSQL += Chr(10) + "TIT_IDHABILITACAOFILIAL,"
cSQL += Chr(10) + "TIT_MULTA,"
cSQL += Chr(10) + "TIT_ITEMCONTABIL,"
cSQL += Chr(10) + "TIT_CLASSEVALOR,"
cSQL += Chr(10) + "TIT_VALORBOLSAPONT,"
cSQL += Chr(10) + "TIT_BANCO,"
cSQL += Chr(10) + "TIT_AGENCIA,"
cSQL += Chr(10) + "TIT_CONTABCO,"
cSQL += Chr(10) + "TIT_NOSSONUMERO,"
cSQL += Chr(10) + "TIT_SERVICO,"
cSQL += Chr(10) + "TIT_IDBOLETO,"
cSQL += Chr(10) + "TIT_NUMEROINSC,"
cSQL += Chr(10) + "TIT_PROCEL,"
cSQL += Chr(10) + "TIT_VALORFIES,"
cSQL += Chr(10) + "TIT_TURMA"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "        into "
cSQL += Chr(10) + "v_cROTGRAVA,"
cSQL += Chr(10) + "v_cSTATUSIMPORT,"
cSQL += Chr(10) + "v_cOperacao	   ,"
cSQL += Chr(10) + "v_nID,"
cSQL += Chr(10) + "v_cTIT_STATUS,"
cSQL += Chr(10) + "v_cEmpresa,"
cSQL += Chr(10) + "v_cE1_FILIAL,"
cSQL += Chr(10) + "v_cE1_PREFIXO,"
cSQL += Chr(10) + "v_cE1_NUM,"
cSQL += Chr(10) + "v_cE1_NRDOC,"
cSQL += Chr(10) + "v_nE1_IDLAN,"
cSQL += Chr(10) + "v_cE1_PARCELA,"
cSQL += Chr(10) + "v_cE1_TIPO,"
cSQL += Chr(10) + "v_cE1_NATUREZ,"
cSQL += Chr(10) + "v_cE1_CLIENTE,"
cSQL += Chr(10) + "v_cE1_LOJA,"
cSQL += Chr(10) + "v_cE1_NOMCLI,"
cSQL += Chr(10) + "v_cE1_EMISSAO,"
cSQL += Chr(10) + "v_cE1_VENCTO,"
cSQL += Chr(10) + "v_cE1_VENCREA,"
cSQL += Chr(10) + "v_nE1_VALOR,"
cSQL += Chr(10) + "v_cE1_HIST,"
cSQL += Chr(10) + "v_cE1_CCD,"
cSQL += Chr(10) + "v_cE1_SITUACA,"
cSQL += Chr(10) + "v_nE1_DESCONT,"
cSQL += Chr(10) + "v_nE1_MULTA,"
cSQL += Chr(10) + "v_nE1_MULTDIA,"
cSQL += Chr(10) + "v_nE1_JUROS,"
cSQL += Chr(10) + "v_nE1_VALLIQ,"
cSQL += Chr(10) + "v_cE1_VENCORI,"
cSQL += Chr(10) + "v_nE1_VALJUR,"
cSQL += Chr(10) + "v_nE1_PORCJUR,"
cSQL += Chr(10) + "v_cSimbolo,"
cSQL += Chr(10) + "v_nE1_VLCRUZ,"
cSQL += Chr(10) + "v_cE1_STATUS,"
cSQL += Chr(10) + "v_cE1_ORIGEM,"
cSQL += Chr(10) + "v_cE1_NUMRA,"
cSQL += Chr(10) + "v_nE1_VLBOLSA,"
cSQL += Chr(10) + "v_nE1_IDAPLIC,"
cSQL += Chr(10) + "v_nE1_VLMULTA,"
cSQL += Chr(10) + "v_cE1_ITEMD,"
cSQL += Chr(10) + "v_cE1_CLVLDB,"
cSQL += Chr(10) + "v_nE1_VLBOLP,"
cSQL += Chr(10) + "v_cE1_PORTADO,"
cSQL += Chr(10) + "v_cE1_AGEDEP,"
cSQL += Chr(10) + "v_cE1_CONTA,"
cSQL += Chr(10) + "v_cE1_NUMBCO,"
cSQL += Chr(10) + "v_cE1_SERVICO,"
cSQL += Chr(10) + "v_nE1_IDBOLET,"
cSQL += Chr(10) + "v_nE1_NUMINSC,"
cSQL += Chr(10) + "v_nE1_PROCEL,"
cSQL += Chr(10) + "v_nE1_VLFIES,"
cSQL += Chr(10) + "v_cE1_TURMA"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "from INT_TITULO where ROWID = INT_TITULO_pkg.newRows(i).rid;  "
cSQL += Chr(10) + " "
cSQL += Chr(10) + "	/* Somente executa o processamento do restante da trigger, se a inclusao na tabela foi feita atraves do CLASSIS.NET (RM)  */"
cSQL += Chr(10) + "	if ((v_cROTGRAVA = 'S') and (v_cSTATUSIMPORT = '1')) then --Verifica se a inclusao na tabela INT_TITULO foi feita atraves do CLASSIS.NET (RM)"
cSQL += Chr(10) + "		if (v_cOperacao = 'C') then --Cancelamento do titulo atraves do Classis"
cSQL += Chr(10) + "			v_cE1_BAIXA := v_cE1_BAIXA;"
cSQL += Chr(10) + "		else"
cSQL += Chr(10) + "			v_cE1_BAIXA := ' ';"
cSQL += Chr(10) + "		end if;"
cSQL += Chr(10) + " "		 
cSQL += Chr(10) + "		if length(v_cEmpresa) = 1 then "
cSQL += Chr(10) + "			v_cEmpresa := '0'||v_cEmpresa;"
cSQL += Chr(10) + "		end if;"
cSQL += Chr(10) + " "      
cSQL += Chr(10) + "		v_cTabela := 'SE1'||v_cEmpresa||'0';"
cSQL += Chr(10) + " "      
cSQL += Chr(10) + "		v_cE1_BAIXA := padr('E1_BAIXA', v_cE1_BAIXA, NULL, v_cTabela); "
cSQL += Chr(10) + " "      
cSQL += Chr(10) + "		v_cTabela := 'CTO'||v_cEmpresa||'0'; "
cSQL += Chr(10) + " "      
cSQL += Chr(10) + "		v_cmd := 'select CTO_MOEDA ';"
cSQL += Chr(10) + "		v_cmd := v_cmd || ' from '||v_cTabela;"
cSQL += Chr(10) + "		v_cmd := v_cmd || ' where CTO_FILIAL = '''||v_cE1_FILIAL||''' and  CTO_SIMB = '''||v_cSimbolo||''' and D_E_L_E_T_ = '' ''';"
cSQL += Chr(10) + "		EXECUTE IMMEDIATE v_cmd INTO v_cMoeda;"
cSQL += Chr(10) + " "			
cSQL += Chr(10) + "		v_nE1_MOEDA := cast(v_cMoeda as float);"
cSQL += Chr(10) + " "				
cSQL += Chr(10) + "		if v_cTIT_STATUS = 'B' then --Verifica se o titulo estah baixado"
cSQL += Chr(10) + "			v_nE1_SALDO := 0; "
cSQL += Chr(10) + "		else "
cSQL += Chr(10) + "			v_nE1_SALDO := v_nE1_VALOR;"
cSQL += Chr(10) + "		end if;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "		/* Executa Procedure para efetuar manutencao na tabela SE1 */"
cSQL += Chr(10) + "		pr_ContasReceber(	v_cOperacao, v_nID, v_cEmpresa, v_cE1_FILIAL, v_cE1_PREFIXO, v_cE1_NUM, "
cSQL += Chr(10) + "					v_cE1_NRDOC, v_nE1_IDLAN, v_cE1_PARCELA, v_cE1_TIPO, v_cE1_NATUREZ, v_cE1_CLIENTE, "
cSQL += Chr(10) + "					v_cE1_LOJA, v_cE1_NOMCLI, v_cE1_EMISSAO, v_cE1_VENCTO, v_cE1_VENCREA, v_nE1_VALOR, "
cSQL += Chr(10) + "					v_cE1_BAIXA, v_cE1_HIST, v_cE1_CCD, v_cE1_SITUACA, v_nE1_SALDO, v_nE1_DESCONT, "
cSQL += Chr(10) + "					v_nE1_MULTA, v_nE1_MULTDIA, v_nE1_JUROS, v_nE1_VALLIQ, v_cE1_VENCORI, v_nE1_VALJUR, "
cSQL += Chr(10) + "					v_nE1_PORCJUR, v_nE1_MOEDA, v_nE1_VLCRUZ, v_cE1_STATUS, v_cE1_ORIGEM, v_cE1_NUMRA, "
cSQL += Chr(10) + "					v_nE1_VLBOLSA, v_nE1_IDAPLIC, v_nE1_VLMULTA, v_cE1_ITEMD, v_cE1_CLVLDB, v_nE1_VLBOLP, "
cSQL += Chr(10) + "					v_cE1_PORTADO, v_cE1_AGEDEP, v_cE1_CONTA, v_cE1_NUMBCO, v_cE1_SERVICO, v_nE1_IDBOLET, "
cSQL += Chr(10) + "					v_nE1_NUMINSC, v_nE1_PROCEL, v_nE1_VLFIES, v_cE1_TURMA);"
cSQL += Chr(10) + "	 "
cSQL += Chr(10) + "   	end if;"
cSQL += Chr(10) + "  end loop; "
cSQL += Chr(10) + "end; "
if TcSqlExec(cSQL) < 0
	cMsgErr := TcSqlError()
	conout(cMsgErr) //Retornando erro durante a criação (no caso de haver um)    
	FixLog(cLogFile,"WARNING: Failed compile tr_ContasReceber -> " + cMsgErr)
else
	FixLog(cLogFile,"INFO: Sucessfullly compile tr_ContasReceber")
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ 2 - Compila a procedure pr_ContasReceber³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := "-- ============================================="
cSQL += Chr(10) + "-- Author:		Alberto Deviciente"
cSQL += Chr(10) + "-- Create date: 10/07/2008"
cSQL += Chr(10) + "-- Description:	Procedure - Efetua a inclusao na tabela INT_TITULO (tabela de integracao de Contas a Receber)"
cSQL += Chr(10) + "--              e SE1 (Contas a Receber) do Protheus"
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + "create or replace procedure pr_ContasReceber"
cSQL += Chr(10) + "("
cSQL += Chr(10) + "p_cOperacao varchar2,"
cSQL += Chr(10) + "p_nID int,"
cSQL += Chr(10) + "p_cEmpresa varchar2,"
cSQL += Chr(10) + "p_cE1_FILIAL varchar2,"
cSQL += Chr(10) + "p_cE1_PREFIXO varchar2,"
cSQL += Chr(10) + "p_cE1_NUM varchar2,"
cSQL += Chr(10) + "p_cE1_NRDOC varchar2,"
cSQL += Chr(10) + "p_nE1_IDLAN float,"
cSQL += Chr(10) + "p_cE1_PARCELA varchar2,"
cSQL += Chr(10) + "p_cE1_TIPO varchar2,"
cSQL += Chr(10) + "p_cE1_NATUREZ varchar2,"
cSQL += Chr(10) + "p_cE1_CLIENTE varchar2,"
cSQL += Chr(10) + "p_cE1_LOJA varchar2,"
cSQL += Chr(10) + "p_cE1_NOMCLI varchar2,"
cSQL += Chr(10) + "p_cE1_EMISSAO varchar2,"
cSQL += Chr(10) + "p_cE1_VENCTO varchar2,"
cSQL += Chr(10) + "p_cE1_VENCREA varchar2,"
cSQL += Chr(10) + "p_nE1_VALOR float,"
cSQL += Chr(10) + "p_cE1_BAIXA varchar2,"
cSQL += Chr(10) + "p_cE1_HIST varchar2,"
cSQL += Chr(10) + "p_cE1_CCD varchar2,"
cSQL += Chr(10) + "p_cE1_SITUACA varchar2,"
cSQL += Chr(10) + "p_nE1_SALDO float,"
cSQL += Chr(10) + "p_nE1_DECRESC float,"
cSQL += Chr(10) + "p_nE1_MULTA float,"
cSQL += Chr(10) + "p_nE1_MULTDIA float,"
cSQL += Chr(10) + "p_nE1_JUROS float,"
cSQL += Chr(10) + "p_nE1_VALLIQ float,"
cSQL += Chr(10) + "p_cE1_VENCORI varchar2,"
cSQL += Chr(10) + "p_nE1_VALJUR float,"
cSQL += Chr(10) + "p_nE1_PORCJUR float,"
cSQL += Chr(10) + "p_nE1_MOEDA float,"
cSQL += Chr(10) + "p_nE1_VLCRUZ float,"
cSQL += Chr(10) + "p_cE1_STATUS varchar2,"
cSQL += Chr(10) + "p_cE1_ORIGEM varchar2,"
cSQL += Chr(10) + "p_cE1_NUMRA varchar2,"
cSQL += Chr(10) + "p_nE1_VLBOLSA float,"
cSQL += Chr(10) + "p_nE1_IDAPLIC float,"
cSQL += Chr(10) + "p_nE1_VLMULTA float,"
cSQL += Chr(10) + "p_cE1_ITEMD varchar2, --Item contabil"
cSQL += Chr(10) + "p_cE1_CLVLDB varchar2, --Classe de valor"
cSQL += Chr(10) + "p_nE1_VLBOLP float,"
cSQL += Chr(10) + "p_cE1_PORTADO varchar2,"
cSQL += Chr(10) + "p_cE1_AGEDEP varchar2,"
cSQL += Chr(10) + "p_cE1_CONTA varchar2,"
cSQL += Chr(10) + "p_cE1_NUMBCO varchar2,"
cSQL += Chr(10) + "p_cE1_SERVICO varchar2,"
cSQL += Chr(10) + "p_nE1_IDBOLET float,"
cSQL += Chr(10) + "p_nE1_NUMINSC float,"
cSQL += Chr(10) + "p_nE1_PROCEL float,"
cSQL += Chr(10) + "p_nE1_VLFIES float,"
cSQL += Chr(10) + "p_cE1_TURMA varchar2"
cSQL += Chr(10) + ")"
cSQL += Chr(10) + " " 
cSQL += Chr(10) + "is "
cSQL += Chr(10) + " " 
cSQL += Chr(10) + "v_cE1_FILIAL varchar2(2);"
cSQL += Chr(10) + "v_cE1_PREFIXO varchar2(3);"
cSQL += Chr(10) + "v_cE1_NUM varchar2(9);"
cSQL += Chr(10) + "v_cE1_NRDOC varchar2(23);"
cSQL += Chr(10) + "v_cE1_PARCELA varchar2(2);"
cSQL += Chr(10) + "v_cE1_TIPO varchar2(3);"
cSQL += Chr(10) + "v_cE1_NATUREZ varchar2(10);"
cSQL += Chr(10) + "v_cE1_CLIENTE varchar2(6);"
cSQL += Chr(10) + "v_cE1_LOJA varchar2(2);"
cSQL += Chr(10) + "v_cE1_NOMCLI varchar2(20);"
cSQL += Chr(10) + "v_cE1_EMISSAO varchar2(8);"
cSQL += Chr(10) + "v_cE1_VENCTO varchar2(8);"
cSQL += Chr(10) + "v_cE1_VENCREA varchar2(8);"
cSQL += Chr(10) + "v_cE1_BAIXA varchar2(8);"
cSQL += Chr(10) + "v_cE1_HIST varchar2(255);"
cSQL += Chr(10) + "v_cE1_CCD varchar2(9);"
cSQL += Chr(10) + "v_cE1_SITUACA varchar2(1);"
cSQL += Chr(10) + "v_cE1_VENCORI varchar2(8);"
cSQL += Chr(10) + "v_cE1_STATUS varchar2(1);"
cSQL += Chr(10) + "v_cE1_ORIGEM varchar2(8);"
cSQL += Chr(10) + "v_cE1_NUMRA varchar2(20);"
cSQL += Chr(10) + "v_cE1_ITEMD varchar2(9); --Item contabil"
cSQL += Chr(10) + "v_cE1_CLVLDB varchar2(9); --Classe de valor"
cSQL += Chr(10) + "v_cE1_PORTADO varchar2(3);"
cSQL += Chr(10) + "v_cE1_AGEDEP varchar2(5);"
cSQL += Chr(10) + "v_cE1_CONTA varchar2(10);"
cSQL += Chr(10) + "v_cE1_NUMBCO varchar2(15);"
cSQL += Chr(10) + "v_cE1_SERVICO varchar2(10);"
cSQL += Chr(10) + "v_cE1_TURMA varchar2(20);"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "v_nRecno  nvarchar2(20);"
cSQL += Chr(10) + "v_nRecnoSE5  int;"
cSQL += Chr(10) + "v_cTabela varchar2(6);"
cSQL += Chr(10) + "v_cTablSE1 varchar2(6);"
cSQL += Chr(10) + "v_cTablSE5 varchar2(6);"
cSQL += Chr(10) + "v_cTablSA6 varchar2(6);"
cSQL += Chr(10) + "v_cmd	    varchar2(3000) := ' ';"
cSQL += Chr(10) + "v_cSeqSE5 nvarchar2(2);"
cSQL += Chr(10) + "v_cE1_OK varchar2(2);"
cSQL += Chr(10) + "v_cE1_LOTE varchar2(4);"
cSQL += Chr(10) + "v_cE1_TIPOLIQ varchar2(3);"
cSQL += Chr(10) + "v_nValor float;"
cSQL += Chr(10) + "v_cTpDoc varchar2(2);"
cSQL += Chr(10) + "v_cHistMov varchar2(255);"
cSQL += Chr(10) + "v_cE5_RECPAG varchar2(1);"
cSQL += Chr(10) + "v_cE5_BANCO varchar2(3);"
cSQL += Chr(10) + "v_cE5_AGENCIA varchar2(5);"
cSQL += Chr(10) + "v_cE5_CONTA varchar2(10);"
cSQL += Chr(10) + "v_cE5_LOTE varchar2(4);"
cSQL += Chr(10) + "v_cE5_ARQCNAB varchar2(12);"
cSQL += Chr(10) + "v_cE5_CNABOC varchar2(2);"
cSQL += Chr(10) + "v_nameBD	varchar2(30);"
cSQL += Chr(10) + "v_cFILIALSA6 varchar2(2);"
cSQL += Chr(10) + "v_qtd     number;"
cSQL += Chr(10) + "v_TblFLAN varchar2(30);"
cSQL += Chr(10) + " " 
cSQL += Chr(10) + "--Variáveis para tratamento de log"
cSQL += Chr(10) + "v_user      varchar2(50)  := 'RM';"
cSQL += Chr(10) + "v_objname   varchar2(100) := 'Processamento efetuado pela rotina pr_ContasReceber';"
cSQL += Chr(10) + "v_error     number := 0;"
cSQL += Chr(10) + "v_erro_msg  varchar2(2000) := ' ';"
cSQL += Chr(10) + "v_cChave    nvarchar2(15);"
cSQL += Chr(10) + " " 
cSQL += Chr(10) + "begin"
cSQL += Chr(10) + " "  
cSQL += Chr(10) + "	--tratamento de log"
cSQL += Chr(10) + "	v_cChave := ltrim(rtrim(cast(p_nID as varchar2)));"
cSQL += Chr(10) + " "  
cSQL += Chr(10) + "	/* Compoe o nome da tabela */"
cSQL += Chr(10) + "	v_cTabela := rtrim(ltrim(p_cEmpresa));"
cSQL += Chr(10) + "	if (length(v_cTabela) = 1) then"
cSQL += Chr(10) + "		v_cTabela := '0' || v_cTabela;"
cSQL += Chr(10) + "	end if;"
cSQL += Chr(10) + "	v_cTablSE1 := 'SE1'||v_cTabela||'0';"
cSQL += Chr(10) + "	v_cTablSE5 := 'SE5'||v_cTabela||'0';"
cSQL += Chr(10) + "	v_cTablSA6 := 'SA6'||v_cTabela||'0';"
cSQL += Chr(10) + " " 
cSQL += Chr(10) + "	--Verifica se a tabela existe "
cSQL += Chr(10) + "	v_cmd := 'select count(table_name) as qtd from ALL_TABLES where table_name = '''||v_cTablSE1||'''';"
cSQL += Chr(10) + "	EXECUTE IMMEDIATE v_cmd INTO v_qtd;"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "			--Busca a filial correta da SE1 (compartilhada ou exclusiva) "
cSQL += Chr(10) + "	pr_INT_XFILIAL(	p_cEmpresa, 'SE1', p_cE1_FILIAL, v_cE1_FILIAL);"
cSQL += Chr(10) + "	if v_qtd > 0 then"
cSQL += Chr(10) + "		"
cSQL += Chr(10) + "		v_cE1_NOMCLI := p_cE1_NOMCLI;"
cSQL += Chr(10) + "		v_cE1_HIST := p_cE1_HIST;"
cSQL += Chr(10) + "		"
cSQL += Chr(10) + "		if (p_cOperacao = 'I') or (p_cOperacao = 'U') then --Inclusao ou Alteracao"
cSQL += Chr(10) + "			--Busca a filial correta (compartilhada ou exclusiva) "
cSQL += Chr(10) + "			pr_INT_XFILIAL(	p_cEmpresa, 'SA6', p_cE1_FILIAL, v_cFILIALSA6);"
cSQL += Chr(10) + " "		        
cSQL += Chr(10) + "      	--Busca o nome da Base de Dados do RM (CLASSIS.NET) "
cSQL += Chr(10) + "      	select ltrim(rtrim(INT_DBLINK)) into v_nameBD from INT_ALIASBD where INT_SISTEMA='RM'; "
cSQL += Chr(10) + " "
cSQL += Chr(10) + "			-- Preenche com espacos em branco no final da variavel de acordo com o tamanho do campo"
cSQL += Chr(10) + "			v_cE1_FILIAL    := padr('E1_FILIAL', v_cE1_FILIAL, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_PREFIXO   := padr('E1_PREFIXO', p_cE1_PREFIXO, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_NUM       := padr('E1_NUM', p_cE1_NUM, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_NRDOC     := RPAD(p_cE1_NRDOC,23,' ');"
cSQL += Chr(10) + "			v_cE1_PARCELA   := padr('E1_PARCELA', p_cE1_PARCELA, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_TIPO      := padr('E1_TIPO', p_cE1_TIPO, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_NATUREZ   := padr('E1_NATUREZ', p_cE1_NATUREZ, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_CLIENTE   := padr('E1_CLIENTE', p_cE1_CLIENTE, NULL, v_cTablSE1); "
cSQL += Chr(10) + "			v_cE1_LOJA      := padr('E1_LOJA', p_cE1_LOJA, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_EMISSAO   := padr('E1_EMISSAO', p_cE1_EMISSAO, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_VENCTO    := padr('E1_VENCTO', p_cE1_VENCTO, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_VENCREA   := padr('E1_VENCREA', p_cE1_VENCREA, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_BAIXA     := padr('E1_BAIXA', p_cE1_BAIXA, NULL,v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_CCD       := padr('E1_CCD', p_cE1_CCD, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_SITUACA   := padr('E1_SITUACA', p_cE1_SITUACA, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_VENCORI   := padr('E1_VENCORI', p_cE1_VENCORI, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_STATUS    := padr('E1_STATUS', p_cE1_STATUS, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_ORIGEM    := padr('E1_ORIGEM', p_cE1_ORIGEM, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_NUMRA     := padr('E1_NUMRA', p_cE1_NUMRA, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_ITEMD     := padr('E1_ITEMD', p_cE1_ITEMD, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_CLVLDB    := padr('E1_CLVLDB', p_cE1_CLVLDB, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_PORTADO   := padr('E1_PORTADO', p_cE1_PORTADO, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_AGEDEP    := padr('E1_AGEDEP', p_cE1_AGEDEP, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_CONTA     := padr('E1_CONTA', p_cE1_CONTA, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_NUMBCO    := padr('E1_NUMBCO', p_cE1_NUMBCO, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_SERVICO   := padr('E1_SERVICO', p_cE1_SERVICO, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_TURMA     := padr('E1_TURMA', p_cE1_TURMA, NULL, v_cTablSE1);"
cSQL += Chr(10) + " "					
cSQL += Chr(10) + "			--Verifica se existe apostrofo no campo E1_NOMCLI e faz o tratamento necessario para nao dar erro"
cSQL += Chr(10) + "			pr_INT_Aspas(v_cE1_NOMCLI);"
cSQL += Chr(10) + "			v_cE1_NOMCLI := padr('E1_NOMCLI', v_cE1_NOMCLI, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			"
cSQL += Chr(10) + "			--Verifica se existe apostrofo no campo E1_HIST e faz o tratamento necessario para nao dar erro"
cSQL += Chr(10) + "			pr_INT_Aspas(v_cE1_HIST);"
cSQL += Chr(10) + "			v_cE1_HIST := padr('E1_HIST', v_cE1_HIST, NULL, v_cTablSE1);"
cSQL += Chr(10) + " "					
cSQL += Chr(10) + "		else"
cSQL += Chr(10) + "			-- Preenche com espacos em branco no final da variavel de acordo com o tamanho do campo"
cSQL += Chr(10) + "			v_cE1_FILIAL    := padr('E1_FILIAL', v_cE1_FILIAL, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_PREFIXO   := padr('E1_PREFIXO', p_cE1_PREFIXO, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_NUM       := padr('E1_NUM', p_cE1_NUM, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_PARCELA   := padr('E1_PARCELA', p_cE1_PARCELA, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_TIPO      := padr('E1_TIPO', p_cE1_TIPO, NULL, v_cTablSE1);"
cSQL += Chr(10) + "		end if; "
cSQL += Chr(10) + " "      
cSQL += Chr(10) + "		v_cE1_HIST := UPPER(v_cE1_HIST);"
cSQL += Chr(10) + "      "
cSQL += Chr(10) + "		if (p_cOperacao = 'I') then --Inclusao"
cSQL += Chr(10) + " "					
cSQL += Chr(10) + "			--Antes de inserir verifica se ainda nao existe o registro"
cSQL += Chr(10) + "			v_cmd := 'select count(E1_NUM) as qtd from '||v_cTablSE1||' where E1_FILIAL = '''||v_cE1_FILIAL||''' and E1_PREFIXO = '''||v_cE1_PREFIXO||''' and E1_NUM = '''||v_cE1_NUM||''' and E1_PARCELA = '''||v_cE1_PARCELA||''' and E1_TIPO = '''||v_cE1_TIPO||''' and D_E_L_E_T_ = '' '''; "
cSQL += Chr(10) + "          	EXECUTE IMMEDIATE v_cmd INTO v_qtd;"
cSQL += Chr(10) + "			if v_qtd  = 0 then --Verifica se ainda nao existe o registro na tabela SE1"
cSQL += Chr(10) + " "                    
cSQL += Chr(10) + "				--Seta a situacao do titulo para (0=Em Carteira)"
cSQL += Chr(10) + "				v_cE1_SITUACA := '0'; --0=Em Carteira"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "				--Busca o proximo recno disponivel"
cSQL += Chr(10) + "				v_cmd := 'select nvl(max(R_E_C_N_O_)+1,1) as MAXREC from '||v_cTablSE1;"
cSQL += Chr(10) + "				EXECUTE IMMEDIATE v_cmd INTO v_nRecno;"
cSQL += Chr(10) + " "							
cSQL += Chr(10) + "				--Verifica se o recno esta disponivel"
cSQL += Chr(10) + "				pr_TopConnVerif(v_nRecno, v_cTablSE1);"
cSQL += Chr(10) + " "              			
cSQL += Chr(10) + "				--Efetua a Inclusao"
cSQL += Chr(10) + "				v_cmd := 'insert into ' || v_cTablSE1;"
cSQL += Chr(10) + "				v_cmd := v_cmd || ' (E1_FILIAL,E1_PREFIXO,E1_NUM,E1_NRDOC,E1_IDLAN,E1_PARCELA,E1_TIPO,E1_NATUREZ,';"
cSQL += Chr(10) + "				v_cmd := v_cmd || 'E1_CLIENTE,E1_LOJA,E1_NOMCLI,E1_EMISSAO,E1_VENCTO,E1_VENCREA,E1_VALOR,E1_BAIXA,';"
cSQL += Chr(10) + "				v_cmd := v_cmd || 'E1_HIST,E1_CCD,E1_SITUACA,E1_SALDO,E1_DECRESC,E1_SDDECRE,E1_MULTA,E1_MULTDIA,E1_JUROS,';"
cSQL += Chr(10) + "				v_cmd := v_cmd || 'E1_VALLIQ,E1_VENCORI,E1_VALJUR,E1_PORCJUR,E1_MOEDA,E1_VLCRUZ,E1_STATUS,E1_ORIGEM,';"
cSQL += Chr(10) + "				v_cmd := v_cmd || 'E1_NUMRA,E1_VLBOLSA,E1_IDAPLIC,E1_VLMULTA,E1_ITEMD,E1_CLVLDB,E1_VLBOLP,R_E_C_N_O_,';"
cSQL += Chr(10) + "				v_cmd := v_cmd || 'E1_PORTADO,E1_AGEDEP,E1_CONTA,E1_NUMBCO,E1_SERVICO,E1_IDBOLET,E1_NUMINSC, E1_PROCEL, E1_EMIS1, E1_VLFIES, E1_TURMA)';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ' values ('''||v_cE1_FILIAL||''','''||v_cE1_PREFIXO||''','''||v_cE1_NUM||''','''||v_cE1_NRDOC||'''';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ','||cast(p_nE1_IDLAN as varchar2)||','''||v_cE1_PARCELA||''','''||v_cE1_TIPO||''','''||v_cE1_NATUREZ||'''';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ','''||v_cE1_CLIENTE||''','''||v_cE1_LOJA||''','''||v_cE1_NOMCLI||''','''||v_cE1_EMISSAO||'''';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ','''||v_cE1_VENCTO||''','''||v_cE1_VENCREA||''','||replace(cast(p_nE1_VALOR as varchar2),',','.') ||','''||v_cE1_BAIXA||'''';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ','''||v_cE1_HIST||''','''||v_cE1_CCD||''','''||v_cE1_SITUACA||''','||replace(cast(p_nE1_SALDO as varchar2),',', '.')||'';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ','||replace(cast(p_nE1_DECRESC as varchar2), ',', '.')||','||replace(cast(p_nE1_DECRESC as varchar2),',', '.')||','||replace(cast(p_nE1_MULTA as varchar2), ',', '.')||','||replace(cast(p_nE1_MULTDIA as varchar2), ',', '.')||'';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ','||replace(cast(p_nE1_JUROS as varchar2),',','.')||','||replace(cast(p_nE1_VALLIQ as varchar2),',', '.')||','''||v_cE1_VENCORI||''','||replace(cast(p_nE1_VALJUR as varchar2), ',', '.')||'';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ','||replace(cast(p_nE1_PORCJUR as varchar2),',', '.')||','||cast(p_nE1_MOEDA as varchar2)||','||replace(cast(p_nE1_VLCRUZ as varchar2), ',','.')||','''||v_cE1_STATUS||'''';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ','''||v_cE1_ORIGEM||''','''||v_cE1_NUMRA||''','||replace(cast(p_nE1_VLBOLSA as varchar2), ',','.')||','||cast(p_nE1_IDAPLIC as varchar2)||'';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ','||replace(cast(p_nE1_VLMULTA as varchar2),',','.')||','''||v_cE1_ITEMD||''','''||v_cE1_CLVLDB||''','||replace(cast(p_nE1_VLBOLP as varchar2),',','.')||','||v_nRecno||'';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ','''||v_cE1_PORTADO||''','''||v_cE1_AGEDEP||''','''||v_cE1_CONTA||''','''||v_cE1_NUMBCO||''','''||v_cE1_SERVICO||''','||cast(p_nE1_IDBOLET as varchar2)||'';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ','||cast(p_nE1_NUMINSC as varchar2)||','||cast(p_nE1_PROCEL as varchar2) || ',' || v_cE1_EMISSAO || ','||cast(p_nE1_VLFIES as varchar2) || ',''' || v_cE1_TURMA || ''')';
cSQL += Chr(10) + "				EXECUTE IMMEDIATE v_cmd;"
cSQL += Chr(10) + " "              
cSQL += Chr(10) + "				if SQLCODE = 0 then"
cSQL += Chr(10) + "					--Atualiza o Status da tabela INT_TITULO para 2=Processado"
cSQL += Chr(10) + "      			update INT_TITULO set TIT_STATUSIMPORT = '2' where TIT_ID = p_nID ;"
cSQL += Chr(10) + "      			"
cSQL += Chr(10) + "					--Atualiza os saldos de credito na SA1"
cSQL += Chr(10) + "					if v_cE1_STATUS != 'B' then"
cSQL += Chr(10) + "						pr_ContabCredito( p_cEmpresa, v_cE1_FILIAL, v_cE1_CLIENTE);"
cSQL += Chr(10) + "					end if;"
cSQL += Chr(10) + "            else"
cSQL += Chr(10) + "					-- Atualiza o registro da tabela INT_TITULO, informando a inconsistência existente"
cSQL += Chr(10) + "					update INT_TITULO set TIT_STATUSIMPORT = '3', TIT_OBSIMPORT = 'Registro ja existente na tabela '||v_cTablSE1||'. Não é permitido incluir registro duplicado.'"
cSQL += Chr(10) + "					where TIT_ID = p_nID;"
cSQL += Chr(10) + "				end if;"
cSQL += Chr(10) + "			end if;"
cSQL += Chr(10) + "		elsif (p_cOperacao = 'U') then --Alteracao"
cSQL += Chr(10) + " "					
cSQL += Chr(10) + "			--Efetua a Alteracao"
cSQL += Chr(10) + "			v_cmd := 'update ' || v_cTablSE1 || ' set';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ' E1_FILIAL = '''||v_cE1_FILIAL||''', E1_PREFIXO = '''||v_cE1_PREFIXO||''', E1_NUM = '''||v_cE1_NUM||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_NRDOC = '''||v_cE1_NRDOC||''', E1_IDLAN = '||cast(p_nE1_IDLAN as varchar2)||'';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_PARCELA = '''||v_cE1_PARCELA||''', E1_TIPO = '''||v_cE1_TIPO||''', E1_NATUREZ = '''||v_cE1_NATUREZ||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_CLIENTE = '''||v_cE1_CLIENTE||''', E1_LOJA = '''||v_cE1_LOJA||''', E1_NOMCLI = '''||v_cE1_NOMCLI||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_EMISSAO = '''||v_cE1_EMISSAO||''', E1_VENCTO = '''||v_cE1_VENCTO||''', E1_VENCREA = '''||v_cE1_VENCREA||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_VALOR = '||replace(cast(p_nE1_VALOR as varchar2),',','.')||', E1_BAIXA = '''||v_cE1_BAIXA||''', E1_HIST = '''||v_cE1_HIST||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_CCD = '''||v_cE1_CCD||''', E1_SALDO = '||replace(cast(p_nE1_SALDO as varchar2),',','.')||'';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_DECRESC = '||replace(cast(p_nE1_DECRESC as varchar2), ',', '.')||', E1_SDDECRE = '||replace(cast(p_nE1_DECRESC as varchar2),',','.')||', E1_MULTA = '||replace(cast(p_nE1_MULTA as varchar2),',','.')||'';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_MULTDIA = '||replace(cast(p_nE1_MULTDIA as varchar2),',','.')||', E1_JUROS = '||replace(cast(p_nE1_JUROS as varchar2),',','.')||'';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_VALLIQ = '||replace(cast(p_nE1_VALLIQ as varchar2), ',','.')||', E1_VENCORI = '''||v_cE1_VENCORI||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_VALJUR = '||replace(cast(p_nE1_VALJUR as varchar2), ',','.')||', E1_PORCJUR = '||replace(cast(p_nE1_PORCJUR as varchar2),',','.')||'';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_MOEDA = '||replace(cast(p_nE1_MOEDA as varchar2), ',','.')||', E1_VLCRUZ = '||replace(cast(p_nE1_VLCRUZ as varchar2), ',','.')||'';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_STATUS = '''||v_cE1_STATUS||''', E1_ORIGEM = '''||v_cE1_ORIGEM||''', E1_NUMRA = '''||v_cE1_NUMRA||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_VLBOLSA = '||replace(cast(p_nE1_VLBOLSA as varchar2),',','.')||', E1_IDAPLIC = '||cast(p_nE1_IDAPLIC as varchar2)||'';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_VLMULTA = '||replace(cast(p_nE1_VLMULTA as varchar2),',','.')||', E1_ITEMD = '''||v_cE1_ITEMD||''', E1_CLVLDB = '''||v_cE1_CLVLDB||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_VLBOLP = '||replace(cast(p_nE1_VLBOLP as varchar2), ',','.')||'';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_PORTADO = '''||v_cE1_PORTADO||''', E1_AGEDEP = '''||v_cE1_AGEDEP||''', E1_CONTA = '''||v_cE1_CONTA||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_NUMBCO = '''||v_cE1_NUMBCO||''', E1_SERVICO = '''||v_cE1_SERVICO||''', E1_IDBOLET = '||cast(p_nE1_IDBOLET as varchar2)||'';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_NUMINSC = '||cast(p_nE1_NUMINSC as varchar2)||', E1_PROCEL = '||cast(p_nE1_PROCEL as varchar2)||', E1_VLFIES = '||cast(p_nE1_VLFIES as varchar2)||', E1_TURMA = '''||v_cE1_TURMA||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ' where E1_FILIAL = '''||v_cE1_FILIAL||''' and E1_PREFIXO = '''||v_cE1_PREFIXO||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ' and E1_NUM = '''||v_cE1_NUM||''' and E1_PARCELA = '''||v_cE1_PARCELA||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ' and E1_TIPO = '''||v_cE1_TIPO||''' and D_E_L_E_T_ = '' ''';"
cSQL += Chr(10) + "			EXECUTE IMMEDIATE v_cmd;"
cSQL += Chr(10) + " "	  
cSQL += Chr(10) + "			if SQLCODE = 0 then"
cSQL += Chr(10) + "				--Atualiza o Status da tabela INT_TITULO para 2=Processado"
cSQL += Chr(10) + "				update INT_TITULO set TIT_STATUSIMPORT = '2' where TIT_ID = p_nID;"
cSQL += Chr(10) + "				--Atualiza os saldos de credito na SA1"
cSQL += Chr(10) + "				if v_cE1_STATUS != 'B' then"
cSQL += Chr(10) + "					pr_ContabCredito( p_cEmpresa, v_cE1_FILIAL, v_cE1_CLIENTE);"
cSQL += Chr(10) + "				end if;"
cSQL += Chr(10) + " "				
cSQL += Chr(10) + "			end if;"
cSQL += Chr(10) + "		elsif (p_cOperacao = 'D') then --Exclusao (Apenas para titulos de Processo Seletivo)"
cSQL += Chr(10) + "			--Efetua a Exclusao Lógica"
cSQL += Chr(10) + "			v_cmd := 'update ' || v_cTablSE1 || ' set D_E_L_E_T_ = ''*'', R_E_C_D_E_L_ = R_E_C_N_O_';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ' where E1_IDLAN = '||cast(p_nE1_IDLAN as varchar2)||'';"
cSQL += Chr(10) + "			EXECUTE IMMEDIATE v_cmd;"
cSQL += Chr(10) + " "	  
cSQL += Chr(10) + "			if SQLCODE = 0 then"
cSQL += Chr(10) + "				--Atualiza o Status da tabela INT_TITULO para 2=Processado"
cSQL += Chr(10) + "				update INT_TITULO set TIT_STATUSIMPORT = '2' where TIT_ID = p_nID;"
cSQL += Chr(10) + "			end if;"
cSQL += Chr(10) + "		elsif (p_cOperacao = 'C') then --Cancelamento do titulo atraves do Classis"
cSQL += Chr(10) + "			v_cE1_OK := ' ' ;"
cSQL += Chr(10) + "			v_cE1_LOTE := ' ' ;"
cSQL += Chr(10) + "			v_cE1_TIPOLIQ := ' ' ;"
cSQL += Chr(10) + "			v_cE1_NUMBCO := ' ' ;"
cSQL += Chr(10) + "			v_cE1_STATUS := 'B'; --B=Baixado "
cSQL += Chr(10) + "			v_cE5_BANCO := ' ' ;"
cSQL += Chr(10) + "			v_cE5_AGENCIA := ' ' ;"
cSQL += Chr(10) + "			v_cE5_CONTA := ' ' ;"
cSQL += Chr(10) + "			v_cE5_LOTE := ' ' ;"
cSQL += Chr(10) + "			v_cE5_ARQCNAB := ' ' ;"
cSQL += Chr(10) + "			v_cE5_CNABOC := ' ' ;"
cSQL += Chr(10) + " "				 
cSQL += Chr(10) + "			-- Preenche com espacos em branco no final da variavel de acordo com o tamanho do campo "
cSQL += Chr(10) + "			v_cE1_FILIAL :=  padr('E1_FILIAL', v_cE1_FILIAL, NULL, v_cTablSE1) ;"
cSQL += Chr(10) + "			v_cE1_PREFIXO :=   padr('E1_PREFIXO', p_cE1_PREFIXO, NULL, v_cTablSE1) ;"
cSQL += Chr(10) + "			v_cE1_NUM :=   padr('E1_NUM', p_cE1_NUM, NULL, v_cTablSE1) ;"
cSQL += Chr(10) + "			v_cE1_PARCELA :=   padr('E1_PARCELA', p_cE1_PARCELA, NULL, v_cTablSE1) ;"
cSQL += Chr(10) + "			v_cE1_TIPO :=   padr('E1_TIPO', p_cE1_TIPO, NULL, v_cTablSE1) ;"
cSQL += Chr(10) + "			v_cE1_CLIENTE :=   padr('E1_CLIENTE', p_cE1_CLIENTE, NULL, v_cTablSE1) ;"
cSQL += Chr(10) + "			v_cE1_LOJA :=   padr('E1_LOJA', p_cE1_LOJA, NULL, v_cTablSE1) ;"
cSQL += Chr(10) + "			v_cE1_OK :=  padr('E1_OK', v_cE1_OK, NULL, v_cTablSE1) ;"
cSQL += Chr(10) + "			v_cE1_LOTE :=  padr('E1_LOTE', v_cE1_LOTE, NULL, v_cTablSE1) ;"
cSQL += Chr(10) + "			v_cE1_TIPOLIQ :=  padr('E1_TIPOLIQ', v_cE1_TIPOLIQ, NULL, v_cTablSE1) ;"
cSQL += Chr(10) + "			v_cE1_NUMBCO :=  padr('E1_NUMBCO', p_cE1_NUMBCO, NULL, v_cTablSE1) ;"
cSQL += Chr(10) + "			v_cE1_NATUREZ :=  padr('E1_NATUREZ', p_cE1_NATUREZ, NULL, v_cTablSE1) ;"
cSQL += Chr(10) + "			v_cE5_BANCO :=  padr('E5_BANCO', v_cE5_BANCO, NULL, v_cTablSE5) ;"
cSQL += Chr(10) + "			v_cE5_AGENCIA :=  padr('E5_AGENCIA', v_cE5_AGENCIA, NULL, v_cTablSE5) ;"
cSQL += Chr(10) + "			v_cE5_CONTA :=  padr('E5_CONTA', v_cE5_CONTA, NULL, v_cTablSE5) ;"
cSQL += Chr(10) + "			v_cE5_LOTE :=  padr('E5_LOTE', v_cE5_LOTE, NULL, v_cTablSE5) ;"
cSQL += Chr(10) + "			v_cE5_ARQCNAB :=  padr('E5_ARQCNAB', v_cE5_ARQCNAB, NULL, v_cTablSE5) ;"
cSQL += Chr(10) + "			v_cE5_CNABOC :=  padr('E5_CNABOC', v_cE5_CNABOC, NULL, v_cTablSE5) ;"
cSQL += Chr(10) + "			v_cE1_BAIXA :=  padr('E1_BAIXA', nvl(p_cE1_BAIXA, ' '), NULL, v_cTablSE1) ;"
cSQL += Chr(10) + "			v_cE1_EMISSAO :=  padr('E1_EMISSAO', nvl(p_cE1_EMISSAO, ' '), NULL, v_cTablSE1) ;"
cSQL += Chr(10) + " "				 
cSQL += Chr(10) + "			--Verifica se existe apostrofo no campo E1_HIST e faz o tratamento necessario para nao dar erro "
cSQL += Chr(10) + "			pr_INT_Aspas(v_cE1_HIST);"
cSQL += Chr(10) + "			v_cE1_HIST := padr('E1_HIST', v_cE1_HIST, NULL, v_cTablSE1);"
cSQL += Chr(10) + " "				 
cSQL += Chr(10) + "			--Verifica se existe apostrofo no campo E1_NOMCLI e faz o tratamento necessario para nao dar erro "
cSQL += Chr(10) + "			pr_INT_Aspas(v_cE1_NOMCLI);"
cSQL += Chr(10) + "			v_cE1_NOMCLI := padr('E1_NOMCLI', v_cE1_NOMCLI, NULL, v_cTablSE1);"
cSQL += Chr(10) + " "			
cSQL += Chr(10) + "			--Atualiza a tabela SE1 baixando o titulo por DACAO"
cSQL += Chr(10) + "			v_cmd := 'update ' || v_cTablSE1 ;"
cSQL += Chr(10) + "			v_cmd := v_cmd || ' set E1_OK = '''||v_cE1_OK||''', E1_BAIXA = '''||v_cE1_BAIXA||''', E1_LOTE = '''||v_cE1_LOTE||''', ' ;"
cSQL += Chr(10) + "			v_cmd := v_cmd || ' E1_MOVIMEN = '''||v_cE1_EMISSAO||''', E1_DESCONT = '||replace(cast(p_nE1_VALOR as varchar2),',','.')||', ' ;"
cSQL += Chr(10) + "			v_cmd := v_cmd || ' E1_MULTA = ''0'', E1_JUROS = ''0'', E1_CORREC = ''0'', ';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ' E1_VALLIQ = ''0'', E1_SALDO = ''0'', E1_STATUS = '''||v_cE1_STATUS||''', ';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ' E1_NUMBCO = '''||v_cE1_NUMBCO||''', E1_TIPOLIQ = '''||v_cE1_TIPOLIQ||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ' where E1_FILIAL = '''||v_cE1_FILIAL||''' and E1_PREFIXO = '''||v_cE1_PREFIXO||''' and E1_NUM = '''||v_cE1_NUM||''' and E1_PARCELA = '''||v_cE1_PARCELA||''' and E1_TIPO = '''||v_cE1_TIPO||''' and D_E_L_E_T_ = '' ''';"
cSQL += Chr(10) + "			EXECUTE IMMEDIATE v_cmd;"
cSQL += Chr(10) + " "			
cSQL += Chr(10) + "			if SQLCODE = 0 then"
cSQL += Chr(10) + "				--Busca a Proxima sequencia de baixa"
cSQL += Chr(10) + "				v_cmd := '(select  nvl(MAX(E5_SEQ)+1,1) from '||v_cTablSE5;"
cSQL += Chr(10) + "				v_cmd := v_cmd || ' where E5_FILIAL = '''||v_cE1_FILIAL||''' and E5_PREFIXO = '''||v_cE1_PREFIXO||''' and E5_NUMERO = '''||v_cE1_NUM||'''';"
cSQL += Chr(10) + "				v_cmd := v_cmd || '  and E5_PARCELA = '''||v_cE1_PARCELA||''' and E5_TIPO = '''||v_cE1_TIPO||''' and E5_CLIFOR = '''||v_cE1_CLIENTE||'''';"
cSQL += Chr(10) + "				v_cmd := v_cmd || '  and E5_LOJA = '''||v_cE1_LOJA||''' and E5_TIPODOC IN (''CP'',''BA'',''VL'',''V2'',''LJ'') AND D_E_L_E_T_ = '' '') ';"
cSQL += Chr(10) + "				EXECUTE IMMEDIATE v_cmd into v_cSeqSE5;"
cSQL += Chr(10) + " "				
cSQL += Chr(10) + "				if ltrim(rtrim(v_cSeqSE5)) = 1 then"
cSQL += Chr(10) + "					v_cSeqSE5 := '0' || v_cSeqSE5 ;"
cSQL += Chr(10) + "				end if;"
cSQL += Chr(10) + "				--Gera registros na tabela SE5"
cSQL += Chr(10) + "				v_nValor   := p_nE1_VALOR ;"
cSQL += Chr(10) + "				v_cHistMov := 'Desconto s/Receb.Titulo';"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "				if v_cE1_SITUACA IN ('2','7') then"
cSQL += Chr(10) + "					v_cTpDoc := 'D2'; "
cSQL += Chr(10) + "				else"
cSQL += Chr(10) + "					v_cTpDoc := 'DC' ;"
cSQL += Chr(10) + "				end if; "
cSQL += Chr(10) + "				if v_cE1_TIPO NOT IN ('RA ','NCC') then"
cSQL += Chr(10) + "					v_cE5_RECPAG := 'R';"
cSQL += Chr(10) + "				else"
cSQL += Chr(10) + "					v_cE5_RECPAG := 'P';"
cSQL += Chr(10) + "				end if;"
cSQL += Chr(10) + " "				
cSQL += Chr(10) + "				/* Busca o proximo recno disponivel da SE5 */"
cSQL += Chr(10) + "				v_cmd := 'select nvl(max(R_E_C_N_O_)+1, 1) from '|| v_cTablSE5 ;"
cSQL += Chr(10) + "				EXECUTE IMMEDIATE v_cmd into v_nRecnoSE5 ;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "				/* Verifica se o recno esta disponivel */"
cSQL += Chr(10) + "				pr_TopConnVerif( v_nRecnoSE5, v_cTablSE5);"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "				v_cmd := 'INSERT INTO ' || v_cTablSE5;"
cSQL += Chr(10) + "				v_cmd := v_cmd || '(E5_FILIAL,E5_FILORIG,E5_BANCO,E5_AGENCIA,E5_CONTA,E5_DATA,E5_VALOR,E5_NATUREZ,E5_RECPAG,E5_LA,E5_TIPODOC,';"
cSQL += Chr(10) + "				v_cmd := v_cmd || 'E5_HISTOR,E5_LOTE,E5_PREFIXO,E5_NUMERO,E5_PARCELA,E5_TIPO,E5_SEQ,E5_CLIENTE,E5_CLIFOR,E5_LOJA,';"
cSQL += Chr(10) + "				v_cmd := v_cmd || 'E5_BENEF,E5_DTDIGIT,E5_MOTBX,E5_DTDISPO,E5_ARQCNAB,E5_CNABOC,R_E_C_N_O_)';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ' VALUES ' ;"
cSQL += Chr(10) + "				v_cmd := v_cmd || '('''||v_cE1_FILIAL||''','''||v_cE1_FILIAL||''','''||v_cE5_BANCO||''','''||v_cE5_AGENCIA||''','''||v_cE5_CONTA||''', '''||v_cE1_BAIXA||''',';"
cSQL += Chr(10) + "				v_cmd := v_cmd || replace(cast(v_nValor as varchar2),',','.')||','''||v_cE1_NATUREZ||''','''||v_cE5_RECPAG||''',''N'','''||v_cTpDoc||''','''||v_cHistMov||''',';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ''''||v_cE5_LOTE||''','''||v_cE1_PREFIXO||''','''||v_cE1_NUM||''','''||v_cE1_PARCELA||''','''||v_cE1_TIPO||''',';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ''''||v_cSeqSE5||''','''||v_cE1_CLIENTE||''','''||v_cE1_CLIENTE||''','''||v_cE1_LOJA||''','''||v_cE1_NOMCLI||''',';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ''''||to_char(sysdate, 'YYYYMMDD')||''',''CCL'','''||v_cE1_EMISSAO||''','''||v_cE5_ARQCNAB||''','''||v_cE5_CNABOC||''', '||cast(v_nRecnoSE5 as varchar2)||')';"
cSQL += Chr(10) + "				EXECUTE IMMEDIATE v_cmd ;"
cSQL += Chr(10) + " "				
cSQL += Chr(10) + "				v_nValor   := 0; "
cSQL += Chr(10) + "				v_cHistMov := v_cE1_HIST ;"
cSQL += Chr(10) + "				if v_cE1_SITUACA IN ('2','7') then"
cSQL += Chr(10) + "					v_cTpDoc := 'V2' ;"
cSQL += Chr(10) + "				else"
cSQL += Chr(10) + "					v_cTpDoc := 'BA';"
cSQL += Chr(10) + "				end if;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "				/* Busca o proximo recno disponivel da SE5 */"
cSQL += Chr(10) + "				v_cmd := 'select nvl(max(R_E_C_N_O_)+1, 1) from '||v_cTablSE5 ;"
cSQL += Chr(10) + "				EXECUTE IMMEDIATE v_cmd into v_nRecnoSE5 ;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "				v_cmd := 'INSERT INTO ' || v_cTablSE5 ;"
cSQL += Chr(10) + "				v_cmd := v_cmd || '(E5_FILIAL,E5_FILORIG,E5_BANCO,E5_AGENCIA,E5_CONTA,E5_DATA,E5_VALOR,E5_NATUREZ,E5_RECPAG,E5_LA,E5_TIPODOC,' ;"
cSQL += Chr(10) + "				v_cmd := v_cmd || 'E5_HISTOR,E5_LOTE,E5_PREFIXO,E5_NUMERO,E5_PARCELA,E5_TIPO,E5_SEQ,E5_CLIENTE,E5_CLIFOR,E5_LOJA,';"
cSQL += Chr(10) + "				v_cmd := v_cmd || 'E5_BENEF,E5_DTDIGIT,E5_MOTBX,E5_DTDISPO,E5_ARQCNAB,E5_CNABOC,E5_VLJUROS,E5_VLMULTA,E5_VLDESCO,E5_VLCORRE,R_E_C_N_O_)';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ' VALUES ' ;"
cSQL += Chr(10) + "				v_cmd := v_cmd || '('''||v_cE1_FILIAL||''','''||v_cE1_FILIAL||''','''||v_cE5_BANCO||''','''||v_cE5_AGENCIA||''','''||v_cE5_CONTA||''', '''||v_cE1_BAIXA||''',';"
cSQL += Chr(10) + "				v_cmd := v_cmd || replace(cast(v_nValor as varchar2),',','.')||','''||v_cE1_NATUREZ||''','''||v_cE5_RECPAG||''',''N'','''||v_cTpDoc||''','''||v_cHistMov||''',' ;"
cSQL += Chr(10) + "				v_cmd := v_cmd || ''''||v_cE5_LOTE||''','''||v_cE1_PREFIXO||''','''||v_cE1_NUM||''','''||v_cE1_PARCELA||''','''||v_cE1_TIPO||''',';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ''''||v_cSeqSE5||''','''||v_cE1_CLIENTE||''','''||v_cE1_CLIENTE||''','''||v_cE1_LOJA||''','''||v_cE1_NOMCLI||''',' ;"
cSQL += Chr(10) + "				v_cmd := v_cmd || ''''||to_char(sysdate, 'YYYYMMDD')||''',''CCL'','''||v_cE1_EMISSAO||''','''||v_cE5_ARQCNAB||''','''||v_cE5_CNABOC||''',' ;"
cSQL += Chr(10) + "				v_cmd := v_cmd || '0,0,'||replace(cast(p_nE1_VALOR as varchar2),',','.')||',0,'||cast(v_nRecnoSE5 as varchar2)||')' ;"
cSQL += Chr(10) + "				EXECUTE IMMEDIATE v_cmd;"
cSQL += Chr(10) + " "				
cSQL += Chr(10) + "				if SQLCODE = 0 then"
cSQL += Chr(10) + "					--Atualiza o Status da tabela INT_TITULO para 2=Processado"
cSQL += Chr(10) + "					update INT_TITULO set TIT_STATUSIMPORT = '2' where TIT_ID = p_nID;"
cSQL += Chr(10) + "					--Atualiza os saldos de credito na SA1"
cSQL += Chr(10) + "					if v_cE1_STATUS <> 'B' then"
cSQL += Chr(10) + "						pr_ContabCredito(p_cEmpresa, v_cE1_FILIAL, v_cE1_CLIENTE);"
cSQL += Chr(10) + "					end if;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "				end if; "
cSQL += Chr(10) + " "					
cSQL += Chr(10) + "			end if;"
cSQL += Chr(10) + " "				
cSQL += Chr(10) + "		else"
cSQL += Chr(10) + "			update INT_TITULO set TIT_STATUSIMPORT = '3', TIT_OBSIMPORT = 'Opcao desconhecida inserida no campo [TIT_PROCIMPORT]'"
cSQL += Chr(10) + "			where TIT_ID = p_nID;"
cSQL += Chr(10) + "		end if;"
cSQL += Chr(10) + "	else"
cSQL += Chr(10) + "		-- Atualiza o registro da tabela INT_TITULO, informando a inconsistência existente"
cSQL += Chr(10) + "		update INT_TITULO set TIT_STATUSIMPORT = '3', TIT_OBSIMPORT = 'A tabela ['||v_cTablSE1||'] não existe. Verifique se a empresa informada no campo [TIT_COLIGADA] está correta.'	"
cSQL += Chr(10) + "		where TIT_ID = p_nID;"
cSQL += Chr(10) + "	end if;"
cSQL += Chr(10) + " "  
cSQL += Chr(10) + "--Tratamento de erro"
cSQL += Chr(10) + "EXCEPTION"
cSQL += Chr(10) + "WHEN OTHERS THEN"
cSQL += Chr(10) + "  v_error := SQLCODE;"
cSQL += Chr(10) + "  v_erro_msg := SQLERRM;"
cSQL += Chr(10) + "  --Insere o log na tabela LOG_TRANSACTION"
cSQL += Chr(10) + "  pr_InsertLogTransaction (v_cmd,v_user,v_objname,v_error,v_cChave,'I',v_erro_msg);"
cSQL += Chr(10) + " "  
cSQL += Chr(10) + "end pr_ContasReceber;"
if TcSqlExec(cSQL) < 0
	cMsgErr := TcSqlError()
	conout(cMsgErr) //Retornando erro durante a criação (no caso de haver um)    
	FixLog(cLogFile,"WARNING: Failed compile pr_ContasReceber -> " + cMsgErr)
else
	FixLog(cLogFile,"INFO: Sucessfullly compile pr_ContasReceber")
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³3 - Dropa o campo TIT_PRODUTO da INT_TITULO (caso houver)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aFields,'TIT_PRODUTO')
aAdd(aFields,'TIT_NENSINO')
aAdd(aFields,'TIT_PLNPAG')
For nI := 1 to len(aFields)
	cSQL := " SELECT COUNT(*) QTD FROM ALL_TAB_COLUMNS WHERE TABLE_NAME = 'INT_TITULO' AND COLUMN_NAME = '" + aFields[nI] + "'"
	iif(Select('CAMPOS')>0,CAMPOS->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cSQL), "CAMPOS", .F., .F.)
	If CAMPOS->QTD > 0
		cSQL := " ALTER TABLE INT_TITULO DROP ( " + aFields[nI] + " ) CASCADE CONSTRAINT 
		if TcSqlExec(cSQL) < 0
			cMsgErr := TcSqlError()
			conout(cMsgErr) //Retornando erro durante a criação (no caso de haver um)    
			FixLog(cLogFile,"WARNING: Failed drop field " + aFields[nI] + " " + cMsgErr)
		else
			FixLog(cLogFile,"INFO: Sucessfullly drop field " + aFields[nI])
		endif	
	Else
		FixLog(cLogFile,"INFO: The Field " + aFields[nI] + " not exists in INT_TITULO")
	endif
Next nI
	
Return