#INCLUDE "CNTA270.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "ApWizard.CH"
Static Function MenuDef()
Return StaticCall(MATXATU,MENUDEF)

//Situacoes de contrato                                                                                   
#DEFINE DEF_SCANC "01"//Cancelado
#DEFINE DEF_SELAB "02"//Em Elaboracao
#DEFINE DEF_SEMIT "03"//Emitido
#DEFINE DEF_SAPRO "04"//Em Aprovacao
#DEFINE DEF_SVIGE "05"//Vigente
#DEFINE DEF_SPARA "06"//Paralisado
#DEFINE DEF_SSPAR "07"//Sol Fina.
#DEFINE DEF_SFINA "08"//Finalizado
#DEFINE DEF_SREVS "09"//Revisao
#DEFINE DEF_SREVD "10"//Revisado

//Transações
#DEFINE DEF_TRAINC "011"//Inclusao de cronogramas
#DEFINE DEF_TRAEDT "012"//Edicao de cronogramas
#DEFINE DEF_TRAEXC "013"//Exclusao de cronogramas
#DEFINE DEF_TRAVIS "033"//Visualizacao de cronogramas

//Tipos de Revisao
#DEFINE DEF_REALI "3" //Realinhamento

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ CNTA270  ³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Manutencao de Cronogramas                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CNTA270()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CNTA270()
Private cCadastro := OemToAnsi(STR0001) //Manutencao de Cronogramas Contabil


PRIVATE aRotina := 	{ 	{ OemToAnsi(STR0002), "AxPesqui"  , 0, 1},;//"Pesquisar"
								{ OemToAnsi(STR0003), "CN270Manut", 0, 2},;//"Visualizar"
								{ OemToAnsi(STR0004), "CN270Manut", 0, 3},;//"Incluir"
								{ OemToAnsi(STR0005), "CN270Manut", 0, 4},;//"Alterar"
								{ OemToAnsi(STR0006), "CN270Manut", 0, 5}} //"Excluir"

AjHelp()                                                 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta Dicionarios SX3                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX3()

mBrowse(6,1,22,75,"CNV")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³CNTA270Fin³ Autor ³ Marcelo Custodio      ³ Data ³24.01.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Valida saida do wizard                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CNTA270Fin(lExp01)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lExp01 - Atualizacao de planilha                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA100                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CNTA270Fin(lAtuPlan)
Local lRet

If MsgYesNo(OemToAnsi(STR0015))//"Deseja cancelar o assistente de cronograma?"
	lRet := .T.
	if lAtuPlan
		MsgAlert(OemToAnsi(STR0015))//"O contrato não poderá se tornar 'Vigente' enquanto o cronograma referente à planilha não for alterado"
	EndIf
EndIf
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³CN270Manut³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Manutencao de Cronogramas                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CN270Manut(cExp01,nExp02,nExp03,lExp04,lExp05,lExp06)      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp01 - Alias do arquivo                                  ³±±
±±³          ³ nExp02 - Registro atual                                    ³±±
±±³          ³ nExp03 - Opcao atual                                       ³±±
±±³          ³ nExp04 - Array com os campos                               ³±±
±±³          ³ nExp05 - Contrato selecionado na rotina CNTA100            ³±±
±±³          ³ nExp06 - Revisao do contrato selecionado na rotina CNTA100 ³±±
±±³          ³ lExp07 - Atualizacao de planilha                           ³±±
±±³          ³ lExp08 - Regera cronograma em atualizacao de planilha      ³±±
±±³          ³ lExp09 - Indica se o usuario podera VISUALIZAR a planilha  ³±±
±±³          ³ 			do contrato mesmo sem ter acesso ao mesmo. Esse	  ³±±
±±³          ³ 			parametro e enviado como .T. exclusivamente pela  ³±±
±±³          ³ 			rotina de liberacao (MATA097) quando o documento e³±±
±±³          ³ 			do tipo CT (Contrato) e o Aprovador nao possui    ³±±
±±³          ³ 			acesso ao contrato.					   			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA270                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN270Manut(cAlias,nReg,nOpcX,aCpos,cContra,cRevisa,lAtuPlan,lPlanReg,lVisAprCt)
Local aPlanilha := {}
Local cCompete  := strzero(Month(dDataBase),2)+"/"+strzero(Year(dDataBase),4)
Local dPrevista := dDataBase
Local cCond     := ""
Local lDist     := .F.
Local lArrasto  := .F.
Local nSaldCont := 0
Local nSaldPlan := 0
Local cFilCod   := ""
Local cQuery    := ""
Local aArea     := GetArea()
Local lRet      := .T.
Local oOk       := LoadBitmap( GetResources(), "LBTIK" )
Local oNo       := LoadBitmap( GetResources(), "LBNO" )
Local aTela[0][0]
Local aGets[0]
Local oFont
Local oFnt
Local lContinua := .T.
Local cTpCron
Local lAltPar :=.T. 
Local cTipoAlt


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do painel de contratos                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aStruCN9  := CN9->(dbStruct())
Local cArqCN9   := ""
Local oBrowse//Contratos

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do painel de planilhas                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aStruCNA  := CNA->(dbStruct())
Local cArqCNA   := ""
Local oBrowse2//Planilhas


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do painel de cronogramas                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aStruCNV  := CNV->(dbStruct())
Local cArqCNV   := ""

Local oSaldCont
Local oSaldPlan

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do painel de parcelas                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local oDist//Redistribui
Local oArrasto//Arrasto

Local oBtnFsc
Local aTpPeriod := {STR0055,STR0056,STR0057}
Local cPeriod
Local cPerant

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do cronograma Contabil                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aColsParc := {}
Local aHeadParc := {}

Local nVrCamb   := CriaVar("CNV_VRCAMB")

Local cContraCNA:= Posicione("CNA",1,xFilial("CNA")+CNV->CNV_CONTRA+CNV->CNV_REVISA,"CNA->CNA_CONTRA")      
Local cContraCNF:= Posicione("CNF",1,xFilial("CNF")+CNV->CNV_CONTRA+CNV->CNV_REVISA,"CNF->CNF_CONTRA")
DEFAULT cContra   := Space(TamSX3("CN9_NUMERO")[1])
DEFAULT cRevisa   := Space(TamSX3("CN9_REVISA")[1])
DEFAULT lAtuPlan  := .F.
DEFAULT lPlanReg  := .F.
DEFAULT lVisAprCt := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis responsaveis pela periodicidade	        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private oTpPeriod
Private nDiaPar  := 30
Private lDias    := .F.
Private lPeriod  := (CNV->(FieldPos("CNV_PERIOD")) > 0)
Private cCtaCtb  := CriaVar("CNV_CONTA")
Private nTaxa    := CriaVar("CNV_TXMOED")
Private cHistCtb  := CriaVar("CNW_HIST")

If nOpcX != 3
	If nOpcX == 2
		lAtuPlan := iIf(!(lAtuPlan .And. Empty(cContraCNA)),.T.,.F.)
	Endif
	lContinua := CN240VldUsr(If(lAtuPlan .Or. nOpcX <> 2,cContraCNA,cContraCNF),If(nOpcX==4,DEF_TRAEDT,If(nOpcX==5,DEF_TRAEXC,DEF_TRAVIS)),.T.,lVisAprCt)
EndIf

If lContinua

	Private nTotPlan	:= 0
	Private nTotCronog	:= 0
	Private nTotSaldDis	:=0  
	Private cCCusto		:= Space(TamSX3("CTT_CUSTO")[1])
	Private cItemCt 	:= Space(9)
	Private cClVl   	:= Space(9)
	Private oTotCronog
	Private oSaldDist					//Saldo a ser distribuido
	Private oGetCtb						//Parcelas
	Private aItVl     	:= {}			//Valores dos itens, usado pelo cronograma 
	Private cValidGet	:= .T. 			//han=bilita/desabilita  as gets 
	
	Private nStack    	:= GetSX8Len()  
	Private aStruCNW  	:= CNW->(dbStruct())
	Private cArqCNW   	:= ""
	Private cPlanil   	:= ""
	Private nParcelas 	:= 0
	Private aParcDelat	:= {} 			// parcelas a serem deletadas
	Private cEspCtr
	Private cCronog   	:= ""
   
    //Carrega variaveis de controle quando o wizard
	//for chamado pela edicao de planilhas
	If lAtuPlan            
		dbSelectArea("CNA")
		dbSetOrder(1)                 
		dbSeek(xFilial("CNA")+CNV->CNV_CONTRA+CNV->CNV_REVISAO+CNV->CNV_PLANIL)							

		cContra   := CNA->CNA_CONTRA
		cRevisa   := CNA->CNA_REVISA
		cCronog   := CNA->CNA_CRONCT
		aAdd(aPlanilha,{CNA->(Recno()),CNA->CNA_NUMERO})
		
		dbSelectArea("CNW")
		dbSetOrder(1)
		
		//Filtra primeira parcela do cronograma contabil
		If lPeriod
			cQuery := "Select CNW.R_E_C_N_O_ as RECNO, CNW.CNW_COMPET, CNW.CNW_DTPREV,CNV.CNV_PERIOD,CNV.CNV_DIAPAR, "
		Else
			cQuery := "Select CNW.R_E_C_N_O_ as RECNO, CNW.CNW_COMPET, CNW.CNW_DTPREV, "
		EndIf
		cQuery += "(Select Count(*) from "+ RetSQLName("CNW") +" c_CNW where "
		cQuery += "c_CNW.CNW_FILIAL = CNW.CNW_FILIAL AND "
		cQuery += "c_CNW.CNW_CONTRA = CNW.CNW_CONTRA AND "
		cQuery += "c_CNW.CNW_REVISA = CNW.CNW_REVISA AND "
		cQuery += "c_CNW.CNW_NUMERO = CNW.CNW_NUMERO AND "
		cQuery += "c_CNW.D_E_L_E_T_ <> '*' ) MAXPAR from "
		cQuery += + RetSQLName("CNW") +" CNW, "+ RetSQLName("CNV") +" CNV where "
		cQuery += "CNW.CNW_FILIAL = '"+ xFilial("CNW") +"' AND "
		cQuery += "CNV.CNV_FILIAL = '"+ xFilial("CNV") +"' AND "
		cQuery += "CNW.CNW_CONTRA = '"+ cContra +"' AND "
		cQuery += "CNW.CNW_REVISA = '"+ cRevisa +"' AND "
		cQuery += "CNW.CNW_NUMERO = '"+ cCronog +"' AND "
		cQuery += "CNW.CNW_PARCEL = '"+ StrZero(1,TamSX3("CNW_PARCEL")[1]) +"' AND "
		cQuery += "CNW.CNW_CONTRA = CNV.CNV_CONTRA AND "
		cQuery += "CNW.CNW_REVISA = CNV.CNV_REVISA AND "
		cQuery += "CNW.CNW_NUMERO = CNV.CNV_NUMERO AND "
		cQuery += "CNW.D_E_L_E_T_ <> '*'"
		
		cQuery := ChangeQuery(cQuery)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBCNW",.F.,.T.)
		
		TCSetField("TRBCNW","CNW_DTPREV","D",08,0)
		
		If !TRBCNW->(Eof())
			cCompete  := TRBCNW->CNW_COMPET
			dPrevista := TRBCNW->CNW_DTPREV
			If lPlanReg
				nParcelas := TRBCNW->MAXPAR
			EndIf
			If lPeriod
				cPerAnt   := TRBCNW->CNV_PERIOD
				nDiaPar	  := TRBCNW->CNV_DIAPAR
			EndIf
			CNW->(dbGoTo(TRBCNW->RECNO))
		EndIf
		
		TRBCNW->(dbCloseArea())
		
		//Posiciona no cabecalho do cronograma
		dbSelectArea("CNV")
		dbSetOrder(1)		
		MsSeek(xFilial("CNV")+cContra+cRevisa+cCronog)
		
		dbSelectArea("CN9")
		dbSetOrder(1)
		If dbSeek(xFilial("CN9")+CNA->CNA_CONTRA+CNA->CNA_REVISA)
			cCond := CN9->CN9_CONDPG
		EndIf
	Else
		dbSelectArea("CN9")
		CN9->(dbSetOrder(1))
		If CN9->(dbSeek(xFilial("CN9")+cContra+cRevisa))
			cCond := CN9->CN9_CONDPG
		EndIf
	EndIf

	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a Opcao de botao          |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If nOpcX == 3//Inclusao
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria arquivo temporario para os contratos            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cArqCN9 := CriaTrab(aStruCN9)
		dbUseArea(.T.,,cArqCN9,"TRBCN9",.F.,.F.)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria arquivo temporario para as planilhas            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cArqCNA := CriaTrab(aStruCNA)
		dbUseArea(.T.,,cArqCNA,"TRBCNA",.F.,.F.)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria arquivo temporario para o cronograma contábil   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cArqCNV := CriaTrab(aStruCNV)
		dbUseArea(.T.,,cArqCNV,"TRBCNV",.F.,.F.)

	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Carrega informacoes do cronograma se nao for inclusao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cContra      := CNV->CNV_CONTRA
		cCronog      := CNV->CNV_NUMERO
		cPlanil      := CNV->CNV_PLANIL
		cRevisa      := CNV->CNV_REVISA
		nTaxa        := CNV->CNV_TXMOED
		nVrCamb      := CNV->CNV_VRCAMB
		If lPeriod
			cPerAnt   := CNV->CNV_PERIOD
			nDiaPar	  := CNV->CNV_DIAPAR
		EndIf

		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria arquivo temporario para o Cabeçalho do cronogramas  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cArqCNV := CriaTrab(aStruCNV)
		dbUseArea(.T.,,cArqCNV,"TRBCNV",.F.,.F.)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Carrega saldo do contrato                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("CN9")
		dbSetOrder(1)
		If dbSeek(xFilial("CN9")+cContra+cRevisa)
			nSaldCont := CN9->CN9_SALDO
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Permite exclusao de cronograma quando nas seguintes situacoes de contrato: ³
		//³ - Elaboracao                                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpcX == 5 .And. AllTrim(CN9->CN9_SITUAC) != DEF_SELAB //Exclusao
			Help(" ",1,"CNTA270EXC") //"A situação atual do contrato não permite a exclusão do cronograma"
			lRet := .F.
		ElseIf nOpcX == 5 .And. !Empty(CN9->CN9_REVATU)
			Help(" ",1,"CNTA270ATU") //"O cronograma não pode ser alterado/excluído pois o contrato possui uma revisão pendente"
			lRet := .F.
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Permite alteracao de cronograma quando nas seguintes situacoes de contrato:³
		//³ - Elaboracao                                                              ³
		//³ - Revisao                                                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpcX == 4 .And. AllTrim(CN9->CN9_SITUAC) != DEF_SELAB .And. AllTrim(CN9->CN9_SITUAC) != DEF_SREVS//Alteracao
			Help(" ",1,"CNTA270ALT") //"A situação atual do contrato não permite a alteração de cronograma"
			lRet := .F.
		ElseIf nOpcX == 4 .And. !Empty(CN9->CN9_REVATU)
			Help(" ",1,"CNTA270ATU") //"O cronograma não pode ser alterado/excluído pois o contrato possui uma revisão pendente"
			lRet := .F.
		EndIf
	EndIF
	
	If lRet
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Definicao de Fontes e Cores                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DEFINE FONT oFont NAME "Verdana" SIZE 6,-11 BOLD
		DEFINE FONT oFnt  NAME "Arial" SIZE 6,-11 BOLD
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Wizard - Sequencia                 	              ³
		//³                                                     ³
		//³ Inclusao                                            ³
		//³ Painel 1 - Apresentacao             	              ³
		//³ Painel 2 - Contrato                	              ³
		//³ Painel 3 - Planilha                	              ³
		//³ Painel 5 - Configuracao            	              ³
		//³ Painel 6 - Parcelas                	              ³
		//³                                    	              ³
		//³ Edicao                             	              ³
		//³ Painel 1 - Apresentacao            	              ³
		//³ Painel 4 - Cronograma              	              ³
		//³ Painel 6 - Parcelas                	              ³
		//³                                    	              ³
		//³ Visualizacao                       	              ³
		//³ Painel 1 - Apresentacao            	              ³
		//³ Painel 6 - Parcelas                	              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Painel 1 - Tela inicial do Wizard 		              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DEFINE WIZARD oWizard;
		TITLE OemToAnsi(STR0007); //"Assistente - Cronograma Contabil"
		HEADER OemToAnsi(STR0008);//"Manutencao de Cronograma Contabil"
		TEXT OemToAnsi(STR0009)+CRLF+CRLF+OemToAnsi(STR0010);//"Assistente responsável pela configuração dos Cronogramas Financeiro"##"Clique em avancar e inicie o processo"
		PANEL NEXT {|| CN270VlPn1(nOpcX,cContra,cRevisa,cCronog,@nSaldPlan,lAtuPlan,lPlanReg,aColsParc,aHeadParc,@cCtaCtb) };
		FINISH {|| CNTA270Fin(lAtuPlan) }
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Painel 2 - Contratos              		            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CREATE PANEL oWizard;
		HEADER OemToAnsi(STR0011);//"Contratos"
		MESSAGE OemToAnsi(STR0012);//"Selecione o contrato"
		PANEL BACK {|| CN270BckPnl(nOpcX,@cContra,@cCond,@cCronog,@aPlanilha,lAtuPlan,lPlanReg) };
		NEXT {|| CN270VlPn2(cContra,cRevisa,@cCompete,@dPrevista,aColsParc,aHeadParc,@nTaxa)};
		FINISH {|| CNTA270Fin(lAtuPlan) }
		
		If(!Empty(cArqCN9))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Configura browse com arquivo temporario CN9         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oBrowse	  := TWBrowse():New( 000, 000, __DlgWidth(oWizard:oMPanel[2]), __DlgHeight(oWizard:oMPanel[2])-26,,;
			{ "",RetTitle("CN9_NUMERO"),RetTitle("CN9_REVISA"),RetTitle("CN9_DTINIC"),RetTitle("CN9_DTFIM"),RetTitle("CN9_CONDPG"),RetTitle("CN9_SITUAC"),RetTitle("CN9_SALDO") },;
			{ 030,090,030,030,030,030,030,030 }, oWizard:oMPanel[2],,,,,,,,,,,,,"TRBCN9", .T. )
			oBrowse:bLine := {|| { If((cContra==TRBCN9->CN9_NUMERO),oOk,oNo),TRBCN9->CN9_NUMERO,TRBCN9->CN9_REVISA,TRBCN9->CN9_DTINIC,TRBCN9->CN9_DTFIM,TRBCN9->CN9_CONDPG,TRBCN9->CN9_SITUAC,Transform(TRBCN9->CN9_SALDO,PesqPict("CN9","CN9_SALDO"))}}
			oBrowse:bLDblClick := {|| CN270MkContra(@cContra,@cRevisa,@cCond,@nSaldCont), oBrowse:Refresh() }
		EndIf
		
		DEFINE SBUTTON FROM 128,010 TYPE 15 ACTION CN270Visual("CN9",oBrowse:NROWPOS) ENABLE OF oWizard:oMPanel[2]
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Painel 3 - Planilhas              		            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CREATE  PANEL oWizard;
		HEADER OemToAnsi(STR0013);//"Planilhas"
		MESSAGE OemToAnsi(STR0014);//"Selecione a(s) planilha(s) referente(s) ao contrato"
		PANEL BACK {|| CN270BckPnl(nOpcX,@cContra,@cCond,@cCronog,@aPlanilha,lAtuPlan,lPlanReg) };
		NEXT {|| CN270VlPn3(aPlanilha,@cContra) };
		FINISH {|| CNTA270Fin(lAtuPlan) }
		
		If(!Empty(cArqCN9))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Configura browse com arquivo temporario CNA         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oBrowse2	  := TWBrowse():New( 000, 000, __DlgWidth(oWizard:oMPanel[3]), __DlgHeight(oWizard:oMPanel[3])-26,,;
			{ "",RetTitle("CNA_NUMERO"),RetTitle("CNA_CONTRA"),RetTitle("CNA_REVISA"),RetTitle("CNA_TIPPLA"),RetTitle("CNA_FORNEC"),RetTitle("CNA_LJFORN"),RetTitle("CNA_VLTOT") }, ;
			{ 030,060,090,030,030,040,030,050 }, oWizard:oMPanel[3], , , ,,,,,,,,,,"TRBCNA", .T. )
			oBrowse2:bLine := {|| { If((Ascan(aPlanilha,{|x| x[2]==TRBCNA->CNA_NUMERO}) > 0),oOk,oNo), TRBCNA->CNA_NUMERO,TRBCNA->CNA_CONTRA,TRBCNA->CNA_REVISA,TRBCNA->CNA_TIPPLA,TRBCNA->CNA_FORNEC,TRBCNA->CNA_LJFORN,Transform(TRBCNA->CNA_VLTOT,PesqPict("CNA","CNA_VLTOT")) } }
			oBrowse2:bLDblClick := {|| CN270MkPlani(@aPlanilha,@nSaldPlan), oBrowse2:Refresh() }
		EndIf
		
		DEFINE SBUTTON FROM 128,010 TYPE 15 ACTION CN270Visual("CNA",oBrowse2:NROWPOS) ENABLE OF oWizard:oMPanel[3]
      
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Painel 4 - Cronogramas Alteração 		              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CREATE  PANEL oWizard;
		HEADER OemToAnsi(STR0016);//"Cronogramas - Alteraão"
		MESSAGE OemToAnsi(STR0017);//"Selecione o cronograma e informe os dados de alteração do cronograma"
		PANEL BACK {|| CN270BckPnl(nOpcX,@cContra,@cCond,@cCronog,@aPlanilha,lAtuPlan,lPlanReg) };
		NEXT {|| CN270VlPn4(cCronog,lArrasto,lDist,@nSaldPlan,cCond,lAtuPlan,lPlanReg,nOpcX,aColsParc,aHeadParc,aItVl,oBtnFsc,@cContra,cRevisa,@cCtaCtb,cPerAnt)};
		FINISH {|| CNTA270Fin(lAtuPlan) }
		
		If(!Empty(cArqCNV))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Configura browse com arquivo temporario CNF         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		  oBrowse3 := TWBrowse():New( 000, 000, __DlgWidth(oWizard:oMPanel[4]), __DlgHeight(oWizard:oMPanel[4])-47,,;
			{ "",RetTitle("CNV_NUMERO"),RetTitle("CNV_PLANIL"),RetTitle("CNV_CONTRA")}, ;
			{ 050,050,050,}, oWizard:oMPanel[4], , , ,,,,,,,,,,"TRBCNV", .T. )
			oBrowse3:bLine := {|| {If((cCronog==TRBCNV->CNV_NUMERO),oOk,oNo),TRBCNV->CNV_NUMERO,TRBCNV->CNV_PLANIL,TRBCNV->CNV_CONTRA} }
			oBrowse3:bLDblClick := {|| CN270MkCron(@aPlanilha,@cContra,@cCronog), oBrowse3:Refresh() }
      EndIf          
      
      @ 110,140 Say STR0051 Of oWizard:oMPanel[4] PIXEL//"Tipo"
      @ 110,185 ComboBox oTpCron Var cTpCron When lAltPar ON CHANGE lTpCron := .T. SIZE 60,5 OF oWizard:oMPanel[4] PIXEL

      @ 125,140 Say STR0022 Of oWizard:oMPanel[4] PIXEL//"Nº. de Parcelas"
      @ 125,185 MsGet nParcelas Picture "999" When (!(lAtuPlan .And. lPlanReg)) Size 60,5 Of oWizard:oMPanel[4] PIXEL
           
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Painel 5 - Configuracao das Parcelas                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CREATE  PANEL oWizard;
		HEADER OemToAnsi(STR0018);//"Configuração do Cronograma"
		MESSAGE OemToAnsi(STR0019);//"Informe os dados para montar o cronograma"
		PANEL BACK {|| CN270BckPnl(nOpcX,@cContra,@cCond,@cCronog,@aPlanilha,lAtuPlan,lPlanReg) };
		NEXT {|| CN270VlPn5(cCompete,dPrevista,nParcelas,cCond,aPlanilha,cContra,cRevisa,@nTotPlan,lAtuPlan,lPlanReg,@nOpcX,aColsParc,aHeadParc,aItVl,cHistCtb) };
		FINISH {|| CNTA270Fin(lAtuPlan) }
		
		@ 010,010 To 100,275 Of oWizard:oMPanel[5] PIXEL
		
		@ 020,015 Say STR0021 Of oWizard:oMPanel[5] PIXEL//"Data prevista da primeira medição:"
		@ 020,120 MsGet dPrevista When .T. PICTURE "@D" Size 50,8 Of oWizard:oMPanel[5] PIXEL
		
		@ 040,015 Say STR0022 Of oWizard:oMPanel[5] PIXEL//"Nº de Parcelas:"
		@ 040,120 MsGet nParcelas Picture "999" When .T. Size 20,8 Of oWizard:oMPanel[5] PIXEL
 		
		@ 060,015 Say "Historico" Of oWizard:oMPanel[5] PIXEL//"Nº de Parcelas:"
		@ 060,120 MsGet cHistCtb Picture "@!" When .T. Size 60,8 Of oWizard:oMPanel[5] PIXEL      
		
		If lPeriod
			@ 080,015 Say STR0058 Of oWizard:oMPanel[5] PIXEL//"Periodicidade:"
			@ 080,120 MsComboBox oTpPeriod VAR cPeriod ITEMS aTpPeriod ON CHANGE CN270Perio() Size 42,4 OF oWizard:oMPanel[5] PIXEL
			@ 080,162 MsGet nDiaPar Picture "999" When lDias Size 15,8 Of oWizard:oMPanel[5] PIXEL
			@ 083,179 Say STR0059 Of oWizard:oMPanel[5] PIXEL//"dia(s)"
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Painel 6 - Configuracao do cronograma               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CREATE  PANEL oWizard;
		HEADER OemToAnsi(STR0023);//"Finalizacao"
		MESSAGE OemToAnsi(STR0024);//"Parcelas e confirmacao do cronograma"
		PANEL BACK {|| CN270BckPnl(nOpcX,@cContra,@cCond,@cCronog,@aPlanilha,lAtuPlan,lPlanReg) };
		FINISH {|| If (nOpcX == 3 .OR. nOpcX == 4 .OR. nOpcX == 5,CN270Grava(aPlanilha,cContra,cRevisa,cCronog,@lAtuPlan,lPlanReg,nOpcX,aColsParc,aHeadParc,aItVl,cCtaCtb,nTaxa),.T.) }
		
		@ 005,005 GROUP oGroup To 020,090 Label STR0025 Of oWizard:oMPanel[6] PIXEL//"Montante das Planilhas "
		oGroup:SetFont(oFnt)
		@ 010,040 Say nTotPlan Picture PesqPict("CNA","CNA_VLTOT") Of oWizard:oMPanel[6] PIXEL
		
		@ 005,100 GROUP oGroup To 020,190 Label STR0026 Of oWizard:oMPanel[6] PIXEL//"Montante do Cronograma "
		oGroup:SetFont(oFnt)
		@ 010,140 Say oTotCronog Var nTotCronog Size 50,8 Picture PesqPict("CNW","CNW_VLPREV") Of oWizard:oMPanel[6] PIXEL
		
		@ 005,200 GROUP oGroup To 020,285 Label STR0027 Of oWizard:oMPanel[6] PIXEL//"Saldo a Distribuir "
		oGroup:SetFont(oFnt)
		@ 010,240 Say oSaldDist Var nTotPlan-nTotCronog Size 50,8 Picture PesqPict("CNW","CNW_VLPREV") Of oWizard:oMPanel[6] PIXEL
		
		@ 025,005 Say OemToAnsi(STR0045) Of oWizard:oMPanel[6] PIXEL // Centro de Custo
		@ 023,045 MsGet cCCusto ;
		Picture PesqPict("CNW","CNW_CC") F3 CpoRetF3('CNW_CC'); 
		Valid CheckSX3('CNW_CC',cCCusto) Size 44,8 ;
		WHEN cValidGet  Of oWizard:oMPanel[6] PIXEL

		@ 025,100  Say OemToAnsi(STR0046) Of oWizard:oMPanel[6] PIXEL   //"Itm Contabil :"
		@ 023,145 MsGet cItemCt; 
		Picture PesqPict("CNW","CNW_ITEMCT") F3 CpoRetF3('CNW_ITEMCT') ;
		Valid CheckSX3("CNW_ITEMCT",cItemCt) Size 20,8; 
		WHEN cValidGet Of oWizard:oMPanel[6] PIXEL

		@ 025,200  Say OemToAnsi(STR0047) Of oWizard:oMPanel[6] PIXEL //"Cls. Valor:"
		@ 023,240 MsGet cClVl ;
		Picture PesqPict("CNW","CNW_CLVL") F3 CpoRetF3('CNW_CLVL'); 
		Valid CheckSX3("CNW_CLVL",cClVl) Size 20,8; 
		WHEN cValidGet Of oWizard:oMPanel[6] PIXEL

		@ 125,005  Say "Cta. Contabil" Of oWizard:oMPanel[6] PIXEL
		@ 123,045 MsGet cCtaCtb; 
		Picture PesqPict("CNV","CNV_CONTA") F3 CpoRetF3('CNV_CONTA'); 
		Valid (Vazio() .OR. ExistCpo("CT1",cCtaCtb)) Size 60,8 ;
		WHEN cValidGet Of oWizard:oMPanel[6] PIXEL

		@ 125,115  Say "Tx. Moeda" Of oWizard:oMPanel[6] PIXEL
		@ 123,145 MsGet nTaxa;
		Picture PesqPict("CNV","CNV_TXMOED") Size 35,8;
		Valid CheckSX3("CNV_TXMOED",nTaxa) ; 
		WHEN cValidGet Of oWizard:oMPanel[6] PIXEL
	
		@ 125,195  Say "Vr. Cambial" Of oWizard:oMPanel[6] PIXEL
		@ 123,225 MsGet nVrCamb; 
		Picture PesqPict("CNV","CNV_VRCAMB") Size 60,8 ;
		WHEN .F. Of oWizard:oMPanel[6] PIXEL		
		
		ACTIVATE WIZARD oWizard CENTERED
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Apaga arquivos temporario                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpcX == 3  .And. lAtuPlan

		While GetSX8Len() > nStack
			ConfirmSX8()
		EndDo
		
		EvalTrigger()
		msUnlockAll()
		
		TRBCN9->(dbCloseArea())
		FErase(cArqCN9 + ".DBF")
		FErase(cArqCN9 + OrdBagExt() )
		
		TRBCNA->(dbCloseArea())
		FErase(cArqCNA + ".DBF")
		FErase(cArqCNA + OrdBagExt() )
		
		TRBCNV->(dbCloseArea())
		FErase(cArqCNV + ".DBF")
		FErase(cArqCNV + OrdBagExt() )

	Else
      If nOpcX == 3
	  		TRBCN9->(dbCloseArea())
			FErase(cArqCN9 + ".DBF")
			FErase(cArqCN9 + OrdBagExt() )
	
			TRBCNA->(dbCloseArea())
			FErase(cArqCNA + ".DBF")
			FErase(cArqCNA + OrdBagExt() )

	   Endif	
   	TRBCNV->(dbCloseArea())
		FErase(cArqCNV + ".DBF")
		FErase(cArqCNV + OrdBagExt() )

		While GetSX8Len() > nStack
			RollBackSX8()
		EndDo
	EndIF
Else
	lRet := .F.
EndIf
RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³CN270BckPnl³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Rotina responsavel pelo controle do wizard                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN270BckPnl(cExp01,cExp02,cExp03,cExp04,aExp05)              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp01 - Estado atual                                       ³±±
±±³          ³ cExp02 - Codigo do contrato - referencia                    ³±±
±±³          ³ cExp03 - Codigo da condicao de pagamento - referencia       ³±±
±±³          ³ cExp04 - Numero do cronograma - referencia                  ³±±
±±³          ³ aExp05 - Array com as planilhas selecionas                  ³±±
±±³          ³          aExp02[x][1] - Numero do registro na CNA           ³±±
±±³          ³          aExp02[x][2] - Codigo da planilha                  ³±±
±±³          ³ lExp06 - Atualizacao de planilha                            ³±±
±±³          ³ lExp07 - Regera parcelas ao atualizar planilha              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA100                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN270BckPnl(nOpc,cContra,cCond,cCronog,aPlanilha,lAtuPlan,lPlanReg)
Local lRet := .T.
Local nPnAtu := oWizard:NPanel//Painel Atual
Local lRegera := (lAtuPlan .And. lPlanReg)

If nOpc == 3//Inclusao
	if(nPnAtu == 5)
		oWizard:NPanel := 4
	ElseIf(nPnAtu == 2 .And. !lAtuPlan)
		cContra := Space(TamSX3("CN9_NUMERO")[1])
		cCond   := Space(TamSX3("CN9_CONDPG")[1])
	ElseIf(nPnAtu == 3 .And. !lAtuPlan)
		aplanilha := {}
	EndIF
ElseIf nOpc == 2//Visualizacao
	If(nPnAtu == 6)
		oWizard:NPanel := 2
	EndIf
Else
	If(nPnAtu == 6 .And. !lRegera)
		oWizard:NPanel := 5
	ElseIf(nPnAtu == 6 .And. lRegera)
		oWizard:NPanel := 6
	ElseIf(nPnAtu == 4)
		oWizard:NPanel := 2
		If !lAtuPlan
			cCronog := Space(TamSX3("CNF_NUMERO")[1])
		EndIf
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN270MkContra³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Realiza a marcacao do contrato selecionado                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN270MkContra(cExp01,cExp02,cExp03,nExp04)                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp01 - Codigo do contrato - referencia                      ³±±
±±³          ³ cExp02 - Codigo da revisao - referencia                       ³±±
±±³          ³ cExp03 - Codigo da condicao de pagamento - referencia         ³±±
±±³          ³ nExp04 - Saldo do contrato - referencia                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA100                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN270MkContra(cContra,cRevisa,cCond,nSaldCont)
cContra   :=TRBCN9->CN9_NUMERO
cRevisa   :=TRBCN9->CN9_REVISA
cCond     :=TRBCN9->CN9_CONDPG
nSaldCont :=TRBCN9->CN9_SALDO
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN270MkPlani³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Adiciona/Exclui planilha selecionada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN270MkPlani(aExp01,nExp02)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aExp01 - Array de armazenagem das planilhas                  ³±±
±±³          ³          aExp02[x][1] - Numero do registro na CNA            ³±±
±±³          ³          aExp02[x][2] - Codigo da planilha                   ³±±
±±³          ³ nExp02 - Saldo das planilhas                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA100                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN270MkPlani(aPlanilha,nSaldPlan)
Local cPlani := TRBCNA->CNA_NUMERO
Local nTot   := TRBCNA->CNA_VLTOT
Local nRec   := TRBCNA->(Recno())
Local nPos   := Ascan(aPlanilha,{|x| x[2]==cPlani})

//Limitando a  selecao de apenas 1 planilha por cronograma
If nPos > 0
	aDel(aPlanilha,nPos)
	aSize(aPlanilha,Len(aPlanilha)-1)
Else
	If len(aPlanilha) > 0
		aDel(aPlanilha,1)
		aSize(aPlanilha,Len(aPlanilha)-1)
	EndIf
	Aadd(aPlanilha,{nRec,cPlani})
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN270MkCron ³ Autor ³ Robson Nayland        ³ Data ³01.11.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Adiciona/Exclui planilha selecionada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN270MkCron(aExp01,nExp02)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aExp01 - Array de armazenagem das planilhas                  ³±±
±±³          ³          aExp02[x][1] - Numero do registro na CNA            ³±±
±±³          ³          aExp02[x][2] - Codigo da planilha                   ³±±
±±³          ³ nExp02 - Numero do Contrato                                  ³±±
±±³          ³ nExp03 - Numero do Cronograma                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA270                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN270MkCron(aPlanilha,cContra,cCronog)

Local nRec    := TRBCNV->(Recno())
Local nPos    := Ascan(aPlanilha,{|x| x[2]==cCronog})
Local cPlani  := ""

cCronog := TRBCNV->CNV_NUMERO
cPlani  := TRBCNV->CNV_PLANIL

//Limitando selecao de apenas 1 planilha por cronograma
If nPos > 0
	aDel(aPlanilha,nPos)
	aSize(aPlanilha,Len(aPlanilha)-1)
Else
	If len(aPlanilha) > 0
		aDel(aPlanilha,1)
		aSize(aPlanilha,Len(aPlanilha)-1)
	EndIf
	Aadd(aPlanilha,{nRec,cPlani})
EndIf

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN270Visual ³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Verifica rotina e exibe registro selecionado                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN270Visual(cExp01,nExp02)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp01 - Alias do arquivo                                    ³±±
±±³          ³ nExp02 - Posicao do browse                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA270                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN270Visual(cAlias,nAt)

Local aArea   := GetArea()
Local lAntInc := INCLUI
INCLUI := .F.

If cAlias == "CN9" // -- Visualiza Contrato
	TRBCN9->(dbGoTo(nAt))
	dbSelectArea("CN9")
	dbSetOrder(1)
	dbSeek(xFilial("CN9")+TRBCN9->CN9_NUMERO+TRBCN9->CN9_REVISA)
	CN100Manut("CN9",CN9->(RecNo()),2)//Chama rotina do CNTA100
ElseIf cAlias == "CNA" // -- Visualiza Planilha
	TRBCNA->(dbGoTo(nAt))
	dbSelectArea("CNA")
	dbSetOrder(1)
	dbSeek(xFilial("CNA")+TRBCNA->CNA_CONTRA+TRBCNA->CNA_REVISA+TRBCNA->CNA_NUMERO)
	If !Empty(CNA->CNA_FORNEC)=.T.   // Verificar se for compra ou venda
	     	cEspCtr := "1"
	   Else
	     	cEspCtr := "2"	   
	   Endif  	
	CN200Manut("CNA",CNA->(RecNo()),2)//Chama rotina do CNTA200
EndIf

INCLUI := lAntInc
RestArea(aArea)

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN270VlPn1  ³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Carrega o painel de selecao de contrato/cronograma           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN270VlPn1(nExp01,cExp02,cExp03,cExp04,nExp05,nExp06,nExp07,  ³±±
±±³          ³           aExp08,aExp09,aExp10,oExp11)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp01 - Opcao atual                                         ³±±
±±³          ³ cExp02 - Codigo do contrato                                  ³±±
±±³          ³ cExp03 - Codigo da revisao                                   ³±±
±±³          ³ cExp04 - Numero do cronograma                                ³±±
±±³          ³ nExp05 - Saldo das planilhas - referencia                    ³±±
±±³          ³ lExp06 - Atualiza planilha                                   ³±±
±±³          ³ lExp07 - Regera cronograma ao atualizar planilha             ³±±
±±³          ³ aExp08 - Array contendo os itens do cronograma               ³±±
±±³          ³ aExp09 - Array contento o cabecalho do cronograma            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA270                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN270VlPn1(nOpc,cContra,cRevisa,cCronog,nSaldPlan,lAtuPlan,lPlanReg,aColsParc,aHeadParc,cCtaCtb)
Local cQuery    := ""
Local aArea     := GetArea()
Local lRet      := .T.
Default cContra := ""
Default cRevisa := ""

If nOpc == 3//Inclusao
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Filtra contratos com planilhas sem cronograma       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := "SELECT DISTINCT CN9.CN9_FILIAL,CN9.CN9_NUMERO,CN9.CN9_REVISA,CN9.CN9_DTINIC,CN9.CN9_DTFIM,CN9.CN9_CONDPG,CN9.CN9_SITUAC,CN9.CN9_SALDO "
	cQuery += "FROM " + RetSqlName("CN9") + " CN9 ," + RetSqlName("CNA") + " CNA ," + RetSqlName("CN1") + " CN1 "
	cQuery += "where CN9.CN9_FILIAL =  '" + xFilial("CN9") + "' AND CNA.CNA_FILIAL = '"+ xFilial("CNA") +"' AND CN1.CN1_FILIAL = '"+ xFilial("CN1") +"' AND "
	cQuery += "CN9.CN9_NUMERO = CNA.CNA_CONTRA AND CN9.CN9_REVISA = CNA.CNA_REVISA AND CN9.CN9_TPCTO = CN1.CN1_CODIGO AND "
	If !Empty(cContra)
		cQuery += "CN9.CN9_NUMERO = '" + cContra + "' AND CN9.CN9_REVISA = '" + cRevisa + "' AND "
	EndIf
	cQuery += "CN9.CN9_SITUAC in ('"+ DEF_SELAB +"','"+ DEF_SEMIT +"','"+ DEF_SAPRO +"') AND "
	cQuery += "CN9.CN9_REVATU = ' ' AND "
	cQuery += "CNA.CNA_CRONCT = ' ' AND "
	cQuery += "CN1.CN1_CROCTB = '1' AND " 
	cQuery += "CN9.D_E_L_E_T_ = ' ' AND CNA.D_E_L_E_T_ = ' ' AND CN1.D_E_L_E_T_ = ' '"

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB",.F.,.T.)
	
	//Configura campos especificos
	TCSetField("TRB","CN9_DTINIC","D",08,0) 
	TCSetField("TRB","CN9_DTFIM" ,"D",08,0)
	TCSetField("TRB","CN9_SALDO" ,"N",TamSX3("CN9_SALDO")[1],TamSX3("CN9_SALDO")[1])
	
	dbSelectArea("TRB")
	dbGoTop()
	
	If !Eof()
		
		dbSelectArea("TRBCN9")
		If RecCount() > 0
			Zap
		Endif
		
		dbSelectArea("TRB")
		While !Eof()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Adiciona registros filtrados ao arquivo temporario  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RecLock("TRBCN9",.T.)
			TRBCN9->CN9_NUMERO := TRB->CN9_NUMERO
			TRBCN9->CN9_REVISA := TRB->CN9_REVISA
			TRBCN9->CN9_DTINIC := TRB->CN9_DTINIC
			TRBCN9->CN9_DTFIM  := TRB->CN9_DTFIM
			TRBCN9->CN9_CONDPG := TRB->CN9_CONDPG
			TRBCN9->CN9_SITUAC := TRB->CN9_SITUAC
			TRBCN9->CN9_SALDO  := TRB->CN9_SALDO
			MsUnlock()
			dbSelectArea("TRB")
			dbSkip()
		Enddo
		
		TRBCN9->(dbGoTop())
		
	Else
		Aviso(OemToAnsi(STR0032),OemToAnsi(STR0043),{"Ok"}) //"Não há contratos com planilhas em aberto, ou não possui Cronograma Contabil"##"Atenção"
		lRet := .F.
	Endif
	
	TRB->(dbCloseArea())
	
ElseIf nOpc == 2 .Or. nOpc == 5//Visualizacao
	//-- Zerar o Saldo da variavel nSaldPlan para nao acumular o saldo 
	//-- toda vez que o usuario clicar no botao "<< Voltar"
	nSaldPlan := 0 
	CN270VisCro(cCronog,@nSaldPlan,nOpc,cContra,cRevisa,aColsParc,aHeadParc,aItVl,CNV->CNV_NUMERO,@cCtaCtb)
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Filtra os cronogramas do contrato - Visualizacao/Edicao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := "Select CNV.* from "+ RetSQLName("CNV") +" CNV "
	cQuery += "where CNV.CNV_FILIAL = '"+ xFilial("CNV") +"' AND "
	cQuery += "CNV.CNV_CONTRA = '"+ cContra +"' AND "
	cQuery += "CNV.CNV_REVISA = '"+ cRevisa +"' AND "
	If lAtuPlan
		cQuery += "CNV.CNV_NUMERO = '" + cCronog + "' AND "
	EndIf
	cQuery += "CNV.D_E_L_E_T_ <> '*' "
	cQuery += "ORDER BY CNV.CNV_PLANIL"
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRB", .F., .F. )
	   
   
	dbSelectArea("TRB")
	dbGoTop()
	
	If !Eof()
		
		dbSelectArea("TRBCNV")
		If RecCount() > 0
			Zap
		Endif
		dbSelectArea("TRB")
		While !Eof()
			RecLock("TRBCNV",.T.)
			TRBCNV->CNV_NUMERO := TRB->CNV_NUMERO
		 	TRBCNV->CNV_PLANIL := TRB->CNV_PLANIL
		 	TRBCNV->CNV_CONTRA := TRB->CNV_CONTRA
			MsUnlock()
			dbSelectArea("TRB")
			dbSkip()
		Enddo
		
		TRBCNV->(dbGoTop()) 
		
	Else
		Aviso(OemToAnsi(STR0032),OemToAnsi(STR0031),{"Ok"}) //"Não há cronogramas para o contrato."##"Atenção"
		lRet := .F.
	Endif
	
	TRB->(dbCloseArea())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Preenche array responsavel pela alteracao de parcelas quando for aditivo ³
	//³ de prazo ou quantidade/prazo                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aTpCron := {}                     
	aAdd(aTpCron,STR0052)//"Acréscimo"
	aAdd(aTpCron,STR0053)//"Decréscimo"
	
	oTpCron:aItems := aTpCron

	//Segue para o painel de cronogramas
	oWizard:NPanel:=3
EndIf

RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN270VlPn2  ³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Verifica a selecao do contrato e segue para o painel de       ³±±
±±³          ³selecao de planilhas                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN270VlPn2(cExp01,cExp02,cExp03,cExp04,aExp05,aExp06,oExp07)  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp01 - Codigo do contrato                                  ³±±
±±³          ³ cExp02 - Revisao do contrato                                 ³±±
±±³          ³ cExp03 - Competencia de inicio - referencia                  ³±±
±±³          ³ cExp04 - Data prevista primeira med. - referencia            ³±±
±±³          ³ aExp05 - Array contendo os itens do cronograma               ³±±
±±³          ³ aExp06 - Array contento o cabecalho do cronograma            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA270                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN270VlPn2(cContra,cRevisa,cCompete,dPrevista,aColsParc,aHeadParc,nTaxa)

Local lRet   := .T.
Local cQuery := ""
Local aArea  := GetArea()

If !Empty(cContra)

	lRet := CN240VldUsr(cContra,DEF_TRAINC,.T.)
	
	If lRet
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posiciona no contrato        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("CN9")
		dbSetOrder(1)
		dbSeek(xFilial("CN9")+cContra+cRevisa)
		
		nTaxa := RecMoeda(dDatabase,CN9->CN9_MOEDA)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Filtra as planilhas de acordo com o Contrato escolhido.        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := "SELECT CNA.CNA_CONTRA,CNA.CNA_REVISA,CNA.CNA_NUMERO,CNA.CNA_TIPPLA,CNA.CNA_FORNEC,CNA.CNA_LJFORN,CNA.CNA_VLTOT,CNA.CNA_DTINI "
		cQuery += "FROM " + RetSqlName("CNA") + " CNA "
		cQuery += "WHERE CNA.CNA_FILIAL =  '" + xFilial("CNA") + "' AND "
		cQuery += "CNA.CNA_CONTRA = '" + cContra + "' AND CNA.CNA_REVISA = '" + cRevisa + "' AND "
		cQuery += "CNA.CNA_CRONCT = ' ' AND "
		cQuery += "CNA.D_E_L_E_T_ = ' ' "
		cQuery += "ORDER BY " + SqlOrder(CNA->(IndexKey(1)))
		
		cQuery := ChangeQuery(cQuery)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB",.F.,.T.)
		
		TCSetField("TRB","CNA_VLTOT","N",18,2)
		
		dbSelectArea("TRB")
		dbGoTop()
		
		If !Eof()
			
			dbSelectArea("TRBCNA")
			If RecCount() > 0
				Zap
			Endif
			
			dbSelectArea("TRB")
			dPrevista := TRB->CNA_DTINI
			While !Eof()
				If RecLock("TRBCNA",.T.)
					TRBCNA->CNA_NUMERO := TRB->CNA_NUMERO
					TRBCNA->CNA_CONTRA := TRB->CNA_CONTRA
					TRBCNA->CNA_REVISA := TRB->CNA_REVISA
					TRBCNA->CNA_TIPPLA := TRB->CNA_TIPPLA
					TRBCNA->CNA_FORNEC := TRB->CNA_FORNEC
					TRBCNA->CNA_LJFORN := TRB->CNA_LJFORN
					TRBCNA->CNA_VLTOT  := TRB->CNA_VLTOT
					MsUnlock()
				Endif
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Armazena menor data de inicio entre as planilhas selecionadas  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If TRB->CNA_DTINI < dPrevista
					dPrevista := TRB->CNA_DTINI
				EndIf
				
				dbSelectArea("TRB")
				dbSkip()
			Enddo
			
			TRBCNA->(dbGoTop())
			
			//Converte para data
			dPrevista := CTOD(SUBS(dPrevista,7,2)+"/"+SUBS(dPrevista,5,2)+"/"+SUBS(dPrevista,1,4))
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Armazena menor competencia de inicio entre as planilhas selecionadas  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cCompete := strzero(Month(dPrevista),2)+"/"+str(Year(dPrevista),4)
			
		Else
			Aviso(OemToAnsi(STR0032),OemToAnsi(STR0048),{"Ok"}) //"Não há planilhas para o contrato."##"Atenção"
			lRet := .F.
		Endif
		
		TRB->(dbCloseArea())
	EndIf	
Else
	Aviso(OemToAnsi(STR0032),OemToAnsi(STR0033),{"Ok"}) //"Selecione um contrato para continuar"##"Atenção"
	lRet := .F.
Endif

RestArea(aArea)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN270VlPn3  ³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Verifica a selecao das planilhas e segue para o painel de     ³±±
±±³          ³configuracao das parcelas                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN270VlPn3(aExp01)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aExp01 - Array de armazenagem das planilhas                  ³±±
±±³          ³          aExp02[x][1] - Numero do registro na CNA            ³±±
±±³          ³          aExp02[x][2] - Codigo da planilha                   ³±±
±±³          ³ cExp02 - Bumero do Contrato                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA270                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function CN270VlPn3(aPlanilha,cContra)
Local lRet := .T.

If len(aPlanilha) = 0
	Help(" ",1,"CNTA270MEN") //"Selecione ao menos uma planilha"
	lRet := .F.
Endif

If lRet  
  oWizard:NPanel:=4
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN270VlPn4  ³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Verifica a selecao dos cronogramas, realiza as alteracoes     ³±±
±±³          ³das parcelas quando solicitado e segue para o painel de       ³±±
±±³          ³planilhas                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN270VlPn4(cExp01,lExp02,lExp03,nExp04,cExp05,lExp06,lExp07,  ³±±
±±³          ³            nExp08,aExp09,aExp10,aExp11,oExp12)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp01 - Codigo do cronograma                                ³±±
±±³          ³ lExp02 - Arrasto                                             ³±±
±±³          ³ lExp03 - Distribuicao                                        ³±±
±±³          ³ nExp04 - Saldo das planilhas - referencia                    ³±±
±±³          ³ cExp05 - Cond de Pagamento do contrato                       ³±±
±±³          ³ lExp06 - Atualizacao de Planilha                             ³±±
±±³          ³ lExp07 - Regera parcelas do cronograma da planilha           ³±±
±±³          ³ nExp08 - Opcao Atual                                         ³±±
±±³          ³ aExp09 - Array contendo os itens do cronograma               ³±±
±±³          ³ aExp10 - Array contento o cabecalho do cronograma            ³±±
±±³          ³ aExp11 - Array contendo os valores e quantidades dos itens   ³±±
±±³          ³          do cronograma        (planilha)                     ³±±
±±³          ³ oExp12 - Botao de manutencao do cronograma                   ³±±
±±³          ³ cExp13 - Numero do contrato                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA100                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN270VlPn4(cCronog,lArrasto,lDist,nSaldPlan,cCond,lAtuPlan,lPlanReg,nOpc,aColsParc,aHeadParc,aItVl,oBtnFsc,cContra,cRevisa,cCtaCtb,cPerAnt)
Local lRet       := .T.
Local aParcela   := {}
Local aAreaAnt	  := GetArea()
Local nSaldo     := 0
Local cQuery     := ""
Local nX
Local nX2
Local cParcel    :=""
Local cParcPrev  :=""
Local dUltData   :=DdataBase
Local dPrevista  :=DdataBase
Local nVlDecres  :=0
Local nAvanco	 :=0
Local lVldVige   := GetNewPar("MV_CNFVIGE","N") == "N"
Local nTamParc   := TamSx3("CNW_PARCEL")[1]

//Reinicializa controle de delecao das parcelas
aParcDelat := {}

If Empty(cCronog)
	Help(" ",1,"CNTA270CTR") //"Selecione um contrato"
	lRet := .F.
EndIF

If lRet

	If lPeriod
		//Carrega periodicidade das parcelas
		If     cPerAnt == "1"
			oTpPeriod:nat := 1
		ElseIf cPerAnt == "2"
			oTpPeriod:nat := 2
		ElseIf cPerAnt == "3"
			oTpPeriod:nat := 3
		EndIf
	EndIf

	dbSelectArea("CNV")
	dbSetOrder(1)
	If dbSeek(xFilial("CNV")+cContra+cRevisa+cCronog)
		cPlanil := CNV->CNV_PLANIL
	EndIf
	
	//Atualizacao de planilha e geração automática das parcelas
	If lAtuPlan .And. lPlanReg
		nTotPlan := CNA->CNA_VLTOT
		nSaldPlan:= CNA->CNA_SALDO
	Else
		cQuery := "Select sum(CNA.CNA_VLTOT) as CNA_VLTOT,sum(CNA.CNA_SALDO) as CNA_SALDO from "+ RetSQLName("CNA") +" CNA "
		cQuery += "where CNA.CNA_FILIAL = '"+ xFilial("CNA") +"' AND "
		cQuery += "CNA.CNA_CONTRA = '"+ cContra +"' AND "
		cQuery += "CNA.CNA_NUMERO = '"+ cPlanil +"' AND "
		cQuery += "CNA.CNA_REVISA = '"+ cRevisa +"' AND "
		cQuery += "CNA.D_E_L_E_T_ = ''"
		
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"CNASUM",.F.,.T.)
		TCSetField( "CNASUM", "CNA_VLTOT", "N", TamSX3("CNA_VLTOT")[1], TamSX3("CNA_VLTOT")[2] )
		TCSetField( "CNASUM", "CNA_SALDO", "N", TamSX3("CNA_SALDO")[1], TamSX3("CNA_SALDO")[2] )
		
		//Reinicializa totais das planilhas
		nTotPlan := 0
		nSaldo   := 0
		
		CNASUM->( dbGoTop() )
		While !CNASUM->(Eof())
			nTotPlan += CNASUM->CNA_VLTOT
			nSaldo   += CNASUM->CNA_SALDO
			CNASUM->( dbSkip() )
		Enddo
		CNASUM->( dbCloseArea() )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seleciona cronograma contabil                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := "SELECT CNW.* FROM "+ RetSQLName("CNW") +" CNW "
		cQuery += "where CNW.CNW_FILIAL = '"+ xFilial("CNW") +"' AND "
		cQuery += "CNW.CNW_NUMERO = '"+ cCronog +"' AND "
		cQuery += "CNW.CNW_REVISA = '"+ cRevisa +"' AND "
		cQuery += "CNW.D_E_L_E_T_ <> '*' "
		cQuery += "ORDER BY CNW.CNW_PARCEL"
		
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"CNWTMP",.F.,.T.)
		CNWTMP->(DbGoTop())
		
		cNum    := CNWTMP->CNW_NUMERO
		cCCusto := CNWTMP->CNW_CC
		cItemCt := CNWTMP->CNW_ITEMCT
		cClVl   := CNWTMP->CNW_CLVL
		cCount  := CNWTMP->(RecCount()) //Quantidade de registros
		cCtaCtb := CNV->CNV_CONTA
		
		For nx:=1 to len(aStruCNW)
			if CNWTMP->(FieldPos(aStruCNW[nx,1])) > 0 .And. aStruCNW[nx,2] <> "C"
				TCSetField( "CNWTMP", aStruCNW[nx,1], aStruCNW[nx,2], aStruCNW[nx,3], aStruCNW[nx,4] )
			endif
		Next
		CNWTMP->( dbGoTop() )
		
		//Reinicializa total do cronograma
		nTotCronog:=0
		
		While !CNWTMP->(Eof())
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Estrutura do aParcela:                       ³
			//³aParcela[x][1] - Parcela                     ³
			//³aParcela[x][2] - Data Prevista               ³
			//³aParcela[x][3] - Valor Previsto              ³
			//³aParcela[x][4] - Historico                   ³
			//³aParcela[x][5] - Apropriado                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aAdd(aParcela,{CNWTMP->CNW_PARCEL,CNWTMP->CNW_DTPREV,CNWTMP->CNW_VLPREV,CNWTMP->CNW_HIST,CNWTMP->CNW_FLGAPR})
			cParcel    := CNWTMP->CNW_PARCEL
			dUltData   := CNWTMP->CNW_DTPREV
			nTotCronog += CNWTMP->CNW_VLPREV//Soma total do cronograma
			dbSkip()
		EndDo

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valida decrescimo das parcelas    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If oTpCron:NAT = 2 .And. nParcelas > len(aParcela)-1
			Aviso(STR0032,STR0054,{"OK"})//"Atenção"##"O cronograma contábil deve possuir ao menos 1 parcela"
			lRet := .F.
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Adicionando ou Retira Parcelas do Cronograma Contabil    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet
			If nParcelas > 0
				If oTpCron:NAT = 1       // Se for opção Acrescimo (adiciona novas parcelas)
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica data final com o acrescimo de parcelas      ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					dPrevista := dUltData
					cParcPrev := cParcel
					For nx:=1 to nParcelas
						If nDiaPar == 30
							nAvanco  := Day(LastDay(dPrevista))
						Else
							nAvanco := nDiaPar
						EndIf
						dPrevista:=dPrevista+nAvanco
						cParcPrev:=Soma1(cParcPrev)
					Next
					
					If lVldVige .and. dPrevista > Posicione("CN9",1,xFilial("CN9")+cContra+cRevisa,"CN9_DTFIM")			
						Help(" ",1,"CNTA270ULT") //"A quantidade de parcelas é inválida pois ultrapassou a data final do contrato"
						lRet := .F.
					ElseIf (nTamParc==1 .And. Len(cParcPrev)>1) .OR. (nTamParc==2 .And. Len(cParcPrev)>2) .OR. (nTamParc==3 .And. Len(cParcPrev)>3)
						Help(" ",1,"CNTA270NPA")
						lRet := .F.
					Else
						For nX:=1 to nParcelas
							If nDiaPar == 30
								nAvanco  := Day(LastDay(dUltData))
							Else
								nAvanco  := nDiaPar
							EndIf
							cParcel := Soma1(cParcel)
							dUltData:=dUltData+nAvanco
							aAdd(aParcela,{cParcel,dUltData,0,CNWTMP->CNW_HIST,"2"})
						Next nX
					EndIf
					
				Else          // Se for opção Decrescimo (retira as parcelas)
					nVlDecres := 0
					For nX2:=Len(aParcela) to (Len(aParcela)-nParcelas)+1 STEP - 1
						nVlDecres+=aParcela[nX2][3]
						aAdd(aParcDelat,{cCronog,aParcela[nX2][1],aParcela[nX2][2],aParcela[nX2][3],aParcela[nX2][4]})
						aDel(aParcela,nX2)
					Next nX2
					aParcela:=ASize(aParcela,nX2)
					aParcela[Len(aParcela)][3]+=nVlDecres
				Endif
			Endif
		EndIf
		CNWTMP->(dbCloseArea())
		nSaldPlan  := nSaldo	
		
		IF lRet
			//Exibe get dados das parcelas
			CN270GetParc(aParcela,nOpc,aColsParc,aHeadParc,aItVl,nTotCronog,nTotPlan)
			//Avanca para o painel das parcelas
			oWizard:NPanel:=5
		EndIf
	EndIF
EndIf
RestArea(aAreaAnt)
Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN270VisCro ³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Exibe as parcelas do cronograma                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN270VisCro(cExp01,nExp02,nExp03,nExp04,nExp05,aExp06,aExp07, ³±±
±±³          ³            aExp08,oExp09)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp01 - Codigo do cronograma                                ³±±
±±³          ³ nExp02 - Saldo das Planilhas - referencia                    ³±±
±±³          ³ nExp03 - Opcao atual                                         ³±±
±±³          ³ cExp04 - Codigo do Contrato                                  ³±±
±±³          ³ cExp05 - Revisao do contrato                                 ³±±
±±³          ³ aExp06 - Array contendo os itens do cronograma               ³±±
±±³          ³ aExp07 - Array contento o cabecalho do cronograma            ³±±
±±³          ³ aExp08 - Array contendo os valores e quantidades dos itens   ³±±
±±³          ³          do cronograma        (planilha)                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA270                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN270VisCro(cCronog,nSaldPlan,nOpc,cContra,cRevisa,aColsParc,aHeadParc,aItVl,cNumCro,cCtaCtb)
Local aParcela  := {}
Local aStrucCNW := CNW->(dbStruct())
Local cQuery    := ""
Local nx        := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona no contrato           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("CN9")
dbSetOrder(1)
dbSeek(xFilial("CN9")+cContra+cRevisa)

nTotCronog := nTotPlan := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula total das planilhas                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                  
cQuery := "Select CNA.CNA_VLTOT from "+ RetSQLName("CNA") +" CNA "
cQuery += "where CNA.CNA_FILIAL = '"+ xFilial("CNA") +"' AND "
cQuery += "CNA.CNA_CONTRA = '"+ cContra +"' AND "
cQuery += "CNA.CNA_REVISA = '"+ cRevisa +"' AND "
cQuery += "CNA.CNA_NUMERO = '"+ cPlanil +"' AND "
cQuery += "CNA.D_E_L_E_T_ <> '*'"

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CNATMP", .F., .F. )
                 	
If !CNATMP->(Eof())
	nTotPlan := CNATMP->CNA_VLTOT
EndIf

CNATMP->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona o cronograma                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "Select CNW.*,CNV.* from "+ RetSQLName("CNV") +" CNV, "+ RetSQLName("CNW") +" CNW WHERE "
cQuery += "CNV.CNV_FILIAL = '"+ xFilial("CNV") +"' AND "
cQuery += "CNW.CNW_FILIAL = '"+ xFilial("CNW") +"' AND "
cQuery += "CNV.CNV_CONTRA = '"+ cContra +"' AND "
cQuery += "CNV.CNV_REVISA = '"+ cRevisa +"' AND "
cQuery += "CNV.CNV_PLANIL = '"+ cPlanil +"' AND "
If cNumCro != Nil
	cQuery += "CNV.CNV_NUMERO = '"+cNumCro+"' AND "
EndIf
cQuery += "CNW.CNW_NUMERO = CNV.CNV_NUMERO  AND "
cQuery += "CNW.CNW_CONTRA = CNV.CNV_CONTRA AND "
cQuery += "CNW.CNW_REVISA = CNV.CNV_REVISA AND "
cQuery += "CNV.D_E_L_E_T_ = ' '  AND "
cQuery += "CNW.D_E_L_E_T_ = ' ' "
cQuery += "ORDER BY CNW.CNW_PARCEL"

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CNWTMP", .F., .F. )

For nx:=1 to len(aStrucCNW)
	if CNWTMP->(FieldPos(aStrucCNW[nx,1])) > 0 .And. aStrucCNW[nx,2] <> "C"
		TCSetField( "CNWTMP", aStrucCNW[nx,1], aStrucCNW[nx,2], aStrucCNW[nx,3], aStrucCNW[nx,4] )
	endif                                     
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posicionando as Variaveis para exibição      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cCCusto :=ALLTRIM(CNWTMP->CNW_CC)
cItemCt :=ALLTRIM(CNWTMP->CNW_ITEMCT)
cClVl   :=ALLTRIM(CNWTMP->CNW_CLVL)
cCtaCtb :=ALLTRIM(CNWTMP->CNV_CONTA)


While !CNWTMP->(Eof())
	aAdd(aParcela,{CNWTMP->CNW_PARCEL,CNWTMP->CNW_DTPREV,CNWTMP->CNW_VLPREV,CNWTMP->CNW_HIST,CNWTMP->CNW_FLGAPR})
	nTotCronog+= CNWTMP->CNW_VLPREV
	CNWTMP->(dbSkip())
EndDo                

CNWTMP->(dbCloseArea())

cValidGet := .F. //Desabilitando os Gets no caso de consultas


//Exibe get dados com as parcelas
CN270GetParc(aParcela,nOpc,aColsParc,aHeadParc,aItVl,nTotCronog,nTotPlan)

//Exibe painel 6 - Parcelas
oWizard:NPanel:=5

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN270VlPn5  ³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Valida o painel de configuracao das parcelas                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN270VlPn5(cExp01,dExp02,nExp03,cExp04,aExp05,nExp06,nExp07   ³±±
±±³          ³           ,cExp08,cExp09,nExp10,aExp11,aExp12,aExp13)        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp01 - Competencia                                         ³±±
±±³          ³ nExp02 - Data prevista da primeira medicao                   ³±±
±±³          ³ nExp03 - Quantidade de parcelas                              ³±±
±±³          ³ nExp04 - Condicao de pagamento                               ³±±
±±³          ³ nExp05 - Planilhas                                           ³±±
±±³          ³ cExp06 - Codigo do contrato                                  ³±±
±±³          ³ cExp07 - Revisao do contrato                                 ³±±
±±³          ³ nExp08 - Total da Planilha                                   ³±±
±±³          ³ lExp09 - Atualizacao de Planilha                             ³±±
±±³          ³ lExp10 - Regera parcelas ao atualizar planilha               ³±±
±±³          ³ nExp11 - Opcao atual                                         ³±±
±±³          ³ aExp12 - Array contendo os itens do cronograma               ³±±
±±³          ³ aExp13 - Array contento o cabecalho do cronograma fisico     ³±±
±±³          ³ aExp14 - Array contendo os valores e quantidades dos itens   ³±±
±±³          ³          do cronograma ficiso (planilha)                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA270                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN270VlPn5(cCompete,dPrevista,nParcelas,cCond,aPlanilha,cContra,cRevisa,nTotPlan,lAtuPlan,lPlanReg,nOpcX,aColsParc,aHeadParc,aItVl,cHistCtb)
Local lRet := .T.
Local dComp := CTOD("01/"+cCompete)
Local nX := 0
Local aParcela := {}
Local nVlParcela := 0
Local nMes, nAno, nAvanco
Local dFimCrono := dPrevista
Local cParcel   := StrZero(0,TamSx3("CNF_PARCEL")[1])//Controla a ordem das parcelas
Local nRest     := 0
Local nParc     := 0 
Local lVldVige  := GetNewPar("MV_CNFVIGE","N") == "N"
Local nTamParc  := TamSx3("CNW_PARCEL")[1]

nTotPlan  := 0

If Empty(cCond)//Valida contrato sem condicao
	Help(" ",1,"CNTA270CON") //"O contrato não possui condição de pagamento configurada"
	lRet := .F.
Elseif Empty(cCompete) .OR. Empty(dPrevista) .OR. Empty(nParcelas)
	Help(" ",1,"CNTA270CAM") //"Preencha todos os campos"
	lRet := .F.
Elseif dprevista < dComp//Compara data da primeira medicao com a competencia
	Help(" ",1,"CNTA270PRE") //"A data de previsão deve ser maior que a competência de início"
	lRet := .F.
EndIF

nMes := VAL(SUBS(cCompete,1,2))
nAno := VAL(SUBS(cCompete,4,4))

CN9->(dbSetOrder(1))
CN9->(dbSeek(xFilial("CN9")+cContra+cRevisa))

If lRet .And. lVldVige
	If nAno < Year(CN9->CN9_DTINIC) .Or. (nAno = Year(CN9->CN9_DTINIC) .And. nMes < Month(CN9->CN9_DTINIC))
		Help(" ",1,"CNTA270CPT") //"Competência de início inválida"
		lRet := .F.
	ElseIf nAno > Year(CN9->CN9_DTFIM) .Or. (nAno = Year(CN9->CN9_DTFIM) .And. nMes > Month(CN9->CN9_DTFIM))
		Help(" ",1,"CNTA270CPT") //"Competência de início inválida"
		lRet := .F.
	ElseIf dPrevista < CN9->CN9_DTINIC .Or. dPrevista > CN9->CN9_DTFIM
		Help(" ",1,"CNTA270DAT") //"Data da primeira medição inválida"
		lRet := .F.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula data final do cronograma             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nx:=1 to nParcelas-1
	If nDiaPar == 30
		nAvanco := Day(LastDay(dFimCrono))
	Else
		nAvanco := nDiaPar
	EndIf
	dFimCrono+= nAvanco
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica data final do cronograma contra     ³
//³data final do contrato                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .And. lVldVige .and. dFimCrono > CN9->CN9_DTFIM
	Help(" ",1,"CNTA270ULT") //"A quantidade de parcelas é inválida pois ultrapassou a data final do contrato"
	lRet := .F.
EndIf

If lRet .And. nTamParc == 1 .And. nParcelas > 35
	Help(" ",1,"CNTA270NPA")
	lRet := .F.
EndIf

If lRet

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula o total das planilhas                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lAtuPlan
		For nX := 1 to len(aPlanilha)
			TRBCNA->(dbgoto(aPlanilha[nX][1]))
			nTotPlan +=	TRBCNA->CNA_VLTOT
		Next
	Else
		nTotPlan := CNA->CNA_VLTOT
	EndIf
	
	nTotCronog := nTotPlan
	
	nVlParcela := nTotPlan/nParcelas //Valor das parcelas
	
	If lRet
		For nX := 1 to nParcelas
			cParcel := Soma1(cParcel)
			
			nParc    := Round(nVlParcela,TamSx3("CNW_VLPREV")[2])
			cHistor  := Space(TamSx3("CNW_HIST")[1])
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calcula valor restante do arrendondamento³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nRest += nVlParcela-nParc
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Estrutura do aParcela:                       ³
			//³aParcela[x][1] - Parcela                     ³
			//³aParcela[x][2] - Data                        ³
			//³aParcela[x][3] - Valor Parcel                ³
			//³aParcela[x][4] - Historico                   ³
			//³aParcela[x][5] - Apropriado                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aAdd(aParcela,{cParcel,	dPrevista,nParc,cHistCtb,"2"})
			nMes     := Month(dPrevista)
			nAno     :=Year(dPrevista)
			If nDiaPar == 30
				nAvanco  :=Day(LastDay(dPrevista))//Calcula dias para o proximo mes
			Else
			    nAvanco := nDiaPar
			EndIf
			dPrevista:=dPrevista+nAvanco

		Next
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica valor restante do arredondamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nRest != 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Adiciona valor restante na ultima parcela³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aParcela[len(aParcela)][3] += nRest
	EndIf
	
	//Exibe a getdados das parcelas
	CN270GetParc(aParcela,@nOpcX,aColsParc,aHeadParc,aItVl,@nTotCronog,@nTotPlan)
EndIf
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN270GetParc³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Monta o getdados do painel 6 com as parcelas do cronograma    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN270GetParc(aExp01,nExp02,nExp03,nExp04,lExp05)              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aExp01 - Array com os valores das parcelas                   ³±±
±±³          ³          aExp01[x][1] - Numero da Parcela                    ³±±
±±³          ³          aExp01[x][2] - Competencia                          ³±±
±±³          ³          aExp01[x][3] - Valor Previsto                       ³±±
±±³          ³          aExp01[x][4] - Valor Real                           ³±±
±±³          ³          aExp01[x][5] - Saldo                                ³±±
±±³          ³          aExp01[x][6] - Vencimento                           ³±±
±±³          ³          aExp01[x][7] - Previsao de Medicao                  ³±±
±±³          ³          aExp01[x][8] - Data real de Medicao                 ³±±
±±³          ³ nExp02 - Opcao atual                                         ³±±
±±³          ³ nExp03 - Montante do cronograma - Referencia                 ³±±
±±³          ³ nExp04 - Montante das planilhas                              ³±±
±±³          ³ lExp05 - Informa se o contrato mantem controle fisico        ³±±
±±³          ³ nExp06 - Valor total do cronograma                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA270                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN270GetParc(aParcela,nOpcX,aColsParc,aHeadParc,aItVl,nTotCronog,nTotPlan)
Local nX
Local aCpo     := {"CNW_DTPREV","CNW_VLPREV","CNW_HIST","CNW_CC","CNW_ITEMCT","CNW_CLVLL"}  // Campos que poderão ser alterados
Local cCampos  := "CNW_PARCELA|CNW_DTPREV|CNW_VLPREV|CNW_HIST|CNW_FLGAPR" // Campos que serão exibidos na GetDados
Local aHeader  := {}
Local aCols    := {}
Local aRetCnw  := {}

aHeader := {}
aCols   := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem do aHeader do Cronograma CNW          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(1)
If dbSeek("CNW", .F.)
	While !Eof() .And. SX3->X3_ARQUIVO=="CNW"
		If ( X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL) .And. AllTrim(SX3->X3_CAMPO) $ cCampos
			AAdd(aHeader,{AllTrim(X3Titulo()),;
			AllTrim(SX3->X3_CAMPO),;
			SX3->X3_PICTURE,;
			SX3->X3_TAMANHO,;
			SX3->X3_DECIMAL,;
			SX3->X3_VALID,;
			SX3->X3_USADO,;
			SX3->X3_TIPO,;
			SX3->X3_F3,;
			SX3->X3_CONTEXT})
		EndIf
		dbSkip()
	EndDo
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa ponto de entrada para customização das parcelas do cronograma ³
//³ contabil																	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("CN270CNW")
	aRetCnw := ExecBlock("CN270CNW",.F.,.F.,{aParcela,nOpcX,aColsParc,aHeadParc,aItVl,nTotCronog,nTotPlan})
	If ValType(aRetCnw)=="A"
		aParcela  := aClone(aRetCnw)
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem do aCols com as parcelas              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 To len(aParcela)
	aAdd(aCols,Array(Len(aHeader)+1))
	aCols[nX,1] := aParcela[nX][1]
	aCols[nX,2] := aParcela[nX][2]
	aCols[nX,3] := aParcela[nX][3]
	aCols[nX,4] := aParcela[nX][4]
	aCols[nX,5] := aParcela[nX][5]
	aCols[Len(aCols),Len(aHeader)+1] := .F.
Next i

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta GetDados                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGetCtb := MsNewGetDados():New(040,005,120,285,IIF(nOpcX=3 .Or. nOpcX=4,GD_UPDATE,0),,,,aCpo,,,,,,oWizard:oMPanel[6],aHeader,aCols)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza saldo disponivel           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSaldDist:cTitle  := Transform(nTotPlan-nTotCronog,PesqPict("CNW","CNW_VLPREV"))

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN270AtuVal ³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Recalcula montante do cronograma e saldo disponivel           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN210AtuVal()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA270                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN270AtuVal()
Local nX
Local aCols  := {}
Local aHeader:= {}
Local nPos1  := 0

aCols   := oGetCtb:aCols
aHeader := oGetCtb:aHeader

nPos1 := aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "CNW_VLPREV"})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Recalculo do Montante do Cronograma e Saldo a Distribuir    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTotCronog := 0
For nX := 1 To Len(aCols)
	If nX == oGetCtb:nat
		nTotCronog += Round(M->CNW_VLPREV,TamSX3("CNW_VLPREV")[2])
		aCols[nX,nPos1] := M->CNW_VLPREV
	Else
		nTotCronog += Round(aCols[nX,nPos1],TamSX3("CNW_VLPREV")[2])
		aCols[nX,nPos1] := aCols[nX,nPos1]
	EndIf
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Altera componentes do painel                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oTotCronog:cTitle := Transform(nTotCronog,PesqPict("CNW","CNW_VLPREV"))
oSaldDist:cTitle  := Transform(nTotPlan-nTotCronog,PesqPict("CNW","CNW_VLPREV"))

oGetCtb:aCols	:= aCols 
oGetCtb:oBrowse:Refresh()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN270VldVal ³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Valida alteracao no valor de parcela                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN270VldVal()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA270                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN270VldVal()
Local lRet := .T.
Local nPos1 := 0
Local oModel		:= FWModelActive()
Local lMVC			:= ValType(oModel) <> "U" .And. nModulo <> 28

If !lMVC
	aScan(oGetCtb:aHeader,{ |x| UPPER(AllTrim(x[2])) == "CNW_VLPREV"})
	
	o:bEditCol := { || CN270AtuVal()}//Atualiza montante
EndIf

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN270Grava  ³ Autor ³ Marcelo Custodio                    ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Realiza a gravacao do cronograma                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN270Grava(nExp01,nExp02,nExp03,nExp04,lExp05,lExp06,nExp07,lExp08,nExp09)  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp01 - Array com as planilhas selecionadas                               ³±±
±±³          ³ nExp02 - Contrato                                                          ³±±
±±³          ³ nExp03 - Revisao                                                           ³±±
±±³          ³ nExp04 - Cronograma                                                        ³±±
±±³          ³ lExp05 - Atualizacao de planilha                                           ³±±
±±³          ³ lExp06 - Regera parcelas ao atualizar planilha                             ³±±
±±³          ³ nExp07 - Opcao                                                             ³±±
±±³          ³ aExp08 - Acols das Parcelas                                                ³±±
±±³          ³ nExp09 - Header das Parcelas                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA270                                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN270Grava(aPlanilha,cContra,cRevisa,cCron,lAtuPlan,lPlanReg,nOpc,aColsParc,aHeadParc,aItVl,cCtaCtb,nTaxa)
Local lRet    := .T.
Local nX      := 0
Local nY      := 0
Local nPos1   := 0
Local nPos2   := 0
Local nPos3   := 0
Local nPos4   := 0
Local nPos5   := 0
Local nPos6   := 0
Local nPos7   := 0
Local nPos8   := 0
Local nPos9   := 0
Local cFilCod := ""
Local nPosCpo := 0
Local cAlias  :=""
Local nPosIt  :=0
Local nPosItm := 0
Local cFilCNW := ""
Local nW	  := 0

dbSelectArea("CN9")
dbSetOrder(1)
dbSeek(xFilial("CN9")+cContra+cRevisa)

If !(nOpc == 5)
	lRet := cn270Valid()
EndIf

If lRet .And. Round(nTotCronog,2) != Round(nTotPlan,2)
	Help(" ",1,"CNTA270MON") //"O montante do cronograma deve ser igual ao montante das planilhas"
	lRet := .F.
EndIf

If (lRet == .T. .And. (nOpc == 3 .OR. nOpc == 4 .OR. nOpc == 5))
	nPos1 := aScan(oGetCtb:aHeader,{ |x| UPPER(AllTrim(x[2])) == "CNW_PARCEL"})
	nPos2 := aScan(oGetCtb:aHeader,{ |x| UPPER(AllTrim(x[2])) == "CNW_DTPREV"})
	nPos3 := aScan(oGetCtb:aHeader,{ |x| UPPER(AllTrim(x[2])) == "CNW_VLPREV"})
	nPos4 := aScan(oGetCtb:aHeader,{ |x| UPPER(AllTrim(x[2])) == "CNW_HIST"})
	
	lRet:=CN270VlDt()
	
	For nW := 1 to Len(oGetCtb:aCols)
		If oGetCtb:aCols[nW][nPos3] == 0
			Help(" ",1,"CNTA270ZER") //"Não é permitido incluir parcelas com valor zerado"
			lRet := .F.
		EndIf
	Next
	
	If lRet
		cFilCod := xFilial("CNW")
		dbSelectArea("CNW")
		dbSetOrder(1)
		
			If nOpc ==3 .OR. (lAtuPlan .And. lPlanReg)//Inclusao ou alteracao de parcela ou alteracao de planilha com geracaod e parcelas
			Begin Transaction
				
				If nOpc == 3
					cNumCron := GetSX8Num("CNW","CNW_NUMERO") //numero sequencial do cronograma contabil			
				Else
					cNumCron := cCron
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Exclui parcelas caso tenham sido alteradas    ³
				//³para manter controle da numeracao             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If (lAtuPlan .And. lPlanReg)
					cFilCod := xFilial("CNV")
					dbSelectArea("CNV")
					dbSetOrder(1)
					dbSeek(cFilCod+cContra+cRevisa+cNumCron)
					While !Eof() .And. CNV->CNV_FILIAL == cFilCod .And. CNV->CNV_CONTRA == cContra .And. CNV->CNV_REVISA == cRevisa .And. CNV->CNV_NUMERO == cNumCron
						RecLock("CNV",.F.)
						dbDelete()
						MsUnLock()
						dbSkip()
					EndDo
					
					cFilCod := xFilial("CNW")
					dbSelectArea("CNW")
					dbSetOrder(1)
					dbSeek(cFilCod+cContra+cRevisa+cNumCron)
					While !Eof() .And. CNW->CNW_FILIAL == cFilCod .And. CNW->CNW_CONTRA == cContra .And. CNW->CNW_REVISA == cRevisa .And. CNW->CNW_NUMERO == cNumCron
						RecLock("CNW",.F.)
						dbDelete()
						MsUnLock()
						dbSkip()
					EndDo				
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Gravando o CNW - ITENS DO CRONOGRAMA CONTABIL ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
				For nx := 1 to len(oGetCtb:aCols)
					RecLock("CNW",.T.)
					CNW->CNW_FILIAL := cFilCod
					CNW->CNW_NUMERO := cNumCron
					CNW->CNW_CONTRA := cContra
					CNW->CNW_REVISA := cRevisa
					CNW->CNW_PARCEL := oGetCtb:aCols[nX][nPos1]
					CNW->CNW_COMPET := strzero(Month(oGetCtb:aCols[nX][nPos2]),2)+"/"+strzero(Year(oGetCtb:aCols[nX][nPos2]),4)
					CNW->CNW_DTPREV := oGetCtb:aCols[nX][nPos2]
					CNW->CNW_VLPREV := oGetCtb:aCols[nX][nPos3]
					CNW->CNW_HIST   := oGetCtb:aCols[nX][nPos4]
					CNW->CNW_CC     := cCCusto
					CNW->CNW_ITEMCT := cItemCt
					CNW->CNW_CLVL   := cClVl
					CNW->CNW_FLGAPR := "2"
					MsUnLock()
				Next
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Gravando CNV CABECALHO DO CRONOGRAMA CONTABIL ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RecLock("CNV",.T.)
				CNV->CNV_FILIAL := cFilCod
				CNV->CNV_CONTRA := cContra
				CNV->CNV_NUMERO := cNumCron
				CNV->CNV_PLANIL := aPlanilha[1][2]
				CNV->CNV_CONTA  := cCtaCtb
				CNV->CNV_TXMOED := nTaxa
				If lPeriod
					CNV->CNV_PERIOD := AllTrim(Str(oTpPeriod:nat))
					CNV->CNV_DIAPAR := nDiaPar
				EndIf
				MsUnLock()
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Gravando codigo do cronograma Contabil no CNA ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
				DbSelectArea("CNA")
				If DbSeek(xFilial("CNA")+cContra+cRevisa+aPlanilha[1][2])
					RecLock("CNA",.F.)
					CNA->CNA_CRONCT := CNV->CNV_NUMERO
					MsUnLock()
				Endif
				
				ConfirmSX8()
				lAtuPlan:= .T.
				MsgInfo(STR0038)

			End Transaction

			ElseIf nOpc == 4//Alteracao
			Begin Transaction
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Gravando CNV CABECALHO DO CRONOGRAMA CONTABIL ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RecLock("CNV",.F.)
				CNV->CNV_CONTA  := cCtaCtb
				CNV->CNV_TXMOED := nTaxa
				MsUnLock()
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Lendo e alterando os Itens do Cronograma Contabil ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nx := 1 to len(oGetCtb:aCols)
					DbSelectArea("CNW")
					dbSetOrder(1)
					If DbSeek(xFilial("CNW")+cContra+cRevisa+cCronog+oGetCtb:aCols[nX][nPos1])
						RecLock("CNW",.F.)
						CNW->CNW_FILIAL := cFilCod
						CNW->CNW_NUMERO := cCronog
						CNW->CNW_CONTRA := cContra
						CNW->CNW_REVISA := cRevisa
						CNW->CNW_PARCEL := oGetCtb:aCols[nX][nPos1]
						CNW->CNW_COMPET := strzero(Month(oGetCtb:aCols[nX][nPos2]),2)+"/"+strzero(Year(oGetCtb:aCols[nX][nPos2]),4)
						CNW->CNW_DTPREV := oGetCtb:aCols[nX][nPos2]
						CNW->CNW_VLPREV := oGetCtb:aCols[nX][nPos3]
						CNW->CNW_HIST   := oGetCtb:aCols[nX][nPos4]
						CNW->CNW_CC     := cCCusto
						CNW->CNW_ITEMCT := cItemCt
						CNW->CNW_CLVL   := cClVl
						CNW->CNW_FLGAPR := "2"
						MsUnLock()
					Else  // Caso nao encontre entede-se registro novo
						RecLock("CNW",.T.)
						CNW->CNW_FILIAL := cFilCod
						CNW->CNW_NUMERO := cCronog
						CNW->CNW_CONTRA := cContra
						CNW->CNW_REVISA := cRevisa
						CNW->CNW_PARCEL := oGetCtb:aCols[nX][nPos1]
						CNW->CNW_COMPET := strzero(Month(oGetCtb:aCols[nX][nPos2]),2)+"/"+strzero(Year(oGetCtb:aCols[nX][nPos2]),4)
						CNW->CNW_DTPREV := oGetCtb:aCols[nX][nPos2]
						CNW->CNW_VLPREV := oGetCtb:aCols[nX][nPos3]
						CNW->CNW_HIST   := oGetCtb:aCols[nX][nPos4]
						CNW->CNW_CC     := cCCusto
						CNW->CNW_ITEMCT := cItemCt
						CNW->CNW_CLVL   := cClVl
						CNW->CNW_FLGAPR := "2"
						MsUnLock()
					Endif
				Next
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Deletando Itens do Cronograma Contabil            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Len(aParcDelat)>0
					For nX := 1 to len(aParcDelat)
						DbSelectArea("CNW")
						dbSetOrder(1)
						If DbSeek(xFilial("CNW")+cContra+cRevisa+aParcDelat[nX][1]+aParcDelat[nX][2])
							RecLock("CNW",.F.)
							Delete
							MsUnLock()
						Endif
					Next nX
				Endif
			
			ConfirmSX8()
				MsgInfo(STR0050)//"Cronograma alterado com sucesso"
				
			End Transaction
			
			ElseIf nOpc == 5//Exclusao
			Begin Transaction
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Limpa o campo CNA->CNA_CRONCT na Exclusao do cronograma contabil CNV CNW³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DbSelectArea("CNA")
				If DbSeek(xFilial("CNA")+cContra+cRevisa+cPlanil)
					RecLock("CNA",.F.)
					CNA->CNA_CRONCT := ""
					MsUnLock()
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Exclui cabeçalio do cronograma contabil CNV ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("CNV")
				dbSetOrder(1) //CNV_CONTRA+CNV_NUMERO
				If dbSeek(xFilial("CNV")+cContra+cRevisa+cCron)
					RecLock("CNV",.F.)
					dbDelete()
					MsUnlock()
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Exclui Itens do Cronograma Contabil           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DbSelectArea("CNW")
				dbSetOrder(1)	// CNW_FILIAL+CNW_CONTRA+CNW_REVISA+CNW_NUMERO+CNW_PARCEL
				cFilCNW := xFilial("CNW")
				If dbSeek(cFilCNW+cContra+cRevisa+cCron)
					While !Eof() .And. CNW->CNW_FILIAL == cFilCNW .And. CNW->CNW_CONTRA == cContra .And. CNW->CNW_REVISA == cRevisa .And. CNW->CNW_NUMERO == cCron 
						RecLock("CNW",.F.)
						dbDelete()
						MsUnLock()
						dbSkip()
					EndDo
				EndIf
			
			ConfirmSX8()
				MsgInfo(STR0049)//"Cronograma excluido com sucesso"
			
		End Transaction
		Endif
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Executa PE apos a gravacao      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ExistBlock("CN270GRV")
			ExecBlock("CN270GRV",.F.,.F.,{nOpc})
		EndIf
	EndIf
EndIf        

Return lRet       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³CN270VlDt ³ Autor ³ Robson Nayland        ³ Data ³09.11.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Valida as datas para não se repetirem                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CN270VlDt()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA270                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CN270VlDt()

Local x1
Local x2
Local dValidDt
Local nRepet := 0

lRet:= .T.

For x1:=1 to Len(oGetCtb:aCols)
    dValidDt:=oGetCtb:aCols[x1][2]
    For x2:=1 to Len(oGetCtb:aCols)
        If oGetCtb:aCols[x2][2]=dValidDt
           nRepet++
           If nRepet>1
      			Help(" ",1,"CNTA270DTA") //Não poderá gerar o cronograma contabil devido parcelas estarem com datas igual.
      			lRet:= .F.
               Exit
           Endif
        Endif
    Next x2
    If lRet= .F.           
       Exit
    Endif
    nRepet := 0
Next x1

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³CN270Perio³ Autor ³ Felipe Toledo Bittar  ³ Data ³ 03/10/2008   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel pela periodicidade entre as parcelas do     ³±±
±±³          ³ cronograma                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CN270Perio()

If oTpPeriod:nat == 1
	nDiaPar := 30
	lDias	:= .F.
ElseIf oTpPeriod:nat == 2
	nDiaPar := 15
	lDias	:= .F.
Else
	lDias := .T.
EndIf

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³AjHelp     ³ Autor ³ Felipe Bittar        ³ Data ³24.11.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao utilizada para incluir novos helps                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA270                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjHelp()

Local aHlpP	:=	{}
Local aHlpE	:=	{}
Local aHlpS	:=	{}

aAdd (aHlpP, "O tamanho do campo CNW_PARCEL não      ")
aAdd (aHlpP, "permite a configuração da quantidade de")
aAdd (aHlpP, "parcelas inserida.")
aAdd (aHlpE, "The size of the field CNW_PARCEL does ")
aAdd (aHlpE, "not allow configuration of inserted   ")
aAdd (aHlpE, "installment amount.")
aAdd (aHlpS, "El tamano del campo CNW_PARCEL no      ")
aAdd (aHlpS, "permite la configuracion de la cantidad")
aAdd (aHlpS, "de cuotas incluida.")
PutHelp ("PCNTA270NPA", aHlpP, aHlpE, aHlpS, .T.)
//
aHlpP	:=	{}
aHlpE	:=	{}
aHlpS	:=	{}
aAdd (aHlpP, "Verifique o tamanho do Grupo de Campos ")
aAdd (aHlpP, "de Parcelas no Módulo Configurador do  ")
aAdd (aHlpP, "sistema.")
aAdd (aHlpE, "Check the size of Installment Field    ")
aAdd (aHlpE, "in system Configurator module.")
aAdd (aHlpS, "Verifique el tamano del Grupo de Campos")
aAdd (aHlpS, "de Cuotas en el Modulo de Configuracion")
aAdd (aHlpS, "del sistema.")
PutHelp ("SCNTA270NPA", aHlpP, aHlpE, aHlpS, .T.)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cadastro do help da variável dPrevista relacionada ao campo CNW_DTPREV - Data Prevista da 1a Medicao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHlpP	:=	{}
aHlpE	:=	{}
aHlpS	:=	{}
aAdd (aHlpP, "Data prevista da primeira ")
aAdd (aHlpP, "medição/entrega.")
aAdd (aHlpE, "Estimated date of first ")
aAdd (aHlpE, "measurement/delivery.")
aAdd (aHlpS, "Fecha prevista de la primera ")
aAdd (aHlpS, "medición/entrega.")
PutHelp("PDPREVISTA", aHlpP, aHlpE, aHlpS,.F.)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cadastro do help da variável cPeriod relacionada ao campo CNV_PERIOD - Tipo da periodicidade ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHlpP	:=	{}
aHlpE	:=	{}
aHlpS	:=	{}
aAdd (aHlpP, "Tipo da periodicidade.")
aAdd (aHlpE, "Periodicity type.")
aAdd (aHlpS, "Tipo de la periodicidad.")
PutHelp("PCPERIOD", aHlpP, aHlpE, aHlpS,.F.)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cadastro do help da variável nDiaPar relacionada ao campo CNV_DIAPAR - Dias entre as parcelas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHlpP	:=	{}
aHlpE	:=	{}
aHlpS	:=	{}
aAdd (aHlpP, "Dias entre as parcelas.")
aAdd (aHlpE, "Days amont installments.")
aAdd (aHlpS, "Dias entre las cuotas.")
PutHelp("PNDIAPAR", aHlpP, aHlpE, aHlpS,.F.)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cadastro do help a variável cItemCT relacionada ao campo CNW_ITEMCT - Item contabil ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHlpP	:=	{}
aHlpE	:=	{}
aHlpS	:=	{}
aAdd (aHlpP, "Item contábil.")
aAdd (aHlpE, "Accounting item.")
aAdd (aHlpS, "Item contable.")
PutHelp("PCITEMCT", aHlpP, aHlpE, aHlpS,.F.)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cadastro do help da variável cClVl relacionada ao campo CNW_CLVL - Classe de Valor ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHlpP	:=	{}
aHlpE	:=	{}
aHlpS	:=	{}
aAdd (aHlpP, "Classe de valor da parcela.")
aAdd (aHlpE, "Installment amount class.")
aAdd (aHlpS, "Clase de valor de la cuota.")
PutHelp("PCCLVL", aHlpP, aHlpE, aHlpS,.F.)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cadastro do help da variável cCtaCtb relacionada ao campo CNV_CONTA - Conta contábil ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHlpP	:=	{}
aHlpE	:=	{}
aHlpS	:=	{}
aAdd (aHlpP, "Conta contábil do cronograma.")
aAdd (aHlpE, "Schedule ledger account.")
aAdd (aHlpS, "Cuenta contable del cronograma.")
PutHelp("PCCTACTB", aHlpP, aHlpE, aHlpS,.F.)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cadastro do help CNTA270ZER informando que não é possível incluir parcela com valor zerado ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHlpP	:=	{}
aHlpE	:=	{}
aHlpS	:=	{}
aAdd (aHlpP, "Não é permitido incluir parcelas com   ")
aAdd (aHlpP, "valor zerado.")
aAdd (aHlpE, "Not allowed to include zero valued     ")
aAdd (aHlpE, "installment.")
aAdd (aHlpS, "No es permitido incluir cuotas con     ")
aAdd (aHlpS, "valor cerado")
PutHelp("PCNTA270ZER", aHlpP, aHlpE, aHlpS,.F.)

Return Nil

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³AjustaSX3  ³ Autor ³ Microsiga S/A        ³ Data ³22/10/09  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao utilizada para ajustar o dicionario SX3             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX3()
Local aAreaAnt := GetArea()
Local aAreaSX3 := SX3->(GetArea())


dbSelectArea("SX3")
dbSetOrder(2)

If dbSeek("CNW_VLPREV") .And. (SX3->X3_VALID != "CN270VldVal() .And. Positivo()") 
	RecLock("SX3",.F.)
	SX3->X3_VALID := "CN270VldVal() .And. Positivo()"
	MsUnlock()
EndIf            

If dbSeek("CNW_DTPREV") .And. (SX3->X3_VALID != "CN270VldDt()") 
	RecLock("SX3",.F.)
	SX3->X3_VALID := "CN270VldDt()"
	MsUnlock()
EndIf


If dbSeek("CNW_CC") .And. (SX3->X3_VALID != '(Vazio().Or.ExistCpo("CTT"))') 
	RecLock("SX3",.F.)
	SX3->X3_VALID := '(Vazio().Or.ExistCpo("CTT"))'
	SX3->X3_F3    := 'CTT'
	MsUnlock()
EndIf

If dbSeek("CNW_ITEMCT") .And. (SX3->X3_VALID != '(Vazio().Or.ExistCpo("CTD"))') 
	RecLock("SX3",.F.)
	SX3->X3_VALID := '(Vazio().OR.ExistCpo("CTD"))'
	SX3->X3_F3    := 'CTD'
	MsUnlock()
EndIf    

If dbSeek("CNW_CLVL") .And. (SX3->X3_VALID != '(Vazio().OR.ExistCpo("CTH"))') 
	RecLock("SX3",.F.)
	SX3->X3_VALID := '(Vazio().OR.ExistCpo("CTH"))'
	SX3->X3_F3    := 'CTH'
	MsUnlock()
EndIf  

If dbSeek("CNV_CONTA") .And. (SX3->X3_F3 != 'CT1') 
	RecLock("SX3",.F.)
	SX3->X3_F3    := 'CT1'
	MsUnlock()
EndIf   

If dbSeek("CNV_TXMOED") .And. (SX3->X3_VALID != 'Positivo()') 
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'Positivo()'
	MsUnlock()
EndIf

RestArea(aAreaSX3)
RestArea(aAreaAnt)
Return           

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CN270VldDt³ Autor ³ Aline Sebrian         ³ Data ³26/10/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida data prevista do cronograma contábil.               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CN270VldDt()
Local lRet       := .T.
Local nPosDtPrv  := 0
Local nTot       := 0
Local nAtual     := 0
Local dData  	 := &(Readvar())        
Local lVldVige   := GetNewPar("MV_CNFVIGE","N") == "N"        
Local dInicio	 := CtoD("")
Local dFim	 	 := CtoD("")
Local oModel		:= FWModelActive()
Local oModelCNW		:= Nil
Local lMVC			:= ValType(oModel) <> "U" .And. nModulo <> 28

If !lMVC
	nPosDtPrv  	:= aScan(oGetCtb:aHeader,{ |x|  UPPER(AllTrim(x[2])) == "CNW_DTPREV"})
	nTot       	:= len(oGetCtb:aCols)
	nAtual     	:= oGetCtb:OBROWSE:NAT
	dInicio	 	:= CN9->CN9_DTINIC
	dFim		:= CN9->CN9_DTFIM
Else
	oModelCNW 	:= oModel:GetModel("CNWDETAIL")
	
	nTot       	:= oModelCNW:Length()
	nAtual     	:= oModelCNW:nLine		
	dInicio	 	:= FWFldGet("CN9_DTINIC")
	dFim		:= FWFldGet("CN9_DTFIM")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a previsao ultrapassa a proxima parcela se houver  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lMVC .AND. ( nAtual < nTot .And. oGetCtb:aCols[nAtual+1,nPosDtPrv] <= dData .Or. ;
	(lVldVige .And. (dData < dInicio .Or. dData > dFim)) )
	lRet := .F.

ElseIf lMVC

	If (nAtual < nTot)
	
		oModelCNW:GoLine( nAtual+1 )
		
		If oModelCNW:GetValue("CNW_DTPREV") <= dData
			lRet := .F.		
		EndIf

		oModelCNW:GoLine( nAtual )

	ElseIf lVldVige .AND. ( dData < dInicio .OR. dData > dFim ) 
		lRet := .F.
	EndIf

EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CN270Valid³ Autor ³ Aline Sebrian         ³ Data ³06/12/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida os campos SX3 do cronograma contábil.               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function cn270Valid()
Local lRet := .T.                                             


//Verifica se opcao Obrigatoria está ativa no Configurador do sistema
DbSelectArea("SX3")
DbSetOrder(2)
If MsSeek("CNW_CC")
	If SX3->X3_VISUAL == "A" .And. X3Uso(SX3->X3_USADO) .And. (SubStr(BIN2STR(SX3->X3_OBRIGAT),1,1) == "x").And.Empty(cCCusto)
		Help("",1,"GETOBG",,STR0062+STR0063,2) 
		lRet := .F.
	EndIf
EndIf	

If lRet .And. MsSeek("CNW_ITEMCT")
	If SX3->X3_VISUAL == "A" .And. X3Uso(SX3->X3_USADO) .And. (SubStr(BIN2STR(SX3->X3_OBRIGAT),1,1) == "x").And.Empty(cItemCt)
		Help("",1,"GETOBG",,STR0062+STR0064,2) 
		lRet := .F.
	EndIf
EndIf	

If lRet .And. MsSeek("CNW_CLVL")
	If SX3->X3_VISUAL == "A" .And. X3Uso(SX3->X3_USADO) .And. (SubStr(BIN2STR(SX3->X3_OBRIGAT),1,1) == "x").And.Empty(cClvl)
		Help("",1,"GETOBG",,STR0062+STR0065,2) 
		lRet := .F.
	EndIf
EndIf	 

If lRet .And. MsSeek("CNW_HIST")
	If SX3->X3_VISUAL == "A" .And. X3Uso(SX3->X3_USADO) .And. (SubStr(BIN2STR(SX3->X3_OBRIGAT),1,1) == "x").And.Empty(cHistCtb)
		Help("",1,"GETOBG",,STR0062+"Histórico",2) 
		lRet := .F.
	EndIf
EndIf

If lRet .And. MsSeek("CNV_CONTA")
	If SX3->X3_VISUAL == "A" .And. X3Uso(SX3->X3_USADO) .And. (SubStr(BIN2STR(SX3->X3_OBRIGAT),1,1) == "x").And.Empty(cCtaCtb)
		Help("",1,"GETOBG",,STR0062+STR0060,2) 
		lRet := .F.
	EndIf
EndIf

If lRet .And. MsSeek("CNV_TXMOED")
	If SX3->X3_VISUAL == "A" .And. X3Uso(SX3->X3_USADO) .And. (SubStr(BIN2STR(SX3->X3_OBRIGAT),1,1) == "x").And.Empty(nTaxa)
		Help("",1,"GETOBG",,STR0062+STR0061,2) 
		lRet := .F.
	EndIf
EndIf

Return lRet
