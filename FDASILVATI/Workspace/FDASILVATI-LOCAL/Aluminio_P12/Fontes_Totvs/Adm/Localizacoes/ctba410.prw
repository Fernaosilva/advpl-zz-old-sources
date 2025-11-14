#Include "CTBA410.CH"
#Include "PROTHEUS.CH"               

STATIC lGravouLan	:= .F.
STATIC nTamCta	:= TAMSX3("CT1_CONTA")[1]
STATIC nTamCC	:= TAMSX3("CTT_CUSTO")[1]
STATIC nTamItem	:= TAMSX3("CTD_ITEM")[1]
STATIC nTamClVl	:= TAMSX3("CTH_CLVL")[1]

STATIC cSpacCt	:= REPLICATE(" ",nTamCta)
STATIC cSpacCC	:= REPLICATE(" ",nTamCC)
STATIC cSpacIt	:= REPLICATE(" ",nTamItem)
STATIC cSpacCl  := REPLICATE(" ",nTamClVl)

STATIC cArqTrb	:= ""
STATIC cArqIND1	:= ""
STATIC cArqIND2	:= ""
STATIC nMAX_LINHA := CtbLinMax(GetMv("MV_NUMLIN"))

STATIC __cKeyCTZATU := ""
STATIC __cSeqLICTZ 	:= ""

STATIC __aJaFlag := {}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBA410   ºAutor  ³ Daniel Leme        º Data ³  08/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Geração de Lançamentos de Encerramento/Abertura de exerci- º±±
±±º          ³ cios                                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBA410                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTBA410()
Local aSays 		:= {}
Local aButtons		:= {}
LOCAL nOpca    		:= 0
Local cMens			:= ""
Local oProcess
Local cFunction		:= "CTBA410"
Local cPerg			:= "CTB410"
Local cTitle		:= STR0001	//-- "Lançamentos de Encerramento/Abertura de exercicios"
Local cDescription	:= 	STR0002 + CRLF + CRLF +;	//-- "Esta rotina irá gerar os lancamentos contabeis abertura e encerramento de exercicios."
						STR0015 + CRLF +;			//-- "Recomenda-se a verificação prévia ou reprocessamento de saldos antes "
						STR0016 + CRLF +;			//-- "de executar esta rotina."
						STR0017 					//-- "Visualizar, para o Log de processamento"

Local aInfoCustom	:= {}						
Local bProcess		:= { }
Local lRpo1_1		:= Iif(AdmGetRpo("R1.1") == .T.,.T.,.F.) 

Private cCadastro 	:= OemToAnsi(STR0001)  //-- "Lançamentos de Encerramento/Abertura de exercicios"
PRIVATE cString   	:= "CT2"
PRIVATE cDesc1    	:= OemToAnsi(STR0002)  //-- "Esta rotina irá gerar os lancamentos contabeis abertura e encerramento de exercicios."
PRIVATE cDesc2    	:= ""
PRIVATE cDesc3    	:= ""
PRIVATE titulo    	:= OemToAnsi(STR0003)  //-- "Simulacao da Apuracao"
PRIVATE cCancel   	:= OemToAnsi(STR0004)  //-- "***** CANCELADO PELO OPERADOR *****"
PRIVATE nomeprog  	:= "CTBA410"
PRIVATE aLinha    	:= { },nLastKey := 0

If ( !AMIIn(34) )		//-- Acesso somente pelo SIGACTB
	Return
EndIf         

If GetNewPar("MV_ATUSAL","S") == "N"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Mostra tela de aviso - Verificar se os saldos foram atualizados.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cMens := OemToAnsi(STR0011)+chr(13)  //-- "CASO A ATUALIZACAO DOS  SALDOS BASICOS  NAO  SEJA  FEITA  NA "
	cMens += OemToAnsi(STR0012)+chr(13)  //-- "DIGITACAO DOS LANCAMENTOS (MV_ATUSAL = 'N'), FAVOR VERIFICAR "
	cMens += OemToAnsi(STR0013)+chr(13)  //-- "SE OS SALDOS ESTAO ATUALIZADOS !!!!"
	
	MsgInfo(cMens,OemToAnsi(STR0014))  //-- "ATEN€O"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01 // Data de Encerramento                             ³
//³ mv_par02 // Data de Abertura                                 ³
//³ mv_par03 // Numero do Lote			                         ³
//³ mv_par04 // Numero do SubLote		                         ³
//³ mv_par05 // Numero do Documento                              ³
//³ mv_par06 // Cod. Historico Padrao                            ³
//³ mv_par07 // Moedas        			                         ³
//³ mv_par08 // Qual Moeda?                                      ³
//³ mv_par09 // Tipo de Saldo 				                     ³
//³ mv_par10 // Da Conta  		        						 ³
//³ mv_par11 // Ate a Conta                             		 ³
//³ mv_par12 // Encerrar calendarios                             ³
//³ mv_par13 // Processo:Gerar/Estornar lanctos                  ³
//³ mv_par14 // Reproces. Saldos ?                               ³ 
//³ mv_par15 // Seleciona Filiais?	                     		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1("CTB410")
Pergunte("CTB410",.F.)

If lRpo1_1
	bProcess := { |oSelf| If(MV_PAR15==1 .And. !Empty(xFilial("CT2")), ;// Seleciona filiais
								CTB410Fil(Nil,oSelf);
								, ;//Else
								Ctb410Proc(oProcess,oSelf) ;
							) }
	tNewProcess():New( cFunction, cTitle, bProcess, cDescription, cPerg, aInfoCustom )	
Else	
	AADD(aSays,OemToAnsi( STR0002 ) )	//"Esta rotina irá gerar os lancamentos contabeis abertura e encerramento de exercicios."
	AADD(aSays,"" )	//""
	AADD(aSays,OemToAnsi( STR0015 ) )	//"Recomenda-se a verificação prévia ou reprocessamento de saldos antes "
	AADD(aSays,OemToAnsi( STR0016 ) )	//"de executar esta rotina."
	AADD(aSays,STR0017) //"Visualizar, para o Log de processamento"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa o log de processamento                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ProcLogIni( aButtons )
	
	AADD(aButtons, { 5,.T.,{|| Pergunte("CTB410",.T. ) } } )
	AADD(aButtons, { 1,.T.,{|| nOpca:= 1, If( CtbOk(), FechaBatch(), nOpca:=0 ) }} )
	AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )
	
	FormBatch( cCadastro, aSays, aButtons )
		                                    
	If nOpca == 1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o log de processamento   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ProcLogAtu("INICIO")
	   
		If MV_PAR15 == 1 .And. !Empty(xFilial("CT2")) // Seleciona filiais
			oProcess := MsNewProcess():New({|lEnd| Ctb410Fil(oProcess,Nil)},"","",.F.)
		Else
			oProcess := MsNewProcess():New({|lEnd| Ctb410Proc(oProcess)},"","",.F.)
		EndIf
		
		oProcess:Activate()		
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o log de processamento   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ProcLogAtu("FIM")
	
	Endif
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ctb410Fil ºAutor  ³ Daniel Leme        º Data ³  08/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Seleção de filiais e execução neste modo                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBA410                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ctb410Fil(oProcess,oSelF)
Local cFilIni 	:= cFIlAnt
Local aArea		:= GetArea()
Local lRpo1_1	:= Iif(AdmGetRpo("R1.1") == .T.,.T.,.F.) 
Local aSM0 		:= Iif( FindFunction( "ADMGETFIL" ) , ADMGETFIL() , {} )
Local nContFil := 0
Local aCalend	:= {}
Local cProcFil	:= ""

If Len( aSM0 ) > 0
	If mv_par12 == 1 .AND. mv_par13 == 1
		aCalend := CtbCalend(aSM0)
	EndIf
	For nContFil := 1 to Len(aSM0)	
		
		If cProcFil != xFilial( "CTG", aSM0[nContFil] )
		
			cFilAnt := aSM0[nContFil]
	
			If lRpo1_1
				oSelf:SaveLog( STR0046 + cFilAnt)//"MENSAGEM: EXECUTANDO A APURACAO DA FILIAL "
			Else
				ProcLogAtu(STR0064,STR0047+ cFilAnt)//" EXECUTANDO A APURACAO DA FILIAL "
			EndIf
	
			Ctb410Proc(oProcess,oSelf)			
			cProcFil := xFilial( "CTG", aSM0[nContFil] )
		EndIf			
		
	Next nContFil
	
	If Len(aCalend) > 0 
		A410Calend( oProcess, oSelf, aCalend)
	EndIf
	cFIlAnt := cFilIni
Else
	ProcLogAtu("ERRO",STR0014,STR0065 )     //"Atenção!"###"Nenhuma empresa/filial selecionada!"
Endif

RestArea(aArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A410CalendºAutor  ³ Daniel Leme        º Data ³  08/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Encerramento de Calendários selecionados                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBA410                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A410Calend( oObj, oSelf, aCalend, lEstorno )
Local aAreas 	:= {CTG->(GetArea()),;
					GetArea()}
Local lRpo1_1	:= Iif(AdmGetRpo("R1.1") == .T.,.T.,.F.) 
Local lObj 		:= ValType(oObj) == "O"
Local nTotRegua	:= Len(aCalend)
Local nI  
DEFAULT lEstorno := .F.

If !lEstorno
	If lRpo1_1
		oSelf:SaveLog(STR0064+": "+STR0066 )    //"INICIANDO O ENCERRAMENTO DE CALENDARIOS"
	Else	
		ProcLogAtu(STR0064,STR0066 )
	EndIf 
Else
	If lRpo1_1
		oSelf:SaveLog(STR0064+": "+STR0067)   //"INICIANDO A ABERTURA DE CALENDARIOS"
	Else	
		ProcLogAtu(STR0064,STR0067 )
	EndIf 
EndIf	

If lObj
	oObj:SetRegua2(nTotRegua)			 				
ElseIf lRpo1_1
	oSelf:SetRegua1(nTotRegua)	
EndIf

CTG->(DbSetOrder(1)) //-- CTG_FILIAL+CTG_CALEND+CTG_EXERC+CTG_PERIOD
For nI := 1 To Len(aCalend)
	If CTG->(MsSeek(aCalend[nI]))
		While &("CTG->(CTG_FILIAL+CTG_CALEND+CTG_EXERC)") == SubStr(aCalend[nI],1,Len(&("CTG->(CTG_FILIAL+CTG_CALEND+CTG_EXERC)")))
			If lObj
				oObj:IncRegua2(OemToAnsi(STR0048)+ " " +CTG->(CTG_EXERC+"/"+CTG_PERIOD))//#"Passo 3 -> Encerrando Exercicios... "
			ElseIf lRpo1_1
				oSelf:IncRegua1(OemToAnsi(STR0048)+ " " +CTG->(CTG_EXERC+"/"+CTG_PERIOD))//#"Passo 3 -> Encerrando Exercicios... "
			EndIf
	
			If lRpo1_1
				oSelf:SaveLog(STR0064+": "+STR0068 + CTG->(CTG_FILIAL+"/"+CTG_CALEND+"/"+CTG_EXERC+"/"+CTG_PERIOD) )   //"ENCERRANDO CALENDARIO (FIL/CAL/EXE/PER)"
			Else	
				ProcLogAtu(STR0064,STR0068 + CTG->(CTG_FILIAL+"/"+CTG_CALEND+"/"+CTG_EXERC+"/"+CTG_PERIOD) )
			EndIf	
	
			RecLock("CTG",.F.)
			If !lEstorno
				CTG->CTG_STATUS := "2" 
			Else
				CTG->CTG_STATUS := "1"
			EndIf
			CTG->(MsUnLock())
	
			If lRpo1_1
				oSelf:SaveLog(STR0064+": "+STR0069 + CTG->(CTG_FILIAL+"/"+CTG_CALEND+"/"+CTG_EXERC+"/"+CTG_PERIOD) )  //"FINALIZANDO ENCERRAMENTO CALENDARIO (FIL/CAL/EXE/PER)" 
			Else	
				ProcLogAtu(STR0064,STR0069 + CTG->(CTG_FILIAL+"/"+CTG_CALEND+"/"+CTG_EXERC+"/"+CTG_PERIOD) )
			EndIf
			CTG->(DbSkip())	
		EndDo
	EndIf
Next nI

If lRpo1_1
	oSelf:SaveLog(STR0064+": "+STR0070 )  //"FINALIZANDO O ENCERRAMENTO DE CALENDÁRIOS"
Else	
	ProcLogAtu(STR0064,STR0070 )
EndIf	

aEval(aAreas, { |x| RestArea(x) })

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ctb410ProcºAutor  ³ Daniel Leme        º Data ³  08/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Processo principal de geração de lançamentos de encerramen-º±±
±±º          ³ to e abertura de exercícios. Efetua chamada à função de    º±±
±±º          ³ estorno                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBA410                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ctb410Proc(oObj,oSelf)

Local nx,nProcCnt
Local dLastProc
Local lAbertura
Local dDataILP		:= mv_par01		//Data Inicial de Apuração
Local dDataFLP		:= mv_par01		//Data Final de Apuracao
Local cLote 		:= mv_par03		//Num. do lote que sera gerado os lancamentos
Local cSubLote		:= mv_par04		//Num. do sublote que sera gerado os lancamentos
Local cDoc			:= mv_par05		//Num. do doc. que sera gerado os lancamentos
Local nLinha		:= 0
Local cLinha		:= '000'
Local cLinhaLan		:= '001'
Local cSeqLan		:= "001"
Local cProcFil		:= ""

Local lFirst 		:= .T.

Local nRecLan		:= 0
Local nOpcGRV 		:= 3			/// 3 = INCLUI LANCAMENTO / 4 = ALTERA
Local cHP			:= mv_par06		//Historico Padrao utilizado nos lancamentos
Local cContaIni		:= mv_par10		//Conta Inicial
Local cContaFim		:= mv_par11		//Conta Final
Local lMoedaEsp		:= Iif(mv_par07==2,.T.,.F.)	//Moedas
Local cMoeda		:= StrZero(Val(mv_par08),2)			//Define qual a moeda especifica
Local cTpSaldo		:= mv_par09		//Tipo de Saldo.
Local lPergOk		:= .T.
Local lClVl			:=	CtbMovSaldo("CTH")
Local lItem			:=	CtbMovSaldo("CTD")
Local lCusto		:= 	CtbMovSaldo("CTT")
Local aCtbMoeda 	:= {}
Local nInicio		:= 0
Local nFinal		:= 0
Local cDescHP		:= ""                                        
Local dDataAILP		:= dDataILP-1
Local dDataIRep		:= dDataFLP
Local dDataFRep		:= dDataFLP
Local lSlbase		:= Iif(GETMV("MV_ATUSAL")=="N",.F.,.T.)

////////////////////////////////////////////////////////////////////////////////////////
Local lObj		:= ValType(oObj) == "O"
Local cExerc	:= alltrim(str(Year(dDataFLP),4))

Local lJaProc 	:= .F.			/// se a rotina jÁ comecou a transferir registros p/ cv6 ou nÃo
Local lCriaTRB	:= .T.			/// se deve ou nao criar um trb novo
Local lNovoTRB	:= .T.			/// se foi cria

Local cTpSldAnt	:= ""

Local cMoedAnt	:= ""
Local CTF_LOCK	:= 0

Local nForaCols	:= 0

Local cClVlPon	:= cSpacCL
Local cItemPon	:= cSpacIT
Local cCCPon	:= cSpacCC
Local cCtaPon	:= cSpacCT
Local cClVlLP	:= cSpacCL
Local cItemLP	:= cSpacIT
Local cCCLP		:= cSpacCC
Local lCtaOk	:= .T.
Local cDigPon	:= ""
Local aCriter	:= {}         		/// CRITERIO DE CONVERSAO DA CONTA DE ORIGEM (FORA DE USO)
Local aCritLP	:= {}				/// CRITERIO DE CONVERSAO DA CONTA DE APURACAO (FORA DE USO)
Local aCritPon	:= {}               /// CRITERIO DE CONVERSAO DA CONTA PONTE (FORA DE USO)   

Local aFilters	:= {}

Local lCTZDeb 	:= .F.

Local lGrvCT7		:= IIf(ExistBlock("GRVCT7"),.T.,.F.) // Aqui
Local lGrvCT3		:= IIf(ExistBlock("GRVCT3"),.T.,.F.) // Aqui
Local lGrvCT4		:= IIf(ExistBlock("GRVCT4"),.T.,.F.) // Aqui
Local lGrvCTI		:= IIf(ExistBlock("GRVCTI"),.T.,.F.) // Aqui
Local lEstorno		:= mv_par13 == 2
Local lAtuSldCT7	:= .T.
Local lAtuSldCT3	:= .T.
Local lAtuSldCT4	:= .T.
Local lAtuSldCTI	:= .T.
Local lRpo1_1		:= Iif(AdmGetRpo("R1.1") == .T.,.T.,.F.) 
Local aOutrEntid
Local aEntid
Local lFiltra		:= .F.
Local lFilCT		:= .F.
Local aCalend		:= {}

PRIVATE aCols 		:= {} // Utilizada na conversao das moedas
Private cSeqCorr  := ""

If cPaisLoc == 'CHI' .and. Val(cLinha) < 2  // a partir da segunda linha do lanc., o correlativo eh o mesmo
	cSeqCorr := CTBSqCor( CTBSubToPad(cSubLote) )
EndIf

//-- Seleção dos calendários, se não forem selecionadas várias filiais.
If mv_par12 == 1 .And. mv_par15 == 2 .AND. !lEstorno
	aCalend := CtbCalend()
EndIf

If mv_par15 == 1 .And. Empty(xFilial("CT2"))
	If lRpo1_1
		oSelf:SaveLog(STR0071)   //"TRATAMENTO MULTI FILIAL DESABILITADO: CT2 COMPARTILHADO"
	Else
		ProcLogAtu(STR0064,STR0071)
	EndIf 
EndIf

////////////////////////////////////////////////////////////////////////////////////////

// Sub-Lote somente eh informado se estiver em branco
mv_par04 := If(Empty(GetMV("MV_SUBLOTE")), mv_par04, GetMV("MV_SUBLOTE"))

If lMoedaEsp					// Moeda especifica
	cMoeda	:= mv_par08
	aCtbMoeda := CtbMoeda(cMoeda)
	If Empty(aCtbMoeda[1])
		Help("",1,"NOMOEDA",,OemtoAnsi(STR0055),1,0)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o log de processamento com o erro  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRpo1_1
			oSelf:SaveLog(Ap5GetHelp("NOMOEDA"))
		Else
			ProcLogAtu("ERRO","NOMOEDA",Ap5GetHelp("NOMOEDA"))
		EndIf
		Return
	EndIf                  
	nInicio := val(cMoeda)
	nFinal	:= val(cMoeda)
Else
	nInicio	:= 1
	nFinal	:= __nQuantas
EndIf

If Empty(mv_par01)
	mv_par01 := CTOD("01/01/80")
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ANTES DE INICIAR O PROCESSAMENTO, VERIFICO OS PARAMETROS.	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Data de Apuracao nao preenchida.
For nProcCnt :=  1 To 2 
	                
	lAbertura := (nProcCnt==2)
	dDataFLP := If( !lAbertura, mv_par01, mv_par02 )
	If Empty(dDataFLP)                              
		Help("",1,"NOCTBDTLP",,OemtoAnsi(STR0056),1,0)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o log de processamento com o erro  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRpo1_1
			oSelf:SaveLog(Ap5GetHelp("NOCTBDTLP"))
		Else
			ProcLogAtu("ERRO","NOCTBDTLP",Ap5GetHelp("NOCTBDTLP"))
	    EndIf
		Return(.F.)
	ElseIf !lEstorno
		//Verificar se o calendario da data solicitada esta encerrado
		lPergOk	:= CtbValiDt(1,dDataFLP,,cTpSaldo)
		If !lPergOk
			Exit
		EndIf
	EndIf                            
Next	
//Historico Padrao nao preenchido.
If Empty(cHP)	
	Help("",1,"CTHPVAZIO",,OemtoAnsi(STR0057),1,0)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o log de processamento com o erro  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRpo1_1
		oSelf:SaveLog(Ap5GetHelp("CTHPVAZIO"))
	Else
		ProcLogAtu("ERRO","CTHPVAZIO",Ap5GetHelp("CTHPVAZIO"))
	EndIf
	lPergOk := .F.
Else
	dbSelectArea("CT8")
	dbSetOrder(1)
	MsSeek(xFilial("CT8")+cHP)
	If found()
		cDescHP 	:= CT8->CT8_DESC
	Else            
		//Historico Padrao nao existe no cadastro.
		PutSX1Help("SCT210NOHP",{"Preencha com um codigo de historico","padrão válido."},{"Llene con un codigo de historial","estandar valido."},{"Fill in the field with a valid standard","history code"})
	   	Help(" ",1,"CT210NOHP",,"FILIAL "+cFilAnt,2,0)
					
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o log de processamento com o erro  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRpo1_1
			oSelf:SaveLog(Ap5GetHelp("CT210NOHP"))
		Else
			ProcLogAtu("ERRO","CT210NOHP",Ap5GetHelp("CT210NOHP"))
		EndIf	
	
		lPergOk := .F.
	Endif
Endif                             
	
//Lote nao preenchido.
If Empty(cLote)
	Help("",1,"NOCT210LOT",,OemtoAnsi(STR0058),1,0)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o log de processamento com o erro  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRpo1_1
		oSelf:SaveLog(Ap5GetHelp("NOCT210LOT"))
	Else
		ProcLogAtu("ERRO","NOCT210LOT",Ap5GetHelp("NOCT210LOT"))
	EndIf
	lPergOk := .F.
Endif
	
//Sub Lote nao preenchido.
If Empty(cSubLote)
	Help("",1,"NOCTSUBLOT",,OemtoAnsi(STR0059),1,0)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o log de processamento com o erro  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRpo1_1
		oSelf:SaveLog(Ap5GetHelp("NOCTSUBLOT"))
	Else
		ProcLogAtu("ERRO","NOCTSUBLOT",Ap5GetHelp("NOCTSUBLOT"))
	EndIf
	lPergOk := .F.
Endif
	
//Documento nao preenchido.
If Empty(cDoc)
	Help("",1,"NOCT210DOC",,OemtoAnsi(STR0060),1,0)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o log de processamento com o erro  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRpo1_1
		oSelf:SaveLog(Ap5GetHelp("NOCT210DOC"))
	Else
		ProcLogAtu("ERRO","NOCT210DOC",Ap5GetHelp("NOCT210DOC"))
	EndIf
	lPergOk := .F.
Else	//Se o documento estiver preenchido, verifico se existe lancamento com mesmo numero
		//de lote, sublote, documento e data
	dbSelectArea("CT2")
	dbSetOrder(1)

	For nProcCnt :=  1 To 2 
		                
		lAbertura := (nProcCnt==2)
		dDataFLP := If( !lAbertura, mv_par01, mv_par02 )
		If MsSeek(xFilial()+dtos(dDataFLP)+cLote+cSubLote+cDoc) .AND. !lEstorno	
			lPergOk := .F.		
			MsgAlert(OemtoAnsi(STR0009))//Data+Lote+Sublote+documento ja existe. 		
			Exit
	    EndIf
	Next
Endif

If !lEstorno .AND. lPergOk
	lPergOk:= Ct410Vld(dDataILP,dDataFLP)
EndIf
	
//Conta Inicial e Conta Final nao preenchidos. 	
If Empty(cContaIni) .And. Empty(cContaFim)
	Help("",1,"NOCT210CT",,OemtoAnsi(STR0061),1,0)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o log de processamento com o erro  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRpo1_1
		oSelf:SaveLog(Ap5GetHelp("NOCT210CT"))
	Else
		ProcLogAtu("ERRO","NOCT210CT",Ap5GetHelp("NOCT210CT"))
	EndIf
	lPergOk := .F.
Endif                                          
	
//Se for moeda especifica, verificar se a moeda esta preenchida
If lMoedaEsp
	If Empty(cMoeda)
		Help("",1,"NOCTMOEDA",,OemtoAnsi(STR0062),1,0)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o log de processamento com o erro  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRpo1_1
			oSelf:SaveLog(Ap5GetHelp("NOCTMOEDA"))
		Else
			ProcLogAtu("ERRO","NOCTMOEDA",Ap5GetHelp("NOCTMOEDA"))
		EndIf	

		lPergOk := .F.
	Endif
EndIf	
	     
//Tipo de saldo nao preenchido
If Empty(cTpSaldo)
	Help("",1,"NO210TPSLD",,OemtoAnsi(STR0063),1,0)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o log de processamento com o erro  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRpo1_1
		oSelf:SaveLog(Ap5GetHelp("NO210TPSLD"))
	Else
		proclogatu("ERRO","NO210TPSLD",Ap5GetHelp("NO210TPSLD"))
    EndIf
	lPergOk := .F.
Endif	       

//Verifica se tem algum saldo basico desatualizado. Definido que essa verificacao so sera 
//feita em top connect, pois se fosse fazer em codebase iria degradar muito a performance
//do sistema. 
If !lSlBase //So ira fazer a verificacao, caso o parametro MV_ATUSAL esteja com "N"
	For nx := nInicio To nFinal
		dLastProc := GetCv7Date(cTpSaldo,StrZero(nx,2))
		For nProcCnt := 1 To 2
			lAbertura := (nProcCnt==2)
			dDataFLP  := If( !lAbertura, mv_par01, mv_par02 )

			If dDataFLP > dLastProc
				lPergOk := .F.
				MsgAlert(OemToAnsi(STR0010)+"Saldo : "+ cTpSaldo+" Moeda : "+StrZero(nx,2))//"Ha saldos basicos desatualizados. Favor atualizar os saldos."	
				Exit
			EndIf
		Next nProcCnt
		If !lPergOk
			Exit
		EndIf
	Next nx
EndIf

//SE OS PARAMETROS NAO ESTIVEREM DEVIDAMENTE PREENCHIDOS               
If !lPergOk	
	Return
Endif		
////////////////////////////////////////////////////////////////////////////////////////

If lEstorno
	CT410Est(oObj,oSelf)
Else
	////////////////////////////////////////////////////////////////////////////////////////
	/// CRIA ARQUIVO DE TRABALHO PARA GUARDAR OS SALDOS A SEREM ZERADOS
	////////////////////////////////////////////////////////////////////////////////////////
	aTpSaldos	:= {cTpSaldo}
	
	
	cArqTRB := "LENC_" + cEmpAnt + cFilAnt + Right( cExerc, 2) 
	
	/// CRIACAO DE ARQUIVO TEMPORARIO.
	If ! Ct410CrTrb(cArqTRB,lJaProc,lCriaTRB,@lNovoTRB)
		Return
	EndIf
	
	If Empty(cContaFim)
		cContaFim := Replicate("Z",nTamCta)
	Endif
	
	aAdd(aFilters,{"CT", cContaIni,cContaFim} ) //Da Conta | a Conta
	
	////////////////////////////////////////////////////////////////////
	/// LE OS SALDOS DAS ENTIDADES E GUARDA NO ARQUIVO DE TRABALHO
	////////////////////////////////////////////////////////////////////
	If lNovoTRB
		/// VERIFICO OS SALDOS DA CLASSE DE VALOR (CTI) GRAVANDO NO TRB.
		If lClvl
			If lRpo1_1
				oSelf:SaveLog(STR0064+": "+STR0072+" CTI")   //"MENSAGEM" "OBTENDO SALDOS DO" 
			Else	
				ProcLogAtu(STR0064,STR0072+" CTI")//"MENSAGEM" "OBTENDO SALDOS DO"
			EndIf	
			CTB410GTRB('CTI',dDataAILP,dDataFLP,aTpSaldos,oObj,lCusto,lItem,lClvl,aFilters,lMoedaEsp,cMoeda,oSelf)
			If lRpo1_1
				oSelf:SaveLog(STR0064+": "+STR0073+" CTI")	//"MENSAGEM" "FIM OBTENDO SALDOS"
			Else	
				ProcLogAtu(STR0064,STR0073+" CTI")	//"MENSAGEM" "FIM OBTENDO SALDOS"
			EndIf	
		EndIf
		/// VERIFICO OS SALDOS DO ITEM CONTABIL (CT4) GRAVANDO NO TRB.
		If lItem
			If lRpo1_1
				oSelf:SaveLog(STR0064+": "+STR0072+" CT4") //"MENSAGEM" "OBTENDO SALDOS DO"
			Else
				ProcLogAtu(STR0064,STR0072+" CT4") //"MENSAGEM" "OBTENDO SALDOS DO"
			EndIf	
			CTB410GTRB('CT4',dDataAILP,dDataFLP,aTpSaldos,oObj,lCusto,lItem,lClvl,aFilters,lMoedaEsp,cMoeda,oSelf)
			If lRpo1_1
				oSelf:SaveLog(STR0064+": "+STR0073+" CT4")  	//"MENSAGEM" "FIM OBTENDO SALDOS DO"
			Else
				ProcLogAtu(STR0064,STR0073+" CT4")	//"MENSAGEM" "FIM OBTENDO SALDOS DO"
			EndIf	
		EndIf
		/// VERIFICO OS SALDOS DO CENTRO DE CUSTO(CT3) GRAVANDO NO TRB.
		If lCusto
			If lRpo1_1
				oSelf:SaveLog(STR0064+": "+STR0072+" CT3")
			Else
				ProcLogAtu(STR0064,STR0072+" CT3")
			EndIf	
			CTB410GTRB('CT3',dDataAILP,dDataFLP,aTpSaldos,oObj,lCusto,lItem,lClvl,aFilters,lMoedaEsp,cMoeda,oSelf)
			If lRpo1_1
				oSelf:SaveLog(STR0064+": "+STR0073+" CT3")
			Else
				ProcLogAtu(STR0064,STR0073+" CT3")
			EndIf	
		EndIf
	
		/// VERIFICO OS SALDOS DA CONTA.(CT7) GRAVANDO NO TRB.
		If lRpo1_1
			oSelf:SaveLog(STR0064+": "+STR0072+" CT7")
		Else	
			ProcLogAtu(STR0064,STR0072+" CT7")
		EndIf	
		CTB410GTRB('CT7',dDataAILP,dDataFLP,aTpSaldos,oObj,lCusto,lItem,lClvl,aFilters,lMoedaEsp,cMoeda,oSelf)
		If lRpo1_1
			oSelf:SaveLog(STR0064+": "+STR0073+" CT7")
	    Else
			ProcLogAtu(STR0064,STR0073+" CT7")
		EndIf	
	EndIf
	
	////////////////////////////////////////////////////////////////////////////////////////
	/// LE O ARQUIVO DE TRABALHO E GRAVA OS LANÇAMENTOS DE APURACAO
	////////////////////////////////////////////////////////////////////////////////////////
	If lRpo1_1
		oSelf:SaveLog(STR0064+": "+STR0074 ) //"INICIANDO A LEITURA/GRAVAÇÃO DOS LANÇAMENTOS"
	Else
		ProcLogAtu(STR0064,STR0074 )
	EndIf
	
	dbSelectArea("TRB")
	dbSetOrder(1)
	dbGoTop()
	
	If lObj
		oObj:SetRegua2(TRB->(RecCount()))			 				
	ElseIf lRpo1_1
		oSelf:SetRegua2(TRB->(RecCount()))
	EndIf 
	
	nExecLin := 0
	
	lFiltra := ValType(aFilters) == "A"
	
	If lFiltra
		lFilCT := Len(aFilters) >= 1 .and. Len(aFilters[1]) >= 3 .and. (!Empty(aFilters[1][2]) .or. !Empty(aFilters[1][3]) )
	EndIf
	
	For nProcCnt :=  1 To 2 
		TRB->(DbGoTop())
		                
		lAbertura := (nProcCnt==2)
		dDataILP := If( !lAbertura, mv_par01, mv_par02 )
		dDataFLP := If( !lAbertura, mv_par01, mv_par02 )
		While TRB->(!Eof())  
		
			If lFilCT
				If TRB->CONTA < aFilters[1][2] .or. TRB->CONTA > aFilters[1][3]
					TRB->(dbSkip())
					Loop
				EndIf
			EndIf
			
			If lObj
				oObj:IncRegua2(OemToAnsi(STR0021+TRB->MOEDA+STR0022+TRB->TPSALDO))//"Passo 2 -> Gravando lançamentos Moeda "//" Saldo "
			ElseIf lRpo1_1
				oSelf:IncRegua2(OemToAnsi(STR0021+TRB->MOEDA+STR0022+TRB->TPSALDO))//"Passo 2 -> Gravando lançamentos Moeda "//" Saldo "
			EndIf
		
			If lJaProc
				If TRB->JAPROC == "S"
					TRB->(dbSkip())
					Loop			
				EndIf
			EndIf
		    
		   	nSaldo := TRB->SALDOC - TRB->SALDOD
			
			nExecLin++
			If nExecLin == 1
				nSaldo := TRB->SALDOC
			ElseIf nExecLin == 2
				nSaldo := TRB->SALDOD * -1
			EndIf
		    
		    If lAbertura
		    	nSaldo := nSaldo * (-1)
		    EndIf
		    
		    If nSaldo <> 0	    
				nLinha := DecodSoma1( cLinha )   // a funcao esta no fonte ctbxfuna.prx
		
				If lFirst .or. nLinha > nMAX_LINHA .or. TRB->TPSALDO <> cTpSldAnt .or. TRB->MOEDA <> cMoedAnt
					cMoedAnt	:= TRB->MOEDA
					cTpSldAnt	:= TRB->TPSALDO
				
					Do While ! ProxDoc(dDataFLP,cLote,cSubLote,@cDoc,@CTF_LOCK)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Caso o N§ do Doc estourou, incrementa o lote         ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						cLote := Soma1(cLote)
						DbSelectArea("SX5")
		
						If MsSeek( xFilial("SX5" )+ "09CTB" , .F.)
							RecLock("SX5")
							SX5->X5_DESCRI := Substr(cLote,3,4)
							MsUnlock()
						EndIf
		
					Enddo
			
					If cPaisLoc == 'CHI' .and. Val(cLinha) < 2  // a partir da segunda linha do lanc., o correlativo eh o mesmo
						cSeqCorr := CTBSqCor( CTBSubToPad(cSubLote) )
					EndIf
			
					lFirst := .F.
					cLinha := "001"
					nLinha := 1
					cSeqLan:= "001"
				EndIf
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³SUBSTITUI VARIAVEIS DAS           ³
				//³- ENTIDADES PONTE                 ³
				//³- ENTIDADES DE APURACAO           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
				lPergOk := .T.
				cCtaPon	:= cSpacCT
				
				Ct410ValCt(TRB->CONTA,@cCtaPon,@cDigPon,@lCtaOk,@aCriter,@aCritPon,@aCritLP)  				
			
				cCCPon	:= cSpacCC
				cCCLP	:= cSpacCC
				If lPergOk .and. lCusto .and. !Empty(TRB->CUSTO)
					Ct410ValCC(TRB->CUSTO,@cCCPon,@cCCLP,@lPergOk)											
				EndIf
			
				cItemPon	:= cSpacIT
				cItemLP		:= cSpacIT
				If lPergOk .and. lItem .and. !Empty(TRB->ITEM)
					Ct410ValIt(TRB->ITEM,@cItemPon,@cItemLP,@lPergOk)						
				EndIf
			
				cClVlPon	:= cSpacCL
				cClVlLP		:= cSpacCL
				If lPergOk .and. lClvl .and. !Empty(TRB->CLVL)
					Ct410ValCV(TRB->CLVL,@cClVlPon,@cClVlLP,@lPergOk) 
				EndIf
			
				/// SE HOUVER ALGUM PROBLEMA COM AS ENTIDADES PONTE/APURACAO DO CADASTRO
				If !lPergOk                                              	
					/// PASSA PARA O PROXIMO DO TRB SEM MARCAR COMO "JÁ PROCESSADO"
					/// AVALIAR CORREÇÃO NO CADASTRO E PROCESSAMENTO SÓ DOS PENDENTES PELO TRB
					TRB->(dbSkip())
					Loop
				EndIf		
							
				If nSaldo > 0
					cTipo		:= "1"
					cDebito	:= TRB->CONTA
					cCustoDeb	:= TRB->CUSTO
					cItemDeb	:= TRB->ITEM
					cClVlDeb	:= TRB->CLVL
			
					cCredito	:= cSpacCT
					cCustoCrd	:= cSpacCC
					cItemCrd	:= cSpacIT
					cClVlCrd	:= cSpacCL
			
					lCTZDeb := .T.	
				Else
					cTipo		:= "2"
					cDebito	:= cSpacCt
					cCustoDeb	:= cSpacCC
					cItemDeb	:= cSpacIT
					cClVlDeb	:= cSpacCL
					
					cCredito	:= TRB->CONTA
					cCustoCrd	:= TRB->CUSTO
					cItemCrd	:= TRB->ITEM	
					cClVlCrd	:= TRB->CLVL
			
					lCTZDeb := .F.
				EndIf 
				
				//Grava lancamento na moeda 01
				nSaldo 		:= ABS(nSaldo)	
				nMoedAtu	:= VAL(TRB->MOEDA)
			    
			    //////////////////////////////////////////////////////////////////////////////////////////
			    //////////////////////////////////////////////////////////////////////////////////////////
				If TRB->MOEDA == "01"     
					If lRpo1_1
						oSelf:SaveLog(STR0064+": "+STR0075 ) //"INICIANDO A GRAVAÇÃO DOS SALDOS (MOEDA 01)"                                                                                                                                                                                                                                                                                                                                                                                                                                                                        
					Else	
						ProcLogAtu(STR0064,STR0075 )
					EndIf	
		
					aOutrEntid 	:= CtbOutrEnt(.F., "TRB")
					aEntid 		:= aOutrEntid[1]
		
					//////////////////////////////////////////////////////////////////////////////////////////
					/// FUNCAO GRAVACTx AINDA ESTA GRAVANDO SALDO ANTERIOR INCORRETO QDO JÁ EXISTE LANC. NO DIA DE LP
					/// CHAMA A GRAVSALDO PARA ATUALIZAR OS ACUMULADOS CORRETAMENTE E 
					/// CHAMA REPROCESSAMENTO DO DIA DE APURACAO AO FINAL DO PROCESSAMENTO PARA ACERTAR SLD.ANTERIOR DO DIA.
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³	/// GRAVA SALDO RELATIVO AO LANÇAMENTO  (CTx_LP = 'Z')                   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					CtbGravSaldo(cLote,cSubLote,cDoc,dDataFLP,cTipo,"01",;
						cDebito,cCredito,;
						cCustoDeb,cCustoCrd,;
						cItemDeb,cItemCrd,;
						cClVlDeb,cClVlCrd,;
						nSaldo,TRB->TPSALDO,3,;
						cDebito,cCredito,;
						cCustoDeb,cCustoCrd,;
						cItemDeb,cItemCrd,;
						cClVlDeb,cClVlCrd,;			
						0,cTipo,TRB->TPSALDO,"01",;			
						lCusto,lItem,lClVL,;
						,.T.,.F.,dDataFLP,;
						lGrvCT7,lGrvCT3,lGrvCT4,lGrvCTI,;
						lAtuSldCT7,lAtuSldCT3,lAtuSldCT4,lAtuSldCTI,,"+"/*cOperacao*/, aEntid)
			
					If lRpo1_1
						oSelf:SaveLog(STR0064+": "+STR0076 ) //"MENSAGEM","FINALIZANDO A GRAVAÇÃO DOS SALDOS"
					Else	
						ProcLogAtu(STR0064,STR0076 )
					EndIf	
		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³PREPARA VARIAVEIS PARA INCLUSAO/ALTERACAO DE LANCAMENTO NO CT2³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
					If lRpo1_1
						oSelf:SaveLog(STR0064+": "+STR0077+" (01)" )//"INICIANDO A INCLUSAO/ALTERACAO DOS LANCAMENTOS NO CT2"
					Else	
						ProcLogAtu(STR0064,STR0077+" (01)" ) 
					EndIf	
		
					nOpcGRV := 3
					cLinhaLan := cLinha ///SE HOUVER CONT. DE HISTORICO GRAVA CTZ NA LINHA DE LANÇAMENTO
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³GRAVA LANCAMENTO DE APURACAO NO CT2³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aCols := { { "01", " ", nSaldo, "2", .F., nSaldo } }
		
					If lRpo1_1
						oSelf:SaveLog(STR0064+": "+STR0078 )   //"GRAVAÇÃO DO LANÇAMENTO (01)"
					Else		
						ProcLogAtu(STR0064,STR0078 )  //"GRAVAÇÃO DO LANÇAMENTO (01)"
					EndIf	
		
					BEGIN TRANSACTION
					
					GravaLanc(dDataFLP,cLote,cSubLote,cDoc,@cLinha,cTipo,'01',cHP,cDebito,cCredito,;
							cCustoDeb,cCustoCrd,cItemDeb,cItemCrd,cClVlDeb,cClVlCrd,nSaldo,cDescHP,;
							TRB->TPSALDO,@cSeqLan,nOpcGrv,.F.,aCols,cEmpAnt,cFilAnt,,,,,,"CTBA410",.F., , ,dDataFLP,@nRecLan)
			
				 	lGravouLan := .T.
				 				
					If lRpo1_1
						oSelf:SaveLog(STR0064+": "+STR0079)     //"FIM DA GRAVAÇÃO DO LANÇAMENTO (01)"
					Else		
						ProcLogAtu(STR0064,STR0079 )
					EndIF	
		
					END TRANSACTION
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ATUALIZA FLAG (CTx_LP e CTx_DTLP)                   ³
					//³NOS REGISTROS DE SALDO NO PERIODO.                  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lRpo1_1
						oSelf:SaveLog(STR0064+": "+STR0080)   //GRAVAÇÃO DA FLGLP (01)
					Else
						ProcLogAtu(STR0064,STR0080)
					EndIf	
					Ct410FlgLP(TRB->CONTA,TRB->CUSTO,TRB->ITEM,TRB->CLVL, dDataILP, TRB->TPSALDO, dDataFLP, TRB->MOEDA)
					If lRpo1_1
						oSelf:SaveLog(STR0064+": "+STR0081 )  //FIM DA GRAVAÇÃO DA FLGLP (01)"
					Else	
						ProcLogAtu(STR0064,STR0081 )
					EndIf	
		
					If lRpo1_1
						oSelf:SaveLog(STR0064+": "+STR0082+" (01)")  //FINALIZANDO A INCLUSAO/ALTERACAO DOS LANCAMENTOS NO CT2
					Else	
						ProcLogAtu(STR0064,STR0082+" (01)" )
					EndIf	
						//////////////////////////////////////////////////////////////////////////////////////////
				Else	/// Grava Lancamento na moeda 0X com valor zerado na moeda 01
						//////////////////////////////////////////////////////////////////////////////////////////
					If lRpo1_1
						oSelf:SaveLog(STR0064+": "+STR0077+" ("+TRB->MOEDA+")" ) //"INICIANDO A INCLUSAO/ALTERACAO DOS LANCAMENTOS NO CT2"
					Else	
						ProcLogAtu(STR0064,STR0077+" ("+TRB->MOEDA+")" )
		    		EndIf
		    		
					If val(TRB->MOEDA) > 2
						nForaCols	:= VAL(TRB->MOEDA)-2
					Else                
						nForaCols	:= 0
					EndIf		
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³PREPARA VARIAVEIS PARA INCLUSAO/ALTERACAO DE LANCAMENTO NO CT2³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
				    nOpcGRV := 3
					cLinhaLan := cLinha ///SE HOUVER CONT. DE HISTORICO GRAVA CTZ NA LINHA DE LANÇAMENTO		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³GRAVA LANCAMENTO DE APURACAO - RELATIVO A MOEDA 01 COM VALOR ZERADO³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
					aCols := { { "01", " ", 0.00, "2", .F., 0 },{ TRB->MOEDA, "4", nSaldo, "2", .F., nSaldo } }
			        
					BEGIN TRANSACTION
			
					If nOpcGrv <> 4	/// NAO PRECISA ALTERAR SE O VALOR NA MOEDA 01 É ZERO
						GravaLanc(dDataFLP,cLote,cSubLote,cDoc,@cLinha,cTipo,'01',cHP,cDebito,cCredito,;
							  cCustoDeb,cCustoCrd,cItemDeb,cItemCrd,cClVlDeb,cClVlCrd,0,cDescHP,;
							  TRB->TPSALDO,@cSeqLan,nOpcGrv,.F.,aCols,cEmpAnt,cFilAnt,0,,,,,"CTBA410",.F., , ,dDataFLP)
					EndIf
			        
					/// FUNCAO GRAVACTx AINDA ESTA GRAVANDO SALDO ANTERIOR INCORRETO QDO JÁ EXISTE LANC. NO DIA DE LP
					/// CHAMA A GRAVSALDO PARA ATUALIZAR OS ACUMULADOS CORRETAMENTE E 
					/// CHAMA REPROCESSAMENTO DO DIA DE APURACAO AO FINAL DO PROCESSAMENTO PARA ACERTAR SLD.ANTERIOR DO DIA.
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³	/// GRAVA SALDO RELATIVO AO LANÇAMENTO (CTx_LP = 'Z')                    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					CtbGravSaldo(cLote,cSubLote,cDoc,dDataFLP,cTipo,TRB->MOEDA,;
						cDebito,cCredito,;
						cCustoDeb,cCustoCrd,;
						cItemDeb,cItemCrd,;
						cClVlDeb,cClVlCrd,;
						nSaldo,TRB->TPSALDO,3,;
						cDebito,cCredito,;
						cCustoDeb,cCustoCrd,;
						cItemDeb,cItemCrd,;
						cClVlDeb,cClVlCrd,;			
						0,cTipo,TRB->TPSALDO,TRB->MOEDA,;			
						lCusto,lItem,lClVL,;
						,.T.,.F.,dDataFLP,;
						lGrvCT7,lGrvCT3,lGrvCT4,lGrvCTI,;
						lAtuSldCT7,lAtuSldCT3,lAtuSldCT4,lAtuSldCTI,,"+"/*cOperacao*/, aEntid)
						  
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³GRAVA LANCAMENTO DE APURACAO NO CT2³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cLinha := cLinhaLan			/// GRAVA LANCAMENTO DA MOEDA 0X NA MESMA LINHA DA MOEDA 01
					GravaLanc(dDataFLP,cLote,cSubLote,cDoc,@cLinha,cTipo,TRB->MOEDA,cHP,cDebito,cCredito,;
						  cCustoDeb,cCustoCrd,cItemDeb,cItemCrd,cClVlDeb,cClVlCrd,0,cDescHP,;
						  TRB->TPSALDO,@cSeqLan,nOpcGrv,.F.,aCols,cEmpAnt,cFilAnt,nForaCols,,,,,"CTBA410",.F.,,,dDataFLP,@nRecLan)
			
					END TRANSACTION
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ATUALIZA FLAG (CTx_LP e CTx_DTLP)                   ³
					//³NOS REGISTROS DE SALDO NO PERIODO.                  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					Ct410FlgLP(TRB->CONTA,TRB->CUSTO,TRB->ITEM,TRB->CLVL, dDataILP, TRB->TPSALDO, dDataFLP, TRB->MOEDA)
		
					If lRpo1_1				  
						oSelf:SaveLog(STR0064+": "+STR0082+" ("+TRB->MOEDA+")" )   //FINALIZANDO A INCLUSAO/ALTERACAO DOS LANCAMENTOS NO CT2
					Else	
						ProcLogAtu(STR0064,STR0082+" ("+TRB->MOEDA+")" )
					EndIf	
						  
					lGravouLan := .T.			  
				EndIf
			EndIf
		
			If nExecLin <= 0 .or. nExecLin >= 2	/// Se houve quebra em 2 linhas (pois Deb e Cred estavam iguais) vai manter na mesma conta.
				If lRpo1_1
					oSelf:SaveLog(STR0064+": "+STR0083 )  //GRAVANDO FLAG DO PROCESSAMENTO
				Else	
					ProcLogAtu(STR0064,STR0083 )
				EndIf	
		
				RecLock("TRB",.F.)
				Field->JAPROC := "S"
				TRB->(MsUnlock())
			 
				TRB->(dbSkip())
				nExecLin := 0
		
				If lRpo1_1
					oSelf:SaveLog(STR0064+": "+STR0084 ) //FINALIZANDO A GRAVAÇÃO DO FLAG DO PROCESSAMENTO"
				Else
					ProcLogAtu(STR0064,STR0084 )
				EndIf	
			EndIf		
		EndDo
	Next nProcCnt
	
	dDataILP := mv_par01
	dDataFLP := mv_par01
	
	If lRpo1_1
		oSelf:SaveLog(STR0064+": "+STR0085 )  //FINAL DA LEITURA/GRAVAÇÃO DOS LANÇAMENTOS
	Else
		ProcLogAtu(STR0064,STR0085 )
	EndIf	
	
	If lGravouLan
		
		//Chamo o Reprocessamento, se tiver saldos com data posterior ao zeramento.
		//Somente atualizo os saldos basicos
		If ( mv_par14 == 1 ) .AND. !Empty(dDataFRep)
			If lRpo1_1
				oSelf:SaveLog(STR0064+": "+STR0086 )  //REPROCESSANDO OS SALDOS
			Else	
				ProcLogAtu(STR0064,STR0086 )
			EndIf	
			CTBA190(.T.,dDataIRep,dDataFRep,cFilAnt,cFilAnt,cTpSaldo,lMoedaEsp,cMoeda)
			If lRpo1_1
				oSelf:SaveLog(STR0064+": "+STR0087  )  //FINALIZANDO O REPROCESSAMENTO DOS SALDOS
	        Else
				ProcLogAtu(STR0064,STR0087 )
			EndIf	
		EndIf
	EndIf
	
	If lRpo1_1
		oSelf:SaveLog(STR0064+": "+STR0088 )   //APAGANDO O ARQUIVO DE TRABALHO
	Else	
		ProcLogAtu(STR0064,STR0088 )
	EndIf	
	///	APAGA O ARQUIVO DE TRABALHO
	dbSelectArea("TRB")
	dbCloseArea()
	FErase(cArqIND1+OrdBagExt())
	FErase(cArqIND2+OrdBagExt())
	FErase(cArqTrb+GetDbExtension())
	If lRpo1_1
		oSelf:SaveLog(STR0064+": "+STR0089 )    //FINALIZANDO - APAGANDO O ARQUIVO DE TRABALHO"
	Else
		ProcLogAtu(STR0064,STR0089 )
	EndIf
EndIf //-- lEstorno
//-- Encerra os Exercicios selecionados
If mv_par12 == 1 .And. mv_par15 == 2
	If Len(aCalend) > 0 
		A410Calend( oObj, oSelf, aCalend)
	EndIf
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ct410VldºAutor  ³ Leandro Dourado        º Data ³  03/02/12 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida se a rotina já foi executada.                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBA410                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Ct410Vld(dDataILP,dDataFLP)
Local lDefTop 		:= IIF( FindFunction("IfDefTopCTB"), IfDefTopCTB(), .F.) // verificar se pode executar query (TOPCONN)
Local aSaveArea	:= GetArea()
Local aSaveCT2		:= CT2->(GetArea())
Local cQuery		:= ""
Local cAliasTMP	:= ""
Local lRet			:= .T.

dbSelectArea("CT2")
dbSetOrder(1)
CT2->(DbGoTop())

If lDefTop
	cAliasTMP 	:= GetNextAlias()
	
	cQuery		:= "SELECT COUNT(CT2_ROTINA) CONTADOR "
	cQuery		+= "FROM "+RetSqlName("CT2")
	cQuery		+= " WHERE CT2_FILIAL = '"+xFilial("CT2")+"' AND CT2_DATA >= '"+DTOS(dDataILP)+"' AND CT2_DATA <='"+DTOS(dDataFLP)+"' AND CT2_ROTINA='CTBA410' AND D_E_L_E_T_ <> '*'"
	cQuery 		:= Changequery(cQuery)
		
	If ( Select ( cAliasTMP ) > 0 )
		dbSelectArea ( cAliasTMP )
		dbCloseArea ()
	Endif
			
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTMP,.T.,.F.)
	
	(cAliasTMP)->(DbGoTop())
	
	If (cAliasTMP)->CONTADOR > 0
		lRet := .F.
		Help('',1,'JAEXECUTOU',,OemtoAnsi(STR0054),2,0) //Essa rotina já foi executada para esse período, favor utilizar a opção de estorno antes de utilizá-la novamente.
	EndIf
		
	dbSelectArea("CT2")
	dbCloseArea()
	
Else
	If MsSeek(xFilial("CT2")+dtos(dDataILP)) .OR. MsSeek(xFilial("CT2")+dtos(dDataFLP))
		While xFilial("CT2")==CT2->CT2_FILIAL  .AND. (DTOS(CT2->CT2_DATA) == DTOS(dDataILP) .OR. DTOS(CT2->CT2_DATA) == DTOS(dDataFLP)) .AND. CT2->(!EOF())
			If AllTrim(Upper(CT2_ROTINA)) == "CTBA410"
				lRet := .F.
				Help('',1,'JAEXECUTOU',,OemtoAnsi(STR0054),2,0)  //Essa rotina já foi executada para esse período, favor utilizar a opção de estorno antes de utilizá-la novamente.
				Exit
			EndIf
			CT2->(dbSkip())
		EndDo	
	EndIf
EndIf

RestArea(aSaveCT2)
RestArea(aSaveArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ct410CrTrbºAutor  ³ Daniel Leme        º Data ³  08/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria arquivo de Trabalho                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBA410                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ct410CrTrb(cNomeArq,lJaProc,lCriaTRB,lNovoTRB)
Local cTrb		:= ""
Local aCampos	:=  {}
Local aTamVlr	:= {}

Local cTitMsg 	:= ""
Local cMsg	  	:= ""

Local cCpoDeb 	:= ""
Local cCpoCrd 	:= ""
Local nInc		:= 0
Local nQtdEntid	:= If(FindFunction("CtbQtdEntd"),CtbQtdEntd(),4) //sao 4 entidades padroes -> conta /centro custo /item contabil/ classe de valor

aTamVlr := TamSX3("CT7_DEBITO")

aCampos := {{"IDENT"	,"C",3			,0},;
 		    {"CONTA" 	,"C",nTamCta	,0},;
 		    {"CUSTO" 	,"C",nTamCC		,0},;
 			{"ITEM"  	,"C",nTamItem	,0},;
 			{"CLVL" 	,"C",nTamClvl	,0},;
   			{"SALDOD"	,"N",aTamVlr[1]+2,aTamVlr[2]},;
   			{"SALDOC"	,"N",aTamVlr[1]+2,aTamVlr[2]},;
   			{"TPSALDO"	,"C",1			,0},;
			{"MOEDA"	,"C",2			,0},;
			{"JAPROC"	,"C",1			,0}}					 					 

// Inclui as novas entidades
For nInc := 1 To ( nQtdEntid - 4 )
    cCpoDeb := CtbCposCrDb("", "D", StrZero(nInc + 4,2)) 
	cCpoCrd := CtbCposCrDb("", "C", StrZero(nInc + 4,2))  

	aAdd( aCampos, { cCpoDeb, "C", 200, 0 } )
	aAdd( aCampos, { cCpoCrd, "C", 200, 0 } )
Next

If Empty(cArqTRB)
	cArqTRB := cNomeArq
EndIf
				
If Select("TRB") > 0
	dbSelectArea("TRB")
	dbCloseArea()
Endif

cArqIND1 := Left(cArqTRB,5)+Right(cArqTRB,2)+"A"
cArqIND2 := Left(cArqTRB,5)+Right(cArqTRB,2)+"B"

If lCriaTRB
	If File(cArqTrb+GetDbExtension())		/// SE ENCONTROU O ARQUIVO DE SALDOS FINAIS 
		cTitMsg := STR0023//"Arquivo de saldos finais já existe."
		cMsg	:= STR0024+cArqTRB+GetDbExtension()+CHR(13)+CHR(10)         ///"Arquivo encontrado: "
		cMsg	+= STR0025//"Carregar novamente saldos ? "

		nRetMsg := Aviso(cTitMsg,cMsg, { STR0026,STR0027,STR0028 } )//"Sim"//"Não"//"Sair"

		If nRetMsg == 1
			/// CASO A TRANSFERÊNCIA DE LANCAMENTOS JÁ TENHA SIDO INICIADA
			If lJaProc .and. !MsgNoYes(STR0029+chr(13)+chr(10)+STR0030,STR0031)//"Recalcular os saldos pode afetar os valores de apuracao, caso já existam lançamentos de apuracao."//"Deseja Realmente continuar ?"//"A T E N C Ä O !!!"
				Return .F.
			EndIf

			If FErase(cArqTrb+GetDbExtension()) < 0
				MsgAlert(STR0032+cArqTRB+GetDbExtension(),STR0033)//"Não foi possível excluir o arquivo: "//"Erro - Arquivo em uso ou travado."
				Return .F.
			EndIf			
			
			lNovoTRB := .T.					/// UTILIZA O ARQUIVO DE SALDOS JÁ CALCULADO (RECOMENDADO SE NÃO TRANSFERIU LANCAMENTOS)
		ElseIf nRetMsg == 2	
			lNovoTRB := .F.
		Else 
			Return .F.
		EndIf
	EndIf
Else	
	If !File(cArqTrb+GetDbExtension())	
        
		cMsg := STR0034+cArqTRB+GetDbExtension()+STR0035+CHR(13)+CHR(10)+STR0036//"Arquivo de Saldos "//" não encontrado ! "//"Recalcular saldos e continuar ?"
		
		If lJaProc
			cMsg += CHR(13)+CHR(10)+STR0037//"(Recalcular os saldos finais podera afetar o valor de apuracao se já foram movidos lançamentos)."
		EndIf

		nRetMsg := Aviso(STR0031,cMsg, { STR0026,STR0027 } )//"Atenção!!!"//"Sim"//"Não"
		
		If nRetMsg == 1
			lNovoTRB := .T.
		Else
			Return .F.
		EndIf
	Else
		lNovoTRB := .F.
	EndIf
EndIf

If File(cArqIND1+OrdBagExt())
	FErase(cArqIND1+OrdBagExt())
EndIf
If File(cArqIND2+OrdBagExt())
	FErase(cArqIND2+OrdBagExt())
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ11ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Crio arq. de trab. p/ gravar as inconsistencias.           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                        
If lNovoTRB
	cTrb	:= CriaTrab(aCampos,.T.)
	
	While FRename(cTrb+GetDbExtension(),cArqTRB+GetDbExtension()) < 0
		If !MsgNoYes(STR0038+cArqTRB+GetDbExtension()+CHR(13)+STR0039,STR0040)//"Não foi possivel criar o arquivo: "// " Tentar novamente ?"//"Erro - Arquivo em uso ou travado."
			Return .F.
		EndIf
	EndDo
EndIf

dbUseArea(.T.,,cArqTrb,"TRB",.T.,.F.)

IndRegua("TRB", cArqIND1, "TPSALDO+MOEDA+CONTA+CUSTO+ITEM+CLVL+IDENT",,, "Index...")
IndRegua("TRB", cArqIND2, "TPSALDO+MOEDA+IDENT+CONTA+CUSTO+ITEM+CLVL",,, "Index...")
dbClearIndex()
dbSetIndex(cArqIND1+OrdBagExt())
dbSetIndex(cArqIND2+OrdBagExt())

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ctb410GTrbºAutor  ³ Daniel Leme        º Data ³  08/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verificação de Saldos e gravação destes em arquivo de      º±±
±±º          ³ Trabalho                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBA410                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CTB410GTrb(cAlias,dDataILP,dDataFLP,aTpSaldos,oObj,lCusto,lItem,lClvl,aFilters,lMoedaEsp,cMoedaEsp,oSelf)
Local lObj 		:= ValType(oObj) == "O"
Local nRecno	:=	0
Local nTotRegua	:= ((cAlias)->(Reccount()))
Local cConta 	:= SPACE(nTamCta)
Local cCusto 	:= SPACE(nTamCC)
Local cItem  	:= SPACE(nTamItem)
Local cClVl		:= SPACE(nTamClVl)

Local nMoedAtu	:= 1
Local cMoedAtu	:= "01"
Local nTpSldAtu	:= 1
Local cTpSldAtu	:= "1"

Local aSldAtu	:= {}
Local nDebTrb	:= 0 
Local nCrdTrb	:= 0
Local nTrbSlD	:= 0
Local nTrbSlC	:= 0
Local cKeyAtu	:= ""

Local lFiltra	:= ValType(aFilters) == "A"
Local lFilCT	:= .F.
Local lRpo1_1		:= Iif(AdmGetRpo("R1.1") == .T.,.T.,.F.) 
Local lVai		:= .F.
Local lApZero	:= GetNewPar( "MV_CTAPMVZ" , .T. )

DEFAULT dDataILP:= CTOD("01/01/80")-1

If lFiltra
	lFilCT := Len(aFilters) >= 1 .and. Len(aFilters[1]) >= 3 .and. (!Empty(aFilters[1][2]) .or. !Empty(aFilters[1][3]) )
EndIf

dbSelectArea(cAlias)
dbSetOrder(2)
cFilAlias := xFilial(cAlias)

If !lMoedaEsp
	//// FAZ O PROCESSAMENTO PARA TODAS AS MOEDAS
	nMoedaIni := 1
Else
	/// SE FOR MOEDA ESPECÍFICA INICIA PELA MOEDA INDICADA
	nMoedaIni := Val(cMoedaEsp)
EndIf

For nMoedAtu := nMoedaIni to __nQuantas
	cMoedAtu := STRZERO(nMoedAtu,2)

	//// FAZ O PROCESSAMENTO PARA TODOS OS TIPOS DE SALDOS
	For nTpSldAtu := 1 to Len(aTpSaldos)
		// cTpSldAtu := STRZERO(nTpSldAtu,1)
		//
		cTpSldAtu := aTpSaldos[nTpSldAtu]

		If lObj
			oObj:SetRegua2(nTotRegua)			 				
		ElseIf lRpo1_1
			oSelf:SetRegua1(nTotRegua)	
		EndIf
		
		If lFilCT
			MsSeek(cFilAlias+aFilters[1][2],.T.) //Procuro pela primeira conta a ser zerada
		Else
			MsSeek(cFilAlias,.T.) //Procuro pela primeira conta a ser zerada		
		EndIf
		
		While (cAlias)->(!Eof()) .And. (cAlias)->&(cAlias+"_FILIAL") == cFilAlias .and. (If(lFilCT,(cAlias)->&(cAlias+"_CONTA") <= aFilters[1][3],.T.))

			If lObj
				oObj:IncRegua2(OemToAnsi(STR0019+cMoedAtu+STR0020+cTpSldAtu))//#"Passo 1 -> Obtendo Saldos... Moeda "//" Saldo " 
			ElseIf lRpo1_1
				oSelf:IncRegua1(OemToAnsi(STR0019+cMoedAtu+STR0020+cTpSldAtu))//#"Passo 1 -> Obtendo Saldos... Moeda "//" Saldo " 
			EndIf
				
			If cAlias == 'CTI'			
				cChave := CTI->(CTI_CONTA+CTI_CUSTO+CTI_ITEM+CTI_CLVL)
				cConta := CTI->CTI_CONTA
				cCusto := CTI->CTI_CUSTO
				cItem  := CTI->CTI_ITEM
				cClVl  := CTI->CTI_CLVL
			ElseIf cAlias == 'CT4'
				cChave := CT4->(CT4_CONTA+CT4_CUSTO+CT4_ITEM)
				cConta := CT4->CT4_CONTA
				cCusto := CT4->CT4_CUSTO
				cItem  := CT4->CT4_ITEM
			ElseIf cAlias == 'CT3'       
				cChave := CT3->(CT3_CONTA+CT3_CUSTO)
				cConta := CT3->CT3_CONTA
				cCusto := CT3->CT3_CUSTO
			ElseIf cAlias == 'CT7'
				cChave := CT7->CT7_CONTA
				cConta := CT7->CT7_CONTA
			EndIf

			cNxtChav:= IncLast(cChave)		/// DETERMINA A PROXIMA CHAVE DE PESQUISA COM O CODIGO DAS ENTIDADES
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Avalia filtro das entidades para apuracao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If cAlias == 'CTI'
				If lFilCT
					If CTI->CTI_CONTA < aFilters[1][2] .or. CTI->CTI_CONTA > aFilters[1][3]
						dbSelectArea(cAlias)
						(cAlias)->(MsSeek(cFilAlias+cNxtChav,.T.))		
						Loop
					EndIf
				EndIf
				
			ElseIf cAlias == 'CT4'
				If lFilCT
					If CT4->CT4_CONTA < aFilters[1][2] .or. CT4->CT4_CONTA > aFilters[1][3]
						dbSelectArea(cAlias)
						(cAlias)->(MsSeek(cFilAlias+cNxtChav,.T.))		
						Loop
					EndIf
				EndIf

			ElseIf cAlias == 'CT3'
				If lFilCT
					If CT3->CT3_CONTA < aFilters[1][2] .or. CT3->CT3_CONTA > aFilters[1][3]
						dbSelectArea(cAlias)
						(cAlias)->(MsSeek(cFilAlias+cNxtChav,.T.))		
						Loop
					EndIf
				EndIf

			ElseIf cAlias == 'CT7'
				If lFilCT
					If CT7->CT7_CONTA < aFilters[1][2] .or. CT7->CT7_CONTA > aFilters[1][3]
						dbSelectArea(cAlias)
						(cAlias)->(MsSeek(cFilAlias+cNxtChav,.T.))		
						Loop
					EndIf
				EndIf

			EndIf			

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄTâ
			//³Apos filtragem , obtem saldos ate a data.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄTâ
			If cAlias == 'CTI'
				aSldAtu	:= SaldoCTI(cConta,cCusto,cItem,cClVL,dDataFLP,cMoedAtu,cTpSldAtu,'CTBXFUN',.F.)	
			ElseIf cAlias == 'CT4'
				aSldAtu	:= SaldoCT4(cConta,cCusto,cItem,dDataFLP,cMoedAtu,cTpSldAtu,'CTBXFUN',.F.)	
			ElseIf cAlias == 'CT3'
				aSldAtu	:= SaldoCT3(cConta,cCusto,dDataFLP,cMoedAtu,cTpSldAtu,'CTBXFUN',.F.)		
			ElseIf cAlias == 'CT7'
				aSldAtu	:= SaldoCT7(cConta,dDataFLP,cMoedAtu,cTpSldAtu,'CTBXFUN',.F.)		
			EndIf			
		
			nTrbSlD := 0
			nTrbSlC := 0
			dbSelectArea("TRB")
			dbSetOrder(2)

			lVai := aSldAtu[1] <> 0 					/// SE HOUVER SALDO

			If lVai
				If cAlias == "CT4" //.or. (cAlias == "CT3" .and. !lItem)
					If lClvl
						cKeyAtu := cTpSldAtu+cMoedAtu+"CTI"+cConta+cCusto+cItem
						If dbSeek(cKeyAtu,.F.)
							While TRB->(!Eof()) .and. cKeyAtu == TRB->(TPSALDO+MOEDA+IDENT+CONTA+CUSTO+ITEM)
								nTrbSlD += TRB->SALDOD
								nTrbSlC += TRB->SALDOC
								TRB->(dbSkip())
							EndDo					
						EndIf					
					EndIf
				ElseIf cAlias == "CT3" //.or. (cAlias == "CT7" .and. !lCusto)
					If lItem
						cKeyAtu := cTpSldAtu+cMoedAtu+"CT4"+cConta+cCusto
						If dbSeek(cKeyAtu,.F.)
							While TRB->(!Eof()) .and. cKeyAtu == TRB->(TPSALDO+MOEDA+IDENT+CONTA+CUSTO)
								nTrbSlD += TRB->SALDOD
								nTrbSlC += TRB->SALDOC
								TRB->(dbSkip())
							EndDo					
						EndIf
					EndIf

					/// SE NÃO LOCALIZOU CHAVE NO CT4 VERIFICA SE HÁ NO CTI
					If lClvl
						cKeyAtu := cTpSldAtu+cMoedAtu+"CTI"+cConta+cCusto
						If dbSeek(cKeyAtu,.F.)
							While TRB->(!Eof()) .and. cKeyAtu == TRB->(TPSALDO+MOEDA+IDENT+CONTA+CUSTO)
								nTrbSlD += TRB->SALDOD
								nTrbSlC += TRB->SALDOC
								TRB->(dbSkip())
							EndDo					
						EndIf										
					EndIf
				ElseIf cAlias == "CT7"				
					If lCusto
						cKeyAtu := cTpSldAtu+cMoedAtu+"CT3"+cConta
						If dbSeek(cKeyAtu,.F.)
							While TRB->(!Eof()) .and. cKeyAtu == TRB->(TPSALDO+MOEDA+IDENT+CONTA)
								nTrbSlD += TRB->SALDOD
								nTrbSlC += TRB->SALDOC
								TRB->(dbSkip())
							EndDo					
						EndIf
					EndIf
					/// SE NÃO LOCALIZOU CHAVE NO CT3 VERIFICA SE HÁ NO CT4
					If lItem
						cKeyAtu := cTpSldAtu+cMoedAtu+"CT4"+cConta
						If dbSeek(cKeyAtu,.F.)
							While TRB->(!Eof()) .and. cKeyAtu == TRB->(TPSALDO+MOEDA+IDENT+CONTA)
								nTrbSlD += TRB->SALDOD
								nTrbSlC += TRB->SALDOC
								TRB->(dbSkip())
							EndDo					
						EndIf
					EndIf
					
					/// SE NÃO LOCALIZOU CHAVE NO CT4 VERIFICA SE HÁ NO CTI
					If lClvl
						cKeyAtu := cTpSldAtu+cMoedAtu+"CTI"+cConta
						If dbSeek(cKeyAtu,.F.)
							While TRB->(!Eof()) .and. cKeyAtu == TRB->(TPSALDO+MOEDA+IDENT+CONTA)
								nTrbSlD += TRB->SALDOD
								nTrbSlC += TRB->SALDOC
								TRB->(dbSkip())
							EndDo					
						EndIf					
					EndIf
				EndIf

				/// CALCULA OS VALORES A DEBITO E A CREDITO PARA LANCAMENTO
				/// ABATENDO OS VALORES JÁ LANÇADOS COM OUTRAS ENTIDADES
				nDebTrb := ABS(aSldAtu[4]) - nTrbSlD
				nCrdTrb := ABS(aSldAtu[5]) - nTrbSlC

				dbSelectArea("TRB")
				dbSetOrder(1)
				If (nDebTrb <> 0 .or. nCrdTrb <> 0) .and. !dbSeek(cTpSldAtu+cMoedAtu+cConta+cCusto+cItem+cClvl+cAlias,.F.)
					dbSetOrder(2)
					RecLock("TRB",.T.)
					Field->TPSALDO	:= cTpSldAtu
					Field->MOEDA	:= cMoedAtu
					Field->CONTA	:= cConta
					Field->CUSTO	:= cCusto
					Field->ITEM		:= cItem
					Field->CLVL		:= cClVL
					Field->IDENT	:= cAlias
					Field->SALDOD	:= ABS(nDebTrb)
					Field->SALDOC	:= ABS(nCrdTrb)
					TRB->(MsUnlock())
				EndIf
			EndIf
	
			dbSelectArea(cAlias)
			(cAlias)->(MsSeek(cFilAlias+cNxtChav,.T.))		
		EndDo
	Next nTpSldAtu
	If lMoedaEsp		/// SE FOR MOEDA ESPECÍFICA ENCERRA AO FINAL DA 1ª PASSAGEM (FOR NEXT)
		nMoedAtu := __nQuantas
		Exit
	Endif
Next nMoedAtu

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ct410ValItºAutor  ³ Daniel Leme        º Data ³  08/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica preenchimento de Item Contabil                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBA410                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ct410ValIt(cItem,cItemPon,cItemLp,lItemOk)  

Local aSaveArea	:= GetArea()

dbSelectArea("CTD")
dbSetOrder(1)
MsSeek(xFilial("CTD")+cItem)
If Found()
	If Empty(CTD->CTD_ITLP)
		lItemOk 	:= .T.
		cItemPon	:= CTD->CTD_ITPON
		cItemLP		:= cItem
	Else
		lItemOk 	:= .T.
		cItemPon	:= CTD->CTD_ITPON
		cItemLP		:= CTD->CTD_ITLP
	Endif		
Endif

RestArea(aSaveArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ct410ValCCºAutor  ³ Daniel Leme        º Data ³  08/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verificação de Centro de Custo                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBA410                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ct410ValCC(cCusto,cCCPon,cCCLp,lCCOk)  
Local aSaveArea	:= GetArea()

dbSelectArea("CTT")
dbSetOrder(1)
MsSeek(xFilial("CTT")+cCusto)
If Found()
	If Empty(CTT->CTT_CCLP)
		lCCOk		:= .T.
		cCCPon 		:= CTT->CTT_CCPON
		cCCLP		:= cCusto		
	Else
		lCCOk		:= .T.
		cCCPon 		:= CTT->CTT_CCPON
		cCCLP		:= CTT->CTT_CCLP
	Endif
Endif

RestArea(aSaveArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ct410ValCVºAutor  ³ Daniel Leme        º Data ³  08/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verificação de Cl.Vlr                                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBA410                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ct410ValCV(cClVl,cClVlPon,cClVlLP,lClVlOk)  
Local aSaveArea	:= GetArea()

dbSelectArea("CTH")
dbsetOrder(1)
MsSeek(xFilial("CTH")+cClVl)

If Found()
	If Empty(CTH->CTH_CLVLLP)
		lClVlOk 	:= .T.
		cClVlPon	:= CTH->CTH_CLPON
		cClVlLP		:= cClVl
	Else
		lClVlOk 	:= .T.
		cClVlPon	:= CTH->CTH_CLPON
		cClVlLP		:= CTH->CTH_CLVLLP
	Endif
Endif

RestArea(aSaveArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ct410ValCtºAutor  ³ Daniel Leme        º Data ³  08/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verificação de Conta Contábil                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBA410                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ct410ValCt(cConta,cCtaPon,cDigPon,lCtaOk,aCriter,aCritPon,aCritLP)  

Local aSaveArea	:= GetArea()
Local nMoedas	:= __nQuantas
Local nCont

dbSelectArea("CT1")
dbsetOrder(1)
MsSeek(xFilial("CT1")+cConta)
If Found()
	For nCont := 1 to (nMoedas-1)        
		AADD(aCriter,&("CT1->CT1_CVD"+StrZero(nCont+1,2)))
	Next	
EndIf		

RestArea(aSaveArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ct410FlgLPºAutor  ³ Daniel Leme        º Data ³  08/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Marca Flag's nas tabelas de saldos                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBA410                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ct410FlgLP(cConta,cCusto,cItem,cCLVL, dDataILP, cTpSald, dDataFLP, cMoeda)
Local cKeyFlag 	:= AllTrim(cFilAnt+cMoeda+cTpSald+cConta+cCusto+cItem+cClVL)
Local nLenKey	:= Len(AllTrim(cKeyFlag))

If AsCan(__aJaFlag,{|x| Substr(x,1,nLenKey) == cKeyFlag }) <= 0
	If !Empty(cCLVL)
		Ct190FlgLP(cFilAnt, "CTI", cConta,cCusto,cItem,cCLVL, dDataILP, cTpSald, dDataFLP, cMoeda,,"S")
	EndIf
	If !Empty(cITEM)
		Ct190FlgLP(cFilAnt, "CT4", cConta,cCusto,cItem,"", dDataILP, cTpSald, dDataFLP, cMoeda,,"S")
	EndIf
	If !Empty(cCUSTO)
		Ct190FlgLP(cFilAnt, "CT3", cConta,cCusto,"","", dDataILP, cTpSald, dDataFLP, cMoeda,,"S")
	EndIf
	If !Empty(cConta)
		Ct190FlgLP(cFilAnt, "CT7", cConta,"","","", dDataILP, cTpSald, dDataFLP, cMoeda,,"S")
	EndIf

	/// MARCA FLAG NAS TABELAS DE SALDOS COMPOSTOS
	If !Empty(cCLVL)
		Ct190FlgLP(cFilAnt, "CTU", "","","",cCLVL, dDataILP, cTpSald, dDataFLP, cMoeda,,"S")
	EndIf
	If !Empty(cITEM)
		Ct190FlgLP(cFilAnt, "CTU", "","",cITEM,"", dDataILP, cTpSald, dDataFLP, cMoeda,,"S")
	EndIf
	If !Empty(cCUSTO)
		Ct190FlgLP(cFilAnt, "CTU", "",cCUSTO,"","", dDataILP, cTpSald, dDataFLP, cMoeda,,"S")
	EndIf
	If !Empty(cItem) .and. !Empty(cCUSTO)
		Ct190FlgLP(cFilAnt, "CTV", "",cCUSTO,cITEM,"", dDataILP, cTpSald, dDataFLP, cMoeda,,"S")
    EndIf
  	If !Empty(cCLVL) .and. !Empty(cCUSTO)
		Ct190FlgLP(cFilAnt, "CTW", "",cCUSTO,"",cCLVL, dDataILP, cTpSald, dDataFLP, cMoeda,,"S")
    EndIf
   	If !Empty(cCLVL) .and. !Empty(cITEM)
		Ct190FlgLP(cFilAnt, "CTW", "","",cITEM,cCLVL, dDataILP, cTpSald, dDataFLP, cMoeda,,"S")
    EndIf
   	If !Empty(cCLVL) .and. !Empty(cITEM) .and. !Empty(cCUSTO)
		Ct190FlgLP(cFilAnt, "CTY", "",cCUSTO,cITEM,cCLVL, dDataILP, cTpSald, dDataFLP, cMoeda,,"S")
    EndIf
    
	AAdd(__aJaFlag,cKeyFlag)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ct410Est  ºAutor  ³ Daniel Leme        º Data ³  08/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina principal de estorno de lançamentos de encerramento º±±
±±º          ³ e abertura de exercícios                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBA410                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CT410Est(oObj,oSelf)
Local dDataLP		:= CtoD('')
Local lMoedaEsp		:= Iif(mv_par07==2,.T.,.F.)		//Moedas
Local cMoeda		:= StrZero(Val(mv_par08),2)		//De!fine qual a moeda especifica
Local cTpSald		:= mv_par09						//Tipo de Saldo.
Local aCtbMoeda 	:= {}
Local nInicio		:= 0
Local nFinal		:= 0
Local dDataFim
Local aCalend		:= {}
Local dDataIni		
Local cFilDe		:= 	""
Local cFilAte		:=	""
Local lAtuSaldos	:= .F.
Local lReproc		:= If(mv_par14==1,.T.,.F.)
Local dDTIFlg		:= CTOD("  /  /  ")				//DATA PARA INICIO DA REMARCAÇAO DE FLAGS (APURACAO ANTERIOR +1)
Local lApLanctos	:= .F.							//.T. INDICA QUE APAGOU LANCAMENTOS
Local lRpo1_1		:= Iif(AdmGetRpo("R1.1") == .T.,.T.,.F.) 
Local lPergOk		:= .T.
Local nI

If mv_par15 == 1 .And. Empty(xFilial("CT2")) 
	If lRpo1_1
		oSelf:SaveLog( STR0064+": "+STR0071)   //"TRATAMENTO MULTI FILIAL DESABILITADO: CT2 COMPARTILHADO"
	Else
		ProcLogAtu(STR0064,STR0071) 
	EndIf
EndIf

If lMoedaEsp					// Moeda especifica
	cMoeda	:= mv_par08
	aCtbMoeda := CtbMoeda(cMoeda)
	If Empty(aCtbMoeda[1])
		Help("",1,"NOMOEDA",,OemtoAnsi(STR0055),1,0)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o log de processamento com o erro  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRpo1_1
			oSelf:SaveLog(Ap5GetHelp("NOMOEDA"))
		Else
			ProcLogAtu("ERRO","NOMOEDA",Ap5GetHelp("NOMOEDA"))
		EndIf

		Return
	EndIf                  
	nInicio := val(cMoeda)
	nFinal	:= val(cMoeda)
Else
	nInicio	:= 1
	nFinal	:= __nQuantas
EndIf


//Se for moeda especifica, verificar se a moeda esta preenchida
If lMoedaEsp
	If Empty(cMoeda)
		Help(" ",1,"NOCTMOEDA",OemtoAnsi(STR0062),1,0)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o log de processamento com o erro  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRpo1_1
			oSelf:SaveLog(Ap5GetHelp("NOCTMOEDA"))
		Else
			ProcLogAtu("ERRO","NOCTMOEDA",Ap5GetHelp("NOCTMOEDA"))
		EndIf

		lPergOk := .F.
	Endif
EndIf	
	     
//Tipo de saldo nao preenchido
If Empty(cTpSald)
	Help(" ",1,"NO210TPSLD",,OemtoAnsi(STR0063),1,0)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o log de processamento com o erro  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRpo1_1
		oSelf:SaveLog(Ap5GetHelp("NO210TPSLD"))
	Else
		ProcLogAtu("ERRO","NO210TPSLD",Ap5GetHelp("NO210TPSLD"))
	EndIf

	lPergOk := .F.
Endif	                                                                                   

If lPergOk 
	For nI := 1 To 2
		dDataLP := Iif( nI == 1, mv_par01, mv_par02)
		 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ ANTES DE INICIAR O PROCESSAMENTO, VERIFICO OS PARAMETROS.	 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//Data de Apuracao nao preenchida.
		If Empty(dDataLP)                              
			Help(" ",1,"NOCTBDTLP",OemtoAnsi(STR0056),1,0)
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza o log de processamento com o erro  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRpo1_1
				oSelf:SaveLog(Ap5GetHelp("NOCTBDTLP"))
			Else
				ProcLogAtu("ERRO","NOCTBDTLP",Ap5GetHelp("NOCTBDTLP"))
			EndIf
		
			Return(.F.)                               	
		Endif                            
			
		
		If lPergOk
			//Verificar se a data solicitada eh o ultimo zeramento.
			lPergOk	:= Ct215VldDt(dDataLp,cTpSald,lMoedaEsp,cMoeda,nInicio,nFinal)	
		EndIf
		
		If !lPergOk 
			Exit
		EndIf
	
	Next nI
EndIf

If !lPergOk 
	Return
EndIf

For nI := 1 To 2

	dDataLP := Iif( nI == 1, mv_par01, mv_par02)
	dDTIFlg := Ct215LPAnt(dDataLp,cTpSald,lMoedaEsp,cMoeda)
	
	If !lReproc	
		//"Ao final dos Estornos, antes de executar nova apuração, processos ou consultas,"
		//"executar reprocessamento de saldos !"
		//"Continuar mesmo assim ?"
		//"ATENÇÃO ! Estorno configurado para não atualizar saldos."
		If !MsgYesNo(STR0049+CRLF+STR0050+CRLF+STR0051,STR0052)
			Return
		EndIf
	EndIf
	
	//Zerar os valores dos lancamentos de apuracao de lucros/perdas que deverao ser estornados.
	If Ct410Atual(dDataLP,lMoedaEsp,cMoeda,cTpSald,nInicio,nFinal,oObj,dDTIFlg,oSelf)
		lAtuSaldos := .T.
		If !lReproc
			lAtuSaldos := .F.
		EndIf
		lApLanctos := .T.
	Else
		If !lReproc
			lAtuSaldos := .F.
		Else
			If !IsBlind()
				If MsgNoYes(STR0053+CRLF+"Filial "+cFilAnt)//"Não foram localizados lançamentos de apuração no período, forçar reprocessamento de saldos ?"
					lAtuSaldos := .T.
				Else
					lAtuSaldos := .F.	
				EndIf
			Else
				lAtuSaldos := .T.
			EndIf
		EndIf
	EndIf
	
	If lAtuSaldos
	 
	 	//Voltar o indice 1 do CT2
		dbSelectArea("CT2")
		dbSetOrder(1)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ ATUALIZACAO DOS SALDOS							 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		//Verifico qual a data final a ser passada para o Reprocessamento.
		Ct215MaxDt(dDataLP,@dDataFim)
		If lApLanctos					/// SE APAGOU LANCAMENTOS								
			dDataIni := dDataLP			/// REPROCESSA APENAS DATA DE APURACAO (FLAGS DE SALDO FORAM REM. JUNTO COM CT2/CTZ)
		Else							/// SE NAO APAGOU LANCAMENTOS
			If Empty(dDTIFlg)			/// SE NÃO HOUVER APURACAO ANTERIOR
				dbSelectArea("CT2")
				dbSetOrder(1)
				dbSeek(xFilial("CT2"),.T.)
				dDataIni := CTOD("01/01/"+ALLTRIM(STR(YEAR(dDatabase))))	/// REPROCESSA DESDE O 1º DIA DO ANO (AVALIAR 1ª DATA DO CALENDARIO CORRENTE)
			Else
				dDataIni := dDTIFlg			/// REPROCESSA DESDE A APURACAO ANTERIOR P/ REM. TAMBEM OS FLAGS DE SALDO
			EndIf
		Endif
		
		If !Empty(dDataFim) .And. dDataLP > dDataFim
			dDataFim	:= dDataLP
		EndIf
		
		If Empty(xFilial("CT2"))
			cFilDe	:= "  "
			cFilAte	:= "  "
		Else
			cFilDe	:= cFilAnt
			cFilAte	:= cFilAnt
		EndIf
			
		If !Empty(dDataIni) .And. !Empty(dDataFim)
			// Chamada do CTBA190 para reprocessar os saldos do período (dt.apuracao ou periodo)
			CTBA190(.T.,dDataIni,dDataFim,cFilDe,cFilAnt,cTpSald,lMoedaEsp,cMoeda)
		EndIf
	EndIf

Next nI

aCalend := CtbCalend(,.T.)

If Len(aCalend) > 0 
	A410Calend( oObj, oSelf, aCalend,.T.)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ct410AtualºAutor  ³ Daniel Leme        º Data ³  08/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Zera/Exclui os lanctos contabeis de encerramento e aberturaº±±
±±º          ³ de exercícios                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBA410                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ct410Atual(dDataLP,lMoedaEsp,cMoeda,cTpSald,nInicio,nFinal,oObj,dDTIFlg,oSelf)
Local aSaveArea	:= GetArea()		
Local nTotRegua	:= (CTI->(Reccount())+CT4->(Reccount())+CT3->(Reccount())+CT7->(RecCount()))
Local cTamMoed	:= ""
Local cFilCT2	:= ""
Local lTemLcto	:= .F.
Local lRpo1_1	:= Iif(AdmGetRpo("R1.1") == .T.,.T.,.F.) 
Local lObj 		:= ValType(oObj) == "O"
Local cLoteAtu 	:= ""

DEFAULT dDTIFlg := dDataLP

///////////////////////////////////
//// APAGA REGISTROS DE LANÇAMENTO NO CT2
///////////////////////////////////
dbSelectArea("CT2")     
cTamMoed := CriaVar("CT2_MOEDAS")
dbSetOrder(1)
cFilCT2	:= xFilial("CT2")
If MsSeek(cFilCT2+DTOS(dDataLP),.F.)
	If lObj
		oObj:SetRegua2(nTotRegua)			 				
	ElseIf lRpo1_1
		oSelf:SetRegua1(nTotRegua)	
	EndIf
	lFoundLP := .F.
	cLoteAtu := CT2->CT2_LOTE
	While CT2->(!Eof()) .And. !lFoundLP .And. CT2->CT2_FILIAL == cFilCT2 .And. CT2->CT2_DATA == dDataLP
	
		If Empty(CT2->CT2_DTLP) .Or. CT2->CT2_TPSALD <> cTpSald
			dbskip() 
			Loop
		EndIf	
		
		If CT2->CT2_DTLP == dDataLP				
			While CT2->(!Eof()) .And. CT2->CT2_FILIAL == cFilCT2 .And. ;
					CT2->CT2_DTLP == dDataLP .And. CT2->CT2_TPSALD == cTpSald
			
				If AllTrim(CT2->CT2_ROTINA) != "CTBA410"
					dbskip() 
					Loop
				EndIf
				
				lTemLcto := .T.
				If lObj
					oObj:IncRegua1(OemToAnsi(STR0005))//Selecionando Registros... 		 		
				ElseIf lRpo1_1
					oSelf:IncRegua1(OemToAnsi(STR0005))//Selecionando Registros... 		 		
				EndIf
				

				If lMoedaEsp 					/// SE FOR MOEDA ESPECIFICA

					If CT2->CT2_MOEDLC <> cMoeda	/// SE NÃO FOR A MOEDA SOLICITADA
						CT2->(dbSkip())				/// MANTEM O REGISTRO NO CT2
						Loop
					EndIf
								
					dbSelectArea("CT2")
					nRecCT2 := (CT2->(Recno()))
					dbSetOrder(1)
					If cMoeda == '01' 
						cCt2Atual := CT2->(CT2_FILIAL+DTOS(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC+CT2_LINHA+CT2_TPSALD)
						dbSeek(cCt2Atual+CT2->(CT2_EMPORI+CT2_FILORI)+"02",.T.)
						If cCt2Atual == CT2->(CT2_FILIAL+DTOS(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC+CT2_LINHA+CT2_TPSALD) .and. CT2->CT2_MOEDLC <> "01"

							/// LIMPA OS FLAGS DE APURACAO NAS TABELAS DE SALDO
							CT215FlgLp(CT2->CT2_DEBITO,CT2->CT2_CCD,CT2->CT2_ITEMD,CT2->CT2_CLVLDB, CT2->CT2_MOEDLC, CT2->CT2_TPSALD, dDTIFlg, CT2->CT2_DATA)
							CT215FlgLp(CT2->CT2_CREDIT,CT2->CT2_CCC,CT2->CT2_ITEMC,CT2->CT2_CLVLCR, CT2->CT2_MOEDLC, CT2->CT2_TPSALD, dDTIFlg, CT2->CT2_DATA)

							//Se existir valor de conversao, apenas zera o registro do CT2
							CT2->(MsGoto(nRecCT2))														
							Reclock("CT2",.F.,.T.)					
							CT2->CT2_VALOR := 0
							CT2->CT2_CRCONV := "5"
							MsUnlock()
						Else
							// Se não existe valor de conversão, apaga registro no CT2.
							CT2->(MsGoto(nRecCT2))                                     
							
							/// LIMPA OS FLAGS DE APURACAO NAS TABELAS DE SALDO
							CT215FlgLp(CT2->CT2_DEBITO,CT2->CT2_CCD,CT2->CT2_ITEMD,CT2->CT2_CLVLDB, CT2->CT2_MOEDLC, CT2->CT2_TPSALD, dDTIFlg, CT2->CT2_DATA)
							CT215FlgLp(CT2->CT2_CREDIT,CT2->CT2_CCC,CT2->CT2_ITEMC,CT2->CT2_CLVLCR, CT2->CT2_MOEDLC, CT2->CT2_TPSALD, dDTIFlg, CT2->CT2_DATA)

							Reclock("CT2",.F.,.T.)					
							dbDelete()				
							MsUnlock()                  
					
						EndIf
					
					Else
						//Se for valor de conversão

						/// LIMPA OS FLAGS DE APURACAO NAS TABELAS DE SALDO
						CT215FlgLp(CT2->CT2_DEBITO,CT2->CT2_CCD,CT2->CT2_ITEMD,CT2->CT2_CLVLDB, CT2->CT2_MOEDLC, CT2->CT2_TPSALD, dDTIFlg, CT2->CT2_DATA)
						CT215FlgLp(CT2->CT2_CREDIT,CT2->CT2_CCC,CT2->CT2_ITEMC,CT2->CT2_CLVLCR, CT2->CT2_MOEDLC, CT2->CT2_TPSALD, dDTIFlg, CT2->CT2_DATA)

						Reclock("CT2",.F.,.T.)					
						dbDelete()				
						MsUnlock()                  
					EndIf
				Else	                                                    				
					//Apaga registro de lançamento (vai apagar para todas as moedas)

					/// LIMPA OS FLAGS DE APURACAO NAS TABELAS DE SALDO
					CT215FlgLp(CT2->CT2_DEBITO,CT2->CT2_CCD,CT2->CT2_ITEMD,CT2->CT2_CLVLDB, CT2->CT2_MOEDLC, CT2->CT2_TPSALD, dDTIFlg, CT2->CT2_DATA)
					CT215FlgLp(CT2->CT2_CREDIT,CT2->CT2_CCC,CT2->CT2_ITEMC,CT2->CT2_CLVLCR, CT2->CT2_MOEDLC, CT2->CT2_TPSALD, dDTIFlg, CT2->CT2_DATA)

					Reclock("CT2",.F.,.T.)					
					dbDelete()				
					MsUnlock()
				EndIf
			 	
			 	CT2->(dbSkip())
			EndDo		
		Else
			MsSeek(cFilCT2+DTOS(dDataLP)+Soma1(cLoteAtu),.T.)
		EndIf
		cLoteAtu := CT2->CT2_LOTE
	EndDo	
EndIf

RestArea(aSaveArea)	
Return lTemLcto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX1 ºAutor  ³ Daniel Leme        º Data ³  08/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ajuste de Perguntas e Help's de perguntas para a rotina    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBA410                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1(cPerg)
Local aHelpP,aHelpE,aHelpS

//PutSx1(cGrupo,cOrdem,cPergunt,cPerSpa,cPerEng,cVar,cTipo,nTamanho,nDecimal,nPresel,cGSC,cValid,cF3,cGrpSxg,cPyme,;
//                            cVar01,cDef01,cDefSpa1,cDefEng1,cCnt01,cDef02,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3,cDef04,cDefSpa4,cDefEng4,;
//                           cDef05,cDefSpa5,cDefEng5,aHelpPor,aHelpEng,aHelpSpa,cHelp)

aHelpP := {"Informe a data para lançamento de       ","Encerramento de Exercício.              "}
aHelpS := {"Informe la fecha para asiento del Fin   ","del Ejercicio.                          "}
aHelpE := {"Enter the date for the Period End entry "}
PutSx1(cPerg,"01","Data de Encerramento ?      ", "Fecha de finalizacion       ", "End Date ?                  ", "MV_CH1" ,"D",8,0,0,"G","","","","",;
		"mv_par01","","","","","","","","","","","","","",;
		"","","",aHelpP,aHelpE,aHelpS,"."+cPerg+"01.")
PutSX1Help("P.CTB41001.",aHelpP,aHelpE,aHelpS)

aHelpP := {"Informe a data para lançamento de       ","Abertura de Exercício.                  "}
aHelpS := {"Informe la fecha para el asiento de la  ","Apertura del Ejercicio.                 "}
aHelpE := {"Enter the date for Period Opening entry "}
PutSx1(cPerg,"02","Data de Abertura ?          ", "Fecha de apertura           ", "Start Date                  ", "MV_CH2" ,"D",8,0,0,"G","","","","",;
		"mv_par02","","","","","","","","","","","","","",;
		"","","",aHelpP,aHelpE,aHelpS,"."+cPerg+"02.")
PutSX1Help("P.CTB41002.",aHelpP,aHelpE,aHelpS)

aHelpP := {"Informe o número do lote para os lançame","ntos que serão gerados para encerramento"," e abertura de exercício."}
aHelpS := {"Informe el numero del lote para los asie","ntos que se generaran para fin y apertur","a de ejercicio."}
aHelpE := {"Entre the lot number for entries to be g","enerated for period opening and closing."}
PutSx1(cPerg,"03","Num. Lote ?                 ", "Num. lote                   ", "Lot Number                  ", "MV_CH3" ,"C",6,0,0,"G","","","","",;
		"mv_par03","","","","","","","","","","","","","",;
		"","","",aHelpP,aHelpE,aHelpS,"."+cPerg+"03.")
PutSX1Help("P.CTB41003.",aHelpP,aHelpE,aHelpS)

aHelpP := {"Digite o numero do Sub-lote. Utilize <F3","> para selecionar."}
aHelpS := {"Digite el numero del sublote.Utilice <F3","> para seleccionar."}
aHelpE := {"Enter the Sublot number.Use <F3> to sele","ct."}
PutSx1(cPerg,"04","Num. Sub-Lote ?             ", "Num. sublote                ", "Sublot number               ", "MV_CH4" ,"C",3,0,0,"G","","","","",;
		"mv_par04","","","","","","","","","","","","","",;
		"","","",aHelpP,aHelpE,aHelpS,"."+cPerg+"04.")
PutSX1Help("P.CTB41004.",aHelpP,aHelpE,aHelpS)

aHelpP := {"Informe o número do documento a ser grav","ado para os lançamentos contábeis gerado","s para encerramento e abertura de exercí","cios."}
aHelpS := {"Informe el numero del documento por grab","arse para los asientos contables generad","os para finalizacion y apertura de ejerc","icios."}
aHelpE := {"Enter the document number to be recorded"," for accounting entries generated for pe","riod opening and closing."}
PutSx1(cPerg,"05","Num. Documento ?            ", "Num. documento              ", "Document no.                ", "MV_CH5" ,"C",6,0,0,"G","","","","",;
		"mv_par05","","","","","","","","","","","","","",;
		"","","",aHelpP,aHelpE,aHelpS,"."+cPerg+"05.")
PutSX1Help("P.CTB41005.",aHelpP,aHelpE,aHelpS)

aHelpP := {"Informe o código do histórico padrão que"," será utilizado para gerar os lançamento","s contábeis de encerramento e abertura d","e exercícios."}
aHelpS := {"Informe el codigo del historial estandar "," que se utilizara para generar los asien","tos contables de finalizacion y apertura"," de ejercicios."}
aHelpE := {"Enter the standard history code used to ","generate the accounting entries for peri","od opening and closing."}
PutSx1(cPerg,"06","Cod.Historico Pad. ?        ", "Cod.historial estandar      ", "Std History Code            ", "MV_CH6" ,"C",3,0,0,"G","","CT8","","",;
		"mv_par06","","","","","","","","","","","","","",;
		"","","",aHelpP,aHelpE,aHelpS,"."+cPerg+"06.")
PutSX1Help("P.CTB41006.",aHelpP,aHelpE,aHelpS)
		
aHelpP := {"Indique se o enceramento e abertura de e","xercício serão gerados para uma moeda es","pecifica ou para todas as moedas."}
aHelpS := {"Indique si la finalizacion y la apertura"," de ejercicio se generaran para una mone","da especifica o para todas las monedas."}
aHelpE := {"Define if the period opening and closing"," are generated for a single currency or ","all currencies."}
PutSx1(cPerg,"07","Moedas ?                    ", "Monedas                     ", "Currencies                  ", "MV_CH7" ,"N",1,0,0,"C","","","","",;
		"mv_par07","Todas          ","Todas          ","All            ","","Especifica     ","Especifica     ","Specific       ","","","","","","",;
		"","","",aHelpP,aHelpE,aHelpS,"."+cPerg+"07.")
PutSX1Help("P.CTB41007.",aHelpP,aHelpE,aHelpS)

aHelpP := {"Informe em qual moeda será Apurado o enc","erramento e a abertura de Exercício. Uti","lize <F3> para escolher."}
aHelpS := {"Informe el que moneda se calculara la fi","nalizacion y la apertura del ejercicio. ","Utilice <F3> para eligir."}
aHelpE := {"Entre the currency used to Calculate the"," Period opening and closing. Use <F3> to"," choose."}
PutSx1(cPerg,"08","Moeda Base ?                ", "Moneda base                 ", "Base currency               ", "MV_CH8" ,"C",2,0,0,"G","","CTO","","",;
		"mv_par08","","","","","","","","","","","","","",;
		"","","",aHelpP,aHelpE,aHelpS,"."+cPerg+"08.")
PutSX1Help("P.CTB41008.",aHelpP,aHelpE,aHelpS)

aHelpP := {"Informe o tipo de saldo que deseja efetu","ar o encerramento e a abertura de exercí","cio. Utilize <F3> para escolher"}
aHelpS := {"Informe el tipo de saldo que desea efect","uar la finalizacion y la apertura de eje","rcicio. Utilice <F3> para eligir."}
aHelpE := {"Enter the type of balance used to open a","nd close the period. Use <F3> to choose."}
PutSx1(cPerg,"09","Tipo de Saldo ?             ", "Tipo de saldo               ", "Balance Tp                  ", "MV_CH9" ,"C",1,0,0,"G","","SLD","","",;
		"mv_par09","","","","","","","","","","","","","",;
		"","","",aHelpP,aHelpE,aHelpS,"."+cPerg+"09.")
PutSX1Help("P.CTB41009.",aHelpP,aHelpE,aHelpS)

aHelpP := {"Informe a Conta Inicial a partir da qual"," será efetuada o encerramento e abertura"," de exercício. Utilize <F3> para escolhe","r."}
aHelpS := {"Informe la Cuenta Inicial a partir de la"," que se efectuara la finalizacion y la a","pertura de ejercicio. Utilice <F3> para ","eligir."}
aHelpE := {"Enter the Start Account to open and clos","e the period. Use <F3> to choose."}
PutSx1(cPerg,"10","Da Conta ?                  ", "De cuenta                   ", "From Account                ", "MV_CHA" ,"C",20,0,0,"G","","CT1","003","",;
		"mv_par10","","","","","","","","","","","","","",;
		"","","",aHelpP,aHelpE,aHelpS,"."+cPerg+"10.")
PutSX1Help("P.CTB41010.",aHelpP,aHelpE,aHelpS)

aHelpP := {"Informe a Conta final até a qual será ef","etuada o encerramento e abertura de exer","cício. Utilize <F3> para escolher."}
aHelpS := {"Informe la Cuenta final hasta la que se ","efectuara la finalizacion y la apertura ","del ejercicio. Utilice <F3> para eligir."}
aHelpE := {"Enter the End Account to open and close ","the period. Use <F3> to choose."}
PutSx1(cPerg,"11","Ate a Conta ?               ", "A cuenta                    ", "To Account                  ", "MV_CHB" ,"C",20,0,0,"G","","CT1","003","",;
		"mv_par11","","","","","","","","","","","","","",;
		"","","",aHelpP,aHelpE,aHelpS,"."+cPerg+"11.")
PutSX1Help("P.CTB41011.",aHelpP,aHelpE,aHelpS)

aHelpP := {"Informe se deseja que sejam encerrados c","alendários contábeis após o processament","o. Caso positivo, será apresentada tela ","para seleção dos calendários em aberto p","ara a seleção."}
aHelpS := {"Informe si desea que se finalicen los ca","lendarios contables despues del procesam","iento. En caso positivo, se mostrara una"," pantalla para que se seleccionen los ca","lendarios pendientes para la seleccion."}
aHelpE := {"Enter whether to end the accounting cale","ndas after the processing. If so, a scre","en is displayed to select the open calen","dars."}
PutSx1(cPerg,"12","Encerra Calendario ?        ", "Finaliza calendario         ", "Finish Calendar             ", "MV_CHC" ,"N",01,0,0,"C","","","","",;
		"mv_par12","Sim            ","Si             ","Yes            ","","Não            ","No             ","No             ","","","","","","",;
		"","","",aHelpP,aHelpE,aHelpS,"."+cPerg+"12.")
PutSX1Help("P.CTB41012.",aHelpP,aHelpE,aHelpS)

aHelpP := {"Informe a opção de processamento: Geraçã","o de Lançamentos ou Estorno destes."}
aHelpS := {"Informe la opcion de procesamiento: Gene","racion del Asientos o Reversion de Asien","tos."}
aHelpE := {"Entre the processing option: Generation ","or reversal of entries."}
PutSx1(cPerg,"13","Processo ?                  ", "Proceso                     ", "Process                     ", "MV_CHD" ,"N",01,0,0,"C","","","","",;
		"mv_par13","Gerar Lanctos  ","Generar asiento","Generat entries","","Estornar Lancts","Revertir asient","Revers. entries","","","","","","",;
		"","","",aHelpP,aHelpE,aHelpS,"."+cPerg+"13.")
PutSX1Help("P.CTB41013.",aHelpP,aHelpE,aHelpS)

aHelpP := {"Informe se ao final do processamento, a ","rotina deve efetuar o reprocessamento de"," saldos (CTBA190)."}
aHelpS := {"Informe si la rutina debe efectuar el re","procesamiento de saldos (CTBA190) en el ","final del procesamiento."}
aHelpE := {"Enter whether the routine must reprocess"," the balance (CTBS 190) at the end of th","e process."}
PutSx1(cPerg,"14","Reproces. Saldos ?          ", "Reproces. saldos            ", "Balance Rep.                ", "MV_CHE" ,"N",01,0,0,"C","","","","",;
		"mv_par14","Sim            ","Si             ","Yes            ","","Não            ","No             ","No             ","","","","","","",;
		"","","",aHelpP,aHelpE,aHelpS,"."+cPerg+"14.")
PutSX1Help("P.CTB41014.",aHelpP,aHelpE,aHelpS)

aHelpP := {"Informe se deseja que o processamento se","ja efetuado para múltiplas filiais. Caso"," positivo, serão apresentadas as filiais"," para seleção."}
aHelpS := {"Informe si desea que se efectue el proce","samiento para multiples sucursales. En c","aso positivo, se mostraran las sucursale","s para seleccion."}
aHelpE := {"Enter whether to process multiple branch","es. If so, the branches are displayed fo","r selection."}
PutSx1(cPerg,"15","Seleciona Filiais ?         ", "Selecciona sucursales       ", "Select Branches             ", "MV_CHF" ,"N",01,0,0,"C","","","","",;
		"mv_par15","Sim            ","Si             ","Yes            ","","Não            ","No             ","No             ","","","","","","",;
		"","","",aHelpP,aHelpE,aHelpS,"."+cPerg+"15.")
PutSX1Help("P.CTB41015.",aHelpP,aHelpE,aHelpS)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbCalend ºAutor  ³ Daniel Leme        º Data ³  08/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Seleção de Calendários em Aberto em multi-filiais          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Módulo Contábil                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CtbCalend( aFilSel,lEstorno )
Local aReturn		:= {} 
Local nInc			:= 0
Local nI			:= 0
Local nTo 			:= 0
Local cAuxVar		:= ""
Local cProcFil		:= ""

Private nTam		:= 0
Private aCat		:= {}
Private MvPar		:= ""
Private cTitulo		:= ""
Private MvParDef	:= ""

Default aFilSel := {cFilAnt}
DEFAULT lEstorno:= .F.

//-- Tratamento para carregar variaveis da lista de opcoes
CTG->( DbSetOrder( 1 ) ) //-- CTG_FILIAL+CTG_CALEND+CTG_EXERC+CTG_PERIOD
nTam	:= Len(&("CTG->("+CTG->(IndexKey())+")"))
cTitulo := STR0090 

//-- Se todos os niveis forem compartilhados, 
nTo := Iif( Empty(xFilial("CTG")), Min(1,Len(aFilSel)), Len(aFilSel))
For nI := 1 To nTo
	CTG->( DbSeek( xFilial( "CTG", aFilSel[nI] ) ))
	If cProcFil != xFilial( "CTG", aFilSel[nI] )
		Do While CTG->( !Eof() ) .And. CTG->CTG_FILIAL == xFilial( "CTG", aFilSel[nI] )
			
			If !lEstorno .AND. CTG->CTG_STATUS == "1"
						
				If cAuxVar != xFilial( "CTG")+CTG->CTG_CALEND + CTG->CTG_EXERC
		   			MvParDef += &("CTG->("+CTG->(IndexKey())+")")
			
					CTG->(aAdd( aCat, 	AllTrim(RetTitle("CTG_FILIAL")) + " " + CTG_FILIAL  + " -  " +;
							   			AllTrim(RetTitle("CTG_CALEND"))	+ " " + CTG_CALEND  + " - " +;
										AllTrim(RetTitle("CTG_EXERC"))	+ " " + CTG_EXERC))
										
					cAuxVar := xFilial( "CTG")+CTG->CTG_CALEND + CTG->CTG_EXERC
					
				EndIf
	        ElseIf lEstorno .AND. CTG->CTG_STATUS == "2"
	        	
	        	If cAuxVar != xFilial( "CTG")+CTG->CTG_CALEND + CTG->CTG_EXERC
		   			MvParDef += &("CTG->("+CTG->(IndexKey())+")")
			
					CTG->(aAdd( aCat, 	AllTrim(RetTitle("CTG_FILIAL")) + " " + CTG_FILIAL  + " -  " +;
							   			AllTrim(RetTitle("CTG_CALEND"))	+ " " + CTG_CALEND  + " - " +;
										AllTrim(RetTitle("CTG_EXERC"))	+ " " + CTG_EXERC))
										
					cAuxVar := xFilial( "CTG")+CTG->CTG_CALEND + CTG->CTG_EXERC
				EndIf 
			EndIf				
			CTG->( DbSkip() )
			
		EndDo
		cProcFil := xFilial( "CTG", aFilSel[nI] )
	EndIf
Next nI

//-- Executa funcao que monta tela de opcoes
If Len(aCat) > 0
	If AdmOpcoes( @MvPar, cTitulo, aCat, MvParDef,,,.F.,   nTam, Len( aCat ),.T.)
		For nInc := 1 To Len( MvPar ) Step nTam
			aAdd( aReturn, SubStr( MvPar, nInc, nTam) )
		Next	
	EndIf
EndIf
	
Return aReturn
