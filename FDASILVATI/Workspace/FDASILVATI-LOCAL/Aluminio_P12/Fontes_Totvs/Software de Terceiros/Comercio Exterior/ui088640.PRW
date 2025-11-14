/*
Funcao      : UI088640
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Inclusão do campo W9_VLORIGI que guardará o valor original da invoice.
Autor       : Tamires Daglio Ferreira
Data/Hora   : 30/08/11
*/

*----------------------*
User Function UI088640(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UI088640(o)}} }
   oUpd:cTitulo   := "Inclusão do parâmetro MV_EIC0013"
   oUpd:cDescricao := "Este Update implementa a melhoria que consiste na inclusão do parâmetro MV_EIC0013 na rotina de 'manutenção do desembaraço' (EICDI502) permitindo habilitar o envio da cotação da data de emissão da invoice. Ao incluir um desembaraço com uma Invoice, o sistema gera o título do tipo INV no 'Financeiro' (SIGAFIN), e o parâmetro MV_EIC0013 irá permitir enviar a cotação referente a data de emissão desta invoice, ao invés de enviar a taxa que é apresentada na capa da Invoice."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UI088640(o)
*-------------------------*
  
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                     ,"X6_DSCSPA"  ,"X6_DSCENG"  ,"X6_DESC1"                    ,"X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EIC0013" ,"L"      ,"Habilita geração de título INV com a cotação da",""           ,""           ,"data de emissão da invoice"  ,""          ,""          ,""        ,""          ,""          ,".T."       ,".T."       ,".T."       ,".T."      ,".T."    })
   
Return NIL