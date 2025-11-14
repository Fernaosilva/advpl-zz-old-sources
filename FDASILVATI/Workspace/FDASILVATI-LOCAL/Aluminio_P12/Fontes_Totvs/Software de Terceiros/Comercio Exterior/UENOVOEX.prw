/*
Funcao      : UENovoEx
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : 
Data/Hora   : 
Revisao     : 
Obs.        : 
*/

*----------------------*
Function U_UENovoEx(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd          	:= AVUpdate01():New()
   oUpd:aChamados	:= { {EEC, {|o| UENovoEx(o)        }},;
                         {EEC, {|o| CriaDirEasyLink(o)  }},;
                         {EEC, {|o| CriaXMLEasyLink(o)  }},;
                         {EEC, {|o| CriaMenuEasyLink(o) }} } 
   oUpd:aDados		:= { {|o| AtuEasyLink(o) } , {|o|AtuEED(o)}, {|o|AtuSX5(o)}} 
   oUpd:aChkFlags   := {{"EECFLAGS","NOVOEX"}}
   oUpd:cTitulo     := "Integração Siscomex Exportação Web"
   oUpd:cDescricao  := "Este Update Implementa a nova rotina de integração com o portal Siscomex Exportação Web que consiste em disponibilizar tratamento para geração de arquivo denominado lote, com informações pertinentes à solicitação de Registro de Exportação para envio ao portal Siscomex Exportação Web, plataforma disponibilizada pelo Governo Federal para geração de Registros de Exportação em substituição ao sistema anterior."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UENovoEx(o)
*-------------------------*

   //////////////////////
   //Criação de Indices//
   //////////////////////
   
  
   o:TableStruct("SIX",{ "INDICE","ORDEM" ,"CHAVE"                  ,"DESCRICAO" ,"DESCSPA"   ,"DESCENG"   ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ"})
   o:TableData("SIX"  ,{"EYU"    ,"1"    ,"EYU_FILIAL+EYU_PREEMB+EYU_SEQEMB+EYU_TIPO+EYU_CNPJ+EYU_POSIPI+EYU_ATOCON+EYU_SEQED3" ,"Processo + Seq.Embarq. + Tipo + CNPJ Fabr. + NCM + Ato Concesso + Seq. Ato" , ""       , ""       , ""      , ""  , ""        , "S"      })
   o:TableData("SIX"  ,{"EWI"    ,"1"    ,"EWI_FILIAL+EWI_PREEMB+EWI_SEQEMB+EWI_TIPO+EWI_CNPJ+EWI_POSIPI+EWI_ATOCON+EWI_SEQED3" ,"Processo + Seq.Embarq. + Tipo + CNPJ Fabr. + NCM + Ato Concesso + Seq. Ato" , ""       , ""       , ""      , ""  , ""        , "S"      })
   o:TableData("SIX"  ,{"EWJ"    ,"1"    ,"EWJ_FILIAL+EWJ_ID"                                                                   ,"ID. Cont. "                                                                 , ""       , ""       , ""      , ""  , ""        , "S"      })
   o:TableData("SIX"  ,{"EWJ"    ,"2"    ,"EWJ_FILIAL+EWJ_STATUS+EWJ_ID"                                                        ,"Status+ID"                                                                  , ""       , ""       , ""      , ""  , ""        , "S"      })
   o:TableData("SIX"  ,{"EWJ"    ,"3"    ,"EWJ_FILIAL+EWJ_ARQENV"                                                               ,"Arq. XML"                                                                   , ""       , ""       , ""      , ""  , ""        , "S"      })
   o:TableData("SIX"  ,{"EWK"   , "1"    , "EWK_FILIAL + EWK_ID + EWK_SEQRE"                                                    , "Filial + ID + Seq."                                                        , ""       , ""       , ""      , ""  , ""        , "S"      })
   o:TableData("SIX"  ,{"EWL"   , "1"    , "EWL_FILIAL + EWL_ID + EWL_SEQRE + EWL_SEQITE"                                       , "Filial + ID + Seq. + Seq. Item"                                            , ""       , ""       , ""      , ""  , ""        , "S"      })
   o:TableData("SIX"  ,{"EWM"   , "1"    , "EWM_FILIAL + EWM_ID + EWM_SEQRE + EWM_SEQDB"                                        , "Filial + ID + Seq. + Seq. Drawback"                                        , ""       , ""       , ""      , ""  , ""        , "S"      })
   o:TableData("SIX"  ,{"EWN"   , "1"    , "EWN_FILIAL + EWN_ID + EWN_SEQRE + EWN_SEQDB + EWN_SEQNF"                            , "Filial + ID + Seq. + Seq. Drawback + Seq. NF"                              , ""       , ""       , ""      , ""  , ""        , "S"      })
   o:TableData("SIX"  ,{"EWO"   , "1"    , "EWO_FILIAL + EWO_ID + EWO_SEQRE + EWO_SEQFAB"                                       , "Filial + ID + Seq. + Seq. Fabricante"                                      , ""       , ""       , ""      , ""  , ""        , "S"      })
   o:TableData("SIX"  ,{"EWP"   , "1"    , "EWP_FILIAL + EWP_PREEMB + EWP_SEQEMB + EWP_ID + EWP_SEQRE + EWP_SEQITE"             , "Filial + Processo + Seq. Embarque + ID + Seq. + Seq. Item"                 , ""       , ""       , ""      , ""  , ""        , "S"      })
   o:TableData("SIX"  ,{"EWP"   , "2"    , "EWP_FILIAL + EWP_ID + EWP_SEQRE"                                                                , "Filial + Processo + Seq. Embarque + ID + Seq. + Seq. Item"     , ""       , ""       , ""      , ""  , ""        , "S"      })
   o:TableData("SIX"  ,{"EWQ"    ,"1"    ,"EWQ_FILIAL+EWQ_USER+EWQ_ROTORI+EWQ_PARAM"                                            , "Usuário+Origem+Parâmetro"                                                  , ""       , ""       , ""      , ""  , ""        , "S"      })
   o:TableData("SIX"  ,{"EWQ"    ,"2"    ,"EWQ_FILIAL+EWQ_ROTORI+EWQ_PARAM"                                                     , "Origem+Parâmetro"                                                          , ""       , ""       , ""      , ""  , ""        , "S"      })
   o:TableData("SIX"  ,{"SAH"    ,"3"    ,"AH_FILIAL+AH_COD_SIS"                                                                , "Codigo Siscomex"                                                           , ""       , ""       , "S"     , ""  , ""        , "S"      })

   ///////////////////////
   //Criação das tabelas//
   ///////////////////////  
   o:TableStruct("SX2",{"X2_CHAVE","X2_PATH","X2_ARQUIVO"             ,"X2_NOME"                  ,"X2_NOMESPA"               ,"X2_NOMEENG"               ,"X2_ROTINA","X2_MODO","X2_DELET","X2_TTS","X2_UNICO"              ,"X2_PYME","X2_MODULO"})
   o:TableData("SX2"  ,{"EWI"     ,"\DATA\" , "EWI"+SM0->M0_CODIGO+"0" , "Notas Fiscais Fabricante"      , ""          , ""          ,""          , "E"      , ""        , ""      , ""                                                                                    , "N"       , "29"         })
   o:TableData("SX2"  ,{"EWJ"     ,"\DATA\" , "EWJ"+SM0->M0_CODIGO+"0" , "Lotes - Registro de Exportação", ""          , ""          , ""         , "E"      , ""        , ""      , "EWJ_FILIAL + EWJ_ID"                                                                 , "N"       , "29"         })
   o:TableData("SX2"  ,{"EWK"    , "\DATA\" , "EWK"+SM0->M0_CODIGO+"0" , "Agrupamentos de RE"            , ""          , ""          , ""         , "E"      , ""        , ""      , "EWK_FILIAL + EWK_ID + EWK_SEQRE"                                                     , "N"       , "29"         })
   o:TableData("SX2"  ,{"EWL"    , "\DATA\" , "EWL"+SM0->M0_CODIGO+"0" , "Mercadorias do RE"             , ""          , ""          , ""         , "E"      , ""        , ""      , "EWL_FILIAL + EWL_ID + EWL_SEQRE + EWL_SEQITE"                                        , "N"       , "29"         })
   o:TableData("SX2"  ,{"EWM"    , "\DATA\" , "EWM"+SM0->M0_CODIGO+"0" , "A.C. Drawback do RE"           , ""          , ""          , ""         , "E"      , ""        , ""      , "EWM_FILIAL + EWM_ID + EWM_SEQRE + EWM_SEQDB"                                         , "N"       , "29"         })
   o:TableData("SX2"  ,{"EWN"    , "\DATA\" , "EWN"+SM0->M0_CODIGO+"0" , "Notas Fiscais Drawback do RE"  , ""          , ""          , ""         , "E"      , ""        , ""      , "EWN_FILIAL + EWN_ID + EWN_SEQRE + EWN_SEQDB + EWN_SEQNF"                             , "N"       , "29"         })
   o:TableData("SX2"  ,{"EWO"    , "\DATA\" , "EWO"+SM0->M0_CODIGO+"0" , "Fabricantes do RE"             , ""          , ""          , ""         , "E"      , ""        , ""      , "EWO_FILIAL + EWO_ID + EWO_SEQRE + EWO_SEQFAB"                                        , "N"       , "29"         })
   o:TableData("SX2"  ,{"EWP"    , "\DATA\" , "EWP"+SM0->M0_CODIGO+"0" , "Item do Embarque x RE"         , ""          , ""          , ""         , "E"      , ""        , ""      , "EWP_FILIAL + EWP_PREEMB + EWP_SEQEMB + EWP_ID + EWP_SEQRE + EWP_SEQITE"              , "N"       , "29"         })
   o:TableData("SX2"  ,{"EWQ"     ,"\DATA\" , "EWQ"+SM0->M0_CODIGO+"0" , "Parâmetros - Módulos Easy"     , ""          , ""          , ""         , "E"      , ""        , ""      , "EWQ_FILIAL + EWQ_USER + EWQ_ROTORI + EWQ_PARAM"                                      , "N"       , "29"         })

   //////////////////////
   //Criação dos Campos//                                                                                                                    
   //////////////////////   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG"        ,"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD"})
   //o:TableData("SX3"  ,{"EYG"       ,"01"      ,"EYG_FILIAL","C"      ,2           ,0           ,"Filial"   ,"Filial"   ,"Filial do Sistema", "Filial"   ,"Filial"    ,"Filial"    , ""         ,""        ,NAO_USADO ,""          ,""     ,0         ,TAM+DEC+OBRIGAT,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   //*** Alterações
   o:TableData("SX3"  ,{             ,"12"       ,"EYU_SEQED3"     ,          ,             ,             ,               ,               ,                      ,                            ,                                ,                         ,                           ,                   ,EEC_USADO   ,                 ,        ,           ,                ,             ,            ,            ,            ,            ,            ,            ,            ,               ,              ,             ,             ,'AE109WhenAto("EYU_SEQED3")',            ,               ,            ,            ,            ,           ,            ,            ,                     })
   o:TableData("SX3"  ,{             ,           ,"EYU_ATOCON"     ,          ,             ,             ,               ,               ,                      ,                            ,                                ,                         ,"99999999999"              ,                   ,            ,                 ,        ,           ,                ,             ,            ,            ,            ,            ,            ,            ,            ,               ,              ,             ,             ,'AE109WhenAto("EYU_ATOCON")',            ,               ,            ,            ,            ,           ,            ,            ,                     })
   o:TableData("SX3"  ,{             ,"13"       ,"EYU_PROD"       ,          ,             ,             ,               ,               ,                      ,                            ,                                ,                         ,                           ,                   ,            ,                 ,        ,           ,                ,             ,            ,            ,            ,            ,            ,            ,            ,               ,              ,             ,             ,                            ,            ,               ,            ,            ,            ,           ,            ,            ,                     })
   o:TableData("SX3"  ,{             ,"14"       ,"EYU_VM_DES"     ,          ,             ,             ,               ,               ,                      ,                            ,                                ,                         ,                           ,                   ,            ,                 ,        ,           ,                ,             ,            ,            ,            ,            ,            ,            ,            ,               ,              ,             ,             ,                            ,            ,               ,            ,            ,            ,           ,            ,            ,                     })
   o:TableData("SX3"  ,{             ,"15"       ,"EYU_POSIPI"     ,          ,             ,             ,               ,               ,                      ,                            ,                                ,                         ,                           ,                   ,            ,                 ,        ,           ,                ,             ,            ,            ,            ,            ,            ,            ,            ,               ,              ,             ,             ,                            ,            ,               ,            ,            ,            ,           ,            ,            ,                     })
   o:TableData("SX3"  ,{             ,"16"       ,"EYU_NCMDES"     ,          ,             ,             ,               ,               ,                      ,                            ,                                ,                         ,                           ,                   ,            ,                 ,        ,           ,                ,             ,            ,            ,            ,            ,            ,            ,            ,               ,              ,             ,             ,                            ,            ,               ,            ,            ,            ,           ,            ,            ,                     })
   o:TableData("SX3"  ,{             ,"17"       ,"EYU_NCM_UM"     ,          ,             ,             ,               ,               ,                      ,                            ,                                ,                         ,                           ,                   ,            ,                 ,        ,           ,                ,             ,            ,            ,            ,            ,            ,            ,            ,               ,              ,             ,             ,                            ,            ,               ,            ,            ,            ,           ,            ,            ,                     })
   o:TableData("SX3"  ,{             ,"18"       ,"EYU_QTD"        ,          ,             ,             ,               ,               ,                      ,                            ,                                ,                         ,                           ,                   ,            ,                 ,        ,           ,                ,             ,            ,            ,            ,            ,            ,            ,            ,               ,              ,             ,             ,                            ,            ,               ,            ,            ,            ,           ,            ,            ,                     })
   o:TableData("SX3"  ,{             ,"19"       ,"EYU_UMPROD"     ,          ,             ,             ,               ,               ,                      ,                            ,                                ,                         ,                           ,                   ,            ,                 ,        ,           ,                ,             ,            ,            ,            ,            ,            ,            ,            ,               ,              ,             ,             ,                            ,            ,               ,            ,            ,            ,           ,            ,            ,                     })
   o:TableData("SX3"  ,{             ,"20"       ,"EYU_QTDPROD"    ,          ,             ,             ,               ,               ,                      ,                            ,                                ,                         ,                           ,                   ,            ,                 ,        ,           ,                ,             ,            ,            ,            ,            ,            ,            ,            ,               ,              ,             ,             ,                            ,            ,               ,            ,            ,            ,           ,            ,            ,                     })
   o:TableData("SX3"  ,{             ,"21"       ,"EYU_MOEDA"      ,          ,             ,             ,               ,               ,                      ,                            ,                                ,                         ,                           ,                   ,            ,                 ,        ,           ,                ,             ,            ,            ,            ,            ,            ,            ,            ,               ,              ,             ,             ,                            ,            ,               ,            ,            ,            ,           ,            ,            ,                     })
   o:TableData("SX3"  ,{             ,"22"       ,"EYU_DTNF"       ,          ,             ,             ,               ,               ,                      ,                            ,                                ,                         ,                           ,                   ,            ,                 ,        ,           ,                ,             ,            ,            ,            ,            ,            ,            ,            ,               ,              ,             ,             ,                            ,            ,               ,            ,            ,            ,           ,            ,            ,                     })
   o:TableData("SX3"  ,{             ,"23"       ,"EYU_VALOR"      ,          ,             ,             ,               ,               ,                      ,                            ,                                ,                         ,                           ,                   ,            ,                 ,        ,           ,                ,             ,            ,            ,            ,            ,            ,            ,            ,               ,              ,             ,             ,                            ,            ,               ,            ,            ,            ,           ,            ,            ,                     })
   //OAP - Adequação dos Enquadramentos
   o:TableData("SX3"  ,{"EED"        , "04"     , "EED_DESABI" ,"C"      , 1          , 0           ,"Desab. Rec"  ,""            , ""             ,"Desabilita Enquadramento"  , ""                        , ""                        , "@!"        , ""                                                     , NAO_USADO , ""         , ""    , 1         ,""             , ""       , ""         , ""         , "N"        , ""        , ""         , ""         , ""         , "1=Sim;2=Nao" , ""         , ""         , ""         , ""                                                           , ""        , ""        , ""        , "N"     , ""         , ""        , "N"       , "N"        , "N"       }) 
   o:TableData("SX3"  ,{"EED"        , "05"     , "EED_CODVIN" ,"C"      , 150        , 0           ,"Cod. Vincu"  ,""            , ""             ,"Código Vinculado"          , ""                        , ""                        , "@!"        , ""                                                     , NAO_USADO , ""         , ""    , 1         ,""             , ""       , ""         , ""         , "N"        , ""        , ""         , ""         , ""         , ""            , ""         , ""         , ""         , ""                                                           , ""        , ""        , ""        , "N"     , ""         , ""        , "N"       , "N"        , "N"       }) 

   //OAP - Adequção dos Enquadramentos                             
   o:TableData("SX3"  ,{"EEC"	     , "95"     , "EEC_ENQCOD" ,"C"      ,            , 0           ,"Cod.Enquadra","Cod.Encuadr.", "Classif.Code" , "Codigo enquadramento"     ,"Codigo encuadramiento"    ,"Classification Code"      ,    	      ,"VAZIO().OR.EXISTCPO('EED')"                            , EEC_USADO ,            ,       ,           ,               ,          ,            ,            ,    		  ,           ,            ,            ,            ,               ,            ,            ,            , "lALTERA"                                                    ,           ,           , "5"       ,         ,            ,           ,           ,            ,              })       	
   o:TableData("SX3"  ,{"EEC"        , "94"     , "EEC_ENQCOX" ,"C"      ,            , 0           ,"Enq.DrawBack","Enc.DrawBack", "Drawb.Class." , "Cod. Enq. p/ R.E.DrawBack","Cod. Enc. p/ R.E.DrawBack","Clas.Cod.for Drawback R.E",     	      ,"VAZIO().OR.EXISTCPO('EED')"                            , EEC_USADO ,            ,       ,           ,               ,          ,            ,            ,            ,           ,            ,            ,            ,               ,            ,	           ,   	        , "lALTERA"                                                    ,           ,           , "5"       ,         ,            ,           ,           ,            ,    	      })
   o:TableData("SX3"  ,{"EEC"        , "96"     , "EEC_ENQCO1" ,"C"      ,            , 0           ,"Cod.Enq.2"   ,"Cod.Enc.2"   , "Classi.Cod.2" , "Codigo enquadramento 2"   ,"Codigo encuadramiento 2"  ,"Classification Code 2"    ,             ,"VAZIO().OR.EXISTCPO('EED').AND.AE100CRIT('EEC_ENQCO1')", EEC_USADO ,   	        ,       ,           ,             	,          ,            ,            ,    		  ,           ,            ,            ,            ,               ,            ,            ,            , "lALTERA.AND.!Empty(M->EEC_ENQCOD)"                          ,           ,           , "5"       ,         ,            ,           ,           ,            ,              })
   o:TableData("SX3"  ,{"EEC"        , "97"     , "EEC_ENQCO2" ,"C"      ,            , 0           ,"Cod.Enq.3"   ,"Cod.Enc.3"   , "Classi.Cod.3" , "Codigo enquadramento 3"   ,"Codigo encuadramiento 3"  ,"Classification Code 3"    ,             ,"VAZIO().OR.EXISTCPO('EED').AND.AE100CRIT('EEC_ENQCO2')", EEC_USADO ,   	        ,       ,           ,             	,          ,            ,            ,    		  ,           ,            ,            ,            ,               ,            ,            ,            , "lALTERA.AND.!Empty(M->EEC_ENQCOD)"                          ,           ,           , "5"       ,         ,            ,           ,           ,            ,              })
   o:TableData("SX3"  ,{"EEC"        , "98"     , "EEC_ENQCO3" ,"C"      ,            , 0           ,"Cod.Enq.4"   ,"Cod.Enc.4"   , "Classi.Cod.4" , "Codigo enquadramento 4"   ,"Codigo encuadramiento 4"  ,"Classification Code 4"    ,             ,"VAZIO().OR.EXISTCPO('EED').AND.AE100CRIT('EEC_ENQCO3')", EEC_USADO ,   	        ,       ,           ,               ,          ,            ,            ,    		  ,           ,            ,            ,            ,               ,            ,            ,            , "lALTERA.AND.!Empty(M->EEC_ENQCOD).AND.Empty(M->EEC_ENQCOX)" ,           ,           , "5"       ,         ,            ,           ,           ,            ,              })
   o:TableData("SX3"  ,{"EEC"        , "99"     , "EEC_ENQCO4" ,"C"      ,            , 0           ,"Cod.Enq.5"   ,"Cod.Enc.5"   , "Classi.Cod.5" , "Codigo enquadramento 5"   ,"Codigo encuadramiento 5"  ,"Classification Code 5"    ,             , ""                                                     , NAO_USADO , ""         , ""    , 1         ,""             , ""       , ""         , ""         , "N"        , ""        , ""         , ""         , ""         , ""            , ""         , ""         , ""         , ""                                                           , ""        , ""        , ""        , "N"     , ""         , ""        , "N"       , "N"        , "N"          }) 
   o:TableData("SX3"  ,{"EEC"        , "A0"     , "EEC_ENQCO5" ,"C"      ,            , 0           ,"Cod.Enq.6"   ,"Cod.Enc.6"   , "Classi.Cod.6" , "Codigo enquadramento 6"   ,"Codigo encuadramiento 6"  ,"Classification Code 6"    ,             , ""                                                     , NAO_USADO , ""         , ""    , 1         ,""             , ""       , ""         , ""         , "N"        , ""        , ""         , ""         , ""         , ""            , ""         , ""         , ""         , ""                                                           , ""        , ""        , ""        , "N"     , ""         , ""        , "N"       , "N"        , "N"          }) 
                                  
   //OAP - Adequação do Lote
   o:TableData("SX3"  ,{"EWJ"        , "20"     , "EWJ_CODERR" , "C"     , 6          , 0           ,"Cod. Erros." , "Cod. Erros.",  "Cod. Erros." , "Codigo Memo Erros."       , "Codigo Memo Erros."      ,"Codigo Memo Erros."       , ""          , ""                                                     , NAO_USADO , ""         , ""   , 1         , ""            , ""       , ""         , ""         , "S"       , ""         , "R"        , "N"        , ""            , ""         , ""         , ""          , ""                                                          , ""        , ""        , ""        , ""      , ""         , ""        , ""        , ""         , ""        , ""         })   
   o:TableData("SX3"  ,{"EWJ"        , "21"     , "EWJ_ERROS"  , "M"     , 60         , 0           ,"Erros "      ,"Erros"       , "Erros"        , "Erros na Geracao do Lote" ,"Erros na Geracao do Lote" ,"Erros na Geracao do Lote" , ""          , ""                                                     , EEC_USADO , ""         , ""   , 1         , ""            , ""       , ""         , ""         , "S"       , ""         , "V"        , "N"        , ""            , ""         , ""         , ""          , ""                                                          , ""        , ""        , ""        , ""      , ""         , ""        , ""        , ""         , ""        , ""         })  
   
   //GFP - 25/07/2012 - Categoria de Cota
   o:TableStruct("SX5",{"X5_FILIAL"   ,"X5_TABELA","X5_CHAVE","X5_DESCRI"                  ,"X5_DESCSPA"                 ,"X5_DESCENG"                 })
   o:TableData("SX5"  ,{xFilial("SX5"),"YY"       ,"00001"   ,"COTA FRANGO"                ,"COTA FRANGO"                ,"COTA FRANGO"                })
   o:TableData("SX5"  ,{xFilial("SX5"),"YY"       ,"00021"   ,"COTA FRANGO - FIFO (80300)" ,"COTA FRANGO - FIFO (80300)" ,"COTA FRANGO - FIFO (80300)" })

   //OAP - Adequação de Parametro para o uso do NovoEX
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                         ,"X6_DSCSPA"                                         ,"X6_DSCENG"                                           ,"X6_DESC1"                                               ,"X6_DSCSPA1"                                        ,"X6_DSCENG1"                                        ,"X6_DESC2"                                          ,"X6_DSCSPA2"                                        ,"X6_DSCENG2"                                        ,"X6_CONTEUD"         ,"X6_CONTSPA"         ,"X6_CONTENG"         ,"X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{ "  "      ,"MV_AVG0201" ,"C"      ,"Permitir o uso do NovoEx.  "                        ,"Permitir o uso do NovoEx.  "                       ,"Permitir o uso do NovoEx  "                          ,"1=Permite; 2=Rejeita; 3=Pergunta "                      ,"1=Permite; 2=Rejeita; 3=Pergunta "                 ,"1=Permite; 2=Rejeita; 3=Pergunta "                 ," "                                                 ," "                                                 ," "                                                 ,"1"                  ,"1"                  ,"1"                  ,"S"        ,"S"      })
   o:TableData("SX6"  ,{ "  "      ,"MV_AVG0132" ,"L"      ,"Define se o sistema irá gerar Log do ambiente ao"   ,"Define si el sistema generara log del entorno al"  ,"It defines if the system will generate log of the"   ,"encontrar erro nas contratações de serviços."           ,"encontrar errores en las contrataciones de servici","environment when finding error in serv. contr."    ,""                                                  ,""                                                  ,""                                                  ,".F."                ,".F."                ,".F."                ,"S"        ,"S"      })
   o:TableData("SX6"  ,{ "  "      ,"MV_AVG0135" ,"C"      ,"Define o diretório padrão de armazenamento dos arq" ,"Define el directorio estandar de almacenamiento de","It defines the warehouse standard directory for"     ,"arquivos XML utlizados pelo EasyLink"                   ,"los archivos XML utilizados por el EasyLink."      ,"XML files used by EasyLink."                       ,""                                                  ,""                                                  ,""                                                  ,"\comex\easylink\xml","\comex\easylink\xml","\comex\easylink\xml","S"        ,"S"      })
   o:TableData("SX6"  ,{ "  "      ,"MV_AVG0197" ,"C"      ,"Permitir quebra de vários anexos por RE no envio  " ,"Permitir quebra de vários anexos por RE no envio  ","Permitir quebra de vários anexos por RE no envio  "  ,"ao Siscomex Exportação Web. 1=Sempre permitir; "        ,"ao Siscomex Exportação Web. 1=Sempre permitir; "   ,"ao Siscomex Exportação Web. 1=Sempre permitir; "   ,"2=Nunca permitir; 3=Deixar o usuário decidir      ","2=Nunca permitir; 3=Deixar o usuário decidir      ","2=Nunca permitir; 3=Deixar o usuário decidir"      ,"2"                  ,"2"                  ,"2"                  ,"S"        ,"S"      })
   o:TableData("SX6"  ,{ "  "      ,"MV_AVG0212" ,"C"      ,"Separar Mercadorias do RE quando o agrupamento"     ,"Separe el RE Productos cuando la articulación"     ,"RE Separate Products when the joint "                ," utilizar NCM. 1=Sempre separar; "                      ," utilizar NCM. 1=Siempre por separado; "           ," use NCM. 1=Always Separate; "                     ,"2=Nunca separar; 3=Deixar o usuário decidir       ","2=Nunca por separado; 3=Deje que el usuario decida","2=Never separate; 3=Let the user decide"           ,"3"                  ,"3"                  ,"3"                  ,"S"        ,"S"      })

   //***

   //*** Inclusões
   o:TableData("SX3"  ,{"EE9"       , ""        , "EE9_ID"     , "C"      , 10          , 0           , "ID"           , ""            , ""            , "ID do lote do RE"         , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EE9"       , ""        , "EE9_SEQRE"  , "C"      , 5           , 0           , "Seq."         , ""            , ""            , "Seq. no lote do RE"       , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{            ,           , "EE9_ATOCON" ,          ,             ,             ,                ,               ,               ,                            ,               ,                , "99999999999"               ,            ,           ,                 ,        ,           ,            ,           ,             ,            ,            ,            ,            ,             ,            ,                       ,             ,               ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           })  
   o:TableData("SX3"  ,{"EE9"       ,"B0"       ,"EE9_CATCOT"  ,"C"       ,6           ,0             ,"Cat.Cota"      ,"Cat.Cota"     ,"Cat.Cota"     ,"Categoria da Cota"         ,"Categoria da Cota"  ,"Categoria da Cota"  ,"@E 999999"       ,"ExistCpo('SX5','YY'+M->EE9_CATCOT)" ,TODOS_MODULOS ,"","YY",0 ,TAM+DEC     ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,""                     ,""           ,""             ,""           ,""        ,""          ,""          ,""          ,""        ,             ,           ,           ,            ,           })  //GFP - 25/07/2012 - Categoria de Cota
   
   o:TableData("SX3"  ,{"EYU"        ,"24"       ,"EYU_VLSCOB"    ,"N"       ,17           ,2            ,"Vl. S/ Cob"   ,"Vl. S/ Cob"   ,"Vl. S/ Cob"          ,"Valor S/ Cob."             ,"Valor S/ Cob."                 ,"Valor S/ Cob."          ,"@E 999,999,999,999.99"    ,"Positivo()"       ,EEC_USADO   ,""               ,""      ,1          ,""              ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""              ,""             ,""           ,""           ,""                         ,""          ,""          ,""            ,""            ,            ,           ,           ,            ,                      })
   o:TableData("SX3"  ,{"EYU"        ,"25"       ,"EYU_PESO"      ,"N"       ,17           ,7            ,"Peso Liquido" ,"Peso Liquido" ,"Peso Liquido"        , "Peso Liquido(KG)"         ,"Peso Liquido(KG)"              ,"Peso Liquido(KG)"       ,"@E 999,999,999.999 "      ,"Positivo()"       ,EEC_USADO   ,""               ,""      ,1          ,""              ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""              ,""             ,""           ,""           ,""                         ,""          ,""          ,""            ,""            ,            ,           ,           ,            ,                      })
   o:TableData("SX3"  ,{"EYU"        ,"26"       ,"EYU_OBS"       ,"C"       ,200          ,0            ,"Observacao"   ,"Observacao"   ,"Observacao"          , "Observacao"               ,"Observacao"                    ,"Observacao"             ,"@!"                       ,""                 ,EEC_USADO   ,""               ,""      ,1          ,""              ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""              ,""             ,""           ,""           ,""                         ,""          ,""          ,""            ,""            ,            ,           ,           ,            ,                      })
   
   o:TableData("SX3"  ,{"EWK"       , "01"      , "EWK_FILIAL" , "C"      , 2           , 0           , "Filial"       , ""            , ""            , "Filial do Sistema"        , ""            , ""             , ""                          , ""         , NAO_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "N"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        }) 
   o:TableData("SX3"  ,{"EWK"       , "02"      , "EWK_ID"     , "C"      , 10          , 0           , "ID"           , ""            , ""            , "ID do lote do RE"         , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "03"      , "EWK_SEQRE"  , "C"      , 5           , 0           , "Seq."         , ""            , ""            , "Seq. no lote do RE"       , ""            , ""             , "99999"                     , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "04"      , "EWK_STATUS" , "C"      , 2           , 0           , "Status do RE" , ""            , ""            , "Status do RE"             , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "N"         , ""         , ""                    , ""          , ""            , ""          , ""       , "EI300REStatus(EWK->EWK_STATUS)"         , ""         , ""         , ""        , ""         , ""        , ""                 , ""        , ""})  //LGS-11/07/2014
   o:TableData("SX3"  ,{"EWK"       , "05"      , "EWK_NRORE"  , "C"      , 12          , 0           , "Nro. RE"      , ""            , ""            , "Nro. Do RE no Siscomex"   , ""            , ""             , "999999999999"              , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "N"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "06"      , "EWK_ANEXO"  , "C"      , 3           , 0           , "Anexo"        , ""            , ""            , "Anexo"                    , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "N"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })
   o:TableData("SX3"  ,{"EWK"       , "07"      , "EWK_TIPEXP" , "C"      , 1           , 0           , "Pessoa"       , ""            , ""            , "Pessoa Fisica/Juridica"   , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "S"         , ""         , "F=Fisica;J=Juridica" , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "08"      , "EWK_CGCEXP" , "C"      , 14          , 0           , "CNPJ/CFP Exp" , ""            , ""            , "CNPJ/CPF Exp. Represent." , ""            , ""             , "@R 99.999.999/9999-99"     , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "09"      , "EWK_PREEMB" , "C"      , 20          , 0           , "Processo"     , ""            , ""            , "Proc.Exp."                , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "10"      , "EWK_CODEN1" , "C"      , 5           , 0           , "Cod.Enquad.1" , ""            , ""            , "Enquadramento1"           , ""            , ""             , "99999"                     , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "11"      , "EWK_CODEN2" , "C"      , 5           , 0           , "Cod.Enquad.2" , ""            , ""            , "Enquadramento2"           , ""            , ""             , "99999"                     , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "N"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "12"      , "EWK_CODEN3" , "C"      , 5           , 0           , "Cod.Enquad.3" , ""            , ""            , "Enquadramento3"           , ""            , ""             , "99999"                     , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "N"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "13"      , "EWK_CODEN4" , "C"      , 5           , 0           , "Cod.Enquad.4" , ""            , ""            , "Enquadramento4"           , ""            , ""             , "99999"                     , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "N"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "14"      , "EWK_DTLIM"  , "D"      , 8           , 0           , "Data Lim."    , ""            , ""            , "Data Limite"              , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "N"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "15"      , "EWK_MARSAC" , "N"      , 6           , 2           , "% Margem"     , ""            , ""            , "Margem nao sacada"        , ""            , ""             , "@E 999.99"                 , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "N"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "16"      , "EWK_GDRPRO" , "N"      , 15          , 0           , "Nr. Processo" , ""            , ""            , "Num. Processo"            , ""            , ""             , "@E 999999999999999"        , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "N"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "17"      , "EWK_NUMRC"  , "C"      , 8           , 0           , "Num. RC"      , ""            , ""            , "Num do RC"                , ""            , ""             , "99999999"                  , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "N"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "18"      , "EWK_NUMRV"  , "C"      , 11          , 0           , "Num. RV"      , ""            , ""            , "Num do RV"                , ""            , ""             , "99999999999"               , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "N"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "19"      , "EWK_NUMREV" , "C"      , 12          , 0           , "RE Vinc."     , ""            , ""            , "GE/DE/RE/Vinculado"       , ""            , ""             , "999999999999"              , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "N"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "20"      , "EWK_NUMDIV" , "C"      , 10          , 0           , "DI Vinc."     , ""            , ""            , "DI/RI/Vinculado"          , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "N"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "21"      , "EWK_NOMIMP" , "C"      , 255         , 0           , "Importador"   , ""            , ""            , "Nome Importador"          , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "22"      , "EWK_ENDIMP" , "C"      , 255         , 0           , "End. Import." , ""            , ""            , "End. Importador"          , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "23"      , "EWK_PAISDE" , "C"      , 3           , 0           , "Pais Dest."   , ""            , ""            , "Pais Destino"             , ""            , ""             , "999"                       , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "24"      , "EWK_PAISIM" , "C"      , 3           , 0           , "Pais Import." , ""            , ""            , "Pais Importador"          , ""            , ""             , "999"                       , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "25"      , "EWK_TPINST" , "C"      , 5           , 0           , "Tipo Instr."  , ""            , ""            , "Tipo Instr. Comercial"    , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "26"      , "EWK_INSCOM" , "C"      , 5           , 0           , "Instr. Neg."  , ""            , ""            , "Instr.Negociacao"         , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "27"      , "EWK_RFDESP" , "C"      , 7           , 0           , "RF Despacho"  , ""            , ""            , "Unidade RF Despacho"      , ""            , ""             , "9999999"                   , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "28"      , "EWK_RFEMB"  , "C"      , 7           , 0           , "RF Embarque"  , ""            , ""            , "Unidade RF Embarque"      , ""            , ""             , "9999999"                   , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "29"      , "EWK_INCOTE" , "C"      , 3           , 0           , "Incoterm"     , ""            , ""            , "Cod. Cond. Venda"         , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "30"      , "EWK_MODPAG" , "C"      , 5           , 0           , "Mod. Pgto"    , ""            , ""            , "Mod. Pagamento"           , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "31"      , "EWK_MOEDA"  , "C"      , 3           , 0           , "Moeda"        , ""            , ""            , "Moeda"                    , ""            , ""             , "999"                       , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "32"      , "EWK_VLSCOB" , "N"      , 15          , 2           , "Vlr S/ Cob."  , ""            , ""            , "Valor sem cobert. camb."  , ""            , ""             , "@E 999,999,999,999.99"     , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "33"      , "EWK_VLCCOB" , "N"      , 15          , 2           , "Vlr C/ Cob."  , ""            , ""            , "(Valor com cobertura)"    , ""            , ""             , "@E 999,999,999,999.99"     , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "34"      , "EWK_VLCONS" , "N"      , 15          , 2           , "Vlr Consig."  , ""            , ""            , "Valor em consignacao"     , ""            , ""             , "@E 999,999,999,999.99"     , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "35"      , "EWK_VLFINA" , "N"      , 18          , 2           , "Vlr Finan."   , ""            , ""            , "Vlr. Financiamento RC"    , ""            , ""             , "@E 999,999,999,999,999.99" , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "36"      , "EWK_EXPFAB" , "C"      , 1           , 0           , "Exp. Fabr."   , ""            , ""            , "Exp. é o unico fabr."     , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "S"         , ""         , "S=SIM;N=NAO"         , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "37"      , "EWK_NCM"    , "C"      , 10          , 0           , "NCM"          , ""            , ""            , "NCM"                      , ""            , ""             , "9999999999"                , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "38"      , "EWK_NALADI" , "C"      , 8           , 0           , "NALADI"       , ""            , ""            , "NALADI 2002"              , ""            , ""             , "99999999"                  , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "39"      , "EWK_UMCOM"  , "C"      , 60          , 0           , "Unid. Med."   , ""            , ""            , "Unidade de Comerc."       , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "40"      , "EWK_PRAZO"  , "N"      , 5           , 0           , "Prazo"        , ""            , ""            , "Periodicidade"            , ""            , ""             , "@E 99999"                  , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "N"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "41"      , "EWK_PERCOM" , "N"      , 6           , 2           , "% Comissao"   , ""            , ""            , "Perc. da Comissao Agente" , ""            , ""             , "@E 999.99"                 , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "N"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "42"      , "EWK_TIPCOM" , "C"      , 1           , 0           , "Tpo Comissao" , ""            , ""            , "Tipo de Comissao"         , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "N"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "43"      , "EWK_CODOBS" , "C"      , 6           , 0           , "Cod. Obs"     , ""            , ""            , "Codigo Memo Observac."    , ""            , ""             , ""                          , ""         , NAO_USADO , ""                      , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "N"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })   
   o:TableData("SX3"  ,{"EWK"       , "44"      , "EWK_OBS"    , "M"      , 60          , 0           , "Observacao"   , ""            , ""            , "Observacao do Exportador" , ""            , ""             , ""                          , ""         , EEC_USADO , "Msmm(EWK->EWK_CODOBS)" , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "V"        , "N"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "45"      , "EWK_CODADM" , "C"      , 6           , 0           , "Cod. Tr. Adm.", ""            , ""            , "Codigo Memo Tra.Adm."     , ""            , ""             , ""                          , ""         , NAO_USADO , ""                      , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "N"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })   
   o:TableData("SX3"  ,{"EWK"       , "46"      , "EWK_TRAADM" , "M"      , 60          , 0           , "Trat. Adm."   , ""            , ""            , "Trat. Administrativo"     , ""            , ""             , ""                          , ""         , EEC_USADO , "Msmm(EWK->EWK_CODADM)" , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "V"        , "N"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "47"      , "EWK_CODERR" , "C"      , 6           , 0           , "Cod. Erros"   , ""            , ""            , "Codigo Memo Erros"        , ""            , ""             , ""                          , ""         , NAO_USADO , ""                      , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "R"        , "N"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })   
   o:TableData("SX3"  ,{"EWK"       , "48"      , "EWK_ERROS"  , "M"      , 60          , 0           , "Validacoes"   , ""            , ""            , "Validacoes"               , ""            , ""             , ""                          , ""         , EEC_USADO , "Msmm(EWK->EWK_CODERR)" , ""     , 1         , ""         , ""        , ""          , ""         , "S"        , ""         , "V"        , "N"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       , "49"      , "EWK_DTRE"   , "D"      , 8           , 0           , "Data RE"      , ""            , ""            , "Data do RE"               , ""            , ""             , "@D"                        , ""         , EEC_USADO , ""               , ""     , 1         , ""         , ""        , ""          , ""         , "N"        , ""         , "R"         , "N"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWK"       ,"50"       ,"EWK_CATCOT"  ,"C"       ,6            ,0            ,"Cat.Cota" ,"Cat.Cota" ,"Cat.Cota" ,"Categoria da Cota" ,"Categoria da Cota"  ,"Categoria da Cota"  ,"@E 999999" ,""                                   ,TODOS_MODULOS ,""          ,""      ,0         ,TAM+DEC     ,""        ,""          ,""         ,"S"        ,"A"        ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,            }) //GFP - 25/07/2012 - Categoria de Cota
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            
   Aadd(o:aHelpProb,{"EWK_FILIAL"    ,{"Filial do Sistema"}})
   Aadd(o:aHelpProb,{"EWK_ID"        ,{"ID do lote do RE"}})
   Aadd(o:aHelpProb,{"EWK_SEQRE"     ,{"Seq. no lote do RE"}}) 
   Aadd(o:aHelpProb,{"EWK_STATUS"    ,{"Status do RE"}})
   Aadd(o:aHelpProb,{"EWK_NRORE"     ,{"Nro. Do RE no Siscomex"}}) 
   Aadd(o:aHelpProb,{"EWK_ANEXO"     ,{"Anexo"}})
   Aadd(o:aHelpProb,{"EWK_TIPEXP"    ,{"Pessoa Fisica/Jurídica"}})
   Aadd(o:aHelpProb,{"EWK_CGCEXP"    ,{"CNPJ/CPF Exportador (Representado)"}}) 
   Aadd(o:aHelpProb,{"EWK_PREEMB"    ,{"Proc.Exp."}})
   Aadd(o:aHelpProb,{"EWK_CODEN1"    ,{"Enquadramento1"}}) 
   Aadd(o:aHelpProb,{"EWK_CODEN2"    ,{"Enquadramento2"}})
   Aadd(o:aHelpProb,{"EWK_CODEN3"    ,{"Enquadramento3"}})
   Aadd(o:aHelpProb,{"EWK_CODEN4"    ,{"Enquadramento4"}}) 
   Aadd(o:aHelpProb,{"EWK_DTLIM"     ,{"Data Limite"}})
   Aadd(o:aHelpProb,{"EWK_MARSAC"    ,{"Margem nao sacada"}})
   Aadd(o:aHelpProb,{"EWK_GDRPRO"    ,{"Num. Processo"}})
   Aadd(o:aHelpProb,{"EWK_NUMRC"     ,{"Num do RC"}})
   Aadd(o:aHelpProb,{"EWK_NUMRV"     ,{"Num do RV"}}) 
   Aadd(o:aHelpProb,{"EWK_NUMREV"    ,{"GE/DE/RE/Vinculado"}})
   Aadd(o:aHelpProb,{"EWK_NUMDIV"    ,{"DI/RI/Vinculado"}})
   Aadd(o:aHelpProb,{"EWK_NOMIMP"    ,{"Nome Importador"}}) 
   Aadd(o:aHelpProb,{"EWK_ENDIMP"    ,{"End. Importador"}})
   Aadd(o:aHelpProb,{"EWK_PAISDE"    ,{"Pais Destino"}})
   Aadd(o:aHelpProb,{"EWK_PAISIM"    ,{"Pais Importador"}})
   Aadd(o:aHelpProb,{"EWK_TPINST"    ,{"Tipo Instrumento Comercial"}})
   Aadd(o:aHelpProb,{"EWK_INSCOM"    ,{"Instr.Negociacao"}})
   Aadd(o:aHelpProb,{"EWK_RFDESP"    ,{"Unidade RF Despacho"}})
   Aadd(o:aHelpProb,{"EWK_RFEMB"     ,{"Unidade RF Embarque"}})
   Aadd(o:aHelpProb,{"EWK_INCOTE"    ,{"Cod. Cond. Venda"}}) 
   Aadd(o:aHelpProb,{"EWK_MODPAG"    ,{"Mod. Pagamento"}})
   Aadd(o:aHelpProb,{"EWK_MOEDA"     ,{"Moeda"}})
   Aadd(o:aHelpProb,{"EWK_VLSCOB"    ,{"Valor sem cobertura cambial"}})
   Aadd(o:aHelpProb,{"EWK_VLCCOB"    ,{"(Valor com cobertura)"}})
   Aadd(o:aHelpProb,{"EWK_VLCONS"    ,{"Valor em consignação"}})
   Aadd(o:aHelpProb,{"EWK_VLFINA"    ,{"Vlr. Financiamento RC"}})
   Aadd(o:aHelpProb,{"EWK_EXPFAB"    ,{"(Exportador é o unico fabricante)"}})
   Aadd(o:aHelpProb,{"EWK_NCM"       ,{"NCM"}}) 
   Aadd(o:aHelpProb,{"EWK_NALADI"    ,{"NALADI 2002"}}) 
   Aadd(o:aHelpProb,{"EWK_UMCOM"     ,{"Unidade de Comerc."}})
   Aadd(o:aHelpProb,{"EWK_PRAZO"     ,{"Periodicidade"}}) 
   Aadd(o:aHelpProb,{"EWK_PERCOM"    ,{"Percentual da Comissao Agente"}})
   Aadd(o:aHelpProb,{"EWK_TIPCOM"    ,{"Tipo de Comissao"}})
   Aadd(o:aHelpProb,{"EWK_CODOBS"    ,{"Codigo Memo Observac."}})
   Aadd(o:aHelpProb,{"EWK_OBS"       ,{"Observacao do Exportador"}}) 
   Aadd(o:aHelpProb,{"EWK_CODADM"    ,{"Cod. Memo Trat. Adm."}})
   Aadd(o:aHelpProb,{"EWK_TRAADM"    ,{"Tratamento Administrativo"}})
   Aadd(o:aHelpProb,{"EWK_CODERR"    ,{"Cod. Memo Erros"}})
   Aadd(o:aHelpProb,{"EWK_ERROS"     ,{"Validações"}})  
   Aadd(o:aHelpProb,{"EWK_DTRE"      ,{"Data do RE"}})
   

   o:TableData("SX3"  ,{"EWL"       , "01"      , "EWL_FILIAL" , "C"      , 2           , 0           , "Filial"       , ""            , ""            , "Filial do Sistema"        , ""            , ""             , ""                          , ""         , NAO_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "N"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWL"       , "02"      , "EWL_ID"     , "C"      , 10          , 0           , "ID"           , ""            , ""            , "ID do lote do RE"         , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWL"       , "03"      , "EWL_SEQRE"  , "C"      , 5           , 0           , "Seq."         , ""            , ""            , "Seq. no lote do RE"       , ""            , ""             , "99999"                     , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWL"       , "04"      , "EWL_SEQITE" , "C"      , 1           , 0           , "Seq. Item"    , ""            , ""            , "Seq. da mercadoria no RE" , ""            , ""             , "9"                         , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWL"       , "05"      , "EWL_DESCR"  , "M"      , 60          , 0           , "Descricao"    , ""            , ""            , "Descricao da Mercadoria"  , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWL"       , "06"      , "EWL_VLVEND" , "N"      , 18          , 2           , "Valor Venda"  , ""            , ""            , "Preco Cond. Venda"        , ""            , ""             , "@E 999,999,999,999,999.99" , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWL"       , "07"      , "EWL_VLFOB"  , "N"      , 18          , 2           , "Valor FOB"    , ""            , ""            , "Preco Local Embarque"     , ""            , ""             , "@E 999,999,999,999,999.99" , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWL"       , "08"      , "EWL_QTD"    , "N"      , 15          , 5           , "Qtd."         , ""            , ""            , "Qtde Uni Comercial"       , ""            , ""             , "@E 999,999,999.99999"      , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWL"       , "09"      , "EWL_QTDNCM" , "N"      , 15          , 5           , "Qtd. NCM"     , ""            , ""            , "Qtde Uni Mercadoria"      , ""            , ""             , "@E 999,999,999.99999"      , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWL"       , "10"      , "EWL_PESO"   , "N"      , 15          , 5           , "Peso Liq."    , ""            , ""            , "Peso Liquido"             , ""            , ""             , "@E 999,999,999.99999"      , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
  
   Aadd(o:aHelpProb,{"EWL_FILIAL"      ,{"Filial do Sistema"}})
   Aadd(o:aHelpProb,{"EWL_ID"          ,{"ID do lote do RE"}})  
   Aadd(o:aHelpProb,{"EWL_SEQRE"       ,{"Seq. no lote do RE"}})
   Aadd(o:aHelpProb,{"EWL_SEQITE"      ,{"Seq. da mercadoria no RE"}})
   Aadd(o:aHelpProb,{"EWL_DESCR"       ,{"Descricao da Mercadoria"}})
   Aadd(o:aHelpProb,{"EWL_VLVEND"      ,{"Preco Cond. Venda"}})
   Aadd(o:aHelpProb,{"EWL_VLFOB"       ,{"Preco Local Embarque"}})
   Aadd(o:aHelpProb,{"EWL_QTD"         ,{"Qtde Uni Comercial"}})
   Aadd(o:aHelpProb,{"EWL_QTDNCM"      ,{"Qtde Uni Mercadoria"}}) 
   Aadd(o:aHelpProb,{"EWL_PESO"        ,{"Peso Liquido"}})
   
   
   
   
   
   

   o:TableData("SX3"  ,{"EWM"       , "01"      , "EWM_FILIAL" , "C"      , 2           , 0           , "Filial"       , ""            , ""            , "Filial do Sistema"        , ""            , ""             , ""                          , ""         , NAO_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "N"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWM"       , "02"      , "EWM_ID"     , "C"      , 10          , 0           , "ID"           , ""            , ""            , "ID do lote do RE"         , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWM"       , "03"      , "EWM_SEQRE"  , "C"      , 5           , 0           , "Seq."         , ""            , ""            , "Seq. no lote do RE"       , ""            , ""             , "99999"                     , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWM"       , "04"      , "EWM_SEQDB"  , "C"      , 2           , 0           , "Seq.Drawback" , ""            , ""            , "Seq. Drawback"            , ""            , ""             , "99"                        , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWM"       , "05"      , "EWM_CNPJ"   , "C"      , 14          , 0           , "CNPJ"         , ""            , ""            , "CGC"                      , ""            , ""             , "@R 99.999.999/9999-99"     , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWM"       , "06"      , "EWM_NCM"    , "C"      , 8           , 0           , "NCM"          , ""            , ""            , "(NCM)"                    , ""            , ""             , "99999999"                  , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWM"       , "07"      , "EWM_ATO"    , "C"      , 11          , 0           , "Ato Concess." , ""            , ""            , "ATO CONCESSORIO"          , ""            , ""             , "99999999999"               , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWM"       , "08"      , "EWM_SEQSIS" , "C"      , 3           , 0           , "Seq. A.C."    , ""            , ""            , "(Item A.C.)"              , ""            , ""             , "999"                       , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWM"       , "09"      , "EWM_VLCCOB" , "N"      , 16          , 2           , "Valor"        , ""            , ""            , "Valor"                    , ""            , ""             , "@E 9,999,999,999,999.99"   , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "N"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWM"       , "10"      , "EWM_VLSCOB" , "N"      , 16          , 2           , "Vlr S/ Cob."  , ""            , ""            , "(Valor Sem Cobertura)"    , ""            , ""             , "@E 9,999,999,999,999.99"   , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "N"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWM"       , "11"      , "EWM_QTDE"   , "N"      , 15          , 5           , "Quantidade"   , ""            , ""            , "Qtde Prod. Fin"           , ""            , ""             , "@E 999,999,999.99999"      , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   
   Aadd(o:aHelpProb,{"EWM_FILIAL"        ,{"Filial do Sistema"}})
   Aadd(o:aHelpProb,{"EWM_ID"            ,{"ID do lote do RE"}})
   Aadd(o:aHelpProb,{"EWM_SEQRE"         ,{"Seq. no lote do RE"}})
   Aadd(o:aHelpProb,{"EWM_SEQDB"         ,{"Seq. Drawback"}})
   Aadd(o:aHelpProb,{"EWM_CNPJ"          ,{"CGC"}})
   Aadd(o:aHelpProb,{"EWM_NCM"           ,{"(NCM)"}})
   Aadd(o:aHelpProb,{"EWM_ATO"           ,{"ATO CONCESSORIO"}})
   Aadd(o:aHelpProb,{"EWM_SEQSIS"        ,{"(Item A.C.)"}})
   Aadd(o:aHelpProb,{"EWM_VLCCOB"        ,{"Valor"}})
   Aadd(o:aHelpProb,{"EWM_VLSCOB"        ,{"(Valor Sem Cobertura)"}})
   Aadd(o:aHelpProb,{"EWM_QTDE"          ,{"Qtde Prod. Fin"}})
   
   
   
   o:TableData("SX3"  ,{"EWN"       , "01"      , "EWN_FILIAL" , "C"      , 2           , 0           , "Filial"       , ""            , ""            , "Filial do Sistema"        , ""            , ""             , ""                          , ""         , NAO_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "N"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWN"       , "02"      , "EWN_ID"     , "C"      , 10          , 0           , "ID"           , ""            , ""            , "ID do lote do RE"         , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWN"       , "03"      , "EWN_SEQRE"  , "C"      , 5           , 0           , "Seq."         , ""            , ""            , "Seq. no lote do RE"       , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWN"       , "04"      , "EWN_SEQDB"  , "C"      , 2           , 0           , "Seq.Drawback" , ""            , ""            , "Seq. Drawback"            , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWN"       , "05"      , "EWN_SEQNF"  , "C"      , 2           , 0           , "Seq. NF"      , ""            , ""            , "Seq. NF"                  , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWN"       , "06"      , "EWN_NF"     , "C"      , 9           , 0           , "Nota Fiscal"  , ""            , ""            , "(Nota Fiscal)"            , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWN"       , "07"      , "EWN_DATA"   , "D"      , 8           , 0           , "Data N. F."   , ""            , ""            , "(Data)"                   , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWN"       , "08"      , "EWN_QTD"    , "N"      , 15          , 5           , "Quantidade"   , ""            , ""            , "(Quantidade)"             , ""            , ""             , "@E 999,999,999.99999"      , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWN"       , "09"      , "EWN_VALOR"  , "N"      , 16          , 2           , "Valor"        , ""            , ""            , "(Valor)"                  , ""            , ""             , "@E 9,999,999,999,999.99"   , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   
   Aadd(o:aHelpProb,{"EWN_FILIAL"          ,{"Filial do Sistema"}})
   Aadd(o:aHelpProb,{"EWN_ID"              ,{"ID do lote do RE"}})
   Aadd(o:aHelpProb,{"EWN_SEQRE"           ,{"Seq. no lote do RE"}})
   Aadd(o:aHelpProb,{"EWN_SEQDB"           ,{"Seq. Drawback"}})
   Aadd(o:aHelpProb,{"EWN_SEQNF"           ,{"Seq. NF"}})
   Aadd(o:aHelpProb,{"EWN_NF"              ,{"(Nota Fiscal)"}})  
   Aadd(o:aHelpProb,{"EWN_DATA"            ,{"(Data)"}})
   Aadd(o:aHelpProb,{"EWN_QTD"             ,{"(Quantidade)"}})
   Aadd(o:aHelpProb,{"EWN_VALOR"           ,{"(Valor)"}})
   
   
   
                                                                                                                                                           
   o:TableData("SX3"  ,{"EWO"       , "01"      , "EWO_FILIAL" , "C"      , 2           , 0           , "Filial"       , ""            , ""            , "Filial do Sistema"             , ""            , ""             , ""                          , ""         , NAO_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "N"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWO"       , "02"      , "EWO_ID"     , "C"      , 10          , 0           , "ID"           , ""            , ""            , "ID do lote do RE"              , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWO"       , "03"      , "EWO_SEQRE"  , "C"      , 5           , 0           , "Seq."         , ""            , ""            , "Seq. no lote do RE"            , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWO"       , "04"      , "EWO_SEQFAB" , "C"      , 2           , 0           , "Seq. Fabr."   , ""            , ""            , "Seq. Fabricante"               , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWO"       , "05"      , "EWO_CGC"    , "C"      , 14          , 0           , "CNPJ/CPF"     , ""            , ""            , "CNPJ/CPF"                      , ""            , ""             , "@R 99.999.999/9999-99"     , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWO"       , "06"      , "EWO_UF"     , "C"      , 2           , 0           , "UF"           , ""            , ""            , "UF"                            , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWO"       , "07"      , "EWO_QTD"    , "N"      , 15          , 5           , "Quantidade"   , ""            , ""            , "Quantidade Produto Exportado"  , ""            , ""             , "@E 999,999,999.99999"      , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWO"       , "08"      , "EWO_PESO"   , "N"      , 15          , 5           , "Peso Liquido" , ""            , ""            , "(Peso Liquido)"                , ""            , ""             , "@E 999,999,999.99999"      , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWO"       , "09"      , "EWO_VALOR"  , "N"      , 16          , 2           , "Valor FOB"    , ""            , ""            , "Valor FOB"                     , ""            , ""             , "@E 9,999,999,999,999.99"   , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWO"       , "10"      , "EWO_OBS"    , "C"      , 200         , 0           , "Observacao"   , ""            , ""            , "(Observacao)"                  , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "N"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
  

   Aadd(o:aHelpProb,{"EWO_FILIAL"          ,{"Filial do Sistema"}})
   Aadd(o:aHelpProb,{"EWO_ID"              ,{"ID do lote do RE"}})
   Aadd(o:aHelpProb,{"EWO_SEQRE"           ,{"Seq. no lote do RE"}})
   Aadd(o:aHelpProb,{"EWO_SEQFAB"          ,{"Seq. Fabricante"}})
   Aadd(o:aHelpProb,{"EWO_CGC"             ,{"CNPJ/CPF"}})
   Aadd(o:aHelpProb,{"EWO_UF"              ,{"UF"}})  
   Aadd(o:aHelpProb,{"EWO_QTD"             ,{"Quantidade Produto Exportado"}})
   Aadd(o:aHelpProb,{"EWO_PESO"            ,{"(Peso Liquido)"}})
   Aadd(o:aHelpProb,{"EWO_VALOR"           ,{"Valor FOB"}})
   Aadd(o:aHelpProb,{"EWO_OBS"             ,{"(Observacao)"}})

   o:TableData("SX3"  ,{"EWP"       , "01"      , "EWP_FILIAL" , "C"      , 2           , 0           , "Filial"       , ""            , ""            , "Filial do Sistema"        , ""            , ""             , ""                          , ""         , NAO_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "N"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWP"       , "02"      , "EWP_PREEMB" , "C"      , 20          , 0           , "Processo"     , ""            , ""            , "Processo"                 , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWP"       , "03"      , "EWP_SEQEMB" , "C"      , 6           , 0           , "Seq.Embarque" , ""            , ""            , "Seq. no Embarque"         , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWP"       , "04"      , "EWP_ID"     , "C"      , 10          , 0           , "ID"           , ""            , ""            , "ID do lote do RE"         , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWP"       , "05"      , "EWP_SEQRE"  , "C"      , 5           , 0           , "Seq."         , ""            , ""            , "Seq. no lote do RE"       , ""            , ""             , ""                          , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   o:TableData("SX3"  ,{"EWP"       , "06"      , "EWP_SEQITE" , "C"      , 1           , 0           , "Seq. Item"    , ""            , ""            , "Seq. da mercadoria no RE" , ""            , ""             , "9"                         , ""         , EEC_USADO , ""              , ""     , 1         , ""         , ""        , ""          , ""         , ""         , ""         , "R"        , "S"         , ""         , ""                    , ""          , ""            , ""          , ""       , ""         , ""         , ""         , ""        , ""         , ""        , ""        , ""         , ""        })  
   
   Aadd(o:aHelpProb,{"EWP_FILIAL"             ,{"Filial do Sistema"}})
   Aadd(o:aHelpProb,{"EWP_PREEMB"             ,{"Processo"}})
   Aadd(o:aHelpProb,{"EWP_SEQEMB"             ,{"Seq. no Embarque"}})
   Aadd(o:aHelpProb,{"EWP_ID"                 ,{"ID do lote do RE"}})
   Aadd(o:aHelpProb,{"EWP_SEQRE"              ,{"Seq. no lote do RE"}})
   Aadd(o:aHelpProb,{"EWP_SEQITE"             ,{"Seq. da mercadoria no RE"}})
   


   o:TableData("SX3"  ,{"EWJ" , "01" , "EWJ_FILIAL" , "C" , "2"  , "" , "Filial"       , "Sucursal"     , "Branch"       , "Filial do sistema"         , "Suc. del sistema"          , "System branch"             , ""   , "" , TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "N" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" })
   o:TableData("SX3"  ,{"EWJ" , "02" , "EWJ_STATUS" , "C" , "1"  , "" , "Cod. Status"  , "Cod. Estatus" , "Status code"  , "Código do Status"          , "Codigo del Estatus"        , "Status code"               , ""   , "" , TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "N" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" })
   o:TableData("SX3"  ,{"EWJ" , "03" , "EWJ_ID"     , "C" , "10" , "" , "ID. Cont."    , "ID. Cont."    , "Contr. ID"    , "ID da Contratação"         , "ID de la Contratacion"     , "Contracting ID"            , ""   , "" , TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" })
   o:TableData("SX3"  ,{"EWJ" , "04" , "EWJ_ARQENV" , "C" , "14" , "" , "Arq. Env"     , "Arq. Env"     , "Arq. Env"     , "Arquivo enviado"           , "Arquivo enviado"           , "Arquivo enviado"           , ""   , "" , TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" })
   o:TableData("SX3"  ,{"EWJ" , "05" , "EWJ_PREEMB" , "C" , "20" , "" , "Embarque"     , "Embarque"     , "Embarque"     , "Emabarque de Exportação"   , "Emabarque de Exportação"   , "Emabarque de Exportação"   , ""   , "" , TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" })
   o:TableData("SX3"  ,{"EWJ" , "06" , "EWJ_DATAG"  , "D" , "8"  , "" , "Data da Ger." , "Data da Ger." , "Data da Ger." , "Data da geração do arq."   , "Data da geração do arq."   , "Data da geração do arq."   , ""   , "" , TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" })
   o:TableData("SX3"  ,{"EWJ" , "07" , "EWJ_HORAG"  , "C" , "8"  , "" , "Hora da Ger." , "Hora da Ger." , "Hora da Ger." , "Hora da geração do arq."   , "Hora da geração do arq."   , "Hora da geração do arq."   , ""   , "" , TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" })
   o:TableData("SX3"  ,{"EWJ" , "08" , "EWJ_USERG"  , "C" , "25" , "" , "Usuário Ger." , "Usuário Ger." , "Usuário Ger." , "Usuário geração"           , "Usuário geração"           , "Usuário geração"           , ""   , "" , TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" })
   o:TableData("SX3"  ,{"EWJ" , "09" , "EWJ_DATAE"  , "D" , "8"  , "" , "Data do Env." , "Data do Env." , "Data do Env." , "Data do envio do arq."     , "Data do envio do arq."     , "Data do envio do arq."     , ""   , "" , TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" })
   o:TableData("SX3"  ,{"EWJ" , "10" , "EWJ_HORAE"  , "C" , "8"  , "" , "Hora do Env." , "Hora do Env." , "Hora do Env." , "Hora do envio do arq."     , "Hora do envio do arq."     , "Hora do envio do arq."     , ""   , "" , TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" })
   o:TableData("SX3"  ,{"EWJ" , "11" , "EWJ_USERE"  , "C" , "25" , "" , "Usuário Env." , "Usuário Env." , "Usuário Env." , "Usuário envio"             , "Usuário envio"             , "Usuário envio"             , ""   , "" , TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" })
   o:TableData("SX3"  ,{"EWJ" , "12" , "EWJ_ARQREC" , "C" , "20" , "" , "Arq. Rec"     , "Arq. Rec"     , "Arq. Rec"     , "Arquivo recebido"         , "Arquivo recebido"          , "Arquivo recebido"          , ""   , "" , TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N"  })
   o:TableData("SX3"  ,{"EWJ" , "13" , "EWJ_DATAR"  , "D" , "8"  , "" , "Data do Rec." , "Data do Rec." , "Data do Rec." , "Data do rec. do arq."     , "Data do envio do arq."     , "Data do envio do arq."     , ""   , "" , TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" })
   o:TableData("SX3"  ,{"EWJ" , "14" , "EWJ_HORAR"  , "C" , "8"  , "" , "Hora do Rec." , "Hora do Rec." , "Hora do Rec." , "Hora do rec. do arq."     , "Hora do envio do arq."     , "Hora do envio do arq."     , ""   , "" , TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" })
   o:TableData("SX3"  ,{"EWJ" , "15" , "EWJ_USERR"  , "C" , "25" , "" , "Usuário Rec." , "Usuário Rec." , "Usuário Rec." , "Usuário rec. do arq."     , "Usuário rec. do arq"       , "Usuário rec. do arq"       , ""   , "" , TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" })
   o:TableData("SX3"  ,{"EWJ" , "16" , "EWJ_DATAP"  , "D" , "8"  , "" , "Data do Prc." , "Data do Prc." , "Data do Prc." , "Data do proc. do arq."     , "Data do envio do arq."     , "Data do envio do arq."     , ""   , "" , TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" })
   o:TableData("SX3"  ,{"EWJ" , "17" , "EWJ_HORAP"  , "C" , "8"  , "" , "Hora do Prc." , "Hora do Prc." , "Hora do Prc." , "Hora do proc. do arq."     , "Hora do envio do arq."     , "Hora do envio do arq."     , ""   , "" , TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" })
   o:TableData("SX3"  ,{"EWJ" , "18" , "EWJ_USERP"  , "C" , "25" , "" , "Usuário Prc." , "Usuário Prc." , "Usuário Prc." , "Usuário do proc."          , "Usuário do proc."          , "Usuário do proc."          , ""   , "" , TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" })
   o:TableData("SX3"  ,{"EWJ" , "19" , "EWJ_LOTE"   , "C" , "11" , "" , "Lote"         , "Lote"         , "Lote"         , "Lote"                      , "Lote"                      , "Lote"                      , ""   , "" , TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" })
  
   Aadd(o:aHelpProb,{"EWJ_FILIAL"  ,{"Filial do sistema"}})
   Aadd(o:aHelpProb,{"EWJ_STATUS"  ,{"Codigo do Status"}}) 
   Aadd(o:aHelpProb,{"EWJ_ID"      ,{"ID da Contratacao"}})
   Aadd(o:aHelpProb,{"EWJ_ARQENV"  ,{"Arquivo enviado"}})
   Aadd(o:aHelpProb,{"EWJ_PREEMB"  ,{"Emabarque de Exportacao"}}) 
   Aadd(o:aHelpProb,{"EWJ_DATAG"   ,{"Data da geracao do arq."}}) 
   Aadd(o:aHelpProb,{"EWJ_HORAG"   ,{"Hora da geracao do arq."}})
   Aadd(o:aHelpProb,{"EWJ_USERG"   ,{"Usuario geracao"}})
   Aadd(o:aHelpProb,{"EWJ_DATAE"   ,{"Data do envio do arq."}})
   Aadd(o:aHelpProb,{"EWJ_HORAE"   ,{"Hora do envio do arq."}})
   Aadd(o:aHelpProb,{"EWJ_USERE"   ,{"Usuario envio"}}) 
   Aadd(o:aHelpProb,{"EWJ_ARQREC"  ,{"Arquivo recebido"}}) 
   Aadd(o:aHelpProb,{"EWJ_DATAR"   ,{"Data do rec. do arq."}})
   Aadd(o:aHelpProb,{"EWJ_HORAR"   ,{"Hora do rec. do arq."}}) 
   Aadd(o:aHelpProb,{"EWJ_USERR"   ,{"Usuario rec. do arq."}})
   Aadd(o:aHelpProb,{"EWJ_DATAP"   ,{"Data do proc. do arq."}})
   Aadd(o:aHelpProb,{"EWJ_HORAP"   ,{"Hora do proc. do arq."}})
   Aadd(o:aHelpProb,{"EWJ_USERP"   ,{"Usuario do proc."}}) 
   Aadd(o:aHelpProb,{"EWJ_LOTE"    ,{"Lote"}}) 
   Aadd(o:aHelpProb,{"EWJ_CODERR"  ,{"Codigo Memo Erros."}})  
   Aadd(o:aHelpProb,{"EWJ_ERROS"   ,{"Erros na Geracao do Lote"}})
   


   o:TableData("SX3"  ,{"EWQ" , "01" , "EWQ_FILIAL" , "C" , "2"  , "" , "Filial"       , "Sucursal"     , "Branch"       , "Filial do sistema"         , "Suc. del sistema"          , "System branch"             , ""   , "" , TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "N" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" })
   o:TableData("SX3"  ,{"EWQ" , "02" , "EWQ_USER"   , "C" , "25" , "" , "Usuário Ger." , "Usuário Ger." , "Usuário Ger." , "Usuário geração"           , "Usuário geração"           , "Usuário geração"           , ""   , "" , TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" })
   o:TableData("SX3"  ,{"EWQ" , "03" , "EWQ_ROTORI" , "C" , "10" , "" , "Origem"       , "Origem"       , "Origem"       , "Origem"                    , "Origem"                    , "Origem"                    , ""   , "" , TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" })
   o:TableData("SX3"  ,{"EWQ" , "04" , "EWQ_PARAM"  , "C" , "20" , "" , "Parâmetro"    , "Parâmetro"    , "Parâmetro"    , "Parâmetro"                 , "Parâmetro"                 , "Parâmetro"                 , ""   , "" , TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" })
   o:TableData("SX3"  ,{"EWQ" , "05" , "EWQ_TIPO"   , "C" , "1"  , "" , "Tipo"         , "Tipo"         , "Tipo"         , "Tipo"                      , "Tipo"                      , "Tipo"                      , ""   , "" , TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" })
   o:TableData("SX3"  ,{"EWQ" , "06" , "EWQ_XCONT"  , "C" , "200", "" , "Conteúdo"     , "Conteúdo"     , "Conteúdo"     , "Conteúdo"                  , "Conteúdo"                  , "Conteúdo"                  , ""   , "" , TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" })
  
   Aadd(o:aHelpProb,{"EWQ_FILIAL"   ,{"Filial do sistema"}}) 
   Aadd(o:aHelpProb,{"EWQ_USER"     ,{"Usuário geração"}}) 
   Aadd(o:aHelpProb,{"EWQ_ROTORI"   ,{"Origem"}}) 
   Aadd(o:aHelpProb,{"EWQ_PARAM"    ,{"Parâmetro"}}) 
   Aadd(o:aHelpProb,{"EWQ_TIPO"     ,{"Tipo"}})  
   Aadd(o:aHelpProb,{"EWQ_XCONT"    ,{"Conte·do"}}) 
      
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"        ,"X3_DESCRIC"               ,"X3_DESCSPA"           ,"X3_DESCENG"           ,"X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD"})
   o:TableData("SX3"  ,{"EWI"        ,"01"       ,"EWI_FILIAL"    ,"C"       ,2            ,0            ,"Filial"       ,"Filial"       ,"Filial do Sistema"   , "Filial"                   ,"Filial"                       ,"Filial"                  , ""                        ,""                 ,NAO_USADO   ,""               ,""      ,1          ,""              ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""              ,""             ,""           ,""           ,""                         ,""          ,""          ,""            ,""            ,            ,           ,           ,            ,                      })
   o:TableData("SX3"  ,{"EWI"        ,"02"       ,"EWI_PREEMB"    ,"C"       ,20           ,0            ,"Processo"     ,"Processo"     ,"Processo"            , "Processo de Exportacão"   ,"Processo de Exportacão"       ,"Processo de Exportacão"  ,"@!"                       ,""                 ,EEC_USADO   ,""               ,""      ,1          ,""              ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""              ,""             ,""           ,""           ,""                         ,""          ,""          ,""            ,""            ,            ,           ,           ,            ,                      })
   o:TableData("SX3"  ,{"EWI"        ,"03"       ,"EWI_SEQEMB"    ,"C"       ,6            ,0            ,"Seq.Embarq."  ,"Seq.Embarq."  ,"Seq.Embarq."         , "Ordem de Embarque"        ,"Ordem de Embarque"            ,"Ordem de Embarque"       ,"@!"                       ,""                 ,EEC_USADO   ,""               ,""      ,1          ,""              ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""              ,""             ,""           ,""           ,""                         ,""          ,""          ,""            ,""            ,            ,           ,           ,            ,                      })
   o:TableData("SX3"  ,{"EWI"        ,"04"       ,"EWI_TIPO"      ,"C"       ,1            ,0            ,"Tipo"         ,"Tipo"         ,"Tipo"                , "Tipo"                     ,"Tipo"                         ,"Tipo"                    ,"@!"                       ,""                 ,EEC_USADO   ,""               ,""      ,1          ,""              ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""              ,""             ,""           ,""           ,""                         ,""          ,""          ,""            ,""            ,            ,           ,           ,            ,                      })
   o:TableData("SX3"  ,{"EWI"        ,"05"       ,"EWI_CNPJ"      ,"C"       ,14           ,0            ,"CNPJ Fabr."   ,"CNPJ Fabr."   ,"CNPJ Fabr."          , "CNPJ Fabricante"          ,"CNPJ Fabricante"              ,"CNPJ Fabricante"         ,"@!"                       ,""                 ,EEC_USADO   ,""               ,""      ,1          ,""              ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""              ,""             ,""           ,""           ,""                         ,""          ,""          ,""            ,""            ,            ,           ,           ,            ,                      })
   o:TableData("SX3"  ,{"EWI"        ,"06"       ,"EWI_POSIPI"    ,"C"       ,10           ,0            ,"NCM"          ,"NCM"          ,"NCM"                 , "NCM"                      ,"NCM"                          ,"NCM"                     ,"@!"                       ,""                 ,EEC_USADO   ,""               ,""      ,1          ,""              ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""              ,""             ,""           ,""           ,""                         ,""          ,""          ,""            ,""            ,            ,           ,           ,            ,                      })
   o:TableData("SX3"  ,{"EWI"        ,"07"       ,"EWI_ATOCON"    ,"C"       ,13           ,0            ,"Ato Concesso" ,"Ato Concesso" ,"Ato Concesso"        , "Ato Concessorio"          ,"Ato Concessorio"              ,"Ato Concessorio"         ,"@!"                       ,""                 ,EEC_USADO   ,""               ,""      ,1          ,""              ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""              ,""             ,""           ,""           ,""                         ,""          ,""          ,""            ,""            ,            ,           ,           ,            ,                      })
   o:TableData("SX3"  ,{"EWI"        ,"08"       ,"EWI_SEQED3"    ,"C"       ,3            ,0            ,"Seq. Ato"     ,"Seq. Ato"     ,"Seq. Ato"            , "Seq. Ato Concessorio"     ,"Seq. Ato Concessorio"         ,"Seq. Ato Concessorio"    ,"@!"                      ,""                 ,EEC_USADO   ,""               ,""      ,1          ,""              ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""              ,""             ,""           ,""           ,""                         ,""          ,""          ,""            ,""            ,            ,           ,           ,            ,                       })
   o:TableData("SX3"  ,{"EWI"        ,"09"       ,"EWI_FABR"      ,"C"       ,6            ,0            ,"Fabricante"   ,"Fabricante"   ,"Fabricante"          , "Fabricante"               ,"Fabricante"                   ,"Fabricante"              ,"@!"                       ,""                 ,EEC_USADO   ,""               ,""      ,1          ,""              ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""              ,""             ,""           ,""           ,""                         ,""          ,""          ,""            ,""            ,            ,           ,           ,            ,                      })
   o:TableData("SX3"  ,{"EWI"        ,"10"       ,"EWI_NF"        ,"C"       ,5            ,0            ,"Nota Fiscal"  ,"Nota Fiscal"  ,"Nota Fiscal"         , "Nota Fiscal"              ,"Nota Fiscal"                  ,"Nota Fiscal"             ,"@!"                       ,""                 ,EEC_USADO   ,""               ,""      ,1          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""              ,""             ,""           ,""           ,""                         ,""          ,""          ,""            ,""            ,            ,           ,           ,            ,                      })
   o:TableData("SX3"  ,{"EWI"        ,"11"       ,"EWI_SERIE"     ,"C"       ,3            ,0            ,"Serie"        ,"Serie"        ,"Serie"               , "Serie"                    ,"Serie"                        ,"Serie"                   ,"@!"                       ,""                 ,EEC_USADO   ,""               ,""      ,1          ,                ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""              ,""             ,""           ,""           ,""                         ,""          ,""          ,""            ,""            ,            ,           ,           ,            ,                      })
   o:TableData("SX3"  ,{"EWI"        ,"12"       ,"EWI_DTNF"      ,"D"       ,8            ,0            ,"Data NF"      ,"Data NF"      ,"Data NF"             , "Data Nota Fiscal"         ,"Data Nota Fiscal"             ,"Data Nota Fiscal"        ,"@D"                       ,""                 ,EEC_USADO   ,""               ,""      ,1          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""              ,""             ,""           ,""           ,""                         ,""          ,""          ,""            ,""            ,            ,           ,           ,            ,                      })
   o:TableData("SX3"  ,{"EWI"        ,"13"       ,"EWI_QTD"       ,"N"       ,13           ,2            ,"Quantidade"   ,"Quantidade"   ,"Quantidade"          , "Quantidade da Nota"       ,"Quantidade da Nota"           ,"Quantidade da Nota"      ,"@E 99,999,999.99"         ,"Positivo()"       ,EEC_USADO   ,""               ,""      ,1          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""              ,""             ,""           ,""           ,""                         ,""          ,""          ,""            ,""            ,            ,           ,           ,            ,                      })
   o:TableData("SX3"  ,{"EWI"        ,"14"       ,"EWI_VLNF"      ,"N"       ,13           ,2            ,"Vl. Nota"     ,"Vl. Nota"     ,"Vl. Nota"            , "Valor Nota Fiscal"        ,"Valor Nota Fiscal"            ,"Valor Nota Fiscal"       ,"@E 99,999,999.99"         ,"Positivo()"       ,EEC_USADO   ,""               ,""      ,1          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""              ,""             ,""           ,""           ,""                         ,""          ,""          ,""            ,""            ,            ,           ,           ,            ,                      })

   Aadd(o:aHelpProb,{"EYU_VLSCOB"  ,{"Valor sem Cobertura Cambial"}}) 
   Aadd(o:aHelpProb,{"EYU_PESO"    ,{"Peso Liquido em KG"}}) 
   Aadd(o:aHelpProb,{"EYU_OBS"     ,{"Observacao"}})   
   Aadd(o:aHelpProb,{"EWI_FILIAL"  ,{"Filial do Sistema"}})
   Aadd(o:aHelpProb,{"EWI_PREEMB"  ,{"Processo de Exportacao"}})
   Aadd(o:aHelpProb,{"EWI_SEQEMB"  ,{"Sequencia Embarque"}}) 
   Aadd(o:aHelpProb,{"EWI_TIPO"    ,{"Tipo"}}) 
   Aadd(o:aHelpProb,{"EWI_CNPJ"    ,{"CNPJ Fabr."}}) 
   Aadd(o:aHelpProb,{"EWI_POSIPI"  ,{"NCM"}}) 
   Aadd(o:aHelpProb,{"EWI_ATOCON"  ,{"Ato Concessorio"}})
   Aadd(o:aHelpProb,{"EWI_SEQED3"  ,{"Seq. Ato"}})  
   Aadd(o:aHelpProb,{"EWI_FABR"    ,{"Fabricante"}}) 
   Aadd(o:aHelpProb,{"EWI_NF"      ,{"Nota Fiscal"}}) 
   Aadd(o:aHelpProb,{"EWI_SERIE"   ,{"Serie da Nota Fiscal"}}) 
   Aadd(o:aHelpProb,{"EWI_DTNF"    ,{"Data da Nota Fiscal"}}) 
   Aadd(o:aHelpProb,{"EWI_QTD"     ,{"Quantidade da Nota"}}) 
   Aadd(o:aHelpProb,{"EWI_VLNF"    ,{"Valor da Nota"}}) 
   Aadd(o:aHelpProb,{"EE9_ID"      ,{"ID do lote do RE"}}) 
   Aadd(o:aHelpProb,{"EE9_SEQRE"   ,{"Seq. no lote do RE"}})
   Aadd(o:aHelpProb,{"EE9_CATCOT"  ,{"Categoria da Cota"}}) //GFP - 25/07/2012 - Categoria da Cota
   Aadd(o:aHelpProb,{"EWK_CATCOT"  ,{"Categoria da Cota"}}) //GFP - 25/07/2012 - Categoria da Cota

	   //           "X2_CHAVE","X2_PATH","X2_ARQUIVO"             ,"X2_NOME"                ,"X2_NOMESPA"                ,"X2_NOMEENG"           ,"X2_ROTINA" ,"X2_MODO" ,"X2_DELET" ,"X2_TTS" ,"X2_UNICO"              ,"X2_PYME" ,"X2_MODULO"
   o:TableData("SX2"  ,{"EYA"     ,"\DATA\" ,"EYA"+SM0->M0_CODIGO+"0" ,"Integrações"            ,"Archivo de Integraciones"  ,"Integration file"     ,""          ,"E"       ,0          ,""       ,"EYA_FILIAL+EYA_CODINT" ,"S"       , 29         })
   o:TableData("SX2"  ,{"EYB"     ,"\DATA\" ,"EYB"+SM0->M0_CODIGO+"0" ,"Ações"                  ,"Archivo de acciones"       ,"Action file"          ,""          ,"E"       ,0          ,""       ,""                      ,"S"       , 29         })   
   o:TableData("SX2"  ,{"EYC"     ,"\DATA\" ,"EYC"+SM0->M0_CODIGO+"0" ,"Eventos"                ,"Archivo de eventos"        ,"Event file"           ,""          ,"E"       ,0          ,""       ,""                      ,"S"       , 29         })
   o:TableData("SX2"  ,{"EYD"     ,"\DATA\" ,"EYD"+SM0->M0_CODIGO+"0" ,"Dicionario de Tags XML" ,"Diccionario de Tags XML"   ,"XML tag dictionary"   ,""          ,"C"       ,0          ,""       ,""                      ,"S"       , 29         })
   o:TableData("SX2"  ,{"EYE"     ,"\DATA\" ,"EYE"+SM0->M0_CODIGO+"0" ,"Serviçoes"              ,"Archivo de servicios"      ,"Services file"        ,""          ,"C"       ,0          ,""       ,""                      ,"S"       , 29         })
   o:TableData("SX2"  ,{"EYF"     ,"\DATA\" ,"EYF"+SM0->M0_CODIGO+"0" ,"Contratações"           ,"Archivo de contrataciones" ,"Hires file"           ,""          ,"C"       ,0          ,""       ,""                      ,"S"       , 29         }) 
 
   //*** EASYLINK
   If !GetMv("MV_AVG9999",.T.) .Or. ValType(GetMv("MV_AVG9999",,.F.)) == "L"
	   //           "INDICE" ,"ORDEM" ,"CHAVE"                                       ,"DESCRICAO"                               ,"DESCSPA"                                 ,"DESCENG"                              ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ" 
	   o:TableData("SIX"  ,{"EYA"    ,"1"     ,"EYA_FILIAL+EYA_CODINT"                       ,"Cod. Int"                                ,"Cod. Int"                                ,"Int. Code"                            ,"S"      ,""   ,""         ,"S"        })
	   o:TableData("SIX"  ,{"EYB"    ,"1"     ,"EYB_FILIAL+EYB_CODAC"                        ,"Ação"                                    ,"Accion"                                  ,"Action"                               ,"S"      ,""   ,""         ,"S"        })
	   o:TableData("SIX"  ,{"EYC"    ,"1"     ,"EYC_FILIAL+EYC_CODAC+EYC_CODINT+EYC_CODEVE"  ,"Cod.Ação + Código Int. + Cod. Evento"    ,"Cod.Accion + Codigo Int. + Cod. Evento"  ,"Action Code + Int. Code + Event code" ,"S"      ,""   ,""         ,"S"        })      
	   o:TableData("SIX"  ,{"EYD"    ,"1"     ,"EYD_FILIAL+EYD_NAME+EYD_AS"                  ,"Nome da Tag + Tag Pai"                   ,"Nome. de Tag + Tag Princ."               ,"Tag name + Parent Tag"                ,"S"      ,""   ,""         ,"S"        })
	   o:TableData("SIX"  ,{"EYE"    ,"1"     ,"EYE_FILIAL+EYE_CODINT+EYE_CODSRV"            ,"Cod. Int + Cod. Serviço"                 ,"Cod. Int + Cod.Serviço"                  ,"Int. Code + Service code"             ,"S"      ,""   ,""         ,"S"        })
	   o:TableData("SIX"  ,{"EYF"    ,"1"     ,"EYF_FILIAL+EYF_ID+EYF_IDORI"                 ,"ID. Cont. + Nome Int."                   ,"ID. Cont. + Nombre Int."                 ,"Contr. ID + Name Int."                ,"S"      ,""   ,""         ,"S"        })
	   o:TableData("SIX"  ,{"EYF"    ,"2"     ,"EYF_FILIAL+EYF_IDORI"                        ,"Nome Int"                                ,"Nombre Int."                             ,"Name Int."                            ,"S"      ,""   ,""         ,"S"        })
	
	   //           "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"           ,"X3_DESCRIC"  ,"X3_DESCSPA"   ,"X3_DESCENG"    ,"X3_PICTURE" ,"X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD"
	   o:TableData("SX3"  ,{"EYA" , "01" , "EYA_FILIAL" , "C" , 2  , 0 , "Filial"       , "Sucursal"     , "Branch"       , "Filial do sistema"         , "Suc. del sistema"          , "System branch"             , "@!" , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "N" , ""  , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYA" , "02" , "EYA_CODINT" , "C" , 3  , 0 , "Cod. Int"     , "Cod. Int"     , "Int. Code"    , "Código da Integração"      , "Codigo de la Integracion"  , "Integration Code"          , "@!" , "" , TODOS_AVG , "" , "" , 1 , OBRIGAT            , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYA" , "03" , "EYA_NOMINT" , "C" , 40 , 0 , "Nome"         , "Nombre"       , "Name"         , "Nome da Integração"        , "Nombre de la Integracion"  , "Integration Name"          , ""   , "" , TODOS_AVG , "" , "" , 1 , OBRIGAT            , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYA" , "04" , "EYA_CODDES" , "C" , 6  , 0 , "Descrição"    , "Descripcion"  , "Description"  , "Descrição"                 , "Descripcion"               , "Description"               , ""   , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "N" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYA" , "05" , "EYA_VM_DES" , "M" , 10 , 0 , "Descrição"    , "Descripcion"  , "Description"  , "Descrição da Integração"   , "Descripcion Integracion"   , "Integration Description"   , ""   , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "N" , "A" , "V" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYA" , "06" , "EYA_COND"   , "C" , 30 , 0 , "Condição"     , "Condicion"    , "Condition"    , "Condição para uso da Int." , "Condicion para uso de Int" , "Condition to use the Int." , ""   , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "N" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYB" , "01" , "EYB_FILIAL" , "C" , 2  , 0 , "Filial"       , "Sucursal"     , "Branch"       , "Filial do sistema"         , "Suc. del sistema"          , "System branch"             , "@!" , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "N" , ""  , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYB" , "02" , "EYB_CODAC"  , "C" , 3  , 0 , "Ação"         , "Accion"       , "Action"       , "Código da ação"            , "Codigo da la accion"       , "Action code"               , "@!" , "" , TODOS_AVG , "" , "" , 1 , OBRIGAT            , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYB" , "03" , "EYB_DESAC"  , "C" , 40 , 0 , "Desc.Resum."  , "Desc.Resum."  , "Brief Desc."  , "Descrição Resumida"        , "Descripcion Resumida"      , "Brief Description"         , ""   , "" , TODOS_AVG , "" , "" , 1 , OBRIGAT            , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYB" , "04" , "EYB_OBS"    , "C" , 6  , 0 , "Desc. Det."   , "Desc. Det."   , "Det. Desc."   , "Descrição Detalhada"       , "Descripcion Detallada"     , "Detailed Description"      , ""   , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "N" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYB" , "05" , "EYB_VM_OBS" , "M" , 10 , 0 , "Desc. Det."   , "Desc. Det."   , "Det. Desc."   , "Descrição Detalhada"       , "Descripcion Detallada"     , "Detailed Description"      , ""   , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "N" , "A" , "V" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYC" , "01" , "EYC_FILIAL" , "C" , 2  , 0 , "Filial"       , "Sucursal"     , "Branch"       , "Filial do sistema"         , "Suc. del sistema"          , "System branch"             , "@!" , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "N" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "N" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYC" , "02" , "EYC_CODEVE" , "C" , 3  , 0 , "Cod. Evento"  , "Cod. Evento"  , "Event code"   , "Código do Evento"          , "Codigo del Evento"         , "Event code"                , "@!" , "" , TODOS_AVG , "" , "" , 1 , OBRIGAT            , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYC" , "03" , "EYC_CODINT" , "C" , 3  , 0 , "Código Int."  , "Codigo Int."  , "Int. Code"    , "Código da Integração"      , "Codigo de la Integracion"  , "Integration Code"          , ""   , "" , TODOS_AVG , "" , "" , 1 , OBRIGAT            , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYC" , "04" , "EYC_NOMINT" , "C" , 40 , 0 , "Nome Int."    , "Nom.Int."     , "Name Int."    , "Nome da Integração"        , "Nombre de la Integracion"  , "Name of Integration"       , ""   , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "S" , "V" , "V" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYC" , "05" , "EYC_CODAC"  , "C" , 3  , 0 , "Cod.Ação"     , "Cod.Accion"   , "Action Code"  , "Código da Ação"            , "Codigo de la Accion"       , "Action Code"               , "@!" , "" , TODOS_AVG , "" , "" , 1 , OBRIGAT            , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYC" , "06" , "EYC_DESAC"  , "C" , 40 , 0 , "Desc.Ação"    , "Desc.Accion"  , "Desc.Actn"    , "Descrição da Ação"         , "Descripcion de Accion"     , "Description of Action"     , ""   , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "N" , "V" , "V" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYC" , "07" , "EYC_CODSRV" , "C" , 3  , 0 , "Cod. Serviço" , "Cod. Servic." , "Serv. Code"   , "Código do Serviço"         , "Codigo del Servicio"       , "Service Code"              , "@!" , "" , TODOS_AVG , "" , "" , 1 , OBRIGAT            , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYC" , "08" , "EYC_DESSRV" , "C" , 40 , 0 , "Desc. Serv"   , "Desc. Serv"   , "Desc. Serv"   , "Descrição do Serviço"      , "Descripcion Servicio"      , "Description of Service"    , ""   , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "N" , "V" , "V" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYD" , "01" , "EYD_FILIAL" , "C" , 2  , 0 , "Filial"       , "Sucursal"     , "Branch"       , "Filial do sistema"         , "Suc. del sistema"          , "System branch"             , "@!" , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "N" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYD" , "02" , "EYD_NAME"   , "C" , 20 , 0 , "Nome da Tag"  , "Nom. de Tag"  , "Tag name"     , "Nome da Tag"               , "Nombre de la Tag"          , "Tag name"                  , "@!" , "" , TODOS_AVG , "" , "" , 1 , OBRIGAT            , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYD" , "03" , "EYD_TYPE"   , "C" , 1  , 0 , "Tipo de Dado" , "Tipo de Dato" , "Data Type"    , "Tipo de Dado da Tag"       , "Tipo de Dato de la Tag"    , "Tag Data Type"             , ""   , "" , TODOS_AVG , "" , "" , 1 , OBRIGAT            , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYD" , "04" , "EYD_SIZE"   , "N" , 5  , 0 , "Tamanho"      , "Tamano"       , "Size"         , "Tamanho Conteúdo da Tag"   , "Tamano Contenido de Tag"   , "Tag Content Size"          , ""   , "" , TODOS_AVG , "" , "" , 1 , OBRIGAT            , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYD" , "05" , "EYD_DECIM"  , "N" , 2  , 0 , "Decimal"      , "Decimal"      , "Decimal"      , "Número de casas decimais"  , "Numero de decimales"       , "Number of decimals"        , ""   , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYD" , "06" , "EYD_PICT"   , "C" , 50 , 0 , "Picture"      , "Picture"      , "Picture"      , "Picture do Dado"           , "Picture del Dato"          , "Data picture"              , ""   , "" , TODOS_AVG , "" , "" , 1 , OBRIGAT            , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYD" , "07" , "EYD_AS"     , "C" , 20 , 0 , "Tag Pai"      , "Tag Princ."   , "Parent Tag"   , "Tag Pai"                   , "Tag Principal"             , "Parent Tag"                , "@!" , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYE" , "01" , "EYE_FILIAL" , "C" , 2  , 0 , "Filial"       , "Sucursal"     , "Branch"       , "Filial do sistema"         , "Suc. del sistema"          , "System branch"             , "@!" , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "N" , ""  , ""  , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYE" , "02" , "EYE_FUNCT"  , "C" , 20 , 0 , "Função"       , "Funcion"      , "Position"     , "Função"                    , "Funcion"                   , "Position"                  , "@!" , "" , TODOS_AVG , "" , "" , 1 , NOME+TAM+ORDEM+USO , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYE" , "03" , "EYE_ARQXML" , "C" , 20 , 0 , "Arquivo"      , "Archivo"      , "File"         , "Nome do arquivo XML"       , "Nombre del archivo XML"    , "XML file name"             , "@!" , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "N" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYE" , "04" , "EYE_CODINT" , "C" , 3  , 0 , "Cod. Int."    , "Cod. Int."    , "Int. Code"    , "Código da Integração"      , "Codigo de la Integracion"  , "Integration Code"          , ""   , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYE" , "05" , "EYE_NOMINT" , "C" , 40 , 0 , "Nome Int."    , "Nom Integr."  , "Name Int."    , "Nome da Integração"        , "Nombre de la Integracion"  , "Name of Integration"       , ""   , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "S" , "V" , "V" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYE" , "06" , "EYE_CODSRV" , "C" , 3  , 0 , "Cod.Serviço"  , "Cod.Servicio" , "Service code" , "Código do Serviço"         , "Codigo del Servicio"       , "Service code"              , "@!" , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYE" , "07" , "EYE_DESSRV" , "C" , 40 , 0 , "Desc.Resum"   , "Desc.Resum"   , "Brief Desc"   , "Descrição Resumida"        , "Descripcion Resumida"      , "Brief Description"         , ""   , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYE" , "08" , "EYE_OBS"    , "C" , 6  , 0 , "Desc.Det"     , "Desc.Det"     , "Det.Desc."    , "Descrição Detalhada"       , "Descripcion Detallada"     , "Detailed Description"      , ""   , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "N" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYE" , "09" , "EYE_VM_OBS" , "M" , 10 , 0 , "Desc. Det"    , "Desc. Det"    , "Det.Desc."    , "Descrição Detalhada"       , "Descripcion Detallada"     , "Detailed Description"      , ""   , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "N" , "A" , "V" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYF" , "01" , "EYF_FILIAL" , "C" , 2  , 0 , "Filial"       , "Sucursal"     , "Branch"       , "Filial do sistema"         , "Suc. del sistema"          , "System branch"             , "@!" , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "N" , ""  , ""  , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYF" , "02" , "EYF_DESSTA" , "C" , 40 , 0 , "Status"       , "Estatus"      , "Status"       , "Status da Contratação"     , "Estatus de Contratacion"   , "Hiring status"             , ""   , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "S" , "V" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYF" , "03" , "EYF_STATUS" , "C" , 2  , 0 , "Cod. Status"  , "Cod. Estatus" , "Status code"  , "Código do Status"          , "Codigo del Estatus"        , "Status code"               , "@!" , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "N" , "V" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYF" , "04" , "EYF_DATAI"  , "D" , 8  , 0 , "Data Inicio"  , "Fecha Inicio" , "Initial Date" , "Data de Inicio da Cont."   , "Fecha de Inicio da Cuent." , "Contract Commencement Dt." , ""   , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYF" , "05" , "EYF_HORAI"  , "C" , 8  , 0 , "Hora Inicio"  , "Hora Inicio"  , "Beg. Time"    , "Hora de Inicio da Cont."   , "Hora de Inicio de Cont."   , "Contract. Beginning Time"  , ""   , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYF" , "06" , "EYF_DATAF"  , "D" , 8  , 0 , "Data Término" , "Fecha Términ" , "End. Date"    , "Data de Término da Cont."  , "Fecha de Término de Cuent" , "Contract. End. Date"       , ""   , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYF" , "07" , "EYF_HORAF"  , "C" , 8  , 0 , "Hora Termino" , "Hora Termino" , "End Time"     , "Hora de Termino da Cont."  , "Hora de Termino de Cont."  , "Contract.End.Time"         , ""   , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYF" , "08" , "EYF_ARQXML" , "C" , 20 , 0 , "Arq. XML"     , "Arch. XML"    , "XML file"     , "Arquivo XML gerado"        , "Archivo XML generado"      , "XMl file generated"        , "@!" , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "N" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYF" , "09" , "EYF_USER"   , "C" , 25 , 0 , "Usuário"      , "Usuario"      , "User"         , "Usuário"                   , "Usuario"                   , "User"                      , ""   , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYF" , "10" , "EYF_ID"     , "C" , 20 , 0 , "ID. Cont."    , "ID. Cont."    , "Contr. ID"    , "ID da Contratação"         , "ID de la Contratacion"     , "Contracting ID"            , "@!" , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "N" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYF" , "11" , "EYF_IDORI"  , "C" , 20 , 0 , "Nome Int."    , "Nombre Int."  , "Name Int."    , "ID da origem da Cont."     , "ID del origen de Cont."    , "ID of origin of Acct."     , "@!" , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "N" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYF" , "12" , "EYF_NOMINT" , "C" , 40 , 0 , "Nome Int."    , "Nombre Int."  , "Name Int."    , "Nome da Integração"        , "Nombre de la Integracion"  , "Name of Integration"       , ""   , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "N" , "V" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYF" , "13" , "EYF_CODINT" , "C" , 3  , 0 , "Código Int."  , "Codigo Int."  , "Int. Code"    , "Código da Integração"      , "Codigo de la Integracion"  , "Integration Code"          , ""   , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "N" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYF" , "14" , "EYF_CODAC"  , "C" , 3  , 0 , "Cod. Ação"    , "Cod. Accion"  , "Action Code"  , "Código da Ação"            , "Codigo de la Accion"       , "Action Code"               , "@!" , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "N" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYF" , "15" , "EYF_DESAC"  , "C" , 40 , 0 , "Desc. Ação"   , "Desc. Accion" , "Desc.Action"  , "Descrição da Ação"         , "Descripcion de la Accion"  , "Description of Action"     , ""   , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "N" , "V" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" }) 
	   o:TableData("SX3"  ,{"EYF" , "16" , "EYF_CODEVE" , "C" , 3  , 0 , "Cod. Evento"  , "Cod. Evento"  , "Event Code"   , "Código do Evento"          , "Codigo del Evento"         , "Event Code"                , "@!" , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "N" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" })
	   o:TableData("SX3"  ,{"EYF" , "17" , "EYF_CODSRV" , "C" , 3  , 0 , "Cod. Serviço" , "Cod. Servic." , "Serv. Code"   , "Código do Serviço"         , "Codigo del Servicio"       , "Service Code"              , "@!" , "" , TODOS_AVG , "" , "" , 1 , ""                 , "" , "" , "" , "N" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" })
	
	   Aadd(o:aHelpProb,{"EYA_FILIAL" , {"Filial do sistema"}})
	   Aadd(o:aHelpProb,{"EYA_CODINT" , {"Código da Integração"}})
	   Aadd(o:aHelpProb,{"EYA_NOMINT" , {"Nome da Integração"}})
	   Aadd(o:aHelpProb,{"EYA_CODDES" , {"Descrição"}})
	   Aadd(o:aHelpProb,{"EYA_VM_DES" , {"Descrição da Integração"}})
	   Aadd(o:aHelpProb,{"EYA_COND"   , {"Condição para uso da ","Integração"}})
	   Aadd(o:aHelpProb,{"EYB_FILIAL" , {"Filial do sistema"}})
	   Aadd(o:aHelpProb,{"EYB_CODAC"  , {"Código da ação"}})
	   Aadd(o:aHelpProb,{"EYB_DESAC"  , {"Descrição Resumida"}})
	   Aadd(o:aHelpProb,{"EYB_OBS"    , {"Descrição Detalhada"}})
	   Aadd(o:aHelpProb,{"EYB_VM_OBS" , {"Descrição Detalhada"}})
	   Aadd(o:aHelpProb,{"EYC_FILIAL" , {"Filial do sistema"}})
	   Aadd(o:aHelpProb,{"EYC_CODEVE" , {"Código do Evento"}})
	   Aadd(o:aHelpProb,{"EYC_CODINT" , {"Código da Integração"}})
	   Aadd(o:aHelpProb,{"EYC_NOMINT" , {"Nome da Integração"}})
	   Aadd(o:aHelpProb,{"EYC_CODAC"  , {"Código da Ação"}})
	   Aadd(o:aHelpProb,{"EYC_DESAC"  , {"Descrição da Ação"}})
	   Aadd(o:aHelpProb,{"EYC_CODSRV" , {"Código do Serviço"}})
	   Aadd(o:aHelpProb,{"EYC_DESSRV" , {"Descrição do Serviço"}})
	   Aadd(o:aHelpProb,{"EYD_FILIAL" , {"Filial do sistema"}})
	   Aadd(o:aHelpProb,{"EYD_NAME"   , {"Nome da Tag"}})
	   Aadd(o:aHelpProb,{"EYD_TYPE"   , {"Tipo de Dado da Tag"}})
	   Aadd(o:aHelpProb,{"EYD_SIZE"   , {"Tamanho Conteúdo da Tag"}})
	   Aadd(o:aHelpProb,{"EYD_DECIM"  , {"Número de casas decimais"}})
	   Aadd(o:aHelpProb,{"EYD_PICT"   , {"Picture do Dado"}})
	   Aadd(o:aHelpProb,{"EYD_AS"     , {"Tag Pai"}})
	   Aadd(o:aHelpProb,{"EYE_FILIAL" , {"Filial do sistema"}})
	   Aadd(o:aHelpProb,{"EYE_FUNCT" , {"Função"}})
	   Aadd(o:aHelpProb,{"EYE_ARQXML" , {"Nome do arquivo XML"}})
	   Aadd(o:aHelpProb,{"EYE_CODINT" , {"Código da Integração"}})
	   Aadd(o:aHelpProb,{"EYE_NOMINT" , {"Nome da Integração"}})
	   Aadd(o:aHelpProb,{"EYE_CODSRV" , {"Código do Serviço"}})
	   Aadd(o:aHelpProb,{"EYE_DESSRV" , {"Descrição Resumida"}})
	   Aadd(o:aHelpProb,{"EYE_OBS"    , {"Descrição Detalhada"}})
	   Aadd(o:aHelpProb,{"EYE_VM_OBS" , {"Descrição Detalhada"}})
	   Aadd(o:aHelpProb,{"EYF_FILIAL" , {"Filial do sistema"}})
	   Aadd(o:aHelpProb,{"EYF_DESSTA" , {"Status da Contratação"}})
	   Aadd(o:aHelpProb,{"EYF_STATUS" , {"Código do Status"}})
	   Aadd(o:aHelpProb,{"EYF_DATAI"  , {"Data de Inicio da ","Contratação"}})
	   Aadd(o:aHelpProb,{"EYF_HORAI"  , {"Hora de Inicio da ","Contratação"}})
	   Aadd(o:aHelpProb,{"EYF_DATAF"  , {"Data de Término da ","Contratação"}})
	   Aadd(o:aHelpProb,{"EYF_HORAF"  , {"Hora de Termino da ","Contratação"}})
	   Aadd(o:aHelpProb,{"EYF_ARQXML" , {"Arquivo XML gerado"}})
	   Aadd(o:aHelpProb,{"EYF_USER"   , {"Usuário"}})
	   Aadd(o:aHelpProb,{"EYF_ID"     , {"ID da Contratação"}})
	   Aadd(o:aHelpProb,{"EYF_IDORI"  , {"ID da origem da ","Contratação"}})
	   Aadd(o:aHelpProb,{"EYF_NOMINT" , {"Nome da Integração"}})
	   Aadd(o:aHelpProb,{"EYF_CODINT" , {"Código da Integração"}})
	   Aadd(o:aHelpProb,{"EYF_CODAC"  , {"Código da Ação"}})
	   Aadd(o:aHelpProb,{"EYF_DESAC"  , {"Descrição da Ação"}})
	   Aadd(o:aHelpProb,{"EYF_CODEVE" , {"Código do Evento"}})
	   Aadd(o:aHelpProb,{"EYF_CODSRV" , {"Código do Serviço"}})
	
	   Aadd(o:aHelpSol,{"EYA_FILIAL" , {"Filial do sistema"}})
	   Aadd(o:aHelpSol,{"EYA_CODINT" , {"Código da Integração"}})
	   Aadd(o:aHelpSol,{"EYA_NOMINT" , {"Nome da Integração"}})
	   Aadd(o:aHelpSol,{"EYA_CODDES" , {"Descrição"}})
	   Aadd(o:aHelpSol,{"EYA_VM_DES" , {"Descrição da Integração"}})
	   Aadd(o:aHelpSol,{"EYA_COND"   , {"Condição para uso da ","Integração"}})
	   Aadd(o:aHelpSol,{"EYB_FILIAL" , {"Filial do sistema"}})
	   Aadd(o:aHelpSol,{"EYB_CODAC"  , {"Código da ação"}})
	   Aadd(o:aHelpSol,{"EYB_DESAC"  , {"Descrição Resumida"}})
	   Aadd(o:aHelpSol,{"EYB_OBS"    , {"Descrição Detalhada"}})
	   Aadd(o:aHelpSol,{"EYB_VM_OBS" , {"Descrição Detalhada"}})
	   Aadd(o:aHelpSol,{"EYC_FILIAL" , {"Filial do sistema"}})
	   Aadd(o:aHelpSol,{"EYC_CODEVE" , {"Código do Evento"}})
	   Aadd(o:aHelpSol,{"EYC_CODINT" , {"Código da Integração"}})
	   Aadd(o:aHelpSol,{"EYC_NOMINT" , {"Nome da Integração"}})
	   Aadd(o:aHelpSol,{"EYC_CODAC"  , {"Código da Ação"}})
	   Aadd(o:aHelpSol,{"EYC_DESAC"  , {"Descrição da Ação"}})
	   Aadd(o:aHelpSol,{"EYC_CODSRV" , {"Código do Serviço"}})
	   Aadd(o:aHelpSol,{"EYC_DESSRV" , {"Descrição do Serviço"}})
	   Aadd(o:aHelpSol,{"EYD_FILIAL" , {"Filial do sistema"}})
	   Aadd(o:aHelpSol,{"EYD_NAME"   , {"Nome da Tag"}})
	   Aadd(o:aHelpSol,{"EYD_TYPE"   , {"Tipo de Dado da Tag"}})
	   Aadd(o:aHelpSol,{"EYD_SIZE"   , {"Tamanho Conteúdo da Tag"}})
	   Aadd(o:aHelpSol,{"EYD_DECIM"  , {"Número de casas decimais"}})
	   Aadd(o:aHelpSol,{"EYD_PICT"   , {"Picture do Dado"}})
	   Aadd(o:aHelpSol,{"EYD_AS"     , {"Tag Pai"}})
	   Aadd(o:aHelpSol,{"EYE_FILIAL" , {"Filial do sistema"}})
	   Aadd(o:aHelpSol,{"EYE_FUNCT"  , {"Função"}})
	   Aadd(o:aHelpSol,{"EYE_ARQXML" , {"Nome do arquivo XML"}})
	   Aadd(o:aHelpSol,{"EYE_CODINT" , {"Código da Integração"}})
	   Aadd(o:aHelpSol,{"EYE_NOMINT" , {"Nome da Integração"}})
	   Aadd(o:aHelpSol,{"EYE_CODSRV" , {"Código do Serviço"}})
	   Aadd(o:aHelpSol,{"EYE_DESSRV" , {"Descrição Resumida"}})
	   Aadd(o:aHelpSol,{"EYE_OBS"    , {"Descrição Detalhada"}})
	   Aadd(o:aHelpSol,{"EYE_VM_OBS" , {"Descrição Detalhada"}})
	   Aadd(o:aHelpSol,{"EYF_FILIAL" , {"Filial do sistema"}})
	   Aadd(o:aHelpSol,{"EYF_DESSTA" , {"Status da Contratação"}})
	   Aadd(o:aHelpSol,{"EYF_STATUS" , {"Código do Status"}})
	   Aadd(o:aHelpSol,{"EYF_DATAI"  , {"Data de Inicio da ","Contratação"}})
	   Aadd(o:aHelpSol,{"EYF_HORAI"  , {"Hora de Inicio da ","Contratação"}})
	   Aadd(o:aHelpSol,{"EYF_DATAF"  , {"Data de Término da ","Contratação"}})
	   Aadd(o:aHelpSol,{"EYF_HORAF"  , {"Hora de Termino da ","Contratação"}})
	   Aadd(o:aHelpSol,{"EYF_ARQXML" , {"Arquivo XML gerado"}})
	   Aadd(o:aHelpSol,{"EYF_USER"   , {"Usuário"}})
	   Aadd(o:aHelpSol,{"EYF_ID"     , {"ID da Contratação"}})
	   Aadd(o:aHelpSol,{"EYF_IDORI"  , {"ID da origem da ","Contratação"}})
	   Aadd(o:aHelpSol,{"EYF_NOMINT" , {"Nome da Integração"}})
	   Aadd(o:aHelpSol,{"EYF_CODINT" , {"Código da Integração"}})
	   Aadd(o:aHelpSol,{"EYF_CODAC"  , {"Código da Ação"}})
	   Aadd(o:aHelpSol,{"EYF_DESAC"  , {"Descrição da Ação"}})
	   Aadd(o:aHelpSol,{"EYF_CODEVE" , {"Código do Evento"}})
	   Aadd(o:aHelpSol,{"EYF_CODSRV" , {"Código do Serviço"}})
   EndIf
   //***

Return NIL


Static Function AtuEasyLink()
Local cLog := "", lAtu := .F.

   EYA->(DbSetOrder(1))
   If !EYA->(DbSeek(xFilial()+"100"))
      lAtu := .T.
      EYA->(RecLock("EYA", .T.))
      EYA->EYA_FILIAL := xFilial("EYA")
      EYA->EYA_CODINT := "100"
      EYA->EYA_NOMINT := "SigaEEC - NovoEX"
      EYA->EYA_COND   := "EECFlags('NOVOEX')"
      EYA->(MsUnlock())
   EndIf

   EYB->(DbSetOrder(1))
   If !EYB->(DbSeek(xFilial()+"100"))
      lAtu := .T.
      EYB->(RecLock("EYB", .T.))
      EYB->EYB_FILIAL := xFilial("EYB")
      EYB->EYB_CODAC  := "100"
      EYB->EYB_DESAC  := "Envio RE NovoEx"
      EYB->(MsUnlock())
   EndIf

   EYC->(DbSetOrder(1))
   If !EYC->(DbSeek(xFilial()+"100"+"100"+"001"))
      lAtu := .T.
      EYC->(RecLock("EYC", .T.))
      EYC->EYC_FILIAL := xFilial("EYC")
      EYC->EYC_CODAC  := "100"
      EYC->EYC_CODINT := "100"
      EYC->EYC_CODEVE := "001"
      EYC->EYC_CODSRV := "100"
      EYC->(MsUnlock())
   EndIf

   EYD->(DbSetOrder(1))
   If !EYD->(DbSeek(xFilial()+"XML"))
      lAtu := .T.
      EYD->(RecLock("EYD", .T.))
      EYD->EYD_FILIAL := xFilial("EYD")
      EYD->EYD_NAME   := "XML"
      EYD->EYD_TYPE   := "X"
      EYD->EYD_SIZE   := 100
      EYD->(MsUnlock())
   EndIf

   EYD->(DbSetOrder(1))
   If !EYD->(DbSeek(xFilial()+"SRV_STATUS"))
      lAtu := .T.
      EYD->(RecLock("EYD", .T.))
      EYD->EYD_FILIAL := xFilial("EYD")
      EYD->EYD_NAME   := "SRV_STATUS"
      EYD->EYD_TYPE   := "L"
      EYD->EYD_SIZE   := 3
      EYD->(MsUnlock())
   EndIf

   EYE->(DbSetOrder(1))   
   If !EYE->(DbSeek(xFilial()+"100"+"100"))
      lAtu := .T.
      EYE->(RecLock("EYE", .T.))
      EYE->EYE_FILIAL := xFilial("EYE")
      EYE->EYE_ARQXML := "novoex_novo_re.xml"
      EYE->EYE_CODINT := "100"
      EYE->EYE_CODSRV := "100"
      EYE->EYE_DESSRV := "Geração de novo RE - NovoEX"
      EYE->(MsUnlock())
   EndIf
   
   If lAtu
      cLog := "Foram atualizadas as tabelas de controle de serviços EasyLink na filial "+ cFilAnt + ". " + ENTER
   Else
      cLog := "Não foi necessário atualizar as tabelas de controle de serviços EasyLink na filial "+ cFilAnt + ". " + ENTER
   EndIf

Return cLog

Static Function CriaXMLEasyLink()
Local cLog := "", cXML := ""
Local cFile := ""
Local nHandler
Local cError := "",cWarning := ""
Local lPoeAspas := !(cxml := "<EASY id='teste'></EASY>",Len(XMLSaveStr(xmlParser(cXml,"_", @cError, @cWarning)))==Len(cxml))
cXML := ""

   
   If !lIsDir(GetMv("MV_AVG0135",,"\comex\easylink\xml"))
      SetMv("MV_AVG0135","\comex\easylink\xml")
   EndIf
   
   cFile    := GetMv("MV_AVG0135",,"\comex\easylink\xml") + "\" + "novoex_novo_re.xml"
   
   If File(cFile)
      If FErase(cFile) < 0
         cLog := "Não foi possivel excluir o arquivo antigo 'novoex_novo_re.xml' para atualizacao." + ENTER
         Return cLog
      Else
         cLog := "Excluido o arquivo antigo 'novoex_novo_re.xml' para atualizacao." + ENTER
      EndIf
   Else
      cLog := "Criando arquivo 'novoex_novo_re.xml' para atualizacao." + ENTER
   EndIf
   /*If File(cFile)
      cLog := "Não foi necessário criar novo arquivo para o serviço 'novoex_novo_re.xml'." + ENTER
      Return cLog
   EndIf*/
   
   nHandler := FCreate(cFile)
   
   cXML += "<EASYLINK>"+CHR(13)+CHR(10)
   cXML += "<SERVICE>"+CHR(13)+CHR(10)
   cXML += "<ID>100</ID>"+CHR(13)+CHR(10)
   cXML += "<DATA_SELECTION>"+CHR(13)+CHR(10)
   cXML += "<XML ELINKINFO = " + Chr(34) + "'DICTAGS_OFF'" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<lote idArquivo = " + Chr(34) + if(lPoeAspas,"Chr(34) + ","")+"cId"+if(lPoeAspas,"+ Chr(34)","") + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<qtdREs>EI100QtdRE(cId)</qtdREs>"+CHR(13)+CHR(10)
   cXML += "<ALIAS>" + Chr(34) + "EWK" + Chr(34) + "</ALIAS>"+CHR(13)+CHR(10)
   cXML += "<ORDER>1</ORDER>"+CHR(13)+CHR(10)
   cXML += "<SEEK>xFilial(" + Chr(34) + "EWK" + Chr(34) + ")+cId</SEEK>"+CHR(13)+CHR(10)
   cXML += "<WHILE COND = 'EWK->(EWK_FILIAL+EWK_ID) == xFilial(" + Chr(34) + "EWK" + Chr(34) + ")+cId' REPL = " + Chr(34) + "'1'" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<IF_01  COND = " + Chr(34) + "lRelXML == .F." + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<registro-exportacao>"+CHR(13)+CHR(10)
   cXML += "<adicao-re-lote>if(EWK->(FieldPos('EWK_ANEXO')>0 .AND. Val(EWK_ANEXO)>1)," + Chr(34) + "S" + Chr(34) + "," + Chr(34) + "N" + Chr(34) + ")</adicao-re-lote>"+CHR(13)+CHR(10)
   cXML += "<nr-processo-exportador>AllTrim(EWK->EWK_PREEMB)</nr-processo-exportador>"+CHR(13)+CHR(10)
   cXML += "<IF_01 COND = " + Chr(34) + "EWK->EWK_TIPEXP == 'F'" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<cpf-exportador>AllTrim(EWK->EWK_CGCEXP)</cpf-exportador>"+CHR(13)+CHR(10)
   cXML += "</IF_01>"+CHR(13)+CHR(10)
   cXML += "<IF_02 COND = " + Chr(34) + "EWK->EWK_TIPEXP == 'J'" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<cnpj-exportador>AllTrim(EWK->EWK_CGCEXP)</cnpj-exportador>"+CHR(13)+CHR(10)
   cXML += "</IF_02>"+CHR(13)+CHR(10)
   cXML += "<IF_03 COND = " + Chr(34) + "!Empty(EWK->EWK_CODEN1)" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<enquadramento>"+CHR(13)+CHR(10)
   cXML += "<codigo-enquadramento>AllTrim(EWK->EWK_CODEN1)</codigo-enquadramento>"+CHR(13)+CHR(10)
   cXML += "</enquadramento>"+CHR(13)+CHR(10)
   cXML += "</IF_03>"+CHR(13)+CHR(10)
   cXML += "<IF_04 COND = " + Chr(34) + "!Empty(EWK->EWK_CODEN2)" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<enquadramento>"+CHR(13)+CHR(10)
   cXML += "<codigo-enquadramento>AllTrim(EWK->EWK_CODEN2)</codigo-enquadramento>"+CHR(13)+CHR(10)
   cXML += "</enquadramento>"+CHR(13)+CHR(10)
   cXML += "</IF_04>"+CHR(13)+CHR(10)
   cXML += "<IF_05 COND = " + Chr(34) + "!Empty(EWK->EWK_CODEN3)" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<enquadramento>"+CHR(13)+CHR(10)
   cXML += "<codigo-enquadramento>AllTrim(EWK->EWK_CODEN3)</codigo-enquadramento>"+CHR(13)+CHR(10)
   cXML += "</enquadramento>"+CHR(13)+CHR(10)
   cXML += "</IF_05>"+CHR(13)+CHR(10)
   cXML += "<IF_06 COND = " + Chr(34) + "!Empty(EWK->EWK_CODEN4)" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<enquadramento>"+CHR(13)+CHR(10)
   cXML += "<codigo-enquadramento>AllTrim(EWK->EWK_CODEN4)</codigo-enquadramento>"+CHR(13)+CHR(10)
   cXML += "</enquadramento>"+CHR(13)+CHR(10)
   cXML += "</IF_06>"+CHR(13)+CHR(10)
   cXML += "<IF_07 COND = " + Chr(34) + "!Empty(EWK->EWK_DTLIM)" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<data-limite>AllTrim(SI100DtSisco(EWK->EWK_DTLIM))</data-limite>"+CHR(13)+CHR(10)
   cXML += "</IF_07>"+CHR(13)+CHR(10)
   cXML += "<IF_08 COND = " + Chr(34) + "!Empty(EWK->EWK_MARSAC)" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<percentual-margem-nao-sacada>AllTrim(STR(EWK->EWK_MARSAC))</percentual-margem-nao-sacada>"+CHR(13)+CHR(10)
   cXML += "</IF_08>"+CHR(13)+CHR(10)
   cXML += "<IF_09 COND = " + Chr(34) + "!Empty(EWK->EWK_GDRPRO)" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<numero-processo>AllTrim(Str(EWK->EWK_GDRPRO))</numero-processo>"+CHR(13)+CHR(10)
   cXML += "</IF_09>"+CHR(13)+CHR(10)
   cXML += "<IF_10 COND = " + Chr(34) + "!Empty(EWK->EWK_NUMRC)" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<rc-vinculado>AllTrim(EWK->EWK_NUMRC)</rc-vinculado>"+CHR(13)+CHR(10)
   cXML += "</IF_10>"+CHR(13)+CHR(10)
   cXML += "<IF_11 COND = " + Chr(34) + "!Empty(EWK->EWK_NUMRV)" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<rv-vinculado>AllTrim(EWK->EWK_NUMRV)</rv-vinculado>"+CHR(13)+CHR(10)
   cXML += "</IF_11>"+CHR(13)+CHR(10)
   cXML += "<IF_12 COND = " + Chr(34) + "!Empty(EWK->EWK_NUMREV)" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<re-vinculado>AllTrim(EWK->EWK_NUMREV)</re-vinculado>"+CHR(13)+CHR(10)
   cXML += "</IF_12>"+CHR(13)+CHR(10)
   cXML += "<IF_13 COND = " + Chr(34) + "!Empty(EWK->EWK_NUMDIV)" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<di-vinculado>AllTrim(EWK->EWK_NUMDIV)</di-vinculado>"+CHR(13)+CHR(10)
   cXML += "</IF_13>"+CHR(13)+CHR(10)
   cXML += "<nome-importador>AllTrim(EWK->EWK_NOMIMP)</nome-importador>"+CHR(13)+CHR(10)
   cXML += "<endereco-importador>AllTrim(EWK->EWK_ENDIMP)</endereco-importador>"+CHR(13)+CHR(10)
   cXML += "<pais-destino>AllTrim(EWK->EWK_PAISDE)</pais-destino>"+CHR(13)+CHR(10)
   cXML += "<pais-importador>AllTrim(EWK->EWK_PAISIM)</pais-importador>"+CHR(13)+CHR(10)
   cXML += "<IF_14 COND = " + Chr(34) + "!Empty(EWK->EWK_INSCOM)" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<instrumento-comercial>"+CHR(13)+CHR(10)
   cXML += "<tipo-instrumento>AllTrim(EWK->EWK_TPINST)</tipo-instrumento>"+CHR(13)+CHR(10)
   cXML += "<codigo-instrumento>AllTrim(EWK->EWK_INSCOM)</codigo-instrumento>"+CHR(13)+CHR(10)
   cXML += "</instrumento-comercial>"+CHR(13)+CHR(10)
   cXML += "</IF_14>"+CHR(13)+CHR(10)
   cXML += "<orgao-rf-despacho>AllTrim(EWK->EWK_RFDESP)</orgao-rf-despacho>"+CHR(13)+CHR(10)
   cXML += "<orgao-rf-embarque>AllTrim(EWK->EWK_RFEMB)</orgao-rf-embarque>"+CHR(13)+CHR(10)
   cXML += "<condicao-venda>AllTrim(EWK->EWK_INCOTE)</condicao-venda>"+CHR(13)+CHR(10)
   cXML += "<modalidade-pagamento>AllTrim(EWK->EWK_MODPAG)</modalidade-pagamento>"+CHR(13)+CHR(10)
   cXML += "<moeda>AllTrim(EWK->EWK_MOEDA)</moeda>"+CHR(13)+CHR(10)
   cXML += "<re-base>"+CHR(13)+CHR(10)
   cXML += "<valor-sem-cobertura>AllTrim(Str(EWK->EWK_VLSCOB))</valor-sem-cobertura>"+CHR(13)+CHR(10)
   cXML += "<valor-com-cobertura>AllTrim(Str(EWK->EWK_VLCCOB))</valor-com-cobertura>"+CHR(13)+CHR(10)
   cXML += "<valor-consignacao>AllTrim(Str(EWK->EWK_VLCONS))</valor-consignacao>"+CHR(13)+CHR(10)
   cXML += "</re-base>"+CHR(13)+CHR(10)
   cXML += "<IF_15 COND = " + Chr(34) + "EWK->EWK_VLFINA > 0" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<valor-financiamento>AllTrim(Str(EWK->EWK_VLFINA))</valor-financiamento>"+CHR(13)+CHR(10)
   cXML += "</IF_15>"+CHR(13)+CHR(10)
   cXML += "<condicao-fabricante>AllTrim(EWK->EWK_EXPFAB)</condicao-fabricante>"+CHR(13)+CHR(10)
   cXML += "<mercadoria-destaque>AllTrim(EWK->EWK_NCM)</mercadoria-destaque>"+CHR(13)+CHR(10)
   cXML += "<IF_16 COND = " + Chr(34) + "!Empty(EWK->EWK_NALADI)" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<naladi>AllTrim(EWK->EWK_NALADI)</naladi>"+CHR(13)+CHR(10)
   cXML += "</IF_16>"+CHR(13)+CHR(10)
   cXML += "<descricao-unidade-medida-comercial>AllTrim(EWK->EWK_UMCOM)</descricao-unidade-medida-comercial>"+CHR(13)+CHR(10)
   cXML += "<prazo-pagamento>AllTrim(Str(EWK->EWK_PRAZO))</prazo-pagamento>"+CHR(13)+CHR(10)
   cXML += "<ALIAS_01>" + Chr(34) + "EWL" + Chr(34) + "</ALIAS_01>"+CHR(13)+CHR(10)
   cXML += "<ORDER_01>1</ORDER_01>"+CHR(13)+CHR(10)
   cXML += "<SEEK_01>xFilial(" + Chr(34) + "EWL" + Chr(34) + ")+EWK->(EWK_ID+EWK_SEQRE)</SEEK_01>"+CHR(13)+CHR(10)
   cXML += "<SKIP>" + Chr(34) + "EWL" + Chr(34) + "</SKIP>"+CHR(13)+CHR(10)
   cXML += "<IF_20 COND = " + Chr(34) + "EWL->(EWL_FILIAL+EWL_ID+EWL_SEQRE) == xFilial('EWL')+EWK->(EWK_ID+EWK_SEQRE)" + Chr(34) + ">"+CHR(13)+CHR(10)    
   cXML += "<SEEK_04>xFilial(" + Chr(34) + "EWL" + Chr(34) + ")+EWK->(EWK_ID+EWK_SEQRE)</SEEK_04>"+CHR(13)+CHR(10)
   cXML += "<WHILE_01 COND = " + Chr(34) + "EWL->(EWL_FILIAL+EWL_ID+EWL_SEQRE) == xFilial('EWL')+EWK->(EWK_ID+EWK_SEQRE)" + Chr(34) + " REPL = " + Chr(34) + "'1'" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<item-mercadoria>"+CHR(13)+CHR(10)
   cXML += "<descricao>AllTrim(EWL->EWL_DESCR)</descricao>"+CHR(13)+CHR(10)
   cXML += "<valor-condicao-venda>AllTrim(Str(EWL->EWL_VLVEND))</valor-condicao-venda>"+CHR(13)+CHR(10)
   cXML += "<valor-local-embarque>AllTrim(Str(EWL->EWL_VLFOB))</valor-local-embarque>"+CHR(13)+CHR(10)
   cXML += "<quantidade-comercializada>AllTrim(Str(EWL->EWL_QTD))</quantidade-comercializada>"+CHR(13)+CHR(10)
   cXML += "<quantidade-estatistica>AllTrim(Str(EWL->EWL_QTDNCM))</quantidade-estatistica>"+CHR(13)+CHR(10)
   cXML += "<numero-peso-liquido>AllTrim(Str(EWL->EWL_PESO))</numero-peso-liquido>"+CHR(13)+CHR(10)
   cXML += "</item-mercadoria>"+CHR(13)+CHR(10)
   cXML += "<SKIP>" + Chr(34) + "EWL" + Chr(34) + "</SKIP>"+CHR(13)+CHR(10)
   cXML += "</WHILE_01>"+CHR(13)+CHR(10)   
   cXML += "</IF_20>"+CHR(13)+CHR(10)
   cXML += "<SEEK_05>xFilial(" + Chr(34) + "EWL" + Chr(34) + ")+EWK->(EWK_ID+EWK_SEQRE)</SEEK_05>"+CHR(13)+CHR(10)
   cXML += "<SKIP_02>" + Chr(34) + "EWL" + Chr(34) + "</SKIP_02>"+CHR(13)+CHR(10)  
   cXML += "<IF_21 COND = " + Chr(34) + "!EWL->(EWL_FILIAL+EWL_ID+EWL_SEQRE) == xFilial('EWL')+EWK->(EWK_ID+EWK_SEQRE)" + Chr(34) + ">"+CHR(13)+CHR(10)   
   cXML += "<SEEK_06>xFilial(" + Chr(34) + "EWL"  + Chr(34) + ")+EWK->(EWK_ID+EWK_SEQRE)</SEEK_06>"+CHR(13)+CHR(10)
   cXML += "<item-mercadoria-unico>"+CHR(13)+CHR(10)
   cXML += "<descricao>AllTrim(EWL->EWL_DESCR)</descricao>"+CHR(13)+CHR(10)
   cXML += "<valor-condicao-venda>AllTrim(Str(EWL->EWL_VLVEND))</valor-condicao-venda>"+CHR(13)+CHR(10)
   cXML += "<valor-local-embarque>AllTrim(Str(EWL->EWL_VLFOB))</valor-local-embarque>"+CHR(13)+CHR(10)
   cXML += "<quantidade-comercializada>AllTrim(Str(EWL->EWL_QTD))</quantidade-comercializada>"+CHR(13)+CHR(10)
   cXML += "<quantidade-estatistica>AllTrim(Str(EWL->EWL_QTDNCM))</quantidade-estatistica>"+CHR(13)+CHR(10)
   cXML += "<numero-peso-liquido>AllTrim(Str(EWL->EWL_PESO))</numero-peso-liquido>"+CHR(13)+CHR(10)
   cXML += "</item-mercadoria-unico>"+CHR(13)+CHR(10)
   cXML += "<SKIP>" + Chr(34) + "EWL" + Chr(34) + "</SKIP>"+CHR(13)+CHR(10)
   cXML += "</IF_21>"+CHR(13)+CHR(10)
   cXML += "<IF_17 COND = " + Chr(34) + "!Empty(EWK->EWK_PERCOM)" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<percentual-comissao-agente>AllTrim(Str(EWK->EWK_PERCOM))</percentual-comissao-agente>"+CHR(13)+CHR(10)
   cXML += "</IF_17>"+CHR(13)+CHR(10)
   cXML += "<IF_18 COND = " + Chr(34) + "!Empty(EWK->EWK_TIPCOM)" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<tipo-comissao>AllTrim(EWK->EWK_TIPCOM)</tipo-comissao>"+CHR(13)+CHR(10)
   cXML += "</IF_18>"+CHR(13)+CHR(10)
   cXML += "<categoria-cota>AllTrim(EWK->EWK_CATCOT)</categoria-cota>"+CHR(13)+CHR(10)
   //cXML += "<categoria-cota/>"+CHR(13)+CHR(10)   //GFP - 25/07/2012
   cXML += "<IF_19 COND = " + Chr(34) + "!Empty(If(EWK->(FieldPos('EWK_OBS'))==0,Msmm(EWK->EWK_CODOBS),EWK->EWK_OBS))" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<observacao>AllTrim(If(EWK->(FieldPos('EWK_OBS'))==0,Msmm(EWK->EWK_CODOBS),EWK->EWK_OBS))</observacao>"+CHR(13)+CHR(10)
   cXML += "</IF_19>"+CHR(13)+CHR(10)
   cXML += "<ALIAS_02>" + Chr(34) + "EWM" + Chr(34) + "</ALIAS_02>"+CHR(13)+CHR(10)
   cXML += "<ORDER_02>1</ORDER_02>"+CHR(13)+CHR(10)
   cXML += "<SEEK_02>xFilial(" + Chr(34) + "EWM" + Chr(34) + ")+EWK->(EWK_ID+EWK_SEQRE)</SEEK_02>"+CHR(13)+CHR(10)
   cXML += "<WHILE_02 COND = " + Chr(34) + "EWM->(EWM_FILIAL+EWM_ID+EWM_SEQRE) == xFilial('EWM')+EWK->(EWK_ID+EWK_SEQRE)" + Chr(34) + " REPL = " + Chr(34) + "'1'" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<drawback>"+CHR(13)+CHR(10)
   cXML += "<cnpj>AllTrim(EWM->EWM_CNPJ)</cnpj>"+CHR(13)+CHR(10)
   cXML += "<ncm>AllTrim(EWM->EWM_NCM)</ncm>"+CHR(13)+CHR(10)
   cXML += "<ato-concessorio>AllTrim(EWM->EWM_ATO)</ato-concessorio>"+CHR(13)+CHR(10)
   cXML += "<item-ato-concessorio>AllTrim(EWM->EWM_SEQSIS)</item-ato-concessorio>"+CHR(13)+CHR(10)
   cXML += "<vl-moeda-re-com-cobertura-cambial>AllTrim(Str(EWM->EWM_VLCCOB))</vl-moeda-re-com-cobertura-cambial>"+CHR(13)+CHR(10)
   cXML += "<vl-moeda-re-sem-cobertura-cambial>AllTrim(Str(EWM->EWM_VLSCOB))</vl-moeda-re-sem-cobertura-cambial>"+CHR(13)+CHR(10)
   cXML += "<quantidade>AllTrim(Str(EWM->EWM_QTDE))</quantidade>"+CHR(13)+CHR(10)
   cXML += "<ALIAS_01>" + Chr(34) + "EWN" + Chr(34) + "</ALIAS_01>"+CHR(13)+CHR(10)
   cXML += "<ORDER_01>1</ORDER_01>"+CHR(13)+CHR(10)
   cXML += "<SEEK_01>xFilial(" + Chr(34) + "EWN" + Chr(34) + ")+EWK->(EWK_ID+EWK_SEQRE)+EWM->EWM_SEQDB</SEEK_01>"+CHR(13)+CHR(10)
   cXML += "<WHILE_01 COND = " + Chr(34) + "EWN->(EWN_FILIAL+EWN_ID+EWN_SEQRE+EWN_SEQDB) == xFilial('EWM')+EWK->(EWK_ID+EWK_SEQRE)+EWM->EWM_SEQDB" + Chr(34) + " REPL = " + Chr(34) + "'1'" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<nota-fiscal>"+CHR(13)+CHR(10)
   cXML += "<numero>AllTrim(EWN->EWN_NF)</numero>"+CHR(13)+CHR(10)
   cXML += "<data>AllTrim(SI100DtSisco(EWN->EWN_DATA))</data>"+CHR(13)+CHR(10)
   cXML += "<quantidade-exportada>AllTrim(Str(EWN->EWN_QTD))</quantidade-exportada>"+CHR(13)+CHR(10)
   cXML += "<valor>AllTrim(Str(EWN->EWN_VALOR))</valor>"+CHR(13)+CHR(10)
   cXML += "</nota-fiscal>"+CHR(13)+CHR(10)
   cXML += "<SKIP>" + Chr(34) + "EWN" + Chr(34) + "</SKIP>"+CHR(13)+CHR(10)
   cXML += "</WHILE_01>"+CHR(13)+CHR(10)
   cXML += "</drawback>"+CHR(13)+CHR(10)
   cXML += "<SKIP>" + Chr(34) + "EWM" + Chr(34) + "</SKIP>"+CHR(13)+CHR(10)
   cXML += "</WHILE_02>"+CHR(13)+CHR(10)
   cXML += "<indicador-ccptc>" + Chr(34) + "N" + Chr(34) + "</indicador-ccptc>"+CHR(13)+CHR(10)
   cXML += "<indicador-insumo-ccptc>" + Chr(34) + "N" + Chr(34) + "</indicador-insumo-ccptc>"+CHR(13)+CHR(10)
   cXML += "<indicador-ccrom>" + Chr(34) + "N" + Chr(34) + "</indicador-ccrom>"+CHR(13)+CHR(10)
   cXML += "<ALIAS_03>" + Chr(34) + "EWO" + Chr(34) + "</ALIAS_03>"+CHR(13)+CHR(10)
   cXML += "<ORDER_03>1</ORDER_03>"+CHR(13)+CHR(10)
   cXML += "<SEEK_03>xFilial(" + Chr(34) + "EWO" + Chr(34) + ")+EWK->(EWK_ID+EWK_SEQRE)</SEEK_03>"+CHR(13)+CHR(10)
   cXML += "<WHILE_03 COND = " + Chr(34) + "EWO->(EWO_FILIAL+EWO_ID+EWO_SEQRE) == xFilial('EWO')+EWK->(EWK_ID+EWK_SEQRE)" + Chr(34) + " REPL = " + Chr(34) + "'1'" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<fabricante>"+CHR(13)+CHR(10)
   cXML += "<cpf-cnpj>AllTrim(EWO->EWO_CGC)</cpf-cnpj>"+CHR(13)+CHR(10)
   cXML += "<sigla-uf-fabric>AllTrim(EWO->EWO_UF)</sigla-uf-fabric>"+CHR(13)+CHR(10)
   cXML += "<qtd-estatistica-fabric>AllTrim(Str(EWO->EWO_QTD))</qtd-estatistica-fabric>"+CHR(13)+CHR(10)
   cXML += "<peso-liquido-fabric>AllTrim(Str(EWO->EWO_PESO))</peso-liquido-fabric>"+CHR(13)+CHR(10)
   cXML += "<valor-moeda-local-embarque>AllTrim(Str(EWO->EWO_VALOR))</valor-moeda-local-embarque>"+CHR(13)+CHR(10)
   cXML += "<obs-fabric>AllTrim(EWO->EWO_OBS)</obs-fabric>"+CHR(13)+CHR(10)
   cXML += "</fabricante>"+CHR(13)+CHR(10)
   cXML += "<SKIP>" + Chr(34) + "EWO" + Chr(34) + "</SKIP>"+CHR(13)+CHR(10)
   cXML += "</WHILE_03>"+CHR(13)+CHR(10)
   cXML += "</registro-exportacao>"+CHR(13)+CHR(10)
   cXML += "</IF_01>"+CHR(13)+CHR(10)
   cXML += "<IF_02 COND = " + Chr(34) + "lRelXML == .T." + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<registro-exportacao>"+CHR(13)+CHR(10)
   cXML += "<adicao-re-lote>if(EWK->(FieldPos('EWK_ANEXO')>0 .AND. Val(EWK_ANEXO)>1)," + Chr(34) + "S" + Chr(34) + "," + Chr(34) + "N" + Chr(34) + ")</adicao-re-lote>"+CHR(13)+CHR(10)
   cXML += "<nr-processo-exportador>AllTrim(EWK->EWK_PREEMB)</nr-processo-exportador>"+CHR(13)+CHR(10)
   cXML += "<numero-re>AllTrim(Left(EWK->EWK_NRORE,7))</numero-re>"+CHR(13)+CHR(10)
   cXML += "<anexo-re>AllTrim(EWK->EWK_ANEXO)</anexo-re>"+CHR(13)+CHR(10)
   cXML += "<status-re>AllTrim(EI300REStatus(EWK->EWK_STATUS))</status-re>"+CHR(13)+CHR(10)
   cXML += "<data-hora-re>AllTrim(SI100DtSisco(EWK->EWK_DTRE))</data-hora-re>"+CHR(13)+CHR(10)
   cXML += "<IF_01 COND = " + Chr(34) + "EWK->EWK_TIPEXP == 'F'" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<cpf-cnpj-exportador>AllTrim(Transform(EWK->EWK_CGCEXP," + Chr(34) + "@R 999.999.999-99" + Chr(34) + "))</cpf-cnpj-exportador>"+CHR(13)+CHR(10)
   cXML += "</IF_01>"+CHR(13)+CHR(10)
   cXML += "<IF_02 COND = " + Chr(34) + "EWK->EWK_TIPEXP == 'J'" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<cpf-cnpj-exportador>AllTrim(Transform(EWK->EWK_CGCEXP," + Chr(34) + "@R 99.999.999/9999-99" + Chr(34) + "))</cpf-cnpj-exportador>"+CHR(13)+CHR(10)
   cXML += "</IF_02>"+CHR(13)+CHR(10)
   cXML += "<nome-exportador>AllTrim(Posicione(" + Chr(34) + "SA2" + Chr(34) + ",3,xFilial(" + Chr(34) + "SA2" + Chr(34) + ")+AvKey(EWK->EWK_CGCEXP," + Chr(34) + "A2_COD" + Chr(34) + ")," + Chr(34) + "A2_NOME" + Chr(34) + "))</nome-exportador>"+CHR(13)+CHR(10)
   cXML += "<IF_03 COND = " + Chr(34) + "!Empty(EWK->EWK_CODEN1)" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<enquadramento>"+CHR(13)+CHR(10)
   cXML += "<codigo-enquadramento>AllTrim(EWK->EWK_CODEN1)</codigo-enquadramento>"+CHR(13)+CHR(10)
   cXML += "<descricao-enquadramento>AllTrim(Posicione(" + Chr(34) + "EED" + Chr(34) + ",1,xFilial(" + Chr(34) + "EED" + Chr(34) + ")+AvKey(EWK->EWK_CODEN1," + Chr(34) + "EED_ENQCOD" + Chr(34) + ")," + Chr(34) + "EED_DESC" + Chr(34) + "))</descricao-enquadramento>"+CHR(13)+CHR(10)
   cXML += "</enquadramento>"+CHR(13)+CHR(10)
   cXML += "</IF_03>"+CHR(13)+CHR(10)
   cXML += "<IF_04 COND = " + Chr(34) + "!Empty(EWK->EWK_CODEN2)" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<enquadramento>"+CHR(13)+CHR(10)
   cXML += "<codigo-enquadramento>AllTrim(EWK->EWK_CODEN2)</codigo-enquadramento>"+CHR(13)+CHR(10)
   cXML += "<descricao-enquadramento>AllTrim(Posicione(" + Chr(34) + "EED" + Chr(34) + ",1,xFilial(" + Chr(34) + "EED" + Chr(34) + ")+AvKey(EWK->EWK_CODEN2," + Chr(34) + "EED_ENQCOD" + Chr(34) + ")," + Chr(34) + "EED_DESC" + Chr(34) + "))</descricao-enquadramento>"+CHR(13)+CHR(10)
   cXML += "</enquadramento>"+CHR(13)+CHR(10)
   cXML += "</IF_04>"+CHR(13)+CHR(10)
   cXML += "<IF_05 COND = " + Chr(34) + "!Empty(EWK->EWK_CODEN3)" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<enquadramento>"+CHR(13)+CHR(10)
   cXML += "<codigo-enquadramento>AllTrim(EWK->EWK_CODEN3)</codigo-enquadramento>"+CHR(13)+CHR(10)
   cXML += "<descricao-enquadramento>AllTrim(Posicione(" + Chr(34) + "EED" + Chr(34) + ",1,xFilial(" + Chr(34) + "EED" + Chr(34) + ")+AvKey(EWK->EWK_CODEN3," + Chr(34) + "EED_ENQCOD" + Chr(34) + ")," + Chr(34) + "EED_DESC" + Chr(34) + "))</descricao-enquadramento>"+CHR(13)+CHR(10)
   cXML += "</enquadramento>"+CHR(13)+CHR(10)
   cXML += "</IF_05>"+CHR(13)+CHR(10)
   cXML += "<IF_06 COND = " + Chr(34) + "!Empty(EWK->EWK_CODEN4)" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<enquadramento>"+CHR(13)+CHR(10)
   cXML += "<codigo-enquadramento>AllTrim(EWK->EWK_CODEN4)</codigo-enquadramento>"+CHR(13)+CHR(10)
   cXML += "<descricao-enquadramento>AllTrim(Posicione(" + Chr(34) + "EED" + Chr(34) + ",1,xFilial(" + Chr(34) + "EED" + Chr(34) + ")+AvKey(EWK->EWK_CODEN4," + Chr(34) + "EED_ENQCOD" + Chr(34) + ")," + Chr(34) + "EED_DESC" + Chr(34) + "))</descricao-enquadramento>"+CHR(13)+CHR(10)
   cXML += "</enquadramento>"+CHR(13)+CHR(10)
   cXML += "</IF_06>"+CHR(13)+CHR(10)
   cXML += "<IF_07 COND = " + Chr(34) + "!Empty(EWK->EWK_DTLIM)" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<data-limite>AllTrim(SI100DtSisco(EWK->EWK_DTLIM))</data-limite>"+CHR(13)+CHR(10)
   cXML += "</IF_07>"+CHR(13)+CHR(10)
   cXML += "<IF_08 COND = " + Chr(34) + "!Empty(EWK->EWK_MARSAC)" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<percentual-margem-nao-sacada>AllTrim(TransForm(EWK->EWK_MARSAC," + Chr(34) + "@E 999.99" + Chr(34) + "))</percentual-margem-nao-sacada>"+CHR(13)+CHR(10)
   cXML += "</IF_08>"+CHR(13)+CHR(10)
   cXML += "<IF_09 COND = " + Chr(34) + "!Empty(EWK->EWK_GDRPRO)" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<numero-processo>AllTrim(Str(EWK->EWK_GDRPRO))</numero-processo>"+CHR(13)+CHR(10)
   cXML += "</IF_09>"+CHR(13)+CHR(10)
   cXML += "<IF_10 COND = " + Chr(34) + "!Empty(EWK->EWK_NUMRC)" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<rc-vinculado>AllTrim(TransForm(EWK->EWK_NUMRC," + Chr(34) + "@R 99/9999999" + Chr(34) + "))</rc-vinculado>"+CHR(13)+CHR(10)
   cXML += "</IF_10>"+CHR(13)+CHR(10)
   cXML += "<IF_11 COND = " + Chr(34) + "!Empty(EWK->EWK_NUMRV)" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<rv-vinculado>AllTrim(TransForm(EWK->EWK_NUMRV," + Chr(34) + "@R 99/9999999" + Chr(34) + "))</rv-vinculado>"+CHR(13)+CHR(10)
   cXML += "</IF_11>"+CHR(13)+CHR(10)
   cXML += "<IF_12 COND = " + Chr(34) + "!Empty(EWK->EWK_NUMREV)" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<re-vinculado>AllTrim(TransForm(EWK->EWK_NUMREV," + Chr(34) + "@R 99/9999999-999 " + Chr(34) + "))</re-vinculado>"+CHR(13)+CHR(10)
   cXML += "</IF_12>"+CHR(13)+CHR(10)
   cXML += "<IF_13 COND = " + Chr(34) + "!Empty(EWK->EWK_NUMDIV)" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<di-vinculado>AllTrim(EWK->EWK_NUMDIV)</di-vinculado>"+CHR(13)+CHR(10)
   cXML += "</IF_13>"+CHR(13)+CHR(10)
   cXML += "<nome-importador>AllTrim(EWK->EWK_NOMIMP)</nome-importador>"+CHR(13)+CHR(10)
   cXML += "<endereco-importador>AllTrim(EWK->EWK_ENDIMP)</endereco-importador>"+CHR(13)+CHR(10)
   cXML += "<pais-destino>AllTrim(EWK->EWK_PAISDE)</pais-destino>"+CHR(13)+CHR(10)
   cXML += "<pais-importador>AllTrim(EWK->EWK_PAISIM)</pais-importador>"+CHR(13)+CHR(10)
   cXML += "<descricao-pais-destino>AllTrim(Posicione(" + Chr(34) + "SYA" + Chr(34) + ",1,xFilial(" + Chr(34) + "SYA" + Chr(34) + ")+AvKey(EWK->EWK_PAISDE," + Chr(34) + "YA_CODGI" + Chr(34) + ")," + Chr(34) + "YA_DESCR" + Chr(34) + "))</descricao-pais-destino>"+CHR(13)+CHR(10)
   cXML += "<descricao-pais-importador>AllTrim(Posicione(" + Chr(34) + "SYA" + Chr(34) + ",1,xFilial(" + Chr(34) + "SYA" + Chr(34) + ")+AvKey(EWK->EWK_PAISIM," + Chr(34) + "YA_CODGI" + Chr(34) + ")," + Chr(34) + "YA_DESCR" + Chr(34) + "))</descricao-pais-importador>"+CHR(13)+CHR(10)
   cXML += "<IF_14 COND = " + Chr(34) + "!Empty(EWK->EWK_INSCOM)" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<instrumento-comercial>"+CHR(13)+CHR(10)
   cXML += "<tipo-instrumento>AllTrim(EWK->EWK_TPINST)</tipo-instrumento>"+CHR(13)+CHR(10)
   cXML += "<codigo-instrumento>AllTrim(EWK->EWK_INSCOM)</codigo-instrumento>"+CHR(13)+CHR(10)
   cXML += "<descricao-codigo-instrumento>AllTrim(Posicione(" + Chr(34) + "EEE" + Chr(34) + ",1,xFilial(" + Chr(34) + "EEE" + Chr(34) + ")+AvKey(EWK->EWK_INSCOM," + Chr(34) + "EEE_INSCOD" + Chr(34) + ")," + Chr(34) + "EEE_DESC" + Chr(34) + "))</descricao-codigo-instrumento>"+CHR(13)+CHR(10)
   cXML += "</instrumento-comercial>"+CHR(13)+CHR(10)
   cXML += "</IF_14>"+CHR(13)+CHR(10)
   cXML += "<orgao-rf-despacho>AllTrim(EWK->EWK_RFDESP)</orgao-rf-despacho>"+CHR(13)+CHR(10)
   cXML += "<descricao-orgao-rf-despacho>AllTrim(Posicione(" + Chr(34) + "SJ0" + Chr(34) + ",1,xFilial(" + Chr(34) + "SJ0" + Chr(34) + ")+AvKey(EWK->EWK_RFDESP," + Chr(34) + "J0_CODIGO" + Chr(34) + ")," + Chr(34) + "J0_DESC" + Chr(34) + "))</descricao-orgao-rf-despacho>"+CHR(13)+CHR(10)
   cXML += "<orgao-rf-embarque>AllTrim(EWK->EWK_RFEMB)</orgao-rf-embarque>"+CHR(13)+CHR(10)
   cXML += "<descricao-orgao-rf-embarque>AllTrim(Posicione(" + Chr(34) + "SJ0" + Chr(34) + ",1,xFilial(" + Chr(34) + "SJ0" + Chr(34) + ")+AvKey(EWK->EWK_RFEMB," + Chr(34) + "J0_CODIGO" + Chr(34) + ")," + Chr(34) + "J0_DESC" + Chr(34) + "))</descricao-orgao-rf-embarque>"+CHR(13)+CHR(10)
   cXML += "<condicao-venda>AllTrim(EWK->EWK_INCOTE)</condicao-venda>"+CHR(13)+CHR(10)
   cXML += "<descricao-condicao-venda>AllTrim(Posicione(" + Chr(34) + "SYJ" + Chr(34) + ",1,xFilial(" + Chr(34) + "SYJ" + Chr(34) + ")+AvKey(EWK->EWK_INCOTE," + Chr(34) + "YJ_COD" + Chr(34) + ")," + Chr(34) + "YJ_DESCR" + Chr(34) + "))</descricao-condicao-venda>"+CHR(13)+CHR(10)
   cXML += "<modalidade-pagamento>AllTrim(EWK->EWK_MODPAG)</modalidade-pagamento>"+CHR(13)+CHR(10)
   cXML += "<descricao-modalidade-pagamento>AllTrim(Posicione(" + Chr(34) + "EEF" + Chr(34) + ",1,xFilial(" + Chr(34) + "EEF" + Chr(34) + ")+AvKey(EWK->EWK_MODPAG," + Chr(34) + "EEF_COD" + Chr(34) + ")," + Chr(34) + "EEF_DESC" + Chr(34) + "))</descricao-modalidade-pagamento>"+CHR(13)+CHR(10)
   cXML += "<moeda>AllTrim(EWK->EWK_MOEDA)</moeda>"+CHR(13)+CHR(10)
   cXML += "<descricao-moeda>AllTrim(Posicione(" + Chr(34) + "SYF" + Chr(34) + ",3,xFilial(" + Chr(34) + "SYF" + Chr(34) + ")+AvKey(EWK->EWK_MOEDA," + Chr(34) + "EEF_COD" + Chr(34) + ")," + Chr(34) + "YF_DESC_SI" + Chr(34) + "))</descricao-moeda>"+CHR(13)+CHR(10)
   cXML += "<valor-financiamento>AllTrim(TransForm(EWK->EWK_VLFINA," + Chr(34) + "@E 999,999,999,999,999.99" + Chr(34) + "))</valor-financiamento>"+CHR(13)+CHR(10)
   cXML += "<re-base>"+CHR(13)+CHR(10)
   cXML += "<valor-margem-nao-sacada>AllTrim(TransForm(((EWK->EWK_MARSAC/100)/(1-(EWK->EWK_MARSAC/100)))*EWK->EWK_VLCCOB," + Chr(34) + "@E 999,999,999,999.99" + Chr(34) + "))</valor-margem-nao-sacada>"+CHR(13)+CHR(10)
   cXML += "<valor-sem-cobertura>AllTrim(TransForm(EWK->EWK_VLSCOB," + Chr(34) + "@E 999,999,999,999.99" + Chr(34) + "))</valor-sem-cobertura>"+CHR(13)+CHR(10)
   cXML += "<valor-com-cobertura>AllTrim(TransForm(EWK->EWK_VLCCOB," + Chr(34) + "@E 999,999,999,999.99" + Chr(34) + "))</valor-com-cobertura>"+CHR(13)+CHR(10)
   cXML += "<valor-consignacao>AllTrim(TransForm(EWK->EWK_VLCONS," + Chr(34) + "@E 999,999,999,999.99" + Chr(34) + "))</valor-consignacao>"+CHR(13)+CHR(10)
   cXML += "<valor-total-operacao>AllTrim(TransForm(EWK->EWK_VLSCOB+EWK->EWK_VLCCOB+EWK->EWK_VLCONS," + Chr(34) + "@E 999,999,999,999.99" + Chr(34) + "))</valor-total-operacao>"+CHR(13)+CHR(10)
   cXML += "</re-base>"+CHR(13)+CHR(10)
   cXML += "<condicao-fabricante>AllTrim(EWK->EWK_EXPFAB)</condicao-fabricante>"+CHR(13)+CHR(10)
   cXML += "<descricao-condicao-fabricante>AllTrim(BSCXBOX(" + Chr(34) + "EWK_EXPFAB" + Chr(34) + ",EWK->EWK_EXPFAB))</descricao-condicao-fabricante>"+CHR(13)+CHR(10)
   cXML += "<mercadoria-destaque>AllTrim(EWK->EWK_NCM)</mercadoria-destaque>"+CHR(13)+CHR(10)
   cXML += "<descricao-mercadoria-destaque>AllTrim(Posicione(" + Chr(34) + "SYD" + Chr(34) + ",1,xFilial(" + Chr(34) + "SYD" + Chr(34) + ")+Left(EWK->EWK_NCM,8)," + Chr(34) + "YD_DESC_P" + Chr(34) + "))</descricao-mercadoria-destaque>"+CHR(13)+CHR(10)
   cXML += "<descricao-unidade-medida-comercial>AllTrim(Posicione(" + Chr(34) + "SAH" + Chr(34) + ",1,xFilial(" + Chr(34) + "SAH" + Chr(34) + ")+Left(EWK->EWK_UMCOM,2)," + Chr(34) + "SAH->AH_DESCPO" + Chr(34) + "))</descricao-unidade-medida-comercial>"+CHR(13)+CHR(10)
   cXML += "<ALIAS_01>" + Chr(34) + "SYD" + Chr(34) + "</ALIAS_01>"+CHR(13)+CHR(10)
   cXML += "<ORDER_01>1</ORDER_01>"+CHR(13)+CHR(10)
   cXML += "<SEEK_01>xFilial(" + Chr(34) + "SYD" + Chr(34) + ")+Left(EWK->EWK_NCM,8)</SEEK_01>"+CHR(13)+CHR(10)
   cXML += "<descricao-unidade-medida-estatistica>AllTrim(Posicione(" + Chr(34) + "SAH" + Chr(34) + ",1,xFilial(" + Chr(34) + "SAH" + Chr(34) + ")+AvKey(SYD->YD_UNID," + Chr(34) + "AH_UNIMED" + Chr(34) + ")," + Chr(34) + "SAH->AH_DESCPO" + Chr(34) + "))</descricao-unidade-medida-estatistica>"+CHR(13)+CHR(10)
   cXML += "<IF_15 COND = " + Chr(34) + "!Empty(EWK->EWK_NALADI)" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<naladi-2002>AllTrim(EWK->EWK_NALADI)</naladi-2002>"+CHR(13)+CHR(10)
   cXML += "<descricao-naladi-2002>AllTrim(Posicione(" + Chr(34) + "SJ1" + Chr(34) + ",1,xFilial(" + Chr(34) + "SJ1" + Chr(34) + ")+AvKey(EWK->EWK_NALADI," + Chr(34) + "J1_CODIGO" + Chr(34) + ")," + Chr(34) + "J1_DESC" + Chr(34) + "))</descricao-naladi-2002>"+CHR(13)+CHR(10)
   cXML += "</IF_15>"+CHR(13)+CHR(10)
   cXML += "<prazo-pagamento>AllTrim(Str(EWK->EWK_PRAZO))</prazo-pagamento>"+CHR(13)+CHR(10)
   cXML += "<ALIAS_01>" + Chr(34) + "EWL" + Chr(34) + "</ALIAS_01>"+CHR(13)+CHR(10)
   cXML += "<ORDER_01>1</ORDER_01>"+CHR(13)+CHR(10)
   cXML += "<SEEK_01>xFilial(" + Chr(34) + "EWL" + Chr(34) + ")+EWK->(EWK_ID+EWK_SEQRE)</SEEK_01>"+CHR(13)+CHR(10)
   cXML += "<CMD_01>nVlrVenda := 0</CMD_01>"+CHR(13)+CHR(10)
   cXML += "<CMD_02>nLocEmbar := 0</CMD_02>"+CHR(13)+CHR(10)
   cXML += "<CMD_03>nQtdMedCom := 0</CMD_03>"+CHR(13)+CHR(10)
   cXML += "<CMD_04>nQtdMedEst := 0</CMD_04>"+CHR(13)+CHR(10)
   cXML += "<CMD_05>nQtdkgLiq := 0</CMD_05>"+CHR(13)+CHR(10)
   cXML += "<WHILE_01 COND = " + Chr(34) + "EWL->(EWL_FILIAL+EWL_ID+EWL_SEQRE) == xFilial('EWL')+EWK->(EWK_ID+EWK_SEQRE)" + Chr(34) + " REPL = " + Chr(34) + "'1'" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<item-mercadoria>"+CHR(13)+CHR(10)
   cXML += "<seq-item-re>AllTrim(EWL->EWL_SEQITE)</seq-item-re>"+CHR(13)+CHR(10)
   cXML += "<descricao>AllTrim(EWL->EWL_DESCR)</descricao>"+CHR(13)+CHR(10)
   cXML += "<valor-condicao-venda>AllTrim(TransForm(EWL->EWL_VLVEND," + Chr(34) + "@E 999,999,999,999,999.99" + Chr(34) + "))</valor-condicao-venda>"+CHR(13)+CHR(10)
   cXML += "<valor-local-embarque>AllTrim(TransForm(EWL->EWL_VLFOB," + Chr(34) + "@E 999,999,999,999,999.99" + Chr(34) + "))</valor-local-embarque>"+CHR(13)+CHR(10)
   cXML += "<quantidade-comercializada>AllTrim(TransForm(EWL->EWL_QTD," + Chr(34) + "@E 999,999,999.99999" + Chr(34) + "))</quantidade-comercializada>"+CHR(13)+CHR(10)
   cXML += "<quantidade-estatistica>AllTrim(TransForm(EWL->EWL_QTDNCM," + Chr(34) + "@E 999,999,999.99999" + Chr(34) + "))</quantidade-estatistica>"+CHR(13)+CHR(10)
   cXML += "<numero-peso-liquido>AllTrim(TransForm(EWL->EWL_PESO," + Chr(34) + "@E 999,999,999.99999" + Chr(34) + "))</numero-peso-liquido>"+CHR(13)+CHR(10)
   cXML += "<CMD_01>nVlrVenda += EWL->EWL_VLVEND</CMD_01>"+CHR(13)+CHR(10)
   cXML += "<CMD_02>nLocEmbar += EWL->EWL_VLFOB</CMD_02>"+CHR(13)+CHR(10)
   cXML += "<CMD_03>nQtdMedCom += EWL->EWL_QTD</CMD_03>"+CHR(13)+CHR(10)
   cXML += "<CMD_04>nQtdMedEst += EWL->EWL_QTDNCM</CMD_04>"+CHR(13)+CHR(10)
   cXML += "<CMD_05>nQtdkgLiq += EWL->EWL_PESO</CMD_05>"+CHR(13)+CHR(10)
   cXML += "</item-mercadoria>"+CHR(13)+CHR(10)
   cXML += "<SKIP>" + Chr(34) + "EWL" + Chr(34) + "</SKIP>"+CHR(13)+CHR(10)
   cXML += "</WHILE_01>"+CHR(13)+CHR(10)
   cXML += "<valor-consolidado-condicao-venda-rel>AllTrim(TransForm(nVlrVenda," + Chr(34) + "@E 999,999,999,999,999.99" + Chr(34) + "))</valor-consolidado-condicao-venda-rel>"+CHR(13)+CHR(10)
   cXML += "<valor-consolidado-local-embarque-rel>AllTrim(TransForm(nLocEmbar," + Chr(34) + "@E 999,999,999,999,999.99" + Chr(34) + "))</valor-consolidado-local-embarque-rel>"+CHR(13)+CHR(10)
   cXML += "<valor-consolidado-qtd-comercializada-rel>AllTrim(TransForm(nQtdMedCom," + Chr(34) + "@E 999,999,999,999,999.99" + Chr(34) + "))</valor-consolidado-qtd-comercializada-rel>"+CHR(13)+CHR(10)
   cXML += "<valor-consolidado-qtd-estatistica-rel>AllTrim(TransForm(nQtdMedEst ," + Chr(34) + "@E 999,999,999,999,999.99" + Chr(34) + "))</valor-consolidado-qtd-estatistica-rel>"+CHR(13)+CHR(10)
   cXML += "<valor-consolidado-peso-liquido-rel>AllTrim(TransForm(nQtdkgLiq ," + Chr(34) + "@E 999,999,999,999,999.99" + Chr(34) + "))</valor-consolidado-peso-liquido-rel>"+CHR(13)+CHR(10)
   cXML += "<IF_16 COND = " + Chr(34) + "!Empty(EWK->EWK_PERCOM)" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<percentual-comissao-agente>AllTrim(TransForm(EWK->EWK_PERCOM," + Chr(34) + "@E 999.99" + Chr(34) + "))</percentual-comissao-agente>"+CHR(13)+CHR(10)
   cXML += "<valor-comissao-agente>AllTrim(TransForm((EWK->EWK_PERCOM*nVlrVenda)," + Chr(34) + "@E 999,999,999,999,999.99" + Chr(34) + "))</valor-comissao-agente>"+CHR(13)+CHR(10)
   cXML += "</IF_16>"+CHR(13)+CHR(10)
   cXML += "<IF_17 COND = " + Chr(34) + "!Empty(EWK->EWK_TIPCOM)" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<tipo-comissao>AllTrim(EWK->EWK_TIPCOM)</tipo-comissao>"+CHR(13)+CHR(10)
   cXML += "<descricao-tipo-comissao>AllTrim(BSCXBOX(" + Chr(34) + "EEC_TIPCOM" + Chr(34) + ",EWK->EWK_TIPCOM))</descricao-tipo-comissao>"+CHR(13)+CHR(10)
   cXML += "</IF_17>"+CHR(13)+CHR(10)
   cXML += "<categoria-cota>AllTrim(EWK->EWK_CATCOT)</categoria-cota>"+CHR(13)+CHR(10)
   //cXML += "<categoria-cota/>"+CHR(13)+CHR(10)   //GFP - 17/08/2012
   cXML += "<IF_18 COND = " + Chr(34) + "!Empty(If(EWK->(FieldPos('EWK_OBS'))==0,Msmm(EWK->EWK_CODOBS),EWK->EWK_OBS))" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<observacao>AllTrim(If(EWK->(FieldPos('EWK_OBS'))==0,Msmm(EWK->EWK_CODOBS),EWK->EWK_OBS))</observacao>"+CHR(13)+CHR(10)
   cXML += "</IF_18>"+CHR(13)+CHR(10)
   cXML += "<ALIAS_02>" + Chr(34) + "EWM" + Chr(34) + "</ALIAS_02>"+CHR(13)+CHR(10)
   cXML += "<ORDER_02>1</ORDER_02>"+CHR(13)+CHR(10)
   cXML += "<SEEK_02>xFilial(" + Chr(34) + "EWM" + Chr(34) + ")+EWK->(EWK_ID+EWK_SEQRE)</SEEK_02>"+CHR(13)+CHR(10)
   cXML += "<WHILE_02 COND = " + Chr(34) + "EWM->(EWM_FILIAL+EWM_ID+EWM_SEQRE) == xFilial('EWM')+EWK->(EWK_ID+EWK_SEQRE)" + Chr(34) + " REPL = " + Chr(34) + "'1'" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<drawback>"+CHR(13)+CHR(10)
   cXML += "<IF_01 COND = " + Chr(34) + "Len(AllTrim(EWM->EWM_CNPJ))!=14" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<cnpj>AllTrim(TransForm(EWM->EWM_CNPJ," + Chr(34) + "@R 999.999.999-99" + Chr(34) + "))</cnpj>"+CHR(13)+CHR(10)
   cXML += "</IF_01>"+CHR(13)+CHR(10)
   cXML += "<IF_02 COND = " + Chr(34) + "Len(AllTrim(EWM->EWM_CNPJ))==14" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<cnpj>AllTrim(TransForm(EWM->EWM_CNPJ," + Chr(34) + "@R 99.999.999/9999-99" + Chr(34) + "))</cnpj>"+CHR(13)+CHR(10)
   cXML += "</IF_02>"+CHR(13)+CHR(10)
   cXML += "<ncm>AllTrim(EWM->EWM_NCM)</ncm>"+CHR(13)+CHR(10)
   cXML += "<ato-concessorio>AllTrim(EWM->EWM_ATO)</ato-concessorio>"+CHR(13)+CHR(10)
   cXML += "<item-ato-concessorio>AllTrim(EWM->EWM_SEQSIS)</item-ato-concessorio>"+CHR(13)+CHR(10)
   cXML += "<vl-moeda-re-com-cobertura-cambial>AllTrim(TransForm(EWM->EWM_VLCCOB," + Chr(34) + "@E 9,999,999,999,999.99" + Chr(34) + "))</vl-moeda-re-com-cobertura-cambial>"+CHR(13)+CHR(10)
   cXML += "<vl-moeda-re-sem-cobertura-cambial>AllTrim(TransForm(EWM->EWM_VLSCOB," + Chr(34) + "@E 9,999,999,999,999.99" + Chr(34) + "))</vl-moeda-re-sem-cobertura-cambial>"+CHR(13)+CHR(10)
   cXML += "<quantidade>AllTrim(TransForm(EWM->EWM_QTDE," + Chr(34) + "@E 999,999,999.99999" + Chr(34) + "))</quantidade>"+CHR(13)+CHR(10)
   cXML += "<ALIAS_01>" + Chr(34) + "EWN" + Chr(34) + "</ALIAS_01>"+CHR(13)+CHR(10)
   cXML += "<ORDER_01>1</ORDER_01>"+CHR(13)+CHR(10)
   cXML += "<SEEK_01>xFilial(" + Chr(34) + "EWN" + Chr(34) + ")+EWK->(EWK_ID+EWK_SEQRE)+EWM->EWM_SEQDB</SEEK_01>"+CHR(13)+CHR(10)
   cXML += "<WHILE_01 COND = " + Chr(34) + "EWN->(EWN_FILIAL+EWN_ID+EWN_SEQRE+EWN_SEQDB) == xFilial('EWM')+EWK->(EWK_ID+EWK_SEQRE)+EWM->EWM_SEQDB" + Chr(34) + " REPL = " + Chr(34) + "'1'" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<nota-fiscal>"+CHR(13)+CHR(10)
   cXML += "<numero>AllTrim(EWN->EWN_NF)</numero>"+CHR(13)+CHR(10)
   cXML += "<data>AllTrim(SI100DtSisco(EWN->EWN_DATA))</data>"+CHR(13)+CHR(10)
   cXML += "<quantidade-exportada>AllTrim(Str(EWN->EWN_QTD))</quantidade-exportada>"+CHR(13)+CHR(10)
   cXML += "<valor>AllTrim(Str(EWN->EWN_VALOR))</valor>"+CHR(13)+CHR(10)
   cXML += "</nota-fiscal>"+CHR(13)+CHR(10)
   cXML += "<SKIP>" + Chr(34) + "EWN" + Chr(34) + "</SKIP>"+CHR(13)+CHR(10)
   cXML += "</WHILE_01>"+CHR(13)+CHR(10)
   cXML += "</drawback>"+CHR(13)+CHR(10)
   cXML += "<SKIP>" + Chr(34) + "EWM" + Chr(34) + "</SKIP>"+CHR(13)+CHR(10)
   cXML += "</WHILE_02>"+CHR(13)+CHR(10)
   cXML += "<indicador-ccptc>" + Chr(34) + "N" + Chr(34) + "</indicador-ccptc>"+CHR(13)+CHR(10)
   cXML += "<indicador-insumo-ccptc>" + Chr(34) + "N" + Chr(34) + "</indicador-insumo-ccptc>"+CHR(13)+CHR(10)
   cXML += "<indicador-ccrom>" + Chr(34) + "N" + Chr(34) + "</indicador-ccrom>"+CHR(13)+CHR(10)
   cXML += "<ALIAS_03>" + Chr(34) + "EWO" + Chr(34) + "</ALIAS_03>"+CHR(13)+CHR(10)
   cXML += "<ORDER_03>1</ORDER_03>"+CHR(13)+CHR(10)
   cXML += "<SEEK_03>xFilial(" + Chr(34) + "EWO" + Chr(34) + ")+EWK->(EWK_ID+EWK_SEQRE)</SEEK_03>"+CHR(13)+CHR(10)
   cXML += "<WHILE_03 COND = " + Chr(34) + "EWO->(EWO_FILIAL+EWO_ID+EWO_SEQRE) == xFilial('EWO')+EWK->(EWK_ID+EWK_SEQRE)" + Chr(34) + " REPL = " + Chr(34) + "'1'" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<fabricante>"+CHR(13)+CHR(10)
   cXML += "<IF_01 COND = " + Chr(34) + "Len(AllTrim(EWO->EWO_CGC))!=14" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<cpf-cnpj>AllTrim(TransForm(EWO->EWO_CGC," + Chr(34) + "@R 999.999.999-99" + Chr(34) + "))</cpf-cnpj>"+CHR(13)+CHR(10)
   cXML += "</IF_01>"+CHR(13)+CHR(10)
   cXML += "<IF_02 COND = " + Chr(34) + "Len(AllTrim(EWO->EWO_CGC))==14" + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<cpf-cnpj>AllTrim(TransForm(EWO->EWO_CGC," + Chr(34) + "@R 99.999.999/9999-99" + Chr(34) + "))</cpf-cnpj>"+CHR(13)+CHR(10)
   cXML += "</IF_02>"+CHR(13)+CHR(10)
   cXML += "<sigla-uf-fabric>AllTrim(EWO->EWO_UF)</sigla-uf-fabric>"+CHR(13)+CHR(10)
   cXML += "<qtd-estatistica-fabric>AllTrim(TransForm(EWO->EWO_QTD," + Chr(34) + "@E 999,999,999.99999" + Chr(34) + "))</qtd-estatistica-fabric>"+CHR(13)+CHR(10)
   cXML += "<peso-liquido-fabric>AllTrim(TransForm(EWO->EWO_PESO," + Chr(34) + "@E 999,999,999.99999" + Chr(34) + "))</peso-liquido-fabric>"+CHR(13)+CHR(10)
   cXML += "<valor-moeda-local-embarque>AllTrim(TransForm(EWO->EWO_VALOR," + Chr(34) + "@E 9,999,999,999,999.99" + Chr(34) + "))</valor-moeda-local-embarque>"+CHR(13)+CHR(10)
   cXML += "<obs-fabric>AllTrim(EWO->EWO_OBS)</obs-fabric>"+CHR(13)+CHR(10)
   cXML += "</fabricante>"+CHR(13)+CHR(10)
   cXML += "<SKIP>" + Chr(34) + "EWO" + Chr(34) + "</SKIP>"+CHR(13)+CHR(10)
   cXML += "</WHILE_03>"+CHR(13)+CHR(10)
   cXML += "</registro-exportacao>"+CHR(13)+CHR(10)
   cXML += "</IF_02>"+CHR(13)+CHR(10)
   cXML += "<SKIP>" + Chr(34) + "EWK" + Chr(34) + "</SKIP>"+CHR(13)+CHR(10)
   cXML += "</WHILE>"+CHR(13)+CHR(10)
   cXML += "</lote>"+CHR(13)+CHR(10)
   cXML += "</XML>"+CHR(13)+CHR(10)
   cXML += "</DATA_SELECTION>"+CHR(13)+CHR(10)
   cXML += "<DATA_SEND>"+CHR(13)+CHR(10)
   cXML += "<IF_01 COND = " + Chr(34) + "lRelXML == .F." + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<CMD>EI300SaveXML(oINTSIS:cDirNotSent, cID, #TAG XML#,lRelXML)</CMD>"+CHR(13)+CHR(10)
   cXML += "</IF_01>"+CHR(13)+CHR(10)
   cXML += "<IF_02 COND = " + Chr(34) + "lRelXML == .T." + Chr(34) + ">"+CHR(13)+CHR(10)
   cXML += "<CMD>EI300SaveXML(oINTSIS:cDirRel, cID, #TAG XML#,lRelXML)</CMD>"+CHR(13)+CHR(10)
   cXML += "</IF_02>"+CHR(13)+CHR(10)
   cXML += "<SEND>" + Chr(34) + "" + Chr(34) + "</SEND>"+CHR(13)+CHR(10)
   cXML += "</DATA_SEND>"+CHR(13)+CHR(10)
   cXML += "<DATA_RECEIVE>"+CHR(13)+CHR(10)
   cXML += "<SRV_STATUS>.T.</SRV_STATUS>"+CHR(13)+CHR(10)
   cXML += "</DATA_RECEIVE>"+CHR(13)+CHR(10)
   cXML += "</SERVICE>"+CHR(13)+CHR(10)
   cXML += "</EASYLINK>"+CHR(13)+CHR(10)   
   
   FWrite(nHandler, cXML)
   FClose(nHandler)
   
   cLog += "Foi atualizado o arquivo do serviço 'novoex_novo_re.xml'." + ENTER   
   
Return cLog

Static Function CriaDirEasyLink()
   Local cDiretorio := ""
   Local cTexto     := ""
   Local cDir       := ""
   Local cDirAlt    := ""
   Local nFol, nDir
   Local aFolders   := { {"\comex","\easylink"},;
                         {"\comex","\easylink","\xml"},;
                         {"\comex","\easylink","\xml","\log"},;  
                         {"\comex","\easylink","\siscomex"},;
                         {"\comex","\easylink","\siscomex","\re"},;
                         {"\comex","\easylink","\siscomex","\re","\naoenviados"},;
                         {"\comex","\easylink","\siscomex","\re","\enviados"},;
                         {"\comex","\easylink","\siscomex","\re","\recebidos"},;
                         {"\comex","\easylink","\siscomex","\re","\processados"},;
                         {"\comex","\easylink","\siscomex","\re","\relatorio"},;
                         {"\comex","\easylink","\siscomex","\re","\recursos"}}

   cTexto :=  CHR(13) + CHR(10) + "Manutenção de diretórios" + ENTER
 
   For nFol := 1 to Len (aFolders) 
      cDiretorio := ""
      For nDir := 1 to Len(aFolders[nFol])
         If !lIsDir(cDiretorio + aFolders[nFol][nDir])
            If !(aFolders[nFol][nDir] $ cDir)
               cDir += '  ' +  cDiretorio + aFolders[nFol][nDir] + CHR(13) + CHR(10)
            endIf
            MakeDir(cDiretorio + aFolders[nFol][nDir])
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

Static Function CriaMenuEasyLink()
Local hFile, hFile2
Local cBuffer    := "", cBase := ""
Local nSize      := 0
Local cFuncao    := ""
Local cDesGrupo  := "" 
Local cDesItem1  := ""
Local cType      := ""
Local cNroModulo := "29"
Local aTabelas, nI 
Local xOpcoes:= {"Integracao", "Historico de docs.", "Atividades/Doctos."}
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
   cFuncao    := "AvLinkLog"
   cDesGrupo  := "Log Viewer" 
   cDesItem1  := "Log Viewer"
   cType      := "1"
   aTabelas   := {"EYD"}
   
   /*
      Seleciona a Função que será utilizada para pesquisa no Menu.
      A função que será inserida, ficará logo abaixo dessa função base.
   */
   If ValType(xOpcoes) == "A"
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
   nPos := At(AllTrim(Upper(cFuncao)),Upper(cBuffer))
   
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
   
      cRet := "O menu 'EasyLink' do módulo SigaEEC foi criado com sucesso." + ENTER
   
   Else
   
      cRet := "Não foi necessário atualizar o menu do módulo SigaEEC." + ENTER
   
   EndIf
   
   fClose(hFile2)      
   
End Sequence

Return cRet 
/*
Funcao      : AtuEED ()
Parametros  : o
Retorno     : lRet
Objetivos   : Inclusão de dados de relacionamento entre os enquadramentos.
Autor       : Olliver Adami Pedroso
Data/Hora   : 19/01/2011
Revisao     :
Obs.        :
*/
Static Function AtuEED(o)

Local lRet := .T.
Local nInc, lInclui, nCont, aEED:= {}

Begin Sequence

   If (Select("EED") == 0 .And. !ChkFile("EED"))
      Break
   EndIf
   //        EED_FILIAL    , EED_ENQCOD   , EED_DESC 
 //DFS - 09/10/12 - Inclusão de xFilial para que não dê error.log quando a tabela for exclusiva.                                                                                                                                                                                                                                                                 , EED_DESABI   , EED_CODVIN 
 AAdd(aEED, {xFilial("EED"), "80000"      , "EXPORTACAO NORMAL"                                                                                                                                                                                                                                                     , "1"          , "80000;80101;80102;80107;80111;80112;80140;80150;80160;80190;81101;81102;81103;81104;81600;81700;99121;"})
 AAdd(aEED, {xFilial("EED"), "80001"      , "REGISTRO SIMPLIFICADO"                                                                                                                                                                                                                                                 , "1"          , "80001;80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81101;81102;81103;81104;81600;81700;99121;"})
 AAdd(aEED, {xFilial("EED"), "80101"      , "CONSUMO E USO A BORDO EM MOEDA ESTRANGEIRA"                                                                                                                                                                                                                            , "2"          , "90013"})
 AAdd(aEED, {xFilial("EED"), "80102"      , "EXPORTACAO EM CONSIGNACAO, EXCETO CAP. 6 A 8"                                                                                                                                                                                                                          , "2"          , ""})
 AAdd(aEED, {xFilial("EED"), "80103"      , "EXP. SUJEITA A LAUDO DE ANALISE -SEM RETENCAO"                                                                                                                                                                                                                         , "1"          , "80101;80102;80103;80104;80107;80111;80112;80114;80115;80140;80150;80160;80190;81101;81102;81103;81104;81600;81700;99121;"})
 AAdd(aEED, {xFilial("EED"), "80104"      , "EXP. COM MARGEM NAO SACADA"                                                                                                                                                                                                                                            , "2"          , ""})
 AAdd(aEED, {xFilial("EED"), "80106"      , "EXPORTACAO DE MATERIAL USADO EXCETO AS OPERACOES ENQUADRADAS NO CODIGO 80120"                                                                                                                                                                                          , "1"          , "80101;80102;80104;80106;80107;80111;80112;80140;80150;80160;80190;81101;81102;81103;81104;81600;81700;99121;"})
 AAdd(aEED, {xFilial("EED"), "80107"      , "DEPOSITO ALFANDEGADO CERTIFICADO - DAC"                                                                                                                                                                                                                                , "2"          , "81301;81501;81502;81503;90001;99132;"})
 AAdd(aEED, {xFilial("EED"), "80111"      , "VENDA NO MERCADO INTERNO A NAO RESIDENTE NO PAIS - CAPITULO 71 DA NCM - SOMENTE OS PRODUTOS MENCIONADOS EM PORTARIA ESPECIFICA DA SECEX"                                                                                                                               , "2"          , ""})
 AAdd(aEED, {xFilial("EED"), "80112"      , "PRODUTOS DO CAPITULO 71 DA NCM - VENDAS EM LOJAS FRANCAS A PASSAGEIROS COM DESTINO AO EXTERIOR"                                                                                                                                                                        , "2"          , ""})
 AAdd(aEED, {xFilial("EED"), "80113"      , "COTA HILTON-CARNE BOVINA 'IN NATURA' PARA UNIAO EUROPEIA."                                                                                                                                                                                                             , "1"          , "80101;80102;80104;80107;80111;80112;80113;80115;80140;80150;80160;80190;81101;81102;81103;81104;81600;81700;"})
 AAdd(aEED, {xFilial("EED"), "80114"      , "EXPORTACAO EM CONSIGNACAO EXCLUSIVAMENTE PARA OS CAPITULOS 6 A 8"                                                                                                                                                                                                      , "1"          , "80101;80102;80103;80104;80107;80111;80112;80114;80115;80140;80150;80160;81101;81102;81103;81104;81600;81700;99121;"})
 AAdd(aEED, {xFilial("EED"), "80115"      , "VENDA A PRAZO NO MERCADO INTERNO DO CAPITULO 71 DA NCM"                                                                                                                                                                                                                , "2"          , ""})
 AAdd(aEED, {xFilial("EED"), "80116"      , "SGP - SISTEMA GERAL DE PREFERENCIA"                                                                                                                                                                                                                                    , "1"          , "80101;80102;80104;80107;80111;80112;80115;80116;80140;80150;80160;80190;81101;81102;81103;81104;81600;81700;99121;"})
 AAdd(aEED, {xFilial("EED"), "80117"      , "DEVOLUCAO ANTES DA DI -VEICULO(P.MF306/95)"                                                                                                                                                                                                                            , "1"          , "80101;80102;80104;80107;80111;80112;80115;80117;80140;80150;80160;80190;81101;81102;81103;81104;81600;81700;99121;"})
 AAdd(aEED, {xFilial("EED"), "80118"      , "DEVOLUCAO ANTES DA DI -OUTRAS(P.MF306/95)"                                                                                                                                                                                                                             , "1"          , "80101;80102;80104;80107;80111;80112;80115;80118;80140;80150;80160;80190;81101;81102;81103;81104;81600;81700;99121;"})
 AAdd(aEED, {xFilial("EED"), "80119"      , "REGIME AUTOMOTIVO - PORT. MICT/MF1(05.01.96) E DECRETO N. 1761, DE 26.12.95"                                                                                                                                                                                           , "1"          , "80101;80102;80104;80107;80111;80112;80115;80119;80140;80150;80160;80190;81101;81600;81700;99121;"})
 AAdd(aEED, {xFilial("EED"), "80120"      , "EXPORTACAO DE MATERIAL NACIONALIZADO (IDENTIFICAR SE NOVO OU USADO)"                                                                                                                                                                                                   , "1"          , "80101;80102;80104;80107;80111;80112;80115;80120;80140;80150;80160;80190;81101;81600;81700;99121;"})
 AAdd(aEED, {xFilial("EED"), "80130"      , "MEDIDA PROVISORIA N.1990-28(ART.17)E INSTRUCAO NORMATIVA N.017, DE 16.02.2000, DA SRF"                                                                                                                                                                                 , "1"          , "80101;80102;80104;80107;80111;80112;80115;80130;80140;80150;80160;80190;81101;81102;81103;81104;81600;81700;"})
 AAdd(aEED, {xFilial("EED"), "80140"      , "REPETRO-EXPORTACAO COM COBERTURA CAMBIAL"                                                                                                                                                                                                                              , "2"          , ""})
 AAdd(aEED, {xFilial("EED"), "80150"      , "VENDA COM PAGAMENTO EM MOEDA ESTRANGEIRA DE LIVRE CONVERSIBILIDADE REALIZADA A EMPRESA SEDIADA NO EXTERIOR, PARA SER TOTALMENTE INCORPORADO, NO TERRITORIO NACIONAL, A PRODUTO FINAL EXPORTADO PARA O BRASIL - LEI 9826, ARTIGO 6,  INCISO 'II'"                       , "2"          , ""})
 AAdd(aEED, {xFilial("EED"), "80160"      , "VENDA COM PAGAMENTO EM MOEDA ESTRANGEIRA DE LIVRE CONVERSIBILIDADE REALIZADA A ORGAO OU ENTIDADE DE GOVERNO ESTRANGEIRO OU ORGANISMO INTERNACIONAL DE QUE O BRASIL SEJA MEMBRO, PARA SER ENTREGUE, NO PAIS, A ORDEM DO COMPRADOR - LEI 9826, ARTIGO 6, INCISO 'III'"   , "2"          , ""})
 AAdd(aEED, {xFilial("EED"), "80170"      , "EXPORTAÇÃO DEFINITIVA DE BENS (NOVOS OU USADOS)QUE SAIRAM DO PAIS AO AMPARO DE REGISTRO DE EXPORTAÇÃO TEMPORÁRIA"                                                                                                                                                      , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80170;80190;81101;81102;81103;81104;81600;81700;99121;"})
 AAdd(aEED, {xFilial("EED"), "80180"      , "EXPORTACAO DE PRODUTOS ORGANICOS"                                                                                                                                                                                                                                      , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80180;80190;81101;81102;81103;81104;99121;"})
 AAdd(aEED, {xFilial("EED"), "80190"      , "ENERGIA ELETRICA"                                                                                                                                                                                                                                                      , "2"          , ""})
 AAdd(aEED, {xFilial("EED"), "80200"      , "COTA FRANGO - UNIAO EUROPEIA"                                                                                                                                                                                                                                          , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81101;81102;81103;81104;81600;81700;90003;99121;"})
 AAdd(aEED, {xFilial("EED"), "80280"      , "PRODUTO NAO GENETICAMENTE MODIFICADO, EXCLUSIVAMENTE PARA SOJA, MILHO E SEUS DERIVADOS"                                                                                                                                                                                , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;80280;81101;81102;81103;81104;81600;81700;99121;"})
 AAdd(aEED, {xFilial("EED"), "80300"      , "COTA 30 - FRANGO UNIAO EUROPEIA"                                                                                                                                                                                                                                       , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;80300;81101;81102;81103;81104;81600;81700;99121;"})
 AAdd(aEED, {xFilial("EED"), "81101"      , "DRAWBACK SUSPENSAO COMUM"                                                                                                                                                                                                                                              , "2"          , ""})
 AAdd(aEED, {xFilial("EED"), "81102"      , "DRAWBACK SUSPENSAO GENERICO"                                                                                                                                                                                                                                           , "2"          , ""})
 AAdd(aEED, {xFilial("EED"), "81103"      , "DRAWBACK SUSPENSAO INTERMEDIARIO"                                                                                                                                                                                                                                      , "2"          , ""})
 AAdd(aEED, {xFilial("EED"), "81104"      , "DRAWBACK SUSPENSAO SOLIDARIO"                                                                                                                                                                                                                                          , "2"          , ""})
 AAdd(aEED, {xFilial("EED"), "81301"      , "EXPORTACAO SUJEITA A REGISTRO DE VENDA"                                                                                                                                                                                                                                , "1"          , "80101;80102;80104;80111;80112;80115;80140;80150;80160;80190;81301;81600;81700;99121;"})
 AAdd(aEED, {xFilial("EED"), "81501"      , "PROEX/EQUALIZACAO (BANCO DO BRASIL)"                                                                                                                                                                                                                                   , "1"          , "80101;80102;80104;80111;80112;80115;80140;80150;80160;80190;81501;81502;81503;81600;81700;99121;"})
 AAdd(aEED, {xFilial("EED"), "81502"      , "PROEX/FINANCIAMENTO (BANCO DO BRASIL)"                                                                                                                                                                                                                                 , "1"          , "80101;80102;80104;80111;80112;80115;80140;80150;80160;80190;81501;81502;81503;81600;81700;99121;"})
 AAdd(aEED, {xFilial("EED"), "81503"      , "FINANCIAMENTO COM RECURSOS PROPRIOS(DECEX)"                                                                                                                                                                                                                            , "1"          , "80101;80102;80104;80111;80112;80115;80140;80150;80160;80190;81501;81502;81503;81600;81700;99121;"})
 AAdd(aEED, {xFilial("EED"), "81600"      , "ENERGIA ELETRICA/POTENCIA"                                                                                                                                                                                                                                             , "2"          , ""})
 AAdd(aEED, {xFilial("EED"), "81700"      , "MERCADORIA OBJETO DE AUTORIZAÇÃO DE MOVIMENTAÇÃO DE BENS SUBMETIDOS AO RECOF(AMBRA), NA FORMA DA IN SRF 417 DE 20/04/2004"                                                                                                                                             , "2"          , ""})
 AAdd(aEED, {xFilial("EED"), "90001"      , "S/COBERTURA - EXPORTAÇÃO TEMPORÁRIA DE RECIPIENTE/EMBALAGEM REUTILIZÁVEIS"                                                                                                                                                                                             , "1"          , "80101;80102;80104;80111;80112;80115;80140;80150;80160;80190;81600;81700;90001;99121;"})
 AAdd(aEED, {xFilial("EED"), "90002"      , "S/COBERTURA-EMPRESTIMO OU ALUGUEL"                                                                                                                                                                                                                                     , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;90002;99121;"})
 AAdd(aEED, {xFilial("EED"), "90003"      , "S/COBERTURA-FEIRAS E EXPOSICOES"                                                                                                                                                                                                                                       , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;80200;81600;81700;90003;90009;99121;"})
 AAdd(aEED, {xFilial("EED"), "90005"      , "S/COB.MATERIAL A SER SUBMETIDO A CONSERTO, MANUTENCAO, REPARO,REVISAO OU INSPECAO(EXCETO AS OPERACOES ENQUADRADAS NO COD. 90115)"                                                                                                                                      , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;90005;99121;"})
 AAdd(aEED, {xFilial("EED"), "90006"      , "S/COBERTURA-EXPORTACAO DE MATERIAS PRIMAS OU INSUMOS PARA FINS DE BENEFICIAMENTO OU TRANSFORMACAO -EXCETO O CODIGO 90014"                                                                                                                                              , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80180;80190;81600;81700;90006;99121;"})
 AAdd(aEED, {xFilial("EED"), "90007"      , "S/COBERTURA-MINERIOS E METAIS ENVIADOS PARA O EXTERIOR PARA FINS DE RECUPERACAO OU BENEFICIAMENTO"                                                                                                                                                                     , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;90007;99121;"})
 AAdd(aEED, {xFilial("EED"), "90008"      , "90008 S/COBERTURA-ANIMAIS REPRODUTORES P/COBRICAO"                                                                                                                                                                                                                     , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81502;81600;81700;90008;99121;"})
 AAdd(aEED, {xFilial("EED"), "90009"      , "S/COBERTURA-EXPORTACAO DE OBRAS DE ARTE"                                                                                                                                                                                                                               , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;90003;90009;99121;"})
 AAdd(aEED, {xFilial("EED"), "90010"      , "S/COBERTURA-EXPORTACAO DE MATERIAL DESTINADO A TESTES,EXAMES OU PESQUISAS COM FINALIDADE INDUSTRIAL OU CIENTIFICA"                                                                                                                                                     , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;90010;99121;"})
 AAdd(aEED, {xFilial("EED"), "90011"      , "S/COBERTURA-ARRENDAMENTO OPERACIONAL - PRAZO > 360 DIAS - AMORTIZACAO < 75% - COM RETORNO"                                                                                                                                                                             , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;90011;99121;"})
 AAdd(aEED, {xFilial("EED"), "90012"      , "S/COBERTURA-ARRENDAMENTO OPERACIOMAL - PRAZO ATE 360 DIAS - AMORTIZACAO <75% - COM RETORNO"                                                                                                                                                                            , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;90012;99121;"})
 AAdd(aEED, {xFilial("EED"), "90013"      , "EXPORTACAO DE FERRAMENTAS DESTINADAS AS ATIVIDADES DE MANUTENCAO E ASSISTENCIA TECNICA DE AERONAVES EXPORTADAS DE FABRICACAO NACIONAL ESTACIONADAS NO EXTERIOR"                                                                                                        , "1"          , "80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;90013;99121;"})
 AAdd(aEED, {xFilial("EED"), "90014"      , "S/COBERTURA-EXPORTACAO DE MATERIAS-PRIMAS OU INSUMOS PARA FINS DE BENEFICIAMENTO OU TRANSFORMACAO -COMMODITIES AGRICOLAS"                                                                                                                                              , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;90014;99121;"})
 AAdd(aEED, {xFilial("EED"), "90099"      , "OUTRAS EXPORTACOES S/COBERTURA COM RETORNO, NÃO ENQUADRADAS EM OUTROS COGIGOS(CITAR AMPARO LEGAL, SE HOUVER, OU JUSTIFICATIVA)"                                                                                                                                        , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;90099;"})
 AAdd(aEED, {xFilial("EED"), "90115"      , "AERONAVE OU MATERIAL AERONAUTICO A SER SUBMETIDO A CONSERTO, MANUTENCAO, REPARO, REVISAO OU INSPECAO NO EXTERIOR"                                                                                                                                                      , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;90115;99121;"})
 AAdd(aEED, {xFilial("EED"), "99101"      , "S/COBERTURA-MERCADORIA PARA FINS DE DIVULGACAO COMERCIAL E TESTES NO EXTERIOR"                                                                                                                                                                                         , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;99101;99121;"})
 AAdd(aEED, {xFilial("EED"), "99103"      , "S/COBERTURA-COMPLEMENTACAO(PESO/QUANTIDADE)"                                                                                                                                                                                                                           , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;99103;99121;"})
 AAdd(aEED, {xFilial("EED"), "99104"      , "S/COBERTURA-DOACOES"                                                                                                                                                                                                                                                   , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;99104;99121;"})
 AAdd(aEED, {xFilial("EED"), "99106"      , "S/COBERTURA-INDENIZACAO DE MERCADORIA SEM DEVOLUCAO DA EXPORTADA ORIGINALMENTE"                                                                                                                                                                                        , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;99106;99121;"})
 AAdd(aEED, {xFilial("EED"), "99107"      , "S/COBERTURA-BENS DE HERANCA"                                                                                                                                                                                                                                           , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;99107;99121;"})
 AAdd(aEED, {xFilial("EED"), "99108"      , "REEXPORTACAO DE MERCADORIA ADMITIDA TEMPORARIAMENTE - EXCETO AS OPERACOES ENQUADRADAS NO CODIGO 99123 E 99132"                                                                                                                                                         , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;99108;99121;"})
 AAdd(aEED, {xFilial("EED"), "99109"      , "PARTES/PECAS DEST.REP.NAVIOS BAND.BRAS.EXT."                                                                                                                                                                                                                           , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;99109;99121;"})
 AAdd(aEED, {xFilial("EED"), "99110"      , "S/COBERTURA-MATERIAL PARA MANUTENCAO DE ROTA DE VOO DE EMPRESA AEREA BRASILEIRA NO EXTERIOR"                                                                                                                                                                           , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;99110;99121;"})
 AAdd(aEED, {xFilial("EED"), "99111"      , "S/COBERTURA-SOBRESSALENTE (CONTRATO DE GARANTIA)"                                                                                                                                                                                                                      , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;99111;99121;"})
 AAdd(aEED, {xFilial("EED"), "99112"      , "S/COBERTURA-INVESTIMENTO DE CAPITAL BRASILEIRO NO EXTERIOR"                                                                                                                                                                                                            , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;99103;99112;99121;"})
 AAdd(aEED, {xFilial("EED"), "99114"      , "INDENIZACAO EM MERCAD., COM DEV. DA EXPORTADA ORIGINALMENTE"                                                                                                                                                                                                           , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;99114;99121;"})
 AAdd(aEED, {xFilial("EED"), "99115"      , "S/COBERTURA-COMBUSTIVEIS E OLEOS LUBRIFICANTES DESTINADOS A SUPRIR EVENTUAIS NECESSIDADES DE EMBARCACOES E AERONAVES DE EMPRESAS BRASILEIRAS QUE MANTENHAM LINHAS INTERNACIONAIS REGULARES"                                                                            , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;99115;99121;"})
 AAdd(aEED, {xFilial("EED"), "99116"      , "S/COBERTURA-FILMES CINEMATOGRAFICOS E VIDEO TEIPES NACIONAIS PARA EXIBICAO NO EXTERIOR A BASE DE 'ROYALTY'"                                                                                                                                                            , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;99116;99121;"})
 AAdd(aEED, {xFilial("EED"), "99121"      , "S/COB-CONSUMO E USO A BORDO-MOEDA NACIONAL, EXCLUSIVAMENTE EMBARCAçõES E AERONAVES DE BANDEIRA BRASILEIRA, DE TRáFEGO INTERNACIONAL"                                                                                                                                   , "2"          , ""})
 AAdd(aEED, {xFilial("EED"), "99122"      , "BRASILEIRA, DE TRáFEGO INTERNACIONAL"                                                                                                                                                                                                                                  , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;99121;99122;"})
 AAdd(aEED, {xFilial("EED"), "99123"      , "S/COB.REEXPORTACAO DE AERONAVES E/OU MATERIAL AERONAUTICO ADMITIDOS TEMPORARIAMENTE,INCLUSIVE P/ CONSERTO E REVISAO"                                                                                                                                                   , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;99121;99123;"})
 AAdd(aEED, {xFilial("EED"), "99124"      , "REEXP.DE MERCAD.ADM.ENTREP.ADUAN.,ENTREP.IND, DEA, DEP.AFIANCADO E DEP.ADUAN.DISTRIB"                                                                                                                                                                                  , "1"          , "80101;80102;80104;80107;80111;80112;80115;80118;80140;80150;80160;80190;81600;81700;99121;99124;"})
 AAdd(aEED, {xFilial("EED"), "99125"      , "S/COB.-DEV. ANTES DA DI-VEICULO(P.MF306/95)"                                                                                                                                                                                                                           , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;99121;99125;"})
 AAdd(aEED, {xFilial("EED"), "99127"      , "S/COB.-DEV.ANTES DA DI - OUTRAS (P.MF306/95)"                                                                                                                                                                                                                          , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;99121;99127;"})
 AAdd(aEED, {xFilial("EED"), "99128"      , "S/COB - ARREND.FINANC.PZ>360D-AMORTIZ.>=75% S/RETORNO"                                                                                                                                                                                                                 , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;99121;99128;"})
 AAdd(aEED, {xFilial("EED"), "99129"      , "S/COB - ARREND.FINANC.PZ ATE 360D -AMORTIZ >= 75% - S/RETORNO"                                                                                                                                                                                                         , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;99121;99129;"})
 AAdd(aEED, {xFilial("EED"), "99130"      , "S/COBERTURA - MEDIDA PROVISORIA N.1990 -28(ART.17)E INSTRUCAO NORMATIVA N.017, DE 16.02.2000, DA SRF"                                                                                                                                                                  , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;99121;99130;"})
 AAdd(aEED, {xFilial("EED"), "99131"      , "EXPORTACAO DE PARTES, PECAS, COMPONENTES E ACESSORIOS, OBJETOS DE GARANTIA CONTRATUAL, DESTINADAS AS ATIVIDADES DE MANUTENCAO E ASSISTENCIA TECNICA DE AERONAVES EXPORTADAS DE FABRICACAO NACIONAL,ESTACIONADAS NO EXTERIOR"                                           , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;99121;99131;"})
 AAdd(aEED, {xFilial("EED"), "99132"      , "S/COBERTURA - REEXPORTAÇÃO DE RECIPIENTE/EMBALAGEM REUTILIZÁVEIS ADMITIDOS TEMPORARIAMENTE"                                                                                                                                                                            , "1"          , "80101;80102;80104;80111;80112;80115;80140;80150;80160;80190;81600;81700;90001;99121;99132;"})
 AAdd(aEED, {xFilial("EED"), "99199"      , "OUTRAS EXPORTACOES S/COBERTURA SEM RETORNO NÃO ENQUADRADAS EM OUTROS CODIGOS(CITAR AMPARO LEGAL,SE HOUVER)"                                                                                                                                                            , "1"          , "80101;80102;80104;80107;80111;80112;80115;80140;80150;80160;80190;81600;81700;99121;99199;"})


   EED->(DBSetOrder(1))
   For nInc:= 1 To Len(aEED)
      lInclui:= !EED->(DBSeek(xFilial("EED") + AvKey(aEED[nInc][2], "EED_ENQCOD")))
      EED->(RecLock("EED", lInclui))
      For nCont:= 1 To EED->(FCount())
         If nCont > Len(aEED[nInc])
            Exit
         EndIf
         If aEED[nInc][nCont] <> Nil
            EED->(FieldPut(nCont, aEED[nInc][nCont]))
         EndIf
      Next
      EED->(MsUnlock())

   Next

End Sequence

Return lRet

/*
Funcao      : AtuSX5 ()
Parametros  : o
Retorno     : lRet
Objetivos   : Inclusão do registro 'YY' na tabela SX5 para controle de Cota Frango.
Autor       : Guilherme Fernandes Pilan
Data/Hora   : 25/09/2012
Revisao     :
Obs.        :
*/
*-------------------------*
Static Function AtuSX5(o)
*-------------------------*
Local lRet := .T.

   o:TableStruct("SX5",{"X5_FILIAL"   ,"X5_TABELA","X5_CHAVE","X5_DESCRI"                  ,"X5_DESCSPA"                 ,"X5_DESCENG"                 })
   o:TableData("SX5"  ,{xFilial("SX5"),"YY"       ,"00001"   ,"COTA FRANGO"                ,"COTA FRANGO"                ,"COTA FRANGO"                })
   o:TableData("SX5"  ,{xFilial("SX5"),"YY"       ,"00021"   ,"COTA FRANGO - FIFO (80300)" ,"COTA FRANGO - FIFO (80300)" ,"COTA FRANGO - FIFO (80300)" })
   
Return lRet
