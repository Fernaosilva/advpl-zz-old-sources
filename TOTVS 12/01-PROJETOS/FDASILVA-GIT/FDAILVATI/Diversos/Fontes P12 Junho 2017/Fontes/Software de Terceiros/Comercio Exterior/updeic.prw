#Include 'Protheus.ch'
#Include "Average.ch"
#Include "TOPCONN.CH"

/*
Funcao                     : UPDEIC003
Parametros                 : Objeto de update PAI
Retorno                    : Nenhum
Objetivos                  : Atualização de dicionários e helps
Autor       			      : Lucas Raminelli - LRS
Data/Hora   			      : 23/02/2015 - 09:00
Data/Hora Ultima alteração : LRS - 23/02/2015 - 09:15
Revisao                    :
Obs.                       :
*/

Function UPDEIC003(o)

//Ajusta Help - MCF 15/04/2015
Local aHelpPor := {}
Local aHelpSpa := {}
Local aHelpEng := {}

aAdd(aHelpPor,"Não será gerado titulo(s) no módulo ")
aAdd(aHelpPor,"Financeiro(SIGAFIN) pois o parâmetro ")
aAdd(aHelpPor,"MV_1DUP está configurado ")
aAdd(aHelpPor,"incorretamente.")
aAdd(aHelpSpa,"Não será gerado titulo(s) no módulo ")
aAdd(aHelpSpa,"Financeiro(SIGAFIN) pois o parâmetro ")
aAdd(aHelpSpa,"MV_1DUP está configurado ")
aAdd(aHelpSpa,"incorretamente.")
aAdd(aHelpEng,"Não será gerado titulo(s) no módulo ")
aAdd(aHelpEng,"Financeiro(SIGAFIN) pois o parâmetro ")
aAdd(aHelpEng,"MV_1DUP está configurado ")
aAdd(aHelpEng,"incorretamente.")

PutHelp("PAVG0005385",aHelpPor,aHelpSpa,aHelpEng,.T.)

aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}

aAdd(aHelpPor,"Favor verificar a configuração ")
aAdd(aHelpPor,"do parametro MV_1DUP.")
aAdd(aHelpSpa,"Favor verificar a configuração ")
aAdd(aHelpSpa,"do parametro MV_1DUP.")
aAdd(aHelpEng,"Favor verificar a configuração ")
aAdd(aHelpEng,"do parametro MV_1DUP.")

PutHelp("SAVG0005385",aHelpPor,aHelpSpa,aHelpEng,.T.)

//MCF - Alterando campos para usado, para evitar error.log
o:TableStruct("SX3"  ,{"X3_CAMPO" ,"X3_USADO"     },2)
o:TableData  ("SX3"  ,{"WB_DESCO" ,"TODOS_MODULOS" })
o:TableData  ("SX3"  ,{"WB_VLIQ"  ,"TODOS_MODULOS" })
o:TableData  ("SX3"  ,{"EWZ_HAWB" ,"TODOS_MODULOS" })

//LGS-27/03/2015
o:TableStruct("SX7",{ 'X7_CAMPO' , 'X7_SEQUENC' , 'X7_REGRA'                , 'X7_CDOMIN', 'X7_TIPO' , 'X7_SEEK' , 'X7_ALIAS' , 'X7_ORDEM' , 'X7_CHAVE'                   , 'X7_CONDIC' , 'X7_PROPRI'})
o:TableData  ('SX7',{ 'W1_COD_I' , '001'        , 'SI400Gatilho("W1_COD_I")', 'W1_COD_DES','P'        ,'S'        ,'SB1'      , 1          , 'XFILIAL("SB1")+M->W1_COD_I' ,             , 'S'         })

//LRS - 02/04/2015
o:TableStruct("SX3"  ,{"X3_CAMPO" ,"X3_PICTURE"},2)
o:TableData  ("SX3"  ,{"YW_EST"   ,"@!"        })
o:TableData  ("SX3"  ,{"YW_MUN"   ,"@!"        })

//LRS - 02/04/2015
o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                              ,"X6_DSCSPA" ,"X6_DSCENG" ,"X6_DESC1"                                          ,"X6_DSCSPA1" ,"X6_DSCENG1"  ,"X6_DESC2"                                      ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD"  ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI","X6_PYME"},1)
o:TableData("SX6"  ,{"  "       ,"MV_EIC0033" ,"L"      ,"Permite ao usuario imprimir o cabeçalho ",""          ,""          ,"completo na impressão por data (.T.) ou não (.F.) ",""           ,""            ,"na rotina de Prev. Desembolso"                 ,""           ,""           ,".F."         ,".F."        ,".F."        ,".F."      ,".T."    })
o:TableData("SX6"  ,{"  "       ,"MV_EIC0034" ,"C"      ,"Permite ao usuario definir a não "       ,""          ,""          ,"impressão de despesas iniciadas por estes códigos ",""           ,""            ,"na rotina de Prev. Desembolso (Ex.: 1;2;...)"  ,""           ,""           ,""            ,""           ,""           ,""         ,".T."    })
o:TableData("SX6"  ,{"  "       ,"MV_EIC0035" ,"C"      ,"Permite ao usuario definir o campo data ",""          ,""          ,"base para calculo do desembolso na rotina de "     ,""           ,""            ,"Prev. Desembolso"                              ,""           ,""           ,""            ,""           ,""           ,""         ,".T."    })

//LRS - 06/04/2015
o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                            ,"X6_DSCSPA" ,"X6_DSCENG" ,"X6_DESC1"                    ,"X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME","X6_VALID", "X6_INIT", "X6_DEFPOR", "X6_DEFSPA", "X6_DEFENG"},1)
o:TableData("SX6"  ,{"  "       ,"MV_NR_ISUF" ,"N"      ,"Permite ao usuario define a quantidade",""          ,""          ,"máxima de itens por adição." ,            ,            ,""        ,""          ,""          ,"78"        ,            ,            ,"S"        ,"N"      ,""        , ""       , ""        , ""          , ""         })

//MCF - 07/04/2014
o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_USADO"    , "X3_RESERV" },2)
o:TableData  ("SX3",{"YT_FORN"   ,TODOS_MODULOS , ORDEM+USO   })
o:TableData  ("SX3",{"YT_LOJA"   ,TODOS_MODULOS , ORDEM+USO   })
o:TableData  ("SX3",{"YT_DESFOR" ,TODOS_MODULOS , ORDEM+USO   })

//MCF - 09/06/2015
o:TableStruct("SX7",{"X7_CAMPO" ,"X7_SEQUENC" ,"X7_CHAVE"                                                                     })
o:TableData  ('SX7',{'WD_FORN'  ,'001'        ,'xFilial("SA2")+M->WD_FORN+If(Empty(EicRetLoja("M","WD_LOJA")),"",M->WD_LOJA)' })


Return Nil

/*
Funcao                     : UPDEIC004
Parametros                 : Objeto de update PAI
Retorno                    : Nenhum
Objetivos                  : Atualização de dicionários e helps
Autor       			      : Lucas Raminelli - LRS
Data/Hora   			      : 08/05/2015 - 09:00
Data/Hora Ultima alteração : LRS - 08/05/2015 - 09:15
Revisao                    :
Obs.                       :
*/

Function UPDEIC004(o)
Local aHelp := {}

//LRS - 08/05/2015
o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_USADO"    , "X3_RESERV" },2)
o:TableData  ("SX3",{"W0_CONTR"  ,TODOS_MODULOS , ORDEM+USO   })

//LRS- 18/05/2015
o:TableStruct("SX1",{"X1_GRUPO","X1_ORDEM" ,"X1_PERGUNT"      ,"X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO" ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL" ,"X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE","X1_IDFIL"})
o:TableData("SX1"  ,{"EICCC1"  ,"05"       ,"Verifica D.I.?"  ,""         ,            ,"MV_CH5"    ,"C"       , 1         , 0          , 1          ,"C"     ,""        ,"MV_PAR06","Sim"      ,""          ,""          ,""        ,""        ,"Não"     ,""          ,""          ,""        ,""        ,""        ,""          ,""          ,""        ,""        ,""        ,""          ,""          ,""        ,""        ,""        ,""          ,""          ,""        ,""     ,""       ,""         ,""       ,""          ,""        })

AaDD(aHelp,"Verifica se o processo tem D.I.") //Adicionar Help no SX1
PutHelp("P."+"EICCC1"+"05"+".",aHelp,aHelp,aHelp,.T.)

//MCF - 21/05/2015
o:TableStruct('SX3'  ,{'X3_CAMPO'  ,'X3_ORDEM' },2)
o:TableData  ("SX3"  ,{'WB_AGENCIA','11'       })
o:TableData  ("SX3"  ,{'WB_CONTA'  ,'12'       })
o:TableData  ("SX3"  ,{'WB_DES_BCO','13'       })

//MCF - 23/06/2015
o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"    ,"X3_TITSPA","X3_TITENG" ,"X3_DESCRIC"                              ,"X3_DESCSPA","X3_DESCENG","X3_PICTURE"			    ,"X3_VALID","X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV" ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"},2)
o:TableData  ("SX3",{"SWB"       ,"71"      ,"WB_DESCO"  ,"N"      ,15          ,2           ,"Desconto"     ,"" 		  ,			     ,"Desconto no valor da parcela de câmbio"  ,"" 		    ,""          ,"@E 999,999,999,999.99" ,""        ,TODOS_MODULOS ,""          ,""     ,1         ,""          ,""        ,""          ,"U"        ,"S"        ,"A"        ,"R"         ,""          ,""          ,""	     ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,         ,            ,           ,           ,"N"         ,"N"        ,         })
o:TableData  ("SX3",{"SWB"       ,"72"      ,"WB_VLIQ"   ,"N"      ,15          ,2           ,"Valor Liqui." ,"" 		  ,			     ,"Valor Liquido"                           ,"" 	        ,""          ,"@E 999,999,999,999.99" ,""        ,TODOS_MODULOS ,""          ,""     ,1         ,""          ,""        ,""          ,"U"        ,"S"        ,"V"        ,"R"         ,""          ,""          ,""	     ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,         ,            ,           ,           ,"N"         ,"N"        ,         })

Return Nil

/*
Funcao                     : UPDEIC005
Parametros                 : Objeto de update PAI
Retorno                    : Nenhum
Objetivos                  : Atualização de dicionários e helps
Autor       			   : Lucas Raminelli - LRS
Data/Hora   			   : 01/07/2015 - 10:30
Data/Hora Ultima alteração :
Revisao                    :
Obs.                       :
*/
Function UPDEIC005(o)

//LRS - 27/06/2015
o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"           ,"XB_DESCSPA"          ,"XB_DESCENG"          ,"XB_CONTEM"                         ,"XB_WCONTEM"})
o:TableData("SXB"  ,{"YR1"     , "4"     ,"01"    ,"03"       ,"Cidade Destino"      ,"Cidade Destino"      ,"Cidade Destino"      ,"YR_CID_DES"                        ,            })
o:TableData("SXB"  ,{"YR1"     , "4"     ,"01"    ,"04"       ,"Origem"              ,"Origem"              ,"Origem"              ,"YR_ORIGEM"                         ,            })
o:TableData("SXB"  ,{"YR1"     , "4"     ,"01"    ,"05"       ,"Cidade Origem"       ,"Cidade Origem"       ,"Cidade Origem"       ,"YR_CID_ORI"                        ,            })
o:TableData("SXB"  ,{"YR1"     , "4"     ,"02"    ,"03"       ,"Origem"              ,"Origem"              ,"Origem"              ,"YR_ORIGEM"                         ,            })
o:TableData("SXB"  ,{"YR1"     , "4"     ,"02"    ,"04"       ,"Cidade Destino"      ,"Cidade Destino"      ,"Cidade Destino"      ,"YR_CID_DES"                        ,            })
o:TableData("SXB"  ,{"YR1"     , "4"     ,"02"    ,"05"       ,"Cidade Origem"       ,"Cidade Origem"       ,"Cidade Origem"       ,"YR_CID_ORI"                        ,            })
o:TableData("SXB"  ,{"YR1"     , "6"     ,"01"    ,""         ,""                    ,""                    ,""                    ,"AC100F3VIA(2)"                     ,            })

o:TableData("SXB"  ,{"YR11"    , "1"     ,"01"    ,"DB"       ,"Cadastro de Fretes"  ,"Cadastro de Fretes"  ,"Cadastro de Fretes"  ,"SYR"                               ,            })
o:TableData("SXB"  ,{"YR11"    , "2"     ,"01"    ,"01"       ,"Via Transporte"      ,"Via Transporte"      ,"Via Transporte"      ,""                                  ,            })
o:TableData("SXB"  ,{"YR11"    , "2"     ,"02"    ,"03"       ,"Origem"              ,"Origem"              ,"Origem"              ,""                                  ,            })
o:TableData("SXB"  ,{"YR11"    , "4"     ,"01"    ,"01"       ,"Via Transporte"      ,"Via Transporte"      ,"Via Transporte"      ,"YR_VIA"                            ,            })
o:TableData("SXB"  ,{"YR11"    , "4"     ,"01"    ,"02"       ,"Origem"              ,"Origem"              ,"Origem"              ,"YR_ORIGEM"                         ,            })
o:TableData("SXB"  ,{"YR11"    , "4"     ,"01"    ,"03"       ,"Cidade Origem"       ,"Cidade Origem"       ,"Cidade Origem"       ,"YR_CID_ORI"                        ,            })
o:TableData("SXB"  ,{"YR11"    , "4"     ,"01"    ,"04"       ,"Destino"             ,"Destino"             ,"Destino"             ,"YR_DESTINO"                        ,            })
o:TableData("SXB"  ,{"YR11"    , "4"     ,"01"    ,"05"       ,"Cidade Destino"      ,"Cidade Destino"      ,"Cidade Destino"      ,"YR_CID_DES"                        ,            })
o:TableData("SXB"  ,{"YR11"    , "4"     ,"02"    ,"01"       ,"Origem"              ,"Origem"              ,"Origem"              ,"YR_ORIGEM"                         ,            })
o:TableData("SXB"  ,{"YR11"    , "4"     ,"02"    ,"02"       ,"Cidade Origem"       ,"Cidade Origem"       ,"Cidade Origem"       ,"YR_CID_ORI"                        ,            })
o:TableData("SXB"  ,{"YR11"    , "4"     ,"02"    ,"03"       ,"Destino"             ,"Destino"             ,"Destino"             ,"YR_DESTINO"                        ,            })
o:TableData("SXB"  ,{"YR11"    , "4"     ,"02"    ,"04"       ,"Cidade Destino"      ,"Cidade Destino"      ,"Cidade Destino"      ,"YR_CID_DES"                        ,            })
o:TableData("SXB"  ,{"YR11"    , "4"     ,"02"    ,"05"       ,"Via Transporte"      ,"Via Transporte"      ,"Via Transporte"      ,"YR_VIA"                            ,            })
o:TableData("SXB"  ,{"YR11"    , "5"     ,"01"    ,""         ,""                    ,""                    ,""                    ,"SYR->YR_ORIGEM"                    ,            })
o:TableData("SXB"  ,{"YR11"    , "6"     ,"01"    ,""         ,""                    ,""                    ,""                    ,"AC100F3VIA(1)"                     ,            })

//LRS - 27/06/2015
o:TableStruct('SX3'  ,{'X3_CAMPO'  ,'X3_F3' },2)
o:TableData  ('SX3'  ,{'WT_ORIGEM' ,'YR11'  })

//MCF - 01/07/2015
o:TableStruct("SX3"  ,{"X3_CAMPO"  ,"X3_VALID" },2)
o:TableData  ("SX3"  ,{"YD_PER_II" ,"POSITIVO(M->YD_PER_II)  .And. EICA130Valid(M->YD_PER_II)"  })
o:TableData  ("SX3"  ,{"YD_PER_IPI","POSITIVO(M->YD_PER_IPI) .And. EICA130Valid(M->YD_PER_IPI)" })
o:TableData  ("SX3"  ,{"YD_ICMS_RE","POSITIVO(M->YD_ICMS_RE) .And. EICA130Valid(M->YD_ICMS_RE)" })
o:TableData  ("SX3"  ,{"YD_PER_PIS","POSITIVO() .And. EICA130Valid(M->YD_PER_PIS)" })
o:TableData  ("SX3"  ,{"YD_RED_PIS","POSITIVO() .And. EICA130Valid(M->YD_RED_PIS)" })
o:TableData  ("SX3"  ,{"YD_PER_COF","POSITIVO() .And. EICA130Valid(M->YD_PER_COF)" })
o:TableData  ("SX3"  ,{"YD_RED_COF","POSITIVO() .And. EICA130Valid(M->YD_RED_COF)" })
o:TableData  ("SX3"  ,{"YD_ICMS_PC","POSITIVO() .And. EICA130Valid(M->YD_ICMS_PC)" })
o:TableData  ("SX3"  ,{"YD_MAJ_COF","POSITIVO() .And. EICA130Valid(M->YD_MAJ_COF)" })

o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"    ,"XB_DESCSPA"    ,"XB_DESCENG" ,"XB_CONTEM"              ,"XB_WCONTEM"})
o:TableData  ("SXB",{"EE6"     ,"3"      ,"01"    ,"01"       ,"Cadastra Novo","Incluye Nuevo" ,"Add New"    ,"01#AC170MAN('EE6',0,3)" ,            })

//MCF - 15/07/2015
o:TableStruct("SX7",{'X7_CAMPO'  ,'X7_SEQUENC','X7_REGRA'                                          ,'X7_CDOMIN' ,'X7_TIPO','X7_SEEK' ,'X7_ALIAS','X7_ORDEM','X7_CHAVE'                                 ,'X7_CONDIC','X7_PROPRI'})
o:TableData  ('SX7',{'Y5_BANCO'  ,'002'        ,'IF(EMPTY(ALLTRIM(M->Y5_BANCO)),"",SA6->A6_NUMCON)','Y5_CONTA'  ,'P'      ,'S'       ,'SA6'     ,1         ,'XFILIAL("SA6")+M->Y5_BANCO+M->Y5_AGENCIA' ,           ,'S'        })
o:TableData  ('SX7',{'W2_CLIENTE','002'        ,'SA1->A1_NOME'                                     ,'W2_CLINOME','P'      ,'S'       ,'SA1'     ,1         ,'xFilial("SA1")+M->W2_CLIENTE+M->W2_CLILOJ',           ,'S'        })

//MCF - 21/07/2015
o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_RELACAO"                         },2)
o:TableData  ("SX3",{"Y5_VM_OBS" ,"EasyMSMM(SY5->Y5_OBS,60,,,,,,,,,,)" })

//LGS - 08/04/2015
o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"       ,"XB_DESCSPA"      ,"XB_DESCENG"   ,"XB_CONTEM"           ,"XB_WCONTEM"})
o:TableData("SXB"  ,{ "MOT"    , "1"     ,"01"    ,"RE"       ,"Motivos"         ,"Motivos"         ,"Reasons"      ,'EEQ'                 ,            })
o:TableData("SXB"  ,{ "MOT"    , "2"     ,"01"    ,"01"       ,""                ,""                ,""             ,"AF500MOTBAIXA()"     ,            })
o:TableData("SXB"  ,{ "MOT"    , "5"     ,"01"    ,""         ,""                ,""                ,""             ,"&(ReadVar())"        ,            })

o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_F3" },2)
o:TableData  ("SX3",{"EC6_MOTBX" ,"MOT"   })

Return Nil

/*
Funcao                     : UPDEIC006
Parametros                 : Objeto de update PAI
Retorno                    : Nenhum
Objetivos                  : Atualização de dicionários e helps
Autor       			      : Marcos Cavini - MCF
Data/Hora   			      : 17/08/2015 - 09:34
Data/Hora Ultima alteração :
Revisao                    :
Obs.                       :
*/
Function UPDEIC006(o)

//*************************** SX1
o:TableStruct("SX1",{"X1_GRUPO","X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO" ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL" ,"X1_GSC","X1_VALID","X1_VAR01","X1_DEF01"      ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02" ,"X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE","X1_IDFIL"})
o:TableData("SX1"  ,{"MTA112"  ,"07"      ,"Avaliar ?" ,"Avaliar ?","Avaliar ?","MV_CH7"    ,"N"       , 1          , 0          , 0          ,"C"     ,""        ,"MV_PAR07","Solic. Compras",""          ,""          ,""        ,""        ,"Contratos",""          ,""          ,""        ,""        ,""        ,""          ,""          ,""        ,""        ,""        ,""          ,""          ,""        ,""        ,""        ,""          ,""          ,""        ,""     ,"S"       ,""         ,""       ,""          ,""        })


//*************************** SX3
o:TableStruct("SX3",{"X3_CAMPO" ,"X3_VALID"               },2)
o:TableData  ("SX3",{"WB_DESCO" ,"APE100Crit('DESCONTO')" })

//MCF - 01/09/2015 - Projeto de Estabilização do EIC mas será revisado.
o:TableStruct("SX3",{"X3_CAMPO"    ,"X3_USADO" },2)
o:TableData  ("SX3",{"YA_NOIDIOM" ,TODOS_AVG  })
o:TableData  ("SX3",{"YA_PAIS_I"  ,TODOS_AVG  })
o:TableData  ("SX3",{"YA_IDIOMA"  ,TODOS_AVG  })

o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_WHEN" },2)
o:TableData  ("SX3",{"YG_FABLOJ" ,".F."     })


//*************************** SX6
o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                    ,"X6_DSCSPA","X6_DSCENG","X6_DESC1"                                       ,"X6_DSCSPA1","X6_DSCENG1","X6_DESC2"                                           ,"X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
o:TableData("SX6"  ,{"  "       ,"MV_EIC0060" ,"C"      ,"Despesas de importação base de ICMS que serão" ,""         ,           ,"rateadas pela quantidade de adições. Informe os",""          ,""          ,"códigos, com separador. Ex.: 401/405/408..."        ,""          ,""          ,""          ,""          ,""          ,""         ,""       })


//*************************** SX7
o:TableStruct("SX7",{'X7_CAMPO' ,'X7_SEQUENC','X7_CDOMIN' })
o:TableData  ('SX7',{'W1_COD_I' ,'001'       ,'W1_COD_DES'})

//LRS - 12/01/2015 - Correção da Picture e tamanho do campo
o:TableStruct("SX3"  ,{"X3_CAMPO"  ,"X3_PICTURE"                                 },2)
o:TableData  ("SX3"  ,{"YD_DESTAQU","@R 999/999/999/999/999/999/999/999/999/999" })
Return Nil

/*
Funcao                     : UPDEIC007
Parametros                 : Objeto de update PAI
Retorno                    : Nenhum
Objetivos                  : Atualização de dicionários e helps
Autor       			      : Marcos Cavini - MCF
Data/Hora   			      : 29/10/2015 - 09:34
Data/Hora Ultima alteração :
Revisao                    :
Obs.                       :
*/

Function UPDEIC007(o)
Local cUsado := ""


//MCF - 29/10/2015
o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_TITULO"   ,"X3_TITSPA"   ,"X3_TITENG"   ,"X3_DESCRIC"     ,"X3_DESCSPA"     ,"X3_DESCENG"     },2)
o:TableData  ("SX3",{"W9_FRETEIN" ,"Intl Freigh" ,"Intl Freigh" ,"Intl Freigh" ,"Intl Freigh"    ,"Intl Freigh"    ,"Intl Freigh"    })

//MCF - 17/11/2015
o:TableStruct('SX2',{'X2_CHAVE','X2_UNICO'                                      })
o:TableData  ('SX2',{"EVJ"     ,'EVJ_FILIAL+EVJ_TEC+EVJ_EX+EVJ_ASSUNT+EVJ_ALIQ' })

//MCF - 24/11/2015
o:TableStruct("SX3",{"X3_CAMPO"      ,"X3_USADO"   },2)
o:TableData("SX3"  ,{"YD_MAJ_COF"    ,TODOS_MODULOS})
//LRS - 23/03/2017
o:TableData("SX3"  ,{"W3_FLUXO"      ,TODOS_MODULOS})

//LRS - 26/11/2015
o:TableStruct("SX3",{"X3_CAMPO"   , "X3_VISUAL" ,"X3_WHEN","X3_F3"   },2)
o:TableData  ("SX3",{"W6_FORNECF" , "A"         ,""       ,"FOR"     })
o:TableData  ("SX3",{"W6_FORNECS" , "A"         ,""       ,"FOR"     })
o:TableData  ("SX3",{"W6_FORNECS" , "A"         ,""       ,"FOR"     })

o:TableStruct("SX3",{"X3_CAMPO"   , "X3_VISUAL" ,"X3_WHEN"   },2)
o:TableData  ("SX3",{"W6_LOJAF"   , "A"         ,""  })
o:TableData  ("SX3",{"W6_LOJAS"   , "A"         ,""  })
o:TableData  ("SX3",{"W6_VMDIOBS" ,             ,"DI400ENC(7)"  })

o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"  ,"X3_TITSPA"  ,"X3_TITENG" ,"X3_DESCRIC"                ,"X3_DESCSPA"                ,"X3_DESCENG"                ,"X3_PICTURE","X3_VALID"                                                  ,"X3_USADO"   ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
o:TableData("SX3"  ,{"SYT"       ,"35"      ,"YT_FORN" ,"C"      ,6           ,0           ,"Fornecedor" ,"Fornecedor" ,"Fornecedor","Fornecedor Por Conta Orde" ,"Fornecedor Por Conta Orde" ,"Fornecedor Por Conta Orde" ,"@!"        ,"IF(M->YT_FORN==SA2->A2_COD,.T.,ExistCPO('SA2',M->YT_FORN))",TODOS_MODULOS,""          ,"SA2A" ,0         ,TAM+DEC    ,""        ,""          ,""         ,"S"        ,"A"        ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,"001"      ,"1"        ,"S"      ,            ,           ,           ,            ,           ,         })
o:TableData("SX3"  ,{"SYT"       ,"36"      ,"YT_LOJA" ,"C"      ,2           ,0           ,"Loja Forn." ,"Loja Forn." ,"Loja Forn.","Loja do Fornecedor Conta"  ,"Loja do Fornecedor Conta"  ,"Loja do Fornecedor Conta"  ,"@!"        ,"ExistCPO('SA2',M->YT_FORN+M->YT_LOJA)"                     ,TODOS_MODULOS,""          ,""     ,0         ,TAM+DEC    ,""        ,""          ,""         ,"S"        ,"A"        ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,"002"      ,"1"        ,"S"      ,            ,           ,           ,            ,           ,         })

o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"    ,"X3_TITSPA"   ,"X3_TITENG"   ,"X3_DESCRIC"          ,"X3_DESCSPA"        ,"X3_DESCENG"           ,"X3_PICTURE"    ,"X3_VALID"  ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
o:TableData("SX3"  ,{"EIW"        ,"29"       ,"EIW_ALCOFM","N"       ,6            ,2       ,"% M. COFINS"  ,"% M. COFINS" ,"% M. COFINS" ,"% Majorado Cofins"   ,"% Majorado Cofins"  ,"% Majorado Cofins"   ,"@E 999.99"     ,"Positivo()",TODOS_MODULOS ,""          ,""       ,0          ,TAM+DEC    ,""          ,""           ,""           ,"N"         ,""          ,""           ,""            ,""           ,""        ,""           ,""            ,""           ,""        ,""          ,""           ,"1"         ,""        ,              ,             ,            ,              ,             ,         })
o:TableData("SX3"  ,{"EIW"        ,"30"       ,"EIW_VLCOFM","N"       ,9            ,2       ,"Vl. M.COFINS" ,"Vl. M.COFINS","Vl. M.COFINS","Vl. Majorado Cofins" ,"Vl. Majorado Cofins","Vl. Majorado Cofins" ,"@E 999,999.99" ,"Positivo()",TODOS_MODULOS ,""          ,""       ,0          ,TAM+DEC    ,""          ,""           ,""           ,"N"         ,""          ,""           ,""            ,""           ,""        ,""           ,""            ,""           ,""        ,""          ,""           ,"1"         ,""        ,              ,             ,            ,              ,             ,         })
o:TableData("SX3"  ,{"EIW"        ,"31"       ,"EIW_ALPISM","N"       ,6            ,2       ,"% M. PIS"     ,"% M. PIS"    ,"% M. PIS"    ,"% Majorado PIS"      ,"% Majorado PIS"     ,"% Majorado PIS"      ,"@E 999.99"     ,"Positivo()",TODOS_MODULOS ,""          ,""       ,0          ,TAM+DEC    ,""          ,""           ,""           ,"N"         ,""          ,""           ,""            ,""           ,""        ,""           ,""            ,""           ,""        ,""          ,""           ,"1"         ,""        ,              ,             ,            ,              ,             ,         })
o:TableData("SX3"  ,{"EIW"        ,"32"       ,"EIW_VLPISM","N"       ,9            ,2       ,"Vl. M.PIS"    ,"Vl. M.PIS"   ,"Vl. M.PIS"   ,"Vl. Majorado PIS"    ,"Vl. Majorado PIS"   ,"Vl. Majorado PIS"    ,"@E 999,999.99" ,"Positivo()",TODOS_MODULOS ,""          ,""       ,0          ,TAM+DEC    ,""          ,""           ,""           ,"N"         ,""          ,""           ,""            ,""           ,""        ,""           ,""            ,""           ,""        ,""          ,""           ,"1"         ,""        ,              ,             ,            ,              ,             ,         })
o:TableData("SX3"  ,{"EIW"        ,"34"       ,"EIW_PERPIS","N"       ,6            ,2       ,"% PIS"        ,"% PIS"       ,"% PIS"       ,"% PIS"               ,"% PIS"              ,"% PIS"               ,"@E 999.99"     ,"Positivo()",TODOS_MODULOS ,""          ,""       ,0          ,TAM+DEC    ,""          ,""           ,""           ,"N"         ,""          ,""           ,""            ,""           ,""        ,""           ,""            ,""           ,""        ,""          ,""           ,"1"         ,""        ,              ,             ,            ,              ,             ,         }) //MCF - 09/02/2015 - Alíquota PIS/COFINS
o:TableData("SX3"  ,{"EIW"        ,"35"       ,"EIW_PERCOF","N"       ,6            ,2       ,"% COFINS"     ,"% COFINS"    ,"% COFINS"    ,"% COFINS"            ,"% COFINS"           ,"% COFINS"            ,"@E 999.99"     ,"Positivo()",TODOS_MODULOS ,""          ,""       ,0          ,TAM+DEC    ,""          ,""           ,""           ,"N"         ,""          ,""           ,""            ,""           ,""        ,""           ,""            ,""           ,""        ,""          ,""           ,"1"         ,""        ,              ,             ,            ,              ,             ,         })

o:TableStruct("HELP" ,{"NOME"      ,"PROBLEMA"                           ,"SOLUCAO"})
o:TableData("HELP"   ,{"YT_FORN"   ,"Fornecedor Por Conta e Ordem"       ,""       })
o:TableData("HELP"   ,{"YT_LOJA"   ,"Loja do Fornecedor Conta e Ordem"   ,""       })
o:TableData("HELP"   ,{"EIW_ALCOFM","Percentual de Majoração de COFINS"  ,""       })
o:TableData("HELP"   ,{"EIW_VLCOFM","Valor Majorado de COFINS"           ,""       })
o:TableData("HELP"   ,{"EIW_ALPISM","Percentual de Majoração de PIS"     ,""       })
o:TableData("HELP"   ,{"EIW_VLPISM","Valor Majorado de PIS"              ,""       })
o:TableData("HELP"   ,{"EIW_PERPIS","Percentual de PIS"                  ,""       })
o:TableData("HELP"   ,{"EIW_PERCOF","Percentual de COFINS"               ,""       })

o:TableStruct('SX3',{'X3_ARQUIVO','X3_ORDEM','X3_CAMPO','X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO','X3_TITSPA','X3_TITENG','X3_DESCRIC','X3_DESCSPA','X3_DESCENG','X3_PICTURE','X3_VALID','X3_USADO','X3_RELACAO','X3_F3','X3_NIVEL','X3_RESERV','X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL','X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX','X3_CBOXSPA','X3_CBOXENG','X3_PICTVAR','X3_WHEN','X3_INIBRW','X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD','X3_TELA'})
o:TableData('SX3',{'EVF','15','EVF_VLQUN','C',25,0,'V.PLq Un',,,'Valor Peso Liquido Unitario Kg',,,,,,,,,,,,,'S','A','R',,,,,,,,,,,,,,,,,})
o:TableData('SX3',{'EVF','16','EVF_VLQTO','C',25,0,'V.PLq To',,,'Valor Peso Liquido Total Kg',,,,,,,,,,,,,'S','A','R',,,,,,,,,,,,,,,,,})
o:TableData('SX3',{'EVF','17','EVF_VLLEU','C',25,0,'V.Un Loc Emb',,,'Valor Local Embarque Unitario',,,,,,,,,,,,,'S','A','R',,,,,,,,,,,,,,,,,})
o:TableData('SX3',{'EVF','18','EVF_VLTO2','C',25,0,'V.Tot Loc Emb',,,'Valor Local Embarque Total',,,,,,,,,,,,,'S','A','R',,,,,,,,,,,,,,,,,})
o:TableData('SX3',{'EVF','19','EVF_QTUNME','C',20,0,'Qtd Uni Esta',,,'Qtd Unid Estatistica',,,,,,,,,,,,,'S','A','R',,,,,,,,,,,,,,,,,})

//MCF - 28/12/2015
o:TableStruct('SX1',{'X1_GRUPO','X1_ORDEM','X1_VALID'                              })
o:TableData('SX1'  ,{'EICFI5'  ,"02"      ,"Vazio() .OR. ExistCpo('SED',MV_PAR02)" })

//MCF - 30/12/2015
o:TableStruct("SX3",{"X3_CAMPO" ,"X3_VALID"            },2)
o:TableData("SX3"  ,{"WB_MOEDA" ,"APE100Crit('MOEDA')" })

//LRS - 12/01/2016 - Definir campo como todos os Modulos
o:TableStruct("SX3"  ,{"X3_CAMPO" ,"X3_USADO"     },2)
o:TableData  ("SX3"  ,{"EWZ_HAWB" ,"TODOS_MODULO" })

o:TableStruct("SX3"  ,{"X3_CAMPO"  ,"X3_PICTURE"                                 },2)
o:TableData  ("SX3"  ,{"YD_DESTAQU","@R 999/999/999/999/999/999/999/999/999/999" })

//MCF - 26/01/2016
o:TableStruct("SX3"  ,{"X3_CAMPO"   ,"X3_USADO" },2)
o:TableData  ("SX3"  ,{"C1_COTACAO" ,EIC_USADO  })
o:TableData  ("SX3"  ,{"C1_NUM_SI"  ,EIC_USADO  })

o:TableStruct("SX3",{"X3_CAMPO"		,"X3_USADO"   ,"X3_TAMANHO" },2)
o:TableData("SX3"  ,{"EIC_HAWB"      ,TODOS_MODULOS,             })
o:TableData("SX3"  ,{"EIC_DT_DES"    ,TODOS_MODULOS,             })
o:TableData("SX3"  ,{"EIC_DESPES"    ,TODOS_MODULOS,             })
o:TableData("SX3"  ,{"EIC_DESCDE"    ,TODOS_MODULOS,             })
o:TableData("SX3"  ,{"EIC_VALOR"     ,TODOS_MODULOS,             })
o:TableData("SX3"  ,{"EIC_BASEAD"    ,TODOS_MODULOS,             })
o:TableData("SX3"  ,{"EIC_DT_EFE"    ,TODOS_MODULOS,             })
o:TableData("SX3"  ,{"EIC_DOCTO"     ,TODOS_MODULOS,             })
o:TableData("SX3"  ,{"EIC_ARQ"       ,TODOS_MODULOS,             })
o:TableData("SX3"  ,{"EIC_USER"      ,TODOS_MODULOS,             })
o:TableData("SX3"  ,{"EIC_PAGOPO"    ,TODOS_MODULOS,             })
o:TableData("SX3"  ,{"EIC_CODINT"    ,TODOS_MODULOS,             })
o:TableData("SX3"  ,{"EIC_FORN"      ,TODOS_MODULOS,             })
o:TableData("SX3"  ,{"EIC_LOJA"      ,TODOS_MODULOS,             })
o:TableData("SX3"  ,{"EIC_GERFIN"    ,TODOS_MODULOS,             })
o:TableData("SX3"  ,{"EIC_LIBERA"    ,TODOS_MODULOS, 50          })
o:TableData("SX3"  ,{"EIC_ID"        ,TODOS_MODULOS,             })
o:TableData("SX3"  ,{"EIC_ID_APR"    ,TODOS_MODULOS,             })

o:TableStruct("SX3",{"X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"           ,"X3_DESCRIC"           ,"X3_DESCSPA"              ,"X3_DESCENG"                ,"X3_PICTURE" ,"X3_VALID"  ,"X3_USADO"      ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK","X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                    ,"X3_CBOXSPA"   ,"X3_CBOXENG"  ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG"   ,"X3_FOLDER"    ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
o:TableData("SX3"  ,{"EIC"        ,"20"       ,"EIC_ID_APR" ,"C"       ,10           ,0            ,"ID WF APR"     ,"ID WF"       ,"ID WF"             , "ID WorkFlow Aprovacao"             ,"ID WorkFlow Aprovacao"             ,"ID WorkFlow Aprovacao"               , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""         ,""           ,""         ,"N"         ,"V"          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })

o:TableStruct("HELP" ,{"NOME"         ,"PROBLEMA"       })
o:TableData("HELP"   ,{"EIC_ID_APR"   ,"ID WorkFlow Aprovação de Despesas"})

o:TableStruct("WF2",{"WF2_PROC","WF2_STATUS" ,"WF2_DESCR"},1)
o:TableData("WF2"  ,{"SI"      ,"10001"      ,"EMAIL ENVIADO"    })
o:TableData("WF2"  ,{"SI"      ,"10002"      ,"EMAIL RESPONDIDO" })
o:TableData("WF2"  ,{"SI"      ,"10003"      ,"TIME OUT"         })
o:TableData("WF2"  ,{"PO"      ,"10001"      ,"EMAIL ENVIADO"    })
o:TableData("WF2"  ,{"PO"      ,"10002"      ,"EMAIL RESPONDIDO" })
o:TableData("WF2"  ,{"PO"      ,"10003"      ,"TIME OUT"         })
o:TableData("WF2"  ,{"PU"      ,"10001"      ,"EMAIL ENVIADO"    })
o:TableData("WF2"  ,{"PU"      ,"10002"      ,"EMAIL RESPONDIDO" })
o:TableData("WF2"  ,{"PU"      ,"10003"      ,"TIME OUT"         })
o:TableData("WF2"  ,{"PLI"     ,"10001"      ,"EMAIL ENVIADO"    })
o:TableData("WF2"  ,{"PLI"     ,"10002"      ,"EMAIL RESPONDIDO" })
o:TableData("WF2"  ,{"PLI"     ,"10003"      ,"TIME OUT"         })
o:TableData("WF2"  ,{"EMB"     ,"10001"      ,"EMAIL ENVIADO"    })
o:TableData("WF2"  ,{"EMB"     ,"10002"      ,"EMAIL RESPONDIDO" })
o:TableData("WF2"  ,{"EMB"     ,"10003"      ,"TIME OUT"         })
o:TableData("WF2"  ,{"DES"     ,"10001"      ,"EMAIL ENVIADO"    })
o:TableData("WF2"  ,{"DES"     ,"10002"      ,"EMAIL RESPONDIDO" })
o:TableData("WF2"  ,{"DES"     ,"10003"      ,"TIME OUT"         })
o:TableData("WF2"  ,{"PRV"     ,"10001"      ,"EMAIL ENVIADO"    })
o:TableData("WF2"  ,{"PRV"     ,"10002"      ,"EMAIL RESPONDIDO" })
o:TableData("WF2"  ,{"PRV"     ,"10003"      ,"TIME OUT"         })
o:TableData("WF2"  ,{"NF"      ,"10001"      ,"EMAIL ENVIADO"    })
o:TableData("WF2"  ,{"NF"      ,"10002"      ,"EMAIL RESPONDIDO" })
o:TableData("WF2"  ,{"NF"      ,"10003"      ,"TIME OUT"         })
o:TableData("WF2"  ,{"NM"      ,"10001"      ,"EMAIL ENVIADO"    })
o:TableData("WF2"  ,{"NM"      ,"10002"      ,"EMAIL RESPONDIDO" })
o:TableData("WF2"  ,{"NM"      ,"10003"      ,"TIME OUT"         })
o:TableData("WF2"  ,{"NM2"     ,"10001"      ,"EMAIL ENVIADO"    })
o:TableData("WF2"  ,{"NM2"     ,"10002"      ,"EMAIL RESPONDIDO" })
o:TableData("WF2"  ,{"NM2"     ,"10003"      ,"TIME OUT"         })
o:TableData("WF2"  ,{"CB"      ,"10001"      ,"EMAIL ENVIADO"    })
o:TableData("WF2"  ,{"CB"      ,"10002"      ,"EMAIL RESPONDIDO" })
o:TableData("WF2"  ,{"CB"      ,"10003"      ,"TIME OUT"         })
o:TableData("WF2"  ,{"LQ"      ,"10001"      ,"EMAIL ENVIADO"    })
o:TableData("WF2"  ,{"LQ"      ,"10002"      ,"EMAIL RESPONDIDO" })
o:TableData("WF2"  ,{"LQ"      ,"10003"      ,"TIME OUT"         })

o:TableStruct("EJ7",{"EJ7_COD"     ,"EJ7_DESC"                               ,"EJ7_ATIVO","EJ7_HTML"    ,"EJ7_HTMLI"    ,"EJ7_HTMAN"     ,"EJ7_VMDEST","EJ7_COPIA" ,"EJ7_COPOC","EJ7_ASSUNT"                                     ,"EJ7_TIMEOU" ,"EJ7_TIMEHR" ,"EJ7_TIMEMI" ,"EJ7_FUNCRE" ,"EJ7_FUNCEN" ,"EJ7_TIPO" ,"EJ7_FUNCVA" ,"EJ7_TIPORE","EJ7_TIPSRV","EJ7_CHAVES"                                         ,"EJ7_FASE"       ,"EJ7_MODULO"},1)
o:TableData("EJ7"  ,{"SI"          ,"SOLICITAÇÃO DE IMPORTAÇÃO"              ,"2"        ,"EasyExecWF('EASYWFSI')"  ,"H_EASYWFLINK" ,"H_EASYWFANEXO" ,""        ,""          ,""         ,"WorkFlow - Solicitação de Importação"           ,0          ,0          ,0          ,""           ,"EICWFSIENV" ,"1"        ,"EICWFSIVAR" ,"1"         ,"1"         ,"If(Inclui,xFilial('SW0')+M->(W0__CC+W0__NUM),)" ,"SOLIC IMPORT"   ,"EIC"       })
o:TableData("EJ7"  ,{"PO"          ,"ITENS ANUENTES DO PURCHASE ORDER"       ,"2"        ,"EasyExecWF('EASYWFPO')"  ,"H_EASYWFLINK" ,"H_EASYWFANEXO" ,""        ,""          ,""         ,"WorkFlow - Purchase Order"                      ,0          ,0          ,0          ,""           ,"EICWFPOENV" ,"1"        ,"EICWFPOVAR" ,"1"         ,"1"         ,"EICWFPOCOND()"                                  ,"PURCHASE ORDER" ,"EIC"       })
o:TableData("EJ7"  ,{"PU"          ,"PREVISAO DE EMBARQUE DO PURCHASE ORDER" ,"2"        ,"EasyExecWF('EASYWFPU')"  ,"H_EASYWFLINK" ,"H_EASYWFANEXO" ,""        ,""          ,""         ,"WorkFlow - Purchase Order"                      ,0          ,0          ,0          ,""           ,"EICWFPUENV" ,"1"        ,"EICWFPUVAR" ,"1"         ,"1"         ,"EICWFPUCOND()"                                  ,"PURCHASE ORDER" ,"EIC"       })
o:TableData("EJ7"  ,{"PLI"         ,"PREPARAÇÃO DE LICENÇA DE IMPORTAÇÃO"    ,"2"        ,"EasyExecWF('EASYWFPLI')" ,"H_EASYWFLINK" ,"H_EASYWFANEXO" ,""        ,""          ,""         ,"WorkFlow - Preparação de Licença de Importação" ,0          ,0          ,0          ,""           ,"EICWFLIENV" ,"1"        ,"EICWFLIVAR" ,"1"         ,"1"         ,"If(Inclui,xFilial('SW4')+M->W4_PGI_NUM,)"       ,"LICENCA IMPORT" ,"EIC"       })
o:TableData("EJ7"  ,{"EMB"         ,"EMBARQUE"                               ,"2"        ,"EasyExecWF('EASYWFEMB')" ,"H_EASYWFLINK" ,"H_EASYWFANEXO" ,""        ,""          ,""         ,"WorkFlow - Embarque"                            ,0          ,0          ,0          ,""           ,"EICWFEBENV" ,"1"        ,"EICWFEBVAR" ,"1"         ,"1"         ,"EICWFEBCOND()"                                  ,"EMBARQUE_EIC"   ,"EIC"       })
o:TableData("EJ7"  ,{"DES"         ,"ENCERRAMENTO"                           ,"2"        ,"EasyExecWF('EASYWFDES')" ,"H_EASYWFLINK" ,"H_EASYWFANEXO" ,""        ,""          ,""         ,"WorkFlow - Processo encerrado"                  ,0          ,0          ,0          ,""           ,"EICWFDSENV" ,"1"        ,"EICWFDSVAR" ,"1"         ,"1"         ,"EICWFDSCOND()"                                  ,"EMBARQUE_EIC"   ,"EIC"       })
o:TableData("EJ7"  ,{"PRV"         ,"PREVISAO DE ENTREGA"                    ,"2"        ,"EasyExecWF('EASYWFPRV')" ,"H_EASYWFLINK" ,"H_EASYWFANEXO" ,""        ,""          ,""         ,"WorkFlow - Previsão de Entrega"                 ,0          ,0          ,0          ,""           ,"EICWFPVENV" ,"1"        ,"EICWFPVVAR" ,"1"         ,"1"         ,"EICWFPVCOND()"                                  ,"EMBARQUE_SCH_EIC","EIC"      })  // GFP - 26/08/2012
o:TableData("EJ7"  ,{"NF"          ,"NOTA FISCAL"                            ,"2"        ,"EasyExecWF('EASYWFNF')"  ,"H_EASYWFLINK" ,"H_EASYWFANEXO" ,""        ,""          ,""         ,"WorkFlow - Nota Fiscal"                         ,0          ,0          ,0          ,""           ,"EICWFNFENV" ,"1"        ,"EICWFNFVAR" ,"1"         ,"1"         ,"xFilial('SW6')+SW6->W6_HAWB"                    ,"NOTA FISCAL"    ,"EIC"       })
o:TableData("EJ7"  ,{"NM"          ,"ADIANTAMENTO NUMERARIO"                 ,"2"        ,"EasyExecWF('EASYWFNM')"  ,"H_EASYWFLINK" ,"H_EASYWFANEXO" ,""        ,""          ,""         ,"WorkFlow - Numerario"                           ,0          ,0          ,0          ,""           ,"EICWFNMENV" ,"1"        ,"EICWFNMVAR" ,"1"         ,"1"         ,"EICWFNM2COND(1)"       ,"NUMERARIO_EIC"  ,"EIC"       })  // GFP - 14/08/2012
o:TableData("EJ7"  ,{"CB"          ,"CAMBIO"                                 ,"2"        ,"EasyExecWF('EASYWFCB')"  ,"H_EASYWFLINK" ,"H_EASYWFANEXO" ,""        ,""          ,""         ,"WorkFlow - Câmbio"                              ,0          ,0          ,0          ,""           ,"EICWFCBENV" ,"1"        ,"EICWFCBVAR" ,"1"         ,"1"         ,"EICWFCBCOND()"                                  ,"CAMBIO_SCH_EIC" ,"EIC"       })  // GFP - 26/08/2012
o:TableData("EJ7"  ,{"LQ"          ,"LIQUIDACAO DE CAMBIO"                   ,"2"        ,"EasyExecWF('EASYWFLQ')"  ,"H_EASYWFLINK" ,"H_EASYWFANEXO" ,""        ,""          ,""         ,"WorkFlow - Liquidação de Parcela de Câmbio"     ,0          ,0          ,0          ,""           ,"EICWFLQENV" ,"1"        ,"EICWFLQVAR" ,"1"         ,"1"         ,"EICWFLQCOND()"                                  ,"CAMBIO_EIC"     ,"EIC"       })
o:TableData("EJ7"  ,{'NM2'         ,'APROVACAO DE NUMERARIO'                 ,'2'        ,"EasyExecWF('EASYWFN2M')" ,'H_EASYWFLINK' ,'H_EASYWFANEXO' ,''        ,''          ,''         ,'WorkFlow - Aprovacao de Numerario'              ,0          ,0          ,0          ,"EICWFNM2RET",'EICWFNM2ENV','1'        ,'EICWFNM2VAR','1'         ,'1'         ,'EICWFNM2COND(2)'       ,'NUMERARIO_EIC'  ,"EIC"       })  // GFP - 18/01/2016

o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_VALID"              ,"X3_WHEN"                 },2)
o:TableData("SX3"  ,{"W2_FREINC"  ,                        ,"PO400When('W2_FREINC')"  })
o:TableData("SX3"  ,{"W2_FRETEIN" ,                        ,"PO400When('W2_FRETEIN')" })
o:TableData("SX3"  ,{"W2_INLAND"  ,"PO420VAL('W2_INLAND')" ,"PO400When('W2_INLAND')"  })
o:TableData("SX3"  ,{"W2_DESCONT" ,"PO420VAL('W2_DESCONT')","PO400When('W2_DESCONT')" })
o:TableData("SX3"  ,{"W2_PACKING" ,"PO420VAL('W2_PACKING')","PO400When('W2_PACKING')" })
o:TableData("SX3"  ,{"W4_FREINC"  ,                        ,"GI400When('W4_FREINC')"  })
o:TableData("SX3"  ,{"W4_FRETEIN" ,                        ,"GI400When('W4_FRETEIN')" })
o:TableData("SX3"  ,{"W4_INLAND"  ,                        ,"GI400When('W4_INLAND')"  })
o:TableData("SX3"  ,{"W4_DESCONT" ,                        ,"GI400When('W4_DESCONT')" })
o:TableData("SX3"  ,{"W4_PACKING" ,                        ,"GI400When('W4_PACKING')" })

//Alterado para .T. MFR MTRADE-1011 TE-5740 20/06/2017, REFEITO NA 14
/*
o:TableStruct("SX3",{"X3_CAMPO"    ,"X3_WHEN" },2)
o:TableData("SX3"  ,{"EW4_FRETEI"  ,".F."     })
o:TableData("SX3"  ,{"EW4_SEGURO"  ,".F."     })
o:TableData("SX3"  ,{"EW4_INLAND"  ,".F."     })
o:TableData("SX3"  ,{"EW4_PACKIN"  ,".F."     })
o:TableData("SX3"  ,{"EW4_DESCON"  ,".F."     })
*/

o:TableStruct("SX3",{"X3_CAMPO"    ,"X3_WHEN" },2)
o:TableData("SX3"  ,{"EW4_FREINC"  ,".F."     })
o:TableData("SX3"  ,{"EW4_SEGINC"  ,".F."     })
o:TableData("SX3"  ,{"EW4_RATPOR"  ,".F."     })

o:TableStruct("SX3",{"X3_CAMPO" ,"X3_VALID"},2)
o:TableData("SX3"  ,{"B1_POSIPI","Vazio() .Or. If(cModulo$'EEC/EDC/EIC/ESS',AC120Valid('B1_POSIPI'),.T.)"})

o:TableStruct("SX7",{"X7_CAMPO"  ,"X7_SEQUENC","X7_REGRA"         ,"X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC","X7_PROPRI"})
o:TableData("SX7"  ,{"W2_SEGINC" ,"001"       ,"PO400REL('TOTAL')","W2_FOB_GER","P"      ,"N"      ,""       ,""        ,""        ,""         ,"S"        })
o:TableData("SX7"  ,{"W2_SEGURIN","001"       ,"PO400REL('TOTAL')","W2_FOB_GER","P"      ,"N"      ,""       ,""        ,""        ,""         ,"S"        })

o:TableStruct("HELP" ,{"NOME"      ,"PROBLEMA"                     })
o:TableData("HELP"   ,{"PO400SGNEG","Valor do Seguro não pode ser negativo."  })

//MCF - 30/03/2016
o:TableStruct("SX3",{"X3_CAMPO"    ,"X3_TITULO"     ,"X3_DESCRICAO" },2)
o:TableData("SX3"  ,{"W6_FOB_GER"  ,"Total Invoic"  ,"Total Invoice"})

o:TableStruct("SX3",{"X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"    ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"      ,"X3_TITSPA"      ,"X3_TITENG"         ,"X3_DESCRIC"           ,"X3_DESCSPA"         ,"X3_DESCENG"        ,"X3_PICTURE"             ,"X3_VALID"  ,"X3_USADO"    ,"X3_RELACAO"                                                                        ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA" ,"X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW" ,"X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
o:TableData("SX3"  ,{"SW6"        ,""         ,"W6_TOT_PRO"  ,"N"       ,15           ,2            ,"Total Processo" ,"Total Processo" ,"Total Processo"    ,"Total do Processo"    ,"Total do Processo"  ,"Total do Processo" ,"@E 999,999,999,999.99"  ,""          ,TODOS_MODULOS ,"M->(W6_VLMLEMN+W6_INLAND+W6_PACKING+W6_FRETEIN+W6_VLSEGMN+W6_OUTDESP-W6_DESCONT)"  ,""      ,1          ,""              ,""         ,""           ,""          ,"N"         ,"V"         ,"V"         ,""          ,""          ,""       ,""           ,""          ,""          ,""       ,""          ,""         ,"4"        ,""       ,            ,           ,           ,            ,           ,         })

o:TableData("HELP"   ,{"W6_TOT_PRO","Total invoice + Despesas Internacionais",""})

//MCF - 31/03/2016
o:TableStruct('SX1',{'X1_GRUPO','X1_ORDEM','X1_F3' })
o:TableData('SX1'  ,{'EICTMB'  ,"01"      ,"MOT"   })

o:TableStruct("SX3",{"X3_CAMPO"      ,"X3_USADO"   },2)
o:TableData("SX3"  ,{"EYI_FILEXE"    ,TODOS_MODULOS})

o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_TRIGGER"  },2)
o:TableData("SX3"  ,{"W6_DI_NUM"  ,"S"           })

//LGS-25/04/2016
o:TableStruct("SX3",{"X3_CAMPO"      ,"X3_USADO"   },2)
o:TableData("SX3"  ,{"D3_ITEMSWN"    ,EIC_USADO    })

//LRS - 17/05/2016
o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"    ,"XB_DESCSPA" ,"XB_DESCENG" ,"XB_CONTEM"      })
o:TableData('SXB',  {'BCOEIC'  ,'1'      ,'01'    ,'DB'       ,'Banco'        ,""           ,""           ,'SA6'            })
o:TableData('SXB',  {'BCOEIC'  ,'2'      ,'01'    ,'01'       ,'Código'       ,""           ,""           ,""               })
o:TableData('SXB',  {'BCOEIC'  ,'2'      ,'02'    ,'02'       ,'Nome'         ,""           ,""           ,""               })
o:TableData('SXB',  {'BCOEIC'  ,'4'      ,'01'    ,'01'       ,'Código'       ,""           ,""           ,"A6_COD"         })
o:TableData('SXB',  {'BCOEIC'  ,'4'      ,'01'    ,'02'       ,'Agência'      ,""           ,""           ,"A6_AGENCIA"     })
o:TableData('SXB',  {'BCOEIC'  ,'4'      ,'01'    ,'03'       ,'Conta'        ,""           ,""           ,"A6_NUMCON"      })
o:TableData('SXB',  {'BCOEIC'  ,'4'      ,'01'    ,'04'       ,'Nome'         ,""           ,""           ,"A6_NREDUZ"      })
o:TableData('SXB',  {'BCOEIC'  ,'4'      ,'02'    ,'01'       ,'Código'       ,""           ,""           ,"A6_COD"         })
o:TableData('SXB',  {'BCOEIC'  ,'4'      ,'02'    ,'02'       ,'Agência'      ,""           ,""           ,"A6_AGENCIA"     })
o:TableData('SXB',  {'BCOEIC'  ,'4'      ,'02'    ,'03'       ,'Conta'        ,""           ,""           ,"A6_NUMCON"      })
o:TableData('SXB',  {'BCOEIC'  ,'4'      ,'02'    ,'04'       ,'Nome'         ,""           ,""           ,"A6_NREDUZ"      })
o:TableData('SXB',  {'BCOEIC'  ,'5'      ,'01'    ,""         ,""             ,""           ,""           ,"SA6->A6_COD"    })
o:TableData('SXB',  {'BCOEIC'  ,'5'      ,'02'    ,""         ,""             ,""           ,""           ,"SA6->A6_AGENCIA"})
o:TableData('SXB',  {'BCOEIC'  ,'5'      ,'03'    ,""         ,""             ,""           ,""           ,"SA6->A6_NUMCON" })
o:TableData('SXB',  {'BCOEIC'  ,'5'      ,'04'    ,""         ,""             ,""           ,""           ,"SA6->A6_NREDUZ" })

//Vias de transporte
o:TableData('SXB',  {'EOD'     ,'6'      ,'01'    ,""         ,""             ,""           ,""           ,"#CV100Filtro('W2_ORIGEM')" })
o:TableData('SXB',  {'EDE'     ,'6'      ,'01'    ,""         ,""             ,""           ,""           ,"#CV100Filtro('W2_DEST')" })

o:TableStruct("SX3",{"X3_CAMPO"    ,"X3_F3"     },2)
o:TableData("SX3"  ,{"WB_BANCO"    ,"BCOEIC"    })

o:TableStruct("SIX",{"INDICE","ORDEM" ,"CHAVE"                                                                    ,"DESCRICAO"                                                           })
o:TableData("SIX"  ,{"SWT"   ,"6"     ,"WT_FILIAL+WT_NUMERP+WT_FORN+WT_FORLOJ+WT_COD_I","Numero ERP + Fornecedor + Loja + Cod. Item " })

//LGS-16/06/2016
o:TableStruct("SX3",{"X3_ARQUIVO" ,"X3_ORDEM", "X3_CAMPO"  },2)
o:TableData("SX3"  ,{"SW6"        ,"C7"      , "W6_VERSAO" } )
o:TableData("SX3"  ,{"SW6"        ,"K7"      , "W6_DI_OBS" } )
o:TableData("SX3"  ,{"SW6"        ,"K9"      , "W6_VWDIOBS"} )

//LGS-28/06/2016
o:TableStruct("SX3",{"X3_ARQUIVO" ,"X3_CAMPO"  ,"X3_VALID"                   },2)
o:TableData("SX3"  ,{"SWP"        ,"WP_REGIST" ,'GI400LSIVALID("WP_REGIST")' } )

//LRS - 30/06/2016
o:TableStruct("SX3",{"X3_CAMPO"    ,"X3_TITULO"   ,"X3_DESCRIC"   },2)
o:TableData("SX3"  ,{"EE6_ETSORI"  ,"ETD Origem"  ,"ETD Origem"   })

o:TableStruct("HELP",{"NOME"         ,"PROBLEMA"                                             })
o:TableData("HELP"  ,{"EE6_ETSORI"   ,"Data estimada ou prevista da saída do navio no porto" })

//LRS - 06/06/2016
o:TableStruct("SX7",{"X7_CAMPO"  ,"X7_SEQUENC","X7_REGRA"                                                                                 ,"X7_CDOMIN" ,"X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE"                   ,"X7_CONDIC"            ,"X7_PROPRI"})
o:TableData("SX7"  ,{"B1_POSIPI" ,"002"       ,"IF (SYD->YD_ANUENTE <> '' .OR. SYD->YD_ANUENTE == '2',SYD->YD_ANUENTE, M->B1_ANUENTE)"    ,"B1_ANUENTE","P"      ,"S"      ,"SYD"     ,"1"       ,'xFilial("SYD")+M->B1_POSIPI',""                     ,"S"        })
//Revisão da regra de gatilhos do versionamento da DI
o:TableData  ('SX7',{'W6_DI_NUM','003'       ,"DI501Gatilho('W6_VMDIOBS_PREENCHER')"                                                       ,            ,         ,         ,          ,          ,                             ,"!EMPTY(M->W6_DI_NUM)",           })
o:TableData  ('SX7',{'W6_DI_NUM','004'       ,"DI501Gatilho('W6_VMDIOBS_LIMPAR')"                                                          ,            ,         ,         ,          ,          ,                             ,                      ,           })


//LRS - 18/07/2016
o:TableStruct("SX7",{'X7_CAMPO' ,'X7_SEQUENC','X7_CDOMIN'  ,'X7_CONDIC'            })
o:TableData  ('SX7',{'W2_FORN'  ,'001'       ,"W2_FORLOJ " ,"SA2->A2_MSBLQL <> '1'"})

o:TableStruct("SX3",{"X3_CAMPO" ,"X3_VALID"             },2)
o:TableData("SX3"  ,{"W2_FORN"  ,"PO420VAL('W2_FORN')" })

//LRS - 12/12/2016
o:TableStruct("SX7",{'X7_CAMPO' ,'X7_SEQUENC','X7_CDOMIN'  ,'X7_CONDIC'            })
o:TableData  ('SX7',{'W3_FABR'  ,'001'       ,"W3_FABLOJ " ,"SA2->A2_MSBLQL <> '1'"})

//GFP - 19/07/2016 - Melhoria Despesas por Container
o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_VALID"                                                        ,"X3_CBOX"                                             ,"X3_WHEN"                },2)
o:TableData("SX3"  ,{"YB_IDVL"   ,"Pertence('12345') .and. EA110Valid()"                            ,"1=Valor;2=Percentual;3=Quantidade;4=Peso;5=Container",                         })
o:TableData("SX3"  ,{"YB_DESPBAS","EA110Valid()"                                                    ,                                                      ,"EA110WHEN('YB_DESPBAS')"})
o:TableData("SX3"  ,{"YB_MOEDA"  ,"EA110Valid()"                                                    ,                                                      ,"EA110WHEN('YB_MOEDA')"  })
o:TableData("SX3"  ,{"YB_QTDEDIA","EA110Valid()"                                                    ,                                                      ,"EA110WHEN('YB_QTDEDIA')"})
o:TableData("SX3"  ,{"YB_VAL_MAX","EA110Valid()"                                                    ,                                                      ,"EA110WHEN('YB_VAL_MAX')"})
o:TableData("SX3"  ,{"YB_VAL_MIN","EA110Valid()"                                                    ,                                                      ,"EA110WHEN('YB_VAL_MIN')"})
o:TableData("SX3"  ,{"YB_BASECUS","Pertence('12') .AND. EA110Valid()"                               ,                                                      ,"EA110WHEN('YB_BASECUS')"})
o:TableData("SX3"  ,{"YB_BASEIMP","Pertence('12') .AND. EA110Valid()"                               ,                                                      ,"EA110WHEN('YB_BASEIMP')"})
o:TableData("SX3"  ,{"YB_BASEICM","Pertence('12') .AND. A040valid('DESPESA') .AND. EA110Valid()"    ,                                                      ,"EA110WHEN('YB_BASEICM')"})
o:TableData("SX3"  ,{"YB_RATPESO","Pertence('12') .AND. EA110Valid()"                               ,                                                      ,"EA110WHEN('YB_RATPESO')"})
o:TableData("SX3"  ,{"YB_ICMSNFC","Pertence('12') .AND. EA110Valid()"                               ,                                                      ,"EA110WHEN('YB_ICMSNFC')"})
o:TableData("SX3"  ,{"WI_IDVL"   ,"Pertence('12345') .and. TC210Valid('WI_IDVL')"                   ,"1=Valor;2=Percentual;3=Quantidade;4=Peso;5=Container",                         })
o:TableData("SX3"  ,{"WI_DESPBAS",                                                                  ,                                                      ,"TC210WHEN('WI_DESPBAS')"})
o:TableData("SX3"  ,{"WI_PERCAPL",                                                                  ,                                                      ,"TC210WHEN('WI_PERCAPL')"})
o:TableData("SX3"  ,{"WI_VALOR"  ,                                                                  ,                                                      ,"TC210WHEN('WI_VALOR')"  })
o:TableData("SX3"  ,{"YB_PERCAPL",                                                                  ,                                                      ,"EA110WHEN('YB_PERCAPL')"})
o:TableData("SX3"  ,{"YB_KILO1"  ,                                                                  ,                                                      ,"EA110WHEN('YB_KILO1')"  })
o:TableData("SX3"  ,{"YB_KILO2"  ,                                                                  ,                                                      ,"EA110WHEN('YB_KILO2')"  })
o:TableData("SX3"  ,{"YB_KILO3"  ,                                                                  ,                                                      ,"EA110WHEN('YB_KILO3')"  })
o:TableData("SX3"  ,{"YB_KILO4"  ,                                                                  ,                                                      ,"EA110WHEN('YB_KILO4')"  })
o:TableData("SX3"  ,{"YB_KILO5"  ,                                                                  ,                                                      ,"EA110WHEN('YB_KILO5')"  })
o:TableData("SX3"  ,{"YB_KILO6"  ,                                                                  ,                                                      ,"EA110WHEN('YB_KILO6')"  })
o:TableData("SX3"  ,{"YB_VALOR"  ,                                                                  ,                                                      ,"EA110WHEN('YB_VALOR')"  })
o:TableData("SX3"  ,{"YB_VALOR1" ,                                                                  ,                                                      ,"EA110WHEN('YB_VALOR1')" })
o:TableData("SX3"  ,{"YB_VALOR2" ,                                                                  ,                                                      ,"EA110WHEN('YB_VALOR2')" })
o:TableData("SX3"  ,{"YB_VALOR3" ,                                                                  ,                                                      ,"EA110WHEN('YB_VALOR3')" })
o:TableData("SX3"  ,{"YB_VALOR4" ,                                                                  ,                                                      ,"EA110WHEN('YB_VALOR4')" })
o:TableData("SX3"  ,{"YB_VALOR5" ,                                                                  ,                                                      ,"EA110WHEN('YB_VALOR5')" })
o:TableData("SX3"  ,{"YB_VALOR6" ,                                                                  ,                                                      ,"EA110WHEN('YB_VALOR6')" })

o:TableStruct("HELP" ,{"NOME"     ,"PROBLEMA"                                                                                     ,"SOLUCAO"                                                          })
o:TableData("HELP"   ,{"W6_OUT_CTN","Descreve outros tipos de container, diferentes de 20 ou 40 pés.",""  })
o:TableData("HELP"   ,{"W6_OUTROS","Quantidade deste tipo de container diferente de 20' e 40'." ,""       })
o:TableData("HELP"   ,{"YB_CON20" ,"Valor de Container 20'"    ,""       })
o:TableData("HELP"   ,{"YB_CON40" ,"Valor de Container 40'"    ,""       })
o:TableData("HELP"   ,{"YB_CON40H","Valor de Container 40' HC" ,""       })
o:TableData("HELP"   ,{"YB_CONOUT","Valor de Container Outros" ,""       })
o:TableData("HELP"   ,{"WI_CON20" ,"Valor de Container 20'"    ,""       })
o:TableData("HELP"   ,{"WI_CON40" ,"Valor de Container 40'"    ,""       })
o:TableData("HELP"   ,{"WI_CON40H","Valor de Container 40' HC" ,""       })
o:TableData("HELP"   ,{"WI_CONOUT","Valor de Container Outros" ,""       })
o:TableData("HELP"   ,{"WF_IDMOEDA","Deseja gerar títulos provisórios em Reais ou na Moeda da Despesa?",""       })
o:TableData("HELP"   ,{"YB_GERPRO" ,"Deseja gerar títulos provisórios para esta despesa?",""       })
o:TableData("HELP"   ,{"EICA11001" ,"Não é possível utilizar a opção para geração de títulos PR pois o parâmetro MV_EASYFPO = N."  ,"Ajustar a opção selecionada ou habilitar o parâmetro MV_EASYFPO."  })
o:TableData("HELP"   ,{"EICA11002" ,"Não é possível utilizar a opção para geração de títulos PRE pois o parâmetro MV_EASYFDI = N." ,"Ajustar a opção selecionada ou habilitar o parâmetro MV_EASYFDI."  })
//LGS-27/07/2016
o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO", "X3_RESERV"},2)
o:TableData(  "SX3",{"SWH"       ,"WH_VALOR", TAM+DEC})

// GFP - 01/09/2016
o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_TITULO"  ,"X3_DESCRIC"       ,"X3_WHEN"},2)
o:TableData("SX3"  ,{"WZ_PCREPRE","%Cred.Pres.","% Cred. Presumido",".F."    })
o:TableData("SX3"  ,{"WZ_ICMS_CP","%Cred.Pres.","% Cred. Presumido",         })

o:TableStruct("HELP" ,{"NOME"      ,"PROBLEMA"                                                                                                                          ,"SOLUCAO"})
o:TableData("HELP"   ,{"WZ_ICMS_CP","Percentual de Credito Presumido. O valor de crédito presumido será obtido a partir desta alíquota sobre a base de calculo do ICMS.",""       })

//LRS - 15/09/2016
o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI" ,"XB_DESCSPA" ,"XB_DESCENG" ,"XB_CONTEM"                              ,"XB_WCONTEM"})
o:TableData("SXB"  ,{"YR11"    , "6"     ,"01"    ,""         ,""          ,""           ,""           ,'AC100F3VIA(1) .AND. SYR->YR_PAIS_OR <> "105"',            })

//GFP - 26/09/2016
o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                        ,"X6_DSCSPA","X6_DSCENG","X6_DESC1"                                        ,"X6_DSCSPA1","X6_DSCENG1","X6_DESC2"                       ,"X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
o:TableData("SX6"  ,{"  "       ,"MV_EIC0051" ,"L"      ,"Desconsidera o valor da despesa quando configurado",""         ,""         ,"Base Imposto=SIM e Base ICMS=NÃO da Base de ICMS",""          ,""          ,"ao Gerar a NF, Valores.T. ou.F.",""          ,""          ,".F."       ,".F."       ,".F."       ,".T."      ,".T."    })

//wReliquias 05/12/2016 - Alterado o tamanho do campo descrição do pais da tela de agentes transpo de 15 para 25
o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_TAMANHO", "X3_RESERV" },2)
o:TableData  ("SX3",{"Y4_DESCPAI",			  25, TAM+DEC})

//WHRS 13/12/2016 - 499074 / MTRADE-172 - Campos obrigatórios na adição
o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_RESERV" },2)
o:TableData  ("SX3",{"EIJ_PO_NUM", ORDEM})
o:TableData  ("SX3",{"EIJ_CALCII", ORDEM})
o:TableData  ("SX3",{"EIJ_ALU_II", ORDEM})
o:TableData  ("SX3",{"EIJ_QTU_II", ORDEM})

//MCF - 19/01/2017
o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_FOLDER" },2)
o:TableData  ("SX3",{"WB_VLIQ "  ,"1"         })

SX3->(DbSetOrder(2))
If SX3->(DbSeek("YA_CODGI"))
   cUsado  := SX3->X3_USADO
EndIf

SX3->(DbSetOrder(1))
If SX3->(dbSeek("SYA"))
	  Do While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SYA"
		   IF SX3->X3_CAMPO $ "YA_NOIDIOM|YA_PAIS_I|YA_IDIOMA"		  
				SX3->(RecLock("SX3", .F.))
				SX3->X3_USADO := cUsado
				SX3->(MsUnlock())
			EndIF
		  
		  SX3->(DbSkip())
		  
	  EndDo
EndIf
//LRS - 17/01/2017
o:TableStruct("SX3"  ,{"X3_CAMPO" ,"X3_USADO"     ,"X3_RESERV"},2)
o:TableData  ("SX3"  ,{"W2_IMPENC" ,"TODOS_MODULO",USO+ORDEM })

//MFR - 26/01/2017
o:TableStruct("SX3"  ,{"X3_CAMPO" ,"X3_PICTURE", "X3_F3"},2)
o:TableData  ("SX3"  ,{"EJ9_PAISEM"   ,"99",""})

//Tabela de despesas do desembaraço
o:TableStruct("SX3",{"X3_CAMPO"  , "X3_RESERV"              },2)
o:TableData("SX3"  ,{"WD_HAWB"   , ORDEM})
o:TableData("SX3"  ,{"WD_DESPESA", ORDEM+OBRIGAT})
o:TableData("SX3"  ,{"WD_DES_ADI", ORDEM+OBRIGAT})
o:TableData("SX3"  ,{"WD_VALOR_R", ORDEM})
o:TableData("SX3"  ,{"WD_BASEADI", ORDEM+OBRIGAT})
o:TableData("SX3"  ,{"WD_DOCTO"  , ORDEM})
o:TableData("SX3"  ,{"WD_NF_COMP", ORDEM})
o:TableData("SX3"  ,{"WD_SE_NFC" , ORDEM})
o:TableData("SX3"  ,{"WD_VL_NFC" , ORDEM})
o:TableData("SX3"  ,{"WD_DT_NFC" , ORDEM})
o:TableData("SX3"  ,{"WD_INTEGRA", ORDEM})
o:TableData("SX3"  ,{"WD_RECEBE" , ORDEM})
o:TableData("SX3"  ,{"WD_REFREC" , ORDEM})
o:TableData("SX3"  ,{"WD_DA"     , ORDEM})
o:TableData("SX3"  ,{"WD_FORN"   , ORDEM})
o:TableData("SX3"  ,{"WD_LOJA"   , ORDEM})
o:TableData("SX3"  ,{"WD_OCORREN", ORDEM})
o:TableData("SX3"  ,{"WD_DTENVF" , ORDEM})
o:TableData("SX3"  ,{"WD_NUMERA" , ORDEM})
o:TableData("SX3"  ,{"WD_MOEDA"  , ORDEM})
o:TableData("SX3"  ,{"WD_CODACR" , ORDEM})
o:TableData("SX3"  ,{"WD_DESCACR", ORDEM})
o:TableData("SX3"  ,{"WD_B1_COD" , ORDEM})
o:TableData("SX3"  ,{"WD_DOC"    , ORDEM})
o:TableData("SX3"  ,{"WD_SERIE"  , ORDEM})
o:TableData("SX3"  ,{"WD_ESPECIE", ORDEM})
o:TableData("SX3"  ,{"WD_EMISSAO", ORDEM})
o:TableData("SX3"  ,{"WD_B1_QTDE", ORDEM})
o:TableData("SX3"  ,{"WD_TIPONFD", ORDEM})
o:TableData("SX3"  ,{"WD_VL_MOE" , ORDEM})
o:TableData("SX3"  ,{"WD_TX_MOE" , ORDEM})
o:TableData("SX3"  ,{"WD_PRDSIS" , ORDEM})
o:TableData("SX3"  ,{"W3_PART_N" , ORDEM+TAM+DEC})

o:TableStruct ('SX1',{'X1_GRUPO'  ,'X1_ORDEM','X1_PERGUNT'                   ,' X1_PERSPA'        ,'X1_PERENG'         ,'X1_VARIAVL','X1_TIPO','X1_TAMANHO'                                 ,'X1_DECIMAL','X1_PRESEL','X1_GSC ','X1_VALID'                                                    ,'X1_VAR01','X1_DEF01'           ,'X1_DEFSPA1','X1_DEFENG1','X1_CNT01'  ,'X1_VAR02','X1_DEF02'    ,'X1_DEFSPA2','X1_DEFENG2','X1_CNT02','X1_VAR03','X1_DEF03','X1_DEFSPA3','X1_DEFENG3','X1_CNT03','X1_VAR04','X1_DEF04','X1_DEFSPA4','X1_DEFENG4','X1_CNT04','X1_VAR05','X1_DEF05','X1_DEFSPA5','X1_DEFENG5','X1_CNT05','X1_F3','X1_PYME','X1_GRPSXG','X1_HELP','X1_PICTURE','X1_IDFIL'},1)
//cotação Easy Import
o:TableData   ('SX1',{'EICEAI0001','01'      ,'Cotação de Referência?'       ,                    ,                    ,'mv_ch1'    ,'C'      ,6                                            ,            ,           ,'G'      ,'SI410VALID("COTACAO")'                                       ,'mv_par01',''                   ,            ,            ,            ,          ,''            ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'SWT'  ,'S'      ,           ,         ,            ,          })
o:TableData   ('SX1',{'EICEAI0001','02'      ,'Fornecedor?'                  ,                    ,                    ,'mv_ch2'    ,'C'      ,6                                            ,0           ,           ,'S'      ,'Vazio() .Or. SI410VALID("FORNECEDOR")'                       ,'mv_par02',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'SA2A' ,'S'      ,'001'      ,         ,            ,          })
o:TableData   ('SX1',{'EICEAI0001','03'      ,'Loja?'                        ,                    ,                    ,'mv_ch3'    ,'C'      ,2                                            ,            ,           ,'S'      ,'Vazio() .Or. ExistCPO("SA2", mv_par02 + mv_par03)'           ,'mv_par03',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,''     ,'S'      ,'002'      ,         ,            ,          })
o:TableData   ('SX1',{'EICEAI0001','04'      ,'Nome do Fornecedor'           ,                    ,                    ,'mv_ch4'    ,'C'      ,20                                           ,            ,           ,'S'      , ""                                                           ,'mv_par04',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,''     ,'S'      ,''         ,         ,            ,          })
o:TableData   ('SX1',{'EICEAI0001','05'      ,'Moeda?'                       ,                    ,                    ,'mv_ch5'    ,'C'      ,3                                            ,            ,           ,'S'      ,'Vazio() .Or. ExistCPO("SYF",mv_par05)'                       ,'mv_par05',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'SYF'  ,'S'      ,           ,         ,            ,          })
o:TableData   ('SX1',{'EICEAI0001','06'      ,'Importador?'                  ,                    ,                    ,'mv_ch6'    ,'C'      ,2                                            ,            ,           ,'S'      ,'Vazio() .Or. ExistCPO("SYT",mv_par06)'                       ,'mv_par06',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'SYT'  ,'S'      ,           ,         ,            ,          })
o:TableData   ('SX1',{'EICEAI0001','07'      ,'Comprador?'                   ,                    ,                    ,'mv_ch7'    ,'C'      ,3                                            ,            ,           ,'S'      ,'Vazio() .Or. ExistCPO("SY1",mv_par07)'                       ,'mv_par07',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'SY1'  ,'S'      ,           ,         ,            ,          })
o:TableData   ('SX1',{'EICEAI0001','08'      ,'Agente?'                      ,                    ,                    ,'mv_ch8'    ,'C'      ,3                                            ,            ,           ,'G'      ,'Vazio() .Or. ExistCPO("SY4",mv_par08)'                       ,'mv_par08',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'SY41' ,'S'      ,           ,         ,            ,          })
o:TableData   ('SX1',{'EICEAI0001','09'      ,'Via de Transporte?'           ,                    ,                    ,'mv_ch9'    ,'C'      ,2                                            ,            ,           ,'S'      ,'Vazio() .Or. ExistCpo("SYQ",mv_par09)'                       ,'mv_par09',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'SYQ'  ,'S'      ,           ,         ,            ,          })
o:TableData   ('SX1',{'EICEAI0001','10'      ,'Origem?'                      ,                    ,                    ,'mv_chA'    ,'C'      ,3                                            ,            ,           ,'S'      ,'Vazio() .Or. ExistCpo("SYR",mv_par09+mv_par10)'              ,'mv_par10',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'EOD'  ,'S'      ,           ,         ,            ,          })
o:TableData   ('SX1',{'EICEAI0001','11'      ,'Destino?'                     ,                    ,                    ,'mv_chB'    ,'C'      ,3                                            ,            ,           ,'S'      ,'Vazio() .Or. ExistCpo("SYR",mv_par09+mv_par10+mv_par11)'     ,'mv_par11',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'EDE'  ,'S'      ,           ,         ,            ,          })
o:TableData   ('SX1',{'EICEAI0001','12'      ,'Incoterm?'                    ,                    ,                    ,'mv_chC'    ,'C'      ,3                                            ,            ,           ,'S'      ,'Vazio() .Or. ExistCPO("SYJ",mv_par12)'                       ,'mv_par12',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'SYJ'  ,'S'      ,           ,         ,            ,          })
o:TableData   ('SX1',{'EICEAI0001','13'      ,'Condição de Pagamento?'       ,                    ,                    ,'mv_chD'    ,'C'      ,3                                            ,            ,           ,'S'      ,'Vazio() .Or. ExistCPO("SY6",mv_par13)'                       ,'mv_par13',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'SY6'  ,'S'      ,           ,         ,            ,          })
o:TableData   ('SX1',{'EICEAI0001','14'      ,'No. Purchase Order?'          ,                    ,                    ,'mv_chE'    ,'C'      ,15                                           ,            ,           ,'G'      ,'SI410VALID("PO")'                                            ,'mv_par14',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,''     ,'S'      ,           ,         ,            ,          })

//contratos
o:TableData   ('SX1',{'EICEAI0002','01'      ,'Contrato/ Cotação Referência?',                    ,                    ,'mv_ch1'    ,'C'      ,99                                           ,            ,           ,'G'      ,'SI410VALID("CONTRATO")'                                      ,'mv_par01',''                   ,            ,            ,            ,          ,''            ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'SW10' ,'S'      , ''        ,         ,            ,          })
o:TableData   ('SX1',{'EICEAI0002','02'      ,'Fornecedor?'                  ,                    ,                    ,'mv_ch2'    ,'C'      ,6                                            ,0           ,           ,'S'      ,'Vazio() .Or. SI410VALID("FORNECEDOR")'                       ,'mv_par02',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'SA2A' ,'S'      ,'001'      ,         ,            ,          })
o:TableData   ('SX1',{'EICEAI0002','03'      ,'Loja?'                        ,                    ,                    ,'mv_ch3'    ,'C'      ,2                                            ,            ,           ,'S'      ,'Vazio() .Or. ExistCPO("SA2", mv_par02 + mv_par03)'           ,'mv_par03',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,''     ,'S'      ,'002'      ,         ,            ,          })
o:TableData   ('SX1',{'EICEAI0002','04'      ,'Nome Fornecedor'              ,                    ,                    ,'mv_ch4'    ,'C'      ,20                                           ,            ,           ,'S'      ,""                                                            ,'mv_par04',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,''     ,'S'      ,''         ,         ,            ,          })
o:TableData   ('SX1',{'EICEAI0002','05'      ,'Moeda?'                       ,                    ,                    ,'mv_ch5'    ,'C'      ,3                                            ,            ,           ,'G'      ,'Vazio() .Or. ExistCPO("SYF",mv_par05)'                       ,'mv_par05',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'SYF'  ,'S'      ,           ,         ,            ,          })
o:TableData   ('SX1',{'EICEAI0002','06'      ,'Importador?'                  ,                    ,                    ,'mv_ch6'    ,'C'      ,2                                            ,            ,           ,'G'      ,'Vazio() .Or. ExistCPO("SYT",mv_par06)'                       ,'mv_par06',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'SYT'  ,'S'      ,           ,         ,            ,          })
o:TableData   ('SX1',{'EICEAI0002','07'      ,'Comprador?'                   ,                    ,                    ,'mv_ch7'    ,'C'      ,3                                            ,            ,           ,'G'      ,'Vazio() .Or. ExistCPO("SY1",mv_par07)'                       ,'mv_par07',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'SY1'  ,'S'      ,           ,         ,            ,          })
o:TableData   ('SX1',{'EICEAI0002','08'      ,'Agente?'                      ,                    ,                    ,'mv_ch8'    ,'C'      ,3                                            ,            ,           ,'G'      ,'Vazio() .Or. ExistCPO("SY4",mv_par08)'                       ,'mv_par08',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'SY41' ,'S'      ,           ,         ,            ,          })
o:TableData   ('SX1',{'EICEAI0002','09'      ,'Via de Transporte?'           ,                    ,                    ,'mv_ch9'    ,'C'      ,2                                            ,            ,           ,'G'      ,'Vazio() .Or. ExistCpo("SYQ",mv_par09)'                       ,'mv_par09',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'SYQ'  ,'S'      ,           ,         ,            ,          })
o:TableData   ('SX1',{'EICEAI0002','10'      ,'Origem?'                      ,                    ,                    ,'mv_chA'    ,'C'      ,3                                            ,            ,           ,'G'      ,'Vazio() .Or. ExistCpo("SYR",mv_par09+mv_par10)'              ,'mv_par10',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'EOD'  ,'S'      ,           ,         ,            ,          })
o:TableData   ('SX1',{'EICEAI0002','11'      ,'Destino?'                     ,                    ,                    ,'mv_chB'    ,'C'      ,3                                            ,            ,           ,'G'      ,'Vazio() .Or. ExistCpo("SYR",mv_par09+mv_par10+mv_par11)'     ,'mv_par11',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'EDE'  ,'S'      ,           ,         ,            ,          })
o:TableData   ('SX1',{'EICEAI0002','12'      ,'Incoterm?'                    ,                    ,                    ,'mv_chC'    ,'C'      ,3                                            ,            ,           ,'G'      ,'Vazio() .Or. ExistCPO("SYJ",mv_par12)'                       ,'mv_par12',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'SYJ'  ,'S'      ,           ,         ,            ,          })
o:TableData   ('SX1',{'EICEAI0002','13'      ,'Condição de Pagamento?'       ,                    ,                    ,'mv_chD'    ,'C'      ,3                                            ,            ,           ,'G'      ,'Vazio() .Or. ExistCPO("SY6",mv_par13)'                       ,'mv_par13',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'SY6'  ,'S'      ,           ,         ,            ,          })

//THTS - 07/06/2017 - carga do campo WZ_BASENFT
If SWZ->(FieldPos("WZ_BASENFT")) > 0
	AtuTE1101(o)
EndIf

Return Nil

/*
Funcao                     : UPDEIC014
Parametros                 : Objeto de update PAI
Retorno                    : Nenhum
Objetivos                  : Atualização de dicionários e helps
Autor       			   : Guilherme Fernandes Pilan - GFP
Data/Hora   			   : 21/11/2016
*/
Function UPDEIC014(o)
Local cUsado := ""
Local aUF := {"AC","AL","AM","AP","BA","CE","DF","ES","GO","MA","MG","MS","MT","PA","PB","PE","PI",;
	          "PR","RJ","RN","RO","RR","RS","SC","SE","SP","TO"}
Local i,cUF := ""

o:TableStruct('SX3',{'X3_CAMPO'   ,'X3_USADO'    },2)
o:TableData("SX3"  ,{"B1_MONO"    ,TODOS_MODULOS })

SX3->(DbSetOrder(2))
If SX3->(DbSeek("YA_CODGI"))
   cUsado  := SX3->X3_USADO
EndIf


SX3->(DbSetOrder(1))
If SX3->(dbSeek("SYA"))
	  Do While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SYA"
		   IF SX3->X3_CAMPO $ "YA_NOIDIOM|YA_PAIS_I |YA_IDIOMA "
				SX3->(RecLock("SX3", .F.))
				SX3->X3_USADO := cUsado
				SX3->(MsUnlock())
			EndIF

		  SX3->(DbSkip())

	  EndDo
EndIf

o:TableStruct("SX2",{"X2_CHAVE","X2_NOME"               },1)
o:TableData("SX2"  ,{"SJK"     ,"Atributo para NVE"     })
o:TableData("SX2"  ,{"SJL"     ,"Especificação para NVE"})

//wReliquias 05/12/2016 - Alterado o tamanho do campo descrição do pais da tela de agentes transpo de 15 para 25
o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_TAMANHO", "X3_RESERV" },2)
o:TableData  ("SX3",{"Y4_DESCPAI",			  25, TAM+DEC})

//wReliquias 13/12/2016 - 499074 / MTRADE-172 - Campos obrigatórios na adição
o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_RESERV" },2)
o:TableData  ("SX3",{"EIJ_PO_NUM", ORDEM})
o:TableData  ("SX3",{"EIJ_CALCII", ORDEM})
o:TableData  ("SX3",{"EIJ_ALU_II", ORDEM})
o:TableData  ("SX3",{"EIJ_QTU_II", ORDEM})

o:TableStruct("SX7",{'X7_CAMPO' ,'X7_SEQUENC','X7_CDOMIN'  ,'X7_CONDIC'            })
o:TableData  ('SX7',{'W2_FORN'  ,'001'       ,"W2_FORLOJ " ,"SA2->A2_MSBLQL <> '1'"})

o:TableStruct("SX7",{'X7_CAMPO' ,'X7_SEQUENC','X7_CDOMIN'  ,'X7_CONDIC'            })
o:TableData  ('SX7',{'W3_FABR'  ,'001'       ,"W3_FABLOJ " ,"SA2->A2_MSBLQL <> '1'"})

o:TableStruct("SX3",{"X3_CAMPO" ,"X3_VALID"             },2)
o:TableData("SX3"  ,{"W2_FORN"  ,"PO420VAL('W2_FORN')" })

//LRS - 03/01/2017 - Ajuste no gatilho B1_POSIPI
o:TableStruct("SX7",{"X7_CAMPO"  ,"X7_SEQUENC","X7_REGRA"                                                                                 ,"X7_CDOMIN" ,"X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE"                   ,"X7_CONDIC"   ,"X7_PROPRI"})
o:TableData("SX7"  ,{"B1_POSIPI" ,"002"       ,"IF (!Empty(SYD->YD_ANUENTE) .OR. SYD->YD_ANUENTE == '2',SYD->YD_ANUENTE, M->B1_ANUENTE)"  ,"B1_ANUENTE","P"      ,"S"      ,"SYD"     ,"1"       ,'xFilial("SYD")+M->B1_POSIPI',""            ,"S"        })

//LRS - 17/01/2017
o:TableStruct("SX3"  ,{"X3_CAMPO" ,"X3_USADO"     ,"X3_RESERV"},2)
o:TableData  ("SX3"  ,{"W2_IMPENC",TODOS_MODULOS  ,USO+ORDEM })    //NCF - 23/02/2016

//MCF - 19/01/2017
o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_FOLDER" },2)
o:TableData  ("SX3",{"WB_VLIQ "  ,"1"         })

//MFR - 26/01/2017
o:TableStruct("SX3"  ,{"X3_CAMPO" ,"X3_PICTURE", "X3_F3"},2)
o:TableData  ("SX3"  ,{"EJ9_PAISEM"   ,"99",""})

//LRS - 31/01/2017
o:TableStruct("SX3"  ,{"X3_CAMPO"     ,"X3_GRPSXG","X3_RESERV", "X3_VALID"                                          ,"X3_CBOX"                                       },2)
o:TableData  ("SX3"  ,{"Y5_COD"       ,"001"      ,           ,                                                     ,                                                })
o:TableData  ("SX3"  ,{"YU_DESP"      ,"001"      ,           ,                                                     ,                                                })
o:TableData  ("SX3"  ,{"W2_DESP"      ,"001"      ,           ,                                                     ,                                                })
o:TableData  ("SX3"  ,{"W6_DESP"      ,"001"      ,           ,                                                     ,                                                })
o:TableData  ("SX3"  ,{"YU_EASY"      ,           ,TAM+DEC    ,                                                     ,                                                })
o:TableData  ("SX3"  ,{"YU_GIP_1"     ,           ,TAM+DEC    ,                                                     ,                                                })
o:TableData  ("SX3"  ,{"YU_TIP_CAD"   ,           ,           , 'Pertence("1235") .AND. EICTE110Tipo(M->YU_TIP_CAD)','1=Importador;2=Fab/For;3=Agentes;5=Despachante'})
o:TableData  ("SX3"  ,{"EWZ_CODDES"   ,           ,TAM+DEC    ,                                                     ,                                                })

o:TableStruct("SX3"  ,{"X3_CAMPO"     ,"X3_TITULO","X3_TAMANHO","X3_BROWSE","X3_RESERV"},2)
o:TableData  ("SX3"  ,{"W1_C3_NUM"    ,           ,6           ,"S"        ,           })
o:TableData  ("SX3"  ,{"W0_REFER1"    ,"Agrupador",            ,           ,TAM        })
o:TableData  ("SX3"  ,{"W1_REFER1"    ,"Agrupador",            ,           ,TAM        })

//LRS - 08/02/2017
o:TableStruct ('SX1',{'X1_GRUPO','X1_ORDEM','X1_PERGUNT'              ,' X1_PERSPA','X1_PERENG','X1_VARIAVL','X1_TIPO','X1_TAMANHO','X1_DECIMAL','X1_PRESEL','X1_GSC ','X1_VALID'                             ,'X1_VAR01'   ,'X1_DEF01' ,'X1_DEFSPA1' ,'X1_DEFENG1','X1_CNT01' ,'X1_VAR02','X1_DEF02'          ,'X1_DEFSPA2','X1_DEFENG2','X1_CNT02','X1_VAR03'  ,'X1_DEF03'      ,'X1_DEFSPA3'  ,'X1_DEFENG3','X1_CNT03','X1_VAR04' ,'X1_DEF04'     ,'X1_DEFSPA4','X1_DEFENG4','X1_CNT04','X1_VAR05','X1_DEF05','X1_DEFSPA5','X1_DEFENG5','X1_CNT05','X1_F3','X1_PYME','X1_GRPSXG','X1_HELP','X1_PICTURE','X1_IDFIL'})
o:TableData   ('SX1',{'KZR014'  ,"01"      ,"Tipo de Relatório"       ,""          ,""         ,"mv_ch1"    ,"N"      ,1           ,0           ,0          ,"C"      ,""                                     ,"MV_PAR01"   ,"Analítico",""           ,""          ,""         ,""        ,"Sintético"         ,""          ,""          ,""        ,""          ,""              ,""            ,""          ,""        ,""          ,""            ,""          ,            ,          ,          ,          ,            ,            ,          ,''     ,''       ,           ,         ,            ,          })
o:TableData   ('SX1',{'KZR014'  ,"02"      ,"Processo de Importação"  ,""          ,""         ,"mv_ch2"    ,"C"      ,17          ,0           ,0          ,"G"      ,"ExistCpo('EWG')"                      ,"MV_PAR02"   ,""         ,""           ,""          ,""         ,""        ,""                  ,""          ,""          ,""        ,""          ,""              ,""            ,""          ,""        ,""          ,""            ,""          ,            ,          ,          ,          ,            ,            ,          ,"EWG"  ,''       ,           ,         ,            ,          })
o:TableData   ('SX1',{'KZR014'  ,"03"      ,"Código do Armazem"       ,""          ,""         ,"mv_ch3"    ,"C"      ,6           ,0           ,0          ,"G"      ,"ExistCpo('SA2')"                      ,"MV_PAR03"   ,""         ,""           ,""          ,""         ,""        ,""                  ,""          ,""          ,""        ,""          ,""              ,""            ,""          ,""        ,""          ,""            ,""          ,            ,          ,          ,          ,            ,            ,          ,"SA2"  ,''       ,           ,         ,            ,          })
o:TableData   ('SX1',{'KZR014'  ,"04"      ,"Loja do Armazem"         ,""          ,""         ,"mv_ch4"    ,"C"      ,2           ,0           ,0          ,"G"      ,"ExistCpo('SA2', mv_par03 + mv_par04)" ,"MV_PAR04"   ,""         ,""           ,""          ,""         ,""        ,""                  ,""          ,""          ,""        ,""          ,""              ,""            ,""          ,""        ,""          ,""            ,""          ,            ,          ,          ,          ,            ,            ,          ,"SA22" ,''       ,           ,         ,            ,          })
o:TableData   ('SX1',{'KZR014'  ,"05"      ,"Filtro por Situação"     ,""          ,""         ,"mv_ch5"    ,"N"      ,1           ,0           ,0          ,"C"      ,""                                     ,"MV_PAR05"   ,"Previsto" ,""           ,""          ,""         ,""        ,"Realizado"         ,""          ,""          ,          ,""          ,"Ambos"         ,""            ,""          ,""        ,""          ,""            ,""          ,            ,          ,          ,          ,            ,            ,          ,''     ,''       ,           ,         ,            ,          })
o:TableData   ('SX1',{'KZR014'  ,"06"      ,"Ordenar por"             ,""          ,""         ,"mv_ch6"    ,"N"      ,1           ,0           ,0          ,"C"      ,""                                     ,"MV_PAR06"   ,"Armazém"  ,""           ,""          ,""         ,""        ,"Data inicio Armaz.",""          ,""          ,          ,""          ,"Vlr. Realizado",""            ,""          ,""        ,""          ,"Vlr Previsto",""          ,            ,          ,          ,          ,            ,            ,          ,''     ,''       ,           ,         ,            ,          })


//LRS - 16/02/2017
SX3->(DbSetOrder(2))
FOR I:=1 TO LEN(aUF)
cUf := "YB_ICMS_" + aUF[i]

	IF SX3->(DbSeek(cUF))
	   Reclock("SX3",.F.)
	   SX3->X3_WHEN := 'M->YB_BASEICM=="1" .OR. M->YB_ICMSNFC=="1"'
	   SX3->(MSUnlock())
	EndIF

Next i

//MFR 07/03/2017 TE-4890 MTRADE-698 WCC-506595
o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_TITULO"  ,"X3_DESCRIC"       ,"X3_WHEN", "X3_USADO"},2)
o:TableData("SX3"  ,{"WZ_PCREPRE","%Cred.Pres.","% Cred. Presumido",".F.", "NAO_USADO"    })

//LRS - 06/03/2017
o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"    ,"XB_DESCSPA" ,"XB_DESCENG" ,"XB_CONTEM"      })
o:TableData('SXB',  {'BCOEIC'  ,'1'      ,'01'    ,'DB'       ,'Banco'        ,""           ,""           ,'SA6'            })
o:TableData('SXB',  {'BCOEIC'  ,'2'      ,'01'    ,'01'       ,'Código'       ,""           ,""           ,""               })
o:TableData('SXB',  {'BCOEIC'  ,'2'      ,'02'    ,'02'       ,'Nome'         ,""           ,""           ,""               })
o:TableData('SXB',  {'BCOEIC'  ,'4'      ,'01'    ,'01'       ,'Código'       ,""           ,""           ,"A6_COD"         })
o:TableData('SXB',  {'BCOEIC'  ,'4'      ,'01'    ,'02'       ,'Agência'      ,""           ,""           ,"A6_AGENCIA"     })
o:TableData('SXB',  {'BCOEIC'  ,'4'      ,'01'    ,'03'       ,'Conta'        ,""           ,""           ,"A6_NUMCON"      })
o:TableData('SXB',  {'BCOEIC'  ,'4'      ,'01'    ,'04'       ,'Nome'         ,""           ,""           ,"A6_NREDUZ"      })
o:TableData('SXB',  {'BCOEIC'  ,'4'      ,'02'    ,'01'       ,'Código'       ,""           ,""           ,"A6_COD"         })
o:TableData('SXB',  {'BCOEIC'  ,'4'      ,'02'    ,'02'       ,'Agência'      ,""           ,""           ,"A6_AGENCIA"     })
o:TableData('SXB',  {'BCOEIC'  ,'4'      ,'02'    ,'03'       ,'Conta'        ,""           ,""           ,"A6_NUMCON"      })
o:TableData('SXB',  {'BCOEIC'  ,'4'      ,'02'    ,'04'       ,'Nome'         ,""           ,""           ,"A6_NREDUZ"      })
o:TableData('SXB',  {'BCOEIC'  ,'5'      ,'01'    ,""         ,""             ,""           ,""           ,"SA6->A6_COD"    })
o:TableData('SXB',  {'BCOEIC'  ,'5'      ,'02'    ,""         ,""             ,""           ,""           ,"SA6->A6_AGENCIA"})
o:TableData('SXB',  {'BCOEIC'  ,'5'      ,'03'    ,""         ,""             ,""           ,""           ,"SA6->A6_NUMCON" })
o:TableData('SXB',  {'BCOEIC'  ,'5'      ,'04'    ,""         ,""             ,""           ,""           ,"SA6->A6_NREDUZ" })

o:TableStruct("SX3",{"X3_CAMPO"    ,"X3_F3"     },2)
o:TableData("SX3"  ,{"WB_BANCO"    ,"BCOEIC"    })

//LRS - 16/03/2017
o:TableStruct("SX3",{"X3_CAMPO"   , "X3_CBOX"    ,"X3_RELACAO","X3_USADO"    ,"X3_RESERV" },2)
o:TableData("SX3"  ,{'W3_SOFTWAR' , '1=Sim;2=Não','"2"'       ,TODOS_MODULOS ,USO           })

//LRS - 23/03/2017
o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_USADO"   },2)
o:TableData("SX3"  ,{"W3_FLUXO"   ,TODOS_MODULOS})

//LRS - 28/03/2017
o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_RELACAO"   },2)
o:TableData("SX3"  ,{"EXJ_MOTNIF" ,""})

//WHRS - 31/03/2017 TE-4966 507485 / 506246 / MTRADE-607 - Cotação de moedas
o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                 ,"X6_DSCSPA" ,"X6_DSCENG" ,"X6_DESC1"                             ,"X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME","X6_VALID", "X6_INIT", "X6_DEFPOR", "X6_DEFSPA", "X6_DEFENG"},1)
o:TableData("SX6"  ,{"  "       ,"MV_EIC0067" ,"C"      ,"Sincronizar a cotação de moedas pelo módulo",""          ,""          ,"SIGAEIC.  Opção 1: SIM, opção 2: NÃO" ,            ,            ,""        ,""          ,""          ,""          ,            ,            ,"S"        ,"S"      ,""        , ""       , ""         , ""         , ""         })

//LRS - 25/04/2017
o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_VISUAL"   },2)
o:TableData("SX3"  ,{"WT_FORN"   ,"A"})
o:TableData("SX3"  ,{"WT_FORLOJ" ,"A"})


//Alterado para .T. MFR MTRADE-1011 TE-5740 20/06/2017
o:TableStruct("SX3",{"X3_CAMPO"    ,"X3_WHEN" },2)
o:TableData("SX3"  ,{"EW4_FRETEI"  ,".T."     })
o:TableData("SX3"  ,{"EW4_SEGURO"  ,".T."     })
o:TableData("SX3"  ,{"EW4_INLAND"  ,".T."     })
o:TableData("SX3"  ,{"EW4_PACKIN"  ,".T."     })
o:TableData("SX3"  ,{"EW4_DESCON"  ,".T."     })

o:TableStruct("SIX",{"INDICE","ORDEM" ,"SHOWPESQ"})
o:TableData("SIX"  ,{"EW4"   ,"1"     ,"S" })
o:TableData("SIX"  ,{"EW4"   ,"2"     ,"S" })

//NCF - 22/06/2017
o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_FOLDER"   },2)
o:TableData("SX3"  ,{"EIJ_ALPISM","7"})

Return nil


/*
Funcao                     : UPDEIC016
Parametros                 : Objeto de update PAI
Retorno                    : Nenhum
Objetivos                  : Atualização de dicionários e helps
Autor       			      : 
Data/Hora   			      : 
*/
Function UPDEIC016(o)

   //Dicionário de Campos
   o:TableStruct("SX3", {"X3_ARQUIVO", "X3_CAMPO"  , "X3_VALID"                                  , "X3_F3"}, 2)
   o:TableData("SX3"  , {"SW4"       , "W4_INCOTER", 'Vazio() .Or. ExistCpo("SYJ",M->W4_INCOTER)', "SYJ"  }) //wfs - digitado na 12.1.18

   //Dicionário de Consultas
   o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"    ,"XB_DESCSPA" ,"XB_DESCENG" ,"XB_CONTEM"      })
   //Vias de transporte
   o:TableData('SXB',  {'EOD'     ,'6'      ,'01'    ,""         ,""             ,""           ,""           ,"#CV100Filtro('W2_ORIGEM')" }) //wfs - digitado na 12.1.18
   o:TableData('SXB',  {'EDE'     ,'6'      ,'01'    ,""         ,""             ,""           ,""           ,"#CV100Filtro('W2_DEST')" }) //wfs - digitado na 12.1.18

Return

/*
Função     : AtuTE1101()
Objetivo   : Atualização do Status do campo WZ_BASENFT
Retorno    : 
Autor      : Tiago Henrique Tudisco dos Santos - THTS
Data       : 07/06/2017
*/
Static Function AtuTE1101()
Local aSM0:= {}
Local nCont, cOldFilial

Begin Sequence

    cOldFilial:= cFilAnt
    aSM0:= FWLoadSM0()
    
    For nCont:= 1 To Len(aSM0)
        If aSm0[nCont][1] == cEmpAnt
            cFilAnt:= aSm0[nCont][2]
            updTE1101(cFilAnt)
        EndIf
    Next

    cFilAnt:= cOldFilial

End Sequence

Return

/*
Função     : updTE1101()
Objetivo   : Query para atualização, por filial
Retorno    : 
Autor      : Tiago Henrique Tudisco dos Santos - THTS
Data       : 07/06/2017
*/
Static Function updTE1101(cFil)
Local cQuery

   cQuery:= "Select R_E_C_N_O_ RECNO From " + RetSqlName("SWZ") + " WHERE WZ_BASENFT = ' ' "
   If TcSrvType() <> "AS/400"
      cQuery += " AND D_E_L_E_T_ <> '*'"
   EndIf

   cQuery:= ChangeQuery(cQuery)
   TcQuery cQuery Alias "TMPSZW" New

    While TMPSZW->(!Eof())
        SWZ->(dbGoTo(TMPSZW->(RECNO)))
        SWZ->(RecLock("SWZ", .F.))
        SWZ->WZ_BASENFT := '3' //Nao Configurado
        SWZ->(MsUnlock())
  
        TMPSZW->(DBSkip())
   EndDo

   TMPSZW->(DBCloseArea())
Return
