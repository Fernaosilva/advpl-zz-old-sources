#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TSMINITIAL.CH"

WSSTRUCT DIGITALCERTIFICATE
	WSDATA CERTIFICATETYPE     AS INTEGER	
	WSDATA VERSION             AS STRING
	WSDATA SUBJECT             AS STRING
	WSDATA ISSUER              AS BASE64BINARY
	WSDATA VALIDFROM           AS DATE
	WSDATA VALIDTO             AS DATE
ENDWSSTRUCT 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefinicao do Web Service                                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
WSSERVICE TSMINITIAL ;
	DESCRIPTION "<b>Servi็o com op็๕es gen้ricas de valida็ใo do TSM Services - SOA.</b><br><br>Este servi็o disponibiliza algumas fun็๕es iniciais principais para validar as conex๕es entre as entidades envolvidas como o TSM, o TSS e a SEFAZ.<br><br>Neste servi็o contramos os seguintes m้todos:<br><br>- VersaoWSTSM;<br>- StatusConexao;<br>- StatusEntidade;<br>- StatusCertificado;<br>- StatusSefaz.<br><br><b>Observa็ใo:</b> A combina็ใo de todos os servi็os de status (acima) determina se o ambiente estแ pronto para transmissใo das NF-e(s) ou nใo." ;
	NAMESPACE "http://localhost:8111/tsminitial.apw"
	
WSDATA USERTOKEN            	AS STRING
WSDATA ID_ENT               	AS STRING
WSDATA MSG                  	AS STRING
WSDATA URL                  	AS STRING	OPTIONAL
WSDATA CNPJ                 	AS STRING	OPTIONAL
WSDATA CPF                  	AS STRING	OPTIONAL
WSDATA IE                   	AS STRING	OPTIONAL
WSDATA UF                   	AS STRING
WSDATA Certificates         	AS Array OF DIGITALCERTIFICATE
WSDATA VALOR					AS INTEGER

WSMETHOD VersaoWSTSM			DESCRIPTION "<b>M้todo que descreve a versao do webservice disponibilizado pelo TSM."
WSMETHOD StatusConexao			DESCRIPTION "<b>M้todo para teste de conexใo com o Totvs Services SPED.</b><br><br>Este m้todo deve ser utilizado para verificar se o servi็o do Totvs Services SPED esta no ar. Efetua valida็ใo da aplica็ใo e do SGBD."
WSMETHOD StatusEntidade 		DESCRIPTION "<b>M้todo para valida็ใo da entidade e dos schemas utilizado pelo Totvs Services SPED.</b><br><br>Verifica se o Totvs Services Sped - SOA esta configurado e pronto para uso. Este servi็o efetua valida็๕es da entidade, do certificado digital e do schema disponibilizado pela SEFAZ."
WSMETHOD StatusCertificado		DESCRIPTION "<b>M้todo para validar os certificados digitais instalados no Totvs Services SPED.</b><br><br>Utilizado para informar ao ERP de integracao quais certificados digitais estใo instalados no Totvs Sped Services."
WSMETHOD StatusSefaz	   		DESCRIPTION "<b>M้todo disponibilizado para verificar o status do servi็o da SEFAZ.</b><br><br>M้todo destinado เ consulta do status do servi็o prestado pela SEFAZ."

ENDWSSERVICE
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVersaoWSTSMบAutor ณMicrosiga           บ Data ณ  26/06/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMetodo para se obter a versao atual do aplicativo de WS     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TSMINITIAL                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
WSMETHOD VersaoWSTSM WSRECEIVE USERTOKEN WSSEND MSG WSSERVICE TSMINITIAL
Local lRetorno := .T.

If self:USERTOKEN=="TOTVS"
	self:MSG := GetTSMVersao()
Else
	SetSoapFault("TSM Services","[TSMInitial "+DToS(Date())+"-"+Time()+"](VersaoWSTSM) - User Token invแlido.")
	lRetorno := .F.
EndIf
Return(lRetorno)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณStatusConexaoบAutor ณMicrosiga         บ Data ณ  26/06/10   บฑฑ
ฑฑฬออออออออออุอออออออออออออสออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMetodo para se testar a conexao com o TSS                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TSMINITIAL                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
WSMETHOD StatusConexao WSRECEIVE USERTOKEN,URL WSSEND VALOR WSSERVICE TSMINITIAL
Local	oWS			:=	Nil
Local	lRetorno	:=	.T.

Default	self:URL	:=	GetSrvProfString("TSMADRESS"  ,"")

If self:USERTOKEN<>"TOTVS"
	SetSoapFault(STR0020,"[TSMInitial "+DToS(Date())+"-"+Time()+"](StatusConexao) - User Token invแlido.")	//"TSM Services SOA"
	lRetorno 		:= .F.
EndIf

If lRetorno .And. Empty(self:URL)
	SetSoapFault(STR0020,"[TSMInitial "+DToS(Date())+"-"+Time()+"](StatusConexao) - "+STR0021)	//"TSM Services SOA"###Uma URL deve ser informada para a correta execu็ใo do servi็o."
	lRetorno 		:= 	.F.
EndIf

If lRetorno
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se o servidor da Totvs esta no ar                              ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oWs := WsSpedCfgNFe():New()
	oWs:cUserToken 	:= 	AllTrim(self:USERTOKEN)
	oWS:_URL 		:= 	AllTrim(self:URL)+"/SPEDCFGNFe.apw"
	If oWs:CFGCONNECT()
		self:VALOR	:=	1
	Else
		SetSoapFault(STR0020,"[TSMInitial "+DToS(Date())+"-"+Time()+"](StatusConexao) - "+Iif(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)))	//"TSM Services SOA"
		self:VALOR	:=	0
		lRetorno 	:= 	.F.
	EndIf
EndIf
Return(lRetorno)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออหออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณStatusEntidadeบAutor ณMicrosiga        บ Data ณ  26/06/10   บฑฑ
ฑฑฬออออออออออุออออออออออออออสออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMetodo para se testar as funcoes basicas do TSS como:       บฑฑ
ฑฑบ          ณCertificado, Schema e entidade                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TSMINITIAL                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
WSMETHOD StatusEntidade WSRECEIVE USERTOKEN,URL,CNPJ,CPF,IE,UF WSSEND VALOR WSSERVICE TSMINITIAL
Local	oWS			:=	Nil
Local	lRetorno	:=	.T.
Local	cIdEnt		:=	""
Local	cMensagem	:=	""

Default	self:URL	:=	GetSrvProfString("TSMADRESS"  ,"")
Default	self:CNPJ	:=	""
Default	self:CPF	:=	""
Default	self:IE		:=	""
Default	self:UF		:=	""

If self:USERTOKEN<>"TOTVS"
	SetSoapFault(STR0020,"[TSMInitial "+DToS(Date())+"-"+Time()+"](StatusEntidade) - User Token invแlido.")	//"TSM Services SOA"
	lRetorno 		:= .F.
EndIf

If lRetorno .And. Empty(self:URL)
	SetSoapFault(STR0020,"[TSMInitial "+DToS(Date())+"-"+Time()+"](StatusEntidade) - "+STR0021)	//"TSM Services SOA"###Uma URL deve ser informada para a correta execu็ใo do servi็o."
	lRetorno 	:= 	.F.
EndIf

If lRetorno .And. (Empty(self:CNPJ+self:CPF) .Or. Empty(self:IE) .Or. Empty(self:UF))
	SetSoapFault(STR0020,"[TSMInitial "+DToS(Date())+"-"+Time()+"](StatusEntidade) - "+STR0022)	//"TSM Services SOA"###Informa็๕es obrigat๓rias para a correta execu็ใo do servi็o nใo foram informadas. Informar o CNPJ ou CPF, mais a IE e a UF."
	lRetorno 	:= 	.F.
EndIf

If lRetorno .And. !GENGetIDEnt(self:URL,self:CNPJ,self:CPF,self:IE,self:UF,@cIdEnt,@cMensagem)
	SetSoapFault(STR0020,"[TSMInitial "+DToS(Date())+"-"+Time()+"](StatusEntidade) - "+cMensagem)	//"TSM Services SOA"
	lRetorno 	:= 	.F.
EndIf

If lRetorno
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se o certificado digital ja foi transferido                    ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oWs 			:= 	WsSpedCfgNFe():New()
	oWs:cUserToken 	:= 	AllTrim(self:USERTOKEN)
	oWs:cID_ENT    	:= 	AllTrim(cIdEnt)
	oWS:_URL 		:= 	AllTrim(self:URL)+"/SPEDCFGNFe.apw"		
	If oWs:CFGReady()
		self:VALOR	:=	1
		lRetorno 	:= 	.T.
	Else
		SetSoapFault(STR0020,"[TSMInitial "+DToS(Date())+"-"+Time()+"](StatusEntidade) - "+Iif(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)))	//"TSM Services SOA"
		self:VALOR	:=	0
		lRetorno 	:= 	.F.
	EndIf
EndIf
Return(lRetorno)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออหออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณStatusCertificadoบAutor ณMicrosiga        บ Data ณ  26/06/10   บฑฑ
ฑฑฬออออออออออุออออออออออออออสออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMetodo para se verificar os certificados instalados no TSS  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TSMINITIAL                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
WSMETHOD StatusCertificado WSRECEIVE USERTOKEN,URL,CNPJ,CPF,IE,UF WSSEND Certificates WSSERVICE TSMINITIAL
Local	oWS			:=	Nil
Local	lRetorno	:=	.T.
Local	nX			:=	0
Local	cIdEnt		:=	""
Local	cMensagem	:=	""

Default	self:URL	:=	GetSrvProfString("TSMADRESS"  ,"")
Default	self:CNPJ	:=	""
Default	self:CPF	:=	""
Default	self:IE		:=	""
Default	self:UF		:=	""

If self:USERTOKEN<>"TOTVS"
	SetSoapFault(STR0020,"[TSMInitial "+DToS(Date())+"-"+Time()+"](StatusCertificado) - User Token invแlido.")	//"TSM Services SOA"
	lRetorno 		:= .F.
EndIf

If lRetorno .And. Empty(self:URL)                                                                   
	SetSoapFault(STR0020,"[TSMInitial "+DToS(Date())+"-"+Time()+"](StatusCertificado) - "+STR0021)	//"TSM Services SOA"###Uma URL deve ser informada para a correta execu็ใo do servi็o."
	lRetorno 	:= 	.F.
EndIf

If lRetorno .And. (Empty(self:CNPJ+self:CPF) .Or. Empty(self:IE) .Or. Empty(self:UF))
	SetSoapFault(STR0020,"[TSMInitial "+DToS(Date())+"-"+Time()+"](StatusCertificado) - "+STR0022)//"TSM Services SOA"###Informa็๕es obrigat๓rias para a correta execu็ใo do servi็o nใo foram informadas. Informar o CNPJ ou CPF, mais a IE e a UF."
	lRetorno 	:= 	.F.
EndIf

If lRetorno .And. !GENGetIDEnt(self:URL,self:CNPJ,self:CPF,self:IE,self:UF,@cIdEnt,@cMensagem)
	SetSoapFault(STR0020,"[TSMInitial "+DToS(Date())+"-"+Time()+"](StatusCertificado) - "+cMensagem)	//"TSM Services SOA"
	lRetorno 	:= 	.F.
EndIf

If lRetorno
	oWs 			:= 	WsSpedCfgNFe():New()
	oWs:cUserToken 	:= 	AllTrim(self:USERTOKEN)
	oWs:cID_ENT    	:= 	AllTrim(cIdEnt)
	oWS:_URL 		:= 	AllTrim(self:URL)+"/SPEDCFGNFe.apw"	
	If oWs:CFGStatusCertificate()
		If Len(oWs:oWSCFGSTATUSCERTIFICATERESULT:OWSDIGITALCERTIFICATE) > 0
			For nX := 1 To Len(oWs:oWSCFGSTATUSCERTIFICATERESULT:OWSDIGITALCERTIFICATE)
				aadd(self:Certificates,WsClassNew("DIGITALCERTIFICATE"))
				Atail(self:Certificates):CERTIFICATETYPE := oWs:oWSCFGSTATUSCERTIFICATERESULT:OWSDIGITALCERTIFICATE[nx]:NCERTIFICATETYPE
				Atail(self:Certificates):VERSION         := oWs:oWSCFGSTATUSCERTIFICATERESULT:OWSDIGITALCERTIFICATE[nx]:CVERSION
				Atail(self:Certificates):SUBJECT         := oWs:oWSCFGSTATUSCERTIFICATERESULT:OWSDIGITALCERTIFICATE[nx]:CSUBJECT
				Atail(self:Certificates):ISSUER          := oWs:oWSCFGSTATUSCERTIFICATERESULT:OWSDIGITALCERTIFICATE[nx]:CISSUER
				Atail(self:Certificates):VALIDFROM       := oWs:oWSCFGSTATUSCERTIFICATERESULT:OWSDIGITALCERTIFICATE[nx]:DVALIDFROM
				Atail(self:Certificates):VALIDTO         := oWs:oWSCFGSTATUSCERTIFICATERESULT:OWSDIGITALCERTIFICATE[nx]:DVALIDTO
			Next nX
		EndIf
		lRetorno 	:= 	.T.
	Else
		SetSoapFault(STR0020,"[TSMInitial "+DToS(Date())+"-"+Time()+"](StatusCertificado) - "+Iif(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)))	//"TSM Services SOA"
		lRetorno 	:= 	.F.
	EndIf
EndIf
Return(lRetorno)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออหออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณStatusSefaz   บAutor ณMicrosiga        บ Data ณ  26/06/10   บฑฑ
ฑฑฬออออออออออุออออออออออออออสออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMetodo para se verificar o status do servico da SEFAZ       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TSMINITIAL                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
WSMETHOD StatusSefaz WSRECEIVE USERTOKEN,URL,CNPJ,CPF,IE,UF WSSEND MSG WSSERVICE TSMINITIAL
Local	oWS			:=	Nil
Local	lRetorno	:=	.T.
Local	nX			:=	0
Local	aXML		:=	{}
local	cMonitorSEF	:=	""
Local	cVersao		:=	""
Local	cIdEnt		:=	""
Local	cMensagem	:=	""
Local	cSugestao	:=	""

Default	self:URL	:=	GetSrvProfString("TSMADRESS"  ,"")
Default	self:CNPJ	:=	""
Default	self:CPF	:=	""
Default	self:IE		:=	""
Default	self:UF		:=	""

If self:USERTOKEN<>"TOTVS"
	SetSoapFault(STR0020,"[TSMInitial "+DToS(Date())+"-"+Time()+"](StatusSefaz) - User Token invแlido.")	//"TSM Services SOA"
	lRetorno 		:= .F.
EndIf

If lRetorno .And. Empty(self:URL)
	SetSoapFault(STR0020,"[TSMInitial "+DToS(Date())+"-"+Time()+"](StatusSefaz) - "+STR0021)	//"TSM Services SOA"###Uma URL deve ser informada para a correta execu็ใo do servi็o."
	lRetorno 	:= 	.F.
EndIf

If lRetorno .And. (Empty(self:CNPJ+self:CPF) .Or. Empty(self:IE) .Or. Empty(self:UF))
	SetSoapFault(STR0020,"[TSMInitial "+DToS(Date())+"-"+Time()+"](StatusSefaz) - "+STR0022)	//"TSM Services SOA"###Informa็๕es obrigat๓rias para a correta execu็ใo do servi็o nใo foram informadas. Informar o CNPJ ou CPF, mais a IE e a UF."
	lRetorno 	:= 	.F.
EndIf

If lRetorno .And. !GENGetIDEnt(self:URL,self:CNPJ,self:CPF,self:IE,self:UF,@cIdEnt,@cMensagem)
	SetSoapFault(STR0020,"[TSMInitial "+DToS(Date())+"-"+Time()+"](StatusSefaz) - "+cMensagem)	//"TSM Services SOA"
	lRetorno 	:= 	.F.
EndIf

If lRetorno
	oWS 			:= 	WsSpedCfgNFe():New()
	oWS:cUSERTOKEN 	:= 	self:USERTOKEN
	oWS:cID_ENT    	:= 	AllTrim(cIdEnt)
	oWS:cVersao    	:= 	"0.00"
	oWS:_URL       	:= 	AllTrim(self:URL)+"/SPEDCFGNFe.apw"
	If oWS:CFGVersao()
		cVersao        := oWS:cCfgVersaoResult
	EndIf
	
	If Empty(cVersao)
		oWS:cUSERTOKEN 	:= 	self:USERTOKEN
		oWS:cID_ENT    	:= 	AllTrim(cIdEnt)
		oWS:cVersao    	:= 	"0.00"
		oWS:_URL       	:= 	AllTrim(self:URL)+"/SPEDCFGNFe.apw"
		If oWS:CFGVersaoCTe()
			cVersaoCTe     	:= 	oWS:cCfgVersaoCTeResult
		EndIf
	EndIf
	
	If !Empty(cVersao)	
		oWS				:= 	WSNFeSBRA():New()
		oWS:cUSERTOKEN 	:= 	self:USERTOKEN
		oWS:cID_ENT    	:= 	AllTrim(cIdEnt)
		oWS:_URL       	:= 	AllTrim(self:URL)+"/NFeSBRA.apw"
		If oWS:MONITORSEFAZMODELO()
			aXML := oWS:oWsMonitorSefazModeloResult:OWSMONITORSTATUSSEFAZMODELO
			For nX := 1 To Len(aXML)
				Do Case
					Case aXML[nX]:cModelo == "55"
						cMonitorSEF += "- NFe"+CRLF
						cMonitorSEF += STR0023+cVersao+CRLF	//"Versao do layout: "
						
						If !Empty(aXML[nX]:cSugestao)
							cSugestao += STR0024+"(NFe)"+": "+aXML[nX]:cSugestao+CRLF	//"Sugestใo"
						EndIf
						
					Case aXML[nX]:cModelo == "57"
						cMonitorSEF += "- CTe"+CRLF
						cMonitorSEF += STR0023+cVersaoCTe+CRLF	//"Versao do layout: "
						If !Empty(aXML[nX]:cSugestao)
							cSugestao += STR0024+"(CTe)"+": "+aXML[nX]:cSugestao+CRLF	//"Sugestใo"
						EndIf
				EndCase
			
				cMonitorSEF += Space(6)+STR0025+": "+aXML[nX]:cVersaoMensagem+CRLF	//"Versใo da mensagem"
				cMonitorSEF += Space(6)+STR0026+": "+aXML[nX]:cStatusCodigo+"-"+aXML[nX]:cStatusMensagem+CRLF	//"C๓digo do Status"
		        cMonitorSEF += Space(6)+STR0027+": "+aXML[nX]:cUFOrigem	//"UF Origem"
	        
				If !Empty(aXML[nX]:cUFResposta)
	                cMonitorSEF += "("+aXML[nX]:cUFResposta+")"+CRLF //"UF Resposta"
		   		Else
	   				cMonitorSEF += CRLF
		   		EndIf
	   		
		        If aXML[nX]:nTempoMedioSEF <> Nil
					cMonitorSEF += Space(6)+STR0028+": "+Str(aXML[nX]:nTempoMedioSEF,6)+CRLF	//"Tempo de espera"
				EndIf
				If !Empty(aXML[nX]:cMotivo)
					cMonitorSEF += Space(6)+STR0029+": "+aXML[nX]:cMotivo+CRLF	//"Motivo"
				EndIf
				If !Empty(aXML[nX]:cObservacao)
					cMonitorSEF += Space(6)+STR0030+": "+aXML[nX]:cObservacao+CRLF	//"Observa็ใo"
				EndIf
	   		Next nX
	   		self:MSG	:=	cMonitorSEF
			lRetorno 	:= 	.T.
	   EndIf
	Else
		SetSoapFault(STR0020,"[TSMInitial "+DToS(Date())+"-"+Time()+"](StatusSefaz) - "+Iif(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)))	//"TSM Services SOA"
		lRetorno 	:= 	.F.
	EndIf
EndIf
Return(lRetorno)    
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออหออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGetTSMVersao  บAutor ณMicrosiga        บ Data ณ  26/06/10   บฑฑ
ฑฑฬออออออออออุออออออออออออออสออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao utilizada para se controlar a versao do TSM Services บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TSMINITIAL                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GetTSMVersao()
Return("1.00")