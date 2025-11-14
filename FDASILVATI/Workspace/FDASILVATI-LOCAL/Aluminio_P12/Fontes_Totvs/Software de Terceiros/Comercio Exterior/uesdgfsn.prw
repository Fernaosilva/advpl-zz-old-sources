/*
Funcao      : UESDGFSN
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
              para utilização do campo de marcação de OIC e seus itens.
Autor       : 
Data/Hora   : 
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UESDGFSN(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o|UESDGFSN(o)}} }
   oUpd:cTitulo    := "Controle de Marcação da rotina de Estufagem"
   oUpd:cDescricao := "Este Update implementa uma  melhoria da rotina de estufagem (EECAE100) com o objetivo de inserir uma marcação para a embalagem da mercadoria estufada ou não estufada. Caso os ambientes estejam configurados para exportação de café, na rotina de Manutenção de OIC será possível inserir uma marcação para um determinado OIC ou uma marcação para um determinado item do OIC, e na rotina de estufagem, tendo o ambiente configurado para quebra da estufagem por OIC, possibilita também a inserção de marcação."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UESDGFSN(o)
*-------------------------*

   //////////////////////
   //Criação dos Campos//                                                                                                                    
   //////////////////////  
   //           "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"           ,"X3_DESCRIC"               ,"X3_DESCSPA"          ,"X3_DESCENG"          ,"X3_PICTURE" ,"X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"

   //Tabela de Estufagem
   o:TableData("SX3"  ,{"EYH"        ,"23"       ,"EYH_CHAVE"  ,"C"       ,20           ,0            ,"Chave"        ,               ,                      , "Chave"                   ,                      ,                      , ""          ,""          ,EEC_USADO   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,"1"         ,""         ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EYH"        ,"24"       ,"EYH_CODMAR" ,"C"       ,6            ,0            ,"Cod Mem Marc" ,               ,                      , "Cod. Memo da Marcacao"   ,                      ,                      , ""          ,""          ,EEC_USADO   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,"1"         ,""         ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EYH"        ,"25"       ,"EYH_MARCAC" ,"M"       ,60           ,0            ,"Marcacao"     ,               ,                      , "Marcacao"                ,                      ,                      , ""          ,""          ,EEC_USADO   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"N"         ,"A"         ,"V"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,"1"         ,""         ,            ,           ,           ,            ,           ,         })

   //Capa OIC
   o:TableData("SX3"  ,{"EXZ"        ,"06"       ,"EXZ_CODMAR" ,"C"       ,6            ,0            ,"Cod Mem Marc" ,               ,                      , "Cod. Memo da Marcacao"   ,                      ,                      , ""          ,""          ,EEC_USADO   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,"1"         ,""         ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EXZ"        ,"07"       ,"EXZ_MARCAC" ,"M"       ,60           ,0            ,"Marcacao"     ,               ,                      , "Marcacao"                ,                      ,                      , ""          ,""          ,EEC_USADO   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"N"         ,"A"         ,"V"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,"1"         ,""         ,            ,           ,           ,            ,           ,         })

   //Item OIC
   o:TableData("SX3"  ,{"EY2"        ,"08"       ,"EY2_CODMAR" ,"C"       ,6            ,0            ,"Cod Mem Marc" ,               ,                      , "Cod. Memo da Marcacao"   ,                      ,                      , ""          ,""          ,EEC_USADO   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,"1"         ,""         ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EY2"        ,"09"       ,"EY2_MARCAC" ,"M"       ,60           ,0            ,"Marcacao"     ,               ,                      , "Marcacao"                ,                      ,                      , ""          ,""          ,EEC_USADO   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"N"         ,"A"         ,"V"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,"1"         ,""         ,            ,           ,           ,            ,           ,         })

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_USADO"},2)
   o:TableData("SX3"  ,{"EYH"       ,"04"      ,"EYH_ID"    ,"C"      ,6           ,EEC_USADO})
   
   /////////////////////////
   //Criação de Parâmetros//
   /////////////////////////
   //                   "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                              ,"X6_DSCSPA"      ,"X6_DSCENG"    ,"X6_DESC1" ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME" ,"X6_VALID" ,"X6_INIT" ,"X6_DEFPOR" ,"X6_DEFSPA" ,"X6_DEFENG"
   // Parametro para habilitação da marcação do item da estugafem
   o:TableData("SX6"  ,{ "  "       ,"MV_AVG0200" ,"L"       ,"Habilita a marcação do item na estufagem",""               ,""             ,""         ,""           ,""           ,""          ,""           ,""           ,".F."        ,""           ,""           ,"S"         ,"S"       ,""         ,""        ,""          ,""          ,""         }) 
   
   //////////////////////////
   /////Criação de Helps/////
   //////////////////////////
   o:TableStruct("HELP" ,{"NOME"      ,"PROBLEMA"               })
   o:TableData("HELP"   ,{"EYH_CHAVE" ,"Chave."                 })
   o:TableData("HELP"   ,{"EYH_CODMAR","Código do campo memo. " })
   o:TableData("HELP"   ,{"EYH_MARCAC","Campo memo da marcacao."})
   
   o:TableData("HELP"   ,{"EXZ_CODMAR","Código do campo memo."  })
   o:TableData("HELP"   ,{"EXZ_MARCAC","Campo memo da marcacao."})
   
   o:TableData("HELP"   ,{"EY2_CODMAR","Campo memo da marcacao."})
   o:TableData("HELP"   ,{"EY2_MARCAC","Código do campo memo."  })
   
Return NIL
