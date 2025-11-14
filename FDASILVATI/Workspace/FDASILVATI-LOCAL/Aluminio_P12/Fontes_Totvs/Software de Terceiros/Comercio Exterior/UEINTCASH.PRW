
User Function UEINTCASH(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average

If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o|UEINTCASH(o)}}, {EEC,{|o|AtuMenu(o)}} , {EEC,{|o| CriaFolder(o)}}  }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo    := "Integração Conciliação Automática"
   oUpd:cDescricao := "Este update implementa o tratamento de integração de dados de parcelas de câmbio para envio dos dados das parcelas de câmbio e recebimento da data de crédito no exterior, possibilitando a conciliação externa dos valores a receber."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Trade-Easy.")
EndIf
Return .T.                 

Static Function UEINTCASH(o)
   
   //////////////////////
   //Criação de Indices//
   //////////////////////
   
   o:TableStruct("SIX",{"INDICE" ,"ORDEM" ,"CHAVE"                                              ,"DESCRICAO"                        ,"DESCSPA"                             ,"DESCENG"                          ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ" })
   o:TableData("SIX"  ,{ "EJA"   ,"1"     ,"EJA_FILIAL+EJA_FILE+EJA_SEQ"                        ,"Arquivo + Sequencia"              ,   "Arquivo + Sequencia"              ,"Arquivo + Sequencia"              ,"S"      ,""   ,""         ,"S"        })
   o:TableData("SIX"  ,{ "EJA"   ,"2"     ,"EJA_FILIAL+EJA_STATUS+EJA_PREEMB"                   ,"Status + Embarque"                ,   "Status + Embarque"                ,"Status + Embarque"                ,"S"      ,""   ,""         ,"S"        })
   o:TableData("SIX"  ,{ "EJA"   ,"3"     ,"EJA_FILIAL+EJA_PREEMB+EJA_PARC+EJA_STATUS"          ,"Embarque + Nr Parcela + Status"   ,   "Embarque + Nr Parcela + Status"   ,"Embarque + Nr Parcela + Status"   ,"S"      ,""   ,""         ,"S"        })

   ////////////////////////
   //Criação dos Pergunte//
   ////////////////////////
   //             "X1_GRUPO" ,"X1_ORDEM"      ,"X1_PERGUNT"             ,"X1_PERSPA"              ,"X1_PERENG"                    ,"X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID"     ,"X1_VAR01"        ,"X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01" ,"X1_VAR02" ,"X1_DEF02" ,"X1_DEFSPA2","X1_DEFENG2","X1_CNT02" ,"X1_VAR03" ,"X1_DEF03" ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03" ,"X1_VAR04" ,"X1_DEF04" ,"X1_DEFSPA4","X1_DEFENG4","X1_CNT04" ,"X1_VAR05" ,"X1_DEF05" ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05"  ,"X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE","X1_IDFIL"
   o:TableData("SX1"  ,{"EJA001"   ,"01"            ,"Fatura ?"               ,"Fatura ?"               ,"Fatura ?"               ,"MV_CH1"    ,"C"      , 20         , 0          , 0         ,"G"     ,""             ,"MV_PAR01"        ,""        ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""          ,"EEQ"  ,""       ,""         ,""       ,""          ,""      })
   o:TableData("SX1"  ,{"EJA001"   ,"02"            ,"Dt. Vencimento. De ?"   ,"Dt. Vencimento. De ?"   ,"Dt. Vencimento. De ?"   ,"MV_CH2"    ,"D"      , 08         , 0          , 0         ,"G"     ,""             ,"MV_PAR02"        ,""        ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""          ,""     ,""       ,""         ,""       ,""          ,""      })
   o:TableData("SX1"  ,{"EJA001"   ,"03"            ,"Dt. Vencimento. Até ?"  ,"Dt. Vencimento. Até ?"  ,"Dt. Vencimento. Até ?"  ,"MV_CH3"    ,"D"      , 08         , 0          , 0         ,"G"     ,""             ,"MV_PAR03"        ,""        ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""          ,""     ,""       ,""         ,""       ,""          ,""      })
   
   o:TableData("SX1"  ,{"EJA001"   ,"04"            ,"Banco"                  ,"Banco"                  ,"Banco"                  ,"MV_CH4"    ,"C"      , 03         , 0          , 0         ,"G"     ,"EI201VldBco()","MV_PAR04"        ,""        ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""          ,"BC6"  ,""       ,""         ,""       ,""          ,""      })
   o:TableData("SX1"  ,{"EJA001"   ,"05"            ,"Agencia"                ,"Agencia"                ,"Agencia"                ,"MV_CH5"    ,"C"      , 05         , 0          , 0         ,"G"     ,"EI201VldBco()","MV_PAR05"        ,""        ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""          ,""     ,""       ,""         ,""       ,""          ,""      })
   o:TableData("SX1"  ,{"EJA001"   ,"06"            ,"Conta"                  ,"Conta"                  ,"Conta"                  ,"MV_CH6"    ,"C"      , 10         , 0          , 0         ,"G"     ,"EI201VldBco()","MV_PAR06"        ,""        ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""          ,""     ,""       ,""         ,""       ,""          ,""      })
   o:TableData("SX1"  ,{"EJA001"   ,"07"            ,"Nome"                   ,"Nome"                   ,"Nome"                   ,"MV_CH7"    ,"C"      , 30         , 0          , 0         ,"G"     ,"EI201VldBco()","MV_PAR07"        ,""        ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""          ,""     ,""       ,""         ,""       ,""          ,""      })
   o:TableData("SX1"  ,{"EJA001"   ,"08"            ,"Moeda"                  ,"Moeda"                  ,"Moeda"                  ,"MV_CH8"    ,"C"      , 03         , 0          , 0         ,"G"     ,"EI201VldBco()","MV_PAR08"        ,""        ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""          ,"SYF"  ,""       ,""         ,""       ,"@!"        ,""      })
   o:TableData("SX1"  ,{"EJA001"   ,"09"            ,"Filial"                 ,"Filial"                 ,"Filial"                 ,"MV_CH9"    ,"C"      , 30         , 0          , 0         ,"G"     ,"(MV_PAR09 := cFilSel), .T.","MV_PAR09"        ,""        ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""          ,""     ,""       ,""         ,""       ,""          ,""      })

   o:TableData("SX1"  ,{"EJA002"   ,"01"            ,"Status ?"               ,"Status ?"               ,"Status ?"               ,"MV_CH1"    ,"C"      , 01         , 0          , 0         ,"C"     ,""             ,"MV_PAR01"        ,"1=Conciliados" ,"1=Conciliados" ,"1=Conciliados","2=Não Conc.","2=Não Conc.","2=Não Conc.",""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""          ,""  ,""       ,""         ,""       ,""          ,""      })
   o:TableData("SX1"  ,{"EJA002"   ,"02"            ,"Data Inicial ?"         ,"Data Inicial ?"         ,"Data Inicial ?"         ,"MV_CH2"    ,"D"      , 08         , 0          , 0         ,"G"     ,""             ,"MV_PAR02"        ,""        ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""          ,""     ,""       ,""         ,""       ,""          ,""      })
   o:TableData("SX1"  ,{"EJA002"   ,"03"            ,"Data Final ?"           ,"Data Final ?"           ,"Data Final ?"           ,"MV_CH3"    ,"D"      , 08         , 0          , 0         ,"G"     ,""             ,"MV_PAR03"        ,""        ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""          ,""     ,""       ,""         ,""       ,""          ,""      })
   o:TableData("SX1"  ,{"EJA002"   ,"04"            ,"Banco"                  ,"Banco"                  ,"Banco"                  ,"MV_CH4"    ,"C"      , 03         , 0          , 0         ,"G"     ,""             ,"MV_PAR04"        ,""        ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""          ,"BC6"  ,""       ,""         ,""       ,""          ,""      })
   o:TableData("SX1"  ,{"EJA002"   ,"05"            ,"Agencia"                ,"Agencia"                ,"Agencia"                ,"MV_CH5"    ,"C"      , 05         , 0          , 0         ,"G"     ,""             ,"MV_PAR05"        ,""        ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""          ,""     ,""       ,""         ,""       ,""          ,""      })
   o:TableData("SX1"  ,{"EJA002"   ,"06"            ,"Conta"                  ,"Conta"                  ,"Conta"                  ,"MV_CH6"    ,"C"      , 10         , 0          , 0         ,"G"     ,""             ,"MV_PAR06"        ,""        ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""          ,""     ,""       ,""         ,""       ,""          ,""      })
   o:TableData("SX1"  ,{"EJA002"   ,"07"            ,"Nome Bco."              ,"Nome Bco."              ,"Nome Bco."              ,"MV_CH7"    ,"C"      , 20         , 0          , 0         ,"G"     ,""             ,"MV_PAR07"        ,""        ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""          ,""     ,""       ,""         ,""       ,""          ,""      })
   o:TableData("SX1"  ,{"EJA002"   ,"08"            ,"Importador"             ,"Importador"             ,"Importador"             ,"MV_CH8"    ,"C"      , 06         , 0          , 0         ,"G"     ,""             ,"MV_PAR08"        ,""        ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""          ,"SA1"  ,""       ,""         ,""       ,""          ,""      })
   o:TableData("SX1"  ,{"EJA002"   ,"09"            ,"Loja"                   ,"Loja"                   ,"Loja"                   ,"MV_CH9"    ,"C"      , 2          , 0          , 0         ,"G"     ,""             ,"MV_PAR09"        ,""        ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""         ,""         ,""         ,""          ,""          ,""          ,""     ,""       ,""         ,""       ,""          ,""      })

   ///////////////////////
   //Criação das tabelas//
   ///////////////////////  
   o:TableStruct("SX2",{ "X2_CHAVE","X2_PATH","X2_ARQUIVO"              ,"X2_NOME"                        ,"X2_NOMESPA"                     ,"X2_NOMEENG"                    ,"X2_ROTINA" ,"X2_MODO" ,"X2_MODOUN" ,"X2_MODOEMP" ,"X2_DELET" ,"X2_TTS" ,"X2_UNICO"                        ,"X2_PYME" ,"X2_MODULO"})
   o:TableData("SX2"  ,{ "EJA"    ,"\DATA\"  ,"EJA"+SM0->M0_CODIGO+"0" ,"Controle de Integr. Intl. Cash" ,"Controle de Integr. Intl. Cash" ,"Controle de Integr. Intl. Cash",""          ,"E"       ,"E"         ,"E"          ,0          ,""       ,"EJA_FILIAL+EJA_FILE+EJA_SEQ"     ,"S"       , 29         })
   
   o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_CONTEM"                })
   o:TableData("SXB"  ,{"SM0"     ,      "6",    "01","SM0->M0_CODIGO == CEMPANT"})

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
      
   o:TableStruct("SX3",{ "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"    ,"X3_TIPO","X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"           ,"X3_DESCRIC"                  ,"X3_DESCSPA"                ,"X3_DESCENG"                ,"X3_PICTURE"                 ,"X3_VALID"                    ,"X3_USADO"  ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX"                                                       ,"X3_CBOXSPA"                                                     ,"X3_CBOXENG"                                                     ,"X3_PICTVAR" ,"X3_WHEN"                                  ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   //Dados Gerais do arquivo
   o:TableData("SX3"  ,{ "EJA"        ,"01"       ,"EJA_FILIAL"  ,"C"      ,2            ,0            ,"Filial"       ,"Filial"       ,"Filial"              ,"Filial"                      ,"Filial"                    ,"Filial"                    ,"@!"                         ,""                            , NAO_USADO  ,""               ,""      ,1          , ""             ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"S"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{ "EJA"        ,"02"       ,"EJA_FILE"    ,"C"      ,40           ,0		     ,"Arquivo"      ,"Arquivo"      ,"Arquivo"             ,"Nome do Arquivo"             ,"Nome do Arquivo"           ,"Nome do Arquivo"           ,"@!"                         ,""                            , TODOS_AVG  ,""               ,""      ,1          , NOME+TIPO      ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"S"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{ "EJA"        ,"03"       ,"EJA_SEQ"     ,"C"      ,6            ,0		     ,"Sequencia"    ,"Sequencia"    ,"Sequencia"           ,"Sequencia da Parcela"        ,"Sequencia da Parcela"      ,"Sequencia da Parcela"      ,"@!"                         ,""                            , TODOS_AVG  ,""               ,""      ,1          , NOME+TIPO      ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"S"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{ "EJA"        ,"04"       ,"EJA_STATUS"  ,"C"      ,1            ,0            ,"Status"       ,"Status"       ,"Status"              ,"Status"                      ,"Status"                    ,"Status"                    ,"@!"                         ,""                            , TODOS_AVG  ,""               ,""      ,1          , NOME+TIPO      ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"S"        ,            ,           ,           ,            ,           ,         })
   //Dados da parcela
   o:TableData("SX3"  ,{ "EJA"        ,"05"       ,"EJA_BANCO"   ,"C"      ,3            ,0            ,"Banco"        ,"Banco"        ,"Banco"               ,"Banco"                       ,"Banco"                     ,"Banco"                     ,"@!"                         ,""                            , TODOS_AVG  ,""               ,""      ,1          , NOME+TIPO      ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"S"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{ "EJA"        ,"06"       ,"EJA_AGENCI"  ,"C"      ,5            ,0            ,"Agencia"      ,"Agencia"      ,"Agencia"             ,"Agencia da Conta"            ,"Agencia da Conta"          ,"Agencia da Conta"          ,"@!"                         ,""                            , TODOS_AVG  ,""               ,""      ,1          , NOME+TIPO      ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"S"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{ "EJA"        ,"07"       ,"EJA_CONTA"   ,"C"      ,15           ,0		     ,"Nro. Conta"   ,"Nro. Conta"   ,"Nro. Conta"          ,"Nro. da Conta do Cliente"    ,"Nro. da Conta do Cliente"  ,"Nro. da Conta do Cliente"  ,"@!"                         ,""                            , TODOS_AVG  ,""               ,""      ,1          , NOME+TIPO      ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"S"        ,            ,           ,           ,            ,           ,         })                                                                                                                                                                                                                                                   
   o:TableData("SX3"  ,{ "EJA"        ,"08"       ,"EJA_MOEDA"   ,"C"      ,3            ,0		     ,"Moeda"        ,"Moeda"        ,"Moeda"               ,"Moeda"                       ,"Moeda"                     ,"Moeda"                     ,"@!"                         ,""                            , TODOS_AVG  ,""               ,""      ,1          , NOME+TIPO      ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"S"        ,            ,           ,           ,            ,           ,         })                                                                                                                                                                                                                                                
   o:TableData("SX3"  ,{ "EJA"        ,"09"       ,"EJA_FILPRC"  ,"C"      ,2            ,0            ,"Filial Parc." ,"Filial Parc." ,"Filial Parc."        ,"Filial"                      ,"Filial"                    ,"Filial"                    ,"@!"                         ,""                            , NAO_USADO  ,""               ,""      ,1          , ""             ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"S"        ,            ,           ,           ,            ,           ,         })      
   o:TableData("SX3"  ,{ "EJA"        ,"10"       ,"EJA_TPPARC"  ,"C"      ,3            ,0            ,"Tipo"         ,"Tipo"         ,"Tipo"                ,"Tipo"                        ,"Tipo"                      ,"Tipo"                      ,"@!"                         ,""                            , TODOS_AVG  ,""               ,""      ,1          , NOME+TIPO      ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"S"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{ "EJA"        ,"11"       ,"EJA_PREEMB"  ,"C"      ,20           ,0            ,"Processo"     ,"Processo"     ,"Processo"            ,"Codigo Embarque"             ,"Codigo Embarque"           ,"Codigo Embarque"           ,"@!"                         ,"AF500Valid('EEQ_PREEMB')"    , TODOS_AVG  ,""               ,""      ,1          , NOME+TIPO      ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"S"        ,            ,           ,           ,            ,           ,         })  
   o:TableData("SX3"  ,{ "EJA"        ,"12"       ,"EJA_PARC"    ,"C"      ,2            ,0            ,"Nro. Parcela" ,"Nro. Parcela" ,"Nro. Parcela"        ,"Numero da Parcela"           ,"Numero da Parcela"         ,"Numero da Parcela"         ,"99"                         ,"AF500Valid('EEQ_PARC')"      , TODOS_AVG  ,""               ,""      ,1          , NOME+TIPO      ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"S"        ,            ,           ,           ,            ,           ,         })   
   o:TableData("SX3"  ,{ "EJA"        ,"13"       ,"EJA_FASE"    ,"C"      ,1            ,0            ,"Fase"         ,"Fase"         ,"Fase"                ,"Fase"                        ,"Fase"                      ,"Fase"                      ,"@!"                         ,""                            , TODOS_AVG  ,""               ,""      ,1          , NOME+TIPO      ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"S"        ,            ,           ,           ,            ,           ,         })      
   o:TableData("SX3"  ,{ "EJA"        ,"14"       ,"EJA_DTTRAN"  ,"D"      ,8            ,0            ,"Dt. Transf."  ,"Dt. Transf."  ,"Dt. Transf."         ,"Data da Transferencia"       ,"Data da Transferencia"     ,"Data da Transferencia"     ,"@D"                         ,""                            , TODOS_AVG  ,""               ,""      ,1          , NOME+TIPO      ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"S"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{ "EJA"        ,"15"       ,"EJA_VALOR"   ,"N"      ,16           ,2            ,"Valor"        ,"Valor"        ,"Valor"               ,"Valor"                       ,"Valor"                     ,"Valor"                     ,"@E 9,999,999,999,999.99 "   ,""                            , TODOS_AVG  ,""               ,""      ,1          , NOME+TIPO      ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"S"        ,            ,           ,           ,            ,           ,         })
   //Geração
   o:TableData("SX3"  ,{ "EJA"        ,"16"       ,"EJA_USER"    ,"C"      ,25           ,0            ,"Usu. Geracao" ,"Usu. Geracao" ,"Usu. Geracao"        ,"Usuario de Geracao"          ,"Usuario de Geracao"        ,"Usuario de Geracao"        ,"@!"                         ,""                            , TODOS_AVG  ,""               ,""      ,1          , NOME+TIPO      ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"S"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{ "EJA"        ,"17"       ,"EJA_DTGER"   ,"D"      ,8            ,0            ,"Dt. Geracao"  ,"Dt. Geracao"  ,"Dt. Geracao"         ,"Data de Geração"             ,"Data de Geração"           ,"Data de Geração"           ,"@D"                         ,""                            , TODOS_AVG  ,""               ,""      ,1          , NOME+TIPO      ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"S"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{ "EJA"        ,"18"       ,"EJA_HRGER"   ,"C"      ,5            ,0            ,"Hr. Geracao"  ,"Hr. Geracao"  ,"Hr. Geracao"         ,"Hora de Geração"             ,"Hora de Geração"           ,"Hora de Geração"           ,"99:99"                      ,""                            , TODOS_AVG  ,""               ,""      ,1          , NOME+TIPO      ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"S"        ,            ,           ,           ,            ,           ,         })
   //Envio
   o:TableData("SX3"  ,{ "EJA"        ,"19"       ,"EJA_USEREN"  ,"C"      ,25           ,0            ,"Usu. Env."    ,"Usu. Env."    ,"Usu. Env."           ,"Usuário de Envio"            ,"Usuário de Envio"          ,"Usuário de Envio"          ,"@!"                         ,""                            , TODOS_AVG  ,""               ,""      ,1          , NOME+TIPO      ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"S"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{ "EJA"        ,"20"       ,"EJA_DTENV"   ,"D"      ,8            ,0            ,"Dt. Env."     ,"Dt. Env."     ,"Dt. Env."            ,"Data de Envio"               ,"Data de Envio"             ,"Data de Envio"             ,"@D"                         ,""                            , TODOS_AVG  ,""               ,""      ,1          , NOME+TIPO      ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"S"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{ "EJA"        ,"21"       ,"EJA_HRENV"   ,"C"      ,5            ,0            ,"Hr. Env."     ,"Hr. Env."     ,"Hr. Env."            ,"Hora de Envio"               ,"Hora de Envio"             ,"Hora de Envio"             ,"99:99"                      ,""                            , TODOS_AVG  ,""               ,""      ,1          , NOME+TIPO      ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"S"        ,            ,           ,           ,            ,           ,         })
   //Rejeição
   o:TableData("SX3"  ,{ "EJA"        ,"22"       ,"EJA_USERRE"  ,"C"      ,25           ,0            ,"Usu. Rejeica" ,"Usu. Rejeica" ,"Usu. Rejeica"        ,"Usuario de Rejeicao"         ,"Usuario de Rejeicao"       ,"Usuario de Rejeicao"       ,"@!"                         ,""                            , TODOS_AVG  ,""               ,""      ,1          , NOME+TIPO      ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"S"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{ "EJA"        ,"23"       ,"EJA_DTREJ"   ,"D"      ,8            ,0            ,"Dt. Rejeicao" ,"Dt. Rejeicao" ,"Dt. Rejeicao"        ,"Dt. Rejeicao"                ,"Dt. Rejeicao"              ,"Dt. Rejeicao"              ,"@D"                         ,""                            , TODOS_AVG  ,""               ,""      ,1          , NOME+TIPO      ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"S"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{ "EJA"        ,"24"       ,"EJA_HRREJ"   ,"C"      ,5            ,0            ,"Hr. Rejeicao" ,"Hr. Rejeicao" ,"Hr. Rejeicao"        ,"Hr. Rejeicao"                ,"Hr. Rejeicao"              ,"Hr. Rejeicao"              ,"99:99"                      ,""                            , TODOS_AVG  ,""               ,""      ,1          , NOME+TIPO      ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"S"        ,            ,           ,           ,            ,           ,         })
   //Confirmação
   o:TableData("SX3"  ,{ "EJA"        ,"25"       ,"EJA_USERCF"  ,"C"      ,25           ,0            ,"Usu. Confir." ,"Usu. Confir." ,"Usu. Confir."        ,"Usuario de Confirmação"      ,"Usuario de Confirmação"    ,"Usuario de Confirmação"    ,"@!"                         ,""                            , TODOS_AVG  ,""               ,""      ,1          , NOME+TIPO      ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"S"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{ "EJA"        ,"26"       ,"EJA_DTCOF"   ,"D"      ,8            ,0            ,"Dt. Confir."  ,"Dt. Confir."  ,"Dt. Confir."         ,"Dt. Confirmação"             ,"Dt. Confirmação"           ,"Dt. Confirmação"           ,"@D"                         ,""                            , TODOS_AVG  ,""               ,""      ,1          , NOME+TIPO      ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"S"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{ "EJA"        ,"27"       ,"EJA_HRCOF"   ,"C"      ,5            ,0            ,"Hr. Confir."  ,"Hr. Confir."  ,"Hr. Confir."         ,"Hr. Confirmação"             ,"Hr. Confirmação"           ,"Hr. Confirmação"           ,"99:99"                      ,""                            , TODOS_AVG  ,""               ,""      ,1          , NOME+TIPO      ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"S"        ,            ,           ,           ,            ,           ,         })

   o:TableData("SX3"  ,{ "EJA"        ,"28"       ,"EJA_MOTIVO"  ,"C"      ,2            ,0            ,"Motivo"       ,"Motivo"       ,"Motivo"              ,"Motivo da Transferencia"     ,"Motivo da Transferencia"   ,"Motivo da Transferencia"   ,"@!"                         ,""                            , TODOS_AVG  ,""               ,""      ,1          , NOME+TIPO      ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"S"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{ "EJA"        ,"29"       ,"EJA_DETDEB"  ,"C"      ,3            ,0            ,"Detalhe Deb." ,"Detalhe Deb." ,"Detalhe Deb."        ,"Detalhes do Debito"          ,"Detalhes do Debito"        ,"Detalhes do Debito"        ,"@!"                         ,""                            , TODOS_AVG  ,""               ,""      ,1          , NOME+TIPO      ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"S"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{ "EJA"        ,"30"       ,"EJA_INFOAD"  ,"M"      ,210          ,0            ,"Informacoes"  ,"Informacoes"  ,"Informacoes"         ,"Informacoes Adicionais"      ,"Informacoes Adicionais"    ,"Informacoes Adicionais"    ,"@!"                         ,""                            , TODOS_AVG  ,""               ,""      ,1          , NOME+TIPO      ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"S"        ,            ,           ,           ,            ,           ,         })

        
   //o:TableData("MENU" ,{"SIGAEEC","EI201INTCASH",{"Atualizações","Financeiro"}                       ,"EECAF200"     ,{"International Cash"      ,"International Cash"      ,"International Cash"}        ,"1"  ,{"EJA","EEQ"}                               ,"xxxxxxxxxx","0"     })
   
   
   aAdd(o:aHelpProb,{"EJA_FILIAL" ,{"Filial"}})
   aAdd(o:aHelpProb,{"EJA_FILE"   ,{"Nome do Arquivo"}})
   aAdd(o:aHelpProb,{"EJA_SEQ"    ,{"Sequencia da Parcela"}})
   aAdd(o:aHelpProb,{"EJA_STATUS" ,{"Status"}})
   aAdd(o:aHelpProb,{"EJA_CONTA"  ,{"Nro. da Conta do Cliente"}})
   aAdd(o:aHelpProb,{"EJA_MOEDA"  ,{"Moeda"}})
   aAdd(o:aHelpProb,{"EJA_AGENCI" ,{"Agencia da Conta"}})
   aAdd(o:aHelpProb,{"EJA_DTTRAN" ,{"Data da Transferencia"}})
   aAdd(o:aHelpProb,{"EJA_VALOR"  ,{"Valor"}})
   aAdd(o:aHelpProb,{"EJA_MOTIVO" ,{"Motivo da Transferencia"}})
   aAdd(o:aHelpProb,{"EJA_DETDEB" ,{"Detalhes do Debito"}})
   aAdd(o:aHelpProb,{"EJA_INFOAD" ,{"Informacoes Adicionais"}})
   aAdd(o:aHelpProb,{"EJA_USER"   ,{"Usuario de Geracao"}})
   aAdd(o:aHelpProb,{"EJA_DTGER"  ,{"Data de Geração"}})
   aAdd(o:aHelpProb,{"EJA_HRGER"  ,{"Hora de Geração"}})
   aAdd(o:aHelpProb,{"EJA_USEREN" ,{"Usuário de Envio"}})
   aAdd(o:aHelpProb,{"EJA_DTENV"  ,{"Data de Envio"}})
   aAdd(o:aHelpProb,{"EJA_HRENV"  ,{"Hora de Envio"}})
   aAdd(o:aHelpProb,{"EJA_USERRE" ,{"Usuário de Rejeição"}})
   aAdd(o:aHelpProb,{"EJA_DTREJ"  ,{"Dt. Rejeição"}})
   aAdd(o:aHelpProb,{"EJA_HRREJ"  ,{"Hr. Rejeicao"}})
   aAdd(o:aHelpProb,{"EJA_TPPARC" ,{"Tipo"}})
   aAdd(o:aHelpProb,{"EJA_DETPAG" ,{"Detalhes do Pagamento"}})
   aAdd(o:aHelpProb,{"EJA_PREEMB" ,{"Processo"}})
   aAdd(o:aHelpProb,{"EJA_PARC"   ,{"Numero da Parcela"}})
   aAdd(o:aHelpProb,{"EJA_FASE"   ,{"Fase"}})
   aAdd(o:aHelpProb,{"EJA_USERCF" ,{"Usuario de Confirmacao"}})  
   aAdd(o:aHelpProb,{"EJA_DTCOF"  ,{"Data de Confirmacao"}})
   aAdd(o:aHelpProb,{"EJA_HRCOF"  ,{"Hora de Confirmacao"}})
   
   
Return NIL 


/*Static Function AtuMenu(o)

Local hFile, hFile2
Local cBuffer    := "", cBase := ""
Local nSize      := 0
Local cFuncao    := ""
Local cDesGrupo  := "" 
Local cDesItem1  := ""
Local cType      := ""
Local cNroModulo := "29"
Local aTabelas, nI 
Local xOpcoes:= {"Consulta Contratos", "N F Complementos", "Cambio"}
Local nPos, nPos1, nPos2, cMenu:=""
Local cRet := ""
Local cArq := ""

Begin Sequence
   

   cArq:= "sigaeec.xnu"
      
   hFile := fOpen(cArq,FO_READWRITE+FO_EXCLUSIVE)
   
   IF fError() <> 0
      MsgStop("Não foi possível abrir o arquivo de menu.","Aviso")
      Break
   Endif
    
   //Verifica o Tamaqnho total do arquivo
   nSize := fSeek(hFile,0,2)
   
   //Posiciona no Inicio do Arquivo
   FSeek(hFile,0)
   
   cBuffer  := Space(nSize) // Aloca buffer
   FRead(hFile,@cBuffer,nSize) // Efetua leitura
   
   //Fecha arquivo
   FClose(hFile)
   
   
   //Inicializa as Variaveis que serão utilizadas na alteração do Menu.
	   cFuncao    := "EI201INTCASH"
   cDesGrupo  := "" 
   cDesItem1  := "International Cash"
   cType      := "1"
   aTabelas   := {"EJA","EEQ"}
   
   /*
      Seleciona a Função que será utilizada para pesquisa no Menu.
      A função que será inserida, ficará logo abaixo dessa função base.
   */
  /* If ValType(xOpcoes) == "A"
       For nI:= 1 To Len(xOpcoes)
           If At(Upper(xOpcoes[nI]), Upper(cBuffer)) == 0
              Loop
           Else
              cBase:= xOpcoes[nI]
              Exit
           EndIf
       Next
   Else
      cBase := aOpcoes
   EndIf
   
   //Verifica se a função que será incluída não existe no menu.
   nPos := At(AllTrim(cFuncao),Upper(cBuffer))
   
  If nPos == 0
      
      FRename(cArq, "sigaeec_old.xnu")

      hFile2 := FCreate(cArq, 0)
  
      nPos1 := At(Upper(Alltrim(cBase)), Upper(cBuffer))
      If !Empty(cDesGrupo) 
         nPos2 := At("<MENU STATUS",Substr(Upper(cBuffer),nPos1,nSize))
      Else   
         nPos2 := At("</MENUITEM>",Substr(Upper(cBuffer),nPos1,nSize)) + 11
      EndIf
      nPos := nPos1 + nPos2

      If !Empty(cDesGrupo)
         cMenu := "<Menu Status="+CHR(34)+"Enable"+CHR(34)+">"                                 +ENTER +;
                  Space(24)+"<Title lang="+CHR(34)+"pt"+CHR(34)+">"+cDesGrupo+"</Title>"       +ENTER +;
                  Space(24)+"<Title lang="+CHR(34)+"es"+CHR(34)+">"+cDesGrupo+"</Title>"       +ENTER +;
                  Space(24)+"<Title lang="+CHR(34)+"en"+CHR(34)+">"+cDesGrupo+"</Title>"       +ENTER + Space(24) 
      Else
         cMenu += ENTER + Space(24)            
      EndIf
      cMenu := cMenu + "<MenuItem Status="+CHR(34)+"Enable"+CHR(34)+">"            +ENTER +;
                Space(32)+"<Title lang="+CHR(34)+"pt"+CHR(34)+">"+cDesItem1+"</Title>"       +ENTER +;
                Space(32)+"<Title lang="+CHR(34)+"es"+CHR(34)+">"+cDesItem1+"</Title>"       +ENTER +;
                Space(32)+"<Title lang="+CHR(34)+"en"+CHR(34)+">"+cDesItem1+"</Title>"       +ENTER +;
                Space(32)+"<Function>"+cFuncao+"</Function>"                                 +ENTER +;
                Space(32)+"<Type>"+cType+"</Type>"                                           +ENTER 
                For nI := 1 To Len(aTabelas)
                   cMenu += Space(32)+"<Tables>"+aTabelas[nI]+"</Tables>"+ENTER
                Next
      cMenu +=  Space(32)+"<Access>xxxxxxxxxx</Access>"                                      +ENTER +;
                Space(32)+"<Module>"+cNroModulo+"</Module>"                                  +ENTER +;
                Space(32)+"<Owner>"+"0"+"</Owner>"                                           +ENTER +;
                Space(24)+"</MenuItem>"                                                      //+ENTER
   
      If !Empty(cDesGrupo)
         cMenu += Space(16)+"</Menu>"                                                        +ENTER + Space(16)
      Else
         cMenu += Space(16)
      EndIf
      
      cBuffer := Substr(cBuffer,1,nPos-2) + cMenu + Substr(cBuffer,nPos-1,nSize)

      Fwrite(hFile2,cBuffer,Len(cBuffer))  
   
      cRet := "O menu 'International Cash' do módulo SigaEEC foi criado com sucesso." + ENTER
   
   Else
   
      cRet := "Não foi necessário atualizar o menu módulo SigaEEC." + ENTER
   
   EndIf
   
   fClose(hFile2)      
   
End Sequence

Return cRet */


Static Function CriaFolder(o)
   Local cDiretorio := ""
   Local cTexto     := ""
   Local cDir       := ""
   Local cDirAlt    := ""
   Local nFol, nDir
   Local aFolders   := { {"\comex","\cambio","\conciliacao"} }

   cTexto :=  CHR(13) + CHR(10) + "Manutenção de diretórios" + ENTER
 
   For nFol := 1 to Len (aFolders)
      cDiretorio := ""
      For nDir := 1 to Len(aFolders[nFol])
         If !lIsDir(cDiretorio + aFolders[nFol][nDir])
            If !(aFolders[nFol][nDir] $ cDir)
               cDir += '  ' +  cDiretorio + aFolders[nFol][nDir] + CHR(13) + CHR(10)
            endIf
            MakeDir(cDiretorio + aFolders[nFol][nDir])
         Else
            If !(aFolders[nFol][nDir] $ cDirAlt)
               cDirAlt += '  ' +  cDiretorio + aFolders[nFol][nDir] + CHR(13) + CHR(10)
            EndIf
         EndIf
         cDiretorio += aFolders[nFol][nDir]
      Next nDir
   Next nFol

   cTexto += '- Incluídos os seguintes Diretórios: ' + CHR(13) + CHR(10)  
   If cDir <> ""
      cTexto += cDir + CHR(13) + CHR(10)
   Else
      cTexto += '  <Nada consta>     '  + CHR(13) + CHR(10)
   EndIf
   cTexto += '- Atualizados os seguintes Diretórios: ' + CHR(13) + CHR(10)  
   If cDirAlt <> ""                                                                      
      cTexto += cDirAlt + CHR(13) + CHR(10)       
   Else
      cTexto += '  <Nada consta>     '  + CHR(13) + CHR(10)
   EndIf
                             
Return cTexto       
