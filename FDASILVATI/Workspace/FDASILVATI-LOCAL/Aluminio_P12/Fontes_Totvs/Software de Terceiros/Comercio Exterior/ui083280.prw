/*
Funcao      : UI083280
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Nilson César
Data/Hora   : 21/09/2010 - 18:32
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UI083280(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd              := AVUpdate01():New()
   oUpd:aChamados    := { {EIC,{|o|UI083280(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo      := "Acréscimos e Deduções no Desembaraço"
   oUpd:cDescricao   := "Este Update implementa uma melhoria nas rotinas do Desembaraço (EICDI154) para que o sistema realize o rateio das despesas que são base ICMS corretamente e apresente o rateio para cada adição no campo Desp Base ICMS (R$) (WN_DESPICM) da Nota Fiscal (EICDI154) bem como tratamento garantindo que ao preencher os campos Acréscimos (WN_VLACRES) e Deduções (WN_VLDEDUC) das adições na Nota Fiscal (EICDI154) e sair sem gerá-la, o sistema salve as alterações e permita que elas sejam recuperadas."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI083280(o)
*-------------------------*


   /////////////////////////
   //Criação de Parâmetros//
   /////////////////////////
   //            "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                            ,"X6_DSCSPA"                                         ,"X6_DSCENG"                                          ,"X6_DESC1"                                          ,"X6_DSCSPA1"                                       ,"X6_DSCENG1"                                        ,"X6_DESC2"   ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME"
   Aadd(o:aSX6,{ "  "        ,"MV_EIC0005" ,"L"       ,"Define(T) que a taxa siscomex pode ser rateada por " ,"Define(T) que a taxa siscomex pode ser rateada por","Define(T) que a taxa siscomex pode ser rateada por" ,"CIF quando despesas base de ICMS rateadas por FOB" ,"CIF quando despesas base de ICMS rateadas por FOB","CIF quando despesas base de ICMS rateadas por FOB" ,""           ,""           ,""           ,".T."          ,""            ,""           ,".T."       ,".T."  ,,,,,    })

   /////////////////////////
   //Criação de Campos//
   /////////////////////////
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"     ,"X3_DESCRIC"                    ,"X3_DESCSPA"                ,"X3_DESCENG"                  ,"X3_PICTURE"           ,"X3_VALID"  ,"X3_USADO"   ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"  ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{'EIB'       ,'21'      ,'EIB_VLACRE' ,'N'      ,15          ,2           ,'Acrescimo R$'  ,'Increm.Mon.N'  ,'Increas. R$'   ,'Valor dos Acrescimos'          ,'Val.de Increment.Mon.Nac.' ,'Increase Value'              ,'@E 999,999,999,999.99',''          ,TODOS_MODULOS,''          ,''     ,1         ,             ,''        ,''          ,''         ,'S'        ,''         ,''          ,''          ,''          ,''       ,''          ,''          ,''          ,''       ,''         ,''         ,''         ,'N'      ,''          ,''         ,'N'        ,'N'         ,'N'        ,         })
   o:TableData("SX3"  ,{'EIB'       ,'22'      ,'EIB_VLDEDU' ,'N'      ,15          ,2           ,'Deducao R$'    ,'Deduc.Mon.Na'  ,'Deduc. R$'     ,'Valor das Deducoes'            ,'Valor de las Deducciones'  ,'Deduction Value'             ,'@E 999,999,999,999.99',''          ,TODOS_MODULOS,''          ,''     ,1         ,             ,''        ,''          ,''         ,'S'        ,''         ,''          ,''          ,''          ,''       ,''          ,''          ,''          ,''       ,''         ,''         ,''         ,'N'      ,''          ,''         ,'N'        ,'N'         ,'N'        ,         })

   
   Aadd(o:aHelpProb,{"EIB_VLACRE",{"Valor dos Acréscimos"}}) 
   Aadd(o:aHelpSol ,{"EIB_VLACRE",{"Valor dos Acréscimos"}})
       
   Aadd(o:aHelpProb,{"EIB_VLDEDU",{"Valor das Deduções"}}) 
   Aadd(o:aHelpSol ,{"EIB_VLDEDU",{"Valor das Deduções"}})
   
Return o:cTexto
