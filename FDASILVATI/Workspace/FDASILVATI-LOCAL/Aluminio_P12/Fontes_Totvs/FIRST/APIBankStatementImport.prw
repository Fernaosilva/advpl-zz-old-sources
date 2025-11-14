#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

//--------------------------------------------------------------------------------------------------------------------------

WSRESTFUL BankStatementImport DESCRIPTION "Servico Rest de BankStatementImport" PATH "/first/api/v1/BankStatementImport"  MODULE "001"
	WSDATA idUrlParam as string
	WSDATA order AS STRING OPTIONAL
	WSDATA max as STRING OPTIONAL
	WSDATA page as STRING OPTIONAL
	WSDATA updatedAfter as STRING OPTIONAL
	WSDATA branches as STRING OPTIONAL
	WSDATA model as STRING OPTIONAL

	WSMETHOD POST DESCRIPTION "Metodo Importação do arquivo de extrato" PATH "" ;
				PRODUCES APPLICATION_JSON

	WSMETHOD PUT DESCRIPTION "Metodo de alteração de arquivo de extrato importado" PATH "{idUrlParam}" ;
				PRODUCES APPLICATION_JSON


	WSMETHOD GET DESCRIPTION "Metodo Consulta de arquivo de extrato importado" WSSYNTAX "/first/api/v1/BankStatementImport/{id} || /first/api/v1/BankStatementImport?";
				PRODUCES APPLICATION_JSON

	WSMETHOD DELETE DESCRIPTION "Metodo Exclusao de arquivo de extrato" PATH "{idUrlParam}" ;
				PRODUCES APPLICATION_JSON

END WSRESTFUL

//------------------------------------------------
/* Modelo
POST /first/api/v1/BankStatementImport
{
   "bankid": "MDAxLDAxMjQ0LDAwMDAwNTI2MTc=",
   "content": ".. CONTEÚDO EM BASE 64"",
}
*/
WSMETHOD POST WSREST BankStatementImport

Return SmActionREST(self, "", {|| SmExtrREST() }, .T. /*Precisa do conteudo/corpo*/)

//------------------------------------------------
/* Modelo
PUT /first/api/v1/BankStatementImport/000012

{ ... }
*/
WSMETHOD PUT PATHPARAM idUrlParam WSREST BankStatementImport

Return SmFApiMVC(self, "put", "BankStatementImport")

//------------------------------------------------
/* Modelo
GET /first/api/v1/BankStatementImport
*/
WSMETHOD GET WSRECEIVE order, max, page, branches, updatedAfter WSSERVICE BankStatementImport

If Len(::aUrlParms) > 0
	::idUrlParam := ::aUrlParms[1]
EndIf

Return SmFApiGet(self, "bankStatementImport")

//------------------------------------------------
/* Modelo
DELETE: http://localhost:8087/cnpj/first/api/v1/BankStatementImport/000012
*/
WSMETHOD DELETE PATHPARAM idUrlParam WSREST BankStatementImport

Return SmFApiMVC(self, "delete", "BankStatementImport")