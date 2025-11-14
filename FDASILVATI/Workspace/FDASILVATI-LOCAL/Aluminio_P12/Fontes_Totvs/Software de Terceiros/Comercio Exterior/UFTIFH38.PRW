/*
Funcao      : UFTIFH38
Objetivos   : Criação do campo EF1_DTCRED 
Autores     : Fábio Satoru Yamamoto
Data/Hora   : 10/02/2014 
Revisao     : Nenhuma
*/
*------------------------*
User Function UFTIFH38(o)
*------------------------*
If FindFunction("AVUpdate01")
	oUpd           := AVUpdate01():New()
	oUpd:aChamados := { {EFF,{|o| UFTIFH38(o)}} }
	oUpd:cTitulo   := "Criação do campo EF1_DTCRED"
	oUpd:cDescricao:= "Criação do campo Data Crédito (EF1_DTCRED) para o modulo Easy Financing (SIGAEFF) que permite automatizar o cadastro de datas financiamento preenchendo os campos Data de Inicio de Juros (EF1_DT_JUR) com a data posterior e Data de Evento (EF3_DT_EVE) com a mesma da Data Crédito (EF1_DTCRED)."
	oUpd:Init(o)
Else
	MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf

Return .T.

*--------------------------*
Static Function UFTIFH38(o)
*--------------------------*

	o:TableStruct("SX3", {"X3_ARQUIVO", "X3_ORDEM", "X3_CAMPO"  , "X3_TIPO", "X3_TAMANHO", "X3_DECIMAL", "X3_TITULO"   , "X3_TITSPA"   , "X3_TITENG"   , "X3_DESCRIC"     , "X3_DESCSPA"       , "X3_DESCENG"   , "X3_PICTURE"         , "X3_VALID"                                 , "X3_USADO"    , "X3_RELACAO"                          , "X3_F3", "X3_NIVEL", "X3_RESERV"              , "X3_CHECK", "X3_TRIGGER", "X3_PROPRI", "X3_BROWSE", "X3_VISUAL", "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX", "X3_CBOXSPA", "X3_CBOXENG", "X3_PICTVAR", "X3_WHEN", "X3_INIBRW", "X3_GRPSXG", "X3_FOLDER" , "X3_PYME", "X3_CONDSQL", "X3_CHKSQL", "X3_IDXSRV", "X3_ORTOGRA", "X3_IDXFLD", "X3_TELA"})
    o:TableData  ("SX3", {"EF1"       , "A0"      , "EF1_DTCRED", "D"      , 8           , 0           , "Dt. Crédito", "Dt. Crédito"  , "Dt. Crédito" , "Data de Crédito", "Data de Crédito", "Data de Crédito", "@D"                 , 'EX400Valid("EF1_DTCRED")'                 , TODOS_MODULOS , 'CTOD("")'                            , ""     , 1         , NOME+ORDEM+USO           , ""        , ""          , ""         , "S"        , ""         , ""          , ""          , ""          , ""       , ""          , ""          , ""          , ""       , ""         , ""         , "1"         , "N"      ,             ,            , "N"        , "N"         , "N"        ,          })
	
    //22/06/2015 - NCF - Alterar ordem dos campos
    o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_RESERV"},2)   
    o:TableData(  "SX3",{"EF1_DT_JUR" ,NOME+ORDEM+USO  })	
    o:TableData(  "SX3",{"EF1_DT_CON" ,NOME+ORDEM+USO  })
    o:TableData(  "SX3",{"EF1_VL_MOE" ,NOME+ORDEM+USO  })
    o:TableData(  "SX3",{"EF1_MOEDA"  ,NOME+ORDEM+USO  })
    o:TableData(  "SX3",{"EF1_DT_VIN" ,NOME+ORDEM+USO  })
    o:TableData(  "SX3",{"EF1_DT_VEN" ,NOME+ORDEM+USO  })

	o:TableStruct("HELP", {"NOME"      , "PROBLEMA"                                          					 , "SOLUCAO" })
	o:TableData  ('HELP', {'EF1_DTCRED', 'Data do crédito a ser utilizada no contrato de financiamento.'         , ''        })
   		
Return Nil