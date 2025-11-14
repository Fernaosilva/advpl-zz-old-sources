/*
Funcao      : 
Autor       : Leonardo Brisola Leme Ferreira
Data/Hora   : 19/11/2013 -
*/
*----------------------*
User Function UETIDNEE(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o|UETIDNEE(o)}} }
   oUpd:cTitulo    := "Inclusão de Índice na Tabela EX5 e na EX6"
   oUpd:cDescricao := "Inclusão de Índice na Tabela EX5 e na EX6"
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETIDNEE(o)
*-------------------------*
   
   o:TableStruct("SIX",{ "INDICE","ORDEM" ,"CHAVE"                                                                       ,"DESCRICAO"                   ,"DESCSPA"                    ,"DESCENG"              ,"PROPRI","F3","NICKNAME","SHOWPESQ"}) 
   o:TableData("SIX"  ,{"EX5"    ,"2"     ,"EX5_FILIAL+EX5_COD_I+EX5_PAIS+DTOS(EX5_DTFIM)+DTOS(EX5_DTINI)"    ,"Filial+Produto+Pais+Data Fim+Data Ini"  ,""                           ,""                     ,"S"     ,""  ,""        ,"S"       })  
  
   //o:TableStruct("SIX",{ "INDICE","ORDEM" ,"CHAVE"                                                                                          ,"DESCRICAO"                                                                       ,"DESCSPA"                                                                        ,"DESCENG"                                                                         ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ"})
   o:TableData("SIX"  ,{"EX6"    ,"3"     ,"EX6_FILIAL+EX6_COD_I+EX6_PAIS+EX6_CLIENT+EX6_CLLOJA+DTOS(EX6_DTFIM)+DTOS(EX6_DTINI)"  ,"Cod.Item + Cod.Pais + Cod.Cliente + Cod.Loja + Data Inicio + Data Fim"  ,"Cod.Item + Cod.Pais + Cod.Cliente + Cod.Loja + Data Inicio + Data Fim"  ,"Cod.Item + Cod.Pais + Cod.Cliente + Cod.Loja + Data Inicio + Data Fim"  ,"U"      ,""   ,""         ,""        })