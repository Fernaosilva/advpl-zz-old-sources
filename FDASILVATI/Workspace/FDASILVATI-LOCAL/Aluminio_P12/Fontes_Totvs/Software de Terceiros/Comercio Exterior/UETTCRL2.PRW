/*
Funcao      : UETTCRL2
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Tela de seleção de opcionais de produto no pedido de Exportação.
Autor       : Lucas Raminelli - LRS
Data/Hora   : 19/10/2015 - 14:22
*/
*----------------------*
User Function UETTCRL2(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UETTCRL2(o)}} }
   oUpd:cTitulo     := "Tela de seleção de opcionais de produto no pedido de Exportação"
   oUpd:cDescricao  := "Implementado a nova tela de seleção de opcionais dos produtos do pedido de exportação do Easy Export Control (SIGAEEC), para a integração com o pedido de venda do Protheus."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETTCRL2(o)
*-------------------------*
 
o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"   ,"X3_TITSPA","X3_TITENG","X3_DESCRIC"                ,"X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
o:TableData("SX3"  ,{"EE8"       ,"A2"      ,"EE8_OPC"   ,"C"      ,80          ,0           ,"Opcional PE" ,""         ,""         ,"Opcionais utilizados p/PE" ,""          ,""          , "@!S40"    ,""        ,TODOS_MODULOS ,""          ,""     ,0         ,           ,""        ,""          ,""         ,"N"        ,"V"        ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,".F."    ,""         ,""         ,"1"        ,"S"       ,            ,           ,"N"        ,"N"         ,"N"        ,         })
o:TableData("SX3",  {"EE8"       ,"A3"      ,"EE8_MOP"   ,"M"      ,10          ,0           ,"M. Opcional" ,""         ,""         ,"Memo Opcional"             ,""          ,""          , "@!"       ,""        ,TODOS_MODULOS ,""          ,""     ,0         ,           ,""        ,""          ,""         ,"N"        ,"V"        ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,".F."    ,""         ,""         ,"1"        ,"S"       ,            ,           ,"N"        ,"N"         ,"N"        ,         })

o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_USADO"},2)
o:TableData('SX3'  ,{'C6_OPC'    ,TODOS_MODULOS})

Aadd(o:aHelpProb,{"EE8_OPC" ,{"Campo que contém os opcionais utilizados para este item do pedido de exportação"}})
Aadd(o:aHelpProb,{"EE8_MOP" ,{"Informe Memo Opcional."}}) 
Return