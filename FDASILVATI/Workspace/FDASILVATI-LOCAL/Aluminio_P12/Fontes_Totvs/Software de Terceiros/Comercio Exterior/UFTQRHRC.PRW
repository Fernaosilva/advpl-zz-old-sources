/*
Funcao      : UFTQRHRC
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : 
Data/Hora   : 
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UFTQRHRC(o)//Nao retire o parametro. No lugar de M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO) e no lugar de xxxxxx = Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EFF,{|o|UFTQRHRC(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo    := 'Atualização no cadastro de tipos de Financiamento.'
   oUpd:cDescricao := 'Criação do campo "Parcelamento?"(EF7_FINPRC) que define se este o tipo de Financiamento permite ou não parcelamento da dívida.' 
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UFTQRHRC(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Trade-Easy/Chamado TOTVS
*-------------------------*

   //*******Instruções**********//
   //MODELO PARA SER UTILIZADO NA VERSAO 11. NAO SERVE PARA A VERSAO 10!
   
   //O AVUPDATE se encarregará de atualizar dicionario e base de dados.
   //Quando um campo não é preenchido, o AVUPDATE mantém o conteudo do dicionário atual.
   //Quando não forem preenchidos campos obrigatórios do dicionário, o update não fará inclusão, apenas alteração.
   
   //É possível definir a estrutura a ser utilizada para o dicionário ou qualquer outra tabela a ser atualizada.
   //Quando nenhuma estrutura é definida, o AVUPDATE assume como padrao a estrutura definida no metodo SetP10Struct na versão P10
   //ou SetP11Struct na versao P11
   
   //Exemplo:
   //Utilizando a estrutura padrao P11
   //o:TableData("SIX",{"EYG","1","EYG_FILIAL+EYG_CODCON","Cod.cont","Cod.cont","Cod.cont","U","","",""}) //o:TableData(cTable,aDados)
   
   //Definindo uma outra estrutura
   //o:TableStruct("SIX",{"INDICE","ORDEM" ,"CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI"})     //o:TableStruct(cTable,aTableStruct,nIndex)
   //o:TableData("SIX"  ,{"EYG","1","EYG_FILIAL+EYG_CODCON","Cod.cont","Cod.cont","Cod.cont","U"}) //o:TableData(cTable,aDados)
   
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
   
   //Utilizar os comentários abaixo como molde para preenchimento dos dados.
   //APAGAR OS COMENTÁRIOS APÓS O TÉRMINO DO UPDATE.
   //***************************//
   
   ///////////////////////////
   //// Inclusão de Menu  ////
   ///////////////////////////
   //Estrutura padrao:   MODULO   ,FUNÇÃO    ,CAMINHO                   ,FUNÇÃO SUPERIOR, TITULO PORT.      ,TITULO ESP.        ,TITULO ENG.          ,TIPO,TABELAS,ACCESS      ,OWNER
   //o:TableData("MENU",{"SIGAEIC","EICAM102",{"Atualizações","Tabelas"},               ,{"Unidade de Preco","Identif. de Barco","Assignment Of Ship"},"1" ,{"EW8"},"xxxxxxxxxx","0"  })
   
   /////////////////////////////////////////////////////////
   //// Carga de Dados, para qualquer tabela do sistema ////
   /////////////////////////////////////////////////////////
   //o:TableStruct("EW8",{"EW8_CODPRC","EW8_DESPRC"   ,"EW8_FORMUL"     },1)
   //o:TableData("EW8"  ,{"001"       ,"Container 20'","SW6->W6_CONTA20"})
   //o:TableData("EW8"  ,{"002"       ,"Container 40'","SW6->W6_CONTA40"})

   //o:TableStruct("SIX",{ "INDICE","ORDEM" ,"CHAVE"})
   //o:TableData("SIX"  ,{"SW3"    ,"7"     ,"W3_FILIAL+W3_PO_NUM+STR(W3_SEQ,2)+STR(W3_NR_CONT,4)"})
   
   //o:TableStruct("SX1",{"X1_GRUPO"  ,"X1_ORDEM"  ,"X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO" ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL" ,"X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE","X1_IDFIL"})
   //o:TableData("SX1"  ,{"EIC154   " ,"01"        ,            ,           ,            ,            ,          ,            ,            ,            ,   	 ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,       ,         ,           ,         ,            ,        })
   
   //o:TableStruct("SX2",{"X2_CHAVE","X2_PATH","X2_ARQUIVO"             ,"X2_NOME"                  ,"X2_NOMESPA"               ,"X2_NOMEENG"               ,"X2_ROTINA","X2_MODO","X2_MODOUN","X2_MODOEMP","X2_DELET","X2_TTS","X2_UNICO"              ,"X2_PYME","X2_MODULO","X2_DISPLAY"})
   //o:TableData("SX2"  ,{"EYG"     ,"\DATA\" ,"EYG"+SM0->M0_CODIGO+"0" ,"Tipo de Container"        ,"Tipo de Container"        ,"Tipo de Container"        ,""         ,"E"      ,"E"        ,"E"         ,0         ,""      ,"EYG_FILIAL+EYG_CODCON" ,"S"      , 29        ,            })
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"        ,"X3_DESCRIC"              ,"X3_DESCSPA"               ,"X3_DESCENG"             ,"X3_PICTURE","X3_VALID","X3_USADO"        ,"X3_RELACAO"   ,"X3_F3","X3_NIVEL","X3_RESERV" ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL" ,"X3_CONTEXT" ,"X3_OBRIGAT","X3_VLDUSER","X3_CBOX"     ,"X3_CBOXSPA"  ,"X3_CBOXENG"  ,"X3_PICTVAR","X3_WHEN"                   ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EF7"       ,          ,"EF7_FINPRC","C"      ,1           ,0           ,"Parcelamento?","Parcelamento?","Parcelamento?"    ,"Permite Parcelamento?"   ,"Permite Parcelamento?"    ,"Permite Parcelamento?"  ,"@!"        ,""        ,TODOS_MODULOS     ,"2"            ,""     ,0         ,USO         ,""        ,""          ,""         ,"S"        ,"A"         ,"R"          ,""          ,""          ,"1=Sim;2=Nao" ,"1=Sim;2=Nao" ,"1=Sim;2=Nao" ,""          ,"!(M->EF7_FINANC $ '01|02')",""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_RELACAO"                                                       ,"X3_WHEN"                 })
   o:TableData("SX3"  ,{"EF1"       ,          ,"EF1_CAMTRA",'POSICIONE("EF7", 1, xFilial("EF7") + M->EF1_TP_FIN, "EF7_FINPRC")',"EXWhen('EF1_CAMTRA')" })

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TRIGGER"})
   o:TableData("SX3"  ,{"EF1"       ,          ,"EF1_TP_FIN",'S' })
   
   //o:TableStruct("SXA",{"XA_ALIAS","XA_ORDEM","XA_DESCRIC"       ,"XA_DESCSPA"       ,"XA_DESCENG"       ,"XA_PROPRI"})
   //o:TableData("SXA"  ,{"EYG"     ,"1"       ,"Tipo de Container","Tipo de Container","Tipo de Container","S"        })
   
   //o:TableStruct("SX5",{"X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI"           ,"X5_DESCSPA"        ,"X5_DESCENG"    })
   //o:TableData("SX5   ,{""         ,"00"       ,"01"      ,"SERIES DE N. FISCAIS","SERIES DE FACTURAS","INVOICE SERIES"})
   
   //o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                    ,"X6_DSCSPA"                                     ,"X6_DSCENG"                                     ,"X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   //o:TableData("SX6"  ,{"  "       ,"MV_AVG0146" ,"L"      ,"Habilita a nova rotina de estufagem no Sigaeec","Habilita a nova rotina de estufagem no Sigaeec","Habilita a nova rotina de estufagem no Sigaeec",""        ,""          ,""          ,""        ,""          ,""          ,".F."       ,".T."       ,".T."       ,".T."      ,".T."    })
   
     o:TableStruct("SX7",{"X7_CAMPO"  ,"X7_SEQUENC","X7_REGRA"       ,"X7_CDOMIN" ,"X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE"               ,"X7_CONDIC"              ,"X7_PROPRI"})
     o:TableData("SX7"  ,{"EF1_TP_FIN","003"       ,"EF7->EF7_FINPRC","EF1_CAMTRA","P"      ,"S"      ,"EF7"     ,"1"       ,"xFilial('EF7')+M->EF1_TP_FIN",""/*"M->EF1_TP_FIN $ '01/02'"*/,"S"        })
   
   //o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"           ,"XB_DESCSPA"          ,"XB_DESCENG"          ,"XB_CONTEM"                         ,"XB_WCONTEM"})
   //o:TableData("SXB"  ,{"EE9"     , "1"     ,"01"    ,"DB"       ,"Itens do embarque"   ,"Itens do embarque"   ,"Itens do embarque"   ,"EE9"                               ,            })
   //o:TableData("SXB"  ,{"EE9"     , "2"     ,"01"    ,"03"       ,"Prep.embarq. + Seq.e","Prep.embarq. + Seq.e","Prep.embarq. + Seq.e",""                                  ,            })
   //o:TableData("SXB"  ,{"EE9"     , "4"     ,"01"    ,"01"       ,"Codigo Item"         ,"Codigo Item"         ,"Codigo Item"         ,"EE9_COD_I"                         ,            })
   //o:TableData("SXB"  ,{"EE9"     , "4"     ,"01"    ,"02"       ,"Seq.Embarq."         ,"Seq.Embarq."         ,"Seq.Embarq."         ,"EE9_SEQEMB"                        ,            })
   //o:TableData("SXB"  ,{"EE9"     , "5"     ,"01"    ,""         ,""                    ,""                    ,""                    ,"EE9->EE9_COD_I"                    ,            })
   //o:TableData("SXB"  ,{"EE9"     , "5"     ,"02"    ,""         ,""                    ,""                    ,""                    ,"EE9->EE9_SEQEMB"                   ,            })
   //o:TableData("SXB"  ,{"EE9"     , "6"     ,"01"    ,""         ,""                    ,""                    ,""                    ,"EE9->EE9_PREEMB == EEC->EEC_PREEMB",            })
   
   //o:TableStruct("SX9",{"X9_DOM","X9_IDENT","X9_CDOM","X9_EXPDOM","X9_EXPCDOM","X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE"})
   //o:TableData("SX9"  ,{"SYQ"   ,"003"     ,"SW2"    ,"YQ_VIA"   ,"W2_TIPO_EM","S"        ,"1"        ,"N"         ,""          ,"S"        ,"S"        })
   
   //**Em caso de Help de campo (F1) somente usar o aHelpProb com o Nome do campo**
   //Aadd(o:aHelpProb,{"AVG0005373",{"teste ","problema ..."}}) 
   //Aadd(o:aHelpSol ,{"AVG0005373",{"teste ","solucao ..."}})
   Aadd(o:aHelpProb,{"EF7_FINPRC",{"Permite Parcelamento?"}}) 
   Aadd(o:aHelpSol ,{"EF7_FINPRC",{"Define se este o tipo de Financiamento permite ou não parcelamento da dívida"}})   
   ///////////////////////////
   //Exclusões de dicionário//
   ///////////////////////////
   // Necessário preencher o dicionário e colocar um array com os campos chave para encontrar o registro nesse dicionário.
   //o:TableStruct("SX3",{"X3_CAMPO"})
   //o:DelTableData("SX3",{"EYG_FILIAL"})
   
   //o:TableStruct("SXB" ,{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA"})
   //o:DelTableData("SXB",{"EE9"     ,"1"      ,"01"    ,"DB"       })
   
   //o:TableStruct("HELP" ,{"NOME"  ,"PROBLEMA"                                              ,"SOLUCAO"})
   //o:TableData("HELP"   ,{"EE9_ID","TESTE as as as as as as as asd a asd asas asd as asas" ,""       })
   
Return //cTexto - Pode ser retornado texto para o log do update.