#Include "PROTHEUS.CH"
#Include "CTBA350.CH"

#DEFINE D_PRELAN	"9"

STATIC __lBlind  := IsBlind()
STATIC __nThread := Nil

STATIC cSayCusto := Nil
STATIC cSayItem	 := Nil
STATIC cSayClVL	 := Nil
STATIC lAtSldBase
STATIC lCusto
STATIC lItem
STATIC lClVl
STATIC lCtb350Ef
STATIC lEfeLanc
STATIC lCT350QRY
STATIC lCT350TRC
STATIC lCT350TSL

//Atualização CTC e CT6

/*-------------------------------------------------------------------------
Funcao		  : CTB351PROC
Autor         : Renato Campos / Alexandre TOSTA
Data          : 12/09/2016
Uso           : Efetua a validação dos dados do lançamento
-------------------------------------------------------------------------*/
Function CTB351PROC(lEnd)

Local cAliasTrb
Local lSimula := (mv_par12==2)

Default lEnd	:= .F.

ProcRegua(1000)

//-- Verifica a quantidade de threads par ao processamento.
//__nThread   := GetNewPar( "CTB350THR", 10 )
__nThread   := GetNewPar( "MV_CT350TH", 1 )

lAtSldBase	:= ( GetMv("MV_ATUSAL") == "S" )
lCusto		:= CtbMovSaldo("CTT")
lItem 		:= CtbMovSaldo("CTD")
lClVl		:= CtbMovSaldo("CTH")
lCtb350Ef	:= ExistBlock("CTB350EF")
lEfeLanc 	:= ExistBlock("EFELANC")
lCT350QRY	:= GetNewPar( "MV_CT350QY", .T.)			///PARAMETRO NÃO PUBLICADO NA CRIAÇÃO (15/03/07-BOPS120975)
lCT350TRC	:= GetNewPar( "MV_CT350TC", .F.)			///PARAMETRO NÃO PUBLICADO NA CRIAÇÃO (15/03/07-BOPS120975)
lCT350TSL	:= GetNewPar( "MV_CT350SL", .T.)			///PARAMETRO NÃO PUBLICADO NA CRIAÇÃO (15/03/07-BOPS120975)

#IFNDEF TOP
	If __nThread > 1
		Help(" ",1,"NONDBACCESS" ,,"Rotina de efetivação multithread é exclusiva para ambientes com Banco de dados Relacional (SGDB). Favor executar a rotina de efetivação sem multithread." ,3,0)	
		Return .F.
	Endif
#ENDIF

If !LockByName("CTB350ATHR1"+cEmpAnt+Alltrim(StrTran(cFilAnt," ", "_")),.F.,.F.)
	Help(" ",1,"CTB350ATHR1",,"Outro usuario está usando a rotina ",1,0) 
	Return(.F.)
EndIf

cAliasTrb := Ctb351Qry("cTrb1")

If !Empty(cAliasTrb) //Verificar
	// chama o processo de validação
	IncProc( "Iniciando validação dos dados via multi-thread.")

	If CTBA351VLD(cAliasTrb) .And. !lSimula

		// chama o processo de efetivação
		IncProc( "Iniciando efetivação dos dados via multi-thread.")
		CTBA351EFT(cAliasTrb)
	EndIf
Endif


If Select(cAliasTrb) > 0
	DbSelectArea(cAliasTrb)
	DbCloseArea()
Endif

//Destrava rotina após finalizar a execução das Threads
UnLockByName( "CTB350ATHR1"+cEmpAnt+Alltrim(StrTran(cFilAnt," ", "_")), .F. , .F. )

Return


/*-------------------------------------------------------------------------
Funcao		  : CTBA351VLD
Autor         : Renato Campos / Alexandre TOSTA
Data          : 12/09/2016
Uso           : Efetua a validação dos dados do lançamento
-------------------------------------------------------------------------*/
Static Function CTBA351VLD(cAliasTrb1)
Local lErro		:= .F.
Local oGrid		:= Nil
Local lEfLote	:= Iif(mv_par05 == 1,.T.,.F.)//.T. ->Efetiva sem bater Lote / .F. ->Nao efetiva sem bater Lote
Local lEfDoc	:= Iif(mv_par06 == 1,.T.,.F.)//.T. ->Efetiva sem bater Doc / .F. ->Nao efetiva sem bater Doc
Local lSimula	:= (mv_par12==2)
Local cAliasTrb2:= ""

If !lEfLote
	// filtra os dados especificos do lote
	cAliasTrb2 := Ctb351Qry("cTrb2")

	DbSelectArea(cAliasTrb2)
	DbGoTop()
	While (cAliasTrb2)->(!Eof())
		If (cAliasTrb2)->VALORDEB <> (cAliasTrb2)->VALORCRD
			cDescInc := OemToAnsi(STR0014)		//"Debito e Credito do Lote nao estao batendo"
			CT350GrInc( dtos( (cAliasTrb2)->CT2_DATA),(cAliasTrb2)->CT2_LOTE,"", (cAliasTrb2)->CT2_MOEDLC,(cAliasTrb2)->VALORDEB,(cAliasTrb2)->VALORCRD,cDescInc)				
		Endif

		(cAliasTrb2)->(DbSkip())
	EndDo
	
	If Select( cAliasTrb2 ) > 0
		DbSelectArea(cAliasTrb2)
		DbCloseArea()
	Endif	
Endif


//Objeto do Controlador de Threads (Instancia para Execução das Threads)
oGrid := FWIPCWait():New("CTBA350"+cEmpAnt,10000)

//Inicia as Threads
oGrid:SetThreads(__nThread)

//Informa o Ambiente Para Execução da Thread
oGrid:SetEnvironment( cEmpAnt , cFilAnt )

//Função para ser executada na Thread
oGrid:Start("CT351VALID")
Sleep(1000)

//Se der erro em alguma Thread sai imediatamente.	
oGrid:SetNoErrorStop(.T.)

DbSelectArea(cAliasTrb1)
DbGoTop()
While (cAliasTrb1)->(!Eof())

	If !lEfDoc
		If (cAliasTrb1)->VALORDEB <> (cAliasTrb1)->VALORCRD
			cDescInc := OemToAnsi(STR0015)		//"Debito e Credito do Documento nao estao batendo"
	 		CT350GrInc( dtos( (cAliasTrb1)->CT2_DATA),(cAliasTrb1)->CT2_LOTE,(cAliasTrb1)->CT2_DOC, (cAliasTrb1)->CT2_MOEDLC,(cAliasTrb1)->VALORDEB,(cAliasTrb1)->VALORCRD,cDescInc)				
		Endif
	Endif

	DbSelectArea("CT2")
	DbSetOrder(1)
	MsSeek( (cAliasTrb1)->(CT2_FILIAL+Dtos(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC), .T.)

	While CT2->(!Eof()) .And. CT2->(CT2_FILIAL + Dtos(CT2->CT2_DATA) + CT2_LOTE + CT2_SBLOTE + CT2_DOC) == (cAliasTrb1)->(CT2_FILIAL+Dtos(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC)

		oGrid:Go(CT2->(Recno()))

		CT2->(DbSkip())
	Enddo

	(cAliasTrb1)->(DbSkip())
EndDo

//Fechamento das Threads Iniciadas (O método aguarda o encerramentos de todas as Threads antes de retornar ao controle.
oGrid:Stop()

cError := oGrid:GetError()
FreeObj(oGrid)
oGrid := Nil

If !Empty(cError)
	Help(,,"Error",,cError,1,0)
Else
	If Select("TRB350REL") <= 0
		dbUseArea( .T., "TOPCONN", "TRB350REL", "TRB350REL", .F., .F. )
		TcRefresh("TRB350REL")
	Endif
		
	DbSelectArea("TRB350REL")
	DbSetOrder(1)
	DbGoTop()
	
	If !Eof()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime relatorio de consistencias ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lErro := .T.
	ElseIf lSimula 
		lErro := .F.
		CT350GrInc(,,,,,,"Não foram encontrados erros.")
	Endif

	If lSimula .OR. lErro
		If lSimula
			titulo+=" - " +STR0066 //" Modo Simulação."
		EndIf
		C350ImpRel()		
	EndIf
Endif
		
Return !lErro


/*-------------------------------------------------------------------------
Funcao		  : CTBA351EFT
Autor         : Renato Campos / Alexandre TOSTA
Data          : 12/09/2016
Uso           : Efetua a efetivação dos dados do lançamento
-------------------------------------------------------------------------*/
Static Function CTBA351EFT(cAliasTrb)
Local oGrid	:= Nil

//Objeto do Controlador de Threads (Instancia para Execução das Threads)
oGrid := FWIPCWait():New("CTBA350"+cEmpAnt,10000)

//Inicia as Threads
oGrid:SetThreads(__nThread)

//Informa o Ambiente Para Execução da Thread
oGrid:SetEnvironment( cEmpAnt , cFilAnt )

//Função para ser executada na Thread
oGrid:Start("CT351GRAVA")

//Se der erro em alguma Thread sai imediatamente.	
oGrid:SetNoErrorStop(.T.)

If Select(cAliasTrb) > 0
	DbSelectArea(cAliasTrb)
	DbGoTop()

	While (cAliasTrb)->(!Eof())
	
		oGrid:Go( (cAliasTrb)->CT2_FILIAL, (cAliasTrb)->CT2_DATA, (cAliasTrb)->CT2_LOTE, (cAliasTrb)->CT2_SBLOTE, (cAliasTrb)->CT2_DOC, (cAliasTrb)->CT2_MOEDLC)

		(cAliasTrb)->(DbSkip())
	EndDo
Endif

//Fechamento das Threads Iniciadas (O método aguarda o encerramentos de todas as Threads antes de retornar ao controle.
oGrid:Stop()

cError := oGrid:GetError()
FreeObj(oGrid)
oGrid := Nil

If !Empty(cError)
	Help(,,"Error",,cError,1,0)
Elseif lCT350TSL // Efetua a atualização dos saldos contabeis via multithread 
	// Efetua o reprocessamento dos saldos pela rotina de multithread
	/*
	CTBA192 - Parametros
	01 Informe a data inicial a ser Considerada. 			- Da data / Ultimo Fecham.	
	02 Informe a data inicial a re- processar  				- Data Inicial  	
	03 Informe a data final a reprocessar.					- Ate a Data    
	04 Informe a Filial Inicial 							- Filial De
	05 Informe a filial final								- Filial Ate
	06 Tipo de saldo a Reprocessar - 01234					- Tipo de Saldo 
	07 Informe se deseja reprocessar todas as moedas ou uma moeda especifica. - Todas / Específica
	08 Caso tenha escolhido reprocessar uma moeda especifica na pergunta anterior, informe o código da moeda a reprocessar. Utilize <F3> para  escolher. - Qual Moeda     01
	09 Informe a Conta Inicial a reprocessar				- Da Conta
	10 Informe a Conta Final a reprocessar					- Ate a Conta 
	11 Informe os tipos de logs que devem ser registrados.	- Inicio e fim / Erros / Alertas / Mensagens
	12 Atualizar Saldo Lote/DOC?
	*/
	
	//Inicio Saldos por conta
	CTBA192({1,mv_par03,mv_par04,cFilAnt,cFilAnt,MV_PAR07,1,'','','zzzzzzzzzzzzzzz',1,1})

Endif
				
Return

/*-------------------------------------------------------------------------
Funcao		  : Ctb351Qry
Autor         : Renato Campos
Data          : 12/09/2016
Uso           : Monta e executa a criação do temporario de processamento.
-------------------------------------------------------------------------*/
Static Function Ctb351Qry(cTrb)
Local cAliasQry := Criatrab(,.F.)
Local cQuery 	:= ""

cQuery := " SELECT CT2_FILIAL, CT2_DATA, CT2_LOTE, CT2_SBLOTE" + iif(cTrb == "cTrb1", ", CT2_DOC" , "")
cQuery += "      , CT2_MOEDLC"
cQuery += "      , SUM( CT2_VALOR * CASE WHEN CT2_DC = '1' OR CT2_DC = '3' THEN 1 ELSE 0 END) VALORDEB"
cQuery += "      , SUM( CT2_VALOR * CASE WHEN CT2_DC = '2' OR CT2_DC = '3' THEN 1 ELSE 0 END) VALORCRD"
cQuery += "   FROM " + RetSqlName("CT2") + " CT2"
cQuery += "  WHERE CT2_FILIAL = '" + xFilial("CT2") + "'"
	
// Data
If mv_par03 == mv_par04
	cQuery += " AND CT2_DATA = '" + DTOS(mv_par03) + "' "
Else
	cQuery += " AND CT2_DATA >= '" + DTOS(mv_par03) + "' "
	cQuery += " AND CT2_DATA <= '" + DTOS(mv_par04) + "' "
Endif
	
// Lote
If ! Empty( mv_par01 ) .Or. ! Empty( mv_par02 )
	If ( mv_par01 == mv_par02 )
		cQuery += " AND CT2_LOTE = '" + mv_par01 + "' "
	Else
		If ! Empty( mv_par01 )
			cQuery += " AND CT2_LOTE >= '" + mv_par01 + "' "
		Endif
		
		If ! Empty( mv_par02 )
			cQuery += " AND CT2_LOTE <= '" + mv_par02 + "' "
		Endif
	Endif
Endif

// Sublote
If ! Empty( mv_par09 ) .Or. ! Empty( mv_par10 )
	If ( mv_par09 == mv_par10 )
		cQuery += " AND CT2_SBLOTE = '" + mv_par09 + "' "
	Else
		If ! Empty( mv_par09 )
			cQuery += " AND CT2_SBLOTE >= '" + mv_par09 + "' "
		Endif
		
		If ! Empty( mv_par10 )
			cQuery += " AND CT2_SBLOTE <= '" + mv_par10 + "' "
		Endif
	Endif
Endif
	
// Documento
If ! Empty( mv_par13 ) .Or. ! Empty( mv_par14 )
	If ( mv_par13 == mv_par14 )
		cQuery += " AND CT2_DOC = '" + mv_par13 + "' "
	Else
		If ! Empty( mv_par13 )
			cQuery += " AND CT2_DOC >= '" + mv_par13 + "' "
		Endif
		
		If ! Empty( mv_par14 )
			cQuery += " AND CT2_DOC <= '" + mv_par14 + "' "
		Endif
	Endif
Endif

cQuery += " AND CT2_TPSALD = '" + D_PRELAN + "' "
cQuery += " AND D_E_L_E_T_ = ' ' "
	
cQuery += " GROUP BY CT2_FILIAL, CT2_DATA, CT2_LOTE, CT2_SBLOTE, CT2_MOEDLC" + Iif(cTrb == "cTrb1", ", CT2_DOC" , "")
cQuery += " ORDER BY CT2_FILIAL, CT2_DATA, CT2_LOTE, CT2_SBLOTE, CT2_MOEDLC" + Iif(cTrb == "cTrb1", ", CT2_DOC" , "")

cQuery := ChangeQuery(cQuery)
	
If Select(cAliasQry) > 0
	dbSelectArea(cAliasQry)
	dbCloseArea()
Endif
	
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.F.)

If Select(cAliasQry) <= 0
	cAliasQry := ""
Else
	TcSetField(cAliasQry,"CT2_DATA","D",8,0)
	TcSetField(cAliasQry,"VALORDEB","N",17,2)
	TcSetField(cAliasQry,"VALORCRD","N",17,2)
Endif

Return cAliasQry

/*-------------------------------------------------------------------------
Funcao		  : CT351GRAVA
Autor         : Renato Campos
Data          : 12/09/2016
Uso           : Efetua a troca do tipo de saldo do documento inteiro
-------------------------------------------------------------------------*/

Function CT351GRAVA( cFilCT2, dData, cLote, cSbLote, cDoc, cMoeda )
Local cQuery := ""
Local lRet	 := .T.
Local cTpSald := MV_PAR07

If Empty(cTpSald)
	cTpSald := '1'
Endif

cQuery := "UPDATE " + RetSqlName("CT2")  + " SET CT2_TPSALD = '" + cTpSald + "'"
cQuery += " WHERE CT2_FILIAL = '" + cFilCT2 + "'"
cQuery += "   AND CT2_DATA = '" + dtos(dData) + "'"
cQuery += "   AND CT2_LOTE = '" + cLote + "'"
cQuery += "   AND CT2_SBLOTE = '" + cSbLote + "'"
cQuery += "   AND CT2_DOC = '" + cDoc + "'"
cQuery += "   AND CT2_MOEDLC = '" + cMoeda + "'"
cQuery += "   AND CT2_TPSALD = '" + D_PRELAN + "'"
cQuery += "   AND D_E_L_E_T_ = ' '"

lRet := CtbSqlExec( cQuery )

Return lRet

/*-------------------------------------------------------------------------
Funcao		  : Ct351Valid
Autor         : Renato Campos
Data          : 12/09/2016
Uso           : Efetua a validação das linhas dos lançamentos via multithread
-------------------------------------------------------------------------*/
Function CT351VALID( nRecCT2 )

Local aSaveArea	:= GetArea()
Local lRet		:= .T.
Local cDescInc	:= ""

Default nRecCT2 = 0

If cSayCusto == Nil 
	cSayCusto := CtbSayApro("CTT")
Endif

If cSayItem == Nil
	cSayItem		:= CtbSayApro("CTD")
Endif

IF cSayClVL == Nil
	cSayClVL		:= CtbSayApro("CTH")
Endif

If nRecCT2 > 0
	
	DbSelectArea("CT2")
	DbGoTo( nRecCT2 )

	dDataAnt := CT2->CT2_DATA
	cLoteAnt := ""
	cDocAnt	 := ""

	If CT2->CT2_TPSALD != D_PRELAN //Se o tipo de saldo for diferente de pre-lancamento
		Return .T.
	Endif
		
	If CT2->CT2_DC $ "13"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ CONTA CONTABIL A DEBITO                                                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a conta foi preenchida                                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty( CT2->CT2_DEBITO )
			lRet := .F.
			If !lRet
				cDescInc := STR0023	+ STR0025 + CT2->CT2_LINHA //Conta nao preenchida.  	Linha:
				CT350GrInc(DTOC(CT2->CT2_DATA),CT2->CT2_LOTE,CT2->CT2_DOC,,,,cDescInc)				
			EndIf
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a conta existe e nao e sintetica                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("CT1")
		lRet:= ValidaConta(CT2->CT2_DEBITO,"1",,,.T.,.F.)
		If !lRet
			cDescInc	:= STR0024 + Alltrim(CT2->CT2_DEBITO) + STR0025 + CT2->CT2_LINHA //Verificar conta: 	Linha:
			CT350GrInc(DTOC(CT2->CT2_DATA),CT2->CT2_LOTE,CT2->CT2_DOC,,,,cDescInc)
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ CENTRO DE CUSTO - DEBITO                                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lCusto
			lRet:= ValidaCusto(CT2->CT2_CCD,"1",,,.T.,.F.)
			If !lRet
				cDescInc	:= STR0026+ Alltrim(cSayCusto) + " : " + Alltrim(CT2->CT2_CCD)+STR0025+CT2->CT2_LINHA //Verificar  Linha
				CT350GrInc(DTOC(CT2->CT2_DATA),CT2->CT2_LOTE,CT2->CT2_DOC,,,,cDescInc)
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ ITEM - DEBITO 		                                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lItem
			lRet:= ValidItem(CT2->CT2_ITEMD,"1",,,.T.,.F.)
			If !lRet
				cDescInc	:= STR0026+ Alltrim(cSayItem) + " : " + Alltrim(CT2->CT2_ITEMD)+STR0025+CT2->CT2_LINHA //Verificar  Linha
				CT350GrInc(DTOC(CT2->CT2_DATA),CT2->CT2_LOTE,CT2->CT2_DOC,,,,cDescInc)
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ CLASSE VALOR - DEBITO 		                                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lClVL
			lRet:= ValidaCLVL(CT2->CT2_CLVLDB,"1",,,.T.,.F.)
			If !lRet
				cDescInc	:= STR0026+ Alltrim(cSayClVl) + " : " + Alltrim(CT2->CT2_CLVLDB)+STR0025+CT2->CT2_LINHA //Verificar  Linha
				CT350GrInc(DTOC(CT2->CT2_DATA),CT2->CT2_LOTE,CT2->CT2_DOC,,,,cDescInc)
			EndIf
		EndIf
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Bloco de Valida‡oes Lancamentos a Credito                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If CT2->CT2_DC $ "23"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ CONTA CONTABIL A CREDITO                                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a conta foi preenchida                                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty( CT2->CT2_CREDIT )
			lRet := .F.
			If !lRet
				cDescInc 	:= STR0023	+ STR0025 + CT2->CT2_LINHA //Conta nao preenchida.  	Linha:
				CT350GrInc(DTOC(CT2->CT2_DATA),CT2->CT2_LOTE,CT2->CT2_DOC,,,,cDescInc)
			EndIf
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a conta existe e nao e sintetica                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lRet := ValidaConta(CT2->CT2_CREDIT,"2",,,.T.,.F.)
		If !lRet
			cDescInc	:= STR0024 + Alltrim(CT2->CT2_CREDIT) + STR0025 + CT2->CT2_LINHA //Verificar conta: 	Linha:
			CT350GrInc(DTOC(CT2->CT2_DATA),CT2->CT2_LOTE,CT2->CT2_DOC,,,,cDescInc)
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ CENTRO DE CUSTO - CREDITO                                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lCusto
			lRet:= ValidaCusto(CT2->CT2_CCC,"2",,,.T.,.F.)
			If !lRet
				cDescInc	:= STR0026+ Alltrim(cSayCusto) + " : " + Alltrim(CT2->CT2_CCC)+STR0025+CT2->CT2_LINHA //Verificar  Linha
				CT350GrInc(DTOC(CT2->CT2_DATA),CT2->CT2_LOTE,CT2->CT2_DOC,,,,cDescInc)
			EndIf
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ ITEM - CREDITO		                                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lItem
			lRet:= ValidItem(CT2->CT2_ITEMC,"2",,,.T.,.F.)
			If !lRet
				cDescInc	:= STR0026+ Alltrim(cSayItem) + " : " + Alltrim(CT2->CT2_ITEMC)+STR0025+CT2->CT2_LINHA //Verificar  Linha
				CT350GrInc(DTOC(CT2->CT2_DATA),CT2->CT2_LOTE,CT2->CT2_DOC,,,,cDescInc)
			EndIf
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ CLASSE VALOR - CREDITO		                                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lClVL
			lRet:= ValidaCLVL(CT2->CT2_CLVLCR,"2",,,.T.,.F.)
			If !lRet
				cDescInc	:= STR0026+ Alltrim(cSayClVl) + " : " + Alltrim(CT2->CT2_CLVLCR)+STR0025+CT2->CT2_LINHA //Verificar  Linha
				CT350GrInc(DTOC(CT2->CT2_DATA),CT2->CT2_LOTE,CT2->CT2_DOC,,,,cDescInc)
			EndIf
		EndIf
	EndIf
Else
	lRet:= .F.
	cDescInc	:= "Registro não encontrado"
	CT350GrInc(DTOC(CT2->CT2_DATA),CT2->CT2_LOTE,CT2->CT2_DOC,,,,cDescInc)
Endif

RestArea(aSaveArea)

Return lRet

/*-------------------------------------------------------------------------
Funcao		  : CtbSqlExec
Autor         : Renato Campos
Data          : 12/09/2016
Uso           : Executa a instrução de banco via TCSQLExec
-------------------------------------------------------------------------*/
Static Function CtbSqlExec( cStatement )
Local bBlock	:= ErrorBlock( { |e| ChecErro(e) } )
Local lRetorno := .T.

BEGIN SEQUENCE
	IF TcSqlExec(cStatement) <> 0
		UserException( "Erro na instrução de execução do SQL" + CRLF + TCSqlError()  + CRLF + ProcName(1) + CRLF + cStatement )
		lRetorno := .F.
	Endif
RECOVER
	lRetorno := .F.
END SEQUENCE
ErrorBlock(bBlock)

Return lRetorno