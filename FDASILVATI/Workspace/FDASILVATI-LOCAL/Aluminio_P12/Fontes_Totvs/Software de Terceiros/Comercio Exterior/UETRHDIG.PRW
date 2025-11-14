/*
Funcao      : UETRHDIG
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Lucas Raminelli
Data/Hora   : 07/01/2015 - 07:30
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UETRHDIG(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EDC,{|o|UETRHDIG(o)}} }
   oUpd:cTitulo   := "Novo parâmetro MV_EEC0041"
   oUpd:cDescricao:= "Este Update implementa o parâmetro “MV_EEC0041” no Dicionário de Dados SX6 para sempre bloquear, sem a necessidade de responder a pergunta, se deseja vincular um embarque a uma carta de crédito caso não haja saldo disponível na carta de crédito. "
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Trade-Easy.")
EndIf
Return .T.                 

*-------------------------*
Static Function UETRHDIG(o)
*-------------------------*
  
   //            X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                     ,"X6_DSCSPA"                                      ,"X6_DSCENG"                             ,"X6_DESC1" ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA","X6_CONTENG","X6_PROPRI" ,"X6_PYME"
   Aadd(o:aSX6,{ "  "       ,"MV_EEC0041" ,"L"       ,"Desabilita a pergunta se deseja vincular um "  ,"embarque a uma carta de crédito caso não haja" ,"saldo disponível na carta de crédito"  ,""         ,""           ,""           ,""          ,""           ,""           ,".F."        ,".F."       ,".F."       ,"S"         ,"N"     ,,,,, })
   
   
Return NIL