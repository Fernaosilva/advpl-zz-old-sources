#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWADAPTEREAI.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} CTBA012
Funcao que prepara as as informacao para o envio da mensagem PeriodGlBalance

@param		dDataIni, Data Inicial para o saldo contabil
@param		dDataFim, Data Final para o saldo contabil

@author	Alvaro Camillo Neto
@since		14/11/2013
@version	MP11.90		
/*/
//-------------------------------------------------------------------
Function CTBA012A(dDataIni,dDataFim)
Local aArea 	:= GetArea()
Local cFilx 	:= cFilAnt
Local aSM0		:= FWLoadSM0()
Local nX		:= 0
Local cFilCTG	:= xFilial("CTG")
Local cFilAux	:= ""
Local lRet		:= .T.

// Tratamento Gestao Corporativa
// Serão exportadas todas as filiais do calendario
For nX := 1 to Len(aSM0)
	cFilAnt := aSM0[nX][2]
	If Alltrim(aSM0[nX][1]) == Alltrim(cEmpAnt) 
		If cFilCTG == xFilial("CTG") 
			If cFilAux != xFilial("CT2")
				cFilAux := xFilial("CT2")
				lRet := CT012EAI(dDataIni,dDataFim)				
				If !lRet
					Exit
				EndIf	
			EndIf 
		EndIf 
	EndIf
Next nX		

cFilAnt := cFilx 
RestArea(aArea)
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CT012EAI
Funcao que prepara as as informacao para o envio da mensagem PeriodGlBalance

@param		dDataIni, Data Inicial para o saldo contabil
@param		dDataFim, Data Final para o saldo contabil

@author	Alvaro Camillo Neto
@since		14/11/2013
@version	MP11.90


/*/
//-------------------------------------------------------------------
Static Function CT012EAI(dDataIni,dDataFim)

Local cArqTmp		:= ""
Local cContaDe 	:= ""
Local cContaAte	:= Replicate("Z",TamSX3("CT1_CONTA")[1])
Local cCCDe		:= ""
Local cCCAte		:= Replicate("Z",TamSX3("CTT_CUSTO")[1])
Local cMoeda		:= "01"
Local cSaldo		:= '1'
Local lImpMov		:= .F.
Local lVlrZerado	:= .F.
Local lImpSint	:= .F.
Local nCount		:= 0
Local cXml			:= ""
Local nMax			:= 10
Local cDataFim   := Substr(DtoS(dDataFim),1,4) + '-' + Substr(DtoS(dDataFim),5,2) + '-' +  Substr(DtoS(dDataFim),7,2)
Local aSetOfBook := CTBSetOf("")
Local nDivide		:= 1
Local aDados		:= {}
Local nY			:= 0
Local lRet			:= .T.
Local aInteg        := {}

DBSelectArea("CT1")
CT1->(dbSetOrder(1))

If ExistBlock ("CT012INTEG")
	//O retorno do array deve conter todas as posicoes preenchidas, mesmo que nao alteradas.
	aInteg := ExecBlock("CT012Integ",.F.,.F.,{dDataIni,dDataFim,cContaDe,cContaAte,cCCDe,cCCAte,cMoeda,cSaldo})

	If ValType(aInteg) == "A" .and. Len(aInteg) == 8
		dDataIni	:= aInteg[1]
		dDataFim	:= aInteg[2]
		cContaDe	:= aInteg[3]
		cContaAte	:= aInteg[4]
		cCCDe		:= aInteg[5]
		cCCAte		:= aInteg[6]
		cMoeda		:= aInteg[7]
		cSaldo		:= aInteg[8]
	EndIf
EndIf


CTGerPlan( , , , .F. ,@cArqTmp,;
			  dDataIni,dDataFim,"CT3","",cContaDe,cContaAte,cCCDe,cCCAte,,,,,cMoeda,;
			   cSaldo,aSetOfBook,,,,, !lImpMov,.T.,,"CT1",;
				.F.,,nDivide,lVlrZerado,,,,,,,,,,,,,lImpMov,lImpSint,,,,,,;
				,,,,,,,,,,,.F.,,,,,,,,)

cArqTmp->(dbGoTop())

While cArqTmp->( !Eof() )
	
	IF cArqTmp->SALDODEB == 0 .And. cArqTmp->SALDOCRD == 0
		cArqTmp->(dbSkip())
		Loop
	Endif
	
	If CT1->(MsSeek(xFilial("CT1") + cArqTmp->CONTA )) .And. Alltrim(CT1->CT1_INTP) != '1'
		cArqTmp->(dbSkip())
		Loop
	EndIf
		
	aAdd(aDados,{cArqTmp->CONTA,cArqTmp->CUSTO,cArqTmp->SALDOANT,cArqTmp->SALDOCRD,cArqTmp->SALDODEB,cArqTmp->SALDOATU})

	cArqTmp->(dbSkip())
EndDo

For nY := 1 to Len(aDados)
	
	If nCount == 0
		cXml	:= ''
		
		cXml := ' <BusinessEvent>'
		cXml +=     ' <Entity>PeriodGlBalance</Entity>'
		cXml +=     ' <Event>upsert</Event>'
		cXml += ' </BusinessEvent>'
				
		cXml	+= '<BusinessContent>'
		cXml	+= '  <PeriodGlBalance>'
		cXml	+= '    <SelectionInformation>'
		cXml	+= '      <ListOfRuleInformation>'
		cXml	+= '        <RuleInformation>'
		cXml	+= '          <RuleType></RuleType>'
		cXml	+= '          <InitialValue></InitialValue>'
		cXml	+= '          <FinalValue></FinalValue>'
		cXml	+= '        </RuleInformation>'
		cXml	+= '      </ListOfRuleInformation>'
		cXml	+= '    </SelectionInformation>'
		cXml	+= '    <ParametersInformation>'
		cXml	+= '      <PeriodInformation>'
		cXml	+= '        <GLPeriodDate>'+cDataFim+'</GLPeriodDate>'
		cXml	+= '      </PeriodInformation>'
		cXml	+= '      <FirstPart></FirstPart>'
		cXml	+= '    </ParametersInformation>'
		cXml	+= '    <ListOfPeriodGLBalanceInformation>'
   	EndIf 
   	
	cXml	+= '		<PeriodGLBalanceInformation>'
	cXml	+= '        <CompanyId>'+cEmpAnt+'</CompanyId>'
	cXml	+= '        <BranchId>'+cFilAnt+'</BranchId>'
	cXml	+= '        <CompanyInternalId>'+cEmpAnt+'|'+cFilAnt+'</CompanyInternalId>'
	cXml	+= '        <CostCenterInformation>'
	cXml	+= '          <CostCenterCode>' + _NoTags( AllTrim( aDados[nY][2] ) ) + '</CostCenterCode>'
	cXml	+= '        </CostCenterInformation>'
 	cXml	+= '       <AccountInformation>'
  	cXml	+= '        <AccountCode>' + _NoTags( AllTrim( aDados[nY][1] ) ) + '</AccountCode>'
 	cXml	+= '       </AccountInformation>'
  	cXml	+= '      <InitialBalance>'+cValtoChar(ABS(aDados[nY][3]))+'</InitialBalance>'
  	cXml	+= '      <CreditValue>'+cValtoChar(ABS(aDados[nY][4]))+'</CreditValue>'
  	cXml	+= '      <DebitValue>'+cValtoChar(ABS(aDados[nY][5]))+'</DebitValue>'
  	cXml	+= '      <FinalBalance>'+cValtoChar(ABS(aDados[nY][6]))+'</FinalBalance>'
  	cXml	+= '    </PeriodGLBalanceInformation>'
      
	nCount++
	
	If nCount >= nMax .Or. ( (nY) >= Len(aDados) )
		cXml	+= '   </ListOfPeriodGLBalanceInformation> '
		cXml	+= '  </PeriodGlBalance> '
		cXml	+= ' </BusinessContent>	'
		nCount := 0
		
		FwIntegDef( 'CTBA012A', , , cXml, 'CTBA012A' )
	EndIf
	
Next nY

dbSelectArea("cArqTmp")
Set Filter To
dbCloseArea()
Ferase(cArqTmp+GetDBExtension())
FErase("cArqInd"+OrdBagExt())

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} IntegDef
Funcao para a interacao com EAI recebimento da mensagem de financiamento da integracao 
Protheus X PIMS

@author	Alvaro Camillo Neto
@since		14/11/2013
@version	MP11.90


/*/
//-------------------------------------------------------------------
STATIC FUNCTION IntegDef( cXml, nType, cTypeMsg )  

Local aRet := {}

aRet:= CTBI012A( cXml, nType, cTypeMsg )

Return aRet


//-------------------------------------------------------------------
/*/{Protheus.doc} IntegDef
Retorna xml a ser enviado Protheus X PIMS

@author	    Totvs
@since		06/03/2018

/*/
//-------------------------------------------------------------------

Function CT012Xml(dDataIni,dDataFim)

Local cArqTmp		:= ""
Local cContaDe 	:= ""
Local cContaAte	:= Replicate("Z",TamSX3("CT1_CONTA")[1])
Local cCCDe		:= ""
Local cCCAte		:= Replicate("Z",TamSX3("CTT_CUSTO")[1])
Local cMoeda		:= "01"
Local cSaldo		:= '1'
Local lImpMov		:= .F.
Local lVlrZerado	:= .F.
Local lImpSint	:= .F.
Local nCount		:= 0
Local cXml			:= ""
Local nMax			:= 10
Local cDataFim   := Substr(DtoS(dDataFim),1,4) + '-' + Substr(DtoS(dDataFim),5,2) + '-' +  Substr(DtoS(dDataFim),7,2)
Local aSetOfBook := CTBSetOf("")
Local nDivide		:= 1
Local aDados		:= {}
Local nY			:= 0
Local lRet			:= .T.
Local aInteg        := {}

DBSelectArea("CT1")
CT1->(dbSetOrder(1))

If ExistBlock ("CT012INTEG")
	//O retorno do array deve conter todas as posicoes preenchidas, mesmo que nao alteradas.
	aInteg := ExecBlock("CT012Integ",.F.,.F.,{dDataIni,dDataFim,cContaDe,cContaAte,cCCDe,cCCAte,cMoeda,cSaldo})

	If ValType(aInteg) == "A" .and. Len(aInteg) == 8
		dDataIni	:= aInteg[1]
		dDataFim	:= aInteg[2]
		cContaDe	:= aInteg[3]
		cContaAte	:= aInteg[4]
		cCCDe		:= aInteg[5]
		cCCAte		:= aInteg[6]
		cMoeda		:= aInteg[7]
		cSaldo		:= aInteg[8]
	EndIf
EndIf


CTGerPlan( , , , .F. ,@cArqTmp,;
			  dDataIni,dDataFim,"CT3","",cContaDe,cContaAte,cCCDe,cCCAte,,,,,cMoeda,;
			   cSaldo,aSetOfBook,,,,, !lImpMov,.T.,,"CT1",;
				.F.,,nDivide,lVlrZerado,,,,,,,,,,,,,lImpMov,lImpSint,,,,,,;
				,,,,,,,,,,,.F.,,,,,,,,)

cArqTmp->(dbGoTop())

While cArqTmp->( !Eof() )
	
	IF cArqTmp->SALDODEB == 0 .And. cArqTmp->SALDOCRD == 0
		cArqTmp->(dbSkip())
		Loop
	Endif
	
	If CT1->(MsSeek(xFilial("CT1") + cArqTmp->CONTA )) .And. Alltrim(CT1->CT1_INTP) != '1'
		cArqTmp->(dbSkip())
		Loop
	EndIf
		
	aAdd(aDados,{cArqTmp->CONTA,cArqTmp->CUSTO,cArqTmp->SALDOANT,cArqTmp->SALDOCRD,cArqTmp->SALDODEB,cArqTmp->SALDOATU})

	cArqTmp->(dbSkip())
EndDo

For nY := 1 to Len(aDados)
	
	If nCount == 0
		cXml	:= ''
		
		cXml := ' <BusinessEvent>'
		cXml +=     ' <Entity>PeriodGlBalance</Entity>'
		cXml +=     ' <Event>upsert</Event>'
		cXml += ' </BusinessEvent>'
				
		cXml	+= '<BusinessContent>'
		cXml	+= '  <PeriodGlBalance>'
		cXml	+= '    <SelectionInformation>'
		cXml	+= '      <ListOfRuleInformation>'
		cXml	+= '        <RuleInformation>'
		cXml	+= '          <RuleType></RuleType>'
		cXml	+= '          <InitialValue></InitialValue>'
		cXml	+= '          <FinalValue></FinalValue>'
		cXml	+= '        </RuleInformation>'
		cXml	+= '      </ListOfRuleInformation>'
		cXml	+= '    </SelectionInformation>'
		cXml	+= '    <ParametersInformation>'
		cXml	+= '      <PeriodInformation>'
		cXml	+= '        <GLPeriodDate>'+cDataFim+'</GLPeriodDate>'
		cXml	+= '      </PeriodInformation>'
		cXml	+= '      <FirstPart></FirstPart>'
		cXml	+= '    </ParametersInformation>'
		cXml	+= '    <ListOfPeriodGLBalanceInformation>'
   	EndIf 
   	
	cXml	+= '		<PeriodGLBalanceInformation>'
	cXml	+= '        <CompanyId>'+cEmpAnt+'</CompanyId>'
	cXml	+= '        <BranchId>'+cFilAnt+'</BranchId>'
	cXml	+= '        <CompanyInternalId>'+cEmpAnt+'|'+cFilAnt+'</CompanyInternalId>'
	cXml	+= '        <CostCenterInformation>'
	cXml	+= '          <CostCenterCode>' + _NoTags( AllTrim( aDados[nY][2] ) ) + '</CostCenterCode>'
	cXml	+= '        </CostCenterInformation>'
 	cXml	+= '       <AccountInformation>'
  	cXml	+= '        <AccountCode>' + _NoTags( AllTrim( aDados[nY][1] ) ) + '</AccountCode>'
 	cXml	+= '       </AccountInformation>'
  	cXml	+= '      <InitialBalance>'+cValtoChar(ABS(aDados[nY][3]))+'</InitialBalance>'
  	cXml	+= '      <CreditValue>'+cValtoChar(ABS(aDados[nY][4]))+'</CreditValue>'
  	cXml	+= '      <DebitValue>'+cValtoChar(ABS(aDados[nY][5]))+'</DebitValue>'
  	cXml	+= '      <FinalBalance>'+cValtoChar(ABS(aDados[nY][6]))+'</FinalBalance>'
  	cXml	+= '    </PeriodGLBalanceInformation>'
      
	nCount++
	
	If nCount >= nMax .Or. ( (nY) >= Len(aDados) )
		cXml	+= '   </ListOfPeriodGLBalanceInformation> '
		cXml	+= '  </PeriodGlBalance> '
		cXml	+= ' </BusinessContent>	'
		nCount := 0
	EndIf
	
Next nY

dbSelectArea("cArqTmp")
Set Filter To
dbCloseArea()
Ferase(cArqTmp+GetDBExtension())
FErase("cArqInd"+OrdBagExt())

Return cXml