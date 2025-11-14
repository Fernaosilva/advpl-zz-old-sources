/*
Funcao      : UITIDHS3
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários - SX3
Autor       : Gustavo Cunha 
Data/Hora   : 12/12/2013
Revisao     : Nenhuma 
Obs.        : 1. Inclusão de novas opções para o campo WA_PO_DI, devido as novas modalidades de pagamentos antecipados.
*/

*----------------------*
User Function UITIDHS3(o) 
*----------------------*    

	If FindFunction("AVUpdate01")
	   oUpd           	:= AVUpdate01():New()
	   oUpd:aChamados 	:= { {EIC,{|o|UITIDHS3(o)}} }
	   oUpd:cTitulo     := "Criação de campos nas tabelas SJK e SJL - Atributos e Especificações para Valoração"
	   oUpd:cDescricao  := "Criação dos campos JK_MSBLQL e JL_MSBLQL para o controle dos registros deletados na integração com o sistema SISCOMEX."
	   oUpd:Init(o)
	Else
	   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
	EndIf

Return .T.

*-------------------------*
Static Function UITIDHS3(o)
*-------------------------*

	o:TableStruct("SX3", {"X3_ARQUIVO", "X3_ORDEM", "X3_CAMPO" , "X3_TIPO", "X3_TAMANHO", "X3_DECIMAL", "X3_TITULO", "X3_TITSPA", "X3_TITENG", "X3_DESCRIC"        , "X3_DESCSPA"        , "X3_DESCENG"      , "X3_PICTURE","X3_VALID"	   , "X3_USADO" , "X3_RELACAO", "X3_F3", "X3_NIVEL", "X3_RESERV" , "X3_CHECK", "X3_TRIGGER", "X3_PROPRI", "X3_BROWSE", "X3_VISUAL", "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX"	   , "X3_CBOXSPA", "X3_CBOXENG", "X3_PICTVAR", "X3_WHEN", "X3_INIBRW", "X3_GRPSXG", "X3_FOLDER", "X3_PYME", "X3_CONDSQL", "X3_CHKSQL", "X3_IDXSRV", "X3_ORTOGRA", "X3_IDXFLD", "X3_TELA", "X3_AGRUP"})
	o:TableData  ("SX3", {"SJK"       , "07"      , "JK_MSBLQL", "C"      , 1           , 0           , "Bloqueado", "Bloqueado", "Locked"   , "Registro Bloqueado", "Registro Bloqueado", "Blocked registry", "@!"  	  ,"Pertence('12')", "EIC_USADO", "'2'"       , ""     , "1"       , ""          , ""        , ""          , ""         , ""         , ""         , ""          , ""          , ""  		, "1=Sim;2=Nao", "1=Si;2=No" , "1=Yes;2=No", ""          , ""       , ""         , ""         , "1"        , "S"      , ""          , ""         , "N"        , "N"         , "N"        , ""       , ""        })
	o:TableData  ("SX3", {"SJL"       , "07"      , "JL_MSBLQL", "C"      , 1           , 0           , "Bloqueado", "Bloqueado", "Locked"   , "Registro Bloqueado", "Registro Bloqueado", "Blocked registry", "@!"  	  ,"Pertence('12')", "EIC_USADO", "'2'"       , ""     , "1"       , ""          , ""        , ""          , ""         , ""         , ""         , ""          , ""          , ""  		, "1=Sim;2=Nao", "1=Si;2=No" , "1=Yes;2=No", ""          , ""       , ""         , ""         , "1"        , "S"      , ""          , ""         , "N"        , "N"         , "N"        , ""       , ""        })

	o:TableStruct("HELP", {"NOME"     , "PROBLEMA"                                          , "SOLUCAO" })
	o:TableData  ('HELP', {'JK_MSBLQL', 'Indica se esse registro esta excluído no SISCOMEX.', ''        })
	o:TableData  ('HELP', {'JL_MSBLQL', 'Indica se esse registro esta excluído no SISCOMEX.', ''        })
   
Return Nil