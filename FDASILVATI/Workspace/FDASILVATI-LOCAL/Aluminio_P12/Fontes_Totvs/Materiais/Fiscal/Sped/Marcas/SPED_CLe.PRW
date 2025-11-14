#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "XMLXFUN.CH"


/*
+----------------------------------------------------------------+
| DEFINICAO DA ESTRUTURA DE ENTRADA DO METODO RETORNACLe         |
+----------------------------------------------------------------+
*/
WSSTRUCT RETORNACLe
	WSDATA CLEID AS ARRAY OF IDS
ENDWSSTRUCT

WSSTRUCT IDS
	WSDATA ID AS STRING
ENDWSSTRUCT
/*
+----------------------------------------------------------------+
| DEFINICAO DA ESTRUTURA DE SAIDA DO METODO RETORNACLe           |
+----------------------------------------------------------------+
*/
WSSTRUCT CLERETORNO
	WSDATA CLEDADOS AS ARRAY OF CLERET OPTIONAL
ENDWSSTRUCT

WSSTRUCT CLERET
	WSDATA ID 			AS STRING 
	WSDATA STATUS_TSS	AS INTEGER
	WSDATA STATUS_SEF	AS INTEGER //OPTIONAL
	WSDATA DESCRICAO	AS STRING //OPTIONAL  
	WSDATA CHVCLE		AS INTEGER
	WSDATA AMBIENTE		AS INTEGER
	WSDATA XML_ERP		AS BASE64BINARY	
	WSDATA XML_RET		AS BASE64BINARY OPTIONAL
	WSDATA DATACLE		AS DATE OPTIONAL
	WSDATA DATAERP		AS DATE OPTIONAL
ENDWSSTRUCT

WSSTRUCT CONFIG
	WSDATA AMBIENTE AS STRING OPTIONAL 
	WSDATA VERSAO	AS STRING OPTIONAL	
ENDWSSTRUCT
/*
+----------------------------------------------------------------+
| DEFINICAO DA ESTRUTURA DE SAIDA DO METODO ExcluiCLe            |
+----------------------------------------------------------------+
*/
WSSTRUCT DELCLE
	WSDATA CLES AS ARRAY OF CLE OPTIONAL 
ENDWSSTRUCT

WSSTRUCT CLE
	WSDATA ID	AS STRING OPTIONAL
	WSDATA MSG	AS STRING OPTIONAL
ENDWSSTRUCT
/*
+----------------------------------------------------------------+
| DEFINICAO DO SERVICO CLe                                       |
+----------------------------------------------------------------+
*/
WSSERVICE WSCLe DESCRIPTION "<B>Serviço de cadastro e consulta da CL-e(CAPA DE LOTE ELETRÔNICA)."
	WSDATA Id_Ent		AS STRING
	WSDATA UserToken	AS STRING 
	WSDATA CLe_Id		AS STRING
	WSDATA CLe			AS BASE64BINARY
	WSDATA CLeOK		AS STRING
	WSDATA nAmbienteCLe	AS INTEGER
	WSDATA cVersaoCLe	AS STRING
	WSDATA CONFIG		AS CONFIG
	WSDATA CLERET		AS CLERETORNO
	WSDATA RETORNACLe	AS RETORNACLe
	WSDATA Id_Ini		AS STRING
	WSDATA Id_Fin		AS STRING
	WSDATA DelCle		AS DELCLE
	WSDATA CTRAN		AS STRING OPTIONAL		
	WSMETHOD REMESSACLe 	DESCRIPTION "<B>Método de cadastro das CL-e(CAPA DE LOTE ELETRÔNICA.)</B><BR>Método utlizado para realização do cadastro das CL-e"
	WSMETHOD ConfigCLe  	DESCRIPTION "<B>Método de configuração do ambiente de transmissao da CLe" 
	WSMETHOD SchemaCle  	DESCRIPTION "<B>Método de validação do XML da CLe conforme a versão do layout configurado para CLe."
	WSMETHOD RetornaCle 	DESCRIPTION "<B>Método de retorno da CLe:</B><Br>Este método permite o retorno de uma ou várias notas sem que seus números estejam em um intervalo"
	WSMETHOD RetornaFaixa	DESCRIPTION "<B>Método de retorno da CLe:</B><Br>Este método permite o retorno das notas fiscais contidas no intervalo do parametros informados"
	WSMETHOD DeletaCLe		DESCRIPTION "<B>Método para exclusão da capa de lote:</B><Br>Este método permite a exclusão da capa de lote na base de dados do Totvs Services SPed"
ENDWSSERVICE

/*
+-------------------------------------------------------------------------------------+
| DEFINICAO DO METODO REMESSACLe                                                      |
+-------------------------------------------------------------------------------------+
*/

WSMETHOD REMESSACLe WSRECEIVE UserToken,Id_Ent,CLe_Id,CLe,CTRAN WSSEND CLeOK WSSERVICE WSCLe

	Local lRetorno:=.T.
	Local lTravou:=.F.
	Local cAviso		:=""
	Local cErro			:=""
	Local cVersao		:=""
	Local nAmbiente		:=""
	Local cDirSchema:= TSSDirSchema()
	Local cPrefixo	:= "CLe_v"
	Default ::CTRAN:="S"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa o ambiente                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	InitSped()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Parametros                                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Self:UserToken=="TOTVS" .And. Select("SPED000") <> 0
		
		If lRetorno
			If !Empty(Self:ID_ENT)
				dbSelectArea("SPED001")
				dbSetOrder(1)
				If !dbSeek(Self:ID_ENT)
					SetSoapFault("TOTVS SPED Services","001 - Codigo da entidade invalido")
					lRetorno:=.F.
				EndIf
			Else
				SetSoapFault("TOTVS SPED Services","002 - Codigo da entidade em branco")
				lRetorno := .F.					
			EndIf	
		EndIf		

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Valida as notas fiscais antes da gravaçao                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Status da Tabela 092(Confirmacoes)                                      ³
		//³	      [1] Recebido                                                     ³
		//|       [2] Autorizado                                                   |
		//|       [3] Solicitacao com falha no schema XML                          |
	    //³       [4] XML com problemas                                            ³ 
	    //³       [5] Cancelada                                                    ³ 
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		If lRetorno
			If !Empty(Self:CLe) .And. !Empty(Self:CLe_Id)
				nAmbiente   := Val(SubStr(SpedGetMv("MV_AMBCLE",Self:ID_ENT,"0"),1,1))
				cVersao		:=SpedGetMv("MV_VERCLE",Self:Id_Ent,"1.00")
				If nAmbiente > 0 .And.   !Empty(cVersao)
					oXml:=XmlParser(Self:CLe,"_",@cAviso,@cErro)
					If Empty(@cAviso+@cErro)
						dbSelectArea("SPED094")
						dbSetOrder(1)
						Begin Transaction
							If dbSeek(Self:ID_ENT+Self:CLe_ID)
								If SPED094->(SimpleLock())
									If SPED094->STATUS==1 .And. nAmbiente == 1 .And. SPED094->AMBIENTE == 2
										RecLock("SPED094")
										SPED094->(dbDelete())
										RecLock("SPED094",.T.)
										lTravou := .T.
									Else 
										If SPED094->STATUS == 1 .Or. SPED094->STATUS == 3 .Or. SPED094->STATUS == 4 .Or. SPED094->STATUS == 5    
											RecLock("SPED094")
											lTravou := .T.
										EndIf
									EndIf
								Else
									lTravou := .F.
								EndIf
							Else
								RecLock("SPED094",.T.)
								lTravou := .T.							
							EndIf
							If lTravou
								SPED094->ID_ENT		:=Self:ID_ENT
								SPED094->ID			:=Self:CLe_ID
								SPED094->VERSAO		:=cVersao
			    				SPED094->AMBIENTE	:=nAmbiente
								SPED094->STATUS		:=If(Alltrim(::CTRAN)=='S',1,5)
								SPED094->DESCRICAO	:=If(Alltrim(::CTRAN)=='S',"Aguardando Transmissao","Aguardando Processamento")
								SPED094->XML_ERP	:=Self:CLe
								SPED094->DATA_ERP	:=Date()
								SPED094->(MsUnLock())
							EndIf		
						End Transaction
						If File(TSSChkSchemaFile(cDirSchema+cPrefixo+cVersao+".xsd"))
							If TSSValidSchema(SPED094->XML_ERP,cDirSchema+cPrefixo+cVersao+".xsd",@cErro,@cAviso)														
								Self:CLeOK:=Self:CLe_ID
							Else
								RecLock("SPED094")
								SPED094->STATUS:=3
								SPED094->DESCRICAO:=cErro+cAviso
								SPED094->(MsUnLock())																
								Self:CLeOK:=cErro+cAviso
							EndIf
						Else
							RecLock("SPED094")
							SPED094->STATUS:=3
							SPED094->DESCRICAO:="Arquivo de Schema nao Localizado:"+TSSChkSchemaFile(cDirSchema+cPrefixo+cVersao+".xsd")
							SPED094->(MsUnLock())																					
							Self:CLeOK:="Arquivo de Schema nao Localizado:"+TSSChkSchemaFile(cDirSchema+cPrefixo+cVersao+".xsd")
						EndIf
					Else
						SetSoapFault("TOTVS SPED Services",Substr(@cAviso+@cErro,1,793))
						lRetorno := .F.
					EndIf				
				Else
					SetSoapFault("TOTVS SPED Services","Versão ou ambiente inválido,efetue a configuração")
					lRetorno := .F.				
				EndIf
			EndIf
    	EndIf
	Else
		If Select("SPED000")==0
			SetSoapFault("TOTVS SPED Services","Bad configuration"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"SPEDCLe não encontrou a tabela SPED000. Verifique se o TOTVS SERVICE SPED foi devidamente configurado.")
		Else	    
			SetSoapFault("TOTVS SPED Services","SPEDCLe Invalid Token"+Chr(13)+Chr(10)+"Verifique o User Token.")
		EndIf
		lRetorno := .F.
	EndIf

RETURN (FinishSped(lRetorno))     


/*
+------------------------------------------------------------------------------------------------+
| DEFINICAO DO METODO ConfigCLe                                                                  |
+------------------------------------------------------------------------------------------------+
*/
WSMETHOD ConfigCLe  WSRECEIVE UserToken,Id_Ent,nAmbienteCLe,cVersaoCLe  WSSEND CONFIG WSSERVICE WSCLe
 
	Local lRetorno				:= .T.
	Default Self:nAmbienteCLe	:=0
	Default Self:cVersaoCLe		:=""

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa o ambiente                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	InitSped()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Parametros                                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Self:UserToken == "TOTVS" .And. Select("SPED000")<>0
		If lRetorno
			If !Empty(Self:ID_ENT)
				DbSelectArea("SPED001")
				dbSetOrder(1)
				If !DbSeek(Self:ID_ENT)
					SetSoapFault("TSS","001 - Codigo da entidade invalido")
					lRetorno := .F.
				EndIf
			Else
				SetSoapFault("TSS","002 - Codigo da entidade em branco")
				lRetorno := .F.	
			EndIf
		EndIf
		If lRetorno
			If !(Self:nAmbienteCLe >= 0 .And. Self:nAmbienteCLe <= 2)
				SetSoapFault("TOTVS SPED Services","003 - Codigo do ambiente inválido. Valores válidos: 0-Configuração,1-Produção,2-Homologação")
				lRetorno := .F.	
			EndIf
			If lRetorno .And. (Self:nAmbienteCLe >= 1 .And. Self:nAmbienteCLe <= 2)
				SpedPutMV("MV_AMBCLE",::ID_ENT,Str(Self:nAmbienteCLe,1))
			EndIf
			If !Empty(Self:cVersaoCLe)
				SpedPutMv("MV_VERCLE",Self:Id_Ent, AllTrim(Self:cVersaoCLe))
			EndIf
			Self:CONFIG:AMBIENTE	:= IIf(SpedGetMv("MV_AMBCLE",Self:Id_Ent)=="1","1-Produção","2-Homologação")	
			Self:CONFIG:VERSAO		:=SpedGetMv("MV_VERCLE",Self:Id_Ent) 
		EndIf
	Else
		If Select("SPED000")==0
			SetSoapFault("TSS","Falha ao tentar estabelecer conexão.Thread será encerrada.")
		Else	
			SetSoapFault("TSS","Invalid Token")
		EndIf
		lRetorno := .F.
	EndIf
	
	Return(FinishSped(lRetorno))
	
/*
+------------------------------------------------------------------------------------------------+
| DEFINICAO DO METODO SchemaCLe                                                                  |
+------------------------------------------------------------------------------------------------+
*/
WSMETHOD SchemaCLe WSRECEIVE UserToken,Id_Ent,CLe_Id,CLe WSSEND CLeOK WSSERVICE WSCLe

	Local lRetorno:=.T.
	Local cAviso		:=""
	Local cErro			:=""
	Local cDirSchema	:= TSSDirSchema()
	Local cXml			:=""	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa o ambiente                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	InitSped()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Parametros                                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Self:UserToken=="TOTVS" .And. Select("SPED000") <> 0
		
		If lRetorno
			If !Empty(Self:ID_ENT)
				dbSelectArea("SPED001")
				dbSetOrder(1)
				If !dbSeek(Self:ID_ENT)
					SetSoapFault("TOTVS SPED Services","001 - Codigo da entidade invalido")
					lRetorno:=.F.
				EndIf
			Else
				SetSoapFault("TOTVS SPED Services","002 - Codigo da entidade em branco")
				lRetorno := .F.					
			EndIf	
		EndIf		

		If lRetorno
			If !Empty(Self:CLe) .And. !Empty(Self:CLe_Id)
				cVersao		:=SpedGetMv("MV_VERCLE",Self:Id_Ent,"1.00")
				dbSelectArea("SPED094")
				SPED094->(dbSetOrder(1))
				If dbSeek(Self:ID_ENT+Self:CLe_Id)
					cXml:=SPED094->XML_ERP
				Else					
					oXml:=XmlParser(Self:CLe,"_",@cAviso,@cErro)
					If Empty(@cAviso+@cErro)
						cXml:=Self:CLe
					Else
						SetSoapFault("TOTVS SPED Services",Substr(@cAviso+@cErro,1,793))
						lRetorno := .F.
					EndIF
				EndIf					
				If File(TSSChkSchemaFile(cDirSchema+"CLe_v"+cVersao+".xsd")) 
					If TSSValidSchema(cXml,cDirSchema+"CLe_v"+cVersao+".xsd",@cErro,@cAviso)
						Self:CLeOK:=Self:CLe_ID
					Else
						Self:CLeOK:=cErro+cAviso
					EndIf					
				Else
					SetSoapFault("TOTVS SPED Services","Arquivo de Schema não encontrado:"+TSSChkSchemaFile(cDirSchema+"CLe_v"+cVersao+".xsd")+Chr(13)+Chr(10)+"Verifique a configuracao da versão do CLe ")
					lRetorno := .F.										
				EndIf				
			EndIf
    	EndIf
	Else
		If Select("SPED000")==0
			SetSoapFault("TOTVS SPED Services","Bad configuration"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"SPED_WSNFEBRA não encontrou a tabela SPED000. Verifique se o TOTVS SERVICE SPED foi devidamente configurado."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: Remessa.")
		Else	    
		
			SetSoapFault("TOTVS SPED Services","SPED_WSNFEBRA Invalid Token"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Verifique o User Token."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: Remessa.")
		EndIf
		lRetorno := .F.
	EndIf

RETURN (FinishSped(lRetorno)) 


/*
+------------------------------------------------------------------------------------------------+
| DEFINICAO DO METODO RetornaCle                                                                 |
+------------------------------------------------------------------------------------------------+
*/
WSMETHOD RetornaCle  WSRECEIVE UserToken,Id_Ent,RETORNACLE  WSSEND CLeRET  WSSERVICE WSCLe
 
	Local lRetorno:= .T.
	Local nX:=0
	Local aDados:={}
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa o ambiente                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	InitSped()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Parametros                                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Self:UserToken == "TOTVS" .And. Select("SPED000")<>0
		If lRetorno
			If !Empty(Self:ID_ENT)
				DbSelectArea("SPED001")
				dbSetOrder(1)
				If !DbSeek(Self:ID_ENT)
					SetSoapFault("TSS","001 - Codigo da entidade invalido")
					lRetorno := .F.
				EndIf
			Else
				SetSoapFault("TSS","002 - Codigo da entidade em branco")
				lRetorno := .F.	
			EndIf
		EndIf
		
		dbSelectArea("SPED094")
		SPED094->(dbSetorder(1))
	
		For nX:=1 To Len(RETORNACLE:CLEID)         
			If dbSeek(Self:Id_Ent+RETORNACLE:CLEID[nX]:ID)
	  			aDados:=WSClassNew("CLERET")
	  			aDados:ID			:=SPED094->ID
	  			aDados:STATUS_TSS	:=SPED094->STATUS
	  			aDados:STATUS_SEF	:=SPED094->STATUS_SEF 
	  			aDados:DESCRICAO	:=SPED094->DESCRICAO
	  			aDados:CHVCLE		:=SPED094->CHV_CLE
	  			aDados:AMBIENTE		:=SPED094->AMBIENTE
	  			aDados:XML_ERP		:=SPED094->XML_ERP
	  			aDados:XML_RET		:=SPED094->XML_CONVER
				aDados:DATACLE		:=SPED094->DATA_CLE	  			
				aDados:DATAERP		:=SPED094->DATA_ERP
				AADD(CLERET:CLEDADOS,aDados)
			EndIf
		Next

	Else
		If Select("SPED000")==0
			SetSoapFault("TOTVS SPED Services","Bad configuration"+Replicate(Chr(13)+Chr(10),2)+"WSCLE não encontrou a tabela SPED000. Verifique se o TOTVS SERVICE SPED foi devidamente configurado.")
		Else	    		
			SetSoapFault("TOTVS SPED Services","SPED_WSNFEBRA Invalid Token"+Replicate(Chr(13)+Chr(10),2)+"Verifique o User Token.")
		EndIf
		lRetorno := .F.
	EndIf
Return (FinishSped(lRetorno)) 



/*
+------------------------------------------------------------------------------------------------+
| DEFINICAO DO METODO RetornaFaixa                                                                |
+------------------------------------------------------------------------------------------------+
*/
WSMETHOD RetornaFaixa  WSRECEIVE UserToken,Id_Ent,Id_Ini,Id_Fin WSSEND CLeRET  WSSERVICE WSCLe
 
	Local lRetorno:= .T.
	Local aDados:={}
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa o ambiente                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	InitSped()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Parametros                                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Self:UserToken == "TOTVS" .And. Select("SPED000")<>0
		If lRetorno
			If !Empty(Self:ID_ENT)
				DbSelectArea("SPED001")
				dbSetOrder(1)
				If !DbSeek(Self:ID_ENT)
					SetSoapFault("TSS","001 - Codigo da entidade invalido")
					lRetorno := .F.
				EndIf
			Else
				SetSoapFault("TSS","002 - Codigo da entidade em branco")
				lRetorno := .F.	
			EndIf
		EndIf
		
		dbSelectArea("SPED094")
		SPED094->(dbSetorder(1))
	
		BeginSql Alias "TRBSPED"
			SELECT R_E_C_N_O_ 
			FROM SPED094
			WHERE 
			ID_ENT = %Exp:Self:ID_ENT% AND
			ID BETWEEN %Exp:Self:Id_Ini% AND %Exp:Self:Id_Fin% 
			AND %NOTDEL%
			ORDER BY ID_ENT,ID
		EndSql
		dbSelectArea("TRBSPED")
		TRBSPED->(dbGotop())
  		dbSelectArea("SPED094")
  		SPED094->(dbSetOrder(1))
		While TRBSPED->(!Eof())
			SPED094->(dbGoTo(TRBSPED->R_E_C_N_O_))  		
  			aDados:=WSClassNew("CLERET")
  			aDados:ID			:=SPED094->ID
  			aDados:STATUS_TSS	:=SPED094->STATUS
  			aDados:STATUS_SEF	:=SPED094->STATUS_SEF 
  			aDados:DESCRICAO	:=SPED094->DESCRICAO
  			aDados:CHVCLE		:=SPED094->CHV_CLE
  			aDados:AMBIENTE		:=SPED094->AMBIENTE
  			aDados:XML_ERP		:=SPED094->XML_ERP
  			aDados:XML_RET		:=SPED094->XML_CONVER
  			aDados:DATACLE		:=SPED094->DATA_CLE  			
			aDados:DATAERP		:=SPED094->DATA_ERP  			
			AADD(CLERET:CLEDADOS,aDados)
			TRBSPED->(dbSkip())
		End
		TRBSPED->(dbCloseArea())		
	Else
		If Select("SPED000")==0
			SetSoapFault("TOTVS SPED Services","Bad configuration"+Replicate(Chr(13)+Chr(10),2)+"WSCLE não encontrou a tabela SPED000. Verifique se o TOTVS SERVICE SPED foi devidamente configurado.")
		Else	    		
			SetSoapFault("TOTVS SPED Services","SPED_WSNFEBRA Invalid Token"+Replicate(Chr(13)+Chr(10),2)+"Verifique o User Token.")
		EndIf
		lRetorno := .F.
	EndIf
Return (FinishSped(lRetorno)) 

WSMETHOD DeletaCLe WSRECEIVE UserToken,Id_Ent,Id_Ini,Id_Fin WSSEND DelCle  WSSERVICE WSCLe

	Local lRetorno:= .T.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa o ambiente                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	InitSped()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Parametros                                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Self:UserToken == "TOTVS" .And. Select("SPED000")<>0
		If lRetorno
			If !Empty(Self:ID_ENT)
				DbSelectArea("SPED001")
				dbSetOrder(1)
				If !DbSeek(Self:ID_ENT)
					SetSoapFault("TSS","001 - Codigo da entidade invalido")
					lRetorno := .F.
				EndIf
			Else
				SetSoapFault("TSS","002 - Codigo da entidade em branco")
				lRetorno := .F.	
			EndIf
		EndIf
		
		dbSelectArea("SPED094")
		SPED094->(dbSetorder(1))
	
		BeginSql Alias "TRBSPED"
			SELECT R_E_C_N_O_ 
			FROM SPED094
			WHERE 
			ID_ENT = %Exp:Self:ID_ENT% AND
			ID BETWEEN %Exp:Self:Id_Ini% AND %Exp:Self:Id_Fin% 
			AND %NOTDEL%
			ORDER BY ID_ENT,ID
		EndSql
		dbSelectArea("TRBSPED")
		TRBSPED->(dbGotop())
  		dbSelectArea("SPED094")
  		SPED094->(dbSetOrder(1))
		
		While TRBSPED->(!Eof())
			SPED094->(dbGoTo(TRBSPED->R_E_C_N_O_))  		
  			aDados:=WSClassNew("CLE")
        	aDados:ID:=SPED094->ID
			If SPED094->STATUS == 3  .Or. SPED094->STATUS == 4 .Or. SPED094->STATUS == 5
				RecLock("SPED094")
				SPED094->(dbDelete())
				SPED094->(MsUnlock())
	        	aDados:MSG:="Exclusão efetuada com sucesso"
        	Else
				SetSoapFault("TOTVS SPED Services","Exclusão não permitida.")
       			lRetorno := .F.
        	EndIf		
			AADD(DELCLE:CLES,aDados)
			TRBSPED->(dbSkip())
		End		
		TRBSPED->(dbCloseArea())		
	Else
		If Select("SPED000")==0
			SetSoapFault("TOTVS SPED Services","Bad configuration"+Replicate(Chr(13)+Chr(10),2)+"WSCLE não encontrou a tabela SPED000. Verifique se o TOTVS SERVICE SPED foi devidamente configurado.")
		Else	    		
			SetSoapFault("TOTVS SPED Services","SPED_WSNFEBRA Invalid Token"+Replicate(Chr(13)+Chr(10),2)+"Verifique o User Token.")
		EndIf
		lRetorno := .F.
	EndIf
Return (FinishSped(lRetorno)) 
