/*
Funcao      : UETHGATK
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários - SX3, SX6 E SXB
Autor       : Gustavo Cunha 
Data/Hora   : 13/05/2013
Revisao     : 
Obs.        : 1. Criação do parâmetro MV_EEC0010 para controlar se irá ter a validação do campo Embarcação e o MV_EEC0011 para controlar a validação do campo Nr. Voo / Viagem
			  2. Criação da consulta padrão EE6001 para o campo viagem, filtrando para que apareçam apenas as viagens do navio preenchido no campo Embarcação.
			  3. Criação do gatilho no campo Embarcação para preenchimento automático do campo Nr. Voo / Viag.
*/
*----------------------*
User Function UETHGATK(o) 
*----------------------*    

If FindFunction("AVUpdate01")

   oUpd           	:= AVUpdate01():New()
   oUpd:aChamados 	:= { {EEC,{|o|UETHGATK(o)}} }
   oUpd:cTitulo     := "Ajuste na validação do campo EEC_EMBARC e EEC_VIAGEM"
   oUpd:cDescricao  := "1. Ajuste na validação do campo EEC_EMBARC para que o sistema não permita cadastrar uma embarcação que não esteja cadastrada na disponibilidade de navios." + ENTER +;
					   "2. Criação da consulta padrão EE6001 para o campo viagem, filtrando para que apareçam apenas as viagens do navio preenchido no campo Embarcação." 			+ ENTER +;
					   "3. Criação do gatilho no campo Embarcação para preenchimento automático do campo Nr. Voo / Viag."
   oUpd:Init(o)
   
Else

   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
   
EndIf
	
Return .T.

*-------------------------*
Static Function UETHGATK(o)
*-------------------------*
 
   o:TableStruct("SX3",	{"X3_CAMPO"  ,	"X3_VALID"							,	"X3_F3"	, "X3_TRIGGER"	})
   o:TableData	("SX3",	{"EEC_VIAGEM",	"Vazio().Or.Ae100Crit('EEC_VIAGEM')",	"EE6001", 				})
   o:TableData	("SX3", {"EEC_EMBARC",	                                    ,	"E6_"	, "S"			})
  
   o:TableStruct("SX6", {"X6_FIL", "X6_VAR"    , "X6_TIPO","X6_DESCRIC"                                        , "X6_DSCSPA"                                         , "X6_DSCENG"                                         , "X6_DESC1"                           				, "X6_DSCSPA1"          								, "X6_DSCENG1"       								, "X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"	})
   o:TableData	("SX6", {"  "    , "MV_EEC0010", "L"      ,"Habilita a validacao do navio com o cadastro de "  , "Habilita validacion de la nave con el registro de ", "Enable validating the ship with the registration o", "disponibilidade de navios."							, "disponibilidad barco"								, "ship availability."								, ""        ,""          ,""          ,".F."       ,".F."       ,".F."       ,"S"        ,"N"    	})
   o:TableData	("SX6", {"  "    , "MV_EEC0011", "L"      ,"Habilita a validacao do nr. de voo / viagens, nao ", "Permite la validacion de la nr. vuelo / viaje, no ", "Enables validating the nr. flight / travel, not "  , "permitindo a inclusao de um nr. nao cadastrado."	, "lo que permite la inclusion de un nr. no registrad."	, "allowing the inclusion of a nr. not registered."	, ""        ,""          ,""          ,".F."       ,".F."       ,".F."       ,"S"        ,"N"    	})
   
   o:TableStruct("SX7", {"X7_CAMPO"  , "X7_SEQUENC", "X7_REGRA"								     	,	"X7_CDOMIN" , "X7_TIPO", "X7_SEEK", "X7_ALIAS"	,"X7_ORDEM"	, "X7_CHAVE"  						, "X7_CONDIC"			, "X7_PROPRI"})
   o:TableData  ("SX7", {"EEC_EMBARC", "001"       , "IIF(EMPTY(M->EEC_EMBARC),'', EE6->EE6_VIAGEM)",	"EEC_VIAGEM", "P"      , "S"      , "EE6"		,"1"       	, "xFilial('EE6')+M->EEC_EMBARC"	, "GETMV('MV_EEC0010')"	, "S"        })
  
   o:TableStruct("SXB", {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"           	,"XB_DESCSPA"          	,"XB_DESCENG"			,"XB_CONTEM"                  ,"XB_WCONTEM"})
   o:TableData	("SXB", {"EE6001"  , "1"     ,"01"    ,"DB"       ,"Nr. de Voo / Viagem"	,"Nr. Vuelo / Viaje"   	,"Flight Nr. / Trip"	,"EE6"                        ,            })
   o:TableData	("SXB", {"EE6001"  , "2"     ,"01"    ,"01"       ,"Codigo + N. Da Viage"	,"Codigo + Nro. Viaje"	,"Code + Trip No."		,""                           ,            })
   o:TableData	("SXB", {"EE6001"  , "4"     ,"01"    ,"01"       ,"Codigo"         		,"Codigo"         		,"Code"         		,"EE6->EE6_COD"               ,            })
   o:TableData	("SXB", {"EE6001"  , "4"     ,"01"    ,"02"       ,"N. da Viagem"         	,"Nro. Viaje"          	,"Trip No."        		,"EE6->EE6_VIAGEM"            ,            })
   o:TableData	("SXB", {"EE6001"  , "4"     ,"01"    ,"03"       ,"Nome"                 	,"Nombre"				,"Name"             	,"EE6->EE6_NOME"              ,            })
   o:TableData	("SXB", {"EE6001"  , "5"     ,"01"    ,""         ,""                    	,""                    	,""                 	,"EE6->EE6_VIAGEM"            ,            })
   o:TableData	("SXB", {"EE6001"  , "6"     ,"01"    ,""         ,""                    	,""                    	,""                 	,"EE6->EE6_COD==M->EEC_EMBARC",            })
   
Return Nil