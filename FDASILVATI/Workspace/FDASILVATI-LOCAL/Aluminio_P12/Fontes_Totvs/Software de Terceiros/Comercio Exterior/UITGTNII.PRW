/*
Funcao      : UITGTNII
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Raphael Rodrigues Ventura
Data/Hora   : 25/02/2013 - 15:43
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UITGTNII(o) 
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITGTNII(o)}} }
   oUpd:cTitulo := "Criação do parametro MV_EIC0025"
   oUpd:cDescricao := "Criação do parametro MV_EIC0025 com o objetivo de selecionar os tipos de NFEs que contemplarão as despesas de variação cambial. (EICDI154 e EICDI554)"
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITGTNII(o)
*-------------------------*
   
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                    ,"X6_DSCSPA"                                     ,"X6_DSCENG"                                     ,"X6_DESC1"                               ,"X6_DSCSPA1"                             ,"X6_DSCENG1"                             ,"X6_DESC2"                                 ,"X6_DSCSPA2"                               ,"X6_DSCENG2"                               ,"X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EIC0025" ,"C"      ,"Selecao dos tipos de nfes que contemplarão as ","Selecao dos tipos de nfes que contemplarão as ","Selecao dos tipos de nfes que contemplarão as ","despesas de variação cambial. Posições:","despesas de variação cambial. Posições:","despesas de variação cambial. Posições:","Complementar,Unica,Custo e Transferencia.","Complementar,Unica,Custo e Transferencia.","Complementar,Unica,Custo e Transferencia.","NNSN"       ,"NNSN"     ,"NNSN"      ,".T."      ,".T."    })

Return Nil