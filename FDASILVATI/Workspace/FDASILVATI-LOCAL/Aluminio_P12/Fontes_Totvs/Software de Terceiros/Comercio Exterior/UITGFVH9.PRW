/*
Funcao      : UITGFVH9
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Raphael Rodrigues Ventura 
Data/Hora   : 04/12/2012 - 12:21
Revisao     : 
Obs.        : Update para criação do parametro MV_TxCust
*/   

*----------------------*
User Function UITGFVH9(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UITGFVH9(o)}} }
   oUpd:cTitulo    := "Inclusão do parametro MV_TXCUST"
   oUpd:cDescricao := "Implementada a melhoria no Relatório de Custos. Ao informar o campo tipo data neste parametro, o sistema irá procurar essa informação e buscará a taxa da moeda estrangeira, e assim, converter a despesa FOB do relatório pela taxa correta"
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITGFVH9(o)
*-------------------------*
   
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                         ,"X6_DSCSPA"                                          ,"X6_DSCENG"                                          ,"X6_DESC1"                  ,"X6_DSCSPA1"                  ,"X6_DSCENG1"                  ,"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_TXCUST"  ,"C"      ,"Campo data a ser utilizado para a busca da taxa do ","Campo data a ser utilizado para a busca da taxa do ","Campo data a ser utilizado para a busca da taxa do ","relatório de custo"        ,"relatório de custo"          ,"relatório de custo"          ,""        ,""          ,""          ,""          ,""          ,""          ,".T."      ,".T."    })

Return Nil