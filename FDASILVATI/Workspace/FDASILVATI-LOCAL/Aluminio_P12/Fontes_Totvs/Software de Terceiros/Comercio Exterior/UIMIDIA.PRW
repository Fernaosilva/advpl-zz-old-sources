/*
Funcao      : UIMIDIA
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação dos parâmetros e campos para novo tratamente de midia e software
Autor       : André Ceccheto Balieiro
Data/Hora   : 10/08/2010 - 14:36
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UIMIDIA(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UIMIDIA(o)}} }
   oUpd:cTitulo    := "Tratamento de Mídia e Software"
   oUpd:cDescricao := "Este Update implementa um novo tratamento de mídia buscando atender dois tipos de cenários num processo de importação, um quando a mídia e o software são tradados como um só produto e o outro quando são tradados como produtos distintos. Para isso foram criados os parâmetros MV_SOFTWAR, MV_ICMSMID, MV_CONSOFT, MV_SOFTNFC e MV_ICMSDUP e o campo 'Software' (W3_SOFTWAR) que irão validar o tratamento de Mídia e Software."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UIMIDIA(o)
*-------------------------*
   

   /////////////////////////
   //Criação de Campo     //
   /////////////////////////
   //           "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,"X3_DESCRIC" ,"X3_DESCSPA" ,"X3_DESCENG" ,"X3_PICTURE" ,"X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"  ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX"   ,"X3_CBOXSPA" ,"X3_CBOXENG" ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   Aadd(o:aSX3,{"SW3"        ,"46"       ,"W3_SOFTWAR" ,"C"       ,1            ,0            ,"Software"  ,"Software"  ,"Software " ,"Software "  ,"Software  " ,"Software   ","@!"         ,""          ,NAO_USADO   ,""               ,""      ,1          ,             ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ,""          ,""          ,"1=Sim;2=Nao","1=Si;2=No"  ,"1=Yes;2=No" ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   
   
   /////////////////////////
   //Criação de Parâmetros//
   /////////////////////////
   //             "X6_FILIAL"         ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                        ,"X6_DSCSPA"                                         ,"X6_DSCENG"                                          ,"X6_DESC1"                              ,"X6_DSCSPA1"                             ,"X6_DSCENG1"                             ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME"
   
   //Tratamento de Midia e Software Unificados
   o:TableStruct("SX6",{"X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                        ,"X6_DSCSPA"                                         ,"X6_DSCENG"                                          ,"X6_DESC1"                    ,"X6_DSCSPA1"                             ,"X6_DSCENG1"                   ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME" })
           Aadd(o:aSX6,{ "  "       ,"MV_SOFTWAR" ,"C"       ,"Define se o cliente importa software"              ,"Define si el cliente importa software"             ,"Define if the customer imports software."           ,""                            ,""                                       ,""                             ,""          ,""           ,""           ,"S"          ,"N"          ,"N"          ,""          ,"  "      })
           Aadd(o:aSX6,{ "  "       ,"MV_ICMSDUP" ,"L"       ,"Define (T) se será duplicada a base do ICMS no"    ,"define (T) se será duplicada a base do ICMS no"    ,"define (T) se será duplicada a base do ICMS no"     ," tratamento de Mídia"        ," tratamento de Mídia"                   ," tratamento de Mídia"         ,""          ,""           ,""           ,".T."        ,".T."        ,".T."        ,""          ,""        })   
   
   //Tratamento de Midia e Software Distintos
           Aadd(o:aSx6,{ "  ","MV_CONSOFT" ,"C"       ,"Habilita o novo tratamento de midia e software.   ","Habilita o novo tratamento de midia e software.   ","Habilita o novo tratamento de midia e software.   " ,""                                      ,""                                       ,""                                       ,""          ,""           ,""           ,"N"          ,"N"          ,"N"          ,""          ,"  "      })
           Aadd(o:aSx6,{ "  ","MV_SOFTNFC" ,"C"       ,"Define se o valor do software sera incluso na nota","Define se o valor do software sera incluso na nota","Define se o valor do software sera incluso na nota" ,"complementar para composicao do custo.","complementar para composicao do custo. ","complementar para composicao do custo." ,""          ,""           ,""           ,"N"          ,"N"          ,"N"          ,""          ,"  "      })   
   
   
   
   
Return NIL