User Function UITQZU49(o)

If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC, {|o| UITQZU49(o)}} }
   oUpd:cTitulo := "Integração de dados de Invoices de Importação com o SISCOSERV."
   oUpd:cDescricao := "Esta atualização cria o parâmetro MV_ESS0023 que possibilita a integração de dados de Frete e Seguro das Invoices de Importação com o Easy SISCOSERV."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf

Return .T.

Static Function UITQZU49(o)

   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                    ,"X6_DSCSPA"                                     ,"X6_DSCENG"                                     ,"X6_DESC1"     ,"X6_DSCSPA1"   ,"X6_DSCENG1"   ,"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_ESS0023" ,"L"      ,"Habilita a integração de Invoices do SIGAEIC  ","Habilita a integração de Invoices do SIGAEIC  ","Habilita a integração de Invoices do SIGAEIC  ","com o SIGAESS","com o SIGAESS","com o SIGAESS",""        ,""          ,""          ,".F."       ,".F."       ,".F."       ,".T."      ,".T."    })
   
Return Nil