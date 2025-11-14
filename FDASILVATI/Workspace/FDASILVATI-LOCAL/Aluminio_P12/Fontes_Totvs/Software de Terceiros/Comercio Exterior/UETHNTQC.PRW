/*
Funcao      : UETHNTQC
Objetivos   : Criação de Campos para guardar a Data e Saldo Eliminado no Pedido de Exportação 
Autor       : Diogo Felipe dos Santos	
Data/Hora   : 15/08/13 - 15:10
*/
*----------------------*
User Function UETHNTQC(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o|UETHNTQC(o)}} }
   oUpd:cTitulo    := "Criação de campos no Pedido de Exportação."
   oUpd:cDescricao := "Desenvolvido update para criação dos campos 'Saldo Eliminado' (EE8_SLDELI) e 'Dt. Eliminação' (EE8_DTELIM) na rotina de Pedido de Exportação."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETHNTQC(o)
*-------------------------*

o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"      ,"X3_TITSPA"   ,"X3_TITENG"        ,"X3_DESCRIC"        ,"X3_DESCSPA"              ,"X3_DESCENG"        ,"X3_PICTURE"             ,"X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV" ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
o:TableData("SX3"  ,{"EE8"       ,"A3"      ,"EE8_SLDELI","N"      ,15          ,3           ,"Sld. Elimin."   ,"Sobra Elim." ,"Balance Elim."    ,"Saldo Eliminado"   ,"Saldo Eliminado"         ,"Balance Eliminate" ,"@E 99,999,999,999.999"  ,""        ,EEC_USADO ,""          ,""     ,1         ,            ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,"N"         ,           ,           ,            ,           ,         })
o:TableData("SX3"  ,{"EE8"       ,"A4"      ,"EE8_DTELIM","D"      ,8           ,0           ,"Dt. Elimin."    ,"Dt. Elimin." ,"Dt. Elimin."      ,"Data da Eliminação","Fecha de la eliminación" ,"Disposal Date"     ,                         ,""        ,EEC_USADO ,""          ,""     ,1         ,            ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,"N"         ,           ,           ,"N"         ,"N"        ,         })
   
