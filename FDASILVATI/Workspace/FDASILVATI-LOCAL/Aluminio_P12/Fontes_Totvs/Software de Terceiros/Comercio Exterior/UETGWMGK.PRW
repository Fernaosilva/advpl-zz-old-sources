/*
Funcao      : UETGWMGK
Parametros  : Objeto de update PAI
Objetivos   : Inclusão de campo para controlar por processo o conteúdo do parâmetro MV_AVG0139
Autor       : Diogo Felipe dos Santos - DFS
Data/Hora   : 18/03/13 - 12:20 
Revisão     : Guilherme Fernandes Pilan - GFP
Data/Hora   : 08/07/2013 - 16:52
Objetivos   : Ajuste no valid dos campos.
*/
*----------------------*
User Function UETGWMGK(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o|UETGWMGK(o)}} }
   oUpd:cTitulo    := "Inclusão dos campos 'EE7_TPDESC' e 'EEC_TPDESC' no Pedido e Embarque."
   oUpd:cDescricao := "Foi desenvolvido update para criação dos campos 'Tp. Desconto' (EE7_TPDESC) e 'Tp. Desconto' (EEC_TPDESC) nas rotinas de Pedido e Embarque para que assim, seja possível manipular se o Desconto será somado ou subtraído do Valor Fob. Com isso, será possível efetuar tratamento individual para cada processo."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETGWMGK(o)
*-------------------------*

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"   ,"X3_TITSPA"    ,"X3_TITENG"   ,"X3_DESCRIC"      ,"X3_DESCSPA"       ,"X3_DESCENG"   ,"X3_PICTURE","X3_VALID"                                                    ,"X3_USADO"  ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"      ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"          ,"X3_CBOXSPA"    ,"X3_CBOXENG"        ,"X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"},1)
   o:TableData("SX3"  ,{"EE7"       ,"C4"      ,"EE7_TPDESC","C"      ,1           ,0           ,"Tp. Desconto","Tp. Descuento","Tp. Discount","Tipo de Desconto","Tipo de Descuento","Discount Type","@!"        ,/*"NaoVazio() .AND. Pertence('12')"*/"AE100CRIT('EE7_TPDESC')",TODOS_MODULO,'"1"'       ,""     ,0         ,/*OBRIGAT*/""    ,""        ,""          ,"S"        ,"S"        ,"A"        ,"R"         ,""          ,""          ,"1=Subtrai; 2=Soma","1=Resta; 2=Sum","1=Subtracts; 2=Sum",""          ,"lAltera",'"1"'      ,""         ,"2"        ,""       ,""          ,""         ,""         ,"N"         ,"N"        ,""       })
   o:TableData("SX3"  ,{"EEC"       ,"L4"      ,"EEC_TPDESC","C"      ,1           ,0           ,"Tp. Desconto","Tp. Descuento","Tp. Discount","Tipo de Desconto","Tipo de Descuento","Discount Type","@!"        ,/*"NaoVazio() .AND. Pertence('12')"*/"AE100CRIT('EEC_TPDESC')",TODOS_MODULO,'"1"'       ,""     ,0         ,/*OBRIGAT*/""    ,""        ,""          ,"S"        ,"S"        ,"A"        ,"R"         ,""          ,""          ,"1=Subtrai; 2=Soma","1=Resta; 2=Sum","1=Subtracts; 2=Sum",""          ,"lAltera",'"1"'      ,""         ,"2"        ,""       ,""          ,""         ,""         ,"N"         ,"N"        ,""       })
   
   Aadd(o:aHelpProb,{"EE7_TPDESC",{"Define se o Desconto será subtraído ou somado no Valor Fob, quando preço for fechado."}})     
   Aadd(o:aHelpProb,{"EEC_TPDESC",{"Define se o Desconto será subtraído ou somado no Valor Fob, quando preço for fechado."}})


   