#Include 'Protheus.ch'
#Define ENTER CHR(13)+CHR(10)
/*
Funcao      : UITRGWLV
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 21/05/2015 :: 11:54
*/
*----------------------*
User Function UITRGWLV(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITRGWLV(o)}} }
   oUpd:cTitulo    := "Importação por conta e Ordem - Informações de Despesas base de IPI e ICMS na nota de transferência de posse"
   oUpd:cDescricao := "Este update tem por objetivo atualizar a base de dados com a criação de campos e parâmetros na rotina de "+;
                      "nota fiscal de transferência (EICCO100) - processo de importação por conta e ordem de terceiros do módulo "+;
                      "SIGAEIC - de modo a permitir ao usuário definir quais despesas são base de IPI e ICMS na Nota de Transferência "+;
                      "e apresentar na rotina, através de parametrização, os valores apurados destas despesas."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITRGWLV(o)
*-------------------------*
  
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                       ,"X6_DSCSPA"                                        ,"X6_DSCENG"                                        ,"X6_DESC1"                                   ,"X6_DSCSPA1"                                 ,"X6_DSCENG1"                                 ,"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EIC0058" ,"L"      ,"Sistema considera apenas as despesas base de ICMS","Sistema considera apenas as despesas base de ICMS","Sistema considera apenas as despesas base de ICMS","para o calculo de ICMS na NF Transferencia.","para o calculo de ICMS na NF Transferencia.","para o calculo de ICMS na NF Transferencia.",""        ,""          ,""          ,".F."       ,".F."       ,".F."       ,"S"        ,"S"      })
 
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"     ,"X3_DESCRIC"                 ,"X3_DESCSPA"                 ,"X3_DESCENG"                 ,"X3_PICTURE"           ,"X3_VALID" ,"X3_USADO"     ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"          ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"     ,"X3_CBOXSPA"  ,"X3_CBOXENG"  ,"X3_PICTVAR","X3_WHEN" ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SYB"       ,"66"      ,"YB_BIPINFT","C"      ,1           ,0           ,"Base IPI NFT" ,"Base IPI NFT" ,"Base IPI NFT"  ,"Desp Base de IPI para NFT"  ,"Desp Base de IPI para NFT"  ,"Desp Base de IPI para NFT"  ,""                     ,""         ,TODOS_MODULOS  ,""          ,""     ,0         ,ORDEM+USO            ,""        ,""          ,""         ,"S"        ,"A"        ,"R"         ,""          ,""          ,"1=Sim;2=Nao" ,"1=Sim;2=Nao" ,"1=Sim;2=Nao" ,""          ,""        ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EIW"       ,"29"      ,"EIW_DBSIPI","N"      ,15          ,2           ,"Des.Bas IPI"  ,"Des.Bas IPI"  ,"Des.Bas IPI"   ,"Despesas base de IPI NFT"   ,"Despesas base de IPI NFT"   ,"Despesas base de IPI NFT"   ,"@E 999,999,999,999.99",""         ,TODOS_MODULOS  ,""          ,""     ,0         ,TAM+DEC+ORDEM+USO    ,""        ,""          ,""         ,"N"        ,"V"        ,"R"         ,""          ,""          ,""            ,""            ,""            ,""          ,""        ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EIW"       ,"30"      ,"EIW_DBSICM","N"      ,15          ,2           ,"Des.Bas ICMS" ,"Base IPI NFT" ,"Base IPI NFT"  ,"Despesas base de ICMS NFT"  ,"Despesas base de ICMS NFT"  ,"Despesas base de ICMS NFT"  ,"@E 999,999,999,999.99",""         ,TODOS_MODULOS  ,""          ,""     ,0         ,TAM+DEC+ORDEM+USO    ,""        ,""          ,""         ,"N"        ,"V"        ,"R"         ,""          ,""          ,""            ,""            ,""            ,""          ,""        ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
     
   o:TableStruct("HELP" ,{"NOME"      ,"PROBLEMA"                                                                                                                                     ,"SOLUCAO"})
   o:TableData(  "HELP" ,{"YB_BIPINFT","Define se a despesa é base de IPI para a Nota Fiscal de Transferência de posse em processos de importação por conta e ordem de terceiros"     ,""       }) //614577
   o:TableData(  "HELP" ,{"EIW_DBSIPI","Apresenta o valor das despesas base de IPI na Nota de Transferência rateado para o item da nota."                                             ,""       }) //614577
   o:TableData(  "HELP" ,{"EIW_DBSICM","Apresenta o valor das despesas base de ICMS na Nota de Transferência rateado para o item da nota."                                            ,""       }) //614577
   
Return NIL