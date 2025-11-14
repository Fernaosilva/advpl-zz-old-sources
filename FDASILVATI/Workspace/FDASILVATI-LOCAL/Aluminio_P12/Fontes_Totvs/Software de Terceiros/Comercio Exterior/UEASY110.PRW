/*
Funcao      : UEASY110
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Allan Oliveira Monteiro
Data/Hora   : 
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UEASY110(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UEEXPORT(o)}}, {EIC,{|o|UIIMPORT(o)}}  }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:aDados    := { {|o|AtuSYB(o)} }
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UEEXPORT(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*-------------------------*
Local cDir, cTexto
Local cVar := "MV_AVG0135", cConteud := "\Comex\easylink"  


Begin Sequence

   cDir := GetSrvProfString("ROOTPATH","") + "\XML"
   
   If lIsDir(cDir)
      cTexto := "Não foi necessaria nenhuma atualização no dicionario de dados"   
      break
   EndIf
   
   SX6->(DbSetOrder(1))
   If SX6->(DbSeek(xFilial("SX6")+ AvKey(cVar,"X6_VAR")))
      If SX6->(RecLock("SX6",.F.)) 
         SX6->X6_CONTEUD := cConteud
         SX6->X6_CONTSPA := cConteud
         SX6->X6_CONTENG := cConteud
         cTexto := "O Campo X6_CONTEUD foi alterado com o conteudo:  "+  cConteud
      SX6->(MSUNLOCK())
      EndIf
   EndIf
   
End Sequence 

   
Return cTexto 



*-------------------------*
Static Function UIIMPORT(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*-------------------------*
//FSM - 10/11/2010 -
SX3->(DBSETORDER(2))
SX3->(DBSEEK(AVKEY("W4_ATO_CON","X3_CAMPO")))
cUsado :=SX3->X3_USADO
cRESERV:=SX3->X3_RESERV
cNoUsa :="€€€€€€€€€€€€€€€"
IF SX3->(DBSEEK(AVKEY("W4_FILIAL","X3_CAMPO")))
   cNoUsa :=SX3->X3_USADO
ENDIF
//Invoice Antecipada
//      "X3_ARQUIVO" ,"X3_ORDEM","X3_CAMPO"        ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"     ,"X3_TITSPA"    ,"X3_TITENG" , "X3_DESCRIC" ,"X3_DESCSPA","X3_DESCENG" ,"X3_PICTURE"  ,"X3_VALID","X3_USADO" ,"X3_RELACAO" ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV" ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX","X3_CBOXSPA" ,"X3_CBOXENG" ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
Aadd(o:aSX3,{        ,          ,"EW4_INVOIC"      ,          ,             ,             ,                ,               ,            ,              ,            ,             ,              ,          ,           ,             ,        ,           ,            ,           ,             ,            ,"S"         ,            ,            ,             ,            ,         ,             ,             ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })
Aadd(o:aSX3,{        ,          ,"EW4_DT_EMI"      ,          ,             ,             ,                ,               ,            ,              ,            ,             ,              ,          ,           ,             ,        ,           ,            ,           ,             ,            ,"S"         ,            ,            ,             ,            ,         ,             ,             ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })
Aadd(o:aSX3,{        ,          ,"EW4_MOEDA"       ,          ,             ,             ,                ,               ,            ,              ,            ,             ,              ,          ,           ,             ,        ,           ,            ,           ,             ,            ,"S"         ,            ,            ,             ,            ,         ,             ,             ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })
Aadd(o:aSX3,{        ,          ,"EW4_TOTINV"      ,          ,             ,             ,                ,               ,            ,              ,            ,             ,              ,          ,           ,             ,        ,           ,            ,           ,             ,            ,"S"         ,            ,            ,             ,            ,         ,             ,             ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })
Aadd(o:aSX3,{        ,          ,"EW4_DT_REC"      ,          ,             ,             ,                ,               ,            ,              ,            ,             ,              ,          ,           ,             ,        ,           ,            ,           ,             ,            ,"S"         ,            ,            ,             ,            ,         ,             ,             ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })
Aadd(o:aSX3,{        ,          ,"EW4_AGT_OK"      ,          ,             ,             ,                ,               ,            ,              ,            ,             ,              ,          ,           ,             ,        ,           ,            ,           ,             ,            ,"S"         ,            ,            ,             ,            ,         ,             ,             ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })
Aadd(o:aSX3,{        ,          ,"EW4_OK_SHP"      ,          ,             ,             ,                ,               ,            ,              ,            ,             ,              ,          ,           ,             ,        ,           ,            ,           ,             ,            ,"S"         ,            ,            ,             ,            ,         ,             ,             ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })
Aadd(o:aSX3,{        ,          ,"EW4_DT_IEA"      ,          ,             ,             ,                ,               ,            ,              ,            ,             ,              ,          ,           ,             ,        ,           ,            ,           ,             ,            ,"S"         ,            ,            ,             ,            ,         ,             ,             ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })
Aadd(o:aSX3,{        ,          ,"EW4_HAWB"        ,          ,             ,             ,                ,               ,            ,              ,            ,             ,              ,          ,           ,             ,        ,           ,            ,           ,             ,            ,"S"         ,            ,            ,             ,            ,         ,             ,             ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })

                                                                                                                                                                                                                                                                                                                                                                                                                                                                       
//Acerto no Usado do campo Moeda no Faturamento
Aadd(o:aSX3,{        ,          ,"YF_MOEFAT"       ,          ,             ,              ,               ,               ,            ,              ,            ,             ,              ,          ,TODOS_MODULOS,             ,      ,          , ,         ,           ,          ,         ,          ,          ,          ,          ,        ,             ,            ,           ,        ,          ,          ,            ,      ,            ,           ,           ,            ,           ,         })

//Nota fiscal
Aadd(o:aSX3,{        ,          ,"F1_CTR_NFC"      ,          ,12           ,              ,      ,      ,   ,      ,      ,       ,          ,           ,   ,               ,      ,          , ,         ,           ,          ,            ,          ,          ,          ,          ,        ,             ,            ,           ,        ,          ,          ,            ,      ,            ,           ,           ,            ,           ,         })

//SI - Posicao do Item
Aadd(o:aSX3,{       ,           ,"W1_POSIT"        ,          ,             ,              ,                ,              ,            ,              ,            ,             ,              ,          ,           ,"SI400NUMPOITEM()",      ,         , ,        ,           ,          ,         ,          ,          ,          ,          ,        ,             ,            ,           ,        ,          ,          ,            ,      ,            ,           ,           ,            ,           ,         })

//           X7_CAMPO   ,X7_SEQUENC   ,X7_REGRA                        ,X7_CDOMIN   ,X7_TIPO ,X7_SEEK ,X7_ALIAS ,X7_ORDEM ,X7_CHAVE ,X7_CONDIC ,X7_PROPI                                                                                                                                                                   
//SI 
Aadd(o:aSx7,{"W1_CLASS" ,"001"        ,'SI400Tabela("Y1",M->W1_CLASS)' ,            ,        ,        ,         ,         ,         ,          ,         })



o:TableStruct("SXB",{"XB_ALIAS" ,"XB_TIPO" ,"XB_SEQ" ,"XB_COLUNA" ,"XB_DESCRI"           ,"XB_DESCSPA"          ,"XB_DESCENG"          ,"XB_CONTEM"                })
//CFO
Aadd(o:aSXB,{         "SWZ"     , "3"      ,"01"     ,"01"        ,"Cadastra Novo"       ,"Incluye Nuevo"       ,"Add New"             ,'01#OP100INCLUI("SWX",,3)' })

//Relatório Saldo Armazem
//           "XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"       ,"XB_DESCSPA"        ,"X5_DESCENG"        ,"XB_CONTEM"
Aadd(o:aSXB,{  "SW2DA" ,   "1"  ,  "01"  ,    "DB"   , "Purchase Orders" ,  "Purchase Orders" ,  "Purchase Orders" ,           "SW2"           })
Aadd(o:aSXB,{  "SW2DA" ,   "2"  ,  "01"  ,    "01"   ,    "No. da DA"    ,     "No. da DA"    ,     "No. da DA"    ,            ""             })
Aadd(o:aSXB,{  "SW2DA" ,   "2"  ,  "02"  ,    "04"   ,      "Data"       ,       "Data"       ,       "Data"       ,            ""             })
Aadd(o:aSXB,{  "SW2DA" ,   "2"  ,  "03"  ,    "02"   ,   "Fornecedor"    ,    "Fornecedor"    ,    "Fornecedor"    ,            ""             })
Aadd(o:aSXB,{  "SW2DA" ,   "4"  ,  "01"  ,    "01"   ,    "No. da DA"    ,     "No. da DA"    ,     "No. da DA"    ,        "W2_HAWB_DA"       })
Aadd(o:aSXB,{  "SW2DA" ,   "4"  ,  "01"  ,    "02"   ,      "Data"       ,       "Data"       ,       "Data"       ,         "W2_PO_DT"        })
Aadd(o:aSXB,{  "SW2DA" ,   "4"  ,  "01"  ,    "03"   ,   "Fornecedor"    ,    "Fornecedor"    ,    "Fornecedor"    ,         "W2_FORN"         })
Aadd(o:aSXB,{  "SW2DA" ,   "4"  ,  "01"  ,    "04"   ,    "Proforma"     ,     "Proforma"     ,     "Proforma"     ,         "W2_NR_PRO"       })
Aadd(o:aSXB,{  "SW2DA" ,   "4"  ,  "02"  ,    "05"   ,      "Data"       ,       "Data"       ,       "Data"       ,         "W2_PO_DT"        })
Aadd(o:aSXB,{  "SW2DA" ,   "4"  ,  "02"  ,    "06"   ,    "No. da DA"    ,     "No. da DA"    ,     "No. da DA"    ,        "W2_HAWB_DA"       })
Aadd(o:aSXB,{  "SW2DA" ,   "4"  ,  "02"  ,    "07"   ,   "Fornecedor"    ,    "Fornecedor"    ,    "Fornecedor"    ,         "W2_FORN"         })
Aadd(o:aSXB,{  "SW2DA" ,   "4"  ,  "02"  ,    "08"   ,    "Proforma"     ,     "Proforma"     ,     "Proforma"     ,        "W2_NR_PRO"        })
Aadd(o:aSXB,{  "SW2DA" ,   "4"  ,  "03"  ,    "09"   ,   "Fornecedor"    ,    "Fornecedor"    ,    "Fornecedor"    ,         "W2_FORN"         })
Aadd(o:aSXB,{  "SW2DA" ,   "4"  ,  "03"  ,    "10"   ,    "No. da DA"    ,     "No. da DA"    ,     "No. da DA"    ,        "W2_HAWB_DA"       })
Aadd(o:aSXB,{  "SW2DA" ,   "4"  ,  "03"  ,    "11"   ,      "Data"       ,       "Data"       ,       "Data"       ,        "W2_PO_DT"         })
Aadd(o:aSXB,{  "SW2DA" ,   "4"  ,  "03"  ,    "12"   ,    "Proforma"     ,     "Proforma"     ,     "Proforma"     ,        "W2_NR_PRO"        })
Aadd(o:aSXB,{  "SW2DA" ,   "5"  ,  "01"  ,     ""    ,        ""         ,         ""         ,         ""         ,       "SW2->W2_HAWB_DA"   })
Aadd(o:aSXB,{  "SW2DA" ,   "6"  ,  "01"  ,     ""    ,        ""         ,         ""         ,         ""         , "!EMPTY(SW2->W2_HAWB_DA)" })

//Invoice Antecipada
//M11:       X3_ARQUIVO ,X3_ORDEM ,X3_CAMPO     ,X3_TIPO ,X3_TAMANHO  ,X3_DECIMAL ,X3_TITULO ,X3_TITSPA  ,X3_TITENG  ,X3_DESCRIC   ,X3_DESCSPA  ,X3_DESCENG   ,X3_PICTURE     ,X3_VALID     ,X3_USADO ,X3_RELACAO   ,X3_F3 ,X3_NIVEL ,X3_RESERV ,X3_CHECK ,X3_TRIGGER ,X3_PROPI , X3_BROWSE ,X3_VISUAL ,X3_CONTEXT ,X3_OBRIGAT ,X3_VLDUSER ,X3_CBOX                       ,X3_CBOXSPA                    ,X3_CBOXENG                     ,X3_PICTVAR ,X3_WHEN ,X3_INIBRW ,X3_GRPSXG ,X3_FOLDER ,X3_PYME ,X3_CONDSQL ,X3_CHKSQL ,X3_IDXSRV ,X3_ORTOGRA ,X3_IDXFLD ,X3_TELA 
Aadd(o:aSX3,{           ,         ,"EW4_FREINC" ,        ,            ,           ,          ,           ,           ,             ,            ,             ,               ,             ,         ,             ,      ,         ,          ,         ,           ,         ,           ,          ,           ,           ,           ,"1=SIM;2=NAO"                 ,"1=SI;2=NO"                   ,"1=YES;2=NO"                   ,           ,        ,          ,          ,          ,        ,           ,          ,           ,          ,          ,         })
Aadd(o:aSX3,{           ,         ,"EW4_SEGINC" ,        ,            ,           ,          ,           ,           ,             ,            ,             ,               ,             ,         ,             ,      ,         ,          ,         ,           ,         ,           ,          ,           ,           ,           ,"1=SIM;2=NAO"                 ,"1=SI;2=NO"                   ,"1=YES;2=NO"                   ,           ,        ,          ,          ,          ,        ,           ,          ,           ,          ,          ,         })
Aadd(o:aSX3,{           ,         ,"EW4_RATPOR" ,        ,            ,           ,          ,           ,           ,             ,            ,             ,               ,             ,         ,             ,      ,         ,          ,         ,           ,         ,           ,          ,           ,           ,           ,"1=PESO;2=PRECO;3=QUANTIDADE" ,"1=PESO;2=PRECO;3=CUANTIDAD"  ,"1=WEIGHT;2=PRICE;3=QUANTITY"  ,           ,        ,          ,          ,          ,        ,           ,          ,           ,          ,          ,         })
Aadd(o:aSX3,{           ,         ,"EW4_AGT_OK" ,        ,            ,           ,          ,           ,           ,             ,            ,             ,               ,             ,         ,             ,      ,         ,          ,         ,           ,         ,           ,          ,           ,           ,           ,"1=SIM;2=NAO"                 ,"1=SI;2=NO"                   ,"1=YES;2=NO"                   ,           ,        ,          ,          ,          ,        ,           ,          ,           ,          ,          ,         })
Aadd(o:aSX3,{           ,         ,"EW4_OK_SHP" ,        ,            ,           ,          ,           ,           ,             ,            ,             ,               ,             ,         ,             ,      ,         ,          ,         ,           ,         ,           ,          ,           ,           ,           ,"1=SIM;2=NAO"                 ,"1=SI;2=NO"                   ,"1=YES;2=NO"                   ,           ,        ,          ,          ,          ,        ,           ,          ,           ,          ,          ,         })
Aadd(o:aSX3,{           ,         ,"EW4_HAWB"   ,        ,            ,           ,          ,           ,           ,             ,            ,             ,               ,             ,         ,             ,      ,         ,          ,         ,           ,         ,           ,"V"       ,           ,           ,           ,                              ,                              ,                               ,           ,        ,          ,          ,          ,        ,           ,          ,           ,          ,          ,         })

//Alterando o filtro da consulta padrao EOD
Aadd(o:aSXB,{ "EOD   "     , "6"      ,"01"     ,"  "        ,   ,   ,   ,"SYR->YR_VIA = M->W2_TIPO_EM .And. !Empty(SYR->YR_PAIS_OR)"                               })

                       
//Exclui o filtro da consulta padrao SYR
aAdd(o:aDel,{"SXB"     ,{ "SYR   "     , "6"      ,"01"     ,  "  "      ,  ,   ,   ,                             }})

Aadd(o:aHelpProb ,{".EIC15401.",{'Código do Grupo de fornecedores.'}})
Aadd(o:aHelpSol,  {".EIC15401.",{'Código do Grupo de fornecedores.'}}) 
 
Aadd(o:aHelpProb ,{".EIC15402.",{'Código do Fornecedor.'}})
Aadd(o:aHelpSol,  {".EIC15402.",{'Código do Fornecedor.'}})

Aadd(o:aHelpProb ,{".EIC15403.",{'Loja'}})
Aadd(o:aHelpSol,  {".EIC15403.",{'Loja'}})

Aadd(o:aHelpProb ,{".EIC15404.",{'Tipo de relatório desejado.'}})
Aadd(o:aHelpSol,  {".EIC15404.",{'Tipo de relatório desejado.'}})

Aadd(o:aHelpProb ,{".EIC15405.",{'Código do importador.'}})
Aadd(o:aHelpSol,  {".EIC15405.",{'Código do importador.'}})

Aadd(o:aHelpProb ,{".EIC15406.",{'Código do Centro de Custo.'}})
Aadd(o:aHelpSol,  {".EIC15406.",{'Código do Centro de Custo.'}})

Aadd(o:aHelpProb ,{".EIC15407.",{'Data inicial para o intervalo da selecão.'}})
Aadd(o:aHelpSol,  {".EIC15407.",{'Data inicial para o intervalo da selecão.'}})

Aadd(o:aHelpProb ,{".EIC15408.",{'Data final para o intervalo da selecão.'}})
Aadd(o:aHelpSol,  {".EIC15408.",{'Data final para o intervalo da selecão.'}})

Aadd(o:aHelpProb ,{".EIC15409.",{'Indica a taxa do dia.'}})
Aadd(o:aHelpSol,  {".EIC15409.",{'Indica a taxa do dia.'}})

Aadd(o:aHelpProb ,{".EIC15101.",{'Código do Fornecedor.'}})
Aadd(o:aHelpSol,  {".EIC15101.",{'Código do Fornecedor.'}})

Aadd(o:aHelpProb ,{".EIC15102.",{'Loja.'}})
Aadd(o:aHelpSol,  {".EIC15102.",{'Loja.'}})

Aadd(o:aHelpProb ,{".EIC15103.",{'Código do Produto.'}})
Aadd(o:aHelpSol,  {".EIC15103.",{'Código do Produto.'}})

Aadd(o:aHelpProb ,{".EIC15104.",{'Data inicial para o intervalo da selecão.'}})
Aadd(o:aHelpSol,  {".EIC15104.",{'Data inicial para o intervalo da selecão.'}}) 

Aadd(o:aHelpProb ,{".EIC15105.",{'Data final para o intervalo da selecão.'}})
Aadd(o:aHelpSol,  {".EIC15105.",{'Data final para o intervalo da selecão.'}})

Aadd(o:aHelpProb ,{".EIC28501.",{'Qual o código do Fornecedor desejado.'}})
Aadd(o:aHelpSol,  {".EIC15101.",{'Qual o código do Fornecedor desejado.'}})

Aadd(o:aHelpProb ,{".EIC28502.",{'Loja.'}})
Aadd(o:aHelpSol,  {".EIC28502.",{'Loja.'}})

Aadd(o:aHelpProb ,{".EIC28503.",{'Data inicial para intervalo do filtro.'}})
Aadd(o:aHelpSol,  {".EIC28503.",{'Data inicial para intervalo do filtro.'}})

Aadd(o:aHelpProb ,{".EIC28504.",{'Data final para intervalo do filtro.'}})
Aadd(o:aHelpSol,  {".EIC28504.",{'Data final para intervalo do filtro.'}})

Aadd(o:aHelpProb ,{".EIC28505.",{'Considera dias uteis ou não.'}})
Aadd(o:aHelpSol,  {".EIC28505.",{'Considera dias uteis ou não.'}})

Aadd(o:aHelpProb ,{".EIC33001.",{'Código do Fornecedor.'}})
Aadd(o:aHelpSol,  {".EIC33001.",{'Código do Fornecedor.'}})

Aadd(o:aHelpProb ,{".EIC33002.",{'Loja.'}})
Aadd(o:aHelpSol,  {".EIC33002.",{'Loja.'}})

Aadd(o:aHelpProb ,{".EIC33003.",{'Data inicial para o intervalo da selecão.'}})
Aadd(o:aHelpSol,  {".EIC33003.",{'Data inicial para o intervalo da selecão.'}})

Aadd(o:aHelpProb ,{".EIC33004.",{'Data final para o intervalo da selecão.'}})
Aadd(o:aHelpSol,  {".EIC33004.",{'Data final para o intervalo da selecão.'}})

Aadd(o:aHelpProb ,{".EIC33005.",{'Status dos processos desejados.'}})
Aadd(o:aHelpSol,  {".EIC33005.",{'Status dos processos desejados.'}})

Aadd(o:aHelpProb ,{".EIC35001.",{'Código do processo desejado.'}})
Aadd(o:aHelpSol,  {".EIC35001.",{'Código do processo desejado.'}})

Aadd(o:aHelpProb ,{".EIC35002.",{'Código do importador.'}})
Aadd(o:aHelpSol,  {".EIC35002.",{'Código do importador.'}})

Aadd(o:aHelpProb ,{".EIC35003.",{'Código do fornecedor.'}})
Aadd(o:aHelpSol,  {".EIC35003.",{'Código do fornecedor.'}})

Aadd(o:aHelpProb ,{".EIC35004.",{'Loja.'}})
Aadd(o:aHelpSol,  {".EIC35004.",{'Loja.'}})

Aadd(o:aHelpProb ,{".EIC35005.",{'Código do grupo de fornecedores.'}})
Aadd(o:aHelpSol,  {".EIC35005.",{'Código do grupo de fornecedores.'}})

Aadd(o:aHelpProb ,{".EIC35006.",{'Data inicial para o intervalo da selecão.'}})
Aadd(o:aHelpSol,  {".EIC35006.",{'Data inicial para o intervalo da selecão.'}})

Aadd(o:aHelpProb ,{".EIC35007.",{'Data final para o intervalo da selecão.'}})
Aadd(o:aHelpSol,  {".EIC35007.",{'Data final para o intervalo da selecão.'}})

Aadd(o:aHelpProb ,{".EIC35008.",{'Tipo da parcela de câmbio.'}})
Aadd(o:aHelpSol,  {".EIC35008.",{'Tipo da parcela de câmbio.'}})

Aadd(o:aHelpProb ,{".EIC35009.",{'Escolha de processos com câmbio ou sem câmbio.'}})
Aadd(o:aHelpSol,  {".EIC35009.",{'Escolha de processos com câmbio ou sem câmbio.'}})

Aadd(o:aHelpProb ,{".EIC35010.",{'Ordem desejada do relatório.'}})
Aadd(o:aHelpSol,  {".EIC35010.",{'Ordem desejada do relatório.'}})

Aadd(o:aHelpProb ,{".EIC35011.",{'Informe o código do corretor.'}})
Aadd(o:aHelpSol,  {".EIC35011.",{'Informe o código do corretor.'}})

Aadd(o:aHelpProb ,{".EIC35012.",{'Informe o tipo de registro.'}})
Aadd(o:aHelpSol,  {".EIC35012.",{'Informe o tipo de registro.'}})

Aadd(o:aHelpProb ,{".EIC35013.",{'Informe o tipo de câmbio.'}})
Aadd(o:aHelpSol,  {".EIC35013.",{'Informe o tipo de câmbio.'}})

Aadd(o:aHelpProb ,{".EIC35014.",{'Informe o tipo de contrato.'}})
Aadd(o:aHelpSol,  {".EIC35014.",{'Informe o tipo de contrato.'}})

Aadd(o:aHelpProb ,{".EIR60001.",{'Escolha o tipo da consulta.'}})
Aadd(o:aHelpSol,  {".EIR60001.",{'Escolha o tipo da consulta.'}})

Aadd(o:aHelpProb ,{".EIR60002.",{'Entre com o código do fornecedor.'}})
Aadd(o:aHelpSol,  {".EIR60002.",{'Entre com o código do fornecedor.'}})

Aadd(o:aHelpProb ,{".EIR60003.",{'Loja.'}})
Aadd(o:aHelpSol,  {".EIR60003.",{'Loja.'}})

Aadd(o:aHelpProb ,{".EIR60004.",{'Entre com a data inicial para intervalo do filtro.'}})
Aadd(o:aHelpSol,  {".EIR60004.",{'Entre com a data inicial para intervalo do filtro.'}})

Aadd(o:aHelpProb ,{".EIR60005.",{'Entre com a data final para intervalo do filtro.'}})
Aadd(o:aHelpSol,  {".EIR60005.",{'Entre com a data final para intervalo do filtro.'}})

Aadd(o:aHelpProb ,{".EIR60006.",{'Escolha o tipo de registro desejado.'}})
Aadd(o:aHelpSol,  {".EIR60006.",{'Escolha o tipo de registro desejado.'}})

Aadd(o:aHelpProb ,{".EIR60007.",{'Tipo de relatório desejado.'}})
Aadd(o:aHelpSol,  {".EIR60007.",{'Tipo de relatório desejado.'}})

Aadd(o:aHelpProb ,{".EIR60008.",{'Escolha a forma de pagamento.'}})
Aadd(o:aHelpSol,  {".EIR60008.",{'Escolha a forma de pagamento.'}})

//           "X1_GRUPO" ,"X1_ORDEM"      ,"X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE","X1_IDFIL"
aAdd(o:aSX1,{"EIC154   ","04"            ,            ,           ,           ,            ,         ,            ,            ,           ,"C"   	 ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,       ,         ,           ,         ,            ,        })
         
//           INDICE  ,ORDEM    ,CHAVE                      ,DESCRICAO                 ,DESCSPA                 ,DESCENG                 ,PROPRI    ,F3      ,NICKNAME    ,SHOWPESQ
AADD(o:aSix,{"EW5"   ,"4"      ,"EW5_FILIAL+EW5_PO_NUM"    ,"Pedido Base"             ,"Pedido"                ,"Purchase"              ,"S"       ,""      ,""          ,"S"     })

// Inclusão da consulta padrão no campo Condição de Pagamento.
//             "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"           ,"X3_DESCRIC"  ,"X3_DESCSPA"   ,"X3_DESCENG"    ,"X3_PICTURE" ,"X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
Aadd(o:aSX3,{"EW4"        ,           ,"EW4_COND_P" ,          ,             ,             ,               ,               ,                      ,              ,               ,                ,             ,            ,            ,                 ,"SY6"   ,           ,                ,           ,             ,            ,            ,            ,            ,             ,            ,          ,               ,               ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })
//- by FSM - 09/11/2010 - Alteração da Ordem dos campos 'WB_CONTA' para Ordem 13 e 'WB_AGENCIA' para Ordem 12
//           "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG" ,"X3_DESCRIC"  ,"X3_DESCSPA"   ,"X3_DESCENG"    ,"X3_PICTURE" ,"X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3" ,"X3_NIVEL" ,"X3_RESERV","X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA" ,"X3_CBOXENG" ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
aAdd(o:aSX3,{             ,"12"       ,"WB_AGENCIA" ,          ,             ,             ,               ,               ,            ,              ,               ,                ,             ,            ,            ,            ,        ,           ,           ,           ,             ,            ,            ,            ,            ,             ,            ,          ,             ,             ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })
aAdd(o:aSX3,{             ,"13"       ,"WB_CONTA"   ,          ,             ,             ,               ,               ,            ,              ,               ,                ,             ,            ,            ,            ,        ,           ,           ,           ,             ,            ,            ,            ,            ,             ,            ,          ,             ,             ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })

//Alterado nome do campo e descrição
aAdd(o:aSX3,{             ,           ,"YR_CONTEIN" ,          ,             ,             ,"Conteineres"  ,               ,            ,"Conteineres" ,               ,                ,             ,            ,            ,            ,        ,           ,           ,           ,             ,            ,            ,            ,            ,             ,            ,          ,             ,             ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })
  
//           INDICE  ,ORDEM    ,CHAVE                                                                                            ,DESCRICAO                                                             ,DESCSPA                 ,DESCENG                 ,PROPRI    ,F3      ,NICKNAME    ,SHOWPESQ
AADD(o:aSix,{"SW6"   ,"2"      ,"W6_FILIAL+DTOS(W6_DT_DESE)+DTOS(W6_DT)+DTOS(W6_CHEG)+DTOS(W6_DT_EMB)"                           ,"Dt Desembar. + Dt Pagto.Imp +Dt Atracacao + Dt Embarque"             ,                        ,                        ,          ,        ,            ,        })

//FSM - 09/11/2010 - Alteração na picture do campo 'A5_MOE_US'
//           "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG" ,"X3_DESCRIC"  ,"X3_DESCSPA"   ,"X3_DESCENG"    ,"X3_PICTURE" ,"X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3" ,"X3_NIVEL" ,"X3_RESERV","X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA" ,"X3_CBOXENG" ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
aAdd(o:aSX3,{             ,           ,"A5_MOE_US"  ,          ,             ,             ,               ,               ,            ,              ,               ,                ,"@!"          ,            ,           ,            ,        ,           ,           ,           ,             ,            ,            ,            ,            ,             ,            ,          ,             ,             ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })

//FSM - 12/11/2010 - Alterado Usado e Browse do Campo 'W4_NAT_LSI'
aAdd(o:aSX3,{             ,           ,"W4_NAT_LSI"  ,          ,             ,             ,               ,               ,            ,              ,               ,                ,            ,            ,cNoUsa      ,            ,        ,           ,           ,           ,             ,            ,"N"         ,            ,            ,             ,            ,          ,             ,             ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })

//FSM - 12/11/2010 - Alterado Browse do Campo 'WP_NAT_LSI'
aAdd(o:aSX3,{             ,           ,"WP_NAT_LSI"  ,          ,             ,             ,               ,               ,            ,              ,               ,                ,            ,            ,            ,            ,        ,           ,           ,           ,             ,            ,"N"         ,            ,            ,             ,            ,          ,             ,             ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })


Return Nil

//TRP - 09/11/2010 - Acerto na tabela SYB
*------------------------*
Static Function AtuSYB(o)
*------------------------*
Local cTextSYB:= ""

SYB->(DbSetOrder(1))

If SYB->(DbSeek(xFilial("SYB") + "333"))
   Reclock("SYB",.F.)
   SYB->YB_DESCR := "ADICIONAL DE FRETE"
   SYB->(MsUnLock())
   cTextSYB:= "Despesa 333 da tabela SYB atualizada com sucesso!"
Endif

Return cTextSYB
