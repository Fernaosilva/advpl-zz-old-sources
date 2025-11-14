/*
Funcao      : UITFRKJ9
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Raphael Rodrigues Ventura
Data/Hora   : 29/08/2012 - 12:38:49
Revisao     : 
Obs.        : Alteração do campo SW4_COD_MSG para Real e alteração da regra do gatilho do campo SW4_COD_MSG para que não corte o conteudo do campo SW4_VM_DESG
*/
*----------------------*
User Function UITFRKJ9(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITFRKJ9(o)}} }
   oUpd:cTitulo     := ""
   oUpd:cDescricao  := ""
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITFRKJ9(o)
*-------------------------*
   
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_CONTEXT"},2)
   o:TableData("SX3"  ,{"W4_COD_MSG","R"})
   
   o:TableStruct("SX7",{"X7_CAMPO"  ,"X7_SEQUENC","X7_REGRA"                             ,"X7_CDOMIN" ,"X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE"                      ,"X7_CONDIC","X7_PROPRI"})
   o:TableData("SX7"  ,{"W4_COD_MSG","001"       ,"M->W4_VM_DESG:=MSMM(SY7->Y7_TEXTO,65)","W4_VM_DESG","P"      ,"S"      ,"SY7"     ,"1"       ,"xFilial('SY7')+M->W4_COD_MSG",""         ,"S"        }) 
  
Return
