/*
Funcao      : UITRYCWT 
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Nilson César
Data/Hora   : 06/03/2015
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UITRYCWT (o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITRYCWT (o)}} }
   oUpd:cTitulo   := "Criação do campo de gravação do valor da Mercadoria no item da Nota de Transferência de posse"
   oUpd:cDescricao:= "Este update tem por objetivo criar na base de dados o campo de gravação do valor da Mercadoria no item da Nota de Transferência de posse "+;
                     "para que seja possível recuperar o valor da mercadoria (Base do IPI) quando a alíquota do IPI for zero (Suspensão/Isenção) na Nota de "+;
                     "transferência de posse."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITRYCWT (o)
*-------------------------*
 
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"   ,"X3_TITSPA"   ,"X3_TITENG"   ,"X3_DESCRIC"                 ,"X3_DESCSPA"                   ,"X3_DESCENG"                ,"X3_PICTURE"             ,"X3_VALID","X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EIW"       ,          ,"EIW_VALMER","N"      ,15          ,2           ,"Vlr.Mercad." ,"Vlr.Mercad." ,"Vlr.Mercad." , "Vlr.Mercadoria(Base IPI)"  ,"Vlr.Mercadoria(Base IPI)"     ,"Vlr.Mercadoria(Base IPI)"  , "@E 999,999,999,999.99" ,""        ,TODOS_MODULOS ,""          ,""     ,1         ,TAM+DEC+USO    ,""        ,""          ,""         ,"N"        ,"V"        ,"R"          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   
   Aadd(o:aHelpProb,{"EIW_VALMER" ,{"Vlr.Mercad."}}) 
   Aadd(o:aHelpSol ,{"EIW_VALMER" ,{"Este campo demostra o valor da mercadoria (correspondente a base do imposto IPI) do item na nota fiscal de transferência de posse."}})
   
Return 