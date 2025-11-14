/*
Funcao      : UISDRUZO
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Felipe S. Martinez
Data/Hora   : 16/06/2011 15:40
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UISDRUZO(o)//Nao retire o parametro. No lugar de M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO) e no lugar de xxxxxx = Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o| UISDRUZO(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo    := "Correção na rotina de Embarque / Desembaraço."
   oUpd:cDescricao := "O update esta sendo utilizado correções da rotina Embarque/Desembaraço."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UISDRUZO(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Trade-Easy/Chamado TOTVS
*-------------------------*


   
   
   o:TableStruct("SX3",{"X3_ARQUIVO"   ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"           ,"X3_DESCRIC"                  ,"X3_DESCSPA"                ,"X3_DESCENG"             ,"X3_PICTURE"                ,"X3_VALID"                                              ,"X3_USADO"  ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX"                  ,"X3_CBOXSPA"                    ,"X3_CBOXENG"                    ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER"    ,"X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SW6"          , "15"      ,"W6_LOCALN"  ,"C"       ,30           ,0            ,"Descr.Local"  ,               ,                      ,"Descricao do Local"          ,                            ,                         ,                            ,                                                        ,            ,                 ,""      ,           ,                ,           ,             ,            ,            ,            ,            ,             ,            ,                           ,                                ,                                ,             ,".F."     ,            ,            ,               ,         ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SW6"          , "74"      ,"W6_CONDP_F" ,"C"       ,05           ,0            ,"Cond.Pg.Fret" ,"Cond.Pg.Flet" ,"Frght.Paym.C"        ,"Condicao de Pag. Frete"      ,"Condicion de Pag. Flete"   ,"Freight Payment Term"   ,"@"                         ,"ExistCpo('SY6')"                                       ,            ,                 ,"Y6A"   ,"1"        ,                ,           ,"S"          ,            ,"S"         ,"A"         ,"R"         ,             ,            ,                           ,                                ,                                ,             ,          ,            ,            ,"3"            ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })
   o:TableData("SX3"  ,{"SW6"          , "76"      ,"W6_DIASP_F" ,"N"       ,03           ,0            ,"Dias Pg.Fret" ,"Dias Pg.Flet" ,"Frght.Paym.D"        ,"Dias de Pagamento Frete"     ,"Dias de Pago Flete"        ,"Freight Payment Days"   ,"999"                       ,"ExistCpo('SY6',M->W6_CONDP_F+STR(M->W6_DIASP_F,3,0))"  ,            ,                 ,""      ,"1"        ,                ,           ,""           ,            ,"S"         ,"A"         ,"R"         ,             ,            ,                           ,                                ,                                ,             ,          ,            ,            ,"3"            ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })
   o:TableData("SX3"  ,{"SW6"          , "I7"      ,"W6_FORNECF" ,"C"       ,06           ,0            ,"Forn. Frete"  ,               ,                      ,"Loja Fornecedor Frete"       ,                            ,                         ,                            ,"DI_Valid('W6_FORNECF')"                                ,            ,                 ,"FORN01",           ,                ,           ,             ,            ,            ,            ,            ,             ,            ,                           ,                                ,                                ,             ,          ,            ,            ,               ,         ,            ,           ,           ,            ,           ,         })   
   o:TableData("SX3"  ,{"SW6"          , "J4"      ,"W6_FORNECS" ,"C"       ,06           ,0            ,"Forn. Seguro" ,               ,                      ,"Fornecedor do Seguro"        ,                            ,                         ,                            ,"DI_Valid('W6_FORNECS')"                                ,            ,                 ,"FORN01",           ,                ,           ,             ,            ,            ,            ,            ,             ,            ,                           ,                                ,                                ,             ,          ,            ,            ,               ,         ,            ,           ,           ,            ,           ,         })   
   o:TableData("SX3"  ,{"SW6"          , "I9"      ,"W6_LOJAF"   ,"C"       ,02           ,0            ,"Loja Frete"   ,               ,                      ,"Loja Fornecedor Frete"       ,                            ,                         ,                            ,                                                        ,            ,                 ,""      ,           ,                ,           ,             ,            ,            ,"V"         ,            ,             ,            ,                           ,                                ,                                ,             ,          ,            ,            ,               ,         ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SW6"          , "J5"      ,"W6_LOJAS"   ,"C"       ,02           ,0            ,"Loja Seguro"  ,               ,                      ,"Loja Fornecedor Seguro"      ,                            ,                         ,                            ,                                                        ,            ,                 ,""      ,           ,                ,           ,             ,            ,            ,"V"         ,            ,             ,            ,                           ,                                ,                                ,             ,          ,            ,            ,               ,         ,            ,           ,           ,            ,           ,         })
     
   
   ///////////////////////////////
   //Criação de Consultas Padrão//
   ///////////////////////////////
   o:TableStruct("SXB",{"XB_ALIAS" ,"XB_TIPO" ,"XB_SEQ" ,"XB_COLUNA" ,"XB_DESCRI"           ,"XB_DESCSPA"          ,"XB_DESCENG"          ,"XB_CONTEM"                         , "XB_WCONTEM"})
   
   //ALTERACAO
   o:TableData("SXB"  ,{"EE6"      , "3"      ,"01"     ,"01"        ,                      ,                      ,                      ,"01#EECAC170A(.T.,,3)"              ,             })
  
   /******** FORNECEDORE  ********/
   o:TableData("SXB"  ,{ "FORN01"     , "1"      ,"01"     ,"DB"        ,"Fornecedores"        ,"Fornecedores"        ,"Fornecedores"        ,"SA2"                               ,  ""           })
   o:TableData("SXB"  ,{ "FORN01"     , "2"      ,"01"     ,"01"        ,"Codigo"              ,"Codigo"              ,"Codigo"              ,""                                  ,  ""           })
   o:TableData("SXB"  ,{ "FORN01"     , "2"      ,"02"     ,"02"        ,"Descricao"           ,"Descricao"           ,"Descricao"           ,""                                  ,  ""           })
   o:TableData("SXB"  ,{ "FORN01"     , "3"      ,"01"     ,"01"        ,"Cadastra Novo"       ,"Cadastra Novo"       ,"Cadastra Novo"       ,"01"                                ,  ""           })
   o:TableData("SXB"  ,{ "FORN01"     , "4"      ,"01"     ,"01"        ,"Codigo"              ,"Codigo"              ,"Codigo"              ,"A2_COD"                            ,  ""           })
   o:TableData("SXB"  ,{ "FORN01"     , "4"      ,"01"     ,"02"        ,"Nome"                ,"Nome"                ,"Nome"                ,"A2_NOME"                           ,  ""           })
   o:TableData("SXB"  ,{ "FORN01"     , "4"      ,"01"     ,"03"        ,"Loja"                ,"Loja"                ,"Loja"                ,"A2_LOJA"                           ,  ""           })
   o:TableData("SXB"  ,{ "FORN01"     , "4"      ,"02"     ,"04"        ,"Nome"                ,"nome"                ,"Nome"                ,"A2_NOME"                           ,  ""           })
   o:TableData("SXB"  ,{ "FORN01"     , "4"      ,"02"     ,"05"        ,"Codigo"              ,"Codigo"              ,"Codigo"              ,"A2_COD"                            ,  ""           })
   o:TableData("SXB"  ,{ "FORN01"     , "4"      ,"02"     ,"06"        ,"Loja"                ,"Loja"                ,"Loja"                ,"A2_LOJA"                           ,  ""           })
   o:TableData("SXB"  ,{ "FORN01"     , "5"      ,"01"     ,""          ,""                    ,""                    ,""                    ,"SA2->A2_COD"                       ,  ""           })
   o:TableData("SXB"  ,{ "FORN01"     , "5"      ,"02"     ,""          ,""                    ,""                    ,""                    ,"SA2->A2_LOJA"                      ,  ""           }) 
   o:TableData("SXB"  ,{ "FORN01"     , "6"      ,"01"     ,""          ,""                    ,""                    ,""                    ,"LEFT(SA2->A2_ID_FBFN,1) $ '2/3'"   ,  ""           })    

   
Return nil