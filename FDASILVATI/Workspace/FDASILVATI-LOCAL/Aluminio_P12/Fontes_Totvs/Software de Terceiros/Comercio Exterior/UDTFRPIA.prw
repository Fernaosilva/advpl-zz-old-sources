/*
Funcao      : UDTFRPIA
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 30/08/2012 - 11:00
*/
*----------------------*
User Function UDTFRPIA(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EDC,{|o|UDTFRPIA(o)}} }
   oUpd:cTitulo     := "Alteração do campo 'Deduz Perc?' (ED0_DEDUZP)"
   oUpd:cDescricao  := "Ajuste no campo 'Deduz Perc?' (ED0_DEDUZP) para que o mesmo possa ser alterado nos Atos Concessórios de modalidades Isenção e Suspensão."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UDTFRPIA(o)
*-------------------------*
   
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_WHEN"},2)
   o:TableData("SX3"  ,{"ED0_DEDUZP",""       })
   
Return Nil