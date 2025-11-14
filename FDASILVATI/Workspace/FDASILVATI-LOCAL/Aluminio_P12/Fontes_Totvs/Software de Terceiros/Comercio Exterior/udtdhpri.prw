/*
Funcao      : UDTDHPRI
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : 
Data/Hora   : 
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UDTDHPRI(o)//Nao retire o parametro. No lugar de M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO) e no lugar de xxxxxx = Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EDC,{|o|UDTDHPRI(o)}} } 
   oUpd:cTitulo   := "Nova Impressão do pedido do Ato Concessório"
   oUpd:cDescricao := "Implementada melhoria para a rotina de emissão das vias do pedido do ato concessório para a modalidade de isenção."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UDTDHPRI(o)
*-------------------------*

   //o:TableStruct("SX6",{"X6_FIL" ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                        ,"X6_DSCSPA"                                     ,"X6_DSCENG"                                     ,"X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME", "X6_VALID" , "X6_INIT" , "X6_DEFPOR" , "X6_DEFSPA" , "X6_DEFENG" })
   o:TableData("SX6"  ,{"  "       ,"MV_AVG0204" ,"L"      ,"Habilita utilização do formulario do site do bb (T",""                                              ,""                                              ,") ou por APH (F)",""  ,""          ,""        ,""          ,""          ,".F."       ,".F."       ,".F."       ,"S"        ,"S"      , ""         , ""        , ""          , ""          , "" })

Return nil