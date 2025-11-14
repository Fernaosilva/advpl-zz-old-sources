#INCLUDE "Average.ch"
/*
Funcao      : UITRIJPY
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação de parametro para a Cotação de Preço
Autor       : Marcos Roberto Ramos Cavini Filho
Data/Hora   : 29/12/2014 18:15
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UITRIJPY(o)
*----------------------*

If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o| UITRIJPY(o)   }}}  
   oUpd:cTitulo   := "Criação do Parametro MV_EIC0052"
   oUpd:cDescricao:= "Parâmetro criado para permitir a manipulação da quebra na cotação. Caso seja .T. a quebra será realizado por Código (WS_COD_I), ou seja, se existir dois itens iguais será realizado a soma dos mesmos e se .F. a mesma será feita por Código + Data de Entrega (WS_COD_I+WS_DTNECES), portanto, caso exista o mesmo produto com datas diferentes, o sistema irá apresentar uma linha para cada produto com sua respectiva data de necessidade." 
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

                                	

*-------------------------*
Static Function UITRIJPY(o)
*-------------------------*
Local cFilSX6 :=XFILIAL("SX6") 
  
      /////////////////////////                 
      //Criação de Parâmetros//
      /////////////////////////
      //          "X6_FILIAL","X6_VAR"    ,"X6_TIPO" ,"X6_DESCRIC"                                                                                                    ,"X6_DSCSPA" ,"X6_DSCENG" ,"X6_DESC1"                                            ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"                                 ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME","X6_VALID","X6_INIT","X6_DEFPOR","X6_DEFSPA","X6_DEFENG"
      aADD(o:aSX6,{cFilSX6   ,"MV_EIC0052"  ,"L"        ,"Caso seja .T. a quebra na cotação será feita"                                                                         ,""          ,""          ,"somente por código e se .F. será por código"              ,""           ,""           ," + data de entrega"                                                    ,""           ,""           ,".T."        ,".T."        ,".T."        ,"S"         ,"N"      ,""        ,""       ,""         ,""         ,""}) 

Return nil