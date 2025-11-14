#Include 'Protheus.ch'
/*
Funcao      : UE744241
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 24/10/2013 - 11:35
*/
*----------------------*
User Function UE744241(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UE744241(o)}} }
   oUpd:cTitulo     := "Criação do Pergunte 'EECFFC01' e Índice 14 da tabela EEQ"
   oUpd:cDescricao  := "Criação do Pergunte 'EECFFC01' e do Índice 14 da tabela EEQ para a implementação do Relatório de FFC na rotina de Manutenção de FFC (EECAF300)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UE744241(o)
*-------------------------*
   
   o:TableStruct("SX1",{"X1_GRUPO"  ,"X1_ORDEM"  ,"X1_PERGUNT"    ,"X1_PERSPA" ,"X1_PERENG"   ,"X1_VARIAVL" ,"X1_TIPO" ,"X1_TAMANHO"  ,"X1_DECIMAL" ,"X1_PRESEL"   ,"X1_GSC","X1_VALID"     ,"X1_VAR01","X1_DEF01" ,"X1_DEFSPA1"  ,"X1_DEFENG1" ,"X1_CNT01" ,"X1_VAR02" ,"X1_DEF02" ,"X1_DEFSPA2"  ,"X1_DEFENG2"  ,"X1_CNT02" ,"X1_VAR03" ,"X1_DEF03" ,"X1_DEFSPA3"  ,"X1_DEFENG3" ,"X1_CNT03" ,"X1_VAR04" ,"X1_DEF04" ,"X1_DEFSPA4"  ,"X1_DEFENG4"  ,"X1_CNT04","X1_VAR05"  ,"X1_DEF05" ,"X1_DEFSPA5" ,"X1_DEFENG5"  ,"X1_CNT05" ,"X1_F3","X1_PYME" ,"X1_GRPSXG" ,"X1_HELP","X1_PICTURE","X1_IDFIL"})
   o:TableData("SX1"  ,{"EECFFC01 " ,"01"        ,"Nro. FFC"      ,""          ,""            ,"MV_CH1"     ,"C"       ,7             ,0            ,""            ,"G"   	 ,""            ,"MV_PAR01",""         ,""            ,""           ,""         ,""         ,""         ,""            ,""            ,""         ,""         ,""         ,""            ,""           ,""         ,""         ,""         ,""            ,""           ,""         ,""          ,""         ,""           ,""            ,""         ,"EEQ"  ,""        ,""          ,""        ,"@!"         ,""        })
   o:TableData("SX1"  ,{"EECFFC01 " ,"02"        ,"Banco"         ,""          ,""            ,"MV_CH2"     ,"C"       ,3             ,0            ,""            ,"G"   	 ,""            ,"MV_PAR02",""         ,""            ,""           ,""         ,""         ,""         ,""            ,""            ,""         ,""         ,""         ,""            ,""           ,""         ,""         ,""         ,""            ,""           ,""         ,""          ,""         ,""           ,""            ,""         ,"SA6"  ,""        ,""          ,""        ,"@!"         ,""        })
   o:TableData("SX1"  ,{"EECFFC01 " ,"03"        ,"Agencia"       ,""          ,""            ,"MV_CH3"     ,"C"       ,5             ,0            ,""            ,"G"   	 ,""            ,"MV_PAR03",""         ,""            ,""           ,""         ,""         ,""         ,""            ,""            ,""         ,""         ,""         ,""            ,""           ,""         ,""         ,""         ,""            ,""           ,""         ,""          ,""         ,""           ,""            ,""         ,""     ,""        ,""          ,""        ,"@!"         ,""        })
   o:TableData("SX1"  ,{"EECFFC01 " ,"04"        ,"Conta"         ,""          ,""            ,"MV_CH4"     ,"C"       ,10            ,0            ,""            ,"G"   	 ,""            ,"MV_PAR04",""         ,""            ,""           ,""         ,""         ,""         ,""            ,""            ,""         ,""         ,""         ,""            ,""           ,""         ,""         ,""         ,""            ,""           ,""         ,""          ,""         ,""           ,""            ,""         ,""     ,""        ,""          ,""        ,"@!"         ,""        })
   o:TableData("SX1"  ,{"EECFFC01 " ,"05"        ,"Cred.Ext. De"  ,""          ,""            ,"MV_CH5"     ,"D"       ,08            ,0            ,""            ,"G"   	 ,""            ,"MV_PAR05",""         ,""            ,""           ,""         ,""         ,""         ,""            ,""            ,""         ,""         ,""         ,""            ,""           ,""         ,""         ,""         ,""            ,""           ,""         ,""          ,""         ,""           ,""            ,""         ,""     ,""        ,""          ,""        ,"@D"         ,""        })
   o:TableData("SX1"  ,{"EECFFC01 " ,"06"        ,"Cred.Ext. Até" ,""          ,""            ,"MV_CH6"     ,"D"       ,08            ,0            ,""            ,"G"   	 ,""            ,"MV_PAR05",""         ,""            ,""           ,""         ,""         ,""         ,""            ,""            ,""         ,""         ,""         ,""            ,""           ,""         ,""         ,""         ,""            ,""           ,""         ,""          ,""         ,""           ,""            ,""         ,""     ,""        ,""          ,""        ,"@D"         ,""        })
   
   
   o:TableStruct("SIX",{ "INDICE","ORDEM" ,"CHAVE"                                  ,"DESCRICAO"                     ,"DESCSPA"                        ,"DESCENG"                        ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ"})
   o:TableData("SIX"  ,{"EEQ"    ,"E"     ,"EEQ_FILIAL+EEQ_FFC+EEQ_BANC+EEQ_AGEN+EEQ_NCON"  ,"Nr.FFC+Banco+Agencia+Conta"  ,"Nr.FFC+Banco+Agencia+Conta"  ,"Nr.FFC+Banco+Agencia+Conta"  ,"U"       ,""   ,""          ,""        })
   
   
Return NIL
