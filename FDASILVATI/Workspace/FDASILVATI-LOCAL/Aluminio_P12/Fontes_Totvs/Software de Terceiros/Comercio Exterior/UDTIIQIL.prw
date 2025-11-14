/*
Funcao      : UDTIIQIL
Parametros  : 
Retorno     : Nenhum
Objetivos   : Criação de campos nas tabelas EYJ e EDC
Autor       : Lucas Raminelli - LRS
Data/Hora   : 11/02/2014 - 08:30HRS
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UDTIIQIL(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EDC,{|o|UDTIIQIL(o)}} }
   oUpd:cTitulo    := "Criação de campos nas tabelas EYJ e EDC"
   oUpd:cDescricao := "Este Update implementa novos campos nas tabelas EYJ e EDC, para a nova rotina de contratos dentro do modulo de DrawBack"
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UDTIIQIL(o)
*-------------------------*                                                                                                                                                                                                                       
//LRS - 11/02/2014 - Update EYJ_LEADTI
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"    ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG" ,"X3_DESCRIC"		     ,"X3_DESCSPA" ,"X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData  ("SX3",{"EYJ"       ,"14"      ,"EYJ_LEADTI"  ,"N"      ,3           ,0           ,"Lead Time","" 		   ,			  ,"Lead Time de Producao","" 			 ,""          ,"999"       ,"Positivo()",TODOS_MODULOS ,""          ,""     ,1         ,""             ,""        ,""          ,""         ,"S"        ,""         ,""          ,""          ,""          ,""	      ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,"S"      ,            ,           ,           ,""          ,""         ,         })
   
   Aadd(o:aHelpProb,{"EYJ_LEADTI",{"Lead Time de Produção em Dias"," para a quantidade base da estrutura."}})   
//LRS - Fim Update                                                                                                                                                                                                                                                                                                                                                                                         


//LRS - 11/02/2014 - Update EYJ_ESTSIM
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"    ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG" ,"X3_DESCRIC"	     ,"X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData  ("SX3",{"EYJ"       ,"15"      ,"EYJ_ESTSIM"  ,"C"      ,15          ,0           ,"Similar"  ,"" 		   ,			  ,"Estrutura Similar","" 			,""          ,"@!"        ,""	      ,TODOS_MODULOS ,""          ,""     ,1         ,""         ,""        ,""          ,""         ,"S"        ,""         ,""          ,""          ,""          ,""	      ,""          ,""          ,""          ,".F."    ,""         ,""         ,""         ,"S"      ,            ,           ,           ,""          ,""         ,         })
  
   Aadd(o:aHelpProb,{"EYJ_ESTSIM",{"Estrutura de produto similar."}})
//LRS - Fim Update

   
//LRS - 11/02/2014 - Update EDC_LEADTI
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"    ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG" ,"X3_DESCRIC"		   ,"X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData  ("SX3",{"EDC"       ,"12"      ,"EDC_LEADTI"  ,"N"      ,3           ,0           ,"Lead Time","" 		  ,			   ,"Lead Time de Producao","" 			  ,""          ,"999"       ,"Positivo()",TODOS_MODULOS ,""          ,""     ,1         ,""             ,""        ,""          ,""         ,"S"        ,""         ,""          ,""          ,""          ,""	      ,""          ,""          ,""          ,""       ,""         ,""         ,           ,"S"      ,            ,           ,           ,""          ,""         ,         })
   
   Aadd(o:aHelpProb,{"EDC_LEADTI",{"Lead Time de Produção em Dias"," para a quantidade base da estrutura."}})   
//LRS - Fim Update 


//LRS - 11/02/2014 - Update EYJ_PRODUC
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"    ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG" ,"X3_DESCRIC"		     ,"X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData  ("SX3",{"EYJ"       ,"16"      ,"EYJ_PRODUC"  ,"N"      ,3           ,0           ,"Produção","" 		  ,			     ,"Lead Time de Producao","" 			,""          ,"999"       ,"Positivo()",TODOS_MODULOS ,""          ,""     ,1         ,""             ,""        ,""          ,""         ,"S"        ,""         ,""          ,""          ,""          ,""	     ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,"S"      ,            ,           ,           ,""          ,""         ,         })
   
   Aadd(o:aHelpProb,{"EYJ_PRODUC",{"Lead Time de Produção em Dias"," para a quantidade base da estrutura."}})   
//LRS - Fim Update  


//LRS - 11/02/2014 - Update EDC_PRODUC
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"    ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG" ,"X3_DESCRIC"		   ,"X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData  ("SX3",{"EDC"       ,"13"      ,"EDC_PRODUC"  ,"N"      ,3           ,0           ,"Produção","" 		  ,			   ,"Lead Time de Producao","" 			  ,""          ,"999"       ,"Positivo()",TODOS_MODULOS ,""          ,""     ,1         ,""             ,""        ,""          ,""         ,"S"        ,""         ,""          ,""          ,""          ,""	      ,""          ,""          ,""          ,""       ,""         ,""         ,           ,"S"      ,            ,           ,           ,""          ,""         ,         })
   
   Aadd(o:aHelpProb,{"EDC_PRODUC",{"Lead Time de Produção em Dias"," para a quantidade base da estrutura."}})   
//LRS - Fim Update              
    
Return 