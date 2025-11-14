/*
Funcao      : UITGHZY9
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Raphael Rodrigues Ventura 
Data/Hora   : 17/12/2012 - 12:21
Revisao     : 
Obs.        : Update para criação do parametro MV_EIC0020
*/   

*----------------------*
User Function UITGHZY9(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UITGHZY9(o)}} }
   oUpd:cTitulo    := "Inclusão do parametro MV_EIC0020"
   oUpd:cDescricao := "Implementada a melhoria na geração dos titulos de invoice em relação a taxa. Se houver alteração no campo W9_TX_FOB, com o parametro MV_EIC0020 com conteudo .F., o sistema irá regerar os títulos. Com o parametro MV_EIC0020 com conteudo .T., o sistema não irá regerar os titulos."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITGHZY9(o)
*-------------------------*
   
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"      ,"X6_TIPO","X6_DESCRIC"                                         ,"X6_DSCSPA"                                          ,"X6_DSCENG"                                          ,"X6_DESC1"                             ,"X6_DSCSPA1"                           ,"X6_DSCENG1"                                     ,"X6_DESC2"                        ,"X6_DSCSPA2"                    ,"X6_DSCENG2"                     ,"X6_CONTEUD"   ,"X6_CONTSPA"   ,"X6_CONTENG"   ,"X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EIC0020"  ,"L"      ,"Define se o sistema ira regerar titulos de invoice ","Define se o sistema ira regerar titulos de invoice ","Define se o sistema ira regerar titulos de invoice ","quando a taxa da invoice for alterada","quando a taxa da invoice for alterada","quando a taxa da invoice for alterada"          ,".F. = Regera .T. = Não regera." ,".F. = Regera .T. = Não regera." ,".F. = Regera .T. = Não regera." ,".F."          ,".F."          ,".F."          ,".T."      ,".T."    })

Return Nil