/*
Funcao      : UFTVHIAZ
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação dos campos EF3_DT_CTB, EF3_TX_CTB, EF3_DT_ANT e EF3_TX_ANT.
Autor       : Marcos Roberto Ramos Cavini Filho
Data/Hora   : 25/07/2016 - 10:40
*/
*----------------------*
User Function UFTVHIAZ(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EFF,{|o|UFTVHIAZ(o)}} }
   oUpd:cTitulo    := "Criação dos campos Dt. Contab.(EF3_DT_CTB), Tx. Contab.(EF3_TX_CTB), Dt.Cont.Ant.(EF3_DT_ANT) e Tx.Cont.Ant.(EF3_TX_ANT)."
   oUpd:cDescricao := "Este update tem por objetivo criar na base de dados os campos para gravação das informações de Taxa e Data de contabilização na tabela EF3 (Eventos do Contrato) "+;
                      "para que o sistema mantenha o histórico da contabilização para os eventos."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UFTVHIAZ(o)
*-------------------------*

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"               ,"X3_DESCSPA"                ,"X3_DESCENG"               ,"X3_PICTURE"        ,"X3_VALID"   ,"X3_USADO","X3_RELACAO"        ,"X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EF3"       ,"79"      ,"EF3_DT_CTB","D"      ,8           ,0           ,"Dt. Contab."  ,"Fch. Contab." ,"Acco. Date"   ,"Data Ult. Contabilizacao" ,"Fecha  Ult. Contabilizac." ,"Accounting Ult. Date"     ,"@D"                ,             ,NAO_USADO ,"CToD('  /  /  ')"  ,       ,1         ,               ,          ,            ,           ,"N"        ,           ,            ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EF3"       ,"80"      ,"EF3_TX_CTB","N"      ,15          ,8           ,"Tx. Contab."  ,"FTs. Contab." ,"Acc. Rate"    ,"Taxa Ult. Contabilizacao" ,"Tasa Ult. Contabilidad."   ,"Rate of Last Accounting"  ,"@E 999,999.999999" ,"Positivo()" ,NAO_USADO ,""                  ,       ,1         ,               ,          ,            ,           ,"N"        ,           ,            ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EF3"       ,"81"      ,"EF3_DT_ANT","D"      ,8           ,0           ,"Dt.Cont.Ant." ,"Fc.Cont.Ant." ,"Prv.Rec.Dt."  ,"Data Contabilizacao Ant." ,"Fch.Contabilizacion Anter" ,"Previous Record Date"     ,"@D"                ,             ,NAO_USADO ,"CToD('  /  /  ')"  ,       ,1         ,               ,          ,            ,           ,"N"        ,           ,            ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EF3"       ,"82"      ,"EF3_TX_ANT","N"      ,15          ,8           ,"Tx.Cont.Ant." ,"Ts.Cont.Ant." ,"Prev.Acc.Rt." ,"Taxa Contabilizacao Ant." ,"Tasa Contabilidad Ant."    ,"Previous Accounting Rate" ,"@E 999,999.999999" ,"Positivo()" ,NAO_USADO ,""                  ,       ,1         ,               ,          ,            ,           ,"N"        ,           ,            ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })
   
   Aadd(o:aHelpSol,{"EF3_DT_CTB" ,{"Data da última contabilização."}})
   Aadd(o:aHelpSol,{"EF3_TX_CTB" ,{"Taxa da última contabilização."}})
   Aadd(o:aHelpSol,{"EF3_DT_ANT" ,{"Data da contabilização anterior."}})
   Aadd(o:aHelpSol,{"EF3_TX_ANT" ,{"Taxa da contabilização anterior."}})
   
