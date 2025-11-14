#INCLUDE "Average.ch"
#define FO_READWRITE  2 
#define FO_EXCLUSIVE 16    // Exclusive use (other processes have no access)
#define BLOCK_READ 1024
#define TAB CHR(9)+CHR(9)+CHR(9)+CHR(9)
#define TA2 CHR(9)+CHR(9)+CHR(9) 
#define TA1 CHR(9)+CHR(9)
/*
Funcao      : UIWORKFLOW
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps referente ao Workflow EIC
Autor       : Guilherme Fernandes Pilan
Data/Hora   : 10/05/2011
Revisao     : Guilherme Fernandes Pilan
Data/Hora   : 22/01/2015
Objetivos   : Ajuste de estrutura e cadastro workflow
*/

*----------------------*
User Function UIWORKFLOW(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UIWORKFLOW(o)}} }
   oUpd:cTitulo    := "Rotina de Workflow para o Easy Import Control"
   oUpd:cDescricao := "Implementada melhoria que consiste na criação da rotina WorkFlow (EASYWORKFLOW) com o objetivo de informar ao usuário via e-mail quando um processo é incluído ou manipulado."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UIWORKFLOW(o)
*-------------------------*
   
   //////////////////////
   //Criação de Indices//
   //////////////////////
     o:TableStruct("SIX",{ "INDICE","ORDEM" ,"CHAVE"                  ,"DESCRICAO" ,"DESCSPA"   ,"DESCENG"   ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ"})
     o:TableData("SIX"  ,{"EJ7"    ,"1"     ,"EJ7_FILIAL+EJ7_COD"    ,"Cod.Proc"      ,"Cod.Proc"    ,"Cod.Proc"    ,"U"      ,""   ,""         ,"N"       })
     o:TableData("SIX"  ,{"EJ7"    ,"2"     ,"EJ7_FILIAL+EJ7_FASE"   ,"Fase"          ,"Fase"        ,"Fase"        ,"U"      ,""   ,""         ,"N"       })
     o:TableData("SIX"  ,{"EJ8"    ,"1"     ,"EJ8_FILIAL+EJ8_ID"     ,"ID.Proc"       ,"ID.Proc"     ,"ID.Proc"     ,"U"      ,""   ,""         ,"N"       })
     o:TableData("SIX"  ,{"EJ8"    ,"2"     ,"EJ8_FILIAL+EJ8_CHAVE"  ,"Chave"         ,"Chave"       ,"Chave"       ,"U"      ,""   ,""         ,"N"       })

   ///////////////////////
   //Criação das tabelas//
   ///////////////////////  
    o:TableStruct("SX2",{"X2_CHAVE","X2_PATH","X2_ARQUIVO"             ,"X2_NOME"                  ,"X2_NOMESPA"               ,"X2_NOMEENG"               ,"X2_ROTINA","X2_MODO","X2_MODOUN","X2_MODOEMP","X2_DELET","X2_TTS","X2_UNICO"              ,"X2_PYME","X2_MODULO","X2_DISPLAY"})
    o:TableData("SX2" ,{"EJ7"     ,"\DATA\" ,"EJ7"+SM0->M0_CODIGO+"0","WorkFlow"    ,"WorkFlow"       ,"WorkFlow"      ,""          ,"E"       ,           ,            ,0          ,""       ,""                      ,""        ,17         ,            })
    o:TableData("SX2" ,{"EJ8"     ,"\DATA\" ,"EJ8"+SM0->M0_CODIGO+"0","Ctrl IDs WF" ,"Ctrl IDs WF"  	,"Ctrl IDs WF"   ,""          ,"E"       ,           ,            ,0          ,""       ,""                      ,""        ,17         ,            })
     
   //////////////////////
   //Criação dos Campos//                                                                                                                    
   //////////////////////  
     o:TableStruct("SX3",{"X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"           ,"X3_DESCRIC"           ,"X3_DESCSPA"              ,"X3_DESCENG"                ,"X3_PICTURE" ,"X3_VALID"  ,"X3_USADO"      ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK","X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                    ,"X3_CBOXSPA"   ,"X3_CBOXENG"  ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG"   ,"X3_FOLDER"    ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
     /*** Tabela "EJ7" ***/ 
     o:TableData("SX3"  ,{"EJ7"        ,"01"       ,"EJ7_FILIAL" ,"C"       ,2            ,0            ,"Filial"        ,"Filial"        ,"Filial do Sistema"   , "Filial"              ,"Filial"                  ,"Filial"                    , ""          ,""          ,NAO_USADO       ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     o:TableData("SX3"  ,{"EJ7"        ,"02"       ,"EJ7_COD"    ,"C"       ,20           ,0            ,"Código"        ,"Código"        ,"Código"              , "Código Processo"     ,"Código Processo"         ,"Código Processo"           , "@!"        ,"ExistCpo('EJ7',M->EJ7_COD)"          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""        ,""           ,""          ,"S"         ,"V"         ,""          ,""         ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     o:TableData("SX3"  ,{"EJ7"        ,"03"       ,"EJ7_DESC"   ,"C"       ,50           ,0            ,"Descricão"     ,"Descricão"     ,"Descricão"           , "Descricão"           ,"Descricão"               ,"Descricão"                 , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""        ,""           ,""          ,"S"         ,""          ,""          ,""         ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })     
     o:TableData("SX3"  ,{"EJ7"        ,"04"       ,"EJ7_ATIVO"  ,"C"       ,1            ,0            ,"WF Ativo?"     ,"WF Ativo?"     ,"WF Ativo?"           , "WF Ativo?"           ,"WF Ativo?"               ,"WF Ativo?"                 , ""          ,""          ,TODOS_MODULOS   ,"'2'"            ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,"1=Sim;2=Nao"                ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     o:TableData("SX3"  ,{"EJ7"        ,"05"       ,"EJ7_HTML"   ,"C"       ,30/*20*/    ,0            ,"HTML Form."    ,"HTML Form."    ,"HTML Form."          , "HTML Form."          ,"HTML Form."              ,"HTML Form."                , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,"V"         ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         }) 
     o:TableData("SX3"  ,{"EJ7"        ,"06"       ,"EJ7_HTMLI"  ,"C"       ,20           ,0            ,"HTML Link"     ,"HTML Link"     ,"HTML Link"           , "HTML Link"           ,"HTML Link"               ,"HTML Link"                 , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,"V"         ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     o:TableData("SX3"  ,{"EJ7"        ,"07"       ,"EJ7_HTMAN"  ,"C"       ,20           ,0            ,"HTML Anexo"    ,"HTML Anexo"    ,"HTML Anexo"          , "HTML Anexo"          ,"HTML Anexo"              ,"HTML Anexo"                , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,"V"         ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     o:TableData("SX3"  ,{"EJ7"        ,"08"       ,"EJ7_VMDEST" ,"C"       ,120          ,0            ,"Destinatários" ,"Destinatários" ,"Destinatários"       , "Destinatários"       ,"Destinatários"           ,"Destinatários"             , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     o:TableData("SX3"  ,{"EJ7"        ,"09"       ,"EJ7_COPIA"  ,"C"       ,120          ,0            ,"Copia"         ,"Copia"         ,"Copia"               , "Copia"               ,"Copia"                   ,"Copia"                     , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     o:TableData("SX3"  ,{"EJ7"        ,"10"       ,"EJ7_COPOC"  ,"C"       ,120          ,0            ,"Copia Oculta"  ,"Copia Oculta"  ,"Copia Oculta"        , "Copia Oculta"        ,"Copia Oculta"            ,"Copia Oculta"              , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     o:TableData("SX3"  ,{"EJ7"        ,"11"       ,"EJ7_ASSUNT" ,"C"       ,50           ,0            ,"Assunto"       ,"Assunto"       ,"Assunto"             , "Assunto"             ,"Assunto"                 ,"Assunto"                   , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     o:TableData("SX3"  ,{"EJ7"        ,"12"       ,"EJ7_TIMEOU" ,"N"       ,4            ,0            ,"TimeOutDias"   ,"TimeOutDias"   ,"TimeOutDias"         , "TimeOutDias"         ,"TimeOutDias"             ,"TimeOutDias"               , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     o:TableData("SX3"  ,{"EJ7"        ,"13"       ,"EJ7_TIMEHR" ,"N"       ,4            ,0            ,"TimeOutHrs"    ,"TimeOutHrs"    ,"TimeOutHrs"          , "TimeOutHrs"          ,"TimeOutHrs"              ,"TimeOutHrs"                , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     o:TableData("SX3"  ,{"EJ7"        ,"14"       ,"EJ7_TIMEMI" ,"N"       ,4            ,0            ,"TimeOutMins"   ,"TimeOutMins"   ,"TimeOutMins"         , "TimeOutMins"         ,"TimeOutMins"             ,"TimeOutMins"               , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     o:TableData("SX3"  ,{"EJ7"        ,"15"       ,"EJ7_FUNCEN" ,"C"       ,50           ,0            ,"Func Envio"    ,"Func Envio"    ,"Func Envio"          , "Funcao Envio"        ,"Funcao Envio"            ,"Funcao Envio"              , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,"V"         ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     o:TableData("SX3"  ,{"EJ7"        ,"16"       ,"EJ7_FUNCRE" ,"C"       ,50           ,0            ,"Func Retorno"  ,"Func Retorno"  ,"Func Retorno"        , "Funcao Retorno"      ,"Funcao Retorno"          ,"Funcao Retorno"            , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,"V"         ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     o:TableData("SX3"  ,{"EJ7"        ,"17"       ,"EJ7_TIPO"   ,"C"       ,1            ,0            ,"Tipo Env. WF"  ,"Tipo Env. WF"  ,"Tipo Env. WF"        , "Tipo Env. WorkFlow" ,"Tipo Env. WorkFlow"     ,"Tipo Env. WorkFlow"       , ""          ,""          ,TODOS_MODULOS   ,"'1'"            ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,"1=Formulario;2=Anexo;3=Link",""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     o:TableData("SX3"  ,{"EJ7"        ,"18"       ,"EJ7_FUNCVA" ,"C"       ,50           ,0            ,"Func Variav"   ,"Func Variav"   ,"Func Variav"         , "Funcao Variaveis"    ,"Funcao Variaveis"        ,"Funcao Variaveis"          , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,"V"         ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     o:TableData("SX3"  ,{"EJ7"        ,"19"       ,"EJ7_TIPORE" ,"C"       ,1            ,0            ,"Tipo Ret.WF"   ,"Tipo Ret.WF"   ,"Tipo Ret.WF"         , "Tipo Ret. WorkFlow" ,"Tipo Ret. WorkFlow"     ,"Tipo Ret. WorkFlow"       , ""          ,""          ,TODOS_MODULOS   ,"'1'"            ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,"1=Schedule;2=Funcao"        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     o:TableData("SX3"  ,{"EJ7"        ,"20"       ,"EJ7_TIPSRV" ,"C"       ,1            ,0            ,"Tip Servidor"  ,"Tip Servidor"  ,"Tip Servidor"        , "Tipo Servidor"       ,"Tipo Servidor"           ,"Tipo Servidor"             , ""          ,""          ,TODOS_MODULOS   ,"'1'"            ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,"1=Web Protheus;2=Web"       ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     o:TableData("SX3"  ,{"EJ7"        ,"21"       ,"EJ7_SERVID" ,"C"       ,50           ,0            ,"Servidor"      ,"Servidor"      ,"Servidor"            , "Servidor"            ,"Servidor"                ,"Servidor"                  , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     o:TableData("SX3"  ,{"EJ7"        ,"22"       ,"EJ7_CHAVES" ,"C"       ,50           ,0            ,"Chaves"        ,"Chaves"        ,"Chaves"              , "Chaves"              ,"Chaves"                  ,"Func Sched."               , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,"V"         ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     o:TableData("SX3"  ,{"EJ7"        ,"23"       ,"EJ7_FASE"   ,"C"       ,20           ,0            ,"Fase"          ,"Fase"          ,"Fase"                , "Fase WF"             ,"Fase WF"                 ,"Fase WF"                   , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,"V"         ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     o:TableData("SX3"  ,{"EJ7"        ,"24"       ,"EJ7_MODULO" ,"C"       ,3            ,0            ,"Módulo"        ,"Módulo"        ,"Módulo"              , "Módulo"              ,"Módulo"                  ,"Módulo"                    , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,"V"         ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })

     /*** Tabela "EJ8" ***/ 
     o:TableData("SX3"  ,{"EJ8"        ,"01"       ,"EJ8_FILIAL" ,"C"       ,2            ,0            ,"Filial"        ,"Filial"        ,"Filial do Sistema"   , "Filial"              ,"Filial"                  ,"Filial"                    , ""          ,""          ,NAO_USADO       ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     o:TableData("SX3"  ,{"EJ8"        ,"02"       ,"EJ8_ID"     ,"C"       ,10           ,0            ,"ID Proc"       ,"ID Proc"       ,"ID Proc"             , "ID Processo"         ,"ID Processo"             ,"ID Processo"               , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""        ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     o:TableData("SX3"  ,{"EJ8"        ,"03"       ,"EJ8_CHAVE"  ,"C"       ,200          ,0            ,"Chave"         ,"Chave"         ,"Chave"               , "Chave"               ,"Chave"                   ,"Chave"                     , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""        ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     o:TableData("SX3"  ,{"EJ8"        ,"04"       ,"EJ8_IDENT"  ,"C"       ,20           ,0            ,"Identific."    ,"Identific."    ,"Identific."          , "Nro de Identificacao","Nro de Identificacao"    ,"Nro de Identificacao"      , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""        ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     o:TableData("SX3"  ,{"EJ8"        ,"05"       ,"EJ8_PROCES" ,"C"       ,20           ,0            ,"Processo"      ,"Processo"      ,"Processo"            , "Processo"            ,"Processo"                ,"Processo"                  , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""        ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     

     /*** Tabela "SW0" ***/ 
     o:TableData("SX3"  ,{"SW0"        ,"26"       ,"W0_ID"      ,"C"       ,10           ,0            ,"ID WF"         ,"ID WF"       ,"ID WF"             , "ID WorkFlow"             ,"ID WorkFlow"             ,"ID WorkFlow"               , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""         ,""           ,""         ,"N"         ,"V"          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     
     /*** Tabela "SW2" ***/
     o:TableData("SX3"  ,{"SW2"        ,"B6"       ,"W2_ID_ANU"  ,"C"       ,10           ,0            ,"ID WF ANU"     ,"ID WF ANU"   ,"ID WF ANU"         , "ID WorkFlow Anuente"     ,"ID WorkFlow Anuente"     ,"ID WorkFlow Item Anuente"  , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""         ,""           ,""         ,"N"         ,"V"          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     o:TableData("SX3"  ,{"SW2"        ,"B7"       ,"W2_ID_PRV"  ,"C"       ,10           ,0            ,"ID WF PRV"     ,"ID WF PRV"   ,"ID WF PRV"         , "ID WorkFlow Previsao"    ,"ID WorkFlow Previsao"    ,"ID WorkFlow Previsao"      , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""         ,""           ,""         ,"N"         ,"V"          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
    
     /*** Tabela "SW4" ***/
     o:TableData("SX3"  ,{"SW4"        ,"79"       ,"W4_ID"      ,"C"       ,10           ,0            ,"ID WF"         ,"ID WF"       ,"ID WF"             , "ID WorkFlow"             ,"ID WorkFlow"             ,"ID WorkFlow"               , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""         ,""           ,""         ,"N"         ,"V"          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })

     /*** Tabela "SW6" ***/                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     
     o:TableData("SX3"  ,{"SW6"        ,"L4"       ,"W6_ID_EMB"  ,"C"       ,10           ,0            ,"ID WF EMB"     ,"ID WF EMB"   ,"ID WF EMB"         , "ID WorkFlow Embarque"    ,"ID WorkFlow Embarque"    ,"ID WorkFlow Embarque"      , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""         ,""           ,""         ,"N"         ,"V"          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     o:TableData("SX3"  ,{"SW6"        ,"L5"       ,"W6_ID_ENCE" ,"C"       ,10           ,0            ,"ID WF ENC"     ,"ID WF ENC"   ,"ID WF ENC"         , "ID WorkFlow Encerramento","ID WorkFlow Encerramento","ID WorkFlow Encerramento"  , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""         ,""           ,""         ,"N"         ,"V"          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     o:TableData("SX3"  ,{"SW6"        ,"L6"       ,"W6_ID_PRV"  ,"C"       ,10           ,0            ,"ID WF PRV"     ,"ID WF PRV"   ,"ID WF PRV"         , "ID WorkFlow Previsao"    ,"ID WorkFlow Previsao"    ,"ID WorkFlow Previsao"      , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""         ,""           ,""         ,"N"         ,"V"          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })

     /*** Tabela "SWN" ***/
     o:TableData("SX3"  ,{"SWN"        ,"C4"       ,"WN_ID"      ,"C"       ,10           ,0            ,"ID WF"         ,"ID WF"       ,"ID WF"             , "ID WorkFlow"             ,"ID WorkFlow"             ,"ID WorkFlow"               , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""         ,""           ,""         ,"N"         ,"V"          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })

     /*** Tabela "EIC" ***/
     o:TableData("SX3"  ,{"EIC"        ,"17"       ,"EIC_ID"     ,"C"       ,10           ,0            ,"ID WF"         ,"ID WF"       ,"ID WF"             , "ID WorkFlow Despesas Liberadas","ID WorkFlow Despesas Liberadas","ID WorkFlow Despesas Liberadas", ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""         ,""           ,""         ,"N"         ,"V"          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     o:TableData("SX3"  ,{"EIC"        ,"20"       ,"EIC_ID_APR" ,"C"       ,10           ,0            ,"ID WF APR"     ,"ID WF"       ,"ID WF"             , "ID WorkFlow Aprovacao"             ,"ID WorkFlow Aprovacao"             ,"ID WorkFlow Aprovacao"               , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""         ,""           ,""         ,"N"         ,"V"          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })

     /*** Tabela "SWB" ***/                                                                                    
     o:TableData("SX3"  ,{"SWB"        ,"69"       ,"WB_ID_CB"   ,"C"       ,10           ,0            ,"ID WF CB"      ,"ID WF CB"    ,"ID WF CB"          , "ID WorkFlow Cambio"      ,"ID WorkFlow Cambio"      ,"ID WorkFlow Cambio"        , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""         ,""           ,""         ,"N"         ,"V"          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })   
     o:TableData("SX3"  ,{"SWB"        ,"70"       ,"WB_ID_LQ"   ,"C"       ,10           ,0            ,"ID WF LQ"      ,"ID WF LQ"    ,"ID WF LQ"          , "ID WorkFlow Liquidacao"  ,"ID WorkFlow Liquidacao"  ,"ID WorkFlow Liquidacao"    , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""         ,""           ,""         ,"N"         ,"V"          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""          ,            ,           ,           ,            ,           ,         })      
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
   
     /////////////////////////
     //Criação de Parâmetros//
     /////////////////////////
     o:TableStruct("SX6",{"X6_FIL"     ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                    ,"X6_DSCSPA"                                     ,"X6_DSCENG"                                      ,"X6_DESC1" ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD"               ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME"})
     o:TableData("SX6" ,{xFilial("SX6"),"MV_HTMLWFA" ,"C"       ,"Define o diretório do HTML anexo"              ,"Define o diretório do HTML do anexo"           ,"Define o diretório do HTML do anexo"            ,""         ,""           ,""           ,""          ,""           ,""           ,"\SYSTEM\EASYWORKFLOW\"    ,""           ,""           ,""          ,""       })
     o:TableData("SX6" ,{xFilial("SX6"),"MV_EASYWF"  ,"L"       ,"Habilita WorkFlow no Easy"                     ,"Habilita WorkFlow no Easy"                     ,"Habilita WorkFlow no Easy"                      ,""         ,""           ,""           ,""          ,""           ,""           ,".F."                      ,""           ,""           ,""          ,""       })
     o:TableData("SX6" ,{xFilial("SX6"),"MV_EASYSRV" ,"C"       ,"Endereco Servidor Web"                         ,"Endereco Servidor Web"                         ,"Endereco Servidor Web"                          ,""         ,""           ,""           ,""          ,""           ,""           ,"http://localhost:8080"    ,""           ,""           ,""          ,""       })
     o:TableData("SX6" ,{xFilial("SX6"),"MV_HTMLWF"  ,"C"       ,"Define o diretório do HTML do WF"              ,"Define o diretório do HTML do WF"              ,"Define o diretório do HTML do WF"               ,""         ,""           ,""           ,""          ,""           ,""           ,"\HTMLWF\"                 ,""           ,""           ,""          ,""       })

     ///////////////////////////////////
     //Carregamento do Help de Campos //
     ///////////////////////////////////
     
     /*** Tabela "EJ7" ***/
     o:TableStruct("HELP" ,{"NOME"         ,"PROBLEMA"       })
     o:TableData("HELP"   ,{"EJ7_COD"      ,"Código Processo"})  
     o:TableData("HELP"   ,{"EJ7_DESC"     ,"Descrição"})
     o:TableData("HELP"   ,{"EJ7_ATIVO"    ,"WF Ativo?"}) 
     o:TableData("HELP"   ,{"EJ7_HTML"     ,"HTML Formulário"})
     o:TableData("HELP"   ,{"EJ7_HTMLI"    ,"HTML Link"})
     o:TableData("HELP"   ,{"EJ7_HTMAN"    ,"HTML Anexo"}) 
     o:TableData("HELP"   ,{"EJ7_VMDEST"   ,"Destinatários"}) 
     o:TableData("HELP"   ,{"EJ7_COPIA"    ,"Copia"})
     o:TableData("HELP"   ,{"EJ7_COPOC"    ,"Copia Oculta"})
     o:TableData("HELP"   ,{"EJ7_ASSUNT"   ,"Assunto"})
     o:TableData("HELP"   ,{"EJ7_TIMEOU"   ,"TimeOut Dias"})
     o:TableData("HELP"   ,{"EJ7_TIMEHR"   ,"TimeOut Horas"})
     o:TableData("HELP"   ,{"EJ7_TIMEMI"   ,"TimeOut Minutos"})
     o:TableData("HELP"   ,{"EJ7_FUNCEN"   ,"Funcao Envio"})
     o:TableData("HELP"   ,{"EJ7_FUNCRE"   ,"Funcao Retorno"})
     o:TableData("HELP"   ,{"EJ7_TIPO"     ,"Tipo Envio WorkFlow"})
     o:TableData("HELP"   ,{"EJ7_FUNCVA"   ,"Funcao Variaveis"})
     o:TableData("HELP"   ,{"EJ7_TIPORE"   ,"Tipo Retorno WorkFlow"})
     o:TableData("HELP"   ,{"EJ7_TIPSRV"   ,"Tipo Servidor"})
     o:TableData("HELP"   ,{"EJ7_SERVID"   ,"Servidor"})
     o:TableData("HELP"   ,{"EJ7_CHAVES"   ,"Chaves"})
     o:TableData("HELP"   ,{"EJ7_FASE"     ,"Fase"})
     o:TableData("HELP"   ,{"EJ7_MODULO"   ,"Módulo"})
     
     /*** Tabela "EJ8" ***/
     o:TableData("HELP"   ,{"EJ8_ID"       ,"ID Processo"})
     o:TableData("HELP"   ,{"EJ8_CHAVE"    ,"Chave"})
     o:TableData("HELP"   ,{"EJ8_IDENT"    ,"Identificacao"})
     o:TableData("HELP"   ,{"EJ8_PROCES"   ,"Processo"})
     
     /*** Tabela "SW0" ***/
     o:TableData("HELP"   ,{"W0_ID"       ,"ID WorkFlow"})
     
     /*** Tabela "SW2" ***/
     o:TableData("HELP"   ,{"W2_ID_PRV"    ,"ID WorkFlow Previsão de Entrega"})
     o:TableData("HELP"   ,{"W2_ID_ANU"    ,"ID WorkFlow Itens Anuentes"})
     
     /*** Tabela "SW4" ***/
     o:TableData("HELP"   ,{"W4_ID"       ,"ID WorkFlow"})
     
     /*** Tabela "SW6" ***/
     o:TableData("HELP"   ,{"W6_ID_EMB"   ,"ID WorkFlow Embarque"})
     o:TableData("HELP"   ,{"W6_ID_ENCE"  ,"ID WorkFlow Encerramento"})
     o:TableData("HELP"   ,{"W6_ID_PRV"   ,"ID WorkFlow Previsão"})
     
     /*** Tabela "SWN" ***/
     o:TableData("HELP"   ,{"WN_ID"       ,"ID WorkFlow"})
     
     /*** Tabela "EIC" ***/
     o:TableData("HELP"   ,{"EIC_ID"       ,"ID WorkFlow Despesas Liberadas"})
     o:TableData("HELP"   ,{"EIC_ID_APR"   ,"ID WorkFlow Aprovação de Despesas"})
     
     /*** Tabela "SWB" ***/
     o:TableData("HELP"   ,{"WB_ID_CB"    ,"ID WorkFlow Cambio"})
     o:TableData("HELP"   ,{"WB_ID_LQ"    ,"ID WorkFlow Liquidação de cambio"})
     
     o:TableStruct("SX3",{"X3_CAMPO"		,"X3_USADO"   ,"X3_TAMANHO" },2)
     o:TableData("SX3"  ,{"EIC_HAWB"      ,TODOS_MODULOS,             })
     o:TableData("SX3"  ,{"EIC_DT_DES"    ,TODOS_MODULOS,             })
     o:TableData("SX3"  ,{"EIC_DESPES"    ,TODOS_MODULOS,             })
     o:TableData("SX3"  ,{"EIC_DESCDE"    ,TODOS_MODULOS,             })
     o:TableData("SX3"  ,{"EIC_VALOR"     ,TODOS_MODULOS,             })
     o:TableData("SX3"  ,{"EIC_BASEAD"    ,TODOS_MODULOS,             })
     o:TableData("SX3"  ,{"EIC_DT_EFE"    ,TODOS_MODULOS,             })
     o:TableData("SX3"  ,{"EIC_DOCTO"     ,TODOS_MODULOS,             })
     o:TableData("SX3"  ,{"EIC_ARQ"       ,TODOS_MODULOS,             })
     o:TableData("SX3"  ,{"EIC_USER"      ,TODOS_MODULOS,             })
     o:TableData("SX3"  ,{"EIC_PAGOPO"    ,TODOS_MODULOS,             })
     o:TableData("SX3"  ,{"EIC_CODINT"    ,TODOS_MODULOS,             })
     o:TableData("SX3"  ,{"EIC_FORN"      ,TODOS_MODULOS,             })
     o:TableData("SX3"  ,{"EIC_LOJA"      ,TODOS_MODULOS,             })
     o:TableData("SX3"  ,{"EIC_GERFIN"    ,TODOS_MODULOS,             })
     o:TableData("SX3"  ,{"EIC_LIBERA"    ,TODOS_MODULOS, 50          })
     o:TableData("SX3"  ,{"EIC_ID"        ,TODOS_MODULOS,             })
     o:TableData("SX3"  ,{"EIC_ID_APR"    ,TODOS_MODULOS,             })
       
      ///////////////////////////
      //// Inclusão de Menu  ////
      /////////////////////////// 
      //                MODULO   ,FUNÇÃO           ,CAMINHO                       ,FUNÇÃO SUPERIOR, TITULO PORT.             ,TITULO ESP.              ,TITULO ENG.          ,TIPO ,TABELAS       ,ACCESS      ,OWNER
      o:TableData("MENU",{"SIGAEIC","EASYCADWORKFLOW",{"Atualizações","Tabelas"}    ,               ,{"Cadastro WorkFlow"      ,"Cadastro WorkFlow"      ,"Cadastro WorkFlow"} ,"1"  ,{"EJ7"}       ,"xxxxxxxxxx","0"     })
     
     //////////////////////////////////////
     //// Carga padrão para as tabelas ////
     //////////////////////////////////////                                       
   
   o:TableStruct("WF2",{"WF2_PROC","WF2_STATUS" ,"WF2_DESCR"},1)
   o:TableData("WF2"  ,{"SI"      ,"10001"      ,"EMAIL ENVIADO"    })
   o:TableData("WF2"  ,{"SI"      ,"10002"      ,"EMAIL RESPONDIDO" })
   o:TableData("WF2"  ,{"SI"      ,"10003"      ,"TIME OUT"         })
   o:TableData("WF2"  ,{"PO"      ,"10001"      ,"EMAIL ENVIADO"    })
   o:TableData("WF2"  ,{"PO"      ,"10002"      ,"EMAIL RESPONDIDO" })
   o:TableData("WF2"  ,{"PO"      ,"10003"      ,"TIME OUT"         })
   o:TableData("WF2"  ,{"PU"      ,"10001"      ,"EMAIL ENVIADO"    })
   o:TableData("WF2"  ,{"PU"      ,"10002"      ,"EMAIL RESPONDIDO" })
   o:TableData("WF2"  ,{"PU"      ,"10003"      ,"TIME OUT"         })
   o:TableData("WF2"  ,{"PLI"     ,"10001"      ,"EMAIL ENVIADO"    })
   o:TableData("WF2"  ,{"PLI"     ,"10002"      ,"EMAIL RESPONDIDO" })
   o:TableData("WF2"  ,{"PLI"     ,"10003"      ,"TIME OUT"         })
   o:TableData("WF2"  ,{"EMB"     ,"10001"      ,"EMAIL ENVIADO"    })
   o:TableData("WF2"  ,{"EMB"     ,"10002"      ,"EMAIL RESPONDIDO" })
   o:TableData("WF2"  ,{"EMB"     ,"10003"      ,"TIME OUT"         })
   o:TableData("WF2"  ,{"DES"     ,"10001"      ,"EMAIL ENVIADO"    })
   o:TableData("WF2"  ,{"DES"     ,"10002"      ,"EMAIL RESPONDIDO" })
   o:TableData("WF2"  ,{"DES"     ,"10003"      ,"TIME OUT"         })
   o:TableData("WF2"  ,{"PRV"     ,"10001"      ,"EMAIL ENVIADO"    })
   o:TableData("WF2"  ,{"PRV"     ,"10002"      ,"EMAIL RESPONDIDO" })
   o:TableData("WF2"  ,{"PRV"     ,"10003"      ,"TIME OUT"         })
   o:TableData("WF2"  ,{"NF"      ,"10001"      ,"EMAIL ENVIADO"    })
   o:TableData("WF2"  ,{"NF"      ,"10002"      ,"EMAIL RESPONDIDO" })
   o:TableData("WF2"  ,{"NF"      ,"10003"      ,"TIME OUT"         })
   o:TableData("WF2"  ,{"NM"      ,"10001"      ,"EMAIL ENVIADO"    })
   o:TableData("WF2"  ,{"NM"      ,"10002"      ,"EMAIL RESPONDIDO" })
   o:TableData("WF2"  ,{"NM"      ,"10003"      ,"TIME OUT"         })
   o:TableData("WF2"  ,{"NM2"     ,"10001"      ,"EMAIL ENVIADO"    })
   o:TableData("WF2"  ,{"NM2"     ,"10002"      ,"EMAIL RESPONDIDO" })
   o:TableData("WF2"  ,{"NM2"     ,"10003"      ,"TIME OUT"         })
   o:TableData("WF2"  ,{"CB"      ,"10001"      ,"EMAIL ENVIADO"    })
   o:TableData("WF2"  ,{"CB"      ,"10002"      ,"EMAIL RESPONDIDO" })
   o:TableData("WF2"  ,{"CB"      ,"10003"      ,"TIME OUT"         })
   o:TableData("WF2"  ,{"LQ"      ,"10001"      ,"EMAIL ENVIADO"    })
   o:TableData("WF2"  ,{"LQ"      ,"10002"      ,"EMAIL RESPONDIDO" })
   o:TableData("WF2"  ,{"LQ"      ,"10003"      ,"TIME OUT"         })

   o:TableStruct("EJ7",{"EJ7_COD"     ,"EJ7_DESC"                               ,"EJ7_ATIVO","EJ7_HTML"    ,"EJ7_HTMLI"    ,"EJ7_HTMAN"     ,"EJ7_VMDEST","EJ7_COPIA" ,"EJ7_COPOC","EJ7_ASSUNT"                                     ,"EJ7_TIMEOU" ,"EJ7_TIMEHR" ,"EJ7_TIMEMI" ,"EJ7_FUNCRE" ,"EJ7_FUNCEN" ,"EJ7_TIPO" ,"EJ7_FUNCVA" ,"EJ7_TIPORE","EJ7_TIPSRV","EJ7_CHAVES"                                         ,"EJ7_FASE"       ,"EJ7_MODULO"},1)
   o:TableData("EJ7"  ,{"SI"          ,"SOLICITAÇÃO DE IMPORTAÇÃO"              ,"2"        ,"EasyExecWF('EASYWFSI')"  ,"H_EASYWFLINK" ,"H_EASYWFANEXO" ,""        ,""          ,""         ,"WorkFlow - Solicitação de Importação"           ,0          ,0          ,0          ,""           ,"EICWFSIENV" ,"1"        ,"EICWFSIVAR" ,"1"         ,"1"         ,"If(Inclui,xFilial('SW0')+M->(W0__CC+W0__NUM),)" ,"SOLIC IMPORT"   ,"EIC"       })
   o:TableData("EJ7"  ,{"PO"          ,"ITENS ANUENTES DO PURCHASE ORDER"       ,"2"        ,"EasyExecWF('EASYWFPO')"  ,"H_EASYWFLINK" ,"H_EASYWFANEXO" ,""        ,""          ,""         ,"WorkFlow - Purchase Order"                      ,0          ,0          ,0          ,""           ,"EICWFPOENV" ,"1"        ,"EICWFPOVAR" ,"1"         ,"1"         ,"EICWFPOCOND()"                                  ,"PURCHASE ORDER" ,"EIC"       })
   o:TableData("EJ7"  ,{"PU"          ,"PREVISAO DE EMBARQUE DO PURCHASE ORDER" ,"2"        ,"EasyExecWF('EASYWFPU')"  ,"H_EASYWFLINK" ,"H_EASYWFANEXO" ,""        ,""          ,""         ,"WorkFlow - Purchase Order"                      ,0          ,0          ,0          ,""           ,"EICWFPUENV" ,"1"        ,"EICWFPUVAR" ,"1"         ,"1"         ,"EICWFPUCOND()"                                  ,"PURCHASE ORDER" ,"EIC"       })   
   o:TableData("EJ7"  ,{"PLI"         ,"PREPARAÇÃO DE LICENÇA DE IMPORTAÇÃO"    ,"2"        ,"EasyExecWF('EASYWFPLI')" ,"H_EASYWFLINK" ,"H_EASYWFANEXO" ,""        ,""          ,""         ,"WorkFlow - Preparação de Licença de Importação" ,0          ,0          ,0          ,""           ,"EICWFLIENV" ,"1"        ,"EICWFLIVAR" ,"1"         ,"1"         ,"If(Inclui,xFilial('SW4')+M->W4_PGI_NUM,)"       ,"LICENCA IMPORT" ,"EIC"       })
   o:TableData("EJ7"  ,{"EMB"         ,"EMBARQUE"                               ,"2"        ,"EasyExecWF('EASYWFEMB')" ,"H_EASYWFLINK" ,"H_EASYWFANEXO" ,""        ,""          ,""         ,"WorkFlow - Embarque"                            ,0          ,0          ,0          ,""           ,"EICWFEBENV" ,"1"        ,"EICWFEBVAR" ,"1"         ,"1"         ,"EICWFEBCOND()"                                  ,"EMBARQUE_EIC"   ,"EIC"       })
   o:TableData("EJ7"  ,{"DES"         ,"ENCERRAMENTO"                           ,"2"        ,"EasyExecWF('EASYWFDES')" ,"H_EASYWFLINK" ,"H_EASYWFANEXO" ,""        ,""          ,""         ,"WorkFlow - Processo encerrado"                  ,0          ,0          ,0          ,""           ,"EICWFDSENV" ,"1"        ,"EICWFDSVAR" ,"1"         ,"1"         ,"EICWFDSCOND()"                                  ,"EMBARQUE_EIC"   ,"EIC"       })
   o:TableData("EJ7"  ,{"PRV"         ,"PREVISAO DE ENTREGA"                    ,"2"        ,"EasyExecWF('EASYWFPRV')" ,"H_EASYWFLINK" ,"H_EASYWFANEXO" ,""        ,""          ,""         ,"WorkFlow - Previsão de Entrega"                 ,0          ,0          ,0          ,""           ,"EICWFPVENV" ,"1"        ,"EICWFPVVAR" ,"1"         ,"1"         ,"EICWFPVCOND()"                                  ,"EMBARQUE_SCH_EIC","EIC"      })  // GFP - 26/08/2012
   o:TableData("EJ7"  ,{"NF"          ,"NOTA FISCAL"                            ,"2"        ,"EasyExecWF('EASYWFNF')"  ,"H_EASYWFLINK" ,"H_EASYWFANEXO" ,""        ,""          ,""         ,"WorkFlow - Nota Fiscal"                         ,0          ,0          ,0          ,""           ,"EICWFNFENV" ,"1"        ,"EICWFNFVAR" ,"1"         ,"1"         ,"xFilial('SW6')+SW6->W6_HAWB"                    ,"NOTA FISCAL"    ,"EIC"       })
   o:TableData("EJ7"  ,{"NM"          ,"ADIANTAMENTO NUMERARIO"                 ,"2"        ,"EasyExecWF('EASYWFNM')"  ,"H_EASYWFLINK" ,"H_EASYWFANEXO" ,""        ,""          ,""         ,"WorkFlow - Numerario"                           ,0          ,0          ,0          ,""           ,"EICWFNMENV" ,"1"        ,"EICWFNMVAR" ,"1"         ,"1"         ,"EICWFNM2COND(1)"       ,"NUMERARIO_EIC"  ,"EIC"       })  // GFP - 14/08/2012
   o:TableData("EJ7"  ,{"CB"          ,"CAMBIO"                                 ,"2"        ,"EasyExecWF('EASYWFCB')"  ,"H_EASYWFLINK" ,"H_EASYWFANEXO" ,""        ,""          ,""         ,"WorkFlow - Câmbio"                              ,0          ,0          ,0          ,""           ,"EICWFCBENV" ,"1"        ,"EICWFCBVAR" ,"1"         ,"1"         ,"EICWFCBCOND()"                                  ,"CAMBIO_SCH_EIC" ,"EIC"       })  // GFP - 26/08/2012 
   o:TableData("EJ7"  ,{"LQ"          ,"LIQUIDACAO DE CAMBIO"                   ,"2"        ,"EasyExecWF('EASYWFLQ')"  ,"H_EASYWFLINK" ,"H_EASYWFANEXO" ,""        ,""          ,""         ,"WorkFlow - Liquidação de Parcela de Câmbio"     ,0          ,0          ,0          ,""           ,"EICWFLQENV" ,"1"        ,"EICWFLQVAR" ,"1"         ,"1"         ,"EICWFLQCOND()"                                  ,"CAMBIO_EIC"     ,"EIC"       })   
   o:TableData("EJ7"  ,{'NM2'         ,'APROVACAO DE NUMERARIO'                 ,'2'        ,"EasyExecWF('EASYWFN2M')" ,'H_EASYWFLINK' ,'H_EASYWFANEXO' ,''        ,''          ,''         ,'WorkFlow - Aprovacao de Numerario'              ,0          ,0          ,0          ,"EICWFNM2RET",'EICWFNM2ENV','1'        ,'EICWFNM2VAR','1'         ,'1'         ,'EICWFNM2COND(2)'       ,'NUMERARIO_EIC'  ,"EIC"       })  // GFP - 18/01/2016
   
Return