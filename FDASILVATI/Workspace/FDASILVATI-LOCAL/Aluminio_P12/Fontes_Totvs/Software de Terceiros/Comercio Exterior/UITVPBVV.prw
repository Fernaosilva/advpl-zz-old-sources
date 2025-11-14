#Include 'Protheus.ch'
/*
Funcao      : UITVPBVV
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 26/05/2015 :: 09:01
*/
*----------------------*
User Function UITVPBVV(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITVPBVV(o)}} }
   oUpd:cTitulo     := "Follow Embarque (EICGI600)"
   oUpd:cDescricao  := "Efetuado alteração de índice no dicionario de dados SW5 (Itens Preparação Licença Imp) para a rotina de Follow Embarque (EICGI600) no módulo Easy Import Control (SIGAEIC)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITVPBVV(o)
*-------------------------*

   o:TableStruct("SIX",{ "INDICE","ORDEM" ,"CHAVE"                                ,"DESCRICAO"                             ,"DESCSPA"                                 ,"DESCENG"                               ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ"})
   o:TableData("SIX"  ,{"SW5"    ,"3"     ,"W5_FILIAL+W5_PO_NUM+W5_COD_I+W5_SEQ"  ,"No. do P.o. + Codigo Item + Sequencia" ,"No. do P.o. + Codigo Item + Sequencia"   ,"No. do P.o. + Codigo Item + Sequencia" ,"S"      ,""   ,""         ,"S"       })
   
Return NIL