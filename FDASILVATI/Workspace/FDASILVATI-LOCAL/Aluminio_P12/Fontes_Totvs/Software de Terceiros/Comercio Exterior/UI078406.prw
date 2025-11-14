/*
Funcao      : UI078406
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização da descrição dos itens na SI
Autor       : Tamires Daglio Ferreira - TDF 
Data/Hora   : 06/05/2011
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UI078406(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI078406(o)}} }
   oUpd:cTitulo    := "Ajustes nos campos W1_COD_I e W1_COD_DES na SI"
   oUpd:cDescricao := "Este Update implementa a alteração da rotina “Solicitação de Importação” (EICSI400), para que ao preencher o campo “Código Item” (W1_COD_I) automaticamente seja preenchido o campo “Descr. Item” (W1_COD_DES)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Trade-Easy.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI078406(o)
*-------------------------*
  
  //           "X3_ARQUIVO"   ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"       ,"X3_DESCRIC"  ,"X3_DESCSPA"   ,"X3_DESCENG"    ,"X3_PICTURE" ,"X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
  Aadd(o:aSX3,{"SW1"          ,           ,"W1_COD_DES" ,          ,             ,             ,               ,               ,                  ,              ,               ,                ,             ,            ,            ,""               ,        ,           ,                ,           ,             ,            ,            ,            ,            ,             ,            ,          ,               ,               ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })

   
  //           "X7_CAMPO"   ,"X7_SEQUENC" ,"X7_REGRA"                 ,"X7_CDOMIN"  ,"X7_TIPO", "X7_SEEK", "X7_ALIAS", "X7_ORDEM", "X7_CHAVE" , "X7_CONDIC" ,"X7_PROPRI
  Aadd(o:aSx7,{"W1_COD_I"   ,"001"        ,"SI400Gatilho('W1_COD_I')" ,"W1_COD_DES" ,"P"      ,          ,           ,           ,            ,             ,           })
   
   
Return NIL