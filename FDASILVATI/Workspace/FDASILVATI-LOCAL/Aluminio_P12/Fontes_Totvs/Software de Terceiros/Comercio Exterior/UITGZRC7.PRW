/*
Funcao      : UITGZRC7
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 05/04/2013 - 16:15
*/
*----------------------*
User Function UITGZRC7(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITGZRC7(o)}} }
   oUpd:cTitulo     := "Criação do parâmetro 'MV_EIC0028'"
   oUpd:cDescricao  := "Criação do parâmetro 'MV_EIC0028' que controla se o calculo do ICMS deve considerar os valores de PIS e COFINS."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITGZRC7(o)
*-------------------------*
   
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                          ,"X6_DSCSPA"   ,"X6_DSCENG"   ,"X6_DESC1","X6_DSCSPA1"                    ,"X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EIC0028" ,"L"      ,"Controla se o calculo do PIS/COFINS deve considerar ",""            ,""            ,"os valores de ICMS em sua base de calculo",""          ,""        ,""          ,""          ,""       ,".F."       ,".F."       ,".T."      ,"S","S"})

Return