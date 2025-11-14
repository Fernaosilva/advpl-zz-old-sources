/*
Funcao      : UESDPVCO
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação de parâmetro - SPED Exportação
Autor       : Thiago Rinaldi Pinto
Data/Hora   : 29/06/11 - 14:36
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UESDPVCO(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o|UESDPVCO(o)}} }
   oUpd:cTitulo    := "Acerto no filtro dos dados enviados ao SPED"
   oUpd:cDescricao := "Este Update implementa um novo parâmetro (MV_EEC0001) para definir se para o envio de dados ao SPED Fiscal Exportação, será considerada a data de embarque ou data de averbação do processo."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UESDPVCO(o)
*-------------------------*
   
   /////////////////////////
   //Criação de Parâmetros//
   /////////////////////////
   //           "
   
   //SPED
   o:TableStruct("SX6",{"X6_FILIAL"       ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                        ,"X6_DSCSPA"                                         ,"X6_DSCENG"                                          ,"X6_DESC1"                                    ,"X6_DSCSPA1"                             ,"X6_DSCENG1"                             ,"X6_DESC2"                                           ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME" })                
           Aadd(o:aSX6,{"  "              ,"MV_EEC0001" ,"C"       ,"Define o campo a ser utilizado como parâmetro para",""                                                  ,""                                                   ,"geração dos dados a serem enviados ao SPED"  ,""                                       ,""                                       ,"1= Data de Embarque; 2= Data de Averbação"          ,""           ,""           ,"2"          ,"2"          ,"2"          ,""          ,"  "      })
  
   
Return NIL
