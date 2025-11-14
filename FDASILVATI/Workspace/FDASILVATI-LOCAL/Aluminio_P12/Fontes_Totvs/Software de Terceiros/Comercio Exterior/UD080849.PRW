/*
Funcao      : UD080849
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : 
Data/Hora   : 
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UD080849(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EDC,{|o|UD080849(o)}} }
   oUpd:cTitulo   := "Novo parâmetro MV_AVG0190"
   oUpd:cDescricao:= "Este Update implementa o parâmetro “MV_AVG0190” no Dicionário de Dados SX6 para tratamento dos campos ED0_DT_ENC, ED0_DT_PR3, ED0_DT_PR2, ED0_DT_PR1, ED0_DT_VA2, ED0_DT_VA1 possibilitando a escolha na validação das Datas no Ato Concessório (EDCAC400)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UD080849(o)
*-------------------------*
  
   //            X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                     ,"X6_DSCSPA"                                      ,"X6_DSCENG"                                       ,"X6_DESC1" ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD"                                                       ,"X6_CONTSPA"                                                        ,"X6_CONTENG"                                                            ,"X6_PROPRI" ,"X6_PYME"
   Aadd(o:aSX6,{ "  "       ,"MV_AVG0190" ,"C"       ,"Habilita a escolha de campos no Ato Concessório","Habilita a escolha de campos no Ato Concessório","Habilita a escolha de campos no Ato Concessório" ,""         ,""           ,""           ,""          ,""           ,""           ,"ED0_DT_ENC/ED0_DT_PR3/ED0_DT_PR2/ED0_DT_PR1/ED0_DT_VA2/ED0_DT_VA1" ,"ED0_DT_ENC/ED0_DT_PR3/ED0_DT_PR2/ED0_DT_PR1/ED0_DT_VA2/ED0_DT_VA1"  ,"ED0_DT_ENC/ED0_DT_PR3/ED0_DT_PR2/ED0_DT_PR1/ED0_DT_VA2/ED0_DT_VA1"   ,"S"         ,"N"     ,,,,, })
   
   
Return NIL