#Define ENTER CHR(13)+CHR(10)
/*
Funcao      : UITSKRQA
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Flavio Danilo Ricardo - FDR
Data/Hora   : 22/05/2015
*/
*----------------------*
User Function UITSKRQA(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd			:= AVUpdate01():New()
   oUpd:aChamados	:= { {EIC,{|o|UITSKRQA(o)}} }
   oUpd:cTitulo	:= "Inclusão do campo EIW_COD_I no grupo de campos de Tamanho de Produtos."
   oUpd:cDescricao:= "Inclusão do campo 'Cod. Item' (EIW_COD_I) no grupo de campos de Tamanho de Produtos." + ENTER +;
                     "Este ajuste é necessário para que ao efetuar a geração de uma Nota Fiscal de Transferencia, em cenários de Conta e Ordem, "+;
                     "o código dos produtos presentes no processo sejam levados corretamente para o módulo de Compras (SIGACOM), sem cortes de informações."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITSKRQA(o)
*-------------------------*

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO"  ,"X3_GRPSXG"},2)
   o:TableData("SX3"  ,{"EIW"       ,"EIW_COD_I" ,"030"}) 
   
Return NIL 