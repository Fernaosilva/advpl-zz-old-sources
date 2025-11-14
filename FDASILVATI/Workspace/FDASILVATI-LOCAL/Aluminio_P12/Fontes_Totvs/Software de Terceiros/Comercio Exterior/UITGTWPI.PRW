/*
Funcao      : UITGTWPI
Parametros  : Criação do parâmetro MV_EIC0026
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Flavio D. Ricardo
Data/Hora   : 01/03/2013 as 17:00hs
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UITGTWPI(o) 
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITGTWPI(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo := "Criação do parâmetro MV_EIC0026"
   oUpd:cDescricao := "Criação do parâmetro MV_EIC0026 que define se o IPI não irá compor a base do IPI em um processo de Conta e Ordem no módulo SIGAEIC."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITGTWPI(o)
*-------------------------*

   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                        ,"X6_DSCSPA" ,"X6_DSCENG","X6_DESC1"                ,"X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EIC0026" ,"L"      ,"Define se o IPI não irá compor a base do IPI no pr",            ,""         ,"ocesso de Conta e Ordem" ,""          ,""          ,""        ,""          ,""          ,".T."       ,".T."       ,".T."       ,".T."      ,"S"    })

Return Nil