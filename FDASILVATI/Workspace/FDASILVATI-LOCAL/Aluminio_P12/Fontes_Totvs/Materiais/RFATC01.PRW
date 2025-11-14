// #########################################################################################
// Projeto: Saceem
// Modulo : SIGAFAT
// Fonte  : RFATC01
// ---------+-------------------+-----------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+-----------------------------------------------------------
// 25/04/14 | Rafael Yera Barchi| Consulta de status de documento fiscal via webservice.  
// ---------+-------------------+-----------------------------------------------------------

#INCLUDE 	"PROTHEUS.CH"
#INCLUDE 	"TOTVS.CH"

#DEFINE 	cEOL			Chr(13) + Chr(10)


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} RFATC01
Consulta de status de documento fiscal via webservice.

@author    Rafael Yera Barchi
@version   1.00
@since     25/04/2014

getEstadoComprobanteDGI(Texto rutEmisor,Entero idTipoComprobante, Texto
serie, Entero numeroComprobante);

Args:

- cRUTEmi: Registro Unico Tributario do Emissor
- nIdTipo: Id Tipo Documento
- cSerDoc: Serie do Documento
- nNumDoc: Numero do Documento
- nCall: Tipo da chamada (1= Sem interface, 2= Com interface)


Retorno: xRet

- cRet: String de retorno (nCall == 1)
	cCodRec + cMotivo + cDescri

- aRet: Array de retorno (nCall <> 1)
	aRet[1] => lRet: Indica se conseguiu executar a consulta
	aRet[2] => cCodRec: Código de recusa
	aRet[3] => cMotivo: Motivo da recusa
	aRet[4] => cDescri: Descrição

/*/
//------------------------------------------------------------------------------------------
User Function RFATC01(cRUTEmi, nIdTipo, cSerDoc, nNumDoc, nCall, lAuto)
	
	Local 	oWS3 		:= WSRondanet():New()
	Local	xRet		:= Nil
	Local 	cRet		:= ""
	Local 	aRet		:= {}
	Local 	cStatus		:= ""
	Local 	cMensagem	:= ""
	Local 	lAvisos		:= !IsBlind()
	Local	lRet		:= .F.
	Local	oRet		:= Nil
	Local	cCodRec		:= ""
	Local	cMotivo		:= ""
	Local	cDescri		:= ""
	Local	aParam		:= {}
	
	Private cPerg		:= PadR("RFATC01", 10)
	
	Default nCall		:= 1	
	Default lAuto		:= .F.
	
	
	If !Empty(cRUTEmi)
		AAdd(aParam, cRUTEmi)
		AAdd(aParam, nIdTipo)
		AAdd(aParam, cSerDoc)
		AAdd(aParam, nNumDoc)
	EndIf
	
	If Len(aParam) > 0
		mv_par06 := aParam[1]
		mv_par07 := aParam[2]
		mv_par08 := aParam[3]
		mv_par09 := aParam[4]
	Else
		ValidPerg()
		If !Pergunte(cPerg, .T.)
			Return ""
		EndIf
	EndIf
	
	
	_cRUTEmi := AllTrim(mv_par06)
	_nIdTipo := mv_par07
	_cSerDoc := AllTrim(mv_par08)
	_nNumDoc := mv_par09
    
	
	oWS3:_URL          := GetNewPar("MV_IPWSRON","")
	oWS3:cArg0         := _cRUTEmi
	oWS3:nArg1         := _nIdTipo
	oWS3:cArg2         := _cSerDoc
	oWS3:nArg3         := _nNumDoc
  	//	oWS3:creturn       := ""
	//	oWS3:narg4         := 0
  	//	oWS3:narg5         := 0
    
    
    // Testa no novo WSDL (WS3)
	If oWS3:getEstadoComprobanteDGI()//(cRUTEmi, nIdTipo, cSerDoc, nNumDoc)
		lRet	:= .T.
		oRet	:= oWS3:cReturn
	Else
		lRet	:= .F.
  		cSvcError 	:= GetWSCError()
	  	If Left(cSvcError, 9) == "WSCERR048"
	   		cSoapFCode 	:= AllTrim(SubStr(GetWSCError(3), 1, At(":", GetWSCError(3)) - 1))
   			cSoapFDescr := AllTrim(SubStr(GetWSCError(3), At(":", GetWSCError(3)) + 1, Len(GetWSCError(3))))
	   		cMensagem 	:= Time() + " - Erro na consulta (WS3 - Método getEstadoComprobanteDGI:" + cSoapFDescr + " -> " + cSoapFCode
	  	Else
	   		cMensagem := Time() + " - " + "Sem comunicação com o webservice 2: " + If(oWS3:_URL <> Nil, oWS3:_URL, "")
  		EndIf
	  	If lAvisos .And. !lAuto
	  		Aviso("TOTVS", cMensagem, {"OK"}, 3)
	  	Else
	  		ConOut(cMensagem)
	  	EndIf
	EndIf
	
    If oRet <> Nil    	
    	cCodRec := oRet:_RETURN[1]:TEXT
    	cMotivo := oRet:_RETURN[2]:TEXT
    	cDescri := oRet:_RETURN[3]:TEXT    	
    Else
    	If !lAvisos .And. !lAuto
	    	MsgAlert("Não foi possível realizar a consulta (WS3)! ")
	    Else
	    	ConOut("Não foi possível realizar a consulta (WS3)! ")
	    EndIf
    EndIf    
    
    If nCall == 1
    	cRet := cCodRec + " / " + cMotivo + " / " + cDescri
    	xRet := cRet
    Else
	    AAdd(aRet, lRet) 
	    AAdd(aRet, cCodRec)
	    AAdd(aRet, cMotivo)
	    AAdd(aRet, cDescri)	    
	    xRet := {}
	    xRet := AClone(aRet)	    
    EndIf
	
Return xRet



//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ValidPerg
Rotina para criação de perguntas.

@author    Rafael Yera Barchi
@version   1.xx
@since     29/04/2014
/*/
//------------------------------------------------------------------------------------------
Static Function ValidPerg()
	
	//--< Variáveis >-----------------------------------------------------------------------
	Local aAreaX1 := GetArea()
	
	
	//--< Procedimentos >-------------------------------------------------------------------
	PutSX1(cPerg, "06", "RUT Emissor?"         	, "RUT Emissor?"	, "RUT Emissor?"	, "mv_ch6"	, "C", TamSX3("A2_CGC")[1]	, 0, 1, "G", "", ""	, "", "", "mv_par06", ""			, "", "", "", ""			, "", "", "", "", "", "", "", "", "", ""		, "", {}, {}, {})
	PutSX1(cPerg, "07", "Id Tipo Doc.?"        	, "Id Tipo Doc.?"	, "Id Tipo Doc.?"	, "mv_ch7"	, "N", 05					, 0, 1, "G", "", ""	, "", "", "mv_par07", ""			, "", "", "", ""			, "", "", "", "", "", "", "", "", "", ""		, "", {}, {}, {})
	PutSX1(cPerg, "08", "Serie Doc.?"          	, "Serie Doc.?"		, "Serie Doc.?"		, "mv_ch8"	, "C", 03					, 0, 1, "G", "", ""	, "", "", "mv_par08", ""			, "", "", "", ""			, "", "", "", "", "", "", "", "", "", ""		, "", {}, {}, {})
	PutSX1(cPerg, "09", "Numero Doc.?"       	, "Numero Doc.?"	, "Numero Doc.?"	, "mv_ch9"	, "N", 15					, 0, 1, "G", "", ""	, "", "", "mv_par09", ""			, "", "", "", ""			, "", "", "", "", "", "", "", "", "", ""		, "", {}, {}, {})
	
	RestArea(aAreaX1)
	
Return
