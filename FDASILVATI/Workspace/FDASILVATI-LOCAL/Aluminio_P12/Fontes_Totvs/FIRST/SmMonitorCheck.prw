#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

WSRESTFUL MonitorCheck DESCRIPTION "Monitora o status de Notas Fiscais" PATH "/first/api/v1/MonitorCheck" MODULE "004"

WSDATA idUrlParam as string

WSMETHOD POST DESCRIPTION "Monitora o status de Notas Fiscais" PATH "";
		PRODUCES APPLICATION_JSON

END WSRESTFUL

WSMETHOD POST WSSERVICE MonitorCheck

Return SmActionREST(self, "invoice", {|| send() }, .T.)

Static Function send()
Local oDados := SmRestContent()
Local lRet   := .T.

If oDados[#"type"] == 2 // NFSe
	Fis022Mnt1()
ElseIf oDados[#"type"] == 3 // Carta de Correção
	lRet := SpedCCeMnt()
Else
	lRet := SpedNFe1Mnt() // NFe
EndIf

Return lRet

Main Function SmMonitorCheck()
Private __xDados

RPCSetEnv("01", "01")

__xDados := SmGetJsonObj('{';
+    'serie: "1",';
+    'iniInvoice: "000128346",';
+    'endInvoice: "000128346",';
+    'type: 1",';
+    'outflow: true,';
+    'inflow: false';
+'}')

send()

Return

WSRESTFUL MonitorUpdate DESCRIPTION "Atualiza o status de todas as notas pendentes de retorno do SEFAZ ou de prefeituras" PATH "/first/api/v1/MonitorUpdate" MODULE "004"

WSDATA idUrlParam as string

WSMETHOD POST DESCRIPTION "Atualiza o status de todas as notas pendentes de retorno do SEFAZ ou de prefeituras" PATH "";
		PRODUCES APPLICATION_JSON

END WSRESTFUL

WSMETHOD POST WSSERVICE MonitorUpdate

Return SmActionREST(self, "", {|| SmAgLanNFE(.T.) }, .F.)