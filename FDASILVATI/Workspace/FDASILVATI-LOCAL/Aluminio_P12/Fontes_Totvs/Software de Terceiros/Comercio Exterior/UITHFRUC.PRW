/*
Funcao      : UITHFRUC
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Habilitar a alteração do campo WZ_RED_ICM
Autor       : Flavio D. Ricardo
Data/Hora   : 14/05/2013
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UITHFRUC(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITHFRUC(o)}} }
   oUpd:cTitulo := "Alteração do campo 'WZ_RED_ICM'"
   oUpd:cDescricao := "Esta rotina tem o objetivo de habilitar a edição das propriedades tamanho/decimal do campo 'WZ_RED_ICM' via configurador."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITHFRUC(o)
*-------------------------*
   
   o:TableStruct("SX3",{"X3_CAMPO"  , "X3_RESERV"})
   o:TableData("SX3"  ,{"WZ_RED_ICM", TAM+DEC    })
  
Return