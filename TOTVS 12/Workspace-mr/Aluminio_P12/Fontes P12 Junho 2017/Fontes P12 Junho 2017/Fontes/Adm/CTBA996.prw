#Include "CTBA996.CH"
#Include "PROTHEUS.CH"


// 17/08/2009 -- Filial com mais de 2 caracteres

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBA996   ºAutor  ³Marcos S. Lobo      º Data ³  05/30/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina de Restauração da Limpeza - SIGACTB            	  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION CTBA996()

Local aSays 		:= {}
Local aButtons		:= {}
LOCAL nOpca    		:= 0
Local cMens			:= ""
Local oProcess

Local aStruCT2		:= {}
Local aStruCV6		:= {}

Private cCadastro 	:= OemToAnsi(STR0001)  //"Limpeza Anual de Base de Dados - SIGACTB - Restauração"
PRIVATE cString   	:= "CT2"
PRIVATE cDesc1    	:= OemToAnsi(STR0002)  //"Esta rotina faz a restauração dos lançamentos contabeis e "
PRIVATE cDesc2    	:= OemToAnsi(STR0003)  //"saldos restaurando os dados da última limpeza efetuada."
PRIVATE cDesc3    	:= OemToAnsi(STR0004)  //"RECOMENDADO ACESSO EXCLUSIVO PARA ESTA ROTINA"
PRIVATE titulo    	:= OemToAnsi("XxxXxxX")  
PRIVATE cCancel   	:= OemToAnsi(STR0005)  //"***** CANCELADO PELO OPERADOR *****"
PRIVATE nomeprog  	:= "CTBA996"
PRIVATE aLinha    	:= { }
PRIVATE nLastKey 	:= 0

If ( !AMIIn(34) )		// Acesso somente pelo SIGACTB
	Return
EndIf         

If !ChkFile("CV6")
	MsgAlert(STR0006)
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01 // Exercício p/ Restauração						 ³
//³ mv_par02 // Excluir Backup do Exercicio ?					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte("CTB996",.f.)

AADD(aSays,OemToAnsi( cDesc1 ) )	//"Esta rotina faz a restauração dos lançamentos contabeis e "
AADD(aSays,OemToAnsi( cDesc2 ) )	//"saldos restaurando os dados da última limpeza efetuada."
AADD(aSays,OemToAnsi( cDesc3 ) )	//"RECOMENDADO ACESSO EXCLUSIVO PARA ESTA ROTINA"

AADD(aButtons, { 5,.T.,{|| Pergunte("CTB996",.T. ) } } )
AADD(aButtons, { 1,.T.,{|| nOpca:= 1, If(MsgYesNo(STR0007,OemToAnsi(STR0008)), FechaBatch(), nOpca:=0 ) }} )
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )
	                                    
If nOpca == 1
	oProcess := MsNewProcess():New({|lEnd| CTB996Proc(oProcess)},STR0001,"",.F.)
	oProcess:Activate()		
Endif
	
Return
	
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CTB996Proc³ Autor ³ Marcos S. Lobo        ³ Data ³ 05/30/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Processamento da Restauração de Lançamentos CV6             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CTB996Proc()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CTBA996                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION CTB996Proc(oObj)

Local lClVl		:=	CtbMovSaldo("CTH")
Local lItem		:=	CtbMovSaldo("CTD")
Local lCusto	:= 	CtbMovSaldo("CTT")

Local lObj		:= ValType(oObj) == "O"
Local nTotal 	:= 3

Local cExerc	:= STR(mv_par01,4)
Local lApagaCV6	:= If(mv_par02==1,.T.,.F.)

Local aTabsCtb  := {}

Local lPergOk	:= .T.

Local cFilCTG	:= ""

Local nMoed		:= 1
Local cMoed		:= "01"

Local aCTOxCTE 	:= {}
Local aTpSaldos	:= {}
Local nTpSld	:= 1

Local nCpo
Local lJaProc 	:= .F.			/// SE A ROTINA JÁ COMECOU A TRANSFERIR REGISTROS P/ CV6 OU NÃO
Local lCriaTRB	:= .T.			/// SE DEVE OU NAO CRIAR UM TRB NOVO
Local lNovoTRB	:= .T.			/// SE FOI CRIA
Local lGravaCV6	:= .T.

Local lOutMoed	:= __nQuantas > 1
Local dMaiorDT	:= CTOD("  /  /  ")
Local dMenorDT	:= CTOD("  /  /  ")
Local lOutDTMen := .F.

Local nNxtCT2Reg
Local dMenorCT2	:= CTOD("01/01/80")

Local cTpSldAnt	:= ""
Local cMoedAnt	:= ""
Local lFirst	:= .T.
Local nLinha	:= 0

Local nContCV6	:= 0

PRIVATE aCols 		:= {} // Utilizada na conversao das moedas
Private cSeqCorr  := ""

If lApagaCV6
	nTotal ++
EndIf

If lObj
	oObj:SetRegua1(nTotal)			 				
	oObj:IncRegua1(OemToAnsi(STR0009))	//"Validando Cadastros x Perguntas..."
EndIf

/// ANTES DE INICIAR O PROCESSAMENTO, VERIFICO OS PARAMETROS.
If Empty(cExerc) .or. ALLTRIM(cExerc) == "0"
	Help(,,"CT996EXE",,STR0010,1,1)	//"Exercício inválido/não preenchido."
	lPergOk := .F.
ElseIf cExerc >= STR(Year(dDataBase),4)
	/// Não deve ser efetuada limpeza do exercício corrente / exercício futuro.
	Help(,,"CT996EXF",,STR0011,1,1) //"Não permitido p/ exerc. futuro/corrente."
	lPergOk := .F.
EndIf

/// Caso haja alguma inconsistência nos parâmetros aborta processo.
If !lPergOk
	Return
EndIf

///////////////////////////////////////////////////////////////////////////////////////////////////////
/// OBTEM AS DATAS FINAIS DOS CALENDARIOS QUE SOFRERAM A LIMPEZA E MUDANÇA DE STATUS
///////////////////////////////////////////////////////////////////////////////////////////////////////
dbSelectArea("CTG")
dbSetOrder(1)
cFilCTG := xFilial("CTG")
dbSelectArea("CTE")
dbSetOrder(1)
cFilCTE := xFilial("CTE")

For nMoed := 1 to __nQuantas

	cMoed := STRZERO(nMoed,2)

	CTE->(dbSeek(cFilCTE+cMoed,.T.))
	While CTE->(!Eof()) .and. CTE->CTE_FILIAL == cFilCTE .and. CTE->CTE_MOEDA == cMoed
		dbSelectArea("CTG")
		dbSetOrder(1)
		If dbSeek(cFilCTG+CTE->CTE_CALEND+cExerc,.F.)			/// VERIFICA SE O CALENDARIO PERTENCE AO EXERCICIO DA LIMPEZA

			CTG->(dbSeek(cFilCTG+Soma1(CTE->CTE_CALEND),.T.))		
			CTG->(dbSkip(-1))									/// LOCALIZA O ULTIMO PERIODO DO CALENDARIO CORRENTE
			If CTG->CTG_FILIAL == cFilCTG .and. CTG->CTG_CALEND == CTE->CTE_CALEND .and. CTG->CTG_STATUS $ "23" 
				If Ascan(aCTOxCTE,{|x| x[1] == cMoed } ) <= 0
					aAdd(aCTOxCTE,{cMoed,CTG->CTG_CALEND,CTG->CTG_DTFIM})
				EndIf
			EndIf

			Exit
		Else
			CTE->(dbSkip())
		EndIf
	EndDo
Next

If Len(aCTOxCTE) <> __nQuantas
	/// SE HOUVEREM CALENDARIOS EM ABERTO NAO PERMITE O PROCESSAMENTO.
	MsgInfo(STR0012,STR0013) //"Verique se as moedas e calendarios estao amarrados e encerrados"#"Moedas x Calendários Encerrados"
	Return
EndIf

dbSelectArea("CV6")
dbSetOrder(1)
If !dbSeek(xFilial("CV6")+cExerc,.F.)
	MsgInfo(STR0014,STR0015)	//"Não localizado Backup para este exercício, não é possível restaurar."#"Backup da rotina não localizado ! Entre em contato com o Administrador"
	Return 
EndIf

////////////////////////////////////////////////////////////////////////////////////////////////////
//// DETERMINA OS TIPOS DE SALDO QUE FORAM UTILIZADOS
////////////////////////////////////////////////////////////////////////////////////////////////////
dbSelectArea("CT6")
For nTpSld := 1 To 9
	SET FILTER TO &("CT6_FILIAL = '"+xFilial("CT6")+"' .and. CT6_TPSALD = '"+STRZERO(nTpSld,1)+"'")
	If dbSeek(xFilial("CT6"),.F.)
		aAdd(aTpSaldos,STRZERO(nTpSld,1))
	EndIf
Next
dbClearFilter()

/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/// OBTEM A MAIOR DATA ENTRE OS CALENDÁRIOS E APAGA OS LANCAMENTOS DE SALDO INICIAL GERADOS
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
If lObj
	oObj:IncRegua1(OemToAnsi(STR0016)) //"Movendo registros de lançamentos..."
EndIf

dMenorDT := aCTOxCTE[1][3]
dMaiorDT := aCTOxCTE[1][3]
lOutDTMen := .F.
For nMoed := 2 to Len(aCTOxCTE)
	If aCTOxCTE[nMoed][3] > dMaiorDT
		dMaiorDT := aCTOxCTE[nMoed][3]				/// DETERMINA A MAIOR DATA FINAL ENTE OS CALENDÁRIOS
	EndIf
	If aCTOxCTE[nMoed][3] < aCTOxCTE[1][3]
		lOutDTMen := .T.							/// DATA FINAL DE OUTRA MOEDA MENOR QUE A MOEDA 1
		If aCTOxCTE[nMoed][3] < dMenorDT
			dMenorDT := aCTOxCTE[nMoed][3]			/// DETERMINA A MENOR DATA FINAL ENTRE OS CALENDÁRIOS
		EndIf
	EndIf
Next

dbSelectArea("CV6")
dbSetOrder(1)
cFilCV6 := xFilial("CV6")

dbSelectArea("CT2")
dbSetOrder(1)
cFilCT2		:= xFilial("CT2")
aStruCT2	:= dbStruct()
dbSeek(cFilCT2,.T.)

If lObj
	oObj:SetRegua2(CT2->(RecCount()))			 				
EndIf 

While CT2->(!Eof()) .and. CT2->CT2_FILIAL == cFilCT2 .and. CT2->CT2_DATA <= dMaiorDT
	
	If lObj
		oObj:IncRegua2(OemToAnsi(STR0017+DTOC(CT2->CT2_DATA)))//"Excluindo Saldos Iniciais... "
	EndIf

	BEGIN TRANSACTION

	dbSelectArea("CT2")
    RecLock("CT2",.F.)
    dbDelete()
    CT2->(MsUnlock())

	END TRANSACTION

	CT2->(dbSkip())
EndDo

/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/// RESTAURA OS LANCAMENTOS PARA O CT2 A PARTIR DO CV6
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
If lObj
	oObj:SetRegua2(CV6->(RecCount()))			 				
EndIf 

dbSelectArea("CV6")
dbSetOrder(1)
dbSeek(xFilial("CV6")+cExerc,.T.)
While CV6->(!Eof()) .and. CV6->CV6_FILIAL == cFilCV6 .and. CV6->CV6_EXERC == cExerc
    
	If lObj                      
		oObj:IncRegua2(OemToAnsi(STR0018+DTOC(CV6->CV6_DATA)))//"Restaurando Lançamentos... "
	EndIf
	nContCV6 += 1


	BEGIN TRANSACTION

	RecLock("CT2",.T.)
	Field->CT2_FILIAL	:= cFilCT2
	For nCpo := 1 to Len(aStruCT2)
		If aStruCT2[nCpo][1] <> "CT2_FILIAL"
			&("Field->"+aStruCT2[nCpo][1]) := &("CV6->CV6_"+SubStr(aStruCT2[nCpo][1],5,8))
		EndIf
	Next
	CT2->(MsUnlock())		

	END TRANSACTION

	CV6->(dbSkip())
EndDo

dbSelectArea("CT2")
dbSetOrder(1)
If dbSeek(xFilial("CT2"),.F.)
	dMenorCT2	:= CT2->CT2_DATA
EndIf

/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/// VOLTA STATUS DOS CALENDÁRIOS DO EXERCICIO PARA 3=FECHADO
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
dbSelectArea("CTG")
dbSetOrder(1)
dbSeek(cFilCTG,.T.)
While CTG->(!Eof()) .and. CTG->CTG_FILIAL == cFilCTG
	If CTG->CTG_STATUS == "3" .and. CTG_EXERC == cExerc
		RecLock("CTG",.F.)
		CTG->CTG_STATUS := "2"
		CTG->(MsUnlock())
	EndIf
	dbSkip()
EndDo

/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/// Efetua reprocessamento de saldos do período (redistribui os movimentos nas datas correspondentes)
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
If lObj
	oObj:IncRegua1(OemToAnsi(STR0019))//"Reprocessando Saldos..."
	oObj:SetRegua2(0)			 				
	oObj:IncRegua2("")
EndIf 

For nTPSLD := 1 to Len(aTpSaldos)
	CTBA190(.T.,dMenorCT2,dMaiorDT,cFilAnt,cFilAnt,STR(nTPSLD,1),.F.,"")
Next

/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/// Apaga o backup na tabela CV6 caso o usuário indique via pergunta.
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
If lApagaCV6
	If lObj
		oObj:IncRegua1(OemToAnsi(STR0020)) //"Excluindo Backup..."
		oObj:SetRegua2(nContCV6)			 				
		oObj:IncRegua2("")
	EndIf 
		
	dbSelectArea("CV6")
	dbSetOrder(1)
	dbSeek(xFilial("CV6")+cExerc,.T.)
	While CV6->(!Eof()) .and. CV6->CV6_FILIAL == cFilCV6 .and. CV6->CV6_EXERC == cExerc
	    
		If lObj
			oObj:IncRegua2(OemToAnsi(STR0021+DTOC(CV6->CV6_DATA)))	//"Apagando Backup Exercicio..."
		EndIf
	
		RecLock("CV6",.F.)
		CV6->(dbDelete())
		CV6->(MsUnlock())		
	
		CV6->(dbSkip())
	EndDo
Endif
                                 
Return