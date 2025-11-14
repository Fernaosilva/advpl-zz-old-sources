/*
Funcao      : UI733969
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Ivo Santana Santos 
Data/Hora   : 15/04/11
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UI733969(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI733969(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo    := "Utilização da rotina automática em geração de pedido de compras"
   oUpd:cDescricao := "Este Update implementa uma melhoria na rotina Manutenção do PO (EICPO400) que permite gerar o pedido de compras pela rotina automática (MsExecAuto)." 
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI733969(o)
*-------------------------*
Local cItem:= ""

   //Private aSX3 := {}

   //*******Instruções**********//
   //O AVUPDATE se encarregará de atualizar dicionario e base de dados.
   //Quando um campo não é preenchido, o AVUPDATE mantém o conteudo do dicionário atual.
   //Quando não forem preenchidos campos obrigatórios do dicionário, o update não fará inclusão, apenas alteração.
   //Utilizar os comentários abaixo como molde para preenchimento dos dados.
   //APAGAR OS COMENTÁRIOS APÓS O TÉRMINO DO UPDATE.
   //***************************//
   
   //////////////////////
   //Criação dos Campos//                                                                                                                    
   //////////////////////  
   //***USADO***
   //Caso seja alterar USADO, seguir regra de no campo X3_USADO usar:
   //TODOS_MODULOS = Todos os modulos.
   //TODOS_AVG     = Modulos EIC, EEC, EDC, EFF, ECO
   //BASICO_AVG    = Modulos EIC, EEC, EDC  
   //EIC_USADO     = EIC
   //EEC_USADO     = EEC
   //EDC_USADO     = EDC
   //NAO_USADO     = Não usado  
   //***RESERVADO*** // inserir os nomes das defines que deseja colocar no reservado, por exemplo NOME+TIPO+TAM+DEC+OBRIGAT
   //NOME
   //TIPO
   //TAM 
   //DEC 
   //ORDEM
   //OBRIGAT
   //USO

   SX3->(DBSetOrder(1))
   SX3->(AvSeekLast("SC7"))
   cItem:= SomaIt(SX3->X3_ORDEM)
   //           "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    , "X3_DESCRIC"             ,"X3_DESCSPA"              ,"X3_DESCENG"              ,"X3_PICTURE" ,"X3_VALID"       ,"X3_USADO"  ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX"    ,"X3_CBOXSPA","X3_CBOXENG"  ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME" ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   Aadd(o:aSX3,{"SY6"        ,           ,"Y6_SIGSE4" ,          ,              ,             ,               ,               ,               ,                          ,                          ,                          ,             ,                 ,BASICO_AVG  ,                 ,        ,           ,TIPO+TAM+DEC    ,           ,             ,            ,            ,            ,            ,            ,            ,              ,            ,              ,             ,          ,            ,            ,            ,          ,            ,           ,           ,            ,           ,         })   
   Aadd(o:aSX3,{"SC7"        ,           ,"C7_SEQUEN" ,          ,              ,             ,               ,               ,               ,                          ,                          ,                          ,             ,                 ,EIC_USADO   ,                 ,        ,           ,TIPO+TAM+DEC    ,           ,             ,            ,            ,            ,            ,            ,            ,              ,            ,              ,             ,          ,            ,            ,            ,          ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"SC7"        ,           ,"C7_NUMIMP" ,          ,              ,             ,               ,               ,               ,                          ,                          ,                          ,             ,                 ,EIC_USADO   ,                 ,        ,           ,TIPO+TAM+DEC    ,           ,             ,            ,            ,            ,            ,            ,            ,              ,            ,              ,             ,          ,            ,            ,            ,          ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"SC7"        ,           ,"C7_FLUXO"  ,          ,              ,             ,               ,               ,               ,                          ,                          ,                          ,             ,                 ,EIC_USADO   ,                 ,        ,           ,TIPO+TAM+DEC    ,           ,             ,            ,            ,            ,            ,            ,            ,              ,            ,              ,             ,          ,            ,            ,            ,          ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"SC7"        ,           ,"C7_CONAPRO",          ,              ,             ,               ,               ,               ,                          ,                          ,                          ,             ,                 ,EIC_USADO   ,                 ,        ,           ,TIPO+TAM+DEC    ,           ,             ,            ,            ,            ,            ,            ,            ,              ,            ,              ,             ,          ,            ,            ,            ,          ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"SC7"        ,cItem      ,"C7_PO_EIC" ,"C"       ,15            ,0            ,"Num. PO"      ,"Num. PO"      ,"Num. PO"      , "Num. PO EIC"            ,"Num. PO EIC"             ,"Num. PO EIC"             , "@!"        ,""               ,EIC_USADO   ,""               ,""      ,1          ,TIPO+DEC        ,""         ,""           ,"S"         ,"N"         ,"A"         ,"R"         ,""          ,""          ,""            ,""          ,""            ,""           ,""        ,""          ,""          ,""          ,"N"       ,            ,           ,""         ,"N"         ,"N"        ,         })         
   Aadd(o:aSX3,{"SYF"        ,           ,"YF_MOEFAT" ,          ,              ,             ,"Moeda ERP"    ,"Moeda ERP"    ,"Moeda ERP"    ,"Moeda equivalente no ERP","Moeda equivalente no ERP","Moeda equivalente no ERP",             ,                 ,TODOS_MODULOS,                ,        ,           ,                ,           ,             ,            ,            ,            ,            ,            ,            ,              ,            ,              ,             ,          ,            ,            ,            ,          ,            ,           ,           ,            ,           ,         })

   /////////////////////////
   //Criação de Parâmetros//
   /////////////////////////
   //           "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                   ,"X6_DSCSPA"                                    ,"X6_DSCENG"                                     ,"X6_DESC1"                ,"X6_DSCSPA1"              ,"X6_DSCENG1"              ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME","X6_VALID","X6_INIT",X6_DEFPOR","X6_DEFSPA","X6_DEFENG"
   Aadd(o:aSX6,{ "  "       ,"MV_EIC0008" ,"L"       ,"Indica se sera usado o ExecAuto na integracao","Indica se sera usado o ExecAuto na integracao","Indica se sera usado o ExecAuto na integracao" ,"PO -> Pedido de compras" ,"PO -> Pedido de compras" ,"PO -> Pedido de compras" ,""          ,""           ,""           ,"F"          ,"F"          ,"F"          ,"F"         ,""       ,""        ,""       ,""        ,""         ,""         })
   
   //Return cTexto - Pode ser retornado texto para o log do update.
   

   ///////////////////////////////////
   //Carregamento do Help de Campos //
   ///////////////////////////////////
   //   **Em caso de Help de campo (F1) somente usar o aHelpProb com o Nome do campo**
   Aadd(o:aHelpProb,{"C7_PO_EIC",{"Campo utilizado na integração entre o","SigaEic e o SigaCom para informação do","controle de alçadas."}})
   Aadd(o:aHelpProb,{"YF_MOEFAT",{"Código da moeda no ERP. Deve ser"     ,"informado quando os módulos de comex"  ,"estão integrados com os demais módulos", "do sistema ERP."}})
   //   Aadd(o:aHelpSol ,{"AVG0005373",{"teste ","solucao ..."}})


Return NIL
