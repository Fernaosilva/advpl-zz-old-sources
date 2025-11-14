/*
Funcao      : UETIDNEE
Autor       : Leonardo Brisola Leme Ferreira
Data/Hora   : 19/11/2013
*/
*----------------------*
User Function UETIDNEE(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o|UETIDNEE(o)}} }
   oUpd:cTitulo    := "Inclusão de Índice na Tabela EX5 e na EX6"
   oUpd:cDescricao := "Efetuado ajuste na rotina de Integração (EICIN100), na opção Tabela de Preço para que o sistema integre corretamente os dados através do TXT "+;
                      "sem apresentar a mensagem Erro de Índice da EX6 não encontrado. Com isso, foi necessária a inclusão de índices nas tabelas EX5 - Produtos x Países e "+;
					  "EX6 - Produtos x Países x Clientes"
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
   
   Return 