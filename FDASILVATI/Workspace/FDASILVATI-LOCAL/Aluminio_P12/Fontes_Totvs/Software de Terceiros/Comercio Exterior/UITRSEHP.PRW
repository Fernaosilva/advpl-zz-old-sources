/*
Funcao      : UITRSEHP
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Nilson César
Data/Hora   : 06/03/2015
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UITRSEHP(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITRSEHP(o)}} }
   oUpd:cTitulo   := "Criação dos campos de gravação dos valores de IPI e ICMS da Nota de Transferência para o Custo realizado"
   oUpd:cDescricao:= "Este update tem por objetivo criar na base de dados os campos gravação dos valores de IPI e ICMS da Nota de Transferência para o Custo realizado "+;
                     "para que seja disponibilizado no relatório de custos os valores correspondentes à transferência de posse em cenário onde a utilização da rotina "+;
                     "seja feita por cliente adquirente da mercadoria."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITRSEHP(o)
*-------------------------*
 
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"   ,"X3_TITSPA"   ,"X3_TITENG"   ,"X3_DESCRIC"                 ,"X3_DESCSPA"                   ,"X3_DESCENG"                ,"X3_PICTURE"             ,"X3_VALID","X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EI2"       ,          ,"EI2_VIPINT","N"      ,15          ,2           ,"Vlr.IPI.NFT" ,"Vlr.IPI.NFT" ,"Vlr.IPI.NFT" , "Valor do IPI na NF Transf" ,"Valor do IPI na NF Transf"    ,"Valor do IPI na NF Transf" , "@E 999,999,999,999.99" ,""        ,TODOS_MODULOS ,""          ,""     ,1         ,TAM+DEC+USO    ,""        ,""          ,""         ,"N"        ,"V"        ,"R"          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EI2"       ,          ,"EI2_VICMNT","N"      ,15          ,2           ,"Vlr.ICMS.NFT","Vlr.ICMS.NFT","Vlr.ICMS.NFT", "Vlr. do ICMS na NF Transf" ,"Vlr. do ICMS na NF Transf"    ,"Vlr. do ICMS na NF Transf" , "@E 999,999,999,999.99" ,""        ,TODOS_MODULOS ,""          ,""     ,1         ,TAM+DEC+USO    ,""        ,""          ,""         ,"N"        ,"V"        ,"R"          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   
   Aadd(o:aHelpProb,{"EI2_VIPINT" ,{"Vlr.IPI.NFT"}}) 
   Aadd(o:aHelpSol ,{"EI2_VIPINT" ,{"Este campo demostra o valor do imposto de IPI da Nota Fiscal de Transferência quando o custo realizado é obtido sobre os valores de uma ou mais notas fiscais de transferência de posse."}})
   
   Aadd(o:aHelpProb,{"EI2_VICMNT" ,{"Vlr.ICMS.NFT"}}) 
   Aadd(o:aHelpSol ,{"EI2_VICMNT" ,{"Este campo demostra o valor do imposto de ICMS da Nota Fiscal de Transferência quando o custo realizado é obtido sobre os valores de uma ou mais notas fiscais de transferência de posse."}})   
   
   
Return 