/*
Funcao      : UI081179
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Jean Victor Rocha	
Data/Hora   : 24/03/2010
Revisao     : 
Obs.        : Criação de parametro para controlar a validação de quantidade de itens na integração da NF.
*/

*----------------------*
User Function UI081179(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UI081179(o)}} }
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI081179(o)
*-------------------------*

   /////////////////////////
   //Criação de Parâmetros//
   /////////////////////////
   //           "X6_FILIAL" , "X6_VAR"     , "X6_TIPO" , "X6_DESCRIC"                             , "X6_DSCSPA"                              , "X6_DSCENG"                              , "X6_DESC1" , "X6_DSCSPA1" , "X6_DSCENG1" , "X6_DESC2"  , "X6_DSCSPA2" , "X6_DSCENG2" , "X6_CONTEUD" , "X6_CONTSPA" , "X6_CONTENG" , "X6_PROPRI" ,"X6_PYME"
   o:TableStruct("SX6",{"X6_FILIAL" ,"X6_VAR"      ,"X6_TIPO"  ,"X6_DESCRIC"                                        ,"X6_DSCSPA"                                         ,"X6_DSCENG"                                    ,"X6_DESC1"  ,"X6_DSCSPA1"  ,"X6_DSCENG1"  ,"X6_DESC2"   ,"X6_DSCSPA2" ,"X6_DSCENG2"  ,"X6_CONTEUD" ,"X6_CONTSPA"  ,"X6_CONTENG"  ,"X6_PROPRI"  ,"X6_PYME" })
           Aadd(o:aSX6,{ "  "       , "MV_VAL_INT" , "L"       , "Valida a quantidade na integracao da NF"          , "Valida a quantidade na integracao da NF"          , "Valida a quantidade na integracao da NF"     , ""         , ""           , ""           , ""          , ""          , ""           , ".F."       , ".F."        , ".F."        , "S"         ,"N"      })
Return NIL