/* - Cot.preços
Funcao      : UISDBBCR
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Felipe Sales Martinez
Data/Hora   : 
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UISDBBCR(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UISDBBCR(o)}}  }
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T. 

*-------------------------*
Static Function UISDBBCR(o)
*-------------------------*

//SI - Posicao do Item
Aadd(o:aSX3,{       ,           ,"W1_POSIT"        ,          ,             ,              ,                ,              ,            ,              ,            ,             ,              ,          ,           ,"SI400NUMPOITEM()",      ,         , ,        ,           ,          ,         ,          ,          ,          ,          ,        ,             ,            ,           ,        ,          ,          ,            ,      ,            ,           ,           ,            ,           ,         })

//           X7_CAMPO   ,X7_SEQUENC   ,X7_REGRA                        ,X7_CDOMIN   ,X7_TIPO ,X7_SEEK ,X7_ALIAS ,X7_ORDEM ,X7_CHAVE ,X7_CONDIC ,X7_PROPI                                                                                                                                                                   
//SI 
Aadd(o:aSx7,{"W1_CLASS" ,"001"        ,'SI400Tabela("Y1",M->W1_CLASS)' ,            ,        ,        ,         ,         ,         ,          ,         })

//Exclui o filtro da consulta padrao SYR
aAdd(o:aDel,{"SXB"     ,{ "SYR   "     , "6"      ,"01"     ,  "  "      ,  ,   ,   ,      ,                        }})


Return Nil