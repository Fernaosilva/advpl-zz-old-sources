/*
Funcao      : UE087890
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização da regra do gatilho EEQ_TX, passando a considerar o campo
              EEQ_VLFCAM no lugar do campo EEQ_VL
Autor       : 
Data/Hora   : 
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UE087890(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o|UE087890(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo    := "Atualização da regra do gatilho EEQ_TX"
   oUpd:cDescricao := "Este Update implementa a correção no sistema, para que, seja realizado o cálculo do valor em reais com base no valor do fechamento de câmbio, na rotina de liquidação de câmbio do módulo Easy Export Control." 
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Trade-Easy.")
EndIf
Return .T.                 

*-------------------------*
Static Function UE087890(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*-------------------------*


   ///////////////////////////
   //Atualização de Gatilhos//
   ///////////////////////////
   //            "X7_CAMPO"   ,"X7_SEQUENC" ,"X7_REGRA"                                               ,"X7_CDOMIN" ,"X7_TIPO", "X7_SEEK", "X7_ALIAS", "X7_ORDEM", "X7_CHAVE"              , "X7_CONDIC"            ,"X7_PROPRI
  Aadd(o:aSx7,{"EEQ_TX"       ,"001"        ,'M->EEQ_TX*IF(Type("nTotFFC")="N",nTotFFC,M->EEQ_VLFCAM)',"EEQ_EQVL"  ,"P"      , "N"      ,           ,0          ,                         ,"!lFinanciamento"       ,"S"       })
  Aadd(o:aSx7,{"EEQ_TX"       ,"002"        ,'M->EEQ_TX*M->EEQ_VLFCAM'                                ,"EEQ_EQVL"  ,"P"      , ""       ,           ,0          ,                         ,'TYPE("lIsEmb")="U"'    ,"S"       })   
   
Return NIL