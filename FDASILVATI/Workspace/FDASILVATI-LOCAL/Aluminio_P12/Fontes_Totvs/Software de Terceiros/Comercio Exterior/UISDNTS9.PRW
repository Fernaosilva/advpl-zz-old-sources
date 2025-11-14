/*
Funcao      : UISDNTS9
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Inclusão dos campos de ICMS de Pauta com DI Eletrônica
Autor       : Nilson
Data/Hora   : 10/05/2011 - 
Revisão     :
*/
*----------------------*
User Function UISDNTS9(o)//Nao retire o parametro. No lugar de M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO) e no lugar de xxxxxx = Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UISDNTS9(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo    := "Ajuste do cálculo de ICMS de Pauta"
   oUpd:cDescricao := "Este Update implementa uma melhoria na rotina C.F.O (EICOP100) que consiste no ajuste do calculo de ICMS de Pauta na NF de entrada, onde cria o campo Tp.Paut.ICMS que deve ser preenchido juntamente com o campo ICMS Pauta na rotina de Produtos (MATA011). Cria também o campo ICMS Devido na rotina de Desembaraço (EICDI502) que permite a visualização do valor do ICMS dos itens da adição. O parâmetro MV_CALCICM é criado para tal e nele deve ser configurado o tipo de calculo de ICMS que o sistema realiza."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UISDNTS9(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Trade-Easy/Chamado TOTVS
*-------------------------*
 
   Private aOrdSX3 := {SX3->(INDEXORD()),SX3->(RECNO())}
   //////////////////////
   //Criação de Campos // (SWN)                                                                                                                    
   //////////////////////     
   //           "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"     ,"X3_DESCRIC"                    ,"X3_DESCSPA"                    ,"X3_DESCENG"                    ,"X3_PICTURE"            ,"X3_VALID"                                              ,"X3_USADO"    ,"X3_RELACAO"              ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"        ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX"                          ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
// Aadd(o:aSX3,{"SYD"        ,"46"       ,"YD_VLU_ICM" ,"N"       ,09           ,4            ,"Vlr Unid Icms" ,"Vlr Unid Icms","Vlr Unid Icms"  , "Valor da Pauta Fiscal de ICMS","Valor da Pauta Fiscal de ICMS" ,"Valor da Pauta Fiscal de ICMS" ,"@E 9,999.9999"         ,""                                                      ,TODOS_MODULOS ,""                        ,""      ,1          ,TAM+DEC+OBRIGAT+USO,""         ,""           ,""          ,"S"         ,            ,            ,""           ,""          ,""                                 ,""             ,""             ,""           ,""        ,""          ,""          ,"2"         ,           ,            ,           ,           ,            ,           ,         })    
   o:TableData("SX3"  ,{"SWZ"        ,"23"       ,"WZ_TPPICMS" ,"C"       ,01           ,0            ,"Tp.Paut.ICMS"  ,"Tp.Paut.ICMS"  ,"Tp.Paut.ICMS"  , "Tipo da Pauta de ICMS"        ,"Tipo da Pauta de ICMS"         ,"Tipo da Pauta de ICMS"         ,""                      ,"Pertence('123') .And. OP100Valid('WZ_TPPICMS')",TODOS_MODULOS ,""                        ,""      ,1          ,TAM+DEC+OBRIGAT+USO,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,"1=Peso;2=Quantidade;3=Nao Utiliza",""             ,""             ,""           ,""        ,""          ,""          ,""          ,"N"        ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EIJ"        ,"L1"       ,"EIJ_VLICMD" ,"N"       ,15           ,2            ,"ICMS Devido"   ,"ICMS Devido"   ,"ICMS Devido"   , "Valor do ICMS Devido"         ,"Valor do ICMS Devido"          ,"Valor do ICMS Devido"          ,"@E 999,999,999,999.99" ,""                                              ,TODOS_MODULOS ,""                        ,""      ,1          ,TAM+DEC+OBRIGAT+USO,""         ,""           ,""          ,"S"         ,"V"         ,"R"         ,""           ,""          ,""                                 ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,"N"        ,            ,           ,           ,            ,           ,         })     
   
   
   //Verificação dos campos de Suspensão, Diferimento e Crédito Presumido no arquivo SWZ para eventual modificação na validação
   //a fim de não permitir que os dois tratamentos sejam utilizados paralelamente
   
   SX3->(DbSetOrder(2))
   SX3->(DbGoTop())
   
   If !SX3->(DbSeek("W8_VLICMDV"))
      o:TableData("SX3"  ,{"SW8"        ,"83"        ,"W8_VLICMDV","N"        ,12          ,2            ,"Icms Devido"   ,"Icms Devido"   ,"Icms Devido"   , "Valor do Icms Devido"         ,"Valor do Icms Devido"         ,"Valor do Icms Devido"           ,"@E 999,999,999.99"     ,""                                                  ,TODOS_MODULOS ,""               ,""      ,1          ,""                 ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,""           ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,"N"        ,            ,           ,           ,            ,           ,         })  
   EndIf
   
   If SX3->(DbSeek("WZ_ICMSDIF"))
      o:TableData("SX3"  ,{             ,            ,"WZ_ICMSDIF",           ,            ,             ,                ,                ,                ,                                ,                                ,                                ,                        ,"Positivo() .And. OP100Valid('WZ_ICMSDIF')"         ,              ,                 ,        ,           ,                   ,           ,             ,            ,            ,            ,            ,             ,            ,             ,               ,               ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   EndIf
   If SX3->(DbSeek("WZ_PCREPRE"))
      o:TableData("SX3"  ,{             ,            ,"WZ_PCREPRE",           ,            ,             ,                ,                ,                ,                                ,                                ,                                ,                        ,"Positivo() .And. OP100Valid('WZ_PCREPRE')"         ,              ,                 ,        ,           ,                   ,           ,             ,            ,            ,            ,            ,             ,            ,             ,               ,               ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })   
   EndIf 
   If SX3->(DbSeek("WZ_ICMS_CP"))
      o:TableData("SX3"  ,{             ,            ,"WZ_ICMS_CP",           ,            ,             ,                ,                ,                ,                                ,                                ,                                ,                        ,"Positivo() .And. OP100Valid('WZ_ICMS_CP')"         ,              ,                 ,        ,           ,                   ,           ,             ,            ,            ,            ,            ,             ,            ,             ,               ,               ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })      
   EndIf
   If SX3->(DbSeek("WZ_ICMS_PD"))
      o:TableData("SX3"  ,{             ,            ,"WZ_ICMS_PD",           ,            ,             ,                ,                ,                ,                                ,                                ,                                ,                        ,"Positivo() .And. OP100Valid('WZ_ICMS_PD')"         ,              ,                 ,        ,           ,                   ,           ,             ,            ,            ,            ,            ,             ,            ,             ,               ,               ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })         
   EndIf
   If SX3->(DbSeek("WZ_ICMSUSP"))
      o:TableData("SX3"  ,{             ,            ,"WZ_ICMSUSP",           ,            ,             ,                ,                ,                ,                                ,                                ,                                ,                        ,"Pertence('12') .And. OP100Valid('WZ_ICMSUSP')"     ,              ,                 ,        ,           ,                   ,           ,             ,            ,            ,            ,            ,             ,            ,             ,               ,               ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })         
   EndIf 
   
   SX3->(DbSetOrder(aOrdSX3[1]))
   SX3->(DbGoto(aOrdSX3[2]))

   /////////////////////////
   //Criação de Parâmetros//
   /////////////////////////
   //            "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                        ,"X6_DSCSPA"                                        ,"X6_DSCENG"                                         ,"X6_DESC1"                                         ,"X6_DSCSPA1"                                       ,"X6_DSCENG1"                                      ,"X6_DESC2"                                ,"X6_DSCSPA2"                              ,"X6_DSCENG2"                                      ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME", "X6_VALID", "X6_INIT", "X6_DEPOR", "X6_DEFSPA", "X6_DEFENG"
   o:TableData("SX6"  ,{ "  "        ,"MV_CALCICM" ,"C"       ,"Indica como será feito o cálculo do ICMS, sendo :" ,"Indica como será feito o cálculo do ICMS, sendo :","Indica como será feito o cálculo do ICMS, sendo :" ,"1-Conforme Pauta Fiscal;2-Conforme Red. de Base;" ,"1-Conforme Pauta Fiscal;2-Conforme Red. de Base;" ,"1-Conforme Pauta Fiscal;2-Conforme Red. de Base;","3-Conforme Pauta fiscal + Red. de Base." ,"3-Conforme Pauta fiscal + Red. de Base." ,"3-Conforme Pauta fiscal + Red. de Base." ,"1"          ,"1"          ,"1"          ,"S"         ,"N"      , ""        , ""       , ""        , ""         , ""         })
 
   ///////////////////////////////////
   //Carregamento do Help de Campos //
   /////////////////////////////////// 
   
   Aadd(o:aHelpProb, {"WZ_TPPICMS",{'Tipo da Pauta de ICMS'}})  
   Aadd(o:aHelpSol,  {"WZ_TPPICMS",{'Tipo de totalizador que será utilizado para',;
                                    'calcular o imposto do item no processo' ,;
                                    '1-Peso; 2-Quantidade ou tipo 3-Nao Utiliza',;
                                    'caso não seja utilizado icms de pauta na operação'}})         
   
   Aadd(o:aHelpProb,{"W8_VLICMSP",{"Valor do Icms de Pauta do item"}}) 
   Aadd(o:aHelpProb,{"EIJ_VLICMD",{"Valor do Icms Devido da Adição"}})
  
Return o:cTexto 
