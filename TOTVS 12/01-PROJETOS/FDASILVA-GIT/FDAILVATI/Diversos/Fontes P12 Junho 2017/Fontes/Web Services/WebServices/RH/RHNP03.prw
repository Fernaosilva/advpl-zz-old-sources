#INCLUDE "TOTVS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "RESTFUL.CH"

WSRESTFUL Payment DESCRIPTION "Retorna o resumo do Demonstrativo de Pagamento"

WSDATA WsNull 		As String Optional
WSDATA initView		As String Optional
WSDATA endView		As String Optional

WSMETHOD GET DESCRIPTION "Get do resumo do demonstrativo" WSSYNTAX "/payment/payments/{employeeId} | /payment/detail/{paymentId}|"

END	WSRESTFUL


WSMETHOD GET WSRECEIVE WsNull WSSERVICE Payment

Local cJson 	  := ''
Local cMatSRA	  := ''
Local cJsonObj    := "JsonObject():New()"
Local oItem		  := &cJsonObj
Local oItemDetail := &cJsonObj
Local nLenParms	  := Len(::aURLParms)
Local aMessages   := {}
Local aData		  := {}
Local aPaymentId  := {}
Local cBranchVld  := ""

Private cKeyId	  := ""

// - Parâmetros enviados pela URL - QueryString
DEFAULT Self:initView := ""
DEFAULT Self:endView  := ""

::SetHeader('Access-Control-Allow-Credentials' , "true")
cMatSRA    := GetRegisterHR(::GetHeader('Cookie'))
cBranchVld := GetBranch(::GetHeader('Cookie'))

If nLenParms == 2 .And. !Empty(::aURLParms[2]) .And. ::aURLParms[1] == "{payments}" .Or. ::aURLParms[1] == "payments"
	
	GetPayment(cMatSRA,cBranchVld,Self:initView,Self:endView,@aData,@aMessages,cJsonObj)
	
	If Len(aData) == 0
		Aadd(aMessages,EncodeUTF8("Recibo não encontrado neste período para este funcionário"))
	EndIf

ElseIf nLenParms == 2 .And. !Empty(::aURLParms[2]) .And. ::aURLParms[1] == "{detail}" .Or. ::aURLParms[1] == "detail"

	cKeyId := Self:aUrlParms[2]
	aPaymentId	:= StrTokArr(cKeyId, "|" )
	GetResume(cMatSRA,cBranchVld,Self:initView,Self:endView,@aData,@aMessages,cJsonObj,@oItemDetail,aPaymentId)
	
EndIf	

oItem["data"] 		:= Iif(Empty(aData),oItemDetail,aData)
oItem["length"] 	:= Iif(Empty(aData),1,Len(aData))
oItem["messages"] 	:= aMessages

cJson := FWJsonSerialize(oItem, .F., .F., .T.)
::SetResponse(cjson)

Return(.T.) 

/*/{Protheus.doc}GetPayment
- Função responsável por manipular e criar o JSON do RESUMO do demonstrativo de pagamento.
@author:	Matheus Bizutti
@since:		07/06/2017
/*/
Function GetPayment(cRegistration,cFilFun,initView,endView,aData,aMessages,cJsonObj)

Local oItem 	
Local cQuery		:= GetNextAlias()
Local aDados		:= {}
Local aVerbas		:= {}
Local oPayments 	:= Nil
Local nType			:= 0
Local aDateGMT		:= {}
Local cSRCBranch	:= ""
Local cSRDBranch	:= ""
Local nTamArray		:= 0
Local aTransf		:= {}
Local nIAux			:= 0
Local lTransfEmp	:= .F.
Local nPosTransf	:= 0
Local aTransAux		:= {}

Local aLibDemo := {	Val(getmv("MV_TCFDADT", NIL, "0")),;
						Val(getmv("MV_TCFDFOL", NIL, "0")),;
						Val(getmv("MV_TCFD131", NIL, "0")),;
						Val(getmv("MV_TCFD132", NIL, "0")),;
						Val(getmv("MV_TCFDEXT", NIL, "0"))	}
						
DEFAULT initView 		:= ""
DEFAULT endView  		:= ""	
DEFAULT cRegistration 	:= ""	
DEFAULT aData			:= {}
DEFAULT aMessages		:= {}		
DEFAULT cFilFun			:= FwCodFil()	
DEFAULT cJsonObj		:= "JsonObject():New()"

aAdd(aVerbas, fGetCalcRot('2')) // ADI
aAdd(aVerbas, fGetCalcRot('1')) // FOL
aAdd(aVerbas, fGetCalcRot('5')) // 131
aAdd(aVerbas, fGetCalcRot('6')) // 132
aAdd(aVerbas, fGetCalcRot('F')) // PLR
aAdd(aVerbas, fGetCalcRot('9')) // AUT

cSRCBranch := cSRDBranch := cFilFun

oPayments := &cJsonObj 

fTransfAll(@aTransf,,,.T.)
nTamArray	:= Len(aTransf)

// - Verifica se houve transferência apenas entre empresas e com troca de matrículas.
aEval( aTransf , { |x| If( x[1] != x[4] , ( lTransfEmp := .T. ) , NIL ) } )	

If lTransfEmp
	
	For nIAux := 1 To Len(aTransf)
		
		nPosTransf := aScan(aTransAux, {|x| x[1] == aTransf[nIAux][1]} )
		
		If ( nPosTransf > 0 )
			aAdd(aTransAux[nPosTransf],{aTransf[nIAux][8],aTransf[nIAux][9],aTransf[nIAux][12],aTransf[nIAux][4]})
		Else
			aAdd(aTransAux,{aTransf[nIAux][1],{aTransf[nIAux][8],aTransf[nIAux][9],aTransf[nIAux][12],aTransf[nIAux][4]}})
		EndIf
		
		If nIAux == Len(aTransf)
			nPosTransf := 0
			nPosTransf := aScan(aTransAux, {|x| x[1] == aTransf[nIAux][4]} )
			
			If ( nPosTransf > 0 )
				aAdd(aTransAux[nPosTransf],{aTransf[nIAux][10],aTransf[nIAux][11],aTransf[nIAux][12],aTransf[nIAux][4]})
			Else
				aAdd(aTransAux,{aTransf[nIAux][4],{aTransf[nIAux][10],aTransf[nIAux][11],aTransf[nIAux][12],aTransf[nIAux][4]}})
			EndIf
		
		EndIf
	Next nIAux
	
	TransfEmp(aTransAux,aVerbas,oPayments,cJsonObj,aData)

Else

	// - Obtém a Query
	DetailReceipts(@cQuery,nTamArray,aTransf,cSRCBranch,cRegistration,cSRDBranch,cFilFun,.T.,initView,endView,.T.)
	
	// - Setar o JSON.
	SetReceipts(cQuery,oPayments,cJsonObj,aData,aVerbas)
EndIf

(cQuery)->(dbCloseArea())

Return(Nil)

/*/{Protheus.doc}TransfEmp
- Função responsável por criar o corpo do JSON do resumo do demonstrativo de pagamento para funcionários com transferência entre empresas.
@author:	Matheus Bizutti
@since:		07/06/2017
/*/
Function TransfEmp(aTransAux,aVerbas,oPayments,cJsonObj,aData)

Local nCount 	:= 0
Local cSRCEmp	:= ""
Local cSRDEmp 	:= ""
Local cSRVEmp	:= ""

DEFAULT aTransAux	:= {}
DEFAULT aVerbas 	:= {}
DEFAULT cJsonObj	:= "JsonObject():New()"
DEFAULT oPayments	:= &cJsonObj
DEFAULT aData		:= {}

// - Percorrer as transfêrencias do funcionário.
For nCount := 1 To Len(aTransAux)
	
	/*******************************************************
	 - Efetua a montagem da query com os dados corretos.	
	********************************************************/
	If nCount > 1
		cQuery := ""
		cQuery := GetNextAlias()
	EndIf
	
	// - Empresa utilizada para a busca dos resultados.
	cSRCEmp := "%SRC"+aTransAux[nCount][1]+"0%"
	cSRDEmp := "%SRD"+aTransAux[nCount][1]+"0%"
	cSRVEmp := "%SRV"+aTransAux[nCount][1]+"0%"
	
	// Obtém a Query
	TransferDetails(@aTransAux,nCount,cSRCEmp,cSRDEmp,cSRVEmp,@cQuery)
	
	// - Monta o Json
	SetReceipts(@cQuery,oPayments,cJsonObj,@aData,aVerbas)
	
Next nCount

Return(Nil)

/*/{Protheus.doc}SetReceipts
- Função responsável por criar o corpo do JSON do resumo do demonstrativo de pagamento (data de pagamento, tipo e valor líquido)
@author:	Matheus Bizutti
@since:		07/06/2017
/*/
Function SetReceipts(cQuery,oPayments,cJsonObj,aData,aVerbas)

Local nType		:= 0
DEFAULT cJsonObj		:= "JsonObject():New()"
DEFAULT oPayments		:= &cJsonObj
DEFAULT aData			:= {}
DEFAULT cQuery			:= GetNextAlias()
DEFAULT aVerbas			:= {}

If !Empty(cQuery)	
	While !(cQuery)->(Eof())
		
		oPayments :=  				&cJsonObj 
		
		nType := aScan(aVerbas, {|aItemVerba| aItemVerba == (cQuery)->RC_ROTEIR } )
		oPayments["id"]			:= (cQuery)->FILIAL+"|"+(cQuery)->MATRICULA+"|"+(cQuery)->PROCESSO+"|"+(cQuery)->RC_ROTEIR+"|"+(cQuery)->RC_PERIODO+"|"+(cQuery)->RC_SEMANA+"|"+cValToChar((cQuery)->ARCHIVED)+"|"+cValToChar(nType)+"|"+(cQuery)->REFERENCEDATE
		
		aDateGMT				:= {}
		aDateGMT 				:= LocalToUTC( (cQuery)->DATAPAGTO, "00:00:00" )
		
		oPayments["paymentDate"]:= Substr(aDateGMT[1],1,4) + "-" + Substr(aDateGMT[1],5,2) + "-" + Substr(aDateGMT[1],7,2) + "T" + aDateGMT[2]
		
		aDateGMT				:= {}
		aDateGMT 				:= Iif(Empty((cQuery)->REFERENCEDATE),LocalToUTC( (cQuery)->DATAPAGTO, "00:00:00"  ),LocalToUTC( (cQuery)->REFERENCEDATE, "00:00:00"  ))
		
		oPayments["referenceDate"] := Substr(aDateGMT[1],1,4) + "-" + Substr(aDateGMT[1],5,2) + "-" + Substr(aDateGMT[1],7,2) + "T" + aDateGMT[2]
		
		oPayments["value"]		:= (cQuery)->RC_VALOR
		oPayments["type"]		:= Alltrim(EncodeUTF8(PosAlias("SRY", (cQuery)->RC_ROTEIR, (cQuery)->FILIAL, "RY_DESC")))
				
		/****************************************************************************
		
		 - No REST utilizaremos os QP´s para determinar a visualização dos recibos
		 - Portanto, não é necessário filtrar data de liberação.
		 - Apenas listar todos recibos, e deixar os Query Params tratar a situação.
		 
		If showPayment(cQuery,aLibDemo,nType)
			aadd(aData,oPayments)
		EndIf
		
		/*****************************************************************************/
		
		aAdd(aData, oPayments)
		oPayments := Nil
	
	(cQuery)->(dbSkip()) 
		
	EndDo
EndIf

Return(Nil)


/*/{Protheus.doc}GetResume
- Função responsável por criar o corpo do JSON de resumo do demonstrativo de pagamento
@author:	Matheus Bizutti
@since:		07/06/2017
/*/
Function GetResume(cMatSRA,cFilFun,initView,endView,aData,aMessages,cJsonObj,oItemDetail,aPaymentId)

Local PaymentReceipt 	:=  WSClassNew("TPaymentReceipts")
Local aEvents			:= {}
Local aSubTotals		:= {}

DEFAULT initView 		:= ""
DEFAULT endView  		:= ""	
DEFAULT cRegistration 	:= ""	
DEFAULT aData			:= {}
DEFAULT aMessages		:= {}		
DEFAULT cFilFun			:= FwCodFil()	
DEFAULT cJsonObj		:= "JsonObject():New()"
DEFAULT oItemDetail 	:= &cJsonObj
DEFAULT aPaymentId		:= {}

PaymentReceipt:FGTSBase					:= 0							//nBaseFgts
PaymentReceipt:MontlyFGTS				:= 0							//nFgts
PaymentReceipt:IRRFCalculationBasis		:= 0							//nBaseIr
PaymentReceipt:INSSSalaryContribution	:= 0
PaymentReceipt:Alimony					:= 0
PaymentReceipt:DiscountTotal			:= 0
PaymentReceipt:RevenueTotal				:= 0
PaymentReceipt:ReceivableNetValue		:= 0 
 
PaymentReceipt:Itens					:= {} 
If Len(aPaymentId) > 0
	fBuildItens(@PaymentReceipt, aPaymentId[1], aPaymentId[2], Val(Substr(aPaymentId[5],5,2)), Val(Substr(aPaymentId[5],1,4)), aPaymentId[6],Val(aPaymentId[8]), Iif(aPaymentId[7] == "1" ,.T.,.F.), Stod(aPaymentId[9]), cEmpAnt)
EndIf

PaymentReceipt:ReceivableNetValue		:= PaymentReceipt:RevenueTotal - PaymentReceipt:DiscountTotal

GetEvents(PaymentReceipt,@aEvents,cJsonObj)
GetSubTotals(PaymentReceipt,@aSubTotals,cJsonObj)

oItemDetail["id"] 		:= cKeyId //"D MG 01 |900001|00020|132|201712|1|2"
oItemDetail["events"]	:= aEvents
oItemDetail["subtotals"]:= aSubTotals

Return (Nil)

/*/{Protheus.doc}GetEvents
- Função responsável por criar o corpo do JSON dos eventos do demonstrativo de pagamento
@author:	Matheus Bizutti
@since:		07/06/2017
/*/
Static Function GetEvents(PaymentReceipt,aEvents,cJsonObj)

Local oItemEvents		:= Nil
Local nX				:= 0

Default aEvents			:= {}
Default PaymentReceipt 	:= WSClassNew("TPaymentReceipts")
Default cJsonObj		:= "JsonObject():New()" 

/****************************************************************
- Percorre os Itens do recibo de pagamento;
- e alimenta o Array aEvents utilizado na função GetResume para 
- gerar o JSON com a seguinte estrutura:
- @EXAMPLE:
	"events": [{
            "id": "112",
            "quantity": 30,
            "description": "SALARIO MENSALISTA  ",
            "value": 5000,
            "type": "proceeds"
        }
*****************************************************************/

For nX := 1 To Len(PaymentReceipt:Itens)
	
	oItemEvents					:= &cJsonObj
	
	oItemEvents["id"] 			:= PaymentReceipt:Itens[nX]:Code
	oItemEvents["description"] 	:= Alltrim(EncodeUTF8(PaymentReceipt:Itens[nX]:Description))
	oItemEvents["quantity"] 	:= PaymentReceipt:Itens[nX]:Reference
	oItemEvents["type"]			:= Iif(PaymentReceipt:Itens[nX]:Revenue > 0, "proceeds", "deduction")
	oItemEvents["value"]		:= Iif(PaymentReceipt:Itens[nX]:Revenue > 0, PaymentReceipt:Itens[nX]:Revenue, PaymentReceipt:Itens[nX]:Discount) 
	
	Aadd(aEvents,oItemEvents)
	
Next nX

Return(Nil)

/*/{Protheus.doc}GetSubTotals
- Função responsável por criar o corpo do JSON dos subtotais (subtotals) do demonstrativo de pagamento.
@author:	Matheus Bizutti
@since:		07/06/2017
/*/
Static Function GetSubTotals(PaymentReceipt,aSubTotals,cJsonObj)

Default aSubTotals		:= ""
Default PaymentReceipt 	:= WSClassNew("TPaymentReceipts")
Default cJsonObj		:= "JsonObject():New()"

/*********************************************************
- Cria os objetos JSON de subtotals:[{}]
- alimenta o Array aSubTotals passado por Referência
- e este array é utilizado na função GetResume
**********************************************************/
CreateTotal(PaymentReceipt:RevenueTotal,"Proventos","proceeds",@aSubTotals,cJsonObj) // - Proventos Totais
CreateTotal(PaymentReceipt:DiscountTotal,"Descontos","deductions",@aSubTotals,cJsonObj) // - Descontos Totais
CreateTotal(PaymentReceipt:ReceivableNetValue,EncodeUTF8("Líquido"),"net-value",@aSubTotals,cJsonObj) // - Total líquido a receber
CreateTotal(PaymentReceipt:FGTSBase,"Base de FGTS","tax-base",@aSubTotals,cJsonObj) // - Base FGTS
CreateTotal(PaymentReceipt:MontlyFGTS,EncodeUTF8("FGTS do mês"),"starred",@aSubTotals,cJsonObj) // - FGTS do mês
CreateTotal(PaymentReceipt:INSSSalaryContribution,"Base de INSS","tax-base",@aSubTotals,cJsonObj) // - Base de INSS
CreateTotal(PaymentReceipt:IRRFCalculationBasis,"Base de IRRF","tax-base",@aSubTotals,cJsonObj) // -Base de IRRF

Return(Nil)

/*/{Protheus.doc}CreateTotal
- Função responsável por alimentar o array aSubTotals, que contém a estrutura dos subtotais (subtotals) do demonstrativo de pagamento
@author:	Matheus Bizutti
@since:		07/06/2017
/*/
Static Function CreateTotal(nValue,cDescription,cType,aSubTotals,cJsonObj)

Local oItemSubTotals := Nil

Default nValue 		 := 0
Default cDescription := ""
Default cType		 := ""
Default cJsonObj	 := "JsonObject():New()"
Default aSubTotals	 := {}

oItemSubTotals := &cJsonObj

/*******************************************************************************************
- Cria o objeto JSON com a estrutura:
- @EXAMPLE:
	"subtotals": [
		{
			"description": "total de proventos",
			"value": 1200,
			"type": proceeds // - proceeds deductions net-value others tax-base starred
		}
	]
********************************************************************************************/
oItemSubTotals["description"] 	:= cDescription
oItemSubtotals["value"] 		:= nValue
oItemSubTotals["type"]			:= cType

Aadd(aSubTotals, oItemSubTotals)

Return(Nil)


Static Function ShowPayment(cQuery,aLibDemo,nType)
Local dPagto
Local lMostraRec := .F.
Local dDataLib	:=	CtoD('')
Local dDataPag	:=	CtoD('')
Local nDifData	:=	0

DEFAULT cQuery	:= ""
DEFAULT aLibDemo:= {}
DEFAULT nType	:= 0

	RCH->(dbSetOrder(1))
	If RCH->(dbSeek(xFilial('RCH', SRA->RA_FILIAL)+SRA->RA_PROCES+(cQuery)->(RC_PERIODO+RC_SEMANA+RC_ROTEIR))) //RCH_FILIAL, RCH_PER, RCH_NUMPAG, RCH_PROCES, RCH_ROTEIR, RCH_DTINI, RCH_DTFIM, RCH_MODULO, R_E_C_D_E_L
		If !Empty(RCH->RCH_DTPAGO)
			dPagto := RCH->RCH_DTPAGO
		Else
			dPagto := StoD((cQuery)->RC_PERIODO+'01')
		EndIf
	Else
		dPagto := StoD((cQuery)->RC_PERIODO+'01')
	EndIf
	
	lMostraRec	:=	.F.
	If ( nType == 2 )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Trata o parametro "MV_TCFDFOL" como excecao, pois este parametro indica a quantidade de dias para liberacao ³
		//³do demonstrativo. Os demais parametros, indicam a data inicial de liberacao.                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ( aLibDemo[nType] < 0 )
			lMostraRec	:=	dDataBase - dPagto >= aLibDemo[nType]
		Else
			lMostraRec	:=	dDataBase >= dPagto + aLibDemo[nType]
		EndIf
	Else
		If nType > 0
			dDataLib	:=	STOD( MesAno(dPagto ) + STRZERO(aLibDemo[nType] , 2) )
			dDataPag	:=	dPagto
			nDifData	:=	dDataPag - dDataLib
			
			If ( nDifData <= 0 )
				dDataLib	:= dDataPag + nDifData
			Else
				If ( dDataPag >= dDataLib )
					nDifData	:=	dDataPag - dDataLib
					If ( nDifData > 0 )
						dDataLib	:=	dDataPag + nDifData
					Else
						dDataLib	:=	( dDataLib + nDifData ) - 1
					EndIf
				Else
					dDataLib	:=	( dDataLib - nDifData ) + 1
				EndIf
				
			EndIf
			
			dDataLib	:= STOD( MesAno(dDataLib) + STRZERO(aLibDemo[nType] , 2)  )
			lMostraRec	:= ( dDataBase  >= dDataLib )
		EndIf
	EndIf
Return lMostraRec
