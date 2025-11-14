/*
Funcao      : UFTIEQOD
Objetivos   : Criação do campo EF1_TX_MOE 
Autores     : Gustavo Cunha
Data/Hora   : 19/12/2013 
Revisao     : Nenhuma
*/
*------------------------*
User Function UFTIEQOD(o)
*------------------------*
If FindFunction("AVUpdate01")
	oUpd           := AVUpdate01():New()
	oUpd:aChamados := { {EFF,{|o| UFTIEQOD(o)}} }
	oUpd:cTitulo   := "Criação do campo EF1_TX_MOE"
	oUpd:cDescricao:= "Criação do campo EF1_TX_MOE para que se possa definir a taxa do contrato de financiamento."
	oUpd:Init(o)
Else
	MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf

Return .T.

*--------------------------*
Static Function UFTIEQOD(o)
*--------------------------*

	o:TableStruct("SX3", {"X3_ARQUIVO", "X3_ORDEM", "X3_CAMPO"  , "X3_TIPO", "X3_TAMANHO", "X3_DECIMAL", "X3_TITULO" , "X3_TITSPA"  , "X3_TITENG" , "X3_DESCRIC"   , "X3_DESCSPA"       , "X3_DESCENG"   , "X3_PICTURE"         , "X3_VALID"                                 , "X3_USADO", "X3_RELACAO"                          , "X3_F3", "X3_NIVEL", "X3_RESERV"              , "X3_CHECK", "X3_TRIGGER", "X3_PROPRI", "X3_BROWSE", "X3_VISUAL", "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX", "X3_CBOXSPA", "X3_CBOXENG", "X3_PICTVAR", "X3_WHEN", "X3_INIBRW", "X3_GRPSXG", "X3_FOLDER" , "X3_PYME", "X3_CONDSQL", "X3_CHKSQL", "X3_IDXSRV", "X3_ORTOGRA", "X3_IDXFLD", "X3_TELA"})
	o:TableData  ("SX3", {"EF1"       , "16"      , "EF1_TX_MOE", "N"      , 15          , 8           , "Taxa Moeda", "Tasa Moneda", "Curren. rt", "Taxa da Moeda", "Tasa de la Moneda", "Currency Rate", "@E 999,999.99999999", "Positivo() .and. EX400Valid('EF1_VL_MOE')", EFF_USADO , "BuscaTaxa('US$' ,dDataBase,,.F.,.T.)", ""     , 0         , NOME+TIPO+TAM+DEC+OBRIGAT, ""        , ""          , ""         , "N"        , ""         , ""          , ""          , ""          , ""       , ""          , ""          , ""          , ""       , ""         , ""         , "1"         , "N"      ,             ,            , "N"        , "N"         , "N"        ,          })
	
	o:TableStruct("HELP", {"NOME"      , "PROBLEMA"                                          					 , "SOLUCAO" })
	o:TableData  ('HELP', {'EF1_TX_MOE', 'Informar a taxa da moeda a ser utilizada no contrato de financiamento.', ''        })
   		
Return Nil