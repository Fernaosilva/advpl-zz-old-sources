#include 'protheus.ch'
#include 'parmtype.ch'
#define ENTER CHR(13)+CHR(10)
/*
Funcao      : UITVZDSF.prw
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 31/08/2016 :: 08:43
*/
*----------------------*
User Function UITVZDSF(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITVZDSF(o)}} }
   oUpd:cTitulo     := "Ajuste no calculo do valor de crédito presumido para o ICMS"
   oUpd:cDescricao  := "Efetuado ajuste no calculo do valor de crédito presumido para o ICMS para a rotina de Recebimento de Importação (EICDI154)." + ENTER +;
                       "Desta forma, o valor de Crédito Presumido é sobre o valor da Base de Cálculo da operação de importação, conforme o Decreto 1790 de 03/07/2015."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITVZDSF(o)
*-------------------------*
   
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_TITULO"  ,"X3_DESCRIC"       ,"X3_WHEN", "X3_USADO"},2)
   o:TableData("SX3"  ,{"WZ_PCREPRE","%Cred.Pres.","% Cred. Presumido",".F.", "NAO_USADO"    })
   o:TableData("SX3"  ,{"WZ_ICMS_CP","%Cred.Pres.","% Cred. Presumido",         })

   o:TableStruct("HELP" ,{"NOME"      ,"PROBLEMA"                                                                                                                          ,"SOLUCAO"})
   o:TableData("HELP"   ,{"WZ_ICMS_CP","Percentual de Credito Presumido. O valor de crédito presumido será obtido a partir desta alíquota sobre a base de calculo do ICMS.",""       })
   
Return NIL