#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

WSRESTFUL scheduleCheck DESCRIPTION "API para forçar a execução do" PATH "/first/api/v1/scheduleCheck" MODULE "000"

WSMETHOD GET DESCRIPTION "Checa se há algo em execução" ; //"Cria um novo recurso (Role)"
				WSSYNTAX "/first/api/v1/scheduleCheck"
WSMETHOD POST DESCRIPTION "Executa a checagem do schedule" ; //"Cria um novo recurso (Role)"
				WSSYNTAX "/first/api/v1/scheduleCheck"

END WSRESTFUL

WSMETHOD GET WSSERVICE scheduleCheck
Local lRet := .T.
::SetContentType("application/json") //Seta o contenttype
::SetResponse('{"running":' + SmTrimJson(!FWAddSemaphore("SMJOBAGLAN", .T.)) + '}')
HTTPSetStatus(200,"OK")

Return lRet

WSMETHOD POST WSSERVICE scheduleCheck
Local lRet := FWAddSemaphore("SMJOBAGLAN", .T.)

::SetContentType("application/json") //Seta o contenttype

If lRet
	StartJob("SmJobAgLan", FWEnvServer(), .F.)
	::SetResponse('{"message":"Schedule iniciado com sucesso"}')
	HTTPSetStatus(200,"OK")
Else
	SetRestFault(400, "Schedule já está sendo executado", .T.)
EndIf

Return lRet