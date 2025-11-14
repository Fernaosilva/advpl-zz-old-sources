/*
Funcao      : UI728870
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionário
Autor       : Diogo Felipe dos Santos
Data/Hora   : 24/05/2010 - 14:30
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UI728870(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI728870(o)}} }
   oUpd:cTitulo    := "Inclusão de Gatilho no campo W1_COD_I"
   oUpd:cDescricao := "Este Update implementa uma melhoria na rotina de Solicitação de Importação (EICSI400) que consiste no preenchimento automático do campo 'Preço Unit.' (W1_PRECO) ao preencher o campo 'Código Item' (W1_COD_I). Para que o valor seja alterado automaticamente, o campo 'Ultimo Preço' (B1_UPRC) deve estar preenchido com algum valor no Cadastro de Produtos."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI728870(o)
*-------------------------*
   //        "X7_CAMPO"  ,"X7_SEQUENC" ,"X7_REGRA"                 ,"X7_CDOMIN" ,"X7_TIPO", "X7_SEEK", "X7_ALIAS", "X7_ORDEM", "X7_CHAVE"                  , "X7_CONDIC" ,"X7_PROPRI
Aadd(o:aSx7,{"W1_COD_I" ,"002"        ,"SI400Gatilho('W1_PRECO')" ,"W1_PRECO"  ,"P"      , "S"      , "SB1"     , "1"       , "XFILIAL('SB1')+M->W1_COD_I", ""          ,  "S"})

Return Nil
