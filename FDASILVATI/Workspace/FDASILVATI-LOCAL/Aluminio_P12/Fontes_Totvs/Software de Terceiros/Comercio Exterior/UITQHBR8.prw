/*
Funcao      : UITQHBR8
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Marcos Roberto Ramos Cavini Filho - MCF
Data/Hora   : 10/09/2014 :: 16:30
*/
*----------------------*
User Function UITQHBR8(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITQHBR8(o)}} }
   oUpd:cTitulo     := "Criação de Help para a Rotina de Solicitação de numerário"
   oUpd:cDescricao  := "Criação de Help para a rotina de Embarque (EICNU400) para que seja utilizado na validação de inclusão de despesas, "+;
                       "quando o processo já estiver encerrado ou seja com a data de encerramento (W6_DT_ENCE) preenchida."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITQHBR8(o)
*-------------------------*
  
   o:TableStruct("HELP" ,{"NOME"          ,"PROBLEMA"                                                                ,"SOLUCAO"                                              })
   o:TableData("HELP"   ,{"EASY0000000001","Não  foi possível incluir a despesa, pois o processo já esta encerrado." ,"Favor retirar a data de encerramento (W6_DT_ENCE)."})
   
Return NIL