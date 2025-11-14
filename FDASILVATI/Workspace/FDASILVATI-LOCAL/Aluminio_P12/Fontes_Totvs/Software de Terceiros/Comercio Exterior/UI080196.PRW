/*
Funcao      : UI080196
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Jean Victor Rocha
Data/Hora   : 05/01/10
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UI080196(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o| UI080196(o)}} }
   oUpd:cTitulo    := "Inclusão do Parâmetro MV_DESC_PO"
   oUpd:cDescricao := "Este Update implementa  o parâmetro 'MV_DESC_PO' na rotina de Purchase Order (EICPO400), que possibilitará a alteração da descrição do item. O conteúdo padrão do parâmetro é 'I - inglês', impossibilitando usuários normais (não administradores) de fazer alterações. Caso seja necessário mudar o conteúdo, escolha entre as seguintes opções de descrição: 'I' - descrição Inglês; 'P' – descrição Português; 'GI' – descrição L.I.. Esta implementação irá proporcionar ao usuário facilidade ao realizar a manutenção da rotina."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI080196(o)
*-------------------------*
   o:TableStruct("SX6",{"X6_FILIAL"       ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                        ,"X6_DSCSPA"                                         ,"X6_DSCENG"                                    ,"X6_DESC1"                    ,"X6_DSCSPA1"                  ,"X6_DSCENG1"                   ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME" })                
           Aadd(o:aSX6,{ "  "             ,"MV_DESC_PO" ,"C"       ,"Seleciona o tipo de descricao no Item da PO"       ,"Seleciona o tipo de descricao no Item da PO"      ,"Seleciona o tipo de descricao no Item da PO"   ,"I=Ingles;P=Port.;GI=Desc LI.","I=Ingles;P=Port.;GI=Desc LI.","I=Ingles;P=Port.;GI=Desc LI." ,""          ,""           ,""           ,"I"          ,"I"          ,"I"          ,"S"         ,"N"      })

Return NIL