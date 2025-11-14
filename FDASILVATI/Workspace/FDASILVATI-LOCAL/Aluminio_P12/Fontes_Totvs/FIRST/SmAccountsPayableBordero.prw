//-------------------------------------------------------------------
/*/{Protheus.doc} SmAccountsPayableBordero.prw - Criação de serviço Rest para Ações Relacionadas 
/*                                                     ao Borderô de Contas a pagar
@author Claudio Donizete
@since 07/12/2015
/*/
//-------------------------------------------------------------------

#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"


//Serviço chamando rotina que precisa de posicionamento
WSRESTFUL AccountsPayableBordero DESCRIPTION "Borderô contas a pagar" PATH "/first/api/v1/AccountsPayableBordero" MODULE "001"  
WSDATA idUrlParam as string
WSDATA order AS STRING OPTIONAL
WSDATA max as STRING OPTIONAL
WSDATA page as STRING OPTIONAL
WSDATA updatedAfter as STRING OPTIONAL
WSDATA branches as STRING OPTIONAL
WSDATA model as string

WSMETHOD GET DESCRIPTION "Metodo Consulta de Bordero de contas a pagar" WSSYNTAX "/first/api/v1/AccountsPayableBordero/{id} || /first/api/v1/AccountsPayableBordero?";
		PRODUCES APPLICATION_JSON

WSMETHOD POST DESCRIPTION "Gerar Borderô de contas a pagar" PATH "";
		PRODUCES APPLICATION_JSON

WSMETHOD PUT DESCRIPTION "Excluir título de borderô de contas a pagar" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON

WSMETHOD DELETE DESCRIPTION "Cancelar Borderô de contas a pagar" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON
		
END WSRESTFUL

WSMETHOD GET WSRECEIVE order, max, page, branches, updatedAfter WSSERVICE AccountsPayableBordero
Local nLen       := Len(::aUrlParms)
If nLen > 0
	::idUrlParam := ::aUrlParms[1]
EndIf
Return SmFApiGet(self, "AccountsPayableBordero")

WSMETHOD POST WSSERVICE AccountsPayableBordero
Return SmActionREST(self, "AccountsPayable", { "SM1M020", {,11,2} }, .T. /* Exige corpo */)

/* Modelo
POST: http://localhost:8087/cnpj/first/api/v1/AccountsPayableBordero
{
   number                  : "", -- Se não for informado, será gerado automaticamente
   agreementBankBusinessId : "MDAxLDE2MzcsNDkzNDgsMjM4MDk5Mw==",
   originBranch            : "0101",
   accountsPayableids : [
       "Q0RTMTIzLDEsMywwMDAwMDIs","Q0RTMTI0LCwzLDAwMDAwMiw="
   ]
}
*/


//------------------------------------------------
WSMETHOD PUT PATHPARAM idUrlParam WSREST AccountsPayableBordero
Return SmActionREST(self, "accountsPayable", { "SM1M020", {,11,7}  }, .F. /*Nao precisa do conteudo/corpo*/)

WSMETHOD DELETE WSSERVICE AccountsPayableBordero
Return SmActionREST(self, "AccountsPayableBordero", { "SM1M020", {,11,3} }, .F. /* Não Exige corpo */)


/* Modelo
POST: http://localhost:8087/cnpj/first/api/v1/AccountsPayableBordero/MDAwMDA5NjExLCwyLDAwMDM2MCwxLDAxMDE=
*/
//--------------------------------------------------------------------------------------------------------------------------
WSRESTFUL AccountsPayableCNABGenerate DESCRIPTION "Servico Rest de Geração de CNAB a pagar" PATH "/first/api/v1/AccountsPayableCNABGenerate" MODULE "001" 
	WSDATA idUrlParam as string

	WSMETHOD POST DESCRIPTION "Metodo de geração de CNAB a pagar" PATH "" ;
				PRODUCES APPLICATION_JSON

END WSRESTFUL

//------------------------------------------------

WSMETHOD POST PATHPARAM idUrlParam WSREST AccountsPayableCNABGenerate

Return SmActionREST(self, "accountsPayable", { "SM1M020", {,11,4} }, .T. /* precisa do conteudo/corpo*/)
/* API
	
	Parametros:
	{
	   initialborderoid         : "000001",
	   finalborderoid           : "000100",
	   originBranch				: "0101"
	   parametersBankid         : "MDAxLDAxMjQ0LDAwMDAwNTI2MTcsMDAx"  //001,01244,0000052617,001
	}
	Resultado:
	{
		filaName: "",
		fileCOntent: "",
		items:[
			{
				borderoId: "",
				accountsPayableIds: [
					"", "", ""
				]
			}
		],
		ignoredBorderoIds:["", ""]
	}
*/
//--------------------------------------------------------------------------------------------------------------------------

WSRESTFUL AccountsPayableCNABReturn DESCRIPTION "Servico Rest de Retorno de CNAB" PATH "/first/api/v1/AccountsPayableCNABReturn" MODULE "001" 
	WSDATA idUrlParam as string


	WSMETHOD POST DESCRIPTION "Metodo para processar Retorno de arquivo CNAB" PATH "" ;
				PRODUCES APPLICATION_JSON

END WSRESTFUL

//------------------------------------------------

WSMETHOD POST PATHPARAM idUrlParam WSREST AccountsPayableCNABReturn

Return SmActionREST(self, "", { "SM1M210", {"SE2",,, 3} }, .T. /*Precisa do conteudo/corpo*/)

/* Modelo
POST: http://localhost:8087/cnpj/first/api/v1/AccountsPayableCNABReturn
{
	   "fileName"          : "CB1908002.RET",
	   "parametersBankid"  : "MDAxLDAxMjQ0LDAwMDAwNTI2MTcsMDAx",
	   "fileContent"       : "MDJSRVRPUk5PMDFDT0JSQU5DQSAgICAgICAwMDAwMDAwMDAwMDAwNDgwMjkzMlBBU1NBUkVMTEkgRSBTQVJBSVZBIENPTUVSQ0lPIDIzN0JSQURFU0NPICAgICAgIDE4MDgxNTAxNjAwMDAwMDAwMDIgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIDIwMDgxNSAgICAgICAgIDAwMDAwMQ0KMTAyMjI4MDc1NzMwMDAxNjQwMDAwMDA5MDAzMDEwMDA0NDAwODAwMDAwMTAwIDEgMkYwMDAwMCAgICAgICAwMDAwMDAwMDAwMDAwMDAwMDA4OTAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDA5MDYxODA4MTUwMDAwMDAxMDAgMDAwMDAwMDAwMDAwMDAwMDAwODkxNTA5MTUwMDAwMDAwMDAwNTAwMjM3MDAzMDEgIDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDA1MDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMCAgIDIwMDgxNSAgICAgICAgICAgICAwMDAwMDAwMDAwMDAwMCAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIDAwMDAwMg0KOTIwMTIzNyAgICAgICAgICAwMDAwMDAwMTAwMDAwMDAwMDAwNTAwMDAwMDAwMDIgICAgICAgICAgMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDA1MDAwMDAwMTAwMDAwMDAwMDUwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMCAgICAgICAgIDAwMDAwMw0K"
}
*/

//-------------------------------------------------------------------
WSRESTFUL AccountsPayableCNABParameters DESCRIPTION "Metodo para configuração de parâmetros de CNAB a pagar" PATH "/first/api/v1/AccountsPayableCNABParameters" MODULE "001"
 
WSDATA idUrlParam as string

WSMETHOD GET DESCRIPTION "Metodo de Consulta dos Parametros" PATH "" ;
PRODUCES APPLICATION_JSON

WSMETHOD PUT DESCRIPTION "Metodo de Atualizacao dos Parametros" PATH "" ;
PRODUCES APPLICATION_JSON

END WSRESTFUL

WSMETHOD GET PATHPARAM idUrlParam WSREST AccountsPayableCNABParameters
Return SMACTIONREST(SELF, "", { "M1M210Perg", {1} }, .F. /*Nao precisa do conteudo)*/)

WSMETHOD PUT PATHPARAM idUrlParam WSREST AccountsPayableCNABParameters
Return SMACTIONREST(SELF, "", { "M1M210Perg", {2} }, .T. /*Precisa do conteudo/corpo*/)