#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

//--------------------------------------------------------------------------------------------------------------------------

WSRESTFUL CNABEmission DESCRIPTION "Servico Rest de Emissao de CNAB" PATH "/first/api/v1/CNABEmission" MODULE "001"
	WSDATA idUrlParam as string


	WSMETHOD POST DESCRIPTION "Metodo Emissao de CNAB" PATH "" ;
				PRODUCES APPLICATION_JSON

END WSRESTFUL

//------------------------------------------------

WSMETHOD POST PATHPARAM idUrlParam WSREST CNABEmission

Return SmActionREST(self, "", {|| M260CnabRe() }, .T. /*Precisa do conteudo/corpo*/)

/* Modelo
POST: http://localhost:8087/cnpj/first/api/v1/CNABEmision
{
	   initialborderoid         : "000001",
	   finalborderoid           : "000100",
	   parametersBankid         : "MDAxLDAxMjQ0LDAwMDAwNTI2MTcsMDAx" 
}
*/

//--------------------------------------------------------------------------------------------------------------------------

WSRESTFUL CNABReturn DESCRIPTION "Servico Rest de Retorno de CNAB" PATH "/first/api/v1/CNABReturn" MODULE "001" 
	WSDATA idUrlParam as string


	WSMETHOD POST DESCRIPTION "Metodo Retorno de CNAB" PATH "" ;
				PRODUCES APPLICATION_JSON

END WSRESTFUL

//------------------------------------------------

WSMETHOD POST PATHPARAM idUrlParam WSREST CNABReturn

Return SmActionREST(self, "", {|| fA200Ger('SE1', .T.) }, .T. /*Precisa do conteudo/corpo*/)

/* Modelo
POST: http://localhost:8087/cnpj/first/api/v1/CNABReturn
{
	   "fileName"          : "CB1908002.RET",
	   "parametersBankid"  : "MDAxLDAxMjQ0LDAwMDAwNTI2MTcsMDAx",
	   "fileContent"       : "MDJSRVRPUk5...DAwMw0K"
}
*/
//--------------------------------------------------------------------------------------------------------------------------

