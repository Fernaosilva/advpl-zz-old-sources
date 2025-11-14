#INCLUDE "Average.ch"
/*
Funcao      : UITSJVQH
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação de paramentro para tratamento da compensação dos embarques com seus respectivos adiantamentos.
Autor       : Laercio G Souza Jr
Data/Hora   : 14/01/2015
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UITSJVQH(o)
*----------------------*

If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o| UITSJVQH(o)   }}}  
   oUpd:cTitulo   := "Embarque com invoice utilizando itens parciais"
   oUpd:cDescricao:= "Efetuado criação do novo parametro MV_EIC0057 que permite gravar embarques de importação com invoice utilizando itens parciais, não sendo necessario vincular todos os itens do processo a uma invoice."
   
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

                                	

*-------------------------*
Static Function UITSJVQH(o)
*-------------------------*
Local cFilSX6 :=XFILIAL("SX6") 
  
                
      //Criação de Parâmetros//
      //          "X6_FILIAL","X6_VAR"    ,"X6_TIPO" ,"X6_DESCRIC"                                         ,"X6_DSCSPA" ,"X6_DSCENG" ,"X6_DESC1"                                            ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"                                            ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME","X6_VALID","X6_INIT","X6_DEFPOR","X6_DEFSPA","X6_DEFENG"
      aADD(o:aSX6,{cFilSX6   ,"MV_EIC0057","L"       ,"Permite gravar embarques com invoices utilizando   ",""          ,""          ,"itens parciais, não sendo necessario vincular todos" ,""           ,""           ,"os itens do processo a uma invoice.                " ,""           ,""           ,".F."        ,".F."        ,".F."        ,"S"         ,"S"      ,""        ,""       ,""         ,""         ,""}) 
                
Return nil