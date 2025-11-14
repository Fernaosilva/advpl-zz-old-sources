/*
Funcao      : UETGUBFE
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 04/03/2013 - 15:38
*/
*----------------------*
User Function UETGUBFE(o) 
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UETGUBFE(o)}} }
   oUpd:cTitulo     := "Inclusão de validação do campo EYY_QUANT"
   oUpd:cDescricao  := "Inclusão de validação do campo EYY_QUANT para que o sistema valide a quantidade informada na vinculação da NF com o saldo disponível da mesma."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETGUBFE(o)
*-------------------------*
   
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_VALID"},2)
   o:TableData("SX3"  ,{"EYY_QUANT" ,"AE110ValNfRem('EYY_QUANT')"})
   
Return Nil