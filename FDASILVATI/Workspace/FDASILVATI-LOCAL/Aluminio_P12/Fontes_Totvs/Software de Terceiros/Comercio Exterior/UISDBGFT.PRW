/*
Funcao      : UISDBGFT
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Tamires Daglio Ferreira - TDF
Data/Hora   : 06/12/2010
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UISDBGFT(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UISDBGFT(o)}} }
   oUpd:cTitulo    := "Alteração do índice da SW9"
   oUpd:cDescricao := "Este Update altera o índice da tabela 'Capa Invoice' (SW9) acrescentando o 'Processo' (W9_HAWB) na chave para busca. Será possível incluir duas invoices com numeração igual, fornecedor igual, porém processos diferentes."'
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UISDBGFT(o)
*-------------------------* 
   //////////////////////
   //Criação de Indices//
   //////////////////////
   
   If SW9->(FieldPos("W9_FORLOJ")) # 0
      o:TableStruct("SIX",{ "INDICE","ORDEM" ,"CHAVE"                                          ,"DESCRICAO"                                        ,"DESCSPA"  ,"DESCENG"  ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ"})
      o:TableData("SIX"  ,{"SW9"    ,"1"     ,"W9_FILIAL+W9_INVOICE+W9_FORN+W9_FORLOJ+W9_HAWB" ,"Filial + Invoice + Fornecedor + Loja + Processo"  ,""         ,""         ,"U"      ,""   ,""         ,""        })   
   Else
      o:TableStruct("SIX",{ "INDICE","ORDEM" ,"CHAVE"                                ,"DESCRICAO"                                 ,"DESCSPA"  ,"DESCENG"  ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ"})
      o:TableData("SIX"  ,{"SW9"    ,"1"     ,"W9_FILIAL+W9_INVOICE+W9_FORN+W9_HAWB" ,"Filial + Invoice + Fornecedor + Processo"  ,""         ,""         ,"U"      ,""   ,""         ,""        })
   EndIf
                                                                                                                                                                                                                                                                                                                                                                                                                                                   
Return NIL