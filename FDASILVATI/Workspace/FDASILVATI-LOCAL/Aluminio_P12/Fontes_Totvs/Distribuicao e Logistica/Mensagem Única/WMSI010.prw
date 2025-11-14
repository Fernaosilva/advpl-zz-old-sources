#INCLUDE "PROTHEUS.CH"                
#INCLUDE "FWADAPTEREAI.CH"
#INCLUDE "WMSI010.CH"

//==========================================================================================
/*/{Protheus.doc} WMSI010(cXml, cTypeTrans, cTypeMessage)

FUNÇÃO DE ENVIO - CADASTRO DE UNITIZADORES/UNITIZADORES ANALITICOS
@class
@author Fanny Mieko Suzuki
@version    1.0
@since      08/12/14
@return     lRet, cXMLRet //lRet e o arquivo xml gerado
@Param      
@sample
/*/
//==========================================================================================

Function WMSI010(cXml, nTypeTrans, cTypeMessage)

Local cXMLRet		:= ""				// Recebe o XML de Retorno
Local cQuery		:= ""				// Recebe a Query
Local cError		:= ""				// Recebe se houve erro
Local cWarning 		:= ""				// Recebe se houve aviso
Local cAliasDCO		:= GetNextAlias()	// Recebe o proximo alias disponivel para a tabela DCO
Local cEvent 		:= "upsert"			// Recebe o evento do XML
Local nI			:= 0 				// Recebe o Contador
Local aArea  		:= GetArea()		// Recebe a Area ativa
Local cCodUni		:= DC1->DC1_CODUNI	// Recebe o Codigo do Unitizador posicionado
Local cDesUni		:= DC1->DC1_DESUNI	// Recebe a Descrição do unitiador Posicionado
Local lRet     		:= .T.				// Recebe o Retorno logico
Local aUniAna		:= {}				// Recebe o Acols dos unitizadores

Private oXmlDlg	:= Nil					// Recebe o XML parceado

//==========================================================================================
// ENVIO DE REGISTRO DE UNITIZADOR
//==========================================================================================    

If nTypeTrans == TRANS_SEND
	
	// VERIfICA SE É UMA INCLUSÃO / ALTERAÇÃO / DELEÇÃO
	If !Inclui .And. !Altera 
		cEvent := "delete"
	EndIf   
		
	// MONTA CABEÇALHO 
 	cXMLRet := "<BusinessEvent>"
	cXMLRet +=		"<Entity>TRANSPORTERS</Entity>"  //"TRANPORTERS"
	cXMLRet +=    "<Event>" + cEvent + "</Event>"
	cXMLRet += "</BusinessEvent>"
	cXMLRet += "<BusinessContent>"
 	cXMLRet +=     "<ListOfItems>"
	
   If Type("aCols") <> "U"    
		aUniAna := aCols
	   					   
		If Len(aUniAna)> 0 
			For nI := 1 To Len(aUniAna)
				cXMLRet += "<Item>" 
				cXMLRet += 	"<TranporterCode>" + cCodUni + "</TranporterCode>"
	 			cXMLRet +=    "<AnalyticalTranporter>" + aUniana[nI][1] + "</AnalyticalTranporter>"
	 			cXMLRet +=    "<TranporterDescription>" + cDesUni + "</TranporterDescription>"
	 			cXMLRet += "</Item>"
			Next nI
		Else
			lRet := .F.
		EndIf
	Else
		cQuery := " SELECT "                       
    	cQuery += " DCO_UNITIZ, DCO_CODANA "           
    	cQuery += " FROM " + RetSqlName("DCO") + " DCO "
    	cQuery += " WHERE DCO.DCO_FILIAL = '" + xFilial("DCO") + "' "
		cQuery += " AND DCO.DCO_UNITIZ = '" + cCodUni + "' "
				
		cQuery :=  ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGenQry( ,,cQuery ),cAliasDCO,.F.,.T. )

 		//dbSelectArea(cAlias)
		
		// VERIfICA SE ALGUMA VARIAVEL ESTA VAZIA / PASSA INFORMAÇÃO DO SELECT
		If (cAliasDCO)->(!Eof())
			While (cAliasDCO)->(!Eof())
				cXMLRet += "<Item>" 
				cXMLRet += 	"<TranporterCode>" + cCodUni + "</TranporterCode>"
	 			cXMLRet +=    "<AnalyticalTranporter>" + (cAliasDCO)->DCO_CODANA + "</AnalyticalTranporter>"
	 			cXMLRet +=    "<TranporterDescription>" + cDesUni + "</TranporterDescription>"
	 			cXMLRet += "</Item>"
    			(cAliasDCO)->(dbSkip())
			EndDo
		Else
			lRet := .F.
		EndIf
		(cAliasDCO)->(dbCloseArea())
	EndIf
		
 	cXMLRet +=  	"</ListOfItems>"
  	cXMLRet += "</BusinessContent>"
  	RestArea(aArea)
    
//==========================================================================================
// RECEBIMENTO DE REGISTRO DE UNITIZADOR
//==========================================================================================        
ElseIf nTypeTrans == TRANS_RECEIVE 
 
	//==========================================================================================
	// RECEBIMENTO DE REGISTRO DE UNITIZADOR - CADASTRO
	//==========================================================================================          
	If cTypeMessage == EAI_MESSAGE_BUSINESS // UTILIZADO APENAS PARA EFEITO DE TESTE
	
		// RETORNA UM OBJETO QUE POSSUI UMA ESTRUTURA XML PASSADO POR PARAMETRO
		oXmlDlg := XmlParser(cXml, "_", @cError, @cWarning)

		// VERIfICA QUE O OBJETO ESTA VAZIO E SE EXISTE ALGUM ERRO OU AVISO
		If oXmlDlg <> Nil .And. Empty(cError) .And. Empty(cWarning)
			lRet := .T.
			cXmlRet := "OK"
		Else
			lRet := .F.
			cXmlRet :=  STR0002  //"ERRO - Xml vazio ou com erro"
		EndIf
				
	//==========================================================================================
	// RECEBIMENTO DE RESPOSTA DA MENSAGEM DE ENVIO
	//==========================================================================================         	
	ElseIf cTypeMessage == EAI_MESSAGE_RESPONSE
		
		// RETORNA UM OBJETO QUE POSSUI UMA ESTRUTURA XML PASSADO POR PARAMETROh
		oXmlDlg := XmlParser( cXml, '_', @cError , @cWarning )			
			
		// VERIfICA QUE O OBJETO ESTA VAZIO E SE EXISTE ALGUM ERRO OU AVISO	
		If oXmlDlg <> Nil .And. Empty(cError) .And. Empty(cWarning)
			
			// VERIfICA SE OBJETO ESTA VAZIO E SE <> DE ARRAY / SENÃO TRANFORMA EM ARRAY
			If XmlChildEx( oXmlDlg:_TotvsMessage:_ResponseMessage:_ProcessingInformation, '_LISTOFMESSAGES' ) <> Nil .And. ;
				ValType(oXmlDlg:_TotvsMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages)<>'A'
				XmlNode2Arr(oXmlDlg:_TotvsMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages, "_ListOfMessages")
			EndIf
				
			oXmlDlg := oXmlDlg:_TotvsMessage
			
			// RETORNA UM OU MAIS NÓS DA ESTRUTURA - VERIfICA SE A INCLUSÃO PELO PARCEIRO OCORREU COM SUCESSO
			If XmlChildEx( oXmlDlg:_ResponseMessage:_ProcessingInformation, '_STATUS' ) <> Nil .AND. ;
				Upper(oXmlDlg:_ResponseMessage:_ProcessingInformation:_Status:Text)== 'OK'
				cXmlRet := STR0003 //"Processamento OK "
				lRet:= .T.
				
			// CASO A INCLUSÃO PELO PARCEIRO NÃO TENHA SUCESSO
			Else
				lRet    := .F.
				cXmlRet := STR0004//"ERRO EAI - Status vazio ou com erro."
				Help("",1,"WMSI010001",,STR0004 + STR0005 ,1,0)	 //"ERRO EAI - Status vazio ou com erro." ### "O Unitizador não será cadastrado no Sistema."		
				// TRANSFORMA ESTRUTURA DAS MENSAGENS DE ERRO EM ARRAY PARA CONCATENAR COM MENSAGEM
				If XmlChildEx( oXmlDlg:_ResponseMessage:_ProcessingInformation, '_LISTOFMESSAGES' ) <> Nil .And. ;
					ValType(oXmlDlg:_ResponseMessage:_ProcessingInformation:_ListOfMessages)<>'A' // Verifica se é <> de array
					XmlNode2Arr(oXmlDlg:_ResponseMessage:_ProcessingInformation:_ListOfMessages, "_LISTOFMESSAGES") // Transforma em array
				EndIf
					
				// CASO TENHA DADO ERRO CANCELA A TRANSAÇÃO
				If InTransaction()
					DisarmTransaction()
				EndIf
			EndIf
		
		// CASO OBJETO ESTEJA VAZIO E TENHA ERRO
		Else
			lRet    := .F.
			cXmlRet := + STR0006 + cWarning + ' | ' + cError // "AVISO|ERRO - "
			Help("",1,"WMSI010002",, STR0006 + cWarning + ' | ' + cError + STR0005,1,0) //"AVISO|ERRO - " ### "O Unitizador não será cadastrado no Sistema."	
		 
		EndIf
			
	//==========================================================================================
	// IDENTIfICA COM QUAL SISTEMA O PROTHEUS ESTA INTEGRANDO
	//========================================================================================== 
	ElseIf cTypeMessage == EAI_MESSAGE_WHOIS 
		cXMLRet := '1.000'
	EndIf        
EndIf    

// CONVERTE STRING DE ORIGEM CP1252(Windows 1252)PARA CODIfIC UTF-8 (8-bit Unicode Transf Format)
cXMLRet := EncodeUTF8(cXMLRet)
      
Return {lRet, cXMLRet}