#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"
#INCLUDE "ERROR.CH"

WSRESTFUL NfeParameters DESCRIPTION "Parâmetros da Nota Fiscal Eletrônica" PATH "/first/api/v1/NfeParameters" MODULE "004" 

WSDATA idUrlParam as string

WSMETHOD POST DESCRIPTION "Parâmetros da Nota Fiscal Eletrônica" PATH "";
		PRODUCES APPLICATION_JSON

WSMETHOD GET DESCRIPTION "Parâmetros da Nota Fiscal Eletrônica" PATH "";
		PRODUCES APPLICATION_JSON

END WSRESTFUL

WSMETHOD POST WSSERVICE NfeParameters

Return SmActionREST(self, "nfeParameters", {"SmNFEConfig", {1} }, .T.)

WSMETHOD GET WSSERVICE NfeParameters

Return SmActionREST(self, "nfeParameters", {"SmNFEConfig", {2} }, .F.)


Function SmNFEConfig(nType)
Local oDados     := SmRestContent()
Local lRet       := .T.

If nType == 1
	If !Empty(oDados[#"nfe"])
		lRet := SpedNFePar(1)
	EndIf
	
	If lRet .And. !Empty(oDados[#"nfse"])
		lRet := Fisa022(,,,4, 1)
	EndIf
Else
	lRet := SpedNFePar(2) //NFe
	lRet := Fisa022(, , , 4, 2) //NFSe
Endif

Return lRet

/*
{
  "nfe": {
    "environment": "2",
    "modality": "1",
    "version": "3.10",
    "CTeRequired": "9.99",
    "DPECRequired": "9.99"
  },
	nfse:{
			"environment" : "",
			"version" : "",
			"SIAFI" : "",
			"CNPJ" : "",
			"user" : "",
			"password" : "",
			"AEDFe" : "",
			"authenticationKey" : ""
	}
}

*/
