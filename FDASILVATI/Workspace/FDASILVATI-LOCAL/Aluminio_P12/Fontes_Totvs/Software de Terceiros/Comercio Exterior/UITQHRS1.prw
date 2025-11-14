#Include 'Protheus.ch'
/*
Funcao      : UITQHRS1
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 02/09/2014 - 10:34
*/
*----------------------*
User Function UITQHRS1(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITQHRS1(o)}} }
   oUpd:cTitulo     := "Criação dos campos W6_SEGINV e W8_SEGURO"
   oUpd:cDescricao  := "Criação dos campos W6_SEGINV e W8_SEGURO para a rotina de Desembaraço para que o Sistema atenda ao " +;
                       "tratamento de calculo para os Incoterms que contenham Seguro (CIF, CIP, DAF, DES, DEQ, DDU e DDP)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITQHRS1(o)
*-------------------------*
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"  ,"X3_TITSPA"  ,"X3_TITENG"  ,"X3_DESCRIC"       ,"X3_DESCSPA"       ,"X3_DESCENG"       ,"X3_PICTURE"           ,"X3_VALID","X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SW6"       ,"L8"      ,"W6_SEGINV" ,"N"      ,15          ,2           ,"Seguro Inv.","Seguro Inv.","Seguro Inv.","Seguro da Invoice","Seguro da Invoice","Seguro da Invoice","@E 999,999,999,999.99",""        ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC    ,""        ,""          ,""         ,"N"        ,"V"        ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"4"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SW8"       ,"92"      ,"W8_SEGURO" ,"N"      ,15          ,2           ,"Seguro"     ,"Seguro"     ,"Seguro"     ,"Seguro"           ,"Seguro"           ,"Seguro"           ,"@E 999,999,999,999.99",""        ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC    ,""        ,""          ,""         ,"N"        ,"A"        ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,            ,           ,           ,            ,           ,         })
   
   o:TableStruct("HELP" ,{"NOME"  ,"PROBLEMA"             ,"SOLUCAO"})
   o:TableData("HELP"   ,{"W6_SEGINV","Seguro da Invoice" ,""       })
   o:TableData("HELP"   ,{"W8_SEGURO","Seguro"            ,""       })
   
Return NIL