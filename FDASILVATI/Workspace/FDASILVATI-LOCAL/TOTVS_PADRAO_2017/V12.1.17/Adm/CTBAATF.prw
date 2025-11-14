#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'CTBAATF.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} CTBAATF
Rotina de contabilização dos processos que foram executados com a
configuração da contabilização como Off-Line, com processamento
Multi-Thread.

@author marylly.araujo
@since 13/01/2014
@version MP12
/*/
//-------------------------------------------------------------------

Function CTBAATF()
Local bProcess	:= {|oSelf| Iif(CtbValiDt(,dDataBase  ,,,,{"ATF001"},),CTATFMTR(oSelf),.F.) }    
Local cPerg		:= "CTBAATF"
Local aInfo		:= {}
Local oProcesso	:= Nil

//Função de criação de perguntes SX1 e HLP (ENGSX1 e ENGHLP)

CtbAtfSx1()

/*
 * Botão para visualização do log de processamento da Contabilização Off-Line
 */
Aadd(aInfo,{STR0001, { || ProcLogView(,FunName()) },"WATCH" }) //"Visualizar"

oProcesso := tNewProcess():New("CTBAATF",;
									STR0026,; //"Contabilização Off-Line do Ativo Fixo"
									bProcess,;
									STR0027,; //"Rotina para contabilização dos registros do ambiente Ativo Fixo que foram contabilizados de forma off-line."
									cPerg,;
									aInfo,;
									.T.,;
									5,;
									STR0028,; //"Descrição do painel Auxiliar"
									.T.)


Return

//-------------------------------------------------------------------
/*/{Protheus.doc} CTATFMTR
Função de controle e execução das tarefas de cada Thread, de acordo com
quantidade de threads definidas pelo usuário.

@author marylly.araujo
@since 13/01/2014
@version MP12
/*/
//-------------------------------------------------------------------
Function CTATFMTR(oProcesso)
Local lRet			:= .T.
Local nQtdProc		:= GetMv("MV_ATFCTHR", .F., 1 )
Local oIPC			:= Nil
Local nContProc		:= 0
Local cRotThread	:= FunName()
Local cChave		:= cRotThread + "_" + AllTrim(SM0->M0_CODIGO) + "_" + StrTran(AllTrim(xFilial("SN4")), " ", "_")
Local cMostraLanc	:= MV_PAR01
Local cAglutLanc	:= MV_PAR02
Local dDtInicial	:= MV_PAR03
Local dDtFinal		:= MV_PAR04
Local cRotATF		:= MV_PAR05
Local cQuebraPrc	:= MV_PAR06
Local cConsidFil	:= MV_PAR07
Local nAtvJaClas	:= MV_PAR08
Local cAlsTabReg	:= cRotThread + "_" + AllTrim(SM0->M0_CODIGO) + "_" + StrTran(AllTrim(xFilial("SN4")), " ", "_")
Local nQtdTotal		:= 0
Local nQtdLote		:= 0
Local nIniLote		:= 0
Local nFinLote		:= 0
Local bProcCTB		:= { || }
Local lUsaFlag		:= GETMV("MV_CTBFLAG",.F.,.F.)
Local cIdCV8		:= ''
Local aSelFil		:= {}
Local aTmpFil		:= {}
Local lCtbInTran	:= .F.


//Validacao para o bloqueio do processo
If !CtbValiDt(,dDataBase  ,,,,{"ATF001"},)
	lRet := .F.
EndIf

If lRet .And. nQtdProc > 30
	Help(" ",1,"CTBATFTRD",,STR0029,1,0) //"Quantidade de Thread não permitida. São permitidas até 30 thread para o processamento da contabilização off-line."
	lRet := .F.
EndIf

If lRet .AND. nQtdProc > 1
	lCtbInTran := CTBINTRAN(1,cMostraLanc == 1)
	
	If !lCtbInTran
		lRet := MsgYesNo(STR0030,STR0031)//"O processamento será feito sem multithread. Concorda com operação?" ##"Atenção"
		nQtdProc := 1 // Definido para não processar com multiplas threads.
	EndIf
EndIf

If lRet .AND. cConsidFil == 1
	aSelFil := AdmGetFil(.F.,.T.,"SN4")
	If Empty(aSelFil)
		Help(" ",1,"CTBATFIL",,STR0032, 1, 0 ) //"Selecione uma filial para busca de dados." 
		lRet := .F.
	EndIf
EndIf

/*
 * Definição de Quais Processos do Ativo Fixo serão contabilizados na Execução desta Rotina
 * 01 = Aquisição
 * 02 = Depreciação
 * 03 = Outros Movimentos
 * 04 = Todas as Rotinas
 */
If lRet
	CTATFDADOS(cRotATF,@cAlsTabReg,dDtInicial,dDtFinal,cConsidFil,aSelFil,aTmpFil,nAtvJaClas)
EndIf

bProcCTB := { || CTATFCTB( cRotATF, cAlsTabReg ,nIniLote, nFinLote, cQuebraPrc, cAglutLanc, cMostraLanc, lUsaFlag, cConsidFil) }

ProcLogIni( {},FunName(),,@cIdCV8 )
ProcLogAtu( "INICIO" , STR0033 ,,,.T. ) // "Contabilização Off-Line dos Processos do Ambiente Ativo Fixo"

/*
 * Verifica se o processamento será Multi-Thread
 */
If lRet .AND. nQtdProc > 1
	
	/*
	 * Trava a rotina para não ter acesso concorrente
	 */
	If !LockByName( cChave, .F. , .F. )
		Help( " " ,1, cChave ,, STR0034 ,1, 0 ) //"Outro usuário está usando a rotina. Tente novamente mais tarde."
	Else
		nQtdTotal	:= (cAlsTabReg)->(RecCount())
		nQtdLote	:= ROUND(ABS(nQtdTotal / nQtdProc),0)
		
		/*
		 * Objeto do Controlador de Threads (Instancia para Execução das Threads)
		 */
		oIPC := FWIPCWait():New( cRotThread + "_" + AllTrim(STR(SM0->(RECNO()))) , 10000 )
		
		/*
		 * Inicia as Threads
		 */
		oIPC:SetThreads( nQtdProc )
		
		/*
		 * Informa o Ambiente Para Execução da Thread
		 */
		oIPC:SetEnvironment( cEmpAnt , cFilAnt )
		
		/*
		 * Função para ser executada na Thread
		 */
		oIPC:Start( "CTATFCTB" )
		
		Sleep( 600 )
		ProcRegua( nQtdTotal )
		
		/*
		 * Abertura de Threads
		 */
		For nContProc := 1 To nQtdProc
			
			oProcesso:IncRegua1(STR0035) //"Iniciando contabilização dos registros off-line..."
			
			IncProc()
			
			/*
			 * Definição do ínicio do intervalo de registros que será processado em cada Thread
			 */
			If nContProc == 1
				nIniLote	:= 1
			Else
				nIniLote	+= nQtdLote
			EndIf
			
			/*
			 * Definição do final do intervalo de registros que será processado em cada Thread
			 */
			If nContProc == nQtdProc
				nFinLote	:= nQtdTotal
			Else
				nFinLote	:=	nIniLote + nQtdLote
			EndIf
			
			/*
			 * Inicia a execução da função na Threads
			 */				
			oIPC:Go( cRotATF, cAlsTabReg ,nIniLote, nFinLote, cQuebraPrc, cAglutLanc, cMostraLanc, lUsaFlag, cConsidFil)
		Next nContProc
				
		/*
		 * Fechamento das Threads Iniciadas (O método aguarda o encerramentos de todas as Threads antes de retornar ao controle.
		 */
		oIPC:Stop()
		
		FreeObj(oIPC)
		oIPC := Nil
		
		/*
		 * Destrava rotina após finalizar a execução das Threads
		 */
		UnLockByName( cChave, .F. , .F. )
		ProcLogAtu( "MENSAGEM",  STR0036 ,,,.T. )	//"Processo concluido sem ocorrências"
	EndIf
ElseIf lRet .AND. nQtdProc == 1
	Eval(bProcCTB)
	ProcLogAtu( "MENSAGEM",  STR0036 ,,,.T. )	//"Processo concluido sem ocorrências"
Else
	ProcLogAtu( "MENSAGEM",  STR0037 ,,,.T. )	//"Processo de contabilização cancelado."
EndIf

If Select(cAlsTabReg) > 0
	/*
	 * Fecha área de trabalho
	 */
	(cAlsTabReg)->(DbCloseArea())
	
	/*
	 * Verifica se a tabela existe no banco de dados e exclui
	 */
	If TcCanOpen(cAlsTabReg)
		TcDelFile(cAlsTabReg)
	EndIf
EndIf

ProcLogView(cFilAnt,FunName(),,cIdCV8)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CTATFQSN4
Função de busca dos dados da tabela SN4 das movimentações feita no
ambiente do Ativo Fixo (Aquisição/Baixa/Depreciação).

@author marylly.araujo
@since 13/01/2014
@version MP12
/*/
//-------------------------------------------------------------------
Function CTATFQSN4(cAlsTabReg,aCampos,dDtInicial,dDtFinal,cConsidFil,aSelFil,aTmpFil,nAtvJaClas)
Local lRet			:= .T.
Local cAlsSN4		:= GetNextAlias()
Local cQrySN4		:= ''
Local aArea		:= GetArea()
Local aSN4Area	:= {}
Local aValores	:= {}
Local cTmpSN4Fil	:= ''

Default nAtvJaClas := 1 

DbSelectArea('SN4')
aSN4Area := SN4->(GetArea())

cQrySN4 := 'SELECT ' + CRLF
cQrySN4 += 'SN4.R_E_C_N_O_  SN4RECNO ' + CRLF
cQrySN4 += ',SN4.N4_FILIAL ' + CRLF
cQrySN4 += ',SN4.N4_ORIGEM ' + CRLF
cQrySN4 += ',SN4.N4_DCONTAB ' + CRLF
cQrySN4 += ',SN4.N4_LP ' + CRLF
cQrySN4 += ' FROM ' + RetSqlName('SN4') + ' SN4 ' + CRLF

If nAtvJaClas == 2 
	cQrySN4 += " INNER JOIN " + RetSqlName('SN1') + " SN1 " + CRLF
	cQrySN4 += " ON  N1_FILIAL = N4_FILIAL "
	cQrySN4 += " AND N1_CBASE  = N4_CBASE "
	cQrySN4 += " AND N1_ITEM   = N4_ITEM "
Endif

cQrySN4 += ' WHERE ' + CRLF
cQrySN4 += " SN4.D_E_L_E_T_ = ' ' "

If nAtvJaClas == 2 
	cQrySN4 += " AND N1_STATUS <> '0' AND SN1.D_E_L_E_T_ = ' ' "
Endif

If cConsidFil == 2
	cQrySN4 += " AND SN4.N4_FILIAL = '" + xFilial("SN4",cFilAnt) + "' "
ElseIf cConsidFil == 1
	cQrySN4 += " AND SN4.N4_FILIAL " + GetRngFil( aSelFil, "SN4", .T., @cTmpSN4Fil ) 
	aAdd(aTmpFil, cTmpSN4Fil)
EndIf
cQrySN4 += " AND SN4.N4_LA <> 'S' "
cQrySN4 += " AND SN4.N4_DATA BETWEEN '" + DTOS(dDtInicial) + "' AND '" + DTOS(dDtFinal) + "' "

cQrySN4 := ChangeQuery(cQrySN4)
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQrySN4), cAlsSN4 , .F., .T.)

While !(cAlsSN4)->(Eof())
	aAdd(aValores,{(cAlsSN4)->N4_FILIAL,;
					 (cAlsSN4)->N4_ORIGEM,;
					 (cAlsSN4)->SN4RECNO,;
					 (cAlsSN4)->N4_LP,;
					 'SN4',;
					 'N4_LA',;
					 'N4_DCONTAB'})	
	(cAlsSN4)->(DbSkip())
EndDo

CTAFGRVTMP(@cAlsTabReg,aCampos,aValores)

(cAlsSN4)->(DbCloseArea())

RestArea(aSN4Area)
RestArea(aArea)
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CTATFQSNX
Função de busca dos dados da tabela SNX das movimentações de rateio de 
despesa de depreciação feita no ambiente do Ativo Fixo (Depreciação).

@author marylly.araujo
@since 26/02/2014
@version MP12
/*/
//-------------------------------------------------------------------
Function CTATFQSNX(cAlsTabReg,aCampos,dDtInicial,dDtFinal,cConsidFil,aSelFil,aTmpFil)
Local lRet			:= .T.
Local cAlsSNX		:= GetNextAlias()
Local cQrySNX		:= ''
Local aArea		:= GetArea()
Local aSNXArea	:= {}
Local aValores	:= {}
Local cTmpSNXFil	:= ''

DbSelectArea('SNX')
aSNXArea := SNX->(GetArea())

cQrySNX := 'SELECT ' + CRLF
cQrySNX += 'SNX.R_E_C_N_O_  SNXRECNO ' + CRLF
cQrySNX += ',SNX.NX_FILIAL ' + CRLF
cQrySNX += ',SNX.NX_ORIGEM ' + CRLF
cQrySNX += ',SNX.NX_DCONTAB ' + CRLF
cQrySNX += ',SNX.NX_LP ' + CRLF
cQrySNX += ' FROM ' + RetSqlName('SNX') + ' SNX ' + CRLF
cQrySNX += ' WHERE ' + CRLF
cQrySNX += " SNX.D_E_L_E_T_ = ' ' "
If cConsidFil == 2
	cQrySNX += " AND SNX.NX_FILIAL = '" + xFilial("SNX",cFilAnt) + "' "
ElseIf cConsidFil == 1
	cQrySNX += " AND SNX.NX_FILIAL " + GetRngFil( aSelFil, "SNX", .T., @cTmpSNXFil ) 
	aAdd(aTmpFil, cTmpSNXFil)
EndIf
cQrySNX += " AND SNX.NX_LA <> 'S' "
cQrySNX += " AND SNX.NX_DTMOV BETWEEN '" + DTOS(dDtInicial) + "' AND '" + DTOS(dDtFinal) + "' "

cQrySNX := ChangeQuery(cQrySNX)
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQrySNX), cAlsSNX , .F., .T.)

While !(cAlsSNX)->(Eof())
	aAdd(aValores,{(cAlsSNX)->NX_FILIAL,;
					 (cAlsSNX)->NX_ORIGEM,;
					 (cAlsSNX)->SNXRECNO,;
					 (cAlsSNX)->NX_LP,;
					 'SNX',;
					 'NX_LA',;
					 'NX_DCONTAB'})	
	(cAlsSNX)->(DbSkip())
EndDo

CTAFGRVTMP(@cAlsTabReg,aCampos,aValores)

(cAlsSNX)->(DbCloseArea())

RestArea(aSNXArea)
RestArea(aArea)
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CTATFDADOS
Definição de Quais Processos do Ativo Fixo serão contabilizados na Execução desta Rotina
01 = Aquisição
02 = Depreciação
03 = Outros Movimentos
04 = Todas as Rotinas

@author marylly.araujo
@since 13/01/2014
@version MP12
/*/
//-------------------------------------------------------------------

Function CTATFDADOS(cRotATF,cAlsTabReg,dDtInicial,dDtFinal,cConsidFil,aSelFil,aTmpFil,nAtvJaClas)

Local aCampos := {}

Default cRotATF := '04'
Default nAtvJaClas := 1

/*
 * Verifica se a tabela existe no banco de dados e exclui
 */
If TcCanOpen(cAlsTabReg)
	TcDelFile(cAlsTabReg)
EndIf

/*
 * Criação da Tabela de Dados de Registros que serão contabilizados
 */
aAdd(aCampos, {"FILIAL"	,"C",FWSizeFilial()			,0})
aAdd(aCampos, {"ORIGEM"	,"C",TamSX3("N4_ORIGEM")[1]	,0})
aAdd(aCampos, {"RECNO"	,"N",14						,0})
aAdd(aCampos, {"LP"		,"C",3							,0})
aAdd(aCampos, {"TABELA"	,"C",3							,0})
aAdd(aCampos, {"CPOFLAG"	,"C",10						,0})
aAdd(aCampos, {"CPODTCTB","C",10						,0})

/*
 * Cria tabela temporária no banco de dados
 */
DbCreate( cAlsTabReg ,aCampos,"TOPCONN")

/*
 * Abertura da tabela no área de trabalho para utilização
 */
DbUseArea(.T.,"TOPCONN", cAlsTabReg, cAlsTabReg,.T.,.F.)

If cRotATF == '01' .OR. cRotATF == '02' 
	CTATFQSN4(@cAlsTabReg,aCampos,dDtInicial,dDtFinal,cConsidFil,aSelFil,aTmpFil,nAtvJaClas)
ElseIf cRotATF == '03' .OR. cRotATF == '04'
	/*
	 * Movimentos do Ativo Fixo (Depreciação,Transferência, Ampliação)
	 */
	CTATFQSN4(@cAlsTabReg,aCampos,dDtInicial,dDtFinal,cConsidFil,aSelFil,aTmpFil)
	/*
	 * Movimentos de Rateio de Despesa de Depreciação
	 */
	CTATFQSNX(@cAlsTabReg,aCampos,dDtInicial,dDtFinal,cConsidFil,aSelFil,aTmpFil)
	/*
	 * Movimentos de Putting Into Operation
	 */
	If cPaisLoc == "RUS"
		CTATFQF43(@cAlsTabReg,aCampos,dDtInicial,dDtFinal,cConsidFil,aSelFil,aTmpFil)
	EndIf
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} CTATFCTB
Função de contabilização dos registros pendentes de contabilização do
ambiente Ativo Fixo.

@author marylly.araujo
@since 13/01/2014
@version MP12
/*/
//-------------------------------------------------------------------
Function CTATFCTB(cRotATF, cAlsTabReg ,nIniLote, nFinLote, cQuebraPrc, cAglutLanc, cMostraLanc, lUsaFlag, cConsidFil)
Local lRet 		:= .T.
Local cQryRegs	:= ''
Local cAlsRegs	:= GetNextAlias()
Local aSN1Area	:= {}
Local aSN3Area	:= {}
Local aSN4Area	:= {}
Local nHdlPrv		:= 0
Local cArquivo	:= ''
Local cLoteATF	:= LoteCont("ATF")
Local cRotCont	:= FunName()
Local cUserCont	:= Substr(cUsername,1,6)
Local nTotal		:= 0
Local aFlagCTB	:= {}
Local cWhere		:= ''
Local cLPAtual	:= ''
Local cFilAtua	:= ''
Local cFilAux	:= cFilAnt
Local aRegCTB   := {}
Local nValReg	:= 0		

DbSelectArea('SN1')
aSN1Area := SN1->(GetArea())
SN1->(dbSetOrder(1)) //N1_FILIAL+N1_CBASE+N1_ITEM

DbSelectArea('SN3')
aSN3Area := SN3->(GetArea())
SN3->(dbSetOrder(11)) //N3_FILIAL+N3_CBASE+N3_ITEM+N3_TIPO+N3_BAIXA+N3_TPSALDO+N3_SEQ+N3_SEQREAV

DbSelectArea('SN4')
aSN4Area := SN4->(GetArea())

Begin Transaction

cQryRegs := "SELECT * FROM " + cAlsTabReg + " "

If nIniLote != 0 .AND. nFinLote != 0
	cWhere += "WHERE R_E_C_N_O_ BETWEEN " + CVALTOCHAR(nIniLote) + " AND " + CVALTOCHAR(nFinLote) + " "
EndIf

If cRotATF == '01'
	cWhere += Iif(!EMPTY(cWhere)," AND "," WHERE ") + " ORIGEM = 'ATFA010 ' OR ORIGEM = 'ATFA012 ' " 			
ElseIf cRotATF == '02'
	cWhere += Iif(!EMPTY(cWhere)," AND "," WHERE ") + " ORIGEM = 'ATFA050 ' "
ElseIf cRotATF == '03'
	cWhere += Iif(!EMPTY(cWhere)," AND "," WHERE ") + " ORIGEM <> 'ATFA050 ' AND ORIGEM <> 'ATFA010 ' AND ORIGEM <> 'ATFA012 ' "
EndIf

cQryRegs += cWhere

/*
 * Tratamento na query da quebra por filial e por processo.
 */
If cQuebraPrc == 1
	cQryRegs += "ORDER BY FILIAL,LP "
/*
 * Tratamento na query da quebra por filial e por processo.
 */
ElseIf cConsidFil == 1
	cQryRegs += "ORDER BY FILIAL "
EndIf

cQryRegs := ChangeQuery(cQryRegs)
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQryRegs), cAlsRegs, .T., .T.)

(cAlsRegs)->(DbGoTo(nIniLote))

nHdlPrv := HeadProva(cLoteAtf,cRotCont,cUserCont,@cArquivo)  

While !(cAlsRegs)->(Eof())
	
	If VerPadrao((cAlsRegs)->LP)
		/*
 		 * Tratamento na contabilização da quebra por filial e por processo para geração de um novo documento
 		 */
		If cQuebraPrc == 1
			If EMPTY(cLPAtual)
				cLPAtual := (cAlsRegs)->LP
			ElseIf cLPAtual <> (cAlsRegs)->LP
				cLPAtual := (cAlsRegs)->LP
				
				If nTotal > 0
					RodaProva(nHdlPrv,nTotal)
					cA100Incl(cArquivo,nHdlPrv,3,cLoteAtf,cMostraLanc == 1,cAglutLanc == 1,,,,@aFlagCTB)
				EndIf
				
				nTotal := 0
			EndIf
		EndIf
		
		/*
 		 * Tratamento na contabilização da quebra por filial para geração de um novo documento
 		 */
		If cConsidFil == 1
			If EMPTY(cFilAtua)
				cFilAtua := (cAlsRegs)->FILIAL
				cFilAnt	:= (cAlsRegs)->FILIAL
			ElseIf cFilAtua <> (cAlsRegs)->FILIAL
				cFilAtua 	:= (cAlsRegs)->FILIAL
				
				If nTotal > 0
					RodaProva(nHdlPrv,nTotal)
					cA100Incl(cArquivo,nHdlPrv,3,cLoteAtf,cMostraLanc == 1,cAglutLanc == 1,,,,@aFlagCTB)
				EndIf
				
				cFilAnt	:= (cAlsRegs)->FILIAL
				
				nTotal := 0
			EndIf
		EndIf
		
		/*
		 * Posiciona nas tabelas necessários para criar as linhas de detalhes da contabilização.
		 */
		CTATFPOS(@cAlsRegs,.F.) 
		
		AAdd( aRegCTB,(cAlsRegs)->TABELA)
		AAdd( aRegCTB,(cAlsRegs)->RECNO)	
		
		nValReg	:= 	DetProva(nHdlPrv,(cAlsRegs)->LP,cRotCont ,cLoteAtf,,,,,,,,,aRegCTB) 
		nTotal		+=	nValReg 
		
		aRegCTB := {}   // Limpar para enviar novo posicionamento
		
		If lUsaFlag
			aAdd(aFlagCTB,{(cAlsRegs)->CPOFLAG,"S",(cAlsRegs)->TABELA,(cAlsRegs)->RECNO,0,0,0})
		Else
			/*
			 * Posiciona no registro que será contabilizado para atualizar a flag.
			 */
			CTATFPOS(@cAlsRegs,nValReg > 0)
		EndIf
	EndIf
	(cAlsRegs)->(DbSkip())
EndDo

If nTotal > 0
	RodaProva(nHdlPrv,nTotal)
	cA100Incl(cArquivo,nHdlPrv,3,cLoteAtf,cMostraLanc == 1,cAglutLanc == 1,,,,@aFlagCTB)
EndIf

End Transaction

cFilAnt := cFilAux
RestArea(aSN4Area)
RestArea(aSN3Area)
RestArea(aSN1Area)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CTAFGRVTMP
Função que grava as informações dos registros de origem da contabilização
numa tabela temporária para montagem da contra-prova.

@author marylly.araujo
@since 14/01/2014
@version MP12
/*/
//-------------------------------------------------------------------
Function CTAFGRVTMP(cAlsTabReg,aCampos,aValores)
Local nQtdCpo		:= Len(aCampos)
Local nContCpo	:= 0
Local nLinha		:= 0

For nLinha := 1 To Len(aValores)
	(cAlsTabReg)->(RecLock(cAlsTabReg,.T.))
	For nContCpo := 1 To nQtdCpo
		(cAlsTabReg)->&(aCampos[nContCpo][1]) := aValores[nLinha][nContCpo]
	Next nContCpo
	(cAlsTabReg)->(MsUnLock())
Next nLinha
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} CTATFPOS
Função para posicionamento das tabelas necessários para montagem do
detalhe da contabilização e para atualização da flag dos registros
que foram contabilizados.

@author marylly.araujo
@since 13/01/2014
@version MP12
/*/
//-------------------------------------------------------------------
Function CTATFPOS(cAlsTabReg,lFlag)
Local lRet 		:= .T.
Local aSNWArea 	:= {}
Local aSNXArea 	:= {}
Local aSNYArea 	:= {}
Local aSNVArea 	:= {}
Local cTabOrig	:= (cAlsTabReg)->TABELA
Local cCpoFlag	:= (cAlsTabReg)->CPOFLAG
Local cCpoDtCtb	:= (cAlsTabReg)->CPODTCTB
Local aTabArea	:= (cAlsTabReg)->(GetArea())
Local aTabReg		:= {}
Local cChaveSN1	:= ""
Local cChaveSN3	:= ""
Local cFilSN3		:= xFILIAL("SN3")

Default lFlag := .F.

DbSelectArea(cTabOrig)
aTabReg := (cTabOrig)->(GetArea())
(cTabOrig)->(DbGoTo((cAlsTabReg)->RECNO))

If lFlag
	(cTabOrig)->(RecLock(cTabOrig,.F.))
	(cTabOrig)->&(cCpoFlag)	:= 'S'
	(cTabOrig)->&(cCpoDtCtb)	:= DDATABASE
	(cTabOrig)->(MsUnLock())
Else
	If cTabOrig == 'SN4'
		cChaveSN1 := cTabOrig + '->N4_CBASE + ' + cTabOrig + '->N4_ITEM '
		cChaveSN3 := cChaveSN1 + ' + ' + cTabOrig + "->N4_TIPO " //+ '0' + " + cTabOrig + '->N4_TPSALDO "
		
		SN3->(DbSeek(cFilSN3	+  &(cChaveSN3) ))
		
	ElseIf cTabOrig == 'SNX'
		SN3->(DbSetOrder(10)) // Filial + Código de Rateio de Despesa de Depreciação
		SN3->(DbSeek( cFilSN3 + SNX->NX_CODRAT ) )
		SN4->(DbSeek(XFILIAL("SN4") + SN3->N3_CBASE + SN3->N3_ITEM + SN3->N3_TIPO + DTOS(SNX->NX_DTMOV) ) )
		
		cChaveSN1 := 'SN4->N4_CBASE + SN4->N4_ITEM '

	ElseIf cTabOrig == 'F43'
		SN3->(DbGoTo(F43->F43_SN3REC))
		
		cChaveSN1 := 'SN3->N3_CBASE + SN3->N3_ITEM '
	EndIf
		
	SN1->(DbSeek(XFILIAL('SN1') + &(cChaveSN1) ))
	
	/*
	 * Posicionamento das tabelas envolvidas no Rateio de Despesas de Depreciação
	 */
	If SN3->N3_RATEIO == "1" .and. !Empty(SN3->N3_CODRAT)
		cRevAtu := Af011GetRev(SN3->N3_CODRAT)
		
		DbSelectArea("SNV") // Critério de Rateio de Despesa de Depreciação
		SNV->(DbSetOrder(1)) // Filial + Código de Rateio + Revisão + Sequência
		SNV->(DbSeek( XFILIAL("SNV") +  SNX->NX_CODRAT + cRevAtu + SNX->NX_SEQUEN ) )
		
		DbSelectArea("SNW") // Saldo Diário de Rateio por Despesa de Depreciação
		SNW->(DbSetOrder(2)) // Filial + Conta Contábil + Centro de Custo + Item Contábil + Classe de Valor + Data do Saldo + Tipo de Saldo + Moeda
		SNW->(DbSeek( XFILIAL("SNW") + SNX->NX_NIV01 + SNX->NX_NIV02 + SNX->NX_NIV03 + SNX->NX_NIV04 + DTOS(SNX->NX_DTMOV) + SNX->NX_TPSALDO + SNX->NX_MOEDA ) )
		
		DbSelectArea("SNY") // Saldo Mensal de Rateio por Despesa de Depreciação
		SNY->(DbSetOrder(2)) // Filial + Conta Contábil + Centro de Custo + Item Contábil + Classe de Valor + Data Último Dia Mês + Tipo de Saldo + Moeda
		SNY->(DbSeek( XFILIAL("SNY") + SNX->NX_NIV01 + SNX->NX_NIV02 + SNX->NX_NIV03 + SNX->NX_NIV04 + DTOS(LastDay(SNX->NX_DTMOV)) + SNX->NX_TPSALDO + SNX->NX_MOEDA ) )
	EndIf
EndIf

RestArea(aTabArea)

If cTabOrig == 'F43'
	DbSelectArea('F43')
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} VlCpCtAtf
Função para validação dos parâmetros da tela de processamento da 
contabilização Off-Line do Ativo Fixo.

@author marylly.araujo
@since 13/02/2014
@version MP12
/*/
//-------------------------------------------------------------------
Function VlCpCtAtf()
Local lRet 		:= .T.
Local cCpo 		:= ReadVar()
Local nQtdProc := GetMv("MV_ATFCTHR", .F., 1 )


If UPPER(cCpo) == "MV_PAR01"	
	If MV_PAR01 == 1 .AND. nQtdProc > 1
		Help( " " ,1, "VLCPCTATF" ,, STR0038 ,1, 0 ) //"Os lançamentos não podem ser exibidos quando o processamento ocorrer em multiplas threads. Verifique o parâmetro MV_ATFCTHR."
		lRet := .F.
	EndIf
	
	If nQtdProc > 1 .AND. MV_PAR06 == 1
		Help( " " ,1, "QBPROCTATF" ,, STR0041,1, 0 ) //"Não é possível quebrar a contabilização off-line por processo na contabilização com múltiplas threads. Verifique os parâmetros de processamento."
	EndIf
ElseIf UPPER(cCpo) == "MV_PAR03" .OR. UPPER(cCpo) == "MV_PAR04"
	If !EMPTY(MV_PAR03) .AND. !EMPTY(MV_PAR04) .AND. MV_PAR03 > MV_PAR04
		Help( " " ,1, "DTCPCTATF" ,, STR0039 ,1, 0 ) //"A data final do período não pode ser maior que a data final para contabilização. Verifique a data inicial e data final informadas."
		lRet := .F.
	EndIf
ElseIf UPPER(cCpo) == "MV_PAR05"
	If EMPTY(MV_PAR05)
		Help( " " ,1, "PRCPCTATF" ,, STR0040 ,1, 0 ) //"Informar os processos que deseja efetuar a contabilização."
		lRet := .F.
	EndIf
ElseIf UPPER(cCpo) == "MV_PAR06"
	If nQtdProc > 1 .AND. MV_PAR06 == 1
		Help( " " ,1, "QBPROCTATF" ,, STR0041,1, 0 ) //"Não é possível quebrar a contabilização off-line por processo na contabilização com múltiplas threads. Verifique os parâmetros de processamento."
		lRet := .F.
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CTATFQF43
Função de busca dos dados da tabela F43 das movimentações de Putting 
Into Operation feita no ambiente do Ativo Fixo (Depreciação).

@author felipe.morais
@since 22/05/2017
@version P12.1.16
/*/
//-------------------------------------------------------------------
Function CTATFQF43(cAlsTabReg,aCampos,dDtInicial,dDtFinal,cConsidFil,aSelFil,aTmpFil)
Local lRet			:= .T.
Local cAlsF43		:= GetNextAlias()
Local cQryF43		:= ''
Local aArea		:= GetArea()
Local aF43Area	:= {}
Local aValores	:= {}
Local cTmpF43Fil	:= ''

DbSelectArea('F43')
aF43Area := F43->(GetArea())

cQryF43 := "SELECT T0.R_E_C_N_O_ AS F43_RECNO," + CRLF
cQryF43 += "	T0.F43_FILIAL," + CRLF
cQryF43 += "	'RU01T01' AS ORIGEM," + CRLF
cQryF43 += "	T0.F43_DATA," + CRLF
cQryF43 += "	T0.F43_OPER" + CRLF
cQryF43 += "FROM " + RetSQLName("F43") + " T0" + CRLF
cQryF43 += "WHERE T0.D_E_L_E_T_ = ' '" + CRLF
If cConsidFil == 2
	cQryF43 += " AND T0.F43_FILIAL = '" + xFilial("F43",cFilAnt) + "' "
ElseIf cConsidFil == 1
	cQryF43 += " AND T0.F43_FILIAL " + GetRngFil( aSelFil, "F43", .T., @cTmpF43Fil ) 
	aAdd(aTmpFil, cTmpF43Fil)
EndIf
cQryF43 += "	AND T0.F43_LA <> 'S'" + CRLF
cQryF43 += "	AND T0.F43_DATA BETWEEN '" + DTOS(dDtInicial) + "'" + CRLF
cQryF43 += "		AND '" + DTOS(dDtFinal) + "'"

cQryF43 := ChangeQuery(cQryF43)
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQryF43), cAlsF43 , .F., .T.)

While !(cAlsF43)->(Eof())
	aAdd(aValores,{(cAlsF43)->F43_FILIAL,;
					 (cAlsF43)->ORIGEM,;
					 (cAlsF43)->F43_RECNO,;
					 Iif((cAlsF43)->F43_OPER == "P", "8A2", "8A3"),;
					 'F43',;
					 'F43_LA',;
					 'F43_DATA'})	
	(cAlsF43)->(DbSkip())
EndDo

CTAFGRVTMP(@cAlsTabReg,aCampos,aValores)

(cAlsF43)->(DbCloseArea())

RestArea(aF43Area)
RestArea(aArea)
Return lRet


//Função de criação de perguntes SX1 e HLP (ENGSX1 e ENGHLP) para a versão 12.1.17, 
//as versões superiores terão disponível pacote de dicionário para esta atualização.

Static Function CtbAtfSx1()

Local cStrPt		:= "Considera Bens não Classif.?"
Local cStrEn		:= "Consider Unclassified Assets?"
Local cStrSp     	:= "¿Considera Bienes no Clasif.?"
Local aHelpPor 	:= {}
Local aHelpEng 	:= {}
Local aHelpSpa 	:= {}
Local cKey       	:= "P.CTBAATF08"


AAdd( aHelpPor, "Informe se deseja que bens não ")
AAdd( aHelpPor, "classificados sejam contabilizados ")
AAdd( aHelpPor, "ou não.")

AAdd( aHelpEng, "Report if you want non-classified ")
AAdd( aHelpEng, "assets to be accounted for or not ")

AAdd( aHelpSpa, "Informe si desea que los bienes no ") 
AAdd( aHelpSpa, "clasificados sean contab. o no ")


EngSX1117("CTBAATF", "08", cStrPt, cStrSp, cStrEn, "MV_CH8","N", 1, 0, 1, "C", "",;
			 "", "", "", "MV_PAR08", "Sim", "Si", "Yes", "", "Não", "No", "No",;
			 "", "", "", "", "", "", "", "", "", aHelpPor, aHelpEng, aHelpSpa )

EngHLP117( cKey, aHelpPor, aHelpEng, aHelpSpa )


Return Nil
