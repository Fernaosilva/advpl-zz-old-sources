/*
Funcao      : UI087896
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Felipe Sales Martinez
Data/Hora   : 6 de Setembro de 2011
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UI087896(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o|UI087896(o)}} }
   oUpd:cTitulo    := "Campo de Peso Bruto Unitário"
   oUpd:cDescricao := "Este Update implementa a melhoria nos fontes Purchase Order (EICPO400.PRW), Embarque/Desembaraço (EICDI500.PRW), Manutenção de L.I (EICGI400.PRW) Recebimento de Importação (EICDI154.PRW/ EICDI554.PRW) do produto SIGAEIC, com o objetivo de exibir o campo de peso bruto unitário dos itens dos processos. Tendo os fontes e dicionarios alterados para a exibição deste novo campo."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UI087896(o)
*-------------------------*


   ///////////////////////////////////
   //Carregamento do Help de Campos //
   ///////////////////////////////////
   //   **Em caso de Help de campo (F1) somente usar o aHelpProb com o Nome do campo**
      Aadd(o:aHelpProb,{"W3_PESO_BR",{"W3_PESO_BR","Peso Bruto Unitário do Item"}}) 
      Aadd(o:aHelpProb,{"W5_PESO_BR",{"W5_PESO_BR","Peso Bruto Unitário do Item"}})
      Aadd(o:aHelpProb,{"W7_PESO_BR",{"W7_PESO_BR","Peso Bruto Unitário do Item"}})
      Aadd(o:aHelpProb,{"W8_PESO_BR",{"W8_PESO_BR","Peso Bruto Unitário do Item"}})

            
      o:TableStruct("SX3" ,{"X3_ARQUIVO","X3_ORDEM" ,"X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA"   ,"X3_TITENG"   ,"X3_DESCRIC"          ,"X3_DESCSPA"             ,"X3_DESCENG"           ,"X3_PICTURE"           ,"X3_VALID"     ,"X3_USADO"      ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"         ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"},2)
      o:TableData(   "SX3",{"SW3"        , "57"       ,"W3_PESO_BR","N"       ,13        ,6         ,"Peso Bru Uni","Peso Bru Uni","Peso Bru Uni","Peso Bruto Unitario","Peso Bruto Unitario"  ,"Peso Bruto Unitario" ,"@E 999,999.999999"  ,"Positivo()" ,TODOS_MODULOS , ""       ,""   ,1       ,TAM+DEC+ORDEM+USO ,""      ,""        ,""       ,"S"      ,"A"      ,"R"       ,""        ,""        ,""     ,""        ,""        ,""        ,""     ,""       ,""       ,""       ,""     ,""        ,""       ,""       ,""        ,""       ,""     })
      o:TableData(   "SX3",{"SW5"        , "54"       ,"W5_PESO_BR","N"      ,13        ,6         ,"Peso Bru Uni","Peso Bru Uni","Peso Bru Uni","Peso Bruto Unitario","Peso Bruto Unitario"  ,"Peso Bruto Unitario" ,"@E 999,999.999999"  ,"Positivo()" ,TODOS_MODULOS , ""       ,""   ,1	    ,TAM+DEC+ORDEM+USO ,""	    ,""        ,""       ,"S"      ,"A"      ,"R"       ,""        ,""        ,""     ,""        ,""        ,""        ,""     ,""       ,""       ,""       ,""     ,""        ,""       ,""       ,""        ,""       ,""     })
      o:TableData(   "SX3",{"SW7"        , "39"       ,"W7_PESO_BR","N"      ,13        ,6         ,"Peso Bru Uni","Peso Bru Uni","Peso Bru Uni","Peso Bruto Unitario","Peso Bruto Unitario"  ,"Peso Bruto Unitario" ,"@E 999,999.999999"  ,"Positivo()" ,TODOS_MODULOS , ""       ,""   ,1	    ,TAM+DEC+ORDEM+USO ,""	    ,""        ,""       ,"S"      ,"A"      ,"R"       ,""        ,""        ,""     ,""        ,""        ,""        ,""     ,""       ,""       ,""       ,""     ,""        ,""       ,""       ,""        ,""       ,""     })
      o:TableData(   "SX3",{"SW8"        , "89"       ,"W8_PESO_BR","N"      ,13        ,6         ,"Peso Bru Uni","Peso Bru Uni","Peso Bru Uni","Peso Bruto Unitario","Peso Bruto Unitario"  ,"Peso Bruto Unitario" ,"@E 999,999.999999"  ,"Positivo()" ,TODOS_MODULOS , ""       ,""   ,1	    ,TAM+DEC+ORDEM+USO ,""	    ,""        ,""       ,"S"      ,"A"      ,"R"       ,""        ,""        ,""     ,""        ,""        ,""        ,""     ,""       ,""       ,""       ,""     ,""        ,""       ,""       ,""        ,""       ,""     })

//o:TableStruct("SX3","X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                ,"X6_DSCSPA"   ,"X6_DSCENG"  ,"X6_DESC1" ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA"  ,"X6_CONTENG"  ,"X6_PROPRI" ,"X6_PYME", "X6_VALID","¨6_INIT","X6_DEFPOR", "X6_DEFSPA","X6_DEFENG"},1)
      o:TableData( "SX6",{ ""     ,"MV_EIC0014" ,"L"       ,"Parametro que habilita o uso do peso bruto",""            ,""           ,""         ,""           ,""           ,""          ,""           ,""           ,"T"          ,"T"           ,"T"           ,""          ,"N"      ,           ,         ,           ,            ,           })
   
   

Return