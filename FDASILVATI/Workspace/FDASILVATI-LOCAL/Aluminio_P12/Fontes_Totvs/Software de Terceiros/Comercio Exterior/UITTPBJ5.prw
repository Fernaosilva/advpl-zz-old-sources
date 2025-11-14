/*
Funcao      : UITTPBJ5
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação do campo Versão (W6_VERSAO)
Autor       : Marcos Roberto Ramos Cavini Filho - MCF
Data/Hora   : 11/04/2016 :: 08:43
*/
*--------------------------*
User Function UITTPBJ5(o)
*--------------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITTPBJ5(o)}} }
   oUpd:cTitulo     := "Retificação da DI"
   oUpd:cDescricao  := "Implementada nova funcionalidade para permitir a retificação da DI. Ao preencher o campo de DI com o número de registro da DI, "+;
                       "a sua versão inicial será 00. Ao incluir um novo processo utilizando o mesmo numero de DI o sistema irá criar versões para ela "+;
                       "incrementando em uma unidade a versão da DI, ou seja, versão 01, 02, 03 e assim por diante. A versão 00 será sempre a original da DI, "+;
                       "e as outras, versões de retificação."
                  
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-----------------------------*
Static Function UITTPBJ5(o)
*-----------------------------*
  
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"      ,"X3_DESCRIC"   ,"X3_DESCSPA"    ,"X3_DESCENG"    ,"X3_PICTURE"  ,"X3_VALID" ,"X3_USADO"     ,"X3_RELACAO"                 ,"X3_F3","X3_NIVEL","X3_RESERV" ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"              ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SW6"       ,"C8"      ,"W6_VERSAO" ,"C"      ,2           ,0           ,"Versão da DI"  ,"Versão da DI"  ,"Versão da DI"   ,"Versão da DI" ,"Versão da DI"  ,"Versão da DI"  ,"99"          ,""         ,TODOS_MODULOS  ,""                           ,""     ,1         ,""          ,""        ,"S"         ,""         ,"N"        ,"V"        ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,""                     ,""         ,""         ,"6"        ,"S"      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SW6"       ,"L4"      ,"W6_DI_OBS" ,"C"      ,6           ,0           ,"Obs. da DI"    ,"Obs. da DI"    ,"Obs. da DI"     ,"Obs. da DI"   ,"Obs. da DI"    ,"Obs. da DI"    ,"@!"          ,""         ,NAO_USADO      ,""                           ,""     ,1         ,""          ,""        ,""          ,""         ,"N"        ,"V"        ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,""                     ,""         ,""         ,"6"        ,"S"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })
   o:TableData("SX3"  ,{"SW6"       ,"L5"      ,"W6_VMDIOBS","M"      ,200         ,0           ,"Obs. da DI"    ,"Obs. da DI"    ,"Obs. da DI"     ,"Obs. da DI"   ,"Obs. da DI"    ,"Obs. da DI"    ,""            ,""         ,TODOS_MODULOS  ,"E_MSMM(SW6->W6_DI_OBS,200)" ,""     ,1         ,""          ,""        ,""          ,""         ,"N"        ,"A"        ,"V"         ,""          ,""          ,""       ,""          ,""          ,""          ,"M->W6_VERSAO <> '00'" ,""         ,""         ,"6"        ,"S"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })
  
   o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_TRIGGER"  },2)
   o:TableData("SX3"  ,{"W6_DI_NUM"  ,"S"           })
   
   o:TableStruct("HELP" ,{"NOME"      ,"PROBLEMA"            ,"SOLUCAO"})
   o:TableData("HELP"   ,{"W6_DI_OBS" ,"Observações da DI"   ,""       })
   o:TableData("HELP"   ,{"W6_VMDIOBS","Observações da DI"   ,""       })
   o:TableData("HELP"   ,{"W6_VERSAO" ,'Sequência da DI'     ,""       })
   
   o:TableStruct("SX7",{"X7_CAMPO"  ,"X7_SEQUENC" ,"X7_REGRA"                                                                                 ,"X7_CDOMIN" ,"X7_TIPO" ,"X7_SEEK" ,"X7_ALIAS" ,"X7_ORDEM" ,"X7_CHAVE" ,"X7_CONDIC"                                        , "X7_PROPRI"              })
   o:TableData("SX7"  ,{"W6_DI_NUM" ,"001"        ,"If(!GETMV('MV_TEM_DI',,.F.),GeraVersaoDI(),)"                                             ,"W6_VERSAO" ,"P"       ,"N"       ,""         ,""         ," "        ,""                                                 , "S"                      })
   o:TableData("SX7"  ,{"W6_DI_NUM" ,"002"        ,"''"                                                                                       ,"W6_VERSAO" ,"P"       ,"N"       ,""         ,""         ," "        ,"Empty(M->W6_DI_NUM)"                              , "S"                      })
   o:TableData("SX7"  ,{"W6_DI_NUM" ,"003"        ,"If(M->W6_VERSAO <> '00','Retificação da DI número ' + M->W6_DI_NUM,'')"                   ,"W6_VMDIOBS","P"       ,"N"       ,""         ,""         ," "        ,""                                                 , "S"                      })
   o:TableData("SX7"  ,{"W6_DI_NUM" ,"004"        ,"''"                                                                                       ,"W6_VMDIOBS","P"       ,"N"       ,""         ,""         ," "        ,"Empty(M->W6_DI_NUM)"                              , "S"                      })
      
   o:TableStruct("SIX",{"INDICE","ORDEM" ,"CHAVE"                            ,"DESCRICAO"           ,"DESCSPA"             ,"DESCENG"             ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ"})
   o:TableData("SIX"  ,{"SW6"   ,"B"     ,"W6_FILIAL+W6_DI_NUM+W6_VERSAO"    ,"Num. DI/DA + Versao" ,"Num. DI/DA + Versao" ,"Num. DI/DA + Versao"  ,"S"      ,""   ,""         ,"S"       })
                                       
Return NIL