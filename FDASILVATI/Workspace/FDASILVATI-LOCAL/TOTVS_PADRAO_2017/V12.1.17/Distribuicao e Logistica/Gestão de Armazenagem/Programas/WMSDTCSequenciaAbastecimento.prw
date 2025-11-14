#Include "Totvs.ch"
#Include "WMSDTCSequenciaAbastecimento.ch"
//---------------------------------------------
/*/{Protheus.doc} WMSCLS0043
Função para permitir que a classe seja visualizada
no inspetor de objetos 
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//---------------------------------------------
Function WMSCLS0043()
Return Nil
//--------------------------------------
/*/{Protheus.doc} WMSDTCSequenciaAbastecimento
Classe sequencia de abastecimento
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//--------------------------------------
CLASS WMSDTCSequenciaAbastecimento FROM LongClassName
	// Data
	DATA oNorma
	DATA cArmazem
	DATA cProduto
	DATA cServAbast
	DATA cOrdem
	DATA cEstFis
	DATA cDescSeq
	DATA cTipoRepos
	DATA nPercRepos
	DATA nPercApMax
	DATA cTipoSepar
	DATA nQtdMinSep
	DATA nQtdMinEnd
	DATA nNumUnitiz
	DATA cTipoSeq
	DATA cPriEnder
	DATA cTipoEnd
	DATA cUMMovto 
	DATA cServico 
	DATA lHasMinSep
	DATA lHasMinEnd
	DATA aSeqAbast AS Array
	DATA nRecno
	DATA cErro
	// Controle dados anteriores
	DATA cArmazAnt  // Performance 
	DATA cProdutAnt // Performance  
	DATA cOrdemAnt  // Performance     
	DATA cEstFisAnt // Performance
	// Method
	METHOD New() CONSTRUCTOR
	METHOD LoadData(nIndex)
	METHOD SetArmazem(cArmazem)
	METHOD SetProduto(cProduto)
	METHOD SetSerAbas(cServAbast)
	METHOD SetOrdem(cOrdem)
	METHOD SetEstFis(cEstFis)
	METHOD SetCodNor(cCodNorma)
	METHOD SetDescSeq(cDescSeq)
	METHOD SetTipoRep(cTipoRepos)
	METHOD SetPercRep(nPercRepos)
	METHOD SetPerApMx(nPercApMax)
	METHOD SetTipoSep(cTipoSepar)
	METHOD SetQtMinSp(nQtdMinSep)
	METHOD SetQtMinEn(nQtdMinEnd)
	METHOD SetNumUnit(nNumUnitiz)
	METHOD SetTipoSeq(cTipoSeq)
	METHOD SetTipoEnd(cTipoEnd)
	METHOD SetServico(cServico)
	METHOD SetUMMovto(cUMMovto)
	METHOD GetArmazem()
	METHOD GetProduto()
	METHOD GetSerAbas()
	METHOD GetOrdem()
	METHOD GetEstFis()
	METHOD GetCodNor()
	METHOD GetNorma()
	METHOD GetDescSeq()
	METHOD GetTipoRep()
	METHOD GetPercRep()
	METHOD GetPerApMx()
	METHOD GetTipoSep()
	METHOD GetQtMinSp()
	METHOD GetQtMinEn()
	METHOD GetNumUnit()
	METHOD GetTipoSeq()
	METHOD GetTipoEnd()
	METHOD GetDisSep()
	METHOD GetUMMovto()
	METHOD GetArrSeqA()
	METHOD SeqAbast()
	METHOD FindSeqAbt()
	METHOD PrdTemPulm()
	METHOD PrdTemPkg()
	METHOD ApMaxPic()
	METHOD HasMinSep()
	METHOD HasMinEnd()
	METHOD GetErro()
	METHOD Destroy()
ENDCLASS

//-----------------------------------------------------------------
METHOD New() CLASS WMSDTCSequenciaAbastecimento
	Self:oNorma     := WMSDTCNormaPaletizacao():New()
	Self:cArmazem   := PadR("", TamSx3("DC3_LOCAL")[1])
	Self:cProduto   := PadR("", TamSx3("DC3_CODPRO")[1])
	Self:cServAbast := PadR("", TamSx3("DC3_REABAS")[1])
	Self:cOrdem     := PadR("",TamSx3("DC3_ORDEM")[1])
	Self:cEstFis    := PadR("", TamSx3("DC3_TPESTR")[1])
	Self:cArmazAnt  := PadR("", TamSx3("DC3_LOCAL")[1])
	Self:cProdutAnt := PadR("", TamSx3("DC3_CODPRO")[1])
	Self:cOrdemAnt  := PadR("",TamSx3("DC3_ORDEM")[1])
	Self:cEstFisAnt := PadR("", TamSx3("DC3_TPESTR")[1])
	Self:cDescSeq   := PadR("", TamSx3("DC3_DESPIC")[1])
	Self:cTipoRepos := PadR("1", TamSx3("DC3_TIPREP")[1])
	Self:nPercRepos := 0
	Self:nPercApMax := 0
	Self:cTipoSepar := PadR("", TamSx3("DC3_TIPSEP")[1])
	Self:nQtdMinSep := 0
	Self:nQtdMinEnd := 0
	Self:nNumUnitiz := 0
	Self:cTipoSeq   := PadR("", TamSx3("DC3_EMBDES")[1])
	Self:cPriEnder  := "1"
	Self:cTipoEnd   := "1"
	Self:cUMMovto   := "1"
	Self:lHasMinSep := .F.
	Self:lHasMinEnd := .F.
	Self:aSeqAbast  := {}
	Self:nRecno     := 0
	Self:cErro      := ""
Return

METHOD Destroy() CLASS WMSDTCSequenciaAbastecimento
	FreeObj(Self)
Return Nil

METHOD LoadData(nIndex) CLASS WMSDTCSequenciaAbastecimento
Local aAreaAnt   := GetArea()
Local lRet       := .T.
Local cQuery     := ""
Local cAliasDC3  := ""
Local aDC3_PERREP:= TamSx3("DC3_PERREP")
Local aDC3_PERAPM:= TamSx3("DC3_PERAPM")
Local aDC3_QTDUNI:= TamSx3("DC3_QTDUNI")
Local aDC3_NUNITI:= TamSx3("DC3_NUNITI")
Local aAreaDC3   := (GetArea())
Local nApMinimo  := 1 / (10 ** TamSX3('DC3_QTDUNI')[2])
Local nEnMinimo  := 1 / (10 ** TamSX3('DC3_ENDMIN')[2])
Local lCarrega   := .T. 
Default nIndex := 1
	Do Case
		Case nIndex == 1 // DC3_FILIAL+DC3_CODPRO+DC3_LOCAL+DC3_ORDEM
			If (Empty(Self:cProduto) .OR. Empty(Self:cArmazem))
				lRet := .F.
			Else
				If Self:cProduto == Self:cProdutAnt .And. Self:cArmazem == Self:cArmazAnt .And. Self:cOrdem == Self:cOrdemAnt
					lCarrega = .F.
				EndIf
			EndIf
		Case nIndex == 2 // DC3_FILIAL+DC3_CODPRO+DC3_LOCAL+DC3_TPESTR
			If (Empty(Self:cProduto) .OR. Empty(Self:cArmazem) .OR. Empty(Self:cEstFis))
				lRet := .F.			
			Else
				If Self:cProduto == Self:cProdutAnt .And. Self:cArmazem == Self:cArmazAnt .And. Self:cEstFis == Self:cEstFisAnt
					lCarrega = .F.
				EndIf
			EndIf
		OtherWise
			lRet := .F.
	EndCase
	If !lRet
		Self:cErro := STR0001 // Dados para busca não foram informados!
	Else
		If lCarrega
			cQuery := "SELECT DC3.DC3_CODPRO,"
			cQuery +=       " DC3.DC3_LOCAL,"
			cQuery +=       " DC3.DC3_ORDEM,"
			cQuery +=       " DC3.DC3_REABAS,"
			cQuery +=       " DC3.DC3_CODNOR,"
			cQuery +=       " DC3.DC3_TPESTR,"
			cQuery +=       " DC3.DC3_DESPIC,"
			cQuery +=       " DC3.DC3_TIPREP,"
			cQuery +=       " DC3.DC3_PERAPM,"
			cQuery +=       " DC3.DC3_PERREP,"
			cQuery +=       " DC3.DC3_TIPSEP,"
			cQuery +=       " DC3.DC3_QTDUNI,"
			cQuery +=       " DC3.DC3_ENDMIN,"
			cQuery +=       " DC3.DC3_NUNITI,"
			cQuery +=       " DC3.DC3_EMBDES,"
			cQuery +=       " DC3.DC3_PRIEND,"
			cQuery +=       " DC3.DC3_TIPEND,"
			cQuery +=       " DC3.DC3_UMMOV,"
			cQuery +=       " DC3.R_E_C_N_O_ RECNODC3"
			cQuery +=  " FROM "+RetSqlName("DC3")+" DC3"
			cQuery += " WHERE DC3.DC3_FILIAL = '"+xFilial("DC3")+"'"
			Do Case			
				Case nIndex == 1 // DC3_FILIAL+DC3_CODPRO+DC3_LOCAL+DC3_ORDEM
					cQuery += " AND DC3.DC3_CODPRO = '" + Self:cProduto + "'"
					cQuery += " AND DC3.DC3_LOCAL = '" + Self:cArmazem + "'"
					If !Empty(Self:cOrdem)
						cQuery += " AND DC3.DC3_ORDEM = '"+ Self:cOrdem + "'"
					EndIf
				Case nIndex == 2 // DC3_FILIAL+DC3_CODPRO+DC3_LOCAL+DC3_TPESTR
					cQuery += " AND DC3.DC3_CODPRO = '" + Self:cProduto + "'"
					cQuery += " AND DC3.DC3_LOCAL = '" + Self:cArmazem + "'"
					cQuery += " AND DC3.DC3_TPESTR = '"+ Self:cEstFis + "'"
			EndCase
			cQuery +=   " AND DC3.D_E_L_E_T_ = ' '"
			cQuery += " ORDER BY DC3.DC3_ORDEM"
			cQuery := ChangeQuery(cQuery)
			cAliasDC3  := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDC3,.F.,.T.)
			TCSetField(cAliasDC3,'DC3_PERREP','N',aDC3_PERREP[1],aDC3_PERREP[2])
			TCSetField(cAliasDC3,'DC3_PERAPM','N',aDC3_PERAPM[1],aDC3_PERAPM[2])
			TCSetField(cAliasDC3,'DC3_QTDUNI','N',aDC3_QTDUNI[1],aDC3_QTDUNI[2])
			TCSetField(cAliasDC3,'DC3_NUNITI','N',aDC3_NUNITI[1],aDC3_NUNITI[2])
			lRet := (cAliasDC3)->(!Eof())	
			If lRet
				Self:cArmazem   := (cAliasDC3)->DC3_LOCAL
				Self:cProduto   := (cAliasDC3)->DC3_CODPRO
				Self:cServAbast := (cAliasDC3)->DC3_REABAS
				Self:cOrdem     := (cAliasDC3)->DC3_ORDEM
				Self:cEstFis    := (cAliasDC3)->DC3_TPESTR
				Self:SetCodNor((cAliasDC3)->DC3_CODNOR)
				Self:oNorma:LoadData()
				Self:cDescSeq   := (cAliasDC3)->DC3_DESPIC
				Self:cTipoRepos := (cAliasDC3)->DC3_TIPREP
				Self:nPercRepos := (cAliasDC3)->DC3_PERREP
				Self:nPercApMax := (cAliasDC3)->DC3_PERAPM
				Self:cTipoSepar := (cAliasDC3)->DC3_TIPSEP
				Self:nQtdMinSep := IIf((cAliasDC3)->DC3_QTDUNI > 0,(cAliasDC3)->DC3_QTDUNI,nApMinimo)
				Self:nQtdMinEnd := IIf((cAliasDC3)->DC3_ENDMIN > 0,(cAliasDC3)->DC3_ENDMIN,nEnMinimo)
				Self:lHasMinSep := (cAliasDC3)->DC3_QTDUNI > 0
				Self:lHasMinEnd := (cAliasDC3)->DC3_ENDMIN > 0
				Self:nNumUnitiz := (cAliasDC3)->DC3_NUNITI
				Self:cTipoSeq   := (cAliasDC3)->DC3_EMBDES
				Self:cPriEnder  := (cAliasDC3)->DC3_PRIEND
				Self:cTipoEnd   := IIf(Empty((cAliasDC3)->DC3_TIPEND),"1",(cAliasDC3)->DC3_TIPEND)
				Self:cUMMovto   := IIf(Empty((cAliasDC3)->DC3_UMMOV),"1",(cAliasDC3)->DC3_UMMOV)
				Self:nRecno     := (cAliasDC3)->RECNODC3
				// Controle dados anteriores
				Self:cProdutAnt := Self:cProduto 
				Self:cArmazAnt  := Self:cArmazem
				Self:cOrdemAnt  := Self:cOrdem
				Self:cEstFisAnt := Self:cEstFis
				// Ponto de Entrada para permitir alterar as informações da sequencia de abastecimento
				// Recebe o objeto
				If ExistBlock('WMSLDDC3')
					ExecBlock('WMSLDDC3',.F.,.F.,Self)
				EndIf
			Else
				Self:cErro := WmsFmtMsg(STR0002,{{"[VAR01]",AllTrim(Self:cProduto)},{"[VAR02]",AllTrim(Self:cArmazem)},{"[VAR03]",AllTrim(Self:cEstFis)}}) // Produto [VAR01] para o armazem [VAR02] na estrutura física [VAR03] Não cadastrado!
				lRet := .F.
			EndIf
			(cAliasDC3)->(dbCloseArea())
		EndIf
	EndIf
	RestArea(aAreaDC3)
	RestArea(aAreaAnt)
Return lRet
//-----------------------------------
// Setters
//-----------------------------------
METHOD SetArmazem(cArmazem) CLASS WMSDTCSequenciaAbastecimento
	Self:cArmazem := PadR(cArmazem, TamSx3("DC3_LOCAL")[1])
Return
METHOD SetProduto(cProduto) CLASS WMSDTCSequenciaAbastecimento
	Self:cProduto := PadR(cProduto, TamSx3("DC3_CODPRO")[1])
Return
METHOD SetSerAbas(cServAbast) CLASS WMSDTCSequenciaAbastecimento
	Self:cServAbast := PadR(cServAbast, TamSx3("DC3_REABAS")[1])
Return
METHOD SetOrdem(cOrdem) CLASS WMSDTCSequenciaAbastecimento
	Self:cOrdem := PadR(cOrdem, TamSx3("DC3_ORDEM")[1])
Return
METHOD SetEstFis(cEstFis) CLASS WMSDTCSequenciaAbastecimento
	Self:cEstfis := PadR(cEstfis, TamSx3("DC3_TPESTR")[1])
Return
METHOD SetCodNor(cCodNorma) CLASS WMSDTCSequenciaAbastecimento
	Self:oNorma:cCodNorma := PadR(cCodNorma, TamSx3("DC3_CODNOR")[1])
Return
METHOD SetDescSeq(cDescSeq) CLASS WMSDTCSequenciaAbastecimento
	Self:cDescSeq := PadR(cDescSeq, TamSx3("DC3_DESPIC")[1])
Return
METHOD SetTipoRep(cTipoRepos) CLASS WMSDTCSequenciaAbastecimento
	Self:cTipoRepos := PadR(cTipoRepos, TamSx3("DC3_TIPREP")[1])
Return
METHOD SetPercRep(nPercRepos) CLASS WMSDTCSequenciaAbastecimento
	Self:nPercRepos := nPercRepos
Return
METHOD SetPerApMx(nPercApMax) CLASS WMSDTCSequenciaAbastecimento
	Self:nPercApMax := nPercApMax
Return
METHOD SetTipoSep(cTipoSepar) CLASS WMSDTCSequenciaAbastecimento
	Self:cTipoSepar := PadR(cTipoSepar, TamSx3("DC3_TIPSEP")[1])
Return
METHOD SetQtMinSp(nQtdMinSep) CLASS WMSDTCSequenciaAbastecimento
	Self:nQtdMinSep := nQtdMinSep
	Self:lHasMinSep := Self:nQtdMinSep >0
Return
METHOD SetQtMinEn(nQtdMinEnd) CLASS WMSDTCSequenciaAbastecimento
	Self:nQtdMinEnd := nQtdMinEnd
	Self:lHasMinEnd := Self:nQtdMinEnd >0
Return
METHOD SetNumUnit(nNumUnitiz) CLASS WMSDTCSequenciaAbastecimento
	Self:nNumUnitiz := nNumUnitiz
Return 
METHOD SetTipoSeq(cTipoSeq) CLASS WMSDTCSequenciaAbastecimento
	Self:cTipoSeq := PadR(cTipoSeq, TamSx3("DC3_EMBDES")[1])
Return 
METHOD SetTipoEnd(cTipoEnd) CLASS WMSDTCSequenciaAbastecimento
	Self:cTipoEnd := cTipoEnd
Return
METHOD SetServico(cServico) CLASS WMSDTCSequenciaAbastecimento
	Self:cServico := cServico
Return
METHOD SetUMMovto(cUMMovto) CLASS WMSDTCSequenciaAbastecimento
	Self:cUMMovto := cUMMovto
Return
//-----------------------------------
// Getters
//-----------------------------------
METHOD GetArmazem() CLASS WMSDTCSequenciaAbastecimento
Return Self:cArmazem

METHOD GetProduto() CLASS WMSDTCSequenciaAbastecimento
Return Self:cProduto

METHOD GetSerAbas() CLASS WMSDTCSequenciaAbastecimento
Return Self:cServAbast

METHOD GetOrdem() CLASS WMSDTCSequenciaAbastecimento
Return Self:cOrdem

METHOD GetEstFis() CLASS WMSDTCSequenciaAbastecimento
Return Self:cEstFis

METHOD GetCodNor() CLASS WMSDTCSequenciaAbastecimento
Return Self:oNorma:GetCodNor()

METHOD GetDescSeq() CLASS WMSDTCSequenciaAbastecimento
Return Self:cDescSeq

METHOD GetTipoRep() CLASS WMSDTCSequenciaAbastecimento
Return Self:cTipoRepos

METHOD GetPercRep() CLASS WMSDTCSequenciaAbastecimento
Return Self:nPercRepos

METHOD GetPerApMx() CLASS WMSDTCSequenciaAbastecimento
Return Self:nPercApMax

METHOD GetTipoSep() CLASS WMSDTCSequenciaAbastecimento
Return Self:cTipoSepar

METHOD GetQtMinSp() CLASS WMSDTCSequenciaAbastecimento
Return Self:nQtdMinSep

METHOD GetQtMinEn() CLASS WMSDTCSequenciaAbastecimento
Return Self:nQtdMinEnd

METHOD GetNumUnit() CLASS WMSDTCSequenciaAbastecimento
Return Self:nNumUnitiz

METHOD GetTipoSeq() CLASS WMSDTCSequenciaAbastecimento
Return Self:cTipoSeq

METHOD GetTipoEnd() CLASS WMSDTCSequenciaAbastecimento
Return Self:cTipoEnd

METHOD GetUMMovto() CLASS WMSDTCSequenciaAbastecimento
Return Self:cUMMovto

METHOD GetErro() CLASS WMSDTCSequenciaAbastecimento
Return Self:cErro

METHOD GetArrSeqA() CLASS WMSDTCSequenciaAbastecimento
Return Self:aSeqAbast

METHOD GetNorma() CLASS WMSDTCSequenciaAbastecimento
	
	/*If Empty(Self:cProduto) .Or. Empty(Self:cArmazem) .OR. Empty(Self:cOrdem)
		DCP->(DbSetOrder(1)) //DCP_FILIAL+DCP_LOCAL+DCP_ENDERE+DCP_ESTFIS+DCP_NORMA+DCP_CODPRO
		// --- Pesquisa se existe % de ocupacao cadastrado para este endereco/produto.
		If DCP->(MsSeek(xFilial('DCP')+cLocal+cEndereco+cEstruFis+cCodNorma+cProduto, .F.))
			nPorcOcup := DCP->DCP_PORCEN
		// --- Pesquisa se existe % de ocupacao cadastrado para este endereco, para qualquer produto.
		ElseIf DCP->(MsSeek(xFilial('DCP')+cLocal+cEndereco+cEstruFis+cCodNorma+CriaVar("DCP_CODPRO",.F.), .F.))
			nPorcOcup := DCP->DCP_PORCEN
		EndIf
	EndIf*/

Return (Self:oNorma:GetLastro() * Self:oNorma:GetCamada() * Iif(Self:nNumUnitiz == 0,1,Self:nNumUnitiz))

METHOD HasMinSep() CLASS WMSDTCSequenciaAbastecimento
Return Self:lHasMinSep

METHOD HasMinEnd()  CLASS WMSDTCSequenciaAbastecimento
Return Self:lHasMinEnd
 

METHOD SeqAbast(nProcesso) CLASS WMSDTCSequenciaAbastecimento
Local aAreaDC3  := GetArea()
Local cAliasDC3 := ""
Local cQuery    := ""
Local lRet      := .T.
Local lRetPE    := .F.
Local lWMSSQAB1 := ExistBlock("WMSSQAB1")
   /*
   Tipo Estruturas
   1=Pulmao
   2=Picking
   3=Cross Docking
   4=Blocado
   5=Box/Doca
   6=Blocado Fracionado
   7=Produção
   8=Qualidade
   */
	If Empty(nProcesso)
		lRet       := .F.
		Self:cErro := STR0001 // Dados para busca não foram informados!
	EndIf
	If lRet .And. Self:LoadData()
		Self:aSeqAbast := {}
		cAliasDC3 := GetNextAlias()
		cQuery := "SELECT CASE DC8.DC8_TPESTR"
		Do Case
			Case nProcesso == 1 // Endereçamento
				If Self:cPriEnder == "2" // Prioridade de endereçamento 1-Picking/2-Pulmão
					cQuery += " WHEN '1' THEN 1" 
					cQuery += " WHEN '2' THEN 2" 
				Else
					cQuery += " WHEN '2' THEN 1" 
					cQuery += " WHEN '1' THEN 2" 
				EndIf
				cQuery += " WHEN '6' THEN 3" 
				cQuery += " WHEN '4' THEN 4" 
				cQuery += " WHEN '3' THEN 5 END REGRA,"
			Case nProcesso == 2 // Separação com ou sem volume
				cQuery += " WHEN '4' THEN 1" 
				cQuery += " WHEN '6' THEN 2" 
				cQuery += " WHEN '1' THEN 3" 
				cQuery += " WHEN '2' THEN 4" 
				cQuery += " WHEN '3' THEN 5 END REGRA,"
			Case nProcesso == 3 // Separaçao cross docking com e sem volume	
				cQuery += " WHEN '3' THEN 1" 
				cQuery += " WHEN '6' THEN 2" 
				cQuery += " WHEN '4' THEN 3" 
				cQuery += " WHEN '1' THEN 4" 
				cQuery += " WHEN '2' THEN 5 END REGRA,"
			Case nProcesso == 4 // Abastecimento	
				cQuery += " WHEN '1' THEN 1 END REGRA,"
			Case nProcesso == 5 // Endereçamento Crossdoking
				cQuery += " WHEN '3' THEN 1" 
				cQuery += " WHEN '6' THEN 2" 
				cQuery += " WHEN '4' THEN 3" 
				cQuery += " WHEN '1' THEN 4" 
				cQuery += " WHEN '2' THEN 5"
				cQuery += " WHEN '5' THEN 6 END REGRA,"	// CrossDoking permite armazenar em estrutura box/doca diferente do endereço origem			
			Case nProcesso == 6
				cQuery += " WHEN '2' THEN 1 END REGRA," // Separação (regra 4, geração de reabastecimento por demanda)
		EndCase
		cQuery += " DC3.DC3_ORDEM,DC3.DC3_TPESTR,DC3_QTDUNI,DC8.DC8_TPESTR"
		cQuery += " FROM "+RetSqlName('DC3')+" DC3"
		cQuery += " INNER JOIN "+RetSqlName('DC8')+" DC8"
		cQuery += " ON DC8.DC8_FILIAL = '"+xFilial("DC8")+"'"
		cQuery += " AND DC8.DC8_CODEST = DC3_TPESTR"
		cQuery += " AND DC8.D_E_L_E_T_ = ' '"
		cQuery += " WHERE DC3.DC3_FILIAL = '"+xFilial("DC3")+"'"
		cQuery += " AND DC3.DC3_CODPRO = '"+Self:cProduto+"'"
		cQuery += " AND DC3.DC3_LOCAL = '"+Self:cArmazem+"'"
		cQuery += " AND DC3.DC3_EMBDES = '1'" // Considera somente Sequencias de Abastecimento (nao utiliza Sequencias de Embarque/Desembarque)
		cQuery += " AND DC3.D_E_L_E_T_ = ' '"
		If nProcesso == 4 // Abastecimento	
			cQuery +=   " AND DC8.DC8_TPESTR = '1'" // Somente estrutura pulmao
		ElseIf nProcesso < 5
			cQuery += " AND DC8.DC8_TPESTR IN ('1','2','3','4','6')" // Considera somente as estruturas: (1=Pulmao;2=Picking;3=Cross Docking;4=Blocado;6=Blocado Fracionado) 
		ElseIf nProcesso == 6
			cQuery += " AND DC8.DC8_TPESTR = '2'" // Somente estrutura picking
		EndIf
		If nProcesso == 2 .Or. nProcesso == 3
			cQuery += " ORDER BY REGRA, DC3_QTDUNI DESC, DC3_ORDEM"
		Else
			cQuery += " ORDER BY REGRA, DC3_ORDEM"
		EndIf
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDC3,.F.,.T.)
		While (cAliasDC3)->(!Eof())
			// Ponto de entrada para validar se considera estrutura física 
			If lWMSSQAB1
				lRetPE:= ExecBlock('WMSSQAB1', .F., .F., {(cAliasDC3)->DC3_TPESTR,Self:cServico})
				If ValType(lRetPE)=="L" .And. !lRetPE
					(cAliasDC3)->(dbSkip())
					Loop
				EndIf
			EndIf
			AAdd(Self:aSeqAbast,{(cAliasDC3)->DC3_ORDEM,(cAliasDC3)->DC3_TPESTR,(cAliasDC3)->DC8_TPESTR})
			(cAliasDC3)->(dbSkip())
		EndDo
		(cAliasDC3)->(DbCloseArea())
	EndIf
	RestArea(aAreaDC3)
Return lRet

METHOD PrdTemPulm() CLASS WMSDTCSequenciaAbastecimento
Local aAreaDC3  := GetArea()
Local cAliasQry := GetNextAlias()
Local cQuery    := ""
Local lRet      := .F.
   cQuery := "SELECT DC3_TPESTR"
   cQuery +=  " FROM "+RetSqlName('DC3')+" DC3, "+RetSqlName('DC8')+" DC8"
   cQuery += " WHERE DC3.DC3_FILIAL = '"+xFilial('DC3')+"'"
   cQuery +=   " AND DC8.DC8_FILIAL = '"+xFilial('DC8')+"'"
   cQuery +=   " AND DC3.DC3_LOCAL = '"+Self:cArmazem+"'"
   cQuery +=   " AND DC3.DC3_CODPRO = '"+Self:cProduto+"'"
   cQuery +=   " AND DC3.DC3_TPESTR = DC8.DC8_CODEST"
   cQuery +=   " AND DC8.DC8_TPESTR = '1'"
   cQuery +=   " AND DC3.D_E_L_E_T_ = ' '"
   cQuery +=   " AND DC8.D_E_L_E_T_ = ' '"
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
   lRet := (cAliasQry)->(!Eof())
   (cAliasQry)->(DbCloseArea())
	RestArea(aAreaDC3)
Return lRet

METHOD PrdTemPkg() CLASS WMSDTCSequenciaAbastecimento
Local aAreaDC3  := GetArea()
Local cAliasQry := GetNextAlias()
Local cQuery    := ""
Local lRet      := .F.
   cQuery := "SELECT DC3_TPESTR"
   cQuery +=  " FROM "+RetSqlName('DC3')+" DC3, "+RetSqlName('DC8')+" DC8"
   cQuery += " WHERE DC3.DC3_FILIAL = '"+xFilial('DC3')+"'"
   cQuery +=   " AND DC8.DC8_FILIAL = '"+xFilial('DC8')+"'"
   cQuery +=   " AND DC3.DC3_LOCAL = '"+Self:cArmazem+"'"
   cQuery +=   " AND DC3.DC3_CODPRO = '"+Self:cProduto+"'"
   cQuery +=   " AND DC3.DC3_TPESTR = DC8.DC8_CODEST"
   cQuery +=   " AND DC8.DC8_TPESTR = '2'"
   cQuery +=   " AND DC3.D_E_L_E_T_ = ' '"
   cQuery +=   " AND DC8.D_E_L_E_T_ = ' '"
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
   lRet := (cAliasQry)->(!Eof())
   (cAliasQry)->(DbCloseArea())

	RestArea(aAreaDC3)
Return lRet
/*/-----------------------------------------------------------------------------
Retorna a quantidade máxima de apanhe para o picking com base no percentual
máximo de apanhe
-----------------------------------------------------------------------------/*/
METHOD ApMaxPic() CLASS WMSDTCSequenciaAbastecimento
Local nQtdApMax := 0
Local nQtdApUni := Self:nQtdMinSep
Local nQtdNorma := DLQtdNorma(Self:cProduto,Self:cArmazem,Self:cEstFis,/*cDesUni*/,.F.)

	// Assume valores padrão caso estejam zerados
	Self:nPercApMax := Iif(QtdComp(Self:nPercApMax) > 0,Self:nPercApMax,100)
	Self:nNumUnitiz := Iif(QtdComp(Self:nNumUnitiz) > 0,Self:nNumUnitiz,1)

	// Calcula a quantidade máxima para apanhe
	nQtdApMax := (nQtdNorma * Self:nNumUnitiz * Self:nPercApMax) / 100

	//Garante que a quantidade retornada seja múltipla do apanhe unitário mínimo
	nQtdApMax := NoRound(nQtdApMax/nQtdApUni,0) * nQtdApUni

Return nQtdApMax

METHOD FindSeqAbt() CLASS WMSDTCSequenciaAbastecimento
Local aAreaDC3  := GetArea()
Local cAliasDC3 := ""
Local cQuery    := ""
Local lRet      := .F.
	If Self:LoadData(2)
		Self:aSeqAbast := {}
		cAliasDC3 := GetNextAlias()
		cQuery := "SELECT DC3_ORDEM"
		cQuery +=  " FROM "+RetSqlName('DC3')+" DC3"
		cQuery += " WHERE DC3.DC3_FILIAL = '"+xFilial('DC3')+"'"
		cQuery +=   " AND DC3.DC3_LOCAL = '"+Self:cArmazem+"'"
		cQuery +=   " AND DC3.DC3_CODPRO = '"+Self:cProduto+"'"
		cQuery +=   " AND DC3.DC3_TPESTR = '"+Self:cEstfis+"'"
		cQuery +=   " AND DC3.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDC3,.F.,.T.)
		If (cAliasDC3)->(!Eof())
			AAdd(Self:aSeqAbast,{(cAliasDC3)->DC3_ORDEM})
		EndIf
		(cAliasDC3)->(DbCloseArea())
		lRet := .T.
	EndIf
	RestArea(aAreaDC3)
Return lRet