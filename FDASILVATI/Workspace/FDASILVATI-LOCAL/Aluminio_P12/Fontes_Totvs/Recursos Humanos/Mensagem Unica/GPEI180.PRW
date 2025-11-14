#Include "Protheus.ch"
#Include "FWADAPTEREAI.CH"

#Define	cEol	Chr(13)+Chr(10)
//-------------------------------------------------------------------
/*/{Protheus.doc} GPEI010
Funcao de integracao com o adapter EAI para envio e recebimento da
transferência de funcionários utilizando o conceito de mensagem unica.

@param   cXML          Variavel com conteudo xml para envio/recebimento.
@param   nTypeTrans    Tipo de transacao. (Envio/Recebimento)
@param   cTypeMessage  Tipo de mensagem. (Business Type, WhoIs, etc)

@author  Rafael Almeida
@version P11
@since   23/01/2014
@return  aRet - Array contendo o resultado da execucao e a mensagem Xml de retorno.
aRet[1] - (boolean) Indica o resultado da execução da função
aRet[2] - (caracter) Mensagem Xml para envio

@obs     O método irá retornar um objeto do tipo TOTVSBusinessEvent caso
o tipo da mensagem seja EAI_BUSINESS_EVENT ou um tipo
TOTVSBusinessRequest caso a mensagem seja do tipo TOTVSBusinessRequest.
O tipo da classe pode ser definido com a função EAI_BUSINESS_REQUEST.
/*/
//-------------------------------------------------------------------
Function GPEI180(cXML,nTypeTrans,cTypeMessage)
	Local lRet			:= .T.
	Local lLog			:= FindFunction("AdpLogEAI")
	Local cXmlRet		:= ""
	/*DADOS DA ORIGEM DO FUNCIONÁRIO*/
	Local cEmpOrigem	:= ""
	Local cFilOrigem	:= ""
	Local cMatOrigem	:= ""
	/*DADOS DO DESTINO DO FUNCIONÁRIO*/
	Local cEmpDestino 	:= ""
	Local cFilialDestino := ""
	Local cMatDestino 	:= ""
	Local cDeptDestino 	:= ""
	Local cCCDestino 	:= ""



	If lLog
		AdpLogEAI(1, "GPEI180", nTypeTrans, cTypeMessage, cXML)
	EndIf

	If nTypeTrans == TRANS_SEND

		__cSvEmpAnt	:= IIF(Type("__cSvEmpAnt")=="U",cEmpAnt,__cSvEmpAnt)
		cFilDe			:= IIF(Type("cFilDe")=="U"		,cFilAnt,cFilDe)
		cMatDe			:= IIF(Type("cMatDe")=="U"		,SRA->RA_MAT,cMatDe)
		cEmpAte		:= IIF(Type("cEmpAte")=="U"		,"",cEmpAte)
		cFilAte		:= IIF(Type("cFilAte")=="U"		,"",cFilAte)
		cMatAte		:= IIF(Type("cMatAte")=="U"		,"",cMatAte)
		cDptoAte		:= IIF(Type("cDptoAte")=="U"	,"",cDptoAte)
		cCCuAte		:= IIF(Type("cCCuAte")=="U"		,"",cCCuAte)
	
		cEmpOrigem	:= __cSvEmpAnt
	
		/*DADOS DA ORIGEM DO FUNCIONÁRIO*/
		cFilOrigem	:= cFilDe
		cMatOrigem	:= cMatDe
	
		/*DADOS DO DESTINO DO FUNCIONÁRIO*/
		cEmpDestino 	:= cEmpAte
		cFilialDestino:= cFilAte
		cMatDestino 	:= cMatAte
		cDeptDestino 	:= cDptoAte
		cCCDestino 	:= cCCuAte

		cXmlRet := '<BusinessContent>'+cEol
		cXmlRet += '  <EmployeeBranchTranferring>'+cEol
		
		/*ORIGEM*/
		cXmlRet += '      <EmployeeTransferring>'+cEol		
		cXmlRet += GetClosedTag('CompanyId',cEmpOrigem)		
		cXmlRet += GetClosedTag('BranchId',cFilOrigem)		
		cXmlRet += GetClosedTag('CompanyInternalId',cEmpOrigem+"|"+cFilOrigem)		
		cXmlRet += GetClosedTag('EmployeeInternalId',cEmpOrigem +'|'+ cFilOrigem + '|' + AllTrim(cMatOrigem))		
		cXmlRet += GetClosedTag('Code',AllTrim(cMatOrigem))
		cXmlRet += '      </EmployeeTransferring>'+cEol
		
		/*DESTINO*/
		cXmlRet += '      <EmployeeTransfered>'+cEol		
		cXmlRet += GetClosedTag('CompanyId',cEmpDestino)		
		cXmlRet += GetClosedTag('CompanyInternalId',cEmpDestino+"|"+cFilialDestino)		
		cXmlRet += GetClosedTag('BranchId',cFilialDestino)		
		cXmlRet += GetClosedTag('EmployeeInternalId',cEmpDestino+'|'+ cFilialDestino +'|'+ AllTrim(cMatDestino))
		cXmlRet += GetClosedTag('Code',AllTrim(cMatDestino))		
		cXmlRet += GetClosedTag('DepartamentCode',cDeptDestino)
		cXmlRet += GetClosedTag('DepartamentInternalId',cEmpDestino+'|'+cFilialDestino+'|'+cDeptDestino)		
		cXmlRet += GetClosedTag('CostCenterCode',cCCDestino)		
		cXmlRet += GetClosedTag('CostCenterInternalId',cEmpDestino+'|'+cFilialDestino+'|'+cCCDestino)		
		cXmlRet += GetClosedTag('TransferDate',Transform(dtos(dDataTra), "@R 9999-99-99"))		
		cXmlRet += '      </EmployeeTransfered>'+cEol
		
		cXmlRet += '    </EmployeeBranchTranferring>'+cEol
		cXmlRet += '</BusinessContent>'
	ElseIf(nTypeTrans == TRANS_RECEIVE)
	
		Do Case
			Case (cTypeMessage == EAI_MESSAGE_WHOIS)
				lRet := .T.
				cXMLRet := '1.000'
			Case (cTypeMessage == EAI_MESSAGE_RESPONSE)
				//TODO:
			Case (cTypeMessage == EAI_MESSAGE_BUSINESS)
				lRet := .F.							
		EndCase
	
	EndIf

	If lLog
		AdpLogEAI(5, "GPEI180", cXMLRet, lRet)
	EndIf

Return {lRet, EncodeUTF8(cXMLRet)}

Static Function GetClosedTag(cTag,cValue)	
	Local cResult := ''	
	cResult := '<'+ cTag + '>'
	cResult += cValue
	cResult += '</'+ cTag + '>'
	cResult += cEol 
Return(cResult)

