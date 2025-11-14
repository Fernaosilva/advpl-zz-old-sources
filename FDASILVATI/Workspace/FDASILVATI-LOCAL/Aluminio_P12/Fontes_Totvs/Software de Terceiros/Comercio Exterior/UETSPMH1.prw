#Include 'Protheus.ch'
/*
Funcao      : UETSPMH1
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 15/06/2015 - 08:12
*/
*----------------------*
User Function UETSPMH1(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UETSPMH1(o)}} }
   oUpd:cTitulo     := "Ajuste na integração SIGAEEC x SIGAFIN para processos de Amostra"
   oUpd:cDescricao  := "Efetuado ajuste na integração SIGAEEC x SIGAFIN para processos de exportação de Amostra no Easy Export Control (SIGAEEC), alterando os campos 'Amostra' (EE7_AMOSTR) "+;
                       "e (EEC_AMOSTR) para permitir a geração de Pedido de Venda de um processo deste cenário no Faturamento (SIGAFAT)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETSPMH1(o)
*-------------------------*
   
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_VALID"                                   ,"X3_RELACAO"  ,"X3_BROWSE","X3_INIBRW"                ,"X3_CBOX"                                               },2)
   o:TableData("SX3"  ,{"EE7_AMOSTR","PERTENCE('124').AND.AP100CRIT('EE7_AMOSTR')","'2'"         ,"N"        ,                           ,"1=Sim – Sem Faturamento;2=Não;4=Sim – Com Faturamento" })
   o:TableData("SX3"  ,{"EE7_VM_AMO",                                             ,              ,"S"        ,"AP102IniBrw('EE7_AMOSTR')",                                                        })
   o:TableData("SX3"  ,{"EEC_AMOSTR","PERTENCE('124').AND.AE100CRIT('EEC_AMOSTR')","'2'"         ,"N"        ,                           ,"1=Sim – Sem Faturamento;2=Não;4=Sim – Com Faturamento" })
   o:TableData("SX3"  ,{"EEC_VM_AMO",                                             ,              ,"S"        ,"AP102IniBrw('EEC_AMOSTR')",                                                        })
   
Return NIL