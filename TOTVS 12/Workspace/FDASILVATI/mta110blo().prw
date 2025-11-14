#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'

/* 
chamada de validação para Historico de aprovação
*/

User Function MT110BLO(cVar,Cvar2,PARAMIXB[1])
Local lContinua := .T.

If  PARAMIXB[1] == 1    // Validação do Usuario para interromper a aprovação     
msginfo('Chegou aqui')
MsgInfo('Solicitação: 'SC1->C1_NUM + ' Item: ' + SC1->C1_Item)

ExecBlock("HISTAPRO")

lContinua := .F.
Endif
Return ( lContinua )

