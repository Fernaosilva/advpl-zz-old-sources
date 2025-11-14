/* - cad
Funcao      : UISDBBBL
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Felipe Sales Martinez
Data/Hora   : 
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UISDBBBL(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UISDBBBL(o)}}  }
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T. 

*-------------------------*
Static Function UISDBBBL(o)
*-------------------------*

//Alterado nome do campo e descrição
aAdd(o:aSX3,{             ,           ,"YR_CONTEIN" ,          ,             ,             ,"Conteineres"  ,               ,            ,"Conteineres" ,               ,                ,             ,            ,            ,            ,        ,           ,           ,           ,             ,            ,            ,            ,            ,             ,            ,          ,             ,             ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })

//FSM - 09/11/2010 - Alteração na picture do campo 'A5_MOE_US'
//           "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG" ,"X3_DESCRIC"  ,"X3_DESCSPA"   ,"X3_DESCENG"    ,"X3_PICTURE" ,"X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3" ,"X3_NIVEL" ,"X3_RESERV","X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA" ,"X3_CBOXENG" ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
aAdd(o:aSX3,{             ,           ,"A5_MOE_US"  ,          ,             ,             ,               ,               ,            ,              ,               ,                ,"@!"          ,            ,           ,            ,        ,           ,           ,           ,             ,            ,            ,            ,            ,             ,            ,          ,             ,             ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })

//Acerto no Usado do campo Moeda no Faturamento
Aadd(o:aSX3,{        ,          ,"YF_MOEFAT"       ,          ,             ,              ,               ,               ,            ,              ,            ,             ,              ,          ,TODOS_MODULOS,             ,      ,          , ,         ,           ,          ,         ,          ,          ,          ,          ,        ,             ,            ,           ,        ,          ,          ,            ,      ,            ,           ,           ,            ,           ,         })


Return Nil
