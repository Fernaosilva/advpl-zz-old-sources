/*
Funcao      : UDTPJTRZ   
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Ajustar mascaras com o tamanho do campo do ato concessório
Autor       : Lucas Raminelli - LRS
Data/Hora   : 25/04/2014 - 11:20HRS                                                 

Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UDTPJTRZ(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EDC,{|o|UDTPJTRZ(o)}} }
   oUpd:cTitulo    := "Ajustar mascaras com o tamanho do campo do ato concessório"
   oUpd:cDescricao := "Este Update irá ajustar Pictures com o tamanho do campo do Ato Concessório no modulo EASY DRAWBACK CONTROL - EDC"
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UDTPJTRZ(o)   
*-------------------------*
//LRS - 25/04/2014 - 11:20HRS - Inicio Update
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_TAMANHO" ,"X3_CAMPO"  ,"X3_PICTURE"   })
   o:TableData  ("SX3",{"ED6"       ,13			  ,"ED6_AC"    ,"9999999999999"})
   o:TableData  ("SX3",{"ED2"       ,13			  ,"ED2_AC"    ,"9999999999999"})
   o:TableData  ("SX3",{"ED3"       ,13			  ,"ED3_AC"    ,"9999999999999"})
   o:TableData  ("SX3",{"ED4"       ,13			  ,"ED4_AC"    ,"9999999999999"})
   o:TableData  ("SX3",{"ED9"       ,13			  ,"ED9_AC"    ,"9999999999999"})
   o:TableData  ("SX3",{"EDH"       ,13			  ,"EDH_AC"    ,"9999999999999"})
   o:TableData  ("SX3",{"EE9"       ,13			  ,"EE9_ATOCON","9999999999999"})
   o:TableData  ("SX3",{"EYU"       ,13			  ,"EYU_ATOCON","9999999999999"})
   o:TableData  ("SX3",{"EWM"       ,13			  ,"EWM_ATO"   ,"9999999999999"})
   o:TableData  ("SX3",{"SW4"       ,13			  ,"W4_ATO_CON","9999999999999"})
   o:TableData  ("SX3",{"EW2"       ,13			  ,"EW2_NUMATO","9999999999999"})
//LRS - 25/04/2014 - 11:20HRS - Fim Update  
Return 