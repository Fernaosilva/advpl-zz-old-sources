/*
Funcao      : UITENKLC
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de helps no cadastro de N.C.M
Autor       : Flavio D. Ricardo - FDR
Data/Hora   : 13/02/2012 - 09:00hs
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UITENKLC(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o| UITENKLC(o)}} }
   oUpd:cTitulo    := "Correções no cadastro N.C.M"
   oUpd:cDescricao := "Este Update implementa uma correção no módulo Easy Import Control(SIGAEIC) na rotina de N.C.M(EICA130), com o objetivo de corrigir e padronizar o help dos campos relacionados a PIS e COFINS. Juntamente, desenvolvemos um tratamento para validar a exclusão de uma N.C.M quando vinculada a um processo ou produto."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITENKLC(o)
*-------------------------*

   Aadd(o:aHelpProb,{"YD_ALADI"  ,{"Código ALADI(Associação Latino Americana de Integração)."}})
   Aadd(o:aHelpProb,{"YD_PER_PIS",{"Informe aqui o percentual do PIS que será usado para o cálculo dos impostos."}})
   Aadd(o:aHelpProb,{"YD_VLU_PIS",{"Informe aqui o valor unitário do PIS para o cálculo dos impostos."}})
   Aadd(o:aHelpProb,{"YD_RED_PIS",{"Informe aqui a redução do PIS."}})
   Aadd(o:aHelpProb,{"YD_PER_COF",{"Informe aqui o percentual do COFINS que será usado para os cálculos dos impostos."}})
   Aadd(o:aHelpProb,{"YD_VLU_COF",{"Informe aqui o valor unitário do COFINS para cálculo dos impostos."}})
   Aadd(o:aHelpProb,{"YD_RED_COF",{"Informe aqui a redução do COFINS."}})

Return   
