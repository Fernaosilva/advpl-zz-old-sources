/*
Funcao      : UITEJICW
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : TAMIRES DAGLIO FERREIRA
Data/Hora   : 20/01/2012
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UITEJICW(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UITEJICW(o)}} }
   oUpd:cTitulo    := "Despesa base de imposto como acréscimo da adição"
   oUpd:cDescricao := "Este Update Implementa uma alteração na rotina de Recebimento de Importação (EICDI154) para que em um desembaraço que contenha uma despesa base de imposto, o sistema faça o rateio da despesa para cada adição no momento de gerar a nota fiscal primeira. Para essa alteração foi criado o parâmetro MV_EIC0016 no Easy Import Control(SIGAEIC)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITEJICW(o)
*-------------------------*
   
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                              ,"X6_DSCSPA"                              ,"X6_DSCENG"                              ,"X6_DESC1"                 ,"X6_DSCSPA1"               ,"X6_DSCENG1"               ,"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EIC0016" ,"L"      ,"Habilita o rateio de despesa base de "   ,"Habilita o rateio de despesa base de "  ,"Habilita o rateio de despesa base de "  ,"imposto como acréscimo"   ,"imposto como acréscimo"   ,"imposto como acréscimo"   ,""        ,""          ,""          ,".T."       ,".T."       ,".T."       ,".T."      ,".T."    })
    
Return .T.