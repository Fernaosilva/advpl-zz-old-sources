#Include "CTBA995.CH"
#Include "PROTHEUS.CH"

// 17/08/2009 -- Filial com mais de 2 caracteres

STATIC nTamCta	:= Len(CriaVar("CT1_CONTA"))
STATIC nTamCC	:= Len(CriaVar("CTT_CUSTO"))
STATIC nTamItem	:= Len(CriaVar("CTD_ITEM"))
STATIC nTamClVl	:= Len(CriavAr("CTH_CLVL"))

STATIC cArqTrb	:= ""
STATIC cArqIND1	:= ""
STATIC cArqIND2	:= ""

STATIC nMAX_LINHA := CtbLinMax(GetMv("MV_NUMLIN"))

STATIC _oCTBA9951 := Nil

// TRADUÇÃO RELEASE P10 1.2 - 21/07/08
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBA995   ºAutor  ³Marcos S. Lobo      º Data ³  05/24/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina de Limpeza Anual - SIGACTB                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION CTBA995()

Local aSays 		:= {}
Local aButtons		:= {}
LOCAL nOpca    		:= 0
Local cMens			:= ""
Local oProcess

Local aStruCT2		:= {}
Local aStruCV6		:= {}

Private cCadastro 	:= OemToAnsi(STR0001)  //"Limpeza Anual de Base de Dados - SIGACTB"
PRIVATE cString   	:= "CT2"
PRIVATE cDesc1    	:= OemToAnsi(STR0002)  //"Esta rotina faz a limpeza da tabela de lançamentos contabeis gerando lote"
PRIVATE cDesc2    	:= OemToAnsi(STR0003)  //"de documentos como saldo inicial do exercício seguinte. É fortemente RECOMENDADO"
PRIVATE cDesc3    	:= OemToAnsi(STR0004)  //"O BACKUP DA TABELA DE LANCAMENTOS antes de executar esta rotina."
PRIVATE titulo    	:= OemToAnsi("XxxXxxX")  
PRIVATE cCancel   	:= OemToAnsi(STR0005)  //"***** CANCELADO PELO OPERADOR *****"
PRIVATE nomeprog  	:= "CTBA995"
PRIVATE aLinha    	:= { }
PRIVATE nLastKey 	:= 0

// Rotina descontinuada na versão 12 devido a nova estrutura das tabelas de saldos
MsgAlert("A partir da versão 12, essa rotina foi descontinuada em função da reestruturação das tabelas de saldos do módulo SIGACTB.")

Return

If ( !AMIIn(34) )		// Acesso somente pelo SIGACTB
	Return
EndIf         

If !ChkFile("CV6")
	MsgAlert(STR0010)	///"Deve ser criada a tabela CV6 antes da execução desta rotina"
	Return
EndIf

dbSelectArea("CT2")
aStruCT2 := dbStruct()
dbSelectArea("CV6")
aStruCV6 := dbStruct()

If Len(aStruCT2) <> Len(aStruCV6)
	MsgAlert(STR0011)	///"Estrutura das tabelas CT2 e CV6 não estão coerentes"
	Return
EndIf

MsgAlert(STR0103)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01 // Exercício p/ Limpeza							 ³
//³ mv_par02 // Numero do Lote			                         ³
//³ mv_par03 // Numero do SubLote		                         ³
//³ mv_par04 // Numero do Documento                              ³
//³ mv_par05 // Cod. Historico Padrao                            ³
//³ mv_par06 // Limpa Contra-Prova ?                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte("CTB995",.f.)

cMens := OemToAnsi(STR0006)+chr(13)  //"Certifique-se de que o período está com os saldos atualizados,"
cMens += OemToAnsi(STR0007)+chr(13)  //"e com o(s) calendário(s) Encerrado(s) (com status 'Fechado')."
cMens += OemToAnsi(STR0008)			 //"Todas moedas e tipos de saldos serão transportados ! Continua ?"

AADD(aSays,OemToAnsi( cDesc1 ) )	//"Esta rotina faz a limpeza da tabela de lançamentos contabeis"
AADD(aSays,OemToAnsi( cDesc2 ) )	//"gerando lote de documentos como saldo inicial do exercício "
AADD(aSays,OemToAnsi( cDesc3 ) )	//"seguinte."

AADD(aButtons, { 5,.T.,{|| Pergunte("CTB995",.T. ) } } )
AADD(aButtons, { 1,.T.,{|| nOpca:= 1, If(MsgYesNo(cMens,OemToAnsi(STR0009)), FechaBatch(), nOpca:=0 ) }} )
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )
	                                    
If nOpca == 1
	oProcess := MsNewProcess():New({|lEnd| CTB995Proc(oProcess)},STR0001,"",.F.)
	oProcess:Activate()		
Endif
	
CT2->(DBCloseArea())
CT6->(DBCloseArea()) 
CT1->(DBCloseArea())
CT5->(DBCloseArea())
CT8->(DBCloseArea())
CTF->(DBCloseArea())
CTD->(DBCloseArea())
CTE->(DBCloseArea())
Return
	
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CTB995Proc³ Autor ³ Marcos S. Lobo        ³ Data ³ 05/24/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Processameto da Limpeza Anual SIGACTB                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CTB995Proc()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CTBA995                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION CTB995Proc(oObj,lAutomato)

Local lClVl		:=	CtbMovSaldo("CTH")
Local lItem		:=	CtbMovSaldo("CTD")
Local lCusto	:= 	CtbMovSaldo("CTT")

Local lObj		:= ValType(oObj) == "O"
Local nTotal 	:= 5

Local nSeqLin	:= 0
Local nIndTmp	:= 0

Local cExerc	:= STR(mv_par01,4)
Local cLote		:= mv_par02
Local cSubLote 	:= If(Empty(GetMV("MV_SUBLOTE")), mv_par03, GetMV("MV_SUBLOTE"))// Sub-Lote somente eh informado se estiver em branco
Local cDoc		:= mv_par04
Local cHP		:= mv_par05
Local cDescHP	:= ""

Local lDelCTK	:= If(mv_par06 == 1,.T.,.F.)
Local lExecPack	:= If(mv_par07 == 1,.T.,.F.)
Local lFazBack	:= If(mv_par08 == 1,.T.,.F.)
Local aTabsCtb := {"CT2","CTK"}

Local lPergOk	:= .T.

Local cFilCTG	:= ""
Local lCTGAbe	:= .F.
Local cCalAbe	:= ""
Local nRegCTG	:= 0

Local nMoed		:= 1
Local cMoed		:= "01"

Local aCTOxCTE 	:= {}
Local nCalend	:= 1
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
Local CTF_LOCK	:= 0
Local lFirst	:= .T.
Local nLinha	:= 0
Local cLinha	:= "001"
Local cSeqLan	:= "001"

Local nForaCols	:= 0
PRIVATE aCols 		:= {} // Utilizada na conversao das moedas
Private cSeqCorr  := ""

Default lAutomato := .F.

If cPaisLoc == 'CHI' .and. Val(cLinha) < 2  // a partir da segunda linha do lanc., o correlativo eh o mesmo
	cSeqCorr := CTBSqCor( CTBSubToPad(cSubLote) )
EndIf

If lExecPack
	///aTabsCtb := {"CT2"				,"CTK",		
	If !(MA280FLock("CT2") .And. MA280FLock("CTK") )
		If !lAutomato
			MsgAlert(STR0042+STR0043,STR0044) ///"Para eliminar registros deletados é necessário acesso exclusivo ! Execute a limpeza sem eliminar "#"registros excluídos ou tente acesso exclusivo."#"Concorrência de usuários..."
		EndIf
		lPergOk := .F.		
	EndIf
EndIf

If lObj
	If lDelCtk    
		nTotal++  
	EndIf
	If lExecPack
		nTotal++
	EndIf
	oObj:SetRegua1(nTotal)			 				
EndIf 

If lObj
	oObj:IncRegua1(OemToAnsi(STR0045))
EndIf

/// ANTES DE INICIAR O PROCESSAMENTO, VERIFICO OS PARAMETROS.
If Empty(cExerc) .or. ALLTRIM(cExerc) == "0"
	If !lAutomato
		Help(,,"CT995EXE",,STR0046,1,1)		///"Exercício inválido/não preenchido."
	EndIf
	lPergOk := .F.
ElseIf cExerc >= STR(Year(dDataBase),4)
	/// Não deve ser efetuada limpeza do exercício corrente / exercício futuro.
	If !lAutomato
		Help(,,"CT995EXF",,STR0047,1,1)		///"Não permitido p/ exerc. futuro/corrente."
	EndIf
	lPergOk := .F.
EndIf

//Lote nao preenchido.
If Empty(cLote)
	If !lAutomato
		Help(" ",1,"NOCT995LOT",,STR0048,1,1)	///"Lote não preenchido."
	EndIf
	lPergOk := .F.
Endif
	
//Sub Lote nao preenchido.
If Empty(cSubLote)
	If !lAutomato
		Help(" ",1,"NOCTSUBLOT",,STR0049,1,1)
	EndIf
	lPergOk := .F.
Endif
	
//Documento nao preenchido.
If Empty(cDoc)
	If !lAutomato
		Help(" ",1,"NOCT995DOC",,STR0050,1,1)
	EndIf
	lPergOk := .F.
EndIf

//Historico Padrao nao preenchido.
If Empty(cHP)
	If !lAutomato	
		Help(" ",1,"CTHPVAZIO")
	EndIf
	lPergOk := .F.
Else
	dbSelectArea("CT8")
	dbSetOrder(1)
	If MsSeek(xFilial("CT8")+cHP)
		If CT8->CT8_IDENT == "I"
			If !lAutomato
				Help(" ",1,"CT8HISINT",,STR0051,1,1)
			EndIf
			lPergOk := .F.
		Else		
			cDescHP 	:= CT8->CT8_DESC
		EndIf
	Else            
		//Historico Padrao nao existe no cadastro.
		If !lAutomato
			Help(" ",1,"Ct995NOHP",,STR0052,1,1)
		EndIf
		lPergOk := .F.
	Endif
Endif                             

/// Caso haja alguma inconsistência nos parâmetros aborta processo.
If !lPergOk
	Return
EndIf

///////////////////////////////////////////////////////////////////////////////////////////////////////
/// OBTEM AS DATAS FINAIS DOS CALENDARIOS QUE SOFRERAO A LIMPEZA E MUDANÇA DE STATUS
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
			CTG->(dbSkip(-1))								/// LOCALIZA O ULTIMO PERIODO DO CALENDARIO CORRENTE
			If CTG->CTG_FILIAL == cFilCTG .and. CTG->CTG_CALEND == CTE->CTE_CALEND .and. CTG->CTG_STATUS == "2" 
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
	If !lAutomato
		MsgInfo(STR0053,STR0054) ///"Verique se as moedas e calendarios estao amarrados e encerrados"#"Moedas x Calendários Encerrados"
	EndIf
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

dbSelectArea("CV6")
dbSetOrder(1)
If dbSeek(xFilial("CV6")+cExerc,.F.)
	lJaProc := .T.
	If !lAutomato
		nRetMsg := Aviso(STR0055,STR0056, { STR0057,STR0058,STR0059 } )/// "A T E N C Ä O !!!"#"Exercicio ja teve a limpeza iniciada ! Processamento..."#"Novo"#"Continuar" #"Sair"
		If nRetMsg == 1
			lCriaTRB := .T.
		ElseIf nRetMsg == 2
			lCriaTRB := .F.
		Else
			Return 
		EndIf
	Else
		lCriaTRB := .T.
	EndIf
EndIf

cArqTRB := cEmpAnt+cFilAnt+cExerc
/// CRIACAO DE ARQUIVO TEMPORARIO.
If !Ct995CrTrb(cEmpAnt+cFilAnt+cExerc,lJaProc,lCriaTRB,@lNovoTRB,lAutomato)
	Return
EndIf

If lObj
	oObj:IncRegua1(OemToAnsi(STR0060))///"Obtendo Saldos - Montando Arquivo de Trabalho (Saldos Finais)..."
EndIf

/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/// EFETUA A COPIA DO CT2 PARA O CV6 E APAGA REGISTROS NO CT2 DE ORIGEM
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
If lObj
	oObj:IncRegua1(OemToAnsi(STR0061))///"Movendo registros de lançamentos..."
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
dMenorCT2 	:= CT2->CT2_DATA

If lObj
	oObj:SetRegua2(CT2->(RecCount()))			 				
EndIf 

While CT2->(!Eof()) .and. CT2->CT2_FILIAL == cFilCT2 .and. CT2->CT2_DATA <= dMaiorDT
	
	nNxtCT2Reg := 0
	
	If lObj
		oObj:IncRegua2(OemToAnsi(STR0062+DTOC(CT2->CT2_DATA)))///"Movendo lançamentos..."
	EndIf

	If lJaProc	//// NO CASO DE CONTINUAR O PROCESSAMENTO
		/// SE FOR O LOTE JÁ GERADO PELA LIMPEZA PASSA PARA OS PRÓXIMOS REGISTROS
		If CT2->CT2_LOTE == cLote .AND. (CT2->CT2_DATA == aCTOxCTE[val(CT2->CT2_MOEDLC)][3] .OR. CT2->CT2_VALOR == 0  ) 
			CT2->(dbSkip())
			Loop
		EndIf
	EndIf

	If lFazBack
		lGravaCV6 := .T.
		    
		// SE JÁ GRAVOU O REGISTRO NO BACKUP PASSA PARA O PRÓXIMO.
		If lJaProc .and. CV6->(dbSeek(cFilCV6+cExerc+CT2->(DTOS(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC+CT2_LINHA+CT2_TPSALD+CT2_EMPORI+CT2_FILORI+CT2_MOEDLC),.F.))
			lGravaCV6 := .F.
		EndIf
	EndIf
		
	BEGIN TRANSACTION		
	
	If lFazBack	
		If lGravaCV6
			RecLock("CV6",.T.)
			Field->CV6_FILIAL	:= cFilCV6
			Field->CV6_EXERC	:= cExerc
			For nCpo := 1 to Len(aStruCT2)
				If aStruCT2[nCpo][1] <> "CT2_FILIAL"
					&("Field->CV6_"+SubStr(aStruCT2[nCpo][1],5,8)) := &("CT2->"+aStruCT2[nCpo][1])
				EndIf
			Next
			CV6->(MsUnlock())		
		EndIf
	EndIf
	
	If CT2->CT2_DATA <= aCTOxCTE[val(CT2->CT2_MOEDLC)][3]
		
		dbSelectArea("CT2")
		If lOutMoed .and. CT2->CT2_MOEDLC == "01"			/// SE HOUVER OUTRAS MOEDAS E FOR LANCAMENTO NA MOEDA 01
			If lOutDTMen .and. CT2->CT2_DATA > dMenorDT 	/// DT.FIM OUTRA MENOR QUE MOEDA 01 E A DATA ATUAL MAIOR QUE A MENOR DATA EM OUTRA MOEDA
				If CT2->CT2_VALOR <> 0
					RecLock("CT2",.F.)
					CT2->CT2_VALOR := 0							/// DEVE MANTER O REGISTRO DA MOEDA 01 COM VALOR ZERADO.
					CT2->(MsUnlock())
				EndIf
			Else
				CT2->(dbSkip())
				nNxtCT2Reg := CT2->(Recno())
				CT2->(dbSkip(-1))

				RecLock("CT2",.F.)
				dbDelete()									/// APAGA O REGISTRO TRANSPORTADO.
				CT2->(MsUnlock())
			EndIf
		Else												/// SE NÃO HOUVER OUTRAS MOEDAS OU FOR REG. DE OUTRA MOEDA
			CT2->(dbSkip())
			nNxtCT2Reg := CT2->(Recno())
			CT2->(dbSkip(-1))

			RecLock("CT2",.F.)
			dbDelete()										/// APAGA O REGISTRO TRANSPORTADO.
			CT2->(MsUnlock())
		EndIf
	EndIf	

	END TRANSACTION

	If nNxtCT2Reg <> 0
		CT2->(dbGoTo(nNxtCT2Reg))
	Else	
		CT2->(dbSkip())
	EndIf
EndDo

/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/// LE ARQUIVO DE TRABALHO COM OS SALDOS E REGRAVA NO CT2 ATUAL COM OS SALDOS FINAIS
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
If lObj
	oObj:IncRegua1(OemToAnsi(STR0063))	///"Gravando Lote de Saldos Finais..."
EndIf

dbSelectArea("TRB")
dbSetOrder(1)
dbGoTop()

If lObj
	oObj:SetRegua2(TRB->(RecCount()))			 				
EndIf 

While TRB->(!Eof())

	If lObj
		oObj:IncRegua2(OemToAnsi(STR0064+TRB->MOEDA+STR0065+TRB->TPSALDO))///"Gravando saldos finais exercício... Moeda "#" Saldo "
	EndIf

	If lJaProc
		If TRB->JAPROC == "S"
			TRB->(dbSkip())
			Loop			
		EndIf
	EndIf
    
   	nSaldo := TRB->SALDOC - TRB->SALDOD
	
	If nSaldo == 0
		TRB->(dbSkip())
		Loop
	EndIf
    	
	If lFirst .or. nLinha > nMAX_LINHA .or. TRB->TPSALDO <> cTpSldAnt .or. TRB->MOEDA <> cMoedAnt
		cMoedAnt	:= TRB->MOEDA
		cTpSldAnt	:= TRB->TPSALDO
	
		Do While !ProxDoc(aCTOxCTE[VAL(TRB->MOEDA)][3],cLote,cSubLote,@cDoc,@CTF_LOCK)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Caso o N§ do Doc estourou, incrementa o lote         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cLote := Soma1(cLote)
			DbSelectArea("SX5")
			If MsSeek(xFilial("SX5")+"09CTB",.F.)
				RecLock("SX5")
				SX5->X5_DESCRI := Substr(cLote,3,4)
				MsUnlock()
			EndIf
		Enddo
		lFirst := .F.
		cLinha := "001"
		nLinha := 0
		cSeqLan:= "001"
	Else
		cSeqLan	:= Soma1(cSeqLan)
	EndIf

	If nSaldo > 0	
		cTipo		:= "2"		/// LANCAMENTO A CREDITO
		cDebito		:= ""
		cCustoDeb	:= ""
		cItemDeb	:= ""
		cClVlDeb	:= ""

		cCredito	:= TRB->CONTA
		cCustoCrd	:= TRB->CUSTO
		cItemCrd	:= TRB->ITEM
		cClVlCrd	:= TRB->CLVL			
	Else
		cTipo := "1"		/// LANCAMENTO A CREDITO
		cDebito		:= TRB->CONTA
		cCustoDeb	:= TRB->CUSTO
		cItemDeb	:= TRB->ITEM	
		cClVlDeb	:= TRB->CLVL
		
		cCredito	:= ""
		cCustoCrd	:= ""
		cItemCrd	:= ""
		cClVlCrd	:= ""
	EndIf 

	BEGIN TRANSACTION
	//Grava lancamento na moeda 01
	nSaldo 		:= ABS(nSaldo)	
	nMoedAtu	:= VAL(TRB->MOEDA)

	If TRB->MOEDA == "01"
		aCols := { { "01", " ", nSaldo, "2", .F., nSaldo } }
		GravaLanc(aCTOxCTE[nMoedAtu][3],cLote,cSubLote,cDoc,@cLinha,cTipo,'01',cHP,cDebito,cCredito,;
			  cCustoDeb,cCustoCrd,cItemDeb,cItemCrd,cClVlDeb,cClVlCrd,nSaldo,cDescHP,;
			  TRB->TPSALDO,@cSeqLan,3,.F.,aCols,cEmpAnt,cFilAnt,,,,,,,.F.)
	Else	/// Grava Lancamento na moeda 02 com valor zerado na moeda 01
		aCols := { { "01", " ", 0.00, "2", .F., 0 },{ TRB->MOEDA, "4", nSaldo, "2", .F., nSaldo } }
		If val(TRB->MOEDA) > 2
			nForaCols	:= VAL(TRB->MOEDA)-2
		Else                
			nForaCols	:= 0
		EndIf
		
		GravaLanc(aCTOxCTE[nMoedAtu][3],cLote,cSubLote,cDoc,cLinha,cTipo,'01',cHP,cDebito,cCredito,;
			  cCustoDeb,cCustoCrd,cItemDeb,cItemCrd,cClVlDeb,cClVlCrd,0,cDescHP,;
			  TRB->TPSALDO,cSeqLan,3,.F.,aCols,cEmpAnt,cFilAnt,0,,,,,,.F.)
			  
		GravaLanc(aCTOxCTE[nMoedAtu][3],cLote,cSubLote,cDoc,@cLinha,cTipo,TRB->MOEDA,cHP,cDebito,cCredito,;
			  cCustoDeb,cCustoCrd,cItemDeb,cItemCrd,cClVlDeb,cClVlCrd,0,cDescHP,;
			  TRB->TPSALDO,cSeqLan,3,.F.,aCols,cEmpAnt,cFilAnt,nForaCols,,,,,,.F.)						  				
	EndIf
	 
	RecLock("TRB",.F.)
	Field->JAPROC := "S"
	TRB->(MsUnlock())
	
	END TRANSACTION

	nLinha := Val(cLinha)

	TRB->(dbSkip())
EndDo

/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/// Efetua reprocessamento de saldos do período (transportando saldos para os lançamentos de saldos finais)
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
If lObj
	oObj:IncRegua1(OemToAnsi(STR0066))///"Reprocessando Saldos..."
	oObj:SetRegua2(0)			 				
	oObj:IncRegua2("")
EndIf 

For nTPSLD := 1 to Len(aTpSaldos)
	CTBA190(.T.,dMenorCT2,dMaiorDT,cFilAnt,cFilAnt,STR(nTPSLD,1),.F.,"")
Next

/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/// MUDA STATUS DOS CALENDÁRIOS PARA 3=TRANSPORTADO
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
dbSelectArea("CTG")
dbSetOrder(1)
dbSeek(cFilCTG,.T.)
While CTG->(!Eof()) .and. CTG->CTG_FILIAL == cFilCTG
	If CTG->CTG_STATUS <> "3" .and. CTG_EXERC <= cExerc
		RecLock("CTG",.F.)
		CTG->CTG_STATUS := "3"
		CTG->(MsUnlock())
	EndIf
	dbSkip()
EndDo

/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/// LIMPA O ARQUIVO DE CONTRA-PROVA
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
If lDelCTK
	If lObj
		oObj:IncRegua1(OemToAnsi(STR0067))///"Eliminando registros Contra-Prova..."
	EndIf

	dbSelectArea("CTK")
	dbSetOrder(3)
	cFilCTK := xFilial("CTK")
	dbSeek(cFilCTK,.T.)

	If lObj
		oObj:SetRegua2(CTK->(RecCount()))			 				
	EndIf 
	
	While CTK->(!Eof()) .and. CTK->CTK_FILIAL == cFilCTK .and. CTK->CTK_DATA <= dMaiorDT
		If lObj
			oObj:IncRegua2(OemToAnsi(STR0068+DTOC(CTK->CTK_DATA)))///"Apagando Contra-Prova..."
		EndIf

		RecLock("CTK",.F.)
		dbDelete()
		CTK->(MsUnlock())
		CTK->(dbSkip())
	EndDo
	
EndIf

/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/// APAGA OS REGISTROS DELETADOS FISICAMENTE (SE SELECIONADO PELO USUÁRIO
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
If lExecPack
	If !lAutomato .And. !MsgYesNo(STR0101,STR0102)	//"Limpeza de Lançamentos concluída. Apaga definitivamente registros marcados para deleção ?"#"Necessario acesso exclusivo."
		Return
	EndIf
		
	If lObj
		oObj:IncRegua1(OemToAnsi(STR0069))
	EndIf
	
	If lObj
		oObj:SetRegua2(Len(aTabsCtb))
	EndIf
	
	For nTPSLD := 1 to Len(aTabsCTB)
		If lObj
			oObj:IncRegua2(OemToAnsi(STR0069+aTabsCTB[nTPSLD]))
		EndIf
		dbSelectArea(aTabsCTB[nTPSLD])
		dbCloseArea() 

		dbUseArea(.T.,"TOPCONN",RetSqlName(aTabsCTB[nTPSLD]),aTabsCTB[nTPSLD],.F.,.F.)

				
		dbSelectArea(aTabsCTB[nTPSLD])   
		
		
//		PACK
        
	Next
EndIf
   
///	APAGA O ARQUIVO DE TRABALHO
dbSelectArea("TRB")
dbCloseArea()

If _oCTBA9951 <> Nil
	_oCTBA9951:Delete()
	_oCTBA9951 := Nil
Endif

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ct995CrTrb³ Autor ³ Marcos S. Lobo        ³ Data ³ 04.02.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Cria arquivo de trabalho									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ct995CrTrb()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Ct995CrTrb()                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct995CrTrb(cNomeArq,lJaProc,lCriaTRB,lNovoTRB,lAutomato)

Local cTrb		:= ""
Local aCampos	:=  {}
Local aTamVlr	:= {}

Local cTitMsg := ""
Local cMsg	  := ""

Default lAutomato := .F.

aTamVlr := TamSX3("CQ0_DEBITO")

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

If Empty(cArqTRB)
	cArqTRB := cNomeArq
EndIf
cArqTRB := NoSpaces(cArqTRB) // Remove espacos da empresa (ex:"D MG 01" -> "DMG01")
				
If Select("TRB") > 0
	dbSelectArea("TRB")
	dbCloseArea()
Endif

cArqIND1 := "A"//Left(cArqTRB,5)+Right(cArqTRB,2)+"A"
cArqIND2 := "B"//Left(cArqTRB,5)+Right(cArqTRB,2)+"B"

If lCriaTRB
	If File(cArqTrb+GetDbExtension())		/// SE ENCONTROU O ARQUIVO DE SALDOS FINAIS 
		If !lAutomato
			cTitMsg := STR0073			///"Arquivo de saldos finais já existe."
			cMsg	:= STR0074+cArqTRB+GetDbExtension()+CHR(13)+CHR(10)         ///"Arquivo encontrado: "
			cMsg	+= STR0075
			If lJaProc					/// SE JA COMEÇOU A TRANSFERIR LANÇAMENTOS
				cTitMsg += STR0076		///" (Recomendado Não)"
				cMsg +=	CHR(13)+CHR(10)+STR0077
			Else
				cTitMsg += STR0078		///" Sem mover lançamentos !"	
				cMsg +=	CHR(13)+CHR(10)+STR0079	///" (Recomendado SIM, use NÃO somente com certeza que o arquivo de saldos finais esta coerente.)"
			EndIf

			nRetMsg := Aviso(cTitMsg,cMsg, { STR0080,STR0081,STR0059 } )///"Sim"#"Não"#"Sair"
		EndIf

		If nRetMsg == 1
			/// CASO A TRANSFERÊNCIA DE LANCAMENTOS JÁ TENHA SIDO INICIADA
			If lJaProc .And. !lAutomato .And. !MsgNoYes(STR0082+STR0083+chr(13)+chr(10)+STR0084,STR0055)///"Recalcular os saldos pode afetar os valores de saldo inicial para o período seguinte (caso já existam lançamentos do saldo final)."#"Deseja Realmente continuar ?"#"A T E N C Ä O !!!"
				Return .F.
			EndIf

			If FErase(cArqTrb+GetDbExtension()) < 0
				If !lAutomato
					MsgAlert(STR0085+cArqTRB+GetDbExtension(),STR0086)
				EndIf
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
        If !lAutomato
			cMsg := STR0087+cArqTRB+GetDbExtension()+STR0088+CHR(13)+CHR(10)+STR0089///"Arquivo de Saldos"#" não encontrado ! "
			
			If lJaProc
				cMsg += CHR(13)+CHR(10)+STR0090
			EndIf

			nRetMsg := Aviso(STR0055,cMsg, { STR0080,STR0081 } )
		
			If nRetMsg == 1
				lNovoTRB := .T.
			Else
				Return .F.
			EndIf
		Else
			lNovoTRB := .T.
		EndIf
	Else
		lNovoTRB := .F.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ11ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Crio arq. de trab. p/ gravar as inconsistencias.           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                        
If lNovoTRB
	If _oCTBA9951 <> Nil
		_oCTBA9951:Delete()
		_oCTBA9951 := Nil
	Endif
	_oCTBA9951 := FWTemporaryTable():New( "TRB" )  
	_oCTBA9951:SetFields(aCampos) 	
	_oCTBA9951:AddIndex(cArqIND1, {"TPSALDO","MOEDA","CONTA","CUSTO","ITEM","CLVL","IDENT"})
	_oCTBA9951:AddIndex(cArqIND2, {"TPSALDO","MOEDA","IDENT","CONTA","CUSTO","ITEM","CLVL"}) 	
	_oCTBA9951:Create()
EndIf

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |NoSpaces  |Autor  |igor.nascimento        ³ Data ³ 08.02.17 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Remove espacos em branco de toda a string.				  ³±±
±±³Uso       ³Na criacao de temporarios e indices pela FWTemporaryTable,  ³±±
±±³			 |a string nao pode ter espacos.							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NoSpaces(cString)
Local cAux	:= ""
Local nX	:= 0
Default cString := ""

For nX := 1 to Len(cString)
	If !(SubStr(cString,nX,1) == " ")
		cAux += SubStr(cString,nX,1)
	EndIf
Next nX
cString := cAux
Return cString