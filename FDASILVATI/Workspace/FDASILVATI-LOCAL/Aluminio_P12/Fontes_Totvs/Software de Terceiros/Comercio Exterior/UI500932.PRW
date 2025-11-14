/*
Funcao      : UI500932
Parametros  : 
Retorno     : 
Objetivos   : 
Autores     : LUCAS RAMINELLI
Data/Hora   : 20/03/2017 
Revisao     : 
*/
*------------------------*
User Function UI500932(o)
*------------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o| UI500932(o)}} }
   oUpd:cTitulo   := "Criação dos campos Fund. Legal, Mot Adm. Tem, Tipo Acordo, Acordo Tarif, Fund. Leg P/C, Fund Red P/C e Operação"+;
                     " Para a gravação dos valores do Regime Tributaria no item da Invoice"
      
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*--------------------------*
Static Function UI500932(o)
*--------------------------*

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"   ,"X3_TITSPA","X3_TITENG"        ,"X3_DESCRIC"               ,"X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID" ,"X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SW8"       ,          ,"W8_FUNREG","C"      ,"2"         ,            ,"Fund. Legal" ,           ,                   ,"Fundamento Legal"         ,            ,            ,"@!"        ,           , NAO_USADO,            ,       ,          ,               ,          ,            ,           ,           ,           ,            ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SW8"       ,          ,"W8_MOTADI","C"      ,"2"         ,            ,"Mot.Adm.Tem.",           ,                   ,"Motivo Admissao Temporari",            ,            ,"@!"        ,           , NAO_USADO,            ,       ,          ,               ,          ,            ,           ,           ,           ,            ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })
   
   /*
   o:TableData("SX3"  ,{"SW8"       ,          ,"W8_TACOII","C"      ,"1"         ,            ,"Tipo Acordo" ,           ,                   ,"Codigo do Tipo de Acordo" ,            ,            ,"@!"        ,           , NAO_USADO,            ,       ,          ,               ,          ,            ,           ,           ,           ,            ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SW8"       ,          ,"W8_ACO_II","C"      ,"3"         ,            ,"Acordo Tarif",           ,                   ,"Acordo Tarifario do II"   ,            ,            ,"@!"        ,           , NAO_USADO,            ,       ,          ,               ,          ,            ,           ,           ,           ,            ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SW8"       ,          ,"W8_FUN_PC","C"      ,"2"         ,            ,"Fund Leg P/C",           ,                   ,"Fund. Legal p/ PIS/COFINS",            ,            ,"@!"        ,           , NAO_USADO,            ,       ,          ,               ,          ,            ,           ,           ,           ,            ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SW8"       ,          ,"W8_FRB_PC","C"      ,"5"         ,            ,"Fund Red P/C",           ,                   ,"Fund p/ redução de base"  ,            ,            ,"@!"        ,           , NAO_USADO,            ,       ,          ,               ,          ,            ,           ,           ,           ,            ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })
   */
   
Return Nil                                                                                                        