/*
Funcao      : UITFZVKK
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 23/10/2012 : 11:33
*/
*----------------------*
User Function UITFZVKK(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITFZVKK(o)}} }
   oUpd:cTitulo     := "Ajuste no campo EWU_DES_SI"
   oUpd:cDescricao  := "Efetuado ajuste no campo 'Moeda' (EWU_DES_SI) para que o mesmo carregue corretamente a descrição da moeda do registro."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITFZVKK(o)
*-------------------------*
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_RELACAO"                                                       },2)
   o:TableData("SX3"  ,{"EWU_DES_SI","Posicione('SYF',1,xFilial('SYF')+WORKEWU->EWU_MOEDA,'YF_DESC_SI')"})
 
Return Nil