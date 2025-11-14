/*
Funcao      : UIP11001
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Johann Wilfried Josefy
Data/Hora   : 21/10/2009 12:00
Revisao     : 1
Obs.        : Projeto Protheus 11
*/

*----------------------*
User Function UIP11001(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UIP11001(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo    := "Regime de Tributação no PO"
   oUpd:cDescricao := "Implementada melhoria nas rotinas Manutenção de Purchase Order (EICPO400) e Montagem de Pré-Calculo (EICTP25A) que consiste na implementação do tratamento de Regime de Tributação na fase de PO, possibilitando vincular as alíquotas no processo e efetuar o pré-calculo."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UIP11001(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*-------------------------*
   //*******Instruções**********//
   //O AVUPDATE se encarregará de atualizar dicionario e base de dados.
   //Quando um campo não é preenchido, o AVUPDATE mantém o conteudo do dicionário atual.
   //Quando não forem preenchidos campos obrigatórios do dicionário, o update não fará inclusão, apenas alteração.
   //Utilizar os comentários abaixo como molde para preenchimento dos dados.
   //APAGAR OS COMENTÁRIOS APÓS O TÉRMINO DO UPDATE.
   //***************************//
   
   //////////////////////
   //Criação de Indices//
   //////////////////////
   
   //           "INDICE" ,"ORDEM" ,"CHAVE"                                    ,"DESCRICAO"              , "DESCSPA"               , "DESCENG"               , "PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ" 
   Aadd(o:aSIX,{"EIJ"    ,"1"     ,"EIJ_FILIAL+EIJ_HAWB+EIJ_ADICAO+EIJ_PO_NUM","Filial+Processo+Adicao" , "Filial+Processo+Adicao", "Filial+Processo+Adicao", "S"      ,""   ,""         ,""        })  
   Aadd(o:aSIX,{"EIJ"    ,"2"     ,"EIJ_FILIAL+EIJ_PO_NUM+EIJ_ADICAO+EIJ_HAWB","Filial+PO+Adicao"       , "Filial+PO+Adicao"      , "Filial+PO+Adicao"      , "S"      ,""   ,""         ,""        })
   
   ////////////////////////
   //Criação dos Pergunte//
   ////////////////////////
   //             "X1_GRUPO" ,"X1_ORDEM"      ,"X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE","X1_IDFIL"
   //aAdd(o:aSX1,{"EIC154   ","01"            ,            ,           ,           ,            ,         ,            ,            ,           ,   	 ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,       ,         ,           ,         ,            ,        })

   ///////////////////////
   //Criação das tabelas//
   ///////////////////////
   // GCC - 30/07/2013 - Alterado o metodo de chamada utilizando os objetos TableStruct e TableData
   o:TableStruct("SX2", {"X2_CHAVE", "X2_UNICO"                                  })
   o:TableData  ("SX2", {"EIJ"     , "EIJ_FILIAL+EIJ_HAWB+EIJ_ADICAO+EIJ_PO_NUM" })
   
   //////////////////////
   //Criação dos Campos//                                                                                                                    
   //////////////////////  
   //***USADO***
   //Caso seja alterar USADO, seguir regra de no campo X3_USADO usar:
   //TODOS_MODULOS = Todos os modulos.
   //TODOS_AVG     = Modulos EIC, EEC, EDC, EFF, ECO
   //BASICO_AVG    = Modulos EIC, EEC, EDC  
   //EIC_USADO     = EIC
   //EEC_USADO     = EEC
   //EDC_USADO     = EDC
   //NAO_USADO     = Não usado  
   //***RESERVADO*** // inserir os nomes das defines que deseja colocar no reservado, por exemplo NOME+TIPO+TAM+DEC+OBRIGAT
   //NOME
   //TIPO
   //TAM 
   //DEC 
   //ORDEM
   //OBRIGAT
   //USO
   //             "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"           ,"X3_DESCRIC"   						,"X3_DESCSPA"   					,"X3_DESCENG"    					,"X3_PICTURE" ,"X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"

Aadd(o:aSX3,{'EIJ',	'04',	'EIJ_PO_NUM',	'C',	15,	,	'Nro do PO',	'Nro do PO',	'Nro do PO',	'Numero do PO',	'Numero do PO',	'Numero do PO',	'@!',	,	TODOS_MODULOS,	,	,	1,	TAM+DEC+OBRIGAT,	,	,	,	'N',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	})
Aadd(o:aSX3,{'EIJ',  	,	'EIJ_CALCII',	'C',	1,	,	'Calc. Esp II',	'Calc. Esp II',	'Calc. Esp II',	'Calc. Especifico II',	'Calc. Especifico II',	'Calc. Especifico II',	'9',	,	TODOS_MODULOS,	,	,	1,	TAM+DEC+OBRIGAT,	,	,	,	'N',	,	,	,	,	'1=Peso;2=Unid Est;',	'1=Peso;2=Unid Est;',	'1=Peso;2=Unid Est;',	,	,	,	,	,	,	,	,	,	,	,	})
Aadd(o:aSX3,{'EIJ',	    ,	'EIJ_ALU_II',	'N',	15,	5,	'Vlr. Uni Esp',	'Vlr. Uni Esp',	'Vlr. Uni Esp',	'Valor Unidade Especifica II',	'Valor Unidade Especifica II',	'Valor Unidade Especifica II',	'@E 999.99',	,	TODOS_MODULOS,	,	,	1,	TAM+DEC+OBRIGAT,	,	,	,	'N',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	})
Aadd(o:aSX3,{'EIJ', 	,	'EIJ_QTU_II',	'N',	11,	4,	'Qtd Uni Esp',	'Qtd Uni Esp',	'Qtd Uni Esp',	'Qtde unidade especifica II',	'Qtde unidade especifica II',	'Qtde unidade especifica II',	'@E 999,999.9999',	,	TODOS_MODULOS,	,	,	1,	TAM+DEC+OBRIGAT,	,	,	,	'N',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	})

Aadd(o:aSX3,{'SW3',	'15',	'W3_GRUPORT',	'C',	3,	,	'Grupo Reg Tr.',	'Grupo Reg Tr.',	'Grupo Reg Tr.',	'Grupo Regime Tributacao',	'Grupo Regime Tributacao',	'Grupo Regime Tributacao',	'999',	,	TODOS_MODULOS,	,	,	1,	TAM+DEC+OBRIGAT,	,	,	,	'N',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'58',	'EIJ_REGTRI',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'3',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'59',	'EIJ_FUNREG',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'3',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'60',	'EIJ_MOTADI',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'3',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'61',	'EIJ_TACOII',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'3',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'62',	'EIJ_ACO_II',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'3',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'63',	'EIJ_ASSII',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'3',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'64',	'EIJ_EX_II',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'3',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'65',	'EIJ_ATO_II',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'3',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'66',	'EIJ_ORG_II',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'3',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'67',	'EIJ_NRATII',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'3',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'68',	'EIJ_ANO_II',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'3',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'69',	'EIJ_TPAII',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'3',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'70',	'EIJ_ALI_II',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'3',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'71',	'EIJ_ALA_II',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'3',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'72',	'EIJ_ALR_II',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'3',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'73',	'EIJ_PR_II',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'3',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'74',	'EIJ_CALCII',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'3',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'75',	'EIJ_ALU_II',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'3',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'76',	'EIJ_QTU_II',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'3',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'83',	'EIJ_REGIPI',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'4',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'84',	'EIJ_ASSIPI',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'4',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'85',	'EIJ_EX_IPI',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'4',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'86',	'EIJ_ATOIPI',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'4',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'87',	'EIJ_ORGIPI',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'4',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'88',	'EIJ_NROIPI',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'4',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'89',	'EIJ_ANOIPI',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'4',	,	,	,	,	,	,	})

//FSM        "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"  ,"X3_DESCRIC" ,"X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID" ,"X3_USADO"  ,"X3_RELACAO" ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV","X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA" ,"X3_CBOXENG" ,"X3_PICTVAR" ,"X3_WHEN"             ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
aAdd(o:aSX3,{             ,"90"       ,"EIJ_TPAIPI" ,          ,             ,             ,               ,               ,             ,             ,            ,            ,            ,           ,            ,             ,        ,           ,           ,           ,             ,            ,            ,            ,            ,             ,            ,          ,             ,             ,             ,"DI_VAL_EIJ(,,.T.,X)" ,            ,            ,"4"         ,           ,            ,           ,           ,            ,           ,         })

Aadd(o:aSX3,{,	'91',	'EIJ_ALAIPI',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'4',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'92',	'EIJ_ALRIPI',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'4',	,	,	,	,	,	,	})

//FSM        "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"  ,"X3_DESCRIC"  	,"X3_DESCSPA"  	,"X3_DESCENG" 	,"X3_PICTURE" ,"X3_VALID" ,"X3_USADO"  ,"X3_RELACAO" ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"    ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX"              ,"X3_CBOXSPA" ,"X3_CBOXENG" ,"X3_PICTVAR" ,"X3_WHEN"              ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
aAdd(o:aSX3,{             ,"93"       ,"EIJ_CALIPI" ,"C"       , 1           , 0           ,"Tipo Apur."   ,"Tipo Apur."   ,"Tipo Apur." ,"Tipo Apuração"  	,"Tipo Apuração","Tipo Apuração",""           ,""         ,BASICO_AVG  ,""           ,""      , 1         ,NOME+ORDEM+USO ,""         ,""           , ""         ,"S"         ,"A"         ,"R"         , ""          , ""         ,"1=Quantidade;2=Peso;" , ""          , ""          , ""          ,"DI_VAL_EIJ(,,.T.,X)"  , ""         , ""         , "4"        , "N"       ,            ,           ,           ,            ,           ,          } )

Aadd(o:aSX3,{,	'94',	'EIJ_ALUIPI',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'4',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'95',	'EIJ_QTUIPI',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'4',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'H1',	'EIJ_REG_PC',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'7',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'H2',	'EIJ_FUN_PC',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'7',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'H3',	'EIJ_FRB_PC',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'7',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'H4',	'EIJ_PRB_PC',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'7',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'H5',	'EIJ_TPAPIS',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'7',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'H6',	'EIJ_ALAPIS',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'7',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'H7',	'EIJ_REDPIS',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'7',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'H8',	'EIJ_ALUPIS',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'7',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'H9',	'EIJ_QTUPIS',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'7',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'I0',	'EIJ_ALACOF',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'7',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'I1',	'EIJ_REDCOF',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'7',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'I2',	'EIJ_ALUCOF',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'7',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,	'I3',	'EIJ_QTUCOF',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'7',	,	,	,	,	,	,	})
Aadd(o:aSX3,{,   	,	'EIJ_OPERAC',	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	,	'8',	,	,	,	,	,	,	})


//FSM - 10/05/11
//           "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"  ,"X3_DESCRIC"  	,"X3_DESCSPA"  	,"X3_DESCENG" 	,"X3_PICTURE" ,"X3_VALID"              ,"X3_USADO"    ,"X3_RELACAO" ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"            ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX"              ,"X3_CBOXSPA" ,"X3_CBOXENG" ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
aAdd(o:aSX3,{"EI6"        , "03"      , "EI6_CALIPI", "C"      , 1           , 0           ,"Tipo Apur."   , "Tipo Apur."  , "Tipo Apur.","Tipo Apuração"   ,"Tipo Apuração","Tipo Apuração", ""          ,"EI6Valid('EI6_CALIPI')", TODOS_MODULOS, ""          , ""     , 1         ,NOME+ORDEM+USO+OBRIGAT , ""        , ""          , ""         , "S"        , "A"        , "R"        , ""          , ""         , "1=Quantidade;2=Peso;", ""          , ""          , ""          , ""       , ""         , ""         , ""         , "N"       ,            ,           ,           ,            ,           ,          } )

//           "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"  ,"X3_DESCRIC" ,"X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID" ,"X3_USADO"  ,"X3_RELACAO" ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV","X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA" ,"X3_CBOXENG" ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
aAdd(o:aSX3,{             ,"04"       ,"EI6_DESCR"  ,          ,             ,             ,               ,               ,             ,             ,            ,            ,            ,           ,            ,             ,        ,           ,           ,           ,             ,            ,            ,            ,            ,             ,            ,          ,             ,             ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })
aAdd(o:aSX3,{             ,"05"       ,"EI6_TOTAL"  ,          ,             ,             ,               ,               ,             ,             ,            ,            ,            ,           ,            ,             ,        ,           ,           ,           ,             ,            ,            ,            ,            ,             ,            ,          ,             ,             ,             ,"lCalcIpi",            ,            ,            ,           ,            ,           ,           ,            ,           ,         })
aAdd(o:aSX3,{             ,"06"       ,"EI6_QTD_EM" ,          ,             ,             ,               ,               ,             ,             ,            ,            ,            ,           ,            ,             ,        ,           ,           ,           ,             ,            ,            ,            ,            ,             ,            ,          ,             ,             ,             ,"lCalcIpi",            ,            ,            ,           ,            ,           ,           ,            ,           ,         })
aAdd(o:aSX3,{             ,"07"       ,"EI6_IPIUNI" ,          ,             ,             ,               ,               ,             ,             ,            ,            ,            ,           ,            ,             ,        ,           ,           ,           ,             ,            ,            ,            ,            ,             ,            ,          ,             ,             ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })
aAdd(o:aSX3,{             ,"08"       ,"EI6_NCM"    ,          ,             ,             ,               ,               ,             ,             ,            ,            ,            ,           ,            ,             ,        ,           ,           ,           ,             ,            ,            ,            ,            ,             ,            ,          ,             ,             ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })


   ///////////////////////
   //Criação dos Folders//
   ///////////////////////
   //             "XA_ALIAS" ,"XA_ORDEM" ,"XA_DESCRIC" ,"XA_DESCSPA" ,"XA_DESCENG" ,"XA_PROPRI" 
     Aadd(o:aSXA,{"EIJ"      ,"8"        ,"ICMS"       ,"ICMS"       ,"ICMS"       ,"S"        })   

   ////////////////////////////////
   //Criação de Tabelas Genéricas//
   ////////////////////////////////
   //              "X5_FILIAL" ,"X5_TABELA" ,"X5_CHAVE"  ,"X5_DESCRI"            ,"X5_DESCSPA"        ,  "X5_DESCENG"
   //Aadd(o:aSx5, {""          ,"00"        ,"01"        ,"SERIES DE N. FISCAIS" ,"SERIES DE FACTURAS","INVOICE SERIES"})
   
   /////////////////////////
   //Criação de Parâmetros//
   /////////////////////////
   //             "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                    ,"X6_DSCSPA"                                     ,"X6_DSCENG"                                      ,"X6_DESC1" ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME"
   //Aadd(o:aSX6,{ "  "       ,"MV_AVG0146" ,"L"       ,"Habilita a nova rotina de estufagem no Sigaeec","Habilita a nova rotina de estufagem no Sigaeec","Habilita a nova rotina de estufagem no Sigaeec" ,""         ,""           ,""           ,""          ,""           ,""           ,".F."          ,".T."          ,".T."          ,".T."         ,".T."      })
   
   ///////////////////////                 
   //Criação de Gatilhos//
   ///////////////////////
   //            "X7_CAMPO"   ,"X7_SEQUENC" ,"X7_REGRA"        ,"X7_CDOMIN" ,"X7_TIPO", "X7_SEEK", "X7_ALIAS", "X7_ORDEM", "X7_CHAVE"              , "X7_CONDIC"            ,"X7_PROPRI
  //Aadd(o:aSx7,{" A1_CDRDES" ,"001"        ,"DUY->DUY_DESCRI" ,"A1_REGDES" ,"P"      , "S"      , "DUY"     , "1"       , "xFilial()+M->A1_CDRDES", " !Empty(M->A1_CDRDES)",  "S"})
   
   ///////////////////////////////
   //Criação de Consultas Padrão//
   ///////////////////////////////
   //           "XB_ALIAS" ,"XB_TIPO" ,"XB_SEQ" ,"XB_COLUNA" ,"XB_DESCRI"         ,"XB_DESCSPA"        ,"X5_DESCENG"        ,"XB_CONTEM"
   /*
   Aadd(o:aSXB,{ "EE9"     , "1"      ,"01"     ,"DB"        ,"Itens do embarque"   ,"Itens do embarque"   ,"Itens do embarque"   ,"EE9"                               })
   Aadd(o:aSXB,{ "EE9"     , "2"      ,"01"     ,"03"        ,"Prep.embarq. + Seq.e","Prep.embarq. + Seq.e","Prep.embarq. + Seq.e",""                                  })
   Aadd(o:aSXB,{ "EE9"     , "4"      ,"01"     ,"01"        ,"Codigo Item"         ,"Codigo Item"         ,"Codigo Item"         ,"EE9_COD_I"                         })
   Aadd(o:aSXB,{ "EE9"     , "4"      ,"01"     ,"02"        ,"Seq.Embarq."         ,"Seq.Embarq."         ,"Seq.Embarq."         ,"EE9_SEQEMB"                        })
   Aadd(o:aSXB,{ "EE9"     , "5"      ,"01"     ,""          ,""                    ,""                    ,""                    ,"EE9->EE9_COD_I"                    })
   Aadd(o:aSXB,{ "EE9"     , "5"      ,"02"     ,""          ,""                    ,""                    ,""                    ,"EE9->EE9_SEQEMB"                   })
   Aadd(o:aSXB,{ "EE9"     , "6"      ,"01"     ,""          ,""                    ,""                    ,""                    ,"EE9->EE9_PREEMB == EEC->EEC_PREEMB"})
   */

   ///////////////////////////////////
   //Carregamento do Help de Campos //
   ///////////////////////////////////
   //   **Em caso de Help de campo (F1) somente usar o aHelpProb com o Nome do campo**
   Aadd(o:aHelpProb,{"W3_GRUPORT",{"Grupo Regime Tributacao"}}) 
   Aadd(o:aHelpSol ,{"W3_GRUPORT",{"Grupo Regime Tributacao"}})
   
   Aadd(o:aHelpProb,{"EIJ_PO_NUM",{"Número do PO"}}) 
   Aadd(o:aHelpSol ,{"EIJ_PO_NUM",{"Número do PO"}})
   
   Aadd(o:aHelpProb,{"EIJ_CALCII",{"Calc. Expecífico II"}})
   Aadd(o:aHelpSol ,{"EIJ_CALCII",{"Calc. Expecífico II"}})
   
   
   Aadd(o:aHelpProb,{"EIJ_QTU_II",{"Qtde Unidade Especifica I"}})
   Aadd(o:aHelpSol ,{"EIJ_QTU_II",{"Qtde Unidade Especifica I"}})
   
   Aadd(o:aHelpProb,{"EIJ_ALU_II",{"Valor Unidade Especifica"}})
   Aadd(o:aHelpSol ,{"EIJ_ALU_II",{"Valor Unidade Especifica"}})
   

   
   ///////////////////////////
   //Exclusões de dicionário//
   ///////////////////////////
   // Necessário preencher o dicionário e colocar um array com os campos chave para encontrar o registro nesse dicionário.
   //             DICIONÁRIO CHAVE
   //aAdd(o:aDel,{"SXB"     ,{ "EE9"     , "1"      ,"01"     ,"DB"        ,  ,   ,   ,                              }})
   //aAdd(o:aDel,{"SX3"     ,{         ,       ,"EYG_FILIAL" ,       ,            ,            ,       ,       ,   ,      ,       ,        ,           ,          ,          ,               ,      ,          ,          ,         ,           ,          ,         ,          ,          ,          ,          ,        ,            ,            ,           ,        ,          ,          ,            ,      ,            ,           ,           ,            ,           ,         }})

   //Return cTexto - Pode ser retornado texto para o log do update.


// Pendências a serem tratadas - Bete - 21/01/10
// 1- Alterar o x2_unico da tabela EIJ, incluindo o campo EIJ_PO_NUM
// 2- Alterar a ordem do campo tipo de aliquota do cofins para aparecer antes da propria aliquota
// 3- Caso não haja o campo EIJ_CALIPI, incluí-lo com todos os dados 
// 4- Alterar o x3_relação do campo EIJ_ASSIPI, EIJ_ASSII

   
Return NIL