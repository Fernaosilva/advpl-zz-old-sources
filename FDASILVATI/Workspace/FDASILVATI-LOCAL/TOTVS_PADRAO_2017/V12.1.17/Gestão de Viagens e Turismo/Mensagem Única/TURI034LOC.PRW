#Include 'Protheus.ch'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWADAPTEREAI.CH"
#INCLUDE 'TURI034LOC.CH'

//-----------------------------------------------------------------------------------------
/*/{Protheus.doc} TURI034LOC

Função de integração de localizador de Item de Venda (RV)
Mensagem única do tipo Request - 

@sample	TURI034LOC(cXml, cTypeTrans, cTypeMessage)
@param		cXml - O XML recebido pelo EAI Protheus
			cType - Tipo de transação
				0 - para mensagem sendo recebida (DEFINE TRANS_RECEIVE)
				1 - para mensagem sendo enviada (DEFINE TRANS_SEND) 
			cTypeMessage - Tipo da mensagem do EAI
				20 - Business Message (DEFINE EAI_MESSAGE_BUSINESS)
				21 - Response Message (DEFINE EAI_MESSAGE_RESPONSE)
				22 - Receipt Message (DEFINE EAI_MESSAGE_RECEIPT)
				23 - WhoIs Message (DEFINE EAI_MESSAGE_WHOIS)
@return	lRet - Variável lógica, indicando se o processamento foi executado com sucesso (.T.) ou não (.F.) 
			cXMLRet - String com o XML de retorno
			cMsgUnica - String com o nome da Mensagem Unica
@author 	Jacomo Lisa
@since		05/04/2016
@version 	P12
/*/
//-----------------------------------------------------------------------------------------
STATIC FUNCTION IntegDef( cXml, nTypeTrans, cTypeMessage ) 
	Local aRet := {}
	aRet:= TURI034LOC( cXml, nTypeTrans, cTypeMessage )
Return aRet


Function TURI034LOC(cXml, nTypeTrans, cTypeMessage)
Local lRet			:= .T.
Local cXMLRet		:= "" 
Local cXmlItem	:= ""
Local cMsgUnica	:= "SaleItemFinder" 
Local oXML			:= tXMLManager():New()
Local cBusiCont	:= '/TOTVSMessage/BusinessMessage/BusinessContent'

Local cMarca		:= ""
Local cCliente	:= ""
Local cCliLoja	:= ""
Local cSegNeg		:= ""
Local aMessages	:= {}
Local aDados		:= {}
Local cProd		:= ""	
Local cPForne		:= ""
Local cPForLj		:= ""
Local cRForne		:= ""
Local cRForLj		:= ""
Local cExtProd	:= ""
Local cExtPForn	:= ""
Local cExtRForn	:= ""
Local cDoc			:= ""
Local nX			:= 0

Do Case
	Case nTypeTrans == TRANS_RECEIVE .And. oXML:Parse(cXml)
		Do Case
			Case (cTypeMessage == EAI_MESSAGE_WHOIS)//whois 
				cXmlRet := '1.000'
			Case (cTypeMessage == EAI_MESSAGE_BUSINESS) 
				cMsgUnica	:= AllTrim(oXml:XPathGetNodeValue('/TOTVSMessage/BusinessMessage/BusinessRequest/Operation'))
				cMarca		:= oXml:xPathGetAtt('/TOTVSMessage/MessageInformation/Product', 'name')
				
				cDoc		:= PADR(AllTrim(oXml:XPathGetNodeValue(cBusiCont + '/ProcessNumber')),TamSx3('G3Q_DOC'	)[1] )
				cExtProd	:= AllTrim(oXml:XPathGetNodeValue(cBusiCont + '/ItemInternalId'))
				cSegNeg	:= AllTrim(oXml:XPathGetNodeValue(cBusiCont + '/TradingProcess'))
				cExtCli	:= AllTrim(oXml:XPathGetNodeValue(cBusiCont + '/CustomerInternalId'))
				cExtPForn	:= AllTrim(oXml:XPathGetNodeValue(cBusiCont + '/ProductVendorInternalId'))
				cExtRForn	:= AllTrim(oXml:XPathGetNodeValue(cBusiCont + '/ReportVendorInternalId'))
				
				cProd		:= PadR(AllTrim(TURXRetId(cMarca,'SB1','B1_COD'	,cExtProd	,Nil,3)),TamSx3('B1_COD'	)[1])
				
				cCliente	:= PadR(AllTrim(TURXRetId(cMarca,'SA1','A1_COD'	,cExtCli	,Nil,3)),TamSx3('A1_COD'	)[1])
				cCliLoja	:= PadR(AllTrim(TURXRetId(cMarca,'SA1','A1_COD'	,cExtCli	,Nil,4)),TamSx3('A1_LOJA')[1])
				
				cPForne	:= PadR(AllTrim(TURXRetId(cMarca,'SA2','A2_COD'	,cExtPForn	,Nil,3)),TamSx3('A2_COD'	)[1])
				cPForLj	:= PadR(AllTrim(TURXRetId(cMarca,'SA2','A2_COD'	,cExtPForn	,Nil,4)),TamSx3('A2_LOJA')[1])
				
				cRForne	:= PadR(AllTrim(TURXRetId(cMarca,'SA2','A2_COD'	,cExtRForn	,Nil,3)),TamSx3('A2_COD'	)[1])
				cRForLj	:= PadR(AllTrim(TURXRetId(cMarca,'SA2','A2_COD'	,cExtRForn	,Nil,4)),TamSx3('A2_LOJA')[1])
				
				dbSelectArea('SA1')
				dbSelectArea('SA2')
				If !Empty(cPForne+cPForLj) .AND. !SA2->(ExistCpo('SA2',cPForne+cPForLj))
					aAdd( aMessages, {STR0002+STR0001, 1, STR0002 } )//"Fornecedor do Produto"##" não encontrado ou não informado"
				Endif
				If !Empty(cRForne+cRForLj) .AND. !SA2->(ExistCpo('SA2',cRForne+cRForLj))
					aAdd( aMessages, {STR0003+STR0001, 1, STR0003 } )//"Fornecedor de Reporte"##" não encontrado ou não informado"
				Endif
				If !Empty(cCliente+cCliLoja) .AND. !SA1->(ExistCpo('SA1',cCliente+cCliLoja))
					aAdd( aMessages, {STR0008+STR0001, 1, STR0008 } )//"Cliente"##" não encontrado ou não informado"
				Endif
				If Empty(cProd) .or. !SB1->(ExistCpo('SB1',cProd))
					aAdd( aMessages, {STR0004+STR0001, 1, STR0004 } )//'Produto'##" não encontrado ou não informado"
				Endif
				If Empty(cSegNeg)
					aAdd( aMessages, {STR0005+STR0001, 1, STR0005 } )//"Segmento"##" não encontrado ou não informado"
				Endif
				If Empty(cDoc)
					aAdd( aMessages, {STR0006+STR0001, 1, STR0006 } )//"Documento"##" não encontrado ou não informado"
				Endif
				
				
				If Len(aMessages) == 0
					lFound := Len(aDados	:= TI034Qry(cPForne,cPForLj,cRForne,cRForLj,cProd,cSegNeg,cDoc,cCliente,cCliLoja )) > 0
					//Achou? (sim/não) 
					cXmlRet += '<Found>' + If(lFound, 'Yes','No') +'</Found>'
					If lFound
						For nX := 1 To Len(aDados)
							cXmlItem += '<SalesInformation>'
							cXmlItem +=		'<CustomerCode>'+aDados[nX,1]+'</CustomerCode>'//Cliente e Loja
							cXmlItem +=		'<CustomerInternalId>'+aDados[nX,2]+'</CustomerInternalId>'//InternalId do Cliente e Loja
							cXmlItem +=		'<SaleRegistryCode>'+ aDados[nX,3] +'</SaleRegistryCode>'//Número do R.V.
							cXmlItem +=		'<SaleRegistryInternalId>'+aDados[nX,4]+'</SaleRegistryInternalId>'//InternalId do RV
							cXmlItem +=		'<SaleItemCode>'+ aDados[nX,5] +'</SaleItemCode>'//Item de Venda+Sequencia
							cXmlItem +=		'<SaleItemInternalId>'+aDados[nX,6]+'</SaleItemInternalId>'//InternalID do IV
							If ExistBlock("T034LOCXML")
								cXmlPERet := ExecBlock("T034LOCXML",.F.,.F.,{cXMLRet,aDados,nX})
								If ValType(cXmlPERet) == "C"
									cXmlItem +=cXmlPERet
								EndIf
							EndIf
							cXmlItem += '</SalesInformation>'
						Next
					Endif
					If !Empty(cXmlItem)
						cXmlRet += '<ListOfSaleInformation>'+cXmlItem+'</ListOfSaleInformation>'
					Endif
				Endif
				
		EndCase
	OtherWise
		aAdd( aMessages, { STR0007, 1, 'parse' } )//'A integração não foi bem sucedida.'
		lRet := .F.
EndCase

If Len(aMessages) > 0 
	lRet		:= .F.
	cXmlRet	:= FWEAILOfMessages( aMessages ) 
Endif
Return { lRet, cXmlRet, cMsgUnica}

Static Function TI034Qry(cPForne,cPForLj,cRForne,cRForLj,cProd,cSegNeg,cDoc,cCliente,cCliLoja)
Local aArea		:= GetArea()
Local cAliasQry	:= GetNextAlias()
Local aDados		:= {}
Local aRet			:= {}
Local cQry			:= ''
Local cCli			:= ""
Local cCliLj		:= ""
Local cRv			:= ""
Local cIv			:= ""
Local cIvSeq		:= ""

If !Empty(cPForne) .or. !Empty(cPForLj)  
	cQry	+= " G3R.G3R_FORNEC = '" +cPForne + "' AND G3R.G3R_LOJA = '"+ cPForLj+ "' AND "
Endif

If !Empty(cRForne) .or. !Empty(cRForLj)  
	cQry	+= " G3R.G3R_FORREP = '" +cRForne + "' AND G3R.G3R_LOJREP = '"+ cRForLj+ "' AND "
Endif

If !Empty(cCliente) .or. !Empty(cCliLoja)  
	cQry	+= " G3P.G3P_CLIENT = '" +cCliente + "' AND G3P.G3P_LOJA = '"+ cCliLoja+ "' AND "
Endif

cQry := "%"+cQry+"%"
BeginSql Alias cAliasQry
	SELECT G3P_CLIENT,G3P_LOJA,G3P_NUMID,G3Q_IDITEM,G3Q_NUMSEQ,G3P_FILIAL 
	FROM %Table:G3P% G3P
		INNER JOIN %Table:G3Q% G3Q 
			ON	G3Q.G3Q_FILIAL	= G3P.G3P_FILIAL	AND
				G3Q.G3Q_NUMID		= G3P.G3P_NUMID	AND 
				G3Q.%NotDel%
		INNER JOIN %Table:G3R% G3R
			ON 	G3R.G3R_FILIAL	= G3Q.G3Q_FILIAL	AND	
				G3R.G3R_NUMID		= G3Q.G3Q_NUMID	AND
				G3R.G3R_IDITEM	= G3Q.G3Q_IDITEM	AND
				G3R.G3R_NUMSEQ	= G3Q.G3Q_NUMSEQ	AND
				G3R.%NotDel%
	Where 
		G3R.G3R_PROD		= %Exp:cProd%		AND
		G3P.G3P_SEGNEG	= %Exp:cSegNeg%	AND
		G3Q.G3Q_DOC		= %Exp:cDoc%		AND 
		%Exp:cQry%
		G3P.%NotDel%
	Order By G3Q_IDITEM,G3Q_NUMSEQ 
EndSql

If (cAliasQry)->(!EOF()) .and. (cAliasQry)->(!BOF())
	(cAliasQry)->(DbGoTop())
	Do While (cAliasQry)->(!EOF())
		cFil	:= (cAliasQry)->G3P_FILIAL
		cCli	:= (cAliasQry)->G3P_CLIENT
		cCliLj	:= (cAliasQry)->G3P_LOJA
		cRv		:= Alltrim((cAliasQry)->G3P_NUMID)
		cIv		:= Alltrim((cAliasQry)->G3Q_IDITEM)
		cIvSeq	:= Alltrim((cAliasQry)->G3Q_NUMSEQ)
		
		aDados := {}
		aAdd(aDados,Alltrim(cCli)+"|"+Alltrim(cCliLj))				//CustomerCode
		aAdd(aDados,IntCliExt(,, cCli, cCliLj)[2])						//CustomerInternalId
		aAdd(aDados,cRv)													//SaleRegistryCode
		aAdd(aDados,TurXMakeId(cRv,"G3P",,cFil))						//SaleRegistryInternalId
		aAdd(aDados,cIv+"|"+cIvSeq)										//SaleItemCode
		aAdd(aDados,TurXMakeId(cRv+"|"+cIv+"|"+cIvSeq,"G3Q",,cFil))	//SaleItemInternalId
		aAdd(aRet,aDados) 
		(cAliasQry)->(DbSkip())
	Enddo
	
EndIf

(cAliasQry)->( DbCloseArea() )

RestArea( aArea )

Return aRet