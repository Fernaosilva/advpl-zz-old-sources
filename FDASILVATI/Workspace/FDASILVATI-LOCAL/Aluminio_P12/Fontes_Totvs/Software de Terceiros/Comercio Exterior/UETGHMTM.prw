/*
Funcao      : UETGHMTM
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 13/12/2012
*/
*----------------------*
User Function UETGHMTM(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UETGHMTM(o)}} }
   oUpd:cTitulo     := "Ajuste no gatilho do campo EEQ_PGT"
   oUpd:cDescricao  := "Ajuste no gatilho do campo EEQ_PGT para que ao informar a data de fechamento de câmbio, o sistema gatilhe corretamente o valor de de taxa cambial e valor em R$."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETGHMTM(o)
*-------------------------*

   o:TableStruct("SX7",{"X7_CAMPO" ,"X7_SEQUENC","X7_CONDIC"           },1)
   o:TableData("SX7",  {"EEQ_PGT"  ,"004"       ,""                    })
 
Return 