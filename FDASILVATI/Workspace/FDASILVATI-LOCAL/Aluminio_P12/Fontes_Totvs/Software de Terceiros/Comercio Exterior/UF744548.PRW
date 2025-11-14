/*
Funcao      : UF744548
Objetivos   : Alterações dos campos EC6_COD_HI e EC6_DESC_H
Autores     : Gustavo Cunha
Data/Hora   : 18/11/2013 
Revisao     : Nenhuma
*/
*------------------------*
User Function UF744548(o)
*------------------------*
If FindFunction("AVUpdate01")
	oUpd           := AVUpdate01():New()
	oUpd:aChamados := { {EFF,{|o| UF744548(o)}} }
	oUpd:cTitulo   := "Alteração dos campos EC6_COD_HI e EC6_DESC_H"
	oUpd:cDescricao:= "1. Realiza alterações nos campos X3_F3 e X3_TRIGGER referente ao campo EC6_COD_HI.    " + ENTER + ;
					  "2. Realiza alterações nos campos X3_RELACAO e X3_INIBRW referente ao campo EC6_DESC_H." + ENTER + ;
					  "3. Criação do gatilho do campo EC6_COD_HI para o preenchimento do campo EC6_DESC_H.   "
	oUpd:Init(o)
Else
	MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf

Return .T.

*--------------------------*
Static Function UF744548(o)
*--------------------------*

	o:TableStruct("SX3",{"X3_CAMPO"  , "X3_RELACAO", "X3_F3", "X3_TRIGGER", "X3_INIBRW"})
	o:TableData  ("SX3",{"EC6_COD_HI",             , "CT8"  , "S"         , 		   })
	o:TableData  ("SX3",{"EC6_DESC_H", " "		   ,		,             , " "		   })
	
	o:TableStruct("SX7",{"X7_CAMPO"  , "X7_SEQUENC", "X7_REGRA"     , "X7_CDOMIN" , "X7_TIPO", "X7_SEEK", "X7_ALIAS", "X7_ORDEM", "X7_CHAVE"                    , "X7_CONDIC", "X7_PROPRI"})
	o:TableData  ("SX7",{"EC6_COD_HI", "001"       , "CT8->CT8_DESC", "EC6_DESC_H", "P"      , "S"      , "CT8"     , "1"       , "xFilial('CT8')+M->EC6_COD_HI", ""         , "S"        })

Return Nil