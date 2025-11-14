#INCLUDE "PROTHEUS.CH"                
#INCLUDE "FWADAPTEREAI.CH"
#INCLUDE "TMSI020.CH"

//==========================================================================================
/*/{Protheus.doc} TMSAI020(cXml, nTypeTrans, cTypeMessage)
FUNÇÃO DE ENVIO - CADASTRO DE OCORRENCIAS
@class
@author Fanny Mieko Suzuki
@version    1.0
@since      08/12/14
@return     lRet, cXMLRet //lRet e o arquivo xml gerado
@Param      
@sample
/*/
//==========================================================================================

Function TMSI020(cXml, nTypeTrans, cTypeMessage)

Local cXMLRet 	:= ""					// Recebe o XML de Retorno
Local cError	:= ""					// Recebe os Erros
Local cWarning 	:= ""					// Recebe os Avisos
Local lRet    	:= .T. 					// Recebe o Retorno Logico
Local cEvent 	:= "upsert"  			// Recebe o Evento 
Local aArea   	:= GetArea()			// Recebe a Area atual
Local cCodoco	:= ""					// Recebe o Código da Ocorrência
Local cDescri	:= ""					// Recebe a Descrição da Ocorrência
Local cTipoco	:= ""					// Recebe o tipo da Ocorrência
Local cTipPend	:= ""					// Recebe o tipo da Pendência
Local cSertms	:= ""					// Recebe o Serviço de Transporte
Local cCateg	:= ""					// Recebe a Categoria da Ocorrência 1=Por Doc | 2=Por Viagem
   
Private oXmlDlg	:= Nil					// Recebe o Objeto do XML

//==========================================================================================
// ENVIO DE REGISTRO DE OCORRENCIA
//==========================================================================================   
if nTypeTrans == TRANS_SEND
       
	// VERifICA SE É UMA INCLUSÃO / ALTERAÇÃO / DELEÇÃO
	if !Inclui .And. !Altera 
		cEvent := "delete"
	Endif
	
	cCodoco	 := DT2->DT2_CODOCO
	cDescri  := DT2->DT2_DESCRI
	cTipoco	 := DT2->DT2_TIPOCO
	cTipPend := DT2->DT2_TIPPND
	cSertms	 := DT2->DT2_SERTMS
	cCateg   := DT2->DT2_CATOCO	
		
	cXMLRet := "<BusinessEvent>"
	cXMLRet += "<Entity>OCCURRENCE</Entity>" //"Ocorrencia" 
	cXMLRet += "<Event>" + cEvent + "</Event>"
	cXMLRet += "</BusinessEvent>"
	cXMLRet += "<BusinessContent>"
 	cXMLRet += "<OccurringCode>" + cCodoco + "</OccurringCode>"
 	cXMLRet += "<OccurringDescription>" + STRTRAN(cDescri, "&", "") + "</OccurringDescription>"
 	cXMLRet += "<OccurringType>" + cTipoco + "</OccurringType>"
 	cXMLRet += "<OccurrenceCategory>" + cCateg + "</OccurrenceCategory>"
 	cXMLRet += "<PendingType>" + cTipPend + "</PendingType>"
 	cXMLRet += "<TransportService>" + cSertms + "</TransportService>"
 	cXMLRet += "</BusinessContent>"
  	RestArea(aArea)
   
//==========================================================================================
// RECEBIMENTO DE REGISTRO DE OCORRENCIA
//==========================================================================================        
Elseif nTypeTrans == TRANS_RECEIVE
    
   	//==========================================================================================
	// RECEBIMENTO DE REGISTRO DE OCORRENCIA - CADASTRO
	//==========================================================================================          
   	if cTypeMessage == EAI_MESSAGE_BUSINESS
		// RETORNA UM OBJETO QUE POSSUI UMA ESTRUTURA XML PASSADO POR PARAMETRO
		oXmlDlg := XmlParser(cXml, "_", @cError, @cWarning)

		// VERifICA QUE O OBJETO ESTA VAZIO E SE EXISTE ALGUM ERRO OU AVISO
		if oXmlDlg <> Nil .And. Empty(cError) .And. Empty(cWarning)
			lRet := .T.
			cXmlRet := "OK"
		Else
			lRet := .T.
			cXmlRet :=  STR0002 //" ERRO - Xml vazio ou com erro " 
		Endif	 
	
	//==========================================================================================
	// RECEBIMENTO DE REGISTRO DE OCORRENCIA - RETORNO DO ENVIO
	//==========================================================================================         	
	Elseif cTypeMessage == EAI_MESSAGE_RESPONSE
		// RETORNA UM OBJETO QUE POSSUI UMA ESTRUTURA XML PASSADO POR PARAMETRO
		oXmlDlg := XmlParser( cXml, '_', @cError , @cWarning )			
		
		// VERifICA QUE O OBJETO ESTA VAZIO E SE EXISTE ALGUM ERRO OU AVISO
		if oXmlDlg <> Nil .And. Empty(cError) .And. Empty(cWarning)
			oXmlDlg := oXmlDlg:_TotvsMessage
			
			// RETORNA UM OU MAIS NÓS DA ESTRUTURA - VERifICA SE A INCLUSÃO PELO PARCEIRO OCORREU COM SUCESSO
			if XmlChildEx( oXmlDlg:_ResponseMessage:_ProcessingInformation, '_STATUS' ) <> Nil .AND. ;
				Upper(oXmlDlg:_ResponseMessage:_ProcessingInformation:_Status:Text)== 'OK'
				cXmlRet :=  STR0003  //" Processamento OK "
				lRet:= .T.
				
			// CASO A INCLUSÃO PELO PARCEIRO NÃO TENHA SUCESSO
			Else
				lRet    := .T.
				cXmlRet :=  STR0004 //" ERRO EAI - Status vazio ou com erro. "
				Help("",1,"TMSAI020001",,   STR0004 + STR0005 ,1,0) //" ERRO EAI - Status vazio ou com erro. " ### " A Ocorrência não será cadastrado no Sistema. "
							
				// TRANSFORMA ESTRUTURA DAS MENSAGENS DE ERRO EM ARRAY PARA CONCATENAR COM MENSAGEM
				if XmlChildEx( oXmlDlg:_ResponseMessage:_ProcessingInformation, '_LISTOFMESSAGES' ) <> Nil .And. ;
					ValType(oXmlDlg:_ResponseMessage:_ProcessingInformation:_ListOfMessages)<>'A' // Verifica se é <> de array
					XmlNode2Arr(oXmlDlg:_ResponseMessage:_ProcessingInformation:_ListOfMessages, "_LISTOFMESSAGES") // Transforma em array
				Endif
				
				// CASO TENHA DADO ERRO CANCELA A TRANSAÇÃO
				if InTransaction()
					DisarmTransaction()
				Endif
			Endif
		// CASO OBJETO ESTEJA VAZIO E TENHA ERRO
		Else
			lRet    := .T.
			cXmlRet :=  STR0006 + cWarning + ' | ' + cError //" AVISO|ERRO - "
			Help("",1,"TMSAI020002",,   STR0006 + cWarning + ' | ' + cError + STR0005 ,1,0) //" AVISO|ERRO - " ### " A Ocorrência não será cadastrado no Sistema. "
			
		Endif
			
	//==========================================================================================
	// IDENTifICA COM QUAL SISTEMA O PROTHEUS ESTA INTEGRANDO
	//========================================================================================== 
	Elseif cTypeMessage == EAI_MESSAGE_WHOIS 
		cXMLRet := '1.000'
	Endif        
Endif    
		 
// CONVERTE STRING DE ORIGEM CP1252(Windows 1252)PARA CODifIC UTF-8 (8-bit Unicode Transf Format)
cXMLRet := EncodeUTF8( cXMLRet )  
        
Return {lRet, cXMLRet} 