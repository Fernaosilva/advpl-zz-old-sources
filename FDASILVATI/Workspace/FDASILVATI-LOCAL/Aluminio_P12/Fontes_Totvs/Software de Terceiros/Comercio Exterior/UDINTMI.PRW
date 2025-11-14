/*
Funcao      : UDINTMI
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : 
Data/Hora   : 
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UDINTMI(o)//Nao retire o parametro. No lugar de M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO) e no lugar de xxxxxx = Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EDC,{|o| UDINTMI(o)}} } 
   oUpd:aDados     := { {|o|AtuSeqSis(o)} }
   oUpd:cTitulo    := "Sequência Siscomex para Mercado Interno"
   oUpd:cDescricao := "Este Update Implementa a alteração na rotina de Manutenção do Ato Concessório (EDCAC400) para permitir que os insumos de importações e insumos de compras nacionais sejam gerados separadamente, tratando os saldos de compras nacionais e importações de maneiras distintas."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UDINTMI(o)
*-------------------------*

   
   //Para cada registro adicionado, sua estrutura é salva com ele, permitindo gravar registros com diferentes estruturas na mesma tabela.

   //////////////////////
   //Criação dos Campos//                                                                                                                    
   //////////////////////  
   //***USADO***
   //Caso seja alterar USADO, seguir regra de no campo X3_USADO usar:
   //TODOS_MODULOS = Todos os modulos.
   //TODOS_AVG     = Modulos EIC, EEC, EDC, EFF, ECO
   //BASICO_AVG    = Modulos EIC, EEC, EDC  
   //EIC_USADO     = EIC
   //EEC_USADO     = EEC
   //EDC_USADO     = EDC
   //NAO_USADO     = Não usado  
   //***RESERVADO*** // inserir os nomes das defines que deseja colocar no reservado, por exemplo NOME+TIPO+TAM+DEC+OBRIGAT
   //NOME
   //TIPO
   //TAM 
   //DEC 
   //ORDEM
   //OBRIGAT
   //USO
   

   
   //Criação dos Indices 
   o:TableStruct("SIX",{ "INDICE","ORDEM" ,"CHAVE"                                                                                                              , "DESCRICAO"                                                                  , "DESCSPA"                                                                , "DESCENG"                                                              ,"PROPRI", "F3", "SHOWPESQ"  })
   o:TableData("SIX"  ,{"ED4"    ,"8"     ,"ED4_FILIAL+ED4_AC+ED4_SEQMI"                                                                                        , "Ato Concess. + Seq. Compra Nacionais"                                       , "Ato Concess. + Seq. Mercado Interno"                                    ,"Ato Concess. + Seq. Mercado Interno"                                   ,"S"     , ""  , "S"         }) 
   //o:TableData("SIX"  ,{"ED5"    ,"4"     ,"ED5_FILIAL+ED5_AC+DTOS(ED5_DT_REG)+ED5_OPCOES+ED5_IM_EX+ED5_SEQMI"                                                , "Ato Concess. + Dt. Registro + Conces. Alt. + Imp/Exp + Seq.Comp.Nac."       , "Ato Concess. + Dt. Registro + Conces. Alt. + Imp/Exp + Seq.Comp.Nac."   ,"Ato Concess. + Dt. Registro + Conces. Alt. + Imp/Exp + Seq.Comp.Nac."  ,"S"     , ""  , "S"         }) 
   o:TableData("SIX"  ,{"ED8"    ,"7"     ,"ED8_FILIAL+ED8_LI_NUM+ED8_DI_NUM+ED8_ADICAO+ED8_AC+ED8_SEQMI"                                                       , "No. PLI/Reg. + No. da DI + No. Adicao + Ato Concess. + Seq.Comp.Nac"        , "No. PLI/Reg. + No. da DI + No. Adicao + Ato Concess. + Seq.Comp.Nac"    ,"No. PLI/Reg. + No. da DI + No. Adicao + Ato Concess. + Seq.Comp.Nac"   ,"S"     , ""  , "S"         }) 
   o:TableData("SIX"  ,{"ED8"    ,"8"     ,"ED8_FILIAL+ED8_AC+ED8_SEQMI"                                                                                        , "Ato Concess. + Seq. Compra Nacionais"                                       , "Ato Concess. + Seq. Compra Nacionais"                                   ,"Ato Concess. + Seq. Compra Nacionais"                                  ,"S"     , ""  , "S"         })    
   o:TableData("SIX"  ,{"EDD"    ,"4"     ,"EDD_FILIAL+EDD_HAWB+EDD_INVOIC+EDD_PO_NUM+EDD_POSICA+EDD_PGI_NU+EDD_AC+EDD_SEQMI+EDD_PREEMB+EDD_PEDIDO+EDD_SEQUEN"  , "Proc. Import + Invoice + Ped. Import. + Linha Import + No. PLI + Ato C"     , "Proc. Import + Invoice + Ped. Import. + Linha Import + No. PLI + Ato C" ,"Proc. Import + Invoice + Ped. Import. + Linha Import + No. PLI + Ato C","S"     , ""  , "S"         })                                                                                
   
   
   //Alteração nos Indices dos saldos dos insumos (ED4)
   o:TableStruct("SIX",{ "INDICE","ORDEM" ,"CHAVE"})
   o:TableData("SIX"  ,{"ED4"    ,"1"     ,"ED4_FILIAL+ED4_PD+ED4_NCM+ED4_ITEM+ED4_CAMB+STR(ED4_PERCPE,5,2)+ED4_UMNCM+ED4_IMPORT"}) 
   o:TableData("SIX"  ,{"ED4"    ,"7"     ,"ED4_FILIAL+ED4_PD+ED4_NCM+ED4_ITEM+ED4_UMNCM+ED4_IMPORT+ED4_CAMB"}) 
   
   
   o:TableStruct("SX2",{"X2_CHAVE","X2_UNICO" })
   o:TableData("SX2"  ,{"ED4"     ,"ED4_FILIAL+ED4_PD+ED4_NCM+ED4_ITEM+ED4_CAMB+STR(ED4_PERCPE,5,2)+ED4_UMNCM+ED4_IMPORT"})

   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"        ,"X3_TITSPA"    ,"X3_TITENG"      ,"X3_DESCRIC"                             ,"X3_DESCSPA"                            ,"X3_DESCENG"                            ,"X3_PICTURE","X3_VALID"                                      ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                                                                                             ,"X3_CBOXSPA"                                                                                            ,"X3_CBOXENG"                                                                                             ,"X3_PICTVAR","X3_WHEN"                ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD"},2)
   o:TableData("SX3"  ,{"ED2"       ,"57"      ,"ED2_SEQMI" ,"C"      ,4           ,0           ,"Seq. Sis. MI"     ,""             ,""               ,"Sequencia siscomex MI"                  ,""                                      ,""                                      , ""         ,""                                              ,NAO_USADO     ,""          ,""     ,0         ,TAM+USO        ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""                                                                                                    ,""                                                                                                      ,""                                                                                                       ,""          ,""                       ,""         ,""         ,""         ,""       ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"ED0"       ,"70"      ,"ED0_MIED4" ,"C"      ,4           ,0           ,"Seq MI ED4"       ,""             ,""               ,"Ultima Sequencia ED4 MI"                ,""                                      ,""                                      , ""         ,""                                              ,NAO_USADO     ,""          ,""     ,0         ,TAM+USO        ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""                                                                                                    ,""                                                                                                      ,""                                                                                                       ,""          ,""                       ,""         ,""         ,""         ,""       ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"ED4"       ,"29"      ,"ED4_SEQMI" ,"C"      ,4           ,0           ,"Seq. Sis. MI"     ,""             ,""               , "Sequencia siscomex MI"                 ,""                                      ,""                                      , ""         ,""                                              ,TODOS_AVG     ,""          ,""     ,0         ,TAM+USO        ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""                                                                                                    ,""                                                                                                      ,""                                                                                                       ,""          ,""                       ,""         ,""         ,""         ,""       ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"ED8"       ,"64"      ,"ED8_SEQMI" ,"C"      ,4           ,0           ,"Seq. Sis. MI"     ,""             ,""               , "Sequencia siscomex MI"                 ,""                                      ,""                                      , ""         ,"CE400VALID('SEQMI')"                           ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+USO        ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""                                                                                                    ,""                                                                                                      ,""                                                                                                       ,""          ,""                       ,""         ,""         ,"4"        ,""       ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDD"       ,"25"      ,"EDD_SEQMI" ,"C"      ,4           ,0           ,"Seq. Sis. MI"     ,""             ,""               , "Sequencia siscomex MI"                 ,""                                      ,""                                      , ""         ,""                                              ,TODOS_AVG     ,""          ,""     ,0         ,TAM+USO        ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""                                                                                                    ,""                                                                                                      ,""                                                                                                       ,""          ,""                       ,""         ,""         ,""         ,""       ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"       ,"45"      ,"EDH_SEQMI" ,"C"      ,4           ,0           ,"Seq. Sis. MI"     ,""             ,""               , "Sequencia siscomex MI"                 ,""                                      ,""                                      , ""         ,""                                              ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+USO        ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""                                                                                                    ,""                                                                                                      ,""                                                                                                       ,""          ,""                       ,""         ,""         ,"2"        ,""       ,            ,           ,           ,            ,           })   
   o:TableData("SX3"  ,{"EDH"       ,"46"      ,"EDH_NF"    ,"C"      ,9           ,0           ,"Nota Fiscal"      ,""             ,""               , "Nota Fiscal de Devolucao"              ,""                                      ,""                                      , ""         ,""                                              ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+USO        ,""        ,""          ,""         ,"S"        ,""         ,""          ,""          ,""          ,""                                                                                                    ,""                                                                                                      ,""                                                                                                       ,""          ,""                       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           })   
   o:TableData("SX3"  ,{"EDH"       ,"47"      ,"EDH_SERIE" ,"C"      ,3           ,0           ,"Serie"            ,""             ,""               , "Serie da NF"                           ,""                                      ,""                                      , ""         ,""                                              ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+USO        ,""        ,""          ,""         ,"S"        ,""         ,""          ,""          ,""          ,""                                                                                                    ,""                                                                                                      ,""                                                                                                       ,""          ,""                       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           })   
   o:TableData("SX3"  ,{"EDH"       ,"48"      ,"EDH_DTNF"  ,"D"      ,8           ,0           ,"Dt NF"            ,""             ,""               , "Data da NF"                            ,""                                      ,""                                      , ""         ,""                                              ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+USO        ,""        ,""          ,""         ,"S"        ,""         ,""          ,""          ,""          ,""                                                                                                    ,""                                                                                                      ,""                                                                                                       ,""          ,""                       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"ED4"       ,"30"      ,"ED4_IMPORT","C"      ,1           ,0           ,"Item Import."     ,""             ,""               , "Item de Importacao"                    ,""                                      ,""                                      , ""         ,""                                              ,TODOS_AVG     ,""          ,""     ,0         ,TAM+USO        ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,"S=Item Importado;N=Item Nacional"                                                                    ,"S=Item Importado;N=Item Nacional"                                                                      ,"S=Item Importado;N=Item Nacional"                                                                       ,""          ,""                       ,""         ,""         ,""         ,""       ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"ED0"       ,"71"      ,"ED0_TIPINS","C"      ,1           ,0           ,"Insumos?"         ,""             ,""               , "Tipo de Insumos "                      ,""                                      ,""                                      , ""         ,"!Vazio() .And. AC400Valid('ED0_TIPINS')"       ,TODOS_AVG     ,"'0'"       ,""     ,0         ,TAM+USO        ,""        ,""          ,""         ,"N"        ,""         ,""          ,"Ç"         ,""          ,"0=Todos Importados;1=Importados e Compras Nacionais;2=Apenas Importados;3=Apenas Compras Nacionais"  ,"0=Todos Importados;1=Importados e Compras Nacionais;2=Apenas Importados; 3=Apenas Compras Nacionais"   ,"0=Todos Importados;1=Importados e Compras Nacionais;2=Apenas Importados; 3=Apenas Compras Nacionais"    ,""          ,"AC400When('ED0_TIPINS')",""         ,""         ,""         ,""       ,            ,           ,           ,            ,           })
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"        ,"X3_TITSPA"    ,"X3_TITENG"      ,"X3_DESCRIC"                             ,"X3_DESCSPA"                            ,"X3_DESCENG"                            ,"X3_PICTURE","X3_VALID"                                      ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    },2)
   o:TableData("SX3"  ,{"EDH"       ,"41"      ,"EDH_UMITEM","C"      ,2           ,0           ,"U.M. Item"        ,""             ,""               , "Unidade de Medida do item"             ,""                                      ,""                                      , "@!"       ,"ExistCpo('SAH',M->EDH_UMITEM)"                 ,TODOS_AVG     ,""          ,""     ,1         ,TAM+USO        })   

   Aadd(o:aHelpProb,{"ED2_SEQMI" ,{"Sequencia siscomex Mercado Interno"}})
   Aadd(o:aHelpProb,{"ED4_SEQMI" ,{"Sequencia siscomex Mercado Interno"}})
   Aadd(o:aHelpProb,{"ED8_SEQMI" ,{"Sequencia siscomex Mercado Interno"}})
   Aadd(o:aHelpProb,{"EDD_SEQMI" ,{"Sequencia siscomex Mercado Interno"}})
   Aadd(o:aHelpProb,{"EDH_SEQMI" ,{"Sequencia siscomex Mercado Interno"}})
   Aadd(o:aHelpProb,{"EDH_NF"    ,{"Nota Fiscal de Devolucao"}}) 
   Aadd(o:aHelpProb,{"EDH_SERIE" ,{"Serie da Nota Fiscal"}})     
   Aadd(o:aHelpProb,{"EDH_DTNF"  ,{"Data da Nota Fiscal"}})  
   Aadd(o:aHelpProb,{"EDH_UMITEM" ,{"Unidade de Medida do item"}})
   Aadd(o:aHelpProb,{"ED4_IMPORT",{"Tipo de Importacao ","(Importação, Compras Nacionais)"}})
   Aadd(o:aHelpProb,{"ED0_MIED4" ,{"Ultima Sequencia gerada dos Saldos de Insumos(ED4)"}})
   Aadd(o:aHelpProb,{"ED0_TIPINS",{"Define como serao apresentados os ", "insumos 0- Considera todos insumos como ", "importação 1- Gera seqsis diferentes ", "para importação e Comp. Nacionais ", "2- Gera seqsis diferentes e só apresentam as imp.","3- Gera seqsis diferentes e só apresentam as Comp. Nac."}})
   
   
   o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"           ,"XB_DESCSPA"          ,"XB_DESCENG"          ,"XB_CONTEM"                                                  })   //Alteração
   o:TableData("SXB"  ,{"E29"     , "6"     ,"01"    ,""         ,""                    ,""                    ,""                    ,"ED4->ED4_ITEM $ M->ED8_COD_I .and. (ED4->ED4_IMPORT == 'S')"})
   o:TableData("SXB"  ,{"ED4A"    , "4"     ,"01"    ,"03"       ,"Seq. A.C."           ,"Seq. A.C."           ,"Seq. A.C."           ,"ED4->ED4_SEQMI"                                             })      
   o:TableData("SXB"  ,{"ED4A"    , "5"     ,"02"    ,""         ,""                    ,""                    ,""                    ,"ED4->ED4_SEQMI"                                             })      
   o:TableData("SXB"  ,{"ED4A"    , "6"     ,"01"    ,""         ,""                    ,""                    ,""                    ,"ED4->ED4_ITEM $ M->ED8_COD_I .and. (ED4->ED4_IMPORT == 'N')"})     
   
   o:TableData("SXB"  ,{"ED4"    , "6"     ,"01"    ,""         ,""                    ,""                    ,""                    ,"FiltroED4()"})
   
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                                 ,"X6_DSCSPA","X6_DSCENG"                                     ,"X6_DESC1"                             ,"X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EDC0009" ,"L"      ,"Permite Operacao(Ocorrencia, Importacao e Compra Nacional) ",""         ,""                                              ," para insumos já comprovados"         			,""          ,""          ,""        ,""          ,""          ,".F."       ,".F."       ,".F."       ,"S"        ,"S"    })

   o:TableStruct("SX7",{"X7_CAMPO"   ,"X7_SEQUENC" ,"X7_REGRA"                                                                      ,"X7_CDOMIN"  ,"X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE"        ,"X7_CONDIC"  ,"X7_PROPRI"})
   o:TableData("SX7"  ,{"ED8_COD_I" ,"001"        ,"M->ED8_DES_DI:=Posicione('SB1',1,xFilial('SB1')+M->ED8_COD_I,'B1_DESC_GI')"     ,"ED8_DES_DI" ,"P"      , "N"     , ""       , ""       ,""                ,""           ,  "S"      })

Return

