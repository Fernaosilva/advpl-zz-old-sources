/*
Funcao      : UITIAUQ3
Parametros  : 
Retorno     : Nenhum
Objetivos   : Criação de campo na Tabela SWB (WB_DESCO) - Itens de Câmbio
Autor       : Lucas Raminelli - LRS
Data/Hora   : 25/02/2014 - 08:30HRS
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UITIAUQ3(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UITIAUQ3(o)}} }
   oUpd:cTitulo    := "Criação de campo na Tabela SWB (WB_DESCO) - Itens de Câmbio, (WB_VLIQ) - Valor Liquido."
   oUpd:cDescricao := "Este Update implementa novo campo na tabela SWB (WB_DESCO,WB_VLIQ), adicionando o campo de desconto nos itens de câmbio, e valor total liquido"
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf                                                                                  		
Return .T.

*-------------------------*
Static Function UITIAUQ3(o)
*-------------------------*
                                                                                                                                                                                                                      
//LRS - 25/02/2014 - Update WB_DESCO,WB_VLIQ                                                        	
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"    ,"X3_TITSPA","X3_TITENG" ,"X3_DESCRIC"                            ,"X3_DESCSPA","X3_DESCENG","X3_PICTURE"			 ,"X3_VALID","X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV" ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData  ("SX3",{"SWB"       ,"71"      ,"WB_DESCO"  ,"N"      ,15          ,2           ,"Desconto"     ,"" 		,			 ,"Desconto no valor da parcela de câmbio","" 		   ,""          ,"@E 999,999,999,999.99" ,""        ,TODOS_MODULOS ,""          ,""     ,1         ,""          ,""        ,""          ,"U"        ,"S"        ,"A"        ,"R"         ,""          ,""          ,""	     ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,         ,            ,           ,           ,"N"         ,"N"        ,         })
   o:TableData  ("SX3",{"SWB"       ,"72"      ,"WB_VLIQ"   ,"N"      ,15          ,2           ,"Valor Liqui." ,"" 		,			 ,"Valor Liquido"                         ,"" 	       ,""          ,"@E 999,999,999,999.99" ,""        ,TODOS_MODULOS ,""          ,""     ,1         ,""          ,""        ,""          ,"U"        ,"S"        ,"V"        ,"R"         ,""          ,""          ,""	     ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,         ,            ,           ,           ,"N"         ,"N"        ,         })

   Aadd(o:aHelpProb,{"WB_VLIQ" ,{"Valor liquido do câmbio."}}) 
   Aadd(o:aHelpProb,{"WB_DESCO",{"Desconto no valor da parcela, nos itens de câmbio"}})  
//LRS - Fim Update                                                                                                                                                                                                                                                                                                                                                                                         
  
    
Return 