/*
Funcao      : UITEKBKL
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Flavio D. Ricardo
Data/Hora   : 18/01/2012
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UITEKBKL(o)//Nao retire o parametro. No lugar de M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO) e no lugar de xxxxxx = Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o| UITEKBKL(o)}} }
   oUpd:cTitulo    := "Correções preventivas para a versão M11.5"
   oUpd:cDescricao := "Este Update faz correções no módulo Easy Import Control(SIGAEIC) nas rotinas Manutenção P.L.I (EICGI400), Manutenção Desembaraço (EICDI502), Receb. Importação(EICDI154), Invoice Antecipada(EICEV100) e Manutenção FFC(EICLO100) da versão M11.5, com o objetivo de prevenção há erros futuros."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITEKBKL(o)
*-------------------------*
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO"  ,"X3_USADO","X3_BROWSE"},2)
   o:TableData("SX3"  ,{"SW4"       ,"W4_ID"     ,NAO_USADO ,"N"        })
   o:TableData("SX3"  ,{"SW6"       ,"W6_ID_EMB" ,NAO_USADO ,"N"        })  
   o:TableData("SX3"  ,{"SW6"       ,"W6_ID_ENC" ,NAO_USADO ,"N"        })
   o:TableData("SX3"  ,{"SW6"       ,"W6_ID_PRV" ,NAO_USADO ,"N"        })
   o:TableData("SX3"  ,{"SW6"       ,"W6_ID_ENCE",NAO_USADO ,"N"        })
   o:TableData("SX3"  ,{"EIC"       ,"EIC_ID"    ,NAO_USADO ,"N"        }) 
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO"  ,"X3_TAMANHO"},2)
   o:TableData("SX3"  ,{"SW6"       ,"W6_NF_COMP",9})
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO"  ,"X3_WHEN"},2)
   o:TableData("SX3"  ,{"EW4"       ,"EW4_FOBTOT",".F."    })
   o:TableData("SX3"  ,{"EW4"       ,"EW4_TOTINV",".F."    })
   o:TableData("SX3"  ,{"EW4"       ,"EW4_AGENTN",".F."    })   
   o:TableData("SX3"  ,{"EW4"       ,"EW4_U_OK_A",".F."    })  
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO"  ,"X3_TRIGGER"},2)
   o:TableData("SX3"  ,{"EW4"       ,"EW4_AGENTE","S"    })  
 
   o:TableStruct("SX7",{"X7_CAMPO"  , "X7_SEQUENC", "X7_REGRA"     , "X7_CDOMIN" , "X7_TIPO", "X7_SEEK", "X7_ALIAS", "X7_ORDEM", "X7_CHAVE" , "X7_CONDIC"                              ,"X7_PROPRI"},1)
   o:TableData("SX7"  ,{"EW4_AGENTE", "001"       , "SY4->Y4_NOME" , "EW4_AGENTN", "P"      , "N"      , ""        , 0         , ""         , ""                                       , "S"})   
      
   //Alterando parâmetro
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                      ,"X6_DSCSPA"                                         ,"X6_DSCENG"                                     ,"X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME","X6_VALID", "X6_INIT", "X6_DEFPOR", "X6_DEFSPA", "X6_DEFENG"},1)
   o:TableData("SX6"  ,{"  "       ,"MV_NR_ISUF" ,"N"      ,"Define se ha quebra de LI para processo Suframa.","Define si hay division de LI para proceso SUFRAMA.","Determine if there is a LI skip for Sulframa"  ,          ,            ,"process."  ,""        ,""          ,""          ,"78"        ,            ,            ,"S"        ,"N"      ,""        , ""       , ""        , ""         , ""         })
             
   //Alterando perguntas
   o:TableStruct("SX1",{"X1_GRUPO"  ,"X1_ORDEM"  ,"X1_VALID"})
   o:TableData("SX1"  ,{"EIC330"    ,"04"        ,"TR330ValData(mv_par03, mv_par04)"})
      
   o:TableStruct("SX1",{"X1_GRUPO"  ,"X1_ORDEM"  ,"X1_F3"})
   o:TableData("SX1"  ,{"EIC350"    ,"10"        ,"SYW"  })
   
   o:TableStruct("SX1" ,{"X1_GRUPO" ,"X1_ORDEM" })
   o:DelTableData("SX1",{"EIC350"   ,"11"       })
   
   o:TableStruct("HELP" ,{"NOME"      ,"PROBLEMA"                       ,"SOLUCAO"                 })
   o:TableData("HELP"   ,{"AVG0005380","Código da Loja não cadastrado." ,"Entre com a loja válida."}) 
     
Return 