#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWIZARD.CH"
#INCLUDE "FILEIO.CH"

Function Prt_TSM
Local	oWizard		:=	Nil
Local	oArquivo	:=	Nil
Local	oWS			:=	Nil
Local	oArq		:=	Nil	
Local	cTexto		:=	""
Local	cResult		:=	""
Local	cArquivo	:=	""
Local	cMaskFile	:=	"Arquivos .XML|*.XML"
Local	cURLTSM		:=	"http://localhost:8111/tsm"
Local	cURLTSS		:=	"http://localhost:8888/tss"
Local	nStatConex	:=	0
Local	lRet		:=	.T.
Local	dValidade	:=	CToD("  /  /  ")

cTexto	:=	"Esta rotina tem como objetivo auxilia-lo na transmissão da Nota Fiscal eletrônica para o serviço Totvs Services SPED através de um conector chamado TSM Services - SOA. "+CRLF
cTexto	+=	"Neste momento o Totvs Services SPED, está operando com a seguinte configuração: "+CRLF+CRLF

cTexto	+=	"- Status do serviço Totvs Service SPED: "
oWS := WSTSMInitial():New()
oWS:cUSERTOKEN 	:= 	"TOTVS"
oWS:_URL       	:= 	AllTrim(cURLTSM)+"/tsminitial.apw"
oWS:cURL       	:= 	AllTrim(cURLTSS)
oWS:cCNPJ		:=	SM0->M0_CGC
oWS:cCPF		:=	""
oWS:cIE			:=	AllTrim(SM0->M0_INSC)
oWS:cUF			:=	AllTrim(SM0->M0_ESTENT)

If oWS:STATUSCONEXAO()
	If oWS:nSTATUSCONEXAORESULT==1
		cTexto	+=	"Operando normalmente."+CRLF
	Else
		cTexto	+=	"Não comunicando corretamente.("
		cTexto	+=	Iif(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))+")"+CRLF
	EndIf
Else
	cTexto	+=	Iif(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))+")"+CRLF
EndIf
                
cTexto	+=	CRLF+"- Status da entidade no Totvs Service SPED: "
If oWS:STATUSENTIDADE()
	If oWS:nSTATUSENTIDADERESULT==1
		cTexto	+=	"Operando normalmente."+CRLF
	Else
		cTexto	+=	"Não configurada corretamente.("
		cTexto	+=	Iif(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))+")"+CRLF
	EndIf
Else
	cTexto	+=	Iif(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))+")"+CRLF
EndIf

cTexto	+=	CRLF+"- Status do certificado de comunicação no Totvs Service SPED: "
If oWS:STATUSCERTIFICADO()
	If Len(oWS:oWSSTATUSCERTIFICADORESULT:OWSDIGITALCERTIFICATE)>0
		dValidade	:=	oWS:oWSSTATUSCERTIFICADORESULT:OWSDIGITALCERTIFICATE[1]:DVALIDTO
		cTexto	+=	"Configurado corretamente. Sua válidade é até "
		cTexto	+=	StrZero(Day(dValidade),2)+"/"+StrZero(Month(dValidade),2)+"/"+StrZero(Year(dValidade),4)+"."+CRLF
	Else
		cTexto	+=	"Não configurado corretamente.("
		cTexto	+=	Iif(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))+")"+CRLF
	EndIf
Else
	cTexto	+=	Iif(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))+")"+CRLF
EndIf

cTexto	+=	CRLF+"- Status da comunicação do Totvs Service SPED com a SEFAZ: "+CRLF
If oWS:STATUSSEFAZ()
	cTexto	+=	oWS:cSTATUSSEFAZRESULT+CRLF+CRLF
Else
	cTexto	+=	Iif(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))+")"+CRLF
EndIf

DEFINE WIZARD oWizard;
	TITLE "Integração TSM Services - SOA";
	HEADER "Atenção";
	MESSAGE "Siga atentamente os passos para a transmissão do arquivo da nota fiscal eletrônica para o serviço de transmissão automática - TSM Services - SOA.";
	TEXT cTexto;
	NEXT {|| .T.};
	FINISH {||.T.}
		
CREATE PANEL oWizard  ;
	HEADER "Assistente de integração com o TSM Services - SOA";
	MESSAGE ""	;
	BACK {|| .T.} ;
	NEXT {|| TrfXML(cArquivo,cURLTSM,cURLTSS,@cResult)} ;
	PANEL

@ 50,05 MSGET oArq VAR cArquivo SIZE 210,13 PIXEL OF oWizard:oMPanel[2] COLOR RGB(103, 103, 103)
oArquivo	:=	TButton():New(50,230,"Selecione",oWizard:oMPanel[2],{||cArquivo:=cGetFile(cMaskFile,"Selecione o arquivo...",,"",.T.,GETF_LOCALFLOPPY+GETF_LOCALHARD),.T.},40,15,,,,.T.,.F.,,.T., ,, .F.) 
	
CREATE PANEL oWizard  ;
	HEADER "Assistente de integração com o TSM Services - SOA";
	MESSAGE "";
	BACK {|| .T.} ;
	FINISH {|| .T.} ;
	PANEL

@ 010,010 GET cResult MEMO SIZE 270, 115 READONLY PIXEL OF oWizard:oMPanel[3]

ACTIVATE WIZARD oWizard CENTERED

Return lRet

Static Function TrfXML(cArquivo,cURLTSM,cURLTSS,cResult)
Local	nTamanho	:=	0
Local	nHandle		:=	0
Local	cDrive		:=	""
Local	cPath		:=	""
Local	cNewFile	:=	""
Local	cExt		:=	""
Local 	cStartPath 	:= 	GetSrvProfString("StartPath","")
Local	lCopied		:=	.T.
Local	cXML		:=	""
Local	cID			:=	""

If !Empty(cArquivo)
	SplitPath(AllTrim(cArquivo),@cDrive,@cPath, @cNewFile,@cExt)
	
	cNewFile	:=	cNewFile+cExt
	
	If Empty(cDrive)
		lCopied := __CopyFile(cArquivo, cStartPath+cNewFile)
	Else
		lCopied := CpyT2S(cArquivo,cStartPath)
	EndIf
	
	If lCopied
		nHandle 	:= 	FOpen(cNewFile)
		nTamanho	:= 	Fseek(nHandle,0,FS_END)
		FSeek(nHandle,0,FS_SET)
		FRead(nHandle,@cXML,nTamanho)
		FClose(nHandle)
		If lCopied
			FErase(cNewFile)
		EndIf
		
		cId	:=	  StrZero(Val(SubStr(cXML,At("<SERIE>",Upper(cXML))+7,At("</SERIE>",Upper(cXML))-1)),3)
		cId	+=	  StrZero(Val(SubStr(cXML,At("<NNF>",Upper(cXML))+5,At("</NNF>",Upper(cXML))-1)),9)
		
		oWS := WSTSMNFE():New()
		oWS:cUSERTOKEN 				:= 	"TOTVS"
		oWS:_URL  			     	:= 	AllTrim(cURLTSM)+"/tsmnfe.apw"
		oWS:cURL      			 	:= 	AllTrim(cURLTSS)
		oWS:cCNPJ					:=	SM0->M0_CGC
		oWS:cCPF					:=	""
		oWS:cIE						:=	AllTrim(SM0->M0_INSC)
		oWS:cUF						:=	AllTrim(SM0->M0_ESTENT)
		oWS:oWSNFE					:=	WsClassNew("TSMNFE_NFE")
		oWS:OWSNFE:OWSNOTAS			:=	WsClassNew("TSMNFE_ARRAYOFNFES")
		oWS:OWSNFE:OWSNOTAS:OWSNFES	:=	{}
		
		aAdd(oWS:OWSNFE:OWSNOTAS:OWSNFES,WsClassNew("TSMNFE_NFES"))
		aTail(oWS:OWSNFE:OWSNOTAS:OWSNFES):cID	:=	cId
		aTail(oWS:OWSNFE:OWSNOTAS:OWSNFES):cXML	:=	cXML
		
		If oWS:TRANSMITENFE()
			cResult	:=	"Status das NF-e(s) processadas: "+CRLF+CRLF
			cResult	+=	"NFe: "+oWS:OWSTRANSMITENFERESULT:OWSNFESID[1]:cID+CRLF
			cResult	+=	"Status: "+oWS:OWSTRANSMITENFERESULT:OWSNFESID[1]:cMSG+CRLF
		Else
			cResult	:=	Iif(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))
		EndIf
	EndIf
Else
	cResult	:=	"O arquivo XML da NFe deve ser informado."
EndIf
Return .T. 