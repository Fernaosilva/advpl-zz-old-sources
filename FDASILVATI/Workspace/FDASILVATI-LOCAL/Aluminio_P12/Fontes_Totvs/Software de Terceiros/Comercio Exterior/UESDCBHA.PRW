/*
Funcao      : UESDCBHA
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação de campo "Num. Reserva" para envio ao Faturamento
Autor       : Diogo Felipe dos Santos
Data/Hora   : 23/02/11 - 17:00
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UESDCBHA(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o|UESDCBHA(o)}} }
   oUpd:cTitulo    := "Envio de Número Reserva ao Faturamento"
   oUpd:cDescricao := "Este Update implementa uma melhoria da rotina de Pedido de Exportação (EECAP100) com o objetivo de enviar as informações referentes ao campo Num.Reserva (EE8_RESERV) para o Faturamento (SIGAFAT). "
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UESDCBHA(o)
*-------------------------*

   //             "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"   ,"X3_DESCRIC"        ,"X3_DESCSPA"           ,"X3_DESCENG"     ,"X3_PICTURE","X3_VALID","X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   Aadd(o:aSX3,{"EE8"          ,"98"       ,"EE8_RESERV" ,"C"       ,6            ,0            ,"Num. Reserva" ,"Nro. Reserva" ,"Reserv. No." ,"Numero da Reserva" ,"Numero de la Reserva" ,"Reserv. Number" , "@!"       ,""        ,TODOS_MODULOS ,""          ,"SC0"  ,1         ,ORDEM+USO  ,""        ,""          ,""         ,"N"        ,"A"        ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,"S"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })

  //   **Em caso de Help de campo (F1) somente usar o aHelpProb com o Nome do campo**
   Aadd(o:aHelpProb,{"EE8_RESERV",{"Nro da reserva cadastrada para este item."}}) 
   Aadd(o:aHelpSol ,{"EE8_RESERV",{"Nro da reserva cadastrada para este item."}})
   
Return NIL