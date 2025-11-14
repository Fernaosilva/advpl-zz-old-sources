/*
Funcao      : UI744174
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 09/10/2013 :: 09:27
*/
*----------------------*
User Function UI744174(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UI744174(o)}} }
   oUpd:cTitulo     := "Criação de parâmetros para a rotina de Previsão de Desembolso."
   oUpd:cDescricao  := "Criação de parâmetros MV_EIC0033, MV_EIC0034 e MV_EIC0035 para a rotina de Previsão de Desembolso, que possibilita " +;
                          "ao usuario escolher os dados a serem filtrados e exibidos em tela."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UI744174(o)
*-------------------------*
   
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                 ,"X6_DSCSPA","X6_DSCENG","X6_DESC1"                                                ,"X6_DSCSPA1","X6_DSCENG1","X6_DESC2"                                         ,"X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG" ,"X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EIC0033" ,"L"      ,"Permite ao usuario imprimir o cabeçalho ",""          ,""          ,"completo na impressão por data (.T.) ou não (.F.) ",""           ,""            ,"na rotina de Prev. Desembolso"                 ,""           ,""           ,".F."         ,".F."        ,".F."         ,".F."       ,".T."    })
   o:TableData("SX6"  ,{"  "       ,"MV_EIC0034" ,"C"      ,"Permite ao usuario definir a não "        ,""          ,""          ,"impressão de despesas iniciadas por estes códigos ",""           ,""            ,"na rotina de Prev. Desembolso (Ex.: 1;2;...)",""           ,""           ,""            ,""            ,""            ,""           ,".T."    })
   o:TableData("SX6"  ,{"  "       ,"MV_EIC0035" ,"C"      ,"Permite ao usuario definir o campo data ",""          ,""          ,"base para calculo do desembolso na rotina de "      ,""           ,""            ,"Prev. Desembolso"                                ,""           ,""           ,""            ,""           ,""             ,""          ,".T."    })
   
Return
