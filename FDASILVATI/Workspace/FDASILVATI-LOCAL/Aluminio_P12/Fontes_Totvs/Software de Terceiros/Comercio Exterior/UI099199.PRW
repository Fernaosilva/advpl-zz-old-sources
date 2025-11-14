/*
Funcao      : UI099199
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criar parametro para definição de remetente nos e-mail enviados com AvPrint.
*/

*----------------------*
User Function UI099199(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o| UI099199(o)}} }
   oUpd:cTitulo    := "Inclusão do Parâmetro 'MV_AVPNT_U'"
   oUpd:cDescricao := "Esta rotina cria parâmetro para definição do remetente dos e-mails enviados pela rotina 'Impressão do PO'."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI099199(o)
*-------------------------*

 
   //           "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                               ,"X6_DSCSPA"                                ,"X6_DSCENG"                                ,"X6_DESC1" ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME", X6_VALID, X6_INIT, X6_DEFPOR, X6_DEFSPA, X6_DEFENG
   Aadd(o:aSX6,{ "  "       ,"MV_AVPNT_U" ,"L"       ,"Utiliza e-mail do usuário ao enviar o PO?","Utiliza e-mail do usuário ao enviar o PO?","Utiliza e-mail do usuário ao enviar o PO?",""         ,""           ,""           ,""          ,""           ,""           ,".T."        ,".T."        ,".T."        ,"S"         ,"N"      ,""       ,""      ,""        ,""        ,""         })
   
   
Return NIL
