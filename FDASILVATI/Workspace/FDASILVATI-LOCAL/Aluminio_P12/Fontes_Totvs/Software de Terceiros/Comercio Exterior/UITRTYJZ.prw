#Include 'Protheus.ch'
/*
Funcao      : UITRTYJZ
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 22/05/2015
*/
*----------------------*
User Function UITRTYJZ(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITRTYJZ(o)}} }
   oUpd:cTitulo     := "Ajuste no Reserv dos campos 'W1_COD_DES' e 'W3_DESC_I'"
   oUpd:cDescricao  := "Ajuste no Reserv dos campos 'W1_COD_DES' e 'W3_DESC_I', permitindo ao usuario alterar o tamanho dos campos em questão."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITRTYJZ(o)
*-------------------------*

   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_RESERV"},2)
   o:TableData("SX3"  ,{"W1_COD_DES",TAM+DEC    })
   o:TableData("SX3"  ,{"W3_DESC_I" ,TAM+DEC    })

Return NIL