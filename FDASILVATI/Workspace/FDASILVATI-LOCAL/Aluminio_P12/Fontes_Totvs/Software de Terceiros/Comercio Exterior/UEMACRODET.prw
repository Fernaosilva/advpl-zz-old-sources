/*
Funcao      : UEMACRODET
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários criando campos para serem usados no tratamento de descrição na rotina de embarque
Autor       : Clayton Reis Fernandes
Data/Hora   : 28/01/2011 - 11:28
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UEMACRODET(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o|UEMACRODET(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo    := " Criação de descrições via macro na rotina de Embarque "
   oUpd:cDescricao := "Este Update implementa uma melhoria na rotina de Embarque (EECAE100) com a criação do botão Descrição dos Itens, permitindo a edição via macro dos campos 'Desc. Gen. Pr.' (EEC_GENERI), 'Observação' (EEC_OBS), 'Obs. Doctos' (EEC_OBSPED) com conteúdo de qualquer outro campo ou alguma informação que o usuário desejar cadastrar no embarque."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UEMACRODET(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*-------------------------*
Local cPath := ""
Local cNome := ""
Local cModo := ""

   dbSelectArea("SX2")
   SX2->(DbSetOrder(1))  
   MsSeek("SA1") //Seleciona a tabela que eh padrao do sistema para pegar algumas informacoes
   cPath := SX2->X2_PATH
   cNome := Substr(SX2->X2_ARQUIVO,4,5)
   cModo := SX2->X2_MODO

   //           "X2_CHAVE","X2_PATH","X2_ARQUIVO"       ,"X2_NOME"       ,"X2_NOMESPA"    ,"X2_NOMEENG"    ,"X2_ROTINA" ,"X2_MODO","X2_MODOUN","X2_MODOEMP" ,"X2_DELET" ,"X2_TTS" ,"X2_UNICO"                                       ,"X2_PYME" ,"X2_MODULO","X2_Display"
   Aadd(o:aSX2,{"EWX"     ,cPath    ,"EWX"+cNome        ,"Macros"        ,"Macros"        ,"Macros"        ,""          ,"E"      ,""         ,""           ,0          ,""       ,"EWX_FILIAL + EWX_ALIAS + EWX_CAMPO + EWX_CHAVE" ,"S"       , 28        ,""          })     
     
   //             "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"       ,"X3_DESCRIC"                ,"X3_DESCSPA"               ,"X3_DESCENG"               ,"X3_PICTURE" ,"X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO"                                ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
     Aadd(o:aSX3,{"EWX"        ,"01"       ,"EWX_FILIAL" ,"C"       ,2            ,0            ,"Filial"        ,"Filial"        ,"Filial"          , "Filial"                   ,"Filial"                   ,"Filial"                   , ""          ,""          ,NAO_USADO   ,""                                          ,""      ,0          ,TAM+DEC         ,""         ,""           ,"U"         ,"N"         ,"A"         ,"R"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,""         ,            ,           ,           ,"N"         ,"N"        ,         })
     Aadd(o:aSX3,{"EWX"        ,"02"       ,"EWX_ALIAS"  ,"C"       ,3            ,0            ,"Alias"         ,"Alias"         ,"Alias"           , "Alias"                    ,"Alias"                    ,"Alias"                    , ""          ,""          ,NAO_USADO   ,""                                          ,""      ,0          ,TAM+DEC         ,""         ,""           ,"U"         ,"N"         ,"A"         ,"R"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,""         ,            ,           ,           ,"N"         ,"N"        ,         })
     Aadd(o:aSX3,{"EWX"        ,"03"       ,"EWX_CAMPO"  ,"C"       ,10           ,0            ,"Campo"         ,"Campo"         ,"Campo"           , "Campo"                    ,"Campo"                    ,"Campo"                    , ""          ,""          ,NAO_USADO   ,""                                          ,""      ,0          ,TAM+DEC         ,""         ,""           ,"U"         ,"N"         ,"A"         ,"R"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,""         ,            ,           ,           ,"N"         ,"N"        ,         })
     Aadd(o:aSX3,{"EWX"        ,"04"       ,"EWX_CHAVE"  ,"C"       ,100          ,0            ,"Chave"         ,"Chave"         ,"Chave"           , "Chave"                    ,"Chave"                    ,"Chave"                    , ""          ,""          ,NAO_USADO   ,""                                          ,""      ,0          ,TAM+DEC         ,""         ,""           ,"U"         ,"N"         ,"A"         ,"R"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,""         ,            ,           ,           ,"N"         ,"N"        ,         })
     Aadd(o:aSX3,{"EWX"        ,"05"       ,"EWX_COD_MA" ,"C"       ,6            ,0            ,"Codigo Macro"  ,"Codigo Macro"  ,"Codigo Macro"    , "Codigo Macro"             ,"Codigo Macro"             ,"Codigo Macro"             , ""          ,""          ,NAO_USADO   ,""                                          ,""      ,0          ,TAM+DEC         ,""         ,""           ,"U"         ,"N"         ,"A"         ,"R"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,""         ,            ,           ,           ,"N"         ,"N"        ,         })
     Aadd(o:aSX3,{"EWX"        ,"06"       ,"EWX_MACRO"  ,"M"       ,60           ,0            ,"Macro"         ,"Macro"         ,"Macro"           , "Macro"                    ,"Macro"                    ,"Macro"                    , ""          ,""          ,NAO_USADO   ,""                                          ,""      ,0          ,TAM+DEC         ,""         ,""           ,"U"         ,"N"         ,"V"         ,"V"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,""          ,""         ,            ,           ,           ,"N"         ,"N"        ,         })
     


//             "INDICE" ,"ORDEM" ,"CHAVE"                                           ,"DESCRICAO"      ,"DESCSPA"        ,"DESCENG"        ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ" 
   Aadd(o:aSIX,{"EWX"   ,"1"     ,"EWX_FILIAL + EWX_ALIAS + EWX_CAMPO + EWX_CHAVE"  ,"Alias + Campo + Chave"          ,"Alias + Campo + Chave"          ,"Alias + Campo + Chave"          ,"U"      ,""   ,""         ,""        })
   
   
   

     
                                                                                                                                                                                                                                                                                                     
Return NIL