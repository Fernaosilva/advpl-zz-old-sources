#Include 'Protheus.ch'
/*
Funcao      : UITICN53 
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 13/12/2013 - 07:18
*/
*----------------------*
User Function UITICN53(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITICN53(o)}} }
   oUpd:cTitulo     := "Criação dos Campos de Majoração PIS e COFINS e Alíquotas PIS e COFINS na Tabela EIW."
   oUpd:cDescricao  := "Criação dos campos de Majoração PIS/COFINS e Alíquotas PIS/COFINS na tabela EIW para a rotina de 'Nota de Transferencia' (EICCO100) "+;
                         "para que o sistema efetue a gravação destes valores durante a geração de Nota Fiscal de Transferencia (NFT)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITICN53(o)
*-------------------------*
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"    ,"X3_TITSPA"   ,"X3_TITENG"   ,"X3_DESCRIC"          ,"X3_DESCSPA"        ,"X3_DESCENG"           ,"X3_PICTURE"    ,"X3_VALID"  ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EIW"        ,"29"       ,"EIW_ALCOFM","N"       ,6            ,2       ,"% M. COFINS"  ,"% M. COFINS" ,"% M. COFINS" ,"% Majorado Cofins"   ,"% Majorado Cofins"  ,"% Majorado Cofins"   ,"@E 999.99"     ,"Positivo()",TODOS_MODULOS ,""          ,""       ,0          ,TAM+DEC    ,""          ,""           ,""           ,"N"         ,""          ,""           ,""            ,""           ,""        ,""           ,""            ,""           ,""        ,""          ,""           ,"1"         ,""        ,              ,             ,            ,              ,             ,         })
   o:TableData("SX3"  ,{"EIW"        ,"30"       ,"EIW_VLCOFM","N"       ,9            ,2       ,"Vl. M.COFINS" ,"Vl. M.COFINS","Vl. M.COFINS","Vl. Majorado Cofins" ,"Vl. Majorado Cofins","Vl. Majorado Cofins" ,"@E 999,999.99" ,"Positivo()",TODOS_MODULOS ,""          ,""       ,0          ,TAM+DEC    ,""          ,""           ,""           ,"N"         ,""          ,""           ,""            ,""           ,""        ,""           ,""            ,""           ,""        ,""          ,""           ,"1"         ,""        ,              ,             ,            ,              ,             ,         })
   o:TableData("SX3"  ,{"EIW"        ,"31"       ,"EIW_ALPISM","N"       ,6            ,2       ,"% M. PIS"     ,"% M. PIS"    ,"% M. PIS"    ,"% Majorado PIS"      ,"% Majorado PIS"     ,"% Majorado PIS"      ,"@E 999.99"     ,"Positivo()",TODOS_MODULOS ,""          ,""       ,0          ,TAM+DEC    ,""          ,""           ,""           ,"N"         ,""          ,""           ,""            ,""           ,""        ,""           ,""            ,""           ,""        ,""          ,""           ,"1"         ,""        ,              ,             ,            ,              ,             ,         })
   o:TableData("SX3"  ,{"EIW"        ,"32"       ,"EIW_VLPISM","N"       ,9            ,2       ,"Vl. M.PIS"    ,"Vl. M.PIS"   ,"Vl. M.PIS"   ,"Vl. Majorado PIS"    ,"Vl. Majorado PIS"   ,"Vl. Majorado PIS"    ,"@E 999,999.99" ,"Positivo()",TODOS_MODULOS ,""          ,""       ,0          ,TAM+DEC    ,""          ,""           ,""           ,"N"         ,""          ,""           ,""            ,""           ,""        ,""           ,""            ,""           ,""        ,""          ,""           ,"1"         ,""        ,              ,             ,            ,              ,             ,         })
   o:TableData("SX3"  ,{"EIW"        ,"34"       ,"EIW_PERPIS","N"       ,6            ,2       ,"% PIS"        ,"% PIS"       ,"% PIS"       ,"% PIS"               ,"% PIS"              ,"% PIS"               ,"@E 999.99"     ,"Positivo()",TODOS_MODULOS ,""          ,""       ,0          ,TAM+DEC    ,""          ,""           ,""           ,"N"         ,""          ,""           ,""            ,""           ,""        ,""           ,""            ,""           ,""        ,""          ,""           ,"1"         ,""        ,              ,             ,            ,              ,             ,         }) //MCF - 09/02/2015 - Alíquota PIS/COFINS
   o:TableData("SX3"  ,{"EIW"        ,"35"       ,"EIW_PERCOF","N"       ,6            ,2       ,"% COFINS"     ,"% COFINS"    ,"% COFINS"    ,"% COFINS"            ,"% COFINS"           ,"% COFINS"            ,"@E 999.99"     ,"Positivo()",TODOS_MODULOS ,""          ,""       ,0          ,TAM+DEC    ,""          ,""           ,""           ,"N"         ,""          ,""           ,""            ,""           ,""        ,""           ,""            ,""           ,""        ,""          ,""           ,"1"         ,""        ,              ,             ,            ,              ,             ,         })	
	
   o:TableStruct("HELP" ,{"NOME"      ,"PROBLEMA"                           ,"SOLUCAO"})
   o:TableData("HELP"   ,{"EIW_ALCOFM","Percentual de Majoração de COFINS"  ,""       })
   o:TableData("HELP"   ,{"EIW_VLCOFM","Valor Majorado de COFINS"           ,""       })
   o:TableData("HELP"   ,{"EIW_ALPISM","Percentual de Majoração de PIS"     ,""       })
   o:TableData("HELP"   ,{"EIW_VLPISM","Valor Majorado de PIS"              ,""       })
   o:TableData("HELP"   ,{"EIW_PERPIS","Percentual de PIS"                  ,""       })
   o:TableData("HELP"   ,{"EIW_PERCOF","Percentual de COFINS"               ,""       })
   
Return NIL
