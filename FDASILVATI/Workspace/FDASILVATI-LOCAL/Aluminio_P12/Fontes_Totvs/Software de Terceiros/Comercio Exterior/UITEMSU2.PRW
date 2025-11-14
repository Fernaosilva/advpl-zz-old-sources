/*
Funcao      : UITEMSU2
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação de campo na SWN para gravar o sequencia do compras nos itens da NF 
Autor       : TAMIRES DAGLIO FERREIRA	
Data/Hora   : 08/02/12
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UITEMSU2(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd             := AVUpdate01():New()
   oUpd:aChamados   := { {EIC,{|o|UITEMSU2(o)}} }
   oUpd:cTitulo     := "Inclusão do campo WN_ITEM_DA"
   oUpd:cDescricao  := "Este Update implementa no módulo Easy Import Control(SIGAEIC), a criação do campo Item da DA(WN_ITEM_DA) para gravar a sequencia da nota fiscal de importação de acordo com a sequencia dos itens no compras."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITEMSU2(o)
*-------------------------*
                                                                                                           
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"        ,"X3_DESCRIC"              ,"X3_DESCSPA"              ,"X3_DESCENG"              ,"X3_PICTURE","X3_VALID","X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"              ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SWN"       ,"C5"      ,"WN_ITEM_DA","C"      ,4           ,0           ,"Item da DA"   ,"Item da DA"   ,"Item da DA"       ,"Item do compras na DA"   ,"Item do compras na DA"   ,"Item do compras na DA"   , ""         ,""        ,TODOS_MODULOS ,""          ,""     ,1         ,TAM+DEC+OBRIGAT+ORDEM+USO,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   
Return .T.