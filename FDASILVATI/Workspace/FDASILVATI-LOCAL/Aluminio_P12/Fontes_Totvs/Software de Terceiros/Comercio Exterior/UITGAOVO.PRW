/*
Funcao      : UITGAOVO
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : TAMIRES DAGLIO FERREIRA
Data/Hora   : 31/10/2012
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UITGAOVO(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UITGAOVO(o)}} }
   oUpd:cTitulo    := "Inclusão do parâmetro MV_EIC0019"
   oUpd:cDescricao := "Implementou-se a melhoria na rotina de Controle de Cambio (EICAP100) do módulo SIGAEIC através da criação do parâmetro  MV_EIC0019 que irá controlar a geração de movimento bancário para título PA, independente da parametrização do SIGAFIN."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITGAOVO(o)
*-------------------------*
   
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                         ,"X6_DESC1"                                           ,"X6_DESC2"    ,"X6_DSCSPA","X6_DSCENG","X6_DSCSPA1","X6_DSCENG1","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EIC0019" ,"L"      ,"Parâmetro que indica se será gerada movimentação "  ,"bancária para PA, independente da parametrização "  ,"do SIGAFIN"  ,""         ,""         ,""          ,""          ,""          ,""          ,".T."       ,".T."       ,".T."       ,".T."      ,".T."    })
    
Return .T.