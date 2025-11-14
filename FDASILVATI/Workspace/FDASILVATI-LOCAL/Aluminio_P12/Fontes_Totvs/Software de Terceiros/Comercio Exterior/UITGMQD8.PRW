/*
Funcao      : UITGMQD8
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Raphael Rodrigues Ventura 
Data/Hora   : 18/01/2013 - 16:05
Revisao     : 
Obs.        :
*/   

*----------------------*
User Function UITGMQD8(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UITGMQD8(o)}} }
   oUpd:cTitulo    := "Criação do parâmetro MV_QBCFO"
   oUpd:cDescricao := "Criação do parâmetro MV_QBCFO que controla se as notas fiscais geradas no módulo SIGAEIC, levarão em consideração o Código Fiscal de Operações e Prestações de Serviços (CFOP) para realizar a quebra das mesmas."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITGMQD8(o)
*-------------------------*
   
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                    ,"X6_DSCSPA"                                     ,"X6_DSCENG"                                     ,"X6_DESC1"                                       ,"X6_DSCSPA1"                                     ,"X6_DSCENG1"                                     ,"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_QBCFO"   ,"L"      ,"Define se o CFOP será considerado como quebra ","Define se o CFOP será considerado como quebra ","Define se o CFOP será considerado como quebra ","de nota fiscal (.T. = Quebra, .F. = Não Quebra)","de nota fiscal (.T. = Quebra, .F. = Não Quebra)","de nota fiscal (.T. = Quebra, .F. = Não Quebra)",""        ,""          ,""          ,".T."       ,".T."       ,".T."       ,".T."      ,".T."    })

Return Nil