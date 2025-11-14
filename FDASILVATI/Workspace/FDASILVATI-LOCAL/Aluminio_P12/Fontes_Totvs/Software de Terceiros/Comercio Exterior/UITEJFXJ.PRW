/*
Funcao      : UITEJFXJ
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Flavio D. Ricardo
Data/Hora   : 18/01/2012
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UITEJFXJ(o)//Nao retire o parametro. No lugar de M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO) e no lugar de xxxxxx = Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o| UITEJFXJ(o)}} }
   oUpd:cTitulo    := "Correção na Integração do PO com o Pedido de Compra"
   oUpd:cDescricao := "Este Update implementa uma correção no módulo Easy Import Control(SIGAEIC) na rotina do Purchase Order(EICPO400) que ao vincular duas Solicitações de Importação com produtos em comum a um Purchase Order, será possível gerar o pedido de compras no módulo de Compras(SIGACOM)." 
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITEJFXJ(o)
*-------------------------*
   
   //Cadastro de Armador
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO"  ,"X3_CBOX"},2)
   o:TableData("SX3"  ,{"EWU"       ,"EWU_COBRAN","1=Normal;2=Retroativa"}) 
   
   //Cadastro de Portos/Aeroportos
   o:TableStruct("SY9",{"Y9_FILIAL"     ,"Y9_COD","Y9_DESCR" ,"Y9_CIDADE"},1)
   o:TableData("SY9"  ,{"xFilial('SY9')","97012" ,"JOINVILLE","JOINVILLE"}) 
   
   //Menu estava duplicado, por isso o motivo da exclusão de todos e a inclusão novamente.
   //Estrutura padrao:    MODULO   ,FUNÇÃO   ,CAMINHO                   ,FUNÇÃO SUPERIOR, TITULO PORT.       ,TITULO ESP.        ,TITULO ENG.          ,TIPO,TABELAS      ,ACCESS      ,OWNER
   o:DelTableData("MENU",{"SIGAEIC","EICA300",{"Atualizações","Tabelas"},               ,{"Ipi de Pauta"     ,"Ipi de Pauta"     ,"Settled Ipi"       },"1" ,{"SWX","SWZ"},"xxxxxxxxxx","0"  })
   o:DelTableData("MENU",{"SIGAEIC","ECOA002",{"Atualizações","Tabelas"},               ,{"Eventos Contabeis","Eventos Contables","Accounting Events" },"1" ,{"EC6"}      ,"xxxxxxxxxx","31" })
   o:DelTableData("MENU",{"SIGAEIC","EICA300",{"Atualizações","Tabelas"},               ,{"Ipi de Pauta"     ,"Ipi de Pauta"     ,"Settled Ipi"       },"1" ,{"SWX","SWZ"},"xxxxxxxxxx","0"  })
   o:DelTableData("MENU",{"SIGAEIC","ECOA002",{"Atualizações","Tabelas"},               ,{"Eventos Contabeis","Eventos Contables","Accounting Events" },"1" ,{"EC6"}      ,"xxxxxxxxxx","31" })
     
   o:TableData("MENU",{"SIGAEIC","EICA300",{"Atualizações","Tabelas"},"EECAC175"     ,{"Ipi de Pauta"     ,"Ipi de Pauta"     ,"Settled Ipi"       },"1" ,{"SWX","SWZ"},"xxxxxxxxxx","0"  })
   o:TableData("MENU",{"SIGAEIC","ECOA002",{"Atualizações","Tabelas"},"EICA300"      ,{"Eventos Contabeis","Eventos Contables","Accounting Events" },"1" ,{"EC6"}      ,"xxxxxxxxxx","31" })   
  
   //Campos do Workflow
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO"  ,"X3_USADO","X3_BROWSE"},2)
   o:TableData("SX3"  ,{"SW0"       ,"W0_ID"     ,NAO_USADO ,"N"        })   
   o:TableData("SX3"  ,{"SW2"       ,"W2_ID_ANU" ,NAO_USADO ,"N"        })
   o:TableData("SX3"  ,{"SW2"       ,"W2_ID_PRV" ,NAO_USADO ,"N"        })   
   
   //Alterando X3_VALID
   o:TableStruct("SX3",{"X3_CAMPO","X3_VALID"},2)
   o:TableData("SX3"  ,{"W2_FORN"  ,"ExistCpo('SA2', M->W2_FORN+If(Empty(EicRetLoja('M', 'W2_FORLOJ')),'',M->W2_FORLOJ)) .And. PO420VAL('W2_FORN')"}) 
 
   //Alterando consulta padrão                                                                                                                  
   o:TableStruct("SXB",{"XB_ALIAS", "XB_TIPO", "XB_SEQ", "XB_COLUNA", "XB_DESCRI"    , "XB_DESCSPA"    , "XB_DESCENG"    , "XB_CONTEM"           ,"XB_WCONTEM"},1)
   o:TableData("SXB"  ,{"E92"     , "4"      , "01"    , "01"       , "Código"       , "Codigo"        , "Code"          , "A2_COD"              ,""          })
   o:TableData("SXB"  ,{"E92"     , "4"      , "01"    , "02"       , "Loja"         , "Tienda"        , "Unit"          , "A2_LOJA"             ,""          })
   o:TableData("SXB"  ,{"E92"     , "4"      , "01"    , "03"       , "Identificacao", "Identificacion", "Identification", "A2_ID_FBFN"          ,""          })
   o:TableData("SXB"  ,{"E92"     , "4"      , "01"    , "04"       , "Nome"         , "Nombre"        , "Name"          , "Substr(A2_NOME,1,30)",""          })
   o:TableData("SXB"  ,{"E92"     , "4"      , "02"    , "01"       , "Código"       , "Codigo"        , "Code"          , "A2_COD"              ,""          })
   o:TableData("SXB"  ,{"E92"     , "4"      , "02"    , "02"       , "Loja"         , "Tienda"        , "Unit"          , "A2_LOJA"             ,""          })
   o:TableData("SXB"  ,{"E92"     , "4"      , "02"    , "03"       , "Nome"         , "Nombre"        , "Name"          , "Substr(A2_NOME,1,30)",""          })
   o:TableData("SXB"  ,{"E92"     , "4"      , "02"    , "04"       , "Identificacao", "Identificacion", "Identification", "A2_ID_FBFN"          ,""          })
   o:TableData("SXB"  ,{"E92"     , "4"      , "03"    , "01"       , "Identificacao", "Identificacion", "Identification", "A2_ID_FBFN"          ,""          })
   o:TableData("SXB"  ,{"E92"     , "4"      , "03"    , "02"       , "Nome"         , "Nombre"        , "Name"          , "Substr(A2_NOME,1,30)",""          })
   o:TableData("SXB"  ,{"E92"     , "4"      , "03"    , "03"       , "Código"       , "Codigo"        , "Code"          , "A2_COD"              ,""          })
   o:TableData("SXB"  ,{"E92"     , "4"      , "03"    , "04"       , "Loja"         , "Tienda"        , "Unit"          , "A2_LOJA"             ,""          })
   o:TableData("SXB"  ,{"E92"     , "5"      , "01"    , ""         , ""             ,""               , ""              , "SA2->A2_COD"         ,""          })
   o:TableData("SXB"  ,{"E92"     , "5"      , "02"    , ""         , ""             ,""               , ""              , "SA2->A2_LOJA"        ,""          })
   
   //Gatilhos
   o:TableStruct("SX7",{"X7_CAMPO"  , "X7_SEQUENC", "X7_REGRA"                                            , "X7_CDOMIN" , "X7_TIPO", "X7_SEEK", "X7_ALIAS", "X7_ORDEM", "X7_CHAVE"                                                                         , "X7_CONDIC"                              ,"X7_PROPRI"},1)
   o:TableData("SX7"  ,{"A5_FABR"   , "001"       , "SA2->A2_LOJA"                                        , "A5_FALOJA" , "P"      , "S"      , "SA2"     , 1         , "xFilial('SA2')+M->A5_FABR+If(Empty(EicRetLoja('M', 'A5_FALOJA')),'',M->A5_FALOJA)", "nModulo=17.or.nModulo=30.or.nModulo=31" , "S"})
   o:TableData("SX7"  ,{"A5_FABR"   , "002"       , "SA2->A2_NREDUZ"                                      , "A5_FABRRED", "P"      , "S"      , "SA2"     , 1         , "xFilial('SA2')+M->A5_FABR+If(Empty(EicRetLoja('M', 'A5_FALOJA')),'',M->A5_FALOJA)", "nModulo=17 .Or. nModulo=29"             , "S"})
   o:TableData("SX7"  ,{"W1_FABR"   , "001"       , "SI400Gatilho('W1_FABR')"                             , "W1_FABLOJ" , "P"      , "S"      , "SA2"     , 1         , "XFILIAL('SA2')+M->W1_FABR"                                                        , ""                                       , "S"})
   o:TableData("SX7"  ,{"W1_FABR"   , "002"       , "SA2->A2_NREDUZ"                                      , "W1_FAB_NOM", "P"      , "S"      , "SA2"     , 1         , "XFILIAL('SA2')+M->W1_FABR"                                                        , ""                                       , "S"})
   o:TableData("SX7"  ,{"W1_FORN"   , "001"       , "SI400Gatilho('W1_FORN')"                             , "W1_FORLOJ" , "P"      , "S"      , "SA2"     , 1         , "XFILIAL('SA2')+M->W1_FORN"                                                        , ""                                       , "S"})
   o:TableData("SX7"  ,{"W1_FORN"   , "002"       , "SA2->A2_NREDUZ"                                      , "W1_FOR_NOM", "P"      , "S"      , "SA2"     , 1         , "XFILIAL('SA2')+M->W1_FORN"                                                        , ""                                       , "S"})
   o:TableData("SX7"  ,{"W2__NR_COT", "008"       ,	"M->W2_ORIGEM:=If(Inclui,SYR->YR_ORIGEM,M->W2_ORIGEM)", "W2_ORIGEM" , "P"      , "N"      , ""        , 0         , ""                                                                                 , ""                                       , "S"})
   o:TableData("SX7"  ,{"W2_FORN"   , "001"       , "SA2->A2_LOJA"                                        , "W2_FORLOJ" , "P"      , "S"      , "SA2"     , 1         , 'xFilial()+M->W2_FORN + If(Empty(EicRetLoja("M", "W2_FORLOJ")),"",M->W2_FORLOJ)'   , ""                                       , "S"})
   o:TableData("SX7"  ,{"W2_FORN"   , "002"       , "SA2->A2_NREDUZ"                                      , "W2_FORNDES", "P"      , "S"      , "SA2"     , 1         , 'xFilial("SA2")+M->W2_FORN+M->W2_FORLOJ'                                           , ""                                       , "S"})   

   //Alterando gatilhos
   o:TableStruct("SX7",{"X7_CAMPO"  , "X7_SEQUENC", "X7_REGRA"    },1)   
   o:TableData("SX7"  ,{"W3_FABR"   , "001"       , "SA2->A2_LOJA"})
   o:TableData("SX7"  ,{"W2_FORLOJ" , "001"       , "AvField('W2_FORN+W2_FORLOJ','A2_NREDUZ','G')"})
  
   o:TableStruct("SX7" ,{"X7_CAMPO"  , "X7_SEQUENC"},1)   
   o:DelTableData("SX7",{"W3_FABR"   , "002"       })    
   
      
Return 