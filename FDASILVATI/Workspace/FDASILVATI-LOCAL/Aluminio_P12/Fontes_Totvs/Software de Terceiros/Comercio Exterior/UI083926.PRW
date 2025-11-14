/*
Funcao      : UI083926
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Parâmetro "MV_EIC0006" que define (T)se será permitido o mesmo número de contrato para várias parcelas de adiantamento.
Autor       : Tamires Daglio Ferreira
Data/Hora   : 01/09/11
*/

*----------------------*
User Function UI083926(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI083926(o)}} }
   oUpd:cTitulo    := "Contrato de Parcelas de Adiantamento"
   oUpd:cDescricao :=  "Este Update implementa a melhoria na rotina de Controle de Câmbio (EICAP100) com a criação do parâmetro MV_EIC0006 que define se um mesmo número de contrato de câmbio pode ser utilizado em diferentes parcelas de diferentes processos."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.              

*-------------------------*
Static Function UI083926(o)
*-------------------------*
  
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                        ,"X6_DSCSPA"  ,"X6_DSCENG"  ,"X6_DESC1"                         ,"X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EIC0006" ,"L"      ,"Permite um mesmo número de contrato de cambio para",""           ,""           ,"várias parcelas de adiantamento"  ,""          ,""          ,""        ,""          ,""          ,".T."       ,".T."       ,".T."       ,""         ,""    })
  
Return o:cTexto