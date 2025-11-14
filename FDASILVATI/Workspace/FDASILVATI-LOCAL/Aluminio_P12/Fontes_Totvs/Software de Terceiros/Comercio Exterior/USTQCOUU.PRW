/*
Funcao      : USTQCOUU
Parametros  : 
Retorno     : 
Objetivos   : Cria o Campo Motivo da Baixa do Câmbio
Autor       : Lucas Raminelli
Data/Hora   : 12/09/2014
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function USTQCOUU(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|USTQCOUU(o)}} }
   oUpd:cTitulo := "Inclusão do Campo Motivo da Baixa do Câmbio"
   oUpd:cDescricao := "Criado o campo Motivo Baixa (EEQ_MOTIVO), no dicionário de dados EEQ, para definir o motivo da baixa do financeiro para a parcela de cambio no no modulo Easy SiscoServ Control (SIGAESS)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function USTQCOUU(o)
*-------------------------*
   
	o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"   ,"X3_TITSPA"   ,"X3_TITENG"   ,"X3_DESCRIC"             ,"X3_DESCSPA"             ,"X3_DESCENG"             ,"X3_PICTURE","X3_VALID"               ,"X3_USADO"    ,"X3_RELACAO"      ,"X3_F3" ,"X3_NIVEL","X3_RESERV" ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                                     ,"X3_CBOXSPA"                              ,"X3_CBOXENG"                             ,"X3_PICTVAR","X3_WHEN"           	  ,"X3_INIBRW"	 ,"X3_GRPSXG","X3_FOLDER","X3_PYME"	,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
	
	o:TableData('SX3'  ,{'EEQ'       ,'96'      ,'EEQ_MOTIVO','C'      ,10          ,            ,'Motivo Baixa','Motivo Baixa','Motivo Baixa','Motivo Baixa do Cambio ','Motivo Baixa do Cambio ','Motivo Baixa do Cambio ',            ,                         ,TODOS_MODULOS,'"NORMAL"'         ,        ,          ,            ,          ,            ,           ,'N'        ,'A'        ,'R'         ,            ,            ,''                                            ,                                          ,                                         ,            ,                       ,              ,           ,'1'        ,          ,            ,           ,           ,            ,           ,         })	     
	o:TableData('HELP' ,{'EEQ_MOTIVO','Indica o motivo da baixa do cambio.',''})
   
Return