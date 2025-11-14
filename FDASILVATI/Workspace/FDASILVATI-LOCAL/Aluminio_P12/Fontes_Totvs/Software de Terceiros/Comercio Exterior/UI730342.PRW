/*
Funcao      : UI730342()
Parametros  : Objeto de update PAI
Retorno     : NIL
Objetivos   : Criação do parâmetro MV_EIC0002 que possibilita alteração na Invoice quando o câmbio já foi 
              liquidado ou quando há pagamento antecipado.
Autor       : Tamires Daglio Ferreira
Data/Hora   : 09/08/2010
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UI730342(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI730342(o)}} }
   oUpd:cTitulo    := "Inclusão do parâmetro MV_EIC0002"
   oUpd:cDescricao := "Este Update implementa a inclusão do parâmetro MV_EIC0002 cujo conteúdo padrão é '.T.' que possibilitará alterar uma Invoice que se encontra na rotina do Desembaraço (EICDI500) mesmo quando o processo possuir câmbio liquidado ou adiantado. No entanto, a(s) parcela(s) no câmbio e no módulo Financeiro (SIGAFIN) deverão ser alteradas manualmente."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI730342(o)
*-------------------------*
   
   /////////////////////////
   //Criação de Parâmetros//
   /////////////////////////
o:TableStruct("SX6",{"X6_FILIAL"       ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                        ,"X6_DSCSPA"                                        ,"X6_DSCENG"                                        ,"X6_DESC1"                    ,"X6_DSCSPA1"    ,"X6_DSCENG1"  ,"X6_DESC2" ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME" })
        Aadd(o:aSX6,{ "  "             ,"MV_EIC0002" , "L"      , "Permite alteracao na Invoice quando ha pagamento" , "                                                ", "                                               " , "antecipado ou liquidado"    ,  ""            , ""           ,  ""       ,   ""        ,     ""      , ".T."       , ".T."       , ".T."       , "S"        , "N"      })

Return NIL
