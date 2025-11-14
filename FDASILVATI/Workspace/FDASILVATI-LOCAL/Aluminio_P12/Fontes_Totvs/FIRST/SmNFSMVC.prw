#Include 'Protheus.ch'
#Include 'ISAMQry.ch'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "SDIC.ch"

Function SmNFSMVC(nOper, aContent, aFormModel)
Local oModel    := FwLoadModel("SM4M030")
Local oModelSEA := oModel:GetModel("SEADETAIL")

Private dDataBase := Date()
//Variaveis do FIRST para o MVC
Private aRelImp    := MaFisRelImp("MT100",{"SF2","SD2"})
Private aNfvRetIr  := {}//Variável  usada no SmallXFis para calcular o acumulado de IR. Rafael Almeida 05/01/2010
Private aNFBasRet  := {}//Variável  usada no SmallXFis para calcular o acumulado de PIS/COFINS/CSLL. Rafael Almeida 05/01/2010
Private bDoRefresh := {|| }
Private bRefresh   := {|| (A030Refresh()),Eval(bDoRefresh)}	//Efetua o Refresh da NF
Private lSMOS      := .T.
Private aHeadSDE   := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
Private aColsSDE   := {}
Private lAutoMVC   := !Empty(aContent[#"invoiceBills"])

Private INCLUI   := (nOper == MODEL_OPERATION_INSERT)
Private ALTERA   := (nOper == MODEL_OPERATION_UPDATE)

oModel:GetModel( "SEADETAIL" ):SetUniqueLine( {"EA_PARCELA"} )

oModel:SetOperation(nOper)
If !oModel:Activate()
	SMTHROW TYPE "MVCERROR" ERROR SmErrMVCREST(oModel)
EndIf

oModelSEA:SetNoInsertLine(.F.) //Desbloqueia a inclusão de linha
oModelSEA:SetNoDeleteLine(.F.) //Desbloqueia a exclusão de linha

Return SmJson2MVC(aContent, oModel,, aFormModel)

Function SmVldInvoice(aContent, cOper)
Local cPessoa
Local aItems
Local cItemOri
Local cTipo
Local aKey
Local nI
Local aArea	   := GetArea()
Local aAreaSd1 := SD1->(GetArea())
Local aAreaSd2 := SD2->(GetArea())
Local nLenSerie  := Len(SF2->F2_SERIE)
Local nLenDoc    := Len(SF2->F2_DOC)
Local nLenPessoa := Len(SF2->F2_PESSOA)
Local cDoc
Local cTipoDoc
Local oModel
Local oCab

If cOper == "post"
	cPessoa := aContent[#"personId"]
	cTipo := aContent[#"type"]
	If Empty(cPessoa)
		cDoc     := aContent[#"personDocument"]
		cTipoDoc := aContent[#"personDocumentType"]
		If !Empty(cDoc)
			cDoc := Padr(cDoc, TamSX3("A1_CGC")[1])

			If Empty(cTipoDoc)
				SMTHROW TYPE "INVALIDREQUEST" ERROR "Se personDocument é informado, personDocumentType também deve ser"
			EndIf
	
			If ValType(cTipoDoc) != "C"
				SMTHROW TYPE "INVALIDREQUEST" ERROR "personDocumentType deve ser do tipo caracter"
			EndIf
	
			If !(cTipoDoc == "F" .OR. cTipoDoc == "J")
				SMTHROW TYPE "INVALIDREQUEST" ERROR "personDocumentType deve ser F - para pessoa física, ou J - para pessoa jurídica" 
			EndIf
	
			cPessoa := Posicione("SA1", 3, cDoc, "A1_PESSOA")
	
			If Empty(cPessoa)
				oModel := FWLoadModel("SM1A010MVC")
				oModel:SetOperation(MODEL_OPERATION_INSERT)
				Private cForceTipo := "P"
				Private cCalcCode := ""
				If !oModel:Activate()
					VarInfo("PERSON", oModel:GetErrorMessage())
					SMTHROW TYPE "INVALIDREQUEST" ERROR "Não foi possível incluir a pessoa"
				EndIf
	
				oCab := oModel:GetModel("SA1MASTER")
				If !oCab:SetValue("A1_CLIENTE", "S")
					SMTHROW TYPE "MVCERROR" ERROR SmErrMVCREST(oModel, "Problemas ao incluir a pessoa", "isClient")
				EndIf
				If !oCab:SetValue("A1_NOME", "NÃO DECLARADO")
					SMTHROW TYPE "MVCERROR" ERROR SmErrMVCREST(oModel, "Problemas ao incluir a pessoa", "personName")
				EndIf
				If !oCab:SetValue("A1_TPCGC", cTipoDoc)
					SMTHROW TYPE "MVCERROR" ERROR SmErrMVCREST(oModel, "Problemas ao incluir a pessoa", "personDocumentType")
				EndIf
				If !oCab:SetValue("A1_CGC", cDoc)
					SMTHROW TYPE "MVCERROR" ERROR SmErrMVCREST(oModel, "Problemas ao incluir a pessoa", "personDocument")
				EndIf
	
				If !oModel:VldData()
					SMTHROW TYPE "MVCERROR" ERROR SmErrMVCREST(oModel, "Problemas ao incluir a pessoa")
				EndIf
	
				oModel:CommitData()
				cPessoa := Posicione("SA1", 3, cDoc, "A1_PESSOA")
				oModel:Deactivate()
			ElseIf SA1->A1_CLIENTE != "S"
				Reclock("SA1", .F.)
					SA1->A1_CLIENTE := "S"
				MsUnlock()
			EndIf
			aContent[#"personid"] := cPessoa
		EndIf
	EndIf

	If Empty(cPessoa)
		SMTHROW TYPE "INVALIDREQUEST" ERROR "personId não informado"
	EndIf

	aItems := aContent[#"invoiceItems"]
	If Empty(aItems) 
		If !SmIsSimulation()
			SMTHROW TYPE "INVALIDREQUEST" ERROR "Não foram informados itens em invoiceItems"
		Else
			If Empty(aItems)
				aItems := {}
			Endif
		Endif	
	EndIf
	
	For nI := 1 To Len(aItems)
		cItemOri := aItems[nI][#"originalInvoiceItemId"]
		If !Empty(cItemOri)
			aKey := SmParentKey(cItemOri, 'invoiceItems')
			
			If Alltrim(aKey[3]) != Alltrim(cPessoa)
				SMTHROW TYPE "INVALIDREQUEST" ERROR "O id informado em originalInvoiceItemId não pertence a uma nota da pessoa '" + cPessoa + "'"
			EndIf
			
			If cTipo $ "1|2"
				SD1->(dbSetOrder(15)) // D1_FILIAL+D1_DOC+D1_SERIE+D1_PESSOA+D1_ITEM+D1_TIPO
				If !SD1->(SMSeek(xFilial("SD1")+Pad(aKey[1],nLenDoc)+Pad(aKey[2],nLenSerie)+Pad(aKey[3],nLenPessoa)+aKey[4]))
					SMTHROW TYPE "INVALIDREQUEST" ERROR "Não encontrado inflowInvoiceItem de Id " + cItemori
				EndIf
				cTipoOri := "SD1->D1_TIPO"
			Else
				SD2->(DbSetOrder(13)) // D2_FILIAL+D2_DOC+D2_SERIE+D2_PESSOA+D2_ITEM+D2_TIPO
				If SD2->(SMSeek(xFilial("SF2")+Pad(aKey[1],nLenDoc)+Pad(aKey[2],nLenSerie)+Pad(aKey[3],nLenPessoa)+aKey[4]))
					SMTHROW TYPE "INVALIDREQUEST" ERROR "Não encontrado invoiceItem de Id " + cItemori
				EndIf
				cTipoOri := "SD2->D2_TIPO"
			Endif	
			If cTipo == "2" .And. &cTipoOri != "1" // aKey[5] != "1"
				SMTHROW TYPE "INVALIDREQUEST" ERROR cTipoOri + "(" + &cTipoOri + ") O id informado em originalInvoiceItemId não pertence a uma nota do tipo 1 (normal). Só é permitido efetuar devolução de notas do tipo 1"
			EndIf
			If cTipo $ "367" .And. &cTipoOri $ "367" // aKey[5] $ "367"
				SMTHROW TYPE "INVALIDREQUEST" ERROR cTipoOri + "(" + &cTipoOri + ") O id informado em originalInvoiceItemId não pertence a uma nota do tipo 1 (normal) ou 2 (devolução); só é permitido efetuar notas complementares para notas de origem destes tipos"
			EndIf
		EndIf
	Next	
EndIf

SD1->(RestArea(aAreaSd1))
SD2->(RestArea(aAreaSd2))
RestArea(aArea)

Return


/*/{Protheus.doc} SmVldItPv
Faz as validações para o Item do Pedido de venda informado na NFS

@author Claudio Donizete
@since 14/10/2015
@version 1.0 
/*/
Function SmVldItPv()

//Local aArea	   		:= GetAreas({"SC5", "SC6", "SB1", "SF4", "SEA"})
Local lRet 			:= .T.
Local oMdlActive 	:= FwModelActive()
Local oModel	 	:= oMdlActive:GetModel("SD2DETAIL")
Local cNumPV 		:= oModel:GetValue("D2_NUMPED")
Local cItemPV 		:= oModel:GetValue("D2_ITEMPV") // M->D2_ITEMPV // FwFldGet("D2_ITEMPV") // oModel:GetValue("SD2DETAIL", "D2_ITEMPV")
Local aItem 		:= {}
Local aCabSf2 		:= {}
Local aErro
Local aAux
Local nValIte		:= 0
Local nValTot		:= 0
Local nBPis 		:= 0
Local nBCofins   	:= 0
Local nBCSLL     	:= 0
Local nAliqCSLL  	:= 0
Local nI         	:= 0
Local nValBasAux	:= 0  
Local nValAbat   	:= GetMV("MV_VL10925", .F.,5000) // *** WILSON  -- CRIAR PARAMETRO
Local nValRetIR  	:= GetMV("MV_VLRETIR",.F.,10) // ***WILSON
Local nBaseIR    	:= 0
Local nAliqIR    	:= 0
Local nValIR     	:= 0
Local nDif			:= 0
Local nAliqRCSLL	:= 0
Local lAliqRed		:= GetMV("MV_ALIQRED")
Local cMoeda	 	:= "1"
Local cCatFin		:= ""
Local cChaveSDE   	:= ""
Local nMoedaPv      := GetMV("MV_MOEDAPV")
Local nItem			:= Val(oModel:GetValue("D2_ITEM"))
Local cSEAIte 		:= "00"
Local lDesCalc      := .F.
Local nDcEA_VALOR   := TamSx3("EA_VALOR")[2]
Local nQuant
Local aCpoSD2
Local nJ
Local nPosNumPV 	:= Ascan(oModel:aHeader, {|e| Alltrim(e[2]) == "D2_NUMPED" } )
Local nPosItPv 		:= Ascan(oModel:aHeader, {|e| Alltrim(e[2]) == "D2_ITEMPV" } )
Local nAscan
Local aData

If !EMPTY(cNumPV)
	nMoedaPv := GetMoedaPV(cNumPV)
EndIf

Begin Sequence

// Posiciona no PV
If !IsInCallStack("M4010FatN") .And. IsInCallStack("SmNFSMVC")
	// Pesquisa o número do Pedido de Venda atual em outra posição do Grid
	nAscan := Ascan( oModel:aCols, {|e| e[nPosNumPV] == cNumPV .And. e[nPosItPv] == cItemPV } )
	If nAscan > 0
		// Achou o número do pedido atual em outra linha e essa linha não está deletada
		If nAscan <> oModel:GetLine()
			If !oModel:IsDeleted(nAscan) .And. !oModel:IsDeleted()
				Help(2,"PEDEXIST","Pedido já informado anteriormente em outra linha","Apenas um pedido de venda é permitido    por linha")
				lRet := .F.
				Break
			Endif
		Endif
	Endif
	If !SC5->(MsSeek(xFilial("SC5")+cNumPv))
		lRet := .F.
		Help(2,"NUMPED", "Pedido de venda ou item do pedido não encontrado","Informe um pedido+item que exista para o cliente")
		Break
	Endif
	
	If !(SC5->C5_STATUS $ "1#6")
		lRet := .F.
		Help(2,"NUMPED", 'Apenas pedido com Status "Pendente" ou "Parcialmente faturado", pode ser faturado',"Verifique o Status do pedido informado")
		Break
	Endif
	
   	If !(SC5->C5_PESSOA == oMdlActive:GetValue("SF2MASTER", "F2_PESSOA"))
		lRet := .F.
		Help(2,"NUMPED", "A pessoa informada no cabeçalho da Nota Fiscal, deve ser a mesma pessoa informada no pedido de vendas","Corrija o código do pessoa do cabeçalho da Nota Fiscal")
		Break
   	Endif
   	
	If !SC6->(MsSeek(xFilial("SC6")+cNumPv+cItemPV))
		lRet := .F.
		Help(2,"NUMPED", "Pedido de venda ou item do pedido não encontrado","Informe um pedido+item que exista para o cliente")
		Break		
	Endif

   	If SC5->C5_TIPO <> oMdlActive:GetValue("SF2MASTER", "F2_TIPO")
		lRet := .F.
		Help(2,"NUMPED", "O Tipo do Pedido de Vendas é diferente do Tipo informado no cabeçalho da Nota Fiscal.", "Corrija o Tipo da Nota do cabeçalho da Nota Fiscal")
		Break
   	Endif
   		
	If Empty(SC5->C5_USULCRE) .And. IsInadi(SC5->C5_PESSOA,,.T.)
		Reclock("SC5",.F.)
		SC5->C5_STATUS := "9"
		MsUnlock()
		lRet := .F.
		Break
	EndIf

	If SC6->C6_QUANT == 0
		nQuant := 0
	ElseIf Empty(nQuant := oModel:GetValue("D2_QUANT"))
		nQuant     := SC6->C6_QUANT-SC6->C6_QTDFAT
	ElseIf nQuant > SC6->C6_QUANT-SC6->C6_QTDFAT
		ConOut("smvlditpv 3")
		Help(2, "ERROR", "Quantidade informada é maior do que quantidade disponível para faturamento", "a quantidade disponível neste item de pedido é " + cValToChar(SC6->C6_QUANT-SC6->C6_QTDFAT), "")
		lRet    := .F.
	EndIf

	nValIte:=Round(Round((nQuant),4)*SC6->C6_PRCUNI,2)
	// *** WILSON
	nBaseIr    := SC6->C6_BASEIRR
	nBCofins   := SC6->C6_BASECOF
	nBPis      := SC6->C6_BASEPIS
	nBCSLL     := SC6->C6_BASECSL
	nAliqCSLL  := 0
	If SB1->( SMSeek(xFilial("SB1")+SC6->C6_CODPROD))
		nAliqCSLL := SB1->B1_PCSLL
		
		If lAliqRed
			nAliqRCSLL := SB1->B1_REDCSLL
		EndIf
		
		If Empty(nAliqCSLL)
			nAliqCSLL := GetMV("MV_ALIQCSL")
		EndIf
		
		nAliqIR   := SB1->B1_PIRRF
		If Empty(nAliqIR)
			nAliqIR  := GetMV("MV_ALIQIRR")
		EndIf
		
	EndIf
	If 	SF4->( SMSeek(xFilial("SF4")+SC6->C6_TES))
		If SF4->F4_PISCOF == "3" .AND. SF4->F4_RETCOF != '1' .AND. SF4->F4_RETPIS != '1'
			If nBCofins == 0
				nBCofins  := nValIte
			EndIf
			If nBPis == 0
				nBPis  := nValIte
			EndIf
		ElseIf SF4->F4_PISCOF == "2" .AND. SF4->F4_RETCOF != '1'
			If nBCofins == 0
				nBCofins  := nValIte
			EndIf
		ElseIf SF4->F4_PISCOF == "1" .AND. SF4->F4_RETPIS != '1'
			If nBPis == 0
				nBPis  := nValIte
			EndIf
		EndIf
		If	SF4->F4_RETPIS == '1' .and.	SF4->F4_RETCOF == '1' .and. SF4->F4_RETCSL == '1'
			If SC6->C6_BASECOF == 0
				nBCofins   := nValIte
			EndIf
			
			If SC6->C6_BASEPIS == 0
				nBPis      := nValIte
			EndIf
			
			If SC6->C6_BASECSL == 0
				nBCSLL     := nValIte
			EndIf
			
			If SF4->F4_TIPO == "2"
				If Len(aNFBasRet) > 0
					nValBasAux := 0
					
					For nI := 1 to Len(aNFBasRet)
						If !Empty(aNFBasRet[nI][8])
							nValBasAux += aNFBasRet[nI][5]
						EndIf
					Next nI
					
					If 	nValBasAux >= nValAbat .or.;
							(Len(aNFBasRet) > 0 .and. aNFBasRet[1][9] > 0  .and. aNFBasRet[1][9] <> nItem)
						nValAbat := 0
					EndIf
					
					For nI := 1 to Len(aNFBasRet)
						If Empty(aNFBasRet[nI][8])
							If aNFBasRet[nI][9] == 0  .Or. aNFBasRet[nI][9] == nItem
								nBCofins += aNFBasRet[nI][5] // COFINS
								nBCSLL += aNFBasRet[nI][6] // CSLL
								nBPis += aNFBasRet[nI][4] // PIS
							EndIf
						EndIf
					Next nI
				EndIf
			Else
				nValAbat := 0
			EndIf
		EndIf
		
		If  SF4->F4_ISS == "1" .and. SF4->F4_PISCOF $ "1|2|3" .and. SF4->F4_RETCOF == "1";
				.and. SF4->F4_RETPIS == "1" .and. SF4->F4_RETCSL == "1" .and. nValAbat > nBCofins;
				.and. nValAbat > nBPis .and. nValAbat > nBCSLL
			nBCofins := 0 // COFINS
			nBPis    := 0 // PIS
			nBCSLL   := 0 // CSLL
		Else
			If Len(aNFBasRet) > 0
				For nI := 1 to Len(aNFBasRet)
					If Empty(aNFBasRet[nI][8])
						If aNFBasRet[nI][9] == 0  .Or. aNFBasRet[nI][9] == nItem
							aNFBasRet[nI][7] := .T.
							aNFBasRet[nI][9] := nItem
						EndIf
					EndIf
				Next nI
			EndIf
		EndIf
		
		If	SF4->F4_CALCIRR == '1'
			nValIR     := IIF( (SC6->C6_ALIQIRR > 0 .and. nBaseIR > 0), IIF(nBaseIR == SC6->C6_BASEIRR, SC6->C6_VALIRRF,((SC6->C6_ALIQIRR * nBaseIR) / 100)), 0)
			If	SF4->F4_RETIRR == '1'
				If SC6->C6_BASEIRR == 0
					nBaseIR   := nValIte
				EndIf
				
				For nI := 1 to Len(aNFVRetIR)
					If Empty(aNFVRetIR[nI][5])
						nValIR   += aNFVRetIR[nI][4] // Val IRRF
						nBaseIR  += aNFVRetIR[nI][6] // Base IRRF
					EndIf
				Next nI
				
				If nValIR >= nValRetIR
					If Len(aNFVRetIR) > 0
						For nI := 1 to Len(aNFVRetIR)
							aNFVRetIR[nI][5] := .T.
						Next nI
					EndIf
				Else
					nValIR  := 0
				EndIf
			EndIf
		EndIf
	EndIf
	
	nValCSLL   := IIF( (nAliqCSLL > 0 .and. nBCSLL > 0) ,IIF(nBCSLL == SC6->C6_BASECSL,SC6->C6_VALCSLL, ((nAliqCSLL * nBCSLL) / 100)) , 0)
	nValCofins := IIF( (SC6->C6_ALIQCOF > 0 .and. nBCofins > 0),IIF(nBCofins == SC6->C6_BASECOF,SC6->C6_VALCOF, ((SC6->C6_ALIQCOF * nBCofins) / 100)), 0)
	nValPIS    := IIF( (SC6->C6_ALIQPIS > 0 .and. nBPis > 0), IIF(nBPis == SC6->C6_BASEPIS, SC6->C6_VALPIS,((SC6->C6_ALIQPIS * nBPis) / 100)), 0)
	
	If SF4->F4_RETCOF == "1"
		nValTot -= nValCofins
	EndIf
	
	If SF4->F4_RETPIS == "1"
		nValTot -= nValPIS
	EndIf
	
	If SF4->F4_RETCSL == "1"
		If	lAliqRed .AND. nAliqRCSLL <> 0
			nValTot -=	ROUND(((nAliqRCSLL * nBCSLL) / 100),2)
		Else
			nValTot -= nValCSLL
		EndIf
	EndIf
	
	//--------------------------------------------------------------------------------------
	//Correção da diferença no total que ocorre quando se converte uma moeda.
	//Para que passe pela verificação o preço unitário * quantidade deve ser igual ao total
	//--------------------------------------------------------------------------------------
	If nMoedaPv <> 1 .And. !(SC5->C5_TIPO$'3|6|7')
		nDif := (NoRound(Round(nQuant,4)*SmMoedaPV("C6_PRCUNI"),2)-SmMoedaPV("D2_TOTAL", nValIte)) * (-1) / nQuant
	EndIf
	
	GetBasNFS(SC5->C5_PESSOA)
	GetVRetIR(SC5->C5_PESSOA)
	
	SEA->(dbSetOrder(1))
	If SEA->(SMSeek(xFilial("SEA")+cNumPv))
		cCatFin := SEA->EA_CODCAT
		cMoeda	:= SEA->EA_MOEDA
	EndIf
	
	lRecVenc := .F.
	// Caso esteja seja uma nota de serviço, não realizar o recalculo de vencimento
	If SC5->C5_ESPECIE $ "NFPS|NFS|NFSC|NFST|NTST|RPS"
		lRecVenc := .T.
	EndIf
	If !Empty(SC5->C5_CSHOPID)
		aGrvParc := {}
		SEA->(dbSetOrder(1))
		If SEA->(SMSeek(xFilial("SEA")+SC5->C5_NUM))
			While !Eof() .And. SEA->(EA_FILIAL == xFilial("SEA") .And. EA_NUM == SC5->C5_NUM)
				aAdd(aGrvparc, SEA->({ EA_PARCELA ;
					,	EA_VENCTO ;
					,	EA_VALOR ;
					,	EA_CONDPAG ;
					,	EA_RDNUMPV ;
					,	EA_RDDTCV ;
					,	EA_RDNUMCV ;
					,	EA_RDAUT ;
					}))
				SEA->(dbSkip())
			End
		Endif
	Else
		aGrvParc := nil
	EndIf
	
	aAdd(aItem,{"D2_CODPROD",	SC6->C6_CODPROD})															//[2]
	aAdd(aItem,{"D2_CODUM",		SC6->C6_CODUM})																//[3]
	aAdd(aItem,{"D2_QUANT",		nQuant})																	//[4]
	aAdd(aItem,{"D2_PRCUNI",	SmMoedaPV("C6_PRCUNI") + nDif })											//[5]
	aAdd(aItem,{"D2_TOTAL",		SmMoedaPV("D2_TOTAL", IIF(SC5->C5_TIPO$'3|6|7',SC6->C6_PRCUNI,nValIte))})	//[6]
	aAdd(aItem,{"D2_CODCAT",	SC6->C6_CODCAT})															//[7]
	aAdd(aItem,{"D2_VALIPI",	SmMoedaPV("C6_VALIPI")})													//[8]
	aAdd(aItem,{"D2_VALICM",	SmMoedaPV("C6_VALICM")})													//[9]
	aAdd(aItem,{"D2_OPER",		SC6->C6_OPER })                         									//[10] TES Intelignete
	aAdd(aItem,{"D2_TES",		SC6->C6_TES})																//[11]
	aAdd(aItem,{"D2_CFOP",		SC6->C6_CFOP}) 																//[12]
	aAdd(aItem,{"D2_DESCONT",	SC6->C6_DESCONT})															//[13]
	aAdd(aItem,{"D2_VALDESC",	SmMoedaPV("C6_VALDESC")})													//[14]
	aAdd(aItem,{"D2_IPI",		SC6->C6_IPI})																//[15]
	aAdd(aItem,{"D2_PICM",		SC6->C6_PICM})																//[16]
	aAdd(aItem,{"D2_BASEIPI",	SmMoedaPV("C6_BASEIPI")})															//[17]
	aAdd(aItem,{"D2_BASEICM",	SmMoedaPV("C6_BASEICM")})															//[18]
	aAdd(aItem,{"D2_LOCAL",		SC6->C6_LOCAL}) 															//[19]
	aAdd(aItem,{"D2_BRICMS",	SmMoedaPV("C6_BRICMS")})															//[20]
	aAdd(aItem,{"D2_ICMSRET",	SmMoedaPV("C6_ICMSRET")})															//[21]
	aAdd(aItem,{"D2_BASEISS",	SmMoedaPV("C6_BASEISS")})															//[22]
	aAdd(aItem,{"D2_ALIQISS",	SC6->C6_ALIQISS})															//[23]
	aAdd(aItem,{"D2_VALISS",	SmMoedaPV("C6_VALISS")})															//[24]
	aAdd(aItem,{"D2_VALCMP",	SmMoedaPV("C6_VALCMP")})															//[25]
	aAdd(aItem,{"D2_CLASFIS",	SC6->C6_CLASFIS})															//[29]
	aAdd(aItem,{"D2_IDENTB6",	SC6->C6_IDENTB6})															//[30]
	aAdd(aItem,{"D2_LOTE",		SC6->C6_LOTE}) 																//[31] Lote
	aAdd(aItem,{"D2_DTVALID",	SC6->C6_DTVALID})															//[32] Data Validade do lote.
	aAdd(aItem,{"D2_DTFABRI",	SC6->C6_DTFABRI})															//[33]
	aAdd(aItem,{"D2_DESCRI",	SC6->C6_DESCRI})															//[34] Descrição
	aAdd(aItem,{"D2_BASEIRR",	SmMoedaPV("C6_BASEIRR", nBaseIR)})//SC6->C6_BASEIRR)												    //[35] Base do IRRF
	aAdd(aItem,{"D2_VALIRRF",	SmMoedaPV("C6_VALIRRF", nValIR)})//SC6->C6_VALIRRF)													//[36] Valor do IRRF
	aAdd(aItem,{"D2_BASEINS",	SmMoedaPV("C6_BASEINS")})															//[37] Base do INSS
	aAdd(aItem,{"D2_VALINS",	SmMoedaPV("C6_VALINS")})															//[38] Valor do INSS
	aAdd(aItem,{"D2_BASECSL",	SmMoedaPV("D2_BASECSL", nBCSLL)})																	//[39] Base do CSLL
	aAdd(aItem,{"D2_VALCSL",	SmMoedaPV("D2_VALCSLL", nValCSLL)})																	//[40] Valor do CSLL
	aAdd(aItem,{"D2_BASECOF",	SmMoedaPV("D2_BASECOF", nBCofins)})																	//[41]
	aAdd(aItem,{"D2_ALIQCOF",	SC6->C6_ALIQCOF})															//[42]
	aAdd(aItem,{"D2_VALCOF",	SmMoedaPV("D2_VALCOF", nValCofins)})                                                                //[43]
	aAdd(aItem,{"D2_BASEPIS",	SmMoedaPV("D2_BASEPIS", nBPis)})																		//[44]
	aAdd(aItem,{"D2_ALIQPIS",	SC6->C6_ALIQPIS})															//[45]
	aAdd(aItem,{"D2_VALPIS",	SmMoedaPV("D2_VALPIS", nValPIS)})                                                                   //[46]
	aAdd(aItem,{"D2_PERFUN",	SC6->C6_PERFUN})															//[47]
	aAdd(aItem,{"D2_CONTSOC",	SmMoedaPV("C6_CONTSOC")})                         									//[48]
	aAdd(aItem,{"D2_ALIQIRR",	SC6->C6_ALIQIRR})                         									//[49]
	aAdd(aItem,{"D2_COMISS",	SC6->C6_COMISS})                                      						//[50] Percentual de comissão sobre o produto.
	aAdd(aItem,{"D2_RGCOMIS",	SC6->C6_RGCOMIS})                                   						//[51] Percentual da Regra de Comissão sobre o produto
	aAdd(aItem,{"D2_VALICSN",	SmMoedaPV("C6_VALICSN")})                         									//[52] Valor do ICMS para empresa optantes pelo simples nacional
	aAdd(aItem,{"D2_BASICSN",	SmMoedaPV("C6_BASICSN")})                         									//[53] Base do ICMS para empresa optantes pelo simples nacional
	aAdd(aItem,{"D2_CSOSN ",	SC6->C6_CSOSN })                         									//[54] CSOSN
	aAdd(aItem,{"D2_PEDCLI",	SC6->C6_PEDCLI })                        									//[55] PEDCLI
	aAdd(aItem,{"D2_ITPEDCL",	SC6->C6_ITPEDCL })                         									//[56] ITPEDCL
	aAdd(aItem,{"D2_DRAWEX",	SC6->C6_DRAWEX })                                                               //[59] Drawback
	aAdd(aItem,{"D2_NUMPED",	SC6->C6_NUM })																//[57] Número do pedido de venda
	aAdd(aItem,{"D2_ITEMPV",	SC6->C6_ITEM })																//[58] Ítem do pedido de venda
	aAdd(aItem,{"D2_NFORI",		SC6->C6_NFORI})																//[26] doc origem
	aAdd(aItem,{"D2_SERIORI",	SC6->C6_SERIORI})															//[27] serie origem
	aAdd(aItem,{"D2_ITEMORI",	SC6->C6_ITEMORI})															//[28] item origem
	aAdd(aItem,{"D2_ORINFE",	SC6->C6_ORINFE})															//[29] Chave nfe manual

	nLen := Len(aItem)
	For nI := 1 To nLen
		//-------------------------------------------------------------------------
		// Neste For, preenche primeiramente os campos relacionados ao Lote,
		// para não apresentar problemas ao acionar gatilho da TES e quantidade
		//-------------------------------------------------------------------------
		If 	aItem[nI][1] $ "D2_CODPROD|D2_LOCAL|D2_LOTE|D2_DTVALID|D2_DTFABRI|D2_TES|D2_CODCAT" .And. ;
				oModel:CanSetValue(aItem[nI][1])

			If !(oModel:SetValue(aItem[nI][1], aItem[nI][2]) )
				// Caso a atribuição não possa ser feita, por algum motivo (validação, por exemplo)
				// o método SetValue retorna .F.
				aErro := oModel:GetErrorMessage()
				CondHelp(.T.,2,aErro[5],aErro[6], "")
				lRet    := .F.
				Exit
			EndIf
			
		EndIf
	Next
	// Obtemos a estrutura de dados do cabeçalho
	oStruct := oModel:GetStruct()
	aAux	:= oStruct:GetFields()
 
	For nI := 1 To nLen
		
		// Verifica se os campos passados existem na estrutura do cabeçalho
		If ( nPos := aScan( aAux, { |x| AllTrim( x[3] ) ==  AllTrim( aItem[nI][1] ) } ) ) > 0

			// È feita a atribuicao do dado aos campo do Model do cabeçalho
			If (SC5->C5_TIPO $ ("6|7") .And.;
					!(AllTrim(aItem[nI][1]) $ "D2_ITEM|D2_CODPROD|D2_DESCRI|D2_CODUM|D2_NFORI|D2_SERIORI|D2_ITEMORI|D2_IDENTB6|D2_TOTAL|D2_TES|D2_BRICMS|D2_ICMSRET")) .Or.;
					(SC5->C5_TIPO $ ("3|6|7") .And. aItem[nI][1]=="D2_PRCUNI")
				Loop
			EndIf
			
			//Desconto só deve ser aplicado após todos os itens estiverem completos
			//Para manter integridade do cálculo
			//If AllTrim(aItem[nI][1]) $ "D2_DESCONT|D2_VALDESC"
			//	Loop
			//EndIf

			If aItem[nI][1] $ "D2_OPER/D2_NFORI/D2_SERIORI/D2_ITEMORI"	//D2_NFORI/D2_SERIORI/D2_ITEMORI			
				oModel:LoadValue(aItem[nI][1], aItem[nI][2])
			Else
				If !(oModel:SetValue(aItem[nI][1], aItem[nI][2]) )
					
					// Caso a atribuição não possa ser feita, por algum motivo (validação, por exemplo)
					// o método SetValue retorna .F.
					aErro := oModel:GetErrorMessage()
					CondHelp(.T.,2,aErro[5],aErro[6], "")
					lRet    := .F.
					Exit
				EndIf				
			EndIf
			
		EndIf
	Next
	
	oModel := FwModelActive()
	
	If lRet
		AADD(aCabSf2, {"F2_TIPO", 		SC5->C5_TIPO})		//[1]
		AADD(aCabSf2, {"F2_PESSOA", 	SC5->C5_PESSOA})  	//[2]
		AADD(aCabSf2, {"FIN_COND", 		SC5->C5_COND})		//[3]
		AADD(aCabSf2, {"F2_TRANSP", 	SC5->C5_TRANSP})	//[4]
		AADD(aCabSf2, {"FIN_CODCAT", 	cCatFin})		//[5]
		AADD(aCabSf2, {"F2_TPFRETE", 	SC5->C5_TPFRETE})	//[6]
		AADD(aCabSf2, {"F2_QTDVOL", 	SC5->C5_QTDVOL})	//[7]
		AADD(aCabSf2, {"F2_PESBRUT", 	SC5->C5_PESBRUT})	//[8]
		AADD(aCabSf2, {"F2_PESLIQ", 	SC5->C5_PESLIQ})	//[9]
		AADD(aCabSf2, {"F2_VEND1", 		SC5->C5_VEND1})		//[13]
		AADD(aCabSf2, {"F2_COMIS1", 	SC5->C5_COMIS1})	//[12]
		AADD(aCabSf2, {"F2_TABELA", 	SC5->C5_TABELA})	//[15]
		AADD(aCabSf2, {"F2_MENNOTA", 	SC5->C5_MENNOTA})	//[16]
		AADD(aCabSf2, {"F2_ESPVOL", 	SC5->C5_ESPVOL})	//[17]
		AADD(aCabSf2, {"F2_MARCA", 		SC5->C5_MARCA})		//[18]
		AADD(aCabSf2, {"F2_PEDCLI", 	SC5->C5_PEDCLI})	//[19]
		AADD(aCabSf2, {"F2_ESPECIE", 	SC5->C5_ESPECIE})	//[23]
		AADD(aCabSf2, {"F2_LANPAD", 	SC5->C5_LANPAD})	//[24]
		AADD(aCabSf2, {"F2_MENPAD1", 	SC5->C5_MENPAD1})	//[25]
		AADD(aCabSf2, {"F2_MENPAD2", 	SC5->C5_MENPAD2})	//[26]
		AADD(aCabSf2, {"F2_MENPAD3", 	SC5->C5_MENPAD3})	//[27]
		AADD(aCabSf2, {"F2_MENPAD4", 	SC5->C5_MENPAD4})	//[28]
		AADD(aCabSf2, {"F2_MENPAD5",	SC5->C5_MENPAD5})	//[29]
		AADD(aCabSf2, {"F2_CODANTT", 	SC5->C5_CODANTT})	//[30]
		AADD(aCabSf2, {"F2_PLACA", 		SC5->C5_PLACA})		//[31]
		AADD(aCabSf2, {"F2_UFPLACA", 	SC5->C5_UFPLACA})	//[32]
		AADD(aCabSf2, {"F2_PEMISS1", 	SC5->C5_PEMISS1})	//[33]
		AADD(aCabSf2, {"F2_PBAIXA1", 	SC5->C5_PBAIXA1})	//[34]
		AADD(aCabSf2, {"F2_COMIS2", 	SC5->C5_COMIS2})	//[35]
		AADD(aCabSf2, {"F2_VEND2", 		SC5->C5_VEND2})		//[36]
		AADD(aCabSf2, {"F2_PEMISS2", 	SC5->C5_PEMISS2})	//[37]
		AADD(aCabSf2, {"F2_PBAIXA2", 	SC5->C5_PBAIXA2})	//[38]
		AADD(aCabSf2, {"F2_COMIS3", 	SC5->C5_COMIS3})	//[39]
		AADD(aCabSf2, {"F2_VEND3", 		SC5->C5_VEND3})		//[40]
		AADD(aCabSf2, {"F2_PEMISS3", 	SC5->C5_PEMISS3})	//[41]
		AADD(aCabSf2, {"F2_PBAIXA3", 	SC5->C5_PBAIXA3})	//[42]
		AADD(aCabSf2, {"DES_FRETE", 	SmMoedaPV("C5_FRETE")})		//[43]
		AADD(aCabSf2, {"DES_DESPES", 	SmMoedaPV("C5_DESPESA")})       //[44]
		AADD(aCabSf2, {"DES_VALDES", 	SmMoedaPV("C5_VALDESC")})       //[45]
		AADD(aCabSf2, {"F2_CONTSOC", 	SC5->C5_CONTSOC})   	//[46]
		AADD(aCabSf2, {"F2_COMCLI", 	SC5->C5_COMCLI})   	//[47] Percentual de comissão sobre o cliente.
		AADD(aCabSf2, {"F2_DTSAIDA", 	SC5->C5_DTSAIDA})   	//[48] Data da saída
		AADD(aCabSf2, {"F2_HRSAIDA", 	SC5->C5_HRSAIDA})   	//[49] Hora da saída
		AADD(aCabSf2, {"F2_MUNPRES", 	SC5->C5_MUNPRES})	//[50] Codigo do Municipio Prestacao
		AADD(aCabSf2, {"F2_DESCMUN", 	SC5->C5_DESCMUN})	//[51] Descricao do Municipio Prestacao
		AADD(aCabSf2, {"FIN_MOEDA", 	cMoeda})		//[52] Codigo da Moeda utilizada no pedido de venda
		AADD(aCabSf2, {"F2_UFEMB" , 	SC5->C5_UFEMB})		//[53] Uf de embarque
		AADD(aCabSf2, {"F2_XLOCEMB", 	SC5->C5_XLOCEMB})	//[54] Local de embarque
		AADD(aCabSf2, {"F2_DESCPES", 	POSICIONE("SA1",1,SC5->C5_PESSOA, "A1_NOME")})	//[55] Nome da Pessoa
		AADD(aCabSf2, {"F2_NUMVOL", 	SC5->C5_NUMVOL})	//[56] Numeração dos volumes transportados
		AADD(aCabSf2, {"F2_ENDALT", 	SC5->C5_ENDALT})	//[57] Endereço alternativo
		If !Empty(SC5->C5_UFDEST)
			AADD(aCabSf2, {"F2_EST", 		SC5->C5_UFDEST})	//[58] UF do destinatário (usado só com UF de ambulante)
		EndIf
		AADD(aCabSf2, {"F2_CODOBRA", 	SC5->C5_CODOBRA})	//[59] Código da obra
		AADD(aCabSf2, {"F2_CODART" , 	SC5->C5_CODART })	//[60] Cod Art
		AADD(aCabSf2, {"F2_INDPRES" , 	SC5->C5_INDPRES})	//[60] Indicação de presença do comprador.
		AADD(aCabSf2, {"F2_RECISS", 	SC5->C5_RECISS})	//[62] Recolhe ou não ISS
		
		// oModel:LoadValue("SF2MASTER", "F2_SERIE", cSerie)
		
		// Informa o folder DESCONTO/DESPESA/FRETE
		oAux    := oModel:GetModel( "SF2DESCON" )
		
		// Obtemos a estrutura de dados do cabeçalho
		oStruct := oAux:GetStruct()
		aAux	:= oStruct:GetFields()
		
		For nI := 1 To Len( aCabSf2 )
			
			// Verifica se os campos passados existem na estrutura do cabeçalho
			If ( nPos := aScan( aAux, { |x| AllTrim( x[3] ) ==  AllTrim( aCabSf2[nI][1] ) } ) ) > 0
				
				If aCabSf2[nI][1] == "DES_VALDES"
					//Desconto deve ser atribuído item a item após todos os itens serem lançados para evitar recálculos errados
					// È feita a atribuicao do dado aos campo do Model do cabeçalho
				ElseIf !(oModel:SetValue("SF2DESCON", aCabSf2[nI][1], aCabSf2[nI][2]) )
					
					// Caso a atribuição não possa ser feita, por algum motivo (validação, por exemplo)
					// o método SetValue retorna .F.
					aErro := oModel:GetErrorMessage()
					CondHelp(.T.,2,aErro[5],aErro[6], "")
					lRet    := .F.
					Exit
					
				EndIf
				
			EndIf
		Next
		
		// Instanciamos apenas a parte do modelo referente aos dados de cabeçalho
		oAux    := oModel:GetModel( "SF2MASTER" )
		
		// Obtemos a estrutura de dados do cabeçalho
		oStruct := oAux:GetStruct()
		aAux	:= oStruct:GetFields()
		
		If lRet
			For nI := 1 To Len( aCabSf2 )
				
				// Verifica se os campos passados existem na estrutura do cabeçalho
				If ( nPos := aScan( aAux, { |x| AllTrim( x[3] ) ==  AllTrim( aCabSf2[nI][1] ) } ) ) > 0
					
					// È feita a atribuicao do dado aos campo do Model do cabeçalho
					If AllTrim(aCabSf2[nI][1]) $ "F2_TIPO|F2_RECISS"
						If !(oModel:SetValue("SF2MASTER", aCabSf2[nI][1], aCabSf2[nI][2]) )
							// Caso a atribuição não possa ser feita, por algum motivo (validação, por exemplo)
							// o método LoadValue retorna .F.
							aErro := oModel:GetErrorMessage()
							CondHelp(.T.,2,aErro[5],aErro[6], "")
							lRet    := .F.
							Exit
							
						EndIf
					ElseIf AllTrim(aCabSf2[nI][1]) == "F2_VEND1"
						oModel:SetValue("SF2MASTER", aCabSf2[nI][1], aCabSf2[nI][2])
					Else
						oModel:LoadValue("SF2MASTER", aCabSf2[nI][1], aCabSf2[nI][2])
					EndIf
					
				EndIf
			Next
		EndIf
		// Informa o folder FINANCEIRO
		If lRet
			oAux    := oModel:GetModel( "SF2FINANC" )
			
			// Obtemos a estrutura de dados do cabeçalho
			oStruct := oAux:GetStruct()
			aAux	:= oStruct:GetFields()
			
			For nI := 1 To Len( aCabSf2 )
				
				// Verifica se os campos passados existem na estrutura do cabeçalho
				If ( nPos := aScan( aAux, { |x| AllTrim( x[3] ) ==  AllTrim( aCabSf2[nI][1] ) } ) ) > 0
					
					// È feita a atribuicao do dado aos campo do Model do cabeçalho
					If !(oModel:SetValue("SF2FINANC", aCabSf2[nI][1], aCabSf2[nI][2]) )
						
						// Caso a atribuição não possa ser feita, por algum motivo (validação, por exemplo)
						// o método SetValue retorna .F.
						aErro := oModel:GetErrorMessage()
						CondHelp(.T.,2,aErro[5],aErro[6], "")
						lRet    := .F.
						Exit
						
					EndIf
					
				EndIf
			Next
		EndIf
		
		If lRet
			//Processamento dos descontos item a item
			oAux := oModel:GetModel("SD2DETAIL")
			aCpoSD2 := oAux:aCols
			
			//Zera desconto total para evitar recalculos errados
			If oModel:GetValue("SF2DESCON", "DES_VALDES") != 0
				oModel:LoadValue("SF2DESCON", "DES_VALDES", 0)
				MaFisAlt("NF_DESCONTO", 0)
				A030Refresh()
			EndIf
			
			For nI := 1 To Len( aCpoSD2 )
				oAux:GoLine(nI)
				nJ := aScan(oAux:aHeader, {|e| e[2] == "D2_VALDESC" })
				If aCpoSD2[nI][nJ] > 0
					oAux:SetValue("D2_VALDESC", aCpoSD2[nI][nJ])
				EndIf
			Next nI
		EndIf
//TODO - Determinar como se fará para passar as condições de pagamento dos pedidos para a nota posteriormente
//		oAux    := oModel:GetModel( "SEADETAIL" )
//		oModel:GetModel( "SEADETAIL" ):SetNoInsertLine(.F.) //DesBloqueia a inserção de linha
//		oModel:GetModel( "SEADETAIL" ):SetNoDeleteLine(.F.) //DesBloqueia a exclusão de linha
		
//		If  Empty(aGrvParc) .And. SC5->C5_BASEDUP > 0 .AND. !oModel:GetValue("SF2MASTER", "F2_TIPO") $ "3/6/7" //Notas de Complemento
//			SC6->(dbSetOrder(1))
//			SC6->(SMSeek(xFilial("SC6")+SC5->C5_NUM))
//			While SC6->(!Eof()) .And. SC6->C6_FILIAL == xFilial("SC6") .And. ;
//					SC6->C6_NUM == SC5->C5_NUM
//				If !Empty(SC6->C6_DESCALC)
//					lDesCalc := .T.
//				EndIf
//				
//				SC6->(DbSkip())
//			EndDo
			
//			SEA->(dbSetOrder(1))
//			SEA->(SMSeek(xFilial("SEA")+SC5->C5_NUM))
//			//nVlTotal := oModel:GetValue("SF2TOTAIS", "TOT_PEDIDO")
//			nVlTotal := Round(MaFisRet(,"NF_BASEDUP"), 2)
//			nVlParc := nVlTotal/(oAux:Length()-1)
//			If !lRecVEnc
//				nBaseDup2 := XSELECT #SUM(EA_VALOR) FROM (TAB SEA ;
//					WHERE	EA_FILIAL == ?xFilial("SEA")? .And. ;
//					EA_NUM == ?SC5->C5_NUM?)
//			EndIf
//			nVlTotParc := 0
//			nI := 0
//			While SEA->(! EoF() .And.	SEA->EA_FILIAL == xFilial("SEA") .And. ;
//					SEA->EA_NUM == SC5->C5_NUM)
//				nI++
//				oAux:GoLine(nI)
//				While oAux:IsDeleted() .and. nI  <= oAux:Length()
//					nI++
//					oAux:GoLine(nI)
//				EndDo
//
//				// ao faturar multiplo parcial sempre realizar a atualização dos vencimentos das parcelas
//				If SC5->C5_REVENC == "2" .And. !lRecVEnc
//					If !(oModel:SetValue("SEADETAIL", "EA_VENCTO", SEA->EA_VENCTO) )
//						
//						// Caso a atribuição não possa ser feita, por algum motivo (validação, por exemplo)
//						// o método SetValue retorna .F.
//						ConOut("smvlditpv 6 ")
//						aErro := oModel:GetErrorMessage()
//						CondHelp(.T.,2,aErro[5],aErro[6], "")
//						lRet    := .F.
//						Exit
//						
//					EndIf
//				EndIf
//				
//				oModel:LoadValue("SEADETAIL", "EA_DESCRI", SEA->EA_DESCRI)
//				
//				// ao faturar multiplo parcial sempre realizar a atualização dos valores das parcelas
//				nVlTotParc += Round(nVlParc,nDcEA_VALOR)
//				If !lRecVEnc .And. (Empty(nBaseDup2) .Or. nBaseDup2 == nVlTotal) .And.;
//						!(oModel:SetValue("SEADETAIL", "EA_VALOR", If(!lDesCalc,SmMoedaPV("EA_VALOR", SEA->EA_VALOR),SmMoedaPV("EA_VALOR", nVlParc)) ))
//					// Caso a atribuição não possa ser feita, por algum motivo (validação, por exemplo)
//					// o método SetValue retorna .F.
//					ConOut("smvlditpv 7 ")
//					aErro := oModel:GetErrorMessage()
//					CondHelp(.T.,2,aErro[5],aErro[6], "")
//					lRet    := .F.
//					Exit
//				EndIf
//				
//				SEA->(dbSkip())
//			EndDo
			
//			If lDesCalc .And. (nVlTotal - nVlTotParc) <> 0
//				oAux:GoLine(oAux:Length())
//				If !lRecVEnc .And. !(oModel:SetValue("SEADETAIL", "EA_VALOR", SmMoedaPV("EA_VALOR",Round(nVlParc,nDcEA_VALOR) + (nVlTotal - nVlTotParc)) ))//SEA->EA_VALOR) )
//					// Caso a atribuição não possa ser feita, por algum motivo (validação, por exemplo)
//					// o método SetValue retorna .F.
//					ConOut("smvlditpv 8")
//					aErro := oModel:GetErrorMessage()
//					CondHelp(.T.,2,aErro[5],aErro[6], "")
//					lRet    := .F.
//				EndIf
//			EndIf
//			
//			If GetMV("MV_MOEDAPV") != 1 //Ajusta valor das parcelas conforme a conversão da moeda no PV
//				nBasedup := 0
//				oAux := oModel:GetModel("SD2DETAIL")
//				nLine := oAux:GetLine()
//				
//				For nI := 1 To oAux:GetQTDLine()
//					oAux:GoLine(nI)
//					If !oAux:IsDeleted()
//						nBasedup += oAux:GetValue("D2_BASEDUP")
//					EndIf
//				Next
//				
//				oAux:GoLine(nLine)
//				oAux := oModel:GetModel("SEADETAIL")
//				nLine := oAux:GetLine()
//				nParcelas := 0
//				
//				For nI := 1 To oAux:GetQTDLine()
//					oAux:GoLine(nI)
//					If !oAux:IsDeleted()
//						nParcelas += oAux:GetValue("EA_VALOR")
//					EndIf
//				Next
//				
//				nBasedup -= nParcelas
//				If nBasedup != 0
//					nFator := IIF(nBasedup < 0, -0.01, 0.01)
//					
//					For nI := 1 To oAux:GetQTDLine()
//						oAux:GoLine(nI)
//						If !oAux:IsDeleted()
//							oAux:SetValue("EA_VALOR", oAux:GetValue("EA_VALOR") + nFator)
//							nBaseDup -= nFator
//							If nBaseDup == 0
//								Exit
//							EndIf
//						EndIf
//					Next
//				EndIf
//				oAux:GoLine(nLine)
//			EndIf
//		ElseIf !Empty(aGrvParc)
//			
//			oAux:GoLine(1)
//			oAux:DeleteLine(, .T.)
//			
//			For nI:= oAux:GetQtdLine() To 2 STEP -1
//				oAux:GoLine(nI)
//				oAux:DeleteLine(.T., .T.)
//			Next nI
//			
//			For nI:= 1 To Len(aGrvParc)
//				oAux:AddLine()
//				cSEAIte := Soma1(cSEAIte, 2)
//				oAux:SetValue("EA_PARCELA", cSEAIte, .T.)
//				oAux:SetValue("EA_VENCTO", aGrvParc[nI][2], .T.)
//				oAux:SetValue("EA_VALOR", aGrvParc[nI][3], .T.)
//				oAux:SetValue("EA_CONDPAG", aGrvParc[nI][4], .T.)
//				If Len(aGrvparc[nI]) > 4
//					oAux:SetValue("EA_RDNUMPV", aGrvParc[nI][5], .T.)
//				EndIf
//				If Len(aGrvparc[nI]) > 5
//					oAux:SetValue("EA_RDDTCV", aGrvParc[nI][6], .T.)
//				EndIf
//				If Len(aGrvparc[nI]) > 6
//					oAux:SetValue("EA_RDNUMCV", aGrvParc[nI][7], .T.)
//				Endif
//				If Len(aGrvparc[nI]) > 7
//					oAux:SetValue("EA_RDAUT", aGrvParc[nI][8], .T.)
//				EndIf
//			Next
//		EndIf
//		oModel:GetModel( "SEADETAIL" ):SetNoInsertLine(.T.) //Bloqueia a inserção de linha
//		oModel:GetModel( "SEADETAIL" ):SetNoDeleteLine(.T.) //Bloqueia a exclusão de linha
	Endif
	
Endif

End Sequence

//RestAreas(aArea)

Return lRet


/*/{Protheus.doc} SmVldTesNF
Faz as validações para o TES informado na NFS

@author Claudio Donizete
@since 14/10/2015
@version 1.0 
/*/
Function SmVldTesNF(cTes)
Local lRet := .T.
Local aArea	   
Local aAreaSC6 

If IsInCallStack("SmNFSMVC") // Se estiver vindo de inclusão automatica
	aArea	   := GetArea()
	aAreaSC6 := SC6->(GetArea())

	oMdlActive := FwModelActive()
	// Valida se o produto pode ser alterado.
	If !Empty(oMdlActive:GetValue("SD2DETAIL", "D2_NUMPED"))
		SC6->(MsSeek(xFilial("SC6")+oMdlActive:GetValue("SD2DETAIL", "D2_NUMPED")+oMdlActive:GetValue("SD2DETAIL", "D2_ITEMPV")))
		If SC6->C6_TES <> cTes
			lRet := .F.
			Help(2,"DIFTES","Quando há pedido informado, o TES deve ser igual ao do pedido","Verifique o TES informado no pedido e na NF")
		Endif
	Endif
	SC6->(RestArea(aAreaSC6))
	RestArea(aArea)
		
EndIf

Return lRet

/*/{Protheus.doc} SmVldItOri
Faz as validações para o Item do documento Origem informado na NFS

@author Claudio Donizete
@since 20/10/2015
@version 1.0 
/*/
Function SmVldItOri(cAliasOri)
Local lRet := .T.
Local oMdlActive 
Local oModel	 
Local cDoc 		 
Local cSerie 	 
Local cItem 	 
Local aArea	   

Default cAliasOri := "SD2"

If !IsInCallStack({"aAddItens","A430Stok","A440Stok", "M4010FatN"})

	aArea	   := GetArea()
	
	oMdlActive := FwModelActive()
	
	If cAliasOri == "SD2"
		oModel	 := oMdlActive:GetModel("SD2DETAIL")
		cDoc 	 := oModel:GetValue("D2_NFORI")
		cSerie 	 := oModel:GetValue("D2_SERIORI") // M->D2_ITEMPV // FwFldGet("D2_ITEMPV") // oModel:GetValue("SD2DETAIL", "D2_ITEMPV")
		cItem 	 := oModel:GetValue("D2_ITEMORI") // M->D2_ITEMPV // FwFldGet("D2_ITEMPV") // oModel:GetValue("SD2DETAIL", "D2_ITEMPV")
		lRet := M4M030Orig(FwViewActive(), .T., cDoc, cSerie, cItem)
	Else
		oModel	 := oMdlActive:GetModel("SC6DETAIL")
		cDoc 	 := oModel:GetValue("C6_NFORI")
		cSerie 	 := oModel:GetValue("C6_SERIORI") // M->D2_ITEMPV // FwFldGet("D2_ITEMPV") // oModel:GetValue("SD2DETAIL", "D2_ITEMPV")
		cItem 	 := oModel:GetValue("C6_ITEMORI") // M->D2_ITEMPV // FwFldGet("D2_ITEMPV") // oModel:GetValue("SD2DETAIL", "D2_ITEMPV")
		lRet := M4M010Orig(FwViewActive(), .T., cDoc, cSerie, cItem)
	Endif	

	RestArea(aArea)

Endif	

Return lRet

Static Function SmIsSimulation()
Return Type("SIMULATION") == "L" .And. SIMULATION

Function SmNFSMonUpd()

If SmQueryString("MONITORUPDATE") == "1"
	SmAgLanNFE(.T.)
EndIf

Return

/*/{Protheus.doc} SmIteToFis
Preenche o item do smallxfis a partir do item indicado do model

@param oItem, object, objeto do item
@param nLine, integer, número da linha
@param cIte, character, nome da tabela de item

@author thiago.santos
@since 06/06/2017
@version 1.0 
/*/
Function SmIteToFis(oItem, nLine, cIte) 
Local aRelImp	 := MaFisRet(, "NF_RELIMP")
Local nY         := 0
	
MaFisIniLoad(nLine)
For ny := 1 To Len(aRelImp)
	If aRelImp[nY][1] == cIte
		MaFisLoad(aRelImp[nY][3], oItem:GetValue(aRelImp[nY][2], nLine), nLine)
	EndIf
Next ny
MaFisEndLoad(nLine, 2)

Return