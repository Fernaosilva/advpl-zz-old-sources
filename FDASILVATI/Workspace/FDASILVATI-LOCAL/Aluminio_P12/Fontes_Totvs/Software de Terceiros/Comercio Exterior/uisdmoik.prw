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
User Function UISDMOIK(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o| UISDMOIK(o)}}}
   oUpd:cTitulo    := "Criação da rotina Integração Despachante"
   oUpd:cDescricao := "Este Update implementa uma melhoria que consiste na criação da rotina Int. Despachante (EICEI100) com fins de integrar com despachante a realização de geração e/ou envio do arquivo TXT do PO Manutenção (EICPO400) ou Embarque (EICDI501), além de realizar o recebimento e o processamento dos arquivos TXT do recebimento de numerário, de despesas e Nota Fiscal, importados a partir do despachante. O Objetivo é verificar se os arquivos TXT do PO ou Embarque possui o status de gerado ou enviado, como também os arquivos TXT do despachante, se possui o status recebido e assim verificar o processamento dos mesmos, ou seja, se possui o status de integrados ou rejeitados."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UISDMOIK(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*-------------------------*
Local cPath, cNome

   //////////////////////
   //Criação de Indices//
   //////////////////////
   //           "INDICE" ,"ORDEM" ,"CHAVE"                                              ,"DESCRICAO"                        ,"DESCSPA"                     ,"DESCENG"                       ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ" 
   Aadd(o:aSIX,{"EWZ"    ,"1"     ,"EWZ_FILIAL + EWZ_SERVIC + EWZ_STATUS + EWZ_ARQUIV"  ,"Servico + Status + Arquivo"       ,"Servicio + Status + Archivo" ,"Service + Status + File"       , ""      , ""  , ""        , "S"      })
   Aadd(o:aSIX,{"EWZ"    ,"2"     ,"EWZ_FILIAL + EWZ_SERVIC + EWZ_ARQUIV"               ,"Servico + Arquivo"                ,"Servicio + Archivo"          ,"Service + File"                , ""      , ""  , ""        , "S"      })
   Aadd(o:aSIX,{"EWQ"    ,"1"     ,"EWQ_FILIAL+EWQ_USER+EWQ_ROTORI+EWQ_PARAM"           ,"Usuário+Origem+Parâmetro"         , ""                           , ""                             , ""      , ""  , ""        , "S"      })
   Aadd(o:aSIX,{"EWQ"    ,"2"     ,"EWQ_FILIAL+EWQ_ROTORI+EWQ_PARAM"                    ,"Origem+Parâmetro"                 , ""                           , ""                             , ""      , ""  , ""        , "S"      })

   ///////////////////////
   //Criação das tabelas//
   ///////////////////////  
   dbSelectArea("SX2")
   SX2->(DbSetOrder(1))	
   MsSeek("SA1") //Seleciona a tabela que eh padrao do sistema para pegar algumas informacoes
   cPath := SX2->X2_PATH
   cNome := Substr(SX2->X2_ARQUIVO,4,5)
   //           "X2_CHAVE","X2_PATH","X2_ARQUIVO"   ,"X2_NOME"                   ,"X2_NOMESPA"                         ,"X2_NOMEENG"                   ,"X2_ROTINA" ,"X2_MODO", "X2_MODOUN", "X2_MODOEMP" ,"X2_DELET" ,"X2_TTS" ,"X2_UNICO"                                        ,"X2_PYME" ,"X2_MODULO","X2_DISPLAY"
   Aadd(o:aSX2,{"EWZ"     ,cPath    , "EWZ"+cNome   ,"Controle Int Despachante"  ,"De Control Int Agente de tránsito"  ,"Control Int Forwarding agent" ,""          ,"E"      ,"E"         ,"E"           ,0          ,""       ,"EWZ_FILIAL + EWZ_SERVIC + EWZ_ARQUIV"            ,"S"       ,17         ,"" })
   Aadd(o:aSX2,{"EWQ"     ,cPath    , "EWQ"+cNome   ,"Parâmetros - Módulos Easy" , ""                                  , ""                            ,""          ,"E"      ,"E"         ,"E"           ,""         , ""      ,"EWQ_FILIAL + EWQ_USER + EWQ_ROTORI + EWQ_PARAM"  ,"N"       ,"29"       ,"" })

   //////////////////////
   //Criação dos Campos//                                                                                                                    
   //////////////////////  
   //          "X3_ARQUIVO"  ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"      ,"X3_DESCRIC"            ,"X3_DESCSPA"              ,"X3_DESCENG"         ,"X3_PICTURE" ,"X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   Aadd(o:aSX3,{"EWZ"        ,"01"       ,"EWZ_FILIAL" ,"C"       ,2            ,0            ,"Filial"       ,"Sucursal"     ,"Branch"         ,"Filial"                ,"Sucursal"                ,"Branch"             , ""          ,""          ,NAO_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"EWZ"        ,"02"       ,"EWZ_SERVIC" ,"C"       ,3            ,0            ,"Servico"      ,"Servicio"     ,"Service"        ,"Servico"               ,"Servicio"                ,"Service"            , ""          ,""          ,NAO_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"EWZ"        ,"03"       ,"EWZ_STATUS" ,"C"       ,3            ,0            ,"Status"       ,"Status"       ,"Status"         ,"Status"                ,"Status"                  ,"Status"             , ""          ,""          ,NAO_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"EWZ"        ,"04"       ,"EWZ_ARQUIV" ,"C"       ,50           ,0            ,"Arquivo"      ,"Archivo"      ,"File"           ,"Arquivo"               ,"Archivo"                 ,"File"               , ""          ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"EWZ"        ,"05"       ,"EWZ_USERGE" ,"C"       ,25           ,0            ,"Usuario Ger." ,"Usuario Ger." ,"User Gen."      ,"Usuario geracao"       ,"Usuario generación"      ,"User generation"    , ""          ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"EWZ"        ,"06"       ,"EWZ_DATAGE" ,"D"       ,8            ,0            ,"Data da Ger." ,"Fecha Ger."   ,"Date Gen."      ,"Data da geracao"       ,"Fecha de generación"     ,"Date of generation" , ""          ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"EWZ"        ,"07"       ,"EWZ_HORAGE" ,"C"       ,8            ,0            ,"Hora da Ger." ,"Tiempo Ger."  ,"Time Gen."      ,"Hora da geracao"       ,"hora de la generación"   ,"Time of generation" , ""          ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"EWZ"        ,"08"       ,"EWZ_USEREN" ,"C"       ,25           ,0            ,"Usuario Env." ,"Usuario Env." ,"User Env."      ,"Usuario envio"         ,"Usuario subida"          ,"User sending"       , ""          ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"EWZ"        ,"09"       ,"EWZ_DATAEN" ,"D"       ,8            ,0            ,"Data da Env." ,"Fecha Env."   ,"Date Env."      ,"Data de envio"         ,"Fecha de la subida"      ,"Date of sending"    , ""          ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"EWZ"        ,"10"       ,"EWZ_HORAEN" ,"C"       ,8            ,0            ,"Hora da Env." ,"Tiempo Env."  ,"Time Env."      ,"Hora de envio"         ,"Tiempo de la subida"     ,"Time of sending"    , ""          ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"EWZ"        ,"11"       ,"EWZ_USERRE" ,"C"       ,25           ,0            ,"Usuario Rec." ,"Usuario Rec." ,"User Rec."      ,"Usuario recebimento"   ,"Usuario recepción"       ,"User receiving"     , ""          ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"EWZ"        ,"12"       ,"EWZ_DATARE" ,"D"       ,8            ,0            ,"Data da Rec." ,"Fecha Rec."   ,"Date Rec."      ,"Data de recebimento"   ,"Fecha de recepción"      ,"Date of receiving"  , ""          ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"EWZ"        ,"13"       ,"EWZ_HORARE" ,"C"       ,8            ,0            ,"Hora da Rec." ,"Tiempo Rec."  ,"Time Rec."      ,"Hora de recebimento"   ,"Tiempo de recepción"     ,"Time of receiving"  , ""          ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"EWZ"        ,"14"       ,"EWZ_USERPR" ,"C"       ,25           ,0            ,"Usuario Prc." ,"Usuario Prc." ,"User Prc."      ,"Usuario processado"    ,"Usuario procesamiento"   ,"User processing"    , ""          ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"EWZ"        ,"15"       ,"EWZ_DATAPR" ,"D"       ,8            ,0            ,"Data da Prc." ,"Fecha Prc."   ,"Date Prc."      ,"Data de processamento" ,"Fecha de procesamiento"  ,"Date of processing" , ""          ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"EWZ"        ,"16"       ,"EWZ_HORAPR" ,"C"       ,8            ,0            ,"Hora da Prc." ,"Tiempo Prc."  ,"Time Prc."      ,"Hora de processamento" ,"Tiempo de procesamiento" ,"Time of processing" , ""          ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"EWZ"        ,"17"       ,"EWZ_CODDES" ,"C"       ,3            ,0            ,"Cod. Despac." ,""             ,""               ,"Código do Despachante" ,""                        ,""                   , ""          ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"EWZ"        ,"18"       ,"EWZ_NOMEDE" ,"C"       ,40           ,0            ,"Despachante"  ,""             ,""               ,"Razao Social Despach." ,""                        ,""                   , ""          ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"EWZ"        ,"19"       ,"EWZ_EMAIL"  ,"C"       ,30           ,0            ,"Email"        ,""             ,""               ,"Email do Despachante"  ,""                        ,""                   , ""          ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
    
   o:TableStruct("HELP" ,{"NOME"      ,"PROBLEMA"                         })
   o:TableData("HELP"   ,{"EWZ_FILIAL","Filial"                           })
   o:TableData("HELP"   ,{"EWZ_SERVIC","Servicos"                         })
   o:TableData("HELP"   ,{"EWZ_STATUS","Status do arquivo integrado."     })
   o:TableData("HELP"   ,{"EWZ_ARQUIV","Arquivo Integrado."               })
   o:TableData("HELP"   ,{"EWZ_USERGE","Usuario geracao."                 })
   o:TableData("HELP"   ,{"EWZ_DATAGE","Data da geracao do arq."          })
   o:TableData("HELP"   ,{"EWZ_HORAGE","Hora da geracao do arquivo."      })
   o:TableData("HELP"   ,{"EWZ_USEREN","Usuario Envio."                   })
   o:TableData("HELP"   ,{"EWZ_DATAEN","Data do envio do arq."            })
   o:TableData("HELP"   ,{"EWZ_HORAEN","Hora do envio do arq."            })
   o:TableData("HELP"   ,{"EWZ_USERRE","Usuario de recebimento do arq."   })
   o:TableData("HELP"   ,{"EWZ_DATARE","Data do recebimento do arq."      })
   o:TableData("HELP"   ,{"EWZ_HORARE","Hora do recebimento do arq."      })
   o:TableData("HELP"   ,{"EWZ_USERPR","Usuario processado"               })
   o:TableData("HELP"   ,{"EWZ_DATAPR","Data do processamento do arquivo."})
   o:TableData("HELP"   ,{"EWZ_HORAPR","Hora do processamento do arquivo."})
   o:TableData("HELP"   ,{"EWZ_CODDES","Código do Despachante"            })
   o:TableData("HELP"   ,{"EWZ_NOMEDE","Razao Social do Despachante"      })
   o:TableData("HELP"   ,{"EWZ_EMAIL" ,"Email eletronico do despachante"  })

   Aadd(o:aSX3,{"EWQ" , "01" , "EWQ_FILIAL" , "C" , "2"  , "" , "Filial"       , "Sucursal"     , "Branch"       , "Filial do sistema"         , "Suc. del sistema"          , "System branch"             , ""   , "" , TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "N" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" , ""})
   Aadd(o:aSX3,{"EWQ" , "02" , "EWQ_USER"   , "C" , "25" , "" , "Usuário Ger." , "Usuário Ger." , "Usuário Ger." , "Usuário geração"           , "Usuário geração"           , "Usuário geração"           , ""   , "" , TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" , ""})
   Aadd(o:aSX3,{"EWQ" , "03" , "EWQ_ROTORI" , "C" , "10" , "" , "Origem"       , "Origem"       , "Origem"       , "Origem"                    , "Origem"                    , "Origem"                    , ""   , "" , TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" , ""})
   Aadd(o:aSX3,{"EWQ" , "04" , "EWQ_PARAM"  , "C" , "20" , "" , "Parâmetro"    , "Parâmetro"    , "Parâmetro"    , "Parâmetro"                 , "Parâmetro"                 , "Parâmetro"                 , ""   , "" , TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" , ""})
   Aadd(o:aSX3,{"EWQ" , "05" , "EWQ_TIPO"   , "C" , "1"  , "" , "Tipo"         , "Tipo"         , "Tipo"         , "Tipo"                      , "Tipo"                      , "Tipo"                      , ""   , "" , TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" , ""})
   Aadd(o:aSX3,{"EWQ" , "06" , "EWQ_XCONT"  , "C" , "200", "" , "Conteúdo"     , "Conteúdo"     , "Conteúdo"     , "Conteúdo"                  , "Conteúdo"                  , "Conteúdo"                  , ""   , "" , TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" , ""})
   o:TableData("HELP"   ,{"EWQ_FILIAL","Filial do sistema"})
   o:TableData("HELP"   ,{"EWQ_USER"  ,"Usuário geração"  })
   o:TableData("HELP"   ,{"EWQ_ROTORI","Origem"           })
   o:TableData("HELP"   ,{"EWQ_PARAM" ,"Parâmetro"        })
   o:TableData("HELP"   ,{"EWQ_TIPO"  ,"Tipo"             })
   o:TableData("HELP"   ,{"EWQ_XCONT" ,"Conteúdo"         })
   

   aAdd(o:aMenuItem,{"SIGAEIC","EICEI100",{"Miscelanea"} ,"EICTE110",{"Int. Despachante","Int. Despachante","Int. Despachante"}   ,"1"  ,{"EWZ","EWQ"} ,"xxxxxxxxxx","0"     })
   
   aAdd(o:aDel,{"MENU"     ,{"SIGAEIC","EICOR102",{"Miscelanea"} ,,{"Envio P/Despachan.","Envio P/ despachan","Send To Broker"}   ,"1"  ,{} ,"xxxxxxxxxx","0"     }})

   o:TableData("DIRETORIO",{"\comex\IntDespachante\gerados"})
   o:TableData("DIRETORIO",{"\comex\IntDespachante\enviados"})
   o:TableData("DIRETORIO",{"\comex\IntDespachante\recebidos"})
   o:TableData("DIRETORIO",{"\comex\IntDespachante\rejeitados"})
   o:TableData("DIRETORIO",{"\comex\IntDespachante\integrados"})
   
Return NIL