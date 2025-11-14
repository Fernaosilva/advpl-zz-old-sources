#include 'protheus.ch'
#include 'totvs.ch'
#include 'parmtype.ch'
#INCLUDE "SPEDNFE.ch"
#INCLUDE "Fisa022.ch"
#DEFINE UID	"TSSCONFIG"

//-------------------------------------------------------------------
/*/{Protheus.doc} getCfgEntidadeHash
Retorna uma chave gerada a partir de dados da entidade.

@param 		cTextoAdicional	- Texto adicional para ser acrescentado no Hash
@return	cHash				- MD5 dos dados da Entidade

@author  Ricardo Pierini
@since   18/03/2018
@version 12

/*/
//-------------------------------------------------------------------
function getHashCfgEntidade(cTextoAdicional)
Local 		cHash				:= ""
default 	cTextoAdicional	:= ""

lUsaGesEmp	:= iif(findFunction("FWFilialName") .And. findFunction("FWSizeFilial") .And. FWSizeFilial() > 2,.T.,.F.)

cHash		:= "TOTVS"
cHash		+= iiF(SM0->M0_TPINSC==2 .Or. empty(SM0->M0_TPINSC),SM0->M0_CGC,"")
cHash		+= iiF(SM0->M0_TPINSC==3,SM0->M0_CGC,"")
cHash		+= AllTrim(SM0->M0_INSC)
cHash		+= AllTrim(SM0->M0_INSCM)
cHash		+= AllTrim(SM0->M0_NOMECOM)
cHash		+= iif(lUsaGesEmp,FWFilialName(),Alltrim(SM0->M0_NOME))
cHash		+= AllTrim(FisGetEnd(SM0->M0_ENDENT)[1])
cHash		+= AllTrim(FisGetEnd(SM0->M0_ENDENT)[3])
cHash		+= AllTrim(FisGetEnd(SM0->M0_ENDENT)[4])
cHash		+= AllTrim(SM0->M0_ESTENT)
cHash		+= AllTrim(SM0->M0_CEPENT)
cHash		+= AllTrim(SM0->M0_CODMUN)
cHash		+= "1058"
cHash		+= AllTrim(SM0->M0_BAIRENT)
cHash		+= AllTrim(SM0->M0_CIDENT)
cHash		+= str(FisGetTel(SM0->M0_TEL)[2],3)
cHash		+= AllTrim(Str(FisGetTel(SM0->M0_TEL)[3],15))
cHash		+= AllTrim(Str(FisGetTel(SM0->M0_FAX)[3],15))
cHash		+= UsrRetMail(RetCodUsr())
cHash		+= AllTrim(SM0->M0_NIRE)
cHash		+= Alltrim(SM0->M0_CODIGO) + alltrim(SM0->M0_CODFIL)
cHash		+= cTextoAdicional

cHash := MD5( cHash, 2 )

return cHash

//-------------------------------------------------------------------
/*/{Protheus.doc} getCfgEntidade
Retorno o codigo da Entidade no TSS.

@param cError	- Mensagem de Retorno em caso de falha na requisição

@return	Entidade	-	Codigo da Entidade

@author  Renato Nagib
@since   17/08/2015
@version 12

/*/
//--------------------------------------------------------------------
function getCfgEntidade(cError)

	local aArea 		:= {}
	local cIdEnt	 	:= ""
	local cURL			:= ""
	local lUsaGesEmp	:= .F.
	local lEnvCodEmp	:= .F.
	local oWS			:= nil
	local cHash		:= ""
	local cLastHash	:= ""
	Local lRetHash 	:= .F.
	Local lRetLstHash := .F.

	default cError		 := ""

	varSetUID(UID, .T.)

	cUrl := alltrim( if( FunName() == "LOJA701" .and. !Empty( getNewPar("MV_NFCEURL","")), PadR(GetNewPar("MV_NFCEURL","http://"),250),padR(getNewPar("MV_SPEDURL","http://"),250 )) )
	cHash := getHashCfgEntidade(cUrl)

	if( type( "oSigamatX" ) == "U" )
		lRetHash 		:= varGetXD(UID, cHash, @cIdEnt )
		lRetLstHash	:= varGetXD(UID, "TSSLastHash", @cLastHash)
		if(  !lRetHash .or. cHash <> cLastHash)

			aArea 	:= getArea()
			lEnvCodEmp	:= getNewPar("MV_ENVCDGE",.F.)
			lUsaGesEmp	:= iif(findFunction("FWFilialName") .And. findFunction("FWSizeFilial") .And. FWSizeFilial() > 2,.T.,.F.)

			oWS := WsSPedAdm():New()

			oWS:cUSERTOKEN				:= "TOTVS"
			oWS:oWSEMPRESA:cCNPJ		:= iiF(SM0->M0_TPINSC==2 .Or. empty(SM0->M0_TPINSC),SM0->M0_CGC,"")
			oWS:oWSEMPRESA:cCPF			:= iiF(SM0->M0_TPINSC==3,SM0->M0_CGC,"")
			oWS:oWSEMPRESA:cIE			:= AllTrim(SM0->M0_INSC)
			oWS:oWSEMPRESA:cIM			:= AllTrim(SM0->M0_INSCM)
			oWS:oWSEMPRESA:cNOME			:= AllTrim(SM0->M0_NOMECOM)
			oWS:oWSEMPRESA:cFANTASIA	:= iif(lUsaGesEmp,FWFilialName(),Alltrim(SM0->M0_NOME))
			oWS:oWSEMPRESA:cENDERECO		:= AllTrim(FisGetEnd(SM0->M0_ENDENT)[1])
			oWS:oWSEMPRESA:cNUM			:= AllTrim(FisGetEnd(SM0->M0_ENDENT)[3])
			oWS:oWSEMPRESA:cCOMPL		:= AllTrim(FisGetEnd(SM0->M0_ENDENT)[4])
			oWS:oWSEMPRESA:cUF			:= AllTrim(SM0->M0_ESTENT)
			oWS:oWSEMPRESA:cCEP			:= AllTrim(SM0->M0_CEPENT)
			oWS:oWSEMPRESA:cCOD_MUN		:= AllTrim(SM0->M0_CODMUN)
			oWS:oWSEMPRESA:cCOD_PAIS	:= "1058"
			oWS:oWSEMPRESA:cBAIRRO		:= AllTrim(SM0->M0_BAIRENT)
			oWS:oWSEMPRESA:cMUN			:= AllTrim(SM0->M0_CIDENT)
			oWS:oWSEMPRESA:cCEP_CP		:= nil
			oWS:oWSEMPRESA:cCP			:= nil
			oWS:oWSEMPRESA:cDDD			:= str(FisGetTel(SM0->M0_TEL)[2],3)
			oWS:oWSEMPRESA:cFONE		:= AllTrim(Str(FisGetTel(SM0->M0_TEL)[3],15))
			oWS:oWSEMPRESA:cFAX			:= AllTrim(Str(FisGetTel(SM0->M0_FAX)[3],15))
			oWS:oWSEMPRESA:cEMAIL		:= UsrRetMail(RetCodUsr())
			oWS:oWSEMPRESA:cNIRE			:= AllTrim(SM0->M0_NIRE)
			oWS:oWSEMPRESA:dDTRE		:= SM0->M0_DTRE
			oWS:oWSEMPRESA:cNIT			:= iif(SM0->M0_TPINSC==1,SM0->M0_CGC,"")
			oWS:oWSEMPRESA:cINDSITESP	:= ""
			oWS:oWSEMPRESA:cID_MATRIZ	:= ""

			if(lUsaGesEmp .And. lEnvCodEmp )
				oWS:oWSEMPRESA:CIDEMPRESA:= FwGrpCompany()+FwCodFil()

			endif

			oWS:oWSOUTRASINSCRICOES:oWSInscricao := SPEDADM_ARRAYOFSPED_GENERICSTRUCT():New()
			oWS:_URL := AllTrim(cURL)+"/SPEDADM.apw"

			if( oWs:ADMEMPRESAS() )
				cIdEnt  := oWs:cADMEMPRESASRESULT

				varSetXD(UID, cHash, cIdEnt )
				varSetXD(UID, "TSSLastHash", cHash)
			else
				cError := iif( empty(GetWscError(3)), getWscError(1), getWscError(3) )

			endif

			freeObj(oWs)
			oWs := nil

			restArea(aArea)
			aSize(aArea,0)
			aArea := nil

		endif
	else
		/*Customização para Princesa dos Campos NFS-e Curitiba - NÃO DIVULGAR E NÃO UTILIZAR EM OUTRO CLIENTE*/
		if(  !varGetXD(UID, alltrim(oSigamatX:M0_CGC) + alltrim(oSigamatX:M0_INSC) + alltrim(oSigamatX:M0_ESTENT) + alltrim(oSigamatX:M0_CODIGO) + alltrim(oSigamatX:M0_CODFIL) + cUrl, @cIdEnt ) )

			aArea 	:= getArea()
			lEnvCodEmp	:= getNewPar("MV_ENVCDGE",.F.)
			lUsaGesEmp	:= iif(findFunction("FWFilialName") .And. findFunction("FWSizeFilial") .And. FWSizeFilial() > 2,.T.,.F.)

			oWS := WsSPedAdm():New()

			oWS:cUSERTOKEN				:= "TOTVS"
			oWS:oWSEMPRESA:cCNPJ		:= iiF(oSigamatX:M0_TPINSC==2 .Or. empty(oSigamatX:M0_TPINSC),oSigamatX:M0_CGC,"")
			oWS:oWSEMPRESA:cCPF			:= iiF(oSigamatX:M0_TPINSC==3,oSigamatX:M0_CGC,"")
			oWS:oWSEMPRESA:cIE			:= AllTrim(oSigamatX:M0_INSC)
			oWS:oWSEMPRESA:cIM			:= AllTrim(oSigamatX:M0_INSCM)
			oWS:oWSEMPRESA:cNOME			:= AllTrim(oSigamatX:M0_NOMECOM)
			oWS:oWSEMPRESA:cFANTASIA	:= iif(lUsaGesEmp,FWFilialName(),Alltrim(oSigamatX:M0_NOME))
			oWS:oWSEMPRESA:cENDERECO		:= AllTrim(FisGetEnd(oSigamatX:M0_ENDENT)[1])
			oWS:oWSEMPRESA:cNUM			:= AllTrim(FisGetEnd(oSigamatX:M0_ENDENT)[3])
			oWS:oWSEMPRESA:cCOMPL		:= AllTrim(FisGetEnd(oSigamatX:M0_ENDENT)[4])
			oWS:oWSEMPRESA:cUF			:= AllTrim(oSigamatX:M0_ESTENT)
			oWS:oWSEMPRESA:cCEP			:= AllTrim(oSigamatX:M0_CEPENT)
			oWS:oWSEMPRESA:cCOD_MUN		:= AllTrim(oSigamatX:M0_CODMUN)
			oWS:oWSEMPRESA:cCOD_PAIS	:= "1058"
			oWS:oWSEMPRESA:cBAIRRO		:= AllTrim(oSigamatX:M0_BAIRENT)
			oWS:oWSEMPRESA:cMUN			:= AllTrim(oSigamatX:M0_CIDENT)
			oWS:oWSEMPRESA:cCEP_CP		:= nil
			oWS:oWSEMPRESA:cCP			:= nil
			oWS:oWSEMPRESA:cDDD			:= str(FisGetTel(oSigamatX:M0_TEL)[2],3)
			oWS:oWSEMPRESA:cFONE		:= AllTrim(Str(FisGetTel(oSigamatX:M0_TEL)[3],15))
			oWS:oWSEMPRESA:cFAX			:= AllTrim(Str(FisGetTel(oSigamatX:M0_FAX)[3],15))
			oWS:oWSEMPRESA:cEMAIL		:= UsrRetMail(RetCodUsr())
			oWS:oWSEMPRESA:cNIRE			:= AllTrim(oSigamatX:M0_NIRE)
			oWS:oWSEMPRESA:dDTRE		:= oSigamatX:M0_DTRE
			oWS:oWSEMPRESA:cNIT			:= iif(oSigamatX:M0_TPINSC==1,oSigamatX:M0_CGC,"")
			oWS:oWSEMPRESA:cINDSITESP	:= ""
			oWS:oWSEMPRESA:cID_MATRIZ	:= ""

			if(lUsaGesEmp .And. lEnvCodEmp )
				oWS:oWSEMPRESA:CIDEMPRESA:= FwGrpCompany()+FwCodFil()

			endif

			oWS:oWSOUTRASINSCRICOES:oWSInscricao := SPEDADM_ARRAYOFSPED_GENERICSTRUCT():New()
			oWS:_URL := AllTrim(cURL)+"/SPEDADM.apw"

			if( oWs:ADMEMPRESAS() )
				cIdEnt  := oWs:cADMEMPRESASRESULT

				varSetXD(UID, alltrim(oSigamatX:M0_CGC) + alltrim(oSigamatX:M0_INSC) + alltrim(oSigamatX:M0_ESTENT) + alltrim(oSigamatX:M0_CODIGO) + alltrim(oSigamatX:M0_CODFIL) + cUrl, cIdEnt )
			else
				cError := iif( empty(GetWscError(3)), getWscError(1), getWscError(3) )

			endif

			freeObj(oWs)
			oWs := nil

			restArea(aArea)
			aSize(aArea,0)
			aArea := nil

		endif
	endIf

Return cIdEnt

//-------------------------------------------------------------------
/*/{Protheus.doc} getCfgAmbiente
Retorna o Ambiente configurado no TSS.

@param	cError		-	Mensagem de Retorno em caso de falha na requisição
@param	cIdEnt		-	Id da Entidade no TSS
@param	cModelo		-	Modelo do Documento
@param	cAmbiente	-	Ambiente a ser configurado(default=0)

@return	cAmbiente  	-	Ambiente configurado


@author  Renato Nagib
@since   17/08/2015
@version 12

/*/
//-------------------------------------------------------------------
function getCfgAmbiente(cError, cIdEnt, cModelo, cAmbiente)

	local cIdEmp	:= ""
	local cURL		:= ""
	local cValConfig:= ""
	local oWS		:= nil

	default cError		:= ""
	default cIdEnt		:= getCfgEntidade(@cError)
	default cModelo		:= "55"
	default cAmbiente	:= "0"

	cUrl := alltrim( if( FunName() == "LOJA701" .and. !Empty( getNewPar("MV_NFCEURL","")), PadR(GetNewPar("MV_NFCEURL","http://"),250),padR(getNewPar("MV_SPEDURL","http://"),250 )) )

	cIdEmp 		:= "AMBIENTE:" + cIdEnt + cModelo + cUrl

	cValConfig := cAmbiente

	varSetUID(UID, .T.)

	if(  !empty(cIdEnt) .and. ( !varGetXD(UID, cIdEmp, @cAmbiente ) .or. cValConfig <> "0"  ) )

		oWS := WsSpedCfgNFe():New()
		oWS:_URL       	:= AllTrim(cURL)+"/SPEDCFGNFe.apw"
		oWS:cUSERTOKEN 	:= "TOTVS"
		oWS:cID_ENT    	:= cIdEnt
		oWS:nAmbiente  	:= val(cValConfig)
		oWS:cModelo		:= cModelo

		If ( execWSRet( oWS, "CFGAMBIENTE") )

			cAmbiente 	:= oWS:cCfgAmbienteResult

			varSetXD(UID, cIdEmp, cAmbiente)


		Else
			cError 		:= (IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)))

		EndIf

		freeObj(oWS)
		oWS := nil

	endif

return cAmbiente

//-------------------------------------------------------------------
/*/{Protheus.doc} getCfgModalidade
Retorna a Modalidade configurada no TSS.

@param	cIdEnt		-	Id da Entidade no TSS
@param	cModelo		-	Modelo do Documento
@param	cError		-	Mensagem de Retorno em caso de falha na requisição
@param	cModalidade	-	Modalidade  a ser configurada(default=0)

@return	cModalidade	-	Modalidade configurada


@author  Renato Nagib
@since   17/08/2015
@version 12

/*/
//-------------------------------------------------------------------
function getCfgModalidade(cError, cIdEnt, cModelo, cModalidade, lGetTSS)

	local cIdEmp		:= ""
	local cURL			:= ""
	local oWS			:= nil
	local cValConfig	:= ""

	default cError	:= ""
	default cIdEnt	:= getCfgEntidade(@cError)
	default cModelo	:= "55"
	default cModalidade	:= "0"
    default lGetTSS     := .F.

	cUrl := alltrim( if( FunName() == "LOJA701" .and. !Empty( getNewPar("MV_NFCEURL","")), PadR(GetNewPar("MV_NFCEURL","http://"),250),padR(getNewPar("MV_SPEDURL","http://"),250 )) )

	cIdEmp := "MODALIDADE:" + cIdEnt + cModelo + cUrl

	cValConfig := substr(cModalidade,1,1)

	varSetUID(UID, .T.)

	if( !empty(cIdEnt) .and. ( !varGetXD(UID, cIdEmp, @cModalidade) .or. cValConfig >= "0"  .or. lGetTSS) )

		oWS := WsSpedCfgNFe():New()
		oWS:_URL       	:= AllTrim(cURL)+"/SPEDCFGNFe.apw"
		oWS:cUSERTOKEN 	:= "TOTVS"
		oWS:cID_ENT    	:= cIdEnt
		oWS:nModalidade	:= val(cValConfig)
		oWs:cModelo	   	:= cModelo

		lOk 		   	:= execWSRet( oWS, "CFGModalidade" )

		if (lOk)
			cModalidade	:= oWS:cCfgModalidadeResult
			varSetXD(UID, cIdEmp, cModalidade)

		else
			cError := iif( empty(getWscError(3)), getWscError(1), getWscError(3) )

		endIf

		freeObj(oWS)
		oWS := nil

	endif

return cModalidade


//-------------------------------------------------------------------
/*/{Protheus.doc} getVersaoTSS
Retorna a Versao de Release do TSS.

@param cError	- Mensagem de Retorno em caso de falha na requisição

@return	cVersaoTSS	-	Versao do release do TSS


@author  Renato Nagib
@since   17/08/2015
@version 12

/*/
//-------------------------------------------------------------------
function getVersaoTSS(cError)

	local cURL			:= ""
	local cVersaoTSS	:= ""
	local oWS			:= nil

	default cError := ""

	cUrl := alltrim( if( FunName() == "LOJA701" .and. !Empty( getNewPar("MV_NFCEURL","")), PadR(GetNewPar("MV_NFCEURL","http://"),250),padR(getNewPar("MV_SPEDURL","http://"),250 )) )

	varSetUID(UID, .T.)

	if(  !varGetXD(UID, "VERSAOTSS" + cUrl, @cVersaoTSS) )

		oWS := WsSpedCfgNFe():New()
		oWS:_URL       	:= AllTrim(cURL)+"/SPEDCFGNFe.apw"
		oWS:cUSERTOKEN 	:= "TOTVS"

		lOk 		   	:= execWSRet( oWS, "CFGTSSVersao" )

		if (lOk)
			cVersaoTSS := oWS:cCfgTssVersaoResult
			varSetXD(UID, "VERSAOTSS" + cUrl, cVersaoTSS )


		else
			cError := iif( empty(getWscError(3)), getWscError(1), getWscError(3) )

		endIf

		freeObj(oWS)
		oWS := nil

	endif

return cVersaoTSS

//-------------------------------------------------------------------
/*/{Protheus.doc} getCfgVersao
Retorno a Versao configurada no TSS de acordo com o Modelo.

@param	cError		-	Mensagem de Retorno em caso de falha na requisição
@param	cIdEnt		-	Id da Entidade no TSS
@param	cModelo		-	Modelo do Documento
@param	cVersao	-	Versao a ser configurada(default=0.00)


@return	cVersao	-	Versao configurada


@author  Renato Nagib
@since   17/08/2015
@version 12

/*/
//-------------------------------------------------------------------
function getCfgVersao(cError, cIdEnt, cModelo, cVersao )


	local cIdEmp		:= ""
	local cURL			:= ""
	local cMetodo		:= ""
	local cValConfig	:= ""
	local oWS			:= nil

	default cError	:= ""
	default cIdEnt	:= getCfgEntidade(@cError)
	default cModelo := "55"
	default cVersao	:= "0.00"

	cUrl := alltrim( if( FunName() == "LOJA701" .and. !Empty( getNewPar("MV_NFCEURL","")), PadR(GetNewPar("MV_NFCEURL","http://"),250),padR(getNewPar("MV_SPEDURL","http://"),250 )) )

	cIdEmp := "VERSAO:" + cIdEnt + cModelo + cUrl

	cValConfig := cVersao

	varSetUID(UID, .T.)


	if( !empty(cIdEnt) .and. (!varGetXD(UID, cIdEmp, @cVersao) .or. cValConfig <> "0.00") )


		cMetodo := iif( cModelo $ "57-67", "CFGVersaoCTe", "CFGVersao")

		oWS := WsSpedCfgNFe():New()
		oWS:cUSERTOKEN	:= "TOTVS"
		oWS:cID_ENT		:= cIdEnt
		oWS:cVersao		:= cValConfig
		if cModelo <> "57"
			oWS:cModelo	:= cModelo
		EndIf
		oWS:_URL		:= AllTrim(cURL)+"/SPEDCFGNFe.apw"


		if( execWSRet(oWs, cMetodo) )
			cVersao	:= iif( cMetodo == "CFGVersaoCTe", oWS:cCfgVersaoCTeResult, oWS:cCfgVersaoResult )
			varSetXD(UID, cIdEmp, iif(cValConfig <> "0.00",cValConfig,cVersao))

		else
			cError	:= iif( empty( getWscError(3)), getWscError(1), getWscError(3) )
			cVersao := ""

		endif

		freeObj(oWS)
		oWS := nil

	endif

return cVersao

//-------------------------------------------------------------------
/*/{Protheus.doc} getCfgVerDpec
Retorna a Versao Dpec da Nfe

@param	cError		-	Mensagem de Retorno em caso de falha na requisição
@param	cIdEnt		-	Id da Entidade no TSS
@param	cVersaoDpec	-	Versao Dpec a ser Configurada(default=0.00)

@return	cVersaoDpec	-	Versao Dpec Configurada


@author  Renato Nagib
@since   17/08/2015
@version 12

/*/
//-------------------------------------------------------------------
function getCfgVerDpec(cError, cIdEnt, cVersaoDpec)

	local cIdEmp		:= ""
	local cURL			:= ""
	local cValConfig	:= ""
	local oWS			:= nil

	default cError		:= ""
	default cIdEnt		:= getCfgEntidade(@cError)
	default cVersaoDpec	:= "0.00"

	cUrl := alltrim( if( FunName() == "LOJA701" .and. !Empty( getNewPar("MV_NFCEURL","")), PadR(GetNewPar("MV_NFCEURL","http://"),250),padR(getNewPar("MV_SPEDURL","http://"),250 )) )

	varSetUID(UID, .T.)

	cIdEmp := "CFGVersaoDpec:" + cIdEnt + cUrl

	cValConfig := cVersaoDpec

	if( !empty(cIdEnt) .and. ( !varGetXD(UID, cIdEmp, @cVersaoDpec) .or. cValConfig <> "0.00" ) )

		oWS := WsSpedCfgNFe():New()
		oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
		oWS:cUSERTOKEN := "TOTVS"
		oWS:cID_ENT    := cIdEnt
		oWS:cVersao    := cValConfig

		if( execWSRet(oWs, "CFGVersaoDpec") )

			cVersaoDpec	   := oWS:cCfgVersaoDpecResult

			varSetXD(UID, cIdEmp, cValConfig)

		else
			cError		:= iif( empty( getWscError(3)), getWscError(1), getWscError(3) )
			cVersaoDpec := ""

		endif

		freeObj(oWS)
		oWS := nil

	endif

return cVersaoDpec

//-------------------------------------------------------------------
/*/{Protheus.doc} getCfgEpecCte
Configura o Epec do CTe

@param	cError			-	Mensagem de Retorno em caso de falha na requisição
@param	cIdEnt			-	Id da Entidade no TSS
@param	cVERSAOGERALEPEC-	Versão Geral do Epec
@param	cVERSAOEVENEPEC	-	Versão do Evento Epec
@param	VERSAOGERALCANC	-	Versão geral do Cancelamento
@param	cVERSAOEVENCANC	-	Versão do Evento de cancelamento
@param	cVERSAOGERALCCE	-	Versão geral da Carta de correção
@param	cVERSAOEVENCCE	-	Versão do Evento de carta de orreção
@param	cVERSAOGERALMULT-	Versão geral do Multimodal
@param	cVERSAOEVENMULT	-	Versao do Evento MultiModal
@param	nSEQLOTEEPEC	-	Sequencia do Lote Epec
@param	lCTECANCEVENTO	-	Cancelamento por Evento

@return	aConfig			Configurações
 						aConfig[1]	- Cancelamento por Evento
 						aConfig[2]	- Sequencia do Lote Epec
 						aConfig[3]	- Versão do Evento de cancelamento
 						aConfig[4]	- Versão do Evento de carta de orreção
 						aConfig[5]	- Versão do Evento Epec
 						aConfig[6]	- Versao do Evento MultiModal
 						aConfig[7]	- Versão geral do Cancelamento
 						aConfig[8]	- Versão geral da Carta de correção
 						aConfig[9]	- Versão Geral do Epec
 						aConfig[10]	- Versão geral do Multimodal


@author  Renato Nagib
@since   17/08/2015
@version 12

/*/
//-------------------------------------------------------------------
function getCfgEpecCte(cError, cIdEnt, cVerGerEpec, cVerEvEpec, cVerGerCanc, cVerEVCanc, cVerGerCCE, cVerEVCCE, cVerGerMult, cVerEVMult, nSeqLoteEpec, cHRVeraoCTe, cHRCTe, cVerGerDesac, cVerEVDesac)

	local aConfig		:= array(15)
	local aParam		:= {}
	local cIdEmp		:= ""
	local cURL			:= ""
	local lRet			:= .F.
	local lConfig		:= .F.
	local nX			:= 0
	local oWS			:= nil

	default cError		:= ""
	default cIdEnt		:= getCfgEntidade(@cError)


	default cVerEVCanc	:= "3.00"
	default cVerGerCCE	:= "3.00"
	default cVerEVCCE		:= "3.00"
	default cVerGerDesac	:= "3.00"
	default cVerEVDesac	:= "3.00"
	default cVerGerCanc	:= "3.00"
	default cVerGerEpec	:= "3.00"
	default cVerEvEpec	:= "3.00"

	default cVerGerMult	:= ""
	default cVerEVMult 	:= ""
	default nSeqLoteEpec := 0
	default cHRVeraoCTe	:= "0"
	default cHRCTe		:= "0"

	cUrl := alltrim( if( FunName() == "LOJA701" .and. !Empty( getNewPar("MV_NFCEURL","")), PadR(GetNewPar("MV_NFCEURL","http://"),250),padR(getNewPar("MV_SPEDURL","http://"),250 )) )

	aParam := {	cVERGEREPEC, cVerEvEpec, cVerGerCanc, cVerEVCanc, cVerGerCCE,;
				cVerEVCCE, cVerGerMult, cVerEVMult, nSeqLoteEpec, .T., cHRCTe, cHRVeraoCTe, cVerGerDesac, cVerEVDesac }


	varSetUID(UID, .T.)

	cIdEmp := "CFGEPECCTE:" + cIdEnt + cUrl

	if !Empty(aParam[11])
		if(Valtype(aParam[11]) == "C")
			aParam[11] := Substr((aParam[11]),1,1)
		else
			aParam[11] := Alltrim(Str(aParam[11]))
		endif
	endif
	if( !empty(cIdEnt))

		if(  !varGetAD(UID, cIdEmp, @aConfig) )
			lConfig := .T.
		else
			for nX := 1 to len(aParam)

				if(!empty(aParam[nX]) .And. aParam[nX] <> aConfig[nX])
					lConfig := .T.
					exit
				endif
			next
		endif
	endif

	If Empty(cHRCTe) .And. Len(aConfig) > 0
		cHRCTe := Substr(AllTrim(aConfig[11]),1, 1)
	ElseIf Len(aConfig) = 0
		cHRCTe := "0"
	EndIf

	If Empty(cHRVeraoCTe) .And. Len(aConfig) > 0
		cHRVeraoCTe := Substr(AllTrim(aConfig[12]),1,1)
	ElseIf Len(aConfig) = 0
		cHRVeraoCTe := "0"
	EndIf
	if(lConfig)

		oWS := WsSpedCfgNFe():New()
		oWS:_URL       		 	:= AllTrim(cURL)+"/SPEDCFGNFe.apw"
		oWS:cUSERTOKEN 		 	:= "TOTVS"
		oWS:cID_ENT    		 	:= cIdEnt
		oWS:cVERSAOGERALEPEC		:= cVERGEREPEC
		oWS:cVERSAOEVENEPEC		:= cVerEvEpec
		oWS:cVERSAOGERALCANC		:= cVerGerCanc
		oWS:cVERSAOEVENCANC		:= cVerEVCanc
		oWS:cVERSAOGERALCCE		:= cVerGerCCE
		oWS:cVERSAOEVENCCE		:= cVerEVCCE
		oWS:cVERSAOGERALMULT		:= cVerGerMult
		oWS:cVERSAOEVENMULT		:= cVerEVMult
		oWS:nSEQLOTEEPEC			:= nSeqLoteEpec
		oWS:lCTECANCEVENTO		:= .T.
		oWS:cHORAVERAOCTE			:= Substr(AllTrim(cHRVeraoCTe), 1, 1)
		If Valtype(cHRCTe) == "N"
			cHRCTe := "0"
		EndIf
		oWS:cHORARIOCTE			:= Substr(AllTrim(cHRCTe),1, 1)
		oWS:cVERSAOGERALDESAC	:= cVerGerDesac
		oWS:cVERSAOEVENDESAC 	:= cVerEVDesac

		lRet := execWSRet(oWs, "CFGEpecCte")

		if( lRet )

			aSize(aConfig, 0 )
			aConfig := nil
			aConfig := {}

			aadd(aConfig, oWS:oWSCFGEPECCTERESULT:cVERSAOGERALEPEC	)
			aadd(aConfig, oWS:oWSCFGEPECCTERESULT:cVERSAOEVENEPEC	)
			aadd(aConfig, oWS:oWSCFGEPECCTERESULT:cVERSAOGERALCANC	)
			aadd(aConfig, oWS:oWSCFGEPECCTERESULT:cVERSAOEVENCANC	)
			aadd(aConfig, oWS:oWSCFGEPECCTERESULT:cVERSAOGERALCCE	)
			aadd(aConfig, oWS:oWSCFGEPECCTERESULT:cVERSAOEVENCCE	)
			aadd(aConfig, oWS:oWSCFGEPECCTERESULT:cVERSAOGERALMULT	)
			aadd(aConfig, oWS:oWSCFGEPECCTERESULT:cVERSAOEVENMULT	)
			aadd(aConfig, oWS:oWSCFGEPECCTERESULT:nSEQLOTEEPEC		)
			aadd(aConfig, if( substr(oWS:oWSCFGEPECCTERESULT:cCTECANCEVENTO, 1, 1) == "0", .F., .T.) )
			aadd(aConfig, oWS:oWSCFGEPECCTERESULT:cHORARIOCTE		)
			aadd(aConfig, oWS:oWSCFGEPECCTERESULT:cHORAVERAOCTE		)
			aadd(aConfig, oWS:oWSCFGEPECCTERESULT:cVERSAOGERALDESAC	)
			aadd(aConfig, oWS:oWSCFGEPECCTERESULT:cVERSAOEVENDESAC 	)

			varSetAD(UID, cIdEmp, aConfig)

		else
			cError	:= iif( empty( getWscError(3)), getWscError(1), getWscError(3) )

		endif

		freeObj(oWS)
		oWS := nil

	endif

return aConfig


//-------------------------------------------------------------------
/*/{Protheus.doc} setCfgparamSped
Retorna a Versao Epec do CTe

@param	cIdEnt	-	Id da Entidade no TSS
@param	cError	-	Mensagem de Retorno em caso de falha na requisição

@return	cCFGResult	-	Status da configuracao


@author  Renato Nagib
@since   17/08/2015
@version 12

/*/
//-------------------------------------------------------------------
function setCfgparamSped(cError, cIdEnt, nAMBIENTE,nMODALIDADE, cVERSAONFE,cVERSAONSE,;
							cVERSAODPEC,cVERSAOCTE, cNFEDISTRDANFE,cNFEENVEPEC,cModelo)

	local aCFGResult:= {}
	local aParam	:= {}
	local cIdEmp	:= ""
	local cConteudo	:= ""
	local cUSACOLAB		:= Upper(GetNewPar("MV_SPEDCOL","N"))//Usa TC 1.0 S ou N
	local cUSERNEOG 		:= GetNewPar("MV_USERCOL","") //Usuario TC 1.0
	local cPASSWORD 		:= GetNewPar("MV_PASSCOL","") //Senha TC 1.0
	local cCONFALL 		:= GetNewPar("MV_CONFALL","S")//Confirma recebimento de documentos TC 1.0
	local cDOCSCOL		:= GetNewPar("MV_DOCSCOL","")//Configura tipo de documento via TC 1.0
	local nAMBNFECOLAB	:= GetNewPar("MV_AMBICOL",2)//Configura ambiente NFE do documento via TC 1.0
	local nAMBCTECOLAB	:= GetNewPar("MV_AMBCTEC",2)//Configura ambiente CTE do documento via TC 1.0
	local nNUMRETNF		:= GetNewPar("MV_NRETCOL",10)//Configura o tamanho do lote recebimento via TC 1.0
	local lNFECANCEVENTO	:= GetNewPar("MV_NFECAEV",.T.)
	Local nAmbCTeC		:= Iif(!Empty(nAMBCTECOLAB),nAMBCTECOLAB,2)
	Local nAmbNFeC		:= Iif(!Empty(nAMBNFECOLAB),nAMBNFECOLAB,2)
	local nX			:= 0
	local oWS		:= nil
	local lConfig			:= .F.

	default cError			:= ""
	default cIdEnt		 	:= getCfgEntidade(@cError)
	default nAMBIENTE			:= val(substr(getCfgAmbiente(@cError, cIdEnt, cModelo,),1,1))
	default nMODALIDADE		:= val(substr(getCfgModalidade(@cError, cIdEnt, cModelo,nMODALIDADE),1,1))
	default cVERSAONFE		:= getCfgVersao(@cError, cIdEnt, "55", "0.00")
	default cVERSAOCTE		:= getCfgVersao(@cError, cIdEnt, "57", "0.00")
	default cVERSAONSE		:= iif (Upper (cUSACOLAB) $ "S" .And. Upper(cDOCSCOL) $ "0|3","1.00","")
	default cVERSAODPEC		:= iif (!Empty (cVERSAODPEC),getCfgVerDpec(@cError, cIdEnt, "0.00"),"1.01")
	default cNFEDISTRDANFE	:= " "
	default cNFEENVEPEC		:= "1"
	default cModelo         	:= "55"

	aadd(aParam, cUSACOLAB		)
	aadd(aParam, nNUMRETNF		)
	aadd(aParam, nAMBIENTE		)
	aadd(aParam, nMODALIDADE	)
	aadd(aParam, cVERSAONFE		)
	aadd(aParam, cVERSAONSE		)
	aadd(aParam, cVERSAODPEC	)
	aadd(aParam, cVERSAOCTE		)
	aadd(aParam, cUSERNEOG		)
	aadd(aParam, cPASSWORD 		)
	aadd(aParam, cCONFALL 		)
	aadd(aParam, cDOCSCOL		)
	aadd(aParam, nAMBNFECOLAB	)
	aadd(aParam, nAMBCTECOLAB	)
	aadd(aParam, lNFECANCEVENTO	)
	aadd(aParam, cNFEDISTRDANFE	)
	aadd(aParam, cNFEENVEPEC	)

	cUrl := alltrim( if( FunName() == "LOJA701" .and. !Empty( getNewPar("MV_NFCEURL","")), PadR(GetNewPar("MV_NFCEURL","http://"),250),padR(getNewPar("MV_SPEDURL","http://"),250 )) )

	varSetUID(UID, .T.)

	cIdEmp:= "CFGPARAMSPED:" + cIdEnt + cUrl

	if( !empty(cIdEnt))
		if(  !varGetAD(UID, cIdEmp, @aCFGResult) )
			lConfig := .T.
		else
			for nX := 1 to len(aParam)

				if(!empty(aParam[nX]) .and. aParam[nX] <> aCFGResult[nX])
					lConfig := .T.
					exit

				endif

			next

		endif

	endif

	if (lConfig)

		oWS := WsSpedCfgNFe():New()

		oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
		oWS:cUSERTOKEN := "TOTVS"
		oWS:cID_ENT    := cIdEnt

		oWS:cUSACOLAB  		:= cUSACOLAB
		oWS:nNUMRETNF  		:= nNUMRETNF
		oWS:nAMBIENTE  		:= nAMBIENTE
		oWS:nMODALIDADE		:= nMODALIDADE
		oWS:cVERSAONFE 		:= cVERSAONFE
		oWS:cVERSAONSE 		:= cVERSAONSE
		oWS:cVERSAODPEC		:= cVERSAODPEC
		oWS:cVERSAOCTE		:= cVERSAOCTE
		oWS:cUSERNEOG		:= cUSERNEOG
		oWS:cPASSWORD		:= cPASSWORD
		oWS:cCONFALL   		:= cCONFALL
		if(!empty(cNFEDISTRDANFE))
			oWS:cNFEDISTRDANFE	:= cNFEDISTRDANFE
		endif


		if( getVersaoTSS() >= "1.43" )

			if("1" $ Upper(cDOCSCOL) )//1–Emissão de NF-e;
				cConteudo += "1"

			endif

			if( "2" $ Upper(cDOCSCOL) )//2–Emissão de CT-e;
				cConteudo += "2"

			endif

			if( "3" $ Upper(cDOCSCOL) )//3–Emissão de NFS-e;
				cConteudo += "3"

			endif

			if( "5" $ Upper(cDOCSCOL) )//5-Carta de correção;
				cConteudo += "5"
			endif
			if( "6" $ Upper(cDOCSCOL) )//6–MD-e;
				cConteudo += "6"
			endif
			if( "7" $ Upper(cDOCSCOL) )//7–MDF-e;
				cConteudo += "7"
			endif
			if( "4" $ Upper(cDOCSCOL) )//4-Nenhum;
				cConteudo := "4"

			endif

			if("0" $ Upper(cDOCSCOL) )//0–Todos;
				cConteudo := "0"

			endif

			//-- Cancelamento por Evento
			if (getVersaoTSS() >= "2.15" )
				oWS:lNFeCancEvento := GetNewPar("MV_NFECAEV",.T.)

			endif

			oWS:cDOCSCOL	:= cConteudo
			oWS:nAMBNFECOLAB:= IIF(nAmbNFeC >= 1 .And. nAmbNFeC <=2,nAmbNFeC,2)
			oWS:nAMBCTECOLAB:= IIF(nAmbCTeC >= 1 .And. nAmbCTeC <=2,nAmbCTeC,2)

		endif

			oWS:cNFEENVEPEC := "1"


		lRet:= execWSRet(oWs, "CFGPARAMSPED")

		if(lRet)
			aCFGResult := aClone(aParam)

			varSetAD(UID, cIdEmp, aCFGResult)


		else
			cError := iif( empty(GetWscError(3)), getWscError(1), getWscError(3) )
		endif

		freeObj(oWS)
		oWS	:= nil

	endif

return aCFGResult


//-------------------------------------------------------------------
/*/{Protheus.doc} isCFGReady
Verifica se ha certificado configurado

@param	cIdEnt		-	Id da entidade no TSS
@param	cError	-	Mensagem de Retorno em caso de falha na requisição

@return	lRet		-	Status da configuração


@author  Renato Nagib
@since   17/08/2015
@version 12

/*/
//-------------------------------------------------------------------

function isCFGReady(cIdEnt, cError)

	local cIdEmp	:= ""
	local cURL		:= ""
	local cRet		:= ""
	local lRet		:= .F.
	local oWS		:= nil

	default cError := ""
	default cIdEnt := getCfgEntidade(@cError)

	cUrl := alltrim( if( FunName() == "LOJA701" .and. !Empty( getNewPar("MV_NFCEURL","")), PadR(GetNewPar("MV_NFCEURL","http://"),250),padR(getNewPar("MV_SPEDURL","http://"),250 )) )

	varSetUID(UID, .T.)

	cIdEmp := "CFGReady:" + cIdEnt + cUrl

	if (!empty(cIdEnt) .and. !varGetXD(UID, cIdEmp, @cRet) )

		oWS := WsSpedCfgNFe():New()
		oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
		oWs:cUserToken := "TOTVS"
		oWs:cID_ENT    := cIdEnt
		oWS:_URL := AllTrim(cURL)+"/SPEDCFGNFe.apw"

		if( oWs:CFGReady() )
			lRet := .T.

			varSetXD(UID, cIdEmp, cRet)

		else
			cError := iif(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))

		endif

		freeObj(oWS)
		oWS := nil

	else
		lRet := .T.

	endif

return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} isValidCert
Verifica validade dos certificados da Entidade

@param	cIdEnt		-	Id da entidade no TSS
@param	cError		-	Mensagem de Error em caso de falha na requisição

@return	lRet		-	Status de validade do certificado


@author  Renato Nagib
@since   17/08/2015
@version 12

/*/
//-------------------------------------------------------------------
function isValidCert(cIdEnt, cError)

	local cIdEmp:= ""
	local cURL	:= ""
	local cRet	:= ""
	local lRet	:= .T.
	local nX
	local oWS	:= nil

	default cError := ""
	default cIdEnt := getCfgEntidade(@cError)

	cUrl := alltrim( if( FunName() == "LOJA701" .and. !Empty( getNewPar("MV_NFCEURL","")), PadR(GetNewPar("MV_NFCEURL","http://"),250),padR(getNewPar("MV_SPEDURL","http://"),250 )) )

	varSetUID(UID, .T.)

	cIdEmp := "CFGStatusCertificate:" + cIdEnt + cUrl

	if(  !empty(cIdEnt) .and. !varGetXD(UID, cIdEmp, @cRet) )

		oWS := WsSpedCfgNFe():New()
		oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
		oWs:cUserToken := "TOTVS"
		oWs:cID_ENT    := cIdEnt
		oWS:_URL := AllTrim(cURL)+"/SPEDCFGNFe.apw"

		if oWs:CFGStatusCertificate()
			if len(oWs:oWSCFGSTATUSCERTIFICATERESULT:OWSDIGITALCERTIFICATE) > 0

				for nX := 1 To Len(oWs:oWSCFGSTATUSCERTIFICATERESULT:OWSDIGITALCERTIFICATE)

					if oWs:oWSCFGSTATUSCERTIFICATERESULT:OWSDIGITALCERTIFICATE[nX]:DVALIDTO-30 <= Date()
						if oWs:oWSCFGSTATUSCERTIFICATERESULT:OWSDIGITALCERTIFICATE[nX]:DVALIDTO < Date()
							lRet := .F.
						else
							aviso("SPED",STR0127+Dtoc(oWs:oWSCFGSTATUSCERTIFICATERESULT:OWSDIGITALCERTIFICATE[nX]:DVALIDTO),{STR0114},3) //"O certificado digital irá vencer em: "
						endif
					endif
				Next nX
			endif
		endif

		freeObj(oWS)
		oWS := nil

		if(lRet)
			varSetXD(UID, cIdEmp, cRet)

		endif

	endif

return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} isConnTSS
Verifica se esta concetado com o TSS


@param	cError		-	Mensagem de Error em caso de falha na requisição

@return	lRet		-	Status da conexão

@author  Renato Nagib
@since   17/08/2015
@version 12

/*/
//-------------------------------------------------------------------
function isConnTSS(cError)

	local aConn	:= { seconds(), date() }
	local cURL := ""
	local lRet := .T.
	local oWS := nil

	cUrl := alltrim( if( FunName() == "LOJA701" .and. !Empty( getNewPar("MV_NFCEURL","")), PadR(GetNewPar("MV_NFCEURL","http://"),250),padR(getNewPar("MV_SPEDURL","http://"),250 )) )

	varSetUID(UID, .T.)

	if(  !varGetAD(UID, "CFGCONNECT" + cUrl, @aConn) .or. ( seconds() - aConn[1] )  > 10 .or. date() > aConn[2] )

		oWs := WsSpedCfgNFe():New()
		oWs:cUserToken	:= "TOTVS"
		oWS:_URL 		:= AllTrim(cURL)+"/SPEDCFGNFe.apw"

		if( !execWSRet(oWs, "CFGCONNECT") )
			cError := IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))
			lRet := .F.

		else

			aConn := array(2)
			aConn[1] := seconds()
			aConn[2] := date()

			varSetAD(UID, "CFGCONNECT" + cUrl, aConn)

			aSize(aConn, 0)
			aConn := nil

		endIf

		freeObj(oWS)
		oWS := nil

	endif

return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} checkActiveEnt
Verifica se esta concetado com o TSS

@param	cIdEnt		-	Id da entidade no TSS
@param	cError		-	Mensagem de Error em caso de falha na requisição

@return	lRet		-	Status de ativação da Entidade

@author  Renato Nagib
@since   17/08/2015
@version 12

/*/
//-------------------------------------------------------------------
function checkActiveEnt(cIdEnt, cError)

	local cIdEmp	:= ""
	local cEntAtiv	:= ""
	local cURL		:= ""
	local lRet		:= .T.
	local oWS		:= nil

	default cError := ""
	default cIdEnt := getCfgEntidade(@cError)

	cUrl := alltrim( if( FunName() == "LOJA701" .and. !Empty( getNewPar("MV_NFCEURL","")), PadR(GetNewPar("MV_NFCEURL","http://"),250),padR(getNewPar("MV_SPEDURL","http://"),250 )) )

	varSetUID(UID, .T.)

	cIdEmp := "ENTIDADEATIVA:" + cIdEnt + cUrl

	if(  !varGetXD(UID, cIdEmp, @cEntAtiv) .or. cEntAtiv <> allTrim( getNewPar("MV_SPEDENT","S") ) )

		oWS:= WSSPEDADM()		:New()
		oWS:_URL := AllTrim(cURL)+"/SPEDADM.apw"
		oWS:cUSERTOKEN			:= "TOTVS"
		oWS:cID_ENT				:= cIdEnt
		oWS:nOpc    			:= Iif(cEntAtiv=="N",2,1)

		lRet:= oWs:ENTIDADEATIVA()

		if(lRet)
			cEntAtiv := oWS:cENTIDADEATIVARESULT

			varSetXD(UID, cIdEmp, cEntAtiv)

		else
			cError := iif( empty(GetWscError(3)), getWscError(1), getWscError(3) )
		endif

	endif

return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} getcfgContigencia
Verifica se esta concetado com o TSS

@param	cError		-	Mensagem de Error em caso de falha na requisição
@param	cIdEnt		-	Id da entidade no TSS
@param 	cModelo		-	Modelo do documento
@param 	cCont		-	Código da contingência a configurar(default=0)


@return	cCont		-	Código da contingência configurada

@author  Renato Nagib
@since   17/08/2015
@version 12

/*/
//-------------------------------------------------------------------
function getcfgContigencia(cError, cIdEnt, cModelo, cCont)

	local cIdEmp	:= ""
	local cValConfig:= ""
	local oWS		:= ""

	default cError	:= ""
	default cIdEnt	:= getCfgEntidade(@cError)
	default cModelo	:= "55"
	default cCont	:= "0"

	cUrl := alltrim( if( FunName() == "LOJA701" .and. !Empty( getNewPar("MV_NFCEURL","")), PadR(GetNewPar("MV_NFCEURL","http://"),250),padR(getNewPar("MV_SPEDURL","http://"),250 )) )

	varSetUID(UID, .T.)

	cIdEmp := "CfgAutoOffLine:" + cIdEnt + cModelo + cUrl

	cValConfig := cCont

	if( (!empty(cIdEnt) .and. (!varGetXD( UID, cIdEmp, @cCont) .or. cValConfig <> "0" ) ) )

		oWs := WsSpedCfgNFe():New()
		oWS:_URL       		:= AllTrim(cURL)+"/SPEDCFGNFe.apw"
		oWS:cUSERTOKEN 		:= "TOTVS"
		oWS:cID_ENT    		:= cIdEnt
		oWS:nContingencia	:= val(cValConfig)

	 	oWS:cModelo			:= cModelo

		if( oWS:CfgAutoOffLine() )
			cCont := oWS:cCfgAutoOffLineResult

			varSetXD( UID, cIdEmp, cCont)
		else
			cError := iif( empty(GetWscError(3)), getWscError(1), getWscError(3) )
		endif

	endif

return cCont

//-------------------------------------------------------------------
/*/{Protheus.doc} getCfgEspera
Verifica o Tempo de Espera

@param	cError		-	Mensagem de Error em caso de falha na requisição
@param	cIdEnt		-	Id da entidade no TSS
@param	nTempo		-	Tempo de espera a Configurar(default=0)

@return	nTempo		-	Tempo de Espera configurado

@author  Renato Nagib
@since   17/08/2015
@version 12

/*/
//-------------------------------------------------------------------
function getCfgEspera(cError, cIdEnt, nTempo)

	local cIdEmp	:= ""
	local nValConfig:= 0
	local oWS		:= ""

	default cError := ""
	default cIdEnt := getCfgEntidade(@cError)
	default nTempo := 0

	cUrl := alltrim( if( FunName() == "LOJA701" .and. !Empty( getNewPar("MV_NFCEURL","")), PadR(GetNewPar("MV_NFCEURL","http://"),250),padR(getNewPar("MV_SPEDURL","http://"),250 )) )

	varSetUID(UID, .T.)

	cIdEmp := "CFGTempoEspera:" + cIdEnt + cUrl

	nValConfig := nTempo

	if(  !empty(cIdEnt) .and. (!varGetXD( UID, cIdEmp, @nTempo) .or. nValConfig <> 0) )

		oWs := WsSpedCfgNFe():New()
		oWS:cUSERTOKEN  := "TOTVS"
		oWS:cID_ENT     := cIdEnt
		oWS:nTempoEspera:=  nValConfig
		oWS:_URL        := AllTrim(cURL)+"/SPEDCFGNFe.apw"

		if( oWS:CFGTempoEspera() )
			nTempo := oWS:nCfgTempoEsperaResult

			varSetXD( UID, cIdEmp, nTempo)

		else
			cError := iif( empty(GetWscError(3)), getWscError(1), getWscError(3) )
		endif

		freeObj(oWS)
		oWS := nil

	endif

return nTempo

//-------------------------------------------------------------------
/*/{Protheus.doc} getCfgCCe
Retorna configuração da CCe

@param	cIdEnt		-	Id da entidade no TSS
@param	cError		-	Mensagem de Error em caso de falha na requisição

@return	lRet		-	Status da conexão

@author  Renato Nagib
@since   17/08/2015
@version 12

/*/
//-------------------------------------------------------------------
function getCfgCCe(cError, cIdEnt, nAmbCCE, cVerCCeLayout, cVerLayCCeEven, cVerCCeEven, cVerCCe, cHRVeraoCCe, cHRCCe, nSeqLoteCCe, ;
					cVerEpp, cVerEppVen ,cVerEppLEve , cVerEppLay,lEpp)


	local aConfig		:= array(8)
	local cIdEmp		:= ""
	local cURL			:= ""
	local lRet			:= .F.
	local oWS			:= nil

	default cError 			:= ""
	default cIdEnt			:= getCfgEntidade(@cError)
	default nAmbCCE	:= 0
	default cVerCCeLayout	:= "1.00"
	default cVerLayCCeEven	:= "1.00"
	default cVerCCeEven		:= "1.00"
	default cVerCCe			:= "1.00"
	default cHRVeraoCCe	:= "2-Nao"
	default cHRCCe		:= "2-Brasilia"
	default nSeqLoteCCe		:= 1
	default cVerEpp			:= "1.00"
	default cVerEppVen		:= "1.00"
	default cVerEppLEve		:= "1.00"
	default cVerEppLay		:= "1.00"
	Default lEpp	:= .F.

	cUrl := alltrim( if( FunName() == "LOJA701" .and. !Empty( getNewPar("MV_NFCEURL","")), PadR(GetNewPar("MV_NFCEURL","http://"),250),padR(getNewPar("MV_SPEDURL","http://"),250 )) )

	varSetUID(UID, .T.)

	cIdEmp := "CfgCCe:" + cIdEnt + cUrl

	if( !empty(cIdEnt) .and. (!varGetAD(UID, cIdEmp, @aConfig) .or. nAmbCCE > 0 ) )

		oWS := WsSpedCfgNFe():New()
		oWS:_URL       		:= AllTrim(cURL)+"/SPEDCFGNFe.apw"
		oWS:cUSERTOKEN 		:= "TOTVS"
		oWS:cID_ENT    		:= cIdEnt
		oWS:nAMBIENTECCE	:= nAmbCCE
		oWS:cVERCCELAYOUT	:= cVerCCeLayout
		oWS:cVERCCELAYEVEN	:= cVerLayCCeEven
		oWS:cVERCCEEVEN		:= cVerCCeEven
		oWS:cVERCCE			:= cVerCCe
		oWS:cHORAVERAOCCE	:= cHRVeraoCCe
		oWS:cHORARIOCCE		:= cHRCCe
		oWS:nSEQLOTECCE		:= nSeqLoteCCe

		If lEpp
			oWS:cVEREPP            := cVerEpp
			oWS:cVEREPPEVEN        := cVerEppVen
			oWS:cVEREPPLAYEVEN     := cVerEppLEve
			oWS:cVEREPPLAYOUT      := cVerEppLay
		EndIF


		lRet := execWSRet(oWs, "CfgCCe")

		if( lRet )

			aSize(aConfig, 0)
			aConfig := nil
			aConfig := {}

			aadd(aConfig, oWS:oWsCfgCCeResult:cAmbiente		)
			aadd(aConfig, oWS:oWsCfgCCeResult:cHORARIOCCE	)
			aadd(aConfig, oWS:oWsCfgCCeResult:cHORAVERAOCCE	)
			aadd(aConfig, oWS:oWsCfgCCeResult:nSEQLOTECCE	)
			aadd(aConfig, oWS:oWsCfgCCeResult:cVERCCE		)
			aadd(aConfig, oWS:oWsCfgCCeResult:cVERCCEEVEN	)
			aadd(aConfig, oWS:oWsCfgCCeResult:cVERCCELAYEVEN)
			aadd(aConfig, oWS:oWsCfgCCeResult:cVERCCELAYOUT	)


			varSetAD(UID, cIdEmp, aConfig)

		else
			cError	:= iif( empty( getWscError(3)), getWscError(1), getWscError(3) )

		endif

		freeObj(oWS)
		oWS := nil

	endif

return aConfig

//-------------------------------------------------------------------
/*/{Protheus.doc} setCfgAmbNFSe
Realiza a configuração dos parametros da NFSe

@param	cIdEnt		-	Id da entidade no TSS
@param	nAmbNFSe	-	Ambiente da NFSe
@param	nModNFSe	-	Mod NFSe
@param	cVersaoNFSe	-	Versao da NFSe
@param	cCodSiafi	-	Codigo Siafi
@param	nCNPJ		-	CNPJ
@param	cUser		-	Codigo do usuario
@param	cPSW		-	Senha do Usuario
@param	cAutorizacao-	Codigo de autorização
@param	cChaveAutent-	Codigo de autenticação
@param	cError		-	Mensagem de Error em caso de falha na requisição

@return	cResult		-	Status da configuração

@author  Renato Nagib
@since   27/08/2015
@version 12

/*/
//-------------------------------------------------------------------
function setCfgAmbNFSe(nAmbNFSe, cModNFSe, cVersaoNFSe, cCodSiafi, nCNPJ, cUser, cPSW, cAutorizacao, cChaveAutent, cError)

	local aConfig	:= {}
	local aParam	:= {}
	local cUserToken:= "TOTVS"
	local cIdEnt	:= ""
	local cCodMun	:= if( type( "oSigamatX" ) == "U",SM0->M0_CODMUN,oSigamatX:M0_CODMUN )
	local cUso		:= "NFSE"
	local cMaxLote	:= GetNewPar("MV_MAXLOTE","1")//Por padrão, o sistema utiliza 1 para MV_MAXLOTE no TSS
	local cEnvSinc	:= GetNewPar("MV_ENVSINC","N")
 	local cURL		:= ""
 	local cResult	:= ""
	local nY		:= 0
	local oWS		:= nil

	default nAmbNFSe		:=  2
	default cModNFSe		:=  "0"
	default cVersaoNFSe		:= "1   "
	default cCodSiafi		:= ""
	default nCNPJ			:= 0
	default cUser			:= ""
	default cPSW			:= ""
	default cAutorizacao	:= ""
	default cChaveAutent	:= ""
	default cError 			:= ""

	cURL = Padr(GetNewPar("MV_SPEDURL","http://localhost:8080"),250)

	varSetUID(UID, .T.)


	cIdEnt := getCfgEntidade(@cError)

	cIdEmp := "CFGambNFSE001" + cIdEnt + cUrl

	aadd(aParam, nAmbNFSe)
	aadd(aParam, cModNFSe)
	aadd(aParam, cVersaoNFSe)
	aadd(aParam, cCodSiafi)
	aadd(aParam, cUso)
	aadd(aParam, cMaxLote)
	aadd(aParam, nCNPJ)
	aadd(aParam, cEnvSinc)
	aadd(aParam, cUSer)
	aadd(aParam, cPSW)
	aadd(aParam, cAutorizacao)
	aadd(aParam, cChaveAutent)


	if( !empty(cIdEnt) .and. (!varGetAD(UID, cIdEmp, @aConfig)  .or. aScan(aParam, {|x| nY++, x <> aConfig[nY]}) > 0 ) )

		cURL := AllTrim(cURL)+"/NFSE001.apw"

		oWS							:= WsNFSE001():New()
		oWS:_URL					:= cURL
		oWS:cUSERTOKEN			:= cUserToken
		oWS:cID_ENT				:= cIdEnt
		oWS:nAmbienteNFSe			:= nAmbNFSe
		oWS:nModNFSE				:= Val(cModNFSE)
		oWS:cVersaoNFSe			:= cVersaoNFSe
		oWS:cCODMUN				:= cCodMun
		oWS:cCodSIAFI				:= cCodSiafi
		oWS:cUso					:= cUSO
		oWS:cMaxLote				:= cMaxLote

		if(getVersaoTSS() > "1.22")
			oWS:nCNPJAut 				:= nCNPJ
		endif

		oWS:cEnvSinc				:= cEnvSinc

		if(getVersaoTSS() >= "2.01")
			oWS:cLogin					:= cUser
			oWS:cPass					:= cPSW
		endif

		if(getVersaoTSS() >= "2.09")
			oWS:cAUTORIZACAO			:= cAutorizacao
		endif

		if(getVersaoTSS() >= "2.19")
			oWS:cChaveAutenticacao	:= cChaveAutent
		endif

		if( execWSRet( oWS ,"CFGambNFSE001" ) )
			cResult := oWS:cCFGAMBNFSE001RESULT
			aSize(aConfig, 0)
			aConfig := nil
			aConfig := {}

			aConfig := aClone(aParam)

			varSetAD(UID, cIdEmp, aConfig)

		else
			cError := iif( empty(GetWscError(3)), getWscError(1), getWscError(3) )
		endif

		freeObj(oWS)
		oWS := nil

	endif

return cResult

//-------------------------------------------------------------------
/*/{Protheus.doc} checkCfgNFSe
Verifica configurações da NFSe

@param	cError		-	Mensagem de Error em caso de falha na requisição

@return	lOk		-	Status da configuração

@author  Renato Nagib
@since   27/08/2015
@version 12

/*/
//-------------------------------------------------------------------
function checkCfgNFSe(cError)

	local cIdEnt 	:= ""
	local cConfig	:= ""
	local cURL		:= ""
	local cIdEmp 	:= ""
	local cCodMun	:= if( type( "oSigamatX" ) == "U",SM0->M0_CODMUN,oSigamatX:M0_CODMUN )
	local lOk	:= .T.
	local oWS		:= nil

	default cError:= ""

	cURL = Padr(GetNewPar("MV_SPEDURL","http://localhost:8080"),250)

	cIdEnt := getCfgEntidade(@cError)

	cIdEmp := "CFGREADYX" + cIdEnt + cUrl

	varSetUID(UID, .T.)

	if( !empty(cIdEnt) .and. !varGetXD(UID, cIdEmp, @cConfig) )


		cURL := AllTrim(cURL)+"/NFSE001.apw"

		oWS						:= WsNFSE001():New()
		oWS:_URL				:= cURL
		oWS:cUSERTOKEN			:= "TOTVS"
		oWS:cID_ENT				:= cIdEnt
		oWS:cCODMUN				:= cCodMun

		if( execWSRet( oWS ,"CFGREADYX" ) )

			varSetXD(UID, cIdEmp, cConfig)

		else
			lOk := .F.
			cError := iif( empty(GetWscError(3)), getWscError(1), getWscError(3) )

		endif

		freeObj(oWS)
		oWS := nil

	endif

return lOk

//-------------------------------------------------------------------
/*/{Protheus.doc} getMunSiafi
Retorna o codigo Siafi do Municipio

@param	cError		-	Mensagem de Error em caso de falha na requisição

@return	aSiafi		-	Info Siafi
						aSiafi[1] Codigo Siafi
						aSiafi[2] Codigo do Srviço
@author  Renato Nagib
@since   27/08/2015
@version 12

/*/
//-------------------------------------------------------------------
function getInfoSiafi(cError)

	local aSiafi	:= {}
	local cIdEnt 	:= ""
	local cURL		:= ""
	local cIdEmp := ""
	local cCodMun	:= if( type( "oSigamatX" ) == "U",SM0->M0_CODMUN,oSigamatX:M0_CODMUN )
	local lOk	:= .F.
	local oWS		:= nil

	default cError:= ""

	cURL = Padr(GetNewPar("MV_SPEDURL","http://localhost:8080"),250)

	cIdEnt := getCfgEntidade(@cError)

	cIdEmp := "GetMunSiaf" + cIdEnt	+ cUrl

	varSetUID(UID, .T.)

	if( !empty(cIdEnt) .and. !varGetAD(UID, cIdEmp, @aSiafi) )

		cURL := AllTrim(cURL)+"/NFSE001.apw"

		oWS							:= WsNFSE001():New()
		oWS:_URL					:= cURL
		oWS:cUSERTOKEN			:= "TOTVS"
		oWS:cID_ENT				:= cIdEnt
		oWS:cCODMUN				:= cCodMun

		if( execWSRet( oWS ,"GetMunSiaf" ) )

			lOk := .T.

			aSiafi := {oWS:OWSGETMUNSIAFRESULT:CCODSIAF, oWS:OWSGETMUNSIAFRESULT:CCODSERV }

			varSetAD(UID, cIdEmp, aSiafi)

		else
			cError	:= iif( empty( getWscError(3)), getWscError(1), getWscError(3) )

		endif

		freeObj(oWS)
		oWS := nil

	endif

return aSiafi

//-------------------------------------------------------------------
/*/{Protheus.doc} getMunServ
Retorna os codigos dos Municipios de acordo com o modelo

@param	cError		-	Mensagem de Error em caso de falha na requisição

@return	cMunServ	-	Lista dos Municipios

@author  Renato Nagib
@since   27/08/2015
@version 12

/*/
//-------------------------------------------------------------------
function getMunServ(cError, cServico)

	local cURL		:= ""
	local cMunServ	:= ""
	local cIdEmp	:= ""
	local oWS		:= nil

	default cError		:= ""
	default cServico	:= ""

	cURL = Padr(GetNewPar("MV_SPEDURL","http://localhost:8080"),250)

	cIdEmp := "RETMUNSERV" + cIdEnt	+ cServico + cUrl

	varSetUID(UID, .T.)

	if( !empty(cIdEnt) .and. !varGetXD(UID, cIdEmp, @cMunServ) )


		cURL := AllTrim(cURL)+"/NFSE001.apw"

		oWS				:= WsNFSE001():New()
		oWS:_URL		:= cURL
		oWS:cUSERTOKEN	:= "TOTVS"
		oWS:cCSERVICO	:= cServico

		if( execWSRet( oWS ,"RETMUNSERV" ) )

			cMunServ := oWS:cRETMUNSERVRESULT

			varSetXD(UID, cIdEmp, cMunServ)

		else
			cError := iif( empty(GetWscError(3)), getWscError(1), getWscError(3) )
		endif

		freeObj(oWS)
		oWS := nil

	endif

return cMunServ

//-------------------------------------------------------------------
/*/{Protheus.doc} getMunCanc
Retorna os codigos dos Municipios que atendem à serviço de cancelamento

@param	cError		-	Mensagem de Error em caso de falha na requisição

@return	cMunServ	-	Lista dos Municipios

@author  Renato Nagib
@since   27/08/2015
@version 12

/*/
//-------------------------------------------------------------------
function getMunCanc(cError)

	local cURL		:= ""
	local cMunCanc	:= ""
	local cIdEmp	:= ""
	local oWS		:= nil

	default cError:= ""

	cURL = Padr(GetNewPar("MV_SPEDURL","http://localhost:8080"),250)

	cIdEmp := "RETMUNCANC" + cIdEnt	+ cUrl

	varSetUID(UID, .T.)

	if( !empty(cIdEnt) .and. !varGetXD(UID, cIdEmp, @cMunCanc) )

		cURL := AllTrim(cURL)+"/NFSE001.apw"

		oWS				:= WsNFSE001():New()
		oWS:_URL		:= cURL
		oWS:cUSERTOKEN	:= "TOTVS"

		if( execWSRet( oWS ,"RETMUNCANC" ) )

			cMunCanc := oWS:cRETMUNCANCRESULT

			varSetXD(UID, cIdEmp, cMunCanc)

		else
			cError := iif( empty(GetWscError(3)), getWscError(1), getWscError(3) )
		endif

		freeObj(oWS)
		oWS := nil

	endif

return cMunCanc
//-------------------------------------------------------------------
/*/{Protheus.doc} getCfgMdfe
Configura os parâmetros do MDFe

@param	cError				-	Mensagem de Retorno em caso de falha na requisição
@param	cIdEnt				-	Id da Entidade no TSS
@param	nAmbienteMDFE		-	Ambiente de configuração
@param	cVersaoMDFE		-	Versão do MDFe
@param	nModalidadeMDFE	-	Modalidade de envio
@param	cVERMDFELAYOUT	-	Versão do Layout MDFe
@param	cVERMDFELAYEVEN	-	Versão do Evento MDFe
@param	nSEQLOTEMDFE		-	Sequencia do Lote MDFe
@param	cHORAVERAOCCE		-	Define o uso do Horário de verão
@param	cHORARIOCCE		-	Define o Fuso Horário

@return	aConfig			Configurações
 						aConfig[1]		- Cancelamento por Evento
 						aConfig[2]		- Sequencia do Lote Epec
 						aConfig[3]		- Versão do Evento de cancelamento
 						aConfig[4]		- Versão do Evento de carta de orreção
 						aConfig[5]		- Versão do Evento Epec
 						aConfig[6]		- Versao do Evento MultiModal
 						aConfig[7]		- Versão geral do Cancelamento
 						aConfig[8]		- Versão geral da Carta de correção
 						aConfig[9]		- Versão Geral do Epec
 						aConfig[10]	- Versão geral do Multimodal


@author  Cleiton Genuino da Silva
@since   31/01/2017
@version 11

/*/
//-------------------------------------------------------------------
function getCfgMdfe(cError, cIdEnt, nAmbienteMDFE, nModalidadeMDFE, cVERLAYOUT, cVERLAYEVEN, cVersaoMDFE, cHORAVERAOMDFE, cHORARIOMDFE, nSEQLOTEMDFE)

	local aConfig		:= array(10)
	local aParam		:= {}
	local cIdEmp		:= ""
	local cURL			:= ""
	local lRet			:= .F.
	local lConfig		:= .F.
	local nX			:= 0
	local oWS			:= nil

	default cError			:= ""
	default cIdEnt			:= getCfgEntidade(@cError)
	default nAmbienteMDFE	:= 0
	default cVersaoMDFE		:= "0.00"
	default nModalidadeMDFE	:= 0
	default cVERLAYOUT		:= "0.00"
	default cVERLAYEVEN		:= "0.00"
	default nSEQLOTEMDFE		:= 0
	default cHORAVERAOMDFE	:= "0"
	default cHORARIOMDFE 	:= "0"

	cUrl := alltrim( if( FunName() == "LOJA701" .and. !Empty( getNewPar("MV_NFCEURL","")), PadR(GetNewPar("MV_NFCEURL","http://"),250),padR(getNewPar("MV_SPEDURL","http://"),250 )) )

	aParam := { nAmbienteMDFE, nModalidadeMDFE, cVERLAYOUT, cVERLAYEVEN,;
				cVersaoMDFE, cHORAVERAOMDFE, cHORARIOMDFE , nSEQLOTEMDFE }

	varSetUID(UID, .T.)

	cIdEmp := "CFGMDFE:" + cIdEnt + cUrl

	if( !empty(cIdEnt))

		if ( !varGetAD(UID, cIdEmp, @aConfig) )
			lConfig := .T.
		else
			for nX := 1 to len(aParam)

				if(!empty(aParam[nX]) .and. aParam[nX] <> aConfig[nX])
					lConfig := .T.
					exit
				endif

			next
		endif
	endif

	if( !empty(cIdEnt) .and. (!varGetAD(UID, cIdEmp, @aConfig) .Or. lConfig ) )

		oWS := WsSpedCfgNFe():New()
		oWS:_URL       		:= AllTrim(cURL)+"/SPEDCFGNFe.apw"

		oWS:cUSERTOKEN 		:= "TOTVS"
		oWS:cID_ENT    		:= cIdEnt
		oWS:nAmbienteMDFE  	:= iif (ValType(aParam[1]) == "N", aParam[1], Val(Substr(aParam[1],1,1)))
		oWS:cVersaoMDFE		:= aParam[5]
		oWS:nModalidadeMDFE	:= iif (ValType(aParam[2]) == "N", aParam[2], Val(Substr(aParam[2],1,1)))
		oWS:cVERMDFELAYOUT	:= aParam[3]
		oWS:cVERMDFELAYEVEN	:= aParam[4]
		oWS:nSEQLOTEMDFE  	:= aParam[8]
		oWS:cHORAVERAOMDFE	:= iif (ValType(aParam[6]) == "N", Substr(cValtoChar(aParam[6]),1,1),Substr(aParam[6],1,1))
		oWS:cHORARIOMDFE		:= iif (ValType(aParam[7]) == "N", Substr(cValtoChar(aParam[7]),1,1),Substr(aParam[7],1,1))


		lRet := execWSRet(oWs, "CFGMDFE")
		//lRet:= oWS:CFGMDFE()

		if( lRet )

			aSize(aConfig, 0 )
			aConfig := nil
			aConfig := {}

			aadd(aConfig, oWS:OWSCFGMDFERESULT:CAMBIENTEMDFE	)
			aadd(aConfig, oWS:OWSCFGMDFERESULT:CMODALIDADEMDFE)
			aadd(aConfig, oWS:OWSCFGMDFERESULT:CVERMDFELAYOUT)
			aadd(aConfig, oWS:OWSCFGMDFERESULT:CVERMDFELAYEVEN)
			aadd(aConfig, oWS:OWSCFGMDFERESULT:CVERSAOMDFE	)
			aadd(aConfig, oWS:OWSCFGMDFERESULT:CHORAVERAOMDFE)
			aadd(aConfig, oWS:OWSCFGMDFERESULT:CHORARIOMDFE	)
			aadd(aConfig, oWS:OWSCFGMDFERESULT:NSEQLOTEMDFE	)

			varSetAD(UID, cIdEmp, aConfig)

		else
			cError	:= iif( empty( getWscError(3)), getWscError(1), getWscError(3) )

		endif

		freeObj(oWS)
		oWS := nil

	endif

return aConfig

//------------------------------------------------------------------------------
/*/{Protheus.doc} getCfgAutoCont
Retorno a configuração da Contingência Automática do TSS de acordo com o Modelo.

@param	cOpc		-	0-Consulta ou 1-Atualiza
@param	cIdEnt		-	Id da Entidade no TSS
@param	cModelo		-	Modelo do Documento: 55-NF-e
@param	cAtiva		-	0-Desativa ou 1-Ativa
@param	cModalidade	-	5-EPEC

@return	aRet		-	Array

@author  Sergio S. Fuzinaka
@version 12.1.017
@version 12

/*/
//------------------------------------------------------------------------------
function getCfgAutoCont( cOpc, cIdEnt, cModelo, cAtiva, cModalidade, aRetorno )

local oWS			:= nil
local cURL			:= PadR( GetNewPar( "MV_SPEDURL", "http://" ), 250 )
local cMetodo		:= "cfgAutoCont"

local cError		:= ""
local cIdEmp	    := ""
local lRet          := .T.

default cError		:= ""
default cOpc		:= "0"
default cIdEnt		:= getCfgEntidade(@cError)
default cModelo 	:= "55"
default cModalidade	:= ""
default cAtiva		:= ""

cIdEmp 		:= "CFGAUTO:" + cIdEnt + cModelo + cUrl

if !empty(cIdEnt)

	varSetUID(UID, .T.)

	if(  !empty(cIdEnt) .and. !varGetAD(UID, cIdEmp, @aRetorno ) .or. ( (!empty(cAtiva) .and. cAtiva <> aRetorno[1] ) .or. ( !empty(cModalidade) .and. cModalidade <>  aRetorno[2] ) ) )

		oWS:=WsSpedCfgNFe():New()
		oWS:cUSERTOKEN							:= "TOTVS"
		oWS:_URL								:= AllTrim(cURL)+"/SPEDCFGNFe.apw"
		oWs:oWscfgAutoCont:cOption				:= cOpc		// 0-Consulta ou 1-Atualiza

		oWs:oWScfgAutoCont:oWsConfig			:= SPEDCFGNFE_CFGDATA():New()
		oWs:oWScfgAutoCont:oWsConfig:cEntity	:= cIdEnt
		oWs:oWScfgAutoCont:oWsConfig:cDocType	:= cModelo
		oWs:oWScfgAutoCont:oWsConfig:cModality	:= cModalidade
		oWs:oWScfgAutoCont:oWsConfig:cActive	:= cAtiva

		If execWSRet(oWs, cMetodo)

	        aRetorno := {oWs:oWScfgAutoContResult:oWsConfig:cActive, oWs:oWScfgAutoContResult:oWsConfig:cModality}
	        varSetAD(UID, cIdEmp, aRetorno)

		Else

		    lRet := .F.
			cError	:= "ERROR: Contingencia Automatica - Entidade: " + cIdEnt + " - Modelo: " + cModelo + " - falha na execucao do metodo - " + IIf( empty( getWscError(3)), getWscError(1), getWscError(3) )
			ConOut( cError )

		Endif

        freeObj(oWS)
        oWS := nil

	Endif

Else

	cError := "ERROR: Contingencia Automatica: Entidade invalida !!!"
	ConOut( cError )

Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} getNfseVersao
Aciona o metodo getVersaonfse001 para retornar ao ERP se municipio foi homologado no TSS.

@param cError	- Mensagem de Retorno em caso de falha na requisição

@return	cVersaoTSS	-	Versao do Layout homologado no TSS - retorno "9.99" | Não homologado |


@author  Cleiton Genuino
@since   19/06/2017
@version 12

/*/
//-------------------------------------------------------------------
function getNfseVersao(cError)

	local cURL			:= ""
	local cVerNfseTSS	:= ""
	local oWS			:= nil
	local cIdEnt    	:= getCfgEntidade()

	default cError := ""

	cUrl := alltrim( if( FunName() == "LOJA701" .and. !Empty( getNewPar("MV_NFCEURL","")), PadR(GetNewPar("MV_NFCEURL","http://"),250),padR(getNewPar("MV_SPEDURL","http://"),250 )) )

	cIdEmp := "VERSAONFSE001" + cIdEnt + cUrl

	varSetUID(UID, .T.)

	if( !empty(cIdEnt) .and. !varGetXD(UID, cIdEmp, @cVerNfseTSS) )

		cURL := AllTrim(cURL)+"/NFSE001.apw"

		oWS := WsNFSE001():New()
		oWS:cUSERTOKEN            	:= "TOTVS"
		oWS:cCODMUN               	:= if( type( "oSigamatX" ) == "U",SM0->M0_CODMUN,oSigamatX:M0_CODMUN )
		oWS:_URL                  	:= AllTrim(cUrl)+"/NFSE001.apw"


		if( execWSRet( oWS ,"VERSAONFSE001" ) )

			lOk := .T.

			cVerNfseTSS := oWS:cVERSAONFSE001RESULT

			varSetXD(UID, cIdEmp, cVerNfseTSS)

		else
			cError	:= iif( empty( getWscError(3)), getWscError(1), getWscError(3) )

		endif

		freeObj(oWS)
		oWS := nil

	endif

return cVerNfseTSS
//-------------------------------------------------------------------
/*/{Protheus.doc} MensPadrao
Adiciona alerta para o usuario de um evento exporadido

@param
@return

@author  Fernando Bastos
@since   08/05/2018
@version 12

/*/
//-------------------------------------------------------------------
function MensPadrao()

local cMensPadrao	:= ""
local cDateIni	:= "01/07/2018" // Data Final da NFE 4.0
local nDias 		:= ""
local cModelo		:= "55"
local cVersao		:= ""
local cError		:=	""

	cVersao := getCfgVersao(@cError,cIdEnt,cModelo,)

	If cVersao == "3.10" .And. empty(cError)
		nDias :=  CTOD(cDateIni) - Date()
		If nDias > 0
			cMensPadrao :='   -   ATENÇÂO: FALTAM '+ cValToChar(nDias) +' DIAS PARA SEFAZ DESATIVAR A VERSÃO 3.10 DA NF-E.'
		Else
			cMensPadrao :='   -   ATENÇÂO: EM 02/07/2018, A SEFAZ DESATIVOU VERSÂO 3.10 da NF-e.'
		End
		cCadastro += cMensPadrao

		notify()
	EndIf

return cCadastro
//-------------------------------------------------------------------
/*/{Protheus.doc} notify
Notifica o usuario

@param
@return

@author  Fernando Bastos
@since   08/05/2018
@version 12

/*/
//-------------------------------------------------------------------
static function notify()

	local aPerg := {}
	local lNotify := .T.

	cDate := GetParam()

	lNotify := date() >= ctod(cDate)

	if(lNotify)
		NFeV4Notify()
	endif

return
//-------------------------------------------------------------------
/*/{Protheus.doc} NFeV4Notify
Monta a tela de notificacao
@param
@return

@author  Fernando Bastos
@since   08/05/2018
@version 12

/*/
//-------------------------------------------------------------------
static function NFeV4Notify()

	local cUrl :=""
	local oBtn1
	local oDLg
	local oCheckBOx
	local oCombo
	local cCombo := ""
	local cAviso := ""

	cUrl :="http://tdn.totvs.com/display/public/PROT/NFE0125_Novo_Layout_NFE_4.0"
	cAviso := "Em 02/07/2018, a versão 3.10 da NF-e será desativada pela Sefaz."
	oFont := TFont():New('Arial',,15,.T.)

	DEFINE MSDIALOG oDlg TITLE "Quadro de Notificações" From 000,000 to 200, 500 OF oMainWnd PIXEL
	@005,111 SAY "Atenção!"  SIZE 500,050 COLOR CLR_RED FONT oFont PIXEL OF oDlg
	@030,010 SAY cAviso  SIZE 500,050 PIXEL FONT oFont OF oDlg																		//Tirar depois
	//@017,010 SAY cAviso  SIZE 500,050 PIXEL FONT oFont OF oDlg
	//@037,010 SAY "Adiar notificação em:"  SIZE 500,050 FONT oFont PIXEL OF oDlg
	//@047,010 COMBOBOX oCombo VAR cCombo ITEMS {"1-dia","5-dias","7-dias"} SIZE 060,010 OF oDlg PIXEL
	@082,172 BUTTON oBtn1 PROMPT "Informações"	ACTION ( ShellExecute( "Open", cUrl, "", "", 1 ) , .F.) OF oDlg PIXEL SIZE 035,011 //Informações
	//@082,212 BUTTON oBtn1 PROMPT "OK"	ACTION ( setNotify(oCombo, oCombo:nAt), oDlg:End()) OF oDlg PIXEL SIZE 035,011 //"OK"
	@082,212 BUTTON oBtn1 PROMPT "OK"	ACTION ( setNotify(oCombo, 1), oDlg:End()) OF oDlg PIXEL SIZE 035,011 //"OK"     	//Tirar Depois
	ACTIVATE MSDIALOG oDlg	CENTERED

return
//-------------------------------------------------------------------
/*/{Protheus.doc} setNotify
Grava um arquivo com a data de notificacao tela

@param
@return

@author  Fernando Bastos
@since   08/05/2018
@version 12

/*/
//-------------------------------------------------------------------
static function setNotify(oCombo, nAt)

	local aPerg := {}
	local cBackup := ""
	local __cDate := ""

	//__cDate :=  date() + val(substr(ocombo:aitems[nAt], 1,1))
	__cDate :=  date() + 1 																// Tirar depois
	__cDate := dtoc(__cDate)
	cBackup := MV_PAR01
	MV_PAR01 := __cDate
	aadd(aPerg,{1,"date",__cDate,"",".T.","",".T.",30,.F.})

	ParamSave("notify",aPerg,MV_PAR01)
	MV_PAR01 := cBackup

return
//-------------------------------------------------------------------
/*/{Protheus.doc} getParam
le o arquivo com a data do arquivo para notificação

@param
@return

@author  Fernando Bastos
@since   08/05/2018
@version 12

/*/
//-------------------------------------------------------------------
static function getParam()
	local aPerg 	:= {}
	local __cDate := ""

	aadd(aPerg,{1,"date","","",".T.","",".T.",30,.F.})

	__cDate := ParamLoad("notify",aPerg,1,space(10))
	if(empty(__cDate))
		__cDate := dtoc(date())
	endif
return __cDate
