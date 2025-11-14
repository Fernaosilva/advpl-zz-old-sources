/*
Funcao      : UI080674
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Thiago Rinaldi Pinto 
Data/Hora   : 22/02/2010
Revisao     : Nilson César C. Filho
Obs.        : 04/05/2010 
*/

*----------------------*
User Function UI080674(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI080674(o)}} }
   oUpd:cTitulo    := "Redução das alíquotas de PIS/COFINS "
   oUpd:cDescricao := "Este Update implementa a criação do campos 'Al.Red.PIS?' (EIJ_ARDPIS) e 'Al.Red.COF?' (EIJ_ARDCOF) para definir se serão utilizadas para os cálculos de PIS e COFINS, as alíquotas reduzidas informadas no Regime de Tributação na rotina de Desembaraço. Desta forma, o sistema irá considerar as alíquotas reduzidas mesmo que estas estejam reduzidas a 0."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI080674(o)
*-------------------------*

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"     ,"X3_TITSPA"    ,"X3_TITENG"   ,"X3_DESCRIC"              ,"X3_DESCSPA"             ,"X3_DESCENG"             ,"X3_PICTURE" ,"X3_VALID","X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE","X3_VISUAL" ,"X3_CONTEXT" ,"X3_OBRIGAT","X3_VLDUSER","X3_CBOX"      ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EIJ"       ,"K8"      ,"EIJ_ARDPIS","C"      ,1           ,0           ,"Al.Red.PIS?"   ,"Al.Red.PIS?"  ,"Al.Red.PIS?" ,"Usa Alíquota Red. PIS?"  ,"Usa Alíquota Red. PIS?" ,"Usa Alíquota Red. PIS?" ,"@!"         ,""        ,TODOS_MODULOS ,""          ,""     ,1         ,TAM+DEC+OBRIGAT,""        ,""          ,"S"         ,"N"        ,"A"         ,"R"          ,""          ,""          ,"1=Sim;2=Nao"  ,""          ,""          ,""          ,""       ,""         ,""         ,"7"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EIJ"       ,"K9"      ,"EIJ_ARDCOF","C"      ,1           ,0           ,"Al.Red.COF?"   ,"Al.Red.COF?"  ,"Al.Red.COF?" ,"Usa Alíquota Red. COF?"  ,"Usa Alíquota Red. COF?" ,"Usa Alíquota Red. COF?" ,"@!"         ,""        ,TODOS_MODULOS ,""          ,""     ,1         ,TAM+DEC+OBRIGAT,""        ,""          ,"S"         ,"N"        ,"A"         ,"R"          ,""          ,""          ,"1=Sim;2=Nao"  ,""          ,""          ,""          ,""       ,""         ,""         ,"7"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EIB"       ,"19"      ,"EIB_REDPIS","N"      ,6           ,2           ,"% Red do PIS"  ,"% Red do PIS" ,"% Red do PIS","% Reduçao do PIS"        ,"% Reduçao do PIS"       ,"% Reduçao do PIS"       ,"@E 999.99"  ,""        ,TODOS_MODULOS ,""          ,""     ,1         ,TAM+DEC+OBRIGAT,""        ,""          ,"S"         ,"N"        ,"A"         ,"R"          ,""          ,""          ,""             ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EIB"       ,"20"      ,"EIB_REDCOF","N"      ,6           ,2           ,"% Red do COF"  ,"% Red do COF" ,"% Red do COF","% Reduçao do COF"        ,"% Reduçao do COF"       ,"% Reduçao do COF"       ,"@E 999.99"  ,""        ,TODOS_MODULOS ,""          ,""     ,1         ,TAM+DEC+OBRIGAT,""        ,""          ,"S"         ,"N"        ,"A"         ,"R"          ,""          ,""          ,""             ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,            ,           ,           ,            ,           ,         })       
   
   
   
   Aadd(o:aHelpProb,{"EIB_REDPIS",{"Porcentagem de Reducao do PIS"}}) 
   Aadd(o:aHelpSol ,{"EIB_REDPIS",{"Porcentagem de Reducao do PIS"}})
       
   Aadd(o:aHelpProb,{"EIB_REDCOF",{"Porcentagem de Redução COFINS"}}) 
   Aadd(o:aHelpSol ,{"EIB_REDCOF",{"Porcentagem de Redução COFINS"}})
   
   
Return o:cTexto