/*
Funcao      : UITPTVX8
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Laercio G Souza Jr
Data/Hora   : 06/06/2014
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UITPTVX8(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o| UITPTVX8(o)}} }
   oUpd:cTitulo    := "Correção do cadastro de Fabricante/Fornecedor."
   oUpd:cDescricao := "Este Update implementa a correção no cadastro de Fabricante/Fornecedor ao inserir informação nos campos de Origem1(A2_ORIG_1), Origem2(A2_ORIG_2) e Origem3(A2_ORIG_3)" 
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITPTVX8(o)
*-------------------------*
   
   //Alterando consulta padrão                                                                                                                  
   o:TableStruct("SXB",{"XB_ALIAS", "XB_TIPO", "XB_SEQ", "XB_COLUNA", "XB_DESCRI"    , "XB_DESCSPA"    , "XB_DESCENG"    , "XB_CONTEM"           												,"XB_WCONTEM"},1)
   o:TableData(  "SXB",{"SYR"     , "6"      , "01"    , ""         , ""             ,""               , ""              , "SYR->YR_VIA = SW2->W2_TIPO_EM .AND. !EMPTY(SYR->YR_PAIS_OR)"        ,""          })
   
Return 