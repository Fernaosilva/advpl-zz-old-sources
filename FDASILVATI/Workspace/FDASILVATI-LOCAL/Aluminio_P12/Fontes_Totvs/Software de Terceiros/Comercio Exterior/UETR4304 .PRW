/*
Funcao      : UETR4304
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Laercio G Souza Jr
Data/Hora   : 16:17:00
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UETR4304(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UETR4304(o)}} }
   oUpd:cTitulo := "Inclusão dos novos campos no dicionario EEQ para baixa de parcelas de cambio"
   oUpd:cDescricao := "Inclusão de novos campos no dicionario EEQ para permitir a baixa de parcelas de cambio onde o recebimento é no exterior em contratos ACC/ACE"
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETR4304(o)
*-------------------------*
   
	o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"   ,"X3_TITSPA"   ,"X3_TITENG"   ,"X3_DESCRIC"             ,"X3_DESCSPA"             ,"X3_DESCENG"             ,"X3_PICTURE","X3_VALID"                  ,"X3_USADO"    ,"X3_RELACAO"      ,"X3_F3" ,"X3_NIVEL","X3_RESERV" ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                                     ,"X3_CBOXSPA"                              ,"X3_CBOXENG"                             ,"X3_PICTVAR","X3_WHEN"           	  ,"X3_INIBRW"	 ,"X3_GRPSXG","X3_FOLDER","X3_PYME"	,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
	o:TableData('SX3'  ,{'EEQ'       ,'85'      ,'EEQ_MODAL' ,'C'      ,1           ,0           ,'Modalidade'  ,'Modalidade'  ,'Modalidade'  ,'Modalidade de pagamento','Modalidade de pagamento','Modalidade de pagamento',            ,                            ,TODOS_MODULOS ,'"1"'             ,        ,          ,            ,          ,            ,           ,'S'        ,           ,'R'         ,            ,            ,'1=Contrato de Câmbio;2=Movimento no Exterior',                                          ,                                         ,            ,                       ,              ,           ,'1'        ,          ,            ,           ,           ,            ,           ,         })
	o:TableData('SX3'  ,{'EEQ'       ,'87'      ,'EEQ_BCOEXT','C'      ,3           ,            ,'Bco. Ext.'   ,'Bco. Ext.'   ,'Bco. Ext.'   ,'Banco no Exterior'      ,'Banco no Exterior'      ,'Banco no Exterior'      ,            ,'AF200Valid()'              ,TODOS_MODULOS ,                  ,'BC6'   ,          ,TAM+DEC     ,          ,            ,           ,'S'        ,'A'        ,'R'         ,            ,            ,                                              ,										   ,										 ,			  ,'AF200W("EEQ_BCOEXT")' ,			  	 ,'007'		 ,'4'		 ,			,			 ,			 ,			 ,			  ,			  ,			})	
	o:TableData('SX3'  ,{'EEQ'       ,'88'      ,'EEQ_AGCEXT','C'      ,5           ,            ,'Age. Ext.'   ,'Age. Ext.'   ,'Age. Ext.'   ,'Agencia no Exterior'    ,'Agencia no Exterior'    ,'Agencia no Exterior'    ,            ,'AF200Valid()'              ,TODOS_MODULOS ,                  ,        ,          ,TAM+DEC     ,          ,            ,           ,'S'        ,'A'        ,            ,            ,            ,										       ,										   ,										 ,			  ,'AF200W("EEQ_AGCEXT")' ,			  	 ,'008'		 ,'4'		 ,			,			 ,			 ,			 ,			  ,			  ,			})	
	o:TableData('SX3'  ,{'EEQ'       ,'89'      ,'EEQ_CNTEXT','C'      ,10          ,            ,'Cont. Ext.'  ,'Cont. Ext.'  ,'Cont. Ext.'  ,'Conta no Exterior'      ,'Conta no Exterior'      ,'Conta no Exterior'      ,            ,'AF200Valid()'              ,TODOS_MODULOS ,                  ,        ,          ,TAM+DEC     ,          ,            ,           ,'S'        ,'A'        ,            ,            ,            ,										       ,										   ,										 ,			  ,'AF200W("EEQ_CNTEXT")' ,			  	 ,'009'		 ,'4'		 ,			,			 ,			 ,			 ,			  ,			  ,			})	
	o:TableData('SX3'  ,{'EEQ'       ,'90'      ,'EEQ_NBCEXT','C'      ,40          ,            ,'Nome Banco'  ,'Nome Banco'  ,'Nome Banco'  ,'Nome do Banco no Ext.'  ,'Nome do Banco no Ext.'  ,'Nome do Banco no Ext.'  ,            ,                            ,TODOS_MODULOS ,'BcoExtRelacao()' ,        ,          ,TAM+DEC     ,          ,            ,           ,'S'        ,'V'        ,'V'         ,            ,            ,										       ,										   ,										 ,			  ,'AF200W("EEQ_NBCEXT")' ,'BcoIniBrw()' ,			 ,'4'		 ,			,			 ,			 ,			 ,		      ,			  ,			})	
	o:TableData('SX3'  ,{'EEQ'       ,'96'      ,'EEQ_MOTIVO','C'      ,3           ,            ,'Motivo Baixa','Motivo Baixa','Motivo Baixa','Motivo Baixa do Cambio ','Motivo Baixa do Cambio ','Motivo Baixa do Cambio ',            ,'AF500ValMot(M->EEQ_MOTIVO)',TODOS_MODULOS,'"NOR"'            ,'MOT'   ,          ,            ,          ,            ,           ,'N'        ,'A'        ,'R'         ,            ,            ,                                              ,                                          ,                                         ,            ,                       ,              ,           ,'1'        ,          ,            ,           ,           ,            ,           ,         })	     

	o:TableData('HELP' ,{'EEQ_MODAL' ,'Indica se a baixa do titulo ocorrerá por contratação de câmbio ou movimentação no exterior.',''})
	o:TableData('HELP' ,{'EEQ_BCOEXT','Banco no exterior.',''})
	o:TableData('HELP' ,{'EEQ_AGCEXT','Agencia no exterior.',''})
	o:TableData('HELP' ,{'EEQ_CNTEXT','Conta no exterior.',''})
	o:TableData('HELP' ,{'EEQ_NBCEXT','Descricao do banco no exterior.',''})
	o:TableData('HELP' ,{'EEQ_MOTIVO','Indica o motivo da baixa do cambio.',''})
   
Return