/*
Funcao      : UETVGSC1 
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação dos campos Dados Exportação com informações complementares de Importadores/Cliente
Autor       : Lucas Raminelli - LRS
Data/Hora   : 23/05/2016 - 10:41
*/
*----------------------*
User Function UETVGSC1(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UETVGSC1(o)}} }
   oUpd:cTitulo    := "Criação dos campos Dados Exportação"
   oUpd:cDescricao := "Criação dos campos Dados Exportação com informações complementares de Importadores/Cliente com campos de endereços alternativos"+;
                      " para que o usuário possa informar um endereço completo com foco no processo de exportação. "
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETVGSC1(o)
*-------------------------*
   
   o:TableStruct('SXA',{'XA_ALIAS','XA_ORDEM','XA_DESCRIC'            ,'XA_DESCSPA','XA_DESCENG','XA_PROPRI'})
   o:TableData('SXA',  {'EXJ'    ,'7'        ,'Endereço Complementar ',""          ,""          ,'S'})
      
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"     ,"X3_TITSPA" ,"X3_TITENG" ,"X3_DESCRIC"               ,"X3_DESCSPA" ,"X3_DESCENG" ,"X3_PICTURE"   ,"X3_VALID"                                                             ,"X3_USADO"    ,"X3_RELACAO","X3_F3" ,"X3_NIVEL","X3_RESERV" ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EXJ"       ,"14"      ,"EXJ_END"    ,"C"      ,40          ,0           ,"Endereço"      ,""          ,""          ,"Endereço do cliente"      ,""           ,""           , "@!"          ,""                                                                     ,TODOS_MODULOS ,""          ,""      ,0         ,USO         ,""        ,""          ,""         ,"N"        ,""         ,""          ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"7"        ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })
   o:TableData("SX3"  ,{"EXJ"       ,"15"      ,"EXJ_BAIRRO" ,"C"      ,30          ,0           ,"Bairro"        ,""          ,""          ,"Bairro do cliente"        ,""           ,""           , "@!"          ,""                                                                     ,TODOS_MODULOS ,""          ,""      ,0         ,USO         ,""        ,""          ,""         ,"N"        ,""         ,""          ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"7"        ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })
   o:TableData("SX3"  ,{"EXJ"       ,"16"      ,"EXJ_COD_ES" ,"C"      ,2           ,0           ,"Cd. Estado"    ,""          ,""          ,"Cod Estado do cliente "   ,""           ,""           , "@!"          ,'ExistCpo("SX5","12"+M->EXJ_COD_ES)'                                   ,TODOS_MODULOS ,""          ,"12"    ,0         ,USO         ,""        ,"S"         ,""         ,"N"        ,""         ,""          ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,"010"      ,"7"        ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })
   o:TableData("SX3"  ,{"EXJ"       ,"17"      ,"EXJ_EST"    ,"C"      ,30          ,0           ,"Estado"        ,""          ,""          ,"Estado do cliente "       ,""           ,""           , "@!"          ,""                                                                     ,TODOS_MODULOS ,""          ,""      ,0         ,USO         ,""        ,""          ,""         ,"N"        ,""         ,""          ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"7"        ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })
   o:TableData("SX3"  ,{"EXJ"       ,"18"      ,"EXJ_COD_MU" ,"C"      ,5           ,0           ,"Cd. Municipio" ,""          ,""          ,"Código do Municipio"      ,""           ,""           , "@99999"      ,'ExistCpo("CC2",M->EXJ_COD_ES+M->EXJ_COD_MU)'                          ,TODOS_MODULOS ,""          ,"CC2SA1",0         ,USO         ,""        ,"S"         ,""         ,"N"        ,""         ,""          ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"7"        ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })
   o:TableData("SX3"  ,{"EXJ"       ,"19"      ,"EXJ_MUN"    ,"C"      ,60          ,0           ,"Municipio"     ,""          ,""          ,"Municipio do cliente"     ,""           ,""           , "@!"          ,""                                                                     ,TODOS_MODULOS ,""          ,""      ,0         ,USO         ,""        ,""          ,""         ,"N"        ,""         ,""          ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"7"        ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })
   o:TableData("SX3"  ,{"EXJ"       ,"20"      ,"EXJ_CEP"    ,"C"      ,8           ,0           ,"CEP"           ,""          ,""          ,"Cod Enderecamento Postal ",""           ,""           , "@R 99999-999","A030Cep()"                                                            ,TODOS_MODULOS ,""          ,""      ,0         ,USO         ,""        ,""          ,""         ,"N"        ,""         ,""          ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"7"        ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })
   
   aAdd(o:aHelpProb,{"EXJ_END",    {"Endereço do cliente."}})
   aAdd(o:aHelpProb,{"EXJ_BAIRRO", {"Bairro do cliente."}})   
   aAdd(o:aHelpProb,{"EXJ_COD_MU", {"Código do Municipio."}})   
   aAdd(o:aHelpProb,{"EXJ_MUN",    {"Municipio do cliente."}})   
   aAdd(o:aHelpProb,{"EXJ_CEP",    {"Código de endereçamento postal do cliente."}})   
   aAdd(o:aHelpProb,{"EXJ_COD_ES", {"Código do Estado do cliente."}})   
   aAdd(o:aHelpProb,{"EXJ_EST",    {"Estado do cliente."}})  
   
   o:TableStruct("SX7",{"X7_CAMPO"  ,"X7_SEQUENC","X7_REGRA"     ,"X7_CDOMIN" ,"X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE"                                   ,"X7_CONDIC" ,"X7_PROPRI"})
   o:TableData("SX7"  ,{"EXJ_COD_MU","001"       ,"CC2->CC2_MUN" ,"EXJ_MUN"   ,"P"      ,"S"      ,"CC2"     ,"1"       ,"xFilial('CC2')+M->EXJ_COD_ES+M->EXJ_COD_MU ",""          ,"S"        })
   
   o:TableStruct("SX7",{"X7_CAMPO"  ,"X7_SEQUENC","X7_REGRA"   ,"X7_CDOMIN" ,"X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE"                           ,"X7_CONDIC" ,"X7_PROPRI"})
   o:TableData("SX7"  ,{"EXJ_COD_ES","001"       ,"X5DESCRI()" ,"EXJ_EST"   ,"P"      ,"S"      ,"SX5"     ,"1"       ,"xFilial('SX5')+'12'+M->EXJ_COD_ES  ",""          ,"S"        })
     
Return