#Include "Ctba500.Ch"
#Include "PROTHEUS.Ch"

//STATIC __cArq1		:= ""
//STATIC __cArq2		:= ""

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CTBA500  ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 29/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Lan‡amentos Cont beis Off-Line TXT             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CTBA500()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGACTB                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBA500()

Local aSays 	:= {}
Local aButtons	:= {}
Local dDataSalv := dDataBase
Local nOpca 	:= 0     

Private cCadastro := OemToAnsi(OemtoAnsi(STR0001))  //"Contabiliza‡„o de Arquivos TXT"
Private lAtureg:= .T.        
Private lUsu:= .T.        

// Inicializa as variaveis staticas da contabilização
If FindFunction("CLEARCX105")
	ClearCx105()
Endif

// Ponto de Entrada executado ao acessar rotina
IF ExistBlock("CTB500USU") 
	lUsu := ExecBlock( "CTB500USU", .F. , .F. ) 
	If !lUsu 
		Return
	EndIf
Endif
          

//Ponto de entrada provisorio ate correção do Remote. BOPS 00000138556
If ExistBlock("CT500REG")
	lAtureg:=ExecBlock("CT500REG",.F.,.F.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01 // Mostra Lan‡amentos Cont beis                     ³
//³ mv_par02 // Aglutina Lan‡amentos Cont beis                   ³
//³ mv_par03 // Arquivo a ser importado                          ³
//³ mv_par04 // Numero do Lote                                   ³
//³ mv_par05 // Quebra Linha em Doc.							 ³
//³ mv_par06 // Tamanho da linha	 							 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSx1()
Pergunte("CTB500",.f.)

AADD(aSays,OemToAnsi( STR0002 ) )
AADD(aSays,OemToAnsi( STR0003 ) )

AADD(aButtons, { 5,.T.,{|| Pergunte("CTB500",.T. ) } } )
AADD(aButtons, { 1,.T.,{|| nOpca:= 1, If( CTBOk(), FechaBatch(), nOpca:=0 ) }} )
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )
	
IF nOpca == 1

	CtbIniLan()

	If FindFunction("CTBSERIALI")
		While !CTBSerialI("CTBPROC","ON")
		EndDo
	EndIf

	Processa({|lEnd| Ctb500Proc()})
	If FindFunction("CTBSERIALI")
		CTBSerialF("CTBPROC","ON")
	EndIf
	
	//FINALIZA E APAGA ARQUIVO TMP NO BANCO
	CtbFinLan()

	
Endif

dDataBase := dDataSalv
// Inicializa as variaveis staticas da contabilização
If FindFunction("CLEARCX105")
	ClearCx105()
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CTB500Proc³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 29.01.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processamento do lancamento contabil TXT                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CTB500Proc()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Ctb500Proc()

Local cLote			:= CriaVar("CT2_LOTE")
Local cArquivo  
Local cPadrao
Local lHead			:= .F.					// Ja montou o cabecalho?
Local lPadrao
Local lAglut
Local nTotal		:=0
Local nHdlPrv		:=0
Local nBytes		:=0
Local nHdlImp
Local nTamArq
Local nTamLinha		:= Iif(Empty(mv_par06),512,mv_par06)
Local cMensagem		:= ""
Local cCRLF			:= CHR(13)+CHR(10)
Local ExCT500Lin 	:= ExistBlock("CT500Lin")
Local lCT500Lin 	:=.T.
Local lContinua	:= .T.
Local lCTB500VLD	:= ExistBlock("CTB500VLD")
Local lVldRecOri	:= (If(mv_par07 == 1, .T., .F.))
Local lInConsist  := .F.   // inconsitencia
Local aRecnos     := {}

PRIVATE xBuffer := Space( nTamLinha )
Private aRotina := {	{ "","" , 0 , 1},;
						{ "","" , 0 , 2 },;
						{ "","" , 0 , 3 },;
						{ "","" , 0 , 4 } }
Private Inclui := .T.

cMensagem	:= STR0004			// "ERRO DE LEITURA"
cMensagem	+= cCRLF 
cMensagem	+= cCRLF 
cMensagem	+= STR0005 + ": "	// "Verifique"
cMensagem	+= cCRLF 
cmensagem	+= STR0006			// "a estrutura do arquivo TXT"
cMensagem	+= " - " + ALLTRIM( MV_PAR03 ) + " - "
cMensagem	+= cCRLF 
cMensagem	+= STR0007			// "os parâmetros informados"

If Empty(mv_par03)
	Help(" ",1,"NOFLEIMPOR")
	Return
End	

If lCTB500VLD
	lContinua := ExecBlock("CTB500VLD",.F.,.F.)
Endif

If lContinua .and. lVldRecOri
    // SELECIONA LANCAMENTOS COM ESTA CARACTERISTICA DE CT5_RECORI PREENCHIDO 
	//CONOUT("Inicio da gravação array: "+ time())    
	//CT500Recno(@lInConsist)
	//                 Lacto Pad       Tabela Orig              Recno                        Linha txt   Erro -> 1 recno não existe na tabela origem
	//		                                                                                                    -> 2 Lancto padrao Não existe
	//aadd( aRecnos, { cLP_Buffer+" "+ RetSqlName(cTABORI)+" "+ Alltrim(Str(  nTABREC))+" "+ Str(nLinha)+" 1 " })
	CT500RecnA(@lInConsist, @aRecnos)
 	//CONOUT("Final da gravação array: "+ time())
	If lInConsist .and. Len(aRecnos) > 0
		If MsgYesNo("Existem recnos no Txt que não existem nas respectivas tabelas, deseja imprimir o relatorio de erros?")
			Ct500Out(@aRecnos)
		EndIf
		lContinua := .F.
	Endif
	aSize(aRecnos,0)
Endif

If lContinua
	nHdlImp:=FOpen(Mv_Par03,64)
	If nHdlImp == -1
		Help(" ",1,"NOFLEIMPOR")
		Return
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o N£mero do Lote                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cLote := mv_par04
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ P.E. Manipula numero do Lote                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("CT500LOT")
		cLote := ExecBlock("CT500LOT",.F.,.F.,cLote)
	Endif

	If Empty(cLote)
		Help(" ",1,"NOCT210LOT")
		Return
	EndIf

	//conout("Inicio Processamento --> "+time())
	nTamArq:=FSeek(nHdlImp,0,2)
	FSeek(nHdlImp,0,0)
	ProcRegua(nTamArq)
	If ExCT500Lin
		lCT500Lin:=ExecBlock("CT500Lin",.F.,.F.)
	EndIf

	While nBytes < nTamArq
	   If lAtureg
			IncProc()
		EndIf
		xBuffer	:= Space(nTamLinha)
		FREAD(nHdlImp,@xBuffer,nTamLinha)

		If lCT500Lin .and. Len(xBuffer) == nTamLinha .and. !SubStr(xBuffer, Len(xBuffer)-1, 2) $ cCRLF
			MsgStop( cMensagem , OEMTOANSI(STR0001) )	//"Contabiliza‡„o de Arquivos TXT"
			lHead := .F.
			Exit
		EndIf

		cPadrao	:= SubStr(xBuffer,1,3)
		lPadrao	:= VerPadrao(cPadrao)
		IF lPadrao
			IF !lHead
				lHead := .T.
				nHdlPrv:=HeadProva(cLote,"CTBA500",Substr(cUsuario,7,6),@cArquivo)
			Endif

			nTotal += DetProva(nHdlPrv,cPadrao,"CTBA500",cLote)

			If mv_par05 == 1			// Cada linha contabilizada sera um documento
				RodaProva(nHdlPrv,nTotal)

				If ExistBlock("CT500PRV")
					ExecBlock("CT500PRV",.F.,.F.,{nTotal})
				Endif

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Envia para Lan‡amento Cont bil                      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lDigita	:=IIF(mv_par01==1,.T.,.F.)
				lAglut 	:=IIF(mv_par02==1,.T.,.F.)
				cA100Incl(cArquivo,nHdlPrv,3,cLote,lDigita,lAglut)

				lHead	:= .F.
				If ExistBlock("CT500ARQ")
					ExecBlock("CT500ARQ",.F.,.F.)
				Endif

			EndIf
		EndIf
		nBytes+=nTamLinha
	EndDo

	FClose(nHdlImp)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava Rodape                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lHead
		RodaProva(nHdlPrv,nTotal)

		If ExistBlock("CT500PRV")
			ExecBlock("CT500PRV",.F.,.F.,{nTotal})
		Endif
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Envia para Lan‡amento Cont bil                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lDigita := IIF(mv_par01==1,.T.,.F.)
		lAglut  := IIF(mv_par02==1,.T.,.F.) 
	//	conout("vai chamar ca100incl --> "+time())
		cA100Incl(cArquivo,nHdlPrv,3,cLote,lDigita,lAglut)
	//	conout("terminou"+time())
	Endif

Endif

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CT500Recno  ³ Autor ³                   ³ Data ³  09/01/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida se o recno do alias gravado no Txt existe na tabela ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CTBA500()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGACTB                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
/*
Function CT500Recno(lInConsist)
Local nBytes		:=0
Local nHdlImp
Local nTamArq
Local nTamLinha		:= Iif(Empty(mv_par06),512,mv_par06)
Local lContinua		:= .T.
Local lCTB500VLD	:= ExistBlock("CTB500VLD")
Local cQuery		:= ""
Local lVldRecOri	:= .T.   //Criar Parametro SX1
Local cAliasVLD		:= ""
Local aCampos		:= {}
Local cLP_RECORI	:= ""
Local cLP_Buffer	:= ""
Local cFilCT5 		:= xFilial("CT5")
Local cTABORI 		:= ""
Local nTABREC 		:= 0
Local nLinha		:= 0

PRIVATE xBuffer := Space( nTamLinha )
Private aRotina := {	{ "","" , 0 , 1},;
						{ "","" , 0 , 2 },;
						{ "","" , 0 , 3 },;
						{ "","" , 0 , 4 } }
Private Inclui := .T.

Default lInConsist = .F.
//    SELECIONA LANÇAMENTOS COM ESTA CARACTERISTICA DE CT5_RECORI PREENCHIDO

cQuery := "SELECT CT5_LANPAD FROM "+RetSqlName("CT5")
cQuery += " WHERE CT5_FILIAL = '"+xFilial('CT5')+"' AND "
cQuery += " CT5_RECORI != ' ' AND D_E_L_E_T_ = ' ' "

cAliasVLD := Criatrab(,.F.)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasVLD,.T.,.F.)

While (cAliasVLD)->(!EOF())
	cLP_RECORI += (cAliasVLD)->(CT5_LANPAD)
	cLP_RECORI += "|"
	(cAliasVLD)->(dbSkip())
EndDo
(cAliasVLD)->(dbCloseArea())

If !Empty(cLP_RECORI)
//    ***************************************
//     TRATAMENTO PARA CHAMADA DE PROCEDURE *
//    ***************************************
	__cArq1 := CriaTrab(, .F. )
	__cArq2 := CriaTrab(, .F. )
	aAdd(aCampos,{"LANPAD", "C", TamSx3("CT5_LANPAD")[1],0 } )
	aAdd(aCampos,{"TABORI", "C", 8,0 } )
	aAdd(aCampos,{"RECORI", "N", 10,0 } )
	aAdd(aCampos,{"LINHA", "N", 5,0 } )
	aAdd(aCampos,{"ERRO", "C", 1,0 } )
	MsCreate( __cArq1, aCampos, "TOPCONN" )

//    ****************************************
//	  // Validação das linhas do arquivo	//
//    ****************************************
	nHdlImp:=FOpen(Mv_Par03,64)
	nTamArq:=FSeek(nHdlImp,0,2)
	FSeek(nHdlImp,0,0)
	dbUseArea(.T., "TOPCONN",__cArq1,__cArq2,.F.,.F.)
	
	While nBytes < nTamArq
		xBuffer	:= Space(nTamLinha)
		FREAD(nHdlImp,@xBuffer,nTamLinha)
		cLP_Buffer := SubStr(xBuffer,1,3)
		nLinha++
		If ( cLP_Buffer $ cLP_RECORI )
			cErro := ' '
			dbSelectArea("CT5")
			dbSetOrder(1)
			MsSeek(cFilCT5+cLP_Buffer)
			cTABORI := &(CT5->CT5_TABORI)
			nTABREC := Val(&(CT5->CT5_RECORI))
			(CTABORI)->(dbGoto(nTABREC))
			If (CTABORI)->(Eof())
				lInConsist := .T.
				cErro := 'S'
			endif
			
//			If cErro := 'S'
				RecLock(__cArq2,.T.)
				LANPAD 	:= cLP_Buffer
				TABORI	:= RetSqlName(cTABORI)
				RECORI	:= nTABREC
				LINHA	   := nLinha
				ERRO     := cErro
				msUnlock()
//			Endif
		Endif
		nBytes+=nTamLinha
	EndDo

	TcDelFile(__cArq1)
//    ****************************************
//    * FIM TRATAMENTO P/ CHAMADA  PROCEDURE *
//    ****************************************
Endif	
Return
*/

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CT500RecnA ³ Autor ³                     ³ Data ³ 09/01/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida se o recno do alias gravado no Txt existe na tabela ³±±
±±³          ³ Caso nao exista grava em array para imprimir no final      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CTBA500()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGACTB                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function CT500RecnA(lInConsist, aRecnos)
Local nBytes		:=0
Local nHdlImp
Local nTamArq
Local nTamLinha		:= Iif(Empty(mv_par06),512,mv_par06)
Local lContinua		:= .T.
Local lCTB500VLD	:= ExistBlock("CTB500VLD")
Local cQuery		:= ""
Local lVldRecOri	:= .T.   //Criar Parametro SX1
Local cAliasVLD		:= ""
Local aCampos		:= {}
Local cLP_RECORI	:= ""
Local cLP_Buffer	:= ""
Local cFilCT5 		:= xFilial("CT5")
Local cTABORI 		:= ""
Local nTABREC 		:= 0
Local nLinha		:= 0
Local nLinhaAux   := 0

PRIVATE xBuffer := Space( nTamLinha )
Private aRotina := {	{ "","" , 0 , 1},;
						{ "","" , 0 , 2 },;
						{ "","" , 0 , 3 },;
						{ "","" , 0 , 4 } }
Private Inclui := .T.

Default lInConsist = .F.
Default aRecnos := {}

//SELECIONA LANÇAMENTOS COM ESTA CARACTERISTICA DE CT5_RECORI PREENCHIDO

cQuery := "SELECT CT5_LANPAD FROM "+RetSqlName("CT5")
cQuery += " WHERE CT5_FILIAL = '"+xFilial('CT5')+"' AND "
cQuery += " CT5_RECORI != ' ' AND D_E_L_E_T_ = ' ' "

cAliasVLD := Criatrab(,.F.)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasVLD,.T.,.F.)

While (cAliasVLD)->(!EOF())
	cLP_RECORI += (cAliasVLD)->(CT5_LANPAD)
	cLP_RECORI += "|"
	(cAliasVLD)->(dbSkip())
EndDo
(cAliasVLD)->(dbCloseArea())

If !Empty(cLP_RECORI)
//    ****************************************
//	  * Validação das linhas do arquivo		 *
//    ****************************************
	nHdlImp:=FOpen(Mv_Par03,64)
	nTamArq:=FSeek(nHdlImp,0,2)
	FSeek(nHdlImp,0,0)
	
	While nBytes < nTamArq
		cErro := ' '
		xBuffer	:= Space(nTamLinha)
		FREAD(nHdlImp,@xBuffer,nTamLinha)
		cLP_Buffer := SubStr(xBuffer,1,3)
		nLinha++
		If ( cLP_Buffer $ cLP_RECORI )
			dbSelectArea("CT5")
			dbSetOrder(1)
			If MsSeek(cFilCT5+cLP_Buffer)
				cTABORI := ""
				nTABREC := 0
	
				If !Empty(Alltrim(CT5->CT5_TABORI))
					cTABORI := &(CT5->CT5_TABORI)
				EndIf
				
				If !Empty(Alltrim(CT5->CT5_RECORI))
					nTABREC := Val(&(CT5->CT5_RECORI))
				EndIf
    	
				If nTABREC > 0 .And. !Empty(cTABORI)
					(CTABORI)->(dbGoto(nTABREC))
					If (CTABORI)->(Eof())
						lInConsist := .T.
						cErro := 'S'
					endif
				else
					lInConsist := .T.
					cErro := 'S'
				EndIf
			
				If cErro == 'S'

					nLinhaAux ++

					If nLinhaAux <= 50000
//						                1234^678901234^678901234^678901234^678901234^678901234^678901234^678901234^678901234^678901234^67890
//						                          1         2         3         4         5         6         7         8         9
//						                XXX             XXX                      9999999999                   9999999999  
//						                Lacto Pad       Tabela Orig              Recno                        Linha txt   Erro -> recno não existe na tabela origem
//								                                                                                                  -> Lancto padrao Não existe
                        	

						aadd( aRecnos, { "         "+cLP_Buffer+"  "+ RetSqlName(cTABORI)+" "+ Padl(nTABREC,10)+"  "+ Padl(nLinha,10)+"  Recno não existe na tabela origem" })
    	
					else

						MsgAlert("Existem mais de 50.000 linhas com erro. Serão impressos no máximo 50.000 linhas")
						Exit					

					EndIf
					
                EndIf
                
			else

				lInConsist := .T.
				cErro := 'S'

				nLinhaAux ++
				If nLinhaAux <= 50000
					aadd( aRecnos, { "         "+cLP_Buffer+"  "+ RetSqlName(cTABORI)+" "+ Padl(nTABREC,10)+"  "+ Padl(nLinha, 10)+"  Não existe lancto padrao: "+cLP_Buffer })
				else
					MsgAlert("Existem mais de 50.000 linhas com erro. Serão impressos no máximo 50.000 linhas")
					Exit					
				EndIf

			Endif       
		Endif
		nBytes+=nTamLinha
	EndDo
	
Endif	
Return  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ctba500  ºAutor  ³Microsiga           º Data ³       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ct500Out(aTxt)
Local cPict          := ""
Local imprime        := .T.

Private cDesc1       := "Este programa tem como objetivo imprimir relatorio "
Private cDesc2       := "com o RECNOS incosistentes no Processamento."
Private cDesc3       := "RECNOS incosistentes Processamento"
Private titulo       := "RECNOS incosistentes do Processamento"
Private nLin         := 80

Private Cabec1       := "Recnos Inconsistentes"
//              Lacto Pad   tabela orig           Recno    linha do txt  com erro
//					aadd( aRecnos, { "Lcto pad: "+cLP_Buffer+" -Tabela: "+ RetSqlName(cTABORI)+" -Recno: "+ Alltrim(Str(  nTABREC))+" -Linha do txt: "+ Str(nLinha) })
Private Cabec2       :=  "Lacto_Padrao  Tabela      Recno   Linha_Txt  Erro" 
Private aOrd         := {}
Private lEnd         := .F.
Private limite       := 220
Private tamanho      := "M"
Private nomeprog     := "CTBA500" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo        := 10
Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}///"Administracao"
Private nLastKey     := 0
Private cPerg        := "CONOUTR"
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 1
Private wnrel        := "CONOUTR"//+ALLTRIM(cUserName)//Coloque aqui o nome do arquivo usado para impressao em disco
Private nOrdem       := 1
Private cString      := "CT1"

dbSelectArea( "CT1" )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,wnrel,,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",.F.,Tamanho,,.F.)

If nLastKey == 27
	Return
Endif

  SetDefault( aReturn , cString ,,,"M" , 2 ) 

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,10,15)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|lEnd| RnCt500Out(lEnd,WnRel,cString,nOrdem,aTxt)},Titulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RunCtROut º Autor ³ AP6 IDE            º Data ³  17/01/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RnCt500Out(lEnd,WnRel,cString,nOrdem,aTxt)

Local nTxt

dbSelectArea(cString)
dbSetOrder(1)
SetRegua(RecCount())

//AjSX1Fcont( "CTRFCONT" )
//Pergunte("CTRFCONT", .F.)

For nTxt := 1 to Len(aTxt)

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica o cancelamento pelo usuario...                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If lEnd
      @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Impressao do cabecalho do relatorio. . .                            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nLin > 59 // Salto de Página. Neste caso o formulario tem 59 linhas...
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 9
   Endif
	/*               1234^678901234^678901234^678901234^678901234^678901234^678901234^678901234^678901234^678901234^67890
	                          1         2         3         4         5         6         7         8         9
	                 XXX             XXX                      9999999999                   9999999999  1/2
	                 Lacto Pad       Tabela Orig              Recno                        Linha txt   Erro -> 1 recno não existe na tabela origem
			                                                                                                    -> 2 Lancto padrao Não existe*/	
   @nLin,00 PSAY aTxt[nTxt][1]
	nLin := nLin + 1 // Avanca a linha de impressao
Next
              
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³AjustaSx1 º Autor ³ AP6 IDE            º Data ³  12/01/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao para adicionar uma pergunta no processo de Contabili±±
±±º          ³ zação txt, CTBA500.                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function AjustaSX1()
    
Local aArea	:= GetArea()

LOCAL	aHelpPor := {}
LOCAL	aHelpSpa := {}
LOCAL	aHelpEng := {}

// Inclusão de pergunta "Modelo de Cadastro"
SX1->( dbSetOrder( 1 ) )

If !SX1->( dbSeek( PadR( "CTB500", Len( X1_GRUPO ) ) + "07") )

/*/
	PutSx1( cPerg, "12","Processa Filial?","¿Processa Sucursal?","Processa Branch?","mv_chC","N",1,0,1,"C","","","","",;
		"mv_par12","Filial Atual","Sucursal Atual","Actual Branch","","Todas Filiais","Todas Sucursais","All Branchs","","","","","","","","","",,,,".AFI30012.")
/*/	

	PutSx1( PadR( "CTB500", Len( SX1->X1_GRUPO ) ), "07", "Valida Recno Origem ?","Valida Recno Origen ?","Validates Origin Recno ?",;
				"MV_CH7","N",1,0,2,"C","","","","","MV_PAR07","Sim","Si","Yes","","Não","No","No",;
				"","","","","","","","","")

	aAdd( aHelpPor, "Valida se o recno origem do arq .txt ")
	aAdd( aHelpPor, "existe no alias informado na linha do")
	aAdd( aHelpPor, " arquivo txt. Somente informe 'Sim' se") 
	aAdd( aHelpPor, " os Campos CT5_TABORI e CT5_RECORI es-")
	aAdd( aHelpPor, "tiverem preenchidos. Caso escolha 'Sim'")
	aAdd( aHelpPor, " serão validadas no máximo 50.000 li-")
	aAdd( aHelpPor, "nhas do arquivo txt, linhas essas que ")
	aAdd( aHelpPor, "poderão ser  impressas em relatório.")                              
	
	aHelpEng := aHelpSpa := aHelpPor
	PutHelp("P.CTB50007.",aHelpPor,aHelpEng,aHelpSpa)
	
EndIf

RestArea (aArea)

Return
