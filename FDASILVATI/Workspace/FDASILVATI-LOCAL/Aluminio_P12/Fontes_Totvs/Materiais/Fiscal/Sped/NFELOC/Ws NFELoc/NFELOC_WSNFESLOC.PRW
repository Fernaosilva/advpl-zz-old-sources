#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

USER FUNCTION __LOC_WSNFE   ;  RETURN  // "dummy" function - Internal Use 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao das estruturas                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 

WSSTRUCT LOCRESPAUTH
	WSDATA SOURCE             AS STRING
	WSDATA DESTINATION        AS STRING
	WSDATA UNIQUEID           AS STRING
	WSDATA GENERATION		  AS STRING
	WSDATA EXPIRATION	      AS STRING
	WSDATA TOKEN              AS STRING
	WSDATA SIGN			      AS STRING
ENDWSSTRUCT

WSSTRUCT DUMMYRESULT
	WSDATA APPSERVER          AS STRING
	WSDATA DBSERVER  	      AS STRING
	WSDATA AUTHSERVER         AS STRING
ENDWSSTRUCT

WSSTRUCT CMP
	WSDATA TIPO_CBTE		  AS INTEGER
    WSDATA PUNTO_VTA		  AS INTEGER
    WSDATA CBTE_NRO			  AS INTEGER
ENDWSSTRUCT

WSSTRUCT LOCFEXAUTH
	WSDATA ID		          AS STRING
	WSDATA CUIT			      AS STRING
	WSDATA CAE                AS STRING
	WSDATA FCH_VENC_CAE		  AS STRING
	WSDATA FCH_CBTE		      AS STRING
	WSDATA RESULTADO          AS STRING
	WSDATA REPROCESO	      AS STRING
	WSDATA MOTIVOS_OBS	      AS STRING
	WSDATA ERROR		      AS LOCFEXERR
	WSDATA EVENTS		      AS LOCFEXEVENTS
ENDWSSTRUCT

WSSTRUCT LOCFEXERR
	WSDATA ERRCODE			AS INTEGER
    WSDATA ERRMSG			AS STRING
ENDWSSTRUCT

WSSTRUCT LOCFEXEVENTS        
	WSDATA EVENTCODE 		AS INTEGER
    WSDATA EVENTMSG			AS STRING
ENDWSSTRUCT        
                                     
WSSTRUCT LCOPERMISSPAIS
	WSDATA STATUS			AS STRING
	WSDATA ERROS			AS LOCFEXERR
	WSDATA EVENTS 			AS LOCFEXEVENTS
ENDWSSTRUCT

WSSTRUCT LOCNFES
	WSDATA ID        		AS STRING
	WSDATA XML       		AS BASE64BINARY 
ENDWSSTRUCT 	                             

WSSTRUCT LOCID
	WSDATA ID        		AS ARRAY OF STRING OPTIONAL
ENDWSSTRUCT 	                             

WSSTRUCT NOTASLOCARR
	WSDATA NOTASLOC        	AS ARRAY OF LOCNFES
ENDWSSTRUCT                          

WSSTRUCT LOTELOC
	WSDATA LOTE         AS INTEGER
	WSDATA FHC_CBTE     AS STRING
	WSDATA AUTH_ID      AS STRING
	WSDATA FHC_VENC     AS STRING
	WSDATA CODENVLOTE   AS INTEGER
	WSDATA MSGENVLOTE   AS STRING
	WSDATA MOTI_OBS     AS STRING OPTIONAL
	WSDATA REPROCESSO   AS STRING OPTIONAL
	WSDATA RESULTADO    AS STRING OPTIONAL
ENDWSSTRUCT

WSSTRUCT TIPO_CBTE
	WSDATA CBTE_ID			AS INTEGER
	WSDATA CBTE_DS	        AS STRING
	WSDATA VIG_DESDE		AS STRING
	WSDATA VIG_HASTA		AS STRING
ENDWSSTRUCT

WSSTRUCT TIPOCBTE 			
	WSDATA TIPOCB	        AS ARRAY OF TIPO_CBTE
	WSDATA ERROS			AS LOCFEXERR OPTIONAL
	WSDATA EVENTS			AS LOCFEXEVENTS OPTIONAL
ENDWSSTRUCT

WSSTRUCT TIPO_EXPO
	WSDATA TEX_ID			AS INTEGER
	WSDATA TEX_DS	        AS STRING
	WSDATA TEX_DESDE		AS STRING
	WSDATA TEX_HASTA		    AS STRING
ENDWSSTRUCT

WSSTRUCT LISTAPAIS
	WSDATA DST_COD			AS STRING
	WSDATA DST_DS	        AS STRING
ENDWSSTRUCT
           
WSSTRUCT LISTACUIT
	WSDATA DST_CUIT			AS INTEGER
	WSDATA DST_DS	        AS STRING
ENDWSSTRUCT

WSSTRUCT TIPOEX 			
	WSDATA TIPOTEX	        AS ARRAY OF TIPO_EXPO
	WSDATA ERROS			AS LOCFEXERR OPTIONAL
	WSDATA EVENTS			AS LOCFEXEVENTS OPTIONAL
ENDWSSTRUCT

WSSTRUCT DSTPAISES
	WSDATA DSTPAIS	        AS ARRAY OF LISTAPAIS
	WSDATA ERROS			AS LOCFEXERR OPTIONAL
	WSDATA EVENTS			AS LOCFEXEVENTS OPTIONAL
ENDWSSTRUCT

WSSTRUCT DSTCUITS
	WSDATA DSTCUIT	        AS ARRAY OF LISTACUIT OPTIONAL
	WSDATA ERROS			AS LOCFEXERR OPTIONAL
	WSDATA EVENTS			AS LOCFEXEVENTS OPTIONAL
ENDWSSTRUCT

WSSTRUCT MONITORFAC
	WSDATA AMBIENTE      	AS INTEGER
	WSDATA ID            	AS STRING
	WSDATA PROTOCOLO     	AS STRING OPTIONAL
	WSDATA ERRO          	AS ARRAY OF LOTELOC OPTIONAL
	WSDATA RECOMENDACAO  	AS STRING
ENDWSSTRUCT	 	
                                     
WSSTRUCT RESCMP
	WSDATA COMPAUTH      	AS STRING OPTIONAL                 
	WSDATA ERROS			AS LOCFEXERR OPTIONAL
	WSDATA EVENTS			AS LOCFEXEVENTS OPTIONAL
ENDWSSTRUCT	 		

WSSTRUCT RETLASTCMP
	WSDATA CBTE_NRO			AS INTEGER 
	WSDATA CBTE_FECHA		AS INTEGER 
	WSDATA ERROS			AS LOCFEXERR OPTIONAL
	WSDATA EVENTS			AS LOCFEXEVENTS OPTIONAL
ENDWSSTRUCT
         
WSSTRUCT RESPGETIDIOMA
	WSDATA IDI_ID			AS INTEGER	
    WSDATA IDI_DS           AS STRING
    WSDATA IDI_VIG_DESDE    AS STRING
    WSDATA IDI_VIG_HASTA    AS STRING
ENDWSSTRUCT

WSSTRUCT GETPARIDIOMAS
	WSDATA RESP				AS ARRAY OF RESPGETIDIOMA OPTIONAL  
	WSDATA ERROS			AS LOCFEXERR OPTIONAL
	WSDATA EVENTS			AS LOCFEXEVENTS OPTIONAL	
ENDWSSTRUCT

WSSTRUCT LASTIDESTR
	WSDATA ID				AS INTEGER OPTIONAL
	WSDATA ERROS			AS LOCFEXERR OPTIONAL
	WSDATA EVENTS			AS LOCFEXEVENTS OPTIONAL
ENDWSSTRUCT

WSSTRUCT GETPARCTZ
	WSDATA MON_CTZ			AS STRING OPTIONAL
	WSDATA MON_FECHA    	AS STRING OPTIONAL
	WSDATA ERROS			AS LOCFEXERR OPTIONAL
	WSDATA EVENTS			AS LOCFEXEVENTS OPTIONAL
ENDWSSTRUCT                          

WSSTRUCT RESPINCO
	WSDATA INC_ID       	AS STRING 
	WSDATA INC_DS           AS STRING
	WSDATA INC_VIG_DESDE    AS STRING
	WSDATA INC_VIG_HASTA    AS STRING
ENDWSSTRUCT		

WSSTRUCT RESPINCONTERMS
	WSDATA ARRINCON		    AS ARRAY OF RESPINCO OPTIONAL
	WSDATA ERROS			AS LOCFEXERR OPTIONAL
	WSDATA EVENTS			AS LOCFEXEVENTS OPTIONAL
ENDWSSTRUCT 	                               


WSSTRUCT RESMONS
	WSDATA MON_ID       	AS STRING 
	WSDATA MON_DS           AS STRING
	WSDATA MON_VIG_DESDE    AS STRING
	WSDATA MON_VIG_HASTA    AS STRING
ENDWSSTRUCT		

WSSTRUCT RESPMON
	WSDATA ARRMON		    AS ARRAY OF RESMONS OPTIONAL
	WSDATA ERROS			AS LOCFEXERR OPTIONAL
	WSDATA EVENTS			AS LOCFEXEVENTS OPTIONAL
ENDWSSTRUCT 		

WSSTRUCT RESVENTAS
	WSDATA PVE_NRO       	AS INTEGER 
	WSDATA PVE_BLOQUEADO    AS STRING
	WSDATA PVE_FCHBAJA      AS STRING
ENDWSSTRUCT		    

WSSTRUCT RESVENTA
	WSDATA ARRPVE		    AS ARRAY OF RESVENTAS OPTIONAL
	WSDATA ERROS			AS LOCFEXERR OPTIONAL
	WSDATA EVENTS			AS LOCFEXEVENTS OPTIONAL
ENDWSSTRUCT 		

WSSTRUCT RESUMEDS
	WSDATA UMED_ID       	AS INTEGER 
	WSDATA UMED_DS		    AS STRING
	WSDATA UMED_VIG_DESDE   AS STRING
	WSDATA UMED_VIG_HASTA   AS STRING
ENDWSSTRUCT		    

WSSTRUCT RESUMED
	WSDATA ARRUMED		    AS ARRAY OF RESUMEDS OPTIONAL
	WSDATA ERROS			AS LOCFEXERR OPTIONAL
	WSDATA EVENTS			AS LOCFEXEVENTS OPTIONAL
ENDWSSTRUCT 		
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao do Web Service                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
WSSERVICE NFESLOC	;
	DESCRIPTION "<b>Serviço de administração das Facturas Electrônicas de Exportacion da Argentina.</b><br><br>Este serviço permite a total integração com a Facturas Electrônicas de Exportacion da Argentina utilizando os web services disponibilizados."  ;
	NAMESPACE "http://webservices.totvs.com.br/nfsebra.apw"

	WSDATA UserToken              AS STRING
	WSDATA Id_Ent                 AS STRING
	WSDATA DateTimeExp			  AS STRING
	WSDATA DateTimeGer			  AS STRING
	WSDATA RespAuth				  AS LOCRESPAUTH
	WSDATA PERMISS				  AS LCOPERMISSPAIS	
	WSDATA IdPermiso			  AS STRING
	WSDATA DSt_Merc				  AS INTEGER
	WSDATA LocNFe                 AS NOTASLOCARR	
	WSDATA FEXAUTH        		  AS LOCFEXAUTH OPTIONAL
	WSDATA LOCNFID				  AS LOCID
	WSDATA IDInicial              AS STRING
	WSDATA IDFinal                AS STRING		
	WSDATA Monitor             	  AS ARRAY OF MONITORFAC
	WSDATA TipoCbte				  AS TIPOCBTE
	WSDATA TipoExp				  AS TIPOEX						
	WSDATA DstPais				  AS DSTPAISES		
	WSDATA DstCuit				  AS DSTCUITS						
	WSDATA Dummy				  AS DUMMYRESULT
	WSDATA GetCmp				  AS CMP                        
	WSDATA ComProvante			  AS RESCMP
	WSDATA LastComp 			  AS RETLASTCMP
	WSDATA PTO_VENTA			  AS STRING
    WSDATA TIPO_CBTE			  AS STRING
    WSDATA LASTID				  AS LASTIDESTR
    WSDATA PARAMCTZ			      AS GETPARCTZ
    WSDATA GetParIdio			  AS GETPARIDIOMAS
    WSDATA Inconterms			  AS RESPINCONTERMS
	WSDATA GetMon				  AS RESPMON	 
	WSDATA GetPtoVenta			  AS RESVENTA	 
	WSDATA GetUMED  			  AS RESUMED	 

	
	WSMETHOD GetAuthRem           DESCRIPTION "<b>Método de autenticação da Factura Eletrônica</b><br><br>Este método deve ser utilizado para buscar a autorização para o envio das Facturas no WebService de Autenticação.<br>Após verificar se a Entidade esta com sua atenticação venciada solicita ao Método de LoginCMS do WSAA a autorização. O XML desta comunicação deve ser assinado para isso é precisso realizar a configuração do certificado através do método CfgLocCertPfx.<br>Após a resposta do WSAA com a informação do TOKEN e SIGN estes serão gravados nos parâmetros MV_LOCTOKEN e MV_LOCSIGN<br>"
	WSMETHOD RemessaArg           DESCRIPTION "<b>Método de remessa da Nfe do Brasil para o fisco</b><br><br>Este método deve ser utilizado para o envio das Facturas Electrônica de Exportacion da Argentina para o Fisco.<br>"
	WSMETHOD CheckPermisoArg      DESCRIPTION "<b>Verifica la existencia de la permiso/pais de destinación de embarque ingresado</b>"
	WSMETHOD GetTipoCBTeArg       DESCRIPTION "<b>Recupera el listado de los tipos de comprobante y su codigo utilizables en servicio de autorizacion</b>"
	WSMETHOD GetTipoExpoArg       DESCRIPTION "<b>Recupera el listado de los tipos de exportacion y sus codigo utilizables en servicio de autorizacion</b>"
	WSMETHOD GetDstPaisArg        DESCRIPTION "<b>Recupera el listado de paises</b>"
	WSMETHOD GetDstCuitArg        DESCRIPTION "<b>Recupera el listado de las cuits de los paises de destinacion</b>"
	WSMETHOD DummyArg       	  DESCRIPTION "<b>Metodo dummy para verificacion de funcionamiento</b>"
	WSMETHOD GetCMPArg       	  DESCRIPTION "<b>Recupera los datos completos de un comprobante ya autorizado</b>"
	WSMETHOD GetLastCMPArg        DESCRIPTION "<b>Recupera el ultimos comprobante autorizado</b>"
	WSMETHOD GetLastIDArg         DESCRIPTION "<b>Recupera el ultimo ID y su fecha</b>"
	WSMETHOD GetPARCtzArg         DESCRIPTION "<b>Recupera la cotizacion de la moneda consultada y su fecha.</b>"
	WSMETHOD GetIdiomasArg        DESCRIPTION "<b>Recupera el listado de los idiomas y sus codigos utilizables en servicio de autorizacion</b>"
	WSMETHOD GetIncotermsArg      DESCRIPTION "<b>Recupera el listado Incoterms utilizables en servicio de autorizacion</b>"
 	WSMETHOD GetPARMonArg         DESCRIPTION "<b>Recupera el listado de monedas y su codigo utilizables en servicio de autorizacion</b>"
	WSMETHOD GetPtoVentaArg       DESCRIPTION "<b>Recupera el listado de los puntos de venta registrados para Factura electronica de exportacion - WS y su estado</b>"
	WSMETHOD GetPARUMedArg        DESCRIPTION "<b>ecupera el listado de las unidades de medida y su codigo utilizables en servicio de autorizacion</b>"
	WSMETHOD MONITORLOC			  DESCRIPTION "<b>Método de monitoramento do situação da Factura Eletrônica de Exportacion da Argentina  por faixa de nota</b><br><br>Este método deve ser utilizado para monitorar a situação da Factura, onde poderá ser observado o número de autorização (CAE), as mensagens de erro e a sugestão do sistema.<br>A aplicação deve restringir o número máximo de Factura do intervalo para que o serviço não seja interrompido por timeout.<br>"	
ENDWSSERVICE

WSMETHOD GetAuthRem WSRECEIVE UserToken,Id_Ent,DateTimeExp,DateTimeGer  WSSEND  RespAuth  WSSERVICE NFESLOC

	Local lRetorno   := .T.
	Local cAmbient   := 0
	Local cXml       := ""
	Local cAviso     := ""
	Local cErro      := ""
	Local cExpira	 := ""	
	Local cTime		 := ""
	Local dData		 

	Private oXml
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa o ambiente                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	DEFAULT Self:RespAuth:SOURCE		:=""
	DEFAULT Self:RespAuth:DESTINATION	:=""
	DEFAULT Self:RespAuth:UNIQUEID		:=""
	DEFAULT Self:RespAuth:GENERATION	:=""
	DEFAULT Self:RespAuth:EXPIRATION	:=""
	DEFAULT Self:RespAuth:TOKEN			:=""
	DEFAULT Self:RespAuth:SIGN			:=""
	
	InitSped()
	InitNfeLoc()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Parametros                                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Self:UserToken == "TOTVS" .And. Select("SPED000L")<>0	
		cAmbient := LocGetMv("MV_AMBIENT",Self:ID_ENT)
		cMvExpira	 := "MV_EXPIRA"
 
       	cExpira:= LocGetMv(cMvExpira,Self:ID_ENT) 
		If lRetorno
			If !Empty(Self:ID_ENT)
				DbSelectArea("SPED001L")
				dbSetOrder(1)
				If !DbSeek(Self:ID_ENT)
					SetSoapFault("TOTVS SPED Services","001 - Codigo da entidade invalido")
					lRetorno := .F.
				EndIf
			Else
				SetSoapFault("TOTVS SPED Services","002 - Codigo da entidade em branco")
				lRetorno := .F.	
			EndIf
		EndIf
		If lRetorno
			If Empty(Self:DateTimeExp) .Or. At("-",Self:DateTimeExp) != 5 .Or. At("T",Self:DateTimeExp)!=11 .Or. Rat("-",Self:DateTimeExp) != 8;
				.Or. At(":",Self:DateTimeExp) != 14 .Or. RAt(":",Self:DateTimeExp) != 17 				
				SetSoapFault("TOTVS SPED Services","003 - Data e Hora Expiração em branco ou no formato incorreto")
				lRetorno := .F.
		    EndIf
		EndIf
		If lRetorno
			If Empty(Self:DateTimeGer) .Or. At("-",Self:DateTimeGer) != 5 .Or. At("T",Self:DateTimeGer)!=11 .Or. Rat("-",Self:DateTimeGer) != 8;
				.Or. At(":",Self:DateTimeGer) != 14 .Or. RAt(":",Self:DateTimeGer) != 17 				
				SetSoapFault("TOTVS SPED Services","008 - Data e Hora de geração em branco ou no formato incorreto")
				lRetorno := .F.
		    EndIf
		EndIf
		If lRetorno 
			Begin Transaction                                      
				If !Empty(cExpira) .And. LocConsVen(cExpira,@dData,@cTime)
					SetSoapFault("TOTVS SPED Services","005 - Autroização ainda não expirou, vencimento em: Data = "+SpedDateConv(dData)+" Hora = "+cTime)
					lRetorno := .F.			
				Else
					cId	 	:= LocGetMv("MV_NFEIDLT",Self:Id_ent)
					DEFAULT cId := "0"                   
					cId 	:= StrZero(Val(cId)+1,9)
					cXml:= LocXmlAuth(cId,Self:Id_ent,Self:DateTimeExp,Self:DateTimeGer,@cErro)
					                             
					If !Empty (cXml) .And. Empty(cErro)
						oWs:= WSLoginCMSService():New()
						oWs:_URL         := LocGetUrl(cAmbient,"LoginCms","ARG")
						oWs:cin0	     := cXml									
						lWs:= oWs:loginCms()
						
						If lWs <> Nil .And. lWs
							oXml := TSSXmlParser(EncodeUTF8(oWs:cloginCmsReturn),"_",@cErro,@cAviso)
							If Type("oXml:_LOGINTICKETRESPONSE:_CREDENTIALS") <> "U"
								Self:RespAuth:SOURCE		:=Alltrim(oXml:_LOGINTICKETRESPONSE:_HEADER:_SOURCE:TEXT)
								Self:RespAuth:DESTINATION	:=Alltrim(oXml:_LOGINTICKETRESPONSE:_HEADER:_DESTINATION:TEXT)
								Self:RespAuth:UNIQUEID		:=Alltrim(oXml:_LOGINTICKETRESPONSE:_HEADER:_UNIQUEID:TEXT)
								Self:RespAuth:GENERATION	:=Alltrim(oXml:_LOGINTICKETRESPONSE:_HEADER:_GENERATIONTIME:TEXT)
								Self:RespAuth:EXPIRATION	:=Alltrim(oXml:_LOGINTICKETRESPONSE:_HEADER:_EXPIRATIONTIME:TEXT)
								Self:RespAuth:TOKEN			:=Alltrim(oXml:_LOGINTICKETRESPONSE:_CREDENTIALS:_TOKEN:TEXT)
								Self:RespAuth:SIGN			:=Alltrim(oXml:_LOGINTICKETRESPONSE:_CREDENTIALS:_SIGN:TEXT)
								
								// Realiza a gravação do Token e Sign na tabela de entidades e grava a data de expiração no parâmetro MV_EXPIRA
								LocPutMv(cMvExpira,Self:ID_ENT,Self:RespAuth:EXPIRATION) 
								DbSelectArea("SPED001L")
								dbSetOrder(1)
								DbSeek(Self:ID_ENT)
								RecLock("SPED001L",.F.)
								SPED001L->TOKEN	:= Self:RespAuth:TOKEN
								SPED001L->SIGN	:= Self:RespAuth:SIGN	
					            SPED001L->(MsUnlock())							
							EndIf
						Else
							//Caso falhe devolve o soupFault com o erro.
							cCodErr:= GetWscError(2)
							cErro  := GetWscError(3)
							DEFAULT cErro   := "Erro indeterminado com o WSAA"
							DEFAULT cCodErr := "999"
							SetSoapFault("TOTVS SPED Services","006 - Erro na Comunicação com o WSAA: " +cCodErr+" - " + cErro)
							lRetorno := .F.
						EndIf	
					Else 
						SetSoapFault("TOTVS SPED Services","007 - Erro na Assinatura da Mensagem: " + cErro)
						lRetorno := .F.			
					EndIf	
				EndIf
			End Transaction	
		EndIf
	Else
		If Select("SPED00L")==0
			SetSoapFault("TOTVS SPED Services","Bad configuration"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"SPED_WSNFELOC não encontrou a tabela SPED000L. Verifique se o TOTVS SERVICE SPED foi devidamente configurado."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: GetAuthRem.")
		Else	
			SetSoapFault("TOTVS SPED Services","SPED_WSNFELOC Invalid Token"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Verifique o User Token."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: GetAuthRem.")
		EndIf
		lRetorno := .F.
	EndIf
	FinishNfeSped()
	Return(FinishSped(lRetorno))

WSMETHOD CheckPermisoArg WSRECEIVE UserToken,Id_Ent,IdPermiso,DSt_Merc  WSSEND  PERMISS  WSSERVICE NFESLOC

	Local lRetorno 	:= .T.                       
	Local aLocAuth	:= {} 
	Local cCodErr	:= ""
	Local cErro  	:= ""                        
	Local oWs
	
	Private oXml

	InitSped()
	InitNfeLoc()
	
	If Self:UserToken == "TOTVS" .And. Select("SPED000L")<>0
		cAmbient := LocGetMv("MV_AMBIENT",Self:ID_ENT)
 		If lRetorno
			If !Empty(Self:ID_ENT)
				DbSelectArea("SPED001L")
				dbSetOrder(1)
				If !DbSeek(Self:ID_ENT)
					SetSoapFault("TOTVS SPED Services","001 - Codigo da entidade invalido")
					lRetorno := .F.
				EndIf
			Else
				SetSoapFault("TOTVS SPED Services","002 - Codigo da entidade em branco")
				lRetorno := .F.	
			EndIf
		EndIf
		If lRetorno
			If Empty(Self:IdPermiso)
				SetSoapFault("TOTVS SPED Services","003 - Código de permiso de embarque em branco.")
				lRetorno := .F.
		    EndIf
		EndIf                                                                                     
		If lRetorno
			If Empty(Self:IdPermiso)
				SetSoapFault("TOTVS SPED Services","004 - Pais de destino de la mercaderia em branco.")
				lRetorno := .F.
		    EndIf
		EndIf                                                                          
		If lRetorno
			Begin Transaction
				aLocAuth:= GetAutInfo(Self:Id_Ent)
				If aLocAuth[4]
					oWs:= WSArgFacturaExport():New()	
					oWs:_URL         	:= LocGetUrl(cAmbient,"FacEleEx","ARG")
					oWs:CID_PERMISO  	:= Alltrim(Self:IdPermiso)
					oWs:NDST_MERC	 	:= Self:DSt_Merc
					oWs:OWSAUTH:CSIGN	:= aLocAuth[3]
					oWs:OWSAUTH:CTOKEN  := aLocAuth[2] 
					oWs:OWSAUTH:NCUIT	:= Val(aLocAuth[1])
					
					lWs :=oWs:FEXCheck_Permiso()
					
					If lws<> Nil .And. lWs
						oXml := oWs:OWSFEXCHECK_PERMISORESULT
						If Type("oXml:OWSFEXRESULTGET") <> "U"
							Self:PERMISS:STATUS := 	 oXml:OWSFEXRESULTGET:CSTATUS
						Else	
							If Type("oXml:_FEXERR") <> "U"
								Self:PERMISS:ERROS:ERRCODE := 	 Val(oXml:_FEXERR:_ERRCODE:TEXT)
								Self:PERMISS:ERROS:ERRMSG  := 	 oXml:_FEXERR:_ERRMSG:TEXT                    	
							EndIF
							If Type("oXml:_FEXEVENTS") <> "U"
                            	Self:PERMISS:EVENTS:EVENTCODE :=	 oXml:_FEXEVENTS:_EVENTCODE:TEXT
                            	Self:PERMISS:EVENTS:EVENTMSG :=	 oXml:_FEXEVENTS:_EVENTMSG:TEXT
							Endif
						EndIf		 														
					Else              
						//Caso falhe devolve o soupFault com o erro.
						cCodErr:= GetWscError(2)
						cErro  := GetWscError(3)
						DEFAULT cErro   := "Erro indeterminado com o WSAA"
						DEFAULT cCodErr := "999"
						SetSoapFault("TOTVS SPED Services","006 - Erro na Comunicação com o WSFEX: " +cCodErr+" - " + cErro)
						lRetorno := .F.
					EndIF	
                Else
                	SetSoapFault("TOTVS SPED Services","005 - Não foi possivel encontrar as informações de Autorização da Entidade - "+Self:Id_Ent+" . Refazer a configuração do Método GetAuthRem.")
					lRetorno := .F.            
                EndIf
	    	End Transaction  
		EndIf	
	Else
		If Select("SPED000L")==0
			SetSoapFault("TOTVS SPED Services","Bad configuration"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"SPED_WSNFELOC não encontrou a tabela SPED000L. Verifique se o TOTVS SERVICE SPED foi devidamente configurado."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: CheckPermisoArg.")
		Else	
			SetSoapFault("TOTVS SPED Services","SPED_WSNFELOC Invalid Token"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Verifique o User Token."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: CheckPermisoArg.")
		EndIf
		lRetorno := .F.
	EndIf


	Return(FinishSped(lRetorno))


WSMETHOD RemessaArg WSRECEIVE UserToken,Id_Ent,LocNFe WSSEND  LOCNFID  WSSERVICE NFESLOC

	Local lRetorno 	:= .T.                       
	Local cErro  	:= ""                        
	Local nx		:=0
	Private oXml
	Private oXMLERP

	InitSped()
	InitNfeLoc()
		
	If Self:UserToken == "TOTVS" .And. Select("SPED000L")<>0
		nAmbiente := Val(LocGetMv("MV_AMBIENT",Self:ID_ENT))
 		If lRetorno
			If !Empty(Self:ID_ENT)
				DbSelectArea("SPED001L")
				dbSetOrder(1)
				If !DbSeek(Self:ID_ENT)
					SetSoapFault("TOTVS SPED Services","001 - Codigo da entidade invalido")
					lRetorno := .F.
				EndIf
			Else
				SetSoapFault("TOTVS SPED Services","002 - Codigo da entidade em branco")
				lRetorno := .F.	
			EndIf
		EndIf                                                                          
		If lRetorno
			Begin Transaction
			For nX := 1 To Len(Self:LocNFe:NOTASLOC)
				cMail     := ""
				cSoapErro := ""
				cErro     := ""
				cAviso    := ""					
				If !Empty(Self:LocNFe:NOTASLOC[nX]:XML) .And. !Empty(Self:LocNFe:NOTASLOC[nX]:ID)
					DbSelectArea("SPED050L")
					dbSetOrder(1)
					If DbSeek(Self:ID_ENT+Self:LocNFe:NOTASLOC[nX]:ID)
						If SPED050L->(SimpleLock())
							If SPED050L->STATUS==6 .AND. nAmbiente==1 .AND. SPED050L->AMBIENTE==2
								lTravou := .T.							
							Else
								If SPED050L->STATUS==3 .Or. SPED050L->STATUS==1 .Or. SPED050L->STATUS==5
									RecLock("SPED050L")
									lTravou := .T.
								Else
									lTravou := .F.
								EndIf
							EndIf
						Else
							lTravou := .F.
						EndIf
					Else
						RecLock("SPED050L",.T.)
						lTravou := .T.
					EndIf
					If lTravou                              
						SPED050L->ID_ENT    := Self:ID_ENT
						SPED050L->NFE_ID    := Self:LocNFe:NOTASLOC[nX]:ID
						SPED050L->DATE_NFE  := Date()
						SPED050L->TIME_NFE  := Time()
						SPED050L->AMBIENTE  := nAmbiente
						SPED050L->STATUS    := 2//IIF(SPED050L->STATUS==7,7,1)
						SPED050L->XML_ERP   := Self:LocNFe:NOTASLOC[nX]:XML
						SPED050L->XML_SIG   := ""
						SPED050L->XML_SIGCAN:= ""					
						SPED050L->(MsUnlock())                        
						aadd(Self:LOCNFID:ID,AllTrim(Self:LocNFe:NOTASLOC[nX]:ID))
					EndIf
				EndIf
				SPED050L->(MsUnlock())		
			Next nx
			End Transaction		 	
    	Else
               	SetSoapFault("TOTVS SPED Services","005 - Não foi possivel encontrar as informações de Autorização da Entidade - "+Self:Id_Ent+" . Refazer a configuração do Método GetAuthRem.")
	 		lRetorno := .F.           
	 	EndIf
	Else
		If Select("SPED000L")==0
			SetSoapFault("TOTVS SPED Services","Bad configuration"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"SPED_WSNFELOC não encontrou a tabela SPED000. Verifique se o TOTVS SERVICE SPED foi devidamente configurado."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: RemessaArg.")
		Else	
			SetSoapFault("TOTVS SPED Services","SPED_WSNFELOC Invalid Token"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Verifique o User Token."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: RemessaArg.")
		EndIf
		lRetorno := .F.
	EndIf


	Return(FinishSped(lRetorno))


WSMETHOD GetTipoCBTeArg WSRECEIVE UserToken,Id_Ent  WSSEND  TIPOCBTE  WSSERVICE NFESLOC

	Local lRetorno 	:= .T.                       
	Local aLocAuth	:= {} 
	Local cCodErr	:= ""
	Local cErro  	:= ""                        
	Local Nx		:= 0
	Local oWs                   
	
	
	Private oXml                                             
	Private aRet

	InitSped()
	InitNfeLoc()
	
	If Self:UserToken == "TOTVS" .And. Select("SPED000L")<>0
		cAmbient := LocGetMv("MV_AMBIENT",Self:ID_ENT)
 		If lRetorno
			If !Empty(Self:ID_ENT)
				DbSelectArea("SPED001L")
				dbSetOrder(1)
				If !DbSeek(Self:ID_ENT)
					SetSoapFault("TOTVS SPED Services","001 - Codigo da entidade invalido")
					lRetorno := .F.
				EndIf
			Else
				SetSoapFault("TOTVS SPED Services","002 - Codigo da entidade em branco")
				lRetorno := .F.	
			EndIf
		EndIf                                                                      
		If lRetorno
			Begin Transaction
				aLocAuth:= GetAutInfo(Self:Id_Ent)
				If aLocAuth[4]
					oWs:= WSArgFacturaExport():New()	
					oWs:_URL         	:= LocGetUrl(cAmbient,"FacEleEx","ARG")
					oWs:OWSAUTH:CSIGN	:= aLocAuth[3]
					oWs:OWSAUTH:CTOKEN  := aLocAuth[2] 
					oWs:OWSAUTH:NCUIT	:= Val(aLocAuth[1])
					
					lWs :=oWs:FEXGetPARAM_Tipo_Cbte()
					
					If lws<> Nil .And. lWs
						oXml := oWs:OWSFEXGETPARAM_TIPO_CBTERESULT
						If Type("oXml:OWSFEXRESULTGET") <> "U"
							If Type("oXml:OWSFEXRESULTGET:OWSCLSFEXRESPONSE_TIPO_CBTE") == "A"
								aRet := oXml:OWSFEXRESULTGET:OWSCLSFEXRESPONSE_TIPO_CBTE
							Else
							 	aRet := {oXml:OWSFEXRESULTGET:OWSCLSFEXRESPONSE_TIPO_CBTE}
							EndIf	          
							For Nx:= 1 To Len(aRet)	
							    aAdd(Self:TIPOCBTE:TIPOCB,WsClassNew("TIPO_CBTE"))
							    Self:TIPOCBTE:TIPOCB[Nx]:CBTE_DS		:= aRet[nx]:CCBTE_DS
								Self:TIPOCBTE:TIPOCB[Nx]:CBTE_ID 		:= aRet[nx]:NCBTE_ID
								Self:TIPOCBTE:TIPOCB[Nx]:VIG_DESDE  	:= aRet[nx]:CCBTE_VIG_DESDE
								Self:TIPOCBTE:TIPOCB[Nx]:VIG_HASTA  	:= aRet[nx]:CCBTE_VIG_HASTA
							Next nx
						Else	
							If Type("oXml:OWSFEXERR") <> "U"
								Self:TIPOCBTE:ERROS:ERRCODE := 	 oXml:OWSFEXERR:NERRCODE
								Self:TIPOCBTE:ERROS:ERRMSG  := 	 oXml:OWSFEXERR:CERRMSG                    	
							EndIF
							If Type("oXml:OWSFEXEVENTS") <> "U"
                            	Self:TIPOCBTE:EVENTS:EVENTCODE :=	 oXml:OWSFEXEVENTS:NEVENTCODE
                            	Self:TIPOCBTE:EVENTS:EVENTMSG  :=	 oXml:OWSFEXEVENTS:CEVENTMSG
							Endif
						EndIf		 														
					Else              
						//Caso falhe devolve o soupFault com o erro.
						cCodErr:= GetWscError(2)
						cErro  := GetWscError(3)
						DEFAULT cErro   := "Erro indeterminado com o WSAA"
						DEFAULT cCodErr := "999"
						SetSoapFault("TOTVS SPED Services","004 - Erro na Comunicação com o WSFEX: " +cCodErr+" - " + cErro)
						lRetorno := .F.
					EndIF	
                Else
                	SetSoapFault("TOTVS SPED Services","003 - Não foi possivel encontrar as informações de Autorização da Entidade - "+Self:Id_Ent+" . Refazer a configuração do Método GetAuthRem.")
					lRetorno := .F.            
                EndIf
	    	End Transaction  
		EndIf	
	Else
		If Select("SPED000L")==0
			SetSoapFault("TOTVS SPED Services","Bad configuration"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"SPED_WSNFELOC não encontrou a tabela SPED000L. Verifique se o TOTVS SERVICE SPED foi devidamente configurado."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: GetTipoCBTeArg.")
		Else	
			SetSoapFault("TOTVS SPED Services","SPED_WSNFELOC Invalid Token"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Verifique o User Token."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: GetTipoCBTeArg.")
		EndIf
		lRetorno := .F.
	EndIf

Return(FinishSped(lRetorno))


WSMETHOD GetTipoExpoArg WSRECEIVE UserToken,Id_Ent				  WSSEND  TIPOEXP  WSSERVICE NFESLOC

	Local lRetorno 	:= .T.                       
	Local aLocAuth	:= {} 
	Local cCodErr	:= ""
	Local cErro  	:= ""                        
	Local Nx		:= 0
	Local oWs                   
	
	
	Private oXml                                             
	Private aRet

	InitSped()
	InitNfeLoc()
	
	If Self:UserToken == "TOTVS" .And. Select("SPED000L")<>0
		cAmbient := LocGetMv("MV_AMBIENT",Self:ID_ENT)
 		If lRetorno
			If !Empty(Self:ID_ENT)
				DbSelectArea("SPED001L")
				dbSetOrder(1)
				If !DbSeek(Self:ID_ENT)
					SetSoapFault("TOTVS SPED Services","001 - Codigo da entidade invalido")
					lRetorno := .F.
				EndIf
			Else
				SetSoapFault("TOTVS SPED Services","002 - Codigo da entidade em branco")
				lRetorno := .F.	
			EndIf
		EndIf                                                                      
		If lRetorno
			Begin Transaction
				aLocAuth:= GetAutInfo(Self:Id_Ent)
				If aLocAuth[4]
					oWs:= WSArgFacturaExport():New()	
					oWs:_URL         	:= LocGetUrl(cAmbient,"FacEleEx","ARG")
					oWs:OWSAUTH:CSIGN	:= aLocAuth[3]
					oWs:OWSAUTH:CTOKEN  := aLocAuth[2] 
					oWs:OWSAUTH:NCUIT	:= Val(aLocAuth[1])
					
					lWs :=oWs:FEXGetPARAM_Tipo_Expo()
					
					If lws<> Nil .And. lWs
						oXml := oWs:OWSFEXGETPARAM_TIPO_EXPORESULT
						If Type("oXml:OWSFEXRESULTGET") <> "U"
							If Type("oXml:OWSFEXRESULTGET:OWSCLSFEXRESPONSE_TEX") == "A"
								aRet := oXml:OWSFEXRESULTGET:OWSCLSFEXRESPONSE_TEX
							Else
							 	aRet := {oXml:OWSFEXRESULTGET:OWSCLSFEXRESPONSE_TEX}
							EndIf	          
							For Nx:= 1 To Len(aRet)	
							    aAdd(Self:TIPOEXP:TIPOTEX,WsClassNew("TIPO_EXPO"))
							    Self:TIPOEXP:TIPOTEX[Nx]:TEX_DS			:= aRet[nx]:CTEX_DS
								Self:TIPOEXP:TIPOTEX[Nx]:TEX_ID 		:= aRet[nx]:NTEX_ID
								Self:TIPOEXP:TIPOTEX[Nx]:TEX_DESDE  	:= aRet[nx]:CTEX_VIG_DESDE
								Self:TIPOEXP:TIPOTEX[Nx]:TEX_HASTA  	:= aRet[nx]:CTEX_VIG_HASTA
							Next nx
						Else	
							If Type("oXml:OWSFEXERR") <> "U"
								Self:TIPOEXP:ERROS:ERRCODE := 	 oXml:OWSFEXERR:NERRCODE
								Self:TIPOEXP:ERROS:ERRMSG  := 	 oXml:OWSFEXERR:CERRMSG                    	
							EndIF
							If Type("oXml:OWSFEXEVENTS") <> "U"
                            	Self:TIPOEXP:EVENTS:EVENTCODE  :=	 oXml:OWSFEXEVENTS:NEVENTCODE
                            	Self:TIPOEXP:EVENTS:EVENTMSG   :=	 oXml:OWSFEXEVENTS:CEVENTMSG
							Endif
						EndIf		 														
					Else              
						//Caso falhe devolve o soupFault com o erro.
						cCodErr:= GetWscError(2)
						cErro  := GetWscError(3)
						DEFAULT cErro   := "Erro indeterminado com o WSAA"
						DEFAULT cCodErr := "999"
						SetSoapFault("TOTVS SPED Services","004 - Erro na Comunicação com o WSFEX: " +cCodErr+" - " + cErro)
						lRetorno := .F.
					EndIF	
                Else
                	SetSoapFault("TOTVS SPED Services","003 - Não foi possivel encontrar as informações de Autorização da Entidade - "+Self:Id_Ent+" . Refazer a configuração do Método GetAuthRem.")
					lRetorno := .F.            
                EndIf
	    	End Transaction  
		EndIf	
	Else
		If Select("SPED000L")==0
			SetSoapFault("TOTVS SPED Services","Bad configuration"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"SPED_WSNFELOC não encontrou a tabela SPED000L. Verifique se o TOTVS SERVICE SPED foi devidamente configurado."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: GetTipoExpoArg.")
		Else	
			SetSoapFault("TOTVS SPED Services","SPED_WSNFELOC Invalid Token"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Verifique o User Token."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: GetTipoExpoArg.")
		EndIf
		lRetorno := .F.
	EndIf

Return(FinishSped(lRetorno))

WSMETHOD GetDstPaisArg WSRECEIVE UserToken,Id_Ent 	 	 WSSEND  DSTPAIS  WSSERVICE NFESLOC

	Local lRetorno 	:= .T.                       
	Local aLocAuth	:= {} 
	Local cCodErr	:= ""
	Local cErro  	:= ""                        
	Local Nx		:= 0
	Local oWs                   
	
	Private oXml                                             
	Private aRet

	InitSped()
	InitNfeLoc()
	
	If Self:UserToken == "TOTVS" .And. Select("SPED000L")<>0
		cAmbient := LocGetMv("MV_AMBIENT",Self:ID_ENT)
 		If lRetorno
			If !Empty(Self:ID_ENT)
				DbSelectArea("SPED001L")
				dbSetOrder(1)
				If !DbSeek(Self:ID_ENT)
					SetSoapFault("TOTVS SPED Services","001 - Codigo da entidade invalido")
					lRetorno := .F.
				EndIf
			Else
				SetSoapFault("TOTVS SPED Services","002 - Codigo da entidade em branco")
				lRetorno := .F.	
			EndIf
		EndIf                                                                      
		If lRetorno
			Begin Transaction
				aLocAuth:= GetAutInfo(Self:Id_Ent)
				If aLocAuth[4]
					oWs:= WSArgFacturaExport():New()	
					oWs:_URL         	:= LocGetUrl(cAmbient,"FacEleEx","ARG")
					oWs:OWSAUTH:CSIGN	:= aLocAuth[3]
					oWs:OWSAUTH:CTOKEN  := aLocAuth[2] 
					oWs:OWSAUTH:NCUIT	:= Val(aLocAuth[1])
					
					lWs :=oWs:FEXGetPARAM_DST_pais()
					
					If lws<> Nil .And. lWs
						oXml := oWs:OWSFEXGETPARAM_DST_PAISRESULT
						If Type("oXml:OWSFEXRESULTGET") <> "U"
							If Type("oXml:OWSFEXRESULTGET:OWSCLSFEXRESPONSE_DST_PAIS") == "A"
								aRet := oXml:OWSFEXRESULTGET:OWSCLSFEXRESPONSE_DST_PAIS
							Else
							 	aRet := {oXml:OWSFEXRESULTGET:OWSCLSFEXRESPONSE_DST_PAIS}
							EndIf	          
							For Nx:= 1 To Len(aRet)	
							    aAdd(Self:DSTPAIS:DSTPAIS,WsClassNew("LISTAPAIS"))
							    Self:DSTPAIS:DSTPAIS[Nx]:DST_DS			:= aRet[nx]:CDST_DS
								Self:DSTPAIS:DSTPAIS[Nx]:DST_COD 		:= aRet[nx]:CDST_CODIGO
							Next nx
						Else	
							If Type("oXml:OWSFEXERR") <> "U"
								Self:DSTPAIS:ERROS:ERRCODE := 	 oXml:OWSFEXERR:NERRCODE
								Self:DSTPAIS:ERROS:ERRMSG  := 	 oXml:OWSFEXERR:CERRMSG                    	
							EndIF
							If Type("oXml:OWSFEXEVENTS") <> "U"
                            	Self:DSTPAIS:EVENTS:EVENTCODE  :=	 oXml:OWSFEXEVENTS:NEVENTCODE
                            	Self:DSTPAIS:EVENTS:EVENTMSG   :=	 oXml:OWSFEXEVENTS:CEVENTMSG
							Endif
						EndIf		 														
					Else              
						//Caso falhe devolve o soupFault com o erro.
						cCodErr:= GetWscError(2)
						cErro  := GetWscError(3)
						DEFAULT cErro   := "Erro indeterminado com o WSAA"
						DEFAULT cCodErr := "999"
						SetSoapFault("TOTVS SPED Services","004 - Erro na Comunicação com o WSFEX: " +cCodErr+" - " + cErro)
						lRetorno := .F.
					EndIF	
                Else
                	SetSoapFault("TOTVS SPED Services","003 - Não foi possivel encontrar as informações de Autorização da Entidade - "+Self:Id_Ent+" . Refazer a configuração do Método GetAuthRem.")
					lRetorno := .F.            
                EndIf
	    	End Transaction  
		EndIf	
	Else
		If Select("SPED000L")==0
			SetSoapFault("TOTVS SPED Services","Bad configuration"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"SPED_WSNFELOC não encontrou a tabela SPED000L. Verifique se o TOTVS SERVICE SPED foi devidamente configurado."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: GetDstPaisArg.")
		Else	
			SetSoapFault("TOTVS SPED Services","SPED_WSNFELOC Invalid Token"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Verifique o User Token."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: GetDstPaisArg.")
		EndIf
		lRetorno := .F.
	EndIf

Return(FinishSped(lRetorno))


WSMETHOD GetDstCuitArg WSRECEIVE UserToken,Id_Ent				  WSSEND  DSTCUIT  WSSERVICE NFESLOC

	Local lRetorno 	:= .T.                       
	Local aLocAuth	:= {} 
	Local cCodErr	:= ""
	Local cErro  	:= ""                        
	Local Nx		:= 0
	Local oWs                   
	
	Private oXml                                             
	Private aRet

	InitSped()
	InitNfeLoc()
	
	If Self:UserToken == "TOTVS" .And. Select("SPED000L")<>0
		cAmbient := LocGetMv("MV_AMBIENT",Self:ID_ENT)
 		If lRetorno
			If !Empty(Self:ID_ENT)
				DbSelectArea("SPED001L")
				dbSetOrder(1)
				If !DbSeek(Self:ID_ENT)
					SetSoapFault("TOTVS SPED Services","001 - Codigo da entidade invalido")
					lRetorno := .F.
				EndIf
			Else
				SetSoapFault("TOTVS SPED Services","002 - Codigo da entidade em branco")
				lRetorno := .F.	
			EndIf
		EndIf
		If lRetorno
			Begin Transaction
				aLocAuth:= GetAutInfo(Self:Id_Ent)
				If aLocAuth[4]
					oWs:= WSArgFacturaExport():New()	
					oWs:_URL         	:= LocGetUrl(cAmbient,"FacEleEx","ARG")
					oWs:OWSAUTH:CSIGN	:= aLocAuth[3]
					oWs:OWSAUTH:CTOKEN  := aLocAuth[2] 
					oWs:OWSAUTH:NCUIT	:= Val(aLocAuth[1])
					
					lWs :=oWs:FEXGetPARAM_DST_CUIT()
					
					If lws<> Nil .And. lWs
						oXml :=	oWs:OWSFEXGetPARAM_DST_CUITResult
						If Type("oXml:OWSFEXRESULTGET") <> "U"
							If Type("oXml:OWSFEXRESULTGET:OWSCLSFEXRESPONSE_DST_CUIT") == "A"
								aRet := oXml:OWSFEXRESULTGET:OWSCLSFEXRESPONSE_DST_CUIT
							Else
							 	aRet := {oXml:OWSFEXRESULTGET:OWSCLSFEXRESPONSE_DST_CUIT}
							EndIf	          
							For Nx:= 1 To Len(aRet)	
							    aAdd(Self:DSTCUIT:DSTCUIT,WsClassNew("LISTACUIT"))
							    Self:DSTCUIT:DSTCUIT[Nx]:DST_CUIT		:= aRet[nx]:NDST_CUIT
								Self:DSTCUIT:DSTCUIT[Nx]:DST_DS 		:= aRet[nx]:CDST_DS
							Next nx
						Else	
							If Type("oXml:OWSFEXERR") <> "U"
								Self:DSTCUIT:ERROS:ERRCODE := 	 oXml:OWSFEXERR:NERRCODE
								Self:DSTCUIT:ERROS:ERRMSG  := 	 oXml:OWSFEXERR:CERRMSG                    	
							EndIF
							If Type("oXml:OWSFEXEVENTS") <> "U"
                            	Self:DSTCUIT:EVENTS:EVENTCODE  :=	 oXml:OWSFEXEVENTS:NEVENTCODE
                            	Self:DSTCUIT:EVENTS:EVENTMSG   :=	 oXml:OWSFEXEVENTS:CEVENTMSG
							Endif
						EndIf		 														
					Else              
						//Caso falhe devolve o soupFault com o erro.
						cCodErr:= GetWscError(2)
						cErro  := GetWscError(3)
						DEFAULT cErro   := "Erro indeterminado com o WSAA"
						DEFAULT cCodErr := "999"
						SetSoapFault("TOTVS SPED Services","004 - Erro na Comunicação com o WSFEX: " +cCodErr+" - " + cErro)
						lRetorno := .F.
					EndIF	
                Else
                	SetSoapFault("TOTVS SPED Services","003 - Não foi possivel encontrar as informações de Autorização da Entidade - "+Self:Id_Ent+" . Refazer a configuração do Método GetAuthRem.")
					lRetorno := .F.            
                EndIf
	    	End Transaction  
		EndIf	
	Else
		If Select("SPED000L")==0
			SetSoapFault("TOTVS SPED Services","Bad configuration"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"SPED_WSNFELOC não encontrou a tabela SPED000L. Verifique se o TOTVS SERVICE SPED foi devidamente configurado."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: GetDstCuitArg.")
		Else	
			SetSoapFault("TOTVS SPED Services","SPED_WSNFELOC Invalid Token"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Verifique o User Token."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: GetDstCuitArg.")
		EndIf
		lRetorno := .F.
	EndIf

Return(FinishSped(lRetorno))


WSMETHOD DummyArg WSRECEIVE UserToken,Id_Ent  WSSEND  DUMMY  WSSERVICE NFESLOC

	Local lRetorno 	:= .T.                       
	Local cCodErr	:= ""
	Local cErro  	:= ""                        
	Local oWs                   
	
	Private oXml                                             
	Private aRet

	InitSped()
	InitNfeLoc()
	
	If Self:UserToken == "TOTVS" .And. Select("SPED000L")<>0
		cAmbient := LocGetMv("MV_AMBIENT",Self:ID_ENT)
 		If lRetorno
			If !Empty(Self:ID_ENT)
				DbSelectArea("SPED001L")
				dbSetOrder(1)
				If !DbSeek(Self:ID_ENT)
					SetSoapFault("TOTVS SPED Services","001 - Codigo da entidade invalido")
					lRetorno := .F.
				EndIf
			Else
				SetSoapFault("TOTVS SPED Services","002 - Codigo da entidade em branco")
				lRetorno := .F.	
			EndIf
		EndIf                                                                      
		If lRetorno
			Begin Transaction
				oWs:= WSArgFacturaExport():New()	
				oWs:_URL         	:= LocGetUrl(cAmbient,"FacEleEx","ARG")
							
				lWs :=oWs:FEXDummy()
				
				If lws<> Nil .And. lWs
					oXml :=	oWs:oWSFEXDummyResult
					If Type("oXml") <> "U"
						Self:DUMMY:APPSERVER	:= oXml:CAPPSERVER
						Self:DUMMY:AUTHSERVER	:= oXml:CAUTHSERVER
						Self:DUMMY:DBSERVER		:= oXml:CDBSERVER	
					EndIf		 														
				Else              
					//Caso falhe devolve o soupFault com o erro.
					cCodErr:= GetWscError(2)
					cErro  := GetWscError(3)
					DEFAULT cErro   := "Erro indeterminado com o WSAA"
					DEFAULT cCodErr := "999"
					SetSoapFault("TOTVS SPED Services","003 - Erro na Comunicação com o WSFEX: " +cCodErr+" - " + cErro)
					lRetorno := .F.
				EndIF	
	    	End Transaction  
		EndIf	
	Else
		If Select("SPED000L")==0
			SetSoapFault("TOTVS SPED Services","Bad configuration"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"SPED_WSNFELOC não encontrou a tabela SPED000L. Verifique se o TOTVS SERVICE SPED foi devidamente configurado."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: DummyArg.")
		Else	
			SetSoapFault("TOTVS SPED Services","SPED_WSNFELOC Invalid Token"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Verifique o User Token."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: DummyArg.")
		EndIf
		lRetorno := .F.
	EndIf

Return(FinishSped(lRetorno))


WSMETHOD GetCMPArg WSRECEIVE UserToken,Id_Ent,GetCmp  	WSSEND  COMPROVANTE  WSSERVICE NFESLOC

	Local lRetorno 	:= .T.                       
	Local aLocAuth	:= {} 
	Local cCodErr	:= ""
	Local cErro  	:= ""                        
	Local oWs                   
	
	Private oXml                                             
	Private aRet

	InitSped()
	InitNfeLoc()
	
	If Self:UserToken == "TOTVS" .And. Select("SPED000L")<>0
		cAmbient := LocGetMv("MV_AMBIENT",Self:ID_ENT)
 		If lRetorno
			If !Empty(Self:ID_ENT)
				DbSelectArea("SPED001L")
				dbSetOrder(1)
				If !DbSeek(Self:ID_ENT)
					SetSoapFault("TOTVS SPED Services","001 - Codigo da entidade invalido")
					lRetorno := .F.
				EndIf
			Else
				SetSoapFault("TOTVS SPED Services","002 - Codigo da entidade em branco")
				lRetorno := .F.	
			EndIf
		EndIf
		If lRetorno
			If Empty(Self:GETCMP:TIPO_CBTE)
				SetSoapFault("TOTVS SPED Services","003 - Tipo do Comprovante branco")
				lRetorno := .F.
			ElseIf Empty(Self:GETCMP:PUNTO_VTA)
				SetSoapFault("TOTVS SPED Services","004 - Ponto de Venda em branco")
				lRetorno := .F.	
			ElseIf Empty(Self:GETCMP:CBTE_NRO)
				SetSoapFault("TOTVS SPED Services","005 - Numero do comprovante em branco")
				lRetorno := .F.
			EndIf
		EndIf	
		If lRetorno
			Begin Transaction
				aLocAuth:= GetAutInfo(Self:Id_Ent)
				If aLocAuth[4]
					oWs:= WSArgFacturaExport():New()	
					oWs:_URL         	:= LocGetUrl(cAmbient,"FacEleEx","ARG")
					oWs:OWSAUTH:CSIGN	:= aLocAuth[3]
					oWs:OWSAUTH:CTOKEN  := aLocAuth[2] 
					oWs:OWSAUTH:NCUIT	:= Val(aLocAuth[1])
										
					oWs:CWSCMP	:= LocConsXml(Self:Id_Ent,Self:GETCMP:TIPO_CBTE,Self:GETCMP:PUNTO_VTA,Self:GETCMP:CBTE_NRO)
										
					lWs :=oWs:FEXGetCMP()
					If lws<> Nil .And. lWs
						oXml := oWs:OWSFEXGETCMPRESULT
						If oXml:_FEXERR:_ERRCODE:TEXT == "0"
							COMPROVANTE:COMPAUTH := Encode64('<Cmp>'+XmlSaveStr(oXml:_FEXRESULTGET)+'</Cmp>')
						Else	
							If Type("oXml:_FEXERR") <> "U"
								Self:COMPROVANTE:ERROS:ERRCODE := 	 Val(oXml:_FEXERR:_ERRCODE:TEXT)
								Self:COMPROVANTE:ERROS:ERRMSG  := 	 oXml:_FEXERR:_ERRMSG:TEXT                    	
							EndIF
							If Type("oXml:_FEXEVENTS:") <> "U"
                            	Self:COMPROVANTE:EVENTS:EVENTCODE  :=	 Val(oXml:_FEXEVENTS:_EVENTCODE:TEXT)
                            	Self:COMPROVANTE:EVENTS:EVENTMSG   :=	 oXml:_FEXEVENTS:TEXT
							Endif
						EndIf		 														
					Else              
						//Caso falhe devolve o soupFault com o erro.
						cCodErr:= GetWscError(2)
						cErro  := GetWscError(3)
						DEFAULT cErro   := "Erro indeterminado com o WSAA"
						DEFAULT cCodErr := "999"
						SetSoapFault("TOTVS SPED Services","007 - Erro na Comunicação com o WSFEX: " +cCodErr+" - " + cErro)
						lRetorno := .F.
					EndIF	
                Else
                	SetSoapFault("TOTVS SPED Services","006 - Não foi possivel encontrar as informações de Autorização da Entidade - "+Self:Id_Ent+" . Refazer a configuração do Método GetAuthRem.")
					lRetorno := .F.            
                EndIf
	    	End Transaction  
		EndIf	
	Else
		If Select("SPED000L")==0
			SetSoapFault("TOTVS SPED Services","Bad configuration"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"SPED_WSNFELOC não encontrou a tabela SPED000L. Verifique se o TOTVS SERVICE SPED foi devidamente configurado."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: GetCMPArg.")
		Else	
			SetSoapFault("TOTVS SPED Services","SPED_WSNFELOC Invalid Token"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Verifique o User Token."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: GetCMPArg.")
		EndIf
		lRetorno := .F.
	EndIf

Return(FinishSped(lRetorno))


WSMETHOD GetLastCMPArg WSRECEIVE UserToken,Id_Ent,Pto_Venta,Tipo_Cbte	  WSSEND  LASTCOMP  WSSERVICE NFESLOC

Local lRetorno 	:= .T.                       
	Local aLocAuth	:= {} 
	Local cCodErr	:= ""
	Local cErro  	:= ""                        

	Local oWs                   
	
	Private oXml                                             
	Private aRet

	InitSped()
	InitNfeLoc()
	
	If Self:UserToken == "TOTVS" .And. Select("SPED000L")<>0
		cAmbient := LocGetMv("MV_AMBIENT",Self:ID_ENT)
 		If lRetorno
			If !Empty(Self:ID_ENT)
				DbSelectArea("SPED001L")
				dbSetOrder(1)
				If !DbSeek(Self:ID_ENT)
					SetSoapFault("TOTVS SPED Services","001 - Codigo da entidade invalido")
					lRetorno := .F.
				EndIf
			Else
				SetSoapFault("TOTVS SPED Services","002 - Codigo da entidade em branco")
				lRetorno := .F.	
			EndIf
		EndIf
 		If lRetorno                                                                      
			If Empty(Self:Pto_Venta)             
				SetSoapFault("TOTVS SPED Services","003 - Ponto de Venda em branco")			
				lRetorno := .F.	
			ElseIf Empty(Self:Tipo_Cbte)
				SetSoapFault("TOTVS SPED Services","004 - Tipo de Comprovante em branco")		
				lRetorno := .F.	
			EndIf			
 		EndIf
		If lRetorno
			Begin Transaction
				aLocAuth:= GetAutInfo(Self:Id_Ent)
				If aLocAuth[4]			
					oWs	:= WSArgFacturaExport():New()	
					oWs:_URL:= LocGetUrl(cAmbient,"FacEleEx","ARG")
					cXml := '<Token>'+aLocAuth[2]+'</Token>'
					cXml += '<Sign>'+aLocAuth[3]+'</Sign>'
					cXml += '<Cuit>'+aLocAuth[1]+'</Cuit>'
					cXml += '<Pto_venta>'+Self:Pto_Venta+'</Pto_venta>'
					cXml += '<Tipo_cbte>'+Self:Tipo_Cbte+'</Tipo_cbte>'
					oWs:CWSCMP	:= cXml
												
					lWs :=oWs:FEXGetLast_CMP()
					
					If lws<> Nil .And. lWs
						oXml :=	oWs:OWSFEXGETLAST_CMPRESULT
						If Type("oXml:OWSFEXRESULT_LASTCMP") <> "U"
							Self:LASTCOMP:CBTE_FECHA	:= oXml:OWSFEXRESULT_LASTCMP:CBTE_FECHA
							Self:LASTCOMP:CBTE_NRO		:= oXml:OWSFEXRESULT_LASTCMP:CBTE_NRO
						Else
							If Type("oXml:OWSFEXERR") <> "U"
								Self:LASTCOMP:ERROS:ERRCODE := 	 oXml:OWSFEXERR:NERRCODE
								Self:LASTCOMP:ERROS:ERRMSG  := 	 oXml:OWSFEXERR:CERRMSG
							EndIF
							If Type("oXml:OWSFEXEVENTS") <> "U"
	                           	Self:LASTCOMP:EVENTS:EVENTCODE  :=	 Val(oXml:OWSFEXEVENTS:NEVENTCODE)
	                           	Self:LASTCOMP:EVENTS:EVENTMSG   :=	 oXml:OWSFEXEVENTS:CEVENTMSG
							Endif
						EndIf									 														
					Else								
						//Caso falhe devolve o soupFault com o erro.
						cCodErr:= GetWscError(2)
						cErro  := GetWscError(3)
						DEFAULT cErro   := "Erro indeterminado com o WSAA"
						DEFAULT cCodErr := "999"
						SetSoapFault("TOTVS SPED Services","004 - Erro na Comunicação com o WSFEX: " +cCodErr+" - " + cErro)
						lRetorno := .F.					
					EndIF	
				Else
	               	SetSoapFault("TOTVS SPED Services","006 - Não foi possivel encontrar as informações de Autorização da Entidade - "+Self:Id_Ent+" . Refazer a configuração do Método GetAuthRem.")
					lRetorno := .F.            
	    		EndIf	
	    	End Transaction  
		EndIf	
	Else
		If Select("SPED000L")==0
			SetSoapFault("TOTVS SPED Services","Bad configuration"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"SPED_WSNFELOC não encontrou a tabela SPED000L. Verifique se o TOTVS SERVICE SPED foi devidamente configurado."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: GetLastCMPArg.")
		Else	
			SetSoapFault("TOTVS SPED Services","SPED_WSNFELOC Invalid Token"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Verifique o User Token."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: GetLastCMPArg.")
		EndIf
		lRetorno := .F.
	EndIf                   
	Return(FinishSped(lRetorno))


WSMETHOD GetLastIDArg WSRECEIVE UserToken,Id_Ent 		  WSSEND LASTID  WSSERVICE NFESLOC

	Local lRetorno 	:= .T.                       
	Local aLocAuth	:= {} 
	Local cCodErr	:= ""
	Local cErro  	:= ""                        
	Local oWs
	
	Private oXml

	InitSped()
	InitNfeLoc()
	
	If Self:UserToken == "TOTVS" .And. Select("SPED000L")<>0
		cAmbient := LocGetMv("MV_AMBIENT",Self:ID_ENT)
 		If lRetorno
			If !Empty(Self:ID_ENT)
				DbSelectArea("SPED001L")
				dbSetOrder(1)
				If !DbSeek(Self:ID_ENT)
					SetSoapFault("TOTVS SPED Services","001 - Codigo da entidade invalido")
					lRetorno := .F.
				EndIf
			Else
				SetSoapFault("TOTVS SPED Services","002 - Codigo da entidade em branco")
				lRetorno := .F.	
			EndIf
		EndIf
		If lRetorno
			Begin Transaction
				aLocAuth:= GetAutInfo(Self:Id_Ent)
				If aLocAuth[4]
					oWs:= WSArgFacturaExport():New()	
					oWs:_URL         	:= LocGetUrl(cAmbient,"FacEleEx","ARG")
					oWs:OWSAUTH:CSIGN	:= aLocAuth[3]
					oWs:OWSAUTH:CTOKEN  := aLocAuth[2] 
					oWs:OWSAUTH:NCUIT	:= Val(aLocAuth[1])
					
					lWs :=oWs:FEXGetLast_ID()
					
					If lws<> Nil .And. lWs
						oXml := oWs:OWSFEXGETLAST_IDRESULT
						If Type("oXml:OWSFEXRESULTGET") <> "U"
							Self:LASTID:ID		 := 	 oXml:OWSFEXRESULTGET:NID
						Else	
							If Type("oXml:OWSFEXERR") <> "U"
								Self:LASTID:ERROS:ERRCODE := 	 oXml:OWSFEXERR:NERRCODE
								Self:LASTID:ERROS:ERRMSG  := 	 oXml:OWSFEXERR:CERRMSG                   	
							EndIF
							If Type("oXml:OWSFEXEVENTS") <> "U"
                            	Self:LASTID:EVENTS:EVENTCODE :=	 oXml:OWSFEXEVENTS:NEVENTCODE
                            	Self:LASTID:EVENTS:EVENTMSG :=	 oXml:OWSFEXEVENTS:CEVENTMSG
							Endif
						EndIf		 														
					Else              
						//Caso falhe devolve o soupFault com o erro.
						cCodErr:= GetWscError(2)
						cErro  := GetWscError(3)
						DEFAULT cErro   := "Erro indeterminado com o WSAA"
						DEFAULT cCodErr := "999"
						SetSoapFault("TOTVS SPED Services","004 - Erro na Comunicação com o WSFEX: " +cCodErr+" - " + cErro)
						lRetorno := .F.
					EndIF	
                Else
                	SetSoapFault("TOTVS SPED Services","003 - Não foi possivel encontrar as informações de Autorização da Entidade - "+Self:Id_Ent+" . Refazer a configuração do Método GetAuthRem.")
					lRetorno := .F.            
                EndIf
	    	End Transaction  
		EndIf	
	Else
		If Select("SPED000L")==0
			SetSoapFault("TOTVS SPED Services","Bad configuration"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"SPED_WSNFELOC não encontrou a tabela SPED000L. Verifique se o TOTVS SERVICE SPED foi devidamente configurado."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: GetLastIDArg.")
		Else	
			SetSoapFault("TOTVS SPED Services","SPED_WSNFELOC Invalid Token"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Verifique o User Token."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: GetLastIDArg.")
		EndIf
		lRetorno := .F.
	EndIf

	Return(FinishSped(lRetorno))


WSMETHOD GetPARCtzArg WSRECEIVE UserToken,Id_Ent 			  WSSEND  PARAMCTZ  WSSERVICE NFESLOC

	Local lRetorno 	:= .T.                       
	Local aLocAuth	:= {} 
	Local cCodErr	:= ""
	Local cErro  	:= ""                        
	Local oWs
	
	Private oXml

	InitSped()
	InitNfeLoc()
	
	If Self:UserToken == "TOTVS" .And. Select("SPED000L")<>0
		cAmbient := LocGetMv("MV_AMBIENT",Self:ID_ENT)
 		If lRetorno
			If !Empty(Self:ID_ENT)
				DbSelectArea("SPED001L")
				dbSetOrder(1)
				If !DbSeek(Self:ID_ENT)
					SetSoapFault("TOTVS SPED Services","001 - Codigo da entidade invalido")
					lRetorno := .F.
				EndIf
			Else
				SetSoapFault("TOTVS SPED Services","002 - Codigo da entidade em branco")
				lRetorno := .F.	
			EndIf
		EndIf
		If lRetorno
			Begin Transaction
				aLocAuth:= GetAutInfo(Self:Id_Ent)
				If aLocAuth[4]
					oWs:= WSArgFacturaExport():New()	
					oWs:_URL         	:= LocGetUrl(cAmbient,"FacEleEx","ARG")
					oWs:OWSAUTH:CSIGN	:= aLocAuth[3]
					oWs:OWSAUTH:CTOKEN  := aLocAuth[2] 
					oWs:OWSAUTH:NCUIT	:= Val(aLocAuth[1])
					
					lWs :=oWs:FEXGetPARAM_Ctz()
					
					If lws<> Nil .And. lWs
						oXml := oWs:OWSFEXGetPARAM_CtzResult
						If Type("oXml:OWSFEXRESULTGET") <> "U"
							Self:PARAMCTZ:MON_CTZ		 := oXml:OWSFEXRESULTGET:NMON_CTZ
							Self:PARAMCTZ:MON_FECHA		 := oXml:OWSFEXRESULTGET:CMON_FECHA
						Else	
							If Type("oXml:OWSFEXERR") <> "U"
								Self:PARAMCTZ:ERROS:ERRCODE := 	 oXml:OWSFEXERR:NERRCODE
								Self:PARAMCTZ:ERROS:ERRMSG  := 	 oXml:OWSFEXERR:CERRMSG                   	
							EndIF
							If Type("oXml:OWSFEXEVENTS") <> "U"
                            	Self:PARAMCTZ:EVENTS:EVENTCODE :=	oXml:OWSFEXEVENTS:NEVENTCODE
                            	Self:PARAMCTZ:EVENTS:EVENTMSG  := 	oXml:OWSFEXEVENTS:CEVENTMSG
							Endif
						EndIf		 														
					Else              
						//Caso falhe devolve o soupFault com o erro.
						cCodErr:= GetWscError(2)
						cErro  := GetWscError(3)
						DEFAULT cErro   := "Erro indeterminado com o WSAA"
						DEFAULT cCodErr := "999"
						SetSoapFault("TOTVS SPED Services","004 - Erro na Comunicação com o WSFEX: " +cCodErr+" - " + cErro)
						lRetorno := .F.
					EndIF	
                Else
                	SetSoapFault("TOTVS SPED Services","003 - Não foi possivel encontrar as informações de Autorização da Entidade - "+Self:Id_Ent+" . Refazer a configuração do Método GetAuthRem.")
					lRetorno := .F.            
                EndIf
	    	End Transaction  
		EndIf	
	Else
		If Select("SPED000L")==0
			SetSoapFault("TOTVS SPED Services","Bad configuration"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"SPED_WSNFELOC não encontrou a tabela SPED000L. Verifique se o TOTVS SERVICE SPED foi devidamente configurado."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: GetPARCtzArg.")
		Else	
			SetSoapFault("TOTVS SPED Services","SPED_WSNFELOC Invalid Token"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Verifique o User Token."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: GetPARCtzArg.")
		EndIf
		lRetorno := .F.
	EndIf

	Return(FinishSped(lRetorno))


WSMETHOD GetIdiomasArg WSRECEIVE UserToken,Id_Ent				  WSSEND  GETPARIDIO  WSSERVICE NFESLOC

	Local lRetorno 	:= .T.                       
	Local aLocAuth	:= {} 
	Local cCodErr	:= ""
	Local cErro  	:= ""                        
	Local Nx		:= 0
	Local oWs
	
	Private oXml

	InitSped()
	InitNfeLoc()
	
	If Self:UserToken == "TOTVS" .And. Select("SPED000L")<>0
		cAmbient := LocGetMv("MV_AMBIENT",Self:ID_ENT)
 		If lRetorno
			If !Empty(Self:ID_ENT)
				DbSelectArea("SPED001L")
				dbSetOrder(1)
				If !DbSeek(Self:ID_ENT)
					SetSoapFault("TOTVS SPED Services","001 - Codigo da entidade invalido")
					lRetorno := .F.
				EndIf
			Else
				SetSoapFault("TOTVS SPED Services","002 - Codigo da entidade em branco")
				lRetorno := .F.	
			EndIf
		EndIf
		If lRetorno
			Begin Transaction
				aLocAuth:= GetAutInfo(Self:Id_Ent)
				If aLocAuth[4]
					oWs:= WSArgFacturaExport():New()	
					oWs:_URL         	:= LocGetUrl(cAmbient,"FacEleEx","ARG")
					oWs:OWSAUTH:CSIGN	:= aLocAuth[3]
					oWs:OWSAUTH:CTOKEN  := aLocAuth[2] 
					oWs:OWSAUTH:NCUIT	:= Val(aLocAuth[1])
					
					lWs :=oWs:FEXGetPARAM_Idiomas()
					
					If lws<> Nil .And. lWs
						oXml := oWs:OWSFEXGETPARAM_IDIOMASRESULT
						If Type("oXml:OWSFEXRESULTGET") <> "U"
							If Type("oXml:OWSFEXRESULTGET:OWSCLSFEXRESPONSE_IDI") == "A"
								aRet := oXml:OWSFEXRESULTGET:OWSCLSFEXRESPONSE_IDI
							Else
							 	aRet := {oXml:OWSFEXRESULTGET:OWSCLSFEXRESPONSE_IDI}
							EndIf	          
							For Nx:= 1 To Len(aRet)	
							    aAdd(Self:GETPARIDIO:RESP,WsClassNew("RESPGETIDIOMA"))
							    Self:GETPARIDIO:RESP[Nx]:IDI_DS 		:= aRet[nx]:CIDI_DS
								Self:GETPARIDIO:RESP[Nx]:IDI_ID			:= aRet[nx]:NIDI_ID
								Self:GETPARIDIO:RESP[Nx]:IDI_VIG_DESDE	:= aRet[nx]:CIDI_VIG_DESDE
								Self:GETPARIDIO:RESP[Nx]:IDI_VIG_HASTA	:= aRet[nx]:CIDI_VIG_HASTA
							Next nx
						Else	
							If Type("oXml:OWSFEXERR") <> "U"
								Self:GETPARIDIO:ERROS:ERRCODE := 	 oXml:OWSFEXERR:NERRCODE
								Self:GETPARIDIO:ERROS:ERRMSG  := 	 oXml:OWSFEXERR:CERRMSG                	
							EndIF
							If Type("oXml:OWSFEXEVENTS") <> "U"
                            	Self:GETPARIDIO:EVENTS:EVENTCODE :=	 oXml:OWSFEXEVENTS:NEVENTCODE
                            	Self:GETPARIDIO:EVENTS:EVENTMSG  :=  oXml:OWSFEXEVENTS:CEVENTMSG
							Endif
						EndIf		 														
					Else              
						//Caso falhe devolve o soupFault com o erro.
						cCodErr:= GetWscError(2)
						cErro  := GetWscError(3)
						DEFAULT cErro   := "Erro indeterminado com o WSAA"
						DEFAULT cCodErr := "999"
						SetSoapFault("TOTVS SPED Services","004 - Erro na Comunicação com o WSFEX: " +cCodErr+" - " + cErro)
						lRetorno := .F.
					EndIF	
                Else
                	SetSoapFault("TOTVS SPED Services","003 - Não foi possivel encontrar as informações de Autorização da Entidade - "+Self:Id_Ent+" . Refazer a configuração do Método GetAuthRem.")
					lRetorno := .F.            
                EndIf
	    	End Transaction  
		EndIf	
	Else
		If Select("SPED000L")==0
			SetSoapFault("TOTVS SPED Services","Bad configuration"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"SPED_WSNFELOC não encontrou a tabela SPED000L. Verifique se o TOTVS SERVICE SPED foi devidamente configurado."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: GetIdiomasArg.")
		Else	
			SetSoapFault("TOTVS SPED Services","SPED_WSNFELOC Invalid Token"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Verifique o User Token."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: GetIdiomasArg.")
		EndIf
		lRetorno := .F.
	EndIf

	Return(FinishSped(lRetorno))	



WSMETHOD GetIncotermsArg WSRECEIVE UserToken,Id_Ent 		  WSSEND  INCONTERMS  WSSERVICE NFESLOC

	Local lRetorno 	:= .T.                       
	Local aLocAuth	:= {} 
	Local cCodErr	:= ""
	Local cErro  	:= ""                        
	Local Nx		:= 0
	Local oWs
	
	Private oXml

	InitSped()
	InitNfeLoc()
	
	If Self:UserToken == "TOTVS" .And. Select("SPED000L")<>0
		cAmbient := LocGetMv("MV_AMBIENT",Self:ID_ENT)
 		If lRetorno
			If !Empty(Self:ID_ENT)
				DbSelectArea("SPED001L")
				dbSetOrder(1)
				If !DbSeek(Self:ID_ENT)
					SetSoapFault("TOTVS SPED Services","001 - Codigo da entidade invalido")
					lRetorno := .F.
				EndIf
			Else
				SetSoapFault("TOTVS SPED Services","002 - Codigo da entidade em branco")
				lRetorno := .F.	
			EndIf
		EndIf
		If lRetorno
			Begin Transaction
				aLocAuth:= GetAutInfo(Self:Id_Ent)
				If aLocAuth[4]
					oWs:= WSArgFacturaExport():New()	
					oWs:_URL         	:= LocGetUrl(cAmbient,"FacEleEx","ARG")
					oWs:OWSAUTH:CSIGN	:= aLocAuth[3]
					oWs:OWSAUTH:CTOKEN  := aLocAuth[2] 
					oWs:OWSAUTH:NCUIT	:= Val(aLocAuth[1])
					
					lWs :=oWs:FEXGetPARAM_Incoterms()
					
					If lws<> Nil .And. lWs
						oXml := oWs:OWSFEXGETPARAM_INCOTERMSRESULT
						If Type("oXml:OWSFEXRESULTGET") <> "U"
							If Type("oXml:OWSFEXRESULTGET:OWSCLSFEXRESPONSE_INC") == "A"
								aRet := oXml:OWSFEXRESULTGET:OWSCLSFEXRESPONSE_INC
							Else
							 	aRet := {oXml:OWSFEXRESULTGET:OWSCLSFEXRESPONSE_INC}
							EndIf	          
							For Nx:= 1 To Len(aRet)	
							    aAdd(Self:INCONTERMS:ARRINCON,WsClassNew("RESPINCO"))
							    Self:INCONTERMS:ARRINCON[Nx]:INC_DS 		:= aRet[nx]:CINC_DS
								Self:INCONTERMS:ARRINCON[Nx]:INC_ID			:= aRet[nx]:CINC_ID
								Self:INCONTERMS:ARRINCON[Nx]:INC_VIG_DESDE	:= aRet[nx]:CINC_VIG_DESDE
								Self:INCONTERMS:ARRINCON[Nx]:INC_VIG_HASTA	:= aRet[nx]:CINC_VIG_HASTA
							Next nx
						Else	
							If Type("oXml:OWSFEXERR") <> "U"
								Self:INCONTERMS:ERROS:ERRCODE := 	 oXml:OWSFEXERR:NERRCODE
								Self:INCONTERMS:ERROS:ERRMSG  := 	 oXml:OWSFEXERR:CERRMSG                	
							EndIF
							If Type("oXml:OWSFEXEVENTS") <> "U"
                            	Self:INCONTERMS:EVENTS:EVENTCODE :=	 oXml:OWSFEXEVENTS:NEVENTCODE
                            	Self:INCONTERMS:EVENTS:EVENTMSG  :=  oXml:OWSFEXEVENTS:CEVENTMSG
							Endif
						EndIf		 														
					Else              
						//Caso falhe devolve o soupFault com o erro.
						cCodErr:= GetWscError(2)
						cErro  := GetWscError(3)
						DEFAULT cErro   := "Erro indeterminado com o WSAA"
						DEFAULT cCodErr := "999"
						SetSoapFault("TOTVS SPED Services","004 - Erro na Comunicação com o WSFEX: " +cCodErr+" - " + cErro)
						lRetorno := .F.
					EndIF	
                Else
                	SetSoapFault("TOTVS SPED Services","003 - Não foi possivel encontrar as informações de Autorização da Entidade - "+Self:Id_Ent+" . Refazer a configuração do Método GetAuthRem.")
					lRetorno := .F.            
                EndIf
	    	End Transaction  
		EndIf	
	Else
		If Select("SPED000L")==0
			SetSoapFault("TOTVS SPED Services","Bad configuration"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"SPED_WSNFELOC não encontrou a tabela SPED000L. Verifique se o TOTVS SERVICE SPED foi devidamente configurado."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: GetIdiomasArg.")
		Else	
			SetSoapFault("TOTVS SPED Services","SPED_WSNFELOC Invalid Token"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Verifique o User Token."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: GetIdiomasArg.")
		EndIf
		lRetorno := .F.
	EndIf

	Return(FinishSped(lRetorno))	



WSMETHOD GetPARMonArg WSRECEIVE UserToken,Id_Ent 		  	WSSEND  GETMON  WSSERVICE NFESLOC

	Local lRetorno 	:= .T.                       
	Local aLocAuth	:= {} 
	Local cCodErr	:= ""
	Local cErro  	:= ""                        
	Local Nx		:= 0
	Local oWs
	
	Private oXml

	InitSped()
	InitNfeLoc()
	
	If Self:UserToken == "TOTVS" .And. Select("SPED000L")<>0
		cAmbient := LocGetMv("MV_AMBIENT",Self:ID_ENT)
 		If lRetorno
			If !Empty(Self:ID_ENT)
				DbSelectArea("SPED001L")
				dbSetOrder(1)
				If !DbSeek(Self:ID_ENT)
					SetSoapFault("TOTVS SPED Services","001 - Codigo da entidade invalido")
					lRetorno := .F.
				EndIf
			Else
				SetSoapFault("TOTVS SPED Services","002 - Codigo da entidade em branco")
				lRetorno := .F.	
			EndIf
		EndIf
		If lRetorno
			Begin Transaction
				aLocAuth:= GetAutInfo(Self:Id_Ent)
				If aLocAuth[4]
					oWs:= WSArgFacturaExport():New()	
					oWs:_URL         	:= LocGetUrl(cAmbient,"FacEleEx","ARG")
					oWs:OWSAUTH:CSIGN	:= aLocAuth[3]
					oWs:OWSAUTH:CTOKEN  := aLocAuth[2] 
					oWs:OWSAUTH:NCUIT	:= Val(aLocAuth[1])
					
					lWs :=oWs:FEXGetPARAM_MON()
					
					If lws<> Nil .And. lWs
						oXml := oWs:OWSFEXGETPARAM_MONRESULT
						If Type("oXml:OWSFEXRESULTGET") <> "U"
							If Type("oXml:OWSFEXRESULTGET:OWSCLSFEXRESPONSE_MON") == "A"
								aRet := oXml:OWSFEXRESULTGET:OWSCLSFEXRESPONSE_MON
							Else
							 	aRet := {oXml:OWSFEXRESULTGET:OWSCLSFEXRESPONSE_MON}
							EndIf	          
							For Nx:= 1 To Len(aRet)	
							    aAdd(Self:GETMON:ARRMON,WsClassNew("RESMONS"))
							    Self:GETMON:ARRMON[Nx]:MON_DS 		:= aRet[nx]:CMON_DS
								Self:GETMON:ARRMON[Nx]:MON_ID			:= aRet[nx]:CMON_ID
								Self:GETMON:ARRMON[Nx]:MON_VIG_DESDE	:= aRet[nx]:CMON_VIG_DESDE
								Self:GETMON:ARRMON[Nx]:MON_VIG_HASTA	:= aRet[nx]:CMON_VIG_HASTA
							Next nx
						Else	
							If Type("oXml:OWSFEXERR") <> "U"
								Self:GETMON:ERROS:ERRCODE := 	 oXml:OWSFEXERR:NERRCODE
								Self:GETMON:ERROS:ERRMSG  := 	 oXml:OWSFEXERR:CERRMSG                	
							EndIF
							If Type("oXml:OWSFEXEVENTS") <> "U"
                            	Self:GETMON:EVENTS:EVENTCODE :=	 oXml:OWSFEXEVENTS:NEVENTCODE
                            	Self:GETMON:EVENTS:EVENTMSG  :=  oXml:OWSFEXEVENTS:CEVENTMSG
							Endif
						EndIf		 														
					Else              
						//Caso falhe devolve o soupFault com o erro.
						cCodErr:= GetWscError(2)
						cErro  := GetWscError(3)
						DEFAULT cErro   := "Erro indeterminado com o WSAA"
						DEFAULT cCodErr := "999"
						SetSoapFault("TOTVS SPED Services","004 - Erro na Comunicação com o WSFEX: " +cCodErr+" - " + cErro)
						lRetorno := .F.
					EndIF	
                Else
                	SetSoapFault("TOTVS SPED Services","003 - Não foi possivel encontrar as informações de Autorização da Entidade - "+Self:Id_Ent+" . Refazer a configuração do Método GetAuthRem.")
					lRetorno := .F.            
                EndIf
	    	End Transaction  
		EndIf	
	Else
		If Select("SPED000L")==0
			SetSoapFault("TOTVS SPED Services","Bad configuration"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"SPED_WSNFELOC não encontrou a tabela SPED000L. Verifique se o TOTVS SERVICE SPED foi devidamente configurado."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: GetPARMonArg.")
		Else	
			SetSoapFault("TOTVS SPED Services","SPED_WSNFELOC Invalid Token"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Verifique o User Token."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: GetPARMonArg.")
		EndIf
		lRetorno := .F.
	EndIf

	Return(FinishSped(lRetorno))	


WSMETHOD GetPtoVentaArg WSRECEIVE UserToken,Id_Ent		  WSSEND  GETPTOVENTA  WSSERVICE NFESLOC

	Local lRetorno 	:= .T.                       
	Local aLocAuth	:= {} 
	Local cCodErr	:= ""
	Local cErro  	:= ""                        
	Local Nx		:= 0
	Local oWs
	
	Private oXml

	InitSped()
	InitNfeLoc()
	
	If Self:UserToken == "TOTVS" .And. Select("SPED000L")<>0
		cAmbient := LocGetMv("MV_AMBIENT",Self:ID_ENT)
 		If lRetorno
			If !Empty(Self:ID_ENT)
				DbSelectArea("SPED001L")
				dbSetOrder(1)
				If !DbSeek(Self:ID_ENT)
					SetSoapFault("TOTVS SPED Services","001 - Codigo da entidade invalido")
					lRetorno := .F.
				EndIf
			Else
				SetSoapFault("TOTVS SPED Services","002 - Codigo da entidade em branco")
				lRetorno := .F.	
			EndIf
		EndIf
		If lRetorno
			Begin Transaction
				aLocAuth:= GetAutInfo(Self:Id_Ent)
				If aLocAuth[4]
					oWs:= WSArgFacturaExport():New()	
					oWs:_URL         	:= LocGetUrl(cAmbient,"FacEleEx","ARG")
					oWs:OWSAUTH:CSIGN	:= aLocAuth[3]
					oWs:OWSAUTH:CTOKEN  := aLocAuth[2] 
					oWs:OWSAUTH:NCUIT	:= Val(aLocAuth[1])
					
					lWs :=oWs:FEXGetPARAM_PtoVenta()
					
					If lws<> Nil .And. lWs
						oXml := oWs:OWSFEXGETPARAM_PTOVENTARESULT
						If Type("oXml:OWSFEXRESULTGET") <> "U"
							If Type("oXml:OWSFEXRESULTGET:OWSCLSFEXRESPONSE_PTOVENTA") == "A"
								aRet := oXml:OWSFEXRESULTGET:OWSCLSFEXRESPONSE_PTOVENTA
							Else
							 	aRet := {oXml:OWSFEXRESULTGET:OWSCLSFEXRESPONSE_PTOVENTA}
							EndIf 
							If Len(aRet)>0	         
								For Nx:= 1 To Len(aRet)	
								    aAdd(Self:GETPTOVENTA:ARRPVE,WsClassNew("RESVENTAS"))
								    Self:GETMON:ARRMON[Nx]:PVE_BLOQUEADO	:= aRet[nx]:CPVE_BLOQUEADO
									Self:GETMON:ARRMON[Nx]:PVE_FCHBAJA		:= aRet[nx]:CPVE_FCHBAJA
									Self:GETMON:ARRMON[Nx]:PVE_NRO			:= aRet[nx]:NPVE_NRO
								Next nx
							Else 
								If Type("oXml:OWSFEXERR") <> "U"
									Self:GETPTOVENTA:ERROS:ERRCODE := 	 999
									Self:GETPTOVENTA:ERROS:ERRMSG  := 	 "Sien puntos de venta registrados" 
								EndIF
								If Type("oXml:OWSFEXEVENTS") <> "U"
	                            	Self:GETPTOVENTA:EVENTS:EVENTCODE :=	oXml:OWSFEXEVENTS:NEVENTCODE
	                            	Self:GETPTOVENTA:EVENTS:EVENTMSG  :=	oXml:OWSFEXEVENTS:CEVENTMSG
								Endif
							EndIf	
						Else	
							If Type("oXml:OWSFEXERR") <> "U"
								Self:GETPTOVENTA:ERROS:ERRCODE := 	 oXml:OWSFEXERR:NERRCODE
								Self:GETPTOVENTA:ERROS:ERRMSG  := 	 oXml:OWSFEXERR:CERRMSG                	
							EndIF
							If Type("oXml:OWSFEXEVENTS") <> "U"
                            	Self:GETPTOVENTA:EVENTS:EVENTCODE :=	oXml:OWSFEXEVENTS:NEVENTCODE
                            	Self:GETPTOVENTA:EVENTS:EVENTMSG  :=	oXml:OWSFEXEVENTS:CEVENTMSG
							Endif
						EndIf		 														
					Else              
						//Caso falhe devolve o soupFault com o erro.
						cCodErr:= GetWscError(2)
						cErro  := GetWscError(3)
						DEFAULT cErro   := "Erro indeterminado com o WSAA"
						DEFAULT cCodErr := "999"
						SetSoapFault("TOTVS SPED Services","004 - Erro na Comunicação com o WSFEX: " +cCodErr+" - " + cErro)
						lRetorno := .F.
					EndIF	
                Else
                	SetSoapFault("TOTVS SPED Services","003 - Não foi possivel encontrar as informações de Autorização da Entidade - "+Self:Id_Ent+" . Refazer a configuração do Método GetAuthRem.")
					lRetorno := .F.            
                EndIf
	    	End Transaction  
		EndIf	
	Else
		If Select("SPED000L")==0
			SetSoapFault("TOTVS SPED Services","Bad configuration"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"SPED_WSNFELOC não encontrou a tabela SPED000L. Verifique se o TOTVS SERVICE SPED foi devidamente configurado."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: GetPtoVentaArg.")
		Else	
			SetSoapFault("TOTVS SPED Services","SPED_WSNFELOC Invalid Token"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Verifique o User Token."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: GetPtoVentaArg.")
		EndIf
		lRetorno := .F.
	EndIf

	Return(FinishSped(lRetorno))	


WSMETHOD GetPARUMedArg WSRECEIVE UserToken,Id_Ent		  WSSEND  GETUMED  WSSERVICE NFESLOC

	Local lRetorno 	:= .T.                       
	Local aLocAuth	:= {} 
	Local cCodErr	:= ""
	Local cErro  	:= ""                        
	Local Nx		:= 0
	Local oWs
	
	Private oXml

	InitSped()
	InitNfeLoc()
	
	If Self:UserToken == "TOTVS" .And. Select("SPED000L")<>0
		cAmbient := LocGetMv("MV_AMBIENT",Self:ID_ENT)
 		If lRetorno
			If !Empty(Self:ID_ENT)
				DbSelectArea("SPED001L")
				dbSetOrder(1)
				If !DbSeek(Self:ID_ENT)
					SetSoapFault("TOTVS SPED Services","001 - Codigo da entidade invalido")
					lRetorno := .F.
				EndIf
			Else
				SetSoapFault("TOTVS SPED Services","002 - Codigo da entidade em branco")
				lRetorno := .F.	
			EndIf
		EndIf
		If lRetorno
			Begin Transaction
				aLocAuth:= GetAutInfo(Self:Id_Ent)
				If aLocAuth[4]
					oWs:= WSArgFacturaExport():New()	
					oWs:_URL         	:= LocGetUrl(cAmbient,"FacEleEx","ARG")
					oWs:OWSAUTH:CSIGN	:= aLocAuth[3]
					oWs:OWSAUTH:CTOKEN  := aLocAuth[2] 
					oWs:OWSAUTH:NCUIT	:= Val(aLocAuth[1])
					
					lWs :=oWs:FEXGetPARAM_UMed()
					
					If lws<> Nil .And. lWs
						oXml := oWs:OWSFEXGETPARAM_UMEDRESULT
						If Type("oXml:OWSFEXRESULTGET") <> "U"
							If Type("oXml:OWSFEXRESULTGET:OWSCLSFEXRESPONSE_UMED") == "A"
								aRet := oXml:OWSFEXRESULTGET:OWSCLSFEXRESPONSE_UMED
							Else
							 	aRet := {oXml:OWSFEXRESULTGET:OWSCLSFEXRESPONSE_UMED}
							EndIf	          
							For Nx:= 1 To Len(aRet)	
							    aAdd(Self:GETUMED:ARRUMED,WsClassNew("RESUMEDS"))
							    Self:GETUMED:ARRUMED[Nx]:UMED_DS 			:= aRet[nx]:CUMED_DS
								Self:GETUMED:ARRUMED[Nx]:UMED_ID			:= aRet[nx]:NUMED_ID
								Self:GETUMED:ARRUMED[Nx]:UMED_VIG_DESDE		:= aRet[nx]:CUMED_VIG_DESDE
								Self:GETUMED:ARRUMED[Nx]:UMED_VIG_HASTA		:= aRet[nx]:CUMED_VIG_HASTA
							Next nx
						Else	
							If Type("oXml:OWSFEXERR") <> "U"
								Self:GETUMED:ERROS:ERRCODE := 	 oXml:OWSFEXERR:NERRCODE
								Self:GETUMED:ERROS:ERRMSG  := 	 oXml:OWSFEXERR:CERRMSG                	
							EndIF
							If Type("oXml:OWSFEXEVENTS") <> "U"
                            	Self:GETUMED:EVENTS:EVENTCODE :=	 oXml:OWSFEXEVENTS:NEVENTCODE
                            	Self:GETUMED:EVENTS:EVENTMSG  :=  oXml:OWSFEXEVENTS:CEVENTMSG
							Endif
						EndIf		 														
					Else              
						//Caso falhe devolve o soupFault com o erro.
						cCodErr:= GetWscError(2)
						cErro  := GetWscError(3)
						DEFAULT cErro   := "Erro indeterminado com o WSAA"
						DEFAULT cCodErr := "999"
						SetSoapFault("TOTVS SPED Services","004 - Erro na Comunicação com o WSFEX: " +cCodErr+" - " + cErro)
						lRetorno := .F.
					EndIF	
                Else
                	SetSoapFault("TOTVS SPED Services","003 - Não foi possivel encontrar as informações de Autorização da Entidade - "+Self:Id_Ent+" . Refazer a configuração do Método GetAuthRem.")
					lRetorno := .F.            
                EndIf
	    	End Transaction  
		EndIf	
	Else
		If Select("SPED000L")==0
			SetSoapFault("TOTVS SPED Services","Bad configuration"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"SPED_WSNFELOC não encontrou a tabela SPED000L. Verifique se o TOTVS SERVICE SPED foi devidamente configurado."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: GetPARUMedArg.")
		Else	
			SetSoapFault("TOTVS SPED Services","SPED_WSNFELOC Invalid Token"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Verifique o User Token."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: GetPARUMedArg.")
		EndIf
		lRetorno := .F.
	EndIf

	Return(FinishSped(lRetorno))	

Return(FinishSped(lRetorno))


WSMETHOD MONITORLOC WSRECEIVE UserToken,Id_Ent,IdInicial,IdFinal      WSSEND Monitor	     WSSERVICE NFESLOC

	Local cAlias    := GetNextAlias()
	Local aQuebra   := {}
	Local lSkip     := .F.
	Local nEspera   := 0
	Local nX        := 0
	Local nY        := 0
	Local lRetorno  := .T.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa o ambiente                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	InitSped()
	InitNfeLoc()
	nEspera := Val(LocGetMV("MV_CFGTIME",Self:ID_ENT))/60/60
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Parametros                                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Self:UserToken == "TOTVS" .And. Select("SPED000L")<>0
		If lRetorno
			If !Empty(Self:ID_ENT)
				DbSelectArea("SPED001L")
				dbSetOrder(1)
				If !DbSeek(Self:ID_ENT)
					SetSoapFault("TOTVS SPED Services","001 - Codigo da entidade invalido")
					lRetorno := .F.
				EndIf
			Else
				SetSoapFault("TOTVS SPED Services","002 - Codigo da entidade em branco")
				lRetorno := .F.	
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Recupera as notas que estao na faixa informada                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRetorno
			BeginSql Alias cAlias
				SELECT NFE.ID_ENT,NFE.NFE_ID,NFE.NFE_PROT,NFE.AMBIENTE,NFE.MODALIDADE,NFE.STATUS,NFE.DATE_NFE,NFE.TIME_NFE,NFE.STATUSCANC,NFE.MODELO,
					LOTE.LOTE,LOTE.DATE_LOTE,LOTE.TIME_LOTE,LOTE.CSTAT_ERR,LOTE.XMOT_ERR,
					LOTE.CSTAT_EVEN,LOTE.XMOT_EVEN,LOTE.STATUS AS STATUSLOTE,
					LOTEXNFE.CSTAT_SEFR AS CSTAT_NFE,LOTEXNFE.XMOT_SEFR AS XMOT_NFE,LOTEXNFE.FCH_CBTE,LOTEXNFE.FCH_VENC,
					LOTEXNFE.AUTH_ID,LOTEXNFE.MOTI_OBS,LOTEXNFE.REPROCESO,LOTEXNFE.RESULTADO					
					
				FROM SPED050L NFE 
					LEFT JOIN SPED054L LOTEXNFE 
							ON 	LOTEXNFE.ID_ENT = NFE.ID_ENT AND 
								LOTEXNFE.NFE_ID = NFE.NFE_ID AND
								LOTEXNFE.%NOTDEL%
					LEFT JOIN SPED052L LOTE
							ON 	LOTE.ID_ENT = LOTEXNFE.ID_ENT AND
								LOTE.LOTE   = LOTEXNFE.LOTE AND
								LOTE.%NOTDEL%
				WHERE 
				NFE.ID_ENT = %Exp:Self:ID_ENT% AND
				NFE.NFE_ID >= %Exp:Self:IdInicial% AND
				NFE.NFE_ID <= %Exp:Self:IdFinal% AND
				NFE.%NOTDEL%
				ORDER BY NFE.ID_ENT,NFE.NFE_ID,LOTE.LOTE
			EndSql
			TcSetField(cAlias,"DATE_NFE"  ,"D",008,0)
			TcSetField(cAlias,"DATE_LOTE" ,"D",008,0)
		
		    Self:Monitor := {}
					
			DbSelectArea(cAlias)
			DbGoTop()
			While !(cAlias)->(Eof())
			
				aQuebra := {(cAlias)->ID_ENT,(cAlias)->NFE_ID,""}
				lSkip   := .F.
				
				aadd(Self:Monitor,WsClassNew("MONITORNFE"))
				nX++
				nY++
				Self:Monitor[nX]:ID           := RTrim((cAlias)->NFE_ID)
				Self:Monitor[nX]:PROTOCOLO    := (cAlias)->NFE_PROT
				Self:Monitor[nX]:AMBIENTE     := (cAlias)->AMBIENTE
				Self:Monitor[nX]:ERRO         := {}
							
				While !(cAlias)->(Eof()) .And.;
					aQuebra[1] == (cAlias)->ID_ENT .And.;
					aQuebra[2] == (cAlias)->NFE_ID
					
					aQuebra := {aQuebra[1],aQuebra[2],(cAlias)->LOTE}
								
					While !(cAlias)->(Eof()) .And.;
						aQuebra[1] == (cAlias)->ID_ENT .And.;
						aQuebra[2] == (cAlias)->NFE_ID .And.;
						aQuebra[3] == (cAlias)->LOTE
						If (cAlias)->STATUS == 1
							Self:Monitor[nX]:RECOMENDACAO := 'Aguardando montagem de lote.'
     					ElseIf (cAlias)->STATUS == 2
 							Self:Monitor[nX]:RECOMENDACAO := 'Aguardando transmissao do lote.'
		                ElseIf (cAlias)->STATUS == 3
		 					Self:Monitor[nX]:RECOMENDACAO := 'Problema na comunicação com WebService.'		 					
		                ElseIf (cAlias)->STATUS == 4
		 					Self:Monitor[nX]:RECOMENDACAO := 'Aguardando processamento do lote.'
			            ElseIf (cAlias)->STATUS == 5
		 					Self:Monitor[nX]:RECOMENDACAO := 'Lote não autorizado.'
		                ElseIf (cAlias)->STATUS == 6                                       
		 					Self:Monitor[nX]:RECOMENDACAO := 'Emissao de Nota Autorizada.'
						EndIf
						
						aadd(Self:Monitor[nX]:ERRO,WsClassNew("LOTELOC"))
						nY++
						Atail(Self:Monitor[nX]:ERRO):LOTE         := (cAlias)->LOTE
						Atail(Self:Monitor[nX]:ERRO):FHC_CBTE     := (cAlias)->FCH_CBTE
						Atail(Self:Monitor[nX]:ERRO):FHC_VENC     := (cAlias)->FCH_VENC
						Atail(Self:Monitor[nX]:ERRO):AUTH_ID	  :=  Str((cAlias)->AUTH_ID)
						Atail(Self:Monitor[nX]:ERRO):CODENVLOTE   := (cAlias)->CSTAT_NFE
						Atail(Self:Monitor[nX]:ERRO):MSGENVLOTE	   := (cAlias)->XMOT_NFE
						Atail(Self:Monitor[nX]:ERRO):MOTI_OBS     := (cAlias)->MOTI_OBS
						Atail(Self:Monitor[nX]:ERRO):REPROCESSO   := AllTrim((cAlias)->REPROCESO)
						Atail(Self:Monitor[nX]:ERRO):RESULTADO    := (cAlias)->RESULTADO
							
						DbSelectArea(cAlias)
						DbSkip()
						lSkip := .T.						
					EndDo
					If !lSkip				
						If (cAlias)->STATUS == 1
							Self:Monitor[nX]:RECOMENDACAO := 'Aguardando montagem de lote.'
     					ElseIf (cAlias)->STATUS == 2
 							Self:Monitor[nX]:RECOMENDACAO := 'Aguardando transmissao do lote.'
		                ElseIf (cAlias)->STATUS == 3
		 					Self:Monitor[nX]:RECOMENDACAO := 'Problema na comunicação com WebService.'		 					
		                ElseIf (cAlias)->STATUS == 4
		 					Self:Monitor[nX]:RECOMENDACAO := 'Aguardando processamento do lote.'
			            ElseIf (cAlias)->STATUS == 5
		 					Self:Monitor[nX]:RECOMENDACAO := 'Lote não autorizado.'
		                ElseIf (cAlias)->STATUS == 6                                       
		 					Self:Monitor[nX]:RECOMENDACAO := 'Emissao de Nota Autorizada.'
						EndIf
						
						//Self:Monitor[nX]:RECOMENDACAO := NfeRecomendacao(cAlias)
						lSkip := .T.
						DbSelectArea(cAlias)
						DbSkip()
					EndIf                                                         
				EndDo
				If !lSkip				
					Self:Monitor[nX]:RECOMENDACAO := "Retransmita o ID :'"+RTrim((cAlias)->NFE_ID)+"'"
					DbSelectArea(cAlias)
					DbSkip()
				EndIf
				If nY >= 400
					Exit
				EndIf
			EndDo
			DbSelectArea(cAlias)
			dbCloseArea()
			DbSelectArea("SPED050L")		
		EndIf
	Else
		If Select("SPED000L")==0
			SetSoapFault("TOTVS SPED Services","Bad configuration"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"SPED_WSNFELOC não encontrou a tabela SPED000. Verifique se o TOTVS SERVICE SPED foi devidamente configurado."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: MONITORLOC.")
		Else	
			SetSoapFault("TOTVS SPED Services","NFELOC_WSNFESLOC Invalid Token"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Verifique o User Token."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: MONITORLOC.")
		EndIf
		lRetorno := .F.
	EndIf
	FinishNfeSped()
Return(FinishSped(lRetorno))		