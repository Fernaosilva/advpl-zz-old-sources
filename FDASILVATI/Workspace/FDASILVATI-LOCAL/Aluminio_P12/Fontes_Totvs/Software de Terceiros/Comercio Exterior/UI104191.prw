/*
Funcao      : UI104191
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Laércio G. Souza Junior
Data/Hora   : 12/11/2013
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UI104191(o)
*----------------------*
If FindFunction("AVUpdate01")
	oUpd           	 := AVUpdate01():New()
	oUpd:aChamados   := { {EIC,{|o|UI104191(o)}} }
	oUpd:cTitulo     := "Ajuste SX3 Para Campos do Desembaraço"
	oUpd:cDescricao  := "Este Update Faz a Criação do Campo W9_RATFRT no Dicionario SX3 Utilizado na Invoice Para Rateio do Int'l Freigh nos Itens. "
	oUpd:Init(o)
Else
	MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UI104191(o)
*-------------------------*

   o:TableStruct("SX3",{"X3_ARQUIVO", "X3_ORDEM", "X3_CAMPO" , "X3_TIPO", "X3_TAMANHO", "X3_DECIMAL", "X3_TITULO"    , "X3_TITSPA"   , "X3_TITENG"    , "X3_DESCRIC"             ,  "X3_DESCSPA"               , "X3_DESCENG"               , "X3_PICTURE", "X3_VALID", "X3_USADO", "X3_RELACAO", "X3_F3", "X3_NIVEL", "X3_RESERV", "X3_CHECK", "X3_TRIGGER", "X3_PROPRI", "X3_BROWSE", "X3_VISUAL", "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX"    , "X3_CBOXSPA" , "X3_CBOXENG" , "X3_PICTVAR", "X3_WHEN", "X3_INIBRW", "X3_GRPSXG", "X3_FOLDER", "X3_PYME", "X3_CONDSQL", "X3_CHKSQL", "X3_IDXSRV", "X3_ORTOGRA", "X3_IDXFLD", "X3_TELA"})
   o:TableData  ("SX3",{"SW9"        , "32"       , "W9_RATFRT", "C"      , 1             ,               , "Rateia Frete", "Rateia Frete", "Rateia Frete", "Rateia Frete Para Itens", "Rateia Frete Para Itens", "Rateia Frete Para Itens", "@!"          , ""         , "S"       , "'1'"        , ""      ,  1         , "S"        , ""           , ""           , ""          , "N"         , "A"          , "V"          , ""          , ""          , "1=SIM;2=NAO", "1=SIM;2=NAO", "1=SIM;2=NAO"  , ""            , ""       , ""          , ""           , ""           , "N"       ,             ,             ,               , "N"          , "N"         ,         })
	
Return Nil
