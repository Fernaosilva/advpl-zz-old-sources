#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ALUWS008   ³AUTOR: ³Alex Borges (MRC)      ³DATA: ³ 14/02/14 ³±±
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

User Function ALUWS008 ; Return  // "dummy" function - Internal Use 

WSCLIENT WSU_WSARQUIVO

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD ARQUIVOENVIA


	WSDATA _URL                     AS String
	WSDATA cARQUIVOENVIARESULT  	AS string
	WSDATA TOKEN_ID  				AS String
	WSDATA TOKEN 	   	   			AS String 
	WSDATA API 	   		   	 		AS String
	WSDATA ACAO   	 				AS String
	WSDATA DESCRIPTION  	 	  	AS String
	WSDATA MASK  					AS String
	WSDATA DOCUMENT_DATE   			AS String
	WSDATA MAN_NAME 	   			AS String
	WSDATA MAN_CNPJ 	   			AS String
	WSDATA PLANT_CNPJ 		   		AS String
	WSDATA PLANT_NAME 		 		AS String
	WSDATA CROWN_PLANT	    	   	AS String
	WSDATA PRODUCT_ID    	   		AS String
	WSDATA PRODUCT    	   			AS String
	WSDATA QUANTITY                 As String
	WSDATA CERTIFICATE_ID	 		AS String
	WSDATA NF  	   					AS String
	WSDATA EXTENSION	 			AS String 
	WSDATA SUBJECT         		    AS String 
    WSDATA KEYWORD             		AS String 

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSU_WSARQUIVO
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.090818P-20100111] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSU_WSARQUIVO
Return

WSMETHOD RESET WSCLIENT WSU_WSARQUIVO

    ::TOKEN_ID      			:= NIL 
    ::TOKEN  	     			:= NIL 
    ::API   	     			:= NIL 
    ::ACAO  	     			:= NIL 
	::DESCRIPTION  				:= NIL 
	::MASK   		 			:= NIL 
	::DOCUMENT_DATE   	 	 	:= NIL 
	::MAN_NAME 	   				:= NIL 
	::MAN_CNPJ 	  				:= NIL 
	::PLANT_CNPJ 			  	:= NIL
	::PLANT_NAME 			 	:= NIL 
	::CROWN_PLANT		 		:= NIL 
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

WSMETHOD CLONE WSCLIENT WSU_WSARQUIVO
Local oClone := WSU_WSARQUIVO():New()
        
    oClone:TOKEN_ID                  := ::TOKEN_ID
    oClone:TOKEN  	                 := ::TOKEN
    oClone:API  	                 := ::API
    oClone:ACAO  	                 := ::ACAO 
	oClone:DESCRIPTION  		     := ::DESCRIPTION
	oClone:MASK   		   			 := ::MASK 
	oClone:DOCUMENT_DATE   	 	   	 := ::DOCUMENT_DATE 
	oClone:MAN_NAME 	 			 := ::MAN_NAME 
	oClone:MAN_CNPJ 	   			 := ::MAN_CNPJ
	oClone:PLANT_CNPJ  				 := ::PLANT_CNPJ
	oClone:PLANT_NAME  				 := ::PLANT_NAME
	oClone:CROWN_PLANT	      	     := ::CROWN_PLANT
    oClone::PRODUCT_ID               := ::PRODUCT_ID
	oClone:PRODUCT     				 := ::PRODUCT
	oClone:QUANTITY   				 := ::QUANTITY 
	oClone:CERTIFICATE_ID         	 := ::CERTIFICATE_ID 
    oClone:NF        				 := ::NF
    oClone:EXTENSION   				 := ::EXTENSION
    oClone:SUBJECT   				 := ::SUBJECT
    oClone:KEYWORD   				 := ::KEYWORD
    oClone:cARQUIVOENVIARESULT  	 := ::cARQUIVOENVIARESULT
	
	oClone:_URL          := ::_URL 
 
Return oClone


WSMETHOD ARQUIVOENVIA WSSEND TOKEN_ID, TOKEN, API, ACAO, DESCRIPTION, MASK, DOCUMENT_DATE, MAN_NAME, MAN_CNPJ, PLANT_CNPJ, PLANT_NAME, CROWN_PLANT, PRODUCT_ID, PRODUCT, QUANTITY, CERTIFICATE_ID,	NF, EXTENSION, SUBJECT, KEYWORD WSRECEIVE cARQUIVOENVIARESULT WSCLIENT WSU_WSARQUIVO
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

//cSoap += '<ARQUIVOENVIA xmlns="http://192.168.10.210:8081/ws/u_wsu_wsarquivo.apw">' // Alex Borges 15/07/2014 Chamado 295095 
cSoap += '<ARQUIVOENVIA xmlns="http://192.168.10.209:8081/ws/u_wsu_wsarquivo.apw">'
cSoap += WSSoapValue("TOKEN_ID",     			::TOKEN_ID,      			TOKEN_ID ,    				"string", .T. , .F., 0 , NIL, .F.)    
cSoap += WSSoapValue("TOKEN",       			::TOKEN,         			TOKEN ,       				"string", .T. , .F., 0 , NIL, .F.)    
cSoap += WSSoapValue("API",          			::API,          			API ,        				"string", .T. , .F., 0 , NIL, .F.)    
cSoap += WSSoapValue("ACAO",        			::ACAO,         			ACAO ,       				"string", .T. , .F., 0 , NIL, .F.)    
cSoap += WSSoapValue("DESCRIPTION",    		    ::DESCRIPTION,         		DESCRIPTION ,       		"string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("MASK",        			::MASK,         			MASK ,       				"string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("DOCUMENT_DATE",       	::DOCUMENT_DATE,        	DOCUMENT_DATE ,      		"string", .T. , .F., 0 , NIL, .F.)   
cSoap += WSSoapValue("MAN_NAME",       			::MAN_NAME,       			MAN_NAME ,        			"string", .T. , .F., 0 , NIL, .F.)
cSoap += WSSoapValue("MAN_CNPJ",       			::MAN_CNPJ,       			MAN_CNPJ ,     				"string", .T. , .F., 0 , NIL, .F.)  
cSoap += WSSoapValue("PLANT_CNPJ", 				::PLANT_CNPJ,  		   		PLANT_CNPJ ,   		   		"string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("PLANT_NAME",         		::PLANT_NAME,  		   		PLANT_NAME,    		 		"string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CROWN_PLANT", 	   		::CROWN_PLANT,  	   		CROWN_PLANT, 		 		"string", .T. , .F., 0 , NIL, .F.) 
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
	"http://192.168.10.210:8081/ws/u_wsu_wsarquivo.apw")   */  // Alex Borges 15/07/2014 Chamado 295095 

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://192.168.10.209:8081/ws/u_wsu_wsarquivo.apw/ARQUIVOENVIA",; 
	"DOCUMENT","http://192.168.10.209:8081/ws/u_wsu_wsarquivo.apw",,"1.031217",; 
	"http://192.168.10.209:8081/ws/u_wsu_wsarquivo.apw") 

::Init()
::cARQUIVOENVIARESULT   :=  WSAdvValue( oXmlRet,"_ARQUIVOENVIARESPONSE:_ARQUIVOENVIARESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.