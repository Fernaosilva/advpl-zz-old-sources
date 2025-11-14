#Include 'Protheus.ch'
#Include 'SM2M030.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} M2030LEG

Cria a Legenda da Rotina

@author Allan Constantino Bonfim
@since 14/10/2015
@version' 1.0
/*/
//-------------------------------------------------------------------
Function M2030LEG(cAlias, nReg, nOpc, nTipo)

Local aLegRet := {}

AADD(aLegRet, {"SC7->C7_STATUS == '1'", "BR_VERDE"	, STR0016}) //"Pendente"
AADD(aLegRet, {"SC7->C7_STATUS == '2'", "BR_AMARELO", STR0017}) //"Pedido Parcialmente Atendido"
AADD(aLegRet, {"SC7->C7_STATUS == '3'", "BR_VERMELHO"   , STR0018}) //"Pedido Atendido"
AADD(aLegRet, {"SC7->C7_STATUS == '4'", "BR_PRETO"	, "Pedido Bloqueado"}) //"Pedido Bloqueado"

aLegRet := SmSubTitle(aLegRet, aLegRet, nTipo)

Return aLegRet
