/*
Funcao      : UCTFXZW4
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Felipe Sales Martinez
Data/Hora   : 
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UCTFXZW4(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {ECO,{|o| UCTFXZW4(o)}} }
   oUpd:cTitulo   := "Alterações gerais nas rotinas do módulo Easy Accounting Control (SIGAECO)."
   oUpd:cDescricao:= "Necessário efetuar a inclusão dos parametros MV_ECO0001 e MV_ECO0002 no módulo SIGAECO para que o sistema possibilite a configuração das fases em que o sistema deve considerar o inicio e fim do transito de suas contabilizações."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UCTFXZW4(o)
*-------------------------*

   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                   ,"X6_DSCSPA" ,"X6_DSCENG" ,"X6_DESC1"                                       ,"X6_DSCSPA1","X6_DSCENG1","X6_DESC2"                                     ,"X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_ECO0001" ,"C"      ,"Indica em qual fase sera o Inicio de "        ,""          ,""          ,"Transito/Compensacao.1=Encerramento;2=Embarque;",""          ,""          ,"3=Registro DI;4=Emissão NF;5=Data de Entrega.",""          ,""          ,"2"         ,"2"         ,"2"         ,"S"        ,"S"      })
   o:TableData("SX6"  ,{"  "       ,"MV_ECO0002" ,"C"      ,"Indica em qual fase sera o Fim de Transito. " ,""          ,""          ,"1=Encerramento;2=Embarque;3=Registro DI;"       ,""          ,""          ,"4=Emissão NF;5=Data de Entrega."              ,""          ,""          ,"4"         ,"4"         ,"4"         ,"S"        ,"S"      })
   
Return 
