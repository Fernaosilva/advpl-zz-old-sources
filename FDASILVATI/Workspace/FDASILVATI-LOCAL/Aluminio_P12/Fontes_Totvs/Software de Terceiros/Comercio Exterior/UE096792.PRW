/*
Funcao      : UE096792
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Inclusão de CtoD no campo EYY_DTMEX para que, não preencha a data automaticamente quando houver mais de uma linha nas Notas Fiscais de Remessa
Autor       : Diogo Felipe dos Santos 
Data/Hora   : 11/12/12 - 10:15
*/
*----------------------*
User Function UE096792(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UE096792(o)}} }
   //oUpd:cTitulo := "Titulo do boletim técnico do Update".
   //oUpd:cDescricao := "Descrição do Boletim técnico do Update".
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UE096792(o)
*-------------------------*

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG"        ,"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO"        ,"X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EYY"       ,          ,"EYY_DTMEX" ,         ,            ,            ,           ,           ,                   ,            ,            ,            ,            ,          ,          ,"CToD('  /  /  ')"  ,       ,          ,               ,          ,            ,           ,           ,           ,            ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })
   
