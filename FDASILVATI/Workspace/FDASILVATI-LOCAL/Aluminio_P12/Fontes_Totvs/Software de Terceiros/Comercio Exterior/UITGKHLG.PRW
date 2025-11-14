/*
Funcao      : UITGKHLG
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 07/01/2013 :: 09:40
*/
*----------------------*
User Function UITGKHLG(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITGKHLG(o)}} }
   oUpd:cTitulo     := "Criação do parametro MV_EIC0022"
   oUpd:cDescricao  := "Criação do parametro MV_EIC0022 que define se o relatorio considerará registros da SW6 (.T.) ou não (.F.)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITGKHLG(o)
*-------------------------*

   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                    ,"X6_DSCSPA"                                     ,"X6_DSCENG"                                     ,"X6_DESC1"                             ,"X6_DSCSPA1"                           ,"X6_DSCENG1"                           ,"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EIC0022" ,"L"      ,"Define se relatorio considerará"               ,"Define se relatorio considerará"               ,"Define se relatorio considerará"               ,"registros da SW6 (.T.) ou não (.F.)." ,"registros da SW6 (.T.) ou não (.F.)." ,"registros da SW6 (.T.) ou não (.F.)." ,""        ,""          ,""          ,".F."       ,".F."       ,".F."       ,".F."      ,"S"      })
 
Return