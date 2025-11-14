#Include 'Protheus.ch'
/*
Funcao      : UITPDYC3
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 31/03/2014 :: 15:23
*/
*----------------------*
User Function UITPDYC3(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITPDYC3(o)}} }
   oUpd:cTitulo     := "Ajuste de tamanho do campo W8_CC"
   oUpd:cDescricao  := "Ajuste de tamanho do campo 'Cliente Int.' (W8_CC) para que o mesmo esteja em conformidade com o campo "+;
                       "'Cliente Int.' (W7_CC) na manutenção de Invoices presente na rotina de Desembaraço (EICDI502)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITPDYC3(o)
*-------------------------*
   
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_TAMANHO","X3_DECIMAL"},2)
   o:TableData("SX3"  ,{"W8_CC"     ,5           ,0           })
  
Return NIL