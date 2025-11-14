#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"
#DEFINE   USERCODE "MSALPHA"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFonte     ณFA04SE1BCSบAutor  ณAdilson S. Oliveira บ Data ณ  28/05/09   บฑฑ
ฑฑบFuncao    ณFA040E1BCSบAutor  ณAdilson S. Oliveira บ Data ณ  28/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ponto de Entrada para armazernar pendencia de Faturas do   บฑฑ
ฑฑบ          ณ Sistema Sisjuri/BCS atualizadas pelo m๓dulo de Tํtulos เ   บฑฑ
ฑฑบ          ณ Receber do Sistema Microsiga Protheus				      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Integracao Sisjuri-BCS Faturas / Microsiga Protheus        บฑฑ
ฑฑบ          ณ Rotina de Cancelamento de baixas de tํtulos a pagar	      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function F4SE1BCS(nSalvRec)
Local lRet := .T.

F250BCS( "SE1", nSalvRec, 3, "BAIXAS/CANCELAMENTO" )

// If ExistBlock("F250BCS")
// 	  ExecBlock("F250BCS",.f.,.f., {"SE1", nSalvRec , 3, "BAIXAS/CANCELAMENTO" } )  // 3=Manutencao/Cancelamento de baixa
// Endif

Return (lRet)
