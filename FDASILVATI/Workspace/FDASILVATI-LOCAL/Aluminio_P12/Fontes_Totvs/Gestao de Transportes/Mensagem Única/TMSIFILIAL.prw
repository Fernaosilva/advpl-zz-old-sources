#INCLUDE "PROTHEUS.CH"                
#INCLUDE "FWADAPTEREAI.CH"
#INCLUDE "TMSIFILIAL.CH"

//==========================================================================================
/*/{Protheus.doc} TMSIFILIAL(cXml, nTypeTrans, cTypeMessage)
FUNÇÃO DE ENVIO - CADASTRO EMPRESA X FILIAL
@class
@author Fanny Mieko Suzuki
@version    1.0
@since      08/12/14
@return     lRet, cXMLRet 
@Param      
@sample
/*/
//==========================================================================================

Function TMSIFILIAL(cXml, nTypeTrans, cTypeMessage)
	
Local cXMLRet 	:= ""			// Recebe o XML de Retorno
Local cError	:= ""			// Recebe se houve erro
Local cWarning 	:= ""			// Recebe se houve aviso
Local cEvent  	:= "upsert"		// Recebe o evento do XML        	
Local aArea   	:= GetArea()	// Recebe a Area ativa	
Local lRet    	:= .T. 			// Recebe o Retorno Logico

Private oXmlDlg	:= Nil			// Recebe o XML parceado
     
//==========================================================================================
// ENVIO DE REGISTRO EMPRESA/FILIAL
//==========================================================================================  
If nTypeTrans == TRANS_SEND
	
	// VERIFICA SE É UMA INCLUSÃO / ALTERAÇÃO / DELEÇÃO
	If !Inclui .And. !Altera 
		cEvent := "delete"
	EndIf
			
		// MONTA ARQUIVO
		cXMLRet := "<BusinessEvent>"
		cXMLRet +=     "<Entity>BRANCH</Entity>" 
		cXMLRet +=     "<Event>" + cEvent + "</Event>"
		cXMLRet += "</BusinessEvent>"
		cXMLRet += "<BusinessContent>"
 		cXMLRet += "<GroupOfCompanies>" + SM0->M0_CODIGO + "</GroupOfCompanies>"
 		cXMLRet += "<GroupNameCompanies>" + SM0->M0_NOME + "</GroupNameCompanies>"
 		cXMLRet += "<Branch>" + SM0->M0_CODFIL + "</Branch>"
   		cXMLRet += "<CorporateName>" + SM0->M0_FILIAL + "</CorporateName>"
 		cXMLRet += "</BusinessContent>"
    
    	RestArea(aArea)
     
//==========================================================================================
// RECEBIMENTO DE REGISTRO EMPRESA/FILIAL
//==========================================================================================     
ElseIf nTypeTrans == TRANS_RECEIVE
    
	//==========================================================================================
	// RECEBIMENTO DE REGISTRO DE OCORRENCIA - CADASTRO
	//==========================================================================================          
	If cTypeMessage == EAI_MESSAGE_BUSINESS
   	
		// RETORNA UM OBJETO QUE POSSUI UMA ESTRUTURA XML PASSADO POR PARAMETRO
		oXmlDlg := XmlParser(cXml, "_", @cError, @cWarning)

		// VERIfICA QUE O OBJETO ESTA VAZIO E SE EXISTE ALGUM ERRO OU AVISO
		If oXmlDlg <> Nil .And. Empty(cError) .And. Empty(cWarning)
			cXmlRet := "OK"
			lRet := .T.
		Else
			lRet := .T.
			cXmlRet := STR0002 //"ERRO - Xml vazio ou com erro"
		EndIf	
		
	//==========================================================================================
	// RECEBIMENTO DE REGISTRO DE EMPRESA/FILIAL - RETORNO DO ENVIO
	//==========================================================================================         
	ElseIf cTypeMessage == EAI_MESSAGE_RESPONSE
		
		// RETORNA UM OBJETO QUE POSSUI UMA ESTRUTURA XML PASSADO POR PARAMETRO
		oXmlDlg := XmlParser( cXml, '_', @cError, @cWarning )
		
		// VERIfICA QUE O OBJETO ESTA VAZIO E SE EXISTE ALGUM ERRO OU AVISO
		If oXmlDlg <> Nil .And. Empty(cError) .And. Empty(cWarning)
			oXmlDlg := oXmlDlg:_TotvsMessage
		
			// RETORNA UM OU MAIS NÓS DA ESTRUTURA - VERIfICA SE A INCLUSÃO PELO PARCEIRO OCORREU COM SUCESSO
			If XmlChildEx( oXmlDlg:_ResponseMessage:_ProcessingInformation, '_STATUS' ) <> Nil .AND. ;
				Upper(oXmlDlg:_ResponseMessage:_ProcessingInformation:_Status:Text)== 'OK'
				cXmlRet := STR0003 //"Processamento OK"
				lRet:= .T.
			
				
			// CASO A INCLUSÃO PELO PARCEIRO NÃO TENHA SUCESSO
			Else
				lRet    := .T.
				cXmlRet := STR0004 // "ERRO EAI - Status vazio ou com erro."
				Help("",1,"TMSIfILIAL001",, STR0004 + STR0005 ,1,0)  // "ERRO EAI - Status vazio ou com erro." ### "A Empresa/Filial não será cadastrado no Sistema."
						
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
			lRet    := .T.
			cXmlRet := STR0006 + cWarning + ' | ' + cError //"AVISO|ERRO -"
			Help("",1,"TMSAI020002",,   STR0006 + cWarning + ' | ' + cError + STR0005 ,1,0) //"AVISO|ERRO -" ### "A Empresa/Filial não será cadastrado no Sistema."
			
		EndIf

	//==========================================================================================
	// IDENTIfICA COM QUAL SISTEMA O PROTHEUS ESTA INTEGRANDO
	//========================================================================================== 
	ElseIf cTypeMessage == EAI_MESSAGE_WHOIS 
		cXMLRet := '1.000'
	EndIf
	           
EndIf    
    
		 
// CONVERTE STRING DE ORIGEM CP1252(Windows 1252)PARA CODIfIC UTF-8 (8-bit Unicode Transf Format)
cXMLRet := EncodeUTF8( cXMLRet )  
              
Return {lRet, cXMLRet}