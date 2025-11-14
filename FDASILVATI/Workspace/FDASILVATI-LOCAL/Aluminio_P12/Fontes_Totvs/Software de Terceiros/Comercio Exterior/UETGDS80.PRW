/*
Funcao      : UETGDS80
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Raphael R. Ventura
Data/Hora   : 
Revisao     : 
Obs.        : Update visa liberar os campos de paridade, da tabela EXL, para alteração.
*/

*----------------------*
User Function UETGDS80(o)
*----------------------*
If FindFunction("AVUpdate01")

   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UETGDS80(o)}} }
   oUpd:cTitulo := "Alteração X3_Reserv dos Campos de Paridade das Despesas Internacionais"
   oUpd:cDescricao := "Implementou-se alteração da propriedade X3_RESERV no dicionário de dados SX3 para os campos: 'Paridade'(EXL_PAFR), 'Paridade'(EXL_PAFA), 'Paridade'(EXL_PASE), 'Paridade'(EXL_PADI), para que seja possível ao usuário alterar o tamanho e decimal dos mesmos na rotina de Despesas Internacionais (EECAE100)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETGDS80(o)
*-------------------------*

o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO","X3_RESERV"})
o:TableData("SX3"  ,{"EXL"       ,"EXL_PAFR",TAM+DEC})
o:TableData("SX3"  ,{"EXL"       ,"EXL_PAFA",TAM+DEC})
o:TableData("SX3"  ,{"EXL"       ,"EXL_PASE",TAM+DEC})
o:TableData("SX3"  ,{"EXL"       ,"EXL_PADI",TAM+DEC})

Return Nil   