/*
Funcao      : UITDMKSS
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Nilson César C. Filho
Data/Hora   : 08/08/2011
Revisao     : 09/08/2011
Obs.        : 
*/

*----------------------*
User Function UITDMKSS(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UITDMKSS(o)}} }
   oUpd:cTitulo    := "N.V.E na fase de PLI"
   oUpd:cDescricao := "Este Update implementa a inclusão do parâmetro MV_EIC0011 e do campo Tab. N.V.E(W5_NVE) na rotina de Manutenção de P.l.i(EICGI400) e Fase N.V.E(EIM_FASE) para tratamento de N.V.E na rotina de Manutenção Desembaraço(EICDI502) e Manutenção de P.l.i(EICGI400), para permitir a classificação das N.c.m dos itens por N.V.E (Nomenclatura de Valoração e Estatística) na fase de Pedido de Licença de Importação (PLI) ."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Trade-Easy.")
EndIf
Return .T.                 

*-------------------------*
Static Function UITDMKSS(o)
*-------------------------*
   
   // CRIAÇÃO DE CAMPOS NOVOS
   //                   "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"     ,"X3_TITSPA"   ,"X3_TITENG"   ,"X3_DESCRIC"         ,"X3_DESCSPA"             ,"X3_DESCENG"             ,"X3_PICTURE" ,"X3_VALID"                                                        ,"X3_USADO"    ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"       ,"X3_CHECK" ,"X3_TRIGGER"  ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG" ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   o:TableStruct("SX3",{"X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"     ,"X3_TITSPA"   ,"X3_TITENG"   ,"X3_DESCRIC"         ,"X3_DESCSPA"             ,"X3_DESCENG"             ,"X3_PICTURE" ,"X3_VALID"                                                        ,"X3_USADO"    ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"       ,"X3_CHECK" ,"X3_TRIGGER"  ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG" ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"},2)
   Aadd(o:aSX3,{"EIM"        ,"10"       ,"EIM_FASE"   ,"C"       ,2            ,0            ,"Fase N.V.E"    ,"Fase N.V.E"  ,"Fase N.V.E"  ,"Fase da N.V.E."     ,"Fase da N.V.E."         ,"Fase da N.V.E."         ,"@!"         ,""                                                                ,TODOS_MODULOS ,""               ,""      ,1          ,TAM+DEC+ORDEM+USO ,""         ,""            ,""          ,"S"         ,"A"         ,"R"         , ""          ,""          ,""        ,""         ,""           ,""           ,""        ,""          ,""          ,""          ,"N"        ,            ,           ,"N"        ,            ,           ,         })
   Aadd(o:aSX3,{"SW5"        ,"53"       ,"W5_NVE"     ,"C"       ,3            ,0            ,"Tab N.V.E."    ,"Tab N.V.E."  ,"Tab N.V.E."  ,"Tabela N.V.E."      ,"Tabela N.V.E."          ,"Tabela N.V.E."          ,"@!"         ,""                                                                ,TODOS_MODULOS ,""               ,""      ,1          ,TAM+DEC+ORDEM+USO ,""         ,""            ,""          ,"S"         ,"A"         ,"R"         , ""          ,""          ,""        ,""         ,""           ,""           ,""        ,""          ,""          ,""          ,"N"        ,            ,           ,"N"        ,            ,           ,         })
     
   // ALTERAÇÃO DE CAMPOS JÁ EXISTENTES
   Aadd(o:aSX3,{"EIM"        ,           ,"EIM_NIVEL"  ,          ,             ,             ,                ,               ,             ,                     ,                         ,                         ,             ,'IF("EICDI5" $ FunName(),DI_VAL_EIJ(),GI400NVEVAL("EIM_NIVEL"))'  ,              ,                 ,        ,           ,                  ,           ,              ,            ,            ,            ,            ,             ,            ,           ,          ,             ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"EIM"        ,           ,"EIM_ATRIB"  ,          ,             ,             ,                ,               ,             ,                     ,                         ,                         ,             ,'IF("EICDI5" $ FunName(),DI_VAL_EIJ(),GI400NVEVAL("EIM_ATRIB"))'  ,              ,                 ,        ,           ,                  ,           ,              ,            ,            ,            ,            ,             ,            ,           ,          ,             ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"EIM"        ,           ,"EIM_ESPECI" ,          ,             ,             ,                ,               ,             ,                     ,                         ,                         ,             ,'IF("EICDI5" $ FunName(),DI_VAL_EIJ(),GI400NVEVAL("EIM_ESPECI"))' ,              ,                 ,        ,           ,                  ,           ,              ,            ,            ,            ,            ,             ,            ,           ,          ,             ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   
   /////////////////////////
   //Criação de Parâmetros//
   /////////////////////////
   //            "INDICE","ORDEM" ,"CHAVE"                                   ,"DESCRICAO"                  ,"DESCSPA"  ,"DESCENG" ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ"
   Aadd(o:aSIX,{ "EIM"   ,"3"     ,"EIM_FILIAL+EIM_FASE+EIM_HAWB+EIM_CODIGO" ,"Filial+Fase+PLI/DI+Tabela"  ,""         ,""        ,"S"      ,""   ,""         ,""        })

   /////////////////////////
   //Criação de Parâmetros//
   /////////////////////////
   //             "X6_FILIAL" ,"X6_VAR"   ,"X6_TIPO" ,"X6_DESCRIC"                                       ,"X6_DSCSPA"                                        ,"X6_DSCENG"                                         ,"X6_DESC1" ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME","X6_VALID","X6_INIT","X6_DEFPOR","X6_DEFSPA","X6_DEFENG"
   Aadd(o:aSX6,{   "  "       ,"MV_EIC0011" ,"L"     ,"Define se a N.V.A.E será utilizada na fase de PLI","Define se a N.V.A.E será utilizada na fase de PLI","Define se a N.V.A.E será utilizada na fase de PLI" ,""         ,""           ,""           ,""          ,""           ,""           ,".F."        ,".F."        ,".F."        ,".T."       ,".F."    ,""        ,""       ,""         ,""         ,""         })
   

   ///////////////////////////////
   //Criação de Consultas Padrão//
   ///////////////////////////////

   o:TableStruct("SXB" ,{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"           ,"XB_DESCSPA"          ,"XB_DESCENG"          ,"XB_CONTEM"                                        })
   o:TableData("SXB"   ,{ "SJK"    , "5"     ,"02"    ,""         ,""                    ,""                    ,""                    ,"SJK->JK_DES_ATR"                                  }) 
   o:TableData("SXB"   ,{ "SJK"    , "6"     ,"01"    ,""         ,""                    ,""                    ,""                    ,'WORK->WKTEC == SJK->JK_NCM'                       })
   
   o:TableData("SXB"   ,{ "SJL"    , "5"     ,"02"    ,""         ,""                    ,""                    ,""                    ,"SJL->JL_DES_ESP"                                  })                                             
   o:TableData("SXB"   ,{ "SJL"    , "6"     ,"01"    ,""         ,""                    ,""                    ,""                    ,"WORK->WKTEC == SJL->JL_NCM  .And. EVAL(bAtributo)"})

   o:DelTableData("SXB",{"SJK"     , "5"      ,"03"   ,""         ,""                    ,""                    ,""                    ,"SJK->JK_NIVEL"                                    })
   //Aadd(o:aSXB       ,{ "SJK"    , "5"      ,"03"   ,""         ,""                    ,""                    ,""                    ,"SJK->JK_NIVEL"                                    })

   ///////////////////////////////////
   //Carregamento do Help de Campos //
   ///////////////////////////////////

   Aadd(o:aHelpProb,{"EIM_FASE",{"Help","Fase da Classificação N.V.A.E."}})
   Aadd(o:aHelpProb,{"W5_NVE",  {"Help","Classificação N.V.A.E. do item"}})

   
Return NIL