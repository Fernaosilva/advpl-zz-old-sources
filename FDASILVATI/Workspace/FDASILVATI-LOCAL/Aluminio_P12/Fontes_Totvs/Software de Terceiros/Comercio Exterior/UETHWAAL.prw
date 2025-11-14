#Include 'Protheus.ch'
/*
Funcao      : UETHWAAL
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 24/01/2014 :: 17:09
*/
*----------------------*
User Function UETHWAAL(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UETHWAAL(o)}} }
   oUpd:cTitulo     := "Alterado X3_USADO do campo EEQ_FINNUM"
   oUpd:cDescricao  := "Efetuado ajuste no campo EEQ_FINNUM para a rotina de Câmbio (EECAF200) para permitir ao usuario utilizar este "+;
                          "campo em customizações."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETHWAAL(o)
*-------------------------*
   
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_USADO"   })
   o:TableData("SX3"  ,{"EEQ_FINNUM",TODOS_MODULOS})
   
Return NIL