#INCLUDE "Average.ch"
/*
Funcao      : USTUGESE
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação de parametro para Envio de Informação do Importador para o SIGAESS 
Autor       : Marcos Roberto Ramos Cavini Filho
Data/Hora   : 15/01/2016
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function USTUGESE(o)
*----------------------*

If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {ESS,{|o| USTUGESE(o)   }}}  
   oUpd:cTitulo   := "Criação do Parâmetro MV_ESS0025"
   oUpd:cDescricao:= "Parâmetro que permite manipular o envio do CNPJ do importador para o campo EJW_CGC na integração de processos SIGAEIC x SIGAESS.
   
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                        	

*-------------------------*
Static Function USTUGESE(o)
*-------------------------*
Local cFilSX6 :=XFILIAL("SX6") 
  
      /////////////////////////                 
      //Criação de Parâmetros//
      /////////////////////////
      //          "X6_FILIAL","X6_VAR"      ,"X6_TIPO" ,"X6_DESCRIC"                                   ,"X6_DSCSPA" ,"X6_DSCENG" ,"X6_DESC1"                                    ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"                   ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME","X6_VALID","X6_INIT","X6_DEFPOR","X6_DEFSPA","X6_DEFENG"
      aADD(o:aSX6,{cFilSX6   ,"MV_ESS0025"  ,"L"       ,"Habilita o envio do CNPJ do importador para"  ,""          ,""          ,"o campo EJW_CGC na integração de processos"  ,""           ,""           ,"SIGAEIC x SIGAESS."         ,""           ,""           ,".F."        ,".F."        ,".F."        ,"S"         ,"N"      ,""        ,""       ,""         ,""         ,""}) 

Return nil