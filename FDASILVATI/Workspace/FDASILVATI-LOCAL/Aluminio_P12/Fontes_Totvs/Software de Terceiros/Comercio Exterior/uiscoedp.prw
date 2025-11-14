#include  "Average.ch"
/*
Funcao      : UISCOEDP
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : INCLUSÃO NO SX9
Autor       : Tamires Daglio Ferreira
Data/Hora   : 23/06/2010 11:50
Revisao     : 
Obs.        : 
*/

*-------------------------*
User Function UISCOEDP(o)
*-------------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UISCOEDP(o)}} }
   oUpd:cTitulo    := "Relacionamento entre Via de Transp. e P .O. no SX9"
   oUpd:cDescricao  := "Este Update faz a inclusão de um relacionamento no Dicionário de Dados SX9, que possibilitará o bloqueio de via de transporte na inclusão ou alteração de um P.O. No módulo Configurador (SIGACFG) é possível selecionar a tabela desejada para a realização do bloqueio automático."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UISCOEDP(o)
*-------------------------*
o:TableStruct("SX9",{ "X9_DOM" , "X9_IDENT", "X9_CDOM" , "X9_EXPDOM", "X9_EXPCDOM" , "X9_PROPRI" , "X9_LIGDOM" , "X9_LIGCDOM" , "X9_CONDSQL" , "X9_USEFIL" , "X9_ENABLE" })
        //          "X9_DOM"   ,"X9_IDENT" ,"X9_CDOM"  ,"X9_EXPDOM" ,"X9_EXPCDOM"  ,"X9_PROPRI"  ,"X9_LIGDOM"  ,"X9_LIGGDOM"  ,"X9_CONDSQL"  ,"X9_USEFIL"  ,"X9_ENABLE"
        Aadd(o:aSX9,{"SYQ"     , "003"     ,"SW2"      ,"YQ_VIA"    ,"W2_TIPO_EM"  ,"S"          ,"1"          ,"N"           ,""            ,"S"          ,"S"         })

Return NIL