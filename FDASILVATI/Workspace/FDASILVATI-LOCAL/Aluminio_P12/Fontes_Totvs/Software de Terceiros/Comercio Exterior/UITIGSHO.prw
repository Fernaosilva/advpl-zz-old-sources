/*
Funcao      : UITIGSHO
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação de campos na tabela SWB - Itens de Câmbio
Autor       : Gustavo Cunha 
Data/Hora   : 08/10/2013
Revisao     : Nenhuma 
Obs.        : 
*/

*----------------------*
User Function UITIGSHO(o) 
*----------------------*    

If FindFunction("AVUpdate01")

	oUpd			:= AVUpdate01():New()
	oUpd:aChamados	:= { {EIC,{|o|UITIGSHO(o)}} }
	oUpd:cTitulo	:= "Controle de eliminação e transferência de saldo de adiantamento na Importação."
	oUpd:cDescricao	:= "Criação dos campos Saldo Elim. (WB_SLDELI), Saldo Transf. (WB_SLDTRF), Pag Chv Ass (WB_PGTASS) e Pagto Assoc. (WB_CHVASS) na tabela Itens de Câmbio (SWB)"+;
	                   "para a rotina de Controle de Câmbio (EICAP100) para que o usuário possa eliminar o saldo residual de um pagamento antecipado ou transferir saldo residual de um pagamento antecipado para outro processo."
	oUpd:Init(o)

Else

   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")

EndIf
	
Return .T.

*--------------------------*
Static Function UITIGSHO(o)
*--------------------------*

	o:TableStruct("SX3", {"X3_ARQUIVO", "X3_ORDEM", "X3_CAMPO" , "X3_TIPO", "X3_TAMANHO", "X3_DECIMAL", "X3_TITULO"   , "X3_TITSPA"   , "X3_TITENG"    , "X3_DESCRIC"               , "X3_DESCSPA"          , "X3_DESCENG"        , "X3_PICTURE"               , "X3_VALID"            , "X3_USADO"   , "X3_RELACAO", "X3_F3", "X3_NIVEL", "X3_RESERV"      , "X3_CHECK", "X3_TRIGGER", "X3_PROPRI", "X3_BROWSE", "X3_VISUAL", "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX", "X3_CBOXSPA", "X3_CBOXENG", "X3_PICTVAR", "X3_WHEN", "X3_INIBRW", "X3_GRPSXG", "X3_FOLDER" , "X3_PYME", "X3_CONDSQL", "X3_CHKSQL", "X3_IDXSRV", "X3_ORTOGRA", "X3_IDXFLD", "X3_TELA", "X3_AGRUP"})
	o:TableData  ("SX3", {"SWB"       , "71"      , "WB_SLDTRF", "N"      , 18          , 2           , "Saldo Trans." , "Saldo Trans." , "Saldo Trans.", "Saldo Transferido"          , "Saldo Transferido"     , "Saldo Transferido", "@E 999,999,999,999,999.99", ""                    , TODOS_MODULOS, ""          , ""     , 1         , NOME+TIPO+TAM+DEC, ""        , ""          , ""         , "N"        , "V"        , "R"         , ""          , ""          , ""       , ""          , ""          , ""          , ""       , ""         , ""         , "1"         , "N"      ,             ,            , "N"        , "N"         , "N"        ,          ,           })
	o:TableData  ("SX3", {"SWB"       , "72"      , "WB_SLDELI", "N"      , 18          , 2           , "Saldo Elim." , "Saldo Elim." , "Balance Elim.", "Saldo Eliminado"          , "Saldo Eliminado"     , "Balance Eliminated", "@E 999,999,999,999,999.99", ""                    , TODOS_MODULOS, ""          , ""     , 1         , NOME+TIPO+TAM+DEC, ""        , ""          , ""         , "N"        , "V"        , "R"         , ""          , ""          , ""       , ""          , ""          , ""          , ""       , ""         , ""         , "1"         , "N"      ,             ,            , "N"        , "N"         , "N"        ,          ,           })
	o:TableData  ("SX3", {"SWB"       , "73"      , "WB_PGTASS", "C"      , 60          , 0           , "Pag Chv Ass" , "Pag Chv Ass" , "Pag Chv Ass"  , "Chave Pagamento Associado", "Pago Associado Clave", "Key Associate Pay" , ""                         , ""                    , NAO_USADO    , ""          , ""     , 1         , NOME+TIPO+TAM+DEC, ""        , ""          , ""         , "N"        , "A"        , "R"         , ""          , ""          , ""       , ""          , ""          , ""          , ""       , ""         , ""         , "1"         , "N"      ,             ,            , "N"        , "N"         , "N"        ,          ,           })
	o:TableData  ("SX3", {"SWB"       , "74"      , "WB_CHVASS", "C"      , 200         , 0           , "Pagto Assoc.", "Pagto Assoc.", "Pagto Assoc." , "Pagamento Associado"      , "Pago Asociado"       , "Associate Pay"     , ""                         , "APE100Crit('CHVASS')", TODOS_MODULOS, ""          , "SWBF3", 1         , NOME+TIPO+TAM+DEC, ""        , "S"         , ""         , "S"        , "A"        , "V"         , ""          , ""          , ""       , ""          , ""          , ""          , ""       , ""         , ""         , "1"         , "N"      ,             ,            , "N"        , "N"         , "N"        ,          ,           })
	
	o:TableStruct("SXB", {"XB_ALIAS", "XB_TIPO", "XB_SEQ", "XB_COLUNA", "XB_DESCRI"          , "XB_DESCSPA"   , "XB_DESCENG"   , "XB_CONTEM"     , "XB_WCONTEM"})
	o:TableData	 ("SXB", {"SWBF3"   , "1"      , "01"    , "RE"       , "Pagamento Associado", "Pago Asociado", "Associate Pay", "SWB"           ,			   })
	o:TableData	 ("SXB", {"SWBF3"   , "2"      , "01"    , "01"       , ""	                 , ""			  , ""		       , "AP100F3PgAss()",			   })
	o:TableData	 ("SXB", {"SWBF3"   , "5"      , "01"    , ""         , ""                   , ""			  , ""             , "SWB->CHVASS"   ,			   })
	
	o:TableStruct("HELP", {"NOME"     , "PROBLEMA"                                , "SOLUCAO"})
	o:TableData  ('HELP', {"WB_SLDTRF" , 'Saldo Transferido da parcela.'          , ''       })
	o:TableData  ('HELP', {"WB_SLDELI" , 'Saldo eliminado da parcela.'            , ''       })
	o:TableData  ('HELP', {'WB_PGTASS', 'Chave do pagamento antecipado associado.', ''       })
	o:TableData  ('HELP', {'WB_CHVASS', 'Chave do pagamento antecipado associado.', ''       })
    
Return Nil