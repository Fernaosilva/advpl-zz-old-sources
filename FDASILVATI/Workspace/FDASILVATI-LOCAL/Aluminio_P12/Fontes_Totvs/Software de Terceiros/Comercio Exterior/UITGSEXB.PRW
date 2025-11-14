/*
Funcao      : UITGSEXB
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Raphael Rodrigues Ventura
Data/Hora   : 21/02/2013 - 18:19
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UITGSEXB(o) 
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITGSEXB(o)}} }
   oUpd:cTitulo := "Criação dos parâmetros MV_EIC0023 e MV_EIC0024."
   oUpd:cDescricao := "Efetuado ajuste na rotina de  Solicitação de Numerário (EICNU400)para que, ao liberar um numerário de embarque"+; 
                      " o sistema gere títulos provisórios referente a despesa liberada. Com isso, foi necessário a criação dos parâmetros"+;
                      " MV_EIC0023 e MV_EIC0024, sendo que o primeiro tem o objetivo de habilitar esta nova funcionalidade, e o segundo informar"+;
                      " a data de vencimento do título a ser gerado"
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITGSEXB(o)
*-------------------------*
   
   o:TableStruct("SX6",{"X6_FILIAL","X6_VAR"    ,"X6_TIPO","X6_DESCRIC"                               ,"X6_DSCSPA"                                ,"X6_DSCENG"                                ,"X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EIC0023","L"      ,"Habilita títulos provisórios de numerário","Habilita títulos provisórios de numerário","Habilita títulos provisórios de numerário",""        ,""          ,""          ,""        ,""          ,""          ,".T."       ,".T."       ,".T."       ,".T."      ,".T."    })
   
   o:TableStruct("SX6",{"X6_FILIAL","X6_VAR"    ,"X6_TIPO","X6_DESCRIC"                                  ,"X6_DSCSPA"                                   ,"X6_DSCENG"                                   ,"X6_DESC1"                        ,"X6_DSCSPA1"                      ,"X6_DSCENG1"                      ,"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EIC0024","C"      ,"Campo data a ser utilizado no vencimento dos","Campo data a ser utilizado no vencimento dos","Campo data a ser utilizado no vencimento dos","títulos provisórios de numerário","títulos provisórios de numerário","títulos provisórios de numerário",""        ,""          ,""          ,"dDatabase" ,"dDatabase" ,"dDatabase" ,".T."      ,".T."    })      
   
Return Nil