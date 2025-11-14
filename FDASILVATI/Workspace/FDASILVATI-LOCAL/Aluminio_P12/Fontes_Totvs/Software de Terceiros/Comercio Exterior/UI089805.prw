/*
Funcao      : UI089805
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 14/10/2011
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UI089805(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI089805(o)}} }
   oUpd:cTitulo    := "Ajuste no gatilho do campo W4_COD_MSG"
   oUpd:cDescricao := "Este Update implementa melhoria na rotina Manutenção P.l.i. (EICGI400) com o ajuste no gatilho do campo Cód MSG (W4_COD_MSG) para que o sistema busque a descrição da mensagem corretamente e exiba no campo Complem (W4_VM_DESG)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UI089805(o)
*-------------------------*
   
o:TableStruct("SX7",{"X7_CAMPO"  ,"X7_SEQUENC","X7_REGRA"                                 },1)
o:TableData("SX7"  ,{"W4_COD_MSG","001"        ,"M->W4_VM_DESG:=MSMM(SY7->Y7_TEXTO,60)"})

Return Nil