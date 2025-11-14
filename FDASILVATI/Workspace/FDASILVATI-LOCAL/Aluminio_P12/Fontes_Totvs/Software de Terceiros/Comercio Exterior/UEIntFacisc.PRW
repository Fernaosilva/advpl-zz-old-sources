#INCLUDE "Average.ch"
#INCLUDE "Protheus.ch"
/*
Funcao      : UEIntFacisc
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Bruno Akyo Kubagawa
Data/Hora   : 08 de outubro de 2010
Revisao     : 
Obs.        : Update para a Versao 11.
*/

*----------------------*
User Function UEIntFacisc(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UEIntFacisc(o)}} }
   oUpd:aDados    := { {|o|AtuE11(o)} }
   oUpd:cTitulo    := "Integração FACISC"
   oUpd:cDescricao := "Neste Update foi implementada melhoria que consiste na criação da rotina IPPEX (EECEI103) com o objetivo de integrar as informações contidas no Easy Export Control (SIGAEEC) com a entidade certificadora de origem online IPPEX (Instituto de Planejamento e Promoção de Comércio Exterior), eliminando a necessidade do exportador redigitá-las, uma vez que, já contidas no sistema, garantindo assim a integridade dos dados.Também foi implementada a rotina Acordo Comercial (EECEI102) com o objetivo de associar comercialmente um grupo de paises com diversas finalidades. O acordo comercial deve ser vinculado a norma.Para utilizar o acordo comercial deve-se vincular a norma ao item do processo onde o país do acordo deverá ser o mesmo informando no embarque."   
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UEIntFacisc(o)
*-------------------------*

   //////////////////////
   //Criação de Indices//
   //////////////////////
   o:TableData("SIX", {"E12"    ,"1"     ,"E12_FILIAL + E12_STATUS + E12_TIPO"                            ,"Status + Tipo"                            ,"Status + Tipo"                            ,"Status + Tipo"                            ,"S"      ,""   ,""         ,"S"       })
   o:TableData("SIX", {"E12"    ,"2"     ,"E12_FILIAL + E12_ARQUIV + E12_PREEMB + E12_STATUS"             ,"Arquivo + Embarque + Status"              ,"Arquivo + Embarque + Status"              ,"Arquivo + Embarque + Status"              ,"S"      ,""   ,""         ,"S"       })
   o:TableData("SIX", {"E12"    ,"3"     ,"E12_FILIAL + E12_ARQUIV + E12_PREEMB + E12_NRINVO + E12_STATUS","Arquivo + Embarque + Nº Invoice + Status" ,"Arquivo + Embarque + Nº Invoice + Status" ,"Arquivo + Embarque + Nº Invoice + Status" ,"S"      ,""   ,""         ,"S"       })
   o:TableData("SIX", {"E12"    ,"4"     ,"E12_FILIAL + E12_PREEMB + E12_NRINVO + E12_ARQTIP"             ,"Embarque + Nº Invoice + Tipo arquivo"     ,"Embarque + Nº Invoice + Tipo arquivo"     ,"Embarque + Nº Invoice + Tipo arquivo"     ,"S"      ,""   ,""         ,"S"       })
   o:TableData("SIX", {"E11"    ,"1"     ,"E11_FILIAL + E11_CODACO + E11_DESRED"                          ,"Acordo Comercial + Descr. Red."           ,"Acordo Comercial + Descr. Red."           ,"Acordo Comercial + Descr. Red."           ,"S"      ,""   ,""         ,"S"       })

   ////////////////////////
   //Criação dos Pergunte//
   ////////////////////////
   o:TableData("SX1", {"EI103A   ","01"            ,"Embarque nº:",         ,           ,"MV_CH01" ,"C"      ,AvSx3("EEC_PREEMB", AV_TAMANHO), ,    ,"G"    ,'NaoVazio() .And. ExistCpo("EEC")' ,"MV_PAR01"      ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          , "EEC"  ,         ,           ,         ,            ,        })
   o:TableData("SX1", {"EI103A   ","02"            ,"Nº Invoice:" ,         ,           ,"MV_CH02" ,"C"      ,AvSx3("EXP_NRINVO", AV_TAMANHO), ,    ,"G"    ,'ValidEmb(MV_PAR01,MV_PAR02)'      ,"MV_PAR02"      ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          , "EXP2" ,         ,           ,         ,            ,        })

   ///////////////////////
   //Criação das tabelas//
   ///////////////////////  
   o:TableData("SX2", {"E12"     ,"\DATA\" ,"E12" + SM0->M0_CODIGO + "0" ,"Histórico de Integração" , "Histórico de Integração" , "Histórico de Integração"                    , ""         , "E"      ,""         ,""         , 0         , ""      , "E12_FILIAL+E12_ARQUIV+E12_DATACR+E12_HORACR", "N"      , 29        ,""          })
   o:TableData("SX2", {"E11"     ,"\DATA\" ,"E11" + SM0->M0_CODIGO + "0" ,"Acordo Comercial"        , "Acordo Comercial"        , "Acordo Comercial"                    , ""         , "C"      ,""         ,""         , 0         , ""      , "E11_FILIAL+E11_CODACO+E11_DESRED"           , "N"      , 29        ,""          })
                                                                                                          
   //////////////////////
   //Criação dos Campos//                                                                                                                    
   //////////////////////  
   //Criação do campo E11 da tabela acordo comercial
   o:TableData("SX3", {"E11"        , "06"      , "E11_INTEGR", "C"      , 10          , 0           , "Integracao"  ,               ,                 , "Integração"               ,                            ,                            , "@!"        , ""         , EEC_USADO    , ""             , ""      , 1         , ORDEM      , ""        , ""          , ""          ,"S"         ,"A"         ,"R"         ,"N"          ,""          ,""            ,""            ,""            ,""           ,""        ,""                                        ,""          ,""          ,""         ,""          ,""         ,""         ,""          ,""         ,""       })
   //Alteração do campo E11 da tabela acordo comercial
   o:TableData("SX3", {"E11"        , "01"      , "E11_FILIAL", "C"      , 2           , 0           , "Filial"      , "Filial"      , "Filial"        , "Filial"                   , "Filial"                   , "Filial"                   , ""          , ""         , NAO_USADO    , ""             , ""      , 1         , ORDEM      , ""        , ""          , ""          ,"N"         ,""          ,"R"         ,"N"          ,""          ,""            ,""            ,""            ,""           ,""        ,""                                        ,""          ,""          ,""         ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableStruct("HELP",{"NOME","PROBLEMA"})
   o:TableData("HELP",{"E11_INTEGR","O Nome da Integração."})
   o:TableData("HELP",{"E11_CODACO","Código do acordo comercial"})
 
   //Criação da tabela para armazenar o histórico de geração dos arquivos 
   o:TableData("SX3", {"E12"        , "01"      , "E12_FILIAL", "C"      , 2           , 0           , "Filial"      , "Filial"      , "Filial"           , "Filial"                  , "Filial"                   , "Filial"                 , ""          , ""         , NAO_USADO    , ""             , ""      , 1         , ORDEM      , ""        , ""          , ""          ,"N"         ,""          ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("SX3", {"E12"        , "02"      , "E12_ARQUIV", "C"      , 52          , 0           , "Arquivo Int.",               ,                    , "Arquivo de integração"   ,                            ,                          , ""          , ""         , EEC_USADO    , ""             , ""      , 1         , ORDEM      , ""        , ""          , ""          ,"S"         ,""          ,"R"         ,""          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("SX3", {"E12"        , "03"      , "E12_TIPO"  , "C"      , 2           , 0           , "Tipo"        ,               ,                    , "Tipo de integração"      ,                            ,                          , ""          , ""         , EEC_USADO    , ""             , ""      , 1         , ORDEM      , ""        , ""          , ""          ,"N"         ,""          ,"R"         ,""          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("SX3", {"E12"        , "04"      , "E12_STATUS", "C"      , 1           , 0           , "Status"      ,               ,                    , "Status do arquivo"       ,                            ,                          , ""          , ""         , EEC_USADO    , ""             , ""      , 1         , USO        , ""        , ""          , ""          ,"N"         ,""          ,"R"         ,""          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("SX3", {"E12"        , "05"      , "E12_PREEMB", "C"      , 20          , 0           , "Prep.Embarq.",               ,                    , "Preparacao embarque"     ,                            ,                          , ""          , ""         , EEC_USADO    , ""             , ""      , 1         , ORDEM      , ""        , ""          , ""          ,"S"         ,""          ,"R"         ,""          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("SX3", {"E12"        , "06"      , "E12_NRINVO", "C"      , 20          , 0           , "Nº Invoice"  ,               ,                    , "Nº Invoice"              ,                            ,                          , ""          , ""         , EEC_USADO    , ""             , ""      , 1         , ORDEM      , ""        , ""          , ""          ,"S"         ,""          ,"R"         ,""          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("SX3", {"E12"        , "07"      , "E12_USUACR", "C"      , 25          , 0           , "Usuário"     ,               ,                    , "Usuário que gerou o arq.",                            ,                          , ""          , ""         , EEC_USADO    , ""             , ""      , 1         , ORDEM      , ""        , ""          , ""          ,"S"         ,""          ,"R"         ,""          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("SX3", {"E12"        , "08"      , "E12_DATACR", "D"      , 8           , 0           , "Data Geração",               ,                    , "Data de geração do arq." ,                            ,                          , ""          , ""         , EEC_USADO    , ""             , ""      , 1         , ORDEM      , ""        , ""          , ""          ,"S"         ,""          ,"R"         ,""          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("SX3", {"E12"        , "09"      , "E12_HORACR", "C"      , 8           , 0           , "Hora Geração",               ,                    , "Hora da geração do arq." ,                            ,                          , ""          , ""         , EEC_USADO    , ""             , ""      , 1         , ORDEM      , ""        , ""          , ""          ,"S"         ,""          ,"R"         ,""          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("SX3", {"E12"        , "10"      , "E12_USUAEN", "C"      , 25          , 0           , "Usuário"     ,               ,                    , "Usuário que enviou arq." ,                            ,                          , ""          , ""         , EEC_USADO    , ""             , ""      , 1         , ORDEM      , ""        , ""          , ""          ,"S"         ,""          ,"R"         ,""          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("SX3", {"E12"        , "11"      , "E12_DATAEN", "D"      , 8           , 0           , "Data Envio"  ,               ,                    , "Data de envio do arquivo",                            ,                          , ""          , ""         , EEC_USADO    , ""             , ""      , 1         , ORDEM      , ""        , ""          , ""          ,"S"         ,""          ,"R"         ,""          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("SX3", {"E12"        , "12"      , "E12_HORAEN", "C"      , 8           , 0           , "Hora Envio"  ,               ,                    , "Hora de envio do arquivo",                            ,                          , ""          , ""         , EEC_USADO    , ""             , ""      , 1         , ORDEM      , ""        , ""          , ""          ,"S"         ,""          ,"R"         ,""          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("SX3", {"E12"        , "13"      , "E12_OBSERV", "C"      , 200         , 0           , "Observação"  ,               ,                    , "Observação pós-envio"    ,                            ,                          , ""          , ""         , EEC_USADO    , ""             , ""      , 1         , ORDEM      , ""        , ""          , ""          ,"S"         ,""          ,"R"         ,""          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("SX3", {"E12"        , "14"      , "E12_ARQTIP", "C"      , 1           , 0           , "Tipo Arquivo",               ,                    , "Tipo Arquivo"            ,                            ,                          , ""          , ""         , EEC_USADO    , ""             , ""      , 1         , ORDEM      , ""        , ""          , ""          ,"N"         ,""          ,"R"         ,""          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("HELP",{"E12_FILIAL","Filial"})
   o:TableData("HELP",{"E12_ARQUIV","Nome do arquivo gerado para a integração"})
   o:TableData("HELP",{"E12_TIPO"  ,"Indica o tipo do serviço."})
   o:TableData("HELP",{"E12_STATUS","Status de envio do arquivo"})
   o:TableData("HELP",{"E12_PREEMB","Processo de embarque"})
   o:TableData("HELP",{"E12_NRINVO","Numero da invoice do embarque"})
   o:TableData("HELP",{"E12_USUACR","Usuario efetuou a criação do arquivo"})
   o:TableData("HELP",{"E12_DATACR","Data de criação do arquivo de integração"})
   o:TableData("HELP",{"E12_HORACR","Hora de criação do arquivo de integração"})
   o:TableData("HELP",{"E12_USUAEN","Usuario que efetuou o envio do arquivo de integração"})
   o:TableData("HELP",{"E12_DATAEN","Data de envio efetuado do arquivo de integração"})
   o:TableData("HELP",{"E12_HORAEN","Hora de envio do arquivo de integração"})
   o:TableData("HELP",{"E12_OBSERV","Observação do arquivo após o envio."})
   o:TableData("HELP",{"E12_ARQTIP","Tipo do arquivo, é Fatura ou Certificado de Origem"})
   
   //Criação do campo EEI da tabela acordo comercial
   o:TableData("SX3", {"EEI"        , "12"      , "EEI_ACCOME", "C"      , 02          , 0           , "Acordo Com." ,               ,                 , "Cód. Acordo Comercial"    ,                            ,                            , ""          , ""         , EEC_USADO    , ""             , "EECE11", 1         , ORDEM      , ""        , ""          , ""          ,"S"         ,"A"         ,"R"         ,"N"          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,"N"     ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("HELP",{"EEI_ACCOME","Acordo comercial ao qual a norma de origem está vinculada"})

   // Alteração para o campo da tabela EXN
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_USADO","X3_BROWSE"},2)
   o:TableData("SX3", {"EXN"        , "07"      , "EXN_ACORDO", "C"   ,2           ,NAO_USADO ,"N"})
   o:TableData("HELP",{"EXN_ACORDO","Código do acordo comercial"})
   
   //////////////////////////////
   //Criação do consulta padrão//
   //////////////////////////////  
   o:TableData("SXB", {"EXP2" ,;                                 //Alias
               "1" ,;                                    //Tipo
               "01",;                                    //Sequência
               "DB",;                                    //Coluna
               "N.º Invoice",;                           //Descrição
               "N.º Invoice",;                           //Desc. Espanhol
               "N.º Invoice",;                           //Desc. Inglês
               "EXP",;                                   //Contém
               ""})                                      //WContém
             
   o:TableData("SXB", {"EXP2" ,;                                 //Alias
               "2" ,;                                    //Tipo  
               "01",;                                    //Sequência 
               "01",;                                    //Coluna
               "N.º Invoice",;                           //Descrição
               "N.º Invoice",;                           //Desc. Espanhol
               "N.º Invoice",;                           //Desc. Inglês
               "",;                                      //Contém
               ""})                                      //WContém

   o:TableData("SXB", {"EXP2" ,;                                 //Alias
               "4" ,;                                    //Tipo
               "01",;                                    //Sequência 
               "01",;                                    //Coluna
               "N.º Invoice",;                           //Descrição
               "N.º Invoice",;                           //Desc. Espanhol
               "N.º Invoice",;                           //Desc. Inglês
               "EXP_NRINVO",;                            //Contém
               ""})                                      //WContém

   o:TableData("SXB", {"EXP2" ,;                                 //Alias
               "5" ,;                                    //Tipo  
               "01",;                                    //Sequência 
               "",;                                      //Coluna
               "",;                                      //Descrição
               "",;                                      //Desc. Espanhol
               "",;                                      //Desc. Inglês
               "EXP->EXP_NRINVO",;                       //Contém
               ""})                                      //WContém

   o:TableData("SXB", {"EXP2" ,;                                 //Alias
               "6" ,;                                    //Tipo  
               "01",;                                    //Sequência 
               "",;                                      //Coluna
               "",;                                      //Descrição
               "",;                                      //Desc. Espanhol
               "",;                                      //Desc. Inglês
               "EXP_FILIAL + EXP_PREEMB == xFilial('EXP') + EEC->EEC_PREEMB",;//Contém
               ""})                                      //WContém               

   o:TableData("SXB", {"EEI" ,;                                 //Alias
               "3" ,;                                    //Tipo  
               "01",;                                    //Sequência 
               "01",;                                      //Coluna
               "Cadastra Novo",;                                      //Descrição
               "Incluye Nuevo",;                                      //Desc. Espanhol
               "Add New",;                                      //Desc. Inglês
               "01#EECAT180(3)",;//Contém
               ""})                                      //WContém               


   ///////////////////////////
   //// Inclusão de Menu  ////
   ///////////////////////////
   //Estrutura padrao:   MODULO   ,FUNÇÃO    ,CAMINHO                     ,FUNÇÃO SUPERIOR, TITULO PORT.         ,TITULO ESP.          ,TITULO ENG.                       ,TIPO,TABELAS,ACCESS      ,OWNER
   o:TableData("MENU",{"SIGAEEC","EECEI103" ,{"&Miscelanea"}              ,               ,{"Integração - Ippex" ,"Integração - Ippex" ,"Integração - Ippex"             },"1" ,{"E12"},"xxxxxxxxxx","0"  })
   

   /////////////////////////////////////////////////////////
   //// Carga de Dados, para qualquer tabela do sistema ////
   /////////////////////////////////////////////////////////
   o:TableStruct("E11",{"E11_FILIAL"   , "E11_CODACO" , "E11_DESRED"      , "E11_DESCRI"      , "E11_DOBRIG" , "E11_INTEGR"},1)
   o:TableData("E11"  ,{ xFilial("E11"), "01"         , "ACE 02"          , "ACE 02"          , "2"          , "FACISC"    })
   o:TableData("E11"  ,{ xFilial("E11"), "02"         , "ACE 14"          , "ACE 14"          , "2"          , "FACISC"    })
   o:TableData("E11"  ,{ xFilial("E11"), "03"         , "ACE 18"          , "ACE 18"          , "2"          , "FACISC"    })
   o:TableData("E11"  ,{ xFilial("E11"), "04"         , "ACE 35"          , "ACE 35"          , "2"          , "FACISC"    })
   o:TableData("E11"  ,{ xFilial("E11"), "05"         , "ACE 36"          , "ACE 36"          , "2"          , "FACISC"    })
   o:TableData("E11"  ,{ xFilial("E11"), "06"         , "ACE 38"          , "ACE 38"          , "2"          , "FACISC"    })
   o:TableData("E11"  ,{ xFilial("E11"), "07"         , "ACE 53"          , "ACE 53"          , "2"          , "FACISC"    })
   o:TableData("E11"  ,{ xFilial("E11"), "08"         , "ACE 55"          , "ACE 55"          , "2"          , "FACISC"    })
   o:TableData("E11"  ,{ xFilial("E11"), "09"         , "ACE 58"          , "ACE 58"          , "2"          , "FACISC"    })
   o:TableData("E11"  ,{ xFilial("E11"), "10"         , "ACE 59"          , "ACE 59"          , "2"          , "FACISC"    })
   o:TableData("E11"  ,{ xFilial("E11"), "11"         , "ACE 62"          , "ACE 62"          , "2"          , "FACISC"    })
   o:TableData("E11"  ,{ xFilial("E11"), "12"         , "ANEXO III"       , "ANEXO III"       , "2"          , "FACISC"    })
   o:TableData("E11"  ,{ xFilial("E11"), "13"         , "ANEXO INDIA"     , "ANEXO INDIA"     , "2"          , "FACISC"    })
   o:TableData("E11"  ,{ xFilial("E11"), "14"         , "APTR 04"         , "APTR 04"         , "2"          , "FACISC"    })
   o:TableData("E11"  ,{ xFilial("E11"), "16"         , "COMUM"           , "COMUM"           , "2"          , "FACISC"    })
   o:TableData("E11"  ,{ xFilial("E11"), "17"         , "COMUM 2"         , "COMUM 2"         , "2"          , "FACISC"    })
   o:TableData("E11"  ,{ xFilial("E11"), "18"         , "COTTON AND SILK" , "COTTON AND SILK" , "2"          , "FACISC"    })
   o:TableData("E11"  ,{ xFilial("E11"), "19"         , "HANDICRAFT"      , "HANDICRAFT"      , "2"          , "FACISC"    })
   o:TableData("E11"  ,{ xFilial("E11"), "20"         , "ISRAEL"          , "ISRAEL"          , "2"          , "FACISC"    })
   
   
Return NIL
