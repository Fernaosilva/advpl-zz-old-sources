/*
Funcao      : UECADMVC
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Clayton Reis Fernandes
Data/Hora   : 08/04/2011 - 15:45                
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UECADMVC(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o| UECADMVC(o)}} }
   oUpd:cTitulo    := "Adaptação de cadastros do SIGAEEC para o padrão MVC"
   oUpd:cDescricao := "Este Update implementa melhoria nas seguintes rotinas: Agencia Secex (EECAS150); Cotação de Bolsa (EECAT150); Cotação de Moedas (EECAT140); Despesas (EECAF400); Divisão Produtos (AT145DIV); Enquadramento (EECAS100); Fundamento Legal (EECAS160); Incoterms (EECAS135); Modalidade Pgto (EECAS101); Naladi N N C A (AS145NCC); Naladi SH (AS145NSH); Normas (EECAT180); Portos/Aeroportos (EECAT160); U R F´s (EECAS140); Eventos Contabeis (ECOA002); Atividades/Doctos (EECAA100); que consiste na inclusão do parâmetro MV_AVG0203 com objetivo de ganho de performance, padronização de interface e maior aderência aos novos padrões de desenvolvimento MVC - (Model View Controler) ."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UECADMVC(o)
*-------------------------*
   o:TableStruct("SX3",{"X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"           ,"X3_DESCRIC"  ,"X3_DESCSPA"   ,"X3_DESCENG"    ,"X3_PICTURE" ,"X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})     //o:TableStruct(cTable,aTableStruct,nIndex)
   o:TableData("SX3"  ,{             ,           ,"EX7_CODBOL" ,          ,             ,             ,               ,               ,                      ,              ,               ,                ,             ,            ,            ,                 ,        ,           ,                ,           ,             ,            ,            ,            ,            ,             ,            ,          ,               ,               ,             ,"INCLUI"  ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })

      
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                                      ,"X6_DSCSPA"   ,"X6_DSCENG"  ,"X6_DESC1"      ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME","X6_VALID","X6_INIT","X6_DEFPOR","X6_DEFSPA","X6_DEFENG"})     //o:TableStruct(cTable,aTableStruct,nIndex)
   o:TableData("SX6"  ,{"  "       ,"MV_AVG0203" ,"N"       ,"Parametro que habilita se o programa está adaptado"              ,""            ,""           ," ao padrão MVC",""           ,""           ,""          ,""           ,""           ,"1"          ,""           ,""           ,""          ,"N"      ,""        ,""       ,""         ,""         ,""         }) //o:TableData(cTable,aDados)

   o:TableStruct("SXB",{"XB_ALIAS" ,"XB_TIPO" ,"XB_SEQ" ,"XB_COLUNA" ,"XB_CONTEM"                 },1)     //o:TableStruct(cTable,aTableStruct,nIndex)
   o:TableData("SXB"  ,{ "EYD"     , "6"      ,"01"     ,"01"        ,"SX5->X5_TABELA=='YD'"      })
  
   
                         //  X9_DOM  ,X9_IDENT    ,X9_CDOM ,X9_EXPDOM       ,X9_EXPCDOM    ,X9_PROPRI     ,"X9_LIGDOM"   ,"X9_LIGCDOM"  ,X9_CONDSQL       ,X9_USEFIL  ,X9_ENABLE    ,X9_VINFIL    ,X9_CHVFOR
   aAdd(o:aDel,{"SX9"     ,{ "SYE"   ,"001"       ,"SW9"   ,"YE_MOEDA"      ,"W9_MOE_FOB"  ,"S"           ,1             ,"N"           ,""               ,""         ,"S"          ,2            ,2          }})
   aAdd(o:aDel,{"SX9"     ,{ "SYE"   ,"002"       ,"SW6"   ,"YE_MOEDA"      ,"W6_FREMOED"  ,"S"           ,1             ,"N"           ,""               ,""         ,"S"          ,2            ,2          }})
   aAdd(o:aDel,{"SX9"     ,{ "SYE"   ,"003"       ,"SW6"   ,"YE_MOEDA"      ,"W6_SEGMOED"  ,"S"           ,1             ,"N"           ,""               ,""         ,"S"          ,2            ,2          }})
   aAdd(o:aDel,{"SX9"     ,{ "SYE"   ,"004"       ,"SW2"   ,"YE_MOEDA"      ,"W2_MOEDA"    ,"S"           ,1             ,"N"           ,""               ,""         ,"S"          ,2            ,2          }})
      
Return NIL