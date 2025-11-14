#include 'protheus.ch'
#include 'parmtype.ch'
#include 'average.ch'
/*
Funcao      : UIMTRADE90
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 21/11/2016 :: 11:49
*/
*----------------------*
User Function UIMTRADE90(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UIMTRADE90(o)}} }
   oUpd:cTitulo     := "Tratamento de NVE (Nomenclatura de Valor Aduaneiro e Estatística) por Produto"
   oUpd:cDescricao  := "Implementada melhoria para que seja possível a vinculação de NVE no Cadastro de Produtos (MATA010) no módulo Easy Import Control (SIGAEIC)." + ENTER +;
                       "A Nomenclatura de Valor Aduaneiro e Estatística (NVE) complementa a Nomenclatura Comum do MERCOSUL (NCM) para mercadoria submetida a despacho " +;
                       "aduaneiro de importação para efeito de valoração aduaneira, bem como aprimora dados estatísticos sobre comércio exterior. Esta informação é " +;
                       "obrigatória na Declaração de Importação (DI) sempre que o NCM da mercadoria tiver indicação para NVE."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UIMTRADE90(o)
*-------------------------*

o:DelTableData("MENU",{"SIGAEIC","EICSJK",{"Atualizações","Tabelas Siscomex"},,{"Atributo Val. Adua","Atributo Val. Adua","Feature Cust. Val."},"1" ,{"SJK"},"xxxxxxxxxx","0"  })
o:DelTableData("MENU",{"SIGAEIC","EICSJL",{"Atualizações","Tabelas Siscomex"},,{"Espec.p/ Valoracao","Espec.p/ Valor.","Spec. To Valuation"}   ,"1" ,{"SJL"},"xxxxxxxxxx","0"  })

o:TableData("MENU",{"SIGAEIC","EICSJK",{"Atualizações","Tabelas Siscomex"},,{"Atributo para NVE","Atributo para NVE","Atributo para NVE"}               ,"1" ,{"SJK"},"xxxxxxxxxx","0"  })
o:TableData("MENU",{"SIGAEIC","EICSJL",{"Atualizações","Tabelas Siscomex"},,{"Especificação para NVE","Especificação para NVE","Especificação para NVE"},"1" ,{"SJL"},"xxxxxxxxxx","0"  })

o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_CONTEM"            },1)
o:TableData("SXB"  ,{"SJK"     ,"6"      ,"01"    ,"01"       ,"EasyNVESXB('SJK')"    })
o:TableData("SXB"  ,{"SJL"     ,"6"      ,"01"    ,""         ,"EasyNVESXB('SJL')"    })

o:TableStruct("SX2",{"X2_CHAVE","X2_NOME"               })
o:TableData("SX2"  ,{"SJK"     ,"Atributo para NVE"     })
o:TableData("SX2"  ,{"SJL"     ,"Especificação para NVE"})
   
o:TableStruct('SX3',{'X3_CAMPO'   ,'X3_VALID'                                                              ,'X3_USADO'    ,'X3_F3'},2) 
o:TableData("SX3"  ,{"B1_MONO"    ,                                                                        ,TODOS_MODULOS ,       })
o:TableData("SX3"  ,{"B1_POSIPI"  ,"Vazio() .Or. If(cModulo$'EEC/EDC/EIC/ESS',AC120Valid('B1_POSIPI'),.T.)",              ,       })
o:TableData("SX3"  ,{"EIM_ATRIB"  ,"EasyValNVE('EIM_ATRIB')"                                               ,              ,"SJK1" })
o:TableData("SX3"  ,{"EIM_ESPECI" ,"EasyValNVE('EIM_ESPECI')"                                              ,              ,       })

o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                       ,"X6_DSCSPA"                                        ,"X6_DSCENG"                                        ,"X6_DESC1"                   ,"X6_DSCSPA1"                 ,"X6_DSCENG1"                 ,"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"},1)
o:TableData("SX6"  ,{"  "       ,"MV_EIC0011" ,"L"      ,"Define se a N.V.A.E será utilizada na fase de PLI","Define se a N.V.A.E será utilizada na fase de PLI","Define se a N.V.A.E será utilizada na fase de PLI","ou no cadastro de Produtos.","ou no cadastro de Produtos.","ou no cadastro de Produtos.",""        ,""          ,""          ,".F."       ,".F."       ,".F."       ,"S"      ,"S"    })

o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"           ,"XB_DESCSPA"          ,"XB_DESCENG"          ,"XB_CONTEM"                         ,"XB_WCONTEM"})
o:TableData("SXB"  ,{"SJK1"    , "1"     ,"01"    ,"DB"       ,"Atributos Valoracao ","Atributos Valoracao ","Atributos Valoracao ","SJK"                               ,            })
o:TableData("SXB"  ,{"SJK1"    , "2"     ,"01"    ,"01"       ,"Codigo"              ,"Codigo"              ,"Codigo"              ,""                                  ,            })
o:TableData("SXB"  ,{"SJK1"    , "4"     ,"01"    ,"01"       ,"Codigo"              ,"Codigo"              ,"Codigo"              ,"JK_ATRIB"                          ,            })
o:TableData("SXB"  ,{"SJK1"    , "4"     ,"01"    ,"02"       ,"Descricao"           ,"Descricao"           ,"Descricao"           ,"JK_DES_ATR"                        ,            })
o:TableData("SXB"  ,{"SJK1"    , "4"     ,"01"    ,"03"       ,"NCM"                 ,"NCM"                 ,"NCM"                 ,"JK_NCM"                            ,            })
o:TableData("SXB"  ,{"SJK1"    , "4"     ,"01"    ,"04"       ,"Nivel Classificacao" ,"Nivel Classificacao" ,"Nivel Classificacao" ,"JK_NIVEL"                          ,            })
o:TableData("SXB"  ,{"SJK1"    , "4"     ,"01"    ,"05"       ,"Permissao Repeticao" ,"Permissao Repeticao" ,"Permissao Repeticao" ,"JK_MULTIPL"                        ,            })
o:TableData("SXB"  ,{"SJK1"    , "5"     ,"01"    ,""         ,""                    ,""                    ,""                    ,"SJK->JK_ATRIB"                     ,            })
o:TableData("SXB"  ,{"SJK1"    , "5"     ,"02"    ,""         ,""                    ,""                    ,""                    ,"SJK->JK_DES_ATR"                   ,            })
o:TableData("SXB"  ,{"SJK1"    , "6"     ,"01"    ,""         ,""                    ,""                    ,""                    ,"EasyNVESXB('SJK')"                 ,            })

o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,"X3_DESCRIC" ,"X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
o:TableData("SX3"  ,{"EYJ"       ,"22"      ,"EYJ_NVE"   ,"C"      ,3           ,0           ,"Tab N.V.E.","Tab N.V.E.","Tab N.V.E.", "Tabela NVE","Tabela NVE","Tabela NVE", ""         ,""        ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC    ,""        ,""          ,""         ,"S"        ,"V"        ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,            ,           ,           ,            ,           ,         })

o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_USADO"    },2)
o:TableData("SX3"  ,{"EIM_HAWB"  ,TODOS_MODULOS })

o:TableStruct("HELP" ,{"NOME"  ,"PROBLEMA"       ,"SOLUCAO"})
o:TableData("HELP"   ,{"EYJ_NVE","Tabela N.V.E." ,""       })

Return NIL