#INCLUDE "PROTHEUS.CH"
Function TSM_GERAXMLTS(oModel,oExeculte,cURL,cIdEnt,cNFe,cSerNFe,cNotaName)
Local oXMLBuild
Local cXML
Local nHandle                             
Local cErroSoap := ""
Local cNFMod	:= ""
Local cConvert    
Local cXMLPATH := GetSrvProfString("TSMDIRORI",Space(250))
Local cModo    := "2"                          
Local cMail    := ""
//oModel :=  oExeculte:BuildModel()

oXMLBuild := FWTotvsServicesXMLBuild():New(oModel,oExeculte)
cXML := oXMLBuild:MakeXML() 

If cModo=="1"
	cConvert := ConvertXML(cXML,cURL,cIdEnt,cSerNFe+cNFe)
Else 
	If TSM_XMLCONV(@cXML,cIdEnt,@cMail,,@cErroSoap,cNFMod,,cUrl)
		cConvert := cXML
	EndIf	
EndIf    

If !Empty(cErroSoap) 
	If MyAviso("Totvs Sped Manager","Existem itens inconsistentes."+CRLF+"Visualiza detalhes.",{"Sim","Não"}) == 1
		MyAviso("Totvs Sped Manager",cErroSoap,{"Ok"})
	EndIf
EndIf	

nHandle := FCreate("\nfe\totvLayout\" +cNotaName)
If nHandle > -1
	FWrite(nHandle,cXML)
	FClose(nHandle)	
Endif
If !Empty(cConvert)
	nHandle := FCreate(cXMLPATH+cNotaName)
	If nHandle > -1
		cConvert := StrTran(cConvert,'<?xml version="1.0" encoding="UTF-8"?>',"") 
		FWrite(nHandle,cConvert)
		FClose(nHandle)	
	Endif
Endif	

//ainfo := CFGAutInfo()
RETURN !Empty(cConvert)

Static Function ConvertXML(cXML,cURL,cIdEnt,cIdNfe)
Local oWS
Local cRetSchema                        
Local cConvert := ""
oWS:= WSNFeSBRA():New()
	oWS:cUSERTOKEN     := "TOTVS"
	oWS:cID_ENT        := cIdEnt
	oWs:oWsNFe:oWSNOTAS:=  NFeSBRA_ARRAYOFNFeS():New()
	aadd(oWs:oWsNFe:oWSNOTAS:oWSNFeS,NFeSBRA_NFeS():New())
	oWs:oWsNFe:oWSNOTAS:oWsNFes[1]:cID := cIdNfe
	oWs:oWsNFe:oWSNOTAS:oWsNFes[1]:cXML:= EncodeUtf8(cXML)
	oWS:_URL          := AllTrim(cURL)+"/NFeSBRA.apw"
	If !oWS:Schema()
		ConOut(cRetSchema	:=	IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)))
//		oWS:NfeSchema[1]:Mensagem 
		MsgStop("Existe um problema na digitação da nota, não será possísvel envia-la, volte e verifique se todos os campos foram informados corretamente, se o erro persistir entre em contato com o suporte.")  
		cConvert := ""
	Else                                          
	  If ValType(oWS:OWSSCHEMARESULT:OWSNFES4) == "A"
		  cConvert := 	  oWS:OWSSCHEMARESULT:OWSNFES4[1]:CXML
	  Else
		MsgStop(IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)))	  
	  Endif
	  //oWS:OWSSCHEMARESULT:OWSNFES4[1]:CXML		
	Endif
//ProcSchema(cURL,cIdEnt,cSerNFe+cNFe,2,cXML,@cRetSchema)


Return cConvert