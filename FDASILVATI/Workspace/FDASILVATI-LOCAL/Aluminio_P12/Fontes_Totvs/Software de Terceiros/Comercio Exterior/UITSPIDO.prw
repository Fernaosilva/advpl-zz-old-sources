#INCLUDE "Average.ch"
/*
Funcao      : UITSPIDO
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação do parametro para exclusão de conversão de unidades.
Autor       : Marcos Roberto Ramos Cavini Filho
Data/Hora   : 15/06/2015
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UITSPIDO(o)
*----------------------*

If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EDC,{|o| UITSPIDO(o)}}}  
   oUpd:cTitulo   := "Criação do parâmetro MV_EDC0012."
   oUpd:cDescricao:= "Efetuado criação do novo parametro MV_EDC0012 que permite a exclusão da conversão de unidades quando vinculada á um ato concessorio."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

                             	
*-------------------------*
Static Function UITSPIDO(o)
*-------------------------*
Local cFilSX6 :=XFILIAL("SX6") 
  
      //Criação de Parâmetros//
      //          "X6_FILIAL","X6_VAR"    ,"X6_TIPO" ,"X6_DESCRIC"                                         ,"X6_DSCSPA" ,"X6_DSCENG" ,"X6_DESC1"                                            ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"                                            ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME","X6_VALID","X6_INIT","X6_DEFPOR","X6_DEFSPA","X6_DEFENG"
      aADD(o:aSX6,{cFilSX6   ,"MV_EDC0012","L"       ,"Parametro que permite a exclusão da conversão "     ,""          ,""          ,"de unidades quando vinculada á um ato concessorio."  ,""           ,""           ,""                                                    ,""           ,""           ,".F."        ,".F."        ,".F."        ,"S"         ,"S"      ,""        ,""       ,""         ,""         ,""}) 
                
Return nil