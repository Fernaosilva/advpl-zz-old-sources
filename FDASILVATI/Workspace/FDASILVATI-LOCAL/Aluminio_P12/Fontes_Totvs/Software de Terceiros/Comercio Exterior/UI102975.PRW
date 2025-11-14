/*
Funcao      : UI102975
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Flavio Danilo Ricardo - FDR
Data/Hora   : 21/10/13 as 11:15hs
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UI102975(o)//Nao retire o parametro. No lugar de M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO) e no lugar de xxxxxx = Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UI102975(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo := "Criação do parâmetro MV_EIC0036"
   oUpd:cDescricao := "Este compatibilizador consiste na criação do parâmetro MV_EIC0036 que define se o sistema irá verificar a referência do despachante em outro processo, de modo a não permitir que se utilize a mesma referência do despachante em mais de um processo de desembaraço."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UI102975(o)
*-------------------------*

   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                    ,"X6_DSCSPA","X6_DSCENG","X6_DESC1"      ,"X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EIC0036" ,"L"      ,"Define se irá verificar a ref. Despachante em ",""         ,""         ,"outro processo",""          ,""          ,""        ,""          ,""          ,".F."       ,".F."       ,".F."       ,"S"        ,"N"      })
   
Return