/* - PLI
Funcao      : UISDBBUK
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Felipe Sales Martinez
Data/Hora   : 
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UISDBBUK(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UISDBBUK(o)}}  }
   oUpd:cTitulo    := "Ajustes na rotina P.L.I."
   oUpd:cDescricao :=  "Este Update implementa a alteração dos campos “Natur. Oper.” (WP_NAT_LSI) na tabela “Capa de Licença de Importação” (SWP) e o campo “Natur. Oper.”(W4_NAT_LSI) na tabela “Capa de Preparação de Licença de importação” (SW4) referentes a rotina de “Confecção(Manutenção) de P.L.I.”(EICGI400.PRW)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T. 

*-------------------------*
Static Function UISDBBUK(o)
*-------------------------*

//FSM - 10/11/2010 -
SX3->(DBSETORDER(2))
SX3->(DBSEEK(AVKEY("W4_ATO_CON","X3_CAMPO")))
cUsado :=SX3->X3_USADO
cRESERV:=SX3->X3_RESERV
cNoUsa :="€€€€€€€€€€€€€€€"
IF SX3->(DBSEEK(AVKEY("W4_FILIAL","X3_CAMPO")))
   cNoUsa :=SX3->X3_USADO
ENDIF          


//FSM - 12/11/2010 - Alterado Usado e Browse do Campo 'W4_NAT_LSI'
aAdd(o:aSX3,{             ,           ,"W4_NAT_LSI"  ,          ,             ,             ,               ,               ,            ,              ,               ,                ,            ,            ,cNoUsa      ,            ,        ,           ,           ,           ,             ,            ,"N"         ,            ,            ,             ,            ,          ,             ,             ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })

//FSM - 12/11/2010 - Alterado Browse do Campo 'WP_NAT_LSI'
aAdd(o:aSX3,{             ,           ,"WP_NAT_LSI"  ,          ,             ,             ,               ,               ,            ,              ,               ,                ,            ,            ,            ,            ,        ,           ,           ,           ,             ,            ,"N"         ,            ,            ,             ,            ,          ,             ,             ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })  

Return Nil