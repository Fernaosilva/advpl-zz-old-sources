#Include 'Protheus.ch'
/*
Funcao      : UI744366
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 21/10/2013 :: 15:42
*/
*----------------------*
User Function UI744366(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UI744366(o)}} }
   oUpd:cTitulo     := "Criação do parâmetro MV_EIC0037"
   oUpd:cDescricao  := "Criação do parâmetro MV_EIC0037 que define se as Despesas Base ICMS devem ser "+;
                         "consideradas no campo 'Outras Despesas' na rotina de Recebimento de Importação (EICDI154)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UI744366(o)
*-------------------------*
   
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                   ,"X6_DSCSPA"                                      ,"X6_DSCENG"                                      ,"X6_DESC1"                                                                       ,"X6_DSCSPA1"                                                                    ,"X6_DSCENG1"                                                                     ,"X6_DESC2"   ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EIC0037" ,"L"      ,"Define se as Despesas Base ICMS devem ser ","Define se as Despesas Base ICMS devem ser ","Define se as Despesas Base ICMS devem ser ","consideradas no campo 'Outras Despesas' na rotina de Receb. Importação","consideradas no campo 'Outras Despesas' na rotina de Receb. Importação","consideradas no campo 'Outras Despesas' na rotina de Receb. Importação","(EICDI154)" ,"(EICDI154)" ,"(EICDI154)" ,".F."       ,".F."       ,".F."       ,".T."      ,".T."    })
   
Return NIL