#Include 'Protheus.ch'
/*
Funcao      : UETQCTSX
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 15/10/2014 :: 11:17
*/
*----------------------*
User Function UETQCTSX(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UETQCTSX(o)}} }
   oUpd:cTitulo     := "Adequação de tratamento de Portos/Aeroportos de Origem e Destino no cadastro de Importadores/Clientes"
   oUpd:cDescricao  := "Criação dos campos 'Origem 1' (EXJ_ORI_1), 'Origem 2' (EXJ_ORI_2) e 'Origem 3' (EXJ_ORI_3) no Cadastro de Clientes para que o usuário possa " +;
                       " vincular o porto de origem ao cadastro de cliente, assim como é possível vincular o porto de destino."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETQCTSX(o)
*-------------------------*
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"                     ,"X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EXJ"       ,"ZZ"      ,"EXJ_ORI_1"  ,"C"      ,3           ,0           ,"Origem 1" ,"Origem 1" ,"Origem 1" ,"Origem 1"  ,"Origem 1"  ,"Origem 1"  ,"@!"       ,"EECFBORI(M->EXJ_ORI_1,'1')"   ,EEC_USADO ,""          ,"YR11" ,0         ,TAM+DEC   ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,""          ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EXJ"       ,"ZZ"      ,"EXJ_ORI_2"  ,"C"      ,3           ,0           ,"Origem 2" ,"Origem 2" ,"Origem 2" ,"Origem 2"  ,"Origem 2"  ,"Origem 2"  ,"@!"       ,"EECFBORI(M->EXJ_ORI_2,'2')"   ,EEC_USADO ,""          ,"YR11" ,0         ,TAM+DEC   ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,""          ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EXJ"       ,"ZZ"      ,"EXJ_ORI_3"  ,"C"      ,3           ,0           ,"Origem 3" ,"Origem 3" ,"Origem 3" ,"Origem 3"  ,"Origem 3"  ,"Origem 3"  ,"@!"       ,"EECFBORI(M->EXJ_ORI_3,'3')"   ,EEC_USADO ,""          ,"YR11" ,0         ,TAM+DEC   ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,""          ,""       ,            ,           ,           ,            ,           ,         })
   
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_WHEN"},2)
   o:TableData("SX3"  ,{"EXJ_VIA"   ,".T."    })
   
   o:TableStruct("HELP" ,{"NOME"      ,"PROBLEMA"                                                  ,"SOLUCAO"                              })
   o:TableData("HELP"   ,{"EXJ_ORI_1"  ,"Selecione o porto/aeroporto (origem) que atende o cliente" ,""                                     })
   o:TableData("HELP"   ,{"EXJ_ORI_2"  ,"Selecione o porto/aeroporto (origem) que atende o cliente" ,""                                     })
   o:TableData("HELP"   ,{"EXJ_ORI_3"  ,"Selecione o porto/aeroporto (origem) que atende o cliente" ,""                                     })
   o:TableData("HELP"   ,{"EEC0000001","Origem digitada não esta cadastrado."                      ,"Verifique cadastro de origem/destino."})
   o:TableData("HELP"   ,{"EEC0000002","Origem já digitado."                                       ,"Selecione outro destino."             })
  
   o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"           ,"XB_DESCSPA"          ,"XB_DESCENG"          ,"XB_CONTEM"                         ,"XB_WCONTEM"})
   o:TableData("SXB"  ,{"YR1"     , "4"     ,"01"    ,"03"       ,"Cidade Destino"      ,"Cidade Destino"      ,"Cidade Destino"      ,"YR_CID_DES"                        ,            })
   o:TableData("SXB"  ,{"YR1"     , "4"     ,"01"    ,"04"       ,"Origem"              ,"Origem"              ,"Origem"              ,"YR_ORIGEM"                         ,            })
   o:TableData("SXB"  ,{"YR1"     , "4"     ,"01"    ,"05"       ,"Cidade Origem"       ,"Cidade Origem"       ,"Cidade Origem"       ,"YR_CID_ORI"                        ,            })
   o:TableData("SXB"  ,{"YR1"     , "4"     ,"02"    ,"03"       ,"Origem"              ,"Origem"              ,"Origem"              ,"YR_ORIGEM"                         ,            })
   o:TableData("SXB"  ,{"YR1"     , "4"     ,"02"    ,"04"       ,"Cidade Destino"      ,"Cidade Destino"      ,"Cidade Destino"      ,"YR_CID_DES"                        ,            })
   o:TableData("SXB"  ,{"YR1"     , "4"     ,"02"    ,"05"       ,"Cidade Origem"       ,"Cidade Origem"       ,"Cidade Origem"       ,"YR_CID_ORI"                        ,            }) 
   o:TableData("SXB"  ,{"YR1"     , "6"     ,"01"    ,""         ,""                    ,""                    ,""                    ,"AC100F3VIA(2)"                     ,            }) 

   o:TableData("SXB"  ,{"YR11"    , "1"     ,"01"    ,"DB"       ,"Cadastro de Fretes"  ,"Cadastro de Fretes"  ,"Cadastro de Fretes"  ,"SYR"                               ,            })
   o:TableData("SXB"  ,{"YR11"    , "2"     ,"01"    ,"01"       ,"Via Transporte"      ,"Via Transporte"      ,"Via Transporte"      ,""                                  ,            })
   o:TableData("SXB"  ,{"YR11"    , "2"     ,"02"    ,"03"       ,"Origem"              ,"Origem"              ,"Origem"              ,""                                  ,            })
   o:TableData("SXB"  ,{"YR11"    , "4"     ,"01"    ,"01"       ,"Via Transporte"      ,"Via Transporte"      ,"Via Transporte"      ,"YR_VIA"                            ,            })
   o:TableData("SXB"  ,{"YR11"    , "4"     ,"01"    ,"02"       ,"Origem"              ,"Origem"              ,"Origem"              ,"YR_ORIGEM"                         ,            })
   o:TableData("SXB"  ,{"YR11"    , "4"     ,"01"    ,"03"       ,"Cidade Origem"       ,"Cidade Origem"       ,"Cidade Origem"       ,"YR_CID_ORI"                        ,            })
   o:TableData("SXB"  ,{"YR11"    , "4"     ,"01"    ,"04"       ,"Destino"             ,"Destino"             ,"Destino"             ,"YR_DESTINO"                        ,            })
   o:TableData("SXB"  ,{"YR11"    , "4"     ,"01"    ,"05"       ,"Cidade Destino"      ,"Cidade Destino"      ,"Cidade Destino"      ,"YR_CID_DES"                        ,            })
   o:TableData("SXB"  ,{"YR11"    , "4"     ,"02"    ,"01"       ,"Origem"              ,"Origem"              ,"Origem"              ,"YR_ORIGEM"                         ,            })
   o:TableData("SXB"  ,{"YR11"    , "4"     ,"02"    ,"02"       ,"Cidade Origem"       ,"Cidade Origem"       ,"Cidade Origem"       ,"YR_CID_ORI"                        ,            })
   o:TableData("SXB"  ,{"YR11"    , "4"     ,"02"    ,"03"       ,"Destino"             ,"Destino"             ,"Destino"             ,"YR_DESTINO"                        ,            })
   o:TableData("SXB"  ,{"YR11"    , "4"     ,"02"    ,"04"       ,"Cidade Destino"      ,"Cidade Destino"      ,"Cidade Destino"      ,"YR_CID_DES"                        ,            })
   o:TableData("SXB"  ,{"YR11"    , "4"     ,"02"    ,"05"       ,"Via Transporte"      ,"Via Transporte"      ,"Via Transporte"      ,"YR_VIA"                            ,            })
   o:TableData("SXB"  ,{"YR11"    , "5"     ,"01"    ,""         ,""                    ,""                    ,""                    ,"SYR->YR_ORIGEM"                    ,            })
   o:TableData("SXB"  ,{"YR11"    , "6"     ,"01"    ,""         ,""                    ,""                    ,""                    ,"AC100F3VIA(1)"                     ,            })      


      
Return NIL