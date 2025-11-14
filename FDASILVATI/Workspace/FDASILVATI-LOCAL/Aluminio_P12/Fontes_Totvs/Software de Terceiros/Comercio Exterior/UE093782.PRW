/*
Funcao      : UE093782
Objetivos   : Inclusão de validação no campo EYU_QTD
Autor       : Diogo Felipe dos Santos
Data/Hora   : 19/06/12 - 15:45
*/
*----------------------*
User Function UE093782(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UE093782(o)}} }
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UE093782(o)
*-------------------------*
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO"   ,"X3_VALID"},2)
   o:TableData("SX3"  ,{"EYU"       ,"EYU_QTD"    ,"Positivo()"})
   o:TableData("SX3"  ,{"EYU"       ,"EYU_QTDPRO" ,'Positivo() .AND. AE109VlFabr("EYU_QTDPRO")'})
   
   
//Return cTexto - Pode ser retornado texto para o log do update.