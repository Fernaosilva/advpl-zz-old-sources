#include 'protheus.ch'
#include 'parmtype.ch'
#DEFINE ENTER CHR(13)+CHR(10)
/*
Funcao      : UITVQGT3
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 18/07/2016 :: 10:38
*/
*----------------------*
User Function UITVQGT3(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITVQGT3(o)}} }
   oUpd:cTitulo     := "Despesa por Container na rotina de Pré-Calculo"
   oUpd:cDescricao  := "Implementada melhoria para permitir inclusão de despesas na Tabela de Pré-Calculo (EICTC210) que sejam calculadas por valor fixo multiplicado pela quantidade de containers. " +;
                       "Desta maneira, a despesa poderá ser calculada através do valor fixo estipulado no Cadastro de Despesas (EICA110) ou Tabela de Pré-Calculo (EICTC210) multiplicado pela quantidade de " +;
                       "containers do processo de Purchase Order (EICPO400) e/ou Embarque/Desembaraço (EICDI501)." + ENTER +;
                       "O cálculo será válido para geração de títulos provisórios PR e PRE no Contas a Pagar (FINA050) do módulo Financeiro e também para os relatórios gerenciais de Pré-Calculo " +;
                       "(EICTP251) e Previsão de Desembolso (EICTP252)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITVQGT3(o)
*-------------------------*

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"   ,"X3_TITSPA"   ,"X3_TITENG"   ,"X3_DESCRIC"   ,"X3_DESCSPA"   ,"X3_DESCENG","X3_PICTURE"              ,"X3_VALID"               ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"               ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SYB"       ,"69"      ,"YB_CON20"  ,"N"      ,16          ,2           ,"Valor 20'"   ,"Valor 20'"   ,"Valor 20'"   ,"Valor 20'"    ,"Valor 20'"    ,"Valor 20'" ,"@E 9,999,999,999,999.99" ,"EA110Valid()"           ,TODOS_MODULOS ,""          ,""     ,0         ,           ,""        ,""          ,""         ,"N"        ,"A"        ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,"EA110WHEN('YB_CON20')" ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SYB"       ,"70"      ,"YB_CON40"  ,"N"      ,16          ,2           ,"Valor 40'"   ,"Valor 40'"   ,"Valor 40'"   ,"Valor 40'"    ,"Valor 40'"    ,"Valor 40'" ,"@E 9,999,999,999,999.99" ,"EA110Valid()"           ,TODOS_MODULOS ,""          ,""     ,0         ,           ,""        ,""          ,""         ,"N"        ,"A"        ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,"EA110WHEN('YB_CON40')" ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SYB"       ,"71"      ,"YB_CON40H" ,"N"      ,16          ,2           ,"Valor 40' HC","Valor 40' HC","Valor 40' HC","Valor 40' HC" ,"Valor 40' HC" ,"Valor 20'" ,"@E 9,999,999,999,999.99" ,"EA110Valid()"           ,TODOS_MODULOS ,""          ,""     ,0         ,           ,""        ,""          ,""         ,"N"        ,"A"        ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,"EA110WHEN('YB_CON40H')",""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SYB"       ,"72"      ,"YB_CONOUT" ,"N"      ,16          ,2           ,"Valor Outros","Valor Outros","Valor Outros","Valor Outros" ,"Valor Outros" ,"Valor 20'" ,"@E 9,999,999,999,999.99" ,"EA110Valid()"           ,TODOS_MODULOS ,""          ,""     ,0         ,           ,""        ,""          ,""         ,"N"        ,"A"        ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,"EA110WHEN('YB_CONOUT')",""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SWI"       ,"26"      ,"WI_CON20"  ,"N"      ,16          ,2           ,"Valor 20'"   ,"Valor 20'"   ,"Valor 20'"   ,"Valor 20'"    ,"Valor 20'"    ,"Valor 20'" ,"@E 9,999,999,999,999.99" ,"TC210Valid('WI_CON20')" ,TODOS_MODULOS ,""          ,""     ,0         ,           ,""        ,""          ,""         ,"N"        ,"A"        ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,"TC210WHEN('WI_CON20')" ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SWI"       ,"27"      ,"WI_CON40"  ,"N"      ,16          ,2           ,"Valor 40'"   ,"Valor 40'"   ,"Valor 40'"   ,"Valor 40'"    ,"Valor 40'"    ,"Valor 40'" ,"@E 9,999,999,999,999.99" ,"TC210Valid('WI_CON40')" ,TODOS_MODULOS ,""          ,""     ,0         ,           ,""        ,""          ,""         ,"N"        ,"A"        ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,"TC210WHEN('WI_CON40')" ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SWI"       ,"28"      ,"WI_CON40H" ,"N"      ,16          ,2           ,"Valor 40' HC","Valor 40' HC","Valor 40' HC","Valor 40' HC" ,"Valor 40' HC" ,"Valor 20'" ,"@E 9,999,999,999,999.99" ,"TC210Valid('WI_CON40H')",TODOS_MODULOS ,""          ,""     ,0         ,           ,""        ,""          ,""         ,"N"        ,"A"        ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,"TC210WHEN('WI_CON40H')",""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SWI"       ,"29"      ,"WI_CONOUT" ,"N"      ,16          ,2           ,"Valor Outros","Valor Outros","Valor Outros","Valor Outros" ,"Valor Outros" ,"Valor 20'" ,"@E 9,999,999,999,999.99" ,"TC210Valid('WI_CONOUT')",TODOS_MODULOS ,""          ,""     ,0         ,           ,""        ,""          ,""         ,"N"        ,"A"        ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,"TC210WHEN('WI_CONOUT')",""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })

   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_VALID"                                                        ,"X3_CBOX"                                             ,"X3_WHEN"                },2)
   o:TableData("SX3"  ,{"YB_IDVL"   ,"Pertence('12345') .and. EA110Valid()"                            ,"1=Valor;2=Percentual;3=Quantidade;4=Peso;5=Container",                         })
   o:TableData("SX3"  ,{"YB_DESPBAS","EA110Valid()"                                                    ,                                                      ,"EA110WHEN('YB_DESPBAS')"})
   o:TableData("SX3"  ,{"YB_MOEDA"  ,"EA110Valid()"                                                    ,                                                      ,"EA110WHEN('YB_MOEDA')"  })
   o:TableData("SX3"  ,{"YB_QTDEDIA","EA110Valid()"                                                    ,                                                      ,"EA110WHEN('YB_QTDEDIA')"})
   o:TableData("SX3"  ,{"YB_VAL_MAX","EA110Valid()"                                                    ,                                                      ,"EA110WHEN('YB_VAL_MAX')"})
   o:TableData("SX3"  ,{"YB_VAL_MIN","EA110Valid()"                                                    ,                                                      ,"EA110WHEN('YB_VAL_MIN')"})
   o:TableData("SX3"  ,{"YB_BASECUS","Pertence('12') .AND. EA110Valid()"                               ,                                                      ,"EA110WHEN('YB_BASECUS')"})
   o:TableData("SX3"  ,{"YB_BASEIMP","Pertence('12') .AND. EA110Valid()"                               ,                                                      ,"EA110WHEN('YB_BASEIMP')"})
   o:TableData("SX3"  ,{"YB_BASEICM","Pertence('12') .AND. A040valid('DESPESA') .AND. EA110Valid()"    ,                                                      ,"EA110WHEN('YB_BASEICM')"})
   o:TableData("SX3"  ,{"YB_RATPESO","Pertence('12') .AND. EA110Valid()"                               ,                                                      ,"EA110WHEN('YB_RATPESO')"})
   o:TableData("SX3"  ,{"YB_ICMSNFC","Pertence('12') .AND. EA110Valid()"                               ,                                                      ,"EA110WHEN('YB_ICMSNFC')"})
   
   o:TableData("SX3"  ,{"YB_PERCAPL",                                                                  ,                                                      ,"EA110WHEN('YB_PERCAPL')"})
   o:TableData("SX3"  ,{"YB_KILO1"  ,                                                                  ,                                                      ,"EA110WHEN('YB_KILO1')"  })
   o:TableData("SX3"  ,{"YB_KILO2"  ,                                                                  ,                                                      ,"EA110WHEN('YB_KILO2')"  })
   o:TableData("SX3"  ,{"YB_KILO3"  ,                                                                  ,                                                      ,"EA110WHEN('YB_KILO3')"  })
   o:TableData("SX3"  ,{"YB_KILO4"  ,                                                                  ,                                                      ,"EA110WHEN('YB_KILO4')"  })
   o:TableData("SX3"  ,{"YB_KILO5"  ,                                                                  ,                                                      ,"EA110WHEN('YB_KILO5')"  })
   o:TableData("SX3"  ,{"YB_KILO6"  ,                                                                  ,                                                      ,"EA110WHEN('YB_KILO6')"  })
   o:TableData("SX3"  ,{"YB_VALOR"  ,                                                                  ,                                                      ,"EA110WHEN('YB_VALOR')"  })
   o:TableData("SX3"  ,{"YB_VALOR1" ,                                                                  ,                                                      ,"EA110WHEN('YB_VALOR1')" })
   o:TableData("SX3"  ,{"YB_VALOR2" ,                                                                  ,                                                      ,"EA110WHEN('YB_VALOR2')" })
   o:TableData("SX3"  ,{"YB_VALOR3" ,                                                                  ,                                                      ,"EA110WHEN('YB_VALOR3')" })
   o:TableData("SX3"  ,{"YB_VALOR4" ,                                                                  ,                                                      ,"EA110WHEN('YB_VALOR4')" })
   o:TableData("SX3"  ,{"YB_VALOR5" ,                                                                  ,                                                      ,"EA110WHEN('YB_VALOR5')" })
   o:TableData("SX3"  ,{"YB_VALOR6" ,                                                                  ,                                                      ,"EA110WHEN('YB_VALOR6')" })
   
   o:TableData("SX3"  ,{"WI_IDVL"   ,"Pertence('12345') .and. TC210Valid('WI_IDVL')"                   ,"1=Valor;2=Percentual;3=Quantidade;4=Peso;5=Container",                         })
   o:TableData("SX3"  ,{"WI_DESPBAS",                                                                  ,                                                      ,"TC210WHEN('WI_DESPBAS')"})
   o:TableData("SX3"  ,{"WI_PERCAPL",                                                                  ,                                                      ,"TC210WHEN('WI_PERCAPL')"})
   o:TableData("SX3"  ,{"WI_VALOR"  ,                                                                  ,                                                      ,"TC210WHEN('WI_VALOR')"  })

   o:TableStruct("HELP" ,{"NOME"     ,"PROBLEMA"                  ,"SOLUCAO"})
   o:TableData("HELP"   ,{"YB_CON20" ,"Valor de Container 20'"    ,""       })
   o:TableData("HELP"   ,{"YB_CON40" ,"Valor de Container 40'"    ,""       })
   o:TableData("HELP"   ,{"YB_CON40H","Valor de Container 40' HC" ,""       })
   o:TableData("HELP"   ,{"YB_CONOUT","Valor de Container Outros" ,""       })
   o:TableData("HELP"   ,{"WI_CON20" ,"Valor de Container 20'"    ,""       })
   o:TableData("HELP"   ,{"WI_CON40" ,"Valor de Container 40'"    ,""       })
   o:TableData("HELP"   ,{"WI_CON40H","Valor de Container 40' HC" ,""       })
   o:TableData("HELP"   ,{"WI_CONOUT","Valor de Container Outros" ,""       })
   o:TableData("HELP"   ,{"W6_OUT_CTN","Descreve outros tipos de container, diferentes de 20 ou 40 pés.",""  })
   o:TableData("HELP"   ,{"W6_OUTROS","Quantidade deste tipo de container diferente de 20' e 40'." ,""       })

Return NIL