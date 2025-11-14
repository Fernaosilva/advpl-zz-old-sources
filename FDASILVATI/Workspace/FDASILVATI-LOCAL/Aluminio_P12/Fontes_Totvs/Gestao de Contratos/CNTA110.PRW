#INCLUDE "CNTA110.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "ApWizard.CH"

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
±±³Fun‡ao    ³ CNTA110  ³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Manutencao de Cronogramas                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CNTA110()                                                  ³±±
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
Function CNTA110()        
Local aIndexCNF     := {}

Local cFiltro       := ""
Local cCn110Fil     := ""   

Private cCadastro   := OemToAnsi(STR0001) //Manutencao de Cronogramas
Private aRotina     := 	MenuDef()
Private bFiltraBrw  := {|| Nil }

AjustaSX3()
AjHelp()       
                  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se foi aplicado o update GCTUPD22³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If CNS->(FieldPos("CNS_ITOR")) == 0
	Final(OemtoAnsi(STR0100))  //"Aplicar o update GCTUPD22 para atualização do Cronograma Físico!!!"
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Filtra MBrowse  			                   	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("CN110FIL")
	cCn110Fil := ExecBlock("CN110FIL",.F.,.F.)
	If ( ValType(cCn110Fil) == "C" ) .And. !Empty(cCn110Fil)
		cFiltro := cCn110Fil
	EndIf
EndIf
If !Empty(cFiltro)
	bFiltraBrw := {|| FilBrowse("CNF",@aIndexCNF,@cFiltro) }
	Eval(bFiltraBrw)
EndIf

mBrowse(6,1,22,75,"CNF")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³CNTA110Fin³ Autor ³ Marcelo Custodio      ³ Data ³24.01.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Valida saida do wizard                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CNTA110Fin(lExp01)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lExp01 - Atualizacao de planilha                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA100                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CNTA110Fin(lAtuPlan)
Local lRet

If MsgYesNo(OemToAnsi(STR0067))//"Deseja cancelar o assistente de cronograma?"
	lRet := .T.
	if lAtuPlan
		MsgAlert(OemToAnsi(STR0068))//"O contrato não poderá se tornar 'Vigente' enquanto o cronograma referente à planilha não for alterado"
	EndIf
EndIf
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³CN110Manut³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Manutencao de Cronogramas                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CN110Manut(cExp01,nExp02,nExp03,aExp04,cExp05,cExo06)      ³±±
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
±±³ Uso      ³ CNTA100                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN110Manut(cAlias,nReg,nOpcX,aCpos,cContra,cRevisa,lAtuPlan,lPlanReg,lVisAprCt)

Local aPlanilha := {}
Local aArea     := GetArea()
Local aTpCron   := {STR0007}
Local aAntecipa := {STR0050,STR0051}

Local dPrevista := dDataBase

Local nParcelas := 0
Local nSaldCont := 0
Local nSaldPlan := 0
Local nParcel   := Space(3)
Local nPerc     := 0.00

Local cCond     := ""
Local cCronog   := ""  
Local cCondPG   := ""
Local cFilCod   := ""
Local cQuery    := ""
Local cCompete  := strzero(Month(dDataBase),2)+"/"+strzero(Year(dDataBase),4)       
Local cFunName  := FunName() 

Local lDist     := .F.
Local lArrasto  := .F.
Local lRet      := .T.
Local lContinua := .T.
Local lTpCron   := .F.
Local lC110vsit := ExistBlock("C110VSIT")  
Local lAtCronog := .T.

Local oOk       := LoadBitmap( GetResources(), "LBTIK" )
Local oNo       := LoadBitmap( GetResources(), "LBNO" )
Local cCampos   := "CNF_FILIAL|CNF_NUMERO|CNF_CONTRA|CNF_MAXPAR|CNF_REVISA|CNF_PERANT|CNF_PERIOD|CNF_DIAPAR|CNF_CONDPG"// Campos excluidos da GetDados
Local oFont
Local oFnt
Local oAntecipa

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
Local aStruCNF  := CNF->(dbStruct())
Local cArqCNF   := ""
Local oBrowse3//Cronogramas

Local oSaldCont
Local oSaldPlan

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do painel de parcelas                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local oDist//Redistribui
Local oArrasto//Arrasto
Local oBtnFsc
Local aTpPeriod := {STR0084,STR0085,STR0086}
Local cPeriod
Local cPerant

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do cronograma fisico                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aColsParc := {}
Local aHeadParc := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variavel de controle de alcada do contrato          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Default lVisAprCt := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis responsaveis pela periodicidade	        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private oTpPeriod
Private oUltimoDia:= NIL
Private lUltimoDia:= .F.      
Private nDiaPar   := 30
Private lDias     := .F.
Private lPeriod   := (CNF->(FieldPos("CNF_PERIOD")) > 0)
Private lCondicao := (CNF->(FieldPos("CNF_CONDPG")) > 0)   
Private cContraCNF:= ""
Private cRevisaCNF:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametro responsavel pela habilitacao da reducao de parcelas do contrato³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private oTpCron//Tipo de acrescimo
If GetMv("MV_CNREDUP")
	aAdd(aTpCron,STR0008)
EndIf

PRIVATE aTela := {}
PRIVATE aGets := {}

Private lRecCronog := .T.
Private aAreaCNF   := CNF->(GetArea())

DEFAULT cContra := Space(TamSX3("CN9_NUMERO")[1])
DEFAULT cRevisa := Space(TamSX3("CN9_REVISA")[1])
DEFAULT lAtuPlan:=.F.
DEFAULT lPlanReg:=.F.

If lCondicao     
	aAdd(aTpPeriod,"Cond. Pgto.")                  
EndIf

If nOpcX != 3
	lContinua := CN240VldUsr(If(lAtuPlan,CNA->CNA_CONTRA,CNF->CNF_CONTRA),If(nOpcX==4,DEF_TRAEDT,If(nOpcX==5,DEF_TRAEXC,DEF_TRAVIS)),.T.,lVisAprCt)
EndIf

If lContinua
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa lancamento do PCO  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PcoIniLan("000357")

	Private nTotPlan  := 0
	Private nTotCronog:= 0
	Private aItVl     := {}	//Valores dos itens, usado pelo cronograma fisico
	Private aHeader   := {}
	Private oTotCronog
	Private oSaldDist			//Saldo a ser distribuido
	Private oGetDados			//Parcelas
	
	dbSelectArea("SX3")
	dbSetOrder(1)
	If dbSeek("CNF", .F.)
		While !Eof() .And. SX3->X3_ARQUIVO=="CNF"
			If ( X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL) .And. !(AllTrim(SX3->X3_CAMPO) $ cCampos) .And. SX3->X3_CAMPO != "CNF_CONDPG"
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

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Adiciona os campos de Alias e Recno ao aHeader para WalkThru.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpcX <> 3
		ADHeadRec("CNF",aHeader)
	EndIf	

	//Carrega variaveis de controle quando o wizard
	//for chamado pela edicao de planilhas
	If lAtuPlan
		cContra   := CNA->CNA_CONTRA
		cRevisa   := CNA->CNA_REVISA
		cCronog   := CNA->CNA_CRONOG  
	
		aAdd(aPlanilha,{CNA->(Recno()),CNA->CNA_NUMERO})
		
		dbSelectArea("CNF")
		dbSetOrder(2)
		
		//Filtra primeira parcela do cronograma       
		cQuery := "SELECT CNF.R_E_C_N_O_ as RECNO,CNF.CNF_COMPET,CNF.CNF_PRUMED,CNF.CNF_MAXPAR  " 
		If lPeriod
			cQuery += ",CNF.CNF_PERIOD,CNF.CNF_DIAPAR "
		EndIf
		
		If lCondicao
			cQuery += ",CNF.CNF_CONDPG "
		EndIf
		
		cQuery += "  FROM " + RetSQLName("CNF") +" CNF "
		cQuery += " WHERE CNF.CNF_FILIAL = '"+ xFilial("CNF") +"'"
		cQuery += "   AND CNF.CNF_CONTRA = '"+ cContra +"'"
		cQuery += "   AND CNF.CNF_REVISA = '"+ cRevisa +"'"
		cQuery += "   AND CNF.CNF_NUMERO = '"+ cCronog +"'"
		cQuery += "   AND CNF.CNF_PARCEL = '"+ StrZero(1,TamSX3("CNF_PARCEL")[1]) +"'"
		cQuery += "   AND CNF.D_E_L_E_T_ <> '*'"
		
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBCNF",.F.,.T.)
		
		TCSetField("TRBCNF","CNF_PRUMED","D",08,0)
		
		If !TRBCNF->(Eof())
			cCompete  := TRBCNF->CNF_COMPET
			dPrevista := TRBCNF->CNF_PRUMED
			nParcelas := TRBCNF->CNF_MAXPAR
			If lPeriod
				cPerAnt   := TRBCNF->CNF_PERIOD
				nDiaPar	  := TRBCNF->CNF_DIAPAR
			EndIf

			If lCondicao
				cCondPG   := TRBCNF->CNF_CONDPG
			EndIf
			
			CNF->(dbGoTo(TRBCNF->RECNO))
		EndIf
		
		TRBCNF->(dbCloseArea())
		
		dbSelectArea("CN9")
		dbSetOrder(1)
		If dbSeek(xFilial("CN9")+CNA->CNA_CONTRA+CNA->CNA_REVISA)
			cCond := CN9->CN9_CONDPG
		EndIf
	EndIf
	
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
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Carrega informacoes do cronograma se nao for inclusao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cContra := CNF->CNF_CONTRA
		cRevisa := CNF->CNF_REVISA
		cCronog := CNF->CNF_NUMERO
		If lPeriod
			cPerAnt := CNF->CNF_PERIOD
			nDiaPar := CNF->CNF_DIAPAR
		EndIf 

		If lCondicao
			cCondPG   := CNF->CNF_CONDPG
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria arquivo temporario para os cronogramas          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cArqCNF := CriaTrab(aStruCNF)
		dbUseArea(.T.,,cArqCNF,"TRBCNF",.F.,.F.)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Carrega saldo do contrato                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("CN9")
		dbSetOrder(1)
		If dbSeek(xFilial("CN9")+cContra+cRevisa)
			nSaldCont := CN9->CN9_SALDO
			cCond     := CN9->CN9_CONDPG
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Permite exclusao de cronograma quando nas seguintes situacoes de contrato: ³
		//³ - Elaboracao                                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpcX == 5 .And. AllTrim(CN9->CN9_SITUAC) != DEF_SELAB//Exclusao
			Help(" ",1,"CNTA110EXC") //"A situação atual do contrato não permite a exclusão do cronograma"
			lRet := .F.
		ElseIf nOpcX == 5 .And. !Empty(CN9->CN9_REVATU)
			Help(" ",1,"CNTA110ATU") //"O cronograma não pode ser alterado/excluído pois o contrato possui uma revisão pendente"
			lRet := .F.
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Permite alteracao de cronograma quando nas seguintes situacoes de contrato:³
		//³ - Elaboracao                                                              ³
		//³ - Revisao                                                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpcX == 4 .And. lC110vsit
			lRet := If( ValType(lRetUsr:=ExecBlock("C110VSIT",.F.,.F.)) == "L" , lRetUsr , lRet)
		ElseIf nOpcX == 4 .And. AllTrim(CN9->CN9_SITUAC) != DEF_SELAB .And. AllTrim(CN9->CN9_SITUAC) != DEF_SREVS//Alteracao
			Help(" ",1,"CNTA110ALT") //"A situação atual do contrato não permite a alteração de cronograma"
			lRet := .F.
		ElseIf nOpcX == 4 .And. !Empty(CN9->CN9_REVATU)
			Help(" ",1,"CNTA110ATU") //"O cronograma não pode ser alterado/excluído pois o contrato possui uma revisão pendente"
			lRet := .F.
		EndIf
	EndIF
	
	If lRet
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Definicao de Fontes e Cores                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DEFINE FONT oFont NAME "Verdana" SIZE 6,-11 BOLD
		DEFINE FONT oFnt  NAME "Arial" SIZE 6,-11 BOLD
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Wizard - Sequencia                 	              ³
		//³                                    	              ³
		//³ Inclusao                                          ³
		//³ Painel 1 - Apresentacao                           ³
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
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Painel 1 - Tela inicial do Wizard 	                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DEFINE WIZARD oWizard;
		TITLE OemToAnsi(STR0009); //"Assistente - Cronograma Financeiro"
		HEADER OemToAnsi(STR0010);//"Manutencao de Cronograma Financeiro"
		TEXT OemToAnsi(STR0011)+CRLF+CRLF+OemToAnsi(STR0012);//"Assistente responsável pela configuração dos Cronogramas Financeiro"##"Clique em avancar e inicie o processo"
		PANEL NEXT {|| CN110VlPn1(nOpcX,cContra,cRevisa,cCronog,@nSaldPlan,lAtuPlan,lPlanReg,aColsParc,aHeadParc,aItVl,oBtnFsc) };
		FINISH {|| CNTA110Fin(lAtuPlan) }
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Painel 2 - Contratos              		              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CREATE PANEL oWizard;
		HEADER OemToAnsi(STR0013);//"Contratos"
		MESSAGE OemToAnsi(STR0014);//"Selecione o contrato"
		PANEL BACK {|| CN110BckPnl(nOpcX,@cContra,@cCond,@cCronog,@aPlanilha,lAtuPlan,lPlanReg) };
		NEXT {|| CN110VlPn2(cContra,cRevisa,@cCompete,@dPrevista,aColsParc,aHeadParc,oBtnFsc,nOpcX)};
		FINISH {|| CNTA110Fin(lAtuPlan) }
		
		If(!Empty(cArqCN9))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Configura browse com arquivo temporario CN9         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oBrowse	  := TWBrowse():New( 000, 000, __DlgWidth(oWizard:oMPanel[2]), __DlgHeight(oWizard:oMPanel[2])-27,,;
			{ "",RetTitle("CN9_NUMERO"),RetTitle("CN9_REVISA"),RetTitle("CN9_DTINIC"),RetTitle("CN9_DTFIM"),RetTitle("CN9_CONDPG"),RetTitle("CN9_SITUAC"),RetTitle("CN9_SALDO") },;
			{ 030,090,030,030,030,030,030,030 }, oWizard:oMPanel[2],,,,,,,,,,,,,"TRBCN9", .T. )
			oBrowse:bLine := {|| { If((cContra==TRBCN9->CN9_NUMERO),(CN110MkContra(@cContra,@cRevisa,@cCond,@nSaldCont),oOk),oNo),TRBCN9->CN9_NUMERO,TRBCN9->CN9_REVISA,TRBCN9->CN9_DTINIC,TRBCN9->CN9_DTFIM,TRBCN9->CN9_CONDPG,TRBCN9->CN9_SITUAC,Transform(TRBCN9->CN9_SALDO,PesqPict("CN9","CN9_SALDO"))}}
			oBrowse:bLDblClick := {|| CN110MkContra(@cContra,@cRevisa,@cCond,@nSaldCont), oBrowse:Refresh() }
		EndIf
		
		DEFINE SBUTTON FROM 128,010 TYPE 15 ACTION CN110Visual("CN9",oBrowse:NROWPOS) ENABLE OF oWizard:oMPanel[2]
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Painel 3 - Planilhas              		            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CREATE  PANEL oWizard;
		HEADER OemToAnsi(STR0015);//"Planilhas"
		MESSAGE OemToAnsi(STR0016);//"Selecione a(s) planilha(s) referente(s) ao contrato"
		PANEL BACK {|| CN110BckPnl(nOpcX,@cContra,@cCond,@cCronog,@aPlanilha,lAtuPlan,lPlanReg) };
		NEXT {|| CN110VlPn3(aPlanilha) };
		FINISH {|| CNTA110Fin(lAtuPlan) }
		
		If(!Empty(cArqCN9))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Configura browse com arquivo temporario CNA         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oBrowse2	  := TWBrowse():New( 000, 000, __DlgWidth(oWizard:oMPanel[3]), __DlgHeight(oWizard:oMPanel[3])-27,,;
			{ "",RetTitle("CNA_NUMERO"),RetTitle("CNA_CONTRA"),RetTitle("CNA_REVISA"),RetTitle("CNA_TIPPLA"),RetTitle("CNA_FORNEC"),RetTitle("CNA_LJFORN"),RetTitle("CNA_VLTOT") }, ;
			{ 030,060,090,030,030,040,030,050 }, oWizard:oMPanel[3], , , ,,,,,,,,,,"TRBCNA", .T. )
			oBrowse2:bLine := {|| { If((Ascan(aPlanilha,{|x| x[2]==TRBCNA->CNA_NUMERO}) > 0),oOk,oNo), TRBCNA->CNA_NUMERO,TRBCNA->CNA_CONTRA,TRBCNA->CNA_REVISA,TRBCNA->CNA_TIPPLA,TRBCNA->CNA_FORNEC,TRBCNA->CNA_LJFORN,Transform(TRBCNA->CNA_VLTOT,PesqPict("CNA","CNA_VLTOT")) } }
			oBrowse2:bLDblClick := {|| CN110MkPlani(@aPlanilha,@nSaldPlan), oBrowse2:Refresh() }
		EndIf
		
		DEFINE SBUTTON FROM 128,010 TYPE 15 ACTION CN110Visual("CNA",oBrowse2:NROWPOS) ENABLE OF oWizard:oMPanel[3]
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Painel 4 - Cronogramas            		            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CREATE  PANEL oWizard;
		HEADER OemToAnsi(STR0017);//"Cronogramas - Alteraão"
		MESSAGE OemToAnsi(STR0018);//"Selecione o cronograma e informe os dados de alteração do cronograma"
		PANEL BACK {|| CN110BckPnl(nOpcX,@cContra,@cCond,@cCronog,@aPlanilha,lAtuPlan,lPlanReg) };
		NEXT {|| CN110VlPn4(cCronog,lArrasto,lDist,nParcel,if(aScan(aTpCron,oTpCron)==1,.T.,.F.),@nSaldPlan,cCond,lAtuPlan,lPlanReg,nOpcX,aColsParc,aHeadParc,aItVl,oBtnFsc,cPerAnt) };
		FINISH {|| CNTA110Fin(lAtuPlan) }
		
		If(!Empty(cArqCNF))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Configura browse com arquivo temporario CNF         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			@ 110,150 Say "Tipo" Of oWizard:oMPanel[4] PIXEL
			oBrowse3 := TWBrowse():New( 000, 000, __DlgWidth(oWizard:oMPanel[4]), __DlgHeight(oWizard:oMPanel[4])-50,,;
			{ "",RetTitle("CNF_CONTRA"),RetTitle("CNF_REVISA"),RetTitle("CNF_NUMERO"),RetTitle("CNF_COMPET"),RetTitle("CNF_SALDO") }, ;
			{ 050,050,050,050,050 }, oWizard:oMPanel[4], , , ,,,,,,,,,,"TRBCNF", .T. )
			oBrowse3:bLine := {|| { If((cCronog==TRBCNF->CNF_NUMERO),oOk,oNo), TRBCNF->CNF_CONTRA,TRBCNF->CNF_REVISA,TRBCNF->CNF_NUMERO,TRBCNF->CNF_COMPET,Transform(TRBCNF->CNF_SALDO,PesqPict("CNF","CNF_SALDO")) } }
			oBrowse3:bLDblClick := {|| cCronog:=TRBCNF->CNF_NUMERO, oBrowse3:Refresh(), lRecCronog := .F. }
		EndIf
		
		// Considera o ultimo dia do mês, quando não houver o dia do vencimento da parcela
		@ 110,030 Checkbox oUltimoDia VAR lUltimoDia PROMPT STR0101 OF oWizard:oMPanel[4] PIXEL SIZE 60,09 WHEN oTpPeriod:nat == 1 //"Último dia do mês"
		
		If cFunName <> "CNTA110"
			@ 120,030 CheckBox oArrasto VAR lArrasto PROMPT STR0019 OF oWizard:oMPanel[4] WHEN (!lAtuPlan) PIXEL SIZE 60,09 ON CLICK( ( oDist:lActive := lArrasto ))//"Arrasto"
			@ 130,030 CheckBox oDist VAR lDist PROMPT STR0020 OF oWizard:oMPanel[4] PIXEL SIZE 60,09 WHEN lArrasto//"Redistribuir Saldos"
		EndIF
		@ 110,150 Say STR0048 Of oWizard:oMPanel[4] PIXEL
		@ 110,185 MsComboBox oTpCron ITEMS aTpCron ON CHANGE lTpCron := .T. SIZE 60,5 OF oWizard:oMPanel[4] PIXEL
	
		@ 125,147 Say STR0021 Of oWizard:oMPanel[4] PIXEL//"Nro. de Parcelas"
		@ 125,185 MsGet nParcel Picture "999" When (!(lAtuPlan .And. lPlanReg)) Size 60,5 Of oWizard:oMPanel[4] PIXEL
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Painel 5 - Configuracao do cronograma               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CREATE  PANEL oWizard;
		HEADER OemToAnsi(STR0022);//"Configuração do Cronograma"
		MESSAGE OemToAnsi(STR0023);//"Informe os dados para montar o cronograma"
		PANEL BACK {|| CN110BckPnl(nOpcX,@cContra,@cCond,@cCronog,@aPlanilha,lAtuPlan,lPlanReg) };
		NEXT {|| CN110VlPn5(cCompete,dPrevista,nParcelas,cCond,aPlanilha,cContra,cRevisa,lAtuPlan,lPlanReg,nOpcX,aColsParc,aHeadParc,aItVl,cCondPg) };
		FINISH {|| CNTA110Fin(lAtuPlan) }
		
		If !lCondicao
			@ 010,010 To 100,275 Of oWizard:oMPanel[5] PIXEL
			
			@ 020,015 Say STR0024 Of oWizard:oMPanel[5] PIXEL//"Competência de Início:"
			@ 020,120 MsGet cCompete Valid CN110Compet(@cCompete) PICTURE "99/9999" When .T. Size 33,8 Of oWizard:oMPanel[5] PIXEL
			
			@ 040,015 Say STR0025 Of oWizard:oMPanel[5] PIXEL//"Data prevista da primeira medição:"
			@ 040,120 MsGet dPrevista When .T. PICTURE "@D" Size 40,8 Of oWizard:oMPanel[5] PIXEL
			
			@ 060,015 Say STR0026 Of oWizard:oMPanel[5] PIXEL//"Nº de Parcelas:"
			@ 060,120 MsGet nParcelas Picture "999" When .T. Size 15,8 Of oWizard:oMPanel[5] PIXEL
			
			If lPeriod
				@ 080,015 Say STR0087 Of oWizard:oMPanel[5] PIXEL//"Periodicidade:"
				@ 080,120 MsComboBox oTpPeriod VAR cPeriod ITEMS aTpPeriod ON CHANGE CN110Perio(@lAtCronog,@cCondPg,@nParcelas,@dPrevista,@cCompete) Size 42,4 OF oWizard:oMPanel[5] PIXEL
				@ 080,162 MsGet nDiaPar Picture "999" When lDias Size 15,8 Of oWizard:oMPanel[5] PIXEL
				@ 083,179 Say STR0088 Of oWizard:oMPanel[5] PIXEL
				
				// Considera o ultimo dia do mês, quando não houver o dia do vencimento da parcela
				@ 080,198 Checkbox oUltimoDia VAR lUltimoDia PROMPT STR0101 OF oWizard:oMPanel[5] PIXEL SIZE 60,09 WHEN oTpPeriod:nat == 1 //"Último dia do mês"
			EndIf
		Else
			@ 010,010 To 120,275 Of oWizard:oMPanel[5] PIXEL                                      

			If lPeriod
				@ 020,015 Say STR0087 Of oWizard:oMPanel[5] PIXEL//"Periodicidade:"
				@ 020,120 MsComboBox oTpPeriod VAR cPeriod ITEMS aTpPeriod ON CHANGE CN110Perio(@lAtCronog,@cCondPg,@nParcelas,@dPrevista,@cCompete) Size 42,4 OF oWizard:oMPanel[5] PIXEL
				@ 020,162 MsGet nDiaPar Picture "999" When lDias Size 15,8 Of oWizard:oMPanel[5] PIXEL
				@ 023,179 Say STR0088 Of oWizard:oMPanel[5] PIXEL
				
				// Considera o ultimo dia do mês, quando não houver o dia do vencimento da parcela
				@ 020,198 Checkbox oUltimoDia VAR lUltimoDia PROMPT STR0101 OF oWizard:oMPanel[5] PIXEL SIZE 60,09 WHEN oTpPeriod:nat == 1 //"Último dia do mês"
			EndIf
			
			@ 040,015 Say STR0024 Of oWizard:oMPanel[5] PIXEL//"Competência de Início:"
			@ 040,120 MsGet cCompete Valid CN110Compet(@cCompete) When lAtCronog   PICTURE "99/9999" When .T. Size 33,8 Of oWizard:oMPanel[5] PIXEL
			
			@ 060,015 Say STR0025 Of oWizard:oMPanel[5] PIXEL//"Data prevista da primeira medição:"
			@ 060,120 MsGet dPrevista When lAtCronog PICTURE "@D" Size 40,8 Of oWizard:oMPanel[5] PIXEL
			
			@ 080,015 Say STR0026 Of oWizard:oMPanel[5] PIXEL//"Nº de Parcelas:"
			@ 080,120 MsGet nParcelas Picture "999" When lAtCronog Size 15,8 Of oWizard:oMPanel[5] PIXEL		
			
			@ 100,015 Say "Cond. de Pagamento" Of oWizard:oMPanel[5] PIXEL//"Cond. de Pagamento"
			@ 100,120 MsGet cCondPG Picture PesqPict("CNF","CNF_CONDPG") Valid Vazio(cCondPG) .Or. ExistCpo('SE4',cCondPG) When !lAtCronog  F3 CpoRetF3("CNF_CONDPG") Size 23,8 Of oWizard:oMPanel[5] PIXEL		
		EndIf		

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Painel 6 - Configuracao do cronograma               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CREATE  PANEL oWizard;
		HEADER OemToAnsi(STR0027);//"Finalizacao"
		MESSAGE OemToAnsi(STR0028);//"Parcelas e confirmacao do cronograma"
		PANEL BACK {|| CN110BckPnl(nOpcX,@cContra,@cCond,@cCronog,@aPlanilha,lAtuPlan,lPlanReg) };
		FINISH {|| CN110Grava(aPlanilha,cContra,cRevisa,cCronog,!Empty(nParcel),lAtuPlan,lPlanReg,nOpcX,aColsParc,aHeadParc,aItVl,cCond,cCondPg) }
		
		@ 005,005 GROUP oGroup To 020,090 Label STR0029 Of oWizard:oMPanel[6] PIXEL//"Montante das Planilhas "
		oGroup:SetFont(oFnt)
		@ 010,040 Say nTotPlan Picture PesqPict("CNA","CNA_VLTOT") Of oWizard:oMPanel[6] PIXEL
		
		@ 005,100 GROUP oGroup To 020,190 Label STR0030 Of oWizard:oMPanel[6] PIXEL//"Montante do Cronograma "
		oGroup:SetFont(oFnt)
		@ 010,140 Say oTotCronog Var nTotCronog Size 50,8 Picture PesqPict("CNF","CNF_VLPREV") Of oWizard:oMPanel[6] PIXEL
		
		@ 005,200 GROUP oGroup To 020,285 Label STR0031 Of oWizard:oMPanel[6] PIXEL//"Saldo a Distribuir "
		oGroup:SetFont(oFnt)
		@ 010,240 Say oSaldDist Var nTotPlan-nTotCronog Size 50,8 Picture PesqPict("CNA","CNA_VLTOT") Of oWizard:oMPanel[6] PIXEL
		
		@ 102,005 GROUP oGroup To 117,090 Label STR0046 Of oWizard:oMPanel[6] PIXEL//"Saldo do Contrato"
		oGroup:SetFont(oFnt)
		@ 107,040 Say oSaldCont Var nSaldCont Size 50,8 Picture PesqPict("CN9","CN9_VLATU") Of oWizard:oMPanel[6] PIXEL
		
		@ 120,005 GROUP oGroup To 135,090 Label STR0047 Of oWizard:oMPanel[6] PIXEL//"Saldo das Planilhas"
		oGroup:SetFont(oFnt)
		@ 125,040 Say oSaldPlan Var nSaldPlan Size 50,8 Picture PesqPict("CN9","CN9_VLATU") Of oWizard:oMPanel[6] PIXEL

		@ 102 ,256 BUTTON oBtnFsc Prompt OemToAnsi(STR0076) SIZE 29 ,13 ACTION (If(len(aHeadParc) > 0,(CN110Fisico(nOpcX,oGetDados:aCols,oGetDados:nAt,aColsParc,aHeadParc,aItVl),CN110AtuVal(),oGetDados:oBrowse:Refresh()),Aviso("CNTA110",OemToAnsi(STR0075),{"OK"}))) OF oWizard:oMPanel[6] PIXEL//Fisico
				
		ACTIVATE WIZARD oWizard CENTERED
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Apaga arquivos temporario                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpcX == 3
		TRBCN9->(dbCloseArea())
		FErase(cArqCN9 + ".DBF")
		FErase(cArqCN9 + OrdBagExt() )
		
		TRBCNA->(dbCloseArea())
		FErase(cArqCNA + ".DBF")
		FErase(cArqCNA + OrdBagExt() )
	Else
		TRBCNF->(dbCloseArea())
		FErase(cArqCNF + ".DBF")
		FErase(cArqCNF + OrdBagExt() )
	EndIF
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Finaliza lancamentos do PCO  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PcoFinLan("000357")  
	PcoFreeBlq("000357",,,,,(nOpcX == 4))

Else
	lRet := .F.
EndIf
RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³CN110AntPar³ Autor ³ Marcelo Custodio      ³ Data ³11.01.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Antecipa proxima ou ultima parcela                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN110AntPar(lExp01,nExp02)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lExp01 - Tipo de antecipacao (.T.)-Proxima/(.F.)-Ultima     ³±±
±±³          ³ nExp02 - Percentual a ser antecipado                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA100                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN110AntPar(lProxima,nPerc)

Local nParAtu  := 1  //Parcela atual
Local nParAnt  := if(lProxima,1,Len(aCols))//Parcela a ser antecipada
Local nParcelas:= Len(aCols)//Total de parcelas
Local nVlAnt

Local cCompAtu := str(Month(dDataBase),2)+"/"+str(Year(dDataBase),4)//Competencia atual

Local lRet     := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Percorre todas as parcelas ate a competencia atual  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While nParAtu <= len(aCols) .And. aCols[nParAtu,2] != cCompAtu .And. nParAtu <= nParcelas
	nParAtu++
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe parcela atual                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nParAtu > len(aCols)
	Help(" ",1,"CNTA110PAR") //"Não existe parcela para a competência atual"
	lRet := .F.
EndIf

If lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a parcela atual ja foi medida           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(aCols[nParAtu,8])
		lRet := .F.
		Help(" ",1,"CNTA110MED") //"Parcela atual já medida"
	EndIf
	
	If lRet
		If lProxima
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se existe uma proxima parcela sem medicao  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (nParAnt = nParcelas .And. !Empty(aCols[nParAnt,8])) .OR. (nParAnt = nPArAtu)
				Help(" ",1,"CNTA110ANT") //"Não existe parcela a ser antecipada"
				lRet := .F.
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Percorre as parcelas apos a parcela atual verificando³
				//³ se existe parcela sem medicao                        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nParAnt := nParAtu+1
				While !Empty(aCols[nParAnt,8]) .And. nParAnt <= nParcelas
					nParAnt++
				EndDo
			EndIf
		Else
			If (nParAnt = nPArAtu)
				Help(" ",1,"CNTA110ANT") //"Não existe parcela a ser antecipada"
				lRet := .F.
			ElseIf !Empty(aCols[nParAnt,8])
				lRet := .F.
				Help(" ",1,"CNTA110FIM") //"Parcela final já medida"
			EndIf
		EndIf
		
		If lRet
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Antecipa a parcela                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nVlAnt := Round((nPerc*aCols[nParAnt,3])/100,TamSx3("CNF_VLPREV")[2])
			aCols[nParAnt,3] -= nVlAnt
			aCols[nParAnt,5] -= nVlAnt
			aCols[nParAtu,3] += nVlAnt
			aCols[nParAtu,5] += nVlAnt
		EndIf
	EndIf
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³CN110BckPnl³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Rotina responsavel pelo controle do wizard                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN110BckPnl(cExp01,cExp02,cExp03,cExp04,aExp05)              ³±±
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
Function CN110BckPnl(nOpc,cContra,cCond,cCronog,aPlanilha,lAtuPlan,lPlanReg)

Local nPnAtu := oWizard:NPanel  //Painel Atual

Local lRet := .T.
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
±±³Fun‡ao    |CN110MkContra³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Realiza a marcacao do contrato selecionado                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN110MkContra(cExp01,cExp02,cExp03,nExp04)                     ³±±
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
Function CN110MkContra(cContra,cRevisa,cCond,nSaldCont)
cContra   :=TRBCN9->CN9_NUMERO
cRevisa   :=TRBCN9->CN9_REVISA
cCond     :=TRBCN9->CN9_CONDPG
nSaldCont :=TRBCN9->CN9_SALDO
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN110MkPlani³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Adiciona/Exclui planilha selecionada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN110MkPlani(aExp01,nExp02)                                   ³±±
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
Function CN110MkPlani(aPlanilha,nSaldPlan)
Local cPlani := TRBCNA->CNA_NUMERO
Local nTot   := TRBCNA->CNA_VLTOT
Local nRec   := TRBCNA->(Recno())
Local nPos   := Ascan(aPlanilha,{|x| x[2]==cPlani})

//Alteracao para limitar selecao de apenas 1 planilha
//por cronograma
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
±±³Fun‡ao    |CN110Visual ³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Verifica rotina e exibe registro selecionado                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN110Visual(cExp01,nExp02)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp01 - Alias do arquivo                                    ³±±
±±³          ³ nExp02 - Posicao do browse                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA100                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN110Visual(cAlias,nAt)

Local aArea       := GetArea()
Local aSavaHeader := aClone(aHeader)
Local lAntInc     := INCLUI     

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
	CN200Manut("CNA",CNA->(RecNo()),2)//Chama rotina do CNTA200
EndIf

INCLUI := lAntInc    
aHeader:= aClone(aSavaHeader)
RestArea(aArea)

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN110VlPn1  ³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Carrega o painel de selecao de contrato/cronograma           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN110VlPn1(nExp01,cExp02,cExp03,cExp04,nExp05,nExp06,nExp07,  ³±±
±±³          ³           aExp08,aExp09,aExp10,oExp11)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp01 - Opcao atual                                         ³±±
±±³          ³ cExp02 - Codigo do contrato                                  ³±±
±±³          ³ cExp03 - Codigo da revisao                                   ³±±
±±³          ³ cExp04 - Numero do cronograma                                ³±±
±±³          ³ nExp05 - Saldo das planilhas - referencia                    ³±±
±±³          ³ lExp06 - Atualiza planilha                                   ³±±
±±³          ³ lExp07 - Regera cronograma ao atualizar planilha             ³±±
±±³          ³ aExp08 - Array contendo os itens do cronograma fisico        ³±±
±±³          ³ aExp09 - Array contento o cabecalho do cronograma fisico     ³±±
±±³          ³ aExp10 - Array contendo os valores e quantidades dos itens   ³±±
±±³          ³          do cronograma ficiso (planilha)                     ³±±
±±³          ³ oExp11 - Botao de manutencao do cronograma fisico            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA100                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN110VlPn1(nOpc,cContra,cRevisa,cCronog,nSaldPlan,lAtuPlan,lPlanReg,aColsParc,aHeadParc,aItVl,oBtnFsc)

Local cQuery    := ""
Local cQueryPE  := ""
Local aArea     := GetArea()
Local lRet      := .T. 

Default cContra := ""
Default cRevisa := ""

If nOpc == 3//Inclusao
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Filtra contratos com planilhas sem cronograma       ³
	//³ e que nao possuam medicao eventual                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	dbSelectArea("CN9")
	cQuery := "SELECT DISTINCT CN9.CN9_FILIAL, CN9.CN9_NUMERO, CN9.CN9_REVISA, CN9.CN9_DTINIC, CN9.CN9_DTFIM, "
	cQuery += "                CN9.CN9_CONDPG, CN9.CN9_SITUAC, CN9.CN9_SALDO, CN9.CN9_TPCTO "
	cQuery += "  FROM " + RetSqlName("CN9") + " CN9 ," + RetSqlName("CNA") + " CNA ," + RetSqlName("CN1") + " CN1 "
	cQuery += " WHERE CN9.CN9_FILIAL = '" + xFilial("CN9") + "'"
	cQuery += "   AND CNA.CNA_FILIAL = '"+ xFilial("CNA") + "'"
	cQuery += "   AND CN1.CN1_FILIAL = '"+ xFilial("CN1") + "'"
	cQuery += "   AND CN9.CN9_NUMERO = CNA.CNA_CONTRA "
	cQuery += "   AND CN9.CN9_REVISA = CNA.CNA_REVISA "
	cQuery += "   AND CN9.CN9_TPCTO  = CN1.CN1_CODIGO "
	cQuery += "   AND "
	If !Empty(cContra)
		cQuery += " CN9.CN9_NUMERO = '" + cContra + "' AND CN9.CN9_REVISA = '" + cRevisa + "' AND "
	EndIf
	cQuery += "     CN9.CN9_SITUAC in ('"+ DEF_SELAB +"','"+ DEF_SEMIT +"','"+ DEF_SAPRO +"') "
	cQuery += " AND CN9.CN9_REVATU = ' ' "
	cQuery += " AND CNA.CNA_CRONOG = ' ' "
	cQuery += " AND CN1.CN1_MEDEVE = '2' "
	cQuery += " AND CN9.D_E_L_E_T_ = ' ' "
	cQuery += " AND CNA.D_E_L_E_T_ = ' ' "
	cQuery += " AND CN1.D_E_L_E_T_ = ' ' "
	If Existblock('CN110QRY')
		cQueryPE := Execblock('CN110QRY', .F., .F., {cQuery})
		cQuery   := If(ValType(cQueryPE)=='C', cQueryPE, cQuery)
	Endif
	cQuery += "ORDER BY "+SqlOrder(CN9->(IndexKey()))
	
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
		Aviso(OemToAnsi(STR0033),OemToAnsi(STR0032),{"Ok"}) //"Não há contratos com planilhas em aberto"##"Atenção"
		lRet := .F.
	Endif
	TRB->(dbCloseArea())
	
ElseIf nOpc == 2 .Or. nOpc == 5//Visualizacao
	//-- Zerar o Saldo da variavel nSaldPlan para nao acumular o saldo 
	//-- toda vez que o usuario clicar no botao "<< Voltar"
	nSaldPlan := 0 
	CN110VisCro(cCronog,@nSaldPlan,nOpc,cContra,cRevisa,aColsParc,aHeadParc,aItVl,oBtnFsc)
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Filtra os cronogramas do contrato - Visualizacao/Edicao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := "SELECT CNF.CNF_FILIAL, CNF.CNF_NUMERO, CNF.CNF_CONTRA, CNF.CNF_REVISA, Min(CNF.CNF_COMPET) as CNF_COMPET,"
	cQuery += "       Sum(CNF.CNF_SALDO) as CNF_SALDO "
	cQuery += "  FROM " + RetSqlName("CNF") + " CNF "
	cQuery += " WHERE CNF.CNF_FILIAL   = '" + xFilial("CNF") + "'"
	cQuery += "   AND CNF.CNF_CONTRA   = '" + cContra + "' "
	cQuery += "   AND CNF.CNF_REVISA   = '" + cRevisa + "' AND "
	If lAtuPlan
		cQuery += "CNF.CNF_NUMERO = '" + cCronog + "' AND "
	EndIf
	cQuery += " CNF.D_E_L_E_T_ = ' ' "
	cQuery += " GROUP BY CNF.CNF_FILIAL, CNF.CNF_NUMERO, CNF.CNF_CONTRA, CNF.CNF_REVISA"
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB",.F.,.T.)
	
	TCSetField("TRB","CNF_SALDO","N",TamSX3("CNF_SALDO")[1],TamSX3("CNF_SALDO")[2])
	dbSelectArea("TRB")
	dbGoTop()
	
	If !Eof()
		dbSelectArea("TRBCNF")
		If RecCount() > 0
			Zap
		Endif
		
		dbSelectArea("TRB")
		While !Eof()
			RecLock("TRBCNF",.T.)
			TRBCNF->CNF_NUMERO := TRB->CNF_NUMERO
			TRBCNF->CNF_CONTRA := TRB->CNF_CONTRA
			TRBCNF->CNF_REVISA := TRB->CNF_REVISA
			TRBCNF->CNF_COMPET := TRB->CNF_COMPET
			TRBCNF->CNF_SALDO  := TRB->CNF_SALDO
			MsUnlock()
			dbSelectArea("TRB")
			dbSkip()
		Enddo
		TRBCNF->(dbGoTop())
	Else
		Aviso(OemToAnsi(STR0033),OemToAnsi(STR0034),{"Ok"}) //"Não há cronogramas para o contrato."##"Atenção"
		lRet := .F.
	Endif
	
	TRB->(dbCloseArea())
	//Segue para o painel de cronogramas
	oWizard:NPanel:=3
EndIf

RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN110VlPn2  ³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Verifica a selecao do contrato e segue para o painel de       ³±±
±±³          ³selecao de planilhas                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN110VlPn2(cExp01,cExp02,cExp03,cExp04,aExp05,aExp06,oExp07)  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp01 - Codigo do contrato                                  ³±±
±±³          ³ cExp02 - Revisao do contrato                                 ³±±
±±³          ³ cExp03 - Competencia de inicio - referencia                  ³±±
±±³          ³ cExp04 - Data prevista primeira med. - referencia            ³±±
±±³          ³ aExp05 - Array contendo os itens do cronograma fisico        ³±±
±±³          ³ aExp06 - Array contento o cabecalho do cronograma fisico     ³±±
±±³          ³ oExp07 - Botao de manutencao do cronograma fisico            ³±±
±±³          ³ nExp08 - Numeracao de controle de incl/alter/consul          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA100                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN110VlPn2(cContra,cRevisa,cCompete,dPrevista,aColsParc,aHeadParc,oBtnFsc,nOpcX)

Local lRet   := .T.
Local lFisico:= .F.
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
		
		cContraCNF := cContra     
		cRevisaCNF := cRevisa

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o contrato possui controle fisico³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lFisico := ((CN1->(FieldPos("CN1_CROFIS")) > 0) .And. Posicione("CN1",1,xFilial("CN1")+CN9->CN9_TPCTO,"CN1_CROFIS") == "1")
		
		If lFisico
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Monta estrutura do cronograma fisico         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aColsParc := {}
			CN110MtFsc(aHeadParc,Nil,nOpcX)
			oBtnFsc:lVisibleControl := .T.
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Retira botao "Fisico" da tela                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oBtnFsc:lVisibleControl := .F.
		EndIf
		oBtnFsc:Refresh()
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Filtra as planilhas de acordo com o Contrato escolhido.        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := "SELECT CNA.CNA_CONTRA, CNA.CNA_REVISA, CNA.CNA_NUMERO, CNA.CNA_TIPPLA, CNA.CNA_FORNEC, "
		cQuery += "       CNA.CNA_LJFORN, CNA.CNA_VLTOT,  CNA.CNA_DTINI "
		cQuery += "  FROM " + RetSqlName("CNA") + " CNA "
		cQuery += " WHERE CNA.CNA_FILIAL =  '" + xFilial("CNA") + "'"
		cQuery += "   AND CNA.CNA_CONTRA =  '" + cContra + "'"
		cQuery += "   AND CNA.CNA_REVISA =  '" + cRevisa + "'"
		cQuery += "   AND CNA.CNA_CRONOG = ' '"
		cQuery += "   AND CNA.D_E_L_E_T_ = ' ' "
		cQuery += "ORDER BY " + SqlOrder(CNA->(IndexKey(1)))
		
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB",.F.,.T.)
		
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
			Aviso(OemToAnsi(STR0033),OemToAnsi(STR0035),{"Ok"}) //"Não há planilhas para o contrato."##"Atenção"
			lRet := .F.
		Endif
		
		TRB->(dbCloseArea())
	EndIf	
Else
	Aviso(OemToAnsi(STR0033),OemToAnsi(STR0036),{"Ok"}) //"Selecione um contrato para continuar"##"Atenção"
	lRet := .F.
Endif

RestArea(aArea)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN110VlPn3  ³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Verifica a selecao das planilhas e segue para o painel de     ³±±
±±³          ³configuracao das parcelas                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN110VlPn3(aExp01)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aExp01 - Array de armazenagem das planilhas                  ³±±
±±³          ³          aExp02[x][1] - Numero do registro na CNA            ³±±
±±³          ³          aExp02[x][2] - Codigo da planilha                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA100                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN110VlPn3(aPlanilha)
Local lRet := .T.

If len(aPlanilha) = 0
	Help(" ",1,"CNTA110MEN") //"Selecione ao menos uma planilha"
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
±±³Fun‡ao    |CN110VlPn4  ³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Verifica a selecao dos cronogramas, realiza as alteracoes     ³±±
±±³          ³das parcelas quando solicitado e segue para o painel de       ³±±
±±³          ³planilhas                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN110VlPn4(cExp01,lExp02,lExp03,nExp04,lExp05,nExp06,cExp07,  ³±±
±±³          ³            lExp08,lExp09,nExp10,aExp11,aExp12,aExp13,oExp14) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp01 - Codigo do cronograma                                ³±±
±±³          ³ lExp02 - Arrasto                                             ³±±
±±³          ³ lExp03 - Distribuicao                                        ³±±
±±³          ³ nExp04 - Parcelas                                            ³±±
±±³          ³ lExp05 - Acrescenta(.T.)/Decrementa(.T.) Parcelas            ³±±
±±³          ³ nExp06 - Saldo das planilhas - referencia                    ³±±
±±³          ³ cExp07 - Cond de Pagamento do contrato                       ³±±
±±³          ³ lExp08 - Atualizacao de Planilha                             ³±±
±±³          ³ lExp09 - Regera parcelas do cronograma da planilha           ³±±
±±³          ³ nExp10 - Opcao Atual                                         ³±±
±±³          ³ aExp11 - Array contendo os itens do cronograma fisico        ³±±
±±³          ³ aExp12 - Array contento o cabecalho do cronograma fisico     ³±±
±±³          ³ aExp13 - Array contendo os valores e quantidades dos itens   ³±±
±±³          ³          do cronograma ficiso (planilha)                     ³±±
±±³          ³ oExp14 - Botao de manutencao do cronograma fisico            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA100                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN110VlPn4(cCronog,lArrasto,lDist,nParc,lParcAlt,nSaldPlan,cCond,lAtuPlan,lPlanReg,nOpc,aColsParc,aHeadParc,aItVl,oBtnFsc,cPerAnt)

Local lRet      := .T.
Local lFisico   := .F.
Local lVldVige  := GetNewPar("MV_CNFVIGE","N") == "N"

Local aParcela  := {}
Local aAreaAnt	:= GetArea()              
Local aRetPrc   := {} 
Local aStrucCNF := CNF->(dbStruct())
Local aCond     := {}

Local nSaldo    := 0
Local nSaldoMed := 0
Local nParnMed  := ""
Local nNovParc  := 0
Local nTotnMed  := 0
Local nTotMed   := 0
Local nPosSaldo
Local nPosReal
Local nPosVlPrv
Local nParcAlt  := 0
Local nParcDis  := 0
Local nParcQt   := Val(nParc)
Local nMes      := 0
Local nAno      := 0
Local nAvanco   := 0
Local nY
Local nZ
Local nPosDtf  := aScan(aHeader,{|x| AllTrim(x[2]) == "CNF_PRUMED"})
Local nPosParc := aScan(aHeader,{|x| AllTrim(x[2]) == "CNF_PARCEL"})
Local nTamVlrPr	:= TamSX3("CNF_VLPREV")[2]
Local nPosQtd
Local nPosSld
Local nPosRlz
Local nPosVlReal
Local nPosComp
Local nTamParc := TamSx3("CNF_PARCEL")[1]       
Local nDiaIni  := 0 
Local nX
Local nAditCro := 0

Local cQuery    := ""
Local cContra
Local cRevisa
Local cPlan

Local dPrevista := dDataBase
Local dComp 	:= dDataBase

Local lAjFim	:= .F.
Local lAjFev	:= .F.
Local lAjFimC	:= .F.
Local lAjFevC	:= .F.

nTotCronog := nTotPlan := 0

If Empty(cCronog)
	Help(" ",1,"CNTA110CTR") //"Selecione um contrato"
	lRet := .F.
EndIF

//Recupera Area do Cronograma (CNF)
If lRecCronog
	RestArea(aAreaCNF)
Else
	aAreaCNF := CNF->(GetArea())
	lRecCronog := .T.
Endif

If lUltimoDia // Verifica se utiliza ultimo dia do mes
	lAjFim := .T.
	lAjFev := .T.
	lAjFimC:= .T.
	lAjFevC:= .T.
Endif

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
	
	//Atualizacao de planilha e geração automática das parcelas
	If lAtuPlan .And. lPlanReg
		nTotPlan := CNA->CNA_VLTOT
		nSaldPlan:= CNA->CNA_SALDO
		
		//Avanca para o painel de configuracao de cronograma
		oWizard:NPanel:=4
	Else
		
		nTotPlan := 0
		
		cContra := CNF->CNF_CONTRA
		cRevisa := CNF->CNF_REVISA

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seleciona a planilha                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		dbSelectArea("CNA")
		dbSetOrder(2)
		dbSeek(xFilial("CNA")+cCronog)

		cPlan := CNA->CNA_NUMERO

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seleciona o contrato                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
		dbSelectArea("CN9")
		dbSetOrder(1)
		dbSeek(xFilial("CN9")+cContra+cRevisa)
		
		nAditCro := CN9->CN9_VLADIT 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o contrato mantem controle fisico³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		lFisico := ((CN1->(FieldPos("CN1_CROFIS")) > 0) .And. Posicione("CN1",1,xFilial("CN1")+CN9->CN9_TPCTO,"CN1_CROFIS") == "1")
		
		If lFisico
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Monta estrutura para rotina de cronograma fisico   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			aColsParc := {}
			aItVl     := {}
			If len(aHeadParc) == 0
				CN110MtFsc(aHeadParc)
			EndIf
			nPosQtd := aScan(aHeadParc,{|x| x[2]=="CNS_PRVQTD"})
			nPosSld := aScan(aHeadParc,{|x| x[2]=="CNS_SLDQTD"})
			nPosRlz := aScan(aHeadParc,{|x| x[2]=="CNS_RLZQTD"})
			oBtnFsc:lVisibleControl := .T.
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Retira botao "Fisico" da tela                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oBtnFsc:lVisibleControl := .F.
		EndIf
		oBtnFsc:Refresh()
				          
		cQuery := "SELECT SUM(CNA.CNA_VLTOT) as CNA_VLTOT, SUM(CNA.CNA_SALDO) as CNA_SALDO "
		cQuery += "  FROM "+ RetSQLName("CNA") +" CNA "
		cQuery += " WHERE CNA.CNA_FILIAL  = '"+ xFilial("CNA") +"'"
		cQuery += "   AND CNA.CNA_CONTRA  = '"+ CNF->CNF_CONTRA +"'"
		cQuery += "   AND CNA.CNA_REVISA  = '"+ CNF->CNF_REVISA +"'"
		cQuery += "   AND CNA.CNA_CRONOG  = '"+ cCronog +"'"
		cQuery += "   AND CNA.D_E_L_E_T_  = ''"

		cQuery := ChangeQuery(cQuery)	
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"CNASUM",.F.,.T.)
		TCSetField( "CNASUM", "CNA_VLTOT", "N", TamSX3("CNA_VLTOT")[1], TamSX3("CNA_VLTOT")[2] )
		TCSetField( "CNASUM", "CNA_SALDO", "N", TamSX3("CNA_SALDO")[1], TamSX3("CNA_SALDO")[2] )
		
		nTotPlan := CNASUM->CNA_VLTOT
		nSaldo   := CNASUM->CNA_SALDO
		CNASUM->( dbCloseArea() )
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seleciona cronograma                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := "SELECT CNF.*, CNF.R_E_C_N_O_ RECNOCNF "
		cQuery += "  FROM "+ RetSQLName("CNF") +" CNF "
		cQuery += " WHERE CNF.CNF_FILIAL = '"+ xFilial("CNF") +"'" 
		cQuery += "   AND CNF.CNF_CONTRA = '"+ cContra +"'"
		cQuery += "   AND CNF.CNF_REVISA = '"+ cRevisa +"'"
		cQuery += "   AND CNF.CNF_NUMERO = '"+ cCronog +"'"
		cQuery += "   AND CNF.D_E_L_E_T_ <> '*' "
		cQuery += " ORDER BY CNF.CNF_PARCEL"
		
		cQuery := ChangeQuery(cQuery)	
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"CNFTMP",.F.,.T.)
			
		For nx:=1 to len(aStrucCNF)
			if CNFTMP->(FieldPos(aStrucCNF[nx,1])) > 0 .And. aStrucCNF[nx,2] <> "C"
				TCSetField( "CNFTMP", aStrucCNF[nx,1], aStrucCNF[nx,2], aStrucCNF[nx,3], aStrucCNF[nx,4] )
			endif
		Next
		
		While !CNFTMP->(Eof())
			aAdd(aParcela,Array(len(aHeader)+1))
			For nx:=1 to len(aHeader)
				If	IsHeadRec(aHeader[nx,2])
					aParcela[len(aParcela),nx] := CNFTMP->RECNOCNF
				ElseIf IsHeadAlias(aHeader[nx,2])
					aParcela[len(aParcela),nx] := "CNF"
				Else
					aParcela[len(aParcela),nx] := CNFTMP->&(aHeader[nx,2])
				EndIf	
			Next
			aParcela[len(aParcela),len(aHeader)+1] := .F.
			
			nTotCronog += CNFTMP->CNF_VLPREV//Soma total do cronograma
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se a parcela foi medida                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(CNFTMP->CNF_DTREAL)
				nSaldoMed += CNFTMP->CNF_SALDO//Soma saldo medido
				nTotMed   += Round(CNFTMP->CNF_VLPREV,TamSX3("CNF_VLPREV")[2])//Soma montante medido
			Else
				nTotnMed++//Incrementa parcelas nao medidas
				If Empty(nParnMed)
					nParnMed := CNFTMP->CNF_PARCEL//Primeira parceça nao medida
				EndIf
			EndIf
			dbSkip()
		EndDo

		CNFTMP->(dbCloseArea())
		
		If lFisico
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Monta cronograma fisico         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			CN110LdFsc(aColsParc,aHeadParc,aItVl,cContra,cRevisa,cCronog,cPlan)
		EndIf
		
		nSaldPlan  := nSaldo
		nPosSaldo  := aScan(aHeader,{|x| x[2]=="CNF_SALDO"})
		nPosReal   := aScan(aHeader,{|x| x[2]=="CNF_DTREAL"})
		nPosVlPrv  := aScan(aHeader,{|x| x[2]=="CNF_VLPREV"})
		nPosVlReal := aScan(aHeader,{|x| x[2]=="CNF_VLREAL"})
		nPosComp   := aScan(aHeader,{|x| x[2]=="CNF_COMPET"})
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Altera Parcelas                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(nParc)
			If lParcAlt //Acrescenta Parcelas
				dPrevista := aParcela[len(aParcela),nPosDtf]//Seleciona ultima data
				cParce	  := aParcela[len(aParcela),nPosParc]//Seleciona ultima parcela
				dComp	  := aParcela[len(aParcela),nPosComp]//Seleciona ultima competencia
				dComp	  := CTOD(Str(Day(dPrevista))+"/"+dComp)   
				nDiaIni   := Day(aParcela[1,nPosDtf]) //Seleciona o dia da primeira parcela
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica data final com o acrescimo de parcelas      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nx:=1 to nParcQt
					If nDiaPar == 30 .And. !lDias
						nAvanco  := CalcAvanco(dPrevista,.F.,.F.,nDiaIni)
					Else
						nAvanco := nDiaPar
					EndIf
					dPrevista += nAvanco
					cParce    := Soma1(cParce)
				Next
								
				If (nTamParc==1 .And. Len(cParce)>1) .OR. (nTamParc==2 .And. Len(cParce)>2) .OR. (nTamParc==3 .And. Len(cParce)>3)
					Help(" ",1,"CNTA110NPA")
					lRet := .F.
				EndIf				
				If lVldVige .and. dPrevista > Posicione("CN9",1,xFilial("CN9")+cContra+cRevisa,"CN9_DTFIM")			
					Help(" ",1,"CNTA110QTD") //"A quantidade de parcelas é inválida pois ultrapassou a data final do contrato"
					lRet := .F.
				EndIf
				
				If lRet
					dPrevista := aParcela[len(aParcela),nPosDtf]//Seleciona ultima data
					cParce    := Soma1(aParcela[len(aParcela),nPosParc])                    
					nDiaIni   := Day(aParcela[1,nPosDtf]) //Seleciona o dia da primeira parcela
					For nx:=1 to nParcQt
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Calcula data da proxima parcela                      ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nMes     :=Month(dPrevista)
						nAno     :=Year(dPrevista)
						If nDiaPar == 30 .And. !lDias
							nAvanco  := CalcAvanco(dPrevista,lAjFim,lAjFev,nDiaIni)
						Else
							nAvanco := nDiaPar
						EndIf
						dPrevista += nAvanco						
						If nDiaPar == 30 .And. !lDias
							nAvanco  :=CalcAvanco(dComp,lAjFimC,lAjFevC,nDiaIni)
						Else
							nAvanco := nDiaPar
						EndIf
						dComp    += nAvanco
						
 						aAdd(aParcela,Array(len(aHeader)+1))//,{cParce,strzero(Month(dPrevista),2)+"/"+str(Year(dPrevista),4),0,0,0,If(len(aCond)>0,aCond[1][1],dPrevista),dPrevista,CTOD(""),.F.})//Inclui parcela
 						
						For nY:=1 to len(aHeader)
							Do Case
								Case AllTrim(aHeader[nY,2]) == "CNF_PARCEL"
									aParcela[len(aParcela),nY] := cParce
								Case AllTrim(aHeader[nY,2]) == "CNF_COMPET"
									aParcela[len(aParcela),nY] := strzero(Month(dComp),2)+"/"+str(Year(dComp),4)
								Case AllTrim(aHeader[nY,2]) == "CNF_DTVENC"
									aParcela[len(aParcela),nY] := dPrevista			
								Case AllTrim(aHeader[nY,2]) == "CNF_PRUMED"
									aParcela[len(aParcela),nY] := dPrevista
								Case IsHeadRec(Trim(aHeader[nY][2])) == .T.
									aParcela[len(aParcela),nY] := 0
								Case IsHeadAlias(Trim(aHeader[nY][2])) == .T.
									aParcela[len(aParcela),nY] := "CNF"
								OtherWise
									aParcela[len(aParcela),nY] := CriaVar(aHeader[nY,2])
							EndCase
						Next
						aParcela[len(aParcela),len(aHeader)+1] := .F.
						cParce := Soma1(cParce)
						If lFisico
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Replica as parcelas fisicas do cronograma            ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							aadd(aColsParc,aClone(aColsParc[len(aColsPArc)]))
							aEval(aColsParc[len(aColsPArc)],{|x| (x[nPosQtd]:=0,x[nPosRlz]:=0,x[nPosSld]:=0)})
						EndIf
					Next
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Adiciona parcelas nao medidas                        ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nTotnMed += nParcQt
				EndIf
			Else // Decrementa
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se existem parcelas nao medidas a serem     ³
				//³reduzidas                                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nParcQt > nTotnMed-1
					lRet := .F.
					Help(" ",1,"CNTA110RED") //"O número de redução de parcelas não pode ser maior que o número de parcelas não medidas"
				EndIf
				If lRet
					For nx:=1 to nParcQt
						nY := len(aParcela)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica parcela que sera excluida desconsiderando   ³
						//³as parcelas ja medidas                               ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						While !Empty(aParcela[nY,nPosReal]) .And. nY > 0
							aParcela[nY,nPosParc] := strzero(val(aParcela[nY,nPosParc])-1,3)
							nY--
						EndDo
						nParcAlt := nY
						nY--
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica parcela que recebera os valores da parcela  ³
						//³excluida desconsiderando as parcelas ja medidas      ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						While !Empty(aParcela[nY,nPosReal]) .And. nY > 0
							nY--
						EndDo
						nParcDis := nY
						aParcela[nParcDis,nPosVlPrv]+=aParcela[nParcAlt,nPosVlPrv]
						aParcela[nParcDis,nPosVlReal]+=aParcela[nParcAlt,nPosVlReal]
						aParcela[nParcDis,nPosSaldo]+=aParcela[nParcAlt,nPosSaldo]
						If lFisico
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Troca as quantidades do cronograma fisico entre as   ³
							//³parcelas fisicas                                     ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							For nZ:=1 to len(aColsParc[nParcAlt])
								aColsParc[nParcDis,nZ,nPosQtd] += aColsParc[nParcAlt,nZ,nPosQtd]
								aColsParc[nParcDis,nZ,nPosRlz] += aColsParc[nParcAlt,nZ,nPosRlz]
								aColsParc[nParcDis,nZ,nPosSld] += aColsParc[nParcAlt,nZ,nPosSld]
							Next
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Apaga a parcela fisica                               ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							aDel(aColsParc,nParcAlt)
							aSize(aColsParc,len(aColsParc)-1)
						EndIf
						aDel(aParcela,nParcAlt)
						aSize(aParcela,len(aParcela)-1)
					Next
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Decrementa parcelas nao medidas                      ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nTotnMed -= nParcQt
				EndIf
			EndIf
		EndIf
			
		IF lRet
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calcula arrasto com ou sem distribuicao              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lArrasto
				nSaldoMed	:= nSaldoMed + (nTotPlan - nTotCronog)
				nTotCronog	:= nTotPlan
				If nSaldoMed == 0
					Help(" ",1,"CNTA110SLD") //"Não existe saldo em aberto para o cronograma"
				ElseIf nTotnMed == 0
					Help(" ",1,"CNTA110ABT") //"Não existem parcelas em aberto para o cronograma"  
				EndIf
				If lRet
					If lFisico
				   		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Inicializa arrays para controlar o arrasto e a distribuicao ³
						//³dos cronogramas                                             ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						aArtFsc := Array(len(aColsParc[len(aColsParc)]))
						If lDist
							aArtDist:= Array(len(aColsParc[len(aColsParc)]))
						EndIf
					EndIf
					If lDist
						nNovParc := nSaldoMed / nTotnMed//Divide o saldo nao medido pelas parcelas em aberto

						nPosSaldo := aScan(aHeader,{|x| x[2]=="CNF_SALDO"})
						nPosReal  := aScan(aHeader,{|x| x[2]=="CNF_DTREAL"})
						nPosVlPrv := aScan(aHeader,{|x| x[2]=="CNF_VLPREV"})
						
						For nX := 1 to len(aParcela)
							
							If !Empty(aParcela[nx,nPosReal])
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Retira o saldo restante das parcelas medidas         ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								aParcela[nX,nPosVlPrv] -= aParcela[nX,nPosSaldo]
								nTotMed		           -= Round(aParcela[nX,nPosSaldo],nTamVlrPr)
								aParcela[nX,nPosSaldo] := 0
								if lFisico
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Soma as quantidades de arrasto                              ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									For nY:=1 to len(aColsParc[nX])
										If aArtFsc[nY] == Nil
											aArtFsc[nY] := 0
										EndIf
										aArtFsc[nY] += aColsParc[nX,nY,nPosSld]
										aColsParc[nX,nY,nPosQtd] -= aColsParc[nX,nY,nPosSld]
										aColsParc[nX,nY,nPosSld] := 0
									Next
								EndIf
							Else
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Incrementa o valor nas parcelas nao medidas          ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								aParcela[nX,nPosSaldo] += nNovParc
								aParcela[nX,nPosVlPrv] += nNovParc
								nTotMed		   += Round(aParcela[nX,nPosVlPrv],nTamVlrPr)
								if lFisico
									For nY:=1 to len(aColsParc[nX])
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³ Soma as quantidades distribuidas entre as parcelas nao     ³
										//³ medidas                                                    ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										If aArtFsc[nY] != NIL
											If aArtDist[nY] == NIL
												aArtDist[nY] := aArtFsc[nY]
											EndIf
											nQtdDist := Round(aArtDist[nY]/nTotnMed,TamSX3("CNS_PRVQTD")[2])
											aArtFsc[nY]              -= nQtdDist
											aColsParc[nX,nY,nPosSld] += nQtdDist
											aColsParc[nX,nY,nPosQtd] += nQtdDist
										EndIf
									Next
								Else
									If !Empty(nAditCro)	.And. nTotCronog <> nTotPlan
										aParcela[nx,nPosSaldo] += nAditCro/len(aParcela) 
										aParcela[nx,nPosVlPrv] += nAditCro/len(aParcela)
										nTotMed				   += nAditCro/len(aParcela)
										nTotCronog			   += nAditCro/len(aParcela)
									EndIf
								EndIf
							EndIf
						Next
					Else
						For nX := 1 to len(aParcela)
							If !Empty(aParcela[nx,nPosReal])
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Retira o saldo restante das parcelas medidas         ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								aParcela[nX,nPosVlPrv] -= aParcela[nX,nPosSaldo]
								nTotMed		           -= Round(aParcela[nX,nPosSaldo],TamSX3("CNF_VLPREV")[2])
								aParcela[nX,nPosSaldo] := 0
								if lFisico
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ Soma as quantidades de arrasto                             ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									For nY:=1 to len(aColsParc[nX])
										If aArtFsc[nY] == Nil
											aArtFsc[nY] := 0
										EndIf
										aArtFsc[nY] += aColsParc[nX,nY,nPosSld]
										aColsParc[nX,nY,nPosQtd] -= aColsParc[nX,nY,nPosSld]
										aColsParc[nX,nY,nPosSld] := 0
									Next
								EndIf
							ElseIf aParcela[nx,nPosParc] == nParnMed
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Incrementa o valor na primeira parcela nao medida    ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								aParcela[nx,nPosSaldo] += nSaldoMed
								aParcela[nx,nPosVlPrv] += nSaldoMed
								nTotMed	     	+= Round(aParcela[nX,nPosVlPrv],TamSX3("CNF_VLPREV")[2])
								if lFisico
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ Soma as quantidades de arrasto na primeira parcela nao     ³
									//³ medida                                                     ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									For nY:=1 to len(aColsParc[nX])
										If aArtFsc[nY] != NIL
											aColsParc[nX,nY,nPosSld] += aArtFsc[nY]
											aColsParc[nX,nY,nPosQtd] += aArtFsc[nY]
											aArtFsc[nY] := 0
										EndIf
									Next
								Else
									If !Empty(nAditCro)	.And. nTotCronog <> nTotPlan
										aParcela[nx,nPosSaldo] += nAditCro 
										aParcela[nx,nPosVlPrv] += nAditCro
										nTotMed				   += nAditCro
										nTotCronog			   += nAditCro
									EndIf
								EndIf
							Else
								nTotMed	     	+= Round(aParcela[nX,nPosVlPrv],TamSX3("CNF_VLPREV")[2])
							EndIf
						Next
					EndIf
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se houve diferenca entre o valor do         ³
					//³cronograma e o valor arrastado                       ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If nTotCronog > nTotMed
						aParcela[len(aParcela),nPosVlPrv] += (nTotCronog - nTotMed)
						aParcela[len(aParcela),nPosSaldo] += (nTotCronog - nTotMed)
					Elseif nTotCronog < nTotMed
						aParcela[len(aParcela),nPosVlPrv] -= (nTotMed - nTotCronog)
						aParcela[len(aParcela),nPosSaldo] -= (nTotMed - nTotCronog)
					EndIf
					If lFisico
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Soma o restante das quantidades do arredondamento          ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						For nY:=1 to len(aArtFsc)
							If aArtFsc[nY] != NIL .AND. aArtFsc[nY] != 0
								aColsParc[len(aParcela),nY,nPosSld] += aArtFsc[nY]
								aColsParc[len(aParcela),nY,nPosQtd] += aArtFsc[nY]
							EndIf
						Next
					EndIf	
				EndIf
			EndIf                   
			
			If ExistBlock("CN110PRC")
			aRetPrc := ExecBlock("CN110PRC",.F.,.F.,{aParcela,aHeader,aColsParc,aHeadParc})
			
				If ValType(aRetPrc)=="A"				
					If Len(aRetPrc)>=1 .And. ValType(aRetPrc[1]) == "A"
						aParcela := aRetPrc[1]
					Endif			
					If Len(aRetPrc)>=2 .And. ValType(aRetPrc[2]) == "A"
						aHeader := aRetPrc[2]
					Endif		
					If Len(aRetPrc)>=3 .And. ValType(aRetPrc[3]) == "A"
						aColsParc := aRetPrc[3]
					Endif
					If Len(aRetPrc)>=4 .And. ValType(aRetPrc[4]) == "A"
						aHeadParc := aRetPrc[4]
					Endif		
				EndIf
			
			EndIf
			
			IF lRet
				//Exibe get dados das parcelas
				CN110GetParc(aParcela,nOpc,aColsParc,aHeadParc,aItVl,lFisico)
				//Avanca para o painel das parcelas
				oWizard:NPanel:=5
			EndIf
		EndIf
	EndIF
EndIf
RestArea(aAreaAnt)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN110VisCro ³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Exibe as parcelas do cronograma                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN110VisCro(cExp01,nExp02,nExp03,nExp04,nExp05,aExp06,aExp07, ³±±
±±³          ³            aExp08,oExp09)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp01 - Codigo do cronograma                                ³±±
±±³          ³ nExp02 - Saldo das Planilhas - referencia                    ³±±
±±³          ³ nExp03 - Opcao atual                                         ³±±
±±³          ³ cExp04 - Codigo do Contrato                                  ³±±
±±³          ³ cExp05 - Revisao do contrato                                 ³±±
±±³          ³ aExp06 - Array contendo os itens do cronograma fisico        ³±±
±±³          ³ aExp07 - Array contento o cabecalho do cronograma fisico     ³±±
±±³          ³ aExp08 - Array contendo os valores e quantidades dos itens   ³±±
±±³          ³          do cronograma ficiso (planilha)                     ³±±
±±³          ³ oExp09 - Botao de manutencao do cronograma fisico            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA100                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN110VisCro(cCronog,nSaldPlan,nOpc,cContra,cRevisa,aColsParc,aHeadParc,aItVl,oBtnFsc)
Local aParcela  := {}
Local aStrucCNF := CNF->(dbStruct())
Local cQuery    := ""
Local nx        := 0
Local lFisico   := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona no contrato           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("CN9")
dbSetOrder(1)
dbSeek(xFilial("CN9")+cContra+cRevisa)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o contrato possui controle fisico ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
lFisico := ((CN1->(FieldPos("CN1_CROFIS")) > 0) .And. Posicione("CN1",1,xFilial("CN1")+CN9->CN9_TPCTO,"CN1_CROFIS") == "1")

If lFisico
	oBtnFsc:lVisibleControl := .T.
Else
	oBtnFsc:lVisibleControl := .F.
EndIf
oBtnFsc:Refresh()

nTotCronog := nTotPlan := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula total das planilhas                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                  
cQuery := "SELECT CNA.CNA_VLTOT " 
cQuery += "  FROM "+ RetSQLName("CNA") +" CNA "
cQuery += " WHERE CNA.CNA_FILIAL = '"+ xFilial("CNA") +"'"
cQuery += "   AND CNA.CNA_CONTRA = '"+ cContra +"'"
cQuery += "   AND CNA.CNA_REVISA = '"+ cRevisa +"'"
cQuery += "   AND CNA.CNA_CRONOG = '"+ cCronog +"'"
cQuery += "   AND CNA.D_E_L_E_T_ <> '*'"

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CNATMP", .F., .F. )

If !CNATMP->(Eof())
	nTotPlan := CNATMP->CNA_VLTOT
EndIf

CNATMP->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona o cronograma                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT CNF.*, CNF.R_E_C_N_O_ RECNOCNF "
cQuery += "  FROM "+ RetSQLName("CNF") +" CNF "
cQuery += " WHERE CNF.CNF_FILIAL = '"+ xFilial("CNF") +"'"
cQuery += "   AND CNF.CNF_CONTRA = '"+ cContra +"'"
cQuery += "   AND CNF.CNF_REVISA = '"+ cRevisa +"'"
cQuery += "   AND CNF.CNF_NUMERO = '"+ cCronog +"'"
cQuery += "   AND CNF.D_E_L_E_T_ <> '*' "
cQuery += " ORDER BY CNF.CNF_PARCEL"

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CNFTMP", .F., .F. )

For nx:=1 to len(aStrucCNF)
	if CNFTMP->(FieldPos(aStrucCNF[nx,1])) > 0 .And. aStrucCNF[nx,2] <> "C"
		TCSetField( "CNFTMP", aStrucCNF[nx,1], aStrucCNF[nx,2], aStrucCNF[nx,3], aStrucCNF[nx,4] )
	endif
Next

While !CNFTMP->(Eof())
	aAdd(aParcela,Array(len(aHeader)+1))
	For nx:=1 to len(aHeader)
		If	IsHeadRec(aHeader[nx,2])
			aParcela[len(aParcela),nx] := CNFTMP->RECNOCNF
		ElseIf IsHeadAlias(aHeader[nx,2])
			aParcela[len(aParcela),nx] := "CNF"
		Else
			aParcela[len(aParcela),nx] := CNFTMP->&(aHeader[nx,2])
		EndIf	
	Next
	aParcela[len(aParcela),len(aHeader)+1] := .F.
	nTotCronog+= CNFTMP->CNF_VLPREV
	nSaldPlan += CNFTMP->CNF_SALDO
	CNFTMP->(dbSkip())
EndDo                

CNFTMP->(dbCloseArea())

If lFisico 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta estrutura do cronograma fisico         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aColsParc := {}
	aItVl     := {}
	If len(aHeadParc) == 0
		CN110MtFsc(aHeadParc)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona na planilha                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("CNA")
	dbSetOrder(2)
	dbSeek(xFilial("CNA")+CNF->CNF_NUMERO)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Carrega cronograma fisico                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CN110LdFsc(aColsParc,aHeadParc,aItVl,cContra,cRevisa,CNF->CNF_NUMERO,CNA->CNA_NUMERO)
EndIf

//Exibe get dados com as parcelas
CN110GetParc(aParcela,nOpc,aColsParc,aHeadParc,aItVl,lFisico)

//Exibe painel 6 - Parcelas
oWizard:NPanel:=5

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN110VlPn5  ³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Valida o painel de configuracao das parcelas                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN110VlPn5(cExp01,dExp02,nExp03,cExp04,aExp05,nExp06,nExp07   ³±±
±±³          ³           ,cExp08,cExp09,nExp10,aExp11,aExp12,aExp13)        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp01 - Competencia                                         ³±±
±±³          ³ nExp02 - Data prevista da primeira medicao                   ³±±
±±³          ³ nExp03 - Quantidade de parcelas                              ³±±
±±³          ³ nExp04 - Condicao de pagamento                               ³±±
±±³          ³ nExp05 - Planilhas                                           ³±±
±±³          ³ cExp06 - Codigo do contrato                                  ³±±
±±³          ³ cExp07 - Revisao do contrato                                 ³±±
±±³          ³ lExp08 - Atualizacao de Planilha                             ³±±
±±³          ³ lExp09 - Regera parcelas ao atualizar planilha               ³±±
±±³          ³ nExp10 - Opcao atual                                         ³±±
±±³          ³ aExp11 - Array contendo os itens do cronograma fisico        ³±±
±±³          ³ aExp12 - Array contento o cabecalho do cronograma fisico     ³±±
±±³          ³ aExp13 - Array contendo os valores e quantidades dos itens   ³±±
±±³          ³          do cronograma ficiso (planilha)                     ³±±
±±³          ³ cExp14 - Contem o numero da condicao de pagamento das		³±±
±±³          ³          parcelas do cronograma			                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA100                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN110VlPn5(cCompete,dPrevista,nParcelas,cCond,aPlanilha,cContra,cRevisa,lAtuPlan,lPlanReg,nOpc,aColsParc,aHeadParc,aItVl,cCondPg)

Local lRet		:= .T.
Local lFisico   := .F.
Local lFirst    := .F.
Local lReali    := .F.
Local lAjFim	:= .F.
Local lAjFev    := .F.
Local lAjFimC	:= .F.
Local lAjFevC   := .F.

Local nX 		 := 0
Local nY		 := 0
Local nPerc      := 0
Local nPosCpo    := 0

Local aParcela   := {}
Local aCondicao  := {}
Local aRest      := {}
Local aRetPac    := {}
Local aTamPRVQTD := TamSX3("CNS_PRVQTD")  
Local aCondComp  := {}
Local aCN110CPG  := {}       

Local nVlParcela := 0
Local nMes
Local nAno
Local nCont     := 0
Local nPosSld   := 0
Local nPosItm   := 0
Local nPosQtd   := 0
Local nPosRlz   := 0
Local nPosTot   := 0
Local nPosPrd   := 0
Local nPosDcr   := 0
Local nRest     := 0
Local nParc     := 0
Local nPosVlPrv := aScan(aHeader,{|x| AllTrim(x[2]) == "CNF_VLPREV"})
Local nPosSaldo := aScan(aHeader,{|x| AllTrim(x[2]) == "CNF_SALDO"})
Local nDifFsc	 := 0 
Local nQtd       := 0
Local nQtdRest   := 0
Local nTotParc   := 0
Local nDiaIni    := Day(dPrevista) 
Local nCompet    := GetNewPar("MV_CNCOMCP", 30)
Local nVgContrato:= 0        
Local nVlCompet  := 0
Local nTamParc   := TamSx3("CNF_PARCEL")[1]   
Local nAvanco    := 0
Local nDesc      := 0

Local cParcel    := StrZero(0,TamSx3("CNF_PARCEL")[1])//Controla a ordem das parcelas
Local cQuery     := ""
Local cAlias     := ""
Local lCPCompet  := (GetNewPar("MV_CNCPCMP","S") == "S")

Local dDtFimInd  := GetNewPar("MV_CNVIGCP", CTOD("31/12/2049"))
Local dComp      := CalcDiaCom(dPrevista,cCompete)
Local dFimCondPG

If lUltimoDia // Verifica se utiliza ultimo dia do mes
	lAjFim := .T.
	lAjFev := .T.
	lAjFimC:= .T.
	lAjFevC:= .T.
Endif

nTotCronog := nTotPlan := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o contrato possui controle fisico³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lFisico := lRet .And. ((CN1->(FieldPos("CN1_CROFIS")) > 0) .And. Posicione("CN1",1,xFilial("CN1")+CN9->CN9_TPCTO,"CN1_CROFIS") == "1")    

lRet := cn110VldPar(cContra,cRevisa,cCond,cCompete,dPrevista,nParcelas,cCondPg,lFisico)
	
If lRet
	If CN9->CN9_SITUAC == DEF_SREVS
		dbSelectArea("CN0")
		dbSetOrder(1)
		dbSeek(xFilial("CN0")+CN9->CN9_TIPREV)
		lReali  := (CN0->CN0_TIPO == DEF_REALI)
	EndIf

	If lFisico
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Monta estrutura do cronograma fisico       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aColsParc := {}
		aItVl     := {}
		If len(aHeadParc) == 0
			CN110MtFsc(aHeadParc)
		EndIf
	EndIf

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
	nVlParcela := nTotPlan/nParcelas//Valor das parcelas
	
	If lRet
		If lFisico
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Zera valor do cronograma    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			//nTotCronog := 0
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Seleciona itens da planilha       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cQuery := "SELECT CNB.CNB_ITEM,   CNB.CNB_QUANT, CNB.CNB_VLUNIT, CNB.CNB_DESC, CNB.CNB_VLDESC, CNB.CNB_PRODUT, "
			cQuery += "       CNB.CNB_DESCRI, CNB.CNB_REALI,CNB.CNB_QTDORI, CNB.R_E_C_N_O_ RECNOCNB "
			cQuery += "  FROM "+RetSQLName("CNB")+" CNB "
			cQuery += " WHERE CNB.CNB_FILIAL = '"+xFilial("CNB")+"'"
			cQuery += "   AND CNB.CNB_CONTRA = '"+CN9->CN9_NUMERO+"'"
			cQuery += "   AND CNB.CNB_REVISA = '"+CN9->CN9_REVISA+"'"
			cQuery += "   AND CNB.CNB_NUMERO = '"+If(lAtuPlan,CNA->CNA_NUMERO,TRBCNA->CNA_NUMERO)+"'"
			cQuery += "   AND CNB.D_E_L_E_T_ = ' ' "
			cQuery += " ORDER BY CNB.CNB_ITEM "
			
			cAlias := GetNextAlias()
			
			cQuery := ChangeQuery( cQuery )
			dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
			
			TCSetField(cAlias,"CNB_QUANT"  ,"N",TamSX3("CNB_QUANT")[1],TamSX3("CNB_QUANT")[2])
			TCSetField(cAlias,"CNB_VLUNIT" ,"N",TamSX3("CNB_VLUNIT")[1],TamSX3("CNB_VLUNIT")[2])
			TCSetField(cAlias,"CNB_DESC"   ,"N",TamSX3("CNB_DESC")[1] ,TamSX3("CNB_DESC")[2])
			TCSetField(cAlias,"CNB_REALI"  ,"N",TamSX3("CNB_REALI")[1],TamSX3("CNB_REALI")[2])
					
			(cAlias)->(dbGoTop())

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calcula posicao dos campos do cronograma fisico³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPosSld := aScan(aHeadParc,{|x| AllTrim(x[2])=="CNS_SLDQTD"})
			nPosItm := aScan(aHeadParc,{|x| AllTrim(x[2])=="CNS_ITEM"})
			nPosQtd := aScan(aHeadParc,{|x| AllTrim(x[2])=="CNS_PRVQTD"})
			nPosRlz := aScan(aHeadParc,{|x| AllTrim(x[2])=="CNS_RLZQTD"})
			nPosTot := aScan(aHeadParc,{|x| AllTrim(x[2])=="CNS_TOTQTD"})
			nPosPrd := aScan(aHeadParc,{|x| AllTrim(x[2])=="CNS_PRODUT"})
			nPosDcr := aScan(aHeadParc,{|x| AllTrim(x[2])=="CNS_DESCRI"})
		EndIf
		//Verifica se a periodicidade é condição de pagamento     
		If !Empty(cCondPG)    
			aCondComp  := {}   
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se contrato é do tipo indeterminado.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
			dFimCondPG := Iif(CN9->CN9_UNVIGE=='4',dDtFimInd,CN9->CN9_DTFIM )
			nVgContrato:= Int((dFimCondPG - dPrevista) / nCompet)  	
			nVlCompet  := nTotPlan / nVgContrato      
			dComp      := CTOD(Str(Day(dPrevista))+"/"+cCompete)       

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Ponto de Entrada para manipulacao da condicao de pagto.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
			If ExistBlock("CN110CPG")
				aCN110CPG := ExecBlock("CN110CPG",.F.,.F.,{nVlCompet,nTotPlan,cCondPg,dPrevista,dComp,nVgContrato})
				If ( ValType(aCN110CPG) == "A" )
					aCondicao := aCN110CPG
				EndIf
			EndIf

			If Empty(aCondicao)	  
				If lCPCompet		
					For nx := 1 to nVgContrato // numero de competencias	  
						aCondComp := Condicao(nVlCompet,cCondPg,, dComp)	
						For ny := 1 to len(aCondComp)
							aAdd(aCondicao, {aCondComp[ny, 1],;
							                 aCondComp[ny, 2],;
							                 dComp})
						Next ny                                     
						
						nAvanco := CalcAvanco(dComp,.F.,.F.,nDiaIni)
				   		dComp   += nAvanco
						aCondComp := {}
					Next nx
				Else
					aCondicao := Condicao(nTotPlan,cCondPg,,dPrevista)
					nParcelas := len(aCondicao)
				EndIf
			EndIf
			
			nParcelas := len(aCondicao)      		
			
			If nTamParc == 1 .And. nParcelas > 35
				Help(" ",1,"CNTA110NPA")
				lRet := .F.
			EndIf
			 
		EndIf
        
        If lRet
			For nX := 1 to nParcelas
				cParcel := Soma1(cParcel)  
			
			    If !Empty(aCondicao)
	   				dPrevista := aCondicao[nX][1]
					dComp     := IIf(lCPCompet,aCondicao[nX][3],aCondicao[nX][1])
					nVlParcela:= aCondicao[nX][2] 	   				    	
			    EndIf
				
				if !lFisico
					nParc := Round(nVlParcela,TamSx3("CNF_VLPREV")[2])
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Calcula valor restante do arrendondamento³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nRest += nVlParcela-nParc
				EndIf
				
				aAdd(aParcela,Array(len(aHeader)+1))
				For nY:=1 to len(aHeader)
					Do Case
						Case IsHeadRec(aHeader[nY,2])
							aParcela[len(aParcela),nY] := 0
						Case IsHeadAlias(aHeader[nY,2])
							aParcela[len(aParcela),nY] := "CNF"
						Case aHeader[nY,2] == "CNF_PARCEL"
							aParcela[len(aParcela),nY] := cParcel
						Case aHeader[nY,2] == "CNF_COMPET"
							aParcela[len(aParcela),nY] := strzero(Month(dComp),2)+"/"+str(Year(dComp),4)
						Case aHeader[nY,2] == "CNF_VLPREV" .And. !lFisico
							aParcela[len(aParcela),nY] := nParc
						Case aHeader[nY,2] == "CNF_VLREAL"
							aParcela[len(aParcela),nY] := 0
						Case aHeader[nY,2] == "CNF_SALDO" .And. !lFisico
							aParcela[len(aParcela),nY] := nParc
						Case aHeader[nY,2] == "CNF_DTVENC"
							aParcela[len(aParcela),nY] := dPrevista
						Case aHeader[nY,2] == "CNF_PRUMED"
							aParcela[len(aParcela),nY] := dPrevista
						Case aHeader[nY,2] == "CNF_TXMOED"
							aParcela[len(aParcela),nY] := RecMoeda(dPrevista,CN9->CN9_MOEDA)
						OtherWise
							aParcela[len(aParcela),nY] := CriaVar(aHeader[nY,2])
					End Case
				Next
				aParcela[len(aParcela),len(aHeader)+1] := .F.
	             
				nMes     := Month(dPrevista)
				nAno     :=Year(dPrevista)      
				
	            If Empty(aCondicao)			
					If nDiaPar == 30 .And. !lDias
						nAvanco := CalcAvanco(dPrevista,@lAjFim,@lAjFev,nDiaIni)
					Else
					    nAvanco := nDiaPar
					EndIf
					dPrevista += nAvanco
					If nDiaPar == 30 .And. !lDias
						nAvanco := CalcAvanco(dComp,@lAjFimC,@lAjFevC,nDiaIni)
					Else
					    nAvanco := nDiaPar
					EndIf
					dComp	+= nAvanco  
				EndIf
	
				If lFisico
					lFirst := (len(aItVl) == 0)
				
					(cAlias)->(dbGoTop())
					nCont := 0
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Reinicializa valor da parcela    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nParc := 0
	
					While !(cAlias)->(Eof())
						nCont++
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Inclui item no cronograma fisico ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If len(aColsParc) < nx
							aAdd(aColsParc,{})
						EndIf
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Inclui item no array de controle ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If lFirst
							If !lReali
								aAdd(aItVl,{(cAlias)->CNB_VLUNIT,(cAlias)->CNB_QUANT,0,(cAlias)->CNB_ITEM,(cAlias)->CNB_VLUNIT,(cAlias)->CNB_QTDORI,(cAlias)->CNB_DESC,(cAlias)->CNB_VLDESC})
							Else
								aAdd(aItVl,{(cAlias)->CNB_REALI,(cAlias)->CNB_QUANT,0,(cAlias)->CNB_ITEM,(cAlias)->CNB_VLUNIT,(cAlias)->CNB_QTDORI,(cAlias)->CNB_DESC,(cAlias)->CNB_VLDESC})
							EndIf
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Armazena quantidade no array de controle para arredondamento ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							aAdd(aRest,(cAlias)->CNB_QUANT)
						EndIf
						aAdd(aColsParc[nx],Array(len(aHeadParc)+1))
	
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Inicializa os campos do item     ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						For nPosCpo:=1 to len(aHeadParc)
							If aHeadParc[nPosCpo,10] != "V"
								aColsParc[nx,len(aColsParc[nx]),nPosCpo] := CriaVar(aHeadParc[nPosCpo,2])
							EndIf
						Next
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Preenche o campo Item            ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If nPosItm>0
							aColsParc[nx,len(aColsParc[nx]),nPosItm]:=(cAlias)->CNB_ITEM
						EndIf
	
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Preenche o campo de quantidade prevista ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If nPosQtd>0
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Divide a quantidade pelo total de parcelas ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							nQtd := NoRound(((cAlias)->CNB_QUANT)/nParcelas, aTamPRVQTD[2])
							nDesc:= NoRound(((cAlias)->CNB_VLDESC)/nParcelas, aTamPRVQTD[2])
							
							aColsParc[nx,len(aColsParc[nx]),nPosQtd]:=nQtd
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Preenche o saldo ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If nPosSld>0
								aColsParc[nx,len(aColsParc[nx]),nPosSld]:=nQtd
							EndIf
						EndIf
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Preenche quantidade realizada           ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If nPosRlz>0
							aColsParc[nx,len(aColsParc[nx]),nPosRlz]:=0
						EndIf
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Preenche quantidade total               ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If nPosTot>0
							aColsParc[nx,len(aColsParc[nx]),nPosTot]:=(cAlias)->CNB_QUANT
						EndIf
	
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Preenche codigo do produto para visualizacao³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If nPosPrd>0
							aColsParc[nx,len(aColsParc[nx]),nPosPrd]:=(cAlias)->CNB_PRODUT
						EndIf
	
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Preenche descricao do produto para visualizacao³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If nPosDcr>0
							aColsParc[nx,len(aColsParc[nx]),nPosDcr]:=(cAlias)->CNB_DESCRI
						EndIf
					
						aColsParc[nx,len(aColsParc[nx]),len(aHeadParc)+1] := .F.
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Atualiza valor da parcela de acordo com o cronograma fisico ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nParc += aItVl[nCont,1]*nQtd-nDesc
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica se existe quantidade restante devido a divisao ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						aRest[nCont] -= nQtd
	
						(cAlias)->(dbSkip())
					EndDo
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Atualiza valor da parcela  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If nPosSaldo > 0
				  		aParcela[len(aParcela),nPosSaldo] := nParc
				 	EndIf
				 	If nPosVlPrv > 0
						aParcela[len(aParcela),nPosVlPrv] := nParc
					EndIf
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Atualiza valor do cronograma³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
					//nTotCronog += Round(nParc,TamSX3("CNF_VLPREV")[2])
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Atualiza resto da parcela  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nRest += nVlParcela-nParc
				EndIf
			Next     
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Fecha alias quando tiver controle fisico ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lFisico
				(cAlias)->(dbCloseArea())
			EndIf
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza valor restante do arredondamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		If lFisico
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica as quantidades restantes dos itens do cronograma fisico ³ 
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nx := 1 to len(aRest)
				If aRest[nx] != 0
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Converte o resto em um numero inteiro ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nQtdRest := Round((aRest[nx] * (10**(aTamPRVQTD[2]))), 2)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Protecao caso o resto seja maior que o numero de parcelas ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					While nQtdRest > 0
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Realiza o rateio da quantidade restante a partir da ultima parcela ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						For ny := nParcelas To 1 Step -1
							If nQtdRest <= 0
								Exit
							EndIf
							aColsParc[ny,nx,nPosQtd] += ( 10**(-aTamPRVQTD[2]) * IIf(aRest[nx]<0, -1, 1) )
							aColsParc[ny,nx,nPosSld] += ( 10**(-aTamPRVQTD[2]) * IIf(aRest[nx]<0, -1, 1) )
							nQtdRest -= 1
						Next ny
					EndDo
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza valor do cronograma³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
				//nTotCronog += Round(aRest[nx]*aItVl[nx,1],TamSX3("CNF_VLPREV")[2])
			Next nx
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Recalcula valor das parcelas ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nParc    := 0
			nTotParc := 0
			nDesc := 0
			For nx := 1 to nParcelas
				For ny := 1 to Len(aColsParc[nX])
				    nDesc :=  NoRound((aItVl[ny,8]/nParcelas), aTamPRVQTD[2])				   
					nParc += aColsParc[nx,ny,nPosQtd]*aItVl[ny,1]-nDesc
				Next ny
				If nPosVlPrv > 0
					aParcela[nx][nPosVlPrv] := nParc
				EndIf
				If nPosSaldo > 0
					aParcela[nx][nPosSaldo] := nParc
				EndIf
				nParc    := 0
				nTotParc += Round(aParcela[nx][nPosVlPrv], TamSx3("CNF_VLPREV")[2])
			Next nx
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Ajusta o valor financeiro na ultima parcela ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nDifFsc := nTotPlan - nTotParc	
			If nPosVlPrv > 0
				aParcela[len(aParcela)][nPosVlPrv] += nDifFsc
			EndIf
			If nPosSaldo > 0
				aParcela[len(aParcela)][nPosSaldo] += nDifFsc
			EndIf
	
		ElseIf nRest != 0
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Adiciona valor restante na ultima parcela³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aParcela[len(aParcela)][nPosVlPrv] += nRest
			aParcela[len(aParcela)][nPosSaldo] += nRest
		EndIf
	EndIf

	If ExistBlock("CN110PAC")
		aRetPac := ExecBlock("CN110PAC",.F.,.F.,{aParcela,aHeader,aColsParc,aHeadParc})
		
		If ValType(aRetPac)=="A"				
			If Len(aRetPac)>=1 .And. ValType(aRetPac[1]) == "A"
				aParcela := aRetPac[1]
			Endif			
			If Len(aRetPac)>=2 .And. ValType(aRetPac[2]) == "A"
				aHeader := aRetPac[2]
			Endif		
			If Len(aRetPac)>=3 .And. ValType(aRetPac[3]) == "A"
				aColsParc := aRetPac[3]
			Endif
			If Len(aRetPac)>=4 .And. ValType(aRetPac[4]) == "A"
				aHeadParc := aRetPac[4]
			Endif		
		EndIf
	
	EndIf
		
	//Exibe a getdados das parcelas
	CN110GetParc(aParcela,nOpc,aColsParc,aHeadParc,aItVl,lFisico)
EndIf
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN110GetParc³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Monta o getdados do painel 6 com as parcelas do cronograma    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN110GetParc(aExp01,nExp02,nExp03,nExp04,lExp05)              ³±±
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
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA100                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN110GetParc(aParcela,nOpc,aColsParc,aHeadParc,aItVl,lFisico)

Local aCpo       := {}
Local aNCpo      := {}
Local aCols      := {}
Local oOk        := LoadBitmap( GetResources(), "LBTIK" )
Local nPosVlPrv  := aScan(aHeader,{|x| x[2] == "CNF_VLPREV"})
Local nPosVlReal := aScan(aHeader,{|x| x[2] == "CNF_VLREAL"})
Local nX

If oGetDados == NIL
	If lFisico// Campos que nao poderao ser alterados na GetDados
		aNCpo := {"CNF_VLPREV"}
	EndIf
	
	dbSelectArea("SX3")
	dbSetOrder(1)
	SX3->( dbSeek("CNF") )
	
	While SX3->X3_ARQUIVO == "CNF"
		If SX3->X3_VISUAL == "A" .And. (aScan(aHeader,{|x| AllTrim(x[2]) == AllTrim(SX3->X3_CAMPO)}) > 0) .And. (aScan(aNCpo,AllTrim(SX3->X3_CAMPO)) == 0)
			aAdd(aCpo,AllTrim(SX3->X3_CAMPO))
		EndIf
		SX3->( dbSkip() )
	EndDo

	aCols   := aParcela
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta GetDados                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oGetDados := MsNewGetDados():New(025,005,100,285,IIF(nOpc!=3 .And. nOpc!=4,0,GD_UPDATE),,,,aCpo,,,,,,oWizard:oMPanel[6],aHeader,aCols)
Else
	oGetDados:aCols := aParcela
EndIf

If lFisico
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Altera o evento do duplo clique para chamar a rotina ³
	//³do cronograma fisico                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oGetDados:oBrowse:bLDblClick := {|| If(oGetDados:oBrowse:COLPOS==nPosVlPrv .or. oGetDados:oBrowse:COLPOS==nPosVlReal,(CN110Fisico(nOpc,oGetDados:aCols,oGetDados:nAt,aColsParc,aHeadParc,aItVl),CN110AtuVal(),oGetDados:oBrowse:Refresh()),oGetDados:EDITCELL()) }
EndIf

oGetDados:nMax:=Len(oGetDados:aCols)
oGetDados:oBrowse:Refresh()
oGetDados:Refresh()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza saldo disponivel           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSaldDist:cTitle  := Transform(nTotPlan-nTotCronog,PesqPict("CNF","CNF_VLPREV"))

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN110MtFsc  ³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Monta o aHeader do cronograma fisico com base no arquivo CNS  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN110MtFsc(aExp01)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aExp01 - Array para montagem do cabecalho                    ³±±
±±³          ³ lExp02 - Visualiza cronograma fisico                         ³±±
±±³          ³ nExp03 - Numeracao de controle de incl/alter/consul          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA110                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN110MtFsc(aHeadParc,lVisu,nOpcX)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos nao exibidos                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cCampos := "CNS_FILIAL|CNS_CONTRA|CNS_REVISA|CNS_CRONOG|CNS_PARCEL|CNS_PLANI"

Default lVisu := .F.

If lVisu
	cCampos += "|CNS_DISTSL"
EndIf

dbSelectArea("SX3")
dbSetOrder(1)

If dbSeek("CNS")
	While !Eof() .And. SX3->X3_ARQUIVO=="CNS"
		If ( X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL) .And. !(AllTrim(SX3->X3_CAMPO) $ cCampos)
			AAdd(aHeadParc,{AllTrim(X3Titulo()),;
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

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Adiciona os campos de Alias e Recno ao aHeader para WalkThru.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpcX <> 3
		ADHeadRec("CNS",aHeadParc)
	EndIf	
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN110Fisico ³ Autor ³ Marcelo Custodio      ³ Data ³16.08.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Rotina responsavel pelo cronograma fisico de cada parcela     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN110Fisico(nExp01,aExp02,nExp03,aExp04,aExp05,aExp06)        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp01 - Opcao atual                                         ³±±
±±³          ³ aExp02 - Array com as parcelas financeiras do cronograma     ³±±
±±³          ³ nExp03 - Parcela atual                                       ³±±
±±³          ³ aExp04 - Array contendo os itens do cronograma fisico        ³±±
±±³          ³ aExp05 - Array contento o cabecalho do cronograma fisico     ³±±
±±³          ³ aExp06 - Array contendo os valores e quantidades dos itens   ³±±
±±³          ³          do cronograma ficiso (planilha)                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA110                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN110Fisico(nOpc,aCols,nAt,aColsParc,aHeadParc,aItVl)

Local oDlg                
Local ogetFsc

Local nOpca      := 2  

Local aCpo       := {"CNS_PRVQTD"}
Local aTotQtd    := {}
Local aCN110CPO  := {}       
Local aAux       := {}
Local aItAux     := {}

Local nx         := 0
Local ny         := 0          
Local nCount     := 0          
Local nPosItm    := aScan(aHeadParc,{|x| AllTrim(x[2])=="CNS_ITEM"})
Local nPosQtd    := aScan(aHeadParc,{|x| AllTrim(x[2])=="CNS_PRVQTD"})
Local nPosSld    := aScan(aHeadParc,{|x| AllTrim(x[2])=="CNS_DISTSL"})
Local nPosRlz    := aScan(aHeadParc,{|x| AllTrim(x[2])=="CNS_RLZQTD"})
Local nPosItOr   := aScan(aHeadParc,{|x| AllTrim(x[2])=="CNS_ITOR"})  
Local nPosSlz    := aScan(aHeadParc,{|x| AllTrim(x[2])=="CNS_SLDQTD"})
Local nPosVlPrv  := aScan(aHeader,{|x| AllTrim(x[2])=="CNF_VLPREV"})
Local nPosSaldo  := aScan(aHeader,{|x| AllTrim(x[2])=="CNF_SALDO"})
Local nPosVlRlz  := aScan(aHeader,{|x| AllTrim(x[2])=="CNF_VLREAL"})
Local nDifFsc    := 0
Local nTotParc   := 0
Local nTotalDec  := TamSx3("CNF_VLPREV")[2]
Local nTotUltima := 0           
Local nDesc      := 0

Local cCodTR     := Posicione("CN9",1,xFilial("CN9")+CNF->CNF_CONTRA+CNF->CNF_REVISA,"CN9_TIPREV")
Local cTpRev     := Posicione("CN0",1,xFilial("CN0")+cCodTR,"CN0_TIPO")  
         
Local cContra  := Iif(Type("cRevisaCNF")=="C".And.IsInCallStack( "CNTA110"),cContraCNF,CNF->CNF_CONTRA)  
Local cRevisa  := Iif(Type("cRevisaCNF")=="C".And.IsInCallStack( "CNTA110"),cRevisaCNF,CNF->CNF_REVISA)  
Local cClient    := Posicione("CN9",1,xFilial("CN9")+cContra+cRevisa,"CN9_CLIENT")  

Local lDifFsc    := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do aColsParc                                               ³
//³-aColsParc[1]       - aCols do cronograma fisico da parcela 01       ³
//³--aColsParc[1,1]    - primeiro item da parcela 01                    ³
//³---aColsParc[1,1,1] - primeiro campo do primeiro item da parcela 01  ³
//³-aColsParc[2]       - aCols do cronograma fisico da parcela 02       ³
//³--aColsParc[2,1]    - primeiro item da parcela 02                    ³
//³---aColsParc[2,1,1] - primeiro campo do primeiro item da parcela 02  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do aItVl                                           ³
//³-aItVl[1]    - Primeiro item da planilha                     ³
//³--aItVl[1,1] - Valor do item na planilha                     ³
//³--aItVl[1,2] - Quantidade total na planilha                  ³
//³--aItVl[1,3] - Quantidade a distribuir no cronograma fisico  ³
//³--aItVl[1,4] - Item da planilha								³
//³--aItVl[1,5] - Valor original do item da planilha			³
//³--aItVl[1,6] - Quantidade original do item da planilha		³
//³--aItVl[1,7] - Valor de Desconto do item da planilha   		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

PRIVATE oTotFsc
PRIVATE nTotFsc:=0             

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada que permite definir os campos da tabela CNS para       ³
//³edição na getdados do Cronograma Físico								   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("CN110CPO")
	aCN110CPO := ExecBlock("CN110CPO",.F.,.F.,{aCpo})
	If ( ValType(aCN110CPO) == "A" )
		aCpo := aCN110CPO
	EndIf
EndIf                                     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula total da parcela            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nx:=1 to len(aColsParc[nat])  
	aColsParc[nat,nx,nPosSld] := aItVl[nx,3] 
	If Empty(cClient)
		nDesc := aColsParc[nat,nx,nPosQtd]/aItVl[nX,2]*aItVl[nX,8]     
	Else
		FtDescItem(0,aItVl[nx,1],aColsParc[nat,nx,nPosQtd],0,aItVl[nx,7],@nDesc,0,1,,)      
	EndIf
	nTotFsc += (aColsParc[nat,nx,nPosQtd]*aItVl[nx,1])-nDesc
	aAdd(aTotQtd, 0)
Next

nTotFsc := Round(nTotFsc,nTotalDec)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se for a ultima parcela, deve somar a diferenca ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nAt == Len(aCols))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem o total das parcelas ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTotParc := 0
	For nx := 1 to Len(aColsParc)
		For ny := 1 to Len(aColsParc[nx])   
			If Empty(cClient)
				nDesc := aColsParc[nX,nY,nPosQtd]/aItVl[nY,2]*aItVl[nY,8]
			Else
				FtDescItem(0,aItVl[ny,1],aColsParc[nX,nY,nPosQtd],0,aItVl[ny,7],@nDesc,0,1,,)      
			EndIf
			
			nTotParc += Round((aColsParc[nx,ny,nPosQtd]*aItVl[ny,1])- nDesc,nTotalDec) 
			aTotQtd[ny] += aColsParc[nx,ny,nPosQtd]
		Next ny		
	Next nx
	
	For nx := 1 to Len(aItVl)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se algum item esta com quantidade diferente da qtde. original da planilha. ³
		//³ Se estiver, entao nao devemos adicionar a diferenca pois o calculo deve respeitar   ³
		//³ a quantidade informada pelo usuario.                                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (aItVl[nx,3]+aItVl[nx,2]) != aTotQtd[nx]
			lDifFsc := .F.
			Exit
		EndIf
	Next nx
	
	If lDifFsc
		nDifFsc := nTotPlan - nTotParc
		nTotFsc += nDifFsc
	EndIf
EndIf                          

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Remove os itens já medidos em historico do array.³
//³para nao exibi-los no dialog .                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If CNS->(FieldPos("CNS_ITOR")) > 0  
	nX:=1        
	While nx <= Len(aColsParc) 
		nY   := 1       
		nCount:= 1
		While ny <= Len(aColsParc[nx])
			If !Empty(aColsParc[nx,ny,nPosItOr])         				
				aAdd(aAux,{})
				aAdd(aAux[nX],Array(len(aHeadParc)+1))
	 			aAux[nx,nCount] = aClone(aColsParc[nx,ny])    
	 			
			    aDel(aColsParc[nX],nY) 
			    aSize(aColsParc[nX],len(aColsParc[nX])-1) 	    
			    nCount++ 
			    ny--			 
			EndIf             
			ny++
		Enddo   
		nX++
	Enddo    
	                  
	If Len(aAux)>0
		nX:=1 
		While nx <= len(aAux[nat]) .And. nX <= len(aItVl)       
  		  	If !Empty(aAux[nat,nx,nPosItOr])
				Aadd(aItAux,{})
				aItAux[nx] = aClone(aItVl[nx])
				
			    aDel(aItVl,nx) 
			    aSize(aItVl,len(aItVl)-1) 	   	
			EndIf 
			nX++
		EndDo   
	EndIf

EndIf
                     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta Dialog                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0072) FROM 009,000 TO 025,060 OF oMainWnd//"Cronograma Fisico"

@ 002,110 GROUP oGroup To 020,145 Label OemToAnsi(STR0073) Of oDlg PIXEL//"Parcela"
@ 008,125 Say oParc Var aCols[nat,1] Size 040,050 Picture PesqPict("CNF","CNF_PARCEL") Of oDlg PIXEL

@ 002,150 GROUP oGroup To 020,232 Label OemToAnsi(STR0074) Of oDlg PIXEL//"Total"
@ 008,175 Say oTotFsc Var nTotFsc Size 110,008 Picture PesqPict("CNF","CNF_VLPREV") Of oDlg PIXEL

ogetFsc := MsNewGetDados():New(022,005,100,232,IIF(nOpc==2 .OR. nOpc==5,0,GD_UPDATE),,,,aCpo,,,,,,oDlg,aHeadParc,aColsParc[nat])

DEFINE SBUTTON FROM 105, 173 TYPE 1 ACTION (nOpca:=1,oDlg:End()) ENABLE OF oDlg
DEFINE SBUTTON FROM 105, 203 TYPE 2 ACTION (nOpca:=2,oDlg:End()) ENABLE OF oDlg

ACTIVATE MSDIALOG oDlg CENTERED

If nOpca == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona os itens já medidos em historico do array. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If CNS->(FieldPos("CNS_ITOR")) > 0  
		If Len(aAux)>0
			For nx:=1 to len(aAux)
				For ny:=1 to len(aAux[nX])
					aadd(aColsParc[nX],aaux[nx,nY])
		   		    aSort(aColsParc[nX],,,{|x,y| x[nPosItm] < y[nPosItm]})
				Next
			Next   
			
			For nx:=1 to len(aAux[nat])
				aadd(ogetFsc:aCols,aaux[nat,nX])	
				aSort(ogetFsc:aCols,,,{|x,y| x[nPosItm] < y[nPosItm]})
			Next  
			
	        For nx:=1 to len(aItAux)
				aadd(aItVl,aItAux[nX]) 
				aSort(aItVl,,,{|x,y| x[4] < y[4]})
			Next
		EndIf		
	
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula total da parcela e soma no cronograma financeiro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aTotQtd  := {}
	nTotParc := 0
	For nx:=1 to len(ogetFsc:aCols)      
		If  Empty(cClient)
			nDesc := oGetFsc:aCols[nx,nPosQtd]/aItVl[nx,2]*aItVl[nx,8]
		Else
			FtDescItem(0,aItVl[nx,1],oGetFsc:aCols[nx,nPosQtd],0,aItVl[nx,7],@nDesc,0,1,,)      
		EndIf
	
		aItVl[nx,3]          := ogetFsc:aCols[nx,nPosSld] 
  		nTotParc             +=(oGetFsc:aCols[nx,nPosQtd]*aItVl[nx,1])- nDesc
		aAdd(aTotQtd, oGetFsc:aCols[nx,nPosQtd])	 
		
		If cTpRev==DEF_REALI 
			If  aItVl[nx,1]==0     //Item com realinhamento ja aprovado
				nTotParc    += Round(oGetFsc:aCols[nx,nPosRlz]*aItVl[nx,5]-nDesc,nTotalDec)  
			EndIf       
		
			If Empty(aItAux) .And. oGetFsc:aCols[nx,nPosRlz]>0 .And. aItVl[nx,1]>0   //Redistribuicao do cronograma na revisao de realinhamento
				nTotParc      -= Round(oGetFsc:aCols[nx,nPosQtd]*aItVl[nx,1]-nDesc,nTotalDec) 
				nTotParc      += Round(oGetFsc:aCols[nx,nPosSlz]*aItVl[nx,1]-(((oGetFsc:aCols[nx,nPosSlz]*aItVl[nx,1])*aItVl[nx,7])/100),nTotalDec)  
				nTotParc      += Round(oGetFsc:aCols[nx,nPosRlz]*aItVl[nx,5]-(((oGetFsc:aCols[nx,nPosSlz]*aItVl[nx,5])*aItVl[nx,7])/100),nTotalDec)   
			EndIf		
			If oGetFsc:aCols[nx,nPosRlz]==0 .And. aItVl[nx,1]==0  //Realinhamento do cronograma se item não foi selecionado
		   		nTotParc      += Round(oGetFsc:aCols[nx,nPosQtd]*aItVl[nx,5]-nDesc,nTotalDec)  
			EndIf
		EndIf
	Next
	
	// Ajusta saldo da ultima parcela do cronogram
	If nAt == Len(aCols) // Ultima parcela
		nTotAtu := 0
		For nX:= 1 To Len(aCols)-1
			nTotAtu += aCols[nX,nPosVlPrv]
		Next nX
		nTotAtu += nTotParc
		nDifFsc := Round(nTotPlan,2) - Round(nTotAtu,2)
		// Verifica diferenças de 0.01 a 0.04 ou -0.04 a -0.01 
		If (nDifFsc >= 0.01 .And. nDifFsc <= 0.04) .Or. ;
			(nDifFsc >= -0.04 .And. nDifFsc <= -0.01)
			nTotParc += nDifFsc
		Endif
	Endif	
	   
	nTotParc := Round(nTotParc,nTotalDec)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Zera o saldo financeiro da parcela³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ            
	aCols[nat,nPosVlPrv] := nTotParc
	aCols[nat,nPosSaldo] := 0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Somar a diferenca na ultima parcela ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTotUltima := 0
	For nx := 1 to Len(aColsParc)
		For ny := 1 to Len(aColsParc[nx])   
			If  Empty(cClient)
				nDesc := oGetFsc:aCols[nY,nPosQtd]/aItVl[nY,2]*aItVl[nY,8]
			Else
				FtDescItem(0,aItVl[nY,1],oGetFsc:aCols[ny,nPosQtd],0,aItVl[nY,7],@nDesc,0,1,,)      
			EndIf                                                 
			//Obtem o total da parcel			                                      
			nTotParc    +=(oGetFsc:aCols[ny,nPosQtd]*aItVl[ny,1])-nDesc
			aTotQtd[ny] += oGetFsc:aCols[ny,nPosQtd]
			
			// Obtem o valor da ultima parcela     
			If nx == Len(aColsParc)
				nTotUltima +=oGetFsc:aCols[ny,nPosQtd]*aItVl[ny,1]-nDesc					
			EndIf
		Next ny
		nTotParc :=  Round(nTotParc,nTotalDec) 
	Next nx
	nTotUltima :=  Round(nTotUltima,nTotalDec)     

	lDifFsc  := .T.
	For nx := 1 to Len(aItVl)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se algum item esta com quantidade diferente da qtde. original da planilha. ³
		//³ Se estiver, entao nao devemos adicionar a diferenca pois o calculo deve respeitar   ³
		//³ a quantidade informada pelo usuario.                                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aItVl[nx,2] != aTotQtd[nx]
			lDifFsc := .F.
			Exit
		EndIf
	Next nx
	
	If lDifFsc
		nDifFsc := nTotPlan - nTotParc
		If nAt != Len(aCols) .And. nDifFsc > 0
			aCols[Len(aCols),nPosVlPrv] := nTotUltima + nDifFsc
			aCols[Len(aCols),nPosSaldo] := aCols[Len(aCols),3]
		Else
			aCols[nAt,3] += nDifFsc
		EndIf
	EndIf
	   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza array com os itens fisicos   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
	aColsParc[nat] := ogetFsc:aCols

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponto de entrada para tratamento especifico    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	If ExistBlock("CN110CRF")
		aCN110CRF := ExecBlock("CN110CRF",.F.,.F.,{aHeader,aCols,aHeadParc,aColsParc})
		If Valtype(aCN110CRF) == "A"
			If Len(aCN110CRF)>=1 .And. Valtype(aCN110CRF[1]) == "A"
				aHeader   := aClone(aCN110CRF[1])
			EndIf
			If Len(aCN110CRF)>=2 .And. Valtype(aCN110CRF[2]) == "A"
				aCols     := aClone(aCN110CRF[2])
			EndIf	 
			If Len(aCN110CRF)>=3 .And. Valtype(aCN110CRF[3]) == "A"
				aHeadParc := aClone(aCN110CRF[3])
			EndIf	
			If Len(aCN110CRF)>=4 .And. Valtype(aCN110CRF[4]) == "A"
				aColsParc := aClone(aCN110CRF[4])
			EndIf			
		EndIf
	EndIf     
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona os itens já medidos em historico do array. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If CNS->(FieldPos("CNS_ITOR")) > 0  
		If Len(aAux)>0
			For nx:=1 to len(aAux)
				For ny:=1 to len(aAux[nX])
					aadd(aColsParc[nX],aaux[nx,nY])
		   		    aSort(aColsParc[nX],,,{|x,y| x[nPosItm] < y[nPosItm]})
				Next
			Next   
			
			For nx:=1 to len(aAux[nat])
				aadd(ogetFsc:aCols,aaux[nat,nX])	
				aSort(ogetFsc:aCols,,,{|x,y| x[nPosItm] < y[nPosItm]})
			Next  
			
	        For nx:=1 to len(aItAux)
				aadd(aItVl,aItAux[nX]) 
				aSort(aItVl,,,{|x,y| x[4] < y[4]})
			Next
		EndIf
    EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN110VldVal ³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Valida alteracao no valor de parcela                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN110VldVal()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA100                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN110VldVal()
Local aAreaAnt	:= GetArea() 

Local nPos1  := aScan(oGetDados:aHeader,{ |x| UPPER(AllTrim(x[2])) == "CNF_VLREAL"})
Local nPos2  := aScan(oGetDados:aHeader,{ |x| UPPER(AllTrim(x[2])) == "CNF_SALDO"})         
Local nPos3  := aScan(oGetDados:aHeader,{ |x| UPPER(AllTrim(x[2])) == "CNF_REC_WT"})   
Local lReali := .F.  
Local lRet   := .T.
Local lSaldoRec := .T.
Local cQryCNF := ""
Local cQuery    := ""

If CN9->CN9_SITUAC == DEF_SREVS
	dbSelectArea("CN0")
	dbSetOrder(1)
	dbSeek(xFilial("CN0")+CN9->CN9_TIPREV)
	lReali  := (CN0->CN0_TIPO == DEF_REALI) .And. (GetNewPar( "MV_CNREALM", "S" ) == "S")
EndIf   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Query para obter o valor das parcelas ja FATURADAS     ³        
//|no Contrato se parametro MV_CNREALM = Sim              ³     
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lReali
	cQryCNF := GetNextAlias()
					
	cQuery := "SELECT CNF_CONTRA ,  CNF_REVISA, SUM(CNB.CNB_QUANT) AS QUANT , SUM(CNB.CNB_SLDREC) AS RECEBIDO "
	cQuery += "  FROM " + RetSqlName("CNB") + " CNB ," + RetSqlName("CNF") + " CNF "
	cQuery += " WHERE CNF_FILIAL     = '" + xFilial( "CNF" ) + "'"
	cQuery += "   AND CNB_FILIAL     = '" + xFilial( "CNB" ) + "'"
	cQuery += "   AND CNF.CNF_CONTRA = '"+ CNF->CNF_CONTRA+ "'"
	cQuery += "   AND CNF.CNF_REVISA = '"+ CNF->CNF_REVISA+ "'"
	cQuery += "   AND CNB.CNB_CONTRA = CNF.CNF_CONTRA "
	cQuery += "   AND CNB.CNB_REVISA = CNF.CNF_REVISA "
	cQuery += "   AND CNB.D_E_L_E_T_ = ' ' "
	cQuery += "   AND CNF.D_E_L_E_T_ = ' ' "
	cQuery += " GROUP BY CNF_CONTRA ,  CNF_REVISA "
	
	cQuery := ChangeQuery( cQuery )	
	dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cQryCNF, .F., .T. )		
	TCSetField( cQryCNF, "QUANT"   , "N", TamSX3("CNB_QUANT")[1] , TamSX3("CNB_QUANT")[2] )
	TCSetField( cQryCNF, "RECEBIDO", "N", TamSX3("CNB_SLDREC")[1], TamSX3("CNB_SLDREC")[2] )
	
	If !(cQryCNF)->(Eof())
		lSaldoRec:=(cQryCNF)->QUANT <> (cQryCNF)->RECEBIDO
	EndIf  
	If Select(cQryCNF) > 0
		(cQryCNF)->( dbCloseArea() )
	EndIF	

EndIf
		
If !lReali .Or. lSaldoRec
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se previsao e menor que realizado    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If &(Readvar()) < oGetDados:aCols[oGetDados:OBROWSE:NAT,nPos1]
		lRet := .F.
		Help(" ",1,"CNTA110REA") //"Valor previsto não deve ser menor que realizado"
		o:bEditCol := { || }//Nao atualiza montante       
	Else
		o:bEditCol := { || CN110AtuVal(lReali,lSaldoRec)}//Atualiza montante
	EndIf 
Else   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona na tabela de Cronogramas CNF³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
	If !Empty(nPos3)
		dbSelectArea("CNF")
		CNF->(dbGoTo(oGetDados:aCols[oGetDados:OBROWSE:NAT,nPos3]))
	EndIf          
	
	If (&(Readvar()) < (CNF->CNF_VLREAL+CNF->CNF_SALDO)) .And. ;
       (!Empty(oGetDados:aCols[oGetDados:OBROWSE:NAT,nPos1]).And. ;
       !Empty(oGetDados:aCols[oGetDados:OBROWSE:NAT,nPos2]))    //Verifica as medições parciais para a revisão de realinhamento
		lRet := .F.
		Help(" ",1,"CNTA110REP") //"Valor previsto não deve ser menor que a soma do realizado com o saldo parcial para a Revisão de Realinhamento com parcelas parcialmente medidas."
		o:bEditCol := { || }//Nao atualiza montante     
		
	ElseIf (&(Readvar()) < (CNF->CNF_VLREAL)) .And. ;
       (!Empty(oGetDados:aCols[oGetDados:OBROWSE:NAT,nPos1]).And. ;
       Empty(oGetDados:aCols[oGetDados:OBROWSE:NAT,nPos2]))    //Verifica as medições totais para a revisão de realinhamento
		lRet := .F.
		Help(" ",1,"CNTA110RET") //"Valor previsto não deve ser menor que o realizado com o para a Revisão de Realinhamento com parcelas totalmente medidas."
		o:bEditCol := { || }//Nao atualiza montante   
	Else
		o:bEditCol := { || CN110AtuVal(lReali)}//Atualiza montante
	EndIf 
EndIf
RestArea(aAreaAnt)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN110AtuVal ³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Recalcula montante do cronograma e saldo disponivel           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN110AtuVal()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA100                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN110AtuVal(lReali,lSaldoRec)
Local nX
Local nPos1 := aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "CNF_VLPREV"})
Local nPos2 := aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "CNF_VLREAL"})
Local nPos3 := aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "CNF_SALDO"})
Local lFisico := .F.
DEFAULT lSaldoRec := .F.
lFisico := ((CN1->(FieldPos("CN1_CROFIS")) > 0) .And. CN1->CN1_CROFIS == "1")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Recalculo do Montante do Cronograma e Saldo a Distribuir    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTotCronog := 0
If lfisico .or. ( Type("oGetDados")=="O" )
	For nX := 1 To Len(oGetDados:aCols)
		nTotCronog += Round(oGetDados:aCols[nX,nPos1],TamSX3("CNF_VLPREV")[2])
		oGetDados:aCols[nX,nPos3] := oGetDados:aCols[nX,nPos1]-oGetDados:aCols[nX,nPos2]
	Next nX    
	oGetDados:oBrowse:Refresh()
  	oGetDados:oBrowse:SetFocus()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Altera componentes do painel                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oTotCronog:cTitle := Transform(nTotCronog,PesqPict("CNF","CNF_VLPREV"))
oSaldDist:cTitle  := Transform(nTotPlan-nTotCronog,PesqPict("CNF","CNF_VLPREV"))
If Type("oCron") != "U"
 	oCron:SetFocus()
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN110Compet ³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Valida competencia                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN110Compet(nExp01)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp01 - Competencia                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA100                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN110Compet(cCompet)

LOCAL nMes := VAL(SUBS(cCompet,1,2))
LOCAL nAno := VAL(SUBS(cCompet,4,4))

If nAno >= 0 .And. nAno <= 99
	nAno := nAno + 2000
EndIf

IF nMes < 1 .OR. nMes > 12
	RETURN(.F.)
ELSEIF nAno < 1980 .OR. nAno > 2199
	RETURN(.F.)
ENDIF

cCompet := STRZERO(nMes,2)+"/"+STRZERO(nAno,4)

RETURN(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN110Grava  ³ Autor ³ Marcelo Custodio      ³ Data ³26.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Realiza a gravacao do cronograma                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN110Grava(nExp01,nExp02,nExp03,nExp04,lExp05,lExp06,         ³±±
±±³			 |				lExp07,nExp08)									³±±	
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp01 - Array com as planilhas selecionadas                 ³±±
±±³          ³ nExp02 - Contrato                                            ³±±
±±³          ³ nExp03 - Revisao                                             ³±±
±±³          ³ nExp04 - Cronograma                                          ³±±
±±³          ³ lExp05 - Informa se houve alteracao de parcelas              ³±±
±±³          ³ lExp06 - Atualizacao de planilha                             ³±±
±±³          ³ lExp07 - Regera parcelas ao atualizar planilha               ³±±
±±³          ³ nExp08 - Opcao                                               ³±±
±±³          ³ CExp09 - Condição de Pagamento do Contrato                   ³±±
±±³          ³ CExp10 - Condição de Pagamento das Parcelas do Cronograma    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA100                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN110Grava(aPlanilha,cContra,cRevisa,cCron,lAltParc,lAtuPlan,lPlanReg,nOpc,aColsParc,aHeadParc,aItVl,cCond,cCondPg)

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
Local nPosCpo := 0
Local nPosIt  := 0
Local nPosItm := 0
Local nVlReal := 0
Local nTamTot := TamSX3("CNF_VLPREV")[2]   

Local cFilCod   := ""
Local cAlias    := ""
Local cPlanilha := ""
Local cCodTR    := Posicione("CN9",1,xFilial("CN9")+cContra+cRevisa,"CN9_TIPREV")
Local cTpRev    := Posicione("CN0",1,xFilial("CN0")+cCodTR,"CN0_TIPO")  

Local lFisico     := .F.
Local lCN110VlCro := ExistBlock("CN110VLCRO")
Local lCN110GRPR  := .T.
Local lRet        := .T.
Local aAreaCNB	  := {}	  
	         

dbSelectArea("CN9")
dbSetOrder(1)
dbSeek(xFilial("CN9")+cContra+cRevisa)



lFisico := ((CN1->(FieldPos("CN1_CROFIS")) > 0) .And. Posicione("CN1",1,xFilial("CN1")+CN9->CN9_TPCTO,"CN1_CROFIS") == "1")

If !lFisico 
	If !nOpc==5
		If Round(nTotCronog,nTamTot) != Round(nTotPlan,nTamTot)
			Help(" ",1,"CNTA110MON") //"O montante do cronograma deve ser igual ao montante das planilhas"
			lRet := .F.
		EndIf           
	EndIf
else
	For nx:=1 to len(aItVl)//Valida o saldo fisico do cronograma
		If (aItVl[nx,3] != 0) 
			nPosItm := aScan(aHeadParc,{|x| AllTrim(x[2]) == "CNS_ITEM"})
			Aviso(OemToAnsi(STR0033),OemToAnsi(STR0077)+aColsParc[1,nx,nPosItm]+OemToAnsi(STR0078),{"Ok"})//"O saldo físico do item "##" não foi distríbuido corretamente entre as parcelas"
			lRet := .F.
			Exit
		EndIf
	Next

	If lRet .And. !nOpc==5 .And.(Round(nTotCronog,nTamTot) != Round(nTotPlan,nTamTot))
		Help(" ",1,"CNTA110MON") //"O montante do cronograma deve ser igual ao montante das planilhas"
		lRet := .F.
	EndIf
	
EndIF       
 
If lRet .AND. SuperGetMV("MV_PCOINTE",.F.,"2")=="1" .AND. (nOpc == 3 .OR. nOpc == 4)
	Private aCols := oGetDados:aCols
	Private aHeader := oGetDados:aHeader
	Private M->CNF_CONTRA := cContra
	Private M->CNF_REVISA := cRevisa
	Private M->CNF_NUMERO := cCron
	Private nParc
	for nx := 1 to Len(aCols)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Valida lancamento do PCO ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nParc := nx
		lRet := PcoVldLan('000357','01','CNTA110',/*lUsaLote*/,/*lDeleta*/, .T./*lVldLinGrade*/)
	next
EndIf

If (nOpc == 3 .OR. nOpc == 4 .OR. nOpc == 5) .AND. (lRet)
	nPos1 := aScan(oGetDados:aHeader,{ |x| UPPER(AllTrim(x[2])) == "CNF_PARCEL"})
	nPos2 := aScan(oGetDados:aHeader,{ |x| UPPER(AllTrim(x[2])) == "CNF_COMPET"})
	nPos3 := aScan(oGetDados:aHeader,{ |x| UPPER(AllTrim(x[2])) == "CNF_VLPREV"})
	nPos5 := aScan(oGetDados:aHeader,{ |x| UPPER(AllTrim(x[2])) == "CNF_SALDO"})
	nPos6 := aScan(oGetDados:aHeader,{ |x| UPPER(AllTrim(x[2])) == "CNF_DTVENC"})

	If lCN110VlCro
		lRet := If( ValType(lRetUsr:=ExecBlock("CN110VlCro",.F.,.F.,{nOpc,oGetDados:aCols,oGetDados:aHeader,aColsParc,aHeadParc})) == "L" , lRetUsr , lRet)
	EndIf

	If lRet
		cFilCod := xFilial("CNF")
		dbSelectArea("CNF")
		dbSetOrder(2)
		If nOpc ==3 .OR. lAltParc .OR. (lAtuPlan .And. lPlanReg)//Inclusao ou alteracao de parcela ou alteracao de planilha com geracaod e parcelas
			If nOpc == 3                                          
			
				cCron := GetSX8Num("CNF","CNF_NUMERO")
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Exclui parcelas caso tenham sido alteradas    ³
			//³para manter controle da numeracao             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lAltParc .OR. (lAtuPlan .And. lPlanReg)
				If AliasInDic("CNS")
					dbSelectArea("CNS")
					dbSetOrder(1)
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Seleciona os itens do cronograma fisico       ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cQuery := "SELECT CNS.R_E_C_N_O_ as RECNO "
					cQuery += "  FROM "+RetSQLName("CNS")+" CNS "
					cQuery += " WHERE CNS.CNS_FILIAL  = '"+xFilial("CNS")+"'"
					cQuery += "   AND CNS.CNS_CONTRA  = '"+cContra+"'"
					cQuery += "   AND CNS.CNS_REVISA  = '"+cRevisa+"'"
					cQuery += "   AND CNS.CNS_CRONOG  = '"+cCron+"'"
					cQuery += "   AND CNS.D_E_L_E_T_  = ' '"
					
					cAlias := GetNextAlias()
					cQuery := ChangeQuery( cQuery )
					dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Apaga os itens do cronograma fisico           ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					While !(cAlias)->(Eof())
						CNS->(dbGoTo((cAlias)->RECNO))
						If Empty(cPlanilha)
							cPlanilha := CNS->CNS_PLANI
						EndIf
					   				
						RecLock("CNS",.F.)
						dbDelete()
						MsUnlock()
						(cAlias)->(dbSkip())
					EndDo
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Apaga a parcela do cronograma financeiro      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            	dbSelectArea("CNF")
				dbSeek(cFilCod+cContra+cRevisa+cCron)
				While !Eof() .And. CNF->CNF_FILIAL == cFilCod .And. CNF->CNF_CONTRA == cContra .And. CNF->CNF_REVISA == cRevisa .And. CNF->CNF_NUMERO == cCron
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Exclui lancamento do PCO  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					PcoDetLan("000357","01","CNTA110",.T.)
					RecLock("CNF",.F.)
					dbDelete()
					MsUnLock()
					dbSkip()
				EndDo
			EndIf

			For nx := 1 to len(oGetDados:aCols)
				RecLock("CNF",.T.)
				CNF->CNF_FILIAL := cFilCod
				CNF->CNF_NUMERO := cCron
				CNF->CNF_CONTRA := cContra
				For nY:=1 to len(aHeader)
					CNF->&(aHeader[nY,2]) := oGetDados:aCols[nX,nY]
				Next
				CNF->CNF_MAXPAR := len(oGetDados:aCols)
				CNF->CNF_REVISA := cRevisa
				If lPeriod
					CNF->CNF_PERIOD := AllTrim(Str(oTpPeriod:nat))
					CNF->CNF_DIAPAR := nDiaPar
				EndIf    
				
				If lCondicao
					CNF->CNF_CONDPG := cCondPg
				EndIf
				
				MsUnLock()				
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Executa lancamento do PCO ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				PcoDetLan("000357","01","CNTA110")
				
				If AliasInDic("CNS") .And. len(aColsParc) > 0
					For nY:=1 to len(aColsParc[nx])
						RecLock("CNS",.T.)
						CNS->CNS_FILIAL := xFilial("CNS")
						CNS->CNS_CONTRA := CNF->CNF_CONTRA
						CNS->CNS_REVISA := CNF->CNF_REVISA
						CNS->CNS_CRONOG := CNF->CNF_NUMERO
						CNS->CNS_PARCEL := CNF->CNF_PARCEL
						CNS->CNS_PLANI  := If(Len(aPlanilha)>0,aPlanilha[1,2],cPlanilha)
						For nPosCpo:=1 to len(aHeadParc)
							CNS->&(aHeadParc[nPosCpo,2]) := aColsParc[nX,nY,nPosCpo]
						Next
						MsUnlock()
						
						CN110PcoLan("000357","02",CNS->CNS_CONTRA,CNS->CNS_REVISA,CNS->CNS_PLANI,CNS->CNS_ITEM,cTpRev)					
					Next
				EndIf
			Next	

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza saldo da planilha e do contrato durante a gravação se possuir parcelas já medidas.     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			CN110AtuSld(cContra,cRevisa,cCron,cFilCod)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza a data final do contrato se for condição de pagamento a periodicidade das parcelas   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			CN110CtrDtF(cContra,cRevisa,cCondPg)		  
		ElseIf nOpc == 4//Alteracao
			nPosIt := aScan(aHeadParc,{|x| AllTrim(x[2])=="CNS_ITEM"})

			For nx := 1 to len(oGetDados:aCols)
				dbSelectArea("SIX")
				dbSetOrder(1)
				If dbSeek("CNF3")
					dbSelectArea("CNF")
					dbSetOrder(3)
					dbSeek(cFilCod+cContra+cRevisa+cCron+oGetDados:aCols[nX][nPos1])
				Else
					dbSelectArea("CNF")					
					dbSetOrder(2)
					dbSeek(cFilCod+cContra+cRevisa+cCron+oGetDados:aCols[nX][nPos2])
				EndIf
				If Found()
					RecLock("CNF",.F.)
					For nY:=1 to len(aHeader)
						CNF->&(aHeader[nY,2]) := oGetDados:aCols[nX,nY]
					Next
					CNF->CNF_VLPREV := oGetDados:aCols[nX][nPos3]
					CNF->CNF_SALDO  := oGetDados:aCols[nX][nPos5]
					CNF->CNF_DTVENC := oGetDados:aCols[nX][nPos6]
					MsUnLock()
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Executa lancamento do PCO ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					PcoDetLan("000357","01","CNTA110")
					
					If AliasInDic("CNS") .And. len(aColsParc) > 0
						dbSelectArea("CNS")
						dbSetOrder(1)
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Altera itens do cronograma fisico             ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						For nY:=1 to len(aColsParc[nx])
							dbSelectArea("CNS")
							dbSetOrder(1)
							If dbSeek(xFilial("CNS")+cContra+cRevisa+cCron+CNF->CNF_PARCEL+aColsParc[nx,nY,nPosIt])
								RecLock("CNS",.F.)							
								For nPosCpo := 1 to len(aHeadParc)
									CNS->&(aHeadParc[nPosCpo,2]) := aColsParc[nX,nY,nPosCpo]
								Next nPosCpo
								MsUnlock()
								
								MsUnlock()  
								
								CN110PcoLan("000357","02",CNS->CNS_CONTRA,CNS->CNS_REVISA,CNS->CNS_PLANI,CNS->CNS_ITEM,cTpRev)
						
								
								/*
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Posicionar o Item da Planilha de contrato, chamar o detlan para um item novo (a ser criado) ³
								//³ do ponto de lancamento do processo 000357													³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								aAreaCNB := CNB->(GetArea())
						
								CNB->(dBSetOrder(1)) //CNB_FILIAL+CNB_CONTRA+CNB_REVISA+CNB_NUMERO+CNB_ITEM
								CNB->(dbSeek(xFilial("CNB")+(CNS->CNS_CONTRA+CNS->CNS_REVISA+CNS->CNS_PLANI+CNS->CNS_ITEM)))
								
								PcoDetLan("000357","02","CNTA110")
								
								RestArea(aAreaCNB)*/
							EndIf
						Next
						CNS->( FKCommit() )
					EndIf
				EndIF
			Next

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza saldo da planilha e do contrato durante a gravação se possuir parcelas já medidas.     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			CN110AtuSld(cContra,cRevisa,cCron,cFilCod)   
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza a data final do contrato se for condição de pagamento a periodicidade das parcelas   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			CN110CtrDtF(cContra,cRevisa,cCondPg)	
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Ponto de entrada para gerar títulos provisórios ou não     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			If ExistBlock("CN110GRPR")
				lCN110GRPR := ExecBlock("CN110GRPR",.F.,.F.)
				If Valtype(lCN110GRPR)<>"L"
 					lCN110GRPR := .T.
				EndIf
			EndIf
			
			dbSelectArea("CN9")
			dbSetOrder(1)
			If dbSeek(xFilial("CN9")+cContra+cRevisa) .And. AllTrim(CN9->CN9_SITUAC) == DEF_SVIGE .And. (GetNewPar( "MV_CNPROVI" ,  "S" ) == "S") .And. lCN110GRPR
				MsAguarde({||CN100ETit(cContra,cRevisa,cCron)},STR0070)//Exclui Titulos provisorios
				MsAguarde({||CN100CTit(cContra,cRevisa,cCron)},STR0071)//Gera Titulos provisorios
			EndIf
			
		ElseIf nOpc == 5//Exclusao
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Altera cabecalho das planilhas                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("CNA")
			dbSetOrder(2) //CNA_FILIAL+CNA_CRONOG
			While dbSeek(cFilCod+cCron)
				If CNA->CNA_REVISA == cRevisa
					RecLock("CNA",.F.)
					CNA->CNA_CRONOG := Space(TamSX3("CNA_CRONOG")[1])
					CNA->CNA_SALDO := CNA->CNA_VLTOT
					MsUnlock()
				EndIf
			EndDo
			
			If AliasInDic("CNS")
				dbSelectArea("CNS")
				dbSetOrder(1)

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Seleciona itens do cronograma fisico          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cQuery := "SELECT CNS.R_E_C_N_O_ as RECNO "
				cQuery += "  FROM "+RetSQLName("CNS")+" CNS"
				cQuery += " WHERE CNS.CNS_FILIAL = '"+xFilial("CNS")+"'"
				cQuery += "   AND CNS.CNS_CONTRA = '"+cContra+"'"
				cQuery += "   AND CNS.CNS_REVISA = '"+cRevisa+"'"
				cQuery += "   AND CNS.CNS_CRONOG = '"+cCron+"'"
				cQuery += "   AND CNS.D_E_L_E_T_ = ' '"
				
				cAlias := GetNextAlias()
				cQuery := ChangeQuery( cQuery )
				dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Exclui itens do cronograma fisico             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				While !(cAlias)->(Eof())
					CNS->(dbGoTo((cAlias)->RECNO))
					
					CN110PcoLan("000357","02",CNS->CNS_CONTRA,CNS->CNS_REVISA,CNS->CNS_PLANI,CNS->CNS_ITEM,cTpRev,.T.)
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Posicionar o Item da Planilha de contrato, chamar o detlan para um item novo (a ser criado) ³
					//³ do ponto de lancamento do processo 000357													³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					/*aAreaCNB := CNB->(GetArea())
					
					CNB->(dBSetOrder(1)) //CNB_FILIAL+CNB_CONTRA+CNB_REVISA+CNB_NUMERO+CNB_ITEM
					CNB->(dbSeek(xFilial("CNB")+CNS->(CNS_CONTRA+CNS_REVISA+CNS_PLANI+CNS_ITEM)))
					
					PcoDetLan("000357","02","CNTA110",.T.)
					
					RestArea(aAreaCNB)*/
					
					RecLock("CNS",.F.)
					dbDelete()
					MsUnlock()
					(cAlias)->(dbSkip())
				EndDo
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Query para obter o valor das parcelas ja medidas  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cAliasQry := GetNextAlias()
			
			cQuery := "SELECT SUM(CNF_VLREAL) AS VLREAL "
			cQuery += "  FROM " + RetSqlName( "CNF" ) 
			cQuery += " WHERE CNF_FILIAL = '" + xFilial( "CNF" )+"'"
			cQuery += "   AND CNF_NUMERO = '" + cCron + "'"
			cQuery += "   AND D_E_L_E_T_ = ' ' "	
			
			cQuery := ChangeQuery( cQuery )	
			dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasQry, .F., .T. )	
			
			TCSetField( cAliasQry, "VLREAL", "N", TamSX3("CNF_VLREAL")[1], TamSX3("CNF_VLREAL")[2] )
			
			nVlReal := ( cAliasQry )->VLREAL	
			
			( cAliasQry )->( dbCloseArea() )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Exclui cronograma                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("CNF")
			dbSetOrder(2)
			While dbSeek(cFilCod+cContra+cRevisa+cCron)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Exclui lancamento do PCO  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				PcoDetLan("000357","01","CNTA110",.T.)
				RecLock("CNF",.F.)
				dbDelete()
				MsUnLock()
			EndDo
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o saldo do contrato                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("CN9")
			dbSetorder(1)
			If dbSeek(xFilial("CN9")+cContra+cRevisa)
				RecLock("CN9",.F.)
				CN9->CN9_SALDO := CN9->CN9_SALDO + nVlReal
				MsUnLock()
			EndIf
			
			If ExistBlock("CN110EXCRO")
			     ExecBlock("CN110EXCRO",.F.,.F.,{cCron,cContra,cRevisa})
			EndIf			
			
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza as planilhas com o cronograma        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("CNA")
		dbSetorder(1)
		For nX:=1 to Len(aPlanilha)
			If dbSeek(xFilial("CNA")+cContra+cRevisa+aPlanilha[nx][2])
				RecLock("CNA",.F.)
				CNA->CNA_CRONOG := cCron
				MsUnLock()
			EndIf
		Next
		
		If (__lSX8)
			ConfirmSX8()
		EndIf
		EvalTrigger()
		msUnlockAll()       
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Executa PE apos a gravacao      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ExistBlock("CN110GRV")
			ExecBlock("CN110GRV",.F.,.F.,{nOpc})
		EndIf
		
		If nOpc == 5
			MsgInfo(STR0102)//"Cronograma excluído com sucesso"
		Else
			MsgInfo(STR0063)//"Cronograma encerrado com sucesso"
		EndIf
	EndIf
EndIf
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN100VldLFor³ Autor ³ Marcelo Custodio      ³ Data ³16.01.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Valida linha atual do fornecedor                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA100                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN100VldLFor()
Local lRet := .T.

lRet := ExistCpo("SA2",ogetDad1:aCols[n,aScan(aHeader1,{|x| x[2] == "CNC_CODIGO"})]+M->CNC_LOJA)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN100FsVls  ³ Autor ³ Marcelo Custodio      ³ Data ³16.01.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Valida quantidade do cronograma fisico                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA110                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN110FsVld()
Local lRet     := .F.
Local nPosDist := aScan(aHeader,{|x| AllTrim(x[2])=="CNS_DISTSL"})
Local nPosQtd  := aScan(aHeader,{|x| AllTrim(x[2])=="CNS_PRVQTD"})
Local nPosSld  := aScan(aHeader,{|x| AllTrim(x[2])=="CNS_SLDQTD"})
Local nPosRlz  := aScan(aHeader,{|x| AllTrim(x[2])=="CNS_RLZQTD"})
Local nTotItens := 0
Local nTamTot  := TamSX3("CNF_VLPREV")[2]   
Local nx       := 0   
Local nDesc    := 0
Local cContra  := Iif(Type("cRevisaCNF")=="C".And.IsInCallStack( "CNTA110"),cContraCNF,CNF->CNF_CONTRA)  
Local cRevisa  := Iif(Type("cRevisaCNF")=="C".And.IsInCallStack( "CNTA110"),cRevisaCNF,CNF->CNF_REVISA)  

Local cClient    := Posicione("CN9",1,xFilial("CN9")+cContra+cRevisa,"CN9_CLIENT")  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o valor informado < que o saldo - quantidade medida    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet := (M->CNS_PRVQTD >= aCols[n,nPosRlz])

If lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem o total dos demais itens da parcela ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTotItens := 0           
	
	For nx := 1 to Len(aCols)
		If nx != n      
			If !Empty(cClient)        
				FtDescItem(0,aItVl[nx,1],aCols[nx,nPosQtd],0,aItVl[nx,7],@nDesc,0,1,,)      
			Else
				nDesc :=  (((aCols[nx,nPosQtd]*aItVl[nx,1])*aItVl[nx,7])/100)
			EndIf                     
			nTotItens += (aCols[nx,nPosQtd]*aItVl[nx,1])-nDesc
		EndIf
	Next

	
	If !Empty(cClient)  
		FtDescItem(0,aItVl[n,1],M->CNS_PRVQTD,0,aItVl[n,7],@nDesc,0,1,,)       
	Else
		nDesc := (((M->CNS_PRVQTD*aItVl[n,1])*aItVl[n,7])/100)
	EndIf
  
	nTotFsc := (M->CNS_PRVQTD*aItVl[n,1])-nDesc
	nTotFsc += Round(nTotItens,nTamTot) // valor dos demais itens
	oTotFsc:Refresh()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Soma diferenca no saldo a distribuir   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If M->CNS_PRVQTD > aCols[n,nPosQtd]
		aCols[n,nPosDist] -= (M->CNS_PRVQTD-aCols[n,nPosQtd])
	Else
		aCols[n,nPosDist] += (aCols[n,nPosQtd]-M->CNS_PRVQTD)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza saldo a medir                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCols[n,nPosSld] := M->CNS_PRVQTD-aCols[n,nPosRlz]

EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN100LdFsc  ³ Autor ³ Marcelo Custodio      ³ Data ³16.01.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Carrega o cronograma fisico                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aExp01 - Array contendo os itens do cronograma fisico        ³±±
±±³          ³ aExp02 - Array contento o cabecalho do cronograma fisico     ³±±
±±³          ³ aExp03 - Array contendo os valores e quantidades dos itens   ³±±
±±³          ³          do cronograma ficiso (planilha)                     ³±±
±±³          ³ cExp04 - Codigo do contrato                                  ³±±
±±³          ³ cExp05 - Codigo da revisao                                   ³±±
±±³          ³ cExp06 - Codigo do cronograma                                ³±±
±±³          ³ cExp07 - Codigo da planilha                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA110                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN110LdFsc(aColsParc,aHeadParc,aItVl,cContra,cRevisa,cCronog,cPlan)

Local cAliasCNS   := ""
Local cAliasCNB   := ""   
Local cParc       := ""
Local cQuery      := ""

Local nX
Local nCont       := 0 
Local nQuant      := 0

Local aStrucCNS   := CNS->(dbStruct())
Local aPrdPar     := {}
Local lReali      := .F.  

dbSelectArea("CN9")
dbSetORder(1)
dbSeek(xFilial("CN9")+cContra+cRevisa)

If CN9->CN9_SITUAC == DEF_SREVS
	dbSelectArea("CN0")
	dbSetOrder(1)
	dbSeek(xFilial("CN0")+CN9->CN9_TIPREV)
	lReali  := (CN0->CN0_TIPO == DEF_REALI)
EndIf       

cAliasCNB := GetNextAlias()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona os itens da planilha         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT DISTINCT CNB.CNB_ITEM, CNB.CNB_VLUNIT, CNB.CNB_REALI, CNB.CNB_DESC, CNB.CNB_QUANT, CNB.CNB_PRODUT, CNB.CNB_DESCRI, CNB.CNB_QTDORI , CNB.CNB_VLDESC"    
If CNS->(FieldPos("CNS_ITOR")) > 0    
	cQuery += " , CNS.CNS_ITOR "
EndIf
cQuery += "  FROM "+ RetSQLName("CNB") +" CNB, "+ RetSQLName("CNS") +" CNS "
cQuery += " WHERE CNB.CNB_FILIAL = '"+xFilial("CNB")+"'"  
cQuery += "   AND CNS.CNS_FILIAL = '"+xFilial("CNS")+"'"  
cQuery += "   AND CNB.CNB_CONTRA = CNS.CNS_CONTRA"
cQuery += "   AND CNB.CNB_REVISA = CNS.CNS_REVISA"
cQuery += "   AND CNB.CNB_NUMERO = CNS.CNS_PLANI"
cQuery += "   AND CNB.CNB_ITEM   = CNS.CNS_ITEM"   
cQuery += "   AND CNB.CNB_CONTRA = '"+cContra+"'"
cQuery += "   AND CNB.CNB_REVISA = '"+cRevisa+"'"
cQuery += "   AND CNB.CNB_NUMERO = '"+cPlan+"'"
cQuery += "   AND CNB.D_E_L_E_T_ = ' ' "
cQuery += "   AND CNS.D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY CNB.CNB_ITEM"
			
cQuery := ChangeQuery(cQuery)	
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasCNB,.F.,.T.)
	
TCSetField(cAliasCNB,"CNB_VLUNIT" ,"N",TamSX3("CNB_VLTOT")[1],TamSX3("CNB_VLTOT")[2])
TCSetField(cAliasCNB,"CNB_REALI"  ,"N",TamSX3("CNB_REALI")[1],TamSX3("CNB_REALI")[2])
TCSetField(cAliasCNB,"CNB_DESC"   ,"N",TamSX3("CNB_DESC")[1] ,TamSX3("CNB_DESC")[2])
TCSetField(cAliasCNB,"CNB_QUANT"  ,"N",TamSX3("CNB_QUANT")[1],TamSX3("CNB_QUANT")[2])

cAliasCNS := GetNextAlias()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona os itens do cronograma fisico³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT CNS.*,CNS.R_E_C_N_O_ RECNOCNS "
cQuery += "  FROM "+RetSQLName("CNS")+" CNS,"+ RetSQLName("CNB")+" CNB "
cQuery += " WHERE CNS.CNS_FILIAL = '"+xFilial("CNS")+"'"
cQuery += "   AND CNS.CNS_CONTRA = '"+cContra+"'"
cQuery += "   AND CNS.CNS_REVISA = '"+cRevisa+"'"
cQuery += "   AND CNS.CNS_CRONOG = '"+cCronog+"'"  
cQuery += "   AND CNB.CNB_FILIAL = '"+xFilial("CNB")+"'"
cQuery += "   AND CNB.CNB_CONTRA = CNS.CNS_CONTRA "
cQuery += "   AND CNB.CNB_REVISA = CNS.CNS_REVISA "
cQuery += "   AND CNB.CNB_NUMERO = CNS.CNS_PLANI  "
cQuery += "   AND CNB.CNB_ITEM   = CNS.CNS_ITEM   "         
cQuery += " AND CNS.D_E_L_E_T_ = ' ' "
cQuery += " AND CNB.D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY CNS.CNS_PARCEL,CNS.CNS_ITEM"

cQuery := ChangeQuery(cQuery)	
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasCNS,.F.,.T.)			

For nx:=1 to len(aStrucCNS)
	if (cAliasCNS)->(FieldPos(aStrucCNS[nx,1])) > 0 .And. aStrucCNS[nx,2] <> "C"
		TCSetField( cAliasCNS, aStrucCNS[nx,1], aStrucCNS[nx,2], aStrucCNS[nx,3], aStrucCNS[nx,4] )
	endif
Next   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Varre os itens do cronograma fisico    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
While !(cAliasCNS)->(Eof())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o Item que está no Cronograma, existe na Planilha       ³
	//|A Consistencia foi adicionada, pois anteriormente a planilha após   |
	//|a revisão ser gerada somente com os itens que possuiam saldo.       |  
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	DbSelectArea("CNB")
	DbSetOrder(1)
	MsSeek(xFilial("CNB")+(cAliasCNS)->CNS_CONTRA+(cAliasCNS)->CNS_REVISA+(cAliasCNS)->CNS_PLANI+(cAliasCNS)->CNS_ITEM)
	If Eof()
		(cAliasCNS)->(dbSkip())
		Loop
	EndIf
	
	nCont++

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verica se mudou a parcela              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If cParc != (cAliasCNS)->CNS_PARCEL
		aAdd(aColsParc,{})
		nCont := 1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Retorna os itens da planilha           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		(cAliasCNB)->(dbGoTop())
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Armazena quantidade prevista no array aPrdPar, ³
	//³para calculo do saldo a distribuir             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      

	If Len(aPrdPar) < nCont   
		aAdd(aPrdPar,(cAliasCNS)->CNS_PRVQTD) 
	Else
		aPrdPar[nCont] += (cAliasCNS)->CNS_PRVQTD 
	EndIf

	aAdd(aColsParc[len(aColsParc)],Array(len(aHeadParc)+1))
	For nx:=1 to len(aHeadParc)
		If	IsHeadRec(aHeadParc[nx,2])
			aColsParc[len(aColsParc),nCont,nx] := (cAliasCNS)->RECNOCNS
		ElseIf IsHeadAlias(aHeadParc[nx,2])
			aColsParc[len(aColsParc),nCont,nx] := "CNS"
		ElseIf aHeadParc[nx,10] != "V"
			aColsParc[len(aColsParc),nCont,nx] := (cAliasCNS)->(FieldGet((cAliasCNS)->(FieldPos(aHeadParc[nx,2]))))
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posiciona no item da planilha                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			While !(cAliasCNB)->(Eof()) .AND. (cAliasCNB)->CNB_ITEM != (cAliasCNS)->CNS_ITEM
				(cAliasCNB)->(dbSkip())
			EndDo

			Do Case
				Case aHeadParc[nx,2] == "CNS_PRODUT"//Preenche o codigo do produto
					aColsParc[len(aColsParc),nCont,nx] := (cAliasCNB)->CNB_PRODUT
				Case aHeadParc[nx,2] == "CNS_DESCRI"//Preenche a descricao do produto
					aColsParc[len(aColsParc),nCont,nx] := (cAliasCNB)->CNB_DESCRI
				Case aHeadParc[nx,2] == "CNS_TOTQTD"//Preenche a quantidade total
					aColsParc[len(aColsParc),nCont,nx] := (cAliasCNB)->CNB_QUANT
			EndCase
		EndIf
	Next
	aColsParc[len(aColsParc),nCont,len(aHeadParc)+1] := .F.

	cParc := (cAliasCNS)->CNS_PARCEL
	(cAliasCNS)->(dbSkip())
EndDo
(cAliasCNS)->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Retorna no topo dos itens da planilha          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
(cAliasCNB)->(dbGoTop())
nCont:=0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta array aItVl                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !(cAliasCNB)->(Eof())
	nCont++
	If len(aPrdPar) < nCont
		aAdd(aPrdPar,0)
	EndIf
                                         
	If CNS->(FieldPos("CNS_ITOR")) > 0      
		If Empty((cAliasCNB)->CNS_ITOR)
		   nQuant := (cAliasCNB)->CNB_QUANT-aPrdPar[nCont]
		   If nQuant <= 0.01 .And. nQuant >= -0.01  
			   nQuant := 0
		   EndIf
		EndIf                              
	EndIf             
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona item com o valor do item, a quantidade total e ³
	//³o saldo a distribuir com base no aPrdPar                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
	If !lReali                                       
		aAdd(aItVl,{(cAliasCNB)->CNB_VLUNIT,(cAliasCNB)->CNB_QUANT,nQuant,(cAliasCNB)->CNB_ITEM,(cAliasCNB)->CNB_VLUNIT,(cAliasCNB)->CNB_QTDORI,(cAliasCNB)->CNB_DESC,(cAliasCNB)->CNB_VLDESC})
	Else
		aAdd(aItVl,{(cAliasCNB)->CNB_REALI,(cAliasCNB)->CNB_QUANT, nQuant,(cAliasCNB)->CNB_ITEM,(cAliasCNB)->CNB_VLUNIT,(cAliasCNB)->CNB_QTDORI,(cAliasCNB)->CNB_DESC,(cAliasCNB)->CNB_VLDESC})
	EndIf
	(cAliasCNB)->(dbSkip())
EndDo

(cAliasCNB)->(dbCloseArea())
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN110VisFis ³ Autor ³ Marcelo Custodio      ³ Data ³16.01.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Exibe e permite carregar os valores previstos no cronograma  ³±±
±±³          ³ fisico no momento da medicao                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp01 - Codigo do contrato                                  ³±±
±±³          ³ cExp02 - Codigo da revisao                                   ³±±
±±³          ³ cExp03 - Codigo da planilha                                  ³±±
±±³          ³ cExp04 - Competencia                                         ³±±
±±³          ³ oExp04 - Objeto getdados da medicao                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA130                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CN110VisFis(cContra,cRevisa,cPlan,cCompet,oGet,lVisu,cParcel)

Local oDlg
Local ogetFsc

Local lRet      := .F.

Local nx        := 0
Local ny        := 0
Local nPosCNE   := 0
Local nPosCNS   := 0
Local nPosQuant := 0
Local nPosSld   := 0
Local nPosSldMed:= 0
Local nPosItCNE := aScan(oGet:aHeader,{|x| AllTrim(x[2])=="CNE_ITEM"})
Local nOpca

Local cQuery    := ""
Local cAlias    := ""               

Local aArea       := GetArea()
Local aSavaHeader := aClone(oGet:aHeader)
Local aStrucCNS   := CNS->(dbStruct())
Local aHeadParc   := {}
Local aColsParc   := {}

DEFAULT lVisu   := .F.
DEFAULT cParcel := ""

dbSelectArea("CNF")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta estrutura fisica              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CN110MtFsc(aHeadParc,.T.)

cAlias := GetNextAlias()
cQuery := "SELECT CNS.*,CNB.CNB_PRODUT,CNB.CNB_DESCRI,CNB.CNB_QUANT,CNB.R_E_C_N_O_ RECNOCNB "
cQuery += "  FROM "+RetSQLName("CNS")+" CNS, "+RetSQLName("CNA")+" CNA, "+RetSQLName("CNF")+" CNF , "+RetSQLName("CNB")+" CNB "
cQuery += " WHERE CNS.CNS_FILIAL = '"+xFilial("CNS")+"'"
cQuery += "   AND CNA.CNA_FILIAL = '"+xFilial("CNA")+"'"
cQuery += "   AND CNB.CNB_FILIAL = '"+xFilial("CNB")+"'"
cQuery += "   AND CNF.CNF_FILIAL = '"+xFilial("CNF")+"'"
cQuery += "   AND CNS.CNS_CONTRA = '"+cContra+"'"
cQuery += "   AND CNS.CNS_CONTRA = CNA.CNA_CONTRA "
cQuery += "   AND CNS.CNS_CONTRA = CNB.CNB_CONTRA "
cQuery += "   AND CNS.CNS_CONTRA = CNF.CNF_CONTRA "
cQuery += "   AND CNS.CNS_REVISA = '"+cRevisa+"' "
cQuery += "   AND CNS.CNS_REVISA = CNA.CNA_REVISA "
cQuery += "   AND CNS.CNS_REVISA = CNB.CNB_REVISA "
cQuery += "   AND CNS.CNS_REVISA = CNF.CNF_REVISA "
cQuery += "   AND CNA.CNA_NUMERO = '"+cPlan+"'" 
cQuery += "   AND CNS.CNS_CRONOG = CNA.CNA_CRONOG "
cQuery += "   AND CNS.CNS_CRONOG = CNF.CNF_NUMERO "
cQuery += "   AND CNF.CNF_COMPET = '"+cCompet+"' AND "
If !Empty(cParcel)
	cQuery += " CNF.CNF_PARCEL = '"+cParcel+"' AND "
EndIf
cQuery += "       CNS.CNS_PARCEL = CNF.CNF_PARCEL "
cQuery += "   AND CNS.CNS_ITEM   = CNB.CNB_ITEM   "
cQuery += "   AND CNA.CNA_NUMERO = CNB.CNB_NUMERO "
cQuery += "   AND CNS.D_E_L_E_T_ = ' ' "
cQuery += "   AND CNA.D_E_L_E_T_ = ' ' "
cQuery += "   AND CNB.D_E_L_E_T_ = ' ' "
cQuery += "   AND CNF.D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY CNS.CNS_ITEM "

cQuery := ChangeQuery(cQuery)	
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.F.,.T.)			

For nx:=1 to len(aStrucCNS)
	if (cAlias)->(FieldPos(aStrucCNS[nx,1])) > 0 .And. aStrucCNS[nx,2] <> "C"
		TCSetField( cAlias, aStrucCNS[nx,1], aStrucCNS[nx,2], aStrucCNS[nx,3], aStrucCNS[nx,4] )
	endif
Next
TCSetField(cAlias,"CNB_QUANT"  ,"N",TamSX3("CNB_QUANT")[1],TamSX3("CNB_QUANT")[2])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona os campos de Alias e Recno ao aHeader para WalkThru.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ADHeadRec("CNB",aHeadParc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Preenche os itens do cronograma fisico³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                                                          
While !(cAlias)->(Eof())  
	For ny:=1 to len(oGet:aCols)   
		If (cAlias)->CNS_ITEM == oGet:aCols[ny,nPosItCNE] 
			aAdd(aColsParc,Array(len(aHeadParc)+1))
		
			For nx:=1 to len(aHeadParc)
				If	IsHeadRec(aHeadParc[nX,2])
					aColsParc[len(aColsParc),nx] := (cAlias)->RECNOCNB
				ElseIf IsHeadAlias(aHeadParc[nX,2])
					aColsParc[len(aColsParc),nx] := "CNB"
				ElseIf aHeadParc[nx,10] != "V"
					aColsParc[len(aColsParc),nx] := (cAlias)->&(aHeadParc[nX,2])
				Else
					Do Case
						Case aHeadParc[nx,2] == "CNS_PRODUT"//Preenche o codigo do produto
							aColsParc[len(aColsParc),nx] := (cAlias)->CNB_PRODUT
						Case aHeadParc[nx,2] == "CNS_DESCRI"//Preenche a descricao do produto
							aColsParc[len(aColsParc),nx] := (cAlias)->CNB_DESCRI
						Case aHeadParc[nx,2] == "CNS_TOTQTD"//Preenche a quantidade total
							aColsParc[len(aColsParc),nx] := (cAlias)->CNB_QUANT
						OtherWise
							aColsParc[len(aColsParc),nx] := CriaVar(aHeadParc[nx,2])
					EndCase
				EndIf
			Next  
			aColsParc[len(aColsParc),(len(aHeadParc)+1)] := .F.
		EndIf    
	Next  
	
	(cAlias)->(dbSkip())
EndDo

(cAlias)->(dbCloseArea())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta Dialog                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0072) FROM 009,000 TO 025,060 OF oMainWnd//"Cronograma Fisico"
 
@ 005, 005 SAY OemToAnsi(STR0081) PIXEL // "Cronograma Fisico"

ogetFsc := MsNewGetDados():New(013,005,100,232,0,,,,,,,,,,oDlg,aHeadParc,aColsParc)

DEFINE SBUTTON FROM 105, 203 TYPE 1 ACTION (oDlg:End()) ENABLE OF oDlg 

If !lVisu
	@ 105,172 BUTTON OemToAnsi(STR0079) SIZE 29 ,13  ACTION (nOpca:=1,oDlg:End()) OF oDlg PIXEL//"Carregar"
EndIf
@ 105,203 BUTTON OemToAnsi(STR0080) SIZE 29 ,13  ACTION (nOpca:=2,oDlg:End()) OF oDlg PIXEL//"Fechar"

ACTIVATE MSDIALOG oDlg CENTERED

If nOpca==1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza aCols da medicao           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCols     := oGet:aCols
	nPosQuant := aScan(oGet:aHeader,{|x| AllTrim(x[2])=="CNE_QUANT"})
	nPosSld   := aScan(aHeadParc,{|x| AllTrim(x[2]) == "CNS_SLDQTD"})
	nPosSldMed:= aScan(oGet:aHeader,{|x| AllTrim(x[2])=="CNE_QTAMED"})
	For nx:=1 to len(aColsParc)
		If aColsParc[nx,nPosSld] <= oGet:aCols[nx,nPosSldMed] 
			oGet:aCols[nx,nPosQuant] := If((aColsParc[nx,nPosSld]>0),aColsParc[nx,nPosSld],0)
		Else
			oGet:aCols[nx,nPosQuant] := oGet:aCols[nx,nPosSldMed]
		EndIf
		RunTrigger(2,nx,,,"CNE_QUANT ")
	Next
	oGet:aCols := aCols
	
	lRet := .T.
EndIf       


oGet:aHeader:= aClone(aSavaHeader) 
RestArea(aArea)
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Fabio Alves Silva     ³ Data ³18/10/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados         ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()     
PRIVATE aRotina	:= { 	{ OemToAnsi(STR0002), "AxPesqui"  , 0, 1, 0, .F.},;//"Pesquisar"
								{ OemToAnsi(STR0003), "CN110Manut", 0, 2, 0, nil},;//"Visualizar"
								{ OemToAnsi(STR0004), "CN110Manut", 0, 3, 0, nil},;//"Incluir"
								{ OemToAnsi(STR0005), "CN110Manut", 0, 4, 0, nil},;//"Alterar"
								{ OemToAnsi(STR0006), "CN110Manut", 0, 5, 0, nil}} //"Excluir"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada utilizado para inserir novas opcoes no array aRotina  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("CTA110MNU")
	ExecBlock("CTA110MNU",.F.,.F.)
EndIf
Return(aRotina)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CN110VldDt³ Autor ³ Marcelo Custodio      ³ Data ³11/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida data prevista                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CN110VldDt()
Local lRet       := .T.
Local lVldVige   := GetNewPar("MV_CNFVIGE","N") == "N"        

Local nPosDtPrv  := aScan(oGetDados:aHeader,{ |x|  UPPER(AllTrim(x[2])) == "CNF_PRUMED"})
Local nPosDtVct  := aScan(oGetDados:aHeader,{ |x|  UPPER(AllTrim(x[2])) == "CNF_DTVENC"})
Local nPosCompet := aScan(oGetDados:aHeader,{ |x|  UPPER(AllTrim(x[2])) == "CNF_COMPET"})
Local nTot       := len(oGetDados:aCols)
Local nAtual     := oGetDados:OBROWSE:NAT

Local dData  	 := &(Readvar())        
Local cCampo  	 := Readvar()
Local dInicio	 := CN9->CN9_DTINIC
Local dFim		 := CN9->CN9_DTFIM

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se a validação for por competência, aponta para o 1º dia do mes para fazer as comparações. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cCampo == "M->CNF_COMPET"
	dData    :=	CtoD("01/"+ &(Readvar()) )
	dInicio  := CtoD("01/"+StrZero(Month(CN9->CN9_DTINIC),2)+"/"+StrZero(Year(CN9->CN9_DTINIC),4))
	dFim	 := CtoD("01/"+StrZero(Month(CN9->CN9_DTFIM ),2)+"/"+StrZero(Year(CN9->CN9_DTFIM ),4))  
EndIf     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a previsao ultrapassa a proxima parcela se houver  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nAtual < nTot .And. (oGetDados:aCols[nAtual+1,nPosDtPrv] <= dData .Or. ;
	oGetDados:aCols[nAtual+1,nPosDtVct] <= dData .Or. ;
	(cCampo == "M->CNF_COMPET" .And. CtoD("01/"+oGetDados:aCols[nAtual+1,nPosCompet]) < dData))) .Or.;
	(lVldVige .And. ((dData < dInicio) .Or. (dData > dFim)))
	lRet := .F.
Else   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza data de vencimento e competencia da parcela  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cCampo == "M->CNF_PRUMED"
		oGetDados:aCols[nAtual,nPosDtVct]  := dData
		oGetDados:aCols[nAtual,nPosCompet] := StrZero(Month(dData),2)+"/"+StrZero(Year(dData),4)
		oGetDados:oBrowse:Refresh() 
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN110VldRlz ³ Autor ³ Felipe Bittar         ³ Data ³22.08.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Valida alteracao no valor realizado da parcela                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN110VldRlz()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA100 >>> X3_VALID do campo CNF_VLREAL                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN110VldRlz()
Local lRet := .T.
Local nPos1 := aScan(oGetDados:aHeader,{ |x| UPPER(AllTrim(x[2])) == "CNF_VLPREV"})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se previsao e menor que realizado    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If &(Readvar()) > oGetDados:aCols[oGetDados:OBROWSE:NAT,nPos1]
	lRet := .F.
	Aviso(STR0033,STR0082,{"OK"})//"Atencao"#"O valor realizado não pode ser maior do que o valor previsto!"
	o:bEditCol := { || }//Nao atualiza saldo
Else
	o:bEditCol := { || CN110AtuRlz()}//Atualiza saldo
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN110AtuRlz ³ Autor ³ Felipe Bittar         ³ Data ³22.08.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Atualiza saldo da parcela com base no valor ja realizado      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN110AtuRlz()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA100                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN110AtuRlz()
Local nX
Local nPos1 := aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "CNF_VLPREV"})
Local nPos2 := aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "CNF_VLREAL"})
Local nPos3 := aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "CNF_SALDO"})
Local lFisico

lFisico := ((CN1->(FieldPos("CN1_CROFIS")) > 0) .And. Posicione("CN1",1,xFilial("CN1")+CN9->CN9_TPCTO,"CN1_CROFIS") == "1")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Recalculo do saldo da parcela com base no valor realizado   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTotCronog := 0
If lFisico
	For nX := 1 To Len(oGetDados:aCols)
		nTotCronog += Round(oGetDados:aCols[nX,nPos1],TamSX3("CNF_VLPREV")[2])
		oGetDados:aCols[nX,nPos3] := oGetDados:aCols[nX,nPos1]-oGetDados:aCols[nX,nPos2]
	Next nX
Else
	For nX := 1 To Len(aCols)
		If nX == oGetDados:nat
			nTotCronog += Round(aCols[nX,nPos1],TamSX3("CNF_VLPREV")[2])
			aCols[nX,nPos3] := aCols[nX,nPos1]-M->CNF_VLREAL
		Else
			nTotCronog += Round(aCols[nX,nPos1],TamSX3("CNF_VLPREV")[2])
			aCols[nX,nPos3] := aCols[nX,nPos1]-aCols[nX,nPos2]
		EndIf
	Next nX
EndIf

oGetDados:oBrowse:Refresh()
If Type("oCron") != "U"
 	oCron:SetFocus()
  	oGetDados:oBrowse:SetFocus()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN110VRlzFis³ Autor ³ Felipe Bittar         ³ Data ³22.08.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Valida valor realizado no cronograma fisico e atualiza o      ³±±
±±³          ³saldo fisico com base no valor informado                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CN110VRlzFis()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA110 >>> X3_VALID do campo CNS_RLZQTD                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN110VRlzFis()
Local lRet     := .F.
Local nPosQtd  := aScan(aHeader,{|x| AllTrim(x[2])=="CNS_PRVQTD"})
Local nPosSld  := aScan(aHeader,{|x| AllTrim(x[2])=="CNS_SLDQTD"})
Local nPosRlz  := aScan(aHeader,{|x| AllTrim(x[2])=="CNS_RLZQTD"})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o valor realizado eh menor ou igual ao previsto        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet := (M->CNS_RLZQTD <= aCols[n,nPosQtd])

If lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza saldo a medir                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCols[n,nPosSld] := aCols[n,nPosQtd]-M->CNS_RLZQTD
	oTotFsc:Refresh()
Else
	Aviso(STR0033,STR0083,{"OK"})//"Atencao"#"A quantidade realizada não pode ser maior do que a quantidade prevista!"
EndIf

Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³AjustaSX3  ³ Autor ³ Felipe Bittar        ³ Data ³22.08.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao utilizada para ajustar o dicionario SX3             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA110                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX3()
Local aAreaAnt := GetArea()
Local aAreaSX3 := SX3->(GetArea())
Local cVldRlz  := "CN110VldRlz()"
Local cVRlzFis := "CN110VRlzFis() .And. Positivo()"

dbSelectArea("SX3")
dbSetOrder(2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza X3_VALID do campo CNF_VLREAL se necessario		 		      	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SX3->(dbSeek("CNF_VLREAL")) .And. Trim(Upper(SX3->X3_VALID)) != Upper(cVldRlz)
	RecLock("SX3",.F.)
	SX3->X3_VALID  := cVldRlz
	SX3->(MsUnlock())
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza X3_VALID do campo CNS_RLZQTD se necessario		 		      	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SX3->(dbSeek("CNS_RLZQTD")) .And. (Trim(Upper(SX3->X3_VALID)) != Upper(cVRlzFis) .Or. SX3->X3_RESERV != "–€")
	RecLock("SX3",.F.)
	SX3->X3_VALID  := cVRlzFis
	SX3->X3_USADO  	:= "€€€€€€€€€€€€€€ "
	SX3->X3_RESERV	:= "–€"
	SX3->(MsUnlock())
Endif 

If dbSeek("CNF_DTVENC") .And. SX3->X3_VALID != "CN110VlVnc()"
	RecLock("SX3",.F.)
	SX3->X3_VALID := "CN110VlVnc()"
	MsUnlock()
EndIf    

If dbSeek("CNF_COMPETE") .And. SX3->X3_VALID != "CN110VldDt()"
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'CN110VldDt()'
	MsUnlock()
EndIf
       
If dbSeek("CNF_COMPETE") .And. SX3->X3_PICTURE != "@E 99/9999"
	RecLock("SX3",.F.)
	SX3->X3_PICTURE := "@E 99/9999"
	MsUnlock()
EndIf     

If dbSeek("CNF_TXMOED") .And. SX3->X3_VALID != "Positivo()" .Or. SX3->X3_RESERV != "†€"
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'Positivo()'
	SX3->X3_USADO  	:= "€€€€€€€€€€€€€€ "
	SX3->X3_RESERV	:= "†€"
	MsUnlock()
EndIf 

If dbSeek("CNF_VLPREV") .And. !(Upper (SX3->X3_VALID) == 'CN110VldVal()')
	Reclock("SX3", .F.)
	SX3->X3_VALID := 'CN110VldVal()'
	MsUnlock()
EndIf

If Existblock("CN110VLPR") .And. dbSeek("CNF_VLPREV") // Ponto para alterar o conteudo do valid do campo CNF_VLPREV
	Reclock("SX3", .F.)
	SX3->X3_VALID := Execblock("CN110VLPR")
	MsUnlock()
EndIf

RestArea(aAreaSX3)
RestArea(aAreaAnt)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³CalcAvanco³ Autor ³ Felipe Toledo Bittar  ³ Data ³17/09/2008    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Calcula quantidade de dias para avancar e obter a proxima      ³±±
±±³          ³ data prevista                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ nExp01 - Dias de avanco                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ dExp01 - Data da parcela atual                                 ³±± 
±±³ 	     ³ lExp02 - Ajusta data para o final quando passar no mes 02      ³±±
±±³          ³ lExp03 - Ajusta deslocamento do dia 29 quando passar no mes 02 ³±±  
±±³ 	     ³ nExp04 - Data da primeira parcela							  ³±±  
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CalcAvanco(dPrevista,lAjFim,lAjFev,nDia)
Local nMes      := 0
Local nAno      := 0          
Local dDtAux

DEFAULT nDia    := Day(dPrevista)    
DEFAULT lAjFim  := .F.    
DEFAULT lAjFev  := .F.    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se dia da data prevista não for 1º (exceto se a primeira parcela for dia 1º),³
//³ avança para o mês seguinte.                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Day(dPrevista)<>1 .Or. nDia == 1
    nMes := (Month(dPrevista)+1)
Else
	nMes := Month(dPrevista)
EndIf   
		  	
nAno := year (dPrevista) 

If nMes == 13
	nMes := 1
	nAno += 1
EndIf    

dDtAux := cTod(strzero(nDia,2)+"/"+strzero(nMes,2)+"/"+str(nAno,4),"ddmmyyyy")              

If Empty(dDtAux)  //Se data estiver vazia, obtém os primeiro dia do mês seguinte.
	If lAjFim     
		nAvanco   := LastDay(CtoD("01/"+strzero(nMes,2)+"/"+str(nAno,4),"ddmmyyyy"))-dPrevista
	Else
		nAvanco   := LastDay(CtoD("01/"+strzero(nMes,2)+"/"+str(nAno,4),"ddmmyyyy"))+1-dPrevista
	EndIf
Else
	nAvanco   := dDtAux - dPrevista 
EndIf      

Return nAvanco

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³CN110Perio³ Autor ³ Felipe Toledo Bittar  ³ Data ³ 03/10/2008   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel pela periodicidade entre as parcelas do     ³±±
±±³          ³ cronograma                                                     ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lExp01 - Opcao de Periodicidade se e por Cond. de Pagto ou nao ³±± 
±±³ 	     ³ cExp02 - Condicao de pagamento das parcelas do Cronograma      ³±±
±±³          ³ nExp03 - Quantidade de parcelas do cronograma				  ³±±  
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CN110Perio(lAtCronog,cCondPg,nParcelas,dPrevista,cCompete)      
Default cCondPg  := ""
Default nParcelas:= 0
Default dPrevista:= dDataBase                                     
Default cCompete := ""

cCondPg   := IIf (lCondicao,CriaVar("CNF_CONDPG",.F.),"")
nParcelas := 0
dPrevista := dDataBase 
cCompete := strzero(Month(dDataBase),2)+"/"+strzero(Year(dDataBase),4)

If oTpPeriod:nat == 1
	nDiaPar   := 30  
	lDias     := .F.  
	lAtCronog := .T.    
ElseIf oTpPeriod:nat == 2
	nDiaPar   := 15
	lDias	  := .F.
	lAtCronog := .T.    
ElseIf oTpPeriod:nat == 3
	lDias     := .T.
	lAtCronog := .T.    	 
Else                    
	If lCondicao
 		If oTpPeriod:nat == 4
			nDiaPar   := 0
			lDias     := .F.
			lAtCronog := .F. 
		EndIf
	EndIf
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
±±³ Uso      ³ CNTA110                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjHelp()

Local aHlpP	:=	{}
Local aHlpE	:=	{}
Local aHlpS	:=	{}

aAdd (aHlpP, "O tamanho do campo CNF_PARCEL não      ")
aAdd (aHlpP, "permite a configuração da quantidade de")
aAdd (aHlpP, "parcelas inserida.")                                                 
aAdd (aHlpE, "The size of the field CNF_PARCEL does ")
aAdd (aHlpE, "not allow configuration of inserted   ")
aAdd (aHlpE, "installment amount.")
aAdd (aHlpS, "El tamano del campo CNF_PARCEL no      ")
aAdd (aHlpS, "permite la configuracion de la cantidad")
aAdd (aHlpS, "de cuotas incluida.")
PutHelp ("PCNTA110NPA", aHlpP, aHlpE, aHlpS, .T.)
//
aHlpP	:=	{}
aHlpE	:=	{}
aHlpS	:=	{}
aAdd (aHlpP, "Verifique o tamanho do Grupo de Campos ")
aAdd (aHlpP, "de Parcelas no Módulo Configurador do  ")
aAdd (aHlpP, "sistema e os parâmetros:")
aAdd (aHlpP, "MV_CNVIGCP, MV_CNCOMCP.")
aAdd (aHlpE, "Check the size of Installment Field    ")
aAdd (aHlpE, "in system Configurator module and ")          
aAdd (aHlpE, "parameters: MV_CNVIGCP, MV_CNCOMCP.")
aAdd (aHlpS, "Verifique el tamano del Grupo de Campos")
aAdd (aHlpS, "de Cuotas en el Modulo de Configuracion")
aAdd (aHlpS, "del sistema y los parámetros:")
aAdd (aHlps, "MV_CNVIGCP, MV_CNCOMCP.")
PutHelp ("SCNTA110NPA", aHlpP, aHlpE, aHlpS, .T.)   

aHlpP	:=	{}
aHlpE	:=	{}
aHlpS	:=	{}
                        
aAdd (aHlpP, "Valor previsto não deve ser menor que o")
aAdd (aHlpP, "realizado com o para a Revisão de     ")
aAdd (aHlpP, "Realinhamento com parcelas totalmente ")
aAdd (aHlpP, "medidas. ")
aAdd (aHlpE, " ")
aAdd (aHlpE, " ")
aAdd (aHlpE, " ")
aAdd (aHlpS, " ")
aAdd (aHlpS, " ")
aAdd (aHlpS, " ")
PutHelp ("PCNTA110RET", aHlpP, aHlpE, aHlpS, .T.)     

aHlpP	:=	{}
aHlpE	:=	{}
aHlpS	:=	{}
                     
aAdd (aHlpP, "Valor previsto não deve ser menor que a")
aAdd (aHlpP, "soma do realizado com o saldo parcial ")
aAdd (aHlpP, "para a Revisão de Realinhamento com ")
aAdd (aHlpP, "parcelas parcialmente medidas.")
aAdd (aHlpE, " ")
aAdd (aHlpE, " ")
aAdd (aHlpE, " ")
aAdd (aHlpS, " ")
aAdd (aHlpS, " ")
aAdd (aHlpS, " ")
PutHelp ("PCNTA110REP", aHlpP, aHlpE, aHlpS, .T.)

aHlpP	:=	{}
aHlpE	:=	{}
aHlpS	:=	{}
                     
aAdd (aHlpP, "Tipo da condição de pagamento não ")
aAdd (aHlpP, "permitido.")
aAdd (aHlpP, " ")
aAdd (aHlpE, " ")
aAdd (aHlpE, " ")
aAdd (aHlpE, " ")
aAdd (aHlpS, " ")
aAdd (aHlpS, " ")
aAdd (aHlpS, " ")
PutHelp ("PCNTA110TPC", aHlpP, aHlpE, aHlpS, .T.)     


aHlpP	:=	{}
aHlpE	:=	{}
aHlpS	:=	{}
 
aAdd (aHlpP, "A periodicidade Condição de Pagamento ")
aAdd (aHlpP, "não permitida para cronograma do tipo ")
aAdd (aHlpP, "Físico,somente para o tipo Financeiro.")
aAdd (aHlpE, "The periodicity of payment term is not")
aAdd (aHlpE, "allowed to schedule the physical type" )
aAdd (aHlpE, "only for the type Financial.         ")
aAdd (aHlpS, "La periodicidade de la condicion de")
aAdd (aHlpS, "pago no se le permite cronograma tipo  ")
aAdd (aHlpS, " físico, sólo para el tipo financiero. ")    
              
PutHelp ("PCNTA110TFS", aHlpP, aHlpE, aHlpS, .T.)
                                     

Return Nil		

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |cn110AtuSld ³ Autor ³ Aline Sebrian         ³ Data ³29/06/09  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Atualiza saldo da planilha e do contrato durante a gravação   ³±±
±±³          ³ do Cronograma  se possuir parcelas já medidas.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp01 - Codigo do contrato                                  ³±±
±±³          ³ cExp02 - Codigo da revisao                                   ³±±
±±³          ³ cExp03 - Codigo do cronograma                                ³±±
±±³          ³ cExp04 - Codigo da filial                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA110                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function cn110AtuSld(cContra,cRevisa,cCron,cFilCod )
Local cQuery    := ""
Local cAliasCNF := "" 
Local cAliasCNA := "" 
Local nX        := 0    
Local nVlReal   := 0  
Local aCron     := {}
     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Query para obter o valor das parcelas ja medidas da Planilha  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAliasCNF := GetNextAlias()
				
cQuery := "SELECT CNF_NUMERO, SUM(CNF_VLREAL) AS VLREAL "
cQuery += "  FROM " + RetSqlName( "CNF" )
cQuery += " WHERE CNF_FILIAL = '" + xFilial( "CNF" ) + "'"
cQuery += "   AND CNF_CONTRA = '" + cContra + "'"
cQuery += "   AND CNF_REVISA = '" + cRevisa + "'"
cQuery += "   AND D_E_L_E_T_ = ' ' "	
cQuery += " GROUP BY  CNF_NUMERO"	

cQuery := ChangeQuery( cQuery )	
dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasCNF, .F., .T. )		
TCSetField( cAliasCNF, "VLREAL", "N", TamSX3("CNF_VLREAL")[1], TamSX3("CNF_VLREAL")[2] )

While !(cAliasCNF)->(Eof())			
	aAdd(aCron,{( cAliasCNF )->CNF_NUMERO, ( cAliasCNF )->VLREAL}) 
	nVlReal += ( cAliasCNF )->VLREAL
	(cAliasCNF)->(dbSkip())
EndDo
	
If nVlReal > 0				
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza o saldo da planilha                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
	dbSelectArea("CNA")      
	For nX := 1 to Len(aCron)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seleciona a planilha 
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
		cAliasCNA := GetNextAlias()
		cQuery := "SELECT CNA.R_E_C_N_O_ as RECNO "
		cQuery += "  FROM "+RetSQLName("CNA")+" CNA "
		cQuery += " WHERE CNA.CNA_FILIAL = '" + xFilial("CNA")+ "'"
		cQuery += "   AND CNA.CNA_CONTRA = '" + cContra+ "'"
		cQuery += "   AND CNA.CNA_REVISA = '" + cRevisa+ "'"
		cQuery += "   AND CNA.CNA_CRONOG = '" + aCron[nX,1]+ "'"
		cQuery += "   AND CNA.D_E_L_E_T_ = ' '"
						
 		cQuery := ChangeQuery( cQuery )	
		dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasCNA, .F., .T. )	
	
   		While !(cAliasCNA)->(Eof())
			CNA->(dbGoTo((cAliasCNA)->RECNO))		   
 			RecLock("CNA",.F.)
			CNA->CNA_SALDO := CNA->CNA_VLTOT - aCron[nX,2]
			MsUnlock()
			(cAliasCNA)->(dbSkip())
		EndDo
		
		( cAliasCNA )->( dbCloseArea() )
	Next
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza o saldo do contrato                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("CN9")
	dbSetorder(1)
	If dbSeek(xFilial("CN9")+cContra+cRevisa)
		RecLock("CN9",.F.)
		CN9->CN9_SALDO := CN9->CN9_VLATU - nVlReal
		MsUnLock()			
	EndIf        
EndIf
		
( cAliasCNF )->( dbCloseArea() )

Return  
   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |cn110VldPar ³ Autor ³ Aline Sebrian         ³ Data ³17/08/09  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Valida as Parcelas do Cronograma                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp01 - Codigo do contrato                                  ³±±
±±³          ³ cExp02 - Codigo da revisao                                   ³±±
±±³          ³ cExp03 - Condição de Pagamento                               ³±±
±±³          ³ cExp04 - Competencia Inicial das parcelas                    ³±±
±±³          ³ dExp01 - Previsão Inicial das parcelas                       ³±±
±±³          ³ nExp01 - Quantidade de Parcelas                              ³±±
±±³          ³ cExp05 - Condição de Pagamento das parcelas do cronograma    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTA110                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function cn110VldPar(cContra,cRevisa,cCond,cCompete,dPrevista,nParcelas,cCondPg,lFisico)

Local aAreaAnt    := GetArea()

Local dComp       := CTOD(Str(Day(dPrevista))+"/"+cCompete)
Local dFimCrono   := dPrevista          

Local nX          := 0
Local nDiaIni     := Day(dPrevista) 
Local nTamParc    := TamSx3("CNF_PARCEL")[1]    

Local lVldVige    := GetNewPar("MV_CNFVIGE","N") == "N"
Local lVazio      := .T.
Local lRet        := .T.        

Default lFisico   := .F.

If !lCondicao
	lVazio := Empty(cCompete) .OR. Empty(dPrevista) .OR. Empty(nParcelas)
Else 
	lVazio := ((Empty(cCompete) .OR. Empty(dPrevista) .OR. Empty(nParcelas)).And. !oTpPeriod:nat == 4);
			  .Or. (Empty(cCondPg) .And. oTpPeriod:nat == 4 ) 
EndIf

If Empty(cCond)//Valida contrato sem condicao
	Help(" ",1,"CNTA110CON") //"O contrato não possui condição de pagamento configurada"
	lRet := .F.
Elseif lVazio
	Help(" ",1,"CNTA110CAM") //"Preencha todos os campos"
	lRet := .F.
Elseif dprevista < dComp//Compara data da primeira medicao com a competencia
	Help(" ",1,"CNTA110PRE") //"A data de previsão deve ser maior que a competência de início"
	lRet := .F.
Elseif oTpPeriod:nat== 4 .And. SE4->E4_TIPO $ "9"
	Help(" ",1,"CNTA110TPC") //"Tipo da condição de pagamento inválido"
	lRet := .F.
ElseIf (oTpPeriod:nat == 4) .And. lFisico    
	Help(" ",1,"CNTA110TFS")  //"A periodicidade Condição de Pagamento não permitida para cronograma do tipo Físico, somente para o tipo Financeiro.
	lRet := .F.
EndIF

If nTamParc == 1 .And. nParcelas > 35
	Help(" ",1,"CNTA110NPA")
	lRet := .F.
EndIf

CN9->(dbSetOrder(1))
CN9->(dbSeek(xFilial("CN9")+cContra+cRevisa))

If lVldVige
	If dPrevista < CN9->CN9_DTINIC .Or. dPrevista > CN9->CN9_DTFIM
		Help(" ",1,"CNTA110DAT") //"Data da primeira medição inválida"
		lRet := .F.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula data final do cronograma             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
If Empty(cCondPg)
	For nx:=1 to nParcelas-1
		If nDiaPar == 30 .And. !lDias
			nAvanco := CalcAvanco(dFimCrono,.F.,.F.,nDiaIni)
		Else
			nAvanco := nDiaPar
		EndIf
		dFimCrono+= nAvanco
	Next             


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica data final do cronograma contra     ³
	//³data final do contrato                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lVldVige .and. dFimCrono > CN9->CN9_DTFIM
		Help(" ",1,"CNTA110ULT") //"A quantidade de parcelas é inválida pois ultrapassou a data final do contrato"
		lRet := .F.
	EndIf   
EndIf

RestArea(aAreaAnt)
Return lRet           


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |CN110CalcPar³ Autor ³ Aline Sebrian         ³ Data ³25.08.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Calcula o realinhamento para as parcelas parcialmente medidas ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   |CN110CalcPar()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp01 - Valor do Saldo ou Valor Realizado na parcela        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CN110CalcPar(nValor) 
Local nTotal    := 0  
Local nPerc     := 0

nPerc  := ((nValor*100)/CNF->CNF_VLPREV)/100 
nTotal := nValor+((M->CNF_VLPREV-CNF->CNF_VLPREV) * nPerc)

Return nTotal

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³CN110CtrDtF³ Autor ³ Aline Sebrian         ³ Data ³ 06/11/2009   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualiza a data final do contrato se for condição de pagamento  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp01 - Codigo do contrato        							   ³±± 
±±³ 	     ³ cExp02 - Codigo da Revisão   							       ³±±
±±³          ³ cExp03 - Condicao de pagamento das parcelas do Cronograma       ³±±  
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CN110CtrDtF(cContra,cRevisa,cCondPg)

Local nPosMed := aScan(oGetDados:aHeader,{|x| AllTrim(x[2])=="CNF_PRUMED"})

If !Empty(cCondPg)
	dbSelectArea("CN9")
	dbSetorder(1)
	If dbSeek(xFilial("CN9")+cContra+cRevisa)  
		RecLock("CN9",.F.)
	  	CN9->CN9_DTFIM := oGetDados:aCols[len(oGetDados:aCols)][nPosMed]							
		MsUnLock()		
	EndIf     
EndIf                                     
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CN110VlVnc³ Autor ³ Aline Sebrian         ³ Data ³22/10/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida data de vencimento                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CN110VlVnc()
Local lRet       := .T.
Local lVldVige   := GetNewPar("MV_CNFVIGE","N") == "N"        

Local nPosDtVct  := aScan(oGetDados:aHeader,{ |x|  UPPER(AllTrim(x[2])) == "CNF_DTVENC"})
Local nTot       := len(oGetDados:aCols)
Local nAtual     := oGetDados:OBROWSE:NAT

Local dData  	 := &(Readvar())        
Local dInicio	 := CN9->CN9_DTINIC
Local dFim		 := CN9->CN9_DTFIM


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a previsao ultrapassa a proxima parcela se houver  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lVldVige
	If (dData < dInicio)
		Aviso(OemToAnsi(STR0033),OemToAnsi(STR0097),{"Ok"})
		lRet := .F.  
	EndIf

	If lRet .And. (dData > dFim)
		Aviso(OemToAnsi(STR0033),OemToAnsi(STR0098),{"Ok"})
		lRet := .F.  
	EndIf  
	
	If lRet .And. (nAtual < nTot)
		If (oGetDados:aCols[nAtual+1,nPosDtVct] <= dData)
			Aviso(OemToAnsi(STR0033),OemToAnsi(STR0099),{"Ok"})
			lRet := .F.  
		EndIf
	EndIf
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CN110PcoLan³ Autor ³Fernando Radu Muscalu  ³ Data ³21/10/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua o lancamento no PCO de acordo com os tipos de revisao³±±
±±³          ³1, 2 e 3													   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CN110PcoLan(cProcLan,cItemLan,cContrato,cRevisao,cPlanilha,cItem,cTipoRev,lExclui)

Local aAreaCNB 	:= CNB->(GetArea())

Local cChave	:= xFilial("CNB") +; 
					PadR(cContrato,TamSx3("CNS_CONTRA")[1]) +; 
					PadR(cRevisao,TamSx3("CNS_REVISA")[1]) +; 
					PadR(cPlanilha,TamSx3("CNS_PLANI")[1]) +; 
					PadR(cItem,TamSx3("CNS_ITEM")[1])
					
Local lRevisar 	:= .f.					
Default lExclui	:= .f.                  

/*  

Tipos de Revisao

	TIPO REV. 1 - ADITIVO                             	1
	TIPO REV. 2 - REAJUSTE                            	2
	TIPO REV. 3 - REALINHAMENTO                       	3
	TIPO REV. 4 - READEQUACAO                         	4
	TIPO REV. 5 - PARALISACAO                         	5
	TIPO REV. 6 - REINICIO                            	6
	TIPO REV. 7 - ALTERACAO DE CLAUSULAS              	7
	TIPO REV. 8 - CONTABIL                            	8

*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posicionar o Item da Planilha de contrato, chamar o detlan para um item novo (a ser criado) ³
//³ do ponto de lancamento do processo 000357													³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

lRevisar := Alltrim(cTipoRev) $ "1|2|3" .AND. IsInCallStack("CNTA150") 

If lRevisar .or. ( IsInCallStack("CN110MANUT") .OR. IsInCallStack("CNTA110") )

	CNB->(dBSetOrder(1)) //CNB_FILIAL+CNB_CONTRA+CNB_REVISA+CNB_NUMERO+CNB_ITEM
	CNB->(dbSeek(cChave))
	
	CNS->(PcoDetLan(cProcLan,cItemLan,"CNTA110",lExclui))
	
	RestArea(aAreaCNB)
	
Endif
Return()



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³CalcDiaCom³ Autor ³ Aline S Damasceno     ³ Data ³24/02/2012    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Define o dia para a competencia								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ nExp01 - Dias de avanco                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ dExp01 - Data da parcela atual                                 ³±± 
±±³ 	     ³ cExp02 - Competencia	atual									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CalcDiaCom(dPrevista,cCompete)
Local dDtAux

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o ultimo dia da data prevista for diferente da competenciaa, aponta para  ³
//³ o ultimo dia da competencia.                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If LastDay(dPrevista) <> LastDay(CtoD("01/"+cCompete,"ddmmyy")) 
    dDtAux := LastDay(CtoD("01/"+cCompete,"ddmmyy"))
Else
	dDtAux := CTOD(Str(Day(dPrevista))+"/"+cCompete)
EndIf   
		  	

Return dDtAux


