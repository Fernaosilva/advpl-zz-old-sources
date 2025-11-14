/*
Funcao      : UITVPJRH
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Inclusão dos campos de ICMS de Pauta com DI Eletrônica
Autor       : Nilson
Data/Hora   : 15/09/2016 
Revisão     :
*/
*----------------------*
User Function UITVPJRH(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UITVPJRH(o)}} }
   oUpd:cTitulo    := "Cálculo da majoração de ICMS relativo ao FECP no módulo SIGAEIC"
   oUpd:cDescricao := "Este update tem por objetivo criar os campos necessários no dicionários de dados para habilitar o sistema a calcular na Nota Fiscal de Importação o valor do ICMS Majorado relativo ao FECP (Fundo Estadual de Combate à Pobreza e às Desigualdades Sociais) " +;
                      "com base no percentual informado na operação de C.F.O apropriado à um ou mais itens do processo."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITVPJRH(o)
*-------------------------*
 
   //////////////////////
   //Criação de Campos // (SWN)                                                                                                                    
   //////////////////////     
   o:TableStruct("SX3",{"X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"  ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"     ,"X3_DESCRIC"               ,"X3_DESCSPA"                  ,"X3_DESCENG"                  ,"X3_PICTURE"        ,"X3_VALID"                                        ,"X3_USADO"    ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"        ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})

   o:TableData("SX3"  ,{"SWZ"        ,"25"/*28*/ ,"WZ_ALFECP" ,"N"       ,6            ,2            ,"% ICMS FECP"   ,"% ICMS FECP"   ,"% ICMS FECP"   ,"Percentual ICMS F.E.C.P"  ,"Percentual de ICMS F.E.C.P"  ,"Percentual de ICMS F.E.C.P"  ,"@E 999.99"         ,"Positivo() .And. OP100Valid('WZ_PFECP')"         ,TODOS_MODULOS ,""               ,""      ,1          ,TAM+DEC+USO        ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,"N"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SYD"        ,"46"/*D3*/ ,"YD_ICMFECP","N"       ,6            ,2            ,"% ICMS FECP"   ,"% ICMS FECP"   ,"% ICMS FECP"   ,"Percentual ICMS F.E.C.P"  ,"Percentual de ICMS F.E.C.P"  ,"Percentual de ICMS F.E.C.P"  ,"@E 999.99"         ,""                                                ,TODOS_MODULOS ,""               ,""      ,1          ,TAM+DEC+USO        ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,"2"         ,"N"        ,            ,           ,           ,            ,           ,         })

   o:TableData("SX3"  ,{"SWN"        ,"93"/*28*/ ,"WN_ALFECP" ,"N"       ,6            ,2            ,"% ICMS FECP"   ,"% ICMS FECP"   ,"% ICMS FECP"   ,"Percentual ICMS F.E.C.P"  ,"Percentual de ICMS F.E.C.P"  ,"Percentual de ICMS F.E.C.P"  ,"@E 999.99"         ,"Positivo() .And. OP100Valid('WZ_PFECP')"         ,TODOS_MODULOS ,""               ,""      ,1          ,TAM+DEC+USO        ,""         ,""           ,""          ,"S"         ,"V"         ,"R"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,"N"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SWN"        ,"94"/*D4*/ ,"WN_VLFECP" ,"N"       ,12           ,2            ,"Vl.ICMS FECP"  ,"Vl.ICMS FECP"  ,"Vl.ICMS FECP"  ,"Valor de ICMS F.E.C.P"    ,"Valor de ICMS F.E.C.P"       ,"Valor de ICMS F.E.C.P"       ,"@E 999,999,999.99" ,""                                                ,TODOS_MODULOS ,""               ,""      ,1          ,TAM+DEC+USO        ,""         ,""           ,""          ,"S"         ,"V"         ,"R"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,"N"        ,            ,           ,           ,            ,           ,         })

   o:TableData("SX3"  ,{"EIW"        ,"29"/*D3*/ ,"EIW_ALFECP","N"       ,6            ,2            ,"% ICMS FECP"   ,"% ICMS FECP"   ,"% ICMS FECP"   ,"Percentual ICMS F.E.C.P"  ,"Percentual de ICMS F.E.C.P"  ,"Percentual de ICMS F.E.C.P"  ,"@E 999.99"         ,""                                                ,TODOS_MODULOS ,""               ,""      ,1          ,TAM+DEC+USO        ,""         ,""           ,""          ,"S"         ,"V"         ,"R"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,"N"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EIW"        ,"30"/*D4*/ ,"EIW_VLFECP","N"       ,12           ,2            ,"Vl.ICMS FECP"  ,"Vl.ICMS FECP"  ,"Vl.ICMS FECP"  ,"Valor de ICMS F.E.C.P"    ,"Valor de ICMS F.E.C.P"       ,"Valor de ICMS F.E.C.P"       ,"@E 999,999,999.99" ,""                                                ,TODOS_MODULOS ,""               ,""      ,1          ,TAM+DEC+USO        ,""         ,""           ,""          ,"S"         ,"V"         ,"R"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,"N"        ,            ,           ,           ,            ,           ,         })

   o:TableData("SX3"  ,{"EI1"        ,"19"/*D4*/ ,"EI1_VLFECP","N"       ,12           ,2            ,"Vl.ICMS FECP"  ,"Vl.ICMS FECP"  ,"Vl.ICMS FECP"  ,"Valor de ICMS F.E.C.P"    ,"Valor de ICMS F.E.C.P"       ,"Valor de ICMS F.E.C.P"       ,"@E 999,999,999.99" ,""                                                ,TODOS_MODULOS ,""               ,""      ,1          ,TAM+DEC+USO        ,""         ,""           ,""          ,"S"         ,"V"         ,"R"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,"N"        ,            ,           ,           ,            ,           ,         })

   o:TableData("SX3"  ,{"EI2"        ,"64"/*D3*/ ,"EI2_ALFECP","N"       ,6            ,2            ,"% ICMS FECP"   ,"% ICMS FECP"   ,"% ICMS FECP"   ,"Percentual ICMS F.E.C.P"  ,"Percentual de ICMS F.E.C.P"  ,"Percentual de ICMS F.E.C.P"  ,"@E 999.99"         ,""                                                ,TODOS_MODULOS ,""               ,""      ,1          ,TAM+DEC+USO        ,""         ,""           ,""          ,"S"         ,"V"         ,"R"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,"N"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EI2"        ,"65"/*D4*/ ,"EI2_VLFECP","N"       ,12           ,2            ,"Vl.ICMS FECP"  ,"Vl.ICMS FECP"  ,"Vl.ICMS FECP"  ,"Valor de ICMS F.E.C.P"    ,"Valor de ICMS F.E.C.P"       ,"Valor de ICMS F.E.C.P"       ,"@E 999,999,999.99" ,""                                                ,TODOS_MODULOS ,""               ,""      ,1          ,TAM+DEC+USO        ,""         ,""           ,""          ,"S"         ,"V"         ,"R"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,"N"        ,            ,           ,           ,            ,           ,         })
 
   o:TableData("SX3"  ,{"EI3"        ,"27"/*D4*/ ,"EI3_VLFECP","N"       ,12           ,2            ,"Vl.ICMS FECP"  ,"Vl.ICMS FECP"  ,"Vl.ICMS FECP"  ,"Valor de ICMS F.E.C.P"    ,"Valor de ICMS F.E.C.P"       ,"Valor de ICMS F.E.C.P"       ,"@E 999,999,999.99" ,""                                                ,TODOS_MODULOS ,""               ,""      ,1          ,TAM+DEC+USO        ,""         ,""           ,""          ,"S"         ,"V"         ,"R"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,"N"        ,            ,           ,           ,            ,           ,         })

 
   ///////////////////////////////////
   //Carregamento do Help de Campos //
   /////////////////////////////////// 
   
   Aadd(o:aHelpProb, {"WZ_ALFECP"  ,{'Percentual de ICMS Majorado em relação ao programa FECP (Fundo Estadual de Combate à Pobreza e às Desigualdades Sociais) da operação de C.F.O'}}) 
   Aadd(o:aHelpProb, {"YD_ICMFECP" ,{'Percentual de ICMS Majorado em relação ao programa FECP (Fundo Estadual de Combate à Pobreza e às Desigualdades Sociais) da N.c.m'}}) 
   Aadd(o:aHelpProb, {"WN_ALFECP"  ,{'Percentual de ICMS Majorado em relação ao programa FECP (Fundo Estadual de Combate à Pobreza e às Desigualdades Sociais) do item da Nota Fiscal'}})
   Aadd(o:aHelpProb, {"WN_VLFECP"  ,{'Valor de ICMS Majorado em relação ao programa FECP (Fundo Estadual de Combate à Pobreza e às Desigualdades Sociais) do item da Nota Fiscal'}})       
   Aadd(o:aHelpProb, {"EIW_ALFECP" ,{'Percentual de ICMS Majorado em relação ao programa FECP (Fundo Estadual de Combate à Pobreza e às Desigualdades Sociais) da Nota Fiscal de Transferência de Posse.'}})
   Aadd(o:aHelpProb, {"EIW_VLFECP" ,{'Valor de ICMS Majorado em relação ao programa FECP (Fundo Estadual de Combate à Pobreza e às Desigualdades Sociais) da Nota Fiscal de Transferência de Posse.'}})       
   Aadd(o:aHelpProb, {"EI1_VLFECP" ,{'Valor de ICMS Majorado em relação ao programa FECP (Fundo Estadual de Combate à Pobreza e às Desigualdades Sociais) no Cabeçalho do custo realizado.'}})       
   Aadd(o:aHelpProb, {"EI2_ALFECP" ,{'Percentual de ICMS Majorado em relação ao programa FECP (Fundo Estadual de Combate à Pobreza e às Desigualdades Sociais) no detalhe do custo realizado'}}) 
   Aadd(o:aHelpProb, {"EI2_VLFECP" ,{'Valor de ICMS Majorado em relação ao programa FECP (Fundo Estadual de Combate à Pobreza e às Desigualdades Sociais) no Detalhe do custo realizado.'}})       
   Aadd(o:aHelpProb, {"EI3_VLFECP" ,{'Valor de ICMS Majorado em relação ao programa FECP (Fundo Estadual de Combate à Pobreza e às Desigualdades Sociais) no Detalhe Cfo.+Tec. do custo realizado.'}})       

  
Return o:cTexto 
