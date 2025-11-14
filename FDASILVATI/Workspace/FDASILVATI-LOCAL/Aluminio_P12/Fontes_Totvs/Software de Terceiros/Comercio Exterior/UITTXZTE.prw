#INCLUDE "Average.ch"
/*
Funcao      : UITTXZTE
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Alteração de casas decimais dos campos de porcentagem da SY6
Autor       : Marcos Roberto Ramos Cavini Filho
Data/Hora   : 21/01/2016
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UITTXZTE(o)
*----------------------*

If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o| UITTXZTE(o)   }}}  
   oUpd:cTitulo   := "Alteração dos Campos de Porcentagem na Condição de Pagamento (SY6)"
   oUpd:cDescricao:= "Este update permite alterar o tamanho de casas decimais dos campos de porcentagens(%) de parcela na condição de pagamento."
   
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 
                           	

*-------------------------*
Static Function UITTXZTE(o)
*-------------------------*
Local nI := 0

For nI := 1 To 10
	
	o:TableStruct("SX3",{"X3_CAMPO"              ,"X3_RESERV"})
	o:TableData("SX3"  ,{"Y6_PERC_"+STRZERO(nI,2),DEC        })
	 
Next

Return nil