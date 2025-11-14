#INCLUDE "Average.ch"
/*
Funcao      : UITSMHQ0
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação de parametro para validação do purchase order com cambio antecipado.
Autor       : Marcos Roberto Ramos Cavini Filho
Data/Hora   : 14/01/2015
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UITSMHQ0(o)
*----------------------*

If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o| UITSMHQ0(o)   }}}  
   oUpd:cTitulo   := "Validação de Purchase Ordem com Cambio Antecipado"
   oUpd:cDescricao:= "Efetuado criação do novo parametro MV_EIC0059 para não permitir a alteração do Valor(W3_PRECO) e Quantidade(W3_QTDE) no Purchase Order quando possuir cambio antecipado liquidado."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

                                	

*-------------------------*
Static Function UITSMHQ0(o)
*-------------------------*
Local cFilSX6 :=XFILIAL("SX6") 
  
      //Criação de Parâmetros//
      //          "X6_FILIAL","X6_VAR"    ,"X6_TIPO" ,"X6_DESCRIC"                                         ,"X6_DSCSPA" ,"X6_DSCENG" ,"X6_DESC1"                                            ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"                                            ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME","X6_VALID","X6_INIT","X6_DEFPOR","X6_DEFSPA","X6_DEFENG"
      aADD(o:aSX6,{cFilSX6   ,"MV_EIC0059","L"       ,"Não permite alterar o valor e quantidade do P.O"    ,""          ,""          ,"quando possuir o cambio antecipado liquidado"        ,""           ,""           ,""                                                    ,""           ,""           ,".F."        ,".F."        ,".F."        ,"S"         ,"S"      ,""        ,""       ,""         ,""         ,""}) 
                
Return nil