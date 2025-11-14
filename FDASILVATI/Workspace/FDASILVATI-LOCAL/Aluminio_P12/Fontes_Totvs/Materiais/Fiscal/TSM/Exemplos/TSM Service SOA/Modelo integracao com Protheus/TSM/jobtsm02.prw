//Ponto de entrada da rotina exportacao - TSMJOBEXP
User Function JOBTSM02
Local	lProcess	:=	PARAMIXB[1]
Local	aResult		:=	PARAMIXB[2]
Local	cCNPJEnt	:=	PARAMIXB[3]
Local	oWs			:=	Nil
Local	cURLPRT		:=	"http://localhost:8112/p10/SEFAZ_PROTHEUS_TSMSOA.APW"
Local	nX			:=	0
Local	lFim		:=	.F.

If lProcess .And. Len(aResult)>0

	oWS := WSSEFAZ_PROTHEUS_TSMSOA():New()
	oWS:_URL					:=	cURLPRT
	oWS:oWSNFE					:=	WsClassNew("SEFAZ_PROTHEUS_TSMSOA_NFEX")
	oWS:oWSNFE:oWSNFE  			:=	WsClassNew("SEFAZ_PROTHEUS_TSMSOA_ARRAYOFNFEX1")
	oWS:oWSNFE:oWSNFE:oWSNFEX1	:=	{}	
	
	For nX := 1 To Len(aResult)
		cID			:=	cCNPJEnt+"_"+AllTrim(aResult[nX,1])		
		cXML		:=	EncodeUTF8(AllTrim(aResult[nX,2]))

		aAdd(oWS:oWSNFE:oWSNFE:oWSNFEX1,WsClassNew("SEFAZ_PROTHEUS_TSMSOA_NFEX1"))
		aTail(oWS:oWSNFE:oWSNFE:oWSNFEX1):cIDNFE	:=	cID
		aTail(oWS:oWSNFE:oWSNFE:oWSNFEX1):cXML		:=	cXML
		lFim	:=	Len(aResult)==Len(oWS:oWSNFE:oWSNFE:oWSNFEX1) 
		             
		//Efetuo o processamento a cada 50 notas ou o tamanho total passado.
		If Len(oWS:oWSNFE:oWSNFE:oWSNFEX1)>=50 .Or. lFim
			
			//WebService criado no protheus(SEFAZ_PROTHEUS_TSMSOA.PRW) para integrar com este servico.
			If oWS:RECEPCAOTSM_SOA()
				If lFim
					oWS := WSSEFAZ_PROTHEUS_TSMSOA():New()
					oWS:_URL					:=	cURLPRT
					oWS:oWSNFE					:=	WsClassNew("SEFAZ_PROTHEUS_TSMSOA_NFEX")
					oWS:oWSNFE:oWSNFE  			:=	WsClassNew("SEFAZ_PROTHEUS_TSMSOA_ARRAYOFNFEX1")
					oWS:oWSNFE:oWSNFE:oWSNFEX1	:=	{}
				EndIf
				ConOut("JOB.EXP.XML(PE) - Retorno realizado com sucesso para 'Client'.")
			Else
				ConOut("JOB.EXP.XML(PE) - "+IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)))
			EndIf
		EndIf
	Next nX
EndIf
Return .t.