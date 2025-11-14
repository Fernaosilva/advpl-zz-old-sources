/*
Funcao      : UETQJXY8
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Laercio G Souza Junior
Data/Hora   : 26/12/2014 09:07
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UETQJXY8(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o|UETQJXY8(o)}} }
   oUpd:cTitulo    := "Ajustes na rotina de Pedido de Exportação"
   oUpd:cDescricao := "Este Update implementa uma melhoria na rotina de Pedido de Exportação na parte de Comissão por Agente."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETQJXY8(o)
*-------------------------*

      o:TableStruct("SX3" ,{"X3_ARQUIVO","X3_CAMPO"  ,"X3_VALID"                               ,"X3_VISUAL","X3_CONTEXT","X3_WHEN"            },2)
      o:TableData(   "SX3",{"EE8"       ,"EE8_VLCOM" ,'Positivo() .AND. AP100CRIT("EE8_VLCOM")',"A"        ,"R"         ,'AP100W("EE8_VLCOM")'})
      o:TableData(   "SX3",{"EE9"       ,"EE9_VLCOM" ,'Positivo() .AND. EECVLEE9("EE9_VLCOM")' ,"A"        ,"R"         ,'AP100W("EE9_VLCOM")'})
      
      o:TableStruct("SX3" ,{"X3_ARQUIVO","X3_CAMPO"  ,"X3_VALID"                                },2)
      o:TableData(   "SX3",{"EE8"       ,"EE8_PERCOM",'Positivo() .AND. AP100CRIT("EE8_PERCOM")'})
      o:TableData(   "SX3",{"EE9"       ,"EE9_PERCOM",'Positivo() .AND. EECVLEE9("EE9_PERCOM") '})
   
Return Nil