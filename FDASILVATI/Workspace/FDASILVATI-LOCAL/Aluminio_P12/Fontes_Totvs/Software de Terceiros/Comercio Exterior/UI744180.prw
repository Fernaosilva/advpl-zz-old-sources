#Include 'Protheus.ch'
/*
Funcao      : UI744180
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 26/09/2013 :: 14:44
*/
*----------------------*
User Function UI744180(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UI744180(o)}} }
   oUpd:cTitulo     := "Ajuste no X3_USADO do campo A2_ID_FBFN"
   oUpd:cDescricao  := "Ajuste no X3_USADO do campo 'Identificac.' (A2_ID_FBFN) para que o mesmo seja utilizado em todos os módulos."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UI744180(o)
*-------------------------*
   
   o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_USADO"    },2)
   o:TableData("SX3"  ,{"A2_ID_FBFN" ,TODOS_MODULOS })
  
Return NIL
