/*
Funcao      : UI083063
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Acerto do gatilho do campo EE6_AGENTE de acordo com o módulo (Importação ou Exportação) - GATILHOAGENTE()
Autor       : Tamires Daglio Ferreira - TDF
Data/Hora   : 30/08/2010
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UI083063(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI083063(o)}} }
   oUpd:cTitulo    := "Ajustes no gatilho EE6_AGENTE"
   oUpd:cDescricao := "Este Update Implementa a alteração no gatilho do campo “Cod Agente” (EE6_AGENTE) para preencher o “Nome Agente” (EE6_DSCAGE) na rotina de Nomeação de Navio (EECAC170A) de acordo com a tabela de “Agentes Embarcadores – SY4”."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI083063(o)
*-------------------------*

   ///////////////////////                 
   //Criação de Gatilhos//
   ///////////////////////
   //           "X7_CAMPO"   ,"X7_SEQUENC" ,"X7_REGRA"        ,"X7_CDOMIN"  ,"X7_TIPO", "X7_SEEK", "X7_ALIAS", "X7_ORDEM", "X7_CHAVE"  , "X7_CONDIC"             ,"X7_PROPRI
   Aadd(o:aSx7,{"EE6_AGENTE" ,"001"        ,"GATILHOAGENTE()" ,"EE6_DSCAGE" ,"P"      , "N"      , ""        , "0"       , ""          , "!EMPTY(M->EE6_AGENTE)" ,  "S"})

   
Return NIL