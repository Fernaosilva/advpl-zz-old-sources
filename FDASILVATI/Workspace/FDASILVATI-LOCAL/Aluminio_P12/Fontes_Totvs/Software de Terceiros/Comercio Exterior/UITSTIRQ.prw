#Include 'Protheus.ch'
/*
Funcao      : UITSTIRQ
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Alteração do Campo (YD_DESTAQU)
Autor       : Marcos Roberto Ramos Cavini Filho
Data/Hora   : 29/07/2015 - 17:00
*/
*----------------------*
User Function UITSTIRQ(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITSTIRQ(o)}} }
   oUpd:cTitulo     := "Alteração do Tamanho do campo No. Destaque (YD_DESTAQU)"
   oUpd:cDescricao  := "Este update realiza alteração do Tamanho do campo 'No. Destaque (YD_DESTAQU)' no cadastro de N.C.M para o envio da informação correta na rotina de Licença de Importação (L.I)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITSTIRQ(o)
*-------------------------*
   
   o:TableStruct("SX3"  ,{"X3_CAMPO"  ,"X3_TAMANHO" ,"X3_PICTURE"                                 })
   o:TableData  ("SX3"  ,{"YD_DESTAQU",30           ,"@R 999/999/999/999/999/999/999/999/999/999" })
   
Return NIL
