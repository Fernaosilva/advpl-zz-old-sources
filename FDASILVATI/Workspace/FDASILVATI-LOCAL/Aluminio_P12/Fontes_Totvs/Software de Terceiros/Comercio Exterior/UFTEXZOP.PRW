/*
Funcao      : UFTEXZOP
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Felipe Sales Martinez
Data/Hora   : 24/02/2012 - 10:50
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UFTEXZOP(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EFF,{|o| UFTEXZOP(o)}} }
   oUpd:cTitulo    := "Alterações gerais no módulo EFF"
   oUpd:cDescricao := "Este Update implementa uma melhoria na rotina de “Eventos Contabeis” (ECOA002) com a organização dos campos da tabela “EC6” através da criação das pastas “Cadastrais”, “Financiero” e ”Contabil”. Também cria os campos “Tip.Ct.Deb.”(EC6_TPCTDB), “Tip.Ct.Cre.”(EC6_TPCTCR)”, “Tip.C Es DB” (EC6_TPESDB) e “Tip.C Es CR” (EC6_TPESCR) . Também altera o campo “Nro Contrato” do pergunte “EFFSA1” usado como filtro do relatório “Movimento de Contratos” (EFFSA160), criando uma nova consulta padrão “EF6”."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UFTEXZOP(o)
*-------------------------*
Local cTexto := ""

   //Criação de Consulta padrão
   o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"           ,"XB_DESCSPA"          ,"XB_DESCENG"            ,"XB_CONTEM"                         ,"XB_WCONTEM"})
   o:TableData("SXB"  ,{"EF6"     , "1"     ,"01"    ,"DB"       ,"Nro. de Contrato"    ,"Nr. de Contrato"     ,"Nro. de Contract"      ,"EF1"                               ,            })
   o:TableData("SXB"  ,{"EF6"     , "2"     ,"01"    ,"01"       ,"Contrato"            ,"Contrato"            ,"Contract"              ,""                                  ,            })
   o:TableData("SXB"  ,{"EF6"     , "2"     ,"02"    ,"02"       ,"Tipo de Financ."     ,""                    ,""                      ,""                                  ,            })
   o:TableData("SXB"  ,{"EF6"     , "2"     ,"03"    ,"03"       ,"Moeda"               ,""                    ,""                      ,""                                  ,            })
   o:TableData("SXB"  ,{"EF6"     , "4"     ,"01"    ,"01"       ,"Contrato"            ,""                    ,""                      ,"EF1_CONTRA"                        ,            })
   o:TableData("SXB"  ,{"EF6"     , "4"     ,"01"    ,"02"       ,"Tipo de Financ."     ,""                    ,""                      ,"EF1_TP_FIN"                        ,            })
   o:TableData("SXB"  ,{"EF6"     , "4"     ,"01"    ,"03"       ,"Moeda"               ,""                    ,""                      ,"EF1_MOEDA"                         ,            })
   o:TableData("SXB"  ,{"EF6"     , "4"     ,"02"    ,"04"       ,"Tipo de Financ."     ,""                    ,""                      ,"EF1_TP_FIN"                        ,            })
   o:TableData("SXB"  ,{"EF6"     , "4"     ,"02"    ,"05"       ,"Contrato"            ,""                    ,""                      ,"EF1_CONTRA"                        ,            })
   o:TableData("SXB"  ,{"EF6"     , "4"     ,"02"    ,"06"       ,"Moeda"               ,""                    ,""                      ,"EF1_MOEDA"                         ,            })
   o:TableData("SXB"  ,{"EF6"     , "4"     ,"03"    ,"07"       ,"Moeda"               ,""                    ,""                      ,"EF1_MOEDA"                         ,            })
   o:TableData("SXB"  ,{"EF6"     , "4"     ,"03"    ,"08"       ,"Tipo de Financ."     ,""                    ,""                      ,"EF1_TP_FIN"                        ,            })
   o:TableData("SXB"  ,{"EF6"     , "4"     ,"03"    ,"09"       ,"Contrato"            ,""                    ,""                      ,"EF1_CONTRA"                        ,            })
   o:TableData("SXB"  ,{"EF6"     , "5"     ,"01"    ,""         ,""                    ,""                    ,""                      ,"EF1->EF1_CONTRA"                   ,            })

   o:TableStruct("SX1",{"X1_GRUPO"   ,"X1_ORDEM"  ,"X1_F3"},1)
   o:TableData("SX1"  ,{"EFFSA1    " ,"02"        ,"EF6"  })
   o:TableData("SX1"  ,{"EFFBA1    " ,"01"        ,"EF6"  })
   o:TableData("SX1"  ,{"ECOEP1    " ,"06"        ,"EF6"  })
   o:TableData("SX1"  ,{"EFFJNP    " ,"04"        ,"EF6"  })
   o:TableData("SX1"  ,{"EFFMV1    " ,"03"        ,"EF6"  })
   
   //Criação de helps
   Aadd(o:aHelpProb,{"EC6_TPCTDB",{"Tipo Ct Debito"}}) 
   Aadd(o:aHelpProb,{"EC6_TPCTCR",{"Tipo Ct Credito" }}) 
   Aadd(o:aHelpProb,{"EC6_TPESDB",{"Tipo Ct Estorno Debito"}}) 
   Aadd(o:aHelpProb,{"EC6_TPESCR",{"Tipo Ct Estorno Credito"}}) 
   
   //Criação de campos na tabela EC6
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"    ,"X3_TITSPA","X3_TITENG" ,"X3_DESCRIC"              ,"X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"   ,"X3_USADO"    ,"X3_RELACAO"                         ,"X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                                ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"},2)
   o:TableData("SX3"  ,{"EC6"       ,"11"      ,"EC6_TPCTDB","C"      ,1           ,0           ,"Tip.Ct.Deb."  ,""         ,""          ,"Tipo Ct Debito"          ,""          ,""          ,"@!"        ,''           ,TODOS_MODULOS ,'ECO00GatCC("EC6_CTA_DB", "COMBO")'  ,""     ,1         ,TAM+DEC+ORDEM  ,""        ,"S"          ,""         ,"N"        ,""         ,"V"         ,""          ,""          ,"1=Fixa;2=Cliente;3=Fornecedor;4=Banco"  ,""          ,""          ,""          ,""       ,""         ,""         ,"3"        ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })
   o:TableData("SX3"  ,{"EC6"       ,"13"      ,"EC6_TPCTCR","C"      ,1           ,0           ,"Tip.Ct.Cre."  ,""         ,""          ,"Tipo Ct Credito"         ,""          ,""          ,"@!"        ,''           ,TODOS_MODULOS ,'ECO00GatCC("EC6_CTA_CR", "COMBO")'  ,""     ,1         ,TAM+DEC+ORDEM  ,""        ,"S"          ,""         ,"N"        ,""         ,"V"         ,""          ,""          ,"1=Fixa;2=Cliente;3=Fornecedor;4=Banco"  ,""          ,""          ,""          ,""       ,""         ,""         ,"3"        ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })
   o:TableData("SX3"  ,{"EC6"       ,"19"      ,"EC6_TPESDB","C"      ,1           ,0           ,"Tip.C Es DB"  ,""         ,""          ,"Tipo Ct Estorno Debito"  ,""          ,""          ,"@!"        ,''           ,TODOS_MODULOS ,'ECO00GatCC("EC6_CDBEST", "COMBO")'  ,""     ,1         ,TAM+DEC+ORDEM  ,""        ,"S"          ,""         ,"N"        ,""         ,"V"         ,""          ,""          ,"1=Fixa;2=Cliente;3=Fornecedor;4=Banco"  ,""          ,""          ,""          ,""       ,""         ,""         ,"3"        ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })
   o:TableData("SX3"  ,{"EC6"       ,"21"      ,"EC6_TPESCR","C"      ,1           ,0           ,"Tip.C Es CR"  ,""         ,""          ,"Tipo Ct Estorno Credito" ,""          ,""          ,"@!"        ,''           ,TODOS_MODULOS ,'ECO00GatCC("EC6_CCREST", "COMBO")'  ,""     ,1         ,TAM+DEC+ORDEM  ,""        ,"S"          ,""         ,"N"        ,""         ,"V"         ,""          ,""          ,"1=Fixa;2=Cliente;3=Fornecedor;4=Banco"  ,""          ,""          ,""          ,""       ,""         ,""         ,"3"        ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })
   
   //Alteração dos campos 
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_RESERV"       , "X3_F3","X3_TRIGGER", "X3_VALID"                                  ,"X3_FOLDER", "X3_WHEN" }, 2)
   //Habilita o campo para alteração de tamanho atras do SIGACFG:
   o:TableData("SX3"  ,{"EF3"       ,          ,"EF3_TITFIN", NOME+TIPO+TAM+DEC,        ,            ,                                             ,           ,           }   )
   o:TableData("SX3"  ,{"EF1"       ,          ,"EF1_BAN_FI",                  , "BC6"  ,            ,                                             ,           ,           }   )
   o:TableData("SX3"  ,{"EF1"       ,          ,"EF1_BAN_MO",                  , "BC6"  ,            ,                                             ,           ,           }   )
   o:TableData("SX3"  ,{"EF1"       ,          ,"EF1_CAREPR",                  ,        ,            , 'Positivo() .And. EX400Valid("EF1_CAREPR")' ,           ,           }   )
   o:TableData("SX3"  ,{"EF1"       ,          ,"EF1_CAREJR",                  ,        ,            , 'Positivo() .And. EX400Valid("EF1_CAREJR")' ,           ,           }   )
   o:TableData("SX3"  ,{"EF1"       ,          ,"EF1_PERIPR",                  ,        ,            , 'Positivo() .And. EX400Valid("EF1_PERIPR")' ,           ,           }   )
   o:TableData("SX3"  ,{"EF1"       ,          ,"EF1_PERIJR",                  ,        ,            , 'Positivo() .And. EX400Valid("EF1_PERIJR")' ,           ,           }   )

   o:TableData("SX3"  ,{"EC6"       ,"02"      ,"EC6_TPMODU",                  ,        ,            ,                                             ,"1"        ,           }   )
   o:TableData("SX3"  ,{"EC6"       ,"03"      ,"EC6_ID_CAM",                  ,        ,            ,                                             ,"1"        ,           }   )
   o:TableData("SX3"  ,{"EC6"       ,"04"      ,"EC6_DESC"  ,                  ,        ,            ,                                             ,"1"        ,           }   )
   o:TableData("SX3"  ,{"EC6"       ,"05"      ,"EC6_IDENTC",                  ,        ,            ,                                             ,"1"        ,           }   )
   o:TableData("SX3"  ,{"EC6"       ,"06"      ,"EC6_DESC_I",                  ,        ,            ,                                             ,"1"        ,           }   )
   o:TableData("SX3"  ,{"EC6"       ,"07"      ,"EC6_FINANC",                  ,        ,            ,                                             ,"3"        ,           }   )
   o:TableData("SX3"  ,{"EC6"       ,"08"      ,"EC6_CONTAB",                  ,        ,            ,                                             ,"3"        ,           }   )
   o:TableData("SX3"  ,{"EC6"       ,"09"      ,"EC6_RATEIO",                  ,        ,            ,                                             ,"3"        ,           }   )
   o:TableData("SX3"  ,{"EC6"       ,"10"      ,"EC6_DIAMES",                  ,        ,            ,                                             ,"3"        ,           }   )
   o:TableData("SX3"  ,{"EC6"       ,"12"      ,"EC6_CTA_DB",                  ,        ,"S"         ,                                             ,"3"        ,           }   )
   o:TableData("SX3"  ,{"EC6"       ,"14"      ,"EC6_CTA_CR",                  ,        ,"S"         ,                                             ,"3"        ,           }   )
   o:TableData("SX3"  ,{"EC6"       ,"15"      ,"EC6_COD_HI",                  ,        ,            ,                                             ,"1"        ,           }   )
   o:TableData("SX3"  ,{"EC6"       ,"16"      ,"EC6_DESC_H",                  ,        ,            ,                                             ,"1"        ,           }   )
   o:TableData("SX3"  ,{"EC6"       ,"17"      ,"EC6_NO_CAM",                  ,        ,            ,                                             ,"1"        ,           }   )
   o:TableData("SX3"  ,{"EC6"       ,"18"      ,"EC6_COM_HI",                  ,        ,            ,                                             ,"1"        ,           }   )
   o:TableData("SX3"  ,{"EC6"       ,"20"      ,"EC6_CDBEST",                  ,        ,"S"         ,                                             ,"3"        ,           }   )
   o:TableData("SX3"  ,{"EC6"       ,"22"      ,"EC6_CCREST",                  ,        ,"S"         ,                                             ,"3"        ,           }   )
   o:TableData("SX3"  ,{"EC6"       ,"23"      ,"EC6_EVE_AS",                  ,        ,            ,                                             ,"1"        ,           }   )
   o:TableData("SX3"  ,{"EC6"       ,"24"      ,"EC6_CA_EVE",                  ,        ,            ,                                             ,"1"        ,           }   )
   o:TableData("SX3"  ,{"EC6"       ,"25"      ,"EC6_TXCV"  ,                  ,        ,            ,                                             ,"2"        ,           }   )
   o:TableData("SX3"  ,{"EC6"       ,"26"      ,"EC6_RECDES",                  ,        ,            ,                                             ,"2"        ,           }   )
   o:TableData("SX3"  ,{"EC6"       ,"27"      ,"EC6_NATURE",                  ,        ,            ,                                             ,"2"        ,           }   )
   o:TableData("SX3"  ,{"EC6"       ,"28"      ,"EC6_NATFIN",                  ,        ,            ,                                             ,"2"        ,           }   )
   o:TableData("SX3"  ,{"EC6"       ,"29"      ,"EC6_TPTIT" ,                  ,        ,            ,                                             ,"2"        ,           }   )
   o:TableData("SX3"  ,{"EC6"       ,"30"      ,"EC6_MOTBX" ,                  ,        ,            ,                                             ,"2"        ,           }   )

   //Criação de Folder
   o:TableStruct("SXA",{"XA_ALIAS","XA_ORDEM","XA_DESCRIC" ,"XA_DESCSPA" ,"XA_DESCENG","XA_PROPRI"})
   o:TableData("SXA"  ,{"EC6"     ,"1"       ,"Cadastrais" ,""           ,""          ,"S"        })
   o:TableData("SXA"  ,{"EC6"     ,"2"       ,"Financeiro" ,""           ,""          ,"S"        })
   o:TableData("SXA"  ,{"EC6"     ,"3"       ,"Contabil"   ,""           ,""          ,"S"        })

   //Inclusão de Gatilho
   o:TableStruct("SX7",{"X7_CAMPO"   ,"X7_SEQUENC","X7_REGRA"                          ,"X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE"  ,"X7_CONDIC" ,"X7_PROPRI"})
   o:TableData("SX7"  ,{"EC6_TPCTDB" ,"001"       ,"ECO00GatCC('EC6_TPCTDB', 'CONTA')" ,"EC6_CTA_DB","P"      ,"N"      ,""       ,""        ,""          ,""          ,"S"        })
   o:TableData("SX7"  ,{"EC6_TPCTCR" ,"001"       ,"ECO00GatCC('EC6_TPCTCR', 'CONTA')" ,"EC6_CTA_CR","P"      ,"N"      ,""       ,""        ,""          ,""          ,"S"        })
   o:TableData("SX7"  ,{"EC6_TPESDB" ,"001"       ,"ECO00GatCC('EC6_TPESDB', 'CONTA')" ,"EC6_CDBEST","P"      ,"N"      ,""       ,""        ,""          ,""          ,"S"        })
   o:TableData("SX7"  ,{"EC6_TPESCR" ,"001"       ,"ECO00GatCC('EC6_TPESCR', 'CONTA')" ,"EC6_CCREST","P"      ,"N"      ,""       ,""        ,""          ,""          ,"S"        })

   o:TableData("SX7"  ,{"EC6_CTA_DB" ,"001"       ,"ECO00GatCC('EC6_CTA_DB', 'COMBO')" ,"EC6_TPCTDB","P"      ,"N"      ,""       ,""        ,""          ,""          ,"S"        })
   o:TableData("SX7"  ,{"EC6_CTA_CR" ,"001"       ,"ECO00GatCC('EC6_CTA_CR', 'COMBO')" ,"EC6_TPCTCR","P"      ,"N"      ,""       ,""        ,""          ,""          ,"S"        })
   o:TableData("SX7"  ,{"EC6_CDBEST" ,"001"       ,"ECO00GatCC('EC6_CDBEST', 'COMBO')" ,"EC6_TPESDB","P"      ,"N"      ,""       ,""        ,""          ,""          ,"S"        })
   o:TableData("SX7"  ,{"EC6_CCREST" ,"001"       ,"ECO00GatCC('EC6_CCREST', 'COMBO')" ,"EC6_TPESCR","P"      ,"N"      ,""       ,""        ,""          ,""          ,"S"        })

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO","X3_RESERV"       ,"X3_USADO"     }, 2)
   o:TableData("SX3"  ,{"EF8"       ,"EF8_FORN", NOME+TIPO+USO+DEC, TODOS_MODULOS }   )
   o:TableData("SX3"  ,{"EF8"       ,"EF8_LOJA", NOME+TIPO+USO+DEC, TODOS_MODULOS }   )

Return cTexto