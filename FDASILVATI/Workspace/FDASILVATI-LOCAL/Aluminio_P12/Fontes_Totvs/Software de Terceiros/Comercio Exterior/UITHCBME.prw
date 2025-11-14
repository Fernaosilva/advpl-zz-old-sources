/*
Funcao      : UITHCBME 
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 15/04/2013 - 10:35
*/
*----------------------*
User Function UITHCBME(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITHCBME(o)}} }
   oUpd:cTitulo     := "Ajuste do campo 'EWZ_EMAIL'"
   oUpd:cDescricao  := "Ajuste do tamanho do campo 'EWZ_EMAIL' para que o sistema gatilhe o e-mail do despachante corretamente na rotina 'Integração Despachante'."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITHCBME(o)
*-------------------------*
   
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_TAMANHO"},2)
   o:TableData("SX3"  ,{"EWZ_EMAIL" ,50          })
   
Return