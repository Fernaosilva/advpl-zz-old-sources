/*
Funcao      : UISDHTWK
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Inclusão dos campos de diferimento na tabela SW8 (Itens da Invoice)
Autor       : Nilson/Thiago
Data/Hora   : 11:52 hrs
Revisao     : 17/03/2011
Obs.        : - Criação dos campos de diferimento na tabela SWN(Itens da Nota Fiscal)
              - Criação dos campos de diferimento na tabela SWZ(Operações de CFO)
              - Compatibilização dos campos de diferimento na tabela SW8 (Itens da Invoice) 
*/

*----------------------*
User Function UISDHTWK(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UISDHTWK(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo    := "Alteração de campos de crédito presumido de ICMS"
   oUpd:cDescricao := " Este Update implementa as melhorias das seguintes rotinas: Em C.F.O (EICOP100) a alteração consiste no ajuste dos campos %Diferimento (WZ_ICMSDIF), %Cred.Pres. (WZ_PCREPRE), %Max.Cred.Pr (WZ_ICMS_CP), %Min.ICMS Rc (WZ_ICMS_PD) do arquivo Operação (SWZ). Na rotina de Desembaraço (EICDI502), consiste na criação dos campos %Diferimento, Diferimento, %Max.Cr.Pres, % Cred.Pres., Cred.Presum., %Min.ICMS Rc, Icms Devido do arquivo Itens de Invoice (SW8) . Em Recebimento de Importação (EICDI154) também foram criados os campos %Min.ICMS Rc, %Diferimento, % Cred.Pres., %Max.Cred.Pr e alterados Diferimento, Cred.Presum., ICMS Pg. Des no arquivo Itens de Nota Fiscal (SWN)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UISDHTWK(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*-------------------------*
   
   //////////////////////
   //Criação de Campos // (SWN)                                                                                                                    
   //////////////////////     
   //                   "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"     ,"X3_DESCRIC"                   ,"X3_DESCSPA"                  ,"X3_DESCENG"                  ,"X3_PICTURE"        ,"X3_VALID"                                   ,"X3_USADO"    ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"  ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   o:TableData("SX3"  ,{"SWN"        ,"72"       ,"WN_VICMDIF" ,"N"       ,12           ,2            ,"Diferimento"   ,"Diferimento"   ,"Diferimento"   , "Valor do ICMS diferido"      ,"Valor do ICMS diferido"      ,"Valor do ICMS diferido"      ,"@E 999,999,999.99" ,""                                           ,TODOS_MODULOS ,""               ,""      ,1          ,""           ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,"N"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SWN"        ,"73"       ,"WN_VICM_CP" ,"N"       ,12           ,2            ,"Cred.Presum."  ,"Cred.Presum."  ,"Cred.Presum."  , "Valor Cred Presumido ICMS"   ,"Valor Cred Presumido ICMS"   ,"Valor Cred Presumido ICMS"   ,"@E 999,999,999.99" ,""                                           ,TODOS_MODULOS ,""               ,""      ,1          ,""           ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,"N"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SWN"        ,"74"       ,"WN_VICM_PD" ,"N"       ,12           ,2            ,"ICMS Pg. Des"  ,"ICMS Pg. Des"  ,"ICMS Pg. Des"  , "Valor ICMS pago no Desemb"   ,"Valor ICMS pago no Desemb"   ,"Valor ICMS pago no Desemb"   ,"@E 999,999,999.99" ,""                                           ,TODOS_MODULOS ,""               ,""      ,1          ,""           ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,"N"        ,            ,           ,           ,            ,           ,         })     
   o:TableData("SX3"  ,{"SWN"        ,"C0"       ,"WN_PICM_PD" ,"N"       ,8            ,4            ,"%Min.ICMS Rc"  ,"%Min.ICMS Rc"  ,"%Min.ICMS Rc"  , "% Minimo de ICMS a Recolher" ,"% Minimo de ICMS a Recolher" ,"% Minimo de ICMS a Recolher" ,"@E 999.9999"       ,""                                           ,TODOS_MODULOS ,""               ,""      ,1          ,""           ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,"N"        ,            ,           ,           ,            ,           ,         })  
   o:TableData("SX3"  ,{"SWN"        ,"C1"       ,"WN_PICMDIF" ,"N"       ,8            ,4            ,"%Diferimento"  ,"%Diferimento"  ,"%Diferimento"  , "% de Diferimento"            ,"% de Diferimento"            ,"% de Diferimento"            ,"@E 999.9999"       ,""                                           ,TODOS_MODULOS ,""               ,""      ,1          ,""           ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,"N"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SWN"        ,"C2"       ,"WN_PICM_CP" ,"N"       ,6            ,2            ,"% Cred.Pres."  ,"% Cred.Pres."  ,"% Cred.Pres."  , "% de Credito Presumido"      ,"% de Credito Presumido"      ,"% de Credito Presumido"      ,"@E 999.99"         ,""                                           ,TODOS_MODULOS ,""               ,""      ,1          ,""           ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,"N"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SWN"        ,"C3"       ,"WN_PLIM_CP" ,"N"       ,6            ,2            ,"%Max.Cred.Pr"  ,"%Max.Cred.Pr"  ,"%Max.Cred.Pr"  , "% Maximo de Cred.Presumido"  ,"% Maximo de Cred.Presumido"  ,"% Maximo de Cred.Presumido"  ,"@E 999.99"         ,""                                           ,TODOS_MODULOS ,""               ,""      ,1          ,""           ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,"N"        ,            ,           ,           ,            ,           ,         })

   //////////////////////
   //Criação de Campos // (SWZ)                                                                                                                    
   //////////////////////     
   //           "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"     ,"X3_DESCRIC"                   ,"X3_DESCSPA"                  ,"X3_DESCENG"                  ,"X3_PICTURE"        ,"X3_VALID"                                   ,"X3_USADO"    ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"  ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   o:TableData("SX3"  ,{"SWZ"        ,"18"       ,"WZ_ICMSDIF" ,"N"       ,8            ,4            ,"%Diferimento"  ,"%Diferimento"  ,"%Diferimento"  , "% Diferimento de ICMS"       ,"% Diferimento de ICMS"       ,"% Diferimento de ICMS"       ,"@E 999.9999"       ,"Positivo() .And. OP100Valid('WZ_ICMSDIF')"  ,TODOS_MODULOS ,""               ,""      ,1          ,""           ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,"N"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SWZ"        ,"19"       ,"WZ_PCREPRE" ,"N"       ,6            ,2            ,"% Cred.Pres."  ,"% Cred.Pres."  ,"% Cred.Pres."  , "% de Credito Presumido"      ,"% de Credito Presumido"      ,"% de Credito Presumido"      ,"@E 999.99"         ,"Positivo() .And. OP100Valid('WZ_ICMS_CP')"  ,TODOS_MODULOS ,""               ,""      ,1          ,""           ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,"N"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SWZ"        ,"20"       ,"WZ_ICMS_CP" ,"N"       ,6            ,2            ,"%Max.Cred.Pr"  ,"%Max.Cred.Pr"  ,"%Max.Cred.Pr"  , "% Maximo de Cred.Presumido"  ,"% Maximo de Cred.Presumido"  ,"% Maximo de Cred.Presumido"  ,"@E 999.99"         ,"Positivo() .And. OP100Valid('WZ_ICMS_CP')"  ,TODOS_MODULOS ,""               ,""      ,1          ,""           ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,"N"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SWZ"        ,"21"       ,"WZ_ICMS_PD" ,"N"       ,6            ,2            ,"%Min.ICMS Rc"  ,"%Min.ICMS Rc"  ,"%Min.ICMS Rc"  , "% Minimo de ICMS a Recolher" ,"% Minimo de ICMS a Recolher" ,"% Minimo de ICMS a Recolher" ,"@E 999.99"         ,"Positivo() .And. OP100Valid('WZ_ICMS_PD')"  ,TODOS_MODULOS ,""               ,""      ,1          ,""           ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,"N"        ,            ,           ,           ,            ,           ,         })
   

   //////////////////////
   //Criação dos Campos//  (SW8)                                                                                                                  
   //////////////////////  
   //           "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL"  ,"X3_TITULO"     ,"X3_TITSPA"    ,"X3_TITENG"     ,"X3_DESCRIC"                   ,"X3_DESCSPA"                  ,"X3_DESCENG"                 ,"X3_PICTURE"         ,"X3_VALID"                                   ,"X3_USADO"    ,"X3_RELACAO"    ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"  ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX"    ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER","X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   o:TableData("SX3"  ,{"SW8"        ,"77"       ,"W8_PICMDIF" ,"N"       ,08            ,4            ,"%Diferimento" ,"%Diferimento"  ,"%Diferimento" , "% de Diferimento"            ,"% de Diferimento"             ,"% de Diferimento"           ,"@E 999.9999"        ,""                                           ,TODOS_MODULOS ,""              ,""      ,1          ,""           ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,""           ,""             ,""             ,""           ,""        ,""          ,""          ,""         ,"N"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SW8"        ,"78"       ,"W8_VICMDIF" ,"N"       ,12            ,2            ,"Diferimento"  ,"Diferimento"   ,"Diferimento"  , "Valor do ICMS diferido"      ,"Valor do ICMS diferido"       ,"Valor do ICMS diferido"     ,"@E 999,999,999.99"  ,""                                           ,TODOS_MODULOS ,""              ,""      ,1          ,""           ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,""           ,""             ,""             ,""           ,""        ,""          ,""          ,""         ,"N"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SW8"        ,"79"       ,"W8_PICM_CP" ,"N"       ,06            ,2            ,"%Max.Cr.Pres" ,"%Max.Cr.Pres"  ,"%Max.Cr.Pres" , "%Max. de Cred. Presumido"    ,"%Max. de Cred. Presumido"     ,"%Max. de Cred. Presumido"   ,"@E 999.99"          ,""                                           ,TODOS_MODULOS ,""              ,""      ,1          ,""           ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,""           ,""             ,""             ,""           ,""        ,""          ,""          ,""         ,"N"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SW8"        ,"80"       ,"W8_PCREPRE" ,"N"       ,06            ,2            ,"% Cred.Pres." ,"% Cred.Pres."  ,"% Cred.Pres." , "% de Credito Presumido"      ,"% de Credito Presumido"       ,"% de Credito Presumido"     ,"@E 999.99"          ,""                                           ,TODOS_MODULOS ,""              ,""      ,1          ,""           ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,""           ,""             ,""             ,""           ,""        ,""          ,""          ,""         ,"N"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SW8"        ,"81"       ,"W8_VICM_CP" ,"N"       ,12            ,2            ,"Cred.Presum." ,"Cred.Presum."  ,"Cred.Presum." , "Valor Cred Presumido ICMS"   ,"Valor Cred Presumido ICMS"    ,"Valor Cred Presumido ICMS"  ,"@E 999,999,999.99"  ,""                                           ,TODOS_MODULOS ,""              ,""      ,1          ,""           ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,""           ,""             ,""             ,""           ,""        ,""          ,""          ,""         ,"N"        ,            ,           ,           ,            ,           ,         })   
   o:TableData("SX3"  ,{"SW8"        ,"82"       ,"W8_ICMS_PD" ,"N"       ,06            ,2            ,"%Min.ICMS Rc" ,"%Min.ICMS Rc"  ,"%Min.ICMS Rc" , "%Min. de ICMS a Recolher"    ,"%Min. de ICMS a Recolher"     ,"%Min. de ICMS a Recolher"   ,"@E 999.99"          ,""                                           ,TODOS_MODULOS ,""              ,""      ,1          ,""           ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,""           ,""             ,""             ,""           ,""        ,""          ,""          ,""         ,"N"        ,            ,           ,           ,            ,           ,         }) 
   o:TableData("SX3"  ,{"SW8"        ,"83"       ,"W8_VLICMDV" ,"N"       ,12            ,2            ,"Icms Devido"  ,"Icms Devido"   ,"Icms Devido"  , "Valor do Icms Devido"        ,"Valor do Icms Devido"         ,"Valor do Icms Devido"       ,"@E 999,999,999.99"  ,""                                           ,TODOS_MODULOS ,""              ,""      ,1          ,""           ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,""           ,""             ,""             ,""           ,""        ,""          ,""          ,""         ,"N"        ,            ,           ,           ,            ,           ,         })  
    
  
   /////////////////////////
   //Criação de Parâmetros//
   /////////////////////////
   //o:TableData("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                        ,"X6_DSCSPA"                        ,"X6_DSCENG"                         ,"X6_DESC1" ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2" ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD"  ,"X6_CONTSPA"  ,"X6_CONTENG"  ,"X6_PROPRI" ,"X6_PYME", "X6_VALID", "X6_INIT", "X6_DEPOR", "X6_DEFSPA", "X6_DEFENG"})
     o:TableData("SX6",{ "  "      ,"MV_AICMDIF" ,"N"       ,"Aliquota de ICMS para diferimento" ,"Aliquota de ICMS para diferimento","Aliquota de ICMS para diferimento" ,""         ,""           ,""           ,""         ,""           ,""           ,"18"          ,"18"          ,"18"          ,"S"         ,"N"      ,           ,          ,           ,            ,            })
   
 
   ///////////////////////////////////
   //Carregamento do Help de Campos //
   ///////////////////////////////////     
   Aadd(o:aHelpProb,{"WN_VICMDIF",{"Valor do ICMS diferido"}})
   Aadd(o:aHelpProb,{"WN_VICM_CP",{"Valor Cred Presumido ICMS"}})
   Aadd(o:aHelpProb,{"WN_VICM_PD",{"Valor ICMS pago no Desemb"}})   
   Aadd(o:aHelpProb,{"WN_PICM_PD",{"% Minimo de ICMS a Recolher"}})
   Aadd(o:aHelpProb,{"WN_PICMDIF",{"% de Diferimento"}})  
   Aadd(o:aHelpProb,{"WN_PICM_CP",{"% de Credito Presumido"}})
   Aadd(o:aHelpProb,{"WN_PLIM_CP",{"% Maximo de Cred.Presumido"}})
   
   Aadd(o:aHelpProb,{"WZ_ICMSDIF",{"% Diferimento de ICMS"}})  
   Aadd(o:aHelpProb,{"WZ_PCREPRE",{"% de Credito Presumido"}}) 
   Aadd(o:aHelpProb,{"WZ_ICMS_CP",{"% Maximo de Cred.Presumido"}}) 
   Aadd(o:aHelpProb,{"WZ_ICMS_PD",{"% Minimo de ICMS a Recolher"}}) 
         
   Aadd(o:aHelpProb,{"W8_PICMDIF",{"% de Diferimento"}})
   Aadd(o:aHelpProb,{"W8_VICMDIF",{"Valor do ICMS diferido"}})
   Aadd(o:aHelpProb,{"W8_PICM_CP",{"%Max. de Cred. Presumido"}})
   Aadd(o:aHelpProb,{"W8_PCREPRE",{"% de Credito Presumido"}})
   Aadd(o:aHelpProb,{"W8_VICM_CP",{"Valor Cred Presumido ICMS"}})
   Aadd(o:aHelpProb,{"W8_ICMS_PD",{"%Min. de ICMS a Recolher"}})
   Aadd(o:aHelpProb,{"W8_VLICMDV",{"Valor do Icms Devido"}}) 
   
Return o:cTexto 
