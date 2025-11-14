
/*
Funcao      : UMxxxxxx
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : 
Data/Hora   : 
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UEDDE(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o| UEDDE(o)}}} 
   oUpd:cTitulo    := "Nova rotina de DDE integrada ao Siscomex Web Exportação (DE-Web)"
   oUpd:cDescricao := "Este Update implementa a nova rotina de geração de Declaração de Despacho de Exportação (DDE) no módulo Easy Export Control (SIGAEEC) originada a partir do processo de Embarque de Exportação. "+;
                      "Esta nova rotina consiste em oferecer a possibilidade de gerar o arquivo de lote da DDE (XML) para transmissão por estrutura própria no Siscomex Web."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UEDDE(o)
*-------------------------*
   
   Local aSX3EE9 :={}, cSeqCpo:= cOrdem:= cCampo1:= cCampo2:= ""
   Local i, aOrd := SaveOrd({"SX3"})
   SX3->(DbSetOrder(2))
   SX3->(dbSeek("EEX_MARK"))
   Do While SX3->(!Eof() .and. Left(SX3->X3_CAMPO, 8) = "EEX_MARK")
      cSeqCpo := SubStr(AllTrim(SX3->X3_CAMPO), 9)
      aAdd( aSX3EE9, { AllTrim(SX3->X3_CAMPO), "EEX_PESB"+cSeqCpo, "EEX_EMB"+cSeqCpo, SX3->X3_ORDEM } )
      SX3->(dbSkip())
   EndDo
   aSort(aSX3EE9,,, {|x, y| x[4] < y[4]})
   RestOrd(aORD,.T.)
   
   o:TableStruct("SX3",{"X3_ARQUIVO"  ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"      ,"X3_DESCRIC"            ,"X3_DESCSPA"              ,"X3_DESCENG"         ,"X3_PICTURE"            ,"X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX"                        ,"X3_CBOXSPA"                     ,"X3_CBOXENG"                     ,"X3_PICTVAR" ,"X3_WHEN"              ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData( "SX3", {"EWJ"         ,"22"       ,"EWJ_SERVIC" ,"C"       ,2            ,0            ,"Servico"      ,"Servicio"     ,"Service"        ,"Servico"               ,"Servicio"                ,"Service"            , ""                     ,""          ,NAO_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"N"         ,""          ,""          ,""           ,""          ,""                               ,""                               ,""                               ,""           ,""                     ,""          ,""          ,"1"         ,""         ,            ,           ,           ,            ,           ,         })
   o:TableData( "SX3", {"EEX"         ,"A7"       ,"EEX_ID"     ,"C"       ,10           ,0            ,"ID. Cont."    ,"ID. Cont."    ,"Contr. ID"      ,"ID da Contratação"     ,"ID de la Contratacion"   ,"Contracting ID"     , ""                     ,""          ,TODOS_AVG   ,""               ,""      ,"1"        ,""              ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,""                               ,""                               ,""                               ,""           ,".F."                  ,""          ,""          ,"1"         ,"S"        ,""          ,""         ,"N"        ,"N"         ,"N"        ,         })
   o:TableData( "SX3", {"EEX"         ,"A8"       ,"EEX_TRANS"  ,"C"       ,1            ,0            ,"Rel.Transito" ,"Rel.Transito" ,"Rel.Transito"   ,"Realiza transito"      ,"Realiza transito"        ,"Realiza transito"   , "@!"                   ,""          ,TODOS_AVG   ,""               ,""      ,"1"        ,""              ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,"1=Sim;2=Nao"                    ,"1=Sim;2=Nao"                    ,"1=Sim;2=Nao"                    ,""           ,""                     ,""          ,""          ,"1"         ,"S"        ,""          ,""         ,"N"        ,"N"         ,"N"        ,         })   
   o:TableData( "SX3", {"EEX"         ,"A9"       ,"EEX_CUBAGE" ,"N"       ,15           ,4            ,"Cubagem"      ,"Cubagem"      ,"Cubagem"        ,"Cubagem"               ,"Cubagem"                 ,"Cubagem"            , "@E 9,999,999,999.9999",""          ,TODOS_AVG   ,""               ,""      ,"1"        ,""              ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,""                               ,""                               ,""                               ,""           ,""                     ,""          ,""          ,"1"         ,"S"        ,""          ,""         ,"N"        ,"N"         ,"N"        ,         })
   o:TableData( "SX3", {"EEZ"         ,"A7"       ,"EEZ_ID"     ,"C"       ,10           ,0            ,"ID. Cont."    ,"ID. Cont."    ,"Contr. ID"      ,"ID da Contratação"     ,"ID de la Contratacion"   ,"Contracting ID"     , ""                     ,""          ,TODOS_AVG   ,""               ,""      ,"1"        ,""              ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,""                               ,""                               ,""                               ,""           ,""                     ,""          ,""          ,""          ,"S"        ,""          ,""         ,"N"        ,"N"         ,"N"        ,         })
   o:TableData( "SX3", {"EEZ"         ,"A8"       ,"EEZ_CHVNFE" ,"C"       ,44           ,0            ,"Chave NFe"    ,"Chave NFe"    ,"Chave NFe"      ,"Chave da NFe SEFAZ"    ,"Chave da NFe SEFAZ"      ,"Chave da NFe SEFAZ" , "@!"                   ,""          ,TODOS_AVG   ,""               ,""      ,"1"        ,""              ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,""                               ,""                               ,""                               ,""           ,""                     ,""          ,""          ,""          ,"S"        ,""          ,""         ,"N"        ,"N"         ,"N"        ,         })
   o:TableData( "SX3", {"EEM"         ,"30"       ,"EEM_CHVNFE" ,"C"       ,44           ,0            ,"Chave NFe"    ,"Chave NFe"    ,"Chave NFe"      ,"Chave da NFe SEFAZ"    ,"Chave da NFe SEFAZ"      ,"Chave da NFe SEFAZ" , "@!"                   ,""          ,TODOS_AVG   ,""               ,""      ,"1"        ,""              ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ,""           ,""          ,""                               ,""                               ,""                               ,""           ,""                     ,""          ,""          ,""          ,"S"        ,""          ,""         ,"N"        ,"N"         ,"N"        ,         })
   
   o:TableData( "SX3", {"EEX"         ,"B0"       ,"EEX_TIPOPX" ,"C"       ,1            ,0            ,"Tip.Op.Exp"   ,"Tip.Op.Exp"   ,"Tip.Op.Exp"     ,"Tip.Op.Exportação"     ,"Tip.Op.Exportação"       ,"Tip.Op.Exportação"  , "@!"                   ,"NaoVazio()",TODOS_AVG   ,""               ,""      ,"1"        ,""              ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,"S"          ,""          ,"#SI400GeraBox('EEX_TIPOPX','P')","#SI400GeraBox('EEX_TIPOPX','S')","#SI400GeraBox('EEX_TIPOPX','E')",""           ,""                     ,""          ,""          ,"1"         ,"S"        ,""          ,""         ,"N"        ,"N"         ,"N"        ,         })
   o:TableData( "SX3", {"EEX"         ,"B1"       ,"EEX_DETOPX" ,"C"       ,1            ,0            ,"Det.Op.Exp"   ,"Det.Op.Exp"   ,"Det.Op.Exp"     ,"Det.Op.Exportação"     ,"Det.Op.Exportação"       ,"Det.Op.Exportação"  , "@!"                   ,"NaoVazio()",TODOS_AVG   ,""               ,""      ,"1"        ,""              ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,"S"          ,""          ,"#SI400GeraBox('EEX_DETOPX','P')","#SI400GeraBox('EEX_DETOPX','S')","#SI400GeraBox('EEX_DETOPX','E')",""           ,""                     ,""          ,""          ,"1"         ,"S"        ,""          ,""         ,"N"        ,"N"         ,"N"        ,         })
   o:TableData( "SX3", {"EEX"         ,"B2"       ,"EEX_SDETOP" ,"C"       ,2            ,0            ,"Sub.Det.Op"   ,"Sub.Det.Op"   ,"Sub.Det.Op"     ,"Sub.Det.Op.Export"     ,"Sub.Det.Op.Export"       ,"Sub.Det.Op.Export"  , "@!"                   ,""          ,TODOS_AVG   ,""               ,""      ,"1"        ,""              ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,"#SI400GeraBox('EEX_SDETOP','P')","#SI400GeraBox('EEX_SDETOP','S')","#SI400GeraBox('EEX_SDETOP','E')",""           ,'SI400W("EEX_SDETOP")' ,""          ,""          ,"1"         ,"S"        ,""          ,""         ,"N"        ,"N"         ,"N"        ,         })
   
   //LGS-05/01/2016
   o:TableData( "SX3", {"EEX"         ,"B3"       ,"EEX_ODLTIP" ,"C"       ,4            ,0            ,"Tp.Doc.Int"   ,"Tp.Doc.Int"   ,"Tp.Doc.Int"     ,"Tp.Doc.Instrutivo"     ,"Tp.Doc.Instrutivo"       ,"Tp.Doc.Instrutivo"  , "@!"                   ,""          ,TODOS_AVG   ,""               ,""      ,"1"        ,""              ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,"#SI400GeraBox('EEX_ODLTIP','P')","#SI400GeraBox('EEX_ODLTIP','S')","#SI400GeraBox('EEX_ODLTIP','E')",""           ,""                     ,""          ,""          ,"1"         ,"S"        ,""          ,""         ,"N"        ,"N"         ,"N"        ,         })
   o:TableData( "SX3", {"EEX"         ,"B4"       ,"EEX_ODLIDT" ,"C"       ,20           ,0            ,"Ident.Doc"    ,"Ident.Doc"    ,"Ident.Doc"      ,"Identificador Doc."    ,"Identificador Doc."      ,"Identificador Doc." , "@!"                   ,"NaoVazio()",TODOS_AVG   ,""               ,"EEXF3" ,"1"        ,""              ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,""                               ,""                               ,""                               ,""           ,'SI400W("EEX_ODLIDT")' ,""          ,""          ,"1"         ,"S"        ,""          ,""         ,"N"        ,"N"         ,"N"        ,         })
   //LGS-02/03/2016
   o:TableData( "SX3", {"EEX"         ,"B5"       ,"EEX_SEQLOT" ,"C"       ,3            ,0            ,"Seq.Lote"     ,"Seq.Lote"     ,"Seq.Lote"       ,"ID Sequencia Lote."    ,"ID Sequencia Lote."      ,"ID Sequencia Lote." , "@!"                   ,""          ,TODOS_AVG   ,""               ,""      ,"1"        ,""              ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,""                               ,""                               ,""                               ,""           ,""                     ,""          ,""          ,""          ,"S"        ,""          ,""         ,"N"        ,"N"         ,"N"        ,         })
   
   For i:=1 To Len(aSX3EE9)
       cCampo1 := AllTrim(aSX3EE9[i][2])
       cCampo2 := AllTrim(aSX3EE9[i][3])
       cOrdem := aSX3EE9[i][4]
       o:TableStruct("SX3",{"X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO" ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"                           ,"X3_TITSPA"                           ,"X3_TITENG"                           ,"X3_DESCRIC"                          ,"X3_DESCSPA"                          ,"X3_DESCENG"                          ,"X3_PICTURE"           ,"X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX"      ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
       o:TableData( "SX3", {"EEX"        ,cOrdem     ,cCampo1    ,"N"       ,15           ,4            ,"P.Bru.Tot"+SubStr(AllTrim(cCampo1),9),"P.Bru.Tot"+SubStr(AllTrim(cCampo1),9),"P.Bru.Tot"+SubStr(AllTrim(cCampo1),9),"P.Bru.Tot"+SubStr(AllTrim(cCampo1),9),"P.Bru.Tot"+SubStr(AllTrim(cCampo1),9),"P.Bru.Tot"+SubStr(AllTrim(cCampo1),9),"@E 9,999,999,999.9999",""          ,TODOS_AVG   ,""               ,""      ,"1"        ,""              ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ,""           ,""          ,""             ,""             ,""             ,""           ,""        ,""          ,""          ,"3"         ,"S"        ,""          ,""         ,"N"        ,"N"         ,"N"        ,         })
       o:TableData( "SX3", {"EEX"        ,cOrdem     ,cCampo2    ,"C"       ,20           ,0            ,"Embalagem"+SubStr(AllTrim(cCampo2),9),"Embalagem"+SubStr(AllTrim(cCampo2),9),"Embalagem"+SubStr(AllTrim(cCampo2),9),"Embalagem"+SubStr(AllTrim(cCampo2),9),"Embalagem"+SubStr(AllTrim(cCampo2),9),"Embalagem"+SubStr(AllTrim(cCampo2),9),"@!"                   ,""          ,TODOS_AVG   ,""               ,""      ,"1"        ,""              ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ,""           ,""          ,""             ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,"S"        ,""          ,""         ,"N"        ,"N"         ,"N"        ,         })
       o:TableData( "HELP",{cCampo1,"Peso Bruto Total"+SubStr(AllTrim(cCampo1),9),""})
   Next
    
   o:TableData("HELP"   ,{"EWJ_SERVIC","Servicos",""                        })
   o:TableData("HELP"   ,{"EEX_ID"    ,"Lote de declaração de despacho",""  })
   o:TableData("HELP"   ,{"EEX_TRANS" ,"Será realizado transito?"      ,""  })
   o:TableData("HELP"   ,{"EEZ_ID"    ,"Lote de declaração de despacho",""  })
   o:TableData("HELP"   ,{"EEX_CUBAGE","Metragem cúbica total do volume","" })
   o:TableData("HELP"   ,{"EEZ_CHVNFE","Numero da chave de acesso da Nfe",""})
   o:TableData("HELP"   ,{"EEM_CHVNFE","Numero da chave de acesso da Nfe",""})
   o:TableData("HELP"   ,{"EEX_TIPOPX","Tipo de Operação de Exportação"  ,""})
   o:TableData("HELP"   ,{"EEX_DETOPX","Detalhamento da Operação de Exportação",""   })
   o:TableData("HELP"   ,{"EEX_SDETOP","Subdetalhamento da Operação de Exportação",""})
   
   //LGS-05/01/2016
   o:TableData("HELP"   ,{"EEX_ODLTIP","Tipo de Documentos Instrutivos",""      })
   o:TableData("HELP"   ,{"EEX_ODLIDT","Identificador do Tipo Doc.Instrutivo",""})
   o:TableData("HELP"   ,{"EEX_SEQLOT","ID Sequencial do lote DDE-Web" ,""  }) 
   
   o:TableStruct("SX2",{"X2_CHAVE", "X2_ARQUIVO"             , "X2_UNICO"                             						})
   o:TableData("SX2"  ,{"EEX"     , "EEX"+SM0->M0_CODIGO+"0" , "EEX_FILIAL+EEX_NUM+EEX_PREEMB+EEX_ID" 						})
   o:TableData("SX2"  ,{"EEZ"     , "EEZ"+SM0->M0_CODIGO+"0" , "EEZ_FILIAL+EEZ_PREEMB+EEZ_CNPJ+EEZ_SER+EEZ_NF+EEZ_ID"	})
   o:TableData("SX2"  ,{"EWJ"     , "EEZ"+SM0->M0_CODIGO+"0" , "EWJ_FILIAL+EWJ_ID+EWJ_SERVIC" 								})
   
   o:TableData('MENU',{'SIGAEEC','EECSI100',{'Atualizações','Siscomex'},'EECSI100',{'Siscomex Web','Siscomex Web','Siscomex Web'},'1',{'EEP','EER'},'xxxxxxxxxx','0'})
   
   o:TableStruct("SIX",{ "INDICE","ORDEM" ,"CHAVE"                                                ,"DESCRICAO"                                                        ,"DESCSPA"                                                          ,"DESCENG"                                                          ,"PROPRI","F3" ,"NICKNAME" ,"SHOWPESQ"})
   o:TableData(  "SIX",{"EWY"    , '1'    ,"EWY_FILIAL + EWY_ID + EWY_PREEMB + EWY_SEQ_RE"        ,"Filial + Id.Lote + Embarque + Seq.RE"                             ,"Filial + Id.Lote + Embarque + Seq.RE"                             ,"Filial + Id.Lote + Embarque + Seq.RE"                             ,'S'     , ''  ,''         ,'S'       })
   o:TableData(  "SIX",{'EWJ'    , '4'    ,'EWJ_FILIAL+EWJ_SERVIC+EWJ_STATUS+EWJ_ID'              ,'Cod. Servico + Cod. Status + ID. Cont.'                           ,'Cod. Servico + Cod. Status + id. Cont.'                           ,'Cod. Servico + Cod. Status + id. Cont.'                           ,'S'     , ''  ,''         ,'S'       })
   o:TableData(  "SIX",{'EEX'    , '1'    ,'EEX_FILIAL+EEX_PREEMB+EEX_ID'                         ,'Proc.Embarq. + ID. Cont.'                                         ,'Proc.Embarq. + Id. Cont.'                                         ,'Proc.Embarq. + Id. Cont.'                                         ,'S'     , ''  ,''         ,'S'       })
   o:TableData(  "SIX",{'EEX'    , '4'    ,'EEX_FILIAL+EEX_ID'                                    ,'ID. Cont.'                                                        ,'Id. Cont.'                                                        ,'Id. Cont.'                                                        ,'S'     , ''  ,''         ,'S'       })
   o:TableData(  "SIX",{'EEZ'    , '1'    ,'EEZ_FILIAL+EEZ_PREEMB+EEZ_CNPJ+EEZ_SER+EEZ_NF+EEZ_ID' ,'Proc.Embarq. + CNPJ Estabe. + Serie Nf. + Nota Fiscal + ID. Cont.','Proc.Embarq. + CNPJ Estabe. + Serie Nf. + Nota Fiscal + id. Cont.','Proc.Embarq. + CNPJ Estabe. + Serie Nf. + Nota Fiscal + id. Cont.','S'     , ''  ,''         ,'S'       })
   o:TableData(  "SIX",{'EEZ'    , '2'    ,'EEZ_FILIAL+EEZ_PREEMB+EEZ_ID'                         ,'Proc.Embarq. + ID. Cont.'                                         ,'Proc.Embarq. + Id. Cont.'                                         ,'Proc.Embarq. + Id. Cont.'                                         ,'S'     , ''  ,''         ,'S'       })

   o:TableStruct("SX2",{"X2_CHAVE","X2_PATH","X2_ARQUIVO"             ,"X2_NOME"             ,"X2_NOMESPA"          ,"X2_NOMEENG"          ,"X2_ROTINA","X2_MODO","X2_MODOUN","X2_MODOEMP","X2_DELET","X2_TTS","X2_UNICO"                                       ,"X2_PYME","X2_MODULO","X2_DISPLAY"})
   o:TableData("SX2"  ,{"EWY"     ,"\DATA\" ,"EWY"+SM0->M0_CODIGO+"0" ,"Hist.RE.Lote.DDE-WEB","Hist.RE.Lote.DDE-WEB","Hist.RE.Lote.DDE-WEB",""         ,"C"      ,"C"        ,"C"         ,0         ,""      ,"EWY_FILIAL+EWY_ID+EWY_PREEMB+EWY_RE+EWY_SEQ_RE" ,"S"      , 29        ,            })

   o:TableStruct("SX3",{"X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"      ,"X3_DESCRIC"             ,"X3_DESCSPA"              ,"X3_DESCENG"              ,"X3_PICTURE"        ,"X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA"    ,"X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})   
   o:TableData("SX3"  ,{"EWY"        ,"01"       ,"EWY_FILIAL" ,"C"       ,2            ,0            ,"Filial"       ,"Sucursal"     ,"Branch"         ,"Filial"                 ,"Sucursal"                ,"Branch"                  , ""                 ,""          ,NAO_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""       ,""              ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EWY"        ,"02"       ,"EWY_ID"     ,"C"       ,10           ,0            ,"ID. Cont."    ,"ID. Cont."    ,"Contr. ID"      ,"ID da Contratação"      ,"ID de la Contratacion"   ,"Contracting ID"          , ""                 ,""          ,TODOS_AVG   ,""               ,""      ,"1"        ,""              ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""       ,""              ,""          ,""          ,""       ,""         ,""         ,""         ,"S"      ,""          ,""         ,"N"        ,"N"         ,"N"        ,         })
   o:TableData("SX3"  ,{"EWY"        ,"03"       ,"EWY_PREEMB" ,"C"       ,20           ,""           ,"Proc.Embarq." ,"Proc.Embarq." ,"Proc.Embarq."   ,"Processo de Embarque"   ,"Processo de Embarque"    ,"Processo de Embarque"    , ""                 ,""          ,TODOS_AVG   ,""               ,""      ,"1"        ,""              ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""       ,""              ,""          ,""          ,""       ,""         ,""         ,""         ,"S"      ,""          ,""         ,"N"        ,"N"         ,"N"        ,         })
   o:TableData("SX3"  ,{"EWY"        ,"04"       ,"EWY_RE"     ,"C"       ,12           ,""           ,"Nro. RE"      ,"Nro. RE"      ,"Nro. RE"        ,"Nro. Do RE no Siscomex" ,"Nro. Do RE no Siscomex"  ,"Nro. Do RE no Siscomex"  , "@R 99/9999999-999",""          ,TODOS_AVG   ,""               ,""      ,"1"        ,""              ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""       ,""              ,""          ,""          ,""       ,""         ,""         ,""         ,"S"      ,""          ,""         ,"N"        ,"N"         ,"N"        ,         })
   o:TableData("SX3"  ,{"EWY"        ,"05"       ,"EWY_SEQ_RE" ,"C"       ,2            ,""           ,"Seq.RE"       ,"Seq.RE"       ,"Seq.RE"         ,"Numero Sequencial RE"   ,"Numero Sequencial RE"    ,"Numero Sequencial RE"    , ""                 ,""          ,TODOS_AVG   ,""               ,""      ,"1"        ,""              ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""       ,""              ,""          ,""          ,""       ,""         ,""         ,""         ,"S"      ,""          ,""         ,"N"        ,"N"         ,"N"        ,         })   
   
   o:TableStruct("HELP" ,{"NOME"      ,"PROBLEMA"                         })
   o:TableData("HELP"   ,{"EWY_FILIAL","Filial do Sistema"                })
   o:TableData("HELP"   ,{"EWY_ID"    ,"Lote de declaração de despacho"   })
   o:TableData("HELP"   ,{"EWY_PREEMB","Numero do processo de embarque"   })
   o:TableData("HELP"   ,{"EWY_RE"    ,"Registro de exportação"           })
   o:TableData("HELP"   ,{"EWY_SEQ_RE","Numero sequencial de gravação"    })
   o:TableData("HELP"   ,{"EEZ_CHVNFE","Numero da chave de acesso da Nfe."})
   o:TableData("HELP"   ,{"EEM_CHVNFE","Numero da chave de acesso da Nfe."})
   
   o:TableStruct("SXB", {"XB_ALIAS", "XB_TIPO", "XB_SEQ", "XB_COLUNA", "XB_DESCRI"          , "XB_DESCSPA"      , "XB_DESCENG"      , "XB_CONTEM"     , "XB_WCONTEM"})
   o:TableData  ("SXB", {"EEXF3"   , "1"      , "01"    , "RE"       , "Inf.Navio/Viagem"   , "Inf.Navio/Viagem", "Inf.Navio/Viagem", "EEC"           ,			   })
   o:TableData  ("SXB", {"EEXF3"   , "2"      , "01"    , "01"       , ""                   , ""			       , ""                , "SI400DETF3()"  ,			   })
   o:TableData  ("SXB", {"EEXF3"   , "5"      , "01"    , ""         , ""                   , ""			       , ""                , "&(ReadVar())"  ,			   })

   /*-------------------------------------*/
   /* Atualização de campos já existentes */
   /*-------------------------------------*/
   o:TableStruct("SX3",{"X3_CAMPO" , "X3_FOLDER"},2)
   o:TableData( "SX3", {"EEX_RLFJ" , "1"        }  )
   
   o:TableStruct("SX3",{"X3_CAMPO"   , "X3_USADO", "X3_BROWSE"},2)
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
   
   o:TableStruct("SX5",{"X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI"                                  ,"X5_DESCSPA"                                ,"X5_DESCENG"}) 
   o:TableData(  "SX5",{""         , "00"      , "E4"     , "Tipo de Operação de Exportação"            ,"Tipo de Operação de Exportação"            ,"Tipo de Operação de Exportação"  })
   o:TableData(  "SX5",{""         , "00"      , "E5"     , "Detalhamento da Operação de Exportação"    ,"Detalhamento da Operação de Exportação"    ,"Detalhamento da Operação de Exportação"  })
   o:TableData(  "SX5",{""         , "00"      , "E6"     , "Subdetalhamento da Operação de Exportação" ,"Subdetalhamento da Operação de Exportação" ,"Subdetalhamento da Operação de Exportação"  })
   
   //LGS-05/01/2016
   o:TableData(  "SX5",{""         , "00"      , "E8"     , "Tipo de Documentos Instrutivos"            ,"Tipo de Documentos Instrutivos"            ,"Tipo de Documentos Instrutivos"             })
   
   o:TableData(  "SX5",{""         , "E4"      , "1"      , "Normal"                                    ,"Normal"                                    ,"Normal"})
   o:TableData(  "SX5",{""         , "E5"      , "1"      , "Recinto Alfandegado"                       ,"Recinto Alfandegado"                       ,"Recinto Alfandegado"          })
   o:TableData(  "SX5",{""         , "E5"      , "2"      , "REDEX"                                     ,"REDEX"                                     ,"REDEX"                        })
   o:TableData(  "SX5",{""         , "E5"      , "3"      , "Estabelecimento do Exportador"             ,"Estabelecimento do Exportador"             ,"Estabelecimento do Exportador"})
   o:TableData(  "SX5",{""         , "E5"      , "9"      , "Situações Especiais"                       ,"Situações Especiais"                       ,"Situações Especiais"          })
   o:TableData(  "SX5",{""         , "E6"      , "1"      , "Consumo a Bordo"                           ,"Consumo a Bordo"                           ,"Consumo a Bordo"          })
   o:TableData(  "SX5",{""         , "E6"      , "2"      , "Comb/Lub Navio de Guerra Estrangeiro"      ,"Comb/Lub Navio de Guerra Estrangeiro"      ,"Comb/Lub Navio de Guerra Estrangeiro"          })
   o:TableData(  "SX5",{""         , "E6"      , "3"      , "Transformação Exp. Temp. em Definitiva"    ,"Transformação Exp. Temp. em Definitiva"    ,"Transformação Exp. Temp. em Definitiva"          })
   o:TableData(  "SX5",{""         , "E6"      , "4"      , "ED Pedras e Jóias"                         ,"ED Pedras e Jóias"                         ,"ED Pedras e Jóias"          })
   o:TableData(  "SX5",{""         , "E6"      , "5"      , "ED Mercadoria em Mãos"                     ,"ED Mercadoria em Mãos"                     ,"ED Mercadoria em Mãos"          })
   o:TableData(  "SX5",{""         , "E6"      , "6"      , "ED Veículo M Próprio"                      ,"ED Veículo M Próprio"                      ,"ED Veículo M Próprio"          })
   o:TableData(  "SX5",{""         , "E6"      , "7"      , "Remicex"                                   ,"Remicex"                                   ,"Remicex"          })
   o:TableData(  "SX5",{""         , "E6"      , "8"      , "Exportação Ficta"                          ,"Exportação Ficta"                          ,"Exportação Ficta"          })
   o:TableData(  "SX5",{""         , "E6"      , "9"      , "Exportação Ficta REPETRO"                  ,"Exportação Ficta REPETRO"                  ,"Exportação Ficta REPETRO"          })
   o:TableData(  "SX5",{""         , "E6"      , "10"     , "DAC - Depósito Alfandegado Certificado"    ,"DAC - Depósito Alfandegado Certificado"    ,"DAC - Depósito Alfandegado Certificado"          })
   o:TableData(  "SX5",{""         , "E6"      , "31"     , "Loja Franca - Jóias e Pedras Preciosas"    ,"Loja Franca - Jóias e Pedras Preciosas"    ,"Loja Franca - Jóias e Pedras Preciosas"          })
   
   //LGS-05/01/2016
   o:TableData(  "SX5",{""         , "E8"      ,"1"       , "CERTIFICADO KIMBERLEY (DIAMANTES)"         ,"CERTIFICADO KIMBERLEY (DIAMANTES)"         , "CERTIFICADO KIMBERLEY (DIAMANTES)"              })
   o:TableData(  "SX5",{""         , "E8"      ,"2"       , "CERTIFICADO DE ORIGEM DE CAFÉ"             ,"CERTIFICADO DE ORIGEM DE CAFÉ"             , "CERTIFICADO DE ORIGEM DE CAFÉ"                  })
   o:TableData(  "SX5",{""         , "E8"      ,"3"       , "CERTIFICADO DE PADRONIZAÇÃO P/ MARMÓRES"   ,"CERTIFICADO DE PADRONIZAÇÃO P/ MARMÓRES"   , "CERTIFICADO DE PADRONIZAÇÃO P/ MARMÓRES"        })
   o:TableData(  "SX5",{""         , "E8"      ,"4"       , "CERTIFICADO PADRONIZAÇÃO CAUDA LAGOSTA"    ,"CERTIFICADO PADRONIZAÇÃO CAUDA LAGOSTA"    , "CERTIFICADO PADRONIZAÇÃO CAUDA LAGOSTA"         })
   o:TableData(  "SX5",{""         , "E8"      ,"5"       , "GUIA DE LIBERAÇÃO DO IPHAN"                ,"GUIA DE LIBERAÇÃO DO IPHAN"                , "GUIA DE LIBERAÇÃO DO IPHAN"                     })
   o:TableData(  "SX5",{""         , "E8"      ,"6"       , "FATURA COMERCIAL - VENDA NO EXTERIOR"      ,"FATURA COMERCIAL - VENDA NO EXTERIOR"      , "FATURA COMERCIAL - VENDA NO EXTERIOR"           })
   o:TableData(  "SX5",{""         , "E8"      ,"7"       , '"LICENÇAS CITES, DO IBAMA"'                ,'"LICENÇAS CITES, DO IBAMA"'                , '"LICENÇAS CITES, DO IBAMA"'                     })
   o:TableData(  "SX5",{""         , "E8"      ,"8"       , "OBRAS ARTE E OFÍCIOS PERÍODO MONARQUICO"   ,"OBRAS ARTE E OFÍCIOS PERÍODO MONARQUICO"   , "OBRAS ARTE E OFÍCIOS PERÍODO MONARQUICO"        })
   o:TableData(  "SX5",{""         , "E8"      ,"9"       , "LIVROS ANTIGOS BRASILEIROS"                ,"LIVROS ANTIGOS BRASILEIROS"                , "LIVROS ANTIGOS BRASILEIROS"                     })
   o:TableData(  "SX5",{""         , "E8"      ,"10"      , "ROMANEIO (PACKING LIST)"                   ,"ROMANEIO (PACKING LIST)"                   , "ROMANEIO (PACKING LIST)"                        })
   o:TableData(  "SX5",{""         , "E8"      ,"11"      , "DARF NO CASO DE IMP. DE EXPORTAÇÃO"        ,"DARF NO CASO DE IMP. DE EXPORTAÇÃO"        , "DARF NO CASO DE IMP. DE EXPORTAÇÃO"             })
   o:TableData(  "SX5",{""         , "E8"      ,"12"      , "GUIA DE TRÁFEGO - ARMAS"                   ,"GUIA DE TRÁFEGO - ARMAS"                   , "GUIA DE TRÁFEGO - ARMAS"                        })
   o:TableData(  "SX5",{""         , "E8"      ,"13"      , "MANIFESTO INTERNACIONAL DE CARGA"          ,"MANIFESTO INTERNACIONAL DE CARGA"          , "MANIFESTO INTERNACIONAL DE CARGA"               })
   o:TableData(  "SX5",{""         , "E8"      ,"50"      , "CERTIFICADO FITOSSANITÁRIO"                ,"CERTIFICADO FITOSSANITÁRIO"                , "CERTIFICADO FITOSSANITÁRIO"                     })
   o:TableData(  "SX5",{""         , "E8"      ,"51"      , "OUTROS DOCUMENTOS"                         ,"OUTROS DOCUMENTOS"                         , "OUTROS DOCUMENTOS"                              })
   
Return NIL