/*
Funcao      : UITHJO56
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 06/06/2013 : 11:03
*/
*----------------------*
User Function UITHJO56(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITHJO56(o)}} }
   oUpd:cTitulo     := "Ajuste de alteração do campo 'Preço' (W3_PRECO)"
   oUpd:cDescricao  := "Efetuado ajuste no campo 'Preço' (W3_PRECO) para que o sistema permita a alteração deste campo referente a itens " + CHR(13)+CHR(10) +;
                       "na fase 'Purchase Order' quando os mesmos estão parcialmente embarcados."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITHJO56(o)
*-------------------------*
 
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_WHEN"              },2)
   o:TableData("SX3"  ,{"W3_PRECO"  ,"PO400WHEN('W3_PRECO')"})

Return