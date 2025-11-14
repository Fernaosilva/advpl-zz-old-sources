/*
Funcao      : UI724845
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Jean Victor Rocha
Data/Hora   : 
Revisao     : 
Obs.        : Parametro MV_RAT_INL, tipo de rateio do INLAND.
*/
*-----------------------*
User Function UI724845(o)
*-----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UI724845(o)}} }
   oUpd:cTitulo   := "Inclusão do Parâmetro 'MV_RAT_INL'"
   oUpd:cDescricao := "Este Update implementa a Inclusão do parâmetro 'MV_RAT_INL' utilizado na rotina de 'Embarque', responsável pela seleção do tipo de rateio para o Inland, tendo como opções: 1-Rateio por FOB; 2-Rateio por PESO."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI724845(o)
*-------------------------*

   //Criação do parametro de controle de rateio do INLAND. Onde o conteudo do parametro:
   //        1  = Rateio por FOB (padrão)
   //        2  = Rateio por Peso
   o:TableStruct("SX6",{"X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                             ,"X6_DSCSPA"                                     ,"X6_DSCENG"                               ,"X6_DESC1" ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"             ,"X6_DSCSPA2"           ,"X6_DSCENG2"           ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME" })
           Aadd(o:aSX6,{ "  "       ,"MV_RAT_INL" ,"N"       ,"Seleciona o tipo de Rateio do INLAND"   ,"Seleciona o tipo de Rateio do INLAND"          ,"Seleciona o tipo de Rateio do INLAND"    ,""         ,""           ,""           ,"1-Por FOB;2-Por Peso" ,"1-Por FOB;2-Por Peso" ,"1-Por FOB;2-Por Peso" ,"1"          ,"1"          ,"1"          ,"S"         ,"N"      })   

Return NIL