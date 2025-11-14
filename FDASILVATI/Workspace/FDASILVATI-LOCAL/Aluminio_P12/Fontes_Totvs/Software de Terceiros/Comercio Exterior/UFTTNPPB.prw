/*
Funcao      : UFTTNPPB
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 09/10/2015 :: 11:09
*/
*----------------------*
User Function UFTTNPPB(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EFF,{|o|UFTTNPPB(o)}} }
   oUpd:cTitulo     := "Refinanciamento de Contratos de Financiamento de Importação (REFINIMP)"
   oUpd:cDescricao  := "Implementada melhoria no Easy Financing para refinanciamento de contratos de financiamento de Importação (REFINIMP) "+;
                       "que consiste em disponibilizar o botão “Refinanciar” na tela manutenção de contratos (EFFEX401). Um evento a pagar de "+;
					   "principal (700), que representa a divida com o banco no contrato de financiamento de importação (FINIMP), pode ser "+;
					   "vinculado a um outro contrato FINIMP, negociado com outras condições, para liquidação da divida do contrato de financiamento atual."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UFTTNPPB(o)
*-------------------------*

   o:TableStruct("SIX",{ "INDICE","ORDEM" ,"CHAVE"                                                                                                                  ,"DESCRICAO"                                                               ,"DESCSPA"                                                                 ,"DESCENG"                                                                 ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ"})
   o:TableData("SIX"  ,{"EF3"    ,"A"     ,"EF3_FILIAL+EF3_TPMOOR+EF3_CONTOR+EF3_BAN_OR+EF3_PRACOR+EF3_SQCNOR+EF3_CDEVOR+EF3_PARCOR+EF3_IVIMOR+EF3_LINOR+EF3_CODEVE","Tipo Modulo + Nr. Contrato + Agenc.Fecha + Praca + Seq Contrato + Cod."  ,"Tipo Modulo + Nr. Contrato + Agenc.Fecha + Praca + Seq Contrato + Cod."  ,"Tipo Modulo + Nr. Contrato + Agenc.Fecha + Praca + Seq Contrato + Cod."  ,"S"      ,""   ,""         ,""        })

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"          ,"X3_TITSPA"          ,"X3_TITENG"          ,"X3_DESCRIC"                 ,"X3_DESCSPA"                 ,"X3_DESCENG"                  ,"X3_PICTURE","X3_VALID","X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EF3"       ,"70"      ,"EF3_TPMOOR","C"      ,1           ,0           ,"Tp Modulo Origem"   ,"Tp Modulo Origem"   ,"Tp Modulo Origem"   ,"Tipo do Modulo Origem"      ,"Tipo do Modulo Origem"      ,"Tipo do Modulo Origem"       ,""          ,""        ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC    ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EF3"       ,"71"      ,"EF3_CONTOR","C"      ,15          ,0           ,"Nr.Contr Origem"    ,"Nr.Contr Origem"    ,"Nr.Contr Origem"    ,"Nr. Contrato de Origem"     ,"Nr. Contrato de Origem"     ,"Nr. Contrato de Origem"      ,""          ,""        ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC    ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EF3"       ,"72"      ,"EF3_BAN_OR","C"      ,3           ,0           ,"Banco Origem"       ,"Banco Origem"       ,"Banco Origem"       ,"Banco de Origem"            ,"Banco de Origem"            ,"Banco de Origem"             ,""          ,""        ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC    ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EF3"       ,"73"      ,"EF3_PRACOR","C"      ,10          ,0           ,"Praca Origem"       ,"Praca Origem"       ,"Praca Origem"       ,"Praca de Origem"            ,"Praca de Origem"            ,"Praca de Origem"             ,""          ,""        ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC    ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EF3"       ,"74"      ,"EF3_SQCNOR","C"      ,2           ,0           ,"Seq Contr Origem"   ,"Seq Contr Origem"   ,"Seq Contr Origem"   ,"Seq. Contrato de Origem"    ,"Seq. Contrato de Origem"    ,"Seq. Contrato de Origem"     ,""          ,""        ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC    ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EF3"       ,"75"      ,"EF3_CDEVOR","C"      ,3           ,0           ,"Cd Evento Origem"   ,"Cd Evento Origem"   ,"Cd Evento Origem"   ,"Cod. Evento de Origem"      ,"Cod. Evento de Origem"      ,"Cod. Evento de Origem"       ,""          ,""        ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC    ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EF3"       ,"76"      ,"EF3_PARCOR","C"      ,2           ,0           ,"Parcela Origem"     ,"Parcela Origem"     ,"Parcela Origem"     ,"Parcela de Origem"          ,"Parcela de Origem"          ,"Parcela de Origem"           ,""          ,""        ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC    ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EF3"       ,"77"      ,"EF3_IVIMOR","C"      ,15          ,0           ,"Inv Imp Origem"     ,"Inv Imp Origem"     ,"Inv Imp Origem"     ,"Inv. Importacao de Origem"  ,"Inv. Importacao de Origem"  ,"Inv. Importacao de Origem"   ,""          ,""        ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC    ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EF3"       ,"78"      ,"EF3_LINOR" ,"C"      ,4           ,0           ,"Linha Origem"       ,"Linha Origem"       ,"Linha Origem"       ,"Linha de Origem"            ,"Linha de Origem"            ,"Linha de Origem"             ,""          ,""        ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC    ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })

   o:TableStruct("HELP" ,{"NOME"      ,"PROBLEMA"                                                    ,"SOLUCAO"})
   o:TableData("HELP"   ,{"EF3_TPMOOR","Tipo do Modulo Origem"                                       ,""                                                                     })
   o:TableData("HELP"   ,{"EF3_CONTOR","Numero do Contrato de Origem"                                ,""                                                                     })
   o:TableData("HELP"   ,{"EF3_BAN_OR","Banco de Origem"                                             ,""                                                                     })
   o:TableData("HELP"   ,{"EF3_PRACOR","Praca de Origem"                                             ,""                                                                     })
   o:TableData("HELP"   ,{"EF3_SQCNOR","Sequencia do Contrato de Origem"                             ,""                                                                     })
   o:TableData("HELP"   ,{"EF3_CDEVOR","Codigo do Evento de Origem"                                  ,""                                                                     })
   o:TableData("HELP"   ,{"EF3_IVIMOR","Invoice de Importacao de Origem"                             ,""                                                                     })
   o:TableData("HELP"   ,{"EF3_LINOR" ,"Linha de Origem"                                             ,""                                                                     })
   o:TableData("HELP"   ,{"EF3_PARCOR","Parcela de Origem"                                           ,""                                                                     })
   
   o:TableData("HELP"   ,{"EFF0000001","Evento encontra-se liquidado e não é possível efetuar a vinculação solicitada.","Necessário estornar a liquidação do evento."                                                 })
   o:TableData("HELP"   ,{"EFF0000002","Evento associado a um contrato de refinanciamento que já está em andamento."   ,"Necessário retirar a data de inicio de juros do contrato destino para estornar a liquidação."})
   o:TableData("HELP"   ,{"EFF0000003","Existem vinculações de contratos para refinanciamento pendentes de gravação."  ,"É necessário salvar as alterações deste contrato antes de prosseguir."                       })
   o:TableData("HELP"   ,{"EFF0000004","Número de Contrato de Financiamento de Importação inválido."                   ,"Informe um Número de Contrato de Financiamento de Importação válido."                        })
   o:TableData("HELP"   ,{"EFF0000005","Não é possivel efetuar manutenção neste evento, pois o mesmo possui vinculação de contratos para refinanciamento.","É necessário efetuar o estorno da vinculação do contrato de refinanciamento para prosseguir com a manutenção."})

Return NIL