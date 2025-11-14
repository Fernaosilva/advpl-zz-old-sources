/* - CAMBIO
Funcao      : UISDBBC5
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Felipe Sales Martinez
Data/Hora   : 
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UISDBBC5(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UISDBBC5(o)}}  }
   oUpd:cTitulo    := "Alteração da ordem dos campos WB_AGENCIA e WB_CONTA"
   oUpd:cDescricao := "Este Update implementa uma melhoria na rotina Controle de Câmbio (EICAP100) com a alteração da ordem dos campos Agencia (WB_AGENCIA) e Conta (WB_CONTA) na tabela SWB - Itens de Câmbio."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T. 

*-------------------------*
Static Function UISDBBC5(o)
*-------------------------*

//- by FSM - 09/11/2010 - Alteração da Ordem dos campos 'WB_CONTA' para Ordem 13 e 'WB_AGENCIA' para Ordem 12
//           "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG" ,"X3_DESCRIC"  ,"X3_DESCSPA"   ,"X3_DESCENG"    ,"X3_PICTURE" ,"X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3" ,"X3_NIVEL" ,"X3_RESERV","X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA" ,"X3_CBOXENG" ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
aAdd(o:aSX3,{             ,"12"       ,"WB_AGENCIA" ,          ,             ,             ,               ,               ,            ,              ,               ,                ,             ,            ,            ,            ,        ,           ,           ,           ,             ,            ,            ,            ,            ,             ,            ,          ,             ,             ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })
aAdd(o:aSX3,{             ,"13"       ,"WB_CONTA"   ,          ,             ,             ,               ,               ,            ,              ,               ,                ,             ,            ,            ,            ,        ,           ,           ,           ,             ,            ,            ,            ,            ,             ,            ,          ,             ,             ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })


Return Nil