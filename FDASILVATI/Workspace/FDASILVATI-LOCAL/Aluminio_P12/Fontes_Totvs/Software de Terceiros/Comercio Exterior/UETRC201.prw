#INCLUDE "Average.ch"
/*
Funcao      : UETRC201
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação de paramentro para tratamento da compensação dos embarques com seus respectivos adiantamentos.
Autor       : Laercio G Souza Jr
Data/Hora   : 14/01/2015
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UETRC201(o)
*----------------------*

If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o| UETRC201(o)   }}}  
   oUpd:cTitulo   := "Compensação de titulo do embarque"
   oUpd:cDescricao:= "Efetuado criação do novo parametro MV_EEC0042 que tem como objetivo permitir a compensação dos embarques de exportação com seus respectivos adiantamentos."
   
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

                                	

*-------------------------*
Static Function UETRC201(o)
*-------------------------*
Local cFilSX6 :=XFILIAL("SX6") 
  
                
      //Criação de Parâmetros//
      //          "X6_FILIAL","X6_VAR"    ,"X6_TIPO" ,"X6_DESCRIC"                                         ,"X6_DSCSPA" ,"X6_DSCENG" ,"X6_DESC1"                                            ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"                                            ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME","X6_VALID","X6_INIT","X6_DEFPOR","X6_DEFSPA","X6_DEFENG"
      aADD(o:aSX6,{cFilSX6   ,"MV_EEC0042","L"       ,"Permite a compensação dos embarques que possuam    ",""          ,""          ,"adiantamento, valores .T. ou .F.                   " ,""           ,""           ,"                                                   " ,""           ,""           ,".F."        ,".F."        ,".F."        ,"S"         ,"N"      ,""        ,""       ,""         ,""         ,""}) 
                
Return nil