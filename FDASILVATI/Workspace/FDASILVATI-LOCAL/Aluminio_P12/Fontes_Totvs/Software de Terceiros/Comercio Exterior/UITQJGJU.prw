#INCLUDE "Average.ch"
/*
Funcao      : UITQJGJU
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação de paramentro para tratamento na geração de Nota Fiscal
Autor       : Laercio G Souza Jr
Data/Hora   : 17/12/2014
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UITQJGJU(o)
*----------------------*

If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o| UITQJGJU(o)   }}}  
   oUpd:cTitulo   := "Geração de Nota Fiscal "
   oUpd:cDescricao:= "Efetuado criação do novo parametro MV_EIC0051 que tem como objetivo controlar se o sistema deve desconsidar o valor de uma despesa incluida no processo, quando tiver sua configuração igual a 'Base Imposto = SIM e Base ICMS = NAO' do valor da Base de Icms do processo."
   
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

                                	

*-------------------------*
Static Function UITQJGJU(o)
*-------------------------*
Local cFilSX6 :=XFILIAL("SX6") 
  
                
      //Criação de Parâmetros//
      //          "X6_FILIAL","X6_VAR"    ,"X6_TIPO" ,"X6_DESCRIC"                                         ,"X6_DSCSPA" ,"X6_DSCENG" ,"X6_DESC1"                                            ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"                                            ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME","X6_VALID","X6_INIT","X6_DEFPOR","X6_DEFSPA","X6_DEFENG"
      aADD(o:aSX6,{cFilSX6   ,"MV_EIC0051","L"       ,"Desconsidera o valor da despesa quando configurado ",""          ,""          ,"Base Imposto=SIM e Base Icms=NAO da Base de ICMS   " ,""           ,""           ,"ao Gerar a NF, Valores .T. ou .F.                  " ,""           ,""           ,".F."        ,".F."        ,".F."        ,"S"         ,"N"      ,""        ,""       ,""         ,""         ,""}) 
                
Return nil