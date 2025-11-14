/*
Funcao      : UITIGOEJ
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação dos campos W0_CONTR, W2_CONTR, W1_C3_NUM
Autor       : Lucas Raminelli - LRS
Data/Hora   : 20/01/2014 - 14:30HRS
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UITIGOEJ(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UITIGOEJ(o)}} }
   oUpd:cTitulo    := "Criação dos campos W0_CONTR, W2_CONTR, W1_C3_NUM"
   oUpd:cDescricao := "Este Update implementa novos campos e indice no SW0 e SW2, para a nova rotina de contratos dentro do modulo de compra."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITIGOEJ(o)
*-------------------------*
//LRS - 20/01/2014 - Update W0_CONTR INICIO
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG" ,"X3_DESCRIC"				   ,"X3_DESCSPA"                 ,"X3_DESCENG"				    ,"X3_PICTURE","X3_VALID","X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"    ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData  ("SX3",{"SW0"       ,"26"      ,"W0_CONTR"  ,"C"      ,1           ,0           ,"Contrato?","Contrato?","Contrato?" ,"S.I. associado ao contrato" ,"S.I. associado ao contrato" ,"S.I. associado ao contrato"  ,"@!"        ,""        ,TODOS_MODULOS ,"'2'"       ,""     ,1         ,USO            ,""        ,""          ,"U"        ,"N"        ,"V"        ,"R"         ,""          ,""          ,"1=Sim;2=Não","1=Si;2=No" ,"1=Yes;2=No",""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,"N"         ,"N"        ,         })
   
   Aadd(o:aHelpProb,{"W0_CONTR",{"Verifica se a S.I. tem algum contrato vinculado a ela."}})   
//LRS - 20/01/2014 - Update W0_CONTR FIM 


//LRS - 20/01/2014 - Update W2_CONTR INICIO 
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG" ,"X3_DESCRIC"				        ,"X3_DESCSPA"                      ,"X3_DESCENG"				     ,"X3_PICTURE","X3_VALID","X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"    ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData  ("SX3",{"SW2"       ,"B8"      ,"W2_CONTR"  ,"C"      ,1           ,0           ,"Contrato?","Contrato?","Contrato?" ,"Verifica se o P.O. tem contrato" ,"Verifica se o P.O. tem contrato" ,"Verifica se o P.O. tem contrato","@!"        ,""        ,TODOS_MODULOS ,"'2'"       ,""     ,1         ,USO            ,""        ,""          ,"U"        ,"N"        ,"A"        ,"R"         ,""          ,""          ,"1=Sim;2=Não","1=Si;2=No" ,"1=Yes;2=No",""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,"N"         ,"N"        ,         })
   
   Aadd(o:aHelpProb,{"W2_CONTR",{"Verifica se a S.I. tem algum contrato vinculado a ela."}})    
//LRS - 20/01/2014 - Update W2_CONTR FIM    


//LRS - 20/01/2014 - Update W1_C3_NUM INICIO
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"   ,"X3_TITSPA"   ,"X3_TITENG"    ,"X3_DESCRIC"		  ,"X3_DESCSPA"       ,"X3_DESCENG"		   ,"X3_PICTURE","X3_VALID","X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData  ("SX3",{"SW1"       ,"27"      ,"W1_C3_NUM" ,"C"      ,6           ,0           ,"No. Contrato","No. Contrato","No. Contrato" ,"Nro. do Contrato" ,"Nro. do Contrato" ,"Nro. do Contrato"  ,"@!"        ,""        ,TODOS_MODULOS ,""          ,""     ,1         ,USO            ,""        ,""          ,""         ,"N"        ,"V"        ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })
   
   Aadd(o:aHelpProb,{"W1_C3_NUM",{"Nro. do Contrato."}}) 
//LRS - 20/01/2014 - Update W1_C3_NUM FIM    

   
//LRS - 20/01/2014 - INICIO Criação Index SW0   
   o:TableStruct("SIX",{"INDICE","ORDEM" ,"CHAVE"              ,"DESCRICAO"				,"DESCSPA" ,"DESCENG" ,"PROPRI","F3","NICKNAME","SHOWPESQ"})     
   o:TableData  ("SIX",{"SW1"   ,"5"     ,"W1_FILIAL+W1_C3_NUM+W1_POSICAO+Str(W1_SEQ,2,0)","Filial + No. Contrato + Posicao + Seq." ,""		   ,""		  ,"U"	   ,""	,""		   ,"N"	      }) 
   o:TableData  ("SIX",{"SW0"   ,"4"     ,"W0_FILIAL+W0_SOLIC","Filial + Solicitação/Contrato" ,""		   ,""		  ,"U"	   ,""	,""		   ,"S"	      }) 
//LRS - 20/01/2014 - FIM Criação Index SW0   

Return 