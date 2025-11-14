/*
Funcao      : UETGLYLN
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 15/01/2013 :: 17:54
*/
*----------------------*
User Function UETGLYLN(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UETGLYLN(o)}} }
   oUpd:cTitulo     := "Ajuste no gatilho do campo 'EEC_EMBAFI'"
   oUpd:cDescricao  := "Ajuste no gatilho do campo 'EEC_EMBAFI' para que o sistema efetue o calculo de cubagem corretamente ao selecionar uma embalagem."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETGLYLN(o)
*-------------------------*

   o:TableStruct("SX7",{"X7_CAMPO"  ,"X7_SEQUENC","X7_REGRA"             },1)
   o:TableData("SX7"  ,{"EEC_EMBAFI","001"       ,"AP100CUBAGEM(.T.,'Q')"})
 
Return 