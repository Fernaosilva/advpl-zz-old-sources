#INCLUDE "Average.ch"
/*
Funcao      : UEWORKFLOW
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps referente a rotina de Workflow - EEC
Autor       : Guilherme Fernandes Pilan
Data/Hora   : 11/05/2011
Revisao     : Guilherme Fernandes Pilan
Data/Hora   : 03/09/2013
Objetivos   : Ajuste do tamanho do campo EJ7_HTML
*/

*----------------------*
User Function UEWORKFLOW(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o|UEWORKFLOW(o)}} }
   oUpd:cTitulo    := "Criação da rotina WorkFlow "
   oUpd:cDescricao := "Este Update implementa uma melhoria que consiste na criação da rotina WorkFlow (EASYWORKFLOW) com o objetivo de informar ao usuário via e-mail quando um processo é incluído ou manipulado."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UEWORKFLOW(o)
*-------------------------*

   //*******Instruções**********//
   //O AVUPDATE se encarregará de atualizar dicionario e base de dados.
   //Quando um campo não é preenchido, o AVUPDATE mantém o conteudo do dicionário atual.
   //Quando não forem preenchidos campos obrigatórios do dicionário, o update não fará inclusão, apenas alteração.
   //Utilizar os comentários abaixo como molde para preenchimento dos dados.
   //APAGAR OS COMENTÁRIOS APÓS O TÉRMINO DO UPDATE.
   //***************************//
   
   //////////////////////
   //Criação de Indices//
   //////////////////////
   
   //             "INDICE" ,"ORDEM" ,"CHAVE"                 ,"DESCRICAO"     ,"DESCSPA"     ,"DESCENG"     ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ" 
     aAdd(o:aSIX,{"EJ7"    ,"1"     ,"EJ7_FILIAL+EJ7_COD"    ,"Cod.Proc"      ,"Cod.Proc"    ,"Cod.Proc"    ,"U"      ,""   ,""         ,"N"       })
     aAdd(o:aSIX,{"EJ7"    ,"2"     ,"EJ7_FILIAL+EJ7_FASE"   ,"Fase"          ,"Fase"        ,"Fase"        ,"U"      ,""   ,""         ,"N"       })
     aAdd(o:aSIX,{"EJ8"    ,"1"     ,"EJ8_FILIAL+EJ8_ID"     ,"ID.Proc"       ,"ID.Proc"     ,"ID.Proc"     ,"U"      ,""   ,""         ,"N"       })
     aAdd(o:aSIX,{"EJ8"    ,"2"     ,"EJ8_FILIAL+EJ8_CHAVE"  ,"Chave"         ,"Chave"       ,"Chave"       ,"U"      ,""   ,""         ,"N"       })
        
   ///////////////////////
   //Criação das tabelas//
   ///////////////////////  
   //             "X2_CHAVE","X2_PATH","X2_ARQUIVO"            ,"X2_NOME"     ,"X2_NOMESPA"     ,"X2_NOMEENG"    ,"X2_ROTINA" ,"X2_MODO" ,"X2_MODOUN","X2_MODOEMP","X2_DELET" ,"X2_TTS" ,"X2_UNICO"              ,"X2_PYME" ,"X2_MODULO","X2_DISPLAY"
     aAdd(o:aSX2,{"EJ7"     ,"\DATA\" ,"EJ7"+SM0->M0_CODIGO+"0","WorkFlow"    ,"WorkFlow"       ,"WorkFlow"      ,""          ,"E"       ,"E"        ,"E"         ,0          ,""       ,""                      ,""        ,17         ,            })
     aAdd(o:aSX2,{"EJ8"     ,"\DATA\" ,"EJ8"+SM0->M0_CODIGO+"0","Ctrl IDs WF" ,"Ctrl IDs WF"  	,"Ctrl IDs WF"   ,""          ,"E"       ,"E"        ,"E"         ,0          ,""       ,""                      ,""        ,17         ,            })
     
   //////////////////////
   //Criação dos Campos//                                                                                                                    
   //////////////////////  
   //***USADO***
   //Caso seja alterar USADO, seguir regra de no campo X3_USADO usar:
   //TODOS_MODULOS = Todos os modulos.
   //TODOS_AVG     = Modulos EIC, EEC, EDC, EFF, ECO
   //BASICO_AVG    = Modulos EIC, EEC, EDC  
   //EIC_USADO     = EIC
   //EEC_USADO     = EEC
   //EDC_USADO     = EDC
   //NAO_USADO     = Não usado  
   //***RESERVADO*** // inserir os nomes das defines que deseja colocar no reservado, por exemplo NOME+TIPO+TAM+DEC+OBRIGAT
   //NOME
   //TIPO
   //TAM 
   //DEC 
   //ORDEM
   //OBRIGAT
   //USO
   //             "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"           ,"X3_DESCRIC"           ,"X3_DESCSPA"              ,"X3_DESCENG"                ,"X3_PICTURE" ,"X3_VALID"  ,"X3_USADO"      ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK","X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                    ,"X3_CBOXSPA"   ,"X3_CBOXENG"  ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG"   ,"X3_FOLDER"    ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"

     /*** Tabela "EJ7" ***/ 
     Aadd(o:aSX3,{"EJ7"        ,"01"       ,"EJ7_FILIAL" ,"C"       ,2            ,0            ,"Filial"        ,"Filial"        ,"Filial do Sistema"   , "Filial"              ,"Filial"                  ,"Filial"                    , ""          ,""          ,NAO_USADO       ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     Aadd(o:aSX3,{"EJ7"        ,"02"       ,"EJ7_COD"    ,"C"       ,20           ,0            ,"Código"        ,"Código"        ,"Código"              , "Código Processo"     ,"Código Processo"         ,"Código Processo"           , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""        ,""           ,""          ,"S"         ,"V"         ,""          ,"Ç"         ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     Aadd(o:aSX3,{"EJ7"        ,"03"       ,"EJ7_DESC"   ,"C"       ,50           ,0            ,"Descricão"     ,"Descricão"     ,"Descricão"           , "Descricão"           ,"Descricão"               ,"Descricão"                 , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""        ,""           ,""          ,"S"         ,""          ,""          ,"Ç"         ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })     
     Aadd(o:aSX3,{"EJ7"        ,"04"       ,"EJ7_ATIVO"  ,"C"       ,1            ,0            ,"WF Ativo?"     ,"WF Ativo?"     ,"WF Ativo?"           , "WF Ativo?"           ,"WF Ativo?"               ,"WF Ativo?"                 , ""          ,""          ,TODOS_MODULOS   ,"'1'"            ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,"1=Sim;2=Nao"                ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     Aadd(o:aSX3,{"EJ7"        ,"05"       ,"EJ7_HTML"   ,"C"       ,30/*20*/    ,0            ,"HTML Form."    ,"HTML Form."    ,"HTML Form."          , "HTML Form."          ,"HTML Form."              ,"HTML Form."                , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,"V"         ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         }) 
     Aadd(o:aSX3,{"EJ7"        ,"06"       ,"EJ7_HTMLI"  ,"C"       ,20           ,0            ,"HTML Link"     ,"HTML Link"     ,"HTML Link"           , "HTML Link"           ,"HTML Link"               ,"HTML Link"                 , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,"V"         ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     Aadd(o:aSX3,{"EJ7"        ,"07"       ,"EJ7_HTMAN"  ,"C"       ,20           ,0            ,"HTML Anexo"    ,"HTML Anexo"    ,"HTML Anexo"          , "HTML Anexo"          ,"HTML Anexo"              ,"HTML Anexo"                , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,"V"         ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     Aadd(o:aSX3,{"EJ7"        ,"08"       ,"EJ7_VMDEST" ,"C"       ,120          ,0            ,"Destinatários" ,"Destinatários" ,"Destinatários"       , "Destinatários"       ,"Destinatários"           ,"Destinatários"             , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     Aadd(o:aSX3,{"EJ7"        ,"09"       ,"EJ7_COPIA"  ,"C"       ,120          ,0            ,"Copia"         ,"Copia"         ,"Copia"               , "Copia"               ,"Copia"                   ,"Copia"                     , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     Aadd(o:aSX3,{"EJ7"        ,"10"       ,"EJ7_COPOC"  ,"C"       ,120          ,0            ,"Copia Oculta"  ,"Copia Oculta"  ,"Copia Oculta"        , "Copia Oculta"        ,"Copia Oculta"            ,"Copia Oculta"              , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     Aadd(o:aSX3,{"EJ7"        ,"11"       ,"EJ7_ASSUNT" ,"C"       ,50           ,0            ,"Assunto"       ,"Assunto"       ,"Assunto"             , "Assunto"             ,"Assunto"                 ,"Assunto"                   , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     Aadd(o:aSX3,{"EJ7"        ,"12"       ,"EJ7_TIMEOU" ,"N"       ,4            ,0            ,"TimeOutDias"   ,"TimeOutDias"   ,"TimeOutDias"         , "TimeOutDias"         ,"TimeOutDias"             ,"TimeOutDias"               , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     Aadd(o:aSX3,{"EJ7"        ,"13"       ,"EJ7_TIMEHR" ,"N"       ,4            ,0            ,"TimeOutHrs"    ,"TimeOutHrs"    ,"TimeOutHrs"          , "TimeOutHrs"          ,"TimeOutHrs"              ,"TimeOutHrs"                , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     Aadd(o:aSX3,{"EJ7"        ,"14"       ,"EJ7_TIMEMI" ,"N"       ,4            ,0            ,"TimeOutMins"   ,"TimeOutMins"   ,"TimeOutMins"         , "TimeOutMins"         ,"TimeOutMins"             ,"TimeOutMins"               , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     Aadd(o:aSX3,{"EJ7"        ,"15"       ,"EJ7_FUNCEN" ,"C"       ,50           ,0            ,"Func Envio"    ,"Func Envio"    ,"Func Envio"          , "Funcao Envio"        ,"Funcao Envio"            ,"Funcao Envio"              , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,"V"         ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     Aadd(o:aSX3,{"EJ7"        ,"16"       ,"EJ7_FUNCRE" ,"C"       ,50           ,0            ,"Func Retorno"  ,"Func Retorno"  ,"Func Retorno"        , "Funcao Retorno"      ,"Funcao Retorno"          ,"Funcao Retorno"            , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,"V"         ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     Aadd(o:aSX3,{"EJ7"        ,"17"       ,"EJ7_TIPO"   ,"C"       ,1            ,0            ,"Tipo Env. WF"  ,"Tipo Env. WF"  ,"Tipo Env. WF"        , "Tipo Env. Work-Flow" ,"Tipo Env. Work-Flow"     ,"Tipo Env. Work-Flow"       , ""          ,""          ,TODOS_MODULOS   ,"'1'"            ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,"1=Formulario;2=Anexo;3=Link",""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     Aadd(o:aSX3,{"EJ7"        ,"18"       ,"EJ7_FUNCVA" ,"C"       ,50           ,0            ,"Func Variav"   ,"Func Variav"   ,"Func Variav"         , "Funcao Variaveis"    ,"Funcao Variaveis"        ,"Funcao Variaveis"          , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,"V"         ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     Aadd(o:aSX3,{"EJ7"        ,"19"       ,"EJ7_TIPORE" ,"C"       ,1            ,0            ,"Tipo Ret.WF"   ,"Tipo Ret.WF"   ,"Tipo Ret.WF"         , "Tipo Ret. Work-Flow" ,"Tipo Ret. Work-Flow"     ,"Tipo Ret. Work-Flow"       , ""          ,""          ,TODOS_MODULOS   ,"'1'"            ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,"1=Schedule;2=Funcao"        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     Aadd(o:aSX3,{"EJ7"        ,"20"       ,"EJ7_TIPSRV" ,"C"       ,1            ,0            ,"Tip Servidor"  ,"Tip Servidor"  ,"Tip Servidor"        , "Tipo Servidor"       ,"Tipo Servidor"           ,"Tipo Servidor"             , ""          ,""          ,TODOS_MODULOS   ,"'1'"            ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,"1=Web Protheus;2=Web"       ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     Aadd(o:aSX3,{"EJ7"        ,"21"       ,"EJ7_SERVID" ,"C"       ,50           ,0            ,"Servidor"      ,"Servidor"      ,"Servidor"            , "Servidor"            ,"Servidor"                ,"Servidor"                  , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     Aadd(o:aSX3,{"EJ7"        ,"22"       ,"EJ7_CHAVES" ,"C"       ,50           ,0            ,"Chaves"        ,"Chaves"        ,"Chaves"              , "Chaves"              ,"Chaves"                  ,"Func Sched."               , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,"V"         ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     Aadd(o:aSX3,{"EJ7"        ,"23"       ,"EJ7_FASE"   ,"C"       ,20           ,0            ,"Fase"          ,"Fase"          ,"Fase"                , "Fase WF"             ,"Fase WF"                 ,"Fase WF"                   , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,"V"         ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     Aadd(o:aSX3,{"EJ7"        ,"24"       ,"EJ7_MODULO" ,"C"       ,3            ,0            ,"Módulo"        ,"Módulo"        ,"Módulo"              , "Módulo"              ,"Módulo"                  ,"Módulo"                    , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,"V"         ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })

     /*** Tabela "EJ8" ***/ 
     Aadd(o:aSX3,{"EJ8"        ,"01"       ,"EJ8_FILIAL" ,"C"       ,2            ,0            ,"Filial"        ,"Filial"        ,"Filial do Sistema"   , "Filial"              ,"Filial"                  ,"Filial"                    , ""          ,""          ,NAO_USADO       ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     Aadd(o:aSX3,{"EJ8"        ,"02"       ,"EJ8_ID"     ,"C"       ,10           ,0            ,"ID Proc"       ,"ID Proc"       ,"ID Proc"             , "ID Processo"         ,"ID Processo"             ,"ID Processo"               , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""        ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     Aadd(o:aSX3,{"EJ8"        ,"03"       ,"EJ8_CHAVE"  ,"C"       ,200          ,0            ,"Chave"         ,"Chave"         ,"Chave"               , "Chave"               ,"Chave"                   ,"Chave"                     , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""        ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     Aadd(o:aSX3,{"EJ8"        ,"04"       ,"EJ8_IDENT"  ,"C"       ,20           ,0            ,"Identific."    ,"Identific."    ,"Identific."          , "Nro de Identificacao","Nro de Identificacao"    ,"Nro de Identificacao"      , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""        ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     Aadd(o:aSX3,{"EJ8"        ,"05"       ,"EJ8_PROCES" ,"C"       ,20           ,0            ,"Processo"      ,"Processo"      ,"Processo"            , "Processo"            ,"Processo"                ,"Processo"                  , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""        ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""         ,            ,           ,           ,            ,           ,         })
     
     /*** Tabela "EX6" ***/
     Aadd(o:aSX3,{"EX6"        ,"16"       ,"EX6_ID"     ,"C"       ,10           ,0            ,"ID WF"         ,"ID WF"         ,"ID WF"             , "ID WorkFlow"             ,"ID WorkFlow"             ,"ID WorkFlow"               , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""         ,""           ,""         ,"N"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })   

     /*** Tabela "EE7" ***/
     Aadd(o:aSX3,{"EE7"        ,"Q4"       ,"EE7_ID_CR"  ,"C"       ,10           ,0            ,"ID WF CR"       ,"ID WF CR"     ,"ID WF CR"          , "ID WorkFlow Créd."       ,"ID WorkFlow"             ,"ID WorkFlow"               , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""         ,""           ,""         ,"N"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
     Aadd(o:aSX3,{"EE7"        ,"Q5"       ,"EE7_ID_AP"  ,"C"       ,10           ,0            ,"ID WF AP"       ,"ID WF AP"     ,"ID WF AP"          , "ID WorkFlow Aprov."      ,"ID WorkFlow"             ,"ID WorkFlow"               , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""         ,""           ,""         ,"N"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
     
     /*** Tabela "EEC" ***/
     Aadd(o:aSX3,{"EEC"        ,"XL"       ,"EEC_ID_LC"  ,"C"       ,10           ,0            ,"ID WF LC"      ,"ID WF LC"      ,"ID WF LC"          , "ID WorkFlow L/C"         ,"ID WorkFlow L/C"         ,"ID WorkFlow L/C"           , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""         ,""           ,""         ,"N"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
     Aadd(o:aSX3,{"EEC"        ,"XM"       ,"EEC_ID_EMB" ,"C"       ,10           ,0            ,"ID WF EMB"     ,"ID WF EMB"     ,"ID WF EMB"         , "ID WorkFlow Embarque"    ,"ID WorkFlow Embarque"    ,"ID WorkFlow Embarque"      , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""         ,""           ,""         ,"N"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
     Aadd(o:aSX3,{"EEC"        ,"XN"       ,"EEC_ID_LB"  ,"C"       ,10           ,0            ,"ID WF LIB"     ,"ID WF LIB"     ,"ID WF LIB"         , "ID WorkFlow Liberação"   ,"ID WorkFlow Liberação"   ,"ID WorkFlow Liberação"     , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""         ,""           ,""         ,"N"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
          
     /*** Tabela "EEU" ***/
     Aadd(o:aSX3,{"EEU"        ,"25"       ,"EEU_ID"     ,"C"       ,10           ,0            ,"ID WF"         ,"ID WF"         ,"ID WF"             , "ID WorkFlow"             ,"ID WorkFlow"             ,"ID WorkFlow"               , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""         ,""           ,""         ,"N"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
     
     /*** Tabela "EEQ" ***/
     Aadd(o:aSX3,{"EEQ"        ,"81"       ,"EEQ_ID_CB"  ,"C"       ,10           ,0            ,"ID WF CB"      ,"ID WF CB"      ,"ID WF CB"          , "ID WorkFlow Cambio"      ,"ID WorkFlow Cambio"      ,"ID WorkFlow Cambio"        , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""         ,""           ,""         ,"N"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })   
     Aadd(o:aSX3,{"EEQ"        ,"82"       ,"EEQ_ID_LB"  ,"C"       ,10           ,0            ,"ID WF LB"      ,"ID WF LB"      ,"ID WF LB"          , "ID WorkFlow Liquidacao"  ,"ID WorkFlow Liquidacao"  ,"ID WorkFlow Liquidacao"    , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""         ,""           ,""         ,"N"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
        
     /////////////////////////
     //Criação de Parâmetros//
     /////////////////////////
     //                  "X6_FILIAL"    ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                    ,"X6_DSCSPA"                                     ,"X6_DSCENG"                                      ,"X6_DESC1" ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD"               ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME"})
     o:TableStruct("SX6",{"X6_FILIAL"   ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                    ,"X6_DSCSPA"                                     ,"X6_DSCENG"                                      ,"X6_DESC1" ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD"               ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME" })
             Aadd(o:aSX6,{  "  "        ,"MV_HTMLWFA" ,"C"       ,"Define o diretório do HTML anexo"              ,"Define o diretório do HTML do anexo"           ,"Define o diretório do HTML do anexo"            ,""         ,""           ,""           ,""          ,""           ,""           ,"\SYSTEM\EASYWORKFLOW\"    ,""           ,""           ,""          ,""        })
   
             Aadd(o:aSX6,{  "  "        ,"MV_EASYWF"  ,"L"       ,"Habilita WorkFlow no Easy"                     ,"Habilita WorkFlow no Easy"                     ,"Habilita WorkFlow no Easy"                      ,""         ,""           ,""           ,""          ,""           ,""           ,".F."                      ,""           ,""           ,""          ,""        })
   
             Aadd(o:aSX6,{  "  "        ,"MV_EASYSRV" ,"C"       ,"Endereco Servidor Web"                         ,"Endereco Servidor Web"                         ,"Endereco Servidor Web"                          ,""         ,""           ,""           ,""          ,""           ,""           ,"localhost"                ,""           ,""           ,""          ,""        })
   
             Aadd(o:aSX6,{  "  "        ,"MV_HTMLWF"  ,"C"       ,"Define o diretório do HTML do WF"              ,"Define o diretório do HTML do WF"              ,"Define o diretório do HTML do WF"               ,""         ,""           ,""           ,""          ,""           ,""           ,"\HTMLWF\"                 ,""           ,""           ,""          ,""        })

     ///////////////////////////////////
     //Carregamento do Help de Campos //
     ///////////////////////////////////
     //   **Em caso de Help de campo (F1) somente usar o aHelpProb com o Nome do campo**

     /*** Tabela "EJ7" ***/
     Aadd(o:aHelpProb,{"EJ7_FILIAL"   ,{"Filial do Sistema"}})   // GFP - 26/09/2012
     Aadd(o:aHelpProb,{"EJ7_COD"      ,{"Código Processo"}})  
     Aadd(o:aHelpProb,{"EJ7_DESC"     ,{"Descrição"}}) 
     Aadd(o:aHelpProb,{"EJ7_ATIVO"    ,{"WF Ativo?"}}) 
     Aadd(o:aHelpProb,{"EJ7_HTML"     ,{"HTML Form."}})
     Aadd(o:aHelpProb,{"EJ7_HTMLI"    ,{"HTML Link"}})
     Aadd(o:aHelpProb,{"EJ7_HTMAN"    ,{"HTML Anexo"}}) 
     Aadd(o:aHelpProb,{"EJ7_VMDEST"   ,{"Destinatários"}}) 
     Aadd(o:aHelpProb,{"EJ7_COPIA"    ,{"Copia"}})
     Aadd(o:aHelpProb,{"EJ7_COPOC"    ,{"Copia Oculta"}})
     Aadd(o:aHelpProb,{"EJ7_ASSUNT"   ,{"Assunto"}})
     Aadd(o:aHelpProb,{"EJ7_TIMEOU"   ,{"TimeOutDias"}})
     Aadd(o:aHelpProb,{"EJ7_TIMEHR"   ,{"TimeOutHrs"}})
     Aadd(o:aHelpProb,{"EJ7_TIMEMI"   ,{"TimeOutMins"}})
     Aadd(o:aHelpProb,{"EJ7_FUNCEN"   ,{"Funcao Envio"}})
     Aadd(o:aHelpProb,{"EJ7_FUNCRE"   ,{"Funcao Retorno"}})
     Aadd(o:aHelpProb,{"EJ7_TIPO"     ,{"Tipo Env. Work-Flow"}})
     Aadd(o:aHelpProb,{"EJ7_FUNCVA"   ,{"Funcao Variaveis"}})
     Aadd(o:aHelpProb,{"EJ7_TIPORE"   ,{"Tipo Ret. Work-Flow"}})
     Aadd(o:aHelpProb,{"EJ7_TIPSRV"   ,{"Tipo Servidor"}})
     Aadd(o:aHelpProb,{"EJ7_SERVID"   ,{"Servidor"}})
     Aadd(o:aHelpProb,{"EJ7_CHAVES"   ,{"Chaves"}})
     Aadd(o:aHelpProb,{"EJ7_FASE"     ,{"Fase"}})
     Aadd(o:aHelpProb,{"EJ7_MODULO"   ,{"Módulo"}})
     
     /*** Tabela "EJ8" ***/
     Aadd(o:aHelpProb,{"EJ8_FILIAL"   ,{"Filial do Sistema"}})   // GFP - 26/09/2012
     Aadd(o:aHelpProb,{"EJ8_ID"       ,{"ID Processo"}})
     Aadd(o:aHelpProb,{"EJ8_CHAVE"    ,{"Chave"}})
     Aadd(o:aHelpProb,{"EJ8_IDENT"    ,{"Nro de Identificacao"}})
     Aadd(o:aHelpProb,{"EJ8_PROCES"   ,{"Processo"}})
     
     /*** Tabela "EX6" ***/
     Aadd(o:aHelpProb,{"EX6_ID"       ,{"ID WorkFlow"}})
     
     /*** Tabela "EE7" ***/
     Aadd(o:aHelpProb,{"EE7_ID_CR"    ,{"ID WorkFlow Crédito"}})
     Aadd(o:aHelpProb,{"EE7_ID_AP"    ,{"ID WorkFlow Aprovação"}})
     
     
     /*** Tabela "EEC" ***/
     Aadd(o:aHelpProb,{"EEC_ID_EMB"   ,{"ID WorkFlow Embarque"}})
     Aadd(o:aHelpProb,{"EEC_ID_LC"    ,{"ID WorkFlow L/C"}})
     Aadd(o:aHelpProb,{"EEC_ID_LB"    ,{"ID WorkFlow Liberação"}})
     
     /*** Tabela "EEU" ***/
     Aadd(o:aHelpProb,{"EEU_ID"       ,{"ID WorkFlow"}})
     
     /*** Tabela "EEQ" ***/
     Aadd(o:aHelpProb,{"EEQ_ID_CB"    ,{"ID WorkFlow Cambio"}})
     Aadd(o:aHelpProb,{"EEQ_ID_LB"    ,{"ID WorkFlow Liquidacao de Cambio"}})
    
       
      ///////////////////////////
      //// Inclusão de Menu  ////
      /////////////////////////// 
      //                MODULO   ,FUNÇÃO           ,CAMINHO                       ,FUNÇÃO SUPERIOR, TITULO PORT.             ,TITULO ESP.              ,TITULO ENG.          ,TIPO ,TABELAS       ,ACCESS      ,OWNER
      aAdd(o:aMenuItem,{"SIGAEEC","EASYCADWORKFLOW",{"Atualizações","Tabelas"}    ,               ,{"Cadastro WorkFlow"      ,"Cadastro WorkFlow"      ,"Cadastro WorkFlow"} ,"1"  ,{"EJ7"}       ,"xxxxxxxxxx","0"     })
     
     //////////////////////////////////////
     //// Carga padrão para as tabelas ////
     ////////////////////////////////////// 
   
   aContEJ7 := {}
   
   o:TableStruct("EJ7",{"EJ7_COD","EJ7_DESC"                ,"EJ7_ATIVO","EJ7_HTML"   ,"EJ7_HTMLI"    ,"EJ7_HTMAN"     ,"EJ7_VMDEST","EJ7_COPIA","EJ7_COPOC","EJ7_ASSUNT"                              ,"EJ7_TIMEOU","EJ7_TIMEHR","EJ7_TIMEMI","EJ7_FUNCRE" ,"EJ7_FUNCEN" ,"EJ7_TIPO","EJ7_FUNCVA","EJ7_TIPORE" ,"EJ7_TIPSRV" ,"EJ7_CHAVES"                               ,"EJ7_FASE"      ,"EJ7_MODULO"},1)
   aAdd(aContEJ7      ,{"PEDIDO" ,"APROVACAO DE CREDITO"    ,"2"        ,"EasyExecWF('EASYWFPE')" ,"H_EASYWFLINK" ,"H_EASYWFANEXO" ,""        ,""         ,""         ,"WorkFlow - Aprovação de Crédito"         ,0           ,0           ,0           ,"EECWFPERET" ,"EECWFPEENV" ,"1"       ,"EECWFPEVAR","1"          ,"1"          ,"EECWFPECOND()"                            ,"PEDIDO EXPORT" ,"EEC"       })
   aAdd(aContEJ7      ,{"PRECO"  ,"APROVACAO DE PRECO"      ,"2"        ,"EasyExecWF('EASYWFAP')" ,"H_EASYWFLINK" ,"H_EASYWFANEXO" ,""        ,""         ,""         ,"WorkFlow - Aprovação de Preço"           ,0           ,0           ,0           ,"EECWFAPRET" ,"EECWFAPENV" ,"1"       ,"EECWFAPVAR","1"          ,"1"          ,"EECWFAPCOND()"                            ,"APROV PRECO"   ,"EEC"       })
   aAdd(aContEJ7      ,{"CR"     ,"LIBERACAO DE CREDITO"    ,"2"        ,"EasyExecWF('EASYWFCR')" ,"H_EASYWFLINK" ,"H_EASYWFANEXO" ,""        ,""         ,""         ,"WorkFlow - Liberação de Crédito"         ,0           ,0           ,0           ,""           ,"EECWFCRENV" ,"1"       ,"EECWFCRVAR","1"          ,"1"          ,"EECWFCRCOND()"                            ,"PEDIDO EXPORT" ,"EEC"       })
   aAdd(aContEJ7      ,{"LC"     ,"CARTA DE CREDITO"        ,"2"        ,"EasyExecWF('EASYWFLC')" ,"H_EASYWFLINK" ,"H_EASYWFANEXO" ,""        ,""         ,""         ,"WorkFlow - Carta de Crédito"             ,0           ,0           ,0           ,""           ,"EECWFLCENV" ,"1"       ,"EECWFLCVAR","1"          ,"1"          ,"EECWFLCCOND()"                            ,"EMBARQUE_EEC"  ,"EEC"       })
   aAdd(aContEJ7      ,{"EM"     ,"EMBARQUE"                ,"2"        ,"EasyExecWF('EASYWFEC')" ,"H_EASYWFLINK" ,"H_EASYWFANEXO" ,""        ,""         ,""         ,"WorkFlow - Embarque"                     ,0           ,0           ,0           ,""           ,"EECWFEMENV" ,"1"       ,"EECWFEMVAR","1"          ,"1"          ,"If(Inclui,xFilial()+M->EEC_PREEMB,)"      ,"EMBARQUE_EEC"  ,"EEC"       })
   aAdd(aContEJ7      ,{"LB"     ,"LIBERACAO PARA SISCOMEX" ,"2"        ,"EasyExecWF('EASYWFLB')" ,"H_EASYWFLINK" ,"H_EASYWFANEXO" ,""        ,""         ,""         ,"WorkFlow - Liberacao para Siscomex"      ,0           ,0           ,0           ,""           ,"EECWFLBENV" ,"1"       ,"EECWFLBVAR","1"          ,"1"          ,"EECWFLBCOND()"                            ,"EMBARQUE_EEC"  ,"EEC"       })
   aAdd(aContEJ7      ,{"NR"     ,"ADIANTAMENTO NUMERARIO"  ,"2"        ,"EasyExecWF('EASYWFNR')" ,"H_EASYWFLINK" ,"H_EASYWFANEXO" ,""        ,""         ,""         ,"WorkFlow - Numerario"                    ,0           ,0           ,0           ,""           ,"EECWFNRENV" ,"1"       ,"EECWFNRVAR","1"          ,"1"          ,"xFilial()+M->EEU_PREEMB"                  ,"NUMERARIO_EEC" ,"EEC"       })
   aAdd(aContEJ7      ,{"CA"     ,"CAMBIO"                  ,"2"        ,"EasyExecWF('EASYWFCA')" ,"H_EASYWFLINK" ,"H_EASYWFANEXO" ,""        ,""         ,""         ,"WorkFlow - Atraso em Parcela de Câmbio"  ,0           ,0           ,0           ,""           ,"EECWFCAENV" ,"1"       ,"EECWFCAVAR","1"          ,"1"          ,"EECWFCACOND()"                            ,"CAMBIO_SCH_EEC","EEC"       })   // GFP - 26/09/2012
   aAdd(aContEJ7      ,{"LI"     ,"LIQUIDACAO DE CAMBIO"    ,"2"        ,"EasyExecWF('EASYWFLD')" ,"H_EASYWFLINK" ,"H_EASYWFANEXO" ,""        ,""         ,""         ,"WorkFlow - Liquidação de Câmbio"         ,0           ,0           ,0           ,""           ,"EECWFLIENV" ,"1"       ,"EECWFLIVAR","1"          ,"1"          ,"EECWFLICOND()"                            ,"CAMBIO_EEC"    ,"EEC"       })   
                                                                                                                                                                      
   o:TableData("EJ7",aContEJ7)
   

   aContWF2 := {}
   
   o:TableStruct("WF2",{"WF2_PROC","WF2_STATUS","WF2_DESCR"        },1)   
   aAdd(aContWF2      ,{"CR"      ,"10001"     ,"EMAIL ENVIADO"    })
   aAdd(aContWF2      ,{"CR"      ,"10002"     ,"EMAIL RESPONDIDO" })
   aAdd(aContWF2      ,{"CR"      ,"10003"     ,"TIME OUT"         })
   aAdd(aContWF2      ,{"LC"      ,"10001"     ,"EMAIL ENVIADO"    })
   aAdd(aContWF2      ,{"LC"      ,"10002"     ,"EMAIL RESPONDIDO" })
   aAdd(aContWF2      ,{"LC"      ,"10003"     ,"TIME OUT"         })
   aAdd(aContWF2      ,{"EM"      ,"10001"     ,"EMAIL ENVIADO"    })
   aAdd(aContWF2      ,{"EM"      ,"10002"     ,"EMAIL RESPONDIDO" })
   aAdd(aContWF2      ,{"EM"      ,"10003"     ,"TIME OUT"         })
   aAdd(aContWF2      ,{"LB"      ,"10001"     ,"EMAIL ENVIADO"    })
   aAdd(aContWF2      ,{"LB"      ,"10002"     ,"EMAIL RESPONDIDO" })
   aAdd(aContWF2      ,{"LB"      ,"10003"     ,"TIME OUT"         })
   aAdd(aContWF2      ,{"NR"      ,"10001"     ,"EMAIL ENVIADO"    })
   aAdd(aContWF2      ,{"NR"      ,"10002"     ,"EMAIL RESPONDIDO" })
   aAdd(aContWF2      ,{"NR"      ,"10003"     ,"TIME OUT"         })
   aAdd(aContWF2      ,{"PRECO"   ,"10001"     ,"EMAIL ENVIADO"    })
   aAdd(aContWF2      ,{"PRECO"   ,"10002"     ,"EMAIL RESPONDIDO" })
   aAdd(aContWF2      ,{"PRECO"   ,"10003"     ,"TIME OUT"         })
   aAdd(aContWF2      ,{"CA"      ,"10001"     ,"EMAIL ENVIADO"    })
   aAdd(aContWF2      ,{"CA"      ,"10002"     ,"EMAIL RESPONDIDO" })
   aAdd(aContWF2      ,{"CA"      ,"10003"     ,"TIME OUT"         })
   aAdd(aContWF2      ,{"LD"      ,"10001"     ,"EMAIL ENVIADO"    })
   aAdd(aContWF2      ,{"LD"      ,"10002"     ,"EMAIL RESPONDIDO" })
   aAdd(aContWF2      ,{"LD"      ,"10003"     ,"TIME OUT"         })
   aAdd(aContWF2      ,{"PEDIDO"  ,"10001"     ,"EMAIL ENVIADO"    })
   aAdd(aContWF2      ,{"PEDIDO"  ,"10002"     ,"EMAIL RESPONDIDO" })
   aAdd(aContWF2      ,{"PEDIDO"  ,"10003"     ,"TIME OUT"         })

   o:TableData("WF2",aContWF2)       
   
Return