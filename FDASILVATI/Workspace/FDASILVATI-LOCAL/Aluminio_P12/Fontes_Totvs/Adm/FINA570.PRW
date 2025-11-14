#INCLUDE "FINA570.CH"
#INCLUDE "PROTHEUS.CH"
Static lFWCodFil := FindFunction("FWCodFil")
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FINA570  ³ Autor ³ Leonardo Ruben        ³ Data ³ 19.06.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Recalculo dos Saldos dos Caixinhas                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ Void FINA570(void)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Localizacoes                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FINA570

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cKey, cCondicao, nIndex
Local aArea := GetArea()
Local lPergunte := .F.
Local lPanelFin := If (FindFunction("IsPanelFin"),IsPanelFin(),.F.)
Private aSelFil := {}
Private cIndice, cIndex

AjustaSX1()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametros do Grupo FIA570 no SX1                          ³
//³ De Caixinha          mv_par01                              ³
//³ A Caixinha           mv_par02                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega funcao Pergunte									   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If xFilial("FIJ") <> xFilial("SET")
	MsgStop(STR0008)//"O compartilhamento das tabelas FIJ e SET estão diferentes. Acesse o configurador > Base de Dados e ajuste o compartilhamento."
	Return
Endif

SetKey (VK_F12,{|a,b| AcessaPerg("FIA570",.T.)})

If lPanelFin
	lPergunte := PergInPanel("FIA570",.T.)
Else
   lPergunte := pergunte("FIA570",.T.)
Endif

If !lPergunte
	Set Key VK_F12 To
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria indice condicianal                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCondicao := 'ET_FILIAL=="'+xFilial("SET")+'"'
cCondicao := cCondicao + '.AND.ET_CODIGO>="'+mv_par01+'".AND.ET_CODIGO<="'+mv_par02+'"'
cCondicao := cCondicao + '.AND.ET_SITUAC=="0"'	// Somente caixinha com situacao "Aberto"

cIndex  := CriaTrab(Nil,.F.)
cKey    := "ET_FILIAL+ET_CODIGO"
IndRegua("SET",cIndex,cKey,,cCondicao,OemToAnsi(STR0001))  //"Un Momento por favor..."
nIndex  := RetIndex("SET")
dbSelectArea("SET")
#IFNDEF TOP
	dbSetIndex(cIndex+OrdBagExt())
#ENDIF
dbSetOrder(nIndex+1)
dbGoTop()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta tela para chamada da funcao de processamento    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nOpca:=2


If lPanelFin  //Chamado pelo Painel Financeiro			
	aSays := {}
	AADD(aSays,OemToAnsi( STR0003 ) ) //"Este programa recalcula os saldos dos Caixinhas"
	AADD(aSays,OemToAnsi( STR0004 ) ) //"em aberto, considerando os comprovantes de reembolso"
	AADD(aSays,OemToAnsi( STR0005 ) ) //"e de adiantamento."
	
	aButtonTxt := {}				
	AADD(aButtonTxt,{STR0007,STR0007, {||Pergunte("FIA570",.T. )}}) // Parametros						
	FaMyFormBatch(aSays,aButtonTxt,{||nOpca :=1},{||nOpca:=0})	
Else
	DEFINE MSDIALOG oDlg FROM  96,9 TO 310,392 TITLE OemToAnsi(STR0002) PIXEL	 //"Rec lculo dos Saldos dos Caixinhas"
	@ 18, 6 TO 66, 187 LABEL "" OF oDlg  PIXEL
	@ 29, 15 SAY OemToAnsi(STR0003) SIZE 168, 8 OF oDlg PIXEL					 //"Este programa recalcula os saldos dos Caixinhas"
	@ 38, 15 SAY OemToAnsi(STR0004) SIZE 168, 8 OF oDlg PIXEL					 //"em aberto, considerando os comprovantes de reembolso"
	@ 48, 15 SAY OemToAnsi(STR0005) SIZE 168, 8 OF oDlg PIXEL	                 //"e de adiantamento."
	DEFINE SBUTTON FROM 80, 093 TYPE 5 ACTION Pergunte("FIA570",.T.) ENABLE OF oDlg
	DEFINE SBUTTON FROM 80, 123 TYPE 1 ACTION (oDlg:End(),nOpca:=1) ENABLE OF oDlg
	DEFINE SBUTTON FROM 80, 153 TYPE 2 ACTION oDlg:End() ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTERED
Endif
If nOpca == 1
	#IFDEF TOP
		If mv_par04 = 1 .and. FWModeAccess("SET",3, cEmpAnt) == "C" // considera outras filiais se SET compartilhada
			aSelFil := AdmGetFil()
			If Empty(aSelFil)
				Return
			Else					
				If EMPTY(XFILIAL("SEU",aSelFil[1]))
					aSelFil := {XFILIAL("SEU",aSelFil[1])}
				EndIf
			EndIf
		Else
			aSelFil := {XFILIAL("SEU",cFilAnt)}	
		EndIf
	#ENDIF	
	Processa({|lEnd| FA570Process(@lEnd)},STR0002,STR0006,.F.) 		//"Rec lculo dos Saldos dos Caixinhas"###"Efetuando Rec lculo dos Saldos dos Caixinhas..."
EndIf

dbSelectArea("SET")
dbClearFil()
RetIndex("SET")
#IFNDEF TOP
	FErase(cIndex+OrdBagExt())
#ENDIF

RestArea(aArea)

Set Key VK_F12 To

If lPanelFin  //Chamado pelo Painel Financeiro			
	dbSelectArea(FinWindow:cAliasFile)					
	ReCreateBrow(FinWindow:cAliasFile,FinWindow)      		
	INCLUI := .F.
	ALTERA := .F.	
Endif
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FA570Process³ Autor ³ Leonardo Ruben        ³ Data ³19/06/00³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa o recalculo dos saldos dos caixinhas              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA570                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FA570Process(lEnd)
Local aArea := GetArea()
Local nSaldo := 0

dbSelectArea("SET")
While !Eof()  // varre o filtro
	nSaldo := Fa570AtuSld(ET_CODIGO)	
	dbSelectArea("SET")
	RecLock("SET",.F.)
	REPLACE ET_SALDO WITH nSaldo
	MsUnlock()
	dbSkip()
EndDo

RestArea(aArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Fa570Comp  ³ Autor ³ Leonardo Ruben        ³ Data ³19/06/00³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o valor total dos comprovantes de um caixinha      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA570                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fa570Comp(cCaixa)
Local nTotComp := 0
Local nTotRep := 0
Local cSeqCxa := ""
Local lF570Cal 	:=	ExistBlock("F570CAL")
Local lRepCxV	:= ((GetNewPar("MV_RPCXMN","2")== "1" ).And. SET->(FieldPos('ET_SALANT')) > 0) .or. ExistBlock("F550VREP")   // Verifica se trabalha com reposicao variavel
Local nSldCx	:= Iif(SET->(FieldPos('ET_SALANT')) > 0, SET->ET_SALANT, 0)
Local lF570SdCx := ExistBlock("F570SDCX")
Local lF570Rec  := ExistBlock("F570REC")
Local cQuery      := ""
Local cAliasTmp   := "" 
Local cSEUFil		:= ""

//******************************
// atualiza o saldo para todos *
// os movimentos do caixinha.  *
//******************************/
Local lAtuAll	:=ExistCpo('SX1','FIA570    03',1,,.F.) .and. MV_PAR03==2   
Local cAliasWrk := ""
Local lRegIni   := .t. // Identifica primeiro registro da tabela    
Local nX := 1
Local nTotDev := 0
Private lFxMultSld := FindFunction( "FXMultSld" ) .AND. FXMultSld()

//Posiciona-se no caixinha
dbSelectArea("SET")
dbSetOrder(1)
dbSeek( xFilial()+cCaixa)
dUltRep:= SET->ET_ULTREP

//Retorna a sequencia atual do caixinha
cSeqCxa := Fa570SeqAtu( cCaixa)

If lFxMultSld	
	//zera todas os Movimentos de Saldo do Caixinha
	#IFDEF TOP
		cQuery := " UPDATE "+ RetSQLName( "FIJ" ) 
		cQuery += " SET FIJ_SALDO = 0 "
		cQuery += " WHERE "
		cQuery += "FIJ_FILIAL = '" + xFilial( "FIJ" ) + "' AND "
		cQuery += "FIJ_CODCX = '" + cCaixa + "' AND "      
		
		If !lAtuAll
			cQuery +=  "FIJ_DATA >= '" + DtoS(dUltRep) + "' AND "
		EndIf
		
		cQuery += "D_E_L_E_T_ = ' ' "
		TCSQLExec( cQuery )
		dbSelectArea("FIJ")
	#ELSE
		DbSelectArea("FIJ")
		DbSetOrder(1)
		DbSeek(xFilial("FIJ"))
		
		While FIJ->(!Eof()) .and. xFilial("FIJ")==FIJ->FIJ_FILIAL
			If cCaixa==FIJ->FIJ_CODCX .and. lAtuAll
				RecLock( "FIJ", .F.)
				FIJ->FIJ_SALDO := 0
				MsUnlock()
			ElseIf cCaixa==FIJ->FIJ_CODCX .and. FIJ->FIJ_DATA>=SET->ET_ULTREP
				RecLock( "FIJ", .F.)
				FIJ->FIJ_SALDO := 0
				MsUnlock()
			EndIf
			
			FIJ->(DbSkip())
		EndDo
	#ENDIF
EndIf

If lAtuAll .and. lFxMultSld
	#IFDEF TOP
		If Type("Aselfil") <> "A"
			aSelFil := {XFILIAL("SEU",cFilAnt)}		
		Endif
		
		For nX := 1 To Len(aSelFil)
			cSEUFil += "'" + IIf( lFWCodFil, FWxFilial("SEU",aSelFil[nX] ), aSelFil[nX] ) + "',"
		Next Nx
		
		cSEUFil := SubStr(cSEUFil,1,Len(cSEUFil)-1)
		
		cQuery := " SELECT EU_FILIAL, EU_TIPO, EU_DTDIGIT, EU_CAIXA, EU_SEQCXA, EU_NROADIA, EU_VALOR, R_E_C_N_O_ "
		cQuery += " FROM " + RetSqlName( "SEU" ) + " 
		cQuery += " WHERE EU_FILIAL IN ("+cSEUFil+") "
		cQuery += " AND EU_CAIXA = '"+cCaixa+"' "
		cQuery += " AND EU_SEQCXA < '"+cSeqCxa+"' "
		cQuery += "   AND D_E_L_E_T_ <> '*' "	
		cQuery += " ORDER BY EU_SEQCXA, R_E_C_N_O_ "
		cQuery := ChangeQuery(cQuery)
		
		cAliasWrk := GetNextAlias()
		dbUseArea(.T., "TOPCONN", TcGenQry(,,cQuery), cAliasWrk, .T., .T.)
		cAliasTmp := cAliasWrk
	#ELSE
		cAliasWrk := "TMPSEU"
		ChkFile("SEU",.F.,cAliasWrk)
		
		If mv_par04 == 1 .and. !Empty(xFilial("SEU"))
			cQuery := "EU_FILIAL >= '" + mv_par05 + "' .AND. EU_FILIAL <= '" + mv_par06 + "' .AND. "
		Else
			cSEUFil := IIf( lFWCodFil, FWxFilial("SEU"), xFilial("SEU") )
			cQuery := "EU_FILIAL = '" + cSEUFil + "' .AND. "		
		EndIf
		
		cQuery += "EU_CAIXA = '" + cCaixa + "' .AND. "
		cQuery += "EU_SEQCXA < '" + cSeqCxa + "'"
	   
		dbSelectArea("SEU")
		dbSetOrder(1)
		
		cIndexSEU := SEU->(IndexKey()) 
		cArqTrab	 := CriaTrab(,.F.)
		IndRegua(cAliasWrk,cArqTrab,cIndexSEU,, cQuery ,STR0001)
		nIndexSEU :=RetIndex("SEU","TMPSEU")
		
		cAliasTmp := cAliasWrk
		dbSetIndex(cArqTrab+OrdBagExt())
		dbSetorder(nIndexSEU)
		dbGoTop()           
	#ENDIF
	
	While (cAliasTmp)->(!Eof())
		If (cAliasTmp)->EU_TIPO == "10" .or. (cAliasTmp)->EU_TIPO == "92"
			//Cria saldo inicial de reposicao   
			If lRepCxV
				If lRegIni
					AtuSalCxa( cCaixa, IIf(cAliasTmp == "TMPSEU",(cAliasTmp)->EU_DTDIGIT,StoD((cAliasTmp)->EU_DTDIGIT)) , (cAliasTmp)->EU_VALOR, .T. )
				Else 
					AtuSalCxa( cCaixa, IIf(cAliasTmp == "TMPSEU",(cAliasTmp)->EU_DTDIGIT,StoD((cAliasTmp)->EU_DTDIGIT)) , (cAliasTmp)->EU_VALOR, .F. )
				EndIf
			Else
				AtuSalCxa( cCaixa, IIf(cAliasTmp == "TMPSEU",(cAliasTmp)->EU_DTDIGIT,StoD((cAliasTmp)->EU_DTDIGIT)) , SET->ET_VALOR , .T. )
			EndIf
			
			lRegIni := .f.
			(cAliasTmp)->(dbSkip())
			Loop
		ElseIf (cAliasTmp)->EU_TIPO == "11"
			//Zera Saldo do Caixinha
			AtuSalCxa( cCaixa, IIf(cAliasTmp == "TMPSEU",(cAliasTmp)->EU_DTDIGIT,StoD((cAliasTmp)->EU_DTDIGIT)), 0 , .T. )
			(cAliasTmp)->(dbSkip())
			Loop
		ElseIf (cAliasTmp)->EU_TIPO == "00" .AND. !Empty((cAliasTmp)->EU_NROADIA)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o tipo for despesa e representar prestacao de contas³
			//³de adiantamento, devo ignorar pois neste caso somente  ³
			//³os movimentos do tipo 01(Adiantamento)  e 02(devolucao ³
			//³de adiantamento devem ser considerados.                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			(cAliasTmp)->(dbSkip())
			Loop
		ElseIf (cAliasTmp)->EU_TIPO == "02"
			//Reposicao de saldo do adiantamento
			aArea:=GetArea()
			SEU->(DbSetOrder(1))
			
			If SEU->(DbSeek(xFilial()+ (cAliasTmp)->EU_NROADIA)) .And. SEU->EU_TIPO $ "01|00" 
				AtuSalCxa( cCaixa, IIf(cAliasTmp == "TMPSEU",(cAliasTmp)->EU_DTDIGIT,StoD((cAliasTmp)->EU_DTDIGIT)) , (cAliasTmp)->EU_VALOR )
			EndIf
			
			RestArea(aArea)
			(cAliasTmp)->(dbSkip())
			Loop
		ElseIf (cAliasTmp)->EU_TIPO>="90"			
			//Reposicoes canceladas, aguardando autorizacao, cheques aguardando compensacao etc.                           
			(cAliasTmp)->(dbSkip())
			Loop
		Endif
		
		// Despesas ou adiantamento *
		AtuSalCxa( cCaixa, IIf(cAliasTmp == "TMPSEU",(cAliasTmp)->EU_DTDIGIT,StoD((cAliasTmp)->EU_DTDIGIT)) , (cAliasTmp)->EU_VALOR*(-1) )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Aqui estao sendo somados   :                           ³
		//³- Gastos/despesas em aberto (tipo 00)                  ³
		//³- Adiantamentos fechados/rendidos (tipo 01)            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		(cAliasTmp)->(dbSkip())
	EndDo
	
	If Select(cAliasTmp)>0
		(cAliasTmp)->(dbclosearea())
	Endif	
EndIf

#IFDEF TOP
	If Type("Aselfil") <> "A"
		aSelFil := {XFILIAL("SEU",cFilAnt)}		
	Endif
	
	If Empty(cSEUFIL)
		For nX := 1 To Len(aSelFil)
			cSEUFil += "'" + IIf( lFWCodFil, FWxFilial("SEU",aSelFil[nX] ), aSelFil[nX] ) + "',"
		Next Nx
		
		cSEUFil := SubStr(cSEUFil,1,Len(cSEUFil)-1)
	EndIf
	
	cQuery := " SELECT EU_FILIAL, EU_TIPO, EU_DTDIGIT, EU_CAIXA, EU_SEQCXA, EU_NROADIA, EU_VALOR, EU_BAIXA, EU_STATUS, R_E_C_N_O_ "
	cQuery += " FROM " + RetSqlName( "SEU" ) + " 
	cQuery += " WHERE EU_FILIAL IN ("+cSEUFil+") "
	cQuery += " AND EU_CAIXA = '"+cCaixa+"' "
	cQuery += " AND EU_SEQCXA = '"+cSeqCxa+"' "
	cQuery += "   AND D_E_L_E_T_ <> '*' "	
	cQuery += " ORDER BY R_E_C_N_O_ "
	
	cQuery := ChangeQuery(cQuery)
	cAliasWrk := GetNextAlias()
	dbUseArea(.T., "TOPCONN", TcGenQry(,,cQuery), cAliasWrk, .T., .T.)
	cAliasTmp := cAliasWrk
#ELSE
	cAliasWrk := "TMPSEU"
	ChkFile("SEU",.F.,cAliasWrk)
			
	If mv_par04 == 1 .and. !Empty(xFilial("SEU"))
		cQuery := "EU_FILIAL >= '" + mv_par05 + "' .AND. EU_FILIAL <= '" + mv_par06 + "' .AND. "
	Else
		cSEUFil := IIf( lFWCodFil, FWxFilial("SEU"), xFilial("SEU") )
		cQuery := "EU_FILIAL = '" + cSEUFil + "' .AND. "		
	EndIf
	
	cQuery += "EU_CAIXA = '" + cCaixa + "' .AND. "
	cQuery += "EU_SEQCXA = '" + cSeqCxa + "'"
   
	dbSelectArea("SEU")
	dbSetOrder(1)
	cIndexSEU := SEU->(IndexKey()) 
	cArqTrab	 := CriaTrab(,.F.)
	IndRegua(cAliasWrk,cArqTrab,cIndexSEU,, cQuery ,STR0001) 
	nIndexSEU :=RetIndex("SEU","TMPSEU")
	
	cAliasTmp := cAliasWrk	
	dbSetIndex(cArqTrab+OrdBagExt())
	dbSetorder(nIndexSEU)
	dbGoTop()           
#ENDIF	

While (cAliasTmp)->(!Eof())
	//Ponto de entrada para desconsiderar alguns movimentos para a recomposicao do saldo
	If lF570SdCx
		If ExecBlock("F570SDCX",.F.,.F.)
			(cAliasTmp)->(dbSkip())
			Loop
		Endif		
	Endif
	
	If (cAliasTmp)->EU_TIPO == "10" .or. (cAliasTmp)->EU_TIPO == "92"		
		If lRepCxV //Reposicao incial da ultima sequencia (abertura)
			nTotRep := (cAliasTmp)->EU_VALOR
			
			If lF570Rec
				nTotRep:=ExecBlock( "F570REC", .f., .f., { (cAliasTmp)->EU_VALOR, SET->ET_SALANT, SET->ET_VALOR } )
			EndIf
			
			If lFxMultSld
				//Cria saldo inicial de reposicao
				AtuSalCxa( cCaixa, IIf(cAliasTmp == "TMPSEU",(cAliasTmp)->EU_DTDIGIT,StoD((cAliasTmp)->EU_DTDIGIT)) , nTotRep + SET->ET_SALANT, .T. )
			EndIf 
		Else
			nTotRep := (cAliasTmp)->EU_VALOR //(a sequencia comeca sempre com o valor total do caixinha)
			
			If lF570Rec
				nTotRep:=ExecBlock( "F570REC", .f., .f., { (cAliasTmp)->EU_VALOR, SET->ET_SALANT, SET->ET_VALOR } )
			EndIf
			
			If lFxMultSld
				//Cria saldo inicial de reposicao
				AtuSalCxa( cCaixa, SET->ET_ULTREP , nTotRep + SET->ET_SALANT , .T. )
			EndIf
		EndIf
		
		nSldCx += nTotRep 
		(cAliasTmp)->(dbSkip())
		Loop
	ElseIf (cAliasTmp)->EU_TIPO == "11"
		If lFxMultSld
			//Zera Saldo do Caixinha
			AtuSalCxa( cCaixa, IIf(cAliasTmp == "TMPSEU",(cAliasTmp)->EU_DTDIGIT,StoD((cAliasTmp)->EU_DTDIGIT)), 0 , .T. )
		EndIf
				
		//fechou-se a sequencia (caixa fechado, pois esta eh a ultimia sequencia). Saldo zero.
		nTotRep  := 0      
		nTotComp := 0
		Exit
	ElseIf (cAliasTmp)->EU_TIPO == "00" .AND. !Empty((cAliasTmp)->EU_NROADIA)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se o tipo for despesa e representar prestacao de contas³
		//³de adiantamento, devo ignorar pois neste caso somente  ³
		//³os movimentos do tipo 01(Adiantamento)  e 02(devolucao ³
		//³de adiantamento devem ser considerados.                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		(cAliasTmp)->(dbSkip())
		Loop
	ElseIf (cAliasTmp)->EU_TIPO == "02"
		SEU->(dbSetOrder(1))
		
		If SEU->(dbSeek(xFilial("SEU")+(cAliasTmp)->EU_NROADIA)) .And. SEU->EU_TIPO $ "01|00" 
			If lFxMultSld			
				//Reposicao de saldo do adiantamento
				AtuSalCxa( cCaixa, IIf(cAliasTmp == "TMPSEU",(cAliasTmp)->EU_DTDIGIT,StoD((cAliasTmp)->EU_DTDIGIT)), (cAliasTmp)->EU_VALOR )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Se o tipo for devolucao de adiantamento, o mesmo foi   ³
				//³rendido/baixado, logo considero o quanto foi devolvido ³
				//³como reposicao para o caixinha. Desconto do total de   ³
				//³comprovantes (pois considerei o adiantamento inicial)  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nTotComp -= (cAliasTmp)->EU_VALOR
			ElseIf cPaisLoc <> "BRA"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Se o tipo for devolucao de adiantamento, o mesmo foi   ³
				//³rendido/baixado, logo considero o quanto foi devolvido ³
				//³como reposicao para o caixinha. Desconto do total de   ³
				//³comprovantes (pois considerei o adiantamento inicial)  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nTotComp -= (cAliasTmp)->EU_VALOR				
			EndIf
		ElseIf !Empty((cAliasTmp)->EU_NROADIA) .And. !Empty((cAliasTmp)->EU_BAIXA) .And. AllTrim((cAliasTmp)->EU_STATUS) == "03" 
			nSldCx += (cAliasTmp)->EU_VALOR //soma o valor do cancel dev ao caixa
			//cancelamento de despesas ou adiantamento 
			AtuSalCxa( cCaixa, IIf(cAliasTmp == "TMPSEU",(cAliasTmp)->EU_DTDIGIT,StoD((cAliasTmp)->EU_DTDIGIT)) , (cAliasTmp)->EU_VALOR)
		EndIf
		
		(cAliasTmp)->(dbSkip())
		Loop
	ElseIf (cAliasTmp)->EU_TIPO>="90"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Reposicoes canceladas, aguardando autorizacao, cheques ³
		//³aguardando compensacao etc.                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		(cAliasTmp)->(dbSkip())
		Loop
	Endif
	
	If lFxMultSld
		//Despesas ou adiantamento
		AtuSalCxa( cCaixa, IIf(cAliasTmp == "TMPSEU",(cAliasTmp)->EU_DTDIGIT,StoD((cAliasTmp)->EU_DTDIGIT)) , (cAliasTmp)->EU_VALOR*(-1) )
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Aqui estao sendo somados   :                           ³
	//³- Gastos/despesas em aberto (tipo 00)                  ³
	//³- Adiantamentos fechados/rendidos (tipo 01)            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	nTotComp += (cAliasTmp)->EU_VALOR 
	
	//Ponto de entrada F570CAL
	//Ponto de entrada utilizado para tratamentos diferenciados do calculo
	//do saldo do caixinha
	
	If lF570Cal
		nTotComp := ExecBlock("F570CAL",.F.,.F.,{nTotComp})
	Endif
	
	(cAliasTmp)->(dbSkip())
EndDo                   

//Ponto de entrada utilizado para tratamentos diferenciados do calculo
//do saldo do caixinha
If ExistBlock("FA570SCX")
	nTotComp := ExecBlock("FA570SCX",.F.,.F.,{nTotComp})
Endif                                   

nSldCx -= nTotComp

If Select(cAliasTmp)>0
	(cAliasTmp)->(dbclosearea())
Endif

Return nSldCx


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Fa570SeqAtu³ Autor ³ Leonardo Ruben        ³ Data ³03/07/01³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a sequencia atual do caixinha                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFIN                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fa570SeqAtu( cCaixa)
Local cSeqAtu := ""
Local cFilSEU := ""
Local aAreaSEU 	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona-se no ultimo registro da ultima sequencia          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SEU")
aAreaSEU := SEU->(GetArea())
dbSetOrder(5)  // FILIAL+CAIXA+SEQCXA+NUMERO
DbSeek(xFilial()+cCaixa+"999999",.T.)
If !Found()
	dbSkip(-1)
EndIf                        
If Bof() .or. cCaixa <> EU_CAIXA  // nao ha registros para esse caixinha
	cSeqAtu := "000001"
Else
	If ExistBlock("FA550VERIF",.T.) .And. Fa550Verif()
		cFilSEU:=xFilial("SEU")
		While SEU->EU_TIPO>="90" .And. SEU->EU_FILIAL==cFilSEU .And. SEU->EU_CAIXA==cCaixa .And. !SEU->(Bof())
			SEU->(DbSkip(-1))
		Enddo
	Endif
	cSeqAtu := EU_SEQCXA
EndIf

SEU->(RestArea(aAreaSEU))

Return cSeqAtu

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Fa570AtuSld³ Autor ³ Leonardo Ruben        ³ Data ³19/06/00³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o valor do saldo do caixinha                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA570                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fa570AtuSld(cCaixa)
Local nSaldo
Local aArea := GetArea()

nSaldo := Fa570Comp(cCaixa)

RestArea(aArea)
Return nSaldo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³F570VldFor ºAutor  ³Clovis Magenta     º Data ³  08/12/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função de validação dos campos EU_FORNECE e EU_LOJA no SX3 º±±
±±º          ³ // nopc = 1 --> fornecedor											  º±±
±±º          ³ // nopc = 2 --> loja                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function F570VldFor(nOpc)
Local lOk := .T.
Local nPosForn := 0
Local nPosLoja := 0
Local lIsGetD  := Type("aHeader")=="A"
Local cValor	:= &(Readvar())

DEFAULT nOpc := 1

If lIsGetD
	nPosForn := aScan(aHeader,{|x| Alltrim(x[2])=="EU_FORNECE"})
	nPosLoja := aScan(aHeader,{|x| Alltrim(x[2])=="EU_LOJA"})
	
	If nOpc == 1
		lOk := IIF(!EMPTY(aCols[n][nPosLoja]), (Vazio() .or. ExistCpo('SA2', cValor+aCols[n][nPosLoja])),.T.)
	Else
		lOk := IIF(!EMPTY(aCols[n][nPosForn]), ExistCpo('SA2', aCols[n][nPosForn]+cValor),.T.)
	Endif
	
Else

	If nOpc == 1
			lOk := IIF(!EMPTY(M->EU_LOJA), (Vazio() .or. ExistCpo('SA2', M->EU_FORNECE+M->EU_LOJA)), (Vazio() .OR. ExistCpo('SA2', M->EU_FORNECE)) )
	Else
		lOk := IIF(!EMPTY(M->EU_FORNECE),ExistCpo('SA2', M->EU_FORNECE+M->EU_LOJA),.T.)	
	Endif

Endif

Return lOk

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX1 ºAutor  ³Karen Honda     º Data ³  19/07/2013     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ AjustaSX1 para criar o novo Pergunte de seleção de filiais º±±
±±º          ³ para o processamento dos lancamentos em outras filiais     º±±
±±º          ³ quando a Tabela SET for compartilhada e SEU exclusiva      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINA570                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AjustaSX1()
Local i,j
Local aHelpEng:= aHelpSpa := aHelpPor := {}
Local nTamFilial := FWSizeFilial(cEmpAnt)
Local aEstrut:= { ;
	"X1_GRUPO"  ,"X1_ORDEM"  ,"X1_PERGUNT","X1_PERSPA" ,"X1_PERENG",;
	"X1_VARIAVL","X1_TIPO"   ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL","X1_GSC"    ,"X1_VALID"  ,;
	"X1_VAR01"  ,"X1_DEF01"  ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01" ,;
	"X1_VAR02"  ,"X1_DEF02"  ,"X1_DEFSPA2","X1_DEFENG2","X1_CNT02" ,;
	"X1_VAR03"  ,"X1_DEF03"  ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03" ,;
	"X1_VAR04"  ,"X1_DEF04"  ,"X1_DEFSPA4","X1_DEFENG4","X1_CNT04" ,;
	"X1_VAR05"  ,"X1_DEF05"  ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05" ,;
	"X1_F3"     ,"X1_GRPSXG","X1_PYME","X1_HELP","X1_PICTURE"}
Local aSx1 := {}

aAdd(aSx1, {"FIA570    ","04","Cons.lancam. outras filiais?","","",;
			"MV_CH4","N",1,0,2,"C","",;
			"mv_par04","Sim","Si","Yes","",;
			"","Nao","No","No","",;
			"","","","","",;
			"","","","","",;
			"","","","","",;
			"","","S","",""})
			
#IFNDEF TOP
	aAdd(aSx1, {"FIA570    ","05","Filial De ?","","",;
			"MV_CH5","C",nTamFilial,0,0,"G","",;
			"mv_par05","","","","",;
			"","","","","",;
			"","","","","",;
			"","","","","",;
			"","","","","",;
			"SM0","033","S","",""})

	aAdd(aSx1, {"FIA570    ","06","Filial Ate ?","","",;
			"MV_CH6","C",nTamFilial,0,0,"G","",;
			"mv_par06","","","","ZZ",;
			"","","","","",;
			"","","","","",;
			"","","","","",;
			"","","","","",;
			"SM0","033","S","",""})
#ENDIF
			

ProcRegua(Len(aSX1))

dbSelectArea("SX1")
dbSetOrder(1)
For i:= 1 To Len(aSX1)
	If !Empty(aSX1[i][1])
		If !dbSeek(PadR(aSX1[i,1],10)+aSX1[i,2])
			RecLock("SX1",.T.)
			
			For j:=1 To Len(aSX1[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX1[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
		EndIf
	EndIf
Next i

AADD(aHelpPor,'Indica se o recálculo irá considerar ')
AADD(aHelpPor,'os lançamentos de outras filiais ')
AADD(aHelpPor,'caso o tipo de compartilhamento da ')
AADD(aHelpPor,'tabela seja excluisvo e o caixa ')
AADD(aHelpPor,'compartilhado. ')
PutSX1Help("P.FIA57004.",aHelpPor,aHelpEng,aHelpSpa)


Return