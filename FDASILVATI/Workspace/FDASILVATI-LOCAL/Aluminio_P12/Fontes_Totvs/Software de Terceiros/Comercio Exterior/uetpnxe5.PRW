/*
Funcao      : UETPNXE5
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação dos campos necessários para integração com o portal E-Cool (FIESP)
Autor       : Rodrigo Mendes Diaz - RMD
Data/Hora   : 26/08/2014 - 16:40
*/
*------------------------*
User Function UETPNXE5(o)
*------------------------*
	If FindFunction("AVUpdate01")
	   oUpd           := AVUpdate01():New()
	   oUpd:aChamados := { {EEC, {|o| UETPNXE5(o) }} }
	   oUpd:cTitulo := "Integração E-Cool"
	   oUpd:cDescricao := "Esta rotina fará a atualização do ambiente para possibilitar geração de dados para certificado de origem no portal E-Cool."
	   oUpd:Init(o)
	Else
	   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
	EndIf
Return .T.

*--------------------------*
Static Function UETPNXE5(o)
*--------------------------*
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"      ,"X6_TIPO","X6_DESCRIC"                              ,"X6_DSCSPA"                               ,"X6_DSCENG"                               ,"X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD"  ,"X6_CONTSPA"  ,"X6_CONTENG"  ,"X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EECCOOL"  ,"C"      ,"Indica o tipo da integração com a FIESP" ,"Indica o tipo da integração com a FIESP" ,"Indica o tipo da integração com a FIESP" ,""        ,""          ,""          ,""        ,""          ,""          ,"ECOOL"       ,"ECOOL"       ,"ECOOL"       ,".T."      ,".T."    })

   o:TableStruct("SX1",{"X1_GRUPO"  ,"X1_ORDEM"  ,"X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_TIPO" ,"X1_TAMANHO","X1_VAR01","X1_DECIMAL","X1_GSC", "X1_DEF01", "X1_DEF02", "X1_DEF03"})
   o:TableData("SX1"  ,{"EI100A"    ,"02"        ,"Regional?" ,"Regional?","Regional?" ,"C"       ,2           ,"MV_PAR02", 0          ,"C"	 , ""        , ""        , ""        })
   o:TableData("SX1"  ,{"EI100A"    ,"03"        ,"Idioma?"   ,"Idioma?"  ,"Idioma?"   ,"C"       ,2           ,"MV_PAR03", 0          ,"C"	 , "EN"      , "PT"      , "ES"      })
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"  ,"X3_TITSPA"  ,"X3_TITENG"  ,"X3_DESCRIC"  ,"X3_USADO","X3_RESERV" ,"X3_BROWSE","X3_FOLDER"})
   o:TableData("SX3"  ,{"SY9"       ,"19"      ,"Y9_CODFIES","C"      ,3           ,0           ,"Loc. FIESP" ,"Loc. FIESP" ,"Loc. FIESP" ,"Local FIESP" ,EEC_USADO ,TAM+DEC     ,"N"        ,"1"        })
   o:TableData("SX3"  ,{"SYQ"       ,"06"      ,"YQ_CODFIES","C"      ,3           ,0           ,"Cod. FIESP" ,"Cod. FIESP" ,"Cod. FIESP" ,"Codigo FIESP",EEC_USADO ,TAM+DEC     ,"N"        ,"1"        })
   o:TableData("SX3"  ,{"EE5"       ,"16"      ,"EE5_CODFI" ,"C"      ,3           ,0           ,"Cod. FIESP" ,"Cod. FIESP" ,"Cod. FIESP" ,"Codigo FIESP",EEC_USADO ,TAM+DEC     ,"N"        ,"1"        })
   
   o:TableData("SX3"  ,{"EXJ"       ,"32"      ,"EXJ_CODFI" ,"C"      ,3           ,0           ,"Cod. FIESP" ,"Cod. FIESP" ,"Cod. FIESP" ,"Codigo FIESP",EEC_USADO ,TAM+DEC     ,"N"        ,"1"        })
   o:TableData("SX3"  ,{"SA2"       ,"ZZ"      ,"A2_CODFI"  ,"C"      ,3           ,0           ,"Cod. FIESP" ,"Cod. FIESP" ,"Cod. FIESP" ,"Codigo FIESP",EEC_USADO ,TAM+DEC     ,"N"        ,"5"        })

   o:TableStruct("HELP" ,{"NOME"      ,"PROBLEMA"     ,"SOLUCAO"})
   o:TableData("HELP"   ,{"Y9_CODFIES","Local FIESP"  ,""       })
   o:TableData("HELP"   ,{"YQ_CODFIES","Codigo FIESP" ,""       })
   o:TableData("HELP"   ,{"EE5_CODFI" ,"Codigo FIESP" ,""       })
   o:TableData("HELP"   ,{"EXJ_CODFI" ,"Codigo FIESP" ,""       })
   o:TableData("HELP"   ,{"A2_CODFI"  ,"Codigo FIESP" ,""       })

Return Nil