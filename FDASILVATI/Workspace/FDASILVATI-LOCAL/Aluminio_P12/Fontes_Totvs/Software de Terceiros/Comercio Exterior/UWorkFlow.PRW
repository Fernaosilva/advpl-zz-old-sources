#INCLUDE "Average.ch"
#define FO_READWRITE  2 
#define FO_EXCLUSIVE 16    // Exclusive use (other processes have no access)
#define BLOCK_READ 1024
#define TAB CHR(9)+CHR(9)+CHR(9)+CHR(9)
#define TA2 CHR(9)+CHR(9)+CHR(9) 
#define TA1 CHR(9)+CHR(9)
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
User Function UWorkFlow(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UWorkFlow(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:aDados    := { {|o|AtuEJ7(o)},{|o|AtuWF2(o)} }
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UWorkFlow(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*-------------------------*

   //*******Instruções**********//
   //O AVUPDATE se encarregará de atualizar dicionario e base de dados.
   //Quando um campo não é preenchido, o AVUPDATE mantém o conteudo do dicionário atual.
   //Quando não forem preenchidos campos obrigatórios do dicionário, o update não fará inclusão, apenas alteração.
   //Utilizar os comentários abaixo como molde para preenchimento dos dados.
   //APAGAR OS COMENTÁRIOS APÓS O TÉRMINO DO UPDATE.
   //***************************//
   
    AtuMenuEEC() //Cria Cadastro de WortkFlow no Menu no módulo de exportacão
    AtuMenuEIC() //Cria Cadastro de WortkFlow no Menu no módulo de Importacão
    
    //////////////////////
   //Criação de Indices//
   //////////////////////
   
   //             "INDICE" ,"ORDEM" ,"CHAVE"                  ,"DESCRICAO"      ,"DESCSPA"        ,"DESCENG"        ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ" 
   Aadd(o:aSIX,{"EJ7"      ,"1"     ,"EJ7_FILIAL+EJ7_COD"     ,"Cod.Proc"       ,"Cod.Proc"       ,"Cod.Proc"       ,"U"      ,""   ,""         ,""        })
   
   
   Aadd(o:aSIX,{"EJ8"      ,"1"     ,"EJ8_FILIAL+EJ8_ID"     ,"ID.Proc"        ,"ID.Proc"        ,"ID.Proc"       ,"U"      ,""   ,""         ,""        })
   
   Aadd(o:aSIX,{"EJ8"      ,"2"     ,"EJ8_FILIAL+EJ8_CHAVE"  ,"Chave"          ,"Chave"          ,"Chave"       ,"U"      ,""   ,""         ,""        })
   
   ////////////////////////
   //Criação dos Pergunte//
   ////////////////////////
   //             "X1_GRUPO" ,"X1_ORDEM"      ,"X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE","X1_IDFIL"
   //aAdd(o:aSX1,{"EIC154   ","01"            ,            ,           ,           ,            ,         ,            ,            ,           ,   	 ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,       ,         ,           ,         ,            ,        })

   ///////////////////////
   //Criação das tabelas//
   ///////////////////////  
   //             "X2_CHAVE","X2_PATH","X2_ARQUIVO"             ,"X2_NOME"                  ,"X2_NOMESPA"               ,"X2_NOMEENG"               ,"X2_ROTINA" ,"X2_MODO",        ,"X2_DELET" ,"X2_TTS" ,"X2_UNICO"              ,"X2_PYME" ,"X2_MODULO"
   Aadd(o:aSX2,{"EJ7"       ,"\DATA\" ,"EJ7"+SM0->M0_CODIGO+"0" ,"WorkFlow"                 ,"WorkFlow"                 ,"WorkFlow"                 ,""          ,"E"       ,"E","E"  ,0          ,""       ,""                      ,"S"       , 29 ,""        })
   
   Aadd(o:aSX2,{"EJ8"       ,"\DATA\" ,"EJ8"+SM0->M0_CODIGO+"0" ,"Ctrl IDs WF"              ,"Ctrl IDs WF"              ,"Ctrl IDs WF"              ,""          ,"E"       ,"E","E"  ,0          ,""       ,""                      ,"S"       , 29 ,""        })
   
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
   //             "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"    ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"           ,"X3_DESCRIC"           ,"X3_DESCSPA"            ,"X3_DESCENG"        ,"X3_PICTURE" ,"X3_VALID"  ,"X3_USADO"      ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX"                    ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   Aadd(o:aSX3,   {"EJ7"        ,"01"       ,"EJ7_FILIAL" ,"C"       ,2            ,0            ,"Filial"        ,"Filial"        ,"Filial do Sistema"   , "Filial"              ,"Filial"                ,"Filial"             , ""          ,""          ,NAO_USADO       ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EJ7"        ,"02"       ,"EJ7_COD"    ,"C"       ,20           ,0            ,"Código"        ,"Código"        ,"Código"              , "Código Processo"     ,"Código Processo"       ,"Código Processo"    , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""        ,""           ,""          ,"S"         ,"V"         ,""          ,"Ç"         ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EJ7"        ,"03"       ,"EJ7_DESC"   ,"C"       ,50           ,0            ,"Descricão"     ,"Descricão"     ,"Descricão"           , "Descricao do Proc."  ,"Descricao do Proc"     ,"Descricao do Proc"  , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""        ,""           ,""          ,"S"         ,""          ,""          ,"Ç"         ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EJ7"        ,"04"       ,"EJ7_ATIVO"  ,"C"       ,1            ,0            ,"WF Ativo?"     ,"WF Ativo?"     ,"WF Ativo?"           , "WF Ativo?"           ,"WF Ativo?"             ,"WF Ativo?"          , ""          ,""          ,TODOS_MODULOS   ,"'1'"            ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,"1=Sim;2=Nao"                ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EJ7"        ,"05"       ,"EJ7_HTML"   ,"C"       ,20           ,0            ,"HTML Form."    ,"HTML Form."    ,"HTML Form."          , "HTML Form."          ,"HTML Form."            ,"HTML Form."         , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,"V"         ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         }) 
   Aadd(o:aSX3,   {"EJ7"        ,"06"       ,"EJ7_HTMLI"  ,"C"       ,20           ,0            ,"HTML Link"     ,"HTML Link"     ,"HTML Link"           , "HTML Link"           ,"HTML Link"             ,"HTML Link"          , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,"V"         ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EJ7"        ,"07"       ,"EJ7_HTMAN"  ,"C"       ,20           ,0            ,"HTML Anexo"    ,"HTML Anexo"    ,"HTML Anexo"          , "HTML Anexo"          ,"HTML Anexo"            ,"HTML Anexo"         , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,"V"         ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EJ7"        ,"08"       ,"EJ7_VMDEST" ,"M"       ,60           ,0            ,"Destinatários" ,"Destinatários" ,"Destinatários"       , "Destinatários"       ,"Destinatários"         ,"Destinatários"      , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EJ7"        ,"09"       ,"EJ7_DEST"   ,"C"       ,6            ,0            ,"Destinatários" ,"Destinatários" ,"Destinatários"       , "Destinatários"       ,"Destinatários"         ,"Destinatários"      , ""          ,""          ,NAO_USADO       ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EJ7"        ,"10"       ,"EJ7_COPIA"  ,"C"       ,50           ,0            ,"Copia"         ,"Copia"         ,"Copia"               , "Copia"               ,"Copia"                 ,"Copia"              , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EJ7"        ,"11"       ,"EJ7_COPOC"  ,"C"       ,50           ,0            ,"Copia Oculta"  ,"Copia Oculta"  ,"Copia Oculta"        , "Copia Oculta"        ,"Copia Oculta"          ,"Copia Oculta"       , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EJ7"        ,"12"       ,"EJ7_ASSUNT" ,"C"       ,50           ,0            ,"Assunto"       ,"Assunto"       ,"Assunto"             , "Assunto"             ,"Assunto"               ,"Assunto"            , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EJ7"        ,"13"       ,"EJ7_TIMEOU" ,"N"       ,4            ,0            ,"TimeOutDias"   ,"TimeOutDias"   ,"TimeOutDias"         , "TimeOutDias"         ,"TimeOutDias"           ,"TimeOutDias"        , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EJ7"        ,"14"       ,"EJ7_TIMEHR" ,"N"       ,4            ,0            ,"TimeOutHrs"    ,"TimeOutHrs"    ,"TimeOutHrs"          , "TimeOutHrs"          ,"TimeOutHrs"            ,"TimeOutHrs"         , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EJ7"        ,"15"       ,"EJ7_TIMEMI" ,"N"       ,4            ,0            ,"TimeOutMins"   ,"TimeOutMins"   ,"TimeOutMins"         , "TimeOutMins"         ,"TimeOutMins"           ,"TimeOutMins"        , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EJ7"        ,"16"       ,"EJ7_FUNCEN" ,"C"       ,50           ,0            ,"Func Envio"    ,"Func Envio"    ,"Func Envio"          , "Funcao Envio"        ,"Funcao Envio"          ,"Funcao Envio"       , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,"V"         ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EJ7"        ,"17"       ,"EJ7_FUNCRE" ,"C"       ,50           ,0            ,"Func Retorno"  ,"Func Retorno"  ,"Func Retorno"        , "Funcao Retorno"      ,"Funcao Retorno"        ,"Funcao Retorno"     , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,"V"         ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EJ7"        ,"18"       ,"EJ7_TIPO"   ,"C"       ,1            ,0            ,"Tipo Env. WF"  ,"Tipo Env. WF"  ,"Tipo Env. WF"        , "Tipo Env. Work-Flow" ,"Tipo Env. Work-Flow"   ,"Tipo Env. Work-Flow", ""          ,""          ,TODOS_MODULOS   ,"'1'"            ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,"1=Formulario;2=Anexo;3=Link",""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EJ7"        ,"19"       ,"EJ7_FUNCVA" ,"C"       ,50           ,0            ,"Func Variav"   ,"Func Variav"   ,"Func Variav"         , "Funcao Variaveis"    ,"Funcao Variaveis"      ,"Funcao Variaveis"   , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,"V"         ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EJ7"        ,"20"       ,"EJ7_TIPORE" ,"C"       ,1            ,0            ,"Tipo Ret.WF"   ,"Tipo Ret.WF"   ,"Tipo Ret.WF"         , "Tipo Ret. Work-Flow" ,"Tipo Ret. Work-Flow"   ,"Tipo Ret. Work-Flow", ""          ,""          ,TODOS_MODULOS   ,"'1'"            ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,"1=Schedule;2=Funcao"        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EJ7"        ,"21"       ,"EJ7_TIPSRV" ,"C"       ,1            ,0            ,"Tip Servidor"  ,"Tip Servidor"  ,"Tip Servidor"        , "Tipo Servidor"       ,"Tipo Servidor"         ,"Tipo Servidor"      , ""          ,""          ,TODOS_MODULOS   ,"'1'"            ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,"1=Web Protheus;2=Web"       ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EJ7"        ,"22"       ,"EJ7_SERVID" ,"C"       ,50           ,0            ,"Servidor"      ,"Servidor"      ,"Servidor"            , "Servidor"            ,"Servidor"              ,"Servidor"           , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EJ7"        ,"23"       ,"EJ7_OPCENV" ,"C"       ,1            ,0            ,"Opcao Envio"   ,"Opcao Envio"   ,"Opcao Envio"         , "Opcao Envio"         ,"Opcao Envio"           ,"Opcao Envio"        , ""          ,""          ,TODOS_MODULOS   ,"'1'"            ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,"1=Direto;2=Grupo"           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EJ7"        ,"24"       ,"EJ7_SCHEDU" ,"C"       ,50           ,0            ,"Func Sched."   ,"Func Sched."   ,"Func Sched."         , "Func Sched."         ,"Func Sched."           ,"Func Sched."        , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,"V"         ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EJ7"        ,"25"       ,"EJ7_FASE"   ,"C"       ,20           ,0            ,"Fase"          ,"Fase"          ,"Fase"                , "Fase WF"             ,"Fase WF"               ,"Fase WF"            , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,"V"         ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EJ7"        ,"26"       ,"EJ7_MODULO" ,"C"       ,3            ,0            ,"Módulo"        ,"Módulo"        ,"Módulo"              , "Módulo"              ,"Módulo"                ,"Módulo"             , ""          ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC         ,""        ,""           ,""          ,"N"         ,"V"         ,""          ,""          ,""          ,""                           ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
  
   Aadd(o:aSX3,   {"EJ8"        ,"01"       ,"EJ8_FILIAL" ,"C"       ,2            ,0            ,"Filial"        ,"Filial"        ,"Filial do Sistema"   , "Filial"              ,"Filial"                ,"Filial"                    , ""          ,""          ,NAO_USADO       ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EJ8"        ,"02"       ,"EJ8_ID"     ,"C"       ,10           ,0            ,"ID Proc"       ,"ID Proc"       ,"ID Proc"             , "ID Processo"         ,"ID Processo"           ,"ID Processo"               , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EJ8"        ,"03"       ,"EJ8_CHAVE"  ,"C"       ,200          ,0            ,"Chave"         ,"Chave"         ,"Chave"               , "Chave"               ,"Chave"                 ,"Chave"                     , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EJ8"        ,"04"       ,"EJ8_IDENT"  ,"C"       ,20           ,0            ,"Identific."    ,"Identific."    ,"Identific."          , "Nro de Identificacao","Nro de Identificacao"  ,"Nro de Identificacao"      , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EJ8"        ,"05"       ,"EJ8_PROCES" ,"C"       ,20           ,0            ,"Processo"      ,"Processo"      ,"Processo"            , "Processo"            ,"Processo"              ,"Processo"                  , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   

   ///////////////////////////
   // Criação dos campos ID //
   ///////////////////////////
   // EIC
   Aadd(o:aSX3,   {"SW0"        ,"26"       ,"W0_ID"      ,"C"       ,10           ,0            ,"ID WF"       ,"ID WF"       ,"ID WF"             , "ID WorkFlow"             ,"ID WorkFlow"             ,"ID WorkFlow"               , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"SW2"        ,"B6"       ,"W2_ID"      ,"C"       ,10           ,0            ,"ID WF"       ,"ID WF"       ,"ID WF"             , "ID WorkFlow"             ,"ID WorkFlow"             ,"ID WorkFlow"               , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"SW4"        ,"79"       ,"W4_ID"      ,"C"       ,10           ,0            ,"ID WF"       ,"ID WF"       ,"ID WF"             , "ID WorkFlow"             ,"ID WorkFlow"             ,"ID WorkFlow"               , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"SW6"        ,"L4"       ,"W6_ID_EMB"  ,"C"       ,10           ,0            ,"ID WF EMB"   ,"ID WF EMB"   ,"ID WF EMB"         , "ID WorkFlow Embarque"    ,"ID WorkFlow Embarque"    ,"ID WorkFlow Embarque"               , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"SW6"        ,"L5"       ,"W6_ID_ENCE" ,"C"       ,10           ,0            ,"ID WF ENC"   ,"ID WF ENC"   ,"ID WF ENC"         , "ID WorkFlow Encerramento","ID WorkFlow Encerramento","ID WorkFlow Encerramento"               , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"SW6"        ,"L6"       ,"W6_ID_PRV"  ,"C"       ,10           ,0            ,"ID WF PRV"   ,"ID WF PRV"   ,"ID WF PRV"         , "ID WorkFlow PRV"         ,"ID WorkFlow PRV"         ,"ID WorkFlow PRV"               , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"SWN"        ,"C4"       ,"WN_ID"      ,"C"       ,10           ,0            ,"ID WF"       ,"ID WF"       ,"ID WF"             , "ID WorkFlow"             ,"ID WorkFlow"             ,"ID WorkFlow"               , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EIC"        ,"17"       ,"EIC_ID"     ,"C"       ,10           ,0            ,"ID WF"       ,"ID WF"       ,"ID WF"             , "ID WorkFlow"             ,"ID WorkFlow"             ,"ID WorkFlow"               , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"SWB"        ,"69"       ,"WB_ID_CB"   ,"C"       ,10           ,0            ,"ID WF CB"    ,"ID WF CB"    ,"ID WF CB"          , "ID WorkFlow Cambio"      ,"ID WorkFlow Cambio"      ,"ID WorkFlow Cambio"               , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })   
   Aadd(o:aSX3,   {"SWB"        ,"70"       ,"WB_ID_LQ"   ,"C"       ,10           ,0            ,"ID WF LQ"    ,"ID WF LQ"    ,"ID WF LQ"          , "ID WorkFlow Liquidacao"  ,"ID WorkFlow Liquidacao"  ,"ID WorkFlow Liquidacao"               , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })      
   // EEC
   Aadd(o:aSX3,   {"EX5"        ,"10"       ,"EX5_ID"     ,"C"       ,10           ,0            ,"ID WF"       ,"ID WF"       ,"ID WF"             , "ID WorkFlow"             ,"ID WorkFlow"           	   ,"ID WorkFlow"               , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EX6"        ,"16"       ,"EX6_ID"     ,"C"       ,10           ,0            ,"ID WF"       ,"ID WF"       ,"ID WF"             , "ID WorkFlow"             ,"ID WorkFlow"           	   ,"ID WorkFlow"               , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })   
   Aadd(o:aSX3,   {"EE7"        ,"Q4"       ,"EE7_ID"     ,"C"       ,10           ,0            ,"ID WF"       ,"ID WF"       ,"ID WF"             , "ID WorkFlow"             ,"ID WorkFlow"             ,"ID WorkFlow"               , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EEC"        ,"XL"       ,"EEC_ID_LC"  ,"C"       ,10           ,0            ,"ID WF LC"    ,"ID WF LC"    ,"ID WF LC"          , "ID WorkFlow L/C"         ,"ID WorkFlow L/C"         ,"ID WorkFlow L/C"               , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EEC"        ,"XM"       ,"EEC_ID_EMB" ,"C"       ,10           ,0            ,"ID WF EMB"   ,"ID WF EMB"   ,"ID WF EMB"         , "ID WorkFlow Embarque"    ,"ID WorkFlow Embarque"    ,"ID WorkFlow Embarque"               , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EEC"        ,"XN"       ,"EEC_ID_LB"  ,"C"       ,10           ,0            ,"ID WF LIB"   ,"ID WF LIB"   ,"ID WF LIB"         , "ID WorkFlow Liberação"   ,"ID WorkFlow Liberação"   ,"ID WorkFlow Liberação"               , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EEU"        ,"25"       ,"EEU_ID"     ,"C"       ,10           ,0            ,"ID WF"       ,"ID WF"       ,"ID WF"             , "ID WorkFlow"             ,"ID WorkFlow"             ,"ID WorkFlow"               , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EEQ"        ,"81"       ,"EEQ_ID_CB"  ,"C"       ,10           ,0            ,"ID WF CB"    ,"ID WF CB"    ,"ID WF CB"          , "ID WorkFlow Cambio"      ,"ID WorkFlow Cambio"      ,"ID WorkFlow Cambio"               , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })   
   Aadd(o:aSX3,   {"EEQ"        ,"82"       ,"EEQ_ID_LB"  ,"C"       ,10           ,0            ,"ID WF LB"    ,"ID WF LB"    ,"ID WF LB"          , "ID WorkFlow Liquidacao"  ,"ID WorkFlow Liquidacao"  ,"ID WorkFlow Liquidacao"               , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,   {"EE7"        ,"02"       ,"EE7_ID"     ,"C"       ,10           ,0            ,"ID WF"       ,"ID WF"       ,"ID WF"             , "ID WorkFlow"         ,"ID WorkFlow"           ,"ID WorkFlow"               , "@!"        ,""          ,TODOS_MODULOS   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""            ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   ///////////////////////
   //Criação dos Folders//
   ///////////////////////
   //             "XA_ALIAS" ,"XA_ORDEM" ,"XA_DESCRIC"           ,"XA_DESCSPA"           ,"XA_DESCENG"           ,"XA_PROPRI" 
   //Aadd(o:aSXA,{"EYG"      ,"1"        ,"Tipo de Container"    ,"Tipo de Container"    ,"Tipo de Container"    ,"S"        })   

   ////////////////////////////////
   //Criação de Tabelas Genéricas//
   ////////////////////////////////
   //              "X5_FILIAL" ,"X5_TABELA" ,"X5_CHAVE"  ,"X5_DESCRI"            ,"X5_DESCSPA"        ,  "X5_DESCENG"
   //Aadd(o:aSx5, {""          ,"00"        ,"01"        ,"SERIES DE N. FISCAIS" ,"SERIES DE FACTURAS","INVOICE SERIES"})
   
   /////////////////////////
   //Criação de Parâmetros//
   /////////////////////////
   //             "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                    ,"X6_DSCSPA"                                     ,"X6_DSCENG"                                      ,"X6_DESC1" ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD"                     ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME"
   o:TableStruct("SX6",{"X6_FILIAL"   ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                    ,"X6_DSCSPA"                                     ,"X6_DSCENG"                                      ,"X6_DESC1" ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD"               ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME" })
   Aadd(o:aSX6,{  "  "        ,"MV_HTMLWFA"  ,"C"       ,"Define o diretório do HTML anexo"              ,"Define o diretório do HTML do anexo"           ,"Define o diretório do HTML do anexo"            ,""         ,""           ,""           ,""          ,""           ,""           ,"\SYSTEM\EASYWORKFLOW\"           ,""           ,""           ,""          ,""      })
   
   Aadd(o:aSX6,{  "  "        ,"MV_EASYWF"   ,"L"       ,"Habilita WorkFlow no Easy"                     ,"Habilita WorkFlow no Easy"                     ,"Habilita WorkFlow no Easy"                      ,""         ,""           ,""           ,""          ,""           ,""           ,.T.                              ,""           ,""           ,""          ,""      })
   
   Aadd(o:aSX6,{  "  "        ,"MV_EASYSRV"  ,"C"       ,"Endereco Servidor Web"                         ,"Endereco Servidor Web"                         ,"Endereco Servidor Web"                          ,""         ,""           ,""           ,""          ,""           ,""           ,"localhost"                      ,""           ,""           ,""          ,""      })
   
   Aadd(o:aSX6,{  "  "        ,"MV_HTMLWF"   ,"C"       ,"Define o diretório do HTML do WF"              ,"Define o diretório do HTML do WF"              ,"Define o diretório do HTML do WF"               ,""         ,""           ,""           ,""          ,""           ,""           ,"\HTMLWF\"           ,""           ,""           ,""          ,""      })
   ///////////////////////                 
   //Criação de Gatilhos//
   ///////////////////////
   //            "X7_CAMPO"   ,"X7_SEQUENC" ,"X7_REGRA"        ,"X7_CDOMIN" ,"X7_TIPO", "X7_SEEK", "X7_ALIAS", "X7_ORDEM", "X7_CHAVE"              , "X7_CONDIC"            ,"X7_PROPRI
  //Aadd(o:aSx7,{" A1_CDRDES" ,"001"        ,"DUY->DUY_DESCRI" ,"A1_REGDES" ,"P"      , "S"      , "DUY"     , "1"       , "xFilial()+M->A1_CDRDES", " !Empty(M->A1_CDRDES)",  "S"})
   
   ///////////////////////////////
   //Criação de Consultas Padrão//
   ///////////////////////////////
   //           "XB_ALIAS" ,"XB_TIPO" ,"XB_SEQ" ,"XB_COLUNA" ,"XB_DESCRI"         ,"XB_DESCSPA"        ,"X5_DESCENG"        ,"XB_CONTEM"
   /*
   Aadd(o:aSXB,{ "EE9"     , "1"      ,"01"     ,"DB"        ,"Itens do embarque"   ,"Itens do embarque"   ,"Itens do embarque"   ,"EE9"                               })
   Aadd(o:aSXB,{ "EE9"     , "2"      ,"01"     ,"03"        ,"Prep.embarq. + Seq.e","Prep.embarq. + Seq.e","Prep.embarq. + Seq.e",""                                  })
   Aadd(o:aSXB,{ "EE9"     , "4"      ,"01"     ,"01"        ,"Codigo Item"         ,"Codigo Item"         ,"Codigo Item"         ,"EE9_COD_I"                         })
   Aadd(o:aSXB,{ "EE9"     , "4"      ,"01"     ,"02"        ,"Seq.Embarq."         ,"Seq.Embarq."         ,"Seq.Embarq."         ,"EE9_SEQEMB"                        })
   Aadd(o:aSXB,{ "EE9"     , "5"      ,"01"     ,""          ,""                    ,""                    ,""                    ,"EE9->EE9_COD_I"                    })
   Aadd(o:aSXB,{ "EE9"     , "5"      ,"02"     ,""          ,""                    ,""                    ,""                    ,"EE9->EE9_SEQEMB"                   })
   Aadd(o:aSXB,{ "EE9"     , "6"      ,"01"     ,""          ,""                    ,""                    ,""                    ,"EE9->EE9_PREEMB == EEC->EEC_PREEMB"})
   */

   ///////////////////////////////////
   //Carregamento do Help de Campos //
   ///////////////////////////////////
   //   **Em caso de Help de campo (F1) somente usar o aHelpProb com o Nome do campo**
   //   Aadd(o:aHelpProb,{"AVG0005373",{"teste ","problema ..."}}) 
   //   Aadd(o:aHelpSol ,{"AVG0005373",{"teste ","solucao ..."}})
   
   ///////////////////////////
   //Exclusões de dicionário//
   ///////////////////////////
   // Necessário preencher o dicionário e colocar um array com os campos chave para encontrar o registro nesse dicionário.
   //             DICIONÁRIO CHAVE
   //aAdd(o:aDel,{"SXB"     ,{ "EE9"     , "1"      ,"01"     ,"DB"        ,  ,   ,   ,                              }})
   //aAdd(o:aDel,{"SX3"     ,{         ,       ,"EYG_FILIAL" ,       ,            ,            ,       ,       ,   ,      ,       ,        ,           ,          ,          ,               ,      ,          ,          ,         ,           ,          ,         ,          ,          ,          ,          ,        ,            ,            ,           ,        ,          ,          ,            ,      ,            ,           ,           ,            ,           ,         }})

   //Return cTexto - Pode ser retornado texto para o log do update.
   
Return NIL

*---------------------------*
Static Function AtuMenuEEC()
*---------------------------*
Local hFile, hFile2
Local cBuffer    := ""
Local nSize      := 0
Local nInc 
Local cLine      := ""
Local aMenu      := {}
Local nLidos     := 0 
Local cRet       := ""
Local cNewMenu   := ""
Local nPosFim, nPos
Local lAtu := .F. 
Local i, aMenuNew := {}

Private cModulo  := ""
Private cFile    := ""

Begin Sequence
   
   
   cModulo := "sigaeec" 

   /*
      Seleciona o arquivo de menu a ser alterado.
   */   
   cFile := cModulo + ".xnu"

   hFile := fOpen(cFile,FO_READWRITE+FO_EXCLUSIVE)
   
   IF fError() <> 0
      MsgStop("Não foi possível abrir o arquivo de menu.","Aviso")
      lRet := .F.
      Break
   Endif
    
   //Verifica o Tamanho total do arquivo
   nSize := fSeek(hFile,0,2)
   
   //Posiciona no Inicio do Arquivo
   FSeek(hFile,0)      
   
   Do While nLidos < nSize
      
      nLidos += LerLinha(hFile,@cLine,nSize)
    
      IF Empty(cLine)
         Loop
      Endif
      
      aAdd(aMenu,Alltrim(cLine)) 
   EndDo
   
   //Fecha arquivo
   FClose(hFile)

   cNewMenu := {}
    
   
   If aScan(aMenu,{|e| Upper('<Title lang="pt">Cadastro WorkFlow</Title>') $ Upper(StrTran(e,CHR(9),""))}) == 0
      nPos := aScan(aMenu,{|e| Upper('<Title lang="pt">Acordo Comercial</Title>') $ Upper(StrTran(e,CHR(9),""))})-1
      nPosFim   := aScan(aMenu,{|e| Upper('</MenuItem>') $ Upper(StrTran(e,CHR(9),""))},nPos+1)
      
      cNewMenu :=   TA2+'<MenuItem Status="Enable">'+Chr(13)+Chr(10)+;
                    TAB+'<Title lang="pt">Cadastro WorkFlow</Title>'+Chr(13)+Chr(10)+;
                    TAB+'<Title lang="es">Cadastro WorkFlow</Title>'+Chr(13)+Chr(10)+;
                    TAB+'<Title lang="en">Cadastro WorkFlow</Title>'+Chr(13)+Chr(10)+;
                    TAB+'<Function>EASYCADWORKFLOW</Function>'+Chr(13)+Chr(10)+;
                    TAB+'<Type>1</Type>'+Chr(13)+Chr(10)+;
                    TAB+'<Access>xxxxxxxxxx</Access>'+Chr(13)+Chr(10)+;
                    TAB+'<Module>17</Module>'+Chr(13)+Chr(10)+;
                    TA2+'</MenuItem>'+Chr(13)+Chr(10)
      
      aAdd(aMenu,NIL)
      aIns(aMenu,nPosFim+1)
      aMenu[nPosFim+1] := cNewMenu  
      
      cNewMenu := ""     
      
      lAtu := .T.
   EndIf
   
   
   If !lAtu
      Break
   EndIf
   
  
   hFile2 := FCreate(cFile,0)
      
   //Renomeia o menu antigo
   FRename(cFile, cModulo + "_OLD.XNU")

   For nInc := 1 to Len(aMenu)
      cBuffer += aMenu[nInc] + ENTER
   Next    

   Fwrite(hFile2,cBuffer,Len(cBuffer))  

   fClose(hFile2)         
End Sequence

If Empty(cRet)
   cRet := "Menu do módulo sigaedc atualizado." + ENTER
EndIf

Return cRet 

*---------------------------*
Static Function AtuMenuEIC()
*---------------------------*
Local hFile, hFile2
Local cBuffer    := ""
Local nSize      := 0
Local nInc 
Local cLine      := ""
Local aMenu      := {}
Local nLidos     := 0 
Local cRet       := ""
Local cNewMenu   := ""
Local nPosFim, nPos
Local lAtu := .F. 
Local i, aMenuNew := {}

Private cModulo  := ""
Private cFile    := ""

Begin Sequence
   
   
   cModulo := "sigaeic" 

   /*
      Seleciona o arquivo de menu a ser alterado.
   */   
   cFile := cModulo + ".xnu"

   hFile := fOpen(cFile,FO_READWRITE+FO_EXCLUSIVE)
   
   IF fError() <> 0
      MsgStop("Não foi possível abrir o arquivo de menu.","Aviso")
      lRet := .F.
      Break
   Endif
    
   //Verifica o Tamanho total do arquivo
   nSize := fSeek(hFile,0,2)
   
   //Posiciona no Inicio do Arquivo
   FSeek(hFile,0)      
   
   Do While nLidos < nSize
      
      nLidos += LerLinha(hFile,@cLine,nSize)
    
      IF Empty(cLine)
         Loop
      Endif
      
      aAdd(aMenu,Alltrim(cLine)) 
   EndDo
   
   //Fecha arquivo
   FClose(hFile)

   cNewMenu := {}
    
   
   If aScan(aMenu,{|e| Upper('<Title lang="pt">Cadastro WorkFlow</Title>') $ Upper(StrTran(e,CHR(9),""))}) == 0
      nPos := aScan(aMenu,{|e| Upper('<Title lang="pt">Nomeação de Navio</Title>') $ Upper(StrTran(e,CHR(9),""))})-1
      nPosFim   := aScan(aMenu,{|e| Upper('</MenuItem>') $ Upper(StrTran(e,CHR(9),""))},nPos+1)
      
      cNewMenu :=   TA2+'<MenuItem Status="Enable">'+Chr(13)+Chr(10)+;
                    TAB+'<Title lang="pt">Cadastro WorkFlow</Title>'+Chr(13)+Chr(10)+;
                    TAB+'<Title lang="es">Cadastro WorkFlow</Title>'+Chr(13)+Chr(10)+;
                    TAB+'<Title lang="en">Cadastro WorkFlow</Title>'+Chr(13)+Chr(10)+;
                    TAB+'<Function>EASYCADWORKFLOW</Function>'+Chr(13)+Chr(10)+;
                    TAB+'<Type>1</Type>'+Chr(13)+Chr(10)+;
                    TAB+'<Access>xxxxxxxxxx</Access>'+Chr(13)+Chr(10)+;
                    TAB+'<Module>17</Module>'+Chr(13)+Chr(10)+;
                    TA2+'</MenuItem>'+Chr(13)+Chr(10)
      
      aAdd(aMenu,NIL)
      aIns(aMenu,nPosFim+1)
      aMenu[nPosFim+1] := cNewMenu  
      
      cNewMenu := ""     
      
      lAtu := .T.
   EndIf
   
   
   If !lAtu
      Break
   EndIf
   
  
   hFile2 := FCreate(cFile,0)
      
   //Renomeia o menu antigo
   FRename(cFile, cModulo + "_OLD.XNU")

   For nInc := 1 to Len(aMenu)
      cBuffer += aMenu[nInc] + ENTER
   Next    

   Fwrite(hFile2,cBuffer,Len(cBuffer))  

   fClose(hFile2)         
End Sequence

If Empty(cRet)
   cRet := "Menu do módulo sigaedc atualizado." + ENTER
EndIf

Return cRet 

*----------------------------------------*
Static Function LerLinha(hFile,cVar,nSize)
*----------------------------------------*
Local cBuffer := ""
Local cAux    := ""

Local nBytes  := BLOCK_READ
Local nEndLine:= 0
Local nPos    := 0

Begin Sequence
   
   While (nEndLine := At(CRLF,cAux)) == 0 .And. (nPos:=fSeek(hFile,0,1))<nSize
      IF nBytes > (nSize-nPos)
         nBytes := (nSize-nPos)
      Endif
      cBuffer := Space(nBytes)
      fRead(hFile,@cBuffer,nBytes)
      cAux += cBuffer
   Enddo
   
   IF nPos < nSize
      nVolta := (Len(cAux)+1) - nEndLine
      nVolta -= 2
      fSeek(hFile,-nVolta,1)
      cVar := Substr(cAux,1,nEndLine-1)
   ELSE
      cVar := cAux
   ENDIF
   
End Sequence

Return Len(cVar)+2 // +2 por causa do CRLF

*-----------------------*
Static Function AtuWF2()
*-----------------------*

WF2->(DbSetOrder(1))

// Solicitação de Importação
If !WF2->(DbSeek(xFilial("WF2")+Avkey("SI","WF2_PROC")+AvKey("10001","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "SI"
   WF2->WF2_STATUS:= "10001"
   WF2->WF2_DESCR := "EMAIL ENVIADO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("SI","WF2_PROC")+AvKey("10002","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "SI"
   WF2->WF2_STATUS:= "10002"
   WF2->WF2_DESCR := "EMAIL RESPONDIDO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("SI","WF2_PROC")+AvKey("10003","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "SI"
   WF2->WF2_STATUS:= "10003"
   WF2->WF2_DESCR := "TIME OUT"
   WF2->(MsUnlock())
Endif

Return Nil 

// Purchase Order
If !WF2->(DbSeek(xFilial("WF2")+Avkey("PO","WF2_PROC")+AvKey("10001","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "PO"
   WF2->WF2_STATUS:= "10001"
   WF2->WF2_DESCR := "EMAIL ENVIADO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("PO","WF2_PROC")+AvKey("10002","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "PO"
   WF2->WF2_STATUS:= "10002"
   WF2->WF2_DESCR := "EMAIL RESPONDIDO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("PO","WF2_PROC")+AvKey("10003","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "PO"
   WF2->WF2_STATUS:= "10003"
   WF2->WF2_DESCR := "TIME OUT"
   WF2->(MsUnlock())
Endif

// Preparação de LI
If !WF2->(DbSeek(xFilial("WF2")+Avkey("PLI","WF2_PROC")+AvKey("10001","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "PLI"
   WF2->WF2_STATUS:= "10001"
   WF2->WF2_DESCR := "EMAIL ENVIADO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("PLI","WF2_PROC")+AvKey("10002","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "PLI"
   WF2->WF2_STATUS:= "10002"
   WF2->WF2_DESCR := "EMAIL RESPONDIDO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("PLI","WF2_PROC")+AvKey("10003","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "PLI"
   WF2->WF2_STATUS:= "10003"
   WF2->WF2_DESCR := "TIME OUT"
   WF2->(MsUnlock())
Endif

// Embarque
If !WF2->(DbSeek(xFilial("WF2")+Avkey("EMB","WF2_PROC")+AvKey("10001","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "EMB"
   WF2->WF2_STATUS:= "10001"
   WF2->WF2_DESCR := "EMAIL ENVIADO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("EMB","WF2_PROC")+AvKey("10002","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "EMB"
   WF2->WF2_STATUS:= "10002"
   WF2->WF2_DESCR := "EMAIL RESPONDIDO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("EMB","WF2_PROC")+AvKey("10003","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "EMB"
   WF2->WF2_STATUS:= "10003"
   WF2->WF2_DESCR := "TIME OUT"
   WF2->(MsUnlock())
Endif

// Desembaraço 
If !WF2->(DbSeek(xFilial("WF2")+Avkey("DES","WF2_PROC")+AvKey("10001","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "DES"
   WF2->WF2_STATUS:= "10001"
   WF2->WF2_DESCR := "EMAIL ENVIADO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("DES","WF2_PROC")+AvKey("10002","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "DES"
   WF2->WF2_STATUS:= "10002"
   WF2->WF2_DESCR := "EMAIL RESPONDIDO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("DES","WF2_PROC")+AvKey("10003","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "DES"
   WF2->WF2_STATUS:= "10003"
   WF2->WF2_DESCR := "TIME OUT"
   WF2->(MsUnlock())
Endif

// Previsão de Desembarque
If !WF2->(DbSeek(xFilial("WF2")+Avkey("PRV","WF2_PROC")+AvKey("10001","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "PRV"
   WF2->WF2_STATUS:= "10001"
   WF2->WF2_DESCR := "EMAIL ENVIADO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("PRV","WF2_PROC")+AvKey("10002","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "EPRV"
   WF2->WF2_STATUS:= "10002"
   WF2->WF2_DESCR := "EMAIL RESPONDIDO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("PRV","WF2_PROC")+AvKey("10003","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "PRV"
   WF2->WF2_STATUS:= "10003"
   WF2->WF2_DESCR := "TIME OUT"
   WF2->(MsUnlock())
Endif

// Nota Fiscal
If !WF2->(DbSeek(xFilial("WF2")+Avkey("NF","WF2_PROC")+AvKey("10001","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "NF"
   WF2->WF2_STATUS:= "10001"
   WF2->WF2_DESCR := "EMAIL ENVIADO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("NF","WF2_PROC")+AvKey("10002","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "NF"
   WF2->WF2_STATUS:= "10002"
   WF2->WF2_DESCR := "EMAIL RESPONDIDO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("NF","WF2_PROC")+AvKey("10003","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "NF"
   WF2->WF2_STATUS:= "10003"
   WF2->WF2_DESCR := "TIME OUT"
   WF2->(MsUnlock())
Endif

// Numerario
If !WF2->(DbSeek(xFilial("WF2")+Avkey("NM","WF2_PROC")+AvKey("10001","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "NM"
   WF2->WF2_STATUS:= "10001"
   WF2->WF2_DESCR := "EMAIL ENVIADO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("NM","WF2_PROC")+AvKey("10002","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "NM"
   WF2->WF2_STATUS:= "10002"
   WF2->WF2_DESCR := "EMAIL RESPONDIDO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("NM","WF2_PROC")+AvKey("10003","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "NM"
   WF2->WF2_STATUS:= "10003"
   WF2->WF2_DESCR := "TIME OUT"
   WF2->(MsUnlock())
Endif

// Pedido de Exportação
If !WF2->(DbSeek(xFilial("WF2")+Avkey("CR","WF2_PROC")+AvKey("10001","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "CR"
   WF2->WF2_STATUS:= "10001"
   WF2->WF2_DESCR := "EMAIL ENVIADO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("CR","WF2_PROC")+AvKey("10002","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "CR"
   WF2->WF2_STATUS:= "10002"
   WF2->WF2_DESCR := "EMAIL RESPONDIDO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("CR","WF2_PROC")+AvKey("10003","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "CR"
   WF2->WF2_STATUS:= "10003"
   WF2->WF2_DESCR := "TIME OUT"
   WF2->(MsUnlock())
Endif

// Liberação de Crédito
If !WF2->(DbSeek(xFilial("WF2")+Avkey("LC","WF2_PROC")+AvKey("10001","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "LC"
   WF2->WF2_STATUS:= "10001"
   WF2->WF2_DESCR := "EMAIL ENVIADO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("LC","WF2_PROC")+AvKey("10002","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "LC"
   WF2->WF2_STATUS:= "10002"
   WF2->WF2_DESCR := "EMAIL RESPONDIDO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("LC","WF2_PROC")+AvKey("10003","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "LC"
   WF2->WF2_STATUS:= "10003"
   WF2->WF2_DESCR := "TIME OUT"
   WF2->(MsUnlock())
Endif

// Embarque
If !WF2->(DbSeek(xFilial("WF2")+Avkey("EM","WF2_PROC")+AvKey("10001","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "EM"
   WF2->WF2_STATUS:= "10001"
   WF2->WF2_DESCR := "EMAIL ENVIADO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("EM","WF2_PROC")+AvKey("10002","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "EM"
   WF2->WF2_STATUS:= "10002"
   WF2->WF2_DESCR := "EMAIL RESPONDIDO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("EM","WF2_PROC")+AvKey("10003","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "EM"
   WF2->WF2_STATUS:= "10003"
   WF2->WF2_DESCR := "TIME OUT"
   WF2->(MsUnlock())
Endif

// Liberação para Siscomex
If !WF2->(DbSeek(xFilial("WF2")+Avkey("LB","WF2_PROC")+AvKey("10001","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "LB"
   WF2->WF2_STATUS:= "10001"
   WF2->WF2_DESCR := "EMAIL ENVIADO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("LB","WF2_PROC")+AvKey("10002","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "LB"
   WF2->WF2_STATUS:= "10002"
   WF2->WF2_DESCR := "EMAIL RESPONDIDO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("LB","WF2_PROC")+AvKey("10003","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "LB"
   WF2->WF2_STATUS:= "10003"
   WF2->WF2_DESCR := "TIME OUT"
   WF2->(MsUnlock())
Endif

// Numerario
If !WF2->(DbSeek(xFilial("WF2")+Avkey("NR","WF2_PROC")+AvKey("10001","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "NR"
   WF2->WF2_STATUS:= "10001"
   WF2->WF2_DESCR := "EMAIL ENVIADO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("NR","WF2_PROC")+AvKey("10002","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "NR"
   WF2->WF2_STATUS:= "10002"
   WF2->WF2_DESCR := "EMAIL RESPONDIDO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("NR","WF2_PROC")+AvKey("10003","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "NR"
   WF2->WF2_STATUS:= "10003"
   WF2->WF2_DESCR := "TIME OUT"
   WF2->(MsUnlock())
Endif

// Aprovação de Preço
If !WF2->(DbSeek(xFilial("WF2")+Avkey("PRECO","WF2_PROC")+AvKey("10001","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "PRECO"
   WF2->WF2_STATUS:= "10001"
   WF2->WF2_DESCR := "EMAIL ENVIADO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("PRECO","WF2_PROC")+AvKey("10002","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "PRECO"
   WF2->WF2_STATUS:= "10002"
   WF2->WF2_DESCR := "EMAIL RESPONDIDO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("PRECO","WF2_PROC")+AvKey("10003","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "PRECO"
   WF2->WF2_STATUS:= "10003"
   WF2->WF2_DESCR := "TIME OUT"
   WF2->(MsUnlock())
Endif

// Atraso em parcela de Câmbio
If !WF2->(DbSeek(xFilial("WF2")+Avkey("CB","WF2_PROC")+AvKey("10001","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "CB"
   WF2->WF2_STATUS:= "10001"
   WF2->WF2_DESCR := "EMAIL ENVIADO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("CB","WF2_PROC")+AvKey("10002","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "CB"
   WF2->WF2_STATUS:= "10002"
   WF2->WF2_DESCR := "EMAIL RESPONDIDO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("CB","WF2_PROC")+AvKey("10003","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "CB"
   WF2->WF2_STATUS:= "10003"
   WF2->WF2_DESCR := "TIME OUT"
   WF2->(MsUnlock())
Endif

// Liquidação de Câmbio
If !WF2->(DbSeek(xFilial("WF2")+Avkey("LQ","WF2_PROC")+AvKey("10001","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "LQ"
   WF2->WF2_STATUS:= "10001"
   WF2->WF2_DESCR := "EMAIL ENVIADO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("LQ","WF2_PROC")+AvKey("10002","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "LQ"
   WF2->WF2_STATUS:= "10002"
   WF2->WF2_DESCR := "EMAIL RESPONDIDO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("LQ","WF2_PROC")+AvKey("10003","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "LQ"
   WF2->WF2_STATUS:= "10003"
   WF2->WF2_DESCR := "TIME OUT"
   WF2->(MsUnlock())
Endif

// Atraso em parcela de Câmbio
If !WF2->(DbSeek(xFilial("WF2")+Avkey("CA","WF2_PROC")+AvKey("10001","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "CA"
   WF2->WF2_STATUS:= "10001"
   WF2->WF2_DESCR := "EMAIL ENVIADO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("CA","WF2_PROC")+AvKey("10002","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "CA"
   WF2->WF2_STATUS:= "10002"
   WF2->WF2_DESCR := "EMAIL RESPONDIDO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("CA","WF2_PROC")+AvKey("10003","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "CA"
   WF2->WF2_STATUS:= "10003"
   WF2->WF2_DESCR := "TIME OUT"
   WF2->(MsUnlock())
Endif

// Liquidação de Câmbio
If !WF2->(DbSeek(xFilial("WF2")+Avkey("LI","WF2_PROC")+AvKey("10001","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "LI"
   WF2->WF2_STATUS:= "10001"
   WF2->WF2_DESCR := "EMAIL ENVIADO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("LI","WF2_PROC")+AvKey("10002","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "LI"
   WF2->WF2_STATUS:= "10002"
   WF2->WF2_DESCR := "EMAIL RESPONDIDO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("LI","WF2_PROC")+AvKey("10003","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "LI"
   WF2->WF2_STATUS:= "10003"
   WF2->WF2_DESCR := "TIME OUT"
   WF2->(MsUnlock())
Endif

// Liberação de Crédito
If !WF2->(DbSeek(xFilial("WF2")+Avkey("PEDIDO","WF2_PROC")+AvKey("10001","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "PEDIDO"
   WF2->WF2_STATUS:= "10001"
   WF2->WF2_DESCR := "EMAIL ENVIADO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("PEDIDO","WF2_PROC")+AvKey("10002","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "PEDIDO"
   WF2->WF2_STATUS:= "10002"
   WF2->WF2_DESCR := "EMAIL RESPONDIDO"
   WF2->(MsUnlock())
Endif 

If !WF2->(DbSeek(xFilial("WF2")+Avkey("PEDIDO","WF2_PROC")+AvKey("10003","WF2_STATUS")))
   Reclock("WF2",.T.)
   WF2->WF2_FILIAL:= xFilial("WF2")
   WF2->WF2_PROC  := "PEDIDO"
   WF2->WF2_STATUS:= "10003"
   WF2->WF2_DESCR := "TIME OUT"
   WF2->(MsUnlock())
Endif

Return Nil 

//Atualiza tabela EJ7 de Cadastro de WorkFlows, com WorkFlow de Liberacão de Crédito no Pedido de Exportacão
*-----------------------*
Static Function AtuEJ7()
*-----------------------*

// Purchase Order
If !EJ7->(DbSeek(xFilial("EJ7")+Avkey("PO","EJ7_COD")))
   Reclock("EJ7",.T.)
   
   EJ7->EJ7_FILIAL := xFilial("EJ7")
   EJ7->EJ7_COD    := "PO"
   EJ7->EJ7_DESC   := "PURCHASE ORDER"
   EJ7->EJ7_ATIVO  := "1"
   EJ7->EJ7_HTML   := "H_EASYWFPO"
   EJ7->EJ7_HTMLI  := "H_EASYWFLINK"
   EJ7->EJ7_HTMAN  := "H_EASYWFANEXO" 
   EJ7->EJ7_DEST   := ""
   EJ7->EJ7_COPIA  := ""
   EJ7->EJ7_COPOC  := ""
   EJ7->EJ7_ASSUNT := "WorkFlow - Purchase Order"
   EJ7->EJ7_TIMEOU := 0
   EJ7->EJ7_TIMEHR := 0
   EJ7->EJ7_TIMEMI := 0
   EJ7->EJ7_FUNCRE := ""
   EJ7->EJ7_FUNCEN := "EICWFPOENV"
   EJ7->EJ7_TIPO   := "1"
   EJ7->EJ7_FUNCVA := "EICWFPOVAR"
   EJ7->EJ7_TIPORE := "1"
   EJ7->EJ7_TIPSRV := "1"
   EJ7->EJ7_OPCENV := "1"

   EJ7->(MsUnlock())
Endif

// Solicitação de Importação
If !EJ7->(DbSeek(xFilial("EJ7")+Avkey("SI","EJ7_COD")))
   Reclock("EJ7",.T.)
   
   EJ7->EJ7_FILIAL := xFilial("EJ7")
   EJ7->EJ7_COD    := "SI"
   EJ7->EJ7_DESC   := "SOLICITAÇÃO DE IMPORTAÇÃO"
   EJ7->EJ7_HTML   := "H_EASYWFSI"
   EJ7->EJ7_HTMLI  := "H_EASYWFLINK"
   EJ7->EJ7_HTMAN  := "H_EASYWFANEXO" 
   EJ7->EJ7_DEST   := ""
   EJ7->EJ7_COPIA  := ""
   EJ7->EJ7_COPOC  := ""
   EJ7->EJ7_ASSUNT := "WorkFlow - Solicitação de Importação"
   EJ7->EJ7_TIMEOU := 0
   EJ7->EJ7_TIMEHR := 0
   EJ7->EJ7_TIMEMI := 0
   EJ7->EJ7_FUNCRE := ""
   EJ7->EJ7_FUNCEN := "EICWFSIENV"
   EJ7->EJ7_TIPO   := "1"
   EJ7->EJ7_FUNCVA := "EICWFSIVAR"
   EJ7->EJ7_TIPORE := "1"
   EJ7->EJ7_TIPSRV := "1"

   EJ7->(MsUnlock())
Endif

// Preparação de LI
If !EJ7->(DbSeek(xFilial("EJ7")+Avkey("PLI","EJ7_COD")))
   Reclock("EJ7",.T.)
   
   EJ7->EJ7_FILIAL := xFilial("EJ7")
   EJ7->EJ7_COD    := "PLI"
   EJ7->EJ7_DESC   := "PREPARAÇÃO DE LICENÇA DE IMPORTAÇÃO"
   EJ7->EJ7_HTML   := "H_EASYWFPLI"
   EJ7->EJ7_HTMLI  := "H_EASYWFLINK"
   EJ7->EJ7_HTMAN  := "H_EASYWFANEXO" 
   EJ7->EJ7_DEST   := ""
   EJ7->EJ7_COPIA  := ""
   EJ7->EJ7_COPOC  := ""
   EJ7->EJ7_ASSUNT := "WorkFlow - Preparação de Licença de Importação"
   EJ7->EJ7_TIMEOU := 0
   EJ7->EJ7_TIMEHR := 0
   EJ7->EJ7_TIMEMI := 0
   EJ7->EJ7_FUNCRE := ""
   EJ7->EJ7_FUNCEN := "EICWFLIENV"
   EJ7->EJ7_TIPO   := "1"
   EJ7->EJ7_FUNCVA := "EICWFLIVAR"
   EJ7->EJ7_TIPORE := "1"
   EJ7->EJ7_TIPSRV := "1"

   EJ7->(MsUnlock())
Endif

// Embarque
If !EJ7->(DbSeek(xFilial("EJ7")+Avkey("EMB","EJ7_COD")))
   Reclock("EJ7",.T.)
   
   EJ7->EJ7_FILIAL := xFilial("EJ7")
   EJ7->EJ7_COD    := "EMB"
   EJ7->EJ7_DESC   := "EMBARQUE"
   EJ7->EJ7_HTML   := "H_EASYWFEMB"
   EJ7->EJ7_HTMLI  := "H_EASYWFLINK"
   EJ7->EJ7_HTMAN  := "H_EASYWFANEXO" 
   EJ7->EJ7_DEST   := ""
   EJ7->EJ7_COPIA  := ""
   EJ7->EJ7_COPOC  := ""
   EJ7->EJ7_ASSUNT := "WorkFlow - Embarque"
   EJ7->EJ7_TIMEOU := 0
   EJ7->EJ7_TIMEHR := 0
   EJ7->EJ7_TIMEMI := 0
   EJ7->EJ7_FUNCRE := ""
   EJ7->EJ7_FUNCEN := "EICWFEBENV"
   EJ7->EJ7_TIPO   := "1"
   EJ7->EJ7_FUNCVA := "EICWFEBVAR"
   EJ7->EJ7_TIPORE := "1"
   EJ7->EJ7_TIPSRV := "1"

   EJ7->(MsUnlock())
Endif

// Desembaraço
If !EJ7->(DbSeek(xFilial("EJ7")+Avkey("DES","EJ7_COD")))
   Reclock("EJ7",.T.)
   
   EJ7->EJ7_FILIAL := xFilial("EJ7")
   EJ7->EJ7_COD    := "DES"
   EJ7->EJ7_DESC   := "ENCERRAMENTO"
   EJ7->EJ7_HTML   := "H_EASYWFDES"
   EJ7->EJ7_HTMLI  := "H_EASYWFLINK"
   EJ7->EJ7_HTMAN  := "H_EASYWFANEXO" 
   EJ7->EJ7_DEST   := ""
   EJ7->EJ7_COPIA  := ""
   EJ7->EJ7_COPOC  := ""
   EJ7->EJ7_ASSUNT := "WorkFlow - Processo encerrado"
   EJ7->EJ7_TIMEOU := 0
   EJ7->EJ7_TIMEHR := 0
   EJ7->EJ7_TIMEMI := 0
   EJ7->EJ7_FUNCRE := ""
   EJ7->EJ7_FUNCEN := "EICWFDSENV"
   EJ7->EJ7_TIPO   := "1"
   EJ7->EJ7_FUNCVA := "EICWFDSVAR"
   EJ7->EJ7_TIPORE := "1"
   EJ7->EJ7_TIPSRV := "1"

   EJ7->(MsUnlock())
Endif

// Previsão de Desembaraço
If !EJ7->(DbSeek(xFilial("EJ7")+Avkey("PRV","EJ7_COD")))
   Reclock("EJ7",.T.)
   
   EJ7->EJ7_FILIAL := xFilial("EJ7")
   EJ7->EJ7_COD    := "PRV"
   EJ7->EJ7_DESC   := "PREVISAO DE ENTREGA"
   EJ7->EJ7_HTML   := "H_EASYWFPRV"
   EJ7->EJ7_HTMLI  := "H_EASYWFLINK"
   EJ7->EJ7_HTMAN  := "H_EASYWFANEXO" 
   EJ7->EJ7_DEST   := ""
   EJ7->EJ7_COPIA  := ""
   EJ7->EJ7_COPOC  := ""
   EJ7->EJ7_ASSUNT := "WorkFlow - Previsão de Entrega"
   EJ7->EJ7_TIMEOU := 0
   EJ7->EJ7_TIMEHR := 0
   EJ7->EJ7_TIMEMI := 0
   EJ7->EJ7_FUNCRE := ""
   EJ7->EJ7_FUNCEN := "EICWFPVENV"
   EJ7->EJ7_TIPO   := "1"
   EJ7->EJ7_FUNCVA := "EICWFPVVAR"
   EJ7->EJ7_TIPORE := "1"
   EJ7->EJ7_TIPSRV := "1"

   EJ7->(MsUnlock())
Endif

// Nota Fiscal
If !EJ7->(DbSeek(xFilial("EJ7")+Avkey("NF","EJ7_COD")))
   Reclock("EJ7",.T.)
   
   EJ7->EJ7_FILIAL := xFilial("EJ7")
   EJ7->EJ7_COD    := "NF"
   EJ7->EJ7_DESC   := "NOTA FISCAL"
   EJ7->EJ7_ATIVO  := "1"
   EJ7->EJ7_HTML   := "H_EASYWFNF"
   EJ7->EJ7_HTMLI  := "H_EASYWFLINK"
   EJ7->EJ7_HTMAN  := "H_EASYWFANEXO" 
   EJ7->EJ7_DEST   := ""
   EJ7->EJ7_COPIA  := ""
   EJ7->EJ7_COPOC  := ""
   EJ7->EJ7_ASSUNT := "WorkFlow - Nota Fiscal"
   EJ7->EJ7_TIMEOU := 0
   EJ7->EJ7_TIMEHR := 0
   EJ7->EJ7_TIMEMI := 0
   EJ7->EJ7_FUNCRE := ""
   EJ7->EJ7_FUNCEN := "EICWFNFENV"
   EJ7->EJ7_TIPO   := "1"
   EJ7->EJ7_FUNCVA := "EICWFNFVAR"
   EJ7->EJ7_TIPORE := "1"
   EJ7->EJ7_TIPSRV := "1"
   EJ7->EJ7_OPCENV := "1"

   EJ7->(MsUnlock())
Endif

// Numerario
If !EJ7->(DbSeek(xFilial("EJ7")+Avkey("NM","EJ7_COD")))
   Reclock("EJ7",.T.)
   
   EJ7->EJ7_FILIAL := xFilial("EJ7")
   EJ7->EJ7_COD    := "NM"
   EJ7->EJ7_DESC   := "ADIANTAMENTO NUMERARIO"
   EJ7->EJ7_ATIVO  := "1"
   EJ7->EJ7_HTML   := "H_EASYWFNM"
   EJ7->EJ7_HTMLI  := "H_EASYWFLINK"
   EJ7->EJ7_HTMAN  := "H_EASYWFANEXO" 
   EJ7->EJ7_DEST   := ""
   EJ7->EJ7_COPIA  := ""
   EJ7->EJ7_COPOC  := ""
   EJ7->EJ7_ASSUNT := "WorkFlow - Numerario"
   EJ7->EJ7_TIMEOU := 0
   EJ7->EJ7_TIMEHR := 0
   EJ7->EJ7_TIMEMI := 0
   EJ7->EJ7_FUNCRE := ""
   EJ7->EJ7_FUNCEN := "EICWFNMENV"
   EJ7->EJ7_TIPO   := "1"
   EJ7->EJ7_FUNCVA := "EICWFNMVAR"
   EJ7->EJ7_TIPORE := "1"
   EJ7->EJ7_TIPSRV := "1"
   EJ7->EJ7_OPCENV := "1"

   EJ7->(MsUnlock())
Endif

// Pedido de Exportação
If !EJ7->(DbSeek(xFilial("EJ7")+Avkey("CR","EJ7_COD")))
   Reclock("EJ7",.T.)
   
   EJ7->EJ7_FILIAL := xFilial("EJ7")
   EJ7->EJ7_COD    := "CR"
   EJ7->EJ7_DESC   := "LIBERACAO DE CREDITO"
   EJ7->EJ7_ATIVO  := "1"
   EJ7->EJ7_HTML   := "H_EASYWFCR"
   EJ7->EJ7_HTMLI  := "H_EASYWFLINK"
   EJ7->EJ7_HTMAN  := "H_EASYWFANEXO" 
   EJ7->EJ7_DEST   := ""
   EJ7->EJ7_COPIA  := ""
   EJ7->EJ7_COPOC  := ""
   EJ7->EJ7_ASSUNT := "WorkFlow - Liberação de Crédito"
   EJ7->EJ7_TIMEOU := 0
   EJ7->EJ7_TIMEHR := 0
   EJ7->EJ7_TIMEMI := 0
   EJ7->EJ7_FUNCRE := ""
   EJ7->EJ7_FUNCEN := "EECWFCRENV"
   EJ7->EJ7_TIPO   := "1"
   EJ7->EJ7_FUNCVA := "EECWFCRVAR"
   EJ7->EJ7_TIPORE := "1"
   EJ7->EJ7_TIPSRV := "1"
   EJ7->EJ7_OPCENV := "1"

   EJ7->(MsUnlock())
Endif

// Liberação de Crédito
If !EJ7->(DbSeek(xFilial("EJ7")+Avkey("LC","EJ7_COD")))
   Reclock("EJ7",.T.)
   
   EJ7->EJ7_FILIAL := xFilial("EJ7")
   EJ7->EJ7_COD    := "LC"
   EJ7->EJ7_DESC   := "CARTA DE CREDITO"
   EJ7->EJ7_ATIVO  := "1"
   EJ7->EJ7_HTML   := "H_EASYWFLC"
   EJ7->EJ7_HTMLI  := "H_EASYWFLINK"
   EJ7->EJ7_HTMAN  := "H_EASYWFANEXO" 
   EJ7->EJ7_DEST   := ""
   EJ7->EJ7_COPIA  := ""
   EJ7->EJ7_COPOC  := ""
   EJ7->EJ7_ASSUNT := "WorkFlow - Carta de Crédito"
   EJ7->EJ7_TIMEOU := 0
   EJ7->EJ7_TIMEHR := 0
   EJ7->EJ7_TIMEMI := 0
   EJ7->EJ7_FUNCRE := ""
   EJ7->EJ7_FUNCEN := "EECWFLCENV"
   EJ7->EJ7_TIPO   := "1"
   EJ7->EJ7_FUNCVA := "EECWFLCVAR"
   EJ7->EJ7_TIPORE := "1"
   EJ7->EJ7_TIPSRV := "1"
   EJ7->EJ7_OPCENV := "1"

   EJ7->(MsUnlock())
Endif

// Embarque
If !EJ7->(DbSeek(xFilial("EJ7")+Avkey("EM","EJ7_COD")))
   Reclock("EJ7",.T.)
   
   EJ7->EJ7_FILIAL := xFilial("EJ7")
   EJ7->EJ7_COD    := "EM"
   EJ7->EJ7_DESC   := "EMBARQUE"
   EJ7->EJ7_ATIVO  := "1"
   EJ7->EJ7_HTML   := "H_EASYWFEC"
   EJ7->EJ7_HTMLI  := "H_EASYWFLINK"
   EJ7->EJ7_HTMAN  := "H_EASYWFANEXO" 
   EJ7->EJ7_DEST   := ""
   EJ7->EJ7_COPIA  := ""
   EJ7->EJ7_COPOC  := ""
   EJ7->EJ7_ASSUNT := "WorkFlow - Embarque"
   EJ7->EJ7_TIMEOU := 0
   EJ7->EJ7_TIMEHR := 0
   EJ7->EJ7_TIMEMI := 0
   EJ7->EJ7_FUNCRE := ""
   EJ7->EJ7_FUNCEN := "EECWFEMENV"
   EJ7->EJ7_TIPO   := "1"
   EJ7->EJ7_FUNCVA := "EECWFEMVAR"
   EJ7->EJ7_TIPORE := "1"
   EJ7->EJ7_TIPSRV := "1"
   EJ7->EJ7_OPCENV := "1"

   EJ7->(MsUnlock())
Endif

// Liberação para Siscomex
If !EJ7->(DbSeek(xFilial("EJ7")+Avkey("LB","EJ7_COD")))
   Reclock("EJ7",.T.)
   
   EJ7->EJ7_FILIAL := xFilial("EJ7")
   EJ7->EJ7_COD    := "LB"
   EJ7->EJ7_DESC   := "LIBERACAO PARA SISCOMEX"
   EJ7->EJ7_ATIVO  := "1"
   EJ7->EJ7_HTML   := "H_EASYWFLB"
   EJ7->EJ7_HTMLI  := "H_EASYWFLINK"
   EJ7->EJ7_HTMAN  := "H_EASYWFANEXO" 
   EJ7->EJ7_DEST   := ""
   EJ7->EJ7_COPIA  := ""
   EJ7->EJ7_COPOC  := ""
   EJ7->EJ7_ASSUNT := "WorkFlow - Liberacao para Siscomex"
   EJ7->EJ7_TIMEOU := 0
   EJ7->EJ7_TIMEHR := 0
   EJ7->EJ7_TIMEMI := 0
   EJ7->EJ7_FUNCRE := ""
   EJ7->EJ7_FUNCEN := "EECWFLBENV"
   EJ7->EJ7_TIPO   := "1"
   EJ7->EJ7_FUNCVA := "EECWFLBVAR"
   EJ7->EJ7_TIPORE := "1"
   EJ7->EJ7_TIPSRV := "1"
   EJ7->EJ7_OPCENV := "1"

   EJ7->(MsUnlock())
Endif

// Numerario
If !EJ7->(DbSeek(xFilial("EJ7")+Avkey("NR","EJ7_COD")))
   Reclock("EJ7",.T.)
   
   EJ7->EJ7_FILIAL := xFilial("EJ7")
   EJ7->EJ7_COD    := "NR"
   EJ7->EJ7_DESC   := "ADIANTAMENTO NUMERARIO"
   EJ7->EJ7_ATIVO  := "1"
   EJ7->EJ7_HTML   := "H_EASYWFNR"
   EJ7->EJ7_HTMLI  := "H_EASYWFLINK"
   EJ7->EJ7_HTMAN  := "H_EASYWFANEXO" 
   EJ7->EJ7_DEST   := ""
   EJ7->EJ7_COPIA  := ""
   EJ7->EJ7_COPOC  := ""
   EJ7->EJ7_ASSUNT := "WorkFlow - Numerario"
   EJ7->EJ7_TIMEOU := 0
   EJ7->EJ7_TIMEHR := 0
   EJ7->EJ7_TIMEMI := 0
   EJ7->EJ7_FUNCRE := ""
   EJ7->EJ7_FUNCEN := "EECWFNRENV"
   EJ7->EJ7_TIPO   := "1"
   EJ7->EJ7_FUNCVA := "EECWFNRVAR"
   EJ7->EJ7_TIPORE := "1"
   EJ7->EJ7_TIPSRV := "1"
   EJ7->EJ7_OPCENV := "1"

   EJ7->(MsUnlock())
Endif     

// Aprovação de Preço
If !EJ7->(DbSeek(xFilial("EJ7")+Avkey("PRECO","EJ7_COD")))
   Reclock("EJ7",.T.)
   
   EJ7->EJ7_FILIAL := xFilial("EJ7")
   EJ7->EJ7_COD    := "PRECO"
   EJ7->EJ7_DESC   := "APROVACAO DE PRECO"  
   EJ7->EJ7_HTML   := "H_EASYWFAP"
   EJ7->EJ7_HTMLI  := "H_EASYWFLINK"
   EJ7->EJ7_HTMAN  := "H_EASYWFANEXO"
   EJ7->EJ7_DEST   := ""
   EJ7->EJ7_COPIA  := ""
   EJ7->EJ7_COPOC  := ""
   EJ7->EJ7_ASSUNT := "WorkFlow - Aprovação de Preço"  
   EJ7->EJ7_TIMEOU := 0
   EJ7->EJ7_TIMEHR := 0
   EJ7->EJ7_TIMEMI := 0
   EJ7->EJ7_FUNCRE := "EICWFAPRET"
   EJ7->EJ7_FUNCEN := "EICWFAPENV"
   EJ7->EJ7_TIPO   := "1"
   EJ7->EJ7_FUNCVA := "EICWFAPVAR"
   EJ7->EJ7_TIPORE := "1"
   EJ7->EJ7_TIPSRV := "1"
   EJ7->EJ7_ATIVO  := "1"
   EJ7->EJ7_OPCENV := "1"
   EJ7->EJ7_SERVID := ""
   EJ7->EJ7_SCHEDU := ""
   EJ7->EJ7_FASE   := "PRECO"
   EJ7->EJ7_MODULO := "EEC"
   
   EJ7->(MsUnlock())
Endif

// Atraso em Parcela de Câmbio
If !EJ7->(DbSeek(xFilial("EJ7")+Avkey("CB","EJ7_COD")))
   Reclock("EJ7",.T.)
   
   EJ7->EJ7_FILIAL := xFilial("EJ7")
   EJ7->EJ7_COD    := "CB"
   EJ7->EJ7_DESC   := "CAMBIO"  
   EJ7->EJ7_HTML   := "H_EASYWFCB"
   EJ7->EJ7_HTMLI  := "H_EASYWFLINK"
   EJ7->EJ7_HTMAN  := "H_EASYWFANEXO"
   EJ7->EJ7_DEST   := ""
   EJ7->EJ7_COPIA  := ""
   EJ7->EJ7_COPOC  := ""
   EJ7->EJ7_ASSUNT := "WorkFlow - Atraso em Parcela de Câmbio"
   EJ7->EJ7_TIMEOU := 0
   EJ7->EJ7_TIMEHR := 0
   EJ7->EJ7_TIMEMI := 0
   EJ7->EJ7_FUNCRE := "EICWFCBRET"
   EJ7->EJ7_FUNCEN := "EICWFCBENV"
   EJ7->EJ7_TIPO   := "1"
   EJ7->EJ7_FUNCVA := "EICWFCBVAR"
   EJ7->EJ7_TIPORE := "1"
   EJ7->EJ7_TIPSRV := "1"
   EJ7->EJ7_ATIVO  := "1"
   EJ7->EJ7_OPCENV := "1"
   EJ7->EJ7_SERVID := ""
   EJ7->EJ7_SCHEDU := ""
   EJ7->EJ7_FASE   := "CAMBIO"
   EJ7->EJ7_MODULO := "EIC"
   
   EJ7->(MsUnlock())
Endif

// Liquidação de Câmbio
If !EJ7->(DbSeek(xFilial("EJ7")+Avkey("LQ","EJ7_COD")))
   Reclock("EJ7",.T.)
   
   EJ7->EJ7_FILIAL := xFilial("EJ7")
   EJ7->EJ7_COD    := "LQ"
   EJ7->EJ7_DESC   := "LIQUIDACAO DE CAMBIO"  
   EJ7->EJ7_HTML   := "H_EASYWFLQ"
   EJ7->EJ7_HTMLI  := "H_EASYWFLINK"
   EJ7->EJ7_HTMAN  := "H_EASYWFANEXO"
   EJ7->EJ7_DEST   := ""
   EJ7->EJ7_COPIA  := ""
   EJ7->EJ7_COPOC  := ""
   EJ7->EJ7_ASSUNT := "WorkFlow - Liquidação de Câmbio"
   EJ7->EJ7_TIMEOU := 0
   EJ7->EJ7_TIMEHR := 0
   EJ7->EJ7_TIMEMI := 0
   EJ7->EJ7_FUNCRE := "EICWFLQRET"
   EJ7->EJ7_FUNCEN := "EICWFLQENV"
   EJ7->EJ7_TIPO   := "1"
   EJ7->EJ7_FUNCVA := "EICWFLQVAR"
   EJ7->EJ7_TIPORE := "1"
   EJ7->EJ7_TIPSRV := "1"
   EJ7->EJ7_ATIVO  := "1"
   EJ7->EJ7_OPCENV := "1"
   EJ7->EJ7_SERVID := ""
   EJ7->EJ7_SCHEDU := ""
   EJ7->EJ7_FASE   := "CAMBIO"
   EJ7->EJ7_MODULO := "EIC"
   
   EJ7->(MsUnlock())
Endif

// Atraso em Parcela de Câmbio
If !EJ7->(DbSeek(xFilial("EJ7")+Avkey("CA","EJ7_COD")))
   Reclock("EJ7",.T.)
   
   EJ7->EJ7_FILIAL := xFilial("EJ7")
   EJ7->EJ7_COD    := "CA"
   EJ7->EJ7_DESC   := "CAMBIO"  
   EJ7->EJ7_HTML   := "H_EASYWFCA"
   EJ7->EJ7_HTMLI  := "H_EASYWFLINK"
   EJ7->EJ7_HTMAN  := "H_EASYWFANEXO"
   EJ7->EJ7_DEST   := ""
   EJ7->EJ7_COPIA  := ""
   EJ7->EJ7_COPOC  := ""
   EJ7->EJ7_ASSUNT := "WorkFlow - Atraso em Parcela de Câmbio"
   EJ7->EJ7_TIMEOU := 0
   EJ7->EJ7_TIMEHR := 0
   EJ7->EJ7_TIMEMI := 0
   EJ7->EJ7_FUNCRE := "EECWFCARET"
   EJ7->EJ7_FUNCEN := "EECWFCAENV"
   EJ7->EJ7_TIPO   := "1"
   EJ7->EJ7_FUNCVA := "EECWFCAVAR"
   EJ7->EJ7_TIPORE := "1"
   EJ7->EJ7_TIPSRV := "1"
   EJ7->EJ7_ATIVO  := "1"
   EJ7->EJ7_OPCENV := "1"
   EJ7->EJ7_SERVID := ""
   EJ7->EJ7_SCHEDU := ""
   EJ7->EJ7_FASE   := "CAMBIO"
   EJ7->EJ7_MODULO := "EEC"
   
   EJ7->(MsUnlock())
Endif

// Liquidação de Câmbio
If !EJ7->(DbSeek(xFilial("EJ7")+Avkey("LI","EJ7_COD")))
   Reclock("EJ7",.T.)
   
   EJ7->EJ7_FILIAL := xFilial("EJ7")
   EJ7->EJ7_COD    := "LI"
   EJ7->EJ7_DESC   := "LIQUIDACAO DE CAMBIO"  
   EJ7->EJ7_HTML   := "H_EASYWFLD"
   EJ7->EJ7_HTMLI  := "H_EASYWFLINK"
   EJ7->EJ7_HTMAN  := "H_EASYWFANEXO"
   EJ7->EJ7_DEST   := ""
   EJ7->EJ7_COPIA  := ""
   EJ7->EJ7_COPOC  := ""
   EJ7->EJ7_ASSUNT := "WorkFlow - Liquidação de Câmbio"
   EJ7->EJ7_TIMEOU := 0
   EJ7->EJ7_TIMEHR := 0
   EJ7->EJ7_TIMEMI := 0
   EJ7->EJ7_FUNCRE := "EECWFLIRET"
   EJ7->EJ7_FUNCEN := "EECWFLIENV"
   EJ7->EJ7_TIPO   := "1"
   EJ7->EJ7_FUNCVA := "EECWFLIVAR"
   EJ7->EJ7_TIPORE := "1"
   EJ7->EJ7_TIPSRV := "1"
   EJ7->EJ7_ATIVO  := "1"
   EJ7->EJ7_OPCENV := "1"
   EJ7->EJ7_SERVID := ""
   EJ7->EJ7_SCHEDU := ""
   EJ7->EJ7_FASE   := "CAMBIO"
   EJ7->EJ7_MODULO := "EEC"
   
   EJ7->(MsUnlock())
Endif

//Liberação de Crédito
If !EJ7->(DbSeek(xFilial("EJ7")+Avkey("PEDIDO","EJ7_COD")))
   Reclock("EJ7",.T.)
   
   EJ7->EJ7_FILIAL:= xFilial("EJ7")
   EJ7->EJ7_COD:= "PEDIDO"
   EJ7->EJ7_DESC:= "PEDIDO DE EXPORTACAO"
   EJ7->EJ7_HTML:= "H_EASYWFPE"
   EJ7->EJ7_HTMLI:= "H_WFPELINK"
   EJ7->EJ7_HTMAN:= "H_WFPEANEXO"
   EJ7->EJ7_DEST:= ""
   EJ7->EJ7_COPIA:= ""
   EJ7->EJ7_COPOC:= ""
   EJ7->EJ7_ASSUNT:= "WorkFlow- Pedido de Exportacao"
   EJ7->EJ7_TIMEOU:= 0
   EJ7->EJ7_TIMEHR:= 0
   EJ7->EJ7_TIMEMI:= 0
   EJ7->EJ7_FUNCRE:= "EECWFPERET"
   EJ7->EJ7_FUNCEN:= "EECWFPEENV"
   EJ7->EJ7_TIPO:= "1"
   EJ7->EJ7_FUNCVA:= "EECWFPEVAR"
   EJ7->EJ7_TIPORE:= "1"
   EJ7->EJ7_TIPSRV:= "1"

   EJ7->(MsUnlock())
Endif

Return Nil

