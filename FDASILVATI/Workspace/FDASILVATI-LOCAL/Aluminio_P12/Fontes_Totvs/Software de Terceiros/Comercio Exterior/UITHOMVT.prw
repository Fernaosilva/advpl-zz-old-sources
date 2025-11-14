/*
Funcao      : UITHOMVT
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 11/07/2013 :: 13h16
*/
*----------------------*
User Function UITHOMVT(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITHOMVT(o)}} }
   oUpd:cTitulo     := "Criação do campo EIW_BASEPC"
   oUpd:cDescricao  := "Criação do campo EIW_BASEPC para a rotina de 'Nota de Transferencia' (EICCO100) para que o sistema "+;
                       "considere o envio da Base PIS/COFINS durante a integração com o módulo de Compras (SIGACOM)"
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITHOMVT(o)
*-------------------------*
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC"     ,"X3_DESCSPA"     ,"X3_DESCENG"     ,"X3_PICTURE"           ,"X3_VALID","X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EIW"       ,"29"      ,"EIW_BASEPC","N"      ,15           ,2          ,"Base P/C" ,"Base P/C" ,"Base P/C" ,"Base PIS/COFINS","Base PIS/COFINS","Base PIS/COFINS","@E 999,999,999,999.99",""        ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC        ,""        ,""          ,""         ,"S"        ,"A"        ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   
   o:TableStruct("HELP" ,{"NOME"      ,"PROBLEMA"                 ,"SOLUCAO"})
   o:TableData("HELP"   ,{"EIW_BASEPC","Valor de Base PIS/COFINS" ,""       })
   
Return