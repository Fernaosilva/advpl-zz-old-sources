#Include 'Protheus.ch'
/*
Funcao      : UETPRDT9
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 28/05/2014 :: 15:08
*/
*----------------------*
User Function UETPRDT9(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UETPRDT9(o)}} }
   oUpd:cTitulo     := "Criação dos campos EEC_INFGER e EEC_VMINGE"
   oUpd:cDescricao  := "Criação dos campos 'Inf. Gerais' (EEC_INFGER) e 'Inf. Gerais' (EEC_VMINGE) na rotina de Embarque "+;
                       "para que o usuário tenha acesso rápido às informações do processo de exportação como: SD "+;
                       "(Solicitação de Despacho), DDE (Declaração de Despacho de Exportação) e RE (Registro de Exportação)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETPRDT9(o)
*-------------------------*
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"       ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"     ,"X3_DESCRIC"           ,"X3_DESCSPA"           ,"X3_DESCENG"             ,"X3_PICTURE","X3_VALID","X3_USADO"     ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EEC"       , "L7"     , "EEC_INFGER"    , "C"     , 6          , 0          , "Inf. Gerais" , "Inf. Gerais" , "Inf. Gerais"  , "Informações Gerais"  , "Informações Gerais"  , "Informações Gerais"    , ""         , ""       , TODOS_MODULOS , ""         , ""    , 1        , ""            , ""       , ""         , ""        , "N"       , "V"       , "R"        , ""         , ""         , ""      , ""         , ""         , ""         , ""      , ""        , ""        , "5"       , "S"     , ""         , ""        , "N"       , "N"        , "N"       ,""       }) 
   o:TableData("SX3"  ,{"EEC"       , "L8"     , "EEC_VMINGE"    , "M"     , 200        , 0          , "Inf. Gerais" , "Desc. Det"   , "Inf. Gerais"  , "Informações Gerais"  , "Informações Gerais"  , "Informações Gerais"    , ""         , ""       , TODOS_MODULOS , ""         , ""    , 1        , ""            , ""       , ""         , ""        , "N"       , "V"       , "V"        , ""         , ""         , ""      , ""         , ""         , ""         , ""      , ""        , ""        , "5"       , "S"     , ""         , ""        , "N"       , "N"        , "N"       ,""       }) 
   
   o:TableStruct("HELP" ,{"NOME"      ,"PROBLEMA"                       ,"SOLUCAO"})
   o:TableData("HELP"   ,{"EEC_INFGER","Informações Gerais do processo" ,""       })
   o:TableData("HELP"   ,{"EEC_VMINGE","Informações Gerais do processo" ,""       })
   
Return NIL