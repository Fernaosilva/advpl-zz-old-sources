#INCLUDE "Average.ch"
/*
Funcao      : UITQHEY4
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação de parametro para Centro de Custo
Autor       : Marcos Roberto Ramos Cavini Filho
Data/Hora   : 08/10/2014
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UITQHEY4(o)
*----------------------*

If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o| UITQHEY4(o)   }}}  
   oUpd:cTitulo   := "Criação do Parametro MV_GCUSTO"
   oUpd:cDescricao:= "Parâmetro que permite manipular o envio do Centro de Custo para o pedido de compras. Quando o parâmetro estiver ligado (.T.), se o campo W3_CTCUSTO existir, o conteúdo do mesmo será enviado para o pedido de compra e caso não exista será enviado o campo W3_CC. Se o parâmetro estiver desligado (.F.), o campo Centro de Custo será enviado em branco para o pedido de compras."
   
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

                                	

*-------------------------*
Static Function UITQHEY4(o)
*-------------------------*
Local cFilSX6 :=XFILIAL("SX6") 
  
      /////////////////////////                 
      //Criação de Parâmetros//
      /////////////////////////
      //          "X6_FILIAL","X6_VAR"    ,"X6_TIPO" ,"X6_DESCRIC"                                         ,"X6_DSCSPA" ,"X6_DSCENG" ,"X6_DESC1"                                            ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"                                            ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME","X6_VALID","X6_INIT","X6_DEFPOR","X6_DEFSPA","X6_DEFENG"
      aADD(o:aSX6,{cFilSX6   ,"MV_GCUSTO"  ,"L"      ,"T-Se o W3_CTCUSTO existir, será enviado o conteúdo" ,""          ,""          ,"do mesmo e caso não exista enviará o W3_CC. F-O si"  ,""           ,""           ,"stema enviará o centro de custo em branco."          ,""           ,""           ,".T."        ,".T."        ,".T."        ,"S"         ,"N"      ,""        ,""       ,""         ,""         ,""}) 

Return nil