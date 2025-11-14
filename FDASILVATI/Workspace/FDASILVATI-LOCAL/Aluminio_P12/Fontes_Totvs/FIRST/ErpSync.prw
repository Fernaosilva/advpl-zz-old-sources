#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

WSRESTFUL ErpSync DESCRIPTION "API para informação e inicialização de sincronizações da base de dados com as integrações habilitadas" PATH "/first/api/v1/erpsync" MODULE "005"

WSMETHOD GET DESCRIPTION "Checa o status do sincronismo" ; //"Cria um novo recurso (Role)"
				WSSYNTAX "/erpsync"
WSMETHOD POST DESCRIPTION "Executa a sincronização dos dados" ; //"Cria um novo recurso (Role)"
				WSSYNTAX "/erpsync"

END WSRESTFUL

WSMETHOD GET WSSERVICE ErpSync
Local lRet := .T.
::SetContentType("application/json") //Seta o contenttype
::SetResponse(IIF(SmIsImporting(), "true", "false"))
HTTPSetStatus(200,"OK")

Return lRet

WSMETHOD POST WSSERVICE ErpSync
Local cResponse := smErpSync()
Local lRet := .T.

::SetContentType("application/json") //Seta o contenttype
HTTPSetStatus(200,"OK")

If !Empty(cResponse)
	::SetResponse(cResponse)
EndIf

Return lRet

Main Function smErpSync()
Local cResponse
Local aFil
ConOut("[ERPSYNC] Iniciando...")
If !SmIsImporting()
	ConOut("[ERPSYNC] Não há importação corrente. A mesma sera iniciada")
	aFil := SmCShopFil()
	Private cEmpAnt := aFil[#"empresa"]
	Private cFilAnt := aFil[#"empresa"]+aFil[#"filial"]
	If SmImpPool(.F.,, .T.) //Executar em segundo plano
		cResponse := '{"message":' + SmTrimJson("Sincronização iniciada") + "}"
	Else
		cResponse := '{"message":' + SmTrimJson("Integração não está ativa") + "}"
	EndIf
Else
	cResponse := '{"message":' + SmTrimJson("Já existe uma sincronização em progresso") + "}"
EndIf
If !Empty(cResponse)
	ConOut("[ERPSYNC] " + cResponse)
EndIf
ConOut("[ERPSYNC] Finalizado")

Return cResponse