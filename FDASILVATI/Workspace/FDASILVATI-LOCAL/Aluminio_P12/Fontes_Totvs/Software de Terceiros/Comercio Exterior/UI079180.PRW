/*
Funcao      : UI079180
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Jean Victor Rocha
Data/Hora   : 18/09/2009
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UI079180(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI079180(o)}} }
   oUpd:cTitulo    := "Alteração no Campo W6_TIPODOC"
   oUpd:cDescricao := "Este Update implementa a adequação do combobox do campo “Tipo Dcto” (W6_TIPODOC) no dicionário, alterando assim os itens do menu disponível na rotina de Desembaraço para atender aos itens existentes na versão corrente do SISCOMEX."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI079180(o)
*-------------------------*

   ////////////////////////
   //Atualização do Campo//                                                                                                                    
   ////////////////////////  
   Aadd(o:aSX3,{"SW6"        ,"50"       ,"W6_TIPODOC" ,          ,             ,             ,               ,               ,                      ,              ,               ,                ,             ,            ,            ,                 ,        ,           ,                ,           ,             ,            ,            ,            ,            ,             ,            ,"1=Manifesto Carga;2=Termo Entrada;3=DTA;4=MIC/DTA" ,"1=Manifiesto Carga;2=Termino Entrada;3=DTA;4=MIC/DTA" ,"1=Load manifest;2=Inflow term;3=DTA;4=MIC/DTA" ,             ,          ,            ,            ,               ,        ,            ,           ,           ,            ,           ,         })

Return NIL