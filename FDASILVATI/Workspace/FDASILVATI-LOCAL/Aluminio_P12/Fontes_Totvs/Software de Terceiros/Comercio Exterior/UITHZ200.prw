/*
Funcao      : UITHZ200
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários - SX3
Autor       : Gustavo Cunha 
Data/Hora   : 23/12/2013
*/

*----------------------*
User Function UITHZ200(o) 
*----------------------*    

	If FindFunction("AVUpdate01")
	   oUpd           	:= AVUpdate01():New()
	   oUpd:aChamados 	:= { {EIC,{|o|UITHZ200(o)}} }
	   oUpd:cTitulo     := "Criação do parâmetro MV_EIC0040"
	   oUpd:cDescricao  := "Criação do parâmetro MV_EIC0040 para que se possa definir a data da baixa do titulo no módulo Financeiro (SIGAFIN)."
	   oUpd:Init(o)
	Else
	   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
	EndIf

Return .T.

*-------------------------*
Static Function UITHZ200(o)
*-------------------------*

	o:TableStruct("SX6", {"X6_FIL"   ,"X6_VAR"	  , "X6_TIPO", "X6_DESCRIC"                                      , "X6_DSCSPA", "X6_DSCENG", "X6_DESC1"                                        , "X6_DSCSPA1" , "X6_DSCENG1", "X6_DESC2"                            , "X6_DSCSPA2", "X6_DSCENG2", "X6_CONTEUD", "X6_CONTSPA", "X6_CONTENG", "X6_PROPRI", "X6_PYME"})
	o:TableData  ("SX6", {"  "       ,"MV_EIC0040", "L"      , "Define qual a data será utilizada para baixa do ", ""         , ""         , "titulo, se .T. utiliza data base do sistema, se ", ""           , ""          , ".F. utiliza data emissão da invoice.", ""          , ""          , ".F."       , ".F."       , ".F."       , "S"        , "N"      })
   
Return Nil