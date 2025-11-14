#include "average.ch"
/*
Funcao      : UIRCUST
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : 
Data/Hora   : 
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UIRCUST(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UIRCUST(o)}} }
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UIRCUST(o)
*-------------------------*  

Local cHelpImp   := "Importador desejado. Serão considerados processos com NF e Importador informado"

Local cHelpProc  := "Processo desejado. Serão considerados processos com NF gerada."

Local cHelpDtIni := "Periodo desejado. Serão considerados processos com  NF gerada dentro do periodo informado."

Local cHelpDtFim := "Periodo desejado. Serão considerados processos com  NF gerada dentro do periodo informado."

Local cHelpPrev  := "Deseja que sejam impressos os valores previstos dos dos processos. Serão considerados processos com NF gerada."


   ////////////////////////
   //Criação dos Pergunte//
   ////////////////////////
   
    //      "X1_GRUPO","X1_ORDEM","X1_PERGUNT"       ,"X1_PERSPA"         ,"X1_PERENG"         ,"X1_VARIAVL","X1_TIPO","X1_TAMANHO"                   ,"X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP" ,"X1_PICTURE","X1_IDFIL"
aAdd(o:aSX1,{"EICRCUST" ,"01"    ,"Importador"       , "Importador"       ,"Importador"        ,"mv_ch1"    ,"C"      ,AvSx3("YT_COD_IMP", AV_TAMANHO),            ,           ,"G"     ,          ,"mv_par01",          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,"SYT"  ,         ,           ,cHelpImp    ,            ,          })
aAdd(o:aSX1,{"EICRCUST" ,"02"    ,"Processo"         , "Processo"         , "Processo"         ,"mv_ch2"    ,"C"      ,AvSx3("W6_HAWB", AV_TAMANHO)   ,            ,           ,"G"     ,          ,"mv_par02",          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,"SW6"  ,         ,           ,cHelpProc   ,            ,          })
aAdd(o:aSX1,{"EICRCUST" ,"03"    ,"Período de:"      , "Período de:"      , "Período de"       ,"mv_ch3"    ,"D"      ,0                              ,            ,           ,"G"     ,          ,"mv_par03",          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,       ,         ,           ,cHelpDtIni  ,            ,          })
aAdd(o:aSX1,{"EICRCUST" ,"04"    ,"Período até:"     , "Período até:"     , "Período até:"     ,"mv_ch4"    ,"D"      ,0                              ,            ,           ,"G"     ,          ,"mv_par04",          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,       ,         ,           ,cHelpDtFim  ,            ,          })
aAdd(o:aSX1,{"EICRCUST" ,"05"    ,"Imprime Previsão?", "Imprime Previsão?", "Imprime Previsão?","mv_ch5"    ,"N"      ,1                              ,            ,           ,"C"     ,          ,"mv_par05","1- Sim"  ,            ,            ,          ,          ,"2- Não"  ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,       ,         ,           ,cHelpPrev   ,            ,          })

Return nil
   
