#INCLUDE "Protheus.ch"
#INCLUDE "Average.ch"
#INCLUDE "Fileio.ch"

/*
Funcao      : UE101231
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Leonardo Brisola Leme Ferreira
Data/Hora   : 11/07/2013
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UE103513(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o|UE103513(o)}} }
   oUpd:cTitulo    := "Inclusão de validação da Tela de Embarque"
   oUpd:cDescricao := "Implementou-se o ajuste na validação do campo DSE (EXL_DSE)  quando preenchido, o campo Nr. SD. (EE9_NRSD) deverá ser bloqueado e quando o campo Nr. SD. (EE9_NRSD) for preenchido o campo DSE (EXL_DSE)  deverá ser bloqueado."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UE103513(o)
*-------------------------*
   
 
   
   // Campos Carta Remessa no Embarque
   o:TableStruct("SX3", {"X3_ARQUIVO", "X3_CAMPO"    ,"X3_WHEN"                ,       "X3_VALID"       })
   o:TableData("SX3",   { "EE9"      ,   "EE9_NRSD"  , "Ae100W('EE9_NRSD')"    ,                        })  
   o:TableData("SX3",   { "EXL"      ,   "EXL_DSE"   ,                         , "Ae100Crit('EXL_DSE')" })    
  
Return 
                                                      