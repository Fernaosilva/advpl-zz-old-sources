/*
Funcao      : UISDOMLE
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação do parâmetro de MV_EIC0009
Autor       : Nilson César C. Filho
Data/Hora   : 20/05/2011 - 10:00hrs
Obs.        : 
*/

*----------------------*
User Function UISDOMLE(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UISDOMLE(o)}} }
   oUpd:cTitulo    := "Despesa Negativa na NF Complementar"
   oUpd:cDescricao := "Este Update implementa uma melhoria na rotina de Recebimento de Importação (EICDI154), com a criação do parâmetro MV_EIC0009 para definir a permissão da geração da nota fiscal complementar com despesas negativas no módulo de Importação (SIGAEIC) não integrado ao módulo de Compras (SIGACOM)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UISDOMLE(o)
*-------------------------*  


   //o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                     ,"X6_DSCSPA"                                     ,"X6_DSCENG"                                      ,"X6_DESC1" ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2" ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD"  ,"X6_CONTSPA"  ,"X6_CONTENG"  ,"X6_PROPRI" ,"X6_PYME", "X6_VALID", "X6_INIT", "X6_DEPOR", "X6_DEFSPA", "X6_DEFENG"})
             Aadd(o:aSX6,{"  "       ,"MV_EIC0009" ,"L"      ,"Permite despesas negativas na NF Complementar"  ,"Permite despesas negativas na NF Complementar" ,"Permite despesas negativas na NF Complementar"  ,""         ,""           ,""           ,""         ,""           ,""           ,".F."         ,".F."         ,".F."         ,"S"         ,"N"      , ""        , ""       , ""        , ""         , ""         })

Return o:cTexto   
