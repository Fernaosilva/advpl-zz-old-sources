/*
Funcao      : UI732426
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização do campos da capa e item da invoice antecipada.
Autor       : André Ceccheto Balieiro
Data/Hora   : 19/01/2011
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UI732426(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI732426(o)}} }
   oUpd:cTitulo    := "Alteração do campo EW4_OK_SHIP e EW5_COD_I"
  oUpd:cDescricao  := "Este Update implementa na rotina de invoice antecipada (EICEV100) a inicialização padrão do campo “Ok Ship?” (EW4_OK_SHIP) para que o conteúdo padrão do sistema venha igual a “NÃO”, para que não seja permitida a alteração dos itens. Foi implementada também a alteração no campo código do item (EW5_COD_I) para que o tamanho do mesmo seja adequado ao padrão de todos os códigos dos itens do sistema para 30 e adicionado ao grupo de campos."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI732426(o)
*-------------------------*

 
   //          "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO" ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO" ,"X3_TITSPA","X3_TITENG" ,"X3_DESCRIC" ,"X3_DESCSPA" ,"X3_DESCENG" ,"X3_PICTURE" ,"X3_VALID"  ,"X3_USADO" ,"X3_RELACAO" ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV" ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA" ,"X3_CBOXENG" ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   Aadd(o:aSX3,{"EW4"       ,         ,"EW4_OK_SHP" ,          ,             ,             ,            ,           ,            ,             ,             ,             ,             ,            ,           ,"'2'"        ,        ,           ,            ,           ,             ,            ,            ,            ,            ,             ,            ,          ,             ,             ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,       })   
   Aadd(o:aSX3,{"EW5"       ,         ,"EW5_COD_I"  ,          ,"30"         ,             ,            ,           ,            ,             ,             ,             ,             ,            ,           ,             ,        ,           ,            ,           ,             ,            ,            ,            ,            ,             ,            ,          ,             ,             ,             ,          ,            ,"030"       ,            ,           ,            ,           ,           ,            ,           ,      })

   
Return NIL