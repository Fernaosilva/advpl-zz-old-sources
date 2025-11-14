/*
Funcao      : UISDCJ34
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários
Autor       : Flavio D. Ricardo
Data/Hora   : 04/01/2011
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UISDCJ34(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UISDCJ34(o)}} }
   oUpd:cTitulo    := "Adequação do tamanho do campo WV_LOTE"
   oUpd:cDescricao := "Implementou-se a alteração na rotina de “Desembaraço” (EICDI502) alterando o tamanho do campo “Nro do Lote” (WV_LOTE) da tabela “SWV” de 15 para 10, compatibilizando o mesmo para ser usado em outros módulos."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UISDCJ34(o)
*-------------------------*

   ////////////////////////
   //Atualização do Campo//                                                                                                                    
   ////////////////////////
     
   Aadd(o:aSX3,{           ,           ,"WV_LOTE" ,          ,10             ,             ,               ,               ,                      ,              ,               ,                ,             ,            ,            ,                 ,        ,           ,                ,           ,             ,            ,            ,            ,            ,             ,            ,                  ,                    ,                  ,             ,          ,            ,            ,               ,        ,            ,           ,           ,            ,           ,         })

Return NIL