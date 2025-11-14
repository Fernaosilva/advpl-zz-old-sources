/*
Funcao      : UITFVZQ2
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Raphael Rodrigues Ventura
Data/Hora   : 27/09/2012 - 14:34:49
Revisao     : 
Obs.        : Alteração do tamanho campo EWZ_EMAIL para 50, conforme cadastro de Despachantes.
*/
*----------------------*
User Function UITFVZQ2(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITFVZQ2(o)}} }
   //oUpd:cTitulo   := "Integração com Despachante M-11".
   //oUpd:cDescricao:= "Ajuste do tamanho do campo de e-mail na Integração do Despachante (EWZ)".
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITFVZQ2(o)
*-------------------------*

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO" ,"X3_TAMANHO"})
   o:TableData("SX3"  ,{"EWZ"       ,"EWZ_EMAIL",50          })

Return ()