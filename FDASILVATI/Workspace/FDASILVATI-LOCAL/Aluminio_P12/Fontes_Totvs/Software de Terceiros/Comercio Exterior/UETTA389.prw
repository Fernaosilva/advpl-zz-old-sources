#INCLUDE "Average.ch"
/*
Funcao      : UETTA389
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação de paramentro para permitir geração de nota fical de devolução.
Autor       : Laercio G Souza Jr
Data/Hora   : 03/08/2015
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UETTA389(o)
*----------------------*

If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o| UETTA389(o)   }}}  
   oUpd:cTitulo   := "Geração de Nota Fiscal de Devolução"
   oUpd:cDescricao:= "Efetuado criação do parametro MV_EEC0045 que permite a geração da nota fiscal de devolução quando um processo estiver embarcado e com parcelas de cambio liquidados."
   
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

                                	

*-------------------------*
Static Function UETTA389(o)
*-------------------------*
Local cFilSX6 :=XFILIAL("SX6") 
  
                
      //Criação de Parâmetros//
      //          "X6_FILIAL","X6_VAR"    ,"X6_TIPO" ,"X6_DESCRIC"                                      ,"X6_DSCSPA" ,"X6_DSCENG" ,"X6_DESC1"                                            ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"                                            ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME","X6_VALID","X6_INIT","X6_DEFPOR","X6_DEFSPA","X6_DEFENG"
      aADD(o:aSX6,{cFilSX6   ,"MV_EEC0045","L"       ,"Permite gerar NF de Devolução para processos    ",""          ,""          ,"embarcados e com câmbio liquidado, (.T.) ou (.F.). " ,""           ,""           ,"                                                   " ,""           ,""           ,".F."        ,".F."        ,".F."        ,"S"         ,"N"      ,""        ,""       ,""         ,""         ,""}) 
                
Return nil