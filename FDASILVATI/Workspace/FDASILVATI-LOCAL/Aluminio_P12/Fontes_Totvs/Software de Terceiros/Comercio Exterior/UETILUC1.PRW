/*
Funcao      : UETILUC1
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Laercio G Souza Junior
Data/Hora   : 
*/
*----------------------*
User Function UETILUC1(o)
*----------------------*
	If FindFunction("AVUpdate01")
	   oUpd           := AVUpdate01():New()
	   oUpd:aChamados := { {EEC,{|o| UETILUC1(o) }} }
	   oUpd:cTitulo := "Criação do campo EWL_MUNICO usado para validar a criação do XML de integração da R.E. com o Sixcomex"
	   oUpd:cDescricao := "Este update tem como objetivo criar o campo EWL_MUNICO para validar a criação do XML de integração da R.E. com o Siscomex"
	   oUpd:Init(o)
	Else
	   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
	EndIf

Return .T.

*-------------------------*
Static Function UETILUC1(o)
*-------------------------*
   //////////////////////
   //Criação do Campo  //                                                                                                                    
   //////////////////////  
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM" ,"X3_CAMPO"  ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" , "X3_TITULO"  , "X3_TITSPA"    , "X3_TITENG"  , "X3_DESCRIC"        , "X3_DESCSPA"        , "X3_DESCENG"       , "X3_PICTURE"         ,"X3_VALID" , "X3_USADO" , "X3_RELACAO", "X3_F3", "X3_NIVEL", "X3_RESERV" , "X3_CHECK", "X3_TRIGGER", "X3_PROPRI", "X3_BROWSE", "X3_VISUAL", "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX", "X3_CBOXSPA", "X3_CBOXENG", "X3_PICTVAR", "X3_WHEN", "X3_INIBRW", "X3_GRPSXG", "X3_FOLDER", "X3_PYME","X3_CONDSQL", "X3_CHKSQL", "X3_IDXSRV", "X3_ORTOGRA", "X3_IDXFLD", "X3_TELA"})
   o:TableData  ("SX3",{"EWL"         ,"11"       ,"EWL_MUNICO","N"        ,1              ,0             , "Merc. Unico", "Merc. Unico" , "Merc. Unico", "Item Merc. Unico" , "Item Merc. Unico" , "Item Merc. Unico" , "@E9"                 ,            , ""          , ""           , ""      ,  0         , ""            , ""         , ""           , ""           , "N"         , ""          , ""           , ""            , ""           , ""        , ""            , ""           , ""            , ""        , ""          , ""          , ""          , ""         ,             ,              ,             ,               ,              ,           })
   
   o:TableStruct("HELP" ,{"NOME"  ,"PROBLEMA"                                                                           ,"SOLUCAO"})
   o:TableData("HELP"   ,{"EWL_MUNICO","Valor de ref. geração XML R.E.,1=<item-mercadoria>, 2=<item-mercadoria-unico>." ,""       })
   
Return Nil