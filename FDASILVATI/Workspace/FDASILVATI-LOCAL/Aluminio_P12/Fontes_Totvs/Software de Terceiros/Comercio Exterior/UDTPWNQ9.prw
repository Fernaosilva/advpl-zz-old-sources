#Include 'Protheus.ch'
/*
Funcao      : UDTPWNQ9
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 16/06/2014 - 15:24
*/
*----------------------*
User Function UDTPWNQ9(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EDC,{|o|UDTPWNQ9(o)}} }
   oUpd:cTitulo     := "Criação do campo 'Agrupa Saldo' (ED0_AGRSLD)"
   oUpd:cDescricao  := "Criação do campo 'Agrupa Saldo' (ED0_AGRSLD) para a rotina de 'Ato Concessório' (EDCAC400) "+;
                       "do módulo 'Easy Drawback Control' (SIGAEDC) que disponibiliza ao usuário a possibilidade de "+;
	                       "agrupar os saldos dos produtos do Ato Concessório."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UDTPWNQ9(o)
*-------------------------*

o:TableStruct("SX2",{"X2_CHAVE","X2_UNICO"                                                                                       },1)
o:TableData("SX2"  ,{"ED3"     ,"ED3_FILIAL+ED3_PD+ED3_NCM+ED3_PROD+STR(ED3_PERCAG,5,2)+ED3_UMNCM+ED3_SEQSIS"                    })
o:TableData("SX2"  ,{"ED4"     ,"ED4_FILIAL+ED4_PD+ED4_NCM+ED4_ITEM+ED4_CAMB+STR(ED4_PERCPE,5,2)+ED4_UMNCM+ED4_IMPORT+ED4_SEQSIS"})

o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"   ,"X3_DESCSPA"   ,"X3_DESCENG"   ,"X3_PICTURE","X3_VALID"         ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV" ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                                    ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
o:TableData("SX3"  ,{"ED0"       ,"72"      ,"ED0_AGRSLD","C"      ,1           ,0           ,"Agrp. Saldo?" ,"Agrp. Saldo?" ,"Agrp. Saldo?" ,"Agrupa Saldo?","Agrupa Saldo?","Agrupa Saldo?",""          ,"Pertence('1234')" ,TODOS_MODULOS ,"'1'"       ,""     ,0         ,TAM+DEC     ,""        ,""          ,""         ,"N"        ,"A"        ,"R"         ,""          ,""          ,"1=Ambos;2=Insumos;3=Exportação;4=Não agrupa",""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,"1"      ,""          ,           ,           ,           ,            ,         })   

o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_TAMANHO","X3_DECIMAL","X3_PICTURE"             },2)
o:TableData("SX3"  ,{"ED3_QTD"   ,16          ,5           ,"@E 9,999,999,999.99999" })
o:TableData("SX3"  ,{"ED4_QTD"   ,16          ,5           ,"@E 9,999,999,999.99999" })
o:TableData("SX3"  ,{"EDA_QTD"   ,16          ,5           ,"@E 9,999,999,999.99999" })
o:TableData("SX3"  ,{"EDC_QTD"   ,16          ,5           ,"@E 9,999,999,999.99999" })
o:TableData("SX3"  ,{"EDA_QTDEST",16          ,5           ,"@E 9,999,999,999.99999" })
o:TableData("SX3"  ,{"EDC_QTDEST",16          ,5           ,"@E 9,999,999,999.99999" })
o:TableData("SX3"  ,{"EDC_QTDPRO",16          ,5           ,"@E 9,999,999,999.99999" })
o:TableData("SX3"  ,{"ED3_SALDO" ,16          ,5           ,"@E 9,999,999,999.99999" })

o:TableStruct("HELP" ,{"NOME"      ,"PROBLEMA"      ,"SOLUCAO"})
o:TableData("HELP"   ,{"ED0_AGRSLD","Agrupa Saldo?" ,""       })

Return NIL