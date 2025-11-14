/*
Funcao      : UI727702
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Aumento de campo referente a Lote
Autor       : Diogo Felipe dos Santos
Data/Hora   : 13/03/2010 - 11:54
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UI727702(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI727702(o)}} }
   oUpd:cTitulo    := "Alteração do campo WN_LOTECTL"
   oUpd:cDescricao := "Este Update implementa uma melhoria na versão P10, para aumento do tamanho do campo “N° Lote” (WN_LOTECTL) relacionado à rotina de Desembaraço e Nota Fiscal de Importação, para que ao receber automaticamente o valor do campo, que foi preenchido no Desembaraço, não corte os cinco últimos números."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI727702(o)
*-------------------------*
   //           "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"           ,"X3_DESCRIC"  ,"X3_DESCSPA"   ,"X3_DESCENG"    ,"X3_PICTURE" ,"X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   Aadd(o:aSX3,{"SWN"        ,           ,"WN_LOTECTL" ,          ,15           ,             ,               ,               ,                      ,              ,               ,                ,             ,            ,            ,                 ,        ,           ,                ,           ,             ,            ,            ,            ,            ,             ,            ,          ,               ,               ,             ,          ,            ,            ,               ,        ,            ,           ,           ,            ,           ,         })
  
Return NIL