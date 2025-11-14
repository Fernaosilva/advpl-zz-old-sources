#Include 'Protheus.ch'
/*
Funcao      : UETSXOO7
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação do campo Desconto no Seguro
Autor       : Lucas Raminelli - LRS
Data/Hora   : 11/09/2015
*/
*----------------------*
User Function UETSXOO7(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UETSXOO7(o)}} }
   oUpd:cTitulo     := "Criação do campo Desconto no Seguro."
   oUpd:cDescricao  := "Criação do campo Desconto no Seguro quando um processo de exportação,seja pedido ou embarque com a característica de preço aberto "+;
                       "informa um desconto percentual na capa do processo, o valor não é considerado na apuração do seguro."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETSXOO7(o)
*-------------------------*

  //Criação de campos na tabela EE7 e EEC
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"  ,"X3_TITSPA","X3_TITENG" ,"X3_DESCRIC"         ,"X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"               ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"      ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"              ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"},2)
   o:TableData("SX3"  ,{"EE7"       ,"C8"      ,"EE7_DESSEG" ,"C"      ,1           ,0           ,"Desc. Seg." ,""         ,""          ,"Desconto no Seguro" ,""          ,""          ,"@!"        ,'AP100CRIT("EE7_DESSEG")',TODOS_MODULOS ,"'2'"         ,""     ,1         ,""         ,""        ,            ,""         ,"S"        ,"A"        ,"R"         ,""          ,""          ,"1=SIM;2=NAO"  ,""          ,""          ,""          ,'M->EE7_PRECOA == "1" ',""         ,""         ,"2"        ,"S"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })
   o:TableData("SX3"  ,{"EEC"       ,"L9"      ,"EEC_DESSEG" ,"C"      ,1           ,0           ,"Desc. Seg." ,""         ,""          ,"Desconto no Seguro" ,""          ,""          ,"@!"        ,'AE100CRIT("EEC_DESSEG")',TODOS_MODULOS ,"'2'"         ,""     ,1         ,""         ,""        ,            ,""         ,"S"        ,"A"        ,"R"         ,""          ,""          ,"1=SIM;2=NAO"  ,""          ,""          ,""          ,'M->EEC_PRECOA == "1" ',""         ,""         ,"2"        ,"S"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })
 
   o:TableStruct("HELP" ,{"NOME"       ,"PROBLEMA"                                                                                       })
   o:TableData(  "HELP" ,{"EE7_DESSEG" ,"Quando preço aberto, indica se o desconto informado deve ser considerado no cálculo do seguro." })
   o:TableData(  "HELP" ,{"EEC_DESSEG" ,"Quando preço aberto, indica se o desconto informado deve ser considerado no cálculo do seguro." })

Return NIL