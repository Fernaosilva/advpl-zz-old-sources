/*
Funcao      : UE095165
Objetivos   : Define o código da moeda na cotação da bolsa
Autor       : Diogo Felipe dos Santos
Data/Hora   : 10/09/12 - 10:40 
*/
*----------------------*
User Function UE095165(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UE095165(o)}} }
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UE095165(o)
*-------------------------*
o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                         ,"X6_DSCSPA"                              ,"X6_DSCENG"                    ,"X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
o:TableData("SX6"  ,{"  "       ,"MV_AVG0218" ,"C"      ,"Código da Moeda na Cotação da Bolsa","Código de Moneda de Cotización Bursátil","Currency Code on Stock Ticker",""        ,""          ,""          ,""        ,""          ,""          ,"US$"       ,"US$"       ,"US$"       ,"N"        ,"S"      })
   
