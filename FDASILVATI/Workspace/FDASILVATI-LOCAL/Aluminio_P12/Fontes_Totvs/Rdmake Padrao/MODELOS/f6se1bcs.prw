#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"
#DEFINE   USERCODE "MSALPHA"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFonte     ³ F7SE1BCS ºAutor  ³Adilson S. Oliveira º Data ³  28/05/09   º±±
±±ºFuncao    ³ F7SE1BCS ºAutor  ³Adilson S. Oliveira º Data ³  28/05/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de Entrada para armazernar pendencia de Faturas do   º±±
±±º          ³ Sistema Sisjuri/BCS atualizadas pelo módulo de Títulos à   º±±
±±º          ³ Receber do Sistema Microsiga Protheus				      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Sisjuri-BCS Faturas / Microsiga Protheus        º±±
±±º          ³ Rotina de Cancelamento de baixas de títulos a pagar	      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function F6SE1BCS()
Local aParam	:= ParamIXB
Local cAlias	:= aParam[1]
Local nRec		:= aParam[2]
Local nOpc		:= aParam[3]
Local cRotina 	:= aParam[4]
Local lRet 		:= .T.

F250BCS( cAlias, nRec, nOpc, cRotina )

// If ExistBlock("F250BCS")
//    ExecBlock("F250BCS", .f.,.f.,  {"SE1", SE1->(recno()) ,         1, "LIQUIDACAO" } )  // 1=Novas Negociacoes
//    ExecBlock("F2501BCS",.f., .f., {"SE1", aRastroBCS[nRastroBCS],  2, "LIQUIDACAO" } )  // 2-Cancelamento de Liquidacoes
// Endif

Return (lRet)
