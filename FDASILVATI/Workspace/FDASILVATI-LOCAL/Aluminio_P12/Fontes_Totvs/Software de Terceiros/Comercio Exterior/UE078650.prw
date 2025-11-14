/*
Funcao      : UE078650
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 24/08/2012 - 17:55
Obs.        : Replicação da versão P10
*/
*----------------------*
User Function UE078650(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UE078650(o)}} }
   oUpd:cTitulo     := "Criação do campo EE9_DTQNCM"
   oUpd:cDescricao  := "Alteração do tamanho do campo 'No. Destaque' (EE8_DTQNCM) no Pedido de Exportação (EECAP100.PRW). Inclusão do campo 'No. Destaque' na rotina de Embarque (EECAE100) onde é possível controlar o complemento da NCM. Inclusão de Consulta Padrão no Cadastro de NCM (SYD) e alteração do tamanho do campo 'Destaque' (YD_DESTAQU) no cadastro de NCM."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UE078650(o)
*-------------------------*
 
   //DFS - 06/12/12 - Inclusão de gatilho e consulta padrão nos campos referente a destaque da NCM, visto que, este campo deve ser carregado automaticamente quando preencher a NCM                                                                    
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"  ,"X3_TITSPA"  ,"X3_TITENG"  ,"X3_DESCRIC"  ,"X3_DESCSPA" ,"X3_DESCENG" ,"X3_PICTURE","X3_VALID"              ,"X3_USADO"   ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EE8"       ,"50 "     ,"EE8_DTQNCM",         ,02          ,            ,             ,             ,             ,              ,             ,             , "@R 99"    ,                        ,             ,            ,       ,          ,           ,          ,            ,           ,           ,           ,            ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EE9"       ,"46"      ,"EE9_DTQNCM","C"      ,02          ,            ,"No.Destaque","No.Destaque","No.Destaque", "No.Destaque","No.Destaque","No.Destaque", "@R 99"    ,"EECVLEE9('EE9_DTQNCM')",TODOS_MODULOS,""          ,""     ,0         ,TAM+DEC    ,""        ,""          ,""         ,"S"        ,"A"        ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EE9"       ,"47"      ,"EE9_NALSH" ,         ,            ,            ,             ,             ,             ,              ,             ,             ,            ,                        ,             ,            ,       ,          ,           ,          ,            ,           ,           ,           ,            ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EE9"       ,"48"      ,"EE9_NLNCCA",         ,            ,            ,             ,             ,             ,              ,             ,             ,            ,                        ,             ,            ,       ,          ,           ,          ,            ,           ,           ,           ,            ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EE8"       ,          ,"EE8_POSIPI",         ,            ,            ,             ,             ,             ,              ,             ,             ,            ,                        ,             ,            ,"SYD2" ,          ,           ,          ,            ,           ,           ,           ,            ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EE9"       ,          ,"EE9_POSIPI",         ,            ,            ,             ,             ,             ,              ,             ,             ,            ,                        ,             ,            ,"SYD2" ,          ,           ,          ,            ,           ,           ,           ,            ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SYD"       ,          ,"YD_DESTAQU",         ,02          ,            ,             ,             ,             ,              ,             ,             , "@R 99"    ,                        ,             ,            ,       ,          ,           ,          ,            ,           ,           ,           ,            ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })

   o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"           ,"XB_DESCSPA"          ,"XB_DESCENG"          ,"XB_CONTEM"      ,"XB_WCONTEM"})
   o:TableData("SXB"  ,{"SYD2"    , "1"     ,"01"    ,"DB"       ,"TEC"                 ,"TEC"                 ,"TEC"                 ,"SYD"            ,            })
   o:TableData("SXB"  ,{"SYD2"    , "2"     ,"01"    ,"01"       ,"Tec + Ex-ncm + Ex-nb","Tec + Ex-ncm + Ex-nb","Tec + Ex-ncm + Ex-nb",""               ,            })
   o:TableData("SXB"  ,{"SYD2"    , "2"     ,"02"    ,"02"       ,"Descricao"           ,"Descripcion"         ,"Description"         ,""               ,            })
   
   o:TableData("SXB"  ,{"SYD2"    , "4"     ,"01"    ,"01"       ,"TEC"                 ,"TEC"                 ,"TEC"                 ,"YD_TEC"         ,            })
   o:TableData("SXB"  ,{"SYD2"    , "4"     ,"01"    ,"02"       ,"No. Destaque"        ,"No. Destaque"        ,"Highlight No"        ,"YD_DESTAQU"     ,            })
   o:TableData("SXB"  ,{"SYD2"    , "4"     ,"01"    ,"03"       ,"Ex-NCM"              ,"Ex-NCM"              ,"Ex-NCM"              ,"YD_EX_NCM"      ,            })
   o:TableData("SXB"  ,{"SYD2"    , "4"     ,"01"    ,"04"       ,"Ex-NBM"              ,"Ex-NBM"              ,"Ex-NBM"              ,"YD_EX_NBM"      ,            })
  
   o:TableData("SXB"  ,{"SYD2"    , "4"     ,"02"    ,"01"       ,"TEC"                 ,"TEC"                 ,"TEC"                 ,"YD_TEC"         ,            })
   o:TableData("SXB"  ,{"SYD2"    , "4"     ,"02"    ,"02"       ,"No. Destaque"        ,"No. Destaque"        ,"Highlight No"        ,"YD_DESTAQU"     ,            })
   o:TableData("SXB"  ,{"SYD2"    , "4"     ,"02"    ,"03"       ,"Ex-NCM"              ,"Ex-NCM"              ,"Ex-NCM"              ,"YD_EX_NCM"      ,            })
   o:TableData("SXB"  ,{"SYD2"    , "4"     ,"02"    ,"04"       ,"Ex-NBM"              ,"Ex-NBM"              ,"Ex-NBM"              ,"YD_EX_NBM"      ,            })
   
   o:TableData("SXB"  ,{"SYD2"    , "5"     ,"01"    ,""         ,""                    ,""                    ,""                    ,"SYD->YD_TEC"    ,            })
   o:TableData("SXB"  ,{"SYD2"    , "5"     ,"02"    ,""         ,""                    ,""                    ,""                    ,"SYD->YD_DESTAQU",            })
   
   o:TableStruct("SIX",{"INDICE","ORDEM","CHAVE"                      ,"DESCRICAO"   ,"DESCSPA"       ,"DESCENG"     ,"PROPRI"})
   o:TableData("SIX"  ,{"SYD"   ,"3"    ,"YD_FILIAL+YD_TEC+YD_DESTAQU","Ncm+Destaque","Ncm+Destacados","Ncm+Featured","U"     }) 

   o:TableStruct("HELP" ,{"NOME"  ,"PROBLEMA"               ,"SOLUCAO"})
   o:TableData("HELP"   ,{"EE9_DTQNCM","Complemento da Ncm" ,""       })
                     
Return Nil