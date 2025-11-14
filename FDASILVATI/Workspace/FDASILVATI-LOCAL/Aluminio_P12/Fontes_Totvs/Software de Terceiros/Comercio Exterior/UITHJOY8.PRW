/*
Funcao      : UITHJOY8
Parametros  : 
Retorno     : 
Objetivos   : 
Autores     : Fabio Satoru Yamamoto
Data/Hora   : 06/06/2013 
Revisao     : 
*/
*------------------------*
User Function UITHJOY8(o)
*------------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o| UITHJOY8(o)}} }
   oUpd:cTitulo   := "Ajustes do campo Calc. Automat. 'W6_CALCAUT' na rotina de Manunuteção de Desembaraço."
   oUpd:cDescricao:= "O campo 'Calc. Automat.' será ajustada para inicializar com o valor '1=Sim'."
   
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*--------------------------*
Static Function UITHJOY8(o)
*--------------------------*
Local cTexto := ""

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG"        ,"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"                                                     ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SW6"       ,          ,"W6_CALCAUT","C"      ,            ,            ,           ,           ,                   ,            ,            ,            ,            ,          ,          ,'"1"'       ,       ,          ,               ,          ,            ,           ,           ,           ,            ,            ,            ,         ,            ,            ,            ,                                                              ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })
 
Return cTexto                                                                                                        