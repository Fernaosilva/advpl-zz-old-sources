/*
Funcao      : UITGWFCB
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 15/03/2013 :: 10:59
*/
*----------------------*
User Function UITGWFCB(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITGWFCB(o)}} }
   oUpd:cTitulo     := "Criação de gatilho para o campo YB_BASEIMP"
   oUpd:cDescricao  := "Criação de gatilho para o campo YB_BASEIMP para que o sistema gatilhe automaticamente o campo YB_BASECUS como 'Sim'."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITGWFCB(o)
*-------------------------*
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_TRIGGER"})
   o:TableData("SX3"  ,{"YB_BASEIMP","S"         })
   
   o:TableStruct("SX7",{"X7_CAMPO"  ,"X7_SEQUENC","X7_REGRA","X7_CDOMIN" ,"X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC","X7_PROPRI"})
   o:TableData("SX7"  ,{"YB_BASEIMP","001"       ,"'1'"       ,"YB_BASECUS","P"      ,"N"      ,""        ,""        ,""        ,"M->YB_BASEIMP == '1'"         ,"S"        })
      
Return NIL