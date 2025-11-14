#include "protheus.ch"

Template Function CctNwBuCost(cBudget)
	Local aArea := GetArea()
	Local oTree := Nil

	Local nTasksRead := 0

	// 1. montar e recalcula a árvore do orçamento
	oTree := PmsCreateTree(cBudget, @nTasksRead)

	// 2. regravar os valores
	PmsSaveTree(oTree)
	
	RestArea(aArea)
Return

Static Function PmsCreateTree(cBudget, nTasksRead)
	Local oTree := Nil
	Local aArea := GetArea()
	Local aAreaAF5 := AF5->(GetArea())

	Default nTasksRead := 0
	
	cBudget := PadR(cBudget, Len(AF5->AF5_ORCAME))

	dbSelectArea("AF5")
	AF5->(dbSetOrder(2))
	// AF5_FILIAL + AF5_ORCAME + AF5_EDTPAI + AF5_ORDEM

	If AF5->(dbSeek(xFilial("AF5") + cBudget))

		// cria EDT principal (nó raiz)
		oTree := CctTask():New()

		// atribui os valores a partir da base
		oTree:IsWbs := .T.
		oTree:Text := AF5->AF5_DESCRI
		oTree:Id := AF5->(Recno())
		oTree:ProjectCode := AF5->AF5_ORCAME
		oTree:TaskCode := AF5->AF5_EDT

		// incrementa a contagem de tarefa
		nTasksRead += 1
		nTasksRead += PmsAddWbs(oTree, cBudget, AF5->AF5_EDT)
	EndIf

	RestArea(aAreaAF5)
	RestArea(aArea)
Return oTree

/* ----------------------------------------------------------------------------

PMSAddTasks()

---------------------------------------------------------------------------- */
Static Function PMSAddTasks(oTask, cBudget, cWbs)
	Local oAuxTask := Nil
	Local aArea := GetArea()
	Local aAreaAF2 := AF2->(GetArea())

	Local nTasksRead := 0
	
	cBudget := PadR(cBudget, Len(AF2->AF2_ORCAME))
  
	dbSelectArea("AF2")

	// AF2_FILIAL + AF2_ORCAME + AF2_REVISA + AF2_EDTPAI + AF2_ORDEM
	AF2->(dbSetOrder(2))
	AF2->(MsSeek(xFilial("AF2") + cBudget + cWbs))

	While !AF2->(Eof()) .And. AF2->AF2_FILIAL == xFilial("AF2") .And. ;
	                          AF2->AF2_ORCAME == cBudget .And. ;
	                          AF2->AF2_EDTPAI == cWbs

		oAuxTask := CctTask():New()
		oTask:AppendChild(oAuxTask)
				
		// setar as propriedades aqui
		oAuxTask:ConsiderBdi := (CctExistField("AF2", "AF2_UTIBDI") .And. ;
		                         AF2->AF2_UTIBDI == "1" .Or. Empty(AF2->AF2_UTIBDI))

		oAuxTask:Id := AF2->(Recno())
		oAuxTask:IsWbs := .F.

		oAuxTask:Text := AF2->AF2_DESCRI
		oAuxTask:Quantity := AF2->AF2_QUANT
		
		// códigos para retrocompatibilidade
		oAuxTask:TaskCode := AF2->AF2_TAREFA
		oAuxTask:ProjectCode := AF2->AF2_ORCAME
	
		// custo
		oAuxTask:Cost := AF2->AF2_CUSTO
		
		oAuxTask:Duration := AF2->AF2_HDURAC

		// taxa de moedas (CCT)
		If CctExistField("AF2", "AF2_TXMO2")
			oAuxTask:CurrencyRate2 := AF2->AF2_TXMO2
		EndIf

		If CctExistField("AF2", "AF2_TXMO3")
			oAuxTask:CurrencyRate3 := AF2->AF2_TXMO3
		EndIf
		
		If CctExistField("AF2", "AF2_TXMO4")
			oAuxTask:CurrencyRate4 := AF2->AF2_TXMO4
		EndIf
		
		If CctExistField("AF2", "AF2_TXMO5")
			oAuxTask:CurrencyRate5 := AF2->AF2_TXMO5
		EndIf

		// produção de equipes (CCT)
		If CctExistField("AF2", "AF2_PRODUC")
			oAuxTask:TeamProduction := AF2->AF2_PRODUC
		EndIf
		
		If CctExistField("AF2", "AF2_TPPRDE")
			oAuxTask:TeamProductionType := AF2->AF2_TPPRDE
		EndIf
		
		If CctExistField("AF2", "AF2_TIPO")
			oAuxTask:CompositionType := AF2->AF2_TIPO
		EndIf
		
		If CctExistField("AF2", "AF2_BDI")
			oAuxTask:MarkupPercent := AF2->AF2_BDI
		EndIf
		
		If CctExistField("AF2", "AF2_VALBDI")
			oAuxTask:MarkupValue := AF2->AF2_VALBDI
		EndIf

		// aplica o percentual de BDI (cálculo atual)
		If oAuxTask:ConsiderBdi
			If oAuxTask:MarkupPercent == 0.0
				If oAuxTask:ParentNode # Nil
					If oAuxTask:ParentNode:MarkupPercent == 0.0
						oAuxTask:MarkupPercent :=	PMSReadValue("AF1", 1, xFilial("AF1") + ;
						                          oAuxTask:ProjectCode + oAuxTask:Revision, ;
						                          "AF1_BDIPAD", 0.0)											
					Else
						oAuxTask:MarkupPercent := oAuxTask:ParentNode:MarkupPercent
					EndIf
				EndIf
			EndIf
		EndIf
	
		// calculo o custo e BDI
		PmsGetCostBdi(oAuxTask)
				
		// captura
		PmsCapture(oAuxTask)	

		// subida
		PmsBubble(oAuxTask)
    
		// incrementa o número de tarefas lidas
		nTasksRead += 1
		
	  AF2->(dbSkip())
	End

	RestArea(aAreaAF2)
	RestArea(aArea)	
Return nTasksRead

/* ----------------------------------------------------------------------------

PMSAddWbs()

---------------------------------------------------------------------------- */
Static Function PMSAddWbs(oWbs, cBudget, cWbs)
	Local aArea := GetArea()
	Local aAreaAF5 := AF5->(GetArea())

	Local oAuxTask := Nil
	
	Local nWbsRead := 0

	// capture
	PmsCapture(oWbs)

	nWbsRead += PMSAddTasks(oWbs, cBudget, cWbs)
	
	dbSelectArea("AF5")
	AF5->(dbSetOrder(2))
	AF5->(MsSeek(xFilial("AF5") + cBudget + cWbs))

	While !AF5->(Eof()) .And. AF5->AF5_FILIAL == xFilial("AF2") .And. ;
	                          AF5->AF5_ORCAME == cBudget .And. ;
	                          AF5->AF5_EDTPAI == cWbs

		oAuxTask := CctTask():New()

		// setar os atributos aqui
		oAuxTask:Text := AF5->AF5_DESCRI

		// markup
		oAuxTask:MarkupPercent := AF5->AF5_BDITAR
		oAuxTask:MarkupValue := AF5->AF5_VALBDI

		oAuxTask:Id := AF5->(Recno())
		oAuxTask:IsWbs := .T.
		oAuxTask:TaskCode := AF5->AF5_EDT
		oAuxTask:ProjectCode := AF5->AF5_ORCAME

		//oAuxTask:Cost := AF5->AF5_CUSTO
		
		oWbs:AppendChild(oAuxTask)

		nWbsRead += 1	  
		nWbsRead += PmsAddWbs(oAuxTask, cBudget, AF5->AF5_EDT)

	  AF5->(dbSkip())
	End

	// subida
	PmsBubble(oWbs)	
	
	RestArea(aAreaAF5)
	RestArea(aArea)
Return nWbsRead

/* ----------------------------------------------------------------------------

PmsCapture()

---------------------------------------------------------------------------- */
Static Function PmsCapture(Task)
	

Return 

/* ----------------------------------------------------------------------------

PmsBubble()

---------------------------------------------------------------------------- */
Static Function PmsBubble(Task)
	If Task:ParentNode # Nil
		Task:ParentNode:Cost += Task:Cost
		Task:ParentNode:Markup += Task:Markup
		Task:ParentNode:TotalCost += Task:TotalCost
	Endif
	
	PmsIncProc(.T., , "ORC")
Return

/* ----------------------------------------------------------------------------

PmsGetCostBdi()

---------------------------------------------------------------------------- */
Static Function PmsGetCostBdi(oTask, dDate)
	Local aArea    := GetArea()
	Local aAreaAF2 := AF2->(GetArea())
	Local aAreaAF3 := AF3->(GetArea())
	Local aAreaAF4 := AF4->(GetArea())

	Local i := 0
	
	// custo da tarefa	
	Local aCost := {0, 0, 0, 0, 0}	
	Local nTotalCost := 0
	Local aAuxCost := {}

	Local nTotalBdi := 0
	
	// informações de tarefa
	Local cBudget := oTask:ProjectCode
	Local cTask := oTask:TaskCode

	// informações para cálculo de custo
	Local nPrdEquip := oTask:TeamProduction
	Local cTpPrdE   := oTask:TeamProductionType
	Local cTpEqp    := oTask:CompositionType
	Local nBdiPer   := oTask:MarkupPercent / 100
	
	Local cGrpOrg := ""
	Local lUseEqp := .F.
		
	Local cPrd := ""
	Local cRes := ""
	Local nCst := 0
	Local nQty := 0  

	// informações para truncamento
	Local cTrunca := PMSReadValue("AF1", 1, xFilial("AF1") + cBudget, ;
	                              "AF1_TRUNCA", "2")

	Local nTamDecB := TamSX3("AF2_VALBDI")[2]
	Local nTamDecC := TamSX3("AF2_TOTAL")[2]
	Local nTamDecT := TamSX3("AF2_CUSTO")[2]

	// campos do template CCT
	Local nTamDecU := TamSX3("AF2_UNIBDI")[2]	
	Local nTamDecUC := TamSX3("AF2_UNIT")[2]

	Local nQuantAF3 := 0
	Local nValorAF4 := 0

	//Local nCusto := 0
	//Local nEncargo := 0
	
	//Local lPms100A2 := ExistTemplate("PMS100A2")

	// data de referência para cálculos de custo	
	Default dDate := Ctod("31/12/2020")
	
	// desconsiderar o markup se a tarefa
	// for configurada para tanto
	If !oTask:ConsiderBdi
		nBdiPer := 0.0
	EndIf
	
	dbSelectArea("AF3")
	dbSetOrder(1)
	MsSeek(xFilial("AF3") + cBudget + cTask)
	
	While !AF3->(Eof()) .And. AF3->AF3_FILIAL == xFilial("AF3") .And. ;
	                          AF3->AF3_ORCAME == cBudget .And. ;
	                          AF3->AF3_TAREFA == cTask
	                          
		aAuxCost := {0, 0, 0, 0, 0}	                          

		cPrd := AF3->AF3_PRODUT
		cRes := AF3->AF3_RECURS
		nCst := AF3->AF3_CUSTD
		nQty := AF3->AF3_QUANT

		// o código abaixo é específico para o CCT
    
		// verifica qual é o grupo de órgão
		cGrpOrg := CCTGrpOrg(cRes, cPrd)

		// verifica se calcula equipe
		lUseEqp := cGrpOrg $ PmsTPPrdE(cTpPrdE) .And. cTpEqp # "1"

		If Empty(cPrd)

			// recurso
			nQuantAF3 := PmsAF3Quant(cBudget, cTask, cPrd, oTask:Quantity, ;
			                         nQty, oTask:Duration, , cRes)
		Else			

			// produto		
			nQuantAF3 := PmsAF3Quant(cBudget, cTask, cPrd, oTask:Quantity, ;
			                         nQty, oTask:Duration)
		EndIf

		For i := 1 To Len(oTask:CurrencyRates)
			If oTask:GetCurrencyRate(i) == 0.0
				aAuxCost[i] += xMoeda(PmsTrunca(cTrunca,AF3->AF3_CUSTD * nQuantAF3,nTamDecT, oTask:Quantity),;
				AF3->AF3_MOEDA,i,If(!Empty(AF1->AF1_DTCONV),AF1->AF1_DTCONV,Nil), 4)
			Else
				aAuxCost[i] += xMoeda(PmsTrunca(cTrunca,AF3->AF3_CUSTD * nQuantAF3,nTamDecT, oTask:Quantity),;
				AF3->AF3_MOEDA,i,If(!Empty(AF1->AF1_DTCONV),AF1->AF1_DTCONV,Nil), , ;
				oTask:GetCurrencyRate(AF3->AF3_MOEDA), oTask:GetCurrencyRate(i))
			EndIf
		Next
		
		// totaliza os custos de recursos e produtos
		For i := 1 To Len(aAuxCost)
			aCost[i] += aAuxCost[i]		
		Next
				
		// totaliza custo e bdi
		nTotalCost += CCTCalcCst(nCst, nBDIPer, nQty, nPrdEquip, lUseEqp)		
		nTotalBDI  += CCTCalcBDI(nCst, nBDIPer, nQty, nPrdEquip, lUseEqp)	

 		AF3->(dbSkip())
 	End

 	dbSelectArea("AF4")
 	dbSetOrder(1)
 	MsSeek(xFilial("AF4") + cBudget + cTask)
 	
 	While !AF4->(Eof()) .And. AF4->AF4_FILIAL == xFilial("AF4") .And. ;
	                          AF4->AF4_ORCAME == cBudget .And. ;
	                          AF4->AF4_TAREFA == cTask
		
		aAuxCost := {0, 0, 0, 0, 0}

		// calcula custo de despesas
		nValorAF4 := PmsAF4Valor(oTask:Quantity, AF4->AF4_VALOR)
					
		For i := 1 To Len(oTask:CurrencyRates)
			If oTask:GetCurrencyRate(i) == 0
				aAuxCost[i] += xMoeda(PmsTrunca(cTrunca, nValorAF4, nTamDecT, oTask:Quantity), ;
				AF4->AF4_MOEDA, i, If(!Empty(AF1->AF1_DTCONV), AF1->AF1_DTCONV, Nil), 4)
			Else
				aAuxCost[i] += xMoeda(PmsTrunca(cTrunca, nValorAF4, nTamDecT, oTask:Quantity), ;
				AF4->AF4_MOEDA ,i, If(!Empty(AF1->AF1_DTCONV), AF1->AF1_DTCONV, Nil), , ;
				oTask:GetCurrencyRate(AF4->AF4_MOEDA), oTask:GetCurrencyRate(i))
			EndIf
		Next
							
		// totaliza os custos de despesas
		For i := 1 To Len(aAuxCost)
			aCost[i] += aAuxCost[i]		
		Next

		// totaliza custo e bdi
		nTotalCost += Round(AF4->AF4_VALOR * (1 + nBDIPer), 2)	
		nTotalBDI += Round(AF4->AF4_VALOR * nBDIPer, 2)
		
 		AF4->(dbSkip())	 	
 	End

	nTotalCost *= oTask:Quantity
	nTotalBDI *= oTask:Quantity
			
	// custo e custo unitário
	oTask:Cost := aCost[1]
	oTask:UnitCost := PmsTrunca(cTrunca, oTask:Cost / oTask:Quantity, nTamDecUC)

	// BDI e BDI unitário			
	oTask:Markup := PmsTrunca(cTrunca, nTotalBdi, nTamDecB)
	oTask:UnitBdi := PmsTrunca(cTrunca, nTotalCost / oTask:Quantity, nTamDecU)

	// custo + BDI
	oTask:TotalCost := PmsTrunca(cTrunca, nTotalCost, nTamDecC)
	
	RestArea(aAreaAF4) 
	RestArea(aAreaAF3)
	RestArea(aAreaAF2)
	RestArea(aArea)
Return Nil

/* ----------------------------------------------------------------------------

PmsSaveTree()

---------------------------------------------------------------------------- */
Static Function PmsSaveTree(Node)
	Local AuxNode := Node
	
	Local aArea := GetArea()
	Local aAreaAF5 := AF5->(GetArea())
	Local aAreaAF2 := AF2->(GetArea())

	While AuxNode # Nil
		
		If AuxNode:IsWbs
			AF5->(dbGoto(AuxNode:Id))
			
			AF5->(Reclock("AF5", .F.))
      
			AF5->AF5_CUSTO := AuxNode:Cost
			AF5->AF5_TOTAL := AuxNode:TotalCost
		
			AF5->(MsUnlock())

			PmsSaveTree(AuxNode:Children)
		Else
			AF2->(dbGoto(AuxNode:Id))
			
			AF2->(Reclock("AF2", .F.))
      
			AF2->AF2_CUSTO  := AuxNode:Cost
			AF2->AF2_UNIT   := AuxNode:UnitCost
			
			AF2->AF2_VALBDI := AuxNode:Markup
			AF2->AF2_UNIBDI := AuxNode:UnitBdi
			
			AF2->AF2_TOTAL  := AuxNode:TotalCost
			
			AF2->(MsUnlock())
		EndIf
		
		AuxNode := AuxNode:NextSibling
	End

	RestArea(aAreaAF2)
	RestArea(aAreaAF5)	
	RestArea(aArea)
Return Nil