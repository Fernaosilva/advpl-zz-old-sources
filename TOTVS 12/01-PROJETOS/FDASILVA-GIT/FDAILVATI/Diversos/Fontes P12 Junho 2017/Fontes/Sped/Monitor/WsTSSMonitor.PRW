#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFormato em que as entidades sao retornadas ao clienteณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
WSSTRUCT TSSMEntidade
	WSDATA 	ID_MATRIZ            AS String OPTIONAL
	WSDATA 	CNPJ                 AS String OPTIONAL
	WSDATA 	CPF                  AS String OPTIONAL
	WSDATA 	IE                   AS String OPTIONAL
	WSDATA 	UF                   AS STRING
	WSDATA 	INDSITESP            AS STRING OPTIONAL
	WSDATA 	COD_MUN              AS STRING 
	WSDATA 	COD_PAIS             AS STRING 
	WSDATA 	IM                   AS STRING OPTIONAL
	WSDATA 	SUFRAMA              AS STRING OPTIONAL
	WSDATA 	NIT                  AS STRING OPTIONAL
	WSDATA 	NIRE                 AS STRING
	WSDATA 	DTRE                 AS DATE   OPTIONAL
	WSDATA 	NOME                 AS STRING
	WSDATA 	FANTASIA             AS STRING OPTIONAL
	WSDATA 	CEP                  AS STRING 
	WSDATA 	ENDERECO             AS STRING
	WSDATA 	NUM                  AS STRING OPTIONAL
	WSDATA 	COMPL                AS STRING OPTIONAL
	WSDATA 	BAIRRO               AS STRING OPTIONAL
	WSDATA 	MUN                  AS STRING OPTIONAL	
	WSDATA 	CEP_CP               AS STRING OPTIONAL
	WSDATA 	CP                   AS STRING OPTIONAL
	WSDATA 	DDD                  AS STRING OPTIONAL
	WSDATA 	FONE                 AS STRING OPTIONAL
	WSDATA 	FAX                  AS STRING OPTIONAL
	WSDATA 	EMAIL                AS STRING OPTIONAL
ENDWSSTRUCT
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFormato dos lotes recepcionados pelo TSS, transmitidos e retornados ao clienteณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
WSSTRUCT LOGLOTESTRANSMITIDOS 
	WSDATA 	LOTE               	AS INTEGER
	WSDATA 	AMBIENTE           	AS INTEGER
	WSDATA 	MODELIDADE         	AS INTEGER
	WSDATA 	STATUSLOTE         	AS STRING
	WSDATA 	DETALHESTATUSLOTE  	AS STRING
	WSDATA 	BYTELOTE		 	AS INTEGER
	WSDATA 	DATAGXMLCLI        	AS DATE
	WSDATA 	HORAGXMLCLI        	AS STRING
	WSDATA 	DATACLITSS         	AS DATE
	WSDATA 	HORACLITSS         	AS STRING
	WSDATA 	DATATSSSEF         	AS DATE
	WSDATA 	HORATSSSEF         	AS STRING
	WSDATA 	DATARECSEF         	AS DATE
	WSDATA 	HORARECSEF         	AS STRING
	WSDATA 	DATAPROCSEF        	AS DATE
	WSDATA 	HORAPROCSEF        	AS STRING
	WSDATA 	DATASEFTSS         	AS DATE
	WSDATA 	HORASEFTSS         	AS STRING
	WSDATA 	DATATSSCLI         	AS DATE
	WSDATA 	HORATSSCLI         	AS STRING
	WSDATA 	NFESLOTE           	AS STRING
	WSDATA	QTDNFESLOTE			AS INTEGER
	WSDATA	TMPMEDNFECLIENTE	AS FLOAT
	WSDATA	TMPMEDNFETSS		AS FLOAT
	WSDATA	TMPMEDNFESEFAZ		AS FLOAT
ENDWSSTRUCT
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMesmo formato de retorno dos lotes, porem detalhados por NF-eณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
WSSTRUCT LOGNFELOTESTRANSMITIDOS
	WSDATA 	NFEID              	AS STRING
	WSDATA 	NFECHV             	AS STRING
	WSDATA 	PROTOCOLO          	AS STRING
	WSDATA 	STATUSNFE          	AS STRING
	WSDATA 	DETALHESTATUSNFE   	AS STRING
	WSDATA 	BYTENFE				AS INTEGER
	WSDATA 	DATAGXMLCLI        	AS DATE
	WSDATA 	HORAGXMLCLI        	AS STRING
	WSDATA 	RESPGXMLCLI        	AS STRING
	WSDATA 	DATACLITSS         	AS DATE
	WSDATA 	HORACLITSS         	AS STRING
	WSDATA 	DATATSSSEF         	AS DATE
	WSDATA 	HORATSSSEF         	AS STRING
	WSDATA 	DATARECSEF         	AS DATE
	WSDATA 	HORARECSEF         	AS STRING
	WSDATA 	DATAPROCSEF        	AS DATE
	WSDATA 	HORAPROCSEF        	AS STRING
	WSDATA 	DATASEFTSS         	AS DATE
	WSDATA 	HORASEFTSS         	AS STRING
	WSDATA 	DATATSSCLI         	AS DATE
	WSDATA 	HORATSSCLI         	AS STRING
ENDWSSTRUCT
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณEstrutura generica para retorno dos tempos de comunicacao entre todos passos envolvidosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
WSSTRUCT ESTGENTMPMEDIO
	WSDATA	DTTMP				AS DATE
	WSDATA	QTDNFS				AS INTEGER
	WSDATA	TMPCLITSS			AS FLOAT
	WSDATA	TMPESPERATSS1		AS FLOAT
	WSDATA	TMPTSSSEFAZ			AS FLOAT
	WSDATA	TMPESPERASEFAZ		AS FLOAT
	WSDATA	TMPSEFAZTSS			AS FLOAT
	WSDATA	TMPESPERATSS2		AS FLOAT
ENDWSSTRUCT
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤdฟ
//ณFormato de retorno do calculo efetuado sobre o movimento de transmissao do TSS.         ณ
//ณEh retornado em 3 fases, dois dias atras da data passada, depois 1 e tambem a data aual.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤdู
WSSTRUCT CalcTmpMedioTSS
	WSDATA	TMPMED2DIA			AS ARRAY OF ESTGENTMPMEDIO
	WSDATA 	TMPMED1DIA			AS ARRAY OF ESTGENTMPMEDIO
	WSDATA 	TMPMEDHOJE			AS ARRAY OF ESTGENTMPMEDIO
ENDWSSTRUCT

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefinicao do Web Service                                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
WSSERVICE TSSMonitor	;
	DESCRIPTION "<b>Servi็o destinado a fornecer valores para anแlise das transmiss๕es das NF-e(s).</b><br><br>Este servi็o possibilita visualizar as informa็๕es de tempo para cada lote/NF-e transmitida e os tempos gastos por cada entidade envolvida, Cliente(ERP) -> TSS -> SEFAZ -> TSS -> Cliente(ERP)."  ;
	NAMESPACE "http://webservices.totvs.com.br/tssmonitor.apw"

	WSDATA 	USERTOKEN            	AS 	String
	WSDATA 	Empresa              	AS 	TSSMEntidade
	WSDATA 	Empresas             	AS 	ARRAY OF TSSMEntidade
	WSDATA 	ID_ENT               	AS 	STRING
	WSDATA 	CNPJ                 	AS 	String
	WSDATA 	CPF                  	AS 	String
	WSDATA 	IE                   	AS 	String
	WSDATA 	UF                   	AS 	STRING
	WSDATA 	AUTORIZACAO          	AS 	STRING
	WSDATA 	LOGLOTESTRANSM       	AS 	ARRAY OF LOGLOTESTRANSMITIDOS 
	WSDATA 	LOGNFELOTESTRANSM    	AS 	ARRAY OF LOGNFELOTESTRANSMITIDOS
	WSDATA 	LoteInicial          	AS 	INTEGER OPTIONAL
	WSDATA 	LoteFinal            	AS 	INTEGER OPTIONAL
	WSDATA 	Decrescente          	AS 	INTEGER OPTIONAL
	WSDATA 	LoteTransm           	AS 	INTEGER
	WSDATA 	TmpMedioTSS          	AS 	ARRAY OF CalcTmpMedioTSS
	WSDATA	DtMonitoramento			AS	DATE	OPTIONAL
	WSDATA	TpData					AS INTEGER	OPTIONAL
	WSDATA	DtBase					AS DATE		OPTIONAL

	WSMETHOD GetEmpresas    		DESCRIPTION "<b>M้todo de recupe็ใo da tabela de empresas.</b><br><br>Este m้todo deve ser utilizado quando houver necessidade de se obter todas as entidades existentes no cadastro de empresas do TSS."
	WSMETHOD LogTransmissaoLote	  	DESCRIPTION "<b>M้todo de consulta dos lotes de NF-e transmitidos เ SEFAZ.</b><br><br>Este m้todo deve ser utilizado quando houver a necessidade de se analisar o tempo utilizado na transmissao de um lote de NF-e do cliente เ SEFAZ e tamb้m seu retorno, o caminho inverso. Este m้todo retorna o tempo por lote, para retornar estes detalhes por NF-e, deve-se utilizar o servi็o `LogTransmissaoLoteNfe`."
	WSMETHOD LogTransmissaoLoteNfe	DESCRIPTION "<b>M้todo de consulta das NF-e(s) por lotes transmitidos เ SEFAZ.</b><br><br>Este m้todo deve ser utilizado quando houver a necessidade de se analisar o tempo utilizado por NF-e na transmissao de um lote do cliente เ SEFAZ e tamb้m seu retorno, o caminho inverso. Este m้todo retorna o tempo por NF-e para um lote especํfico, para retornar estes detalhes por Lote de NF-e, deve-se utilizar o servi็o `LogTransmissaoLote`."
	WSMETHOD RetTmpMedioTSS			DESCRIPTION "<b>M้todo de consulta dos tempos gastos(m้dia) por cada entidade envolvida.</b><br><br>Este m้todo deve ser utilizado para quando houver a necessidade de se analisar o tempo m้dio de comunica็ใo gasto por cada entidade. Sใo elas: Cliente(ERP) -> TSS -> SEFAZ -> TSS -> Cliente(ERP)." 
	
ENDWSSERVICE
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGetEmpresasบAutor  ณMicrosiga           บ Data ณ  10/29/09  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณServico para retornar todas as entidades cadastradas no TSS.บฑฑ
ฑฑบ          ณ Para se utilizar este servico eh necessario passar a chave บฑฑ
ฑฑบ          ณ TOTVSGETEMPRESASAUTORIZATION01082009                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
WSMETHOD GetEmpresas WSRECEIVE USERTOKEN,AUTORIZACAO WSSEND Empresas WSSERVICE TSSMonitor

Local lRetorno := .T.
Local dData    := Date()
Private cVar := ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInicializa o ambiente                                                   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
InitSped()

If Self:UserToken == "TOTVS" .And. Select("SPED000")<>0

	If Self:AUTORIZACAO=="TOTVSGETEMPRESASAUTORIZATION01082009"	

		dbSelectArea("SPED001")
		dbSetOrder(1)
		DbGotop()
		While !Eof() 
			aadd(Self:Empresas,WsClassNew("TSSMEntidade"))
			
			Atail(Self:Empresas):CNPJ      := SPED001->CNPJ
			Atail(Self:Empresas):CPF       := SPED001->CPF
			Atail(Self:Empresas):IE        := SPED001->IE
			Atail(Self:Empresas):UF        := SPED001->UF
			Atail(Self:Empresas):INDSITESP := SPED001->INDSITESP
			Atail(Self:Empresas):ID_MATRIZ := SPED001->ID_MATRIZ
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณRecupera os dados cadatrais                                             ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			dbSelectArea("SPED001A")
			BeginSql Alias "SQLSPED001A"	
				SELECT MAX(DTULTALT) DTULTALT
				FROM SPED001A
				WHERE 
				ID_ENT = %Exp:SPED001->ID_ENT% AND 	%NOTDEL%
			EndSql				
			TcSetField("SQLSPED001A","DTULTALT","D",8,0)
			dData := DTULTALT				
			SQLSPED001A->(dbCloseArea())
			
			
			dbSelectArea("SPED001A")
			dbSetOrder(1)
			If MsSeek(SPED001->ID_ENT+DTOS(dData))
							
				Atail(Self:Empresas):COD_MUN := SPED001A->COD_MUN
				Atail(Self:Empresas):COD_PAIS:= SPED001A->COD_PAIS
				Atail(Self:Empresas):IM      := SPED001A->IM
				Atail(Self:Empresas):SUFRAMA := SPED001A->SUFRAMA
				Atail(Self:Empresas):NIT     := SPED001A->NIT
				Atail(Self:Empresas):NIRE    := SPED001A->NIRE
				Atail(Self:Empresas):DTRE    := SPED001A->DTRE
				Atail(Self:Empresas):NOME    := SPED001A->NOME
				Atail(Self:Empresas):FANTASIA:= SPED001A->FANTASIA
				Atail(Self:Empresas):CEP     := SPED001A->CEP
				Atail(Self:Empresas):ENDERECO:= SPED001A->ENDER
				Atail(Self:Empresas):NUM     := SPED001A->NUM
				Atail(Self:Empresas):COMPL   := SPED001A->COMPL
				Atail(Self:Empresas):BAIRRO  := SPED001A->BAIRRO
				Atail(Self:Empresas):MUN     := SPED001A->MUN
				Atail(Self:Empresas):CEP_CP  := SPED001A->CEP_CP
				Atail(Self:Empresas):CP      := SPED001A->CP
				Atail(Self:Empresas):DDD     := SPED001A->DDD
				Atail(Self:Empresas):FONE    := SPED001A->FONE
				Atail(Self:Empresas):FAX     := SPED001A->FAX
				Atail(Self:Empresas):EMAIL   := SPED001A->EMAIL
			EndIf

			dbSelectArea("SPED001")
			DbSkip()				
		EndDo
		If Empty(Self:Empresas)
			SetSoapFault("TOTVS SPED Services"+CRLF+;
								"Nenhuma empresa registrada neste servidor.")
			lRetorno := .F.
		EndIf
	EndIf
Else
	If Select("SPED000")==0
		SetSoapFault("TOTVS SPED Services","Bad configuration")
	Else	
		SetSoapFault("TOTVS SPED Services","Invalid Token")
	EndIf
	lRetorno := .F.
EndIf
Return(FinishSped(lRetorno))
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณLogTransmissaoLoteบAutor  ณMicrosiga           บ Data ณ  10/29/09  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณServico para retornar o lote de NF-e(s) transmitidas a SEFAZ       บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                                บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
WSMETHOD LogTransmissaoLote WSRECEIVE UserToken,Id_Ent,LoteInicial,LoteFinal,Decrescente,TpData,DtBase  WSSEND LOGLOTESTRANSM WSSERVICE TSSMonitor 
Local	lRetorno	:=	.T.
Local	cOrderBy	:=	"%LOTE.ID_ENT,LOTE.LOTE DESC%"
Local	cAlias		:=	GetNextAlias()
Local	cXmlProt	:=	""
Local	nBytes		:=	0
Local	dDtGXml		:=	CToD("")
Local	cHrGXml		:=	""
Local	dDtCliTSS	:=	CToD("")
Local	cHrCliTSS	:=	""
Local	dDtTSSSEF	:=	CToD("")
Local	cHrTSSSEF	:=	""
Local	dDtRECSEF	:=	CToD("")
Local	cHrRECSEF	:=	""
Local	dDtPROSEF	:=	CToD("")
Local	cHrPROSEF	:=	""
Local	dDtSEFTSS	:=	CToD("")
Local	cHrSEFTSS	:=	""
Local	dDtTSSCLI	:=	CToD("")
Local	cHrTSSCLI	:=	""
Local	aDTConv		:=	{}
Local	nPos		:=	0
Local	cVarA		:=	""
Local	cVarB		:=	""
Local	nSegCli		:=	0
Local	nSegTSS		:=	0
Local	nSegSEFAZ	:=	0
Local	cCmpData	:=	""
Local	cCmpHora	:=	""
Local	cWhere		:=	""

DEFAULT	Self:LoteInicial	:=	0
DEFAULT	Self:LoteFinal		:=	9999999999
DEFAULT	Self:Decrescente	:=	0
DEFAULT	Self:TpData			:=	3
DEFAULT	Self:DtBase			:=	CToD("01/01/1900")
                                 
If Self:Decrescente==1
	cOrderBy	:=	"%LOTE.ID_ENT,LOTE.LOTE%"
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInicializa o ambiente                                                   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
InitSped()
InitNfeSped()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณParametros                                                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Self:UserToken == "TOTVS" .And. Select("SPED000")<>0
	If lRetorno
		If !Empty(Self:ID_ENT)
			DbSelectArea("SPED001")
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
		If !(Self:TpData>=1 .And. Self:TpData<=3)
			SetSoapFault("TOTVS SPED Services","Tipo de ordem para o retorno invแlido. Admitido somente 1(Data de geracao do XML), 2(Data em que o TSS recebeu a NF-e do cliente) ou 3(Data em que o TSS transmitiu o lote).")
			lRetorno	:=	.F.
		EndIf	
	EndIf
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Valida as notas fiscais antes da grava็ao                    ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
	If lRetorno

		Self:LOGLOTESTRANSM	:=	{}
		
		
	    If Self:TpData==1
	    	cCmpData	:=	"DATE_GXML"
	    	cCmpHora	:=	"TIME_GXML"
	    	
			cWhere	:=	"%NFE."+cCmpData+" >= '"+DToS(Self:DtBase)+"'%"
			
		ElseIf Self:TpData==2
	    	cCmpData	:=	"DATE_NFE"
	    	cCmpHora	:=	"TIME_NFE"
	    	
			cWhere	:=	"%NFE."+cCmpData+" >= '"+DToS(Self:DtBase)+"'%"
			
		Else
	    	cCmpData	:=	"DATE_LOTE"
	    	cCmpHora	:=	"TIME_LOTE"
	    	
			cWhere	:=	"%LOTE."+cCmpData+" >= '"+DToS(Self:DtBase)+"'%"
		EndIf		
	
		BeginSql Alias cAlias
		
			COLUMN DATE_NFE   AS DATE
			COLUMN DATE_LOTE  AS DATE
			COLUMN DTREC_SEF  AS DATE
			COLUMN DTREC_SEFR AS DATE
			COLUMN DTVER_LOTP AS DATE
			COLUMN DATE_ENFE  AS DATE
			COLUMN DATE_GXML  AS DATE
			
			SELECT LOTE.ID_ENT, LOTE.LOTE, LOTE.AMBIENTE, LOTE.MODALIDADE, LOTE.CSTAT_SEF, LOTE.XMOT_SEF,
					NFE.DATE_GXML, NFE.TIME_GXML, NFE.DATE_NFE, NFE.TIME_NFE, LOTE.DATE_LOTE, LOTE.TIME_LOTE, LOTE.DTREC_SEF, LOTE.HRREC_SEF, LOTE.RECIBO_SEF,
					LOTEXNFE.DTREC_SEFR, LOTEXNFE.HRREC_SEFR, LOTEXNFE.DTVER_LOTP, LOTEXNFE.HRVER_LOTP, NFE.DATE_ENFE, NFE.TIME_ENFE, NFE.NFE_ID
				
			FROM SPED050 NFE 
				LEFT JOIN SPED054 LOTEXNFE 
						ON 	LOTEXNFE.ID_ENT = NFE.ID_ENT AND 
							LOTEXNFE.NFE_ID = NFE.NFE_ID AND
							LOTEXNFE.%NOTDEL%
				LEFT JOIN SPED052 LOTE
						ON 	LOTE.ID_ENT = LOTEXNFE.ID_ENT AND
							LOTE.LOTE   = LOTEXNFE.LOTE AND
							LOTE.%NOTDEL%
			WHERE 
			NFE.ID_ENT = %Exp:Self:ID_ENT% AND
			LOTE.LOTE >= %Exp:Self:LoteInicial% AND
			LOTE.LOTE <= %Exp:Self:LoteFinal% AND
			%Exp:cWhere% AND
			NFE.%NOTDEL%
			ORDER BY %Exp:cOrderBy%
			
		EndSql
		
		dbSelectArea("SPED054")
		dbSetOrder(3)
		
		dbSelectArea(cAlias)
		dbGotop()
		While !Eof()
			cXmlProt	:=	""
			If SPED054->(DbSeek((cAlias)->ID_ENT+(cAlias)->NFE_ID))
				cXmlProt	:=	AllTrim(SPED054->XML_PROT)
			EndIf

			nBytes	+=	Len(cXmlProt)
			If nBytes>450000
				Exit
			EndIf
			
			//tratamento para os campos novos, caso estejam em branco 
			
			//Data e hora em que o XML foi gerado
			If Empty((cAlias)->DATE_GXML)
				dDtGXml	:=	(cAlias)->DATE_NFE
				cHrGXml	:=	"00:00:00"
			Else
				dDtGXml	:=	(cAlias)->DATE_GXML
				cHrGXml	:=	AllTrim((cAlias)->TIME_GXML)
			EndIf
			
			//tratamento para retirar a diferenca de horas/minutos/segundos entre o servidor TSS e o servidor da SEFAZ
			aDTConv		:=	AcrDelay((cAlias)->DATE_NFE,AllTrim((cAlias)->TIME_NFE))
			dDtCliTSS	:=	aDTConv[1]
			cHrCliTSS	:=	aDTConv[2]
			
			//tratamento para retirar a diferenca de horas/minutos/segundos entre o servidor TSS e o servidor da SEFAZ
			aDTConv		:=	AcrDelay((cAlias)->DATE_LOTE,AllTrim((cAlias)->TIME_LOTE))
			dDtTSSSEF	:=	aDTConv[1]
			cHrTSSSEF	:=	aDTConv[2]
			
			//Data e hora em que o XML foi recebido pela SEFAZ
			If Empty((cAlias)->DTREC_SEF)
				dDtRECSEF	:=	dDtTSSSEF
				cHrRECSEF	:=	"23:59:59"
			Else
				dDtRECSEF	:=	(cAlias)->DTREC_SEF
				cHrRECSEF	:=	AllTrim((cAlias)->HRREC_SEF)
			EndIf
			
			//Data e hora em que o XML foi processado pela SEFAZ
			If Empty((cAlias)->DTREC_SEFR)
				dDtPROSEF	:=	dDtRECSEF
				cHrPROSEF	:=	"23:59:59"
			Else
				dDtPROSEF	:=	(cAlias)->DTREC_SEFR
				cHrPROSEF	:=	AllTrim((cAlias)->HRREC_SEFR)
			EndIf

			//Data e hora em que o TSS recebe o retornado da SEFAZ
			If Empty((cAlias)->DTVER_LOTP)
				dDtSEFTSS	:=	dDtPROSEF
				cHrSEFTSS	:=	"23:59:59"
			Else
				dDtSEFTSS	:=	(cAlias)->DTVER_LOTP
				cHrSEFTSS	:=	AllTrim((cAlias)->HRVER_LOTP)
			EndIf
			
			//Data e hora em que o cliente solicita o retorno ao TSS
			If Empty((cAlias)->DATE_ENFE)
				dDtTSSCLI	:=	dDtSEFTSS
				cHrTSSCLI	:=	"23:59:59"
			Else
				dDtTSSCLI	:=	(cAlias)->DATE_ENFE
				cHrTSSCLI	:=	AllTrim((cAlias)->TIME_ENFE)
			EndIf
			//Fim tratamento

			//Tempo em segundos que o cliente gastou apos o XML gerado e o envio ao TSS
			cVarA		:=	Date2StrBra(dDtGXml)+" - "+cHrGXml
			cVarB		:=	Date2StrBra(dDtCliTSS)+" - "+cHrCliTSS
			nSegCli		:=	ConvSeg(CompDtHr(cVarA,cVarB),0)
			
			//Tempo que o TSS gastou apos receber o XML do cliente e enviar a SEFAZ
			cVarA		:=	cVarB
			cVarB		:=	Date2StrBra(dDtTSSSEF)+" - "+cHrTSSSEF
			nSegTSS		:=	ConvSeg(CompDtHr(cVarA,cVarB),0)
			
			//Tempo que a SEFAZ gastou no processamento e autorizacao da NF-e
			cVarA		:=	cVarB
			cVarB		:=	Date2StrBra(dDtPROSEF)+" - "+cHrPROSEF
			nSegSEFAZ	:=	ConvSeg(CompDtHr(cVarA,cVarB),0)
			
			//Tempo que o TSS levou para retornar o XML apos disponibilizacao da SEFAZ
			cVarA		:=	cVarB
			cVarB	:=	Date2StrBra(dDtSEFTSS)+" - "+cHrSEFTSS
			nSegTSS		+=	ConvSeg(CompDtHr(cVarA,cVarB),0)
			
			//Tempo que o cliente levou para solicitar a posicao da NF-e apos disponibilidade do TSS
			cVarA		:=	cVarB
			cVarB		:=	Date2StrBra(dDtTSSCLI)+" - "+cHrTSSCLI
			nSegCli		+=	ConvSeg(CompDtHr(cVarA,cVarB),0)
			
			If (nPos := aScan(Self:LOGLOTESTRANSM,{|aX| aX:LOTE==(cAlias)->LOTE}))>0

				//Data/hora em que o cliente gerou o primeiro XML
				If dDtGXml<Self:LOGLOTESTRANSM[nPos]:DATAGXMLCLI .Or.;
					 cHrGXml<Self:LOGLOTESTRANSM[nPos]:HORAGXMLCLI
					Self:LOGLOTESTRANSM[nPos]:DATAGXMLCLI	:=	dDtGXml
					Self:LOGLOTESTRANSM[nPos]:HORAGXMLCLI	:=	cHrGXml
				EndIf
				
				//Data/hora que o cliente enviou o lote ao TSS
				If dDtCliTSS>Self:LOGLOTESTRANSM[nPos]:DATACLITSS .Or.;
					cHrCliTSS>Self:LOGLOTESTRANSM[nPos]:HORACLITSS
					Self:LOGLOTESTRANSM[nPos]:DATACLITSS	:=	dDtCliTSS
					Self:LOGLOTESTRANSM[nPos]:HORACLITSS	:=	cHrCliTSS
				EndIf
				
				//Data/hora que a SEFAZ disponibilizou a ultima NF-e do lote para o TSS
				If dDtPROSEF>Self:LOGLOTESTRANSM[nPos]:DATAPROCSEF .Or.;
					cHrPROSEF>Self:LOGLOTESTRANSM[nPos]:HORAPROCSEF
					Self:LOGLOTESTRANSM[nPos]:DATAPROCSEF	:=	dDtPROSEF
					Self:LOGLOTESTRANSM[nPos]:HORAPROCSEF	:=	cHrPROSEF
				EndIf
		         
				//Data/hora da ultima NF-e do lote processado pela SEFAZ que o TSS disponibilizou
				If dDtSEFTSS>Self:LOGLOTESTRANSM[nPos]:DATASEFTSS .Or.;
					cHrSEFTSS>Self:LOGLOTESTRANSM[nPos]:HORASEFTSS
					Self:LOGLOTESTRANSM[nPos]:DATASEFTSS	:=	dDtSEFTSS
					Self:LOGLOTESTRANSM[nPos]:HORASEFTSS	:=	cHrSEFTSS
				EndIf
				
				//data/hora da ultima NF-e do lote que o cliente imprimiu o DANFE
				If dDtTSSCLI>Self:LOGLOTESTRANSM[nPos]:DATATSSCLI .Or.;
					cHrTSSCLI>Self:LOGLOTESTRANSM[nPos]:HORATSSCLI
					Self:LOGLOTESTRANSM[nPos]:DATATSSCLI	:=	dDtTSSCLI
					Self:LOGLOTESTRANSM[nPos]:HORATSSCLI	:=	cHrTSSCLI
				EndIf

				Self:LOGLOTESTRANSM[nPos]:NFESLOTE			+=	","+AllTrim((cAlias)->NFE_ID)					
				Self:LOGLOTESTRANSM[nPos]:BYTELOTE			+= 	Len(cXmlProt)
				Self:LOGLOTESTRANSM[nPos]:QTDNFESLOTE++
				Self:LOGLOTESTRANSM[nPos]:TMPMEDNFECLIENTE	+=	nSegCli
				Self:LOGLOTESTRANSM[nPos]:TMPMEDNFETSS		+=	nSegTSS
				Self:LOGLOTESTRANSM[nPos]:TMPMEDNFESEFAZ	+=	nSegSEFAZ				
			Else
			
				aAdd(Self:LOGLOTESTRANSM,WsClassNew("LOGLOTESTRANSMITIDOS"))
				
				Atail(Self:LOGLOTESTRANSM):LOTE    				:= 	(cAlias)->LOTE
				Atail(Self:LOGLOTESTRANSM):AMBIENTE    			:= 	(cAlias)->AMBIENTE
				Atail(Self:LOGLOTESTRANSM):MODELIDADE    		:= 	(cAlias)->MODALIDADE
				Atail(Self:LOGLOTESTRANSM):STATUSLOTE    		:= 	AllTrim((cAlias)->CSTAT_SEF)
				Atail(Self:LOGLOTESTRANSM):DETALHESTATUSLOTE	:= 	AllTrim((cAlias)->XMOT_SEF)
				Atail(Self:LOGLOTESTRANSM):BYTELOTE				:= 	Len(cXmlProt)
				Atail(Self:LOGLOTESTRANSM):DATAGXMLCLI			:=	dDtGXml
				Atail(Self:LOGLOTESTRANSM):HORAGXMLCLI			:=	cHrGXml
				Atail(Self:LOGLOTESTRANSM):DATACLITSS    		:= 	dDtCliTSS
				Atail(Self:LOGLOTESTRANSM):HORACLITSS    		:= 	cHrCliTSS
				Atail(Self:LOGLOTESTRANSM):DATATSSSEF    		:= 	dDtTSSSEF
				Atail(Self:LOGLOTESTRANSM):HORATSSSEF    		:= 	cHrTSSSEF
				Atail(Self:LOGLOTESTRANSM):DATARECSEF    		:= 	dDtRECSEF
				Atail(Self:LOGLOTESTRANSM):HORARECSEF    		:= 	cHrRECSEF
				Atail(Self:LOGLOTESTRANSM):DATAPROCSEF    		:= 	dDtPROSEF
				Atail(Self:LOGLOTESTRANSM):HORAPROCSEF    		:= 	cHrPROSEF
				Atail(Self:LOGLOTESTRANSM):DATASEFTSS    		:= 	dDtSEFTSS
				Atail(Self:LOGLOTESTRANSM):HORASEFTSS    		:= 	cHrSEFTSS
				Atail(Self:LOGLOTESTRANSM):DATATSSCLI    		:= 	dDtTSSCLI
				Atail(Self:LOGLOTESTRANSM):HORATSSCLI    		:= 	cHrTSSCLI
				Atail(Self:LOGLOTESTRANSM):NFESLOTE				:=	AllTrim((cAlias)->NFE_ID)
				Atail(Self:LOGLOTESTRANSM):QTDNFESLOTE			:=	1
				Atail(Self:LOGLOTESTRANSM):TMPMEDNFECLIENTE		:=	nSegCli
				Atail(Self:LOGLOTESTRANSM):TMPMEDNFETSS			:=	nSegTSS
				Atail(Self:LOGLOTESTRANSM):TMPMEDNFESEFAZ		:=	nSegSEFAZ
			EndIf
			
	    	(cAlias)->(dbSkip())
	    End
	EndIf
Else
	If Select("SPED000")==0
		SetSoapFault("TOTVS SPED Services","Bad configuration")
	Else	
		SetSoapFault("TOTVS SPED Services","Invalid Token")
	EndIf
	lRetorno := .F.
EndIf
FinishNfeSped()
Return(FinishSped(lRetorno))
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออปฑฑ
ฑฑบPrograma  ณLogTransmissaoLoteNfeบAutor  ณMicrosiga           บ Data ณ 10/29/09บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออนฑฑ
ฑฑบDesc.     ณServico para retornar todas as NF-e(s) transmitidas a SEFAZ de um  บฑฑ
ฑฑบDesc.     ณ determinado lote.                                                 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                                บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
WSMETHOD LogTransmissaoLoteNfe WSRECEIVE UserToken,Id_Ent,LoteTransm  WSSEND LOGNFELOTESTRANSM WSSERVICE TSSMonitor
Local	lRetorno	:=	.T.	
Local	cAlias		:=	GetNextAlias()
Local	cXmlProt	:=	""
Local	nBytes		:=	0
Local	dDtGXml		:=	CToD("")
Local	cHrGXml		:=	""
Local	aDTConv		:=	{}
Local	dDtCliTSS	:=	CToD("")
Local	cHrCliTSS	:=	""
Local	dDtTSSSEF	:=	CToD("")
Local	cHrTSSSEF	:=	""
Local	dDtRECSEF	:=	CToD("")
Local	cHrRECSEF	:=	""
Local	dDtPROSEF	:=	CToD("")
Local	cHrPROSEF	:=	""
Local	dDtSEFTSS	:=	CToD("")
Local	cHrSEFTSS	:=	""
Local	dDtTSSCLI	:=	CToD("")
Local	cHrTSSCLI	:=	""


DEFAULT	Self:LoteTransm	:=	0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInicializa o ambiente                                                   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
InitSped()
InitNfeSped()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณParametros                                                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Self:UserToken == "TOTVS" .And. Select("SPED000")<>0
	If lRetorno
		If !Empty(Self:ID_ENT)
			DbSelectArea("SPED001")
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
		If Self:LoteTransm==0
			SetSoapFault("TOTVS SPED Services","002 - Sem numero de lote informado, serแ necessแrio informแ-lo.")
			lRetorno	:=	.F.
		EndIf
	EndIf
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Valida as notas fiscais antes da grava็ao                    ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู     
	If lRetorno
	
		Self:LOGNFELOTESTRANSM	:=	{} 
	
		BeginSql Alias cAlias
		
			COLUMN DATE_NFE   AS DATE
			COLUMN DATE_LOTE  AS DATE
			COLUMN DTREC_SEF  AS DATE
			COLUMN DTREC_SEFR AS DATE
			COLUMN DTVER_LOTP AS DATE
			COLUMN DATE_ENFE  AS DATE
			COLUMN DATE_GXML  AS DATE
			
			SELECT LOTEXNFE.ID_ENT, LOTEXNFE.LOTE, LOTEXNFE.NFE_ID, LOTEXNFE.NFE_CHV, LOTEXNFE.NFE_PROT, LOTEXNFE.CSTAT_SEFR, LOTEXNFE.XMOT_SEFR,
					NFE.DATE_GXML, NFE.TIME_GXML, NFE.RESP_GXML, NFE.DATE_NFE, NFE.TIME_NFE, LOTE.DATE_LOTE, LOTE.TIME_LOTE, LOTE.DTREC_SEF, LOTE.HRREC_SEF, LOTE.RECIBO_SEF,
					LOTEXNFE.DTREC_SEFR, LOTEXNFE.HRREC_SEFR, LOTEXNFE.DTVER_LOTP, LOTEXNFE.HRVER_LOTP, NFE.DATE_ENFE, NFE.TIME_ENFE
				
			FROM SPED050 NFE 
				LEFT JOIN SPED054 LOTEXNFE 
						ON 	LOTEXNFE.ID_ENT = NFE.ID_ENT AND 
							LOTEXNFE.NFE_ID = NFE.NFE_ID AND
							LOTEXNFE.%NOTDEL%
				LEFT JOIN SPED052 LOTE
						ON 	LOTE.ID_ENT = LOTEXNFE.ID_ENT AND
							LOTE.LOTE   = LOTEXNFE.LOTE AND
							LOTE.%NOTDEL%
			WHERE 
			NFE.ID_ENT = %Exp:Self:ID_ENT% AND
			LOTE.LOTE = %Exp:Self:LoteTransm% AND
			NFE.%NOTDEL%
			ORDER BY 1,2,3
			
		EndSql
		
		dbSelectArea("SPED054")
		dbSetOrder(3)

		dbSelectArea(cAlias)
		dbGotop()
		While !Eof()
			cXmlProt	:=	""
			If SPED054->(DbSeek((cAlias)->ID_ENT+(cAlias)->NFE_ID))
				cXmlProt	:=	AllTrim(SPED054->XML_PROT)
			EndIf
			
			nBytes	+=	Len(cXmlProt)
			If nBytes>450000
				Exit
			EndIf
			
			//tratamento para os campos novos, caso estejam em branco 
			
			//Data e hora em que o XML foi gerado
			If Empty((cAlias)->DATE_GXML)
				dDtGXml	:=	(cAlias)->DATE_NFE
				cHrGXml	:=	"00:00:00"
			Else
				dDtGXml	:=	(cAlias)->DATE_GXML
				cHrGXml	:=	AllTrim((cAlias)->TIME_GXML)
			EndIf
			
			//tratamento para retirar a diferenca de horas/minutos/segundos entre o servidor TSS e o servidor da SEFAZ
			aDTConv		:=	AcrDelay((cAlias)->DATE_NFE,AllTrim((cAlias)->TIME_NFE))
			dDtCliTSS	:=	aDTConv[1]
			cHrCliTSS	:=	aDTConv[2]
			
			//tratamento para retirar a diferenca de horas/minutos/segundos entre o servidor TSS e o servidor da SEFAZ
			aDTConv		:=	AcrDelay((cAlias)->DATE_LOTE,AllTrim((cAlias)->TIME_LOTE))
			dDtTSSSEF	:=	aDTConv[1]
			cHrTSSSEF	:=	aDTConv[2]
			
			//Data e hora em que o XML foi recebido pela SEFAZ
			If Empty((cAlias)->DTREC_SEF)
				dDtRECSEF	:=	dDtTSSSEF
				cHrRECSEF	:=	"23:59:59"
			Else
				dDtRECSEF	:=	(cAlias)->DTREC_SEF
				cHrRECSEF	:=	AllTrim((cAlias)->HRREC_SEF)
			EndIf
			
			//Data e hora em que o XML foi processado pela SEFAZ
			If Empty((cAlias)->DTREC_SEFR)
				dDtPROSEF	:=	dDtRECSEF
				cHrPROSEF	:=	"23:59:59"
			Else
				dDtPROSEF	:=	(cAlias)->DTREC_SEFR
				cHrPROSEF	:=	AllTrim((cAlias)->HRREC_SEFR)
			EndIf

			//Data e hora em que o TSS recebe o retornado da SEFAZ
			If Empty((cAlias)->DTVER_LOTP)
				dDtSEFTSS	:=	dDtPROSEF
				cHrSEFTSS	:=	"23:59:59"
			Else
				dDtSEFTSS	:=	(cAlias)->DTVER_LOTP
				cHrSEFTSS	:=	AllTrim((cAlias)->HRVER_LOTP)
			EndIf
			
			//Data e hora em que o cliente solicita o retorno ao TSS
			If Empty((cAlias)->DATE_ENFE)
				dDtTSSCLI	:=	dDtSEFTSS
				cHrTSSCLI	:=	"23:59:59"
			Else
				dDtTSSCLI	:=	(cAlias)->DATE_ENFE
				cHrTSSCLI	:=	AllTrim((cAlias)->TIME_ENFE)
			EndIf
			//Fim tratamento
			
			aAdd(Self:LOGNFELOTESTRANSM,WsClassNew("LOGNFELOTESTRANSMITIDOS"))
			
			Atail(Self:LOGNFELOTESTRANSM):NFEID    				:= (cAlias)->NFE_ID
			Atail(Self:LOGNFELOTESTRANSM):NFECHV    			:= (cAlias)->NFE_CHV
			Atail(Self:LOGNFELOTESTRANSM):PROTOCOLO	    		:= (cAlias)->NFE_PROT
			Atail(Self:LOGNFELOTESTRANSM):STATUSNFE		    	:= (cAlias)->CSTAT_SEFR
			Atail(Self:LOGNFELOTESTRANSM):DETALHESTATUSNFE	    := (cAlias)->XMOT_SEFR
			Atail(Self:LOGNFELOTESTRANSM):BYTENFE				:= 	Len(cXmlProt)
			Atail(Self:LOGNFELOTESTRANSM):DATAGXMLCLI			:=	dDtGXml
			Atail(Self:LOGNFELOTESTRANSM):HORAGXMLCLI			:=	cHrGXml
			Atail(Self:LOGNFELOTESTRANSM):RESPGXMLCLI			:=	AllTrim((cAlias)->RESP_GXML)
			Atail(Self:LOGNFELOTESTRANSM):DATACLITSS    		:= 	dDtCliTSS
			Atail(Self:LOGNFELOTESTRANSM):HORACLITSS    		:= 	cHrCliTSS
			Atail(Self:LOGNFELOTESTRANSM):DATATSSSEF    		:= 	dDtTSSSEF
			Atail(Self:LOGNFELOTESTRANSM):HORATSSSEF    		:= 	cHrTSSSEF
			Atail(Self:LOGNFELOTESTRANSM):DATARECSEF    		:= 	dDtRECSEF
			Atail(Self:LOGNFELOTESTRANSM):HORARECSEF    		:= 	cHrRECSEF
			Atail(Self:LOGNFELOTESTRANSM):DATAPROCSEF    		:= 	dDtPROSEF
			Atail(Self:LOGNFELOTESTRANSM):HORAPROCSEF    		:= 	cHrPROSEF
			Atail(Self:LOGNFELOTESTRANSM):DATASEFTSS    		:= 	dDtSEFTSS
			Atail(Self:LOGNFELOTESTRANSM):HORASEFTSS    		:= 	cHrSEFTSS
			Atail(Self:LOGNFELOTESTRANSM):DATATSSCLI    		:= 	dDtTSSCLI
			Atail(Self:LOGNFELOTESTRANSM):HORATSSCLI    		:= 	cHrTSSCLI
                
	    	(cAlias)->(dbSkip())
	    End
	EndIf
Else
	If Select("SPED000")==0
		SetSoapFault("TOTVS SPED Services","Bad configuration")
	Else	
		SetSoapFault("TOTVS SPED Services","Invalid Token")
	EndIf
	lRetorno := .F.
EndIf
FinishNfeSped()
Return(FinishSped(lRetorno)) 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออปฑฑ
ฑฑบPrograma  ณRetTmpMedioTSS       บAutor  ณMicrosiga           บ Data ณ 10/29/09บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออนฑฑ
ฑฑบDesc.     ณServico para retornar o tempo medio de comunicacao do TSS          บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                                บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
WSMETHOD RetTmpMedioTSS  WSRECEIVE UserToken,Id_Ent,DtMonitoramento,TpData,DtBase  WSSEND TmpMedioTSS WSSERVICE TSSMonitor
Local	lRetorno				:=	.T.
Local	dData1					:=	Date()
Local	dData2					:=	Date()
Local  	cCmpData   				:=	""
Local  	cCmpHora   				:=	""
Local	cCmpsQuery				:=	""
Local	cWhere					:=	""
Local	cAlias					:=	GetNextAlias()
Local	dDataProc				:=	CToD("")
Local	nNFes					:=	0
Local	dDtGXml					:=	CToD("")
Local	cHrGXml					:=	""
Local	aDTConv					:=	{}
Local	dDtCliTSS				:=	CToD("")
Local	cHrCliTSS				:=	""
Local	dDtTSSSEF				:=	CToD("")
Local	cHrTSSSEF				:=	""
Local	dDtRECSEF				:=	CToD("")
Local	cHrRECSEF				:=	""
Local	dDtPROSEF 				:=	CToD("")
Local	cHrPROSEF 				:=	""
Local	dDtSEFTSS 				:=	CToD("")
Local	cHrSEFTSS 				:=	""
Local	dDtTSSCLI 				:=	CToD("")
Local	cHrTSSCLI 				:=	""
Local	nSCliTSS  				:=	0
Local	nSTSSEsp  				:=	0
Local	nSTSSSEFAZ				:=	0
Local	nSEFAZEsp				:=	0
Local	nSSEFAZTSS				:=	0
Local	nSTSSCli				:=	0
Local	cVarA					:=	""
Local	cVarB					:=	""

DEFAULT	Self:DtMonitoramento	:=	Date()
DEFAULT	Self:TpData				:=	3
DEFAULT	Self:DtBase				:=	CToD("01/01/1900")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInicializa o ambiente                                                   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
InitSped()
InitNfeSped()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณParametros                                                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Self:UserToken == "TOTVS" .And. Select("SPED000")<>0
	If lRetorno
		If !Empty(Self:ID_ENT)
			DbSelectArea("SPED001")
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
		If !(Self:TpData>=1 .And. Self:TpData<=3)
			SetSoapFault("TOTVS SPED Services","Tipo de ordem para o retorno invแlido. Admitido somente 1(Data de geracao do XML), 2(Data em que o TSS recebeu a NF-e do cliente) ou 3(Data em que o TSS transmitiu o lote).")
			lRetorno	:=	.F.
		EndIf	
	EndIf
	
	If lRetorno
		Self:TmpMedioTSS	:=	{}
		dData1				:=	Self:DtMonitoramento-1
		dData2				:=	Self:DtMonitoramento-2
	
	    If Self:TpData==1
	    	cCmpData	:=	"DATE_GXML"
	    	cCmpHora	:=	"TIME_GXML"
	    	
			cCmpsQuery	:=	"%LOTEXNFE.ID_ENT, LOTEXNFE.LOTE, NFE.DATE_GXML, NFE.TIME_GXML, NFE.RESP_GXML,"
			cCmpsQuery	+=	"LOTEXNFE.NFE_ID, LOTEXNFE.NFE_CHV,LOTEXNFE.NFE_PROT, LOTEXNFE.CSTAT_SEFR, LOTEXNFE.XMOT_SEFR,LOTEXNFE.DTREC_SEFR, LOTEXNFE.HRREC_SEFR, LOTEXNFE.DTVER_LOTP,LOTEXNFE.HRVER_LOTP,"
			cCmpsQuery	+=	"LOTE.DATE_LOTE, LOTE.TIME_LOTE,LOTE.DTREC_SEF, LOTE.HRREC_SEF, LOTE.RECIBO_SEF,"
			cCmpsQuery	+=	"NFE.DATE_ENFE, NFE.TIME_ENFE,NFE.DATE_NFE, NFE.TIME_NFE%"
			
			cWhere	:=	"%(NFE."+cCmpData+" = '"+DToS(Self:DtMonitoramento)+"' OR NFE."+cCmpData+" = '"+DToS(dData1)+"' OR NFE."+cCmpData+" <= '"+DToS(dData2)+"') AND NFE."+cCmpData+" >= '"+DToS(Self:DtBase)+"'%"
			
		ElseIf Self:TpData==2
	    	cCmpData	:=	"DATE_NFE"
	    	cCmpHora	:=	"TIME_NFE"
	    	
			cCmpsQuery	:=	"%LOTEXNFE.ID_ENT, LOTEXNFE.LOTE, NFE.DATE_NFE, NFE.TIME_NFE,"
			cCmpsQuery	+=	"LOTEXNFE.NFE_ID, LOTEXNFE.NFE_CHV,LOTEXNFE.NFE_PROT, LOTEXNFE.CSTAT_SEFR, LOTEXNFE.XMOT_SEFR,LOTEXNFE.DTREC_SEFR, LOTEXNFE.HRREC_SEFR, LOTEXNFE.DTVER_LOTP,LOTEXNFE.HRVER_LOTP,"
			cCmpsQuery	+=	"LOTE.DATE_LOTE,LOTE.TIME_LOTE,LOTE.DTREC_SEF, LOTE.HRREC_SEF, LOTE.RECIBO_SEF,"
			cCmpsQuery	+=	"NFE.DATE_GXML,NFE.TIME_GXML,NFE.RESP_GXML,NFE.DATE_ENFE,NFE.TIME_ENFE%"
			
			cWhere	:=	"%(NFE."+cCmpData+" = '"+DToS(Self:DtMonitoramento)+"' OR NFE."+cCmpData+" = '"+DToS(dData1)+"' OR NFE."+cCmpData+" <= '"+DToS(dData2)+"') AND NFE."+cCmpData+" >= '"+DToS(Self:DtBase)+"'%"
			
		Else
	    	cCmpData	:=	"DATE_LOTE"
	    	cCmpHora	:=	"TIME_LOTE"
	    	
			cCmpsQuery	:=	"%LOTEXNFE.ID_ENT, LOTEXNFE.LOTE,LOTE.DATE_LOTE,LOTE.TIME_LOTE,"
			cCmpsQuery	+=	"LOTEXNFE.NFE_ID, LOTEXNFE.NFE_CHV,LOTEXNFE.NFE_PROT, LOTEXNFE.CSTAT_SEFR, LOTEXNFE.XMOT_SEFR,LOTEXNFE.DTREC_SEFR, LOTEXNFE.HRREC_SEFR, LOTEXNFE.DTVER_LOTP,LOTEXNFE.HRVER_LOTP,"
			cCmpsQuery	+=	"LOTE.DTREC_SEF, LOTE.HRREC_SEF, LOTE.RECIBO_SEF,"
			cCmpsQuery	+=	"NFE.DATE_NFE, NFE.TIME_NFE,NFE.DATE_GXML,NFE.TIME_GXML,NFE.RESP_GXML,NFE.DATE_ENFE,NFE.TIME_ENFE%"
			
			cWhere	:=	"%(LOTE."+cCmpData+" = '"+DToS(Self:DtMonitoramento)+"' OR LOTE."+cCmpData+" = '"+DToS(dData1)+"' OR LOTE."+cCmpData+" <= '"+DToS(dData2)+"') AND LOTE."+cCmpData+" >= '"+DToS(Self:DtBase)+"'%"
		EndIf

		BeginSql Alias cAlias
				
			COLUMN DATE_NFE   AS DATE
			COLUMN DATE_LOTE  AS DATE
			COLUMN DTREC_SEF  AS DATE
			COLUMN DTREC_SEFR AS DATE
			COLUMN DTVER_LOTP AS DATE
			COLUMN DATE_ENFE  AS DATE
			COLUMN DATE_GXML  AS DATE
			
			SELECT %Exp:cCmpsQuery%
				
			FROM SPED050 NFE 
				LEFT JOIN SPED054 LOTEXNFE 
						ON 	LOTEXNFE.ID_ENT = NFE.ID_ENT AND 
							LOTEXNFE.NFE_ID = NFE.NFE_ID AND
							LOTEXNFE.%NOTDEL%
				LEFT JOIN SPED052 LOTE
						ON 	LOTE.ID_ENT = LOTEXNFE.ID_ENT AND
							LOTE.LOTE   = LOTEXNFE.LOTE AND
							LOTE.%NOTDEL%
			WHERE 
			NFE.ID_ENT = %Exp:Self:ID_ENT% AND
			%Exp:cWhere% AND
			NFE.%NOTDEL%
			ORDER BY 3,4
			
		EndSql
		
		dDataProc	:=	(cAlias)->(&(cCmpData))
		While !(cAlias)->(Eof())
			If dDataProc<>(cAlias)->(&(cCmpData))
				If Len(Self:TmpMedioTSS)==0 
					aAdd(Self:TmpMedioTSS,WsClassNew("CalcTmpMedioTSS"))
				
					aTail(Self:TmpMedioTSS):TMPMED2DIA		:=	{}
					aTail(Self:TmpMedioTSS):TMPMED1DIA		:=	{}
					aTail(Self:TmpMedioTSS):TMPMEDHOJE		:=	{}
					
					aAdd(aTail(Self:TmpMedioTSS):TMPMED2DIA,WsClassNew("ESTGENTMPMEDIO"))
					aTail(aTail(Self:TmpMedioTSS):TMPMED2DIA):DTTMP			:=	CToD("")
					aTail(aTail(Self:TmpMedioTSS):TMPMED2DIA):QTDNFS			:=	0
					aTail(aTail(Self:TmpMedioTSS):TMPMED2DIA):TMPCLITSS		:=	0
					aTail(aTail(Self:TmpMedioTSS):TMPMED2DIA):TMPESPERATSS1	:=	0
					aTail(aTail(Self:TmpMedioTSS):TMPMED2DIA):TMPTSSSEFAZ		:=	0
					aTail(aTail(Self:TmpMedioTSS):TMPMED2DIA):TMPESPERASEFAZ	:=	0
					aTail(aTail(Self:TmpMedioTSS):TMPMED2DIA):TMPSEFAZTSS		:=	0
					aTail(aTail(Self:TmpMedioTSS):TMPMED2DIA):TMPESPERATSS2	:=	0
					
					aAdd(aTail(Self:TmpMedioTSS):TMPMED1DIA,WsClassNew("ESTGENTMPMEDIO"))
					aTail(aTail(Self:TmpMedioTSS):TMPMED1DIA):DTTMP			:=	CToD("")
					aTail(aTail(Self:TmpMedioTSS):TMPMED1DIA):QTDNFS			:=	0
					aTail(aTail(Self:TmpMedioTSS):TMPMED1DIA):TMPCLITSS		:=	0
					aTail(aTail(Self:TmpMedioTSS):TMPMED1DIA):TMPESPERATSS1	:=	0
					aTail(aTail(Self:TmpMedioTSS):TMPMED1DIA):TMPTSSSEFAZ		:=	0
					aTail(aTail(Self:TmpMedioTSS):TMPMED1DIA):TMPESPERASEFAZ	:=	0
					aTail(aTail(Self:TmpMedioTSS):TMPMED1DIA):TMPSEFAZTSS		:=	0
					aTail(aTail(Self:TmpMedioTSS):TMPMED1DIA):TMPESPERATSS2	:=	0
					
					aAdd(aTail(Self:TmpMedioTSS):TMPMEDHOJE, WsClassNew("ESTGENTMPMEDIO"))
					aTail(aTail(Self:TmpMedioTSS):TMPMEDHOJE):DTTMP			:=	CToD("")
					aTail(aTail(Self:TmpMedioTSS):TMPMEDHOJE):QTDNFS			:=	0
					aTail(aTail(Self:TmpMedioTSS):TMPMEDHOJE):TMPCLITSS		:=	0
					aTail(aTail(Self:TmpMedioTSS):TMPMEDHOJE):TMPESPERATSS1	:=	0
					aTail(aTail(Self:TmpMedioTSS):TMPMEDHOJE):TMPTSSSEFAZ		:=	0
					aTail(aTail(Self:TmpMedioTSS):TMPMEDHOJE):TMPESPERASEFAZ	:=	0
					aTail(aTail(Self:TmpMedioTSS):TMPMEDHOJE):TMPSEFAZTSS		:=	0
					aTail(aTail(Self:TmpMedioTSS):TMPMEDHOJE):TMPESPERATSS2	:=	0
				EndIf
				
			    If dDataProc<=dData2
				    aTail(aTail(Self:TmpMedioTSS):TMPMED2DIA):DTTMP			:=	dData2
				    aTail(aTail(Self:TmpMedioTSS):TMPMED2DIA):QTDNFS			:=	nNFes
					aTail(aTail(Self:TmpMedioTSS):TMPMED2DIA):TMPCLITSS		:=	nSCliTSS
					aTail(aTail(Self:TmpMedioTSS):TMPMED2DIA):TMPESPERATSS1	:=	nSTSSEsp
					aTail(aTail(Self:TmpMedioTSS):TMPMED2DIA):TMPTSSSEFAZ		:=	nSTSSSEFAZ
					aTail(aTail(Self:TmpMedioTSS):TMPMED2DIA):TMPESPERASEFAZ	:=	nSEFAZEsp
					aTail(aTail(Self:TmpMedioTSS):TMPMED2DIA):TMPSEFAZTSS		:=	nSSEFAZTSS
					aTail(aTail(Self:TmpMedioTSS):TMPMED2DIA):TMPESPERATSS2	:=	nSTSSCli
	
				ElseIf dDataProc=dData1
					aTail(aTail(Self:TmpMedioTSS):TMPMED1DIA):DTTMP			:=	dData1
					aTail(aTail(Self:TmpMedioTSS):TMPMED1DIA):QTDNFS			:=	nNFes
					aTail(aTail(Self:TmpMedioTSS):TMPMED1DIA):TMPCLITSS		:=	nSCliTSS
					aTail(aTail(Self:TmpMedioTSS):TMPMED1DIA):TMPESPERATSS1	:=	nSTSSEsp
					aTail(aTail(Self:TmpMedioTSS):TMPMED1DIA):TMPTSSSEFAZ		:=	nSTSSSEFAZ
					aTail(aTail(Self:TmpMedioTSS):TMPMED1DIA):TMPESPERASEFAZ	:=	nSEFAZEsp
					aTail(aTail(Self:TmpMedioTSS):TMPMED1DIA):TMPSEFAZTSS		:=	nSSEFAZTSS
					aTail(aTail(Self:TmpMedioTSS):TMPMED1DIA):TMPESPERATSS2	:=	nSTSSCli
					
				ElseIf dDataProc=Self:DtMonitoramento
					aTail(aTail(Self:TmpMedioTSS):TMPMEDHOJE):DTTMP			:=	Self:DtMonitoramento
					aTail(aTail(Self:TmpMedioTSS):TMPMEDHOJE):QTDNFS			:=	nNFes
					aTail(aTail(Self:TmpMedioTSS):TMPMEDHOJE):TMPCLITSS		:=	nSCliTSS
					aTail(aTail(Self:TmpMedioTSS):TMPMEDHOJE):TMPESPERATSS1	:=	nSTSSEsp
					aTail(aTail(Self:TmpMedioTSS):TMPMEDHOJE):TMPTSSSEFAZ		:=	nSTSSSEFAZ
					aTail(aTail(Self:TmpMedioTSS):TMPMEDHOJE):TMPESPERASEFAZ	:=	nSEFAZEsp
					aTail(aTail(Self:TmpMedioTSS):TMPMEDHOJE):TMPSEFAZTSS		:=	nSSEFAZTSS
					aTail(aTail(Self:TmpMedioTSS):TMPMEDHOJE):TMPESPERATSS2	:=	nSTSSCli
	
				EndIf
			
				dDataProc	:=	(cAlias)->(&(cCmpData))
				nNFes		:=	0
				nSCliTSS	:=	0
				nSTSSEsp 	:=	0
				nSTSSSEFAZ	:=	0
				nSEFAZEsp	:=	0
				nSSEFAZTSS	:=	0
				nSTSSCli	:=	0
			
			EndIf
		
			//tratamento para os campos novos, caso estejam em branco 
			
			//Data e hora em que o XML foi gerado
			If Empty((cAlias)->DATE_GXML)
				dDtGXml	:=	(cAlias)->DATE_NFE
				cHrGXml	:=	"00:00:00"
			Else
				dDtGXml	:=	(cAlias)->DATE_GXML
				cHrGXml	:=	AllTrim((cAlias)->TIME_GXML)
			EndIf
			
			//tratamento para retirar a diferenca de horas/minutos/segundos entre o servidor TSS e o servidor da SEFAZ
			aDTConv		:=	AcrDelay((cAlias)->DATE_NFE,AllTrim((cAlias)->TIME_NFE))
			dDtCliTSS	:=	aDTConv[1]
			cHrCliTSS	:=	aDTConv[2]
			
			//tratamento para retirar a diferenca de horas/minutos/segundos entre o servidor TSS e o servidor da SEFAZ
			aDTConv		:=	AcrDelay((cAlias)->DATE_LOTE,AllTrim((cAlias)->TIME_LOTE))
			dDtTSSSEF	:=	aDTConv[1]
			cHrTSSSEF	:=	aDTConv[2]
			
			//Data e hora em que o XML foi recebido pela SEFAZ
			If Empty((cAlias)->DTREC_SEF)
				dDtRECSEF	:=	dDtTSSSEF
				cHrRECSEF	:=	"23:59:59"
			Else
				dDtRECSEF	:=	(cAlias)->DTREC_SEF
				cHrRECSEF	:=	AllTrim((cAlias)->HRREC_SEF)
			EndIf
			
			//Data e hora em que o XML foi processado pela SEFAZ
			If Empty((cAlias)->DTREC_SEFR)
				dDtPROSEF	:=	dDtRECSEF
				cHrPROSEF	:=	"23:59:59"
			Else
				dDtPROSEF	:=	(cAlias)->DTREC_SEFR
				cHrPROSEF	:=	AllTrim((cAlias)->HRREC_SEFR)
			EndIf

			//Data e hora em que o TSS recebe o retornado da SEFAZ
			If Empty((cAlias)->DTVER_LOTP)
				dDtSEFTSS	:=	dDtPROSEF
				cHrSEFTSS	:=	"23:59:59"
			Else
				dDtSEFTSS	:=	(cAlias)->DTVER_LOTP
				cHrSEFTSS	:=	AllTrim((cAlias)->HRVER_LOTP)
			EndIf
			
			//Data e hora em que o cliente solicita o retorno ao TSS
			If Empty((cAlias)->DATE_ENFE)
				dDtTSSCLI	:=	dDtSEFTSS
				cHrTSSCLI	:=	"23:59:59"
			Else
				dDtTSSCLI	:=	(cAlias)->DATE_ENFE
				cHrTSSCLI	:=	AllTrim((cAlias)->TIME_ENFE)
			EndIf
			//Fim tratamento
			
			
			VARINFO("DATAPROC",(cAlias)->(&(cCmpData)))
			
			//Contagem do tempo que o XML demorou para chegar no TSS
			cVarA		:=	Date2StrBra(dDtGXml)+" - "+cHrGXml
			cVarB		:=	Date2StrBra(dDtCliTSS)+" - "+cHrCliTSS
			nSCliTSS	+=	ConvSeg(CompDtHr(cVarA,cVarB),0)
			
			VARINFO("nSCliTSS",{cVarA,cVarB,nSCliTSS})
			
			//Contagem do tempo que o TSS levou ateh transmitir o XML
			cVarA		:=	cVarB
			cVarB		:=	Date2StrBra(dDtTSSSEF)+" - "+cHrTSSSEF
			nSTSSEsp	+=	ConvSeg(CompDtHr(cVarA,cVarB),0)
			
			VARINFO("nSTSSEsp",{cVarA,cVarB,nSTSSEsp})
			
			//Contagem do tempo que a SEFAZ levou para acusar o recebimento do XML
			cVarA		:=	cVarB
			cVarB		:=	Date2StrBra(dDtRECSEF)+" - "+cHrRECSEF
			nSTSSSEFAZ	+=	ConvSeg(CompDtHr(cVarA,cVarB),0)
			
			VARINFO("nSTSSSEFAZ",{cVarA,cVarB,nSTSSSEFAZ})
			
			//Contagem do tempo que a SEFAZ levou ateh devolver o status da NF-e
			cVarA		:=	cVarB
			cVarB		:=	Date2StrBra(dDtPROSEF)+" - "+cHrPROSEF
			nSEFAZEsp	+=	ConvSeg(CompDtHr(cVarA,cVarB),0)
			
			VARINFO("nSEFAZEsp",{cVarA,cVarB,nSEFAZEsp})
			
			//Contagem do tempo que o TSS levou para verificar o STATUS da NF-e
			cVarA		:=	cVarB
			cVarB		:=	Date2StrBra(dDtSEFTSS)+" - "+cHrSEFTSS
			nSSEFAZTSS	+=	ConvSeg(CompDtHr(cVarA,cVarB),0)
			
			VARINFO("nSSEFAZTSS",{cVarA,cVarB,nSSEFAZTSS})
			
			//Tempo que o cliente levou para solicitar a posicao da NF-e apos disponibilidade do TSS
			cVarA		:=	cVarB
			cVarB		:=	Date2StrBra(dDtTSSCLI)+" - "+cHrTSSCLI
			nSTSSCli	+=	ConvSeg(CompDtHr(cVarA,cVarB),0)
			
			VARINFO("nSTSSCli",{cVarA,cVarB,nSTSSCli})
					
			nNFes++
		
			(cAlias)->(dbSkip())

        EndDo
        
        If (cAlias)->(Eof()) .And. nNFes>0
			If Len(Self:TmpMedioTSS)==0 
				aAdd(Self:TmpMedioTSS,WsClassNew("CalcTmpMedioTSS"))
			
				aTail(Self:TmpMedioTSS):TMPMED2DIA		:=	{}
				aTail(Self:TmpMedioTSS):TMPMED1DIA		:=	{}
				aTail(Self:TmpMedioTSS):TMPMEDHOJE		:=	{}
				
				aAdd(aTail(Self:TmpMedioTSS):TMPMED2DIA,WsClassNew("ESTGENTMPMEDIO"))
				aTail(aTail(Self:TmpMedioTSS):TMPMED2DIA):DTTMP			:=	CToD("")
				aTail(aTail(Self:TmpMedioTSS):TMPMED2DIA):QTDNFS			:=	0
				aTail(aTail(Self:TmpMedioTSS):TMPMED2DIA):TMPCLITSS		:=	0
				aTail(aTail(Self:TmpMedioTSS):TMPMED2DIA):TMPESPERATSS1	:=	0
				aTail(aTail(Self:TmpMedioTSS):TMPMED2DIA):TMPTSSSEFAZ		:=	0
				aTail(aTail(Self:TmpMedioTSS):TMPMED2DIA):TMPESPERASEFAZ	:=	0
				aTail(aTail(Self:TmpMedioTSS):TMPMED2DIA):TMPSEFAZTSS		:=	0
				aTail(aTail(Self:TmpMedioTSS):TMPMED2DIA):TMPESPERATSS2	:=	0
				
				aAdd(aTail(Self:TmpMedioTSS):TMPMED1DIA,WsClassNew("ESTGENTMPMEDIO"))
				aTail(aTail(Self:TmpMedioTSS):TMPMED1DIA):DTTMP			:=	CToD("")
				aTail(aTail(Self:TmpMedioTSS):TMPMED1DIA):QTDNFS			:=	0
				aTail(aTail(Self:TmpMedioTSS):TMPMED1DIA):TMPCLITSS		:=	0
				aTail(aTail(Self:TmpMedioTSS):TMPMED1DIA):TMPESPERATSS1	:=	0
				aTail(aTail(Self:TmpMedioTSS):TMPMED1DIA):TMPTSSSEFAZ		:=	0
				aTail(aTail(Self:TmpMedioTSS):TMPMED1DIA):TMPESPERASEFAZ	:=	0
				aTail(aTail(Self:TmpMedioTSS):TMPMED1DIA):TMPSEFAZTSS		:=	0
				aTail(aTail(Self:TmpMedioTSS):TMPMED1DIA):TMPESPERATSS2	:=	0
				
				aAdd(aTail(Self:TmpMedioTSS):TMPMEDHOJE, WsClassNew("ESTGENTMPMEDIO"))
				aTail(aTail(Self:TmpMedioTSS):TMPMEDHOJE):DTTMP			:=	CToD("")
				aTail(aTail(Self:TmpMedioTSS):TMPMEDHOJE):QTDNFS			:=	0
				aTail(aTail(Self:TmpMedioTSS):TMPMEDHOJE):TMPCLITSS		:=	0
				aTail(aTail(Self:TmpMedioTSS):TMPMEDHOJE):TMPESPERATSS1	:=	0
				aTail(aTail(Self:TmpMedioTSS):TMPMEDHOJE):TMPTSSSEFAZ		:=	0
				aTail(aTail(Self:TmpMedioTSS):TMPMEDHOJE):TMPESPERASEFAZ	:=	0
				aTail(aTail(Self:TmpMedioTSS):TMPMEDHOJE):TMPSEFAZTSS		:=	0
				aTail(aTail(Self:TmpMedioTSS):TMPMEDHOJE):TMPESPERATSS2	:=	0
			EndIf
			
		    If dDataProc<=dData2
			    aTail(aTail(Self:TmpMedioTSS):TMPMED2DIA):DTTMP			:=	dData2
			    aTail(aTail(Self:TmpMedioTSS):TMPMED2DIA):QTDNFS			:=	nNFes
				aTail(aTail(Self:TmpMedioTSS):TMPMED2DIA):TMPCLITSS		:=	nSCliTSS
				aTail(aTail(Self:TmpMedioTSS):TMPMED2DIA):TMPESPERATSS1	:=	nSTSSEsp
				aTail(aTail(Self:TmpMedioTSS):TMPMED2DIA):TMPTSSSEFAZ		:=	nSTSSSEFAZ
				aTail(aTail(Self:TmpMedioTSS):TMPMED2DIA):TMPESPERASEFAZ	:=	nSEFAZEsp
				aTail(aTail(Self:TmpMedioTSS):TMPMED2DIA):TMPSEFAZTSS		:=	nSSEFAZTSS
				aTail(aTail(Self:TmpMedioTSS):TMPMED2DIA):TMPESPERATSS2	:=	nSTSSCli

			ElseIf dDataProc=dData1
				aTail(aTail(Self:TmpMedioTSS):TMPMED1DIA):DTTMP			:=	dData1
				aTail(aTail(Self:TmpMedioTSS):TMPMED1DIA):QTDNFS			:=	nNFes
				aTail(aTail(Self:TmpMedioTSS):TMPMED1DIA):TMPCLITSS		:=	nSCliTSS
				aTail(aTail(Self:TmpMedioTSS):TMPMED1DIA):TMPESPERATSS1	:=	nSTSSEsp
				aTail(aTail(Self:TmpMedioTSS):TMPMED1DIA):TMPTSSSEFAZ		:=	nSTSSSEFAZ
				aTail(aTail(Self:TmpMedioTSS):TMPMED1DIA):TMPESPERASEFAZ	:=	nSEFAZEsp
				aTail(aTail(Self:TmpMedioTSS):TMPMED1DIA):TMPSEFAZTSS		:=	nSSEFAZTSS
				aTail(aTail(Self:TmpMedioTSS):TMPMED1DIA):TMPESPERATSS2	:=	nSTSSCli
				
			ElseIf dDataProc=Self:DtMonitoramento
				aTail(aTail(Self:TmpMedioTSS):TMPMEDHOJE):DTTMP			:=	Self:DtMonitoramento
				aTail(aTail(Self:TmpMedioTSS):TMPMEDHOJE):QTDNFS			:=	nNFes
				aTail(aTail(Self:TmpMedioTSS):TMPMEDHOJE):TMPCLITSS		:=	nSCliTSS
				aTail(aTail(Self:TmpMedioTSS):TMPMEDHOJE):TMPESPERATSS1	:=	nSTSSEsp
				aTail(aTail(Self:TmpMedioTSS):TMPMEDHOJE):TMPTSSSEFAZ		:=	nSTSSSEFAZ
				aTail(aTail(Self:TmpMedioTSS):TMPMEDHOJE):TMPESPERASEFAZ	:=	nSEFAZEsp
				aTail(aTail(Self:TmpMedioTSS):TMPMEDHOJE):TMPSEFAZTSS		:=	nSSEFAZTSS
				aTail(aTail(Self:TmpMedioTSS):TMPMEDHOJE):TMPESPERATSS2	:=	nSTSSCli

			EndIf

		EndIf
        
 	EndIf
Else
	If Select("SPED000")==0
		SetSoapFault("TOTVS SPED Services","Bad configuration")
	Else	
		SetSoapFault("TOTVS SPED Services","Invalid Token")
	EndIf
	lRetorno := .F.
EndIf
FinishNfeSped()
Return(FinishSped(lRetorno))
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออปฑฑ
ฑฑบPrograma  ณCompDtHr     บAutor  ณMicrosiga           บ Data ณ 10/29/09บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออนฑฑ
ฑฑบDesc.     ณFuncao utilizada para calcular a quantidade de segundos    บฑฑ
ฑฑบ          ณ entre uma hora e outra, para retornar no formato HH:MM:SS บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CompDtHr(cVarA,cVarB)
Local	cRetCalc	:=	""
Local	nX			:=	0
Local	dDataA		:=	CToD(SubStr(cVarA,1,10))
Local	dDataB		:=	CToD(SubStr(cVarB,1,10))
Local	nDiaA		:=	Val(SubStr(cVarA,1,2))
Local	nMesA		:=	Val(SubStr(cVarA,4,2))
Local	nAnoA		:=	Val(SubStr(cVarA,7,4))
Local	nDiaB		:=	Val(SubStr(cVarB,1,2))
Local	nMesB		:=	Val(SubStr(cVarB,4,2))
Local	nAnoB		:=	Val(SubStr(cVarB,7,4))
Local	nHorA		:=	Val(SubStr(cVarA,14,2))
Local	nMinA		:=	Val(SubStr(cVarA,17,2))
Local	nSegA		:=	Val(SubStr(cVarA,20,2))
Local	nHorB		:=	Val(SubStr(cVarB,14,2))
Local	nMinB		:=	Val(SubStr(cVarB,17,2))
Local	nSegB		:=	Val(SubStr(cVarB,20,2))
Local	nMinutos	:=	0
Local	nSegundos	:=	0
Local	nHoras		:=	0
Local	nDias		:=	0
Local	nMeses		:=	0
Local	nAnos		:=	0

If Len(AllTrim(cVarA))==21 .And. Len(AllTrim(cVarB))==21
	If nAnoA==nAnoB
		If nMesA==nMesB
			If nDiaA==nDiaB
				If nHorA==nHorB
					If nMinA==nMinB
						nSegundos	:=	nSegB-nSegA
					Else
						//Acerto dos segundos ateh dar 1 minuto
						If nSegA>0
							For nX := nSegA+1 To 60
								nSegundos++
							Next nX
							If nSegundos>0	//Se fui ateh o 60 sengundo, tenho que somar 1 minuto.
								nMinA++
							EndIf
						Else
							nMinutos++
						EndIf
				        
						//Acerto dos minutos - como estah na mesma hora, o maximo serah 60 minutos
						For nX := nMinA+1 To nMinB
							nMinutos++
						Next nX
						
						//Depois que cheguei na hora "B", acerto os segundos
						For nX := 1 To nSegB
							If nSegundos==60
								nMinutos++
								nSegundos	:=	0
							EndIf
							nSegundos++
						Next nX
					EndIf
				Else
					//Acerto dos segundos ateh dar 1 minuto
					If nSegA>0
						For nX := nSegA+1 To 60
							nSegundos++
						Next nX
						If nSegundos>0	//Se fui ateh o 60 sengundo, tenho que somar 1 minuto.
							nMinA++
						EndIf
					Else
						nMinutos++
					EndIf
					
					//Acerto dos minutos
					If nMinA>0
						For nX := nMinA+1 To 60
							nMinutos++
						Next nX
						If nMinutos>0	//se fui ateh 60 minutos, tenho que somar 1 hora
							nHorA++
						EndIf
					Else
						nHoras++
					EndIf
					
					//Acerto das horas - como estah no mesmo dia, o maximo serah 24 horas
					For nX := nHorA+1 To nHorB	
						nHoras++
					Next nX
	                
					//Depois que cheguei na hora "B", acerto os segundos
					For nX := 1 To nSegB
						If nSegundos==60
							nMinutos++
							nSegundos	:=	0
						EndIf
						nSegundos++
					Next nX
		
	                //Agora certo os minutos
					For nX := 1 To nMinB
						If nMinutos==60
							nHoras++
							nMinutos	:=	0
					    EndIf
						nMinutos++
					Next nX
				EndIf
			Else
				//Acerto dos segundos ateh dar 1 minuto
				If nSegA>0
					For nX := nSegA+1 To 60
						nSegundos++
					Next nX
					If nSegundos>0	//Se fui ateh o 60 sengundo, tenho que somar 1 minuto.
						nMinA++
					EndIf
				Else
					nMinutos++
				EndIf
				
				//Acerto dos minutos
				If nMinA>0
					For nX := nMinA+1 To 60
						nMinutos++
					Next nX
					If nMinutos>0	//se fui ateh 60 minutos, tenho que somar 1 hora
						nHorA++
					EndIf
				Else
					nHoras++
				EndIf
					
				//Acerto das horas
				If nHorA>0
					For nX := nHorA+1 To 24
						nHoras++
					Next nX
					If nMinutos>0	//se fui ateh 24 horas, tenho que somar 1 dia
						nDiaA++
					EndIf
				Else
					nDias++
				EndIf
				
				//Acerto dos dias - como estah no mesmo mes, o maximo eh 31 dias
				For nX := nDiaA+1 To nDiaB
					nDias++
				Next nX
				
				//Depois que cheguei no dia "B", acerto os segundos
				For nX := 1 To nSegB
					If nSegundos==60
						nMinutos++
						nSegundos	:=	0
					EndIf
					nSegundos++
				Next nX
	
				//Depois que cheguei no dia "B", acerto os minutos
				For nX := 1 To nMinB
					If nMinutos==60
						nHoras++
						nMinutos	:=	0
				    EndIf
					nMinutos++
				Next nX
	
			    //Depois que cheguei no dia "B", acerto as horas
				For nX := 1 To nHorB
					If nHoras==24
						nDias++
						nHoras	:=	0
				    EndIf
					nHoras++
				Next nX
				
				//transformo os dias em horas
				For nX := 1 To nDias
					nHoras	+=	nDias*24
				Next nX
				
			EndIf
		Else
			//Acerto dos segundos ateh dar 1 minuto
			If nSegA>0
				For nX := nSegA+1 To 60
					nSegundos++
				Next nX
				If nSegundos>0	//Se fui ateh o 60 sengundo, tenho que somar 1 minuto.
					nMinA++
				EndIf
			Else
				nMinutos++
			EndIf
			
			//Acerto dos minutos
			If nMinA>0
				For nX := nMinA+1 To 60
					nMinutos++
				Next nX
				If nMinutos>0	//se fui ateh 60 minutos, tenho que somar 1 hora
					nHorA++
				EndIf
			Else
				nHoras++
			EndIf
			
			//Acerto das horas
			If nHorA>0
				For nX := nHorA+1 To 24
					nHoras++
				Next nX
				If nMinutos>0	//se fui ateh 24 horas, tenho que somar 1 dia
					nDiaA++
				EndIf
			Else
				nDias++
			EndIf
			
			//Acerto dos dias - como estah no mesmo mes, o maximo eh 31 dias
			For nX := nDiaA+1 To LastDay(dDataA)
				nDias++
			Next nX
			If nDias>0	//se fui ateh 24 horas, tenho que somar 1 dia
				nMesA++
			EndIf
			
			//Acerto os meses - como estah no mesmo anos, o maximo eh 12 meses	
			For nX := nMesA+1 To nMesB
				nMeses++
			Next nX
			
			//Depois que cheguei no mes "B", acerto os segundos
			For nX := 1 To nSegB
				If nSegundos==60
					nMinutos++
					nSegundos	:=	0
				EndIf
				nSegundos++
			Next nX
	
			//Depois que cheguei no mes "B", acerto os minutos
			For nX := 1 To nMinB
				If nMinutos==60
					nHoras++
					nMinutos	:=	0
			    EndIf
				nMinutos++
			Next nX
	
		    //Depois que cheguei no mes "B", acerto as horas
			For nX := 1 To nHorB
				If nHoras==24
					nDias++
					nHoras	:=	0
			    EndIf
				nHoras++
			Next nX
			
			//transformo os dias em horas
			For nX := 1 To nDias
				If nHoras>744	//744 Indica horas de um mes.
					Exit
				Else
					nHoras	+=	nDias*24
				EndIf
			Next nX
			
		    //transformando meses em horas		    
		    For nX := nMesA To nMesA+nMeses
				If nHoras>744	//744 Indica horas de um mes.
					Exit
				Else
				    If nX>12
					    nHoras	+=	LastDay(CToD("01/"+StrZero(nX-12,2)+"/"+StrZero(nAnoA+1,4)))*24
					Else
						nHoras	+=	LastDay(CToD("01/"+StrZero(nX,2)+"/"+StrZero(nAnoA,4)))*24
					EndIf
				EndIf
		    Next nX
		EndIf
	Else
		//Acerto dos segundos ateh dar 1 minuto
		If nSegA>0
			For nX := nSegA+1 To 60
				nSegundos++
			Next nX
			If nSegundos>0	//Se fui ateh o 60 sengundo, tenho que somar 1 minuto.
				nMinA++
			EndIf
		Else	
			nMinutos++
		EndIf
		
		//Acerto dos minutos
		If nMinA>0
			For nX := nMinA+1 To 60
				nMinutos++
			Next nX
			If nMinutos>0	//se fui ateh 60 minutos, tenho que somar 1 hora
				nHorA++
			EndIf
		Else
			nHoras++
		EndIf
			
		//Acerto das horas
		If nHorA>0
			For nX := nHorA+1 To 24
				nHoras++
			Next nX
			If nMinutos>0	//se fui ateh 24 horas, tenho que somar 1 dia
				nDiaA++
			EndIf
		Else
			nDias++
		EndIf
		
		//Acerto dos dias - como estamos em anos diferentes, o maximo eh 31 dias
		For nX := nDiaA+1 To LastDay(dDataA)
			nDias++
		Next nX
		If nDias>0	//se fui ateh 24 horas, tenho que somar 1 dia
			nMesA++
		EndIf
		
		//Acerto os meses - como estamos em anos diferentes, o maximo eh 12 meses	
		For nX := nMesA+1 To 12
			nMeses++
		Next nX
		If nMeses>0	//se fui ateh 24 horas, tenho que somar 1 dia
			nAnos++
		EndIf
	
		//Acerto os anos, como estamos em anos diferentes, somo mais 1	
		For nX := nAnoA+1 To nAnoB
			nAnos++
		Next nX
		
		//Depois que cheguei no mes "B", acerto os segundos
		For nX := 1 To nSegB
			If nSegundos==60
				nMinutos++
				nSegundos	:=	0
			EndIf
			nSegundos++
		Next nX
	
		//Depois que cheguei no mes "B", acerto os minutos
		For nX := 1 To nMinB
			If nMinutos==60
				nHoras++
				nMinutos	:=	0
		    EndIf
			nMinutos++
		Next nX
	
	    //Depois que cheguei no ano "B", acerto as horas
		For nX := 1 To nHorB
			If nHoras==24
				nDias++
				nHoras	:=	0
		    EndIf
			nHoras++
		Next nX
		
		//transformo os dias em horas
		For nX := 1 To nDias
			nHoras	+=	nDias*24
		Next nX
		
	    //transformando meses/anos em horas
	    For nX := 1 To nMeses*Iif(nAnos==0,1,nAnos)
	    	nHoras	+=	LastDay(CToD("01/"+StrZero(nMesA,2)+nX-Iif(nX>12,12,0)+"/"+StrZero(nAnoA+Iif(nX>12,1,0),4)))*24
	    Next nX
	EndIf
EndIf

cRetCalc	:=	StrZero(nHoras,2)+":"+StrZero(nMinutos,2)+":"+StrZero(nSegundos,2)

Return cRetCalc
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออปฑฑ
ฑฑบPrograma  ณDate2StrBra  บAutor  ณMicrosiga           บ Data ณ 10/29/09บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออนฑฑ
ฑฑบDesc.     ณFuncao utilizada para converter uma data em DD/MM/AAAA     บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Date2StrBra(dData)
	Local	cData	:=	""

	If !Empty(dData)
		cData	:=	StrZero(Day(dData),2)+"/"+StrZero(Month(dData),2)+"/"+StrZero(Year(dData),4)
	EndIf
	
Return cData
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออปฑฑ
ฑฑบPrograma  ณConvSeg      บAutor  ณMicrosiga           บ Data ณ 10/29/09บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออนฑฑ
ฑฑบDesc.     ณFuncao utilizada para calcular a quantidade de segundos em บฑฑ
ฑฑบ          ณ uma determinada hora, sendo tambem possivel efetuar uma   บฑฑ
ฑฑบ          ณ soma ou uma divisao.                                      บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ConvSeg(cHour,nDivisor,cHourSom,cHourSub)
Local	nHouras		:=	Val(SubStr(cHour,1,2))
Local	nMinutos	:=	Val(SubStr(cHour,4,2))
Local	nSegundos	:=	Val(SubStr(cHour,7,2))
Local	nSegAux		:=	0
Local	nMinAux		:=	0

Default	nDivisor	:=	1
Default	cHourSom	:=	""
Default	cHourSub	:=	""

//Hora a somar
If !Empty(cHourSom)
	nSegundos	+=	ConvSeg(cHourSom,0)
EndIf

//Hora a subtrair
If !Empty(cHourSub)
	nSegundos	-=	ConvSeg(cHourSub,0)
EndIf

nSegundos	+=	nMinutos*60
nSegundos	+=	nHouras*60*60

If nDivisor==0
	Return nSegundos
EndIf

nSegundos	:=	nSegundos/nDivisor

If nSegundos<60
	nHoras		:=	0
	nMinutos	:=	0
ElseIf nSegundos>=60 .And. nSegundos<3600
	nHoras		:=	0
	nMinutos	:=	NoRound(nSegundos/60,0,@nSegAux)
	nSegundos	:=	Round(nSegAux*60,0)
ElseIf nSegundos>=3600
	nHoras 		:=	NoRound(nSegundos/60/60,0,@nMinAux)
	nMinutos	:=	NoRound(nMinAux*60,0,@nSegAux)
	nSegundos	:=	Round(nSegAux*60,0)	
EndIf

cRet	:=	StrZero(nHoras,2)+":"+StrZero(nMinutos,2)+":"+StrZero(nSegundos,2)

Return cRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออปฑฑ
ฑฑบPrograma  ณAcrDelay     บAutor  ณMicrosiga           บ Data ณ 10/29/09บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออนฑฑ
ฑฑบDesc.     ณFuncao utilizada para acrescenter o um tempo no timer de   บฑฑ
ฑฑบ          ณ processamento da SEFAZ, se trata de um tratamento para    บฑฑ
ฑฑบ          ณ corrigir uma deferenca entre a hora do servidor do TSS    บฑฑ
ฑฑบ          ณ para o servidor da SEFAZ.                                 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AcrDelay(dData,cTime)
Local	aDelaySefs	:=	DelaySefs()
Local	nPosDelay	:=	0
Local	cTmpDelay	:=	""
Local	cTimeConv	:=	cTime
Local	dDataConv	:=	dData

nPosDelay 	:= 	aScan(aDelaySefs,SPED001->UF)
If nPosDelay<>0	.And. Val(SubStr(aDelaySefs[nPosDelay],3))<>0
	cTmpDelay	:=	SubStr(aDelaySefs[nPosDelay],3,2)
	cTmpDelay	+=	":"+SubStr(aDelaySefs[nPosDelay],5,2)
	cTmpDelay	+=	":"+SubStr(aDelaySefs[nPosDelay],7,2)
	
	cTimeConv	:=	ConvSeg(cTime,,,cTmpDelay)
EndIf

//Verifica se devo alterar o dia passado, nos casos em que a soma virar de um dia para outro
If !(Val(Left(cTimeConv,2))<=23 .And. Val(Left(cTimeConv,2))>=Val(Left(cTime,2)))
	dDataConv++
EndIf

Return {dDataConv,cTimeConv}


Static Function SumTime(cTime1,cTime2)
Local	cTimeRet	:=	""
Local	nHor1		:=	0
Local	nMin1		:=	0
Local	nSeg1		:=	0
Local	nHor2		:=	0
Local	nMin2		:=	0
Local	nSeg2		:=	0
Local	aDelaySefs	:=	DelaySefs()

If Len(AllTrim(cTime1))==8 .And. Len(AllTrim(cTime2))==8
	nHor1	:=	Val(SubStr(cTime1,1,2))
	nMin1	:=	Val(SubStr(cTime1,4,2))
	nSeg1	:=	Val(SubStr(cTime1,7,2))
	
	nHor2	:=	Val(SubStr(cTime2,1,2))
	nMin2	:=	Val(SubStr(cTime2,4,2))
	nSeg2	:=	Val(SubStr(cTime2,7,2))
	
	nSegRet	+=	nSeg1+nSeg2
	If nSegRet>=60
		nMinRet	+=	1
		nSegRet	-=	60
	EndIf
	
	nMinRet	+=	nMin1+nMin2
	If nMinRet>=60
		nHorRet	+=	1
		nMinRet	-=	60
	EndIf	
	
	nHorRet	+=	nHor1+nHor2
	
	cTimeRet	:=	StrZero(nHorRet,2)+":"+StrZero(nMinRet,2)+":"+StrZero(nSegRet,2)

ElseIf Len(AllTrim(cTime1))==8 .And. Len(AllTrim(cTime2))==0

	nPosDelay 	:= 	aScan(aDelaySefs,SPED001->UF)
	If nPosDelay<>0	.And. Val(SubStr(aDelaySefs[nPosDelay],3))<>0
	
	EndIf
EndIf

Return cTimeRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออปฑฑ
ฑฑบPrograma  ณDelaySefs    บAutor  ณMicrosiga           บ Data ณ 10/29/09บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออนฑฑ
ฑฑบDesc.     ณFuncao utilizada para retornar o tempo de delay configuradoบฑฑ
ฑฑบ          ณ no TSS atraves da string TSSM_DELAYSEFAZ. Sempre deverah  บฑฑ
ฑฑบ          ณ ser no formado ESTADO+HHMMSS. Ex: SP010015,MG000505       บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function DelaySefs()
Local	cDelaySefs	:=	AllTrim(GetSrvProfString("TSSM_DELAYSEFAZ",""))
Local	aDelaySefs	:=	{}

If !Empty(cDelaySefs)
	If (Right(cDelaySefs,1)==",")
		cDelaySefs	:=	Left(cDelaySefs,Len(cDelaySefs)-1)
	EndIf
	cDelaySefs	:=	Iif(Empty(cDelaySefs),'{}',"{'"+StrTran(cDelaySefs,",","','")+"'}")
	aDelaySefs	:=	&(cDelaySefs)
EndIf

Return aDelaySefs