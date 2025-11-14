#INCLUDE "APWEBSRV.CH"
#INCLUDE "PROTHEUS.CH"

#DEFINE STR0001 "Servico de Envio de Arquivo Website do Cliente"
#DEFINE STR0002 "Método envio de Arquivo"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ALUWS009   ³AUTOR: ³Alex Borges (MRC)      ³DATA: ³ 14/02/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Rotina WebService que envia informação para o portal do    ³±±
±±³          ³  website do Cliente                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³14/02/14³ Chamado 295095                               ³±±
±±³ Alex Borges   ³15/07/14³ Chamado 295095 - Alteracao do IP do WS       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

//WSSERVICE u_WSU_WSARQUIVO DESCRIPTION STR0001 NAMESPACE "http://192.168.10.210:8081/ws/u_wsu_wsarquivo.apw" //"Servico de Constulta ao Codigo de Enderacamento Postal" Alex Borges   ³15/07/14³ Chamado 295095
WSSERVICE u_WSU_WSARQUIVO DESCRIPTION STR0001 NAMESPACE "http://192.168.10.209:8081/ws/u_wsu_wsarquivo.apw" //"Servico de Constulta ao Codigo de Enderacamento Postal"


	WSDATA XML			   			As String
    
    WSDATA TOKEN_ID  				AS String
	WSDATA TOKEN 	   	   			AS String 
	WSDATA API 	   		   	 		AS String
	WSDATA ACAO   	 				AS String
	WSDATA DESCRIPTION  	 	  	AS String
	WSDATA MASK  					AS String
	WSDATA DOCUMENT_DATE   			AS String
	WSDATA MAN_NAME 	   			AS String
	WSDATA MAN_CNPJ 	   			AS String
	WSDATA PLANT_CNPJ  				AS String
	WSDATA PLANT_NAME  				AS String
	WSDATA CROWN_PLANT	    	   	AS String
	WSDATA PRODUCT_ID    	   		AS String
	WSDATA PRODUCT    	   			AS String
	WSDATA QUANTITY                 As String
	WSDATA CERTIFICATE_ID	 		AS String
	WSDATA NF  	   					AS String
	WSDATA EXTENSION	 			AS String 
	WSDATA SUBJECT         		    AS String 
    WSDATA KEYWORD             		AS String 


	WSMETHOD ARQUIVOENVIA		DESCRIPTION STR0002 //Método envio de Arquivo

ENDWSSERVICE


WSMETHOD ARQUIVOENVIA WSRECEIVE TOKEN_ID, TOKEN, API, ACAO, DESCRIPTION, MASK, DOCUMENT_DATE, MAN_NAME, MAN_CNPJ, PLANT_CNPJ, PLANT_NAME, CROWN_PLANT, PRODUCT_ID, PRODUCT, QUANTITY, CERTIFICATE_ID,	NF, EXTENSION, SUBJECT, KEYWORD WSSEND XML WSSERVICE u_WSU_WSARQUIVO                                                                                                                                                                  

	Local cUrl		:= ""
	Local lWsReturn	:= .T.
    
	DEFAULT TOKEN_ID     				:= Self:TOKEN_ID
	DEFAULT TOKEN        				:= Self:TOKEN 
	DEFAULT API          				:= Self:API 
	DEFAULT ACAO        				:= Self:ACAO 
	DEFAULT DESCRIPTION        			:= Self:DESCRIPTION 
	DEFAULT MASK         				:= Self:MASK 
	DEFAULT DOCUMENT_DATE         		:= Self:DOCUMENT_DATE 
	DEFAULT MAN_NAME       				:= Self:MAN_NAME 
	DEFAULT MAN_CNPJ        		   	:= Self:MAN_CNPJ    
	DEFAULT PLANT_CNPJ	 				:= Self:PLANT_CNPJ
	DEFAULT PLANT_NAME    				:= Self:PLANT_NAME 
	DEFAULT CROWN_PLANT 				:= Self:CROWN_PLANT
    DEFAULT PRODUCT_ID          		:= Self:PRODUCT_ID
	DEFAULT PRODUCT   					:= Self:PRODUCT 
	DEFAULT QUANTITY					:= Self:QUANTITY
	DEFAULT CERTIFICATE_ID 				:= Self:CERTIFICATE_ID 
	DEFAULT NF       					:= Self:NF      
    DEFAULT EXTENSION      				:= Self:EXTENSION     
    DEFAULT SUBJECT 					:= Self:SUBJECT
    DEFAULT KEYWORD 					:= Self:KEYWORD
	
	cUrl := "http://cpro21406.publiccloud.com.br/portal_cliente/ws/index.php?"
	cUrl += "token_id="+ALLTRIM(TOKEN_ID)+"&token="+ALLTRIM(TOKEN)+"&api="+ALLTRIM(API)+"&acao="+ALLTRIM(ACAO)+"&description="+DESCRIPTION
	cUrl += "&mask="+MASK+"&document_date="+DOCUMENT_DATE+"&manufacturer_name="+MAN_NAME+"&manufacturer_cnpj="+MAN_CNPJ
   	cUrl += "&manufacturer_plant_cnpj="+PLANT_CNPJ+"&manufacturer_plant_name="+PLANT_NAME+"&crown_plant_cnpj="+CROWN_PLANT+"&product_id="+PRODUCT_ID
	cUrl += "&product="+PRODUCT+"&quantity="+QUANTITY+"&certificate_id="+CERTIFICATE_ID+"&nf="+NF+"&extension="+EXTENSION+"&subject="+SUBJECT+"&keyword="+KEYWORD
	cUrl := StrTran(cUrl," ","%20")
                   
	Self:XML		:= HttpGet( cUrl )
	XML				:= Self:XML

Return( lWsReturn )  


#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://192.168.10.209:8081/U_WSU_WSARQUIVO.apw?WSDL
Gerado em        02/17/14 08:09:54
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.120703
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _MIIKKEP ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSU_WSU_WSARQUIVO
------------------------------------------------------------------------------- */

WSCLIENT WSU_WSU_WSARQUIVO

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD ARQUIVOENVIA

	WSDATA _URL                     AS String
	WSDATA _HEADOUT                 AS Array of String
	WSDATA _COOKIES                 AS Array of String
	WSDATA TOKEN_ID  				AS String
	WSDATA TOKEN 	   	   			AS String 
	WSDATA API 	   		   	 		AS String
	WSDATA ACAO   	 				AS String
	WSDATA DESCRIPTION  	 	  	AS String
	WSDATA MASK  					AS String
	WSDATA DOCUMENT_DATE   			AS String
	WSDATA MAN_NAME 				AS String
	WSDATA MAN_CNPJ 				AS String
	WSDATA MAN_PLANT_CNPJ  			AS String
	WSDATA MAN_PLANT_NAME  			AS String
	WSDATA CROWN_PLANT_CNPJ    	   	AS String
	WSDATA PRODUCT_ID    	   		AS String
	WSDATA PRODUCT    	   			AS String
	WSDATA QUANTITY                 As String
	WSDATA CERTIFICATE_ID	 		AS String
	WSDATA NF  	   					AS String
	WSDATA EXTENSION	 			AS String 
	WSDATA SUBJECT         		    AS String 
    WSDATA KEYWORD             		AS String 

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSU_WSU_WSARQUIVO
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.120420A-20120726] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSU_WSU_WSARQUIVO
Return

WSMETHOD RESET WSCLIENT WSU_WSU_WSARQUIVO
	::TOKEN_ID      			:= NIL 
    ::TOKEN  	     			:= NIL 
    ::API   	     			:= NIL 
    ::ACAO  	     			:= NIL 
	::DESCRIPTION  				:= NIL 
	::MASK   		 			:= NIL 
	::DOCUMENT_DATE   	 	 	:= NIL 
	::MAN_NAME 	   				:= NIL 
	::MAN_CNPJ 	   	 			:= NIL 
	::MAN_PLANT_CNPJ  			:= NIL
	::MAN_PLANT_NAME  			:= NIL 
	::CROWN_PLANT_CNPJ	 		:= NIL 
    ::PRODUCT_ID           		:= NIL
	::PRODUCT  	 				:= NIL 
	::QUANTITY	 				:= NIL  
	::CERTIFICATE_ID        	:= NIL
    ::NF      					:= NIL
    ::EXTENSION  				:= NIL 
    ::SUBJECT  					:= NIL 
    ::KEYWORD  					:= NIL 
	::cARQUIVOENVIARESULT 		:= NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSU_WSU_WSARQUIVO
Local oClone := WSU_WSU_WSARQUIVO():New()
	
	oClone:_URL                		 := ::_URL 
 	oClone:TOKEN_ID                  := ::TOKEN_ID
    oClone:TOKEN  	                 := ::TOKEN
    oClone:API  	                 := ::API
    oClone:ACAO  	                 := ::ACAO 
	oClone:DESCRIPTION  		     := ::DESCRIPTION
	oClone:MASK   		   			 := ::MASK 
	oClone:DOCUMENT_DATE   	 	   	 := ::DOCUMENT_DATE 
	oClone:MAN_NAME 	 	 		 := ::MAN_NAME 
	oClone:MAN_CNPJ 		 		 := ::MAN_CNPJ
	oClone:MAN_PLANT_CNPJ   		 := ::MAN_PLANT_CNPJ
	oClone:MAN_PLANT_NAME   		 := ::MAN_PLANT_NAME
	oClone:CROWN_PLANT_CNPJ          := ::CROWN_PLANT_CNPJ
    oClone::PRODUCT_ID               := ::PRODUCT_ID
	oClone:PRODUCT     				 := ::PRODUCT
	oClone:QUANTITY   				 := ::QUANTITY 
	oClone:CERTIFICATE_ID         	 := ::CERTIFICATE_ID 
    oClone:NF        				 := ::NF
    oClone:EXTENSION   				 := ::EXTENSION
    oClone:SUBJECT   				 := ::SUBJECT
    oClone:KEYWORD   				 := ::KEYWORD
	oClone:cARQUIVOENVIARESULT 		 := ::cARQUIVOENVIARESULT
Return oClone

// WSDL Method ARQUIVOENVIA of Service WSU_WSU_WSARQUIVO

WSMETHOD ARQUIVOENVIA WSSEND TOKEN_ID, TOKEN, API, ACAO, DESCRIPTION, MASK, DOCUMENT_DATE, MAN_NAME, MAN_CNPJ, MAN_PLANT_CNPJ, MAN_PLANT_NAME, CROWN_PLANT_CNPJ, PRODUCT_ID, PRODUCT, QUANTITY, CERTIFICATE_ID,	NF, EXTENSION, SUBJECT, KEYWORD WSRECEIVE cARQUIVOENVIARESULT WSCLIENT WSU_WSU_WSARQUIVO
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

//cSoap += '<ARQUIVOENVIA xmlns="http://192.168.10.210:8081/ws/u_wsu_wsarquivo.apw">' Alex Borges  ³15/07/14³ Chamado 295095
cSoap += '<ARQUIVOENVIA xmlns="http://192.168.10.209:8081/ws/u_wsu_wsarquivo.apw">'
cSoap += WSSoapValue("TOKEN_ID",     			::TOKEN_ID,      			TOKEN_ID ,    				"string", .T. , .F., 0 , NIL, .F.)    
cSoap += WSSoapValue("TOKEN",       			::TOKEN,         			TOKEN ,       				"string", .T. , .F., 0 , NIL, .F.)    
cSoap += WSSoapValue("API",          			::API,          			API ,        				"string", .T. , .F., 0 , NIL, .F.)    
cSoap += WSSoapValue("ACAO",        			::ACAO,         			ACAO ,       				"string", .T. , .F., 0 , NIL, .F.)    
cSoap += WSSoapValue("DESCRIPTION",    		    ::DESCRIPTION,         		DESCRIPTION ,       		"string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("MASK",        			::MASK,         			MASK ,       				"string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("DOCUMENT_DATE",       	::DOCUMENT_DATE,        	DOCUMENT_DATE ,      		"string", .T. , .F., 0 , NIL, .F.)   
cSoap += WSSoapValue("MAN_NAME",       			::MAN_NAME,        			MAN_NAME ,         			"string", .T. , .F., 0 , NIL, .F.)
cSoap += WSSoapValue("MAN_CNPJ",       			::MAN_CNPJ,        			MAN_CNPJ ,     				"string", .T. , .F., 0 , NIL, .F.)  
cSoap += WSSoapValue("MAN_PLANT_CNPJ", 			::MAN_PLANT_CNPJ,  			MAN_PLANT_CNPJ ,  			"string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("MAN_PLANT_NAME", 			::MAN_PLANT_NAME,  			MAN_PLANT_NAME,    			"string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CROWN_PLANT_CNPJ", 		::CROWN_PLANT_CNPJ,  		CROWN_PLANT_CNPJ, 			"string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("PRODUCT_ID",   			::PRODUCT_ID,    			PRODUCT_ID ,  				"string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("PRODUCT", 				::PRODUCT,  				PRODUCT, 					"string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("QUANTITY",        		::QUANTITY,          		QUANTITY ,        			"string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CERTIFICATE_ID",       	::CERTIFICATE_ID,        	CERTIFICATE_ID ,      		"string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("NF",      				::NF,       				NF ,     					"string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("EXTENSION",      			::EXTENSION,       			EXTENSION ,     			"string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("SUBJECT",      			::SUBJECT,       			SUBJECT ,     				"string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("KEYWORD",      			::KEYWORD,       			KEYWORD ,     				"string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</ARQUIVOENVIA>"

/*oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://192.168.10.210:8081/ws/u_wsu_wsarquivo.apw/ARQUIVOENVIA",; 
	"DOCUMENT","http://192.168.10.210:8081/ws/u_wsu_wsarquivo.apw",,"1.031217",; 
	"http://192.168.10.210:8081/U_WSU_WSARQUIVO.apw")*/

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://192.168.10.209:8081/ws/u_wsu_wsarquivo.apw/ARQUIVOENVIA",; 
	"DOCUMENT","http://192.168.10.209:8081/ws/u_wsu_wsarquivo.apw",,"1.031217",; 
	"http://192.168.10.209:8081/U_WSU_WSARQUIVO.apw")

::Init()
::cARQUIVOENVIARESULT :=  WSAdvValue( oXmlRet,"_ARQUIVOENVIARESPONSE:_ARQUIVOENVIARESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.



