#include 'protheus.ch'
#include 'parmtype.ch'
/*
Funcao      : UITUXXN8
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UITUXXN8(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITUXXN8(o)}} }
   oUpd:cTitulo     := "Ajuste no cadastro de Produtos para permitir inclusão de Produtos com NCM '00000000'"
   oUpd:cDescricao  := "Ajuste no cadastro de Produtos para permitir inclusão de Produtos com NCM '00000000', conforme exigência da Sefaz, publicada através de nota técnica Nota Técnica 2015.002 - V1.30"
// oUpd:lBoletim:= .T.
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITUXXN8(o)
*-------------------------*

   o:TableStruct("SX3",{"X3_CAMPO" ,"X3_VALID"})
   o:TableData("SX3"  ,{"B1_POSIPI","Vazio() .Or. If(cModulo$'EEC/EDC/EIC/ESS',AC120Valid('B1_POSIPI'),.T.)"})
   
Return NIL