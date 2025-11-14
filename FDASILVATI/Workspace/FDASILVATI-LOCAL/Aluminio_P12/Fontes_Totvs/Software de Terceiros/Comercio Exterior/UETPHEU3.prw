#Include 'Protheus.ch'
#DEFINE ENTER CHR(13)+CHR(10)
/*
Funcao      : UETPHEU3
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 11/04/2014 :: 13:33
*/
*----------------------*
User Function UETPHEU3(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UETPHEU3(o)}} }
   oUpd:cTitulo     := "Criação dos campos EE7_TOTFOB, EE7_TOTLIQ, EEC_TOTFOB e EEC_TOTLIQ"
   oUpd:cDescricao  := "Criação dos campos 'Total FOB' (EE7_TOTFOB), 'Total Liquid' (EE7_TOTLIQ), Total FOB' (EEC_TOTFOB) e "+;
                       "'Total Liquid' (EEC_TOTLIQ) para as rotinas 'Pedido de Exportação' (EECAP100) e 'Embarque' (EECAE100), "+;
                       "respectivamente, no módulo 'Easy Export Control' (SIGAEEC)."+ENTER+;
                       "Estes campos serão exibidos nos rodapés das rotinas e serão utilizados como totalizadores dos processos."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETPHEU3(o)
*-------------------------*

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"   ,"X3_DESCSPA"   ,"X3_DESCENG"   ,"X3_PICTURE"       ,"X3_VALID","X3_USADO"   ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EE7"       ,"C6"      ,"EE7_TOTFOB"  ,"N"      ,15          ,2           ,"Total FOB"   ,"Total FOB"   ,"Total FOB"    ,"Total FOB"    ,"Total FOB"    ,"Total FOB"    ,"@E 999,999,999,999.99",""        ,TODOS_MODULOS,""          ,""     ,0         ,""         ,""        ,""          ,""         ,"N"        ,"V"        ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("SX3"  ,{"EE7"       ,"C7"      ,"EE7_TOTLIQ"  ,"N"      ,15          ,2           ,"Total Liquid","Total Liquid","Total Liquid" ,"Total Liquido","Total Liquido","Total Liquido","@E 999,999,999,999.99",""        ,TODOS_MODULOS,""          ,""     ,0         ,""         ,""        ,""          ,""         ,"N"        ,"V"        ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("SX3"  ,{"EEC"       ,"L5"      ,"EEC_TOTFOB"  ,"N"      ,15          ,2           ,"Total FOB"   ,"Total FOB"   ,"Total FOB"    ,"Total FOB"    ,"Total FOB"    ,"Total FOB"    ,"@E 999,999,999,999.99",""        ,TODOS_MODULOS,""          ,""     ,0         ,""         ,""        ,""          ,""         ,"N"        ,"V"        ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("SX3"  ,{"EEC"       ,"L6"      ,"EEC_TOTLIQ"  ,"N"      ,15          ,2           ,"Total Liquid","Total Liquid","Total Liquid" ,"Total Liquido","Total Liquido","Total Liquido","@E 999,999,999,999.99",""        ,TODOS_MODULOS,""          ,""     ,0         ,""         ,""        ,""          ,""         ,"N"        ,"V"        ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
   
   o:TableStruct("HELP" ,{"NOME"      ,"PROBLEMA"                                                       ,"SOLUCAO"})
   o:TableData("HELP"   ,{"EE7_TOTFOB","Valor total FOB do processo"                                    ,""       })
   o:TableData("HELP"   ,{"EE7_TOTLIQ","Valor total líquido do processo (Total do Processo - Comissão)" ,""       })
   o:TableData("HELP"   ,{"EEC_TOTFOB","Valor total FOB do processo"                                    ,""       })
   o:TableData("HELP"   ,{"EEC_TOTLIQ","Valor total líquido do processo (Total do Processo - Comissão)" ,""       })
   
Return NIL