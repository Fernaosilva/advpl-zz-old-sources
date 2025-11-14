#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "FILEIO.CH"

USER FUNCTION __LOCWSCFG   ;  RETURN  // "dummy" function - Internal Use 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao das estruturas                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
WSSTRUCT NFELOCENTIDADE
	WSDATA CUIT                 AS String OPTIONAL
	WSDATA INSCRPROVI           AS String OPTIONAL
	WSDATA CODFIL               AS String OPTIONAL
	WSDATA CODPROVINC           AS STRING 
	WSDATA COD_PAIS             AS STRING 
	WSDATA DESCPROVINC          AS STRING OPTIONAL
	WSDATA NOME                 AS STRING
	WSDATA FANTASIA             AS STRING OPTIONAL
	WSDATA CP                   AS STRING 
	WSDATA ENDERECO             AS STRING
	WSDATA NUM                  AS STRING OPTIONAL
	WSDATA COMPL                AS STRING OPTIONAL
	WSDATA BAIRRO               AS STRING OPTIONAL
	WSDATA REGMUN               AS STRING OPTIONAL
	WSDATA DDN                  AS STRING OPTIONAL
	WSDATA FONE                 AS STRING OPTIONAL
	WSDATA FAX                  AS STRING OPTIONAL
	WSDATA EMAIL                AS STRING OPTIONAL
ENDWSSTRUCT

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao do Web Service                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
WSSERVICE NFECFGLOC	;
	DESCRIPTION "<b>Serviço de administração e configuracion das Facturas Electronicas eletrônicas de Exportación da Argentina.</b><br><br>Este serviço permite a total integração com a Facturas Electronicas de Exportación da Argentina utilizando os web services disponibilizados."  ;
	NAMESPACE "http://webservices.totvs.com.br/nfsearg.apw"

	WSDATA UserToken              AS STRING
	WSDATA Id_Ent                 AS STRING
	WSDATA Empresa                AS NFELOCENTIDADE
	WSDATA MSG                    AS STRING
	WSDATA Ambiente               AS INTEGER
	WSDATA Versao                 AS STRING
	WSDATA VersoesNFe             AS STRING
	WSDATA Certificate            AS BASE64BINARY
	WSDATA PASSWORD               AS BASE64BINARY
	WSDATA CUIT               	  AS STRING
	WSDATA CODFIL				  AS STRING
	WSDATA CODPROV                AS STRING
	
	WSMETHOD AdmEmpLoc			DESCRIPTION "<b>Método de administracao da tabela de empresas.</b><br><br>Este método deve ser utilizado para informar ao sistema quais empresas estão habilitadas a utilização dos serviós da Factura Elctronica. A identificação de uma empresa é realizada através da chave CUIT,CodFil e Provincia, caso uma empresa altere estes dados, o sistema irá identificar uma nova empresa e portanto deve-se realizar o encerramento das escriturações antes de realizar esta operação.<br>Por questões de segurança e garantia da integridade da informação sugerimos que antes de executar cada serviço o código da entidade empresarial seja obtido através da execução deste método."
	WSMETHOD GetAdmEmpLocID 	DESCRIPTION "<b>Método de recupeção do ID da tabela de empresas.</b><br><br>Este método deve ser utilizado quando houver necessidade em saber-se o ID da entidade, sem a necessidade de atualização das tabelas internas."
	WSMETHOD CfgAmbLoc			DESCRIPTION "<b>Método de parametrização se AMBIENTE de emissão da factura Electronica de Exportação.</b><br><br>Este método deve ser utilizado para informar ao sistema o Ambiente é Produção(1), Homologação(2) ou configuração(0)."
	WSMETHOD CfgVerLoc		    DESCRIPTION "<b>Método de parametrização da versão do layout do manual de integração (contribuinte) da nota fiscal eletrônica.</b><br><br>Este método deve ser utilizado para informar ao sistema para qual versão o sistema deve converter o XML recebido do ERP. Caso a versão não seja informada o método irá retornar a lista de versões disponíveis. Caso a versão informada seja '0.00' o método irá retornar a versão configurada. Caso a versao informada seja '9.99' o metodo nao ira configurar a versao."
	WSMETHOD CfgLocCertPfx		DESCRIPTION "<b>Método de administração dos certificados digitais para a nota fiscal eletrônica.</b><br><br>Este método deve ser utilizado para informar ao sistema qual certificado digital deverá ser utilizado para a assinatura da nota fiscal eletrônica.<br>Lembre-se os certificado digital deve ser informado no formato do pfx."	
	WSMETHOD LocCfgReady   		DESCRIPTION "<b>Método para verificação da configuração do Totvs Services.</b><br><br>Este método deve ser utilizado para verificar se o serviço do Totvs Services possui os certificados digitais."
	WSMETHOD LocConnect         DESCRIPTION "<b>Método para teste de conexão com o Totvs Services.</b><br><br>Este método deve ser utilizado para verificar se o serviço do Totvs Services esta no ar."
ENDWSSERVICE


WSMETHOD AdmEmpLoc WSRECEIVE USERTOKEN,Empresa  WSSEND ID_ENT WSSERVICE NFECFGLOC

Local lRetorno    := .T.
Local nX          := 0
Local dData       := Date()
Local cQuery      := ""
Local lArqCNPJ    := GetSrvProfString("NFESPED_CNPJ","0")=="1"
Local cArqCNPJ    := "SPEDCNPJ.TXT"
Local cCNPJs      := ""
Local cCodInsc    := ""
Local lGrv001B    := .T.
Local lUsaSpedFis := AllTrim(GetSrvProfString("SPED_USAFIS","0"))=="1                                               
Local cCuit		  := ""	
Private cVar      := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa o ambiente                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
InitSped()

If lArqCNPJ 
	If FT_FUSE(cArqCNPJ) > 0
		FT_FGotop()
		While !FT_FEOF()
			cCNPJs += FT_FREADLN()+","
			FT_FSKIP()
	    EndDo
	    FT_FUSE()
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Parametros                                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFAULT Self:Empresa:CUIT		       := ""
DEFAULT Self:Empresa:INSCRPROVI        := ""
DEFAULT Self:Empresa:CODFIL            := ""
DEFAULT Self:Empresa:CODPROVINC        := ""
DEFAULT Self:Empresa:COD_PAIS          := ""
DEFAULT Self:Empresa:DESCPROVINC       := ""
DEFAULT Self:Empresa:NOME              := ""
DEFAULT Self:Empresa:FANTASIA          := ""
DEFAULT Self:Empresa:CP                := ""
DEFAULT Self:Empresa:ENDERECO          := ""
DEFAULT Self:Empresa:NUM               := ""
DEFAULT Self:Empresa:COMPL             := ""
DEFAULT Self:Empresa:BAIRRO            := ""
DEFAULT Self:Empresa:REGMUN            := ""
DEFAULT Self:Empresa:DDN               := ""
DEFAULT Self:Empresa:FONE              := ""
DEFAULT Self:Empresa:FAX               := ""
DEFAULT Self:Empresa:EMAIL             := ""


If Self:UserToken == "TOTVS" .And. Select("SPED000L")<>0
	Self:Empresa:CUIT 		  := PadR(Self:Empresa:CUIT,Len(SPED001L->CUIT))
	Self:Empresa:INSCRPROVI   := PadR(Self:Empresa:INSCRPROVI,Len(SPED001L->INSPROV))
	Self:Empresa:CODPROVINC   := PadR(Self:Empresa:CODPROVINC,Len(SPED001L->CODPROV))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Analisa se os dados enviados estao corretos                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRetorno .And. (Empty(Self:Empresa:CUIT))
		SetSoapFault("TOTVS SPED Services"+CRLF+;
					"CUIT:"+Self:Empresa:CUIT+;
					"Inscr. Provincia:"+Self:Empresa:INSCRPROVI+;
					"Provincia:"+Self:CODPROVINC,;
					"Empresas: 001 - CUIT em branco")
		lRetorno := .F.
	EndIf	
	If lRetorno .And. !Empty(Self:Empresa:CUIT) .And. (Len(Alltrim(Self:Empresa:CUIT)) <= 10 .Or. !CuitNfe(Self:Empresa:CUIT,,@cCuit))
		SetSoapFault("TOTVS SPED Services"+CRLF+;
					"CUIT:"+Self:Empresa:CUIT+;
					"Inscr. Provincia:"+Self:Empresa:INSCRPROVI+;
					"Provincia:"+Self:Empresa:CODPROVINC,;
					"Empresas: 002 - CUIT INVÁLIDO "+cCuit)
		lRetorno := .F.
	EndIf	
	If lRetorno .And. (Empty(Self:Empresa:CODPROVINC) .Or. aScan(GetRegCode(),{|x| x[1] == Self:Empresa:CODPROVINC})==0)
		SetSoapFault("TOTVS SPED Services"+CRLF+;
					"CUIT:"+Self:Empresa:CUIT+;
					"Inscr. Provincia:"+Self:Empresa:INSCRPROVI+;
					"Provincia:"+Self:Empresa:CODPROVINC,;
					"Empresas: 003 - Codigo da Provincia invalido")
		lRetorno := .F.	
	EndIf
	If lRetorno .And. Empty(Self:Empresa:NOME)
		SetSoapFault("TOTVS SPED Services"+CRLF+;
					"CUIT:"+Self:Empresa:CUIT+;
					"Inscr. Provincia:"+Self:Empresa:INSCRPROVI+;
					"Provincia:"+Self:Empresa:CODPROVINC,;
					"Empresas: 004 - Nome empresarial não preenchido")
		lRetorno := .F.
	EndIf
	If lRetorno .And. Empty(Self:Empresa:CP)
		SetSoapFault("TOTVS SPED Services"+CRLF+;
					"CUIT:"+Self:Empresa:CUIT+;
					"Inscr. Provincia:"+Self:Empresa:INSCRPROVI+;
					"Provincia:"+Self:Empresa:CODPROVINC,;
					"Empresas: 0O5 - CP não preenchido")
		lRetorno := .F.
	EndIf
	If lRetorno .And. Empty(Self:Empresa:ENDERECO)
		SetSoapFault("TOTVS SPED Services"+CRLF+;
					"CUIT:"+Self:Empresa:CUIT+;
					"Inscr. Provincia:"+Self:Empresa:INSCRPROVI+;
					"Provincia:"+Self:Empresa:CODPROVINC,;
					"Empresas: 006 - Logradouro não preenchido")
		lRetorno := .F.
	EndIf
	If lRetorno .And. Empty(Self:Empresa:CODFIL)
		SetSoapFault("TOTVS SPED Services"+CRLF+;
					"CUIT:"+Self:Empresa:CUIT+;
					"Inscr. Provincia:"+Self:Empresa:INSCRPROVI+;
					"Provincia:"+Self:Empresa:CODPROVINC,;
					"Empresas: 007 - Codigo da Filial não Preenchido")
		lRetorno := .F.
	EndIf
	If lRetorno
		Begin Transaction
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica a operacao                                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			dbSelectArea("SPED001L")
			dbSetOrder(2)
			If MsSeek(PadR(Self:Empresa:CUIT,Len(SPED001L->CUIT))+PadR(Self:Empresa:CODFIL,Len(SPED001L->CODFIL))+PadR(Self:Empresa:CODPROVINC,Len(SPED001L->CODPROV)))
				RecLock("SPED001L",.F.)
				SPED001L->INSPROV 	:= Self:Empresa:INSCRPROVI  	
				SPED001L->(MsUnlock())
			Else	
				RecLock("SPED001L",.T.)
				SPED001L->CUIT  	:= Self:Empresa:CUIT
				SPED001L->CODFIL 	:= Self:Empresa:CODFIL
				SPED001L->INSPROV 	:= Self:Empresa:INSCRPROVI
				SPED001L->CODPROV   := Self:Empresa:CODPROVINC
				SPED001L->ID_ENT    := StrZero(SPED001L->(RecNo()),6,0)
	            SPED001L->(MsUnlock())
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se os dados cadastrais foram alterados                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SPED001M")
			BeginSql Alias "SQLSPED001M"	
				SELECT A.DTULTALT
				  FROM SPED001M A
				 WHERE A.ID_ENT = %Exp:SPED001L->ID_ENT% 
				   AND A.DTULTALT = (SELECT MAX(DTULTALT)
					                   FROM SPED001M B
                                      WHERE B.ID_ENT = %Exp:SPED001L->ID_ENT% 
                                        AND	B.%notdel%) AND	
				A.%notdel% AND 
				A.COD_PAIS = %Exp:Self:Empresa:COD_PAIS% AND
				A.NOME = %Exp:Self:Empresa:NOME% AND
				A.FANTASIA = %Exp:Self:Empresa:FANTASIA% AND
				A.CP = %Exp:Self:Empresa:CP% AND
				A.ENDERECO = %Exp:Self:Empresa:ENDERECO% AND
				A.NUM = %Exp:Self:Empresa:NUM% AND
				A.COMPL = %Exp:Self:Empresa:COMPL% AND
				A.BAIRRO = %Exp:Self:Empresa:BAIRRO% AND
				A.DDN = %Exp:Self:Empresa:DDN% AND
				A.FONE = %Exp:Self:Empresa:FONE% AND
				A.FAX = %Exp:Self:Empresa:FAX% AND
				A.EMAIL = %Exp:Self:Empresa:EMAIL%
			
			EndSql
			
			TcSetField("SQLSPED001M","DTULTALT","D",8,0)
			                 
			
			If SQLSPED001M->DTULTALT <> Date()
				If Empty(SQLSPED001M->DTULTALT)
					SQLSPED001M->(dbCloseArea())
					BeginSql Alias "SQLSPED001M"	
						SELECT MAX(DTULTALT) DTULTALT
							FROM SPED001M B
							WHERE
							B.ID_ENT = %Exp:SPED001L->ID_ENT% AND
							B.%notdel%
					EndSql
					TcSetField("SQLSPED001M","DTULTALT","D",8,0)
					If Empty(SQLSPED001M->DTULTALT)
						dData := STOD("19800101")
					Else
						dData := Date()
					EndIf
				Else
					dData := SQLSPED001M->DTULTALT
				EndIf			

				dbSelectArea("SPED001M")
				dbSetOrder(1)
				If MsSeek(SPED001L->ID_ENT+DTOS(dData))
					If Alltrim(SPED001M->DTULTALT) <> Alltrim(dData) .Or. Alltrim(SPED001M->COD_PAIS)<>Alltrim(Self:Empresa:COD_PAIS); 
						.Or. Alltrim(SPED001M->NOME)<>Alltrim(Self:Empresa:NOME) .Or. Alltrim(	SPED001M->FANTASIA)<>Alltrim(Self:Empresa:FANTASIA); 
						.Or. Alltrim(SPED001M->CP)<>Alltrim(Self:Empresa:CP) .Or. Alltrim(SPED001M->ENDERECO)<>Alltrim(Self:Empresa:ENDERECO);
						.Or. Alltrim(SPED001M->COMPL)<>Alltrim(Self:Empresa:COMPL)	.Or. Alltrim(SPED001M->BAIRRO)<>Alltrim(Self:Empresa:BAIRRO);
						.Or. Alltrim(SPED001M->DDN)<>Alltrim(Self:Empresa:DDN) .Or. Alltrim(SPED001M->FONE)<>Alltrim(Self:Empresa:FONE); 
						.Or. Alltrim(SPED001M->FAX)<>Alltrim(Self:Empresa:FAX) .Or. Alltrim(SPED001M->EMAIL)<>Alltrim(Self:Empresa:EMAIL);
						.Or. Alltrim(SPED001M->NUM)<>Alltrim(Self:Empresa:NUM)								
						
						RecLock("SPED001M",.F.)                    
						SPED001M->ID_ENT  := SPED001L->ID_ENT
						SPED001M->DTULTALT:= dData
						SPED001M->COD_PAIS:= Self:Empresa:COD_PAIS
						SPED001M->NOME    := Self:Empresa:NOME 
						SPED001M->FANTASIA:= Self:Empresa:FANTASIA 
						SPED001M->CP      := Self:Empresa:CP 
						SPED001M->ENDERECO:= Self:Empresa:ENDERECO 
						SPED001M->NUM     := Self:Empresa:NUM 
						SPED001M->COMPL   := Self:Empresa:COMPL 
						SPED001M->BAIRRO  := Self:Empresa:BAIRRO
						SPED001M->DDN     := Self:Empresa:DDN 
						SPED001M->FONE    := Self:Empresa:FONE 
						SPED001M->FAX     := Self:Empresa:FAX 
						SPED001M->EMAIL   := Self:Empresa:EMAIL							
					EndIf			
				Else
					RecLock("SPED001M",.T.)


					SPED001M->ID_ENT  := SPED001L->ID_ENT
					SPED001M->DTULTALT:= dData
					SPED001M->COD_PAIS:= Self:Empresa:COD_PAIS 
					SPED001M->NOME    := Self:Empresa:NOME 
					SPED001M->FANTASIA:= Self:Empresa:FANTASIA 
					SPED001M->CP      := Self:Empresa:CP 
					SPED001M->ENDERECO:= Self:Empresa:ENDERECO 
					SPED001M->NUM     := Self:Empresa:NUM 
					SPED001M->COMPL   := Self:Empresa:COMPL 
					SPED001M->BAIRRO  := Self:Empresa:BAIRRO
					SPED001M->DDN     := Self:Empresa:DDN 
					SPED001M->FONE    := Self:Empresa:FONE 
					SPED001M->FAX     := Self:Empresa:FAX 
					SPED001M->EMAIL   := Self:Empresa:EMAIL				
				EndIf
			EndIf
			SPED001M->(MsUnlock())            

			SQLSPED001M->(dbCloseArea())
			dbSelectArea("SPED001M")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Preenche a variavel de retorno do WS                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Self:ID_ENT := SPED001L->ID_ENT
			DbCommitAll()
		End Transaction
		MsUnLockAll() 
	EndIf
Else
	If Select("SPED000L")==0
		SetSoapFault("TOTVS SPED Services","Bad configuration"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"NFELOC_WSNFELOC não encontrou a tabela SPED000L. Verifique se o TOTVS SERVICE SPED foi devidamente configurado."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: AdmEmpLoc.")
	Else	
		SetSoapFault("TOTVS SPED Services","NFELOC_WSNFELOC Invalid Token"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Verifique o User Token."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: AdmEmpLoc.")
	EndIf
	lRetorno := .F.
EndIf
Return(FinishSped(lRetorno))  

WSMETHOD GetAdmEmpLocID WSRECEIVE USERTOKEN,CUIT,CODFIL,CODPROV WSSEND ID_ENT WSSERVICE NFECFGLOC

Local lRetorno := .T.
Local nX       := 0
Local dData    := Date()
Local cQuery   := ""                                      
Local cCuit	   := ""
Private cVar := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa o ambiente                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
InitSped()

If Self:UserToken == "TOTVS" .And. Select("SPED000L")<>0
	Self:CUIT := PadR(Self:CUIT,Len(SPED001L->CUIT))
	Self:CODFIL  := PadR(Self:CODFIL,Len(SPED001L->CODFIL))
	Self:CODPROV   := PadR(Self:CODPROV,Len(SPED001L->CODPROV))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Analisa se os dados enviados estao corretos                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRetorno .And. (Empty(Self:CUIT))
		SetSoapFault("TOTVS SPED Services"+CRLF+;
					"CUIT:"+Self:CUIT+;
					"Filial:"+Self:CODPROV+;
					"Filial :"+Self:CODFIL,;
					"Empresas: 001 - CUIT em branco")
		lRetorno := .F.
	EndIf	                                                         
	If lRetorno .And. !Empty(Self:CUIT) .And. (Len(Alltrim(Self:CUIT)) <= 10 .Or. !CuitNfe(Self:CUIT,,@cCuit))
		SetSoapFault("TOTVS SPED Services"+CRLF+;
					"CUIT:"+Self:CUIT+;        
					"Filial:"+Self:CODFIL+;
					"Provincia:"+Self:CODPROV,;
					"Empresas: 002 - CUIT INVÁLIDO "+cCuit)
		lRetorno := .F.
	EndIf	
	If lRetorno .And. (Empty(Self:CODPROV) .Or. aScan(GetRegCode(),{|x| x[1] == Self:CODPROV})==0)
		SetSoapFault("TOTVS SPED Services"+CRLF+;
					"CUIT:"+Self:CUIT+;
					"Filial:"+Self:CODFIL+;
					"Provincia:"+Self:CODPROV,;
					"Empresas: 003 - Codigo da Provincia invalido")
		lRetorno := .F.	
	EndIf
	If lRetorno .And. Empty(Self:CODFIL)
		SetSoapFault("TOTVS SPED Services"+CRLF+;
					"CUIT:"+Self:CUIT+;
					"Filial:"+Self:CODFIL+;
					"Provincia:"+Self:CODPROV,;
					"Empresas: 004 - Codigo da Filial não Preenchido")
		lRetorno := .F.
	EndIf
	If lRetorno
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica a operacao                                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		dbSelectArea("SPED001L")
		dbSetOrder(2)
		If MsSeek(PadR(Self:CUIT,Len(SPED001L->CUIT))+PadR(Self:CODFIL,Len(SPED001L->CODFIL))+PadR(Self:CODPROV,Len(SPED001L->CODPROV)))
			Self:ID_ENT := SPED001L->ID_ENT
		Else
			Self:ID_ENT := ""
			SetSoapFault("TOTVS SPED Services"+CRLF+;
								"CUIT:"+Self:CUIT+;
								"Filial:"+Self:CODFIL+;
								"Provincia:"+Self:CODPROV,;
								"Empresas: 005 - Empresa não registrada.")
			lRetorno := .F.
		EndIf
	EndIf
Else
	If Select("SPED000L")==0
		SetSoapFault("TOTVS SPED Services","Bad configuration"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"SPED_WSADM01 não encontrou a tabela SPED000L. Verifique se o TOTVS SERVICE SPED foi devidamente configurado."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: GetAdmEmpresasID.")
	Else	
		SetSoapFault("TOTVS SPED Services","SPED_WSADM01 Invalid Token"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Verifique o User Token."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: GetAdmEmpresasID.")
	EndIf
	lRetorno := .F.
EndIf
Return(FinishSped(lRetorno))

WSMETHOD CfgAmbLoc WSRECEIVE USERTOKEN,ID_ENT,Ambiente WSSEND MSG WSSERVICE NFECFGLOC

	Local lRetorno := .T.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa o ambiente                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	InitSped()
	::MSG := ""
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Parametros                                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ::UserToken == "TOTVS" .And. Select("SPED000L")<>0
		If !Empty(::ID_ENT)
			dbSelectArea("SPED001L")
			dbSetOrder(1)
			If !MsSeek(::ID_ENT)
				SetSoapFault("TOTVS SPED Services","001 - Codigo de entidade invalido")
				lRetorno := .F.
			EndIf
		Else
			SetSoapFault("TOTVS SPED Services","002 - Codigo de entidade em branco")
			lRetorno := .F.
		EndIf
		If !(::Ambiente >= 0 .And. ::Ambiente <= 2)
			SetSoapFault("TOTVS SPED Services","003 - Codigo do ambiente inválido. Valores válidos: 0-Configuração,1-Produção,2-Homologação")
			lRetorno := .F.	
		EndIf
		If lRetorno .And. (::Ambiente >= 1 .And. ::Ambiente <= 2)
			LocPutMV("MV_AMBIENT",::ID_ENT,Str(::Ambiente,1))
		EndIf
		::MSG := IIf(LocGetMv("MV_AMBIENT",::ID_ENT)=="1","1-Produção","2-Homologação")
	Else
		If Select("SPED000L")==0
			SetSoapFault("TOTVS SPED Services","Bad configuration"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"NFELOC_WSNFELOC não encontrou a tabela SPED000L. Verifique se o TOTVS SERVICE SPED foi devidamente configurado."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: CfgAmbLoc.")
		Else	
			SetSoapFault("TOTVS SPED Services","NFELOC_WSNFELOC Invalid Token"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Verifique o User Token."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: CfgAmbLoc.")
		EndIf
		lRetorno := .F.
	EndIf
	Return(FinishSped(lRetorno))
	
	WSMETHOD CfgVerLoc WSRECEIVE USERTOKEN,ID_ENT,Versao WSSEND VersoesNFe WSSERVICE NFECFGLOC

	Local lRetorno := .T.
	Local aVersao  := {}
	Local nX       := 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa o ambiente                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aadd(aVersao,"9.99")
	aadd(aVersao,"1.00")
	::VersoesNfe := ""
	If Empty(::Versao)
		For nX := 1 To Len(aVersao)
			::VersoesNfe += aVersao[nX]+"|"
		Next nX
	EndIf
	InitSped()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Parametros                                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ::UserToken == "TOTVS" .And. Select("SPED000L")<>0
		If !Empty(::ID_ENT)
			dbSelectArea("SPED001L")
			dbSetOrder(1)
			If !MsSeek(::ID_ENT)
				SetSoapFault("TOTVS SPED Services","001 - Codigo de entidade invalido")
				lRetorno := .F.
			EndIf
		Else
			SetSoapFault("TOTVS SPED Services","002 - Codigo de entidade em branco")
			lRetorno := .F.
		EndIf
		If lRetorno 	
			Do Case
				Case ::Versao == "0.00"
					::VersoesNfe := LocGetMv("MV_VERSAO",::ID_ENT)
				Case !Empty(::Versao) .And. aScan(aVersao,::Versao)==0
					SetSoapFault("TOTVS SPED Services","003 - Versao incorreta")
					lRetorno := .F.	
				OtherWise
					LocPutMV("MV_VERSAO",::ID_ENT,::Versao)
			EndCase
		EndIf
	Else
		If Select("SPED000L")==0
			SetSoapFault("TOTVS SPED Services","Bad configuration"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"SPED_WSCFG01 não encontrou a tabela SPED000L. Verifique se o TOTVS SERVICE SPED foi devidamente configurado."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: CfgVerLoc.")
		Else	
			SetSoapFault("TOTVS SPED Services","SPED_WSCFG01 Invalid Token"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Verifique o User Token."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: CfgVerLoc.")
		EndIf
		lRetorno := .F.
	EndIf
	Return(FinishSped(lRetorno))
	
	
WSMETHOD CfgLocCertPfx WSRECEIVE USERTOKEN,ID_ENT,Certificate,PASSWORD WSSEND MSG WSSERVICE NFECFGLOC

	Local aInfo     := {}
	Local cArqPFX   := ""
	Local cArqCert  := ""
	Local cLocalFile:= ""
	Local cExtFile  := ""
	Local cRegistro := ""
	Local nHandle   := 0
	Local nAt1      := 0
	Local nAt2      := 0	
	Local cDir      := IIf(IsSrvUnix(),"/certs/", "\certs\")
	Local cXml      := ""
	Local cCert     := ""
	Local cCertAll  := ""	
	Local cRootPath := StrTran(GetSrvProfString("RootPath","")+IIf(!IsSrvUnix(),"\","/"),IIf(!IsSrvUnix(),"\\","//"),IIf(!IsSrvUnix(),"\","/"))
	Local cErro     := ""
	Local dDataIni  := Date()
	Local dDataFim  := Date()
	Local lBreak    := .F.
	Local lRetorno  := .T.	
	Local bErro     := ErrorBlock({|e| lBreak := .T. })	
	Local cNewFunc  := ""
	Local cSSL2     := GetPvProfString('SSLConfigure','SSL2','0', GetAdv97())	
	Local cSSL3     := GetPvProfString('SSLConfigure','SSL3','1', GetAdv97())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa o ambiente                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cRootPath  := StrTran(cRootPath,IIf(!IsSrvUnix(),"\\","//"),IIf(!IsSrvUnix(),"\","/"))
	InitSped()
	::MSG := ""
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Parametros                                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ::UserToken == "TOTVS" .And. Select("SPED000L")<>0
		If !Empty(::ID_ENT)
			dbSelectArea("SPED001L")
			dbSetOrder(1)
			If !MsSeek(::ID_ENT)
				SetSoapFault("TOTVS SPED Services","001 - Codigo de entidade invalido")
				lRetorno := .F.
			EndIf
		Else
			SetSoapFault("TOTVS SPED Services","002 - Codigo de entidade em branco")
			lRetorno := .F.
		EndIf
		If Empty(::Certificate) .Or. Empty(::Password)
			SetSoapFault("TOTVS SPED Services","003 - Certificado, Privatekey ou Senha em branco não permitido")
			lRetorno := .F.
		EndIf
		If PadR(GetBuild(),12) <  "7.00.080307A" .And. IsSrvUnix()
			SetSoapFault("TOTVS SPED Services","004 - PFX não aceito em servidor Linux para esta versão de binário")
			lRetorno := .F.	
		EndIf
		If lRetorno
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Desliga o HSM                                                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//SpedPutMV("MV_HSM",::ID_ENT,"0")
			//WritePProString('SSLConfigure','HSM' ,'0', GetAdv97())		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Extração dos certificados                                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MakeDir(cDir)
			If PadR(GetBuild(),12) <  "7.00.080307A"
				Begin Sequence
					cArqPFX := cDir+"LOC_"+::ID_ENT+"_pfx.pfx"
					nHandle := FCreate(cArqPFX)
					If !nHandle > 0
						Break					
					EndIf
					If !(fWrite(nHandle,::Certificate) == Len(::Certificate) .And. FClose(nHandle))
						Break
					EndIf
					::MSG +="Certificado (PFX)- Ok"+CRLF
					cNewFunc := "PFXCa2PEM"
					If !Empty(&cNewFunc.(cArqPFX,::PassWord))
						Break
					EndIf
					cArqCert := cDir+"LOC_"+::ID_ENT+"_ca.pem"
					FErase(cArqCert)
					FRename(cArqPFX+"_ca.pem",cArqCert)
					cCert    := MemoRead(cArqCert)
					If Len(cCert)>0
					    ::MSG +="Autoridades certificadoras convertidas para formato apache - Ok"+CRLF
					Else
						::MSG +="Autoridades certificadoras ausentes ou senha inválida"+CRLF
					EndIf				
					cNewFunc := "PFXCert2PEM"
					If !Empty(&cNewFunc.(cArqPFX,::PassWord))
						Break
					EndIf
					cArqCert := cDir+"LOC_"+::ID_ENT+"_cert.pem"
					FErase(cArqCert)
					FRename(cArqPFX+"_cert.pem",cArqCert)
					cCert := MemoRead(cArqCert)			    
					If "CERTIFICATE"$cCert
					    ::MSG +="Certificado convertido para formato apache - Ok"+CRLF
					Else
						::MSG +="Certificado não convertido"+CRLF
						Break
					EndIf
					cNewFunc := "PFXKey2PEM"
					If !Empty(&cNewFunc.(cArqPFX,::PassWord))
						Break
					EndIf
					cArqCert := cDir+"LOC_"+::ID_ENT+"_key.pem"
					FErase(cArqCert)
					FRename(cArqPFX+"_key.pem",cArqCert)
					cCert    := MemoRead(cArqCert)
					If "PRIVATE KEY"$cCert
					    ::MSG +="PrivateKey convertida para formato apache - Ok"+CRLF
					Else
						::MSG +="PrivateKey - não reconhecido"+CRLF
						Break
					EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Assina as Nfe pendentes                                                 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cXml := '<NFe xmlns="http://www.portalfiscal.inf.br/nfe">'
					cXml += '<infNFe versao="0.00" Id="NFe00000000001111111111222222222233333333331234">'
					cXml += '<ide>teste</ide>'
					cXml += '</infNFe>'
					cXml += "</NFe>"
					cNfe := LocSignXML(cXml,"infNFe","Id",Self:ID_ENT)
					If !Empty(cNfe)
						::MSG +="Password - Ok"+CRLF
						::MSG += CRLF
					Else
						Break
					EndIf
	                cCert := MemoRead(cDir+"LOC_"+::ID_ENT+"_cert.pem")
	                nAt1 := At(Upper("friendlyName:"),Upper(cCert))
	                If nAt1 <> 0
		                nAt2 := At(Chr(10),SubStr(cCert,nAt1))
						::MSG += "Certificado registrado para a empresa: "+SubStr(cCert,nAt1+14,nAt2-15)
					EndIf
					If !lBreak
						Begin Transaction
							RecLock("SPED001L")
							SPED001L->PASSCERT := Encode64(::PassWord)
							MsUnLock()
						End Transaction
					EndIf
					If !lBreak
						If Empty(GetPvProfString('SSLConfigure','CertificateClient','', GetAdv97()))
							WritePProString('SSLConfigure','HSM' ,'0', GetAdv97())
							WritePProString('SSLConfigure','SSL2',cSSL2, GetAdv97())
							WritePProString('SSLConfigure','SSL3',cSSL3, GetAdv97())
							WritePProString('SSLConfigure','TLS1','1', GetAdv97())
							WritePProString('SSLConfigure','BUGS','1', GetAdv97())
							WritePProString('SSLConfigure','CertificateClient',cRootPath+SubStr(cDir,2)+"LOC_"+::ID_ENT+"_cert.pem", GetAdv97())
							WritePProString('SSLConfigure','KeyClient',cRootPath+SubStr(cDir,2)+"LOC_"+::ID_ENT+"_key.pem", GetAdv97())
							//WritePProString('SSLConfigure','PassPhrase',::PassWord, GetAdv97())
						EndIf
					EndIf				
				Recover
					FErase(cDir+"LOC_"+::ID_ENT+"_cert.pem")
					FErase(cDir+"LOC_"+::ID_ENT+"_key.pem")
					If Empty(cArqPfx)
						::MSG := "Falha de gravação. Verifique os direitos de acesso ao diretório do Totvs Services"
					Else
						::MSG +="Password - Invalida"+CRLF
						::MSG += CRLF
						::MSG += "Certificado não registrado!!!"
					EndIf
					lRetorno := .F.
					SetSoapFault("TOTVS SPED Services",::MSG)
				End Sequence
			Else
				Begin Sequence
					FErase(cDir+"LOC_"+::ID_ENT+"_pfx.pfx")
					FErase(cDir+"LOC_"+::ID_ENT+"_all.pem")
					FErase(cDir+"LOC_"+::ID_ENT+"_ca.pem")
					FErase(cDir+"LOC_"+::ID_ENT+"_cert.pem")
					FErase(cDir+"LOC_"+::ID_ENT+"_key.pem")
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Grava o Certificado pfx recebido                                        ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
					cArqPFX := cDir+"LOC_"+::ID_ENT+"_pfx.pfx"
					nHandle := FCreate(cArqPFX)
					If !nHandle > 0
						Break
					EndIf
					If !(fWrite(nHandle,::Certificate) == Len(::Certificate) .And. FClose(nHandle))
						Break
					EndIf
					::MSG +="Certificado (PFX)- Ok"+CRLF
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Analisa ha presença das autoridades certificadoras                      ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cArqCert   := cDir+"LOC_"+::ID_ENT+"_ca.pem"
					cNewFunc := "PFXCa2PEM"
					&cNewFunc.(cArqPFX,cArqCert,@cErro,::PassWord)
					If !Empty(cErro)
						::MSG += cErro
						Break
					EndIf
					cCert := MemoRead(cArqCert)
					cCertAll := cCert
					If Len(cCert)>0
					    ::MSG +="Autoridades certificadoras convertidas para formato apache - Ok"+CRLF
					Else
						::MSG +="Autoridades certificadoras ausentes ou senha inválida"+CRLF
						Break
					EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Extrai o certificado digital                                            ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cArqCert   := cDir+"LOC_"+::ID_ENT+"_cert.pem"
					cNewFunc := "PFXCert2PEM"
					&cNewFunc.(cArqPFX,cArqCert,@cErro,::PassWord)					
					If !Empty(cErro)
						::MSG += cErro
						Break
					EndIf
					cCert    := MemoRead(cArqCert)
					cCertAll := cCert + cCertAll
					If "CERTIFICATE"$cCert
					    ::MSG +="Certificado convertido para formato apache - Ok"+CRLF
					Else
						::MSG +="Certificado não convertido"+CRLF
						Break
					EndIf
					MemoWrite(cDir+"LOC_"+::ID_ENT+"_all.pem",cCertAll)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Extrai a Private Key                                                    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cArqCert   := cDir+"LOC_"+::ID_ENT+"_key.pem"
					cNewFunc := "PFXKey2PEM"
					&cNewFunc.(cArqPFX,cArqCert,@cErro,::PassWord)
					If !Empty(cErro)
						Break
					EndIf
					cCert    := MemoRead(cArqCert)
					If "PRIVATE KEY"$cCert
					    ::MSG +="PrivateKey convertida para formato apache - Ok"+CRLF
					Else
						::MSG +="PrivateKey - não reconhecido"+CRLF
						Break
					EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Assina as Nfe pendentes                                                 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cXml := '<NFe xmlns="http://www.portalfiscal.inf.br/nfe">'
					cXml += '<infNFe versao="0.00" Id="NFe00000000001111111111222222222233333333331234">'
					cXml += '<ide>teste</ide>'
					cXml += '</infNFe>'
					cXml += "</NFe>"
					cNfe := LocSignXML(cXml,"infNFe","Id",Self:ID_ENT)
					If !Empty(cNfe)
						::MSG +="Password - Ok"+CRLF
						::MSG += CRLF
					Else
						Break
					EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Analisa as informacoes do certificado digital                           ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cNewFunc  := "PfxInfo"
					aInfo := &cNewFunc.(cArqPFX,::PassWord)
					If Len(aInfo) > 0 .And. Len(aInfo[1])>=5
						dDataIni := Ctod(SubStr(aInfo[1][4],5,2)+"/"+SubStr(aInfo[1][4],3,2)+"/20"+SubStr(aInfo[1][4],1,2))
						dDataFim := Ctod(SubStr(aInfo[1][5],5,2)+"/"+SubStr(aInfo[1][5],3,2)+"/20"+SubStr(aInfo[1][5],1,2))
						cRegistro:= aInfo[1][2]
						If At("/CN=",cRegistro) >= 0
							cRegistro:= SubStr(cRegistro,At("/CN=",cRegistro)+4)
						EndIf
						::MSG +="Registrado para: "+cRegistro+CRLF
						::MSG +="Validade de "+Dtoc(dDataIni)+" ate "+Dtoc(dDataFim)+CRLF
						If dDataFim < Date()
							::MSG +="Certificado vencido"+CRLF
							Break
						EndIf
					EndIf
					If !lBreak
						RecLock("SPED001L")
						SPED001L->PASSCERT := Encode64(::PassWord)
						MsUnLock()
						If GetPvProfString('SSLConfigure','CertificateClient',cRootPath+SubStr(cDir,2)+::ID_ENT+"_all.pem", GetAdv97()) == cRootPath+SubStr(cDir,2)+::ID_ENT+"_all.pem"
							WritePProString('SSLConfigure','HSM' ,'0', GetAdv97())
							WritePProString('SSLConfigure','SSL2',cSSL2, GetAdv97())
							WritePProString('SSLConfigure','SSL3',cSSL3, GetAdv97())
							WritePProString('SSLConfigure','TLS1','1', GetAdv97())
							WritePProString('SSLConfigure','BUGS','1', GetAdv97())
							WritePProString('SSLConfigure','CertificateClient',cRootPath+SubStr(cDir,2)+"LOC_"+::ID_ENT+"_all.pem", GetAdv97())
							WritePProString('SSLConfigure','KeyClient',cRootPath+SubStr(cDir,2)+"LOC_"+::ID_ENT+"_key.pem", GetAdv97())
							//WritePProString('SSLConfigure','PassPhrase',::PassWord, GetAdv97())
							cNewFunc := "HttpSSLClient"
							&cNewFunc.(0,1,1,::PassWord,cDir+"LOC_"+::ID_ENT+"_all.pem",cDir+"LOC_"+::ID_ENT+"_key.pem")
						EndIf
					EndIf				
				Recover
					FErase(cDir+"LOC_"+::ID_ENT+"_pem.pem")
					FErase(cDir+"LOC_"+::ID_ENT+"_all.pem")
					FErase(cDir+"LOC_"+::ID_ENT+"_ca.pem")
					FErase(cDir+"LOC_"+::ID_ENT+"_cert.pem")
					FErase(cDir+"LOC_"+::ID_ENT+"_key.pem")
					If Empty(cArqPfx)
						::MSG := "Falha de gravação. Verifique os direitos de acesso ao diretório do Totvs Services"
					Else
						::MSG += CRLF
						::MSG += "Certificado não registrado!!!"
					EndIf
					lRetorno := .F.
					SetSoapFault("TOTVS SPED Services",::MSG)
				End Sequence
			EndIf			
		EndIf
	Else
		If Select("SPED000L")==0
			SetSoapFault("TOTVS SPED Services","Bad configuration"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"SPED_WSCFG01 não encontrou a tabela SPED000L. Verifique se o TOTVS SERVICE SPED foi devidamente configurado."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: CfgCertificatePfx.")
		Else	
			SetSoapFault("TOTVS SPED Services","SPED_WSCFG01 Invalid Token"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Verifique o User Token."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: CfgCertificatePfx.")
		EndIf
		lRetorno := .F.
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Recupera a integridade da rotina                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	FErase(cDir+"LOC_"+::ID_ENT+"_pfx.pfx")
	ErrorBlock(bErro)	
	Return(FinishSped(lRetorno))
	
	
WSMETHOD LocCfgReady     WSRECEIVE USERTOKEN,ID_ENT WSSEND MSG WSSERVICE NFECFGLOC
	
	Local lRetorno := .T.
	Local cDir     := IIf(IsSrvUnix(),"certs/", "certs\")
	Local cDirSchema := IIf(IsSrvUnix(),"/schemas/", "\schemas\")
    Local cFile := IIf(IsSrvUnix(),"/", "\")+cDir+::ID_ENT+"_cert.pem"
    Local nHandle := 0
    Local cNewFunc := ""

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa o ambiente                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	InitSped()
	::MSG := "Totvs Services ready"
	If ::UserToken == "TOTVS" .And. Select("SPED000L")<>0
		If !Empty(::ID_ENT)
			dbSelectArea("SPED001L")
			dbSetOrder(1)
			If !MsSeek(::ID_ENT)
				SetSoapFault("TOTVS SPED Services","001 - Codigo de entidade invalido")
				lRetorno := .F.
			EndIf
		Else
			SetSoapFault("TOTVS SPED Services","002 - Codigo de entidade em branco")
			lRetorno := .F.
		EndIf
		If lRetorno
			If (Empty(SPED001L->PASSCERT) .Or. !File(cDir+"loc_"+::ID_ENT+"_key.pem") .Or. !File(cDir+"loc_"+::ID_ENT+"_cert.pem"))
				SetSoapFault("TOTVS SPED Services","003 - Certificado não encontrado")
				lRetorno := .F.	
			EndIf
		EndIf
	Else
		If Select("SPED000L")==0
			SetSoapFault("TOTVS SPED Services","Bad configuration"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"SPED_WSCFG01 não encontrou a tabela SPED000. Verifique se o TOTVS SERVICE SPED foi devidamente configurado."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: LocCfgReady.")
		Else	
			SetSoapFault("TOTVS SPED Services","NFELOC_WSCFGNFELOC Invalid Token"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Verifique o User Token."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: LocCfgReady.")
		EndIf
		lRetorno := .F.
	EndIf
	Return(FinishSped(lRetorno))

	
WSMETHOD LocConnect     WSRECEIVE USERTOKEN WSSEND MSG WSSERVICE NFECFGLOC
	
	Local lRetorno := .T.
	If ::UserToken == "TOTVS" 
		InitSped()
		If Select("SPED000L")<>0
			InitNfeLoc()()
			::MSG := "Totvs Services ready"
		Else
			SetSoapFault("TOTVS SPED Services","Bad configuration"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"NFELOC_WSCFGNFELOC não encontrou a tabela SPED000. Verifique se o TOTVS SERVICE SPED foi devidamente configurado."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: LocConnect.")
			lRetorno := .F.
		EndIf
	Else
		SetSoapFault("TOTVS SPED Services","NFELOC_WSCFGNFELOC Invalid Token"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Verifique o User Token."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Método: LocConnect.")
		lRetorno := .F.
	EndIf
	Return(FinishSped(lRetorno))
