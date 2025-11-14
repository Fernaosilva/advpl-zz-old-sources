#Include 'Protheus.ch'
#Include "Average.ch"
#Include "TOPCONN.CH"

/*
Funcao                     : UPDEEC003
Parametros                 : Objeto de update PAI
Retorno                    : Nenhum
Objetivos                  : Atualização de dicionários e helps
Autor       			      : Lucas Raminelli - LRS
Data/Hora   			      : 10/03/2015 - 16:30
Data/Hora Ultima alteração : LRS - 10/03/2015 - 16:30
Revisao                    :
Obs.                       :
*/

Function UPDEEC003(o)

//LGS-11/03/2015 - Atualização do X3_Relação para não apresentar erro fatal na alteração do Pedido e Embarque de Exportação.
o:TableStruct("SX3"  ,{"X3_CAMPO"   ,"X3_RELACAO", "X3_ORDEM"},2)
o:TableData  ("SX3"  ,{"EE8_DESOPE" ,"Posicione('EJ0',1,xFilial('EJ0') + EE8->EE8_CODOPE ,'EJ0_DESC')",   })
o:TableData  ("SX3"  ,{"EE9_DESOPE" ,"Posicione('EJ0',1,xFilial('EJ0') + EE9->EE9_CODOPE ,'EJ0_DESC')",   })
o:TableData  ("SX3"  ,{"EE7_IMLOJA" ,                                                                 , 15})

//LRS - 31/03/2015
o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"  ,"XB_DESCSPA" ,"XB_DESCENG" ,"XB_CONTEM"                                                                               ,"XB_WCONTEM"})
o:TableData("SXB"  ,{ "EEQ"    , "1"     ,"01"    ,"DB"       ,"FFC"        ,"FFC"        ,"FFC"        ,"EEQ"                                                                                     ,            })
o:TableData("SXB"  ,{ "EEQ"    , "2"     ,"01"    ,"02"       ,"Nr. FFC"    ,"Nr. FFC"    ,"Nr. FFC"    ,""                                                                                        ,            })
o:TableData("SXB"  ,{ "EEQ"    , "4"     ,"01"    ,"01"       ,"FFC"        ,"FFC"        ,"FFC"        ,"EEQ->EEQ_FFC"                                                                            ,            })
o:TableData("SXB"  ,{ "EEQ"    , "4"     ,"01"    ,"02"       ,"Processo"   ,"Proceso"    ,"Process"    ,"EEQ->EEQ_PREEMB"                                                                         ,            })
o:TableData("SXB"  ,{ "EEQ"    , "4"     ,"01"    ,"03"       ,"Parcela"    ,"Cuota"      ,"Installment","EEQ->EEQ_PARC"                                                                           ,            })
o:TableData("SXB"  ,{ "EEQ"    , "4"     ,"01"    ,"04"       ,"Vencimento" ,"Vencimiento","Due Date"   ,"EEQ->EEQ_VCT"                                                                            ,            })
o:TableData("SXB"  ,{ "EEQ"    , "5"     ,"01"    ,""         ,""           ,""           ,""           ,"EEQ->EEQ_FFC"                                                                            ,            })
o:TableData("SXB"  ,{ "EEQ"    , "6"     ,"01"    ,""         ,""           ,""           ,""           ,'If(EEQ->(FieldPos("EEQ_TPPROC"))>0 .And. Type("cTpReg") == "C",EEQ_TPPROC == cTpReg,.T.)',            })

//LGS - 08/04/2015 - Erro no Release 003 e 004
o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"       ,"XB_DESCSPA"      ,"XB_DESCENG"   ,"XB_CONTEM"                                                                               ,"XB_WCONTEM"})
o:TableData("SXB"  ,{ "EEA"    , "1"     ,"01"    ,"DB"       ,"Atividades"      ,"Actividades"     ,"Activities"   ,'EEAIf(cOcorre=="P",EEA->EEA_FASE=="2",If(cOcorre=="Q",EEA->EEA_FASE=="3",))'             ,            })
o:TableData("SXB"  ,{ "EEA"    , "2"     ,"01"    ,"01"       ,"Codigo Atividade","Codigo Actividad","Activity Code",""                                                                                        ,            })
o:TableData("SXB"  ,{ "EEA"    , "4"     ,"01"    ,"01"       ,"Codigo"          ,"Codigo"          ,"Code"         ,"EEA->EEA_COD"                                                                            ,            })
o:TableData("SXB"  ,{ "EEA"    , "4"     ,"01"    ,"02"       ,"Titulo"          ,"Titulo"          ,"Title"        ,"EEA->EEA_TITULO"                                                                         ,            })
o:TableData("SXB"  ,{ "EEA"    , "5"     ,"01"    ,""         ,""                ,""                ,""             ,"EEA->EEA_COD"                                                                            ,            })

//GFP - 29/06/2015
o:TableStruct("SX3",{"X3_CAMPO"      ,"X3_USADO"   },2)
o:TableData("SX3"  ,{"EYM_ALTTRN"    ,TODOS_MODULOS})
o:TableData("SX3"  ,{"EYM_NAVIO"     ,TODOS_MODULOS})
o:TableData("SX3"  ,{"EYM_VIAGEM"    ,TODOS_MODULOS})
o:TableData("SX3"  ,{"EYM_ETD"       ,TODOS_MODULOS})
o:TableData("SX3"  ,{"EYM_FILE"      ,TODOS_MODULOS})
o:TableData("SX3"  ,{"EYM_STATUS"    ,TODOS_MODULOS})
o:TableData("SX3"  ,{"EYM_USER"      ,TODOS_MODULOS})
o:TableData("SX3"  ,{"EYM_PROC"      ,TODOS_MODULOS})
o:TableData("SX3"  ,{"EYM_DATA"      ,TODOS_MODULOS})
o:TableData("SX3"  ,{"EYM_HORA"      ,TODOS_MODULOS})
o:TableData("SX3"  ,{"EYM_DTENV"     ,TODOS_MODULOS})
o:TableData("SX3"  ,{"EYM_HRENV"     ,TODOS_MODULOS})
o:TableData("SX3"  ,{"EYM_DTREC"     ,TODOS_MODULOS})
o:TableData("SX3"  ,{"EYM_HRREC"     ,TODOS_MODULOS})
o:TableData("SX3"  ,{"EYM_DATABK"    ,TODOS_MODULOS})
o:TableData("SX3"  ,{"EYM_HORABK"    ,TODOS_MODULOS})
o:TableData("SX3"  ,{"EYM_ID_DOC"    ,TODOS_MODULOS})
o:TableData("SX3"  ,{"EYM_ST_MES"    ,TODOS_MODULOS})
o:TableData("SX3"  ,{"EYM_BOOK"      ,TODOS_MODULOS})
o:TableData("SX3"  ,{"EYM_BKINTT"    ,TODOS_MODULOS})
o:TableData("SX3"  ,{"EYM_SHIPID"    ,TODOS_MODULOS})

Return Nil

/*
Funcao                     : UPDEEC004
Parametros                 : Objeto de update PAI
Retorno                    : Nenhum
Objetivos                  : Atualização de dicionários e helps
Autor       			   : Laercio Junior - LGS
Data/Hora   			   : 08/04/2015
Data/Hora Ultima alteração : LRS - 03/06/2015
Revisao                    :
Obs.                       :
*/
Function UPDEEC004(o)
Local cContem :=  "ED3->((IF(type('cIt')=='C',ED3_PROD$cIt,ED3_PROD==M->EE9_COD_I)"+;
	".or.LEFT(ED3_NCM,8)==Left(M->EE9_POSIPI, 8)) .and.((ED3_SALDO>0.and.ED3_SALNCM>0)"+;
    ".and.ED3_DT_VAL>=DDATABASE).and.POSICIONE('ED0',2,xFilial('ED0')+ED3_AC,'ED0_MODAL')=='1')" //LRS - 03/06/2015
Local aOrd := SaveOrd("SX9") //MCF - 27/06/2015

SX9->(DbSetOrder(1))
If SX9->(DbSeek("SYE"))
   Do While SX9->(!Eof()) .And. SX9->X9_DOM == "SYE"
      If SX9->X9_ENABLE == "S"
         SX9->(RecLock("SX9",.F.))
         SX9->X9_USEFIL := "N"
         SX9->X9_ENABLE := "N"
         SX9->(MsUnlock())
      EndIf
      SX9->(DbSkip())
   Enddo
EndIf

RestOrd(aOrd,.T.)

//LGS - 08/04/2015 - Erro no Release 003 e 004
o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"       ,"XB_DESCSPA"      ,"XB_DESCENG"   ,"XB_CONTEM"                                                                               ,"XB_WCONTEM"})
o:TableData("SXB"  ,{ "EEA"    , "1"     ,"01"    ,"DB"       ,"Atividades"      ,"Actividades"     ,"Activities"   ,'EEAIf(cOcorre=="P",EEA->EEA_FASE=="2",If(cOcorre=="Q",EEA->EEA_FASE=="3",))'             ,            })
o:TableData("SXB"  ,{ "EEA"    , "2"     ,"01"    ,"01"       ,"Codigo Atividade","Codigo Actividad","Activity Code",""                                                                                        ,            })
o:TableData("SXB"  ,{ "EEA"    , "4"     ,"01"    ,"01"       ,"Codigo"          ,"Codigo"          ,"Code"         ,"EEA->EEA_COD"                                                                            ,            })
o:TableData("SXB"  ,{ "EEA"    , "4"     ,"01"    ,"02"       ,"Titulo"          ,"Titulo"          ,"Title"        ,"EEA->EEA_TITULO"                                                                         ,            })
o:TableData("SXB"  ,{ "EEA"    , "5"     ,"01"    ,""         ,""                ,""                ,""             ,"EEA->EEA_COD"                                                                            ,            })

//LRS - 01/06/2015
o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"       ,"X3_USADO"   },2)
o:TableData("SX3"  ,{"EEC"       , "L7"     , "EEC_INFGER"    ,TODOS_MODULOS})
o:TableData("SX3"  ,{"EEC"       , "L8"     , "EEC_VMINGE"    ,TODOS_MODULOS})

//LRS - 03/06/2015
o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI" ,"XB_DESCSPA","XB_DESCENG" ,"XB_CONTEM"})
o:TableData("SXB"  ,{"EI1"     ,"6"      ,""      ,""         ,""          ,""          ,""           ,cContem    })

//MCF - 08/06/2015
o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_RELACAO"                         },2)
o:TableData  ("SX3",{"Y5_VM_OBS" ,"EasyMSMM(SY5->Y5_OBS,60,,,,,,,,,,)" })

Return Nil

/*
Funcao                     : UPDEEC005
Parametros                 : Objeto de update PAI
Retorno                    : Nenhum
Objetivos                  : Atualização de dicionários e helps
Autor       			      : Lucas Raminelli - LRS
Data/Hora   			      : 07/07/2015 - 08:30
Data/Hora Ultima alteração :
Revisao                    :
Obs.                       :
*/
Function UPDEEC005(o)
Local aOrd := {}
//LRS - 07/07/2015 - Deletar registros na SXB
SXB->( DBSetOrder(1) )
If SXB->(dbSeek("EYY   "+"5"+"02"))
   RecLock("SXB", .F.)
   SXB->(dbdelete())
EndIF

If SXB->(dbSeek("EYY   "+"5"+"03"))
   RecLock("SXB", .F.)
   SXB->(dbdelete())
EndIF

If SXB->(dbSeek("EYY   "+"5"+"04"))
   RecLock("SXB", .F.)
   SXB->(dbdelete())
EndIF

aOrd := SaveOrd("SX7")
If SX7->(DbSeek("EE9_PERCOM"+"001")) //LRS - 27/07/2014
   IF SX7->X7_CONDIC <> ".F."
	  Reclock("SX7",.F.)
      SX7->X7_CONDIC := ".F."
      SX7->( MSUnlock() )
   ENDIF
EndIF
RestOrd(aOrd,.T.)

//LRS - 27/07/2014
o:TableStruct("SX3" ,{"X3_ARQUIVO","X3_CAMPO"  ,"X3_VALID"                               ,"X3_VISUAL","X3_CONTEXT","X3_WHEN"            },2)
o:TableData(   "SX3",{"EE8"       ,"EE8_VLCOM" ,'Positivo() .AND. AP100CRIT("EE8_VLCOM")',"A"        ,"R"         ,'AP100W("EE8_VLCOM")'})
o:TableData(   "SX3",{"EE9"       ,"EE9_VLCOM" ,'Positivo() .AND. EECVLEE9("EE9_VLCOM")' ,"A"        ,"R"         ,'AP100W("EE9_VLCOM")'})

o:TableStruct("SX3" ,{"X3_ARQUIVO","X3_CAMPO"  ,"X3_VALID"                                },2)
o:TableData(   "SX3",{"EE8"       ,"EE8_PERCOM",'Positivo() .AND. AP100CRIT("EE8_PERCOM")'})
o:TableData(   "SX3",{"EE9"       ,"EE9_PERCOM",'Positivo() .AND. EECVLEE9("EE9_PERCOM") '})

//LGS - 08/04/2015
o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"       ,"XB_DESCSPA"      ,"XB_DESCENG"   ,"XB_CONTEM"           ,"XB_WCONTEM"})
o:TableData("SXB"  ,{ "MOT"    , "1"     ,"01"    ,"RE"       ,"Motivos"         ,"Motivos"         ,"Reasons"      ,'EEQ'                 ,            })
o:TableData("SXB"  ,{ "MOT"    , "2"     ,"01"    ,"01"       ,""                ,""                ,""             ,"AF500MOTBAIXA()"     ,            })
o:TableData("SXB"  ,{ "MOT"    , "5"     ,"01"    ,""         ,""                ,""                ,""             ,"&(ReadVar())"        ,            })

o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_F3" },2)
o:TableData  ("SX3",{"EC6_MOTBX" ,"MOT"   })

Return Nil

/*
Funcao                     : UPDEEC006
Parametros                 : Objeto de update PAI
Retorno                    : Nenhum
Objetivos                  : Atualização de dicionários e helps
Autor       			      : Guilherme Fernandes Pilan - GFP
Data/Hora   			      : 11/09/2015 :: 17:06
Data/Hora Ultima alteração :
Revisao                    :
Obs.                       :
*/
Function UPDEEC006(o)
Local aOrd := SaveOrd("SX3")

o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_VALID" },2)
o:TableData  ("SX3",{"EEQ_DTNEGO" ,"AF200VALID('EEQ_DTNEGO')"   })

SX3->(DbSetOrder(2)) //LRS - 13/10/2015
IF SX3->(DBSeek("EE9_UNPRC"))
   SX3->(RecLock("SX3", .F.))
   SX3->X3_VALID := StrTran(Upper(SX3->X3_VALID), "AP104GATPRECO()", "Ap104GatPreco(,.F.)")
   SX3->(MsUnlock())
EndIf

AjustaEEQ(o)  // GFP - 16/10/2015

RestOrd(aOrd,.T.)
Return Nil

/*
Funcao                     : UPDEEC007
Parametros                 : Objeto de update PAI
Retorno                    : Nenhum
Objetivos                  : Atualização de dicionários e helps
Autor       			   : Lucas Raminelli LRS
Data/Hora   			   : 13/10/2015
Data/Hora Ultima alteração :
Revisao                    :
Obs.                       :
*/
Function UPDEEC007(o)
Local aOrd := SaveOrd("SX3") , aOrdSXB := {}

SX3->(DbSetOrder(2)) //LRS - 13/10/2015
IF SX3->(DBSeek("EE9_UNPRC"))
   SX3->(RecLock("SX3", .F.))
   SX3->X3_VALID := StrTran(Upper(SX3->X3_VALID), "AP104GATPRECO()", "Ap104GatPreco(,.F.)")
   SX3->(MsUnlock())
EndIf

//LRS - 20/10/2015 - alteração no campo SC6
o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_USADO"},2)
o:TableData('SX3'  ,{'C6_OPC'    ,TODOS_MODULOS})

AjustaEEQ(o)  // GFP - 16/10/2015

//MCF - 02/09/2015 - Correção teste sistemico
o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"       ,"XB_DESCSPA"      ,"XB_DESCENG"   ,"XB_CONTEM"              ,"XB_WCONTEM"})
o:TableData("SXB"  ,{ "EEA"    , "1"     ,"01"    ,"DB"       ,"Atividades"      ,"Actividades"     ,"Activities"   ,'EEA'                    ,            })
o:TableData("SXB"  ,{ "EEA"    , "2"     ,"01"    ,"01"       ,"Codigo Atividade","Codigo Actividad","Activity Code",""                       ,            })
o:TableData("SXB"  ,{ "EEA"    , "4"     ,"01"    ,"01"       ,"Codigo"          ,"Codigo"          ,"Code"         ,"EEA->EEA_COD"           ,            })
o:TableData("SXB"  ,{ "EEA"    , "4"     ,"01"    ,"02"       ,"Titulo"          ,"Titulo"          ,"Title"        ,"EEA->EEA_TITULO"        ,            })
o:TableData("SXB"  ,{ "EEA"    , "5"     ,"01"    ,""         ,""                ,""                ,""             ,"EEA->EEA_COD"           ,            })
o:TableData("SXB"  ,{ "EEA"    , "6"     ,"01"    ,""         ,""                ,""                ,""             ,"#AP100FilEEA(cOcorre)"  ,            })

o:TableStruct('SX2',{'X2_CHAVE','X2_UNICO'                                    })
o:TableData  ('SX2',{"EEJ"     ,'EEJ_FILIAL+EEJ_PEDIDO+EEJ_OCORRE+EEJ_TIPOBC' })

o:TableStruct("SX7",{'X7_CAMPO'   ,'X7_SEQUENC','X7_REGRA'     ,'X7_CDOMIN'  ,'X7_TIPO' ,'X7_SEEK' ,'X7_ALIAS' ,'X7_ORDEM' ,'X7_CHAVE'                    ,'X7_CONDIC' ,'X7_PROPRI'})
o:TableData  ('SX7',{'EE7_IMPORT' ,'010'       ,'SA1->A1_NOME' ,'EE7_IMPODE' ,'P'       ,'S'       ,'SA1'      ,1          ,'xFilial("SA1")+M->EE7_IMPORT',            ,'S'        })

o:TableStruct("SX7",{'X7_CAMPO'   ,'X7_SEQUENC','X7_REGRA'        ,'X7_CDOMIN','X7_CONDIC'          })
o:TableData  ('SX7',{'EE7_IMPORT' ,'002'       ,'AP102ViaTrans()' ,'EE7_VIA'  ,'AP102ViaTrans(.T.)' })

o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_F3" ,"X3_VALID"                     ,"X3_TRIGGER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG"},2)
o:TableData( "SX3", {"A2_ID_FBFN" ,"48"    ,"AC115ValCpo('A2_ID_FBFN')"    ,""          ,""       ,""          ,""          })

o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_ORDEM" },2)
o:TableData  ("SX3",{"EE7_IMPORT" ,"13"       })
o:TableData  ("SX3",{"EE7_IMLOJA" ,"14"       })
o:TableData  ("SX3",{"EE7_IMPODE" ,"15"       })
o:TableData  ("SX3",{"EE7_TABPRE" ,"16"       })
o:TableData  ("SX3",{"EE7_STTDES" ,"17"       })
o:TableData  ("SX3",{"EE7_MOTSIT" ,"18"       })
o:TableData  ("SX3",{"EE7_DSCMTS" ,"19"       })

o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_ORDEM" },2)
o:TableData  ("SX3",{"EEC_IMPORT" ,"11"       })
o:TableData  ("SX3",{"EEC_IMLOJA" ,"12"       })
o:TableData  ("SX3",{"EEC_IMPODE" ,"13"       })
o:TableData  ("SX3",{"EEC_STTDES" ,"14"       })
o:TableData  ("SX3",{"EEC_MOTSIT" ,"15"       })
o:TableData  ("SX3",{"EEC_DSCMTS" ,"16"       })

o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_VALID"                                   ,"X3_RELACAO"  ,"X3_BROWSE","X3_INIBRW"                ,"X3_CBOX"                                               },2)
o:TableData("SX3"  ,{"EE7_AMOSTR","PERTENCE('124').AND.AP100CRIT('EE7_AMOSTR')","'2'"         ,"N"        ,                           ,"1=Sim – Sem Faturamento;2=Não;4=Sim – Com Faturamento" })
o:TableData("SX3"  ,{"EE7_VM_AMO",                                             ,              ,"S"        ,"AP102IniBrw('EE7_AMOSTR')",                                                        })
o:TableData("SX3"  ,{"EEC_AMOSTR","PERTENCE('124').AND.AE100CRIT('EEC_AMOSTR')","'2'"         ,"N"        ,                           ,"1=Sim – Sem Faturamento;2=Não;4=Sim – Com Faturamento" })
o:TableData("SX3"  ,{"EEC_VM_AMO",                                             ,              ,"S"        ,"AP102IniBrw('EEC_AMOSTR')",                                                        })

o:TableStruct("SX7",{'X7_CAMPO'   ,'X7_SEQUENC','X7_CONDIC'      },1)
o:TableData  ('SX7',{'EE7_IMPORT' ,'008'       ,'AP102CondGat()' })
o:TableData  ('SX7',{'EEC_IMPORT' ,'008'       ,'AP102CondGat()' })

o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_VALID"      },2)
o:TableData  ("SX3",{"YE_MOEDA"   ,"At140ValInt()" })

o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                     ,"X6_DSCSPA"                                      ,"X6_DSCENG"                                      ,"X6_DESC1"                                     ,"X6_DSCSPA1"                                   ,"X6_DSCENG1"                                   ,"X6_DESC2"                               ,"X6_DSCSPA2"                             ,"X6_DSCENG2"                              ,"X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
o:TableData("SX6"  ,{"  "       ,"MV_EEC0041" ,"L"      ,"Desabilita a pergunta se deseja vincular um"    ,"Desabilita a pergunta se deseja vincular um"    ,"Desabilita a pergunta se deseja vincular um"    ,"embarque a uma carta de crédito caso não haja","embarque a uma carta de crédito caso não haja","embarque a uma carta de crédito caso não haja","saldo disponível na carta de crédito"   ,"saldo disponível na carta de crédito"   ,"saldo disponível na carta de crédito"    ,".F."       ,".F."       ,".F."       ,".T."      ,"S"      })
o:TableData("SX6"  ,{"  "       ,"MV_EEC0042" ,"L"      ,"Permite a compensação dos embarques que possuam","Permite a compensação dos embarques que possuam","Permite a compensação dos embarques que possuam","adiantamento, valores .T. ou .F."             ,"adiantamento, valores .T. ou .F."             ,"adiantamento, valores .T. ou .F."             ,""                                       ,""                                       ,""                                        ,".F."       ,".F."       ,".F."       ,".T."      ,"S"      })
o:TableData("SX6"  ,{"  "       ,"MV_EEC0043" ,"L"      ,"Caso habilitado, cria um pedido de compras"     ,"Caso habilitado, cria um pedido de compras"     ,"Caso habilitado, cria um pedido de compras"     ,"para cada despesa nacional e desabilita a"    ,"para cada despesa nacional e desabilita a"    ,"criação de um titulo no financeiro."          ,"criação de um titulo no financeiro."    ,"criação de um titulo no financeiro."    ,"criação de um titulo no financeiro."     ,".F."       ,".F."       ,".F."       ,".T."      ,"S"      })
o:TableData("SX6"  ,{"  "       ,"MV_EEC0044" ,"C"      ,"Define a condição de pagamento padrão para"     ,"Define a condição de pagamento padrão para"     ,"Define a condição de pagamento padrão para"     ,"os pedidos de compras criados para as"        ,"os pedidos de compras criados para as"        ,"os pedidos de compras criados para as"        ,"despesas nacionais (módulo de compras).","despesas nacionais (módulo de compras).","despesas nacionais (módulo de compras)." ,""          ,""          ,""          ,".T."      ,"S"      })

o:TableStruct('SX3',{'X3_ARQUIVO','X3_ORDEM','X3_CAMPO'    ,'X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO','X3_TITSPA','X3_TITENG','X3_DESCRIC'       ,'X3_DESCSPA'       ,'X3_DESCENG'       ,'X3_PICTURE','X3_VALID','X3_USADO'     ,'X3_RELACAO','X3_F3','X3_NIVEL','X3_RESERV','X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL','X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX','X3_CBOXSPA','X3_CBOXENG','X3_PICTVAR','X3_WHEN','X3_INIBRW','X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD'})
o:TableData("SX3"  ,{"EET"       ,"43"      ,"EET_PEDCOM"  ,"C"      ,6           ,0           ,"Ped.Com." ,"Ped.Com." ,"Ped.Com." ,"Pedido de Compras","Pedido de Compras","Pedido de Compras",""          ,""        , TODOS_MODULOS ,""          ,""     ,""        ,""         ,""        ,""          ,""         ,""         , "V"       ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,""          ,""         ,""         ,""          ,""         })
//o:TableData("SX3"  ,{'SYB'       ,'62'      ,'YB_PRODUTO'  ,'C'      ,AVSX3("B1_COD",3) ,0     ,'Cod.Produto','Cod.Produto','Cod.Produto','Codigo do Produto','Codigo del Producto','Product Code','@!'     ,'ExistCpo("SB1")',TODOS_MODULOS,''     ,'PRT'  ,1         ,NOME+TIPO+TAM+DEC,''       ,''           ,''          ,'S'         ,'A'          ,'R'         ,''            ,''          ,''                             ,''          ,''          ,''           ,''        ,''          ,'030'       ,''          ,'S'        ,''          ,''         ,'S'        ,'N'        ,'N'       })

o:TableStruct("EYC",{"EYC_FILIAL"   ,"EYC_CODAC","EYC_CODINT","EYC_CODEVE","EYC_CODSRV","EYC_CONDIC"                },1)
o:TableData("EYC"  ,{xFilial("EYC") ,"015"      ,"001"       ,"001"       ,"012"       ,"!GetMv('MV_EEC0043',,.F.)" })
o:TableData("EYC"  ,{xFilial("EYC") ,"016"      ,"001"       ,"001"       ,"013"       ,"!GetMv('MV_EEC0043',,.F.)" })
o:TableData("EYC"  ,{xFilial("EYC") ,"015"      ,"001"       ,"002"       ,"017"       ,"GetMv('MV_EEC0043',,.F.)"  })
o:TableData("EYC"  ,{xFilial("EYC") ,"016"      ,"001"       ,"002"       ,"018"       ,"GetMv('MV_EEC0043',,.F.)"  })

//UE_CERT_ORI() //LGS-06/11/2015
   //NCF - Ajustes para rotina de câmbio com movimentação no exterior.
   o:TableStruct("SX3",{"X3_CAMPO"    ,"X3_WHEN"              },2)
   o:TableData("SX3"  ,{"EEQ_SOL"     ,"AF200W('EEQ_SOL')"      })
   o:TableData("SX3"  ,{"EEQ_DTNEGO"  ,"AF200W('EEQ_DTNEGO')"   })
   o:TableData("SX3"  ,{"EEQ_PGT"     ,"AF200W('EEQ_PGT')"      })
   o:TableData("SX3"  ,{"EEQ_TX"      ,"AF200W('EEQ_TX')"       })
   o:TableData("SX3"  ,{"EEQ_EQVL"    ,"AF200W('EEQ_EQVL')"     })
   o:TableData("SX3"  ,{"EEQ_DTCE"    ,"AF200W('EEQ_DTCE')"     })

   o:TableStruct("SX3",{"X3_CAMPO"    ,"X3_VALID"               },2)
   o:TableData("SX3"  ,{"EEQ_MODAL"   ,"AF200VALID('EEQ_MODAL')"  })
   o:TableData("SX3"  ,{"EEQ_DTCE"    ,"AF200VALID('EEQ_DTCE')"   })

   o:TableStruct("SX7",{"X7_CAMPO"   ,"X7_SEQUENC","X7_REGRA"                                                                                    ,"X7_CDOMIN" ,"X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC"                                ,"X7_PROPRI"},1)
   o:TableData("SX7"  ,{"EEQ_BCOEXT" ,"001"       ,'BCOAGE(M->EEQ_BCOEXT)'                                                                       ,            ,         ,         ,          ,          ,          ,                                           ,           }  )

   o:TableStruct("SIX",{"INDICE","ORDEM" ,"CHAVE"                                                                    ,"DESCRICAO"                                                           })
   o:TableData("SIX"  ,{"EES"   ,"1"     ,"EES_FILIAL+EES_PREEMB+EES_NRNF+EES_SERIE+EES_PEDIDO+EES_SEQUEN+EES_FATSEQ","Processo + Nota Fiscal + Serie + Pedido + Sequencia + Seq.It.NF.Fa " })

//MCF - 22/12/2015
o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_VALID"                             },2)
o:TableData("SX3"  ,{"EEC_CONSIG" ,"AE100CRIT('EEC_CONSIG')"              })
o:TableData("SX3"  ,{"EEC_COLOJA" ,"VAZIO() .OR. AE100CRIT('EEC_COLOJA')" })

o:TableStruct("SX3",{"X3_CAMPO"    ,"X3_ORDEM"  },2)
o:TableData("SX3"  ,{"EEC_FORNDE"  ,"32"        })
o:TableData("SX3"  ,{"EEC_CONSIG"  ,"33"        })
o:TableData("SX3"  ,{"EEC_COLOJA"  ,"34"        })
o:TableData("SX3"  ,{"EEC_CONSDE"  ,"35"        })
o:TableData("SX3"  ,{"EEC_RESPON"  ,"36"        })
o:TableData("SX3"  ,{"EEC_LICIMP"  ,"20"        })//LGS-02/02/2016
o:TableData("SX3"  ,{"EEC_CLIENT"  ,"21"        })
o:TableData("SX3"  ,{"EEC_DTLIMP"  ,"20"        })
o:TableData("SX3"  ,{"EEC_EXPORT"  ,"28"        })
o:TableData("SX3"  ,{"EEC_CLIEDE"  ,"27"        })

o:TableStruct("SX7",{"X7_CAMPO"   ,"X7_SEQUENC","X7_REGRA"       ,"X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC"            },1)
o:TableData("SX7"  ,{"EEC_CONSIG" ,"001"       ,'AE102ConLoja()' ,"N"      ,""        ,          ,""        ,"Empty(M->EEC_COLOJA)" }  )

//MCF - 29/12/2015
o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_GRPSXG" },2)
o:TableData("SX3"  ,{"EET_LOJAF" ,"002"       })

//LRS - 20/01/2016
o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_WHEN" },2)
o:TableData("SX3"  ,{"EY4_CODBOL" ,"Inclui"  })

o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_WHEN" },2)
o:TableData("SX3"  ,{"EY4_COD" ,"Inclui"  })

//MCF - 30/12/2015
o:TableStruct("SX3",{"X3_CAMPO" ,"X3_PICTURE" },2)
o:TableData("SX3"  ,{"EXL_EMFR" ,"@!"         })

//MCF - 26/02/2016
o:TableStruct("SX7",{"X7_CAMPO" ,"X7_SEQUENC" ,"X7_REGRA"                           })
o:TableData  ('SX7',{'EEQ_PGT'  ,'001'        ,'BUSCATAXA(M->EEQ_MOEDA,M->EEQ_PGT)' })

//MCF - 17/05/2016
o:TableStruct("SX7",{"X7_CAMPO" ,"X7_SEQUENC" ,"X7_CONDIC"           })
o:TableData  ('SX7',{'EEQ_TX'   ,'002'        ,'Type("lIsEmb")=="L"' })

RestOrd(aOrd,.T.)

//LRS - 27/01/2016
aOrdSXB := SaveOrd("SXB")
SXB->( DBSetOrder(1))
If SXB->(dbSeek("Y6B   "+"3"+"01"))
	RecLock("SXB",.F.)
	SXB->XB_CONTEM := "01#SI101RE('EER',0,3)"
	SXB->(MsUnlock())
Else
   o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"    ,"XB_DESCSPA"    ,"XB_DESCENG" ,"XB_CONTEM"              ,"XB_WCONTEM"})
   o:TableData  ("SXB",{"Y6B"     ,"3"      ,"01"    ,"01"       ,"Cadastra Novo","Incluye Nuevo" ,"Add New"    ,"01#SI101RE('EER',0,3)"  ,            })
EndIF
RestOrd(aOrdSXB,.T.)

   //LRS - 1/6/2016
   o:TableStruct('SXA',{'XA_ALIAS','XA_ORDEM','XA_DESCRIC'            ,'XA_DESCSPA','XA_DESCENG','XA_PROPRI'})
   o:TableData('SXA',  {'EXJ'    ,'7'        ,'Endereço Complementar ',""          ,""          ,'S'})
   /* NÃO PODE EXISTIR CRIAÇÃO DE CAMPO NO AVUPDATE02, A CRIAÇÃO DEVE SER EFETUADA ATRAVES DO SDFBRA.TXT
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"     ,"X3_TITSPA" ,"X3_TITENG" ,"X3_DESCRIC"               ,"X3_DESCSPA" ,"X3_DESCENG" ,"X3_PICTURE"   ,"X3_VALID"                                                             ,"X3_USADO"    ,"X3_RELACAO","X3_F3" ,"X3_NIVEL","X3_RESERV" ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EXJ"       ,"14"      ,"EXJ_END"    ,"C"      ,40          ,0           ,"Endereço"      ,""          ,""          ,"Endereço do cliente"      ,""           ,""           , "@!"          ,""                                                                     ,TODOS_MODULOS ,""          ,""      ,0         ,USO         ,""        ,""          ,""         ,"N"        ,""         ,""          ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"7"        ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })
   o:TableData("SX3"  ,{"EXJ"       ,"15"      ,"EXJ_BAIRRO" ,"C"      ,30          ,0           ,"Bairro"        ,""          ,""          ,"Bairro do cliente"        ,""           ,""           , "@!"          ,""                                                                     ,TODOS_MODULOS ,""          ,""      ,0         ,USO         ,""        ,""          ,""         ,"N"        ,""         ,""          ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"7"        ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })
   o:TableData("SX3"  ,{"EXJ"       ,"16"      ,"EXJ_COD_ES" ,"C"      ,2           ,0           ,"Cd. Estado"    ,""          ,""          ,"Cod Estado do cliente "   ,""           ,""           , "@!"          ,'ExistCpo("SX5","12"+M->EXJ_COD_ES)'                                   ,TODOS_MODULOS ,""          ,"12"    ,0         ,USO         ,""        ,"S"         ,""         ,"N"        ,""         ,""          ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,"010"      ,"7"        ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })
   o:TableData("SX3"  ,{"EXJ"       ,"17"      ,"EXJ_EST"    ,"C"      ,30          ,0           ,"Estado"        ,""          ,""          ,"Estado do cliente "       ,""           ,""           , "@!"          ,""                                                                     ,TODOS_MODULOS ,""          ,""      ,0         ,USO         ,""        ,""          ,""         ,"N"        ,""         ,""          ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"7"        ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })
   o:TableData("SX3"  ,{"EXJ"       ,"18"      ,"EXJ_COD_MU" ,"C"      ,5           ,0           ,"Cd. Municipio" ,""          ,""          ,"Código do Municipio"      ,""           ,""           , "@99999"      ,'ExistCpo("CC2",M->EXJ_COD_ES+M->EXJ_COD_MU)'                          ,TODOS_MODULOS ,""          ,"CC2SA1",0         ,USO         ,""        ,"S"         ,""         ,"N"        ,""         ,""          ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"7"        ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })
   o:TableData("SX3"  ,{"EXJ"       ,"19"      ,"EXJ_MUN"    ,"C"      ,60          ,0           ,"Municipio"     ,""          ,""          ,"Municipio do cliente"     ,""           ,""           , "@!"          ,""                                                                     ,TODOS_MODULOS ,""          ,""      ,0         ,USO         ,""        ,""          ,""         ,"N"        ,""         ,""          ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"7"        ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })
   o:TableData("SX3"  ,{"EXJ"       ,"20"      ,"EXJ_CEP"    ,"C"      ,8           ,0           ,"CEP"           ,""          ,""          ,"Cod Enderecamento Postal ",""           ,""           , "@R 99999-999","A030Cep()"                                                            ,TODOS_MODULOS ,""          ,""      ,0         ,USO         ,""        ,""          ,""         ,"N"        ,""         ,""          ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"7"        ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })

   aAdd(o:aHelpProb,{"EXJ_END",    {"Endereço do cliente."}})
   aAdd(o:aHelpProb,{"EXJ_BAIRRO", {"Bairro do cliente."}})
   aAdd(o:aHelpProb,{"EXJ_COD_MU", {"Código do Municipio."}})
   aAdd(o:aHelpProb,{"EXJ_MUN",    {"Municipio do cliente."}})
   aAdd(o:aHelpProb,{"EXJ_CEP",    {"Código de endereçamento postal do cliente."}})
   aAdd(o:aHelpProb,{"EXJ_COD_ES", {"Código do Estado do cliente."}})
   aAdd(o:aHelpProb,{"EXJ_EST",    {"Estado do cliente."}})
   */
   o:TableStruct("SX7",{"X7_CAMPO"  ,"X7_SEQUENC","X7_REGRA"     ,"X7_CDOMIN" ,"X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE"                                   ,"X7_CONDIC" ,"X7_PROPRI"})
   o:TableData("SX7"  ,{"EXJ_COD_MU","001"       ,"CC2->CC2_MUN" ,"EXJ_MUN"   ,"P"      ,"S"      ,"CC2"     ,"1"       ,"xFilial('CC2')+M->EXJ_COD_ES+M->EXJ_COD_MU ",""          ,"S"        })

   o:TableStruct("SX7",{"X7_CAMPO"  ,"X7_SEQUENC","X7_REGRA"   ,"X7_CDOMIN" ,"X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE"                           ,"X7_CONDIC" ,"X7_PROPRI"})
   o:TableData("SX7"  ,{"EXJ_COD_ES","001"       ,"X5DESCRI()" ,"EXJ_EST"   ,"P"      ,"S"      ,"SX5"     ,"1"       ,"xFilial('SX5')+'12'+M->EXJ_COD_ES  ",""          ,"S"        })


   o:TableStruct("SX3",{"X3_CAMPO"   , "X3_USADO", "X3_BROWSE"},2) //LGS-10/06/2016
   o:TableData( "SX3", {"EEX_FILIAL" , TODOS_AVG , "S"        }  )
   o:TableData( "SX3", {"EEX_PREEMB" , TODOS_AVG , "S"        }  )
   o:TableData( "SX3", {"EEX_NUM"    , TODOS_AVG , "N"        }  )
   o:TableData( "SX3", {"EEX_DATA"   , TODOS_AVG , "N"        }  )
   o:TableData( "SX3", {"EEX_CNPJ"   , TODOS_AVG , "S"        }  )
   o:TableData( "SX3", {"EEX_CNPJ_R" , TODOS_AVG , "N"        }  )
   o:TableData( "SX3", {"EEX_RLFJ"   , TODOS_AVG , "N"        }  )
   o:TableData( "SX3", {"EEX_VIAINT" , TODOS_AVG , "S"        }  )
   o:TableData( "SX3", {"EEX_DVIAIN" , TODOS_AVG , "S"        }  )
   o:TableData( "SX3", {"EEX_PESLIQ" , TODOS_AVG , "S"        }  )
   o:TableData( "SX3", {"EEX_PESBRU" , TODOS_AVG , "S"        }  )
   o:TableData( "SX3", {"EEX_TOTCV"  , TODOS_AVG , "S"        }  )

// NCF - 29/04/2016 - Verifica se está ativada a integração do SIGAEEC com o ERP Externo via mensagem única
//                    Estas alterações só devem ser existir no dicionário do ambiente, ou seja, não constam no ATUSX.
If GetMv("MV_EECI010",,.F.)

   o:TableStruct("SIX",{"INDICE","ORDEM" ,"CHAVE"                ,"DESCRICAO","DESCSPA","DESCENG","PROPRI"})
   o:TableData("SIX"  ,{"SAH"   ,"2"     ,"AH_FILIAL+AH_CODERP"  ,"Cod.ERP"  ,"Cod.ERP","Cod.ERP",""      })

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO"  ,"X3_RESERV"   ,"X3_OBRIGAT"},2)
   o:TableData("SX3"  ,{"SAH"       ,"AH_COD_SIS",TAM           ,"N"})

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO"  ,"X3_WHEN"})
   o:TableData("SX3"  ,{"EEQ"       ,"EEQ_HVCT"  ,".F."})

   o:TableStruct("SX7",{"X7_CAMPO"    , "X7_SEQUENC","X7_CONDIC"})
   o:TableData("SX7"  ,{"EEQ_CODEMP"  ,"001"        ,'!AVFLAGS("EEC_LOGIX")'})
   o:TableData("SX7"  ,{"EEQ_CODEMP"  ,"002"        ,'!AVFLAGS("EEC_LOGIX")'})

   o:TableStruct("SX7",{"X7_CAMPO"   ,"X7_SEQUENC","X7_REGRA"                                                                                    ,"X7_CDOMIN" ,"X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC"                                ,"X7_PROPRI"},1)
   o:TableData("SX7"  ,{"EEQ_TX"     ,"001"       ,"M->EEQ_TX*IF(Type('nTotFFC')='N',nTotFFC,M->EEQ_VLFCAM)"                                     ,'EEQ_EQVL'  ,'P'      ,'N'      ,          ,          ,          ,' '                                        ,"S"        }  )
   o:TableData("SX7"  ,{"EEQ_TX"     ,"002"       ,"0"                                                                                           ,"EEQ_EQVL"  ,"P"      ,"N"      ,""        ,"0"       ,""        ,"Empty(M->EEQ_TX)"                         ,"S"        }  )
   o:TableData("SX7"  ,{"EEQ_TX"     ,"003"       ,"M->EEQ_TX*M->EEQ_VM_REC"                                                                     ,"EEQ_EQVL"  ,"P"      ,"N"      ,''        ,''        ,          ,'IsInCallStack("EECAF500")'                ,"S"        }  )
   o:TableData("SX7"  ,{"EEQ_VL"     ,"001"       ,"M->EEQ_VL-M->EEQ_DESCON"                                                                     ,'EEQ_VM_REC','P'      ,'N'      ,          ,          ,          ,'!lFinanciamento'                          ,"S"        }  )
   o:TableData("SX7"  ,{"EEQ_VL"     ,"002"       ,"M->EEQ_TX*IF(Type('nTotFFC')='N',nTotFFC,M->EEQ_VLFCAM)"                                     ,'EEQ_EQVL'  ,'P'      ,'N'      ,          ,          ,          ,'Type("lIsEmb")="U" .and. !lFinanciamento' ,"S"        }  )
   o:TableData("SX7"  ,{"EEQ_DESCON" ,"001"       ,"M->EEQ_VL-M->EEQ_DESCON"                                                                     ,'EEQ_VM_REC','P'      ,'N'      ,          ,          ,          ,'Type("lTelaVincula")="U".Or.lTelaVincula' ,"S"        }  )

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO"  ,"X3_VALID"},2)
   o:TableData(  "SX3",{"SY5"       ,"Y5_BANCO"  ,""        })

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO"  ,"X3_VALID"                                                                               })
   o:TableData(  "SX3",{"SYE"       ,"YE_MOEDA"  ,"AvgExistCpo('SYF',M->YE_MOEDA) .AND. ExistChav('SYE',DTOS(M->YE_DATA)+M->YE_MOEDA)"     })

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO"   ,"X3_TRIGGER","X3_VALID"                                        })
   o:TableData("SX3"  ,{"EES"       ,"EES_QTDDEV" , "S"        , "If(FindFunction('NF400Valid'),NF400Valid(),.T.)"})

   o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_RESERV", "X3_OBRIGAT" },2)
   o:TableData("SX3"  ,{"EEE_DCRED"  ,           , "N"          })

   o:TableStruct("SX6",{"X6_FIL"       ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                        ,"X6_DESC1"                                                              ,"X6_DESC2"                                              ,"X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{xFilial("SX6") ,"MV_EEC0048," ,"L"      ,"Determina se será controlada a geração de eventos" ,"contábeis de embarque em transito para a despesa "                    ,"de comissão em conta gráfica"                          ,""          ,""          ,".T."       ,".T."       ,".T."       ,"S"        ,"N"      })
   o:TableData("SX6"  ,{xFilial("SX6") ,"MV_EEC0049," ,"L"      ,"Indica se serão realizadas integrações contábeis " ,"da comissão conta gráfica via EAI durante a"                          ,"manutenção de embarque e liquidação de câmbio "        ,""          ,""          ,".T."       ,".T."       ,".T."       ,"S"        ,"N"      })

   o:TableStruct("SX7",{"X7_CAMPO"    , "X7_SEQUENC","X7_CONDIC"})
   o:TableData("SX7"  ,{"EE8_COD_I"   ,"002"        ,"Empty(M->EE8_EMBAL1)"})
   o:TableData("SX7"  ,{"EE8_COD_I"   ,"004"        ,"Empty(M->EE8_QE)"    })

   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_USADO"},2)
   o:TableData(  "SX3",{"EE8_DSCQUA",NAO_USADO})

   //o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_TAMANHO","X3_DECIMAL" ,"X3_PICTURE"        },2)
   //o:TableData("SX3"  ,{"EYH_QTDEMB",14           ,3           ,"@E 99,999,999.999" })
   //o:TableData("SX3"  ,{"EYH_RELSUP",14           ,3           ,"@E 99,999,999.999" })
   //o:TableData("SX3"  ,{"A1_TEL"    ,20           ,0           ,"" })
   //o:TableData("SX3"  ,{"A1_FAX"    ,20           ,0           ,"" })

   //o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_PICTURE", "X3_RESERV" },2)
   //o:TableData("SX3"  ,{"EEM_SERIE" , 3           ,0            ,"@!"        , TAM+DEC     })   //ocasiona erro no UPDSISTR

   //o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO","X3_TAMANHO"})
   //o:TableData(  "SX3",{"SA6"       ,"A6_DVAGE","2"         })
   //o:TableData(  "SX3",{"SA6"       ,"A6_DVCTA","2"         })
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_BROWSE"},2)
   o:TableData("SX3"  ,{"EF3_SEQBX" ,"S"        })                     //NCF - 20/06/2016 - EFF x LOGIX

   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_RESERV"},2)
   o:TableData("SX3"  ,{"EYH_QTDEMB",TAM+DEC    })
   o:TableData("SX3"  ,{"EYH_RELSUP",TAM+DEC    })
   o:TableData("SX3"  ,{"A1_TEL"    ,TAM+DEC    })
   o:TableData("SX3"  ,{"A1_FAX"    ,TAM+DEC    })
   o:TableData("SX3"  ,{"A6_DVAGE"  ,TAM+DEC    })
   o:TableData("SX3"  ,{"A6_DVCTA"  ,TAM+DEC    })

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO" ,"X3_VISUAL"})
   o:TableData(  "SX3",{"EES"       ,"EES_COD_I","A"        })

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO"    ,"X3_FOLDER"},2)
   o:TableData(  "SX3",{"EE7"       ,"EE7_DTSLAP"  ,"1"        })
   o:TableData(  "SX3",{"EE7"       ,"EE7_DTAPPE"  ,"1"        })

   o:TableStruct("SX5",{"X5_FILIAL"     ,"X5_TABELA","X5_CHAVE","X5_DESCRI"                           ,"X5_DESCSPA"                        ,"X5_DESCENG"                        })
   o:TableData(  "SX5",{xFilial("SX5")  , "YC"      , "N     " ,"Aguardando Aprovação da Proforma"    ,"Aguardando Aprovação da Proforma"  ,"Aguardando Aprovação da Proforma"  })
   o:TableData(  "SX5",{xFilial("SX5")  , "YC"      , "O     " ,"Proforma Aprovada"                   ,"Proforma Aprovada"                 ,"Proforma Aprovada"                 })
   o:TableData(  "SX5",{xFilial("SX5")  , "YC"      , "P     " ,"Proforma em Edição"                  ,"Proforma em Edição"                ,"Proforma em Edição"                })
   o:TableData(  "SX5",{xFilial("SX5")  , "YC"      , "Q     " ,"Processo devolvido"                  ,"Processo devolvido"                ,"Processo devolvido"                })

   o:TableData("MENU",{"SIGAEFF"  ,"EFFEX103",{"Miscelanea"}    ,""                ,{"Lctos para Contab"      ,"Lctos para Contab"       ,"Lctos para Contab"}      ,"1" ,{"EF1"}       ,"xxxxxxxxxx","0"  })
   o:TableData("MENU",{"SIGAEFF"  ,"EFFEX104",{"Miscelanea"}    ,""                ,{"Cancelam. Contab"       ,"Cancelam. Contab"        ,"Cancelam. Contab"}       ,"1" ,{"EF1","EF3"} ,"xxxxxxxxxx","0"  })
   o:TableData("MENU",{"SIGAEEC"  ,"EECREG85",{"Miscelanea"}    ,""                ,{"Registro 85"            ,"Registro 85"             ,"Registro 85"}            ,"1" ,{"EEC"}       ,"xxxxxxxxxx","0"  })
   o:TableData("MENU",{"SIGAEEC"  ,"EECNF400",{"Atualizações"}  ,""                ,{"Notas Fiscais de Saida" ,"Notas Fiscais de Saida"  ,"Notas Fiscais de Saida"} ,"1" ,{"EEM","EES"} ,"xxxxxxxxxx","0"  })
   o:TableData("MENU",{"SIGAEEC"  ,"EECLC500",{"Miscelanea"}    ,""                ,{"Lanc.Contab.Comissão CG","Lanc.Contab.Comissão CG" ,"Lanc.Contab.Comissão CG"},"1" ,{"ECF"}       ,"xxxxxxxxxx","0"  })
EndIf
//LRS - 06/06/2016
o:TableStruct("SX7",{"X7_CAMPO"  ,"X7_SEQUENC","X7_REGRA"                                                                                 ,"X7_CDOMIN" ,"X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE"                   ,"X7_CONDIC"   ,"X7_PROPRI"})
o:TableData("SX7"  ,{"B1_POSIPI" ,"002"       ,"IF (SYD->YD_ANUENTE <> '' .OR. SYD->YD_ANUENTE == '2',SYD->YD_ANUENTE, M->B1_ANUENTE)"    ,"B1_ANUENTE","P"      ,"S"      ,"SYD"     ,"1"       ,'xFilial("SYD")+M->B1_POSIPI',""            ,"S"        })

o:TableStruct("SX1",{"X1_GRUPO"  ,"X1_ORDEM"  ,"X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_TIPO" ,"X1_TAMANHO","X1_VAR01","X1_DECIMAL","X1_GSC", "X1_DEF01", "X1_DEF02", "X1_DEF03"})
o:TableData("SX1"  ,{"EI100A"    ,"02"        ,"Regional?" ,"Regional?","Regional?" ,"C"       ,2           ,"MV_PAR02", 0          ,"C"	 , ""        , ""        , ""        })
o:TableData("SX1"  ,{"EI100A"    ,"03"        ,"Idioma?"   ,"Idioma?"  ,"Idioma?"   ,"C"       ,2           ,"MV_PAR03", 0          ,"C"	 , "EN"      , "PT"      , "ES"      })

//LRS - 01/12/2016
o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_VALID" },2)
o:TableData  ("SX3",{"EXL_FINTFR" ,'Vazio() .Or. ExistCpo("SA2",M->EXL_FINTFR+AllTrim(M->EXL_FLOJFR),,,,!EMPTY(M->EXL_FLOJFR)) .AND. DespIntVld()'       })
o:TableData  ("SX3",{"EXL_FINTSE" ,'Vazio() .Or. ExistCpo("SA2",M->EXL_FINTSE+AllTrim(M->EXL_FLOJSE),,,,!EMPTY(M->EXL_FLOJSE)) .AND. DespIntVld()'      })
o:TableData  ("SX3",{"EXL_FINTFA" ,'Vazio() .Or. ExistCpo("SA2",M->EXL_FINTFA+AllTrim(M->EXL_FLOJFA),,,,!EMPTY(M->EXL_FLOJFA)) .AND. DespIntVld()'      })

o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_TITULO"    },2)
o:TableData  ("SX3",{"EXL_FLOJFR" ,'Loj.Fre.Int.' })
o:TableData  ("SX3",{"EXL_FLOJSE" ,'Loj.Fre.Int.' })
o:TableData  ("SX3",{"EXL_FLOJFA" ,'Loj.Fre.Int.' })

//MFR - 08/02/2017
o:TableStruct("SX3"  ,{"X3_CAMPO" ,"X3_USADO", "X3_RESERV"},2)
o:TableData  ("SX3"  ,{"EE8_TES"   ,"TODOS_MODULOS","USO+OBRIGAT"})
o:TableData  ("SX3"  ,{"EE8_CF"   ,"TODOS_MODULOS","USO+OBRIGAT"})

Return Nil

Static Function AjustaEEQ(o)  // GFP - 16/10/2015

o:TableStruct("SX7",{'X7_CAMPO'  ,'X7_SEQUENC'  , 'X7_REGRA'               ,'X7_CDOMIN'  ,'X7_TIPO' ,'X7_SEEK'  ,'X7_ALIAS' , 'X7_ORDEM' , 'X7_CHAVE'                       , 'X7_CONDIC'                               ,'X7_PROPRI'},1)
o:TableData("SX7"  ,{ 'EEQ_TX' , '001' , 'M->EEQ_TX*IF(TYPE("nTOTFFC")="N",nTOTFFC,M->EEQ_VM_REC)' , 'EEQ_EQVL' , 'P' , 'N' , '' , '' ,, '!lFinanciamento' , 'S'})
o:TableData("SX7"  ,{ 'EEQ_TX' , '002' , 'M->EEQ_TX*M->EEQ_VLFCAM' , 'EEQ_EQVL' , 'P' , '' , '' , '' ,, 'Type("lIsEmb")=="U"' , 'S'})
o:TableData("SX7"  ,{ 'EEQ_TX' , '003' , 'M->EEQ_TX*M->EEQ_VM_REC' , 'EEQ_EQVL' , 'P' , 'N' , '' , '' ,, 'IsInCallStack("EECAF500")' , 'S'})

o:TableData("SX7"  ,{"EEQ_PGT" ,"001"  ,'BUSCATAXA(EEC->EEC_MOEDA,M->EEQ_PGT)'                                                        ,'EEQ_TX'    ,'P'      ,'N'      ,          ,          ,          ,'Type("lIsEmb")="L" .And. lIsEmb = .T.'    ,"S"        }  )
o:TableData("SX7"  ,{"EEQ_PGT" ,"002"  ,'BuscaTaxa(Posicione("EXJ",1,xFilial("EXJ")+SA1->A1_COD+SA1->A1_LOJA,"EXJ_MOEDA"),M->EEQ_PGT)','EEQ_TX'    ,'P'      ,'N'      ,          ,          ,          ,'Type("cTipoCad")="C" .AND. cTipoCad="I"'  ,"S"        }  )
o:TableData("SX7"  ,{"EEQ_PGT" ,"003"  ,'BUSCATAXA(EE7->EE7_MOEDA,M->EEQ_PGT)'                                                        ,'EEQ_TX'    ,'P'      ,'N'      ,          ,          ,          ,'Type("lIsPed")="L" .AND. lIsPed = .T.'    ,"S"        }  )
o:TableData("SX7"  ,{"EEQ_PGT" ,"004"  ,"M->EEQ_TX*IF(Type('nTotFFC')='N',nTotFFC,M->EEQ_VLFCAM)"                                     ,'EEQ_EQVL'  ,'P'      ,'N'      ,          ,          ,          ,'TYPE("LISEMB")="U"'                       ,"S"        }  )
o:TableData("SX7"  ,{"EEQ_PGT" ,"005"  ,"M->EEQ_TX*IF(Type('nTotFFC')='N',nTotFFC,M->EEQ_VLFCAM)"                                     ,'EEQ_EQVL'  ,'P'      ,'N'      ,          ,          ,          ,'TYPE("LISEMB")<>"U" .AND. LISEMB'         ,"S"        }  )
o:TableData("SX7"  ,{"EEQ_PGT" ,"006"  ,"0"                                                                                           ,"EEQ_TX"    ,"P"      ,"N"      ,""        ,"0"       ,""        ,"Empty(M->EEQ_PGT)"                        ,"S"        }  )
o:TableData("SX7"  ,{"EEQ_PGT" ,"007"  ,"0"                                                                                           ,"EEQ_EQVL"  ,"P"      ,"N"      ,""        ,"0"       ,""        ,"Empty(M->EEQ_PGT)"                        ,"S"        }  )

Return Nil
/*
Funcao                     : UPDEEC014
Parametros                 : Objeto de update PAI
Retorno                    : Nenhum
Objetivos                  : Atualização de dicionários e helps
Autor       			      : Lucas Raminelli LRS
Data/Hora   			      : 10/11/2016
Data/Hora Ultima alteração :
Revisao                    :
Obs.                       :
*/
Function UPDEEC014(o)

//LRS - 10/11/2016 - NOPADO POR GFP - 30/11/2016 - AvUpdate02 não pode conter criação de campos SX3.
//Update implementa o campo EYJ_CODFIE, para registrar o ID da declaração de origem na integração com o portal ECOOL.
//o:TableStruct('SX3',{'X3_ARQUIVO','X3_ORDEM','X3_CAMPO'    ,'X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO' ,'X3_TITSPA'   ,'X3_TITENG','X3_DESCRIC','X3_DESCSPA','X3_DESCENG','X3_PICTURE','X3_VALID','X3_USADO'     ,'X3_RELACAO','X3_F3','X3_NIVEL','X3_RESERV','X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL','X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX','X3_CBOXSPA','X3_CBOXENG','X3_PICTVAR','X3_WHEN','X3_INIBRW','X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD'})
//o:TableData("SX3"  ,{"EYJ"       , "99"     , "EYJ_CODFIE" , "C"      , 20         , 0          , "Cod.FIESP" ,"Cod.FIESP" ,"Cod.FIESP","Cod.FIESP" ,"Cod.FIESP" ,"Cod.FIESP" ,            ,          , TODOS_MODULOS ,            ,       ,          ,           ,          ,            ,           ,           ,"A"        ,"R"         ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,         ,            ,           ,           ,            ,           })

//LRS - 01/12/2016
o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_VALID" },2)
o:TableData  ("SX3",{"EXL_FINTFR" ,'Vazio() .Or. ExistCpo("SA2",M->EXL_FINTFR+AllTrim(M->EXL_FLOJFR),,,,!EMPTY(M->EXL_FLOJFR)) .AND. DespIntVld()'       })
o:TableData  ("SX3",{"EXL_FINTSE" ,'Vazio() .Or. ExistCpo("SA2",M->EXL_FINTSE+AllTrim(M->EXL_FLOJSE),,,,!EMPTY(M->EXL_FLOJSE)) .AND. DespIntVld()'      })
o:TableData  ("SX3",{"EXL_FINTFA" ,'Vazio() .Or. ExistCpo("SA2",M->EXL_FINTFA+AllTrim(M->EXL_FLOJFA),,,,!EMPTY(M->EXL_FLOJFA)) .AND. DespIntVld()'      })

o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_TITULO"    },2)
o:TableData  ("SX3",{"EXL_FLOJFR" ,'Loj.Fre.Int.' })
o:TableData  ("SX3",{"EXL_FLOJSE" ,'Loj.Fre.Int.' })
o:TableData  ("SX3",{"EXL_FLOJFA" ,'Loj.Fre.Int.' })
/* migrado para avupdate02, para ser executada independente de versão
//MCF - Correção para versão 12.1.14 - Deletando digitação nota fiscal de remessa - Projeto Durli
If !NFRemNewStruct() //NCF - 17/03/2017 - Deve verificar se a utilização da nova rotina está ativada antes de atualizar a consulta(solução temporária até a homologação da nova consulta)
   //Limpa nova consulta
   o:TableStruct("SXB" ,{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"           ,"XB_DESCSPA"          ,"XB_DESCENG"          ,"XB_CONTEM"                 })
   o:DelTableData("SXB",{"EYY"     ,"1"      ,"01"    ,"DB"       ,""                    ,""                    ,""                    ,""                          })
   o:DelTableData("SXB",{"EYY"     ,"1"      ,"01"    ,"RE"       ,""                    ,""                    ,""                    ,""                          })
   o:DelTableData("SXB",{"EYY"     ,"2"      ,"01"    ,"01"       ,""                    ,""                    ,""                    ,""                          })
   o:DelTableData("SXB",{"EYY"     ,"4"      ,"01"    ,"01"       ,""                    ,""                    ,""                    ,""                          })
   o:DelTableData("SXB",{"EYY"     ,"4"      ,"01"    ,"02"       ,""                    ,""                    ,""                    ,""                          })
   o:DelTableData("SXB",{"EYY"     ,"4"      ,"01"    ,"03"       ,""                    ,""                    ,""                    ,""                          })
   o:DelTableData("SXB",{"EYY"     ,"4"      ,"01"    ,"04"       ,""                    ,""                    ,""                    ,""                          })
   o:DelTableData("SXB",{"EYY"     ,"5"      ,"01"    ,""         ,""                    ,""                    ,""                    ,""                          })
   o:DelTableData("SXB",{"EYY"     ,"5"      ,"02"    ,""         ,""                    ,""                    ,""                    ,""                          })
   o:DelTableData("SXB",{"EYY"     ,"5"      ,"03"    ,""         ,""                    ,""                    ,""                    ,""                          })
   o:DelTableData("SXB",{"EYY"     ,"5"      ,"04"    ,""         ,""                    ,""                    ,""                    ,""                          })
   //Restaura a antiga consulta
   o:TableStruct("SXB" ,{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"              ,"XB_DESCSPA"            ,"XB_DESCENG"            ,"XB_CONTEM"                })
   o:TableData("SXB"   ,{"EYY"     ,"1"      ,"01"    ,"DB"       ,"N.F.s de Entrada"       ,"Fact. de Entrada"      ,"Receipt Invoices"      ,"SF1"                      })
   o:TableData("SXB"   ,{"EYY"     ,"2"      ,"01"    ,"01"       ,"Numero + Serie + For"   ,"Numero + Serie + Pro"  ,"Number+Series+Sup."    ,""                         })
   o:TableData("SXB"   ,{"EYY"     ,"4"      ,"01"    ,"01"       ,"Número"                 ,"Numero"                ,"Number"                ,"F1_DOC"                   })
   o:TableData("SXB"   ,{"EYY"     ,"4"      ,"01"    ,"02"       ,"Serie"                  ,"Serie"                 ,"Series"                ,"F1_SERIE"                 })
   o:TableData("SXB"   ,{"EYY"     ,"4"      ,"01"    ,"03"       ,"Fornecedor"             ,"Proveedor"             ,"Supplier"              ,"F1_FORNECE"               })
   o:TableData("SXB"   ,{"EYY"     ,"4"      ,"01"    ,"04"       ,"Loja"                   ,"Tienda"                ,"Unit"                  ,"F1_LOJA"                  })
   o:TableData("SXB"   ,{"EYY"     ,"5"      ,"01"    ,""         ,""                       ,""                      ,""                      ,"SF1->F1_DOC"              })
   o:TableData("SXB"   ,{"EYY"     ,"5"      ,"02"    ,""         ,""                       ,""                      ,""                      ,"SF1->F1_SERIE"            })
   o:TableData("SXB"   ,{"EYY"     ,"5"      ,"03"    ,""         ,""                       ,""                      ,""                      ,"SF1->F1_FORNECE"          })
   o:TableData("SXB"   ,{"EYY"     ,"5"      ,"04"    ,""         ,""                       ,""                      ,""                      ,"SF1->F1_LOJA"             })

Else
   //Limpa a antiga consulta
   o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA"}, 1)
   o:DelTableData("SXB" ,{"EYY"     ,"1"      ,"01"    ,"DB"       })
   o:DelTableData("SXB" ,{"EYY"     ,"2"      ,"01"    ,"01"       })
   o:DelTableData("SXB" ,{"EYY"     ,"4"      ,"01"    ,"01"       })
   o:DelTableData("SXB" ,{"EYY"     ,"4"      ,"01"    ,"02"       })
   o:DelTableData("SXB" ,{"EYY"     ,"4"      ,"01"    ,"03"       })
   o:DelTableData("SXB" ,{"EYY"     ,"4"      ,"01"    ,"04"       })
   o:DelTableData("SXB" ,{"EYY"     ,"5"      ,"01"    ,""         })
   o:DelTableData("SXB" ,{"EYY"     ,"5"      ,"02"    ,""         })
   o:DelTableData("SXB" ,{"EYY"     ,"5"      ,"03"    ,""         })
   o:DelTableData("SXB" ,{"EYY"     ,"5"      ,"04"    ,""         })
   //Implementa a nova consulta
   o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"    ,"XB_DESCSPA"    ,"XB_DESCENG" ,"XB_CONTEM"              ,"XB_WCONTEM"})
   o:TableData(  "SXB",{"EYY"     ,"1"      ,"01"    ,"RE"       ,"N.F.s de Entrada","Fact de entrada" ,"Inbound Invoices","SD1"            ,            })
   o:TableData(  "SXB",{"EYY"     ,"2"      ,"01"    ,"01"       ,""                ,""                ,""                ,"AE110SD1F3()"   ,            })
   o:TableData(  "SXB",{"EYY"     ,"5"      ,"01"    ,""         ,""                ,""                ,""                ,"SD1->D1_DOC"    ,            })
   o:TableData(  "SXB",{"EYY"     ,"5"      ,"02"    ,""         ,""                ,""                ,""                ,"SD1->D1_SERIE"  ,            })
   o:TableData(  "SXB",{"EYY"     ,"5"      ,"03"    ,""         ,""                ,""                ,""                ,"SD1->D1_FORNECE",            })
   o:TableData(  "SXB",{"EYY"     ,"5"      ,"04"    ,""         ,""                ,""                ,""                ,"SD1->D1_LOJA"   ,            })

   o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_USADO"    },2)
   o:TableData  ("SX3",{"EYY_SEQEMB" ,TODOS_MODULOS })
   o:TableData  ("SX3",{"EYY_D1ITEM" ,TODOS_MODULOS })
   o:TableData  ("SX3",{"EYY_D1PROD" ,TODOS_MODULOS })
   o:TableData  ("SX3",{"EYY_QUANT"  ,TODOS_MODULOS })
EndIf */

//WHRS-08/02/17 TE-4717 505045 / MTRADE-503 - Não está gravando os preços por container na tabela do armador.(Prometido 13/02)
o:TableStruct('SX3' ,{'X3_CAMPO'   ,'X3_GRPSXG'},2)
o:TableData  ('SX3' ,{'EWU_ARMADO' ,"001" })
o:TableData  ('SX3' ,{'EWV_ARMADO' ,"001" })

//MFR - 08/02/2017
o:TableStruct("SX3"  ,{"X3_CAMPO" ,"X3_USADO", "X3_RESERV"},2)
o:TableData  ("SX3"  ,{"EE8_TES"   ,"TODOS_MODULOS","USO+OBRIGAT"})
o:TableData  ("SX3"  ,{"EE8_CF"   ,"TODOS_MODULOS","USO+OBRIGAT"})

//WHRS - 31/03/2017 TE-4966 507485 / 506246 / MTRADE-607 - Cotação de moedas
o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                 ,"X6_DSCSPA" ,"X6_DSCENG" ,"X6_DESC1"                            ,"X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME","X6_VALID", "X6_INIT", "X6_DEFPOR", "X6_DEFSPA", "X6_DEFENG"},1)
o:TableData("SX6"  ,{"  "       ,"MV_EEC0052" ,"C"      ,"Sincronizar a cotação de moedas pelo módulo",""          ,""          ,"SIGAEEC. Opção 1: SIM, opção 2: NÃO" ,            ,            ,""        ,""          ,""          ,""          ,            ,            ,"S"        ,"S"      ,""        , ""       , ""         , ""         , ""         })

//THTS - 20/04/2017 - TE-5386 512356 / MTRADE-781 - Erro ao excluir cotacao de moedas
o:TableStruct("SX9",{"X9_DOM","X9_IDENT"  ,"X9_CDOM" ,"X9_EXPDOM"			,"X9_EXPCDOM"      		,"X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE"	,"X9_VINFIL"	,"X9_CHVFOR"},2)
o:TableData(  "SX9",{"SYE"   ,"004"       ,"SWB"     ,"YE_DATA+YE_MOEDA"	,"WB_DT_CONT+WB_MOEDA"	,"S"        ,"1"        ,"N"         ,""          ,""         ,"S"		  		,"2"		  	,"2"})

o:TableStruct("SX5",{"X5_FILIAL"   ,"X5_TABELA","X5_CHAVE","X5_DESCRI"})
o:TableData(  "SX5",{xFilial("SX5"),"ZY"       ,"EFF"     ,"FINANCING"})

//NCF - 19/06/2017 - TE-5909
o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_ORDEM"    },2)
o:TableData  ("SX3",{"EE7_CONSIG" ,"40"          })
o:TableData  ("SX3",{"EE7_COLOJA" ,"41"          })
o:TableData  ("SX3",{"EE7_CONSDE" ,"42"          })

//Status da Due
AtuStatusDUE()
Return Nil


/*
Funcao                     : UPDEEC016
Parametros                 : Objeto de update PAI
Retorno                    : Nenhum
Objetivos                  : Atualização de dicionários e helps
Autor       			      : Wanderson Reliquias WHRS
Data/Hora   			      : 12/05/2017
Data/Hora Ultima alteração :
Revisao                    :
Obs.                       :
*/
Function UPDEEC016(o)
Local aOrd := {}
Local aEXRCampos := {}, i := 0

/*WHRS     TE-5406 508979 / MTRADE-674 /1000 - Ao selecionar o item da invoice, não apresenta o preço unitário e número do pedido*/
aEXRCampos :={{"EXR_PEDIDO"},;
         		   {"EXR_COD_I"},;
			       {"EXR_FORN "},;
			       {"EXR_FOLOJA"},;
			       {"EXR_FABR"},;
			       {"EXR_FALOJA"},;
			       {"EXR_PRECO"},;
			       {"EXR_PSLQUN"},;
			       {"EXR_PSBRUN"},;
			       {"EXR_LC_NUM"}}

For i := 1 To Len(aEXRCampos)
	If SX3->(DbSeek(aEXRCampos[i][1]))
	   If Empty(SX3->X3_RELACAO)
		   SX3->(RecLock("SX3",.F.))
		   SX3->X3_RELACAO := 'IF(TYPE("M->"+SX3->X3_CAMPO)<>"U",&("M->"+SX3->X3_CAMPO),SPACE(SX3->X3_TAMANHO))'
		   SX3->(MsUnlock())
	   ENDIF
	EndIf
Next i

//LRS - 19/05/2017
 o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_USADO"    },2)
 o:TableData  ("SX3",{"EEQ_IMLOJA" ,TODOS_MODULOS })


//NCF - 30/05/2017 - Declaração Única de Exportação (anexar outras atualizações para este release acima no fonte)
If AvFlags("DU-E") .And. !ELO->(DBSeek(xFilial() + "AD"))
  
   o:TableStruct("ELO",{"ELO_COD" ,"ELO_DESC"  },1) 
   o:TableData( 'ELO',{ 'AD','ANDORRA'})
   o:TableData( 'ELO',{ 'AE','UNITED ARAB EMIRATES'})
   o:TableData( 'ELO',{ 'AF','AFGHANISTAN'})
   o:TableData( 'ELO',{ 'AG','ANTIGUA AND BARBUDA'})
   o:TableData( 'ELO',{ 'AI','ANGUILLA'})
   o:TableData( 'ELO',{ 'AL','ALBANIA'})
   o:TableData( 'ELO',{ 'AM','ARMENIA'})
   o:TableData( 'ELO',{ 'AN','NETHERLANDS ANTILLES'})
   o:TableData( 'ELO',{ 'AO','ANGOLA'})
   o:TableData( 'ELO',{ 'AQ','ANTARCTICA'})
   o:TableData( 'ELO',{ 'AR','ARGENTINA'})
   o:TableData( 'ELO',{ 'AS','AMERICAN SAMOA'})
   o:TableData( 'ELO',{ 'AT','AUSTRIA'})
   o:TableData( 'ELO',{ 'AU','AUSTRALIA'})
   o:TableData( 'ELO',{ 'AW','ARUBA'})
   o:TableData( 'ELO',{ 'AZ','AZERBAIJAN'})
   o:TableData( 'ELO',{ 'BA','BOSNIA AND HERZEGOVINA'})
   o:TableData( 'ELO',{ 'BB','BARBADOS'})
   o:TableData( 'ELO',{ 'BD','BANGLADESH'})
   o:TableData( 'ELO',{ 'BE','BELGIUM'})
   o:TableData( 'ELO',{ 'BF','BURKINA FASO'})
   o:TableData( 'ELO',{ 'BG','BULGARIA'})
   o:TableData( 'ELO',{ 'BH','BAHRAIN'})
   o:TableData( 'ELO',{ 'BI','BURUNDI'})
   o:TableData( 'ELO',{ 'BJ','BENIN'})
   o:TableData( 'ELO',{ 'BM','BERMUDA'})
   o:TableData( 'ELO',{ 'BN','BRUNEI DARUSSALAM'})
   o:TableData( 'ELO',{ 'BO','BOLIVIA'})
   o:TableData( 'ELO',{ 'BR','BRAZIL'})
   o:TableData( 'ELO',{ 'BS','BAHAMAS'})
   o:TableData( 'ELO',{ 'BT','BHUTAN'})
   o:TableData( 'ELO',{ 'BW','BOTSWANA'})
   o:TableData( 'ELO',{ 'BY','BELARUS'})
   o:TableData( 'ELO',{ 'BZ','BELIZE'})
   o:TableData( 'ELO',{ 'CA','CANADA'})
   o:TableData( 'ELO',{ 'CC','COCOS {KEELING) ISLANDS'})
   o:TableData( 'ELO',{ 'CD','CONGO, THE DEMOCRATIC REPUBLIC OF THE'})
   o:TableData( 'ELO',{ 'CF','CENTRAL AFRICAN REPUBLIC'})
   o:TableData( 'ELO',{ 'CG','CONGO'})
   o:TableData( 'ELO',{ 'CH','SWITZERLAND'})
   o:TableData( 'ELO',{ 'CI',"CÈTE D'IVOIRE"})
   o:TableData( 'ELO',{ 'CK','COOK ISLANDS'})
   o:TableData( 'ELO',{ 'CL','CHILE'})
   o:TableData( 'ELO',{ 'CM','CAMEROON'})
   o:TableData( 'ELO',{ 'CN','CHINA'})
   o:TableData( 'ELO',{ 'CO','COLOMBIA'})
   o:TableData( 'ELO',{ 'CR','COSTA RICA'})
   o:TableData( 'ELO',{ 'CS','SERBIA AND MONTENEGRO'})
   o:TableData( 'ELO',{ 'CU','CUBA'})
   o:TableData( 'ELO',{ 'CV','CAPE VERDE'})
   o:TableData( 'ELO',{ 'CX','CHRISTMAS ISLAND'})
   o:TableData( 'ELO',{ 'CY','CYPRUS'})
   o:TableData( 'ELO',{ 'CZ','CZECH REPUBLIC'})
   o:TableData( 'ELO',{ 'DE','GERMANY'})
   o:TableData( 'ELO',{ 'DJ','DJIBOUTI'})
   o:TableData( 'ELO',{ 'DK','DENMARK'})
   o:TableData( 'ELO',{ 'DM','DOMINICA'})
   o:TableData( 'ELO',{ 'DO','DOMINICAN REPUBLIC'})
   o:TableData( 'ELO',{ 'DZ','ALGERIA'})
   o:TableData( 'ELO',{ 'EC','ECUADOR'})
   o:TableData( 'ELO',{ 'EE','ESTONIA'})
   o:TableData( 'ELO',{ 'EG','EGYPT'})
   o:TableData( 'ELO',{ 'EH','WESTERN SAHARA'})
   o:TableData( 'ELO',{ 'ER','ERITREA'})
   o:TableData( 'ELO',{ 'ES','SPAIN'})
   o:TableData( 'ELO',{ 'ET','ETHIOPIA'})
   o:TableData( 'ELO',{ 'FI','FINLAND'})
   o:TableData( 'ELO',{ 'FJ','FIJI'})
   o:TableData( 'ELO',{ 'FK','FALKLAND ISLANDS {MALVINAS)'})
   o:TableData( 'ELO',{ 'FM','MICRONESIA, FEDERATED STATES OF'})
   o:TableData( 'ELO',{ 'FO','FAROE ISLANDS'})
   o:TableData( 'ELO',{ 'FR','FRANCE'})
   o:TableData( 'ELO',{ 'GA','GABON'})
   o:TableData( 'ELO',{ 'GB','UNITED KINGDOM'})
   o:TableData( 'ELO',{ 'GD','GRENADA'})
   o:TableData( 'ELO',{ 'GE','GEORGIA'})
   o:TableData( 'ELO',{ 'GF','FRENCH GUIANA'})
   o:TableData( 'ELO',{ 'GG','GUERNSEY'})
   o:TableData( 'ELO',{ 'GH','GHANA'})
   o:TableData( 'ELO',{ 'GI','GIBRALTAR'})
   o:TableData( 'ELO',{ 'GL','GREENLAND'})
   o:TableData( 'ELO',{ 'GM','GAMBIA'})
   o:TableData( 'ELO',{ 'GN','GUINEA'})
   o:TableData( 'ELO',{ 'GP','GUADELOUPE'})
   o:TableData( 'ELO',{ 'GQ','EQUATORIAL GUINEA'})
   o:TableData( 'ELO',{ 'GR','GREECE'})
   o:TableData( 'ELO',{ 'GS','SOUTH GEORGIA AND THE SOUTH SANDWICH ISLANDS'})
   o:TableData( 'ELO',{ 'GT','GUATEMALA'})
   o:TableData( 'ELO',{ 'GU','GUAM'})
   o:TableData( 'ELO',{ 'GW','GUINEA-BISSAU'})
   o:TableData( 'ELO',{ 'GY','GUYANA'})
   o:TableData( 'ELO',{ 'HK','HONG KONG'})
   o:TableData( 'ELO',{ 'HM','HEARD ISLAND AND MCDONALD ISLANDS'})
   o:TableData( 'ELO',{ 'HN','HONDURAS'})
   o:TableData( 'ELO',{ 'HR','CROATIA'})
   o:TableData( 'ELO',{ 'HT','HAITI'})
   o:TableData( 'ELO',{ 'HU','HUNGARY'})
   o:TableData( 'ELO',{ 'ID','INDONESIA'})
   o:TableData( 'ELO',{ 'IE','IRELAND'})
   o:TableData( 'ELO',{ 'IL','ISRAEL'})
   o:TableData( 'ELO',{ 'IM','ISLE OF MAN'})
   o:TableData( 'ELO',{ 'IN','INDIA'})
   o:TableData( 'ELO',{ 'IO','BRITISH INDIAN OCEAN TERRITORY'})
   o:TableData( 'ELO',{ 'IQ','IRAQ'})
   o:TableData( 'ELO',{ 'IR','IRAN, ISLAMIC REPUBLIC OF'})
   o:TableData( 'ELO',{ 'IS','ICELAND'})
   o:TableData( 'ELO',{ 'IT','ITALY'})
   o:TableData( 'ELO',{ 'JE','JERSEY'})
   o:TableData( 'ELO',{ 'JM','JAMAICA'})
   o:TableData( 'ELO',{ 'JO','JORDAN'})
   o:TableData( 'ELO',{ 'JP','JAPAN'})
   o:TableData( 'ELO',{ 'KE','KENYA'})
   o:TableData( 'ELO',{ 'KG','KYRGYZSTAN'})
   o:TableData( 'ELO',{ 'KH','CAMBODIA'})
   o:TableData( 'ELO',{ 'KI','KIRIBATI'})
   o:TableData( 'ELO',{ 'KM','COMOROS'})
   o:TableData( 'ELO',{ 'KN','SAINT KITTS AND NEVIS'})
   o:TableData( 'ELO',{ 'KP',"KOREA, DEMOCRATIC PEOPLE'S REPUBLIC OF"})
   o:TableData( 'ELO',{ 'KR','KOREA, REPUBLIC OF'})
   o:TableData( 'ELO',{ 'KW','KUWAIT'})
   o:TableData( 'ELO',{ 'KY','CAYMAN ISLANDS'})
   o:TableData( 'ELO',{ 'KZ','KAZAKHSTAN'})
   o:TableData( 'ELO',{ 'LA',"LAO PEOPLE'S DEMOCRATIC REPUBLIC"})
   o:TableData( 'ELO',{ 'LB','LEBANON'})
   o:TableData( 'ELO',{ 'LC','SAINT LUCIA'})
   o:TableData( 'ELO',{ 'LI','LIECHTENSTEIN'})
   o:TableData( 'ELO',{ 'LK','SRI LANKA'})
   o:TableData( 'ELO',{ 'LR','LIBERIA'})
   o:TableData( 'ELO',{ 'LS','LESOTHO'})
   o:TableData( 'ELO',{ 'LT','LITHUANIA'})
   o:TableData( 'ELO',{ 'LU','LUXEMBOURG'})
   o:TableData( 'ELO',{ 'LV','LATVIA'})
   o:TableData( 'ELO',{ 'LY','LIBYAN ARAB JAMAHIRIYA'})
   o:TableData( 'ELO',{ 'MA','MOROCCO'})
   o:TableData( 'ELO',{ 'MC','MONACO'})
   o:TableData( 'ELO',{ 'MD','MOLDOVA, REPUBLIC OF'})
   o:TableData( 'ELO',{ 'ME','MONTENEGRO'})
   o:TableData( 'ELO',{ 'MG','MADAGASCAR'})
   o:TableData( 'ELO',{ 'MH','MARSHALL ISLANDS'})
   o:TableData( 'ELO',{ 'MK','MACEDONIA, THE FORMER YUGOSLAV REPUBLIC OF'})
   o:TableData( 'ELO',{ 'ML','MALI'})
   o:TableData( 'ELO',{ 'MM','MYANMAR'})
   o:TableData( 'ELO',{ 'MN','MONGOLIA'})
   o:TableData( 'ELO',{ 'MO','MACAO'})
   o:TableData( 'ELO',{ 'MP','NORTHERN MARIANA ISLANDS'})
   o:TableData( 'ELO',{ 'MQ','MARTINIQUE'})
   o:TableData( 'ELO',{ 'MR','MAURITANIA'})
   o:TableData( 'ELO',{ 'MS','MONTSERRAT'})
   o:TableData( 'ELO',{ 'MT','MALTA'})
   o:TableData( 'ELO',{ 'MU','MAURITIUS'})
   o:TableData( 'ELO',{ 'MV','MALDIVES'})
   o:TableData( 'ELO',{ 'MW','MALAWI'})
   o:TableData( 'ELO',{ 'MX','MEXICO'})
   o:TableData( 'ELO',{ 'MY','MALAYSIA'})
   o:TableData( 'ELO',{ 'MZ','MOZAMBIQUE'})
   o:TableData( 'ELO',{ 'NA','NAMIBIA'})
   o:TableData( 'ELO',{ 'NC','NEW CALEDONIA'})
   o:TableData( 'ELO',{ 'NE','NIGER'})
   o:TableData( 'ELO',{ 'NF','NORFOLK ISLAND'})
   o:TableData( 'ELO',{ 'NG','NIGERIA'})
   o:TableData( 'ELO',{ 'NI','NICARAGUA'})
   o:TableData( 'ELO',{ 'NL','NETHERLANDS'})
   o:TableData( 'ELO',{ 'NO','NORWAY'})
   o:TableData( 'ELO',{ 'NP','NEPAL'})
   o:TableData( 'ELO',{ 'NR','NAURU'})
   o:TableData( 'ELO',{ 'NU','NIUE'})
   o:TableData( 'ELO',{ 'NZ','NEW ZEALAND'})
   o:TableData( 'ELO',{ 'OM','OMAN'})
   o:TableData( 'ELO',{ 'PA','PANAMA'})
   o:TableData( 'ELO',{ 'PE','PERU'})
   o:TableData( 'ELO',{ 'PF','FRENCH POLYNESIA'})
   o:TableData( 'ELO',{ 'PG','PAPUA NEW GUINEA'})
   o:TableData( 'ELO',{ 'PH','PHILIPPINES'})
   o:TableData( 'ELO',{ 'PK','PAKISTAN'})
   o:TableData( 'ELO',{ 'PL','POLAND'})
   o:TableData( 'ELO',{ 'PM','SAINT PIERRE AND MIQUELON'})
   o:TableData( 'ELO',{ 'PN','PITCAIRN'})
   o:TableData( 'ELO',{ 'PR','PUERTO RICO'})
   o:TableData( 'ELO',{ 'PT','PORTUGAL'})
   o:TableData( 'ELO',{ 'PW','PALAU'})
   o:TableData( 'ELO',{ 'PY','PARAGUAY'})
   o:TableData( 'ELO',{ 'QA','QATAR'})
   o:TableData( 'ELO',{ 'RE','R UNION'})
   o:TableData( 'ELO',{ 'RO','ROMANIA'})
   o:TableData( 'ELO',{ 'RS','SERBIA'})
   o:TableData( 'ELO',{ 'RU','RUSSIAN FEDERATION'})
   o:TableData( 'ELO',{ 'RW','RWANDA'})
   o:TableData( 'ELO',{ 'SA','SAUDI ARABIA'})
   o:TableData( 'ELO',{ 'SB','SOLOMON ISLANDS'})
   o:TableData( 'ELO',{ 'SC','SEYCHELLES'})
   o:TableData( 'ELO',{ 'SD','SUDAN'})
   o:TableData( 'ELO',{ 'SE','SWEDEN'})
   o:TableData( 'ELO',{ 'SG','SINGAPORE'})
   o:TableData( 'ELO',{ 'SH','SAINT HELENA'})
   o:TableData( 'ELO',{ 'SI','SLOVENIA'})
   o:TableData( 'ELO',{ 'SJ','SVALBARD AND JAN MAYEN'})
   o:TableData( 'ELO',{ 'SK','SLOVAKIA'})
   o:TableData( 'ELO',{ 'SL','SIERRA LEONE'})
   o:TableData( 'ELO',{ 'SM','SAN MARINO'})
   o:TableData( 'ELO',{ 'SN','SENEGAL'})
   o:TableData( 'ELO',{ 'SO','SOMALIA'})
   o:TableData( 'ELO',{ 'SR','SURINAME'})
   o:TableData( 'ELO',{ 'ST','SAO TOME AND PRINCIPE'})
   o:TableData( 'ELO',{ 'SV','EL SALVADOR'})
   o:TableData( 'ELO',{ 'SY','SYRIAN ARAB REPUBLIC'})
   o:TableData( 'ELO',{ 'SZ','SWAZILAND'})
   o:TableData( 'ELO',{ 'TC','TURKS AND CAICOS ISLANDS'})
   o:TableData( 'ELO',{ 'TD','CHAD'})
   o:TableData( 'ELO',{ 'TG','TOGO'})
   o:TableData( 'ELO',{ 'TH','THAILAND'})
   o:TableData( 'ELO',{ 'TJ','TAJIKISTAN'})
   o:TableData( 'ELO',{ 'TK','TOKELAU'})
   o:TableData( 'ELO',{ 'TL','TIMOR-LESTE'})
   o:TableData( 'ELO',{ 'TM','TURKMENISTAN'})
   o:TableData( 'ELO',{ 'TN','TUNISIA'})
   o:TableData( 'ELO',{ 'TO','TONGA'})
   o:TableData( 'ELO',{ 'TR','TURKEY'})
   o:TableData( 'ELO',{ 'TT','TRINIDAD AND TOBAGO'})
   o:TableData( 'ELO',{ 'TV','TUVALU'})
   o:TableData( 'ELO',{ 'TW','TAIWAN, PROVINCE OF CHINA'})
   o:TableData( 'ELO',{ 'TZ','TANZANIA, UNITED REPUBLIC OF'})
   o:TableData( 'ELO',{ 'UA','UKRAINE'})
   o:TableData( 'ELO',{ 'UG','UGANDA'})
   o:TableData( 'ELO',{ 'UM','UNITED STATES MINOR OUTLYING ISLANDS'})
   o:TableData( 'ELO',{ 'US','UNITED STATES'})
   o:TableData( 'ELO',{ 'UY','URUGUAY'})
   o:TableData( 'ELO',{ 'UZ','UZBEKISTAN'})
   o:TableData( 'ELO',{ 'VA','HOLY SEE {VATICAN CITY STATE)'})
   o:TableData( 'ELO',{ 'VC','SAINT VINCENT AND THE GRENADINES'})
   o:TableData( 'ELO',{ 'VE','VENEZUELA'})
   o:TableData( 'ELO',{ 'VG','VIRGIN ISLANDS, BRITISH'})
   o:TableData( 'ELO',{ 'VI','VIRGIN ISLANDS, US'})
   o:TableData( 'ELO',{ 'VN','VIET NAM'})
   o:TableData( 'ELO',{ 'VU','VANUATU'})
   o:TableData( 'ELO',{ 'WF','WALLIS AND FUTUNA'})
   o:TableData( 'ELO',{ 'WS','SAMOA'})
   o:TableData( 'ELO',{ 'XZ','INSTALLATIONS IN INTERNATIONAL WATERS'})
   o:TableData( 'ELO',{ 'YE','YEMEN'})
   o:TableData( 'ELO',{ 'YT','MAYOTTE'})
   o:TableData( 'ELO',{ 'ZA','SOUTH AFRICA'})
   o:TableData( 'ELO',{ 'ZM','ZAMBIA'})
   o:TableData( 'ELO',{ 'ZW','ZIMBABWE'})
   o:TableData( 'ELO',{ 'TF','FRENCH SOUTHERN TERRITORIES'})

EndIf

//Status da Due
AtuStatusDUE()

Return nil


/*
Função     : AtuStatusDUE()
Objetivo   : Atualização do Status da DUE por filiais do sistema
Retorno    : 
Autor      : WFS - Wilsimar Fabrício da Silva
Data       : 26/05/2017
*/
Static Function AtuStatusDUE()
Local aSM0:= {}
Local nCont, cOldFilial

Begin Sequence

   If !AvFlags("DU-E")
      Break
   EndIf
   
   cOldFilial:= cFilAnt
   aSM0:= FWLoadSM0()
   
   For nCont:= 1 To Len(aSM0)
      If aSm0[nCont][1] == cEmpAnt
         cFilAnt:= aSm0[nCont][2]
         AtuStFilial(cFilAnt)
      EndIf
   Next

   cFilAnt:= cOldFilial
End Sequence
Return

/*
Função     : AtuStFilial()
Objetivo   : Query para atualização, por filial
Retorno    : 
Autor      : WFS - Wilsimar Fabrício da Silva
Data       : 26/05/2017
*/
Static Function AtuStFilial(cFil)
Local cQuery

   cQuery:= "Select R_E_C_N_O_ RECNO From " + RetSqlName("EEC") + " Where EEC_FILIAL = '" + cFil + "' And EEC_STTDUE = ''"
   If TcSrvType() <> "AS/400"
      cQuery += " And D_E_L_E_T_ <> '*'"
   EndIf

   cQuery:= ChangeQuery(cQuery)
   TcQuery cQuery Alias "TMPDUE" New

   TMPDUE->(DBGoTop())
   
   While TMPDUE->(!Eof())
      EEC->(DBGoTo(TMPDUE->(RECNO)))
   
      EEC->(RecLock("EEC", .F.))
      EEC->EEC_STTDUE:= DU400Status()
      EEC->(MsUnlock())
   
      TMPDUE->(DBSkip())      
   EndDo

   TMPDUE->(DBCloseArea())
Return