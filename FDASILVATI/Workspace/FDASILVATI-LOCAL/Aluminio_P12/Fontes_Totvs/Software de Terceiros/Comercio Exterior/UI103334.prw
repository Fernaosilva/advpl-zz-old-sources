#Include 'Protheus.ch'
/*
Funcao      : UI103334
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 14/10/2013 :: 16:01 
*/
*----------------------*
User Function UI103334(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UI103334(o)}} }
   oUpd:cTitulo    := "Calculo de frete do PO por peso bruto"
   oUpd:cDescricao := "Este Update implementa uma melhoria na rotina de Purchase Order (PO) com a criação do parâmetro 'MV_EIC0012' para que o sistema utilize o peso bruto dos itens no cadastro de produto como fator para cálculo do frete e geração do titulo no módulo Financeiro(SIGAFIN)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UI103334(o)
*-------------------------*

   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                             ,"X6_DSCSPA"                                              ,"X6_DSCENG"                                               ,"X6_DESC1"                                     ,"X6_DSCSPA1"                                  ,"X6_DSCENG1"                                   ,"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EIC0012" ,"L"      ,"Define se o peso bruto do item no pré-cálculo será","Define se o peso bruto do item no pré-cálculo será","Define se o peso bruto do item no pré-cálculo será","utilizado para calculo do valor de frete","utilizado para calculo do valor de frete","utilizado para calculo do valor de frete",""         ,""            ,""           ,".F."         ,".F."        ,".F."        ,".T."       ,".T."    })
   
Return NIL