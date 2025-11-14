/*
Funcao      : UETGOLP0
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 30/01/2013 :: 10:57
*/
*----------------------*
User Function UETGOLP0(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UETGOLP0(o)}} }
   oUpd:cTitulo     := "Ajuste na validação do campo EEC_VIAGEM"
   oUpd:cDescricao  := "Ajuste na validação do campo EEC_VIAGEM para que o sistema permita informar outras viagens, sem vínculo com a embaração informada."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETGOLP0(o)
*-------------------------*
 
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_VALID"},2)
   o:TableData("SX3"  ,{"EEC_VIAGEM",""        })
  
Return